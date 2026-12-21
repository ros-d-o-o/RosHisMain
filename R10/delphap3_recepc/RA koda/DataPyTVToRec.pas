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
    procedure dmPyTVToRecCreate(Sender: TObject);
  private
    { Private declarations }
    TmpSQL : TdmSQL;
    setRoom,persMsg: TextFile;
    recToWrite: String;
    rezObdelanoCNS, rezPrenosCNS: Boolean;
  public
    { Public declarations }
    TekociObrat_prm,SifraPyTV_prm,OtrokStar_prm : Integer;
    VhodJeVrednost_prm : boolean;
    DecodeStor_prm,DecodeSM_prm : string;

    function VpisiPyTVToRec(Soba,Kolicina : Integer) : boolean;
    procedure InicializirajParametre;
    procedure Prenos_CheckIn;
    function MsgRead(roomNumber:Integer): Boolean;
    procedure PrenosTel_ToCentrala;

    procedure PrenosRezSob_ToCNS;

    function VpisiPTTImpulze(Telefon,Impulzi : LongInt; KlicSevilka : string;
                             DatumKlic,DatumKonca,DatumZapisa,Traja : TDateTime) : boolean;
    function VpisiMiniBarToRec(Telefon,Koda,Kolicina : Integer) : boolean;
    function SprostiSobo(Telefon,Status : LongInt) : boolean;

    function RoomBill(Soba : integer) : boolean;

    function SeznamGostovSobe(Blagajna: String; Obrat,Soba : Integer) : boolean;
    function VpisiGastroToRec(Obrat,Prijava : integer; St_Kase, St_stor, St_Racuna : Integer; ZNESEK : Double) : boolean;

  end;

var
  dmPyTVToRec: TdmPyTVToRec;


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



    AssignFile(setRoom,potPyTVVDA_prm+'SETROOM.TXT');
    if not FileExists(potPyTVVDA_prm+'SETROOM.TXT') then Rewrite(setRoom);
    Append(setRoom);

    sqlNoviGosti.Close;
    sqlNoviGosti.ParamByName('Obrat').AsInteger := TekociObrat_prm;
    sqlNoviGosti.ParamByName('Datum').AsDateTime := DatumOd;
    sqlNoviGosti.ParamByName('Otrok').AsInteger:= OtrokStar_prm;
    sqlNoviGosti.Open;


    while not sqlNoviGosti.Eof do begin

      {CheckOut}
      recToWrite :=PFDChr('$CHECKOUT',10,' ')+
       PFDChr(Trim(sqlNoviGostiPROSTOR_ID.AsString),5,' ');
      Writeln(setRoom,recToWrite);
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
      Writeln(setRoom,recToWrite);
      recToWrite:='';

      sqlNoviGosti.Next;
    end;

    CloseFile(setRoom);

    ZapisiTermin;
  except
    Form1.EdStatPyTVVDA.Color:=clRed;
  {$I-}
    CloseFile(setRoom);
   {$I+}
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
  SifraPTT_prm      := 1;

  DecodeStor_prm := '-S-';
  DecodeSM_prm   := '-K';


  if IniFileName<>'' then
    with TIniFile.Create(IniFileName) do begin

      TekociObrat_prm     := ReadInteger('PARAMETRI','TekociObrat', 1);
      SifraPyTV_prm       := ReadInteger('PARAMETRI','SIFRA PyTV', 1);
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
begin
  try
    TmpSQL.Exec('delete from TELPRIJ where PROSTOR_ID='+IntToStr(roomNumber), 'DBRECEPC');
    Result:= True;
  except
    Result:= False;
  end;
end;


procedure TdmPyTVToRec.PrenosTel_ToCentrala;
var
  TelAI : Integer;
  caracasOK, cnsOK, ptvOK : Boolean;
begin
  try
    caracasOK:= True;
    cnsOK:= True;
    ptvOK:= True;

    if citajCaracas_prm='1' then begin
      try
        Form1.EdStatCaracas.Color:=clLime;
        if not FileExists(potdocaracas_prm+'ROS_CARA.FTP') then Rewrite(rosToCaracas);
        Append(rosToCaracas);
      except
        caracasOK:=False;
      end;
    end;

    if citajPyTVVDA_prm='1' then begin
      try
        Form1.EdStatPyTVVDA.Color:=clLime;
        AssignFile(setRoom,potPyTVVDA_prm+'SETROOM.TXT');
        if not FileExists(potPyTVVDA_prm+'SETROOM.TXT') then
         Rewrite(setRoom);
        Append(setRoom);
        AssignFile(persMsg,potPyTVVDA_prm+'PERSMSG.TXT');
        if not FileExists(potPyTVVDA_prm+'PERSMSG.TXT') then
         Rewrite(persMsg);
        Append(persMsg);
      except
        ptvOK:=False;
      end;
    end;


    if citajCNS_prm='1' then
    begin
      Form1.EdStatCNS.Color:=clLime;

    end;


    sqlTelPrij.Close;
    sqlTelPrij.Open;

    while not sqlTelPrij.Eof do begin
      TelAI := sqlTelPrijTELPRIJ_AI.AsInteger;

      if citajCaracas_prm='1' then
      begin {bere OPERACIJE za CARACAS}
        try
          case sqlTelPrijOPERACIJA.AsInteger of
            1 : caracasOK:= CheckIn(sqlTelPrijTEL.AsString,{drzava}'01',sqlTelPrijIMEGOSTA.AsString); { sprosti telefonsko številko }
            2 : caracasOK:= CheckOut(sqlTelPrijTEL.AsString,{drzava}'01',sqlTelPrijIMEGOSTA.AsString); { zakleni telefonsko številko }
            3 : caracasOK:= WakeUp(sqlTelPrijTEL.AsString, sqlTelPrijDATUM_URA.AsDateTime,'1',{za vsak dan}False); { postavi bujenje }
            4 : caracasOK:= WakeUp(sqlTelPrijTEL.AsString, sqlTelPrijTEL.AsDateTime,'0',{za vsak dan}False); { sprosti bujenje }
          end;
        except
          caracasOK:=False;
        end;
      end;

      if citajCNS_prm='1' then
      begin {bere operacije za CNS}
        try
          case sqlTelPrijOPERACIJA.AsInteger of
            11: dmsql.exec('UPDATE ROS_CNSHR SET REZIM='+IntToStr(Stat_CheckIn_prm)+' WHERE SOBA_ID='+IntToStr(sqlTelPrijPROSTOR_ID.asinteger),'DBRECEPC');
            12: dmsql.exec('UPDATE ROS_CNSHR SET REZIM='+IntToStr(Stat_CheckOut_prm)+' WHERE SOBA_ID='+IntToStr(sqlTelPrijPROSTOR_ID.asinteger),'DBRECEPC');
          end;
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
                  PFDChr(Trim(sqlTelPrijPROSTOR_ID.AsString),5,' ');
                 Writeln(setRoom,recToWrite);

                 recToWrite := PFDChr('$CHECKIN',10,' ')+
                  PFDChr(Trim(sqlTelPrijPROSTOR_ID.AsString),5,' ')+
                  {PFDChr(Trim(sqlTelPrijIME.AsString),30,' ')+}
                  PFDChr('',30,' ')+
                  PFDChr(Trim(sqlTelPrijPRIIMEK.AsString),30,' ')+
                  PFDChr(Trim(sqlTelPrijJEZIK.AsString),3,' ')+
                  PFDChr(Trim(sqlTelPrijTITULA.AsString),10,' ')+
                  PFDChr(Trim(sqlTelPrijSTATUS.AsString),1,' ')+
                  PFDChr('VDA',20,' ')+'1';
                 Writeln(setRoom,recToWrite);
                 recToWrite:='';

               end;

            21 : begin

                   if (sqlTelPrijSTATUS.AsString = 'A')or(sqlTelPrijSTATUS.AsString = 'B')  then
                    if (sqlTelPrijPRIJAVLJEN.AsString <> 'X') then
                    begin {blokada za Pay TV}
                      recToWrite := PFDChr('$CHECKIN',10,' ')+
                       PFDChr(Trim(sqlTelPrijPROSTOR_ID.AsString),5,' ')+
                      // PFDChr(Trim(sqlTelPrijIME.AsString),30,' ')+
                       PFDChr('',30,' ')+
                       PFDChr(Trim(sqlTelPrijPRIIMEK.AsString),30,' ')+
                       PFDChr(Trim(sqlTelPrijJEZIK.AsString),3,' ')+
                       PFDChr(Trim(sqlTelPrijTITULA.AsString),10,' ')+
                       PFDChr(Trim(sqlTelPrijSTATUS.AsString),1,' ')+
                       PFDChr('VDA',20,' ')+'1';
                      Writeln(setRoom,recToWrite);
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
                     Writeln(setRoom,recToWrite);}

                     recToWrite:='';
                   end;
               end;

            12: begin      {CheckOut}
                 recToWrite :=PFDChr('$CHECKOUT',10,' ')+
                  PFDChr(Trim(sqlTelPrijPROSTOR_ID.AsString),5,' ');
                 Writeln(setRoom,recToWrite);
               end;
          end;
          ptvOK:=True;
        except
          ptvOK:=False;
        end;
      end;

      case sqlTelPrijOPERACIJA.AsInteger of  //brise iz TELPRIJ opravljene vrstice

        1,2,3,4: if caracasOK then TmpSQL.Exec('delete from TELPRIJ where TELPRIJ_AI='+IntToStr(TelAI), 'DBRECEPC');

       // tu je lahko prblem, da eno zasteka in drugo zaradi tega narobe(vec krat isto poslje) dela, ker so skupne operacije
        11,12: if ptvOK and cnsOK then TmpSQL.Exec('delete from TELPRIJ where TELPRIJ_AI='+IntToStr(TelAI), 'DBRECEPC');

        21: if (sqlTelPrijPRIJAVLJEN.AsString = 'A') then
              TmpSQL.Exec('update TELPRIJ set PRIJAVLJEN=''X''where TELPRIJ_AI='+IntToStr(TelAI), 'DBRECEPC')
            else if (sqlTelPrijPRIJAVLJEN.AsString <> 'X') AND (sqlTelPrijPRIJAVLJEN.AsString <> 'A') then
              TmpSQL.Exec('delete from TELPRIJ where TELPRIJ_AI='+IntToStr(TelAI), 'DBRECEPC');

      end;

      //if caracasOK and cnsOK and ptvOK then TmpSQL.Exec('delete from TELPRIJ where TELPRIJ_AI='+IntToStr(TelAI), 'DBRECEPC');


      sqlTelPrij.Next;
    end;

    if citajCaracas_prm='1' then
    try
        CloseFile(rosToCaracas);
    except
      caracasOK:=False;
    end;

    if not caracasOK then Form1.EdStatCaracas.Color:=clRed;
    if not cnsOK then Form1.EdStatCNS.Color:=clRed;
    if not ptvOK then Form1.EdStatPyTVVDA.Color:=clRed;

    if citajPyTVVDA_prm='1' then
    try
      CloseFile(setRoom);
      CloseFile(persMsg);
    except
      ptvOK:=False;
    end;

  except
    if citajCaracas_prm='1' then Form1.EdStatCaracas.Color:=clRed;
    if citajCNS_prm='1' then Form1.EdStatCNS.Color:=clRed;
    if citajPyTVVDA_prm='1' then Form1.EdStatPyTVVDA.Color:=clRed;

 //  {$I-}
    try
      try
        CloseFile(rosToCaracas);
      except
      end;
      try
        CloseFile(setRoom);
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
end;

//-------------------------------------------------------------------------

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
        dmsql.exec('UPDATE ROS_CNSHR SET REZIM='+IntToStr(Stat_Rezerv_prm)+' WHERE REZIM='+IntToStr(Stat_CheckOut_prm)+' AND SOBA_ID='+IntToStr(sqlRezSobPROSTOR_ID.asinteger),'DBRECEPC');
        rezObdelanoCNS:=False;
      end;
      Off:= rezObdelanoCNS;

      if not rezPrenosCNS and (not rezObdelanoCNS) then{ CNS - off - nonshow}
      begin
        dmsql.exec('UPDATE ROS_CNSHR SET REZIM='+IntToStr(Stat_CheckOut_prm)+' WHERE REZIM='+IntToStr(Stat_Rezerv_prm)+' AND SOBA_ID='+IntToStr(sqlRezSobPROSTOR_ID.asinteger),'DBRECEPC');
        Off :=True;

      end;

      sqlRezSob.Next;
    end;
  except
    Form1.EdStatCNS.Color:=clLime;
  end;

  rezObdelanoCNS := Off;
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

function TdmPyTVToRec.VpisiMiniBarToRec(Telefon,Koda,Kolicina : Integer) : boolean;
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
                           '705' +','+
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

  PostaviStevilkoSobe;

  if Soba_id<>0 then
    PostaviPrijavoGosta;

  if (Prijava_id<>0) then begin

    PostaviSifroMiniBar;

    CenaMB := CenaStoritveNaDan(IND_CENIK,Obrat_id,Dodatne,SifraMB,SifraTolar,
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

      gosti:=gosti+(sqlGosti_v_sobiIMEGOSTA.AsString+CRLF+
       sqlGosti_v_sobiPRIJAVA_ID.AsString+CRLF);

      sqlGosti_v_sobi.Next;
    end;
    if not FileExists(potDoPOSEOdgovori_prm+'VSOBI.'+blagajna) then
    begin
      AssignFile(vSobi,potDoPOSEOdgovori_prm+'VSOBI.'+blagajna);
      Rewrite(vSobi);
      Write(vSobi, gosti);
    end else result:= False;
  except
    result:= False;
  end;

end;

function TdmPyTVToRec.VpisiGastroToRec(Obrat,Prijava : integer; St_Kase, St_stor, St_Racuna : Integer; ZNESEK : Double) : boolean;
var
  Pozicija,ObracStor : LongInt;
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

begin
  Result := false;

  try
    ObracStor := NacinObracunaStoritve;
    Sedaj := Now;
    str(Znesek:13:2,CenaStor_str);
    Pozicija := NovaPozicija;

    Stavek := 'insert into PREMESTITEV '+
                         '(PRIJAVA_ID,PREMESTITEV_ID,OBRAT_ID,'+
                          'STATUS,PRIJAVLJEN,IZPIS_DANE,'+
                          'NAC_OBR_STORITEV,DAT_ZAC,DAT_KON,'+
                          'VRSTA_PROSTORA,VRSTA_STORITVE,'+
                          'STORITEV_ID,'+
                          'CENIK_AI,KOLICINA,VALUTA_ID,'+
                          'CENA_SIT,CENA_VLT,POGODBA_ID,OSEBA_ID) '+
                'values ('+IntToStr(Prijava)+','+IntToStr(Pozicija)+','+IntToStr(Obrat)+','+
                            #39+'N'+#39+',' + #39+'D'+#39+',' + '0' +','+
                           IntToStr(ObracStor)+','+FormatSQLDateTime(Sedaj)+','+FormatSQLDateTime(Sedaj)+','+
                           '0' +','+IntToStr(8)+','+
                           DecodeStor_prm+','+
                           '0' +','+ '1' +','+ '705' +','+
                           CenaStor_str+','+'0' +','+IntToStr(St_Racuna)+','+
                           DecodeSM_prm+')';


    Replace(Stavek,'-K-',IntToStr(St_Kase),False);
    Replace(Stavek,'-S-',IntToStr(St_stor),False);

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

  sqlPrijave_v_sobi.Close;
  sqlPrijave_v_sobi.paramByName('Obrat').AsInteger := TekociObrat_prm;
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

end;


end.
