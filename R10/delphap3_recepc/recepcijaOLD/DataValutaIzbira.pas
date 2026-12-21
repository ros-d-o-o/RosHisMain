unit DataValutaIzbira;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Db, Wwdatsrc, Wwquery, FireDAC.Stan.Intf, FireDAC.Stan.Option, 
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

type
  TdmValutaIzbira = class(TDataModule)
    sqlValuta: TFDQuery;
    dsValuta: TwwDataSource;
    procedure dmValutaIzbiraCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmValutaIzbira: TdmValutaIzbira;

implementation

{$R *.DFM}

procedure TdmValutaIzbira.dmValutaIzbiraCreate(Sender: TObject);
begin
  sqlValuta.Open;
end;

end.

