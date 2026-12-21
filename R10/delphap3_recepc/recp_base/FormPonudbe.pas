unit FormPonudbe;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, DBCtrls, Grids, Wwdbigrd, Wwdbgrid, ExtCtrls;

type
  TfrmPonudbe = class(TForm)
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
  frmPonudbe: TfrmPonudbe;

implementation

{$R *.DFM}

uses DataTipiProstorov;

end.
