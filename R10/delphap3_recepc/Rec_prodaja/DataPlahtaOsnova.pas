unit DataPlahtaOsnova;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataOsnova, Db, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmPlahtaOsnova = class(TdmOsnova)
    tblPlahta: TFDTable;
    tblPlahtaDATUM: TDateTimeField;
    tblPlahtaTIP_PROSTOR: TStringField;
    tblPlahtaPROSTO: TFloatField;
    tblPlahtaTIP_PROSTO: TStringField;
    tblPlahtaZASEDENO: TFloatField;
    tblPlahtaKAPACITETA: TFloatField;
    tblPlahtaAVANS: TFloatField;
    tblPlahtaCENA: TFloatField;
    tblPlahtaPOPUST: TFloatField;
    tblPlahtaTIP_ZASEDENOSTI: TFloatField;
    tblPlahtaPROSTOR_ID: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmPlahtaOsnova: TdmPlahtaOsnova;

implementation

{$R *.DFM}

end.
