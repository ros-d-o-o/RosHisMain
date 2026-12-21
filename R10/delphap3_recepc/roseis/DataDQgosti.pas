unit DataDQgosti;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, Db, 
  mxtables, mxDB, mxstore, FireDAC.Stan.Intf, FireDAC.Stan.Option, 
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

type
  TdmDQGosti = class(TDataModule)
    dqGosti: TDecisionQuery;
    dcGosti: TDecisionCube;
    dsGosti: TDecisionSource;
    sqlGosti: TFDQuery;
    sqlGostiTIP_GOST_ID: TStringField;
    sqlGostiDRZAVE_ID: TStringField;
    sqlGostiDATUM: TDateTimeField;
    sqlGostiOBRAT: TStringField;
    sqlGostiSTEV_PRIJAV: TFloatField;
    sqlGostiSTEV_NOCITVE: TFloatField;
    sqlGostiTIP_PROGRAM_ID: TStringField;
    sqlGostiPROMET: TFloatField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmDQGosti: TdmDQGosti;

implementation

{$R *.DFM}

end.
