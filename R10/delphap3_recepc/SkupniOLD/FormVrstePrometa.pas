unit FormVrstePrometa;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  FormOsnova, StdCtrls, Buttons, Grids, DBGrids, DBCtrls, ExtCtrls,
  ComCtrls;

type
  TfrmVrstePrometa = class(TfrmOsnova)
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmVrstePrometa: TfrmVrstePrometa;

implementation

{$R *.DFM}

initialization
  RegisterClass(TfrmVrstePrometa);
end.
