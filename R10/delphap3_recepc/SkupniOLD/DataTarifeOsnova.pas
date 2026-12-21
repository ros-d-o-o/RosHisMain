unit DataTarifeOsnova;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataOsnova, DB, Wwtable;

type
  TdmTarifeOsnova = class(TdmOsnova)
    tblTarife: TwwTable;
    tblTarifeTARIFA_ID: TFloatField;
    tblTarifeNAZIV: TStringField;
    tblTarifeOZNAKA: TStringField;
    tblTarifeTIP: TStringField;
    tblTarifeLASTNOSTI: TStringField;
    tblTarifeDAVEK_PROC: TFloatField;
    tblTarifeMETODA_ID: TFloatField;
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
  dmTarifeOsnova: TdmTarifeOsnova;

implementation

{$R *.DFM}

function TdmTarifeOsnova.ProcentDavkaIzTarife(Tarifa:Integer):Double;
begin
  with dmTarifeOsnova do
    if tblTarife.Locate('TARIFA_ID',Tarifa,[]) then
      Result := tblTarifeDAVEK_PROC.AsFloat
    else
      Result := 0;
end;

function TdmTarifeOsnova.NazivIzTarife(Tarifa:Integer):String;
begin
  with dmTarifeOsnova do
    if tblTarife.Locate('TARIFA_ID',Tarifa,[]) then
      Result := tblTarifeNAZIV.AsString
    else
      Result := '';
end;

function TdmTarifeOsnova.OznakaIzTarife(Tarifa:Integer):String;
begin
  with dmTarifeOsnova do
    if tblTarife.Locate('TARIFA_ID',Tarifa,[]) then
      Result := tblTarifeOZNAKA.AsString
    else
      Result := '';
end;

function TdmTarifeOsnova.TarifaJeZaStoritev(Tarifa:Integer):Boolean;
begin
  with dmTarifeOsnova do
    if tblTarife.Locate('TARIFA_ID',Tarifa,[]) then
      Result := tblTarifeTIP.AsString = 'S'
    else
      Result := False;
end;

end.
