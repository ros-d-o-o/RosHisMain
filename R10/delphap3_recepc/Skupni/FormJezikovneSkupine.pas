unit FormJezikovneSkupine;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  FormOsnova, StdCtrls, Buttons, Grids, DBGrids, DBCtrls, ExtCtrls,
  ComCtrls;

type
  TfrmJezikovneSkupine = class(TfrmOsnova)
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmJezikovneSkupine: TfrmJezikovneSkupine;

implementation

uses DataJezikovneSkupine;

{$R *.DFM}

end.
