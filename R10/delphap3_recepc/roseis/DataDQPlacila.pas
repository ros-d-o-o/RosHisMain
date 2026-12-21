unit DataDQPlacila;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, Db, 
  mxDB, mxstore, mxtables, FireDAC.Stan.Intf, FireDAC.Stan.Option, 
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

type
  TdmPlacila = class(TDataModule)
    dqPlacila: TDecisionQuery;
    dcPlacila: TDecisionCube;
    dsPlacila: TDecisionSource;
    sqlPlacila: TFDQuery;
    sqlPlacilaTIP_PLACILO_ID: TStringField;
    sqlPlacilaDATUM: TDateTimeField;
    sqlPlacilaZNESEK: TFloatField;
    sqlPlacilaNETO_ZNESEK: TFloatField;
    sqlPlacilaOBRAT: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmPlacila: TdmPlacila;

implementation

{$R *.DFM}

end.
