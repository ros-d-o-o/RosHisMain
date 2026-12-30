unit DialogROSifrant;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxLookAndFeels, cxLookAndFeelPainters, Menus,
  dxSkinsCore, dxSkinOffice2010Blue, StdCtrls, cxControls, cxStyles,
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, DB,
  cxDBData, cxButtons, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid, ExtCtrls,
  cxNavigator, cxDataControllerConditionalFormattingRulesManagerDialog, dxSkinOffice2010Silver, dxDateRanges, dxScrollbarAnnotations;

type
  TdlgROSifrant = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    Panel3: TPanel;
    btnIzberi: TcxButton;
    btnPreklici: TcxButton;
    lblNaslov: TLabel;
    grdw: TcxGridDBTableView;
    grdlvl: TcxGridLevel;
    grdnew: TcxGrid;
    procedure btnPrekliciClick(Sender: TObject);
    procedure grdwCustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var FDone: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dlgROSifrant: TdlgROSifrant;

implementation

{$R *.dfm}

//uses FormStyles;

procedure TdlgROSifrant.btnPrekliciClick(Sender: TObject);
begin
modalResult := mrCancel;
end;

procedure TdlgROSifrant.grdwCustomDrawCell(Sender: TcxCustomGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
  var FDone: Boolean);
begin
//  if AViewInfo.GridRecord.Selected then ACanvas.Brush.Color := frmStyles.styleCelicaIzbrana.Color;
end;

end.
