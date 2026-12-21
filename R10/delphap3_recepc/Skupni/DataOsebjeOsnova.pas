unit DataOsebjeOsnova;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataOsnova, DB, Wwtable, Wwquery, FireDAC.Stan.Intf, FireDAC.Stan.Option, 
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

type
  TdmOsebjeOsnova = class(TdmOsnova)
    tblOsebje: TwwTable;
    tblOsebjeOSEBA_ID: TFloatField;
    tblOsebjeNAZIV: TStringField;
    tblOsebjeNAS_ULICA: TStringField;
    tblOsebjeNAS_POSTA: TStringField;
    tblOsebjeNAS_KRAJ: TStringField;
    tblOsebjeFUNKCIJA: TFloatField;
    tblOsebjeSTR_MESTO_ID: TFloatField;
    tblOsebjeKAD_NORMATIV: TStringField;
    tblOsebjeREG_ST_ZDRAVNIK: TFloatField;
    tblOsebjeSIS_KONTO: TStringField;
    tblOsebjeKNJIG_SIFRA: TStringField;
    tblOsebjeUPORABNISKO_IME: TStringField;
    tblOsebjeGESLO: TStringField;
    tblOsebjePRIORITETA: TFloatField;
    tblOsebjePRIVILEGIJI: TStringField;
    sqlosebje: TFDQuery;
    sqlosebjeOSEBA_ID: TFloatField;
    sqlosebjeNAZIV: TStringField;
    sqlosebjeREG_ST_ZDRAVNIK: TFloatField;
  private
    { Private declarations }
  public
    { Public declarations }
     function OsebaObstaja(Oseba:Integer):Boolean;
     function NazivOsebe(Oseba:Integer):string;
  end;

var
  dmOsebjeOsnova: TdmOsebjeOsnova;

implementation

{$R *.DFM}

function TdmOsebjeOsnova.OsebaObstaja(Oseba:Integer):Boolean;
begin
  sqlOsebje.close;
  sqlOsebje.ParamByName('StOsebe').AsInteger:=Oseba;
  sqlOsebje.open;
  if (sqlOsebje.BOF)and(sqlOsebje.EOF) then Result := False
                                       else Result := True;
end;

function TdmOsebjeOsnova.NazivOsebe(Oseba:Integer):string;
begin
  if (Oseba>0) and (Oseba<10000000) and OsebaObstaja(Oseba) then
    Result := dmOsebjeOsnova.SqlOsebjeNAZIV.AsString
  else
    Result := '?';
end;

initialization
  RegisterClass(TdmOsebjeOsnova);

end.
