unit FormQR_AvansniRacuni;

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, quickrpt, Qrctrls, QRPrntr, QRExport, QRPDFFilt;

type
  TfrmQR_AvansniRacuni = class(TForm)
    PageHeader: TQRBand;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
    QRShape1: TQRShape;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel9: TQRLabel;
    Naziv_obrate: TQRLabel;
    QRLabel3: TQRLabel;
    Detail_sint: TQRBand;
    ImeGosta: TQRDBText;
    DatumPlac: TQRDBText;
    Znesek: TQRDBText;
    Rezervacija: TQRDBText;
    PageFooter: TQRBand;
    QRDateTime: TQRSysData;
    QuickReport: TQuickRep;
    PromptOd: TQRLabel;
    DatumOd: TQRLabel;
    PromptDo: TQRLabel;
    DatumDo: TQRLabel;
    QRLabel5: TQRLabel;
    QRDBText2: TQRDBText;
    QRLabel6: TQRLabel;
    QRBand2: TQRBand;
    QRDBText4: TQRDBText;
    QRLabel8: TQRLabel;
    Opis: TQRLabel;
    QRLabel13: TQRLabel;
    QRDBText5: TQRDBText;
    QRDBText1: TQRDBText;
    Detail_anal: TQRBand;
    QRGroup1: TQRGroup;
    QRDBText3: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRBand3: TQRBand;
    QRExpr5: TQRExpr;
    QRExpr6: TQRExpr;
    QRDBText10: TQRDBText;
    QRDBText11: TQRDBText;
    QRDBText12: TQRDBText;
    QRDBText13: TQRDBText;
    QRDBText14: TQRDBText;
    QRDBText15: TQRDBText;
    QRDBText16: TQRDBText;
    QRBand1: TQRBand;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRShape2: TQRShape;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
    QRDBText17: TQRDBText;
    QRDBText18: TQRDBText;
    QRDBText19: TQRDBText;
    QRShape3: TQRShape;
    QRShape4: TQRShape;
    QRDBText20: TQRDBText;
    QRExpr4: TQRExpr;
    QRLabel18: TQRLabel;
    QRExpr7: TQRExpr;
    QRExpr8: TQRExpr;
    QRExpr9: TQRExpr;
    QRLabel19: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel21: TQRLabel;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    procedure Naziv_obratePrint(sender: TObject; var Value: string);
    procedure DatumOdPrint(sender: TObject; var Value: string);
    procedure DatumDoPrint(sender: TObject; var Value: string);
    procedure NaslovPrint(sender: TObject; var Value: string);
    procedure QRBand2BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure OpisPrint(sender: TObject; var Value: String);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmQR_AvansniRacuni: TfrmQR_AvansniRacuni;

  procedure TiskajAvanseRacune;


implementation

uses DataObracun, Global_params, FormAvansniRacuni;

{$R *.DFM}

procedure TiskajAvanseRacune;
begin
  with frmQR_AvansniRacuni do begin

    case frmAvansniRacuni.rgS_A.ItemIndex of
      0 : begin
            QRGroup1.Enabled := false;
            QRBand3.Enabled := false;

            Detail_anal.Enabled := false;
            Detail_anal.BandType := rbOverlay;

            Detail_sint.Enabled := true;
            Detail_sint.BandType := rbDetail;

            QRShape1.Enabled := true;
            QRBand1.Enabled := false;

            QRLabel8.Enabled := false;
            QRExpr7.Enabled := false;
            QRExpr8.Enabled := false;
            QRExpr9.Enabled := false;
          end;
      1 : begin
            QRGroup1.Enabled := true;
            QRBand3.Enabled := true;

            Detail_sint.Enabled := false;
            Detail_sint.BandType := rbOverlay;

            Detail_anal.Enabled := true;
            Detail_anal.BandType := rbDetail;

            QRShape1.Enabled := false;
            QRBand1.Enabled := true;
          end;
    end;

    Opis.Enabled := frmAvansniRacuni.cbObdobje.Checked;
    PromptOd.Enabled := frmAvansniRacuni.cbObdobje.Checked;
    DatumOd.Enabled := frmAvansniRacuni.cbObdobje.Checked;
    PromptDo.Enabled := frmAvansniRacuni.cbObdobje.Checked;
    DatumDo.Enabled := frmAvansniRacuni.cbObdobje.Checked;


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

procedure TfrmQR_AvansniRacuni.Naziv_obratePrint(sender: TObject;
  var Value: string);
begin
  with dmObracun do
    Value := NazivObrata(TekociObrat);
end;

procedure TfrmQR_AvansniRacuni.DatumOdPrint(sender: TObject;
  var Value: string);
begin
  with dmObracun do
    Value := DateToStr(DatumOd);
end;

procedure TfrmQR_AvansniRacuni.DatumDoPrint(sender: TObject;
  var Value: string);
begin
  with dmObracun do
    Value := DateToStr(DatumDo);
end;

procedure TfrmQR_AvansniRacuni.NaslovPrint(sender: TObject; var Value: string);
begin
  if frmAvansniRacuni.rgKoristiAvans.ItemIndex=0 then
    Value := 'PREGLED NEKORIŠÈENIH AVANSNIH RAÈUNOV'
  else if frmAvansniRacuni.rgKoristiAvans.ItemIndex=1 then
    Value := 'PREGLED KORIŠÈENIH AVANSNIH RAÈUNOV';
end;

procedure TfrmQR_AvansniRacuni.QRBand2BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  QRLabel19.Caption := FormatFloat('###,###,##0.00',frmAvansniRacuni.ZnesekSkup);
  QRLabel20.Caption := FormatFloat('###,###,##0.00',frmAvansniRacuni.IzkorSkup);
  QRLabel21.Caption := FormatFloat('###,###,##0.00',frmAvansniRacuni.ZnesekSkup-frmAvansniRacuni.IzkorSkup);
end;

procedure TfrmQR_AvansniRacuni.OpisPrint(sender: TObject;
  var Value: String);
begin
  if frmAvansniRacuni.rgObdobje.ItemIndex=0 then
    Value := 'Prejeta akontacija -'
  else if frmAvansniRacuni.rgObdobje.ItemIndex=1 then
    Value := 'Korišèena akontacija -';
end;

end.
