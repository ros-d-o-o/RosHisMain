unit FormQR_ObracunApartSobe;

// QuickReport simple list
// - Connect a datasource to the QuickReport component
// - Put QRDBText components on the Detail band

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  StdCtrls, ExtCtrls, DB, quickrpt, Qrctrls, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TQRObracunApartSobe = class(TForm)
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
    QRBand1: TQRBand;
    QRLabel6: TQRLabel;
    QuickReport: TQuickRep;
    Kolicina: TQRDBText;
    Cena: TQRDBText;
    Znesek: TQRDBText;
    QRLabel1: TQRLabel;
    QRShape1: TQRShape;
    NogaDatum: TQRBand;
    QRLabel8: TQRLabel;
    NogaSoba: TQRBand;
    QRLabel10: TQRLabel;
    QRShape3: TQRShape;
    Group_Soba: TQRGroup;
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
    QRDBText1: TQRDBText;
    QRExpr3: TQRExpr;
    QRExpr6: TQRExpr;
    sqlRacunSobe: TFDQuery;
    sqlRacunSobeOsnova: TFloatField;
    sqlRacunSobePromet: TFloatField;
    sqlRacunSobeV_Davek: TFloatField;
    Group_Datum: TQRGroup;
    QRDBText2: TQRDBText;
    QRBand2: TQRBand;
    QRLabel2: TQRLabel;
    QRExpr9: TQRExpr;
    QRExpr10: TQRExpr;
    QRExpr11: TQRExpr;
    QRExpr18: TQRExpr;
    QRExpr19: TQRExpr;
    QRExpr20: TQRExpr;
    QRLabel5: TQRLabel;
    sqlRacunSobeDATUM: TDateTimeField;
    sqlRacunSobeNAZIV: TStringField;
    sqlRacunSobeDAVEK_PROC: TFloatField;
    sqlRacunSobeKOLICINA: TFloatField;
    sqlRacunSobeCENA_SIT: TFloatField;
    sqlRacunSobeZNESEK: TFloatField;
    sqlRacunSobePOPUST: TFloatField;
    sqlRacunSobePROSTOR_ID: TFloatField;
    QRDBText3: TQRDBText;
    procedure DatumOdPrint(sender: TObject; var Value: string);
    procedure DatumDoPrint(sender: TObject; var Value: string);
    procedure Naziv_obratePrint(sender: TObject; var Value: string);
    procedure sqlRacunSobeCalcFields(DataSet: TDataSet);
  private
    { Private declarations }
    ID_oper : byte;
    ID_VsiObrati : boolean;
  public
    { Public declarations }
  end;

var
  QRObracunApartSobe: TQRObracunApartSobe;

  procedure ObdelajObracunApartSobe(ID : byte);

implementation

uses
  DataObracun, DataStor_Cenik, DataProstori, OdjavaGlob, UnitKonvertSQL, 
  DataSQL, Global_params, FormQR_ObracunApart;

{$R *.DFM}

procedure ObdelajObracunApartSobe(ID : byte);
begin
  QRObracunApartSobe.ID_oper := ID;
  QRObracunApartSobe.ID_VsiObrati := false{VsiObrati};


  with QRObracunApartSobe,dmObracun do begin

(*    sqlPlacaneStor.Close;
    {sqlPlacaneStor.SQL.Clear;
    sqlPlacaneStor.SQL.Add(KonvertSQL.Prevedi_SQL(Stavek));}
    sqlPlacaneStor.ParamByName('OBRAT').AsInteger := TekociObrat;
    sqlPlacaneStor.ParamByName('ODDAT').AsDateTime := DatumOd;
    sqlPlacaneStor.ParamByName('DODAT').AsDateTime:= DatumDo;
    sqlPlacaneStor.ParamByName('KATOD').AsInteger := KategorijaOd;
    sqlPlacaneStor.ParamByName('KATDO').AsInteger := KategorijaDo;
    sqlPlacaneStor.Prepare;
    sqlPlacaneStor.Open; *)

    sqlRacunSobe.Close;
    sqlRacunSobe.ParamByName('OBRAT').AsInteger := TekociObrat;
    sqlRacunSobe.ParamByName('ODDAT').AsDateTime := DatumOd;
    sqlRacunSobe.ParamByName('DODAT').AsDateTime:= DatumDo;
    sqlRacunSobe.Prepare;
    sqlRacunSobe.Open;

  end;

  with QRObracunApartSobe do begin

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


procedure TQRObracunApartSobe.DatumOdPrint(sender: TObject; var Value: string);
begin
  with dmObracun do
    Value := DateToStr(Int(DatumOd));
end;

procedure TQRObracunApartSobe.DatumDoPrint(sender: TObject; var Value: string);
begin
  with dmObracun do
    Value := DateToStr(Int(DatumDo));
end;

procedure TQRObracunApartSobe.Naziv_obratePrint(sender: TObject;
  var Value: string);
begin
  with dmObracun do
    Value := NazivObrata(TekociObrat);
end;

procedure TQRObracunApartSobe.sqlRacunSobeCalcFields(DataSet: TDataSet);
begin
(*  if sqlRacunSobeKOLICINA.AsFloat<>0 then
    sqlRacunSobe['Cena'] := sqlRacunSobeZNESEK.AsFloat /
                              sqlRacunSobeKOLICINA.AsFloat
  else*)

  sqlRacunSobe['Promet'] := sqlRacunSobeZNESEK.AsFloat - sqlRacunSobePOPUST.AsFloat;

  sqlRacunSobe['Osnova'] := sqlRacunSobePromet.AsFloat / (100 + sqlRacunSobeDAVEK_PROC.AsFloat) * 100;

  sqlRacunSobe['V_Davek'] := sqlRacunSobePromet.AsFloat - sqlRacunSobeOsnova.AsFloat;

end;

end.
