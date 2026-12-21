unit FormCenikVr;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  FormOsnova, Grids, DBGrids, StdCtrls, DBCtrls, Buttons, ExtCtrls,
  ComCtrls;

type
  TfrmCenikVr = class(TfrmOsnova)
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmCenikVr: TfrmCenikVr;

implementation

uses DataCenikVr;

{$R *.DFM}

end.
