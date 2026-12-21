unit FormSobe;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  FormOsnova, StdCtrls, Buttons, Grids, DBGrids, DBCtrls, ExtCtrls, ComCtrls, 
  Db, Wwquery, Wwdatsrc, Wwtable;

type
  TfrmSobe = class(TfrmOsnova)
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmSobe: TfrmSobe;

implementation

uses
  DataSobe;

{$R *.DFM}

end.
