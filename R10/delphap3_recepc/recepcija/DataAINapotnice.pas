unit DataAINapotnice;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataAIOsnova, Db, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmAINapotnice = class(TdmAIOsnova)
    procedure dmAICreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmAINapotnice: TdmAINapotnice;

implementation

{$R *.DFM}

procedure TdmAINapotnice.dmAICreate(Sender: TObject);
begin
  tblAI.SQL.Text := 'SELECT * FROM AUTOINCNAPOT';
  inherited;
end;

end.
