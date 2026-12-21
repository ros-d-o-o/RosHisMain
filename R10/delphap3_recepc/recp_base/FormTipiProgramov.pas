unit FormTipiProgramov;

interface

uses
  SysUtils, Windows, Messages, Classes, Graphics, Controls,
  StdCtrls, Forms, DBCtrls, DB, DBGrids, ComCtrls, Grids, ExtCtrls, Mask,
  Wwdbedit, Wwdotdot, Wwdbcomb, Wwdbigrd, Wwdbgrid, Buttons;

type
  TfrmTipiProgramov = class(TForm)
    DBNavigator: TDBNavigator;
    pnlNavigator: TPanel;
    pnlGrid: TPanel;
    StatusBar1: TStatusBar;
    pnlGlava: TPanel;
    grdTipiProgramov: TwwDBGrid;
    btnTiskaj: TBitBtn;
    procedure btnTiskajClick(Sender: TObject);
  private
    { private declarations }
  public
    { public declarations }
  end;

var
  frmTipiProgramov: TfrmTipiProgramov;

implementation

{$R *.DFM}

uses DataTipiProstorov, FormIzpisSifrantov;

procedure TfrmTipiProgramov.btnTiskajClick(Sender: TObject);
var
  Izpis : TFrmIzpisSifrantov;
begin
  Izpis := TFrmIzpisSifrantov.Create(Self);
  try
    Izpis.PripravaIzwwGrida(grdTipiProgramov,'TIPI PROGRAMOV');
    Visible := False;
    Izpis.Preview;
    Visible := True;
  finally
    Izpis.Release;
  end;
end;

end.
