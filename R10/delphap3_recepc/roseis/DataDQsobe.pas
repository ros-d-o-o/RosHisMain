unit DataDQsobe;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, Db, 
  mxtables, mxDB, mxstore, FireDAC.Stan.Intf, FireDAC.Stan.Option, 
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

type
  TdmSobe = class(TDataModule)
    dqSobe: TDecisionQuery;
    dcSobe: TDecisionCube;
    dsSobe: TDecisionSource;
    sqlSobe: TFDQuery;
    sqlSobeTIP_PROSTORA: TStringField;
    sqlSobeKATEGORIJA: TStringField;
    sqlSobeDATUM: TDateTimeField;
    sqlSobeOBRAT: TStringField;
    sqlSobeZASEDENE_SOBE: TFloatField;
    dcNocitve: TDecisionCube;
    dsNocitve: TDecisionSource;
    sqlNocitve: TFDQuery;
    StringField1: TStringField;
    StringField2: TStringField;
    DateTimeField1: TDateTimeField;
    StringField3: TStringField;
    sqlNocitveSTEV_NOCITVE: TFloatField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmSobe: TdmSobe;

implementation

{$R *.DFM}

end.
