unit FormQR_OdhodiRezervacije;

// QuickReport simple list 
// - Connect a datasource to the QuickReport component
// - Put QRDBText components on the Detail band

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, quickrpt, Qrctrls, QRExport, QRPDFFilt;

type
  TQROdhodiRezervacije = class(TForm)
    QuickReport: TQuickRep;
    PageHeader: TQRBand;
    Detail: TQRBand;
    PageNumber: TQRSysData;
    PageFooter: TQRBand;
    QRDateTime: TQRSysData;
    Datum_prih: TQRDBText;
    Datum_odh: TQRDBText;
    Konc_obrok: TQRDBText;
    Naslov: TQRLabel;
    QRShape1: TQRShape;
    QRLabel2: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel3: TQRLabel;
    Datum_od: TQRLabel;
    QRLabel9: TQRLabel;
    Naziv_obrate: TQRLabel;
    Datum_do: TQRLabel;
    QRLabel12: TQRLabel;
    Group_datum: TQRGroup;
    ImeGosta: TQRDBText;
    SkupDatum: TQRBand;
    Group_tip: TQRGroup;
    SobaGosta: TQRDBText;
    ImeSkupine: TQRDBText;
    Skup_tip: TQRBand;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRExpr3: TQRExpr;
    QRExpr4: TQRExpr;
    QRShape2: TQRShape;
    QRShape3: TQRShape;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    procedure Naziv_obratePrint(sender: TObject; var Value: string);
    procedure Datum_odPrint(sender: TObject; var Value: string);
    procedure Datum_doPrint(sender: TObject; var Value: String);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  QROdhodiRezervacije: TQROdhodiRezervacije;

  procedure TiskajListoOdhodovRezervacij;

implementation

uses DataListe, Global_params, FormOdhodiRezervacije;

{$R *.DFM}

procedure TiskajListoOdhodovRezervacij;
begin
  with QROdhodiRezervacije do begin

    Group_tip.Enabled := frmOdhodiRezervacije.cbPoTipih.Checked;
    Skup_tip.Enabled := frmOdhodiRezervacije.cbPoTipih.Checked;

    if Group_tip.Enabled then begin
      if frmOdhodiRezervacije.rgOblika.ItemIndex = 0 then begin
        Group_tip.Expression := 'sqlOdhodi_rez.TIP';
        ImeSkupine.DataField := 'NAZIV';
        SobaGosta.Enabled := true;
        Datum_prih.DataField := 'OPIS';
      end
      else begin
        Group_tip.Expression := 'sqlOdhodi_rez.OZNAKA';
        ImeSkupine.DataField := 'OPIS';
        SobaGosta.Enabled := false;
        Datum_prih.DataField := 'NAZIV';
      end;
    end;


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

procedure TQROdhodiRezervacije.Naziv_obratePrint(sender: TObject; var Value: string);
begin
  with dmListe do
    Value := NazivObrata(TekociObrat);
end;

procedure TQROdhodiRezervacije.Datum_odPrint(sender: TObject; var Value: string);
begin
  with dmListe do
    Value := DateToStr(DatumOd);
end;

procedure TQROdhodiRezervacije.Datum_doPrint(sender: TObject;
  var Value: String);
begin

  with dmListe do
    Value := DateToStr(DatumDo);
end;

end.
