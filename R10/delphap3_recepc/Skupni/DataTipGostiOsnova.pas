unit DataTipGostiOsnova;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataOsnova, DB, Wwtable;

type
  TdmTipGostiOsnova = class(TdmOsnova)
    tblTipGosti: TwwTable;
    tblTipGostiTIP_GOST_ID: TFloatField;
    tblTipGostiNAZIV: TStringField;
    tblTipGostiNAC_OBR_STORITEV: TFloatField;
    tblTipGostiVRSTA_CENIK: TFloatField;
    tblTipGostiPREOBLACENJE: TFloatField;
  private
    { Private declarations }
  public
    { Public declarations }
    function TipGostaObstaja(TipGosta:Integer):Boolean;
    function NazivTipaGosta(TipGosta:Integer):string;
  end;

var
  dmTipGostiOsnova: TdmTipGostiOsnova;

implementation

{$R *.DFM}

function TdmTipGostiOsnova.TipGostaObstaja(TipGosta:Integer):Boolean;
begin
  with dmTipGostiOsnova do
    Result := tblTipGosti.Locate('Tip_Gost_id',TipGosta,[]);
end;

function TdmTipGostiOsnova.NazivTipaGosta(TipGosta:Integer):string;
begin
  if (TipGosta>0) and TipGostaObstaja(TipGosta) then
    Result := dmTipGostiOsnova.tblTipGostiNAZIV.AsString
  else
    Result := '';
end;

end.
