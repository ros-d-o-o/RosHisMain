unit FormQR_IztrzekReceptorjev;

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, quickrpt, Qrctrls, QRExport, QRPDFFilt;

type
  TQRIztrzekReceprotjev = class(TForm)
    SkupajReceptor: TQRBand;
    QRLabel6: TQRLabel;
    QRShape2: TQRShape;
    PageFooter: TQRBand;
    QRDateTime: TQRSysData;
    PageHeader: TQRBand;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
    QRLabel9: TQRLabel;
    Naziv_obrate: TQRLabel;
    QRLabel3: TQRLabel;
    DatumUraOd: TQRLabel;
    QRLabel13: TQRLabel;
    DatumUraDo: TQRLabel;
    QRShape4: TQRShape;
    QuickReport: TQuickRep;
    QRLabel2: TQRLabel;
    QRLabel4: TQRLabel;
    GlavaReceptor: TQRGroup;
    Skupaj: TQRBand;
    QRShape1: TQRShape;
    QRLabel5: TQRLabel;
    DetailReceptor: TQRBand;
    Naziv_placila: TQRDBText;
    Znesek_placila: TQRDBText;
    QRLabel1: TQRLabel;
    Naziv: TQRDBText;
    SkupajRec: TQRExpr;
    SkupajVsi: TQRExpr;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    procedure DatumUraOdPrint(sender: TObject; var Value: string);
    procedure DatumUraDoPrint(sender: TObject; var Value: string);
    procedure Naziv_obratePrint(sender: TObject; var Value: string);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  QRIztrzekReceprotjev: TQRIztrzekReceprotjev;

  procedure TiskajIztrzekReceptorjev;

implementation

uses DataObracun, Global_params;

{$R *.DFM}

procedure TiskajIztrzekReceptorjev;
begin
  with QRIztrzekReceprotjev do begin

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

procedure TQRIztrzekReceprotjev.DatumUraOdPrint(sender: TObject;
  var Value: string);
begin
  with dmObracun do
    Value := DateToStr(DatumOd);
end;

procedure TQRIztrzekReceprotjev.DatumUraDoPrint(sender: TObject;
  var Value: string);
begin
  with dmObracun do
    Value := DateToStr(DatumDo);
end;

procedure TQRIztrzekReceprotjev.Naziv_obratePrint(sender: TObject;
  var Value: string);
begin
  with dmObracun do
    Value := NazivObrata(TekociObrat);
end;

end.
