unit DataPremestitev;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, Db, 
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmPremestitve = class(TDataModule)
    sqlPremestitve: TFDQuery;
    sqlPrijave: TFDQuery;
    sqlPremestitvePRIJAVA_ID: TFloatField;
    sqlGosti: TFDQuery;
    dsGosti: TDataSource;
    dsPremestitve: TDataSource;
    dsPrijave: TDataSource;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmPremestitve: TdmPremestitve;

implementation

{$R *.DFM}

end.
