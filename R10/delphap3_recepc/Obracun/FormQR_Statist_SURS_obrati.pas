unit FormQR_Statist_SURS_obrati;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, StdCtrls, ExtCtrls, DB, quickrpt, Qrctrls, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, QRExport, QRPDFFilt;

type
  TfrmQRStat_SURS_obr = class(TForm)
    PageHeader: TQRBand;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
    QRShape1: TQRShape;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel9: TQRLabel;
    Naziv_obrate: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel8: TQRLabel;
    DatumOd: TQRLabel;
    QRLabel13: TQRLabel;
    DatumDo: TQRLabel;
    PageFooter: TQRBand;
    QRDateTime: TQRSysData;
    QuickReport: TQuickRep;
    SQL_Stat_SURS_obr: TFDQuery;
    SQL_Stat_SURS_obrDRZAVA_ID_SURS: TFloatField;
    SQL_Stat_SURS_obrNAZIV_SURS: TStringField;
    SQL_Stat_SURS_obrSTEV_PRIJAV: TFloatField;
    SQL_Stat_SURS_obrSTEV_NOCITEV: TFloatField;
    GroupKategorija: TQRGroup;
    NogaKategorije: TQRBand;
    QRLabel1: TQRLabel;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    SQL_Stat_SURS_sum: TFDQuery;
    FloatField2: TFloatField;
    StringField1: TStringField;
    FloatField3: TFloatField;
    FloatField4: TFloatField;
    SQL_Stat_SURS_obrOBRAT_ID: TFloatField;
    SQL_Stat_SURS_obrNAZIV: TStringField;
    QRDBText1: TQRDBText;
    QRSubDetail1: TQRSubDetail;
    Drzava: TQRDBText;
    Naziv: TQRDBText;
    Priave: TQRDBText;
    Nocitve: TQRDBText;
    QRBand3: TQRBand;
    QRShape2: TQRShape;
    QRLabel3: TQRLabel;
    QRExpr3: TQRExpr;
    QRExpr4: TQRExpr;
    QRSubDetail2: TQRSubDetail;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRBand1: TQRBand;
    QRShape3: TQRShape;
    QRLabel2: TQRLabel;
    SQL_Stat_SURS_sumNAZIV: TStringField;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    procedure DatumOdPrint(sender: TObject; var Value: string);
    procedure DatumDoPrint(sender: TObject; var Value: string);
    procedure Naziv_obratePrint(sender: TObject; var Value: string);
    procedure QuickReportBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure QuickReportNeedData(Sender: TObject; var MoreData: Boolean);
  private
    { Private declarations }
    FPrvic : Boolean;
    OdObrata,DoObrata : LongInt;
  public
    { Public declarations }
    procedure TiskajStatistika_SURS_obr;
    procedure IzvoziStatistika_SURS_obr;
  end;

var
  frmQRStat_SURS_obr: TfrmQRStat_SURS_obr;



implementation

uses
  DataObracun, Global_params, UnitKonvertSQL, AsciiStandard, OdjavaGlob;

{$R *.DFM}

procedure TfrmQRStat_SURS_obr.IzvoziStatistika_SURS_obr;
var
  ImeDat : string;
begin
  with dmObracun do begin

    OdObrata := Integer(SeznamObratov.Objects[0]);
    DoObrata := Integer(SeznamObratov.Objects[SeznamObratov.Count-1]);


    SQL_Stat_SURS_obr.Close;
    SQL_Stat_SURS_obr.ParamByName('OdObr').AsInteger := OdObrata;
    SQL_Stat_SURS_obr.ParamByName('DoObr').AsInteger := DoObrata;
    SQL_Stat_SURS_obr.ParamByName('OdDatum').AsDateTime := DatumOd;
    SQL_Stat_SURS_obr.ParamByName('DoDatum').AsDateTime:= DatumDo;
    SQL_Stat_SURS_obr.Prepare;
    SQL_Stat_SURS_obr.Open;

    SQL_Stat_SURS_sum.Close;
    SQL_Stat_SURS_sum.ParamByName('OdObr').AsInteger := OdObrata;
    SQL_Stat_SURS_sum.ParamByName('DoObr').AsInteger := DoObrata;
    SQL_Stat_SURS_sum.ParamByName('OdDatum').AsDateTime := DatumOd;
    SQL_Stat_SURS_sum.ParamByName('DoDatum').AsDateTime:= DatumDo;
    SQL_Stat_SURS_sum.Prepare;
    SQL_Stat_SURS_sum.Open;

    if IzbiraPoti_prm then begin
      if dmObracun.PodajImeExcel(PotGosti_prm, 'STATISTIKA_SURS', ImeDat) then begin
        SaveToAscii(SQL_Stat_SURS_obr,ImeDat,true,true);
        SaveToAscii(SQL_Stat_SURS_sum,ImeDat,false,true);
        SplosnoSporocilo('Postopek je zakljuèen');
      end;
    end
    else begin
      SaveToAscii(SQL_Stat_SURS_obr,PotGosti_prm+'STATISTIKA_SURS.CSV',true,true);
      SaveToAscii(SQL_Stat_SURS_sum,PotGosti_prm+'STATISTIKA_SURS.CSV',false,true);
      SplosnoSporocilo('Postopek je zakljuèen');
    end;

    SQL_Stat_SURS_obr.Close;
    SQL_Stat_SURS_sum.Close;
  end;
end;

procedure TfrmQRStat_SURS_obr.TiskajStatistika_SURS_obr;
begin
  try
    QuickReport.Preview;
    {QuickReport.Print;}

  except
    QuickReport.QRPrinter.Free;
    QuickReport.QRPrinter := nil;
  end;
end;

procedure TfrmQRStat_SURS_obr.QuickReportBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  if OutputBin_Izp_prm <> 0 then
    QuickReport.PrinterSettings.OutputBin :=  PodajOutputBin(OutputBin_Izp_prm);

  FPrvic := true;

  with dmObracun do begin

    OdObrata := Integer(SeznamObratov.Objects[0]);
    DoObrata := Integer(SeznamObratov.Objects[SeznamObratov.Count-1]);


    SQL_Stat_SURS_obr.Close;
    SQL_Stat_SURS_obr.ParamByName('OdObr').AsInteger := OdObrata;
    SQL_Stat_SURS_obr.ParamByName('DoObr').AsInteger := DoObrata;
    SQL_Stat_SURS_obr.ParamByName('OdDatum').AsDateTime := DatumOd;
    SQL_Stat_SURS_obr.ParamByName('DoDatum').AsDateTime:= DatumDo;
    SQL_Stat_SURS_obr.Prepare;
    SQL_Stat_SURS_obr.Open;

    SQL_Stat_SURS_sum.Close;
    SQL_Stat_SURS_sum.ParamByName('OdObr').AsInteger := OdObrata;
    SQL_Stat_SURS_sum.ParamByName('DoObr').AsInteger := DoObrata;
    SQL_Stat_SURS_sum.ParamByName('OdDatum').AsDateTime := DatumOd;
    SQL_Stat_SURS_sum.ParamByName('DoDatum').AsDateTime:= DatumDo;
    SQL_Stat_SURS_sum.Prepare;
    SQL_Stat_SURS_sum.Open;
  end;
end;

procedure TfrmQRStat_SURS_obr.QuickReportNeedData(Sender: TObject;
  var MoreData: Boolean);
begin
  MoreData := FPrvic;
  FPrvic := False;
end;

procedure TfrmQRStat_SURS_obr.DatumOdPrint(sender: TObject; var Value: string);
begin
  with dmObracun do
    Value := DateToStr(DatumOd);
end;

procedure TfrmQRStat_SURS_obr.DatumDoPrint(sender: TObject; var Value: string);
begin
  with dmObracun do
    Value := DateToStr(DatumDo);
end;

procedure TfrmQRStat_SURS_obr.Naziv_obratePrint(sender: TObject;
  var Value: string);
begin
  with dmObracun do
    Value := NazivObrata(OceObrat)
end;

end.
