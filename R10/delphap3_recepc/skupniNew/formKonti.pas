unit formKonti;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  FormOsnova, Grids, DBGrids, StdCtrls, DBCtrls, Buttons, ExtCtrls,
  ComCtrls;

type
  TfrmKonti = class(TfrmOsnova)
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmKonti: TfrmKonti;

implementation

uses DataKonti;

{$R *.DFM}

end.
