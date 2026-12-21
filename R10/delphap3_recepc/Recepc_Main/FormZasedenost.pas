unit FormZasedenost;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, Menus, cxClasses, cxCustomData, cxStyles,
  cxCustomPivotGrid, cxDBPivotGrid, StdCtrls, cxButtons, cxTextEdit, cxMaskEdit, cxExportPivotGridLink,
  cxDropDownEdit, cxCalendar, Buttons, ExtCtrls, Vcl.ComCtrls, dxCore,
  cxDateUtils, dxSkinsCore, dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxPivotGridLnk, dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  dxBarBuiltInMenu, dxPScxGridLnk, dxPScxGridLayoutViewLnk, RzShellDialogs;

type
  TfrmZasedenost = class(TForm)
    Panel10: TPanel;
    Label7: TLabel;
    Label10: TLabel;
    btnRefresh: TButton;
    cxDateEdit1: TcxDateEdit;
    cxDateEdit2: TcxDateEdit;
    cxButton8: TcxButton;
    cxDBPivotGrid1: TcxDBPivotGrid;
    cxDBPivotGrid1NAZIV_HOT: TcxDBPivotGridField;
    cxDBPivotGrid1NAZIV_KAT: TcxDBPivotGridField;
    cxDBPivotGrid1NAZIV_TIP: TcxDBPivotGridField;
    cxDBPivotGrid1DATUM: TcxDBPivotGridField;
    cxDBPivotGrid1PROSTO: TcxDBPivotGridField;
    pnlBottom: TPanel;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TcxPivotGridReportLink;
    btPrint: TButton;
    RzButton2: TcxButton;
    save: TRzSaveDialog;
    procedure cxDateEdit1PropertiesEditValueChanged(Sender: TObject);
    procedure btnRefreshClick(Sender: TObject);
    procedure cxDBPivotGrid1CustomDrawCell(Sender: TcxCustomPivotGrid;
      ACanvas: TcxCanvas; AViewInfo: TcxPivotGridDataCellViewInfo;
      var FDone: Boolean);
    procedure cxButton8Click(Sender: TObject);
    procedure cxDBPivotGrid1CustomDrawColumnHeader(Sender: TcxCustomPivotGrid;
      ACanvas: TcxCanvas; AViewInfo: TcxPivotGridHeaderCellViewInfo;
      var FDone: Boolean);
    procedure cxDBPivotGrid1CustomDrawRowHeader(Sender: TcxCustomPivotGrid;
      ACanvas: TcxCanvas; AViewInfo: TcxPivotGridHeaderCellViewInfo;
      var FDone: Boolean);
    procedure btPrintClick(Sender: TObject);
    procedure RzButton2Click(Sender: TObject);
  private
    { Private declarations }
    Init : boolean;
    procedure PostaviInPrikaziZasedenost;
  public
    { Public declarations }
    procedure ObdelajZasedenost(pShowModal: Boolean); overload;
    procedure ObdelajZasedenost; overload;
  end;

var
  frmZasedenost: TfrmZasedenost;

implementation

uses DataZasedenost, RecpGlob, FormStylesRcp;

{$R *.dfm}

procedure TfrmZasedenost.ObdelajZasedenost;
begin
  ObdelajZasedenost(True);
end;

procedure TfrmZasedenost.ObdelajZasedenost(pShowModal: Boolean);
begin
  Init := true;
  cxDateEdit1.EditValue := Date;
  cxDateEdit2.EditValue := cxDateEdit1.EditValue+14;

  Init := false;
  PostaviInPrikaziZasedenost;

  if pShowModal
    then ShowModal
    else Show;
end;

procedure TfrmZasedenost.PostaviInPrikaziZasedenost;
var
  i : integer;
  OdObr, DoObr : integer;
  Destinac_str : string;
//  f:TcxFilterCriteriaItemList;
begin
  if Init then exit;

  OdObr := 1;
  DoObr := 9999999;

{  if Hoteli_str <> '' then begin
    dmSQL.Query('select MIN(STR_MESTO_ID) as OD_OBRATA, MAX(STR_MESTO_ID) as DO_OBRATA from HOTEL_STRM_KAT where HOTEL_ID in ('+Hoteli_str+')', 'dbRecepc');
    if not dmSQL.Prazno then begin
      OdObr := dmSQL.SQL.FieldByName('OD_OBRATA').AsInteger;
      DoObr := dmSQL.SQL.FieldByName('DO_OBRATA').AsInteger;
    end;
  end;
 }

 if Destinacija_prm <> 0 then
   Destinac_str := IntToStr(Destinacija_prm)
 else
   Destinac_str := '';


  dmZasedenost.PrikaziZasedenost(Destinac_str, OdObr,DoObr, cxDateEdit1.EditValue, cxDateEdit2.EditValue, 1,0,0);

    for i := 0 to cxDBPivotGrid1.FieldCount - 1 do
      if cxDBPivotGrid1.Fields[i].Area in [faColumn, farow] then
        cxDBPivotGrid1.Fields[i].ExpandAll;
  {  for i := 0 to pivot.FieldCount - 1 do
      if pivot.Fields[i].Area in [faColumn, farow] then
        pivot.Fields[i].CollapseAll;
    pivotexpanded := False; }
  //end;


//  cxDBPivotGrid1.DataController.Filter.FilterText:='NAZIV_HOT=''STR - HOTEL STRUNJAN (REC)''';
//  cxDBPivotGrid1.DataController.Filter.Active:=TRue;


end;

procedure TfrmZasedenost.RzButton2Click(Sender: TObject);
begin
  with save do
  begin
    filter     := 'xls|*.xls';
    defaultext := 'xls';
    FileName   := Caption + '.xls';
    if Execute then
    begin

      cxExportPivotGridToExcel(save.FileName, cxDBPivotGrid1, True, True, 'xls');
    end;

  end;
end;

procedure TfrmZasedenost.btnRefreshClick(Sender: TObject);
begin
  PostaviInPrikaziZasedenost;
end;

procedure TfrmZasedenost.btPrintClick(Sender: TObject);
begin
  dxComponentPrinter1Link1.Preview;
end;

procedure TfrmZasedenost.cxButton8Click(Sender: TObject);
begin
  Close;
end;

procedure TfrmZasedenost.cxDateEdit1PropertiesEditValueChanged(Sender: TObject);
begin
  if cxDateEdit2.EditValue <= cxDateEdit1.EditValue then
    cxDateEdit2.EditValue := cxDateEdit1.EditValue + 1;

  PostaviInPrikaziZasedenost;
end;

procedure TfrmZasedenost.cxDBPivotGrid1CustomDrawCell(
  Sender: TcxCustomPivotGrid; ACanvas: TcxCanvas;
  AViewInfo: TcxPivotGridDataCellViewInfo; var FDone: Boolean);
var
  I : Integer;
  Datum : TDateTime;
begin
  if (not AViewInfo.Selected) then begin
    if (Pos('Total',AViewInfo.Column.GetDisplayText) = 0) AND
       (Pos('Total',AViewInfo.Row.GetDisplayText) = 0) then begin
     // 7 – Sobota, 1 - Nedelja
      if (DayOfWeek(StrToDateTime(AViewInfo.Column.GetDisplayText)) in [1,7]) then begin
        ACanvas.Brush.Color := clInfoBk; // clBtnFace;// clInfoBk;// clGreen //Barva Poljubna
      end;
    end
    else if AViewInfo.IsTotal AND (not AViewInfo.IsGrandTotal) then begin
      if (Pos('(REC',AViewInfo.Row.GetDisplayText) <> 0) then
        ACanvas.Brush.Color := clMoneyGreen
      else
        ACanvas.Brush.Color := clSkyBlue;
    end;
  end;
end;

procedure TfrmZasedenost.cxDBPivotGrid1CustomDrawColumnHeader(
  Sender: TcxCustomPivotGrid; ACanvas: TcxCanvas;
  AViewInfo: TcxPivotGridHeaderCellViewInfo; var FDone: Boolean);
begin
  if Pos('Total',AViewInfo.DisplayText) = 0 then
    try
      AViewInfo.DisplayText := FormatDateTime('ddd dd.mm',StrToDateTime(AViewInfo.DisplayText));
    except
    end;
end;

procedure TfrmZasedenost.cxDBPivotGrid1CustomDrawRowHeader(
  Sender: TcxCustomPivotGrid; ACanvas: TcxCanvas;
  AViewInfo: TcxPivotGridHeaderCellViewInfo; var FDone: Boolean);
begin
  if Pos('Total',AViewInfo.DisplayText) = 0 then
    try
      AViewInfo.DisplayText := FormatDateTime('ddd dd.mm',StrToDateTime(AViewInfo.DisplayText));
    except
    end;
end;

end.
