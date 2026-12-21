unit DataDrzaveOsnova;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataOsnova, DB, Wwtable;

type
  TdmDrzaveOsnova = class(TdmOsnova)
    tblDrzave: TwwTable;
    tblDrzaveDRZAVA_ID: TFloatField;
    tblDrzaveOZNAKA: TStringField;
    tblDrzaveNAZIV: TStringField;
    tblDrzavePRIVZET_JEZIK_SK: TFloatField;
    tblDrzaveVALUTA_ID: TFloatField;
  private
    { Private declarations }
  public
    { Public declarations }
    function DrzavaObstaja(Drzava:Integer):Boolean;
    function NazivDrzave(Drzava:Integer):string;
  end;

var
  dmDrzaveOsnova: TdmDrzaveOsnova;

implementation

{$R *.DFM}


function TdmdrzaveOsnova.drzavaObstaja(drzava:Integer):Boolean;
begin
  with dmdrzaveOsnova do
    Result := tbldrzave.Locate('drzava_ID',drzava,[]);
end;

function TdmdrzaveOsnova.Nazivdrzave(drzava:Integer):string;
begin
  if (drzava>0) and drzavaObstaja(drzava) then
    Result := dmdrzaveOsnova.tbldrzaveNAZIV.AsString
  else
    Result := '';
end;

end.
