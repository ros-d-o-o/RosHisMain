unit FormQR_ZasedTipi;

// QuickReport simple list
// - Connect a datasource to the QuickReport component
// - Put QRDBText components on the Detail band

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, MipsComp, StdCtrls, ExtCtrls, quickrpt, Qrctrls, QRExport, QRPDFFilt;

type
  TQRZasedTipi = class(TForm)
    PageHeader: TQRBand;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
    QRShape1: TQRShape;
    QRLabel2: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel3: TQRLabel;
    Datum_od: TQRLabel;
    QRLabel9: TQRLabel;
    Naziv_obrate: TQRLabel;
    QRLabel1: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel10: TQRLabel;
    Detail: TQRBand;
    PageFooter: TQRBand;
    QRDateTime: TQRSysData;
    QuickReport: TQuickRep;
    Sifra: TQRDBText;
    Naziv: TQRDBText;
    Kapaciteta: TQRDBText;
    Zasedeno: TQRDBText;
    Potrjeno: TQRDBText;
    Zas_rez: TQRDBText;
    Rezervirano: TQRDBText;
    Prosto: TQRDBText;
    QRLabel8: TQRLabel;
    Datum: TQRDBText;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    Datum_do: TQRLabel;
    QRGroup1: TQRGroup;
    QRBand1: TQRBand;
    QRShape2: TQRShape;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRExpr3: TQRExpr;
    QRExpr4: TQRExpr;
    QRExpr5: TQRExpr;
    QRExpr6: TQRExpr;
    QRExpr7: TQRExpr;
    QRExpr8: TQRExpr;
    QRExpr9: TQRExpr;
    QRExpr10: TQRExpr;
    QRExpr11: TQRExpr;
    QRExpr12: TQRExpr;
    QRExpr13: TQRExpr;
    QRExpr14: TQRExpr;
    QRExpr15: TQRExpr;
    QRExpr16: TQRExpr;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    procedure Datum_odPrint(sender: TObject; var Value: string);
    procedure Naziv_obratePrint(sender: TObject; var Value: string);
    procedure Datum_doPrint(sender: TObject; var Value: string);
    procedure QRExpr7Print(sender: TObject; var Value: String);
    procedure QRExpr8Print(sender: TObject; var Value: String);
    procedure QRExpr9Print(sender: TObject; var Value: String);
    procedure QRExpr10Print(sender: TObject; var Value: String);
    procedure QRExpr11Print(sender: TObject; var Value: String);
    procedure QRExpr12Print(sender: TObject; var Value: String);
    procedure QRExpr13Print(sender: TObject; var Value: String);
    procedure QRExpr14Print(sender: TObject; var Value: String);
    procedure QRExpr15Print(sender: TObject; var Value: String);
    procedure QRExpr16Print(sender: TObject; var Value: String);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  QRZasedTipi: TQRZasedTipi;

  procedure TiskajZasedenostTipi;


implementation

uses DataListe, FormZasedTipi, Global_params, UnitPrevod;

{$R *.DFM}

procedure TiskajZasedenostTipi;
begin
  with QRZasedTipi do begin
    if Prevedi_prm then begin
      if frmZasedTipi.rgPrikaz.ItemIndex = 0 then
        Naslov.Caption := PrevedenTekst('ZAUZETOST PREMA TIPU PROSTORA - SOBE')
      else
        Naslov.Caption := PrevedenTekst('ZAUZETOST PREMA TIPU PROSTORA - LEŽIŠTA');
    end
    else begin
      if frmZasedTipi.rgPrikaz.ItemIndex = 0 then
        Naslov.Caption := PrevedenTekst('ZASEDENOST PO TIPIH PROSTOROV - SOBE')
      else
        Naslov.Caption := PrevedenTekst('ZASEDENOST PO TIPIH PROSTOROV - LEŽIŠÈA');
    end;

    if frmZasedTipi.rgOblika.ItemIndex = 1 then begin
      QRGroup1.Enabled := false;
      QRBand1.Enabled := false;
    end
    else begin
      QRGroup1.Enabled := true;
      QRBand1.Enabled := true;

      if (dmListe.Sob_lez=1) OR (not dmListe.PrikazTP_MZ_OK) then begin
        QRExpr7.Enabled := false;
        QRExpr8.Enabled := false;
        QRExpr9.Enabled := false;
        QRExpr10.Enabled := false;
        QRExpr11.Enabled := false;
        QRExpr12.Enabled := false;
        QRExpr13.Enabled := false;
        QRExpr14.Enabled := false;
        QRExpr15.Enabled := false;
        QRExpr16.Enabled := false;
      end
      else begin
        QRExpr7.Enabled := true;
        QRExpr8.Enabled := true;
        QRExpr9.Enabled := true;
        QRExpr10.Enabled := true;
        QRExpr11.Enabled := true;
        QRExpr12.Enabled := true;
        QRExpr13.Enabled := true;
        QRExpr14.Enabled := true;
        QRExpr15.Enabled := true;
        QRExpr16.Enabled := true;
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

procedure TQRZasedTipi.Datum_odPrint(sender: TObject;
  var Value: string);
begin
  with dmListe do
    Value := DateToStr(DatumOd);
end;

procedure TQRZasedTipi.Naziv_obratePrint(sender: TObject;
  var Value: string);
begin
  with dmListe do
    Value := NazivObrata(frmZasedTipi.IzbraniObrat);
end;

procedure TQRZasedTipi.Datum_doPrint(sender: TObject; var Value: string);
begin
  with dmListe do
    Value := DateToStr(DatumDo);
end;

procedure TQRZasedTipi.QRExpr7Print(sender: TObject; var Value: String);
begin
  if QRExpr7.Value.dblResult <> 0 then
    Value := Value + 'm'
  else
    Value := '';
end;

procedure TQRZasedTipi.QRExpr8Print(sender: TObject; var Value: String);
begin
  if QRExpr8.Value.dblResult <> 0 then
    Value := Value + 'z'
  else
    Value := '';
end;

procedure TQRZasedTipi.QRExpr9Print(sender: TObject; var Value: String);
begin
  if QRExpr9.Value.dblResult <> 0 then
    Value := Value + 'm'
  else
    Value := '';
end;

procedure TQRZasedTipi.QRExpr10Print(sender: TObject; var Value: String);
begin
  if QRExpr10.Value.dblResult <> 0 then
    Value := Value + 'z'
  else
    Value := '';
end;

procedure TQRZasedTipi.QRExpr11Print(sender: TObject; var Value: String);
begin
  if QRExpr11.Value.dblResult <> 0 then
    Value := Value + 'm'
  else
    Value := '';
end;

procedure TQRZasedTipi.QRExpr12Print(sender: TObject; var Value: String);
begin
  if QRExpr12.Value.dblResult <> 0 then
    Value := Value + 'z'
  else
    Value := '';
end;

procedure TQRZasedTipi.QRExpr13Print(sender: TObject; var Value: String);
begin
  if QRExpr13.Value.dblResult <> 0 then
    Value := Value + 'm'
  else
    Value := '';
end;

procedure TQRZasedTipi.QRExpr14Print(sender: TObject; var Value: String);
begin
  if QRExpr14.Value.dblResult <> 0 then
    Value := Value + 'z'
  else
    Value := '';
end;

procedure TQRZasedTipi.QRExpr15Print(sender: TObject; var Value: String);
begin
  if QRExpr15.Value.dblResult <> 0 then
    Value := Value + 'm'
  else
    Value := '';
end;

procedure TQRZasedTipi.QRExpr16Print(sender: TObject; var Value: String);
begin
  if QRExpr16.Value.dblResult <> 0 then
    Value := Value + 'z'
  else
    Value := '';
end;

end.
