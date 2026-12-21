unit DataJezikovneSkupine;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, DB, 
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmJS = class(TDataModule)
    tblJS: TFDTable;
    tblJSJEZIKOVNA_SKUPINA: TFloatField;
    tblJSNAZIV: TStringField;
    dsJS: TDataSource;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmJS: TdmJS;

implementation

{$R *.DFM}

end.
