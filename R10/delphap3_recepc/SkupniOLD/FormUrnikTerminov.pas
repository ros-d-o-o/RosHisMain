unit FormUrnikTerminov;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  FormOsnova, StdCtrls, Buttons, Grids, DBGrids, DBCtrls, ExtCtrls,
  ComCtrls;

type
  TfrmUrnikTerapij = class(TfrmOsnova)
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmUrnikTerapij: TfrmUrnikTerapij;

implementation

uses DataUrnikTerapij;


{$R *.DFM}

end.
