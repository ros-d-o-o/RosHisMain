unit FormPoste;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  FORMOSNOVA, StdCtrls, Buttons, Grids, DBGrids, DBCtrls, ExtCtrls,
  ComCtrls;

type
  TfrmPoste = class(TfrmOsnova)
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmPoste: TfrmPoste;

implementation

uses DataPoste;

{$R *.DFM}

initialization
  RegisterClass(TfrmPoste);
end.
