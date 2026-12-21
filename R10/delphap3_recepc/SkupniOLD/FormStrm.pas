unit FormStrm;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  FormOsnova, StdCtrls, Buttons, Grids, DBGrids, DBCtrls, ExtCtrls,
  ComCtrls;

type
  TfrmSTRM = class(TfrmOsnova)
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmSTRM: TfrmSTRM;

implementation

uses DataSTRM;

{$R *.DFM}

initialization
  RegisterClass(TfrmSTRM);
end.
