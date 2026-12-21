unit FormEmere;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  FormOsnova, StdCtrls, Buttons, Grids, DBGrids, DBCtrls, ExtCtrls,
  ComCtrls;

type
  TfrmEmere = class(TfrmOsnova)
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmEmere: TfrmEmere;

implementation

uses DataEmere;

{$R *.DFM}

initialization
  RegisterClass(TfrmEmere);
end.
