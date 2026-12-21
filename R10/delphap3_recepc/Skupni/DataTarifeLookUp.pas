unit DataTarifeLookUp;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  Provider, BdeProv, Db, DBClient, wwclient, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmTarifeLookUp = class(TDataModule)
    tblTarife: TwwClientDataSet;
    ProviderTarife: TProvider;
    sqlTarife: TFDQuery;
    tblTarifeTARIFA_ID: TFloatField;
    tblTarifeNAZIV: TStringField;
    tblTarifeOZNAKA: TStringField;
    tblTarifeDAVEK_PROC: TFloatField;
    tblTarifeTIP: TStringField;
    tblTarifeLASTNOSTI: TStringField;
    tblTarifeMETODA_ID: TFloatField;
    procedure dmTarifeLookUpCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    function OznakaIzTarife(Tarifa:Integer):String;
    function ProcentDavkaIzTarife(Tarifa:Integer):Double;
    function TarifaJeZaStoritev(Tarifa:Integer):Boolean;
    function NazivIzTarife(Tarifa:Integer):String;
  end;

var
  dmTarifeLookUp: TdmTarifeLookUp;

implementation

{$R *.DFM}

procedure TdmTarifeLookUp.dmTarifeLookUpCreate(Sender: TObject);
begin
  if not tblTarife.Active then tblTarife.Active:=True;
end;

function TdmTarifeLookUp.ProcentDavkaIzTarife(Tarifa:Integer):Double;
begin
  with dmTarifeLookUp do
    if tblTarife.Locate('TARIFA_ID',Tarifa,[]) then
      Result := tblTarife.FieldByName('DAVEK_PROC').AsFloat
    else
      Result := 0;
end;

function TdmTarifeLookUp.NazivIzTarife(Tarifa:Integer):String;
begin
  with dmTarifeLookUp do
    if tblTarife.Locate('TARIFA_ID',Tarifa,[]) then
      Result := tblTarife.FieldByName('NAZIV').AsString
    else
      Result := '';
end;

function TdmTarifeLookUp.OznakaIzTarife(Tarifa:Integer):String;
begin
  with dmTarifeLookUp do
    if tblTarife.Locate('TARIFA_ID',Tarifa,[]) then
      Result := tblTarife.FieldByName('OZNAKA').AsString
    else
      Result := '';
end;

function TdmTarifeLookUp.TarifaJeZaStoritev(Tarifa:Integer):Boolean;
begin
  with dmTarifeLookUp do
    if tblTarife.Locate('TARIFA_ID',Tarifa,[]) then
      Result := tblTarife.FieldByName('TIP').AsString = 'S'
    else
      Result := False;
end;

end.
