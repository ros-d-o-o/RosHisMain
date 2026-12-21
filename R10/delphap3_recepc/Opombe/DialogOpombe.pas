unit DialogOpombe;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DialogOsnova, cxGraphics, cxLookAndFeels, cxLookAndFeelPainters,
  Menus, dxSkinsCore, dxSkinOffice2010Blue, StdCtrls, cxButtons, ExtCtrls,
  cxControls, cxStyles, dxSkinscxPCPainter, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  cxContainer, cxCheckBox, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxDBEdit,
  cxCalendar, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxMemo,StrUtils,
  Buttons, ComCtrls, DataOpombe, cxSplitter, cxNavigator, cxBlobEdit,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxSkinOffice2010Silver, dxDateRanges;


type
  TdlgOpombe = class(TdlgOsnova)
    pnlNabor: TPanel;
    pnlSpodaj: TPanel;
    Panel2: TPanel;
    grdw: TcxGridDBTableView;
    grd_lvl: TcxGridLevel;
    grd: TcxGrid;
    chkTipOpombe: TcxCheckBox;
    chkDatum: TcxCheckBox;
    grdwAI: TcxGridDBColumn;
    grdwIZVOR_ID: TcxGridDBColumn;
    grdwNAZIV_IZVOR: TcxGridDBColumn;
    grdwID: TcxGridDBColumn;
    grdwID_D: TcxGridDBColumn;
    grdwTIP_ID: TcxGridDBColumn;
    grdwNAZIV_TIPA: TcxGridDBColumn;
    grdwDATUM_VPISA: TcxGridDBColumn;
    grdwDATUM_VELJ_OD: TcxGridDBColumn;
    grdwDATUM_VELJ_DO: TcxGridDBColumn;
    grdwOSEBA_ID: TcxGridDBColumn;
    grdwNAZIV_OSEBA: TcxGridDBColumn;
    cbTipOpombe: TcxLookupComboBox;
    btnRefresh: TcxButton;
    btnDelete: TcxButton;
    btnNew: TcxButton;
    pnlS_Top: TPanel;
    pnlS_Bottom: TPanel;
    Label2: TLabel;
    lbl_izvor: TLabel;
    lbl_tip: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    lbl_veljavnost: TLabel;
    curOpomba: TcxDBMemo;
    btnPost: TcxButton;
    btnZavihek: TcxButton;
    btnCancelChanges: TcxButton;
    cxSplitter1: TcxSplitter;
    grdwOPOMBA: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure chkTipOpombePropertiesChange(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cbTipOpombePropertiesChange(Sender: TObject);
    procedure btnRefreshClick(Sender: TObject);
    procedure btnPostClick(Sender: TObject);
    procedure grdwEditChanged(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem);
    procedure grdwFocusedRecordChanged(Sender: TcxCustomGridTableView;
      APrevFocusedRecord, AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure btnZavihekClick(Sender: TObject);
    procedure btnNewClick(Sender: TObject);
    procedure grdwNAZIV_TIPAPropertiesEditValueChanged(Sender: TObject);
    procedure curOpombaEditing(Sender: TObject; var CanEdit: Boolean);
    procedure grdwEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure btnCancelChangesClick(Sender: TObject);
    procedure btnDeleteClick(Sender: TObject);
    procedure grdwCustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var FDone: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure chkDatumPropertiesChange(Sender: TObject);
    procedure FormDeactivate(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
    procedure PripraviUrejanje();
  public
    { Public declarations }
    procedure RefreshOpombe();
    procedure SetZapisIzvor(izvor : TIzvor);
    procedure SetTip(tip_id : integer);
    procedure SetIzvor(izvor : integer);
    procedure SetID(ID,ID_D : integer);
    var ZapisIzvor : TIzvor; // integer;
    var TrenutniTip : integer;
    var TrenutniIzvor : integer;
    var TrenutniID,TrenutniID_D : integer;
    var FormLoaded : boolean;
  end;

var
  dlgOpombe: TdlgOpombe;

implementation

{$R *.dfm}

uses Globals,DataKronologija, Global_params;

procedure TdlgOpombe.SetZapisIzvor(izvor : TIzvor);
begin
  ZapisIzvor := izvor;
//  RefreshOpombe();
end;

procedure TdlgOpombe.SetIzvor(izvor : integer);
begin
  TrenutniIzvor := izvor;
//  RefreshOpombe();
end;

procedure TdlgOpombe.SetTip(tip_id : integer);
begin
  dmOpombe.tblTipOpombe.Locate('TIP_ID',tip_id,[]);
  chkTipOpombe.Checked := true;
  cbTipOpombe.EditValue := dmOpombe.tblTipOpombeNAZIV.AsString;
//  RefreshOpombe;
end;

procedure TdlgOpombe.SetID(ID,ID_D : integer);
begin
  TrenutniID := ID;
  TrenutniID_D := ID_D
//  RefreshOpombe();
end;

procedure TdlgOpombe.RefreshOpombe();
var TrenutniTip : integer;
begin
  if(FormLoaded) then
  begin
    if(chkTipOpombe.Checked) then
    begin
      TrenutniTip := dmOpombe.tblTipOpombe.FieldByName('TIP_ID').AsInteger;
      dmOpombe.PripraviOpombe(ZapisIzvor,TrenutniID,TrenutniID_D,TrenutniIzvor,TrenutniTip,chkDatum.Checked,g_ModulOpombe_SortirajPoHISOpombe);
    end
    else
    begin
      dmOpombe.PripraviOpombe(ZapisIzvor,TrenutniID,TrenutniID_D,TrenutniIzvor,0,chkDatum.Checked,g_ModulOpombe_SortirajPoHISOpombe);
    end;
  end;
end;

procedure TdlgOpombe.btnCancelChangesClick(Sender: TObject);
begin
  inherited;
  dmOpombe.tblNaborOpombe.Cancel;
  btnPost.Enabled := false;
  btnCancelChanges.Enabled := false;
end;

procedure TdlgOpombe.btnDeleteClick(Sender: TObject);
begin
  inherited;
  if (MessageDlg('Ali res želite IZBRISATI trenutno izbrano OPOMBO?',mtConfirmation, mbOKCancel, 0) = mrOK) then
  begin
    dmKronologija.VpisiKronologijo(0,tekocaoseba,Now(),'CENIKI - Brisanje opombe - AI:' + dmOpombe.tblNaborOpombeAI.AsString + ' - ' + dmOpombe.tblNaborOpombeIZVOR_ID.AsString + ' ' + dmOpombe.tblNaborOpombeNAZIV_IZVOR.AsString + ' , ' + dmOpombe.tblNaborOpombeID.AsString + ',' + dmOpombe.tblNaborOpombeTIP_ID.AsString + ' ' + dmOpombe.tblNaborOpombeNAZIV_TIPA.AsString + ' DatVelj:' + dmOpombe.tblNaborOpombeDATUM_VELJ_OD.AsString + '-' + dmOpombe.tblNaborOpombeDATUM_VELJ_DO.AsString + ' Zaè.Opombe: ' + LeftStr(dmOpombe.tblNaborOpombeOPOMBA.AsString,30));
    dmOpombe.tblNaborOpombe.Delete;
  end;
end;

procedure TdlgOpombe.btnNewClick(Sender: TObject);
var
 CurCol:TcxGridDBColumn;
 curAI : integer;
begin
  inherited;
  dmOpombe.AppendRecordOpomba(grdw,TrenutniIzvor,TrenutniID,TrenutniID_D);
  RefreshOpombe();
end;

procedure TdlgOpombe.btnPostClick(Sender: TObject);
begin
  inherited;
  if(dmOpombe.tblNaborOpombeTIP_ID.AsInteger <> -1) then
  begin
    dmOpombe.tblNaborOpombe.Edit;
    dmOpombe.tblNaborOpombe.Post;

    btnPost.Enabled := false;
    btnCancelChanges.Enabled := false;
  end
  else
  begin
    ShowMessage('Prosim izberite tip opombe.');
    Abort;
  end;
end;

procedure TdlgOpombe.btnRefreshClick(Sender: TObject);
begin
  inherited;
  RefreshOpombe();
end;

procedure TdlgOpombe.btnZavihekClick(Sender: TObject);
begin
  inherited;
  if(pnlSpodaj.Visible)
  then pnlSpodaj.Visible := false
  else pnlSpodaj.Visible := true;
end;

procedure TdlgOpombe.cbTipOpombePropertiesChange(Sender: TObject);
begin
  inherited;
  dmOpombe.tblTipOpombe.Locate('NAZIV',cbTipOpombe.Text,[]);
  RefreshOpombe();
end;

procedure TdlgOpombe.chkDatumPropertiesChange(Sender: TObject);
begin
  inherited;
  RefreshOpombe();
end;

procedure TdlgOpombe.chkTipOpombePropertiesChange(Sender: TObject);
begin
  inherited;
  if(chkTipOpombe.Checked) then
  begin
    cbTipOpombe.Enabled := true;
  end
  else
  begin
    cbTipOpombe.Enabled := false;
  end;
  
  RefreshOpombe();
end;

procedure TdlgOpombe.curOpombaEditing(Sender: TObject; var CanEdit: Boolean);
begin
  inherited;
  btnPost.Enabled := true;
  btnCancelChanges.Enabled := true;
end;

procedure TdlgOpombe.FormClose(Sender: TObject; var Action: TCloseAction);
var stevecPraznih : integer;
var bPrazne : boolean;
begin
  inherited;
  //stevecPraznih := dmOpombe.PreveriSteviloPraznih;
  bPrazne := dmOpombe.tblNaborOpombe.Locate('TIP_ID',-1,[]);
  //if(stevecPraznih > 0) then
  if(bPrazne = true) then
  begin
    ShowMessage('Prosim vnesite tip opombe pri vseh opombah.');
    Abort;
  end;
  dlgOpombe.FormStyle := fsNormal;
end;

procedure TdlgOpombe.FormCreate(Sender: TObject);
begin
  if not (g_ModulOpombe) then
  begin
    Abort;
  end
  else
  begin
    inherited;
    FormLoaded := false;
    grdw.OnFocusedRecordChanged := nil;
  end;
end;

procedure TdlgOpombe.FormDeactivate(Sender: TObject);
begin
  inherited;
  dlgOpombe.FormStyle := fsStayOnTop;
end;

procedure TdlgOpombe.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_Escape : Close;
  end;
end;

procedure TdlgOpombe.FormKeyPress(Sender: TObject; var Key: Char);
begin
//  inherited;
end;

procedure TdlgOpombe.FormShow(Sender: TObject);
begin
  inherited;
//  cbTipOpombe.ItemIndex := 0;
  FormLoaded := true;

  RefreshOpombe();

  if(dmOpombe.tblNaborOpombe.RecordCount = 0) then
  begin
    lbl_izvor.Caption := '';
    lbl_tip.Caption := '';
    lbl_veljavnost.Caption := '';
  end;

  grdw.OnFocusedRecordChanged := grdwFocusedRecordChanged;

  PripraviUrejanje();

  dlgOpombe.FormStyle := fsNormal;

end;

procedure TdlgOpombe.grdwCustomDrawCell(Sender: TcxCustomGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
  var FDone: Boolean);
  var ColIdx : integer;
begin
  inherited;
  if AViewInfo.GridRecord.Selected then ACanvas.Brush.Color := clWebLightSkyBlue;

    ColIdx := grdw.DataController.GetItemByFieldName('TIP_ID').Index;


    if(AViewInfo.GridRecord.Values[ColIdx] = -1) then
    begin
      if not (grdw.Controller.IsFilterRowFocused) then ACanvas.Brush.Color := clWebLightCoral;
    end;
end;

procedure TdlgOpombe.grdwEditChanged(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem);
begin
  inherited;
  {
  if not (grdw.Controller.IsFilterRowFocused) then
  begin
    btnPost.Enabled := true;
    btnCancelChanges.Enabled := true;
  end;
  }
end;

procedure TdlgOpombe.grdwEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  if not (grdw.Controller.IsFilterRowFocused) then
  begin
    btnPost.Enabled := true;
    btnCancelChanges.Enabled := true;
  end;
end;

procedure TdlgOpombe.grdwFocusedRecordChanged(Sender: TcxCustomGridTableView;
  APrevFocusedRecord, AFocusedRecord: TcxCustomGridRecord;
  ANewItemRecordFocusingChanged: Boolean);
var PrevIndex : integer;
var ColTip : TcxGridDBColumn;
var bNajdoPrazno : boolean;
begin
  inherited;
  if(dmOpombe.tblNaborOpombe.Active = true) then
  begin
    bNajdoPrazno := dmOpombe.tblNaborOpombe.Locate('TIP_ID',0,[]);

    if (bNajdoPrazno) then
    begin
      ShowMessage('Prosim izberite Tip Opombe.');
      Abort;
    end
    else
    begin
      btnPost.Enabled := false;
      btnCancelChanges.Enabled := false;

      lbl_Izvor.Caption := dmOpombe.tblNaborOpombeNAZIV_IZVOR.AsString;
      lbl_Tip.Caption := dmOpombe.tblNaborOpombeNAZIV_TIPA.AsString;
      lbl_veljavnost.Caption := dmOpombe.tblNaborOpombeDATUM_VELJ_OD.AsString + ' - ' + dmOpombe.tblNaborOpombeDATUM_VELJ_DO.AsString;
    end;
  end;
end;

procedure TdlgOpombe.grdwNAZIV_TIPAPropertiesEditValueChanged(Sender: TObject);
var test : string;
begin
  inherited;
  if not (grdw.Controller.IsFilterRowFocused) then
  begin
    dmOpombe.tblTipOpombeList.Locate('NAZIV',VarToStr(TcxDBCombobox(Sender).EditValue),[]);
    dmOpombe.tblNaborOpombeTIP_ID.AsInteger := dmOpombe.tblTipOpombeListTIP_ID.AsInteger;
    dmOpombe.tblNaborOpombeNAZIV_TIPA.AsString := dmOpombe.tblTipOpombeListNAZIV.AsString;
  end;
end;

procedure TdlgOpombe.PripraviUrejanje;
begin
  if(g_prio_UrejanjeOpomb) then
  begin
    grdw.OptionsData.Editing := true;
    btnPost.Visible := true;
    btnCancelChanges.Visible := true;
    btnNew.Enabled := true;
    btnNew.Visible := true;
  end
  else
  begin
    grdw.OptionsData.Editing := false;
    btnPost.Enabled := false;
    btnPost.Visible := false;
    btnCancelChanges.Enabled := false;
    btnCancelChanges.Visible := false;
    btnNew.Enabled := false;
    btnNew.Visible := false;
  end;

  if(g_prio_BrisanjeOpomb) then
  begin
    btnDelete.Enabled := true;
    btnDelete.Visible := true;
  end
  else
  begin
    btnDelete.Enabled := false;
    btnDelete.Visible := false;
  end;
end;

end.
