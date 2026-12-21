unit FormTipiProdKanal;

interface

uses
  SysUtils, Windows, Messages, Classes, Graphics, Controls,
  StdCtrls, Forms, DBCtrls, DB, DBGrids, ComCtrls, Grids, ExtCtrls, Mask,
  Wwdbedit, Wwdotdot, Wwdbcomb, Wwdbigrd, Wwdbgrid, Buttons;

type
  TfrmTipiProdKanal = class(TForm)
    DBNavigator: TDBNavigator;
    pnlNavigator: TPanel;
    pnlGrid: TPanel;
    StatusBar1: TStatusBar;
    pnlGlava: TPanel;
    grdProdKanal: TwwDBGrid;
    btnTiskaj: TBitBtn;
    procedure btnTiskajClick(Sender: TObject);
  private
    { private declarations }
  public
    { public declarations }
  end;

var
  frmTipiProdKanal: TfrmTipiProdKanal;

implementation

{$R *.DFM}

uses DataTipiProstorov, FormIzpisSifrantov;

procedure TfrmTipiProdKanal.btnTiskajClick(Sender: TObject);
var
  Izpis : TFrmIzpisSifrantov;
begin
  Izpis := TFrmIzpisSifrantov.Create(Self);
  try
    Izpis.PripravaIzwwGrida(grdProdKanal,'PRODANJI KANALI');
    Visible := False;
    Izpis.Preview;
    Visible := True;
  finally
    Izpis.Release;
  end;
end;

end.
