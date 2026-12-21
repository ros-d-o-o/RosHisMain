unit DataPopustiOsnova;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataOsnova, DB, Wwtable;

const
  ZNESKOVNI_POPUST = 99;
  SESTAVLJENI_POPUST = 88;
  PROSTI_POPUST = 77;

type
  TdmPopustiOsnova = class(TdmOsnova)
    tblPopusti: TwwTable;
    tblPopustiPOPUST_ID: TFloatField;
    tblPopustiNAZIV: TStringField;
    tblPopustiODSTOTEK: TFloatField;
    tblPopustiZNESEK: TFloatField;
  private
    { Private declarations }
  public
    { Public declarations }
    function PopustObstaja(Popust:Integer):Boolean;
    function NazivPopusta(Popust:Integer):string;
    function VrniPodatkePopusta(Popust:Integer;var Odstotek,Znesek:Double):Boolean;
    function PopustJeZneskovni(Popust:Integer):Boolean;
    function PopustJeSestavljeni(Popust:Integer):Boolean;
    function PopustJeProsti(Popust:Integer):Boolean;
    function ProcentPopustaIzSifre(Popust:Integer):Double;
  end;

var
  dmPopustiOsnova: TdmPopustiOsnova;

implementation

{$R *.DFM}

function TdmPopustiOsnova.PopustObstaja(Popust:Integer):Boolean;
begin
  with dmPopustiOsnova do
    Result := tblPopusti.Locate('Popust_id',Popust,[]);
end;

function TdmPopustiOsnova.NazivPopusta(Popust:Integer):string;
begin
  if (Popust>0) and PopustObstaja(Popust) then
    Result := dmPopustiOsnova.tblPopustiNAZIV.AsString
  else
    Result := '';
end;

function TdmPopustiOsnova.VrniPodatkePopusta(Popust:Integer;var Odstotek,Znesek:Double):Boolean;
begin
  with dmPopustiOsnova do
    begin
      Result := tblPopusti.Locate('POPUST_ID',Popust,[]);
      if Result then
        begin
          Odstotek := tblPopustiODSTOTEK.AsFloat;
          Znesek := tblPopustiZNESEK.AsFloat;
        end
      else
        begin
          Odstotek := 0;
          Znesek := 0;
        end;
    end;
end;

function TdmPopustiOsnova.ProcentPopustaIzSifre(Popust:Integer):Double;
begin
  with dmPopustiOsnova do
    if tblPopusti.Locate('POPUST_ID',Popust,[]) then
      Result := tblPopustiODSTOTEK.AsFloat
    else
      Result := 0;
end;

function TdmPopustiOsnova.PopustJeZneskovni(Popust:Integer):Boolean;
begin
  Result := Popust = ZNESKOVNI_POPUST;
end;

function TdmPopustiOsnova.PopustJeSestavljeni(Popust:Integer):Boolean;
begin
  Result := Popust = SESTAVLJENI_POPUST;
end;

function TdmPopustiOsnova.PopustJeProsti(Popust:Integer):Boolean;
begin
  Result := Popust = PROSTI_POPUST;
end;

end.
