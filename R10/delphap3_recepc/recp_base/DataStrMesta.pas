unit DataStrMesta;

interface

uses
  SysUtils, Windows, Classes, Graphics, Controls, Forms, Dialogs, DB, 
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmStrMesta = class(TDataModule)
    tblStrMestaSTR_MESTO_ID: TFloatField;
    tblStrMestaOCE_STR_MESTO_ID: TFloatField;
    tblStrMestaTIP_STR_MESTO: TFloatField;
    tblStrMestaNAZIV: TStringField;
    tblStrMestaPOD_NAZIV: TStringField;
    tblStrMestaNAS_ULICA: TStringField;
    tblStrMestaNAS_POSTA: TStringField;
    tblStrMestaNAS_KRAJ: TStringField;
    tblStrMestaTEL: TStringField;
    tblStrMestaFAX: TStringField;
    tblStrMestaKON_OSEBA: TStringField;
    tblStrMestaDIREKTOR: TStringField;
    tblStrMestaZIRO: TStringField;
    tblStrMestaSKLIC: TStringField;
    tblStrMestaKNJIG_SIFRA: TFloatField;
    tblStrMestaBPIZD_ID: TFloatField;
    tblStrMestaOPOMBA: TStringField;
    dsStrMesta: TDataSource;
    tblStrMesta: TFDTable;
    procedure DataModuleCreate(Sender: TObject);
    procedure tblStrMestaNewRecord(DataSet: TDataSet);
  private
    { private declarations }
  public
    { public declarations }
  end;

var
  dmStrMesta: TdmStrMesta;

implementation

{$R *.DFM}

procedure TdmStrMesta.DataModuleCreate(Sender: TObject);
begin
  tblStrMesta.Open;
end;

procedure TdmStrMesta.tblStrMestaNewRecord(DataSet: TDataSet);
begin
  tblStrMesta['OCE_STR_MESTO_ID'] := 0;
  tblStrMesta['TIP_STR_MESTO'] := 0;
  tblStrMesta['KNJIG_SIFRA'] := 0;
  tblStrMesta['BPIZD_ID'] := 0;
end;

end.