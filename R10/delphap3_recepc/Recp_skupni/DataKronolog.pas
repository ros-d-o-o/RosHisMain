unit DataKronolog;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Error, FireDAC.UI.Intf, 
  FireDAC.Phys.Intf, FireDAC.Stan.Def, FireDAC.Stan.Pool, FireDAC.Stan.Async, 
  FireDAC.Phys, FireDAC.Comp.Client;

type
  TdmKronolog = class(TDataModule)
    dbKronologija: TFDConnection;
    procedure dmKronologCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmKronolog: TdmKronolog;

implementation

{$R *.DFM}

procedure TdmKronolog.dmKronologCreate(Sender: TObject);
begin
  dbKronologija.Connected := true;
end;

end.
