unit FormQR_Odhodi;

// QuickReport simple list 
// - Connect a datasource to the QuickReport component
// - Put QRDBText components on the Detail band

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, quickrpt, Qrctrls, QRExport, QRPDFFilt;

type
  TQROdhodi = class(TForm)
    QuickReport: TQuickRep;
    PageHeader: TQRBand;
    Detail: TQRBand;
    PageNumber: TQRSysData;
    PageFooter: TQRBand;
    QRDateTime: TQRSysData;
    ImeGosta: TQRDBText;
    SobaGosta: TQRDBText;
    ImeSkupine: TQRDBText;
    Datum_prih: TQRDBText;
    Datum_odh: TQRDBText;
    Konc_obrok: TQRDBText;
    Prijavljen: TQRDBText;
    Naslov: TQRLabel;
    QRShape1: TQRShape;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel3: TQRLabel;
    Datum_odhoda: TQRLabel;
    QRLabel9: TQRLabel;
    Naziv_obrate: TQRLabel;
    VmesPlav: TQRDBText;
    QRLabel10: TQRLabel;
    ZnPosamic: TQRDBText;
    QRLabel11: TQRLabel;
    QRBand1: TQRBand;
    QRShape2: TQRShape;
    SkupPosam: TQRLabel;
    QRLabel13: TQRLabel;
    SkupGosti: TQRLabel;
    QRLabel14: TQRLabel;
    SkupSobe: TQRLabel;
    QRMemo2: TQRMemo;
    QRGroup1: TQRGroup;
    QRShape4: TQRShape;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRLabel12: TQRLabel;
    QRDBText3: TQRDBText;
    QRLabel15: TQRLabel;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    procedure Naziv_obratePrint(sender: TObject; var Value: string);
    procedure Datum_odhodaPrint(sender: TObject; var Value: string);
    procedure SkupGostiPrint(sender: TObject; var Value: String);
    procedure SkupSobePrint(sender: TObject; var Value: String);
    procedure SkupPosamPrint(sender: TObject; var Value: String);
    procedure QRBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QuickReportBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  QROdhodi: TQROdhodi;

  procedure TiskajListoOdhodov;

implementation

uses DataListe, FormOdhodi, Global_params, StrFunc, UnitListeREC;

{$R *.DFM}

procedure TiskajListoOdhodov;
begin
  with QROdhodi do begin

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

procedure TQROdhodi.Naziv_obratePrint(sender: TObject; var Value: string);
begin
  with dmListe do
    Value := NazivObrata(TekociObrat);
end;

procedure TQROdhodi.Datum_odhodaPrint(sender: TObject; var Value: string);
begin
  with dmListe do
    Value := DateToStr(DatumDo);
end;

procedure TQROdhodi.SkupGostiPrint(sender: TObject; var Value: String);
begin
  Value := frmOdhodi.SkupajGostov.Text;
end;

procedure TQROdhodi.SkupSobePrint(sender: TObject; var Value: String);
begin
  Value := frmOdhodi.SkupajSob.Text;
end;

procedure TQROdhodi.SkupPosamPrint(sender: TObject; var Value: String);
begin
  Value := frmOdhodi.SkupajPosam.Text;
end;

procedure TQROdhodi.QRBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
var
  I : integer;
begin
  QRMemo2.Lines.Text := '';
  for I:=0 to dmListe.SeznamPoTipih.Count-1 do
    QRMemo2.Lines.Text := QRMemo2.Lines.Text +
          RPad(NazivTipaSobe(StrToInt(dmListe.SeznamPoTipih.strings[I])),22) +
          RPad(IntToStr(Integer(dmListe.SeznamPoTipih.Objects[I]) mod 1000),10)+
          RPad(IntToStr(Integer(dmListe.SeznamPoTipih.Objects[I]) div 1000),6)+#13;
end;

procedure TQROdhodi.QuickReportBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  QRDBText1.Enabled := Recepcija_prm = 'DELFIN';

  if {(Recepcija_prm='KRKA_ZDR') OR} (Recepcija_prm = 'DELFIN') then begin
//    Detail.Font.Size := 10;
//    SobaGosta.Font.Size := 10;
    SobaGosta.Font.Style :=[fsBold];
    QRGroup1.Enabled := true;
    QRShape4.Enabled := true;
  end;
end;

end.
