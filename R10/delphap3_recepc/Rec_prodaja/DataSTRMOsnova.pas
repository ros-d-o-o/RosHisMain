unit DataSTRMOsnova;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataOsnova, Db, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmSTRMOsnova = class(TdmOsnova)
    tblSTRM: TFDTable;
    tblSTRMSTR_MESTO_ID: TFloatField;
    tblSTRMOCE_STR_MESTO_ID: TFloatField;
    tblSTRMTIP_STR_MESTO: TFloatField;
    tblSTRMNAZIV: TStringField;
    tblSTRMPOD_NAZIV: TStringField;
    tblSTRMNAS_ULICA: TStringField;
    tblSTRMNAS_POSTA: TStringField;
    tblSTRMNAS_KRAJ: TStringField;
    tblSTRMTEL: TStringField;
    tblSTRMFAX: TStringField;
    tblSTRMKON_OSEBA: TStringField;
    tblSTRMDIREKTOR: TStringField;
    tblSTRMZIRO: TStringField;
    tblSTRMSKLIC: TStringField;
    tblSTRMKNJIG_SIFRA: TStringField;
    tblSTRMBPIZD_ID: TFloatField;
    tblSTRMOPOMBA: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
    function NazivObrata(Obrat:Integer):string;
  end;

var
  dmSTRMOsnova: TdmSTRMOsnova;

implementation

{$R *.DFM}

function TdmSTRMOsnova.NazivObrata(Obrat:Integer):string;
begin
  with dmSTRMOsnova do
    if tblSTRM.Locate('STR_MESTO_ID',Obrat,[]) then
      Result := tblSTRMNAZIV.AsString
    else
      Result := '???';
end;

end.
