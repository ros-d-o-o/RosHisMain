unit FormKategorija;

interface

uses
  SysUtils, Windows, Messages, Classes, Graphics, Controls,
  StdCtrls, Forms, DBCtrls, DB, DBGrids, ComCtrls, Grids, ExtCtrls,
  Wwdbigrd, Wwdbgrid;

type
  TfrmKategorije = class(TForm)
    DBNavigator: TDBNavigator;
    pnlNavigator: TPanel;
    pnlGrid: TPanel;
    StatusBar1: TStatusBar;
    grdKategorija: TwwDBGrid;
    pnlGlava: TPanel;
  private
    { private declarations }
  public
    { public declarations }
  end;

var
  frmKategorije: TfrmKategorije;

implementation

uses DataTipiProstorov;

{$R *.DFM}

end.
