unit DataTipprostoriOsnova;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataOsnova, Db, Wwtable;

type
  TdmTipProstoriOsnova = class(TdmOsnova)
    tblTipprostori: TwwTable;
    tblTipprostoriVRSTA_PROSTORA: TFloatField;
    tblTipprostoriTIP_PROSTOR_ID: TFloatField;
    tblTipprostoriNAZIV: TStringField;
    tblTipprostoriST_LEZISC: TFloatField;
    tblTipprostoriST_POM_LEZISC: TFloatField;
    tblTipprostoriKATEGORIJA_ID: TFloatField;
  private
    { Private declarations }
  public
    { Public declarations }
     function TipProstoraObstaja(VrstaProstora,TipProstora:Integer):Boolean;
     function NazivTipaProstora(VrstaProstora,TipProstora:Integer):string;
  end;

var
  dmTipProstoriOsnova: TdmTipProstoriOsnova;

implementation

{$R *.DFM}

function TdmTipProstoriOsnova.TipProstoraObstaja(VrstaProstora,TipProstora:Integer):Boolean;
begin
  with dmTipProstoriOsnova do
    Result := tblTipProstori.Locate('Vrsta_Prostora;Tip_Prostor_id',
                         vararrayof([VrstaProstora,TipProstora]),[]);
end;

function TdmTipProstoriOsnova.NazivTipaProstora(VrstaProstora,TipProstora:Integer):string;
begin
  if (TipProstora>0) and TipProstoraObstaja(VrstaProstora,TipProstora) then
    Result := dmTipProstoriOsnova.tblTipProstoriNAZIV.AsString
  else
    Result := '';
end;

end.
