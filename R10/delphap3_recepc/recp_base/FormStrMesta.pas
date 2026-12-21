unit FormStrMesta;

interface

uses
  SysUtils, Windows, Messages, Classes, Graphics, Controls,
  StdCtrls, Forms, DBCtrls, DB, DBGrids, ComCtrls, Grids, ExtCtrls;

type
  TfrmStrMesta = class(TForm)
    grdStrMesta: TDBGrid;
    DBNavigator: TDBNavigator;
    pnlNavigator: TPanel;
    pnlGrid: TPanel;
    StatusBar1: TStatusBar;
    pnlGlava: TPanel;
  private
    { private declarations }
  public
    { public declarations }
  end;

var
  frmStrMesta: TfrmStrMesta;

implementation

{$R *.DFM}

uses DataTipiProstorov;

end.