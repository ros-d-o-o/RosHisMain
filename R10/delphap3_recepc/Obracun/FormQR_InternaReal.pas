unit FormQR_InternaReal;

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, quickrpt, Qrctrls, QRExport, QRPDFFilt;

type
  TfrmQR_InternaReal = class(TForm)
    PageHeader: TQRBand;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
    QRShape1: TQRShape;
    QRLabel4: TQRLabel;
    QRLabel9: TQRLabel;
    Naziv_obrate: TQRLabel;
    Detail: TQRBand;
    Znesek: TQRDBText;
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
    QRGroup1: TQRGroup;
    QRBand1: TQRBand;
    QRDBText18: TQRDBText;
    QRLabel36: TQRLabel;
    QRExpr5: TQRExpr;
    QRBand2: TQRBand;
    QRDBText4: TQRDBText;
    QRLabel8: TQRLabel;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRExpr3: TQRExpr;
    QRDBText1: TQRDBText;
    QRExpr4: TQRExpr;
    QRExpr6: TQRExpr;
    QRLabel1: TQRLabel;
    QRGroup2: TQRGroup;
    QRDBText3: TQRDBText;
    QRGroup3: TQRGroup;
    QRDBText5: TQRDBText;
    QRGroup4: TQRGroup;
    QRDBText6: TQRDBText;
    QRBand3: TQRBand;
    QRLabel2: TQRLabel;
    QRExpr7: TQRExpr;
    QRExpr8: TQRExpr;
    QRExpr9: TQRExpr;
    QRBand4: TQRBand;
    QRLabel3: TQRLabel;
    QRExpr10: TQRExpr;
    QRExpr11: TQRExpr;
    QRExpr12: TQRExpr;
    QRBand5: TQRBand;
    QRLabel7: TQRLabel;
    QRExpr13: TQRExpr;
    QRExpr14: TQRExpr;
    QRExpr15: TQRExpr;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    QRGroup5: TQRGroup;
    QRDBText11: TQRDBText;
    QRLabel10: TQRLabel;
    QRBand6: TQRBand;
    QRDBText12: TQRDBText;
    QRLabel11: TQRLabel;
    QRExpr16: TQRExpr;
    QRExpr17: TQRExpr;
    QRExpr18: TQRExpr;
    QRDBText13: TQRDBText;
    QRDBText14: TQRDBText;
    QRDBText15: TQRDBText;
    QRDBText16: TQRDBText;
    QRDBText17: TQRDBText;
    QRDBText19: TQRDBText;
    QRDBText20: TQRDBText;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    procedure Naziv_obratePrint(sender: TObject; var Value: string);
    procedure DatumOdPrint(sender: TObject; var Value: string);
    procedure DatumDoPrint(sender: TObject; var Value: string);
    procedure QuickReportBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure TiskajInternaReal;
  end;

var
  frmQR_InternaReal: TfrmQR_InternaReal;



implementation

uses DataObracun, Global_params, UnitPrevod, FormInternaReal;

{$R *.DFM}

procedure TfrmQR_InternaReal.TiskajInternaReal;
begin
  with frmQR_InternaReal do begin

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

procedure TfrmQR_InternaReal.Naziv_obratePrint(sender: TObject;
  var Value: string);
begin
  with dmObracun do
    Value := NazivObrata(TekociObrat);
end;

procedure TfrmQR_InternaReal.DatumOdPrint(sender: TObject;
  var Value: string);
begin
  with dmObracun do
    Value := DateToStr(DatumOd);
end;

procedure TfrmQR_InternaReal.DatumDoPrint(sender: TObject;
  var Value: string);
begin
  with dmObracun do
    Value := DateToStr(DatumDo);
end;

procedure TfrmQR_InternaReal.QuickReportBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  QRGroup1.Enabled := frmInternaReal.cb_SM.Checked;
  QRBand1.Enabled := frmInternaReal.cb_SM.Checked;

  QRGroup2.Enabled := frmInternaReal.cb_VS.Checked;
  QRBand3.Enabled := frmInternaReal.cb_VS.Checked;

  QRGroup3.Enabled := frmInternaReal.cb_L.Checked;
  QRBand4.Enabled := frmInternaReal.cb_L.Checked;

  QRGroup4.Enabled := frmInternaReal.cb_SN.Checked;
  QRBand5.Enabled := frmInternaReal.cb_SN.Checked;

  QRGroup5.Enabled := frmInternaReal.cb_R.Checked;
  QRBand6.Enabled := frmInternaReal.cb_R.Checked;

  QRDBText2.Enabled := frmInternaReal.rgOblika.ItemIndex = 0;
  QRLabel1.Enabled := frmInternaReal.rgOblika.ItemIndex = 0;
end;

end.
