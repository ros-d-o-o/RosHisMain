unit FormQR_KnjigaGostov;

// QuickReport simple list 
// - Connect a datasource to the QuickReport component
// - Put QRDBText components on the Detail band

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, quickrpt, Qrctrls, QRExport, QRPDFFilt;

type
  TQRKnjigaGostov = class(TForm)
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
    Detail: TQRBand;
    ImeGosta: TQRDBText;
    SobaGosta: TQRDBText;
    Storitev: TQRDBText;
    Drzava: TQRDBText;
    PageFooter: TQRBand;
    QRDateTime: TQRSysData;
    QuickReport: TQuickRep;
    Skupina: TQRDBText;
    QRLabel3: TQRLabel;
    QRDBText1: TQRDBText;
    QRLabel8: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel17: TQRLabel;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRLabel10: TQRLabel;
    QRDBText7: TQRDBText;
    QRLabel15: TQRLabel;
    Od_datuma: TQRLabel;
    QRLabel16: TQRLabel;
    Do_datuma: TQRLabel;
    QRBand2: TQRBand;
    QRLabel18: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel23: TQRLabel;
    QRShape2: TQRShape;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRLabel24: TQRLabel;
    QRLabel25: TQRLabel;
    QRDBText10: TQRDBText;
    QRDBText11: TQRDBText;
    QRLabel26: TQRLabel;
    QRLabel27: TQRLabel;
    QRLabel28: TQRLabel;
    QRDBText12: TQRDBText;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    Datum_prih: TQRDBText;
    Datum_odh: TQRDBText;
    procedure Naziv_obratePrint(sender: TObject; var Value: string);
    procedure Od_datumaPrint(sender: TObject; var Value: String);
    procedure Do_datumaPrint(sender: TObject; var Value: String);
    procedure QuickReportBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure QRBand2BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  QRKnjigaGostov: TQRKnjigaGostov;

  procedure TiskajKnjigoGostov;

implementation

uses DataListe, FormKnjigaGostov, Global_params, UnitPrevod;

{$R *.DFM}

procedure TiskajKnjigoGostov;
begin
  with QRKnjigaGostov do begin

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

procedure TQRKnjigaGostov.Naziv_obratePrint(sender: TObject;
  var Value: string);
begin
  with dmListe do
    Value := NazivObrata(TekociObrat);
end;

procedure TQRKnjigaGostov.Od_datumaPrint(sender: TObject;
  var Value: String);
begin
  with dmListe do
    Value := DateToStr(DatumOd);
end;

procedure TQRKnjigaGostov.Do_datumaPrint(sender: TObject;
  var Value: String);
begin
  with dmListe do
    Value := DateToStr(DatumDo);
end;

procedure TQRKnjigaGostov.QuickReportBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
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

procedure TQRKnjigaGostov.QRBand2BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  QRLabel18.Caption := frmKnjigaGostov.Label5.Caption;
  QRLabel19.Caption := frmKnjigaGostov.SkupGostov.Text;
  QRLabel20.Caption := frmKnjigaGostov.Label8.Caption;
  QRLabel21.Caption := frmKnjigaGostov.SkupOtrok_0.Text;
  QRLabel22.Caption := frmKnjigaGostov.Label9.Caption;
  QRLabel23.Caption := frmKnjigaGostov.SkupOtrok_2.Text;
end;

end.

