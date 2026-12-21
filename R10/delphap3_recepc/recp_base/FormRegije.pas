unit FormRegije;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, DBCtrls, Grids, Wwdbigrd, Wwdbgrid, ExtCtrls;

type
  TfrmRegije = class(TForm)
    pnlGlava: TPanel;
    pnlNavigator: TPanel;
    DBNavigator: TDBNavigator;
    StatusBar1: TStatusBar;
    wwDBGrid1: TwwDBGrid;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmRegije: TfrmRegije;

implementation

{$R *.DFM}

uses DataTipiProstorov;

end.
