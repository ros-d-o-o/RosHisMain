unit FormValute;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  FormOsnova, Grids, DBGrids, StdCtrls, DBCtrls, Buttons, ExtCtrls,
  ComCtrls;

type
  TfrmValute = class(TfrmOsnova)
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmValute: TfrmValute;

implementation

uses DataValute;

{$R *.DFM}

end.
