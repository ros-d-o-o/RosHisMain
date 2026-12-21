unit FormUniDB;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  FormPraznaDB, Wwdbigrd, Grids, Wwdbgrid, StdCtrls, Buttons, DBCtrls, ExtCtrls, 
  ComCtrls, Db, DBClient;

type
  TfrmUniDB = class(TfrmPraznaDB)
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    Uniset : TdataSet;
  public
    { Public declarations }
//  Property Dataset : TdataSet;
  end;

var
  frmUniDB: TfrmUniDB;

implementation

{$R *.DFM}


procedure TfrmUniDB.FormShow(Sender: TObject);
begin
  inherited;
//  (Uniset as TClientDataSet).active:=True;
end;

end.
