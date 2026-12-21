unit FormTipiProstorov;

interface

uses
  SysUtils, Windows, Messages, Classes, Graphics, Controls,
  StdCtrls, Forms, DBCtrls, DB, DBGrids, Grids, ExtCtrls, ComCtrls,
  Wwdbigrd, Wwdbgrid, wwdblook, Wwdbdlg, Buttons;

type
  TfrmTipiProstorov = class(TForm)
    DBNavigator: TDBNavigator;
    pnlNavigator: TPanel;
    pnlGrid: TPanel;
    StatusBar1: TStatusBar;
    pnlGlava: TPanel;
    grdTipiProstorov: TwwDBGrid;
    btnTiskaj: TBitBtn;
    lcmbVrsta: TwwDBLookupCombo;
    lcmbKategorija: TwwDBLookupCombo;
    procedure btnTiskajClick(Sender: TObject);
  private
    { private declarations }
  public
    { public declarations }
  end;

var
  frmTipiProstorov: TfrmTipiProstorov;

implementation

{$R *.DFM}

uses DataTipiProstorov, FormIzpisSifrantov;

procedure TfrmTipiProstorov.btnTiskajClick(Sender: TObject);
var
  Izpis : TFrmIzpisSifrantov;
begin
  Izpis := TFrmIzpisSifrantov.Create(Self);
  try
    Izpis.PripravaIzwwGrida(grdTipiProstorov,'TIPI PROSTOROV');
    Visible := False;
    Izpis.Preview;
    Visible := True;
  finally
    Izpis.Release;
  end;
end;

end.