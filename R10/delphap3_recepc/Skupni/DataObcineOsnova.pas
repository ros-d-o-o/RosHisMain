unit DataObcineOsnova;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataOsnova, Db, Wwtable;

type
  TdmObcineOsnova = class(TdmOsnova)
    tblObcine: TwwTable;
    tblObcineOBCINA: TStringField;
    tblObcineNAZIV: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
     function ObcinaObstaja(Obcina:String):Boolean;
     function NazivObcine(Obcina:String):string;
  end;

var
  dmObcineOsnova: TdmObcineOsnova;

implementation

{$R *.DFM}

function TdmObcineOsnova.ObcinaObstaja(Obcina:String):Boolean;
begin
  with dmObcineOsnova do
    Result := tblObcine.Locate('OBCINA',Obcina,[]);
end;

function TdmObcineOsnova.NazivObcine(Obcina:String):string;
begin
  if ObcinaObstaja(Obcina) then
    Result := dmObcineOsnova.tblObcineNAZIV.AsString
  else
    Result := '';
end;

end.
