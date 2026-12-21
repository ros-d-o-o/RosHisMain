unit FormGosti;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  FormOsnova, StdCtrls, Buttons, Grids, DBGrids, DBCtrls, ExtCtrls,
  ComCtrls;

type
  TfrmGosti = class(TfrmOsnova)
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmGosti: TfrmGosti;

implementation

uses DataGosti;

{$R *.DFM}

end.
