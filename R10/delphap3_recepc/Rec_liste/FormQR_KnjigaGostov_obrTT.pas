unit FormQR_KnjigaGostov_obrTT;

// QuickReport simple list 
// - Connect a datasource to the QuickReport component
// - Put QRDBText components on the Detail band

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, quickrpt, Qrctrls, QRExport, QRPDFFilt;

type
  TQRKnjigaGostov_obrTT = class(TForm)
    PageHeader: TQRBand;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
    QRShape1: TQRShape;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel9: TQRLabel;
    Naziv_obrate: TQRLabel;
    PageFooter: TQRBand;
    QRDateTime: TQRSysData;
    QuickReport: TQuickRep;
    QRLabel3: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel15: TQRLabel;
    Od_datuma: TQRLabel;
    QRLabel16: TQRLabel;
    Do_datuma: TQRLabel;
    QRLabel24: TQRLabel;
    QRLabel25: TQRLabel;
    QRLabel26: TQRLabel;
    QRLabel27: TQRLabel;
    QRLabel28: TQRLabel;
    QRSubDetail1: TQRSubDetail;
    QRDBText1: TQRDBText;
    ImeGosta: TQRDBText;
    SobaGosta: TQRDBText;
    Skupina: TQRDBText;
    Storitev: TQRDBText;
    Drzava: TQRDBText;
    Datum_prih: TQRDBText;
    Datum_odh: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText10: TQRDBText;
    QRDBText11: TQRDBText;
    QRDBText12: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRSubDetail2: TQRSubDetail;
    GroupFooterBand1: TQRBand;
    GroupHeaderBand1: TQRBand;
    QRLabel29: TQRLabel;
    QRLabel30: TQRLabel;
    QRLabel31: TQRLabel;
    QRLabel32: TQRLabel;
    QRLabel33: TQRLabel;
    QRLabel34: TQRLabel;
    QRShape3: TQRShape;
    QRDBText13: TQRDBText;
    QRDBText14: TQRDBText;
    QRDBText15: TQRDBText;
    QRDBText16: TQRDBText;
    QRDBText17: TQRDBText;
    QRLabel35: TQRLabel;
    QRExpr3: TQRExpr;
    QRExpr4: TQRExpr;
    QRGroup1: TQRGroup;
    QRDBText18: TQRDBText;
    QRBand1: TQRBand;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    GroupFooterBand2: TQRBand;
    QRShape2: TQRShape;
    QRLabel18: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabel36: TQRLabel;
    QRDBText19: TQRDBText;
    QRExpr5: TQRExpr;
    QRExpr6: TQRExpr;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    procedure Naziv_obratePrint(sender: TObject; var Value: string);
    procedure Od_datumaPrint(sender: TObject; var Value: String);
    procedure Do_datumaPrint(sender: TObject; var Value: String);
    procedure QuickReportBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure QuickReportNeedData(Sender: TObject; var MoreData: Boolean);
    procedure GroupFooterBand2BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    { Private declarations }
    FPrvic : Boolean;
  public
    { Public declarations }
  end;

var
  QRKnjigaGostov_obrTT: TQRKnjigaGostov_obrTT;

  procedure TiskajKnjigoGostov_obrTT;

implementation

uses DataListe, FormKnjigaGostov, Global_params, UnitPrevod;

{$R *.DFM}

procedure TiskajKnjigoGostov_obrTT;
begin
  with QRKnjigaGostov_obrTT do begin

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

procedure TQRKnjigaGostov_obrTT.Naziv_obratePrint(sender: TObject;
  var Value: string);
begin
  with dmListe do
    Value := NazivObrata(TekociObrat);
end;

procedure TQRKnjigaGostov_obrTT.Od_datumaPrint(sender: TObject;
  var Value: String);
begin
  with dmListe do
    Value := DateToStr(DatumOd);
end;

procedure TQRKnjigaGostov_obrTT.Do_datumaPrint(sender: TObject;
  var Value: String);
begin
  with dmListe do
    Value := DateToStr(DatumDo);
end;

procedure TQRKnjigaGostov_obrTT.QuickReportBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  FPrvic := true;

  if frmKnjigaGostov.rgTip_gostov.ItemIndex = 1 then begin
    if Prevedi_prm then
      Naslov.Caption := PrevedenTekst('KNJIGA DOMAÆIH GOSTIJU')
    else
      Naslov.Caption := PrevedenTekst('KNJIGA DOMAÈIH GOSTOV');
  end
  else if frmKnjigaGostov.rgTip_gostov.ItemIndex = 2 then begin
    if Prevedi_prm then
      Naslov.Caption := PrevedenTekst('KNJIGA STRANIH GOSTIJU')
    else
      Naslov.Caption := PrevedenTekst('KNJIGA TUJIH GOSTOV');
  end;

  QRDBText10.Enabled := Racun_IT_prm;
  QRDBText11.Enabled := Racun_IT_prm;
  QRLabel26.Enabled := Racun_IT_prm;
  QRLabel27.Enabled := Racun_IT_prm;

  QRDBText8.Enabled := not Racun_IT_prm;
  QRDBText9.Enabled := not Racun_IT_prm;
  QRDBText4.Enabled := not Racun_IT_prm;
  QRDBText5.Enabled := not Racun_IT_prm;
  QRLabel24.Enabled := not Racun_IT_prm;
  QRLabel25.Enabled := not Racun_IT_prm;
  QRLabel17.Enabled := not Racun_IT_prm;
  QRLabel13.Enabled := not Racun_IT_prm;
end;

procedure TQRKnjigaGostov_obrTT.QuickReportNeedData(Sender: TObject;
  var MoreData: Boolean);
begin
  MoreData := FPrvic;
  FPrvic := False;
end;

procedure TQRKnjigaGostov_obrTT.GroupFooterBand2BeforePrint(
  Sender: TQRCustomBand; var PrintBand: Boolean);
begin
  QRLabel18.Caption := frmKnjigaGostov.Label5.Caption;
  QRLabel19.Caption := frmKnjigaGostov.SkupGostov.Text;
  QRLabel20.Caption := frmKnjigaGostov.Label8.Caption;
  QRLabel21.Caption := frmKnjigaGostov.SkupOtrok_0.Text;
  QRLabel22.Caption := frmKnjigaGostov.Label9.Caption;
  QRLabel23.Caption := frmKnjigaGostov.SkupOtrok_2.Text;
end;

end.

