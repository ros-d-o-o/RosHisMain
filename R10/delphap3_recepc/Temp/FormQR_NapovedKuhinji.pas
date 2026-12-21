unit FormQR_NapovedKuhinji;

// QuickReport simple list
// - Connect a datasource to the QuickReport component
// - Put QRDBText components on the Detail band

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, quickrpt, Qrctrls;

type
  TQRNapovedKuh = class(TForm)
    PageHeader: TQRBand;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
    QRShape1: TQRShape;
    QRLabel1: TQRLabel;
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
    QRBand2: TQRBand;
    QRLabel10: TQRLabel;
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
    QRExpr6: TQRExpr;
    QRExpr7: TQRExpr;
    QRExpr8: TQRExpr;
    QRShape2: TQRShape;
    QRShape3: TQRShape;
    QRLabel6: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel16: TQRLabel;
    QRDBText4: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    QRExpr9: TQRExpr;
    QRExpr10: TQRExpr;
    QRExpr11: TQRExpr;
    QRExpr12: TQRExpr;
    QRExpr13: TQRExpr;
    QRExpr14: TQRExpr;
    QRExpr15: TQRExpr;
    QRExpr16: TQRExpr;
    QRExpr17: TQRExpr;
    QRExpr18: TQRExpr;
    QRExpr19: TQRExpr;
    QRExpr20: TQRExpr;
    QRLabel17: TQRLabel;
    QRLabel18: TQRLabel;
    Opis: TQRLabel;
    QRDBText11: TQRDBText;
    procedure Naziv_obratePrint(sender: TObject; var Value: string);
    procedure Od_datumaPrint(sender: TObject; var Value: String);
    procedure Do_datumaPrint(sender: TObject; var Value: String);
    procedure QuickReportBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure OpisPrint(sender: TObject; var Value: String);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  QRNapovedKuh: TQRNapovedKuh;

  procedure TiskajNapovedKuhinji(ID : byte);

implementation

uses DataListe, Global_params, FormNapovedKuhinji;

{$R *.DFM}

procedure TiskajNapovedKuhinji(ID : byte);
begin
  with QRNapovedKuh do begin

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

procedure TQRNapovedKuh.Naziv_obratePrint(sender: TObject;
  var Value: string);
begin
  with dmListe do
    Value := NazivObrata(frmNapovedKuhinji.OdObrata);
end;

procedure TQRNapovedKuh.Od_datumaPrint(sender: TObject;
  var Value: String);
begin
  with dmListe do
    Value := DateToStr(DatumOd);
end;

procedure TQRNapovedKuh.Do_datumaPrint(sender: TObject;
  var Value: String);
begin
  with dmListe do
    Value := DateToStr(DatumDo);
end;

procedure TQRNapovedKuh.QuickReportBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  if (Recepcija_prm='BLED_GHT') then begin
    QRLabel17.Enabled := false;
    QRLabel18.Left := QRLabel17.Left;
    QRLabel18.Caption := 'Bistro';

    QRLabel6.Enabled := false;
    QRLabel8.Enabled := false;
    QRLabel11.Enabled := false;

    QRDBText4.Enabled := false;
    QRDBText6.Enabled := false;
    QRDBText7.Enabled := false;
    QRDBText8.Left := QRDBText4.Left;
    QRDBText9.Left := QRDBText6.Left;
    QRDBText10.Left := QRDBText7.Left;

    QRExpr9.Enabled := false;
    QRExpr10.Enabled := false;
    QRExpr11.Enabled := false;
    QRExpr12.Left := QRExpr9.Left;
    QRExpr13.Left := QRExpr10.Left;
    QRExpr14.Left := QRExpr11.Left;

    QRExpr15.Enabled := false;
    QRExpr16.Enabled := false;
    QRExpr17.Enabled := false;
    QRExpr18.Left := QRExpr15.Left;
    QRExpr19.Left := QRExpr16.Left;
    QRExpr20.Left := QRExpr17.Left;
  end
  else if (Recepcija_prm<>'PALACE') {OR (Recepcija_prm='KRKA_ZDR') OR (Recepcija_prm='DOBRNA')} then begin
    QRLabel17.Enabled := false;
    QRLabel18.Enabled := false;

    QRLabel12.Enabled := false;
    QRLabel13.Enabled := false;
    QRLabel16.Enabled := false;
    QRLabel6.Enabled := false;
    QRLabel8.Enabled := false;
    QRLabel11.Enabled := false;

    QRDBText4.Enabled := false;
    QRDBText6.Enabled := false;
    QRDBText7.Enabled := false;
    QRDBText8.Enabled := false;
    QRDBText9.Enabled := false;
    QRDBText10.Enabled := false;

    QRExpr9.Enabled := false;
    QRExpr10.Enabled := false;
    QRExpr11.Enabled := false;
    QRExpr12.Enabled := false;
    QRExpr13.Enabled := false;
    QRExpr14.Enabled := false;

    QRExpr15.Enabled := false;
    QRExpr16.Enabled := false;
    QRExpr17.Enabled := false;
    QRExpr18.Enabled := false;
    QRExpr19.Enabled := false;
    QRExpr20.Enabled := false;
  end
  else
    QRLabel18.Caption := NazivFlambe_prm;
end;

procedure TQRNapovedKuh.OpisPrint(sender: TObject; var Value: String);
begin
  Value := '';
  if frmNapovedKuhinji.rgTip_Gost.ItemIndex=1 then
    Value := 'Tip gosta: ' + frmNapovedKuhinji.cmbTip_gost.DisplayValue;

  if frmNapovedKuhinji.rgTip_Prog.ItemIndex=1 then begin
    if Value<>'' then
      Value := Value + ';   ';

    Value := Value + 'Program: ' + frmNapovedKuhinji.cmbTip_Prog.DisplayValue;
  end;

  if frmNapovedKuhinji.edOdKred.Text<>'' then begin
    if Value<>'' then
      Value := Value + ';   ';

    Value := Value + 'Skupina: ' + frmNapovedKuhinji.NazivOdKred.Text;
  end;

end;

end.
