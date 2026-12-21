unit DataAIRezervacije;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, DataAIOsnova, DB, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client;

type
  TdmAIRezervacije = class(TdmAIOsnova)
    procedure dmAICreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmAIRezervacije: TdmAIRezervacije;
  
implementation

uses
  AppGlob, IniFiles;

{$R *.DFM}

procedure TdmAIRezervacije.dmAICreate(Sender: TObject);
begin
  tblAI.SQL.Text := 'SELECT * FROM AUTOINCREZ';
  inherited;
end;

end.
