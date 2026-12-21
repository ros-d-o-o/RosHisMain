unit FormQR_Kuhinja_Napoved;

// QuickReport simple list
// - Connect a datasource to the QuickReport component
// - Put QRDBText components on the Detail band

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, quickrpt, Qrctrls, QRExport, QRPDFFilt;

type
  TQRKuhinja_Napoved = class(TForm)
    PageHeader: TQRBand;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
    QRShape1: TQRShape;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel9: TQRLabel;
    Naziv_obrate: TQRLabel;
    Detail: TQRBand;
    ImeGosta: TQRDBText;
    Drzava: TQRDBText;
    PageFooter: TQRBand;
    QRDateTime: TQRSysData;
    QuickReport: TQuickRep;
    QRGroup1: TQRGroup;
    QRBand1: TQRBand;
    QRLabel14: TQRLabel;
    Od_datuma: TQRLabel;
    QRLabel15: TQRLabel;
    Do_datuma: TQRLabel;
    QRLabel3: TQRLabel;
    QRDBText5: TQRDBText;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRExpr3: TQRExpr;
    QRExpr4: TQRExpr;
    QRExpr5: TQRExpr;
    QRShape2: TQRShape;
    QRShape3: TQRShape;
    QRLabel12: TQRLabel;
    QRDBText4: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    Opis: TQRLabel;
    QRGroup2: TQRGroup;
    QRDBText11: TQRDBText;
    QRBand3: TQRBand;
    QRLabel19: TQRLabel;
    QRExpr22: TQRExpr;
    QRExpr23: TQRExpr;
    QRExpr24: TQRExpr;
    QRBand2: TQRBand;
    QRExpr6: TQRExpr;
    QRExpr7: TQRExpr;
    QRExpr8: TQRExpr;
    QRShape5: TQRShape;
    QRDBText12: TQRDBText;
    QRDBText13: TQRDBText;
    QRDBText14: TQRDBText;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    QRDBText15: TQRDBText;
    QRDBText16: TQRDBText;
    QRDBText17: TQRDBText;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel8: TQRLabel;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRExpr21: TQRExpr;
    QRExpr31: TQRExpr;
    QRExpr32: TQRExpr;
    QRExpr33: TQRExpr;
    QRExpr34: TQRExpr;
    QRExpr35: TQRExpr;
    QRExpr36: TQRExpr;
    QRLabel6: TQRLabel;
    procedure Naziv_obratePrint(sender: TObject; var Value: string);
    procedure Od_datumaPrint(sender: TObject; var Value: String);
    procedure Do_datumaPrint(sender: TObject; var Value: String);
    procedure QuickReportBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure OpisPrint(sender: TObject; var Value: String);
    procedure QRDBText14Print(sender: TObject; var Value: string);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  QRKuhinja_Napoved: TQRKuhinja_Napoved;

  procedure TiskajNapovedKuhinji(ID : byte);

implementation

uses DataListe, Global_params, FormKuhinja_Napoved;

{$R *.DFM}

procedure TiskajNapovedKuhinji(ID : byte);
begin
  with QRKuhinja_Napoved do begin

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

procedure TQRKuhinja_Napoved.Naziv_obratePrint(sender: TObject;
  var Value: string);
begin
  with dmListe do
    if frmKuhinja_Napoved.IzbranaRest <> 0 then
      Value := NazivObrata(frmKuhinja_Napoved.IzbranaRest)
    else
      Value := NazivObrata(frmKuhinja_Napoved.OdObrata);
end;

procedure TQRKuhinja_Napoved.Od_datumaPrint(sender: TObject;
  var Value: String);
begin
  with dmListe do
    Value := DateToStr(DatumOd);
end;

procedure TQRKuhinja_Napoved.Do_datumaPrint(sender: TObject;
  var Value: String);
begin
  with dmListe do
    Value := DateToStr(DatumDo);
end;

procedure TQRKuhinja_Napoved.QRDBText14Print(sender: TObject; var Value: string);
begin
  if Value<>'' then
    Value := '- '+Value;
end;

procedure TQRKuhinja_Napoved.QuickReportBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
//  if (Recepcija_prm='BLED_GHT') then begin
//    QRLabel17.Enabled := false;
//    QRLabel18.Left := QRLabel17.Left;
//    QRLabel18.Caption := 'Bistro';
//
//    QRLabel6.Enabled := false;
//    QRLabel8.Enabled := false;
//    QRLabel11.Enabled := false;
//
//    QRDBText4.Enabled := false;
//    QRDBText6.Enabled := false;
//    QRDBText7.Enabled := false;
//    QRDBText8.Left := QRDBText4.Left;
//    QRDBText9.Left := QRDBText6.Left;
//    QRDBText10.Left := QRDBText7.Left;
//
//    QRExpr9.Enabled := false;
//    QRExpr10.Enabled := false;
//    QRExpr11.Enabled := false;
//    QRExpr12.Left := QRExpr9.Left;
//    QRExpr13.Left := QRExpr10.Left;
//    QRExpr14.Left := QRExpr11.Left;
//
//    QRExpr15.Enabled := false;
//    QRExpr16.Enabled := false;
//    QRExpr17.Enabled := false;
//    QRExpr18.Left := QRExpr15.Left;
//    QRExpr19.Left := QRExpr16.Left;
//    QRExpr20.Left := QRExpr17.Left;
//
//    QRExpr25.Enabled := false;
//    QRExpr26.Enabled := false;
//    QRExpr27.Enabled := false;
//    QRExpr28.Left := QRExpr25.Left;
//    QRExpr29.Left := QRExpr26.Left;
//    QRExpr30.Left := QRExpr27.Left;
//  end
//  else if (Recepcija_prm='UNIOR') then begin
//    QRLabel17.Enabled := true;
//    QRLabel17.Caption := 'Otrok';
//
//    QRDBText4.DataField := 'KOLICINA_Z_O';
//    QRDBText6.DataField := 'KOLICINA_K_O';
//    QRDBText7.DataField := 'KOLICINA_V_O';
//
//
//    QRExpr15.Expression := 'SUM(sqlNapovedKuh.KOLICINA_Z_O)';
//    QRExpr16.Expression := 'SUM(sqlNapovedKuh.KOLICINA_K_O)';
//    QRExpr17.Expression := 'SUM(sqlNapovedKuh.KOLICINA_V_O)';
//
//    QRExpr9.Expression := 'SUM(sqlNapovedKuh.KOLICINA_Z_O)';
//    QRExpr10.Expression := 'SUM(sqlNapovedKuh.KOLICINA_K_O)';
//    QRExpr11.Expression := 'SUM(sqlNapovedKuh.KOLICINA_V_O)';
//
//    QRExpr25.Expression := 'SUM(sqlNapovedKuh.KOLICINA_Z_O)';
//    QRExpr26.Expression := 'SUM(sqlNapovedKuh.KOLICINA_K_O)';
//    QRExpr27.Expression := 'SUM(sqlNapovedKuh.KOLICINA_V_O)';
//
//    QRLabel18.Enabled := false;
//    QRLabel6.Enabled := false;
//    QRLabel8.Enabled := false;
//    QRLabel11.Enabled := false;
//
//    QRDBText8.Enabled := false;
//    QRDBText9.Enabled := false;
//    QRDBText10.Enabled := false;
//
//
//    QRExpr12.Enabled := false;
//    QRExpr13.Enabled := false;
//    QRExpr14.Enabled := false;
//
//    QRExpr18.Enabled := false;
//    QRExpr19.Enabled := false;
//    QRExpr20.Enabled := false;
//
//    QRExpr28.Enabled := false;
//    QRExpr29.Enabled := false;
//    QRExpr30.Enabled := false;
//  end
//  else if (Recepcija_prm<>'PALACE') {OR (Recepcija_prm='KRKA_ZDR') OR (Recepcija_prm='DOBRNA')} then begin
//    QRLabel17.Enabled := false;
//    QRLabel18.Enabled := false;
//
//    QRLabel12.Enabled := false;
//    QRLabel13.Enabled := false;
//    QRLabel16.Enabled := false;
//    QRLabel6.Enabled := false;
//    QRLabel8.Enabled := false;
//    QRLabel11.Enabled := false;
//
//    QRDBText4.Enabled := false;
//    QRDBText6.Enabled := false;
//    QRDBText7.Enabled := false;
//    QRDBText8.Enabled := false;
//    QRDBText9.Enabled := false;
//    QRDBText10.Enabled := false;
//
//    QRExpr9.Enabled := false;
//    QRExpr10.Enabled := false;
//    QRExpr11.Enabled := false;
//    QRExpr12.Enabled := false;
//    QRExpr13.Enabled := false;
//    QRExpr14.Enabled := false;
//
//    QRExpr15.Enabled := false;
//    QRExpr16.Enabled := false;
//    QRExpr17.Enabled := false;
//    QRExpr18.Enabled := false;
//    QRExpr19.Enabled := false;
//    QRExpr20.Enabled := false;
//
//    QRExpr25.Enabled := false;
//    QRExpr26.Enabled := false;
//    QRExpr27.Enabled := false;
//    QRExpr28.Enabled := false;
//    QRExpr29.Enabled := false;
//    QRExpr30.Enabled := false;
//  end
//  else
//    QRLabel18.Caption := NazivFlambe_prm;


  QRLabel6.Enabled := frmKuhinja_Napoved.IzbranaRest = 0;

  QRGroup2.Enabled := frmKuhinja_Napoved.cbSkupine.Checked;
  QRBand2.Enabled := frmKuhinja_Napoved.cbSkupine.Checked;
  QRDBText12.Enabled := frmKuhinja_Napoved.cbSkupine.Checked;
end;

procedure TQRKuhinja_Napoved.OpisPrint(sender: TObject; var Value: String);
begin
  Value := '';
  if frmKuhinja_Napoved.rgTip_Gost.ItemIndex=1 then
    Value := 'Tip gosta: ' + frmKuhinja_Napoved.cmbTip_gost.DisplayValue;

  if frmKuhinja_Napoved.rgTip_Prog.ItemIndex=1 then begin
    if Value<>'' then
      Value := Value + ';   ';

    Value := Value + 'Program: ' + frmKuhinja_Napoved.cmbTip_Prog.DisplayValue;
  end;

  if frmKuhinja_Napoved.edOdKred.Text<>'' then begin
    if Value<>'' then
      Value := Value + ';   ';

    Value := Value + 'Skupina: ' + frmKuhinja_Napoved.NazivOdKred.Text;
  end;

end;

end.
