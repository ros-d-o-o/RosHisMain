unit DataPyTVToRec;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables,Caracas,Global_params,frmMain;

type
  TdmPyTVToRec = class(TDataModule)
    sqlNoviGosti: TQuery;
    sqlNoviGostiPROSTOR_ID: TFloatField;
    sqlNoviGostiPRIHOD: TDateTimeField;
    sqlNoviGostiPRIIMEK: TStringField;
    sqlNoviGostiIME: TStringField;
    sqlNoviGostiJEZIK: TStringField;
    sqlNoviGostiTITULA: TStringField;
    sqlNoviGostiSTATUS: TStringField;
    sqlTelPrij: TQuery;
    sqlTelPrijTELPRIJ_AI: TFloatField;
    sqlTelPrijTEL: TFloatField;
    sqlTelPrijOPERACIJA: TStringField;
    sqlTelPrijDATUM_URA: TDateTimeField;
    sqlTelPrijOBRAT_ID: TFloatField;
    sqlTelPrijGOST_ID: TFloatField;
    sqlTelPrijPRIJAVA_ID: TFloatField;
    sqlTelPrijPROSTOR_ID: TFloatField;
    sqlTelPrijIMEGOSTA: TStringField;
    sqlTelPrijPRIIMEK: TStringField;
    sqlTelPrijIME: TStringField;
    sqlTelPrijJEZIK: TStringField;
    sqlTelPrijTITULA: TStringField;
    sqlTelPrijSTATUS: TStringField;
    sqlTelPrijDAT_PRI: TDateTimeField;
    sqlTelPrijDAT_ODH: TDateTimeField;
    sqlTelPrijPRIJAVLJEN: TStringField;
    procedure dmPyTVToRecCreate(Sender: TObject);
  private
    { Private declarations }
    TmpSQL : TdmSQL;
  public
    { Public declarations }
    TekociObrat_prm,SifraPyTV_prm,OtrokStar_prm : Integer;
    VhodJeVrednost_prm : boolean;
    function VpisiPyTVToRec(Soba,Kolicina : Integer) : boolean;
    procedure InicializirajParametre;
    procedure Prenos_CheckIn;

    procedure PrenosTel_ToCentrala;

    function VpisiPTTImpulze(Telefon,Impulzi : LongInt; KlicSevilka : string;
                             DatumKlic,DatumKonca,DatumZapisa,Traja : TDateTime) : boolean;
    function SprostiSobo(Telefon : LongInt) : boolean;
  end;

var
  dmPyTVToRec: TdmPyTVToRec;


implementation

uses AppGlob, DataSQL, IniFiles;

{$R *.DFM}

const
  IND_CENIK = 999999;
  SifraTolar = 705;

  Prostor  = 1;
  Obroki   = 2;
  Bivanje  = 3;
  Dajatve  = 4;
  Dodatne  = 5;
  Zdr_stor = 6;



procedure TdmPyTVToRec.Prenos_CheckIn;
var
  recToWrite: String;
  rosToCaracas: TextFile;
begin
  try
    AssignFile(rosToCaracas,{path}'ROS_CARA.FTP');
    if not FileExists({path+}'ROS_CARA.FTP') then Rewrite({path}rosToCaracas);
    Append(rosToCaracas);

    sqlNoviGosti.Close;
    sqlNoviGosti.ParamByName('Obrat').AsInteger := TekociObrat_prm;
    sqlNoviGosti.ParamByName('Datum').AsDateTime := Date;
    sqlNoviGosti.ParamByName('Otrok').AsInteger:= OtrokStar_prm;
    sqlNoviGosti.Open;

    while not sqlNoviGosti.Eof do begin

       {CheckIn}
      recToWrite:='011'+
      RightPadChr(Trim(sqlNoviGostiPROSTOR_ID.AsString),6,' ')+
       '0000000000'+{tt}'00'+'1'+{cc}'01'+
        Copy(Trim(sqlNoviGostiPRIIMEK.AsString)+' '+
        Trim(sqlNoviGostiIME.AsString)+' '+
        Trim(sqlNoviGostiTITULA.AsString),1,40);



      Writeln(rosToCaracas,recToWrite);
      recToWrite:='';
     {
     sqlNoviGostiPROSTOR_ID.AsString;


      sqlNoviGostiPRIHOD.AsDateTime;
      sqlNoviGostiPRIIMEK.AsString;
      sqlNoviGostiIME.AsString;
      sqlNoviGostiJEZIK.AsString;
      sqlNoviGostiTITULA.AsString;
      sqlNoviGostiSTATUS.AsString;}

      sqlNoviGosti.Next;
    end;
    CloseFile(rosToCaracas);
  except
  end;
end;

function TdmPyTVToRec.VpisiPyTVToRec(Soba,Kolicina : Integer) : boolean;
var
  Prijava_id,Obrat_id,Soba_id,Cenik_ai : LongInt;
  CenaPyTV : Double;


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
                               Kolicina : LongInt; CenaStor : Double;
                               Racun,Izvor : LongInt) : boolean;
  var
    Pozicija,ObracStor : LongInt;
    Sedaj : TDateTime;
    CenaStor_str : string;

    function NovaPozicija  : Integer;
    begin
      Result := 1;
      TmpSQL.Query('select Max(PREMESTITEV_ID) as POZICIJA from PREMESTITEV'+
                  ' where PRIJAVA_ID='+IntToStr(PrijavaID), 'DBRECEPC');

      if (not TmpSQL.Prazno) AND
         (TmpSQL.SQL.FieldByName('POZICIJA').AsInteger<>0) then
        Result := TmpSQL.SQL.FieldByName('POZICIJA').AsInteger + 1;
    end;

    function NacinObracunaStoritve : LongInt;
    begin
      Result := 0;
      TmpSQL.Query('select TIP_GOST.NAC_OBR_STORITEV from TIP_GOST,PRIJAVA'+
                  ' where TIP_GOST.TIP_GOST_ID = PRIJAVA.TIP_GOST_ID'+
                    ' and PRIJAVA.OBRAT_ID = '+IntToStr(ObratID)+
                    ' and PRIJAVA.PRIJAVA_ID = '+IntToStr(PrijavaID), 'DBRECEPC');

      if (not TmpSQL.Prazno) then
        Result := TmpSQL.SQL.FieldByName('NAC_OBR_STORITEV').AsInteger;
    end;

  begin
    Result := false;

    try
      ObracStor := NacinObracunaStoritve;
      Sedaj := Now;
      str(CenaStor:13:2,CenaStor_str);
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
                           '705' +','+
                            CenaStor_str+','+
                           '0' +','+
                            IntToStr(Racun)+','+
                            IntToStr(Izvor)+')', 'DBRECEPC');
      Result := true;
    except
    end;
  end;


  procedure PostaviPrijavoGosta;
  begin
    try
      TmpSQL.Query('select PRIJAVA_ID from PREMESTITEV '+
                    'where OBRAT_ID = '+IntToStr(Obrat_id)+
                     ' and VRSTA_STORITVE = 3'+
                     ' and PRIJAVLJEN = '+#39+'D'+#39+
                     ' and STATUS = '+#39+'A'+#39+
                     ' and PROSTOR_ID = '+IntToStr(Soba_id), 'DBRECEPC');

      if (not TmpSQL.Prazno) AND
         (TmpSQL.SQL.FieldByName('PRIJAVA_ID').AsInteger<>0) then
        Prijava_id := TmpSQL.SQL.FieldByName('PRIJAVA_ID').AsInteger;
    except
    end;
  end;

begin
  Result := false;
  Obrat_id   := 0;
  Soba_id    := 0;
  Prijava_id := 0;


  Obrat_id   := TekociObrat_prm;
  Soba_id := Soba;

  if Soba_id<>0 then
    PostaviPrijavoGosta;

  if (Prijava_id<>0) then begin
    if VhodJeVrednost_prm then begin
      CenaPyTV := Kolicina;
      Kolicina := 1;
    end
    else begin
      CenaPyTV := CenaStoritveNaDan(IND_CENIK,Obrat_id,Dodatne,SifraPyTV_prm,SifraTolar,
                                    Date, Cenik_ai);
    end;

    Result := VpisStoritveGostuOK(Prijava_id,Obrat_id,Dodatne,SifraPyTV_prm,
                                  Cenik_ai,Kolicina,CenaPyTV,IND_CENIK,0);

  end;
end;


procedure TdmPyTVToRec.InicializirajParametre;
begin
  TekociObrat_prm   := 1;
  SifraPyTV_prm     := 1;
  SifraPTT_prm         := 1;

  if IniFileName<>'' then
    with TIniFile.Create(IniFileName) do begin

      TekociObrat_prm     := ReadInteger('PARAMETRI','TekociObrat', 1);
      SifraPyTV_prm       := ReadInteger('PARAMETRI','SIFRA PyTV', 1);
      SifraPTT_prm        := ReadInteger('PARAMETRI','SIFRA PTT', 1);
      VhodJeVrednost_prm  := ReadString('PARAMETRI','VHOD JE VREDNOST','0') = '1';
      OtrokStar_prm       := ReadInteger('PARAMETRI','KUHINJ OTROK STAR', 12);

      Free;
    end;
end;

//-------------------------------------------------------------------------

procedure TdmPyTVToRec.PrenosTel_ToCentrala;
var
  TelAI : Integer;
begin
  try
    if not FileExists(potdocaracas_prm+'ROS_CARA.FTP') then Rewrite(rosToCaracas);
    Append(rosToCaracas);
    sqlTelPrij.Close;
    sqlTelPrij.Open;

    while not sqlTelPrij.Eof do begin
      TelAI := sqlTelPrijTELPRIJ_AI.AsInteger;


      sqlTelPrijTEL.AsString;
      case sqlTelPrijOPERACIJA.AsInteger of
        1 : CheckIn(sqlTelPrijTEL.AsString,'01',sqlTelPrijIMEGOSTA.AsString); { sprosti telefonsko številko }
        2 : CheckOut(sqlTelPrijTEL.AsString,'01',sqlTelPrijIMEGOSTA.AsString); { zakleni telefonsko številko }
        3 : ; { postavi bujenje }
        4 : ; { srosti bujenje }
      end;
      sqlTelPrijDATUM_URA.AsDateTime;


      TmpSQL.Exec('delete from TELPRIJ where TELPRIJ_AI='+IntToStr(TelAI), 'DBRECEPC');

      sqlTelPrij.Next;
    end;
  except

  end;
end;

//-------------------------------------------------------------------------

function TdmPyTVToRec.VpisiPTTImpulze(Telefon,Impulzi : LongInt; KlicSevilka : string;
                                DatumKlic,DatumKonca,DatumZapisa,Traja : TDateTime) : boolean;
var
  Prijava_id,Obrat_id,Soba_id,Cenik_ai : LongInt;
  CenaPTT : Double;
  PrenosGostuOK : boolean;

  procedure VpisiKlicVImpulze;
  var
    Impulzi_ai,Status,Prijava  : LongInt;
    CenaPTT_str : string;
  begin
    try
      Impulzi_ai:= dmAIPTT.NovaSifra('IMPULZI_AI');

      {DateTimeToString(Datum_1, 'dd.mm.yyyy hh:nn:ss' , DatumKlic);
      DateTimeToString(Datum_2, 'dd.mm.yyyy hh:nn:ss' , DatumKonca);
      DateTimeToString(Datum_3, 'dd.mm.yyyy hh:nn:ss' , DatumZapisa);
      DateTimeToString(Datum_4, 'dd.mm.yyyy hh:nn:ss' , Traja);}

      str(CenaPTT:13:2,CenaPTT_str);

      if (Prijava_id<>0) and PrenosGostuOK then begin
        Status := 1;
        Prijava:= Prijava_id;
      end
      else begin
        Status := 0;
        Prijava:= 0;
      end;

      TmpSQL.Exec('insert into IMPULZI '+
                  '(IMPULZI_AI,SOBA_ID,TELEFON_ID,KLICNA_ID,'+
                   'DATUM_KLICA,IMPULZI,URA_TRAJANJE,URA_KONEC,CENA,'+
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
                               Kolicina : LongInt; CenaStor : Double;
                               Racun,Izvor : LongInt) : boolean;
  var
    Pozicija,ObracStor : LongInt;
    Sedaj : TDateTime;
    CenaStor_str : string;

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

      TmpSQL.Query('select TIP_GOST.NAC_OBR_STORITEV,PRIJAVA.ALI_ZASEDA_LEZ from TIP_GOST,PRIJAVA'+
                  ' where TIP_GOST.TIP_GOST_ID = PRIJAVA.TIP_GOST_ID'+
                    ' and PRIJAVA.OBRAT_ID = '+IntToStr(ObratID)+
                    ' and PRIJAVA.PRIJAVA_ID = '+IntToStr(PrijavaID), 'DBRECEPC');

      if (not TmpSQL.Prazno) then begin
        Result := TmpSQL.SQL.FieldByName('ALI_ZASEDA_LEZ').AsString = 'N';
        Obrac  := TmpSQL.SQL.FieldByName('NAC_OBR_STORITEV').AsInteger;
      end;
    end;

  begin
    Result := false;

    try
      if DovoljenPrenos(ObracStor) then begin
        {ObracStor := NacinObracunaStoritve;}
        Sedaj := Now;
        str(CenaStor:13:2,CenaStor_str);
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
                             '705' +','+
                              CenaStor_str+','+
                             '0' +','+
                              IntToStr(Racun)+','+
                              IntToStr(Izvor)+')', 'DBRECEPC');
        Result := true;
      end;
    except
    end;
  end;


  procedure PostaviStevilkoSobe;
  begin
    try
      TmpSQL.Query('select PROSTOR_ID,OBRAT_ID from PROSTOR'+
                   ' where TEL='+IntToStr(Telefon) +
                   ' union '+
                   'select PROSTOR_ID,OBRAT_ID from PROSTOR_TEL'+
                   ' where TEL='+IntToStr(Telefon), 'DBRECEPC');

      if (not TmpSQL.Prazno) AND
         (TmpSQL.SQL.FieldByName('PROSTOR_ID').AsInteger<>0) then begin
        Soba_id := TmpSQL.SQL.FieldByName('PROSTOR_ID').AsInteger;
        Obrat_id := TmpSQL.SQL.FieldByName('OBRAT_ID').AsInteger;
      end;
    except
    end;
  end;

  procedure PostaviPrijavoGosta;
  begin
    try
      TmpSQL.Query('select PRIJAVA_ID from PREMESTITEV '+
                    'where OBRAT_ID = '+IntToStr(Obrat_id)+
                     ' and VRSTA_STORITVE = 3'+
                     ' and PRIJAVLJEN = '+#39+'D'+#39+
                     ' and STATUS = '+#39+'A'+#39+
                     ' and PROSTOR_ID = '+IntToStr(Soba_id), 'DBRECEPC');

      if (not TmpSQL.Prazno) AND
         (TmpSQL.SQL.FieldByName('PRIJAVA_ID').AsInteger<>0) then
        Prijava_id := TmpSQL.SQL.FieldByName('PRIJAVA_ID').AsInteger;
    except
    end;
  end;

begin
  Result := false;
  Obrat_id   := 0;
  Soba_id    := 0;
  Prijava_id := 0;
  PrenosGostuOK := false;

  Obrat_id   := TekociObrat_prm;

  PostaviStevilkoSobe;

  if Soba_id<>0 then
    PostaviPrijavoGosta;

  CenaPTT := CenaStoritveNaDan(IND_CENIK,Obrat_id,Dodatne,SifraPTT_prm,SifraTolar,
                               Date, Cenik_ai);

  if (Prijava_id<>0) then
    PrenosGostuOK := VpisStoritveGostuOK(Prijava_id,Obrat_id,Dodatne,SifraPTT_prm,
                                         Cenik_ai,Impulzi,CenaPTT,IND_CENIK,0);

  VpisiKlicVImpulze;


  Result := true;
end;

//---------------------------------------------------------------------------

function TdmPyTVToRec.SprostiSobo(Telefon : LongInt) : boolean;
begin
  Result := false;
  try
    TmpSQL.Exec('update PROSTOR set STATUS_PROSTOR = 0'+
                ' where TEL='+IntToStr(Telefon)+
                  ' and STATUS_PROSTOR=2', 'DBRECEPC');

    Result := true;
  except
  end;
end;


procedure TdmPyTVToRec.dmPyTVToRecCreate(Sender: TObject);
begin
  TmpSQL := TdmSQL.Create(nil);
end;

end.
