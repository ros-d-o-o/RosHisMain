unit FormQR_StanjeGostov;

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, MipsComp, StdCtrls, ExtCtrls, quickrpt, Qrctrls, QRExport, QRPDFFilt;

type
  TQRStanjeGostov = class(TForm)
    PageHeader: TQRBand;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
    QRShape1: TQRShape;
    QRLabel2: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel9: TQRLabel;
    Naziv_obrate: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel8: TQRLabel;
    DatumOd: TQRLabel;
    QRLabel13: TQRLabel;
    DatumDo: TQRLabel;
    Detail: TQRBand;
    Nocitve_dan: TQRLabel;
    Kategorija: TQRLabel;
    Nocitve_mesec: TQRLabel;
    PageFooter: TQRBand;
    QRDateTime: TQRSysData;
    QRBand1: TQRBand;
    SkupNocitve_dan: TQRLabel;
    SkupNocitve_mesec: TQRLabel;
    QRLabel3: TQRLabel;
    QRShape2: TQRShape;
    QuickReport: TQuickRep;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    procedure DatumOdPrint(sender: TObject; var Value: string);
    procedure DatumDoPrint(sender: TObject; var Value: string);
    procedure Naziv_obratePrint(sender: TObject; var Value: string);
    procedure SkupNocitve_danPrint(sender: TObject; var Value: string);
    procedure SkupNocitve_mesecPrint(sender: TObject; var Value: string);
    procedure DetailAfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure DetailBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QuickReportBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure QuickReportNeedData(Sender: TObject; var MoreData: Boolean);
  private
    { Private declarations }
    grdStanjeGostov: TStringGrid;
    Row : LongInt;
    SkupNoci_D,SkupNoci_M : LongInt;
  public
    { Public declarations }
  end;

var
  QRStanjeGostov: TQRStanjeGostov;

  procedure TiskajStanjeGostov(grdStanje: TStringGrid;
                               SkN_D,SkN_M : LongInt);

implementation

uses DataObracun, Global_params;

{$R *.DFM}

procedure TiskajStanjeGostov(grdStanje: TStringGrid;
                               SkN_D,SkN_M : LongInt);
begin
  with QRStanjeGostov do begin
    grdStanjeGostov := grdStanje;
    SkupNoci_D := SkN_D;
    SkupNoci_M := SkN_M;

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

procedure TQRStanjeGostov.DatumOdPrint(sender: TObject; var Value: string);
begin
  with dmObracun do
    Value := DateToStr(DatumOd);
end;

procedure TQRStanjeGostov.DatumDoPrint(sender: TObject; var Value: string);
begin
  with dmObracun do
    Value := DateToStr(DatumdO);
end;

procedure TQRStanjeGostov.Naziv_obratePrint(sender: TObject;
  var Value: string);
begin
  with dmObracun do
    Value := NazivObrata(TekociObrat);
end;

procedure TQRStanjeGostov.QuickReportBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  Row := 1;
end;

procedure TQRStanjeGostov.QuickReportNeedData(Sender: TObject;
  var MoreData: Boolean);
begin
  if (Row < grdStanjeGostov.RowCount) AND
     (grdStanjeGostov.Cells[1,Row] <> '') then
    MoreData := true
  else
    MoreData := false;
end;

procedure TQRStanjeGostov.DetailAfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
  Inc(Row);
end;

procedure TQRStanjeGostov.DetailBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  Kategorija.Caption := grdStanjeGostov.Cells[1,Row];
  Nocitve_dan.Caption := grdStanjeGostov.Cells[2,Row];
  Nocitve_mesec.Caption := grdStanjeGostov.Cells[3,Row];
end;

procedure TQRStanjeGostov.SkupNocitve_danPrint(sender: TObject;
  var Value: string);
begin
  Value := IntToStr(SkupNoci_D);
end;

procedure TQRStanjeGostov.SkupNocitve_mesecPrint(sender: TObject;
  var Value: string);
begin
  Value := IntToStr(SkupNoci_M);
end;

end.
