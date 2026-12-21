unit FormNeplacaneDS;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, cxControls, cxStyles, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxClasses, cxGridCustomView, cxGrid, Vcl.StdCtrls, cxButtons, Vcl.ExtCtrls, dxDateRanges, dxScrollbarAnnotations;

type
  TfrmNeplacDS = class(TForm)
    Panel2: TPanel;
    cxButton1: TcxButton;
    cxButton3: TcxButton;
    grdNeplacDS: TcxGrid;
    grdNeplacDSDBTableView1: TcxGridDBTableView;
    grdNeplacDSDBTableView1PRIJAVA_ID: TcxGridDBColumn;
    grdNeplacDSDBTableView1NAZIV: TcxGridDBColumn;
    grdNeplacDSDBTableView1PROSTOR_ID: TcxGridDBColumn;
    grdNeplacDSLevel1: TcxGridLevel;
    Label2: TLabel;
    Label1: TLabel;
    Label3: TLabel;
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmNeplacDS: TfrmNeplacDS;

implementation

{$R *.dfm}

uses Global_params, FormStylesRcp;

procedure TfrmNeplacDS.FormShow(Sender: TObject);
begin
  Label1.Visible := PrekiniNPL_Prosti_prm;
//  cxButton3.Visible := not PrekiniNPL_Prosti_prm;
  cxButton1.SetFocus;
end;

end.
