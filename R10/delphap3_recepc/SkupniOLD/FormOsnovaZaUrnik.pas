unit FormOsnovaZaUrnik;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  FormOsnova, StdCtrls, Buttons, Grids, DBGrids, DBCtrls, ExtCtrls,
  ComCtrls;

type
  TfrmOsnovaZaUrnik = class(TfrmOsnova)
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmOsnovaZaUrnik: TfrmOsnovaZaUrnik;

implementation

uses DataOsnovaZaUrnik;

{$R *.DFM}

end.
