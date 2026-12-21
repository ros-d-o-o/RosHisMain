unit DataTipiProstorovOsnova;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, DataOsnova, Db, FireDAC.Stan.Intf, FireDAC.Stan.Option, 
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

type
  TdmTipiProstorovOsnova = class(TdmOsnova)
    tblTipiProstorov: TFDTable;
    tblTipiProstorovVRSTA_PROSTORA: TFloatField;
    tblTipiProstorovTIP_PROSTOR_ID: TFloatField;
    tblTipiProstorovNAZIV: TStringField;
    tblTipiProstorovST_LEZISC: TFloatField;
    tblTipiProstorovST_POM_LEZISC: TFloatField;
    tblTipiProstorovKATEGORIJA_ID: TFloatField;
  private
    { Private declarations }
  public
    { Public declarations }
    function NazivTipaProstora(Tip:Integer):string;
  end;

var
  dmTipiProstorovOsnova: TdmTipiProstorovOsnova;

implementation

{$R *.DFM}

function TdmTipiProstorovOsnova.NazivTipaProstora(Tip:Integer):string;
begin
  with dmTipiProstorovOsnova do
    if tblTipiProstorov.Locate('VRSTA_PROSTORA;TIP_PROSTOR_ID',VarArrayOf([0,Tip]),[]) then
      Result := tblTipiProstorovNAZIV.AsString
    else
      Result := '???';
end;

end.
