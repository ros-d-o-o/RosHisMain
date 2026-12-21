unit FormQR_PredcasniOdh;

// QuickReport simple list 
// - Connect a datasource to the QuickReport component
// - Put QRDBText components on the Detail band

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, quickrpt, Qrctrls, QRExport, QRPDFFilt;

type
  TQRPredcasniOdh = class(TForm)
    PageHeader: TQRBand;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
    QRShape1: TQRShape;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel9: TQRLabel;
    Naziv_obrate: TQRLabel;
    Detail: TQRBand;
    ImeGosta: TQRDBText;
    DatumRojstva: TQRDBText;
    Datum_prih: TQRDBText;
    Datum_odh: TQRDBText;
    DrzavaGosta: TQRDBText;
    PageFooter: TQRBand;
    QRDateTime: TQRSysData;
    QuickReport: TQuickRep;
    QRMemo1: TQRMemo;
    QRLabel3: TQRLabel;
    Od_datuma: TQRLabel;
    QRLabel10: TQRLabel;
    Do_datuma: TQRLabel;
    QRDBText1: TQRDBText;
    QRLabel4: TQRLabel;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRLabel8: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRBand1: TQRBand;
    QRLabel13: TQRLabel;
    QRExpr1: TQRExpr;
    QRDBText5: TQRDBText;
    QRLabel14: TQRLabel;
    QRExpr2: TQRExpr;
    QRLabel15: TQRLabel;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    procedure Naziv_obratePrint(sender: TObject; var Value: string);
    procedure DetailBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure Od_datumaPrint(sender: TObject; var Value: String);
    procedure Do_datumaPrint(sender: TObject; var Value: String);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  QRPredcasniOdh: TQRPredcasniOdh;

  procedure TiskajPredcasneOdhode;

implementation

uses DataListe, Global_params, FormPredcasniOdh;

{$R *.DFM}

procedure TiskajPredcasneOdhode;
begin
  with QRPredcasniOdh do begin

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

procedure TQRPredcasniOdh.Naziv_obratePrint(sender: TObject;
  var Value: string);
begin
  with dmListe do
    Value := NazivObrata(TekociObrat);
end;

procedure TQRPredcasniOdh.DetailBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  with frmPredcasniOdh do
    if (sqlPredcasni['OPOMBA_RACUNA']<>'') AND (sqlPredcasni['OPOMBA_RACUNA']<>Null) then begin
      Detail.Height := 40;
      QRMemo1.Lines.Text := sqlPredcasni['OPOMBA_RACUNA'];
    end
    else begin
      QRMemo1.Lines.Text := '';
      Detail.Height := 22;
    end;
end;

procedure TQRPredcasniOdh.Od_datumaPrint(sender: TObject;
  var Value: String);
begin
  with dmListe do
    Value := DateToStr(DatumOd);
end;

procedure TQRPredcasniOdh.Do_datumaPrint(sender: TObject;
  var Value: String);
begin
  with dmListe do
    Value := DateToStr(DatumDo);
end;

end.
