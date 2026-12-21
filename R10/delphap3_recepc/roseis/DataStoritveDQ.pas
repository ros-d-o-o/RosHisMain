unit DataStoritveDQ;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, Db, 
  mxDB, mxtables, mxstore, FireDAC.Stan.Intf, FireDAC.Stan.Option, 
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

type
  TdmDQStoritve = class(TDataModule)
    dcStoritve: TDecisionCube;
    dqStoritve: TDecisionQuery;
    dsStoritveDQ: TDecisionSource;
    dqStoritve1: TDecisionQuery;
    dcStoritve1: TDecisionCube;
    dsStoritveDQ1: TDecisionSource;
    sqlStoritve1: TFDQuery;
    sqlStoritve1VRSTA_STORITVE: TStringField;
    sqlStoritve1DATUM: TDateTimeField;
    sqlStoritve1DOMACI_TUJ: TStringField;
    sqlStoritve: TFDQuery;
    sqlStoritve1OBRAT: TStringField;
    sqlStoritve1KOLICINA: TFloatField;
    sqlStoritve1ZNESEK: TFloatField;
    sqlStoritve1COUNTALL: TFloatField;
    sqlStoritveVRSTA_STORITVE: TStringField;
    sqlStoritveSTORITEV_ID: TFloatField;
    sqlStoritveDATUM: TDateTimeField;
    sqlStoritveOBRAT: TStringField;
    sqlStoritveKOLICINA: TFloatField;
    sqlStoritveZNESEK: TFloatField;
    sqlStoritveCOUNTALL: TFloatField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmDQStoritve: TdmDQStoritve;

implementation

{$R *.DFM}


end.
