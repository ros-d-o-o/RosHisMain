unit DataPosteOsnova;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataOsnova, DB, Wwtable, Wwquery, FireDAC.Stan.Intf, FireDAC.Stan.Option, 
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

type
  TdmPosteOsnova = class(TdmOsnova)
    tblPoste: TwwTable;
    tblPostePOSTA_ID: TStringField;
    tblPosteNAZIVPOSTA: TStringField;
    tblPosteDRZAVA_ID: TFloatField;
    sqlPoste: TFDQuery;
    procedure dmOsnovaCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    function NazivPosteIzSifre(const Posta:string):string;
  end;

var
  dmPosteOsnova: TdmPosteOsnova;

implementation

{$R *.DFM}

function TdmPosteOsnova.NazivPosteIzSifre(const Posta:string):string;
begin
  Result := LocateString('POSTA_ID','NAZIVPOSTA',Posta,'???');
end;

procedure TdmPosteOsnova.dmOsnovaCreate(Sender: TObject);
begin
  inherited;
  if not sqlPoste.active then sqlPoste.active:=True;    
end;

end.
