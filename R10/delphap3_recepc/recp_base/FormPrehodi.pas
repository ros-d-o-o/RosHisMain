unit FormPrehodi;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, DBCtrls, Grids, Wwdbigrd, Wwdbgrid, ExtCtrls;

type
  TfrmPrehodi = class(TForm)
    pnlGlava: TPanel;
    pnlGrid: TPanel;
    wwDBGrid1: TwwDBGrid;
    pnlNavigator: TPanel;
    DBNavigator: TDBNavigator;
    StatusBar1: TStatusBar;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmPrehodi: TfrmPrehodi;

implementation

{$R *.DFM}

uses DataTipiProstorov;

end.
