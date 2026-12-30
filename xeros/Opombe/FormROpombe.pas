unit FormROpombe;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.StdCtrls, Vcl.DBCtrls,
  vcl.Wwdbdatetimepicker, Vcl.Buttons, DataROpomba,
  System.ImageList, Vcl.ImgList, System.UITypes, vcl.Wwdbedit, vcl.Wwdotdot,
  vcl.Wwdbcomb, Data.DB, Generics.Collections, dxGDIPlusClasses, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  dxSkinsCore, cxCustomData, cxDataStorage, cxEdit, cxNavigator, cxGridCustomView, cxGridCustomTableView,
  cxGridCustomLayoutView, cxGridCardView, cxClasses, cxGridLevel, cxGrid, cxDBData, cxGridDBCardView, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  cxMemo, cxLabel, cxTextEdit, cxFilter, cxData, dxDateRanges,
  dxScrollbarAnnotations, dxSkinBasic, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkroom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringtime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinTheBezier, dxSkinValentine, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinWXI, dxSkinXmas2008Blue;

type
  TfrmROpombe = class(TForm)
    pnlTest: TPanel;
    pnlCtrlOpombeMain: TPanel;
    pnlOpombeGrid: TPanel;
    pnlOpombeKontrole: TPanel;
    btnOpombe: TButton;
    gpKontrole: TGridPanel;
    DBNavROpomba: TDBNavigator;
    pnlAplikacija: TPanel;
    btnODodaj: TButton;
    btnOUredi: TButton;
    btnOBrisi: TButton;
    ilNaborIkon: TImageList;
    Splitter1: TSplitter;
    pnlTools: TPanel;
    Label1: TLabel;
    edSearch: TEdit;
    gpTools: TGridPanel;
    btSearch: TButton;
    btSearchReset: TButton;
    pnlPrikaziTipOpombe: TPanel;
    grdTipOpombe: TGridPanel;
    Label2: TLabel;
    cmbTipiOpomb: TDBLookupComboBox;
    lblFilterInfo: TLabel;
    edTip: TEdit;
    Label3: TLabel;
    Label4: TLabel;
    edTipID: TEdit;
    edTipID_ID: TEdit;
    pnlPrikaziVir: TPanel;
    grdVirOpombe: TGridPanel;
    Label5: TLabel;
    cbVirOpombe: TDBLookupComboBox;
    pnlButtons: TPanel;
    btnPreklici: TButton;
    grdOpomba_lv: TcxGridLevel;
    grdOpomba: TcxGrid;
    grdOpomba_cv: TcxGridDBCardView;
    grdOpomba_cvGLAVA1: TcxGridDBCardViewRow;
    grdOpomba_cvINFO1: TcxGridDBCardViewRow;
    grdOpomba_cvINFO2: TcxGridDBCardViewRow;
    grdOpomba_cvOPOMBA: TcxGridDBCardViewRow;
    grdOpomba_cvAI: TcxGridDBCardViewRow;
    grdOpomba_cvOPOMBA_CAPTION: TcxGridDBCardViewRow;
    grdOpomba_cvINFO3: TcxGridDBCardViewRow;
    grdOpomba_cvIZVOR_BARVA: TcxGridDBCardViewRow;
    imgLocked: TImage;
    grdOpomba_cvZA_BRANJE: TcxGridDBCardViewRow;
    grdOpomba_cvOSEBA_ID: TcxGridDBCardViewRow;
    sbCondensedView: TSpeedButton;
    pnlMinusDni: TPanel;
    Label6: TLabel;
    edMinusDni: TEdit;
    Label7: TLabel;
    cxStyleRepository1: TcxStyleRepository;
    styleOpombaGlava: TcxStyle;
    grdOpomba_cvINFO4: TcxGridDBCardViewRow;
    grdOpomba_cvSPREMENIL_OSEBA_ID: TcxGridDBCardViewRow;
    procedure btnOBrisiClick(Sender: TObject);
    procedure btnODodajClick(Sender: TObject);
    procedure btnOpombeClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure lblDatumAlarmaDblClick(Sender: TObject);
    procedure pnlCtrlOpombeMainResize(Sender: TObject);
    procedure btSearchResetClick(Sender: TObject);
    procedure btSearchClick(Sender: TObject);
    procedure cmbTipiOpombCloseUp(Sender: TObject);
    procedure cbVirOpombeCloseUp(Sender: TObject);
    procedure FormCreate(Sender: TObject); overload;
    procedure btnPrekliciClick(Sender: TObject);
    procedure grdOpomba_cvFocusedRecordChanged(Sender: TcxCustomGridTableView; APrevFocusedRecord, AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure grdOpomba_cvDblClick(Sender: TObject);
    procedure grdOpomba_cvCustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure sbCondensedViewClick(Sender: TObject);
    procedure edMinusDniExit(Sender: TObject);
    procedure pnlCtrlOpombeMainEnter(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
  private
    procedure TEST_NaloziOpombe;
    procedure LoadForm(pDovoliUrejanje: Boolean; pDovoliUrejanjeVseh: Boolean; pDovoliBrisanje: Boolean; pContainer: TPanel);
    procedure LoadOpombe;
    function AlowEditOpomba(): Boolean;
    function AlowDeleteOpomba(): Boolean;
    function ListaTipovOpomb(Str: string): TStringList;
    procedure NapolniComboViriOpomb();
    procedure NapolniComboTipiOpomb;
    function PripraviParametreInPogled(pNastavitve: TOpombeParameters): Boolean;
    function VrniSteviloParametrov(): Integer;
    procedure PrikazCondensedView;
    function AreTOpombeInputIDsListCurrentPreviousEqual(): Boolean;
    procedure TOpombeInputIDsListBackup();
    procedure ZberiVseKontrole(aControl: TControl; aLevel: integer = 0);
    procedure EnableDisableKontroleTabStop(aControl: TControl; aEnabled: Boolean);
    { Private declarations }
    var dataOpombe: TdmROpombe;
        statusAlowEditForm: Boolean;
        areNewIDs: Boolean;
        opombeControlList: TStringList;
        parentControl: TControl;
  public
    { Public declarations }
    procedure TOpombeInputIDsListAdd(pIzvor: Integer; pID: Integer; pID1: Integer);
    procedure TOpombeInputIDsListClear();
    procedure NaloziOpombe(pNastavitve: TOpombeParameters; pContainer: TPanel); overload;
    procedure NaloziOpombe(pIzvor: Integer; pID: Integer; pID1: Integer; pNastavitve: TOpombeParameters; pContainer: TPanel); overload;
    procedure OsveziOpombe(pNastavitve: TOpombeParameters); overload;
    procedure OsveziOpombe(pIzvor: Integer; pID: Integer; pID1: Integer; pNastavitve: TOpombeParameters); overload;
    procedure OsveziOpombe; overload;
    procedure EnableDisableKontrole(pEnabled: Boolean);
    procedure BrisanjeVsehOpomb(pIzvor: Integer; pID: Integer; pID1: Integer);
    procedure KopirajOpombo(pOpombaAI: Integer; pID: Integer; pID1: Integer);
  end;

//  type
//    TcxViewInfoAcess = class(TcxGridTableDataCellViewInfo);
//    TcxPainterAccess = class(TcxGridTableDataCellPainter);

var
  frmROpombe: TfrmROpombe;

implementation

uses DialogROpombe, Appglob;
{$R *.dfm}

const
  normalHeight: Integer = 187;
  condensedHeight: Integer = 133;

procedure TfrmROpombe.TOpombeInputIDsListAdd(pIzvor: Integer; pID: Integer; pID1: Integer);
var IDs: TOpombeInputIDs;
begin
  // Èe še objekt ne obstaja ga kreiramo
  if not Assigned(dataOpombe.TOpombeInputIDsList)
    then dataOpombe.TOpombeInputIDsList := TList<TOpombeInputIDs>.Create;

  //IDs := TOpombeInputIDs.Create;
  IDs.IzvorOpombe := pIzvor;
  IDs.ID := pID;
  IDs.ID1 := pID1;
  dataOpombe.TOpombeInputIDsList.Add(IDs);

end;

procedure TfrmROpombe.TOpombeInputIDsListClear();
begin
  if (Assigned(dataOpombe.TOpombeInputIDsList)) and (dataOpombe.TOpombeInputIDsList.Count > 0)
  then dataOpombe.TOpombeInputIDsList.Clear;
end;

function TfrmROpombe.AreTOpombeInputIDsListCurrentPreviousEqual(): Boolean;
var
  i: Integer;
  currIDs, prevIDs: TOpombeInputIDs;
begin
  if (dataOpombe.TOpombeInputIDsList = nil) or (dataOpombe.TOpombeInputIDsListPrevious = nil) then
    Exit(dataOpombe.TOpombeInputIDsList = dataOpombe.TOpombeInputIDsListPrevious);

  if dataOpombe.TOpombeInputIDsList.Count <> dataOpombe.TOpombeInputIDsListPrevious.Count then
    Exit(False);

  for i := 0 to dataOpombe.TOpombeInputIDsList.Count - 1 do
  begin
    currIDs := dataOpombe.TOpombeInputIDsList[i];
    prevIDs := dataOpombe.TOpombeInputIDsListPrevious[i];
    if (currIDs.IzvorOpombe <> prevIDs.IzvorOpombe) or
       (currIDs.ID <> prevIDs.ID) or
       (currIDs.ID1 <> prevIDs.ID1) then
      Exit(False);
  end;

  Result := True;
end;

procedure TfrmROpombe.TOpombeInputIDsListBackup();
var
  i: Integer;
begin
  if Assigned(dataOpombe.TOpombeInputIDsList) then
  begin
    if not Assigned(dataOpombe.TOpombeInputIDsListPrevious)
      then dataOpombe.TOpombeInputIDsListPrevious := TList<TOpombeInputIDs>.Create
      else dataOpombe.TOpombeInputIDsListPrevious.Clear;

    for i := 0 to dataOpombe.TOpombeInputIDsList.Count - 1 do
    begin
      dataOpombe.TOpombeInputIDsListPrevious.Add(dataOpombe.TOpombeInputIDsList[i]);
    end;
  end;
end;

procedure TfrmROpombe.btnOBrisiClick(Sender: TObject);
var alowEdit: Boolean;
begin
  if MessageDlg('Ali ste preprièani da želite izbrisati izbrano opombo?',
    mtConfirmation, [mbYes, mbNo], 0, mbYes) = mrYes then
  begin
//    dataOpombe.sqlHISOpomba.Delete;
    // Ne brišemo ampak samo deaktiviramo - ZL (Klemen) - 12.3.2020
    dataOpombe.sqlHISOpomba.Edit;
    dataOpombe.sqlHISOpombaV_UPORABI.Value := 0;
    dataOpombe.sqlHISOpomba.Post;

    dataOpombe.sqlHISOpomba.Close;
    dataOpombe.sqlHISOpomba.Open;

    // Èe ni veè zapisov opomb ne disable gumbov za urejanje/brisanje
    if (dataOpombe.sqlHISOpomba.RecordCount = 0) then
    begin
      alowEdit := False;
//      btnOUredi.Enabled := alowEdit;
//      btnOBrisi.Enabled := alowEdit;
      btnOUredi.Enabled := alowEdit and dataOpombe.OpombaParams.Dovoljenje_Urejanje;
      btnOBrisi.Enabled := alowEdit and dataOpombe.OpombaParams.Dovoljenje_Brisanje;
      // Kontrole, na gridu za hitro urejanje
      grdOpomba_cvOPOMBA.Properties.ReadOnly := not alowEdit;
    end;
  end;
end;

procedure TfrmROpombe.TEST_NaloziOpombe;
var
  opombeParams : TOpombeParameters;
  tipiOpomb: TStringList;
  IDs: TOpombeInputIDs;
begin

// TEST Rezervacija
  TOpombeInputIDsListClear();
//  TOpombeInputIDsListAdd(StrToInt(edTip.Text), StrToInt(edTipID.Text), StrToInt(edTipID_ID.Text));
//  TOpombeInputIDsListAdd(2, 744, 0);
//  TOpombeInputIDsListAdd(1, 1678, 0);

  TOpombeInputIDsListAdd(3, 366532, 0);
  TOpombeInputIDsListAdd(2, 638, 0);
  TOpombeInputIDsListAdd(6, 366443, 1);

//    TOpombeInputIDsListAdd(1, 999999, 0);

    // Parametri
    opombeParams.InicijalizacijaParametrov;
    opombeParams.LocenTabStopZaOpombe := True;  //Ta parameter bo tu ignoriran, ker opomb ne vdelamo v panel ampak samostojno okno
    opombeParams.PrivzetiIzvorZaDodajanje := 3;
    opombeParams.DovoliDodajanjeZaRazlicneIzvore := False;

    opombeParams.Dovoljenje_Urejanje := True;  // Ali ima upobnik dovoljenje za urejanje opombe - prioriteta
    opombeParams.Dovoljenje_Brisanje := True;
    opombeParams.Dovoljenje_UrejanjeVseh := False;
    opombeParams.Dovoljenje_TekocaOseba := 9995;

    opombeParams.Pogled_FilterPoIzvoru := True;
    opombeParams.Pogled_FilterPoTipu := True;
    opombeParams.Pogled_DatumVnosaDanesMinusDni := False;
    opombeParams.Pogled_DatumVnosaDanesMinusDniStevilo := 600;
    opombeParams.Pogled_OmogociZgoscenPogled := False;
    opombeParams.Pogled_ZgoscenPogledPrivzeto := True;


  if PripraviParametreInPogled(opombeParams) then LoadOpombe;


end;


procedure TfrmROpombe.btnODodajClick(Sender: TObject);
begin
  if not Assigned(dlgROpombe)
  then Application.CreateForm(TdlgROpombe, dlgROpombe);

  dlgROpombe.SetDataOpomba(dataOpombe);
  if TComponent(Sender).tag = 0 then
  begin
    dataOpombe.sqlHISOpomba.Insert;
    dlgROpombe.Caption := 'Vnos opombe';

  end else if TComponent(sender).tag = 1 then
  begin
    dlgROpombe.Caption := 'Spreminjanje opombe ' + dataOpombe.sqlHISOpombaNAZIV_IZVOR.AsString + ' (' + dataOpombe.sqlHISOpombaAI.AsString + ')';
  end;
  dlgROpombe.ShowModal;
end;

procedure TfrmROpombe.btnOpombeClick(Sender: TObject);
begin

  TEST_NaloziOpombe;
//  pnlCtrlOpombeMain.Visible := true;

end;

procedure TfrmROpombe.btnPrekliciClick(Sender: TObject);
begin
  Self.Close;
end;

procedure TfrmROpombe.btSearchClick(Sender: TObject);
begin
  LoadOpombe;
  lblFilterInfo.Caption := '(Filtrirano)';
end;

procedure TfrmROpombe.btSearchResetClick(Sender: TObject);
begin
  dataOpombe.filterOpombaString := '';
  edSearch.Text := '';
  lblFilterInfo.Caption := '';
  LoadOpombe();
end;

procedure TfrmROpombe.cbVirOpombeCloseUp(Sender: TObject);
begin
  dataOpombe.SetPrivzetiIzvorView(cbVirOpombe.KeyValue);
  LoadOpombe();
end;

procedure TfrmROpombe.cmbTipiOpombCloseUp(Sender: TObject);
begin
  dataOpombe.SetPrivzetiTip(cmbTipiOpomb.KeyValue);
  LoadOpombe();
end;

procedure TfrmROpombe.edMinusDniExit(Sender: TObject);
begin
  LoadOpombe;
end;

function TfrmROpombe.AlowEditOpomba(): Boolean;
//var ponudbaEdit: boolean;
begin

//  if (dataOpombe.sqlHISOpomba.FieldByName('PONUDBA').AsInteger = 1) and
//     (Length(dataOpombe.sqlHISOpomba.FieldByName('OPOMBA').AsWideString) > 100)
//    then ponudbaEdit := False
//    else ponudbaEdit := True;

  // Opombo lahko urejajo samo èe:
  // - èe forma ni od zunaj disablana (statusAlowEditForm)
  // - obstaja kaka opomba - kontrola se dela na zaèetrku procedure
  // - tisti, ki imajo dovoljenje za urejanje opomb
  // - tisti, ki imajo dovoljenje za urejanje vseh opomb
  // - ki so jo vnesli (èe ima nastavitev ReadOnly)
  // - vsi èe opomba ni nastavljna na ReadOnly
  // - tisti, ki so jo na zadnje spreminali - ZL (Klemen) - 4.5.2021
  // - ima manj kot 100 znakov èe gre za ponudbo - ZL -24.1.2023
    Result := statusAlowEditForm and
              (dataOpombe.sqlHISOpomba.RecordCount > 0) and
              (dataOpombe.OpombaParams.Dovoljenje_Urejanje) and

              (dataOpombe.OpombaParams.Dovoljenje_UrejanjeVseh or
                (dataOpombe.sqlHISOpomba.FieldByName('ZA_BRANJE').AsInteger = 0) or
                ((dataOpombe.sqlHISOpomba.FieldByName('ZA_BRANJE').AsInteger = 1) and (   (dataOpombe.sqlHISOpomba.FieldByName('OSEBA_ID').AsInteger = dataOpombe.OpombaParams.Dovoljenje_TekocaOseba)
                                                                                       or (dataOpombe.sqlHISOpomba.FieldByName('SPREMENIL_OSEBA_ID').AsInteger = dataOpombe.OpombaParams.Dovoljenje_TekocaOseba))));
//              ponudbaEdit;
end;

function TfrmROpombe.AlowDeleteOpomba(): Boolean;
begin
  // Zbiše lahko samo:
  // - èe forma ni od zunaj disablana (statusAlowEditForm)
  // - obstaja kaka opomba
  // - tisti, ki imajo dovoljenje za urejanje vseh opomb
  // - tisti, ki so jo vnesli (svoje opombe lahko vedno briše, tudi èe nima dovoljenja za brisanje a ima dovoljenje za edit)
  // - èe ima dovoljenje za brisanje potem lahko izbriše tuje opombe, ki niso readonly
            // Obvezni pogoji
  Result := statusAlowEditForm and
            (dataOpombe.sqlHISOpomba.RecordCount > 0) and

            // ALI pogoji
            ((dataOpombe.OpombaParams.Dovoljenje_UrejanjeVseh) or
             ((dataOpombe.sqlHISOpomba.FieldByName('OSEBA_ID').AsInteger = dataOpombe.OpombaParams.Dovoljenje_TekocaOseba) and dataOpombe.OpombaParams.Dovoljenje_Urejanje) or
             (dataOpombe.OpombaParams.Dovoljenje_Brisanje and (dataOpombe.sqlHISOpomba.FieldByName('ZA_BRANJE').AsInteger = 0)));
end;

procedure TfrmROpombe.ZberiVseKontrole(aControl: TControl; aLevel: integer = 0);
var i: integer;
begin
  inc (aLevel);
  if (aLevel > 1) and
     ((aControl.ClassName = 'TButton') or
      (aControl.ClassName = 'TEdit') or
      (aControl.ClassName = 'TDBLookupComboBox') or
      (aControl.ClassName = 'TDBNavigator') or
      (aControl.ClassName = 'TcxGrid'))
  then opombeControlList.Add(aControl.Name);

  // process child objects such as a button on a panel
  // only TWinControls (such as TPanels and TFrame)
  // have child controls
   if aControl is TWinControl then
   begin
      for i := 0 to (aControl as TWinControl).ControlCount - 1 do
      begin
         ZberiVseKontrole((aControl as TWinControl).Controls[i], aLevel);
      end;
   end;
end;

procedure TfrmROpombe.EnableDisableKontroleTabStop(aControl: TControl; aEnabled: Boolean);
var i: integer;
begin
  if (aControl.ClassName = 'TButton') then (aControl as TButton).TabStop := aEnabled;
  if (aControl.ClassName = 'TEdit') then (aControl as TEdit).TabStop := aEnabled;
  if (aControl.ClassName = 'TDBLookupComboBox') then (aControl as TDBLookupComboBox).TabStop := aEnabled;
  if (aControl.ClassName = 'TDBNavigator') then (aControl as TDBNavigator).TabStop := aEnabled;
  if (aControl.ClassName = 'TcxGrid') then (aControl as TcxGrid).TabStop := aEnabled;

  // process child objects such as a button on a panel
  // only TWinControls (such as TPanels and TFrame)
  // have child controls
   if aControl is TWinControl then
   begin
      for i := 0 to (aControl as TWinControl).ControlCount - 1 do
      begin
         EnableDisableKontroleTabStop((aControl as TWinControl).Controls[i], aEnabled);
      end;
   end;
end;

procedure TfrmROpombe.FormCreate(Sender: TObject);
var i: Integer;
begin
//  grdOpomba_cv.DataController.DataSource := nil;
  // Naredimo svojo instanco Datamodula, da se podatki ne mešajo med seboj èe odpremo opombe v veèih oknih hkrati
  // variabla dataOpombe mora biti definirana kot privatna
  dataOpombe := TdmROpombe.Create(Self);
  // Vsem komponentam priredimo lastno instanco
//  DBCtrlGDROpomba.DataSource := dataOpombe.dsHISOpomba;
  grdOpomba_cv.DataController.DataSource := dataOpombe.dsHISOpomba;
  DBNavROpomba.DataSource :=  dataOpombe.dsHISOpomba;
  cbVirOpombe.ListSource := dataOpombe.dsVirAll;
  cmbTipiOpomb.ListSource := dataOpombe.dsSelectedOpombeTipiAll;
//  memOpomba.DataSource := dataOpombe.dsHISOpomba;
  statusAlowEditForm := True;

  // Kreiramo okno za izbiro osebja
//  if not Assigned(DialogRONabor) then

  areNewIDs := True;
end;

procedure TfrmROpombe.FormDestroy(Sender: TObject);
begin
  FreeAndNil(opombeControlList);
end;

procedure TfrmROpombe.FormKeyDown(Sender: TObject; var Key: Word; Shift:
    TShiftState);
begin
  if edSearch.Focused then
  begin
    if Key = VK_RETURN then
    begin
      if Trim(edSearch.Text) <> '' then
        btSearch.Click
      else if dataOpombe.filterOpombaString <> '' then
        btSearchReset.Click;
    end
    else if (Key = VK_ESCAPE) and ((edSearch.Text <> '') or (dataOpombe.filterOpombaString <> '')) then
    begin
      btSearchReset.Click;
    end;
  end
  else if (edMinusDni.Focused) and (Key = VK_RETURN) then
  begin
    LoadOpombe;
    edMinusDni.SetFocus;
    edMinusDni.SelectAll;
  end;
end;

procedure TfrmROpombe.grdOpomba_cvCustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
  var ADone: Boolean);
var
  recId: Integer;
  virBarva: Variant;
begin
  if AViewInfo.Item.Name = 'grdOpomba_cvGLAVA1' then
  begin
    recId := AViewInfo.GridRecord.RecordIndex;

    // Tekst zamaknemo za širino ikonce glede na celico
    TcxCustomTextEditViewInfo(AViewInfo.EditViewInfo).TextRect.Left := TcxCustomTextEditViewInfo(AViewInfo.EditViewInfo).Left + 24;
    ACanvas.FillRect(AViewInfo.Bounds, RootLookAndFeel.Painter.DefaultSelectionColor);
    ACanvas.Font.Color := RootLookAndFeel.Painter.DefaultSelectionTextColor;

    // Text v celici
    ACanvas.DrawText(AViewInfo.Text, TcxCustomTextEditViewInfo(AViewInfo.EditViewInfo).TextRect, cxAlignLeft or cxAlignVCenter);

    virBarva := grdOpomba_cv.DataController.Values[recId, grdOpomba_cvIZVOR_BARVA.Index];
    if VarIsNull(virBarva) then virBarva := clWebCornFlowerBlue;

    // Barvni krogec
    ACanvas.Pen.Color := virBarva;
    ACanvas.Pen.Width := 1;
    ACanvas.Brush.Color := virBarva;
    ACanvas.Brush.Style := bsSolid;
    ACanvas.Ellipse(5,
                    TcxCustomTextEditViewInfo(AViewInfo.EditViewInfo).TextRect.Top - 1,
                    22,
                    TcxCustomTextEditViewInfo(AViewInfo.EditViewInfo).TextRect.Top - 1 + 17);

    // Kljuèavnica èe ne sme urejat
    if not (statusAlowEditForm and
            dataOpombe.OpombaParams.Dovoljenje_Urejanje and
            (dataOpombe.OpombaParams.Dovoljenje_UrejanjeVseh or
             (grdOpomba_cv.DataController.Values[recId, grdOpomba_cvZA_BRANJE.Index] = 0) or
             ((grdOpomba_cv.DataController.Values[recId, grdOpomba_cvZA_BRANJE.Index] = 1) and
              ((grdOpomba_cv.DataController.Values[recId, grdOpomba_cvOSEBA_ID.Index] = dataOpombe.OpombaParams.Dovoljenje_TekocaOseba) or
               (grdOpomba_cv.DataController.Values[recId, grdOpomba_cvSPREMENIL_OSEBA_ID.Index] = dataOpombe.OpombaParams.Dovoljenje_TekocaOseba)))))
    then ACanvas.Draw(5, TcxCustomTextEditViewInfo(AViewInfo.EditViewInfo).TextRect.Top, imgLocked.Picture.Graphic);


    ADone := True;
  end;
end;

procedure TfrmROpombe.grdOpomba_cvDblClick(Sender: TObject);
begin
  if btnOUredi.Enabled then btnOUredi.Click;
end;

procedure TfrmROpombe.grdOpomba_cvFocusedRecordChanged(Sender: TcxCustomGridTableView; APrevFocusedRecord, AFocusedRecord: TcxCustomGridRecord;
  ANewItemRecordFocusingChanged: Boolean);
var
  alowEdit, ponudbaEdit: Boolean;
begin
  alowEdit := AlowEditOpomba();
  btnOUredi.Enabled := alowEdit; // and dataOpombe.OpombaParams.Dovoljenje_Urejanje;
  btnOBrisi.Enabled := AlowDeleteOpomba; // and dataOpombe.OpombaParams.Dovoljenje_Brisanje;
  // Kontrole, na gridu za hitro urejanje
  grdOpomba_cvOPOMBA.Properties.ReadOnly := not alowEdit;

  // Za ponudbo lahko vnese samo 100 znakov
  if (dataOpombe.sqlHISOpomba.FieldByName('PONUDBA').AsInteger = 1)
    then TcxMemoProperties(grdOpomba_cvOPOMBA.Properties).MaxLength := 100
    else TcxMemoProperties(grdOpomba_cvOPOMBA.Properties).MaxLength := 0;

//  if grdOpomba_cv.DataController.Values[AFocusedRecord.RecordIndex, grdOpomba_cvINFO1.Index] = Null
//  then grdOpomba_cvINFO1.Visible := False
//  else grdOpomba_cvINFO1.Visible := True;
end;

procedure TfrmROpombe.lblDatumAlarmaDblClick(Sender: TObject);
begin
  if btnOUredi.Enabled then btnOUredi.Click;
end;

procedure TfrmROpombe.NaloziOpombe(pNastavitve: TOpombeParameters; pContainer: TPanel);
begin
  if PripraviParametreInPogled(pNastavitve) then
  begin
//    if VrniSteviloParametrov > 1 then dataOpombe.SetPrivzetiIzvorView(0)
//    else
//    begin
//      dataOpombe.SetPrivzetiIzvorView(dataOpombe.TOpombeInputIDsList[0].IzvorOpombe);
//    end;

    LoadOpombe;
    // Naložimo formo z opombami
    LoadForm(dataOpombe.OpombaParams.Dovoljenje_Urejanje,
             dataOpombe.OpombaParams.Dovoljenje_UrejanjeVseh,
             dataOpombe.OpombaParams.Dovoljenje_Brisanje,
             pContainer);
    if pContainer <> nil then
    begin
      // Pridobimo listo vseh komponent na opombah, da jim lahko potem nastavimo tabstop
      if Assigned(opombeControlList)
        then opombeControlList.Clear
        else opombeControlList := TStringList.Create;
      ZberiVseKontrole(Self.pnlCtrlOpombeMain, 0);
    end;
  end;
end;

procedure TfrmROpombe.OsveziOpombe(pNastavitve: TOpombeParameters);
begin
  if PripraviParametreInPogled(pNastavitve) then
    LoadOpombe;
end;

function TfrmROpombe.PripraviParametreInPogled(pNastavitve: TOpombeParameters): Boolean;
var
  opombeParams: TOpombeParameters;
  i: Integer;
  flg: Boolean;
begin
  // Priprava vhodnih parametrov
  with opombeParams do
  begin
    PrivzetiIzvorZaDodajanje := pNastavitve.PrivzetiIzvorZaDodajanje;
    DovoliDodajanjeZaRazlicneIzvore := pNastavitve.DovoliDodajanjeZaRazlicneIzvore;
    LocenTabStopZaOpombe := pNastavitve.LocenTabStopZaOpombe;

    // Dovoljenja
    Dovoljenje_Urejanje := pNastavitve.Dovoljenje_Urejanje;
    // Ali ima upobnik dovoljenje za urejanje opombe - prioriteta
    Dovoljenje_Brisanje := pNastavitve.Dovoljenje_Brisanje;
    Dovoljenje_UrejanjeVseh := pNastavitve.Dovoljenje_UrejanjeVseh;
    Dovoljenje_TekocaOseba := pNastavitve.Dovoljenje_TekocaOseba;
    Dovoljenje_FunkcijaPrejemnikaAlarma := pNastavitve.Dovoljenje_FunkcijaPrejemnikaAlarma;
    // Parametri za pogled na formi
    Pogled_FilterPoIzvoru := pNastavitve.Pogled_FilterPoIzvoru;
    Pogled_FilterPoIzvoruPrivzeto := pNastavitve.Pogled_FilterPoIzvoruPrivzeto;
    Pogled_FilterPoTipu := pNastavitve.Pogled_FilterPoTipu;
    Pogled_FilterPoTipuPrivzeto := pNastavitve.Pogled_FilterPoTipuPrivzeto;
    Pogled_OmogociZgoscenPogled := pNastavitve.Pogled_OmogociZgoscenPogled;
//    if pNastavitve.Pogled_OmogociZgoscenPogled then
      Pogled_ZgoscenPogledPrivzeto := pNastavitve.Pogled_ZgoscenPogledPrivzeto;
//    else
//      Pogled_ZgoscenPogledPrivzeto := False;
    Pogled_DatumVnosaDanesMinusDni := pNastavitve.Pogled_DatumVnosaDanesMinusDni;
    Pogled_DatumVnosaDanesMinusDniStevilo := pNastavitve.Pogled_DatumVnosaDanesMinusDniStevilo;
    // Parametri za stroškovno mesto
    STRM_SamoDoloceneDestinacije := pNastavitve.STRM_SamoDoloceneDestinacije;
    STRM_RecepZdravParameter := pNastavitve.STRM_RecepZdravParameter;
    STRM_TekociObrat := pNastavitve.STRM_TekociObrat;

    // Parametri iz ini nastavitev
    Kontrola_firma := pNastavitve.Kontrola_firma;
    Firma_obrat := pNastavitve.Firma_obrat;
  end;
  dataOpombe.SetOpombeParameters(opombeParams);

  //KONTROLE IMPLEMENTACIJE
  Result := False;
  // Ali imamo definiran kak vir
  if dataOpombe.TOpombeInputIDsList.Count = 0 then
  begin
    ShowMessage('Napaka pri implementaciji!' + sLineBreak + sLineBreak + 'Noben vir ni izbran.');
    pnlCtrlOpombeMain.Visible := False;
    Exit;
  end;

  // Èe je vnešen privzeti izvor in ga ni na seznamu
  if dataOpombe.OpombaParams.PrivzetiIzvorZaDodajanje > 0 then
  begin
    flg := False;
    for i := 0 to dataOpombe.TOpombeInputIDsList.Count - 1 do
    begin
      if dataOpombe.TOpombeInputIDsList[i].IzvorOpombe = dataOpombe.OpombaParams.PrivzetiIzvorZaDodajanje then
      begin
        flg := True;
        Break;
      end;
    end;
    if not flg then
    begin
      ShowMessage('Napaka pri implementaciji!' + sLineBreak + sLineBreak + 'S parametrom vnešeni privzeti vir ni na seznamu.');
      pnlCtrlOpombeMain.Visible := False;
      Exit;
    end;
  end;

  // Preverimo, èe so se spremenili vhodni ID-ji
  areNewIDs := not AreTOpombeInputIDsListCurrentPreviousEqual();
  // Èe so se potem ji zapišemo kot zadnji uporabljeni ID-ji
  if areNewIDs then TOpombeInputIDsListBackup;

  pnlCtrlOpombeMain.Visible := True;

//  dataOpombe.filterOpombaString := '';
  // Filtriranje
  edSearch.Text := '';
  dataOpombe.filterOpombaString := edSearch.Text;

  // Skrèen/razširjen pogled
//  if not dataOpombe.OpombaParams.Pogled_OmogociZgoscenPogled then
//    dataOpombe.OpombaParams.Pogled_ZgoscenPogledPrivzeto := False;
  sbCondensedView.Down := dataOpombe.OpombaParams.Pogled_ZgoscenPogledPrivzeto;
  sbCondensedView.Visible := dataOpombe.OpombaParams.Pogled_OmogociZgoscenPogled;
  PrikazCondensedView;

  // Prikaz za - dni za nazaj
  pnlMinusDni.Visible := dataOpombe.OpombaParams.Pogled_DatumVnosaDanesMinusDni;
  if dataOpombe.OpombaParams.Pogled_DatumVnosaDanesMinusDni
    then gpTools.ColumnCollection[5].Value := 90
    else gpTools.ColumnCollection[5].Value := 1;

  edMinusDni.Text := IntToStr(dataOpombe.OpombaParams.Pogled_DatumVnosaDanesMinusDniStevilo);
  dataOpombe.filterDanesMinusDni := StrToIntDef(
    Trim(edMinusDni.Text),
    dataOpombe.OpombaParams.Pogled_DatumVnosaDanesMinusDniStevilo
  );

  // Default Vir za pogled
  if (dataOpombe.OpombaParams.Pogled_FilterPoIzvoru) and (dataOpombe.TOpombeInputIDsList.Count > 1) then    // Combo z viri je viden samo èe imamo veè kot en vir
  begin
    // Zabeležimo KeyValue
    if (cbVirOpombe.KeyValue = Null) or (areNewIDs)
      then i:= dataOpombe.OpombaParams.Pogled_FilterPoIzvoruPrivzeto
      else i:= cbVirOpombe.KeyValue;

    // Osvežimo Combo z viri
    NapolniComboViriOpomb;

    // Nastavimo KeyValue
    dataOpombe.SetPrivzetiIzvorView(i);
    cbVirOpombe.KeyValue := i;

    pnlPrikaziVir.Visible := True;
  end else
  begin
    dataOpombe.SetPrivzetiIzvorView(0);
    pnlPrikaziVir.Visible := False;
  end;

  // Default Vir za vnos
  if dataOpombe.OpombaParams.PrivzetiIzvorZaDodajanje > 0 then
  begin
    // Uporabnik je vnesel parameter
    dataOpombe.SetPrivzetiIzvorInsert(dataOpombe.OpombaParams.PrivzetiIzvorZaDodajanje);
  end else
  begin
    // Uporabnik ni vnesel parametra. Izberemo prvega iz seznama
    dataOpombe.SetPrivzetiIzvorInsert(dataOpombe.TOpombeInputIDsList[0].IzvorOpombe);
  end;

  // Filter po tipu (Prejemniki)
  if dataOpombe.OpombaParams.Pogled_FilterPoTipu then
  begin
    // Zabeležimo KeyValue
    if (cmbTipiOpomb.KeyValue = Null) or (areNewIDs)
      then i := dataOpombe.OpombaParams.Pogled_FilterPoTipuPrivzeto
      else i := cmbTipiOpomb.KeyValue;

    // Osvežimo Combo z tipi
    NapolniComboTipiOpomb;

    // Nastavimo KeyValue
    dataOpombe.SetPrivzetiTip(i);
    cmbTipiOpomb.KeyValue := i;

    pnlPrikaziTipOpombe.Visible := True;

  end else pnlPrikaziTipOpombe.Visible := False;

  Result := True;
end;

procedure TfrmROpombe.sbCondensedViewClick(Sender: TObject);
begin
  PrikazCondensedView;
end;

procedure TfrmROpombe.NaloziOpombe(pIzvor: Integer; pID: Integer; pID1: Integer; pNastavitve: TOpombeParameters; pContainer: TPanel);
begin
  // Input parametre zloži v interne parametre opombe
  // Roèno dodamo
  TOpombeInputIDsListClear;
  TOpombeInputIDsListAdd(pIzvor, pID, pID1);
  //dataOpombe.SetPrivzetiIzvorView(pIzvor);
//  if cbVirOpombe.KeyValue = Null
//    then dataOpombe.SetPrivzetiIzvorView(0)
//    else dataOpombe.SetPrivzetiIzvorView(pIzvor);

  NaloziOpombe(pNastavitve, pContainer);
end;

procedure TfrmROpombe.OsveziOpombe(pIzvor: Integer; pID: Integer; pID1: Integer; pNastavitve: TOpombeParameters);
begin
  // Input parametre zloži v interne parametre opombe
  // Roèno dodamo
  TOpombeInputIDsListClear;
  TOpombeInputIDsListAdd(pIzvor, pID, pID1);
  OsveziOpombe(pNastavitve);
end;

procedure TfrmROpombe.NapolniComboTipiOpomb;
var
  defaultTip: Integer;
begin
  defaultTip := 0;
  dataOpombe.sqlSelectedOpombeTipiAll.Close;
  dataOpombe.sqlSelectedOpombeTipiAll.Open;
  cmbTipiOpomb.KeyValue := defaultTip;
end;


procedure TfrmROpombe.LoadOpombe;
var
  flg: Boolean;
  i: Integer;
  alowEdit: Boolean;
begin
  if dataOpombe.sqlHISOpomba.State in [dsEdit, dsInsert] then dataOpombe.sqlHISOpomba.Post;
  dataOpombe.filterOpombaString := edSearch.Text;

  dataOpombe.filterDanesMinusDni := StrToIntDef(
    Trim(edMinusDni.Text),
    dataOpombe.OpombaParams.Pogled_DatumVnosaDanesMinusDniStevilo
  );

  dataOpombe.sqlHISOpomba.Close;
  dataOpombe.sqlHISOpomba.Open;

  // Od tu dalje so stvari, ki se morajo zgoditi po nalaganju opomb
  if (dataOpombe.OpombaParams.Pogled_OmogociZgoscenPogled) then
  begin
    if (dataOpombe.sqlHISOpomba.RecordCount > 0)
      then sbCondensedView.Enabled := True
      else sbCondensedView.Enabled := False;
  end;

  // Naredimo kontrolo èe ima privzeti vir pravilen id (>0). S Tem prepreèimo, da bi dodali napaèen id.
  flg := False;
  for i := 0 to dataOpombe.TOpombeInputIDsList.Count - 1 do
  begin
    if dataOpombe.TOpombeInputIDsList[i].IzvorOpombe = dataOpombe.OpombaParams.PrivzetiIzvorZaDodajanje then
    begin
      if dataOpombe.TOpombeInputIDsList[i].ID > 0 then
      begin
        if dataOpombe.TOpombeInputIDsList[i].IzvorOpombe = dataOpombe.IZVOR_DOLOCILO then
        begin
          if dataOpombe.TOpombeInputIDsList[i].ID1 > 0 then flg := True;
        end else flg := True;
      end;
      Break;
    end;
  end;
//  EnableDisableKontrole(True);

  // Poskrbimo, da me more urejat èe nima dovoljenja
  if (dataOpombe.sqlHISOpomba.RecordCount > 0) and
     (Assigned(grdOpomba)) and (grdOpomba.Visible) and (grdOpomba.Enabled) then
  begin
    grdOpomba_cv.DataController.SelectRows(0,0);
  end;

  alowEdit := AlowEditOpomba();
  btnOUredi.Enabled := alowEdit; // and dataOpombe.OpombaParams.Dovoljenje_Urejanje;
  btnOBrisi.Enabled := AlowDeleteOpomba; // and dataOpombe.OpombaParams.Dovoljenje_Brisanje;
  // Kontrole, na gridu za hitro urejanje
  grdOpomba_cvOPOMBA.Properties.ReadOnly := not alowEdit;

  if flg = False
    then btnODodaj.Enabled := False
    else btnODodaj.Enabled := dataOpombe.OpombaParams.Dovoljenje_Urejanje;

end;

function TfrmROpombe.VrniSteviloParametrov(): Integer;
begin
  if Assigned(dataOpombe.TOpombeInputIDsList)
    then Result := dataOpombe.TOpombeInputIDsList.Count
    else Result := 0;
end;

procedure TfrmROpombe.LoadForm(pDovoliUrejanje: Boolean; pDovoliUrejanjeVseh: Boolean; pDovoliBrisanje: Boolean; pContainer: TPanel);
begin
  btnODodaj.Enabled := (pDovoliUrejanje or pDovoliUrejanjeVseh);
  btnOUredi.Enabled := (pDovoliUrejanje or pDovoliUrejanjeVseh) and (dataOpombe.sqlHISOpomba.RecordCount > 0);
  btnOBrisi.Enabled := (pDovoliBrisanje or pDovoliUrejanjeVseh) and (dataOpombe.sqlHISOpomba.RecordCount > 0);
  if pContainer <> nil then
  begin
    // Èe je bil pnlCtrlOpombeMain že v tem panelu, ga najprej odklopimo, da ga zanka ne unièi
    if pnlCtrlOpombeMain.Parent = pContainer then
      pnlCtrlOpombeMain.Parent := pnlAplikacija;

    // Najprej poèistimo panel
    while pContainer.ControlCount > 0 do
    begin
      pContainer.Controls[0].Free;
    end;
    // Nato nanj dodamo opombe
    pnlCtrlOpombeMain.Parent := pContainer;
    parentControl := pContainer;
    pnlCtrlOpombeMain.Visible := True;
    pnlButtons.Visible := False;

    EnableDisableKontroleTabStop(pnlCtrlOpombeMain, False);
  end
  else
  begin
    pnlTest.Visible := False;
    Splitter1.Visible := False;
    parentControl := nil;
    pnlCtrlOpombeMain.Parent := pnlAplikacija;
    pnlCtrlOpombeMain.Visible := True;
    pnlCtrlOpombeMain.Align := alClient;
    pnlButtons.Visible := True;

    // TabStop vklopimo PRED ShowModal
    EnableDisableKontroleTabStop(pnlCtrlOpombeMain, True);
    Self.ShowModal;
  end;
end;

procedure TfrmROpombe.EnableDisableKontrole(pEnabled: Boolean);
var alowEdit, alowDelete: Boolean;
begin
  //TODO: dodaj kontrole, èe je:
  // - opomba status readonly
  // - koliko zapisov je na voljo
  statusAlowEditForm := pEnabled;
  alowEdit := AlowEditOpomba();
  alowDelete := AlowDeleteOpomba();
  Self.btnODodaj.Enabled := pEnabled and (dataOpombe.OpombaParams.Dovoljenje_Urejanje or dataOpombe.OpombaParams.Dovoljenje_UrejanjeVseh);
  Self.btnOUredi.Enabled := pEnabled and alowEdit;
  Self.btnOBrisi.Enabled := pEnabled and alowDelete;
  grdOpomba_cvOPOMBA.Properties.ReadOnly := not (pEnabled and alowEdit);
//  grdOpomba_cvOPOMBA.Options.Editing := pEnabled and alowEdit;
end;

procedure TfrmROpombe.pnlCtrlOpombeMainEnter(Sender: TObject);
var
  focusedObjectName: string;
  fnd: Boolean;
  i: Integer;
begin
  if Assigned(Screen.ActiveControl) and Assigned(opombeControlList) and dataOpombe.OpombaParams.LocenTabStopZaOpombe then
  begin
    focusedObjectName := Screen.ActiveControl.Name;
    // Poišèemo, èe je fokusirana kontrola na opombah
    fnd := False;
    for i := 0 to opombeControlList.Count - 1 do
    begin
      if opombeControlList[i] = focusedObjectName then
      begin
        fnd := True;
        Break;
      end;
    end;

    if fnd
      then EnableDisableKontroleTabStop(pnlCtrlOpombeMain, True)
      else EnableDisableKontroleTabStop(pnlCtrlOpombeMain, False);
  end;
end;

procedure TfrmROpombe.pnlCtrlOpombeMainResize(Sender: TObject);
begin
  if pnlCtrlOpombeMain.Width < 450 then
  begin
    btnODodaj.Caption := '';
    btnODodaj.ImageAlignment := iaCenter;
    btnOUredi.Caption := '';
    btnOUredi.ImageAlignment := iaCenter;
    btnOBrisi.Caption := '';
    btnOBrisi.ImageAlignment := iaCenter;
  end else
  begin
    btnODodaj.Caption := 'Dodaj';
    btnODodaj.ImageAlignment := iaLeft;
    btnOUredi.Caption := 'Uredi';
    btnOUredi.ImageAlignment := iaLeft;
    btnOBrisi.Caption := 'Briši';
    btnOBrisi.ImageAlignment := iaLeft;
  end;
end;

function TfrmROpombe.ListaTipovOpomb(Str: string): TStringList;
var
  i: Integer;
  ListOfStrings: TStringList;
begin
  ListOfStrings := TStringList.Create;
  ListOfStrings.Clear;
  ListOfStrings.Delimiter       := ',';
  ListOfStrings.StrictDelimiter := True; // Requires D2006 or newer.
  ListOfStrings.DelimitedText   := Str;
  for i := 0 to ListOfStrings.Count - 1 do
  begin
   ListOfStrings[i] := ListOfStrings[i].Trim;
  end;
  Result := ListOfStrings;
end;

procedure TfrmROpombe.NapolniComboViriOpomb();
var
  i: Integer;
  tmp: string;
begin
  // Napolnimo combo z viri
  dataOpombe.sqlVirAll.Close;
  dataOpombe.sqlVirAll.SQL.Text := 'SELECT 0 AS IZVOR_ID, ''Vsi viri'' AS NAZIV, 0 AS BARVA';
  if not MsSql then dataOpombe.sqlVirAll.SQL.Append(' FROM DUAL');
  if Assigned(dataOpombe.TOpombeInputIDsList) and (dataOpombe.TOpombeInputIDsList.Count > 0) then
  begin
    for i := 0 to dataOpombe.TOpombeInputIDsList.Count - 1 do
    begin
      if tmp <> '' then tmp := tmp + ',';
      tmp := tmp + IntToStr(dataOpombe.TOpombeInputIDsList[i].IzvorOpombe);
    end;
    dataOpombe.sqlVirAll.SQL.Append(' UNION SELECT IZVOR_ID, NAZIV, BARVA FROM HIS_IZVOR_OPOMBE WHERE IZVOR_ID IN (' + tmp + ')');
  end;
  dataOpombe.sqlVirAll.Open();
  // Nastavimo privzeti vir opombe v combu
  cbVirOpombe.KeyValue := dataOpombe.GetPrivzetiIzvorView;
end;

procedure TfrmROpombe.BrisanjeVsehOpomb(pIzvor: Integer; pID: Integer; pID1: Integer);
begin
  dataOpombe.BrisanjeVsehOpomb(pIzvor, pID, pID1);
end;

procedure TfrmROpombe.PrikazCondensedView;
begin
  // sbCondensedView.Down = SKRÈEN POGLED
  grdOpomba_cvINFO1.Visible := False; //not sbCondensedView.Down;  //Trenutno ni vidno oz. uporabljeno
  grdOpomba_cvINFO2.Visible := not sbCondensedView.Down;
  grdOpomba_cvINFO3.Visible := not sbCondensedView.Down;
  grdOpomba_cvINFO4.Visible := sbCondensedView.Down;
  grdOpomba_cvOPOMBA_CAPTION.Visible := not sbCondensedView.Down;
  if sbCondensedView.Down
    then sbCondensedView.Hint := 'Razširi pogled'
    else sbCondensedView.Hint := 'Skrèi pogled';
end;

procedure TfrmROpombe.KopirajOpombo(pOpombaAI: Integer; pID: Integer; pID1: Integer);
begin
  dataOpombe.KopirajOpombo(pOpombaAI, pID, pID1);
end;

procedure TfrmROpombe.OsveziOpombe;
begin
  dataOpombe.OsveziOpombe;
end;

end.
