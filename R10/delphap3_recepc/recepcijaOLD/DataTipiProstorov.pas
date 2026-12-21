unit DataTipiProstorov;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, DB, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmTipiProstorov = class(TDataModule)
    tblTipiProstorov: TFDQuery;
    tblTipiProstorovVRSTA_PROSTORA: TFloatField;
    tblTipiProstorovTIP_PROSTOR_ID: TFloatField;
    tblTipiProstorovNAZIV: TStringField;
    procedure dmTipiProstorovCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    function KapacitetaSobe(Vrsta,Tip:Integer):Integer;
  end;

var
  dmTipiProstorov: TdmTipiProstorov;

implementation

uses
  DataSQL, Global_params;

{$R *.DFM}

procedure TdmTipiProstorov.dmTipiProstorovCreate(Sender: TObject);
begin
{
select VRSTA_PROSTORA, TIP_PROSTOR_ID, NAZIV
from TIP_PROSTOR
where VRSTA_PROSTORA=0
order by TIP_PROSTOR_ID
}
  tblTipiProstorov.Close;
  tblTipiProstorov.Open;
end;

function TdmTipiProstorov.KapacitetaSobe(Vrsta,Tip:Integer):Integer;
begin
  // iz INVETOV
  if KapacSobePomLez_prm then
    Result := dmSQL.Lookup('SELECT ST_LEZISC+ST_POM_LEZISC FROM TIP_PROSTOR '+
                           'WHERE VRSTA_PROSTORA='+IntToStr(Vrsta)+' AND '+
                           'TIP_PROSTOR_ID='+IntToStr(Tip),
                           tblTipiProstorov.ConnectionName)
  else
    Result := dmSQL.Lookup('SELECT ST_LEZISC FROM TIP_PROSTOR '+
                           'WHERE VRSTA_PROSTORA='+IntToStr(Vrsta)+' AND '+
                           'TIP_PROSTOR_ID='+IntToStr(Tip),
                           tblTipiProstorov.ConnectionName);
end;

end.
