unit DataRecepcija;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, DB, 
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Error, FireDAC.UI.Intf, 
  FireDAC.Phys.Intf, FireDAC.Stan.Def, FireDAC.Stan.Pool, FireDAC.Stan.Async, 
  FireDAC.Phys, FireDAC.Comp.Client, FireDAC.VCLUI.Wait;

type
  TdmRecepcija = class(TDataModule)
    dbRecepcija: TFDConnection;
    dbSkupni: TFDConnection;
    procedure dmRecepcijaCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmRecepcija: TdmRecepcija;

implementation

{$R *.DFM}

procedure TdmRecepcija.dmRecepcijaCreate(Sender: TObject);
begin
  dbRecepcija.Connected := true;
{  dbSkupni.Connected := true;  }
end;

end.
