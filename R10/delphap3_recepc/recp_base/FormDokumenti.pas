unit FormDokumenti;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, Wwdbigrd, Wwdbgrid, ComCtrls, DBCtrls, ExtCtrls;

type
  TfrmDokumenti = class(TForm)
    pnlGlava: TPanel;
    pnlNavigator: TPanel;
    DBNavigator: TDBNavigator;
    StatusBar1: TStatusBar;
    pnlGrid: TPanel;
    wwDBGrid1: TwwDBGrid;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmDokumenti: TfrmDokumenti;

implementation

{$R *.DFM}

uses DataTipiProstorov;

end.
