unit FormVozila;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  FormOsnova, Grids, DBGrids, StdCtrls, DBCtrls, Buttons, ExtCtrls,
  ComCtrls;

type
  TfrmVozila = class(TfrmOsnova)
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmVozila: TfrmVozila;

implementation

uses DataVozila;

{$R *.DFM}

end.
