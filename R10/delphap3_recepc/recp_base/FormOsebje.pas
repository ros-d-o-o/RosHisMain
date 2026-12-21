unit FormOsebje;

interface

uses
  SysUtils, Windows, Messages, Classes, Graphics, Controls,
  StdCtrls, Forms, DBCtrls, DB, DBGrids, Grids, ExtCtrls, Wwdbigrd,
  Wwdbgrid, ComCtrls;

type
  TfrmOsebje = class(TForm)
    DBNavigator: TDBNavigator;
    pnlOsebje: TPanel;
    pnlGrid: TPanel;
    StatusBar1: TStatusBar;
    pnlGlava: TPanel;
    grdOsebje: TwwDBGrid;
  private
    { private declarations }
  public
    { public declarations }
  end;

var
  frmOsebje: TfrmOsebje;

implementation

{$R *.DFM}

uses DataTipiProstorov;

end.