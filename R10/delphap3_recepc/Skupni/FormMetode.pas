unit FormMetode;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  FORMOSNOVA, StdCtrls, Buttons, Grids, DBGrids, DBCtrls, ExtCtrls,
  ComCtrls;

type
  TfrmMetode = class(TfrmOsnova)
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmMetode: TfrmMetode;

implementation

uses dataMetode;

{$R *.DFM}
initialization
  RegisterClass(TfrmMetode);
end.
