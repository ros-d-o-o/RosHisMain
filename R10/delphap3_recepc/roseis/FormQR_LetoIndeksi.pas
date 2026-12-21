unit FormQR_LetoIndeksi;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, quickrpt, Qrctrls;

type
  TfrmQR_LetoIndeksi = class(TForm)
    PageHeader: TQRBand;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
    QRShape1: TQRShape;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel9: TQRLabel;
    Naziv_obrate: TQRLabel;
    QRLabel3: TQRLabel;
    Detail: TQRBand;
    Dan: TQRDBText;
    N_letos: TQRDBText;
    Obrat: TQRDBText;
    Indeks: TQRDBText;
    N_lani: TQRDBText;
    PageFooter: TQRBand;
    QRDateTime: TQRSysData;
    QuickReport: TQuickRep;
    PromptOd: TQRLabel;
    DatumOd: TQRLabel;
    PromptDo: TQRLabel;
    DatumDo: TQRLabel;
    GroupMesec: TQRGroup;
    NogaMesec: TQRBand;
    QRDBText2: TQRDBText;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    Mesec: TQRDBText;
    QRBand1: TQRBand;
    QRExpr3: TQRExpr;
    QRExpr4: TQRExpr;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRShape2: TQRShape;
    procedure Naziv_obratePrint(sender: TObject; var Value: string);
    procedure DatumOdPrint(sender: TObject; var Value: string);
    procedure DatumDoPrint(sender: TObject; var Value: string);
    procedure QuickReportBeforePrint(Sender: TQuickRep;
      var PrintReport: Boolean);
    procedure NogaMesecBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmQR_LetoIndeksi: TfrmQR_LetoIndeksi;

  procedure TiskajLetnoPrimerjavo;


implementation

uses FormPogoji, FormLetoIndeksi, UnitPrevod;


{$R *.DFM}

procedure TiskajLetnoPrimerjavo;
begin
  with frmQR_LetoIndeksi do begin
    try
      QuickReport.Preview;
      {QuickReport.Print;}

    except
      QuickReport.QRPrinter.Free;
      QuickReport.QRPrinter := nil;
    end;
  end;
end;

procedure TfrmQR_LetoIndeksi.Naziv_obratePrint(sender: TObject;
  var Value: string);
begin
  case frmLetoIndeksi.rgObrat.ItemIndex of
    0  : Value := frmPogoji.NazivObrata(frmPogoji.OceObrat);
    1  : Value := frmPogoji.NazivObrata(frmLetoIndeksi.IzbraniObrat);
  end;
end;

procedure TfrmQR_LetoIndeksi.DatumOdPrint(sender: TObject;
  var Value: string);
begin
  Value := DateToStr(frmLetoIndeksi.DatumOd);
end;

procedure TfrmQR_LetoIndeksi.DatumDoPrint(sender: TObject;
  var Value: string);
begin
  Value := DateToStr(frmLetoIndeksi.DatumDo);
end;

procedure TfrmQR_LetoIndeksi.QuickReportBeforePrint(Sender: TQuickRep;
  var PrintReport: Boolean);
begin
  case frmLetoIndeksi.rgPodatki.ItemIndex of
    0 : begin
          Naslov.Caption := PrevedenTekst('LETNA PRIMERJAVA NOÈITEV');
          QRLabel2.Caption := PrevedenTekst('Noèitve lani');
          QRLabel3.Caption := PrevedenTekst('Noèitve letos');
          QRExpr1.Mask := '';
          QRExpr2.Mask := '';
          QRExpr3.Mask := '';
          QRExpr4.Mask := '';
        end;
    1 : begin
          Naslov.Caption := PrevedenTekst('LETNA PRIMERJAVA PROMETA');
          QRLabel2.Caption := PrevedenTekst('Promet lani');
          QRLabel3.Caption := PrevedenTekst('Promet letos');
          QRExpr1.Mask := '##,###,##0.00';
          QRExpr2.Mask := '##,###,##0.00';
          QRExpr3.Mask := '##,###,##0.00';
          QRExpr4.Mask := '##,###,##0.00';
        end;
  end;



  case frmLetoIndeksi.rgOblika.ItemIndex of
    0 : begin
          GroupMesec.Enabled := true;
          NogaMesec.Enabled := true;
          Obrat.Enabled := false;
          Dan.Enabled := true;
          Mesec.Enabled := false;

          QRLabel1.Enabled := false;
          QRLabel11.Enabled := false;
          QRLabel7.Enabled := true;
        end;
    1 : begin
          GroupMesec.Enabled := false;
          NogaMesec.Enabled := false;
          Obrat.Enabled := false;
          Dan.Enabled := false;
          Mesec.Enabled := true;

          QRLabel1.Enabled := false;
          QRLabel11.Enabled := true;
          QRLabel7.Enabled := false;
        end;
    2 : begin
          GroupMesec.Enabled := false;
          NogaMesec.Enabled := false;
          Obrat.Enabled := true;
          Dan.Enabled := false;
          Mesec.Enabled := false;

          QRLabel1.Enabled := true;
          QRLabel11.Enabled := false;
          QRLabel7.Enabled := false;
        end;
  end;
end;

procedure TfrmQR_LetoIndeksi.NogaMesecBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
var
  Indeks : Double;
begin
  if QRExpr1.Value.dblResult <> 0 then
    Indeks := (QRExpr2.Value.dblResult * 100 / QRExpr1.Value.dblResult) / 100
  else
    Indeks := 0;

  QRLabel8.Caption := FormatFloat('##,###,##0.00', Indeks);
end;

procedure TfrmQR_LetoIndeksi.QRBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
var
  Indeks : Double;
begin
  if QRExpr3.Value.dblResult <> 0 then
    Indeks := (QRExpr4.Value.dblResult * 100 / QRExpr3.Value.dblResult) / 100
  else
    Indeks := 0;

  QRLabel10.Caption := FormatFloat('##,###,##0.00', Indeks);
end;

end.
