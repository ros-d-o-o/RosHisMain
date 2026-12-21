unit FormQR_SaldoSobe;

// QuickReport simple list
// - Connect a datasource to the QuickReport component
// - Put QRDBText components on the Detail band

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Grids, MipsComp, StdCtrls, ExtCtrls, DB, Quickrpt, Qrctrls, QRExport,
  QRPDFFilt;

type
  TQRSaldoSobe = class(TForm)
    PageHeader: TQRBand;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
    QRLabel9: TQRLabel;
    Naziv_obrate: TQRLabel;
    PageFooter: TQRBand;
    QRDateTime: TQRSysData;
    QuickReport: TQuickRep;
    SkupajPlacila: TQRBand;
    GlavaRacun: TQRBand;
    QRLabel5: TQRLabel;
    QRLabel7: TQRLabel;
    QRShape3: TQRShape;
    QRLabel8: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    GlavaPlacila: TQRBand;
    QRShape1: TQRShape;
    QRLabel14: TQRLabel;
    SubDetail_Placila: TQRSubDetail;
    Naziv_placila: TQRDBText;
    SubDetail_Racuni: TQRSubDetail;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    Racun_plac: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRLabel1: TQRLabel;
    QRDBText10: TQRDBText;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRDBText11: TQRDBText;
    QRLabel15: TQRLabel;
    QRDBText12: TQRDBText;
    QRLabel16: TQRLabel;
    QRDBText13: TQRDBText;
    QRLabel17: TQRLabel;
    QRDBText14: TQRDBText;
    QRDBText15: TQRDBText;
    QRDBText16: TQRDBText;
    QRShape2: TQRShape;
    GroupFooterBand1: TQRBand;
    QRShape4: TQRShape;
    QRLabel18: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabel24: TQRLabel;
    QRLabel25: TQRLabel;
    QRLabel26: TQRLabel;
    QRLabel27: TQRLabel;
    QRLabel28: TQRLabel;
    QRDBText17: TQRDBText;
    ChildBand1: TQRChildBand;
    QRLabel29: TQRLabel;
    QRLabel30: TQRLabel;
    QRLabel31: TQRLabel;
    QRLabel32: TQRLabel;
    QRDBText18: TQRDBText;
    QRLabel33: TQRLabel;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    procedure Naziv_obratePrint(sender: TObject; var Value: string);
    procedure QuickReportBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure QuickReportNeedData(Sender: TObject; var MoreData: Boolean);
    procedure QRLabel18Print(sender: TObject; var Value: String);
    procedure QRLabel19Print(sender: TObject; var Value: String);
    procedure QRLabel20Print(sender: TObject; var Value: String);
    procedure QRLabel21Print(sender: TObject; var Value: String);
    procedure QRLabel22Print(sender: TObject; var Value: String);
    procedure QRLabel23Print(sender: TObject; var Value: String);
    procedure SubDetail_RacuniBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure SubDetail_PlacilaNeedData(Sender: TObject;
      var MoreData: Boolean);
  private
    { Private declarations }
    FPrvic,GPrvic : Boolean;
  public
    { Public declarations }
  end;

var
  QRSaldoSobe: TQRSaldoSobe;

  procedure TiskajSaldoSobe;


implementation

uses
  Globals, Global_params, FormSaldoSobe;

{$R *.DFM}

procedure TiskajSaldoSobe;
begin
  with QRSaldoSobe do begin
    if OutputBin_Izp_prm <> 0 then
      QuickReport.PrinterSettings.OutputBin :=  PodajOutputBin(OutputBin_Izp_prm);


    if not frmPodatkiSobe.cbVsiGosti.Checked then
      SubDetail_Placila.DataSet := nil;



    try
      QuickReport.Preview;
      {QuickReport.Print;}

    except
      QuickReport.QRPrinter.Free;
      QuickReport.QRPrinter := nil;
    end;
  end;
end;

procedure TQRSaldoSobe.Naziv_obratePrint(sender: TObject;
  var Value: string);
begin
  Value := TekociNazivObrata;
end;

procedure TQRSaldoSobe.QuickReportBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  FPrvic := true;
  GPrvic := true;
end;

procedure TQRSaldoSobe.QuickReportNeedData(Sender: TObject;
  var MoreData: Boolean);
begin
  MoreData := FPrvic;
  FPrvic := False;
end;

procedure TQRSaldoSobe.QRLabel18Print(sender: TObject; var Value: String);
begin
  Value := frmPodatkiSobe.edKoristi_H.Text;
end;

procedure TQRSaldoSobe.QRLabel19Print(sender: TObject; var Value: String);
begin
  Value := frmPodatkiSobe.edPlaca_H.Text;
end;

procedure TQRSaldoSobe.QRLabel20Print(sender: TObject; var Value: String);
begin
  Value := frmPodatkiSobe.edDolg_H.Text;
end;

procedure TQRSaldoSobe.QRLabel21Print(sender: TObject; var Value: String);
begin
  Value := frmPodatkiSobe.edKoristi_P.Text;
end;

procedure TQRSaldoSobe.QRLabel22Print(sender: TObject; var Value: String);
begin
  Value := frmPodatkiSobe.edPlaca_P.Text;
end;

procedure TQRSaldoSobe.QRLabel23Print(sender: TObject; var Value: String);
begin
  Value := frmPodatkiSobe.edDolg_P.Text;
end;

procedure TQRSaldoSobe.SubDetail_RacuniBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  ChildBand1.Enabled := false;

  if (frmPodatkiSobe.cdsStor_PrikazVRSTA_STORITVE.AsInteger in [7,8,12]) AND
     (frmPodatkiSobe.cdsStor_PrikazOBRAT.AsString <> '') then begin
    QRLabel29.Caption := frmPodatkiSobe.cdsStor_PrikazOBRAT.AsString;
    QRLabel32.Caption := frmPodatkiSobe.cdsStor_prikazGastRac.AsString;
    ChildBand1.Enabled := true;
  end;
end;

procedure TQRSaldoSobe.SubDetail_PlacilaNeedData(Sender: TObject;
  var MoreData: Boolean);
begin
  if not frmPodatkiSobe.cbVsiGosti.Checked then begin
    MoreData := GPrvic;
    GPrvic := false;
  end;
end;

end.
