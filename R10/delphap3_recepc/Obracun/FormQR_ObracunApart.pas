unit FormQR_ObracunApart;

// QuickReport simple list 
// - Connect a datasource to the QuickReport component
// - Put QRDBText components on the Detail band

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, StdCtrls, ExtCtrls, DB, quickrpt, Qrctrls, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, QRExport, QRPDFFilt;

type
  TQRObracunApart = class(TForm)
    PageHeader: TQRBand;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
    QRLabel9: TQRLabel;
    Naziv_obrate: TQRLabel;
    QRLabel3: TQRLabel;
    DatumOd: TQRLabel;
    QRLabel13: TQRLabel;
    DatumDo: TQRLabel;
    Detail: TQRBand;
    Naziv_Storitve: TQRLabel;
    PageFooter: TQRBand;
    QRDateTime: TQRSysData;
    QRBand1: TQRBand;
    QRLabel6: TQRLabel;
    QuickReport: TQuickRep;
    Kolicina: TQRDBText;
    Cena: TQRDBText;
    Znesek: TQRDBText;
    QRLabel1: TQRLabel;
    QRShape1: TQRShape;
    NogaVrste: TQRBand;
    QRLabel8: TQRLabel;
    NogaKateg: TQRBand;
    QRLabel10: TQRLabel;
    QRShape3: TQRShape;
    OpisKategirije: TQRLabel;
    Group_Vrsta: TQRGroup;
    Group_Kateg: TQRGroup;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRExpr4: TQRExpr;
    QRExpr5: TQRExpr;
    QRLabel11: TQRLabel;
    QRLabel27: TQRLabel;
    QRLabel28: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabel24: TQRLabel;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRExpr21: TQRExpr;
    QRExpr7: TQRExpr;
    QRExpr8: TQRExpr;
    QRDBText10: TQRDBText;
    QRDBText11: TQRDBText;
    QRDBText12: TQRDBText;
    QRExpr22: TQRExpr;
    QRExpr23: TQRExpr;
    QRExpr24: TQRExpr;
    QRExpr12: TQRExpr;
    QRExpr13: TQRExpr;
    QRExpr14: TQRExpr;
    QRExpr15: TQRExpr;
    QRExpr16: TQRExpr;
    QRExpr17: TQRExpr;
    sqlPlacaneStor: TFDQuery;
    sqlPlacaneStorCena: TFloatField;
    sqlPlacaneStorOsnova: TFloatField;
    sqlPlacaneStorPromet: TFloatField;
    sqlPlacaneStorV_Davek: TFloatField;
    sqlPlacaneStorKATEGORIJA: TFloatField;
    sqlPlacaneStorVRSTA_STORITVE: TFloatField;
    sqlPlacaneStorSTORITEV_ID: TFloatField;
    sqlPlacaneStorDAVEK: TFloatField;
    sqlPlacaneStorKOLICINA: TFloatField;
    sqlPlacaneStorZNESEK: TFloatField;
    sqlPlacaneStorPOPUST: TFloatField;
    QRDBText1: TQRDBText;
    sqlPlacaneStorDATUM: TDateTimeField;
    QRExpr3: TQRExpr;
    QRExpr6: TQRExpr;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    procedure DatumOdPrint(sender: TObject; var Value: string);
    procedure DatumDoPrint(sender: TObject; var Value: string);
    procedure Naziv_obratePrint(sender: TObject; var Value: string);
    procedure Naziv_StoritvePrint(sender: TObject; var Value: string);
    procedure OpisKategirijePrint(sender: TObject; var Value: string);
    procedure sqlPlacaneStorCalcFields(DataSet: TDataSet);
  private
    { Private declarations }
    ID_oper : byte;
    ID_VsiObrati : boolean;
  public
    { Public declarations }
  end;

var
  QRObracunApart: TQRObracunApart;

  procedure ObdelajObracunApartmajev(ID : byte);

implementation

uses
  DataObracun, DataStor_Cenik, DataProstori, OdjavaGlob, UnitKonvertSQL, 
  DataSQL, Global_params;

{$R *.DFM}

procedure ObdelajObracunApartmajev(ID : byte);
begin
  QRObracunApart.ID_oper := ID;
  QRObracunApart.ID_VsiObrati := false{VsiObrati};


  with QRObracunApart,dmObracun do begin

    sqlPlacaneStor.Close;
    {sqlPlacaneStor.SQL.Clear;
    sqlPlacaneStor.SQL.Add(KonvertSQL.Prevedi_SQL(Stavek));}
    sqlPlacaneStor.ParamByName('OBRAT').AsInteger := TekociObrat;
    sqlPlacaneStor.ParamByName('ODDAT').AsDateTime := DatumOd;
    sqlPlacaneStor.ParamByName('DODAT').AsDateTime:= DatumDo;
    sqlPlacaneStor.ParamByName('KATOD').AsInteger := KategorijaOd;
    sqlPlacaneStor.ParamByName('KATDO').AsInteger := KategorijaDo;
    sqlPlacaneStor.Prepare;
    sqlPlacaneStor.Open;
  end;

  with QRObracunApart do begin

    if OutputBin_Izp_prm <> 0 then
      QuickReport.PrinterSettings.OutputBin :=  PodajOutputBin(OutputBin_Izp_prm);

    try
      QuickReport.Preview;
      {QuickReport.Print;}

    except
      QuickReport.QRPrinter.Free;
      QuickReport.QRPrinter := nil;
    end;
  end;

end;


procedure TQRObracunApart.DatumOdPrint(sender: TObject; var Value: string);
begin
  with dmObracun do
    Value := DateToStr(Int(DatumOd));
end;

procedure TQRObracunApart.DatumDoPrint(sender: TObject; var Value: string);
begin
  with dmObracun do
    Value := DateToStr(Int(DatumDo));
end;

procedure TQRObracunApart.Naziv_obratePrint(sender: TObject;
  var Value: string);
begin
  with dmObracun do
    Value := NazivObrata(TekociObrat);
end;

procedure TQRObracunApart.Naziv_StoritvePrint(sender: TObject;
  var Value: string);
begin
  with dmObracun do
    Value := NazivStoritve(sqlPlacaneStorVRSTA_STORITVE.AsInteger,
                           sqlPlacaneStorSTORITEV_ID.AsInteger);
end;

procedure TQRObracunApart.OpisKategirijePrint(sender: TObject;
  var Value: string);
begin
  with dmObracun do
    Value := NazivKategorije(sqlPlacaneStorKATEGORIJA.AsInteger);
end;

procedure TQRObracunApart.sqlPlacaneStorCalcFields(DataSet: TDataSet);
begin
  if sqlPlacaneStorKOLICINA.AsFloat<>0 then
    sqlPlacaneStor['Cena'] := sqlPlacaneStorZNESEK.AsFloat /
                              sqlPlacaneStorKOLICINA.AsFloat
  else
    sqlPlacaneStor['Cena'] := 0;

  sqlPlacaneStor['Promet'] := sqlPlacaneStorZNESEK.AsFloat - sqlPlacaneStorPOPUST.AsFloat;

  sqlPlacaneStor['Osnova'] := sqlPlacaneStorPromet.AsFloat / (100 + sqlPlacaneStorDAVEK.AsFloat) * 100;

  sqlPlacaneStor['V_Davek'] := sqlPlacaneStorPromet.AsFloat - sqlPlacaneStorOsnova.AsFloat;

end;

end.
