unit FormQR_DelovniNalog;

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, quickrpt, Qrctrls, QRExport, QRPDFFilt;

type
  TfrmQR_DerlovniNalog = class(TForm)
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
    QRGroup1: TQRGroup;
    QRGroup3: TQRGroup;
    QRGroup4: TQRGroup;
    QRGroup5: TQRGroup;
    QRLabel5: TQRLabel;
    QRDBText2: TQRDBText;
    QRLabel6: TQRLabel;
    QRBand2: TQRBand;
    QRDBText4: TQRDBText;
    QRLabel8: TQRLabel;
    QRExpr1: TQRExpr;
    QRExpr3: TQRExpr;
    QRDBText1: TQRDBText;
    QRExpr6: TQRExpr;
    QRLabel1: TQRLabel;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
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
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    QRDBText11: TQRDBText;
    QRLabel10: TQRLabel;
    QRBand6: TQRBand;
    QRDBText12: TQRDBText;
    QRLabel11: TQRLabel;
    QRExpr16: TQRExpr;
    QRExpr17: TQRExpr;
    QRExpr18: TQRExpr;
    QRDBText15: TQRDBText;
    QRDBText16: TQRDBText;
    QRDBText3: TQRDBText;
    QRLabel2: TQRLabel;
    QRDBText7: TQRDBText;
    QRBand1: TQRBand;
    QRDBText8: TQRDBText;
    QRExpr2: TQRExpr;
    QRExpr4: TQRExpr;
    QRExpr5: TQRExpr;
    QRDBText13: TQRDBText;
    QRDBText14: TQRDBText;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRExpr7: TQRExpr;
    QRExpr8: TQRExpr;
    QRExpr9: TQRExpr;
    QRExpr19: TQRExpr;
    QRExpr20: TQRExpr;
    QRExpr21: TQRExpr;
    QRExpr22: TQRExpr;
    QRExpr23: TQRExpr;
    QRExpr24: TQRExpr;
    QRExpr25: TQRExpr;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    procedure Naziv_obratePrint(sender: TObject; var Value: string);
    procedure DatumOdPrint(sender: TObject; var Value: string);
    procedure DatumDoPrint(sender: TObject; var Value: string);
    procedure QuickReportBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure QRDBText7Print(sender: TObject; var Value: String);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure TiskajDelovniNalog;
  end;

var
  frmQR_DerlovniNalog: TfrmQR_DerlovniNalog;



implementation

uses DataObracun, Global_params, UnitPrevod, FormDelovniNalogi;

{$R *.DFM}

procedure TfrmQR_DerlovniNalog.TiskajDelovniNalog;
begin
  with frmQR_DerlovniNalog do begin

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

procedure TfrmQR_DerlovniNalog.Naziv_obratePrint(sender: TObject;
  var Value: string);
begin
  with dmObracun do
    Value := NazivObrata(TekociObrat);
end;

procedure TfrmQR_DerlovniNalog.DatumOdPrint(sender: TObject;
  var Value: string);
begin
  with dmObracun do
    Value := DateToStr(DatumOd);
end;

procedure TfrmQR_DerlovniNalog.DatumDoPrint(sender: TObject;
  var Value: string);
begin
  with dmObracun do
    Value := DateToStr(DatumDo);
end;

procedure TfrmQR_DerlovniNalog.QuickReportBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  QRGroup1.Enabled := frmDelovniNalogi.cb_R_D.Checked;
  QRBand1.Enabled := frmDelovniNalogi.cb_R_D.Checked;

  QRGroup3.Enabled := frmDelovniNalogi.cb_L.Checked;
  QRBand4.Enabled := frmDelovniNalogi.cb_L.Checked;

  QRGroup4.Enabled := frmDelovniNalogi.cb_SN.Checked;
  QRBand5.Enabled := frmDelovniNalogi.cb_SN.Checked;

  QRGroup5.Enabled := frmDelovniNalogi.cb_R.Checked;
  QRBand6.Enabled := frmDelovniNalogi.cb_R.Checked;

end;

procedure TfrmQR_DerlovniNalog.QRDBText7Print(sender: TObject;
  var Value: String);
begin
  if frmDelovniNalogi.sqlIntRTIP_PLACILO_ID.AsInteger = 0 then
    Value := PrevedenTekst('***  RAÈUNI')
  else
    Value := PrevedenTekst('***  DOBAVNICE');
end;

end.
