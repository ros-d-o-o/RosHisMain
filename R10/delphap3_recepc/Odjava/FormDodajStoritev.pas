unit FormDodajStoritev;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, StdCtrls, Mask, DBCtrls, ComCtrls, Buttons, ExtCtrls, 
  wwdbdatetimepicker, Db, wwdblook, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit,
  cxMaskEdit;

type
  TfrmDodajStor = class(TForm)
    ScrollBox1: TScrollBox;
    Label3: TLabel;
    DBEditKOLICINA: TDBEdit;
    Label4: TLabel;
    DBEditCENA: TDBEdit;
    StatusBar1: TStatusBar;
    Label5: TLabel;
    DBEditZNESEK: TDBEdit;
    Label6: TLabel;
    DBEditNaivStor: TDBEdit;
    pnlGumbi: TPanel;
    BtnOK: TBitBtn;
    BtnCancel: TBitBtn;
    Label1: TLabel;
    Label2: TLabel;
    edProcent: TEdit;
    Label7: TLabel;
    lblCrta: TLabel;
    Panel1: TPanel;
    Label12: TLabel;
    DatStart: TwwDBDateTimePicker;
    UraStart: TwwDBDateTimePicker;
    Label8: TLabel;
    Label25: TLabel;
    StrM_naziv: TEdit;
    StrM: TDBEdit;
    Panel2: TPanel;
    Label9: TLabel;
    cbVrstaC: TwwDBLookupCombo;
    Label10: TLabel;
    cbValute: TDBLookupComboBox;
    sqlCeniki: TFDQuery;
    sqlCenikiNAZIV: TStringField;
    sqlCenikiCENIK_ID: TFloatField;
    Label11: TLabel;
    edStoritev: TEdit;
    POGODBA_ID: TEdit;
    Panel3: TPanel;
    Label13: TLabel;
    DBEdit1: TDBEdit;
    Label14: TLabel;
    btnRampe: TSpeedButton;
    Panel4: TPanel;
    Label15: TLabel;
    DBEdit2: TDBEdit;
    Label16: TLabel;
    edStBona: TcxMaskEdit;
    procedure FormActivate(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure DBEditKOLICINAExit(Sender: TObject);
    procedure DBEditCENAExit(Sender: TObject);
    procedure edProcentExit(Sender: TObject);
    procedure DatStartKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure StrMExit(Sender: TObject);
    procedure StrMKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure cbVrstaCChange(Sender: TObject);
    procedure cbVrstaCExit(Sender: TObject);
    procedure POGODBA_IDExit(Sender: TObject);
    procedure DBEdit1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edStoritevExit(Sender: TObject);
    procedure edStoritevKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cbValuteExit(Sender: TObject);
    procedure DBEdit1Exit(Sender: TObject);
    procedure btnRampeClick(Sender: TObject);
    procedure edStBonaEnter(Sender: TObject);
    procedure edStBonaExit(Sender: TObject);
  private
    { Private declarations }
    Cena_org, Kol_org : double;
    SifraPogodbe : Integer;
    RezId,PozicId,RezPart_id : LongInt;
    RezOseba : string;
    procedure PodajRezervacijo;
  public
    { Public declarations }
    StBona : integer;
    DodajanjeDS : integer;  { 0-nova; 1-delitev; 2-spreminjaje }
  end;

var
  frmDodajStor: TfrmDodajStor;

implementation

uses
  DataOdjava, DataTecaji, OdjavaGlob, Global_params, FormTermini_GF, 
  DataStor_Cenik, UnitListeREC, DataSQL, UnitKonvertSQL, UnitPrevod, AppGlob, 
  DataWIFI, DialogPalisada;

{$R *.DFM}

procedure TfrmDodajStor.FormActivate(Sender: TObject);
var
  Ozn : string;
begin
  with dmOdjava do begin
    {if tblRacuni_stor['CENA_SIT'] <> 0 then
      DBEditCENA.Enabled := false
    else
      DBEditCENA.Enabled := true;}
    RezId := 0;
    PozicId := 0;
// Igor 07.10.2013 >> ok
    RezPart_id := 0;
// Igor 07.10.2013 <<
    RezOseba := '';

    Panel2.Visible := false;
    Panel3.Visible := false;
    Panel4.Visible := false;
    btnRampe.Visible := false;

    Label25.Visible := (Recepcija_prm = 'KRKA_ZDR') OR PrikaziSM_stor_prm;
    StrM.Visible := (Recepcija_prm = 'KRKA_ZDR') OR PrikaziSM_stor_prm;
    StrM_naziv.Visible := (Recepcija_prm = 'KRKA_ZDR') OR PrikaziSM_stor_prm;

    DBEditKOLICINA.ReadOnly := false;

    if (Recepcija_prm = 'GOLF') AND (tblRacuni_storVRSTA_STORITVE.AsInteger=5) then begin
      Panel1.Visible := true;
      Panel1.Enabled := true;
      frmDodajStor.Height := 284;
      frmDodajStor.Width := 350;
    end
    else begin
      Panel1.Visible := false;
      Panel1.Enabled := false;
      if (Recepcija_prm = 'KRKA_ZDR') OR PrikaziSM_stor_prm then begin
        frmDodajStor.Height := 280;
        frmDodajStor.Width := 430;

        StrM.Enabled := dmOdjava.tblRacuni_storSTR_MESTO_ID.AsInteger = 0;
        StrM_naziv.Text := NazivSTR_MEST(dmOdjava.tblRacuni_storSTR_MESTO_ID.AsInteger);

      end
      else begin
        frmDodajStor.Height := 253;
        if Rampe_prm then
          frmDodajStor.Width := 430
        else
          frmDodajStor.Width := 350;
      end;
    end;

    btnRampe.Visible := Rampe_prm AND (DodajanjeDS=0) AND (tblRacuni_storVRSTA_STORITVE.AsInteger=5) AND JeRampeStoritev(tblRacuni_storSTORITEV_ID.AsInteger);
    btnRampe.Caption := RampeCaption_prm;

    if (DodajanjeDS=0) AND (tblRacuni_storVRSTA_STORITVE.AsInteger=5) AND ((tblRacuni_storSTORITEV_ID.AsInteger = StorId_BonDZ_prm) OR
                                                                           (tblRacuni_storSTORITEV_ID.AsInteger = StorId_BonDNZ_prm) OR
                                                                           (tblRacuni_storSTORITEV_ID.AsInteger = StorId_NonShow_prm) OR
                                                                           (tblRacuni_storSTORITEV_ID.AsInteger = StorId_Akontac_prm) OR
                                                                           (tblRacuni_storSTORITEV_ID.AsInteger = StorId_AkontacG_prm) OR
                                                                           (tblRacuni_storSTORITEV_ID.AsInteger = StorId_AkontacW_prm)) then begin
      Panel3.Visible := true;
      frmDodajStor.Height := frmDodajStor.Height + Panel3.Height;
    end;

    if (DodajanjeDS=0) AND (tblRacuni_storVRSTA_STORITVE.AsInteger=5) AND (tblRacuni_storSTORITEV_ID.AsInteger = StorId_BonWEB_prm) then begin
      Panel4.Visible := true;
      frmDodajStor.Height := frmDodajStor.Height + Panel4.Height;

      DBEditKOLICINA.ReadOnly := true;


//      edStBona.Properties.MaskKind := emkStandard;
//      edStBona.Properties.EditMask := '\50000000;1;_';

      dmSQL.Query('select max(BON_AI) AI from BONI', 'dbRecepc');
      if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('AI').AsInteger<>0) then
        StBona := dmSQL.SQL.FieldByName('AI').AsInteger + 1
      else
        StBona := 50000000 + 1;

      edStBona.Text := IntToStr(StBona);
    end;

    if (DodajanjeDS=2) then begin
      if (tblRacuni_storVRSTA_STORITVE.AsInteger=bivanje) then begin
        Panel2.Visible := true;
        frmDodajStor.Height := frmDodajStor.Height + Panel2.Height;
        sqlCeniki.Close;
        sqlCeniki.paramByName('MaxPogCen').AsInteger:=MAX_POG_CENIK;
        sqlCeniki.paramByName('Obrat').AsInteger:=tblRacuniOBRAT_ID.AsInteger;
        sqlCeniki.paramByName('DatOd').AsDateTime:=tblRacuniDATUM_OD.AsDateTime;
        sqlCeniki.paramByName('DatDo').AsDateTime:=tblRacuniDATUM_DO.AsDateTime;
        sqlCeniki.Open;

        SifraPogodbe := Ind_cenik;
        try
          dmSQL.Query('select POGODBA_ID from CENIK '+
                      ' where CENIK_AI='+IntToStr(tblRacuni_storCENIK_AI.AsInteger), 'dbRecepc');
          if (not dmSQL.Prazno) AND
             (dmSQL.SQL.FieldByName('POGODBA_ID').AsInteger<>0) then
            SifraPogodbe := dmSQL.SQL.FieldByName('POGODBA_ID').AsInteger;
        except
        end;

        POGODBA_ID.Text := IntToStr(SifraPogodbe);
        if SifraPogodbe <= MAX_POG_CENIK then begin
          sqlCeniki.Locate('CENIK_ID',MAX_POG_CENIK,[]);
          cbVrstaC.LookupValue :=  sqlCenikiNAZIV.AsString;
        end
        else begin
          sqlCeniki.Locate('CENIK_ID',SifraPogodbe,[]);
          cbVrstaC.LookupValue :=  sqlCenikiNAZIV.AsString;
        end;
        edStoritev.Text := IntToStr(tblRacuni_storSTORITEV_ID.AsInteger);
      end;
      cbValute.KeyValue := VodilnaValuta_prm;
      tblRacuni_storVALUTA_ID.AsInteger := cbValute.KeyValue;
    end;


    if (DodajanjeDS=0) then begin
      Ozn := dmTecaji.VrniOznakoValute(tblRacuni_storVALUTA_ID.AsInteger);
      Label1.Caption := Ozn;
      Label2.Caption := Ozn;
      DBEditCENA.DataField := 'CENA_VLT';
      DBEditZNESEK.DataField := 'ZnesekStor_VLT';

      Cena_org := dmOdjava.tblRacuni_storCENA_VLT.AsFloat;
      edProcent.Visible := false;
      Label7.Visible := false;
      lblCrta.Visible := false;
    end
    else begin
      Label1.Caption := SIT_str;
      Label2.Caption := SIT_str;
      DBEditCENA.DataField := 'CENA_VLT';
      DBEditCENA.DataField := 'CENA_SIT';
      DBEditZNESEK.DataField := 'ZnesekStoritve';
      Cena_org := dmOdjava.tblRacuni_storCENA_SIT.AsFloat;
      edProcent.Text := '100';

      if (DodajanjeDS=1) AND
         ((Recepcija_prm = 'HIT')OR(Recepcija_prm = 'OLIMJE')OR(Recepcija_prm='LARIX')OR
          (Recepcija_prm='CATEZ')OR(Recepcija_prm='DELFIN')OR(Recepcija_prm='ADRIA')OR ProcentDelitev_prm) then begin
        edProcent.Visible := true;
        Label7.Visible := true;
        lblCrta.Visible := true;
      end
      else begin
        edProcent.Visible := false;
        Label7.Visible := false;
        lblCrta.Visible := false;
      end;
    end;

    if (DodajanjeDS=3) then
      Kol_org := dmOdjava.tblRacuni_storKOLICINA.AsFloat
    else
      Kol_org := 0;

    if AvansJeRacun_prm AND (tblRacuni_storVRSTA_STORITVE.AsInteger=Akontac) then begin
      DBEditKOLICINA.Enabled := false;
      ActiveControl := DBEditCENA;
    end
    else if Panel2.Visible AND (tblRacuni_stor.State = dsInsert) then begin
      DBEditKOLICINA.Enabled := true;
      ActiveControl := edStoritev;
    end
    else if DodajanjeDS=3 then begin
      DBEditCENA.Enabled := false;
      ActiveControl := BtnOK;
    end
    else begin
      DBEditKOLICINA.Enabled := true;
      ActiveControl := DBEditKOLICINA;
      DBEditKOLICINA.SelectAll;
    end;
  end;
end;

procedure TfrmDodajStor.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin                        { if it's an enter key }
    Key := #0;                                   { eat enter key }
    Perform(WM_NEXTDLGCTL, 0, 0);                { move to next control }
  end;
end;

function PrivilegijOK : boolean;
begin
  Result := true;

  if Prioriteta_prm OR BlokadaMinus_prm then begin
    Result := false;

// Igor 27.11.2013 >> ok
    Result := (not Glob_BlokadaMinus) OR
              ( (AppGlob.Privilegiji<>'') AND
                (AppGlob.Privilegiji[1] = 'X') AND
                (AppGlob.Privilegiji[2] = 'X') AND
                (AppGlob.Privilegiji[3] = 'L') );

    {if AppGlob.Privilegiji <> '' then
      Result := (AppGlob.Privilegiji[1] = 'X') AND (AppGlob.Privilegiji[2] = 'X') AND (AppGlob.Privilegiji[3] = 'L');}
// Igor 27.11.2013 >>
  end;
end;

procedure TfrmDodajStor.DBEditKOLICINAExit(Sender: TObject);
begin
  try
    dmOdjava.tblRacuni_storKOLICINA.AsFloat := Int(dmOdjava.tblRacuni_storKOLICINA.AsFloat);
    if dmOdjava.tblRacuni_storKOLICINA.AsFloat = 0 then begin
      if not SporociloPotrdi('Izbrana kolièina storitve je " 0 ". Nadaljujem?') then
        ActiveControl := DBEditKOLICINA
      else begin
        if DBEditCENA.Enabled then begin
          ActiveControl := DBEditCENA;
          DBEditCENA.SelectAll;
        end
        else begin
          ActiveControl := BtnOK;
        end;
      end;
    end
    else if ((Kol_org>=0) AND (dmOdjava.tblRacuni_storKOLICINA.AsFloat < 0) AND (not PrivilegijOK)) OR
            ((Kol_org<0)  AND (dmOdjava.tblRacuni_storKOLICINA.AsFloat<Kol_org)) then begin
      SplosnaNapaka('Negativna vrednost ni dovoljena');
      ActiveControl := DBEditKOLICINA;
    end;
  except
  end;
end;

procedure TfrmDodajStor.DBEditCENAExit(Sender: TObject);
var
  Procent : Double;
begin
  if AvansJeRacun_prm AND (dmOdjava.tblRacuni_storVRSTA_STORITVE.AsInteger=akontac) AND
     ( (dmOdjava.tblRacuni_storCENA_SIT.AsFloat >= 0) OR
       (dmOdjava.tblRacuni_storCENA_SIT.AsFloat < Cena_org) ) then begin
    SplosnaNapaka('Podana vrednost ni dovoljena');
    ActiveControl := DBEditCENA;
    Exit;
  end
  else if ((DodajanjeDS=0)  AND (dmOdjava.tblRacuni_storCENA_VLT.AsFloat = 0)) OR
          ((DodajanjeDS<>0) AND (dmOdjava.tblRacuni_storCENA_SIT.AsFloat = 0)) then begin
    if not SporociloPotrdi('Izbrana cena storitve je " 0 ". Nadaljujem?') then begin
      ActiveControl := DBEditCENA;
      Exit;
    end;
  end
  else if ( ((DodajanjeDS=0)  AND (dmOdjava.tblRacuni_storCENA_VLT.AsFloat < 0)) OR
            ((DodajanjeDS<>0) AND (dmOdjava.tblRacuni_storCENA_SIT.AsFloat < 0)) ) AND (not PrivilegijOK) then begin
    SplosnaNapaka('Negativna vrednost ni dovoljena');
    ActiveControl := DBEditCENA;
    Exit;
  end;


  if (DodajanjeDS<>0) then begin
    if Cena_org <> 0 then
      Procent := dmOdjava.tblRacuni_storCENA_SIT.AsFloat * 100 / Cena_org
    else
      Procent := 0;

    edProcent.Text := FloatToStr(Procent);
  end;
end;

procedure TfrmDodajStor.edProcentExit(Sender: TObject);
var
  Procent : Double;
begin
  try
    Procent := StrToFloat(edProcent.Text);

    dmOdjava.tblRacuni_storCENA_SIT.AsFloat := Cena_org * Procent / 100;
  except
    SplosnaNapaka('Napaèna vrednost');
    ActiveControl := edProcent;
  end;
end;

procedure TfrmDodajStor.DatStartKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  Dat_Ura : TDateTime;
begin
  if Key = VK_F2 then
    begin
      try
        if frmTermini_GF = nil then begin
          frmTermini_GF:=TfrmTermini_GF.create(self);
        end;

        Dat_Ura := dmOdjava.tblRacuni_storDATUM.AsDateTime;
        if frmTermini_GF.PodajTermin_GF(Dat_Ura) then begin
          dmOdjava.tblRacuni_storDATUM.AsDateTime := Dat_Ura;
        end;

      finally
        frmTermini_GF.Free;
        frmTermini_GF:=Nil;
      end;
    end;
end;

procedure TfrmDodajStor.StrMExit(Sender: TObject);
var
  Tekst : string;
begin
  StrM_naziv.text:=NazivSTR_MEST(dmOdjava.tblRacuni_storSTR_MESTO_ID.AsInteger);
  if(StrM_naziv.text='')then begin
    if Prevedi_prm then
      Tekst := 'Troškovno mesto ne postoji!'
    else
      Tekst := 'Stroškovno mesto ne obstaja!';

    MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
    ActiveControl:=StrM;
    StrM.SelectAll;
  end;
end;

procedure TfrmDodajStor.StrMKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var sifra:integer;
    naziv:string;
begin
  case key of
    VK_F2 : begin
              Key:=0;
              if ListaSTR_MEST_all(sifra,naziv) then begin
                dmOdjava.tblRacuni_storSTR_MESTO_ID.AsInteger := sifra;
                StrM_naziv.Text := naziv;
              end;
            end;
  end;
end;

procedure TfrmDodajStor.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
var
  Placnik_1,Placnik_2,Placnik_3,Placnik_4 : string;
  Wlan_id : integer;

  function StoritevJeOznacenaWL(Vrsta,Storitev : integer) : boolean;
  begin
    Result := false;

    if Vrsta <> 5 then
      Exit;

    { STORITEV.CAS_NORM > 1 ==> WLAN }
    dmsql.query('SELECT CAS_NORM FROM STORITEV WHERE VRSTA_STORITVE='+inttostr(Vrsta)+
                ' AND STORITEV_ID='+inttostr(Storitev),'dbRecepc');
    if not dmsql.Prazno then
      Result:=dmSQL.sql.fieldbyname('CAS_NORM').AsInteger > 1;
  end;

begin
  if (dmOdjava.tblRacuni_storSTR_MESTO_ID.AsInteger=0) AND (ModalResult=mrOk) then begin
    CanClose := false;
    ActiveControl := StrM;
  end
  else if (Panel3.Visible) AND (dmOdjava.tblRacuni_storBON_ID.AsString='') AND (ModalResult=mrOk) then begin
    CanClose := false;
    ActiveControl:=DBEdit1;
  end
  else if (Panel4.Visible) AND (dmOdjava.tblRacuni_storBON_ID.AsString='') AND (ModalResult=mrOk) then begin
    CanClose := false;
    ActiveControl:=DBEdit2;
  end;

// Igor 07.10.2013 >> ok
  if CanClose AND (ModalResult=mrOk) AND (Panel3.Visible) AND (dmOdjava.tblRacuniHOTEL_PROST.AsInteger = 2) AND (RezId <> 0) then begin
    if (Recepcija_prm='ADRIA') or (Recepcija_prm='KRKA_ZDR') or (Recepcija_prm='DOBRNA') then begin
      dmOdjava.tblRacuniNAZIV_GOST.AsString := RezOseba + ' ' +IntToStr(RezId);
      dmOdjava.ImeGosta_1 := RezOseba + ' ' + IntToStr(RezId);
    end
    else begin
      dmOdjava.tblRacuniNAZIV_GOST.AsString := RezOseba;
      dmOdjava.ImeGosta_1 := RezOseba;
    end;
    dmOdjava.tblRacuniJEZIK_SK.AsInteger := JS_Rezervacije(RezId);
    if RezPart_id <> 0 then begin
      dmSQL.Query('select * from PARTNER where PARTNER_ID='+IntToStr(RezPart_id), 'dbRecepc');
      if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('PARTNER_ID').AsInteger<>0) then begin

        Placnik_1 := dmSQL.SQL.FieldByName('NAZIV').AsString;

        Placnik_2 := Trim(dmSQL.SQL.FieldByName('NAS_ULICA').AsString);

        Placnik_3 := Trim(dmSQL.SQL.FieldByName('POSTA_ID').AsString)+'  '+
                     Trim(dmSQL.SQL.FieldByName('NAZIVPOSTA').AsString);
        if dmSQL.SQL.FieldByName('DAVCNAST').AsString <> '' then
          Placnik_4 := dmSQL.SQL.FieldByName('DAVCNAST').AsString
        else
          Placnik_4 := '*';

        dmOdjava.tblRacuniPARTNER_ID.AsInteger := RezPart_id;
        dmOdjava.tblRacuniNAZIV_PARTNER.AsString := Placnik_1;
        dmOdjava.tblRacuniNASLOV_PARTNER.AsString := Placnik_2;
        dmOdjava.tblRacuniKRAJ_PARTNER.AsString := Placnik_3;
        dmOdjava.tblRacuniDAVCNAST.AsString := Placnik_4;

      end;
    end;
// Igor 07.10.2013 <<
  end
  else if CanClose AND (ModalResult=mrOk) AND WLAN_HotSpot_prm AND StoritevJeOznacenaWL(dmOdjava.tblRacuni_storVRSTA_STORITVE.AsInteger,dmOdjava.tblRacuni_storSTORITEV_ID.AsInteger) AND
                                                                   (dmOdjava.tblRacuni_storKOLICINA.AsFloat > 0) then begin
      dmWIFI.Obdelaj_WIFI_HotSpot(dmOdjava.TekociObrat, dmOdjava.tblRacuniPRIJAVA_ID.AsInteger, dmOdjava.tblRacuniRACUN_ID.AsInteger,dmOdjava.tblRacuniRACUN_ZAP.AsInteger,
                                  dmOdjava.tblRacuni_storSTORITEV_ID.AsInteger,
                                  dmOdjava.tblRacuniImeGosta.AsString,
                                  dmOdjava.tblRacuniPROSTOR_ID.AsString,
                                  dmOdjava.tblRacuni_storNazivStoritve.AsString,
                                  dmOdjava.tblRacuni_storKOLICINA.AsFloat,
                                  dmOdjava.tblRacuni_storCENA_VLT.AsFloat,
                                  Wlan_id);
      if Wlan_id<>0 then begin
        dmOdjava.tblRacuni_storWLAN_ID.AsInteger := Wlan_id;
      end
      else
        CanClose := false;
  end
  else if CanClose AND (ModalResult=mrOk) AND Rampe_prm AND (dmOdjava.tblRacuni_storVRSTA_STORITVE.AsInteger=5) AND
                                                            JeRampeStoritev(dmOdjava.tblRacuni_storSTORITEV_ID.AsInteger) then begin
    if dmOdjava.tblRacuni_storWLAN_ID.AsInteger = 0 then
      btnRampe.Click;

    CanClose := dmOdjava.tblRacuni_storWLAN_ID.AsInteger <> 0;
  end;

end;

procedure TfrmDodajStor.cbVrstaCChange(Sender: TObject);
begin
  if sqlCenikiCENIK_ID.AsInteger <> MAX_POG_CENIK then
    SifraPogodbe := sqlCenikiCENIK_ID.AsInteger;

  POGODBA_ID.Visible := sqlCenikiCENIK_ID.AsInteger = MAX_POG_CENIK;
end;

procedure TfrmDodajStor.cbVrstaCExit(Sender: TObject);
begin
  if sqlCenikiCENIK_ID.AsInteger = MAX_POG_CENIK then
    ActiveControl:=POGODBA_ID;
end;

procedure TfrmDodajStor.POGODBA_IDExit(Sender: TObject);
var stevilo,err:integer;
    Tekst,oznaka:string;
begin
  Val(POGODBA_ID.Text,Stevilo,err);
  if err=0 then begin
    if err<>0 {!!} then begin
      if Prevedi_prm then
        Tekst := 'Birani unos ne postoji!'
      else
        Tekst := 'Vnešena številka pogodbe ne obstaja!';

      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
      ActiveControl:=POGODBA_ID;
      POGODBA_ID.SelectAll;
    end
    else
      SifraPogodbe := Stevilo;

  end
  else begin
    if Prevedi_prm then
      Tekst := 'Birani znaki nisu brojke!'
    else
      Tekst := 'Vnešeni znaki niso številke!';
    MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
    ActiveControl:=POGODBA_ID;
    POGODBA_ID.SelectAll;
  end;
end;


procedure TfrmDodajStor.PodajRezervacijo;
var ID : LongInt;
    OK : boolean;
    RezZnesek : Double;

  function PotrdiRezervacijo : boolean;
  var
    Tekst : string;
  begin
    if Prevedi_prm then
      Tekst := PrevedenTekst('Gost je prijavljen prema rezervacije. Potvdi izbiro!          ')+#13#13+
                   PrevedenTekst('  Rezervacija : ')    +IntToStr(dmSQL.SQL.FieldByName('REZERVACIJA_ID').AsInteger)+#13+
                   PrevedenTekst('  Ime gosta    : ')   +dmSQL.SQL.FieldByName('OSEBA').AsString+#13#13+
                   PrevedenTekst('  Od datuma   : ')    +DateToStr(dmSQL.SQL.FieldByName('OD').AsDateTime)+#13+
                   PrevedenTekst('  Do datuma   : ')    +DateToStr(dmSQL.SQL.FieldByName('DO').AsDateTime)+#13#13+
                   PrevedenTekst('  Avans           : ')+dmSQL.SQL.FieldByName('TIP_PLACILO').AsString +' '+
                                          FormatFloat('##,###,##0.00',dmSQL.SQL.FieldByName('ZNESEK').AsFloat) + ' ' +
                                          dmSQL.SQL.FieldByName('OZNAKA').AsString+#13#13
    else
      Tekst := PrevedenTekst('Gost je prijavljen prek rezervacije. Potrdi izbiro!          ')+#13#13#13+
                   PrevedenTekst('  Rezervacija : ')    +IntToStr(dmSQL.SQL.FieldByName('REZERVACIJA_ID').AsInteger)+#13+
                   PrevedenTekst('  Ime gosta    : ')   +dmSQL.SQL.FieldByName('OSEBA').AsString+#13#13+
                   PrevedenTekst('  Od datuma   : ')    +DateToStr(dmSQL.SQL.FieldByName('OD').AsDateTime)+#13+
                   PrevedenTekst('  Do datuma   : ')    +DateToStr(dmSQL.SQL.FieldByName('DO').AsDateTime)+#13#13+
                   PrevedenTekst('  Avans           : ')+dmSQL.SQL.FieldByName('TIP_PLACILO').AsString +' '+
                                          FormatFloat('##,###,##0.00',dmSQL.SQL.FieldByName('ZNESEK').AsFloat) + ' ' +
                                          dmSQL.SQL.FieldByName('OZNAKA').AsString+#13#13;

    Result := Application.MessageBox(PChar(Tekst), PChar(PrevedenTekst('Potrdi')),
                              MB_ICONINFORMATION+MB_YESNO) = IDYES;
  end;

begin
  with dmOdjava do begin
    OK := false;

    if StRezerv <> 0 then begin
      dmSQL.Query(KonvertSQL.Prevedi_SQL(
                  'SELECT R.REZERVACIJA_ID, R.OSEBA, R.SKUPINA, R.OD, R.DO, '+
                         'P.TIP_PLACILO, P.ZNESEK, P.OZNAKA, P.POZICIJA '+
                  'FROM ( '+
                    'SELECT distinct REZERVACIJA.REZERVACIJA_ID, '+
                                    'case when coalesce(REZERVACIJA.NAZIV_OSEBA,'''')='''' then SUBSTR(REZERV_DOLOCILA.NAZIV_OSEBA,1,30) else SUBSTR(REZERVACIJA.NAZIV_OSEBA,1,30) end Oseba, '+
                                    'PARTNER.NAZIV Skupina,REZERV_DOLOCILA.DATUM_ZAC Od, REZERV_DOLOCILA.DATUM_KON Do '+
                   ' FROM REZERVACIJA '+
					              ' inner join REZERV_DOLOCILA on REZERVACIJA.REZERVACIJA_ID = REZERV_DOLOCILA.REZERVACIJA_ID '+
                        ' left outer join PARTNER on REZERVACIJA.PARTNER_ID = PARTNER.PARTNER_ID '+
                   ' WHERE REZERV_DOLOCILA.REZERVACIJA_ID = '+IntToStr(StRezerv)+
                   ' ) R '+
                   ' left outer join '+
                   '(select RACUNI_PLACILA.REZERVACIJA_ID, RACUNI_PLACILA.RACUN_ID, RACUNI_PLACILA.POZICIJA, '+
                           'PLACILO.TIP_PLACILO, RACUNI_PLACILA.DEVIZNI_ZNESEK as ZNESEK, VALUTA.OZNAKA '+
                     ' from RACUNI_PLACILA, PLACILO, VALUTA '+
                    ' where RACUNI_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID '+
                      ' and RACUNI_PLACILA.VALUTA_ID = VALUTA.VALUTA_ID '+
                      ' and coalesce(RACUNI_PLACILA.STATUS,0) <> 3 '+
                      ' and coalesce(RACUNI_PLACILA.RACUN_ID,0) = 0 '+
                      ' and coalesce(RACUNI_PLACILA.REZERVACIJA_ID,0) <> 0) P on R.REZERVACIJA_ID = P.REZERVACIJA_ID'), 'dbRecepc');

      if (not dmSQL.Prazno) AND
         (dmSQL.SQL.FieldByName('REZERVACIJA_ID').AsInteger=StRezerv) then begin

        if PotrdiRezervacijo then begin
          PozicId := dmSQL.SQL.FieldByName('POZICIJA').AsInteger;
          tblRacuni_stor['BON_ID'] := 'rez:'+IntToStr(dmSQL.SQL.FieldByName('REZERVACIJA_ID').AsInteger);
          OK := true;
        end;
      end;
    end;

    if not OK then begin
      if tblRacuni_storSTORITEV_ID.AsInteger = StorId_NonShow_prm then
        ID := 1
      else
        ID := 0;

      if ListaRezervacij_Avans(ID,TekociObrat, RezId,PozicId,RezPart_id,RezOseba,RezZnesek) then begin
        tblRacuni_stor['BON_ID'] := 'rez:'+IntToStr(RezId);
        RezPart_id := 0;      // 25.01.2025
        OK := true;
      end;
    end;

  end;
end;

procedure TfrmDodajStor.DBEdit1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case key of
    VK_F2 : begin
              Key:=0;
              if (dmOdjava.tblRacuni_stor.State = dsInsert) then
                PodajRezervacijo;
            end;
  end;
end;

procedure TfrmDodajStor.edStBonaEnter(Sender: TObject);
begin
  TThread.ForceQueue(nil,
    procedure
    begin
      if edStBona.Focused then
      begin
        edStBona.SelStart := Length(edStBona.Text);
        edStBona.SelLength := 0;
      end;
    end);
end;

procedure TfrmDodajStor.edStBonaExit(Sender: TObject);
var id : integer;
begin
  id := StrToInt(edStBona.Text);

  dmSQL.Query('select BON_AI AI from BONI where BON_AI='+IntToStr(id), 'dbRecepc');
  if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('AI').AsInteger=id) then begin

    MessageDlg(PrevedenTekst('Bon s to številko že obstaja!'),mtError,[mbOk],0);
    ActiveControl:=edStBona;

    dmSQL.Query('select max(BON_AI) AI from BONI', 'dbRecepc');
    if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('AI').AsInteger<>0) then
      StBona := dmSQL.SQL.FieldByName('AI').AsInteger + 1
    else
      StBona := 50000000 + 1;

    edStBona.Text := IntToStr(StBona);

  end
  else
    StBona := id;
end;

procedure TfrmDodajStor.edStoritevExit(Sender: TObject);
var
  Storitev_Id, StoritevAi, err:Integer;
  OblikaPaketa, OdbitekNaDan : Integer;
  OsnCena, CenaStor : Double;
  NazivStor, Tekst : string;
begin
  with dmOdjava do begin
    Val(edStoritev.text,Storitev_Id,err);
    if ((ActiveControl=cbValute) OR (ActiveControl=cbVrstaC) OR (ActiveControl=POGODBA_ID)) then Exit;

    if err=0 then begin

      if tblRacuni_storVRSTA_STORITVE.AsInteger = bivanje then
        NazivStor := NazivStoritve_Oblika(tblRacuni_storVRSTA_STORITVE.AsInteger,Storitev_Id,OblikaPaketa,OdbitekNaDan)
      else
        NazivStor := NazivStoritve(tblRacuni_storVRSTA_STORITVE.AsInteger,Storitev_Id);

      if(NazivStor='')then begin
        if Prevedi_prm then
          Tekst := 'Usluga ne postoji!'
        else
          Tekst := 'Vnešena številka bivanja ne obstaja!';

        MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
        ActiveControl:=edStoritev;
        edStoritev.SelectAll;
      end
      else begin

        OsnCena := CenaStoritveNaDan(SifraPogodbe,TekociObrat,tblRacuni_storVRSTA_STORITVE.AsInteger,Storitev_Id,
                                     cbValute.KeyValue,tblRacuniDATUM_OD.AsDateTime,StoritevAi);

        if StoritevAi=0 then begin
          if Prevedi_prm then
            Tekst := 'Usluga ne postoji u cijenovniku!'
          else
            Tekst := 'Izbrana storitev ne obstaja v ceniku!';

          MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
          ActiveControl:=edStoritev;
          edStoritev.SelectAll;
        end
        else begin

          if tblRacuni_storVRSTA_STORITVE.AsInteger = bivanje then begin

            {CenaStor:=OsnovnaCenaBivanja(StoritevAi,cbValute.KeyValue);}
            if OsnovnaCenaBivanjaNaDan(StoritevAi,cbValute.KeyValue, OsnCena,OblikaPaketa) then
              CenaStor := OsnCena;
          end
          else begin
            CenaStor := OsnCena;


          end;
          if (tblRacuni_storSTORITEV_ID.AsInteger <> Storitev_Id) OR
             (tblRacuni_storCENIK_AI.AsInteger <> StoritevAi) OR
             (tblRacuni_storCENA_SIT.AsFloat <> CenaStor) then begin

            tblRacuni_storSTORITEV_ID.AsInteger := Storitev_Id;
            tblRacuni_storCENA_SIT.AsFloat := CenaStor;
            tblRacuni_storCENIK_AI.AsInteger := StoritevAi;
          end;
        end;
      end;

    end
    else begin
      if Prevedi_prm then
        Tekst := 'Birani znaki nisu brojke!'
      else
        Tekst := 'Vnešeni znaki niso številke!';
      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
      ActiveControl:=edStoritev;
      edStoritev.SelectAll;
    end;
  end;
end;

procedure TfrmDodajStor.edStoritevKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var VrstaStor, Storitev_Id, StoritevAi, Valuta : Integer;
    cena : Double;
begin
  with dmOdjava do
    case key of
      VK_F2 : begin
                Key:=0;
                if IzberiStoritevCenika(tblRacuni_storVRSTA_STORITVE.AsInteger,SifraPogodbe,TekociObrat,cbValute.KeyValue,
                                        0,tblRacuniDATUM_OD.AsDateTime,true,
                                        VrstaStor,Storitev_Id,Valuta,StoritevAi,cena) then begin

                  if cbValute.KeyValue<>Valuta then
                    cbValute.KeyValue := Valuta;

                  edStoritev.text:=inttostr(Storitev_Id);
                  edStoritevExit(Self);
                end;
              end;
    end;
end;

procedure TfrmDodajStor.btnRampeClick(Sender: TObject);
begin
  dmsql.Query('select * from RAMPE '+
              ' where RACUN_ID = '+IntToStr(dmOdjava.tblRacuni_storRACUN_ID.AsInteger) +
               '  and RAMPE_AI = '+IntToStr(dmOdjava.tblRacuni_storWLAN_ID.AsInteger), 'dbRecepc');
  if (not dmSQL.Prazno) then begin

    dlgPalisada.Rampa_Novi := false;
    dlgPalisada.RampaAi := dmSQL.SQL.FieldByName('RAMPE_AI').AsInteger;
    dlgPalisada.ObratId := dmOdjava.TekociObrat;
    dlgPalisada.RezervacijaId := 0;
    dlgPalisada.RacunId := dmOdjava.tblRacuni_storRACUN_ID.AsInteger;
//    if dmOdjava.tblRacuni_storPRIJAVA_ID.AsInteger<>0 then
//      dlgPalisada.PrijavaId := dmOdjava.tblRacuni_storPRIJAVA_ID.AsInteger
//    else
    dlgPalisada.PrijavaId := 0;
    dlgPalisada.daturaod := dmSQL.SQL.FieldByName('DATUMURA_OD').AsDateTime;
    dlgPalisada.daturado := dmSQL.SQL.FieldByName('DATUMURA_DO').AsDateTime;
    dlgPalisada.RegTablice := dmSQL.SQL.FieldByName('REGTABLICE').AsString;
    dlgPalisada.StoritevId := dmSQL.SQL.FieldByName('STORITEV_ID').AsInteger;
    if dmOdjava.tblRacuniPROSTOR_ID.AsInteger<>0 then begin
      dlgPalisada.TipProstorId := TipProstoraSobe(dmOdjava.TekociObrat,dmOdjava.tblRacuniPROSTOR_ID.AsInteger);
      dlgPalisada.ProstorId := dmOdjava.tblRacuniPROSTOR_ID.AsInteger;
    end
    else begin
      dlgPalisada.TipProstorId := 0;
      dlgPalisada.ProstorId := 0;
    end;

  end
  else begin

    dlgPalisada.Rampa_Novi := true;
    dlgPalisada.RampaAi := 0;
    dlgPalisada.ObratId := dmOdjava.TekociObrat;
    dlgPalisada.RezervacijaId := 0;
    dlgPalisada.RacunId := dmOdjava.tblRacuni_storRACUN_ID.AsInteger;
//    if dmOdjava.tblRacuni_storPRIJAVA_ID.AsInteger<>0 then
//      dlgPalisada.PrijavaId := dmOdjava.tblRacuni_storPRIJAVA_ID.AsInteger
//    else
    dlgPalisada.PrijavaId := 0;
    dlgPalisada.daturaod := Date;
    dlgPalisada.daturado := Date + StrToTime('23:59:00');
    dlgPalisada.RegTablice := '';
    dlgPalisada.StoritevId := 0;   // ID dodatne storitve
    if dmOdjava.tblRacuniPROSTOR_ID.AsInteger<>0 then begin
      dlgPalisada.TipProstorId := TipProstoraSobe(dmOdjava.TekociObrat,dmOdjava.tblRacuniPROSTOR_ID.AsInteger);
      dlgPalisada.ProstorId := dmOdjava.tblRacuniPROSTOR_ID.AsInteger;
    end
    else begin
      dlgPalisada.TipProstorId := 0;
      dlgPalisada.ProstorId := 0;
    end;

  end;

  if dlgPalisada.ShowModal = mrOK then begin
    dmOdjava.tblRacuni_storWLAN_ID.AsInteger := dlgPalisada.RampaAi;
    BtnOK.Click;
//    frmDodajStor.Close;
  end;

end;

procedure TfrmDodajStor.cbValuteExit(Sender: TObject);
var
  Ozn : string;
begin
  with dmOdjava do begin
    tblRacuni_storVALUTA_ID.AsInteger := cbValute.KeyValue;
    Ozn := dmTecaji.VrniOznakoValute(tblRacuni_storVALUTA_ID.AsInteger);
    Label1.Caption := Ozn;
    Label2.Caption := Ozn;
  end;
end;

procedure TfrmDodajStor.DBEdit1Exit(Sender: TObject);
var
  StRez : Integer;
begin
  with dmOdjava do
    if (RezId = 0) AND
       (tblRacuni_storVRSTA_STORITVE.AsInteger=5) AND ((tblRacuni_storSTORITEV_ID.AsInteger = StorId_NonShow_prm) OR
                                                       (tblRacuni_storSTORITEV_ID.AsInteger = StorId_Akontac_prm)) then begin
      try
        StRez := dmOdjava.tblRacuni_storBON_ID.AsInteger;

        if StRez=0 then
          Exit;

        dmSQL.Query('SELECT REZERVACIJA_ID, NAZIV_OSEBA, PARTNER_ID FROM REZERVACIJA where REZERVACIJA_ID = '+IntToStr(StRez), 'dbRecepc');

        if (not dmSQL.Prazno) AND
           (dmSQL.SQL.FieldByName('REZERVACIJA_ID').AsInteger=StRez) then begin
          RezId := dmSQL.SQL.FieldByName('REZERVACIJA_ID').AsInteger;
          RezOseba := dmSQL.SQL.FieldByName('NAZIV_OSEBA').AsString;
          RezPart_id := 0; // 25.01.2025 dmSQL.SQL.FieldByName('PARTNER_ID').AsInteger;
        end
        else begin
          MessageDlg(PrevedenTekst('Rezervacija ne obstaja!'),mtError,[mbOk],0);
          ActiveControl:=DBEdit1;
        end;
      except
      end;
    end;
end;

end.
