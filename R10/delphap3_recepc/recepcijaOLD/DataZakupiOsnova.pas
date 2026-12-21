unit DataZakupiOsnova;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DATAOSNOVA, Db, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmZakupiOsnova = class(TdmOsnova)
    tblZakupi: TFDTable;
    tblZakupiPOGODBA_ID: TFloatField;
    tblZakupiDATUM_OD: TDateTimeField;
    tblZakupiOBRAT_ID: TFloatField;
    tblZakupiTIP_PROSTOR_ID: TFloatField;
    tblZakupiDATUM_DO: TDateTimeField;
    tblZakupiPARTNER_ID: TFloatField;
    tblZakupiSTEVILO: TFloatField;
    tblZakupiOPCIJA: TFloatField;
    tblZakupiPROSTOR_ID: TFloatField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmZakupiOsnova: TdmZakupiOsnova;

implementation

{$R *.DFM}

end.
