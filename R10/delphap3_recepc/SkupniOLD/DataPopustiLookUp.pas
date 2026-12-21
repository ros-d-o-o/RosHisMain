unit DataPopustiLookUp;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  Provider, BdeProv, Db, DBClient, wwclient, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

const
  ZNESKOVNI_POPUST = 99;
  SESTAVLJENI_POPUST = 88;
  PROSTI_POPUST = 77;


type
  TdmPopustiLookUp = class(TDataModule)
    tblPopusti: TwwClientDataSet;
    ProviderPopusti: TProvider;
    sqlPopusti: TFDQuery;
    procedure dmPopustiLookUpCreate(Sender: TObject);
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
  dmPopustiLookUp: TdmPopustiLookUp;

implementation

{$R *.DFM}

procedure TdmPopustiLookUp.dmPopustiLookUpCreate(Sender: TObject);
begin
  sqlPopusti.Open;
  tblPopusti.Active:=True;
  sqlPopusti.Close;
end;

function TdmPopustiLookUp.PopustObstaja(Popust:Integer):Boolean;
begin
  with dmPopustiLookUp do
    Result := tblPopusti.Locate('Popust_id',Popust,[]);
end;

function TdmPopustiLookUp.NazivPopusta(Popust:Integer):string;
begin
  if (Popust>0) and PopustObstaja(Popust) then
    Result := dmPopustiLookUp.tblPopusti.FieldByName('NAZIV').AsString
  else
    Result := '';
end;

function TdmPopustiLookUp.VrniPodatkePopusta(Popust:Integer;var Odstotek,Znesek:Double):Boolean;
begin
  with dmPopustiLookUp do
    begin
      Result := tblPopusti.Locate('POPUST_ID',Popust,[]);
      if Result then
        begin
          Odstotek := tblPopusti.FieldByName('ODSTOTEK').AsFloat;
          Znesek := tblPopusti.FieldByName('ZNESEK').AsFloat;
        end
      else
        begin
          Odstotek := 0;
          Znesek := 0;
        end;
    end;
end;

function TdmPopustiLookUp.ProcentPopustaIzSifre(Popust:Integer):Double;
begin
  with dmPopustiLookUp do
    if tblPopusti.Locate('POPUST_ID',Popust,[]) then
      Result := tblPopusti.FieldByName('ODSTOTEK').AsFloat
    else
      Result := 0;
end;

function TdmPopustiLookUp.PopustJeZneskovni(Popust:Integer):Boolean;
begin
  Result := Popust = ZNESKOVNI_POPUST;
end;

function TdmPopustiLookUp.PopustJeSestavljeni(Popust:Integer):Boolean;
begin
  Result := Popust = SESTAVLJENI_POPUST;
end;

function TdmPopustiLookUp.PopustJeProsti(Popust:Integer):Boolean;
begin
  Result := Popust = PROSTI_POPUST;
end;

end.
