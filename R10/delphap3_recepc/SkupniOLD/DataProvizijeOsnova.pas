unit DataProvizijeOsnova;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataOsnova, DB, Wwtable;

const
  PROSTA_PROVIZIJA = 77;

type
  TdmProvizijeOsnova = class(TdmOsnova)
    tblProvizije: TwwTable;
    tblProvizijePROVIZIJA_ID: TFloatField;
    tblProvizijeNAZIV: TStringField;
    tblProvizijeODSTOTEK: TFloatField;
    tblProvizijeZNESEK: TFloatField;
  private
    { Private declarations }
  public
    { Public declarations }
    function VrniPodatkeProvizije(Popust:Integer;var Odstotek,Znesek:Double):Boolean;
    function ProcentProvizijeIzSifre(Popust:Integer):Double;
  end;

var
  dmProvizijeOsnova: TdmProvizijeOsnova;

implementation

{$R *.DFM}

function TdmProvizijeOsnova.VrniPodatkeProvizije(Popust:Integer;var Odstotek,Znesek:Double):Boolean;
begin
  with dmProvizijeOsnova do
    begin
      Result := tblProvizije.Locate('PROVIZIJA_ID',Popust,[]);
      if Result then
        begin
          Odstotek := tblProvizijeODSTOTEK.AsFloat;
          Znesek := tblProvizijeZNESEK.AsFloat;
        end
      else
        begin
          Odstotek := 0;
          Znesek := 0;
        end;
    end;
end;

function TdmProvizijeOsnova.ProcentProvizijeIzSifre(Popust:Integer):Double;
begin
  with dmProvizijeOsnova do
    if tblProvizije.Locate('PROVIZIJA_ID',Popust,[]) then
      Result := tblProvizijeODSTOTEK.AsFloat
    else
      Result := 0;
end;

end.
