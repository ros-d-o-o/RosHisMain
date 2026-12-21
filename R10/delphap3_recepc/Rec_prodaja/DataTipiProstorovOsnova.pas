unit DataTipiProstorovOsnova;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataOsnova, Db, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmTipiProstorovOsnova = class(TdmOsnova)
    tblTipiProstorov: TFDTable;
    tblTipiProstorovOBRAT_ID: TSmallintField;
    tblTipiProstorovVRSTA_PROSTORA: TSmallintField;
    tblTipiProstorovTIP_PROSTOR_ID: TSmallintField;
    tblTipiProstorovNAZIV: TStringField;
    tblTipiProstorovST_LEZISC: TWordField;
    tblTipiProstorovST_POM_LEZISC: TWordField;
  private
    { Private declarations }
  public
    { Public declarations }
    function NazivTipaProstora(Obrat,Tip:Integer):string;
  end;

var
  dmTipiProstorovOsnova: TdmTipiProstorovOsnova;

implementation

{$R *.DFM}

function TdmTipiProstorovOsnova.NazivTipaProstora(Obrat,Tip:Integer):string;
var
  Vrsta : Integer;
begin
  if Tip > 50 then begin
    Vrsta := 1;
    Tip := Tip - 50;
  end
  else
    Vrsta := 0;

  with dmTipiProstorovOsnova do
    if tblTipiProstorov.Locate('OBRAT_ID;VRSTA_PROSTORA;TIP_PROSTOR_ID',
                               VarArrayOf([Obrat,Vrsta,Tip]),[]) then
      Result := tblTipiProstorovNAZIV.AsString
    else
      Result := '???';
end;

end.
