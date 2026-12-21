unit FormIzpisNapotnic;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  StdCtrls, ExtCtrls, quickrpt, Qrctrls, Db, QRExport, QRPDFFilt;

type
  TfrmIzpisNapotnic = class(TForm)
    PageHeader: TQRBand;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
    QRShape1: TQRShape;
    QRLabel1: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel3: TQRLabel;
    Od_datuma: TQRLabel;
    QRLabel9: TQRLabel;
    Naziv_obrate: TQRLabel;
    QRLabel10: TQRLabel;
    Do_datuma: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel12: TQRLabel;
    Detail: TQRBand;
    ZaOsebo: TQRDBText;
    ImeSkupine: TQRDBText;
    Datum_prih: TQRDBText;
    Datum_odh: TQRDBText;
    St_sob: TQRDBText;
    TipProstora: TQRDBText;
    St_oseb: TQRDBText;
    PageFooter: TQRBand;
    QRDateTime: TQRSysData;
    QuickReport: TQuickRep;
    QRLabel13: TQRLabel;
    StatusD: TQRDBText;
    QRLabel15: TQRLabel;
    QRBand1: TQRBand;
    QRLabel18: TQRLabel;
    QRDBText6: TQRDBText;
    QRLabel23: TQRLabel;
    QRLabel26: TQRLabel;
    QRExpr2: TQRExpr;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRLabel7: TQRLabel;
    QRLabel11: TQRLabel;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRLabel14: TQRLabel;
    QRDBText7: TQRDBText;
    QRLabel16: TQRLabel;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    procedure Od_datumaPrint(sender: TObject; var Value: string);
    procedure Do_datumaPrint(sender: TObject; var Value: string);
    procedure QuickReportBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure PageHeaderBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmIzpisNapotnic: TfrmIzpisNapotnic;

  procedure TiskajNapotnice;

implementation

uses
  DataSQL, UnitListeREC, Global_params, UnitKonvertSQL, DataNapotnice, 
  FormNapotnice;

{$R *.DFM}

procedure TiskajNapotnice;
begin
  with frmIzpisNapotnic do begin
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

procedure TfrmIzpisNapotnic.Od_datumaPrint(sender: TObject;
  var Value: string);
begin
  {Value := DateToStr(frmNapotnice.DatumOd.Date);}
end;

procedure TfrmIzpisNapotnic.Do_datumaPrint(sender: TObject;
  var Value: string);
begin
  {Value := DateToStr(frmNapotnice.DatumDo.Date);}
end;

procedure TfrmIzpisNapotnic.QuickReportBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
{  if Prevedi_prm then begin
    if dlgKriterijRezervacije.Vrsta=0 then
      Naslov.Caption := 'LISTA REZERVACIJ - po nazivu'
    else if dlgKriterijRezervacije.Vrsta=1 then
      Naslov.Caption := 'LISTA REZERVACIJ - po broju'
    else if dlgKriterijRezervacije.Vrsta=2 then
      Naslov.Caption := 'LISTA REZERVACIJ - po datumu dolazka'
    else if dlgKriterijRezervacije.Vrsta=3 then
      Naslov.Caption := 'LISTA REZERVACIJ - po datumu opciji'
    else
      Naslov.Caption := 'LISTA REZERVACIJ - po datumu upisa';
  end
  else begin
    if dlgKriterijRezervacije.Vrsta=0 then
      Naslov.Caption := 'SEZNAM REZERVACIJ - po nazivu'
    else if dlgKriterijRezervacije.Vrsta=1 then
      Naslov.Caption := 'SEZNAM REZERVACIJ - po številki'
    else if dlgKriterijRezervacije.Vrsta=2 then
      Naslov.Caption := 'SEZNAM REZERVACIJ - po datumu prièetka'
    else if dlgKriterijRezervacije.Vrsta=3 then
      Naslov.Caption := 'SEZNAM REZERVACIJ - po datumu opciji'
    else
      Naslov.Caption := 'SEZNAM REZERVACIJ - po datumu vpisa';
  end;


  if dlgKriterijRezervacije.Vrsta in [2,3,4] then begin
    QRLabel3.Enabled := true;
    Od_datuma.Enabled := true;
    QRLabel10.Enabled := true;
    Do_datuma.Enabled := true;
  end
  else begin
    QRLabel3.Enabled := false;
    Od_datuma.Enabled := false;
    QRLabel10.Enabled := false;
    Do_datuma.Enabled := false;
  end;
 }
end;

procedure TfrmIzpisNapotnic.PageHeaderBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  QRLabel3.Enabled := false;
  Od_datuma.Enabled := false;
  QRLabel10.Enabled := false;
  Do_datuma.Enabled := false;

  if frmNapotnice.DatumOd.Date <> 0 then begin
    QRLabel3.Enabled := true;
    Od_datuma.Enabled := true;
    Od_datuma.Caption := DateToStr(frmNapotnice.DatumOd.Date);
  end;

  if frmNapotnice.DatumDo.Date <> 0 then begin
    QRLabel10.Enabled := true;
    Do_datuma.Enabled := true;
    Do_datuma.Caption := DateToStr(frmNapotnice.DatumDo.Date);
  end;
end;

end.


