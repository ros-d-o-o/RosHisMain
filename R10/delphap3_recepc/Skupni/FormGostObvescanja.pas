unit FormGostObvescanja;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, cxControls, cxStyles, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxClasses, cxGridCustomView, cxGrid, Vcl.StdCtrls, cxButtons, Vcl.ExtCtrls, dxDateRanges;

type
  TfrmGostObvescanja = class(TForm)
    Panel2: TPanel;
    cxButton1: TcxButton;
    grdNeplacDS: TcxGrid;
    grdNeplacDSDBTableView1: TcxGridDBTableView;
    grdNeplacDSLevel1: TcxGridLevel;
    grdNeplacDSDBTableView1DATUM: TcxGridDBColumn;
    grdNeplacDSDBTableView1TIP_DOKUMENTA: TcxGridDBColumn;
    grdNeplacDSDBTableView1POSTA: TcxGridDBColumn;
    grdNeplacDSDBTableView1E_MAIL: TcxGridDBColumn;
    grdNeplacDSDBTableView1TELEFON: TcxGridDBColumn;
    grdNeplacDSDBTableView1SMS: TcxGridDBColumn;
    grdNeplacDSDBTableView1VRELCI: TcxGridDBColumn;
    grdNeplacDSDBTableView1OSEBA: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmGostObvescanja: TfrmGostObvescanja;

implementation

{$R *.dfm}

uses Global_params, DataGosti, FormStylesRcp;

procedure TfrmGostObvescanja.FormShow(Sender: TObject);
begin
  dmGosti.sqlGostObvescanja.Close;
  dmGosti.sqlGostObvescanja.paramByName('gost_id').AsFloat:=dmGosti.tblGostiGost_id.Value;
  dmGosti.sqlGostObvescanja.Open;

  frmGostObvescanja.Caption := dmGosti.sqlGostObvescanjaIME_GOSTA.AsString +
                         '  (Št. ' + dmGosti.sqlGostObvescanjaST_GOSTA.AsString+ ')';
end;

end.
