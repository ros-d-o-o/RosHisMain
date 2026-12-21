unit FormQR_Avansi;

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, quickrpt, Qrctrls, QRExport, QRPDFFilt;

type
  TfrmIzpisAvansov = class(TForm)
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
    Racun: TQRDBText;
    ImeGosta: TQRDBText;
    DatumPlac: TQRDBText;
    Znesek: TQRDBText;
    Rezervacija: TQRDBText;
    PageFooter: TQRBand;
    QRDateTime: TQRSysData;
    QuickReport: TQuickRep;
    PromptOd: TQRLabel;
    DatumOd: TQRLabel;
    PromptDo: TQRLabel;
    DatumDo: TQRLabel;
    QRDBText1: TQRDBText;
    QRLabel5: TQRLabel;
    QRDBText2: TQRDBText;
    QRLabel6: TQRLabel;
    QRGroup1: TQRGroup;
    QRBand1: TQRBand;
    QRDBText18: TQRDBText;
    QRLabel36: TQRLabel;
    QRBand2: TQRBand;
    QRDBText3: TQRDBText;
    QRLabel8: TQRLabel;
    Opis: TQRLabel;
    QRLabel12: TQRLabel;
    QRExpr2: TQRExpr;
    QRExpr3: TQRExpr;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    procedure Naziv_obratePrint(sender: TObject; var Value: string);
    procedure DatumOdPrint(sender: TObject; var Value: string);
    procedure DatumDoPrint(sender: TObject; var Value: string);
    procedure NaslovPrint(sender: TObject; var Value: string);
    procedure PageHeaderBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRDBText18Print(sender: TObject; var Value: String);
    procedure OpisPrint(sender: TObject; var Value: String);
  private
    { Private declarations }
    Nekor_Kor : Integer;
  public
    { Public declarations }
  end;

var
  frmIzpisAvansov: TfrmIzpisAvansov;

  procedure TiskajAvanse(ID : integer);


implementation

uses DataObracun, Global_params, UnitPrevod;

{$R *.DFM}

procedure TiskajAvanse(ID : integer);
begin
  with frmIzpisAvansov do begin
    Nekor_Kor := ID;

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

procedure TfrmIzpisAvansov.Naziv_obratePrint(sender: TObject;
  var Value: string);
begin
  with dmObracun do
    Value := NazivObrata(TekociObrat);
end;

procedure TfrmIzpisAvansov.DatumOdPrint(sender: TObject;
  var Value: string);
begin
  with dmObracun do
    Value := DateToStr(DatumOd);
end;

procedure TfrmIzpisAvansov.DatumDoPrint(sender: TObject;
  var Value: string);
begin
  with dmObracun do
    Value := DateToStr(DatumDo);
end;

procedure TfrmIzpisAvansov.PageHeaderBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
{  if Nekor_Kor=0 then begin
    PromptOd.Enabled := false;
    DatumOd.Enabled := false;
    PromptDo.Enabled := false;
    DatumDo.Enabled := false;
  end
  else begin
    PromptOd.Enabled := true;
    DatumOd.Enabled := true;
    PromptDo.Enabled := true;
    DatumDo.Enabled := true;
  end; }
end;

procedure TfrmIzpisAvansov.NaslovPrint(sender: TObject; var Value: string);
begin
  if Nekor_Kor=0 then
    Value := PrevedenTekst('PREGLED NEKORIŠÈENIH AVANSOV')
  else
    Value := PrevedenTekst('PREGLED KORIŠÈENIH AVANSOV');
end;

procedure TfrmIzpisAvansov.QRDBText18Print(sender: TObject;
  var Value: String);
begin
  if dmObracun.sqlAvansiZAVEZANEC.AsInteger = 0 then
    Value := PrevedenTekst('DAVÈNI NEZAVEZANEC')
  else if  dmObracun.sqlAvansiZAVEZANEC.AsInteger = 1 then
    Value := PrevedenTekst('DAVÈNI ZAVEZANEC')
  else
    Value := PrevedenTekst('INTERNO PLAÈILO');
end;

procedure TfrmIzpisAvansov.OpisPrint(sender: TObject; var Value: String);
begin
  if Nekor_Kor=0 then
    Value := PrevedenTekst('Datum rezervacije:')
  else
    Value := PrevedenTekst('Datum plaèila:');
end;

end.
