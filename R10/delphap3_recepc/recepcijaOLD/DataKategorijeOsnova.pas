unit DataKategorijeOsnova;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DATAOSNOVA, DB, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmKategorijeOsnova = class(TdmOsnova)
    tblKategorije: TFDTable;
    tblKategorijeKATEGORIJA_ID: TFloatField;
    tblKategorijeNAZIV: TStringField;
    tblKategorijeSTROSKOVNO_MESTO: TFloatField;
  private
    { Private declarations }
  public
    { Public declarations }
    function StevilkaSTRM(Kategorija:Integer):string;
  end;

var
  dmKategorijeOsnova: TdmKategorijeOsnova;

implementation

{$R *.DFM}

function TdmKategorijeOsnova.StevilkaSTRM(Kategorija:Integer):string;
begin
  if OsnovnaTabela.Locate('KATEGORIJA_ID',Kategorija,[]) then
    Result := IntToStr(tblKategorijeSTROSKOVNO_MESTO.AsInteger)
  else
    Result := '???';
end;

end.
