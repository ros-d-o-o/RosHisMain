unit DataKategorijeOsnova;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataOsnova, DB, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmKategorijeOsnova = class(TdmOsnova)
    tblKategorije: TFDTable;
    tblKategorijeKATEGORIJA_ID: TFloatField;
    tblKategorijeNAZIV: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmKategorijeOsnova: TdmKategorijeOsnova;

implementation

{$R *.DFM}

end.
