unit DialogROpombe;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs,
  Vcl.ExtCtrls, Data.DB, Vcl.StdCtrls, Vcl.DBCtrls, Vcl.Mask,
  Vcl.Wwdbdatetimepicker, Vcl.Buttons, Vcl.CheckLst, DataROpomba, cxStyles, cxGraphics, cxDataStorage, cxEdit,
  cxNavigator, cxDBData, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, dxSkinsCore, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBExtLookupComboBox, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid, cxCustomData, cxFilter, cxData, dxTokenEdit, dxDBTokenEdit,
  cxCheckBox, cxCustomListBox, cxCheckListBox, dxDateRanges,
  dxScrollbarAnnotations;

type
  TdlgROpombe = class(TForm)
    pnlMain: TPanel;
    pnlAlarm: TPanel;
    lblAlarmDatum: TLabel;
    lblPrejemnikiAlarma: TLabel;
    pnlPonudba: TPanel;
    lblVeljavnostOd: TLabel;
    dtVeljavnostOd: TwwDBDateTimePicker;
    dtVeljavnostDo: TwwDBDateTimePicker;
    lblVeljavnostDo: TLabel;
    pnlDelovniNalog: TPanel;
    lblStroskovnoMesto: TLabel;
    pnlOpomba: TPanel;
    lblOpomba: TLabel;
    DBMOpomba: TDBMemo;
    btnShrani: TButton;
    pnlButtons: TPanel;
    btnPreklici: TButton;
    pnlInfoSprememba: TPanel;
    Label1: TLabel;
    pnlInfoVnos: TPanel;
    Label2: TLabel;
    pnlInfo: TPanel;
    lblCasVnosa: TLabel;
    lblCasSpremembe: TLabel;
    pnlPrejemniki: TPanel;
    chkAlarmAktiven: TDBCheckBox;
    chkReadOnly: TDBCheckBox;
    lblCena: TLabel;
    lblKolicina: TLabel;
    edCena: TDBEdit;
    edKolicina: TDBEdit;
    pnlVir: TPanel;
    Label5: TLabel;
    cbVirOpombe: TDBLookupComboBox;
    dtDatumAlarma: TwwDBDateTimePicker;
    pnlDelovniNalogGlava: TPanel;
    chkDelovniNalog: TDBCheckBox;
    chkPonudba: TDBCheckBox;
    views: TcxGridViewRepository;
    tv_naborObrati: TcxGridDBTableView;
    tv_naborObratiSTR_MESTO_ID: TcxGridDBColumn;
    tv_naborObratiNAZIV: TcxGridDBColumn;
    cbStroskovnoMesto: TcxExtLookupComboBox;
    pnlDelovniNalogData: TPanel;
    pnlPonudbaGlava: TPanel;
    pnlPonudbaData: TPanel;
    btnAlarmPrejenikiAdd: TButton;
    Label3: TLabel;
    edtPrejemnikiAlarma: TdxDBTokenEdit;
    clbPrejemniki_new: TcxCheckListBox;
    lblOpombaInfo: TLabel;
    procedure btnPrekliciClick(Sender: TObject);
    procedure btnShraniClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure chkDelovniNalogClick(Sender: TObject);
    procedure chkPonudbaClick(Sender: TObject);
    procedure cbStroskovnoMestoPropertiesCloseUp(Sender: TObject);
    procedure cbVirOpombeCloseUp(Sender: TObject);
    procedure cbStroskovnoMestoPropertiesEditValueChanged(Sender: TObject);
    procedure btnAlarmPrejenikiAddClick(Sender: TObject);
    procedure edtPrejemnikiAlarmaDblClick(Sender: TObject);
    procedure edtPrejemnikiAlarmaPropertiesTokenDelete(Sender: TObject; const ATokenText: string; AToken: TdxTokenEditToken; var AAllow: Boolean);
    procedure edtPrejemnikiAlarmaPropertiesEditValueChanged(Sender: TObject);
    procedure clbPrejemniki_newClickCheck(Sender: TObject; AIndex: Integer; APrevState, ANewState: TcxCheckBoxState);
    procedure DBMOpombaChange(Sender: TObject);
  private
    { Private declarations }
    procedure NapolniCLBTipe;
    function BoolToInt(aValue : Boolean) : Integer;
    //procedure ObkljukaniTipiPrejemnikov;
    function ShraniTipiPrejemnikov: Integer;
    function SteviloSpremembTipiPrejemnikov: Integer;
    procedure PripraviObveznaPolja();
    procedure KontrolaPonudbe();
    var
      clbHasChanged: Boolean;
      dataOpombe: TdmROpombe;
  public
    { Public declarations }
    procedure SetDataOpomba (pDataOpombe: TdmROpombe);
  end;

var
  dlgROpombe: TdlgROpombe;

implementation

uses FormROpombe, Appglob, DialogRONabor;
{$R *.dfm}

procedure TdlgROpombe.SetDataOpomba (pDataOpombe: TdmROpombe);
begin
  dataOpombe := pDataOpombe;
end;

procedure TdlgROpombe.btnAlarmPrejenikiAddClick(Sender: TObject);
var
  naborEmailov : string;
begin
  if not Assigned(dlgRONabor) then dlgRONabor := TdlgRONabor.Create(Self);

  dlgRONabor.SetDataOpomba(dataOpombe);
  naborEmailov := edtPrejemnikiAlarma.Text;
  dlgRONabor.dovoljenje_FunkcijaPrejemnikaAlarma := dataOpombe.OpombaParams.Dovoljenje_FunkcijaPrejemnikaAlarma;
  dlgRONabor.kontrola_firma := dataOpombe.OpombaParams.Kontrola_firma;
  dlgRONabor.firma_obrat := dataOpombe.OpombaParams.Firma_obrat;
  dlgRONabor.edtPrejemnikiAlarma.Properties.Tokens.Clear;
  dlgRONabor.edtPrejemnikiAlarma.Properties.Tokens :=  edtPrejemnikiAlarma.Properties.Tokens;
  dlgRONabor.edtPrejemnikiAlarma.Text := edtPrejemnikiAlarma.Text;
  dlgRONabor.ShowModal;
  if (dlgRONabor.ModalResult = mrOk) then
  begin
    edtPrejemnikiAlarma.Properties.Tokens.Clear;
    edtPrejemnikiAlarma.Properties.Tokens := dlgRONabor.edtPrejemnikiAlarma.Properties.Tokens;
    edtPrejemnikiAlarma.EditValue := dlgRONabor.edtPrejemnikiAlarma.EditValue;
    if not (dataOpombe.sqlHISOpomba.State in [dsEdit, dsInsert]) then dataOpombe.sqlHISOpomba.Edit;
//    dataOpombe.sqlHISOpombaALARM_PREJEMNIK.Value := dlgRONabor.edtPrejemnikiAlarma.EditValue;
    if VarIsNull(dlgRONabor.edtPrejemnikiAlarma.EditValue) or
       VarIsEmpty(dlgRONabor.edtPrejemnikiAlarma.EditValue) or
       (VarToStr(dlgRONabor.edtPrejemnikiAlarma.EditValue) = '') then
      dataOpombe.sqlHISOpombaALARM_PREJEMNIK.Clear
    else
      dataOpombe.sqlHISOpombaALARM_PREJEMNIK.Value := dlgRONabor.edtPrejemnikiAlarma.EditValue;
  end;
  if edtPrejemnikiAlarma.Text = ''
    then btnAlarmPrejenikiAdd.ImageIndex := 5
    else btnAlarmPrejenikiAdd.ImageIndex := 6;
end;

procedure TdlgROpombe.btnPrekliciClick(Sender: TObject);
begin
  dataOpombe.sqlHISOpomba.Cancel;
  self.close;
end;

procedure TdlgROpombe.btnShraniClick(Sender: TObject);
var
  i, ID, ID1: Integer;
  found: Boolean;
begin

  // Preverimo, èe je oznaèen vsaj en prejemnik
  found := False;
  for i := 0 to clbPrejemniki_new.Items.Count - 1 do
  begin
    if clbPrejemniki_new.Items[i].Checked then
    begin
      found := True;
      Break;
    end;
  end;
  if not found then
  begin
    ShowMessage('Vsaj en prejemnik opombe mora biti izbran!');
    clbPrejemniki_new.SetFocus;
    Exit;
  end;

  if dataOpombe.sqlHISOpombaIZVOR_ID.Value = 0 then
  begin
    ShowMessage('Izvor opombe je obvezen podatek!');
    cbVirOpombe.SetFocus;
    Exit;
  end;

  if (dataOpombe.sqlHISOpombaZA_STRM_ID.Value = 0) and (cbStroskovnoMesto.Tag = 1) then
  begin
    ShowMessage('Stroškovno mesto je obvezen podatek!');
    cbStroskovnoMesto.SetFocus;
    Exit;
  end;

  if (dataOpombe.sqlHISOpombaDATUM_VELJ_OD.Value = EncodeDate(1899,12,30)) and (dtVeljavnostOd.Tag = 1) then
  begin
    ShowMessage('Zaèetni datum veljavnosti opombe je obvezen podatek!');
    dtVeljavnostOd.SetFocus;
    Exit;
  end;

  if (dataOpombe.sqlHISOpombaDATUM_VELJ_DO.Value = EncodeDate(1899,12,30)) and (dtVeljavnostDo.Tag = 1) then
  begin
    ShowMessage('Konèni datum veljavnosti opombe je obvezen podatek!');
    dtVeljavnostDo.SetFocus;
    Exit;
  end;

//  if dataOpombe.sqlHISOpombaDATUM_VELJ_OD.Value > dataOpombe.sqlHISOpombaDATUM_VELJ_DO.Value then
  if (not dataOpombe.sqlHISOpombaDATUM_VELJ_OD.IsNull) and
     (not dataOpombe.sqlHISOpombaDATUM_VELJ_DO.IsNull) and
     (dataOpombe.sqlHISOpombaDATUM_VELJ_OD.AsDateTime <> EncodeDate(1899, 12, 30)) and
     (dataOpombe.sqlHISOpombaDATUM_VELJ_DO.AsDateTime <> EncodeDate(1899, 12, 30)) and
     (dataOpombe.sqlHISOpombaDATUM_VELJ_OD.AsDateTime > dataOpombe.sqlHISOpombaDATUM_VELJ_DO.AsDateTime) then
  begin
    ShowMessage('Zaèetni datum veljavnosti opombe mora biti manjši od konènega!');
    dtVeljavnostDo.SetFocus;
    Exit;
  end;

  if (dataOpombe.sqlHISOpombaKOLICINA.Value = 0) and (edKolicina.Tag = 1) then
  begin
    ShowMessage('Kolièina je obvezen podatek!');
    edKolicina.SetFocus;
    Exit;
  end;

  if (dataOpombe.sqlHISOpombaCENA.Value = 0) and (edCena.Tag = 1) then
  begin
    ShowMessage('Cena je obvezen podatek!');
    edCena.SetFocus;
    Exit;
  end;

  if (dataOpombe.sqlHISOpombaOPOMBA.Value = '') then
  begin
    ShowMessage('Besedilo opombe je obvezen podatek!');
    DBMOpomba.SetFocus;
    Exit;
  end;

  if dataOpombe.sqlHISOpombaALARM_STATUS.Value = 1 then
  begin
    // DAtum alarma mora biti vnešen
    if dataOpombe.sqlHISOpombaALARM_DATUM.Value = EncodeDate(1899,12,30) then
    begin
      ShowMessage('Alarm je aktiven zato je datum alarma obvezen podatek!');
      dtDatumAlarma.SetFocus;
      Exit;
    end;
    if edtPrejemnikiAlarma.Text = '' then
    begin
      ShowMessage('Alarm je aktiven zato mora biti vnešen vsaj en prejemnik alarma!');
      edtPrejemnikiAlarma.SetFocus;
      Exit;
    end;
  end;

  if chkPonudba.Checked then
  begin
    if DBMOpomba.GetTextLen > DBMOpomba.MaxLength then
      if MessageDlg('Vnešeno število znakov (' + IntToStr(DBMOpomba.GetTextLen) + ')  za ponudbo je veèje kot 100! Na ponudbi se bo izpisalo za prvih 100 znakov teksta.' +
                    sLineBreak +'Ali ste preprièani da želite nadaljevati?',
                    mtConfirmation, [mbYes, mbNo], 0, mbYes) = mrNo then Exit;
  end;

  if (dataOpombe.sqlHISOpomba.State in [dsInsert, dsEdit]) or clbHasChanged then
  begin
    //POIZKUSIMO SHRANITI NOV ALI ŽE OBSTOJEÈ ZAPIS
    try
      // Posodobimo ID in ID_D glede na vhodne parametre
      ID := 0;
      ID1 := 0;
      for i := 0 to dataOpombe.TOpombeInputIDsList.Count -1 do
      begin
        // Poišèemo pravi ID in ID1
        if dataOpombe.TOpombeInputIDsList[i].IzvorOpombe = dataOpombe.sqlHISOpombaIZVOR_ID.Value then
        begin
          ID := dataOpombe.TOpombeInputIDsList[i].ID;
          ID1 := dataOpombe.TOpombeInputIDsList[i].ID1;
          Break;
        end;
      end;
      dataOpombe.sqlHISOpombaID.AsInteger := ID;
      if dataOpombe.sqlHISOpombaIZVOR_ID.Value = dataOpombe.IZVOR_DOLOCILO then dataOpombe.sqlHISOpombaID_D.AsInteger := ID1;

      // Spremenimo privzeti izvor opombe
      if cbVirOpombe.KeyValue <> dataOpombe.GetPrivzetiIzvorInsert then dataOpombe.SetPrivzetiIzvorInsert(cbVirOpombe.KeyValue);

      //Preverimo število sprememb v HIS_OPOMBE_TIP_VR
      i := 0;
      i := SteviloSpremembTipiPrejemnikov(); // ShraniTipiPrejemnikov();

      // Shranimo
      if (dataOpombe.sqlHISOpomba.State = dsInsert) or (dataOpombe.sqlHISOpomba.State = dsEdit) then
      begin
        dataOpombe.sqlHISOpomba.Post;
        if i > 0 then ShraniTipiPrejemnikov(); // Dejansko shranimo Tipe prejemnikov ker že imamo OPOMBA_ID, ki se pridobi po postu

      end else if i > 0 then //spremembe v clbTipiPrejemnikov > 0
      begin
        // Do sem pride samo èe ni nobene druge spremembe
        dataOpombe.sqlHISOpomba.Edit;
        dataOpombe.sqlHISOpomba.Post;
        ShraniTipiPrejemnikov();  // Dejansko shranimo Tipe prejemnikov ker že imamo OPOMBA_ID, ki se pridobi po postu
      end;
      // Vpis osebe in èasa premaknjen v data modul BeforePost
      dataOpombe.sqlHISOpomba.Refresh;
      Self.Close;

    except on E: Exception do
        MessageDlg('Napaka pri shranjevanju opombe:' + sLineBreak + E.Message, mtError, [mbOK], 0);
    end;

  end else Self.Close;
end;

procedure TdlgROpombe.cbStroskovnoMestoPropertiesCloseUp(Sender: TObject);
begin
//  if (cbStroskovnoMesto.EditValue <> Null) and (cbStroskovnoMesto.EditValue <> dataOpombe.sqlHISOpombaZA_STRM_ID.Value) then
//  begin
//    if not (dataOpombe.sqlHISOpomba.State in [dsEdit, dsInsert]) then dataOpombe.sqlHISOpomba.Edit;
//    dataOpombe.sqlHISOpombaZA_STRM_ID.Value := cbStroskovnoMesto.EditValue;
//    if dataOpombe.sqlHISOpombaALARM_STATUS.value = 1
//    then chkAlarmAktiven.Checked := True
//    else chkAlarmAktiven.Checked := False;
//  end;
end;

procedure TdlgROpombe.cbStroskovnoMestoPropertiesEditValueChanged(Sender: TObject);
begin
//  if cbStroskovnoMesto.EditValue = Null then
//  begin
////    dataOpombe.sqlHISOpombaZA_STRM_ID.DataType := ft
//    if not (dataOpombe.sqlHISOpomba.State in [dsEdit, dsInsert]) then dataOpombe.sqlHISOpomba.Edit;
//    dataOpombe.sqlHISOpombaZA_STRM_ID.Clear;
//  end;
  if not VarSameValue(cbStroskovnoMesto.EditValue, dataOpombe.sqlHISOpombaZA_STRM_ID.AsVariant) then
  begin
    if not (dataOpombe.sqlHISOpomba.State in [dsEdit, dsInsert]) then
      dataOpombe.sqlHISOpomba.Edit;
    if VarIsNull(cbStroskovnoMesto.EditValue) or VarIsEmpty(cbStroskovnoMesto.EditValue) then
      dataOpombe.sqlHISOpombaZA_STRM_ID.Clear
    else
      dataOpombe.sqlHISOpombaZA_STRM_ID.Value := cbStroskovnoMesto.EditValue;
  end;
end;

procedure TdlgROpombe.cbVirOpombeCloseUp(Sender: TObject);
var v: Variant;
begin
  v := cbVirOpombe.KeyValue;
end;

procedure TdlgROpombe.chkDelovniNalogClick(Sender: TObject);
begin
  PripraviObveznaPolja();
end;

procedure TdlgROpombe.chkPonudbaClick(Sender: TObject);
begin
  PripraviObveznaPolja();
  KontrolaPonudbe();
end;

procedure TdlgROpombe.KontrolaPonudbe();
begin
  if chkPonudba.Checked then
  begin
    DBMOpomba.MaxLength := 100;
    lblOpombaInfo.Caption := '(Max. 100 znakov, trenutno: ' + IntToStr(DBMOpomba.GetTextLen) + '/' + IntToStr(DBMOpomba.MaxLength) + ')';
  end else
  begin
    DBMOpomba.MaxLength := 0;
    lblOpombaInfo.Caption := '';
  end;
end;

procedure TdlgROpombe.clbPrejemniki_newClickCheck(Sender: TObject; AIndex: Integer; APrevState, ANewState: TcxCheckBoxState);
begin
  clbHasChanged := True;
end;

procedure TdlgROpombe.DBMOpombaChange(Sender: TObject);
begin
  KontrolaPonudbe();
end;

procedure TdlgROpombe.edtPrejemnikiAlarmaDblClick(Sender: TObject);
begin
  btnAlarmPrejenikiAdd.Click;
end;

procedure TdlgROpombe.edtPrejemnikiAlarmaPropertiesEditValueChanged(Sender: TObject);
begin
  if edtPrejemnikiAlarma.Text = ''
    then btnAlarmPrejenikiAdd.ImageIndex := 5
    else btnAlarmPrejenikiAdd.ImageIndex := 6;
end;

procedure TdlgROpombe.edtPrejemnikiAlarmaPropertiesTokenDelete(Sender: TObject; const ATokenText: string; AToken: TdxTokenEditToken;
  var AAllow: Boolean);
begin

end;

// PREVERIMO ÈE JE TIP_OPOMBE OZNAÈEN
function TdlgROpombe.ShraniTipiPrejemnikov: Integer;
var
  i, j, cnt: Integer;
begin
// preveri bazo ...
  cnt := 0;
  j := 0;
  for i := 0 to clbPrejemniki_new.Items.Count-1 do
  begin
     j := dataOpombe.UrediPrejemnikTip(clbPrejemniki_new.items[i].Tag, clbPrejemniki_new.items[i].Checked);
     cnt := cnt + j;
  end;
  Result := cnt;
end;

function TdlgROpombe.SteviloSpremembTipiPrejemnikov: Integer;
var
  i, j, cnt: Integer;
begin
// preveri bazo ...
  cnt := 0;
  j := 0;
  for i := 0 to clbPrejemniki_new.Items.Count-1 do
  begin
     j := dataOpombe.SteviloSpremembPrejemnikTip(clbPrejemniki_new.items[i].Tag, clbPrejemniki_new.items[i].Checked);
     cnt := cnt + j;
  end;
  Result := cnt;
end;

procedure TdlgROpombe.FormClose(Sender: TObject; var Action:
    TCloseAction);
begin
//  dmROpomba.sqlHISOpomba.Refresh;
end;

procedure TdlgROpombe.FormCloseQuery(Sender: TObject; var CanClose:
    Boolean);
begin
  if Assigned(dataOpombe) and (dataOpombe.sqlHISOpomba.State in [dsInsert, dsEdit]) then
    dataOpombe.sqlHISOpomba.Cancel;
end;

procedure TdlgROpombe.FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if (Key = VK_RETURN) and (ssCtrl in Shift) then btnShrani.Click;
end;

procedure TdlgROpombe.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #27 then
  begin
    btnPreklici.Click;
  end else
  if Key = #13 then
  begin
    with Sender as TForm do
    begin
      if  (ActiveControl is TDBMemo) then

      else
      if (ActiveControl = btnShrani) then
      begin
        btnShrani.Click;
      end
      else
      if (ActiveControl = btnPreklici) then
      begin
        btnPreklici.Click;
      end
      else
      begin
        Key := #0; { eat enter key }
        Perform(WM_NEXTDLGCTL, 0, 0) { move to next control }
      end;
    end;
  end;

end;

procedure TdlgROpombe.FormShow(Sender: TObject);
var
  i: Integer;
  tmp: string;
begin
  // Vse komponente na formi priklopimo na lokalni dataset
  cbVirOpombe.DataSource := dataOpombe.dsHISOpomba;
  cbVirOpombe.ListSource := dataOpombe.dsVir;
  cbVirOpombe.KeyValue := dataOpombe.GetPrivzetiIzvorInsert;
  if dataOpombe.OpombaParams.DovoliDodajanjeZaRazlicneIzvore
  then cbVirOpombe.Enabled := True
  else cbVirOpombe.Enabled := False;


//  cbStroskovnoMesto.DataSource := dataOpombe.dsHISOpomba;
//  cbStroskovnoMesto.ListSource := dataOpombe.dsSTRM;
  tv_naborObrati.DataController.DataSource := dataOpombe.dsSTRM;
  dtVeljavnostOd.DataSource := dataOpombe.dsHISOpomba;
  dtVeljavnostDo.DataSource := dataOpombe.dsHISOpomba;
  edKolicina.DataSource := dataOpombe.dsHISOpomba;
  edCena.DataSource := dataOpombe.dsHISOpomba;
  dtDatumAlarma.DataSource := dataOpombe.dsHISOpomba;
  chkAlarmAktiven.DataSource := dataOpombe.dsHISOpomba;
  edtPrejemnikiAlarma.DataBinding.DataSource := dataOpombe.dsHISOpomba;
  chkReadOnly.DataSource := dataOpombe.dsHISOpomba;
  DBMOpomba.DataSource := dataOpombe.dsHISOpomba;
  chkDelovniNalog.DataSource := dataOpombe.dsHISOpomba;
  chkPonudba.DataSource := dataOpombe.dsHISOpomba;

  // Napolnimo combo z viri
  if Assigned(dataOpombe.TOpombeInputIDsList) and (dataOpombe.TOpombeInputIDsList.Count > 0) then
  begin
    dataOpombe.sqlVir.Close;
    for i := 0 to dataOpombe.TOpombeInputIDsList.Count - 1 do
    begin
      if tmp <> '' then tmp := tmp + ',';
      tmp := tmp + IntToStr(dataOpombe.TOpombeInputIDsList[i].IzvorOpombe);
    end;
    dataOpombe.sqlVir.SQL.Text := 'SELECT * FROM HIS_IZVOR_OPOMBE WHERE IZVOR_ID IN (' + tmp + ')';
    dataOpombe.sqlVir.Open();
    pnlVir.Visible := True;
  end else pnlVir.Visible := False;

  dataOpombe.sqlKombinacijeOpombeTipi.Close;
  dataOpombe.sqlKombinacijeOpombeTipi.Open;
  //NAPOLNIMO TABELO Z VSEMI MOŽNIMI TIPI, KI JIH LAHKO DOLOÈIMO
  NapolniCLBTipe;
  clbHasChanged := False;

  //doloèanje statusa alarma - roèno ker je lahko null
  if dataOpombe.sqlHISOpombaALARM_STATUS.value = 1
    then chkAlarmAktiven.Checked := True
    else chkAlarmAktiven.Checked := False;

  // Napolnimo combobox z stroškovnimi mesti
  dataOpombe.PripraviSTRM_CentralnoUpravljanje(dataOpombe.OpombaParams.STRM_SamoDoloceneDestinacije,
                                               dataOpombe.OpombaParams.STRM_RecepZdravParameter,
                                               dataOpombe.OpombaParams.STRM_TekociObrat);

//  cbStroskovnoMesto.EditValue := dataOpombe.sqlHISOpombaZA_STRM_ID.Value;
  cbStroskovnoMesto.EditValue := dataOpombe.sqlHISOpombaZA_STRM_ID.AsVariant;
  // Vidnost panelov z informacijami o vnosu
  if dataOpombe.sqlHISOpomba.State in [dsInsert]
    then pnlInfo.Visible := False
  else
  begin
    pnlInfoVnos.Visible := True;
    lblCasVnosa.Caption := FormatDateTime(System.SysUtils.FormatSettings.ShortDateFormat + ' ' + System.SysUtils.FormatSettings.ShortTimeFormat, dataOpombe.sqlHISOpombaDATUM_VPISA.AsDateTime);
    if dataOpombe.sqlHISOpombaNAZIV_OSEBA.Value <> '' then lblCasVnosa.Caption := lblCasVnosa.Caption + ' (' + dataOpombe.sqlHISOpombaNAZIV_OSEBA.Value + ')';

    if (dataOpombe.sqlHISOpombaDATUM_SPREMEMBE.Value <> Null) and (dataOpombe.sqlHISOpombaDATUM_SPREMEMBE.Value <> EncodeDate(1899,12,30)) then
    begin
      lblCasSpremembe.Caption := FormatDateTime(System.SysUtils.FormatSettings.ShortDateFormat + ' ' + System.SysUtils.FormatSettings.ShortTimeFormat, dataOpombe.sqlHISOpombaDATUM_SPREMEMBE.AsDateTime);
      if dataOpombe.sqlHISOpombaSPREMENIL_NAZIV.Value <> '' then lblCasSpremembe.Caption := lblCasSpremembe.Caption + ' (' + dataOpombe.sqlHISOpombaSPREMENIL_NAZIV.Value + ')';
      pnlInfoSprememba.Visible := True;
    end
    else pnlInfoSprememba.Visible := False;
    pnlInfo.Visible := True;
  end;

//  if dataOpombe.sqlHISOpomba.State in [dsEdit] then cbVirOpombe.KeyValue := dataOpombe.GetPrivzetiIzvorInsert;
  // Pripravimo obvezna polja - label oznake in tag na 1 pri obveznih
  PripraviObveznaPolja();
  KontrolaPonudbe();

end;

procedure TdlgROpombe.PripraviObveznaPolja();
begin
  cbStroskovnoMesto.Tag := 0;
  dtVeljavnostOd.Tag := 0;
  dtVeljavnostDo.Tag := 0;
  edCena.Tag := 0;
  edKolicina.Tag := 0;
  if chkDelovniNalog.Checked then
  begin
    cbStroskovnoMesto.Tag := 1;
    dtVeljavnostOd.Tag := 1;
    dtVeljavnostDo.Tag := 1;
  end;
  if chkPonudba.Checked then
  begin
    edCena.Tag := 1;
    edKolicina.Tag := 1;
  end;

  if cbStroskovnoMesto.Tag = 1 then lblStroskovnoMesto.Caption := 'Str. mesto:*' else lblStroskovnoMesto.Caption := 'Str. mesto:';
  if dtVeljavnostOd.Tag = 1 then lblVeljavnostOd.Caption := 'Veljavnost od:*' else lblVeljavnostOd.Caption := 'Veljavnost od:';
  if dtVeljavnostDo.Tag = 1 then lblVeljavnostDo.Caption := 'do*' else lblVeljavnostDo.Caption := 'do';
  if edCena.Tag = 1 then lblCena.Caption := 'Cena:*' else lblCena.Caption := 'Cena:';
  if edKolicina.Tag = 1 then lblKolicina.Caption := 'Kolièina:*' else lblKolicina.Caption := 'Kolièina:';
end;

Procedure TdlgROpombe.NapolniCLBTipe;
var cbItem: TcxCheckListBoxItem;
begin
  dataOpombe.sqlOpombeTipi.close;
  dataOpombe.sqlOpombeTipi.open;

  if not dataOpombe.sqlkombinacijeOpombeTipi.active then
    dataOpombe.sqlkombinacijeOpombeTipi.active:=true;

  clbPrejemniki_new.Items.Clear;
  //dinamièno napolnimo v checlistbox vse tipe
  dataOpombe.sqlOpombeTipi.First;
  while not dataOpombe.sqlOpombeTipi.Eof do
  begin
    cbItem := clbPrejemniki_new.Items.Add;
    cbItem.Text := dataOpombe.sqlOpombeTipiNAZIV.AsString;
    cbItem.Tag := dataOpombe.sqlOpombeTipiTIP_ID.AsInteger;

    //poberemo iz tabele his_opombe_tip_vr vse obkljukane tipe
    if dataOpombe.sqlkombinacijeOpombeTipi.Locate('TIP_ID',dataOpombe.sqlOpombeTipiTIP_ID.AsInteger,[])
      then cbItem.Checked := True;

    dataOpombe.sqlOpombeTipi.next;
  end;
end;

function TdlgROpombe.BoolToInt(aValue : Boolean) : Integer;
begin
  if aValue then Result := 1 else Result := 0;
end;

end.
