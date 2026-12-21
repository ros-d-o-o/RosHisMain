unit DataRazlogiObravnaveOsnova;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataOsnova, DB, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmRazlogiObravnaveOsnova = class(TdmOsnova)
    tblRazlogiObravnave: TFDTable;
    tblRazlogiObravnaveRAZ_OBRAVNAVE_ID: TFloatField;
    tblRazlogiObravnaveNAZIV: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmRazlogiObravnaveOsnova: TdmRazlogiObravnaveOsnova;

implementation

{$R *.DFM}

end.
