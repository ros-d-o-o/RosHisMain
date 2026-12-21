unit FormQR_Kuhinja_obr;

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, StdCtrls, quickrpt, Qrctrls, QRExport, QRPDFFilt;

type
  TQRKuhinja_obr = class(TForm)
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    PageHeader: TQRBand;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
    QRShape1: TQRShape;
    QRLabel2: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel3: TQRLabel;
    Datum_odhoda: TQRLabel;
    QRLabel9: TQRLabel;
    Naziv_obrate: TQRLabel;
    QRLabel10: TQRLabel;
    PageFooter: TQRBand;
    QRDateTime: TQRSysData;
    NogaObroki_Z: TQRBand;
    QRShape2: TQRShape;
    QuickReport: TQuickRep;
    GlavaObroki_K: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel5: TQRLabel;
    GlavaObroki_Z: TQRBand;
    QRLabel6: TQRLabel;
    NogaObroki_K: TQRBand;
    QRShape3: TQRShape;
    QRLabel7: TQRLabel;
    GlavaObroki_V: TQRBand;
    QRLabel8: TQRLabel;
    NogaObroki_V: TQRBand;
    QRShape4: TQRShape;
    QRLabel11: TQRLabel;
    Sifra_Z: TQRDBText;
    Naziv_Z: TQRDBText;
    Kolicina_Z: TQRDBText;
    QRExpr1: TQRExpr;
    Sifra_K: TQRDBText;
    Naziv_K: TQRDBText;
    Kolicina_K: TQRDBText;
    QRExpr2: TQRExpr;
    SubDetail_Vecerje: TQRSubDetail;
    Sifra_V: TQRDBText;
    Naziv_V: TQRDBText;
    Kolicina_V: TQRDBText;
    QRExpr3: TQRExpr;
    QRBand5: TQRBand;
    QRLabel12: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel18: TQRLabel;
    QRLabel43: TQRLabel;
    QRSubDetail3: TQRSubDetail;
    QRDBText25: TQRDBText;
    QRDBText26: TQRDBText;
    QRDBText27: TQRDBText;
    QRDBText28: TQRDBText;
    QRBand6: TQRBand;
    QRShape8: TQRShape;
    QRLabel13: TQRLabel;
    QRExpr14: TQRExpr;
    QRExpr15: TQRExpr;
    QRExpr16: TQRExpr;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    procedure Naziv_obratePrint(sender: TObject; var Value: string);
    procedure Datum_odhodaPrint(sender: TObject; var Value: string);
    procedure QuickReportBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure QuickReportNeedData(Sender: TObject; var MoreData: Boolean);
  private
    { Private declarations }
    FPrvic : Boolean;
  public
    { Public declarations }
  end;

var
  QRKuhinja_obr: TQRKuhinja_obr;

  procedure TiskajPorociloKuhinji_Obroki;

implementation

uses DataListe, Global_params, FormKuhinja;

{$R *.DFM}

procedure TiskajPorociloKuhinji_Obroki;
begin
  with QRKuhinja_obr do begin
    with dmListe do begin

      if DieteSifrant_prm then begin
        sqlDiete.Close;
        sqlDiete.paramByName('OdObrat').AsInteger:=frmKuhinja.OdObrata;
        sqlDiete.paramByName('DoObrat').AsInteger:=frmKuhinja.DoObrata;
        sqlDiete.paramByName('Datum').AsDateTime:=DatumDo;
        sqlDiete.Open;

        QRBand5.Enabled := true;
        QRSubDetail3.Enabled := true;
        QRBand6.Enabled := true;

        if NazivDiete_prm <> 'Dieta' then
          QRLabel12.Caption := 'PREGLED ' + NazivDiete_prm;
        if Recepcija_prm='KRKA_ZDR' then begin
          QRLabel17.Enabled := false;
          QRLabel18.Enabled := false;
          QRLabel43.Enabled := false;
          QRDBText27.Enabled := false;
          QRDBText28.Enabled := false;
          QRExpr15.Enabled := false;
          QRExpr16.Enabled := false;
          QRBand5.Height := 40;
          QRDBText26.DataField := 'KOLICINA';
          QRExpr14.Expression := 'SUM(sqlDiete.KOLICINA)';
        end;

      end
      else begin
        QRBand5.Enabled := true;
        QRSubDetail3.Enabled := true;
        QRBand6.Enabled := true;
      end;

      QRDBText1.Enabled := KuhinjaDodatniObr_prm;
      QRDBText2.Enabled := KuhinjaDodatniObr_prm;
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

procedure TQRKuhinja_obr.Naziv_obratePrint(sender: TObject;
  var Value: string);
begin
  with dmListe do
    if VecKategorij_prm AND (frmKuhinja.IzbranaKat<>0) then
      Value := NazivKategorije(frmKuhinja.IzbranaKat)
    else
      Value := NazivObrata(frmKuhinja.OdObrata);
end;

procedure TQRKuhinja_obr.Datum_odhodaPrint(sender: TObject;
  var Value: string);
begin
  with dmListe do
    Value := DateToStr(DatumDo);
end;

procedure TQRKuhinja_obr.QuickReportBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  FPrvic := true;
end;

procedure TQRKuhinja_obr.QuickReportNeedData(Sender: TObject;
  var MoreData: Boolean);
begin
  MoreData := FPrvic;
  FPrvic := False;
end;

end.
