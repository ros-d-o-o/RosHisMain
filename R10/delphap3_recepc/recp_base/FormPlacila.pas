unit FormPlacila;

interface

uses
  SysUtils, Windows, Messages, Classes, Graphics, Controls,
  StdCtrls, Forms, DBCtrls, DB, DBGrids, ComCtrls, Grids, ExtCtrls, Mask,
  Wwdbedit, Wwdotdot, Wwdbcomb, Wwdbigrd, Wwdbgrid, Buttons;

type
  TfrmPlacila = class(TForm)
    DBNavigator: TDBNavigator;
    pnlNavigator: TPanel;
    pnlGrid: TPanel;
    StatusBar1: TStatusBar;
    pnlGlava: TPanel;
    grdTipiProgramov: TwwDBGrid;
    btnTiskaj: TBitBtn;
    cmbVrstaP: TwwDBComboBox;
    procedure btnTiskajClick(Sender: TObject);
  private
    { private declarations }
  public
    { public declarations }
  end;

var
  frmPlacila: TfrmPlacila;

implementation

{$R *.DFM}

uses DataTipiProstorov, FormIzpisSifrantov;

procedure TfrmPlacila.btnTiskajClick(Sender: TObject);
var
  Izpis : TFrmIzpisSifrantov;
begin
  Izpis := TFrmIzpisSifrantov.Create(Self);
  try
    Izpis.PripravaIzwwGrida(grdTipiProgramov,'ŠIFRANT PLAÈIL');
    Visible := False;
    Izpis.Preview;
    Visible := True;
  finally
    Izpis.Release;
  end;
end;

end.
