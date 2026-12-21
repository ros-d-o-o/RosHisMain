unit FormPopusti;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  FormOsnova, StdCtrls, Buttons, Grids, DBGrids, DBCtrls, ExtCtrls,
  ComCtrls;

type
  TfrmPopusti = class(TfrmOsnova)
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmPopusti: TfrmPopusti;

implementation

uses DataPopusti;

{$R *.DFM}

initialization
  RegisterClass(TfrmPopusti);
end.
