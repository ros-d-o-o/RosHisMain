unit FormTarife;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  FormOsnova, StdCtrls, Buttons, Grids, DBGrids, DBCtrls, ExtCtrls,
  ComCtrls;

type
  TfrmTarife = class(TfrmOsnova)
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmTarife: TfrmTarife;

implementation

uses DataTarife;

{$R *.DFM}

initialization
  RegisterClass(TfrmTarife);
end.
