unit FormVrstePrometa;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  FormOsnova, Grids, DBGrids, StdCtrls, DBCtrls, Buttons, ExtCtrls,
  ComCtrls;

type
  TfrmVrstePrometa = class(TfrmOsnova)
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmVrstePrometa: TfrmVrstePrometa;

implementation

uses DataVrstePrometa;

{$R *.DFM}

procedure TfrmVrstePrometa.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  inherited;
  dmVrstePrometa.tblVrstePrometa.ApplyUpdates(0);
end;

end.
