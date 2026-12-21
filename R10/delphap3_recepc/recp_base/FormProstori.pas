unit FormProstori;

interface

uses
  SysUtils, Windows, Messages, Classes, Graphics, Controls,
  StdCtrls, Forms, DBCtrls, DB, DBGrids, Grids, ExtCtrls, ComCtrls,
  Wwdbigrd, Wwdbgrid, wwdblook, Mask, Wwdbedit, Wwdotdot, Wwdbcomb, Buttons;

type
  TfrmProstori = class(TForm)
    DBNavigator: TDBNavigator;
    pnlNavigator: TPanel;
    pnlGrid: TPanel;
    StatusBar1: TStatusBar;
    pnlGlava: TPanel;
    grdProstori: TwwDBGrid;
    btnTiskaj: TBitBtn;
    lcmbVrsta: TwwDBLookupCombo;
    lcmbTipiProst: TwwDBLookupCombo;
    cmbStatus: TwwDBComboBox;
    procedure btnTiskajClick(Sender: TObject);
  private
    { private declarations }
  public
    { public declarations }
  end;

var
  frmProstori: TfrmProstori;

implementation

{$R *.DFM}     

uses DataTipiProstorov, FormIzpisSifrantov;

procedure TfrmProstori.btnTiskajClick(Sender: TObject);
var
  Izpis : TFrmIzpisSifrantov;
begin
  Izpis := TFrmIzpisSifrantov.Create(Self);
  try
    Izpis.PripravaIzwwGrida(grdProstori,'PROSTORI');
    Visible := False;
    Izpis.Preview;
    Visible := True;
  finally
    Izpis.Release;
  end;
end;

end.
