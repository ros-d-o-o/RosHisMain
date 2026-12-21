unit DataJezikovneSkupineOsnova;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataOsnova, DB, Wwtable;

type
  TdmJezikovneSkupineOsnova = class(TdmOsnova)
    tblJezikovneSkupine: TwwTable;
    tblJezikovneSkupineJEZIKOVNA_SKUPINA: TFloatField;
    tblJezikovneSkupineNAZIV: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
    function jezikovnaskupinaObstaja(jezikovnaskupina:Integer):Boolean;
    function Nazivjezikovneskupine(jezikovnaskupina:Integer):string;
  end;

var
  dmJezikovneSkupineOsnova: TdmJezikovneSkupineOsnova;

implementation

{$R *.DFM}


function TdmjezikovneskupineOsnova.jezikovnaskupinaObstaja(jezikovnaskupina:Integer):Boolean;
begin
  with dmjezikovneskupineOsnova do
    Result := tbljezikovneskupine.Locate('jezikovna_skupina',jezikovnaskupina,[]);
end;

function TdmjezikovneskupineOsnova.Nazivjezikovneskupine(jezikovnaskupina:Integer):string;
begin 
  if (jezikovnaskupina>0) and jezikovnaskupinaObstaja(jezikovnaskupina) then
    Result := dmjezikovneskupineOsnova.tbljezikovneskupineNAZIV.AsString
  else
    Result := '';
end;

end.
