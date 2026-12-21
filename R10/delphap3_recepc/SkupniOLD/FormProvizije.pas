unit FormProvizije;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  FormOsnova, StdCtrls, Buttons, Grids, DBGrids, DBCtrls, ExtCtrls,
  ComCtrls;

type
  TfrmProvizije = class(TfrmOsnova)
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmProvizije: TfrmProvizije;

implementation

uses DataProvizije;

{$R *.DFM}

initialization
  RegisterClass(TfrmProvizije);

end.
