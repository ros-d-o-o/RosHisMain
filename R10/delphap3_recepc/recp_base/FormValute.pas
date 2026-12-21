unit FormValute;

interface

uses
  SysUtils, Windows, Messages, Classes, Graphics, Controls,
  StdCtrls, Forms, DBCtrls, DB, DBGrids, Grids, ExtCtrls, Wwdbigrd,
  Wwdbgrid, ComCtrls;

type
  TfrmValute = class(TForm)
    DBNavigator: TDBNavigator;
    pnlNavigator: TPanel;
    pnlGrid: TPanel;
    StatusBar1: TStatusBar;
    pnlGlava: TPanel;
    wwDBGrid1: TwwDBGrid;
  private
    { private declarations }
  public
    { public declarations }
  end;

var
  frmValute: TfrmValute;

implementation

{$R *.DFM}

uses DataTipiProstorov;

end.