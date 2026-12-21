unit FormCeneSestave;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, StdCtrls, Buttons, Grids, DBGrids, ExtCtrls;

type
  TfrmCeneSestave = class(TForm)
    Panel1: TPanel;
    grdCenik: TDBGrid;
    StatusBar1: TStatusBar;
    Label1: TLabel;
    edVrsta: TEdit;
    Label2: TLabel;
    edStoritev: TEdit;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Edit1: TEdit;
    Edit2: TEdit;
    Edit3: TEdit;
    procedure OKClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure Prikaz;
  end;

var
  frmCeneSestave: TfrmCeneSestave;

implementation

uses DataCeneSestave, DataSestava;

{$R *.DFM}

procedure TfrmCeneSestave.Prikaz;
var
  AI : Integer;
begin
  AI := dmSestava.tblSestava['SES_CENIK_AI'];
  dmCeneSestave.tblCene.SetRange([AI],[AI]);
  edVrsta.Text    := dmCeneSestave.tblCene['Vrsta'];
  edStoritev.Text := dmCeneSestave.tblCene['Storitev'];
  ShowModal;
  dmCeneSestave.tblCene.CancelRange;
end;

procedure TfrmCeneSestave.OKClick(Sender: TObject);
begin
  Close;
end;

end.
