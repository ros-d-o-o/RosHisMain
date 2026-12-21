unit DialogMiceNastavitve;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, dxBarBuiltInMenu, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, dxSkinsCore, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, Vcl.Menus, cxContainer, cxEdit, cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, Data.DB, cxDBData, cxDBExtLookupComboBox, cxCheckBox, dxColorEdit, cxDropDownEdit, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid, cxTextEdit, cxMaskEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  Vcl.StdCtrls, cxButtons, Vcl.ExtCtrls, cxPC, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxCurrencyEdit, cxEditRepositoryItems, dxNumericWheelPicker,
  cxSplitter, FormHtmlEditor, Vcl.ComCtrls; //, cxImageComboBox;
  //cxDataControllerConditionalFormattingRulesManagerDialog
type
  TdlgMiceNastavitve = class(TForm)
    pcNastavitve: TcxPageControl;
    tbsTipStoritve: TcxTabSheet;
    grdMiceTip: TcxGrid;
    grdMiceTip_lv: TcxGridLevel;
    tbsStoritve: TcxTabSheet;
    pnlMiceStoritveTop: TPanel;
    Label1: TLabel;
    btStorDodaj: TcxButton;
    btStorBrisi: TcxButton;
    btStorUredi: TcxButton;
    grdMiceStoritve: TcxGrid;
    grdMiceStoritve_lv: TcxGridLevel;
    tbsLokacije: TcxTabSheet;
    Panel2: TPanel;
    btTipStorDodaj: TcxButton;
    btTipStorBrisi: TcxButton;
    btTipStorUredi: TcxButton;
    Panel3: TPanel;
    Label5: TLabel;
    btLokacijeDodaj: TcxButton;
    btLokacijeBrisi: TcxButton;
    btLokacijeUredi: TcxButton;
    grdLokacije: TcxGrid;
    grdLokacije_lv: TcxGridLevel;
    pnlBottom: TPanel;
    btZapri: TcxButton;
    grdMiceTip_tv: TcxGridDBTableView;
    grdMiceTip_tvMICE_TIP_ID: TcxGridDBColumn;
    grdMiceTip_tvNAZIV: TcxGridDBColumn;
    grdMiceStoritve_tv: TcxGridDBTableView;
    grdMiceStoritve_tvMICE_VIR_ID: TcxGridDBColumn;
    grdMiceStoritve_tvMICE_TIP_ID: TcxGridDBColumn;
    grdMiceStoritve_tvNAZIV: TcxGridDBColumn;
    grdMiceStoritve_tvTARIFA_ID: TcxGridDBColumn;
    grdMiceStoritve_tvKONTO_ID: TcxGridDBColumn;
    grdMiceStoritve_tvSTRM_ID: TcxGridDBColumn;
    grdMiceStoritve_tvCENA: TcxGridDBColumn;
    grdMiceStoritve_tvPONUDBA_DANE: TcxGridDBColumn;
    grdMiceStoritve_tvFAKTURA_DANE: TcxGridDBColumn;
    grdMiceStoritve_tvPOPUST_DANE: TcxGridDBColumn;
    cbTip: TcxLookupComboBox;
    sqlTipBasic: TFDQuery;
    grdLokacije_tv: TcxGridDBTableView;
    grdLokacije_tvMICE_LOKACIJA_ID: TcxGridDBColumn;
    grdLokacije_tvNAZIV: TcxGridDBColumn;
    grdLokacije_tvSTRM_ID: TcxGridDBColumn;
    strMesto_tv: TcxGridDBTableView;
    strMesto_tvSTRM_ID: TcxGridDBColumn;
    strMesto_tvNAZIV: TcxGridDBColumn;
    strMesto_tvTIP_STR_MESTO: TcxGridDBColumn;
    strMesto_tvTIP_STR_MESTO_NAZIV: TcxGridDBColumn;
    btTipStorKopiraj: TcxButton;
    btStorKopiraj: TcxButton;
    btLokacijeKopiraj: TcxButton;
    grdMiceStoritve_tvDN_DANE: TcxGridDBColumn;
    grdLokacije_tvV_UPORABI: TcxGridDBColumn;
    grdMiceStoritve_tvV_UPORABI: TcxGridDBColumn;
    grdMiceStoritve_tvDESTINACIJA_ID: TcxGridDBColumn;
    grdLokacije_tvDESTINACIJA_ID: TcxGridDBColumn;
    cbStrMesto: TcxLookupComboBox;
    cxEditRepository1: TcxEditRepository;
    cxEditRepository1TextItem1: TcxEditRepositoryTextItem;
    grdMiceTip_tvTIP: TcxGridDBColumn;
    dsTipBasic: TDataSource;
    sqlTipBasicID: TFloatField;
    sqlTipBasicTIP_NAZIV: TStringField;
    grdMiceTip_tvPRIKAZ_NA_PLAHTI_DANE: TcxGridDBColumn;
    grdMiceTip_tvFAKTURA_DANE: TcxGridDBColumn;
    grdMiceTip_tvSORT: TcxGridDBColumn;
    grdMiceStoritve_tvSORT: TcxGridDBColumn;
    tbsTipiPostavitev: TcxTabSheet;
    grdTipPost: TcxGrid;
    grdTipPost_tv: TcxGridDBTableView;
    cxGridDBTableView2: TcxGridDBTableView;
    cxGridDBColumn6: TcxGridDBColumn;
    cxGridDBColumn7: TcxGridDBColumn;
    cxGridDBColumn8: TcxGridDBColumn;
    cxGridDBColumn9: TcxGridDBColumn;
    grdTipPost_lv: TcxGridLevel;
    Panel4: TPanel;
    Label2: TLabel;
    btTipPostDodaj: TcxButton;
    btTipPostBrisi: TcxButton;
    btTipPostUredi: TcxButton;
    btTipPostKopiraj: TcxButton;
    cbTipPostStrMesto: TcxLookupComboBox;
    grdTipPost_tvMICE_NASTAVITEV_AI: TcxGridDBColumn;
    grdTipPost_tvTIP_NAST: TcxGridDBColumn;
    grdTipPost_tvNAZIV: TcxGridDBColumn;
    grdTipPost_tvSTRM_ID: TcxGridDBColumn;
    grdTipPost_tvV_UPORABI: TcxGridDBColumn;
    grdTipPost_tvSORT: TcxGridDBColumn;
    grdTipPost_tvDESTINACIJA_ID: TcxGridDBColumn;
    tbsPredlogeOpomb: TcxTabSheet;
    grdMiceStoritve_tvST_NA_VOLJO: TcxGridDBColumn;
    Panel5: TPanel;
    Label3: TLabel;
    btPredOpDodaj: TcxButton;
    btPredOpBrisi: TcxButton;
    btPredOpUredi: TcxButton;
    btPredOpKopiraj: TcxButton;
    cbbtPredOpStrMesto: TcxLookupComboBox;
    grdMicePredlOp: TcxGrid;
    grdMicePredlOp_tv: TcxGridDBTableView;
    cxGridDBTableView3: TcxGridDBTableView;
    cxGridDBColumn12: TcxGridDBColumn;
    cxGridDBColumn13: TcxGridDBColumn;
    cxGridDBColumn14: TcxGridDBColumn;
    cxGridDBColumn15: TcxGridDBColumn;
    grdMicePredlOp_lv: TcxGridLevel;
    pnlPredOpHTML: TPanel;
    cxSplitter1: TcxSplitter;
    grdMicePredlOp_tvMICE_NASTAVITEV_AI: TcxGridDBColumn;
    grdMicePredlOp_tvTIP_NAST: TcxGridDBColumn;
    grdMicePredlOp_tvNAZIV: TcxGridDBColumn;
    grdMicePredlOp_tvDESTINACIJA_ID: TcxGridDBColumn;
    grdMicePredlOp_tvSTRM_ID: TcxGridDBColumn;
    grdMicePredlOp_tvV_UPORABI: TcxGridDBColumn;
    grdMicePredlOp_tvSORT: TcxGridDBColumn;
    grdMicePredlOp_tvFILTER1: TcxGridDBColumn;
    grdMicePredlOp_tvFILTER2: TcxGridDBColumn;
    sqlVrstaOpombe: TFDQuery;
    dsVrstaOpombe: TDataSource;
    sqlVrstaOpombeID: TFloatField;
    sqlVrstaOpombeVRSTA_NAZIV: TStringField;
    pnlMiceStoritveOpombe: TPanel;
    cxSplitter2: TcxSplitter;
    pnlMiceStoritveOpombeTop: TPanel;
    pmOpombePredloga: TPopupMenu;
    pmOpombepredlogaNASLOV: TMenuItem;
    MenuItem11: TMenuItem;
    M1: TMenuItem;
    M2: TMenuItem;
    btMiceVrDodajOp: TcxButton;
    Label4: TLabel;
    pnlMiceStoritveOpombeHTML: TPanel;
    pcStoritveOpomba: TPageControl;
    tsStorOpOpomba1: TTabSheet;
    tsStorOpOpomba2: TTabSheet;
    sqlTipAll: TFDQuery;
    sqlTipAllMICE_TIP_ID: TFloatField;
    sqlTipAllNAZIV: TStringField;
    sqlTipAllTIP: TFloatField;
    sqlTipAllPRIKAZ_NA_PLAHTI_DANE: TFloatField;
    sqlTipAllFAKTURA_DANE: TFloatField;
    sqlTipAllSORT: TFloatField;
    dsTipAll: TDataSource;
    procedure btTipStorDodajClick(Sender: TObject);
    procedure btTipStorBrisiClick(Sender: TObject);
    procedure btTipStorUrediClick(Sender: TObject);
    procedure btZapriClick(Sender: TObject);
    procedure cbTipPropertiesChange(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btStorDodajClick(Sender: TObject);
    procedure btStorBrisiClick(Sender: TObject);
    procedure btStorUrediClick(Sender: TObject);
    procedure grdMiceTipExit(Sender: TObject);
    procedure grdMiceStoritveExit(Sender: TObject);
    procedure btLokacijeDodajClick(Sender: TObject);
    procedure btLokacijeUrediClick(Sender: TObject);
    procedure btLokacijeBrisiClick(Sender: TObject);
    procedure cbStrMestoPropertiesChange(Sender: TObject);
    procedure grdLokacijeExit(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btTipStorKopirajClick(Sender: TObject);
    procedure btStorKopirajClick(Sender: TObject);
    procedure btLokacijeKopirajClick(Sender: TObject);
    procedure grdMiceTip_tvDataControllerDataChanged(Sender: TObject);
    procedure grdMiceTip_tvSelectionChanged(Sender: TcxCustomGridTableView);
    procedure grdLokacije_tvDataControllerDataChanged(Sender: TObject);
    procedure grdLokacije_tvSelectionChanged(Sender: TcxCustomGridTableView);
    procedure grdMiceStoritve_tvCustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure grdLokacije_tvCustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure grdLokacije_tvInitEdit(Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit);
    procedure grdLokacije_tvSTRM_IDGetProperties(Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord; var AProperties: TcxCustomEditProperties);
    procedure grdLokacije_tvDESTINACIJA_IDPropertiesEditValueChanged(Sender: TObject);
    procedure grdMiceStoritve_tvDESTINACIJA_IDPropertiesEditValueChanged(Sender: TObject);
    procedure grdMiceStoritve_tvInitEdit(Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit);
    procedure grdMiceStoritve_tvDESTINACIJA_IDGetProperties(Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AProperties: TcxCustomEditProperties);
    procedure grdMiceStoritve_tvSTRM_IDGetProperties(Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord; var AProperties: TcxCustomEditProperties);
    procedure grdLokacije_tvDESTINACIJA_IDGetProperties(Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord; var AProperties: TcxCustomEditProperties);
    procedure grdMiceTip_tvCustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure btTipPostDodajClick(Sender: TObject);
    procedure btTipPostUrediClick(Sender: TObject);
    procedure btTipPostKopirajClick(Sender: TObject);
    procedure btTipPostBrisiClick(Sender: TObject);
    procedure grdTipPostExit(Sender: TObject);
    procedure grdTipPost_tvSelectionChanged(Sender: TcxCustomGridTableView);
    procedure cbTipPostStrMestoPropertiesChange(Sender: TObject);
    procedure grdMicePredlOp_tvCustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure pnlPredOpHTMLExit(Sender: TObject);
    procedure btPredOpDodajClick(Sender: TObject);
    procedure btPredOpUrediClick(Sender: TObject);
    procedure btPredOpKopirajClick(Sender: TObject);
    procedure btPredOpBrisiClick(Sender: TObject);
    procedure grdMicePredlOp_tvFocusedRecordChanged(Sender: TcxCustomGridTableView; APrevFocusedRecord, AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure pnlMiceStoritveOpombeHTMLExit(Sender: TObject);
    procedure grdMiceStoritve_tvFocusedRecordChanged(Sender: TcxCustomGridTableView; APrevFocusedRecord, AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure grdMicePredlOp_tvEditing(Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem; var AAllow: Boolean);

  private
    { Private declarations }
    procedure NastaviComboTip;
    procedure NastaviComboStrMesto;
    procedure VidnostGumbov_TipiStoritev;
    procedure VidnostGumbov_Storitve;
    procedure VidnostGumbov_Lokacije;
    procedure VidnostGumbov_TipPostavitve;
    procedure VidnostGumbov_PredlogeOpomb;

    procedure PripraviPredlogeOpomb;
    procedure pmOpombepredlogaNASLOVClick(Sender: TObject);

    procedure ShraniHTMLOpombeStoritev;
    procedure ShraniHTMLOpombePredloge;

    var htmlEditorOpomba1Local, htmlEditorStoritveOpomba1Local, htmlEditorStoritveOpomba2Local: TfrmHtmlEditor;
    var memOpomba1HTML, memOpomba2HTML: string;
//    procedure AssigneOnExitHandler(MyOnExit: TNotifyEvent);

//    procedure htmlEditorOpomba1Local.tabHTMLEditExit(Sender: TObject);
  public
    { Public declarations }
  end;

//type
//  TcxViewInfoAcess = class(TcxGridTableDataCellViewInfo);
//  TcxPainterAccess = class(TcxGridTableDataCellPainter);

var
  dlgMiceNastavitve: TdlgMiceNastavitve;

implementation

{$R *.dfm}

uses  cxGridDBDataDefinitions, cxLookupDBGrid, cxDataUtils,
      DataMICE, Globals1, DataTarifa, DataNaborObrati, FormStyles, DataSQL;

procedure TdlgMiceNastavitve.btLokacijeBrisiClick(Sender: TObject);
var
  locId: Integer;
begin

  if dmMICE.sqlLokacijaNast.RecordCount > 0 then
  begin
    locId := dmMICE.sqlLokacijaNastMICE_LOKACIJA_ID.AsInteger;

    if MSSQL then
      dmSQL.Query('SELECT COUNT(*) AS CNT FROM (SELECT TOP 1 * FROM MICE_VR WHERE MICE_LOKACIJA_ID = ' + IntToStr(locId) + ') s', 'DBRECEPC')
    else
      dmSQL.Query('SELECT COUNT(*) AS CNT FROM MICE_VR WHERE MICE_LOKACIJA_ID = ' + IntToStr(locId) + ' AND ROWNUM = 1', 'DBRECEPC');

    if (dmSQL.SQL.Fields[0].AsInteger = 0) then
    begin
      if MessageDlg('Ali ste preprièani, da želite izbrisati izbrano lokacijo ' + IntToStr(locId) + '-' + dmMICE.sqlLokacijaNastNAZIV.AsString + '?', mtWarning,[mbYes,mbNo],0) = mrYes
      then dmMICE.sqlLokacijaNast.Delete;
    end
    else ShowMessage('Brisanje lokacije ni možno, ker je že v uporabi!');
  end;
end;

procedure TdlgMiceNastavitve.btLokacijeDodajClick(Sender: TObject);
begin
  dmMICE.sqlLokacijaNast.Append;
  dmMICE.sqlLokacijaNastV_UPORABI.AsInteger := 1;
  if (cbStrMesto.EditValue <> Null) and (cbStrMesto.EditValue <> 0) then
  begin
    // èe imamo izbran tip v combu ga kar nastavimo
    dmMICE.sqlLokacijaNastSTRM_ID.AsInteger := cbStrMesto.EditValue;
    grdLokacije.SetFocus;
    grdLokacije_tv.Controller.EditingController.ShowEdit(grdLokacije_tvNAZIV);
  end else
  begin
    grdLokacije.SetFocus;
    grdLokacije_tv.Controller.EditingController.ShowEdit(grdLokacije_tvSTRM_ID);
  end;
end;

procedure TdlgMiceNastavitve.btLokacijeKopirajClick(Sender: TObject);
var
  varCopyData: Variant;
  i: Integer;
  col: TcxGridDBColumn;
begin

  varCopyData := VarArrayCreate([0, dmMICE.sqlLokacijaNast.FieldCount-1], varVariant);
  for i := 0 to dmMICE.sqlLokacijaNast.FieldCount-1 do
  begin
    if dmMICE.sqlLokacijaNast.Fields[i].Name = 'sqlLokacijaNastMICE_LOKACIJA_ID' then varCopyData[i] := -1
    else if dmMICE.sqlLokacijaNast.Fields[i].Name = 'sqlLokacijaNastNAZIV' then varCopyData[i] := 'Kopija ' + dmMICE.sqlLokacijaNast.Fields[i].Value
    else varCopyData[i] := dmMICE.sqlLokacijaNast.Fields[i].Value;
  end;

  dmMICE.sqlLokacijaNast.Append;

  for i := 0 to dmMICE.sqlLokacijaNast.FieldCount-1 do
  begin
    if dmMICE.sqlLokacijaNast.Fields[i].Name <> 'sqlLokacijaNastMICE_LOKACIJA_ID' then
      dmMICE.sqlLokacijaNast.Fields[i].Value := varCopyData[i];
  end;

  grdLokacije.SetFocus;
  col := grdLokacije_tv.GetColumnByFieldName('NAZIV');
  if col <> nil then
    grdLokacije_tv.Controller.EditingController.ShowEdit(col);
end;

procedure TdlgMiceNastavitve.btLokacijeUrediClick(Sender: TObject);
var
  col: TcxGridDBColumn;
begin
  grdLokacije.SetFocus;
  col := grdLokacije_tv.GetColumnByFieldName('NAZIV');
  if col <> nil then
    grdLokacije_tv.Controller.EditingController.ShowEdit(col);
end;

procedure TdlgMiceNastavitve.btPredOpBrisiClick(Sender: TObject);
begin
  if dmMICE.sqlPredlOpNast.RecordCount > 0 then
  begin
    if MessageDlg('Ali ste preprièani, da želite izbrisati izbrano predlogo opombe ' + '-' + dmMICE.sqlPredlOpNastNAZIV.AsString + '?', mtWarning,[mbYes,mbNo],0) = mrYes
      then dmMICE.sqlPredlOpNast.Delete;
  end;
end;

procedure TdlgMiceNastavitve.btPredOpDodajClick(Sender: TObject);
begin
  dmMICE.sqlPredlOpNast.Append;
  dmMICE.sqlPredlOpNastV_UPORABI.AsInteger := 1;
  dmMICE.sqlPredlOpNastTIP_NAST.AsInteger := 2;
  dmMICE.sqlPredlOpNastSORT.AsInteger := 0;
  dmMICE.sqlPredlOpNastFILTER1.AsInteger := 0;
  dmMICE.sqlPredlOpNastFILTER2.AsInteger := 0;

  dmMICE.sqlPredlOpNastDESTINACIJA_ID.AsInteger := 0;
  dmMICE.sqlPredlOpNastSTRM_ID.AsInteger := 0;

  // Ta napolni HTML editor
  VidnostGumbov_PredlogeOpomb;

  grdMicePredlOp.SetFocus;
  grdMicePredlOp_tv.Controller.EditingController.ShowEdit(grdMicePredlOp_tvNAZIV);
end;

procedure TdlgMiceNastavitve.btPredOpKopirajClick(Sender: TObject);
var
  varCopyData: Variant;
  i: Integer;
  col: TcxGridDBColumn;
begin

  varCopyData := VarArrayCreate([0, dmMICE.sqlPredlOpNast.FieldCount-1], varVariant);
  for i := 0 to dmMICE.sqlPredlOpNast.FieldCount-1 do
  begin
    if dmMICE.sqlPredlOpNast.Fields[i].Name = 'sqlPredlOpNastMICE_NASTAVITEV_AI' then varCopyData[i] := -1
    else if dmMICE.sqlPredlOpNast.Fields[i].Name = 'sqlPredlOpNastNAZIV' then varCopyData[i] := 'Kopija ' + dmMICE.sqlPredlOpNast.Fields[i].Value
    else varCopyData[i] := dmMICE.sqlPredlOpNast.Fields[i].Value;
  end;

  dmMICE.sqlPredlOpNast.Append;

  for i := 0 to dmMICE.sqlPredlOpNast.FieldCount-1 do
  begin
    if dmMICE.sqlPredlOpNast.Fields[i].Name <> 'sqlPredlOpNastMICE_NASTAVITEV_AI' then
      dmMICE.sqlPredlOpNast.Fields[i].Value := varCopyData[i];
  end;

  VidnostGumbov_PredlogeOpomb;
  grdMicePredlOp.SetFocus;
  col := grdMicePredlOp_tv.GetColumnByFieldName('NAZIV');
  if col <> nil then
    grdMicePredlOp_tv.Controller.EditingController.ShowEdit(col);
end;

procedure TdlgMiceNastavitve.btPredOpUrediClick(Sender: TObject);
var
  col: TcxGridDBColumn;
begin
  grdMicePredlOp.SetFocus;
  col := grdMicePredlOp_tv.GetColumnByFieldName('NAZIV');
  if col <> nil then
    grdMicePredlOp_tv.Controller.EditingController.ShowEdit(col);
end;

procedure TdlgMiceNastavitve.btStorBrisiClick(Sender: TObject);
var
  storId: Integer;
begin
  if dmMICE.sqlStoritveNast.RecordCount > 0 then
  begin
    storId :=dmMICE.sqlStoritveNastMICE_VIR_ID.AsInteger;

    if MSSQL then
      dmSQL.Query('SELECT COUNT(*) AS CNT FROM (SELECT TOP 1 * FROM MICE_VR WHERE MICE_VIR_ID = ' + IntToStr(storId) + ') s', 'DBRECEPC')
    else
      dmSQL.Query('SELECT COUNT(*) AS CNT FROM MICE_VR WHERE MICE_VIR_ID = ' + IntToStr(storId) + ' AND ROWNUM = 1', 'DBRECEPC');

    if (dmSQL.SQL.Fields[0].AsInteger = 0) then
    begin
      if MessageDlg('Ali ste preprièani, da želite izbrisati izbrano storitev ' + IntToStr(storId) + '-' + dmMICE.sqlStoritveNastNAZIV.AsString + '?', mtWarning,[mbYes,mbNo],0) = mrYes
      then dmMICE.sqlStoritveNast.Delete;
    end else ShowMessage('Brisanje storitve ni možno, ker je že v uporabi!');
  end;
end;

procedure TdlgMiceNastavitve.btStorDodajClick(Sender: TObject);
begin
  dmMICE.sqlStoritveNast.Append;
  dmMICE.sqlStoritveNastV_UPORABI.AsInteger := 1;
  dmMICE.sqlStoritveNastST_NA_VOLJO.AsInteger := 1;
  if (cbTip.EditValue <> Null) and (cbTip.EditValue <> 0) then
  begin
    // èe imamo izbran tip v combu ga kar nastavimo
    dmMICE.sqlStoritveNastMICE_TIP_ID.AsInteger := cbTip.EditValue;
    grdMiceStoritve.SetFocus;
    grdMiceStoritve_tv.Controller.EditingController.ShowEdit(grdMiceStoritve_tvNAZIV);
  end else
  begin
    grdMiceStoritve.SetFocus;
    grdMiceStoritve_tv.Controller.EditingController.ShowEdit(grdMiceStoritve_tvMICE_TIP_ID);
  end;
end;

procedure TdlgMiceNastavitve.btStorKopirajClick(Sender: TObject);
var
  varCopyData: Variant;
  i: Integer;
  col: TcxGridDBColumn;
begin

  varCopyData := VarArrayCreate([0, dmMICE.sqlStoritveNast.FieldCount-1], varVariant);
  for i := 0 to dmMICE.sqlStoritveNast.FieldCount-1 do
  begin
    if dmMICE.sqlStoritveNast.Fields[i].Name = 'sqlStoritveNastMICE_VIR_ID' then varCopyData[i] := -1
    else if dmMICE.sqlStoritveNast.Fields[i].Name = 'sqlStoritveNastNAZIV' then varCopyData[i] := 'Kopija ' + dmMICE.sqlStoritveNast.Fields[i].Value
    else varCopyData[i] := dmMICE.sqlStoritveNast.Fields[i].Value;
  end;

  dmMICE.sqlStoritveNast.Append;

  for i := 0 to dmMICE.sqlStoritveNast.FieldCount-1 do
  begin
    if dmMICE.sqlStoritveNast.Fields[i].Name <> 'sqlStoritveNastMICE_VIR_ID' then
      dmMICE.sqlStoritveNast.Fields[i].Value := varCopyData[i];
  end;

  grdMiceStoritve.SetFocus;
  col := grdMiceStoritve_tv.GetColumnByFieldName('NAZIV');
  if col <> nil then
    grdMiceStoritve_tv.Controller.EditingController.ShowEdit(col);
end;

procedure TdlgMiceNastavitve.btStorUrediClick(Sender: TObject);
var
  col: TcxGridDBColumn;
begin
  grdMiceStoritve.SetFocus;
  col := grdMiceStoritve_tv.GetColumnByFieldName('NAZIV');
  if col <> nil then
    grdMiceStoritve_tv.Controller.EditingController.ShowEdit(col);
end;

procedure TdlgMiceNastavitve.btTipPostBrisiClick(Sender: TObject);
begin
  if dmMICE.sqlTipPostNast.RecordCount > 0 then
  begin
    if MessageDlg('Ali ste preprièani, da želite izbrisati izbrani tip postavitve ' + '-' + dmMICE.sqlTipPostNastNAZIV.AsString + '?', mtWarning,[mbYes,mbNo],0) = mrYes
      then dmMICE.sqlTipPostNast.Delete;
  end;
end;

procedure TdlgMiceNastavitve.btTipPostDodajClick(Sender: TObject);
begin
  dmMICE.sqlTipPostNast.Append;
  dmMICE.sqlTipPostNastV_UPORABI.AsInteger := 1;
  dmMICE.sqlTipPostNastTIP_NAST.AsInteger := 1;
  dmMICE.sqlTipPostNastSORT.AsInteger := 0;

  dmMICE.sqlTipPostNastDESTINACIJA_ID.AsInteger := 0;
  dmMICE.sqlTipPostNastSTRM_ID.AsInteger := 0;

  grdTipPost.SetFocus;
  grdTipPost_tv.Controller.EditingController.ShowEdit(grdTipPost_tvNAZIV);

end;

procedure TdlgMiceNastavitve.btTipPostKopirajClick(Sender: TObject);
var
  varCopyData: Variant;
  i: Integer;
  col: TcxGridDBColumn;
begin

  varCopyData := VarArrayCreate([0, dmMICE.sqlTipPostNast.FieldCount-1], varVariant);
  for i := 0 to dmMICE.sqlTipPostNast.FieldCount-1 do
  begin
    if dmMICE.sqlTipPostNast.Fields[i].Name = 'sqlTipPostNastMICE_NASTAVITEV_AI' then varCopyData[i] := -1
    else if dmMICE.sqlTipPostNast.Fields[i].Name = 'sqlTipPostNastNAZIV' then varCopyData[i] := 'Kopija ' + dmMICE.sqlTipPostNast.Fields[i].Value
    else varCopyData[i] := dmMICE.sqlTipPostNast.Fields[i].Value;
  end;

  dmMICE.sqlTipPostNast.Append;

  for i := 0 to dmMICE.sqlTipPostNast.FieldCount-1 do
  begin
    if dmMICE.sqlTipPostNast.Fields[i].Name <> 'sqlTipPostNastMICE_NASTAVITEV_AI' then
      dmMICE.sqlTipPostNast.Fields[i].Value := varCopyData[i];
  end;

  grdTipPost.SetFocus;
  col := grdTipPost_tv.GetColumnByFieldName('NAZIV');
  if col <> nil then
    grdTipPost_tv.Controller.EditingController.ShowEdit(col);
end;

procedure TdlgMiceNastavitve.btTipPostUrediClick(Sender: TObject);
var
  col: TcxGridDBColumn;
begin
  grdTipPost.SetFocus;
  col := grdTipPost_tv.GetColumnByFieldName('NAZIV');
  if col <> nil then
    grdTipPost_tv.Controller.EditingController.ShowEdit(col);
end;

procedure TdlgMiceNastavitve.btTipStorBrisiClick(Sender: TObject);
var
  tipId: Integer;
begin
  if dmMICE.sqlTip.RecordCount > 0 then
  begin
    tipId := dmMICE.sqlTipMICE_TIP_ID.AsInteger;
    dmSQL.Query('SELECT MICE_TIP_ID FROM MICE_VIR WHERE MICE_TIP_ID = ' + IntToStr(tipId), 'DBRECEPC');
    if dmSQL.Prazno then
    begin
      if MessageDlg('Ali ste preprièani, da želite izbrisati izbrani tip storitve ' + IntToStr(tipId) + '-' + dmMICE.sqlTipNAZIV.asString + '?', mtWarning,[mbYes,mbNo],0) = mrYes then
      begin
        dmMICE.sqlTip.Delete;
      end;
    end else ShowMessage('Brisanje tipa storitve ni možno, ker je že v uporabi v storitvi kongresa!');
  end;
end;

procedure TdlgMiceNastavitve.btTipStorDodajClick(Sender: TObject);
begin
  dmMICE.sqlTip.Append;
//  grdMiceTip_tvNAZIV.Focused := True;
  grdMiceTip.SetFocus;
  grdMiceTip_tv.Controller.EditingController.ShowEdit(grdMiceTip_tvNAZIV);
end;

procedure TdlgMiceNastavitve.btTipStorKopirajClick(Sender: TObject);
var
  varCopyData: Variant;
  i: Integer;
  col: TcxGridDBColumn;
begin

  varCopyData := VarArrayCreate([0, dmMICE.sqlTip.FieldCount-1], varVariant);
  for i := 0 to dmMICE.sqlTip.FieldCount-1 do
  begin
    if dmMICE.sqlTip.Fields[i].Name = 'sqlTipMICE_TIP_ID' then varCopyData[i] := -1
    else if dmMICE.sqlTip.Fields[i].Name = 'sqlTipNAZIV' then varCopyData[i] := 'Kopija ' + dmMICE.sqlTip.Fields[i].Value
    else varCopyData[i] := dmMICE.sqlTip.Fields[i].Value;
  end;

  dmMICE.sqlTip.Append;

  for i := 0 to dmMICE.sqlTip.FieldCount-1 do
  begin
    if dmMICE.sqlTip.Fields[i].Name <> 'sqlTipMICE_TIP_ID' then
      dmMICE.sqlTip.Fields[i].Value := varCopyData[i];
  end;

  grdMiceTip.SetFocus;
  col := grdMiceTip_tv.GetColumnByFieldName('NAZIV');
  if col <> nil then
    grdMiceTip_tv.Controller.EditingController.ShowEdit(col);
end;

procedure TdlgMiceNastavitve.btTipStorUrediClick(Sender: TObject);
var
  col: TcxGridDBColumn;
begin
  grdMiceTip.SetFocus;
  col := grdMiceTip_tv.GetColumnByFieldName('NAZIV');
  if col <> nil then
    grdMiceTip_tv.Controller.EditingController.ShowEdit(col);
//    col.Focused := True;
end;

procedure TdlgMiceNastavitve.btZapriClick(Sender: TObject);
begin
  Self.Close;
end;

procedure TdlgMiceNastavitve.cbStrMestoPropertiesChange(Sender: TObject);
begin
  dmMICE.PripraviNastavitveLokacija(cbStrMesto.EditValue);
end;

procedure TdlgMiceNastavitve.cbTipPostStrMestoPropertiesChange(Sender: TObject);
begin
  dmMICE.PripraviNastavitveTipPostavitve(cbTipPostStrMesto.EditValue);
end;

procedure TdlgMiceNastavitve.cbTipPropertiesChange(Sender: TObject);
begin
  dmMICE.PripraviNastavitveStoritve(cbTip.EditValue);
end;

procedure TdlgMiceNastavitve.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  ShraniHTMLOpombeStoritev;
  ShraniHTMLOpombePredloge;

  if dmMICE.sqlTip.State in [dsEdit, dsInsert] then dmMICE.sqlTip.Post;
  if dmMICE.sqlStoritveNast.State in [dsEdit, dsInsert] then dmMICE.sqlStoritveNast.Post;
  if dmMICE.sqlLokacijaNast.State in [dsEdit, dsInsert] then dmMICE.sqlLokacijaNast.Post;
  if dmMICE.sqlTipPostNast.State in [dsEdit, dsInsert] then dmMICE.sqlTipPostNast.Post;
  if dmMICE.sqlPredlOpNast.State in [dsEdit, dsInsert] then dmMICE.sqlPredlOpNast.Post;

  // Sprošèanje PDFviewerja zaradi njegovega timerja èe se sluèajno ustvarjen
  if Assigned(htmlEditorOpomba1Local) then htmlEditorOpomba1Local.ClearPDFViewer;
  if Assigned(htmlEditorStoritveOpomba1Local) then htmlEditorStoritveOpomba1Local.ClearPDFViewer;
  if Assigned(htmlEditorStoritveOpomba2Local) then htmlEditorStoritveOpomba2Local.ClearPDFViewer;
end;

procedure TdlgMiceNastavitve.FormCreate(Sender: TObject);
begin
  if MSSQL then
  begin
    sqlTipBasic.SQL.Text := StringReplace(sqlTipBasic.SQL.Text, 'FROM DUAL', ' ', [rfReplaceAll, rfIgnoreCase]);
    sqlVrstaOpombe.SQL.Text := StringReplace(sqlVrstaOpombe.SQL.Text, 'FROM DUAL', ' ', [rfReplaceAll, rfIgnoreCase]);
  end;
  sqlTipBasic.Active := True;
  sqlVrstaOpombe.Active := True;

  if not Assigned(htmlEditorOpomba1Local) then
  begin
    htmlEditorOpomba1Local := TfrmHtmlEditor.Create(pnlPredOpHTML);
    htmlEditorOpomba1Local.BorderStyle := bsNone;
    htmlEditorOpomba1Local.Parent := pnlPredOpHTML;
    htmlEditorOpomba1Local.Align := alClient;
    htmlEditorOpomba1Local.tabPDFPreview.TabVisible := False;
    htmlEditorOpomba1Local.tabHTMLEdit.TabVisible := True;
    htmlEditorOpomba1Local.tabHTMLPreview.PageIndex := 0;
    htmlEditorOpomba1Local.pcEditor.TabIndex := 0;
    htmlEditorOpomba1Local.pcEditor.TabHeight := 1; // 25;
    htmlEditorOpomba1Local.tabHTMLEdit.Caption := ''; // 'Opombe na glavi dogodka';
    htmlEditorOpomba1Local.ToolBar2.Visible := True;
    htmlEditorOpomba1Local.pnlNavigator.Visible := False;
    htmlEditorOpomba1Local.AlignWithMargins := True;
    // Poskrijemo gumbe, ki jih ne potrebujemo
    htmlEditorOpomba1Local.btSave.Visible := False;
    htmlEditorOpomba1Local.btSaveAsPDFstream.Visible := False;
    htmlEditorOpomba1Local.btPDFPrint.Visible := False;
    htmlEditorOpomba1Local.btPrintPDF.Visible := False;
    htmlEditorOpomba1Local.btKonverzija.Visible := False;
    htmlEditorOpomba1Local.btNewTag.Visible := False;
    htmlEditorOpomba1Local.Show;
    htmlEditorOpomba1Local.editorHTML.SetCaret(0,0);

//    AssigneOnExitHandler(htmlEditorOpomba1Local.tabHTMLEdit.OnExit);
//    htmlEditorOpomba1Local.tabHTMLEdit.OnExit
  end;
  htmlEditorOpomba1Local.tabHTMLEdit.Enabled := False;

  if not Assigned(htmlEditorStoritveOpomba1Local) then
  begin
    htmlEditorStoritveOpomba1Local := TfrmHtmlEditor.Create(tsStorOpOpomba1);
    htmlEditorStoritveOpomba1Local.BorderStyle := bsNone;
    htmlEditorStoritveOpomba1Local.Parent := tsStorOpOpomba1;
    htmlEditorStoritveOpomba1Local.Align := alClient;
    htmlEditorStoritveOpomba1Local.tabPDFPreview.TabVisible := False;
    htmlEditorStoritveOpomba1Local.tabHTMLPreview.PageIndex := 0;
    htmlEditorStoritveOpomba1Local.pcEditor.TabIndex := 0;
    htmlEditorStoritveOpomba1Local.pcEditor.TabHeight := 1; // 25;
    htmlEditorStoritveOpomba1Local.tabHTMLEdit.Caption := ''; // 'Opombe na glavi dogodka';
    htmlEditorStoritveOpomba1Local.ToolBar2.Visible := True;
    htmlEditorStoritveOpomba1Local.pnlNavigator.Visible := False;
    htmlEditorStoritveOpomba1Local.AlignWithMargins := True;
    // Poskrijemo gumbe, ki jih ne potrebujemo
    htmlEditorStoritveOpomba1Local.btSave.Visible := False;
    htmlEditorStoritveOpomba1Local.btSaveAsPDFstream.Visible := False;
    htmlEditorStoritveOpomba1Local.btPDFPrint.Visible := False;
    htmlEditorStoritveOpomba1Local.btPrintPDF.Visible := False;
    htmlEditorStoritveOpomba1Local.btKonverzija.Visible := False;
    htmlEditorStoritveOpomba1Local.btNewTag.Visible := False;
    htmlEditorStoritveOpomba1Local.Show;
    htmlEditorStoritveOpomba1Local.editorHTML.SetCaret(0,0);
  end;

  if not Assigned(htmlEditorStoritveOpomba2Local) then
  begin
    htmlEditorStoritveOpomba2Local := TfrmHtmlEditor.Create(tsStorOpOpomba2);
    htmlEditorStoritveOpomba2Local.BorderStyle := bsNone;
    htmlEditorStoritveOpomba2Local.Parent := tsStorOpOpomba2;
    htmlEditorStoritveOpomba2Local.Align := alClient;
    htmlEditorStoritveOpomba2Local.tabPDFPreview.TabVisible := False;
    htmlEditorStoritveOpomba2Local.tabHTMLPreview.PageIndex := 0;
    htmlEditorStoritveOpomba2Local.pcEditor.TabIndex := 0;
    htmlEditorStoritveOpomba2Local.pcEditor.TabHeight := 1; // 25;
    htmlEditorStoritveOpomba2Local.tabHTMLEdit.Caption := ''; // 'Opombe na glavi dogodka';
    htmlEditorStoritveOpomba2Local.ToolBar2.Visible := True;
    htmlEditorStoritveOpomba2Local.pnlNavigator.Visible := False;
    htmlEditorStoritveOpomba2Local.AlignWithMargins := True;
    // Poskrijemo gumbe, ki jih ne potrebujemo
    htmlEditorStoritveOpomba2Local.btSave.Visible := False;
    htmlEditorStoritveOpomba2Local.btSaveAsPDFstream.Visible := False;
    htmlEditorStoritveOpomba2Local.btPDFPrint.Visible := False;
    htmlEditorStoritveOpomba2Local.btPrintPDF.Visible := False;
    htmlEditorStoritveOpomba2Local.btKonverzija.Visible := False;
    htmlEditorStoritveOpomba2Local.btNewTag.Visible := False;
    htmlEditorStoritveOpomba2Local.Show;
    htmlEditorStoritveOpomba2Local.editorHTML.SetCaret(0,0);
  end;

  NastaviComboTip();
  pcNastavitve.ActivePageIndex := 0;
end;

//procedure AssigneOnExitHandler(MyOnExit: TNotifyEvent);
//
//procedure TdlgMiceNastavitve.AssigneOnExitHandler(MyOnExit: TNotifyEvent);
//begin
//   htmlEditorOpomba1Local.tabHTMLEdit := MyOnExit;
//end;

//procedure TfrmHtmlEditor.tabHTMLEditExit(Sender: TObject);
//begin
//
//end;

procedure TdlgMiceNastavitve.FormShow(Sender: TObject);
begin
//  NastaviComboStrMesto();
  cbStrMesto.EditValue := 0;
  dmMICE.PripraviNastavitveLokacija(cbStrMesto.EditValue);
  cbTipPostStrMesto.EditValue := 0;
  dmMICE.PripraviNastavitveTipPostavitve(cbTipPostStrMesto.EditValue);
  dmMICE.sqlPredlOpNast.Active := True;

  VidnostGumbov_TipiStoritev;
  VidnostGumbov_Storitve;
  VidnostGumbov_Lokacije;
  VidnostGumbov_TipPostavitve;
  VidnostGumbov_PredlogeOpomb;
end;

procedure TdlgMiceNastavitve.grdLokacijeExit(Sender: TObject);
begin
  if dmMICE.sqlLokacijaNast.State in [dsEdit, dsInsert] then
  begin
    dmMICE.sqlLokacijaNast.Post;
  end;
end;

procedure TdlgMiceNastavitve.grdLokacije_tvCustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
  var ADone: Boolean);
begin
  if (AViewInfo.GridRecord.Values[TcxGridDBTableView(Sender).GetColumnByFieldName('V_UPORABI').Index] = Null) or
     (AViewInfo.GridRecord.Values[TcxGridDBTableView(Sender).GetColumnByFieldName('V_UPORABI').Index] = 0)
    then ACanvas.Font.Color := frmStyles.styleStornoVrstica.TextColor;
end;

procedure TdlgMiceNastavitve.grdLokacije_tvDataControllerDataChanged(Sender: TObject);
begin
  VidnostGumbov_Lokacije;
end;

procedure TdlgMiceNastavitve.grdLokacije_tvDESTINACIJA_IDGetProperties(Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AProperties: TcxCustomEditProperties);
begin
  if (ARecord is TcxGridFilterRow) then
    AProperties := cxEditRepository1TextItem1.Properties;
end;

procedure TdlgMiceNastavitve.grdLokacije_tvDESTINACIJA_IDPropertiesEditValueChanged(Sender: TObject);
var
  Edit: TcxCustomEdit;
begin
  inherited;
  // Shranimo vrednost v grid
  Edit := Sender as TcxCustomEdit;
  Edit.PostEditValue;

  // Ko se spremeni vrednost v destinaciji se mora resetirat vrednost v obratu, ker lahko ostane napaèna vrednost not
  grdLokacije_tv.DataController.SetEditValue(grdLokacije_tvSTRM_ID.Index, 0, evsValue);
end;

procedure TdlgMiceNastavitve.grdLokacije_tvInitEdit(Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit);
//var
//  destinacijaValue: Variant;
//  colDestinacijaIndex: Integer;
//  DC: TcxGridDBDataController;
//  LGrid:TcxCustomLookupDBGrid;
//  colDestinacijaID, colStrMesto: TcxLookupDBGridColumn;
begin
//  // ComboBoxu z obrati nastavimo filter da prikazuje samo tiste obrate, ki pripadajo izbrani destinaciji
//  // Preskoèimo tudi filtervrstico, ker tam ni comba in bi vrnilo napako
//  if (not grdLokacije_tv.Controller.IsFilterRowFocused) and (AItem = grdLokacije_tvSTRM_ID) then
//  begin
//
//    // Èe je globalno nastavljena ena destinacija upoštevajmo samo nastavitev iz inija.
//    DC := TcxGridDBDataController(Sender.DataController);
//
//    colDestinacijaIndex := DC.GetItemByFieldName('DESTINACIJA_ID').Index;
//    destinacijaValue := VarToStr(DC.Values[DC.FocusedRecordIndex, colDestinacijaIndex]);
//
//    LGrid := TcxLookupComboBox(AEdit).ActiveProperties.Grid;
//    if Assigned(LGrid) then
//    begin
//      if (destinacijaValue <> '0') and (destinacijaValue <> '') then
//      begin
//        colDestinacijaID := LGrid.Columns.ColumnByFieldName('DESTINACIJA_ID');
//        colStrMesto := LGrid.Columns.ColumnByFieldName('STRM_ID');
//        LGrid.DataController.Filter.Root.Clear;
//        LGrid.DataController.Filter.Root.BoolOperatorKind := fboOr;
//        LGrid.DataController.Filter.Root.AddItem(colStrMesto, foEqual, '0', '0'); // Opcija vsa stroškovna mesta
//        LGrid.DataController.Filter.Root.AddItem(colDestinacijaID, foEqual, destinacijaValue, VarToStr(destinacijaValue)); // Izbrana destinacija
//        LGrid.DataController.Filter.Active := True;
//      end else
//      begin
//        LGrid.DataController.Filter.Clear;
//        LGrid.DataController.Filter.Active := False;
//      end;
//    end;
//  end;
end;

procedure TdlgMiceNastavitve.grdLokacije_tvSelectionChanged(Sender: TcxCustomGridTableView);
begin
  VidnostGumbov_Lokacije;
end;

procedure TdlgMiceNastavitve.grdLokacije_tvSTRM_IDGetProperties(Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AProperties: TcxCustomEditProperties);
begin
  // S tem sem se izognil comboboxu v filter vrstici, ki mi povzroèi spremembo zapisa, ki ima fokus
  if (ARecord is TcxGridFilterRow) then
    AProperties := cxEditRepository1TextItem1.Properties;
end;

procedure TdlgMiceNastavitve.grdMicePredlOp_tvCustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
//var
//  editTipStor: Boolean;
//  CMBVI: TcxImageComboBoxViewInfo;
begin
  if (AViewInfo.GridRecord.Values[TcxGridDBTableView(Sender).GetColumnByFieldName('V_UPORABI').Index] = Null) or
     (AViewInfo.GridRecord.Values[TcxGridDBTableView(Sender).GetColumnByFieldName('V_UPORABI').Index] = 0)
    then ACanvas.Font.Color := frmStyles.styleStornoVrstica.TextColor;

//  if AViewInfo.Item.Name = 'grdMicePredlOp_tvFILTER2' then
//  begin
//    editTipStor := True;
//    //Urejanje tipa storitve je možno samo èe gre za Vse vrste opomb ali pa Opombe na storitvah
//    if grdMicePredlOp_tv.DataController.Values[grdMicePredlOp_tv.Controller.FocusedRecordIndex, grdMicePredlOp_tvFILTER1.Index] <> Null
//      then editTipStor := (Integer(grdMicePredlOp_tv.DataController.Values[grdMicePredlOp_tv.Controller.FocusedRecordIndex, grdMicePredlOp_tvFILTER1.Index]) = 0) or
//                          (Integer(grdMicePredlOp_tv.DataController.Values[grdMicePredlOp_tv.Controller.FocusedRecordIndex, grdMicePredlOp_tvFILTER1.Index]) = 2);
//
//    if not editTipStor then
//    begin
//      ACanvas.Font.Color := frmStyles.styleStornoVrstica.TextColor;
//      ACanvas.FillRect(AViewInfo.Bounds, frmStyles.styleStornoVrstica.TextColor);
//      ADone := True;
//    end;
//
////    CMBVI := AViewInfo.EditViewInfo as TcxImageComboBoxViewInfo;
////    if editTipStor
////      then CMBVI.Enabled := True
////      else CMBVI.Enabled := False;
//
////    if editTipStor
////      then (AViewInfo.Item. as TcxLookupComboBox).Enabled := True
////      else (AViewInfo as TcxLookupComboBoxProperties).Enabled := False;
//
//  end;
end;

procedure TdlgMiceNastavitve.grdMicePredlOp_tvEditing(Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem; var AAllow: Boolean);
var
  editTipStor: Boolean;
begin
  editTipStor := True;
  //Urejanje tipa storitve je možno samo èe gre za Vse vrste opomb ali pa Opombe na storitvah
  if AItem = grdMicePredlOp_tvFILTER2 then
  begin
    if grdMicePredlOp_tv.DataController.Values[grdMicePredlOp_tv.Controller.FocusedRecordIndex, grdMicePredlOp_tvFILTER1.Index] <> Null
      then editTipStor := (Integer(grdMicePredlOp_tv.DataController.Values[grdMicePredlOp_tv.Controller.FocusedRecordIndex, grdMicePredlOp_tvFILTER1.Index]) = 0) or
                          (Integer(grdMicePredlOp_tv.DataController.Values[grdMicePredlOp_tv.Controller.FocusedRecordIndex, grdMicePredlOp_tvFILTER1.Index]) = 2);
  end;
  AAllow := editTipStor;
end;

procedure TdlgMiceNastavitve.grdMicePredlOp_tvFocusedRecordChanged(Sender: TcxCustomGridTableView; APrevFocusedRecord, AFocusedRecord: TcxCustomGridRecord;
  ANewItemRecordFocusingChanged: Boolean);
begin
  VidnostGumbov_PredlogeOpomb;
end;

procedure TdlgMiceNastavitve.grdMiceStoritveExit(Sender: TObject);
begin
  if dmMICE.sqlStoritveNast.State in [dsEdit, dsInsert] then
  begin
    dmMICE.sqlStoritveNast.Post;
  end;
end;

procedure TdlgMiceNastavitve.grdMiceStoritve_tvCustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
  var ADone: Boolean);
begin
  if (AViewInfo.GridRecord.Values[TcxGridDBTableView(Sender).GetColumnByFieldName('V_UPORABI').Index] = Null) or
     (AViewInfo.GridRecord.Values[TcxGridDBTableView(Sender).GetColumnByFieldName('V_UPORABI').Index] = 0)
    then ACanvas.Font.Color := frmStyles.styleStornoVrstica.TextColor;
end;

procedure TdlgMiceNastavitve.grdMiceStoritve_tvDESTINACIJA_IDGetProperties(Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AProperties: TcxCustomEditProperties);
begin
  if (ARecord is TcxGridFilterRow) then
    AProperties := cxEditRepository1TextItem1.Properties;
end;

procedure TdlgMiceNastavitve.grdMiceStoritve_tvDESTINACIJA_IDPropertiesEditValueChanged(Sender: TObject);
var
  Edit: TcxCustomEdit;
begin
  inherited;
  // Shranimo vrednost v grid
  Edit := Sender as TcxCustomEdit;
  Edit.PostEditValue;

  // Ko se spremeni vrednost v destinaciji se mora resetirat vrednost v obratu, ker lahko ostane napaèna vrednost not
  grdMiceStoritve_tv.DataController.SetEditValue(grdMiceStoritve_tvSTRM_ID.Index, 0, evsValue);
end;

procedure TdlgMiceNastavitve.grdMiceStoritve_tvFocusedRecordChanged(Sender: TcxCustomGridTableView; APrevFocusedRecord, AFocusedRecord: TcxCustomGridRecord;
  ANewItemRecordFocusingChanged: Boolean);
begin
  VidnostGumbov_Storitve;
  PripraviPredlogeOpomb;
end;

procedure TdlgMiceNastavitve.grdMiceStoritve_tvInitEdit(Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit);
var
  destinacijaValue: Variant;
  colDestinacijaIndex: Integer;
  DC: TcxGridDBDataController;
  LGrid:TcxCustomLookupDBGrid;
  colDestinacijaID, colStrMesto: TcxLookupDBGridColumn;
begin
  // ComboBoxu z obrati nastavimo filter da prikazuje samo tiste obrate, ki pripadajo izbrani destinaciji
  // Preskoèimo tudi filtervrstico, ker tam ni comba in bi vrnilo napako
  if (not grdMiceStoritve_tv.Controller.IsFilterRowFocused) and (AItem = grdMiceStoritve_tvSTRM_ID) then
  begin

    // Èe je globalno nastavljena ena destinacija upoštevajmo samo nastavitev iz inija.
    DC := TcxGridDBDataController(Sender.DataController);

    colDestinacijaIndex := DC.GetItemByFieldName('DESTINACIJA_ID').Index;
    destinacijaValue := VarToStr(DC.Values[DC.FocusedRecordIndex, colDestinacijaIndex]);

    LGrid := TcxLookupComboBox(AEdit).ActiveProperties.Grid;
    if Assigned(LGrid) then
    begin
      if (destinacijaValue <> '0') and (destinacijaValue <> '') then
      begin
        colDestinacijaID := LGrid.Columns.ColumnByFieldName('DESTINACIJA_ID');
        colStrMesto := LGrid.Columns.ColumnByFieldName('STRM_ID');
        LGrid.DataController.Filter.Root.Clear;
        LGrid.DataController.Filter.Root.BoolOperatorKind := fboOr;
        LGrid.DataController.Filter.Root.AddItem(colStrMesto, foEqual, '0', '0'); // Opcija vsa stroškovna mesta
        LGrid.DataController.Filter.Root.AddItem(colDestinacijaID, foEqual, destinacijaValue, VarToStr(destinacijaValue)); // Izbrana destinacija
        LGrid.DataController.Filter.Active := True;
      end else
      begin
        LGrid.DataController.Filter.Clear;
        LGrid.DataController.Filter.Active := False;
      end;
    end;
  end;
end;

procedure TdlgMiceNastavitve.grdMiceStoritve_tvSTRM_IDGetProperties(Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AProperties: TcxCustomEditProperties);
begin
  if (ARecord is TcxGridFilterRow) then
    AProperties := cxEditRepository1TextItem1.Properties;
end;

procedure TdlgMiceNastavitve.grdMiceTipExit(Sender: TObject);
begin
  if dmMICE.sqlTip.State in [dsEdit, dsInsert] then
  begin
    dmMICE.sqlTip.Post;
    // Combo na storitvah
    NastaviComboTip;
  end;
end;

procedure TdlgMiceNastavitve.grdMiceTip_tvCustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
  var ADone: Boolean);
begin
  if (AViewInfo.GridRecord.Values[TcxGridDBTableView(Sender).GetColumnByFieldName('TIP').Index] = Null) or
     (AViewInfo.GridRecord.Values[TcxGridDBTableView(Sender).GetColumnByFieldName('TIP').Index] = 0)
    then ACanvas.Font.Color := frmStyles.styleStornoVrstica.TextColor;
end;

procedure TdlgMiceNastavitve.grdMiceTip_tvDataControllerDataChanged(Sender: TObject);
begin
  VidnostGumbov_TipiStoritev;
end;

procedure TdlgMiceNastavitve.grdMiceTip_tvSelectionChanged(Sender: TcxCustomGridTableView);
begin
  VidnostGumbov_TipiStoritev;
end;

procedure TdlgMiceNastavitve.grdTipPostExit(Sender: TObject);
begin
  if dmMICE.sqlTipPostNast.State in [dsEdit, dsInsert] then
  begin
    dmMICE.sqlTipPostNast.Post;
  end;
end;

procedure TdlgMiceNastavitve.grdTipPost_tvSelectionChanged(Sender: TcxCustomGridTableView);
begin
  VidnostGumbov_TipPostavitve;
end;

procedure TdlgMiceNastavitve.NastaviComboTip;
var
  //sqlTipQry: TFDQuery;
//  dsTip, dsTipPredlogeOp: TDataSource;
  sel: Variant;
  sqlText: string;
begin
//  sel := cbTip.EditValue;
//
//  // Kreiramo query za tipe storitev z dodatkom izbire vseh storitev
//  sqlTipQry := TFDQuery.Create(nil);
//  try
//    sqlTipQry.ConnectionName := 'DBRECEPC';
//    sqlTipQry.SQL.Text := 'SELECT 0 AS MICE_TIP_ID, ''VSI TIPI STORITEV'' AS NAZIV, 0 AS TIP, 0 AS PRIKAZ_NA_PLAHTI_DANE, 0 AS FAKTURA_DANE, 0 AS SORT ';
//    if not MSSQL then sqlTipQry.SQL.Text := sqlTipQry.SQL.Text + ' FROM DUAL';
//    sqlTipQry.SQL.Text := sqlTipQry.SQL.Text + ' UNION ALL ' + dmMICE.sqlTip.SQL.Text;
//    sqlTipQry.Active := True;
//
//    dsTip := TDataSource.Create(nil);
//    dsTip.DataSet := sqlTipQry;
//
//    cbTip.Properties.ListSource := dsTip;
//
//    sqlTipAll.Close;
//    sqlTipAll.SQL.Text := sqlTipQry.SQL.Text;
//    sqlTipAll.Active := True;
//
//    if sel = Null
//      then cbTip.EditValue := 0
//      else cbTip.EditValue := sel;
//  finally
//    FreeAndNil(sqlTipQry);
//  end;

  sel := cbTip.EditValue;
  sqlText := 'SELECT 0 AS MICE_TIP_ID, ''VSI TIPI STORITEV'' AS NAZIV, 0 AS TIP, 0 AS PRIKAZ_NA_PLAHTI_DANE, 0 AS FAKTURA_DANE, 0 AS SORT ';
  if not MSSQL then
    sqlText := sqlText + ' FROM DUAL';
  sqlText := sqlText + ' UNION ALL ' + dmMICE.sqlTip.SQL.Text;
  sqlTipAll.Close;
  sqlTipAll.SQL.Text := sqlText;
  sqlTipAll.Active := True;
  cbTip.Properties.ListSource := dsTipAll;
  if VarIsNull(sel) then
    cbTip.EditValue := 0
  else
    cbTip.EditValue := sel;
end;

procedure TdlgMiceNastavitve.pnlMiceStoritveOpombeHTMLExit(Sender: TObject);
//var
//  htmlStorOpomba1, htmlStorOpomba2: WideString;
begin
  ShraniHTMLOpombeStoritev;

//  if Assigned(htmlEditorStoritveOpomba1Local) then
//  begin
//    dmMICE.memStoritveOpomba1HTMLnastContent :=  htmlEditorStoritveOpomba1Local.editorHTML.Doc.InnerHTML;
//    // Da sproži post na datasetu
//    if (dmMICE.sqlStoritveNast.State in [dsBrowse]) then dmMICE.sqlStoritveNast.Edit;
//  end;
//  if Assigned(htmlEditorStoritveOpomba2Local) then
//  begin
//    dmMICE.memStoritveOpomba2HTMLnastContent :=  htmlEditorStoritveOpomba2Local.editorHTML.Doc.InnerHTML;
//    // Da sproži post na datasetu
//    if (dmMICE.sqlStoritveNast.State in [dsBrowse]) then dmMICE.sqlStoritveNast.Edit;
//  end;

//  htmlStorOpomba1 := dmMICE.PocistiHTML(htmlEditorStoritveOpomba1Local.editorHTML.Doc.InnerHTML);
//  if memOpomba1HTML <> htmlStorOpomba1 then
//  begin
//    if (dmMICE.sqlStoritveNast.State in [dsInsert, dsEdit]) = False then dmMICE.sqlStoritveNast.Edit;
//    if (htmlEditorStoritveOpomba1Local.editorHTML.Doc.InnerHTML <> '<p>&nbsp;</p>') and (htmlEditorStoritveOpomba1Local.editorHTML.Doc.InnerHTML <> '<body><p>&nbsp;</p></body>')
//      then dmMICE.sqlStoritveNast.FieldByName('OPOMBA').AsWideString := htmlStorOpomba1
//      else dmMICE.sqlStoritveNast.FieldByName('OPOMBA').AsWideString := '';
//  end;
//
//  htmlStorOpomba2 := dmMICE.PocistiHTML(htmlEditorStoritveOpomba2Local.editorHTML.Doc.InnerHTML);
//  if memOpomba2HTML <> htmlStorOpomba2 then
//  begin
//    if (dmMICE.sqlStoritveNast.State in [dsInsert, dsEdit]) = False then dmMICE.sqlStoritveNast.Edit;
//    if (htmlEditorStoritveOpomba2Local.editorHTML.Doc.InnerHTML <> '<p>&nbsp;</p>') and (htmlEditorStoritveOpomba2Local.editorHTML.Doc.InnerHTML <> '<body><p>&nbsp;</p></body>')
//      then dmMICE.sqlStoritveNast.FieldByName('OPOMBA2').AsWideString := htmlStorOpomba2
//      else dmMICE.sqlStoritveNast.FieldByName('OPOMBA2').AsWideString := '';
//  end;
//
//  if (dmMICE.sqlStoritveNast.State in [dsInsert, dsEdit]) then dmMICE.sqlStoritveNast.Post;
end;

procedure TdlgMiceNastavitve.pnlPredOpHTMLExit(Sender: TObject);
begin
  ShraniHTMLOpombePredloge;

//  if Assigned(htmlEditorOpomba1Local) then
//  begin
//    dmMICE.memOpombaHTMLeditorContent := htmlEditorOpomba1Local.editorHTML.Doc.InnerHTML;
//    // Da sproži post na datasetu
//    if (dmMICE.sqlPredlOpNast.State in [dsBrowse]) then dmMICE.sqlPredlOpNast.Edit;
//    dmMICE.sqlPredlOpNast.Post;
//  end;
end;

procedure TdlgMiceNastavitve.NastaviComboStrMesto;
var
  sqlStrmQry: TFDQuery;
  dsStrm: TDataSource;
  sel: Variant;
begin

  sel := cbStrMesto.EditValue;

  // Kreiramo query za tipe storitev z dodatkom izbire vseh storitev
  sqlStrmQry := TFDQuery.Create(nil);
  sqlStrmQry.ConnectionName := 'DBRECEPC';
  sqlStrmQry.SQL.Text := 'SELECT 0 AS STRM_ID, ''VSA STROŠKOVNA MESTA'' AS NAZIV, 0 AS TIP_STR_MESTO, '' '' AS TIP_STR_MESTO_NAZIV, 0 AS DESTINACIJA_ID, '' '' AS FIRMA ';
  if not MSSQL then sqlStrmQry.SQL.Text := sqlStrmQry.SQL.Text + ' FROM DUAL';
  sqlStrmQry.SQL.Text := sqlStrmQry.SQL.Text + ' UNION ALL ' + dmMICE.sqlStrMesto.SQL.Text;
  sqlStrmQry.Active := True;

  dsStrm := TDataSource.Create(nil);
  dsStrm.DataSet := sqlStrmQry;

  // Na View nastavimo novi dataset
  dmMICE.strMestoAll_tv.DataController.DataSource := dsStrm;

  if sel = Null
    then cbStrMesto.EditValue := 0
    else cbStrMesto.EditValue := sel;

end;

procedure TdlgMiceNastavitve.VidnostGumbov_TipiStoritev;
var
  act: Boolean;
  sel: Integer;
begin
  act := g_prio_UrejanjeKongresov and (dmMICE.sqlTip.Active = True);
  sel := grdMiceTip_tv.Controller.SelectedRowCount;

  btTipStorDodaj.Enabled := act;
  btTipStorUredi.Enabled := act and (sel = 1);
  btTipStorKopiraj.Enabled := act and (sel = 1);
  btTipStorBrisi.Enabled := act and (sel = 1);

  grdMiceTip_tv.OptionsData.Editing := g_prio_UrejanjeKongresov;

end;

procedure TdlgMiceNastavitve.VidnostGumbov_Storitve;
var
  act: Boolean;
  sel: Integer;
begin
  act := g_prio_UrejanjeKongresov and (dmMICE.sqlStoritveNast.Active = True);
  sel := grdMiceStoritve_tv.Controller.SelectedRowCount;

  btStorDodaj.Enabled := act;
  btStorUredi.Enabled := act and (sel = 1);
  btStorKopiraj.Enabled := act and (sel = 1);
  btStorBrisi.Enabled := act and (sel = 1);

  memOpomba1HTML := dmMICE.sqlStoritveNast.FieldByName('OPOMBA').AsString;
  memOpomba2HTML := dmMICE.sqlStoritveNast.FieldByName('OPOMBA2').AsString;

  if Assigned(htmlEditorStoritveOpomba1Local) then
  begin
    if dmMICE.sqlStoritveNast.FieldByName('OPOMBA').AsString <> '' then
    begin
      htmlEditorStoritveOpomba1Local.editorHTML.LoadFromString(dmMICE.sqlStoritveNast.FieldByName('OPOMBA').AsString);
      htmlEditorStoritveOpomba1Local.editorHTML.Doc.InnerHTML := dmMICE.sqlStoritveNast.FieldByName('OPOMBA').AsString;
      htmlEditorStoritveOpomba1Local.tabHTMLPreview.TabVisible := False;
    end else
    begin
      htmlEditorStoritveOpomba1Local.editorHTML.LoadFromString('<p>&nbsp;</p>');
      htmlEditorStoritveOpomba1Local.editorHTML.Doc.InnerHTML := '<p>&nbsp;</p>';
      htmlEditorStoritveOpomba1Local.tabHTMLPreview.TabVisible := False;
    end;
    htmlEditorStoritveOpomba1Local.tabHTMLEdit.Enabled := g_prio_UrejanjeKongresov and act and
                                                          ((sel = 1) or (dmMICE.sqlStoritveNast.State in [dsInsert]));
  end;

  if Assigned(htmlEditorStoritveOpomba2Local) then
  begin
    if dmMICE.sqlStoritveNast.FieldByName('OPOMBA2').AsString <> '' then
    begin
      htmlEditorStoritveOpomba2Local.editorHTML.LoadFromString(dmMICE.sqlStoritveNast.FieldByName('OPOMBA2').AsString);
      htmlEditorStoritveOpomba2Local.editorHTML.Doc.InnerHTML := dmMICE.sqlStoritveNast.FieldByName('OPOMBA2').AsString;
      htmlEditorStoritveOpomba2Local.tabHTMLPreview.TabVisible := False;
    end else
    begin
      htmlEditorStoritveOpomba2Local.editorHTML.LoadFromString('<p>&nbsp;</p>');
      htmlEditorStoritveOpomba2Local.editorHTML.Doc.InnerHTML := '<p>&nbsp;</p>';
      htmlEditorStoritveOpomba2Local.tabHTMLPreview.TabVisible := False;
    end;
    htmlEditorStoritveOpomba2Local.tabHTMLEdit.Enabled := g_prio_UrejanjeKongresov and act and
                                                          ((sel = 1) or (dmMICE.sqlStoritveNast.State in [dsInsert]));
  end;

  grdMiceStoritve_tv.OptionsData.Editing := g_prio_UrejanjeKongresov;
end;

procedure TdlgMiceNastavitve.VidnostGumbov_Lokacije;
var
  act: Boolean;
  sel: Integer;
begin
  act := g_prio_UrejanjeKongresov and (dmMICE.sqlLokacijaNast.Active = True);
  sel := grdLokacije_tv.Controller.SelectedRowCount;

  btLokacijeDodaj.Enabled := act;
  btLokacijeUredi.Enabled := act and (sel = 1);
  btLokacijeKopiraj.Enabled := act and (sel = 1);
  btLokacijeBrisi.Enabled := act and (sel = 1);

  grdLokacije_tv.OptionsData.Editing := g_prio_UrejanjeKongresov;
end;

procedure TdlgMiceNastavitve.VidnostGumbov_TipPostavitve;
var
  act: Boolean;
  sel: Integer;
begin
  act := g_prio_UrejanjeKongresov and (dmMICE.sqlTipPostNast.Active = True);
  sel := grdTipPost_tv.Controller.SelectedRowCount;

  btTipPostDodaj.Enabled := act;
  btTipPostUredi.Enabled := act and (sel = 1);
  btTipPostKopiraj.Enabled := act and (sel = 1);
  btTipPostBrisi.Enabled := act and (sel = 1);

  grdTipPost_tv.OptionsData.Editing := g_prio_UrejanjeKongresov;
end;

procedure TdlgMiceNastavitve.VidnostGumbov_PredlogeOpomb;
var
  act: Boolean;
  sel: Integer;
begin
  act := g_prio_UrejanjeKongresov and (dmMICE.sqlPredlOpNast.Active = True);
  sel := grdMicePredlOp_tv.Controller.SelectedRowCount;

  btPredOpDodaj.Enabled := act;
  btPredOpUredi.Enabled := act and (sel = 1);
  btPredOpKopiraj.Enabled := act and (sel = 1);
  btPredOpBrisi.Enabled := act and (sel = 1);

  dmMICE.memOpombaHTMLnast := dmMICE.sqlPredlOpNast.FieldByName('OPIS').AsString;
  dmMICE.memOpombaHTMLeditorContent := dmMICE.sqlPredlOpNast.FieldByName('OPIS').AsString;
  if dmMICE.sqlPredlOpNast.FieldByName('OPIS').AsString <> '' then
  begin
    htmlEditorOpomba1Local.editorHTML.LoadFromString(dmMICE.sqlPredlOpNast.FieldByName('OPIS').AsString);
    htmlEditorOpomba1Local.editorHTML.Doc.InnerHTML := dmMICE.sqlPredlOpNast.FieldByName('OPIS').AsString;
    htmlEditorOpomba1Local.tabHTMLPreview.TabVisible := False;
  end else
  begin
    htmlEditorOpomba1Local.editorHTML.LoadFromString('<p>&nbsp;</p>');
    htmlEditorOpomba1Local.editorHTML.Doc.InnerHTML := '<p>&nbsp;</p>';
    htmlEditorOpomba1Local.tabHTMLPreview.TabVisible := False;
  end;

  htmlEditorOpomba1Local.tabHTMLEdit.Enabled := g_prio_UrejanjeKongresov and act and
                                                ((sel = 1) or (dmMICE.sqlPredlOpNast.State in [dsInsert]));

  grdMicePredlOp_tv.OptionsData.Editing := g_prio_UrejanjeKongresov;
end;

procedure TdlgMiceNastavitve.PripraviPredlogeOpomb;
var
  dmSQL1: TdmSQL;
  mi: TMenuItem;
begin
  pmOpombePredloga.Items.Clear;
  if dmMICE.sqlStoritveNastMICE_TIP_ID.AsString <> '' then
  begin
    dmSQL1 := TdmSQL.Create(Self);
    try
      // TIP_NAST = 2 nastavitve predlog opomb
      dmSQL1.Query('SELECT MICE_NASTAVITEV_AI, NAZIV FROM MICE_NASTAVITVE WHERE TIP_NAST = 2 AND (FILTER1 = 0 OR FILTER1 = 2) AND (FILTER2 = 0 OR FILTER2 =' + dmMICE.sqlStoritveNastMICE_TIP_ID.AsString + ') AND V_UPORABI = 1 ORDER BY SORT', 'DBRECEPC');

      if not dmSQL1.Prazno then
      begin
        while not dmSQL1.SQL.Eof do
        begin
          mi := TMenuItem.Create(pmOpombePredloga);
          mi.Caption := dmSQL1.SQL.FieldByName('NAZIV').AsString;
          mi.Name := 'PREDLOGA' + dmSQL1.SQL.FieldByName('MICE_NASTAVITEV_AI').AsString;
          mi.GroupIndex := 1;
          mi.OnClick := pmOpombepredlogaNASLOVClick;
          pmOpombePredloga.Items.Add(mi);
          dmSQL1.SQL.Next;
        end;
      end else
      begin
        mi := TMenuItem.Create(pmOpombePredloga);
        mi.Caption := 'Nobena predloga opomb ni nastavljena';
        mi.Name := 'PRAZNO';
        mi.GroupIndex := 1;
        pmOpombePredloga.Items.Add(mi);
      end;
    finally
      FreeAndNil(dmSQL1);
    end;
  end;
end;


procedure TdlgMiceNastavitve.pmOpombepredlogaNASLOVClick(Sender: TObject);
var
  i, recId, dokId, predlogaAi, tip_posiljanja: Integer;
  predlogaMeni: string;

  dmSQL1: TdmSQL;
  s: WideString;
begin

  // Katera predloga je bila izbrana
  predlogaMeni := (Sender as TMenuItem).Name;
  if not predlogaMeni.StartsWith('PREDLOGA') then Exit;
  predlogaAi := StrToInt(predlogaMeni.Substring(8));

  if (predlogaAi > 0) then
  begin
    dmSQL1 := TdmSQL.Create(Self);
    try
      dmSQL1.Query('SELECT OPIS FROM MICE_NASTAVITVE WHERE MICE_NASTAVITEV_AI = ' + IntToStr(predlogaAi) , 'DBRECEPC');
      s := '';
      if not dmSQL1.Prazno then
      begin
        s := dmSQL1.SQL.Fields[0].AsWideString;
      end;
      if pcStoritveOpomba.TabIndex = 0 then // Opomba 1
      begin
        if Assigned(htmlEditorStoritveOpomba1Local) then
        begin
          htmlEditorStoritveOpomba1Local.editorHTML.AddHTMLAtCursor(s);
        end;
      end
      else if pcStoritveOpomba.TabIndex = 1 then // Opomba 2
      begin
        if Assigned(htmlEditorStoritveOpomba2Local) then
        begin
          htmlEditorStoritveOpomba2Local.editorHTML.AddHTMLAtCursor(s);
        end;
      end;
    finally
      FreeAndNil(dmSQL1);
    end;
  end;
end;


procedure TdlgMiceNastavitve.ShraniHTMLOpombeStoritev;
var
  htmlStorOpomba1, htmlStorOpomba2: WideString;
begin
  if not dmMICE.sqlStoritveNast.Active then Exit;
  if dmMICE.sqlStoritveNast.IsEmpty and not (dmMICE.sqlStoritveNast.State in [dsInsert, dsEdit]) then Exit;
  if Assigned(htmlEditorStoritveOpomba1Local) then
  begin
    htmlStorOpomba1 := dmMICE.PocistiHTML(htmlEditorStoritveOpomba1Local.editorHTML.Doc.InnerHTML);
    if memOpomba1HTML <> htmlStorOpomba1 then
    begin
      if not (dmMICE.sqlStoritveNast.State in [dsInsert, dsEdit]) then
        dmMICE.sqlStoritveNast.Edit;
      if (htmlEditorStoritveOpomba1Local.editorHTML.Doc.InnerHTML <> '<p>&nbsp;</p>') and
         (htmlEditorStoritveOpomba1Local.editorHTML.Doc.InnerHTML <> '<body><p>&nbsp;</p></body>') then
        dmMICE.sqlStoritveNast.FieldByName('OPOMBA').AsWideString := htmlStorOpomba1
      else
        dmMICE.sqlStoritveNast.FieldByName('OPOMBA').AsWideString := '';
      memOpomba1HTML := htmlStorOpomba1;
    end;
  end;
  if Assigned(htmlEditorStoritveOpomba2Local) then
  begin
    htmlStorOpomba2 := dmMICE.PocistiHTML(htmlEditorStoritveOpomba2Local.editorHTML.Doc.InnerHTML);
    if memOpomba2HTML <> htmlStorOpomba2 then
    begin
      if not (dmMICE.sqlStoritveNast.State in [dsInsert, dsEdit]) then
        dmMICE.sqlStoritveNast.Edit;
      if (htmlEditorStoritveOpomba2Local.editorHTML.Doc.InnerHTML <> '<p>&nbsp;</p>') and
         (htmlEditorStoritveOpomba2Local.editorHTML.Doc.InnerHTML <> '<body><p>&nbsp;</p></body>') then
        dmMICE.sqlStoritveNast.FieldByName('OPOMBA2').AsWideString := htmlStorOpomba2
      else
        dmMICE.sqlStoritveNast.FieldByName('OPOMBA2').AsWideString := '';
      memOpomba2HTML := htmlStorOpomba2;
    end;
  end;
  if dmMICE.sqlStoritveNast.State in [dsInsert, dsEdit] then
    dmMICE.sqlStoritveNast.Post;
end;

procedure TdlgMiceNastavitve.ShraniHTMLOpombePredloge;
var
  rawHtml: string;
  cistHtml: WideString;
begin
  if not Assigned(htmlEditorOpomba1Local) then Exit;
  if not dmMICE.sqlPredlOpNast.Active then Exit;
  if dmMICE.sqlPredlOpNast.IsEmpty and not (dmMICE.sqlPredlOpNast.State in [dsInsert, dsEdit]) then Exit;
  rawHtml := htmlEditorOpomba1Local.editorHTML.Doc.InnerHTML;
  cistHtml := dmMICE.PocistiHTML(rawHtml);
  if (dmMICE.memOpombaHTMLnast <> cistHtml) or (dmMICE.sqlPredlOpNast.State in [dsInsert, dsEdit]) then
  begin
    dmMICE.memOpombaHTMLeditorContent := rawHtml;
    if dmMICE.sqlPredlOpNast.State in [dsBrowse] then
      dmMICE.sqlPredlOpNast.Edit;
    dmMICE.sqlPredlOpNast.Post;
    dmMICE.memOpombaHTMLnast := cistHtml;
  end;
end;

end.
