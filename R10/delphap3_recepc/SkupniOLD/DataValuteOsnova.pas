unit DataValuteOsnova;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataOsnova, DB, Wwtable, Variants, FireDAC.Stan.Intf, FireDAC.Stan.Option, 
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

type
  TdmValuteOsnova = class(TdmOsnova)
    tblValute: TwwTable;
    tblValuteVALUTA_ID: TFloatField;
    tblValuteOZNAKA: TStringField;
    tblValuteNAZIV: TStringField;
    tblValuteEM: TFloatField;
    tblValuteTIP_PLACILO_ID: TFloatField;
    sqlNazivValute: TFDQuery;
    sqlNazivValuteVALUTA_ID: TFloatField;
    sqlNazivValuteOZNAKA: TStringField;
    sqlNazivValuteNAZIV: TStringField;
    sqlValute: TFDQuery;
    FloatField1: TFloatField;
    StringField1: TStringField;
    StringField2: TStringField;
    procedure tblValuteNewRecord(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
    function ImeValute(Valuta:Integer):string;
    function ValutaObstaja(Valuta:Integer):Boolean;
    function NazivValute(Valuta:Integer):string;
  end;

var
  dmValuteOsnova: TdmValuteOsnova;

implementation

{$R *.DFM}

function TdmValuteOsnova.ImeValute(Valuta:Integer):string;
begin
  if dmValuteOsnova.tblValute.Locate('VALUTA_ID',Valuta,[]) then
    begin
      if dmValuteOsnova.tblValute['OZNAKA']<>Null then
        Result := dmValuteOsnova.tblValute['OZNAKA']
      else
        Result := '';
    end
  else
    Result := '?';
end;

function TdmValuteOsnova.ValutaObstaja(Valuta:Integer):Boolean;
begin
  with dmValuteOsnova do
    Result := tblValute.Locate('Valuta_id',Valuta,[]);
end;

function TdmValuteOsnova.NazivValute(Valuta:Integer):string;
begin
  if (Valuta>0) and ValutaObstaja(Valuta) then
    Result := dmValuteOsnova.tblValuteNAZIV.AsString
  else
    Result := '';
end;

procedure TdmValuteOsnova.tblValuteNewRecord(DataSet: TDataSet);
begin
  inherited;
  tblValuteTIP_PLACILO_ID.AsInteger:=1;
end;

end.
