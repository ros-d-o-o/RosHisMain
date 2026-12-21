unit FormTipiGostov;

interface

uses
  SysUtils, Windows, Messages, Classes, Graphics, Controls,
  StdCtrls, Forms, DBCtrls, DB, DBGrids, ComCtrls, Grids, ExtCtrls, Mask,
  Wwdbedit, Wwdotdot, Wwdbcomb, Wwdbigrd, Wwdbgrid, Buttons;

type
  TfrmTipiGostov = class(TForm)
    DBNavigator: TDBNavigator;
    pnlNavigator: TPanel;
    pnlGrid: TPanel;
    StatusBar1: TStatusBar;
    pnlGlava: TPanel;
    grdTipiGostov: TwwDBGrid;
    cmbObracun: TwwDBCombobox;
    cmbCenik: TwwDBCombobox;
    btnTiskaj: TBitBtn;
    procedure btnTiskajClick(Sender: TObject);
  private
    { private declarations }
  public
    { public declarations }
  end;

var
  frmTipiGostov: TfrmTipiGostov;

implementation

{$R *.DFM}

uses DataTipiProstorov, FormIzpisSifrantov;

procedure TfrmTipiGostov.btnTiskajClick(Sender: TObject);
var
  Izpis : TFrmIzpisSifrantov;
begin
  Izpis := TFrmIzpisSifrantov.Create(Self);
  try
    Izpis.PripravaIzwwGrida(grdTipiGostov,'TIPI GOSTOV');
    Visible := False;
    Izpis.Preview;
    Visible := True;
  finally
    Izpis.Release;
  end;
end;

end.
