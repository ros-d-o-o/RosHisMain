unit DataPopusti;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, DB, 
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmPopusti = class(TDataModule)
    tblPopusti: TFDTable;
    dsPopusti: TDataSource;
    tblPopustiLookup: TFDTable;
    tblPopustiPOPUST_ID: TFloatField;
    tblPopustiNAZIV: TStringField;
    tblPopustiODSTOTEK: TFloatField;
    tblPopustiZNESEK: TFloatField;
    tblPopustiLookupPOPUST_ID: TFloatField;
    tblPopustiLookupNAZIV: TStringField;
    tblPopustiLookupODSTOTEK: TFloatField;
    tblPopustiLookupZNESEK: TFloatField;
    procedure dmPopustiCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    function ProcentPopusta(Popust:Integer):Double;
  end;

var
  dmPopusti: TdmPopusti;

implementation

{$R *.DFM}

procedure TdmPopusti.dmPopustiCreate(Sender: TObject);
begin
  tblPopusti.Active := True;
  tblPopustiLookup.Active := True;
end;

function TdmPopusti.ProcentPopusta(Popust:Integer):Double;
begin
  if tblPopustiLookup.Locate('POPUST_ID',Popust,[]) then
    Result := tblPopustiLookupODSTOTEK.AsFloat
  else
    Result := 0;
end;

end.
