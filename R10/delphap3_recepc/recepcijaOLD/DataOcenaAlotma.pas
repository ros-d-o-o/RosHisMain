unit DataOcenaAlotma;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DATAOSNOVA, Db, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmOcenaAlotma = class(TdmOsnova)
    tblOcenaAlotma: TFDTable;
    tblOcenaAlotmaPOGODBA_ID: TFloatField;
    tblOcenaAlotmaOBRAT_ID: TFloatField;
    tblOcenaAlotmaTIP_PROSTOR_ID: TFloatField;
    tblOcenaAlotmaDATUM_OD: TDateTimeField;
    tblOcenaAlotmaDATUM_DO: TDateTimeField;
    tblOcenaAlotmaPARTNER_ID: TFloatField;
    tblOcenaAlotmaSTEVILO: TFloatField;
    tblOcenaAlotmaOpistipa: TStringField;
    tblOcenaAlotmaNazivobrata: TStringField;
    dsOcenaAlotma: TDataSource;
    procedure tblOcenaAlotmaCalcFields(DataSet: TDataSet);
    procedure tblOcenaAlotmaNewRecord(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmOcenaAlotma: TdmOcenaAlotma;

implementation

uses
  DataTipiProstorov, RecpGlob, DataPogodbe;

{$R *.DFM}

procedure TdmOcenaAlotma.tblOcenaAlotmaCalcFields(DataSet: TDataSet);
var
  Obrat : Integer;
begin
  Obrat := tblOcenaAlotmaOBRAT_ID.AsInteger;
  if Obrat<0 then
    Obrat := 0;
  tblOcenaAlotmaNazivobrata.AsString := NazivObrata(Obrat);
                                   {SeznamObratov[PozicijaObrata(Obrat)];}

end;

procedure TdmOcenaAlotma.tblOcenaAlotmaNewRecord(DataSet: TDataSet);
begin
  inherited;
  with dmPogodbe do
    begin
      tblOcenaAlotmaPOGODBA_ID.AsInteger := TekociPrikaz;
      tblOcenaAlotmaOBRAT_ID.AsInteger := TekociObrat;
      tblOcenaAlotmaTIP_PROSTOR_ID.AsInteger := 0;
      tblOcenaAlotmaDATUM_OD.AsDateTime := tblPogodbeDAT_VELJ_OD.AsDateTime;
      tblOcenaAlotmaDATUM_DO.AsDateTime := tblPogodbeDAT_VELJ_DO.AsDateTime;
      tblOcenaAlotmaPARTNER_ID.AsInteger := tblPogodbePOG_PARTNER_ID.AsInteger;
      tblOcenaAlotmaSTEVILO.AsInteger := 1;
    end;
end;

end.
