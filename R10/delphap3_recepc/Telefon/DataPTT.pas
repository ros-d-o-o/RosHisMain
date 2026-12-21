unit DataPTT;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, DataSQL,
  MailSlotUtils, ExtCtrls;

type
  TSporocilo = record
    Koda : Integer;         { 1 - check in, 2 - check out }
    Ekstenzija : Integer;
    Param1 : Integer;       { COS za Check in/out }
    Param2 : Integer;       { CountryID za Check in/out }
    Param3 : Double;        { datum in ura }
  end;

  TdmPTT = class(TDataModule)
    Timer: TTimer;
    procedure dmPTTCreate(Sender: TObject);
    procedure TimerTimer(Sender: TObject);
  private
    { Private declarations }
    TmpSQL : TdmSQL;
    FMS : TMailSlot;
  public
    { Public declarations }
    function VpisiPTTImpulze(Telefon,Impulzi : LongInt; Znesek : Double; KlicSevilka : string;
                             DatumKlic,DatumKonca,DatumZapisa,Traja : TDateTime) : boolean;
    function SprostiSobo(Telefon,Status : LongInt) : boolean;
  end;

var
  dmPTT: TdmPTT;

var
  PTT_impulzi_prm : boolean = true;
  PTT_premestitve_prm : boolean = true;

var
  FirmaObrat : Integer;
  KontrolaFirma_prm : boolean;
  Lokacija_klica : string;

implementation

uses DataAutoincPTT,CaracasUtils, IniFiles, Global_params, AppGlob;

{$R *.DFM}

{---------------------------------------------------------------------------}
const
  IND_CENIK = 999999;     { posebne sifre cenikov }
  SKU_CENIK = 999998;

  SifraTolar = 705;
  SifraEuro  = 978;

  Prostor  = 1;
  Obroki   = 2;
  Bivanje  = 3;
  Dajatve  = 4;
  Dodatne  = 5;
  Zdr_stor = 6;


function TdmPTT.VpisiPTTImpulze(Telefon,Impulzi : LongInt; Znesek : Double; KlicSevilka : string;
                                DatumKlic,DatumKonca,DatumZapisa,Traja : TDateTime) : boolean;
var
  Prijava_id,Obrat_id,Soba_id,Firma_id : LongInt;
  Cenik_ai, Valuta : LongInt;
  CenaPTT : Double;
  PrenosGostuOK : boolean;

  procedure VpisiKlicVImpulze;
  var
    Impulzi_ai,Status,Prijava  : LongInt;
    {Datum_1,Datum_2,Datum_3,Datum_4 : String;}
    CenaPTT_str : string;
  begin
    try
      Impulzi_ai:= dmAIPTT.NovaSifra('IMPULZI_AI');

      {DateTimeToString(Datum_1, 'dd.mm.yyyy hh:nn:ss' , DatumKlic);
      DateTimeToString(Datum_2, 'dd.mm.yyyy hh:nn:ss' , DatumKonca);
      DateTimeToString(Datum_3, 'dd.mm.yyyy hh:nn:ss' , DatumZapisa);
      DateTimeToString(Datum_4, 'dd.mm.yyyy hh:nn:ss' , Traja);}

      str(CenaPTT:13:2,CenaPTT_str);

      if PTT_premestitve_prm and (Prijava_id<>0) and PrenosGostuOK then begin
        Status := 1;
        Prijava:= Prijava_id;
      end
      else begin
        Status := 0;
        Prijava:= 0;
      end;

      if KontrolaFirma_prm then
        TmpSQL.Exec('insert into IMPULZI '+
                    '(IMPULZI_AI,SOBA_ID,TELEFON_ID,KLICNA_ID,'+
                     'DATUM_KLICA,IMPULZI,URA_TRAJANJE,URA_KONEC,CENA,VALUTA_ID,'+
                     'STATUS,DATUM_ZAPISA,PRIJAVA_ID,RACUN_ID,FIRMA) '+
                     'values ('+IntToStr(Impulzi_ai)+','+
                                IntToStr(Soba_id)+','+
                                IntToStr(Telefon)+','+
                                #39+KlicSevilka+#39+','+
                                FormatSQLDateTime(DatumKlic)+','+
                                IntToStr(Impulzi)+','+
                                FormatSQLDateTime(Traja)+','+
                                FormatSQLDateTime(DatumKonca)+','+
                                CenaPTT_str+','+
                                IntToStr(Valuta)+','+
                                IntToStr(Status)+','+
                                FormatSQLDateTime(DatumZapisa)+','+
                                IntToStr(Prijava)+','+
                                '0'+','+
                                IntToStr(Firma_id)+
                                ')', 'DBRECEPC')
      else
        TmpSQL.Exec('insert into IMPULZI '+
                    '(IMPULZI_AI,SOBA_ID,TELEFON_ID,KLICNA_ID,'+
                     'DATUM_KLICA,IMPULZI,URA_TRAJANJE,URA_KONEC,CENA,VALUTA_ID,'+
                     'STATUS,DATUM_ZAPISA,PRIJAVA_ID,RACUN_ID) '+
                     'values ('+IntToStr(Impulzi_ai)+','+
                                IntToStr(Soba_id)+','+
                                IntToStr(Telefon)+','+
                                #39+KlicSevilka+#39+','+
                                FormatSQLDateTime(DatumKlic)+','+
                                IntToStr(Impulzi)+','+
                                FormatSQLDateTime(Traja)+','+
                                FormatSQLDateTime(DatumKonca)+','+
                                CenaPTT_str+','+
                                IntToStr(Valuta)+','+
                                IntToStr(Status)+','+
                                FormatSQLDateTime(DatumZapisa)+','+
                                IntToStr(Prijava)+','+
                                '0)', 'DBRECEPC');
    except
    end;
  end;

  function CenaStoritveNaDan(Pog,ObratID,Vrsta,Stor,Valuta : LongInt;
                             Datum : TDateTime;
                             var CenikAI : LongInt) : Double;
  begin
    Result := 0;
    CenikAI := 0;

    try
      TmpSQL.Query('select CENIK_VR.CENA as CENA,CENIK.CENIK_AI from CENIK_VR,CENIK ' +
                  ' where CENIK_VR.SES_CENIK_AI = CENIK.CENIK_AI' +
                    ' and CENIK_VR.VALUTA_ID = '+IntToStr(Valuta)+
                    ' and CENIK.POGODBA_ID = '+IntToStr(Pog)+
                    ' and CENIK.OBRAT_ID = ' +IntToStr(ObratID)+
                    ' and CENIK.VRSTA_STORITVE = ' +IntToStr(Vrsta)+
                    ' and CENIK.STORITEV_ID = ' +IntToStr(Stor)+
                    ' and CENIK.DAT_VELJ_OD = (select MAX(DAT_VELJ_OD) from CENIK'+
                                              ' where DAT_VELJ_OD <='+FormatSQLDate(Datum)+
                                                ' and OBRAT_ID='+IntToStr(ObratID)+
                                                ' and POGODBA_ID='+IntToStr(Pog)+')', 'dbRecepc');

      if (not TmpSQL.Prazno) then begin
        Result := TmpSQL.SQL.FieldByName('CENA').AsFloat;
        CenikAI := TmpSQL.SQL.FieldByName('CENIK_AI').AsInteger;
      end;
    except
    end;
  end;

  function VpisStoritveGostuOK(PrijavaID,ObratID,Vrsta,Storitev,CenikAI : LongInt;
                               Kolicina, ValutaId : LongInt; CenaStor : Double;
                               Racun,Izvor : LongInt) : boolean;
  var
    Pozicija,ObracStor : LongInt;
    Sedaj : TDateTime;
    CenaStorSIT_str,CenaStorVLT_str : string;

    function NovaPozicija  : Integer;
    begin
      Result := 1;
      TmpSQL.Query('select Max(PREMESTITEV_ID) as POZICIJA from PREMESTITEV'+
                  ' where PRIJAVA_ID='+IntToStr(PrijavaID), 'DBRECEPC');

      if (not TmpSQL.Prazno) AND
         (TmpSQL.SQL.FieldByName('POZICIJA').AsInteger<>0) then
        Result := TmpSQL.SQL.FieldByName('POZICIJA').AsInteger + 1;
    end;

    {function NacinObracunaStoritve : LongInt;
    begin
      Result := 0;
      TmpSQL.Query('select TIP_GOST.NAC_OBR_STORITEV from TIP_GOST,PRIJAVA'+
                  ' where TIP_GOST.TIP_GOST_ID = PRIJAVA.TIP_GOST_ID'+
                    ' and PRIJAVA.OBRAT_ID = '+IntToStr(ObratID)+
                    ' and PRIJAVA.PRIJAVA_ID = '+IntToStr(PrijavaID), 'DBRECEPC');

      if (not TmpSQL.Prazno) then
        Result := TmpSQL.SQL.FieldByName('NAC_OBR_STORITEV').AsInteger;
    end;}

    function DovoljenPrenos(var Obrac : LongInt) : boolean;
    begin
      Result := true;
      Obrac := 0;

      TmpSQL.Query('select TIP_GOST.NAC_OBR_STORITEV,PRIJAVA.ALI_ZASEDA_LEZ,PRIJAVA.DAT_PRI from TIP_GOST,PRIJAVA'+
                  ' where TIP_GOST.TIP_GOST_ID = PRIJAVA.TIP_GOST_ID'+
                    ' and PRIJAVA.OBRAT_ID = '+IntToStr(ObratID)+
                    ' and PRIJAVA.PRIJAVA_ID = '+IntToStr(PrijavaID), 'DBRECEPC');

      if (not TmpSQL.Prazno) then begin
        Result := (TmpSQL.SQL.FieldByName('ALI_ZASEDA_LEZ').AsString = 'N') AND
                  (Int(TmpSQL.SQL.FieldByName('DAT_PRI').AsDateTime) <= DatumKlic);
        Obrac  := TmpSQL.SQL.FieldByName('NAC_OBR_STORITEV').AsInteger;
      end;
    end;

  begin
    Result := false;

    try
      if DovoljenPrenos(ObracStor) then begin
        {ObracStor := NacinObracunaStoritve;}
        Sedaj := Now;
        {DateTimeToString(DatumUraStr, 'dd.mm.yyyy hh:nn:ss' , Now);}


        if ValutaId=VodilnaValuta_prm then begin
          str(CenaStor:13:2,CenaStorSIT_str);
          str(0,CenaStorVLT_str);
        end
        else begin
          str(0,CenaStorSIT_str);
          str(CenaStor:13:2,CenaStorVLT_str);
        end;
        Pozicija := NovaPozicija;

        TmpSQL.Exec('insert into PREMESTITEV '+
                   '(PRIJAVA_ID,PREMESTITEV_ID,OBRAT_ID,STATUS,PRIJAVLJEN,IZPIS_DANE,NAC_OBR_STORITEV,'+
                    'DAT_ZAC,DAT_KON,VRSTA_PROSTORA,VRSTA_STORITVE,STORITEV_ID,CENIK_AI,'+
                    'KOLICINA,VALUTA_ID,CENA_SIT,CENA_VLT,POGODBA_ID,OSEBA_ID) '+
                   'values ('+IntToStr(PrijavaID)+','+
                              IntToStr(Pozicija)+','+
                              IntToStr(ObratID)+','+
                              #39+'N'+#39+',' + #39+'D'+#39+',' + '0' +','+
                              IntToStr(ObracStor)+','+
                              FormatSQLDateTime(Sedaj)+','+
                              FormatSQLDateTime(Sedaj)+','+
                             '0' +','+
                              IntToStr(Vrsta)+','+
                              IntToStr(Storitev)+','+
                              IntToStr(CenikAI)+','+
                              IntToStr(Kolicina)+','+
                              IntToStr(ValutaId)+','+
                              CenaStorSIT_str+','+
                              CenaStorVLT_str+','+
                              IntToStr(Racun)+','+
                              IntToStr(Izvor)+')', 'DBRECEPC');
        Result := true;
      end;
    except
    end;
  end;

  procedure VpisiKlicVPremestitev;
  begin
//    if (Prijava_id<>0) AND (Impulzi<>0) then
    if (Prijava_id<>0) AND ( (ZnesekPTT_prm AND (CenaPTT<>0)) OR
                             ((not ZnesekPTT_prm) AND (Impulzi<>0)) ) then

      PrenosGostuOK := VpisStoritveGostuOK(Prijava_id,Obrat_id,Dodatne,SifraPTT_prm,
                                           Cenik_ai,Impulzi,Valuta,CenaPTT,IND_CENIK,Obrat_id);
  end;

  procedure PostaviStevilkoSobe;
  begin
    try
      {TmpSQL.Query('select PROSTOR_ID,OBRAT_ID from PROSTOR'+
                   ' where TEL='+IntToStr(Telefon), 'DBRECEPC');}


      if KontrolaFirma_prm AND (FirmaObrat<>0) then
        TmpSQL.Query('select P.PROSTOR_ID, P.OBRAT_ID from PROSTOR P, STR_MESTO SM '+
                     ' where P.OBRAT_ID = SM.STR_MESTO_ID '+
                     '   and SM.FIRMA = '+IntToStr(FirmaObrat) +
                     '   and P.TEL = '+IntToStr(Telefon) +
                     ' union '+
                     'select P.PROSTOR_ID, P.OBRAT_ID from PROSTOR_TEL P, STR_MESTO SM '+
                     ' where P.OBRAT_ID = SM.STR_MESTO_ID '+
                     '   and SM.FIRMA = '+IntToStr(FirmaObrat) +
                     '   and P.TEL = '+IntToStr(Telefon), 'DBRECEPC')
      else if KontrolaFirma_prm AND (FirmaObrat=0) then
        TmpSQL.Query('select P.PROSTOR_ID, P.OBRAT_ID, SM.FIRMA from PROSTOR P, STR_MESTO SM '+
                     ' where P.OBRAT_ID = SM.STR_MESTO_ID '+
                //     '   and SM.FIRMA = '+IntToStr(FirmaObrat) +
                     '   and P.TEL = '+IntToStr(Telefon) +
                     ' union '+
                     'select P.PROSTOR_ID, P.OBRAT_ID, SM.FIRMA from PROSTOR_TEL P, STR_MESTO SM '+
                     ' where P.OBRAT_ID = SM.STR_MESTO_ID '+
                //     '   and SM.FIRMA = '+IntToStr(FirmaObrat) +
                     '   and P.TEL = '+IntToStr(Telefon), 'DBRECEPC')
      else
        TmpSQL.Query('select PROSTOR_ID,OBRAT_ID from PROSTOR'+
                     ' where TEL='+IntToStr(Telefon) +
                     ' union '+
                     'select PROSTOR_ID,OBRAT_ID from PROSTOR_TEL'+
                     ' where TEL='+IntToStr(Telefon), 'DBRECEPC');

      if (not TmpSQL.Prazno) AND
         (TmpSQL.SQL.FieldByName('PROSTOR_ID').AsInteger<>0) then begin
        Soba_id := TmpSQL.SQL.FieldByName('PROSTOR_ID').AsInteger;
        Obrat_id := TmpSQL.SQL.FieldByName('OBRAT_ID').AsInteger;
        if KontrolaFirma_prm AND (FirmaObrat=0) then
          Firma_id := StrToInt(TmpSQL.SQL.FieldByName('FIRMA').AsString)
        else
          Firma_id := FirmaObrat;
      end;
    except
    end;

    if KontrolaFirma_prm AND (FirmaObrat=0) AND (Firma_id = 0) then begin
      try
//        TmpSQL.Query('select FIRMA from destinacije where naziv like '''+Lokacija_klica+'''', 'DBRECEPC');
        TmpSQL.Query('select D.FIRMA, SM.STR_MESTO_ID '+
                      ' from DESTINACIJE D, STR_MESTO SM '+
                     ' where SM.TIP_STR_MESTO = 14 '+
                       ' and D.FIRMA = SM.FIRMA '+
                       ' and D.NAZIV like '''+Lokacija_klica+''''+
                       ' order by SM.STR_MESTO_ID', 'DBRECEPC');

        if (not TmpSQL.Prazno) AND
           (TmpSQL.SQL.FieldByName('FIRMA').AsInteger<>0) then begin
          Firma_id := TmpSQL.SQL.FieldByName('FIRMA').AsInteger;
          Obrat_id := TmpSQL.SQL.FieldByName('STR_MESTO_ID').AsInteger;
        end;
      except
      end;
    end
    else if KontrolaFirma_prm  AND (FirmaObrat<>0) then
      Firma_id := FirmaObrat;
  end;

  procedure PostaviPrijavoGosta;
  begin
    try
      TmpSQL.Query('select PRIJAVA_ID from PREMESTITEV '+
                    'where OBRAT_ID = '+IntToStr(Obrat_id)+
                     ' and VRSTA_STORITVE = '+IntToStr(Bivanje)+
                     ' and PRIJAVLJEN = '+#39+'D'+#39+
                     ' and STATUS = '+#39+'A'+#39+
                     ' and PROSTOR_ID = '+IntToStr(Soba_id), 'DBRECEPC');

      if (not TmpSQL.Prazno) AND
         (TmpSQL.SQL.FieldByName('PRIJAVA_ID').AsInteger<>0) then
        Prijava_id := TmpSQL.SQL.FieldByName('PRIJAVA_ID').AsInteger;
    except
    end;
  end;

  function Je_v_EvroObdobju(Obrat : integer;  DanUra : TDateTime) : boolean;
  var
    DanUraObr : TDateTime;
  begin
    if Int(DanUra) = EuroDatum_prm then begin

      DanUraObr := dmsql.lookup('SELECT MIN(DATUM_URA_DO) FROM OBRACUN WHERE OBRAT_ID='+IntToStr(obrat)+
                                ' and DATUM_URA_DO>='+FormatSQLDateTime(EuroDatum_prm), 'DBRECEPC');
      if DanUraObr = 0 then
        Result := false
      else
        Result := DanUra > DanUraObr;

    end
    else
      Result := Int(DanUra) > EuroDatum_prm;
  end;

begin
  Result := false;
  Obrat_id   := TekociObratPTT;
  Prijava_id := 0;
  Soba_id    := 0;
  Firma_id   := 0;
  PrenosGostuOK := false;


  PostaviStevilkoSobe;
  if Soba_id<>0 then
    PostaviPrijavoGosta;

  if PrenosEuro_prm AND (VodilnaValuta_prm=705) AND (Now > EuroDatum_prm+EncodeTime(BlokadaMejUre_prm,0,0,0)) AND
     Je_v_EvroObdobju(Obrat_id,Now) then
    VodilnaValuta_prm := 978;

  Valuta := VodilnaValuta_prm;

  if ZnesekPTT_prm then begin
    if Impulzi = 0 then begin
      Impulzi := 1;
      CenaPTT := Znesek;
    end
    else
      CenaPTT := Znesek/Impulzi;

    if FaktorValutaPTT_prm <> 0 then
      CenaPTT := CenaPTT * CenaStoritveNaDan(IND_CENIK,Obrat_id,Dodatne,SifraPTT_prm,FaktorValutaPTT_prm,
                                             Date, Cenik_ai);

    Cenik_ai := 0;
  end
  else begin
    CenaPTT := CenaStoritveNaDan(IND_CENIK,Obrat_id,Dodatne,SifraPTT_prm,Valuta,
                                 Date, Cenik_ai);
    if CenaPTT=0 then begin
      Valuta := SifraEuro;
      CenaPTT := CenaStoritveNaDan(IND_CENIK,Obrat_id,Dodatne,SifraPTT_prm,Valuta,
                                   Date, Cenik_ai);
      if CenaPTT=0 then
        Valuta := VodilnaValuta_prm;
    end;
  end;

  if PTT_premestitve_prm then
    VpisiKlicVPremestitev;

  if PTT_impulzi_prm then
    VpisiKlicVImpulze;


  Result := true;
end;

{---------------------------------------------------------------------------}

function TdmPTT.SprostiSobo(Telefon,Status : LongInt) : boolean;
begin
  Result := false;
  try
    TmpSQL.Exec('update PROSTOR set STATUS_PROSTOR = '+IntToStr(Status) +
                ' where TEL='+IntToStr(Telefon)+
                  ' and STATUS_PROSTOR<>1', 'DBRECEPC');

    Result := true;
  except
  end;
end;

{---------------------------------------------------------------------------}

procedure TdmPTT.dmPTTCreate(Sender: TObject);
var
  TipCentrale : string;
begin
  TmpSQL := TdmSQL.Create(nil);
  with TIniFile.Create(IniFileName) do begin
    TipCentrale := ReadString('PARAMETRI','TipCentrale','Caracas');
    if CompareStr(TipCentrale,'Caracas')=0 then begin
      FMS := TMailSlot.Create('Zdravstvo1','PTT',SizeOf(TSporocilo));
      Timer.Enabled := True;
      if not FMS.KreirajMS then
        ShowMessage('Napaka pri kreiranju MailSlota');
    end
    else
      Timer.Enabled := false;
  end;
end;

procedure TdmPTT.TimerTimer(Sender: TObject);
var
  Sporocilo : TSporocilo;
  ErrKoda : Integer;

  function Soba(ext : integer) : boolean;
  begin
    Result := ((ext >= 101) and (ext <= 123)) or
              ((ext >= 201) and (ext <= 227)) or
              ((ext >= 301) and (ext <= 327)) or
              ((ext >= 401) and (ext <= 424));
  end;

begin
  Timer.Enabled := True;
  ErrKoda := FMS.Precitaj(Sporocilo);
  if ErrKoda>0 then { ni napake }
    with Sporocilo do
      case Koda of
      1 : begin  { check in }
            Caracas.CheckIn(Ekstenzija,Param1,Param2,'Soba '+IntToStr(Ekstenzija));
            if Soba(Ekstenzija) then
              Caracas.CheckIn(Ekstenzija+30,Param1{29},Param2,'Alarm soba '+IntToStr(Ekstenzija));;
          end;
      2 : begin  { check out }
            Caracas.CheckOut(Ekstenzija,Param1,Param2,'Soba '+IntToStr(Ekstenzija));
            if Soba(Ekstenzija) then
              Caracas.CheckOut(Ekstenzija+30,Param1{29},Param2,'Alarm soba '+IntToStr(Ekstenzija));;
          end;
      3 : begin
            Caracas.Wakeup(Ekstenzija,Param3,true);
          end;
      4 : begin
            Caracas.Wakeup(Ekstenzija,Param3,false);
          end;
      else
        {ShowMessage('Sprejeto sporocilo '+IntToStr(Koda))};
      end
  else if ErrKoda<0 then
    {ShowMessage('Napaka pri citanju')};
end;

end.
