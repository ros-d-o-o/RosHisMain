unit FormQR_ListaStoritve;

// QuickReport simple list 
// - Connect a datasource to the QuickReport component
// - Put QRDBText components on the Detail band

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, quickrpt, Qrctrls, QRExport, QRPDFFilt;

type
  TQRListaStoritve = class(TForm)
    QuickReport: TQuickRep;
    PageHeader: TQRBand;
    Detail: TQRBand;
    PageNumber: TQRSysData;
    PageFooter: TQRBand;
    QRDateTime: TQRSysData;
    ImeGosta: TQRDBText;
    SobaGosta: TQRDBText;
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
    QRLabel8: TQRLabel;
    QRLabel3: TQRLabel;
    Datum_od: TQRLabel;
    QRLabel9: TQRLabel;
    Naziv_obrate: TQRLabel;
    GroupOseba: TQRGroup;
    ImeSkupine: TQRDBText;
    SkupajStoritev: TQRBand;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    Datum_do: TQRLabel;
    QRLabel10: TQRLabel;
    QRBand1: TQRBand;
    QRExpr3: TQRExpr;
    QRLabel7: TQRLabel;
    GroupStoritev: TQRGroup;
    QRDBText1: TQRDBText;
    SkupajOseba: TQRBand;
    QRExpr5: TQRExpr;
    QRLabel11: TQRLabel;
    QRShape2: TQRShape;
    QRShape3: TQRShape;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRLabel12: TQRLabel;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRLabel13: TQRLabel;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    procedure Naziv_obratePrint(sender: TObject; var Value: string);
    procedure Datum_odPrint(sender: TObject; var Value: string);
    procedure Datum_doPrint(sender: TObject; var Value: String);
    procedure QuickReportBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure DetailBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure GroupStoritevBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure SkupajStoritevBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRDBText6Print(sender: TObject; var Value: String);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  QRListaStoritve: TQRListaStoritve;

  procedure TiskajListoStoritve;

implementation

uses DataListe, FormListaStoritve, Global_params, UnitPrevod;

{$R *.DFM}

procedure TiskajListoStoritve;
begin
  with QRListaStoritve do begin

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

procedure TQRListaStoritve.Naziv_obratePrint(sender: TObject; var Value: string);
begin
  with dmListe do
    Value := NazivObrata(TekociObrat);
end;

procedure TQRListaStoritve.Datum_odPrint(sender: TObject; var Value: string);
begin
  with dmListe do
    Value := DateTimeToStr(DatumOd);
end;

procedure TQRListaStoritve.Datum_doPrint(sender: TObject;
  var Value: String);
begin
  with dmListe do
    Value := DateTimeToStr(DatumDo);
end;

procedure TQRListaStoritve.QuickReportBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  if frmListaStoritve.rgPrij_Rez.ItemIndex = 0 then
    QRDBText5.Enabled := false
  else
    QRDBText5.Enabled := true;

  if frmListaStoritve.rgOblika.ItemIndex <> 0 then begin
    {ImeGosta.Left := 24;}
    {SobaGosta.Left := 236;
    Datum_prih.Left := 284;
    Datum_odh.Left := 340;
    Konc_obrok.Left := 428;
    {Prijavljen.Left := 660{572};
    {QRDBText3.Left := 572;}

    QRDBText2.Enabled := false;
  end;

  if frmListaStoritve.rgOblika.ItemIndex = 0 then begin
    GroupStoritev.Enabled := false;
    SkupajStoritev.Enabled := false;
    GroupOseba.Enabled := false;
    SkupajOseba.Enabled := false;
  end
  else if frmListaStoritve.rgOblika.ItemIndex = 1 then begin
    GroupOseba.Expression := '';
    GroupOseba.Enabled := false;
    SkupajOseba.Enabled := false;
    GroupStoritev.Enabled := true;
    SkupajStoritev.Enabled := true;
  end
  else begin
    GroupOseba.Expression := 'sqlListaStor.OSEBA_ID';
    GroupOseba.Enabled := true;
    SkupajOseba.Enabled := true;
    GroupStoritev.Enabled := true;
    SkupajStoritev.Enabled := true;
  end;

  if frmListaStoritve.rgIzpis.ItemIndex <> 1 then begin
    QRLabel1.Caption := PrevedenTekst('Ime gosta');
  end
  else begin
    QRLabel1.Caption := PrevedenTekst('Naziv storitve');
  end;
end;

procedure TQRListaStoritve.DetailBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
// Namesto  PrintBand -->  Detail.Enabled
// !! PrintBand := (frmListaStoritve.rgIzpis.ItemIndex <> 1) OR
// !!              (frmListaStoritve.rgOblika.ItemIndex = 0);
  Detail.Enabled := (frmListaStoritve.rgIzpis.ItemIndex <> 1) OR
                    (frmListaStoritve.rgOblika.ItemIndex = 0);
end;

procedure TQRListaStoritve.GroupStoritevBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  PrintBand := (frmListaStoritve.rgIzpis.ItemIndex <> 1) OR
               (frmListaStoritve.rgOblika.ItemIndex = 0);
end;

procedure TQRListaStoritve.SkupajStoritevBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  if (frmListaStoritve.rgIzpis.ItemIndex <> 1) OR
     (frmListaStoritve.rgOblika.ItemIndex = 0) then begin
    QRDBText4.Enabled := false;
  end
  else begin
    QRDBText4.Enabled := true;
    QRExpr1.Font.Style := [];
    QRExpr2.Font.Style := [];
  end;
end;

procedure TQRListaStoritve.QRDBText6Print(sender: TObject;
  var Value: String);
begin
  Value := '-  '+Value;
end;

end.
