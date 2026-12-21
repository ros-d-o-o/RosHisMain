unit DataCheckPTT;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, DataSQL, MailSlotUtils, Db, Service1,uServiceProvider, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmCheckPTT = class(TDataModule)
    sqlTelSobe: TFDQuery;
    sqlTelSobeTEL: TFloatField;
    sqlFacility: TFDQuery;
    SqlF_prij: TFDQuery;
    SqlF_rez: TFDQuery;
    sqlFacilityOBRAT_ID: TFloatField;
    sqlFacilityREZERVACIJA_ID: TFloatField;
    sqlFacilityPRIHOD_REZ: TDateTimeField;
    sqlFacilityODHOD_REZ: TDateTimeField;
    sqlFacilityPRIJAVA_ID: TFloatField;
    sqlFacilityPRIHOD: TDateTimeField;
    sqlFacilityODHOD: TDateTimeField;
    sqlFacilityPRIIMEK: TStringField;
    sqlFacilityIME: TStringField;
    sqlFacilityDRZAVA: TStringField;
    sqlFacilitySTATUS: TStringField;
    sqlFacilityPARTNER_ID: TFloatField;
    sqlFacilitySKUPINA: TStringField;
    sqlFacilityDAT_ROJEN: TDateTimeField;
    sqlFacilityODRASLI: TFloatField;
    sqlFacilityOTROK: TFloatField;
    sqlFacilityGOST_ID: TFloatField;
    SqlF_prijMS: TFDQuery;
    sqlFacilitySinhro: TFDQuery;
    sqlFacilitySinhroSORT: TStringField;
    sqlFacilitySinhroOPERACIJA: TFloatField;
    sqlFacilitySinhroSOBA: TFloatField;
    sqlFacilitySinhroID: TFloatField;
    sqlFacilitySinhroMS: TFDQuery;
    sqlNeuporabna: TFDQuery;
    sqlNeuporabnaOBRAT_ID: TFloatField;
    sqlNeuporabnaPROSTOR_ID: TFloatField;
    sqlNeuporabnaOPOMBA: TStringField;
    sqlFacilitySinhroID_D: TFloatField;
    sqlNeuporabnaDATUM_OD: TDateTimeField;
    sqlNeuporabnaDATUM_DO: TDateTimeField;
    sqlFacilityDOLOCILO_ID: TFloatField;
    sqlFacilityOPOMBA_G: TStringField;
    SqlF_rezMS: TFDQuery;
    procedure dmCheckPTTCreate(Sender: TObject);
  private
    { Private declarations }
    TmpSQL : TdmSQL;
  public
    { Public declarations }
    {PTT : Variant;}
    MS : TMailSlot;
    function TelefonVSobi(Soba,Obrat : LongInt) : LongInt;
    procedure OznaciStatusImpulza(Impulz_ai, P_id : LongInt);
    procedure RefreshCNS(Obrat : LongInt);
    procedure SprostiTelefon(Soba,Obrat,Prijava : LongInt);
    procedure ZakleniTelefon(Soba,Obrat,Prijava : LongInt; CheckOut:boolean);
    procedure SprostiTelefonskoStevilko(Telefon : LongInt; ImeGosta : string);
    procedure ZakleniTelefonskoStevilko(Telefon : LongInt; ImeGosta : string);
    procedure PostaviBujenje(Soba,Obrat : LongInt; Datum : TDateTime);
    procedure SprostiBujenje(Soba,Obrat : LongInt; Datum : TDateTime);
    procedure SpremeniBujenje(Soba1,Soba2,Obrat, Prijava : LongInt);
    procedure PostaviStatusSobe(Soba,Obrat, Status : LongInt);
    procedure PodajJS_Titulo(Drzava : string; var JS,Titula : string);
    function SobaPyTV_OK(Soba,Obrat : integer) : boolean;
    function StavekGostPayTV(Obr,Prij : LongInt) : string;
    function Obdelaj_Frezervacija(Op_id, ID,ID_D, Soba1,Soba2 : Integer; var pmojaopomba : BookingTraceTp) : ReservationTp;
    procedure ZapisiFacility(Op_id, ID,ID_D, Soba1,Soba2 : Integer);
    procedure SinhronizacijaFacility(Obrat : Integer);
    function Obdelaj_FRoomStatus(Op_id, Obrat,Soba : Integer; D1,D2 : TDateTime; Opomba : string) : RoomStatusTp;
    procedure ZapisiStatusSobeFacility(Op_id, Obrat,Soba : Integer; D1,D2 : TDateTime; Opomba : string);
  end;

type
  TSporocilo = record
    Koda : Integer;         { 1 - check in, 2 - check out }
    Ekstenzija : Integer;
    Param1 : Integer;       { COS za Check in/out }
    Param2 : Integer;       { CountryID za Check in/out }
    Param3 : Double;       { Datum ura }
  end;

var
  dmCheckPTT: TdmCheckPTT;

implementation

uses
  ComObj, Global_params, DataAITelPrij, AppGlob, StrFunc, UnitKonvertSQL, 
  UnitPrevod, UnitListeREC, DataKronologija, Globals;

{$R *.DFM}

procedure TdmCheckPTT.dmCheckPTTCreate(Sender: TObject);
begin
  InicializirajGlobalneParametre;
  if CheckPTT_prm=1 then begin
    {PTT := CreateOleObject('PTT.PTTAuto');}
    MS := TMailSlot.Create({'ZDRAVSTVO1'}ImePTTracunalnik_prm,'PTT',SizeOf(TSporocilo));
  end;

  TmpSQL := TdmSQL.Create(nil);
end;

function TdmCheckPTT.TelefonVSobi(Soba,Obrat : LongInt) : LongInt;
begin
  Result := 0;

  try
    TmpSQL.Query('select TEL from PROSTOR'+
                 ' where PROSTOR_ID='+IntToStr(Soba)+
                   ' and OBRAT_ID='+IntToStr(Obrat), 'DBRECEPC');

    if (not TmpSQL.Prazno) AND
       (TmpSQL.SQL.FieldByName('TEL').AsInteger<>0) then
      Result := TmpSQL.SQL.FieldByName('TEL').AsInteger;

  except
  end;
end;

procedure TdmCheckPTT.OznaciStatusImpulza(Impulz_ai, P_id : LongInt);
begin
  try
    TmpSQL.Exec('update IMPULZI set PRIJAVA_ID='+IntToStr(P_id)+
                                 ', STATUS=1'+
               ' where IMPULZI_AI='+IntToStr(Impulz_ai), 'dbRecepc');
  except
  end;
end;

procedure TdmCheckPTT.PodajJS_Titulo(Drzava : string; var JS,Titula : string);
begin
  if Drzava = 'IT' then begin
    Titula := 'Sig/Sigra';
    JS  := 'ITA';
  end
  else if Drzava = 'SI' then begin
    Titula := 'G./Ga.';
    JS  := 'SLO';
  end
  else if (Drzava = 'YU') OR (Drzava = 'SCG') OR (Drzava = 'RS') OR  (Drzava = 'ME') OR (Drzava = 'BA') OR
          (Drzava = 'HR' ) then begin
    Titula := 'G-din/G-ða';
    JS  := 'SRB';
  end
  else if Drzava = 'DE' then begin
    Titula := 'Herrn/Frau';
    JS  := 'GER';
  end
  else if Drzava = 'FR' then begin
    Titula := 'Mr/Mrs';
    JS  := 'FRA';
  end
  else if Drzava = 'JP' then begin
    Titula := 'Mr/Mrs';
    JS  := 'JAP';
  end
  else if Drzava = 'ES' then begin
    Titula := 'Mr/Mrs';
    JS  := 'SPA';
  end
  else if Drzava = 'RU' then begin
    Titula := 'Mr/Mrs';
    JS  := 'RUS';
  end
  else begin
    Titula := 'Mr/Mrs';
    JS  := 'ENG';
  end;
end;

function TdmCheckPTT.SobaPyTV_OK(Soba,Obrat : integer) : boolean;
begin
  Result := true;

  if CheckPyTVsoba_prm then
    try
      dmSQL.Query('select PROSTOR_ID from PROSTOR '+
                  ' where PAY_TV=1 '+
                    ' and PROSTOR_ID='+IntToStr(Soba)+
                    ' and OBRAT_ID='+IntToStr(Obrat), 'dbRecepc');
      if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('PROSTOR_ID').AsInteger=Soba) then
        Result := true
      else
        Result := false;
    except
    end;
end;

procedure TdmCheckPTT.RefreshCNS(Obrat : LongInt);
var
  Tekst : string;
begin
  if Prevedi_prm then
    Tekst := 'Slanje podatako o stanju zauzetosti soba u CNS sistem! POTVRDI!'
  else
    Tekst := 'Ponovna postavitev stanja zasedenih sob v CNS sistem. POTRDI!';

  if MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrYes then begin

    TmpSQL.exec('UPDATE ROS_CNSHR SET PRIJAVA=0, REZIM=0, POSLANO=1 where OBRAT_ID='+IntToStr(Obrat),'DBRECEPC');


    dmSQL.Query('select PROSTOR_ID from PROSTOR '+
                ' where STATUS_PROSTOR=1 '+
                  ' and OBRAT_ID='+IntToStr(Obrat), 'dbRecepc');

    while not dmSQL.SQL.EOF do begin

      TmpSQL.exec('UPDATE ROS_CNSHR SET PRIJAVA=1, REZIM=1, POSLANO=1 '+
                  ' WHERE SOBA_ID LIKE '+#39+IntToStr(dmSQL.SQL.FieldByName('PROSTOR_ID').AsInteger)+'%'+#39+
                    ' and OBRAT_ID='+IntToStr(Obrat),'DBRECEPC');

      dmSQL.SQL.Next
    end;


    if (Time>rezUraOdCNS_prm) and (Time<rezUraDoCNS_prm) then begin

      dmSQL.Query(KonvertSQL.Prevedi_SQL(
                  'select REZERV_PROSTORI.PROSTOR_ID '+
                   ' from REZERV_DOLOCILA,REZERV_PROSTORI '+
                  ' where REZERV_DOLOCILA.REZERVACIJA_ID=REZERV_PROSTORI.REZERVACIJA_ID '+
                    ' and REZERV_DOLOCILA.DOLOCILO_ID=REZERV_PROSTORI.DOLOCILO_ID '+
                    ' and REZERV_PROSTORI.KORISTI_OSEB=0 '+
                    ' and nvl(REZERV_DOLOCILA.STATUS,'''+' '+''')<>'''+'S''' +
                    ' and REZERV_DOLOCILA.DATUM_ZAC='+FormatSQLDate(Date)+
                    ' and REZERV_DOLOCILA.OBRAT_ID='+IntToStr(Obrat)), 'dbRecepc');


      while not dmSQL.SQL.EOF do begin

        TmpSQL.exec('UPDATE ROS_CNSHR SET REZIM=1, POSLANO=1 '+
                    ' WHERE SOBA_ID LIKE '+#39+IntToStr(dmSQL.SQL.FieldByName('PROSTOR_ID').AsInteger)+'%'+#39+
                      ' and OBRAT_ID='+IntToStr(Obrat),'DBRECEPC');

        dmSQL.SQL.Next
      end;

    end;


    if Prevedi_prm then
      Tekst := 'Radnja je završena'
    else
      Tekst := 'Postopek je zakljuèen';

    MessageDlg(PrevedenTekst(Tekst),mtInformation,[mbOk],0);
  end;
end;

function TdmCheckPTT.StavekGostPayTV(Obr,Prij : LongInt) : string;
begin
  if MsSQL then
    Result :=  'select PRIJAVA.GOST_ID, GOST.NAZIV, '+
                      'case when GOST.PRIIMEK = '''' then GOST.NAZIV else GOST.PRIIMEK end as PRIIMEK, GOST.IME, '+
                      'DRZAVA.OZNAKA, GOST.TITULA, '+
                      'case when cast(round(cast(GETDATE() as float),0,1) as int) - cast(GOST.DAT_ROJSTVA as int) - ('+IntToStr(PYTV_OtrokStar_prm)+' * 365) < 0 '+
                          ' then ''B'''+
                          ' else case when isnull(STATUS_GOSTA.STATUS,''X'') = ''X'' then ''A'' else STATUS_GOSTA.STATUS end '+
                          ' end as STATUS, '+
                      'isnull(PRIJAVA.STOP_PAY_TV,0) as STOP_PAY_TV, isnull(PRIJAVA.STOP_VIEW_BILL,0) as STOP_VIEW_BILL '+
                ' from PRIJAVA,GOST,DRZAVA,STATUS_GOSTA '+
               ' where PRIJAVA.GOST_ID=GOST.GOST_ID '+
                 ' and GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID '+
                 ' and GOST.STALNOST = STATUS_GOSTA.STATUS_GOSTA_ID '+
                 ' and PRIJAVA.OBRAT_ID='+IntToStr(Obr)+
                 ' and PRIJAVA.PRIJAVA_ID='+IntToStr(Prij)
  else
    Result :=  'select PRIJAVA.GOST_ID, GOST.NAZIV, '+
                      'Decode(GOST.PRIIMEK, '''', GOST.NAZIV, GOST.PRIIMEK) PRIIMEK, GOST.IME, '+
                       {'Decode(JEZIKOVNA_SKUPINA.NAZIV,''ITALIJANŠÈINA'',''ITA'','+
                                                      '''ANGLEŠÈINA'',''ENG'',
                                                      '''FRANCOŠÈINA','FRA',
                                                      '''NEMŠÈINA','GER',
                                                      '''ŠPANŠÈINA','SPA', 'SLO') JEZIK,}
                      'DRZAVA.OZNAKA, GOST.TITULA, '+
                      {'Decode(Sign(Trunc(SysDate) - GOST.DAT_ROJSTVA - ('+IntToStr(PYTV_OtrokStar_prm)+' * 365)),-1,''B'',''A'') STATUS '+}
                      'Decode(Sign(Trunc(SysDate) - GOST.DAT_ROJSTVA - ('+IntToStr(PYTV_OtrokStar_prm)+' * 365)),-1,''B'','+
                             'Decode(NVL(STATUS_GOSTA.STATUS,''X''),''X'',''A'',STATUS_GOSTA.STATUS)) as STATUS, '+
                      'nvl(PRIJAVA.STOP_PAY_TV,0) as STOP_PAY_TV, nvl(PRIJAVA.STOP_VIEW_BILL,0) as STOP_VIEW_BILL '+
                ' from PRIJAVA,GOST,DRZAVA,STATUS_GOSTA '+
               ' where PRIJAVA.GOST_ID=GOST.GOST_ID '+
                 ' and GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID '+
                 ' and GOST.STALNOST = STATUS_GOSTA.STATUS_GOSTA_ID '+
                 ' and PRIJAVA.OBRAT_ID='+IntToStr(Obr)+
                 ' and PRIJAVA.PRIJAVA_ID='+IntToStr(Prij);
end;

procedure TdmCheckPTT.SprostiTelefon(Soba,Obrat,Prijava : LongInt);
var
  Sporocilo : TSporocilo;
  TelAI,Soba1, StopPyTV : Integer;
  Naz,Priim,Ime,Titula,Jezik,Status,rezultat : String;
  GostId : double;
begin
  if CheckPTT_prm=1 then begin
    try
      {PTT.CheckIn(TelefonVSobi(Soba),0,0,ImeGosta);}
      Sporocilo.Koda := 1;
      Sporocilo.Ekstenzija := TelefonVSobi(Soba,Obrat);
      Sporocilo.Param1 := 0;
      Sporocilo.Param2 := 0;
      if MS.Zapisi(Sporocilo) <= 0 then
        MessageDlg(PrevedenTekst('Napaka pri postavitvi internega telefona!'),mtError,[mbOk],0);
    except
      MessageDlg(PrevedenTekst('Napaka pri postavitvi internega telefona!'),mtError,[mbOk],0);
    end;
  end;

  if (CheckCNS_prm=1) OR (CheckPYTV_prm=1) OR (CheckPTT_prm=2) then begin

    Naz := '';
    Priim := '';
    Ime := '';
    Titula := '';
    Jezik := '';
    Status := '';
    StopPyTV := 0;

    try
      TmpSQL.Query( dmCheckPTT.StavekGostPayTV(Obrat,Prijava), 'dbRecepc');

      if not TmpSQL.Prazno then begin
        GostId := TmpSQL.SQL.FieldByName('GOST_ID').Value;
        Naz := TmpSQL.SQL.FieldByName('NAZIV').AsString;
        Priim := TmpSQL.SQL.FieldByName('PRIIMEK').AsString;
        Ime := TmpSQL.SQL.FieldByName('IME').AsString;
        Status := TmpSQL.SQL.FieldByName('STATUS').AsString;
        StopPyTV := TmpSQL.SQL.FieldByName('STOP_PAY_TV').AsInteger;

        PodajJS_Titulo(TmpSQL.SQL.FieldByName('OZNAKA').AsString, Jezik, Titula);
        if TitulaPYTV_IzGosta_prm then
          Titula := TmpSQL.SQL.FieldByName('TITULA').AsString;

      end;

    except
    end;

    if CheckPTT_prm=2 then begin
      sqlTelSobe.Close;
      sqlTelSobe.ParamByName('Soba').AsInteger := Soba;
      sqlTelSobe.ParamByName('Obrat').AsInteger := Obrat;
      sqlTelSobe.Open;

      while not sqlTelSobe.Eof do begin
        TelAI := dmAITelPrij.NovaSifra('TELPRIJ_AI');
        TmpSQL.Exec('insert into TELPRIJ '+
                         '(TELPRIJ_AI, TEL, OBRAT_ID, PRIJAVA_ID, OPERACIJA, IMEGOSTA, PRIIMEK, IME, JEZIK, TITULA) '+
                         'values ('+IntToStr(TelAI)+','+
                                    IntToStr(sqlTelSobeTEL.AsInteger)+','+
                                    IntToStr(Obrat)+','+
                                    IntToStr(Prijava)+','+
                                    IntToStr(1)+','+
                                    apo2(Naz)+','+apo2(Priim)+','+apo2(Ime)+','+#39+Jezik+#39+','+#39+Titula+#39+')', 'dbRecepc');
        sqlTelSobe.Next;
      end;
      sqlTelSobe.Close;
    end;

    {if not BlokadaPYTV_otrok_prm then
      Status := 'A';}

    if StopPyTV <> 0 then begin
      case StopPyTV of
        1 : Status := 'A';
        2 : Status := BlokadaOtrokStr_prm;
        3 : Status := BlokadaPornoStr_prm;
      end;
    end
    else if Status = 'B' then begin
      case BlokadaPYTV_otrok_prm of
        0 : Status := 'A';
        1 : Status := BlokadaOtrokStr_prm;
        2 : Status := BlokadaPornoStr_prm;
      end;
    end;

    if ((not CheckPyTVsoba_prm) OR dmCheckPTT.SobaPyTV_OK(Soba,Obrat)) AND
       ((not PyTV_SamoPrviGost_prm) OR PrviGostVSobi(Obrat,Soba)) then begin

      if PyTV_LG_prm then begin

        try
//          rezultat := GetService1Soap.NotifyTV(Obrat);
          rezultat := uServiceProvider.ClientSvc.Service.NotifyTV(Obrat);
          if rezultat <> '' then
            dmKronologija.VpisiKronologijo(Obrat,TekocaOseba,now, 'LG_TV - napaka servis: '+rezultat);
        except
          on E:exception do begin
            dmKronologija.VpisiKronologijo(Obrat,TekocaOseba,now, 'LG_TV - Napaka: '+E.message);
          end;
        end;

      end
      else begin

        TelAI := dmAITelPrij.NovaSifra('TELPRIJ_AI');
        TmpSQL.Exec('insert into TELPRIJ '+
                         '(TELPRIJ_AI, TEL,PROSTOR_ID, OBRAT_ID, PRIJAVA_ID, GOST_ID, OPERACIJA, DATUM_URA, IMEGOSTA, PRIIMEK, IME, JEZIK, TITULA, STATUS) '+
                         'values ('+IntToStr(TelAI)+','+
                                    IntToStr(Soba)+','+
                                    IntToStr(Soba)+','+
                                    IntToStr(Obrat)+','+
                                    IntToStr(Prijava)+','+
                                    FloatToStr(GostId)+','+
                                    IntToStr(11)+','+
                                    FormatSQLDateTime(Now)+','+
                                    apo2(Naz)+','+apo2(Priim)+','+apo2(Ime)+','+#39+Jezik+#39+','+#39+Titula+#39+','+
                                    #39+Status+#39+')', 'dbRecepc');

        if (Recepcija_prm='HIT') AND Prevedi_prm AND
           ( (Soba=1701) OR
             (Soba=1702) OR
             (Soba=1703) OR
             (Soba=1707) OR
             (Soba=2508) OR
             (Soba=2509)) then begin

          case Soba of
            1701 : Soba1 := 2701;
            1702 : Soba1 := 2702;
            1703 : Soba1 := 2703;
            1707 : Soba1 := 2707;
            2508 : Soba1 := 508;
            2509 : Soba1 := 509;
          end;

          TelAI := dmAITelPrij.NovaSifra('TELPRIJ_AI');
          TmpSQL.Exec('insert into TELPRIJ '+
                           '(TELPRIJ_AI, TEL,PROSTOR_ID, OBRAT_ID, PRIJAVA_ID, GOST_ID, OPERACIJA, DATUM_URA, IMEGOSTA, PRIIMEK, IME, JEZIK, TITULA, STATUS) '+
                           'values ('+IntToStr(TelAI)+','+
                                      IntToStr(Soba1)+','+
                                      IntToStr(Soba1)+','+
                                      IntToStr(Obrat)+','+
                                      IntToStr(Prijava)+','+
                                      FloatToStr(GostId)+','+
                                      IntToStr(11)+','+
                                      FormatSQLDateTime(Now)+','+
                                      apo2(Naz)+','+apo2(Priim)+','+apo2(Ime)+','+#39+Jezik+#39+','+#39+Titula+#39+','+
                                      #39+Status+#39+')', 'dbRecepc');
        end;

      end;
    end;

    if CheckCNS_prm=1 then
      TmpSQL.exec('UPDATE ROS_CNSHR SET PRIJAVA=1, REZIM=1, POSLANO=1 WHERE SOBA_ID LIKE '+#39+IntToStr(Soba)+'%'+#39+
                                                                      ' and OBRAT_ID='+IntToStr(Obrat),'DBRECEPC');
//      TmpSQL.exec('UPDATE ROS_CNSHR SET PRIJAVA='+IntToStr(1)+' WHERE SOBA_ID LIKE '+#39+IntToStr(Soba)+'%'+#39,'DBRECEPC');

  end;
end;

procedure TdmCheckPTT.ZakleniTelefon(Soba,Obrat,Prijava : LongInt; CheckOut:boolean);
var
  Sporocilo : TSporocilo;
  TelAI,Soba1 : Integer;
  GostId : double;
  rezultat : string;
begin
  if CheckOut AND (CheckPTT_prm=1) then begin
    try
      {PTT.CheckOut(TelefonVSobi(Soba),0,0,ImeGosta);}
      Sporocilo.Koda := 2;
      Sporocilo.Ekstenzija := TelefonVSobi(Soba,Obrat);
      Sporocilo.Param1 := 0;
      Sporocilo.Param2 := 0;
      if MS.Zapisi(Sporocilo) <= 0 then
        MessageDlg(PrevedenTekst('Napaka pri postavitvi internega telefona!'),mtError,[mbOk],0);
    except
      MessageDlg(PrevedenTekst('Napaka pri postavitvi internega telefona!'),mtError,[mbOk],0);
    end;
  end
  else if CheckOut AND (CheckPTT_prm=2) then begin
    sqlTelSobe.Close;
    sqlTelSobe.ParamByName('Soba').AsInteger := Soba;
    sqlTelSobe.ParamByName('Obrat').AsInteger := Obrat;
    sqlTelSobe.Open;

    while not sqlTelSobe.Eof do begin
      TelAI := dmAITelPrij.NovaSifra('TELPRIJ_AI');
      TmpSQL.Exec('insert into TELPRIJ '+
                       '(TELPRIJ_AI, TEL, OBRAT_ID, OPERACIJA) '+
                       'values ('+IntToStr(TelAI)+','+
                                  IntToStr(sqlTelSobeTEL.AsInteger)+','+
                                  IntToStr(Obrat)+','+
                                  IntToStr(2)+')', 'dbRecepc');
      sqlTelSobe.Next;
    end;
    sqlTelSobe.Close;
  end;

  if (CheckCNS_prm=1) OR (CheckPYTV_prm=1) then begin
    if (not CheckPyTVsoba_prm) OR dmCheckPTT.SobaPyTV_OK(Soba,Obrat) then begin

      if PyTV_LG_prm then begin

        try
          rezultat := uServiceProvider.ClientSvc.Service.NotifyTV(Obrat);
          if rezultat <> '' then
            dmKronologija.VpisiKronologijo(Obrat,TekocaOseba,now, 'LG_TV - napaka: '+rezultat);
        except
            dmKronologija.VpisiKronologijo(Obrat,TekocaOseba,now, 'LG_TV - Napaka');
        end;

      end
      else begin

        GostId := 0;
        TmpSQL.Query('select GOST_ID from PRIJAVA where PRIJAVA_ID='+IntToStr(Prijava), 'dbRecepc');
        if (not TmpSQL.SQL.EOF) AND  (TmpSQL.SQL.FieldByName('GOST_ID').Value>0) then
          GostId := TmpSQL.SQL.FieldByName('GOST_ID').Value;

        TelAI := dmAITelPrij.NovaSifra('TELPRIJ_AI');
        TmpSQL.Exec('insert into TELPRIJ '+
                         '(TELPRIJ_AI, TEL,PROSTOR_ID,OBRAT_ID, PRIJAVA_ID, GOST_ID, OPERACIJA, DATUM_URA) '+
                         'values ('+IntToStr(TelAI)+','+
                                    IntToStr(Soba)+','+
                                    IntToStr(Soba)+','+
                                    IntToStr(Obrat)+','+
                                    IntToStr(Prijava)+','+
                                    FloatToStr(GostId)+','+
                                    IntToStr(12)+','+
                                    FormatSQLDateTime(Now)+')', 'dbRecepc');

        if (Recepcija_prm='HIT') AND Prevedi_prm AND
           ( (Soba=1701) OR
             (Soba=1702) OR
             (Soba=1703) OR
             (Soba=1707) OR
             (Soba=2508) OR
             (Soba=2509)) then begin

          case Soba of
            1701 : Soba1 := 2701;
            1702 : Soba1 := 2702;
            1703 : Soba1 := 2703;
            1707 : Soba1 := 2707;
            2508 : Soba1 := 508;
            2509 : Soba1 := 509;
          end;

          TelAI := dmAITelPrij.NovaSifra('TELPRIJ_AI');
          TmpSQL.Exec('insert into TELPRIJ '+
                           '(TELPRIJ_AI, TEL,PROSTOR_ID,OBRAT_ID, PRIJAVA_ID, OPERACIJA, DATUM_URA) '+
                           'values ('+IntToStr(TelAI)+','+
                                      IntToStr(Soba1)+','+
                                      IntToStr(Soba1)+','+
                                      IntToStr(Obrat)+','+
                                      IntToStr(Prijava)+','+
                                      FloatToStr(GostId)+','+
                                      IntToStr(12)+','+
                                      FormatSQLDateTime(Now)+')', 'dbRecepc');
        end;
      end;
    end;

    if CheckOut then begin
      if NeBrisiPYTV_msg_prm then
        TmpSQL.Exec('update TELPRIJ set PRIJAVLJEN='+#39+'Z'+#39+
                    ' where (PRIJAVLJEN = '+#39+'A'+#39+' or PRIJAVLJEN = '+#39+'X'+#39+')'+
                      ' and OBRAT_ID='+IntToStr(Obrat)+
                      ' and PROSTOR_ID='+IntToStr(Soba), 'dbRecepc')
      else
        TmpSQL.Exec('delete from TELPRIJ '+
                    ' where (PRIJAVLJEN = '+#39+'A'+#39+' or PRIJAVLJEN = '+#39+'X'+#39+' or PRIJAVLJEN = '+#39+'Z'+#39+')'+
                      ' and OBRAT_ID='+IntToStr(Obrat)+
                      ' and PROSTOR_ID='+IntToStr(Soba), 'dbRecepc');
    end;

    if CheckOut AND (CheckCNS_prm=1) then begin
      if (Time>rezUraOdCNS_prm) and (Time<rezUraDoCNS_prm) then begin

        TmpSQL.Query(KonvertSQL.Prevedi_SQL(
                    'select REZERV_PROSTORI.PROSTOR_ID '+
                     ' from REZERV_DOLOCILA,REZERV_PROSTORI '+
                    ' where REZERV_DOLOCILA.REZERVACIJA_ID=REZERV_PROSTORI.REZERVACIJA_ID '+
                      ' and REZERV_DOLOCILA.DOLOCILO_ID=REZERV_PROSTORI.DOLOCILO_ID '+
                      ' and REZERV_PROSTORI.KORISTI_OSEB=0 '+
                      ' and nvl(REZERV_DOLOCILA.STATUS,'''+' '+''')<>'''+'S''' +
                      ' and REZERV_DOLOCILA.DATUM_ZAC='+FormatSQLDate(Date)+
                      ' and REZERV_DOLOCILA.OBRAT_ID='+IntToStr(Obrat)+
                      ' and REZERV_PROSTORI.PROSTOR_ID='+IntToStr(Soba)), 'dbRecepc');

        if (not TmpSQL.SQL.EOF) AND  (TmpSQL.SQL.FieldByName('PROSTOR_ID').AsInteger=Soba) then
          TmpSQL.exec('UPDATE ROS_CNSHR SET PRIJAVA=0, REZIM=1, POSLANO=1 WHERE SOBA_ID LIKE '+#39+IntToStr(Soba)+'%'+#39+
                                                                          ' and OBRAT_ID='+IntToStr(Obrat),'DBRECEPC')
        else
          TmpSQL.exec('UPDATE ROS_CNSHR SET PRIJAVA=0, REZIM=0, POSLANO=1 WHERE SOBA_ID LIKE '+#39+IntToStr(Soba)+'%'+#39+
                                                                          ' and OBRAT_ID='+IntToStr(Obrat),'DBRECEPC');

      end
      else
        TmpSQL.exec('UPDATE ROS_CNSHR SET PRIJAVA=0, REZIM=0, POSLANO=1 WHERE SOBA_ID LIKE '+#39+IntToStr(Soba)+'%'+#39+
                                                                        ' and OBRAT_ID='+IntToStr(Obrat),'DBRECEPC');
    end;
  end;
end;

procedure TdmCheckPTT.SprostiTelefonskoStevilko(Telefon : LongInt; ImeGosta : string);
var
  Sporocilo : TSporocilo;
  TelAI : Integer;
begin
  if CheckPTT_prm=1 then begin
    try
      {PTT.CheckIn(TelefonVSobi(Soba),0,0,ImeGosta);}
      Sporocilo.Koda := 1;
      Sporocilo.Ekstenzija := Telefon;
      Sporocilo.Param1 := 0;
      Sporocilo.Param2 := 0;
      if MS.Zapisi(Sporocilo) <= 0 then
        MessageDlg(PrevedenTekst('Napaka pri postavitvi internega telefona!'),mtError,[mbOk],0);
    except
      MessageDlg(PrevedenTekst('Napaka pri postavitvi internega telefona!'),mtError,[mbOk],0);
    end;
  end
  else if CheckPTT_prm=2 then begin
    TelAI := dmAITelPrij.NovaSifra('TELPRIJ_AI');
    TmpSQL.Exec('insert into TELPRIJ '+
                     '(TELPRIJ_AI, TEL, OPERACIJA, IMEGOSTA, PRIIMEK, IME) '+
                     'values ('+IntToStr(TelAI)+','+
                                IntToStr(Telefon)+','+
                                IntToStr(1)+','+
                                apo2(ImeGosta)+','+apo2(ImeGosta)+','+apo2(ImeGosta)+')', 'dbRecepc');
  end;
end;

procedure TdmCheckPTT.ZakleniTelefonskoStevilko(Telefon : LongInt; ImeGosta : string);
var
  Sporocilo : TSporocilo;
  TelAI : Integer;
begin
  if CheckPTT_prm=1 then begin
    try
      {PTT.CheckOut(TelefonVSobi(Soba),0,0,ImeGosta);}
      Sporocilo.Koda := 2;
      Sporocilo.Ekstenzija := Telefon;
      Sporocilo.Param1 := 0;
      Sporocilo.Param2 := 0;
      if MS.Zapisi(Sporocilo) <= 0 then
        MessageDlg(PrevedenTekst('Napaka pri postavitvi internega telefona!'),mtError,[mbOk],0);
    except
      MessageDlg(PrevedenTekst('Napaka pri postavitvi internega telefona!'),mtError,[mbOk],0);
    end;
  end
  else if CheckPTT_prm=2 then begin
    TelAI := dmAITelPrij.NovaSifra('TELPRIJ_AI');
    TmpSQL.Exec('insert into TELPRIJ '+
                     '(TELPRIJ_AI, TEL, OPERACIJA) '+
                     'values ('+IntToStr(TelAI)+','+
                                IntToStr(Telefon)+','+
                                IntToStr(2)+')', 'dbRecepc');
  end;
end;

procedure TdmCheckPTT.PostaviBujenje(Soba,Obrat : LongInt; Datum : TDateTime);
var
  Sporocilo : TSporocilo;
  TelAI,Telef : Integer;
begin
  if CheckPTT_prm=1 then begin
    try
      {PTT.CheckIn(TelefonVSobi(Soba),0,0,ImeGosta);}
      Sporocilo.Koda := 3;
      Sporocilo.Ekstenzija := TelefonVSobi(Soba,Obrat);
      Sporocilo.Param1 := 0;
      Sporocilo.Param2 := 0;
      Sporocilo.Param3 := Datum;
      if MS.Zapisi(Sporocilo) <= 0 then
        MessageDlg(PrevedenTekst('Napaka pri postavitvi bujenja preko telefonske centrale!'),mtError,[mbOk],0);
    except
      MessageDlg(PrevedenTekst('Napaka pri postavitvi bujenja preko telefonske centrale!'),mtError,[mbOk],0);
    end;
  end
  else if (CheckPTT_prm=2) OR ((CheckPYTV_prm=1) AND PYTVStatusSobe) then begin
    if CheckPTT_prm=2 then
      Telef := TelefonVSobi(Soba,Obrat)
    else
      Telef := Soba;

    if (not CheckPyTVsoba_prm) OR dmCheckPTT.SobaPyTV_OK(Soba,Obrat) then begin
      TelAI := dmAITelPrij.NovaSifra('TELPRIJ_AI');
      TmpSQL.Exec('insert into TELPRIJ '+
                       '(TELPRIJ_AI, TEL, PROSTOR_ID, OBRAT_ID, OPERACIJA, DATUM_URA) '+
                       'values ('+IntToStr(TelAI)+','+
                                  IntToStr(Telef)+','+
                                  IntToStr(Soba)+','+
                                  IntToStr(Obrat)+','+
                                  IntToStr(3)+','+
                                  FormatSQLDateTime(Datum)+')', 'dbRecepc');
    end;
  end;
end;

procedure TdmCheckPTT.SprostiBujenje(Soba,Obrat : LongInt; Datum : TDateTime);
var
  Sporocilo : TSporocilo;
  TelAI,Telef : Integer;
begin
  if CheckPTT_prm=1 then begin
    try
      {PTT.CheckOut(TelefonVSobi(Soba),0,0,ImeGosta);}
      Sporocilo.Koda := 4;
      Sporocilo.Ekstenzija := TelefonVSobi(Soba,Obrat);
      Sporocilo.Param1 := 0;
      Sporocilo.Param2 := 0;
      Sporocilo.Param3 := Datum;
      if MS.Zapisi(Sporocilo) <= 0 then
        MessageDlg(PrevedenTekst('Napaka pri postavitvi bujenja preko telefonske centrale!'),mtError,[mbOk],0);
    except
      MessageDlg(PrevedenTekst('Napaka pri postavitvi bujenja preko telefonske centrale!'),mtError,[mbOk],0);
    end;
  end
  else if (CheckPTT_prm=2) OR ((CheckPYTV_prm=1) AND PYTVStatusSobe) then begin
    if CheckPTT_prm=2 then
      Telef := TelefonVSobi(Soba,Obrat)
    else
      Telef := Soba;

    if (not CheckPyTVsoba_prm) OR dmCheckPTT.SobaPyTV_OK(Soba,Obrat) then begin
      TelAI := dmAITelPrij.NovaSifra('TELPRIJ_AI');
      TmpSQL.Exec('insert into TELPRIJ '+
                       '(TELPRIJ_AI, TEL, PROSTOR_ID, OBRAT_ID, OPERACIJA, DATUM_URA) '+
                       'values ('+IntToStr(TelAI)+','+
                                  IntToStr(Telef)+','+
                                  IntToStr(Soba)+','+
                                  IntToStr(Obrat)+','+
                                  IntToStr(4)+','+
                                  FormatSQLDateTime(Datum)+')', 'dbRecepc');
    end;
  end;
end;

procedure TdmCheckPTT.SpremeniBujenje(Soba1,Soba2,Obrat, Prijava : LongInt);
begin
  dmSQL.Query('select BUJENJE_AI, OBRAT_ID, PRIJAVA_ID, PROSTOR_ID, DATUM_URA, STATUS, PRENOS from BUJENJE '+
              ' where PROSTOR_ID = '+IntToStr(Soba1)+
                ' and PRIJAVA_ID = '+IntToStr(Prijava)+
                ' and DATUM_URA > '+FormatSQLDate(Date)+
                ' and coalesce(STATUS,'''+' '+''')<>'''+'S''' +
                ' and OBRAT_ID = '+IntToStr(Obrat), 'DBRECEPC');

  while not dmSQL.SQL.EOF do begin

    if dmSQL.SQL.FieldByName('PRENOS').AsString = 'D' then begin

      dmCheckPTT.SprostiBujenje(Soba1,Obrat,dmSQL.SQL.FieldByName('DATUM_URA').AsDateTime);

      dmCheckPTT.PostaviBujenje(Soba2,Obrat,dmSQL.SQL.FieldByName('DATUM_URA').AsDateTime);
    end;


    TmpSQL.exec('UPDATE BUJENJE SET PROSTOR_ID = '+IntToStr(Soba2)+
                ' WHERE BUJENJE_AI='+IntToStr(dmSQL.SQL.FieldByName('BUJENJE_AI').AsInteger),'DBRECEPC');

    dmSQL.SQL.Next
  end;
end;

procedure TdmCheckPTT.PostaviStatusSobe(Soba,Obrat, Status : LongInt);
var
  TelAI, Stat : integer;
begin
  if (CheckPYTV_prm=1) AND PYTVStatusSobe then begin

    case Status of
      3 :  Stat := 13;  {neuporabna}
      4 :  Stat := 14;  {urgentno èišcenje}
      else Stat := 12;  {prosta}
    end;

    if (not CheckPyTVsoba_prm) OR dmCheckPTT.SobaPyTV_OK(Soba,Obrat) then begin
      TelAI := dmAITelPrij.NovaSifra('TELPRIJ_AI');
      TmpSQL.Exec('insert into TELPRIJ '+
                       '(TELPRIJ_AI, TEL, PROSTOR_ID, OBRAT_ID, OPERACIJA, DATUM_URA) '+
                       'values ('+IntToStr(TelAI)+','+
                                  IntToStr(Soba)+','+
                                  IntToStr(Soba)+','+
                                  IntToStr(Obrat)+','+
                                  IntToStr(Stat)+','+
                                  FormatSQLDateTime(Now)+')', 'dbRecepc');
    end;
  end;
end;


var
 Operacija : string;

function TdmCheckPTT.Obdelaj_Frezervacija(Op_id, ID,ID_D, Soba1,Soba2 : Integer; var pmojaopomba : BookingTraceTp) : ReservationTp;
var
 mojeopombe:ArrayOfBookingTraceTp;

begin

  result:=ReservationTp.create;

  case Op_id of
    1 : Operacija := 'CHECKED IN';
    2 : Operacija := 'CHECKED OUT';

    3 : Operacija := 'DUE IN';
    4 : Operacija := 'CANCELLED';
  end;

  sqlFacility.Close;
  if Op_id in [1,2] then begin
    if MsSQL then
      sqlFacility.SQL.Text := SqlF_prijMS.SQL.Text
    else
      sqlFacility.SQL.Text := SqlF_prij.SQL.Text;
    sqlFacility.ParamByName('OtrokStar').AsInteger := Kuhinj_otrok_prm;
    sqlFacility.ParamByName('Prij').AsInteger := ID;
    sqlFacility.Open;
  end
  else begin
    if MsSQL then
      sqlFacility.SQL.Text := KonvertSQL.Prevedi_SQL(SqlF_rezMS.SQL.Text)
    else
      sqlFacility.SQL.Text := KonvertSQL.Prevedi_SQL(SqlF_rez.SQL.Text);
    sqlFacility.ParamByName('Soba').AsInteger := Soba2;
    sqlFacility.ParamByName('Rez').AsInteger := ID;
    sqlFacility.ParamByName('Dol').AsInteger := ID_D;
    sqlFacility.Open;
  end;

  if sqlFacility.Bof AND sqlFacility.Eof then begin
    sqlFacility.Close;
    sqlFacility.Open;
  end;


  Result.Object_ := IntToStr(sqlFacility.FieldByName('OBRAT_ID').AsInteger);
  Result.Room := IntToStr(Soba1);
  Result.Status := Operacija;
  if sqlFacilityREZERVACIJA_ID.AsInteger <> 0 then begin
    if Razsirjen_ReservationId_prm then
// Igor 18.05.2017 >>
//     Result.ReservationId := IntToStr(sqlFacilityOBRAT_ID.AsInteger)+'-'+IntToStr(sqlFacilityREZERVACIJA_ID.AsInteger)+'-'+IntToStr(Soba1)
      Result.ReservationId := IntToStr(sqlFacility.FieldByName('OBRAT_ID').AsInteger)+'-'+IntToStr(sqlFacility.FieldByName('REZERVACIJA_ID').AsInteger)+'-'+IntToStr(sqlFacility.FieldByName('DOLOCILO_ID').AsInteger)+'-'+IntToStr(Soba1)
// Igor 18.05.2017 <<
    else
      Result.ReservationId := IntToStr(sqlFacilityREZERVACIJA_ID.AsInteger)+'-'+IntToStr(Soba1);

      if FacilityPrenosOpomb_prm AND (sqlFacilityOPOMBA_G.AsString <> '') then begin
//        Setlength(mojeopombe, length(mojeopombe)+1); // pravilen pristop èe bi bilo v zanki
        Setlength(mojeopombe, 1);
        if pmojaopomba<>nil then
           pmojaopomba:=nil;
        if pmojaopomba=nil then
           pmojaopomba:=BookingTraceTp.Create;
        Result.Traces:=mojeopombe;     // postavimo referenco - lahko bi tudi na koncu
        pmojaopomba.DepartmentId:= IntToStr(1);
        pmojaopomba.Message_:= sqlFacilityOPOMBA_G.AsString;
        mojeopombe[0]:=pmojaopomba;
      end;

  end;

  Result.Arrival := FormatDateTime('yyyy-mm-dd hh:nn',sqlFacilityPRIHOD_REZ.AsDateTime);
  Result.Departure := FormatDateTime('yyyy-mm-dd hh:nn',sqlFacilityODHOD_REZ.AsDateTime);

  if sqlFacilityPRIJAVA_ID.AsInteger <> 0 then begin
    Result.BookingId := IntToStr(sqlFacilityPRIJAVA_ID.AsInteger);
    Result.CheckIn := FormatDateTime('yyyy-mm-dd hh:nn',sqlFacilityPRIHOD.AsDateTime);

    if Op_id = 2 then
      Result.CheckOut := FormatDateTime('yyyy-mm-dd hh:nn',sqlFacilityODHOD.AsDateTime);
  end;
  Result.Country := sqlFacilityDRZAVA.AsString;
  Result.Adults := IntToStr(sqlFacilityODRASLI.AsInteger);
  Result.Children := IntToStr(sqlFacilityOTROK.AsInteger);
  if sqlFacilitySTATUS.AsString <> '' then
    Result.Vip := sqlFacilitySTATUS.AsString;

  if FacilitySkrijNaziv_prm then begin
    Result.FirstName := 'FirstName';
    Result.LastName := 'LastName';
  end
  else begin
    Result.FirstName := sqlFacilityIME.AsString;
    Result.LastName := sqlFacilityPRIIMEK.AsString;
  end;

  if sqlFacilityGOST_ID.AsFloat <> 0 then begin
    Result.GuestId := FloatToStr(sqlFacilityGOST_ID.AsFloat);
    Result.BirthDate := FormatDateTime('yyyy-mm-dd hh:nn',sqlFacilityDAT_ROJEN.AsDateTime);
  end;
  if sqlFacilityPARTNER_ID.AsInteger <> 0 then begin
    Result.GroupId := IntToStr(sqlFacilityPARTNER_ID.AsInteger);
    if FacilitySkrijNaziv_prm then
      Result.GroupName := 'GroupName'
    else
      Result.GroupName := sqlFacilitySKUPINA.AsString;
  end;
end;

procedure TdmCheckPTT.ZapisiFacility(Op_id, ID,ID_D, Soba1,Soba2 : Integer);
var
 Fodgovor : ResponseType;
 Fnapaka : string;
 Arrayrezervacija : ArrayOfReservationTp;
 Rq : FacilitySiReservationRqTp;
 mojaopomba : BookingTraceTp;
 rv:ReservationTp;
 Opis : string;
 OK : boolean;
Begin
  try

    try
      Rq := FacilitySiReservationRqTp.Create;

      Setlength(Arrayrezervacija, 1);
      Arrayrezervacija[0]:=Obdelaj_Frezervacija(Op_id, ID,ID_D, Soba1,Soba2,mojaopomba);
      Rq.reservations := Arrayrezervacija;
      Rq.isInit:=false;

      {Fodgovor:=GetService1Soap.FacilitySiReservation(Rq);
      if Fodgovor.fault <> '' then
        ShowMessage(Fodgovor.fault);  //èe je '' je ok  .. èe ni prazen javbui napako in veš da ni knjiženo}

      if not (sqlFacility.Bof AND sqlFacility.Eof) then begin
        OK := false;
        repeat
          Fodgovor:=uServiceProvider.ClientSvc.Service.FacilitySiReservation(Rq);
          OK := Fodgovor.fault = '';
          if not OK then
            OK := MessageDlg(PrevedenTekst('Pri povezavi s Facility je prišlo do napake! ')+Fodgovor.fault+#13#13+
                             PrevedenTekst('Ali ponovim postopek?'),mtWarning,[mbYes,mbNo],0)=mrNo;
        until OK;
      end;

      Opis := 'FACILITY '+ Operacija +' -Soba:'+IntToStr(Soba1);
      if sqlFacilityREZERVACIJA_ID.AsInteger <> 0 then
        Opis := Opis + ' REZ:'+IntToStr(sqlFacilityREZERVACIJA_ID.AsInteger)+
                           '/'+IntToStr(sqlFacilityDOLOCILO_ID.AsInteger)+
                           ' '+FormatDateTime('dd.mm.yyyy',sqlFacilityPRIHOD_REZ.AsDateTime)+
                           '-'+FormatDateTime('dd.mm.yyyy',sqlFacilityODHOD_REZ.AsDateTime);

      if sqlFacilityPRIJAVA_ID.AsInteger <> 0 then
        Opis := Opis + ' P:'+IntToStr(sqlFacilityPRIJAVA_ID.AsInteger)+
                         ' '+FormatDateTime('dd.mm.yyyy',sqlFacilityPRIHOD.AsDateTime)+
                         '-'+FormatDateTime('dd.mm.yyyy',sqlFacilityODHOD.AsDateTime);

      Opis := Opis + ' -'+ sqlFacilityPRIIMEK.AsString + ' ' + sqlFacilityIME.AsString;

      if sqlFacility.Bof AND sqlFacility.Eof then
        Opis := Opis + ' napaka: '+IntToStr(ID)+'/'+IntToStr(ID_D)+' - '+IntToStr(Soba1)+'/'+IntToStr(Soba2);

      if (Fodgovor<>nil) AND (Fodgovor.fault <> '') then
        Opis := Opis + ' napaka: '+Fodgovor.fault;

      dmKronologija.VpisiKronologijo(sqlFacilityOBRAT_ID.AsInteger,TekocaOseba,now, Opis);

      if (not FacilitySkrijNaziv_prm) AND
         (not (sqlFacility.Bof AND sqlFacility.Eof)) AND
         (not (Fodgovor<>nil) AND (Fodgovor.fault <> '')) then begin
        if sqlFacilityGOST_ID.AsFloat <> 0 then
          dmKronologija.gdpr_gost(AppGlob.Uporabnik, sqlFacilityGOST_ID.AsFloat, 1, 'HIS', 'Pošiljanje podatkov v Facility')
        else
          dmKronologija.gdpr_rezervacija(AppGlob.Uporabnik, sqlFacilityREZERVACIJA_ID.AsInteger, 1, 'HIS', 'Pošiljanje podatkov v Facility');
      end;


    except
      on E:exception do begin
        Opis := 'FACILITY - napaka: '+IntToStr(Op_id)+' - '+IntToStr(ID)+'/'+IntToStr(ID_D)+' - '+IntToStr(Soba1)+'/'+IntToStr(Soba2);
        Opis := Opis + ' - '+ E.message;
        dmKronologija.VpisiKronologijo(sqlFacilityOBRAT_ID.AsInteger,TekocaOseba,now, Opis);
      end;
    end;


  finally

    if Fodgovor<>nil then
      Fodgovor.Free;

    if mojaopomba<>nil then
      mojaopomba.Free;

//    Rq.Free;
  end;

end;

procedure TdmCheckPTT.SinhronizacijaFacility(Obrat : Integer);
var
 Fodgovor : ResponseType;
 Arrayrezervacija : ArrayOfReservationTp;
 Rq : FacilitySiReservationRqTp;
 mojaopomba : BookingTraceTp;
 Iti : integer;
 Opis : string;
 OK : boolean;
begin
// Igor 25.05.2017 >>
//  if MessageDlg(PrevedenTekst('Ponovna postavitev stanja zasedenih sob v Facility sistem. POTRDI!'),mtConfirmation,[mbYes,mbNo],0)=mrYes then begin

    sqlFacilitySinhro.Close;
    if MsSQL then
      sqlFacilitySinhro.SQL.Text := sqlFacilitySinhroMS.SQL.Text;

    sqlFacilitySinhro.ParamByName('Obrat').AsInteger := Obrat;
    sqlFacilitySinhro.Open;

    if not sqlFacilitySinhro.EOF then begin

      try
        Rq := FacilitySiReservationRqTp.Create;
        Iti := 0;
//        sqlFacilitySinhro.RecordCount;
// SetLength(Arrayrezervacija, sqlFacilitySinhro.RecordCount;);
        while not sqlFacilitySinhro.EOF do begin
          SetLength(Arrayrezervacija, Iti+1);

          Arrayrezervacija[Iti]:= Obdelaj_Frezervacija(sqlFacilitySinhroOPERACIJA.AsInteger, sqlFacilitySinhroID.AsInteger, sqlFacilitySinhroID_D.AsInteger, sqlFacilitySinhroSOBA.AsInteger, sqlFacilitySinhroSOBA.AsInteger, mojaopomba);

          Inc(Iti);
          sqlFacilitySinhro.Next
        end;


        Rq.reservations := Copy(Arrayrezervacija,0,length(Arrayrezervacija));
        Rq.isInit:=true;

      {  Fodgovor:=GetService1Soap.FacilitySiReservation(Rq);
        if Fodgovor.fault <> '' then
          ShowMessage(Fodgovor.fault);  //èe je '' je ok  .. èe ni prazen javbui napako in veš da ni knjiženo  }

        OK := false;
        repeat
          Fodgovor:=uServiceProvider.ClientSvc.Service.FacilitySiReservation(Rq);
          OK := Fodgovor.fault = '';
          if not OK then
            OK := MessageDlg(PrevedenTekst('Pri povezavi s Facility je prišlo do napake! ')+Fodgovor.fault+#13#13+
                             PrevedenTekst('Ali ponovim postopek?'),mtWarning,[mbYes,mbNo],0)=mrNo;
        until OK;

        Opis := 'FACILITY SINHRONIZACIJA';
        if Fodgovor.fault <> '' then
          Opis := Opis + ' napaka: '+Fodgovor.fault;

        dmKronologija.VpisiKronologijo(sqlFacilityOBRAT_ID.AsInteger,TekocaOseba,now, Opis);

      finally

        Fodgovor.Free;

        if mojaopomba<>nil then
          mojaopomba.Free;

//        Rq.Free;
      end;

    end;

    sqlFacilitySinhro.Close;

    dmCheckPTT.ZapisiStatusSobeFacility(3, Obrat,0, Date,Date, '');

//    MessageDlg(PrevedenTekst('Postopek je zakljuèen'),mtInformation,[mbOk],0);
//  end;
// Igor 25.05.2017 <<
end;



function TdmCheckPTT.Obdelaj_FRoomStatus(Op_id, Obrat,Soba : Integer; D1,D2 : TDateTime; Opomba : string) : RoomStatusTp;
begin

  result:=RoomStatusTp.create;

  case Op_id of
    0 : Operacija := 'OOS';
    3 : Operacija := 'OOS';
    4 : Operacija := 'OOS';
  end;

  Result.Object_ := IntToStr(Obrat);
  Result.Room := IntToStr(Soba);
  Result.RoomStatusId := IntToStr(Obrat)+'-'+IntToStr(Soba);
  Result.Status := Operacija;

  Result.Begin_ := FormatDateTime('yyyy-mm-dd',D1);
  Result.End_ := FormatDateTime('yyyy-mm-dd',D2);

  if Op_id = 0 then
    Result.Completed := FormatDateTime('yyyy-mm-dd',Date);

  if Opomba <> '' then
    Result.Reason := Opomba;

end;


procedure TdmCheckPTT.ZapisiStatusSobeFacility(Op_id, Obrat,Soba : Integer; D1,D2 : TDateTime; Opomba : string);
var
 Fodgovor : ResponseType;
 Fnapaka : string;
 ArrayRoomStatus : ArrayOfRoomStatusTp;
// Rq : ArrayOfRoomStatusTp;
// rv:ReservationTp;
 Iti : integer;
 Opis, Stavek : string;
 OK : boolean;
Begin
  if Soba=0 then begin
    sqlNeuporabna.Close;

    if Op_id=0 then begin
      Stavek := 'select OBRAT_ID, PROSTOR_ID, '+
                       'DAT_NEUPORAB_OD DATUM_OD, DAT_NEUPORAB_DO DATUM_DO, OPOMBA '+
                'from PROSTOR '+
              ' where STATUS_N = 3 '+
                ' and STATUS_PROSTOR = 3 '+
                ' and DAT_NEUPORAB_DO <= :Datum'+
                ' and OBRAT_ID = :Obrat';
      if FacilityBlokirane_prm then
        Stavek := Stavek +
                ' union all '+
                'select OBRAT_ID, PROSTOR_ID, '+
                       'DATUM_ZAC DATUM_OD, DATUM_KON DATUM_DO, NAZIV_OSEBA OPOMBA '+
                ' from BLOKIRANE_SOBE '+
                ' where ( (OBLIKA=0 AND DATUM_ZAC+1 = :Datum) OR '+
                        ' (OBLIKA=1 AND DATUM_KON = :Datum) ) '+
                  ' and OBRAT_ID = :Obrat';

      sqlNeuporabna.SQL.Text := Stavek;
      sqlNeuporabna.ParamByName('Datum').AsDateTime := D1;
      sqlNeuporabna.ParamByName('Obrat').AsInteger := Obrat;
      sqlNeuporabna.Open;
    end
    else begin
      Stavek := 'select OBRAT_ID, PROSTOR_ID, '+
                       'DAT_NEUPORAB_OD DATUM_OD, DAT_NEUPORAB_DO DATUM_DO, OPOMBA '+
                 ' from PROSTOR '+
                ' where STATUS_N = 3 '+
                  ' and OBRAT_ID = :Obrat';
      if FacilityBlokirane_prm then
        Stavek := Stavek +
                ' union all '+
                'select OBRAT_ID, PROSTOR_ID, '+
                       'DATUM_ZAC DATUM_OD, DATUM_KON DATUM_DO, NAZIV_OSEBA OPOMBA '+
                ' from BLOKIRANE_SOBE '+
                ' where DATUM_KON > :Datum '+
                  ' and OBRAT_ID = :Obrat';

      sqlNeuporabna.SQL.Text := Stavek;
      sqlNeuporabna.ParamByName('Obrat').AsInteger := Obrat;
      if FacilityBlokirane_prm then
        sqlNeuporabna.ParamByName('Datum').AsDateTime := D1;
      sqlNeuporabna.Open;
    end;

    OK := not sqlNeuporabna.EOF;
  end
  else
    OK := true;


  if OK then
    try

      if Soba=0 then begin
        Iti := 0;
        while not sqlNeuporabna.EOF do begin
          Setlength(ArrayRoomStatus, Iti+1); // obvezna inicial. ki je v bistvu create
          ArrayRoomStatus[Iti]:=Obdelaj_FRoomStatus(Op_id, sqlNeuporabnaOBRAT_ID.AsInteger, sqlNeuporabnaPROSTOR_ID.AsInteger,
                                                    sqlNeuporabnaDATUM_OD.AsDateTime, sqlNeuporabnaDATUM_DO.AsDateTime, sqlNeuporabnaOPOMBA.AsString);
          Inc(Iti);
          sqlNeuporabna.Next
        end;

      end
      else begin
        Setlength(ArrayRoomStatus, 1); // obvezna inicial. ki je v bistvu create
        ArrayRoomStatus[0]:=Obdelaj_FRoomStatus(Op_id, Obrat,Soba, D1,D2, Opomba);
      end;

     { Fodgovor:=GetService1Soap.FacilitySiRoomStatus(ArrayRoomStatus);
      if Fodgovor.fault <> '' then
        ShowMessage(Fodgovor.fault);  //èe je '' je ok  .. èe ni prazen javbui napako in veš da ni knjiženo }

      OK := false;
      repeat
        Fodgovor:=uServiceProvider.ClientSvc.Service.FacilitySiRoomStatus(ArrayRoomStatus);
        OK := Fodgovor.fault = '';
        if not OK then
          OK := MessageDlg(PrevedenTekst('Pri povezavi s Facility je prišlo do napake! ')+Fodgovor.fault+#13#13+
                           PrevedenTekst('Ali ponovim postopek?'),mtWarning,[mbYes,mbNo],0)=mrNo;
      until OK;

      if Soba<>0 then begin
        Opis := 'FACILITY - STATUS SOBE '+IntToStr(Op_id) + ' ' + Operacija +' -Soba:'+IntToStr(Soba);
        Opis := Opis + ' '+FormatDateTime('dd.mm.yyyy',D1)+
                       '-'+FormatDateTime('dd.mm.yyyy',D2);

        if Fodgovor.fault <> '' then
          Opis := Opis + ' napaka: '+Fodgovor.fault;

        dmKronologija.VpisiKronologijo(Obrat,TekocaOseba,now, Opis);
      end;
    finally

      Fodgovor.Free;
  //    Rq.Free;
    end;

end;



end.
