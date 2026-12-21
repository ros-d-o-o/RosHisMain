unit DataDQPopusti;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, Db, 
  mxDB, mxstore, mxtables, FireDAC.Stan.Intf, FireDAC.Stan.Option, 
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

type
  TdmPopusti = class(TDataModule)
    dqPopusti: TDecisionQuery;
    dcPopusti: TDecisionCube;
    dsPopusti: TDecisionSource;
    sqlPopusti: TFDQuery;
    sqlPopustiPOPUST: TStringField;
    sqlPopustiDATUM: TDateTimeField;
    sqlPopustiZNESEK: TFloatField;
    sqlPopustiOBRAT: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmPopusti: TdmPopusti;

implementation

{$R *.DFM}

end.
