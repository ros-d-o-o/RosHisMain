unit FormQR_Statistika;

// QuickReport simple list
// - Connect a datasource to the QuickReport component
// - Put QRDBText components on the Detail band

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, MipsComp, StdCtrls, ExtCtrls, quickrpt, Qrctrls, QRExport, QRPDFFilt;

type
  TQRStatistika = class(TForm)
    PageHeader: TQRBand;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
    QRShape1: TQRShape;
    QRLabel2: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel9: TQRLabel;
    Naziv_obrate: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel10: TQRLabel;
    PageFooter: TQRBand;
    QRDateTime: TQRSysData;
    QuickReport: TQuickRep;
    QRLabel8: TQRLabel;
    DatumOd: TQRLabel;
    QRLabel13: TQRLabel;
    DatumDo: TQRLabel;
    GroupKategorija: TQRGroup;
    NazivKat: TQRLabel;
    Detail: TQRBand;
    Drzava: TQRDBText;
    Naziv: TQRDBText;
    Priave: TQRDBText;
    Nocitve: TQRDBText;
    NogaKategorije: TQRBand;
    QRLabel3: TQRLabel;
    Skup_K_prij: TQRExpr;
    Skup_K_noci: TQRExpr;
    QRBand1: TQRBand;
    QRLabel7: TQRLabel;
    QRShape2: TQRShape;
    QRExpr3: TQRExpr;
    QRExpr4: TQRExpr;
    QRDBText1: TQRDBText;
    Proc_P: TQRLabel;
    Proc_N: TQRLabel;
    Povp_dni: TQRLabel;
    QRLabel1: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    S_Proc_P: TQRLabel;
    S_Proc_N: TQRLabel;
    S_Povp_dni: TQRLabel;
    K_Proc_P: TQRLabel;
    K_Proc_N: TQRLabel;
    K_Povp_dni: TQRLabel;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    procedure Naziv_obratePrint(sender: TObject; var Value: string);
    procedure DatumOdPrint(sender: TObject; var Value: string);
    procedure DatumDoPrint(sender: TObject; var Value: string);
    procedure SkupPrijavePrint(sender: TObject; var Value: string);
    procedure SkupNocitvePrint(sender: TObject; var Value: string);
    procedure NazivKatPrint(sender: TObject; var Value: String);
    procedure QuickReportBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure DetailBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure NogaKategorijeBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    { Private declarations }
    ID_oper : Integer;
    SkupPrij,SkupNoci : LongInt;
  public
    { Public declarations }
  end;

var
  QRStatistika: TQRStatistika;

  procedure TiskajStatistiko(ID : Integer; SkN,SkP : LongInt);


implementation

uses DataObracun, FormStatistika, Global_params;

{$R *.DFM}

procedure TiskajStatistiko(ID : Integer; SkN,SkP : LongInt);
begin
  with QRStatistika do begin
    ID_oper := ID;
    SkupPrij := SkN;
    SkupNoci := SkP;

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

procedure TQRStatistika.DatumOdPrint(sender: TObject; var Value: string);
begin
  with dmObracun do
    Value := DateToStr(DatumOd);
end;

procedure TQRStatistika.DatumDoPrint(sender: TObject; var Value: string);
begin
  with dmObracun do
    Value := DateToStr(DatumDo);
end;

procedure TQRStatistika.Naziv_obratePrint(sender: TObject;
  var Value: string);
begin
  with dmObracun do
    if frmStatistika.cbVsiObrati.Checked then
      Value := NazivObrata(OceObrat)
    else
      Value := NazivObrata(TekociObrat);
end;

procedure TQRStatistika.SkupPrijavePrint(sender: TObject;
  var Value: string);
begin
  Value := IntToStr(SkupPrij);
end;

procedure TQRStatistika.SkupNocitvePrint(sender: TObject;
  var Value: string);
begin
  Value := IntToStr(SkupNoci);
end;

procedure TQRStatistika.NazivKatPrint(sender: TObject; var Value: String);
begin
  with dmObracun,frmStatistika do
    Value := NazivKategorije(SQL_Statistika.FieldByName('KATEGORIJA_ID').AsInteger);
end;

procedure TQRStatistika.QuickReportBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  if ID_oper = 1 then begin
    GroupKategorija.Enabled := false;
    NogaKategorije.Enabled := false;
  end
  else begin
    GroupKategorija.Enabled := true;
    NogaKategorije.Enabled := true;
  end;
end;

procedure TQRStatistika.DetailBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  with dmObracun,frmStatistika do begin
    if SkupPrij <> 0 then
      Proc_P.Caption := FormatFloat('###,###,##0.00', SQL_Statistika.FieldByName('STEV_PRIJAV').AsInteger * 100 /
                                                      SkupPrij)
    else
      Proc_P.Caption := FormatFloat('###,###,##0.00', 0);

    if SkupNoci <> 0 then
      Proc_N.Caption := FormatFloat('###,###,##0.00', SQL_Statistika.FieldByName('STEV_NOCITEV').AsInteger * 100 /
                                                      SkupNoci)
    else
      Proc_N.Caption := FormatFloat('###,###,##0.00', 0);

    if SQL_Statistika.FieldByName('STEV_PRIJAV').AsInteger <> 0 then
      Povp_dni.Caption := FormatFloat('###,###,##0.00', SQL_Statistika.FieldByName('STEV_NOCITEV').AsInteger /
                                                        SQL_Statistika.FieldByName('STEV_PRIJAV').AsInteger)
    else
      Povp_dni.Caption := FormatFloat('###,###,##0.00', 0);
  end;
end;

procedure TQRStatistika.QRBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  with dmObracun,frmStatistika do begin
    S_Proc_P.Caption := FormatFloat('###,###,##0.00', 100);

    S_Proc_N.Caption := FormatFloat('###,###,##0.00', 100);

    if SkupPrij<>0 then
      S_Povp_dni.Caption := FormatFloat('###,###,##0.00', SkupNoci / SkupPrij)
    else
      S_Povp_dni.Caption := FormatFloat('###,###,##0.00', 0);
  end;
end;

procedure TQRStatistika.NogaKategorijeBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  with dmObracun,frmStatistika do begin
    if SkupPrij <> 0 then
      K_Proc_P.Caption := FormatFloat('###,###,##0.00', Skup_K_prij.Value.dblResult * 100 /
                                                        SkupPrij)
    else
      K_Proc_P.Caption := FormatFloat('###,###,##0.00', 0);

    if SkupNoci <> 0 then
      K_Proc_N.Caption := FormatFloat('###,###,##0.00', Skup_K_noci.Value.dblResult * 100 /
                                                        SkupNoci)
    else
      K_Proc_N.Caption := FormatFloat('###,###,##0.00', 0);

    if Skup_K_prij.Value.dblResult <> 0 then
      K_Povp_dni.Caption := FormatFloat('###,###,##0.00', Skup_K_noci.Value.dblResult /
                                                          Skup_K_prij.Value.dblResult)
    else
      K_Povp_dni.Caption := FormatFloat('###,###,##0.00', 0);
  end;
end;

end.
