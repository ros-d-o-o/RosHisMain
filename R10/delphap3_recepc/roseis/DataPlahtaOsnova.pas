unit DataPlahtaOsnova;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, DataOsnova, Db, FireDAC.Stan.Intf, FireDAC.Stan.Option, 
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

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
    procedure dmOsnovaCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    function OdpriTabelo : boolean;
    function ZapriTabelo : boolean;
  end;

var
  dmPlahtaOsnova: TdmPlahtaOsnova;

implementation

{$R *.DFM}

function TdmPlahtaOsnova.OdpriTabelo : boolean;
begin
  Result := false;
(*  try
    tblPlahta.Close;
    tblPlahta.Exclusive := true;
    tblPlahta.Open;
    Result := true;
  except
  end;  *)
end;

function TdmPlahtaOsnova.ZapriTabelo : boolean;
begin
  Result := false;
(*  try
    {tblPlahta.EmptyTable;}
    tblPlahta.Close;
    tblPlahta.Exclusive := false;
    Result := true;
  except
  end;  *)
end;

procedure TdmPlahtaOsnova.dmOsnovaCreate(Sender: TObject);
begin
{  inherited;
  ZapriTabelo;}
end;

end.
