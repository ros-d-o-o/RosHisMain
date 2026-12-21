unit DataPyTVToRec;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, Db, 
  Caracas, Global_params, frmMain, DataSQL, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmPyTVToRec = class(TDataModule)
    sqlNoviGosti: TFDQuery;
    sqlNoviGostiPROSTOR_ID: TFloatField;
    sqlNoviGostiPRIHOD: TDateTimeField;
    sqlNoviGostiPRIIMEK: TStringField;
    sqlNoviGostiIME: TStringField;
    sqlNoviGostiJEZIK: TStringField;
    sqlNoviGostiTITULA: TStringField;
    sqlNoviGostiSTATUS: TStringField;
    sqlTelPrij: TFDQuery;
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
    sqlNoviGostiOZNAKA: TStringField;
    sqlRezSob: TFDQuery;
    sqlRezSobPROSTOR_ID: TFloatField;
    sqlRacun: TFDQuery;
    sqlRacunRACUN_ID: TFloatField;
    sqlRacunDATUM_RACUNA: TDateTimeField;
    sqlRacunZNESEK_RACUNA: TFloatField;
    sqlRacunDOLG_RACUNA: TFloatField;
    sqlRacunVR_PROC_POPUST_1: TFloatField;
    sqlRacunVR_PROC_POPUST_2: TFloatField;
    sqlRacunVR_PROC_POPUST_3: TFloatField;
    sqlRacunVR_PROC_POPUST_4: TFloatField;
    sqlRacunZNESEK_POPUST_1: TFloatField;
    sqlRacunZNESEK_POPUST_2: TFloatField;
    sqlRacunZNESEK_POPUST_3: TFloatField;
    sqlRacunZNESEK_POPUST_4: TFloatField;
    sqlRacunHOTEL_PROST: TFloatField;
    sqlRacunPrij: TFDQuery;
    sqlPrijava: TFDQuery;
    sqlPrijavaVRSTA_STORITVE: TFloatField;
    sqlPrijavaPRIJAVLJEN: TStringField;
    sqlPrijavaSTATUS: TStringField;
    sqlPrijavaNAC_OBR_STORITEV: TFloatField;
    sqlPrijavaDAT_ZAC: TDateTimeField;
    sqlPrijavaDAT_KON: TDateTimeField;
    sqlPrijavaCENA_SIT: TFloatField;
    sqlPrijavaKOLICINA: TFloatField;
    sqlPrijavaCENA_VLT: TFloatField;
    sqlPrijavaVALUTA_ID: TFloatField;
    sqlPrijavaOBLIKA_STORITVE: TFloatField;
    sqlPrijave_v_sobi: TFDQuery;
    sqlPrijave_v_sobiPRIJAVA_ID: TFloatField;
    sqlTelPrijSPOROCILO: TStringField;
    sqlGosti_v_sobi: TFDQuery;
    sqlGosti_v_sobiIMEGOSTA: TStringField;
    sqlGosti_v_sobiPROSTOR_ID: TFloatField;
    sqlGosti_v_sobiPRIJAVA_ID: TFloatField;
    sqlPrijSobe: TFDQuery;
    sqlPrijSobePROSTOR_ID: TFloatField;
    sqlPrijSobePRIJAVA: TFloatField;
    sqlPrijSobeIMEGOSTA: TStringField;
    sqlPrijSobePRIIMEK: TStringField;
    sqlPrijSobeIME: TStringField;
    sqlPrijSobeJEZIK: TStringField;
    sqlPrijSobeTITULA: TStringField;
    sqlPrijSobeSTATUS: TStringField;
    sqlPyTvGuestStat: TFDQuery;
    sqlPyTvGuestStatTELPRIJ_AI: TFloatField;
    sqlPyTvGuestStatOPERACIJA: TStringField;
    sqlPyTvGuestStatIMEGOSTA: TStringField;
    sqlPyTvGuestStatSTATUS: TStringField;
    sqlPyTvGuestStatJEZIK: TStringField;
    procedure dmPyTVToRecCreate(Sender: TObject);
  private
    { Private declarations }
    TmpSQL : TdmSQL;
    setRoom1, setRoom2, persMsg: TextFile;
    recToWrite: String;
    rezObdelanoCNS, rezPrenosCNS: Boolean;
  public
    { Public declarations }
    TekociObrat_prm, OtrokStar_prm : Integer;
    VhodJeVrednost_prm : boolean;
    DecodeStor_prm,DecodeSM_prm : string;

    function InitSQL: Boolean;

    function VpisiPyTVToRec(Soba: Integer; Vrednost : Double; valuta, storitevId: Integer; DatumPyTV : TDateTime) : boolean;
    procedure InicializirajParametre;
    procedure Prenos_CheckIn;
    function MsgRead(roomNumber:Integer): Boolean;
    procedure PrenosTel_ToCentrala(const STX, ETX, FS: char; var slEONA, slBBSM, slEclipse, slAHL: TStringList);

    procedure PrenosRezSob_ToCNS;

    function VpisiPTTImpulze(Telefon,Impulzi : LongInt; KlicSevilka : string;
                             DatumKlic,DatumKonca,DatumZapisa,Traja : TDateTime; znesek: Double) : boolean;
    function VpisiMiniBarToRec(Telefon,Soba,Koda,Kolicina : Integer) : boolean;
    function SprostiSobo(Telefon,Status : LongInt) : boolean;

    function RoomBill(Soba : integer) : boolean;
    function RoomBillFidelio(const Soba : Integer; const STX, ETX, FS: Char) : TStringList;
    function RoomBillSL(const Soba : Integer) : TStringList;

    function SeznamGostovSobe(Blagajna: String; Obrat,Soba : Integer) : boolean;
    function VpisiGastroToRec(Obrat,Prijava : integer; St_Kase, St_Racuna : Integer; St_stor, ZNESEK : Double) : boolean;

    function RefreshPyTV: Boolean;
    function RefreshPyTVFidelio(const STX, ETX, FS: char; const system:String): TStringList;

    function GetGuestsForPayTV(const roomNumber: Integer): TStringList;
    function GetMessageForPayTV(const roomNumber: Integer): TStringList;
  end;

var
  dmPyTVToRec: TdmPyTVToRec;

  toMENPyTV: TextFile;



implementation

uses
  AppGlob, IniFiles, DataAutoincPTT, DataTecaji, DataAITelPrij, StrFunc;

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


function TdmPyTVToRec.InitSQL: Boolean;
begin
  if vecSistemov_prm='1' then
  begin
    sqlTelPrij.Close;
    sqlTelPrij.SQL.Text:='select * from TELPRIJ where OBRAT_ID=:Obrat and nvl(prijavljen,'' '')<>''Z''';

    sqlPrijSobe.Close;
    {sqlPrijSobe.SQL.Text:='select PROSTOR_ID, Min(PRIJAVA_ID) PRIJAVA from (select PROSTOR_ID,PRIJAVA_ID from PREMESTITEV where VRSTA_STORITVE = 3 and STATUS = ''A'' and PRIJAVLJEN = ''D'' and OBRAT_ID=:Obrat) P group by PROSTOR_ID';}



   sqlPrijSobe.SQL.Text:='select S.PROSTOR_ID, P.PRIJAVA, P.IMEGOSTA, P.PRIIMEK, P.IME, P.JEZIK, P.TITULA, P.STATUS from '
                         +'(select PROSTOR.PROSTOR_ID from PROSTOR '
                         +'where OBRAT_ID = :Obrat) S, '
                         +'( select PREMESTITEV.PROSTOR_ID,PRIJAVA.PRIJAVA_ID PRIJAVA, '
                         +'GOST.NAZIV IMEGOSTA, '
                         +'Decode(GOST.PRIIMEK, '''', GOST.NAZIV, GOST.PRIIMEK) PRIIMEK, GOST.IME, '
                         +'Decode(DRZAVA.OZNAKA,''IT'',''Sig/Sigra'',''SI'',''G./Ga.'',''YU'',''G-din/G-ða'',''SCG'',''G-din/G-ða'',''HR'',''G-din/G-ða'',''Mr/Mrs'') TITULA, '
		         +'Decode(DRZAVA.OZNAKA,''IT'',''ITA'',''SI'',''SLO'',''YU'',''SRB'',''SCG'',''SRB'',''HR'',''HR'',''ENG'') JEZIK, '
                         +'Decode(Sign(Trunc(SysDate) - GOST.DAT_ROJSTVA - (12 * 365)),-1,''B'',''A'') STATUS '
                         +'from PRIJAVA,PREMESTITEV,GOST,DRZAVA,JEZIKOVNA_SKUPINA '
                         +'where PRIJAVA.GOST_ID=GOST.GOST_ID '
                         +'and GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID '
                         +'and DRZAVA.PRIVZET_JEZIK_SK = JEZIKOVNA_SKUPINA.JEZIKOVNA_SKUPINA '
                         +'and PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID '
                         +'and PREMESTITEV.OBRAT_ID = PRIJAVA.OBRAT_ID '
                         +'and PREMESTITEV.VRSTA_STORITVE = 3 '
                         +'and PREMESTITEV.STATUS = ''A'' '
                         +'and PREMESTITEV.PRIJAVLJEN = ''D'' '
                         +'and PREMESTITEV.OBRAT_ID = :Obrat '
                         +') P '
                         +'where S.PROSTOR_ID=P.PROSTOR_ID(+)';


  end else
  begin
    sqlTelPrij.Close;
    sqlTelPrij.SQL.Text:='select * from TELPRIJ where nvl(prijavljen,'' '')<>''Z''';

    sqlPrijSobe.Close;
    {sqlPrijSobe.SQL.Text:='select PROSTOR_ID, Min(PRIJAVA_ID) PRIJAVA from (select PROSTOR_ID,PRIJAVA_ID from PREMESTITEV where VRSTA_STORITVE = 3 and STATUS = ''A'' and PRIJAVLJEN = ''D'') P group by PROSTOR_ID';}

    sqlPrijSobe.SQL.Text:='select S.PROSTOR_ID, P.PRIJAVA, P.IMEGOSTA, P.PRIIMEK, P.IME, P.JEZIK, P.TITULA, P.STATUS from '
                         +'(select PROSTOR.PROSTOR_ID from PROSTOR '
                         +') S, '
                         +'( '
                         +' select PREMESTITEV.PROSTOR_ID,PRIJAVA.PRIJAVA_ID PRIJAVA, '
                         +'GOST.NAZIV IMEGOSTA, '
                         +'Decode(GOST.PRIIMEK, '''', GOST.NAZIV, GOST.PRIIMEK) PRIIMEK, GOST.IME, '
                         +'Decode(DRZAVA.OZNAKA,''IT'',''Sig/Sigra'',''SI'',''G./Ga.'',''YU'',''G-din/G-ða'',''SCG'',''G-din/G-ða'',''HR'',''G-din/G-ða'',''Mr/Mrs'') TITULA, '
		         +'Decode(DRZAVA.OZNAKA,''IT'',''ITA'',''SI'',''SLO'',''YU'',''SRB'',''SCG'',''SRB'',''HR'',''HR'',''ENG'') JEZIK, '
                         +'Decode(Sign(Trunc(SysDate) - GOST.DAT_ROJSTVA - (12 * 365)),-1,''B'',''A'') STATUS '
                         +'from PRIJAVA,PREMESTITEV,GOST,DRZAVA,JEZIKOVNA_SKUPINA '
                         +'where PRIJAVA.GOST_ID=GOST.GOST_ID '
                         +'and GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID '
                         +'and DRZAVA.PRIVZET_JEZIK_SK = JEZIKOVNA_SKUPINA.JEZIKOVNA_SKUPINA '
                         +'and PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID '
                         +'and PREMESTITEV.VRSTA_STORITVE = 3 '
                         +'and PREMESTITEV.STATUS = ''A'''
                         +'and PREMESTITEV.PRIJAVLJEN = ''D'' '
                         +') P '
                         +'where S.PROSTOR_ID=P.PROSTOR_ID(+) ';

  end;
end;

procedure TdmPyTVToRec.Prenos_CheckIn;
var
  D1,T1,DatumOd,DatumDo : TDateTime;
  Titula,Jezik : string;

  procedure PostaviTermine;
  var
    AsciiFile:TextFile;
  begin
    D1 := Date;
    T1 := EncodeTime(0,0,0,0);

    if not FileExists(workPath_prm+'PTVPREN.TXT') then begin
      AssignFile(AsciiFile,workPath_prm+'PTVPREN.TXT');
      Rewrite(AsciiFile);
      system.Reset(AsciiFile);
      system.Append(AsciiFile);
      Write(AsciiFile,'[PARAMETRI]');
      Flush(AsciiFile);
      CloseFile(AsciiFile);
    end
    else begin
      with TIniFile.Create(workPath_prm+'PTVPREN.TXT') do begin
        D1:=StrToDate(ReadString('PARAMETRI','PRENOS_ZADNJI_DATUM',DateToStr(D1)));
        T1:=StrToTime(ReadString('PARAMETRI','PRENOS_ZADNJI_URA',TimeToStr(T1)));
        Free;
      end;
    end;

    T1 := T1 - EncodeTime(0,5,0,0);
    DatumOd := Int(D1) + Frac(T1);
    DatumDo := Now;
  end;

  procedure ZapisiTermin;
  begin
    try
      with TIniFile.Create(workPath_prm+'PTVPREN.TXT') do begin
        WriteString('PARAMETRI','PRENOS_ZADNJI_DATUM',DateToStr(DatumDo));
        WriteString('PARAMETRI','PRENOS_ZADNJI_URA',TimeTostr(DatumDo));
        Free;
      end;
    except
    end;
  end;

begin
  try
    PostaviTermine;

    AssignFile(setRoom1,potPyTVVDA_prm+'SETROOM.TXT');
    if not FileExists(potPyTVVDA_prm+'SETROOM.TXT') then Rewrite(setRoom1);
    Append(setRoom1);

    if CNSVDA_prm = '1' then
    begin
      AssignFile(setRoom2,potPyTVVDA_prm+'SETROOM2.TXT');
      if not FileExists(potPyTVVDA_prm+'SETROOM2.TXT') then Rewrite(setRoom2);
      Append(setRoom2);
    end;

    sqlNoviGosti.Close;
    sqlNoviGosti.ParamByName('Obrat').AsInteger := TekociObrat_prm;
    sqlNoviGosti.ParamByName('Datum').AsDateTime := DatumOd;
    sqlNoviGosti.ParamByName('Otrok').AsInteger:= OtrokStar_prm;
    sqlNoviGosti.Open;


    while not sqlNoviGosti.Eof do begin

      {CheckOut}
      recToWrite :=PFDChr('$CHECKOUT',10,' ')+
       PFDChr(Trim(sqlNoviGostiPROSTOR_ID.AsString),5,' ');
      Writeln(setRoom1,recToWrite);
      if CNSVDA_prm = '1' then Writeln(setRoom2,recToWrite);
      recToWrite:='';

      {CheckIn}

      if sqlNoviGostiOZNAKA.AsString = 'IT' then begin
        Titula := 'Sig/Sigra';
        Jezik  := 'ENG';
      end
      else if sqlNoviGostiOZNAKA.AsString = 'SI' then begin
        Titula := 'G. / Ga.';
        Jezik  := 'GER';
      end
      else if (sqlNoviGostiOZNAKA.AsString = 'YU') OR
              (sqlNoviGostiOZNAKA.AsString = 'HR' ) then begin
        Titula := 'G-din/G-ða';
        Jezik  := 'FRA';
      end
      else begin
        Titula := 'Mr. / Mrs.';
        Jezik  := 'ITA';
      end;

      recToWrite := PFDChr('$CHECKIN',10,' ')+
       PFDChr(Trim(sqlNoviGostiPROSTOR_ID.AsString),5,' ')+
       {PFDChr(Trim(sqlNoviGostiIME.AsString),30,' ')+}
       PFDChr('',30,' ')+
       PFDChr(Trim(sqlNoviGostiPRIIMEK.AsString),30,' ')+
       {PFDChr(Trim(sqlNoviGostiJEZIK.AsString),3,' ')+
       PFDChr(Trim(sqlNoviGostiTITULA.AsString),10,' ')+}
       PFDChr(Jezik,3,' ')+
       PFDChr(Titula,10,' ')+
       {PFDChr(Trim(sqlNoviGostiSTATUS.AsString),1,' ')+}
       PFDChr('A',1,' ')+
       PFDChr('VDA',20,' ')+'1';
      Writeln(setRoom1,recToWrite);
      if CNSVDA_prm = '1' then Writeln(setRoom2,recToWrite);
      recToWrite:='';

      sqlNoviGosti.Next;
    end;

    CloseFile(setRoom1);
    if CNSVDA_prm = '1' then CloseFile(setRoom2);
    ZapisiTermin;
  except
    Form1.EdStatPyTVVDA.Color:=clRed;
  {$I-}
    CloseFile(setRoom1);
    if CNSVDA_prm = '1' then CloseFile(setRoom2);
   {$I+}
  end;
end;



function TdmPyTVToRec.VpisiPyTVToRec(Soba: Integer; Vrednost: Double; valuta, storitevId: integer; DatumPyTV : TDateTime) : boolean;
var
  Prijava_id,Obrat_id,Soba_id,Cenik_ai, Kolicina : LongInt;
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


  function VpisStoritveGostuOK(PrijavaID,ObratID,Vrsta,Storitev,CenikAI, valuta : LongInt;
                               Kolicina : LongInt; CenaStor : Double;
                               Racun,Izvor : LongInt) : boolean;
  var
    Pozicija,ObracStor : LongInt;
    Sedaj : TDateTime;
    CenaStorSIT_str,CenaStor_str : string;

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

      TmpSQL.Query('select TIP_GOST.NAC_OBR_STORITEV,PRIJAVA.DAT_PRI from TIP_GOST,PRIJAVA'+
                  ' where TIP_GOST.TIP_GOST_ID = PRIJAVA.TIP_GOST_ID'+
                    ' and PRIJAVA.OBRAT_ID = '+IntToStr(ObratID)+
                    ' and PRIJAVA.PRIJAVA_ID = '+IntToStr(PrijavaID), 'DBRECEPC');

      if (not TmpSQL.Prazno) then begin
        Result := (Int(TmpSQL.SQL.FieldByName('DAT_PRI').AsDateTime) <= DatumPyTV);       // Igor 08.08.2007
        Obrac  := TmpSQL.SQL.FieldByName('NAC_OBR_STORITEV').AsInteger;
      end;
    end;


  begin
    Result := false;

  //preklop Valute (blokiraj vpis)
  if preklopValute_prm and (strToDateTime(casPreklopaValute_prm) < Now()) and (Now() < strToDateTime(casPreklopaValute_prm) + strToTime(mrtviCasPreklopaValute_prm)) then
  begin
    Result := false;
    Exit;
  end;


    try
      if DovoljenPrenos(ObracStor) then begin       // Igor 08.08.2007
        {ObracStor := NacinObracunaStoritve;}
        Sedaj := Now;
        if valuta=vodilnaValuta_prm then begin
          str(CenaStor:13:2,CenaStorSIT_str);
          str(0,CenaStor_str);
        end
        else begin
          str(0,CenaStorSIT_str);
          str(CenaStor:13:2,CenaStor_str);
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
                              IntToStr(valuta) +','+     //JH podpora za veè valut
                              CenaStorSIT_str+','+
                              CenaStor_str+','+
                              IntToStr(Racun)+','+
                              IntToStr(Izvor)+')', 'DBRECEPC');
        Result := true;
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


  //Obrat_id   := TekociObrat_prm;
  try
    if obratIzSobe_prm = '1' then
    begin
      TmpSQL.Query('select OBRAT_ID from PROSTOR '+
                   'where PROSTOR_ID = '+IntToStr(Soba), 'DBRECEPC');
      Obrat_id := TmpSQL.SQL.FieldByName('OBRAT_ID').AsInteger;
    end else Obrat_id   := TekociObrat_prm;
  except
  end;
  Soba_id := Soba;

  if Soba_id<>0 then
    PostaviPrijavoGosta;

  if (Prijava_id<>0) then begin
    if VhodJeVrednost_prm then begin
      CenaPyTV := Vrednost;
      Kolicina := 1;
      Cenik_ai := 0;   // igor 22.09.2006
    end
    else begin
      Kolicina:= Trunc(Vrednost);
      CenaPyTV := CenaStoritveNaDan(IND_CENIK,Obrat_id,Dodatne,storitevId,SifraTolar,
                                    Date, Cenik_ai);
    end;

    Result := VpisStoritveGostuOK(Prijava_id,Obrat_id,Dodatne,storitevId,
                                  Cenik_ai,valuta,Kolicina,CenaPyTV,IND_CENIK,0);

  end;
end;


procedure TdmPyTVToRec.InicializirajParametre;
begin
  TekociObrat_prm   := 1;
  SifraPTT_prm      := 1;

  DecodeStor_prm := '-S-';
  DecodeSM_prm   := '-K';


  if IniFileName<>'' then
    with TIniFile.Create(IniFileName) do begin

      TekociObrat_prm     := ReadInteger('PARAMETRI','TekociObrat', 1);

      SifraPTT_prm        := ReadInteger('PARAMETRI','SIFRA PTT', 1);
      VhodJeVrednost_prm  := ReadString('PARAMETRI','VHOD JE VREDNOST','0') = '1';
      OtrokStar_prm       := ReadInteger('PARAMETRI','KUHINJ OTROK STAR', 12);

      DecodeStor_prm      := ReadString('PARAMETRI','DECODE STORITEV','-S-');
      DecodeSM_prm        := ReadString('PARAMETRI','DECODE KASA','-K-');


      Free;
    end;
end;

//-------------------------------------------------------------------------

function TdmPyTVToRec.MsgRead(roomNumber:Integer): Boolean;
var
  Obrat_id: Integer;

begin
  try
    if obratIzSobe_prm = '1' then
    begin
      TmpSQL.Query('select OBRAT_ID from PROSTOR '+
                   'where PROSTOR_ID = '+IntToStr(roomNumber), 'DBRECEPC');
      Obrat_id := TmpSQL.SQL.FieldByName('OBRAT_ID').AsInteger;
    end else Obrat_id   := TekociObrat_prm;

    if neBrisiPayTV_prm then TmpSQL.Exec('update TELPRIJ set PRIJAVLJEN=''Z''where PROSTOR_ID='+IntToStr(roomNumber)
     + ' and OBRAT_ID='+IntToStr(Obrat_id), 'DBRECEPC')
     else TmpSQL.Exec('delete from TELPRIJ where PROSTOR_ID='+IntToStr(roomNumber)
                +' and OBRAT_ID='+IntToStr(Obrat_id), 'DBRECEPC');
    Result:= True;
  except
    Result:= False;
  end;
end;


procedure TdmPyTVToRec.PrenosTel_ToCentrala(const STX, ETX, FS: char; var slEONA, slBBSM, slEclipse, slAHL: TStringList);
var
  TelAI : Integer;
  caracasOK, cnsOK, ptvOK : Boolean;
  tmpString, caracasError: String;
  lastProstor: Integer;
  sl1: TStringList;
  sl2: TStringList;
  slTel: TStringList;

begin
  busy:= true;
  try
    caracasOK:= True;
    cnsOK:= True;
    ptvOK:= True;
    sl1:= TStringList.Create;
    sl2:= TStringList.Create;
    slTel:= TStringList.Create;

    if citajCaracas_prm='1' then begin
      try
        Form1.EdStatCaracas.Color:=clLime;
        if not FileExists(potdocaracas_prm+'ROS_CARA.FTP') then Rewrite(rosToCaracas);
        Append(rosToCaracas);
        caracasOK:= True;
      except
        caracasOK:=False;
        caracasError:= 'Can''t create file';
      end;
    end;

    if citajPyTVVDA_prm='1' then begin
      try
        Form1.EdStatPyTVVDA.Color:=clLime;
        AssignFile(setRoom1,potPyTVVDA_prm+'SETROOM.TXT');
        if not FileExists(potPyTVVDA_prm+'SETROOM.TXT') then
         Rewrite(setRoom1);
        Append(setRoom1);
        AssignFile(persMsg,potPyTVVDA_prm+'PERSMSG.TXT');
        if not FileExists(potPyTVVDA_prm+'PERSMSG.TXT') then
         Rewrite(persMsg);
        Append(persMsg);
        if CNSVDA_prm = '1' then
        begin
          AssignFile(setRoom2,potPyTVVDA_prm+'SETROOM2.TXT');
          if not FileExists(potPyTVVDA_prm+'SETROOM2.TXT') then
           Rewrite(setRoom2);
          Append(setRoom2);
        end;
      except
        ptvOK:=False;
      end;
    end;

    if citajPyTVMEN_prm='1' then begin
      try
        Form1.EdStatPyTVMEN.Color:=clLime;
        AssignFile(toMENPyTV,potPyTVMEN_prm+'toMENPyTV.TXT');
        if not FileExists(potPyTVMEN_prm+'toMENPyTV.TXT') then
         Rewrite(toMENPyTV);
        try
          Append(toMENPyTV);
        except
        end;
      except
        ptvOK:=False;
      end;

    end;


    if citajCNS_prm='1' then
    begin
      Form1.EdStatCNS.Color:=clLime;

    end;


    sqlTelPrij.Close;
    if vecSistemov_prm='1' then sqlTelPrij.paramByName('Obrat').AsInteger:=TekociObrat_prm;
    sqlTelPrij.Open;

    while not sqlTelPrij.Eof do begin
      TelAI := sqlTelPrijTELPRIJ_AI.AsInteger;

      if (citajCaracas_prm='1') and (caracasOK)  then
      begin {bere OPERACIJE za CARACAS}
        try
          case sqlTelPrijOPERACIJA.AsInteger of
            1 : if CheckIn(sqlTelPrijTEL.AsString,{drzava}'01',sqlTelPrijIMEGOSTA.AsString) then
                begin
                  caracasOK:= true;
                end else
                begin
                  caracasError:='Can''t write CheckIn to file.';
                  caracasOK:= False;
                end; { sprosti telefonsko številko }
            2 : if CheckOut(sqlTelPrijTEL.AsString,{drzava}'01',sqlTelPrijIMEGOSTA.AsString) then
                begin
                  caracasOK:= true;
                end else
                begin
                  caracasError:='Can''t write CheckOut to file.';
                  caracasOK:= False;
                end; { zakleni telefonsko številko }
            3 : if WakeUp(sqlTelPrijTEL.AsString, sqlTelPrijDATUM_URA.AsDateTime,'1',{za vsak dan}False) then
                begin
                  caracasOK:= true;
                end else
                begin
                  caracasError:='Can''t write Set WakeUp to file.';
                  caracasOK:= False;
                end; { postavi bujenje }
            4 : if WakeUp(sqlTelPrijTEL.AsString, sqlTelPrijTEL.AsDateTime,'0',{za vsak dan}False) then
                begin
                  caracasOK:= true;
                end else
                begin
                  caracasError:='Can''t write Clear WakeUp to file.';
                  caracasOK:= False;
                end; { sprosti bujenje }
          end;
        except
          caracasOK:=False;
        end;
      end;

      if citajPCTC_prm='1' then
      begin {bere OPERACIJE za PCTC}
        try
          case sqlTelPrijOPERACIJA.AsInteger of
            1 : slTel.Add('K' + PFDChr(sqlTelPrijTEL.AsString, 6, ' ') + '1'); { sprosti telefonsko številko }
            2 : slTel.Add('C' + PFDChr(sqlTelPrijTEL.AsString, 6, ' ')); { zakleni telefonsko številko }
            3 : slTel.Add('B' + PFDChr(sqlTelPrijTEL.AsString,6,' ') + FormatDateTime('HH:NN',sqlTelPrijDATUM_URA.AsDateTime)); { postavi bujenje }
            4 : slTel.Add('B' + PFDChr(sqlTelPrijTEL.AsString,6,' ')); { sprosti bujenje }
          end;
        except

        end;
      end;

      if (citajAHL_prm='1') and ahlConnected then
      begin {bere OPERACIJE za AHL}
        try
          case sqlTelPrijOPERACIJA.AsInteger of
            1 : slTel.Add('A'
                         + LeftPadChr(sqlTelPrijTEL.AsString, 5, ' ')
                         + LeftPadChr('N', 1, ' ')
                         + PFDChr(sqlTelPrijIMEGOSTA.AsString, 20, ' ')
                         + PFDChr('1', 1, ' ')
                         + PFDChr(' ', 1, ' ')
                         + '   ' //gorup
                         + LeftPadChr(sqlTelPrijTEL.AsString, 4, '9')
                         + LeftPadChr('3', 2, ' ')
                         + LeftPadChr('0.00', 9, ' ')
                         + PFDChr(' ', 1, ' ')
                         + PFDChr(' ', 5, ' ')
                         + PFDChr('0', 1, ' ')); { sprosti telefonsko številko }
            2 : slTel.Add('D'
                         + LeftPadChr(sqlTelPrijTEL.AsString, 5, ' ')); { zakleni telefonsko številko }
            3 : slTel.Add('A'
                         + LeftPadChr(sqlTelPrijTEL.AsString, 5, ' ')
                         + LeftPadChr(' ', 1, ' ')
                         + PFDChr(sqlTelPrijIMEGOSTA.AsString, 20, ' ')
                         + PFDChr(' ', 1, ' ')
                         + PFDChr(' ', 1, ' ')
                         + '   ' //gorup
                         + LeftPadChr(sqlTelPrijTEL.AsString, 4, '0')
                         + LeftPadChr(' ', 2, ' ')
                         + LeftPadChr(' ', 9, ' ')
                         + PFDChr(' ', 1, ' ')
                         + FormatDateTime('HHNN ',sqlTelPrijDATUM_URA.AsDateTime)
                         + PFDChr('0', 1, ' ')); { postavi bujenje }
            4 : slTel.Add('A'
                         + LeftPadChr(sqlTelPrijTEL.AsString, 5, ' ')
                         + LeftPadChr(' ', 1, ' ')
                         + PFDChr(sqlTelPrijIMEGOSTA.AsString, 20, ' ')
                         + PFDChr(' ', 1, ' ')
                         + PFDChr(' ', 1, ' ')
                         + '   ' //gorup
                         + LeftPadChr(sqlTelPrijTEL.AsString, 4, '0')
                         + LeftPadChr(' ', 2, ' ')
                         + LeftPadChr(' ', 9, ' ')
                         + PFDChr(' ', 1, ' ')
                         + FormatDateTime('HHNN ',sqlTelPrijDATUM_URA.AsDateTime)
                         + PFDChr('0', 1, ' ')); { sprosti bujenje }
          end;
        except

        end;
      end;

      if (citajINHOVA_prm='1') and inhovaConnected then
      begin {bere OPERACIJE za INHOVA}
        try
          case sqlTelPrijOPERACIJA.AsInteger of
            1 : slTel.Add('A'
                         + LeftPadChr(sqlTelPrijTEL.AsString, 5, ' ')
                         + LeftPadChr('N', 1, ' ')
                         + PFDChr(sqlTelPrijIMEGOSTA.AsString, 20, ' ')
                         + PFDChr('1', 1, ' ')
                         + PFDChr(' ', 1, ' ')
                         + '   ' //gorup
                         + LeftPadChr(sqlTelPrijTEL.AsString, 4, '9')
                         + LeftPadChr('3', 2, ' ')
                         + LeftPadChr('0.00', 9, ' ')
                         + PFDChr(' ', 1, ' ')
                         + PFDChr(' ', 5, ' ')
                         + PFDChr('0', 1, ' ')); { sprosti telefonsko številko }
            2 : slTel.Add('D'
                         + LeftPadChr(sqlTelPrijTEL.AsString, 5, ' ')); { zakleni telefonsko številko }
            3 : slTel.Add('A'
                         + LeftPadChr(sqlTelPrijTEL.AsString, 5, ' ')
                         + LeftPadChr(' ', 1, ' ')
                         + PFDChr(sqlTelPrijIMEGOSTA.AsString, 20, ' ')
                         + PFDChr(' ', 1, ' ')
                         + PFDChr(' ', 1, ' ')
                         + '   ' //gorup
                         + LeftPadChr(sqlTelPrijTEL.AsString, 4, '0')
                         + LeftPadChr(' ', 2, ' ')
                         + LeftPadChr(' ', 9, ' ')
                         + PFDChr(' ', 1, ' ')
                         + FormatDateTime('HHNN ',sqlTelPrijDATUM_URA.AsDateTime)
                         + PFDChr('0', 1, ' ')); { postavi bujenje }
            4 : slTel.Add('A'
                         + LeftPadChr(sqlTelPrijTEL.AsString, 5, ' ')
                         + LeftPadChr(' ', 1, ' ')
                         + PFDChr(sqlTelPrijIMEGOSTA.AsString, 20, ' ')
                         + PFDChr(' ', 1, ' ')
                         + PFDChr(' ', 1, ' ')
                         + '   ' //gorup
                         + LeftPadChr(sqlTelPrijTEL.AsString, 4, '0')
                         + LeftPadChr(' ', 2, ' ')
                         + LeftPadChr(' ', 9, ' ')
                         + PFDChr(' ', 1, ' ')
                         + FormatDateTime('HHNN ',sqlTelPrijDATUM_URA.AsDateTime)
                         + PFDChr('0', 1, ' ')); { sprosti bujenje }
          end;
        except

        end;
      end;

      if citajCNS_prm='1' then
      begin {bere operacije za CNS}
        try
        {  case sqlTelPrijOPERACIJA.AsInteger of
            11: dmsql.exec('UPDATE ROS_CNSHR SET REZIM='+IntToStr(Stat_CheckIn_prm)+' WHERE SOBA_ID='+IntToStr(sqlTelPrijPROSTOR_ID.asinteger),'DBRECEPC');
            12: dmsql.exec('UPDATE ROS_CNSHR SET REZIM='+IntToStr(Stat_CheckOut_prm)+' WHERE SOBA_ID='+IntToStr(sqlTelPrijPROSTOR_ID.asinteger),'DBRECEPC');
          end; }
          cnsOK:=True;
        except
          cnsOK:=False;
        end;
      end;


      if citajPyTVVDA_prm='1' then
      begin {bere operacije za PyTV}
        try
          case sqlTelPrijOPERACIJA.AsInteger of
            11 : begin
                 recToWrite :=PFDChr('$CHECKOUT',10,' ')+
                  PFDChr(Trim(sqlTelPrijPROSTOR_ID.AsString),5,' ')+
                  {PFDChr(Trim(sqlTelPrijIME.AsString),30,' ')+}
                  PFDChr('',30,' ')+
                  PFDChr('',30,' ')+
                  PFDChr('',3,' ')+
                  PFDChr('',10,' ')+
                  PFDChr('',1,' ')+
                  PFDChr('VDA',20,' ')+'1';
                 Writeln(setRoom1,recToWrite);
                 if CNSVDA_prm = '1' then Writeln(setRoom2,recToWrite);

                 recToWrite := PFDChr('$CHECKIN',10,' ')+
                  PFDChr(Trim(sqlTelPrijPROSTOR_ID.AsString),5,' ');
                  {PFDChr(Trim(sqlTelPrijIME.AsString),30,' ')+}

                  if napolniImePriimekVDA_prm then recToWrite:= recToWrite + PFDChr(Trim(sqlTelPrijPRIIMEK.AsString),30,' ')
                   else recToWrite:= recToWrite + PFDChr('',30,' ');

                  recToWrite:= recToWrite + PFDChr(Trim(sqlTelPrijPRIIMEK.AsString),30,' ');

                 if (PFDChr(Trim(sqlTelPrijJEZIK.AsString),3,' ')='SRB') and (vdaSrbToCro_prm) then  recToWrite:= recToWrite + 'CRO'
                  else recToWrite:= recToWrite + PFDChr(Trim(sqlTelPrijJEZIK.AsString),3,' ');

                 recToWrite:= recToWrite +
                  PFDChr(Trim(sqlTelPrijTITULA.AsString),10,' ')+
                  PFDChr(Trim(sqlTelPrijSTATUS.AsString),1,' ')+
                  PFDChr('VDA',20,' ')+'1';
                 Writeln(setRoom1,recToWrite);
                 if CNSVDA_prm = '1' then Writeln(setRoom2,recToWrite);
                 recToWrite:='';

               end;

            21 : begin

                   if (sqlTelPrijSTATUS.AsString = 'A')or(sqlTelPrijSTATUS.AsString = 'B')or(sqlTelPrijSTATUS.AsString = 'N')  then
                    if ((sqlTelPrijPRIJAVLJEN.AsString <> 'X')and(sqlTelPrijPRIJAVLJEN.AsString <> 'Z')) then
                    begin {blokada za Pay TV}
                      recToWrite := PFDChr('$CHECKIN',10,' ')+
                       PFDChr(Trim(sqlTelPrijPROSTOR_ID.AsString),5,' ');
                      // PFDChr(Trim(sqlTelPrijIME.AsString),30,' ')+
                       if napolniImePriimekVDA_prm then recToWrite:= recToWrite + PFDChr(Trim(sqlTelPrijPRIIMEK.AsString),30,' ')
                       else recToWrite:= recToWrite + PFDChr('',30,' ');

                       recToWrite:= recToWrite + PFDChr(Trim(sqlTelPrijPRIIMEK.AsString),30,' ');

                       if (PFDChr(Trim(sqlTelPrijJEZIK.AsString),3,' ')='SRB') and (vdaSrbToCro_prm) then  recToWrite:= recToWrite + 'CRO'
                       else recToWrite:= recToWrite + PFDChr(Trim(sqlTelPrijJEZIK.AsString),3,' ');

                       recToWrite:= recToWrite +PFDChr(Trim(sqlTelPrijTITULA.AsString),10,' ')+
                       PFDChr(Trim(sqlTelPrijSTATUS.AsString),1,' ')+
                       PFDChr('VDA',20,' ')+'1';
                      Writeln(setRoom1,recToWrite);

                      recToWrite:='';
                    end;

                   if (sqlTelPrijPRIJAVLJEN.AsString = 'A') then
                   begin  {sporoèilo}

                     recToWrite := PFDChr('$PERSMSG ',10,' ')+
                     PFDChr(Trim(sqlTelPrijPROSTOR_ID.AsString),5,' ')+
                     PFDChr(Copy(WordWrap(Trim(sqlTelPrijSPOROCILO.AsString),30,6),1,180),180,' ');

                     Writeln(persMsg,recToWrite);
                     if sqlTelPrijSPOROCILO.AsString='' then {zbriše sporoèila iz TELPRIJ}
                     begin
                       if sqlTelPrijPROSTOR_ID.AsInteger=0 then {delete vse}
                        else TmpSQL.Exec('delete from TELPRIJ where PROSTOR_ID='+sqlTelPrijPROSTOR_ID.AsString, 'DBRECEPC');
                     end;
                     {recToWrite := PFDChr('$CHECKIN',10,' ')+

                      PFDChr(Trim(sqlTelPrijPROSTOR_ID.AsString),5,' ')+
                      {PFDChr(Trim(sqlTelPrijIME.AsString),30,' ')+}
                      {PFDChr('',30,' ')+
                      PFDChr(Trim(sqlTelPrijPRIIMEK.AsString),30,' ')+
                      PFDChr(Trim(sqlTelPrijJEZIK.AsString),3,' ')+
                      PFDChr(Trim(sqlTelPrijTITULA.AsString),10,' ')+
                      PFDChr(Trim(sqlTelPrijSTATUS.AsString),1,' ')+
                      PFDChr('VDA',20,' ')+'1';
                     Writeln(setRoom1,recToWrite);}

                     recToWrite:='';
                   end;
               end;

            12: begin      {CheckOut}
                 recToWrite :=PFDChr('$CHECKOUT',10,' ')+
                  PFDChr(Trim(sqlTelPrijPROSTOR_ID.AsString),5,' ')+
                  {PFDChr(Trim(sqlTelPrijIME.AsString),30,' ')+}
                  PFDChr('',30,' ')+
                  PFDChr('',30,' ')+
                  PFDChr('',3,' ')+
                  PFDChr('',10,' ')+
                  PFDChr('',1,' ')+
                  PFDChr('VDA',20,' ')+'1';
                 Writeln(setRoom1,recToWrite);
                 if CNSVDA_prm = '1' then Writeln(setRoom2,recToWrite);
                end;
          end;
          ptvOK:=True;
        except
          ptvOK:=False;
        end;
      end;

      if citajPyTVMEN_prm='1' then
      begin {bere operacije za PyTV MEN}
        try
          case sqlTelPrijOPERACIJA.AsInteger of
            11 : begin  {chkIn}
                 (*if not (lastProstor = sqlTelPrijPROSTOR_ID.AsInteger) then   {samo prvo welcome sporoèilo pri veè gostih} *)
                 begin
                   lastProstor := sqlTelPrijPROSTOR_ID.AsInteger;
                   if enableVideo_prm= '1' then
                   begin {EnableVideoImmediately}
                     recToWrite:='23'+
                      LeftPadChr(Trim(sqlTelPrijPROSTOR_ID.AsString),5,'0');
                     Writeln(toMENPyTV,recToWrite);
                     recToWrite:='';
                   end;

                   recToWrite:='10'+
                    LeftPadChr(Trim(sqlTelPrijPROSTOR_ID.AsString),5,'0')+
                    PFDChr('',36,' ')+
                    PFDChr(ReplaceSumnike(Trim(sqlTelPrijPRIIMEK.AsString)),36,' ')+
                    PFDChr(Trim(DateTimeToDDMMYYs(Now+14)),8,' ');
                    if vic_prm = '1' then recToWrite:= recToWrite + 'Y' else recToWrite:= recToWrite + 'N';
                    if vco_prm = '1' then recToWrite:= recToWrite + 'Y' else recToWrite:= recToWrite + 'N';
                    recToWrite:= recToWrite +'0000';
                   if Trim(sqlTelPrijSTATUS.AsString)='N' then recToWrite:= recToWrite +'0'
                    else if Trim(sqlTelPrijSTATUS.AsString)='B' then recToWrite:= recToWrite +'0'
                    else recToWrite:= recToWrite +'1';
                   recToWrite:= recToWrite +'Y'+'abbbb';
                   Writeln(toMENPyTV,recToWrite);
                   recToWrite:='';
                 end;
               end;

            21 : begin

                   if (sqlTelPrijSTATUS.AsString = 'N') or (sqlTelPrijSTATUS.AsString = 'A') or (sqlTelPrijSTATUS.AsString = 'B')  then
                    if (sqlTelPrijPRIJAVLJEN.AsString <> 'X') then
                    begin {blokada za Pay TV}
                      {recToWrite:='10'+
                       LeftPadChr(Trim(sqlTelPrijPROSTOR_ID.AsString),5,'0')+
                       PFDChr('',36,' ')+
                       PFDChr(Trim(sqlTelPrijPRIIMEK.AsString),36,' ')+
                       PFDChr(Trim(DateTimeToDDMMYYs(Now+14)),8,' ')+
                       'N'+
                       'N'+
                       '0000';
                      if Trim(sqlTelPrijSTATUS.AsString)='N' then recToWrite:= recToWrite +'0'
                       else if Trim(sqlTelPrijSTATUS.AsString)='B' then recToWrite:= recToWrite +'4'
                       else recToWrite:= recToWrite +'1';
                      recToWrite:= recToWrite +'Y'+'abbbb';
                      Writeln(toMENPyTV,recToWrite);
                      recToWrite:='';}
                      recToWrite:='10'+
                       LeftPadChr(Trim(sqlTelPrijPROSTOR_ID.AsString),5,'0')+
                       PFDChr('',36,' ')+
                       PFDChr(Trim(ReplaceSumnike(sqlTelPrijPRIIMEK.AsString)),36,' ')+
                       PFDChr(Trim(DateTimeToDDMMYYs(Now+14)),8,' ');
                       if vic_prm = '1' then recToWrite:= recToWrite + 'Y' else recToWrite:= recToWrite + 'N';
                       if vco_prm = '1' then recToWrite:= recToWrite + 'Y' else recToWrite:= recToWrite + 'N';
                       recToWrite:= recToWrite +'0000';
                      if Trim(sqlTelPrijSTATUS.AsString)='N' then recToWrite:= recToWrite +'0'
                      else if Trim(sqlTelPrijSTATUS.AsString)='B' then recToWrite:= recToWrite +'0'
                       else recToWrite:= recToWrite +'1';
                      recToWrite:= recToWrite +'N'+'abbbb';
                      Writeln(toMENPyTV,recToWrite);
                      recToWrite:='';

                    end;

                   if (sqlTelPrijPRIJAVLJEN.AsString = 'A') then
                   begin  {sporoèilo}
                     tmpString:= PFDChr(WordWrap(PFDChr(Trim(ReplaceSumnike(sqlTelPrijSPOROCILO.AsString)),360,' '),36,10),360,' ');
                     while (Length(tmpString)>0) do
                     begin
                       recToWrite := '42'+
                        LeftPadChr(Trim(sqlTelPrijPROSTOR_ID.AsString),5,'0')+
                        PFDChr(Trim(Copy(tmpString,1,36)),36,' ');
                       Delete(tmpString,1,36);

                       Writeln(toMENPyTV,recToWrite);
                     end;
                     if sqlTelPrijSPOROCILO.AsString='' then {zbriše sporoèila iz TELPRIJ}
                     begin
                       if sqlTelPrijPROSTOR_ID.AsInteger=0 then {delete vse}
                        else if vecSistemov_prm='1' then TmpSQL.Exec('delete from TELPRIJ where PROSTOR_ID='+sqlTelPrijPROSTOR_ID.AsString+' and OBRAT_ID='+ IntToStr(TekociObrat_prm), 'DBRECEPC')
                             else TmpSQL.Exec('delete from TELPRIJ where PROSTOR_ID='+sqlTelPrijPROSTOR_ID.AsString, 'DBRECEPC');
                     end;
                     recToWrite:='';
                   end;
               end;

            12: begin      {CheckOut}
                 recToWrite :='11'+
                  LeftPadChr(Trim(sqlTelPrijPROSTOR_ID.AsString),5,'0');
                 Writeln(toMENPyTV,recToWrite);
               end;
          end;
          ptvOK:=True;
        except
          ptvOK:=False;
        end;
      end;

      if (citajPyTVeona_prm='1') or (citajBBSM_prm='1') then
      begin {bere operacije za PyTV eona}
        try
          case sqlTelPrijOPERACIJA.AsInteger of
            11 : begin  {chkIn}
                 (*if not (lastProstor = sqlTelPrijPROSTOR_ID.AsInteger) then   {samo prvo welcome sporoèilo pri veè gostih} *)
                 begin
                   //eona
                   recToWrite:= STX
                    + 'GI'
                    + FS
                    + 'DA'
                    + FormatDateTime('yymmdd',Now) + FS + 'TI' + FormatDateTime('hhnnss',Now)
                    + FS
                    + 'RN'
                    + Trim(sqlTelPrijPROSTOR_ID.AsString)
                    + FS
                    + 'G#'
                    //+ Trim(sqlTelPrijGOST_ID.AsString)
                    + Trim(sqlTelPrijPROSTOR_ID.AsString)
                    + FS
                    + 'GT'
                    + Trim(sqlTelPrijTITULA.AsString)
                    + FS
                    + 'GF'
                    + Trim(sqlTelPrijIME.AsString)
                    + FS
                    + 'GN'
                    + Trim(sqlTelPrijPRIIMEK.AsString)
                    + FS
                    + 'GL';
                   if  (sqlTelPrijJEZIK.AsString = 'SLO') or (sqlTelPrijJEZIK.AsString = 'SI')
                    or (sqlTelPrijJEZIK.AsString = 'YU') or (sqlTelPrijJEZIK.AsString = 'SCG')
                    or (sqlTelPrijJEZIK.AsString = 'HR') or (sqlTelPrijJEZIK.AsString = 'SRB') then recToWrite:= recToWrite + 'SI'
                    else if  (sqlTelPrijJEZIK.AsString = 'ITA') or (sqlTelPrijJEZIK.AsString = 'IT') then recToWrite:= recToWrite + 'IT'
                    else if  (sqlTelPrijJEZIK.AsString = 'GER') or (sqlTelPrijJEZIK.AsString = 'GE') then recToWrite:= recToWrite + 'GE'
                    else if  (sqlTelPrijJEZIK.AsString = 'FRA') or (sqlTelPrijJEZIK.AsString = 'FR') then recToWrite:= recToWrite + 'FR'
                    else if  (sqlTelPrijJEZIK.AsString = 'JAP') or (sqlTelPrijJEZIK.AsString = 'JA') then recToWrite:= recToWrite + 'JA'
                    else if  (sqlTelPrijJEZIK.AsString = 'SPA') or (sqlTelPrijJEZIK.AsString = 'SP') then recToWrite:= recToWrite + 'SP'
                    else if  (sqlTelPrijJEZIK.AsString = 'RUS') or (sqlTelPrijJEZIK.AsString = 'RU') then recToWrite:= recToWrite + 'RU'
                    else recToWrite:= recToWrite + 'EA';
                   recToWrite:= recToWrite
                    + FS
                    //+ 'SF'
                    //+ FS
                    + 'TV';
                    if Trim(sqlTelPrijSTATUS.AsString)='N' then recToWrite:= recToWrite +'TN'
                    else if Trim(sqlTelPrijSTATUS.AsString)='B' then recToWrite:= recToWrite +'TX'
                    else recToWrite:= recToWrite +'TU';
                    recToWrite:= recToWrite
                    + FS
                    + 'VR'
                    + 'VB'
                    + FS
                    + 'GS'
                    + 'N'
                    + FS
                    + ETX;

                    sl1.Add(recToWrite);


                   //BBSM
                   recToWrite:= STX
                    + 'GI'
                    + FS
                    + 'G#'
                    + Trim(sqlTelPrijPROSTOR_ID.AsString)
                    + FS
                    + 'RN'
                    + Trim(sqlTelPrijPROSTOR_ID.AsString)
                    + FS
                    + 'A0'
                    + ''
                    + FS
                    + 'A1'
                    + ''
                    + FS
                    + 'GA'
                    + FormatDateTime('yymmdd',Now)
                    + FS
                    + 'GD'
                    + FormatDateTime('yymmdd',Now+5)
                    + FS
                    + 'GL'
                    + 'En'
                    + FS
                    + 'GN'
                    + Trim(sqlTelPrijPRIIMEK.AsString)
                    + FS
                    + 'GT'
                    + Trim(sqlTelPrijTITULA.AsString)
                    + FS
                    + 'GV'
                    + 'N'
                    + FS
                    + 'NP'
                    + FS

                    + ETX;

                    sl2.Add(recToWrite);



                 end;
               end;

            21 : begin

                   if (sqlTelPrijSTATUS.AsString = 'N') or (sqlTelPrijSTATUS.AsString = 'A') or (sqlTelPrijSTATUS.AsString = 'B')  then
                    if (sqlTelPrijPRIJAVLJEN.AsString <> 'X') then
                    begin {blokada za Pay TV}

                      recToWrite:= STX
                       + 'GI'
                       + FS
                       + 'DA'
                       + FormatDateTime('yymmdd',Now) + FS + 'TI' + FormatDateTime('hhnnss',Now)
                       + FS
                       + 'RN'
                       + Trim(sqlTelPrijPROSTOR_ID.AsString)
                       + FS
                       + 'G#'
                       //+ Trim(sqlTelPrijGOST_ID.AsString)
                       + Trim(sqlTelPrijPROSTOR_ID.AsString)
                       + FS
                       + 'GT'
                       + Trim(sqlTelPrijTITULA.AsString)
                       + FS
                       + 'GF'
                       + Trim(sqlTelPrijIME.AsString)
                       + FS
                       + 'GN'
                       + Trim(sqlTelPrijPRIIMEK.AsString)
                       + FS
                       + 'GL';
                      if  (sqlTelPrijJEZIK.AsString = 'SLO') or (sqlTelPrijJEZIK.AsString = 'SI')
                       or (sqlTelPrijJEZIK.AsString = 'YU') or (sqlTelPrijJEZIK.AsString = 'SCG')
                       or (sqlTelPrijJEZIK.AsString = 'HR') or (sqlTelPrijJEZIK.AsString = 'SRB') then recToWrite:= recToWrite + 'SI'
                       else if  (sqlTelPrijJEZIK.AsString = 'ITA') or (sqlTelPrijJEZIK.AsString = 'IT') then recToWrite:= recToWrite + 'IT'
                       else if  (sqlTelPrijJEZIK.AsString = 'GER') or (sqlTelPrijJEZIK.AsString = 'GE') then recToWrite:= recToWrite + 'GE'
                       else if  (sqlTelPrijJEZIK.AsString = 'FRA') or (sqlTelPrijJEZIK.AsString = 'FR') then recToWrite:= recToWrite + 'FR'
                       else if  (sqlTelPrijJEZIK.AsString = 'JAP') or (sqlTelPrijJEZIK.AsString = 'JA') then recToWrite:= recToWrite + 'JA'
                       else if  (sqlTelPrijJEZIK.AsString = 'SPA') or (sqlTelPrijJEZIK.AsString = 'SP') then recToWrite:= recToWrite + 'SP'
                       else if  (sqlTelPrijJEZIK.AsString = 'RUS') or (sqlTelPrijJEZIK.AsString = 'RU') then recToWrite:= recToWrite + 'RU'
                       else recToWrite:= recToWrite + 'EA';
                      recToWrite:=recToWrite
                       + FS
                       //+ 'SF'
                       //+ FS
                       + 'TV';
                       if Trim(sqlTelPrijSTATUS.AsString)='N' then recToWrite:= recToWrite +'TN'
                       else if Trim(sqlTelPrijSTATUS.AsString)='B' then recToWrite:= recToWrite +'TX'
                       else recToWrite:= recToWrite +'TU';
                       recToWrite:= recToWrite
                       + FS
                       + 'VR'
                       + 'VB'
                       + FS
                       + 'GS'
                       + 'N'
                       + FS
                       + ETX;

                      sl1.Add(recToWrite);

                      //BBSM
                   recToWrite:= STX
                    + 'GI'
                    + FS
                    + 'G#'
                    + Trim(sqlTelPrijPROSTOR_ID.AsString)
                    + FS
                    + 'RN'
                    + Trim(sqlTelPrijPROSTOR_ID.AsString)
                    + FS
                    + 'A0'
                    + ''
                    + FS
                    + 'A1'
                    + ''
                    + FS
                    + 'GA'
                    + FormatDateTime('yymmdd',Now)
                    + FS
                    + 'GD'
                    + FormatDateTime('yymmdd',Now+5)
                    + FS
                    + 'GL'
                    + 'En'
                    + FS
                    + 'GN'
                    + Trim(sqlTelPrijPRIIMEK.AsString)
                    + FS
                    + 'GT'
                    + Trim(sqlTelPrijTITULA.AsString)
                    + FS
                    + 'GV'
                    + 'N'
                    + FS
                    + 'NP'
                    + FS

                    + ETX;

                    sl2.Add(recToWrite);


                    end;

                   if (sqlTelPrijPRIJAVLJEN.AsString = 'A') then
                   begin  {sporoèilo}

                     sl1.Add(STX
                      + 'XL'
                      + FS
                      + 'DA' + FormatDateTime('yymmdd',now) + FS + 'TI' + FormatDateTime('hhnnss',now)
                      + FS
                      + 'RN'
                      +Trim(sqlTelPrijPROSTOR_ID.AsString)
                      + FS
                      + 'G#'
                      //+ Trim(sqlTelPrijGOST_ID.AsString)
                      + Trim(sqlTelPrijPROSTOR_ID.AsString)
                      + FS
                      + 'MI'
                      + '1'
                      + FS
                      + 'MT'
                      + Trim(sqlTelPrijSPOROCILO.AsString)
                      + FS
                      + ETX);



                     if sqlTelPrijPROSTOR_ID.AsInteger=0 then {delete vse}
                      else if vecSistemov_prm='1' then TmpSQL.Exec('delete from TELPRIJ where PROSTOR_ID='+sqlTelPrijPROSTOR_ID.AsString+' and OBRAT_ID='+ IntToStr(TekociObrat_prm), 'DBRECEPC')
                        else TmpSQL.Exec('delete from TELPRIJ where PROSTOR_ID='+sqlTelPrijPROSTOR_ID.AsString, 'DBRECEPC');

                     recToWrite:='';
                   end;
               end;

            12: begin      {CheckOut}

                 sl1.Add(STX
                  + 'GO'
                  + FS
                  + 'DA'
                  + FormatDateTime('yymmdd',now) + FS + 'TI' + FormatDateTime('hhnnss',now)
                  + FS
                  + 'RN'
                  + Trim(sqlTelPrijPROSTOR_ID.AsString)
                  + FS
                  + 'G#'
                  //+ Trim(sqlTelPrijGOST_ID.AsString)
                  + Trim(sqlTelPrijPROSTOR_ID.AsString)
                  + FS
                  + 'GS'
                  + 'N'
                  + FS
                  + ETX);

                 //BBSM
                 sl2.Add(STX
                  + 'GO'
                  + FS
                  + 'G#'
                  + Trim(sqlTelPrijPROSTOR_ID.AsString)
                  + FS
                  + 'RN'
                  + Trim(sqlTelPrijPROSTOR_ID.AsString)
                  + FS
                  + 'NP'
                  + FS
                  + ETX);

               end;
          end;
          slEONA:=sl1;
          slBBSM:=sl2;

        except

        end;

      end;

    //*******************
    if (citajEclipse_prm='1') then
      begin {bere operacije za PyTV eona}
        try

          case sqlTelPrijOPERACIJA.AsInteger of
            11 : begin  {chkIn}
                 (*if not (lastProstor = sqlTelPrijPROSTOR_ID.AsInteger) then   {samo prvo welcome sporoèilo pri veè gostih} *)
                 begin
                   sl1.Add('9999CHKI' + LeftPadChr(sqlTelPrijPROSTOR_ID.AsString, 6, ' '));

                 end;
               end;

            21 : begin

                   if (sqlTelPrijSTATUS.AsString = 'N') or (sqlTelPrijSTATUS.AsString = 'A') or (sqlTelPrijSTATUS.AsString = 'B')  then
                    if (sqlTelPrijPRIJAVLJEN.AsString <> 'X') then
                    begin {blokada za Pay TV}
                      (*recToWrite:= '9999'
                       + 'INFO'
                       + LeftPadChr(sqlTelPrijPROSTOR_ID.AsString, 6, ' ') {room number}
                       + LeftPadChr(sqlTelPrijPROSTOR_ID.AsString, 6, ' ') {account number}
                       + PFDChr(sqlTelPrijIME.AsString, 20, ' ') {guest name}
                       + ' ' {message waiting}
                       + LeftPadChr(' ', 5, ' ') {group name}
                       + 'Y' {view bill}
                       + 'N' {check out}
                       + ' ' {language}
                       + 'N'; {send welcome}
                       if sqlTelPrijSTATUS.AsString= 'N' then recToWrite:= recToWrite + 'CLO' {PayTV Closed}
                       else if sqlTelPrijSTATUS.AsString= 'B' then recToWrite:= recToWrite + 'KID' {PayTV Kids}
                       else if sqlTelPrijSTATUS.AsString= 'A' then recToWrite:= recToWrite + 'STD' {PayTV FDult}
                       else recToWrite:= recToWrite + 'STD'; {default PayTV FDult}



                      sl1.Add(recToWrite); *)
                      sl1.Add('9999CHKI' + LeftPadChr(sqlTelPrijPROSTOR_ID.AsString, 6, ' '));
                      TmpSQL.Exec('DELETE TELPRIJ S WHERE OPERACIJA=110 AND PROSTOR_ID=' + sqlTelPrijPROSTOR_ID.AsString, 'DBRECEPC')

                    end;

                   if (sqlTelPrijPRIJAVLJEN.AsString = 'A') then
                   begin  {sporoèilo}
                     sl1.Add('9999MSGW' + LeftPadChr(sqlTelPrijPROSTOR_ID.AsString, 6, ' ') + 'Y');

                     if sqlTelPrijPROSTOR_ID.AsInteger=0 then {delete vse}
                      else if vecSistemov_prm='1' then TmpSQL.Exec('delete from TELPRIJ where PROSTOR_ID='+sqlTelPrijPROSTOR_ID.AsString+' and OBRAT_ID='+ IntToStr(TekociObrat_prm), 'DBRECEPC')
                        else TmpSQL.Exec('delete from TELPRIJ where PROSTOR_ID='+sqlTelPrijPROSTOR_ID.AsString, 'DBRECEPC');

                     recToWrite:='';
                   end;
               end;

            12: begin      {CheckOut}

                 sl1.Add('9999CHKO' + LeftPadChr(sqlTelPrijPROSTOR_ID.AsString, 6, ' '));

               end;
          end;
          slEclipse:=sl1;


        except

        end;

      end;


      case sqlTelPrijOPERACIJA.AsInteger of  //brise iz TELPRIJ opravljene vrstice

        1,2,3,4: if caracasOK and ((citajCaracas_prm='1') or (citajPCTC_prm='1') or ((citajAHL_prm='1') and ahlConnected)) then TmpSQL.Exec('delete from TELPRIJ where TELPRIJ_AI='+IntToStr(TelAI), 'DBRECEPC');

       // tu je lahko prblem, da eno zasteka in drugo zaradi tega narobe(vec krat isto poslje) dela, ker so skupne operacije
        11: if citajEclipse_prm = '1' then
             TmpSQL.Exec('UPDATE TELPRIJ SET OPERACIJA = 110 WHERE TELPRIJ_AI='+IntToStr(TelAI), 'DBRECEPC')
            else
             if ptvOK and cnsOK and ((citajPyTVVDA_prm='1') or (citajCNS_prm='1') or (citajPyTVMEN_prm='1') or  (citajPyTVEona_prm='1') or (citajBBSM_prm='1'))  then TmpSQL.Exec('delete from TELPRIJ where TELPRIJ_AI='+IntToStr(TelAI), 'DBRECEPC');
        12: if ptvOK and cnsOK and ((citajPyTVVDA_prm='1') or (citajCNS_prm='1') or (citajPyTVMEN_prm='1') or  (citajPyTVEona_prm='1') or (citajBBSM_prm='1')) then TmpSQL.Exec('delete from TELPRIJ where TELPRIJ_AI='+IntToStr(TelAI), 'DBRECEPC');

        21: if (sqlTelPrijPRIJAVLJEN.AsString = 'A') and ((citajPyTVVDA_prm='1') or (citajCNS_prm='1') or (citajPyTVMEN_prm='1') or  (citajPyTVEona_prm='1') or (citajBBSM_prm='1')) then
              TmpSQL.Exec('update TELPRIJ set PRIJAVLJEN=''X''where TELPRIJ_AI='+IntToStr(TelAI), 'DBRECEPC')
            else if (sqlTelPrijPRIJAVLJEN.AsString <> 'X') AND (sqlTelPrijPRIJAVLJEN.AsString <> 'A') then
             if citajEclipse_prm = '1' then
             begin
              TmpSQL.Exec('UPDATE TELPRIJ SET OPERACIJA = 110 WHERE TELPRIJ_AI='+IntToStr(TelAI), 'DBRECEPC')
             end else {if neBrisiPayTV_prm then TmpSQL.Exec('update TELPRIJ set PRIJAVLJEN=''Z''where TELPRIJ_AI='+IntToStr(TelAI), 'DBRECEPC')
                      else }TmpSQL.Exec('delete from TELPRIJ where TELPRIJ_AI='+IntToStr(TelAI), 'DBRECEPC');

      end;



      sqlTelPrij.Next;
    end;

    if (citajPCTC_prm='1') and (slTel.Count>0) then pctc.PutIntoOutBuff(slTel);
    if (citajAHL_prm='1') and (slTel.Count>0) then slAhl:= slTel;
    if citajCaracas_prm='1' then
    try
        CloseFile(rosToCaracas);
    except
      
      caracasOK:=False;
      caracasError:= caracasError + '   Can''t close file.';
    end;

    if not caracasOK then
    begin
      Form1.EdStatCaracas.Color:=clRed;
      Append(nezapRecCaracas);
      Writeln(nezapRecCaracas,'EC10: Problems writing ros_cara.ftp');
      Writeln(nezapRecCaracas,caracasError);
      caracasError:='';
      CloseFile(nezapRecCaracas);
    end;
    if not cnsOK then Form1.EdStatCNS.Color:=clRed;
    if not ptvOK and (citajPyTVVDA_prm='1') then Form1.EdStatPyTVVDA.Color:=clRed;
    if not ptvOK and (citajPyTVMEN_prm='1') then Form1.EdStatPyTVMEN.Color:=clRed;

    if citajPyTVVDA_prm='1' then
    try
      CloseFile(setRoom1);
      if CNSVDA_prm='1' then CloseFile(setRoom2);
      CloseFile(persMsg);
    except
      ptvOK:=False;
    end;

    if citajPyTVMEN_prm='1' then
    try
      CloseFile(toMENPyTV);
    except
      ptvOK:=False;
    end;

  except
    if citajCaracas_prm='1' then Form1.EdStatCaracas.Color:=clRed;
    if citajCNS_prm='1' then Form1.EdStatCNS.Color:=clRed;
    if citajPyTVVDA_prm='1' then Form1.EdStatPyTVVDA.Color:=clRed;
    if citajPyTVMEN_prm='1' then Form1.EdStatPyTVMEN.Color:=clRed;

 //  {$I-}
    try
      try
        CloseFile(rosToCaracas);
      except
      end;
      try
        CloseFile(setRoom1);
        if CNSVDA_prm='1' then CloseFile(setRoom2);
      except
      end;
      try
        CloseFile(persMsg);
      except
      end;
    except
    end;
//   {$I+}
  end;
  busy:= false;
end;

//-------------------------------------------------------------------------

function TdmPyTVToRec.GetGuestsForPayTV(const roomNumber: Integer): TStringList;
var
  sl1: TStringList;
  msg, TelAI: Integer;
  rec: String;
begin
  try
    msg := 0;
    sl1:=TStringList.Create;

    sqlPyTvGuestStat.Close;
    if VecSistemov_prm = '1' then sqlPyTvGuestStat.ParamByName('obratId').AsInteger:= TekociObrat_prm else  sqlPyTvGuestStat.ParamByName('obratId').AsInteger:= 0;
    sqlPyTvGuestStat.ParamByName('prostorId').AsInteger:= roomNumber;
    sqlPyTvGuestStat.ParamByName('operacija').AsInteger:= 110;
    sqlPyTVGuestStat.Open;



    while not sqlPyTvGuestStat.Eof do
    begin
      TelAI := sqlPyTvGuestStatTELPRIJ_AI.AsInteger;
      rec:= Copy(LeftPadChr(IntToStr(msg), 4, '0'), 1, 4)
       + 'INFO'
       + Copy(LeftPadChr(IntToStr(roomNumber), 6, ' '), 1, 6) {room number}
       + Copy(LeftPadChr(IntToStr(roomNumber), 6, ' '), 1, 6) {account number}
       + Copy(LeftPadChr(sqlPyTvGuestStatIMEGOSTA.AsString, 20, ' '), 1, 20) {guest name}
       + ' ' {message waiting}
       + Copy(LeftPadChr(' ', 5, ' '), 1, 5) {group name}
       + 'Y' {view bill}
       + 'N'; {check out}

       if  (sqlTelPrijJEZIK.AsString = 'SLO') or (sqlTelPrijJEZIK.AsString = 'SI') then rec:= rec + 'S'
       else if (sqlTelPrijJEZIK.AsString = 'YU') or (sqlTelPrijJEZIK.AsString = 'SCG')
       or (sqlTelPrijJEZIK.AsString = 'HR') or (sqlTelPrijJEZIK.AsString = 'SRB') then rec:= rec + 'H'
       else if  (sqlTelPrijJEZIK.AsString = 'ITA') or (sqlTelPrijJEZIK.AsString = 'IT') then rec:= rec + 'I'
       else if  (sqlTelPrijJEZIK.AsString = 'GER') or (sqlTelPrijJEZIK.AsString = 'GE') then rec:= rec + 'G'
       else if  (sqlTelPrijJEZIK.AsString = 'FRA') or (sqlTelPrijJEZIK.AsString = 'FR') then rec:= rec + 'E'
       else if  (sqlTelPrijJEZIK.AsString = 'JAP') or (sqlTelPrijJEZIK.AsString = 'JA') then rec:= rec + 'E'
       else if  (sqlTelPrijJEZIK.AsString = 'SPA') or (sqlTelPrijJEZIK.AsString = 'SP') then rec:= rec + 'E'
       else if  (sqlTelPrijJEZIK.AsString = 'RUS') or (sqlTelPrijJEZIK.AsString = 'RU') then rec:= rec + 'E'
       else rec:= rec + 'E';

       rec:= rec
       //+ ' ' {language}
       + 'Y'; {send welcome}
       if sqlPyTvGuestStatSTATUS.AsString= 'N' then rec:= rec + 'CLO' {PayTV Closed}
       else if sqlPyTvGuestStatSTATUS.AsString= 'B' then rec:= rec + 'KID' {PayTV Kids}
       else if sqlPyTvGuestStatSTATUS.AsString= 'A' then rec:= rec + 'STD' {PayTV FDult}
       else rec:= rec + 'STD'; {default PayTV FDult}

       sl1.Add(rec);

       {TmpSQL.Exec('DELETE FROM TELPRIJ where TELPRIJ_AI='+IntToStr(TelAI), 'DBRECEPC');}

       sqlPyTvGuestStat.Next;
       Inc (msg);

    end;
      if msg > 0 then
      begin
        Delete( rec, 1, 4);
        sl1[msg-1]:= '9999' + rec;
      end;
    result:= sl1;
  except
    result:= nil;
  end;
end;
//-------------------------------------------------------------------------

function TdmPyTVToRec.GetMessageForPayTV(const roomNumber: Integer): TStringList;
var
  sl1: TStringList;
  msg, TelAI: Integer;
  rec: String;
begin
  try
    msg := 0;
    sl1:=TStringList.Create;

    sqlPyTvGuestStat.Close;
    if VecSistemov_prm = '1' then sqlPyTvGuestStat.ParamByName('obratId').AsInteger:= TekociObrat_prm else  sqlPyTvGuestStat.ParamByName('obratId').AsInteger:= 0;
    sqlPyTvGuestStat.ParamByName('prostorId').AsInteger:= roomNumber;
    sqlPyTvGuestStat.ParamByName('operacija').AsInteger:= 111;

    sqlPyTVGuestStat.Open;



    while not sqlPyTvGuestStat.Eof do
    begin
      TelAI := sqlPyTvGuestStatTELPRIJ_AI.AsInteger;
      rec:= LeftPadChr(IntToStr(msg), 4, '0')
       + 'INFO'
       + LeftPadChr(IntToStr(roomNumber), 6, ' ') {room number}
       + LeftPadChr(IntToStr(roomNumber), 6, ' ') {account number}
       + PFDChr(sqlPyTvGuestStatIMEGOSTA.AsString, 20, ' ') {guest name}
       + ' ' {message waiting}
       + LeftPadChr(' ', 5, ' ') {group name}
       + 'Y' {view bill}
       + 'N' {check out}
       + ' ' {language}
       + 'Y'; {send welcome}
       if sqlPyTvGuestStatSTATUS.AsString= 'N' then rec:= rec + 'CLO' {PayTV Closed}
       else if sqlPyTvGuestStatSTATUS.AsString= 'B' then rec:= rec + 'KID' {PayTV Kids}
       else if sqlPyTvGuestStatSTATUS.AsString= 'A' then rec:= rec + 'STD' {PayTV FDult}
       else rec:= rec + 'STD'; {default PayTV FDult}

       sl1.Add(rec);

       TmpSQL.Exec('DELETE FROM TELPRIJ where TELPRIJ_AI='+IntToStr(TelAI), 'DBRECEPC');

       sqlPyTvGuestStat.Next;
       Inc (msg);

    end;
      if msg > 0 then
      begin
        Delete( rec, 1, 4);
        sl1[msg-1]:= '9999' + rec;
      end;
    result:= sl1;
  except
    result:= nil;
  end;
end;
//-------------------------------------------------------------------------
(*
procedure TdmPyTVToRec.PrenosRezSob_ToCNS;
var
  Off : boolean;
begin
  if citajCNS_prm='1' then



  try
    sqlRezSob.Close;
    sqlRezSob.ParamByName('Datum').AsDateTime := Date;
    sqlRezSob.Open;

    while not sqlRezSob.Eof do begin
      if (Time>rezUraOdCNS_prm) and (Time<rezUraDoCNS_prm) then rezPrenosCNS:=True
       else rezPrenosCNS:=False;
      if rezPrenosCNS then { CNS - on }
      begin
        dmsql.exec('UPDATE ROS_CNSHR SET REZIM='+IntToStr(1{Stat_Rezerv_prm})+
                   ' WHERE nvl(PRIJAVA,0)=0'+
                   ' AND SOBA_ID LIKE '+#39+IntToStr(sqlRezSobPROSTOR_ID.asinteger)+'%'+#39,'DBRECEPC');
        rezObdelanoCNS:=False;
      end;
      Off:= rezObdelanoCNS;

      if not rezPrenosCNS and (not rezObdelanoCNS) then{ CNS - off - nonshow}
      begin
        dmsql.exec('UPDATE ROS_CNSHR SET REZIM='+IntToStr(0{Stat_Rezerv_prm})+
                   ' WHERE nvl(PRIJAVA,0)=0'+
                   ' AND SOBA_ID LIKE '+#39+IntToStr(sqlRezSobPROSTOR_ID.asinteger)+'%'+#39,'DBRECEPC');
        Off :=True;

      end;

      sqlRezSob.Next;
    end;
  except
    Form1.EdStatCNS.Color:=clLime;
  end;

  rezObdelanoCNS := Off;
end;
*)
//-------------------------------------------------------------------------
procedure TdmPyTVToRec.PrenosRezSob_ToCNS;
var
  Off : boolean;
begin
  if citajCNS_prm='1' then
  try

//---- Igor 04.07.2007 --------------
    { spraznimo celotno tabelo }
    TmpSQL.exec('UPDATE ROS_CNSHR SET PRIJAVA=0, REZIM=0','DBRECEPC');


    { postavitev zasedenih sob }    { stavek potegne samo sobe iz tekoèega obrata !!! - PREVERI ALI JE TekociObrat_prm OK !!!}
    TmpSQL.Query('select PROSTOR_ID from PROSTOR '+
                 ' where STATUS_PROSTOR=1 '+
                   ' and OBRAT_ID='+IntToStr(TekociObrat_prm), 'dbRecepc');

    while not TmpSQL.SQL.EOF do begin

      dmsql.exec('UPDATE ROS_CNSHR SET PRIJAVA=1, REZIM=1 '+
                 ' WHERE SOBA_ID LIKE '+#39+IntToStr(TmpSQL.SQL.FieldByName('PROSTOR_ID').AsInteger)+'%'+#39,'DBRECEPC');

      TmpSQL.SQL.Next;
    end;
//-----------------------------------


    if (Time>rezUraOdCNS_prm) and (Time<rezUraDoCNS_prm) then
      rezPrenosCNS:=True
    else
      rezPrenosCNS:=False;
    if rezPrenosCNS then { CNS - on }
    begin
      dmsql.exec('UPDATE ROS_CNSHR SET REZIM='+IntToStr(0{Stat_Rezerv_prm})+
                 ' WHERE nvl(PRIJAVA,0)=0','DBRECEPC');
      sqlRezSob.Close;
      sqlRezSob.ParamByName('Datum').AsDateTime := Date;
      sqlRezSob.Open;
      while not sqlRezSob.Eof do begin
        dmsql.exec('UPDATE ROS_CNSHR SET REZIM='+IntToStr(1{Stat_Rezerv_prm})+
                   ' WHERE nvl(PRIJAVA,0)=0'+
                   ' AND SOBA_ID LIKE '+#39+IntToStr(sqlRezSobPROSTOR_ID.asinteger)+'%'+#39,'DBRECEPC');
        sqlRezSob.Next;
      end;
      rezObdelanoCNS:=False;
      Off:= rezObdelanoCNS;
    end
    else if (not rezPrenosCNS) and (not rezObdelanoCNS) then{ CNS - off - nonshow}
    begin
      dmsql.exec('UPDATE ROS_CNSHR SET REZIM='+IntToStr(0{Stat_Rezerv_prm})+
                 ' WHERE nvl(PRIJAVA,0)=0','DBRECEPC');
      Off :=True;
    end;
  except
    Form1.EdStatCNS.Color:=clLime;
  end;
  rezObdelanoCNS := Off;
end;

//-------------------------------------------------------------------------

function TdmPyTVToRec.VpisiPTTImpulze(Telefon,Impulzi : LongInt; KlicSevilka : string;
                                DatumKlic,DatumKonca,DatumZapisa,Traja : TDateTime; znesek:Double) : boolean;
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

      TmpSQL.Query('select TIP_GOST.NAC_OBR_STORITEV,PRIJAVA.ALI_ZASEDA_LEZ,PRIJAVA.DAT_PRI from TIP_GOST,PRIJAVA'+
                  ' where TIP_GOST.TIP_GOST_ID = PRIJAVA.TIP_GOST_ID'+
                    ' and PRIJAVA.OBRAT_ID = '+IntToStr(ObratID)+
                    ' and PRIJAVA.PRIJAVA_ID = '+IntToStr(PrijavaID), 'DBRECEPC');

      if (not TmpSQL.Prazno) then begin
        Result := (TmpSQL.SQL.FieldByName('ALI_ZASEDA_LEZ').AsString = 'N') AND
                  (Int(TmpSQL.SQL.FieldByName('DAT_PRI').AsDateTime) <= DatumKlic);       // Igor 08.08.2007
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
                              IntToStr(vodilnaValuta_prm) +','+ //preklop valute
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

  Obrat_id   := TekociObrat_prm;     // Igor 08.08.2007


  //preklop Valute (blokiraj vpis)
  if preklopValute_prm and (strToDateTime(casPreklopaValute_prm) < Now()) and (Now() < strToDateTime(casPreklopaValute_prm) + strToTime(mrtviCasPreklopaValute_prm)) then
  begin
    Result := false;
    Exit;
  end;


  PostaviStevilkoSobe;


  if Soba_id<>0 then
    PostaviPrijavoGosta;


  if ZnesekPTT_prm then begin
    Impulzi := 1;
    CenaPTT := Znesek;
    Cenik_ai := 0;
  end
  else  CenaPTT := CenaStoritveNaDan(IND_CENIK,Obrat_id,Dodatne,SifraPTT_prm,vodilnaValuta_prm,
                               Date, Cenik_ai);

  if (Prijava_id<>0) then
    PrenosGostuOK := VpisStoritveGostuOK(Prijava_id,Obrat_id,Dodatne,SifraPTT_prm,
                                         Cenik_ai,Impulzi,CenaPTT,IND_CENIK,0);

  VpisiKlicVImpulze;


  Result := true;
end;
//---------------------------------------------------------------------------

function TdmPyTVToRec.VpisiMiniBarToRec(Telefon,Soba,Koda,Kolicina : Integer) : boolean;
var
  Prijava_id,Obrat_id,Soba_id,Cenik_ai,SifraMB : LongInt;
  CenaMB : Double;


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
                            IntToStr(vodilnaValuta_prm) +','+ //preklop valute
                            CenaStor_str+','+
                           '0' +','+
                            IntToStr(Racun)+','+
                            IntToStr(Izvor)+')', 'DBRECEPC');




      Result := true;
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

  procedure PostaviSifroMiniBar;
  begin
    SifraMB := Koda;

    try
      TmpSQL.Query('select STORITEV_ID from STORITEV '+
                    'where VRSTA_STORITVE = 5'+
                     ' and ZZZS_ID = '+IntToStr(Koda), 'DBRECEPC');

      if (not TmpSQL.Prazno) AND
         (TmpSQL.SQL.FieldByName('STORITEV_ID').AsInteger<>0) then
        SifraMB := TmpSQL.SQL.FieldByName('STORITEV_ID').AsInteger;
    except
    end;
  end;

begin
  Result := false;
  Obrat_id   := 0;
  Soba_id    := 0;
  Prijava_id := 0;

  Obrat_id   := TekociObrat_prm;

  if soba>0 then
  begin
    Soba_id:= soba;
    if obratIzSobe_prm = '1' then
    begin
      TmpSQL.Query('select OBRAT_ID from PROSTOR '+
                   'where PROSTOR_ID = '+IntToStr(Soba), 'DBRECEPC');
      Obrat_id := TmpSQL.SQL.FieldByName('OBRAT_ID').AsInteger;
    end else Obrat_id   := TekociObrat_prm;

  end else PostaviStevilkoSobe;

  if Soba_id<>0 then
    PostaviPrijavoGosta;

  if (Prijava_id<>0) then begin

    PostaviSifroMiniBar;

    CenaMB := CenaStoritveNaDan(IND_CENIK,Obrat_id,Dodatne,SifraMB,VodilnaValuta_prm,
                                    Date, Cenik_ai);

    Result := VpisStoritveGostuOK(Prijava_id,Obrat_id,Dodatne,SifraMB,
                                  Cenik_ai,Kolicina,CenaMB,IND_CENIK,0);

  end;
end;


//---- Elektronèek ----------------------------------------------------------
function TdmPyTVToRec.SeznamGostovSobe(Blagajna: String; Obrat,Soba : Integer) : boolean;
var
  gosti: String;
  vSobi: TextFile;
const
  CRLF= #$0D+#$0A;

  (*procedure PosljiGostaToGastro(Ime : string; Soba,Prijava : Integer);
  begin
    { pošlji podatke gosta oz. seznam gostov elektronèku;

      po izboru gosta v elektronèu moramo dobiti nazanj PRIJAVO_ID na katero knjižimo }
  end;*)

begin
  try
    try
      result:= True;
      sqlGosti_v_sobi.Close;
      sqlGosti_v_sobi.paramByName('Obrat').AsInteger := Obrat;
      sqlGosti_v_sobi.paramByName('Soba').AsInteger := Soba;
      sqlGosti_v_sobi.Open;

      gosti:= '';
      while not sqlGosti_v_sobi.EOF do begin

      {PosljiGostaToGastro(sqlGosti_v_sobiIMEGOSTA.AsString,
                        sqlGosti_v_sobiPROSTOR_ID.AsInteger,
                        sqlGosti_v_sobiPRIJAVA_ID.AsInteger);}

        {gosti:=gosti+(sqlGosti_v_sobiIMEGOSTA.AsString+CRLF+
         sqlGosti_v_sobiPRIJAVA_ID.AsString+CRLF);}
        gosti:=gosti+(sqlGosti_v_sobiPRIJAVA_ID.AsString+CRLF+
         sqlGosti_v_sobiIMEGOSTA.AsString+CRLF);

        sqlGosti_v_sobi.Next;
      end;
    except
       Append(nezapRecPOSE);
       WriteLn(nezapRecPOSE,DateTimeToStr(Now)+'  Napaka pri delu z BAZO (VSOBI)');
       Reset(vpisiPOSE);
    end;
    AssignFile(vSobi,potDoPOSEOdgovori_prm+'VSOBI.'+blagajna);
    if FileExists(potDoPOSEOdgovori_prm+'VSOBI.'+blagajna) then
    begin
      try
        Append(nezapRecPOSE);
        WriteLn(nezapRecPOSE,DateTimeToStr(Now)+'  Blagajna ni zbrisala VSOBI.XX (poskušam sam) ');
        CloseFile(nezapRecPOSE);
        try
          CloseFile(vSobi);
        except
        end;
        DeleteFile(potDoPOSEOdgovori_prm+'VSOBI.'+blagajna);
      except
        Append(nezapRecPOSE);
        WriteLn(nezapRecPOSE,DateTimeToStr(Now)+'  Napaka pri brisanju datoteke. ');
        CloseFile(nezapRecPOSE);
      end;
    end;

    try
      Rewrite(vSobi);
    except
      Append(nezapRecPOSE);
      WriteLn(nezapRecPOSE,DateTimeToStr(Now)+'  Napaka pri kreiranju datoteke. ');
      CloseFile(nezapRecPOSE);
    end;
    try
      if poseLogirajVse_prm then
      begin
        Append(nezapRecPOSE);
        WriteLn(nezapRecPOSE,DateTimeToStr(Now)+'  V sobi: ');
        WriteLn(nezapRecPOSE, gosti);
        CloseFile(nezapRecPOSE);
      end;
      Write(vSobi, gosti);
      CloseFile(vSobi);
    except
      Append(nezapRecPOSE);
      WriteLn(nezapRecPOSE,DateTimeToStr(Now)+'  Napaka pri zapisu datoteke. ');
      CloseFile(nezapRecPOSE);
      result:= False;
    end;
  except
    if FileExists(potDoPOSEOdgovori_prm+'VSOBI.'+blagajna) then
    begin
      try
        DeleteFile(potDoPOSEOdgovori_prm+'VSOBI.'+blagajna);
      except
      end;
    end;
    result:= False;
    Append(nezapRecPOSE);
    WriteLn(nezapRecPOSE,DateTimeToStr(Now)+'  Napaka v procesu zapisa datoteke VSOBI.XX. ');
    CloseFile(nezapRecPOSE);
  end;
end;


function TdmPyTVToRec.VpisiGastroToRec(Obrat,Prijava : integer; St_Kase, St_Racuna : Integer; St_stor, ZNESEK : Double) : boolean;
var
  Pozicija,ObracStor,Storitev : LongInt;
  Sedaj : TDateTime;
  Stavek,CenaStor_str : string;

  function NovaPozicija  : Integer;
  begin
    Result := 1;
    TmpSQL.Query('select Max(PREMESTITEV_ID) as POZICIJA from PREMESTITEV'+
                ' where PRIJAVA_ID='+IntToStr(Prijava), 'DBRECEPC');

    if (not TmpSQL.Prazno) AND
       (TmpSQL.SQL.FieldByName('POZICIJA').AsInteger<>0) then
      Result := TmpSQL.SQL.FieldByName('POZICIJA').AsInteger + 1;
  end;

  function NacinObracunaStoritve : LongInt;
  begin
    Result := 0;
    TmpSQL.Query('select TIP_GOST.NAC_OBR_STORITEV from TIP_GOST,PRIJAVA'+
                ' where TIP_GOST.TIP_GOST_ID = PRIJAVA.TIP_GOST_ID'+
                  ' and PRIJAVA.OBRAT_ID = '+IntToStr(Obrat)+
                  ' and PRIJAVA.PRIJAVA_ID = '+IntToStr(Prijava), 'DBRECEPC');

    if (not TmpSQL.Prazno) then
      Result := TmpSQL.SQL.FieldByName('NAC_OBR_STORITEV').AsInteger;
  end;

  function PodajStoritev : Integer;
  begin
    Result := St_Kase;
    TmpSQL.Query('select STORITEV.STORITEV_ID from STORITEV,TARIFA '+
                 ' where STORITEV.TARIFA_ID = TARIFA.TARIFA_ID '+
                   ' and TARIFA.DAVEK_PROC = '+Float2Str(St_stor) +
                   ' and STORITEV.VRSTA_STORITVE = 8 '+
                   ' and STORITEV.VEZNASIFRA_ID = '+IntToStr(St_Kase), 'DBRECEPC');

    if (not TmpSQL.Prazno) AND
       (TmpSQL.SQL.FieldByName('STORITEV_ID').AsInteger<>0) then
      Result := TmpSQL.SQL.FieldByName('STORITEV_ID').AsInteger

{--------- 16.07.2004 ---------------}
    else begin
      TmpSQL.Query('select STORITEV.STORITEV_ID from STORITEV,TARIFA '+
                   ' where STORITEV.TARIFA_ID = TARIFA.TARIFA_ID '+
                     ' and TARIFA.DAVEK_PROC = '+Float2Str(St_stor) +
                     ' and STORITEV.VRSTA_STORITVE = 8 '+
                     'order by STORITEV.STORITEV_ID ', 'DBRECEPC');

      if (not TmpSQL.Prazno) AND
         (TmpSQL.SQL.FieldByName('STORITEV_ID').AsInteger<>0) then
        Result := TmpSQL.SQL.FieldByName('STORITEV_ID').AsInteger

      else begin
        if St_stor = 0 then
          Result := 3
        else if St_stor = 8.5 then
          Result := 2
        else
          Result := 1;
      end;
    end;
{------------------------------------}
  end;

begin
  Result := false;

  try
    //preklop Valute (blokiraj vpis)
    if preklopValute_prm and (strToDateTime(casPreklopaValute_prm) < Now()) and (Now() < strToDateTime(casPreklopaValute_prm) + strToTime(mrtviCasPreklopaValute_prm)) then
    begin
      Result := false;
      Exit;
    end;

    Storitev := PodajStoritev;
    ObracStor := NacinObracunaStoritve;
    Sedaj := Now;
    str(Znesek:13:2,CenaStor_str);
    Pozicija := NovaPozicija;

    Stavek := 'insert into PREMESTITEV '+
                         '(PRIJAVA_ID,PREMESTITEV_ID,OBRAT_ID,STATUS,PRIJAVLJEN,IZPIS_DANE,NAC_OBR_STORITEV,'+
                         'DAT_ZAC,DAT_KON,VRSTA_PROSTORA,VRSTA_STORITVE,STORITEV_ID,CENIK_AI,'+
                         'KOLICINA,VALUTA_ID,CENA_SIT,CENA_VLT,POGODBA_ID,OSEBA_ID) '+
                'values ('+IntToStr(Prijava)+','+
                           IntToStr(Pozicija)+','+
                           IntToStr(Obrat)+','+
                            #39+'N'+#39+',' + #39+'D'+#39+',' + '0' +','+
                           IntToStr(ObracStor)+','+
                           FormatSQLDateTime(Sedaj)+','+
                           FormatSQLDateTime(Sedaj)+','+
                           '0' +','+
                           IntToStr(8)+','+
                           IntToStr(Storitev){DecodeStor_prm}+','+
                           '0' +','+
                           '1' +','+
                           IntToStr(VodilnaValuta_prm) +','+  //za preklop valute
                           CenaStor_str+','+
                           '0' +','+
                           IntToStr(St_Racuna)+','+
                           IntToStr(St_Kase){DecodeSM_prm}+')';




    {Replace(Stavek,'-K-',IntToStr(St_Kase),False);
    Replace(Stavek,'-S-',IntToStr(St_stor),False);}

    TmpSQL.Exec(Stavek, 'DBRECEPC');

    Result := true;
  except
  end;
end;

//---------------------------------------------------------------------------

function TdmPyTVToRec.SprostiSobo(Telefon,Status : LongInt) : boolean;
var
  TelAI,Soba : Integer;
begin
  Result := false;
  try
    case Status of
      1 : begin { na prosto }
            TmpSQL.Exec('update PROSTOR set STATUS_PROSTOR = 0'+
                  ' where TEL='+IntToStr(Telefon)+
                    ' and STATUS_PROSTOR=2', 'DBRECEPC');

            if TmpSQL.SQL.RowsAffected = 0 then begin
              TmpSQL.Query('select STATUS_PROSTOR, PROSTOR_ID from PROSTOR '+
                           'where TEL='+IntToStr(Telefon), 'DBRECEPC');

              if (not TmpSQL.Prazno) AND
                 (TmpSQL.SQL.FieldByName('STATUS_PROSTOR').AsInteger=1) then begin

                Soba := TmpSQL.SQL.FieldByName('PROSTOR_ID').AsInteger;
                TelAI := dmAITelPrij.NovaSifra('TELPRIJ_AI');
                TmpSQL.Exec('insert into TELPRIJ '+
                                 '(TELPRIJ_AI, TEL, PROSTOR_ID, OPERACIJA, STATUS) '+
                                 'values ('+IntToStr(TelAI)+','+
                                            IntToStr(Telefon)+','+
                                            IntToStr(Soba)+','+
                                            IntToStr(99)+','+
                                            #39+'0'+#39+')', 'dbRecepc');
              end;
            end;
          end;

      2 : { na naoèišèeno }
          TmpSQL.Exec('update PROSTOR set STATUS_PROSTOR = 2'+
                ' where TEL='+IntToStr(Telefon)+
                  ' and STATUS_PROSTOR in (0,2)', 'DBRECEPC');

     (* 3 : { na neuporabno }
          TmpSQL.Exec('update PROSTOR set STATUS_PROSTOR = 3'+
                ' where TEL='+IntToStr(Telefon)+
                  ' and STATUS_PROSTOR in (0,2)', 'DBRECEPC');*)
    end;

    Result := true;
  except
  end;
end;


procedure TdmPyTVToRec.dmPyTVToRecCreate(Sender: TObject);
begin
  TmpSQL := TdmSQL.Create(nil);
end;

//---------------------------------------------------------------------------

function TdmPyTVToRec.RoomBill(Soba : integer) : boolean;
var
  KoristiVred, Koristi_Prosti,
  PlacaVred, Placa_Prosti,
  PopustVred, Popust_prosti : Double;
  Saldo, Placano, Dolg : Double;
  Obrat_id: Integer;
  JeIndividualni : Boolean;
  DatumDo : TDateTime;

  roomBill: TextFile;
  tmpRec: String;

  function Tolarska_Cena(Cena_SIT,Cena_VLT : Double; Valuta : LongInt; Datum : TDateTime) : Double;
  begin
    Result := Cena_SIT;

    if (Cena_SIT = 0) AND (Cena_VLT <> 0) then begin
      try
        Result := Cena_VLT * dmTecaji.VrniTec(Datum,1, Valuta);
      except
      end;
    end;
  end;

  function PrijavaJeNosilec(Prijava : LongInt) : boolean;
  begin
    sqlRacun.Close;
    sqlRacun.paramByName('Prijava').AsInteger:=Prijava;
    sqlRacun.Open;

    Result := not (sqlRacun.Eof AND sqlRacun.Bof);
  end;

  function PrijavaJePovezana(Prijava : LongInt) : boolean;
  begin
    sqlRacunPrij.Close;
    sqlRacunPrij.paramByName('Prijava').AsInteger:=Prijava;
    sqlRacunPrij.Open;

    Result := not (sqlRacunPrij.Eof AND sqlRacunPrij.Bof);
  end;

  procedure DolociKoriscenoVrednost(Prijava : LongInt);

    function KolicinaStoritve : Double;
    var
      DatumPrijOd,DatumPrijDo,
      DatStorOd,DatStorDo : TDateTime;
    begin
      DatumPrijOd := Int(sqlPrijava['DAT_ZAC']);
      DatumPrijDo := Int(sqlPrijava['DAT_KON']);

      if DatumPrijOd < Int(DatumDo) then
        DatStorOd := DatumPrijOd
      else
        DatStorOd := Int(DatumDo);

      if (sqlPrijava['STATUS'] = 'A') AND (sqlPrijava['PRIJAVLJEN'] = 'D') then
        DatStorDo := Int(DatumDo)
      else begin
        if DatumPrijDo < Int(DatumDo) then
          DatStorDo := DatumPrijDo
        else
          DatStorDo := Int(DatumDo);
      end;

      Result := DatStorDo - DatStorOd;
    end;

    procedure ObdelajHotelskeStoritve;
    var
      Koliko,Cena : Double;
    begin
      Koliko := KolicinaStoritve;

      Cena := Tolarska_Cena(sqlPrijavaCENA_SIT.AsFloat,
                            sqlPrijavaCENA_VLT.AsFloat,
                            sqlPrijavaVALUTA_ID.AsInteger,
                            Date);

      if Koliko<>0 then begin
        KoristiVred := KoristiVred + (Koliko * Cena);

        if sqlPrijavaNAC_OBR_STORITEV.AsInteger = 1 then
          Koristi_Prosti := Koristi_Prosti + (Koliko * Cena);
      end;
    end;

    procedure ObdelajDodatneStoritve;
    var
      Cena : Double;
    begin
      if (sqlPrijava['DAT_ZAC'] <= DatumDo) then begin

        if (sqlPrijavaCENA_SIT.AsFloat = 0) AND (sqlPrijavaCENA_VLT.AsFloat <> 0) then
          Cena := Tolarska_Cena(sqlPrijavaCENA_SIT.AsFloat,
                                sqlPrijavaCENA_VLT.AsFloat,
                                sqlPrijavaVALUTA_ID.AsInteger,
                                Date)
        else
          Cena := sqlPrijavaCENA_SIT.AsFloat;

        KoristiVred := KoristiVred + (sqlPrijavaKOLICINA.value * Cena);

        if sqlPrijavaNAC_OBR_STORITEV.AsInteger = 1 then
          Koristi_Prosti := Koristi_Prosti + (sqlPrijavaKOLICINA.value * Cena);

      end;
    end;

  begin
    sqlPrijava.Close;
    sqlPrijava.paramByName('Prijava').AsInteger:=Prijava;
    sqlPrijava.Open;

    while not sqlPrijava.Eof do begin

      if (sqlPrijava['VRSTA_STORITVE'] = Bivanje) OR
         (sqlPrijava['VRSTA_STORITVE'] = Dajatve) then
        ObdelajHotelskeStoritve
      else begin
        if sqlPrijavaOBLIKA_STORITVE.AsInteger = 1 then
          ObdelajHotelskeStoritve
        else
          ObdelajDodatneStoritve;
      end;

      sqlPrijava.Next;
    end;
  end;

  procedure DolociPlacanoVrednost(Prijava : LongInt);
  begin
    sqlRacun.First;

    while not sqlRacun.EOF do begin

      {if (tblRacuni['DATUM_RACUNA'] < DatumDo) then begin}

        PlacaVred := PlacaVred + (sqlRacunZNESEK_RACUNA.AsFloat -
                                  sqlRacunDOLG_RACUNA.AsFloat);

        PopustVred := PopustVred + (sqlRacunVR_PROC_POPUST_1.AsFloat +
                                    sqlRacunZNESEK_POPUST_1.AsFloat +
                                    sqlRacunVR_PROC_POPUST_2.AsFloat +
                                    sqlRacunZNESEK_POPUST_2.AsFloat +
                                    sqlRacunVR_PROC_POPUST_3.AsFloat +
                                    sqlRacunZNESEK_POPUST_3.AsFloat +
                                    sqlRacunVR_PROC_POPUST_4.AsFloat +
                                    sqlRacunZNESEK_POPUST_4.AsFloat);

        if sqlRacunHOTEL_PROST.AsInteger = 1 then begin
          Placa_Prosti := Placa_Prosti + (sqlRacunZNESEK_RACUNA.AsFloat -
                                          sqlRacunDOLG_RACUNA.AsFloat);

          Popust_Prosti := Popust_Prosti + (sqlRacunVR_PROC_POPUST_1.AsFloat +
                                            sqlRacunZNESEK_POPUST_1.AsFloat +
                                            sqlRacunVR_PROC_POPUST_2.AsFloat +
                                            sqlRacunZNESEK_POPUST_2.AsFloat +
                                            sqlRacunVR_PROC_POPUST_3.AsFloat +
                                            sqlRacunZNESEK_POPUST_3.AsFloat +
                                            sqlRacunVR_PROC_POPUST_4.AsFloat +
                                            sqlRacunZNESEK_POPUST_4.AsFloat);
        end;

      {end;}

      sqlRacun.Next;
    end;

  end;

  procedure ObdelajPrijavo;
  begin
    DolociKoriscenoVrednost(sqlPrijave_v_sobiPRIJAVA_ID.AsInteger);

    if PrijavaJeNosilec(sqlPrijave_v_sobiPRIJAVA_ID.AsInteger) then
      DolociPlacanoVrednost(sqlPrijave_v_sobiPRIJAVA_ID.AsInteger);

  end;

begin
  Result := false;

  KoristiVred := 0;
  Koristi_Prosti := 0;

  PlacaVred := 0;
  Placa_Prosti := 0;

  PopustVred := 0;
  Popust_Prosti := 0;

  JeIndividualni := true;
  DatumDo := Now;

  try
    if obratIzSobe_prm = '1' then
    begin
      TmpSQL.Query('select OBRAT_ID from PROSTOR '+
                   'where PROSTOR_ID = '+IntToStr(Soba), 'DBRECEPC');
      Obrat_id := TmpSQL.SQL.FieldByName('OBRAT_ID').AsInteger;
    end else Obrat_id   := TekociObrat_prm;
  except
  end;

  sqlPrijave_v_sobi.Close;

  sqlPrijave_v_sobi.paramByName('Obrat').AsInteger := Obrat_id;
  sqlPrijave_v_sobi.paramByName('Soba').AsInteger := Soba;
  sqlPrijave_v_sobi.Open;


  dmSQL.Query('select TIP_GOST.NAC_OBR_STORITEV NACOBR from TIP_GOST, PRIJAVA '+
               'where PRIJAVA.PRIJAVA_ID='+IntToStr(sqlPrijave_v_sobiPRIJAVA_ID.AsInteger)+
                ' and PRIJAVA.TIP_GOST_ID=TIP_GOST.TIP_GOST_ID', 'dbRecepc');

  if (not dmSQL.Prazno) then
    JeIndividualni := dmsql.sql.FieldByName('NACOBR').asinteger <> 1;


  while not sqlPrijave_v_sobi.EOF do begin

    ObdelajPrijavo;

    sqlPrijave_v_sobi.Next;
  end;


  if JeIndividualni then begin
    Saldo := KoristiVred;
    Placano := PlacaVred + PopustVred;
    Dolg := KoristiVred - Placano;
  end
  else begin
    Saldo := Koristi_Prosti;
    Placano := Placa_Prosti + Popust_Prosti;
    Dolg := Koristi_Prosti - Placano;
  end;
  if citajPyTVVDA_prm = '1' then
  begin
    try
      AssignFile(roomBill,potPyTVVDA_prm+'ROOMBILL.TXT');
      CriticalSection.Enter;
      if not FileExists(potPyTVVDA_prm+'ROOMBILL.TXT') then Rewrite(roomBill)
       else Append(roomBill);
      CriticalSection.Leave;
      tmpRec:='';
      tmpRec:=(PFDChr('$ROOMBILL',10,' '))+
       (PFDChr(IntToStr(Soba),5,' '))+
       '-'+
       (PFDChr(Copy(Trim(FloatToStrF(Saldo,ffFixed,10,2)),1,10),10,' '))+
       (PFDChr(Copy(Trim(FloatToStrF(Placano,ffFixed,10,2)),1,10),10,' '))+
       (PFDChr('0',10,' '))+
       (PFDChr('0',10,' '))+
       (PFDChr('0',10,' '))+
       (PFDChr('0',10,' '))+
       (PFDChr('0',10,' '))+
       (PFDChr('0',10,' '))+
       (PFDChr('0',10,' '))+
       (PFDChr('0',10,' '))+
       (PFDChr(Copy(Trim(FloatToStrF(Dolg,ffFixed,10,2)),1,10),10,' '));
      Writeln(roomBill,tmpRec);

    finally
      try
        CloseFile(roomBill);
      except
      end;
    end;
  end
  else if citajPyTVMEN_prm = '1' then
  begin
    try
      AssignFile(toMENPyTV,potPyTVMEN_prm+'toMENPyTV.TXT');
      CriticalSection.Enter;
      if not FileExists(potPyTVMEN_prm+'toMENPyTV.TXT') then Rewrite(toMENPyTV)
       else Append(toMENPyTV);
      CriticalSection.Leave;
      tmpRec:='55'+
       PFDChr(IntToStr(Soba),5,' ')+
       '00'+
       DateTimeToDDMMYYs(Now)+
       PFDChr('Saldo',32,' ')+
       PFDChr(Copy(Trim(FloatToStrF(Saldo,ffFixed,10,2)),1,9),9,' ')+
       CRLF+
       '55'+
       PFDChr(IntToStr(Soba),5,' ')+
       '00'+
       DateTimeToDDMMYYs(Now)+
       PFDChr('Placano',32,' ')+
       PFDChr(Copy(Trim(FloatToStrF(Placano,ffFixed,10,2)),1,9),9,' ')+
       CRLF+
       '56'+
       PFDChr(IntToStr(Soba),5,' ')+
       DateTimeToDDMMYYs(Now)+
       PFDChr(Copy(Trim(FloatToStrF(Dolg,ffFixed,10,2)),1,9),9,' ');

      Writeln(toMENPyTV,tmpRec);

    finally
      try
        CloseFile(toMENPyTV);
      except
      end;
    end;

  end;

end;

function TdmPyTVToRec.RoomBillFidelio(const Soba : Integer; const STX, ETX, FS: Char) : TStringList; //roombill za fidelio
var
  KoristiVred, Koristi_Prosti,
  PlacaVred, Placa_Prosti,
  PopustVred, Popust_prosti : Double;
  Saldo, Placano, Dolg : Double;
  Obrat_id: Integer;
  JeIndividualni : Boolean;
  DatumDo : TDateTime;

  roomBill: TextFile;
  tmpRec: String;

  sl: TStringList;

  function Tolarska_Cena(Cena_SIT,Cena_VLT : Double; Valuta : LongInt; Datum : TDateTime) : Double;
  begin
    Result := Cena_SIT;

    if (Cena_SIT = 0) AND (Cena_VLT <> 0) then begin
      try
        Result := Cena_VLT * dmTecaji.VrniTec(Datum,1, Valuta);
      except
      end;
    end;
  end;

  function PrijavaJeNosilec(Prijava : LongInt) : boolean;
  begin
    sqlRacun.Close;
    sqlRacun.paramByName('Prijava').AsInteger:=Prijava;
    sqlRacun.Open;

    Result := not (sqlRacun.Eof AND sqlRacun.Bof);
  end;

  function PrijavaJePovezana(Prijava : LongInt) : boolean;
  begin
    sqlRacunPrij.Close;
    sqlRacunPrij.paramByName('Prijava').AsInteger:=Prijava;
    sqlRacunPrij.Open;

    Result := not (sqlRacunPrij.Eof AND sqlRacunPrij.Bof);
  end;

  procedure DolociKoriscenoVrednost(Prijava : LongInt);

    function KolicinaStoritve : Double;
    var
      DatumPrijOd,DatumPrijDo,
      DatStorOd,DatStorDo : TDateTime;
    begin
      DatumPrijOd := Int(sqlPrijava['DAT_ZAC']);
      DatumPrijDo := Int(sqlPrijava['DAT_KON']);

      if DatumPrijOd < Int(DatumDo) then
        DatStorOd := DatumPrijOd
      else
        DatStorOd := Int(DatumDo);

      if (sqlPrijava['STATUS'] = 'A') AND (sqlPrijava['PRIJAVLJEN'] = 'D') then
        DatStorDo := Int(DatumDo)
      else begin
        if DatumPrijDo < Int(DatumDo) then
          DatStorDo := DatumPrijDo
        else
          DatStorDo := Int(DatumDo);
      end;

      Result := DatStorDo - DatStorOd;
    end;

    procedure ObdelajHotelskeStoritve;
    var
      Koliko,Cena : Double;
    begin
      Koliko := KolicinaStoritve;

      Cena := Tolarska_Cena(sqlPrijavaCENA_SIT.AsFloat,
                            sqlPrijavaCENA_VLT.AsFloat,
                            sqlPrijavaVALUTA_ID.AsInteger,
                            Date);

      if Koliko<>0 then begin
        KoristiVred := KoristiVred + (Koliko * Cena);

        if sqlPrijavaNAC_OBR_STORITEV.AsInteger = 1 then
          Koristi_Prosti := Koristi_Prosti + (Koliko * Cena);
      end;
    end;

    procedure ObdelajDodatneStoritve;
    var
      Cena : Double;
    begin
      if (sqlPrijava['DAT_ZAC'] <= DatumDo) then begin

        if (sqlPrijavaCENA_SIT.AsFloat = 0) AND (sqlPrijavaCENA_VLT.AsFloat <> 0) then
          Cena := Tolarska_Cena(sqlPrijavaCENA_SIT.AsFloat,
                                sqlPrijavaCENA_VLT.AsFloat,
                                sqlPrijavaVALUTA_ID.AsInteger,
                                Date)
        else
          Cena := sqlPrijavaCENA_SIT.AsFloat;

        KoristiVred := KoristiVred + (sqlPrijavaKOLICINA.value * Cena);

        if sqlPrijavaNAC_OBR_STORITEV.AsInteger = 1 then
          Koristi_Prosti := Koristi_Prosti + (sqlPrijavaKOLICINA.value * Cena);

      end;
    end;

  begin
    sqlPrijava.Close;
    sqlPrijava.paramByName('Prijava').AsInteger:=Prijava;
    sqlPrijava.Open;

    while not sqlPrijava.Eof do begin

      if (sqlPrijava['VRSTA_STORITVE'] = Bivanje) OR
         (sqlPrijava['VRSTA_STORITVE'] = Dajatve) then
        ObdelajHotelskeStoritve
      else begin
        if sqlPrijavaOBLIKA_STORITVE.AsInteger = 1 then
          ObdelajHotelskeStoritve
        else
          ObdelajDodatneStoritve;
      end;

      sqlPrijava.Next;
    end;
  end;

  procedure DolociPlacanoVrednost(Prijava : LongInt);
  begin
    sqlRacun.First;

    while not sqlRacun.EOF do begin

      {if (tblRacuni['DATUM_RACUNA'] < DatumDo) then begin}

        PlacaVred := PlacaVred + (sqlRacunZNESEK_RACUNA.AsFloat -
                                  sqlRacunDOLG_RACUNA.AsFloat);

        PopustVred := PopustVred + (sqlRacunVR_PROC_POPUST_1.AsFloat +
                                    sqlRacunZNESEK_POPUST_1.AsFloat +
                                    sqlRacunVR_PROC_POPUST_2.AsFloat +
                                    sqlRacunZNESEK_POPUST_2.AsFloat +
                                    sqlRacunVR_PROC_POPUST_3.AsFloat +
                                    sqlRacunZNESEK_POPUST_3.AsFloat +
                                    sqlRacunVR_PROC_POPUST_4.AsFloat +
                                    sqlRacunZNESEK_POPUST_4.AsFloat);

        if sqlRacunHOTEL_PROST.AsInteger = 1 then begin
          Placa_Prosti := Placa_Prosti + (sqlRacunZNESEK_RACUNA.AsFloat -
                                          sqlRacunDOLG_RACUNA.AsFloat);

          Popust_Prosti := Popust_Prosti + (sqlRacunVR_PROC_POPUST_1.AsFloat +
                                            sqlRacunZNESEK_POPUST_1.AsFloat +
                                            sqlRacunVR_PROC_POPUST_2.AsFloat +
                                            sqlRacunZNESEK_POPUST_2.AsFloat +
                                            sqlRacunVR_PROC_POPUST_3.AsFloat +
                                            sqlRacunZNESEK_POPUST_3.AsFloat +
                                            sqlRacunVR_PROC_POPUST_4.AsFloat +
                                            sqlRacunZNESEK_POPUST_4.AsFloat);
        end;

      {end;}

      sqlRacun.Next;
    end;

  end;

  procedure ObdelajPrijavo;
  begin
    DolociKoriscenoVrednost(sqlPrijave_v_sobiPRIJAVA_ID.AsInteger);

    if PrijavaJeNosilec(sqlPrijave_v_sobiPRIJAVA_ID.AsInteger) then
      DolociPlacanoVrednost(sqlPrijave_v_sobiPRIJAVA_ID.AsInteger);

  end;

begin



  KoristiVred := 0;
  Koristi_Prosti := 0;

  PlacaVred := 0;
  Placa_Prosti := 0;

  PopustVred := 0;
  Popust_Prosti := 0;

  JeIndividualni := true;
  DatumDo := Now;

  sl:= TStringList.Create;


  try
    if obratIzSobe_prm = '1' then
    begin
      TmpSQL.Query('select OBRAT_ID from PROSTOR '+
                   'where PROSTOR_ID = '+IntToStr(Soba), 'DBRECEPC');
      Obrat_id := TmpSQL.SQL.FieldByName('OBRAT_ID').AsInteger;
    end else Obrat_id   := TekociObrat_prm;
  except
  end;

  sqlPrijave_v_sobi.Close;

  sqlPrijave_v_sobi.paramByName('Obrat').AsInteger := Obrat_id;
  sqlPrijave_v_sobi.paramByName('Soba').AsInteger := Soba;
  sqlPrijave_v_sobi.Open;


  dmSQL.Query('select TIP_GOST.NAC_OBR_STORITEV NACOBR from TIP_GOST, PRIJAVA '+
               'where PRIJAVA.PRIJAVA_ID='+IntToStr(sqlPrijave_v_sobiPRIJAVA_ID.AsInteger)+
                ' and PRIJAVA.TIP_GOST_ID=TIP_GOST.TIP_GOST_ID', 'dbRecepc');

  if (not dmSQL.Prazno) then
    JeIndividualni := dmsql.sql.FieldByName('NACOBR').asinteger <> 1;


  while not sqlPrijave_v_sobi.EOF do begin

    ObdelajPrijavo;

    sqlPrijave_v_sobi.Next;
  end;


  if JeIndividualni then begin
    Saldo := KoristiVred;
    Placano := PlacaVred + PopustVred;
    Dolg := KoristiVred - Placano;
  end
  else begin
    Saldo := Koristi_Prosti;
    Placano := Placa_Prosti + Popust_Prosti;
    Dolg := Koristi_Prosti - Placano;
  end;

  try


     sl.Add(STX
     + 'XI'
     + FS
     + 'DA' + FormatDateTime('yymmdd',now) + FS + 'TI' + FormatDateTime('hhnnss',now)
     + FS
     + 'RN'
     + IntToStr(Soba)
     + FS
     + 'DC'
     + '123'
     + FS
     + 'G#'
     //+ IntToStr(stGosta)
     + IntToStr(Soba)
     + FS
     + 'BD'
     + 'saldo'
     + FS
     + 'BI'
     + IntToStr(Round(saldo*100))
     + FS
     + ETX);

     sl.Add(STX
     + 'XI'
     + FS
     + 'DA' + FormatDateTime('yymmdd',now) + FS + 'TI' + FormatDateTime('hhnnss',now)
     + FS
     + 'RN'
     + IntToStr(soba)
     + FS
     + 'DC'
     + '123'
     + FS
     + 'G#'
     //+ stGosta
     + IntToStr(Soba)
     + FS
     + 'BD'
     + 'placano'
     + FS
     + 'BI'
     + IntToStr(Round(-placano*100))
     + FS
     + ETX);

     sl.Add(STX
     + 'XB'
     + FS
     + 'DA' + FormatDateTime('yymmdd',now) + FS + 'TI' + FormatDateTime('hhnnss',now)
     + FS
     + 'RN'
     + IntToStr(Soba)
     + FS
     + 'DC'
     + '123'
     + FS
     + 'G#'
     + IntToStr(Soba)
     + FS
     + 'BA'
     + IntToStr(Round(dolg*100))
     + FS
     + ETX);

    Result:= sl;
  except
    Result:= nil;
  end;
end;

function TdmPyTVToRec.RoomBillSL(const Soba : Integer) : TStringList; //roombill vrne StringList
var
  KoristiVred, Koristi_Prosti,
  PlacaVred, Placa_Prosti,
  PopustVred, Popust_prosti : Double;
  Saldo, Placano, Dolg : Double;
  Obrat_id: Integer;
  JeIndividualni : Boolean;
  DatumDo : TDateTime;

  roomBill: TextFile;
  tmpRec: String;

  sl: TStringList;

  function Tolarska_Cena(Cena_SIT,Cena_VLT : Double; Valuta : LongInt; Datum : TDateTime) : Double;
  begin
    Result := Cena_SIT;

    if (Cena_SIT = 0) AND (Cena_VLT <> 0) then begin
      try
        Result := Cena_VLT * dmTecaji.VrniTec(Datum,1, Valuta);
      except
      end;
    end;
  end;

  function PrijavaJeNosilec(Prijava : LongInt) : boolean;
  begin
    sqlRacun.Close;
    sqlRacun.paramByName('Prijava').AsInteger:=Prijava;
    sqlRacun.Open;

    Result := not (sqlRacun.Eof AND sqlRacun.Bof);
  end;

  function PrijavaJePovezana(Prijava : LongInt) : boolean;
  begin
    sqlRacunPrij.Close;
    sqlRacunPrij.paramByName('Prijava').AsInteger:=Prijava;
    sqlRacunPrij.Open;

    Result := not (sqlRacunPrij.Eof AND sqlRacunPrij.Bof);
  end;

  procedure DolociKoriscenoVrednost(Prijava : LongInt);

    function KolicinaStoritve : Double;
    var
      DatumPrijOd,DatumPrijDo,
      DatStorOd,DatStorDo : TDateTime;
    begin
      DatumPrijOd := Int(sqlPrijava['DAT_ZAC']);
      DatumPrijDo := Int(sqlPrijava['DAT_KON']);

      if DatumPrijOd < Int(DatumDo) then
        DatStorOd := DatumPrijOd
      else
        DatStorOd := Int(DatumDo);

      if (sqlPrijava['STATUS'] = 'A') AND (sqlPrijava['PRIJAVLJEN'] = 'D') then
        DatStorDo := Int(DatumDo)
      else begin
        if DatumPrijDo < Int(DatumDo) then
          DatStorDo := DatumPrijDo
        else
          DatStorDo := Int(DatumDo);
      end;

      Result := DatStorDo - DatStorOd;
    end;

    procedure ObdelajHotelskeStoritve;
    var
      Koliko,Cena : Double;
    begin
      Koliko := KolicinaStoritve;

      Cena := Tolarska_Cena(sqlPrijavaCENA_SIT.AsFloat,
                            sqlPrijavaCENA_VLT.AsFloat,
                            sqlPrijavaVALUTA_ID.AsInteger,
                            Date);

      if Koliko<>0 then begin
        KoristiVred := KoristiVred + (Koliko * Cena);

        if sqlPrijavaNAC_OBR_STORITEV.AsInteger = 1 then
          Koristi_Prosti := Koristi_Prosti + (Koliko * Cena);
      end;
    end;

    procedure ObdelajDodatneStoritve;
    var
      Cena : Double;
    begin
      if (sqlPrijava['DAT_ZAC'] <= DatumDo) then begin

        if (sqlPrijavaCENA_SIT.AsFloat = 0) AND (sqlPrijavaCENA_VLT.AsFloat <> 0) then
          Cena := Tolarska_Cena(sqlPrijavaCENA_SIT.AsFloat,
                                sqlPrijavaCENA_VLT.AsFloat,
                                sqlPrijavaVALUTA_ID.AsInteger,
                                Date)
        else
          Cena := sqlPrijavaCENA_SIT.AsFloat;

        KoristiVred := KoristiVred + (sqlPrijavaKOLICINA.value * Cena);

        if sqlPrijavaNAC_OBR_STORITEV.AsInteger = 1 then
          Koristi_Prosti := Koristi_Prosti + (sqlPrijavaKOLICINA.value * Cena);

      end;
    end;

  begin
    sqlPrijava.Close;
    sqlPrijava.paramByName('Prijava').AsInteger:=Prijava;
    sqlPrijava.Open;

    while not sqlPrijava.Eof do begin

      if (sqlPrijava['VRSTA_STORITVE'] = Bivanje) OR
         (sqlPrijava['VRSTA_STORITVE'] = Dajatve) then
        ObdelajHotelskeStoritve
      else begin
        if sqlPrijavaOBLIKA_STORITVE.AsInteger = 1 then
          ObdelajHotelskeStoritve
        else
          ObdelajDodatneStoritve;
      end;

      sqlPrijava.Next;
    end;
  end;

  procedure DolociPlacanoVrednost(Prijava : LongInt);
  begin
    sqlRacun.First;

    while not sqlRacun.EOF do begin

      {if (tblRacuni['DATUM_RACUNA'] < DatumDo) then begin}

        PlacaVred := PlacaVred + (sqlRacunZNESEK_RACUNA.AsFloat -
                                  sqlRacunDOLG_RACUNA.AsFloat);

        PopustVred := PopustVred + (sqlRacunVR_PROC_POPUST_1.AsFloat +
                                    sqlRacunZNESEK_POPUST_1.AsFloat +
                                    sqlRacunVR_PROC_POPUST_2.AsFloat +
                                    sqlRacunZNESEK_POPUST_2.AsFloat +
                                    sqlRacunVR_PROC_POPUST_3.AsFloat +
                                    sqlRacunZNESEK_POPUST_3.AsFloat +
                                    sqlRacunVR_PROC_POPUST_4.AsFloat +
                                    sqlRacunZNESEK_POPUST_4.AsFloat);

        if sqlRacunHOTEL_PROST.AsInteger = 1 then begin
          Placa_Prosti := Placa_Prosti + (sqlRacunZNESEK_RACUNA.AsFloat -
                                          sqlRacunDOLG_RACUNA.AsFloat);

          Popust_Prosti := Popust_Prosti + (sqlRacunVR_PROC_POPUST_1.AsFloat +
                                            sqlRacunZNESEK_POPUST_1.AsFloat +
                                            sqlRacunVR_PROC_POPUST_2.AsFloat +
                                            sqlRacunZNESEK_POPUST_2.AsFloat +
                                            sqlRacunVR_PROC_POPUST_3.AsFloat +
                                            sqlRacunZNESEK_POPUST_3.AsFloat +
                                            sqlRacunVR_PROC_POPUST_4.AsFloat +
                                            sqlRacunZNESEK_POPUST_4.AsFloat);
        end;

      {end;}

      sqlRacun.Next;
    end;

  end;

  procedure ObdelajPrijavo;
  begin
    DolociKoriscenoVrednost(sqlPrijave_v_sobiPRIJAVA_ID.AsInteger);

    if PrijavaJeNosilec(sqlPrijave_v_sobiPRIJAVA_ID.AsInteger) then
      DolociPlacanoVrednost(sqlPrijave_v_sobiPRIJAVA_ID.AsInteger);

  end;

begin



  KoristiVred := 0;
  Koristi_Prosti := 0;

  PlacaVred := 0;
  Placa_Prosti := 0;

  PopustVred := 0;
  Popust_Prosti := 0;

  JeIndividualni := true;
  DatumDo := Now;

  sl:= TStringList.Create;


  try
    if obratIzSobe_prm = '1' then
    begin
      TmpSQL.Query('select OBRAT_ID from PROSTOR '+
                   'where PROSTOR_ID = '+IntToStr(Soba), 'DBRECEPC');
      Obrat_id := TmpSQL.SQL.FieldByName('OBRAT_ID').AsInteger;
    end else Obrat_id   := TekociObrat_prm;
  except
  end;

  sqlPrijave_v_sobi.Close;

  sqlPrijave_v_sobi.paramByName('Obrat').AsInteger := Obrat_id;
  sqlPrijave_v_sobi.paramByName('Soba').AsInteger := Soba;
  sqlPrijave_v_sobi.Open;


  dmSQL.Query('select TIP_GOST.NAC_OBR_STORITEV NACOBR from TIP_GOST, PRIJAVA '+
               'where PRIJAVA.PRIJAVA_ID='+IntToStr(sqlPrijave_v_sobiPRIJAVA_ID.AsInteger)+
                ' and PRIJAVA.TIP_GOST_ID=TIP_GOST.TIP_GOST_ID', 'dbRecepc');

  if (not dmSQL.Prazno) then
    JeIndividualni := dmsql.sql.FieldByName('NACOBR').asinteger <> 1;


  while not sqlPrijave_v_sobi.EOF do begin

    ObdelajPrijavo;

    sqlPrijave_v_sobi.Next;
  end;


  if JeIndividualni then begin
    Saldo := KoristiVred;
    Placano := PlacaVred + PopustVred;
    Dolg := KoristiVred - Placano;
  end
  else begin
    Saldo := Koristi_Prosti;
    Placano := Placa_Prosti + Popust_Prosti;
    Dolg := Koristi_Prosti - Placano;
  end;

  try


     sl.Add(IntToStr(Round(saldo*100)));
     sl.Add(IntToStr(Round(placano*100)));
     sl.Add(IntToStr(Round(dolg*100)));

    Result:= sl;
  except
    Result:= nil;
  end;
end;




function TdmPyTVToRec.RefreshPyTV: Boolean;
begin
  try
    Result:= True;
    sqlPrijSobe.Close;
    if vecSistemov_prm='1' then sqlPrijSobe.paramByName('Obrat').AsInteger:=TekociObrat_prm;
    //sqlPrijSobe.paramByName('Obrat').AsInteger:=TekociObrat_prm;
    sqlPrijSobe.Open;

    if citajPyTVMEN_prm='1' then  {inicializacija MEN}
    begin
      try
        Form1.EdStatPyTVMEN.Color:=clLime;
        AssignFile(toMENPyTV,potPyTVMEN_prm+'toMENPyTV.TXT');
        if not FileExists(potPyTVMEN_prm+'toMENPyTV.TXT') then Rewrite(toMENPyTV);
        try
          Append(toMENPyTV);
        except
        end;
      except
        Result:= False;
      end;
    end;

    if citajPyTVVDA_prm='1' then  {inicializacija VDA}
    begin
      try
        Form1.EdStatPyTVVDA.Color:=clLime;
        AssignFile(setRoom1,potPyTVVDA_prm+'SETROOM.TXT');
        if not FileExists(potPyTVVDA_prm+'SETROOM.TXT') then
         Rewrite(setRoom1);

        try
          Append(setRoom1);
        except
        end;
      except
        Result:= False;
      end;
    end;

    if citajPyTVMEN_prm='1' then
    begin {refersh sobe MEN}
      while not sqlPrijSobe.EOF do begin

        if sqlPrijSobePRIJAVA.AsInteger = 0 then
        begin   { ChkOut }

          recToWrite :='11'+
           LeftPadChr(Trim(sqlTelPrijPROSTOR_ID.AsString),5,'0');
          Writeln(toMENPyTV,recToWrite);

        end

        else begin   { ChkIn }
          if enableVideo_prm= '1' then
          begin {EnableVideoImmediately}
            recToWrite:='23'+
             LeftPadChr(Trim(sqlPrijSobePROSTOR_ID.AsString),5,'0');
            Writeln(toMENPyTV,recToWrite);
            recToWrite:='';
          end;

          recToWrite:='10'+
           LeftPadChr(Trim(sqlPrijSobePROSTOR_ID.AsString),5,'0')+
           PFDChr('',36,' ')+
           PFDChr(ReplaceSumnike(Trim(sqlTelPrijPRIIMEK.AsString)),36,' ')+
           PFDChr(Trim(DateTimeToDDMMYYs(Now+14)),8,' ');
           if vic_prm = '1' then recToWrite:= recToWrite + 'Y' else recToWrite:= recToWrite + 'N';
           if vco_prm = '1' then recToWrite:= recToWrite + 'Y' else recToWrite:= recToWrite + 'N';
           recToWrite:= recToWrite +'0000';
          if Trim(sqlTelPrijSTATUS.AsString)='N' then recToWrite:= recToWrite +'0'
           else if Trim(sqlTelPrijSTATUS.AsString)='B' then recToWrite:= recToWrite +'0'
           else recToWrite:= recToWrite +'1';
          recToWrite:= recToWrite + 'N' + 'abbbb';
          Writeln(toMENPyTV,recToWrite);
          recToWrite:='';
        end;

        sqlPrijSobe.Next;
      end;
      CloseFile(toMENPyTV);
    end;

    if citajPyTVVDA_prm='1' then   {VDA PayTV}
    begin {refersh sobe MEN}
      while not sqlPrijSobe.EOF do begin

        if sqlPrijSobePRIJAVA.AsInteger = 0 then begin   { ChkOut }

          recToWrite :=PFDChr('$CHECKOUT',10,' ')+
           PFDChr(Trim(sqlTelPrijPROSTOR_ID.AsString),5,' ')+
           {PFDChr(Trim(sqlTelPrijIME.AsString),30,' ')+}
           PFDChr('',30,' ')+
           PFDChr('',30,' ')+
           PFDChr('',3,' ')+
           PFDChr('',10,' ')+
           PFDChr('',1,' ')+
           PFDChr('VDA',20,' ')+'1';
          Writeln(setRoom1,recToWrite);

        end

        else begin   { ChkIn }
           recToWrite := PFDChr('$CHECKIN',10,' ')+
            PFDChr(Trim(sqlTelPrijPROSTOR_ID.AsString),5,' ')+
            {PFDChr(Trim(sqlTelPrijIME.AsString),30,' ')+}
            PFDChr('',30,' ')+
            PFDChr(Trim(sqlTelPrijPRIIMEK.AsString),30,' ')+
            PFDChr(Trim(sqlTelPrijJEZIK.AsString),3,' ')+
            PFDChr(Trim(sqlTelPrijTITULA.AsString),10,' ')+
            PFDChr(Trim(sqlTelPrijSTATUS.AsString),1,' ')+
            PFDChr('VDA',20,' ')+'1';
           Writeln(setRoom1,recToWrite);
        end;

        sqlPrijSobe.Next;
      end;
      CloseFile(setRoom1);
    end;
  except
    Result:= False;
  end;
end;

function TdmPyTVToRec.RefreshPyTVFidelio(const STX, ETX, FS: char; const system:String): TStringList; //vrne goste za fidelio server
var
  tempList: TStringList;
  recToWrite: String;
begin
  try
    tempList:= TStringList.Create;

    sqlPrijSobe.Close;
    if vecSistemov_prm='1' then sqlPrijSobe.paramByName('Obrat').AsInteger:=TekociObrat_prm;

    sqlPrijSobe.Open;

    while not sqlPrijSobe.EOF do
    begin

      if sqlPrijSobePRIJAVA.AsInteger = 0 then
      begin   { ChkOut }
        if system='eona' then
        begin
          tempList.Add(STX
           + 'GO'
           + FS
           + 'DA'
           + FormatDateTime('yymmdd',now) + FS + 'TI' + FormatDateTime('hhnnss',now)
           + FS
           + 'RN'
           + Trim(sqlPrijSobePROSTOR_ID.AsString)
           + FS
           + 'G#'
           //+ stGosta
           + Trim(sqlPrijSobePROSTOR_ID.AsString)
           + FS
           + 'GS'
           + 'N'
           + FS
           + ETX);
        end else
        if system='BBSM' then
        begin
          tempList.Add(STX
           + 'GO'
           + FS
           + 'G#'
           + Trim(sqlPrijSobePROSTOR_ID.AsString)
           + FS
           + 'RN'
           + Trim(sqlPrijSobePROSTOR_ID.AsString)
           + FS
           + 'NP'
           + FS
           + ETX);
        end;
      end

      else begin   { ChkIn }


        if system = 'eona' then
        begin
          recToWrite:= STX
           + 'GI'
           + FS
           + 'DA'
           + FormatDateTime('yymmdd',now) + FS + 'TI' + FormatDateTime('hhnnss',+ Now)
           + FS
           + 'RN'
           + Trim(sqlPrijSobePROSTOR_ID.AsString)
           + FS
           + 'G#'
           //+ Trim(sqlTelPrijGOST_ID.AsString)
           + Trim(sqlPrijSobePROSTOR_ID.AsString)
           + FS
           + 'GT'
           + Trim(sqlPrijSobeTITULA.AsString)
           + FS
           + 'GF'
           + Trim(sqlPrijSobeIME.AsString)
           + FS
           + 'GN'
           + Trim(sqlPrijSobePRIIMEK.AsString)
           + FS
           + 'GL';
          if  (sqlPrijSobeJEZIK.AsString = 'SLO') or (sqlPrijSobeJEZIK.AsString = 'SI')
           or (sqlPrijSobeJEZIK.AsString = 'YU') or (sqlPrijSobeJEZIK.AsString = 'SCG')
           or (sqlPrijSobeJEZIK.AsString = 'HR') or (sqlPrijSobeJEZIK.AsString = 'SRB') then recToWrite:= recToWrite + 'SI'
           else if  (sqlPrijSobeJEZIK.AsString = 'ITA') or (sqlPrijSobeJEZIK.AsString = 'IT') then recToWrite:= recToWrite + 'IT'
           else if  (sqlPrijSobeJEZIK.AsString = 'GER') or (sqlPrijSobeJEZIK.AsString = 'GE') then recToWrite:= recToWrite + 'GE'
           else if  (sqlPrijSobeJEZIK.AsString = 'FRA') or (sqlPrijSobeJEZIK.AsString = 'FR') then recToWrite:= recToWrite + 'FR'
           else if  (sqlPrijSobeJEZIK.AsString = 'JAP') or (sqlPrijSobeJEZIK.AsString = 'JA') then recToWrite:= recToWrite + 'JA'
           else if  (sqlPrijSobeJEZIK.AsString = 'SPA') or (sqlPrijSobeJEZIK.AsString = 'SP') then recToWrite:= recToWrite + 'SP'
           else if  (sqlPrijSobeJEZIK.AsString = 'RUS') or (sqlPrijSobeJEZIK.AsString = 'RU') then recToWrite:= recToWrite + 'RU'
           else recToWrite:= recToWrite + 'EA';
           recToWrite:= recToWrite
           + FS
           //+ 'SF'
           //+ FS
           + 'TV'
           + 'X'
           + FS
           + 'VR'
           + 'VB'
           + FS
           + 'GS'
           + 'N'
           + FS
           + ETX;
          tempList.Add(recToWrite); 
        end else
        if system = 'BBSM' then
        begin
          tempList.Add(STX
           + 'GI'
           + FS
           + 'G#'
           + Trim(sqlPrijSobePROSTOR_ID.AsString)
           + FS
           + 'RN'
           + Trim(sqlPrijSobePROSTOR_ID.AsString)
           + FS
           + 'A0'
           + ''
           + FS
           + 'A1'
           + ''
           + FS
           + 'GA'
           + FormatDateTime('yymmdd',Now)
           + FS
           + 'GD'
           + FormatDateTime('yymmdd',Now+5)
           + FS
           + 'GL'
           + 'En'
           + FS
           + 'GN'
           + Trim(sqlPrijSobePRIIMEK.AsString)
           + FS
           + 'GT'
           + Trim(sqlPrijSobeTITULA.AsString)
           + FS
           + 'GV'
           + 'N'
           + FS
           + 'NP'
           + FS
           + ETX);
        end;


      end;

      sqlPrijSobe.Next;
    end;

    Result:= tempList;
  except
    Result:= nil;
  end;
end;


end.
