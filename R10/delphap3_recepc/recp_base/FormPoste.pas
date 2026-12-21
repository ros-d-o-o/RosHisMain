unit FormPoste;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, DBCtrls, Grids, Wwdbigrd, Wwdbgrid, ExtCtrls, StdCtrls,
  wwdblook;

type
  TfrmPoste = class(TForm)
    pnlGlava: TPanel;
    pnlNavigator: TPanel;
    DBNavigator: TDBNavigator;
    StatusBar1: TStatusBar;
    wwDBGrid1: TwwDBGrid;
    cmbRegija: TwwDBLookupCombo;
    cmbDrzava: TwwDBLookupCombo;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmPoste: TfrmPoste;

implementation

{$R *.DFM}

uses DataTipiProstorov;

end.
