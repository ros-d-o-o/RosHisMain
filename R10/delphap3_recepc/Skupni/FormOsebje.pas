unit FormOsebje;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  FormOsnova, StdCtrls, Buttons, Grids, DBGrids, DBCtrls, ExtCtrls,
  ComCtrls;

type
  TfrmOsebje = class(TfrmOsnova)
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmOsebje: TfrmOsebje;

implementation

uses DataOsebje;

{$R *.DFM}

initialization
  RegisterClass(TfrmOsebje);
end.
