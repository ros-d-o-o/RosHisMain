unit FormQR_ListaPrispeli;

// QuickReport simple list
// - Connect a datasource to the QuickReport component
// - Put QRDBText components on the Detail band

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, quickrpt, Qrctrls, QRExport, QRPDFFilt;

type
  TQRListaPrispeli = class(TForm)
    PageHeader: TQRBand;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
    QRShape1: TQRShape;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel9: TQRLabel;
    Naziv_obrate: TQRLabel;
    Detail: TQRBand;
    ImeGosta: TQRDBText;
    SobaGosta: TQRDBText;
    Storitev: TQRDBText;
    Datum_prih: TQRDBText;
    Datum_odh: TQRDBText;
    Drzava: TQRDBText;
    PageFooter: TQRBand;
    QRDateTime: TQRSysData;
    QuickReport: TQuickRep;
    QRGroup1: TQRGroup;
    QRBand1: TQRBand;
    QRExpr1: TQRExpr;
    QRBand2: TQRBand;
    QRLabel8: TQRLabel;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    Od_datuma: TQRLabel;
    QRLabel15: TQRLabel;
    Do_datuma: TQRLabel;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRLabel3: TQRLabel;
    QRDBText5: TQRDBText;
    QRShape2: TQRShape;
    QRLabel10: TQRLabel;
    SkupSobe: TQRLabel;
    QRMemo2: TQRMemo;
    QRDBText6: TQRDBText;
    QRLabel16: TQRLabel;
    SkupGosti: TQRLabel;
    QRLabel17: TQRLabel;
    SkupNoci: TQRLabel;
    QRDBText7: TQRDBText;
    QRLabel18: TQRLabel;
    QRLabel19: TQRLabel;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    procedure Naziv_obratePrint(sender: TObject; var Value: string);
    procedure QRGroup1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure Od_datumaPrint(sender: TObject; var Value: String);
    procedure Do_datumaPrint(sender: TObject; var Value: String);
    procedure QRBand2BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure SkupGostiPrint(sender: TObject; var Value: String);
    procedure SkupSobePrint(sender: TObject; var Value: String);
    procedure SkupNociPrint(sender: TObject; var Value: String);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  QRListaPrispeli: TQRListaPrispeli;

  procedure TiskajListoPrispelih(ID : byte);

implementation

uses DataListe, Global_params, StrFunc, UnitListeREC, FormListaPrispeli;

{$R *.DFM}

procedure TiskajListoPrispelih(ID : byte);
begin
  with QRListaPrispeli do begin
    try
      if ID = 1 then begin
        QRDBText1.Enabled := true;
        QRDBText2.Enabled := true;
        QRDBText7.Enabled := true;
      end
      else begin
        QRDBText1.Enabled := false;
        QRDBText2.Enabled := false;
        QRDBText7.Enabled := false;
      end;

      if Recepcija_prm='OLIMJE' then begin
        QRDBText6.DataField := 'Astro_simbol';
        QRLabel19.Caption := 'Simbol';
      end
      else if Recepcija_prm='LARIX' then begin
        QRDBText6.DataField := 'TIPPROGRAMA';
        QRLabel19.Caption := 'Program';
      end
      else if Recepcija_prm='HIT' then begin
        QRDBText6.DataField := 'GOST_ID';
        QRLabel19.Caption := 'Gost_id';
      end
      else if Recepcija_prm='UNIOR' then begin
        QRDBText6.DataField := 'EMAIL';
        QRDBText6.AutoSize := true;
        QRLabel19.Caption := 'e-mail';
      end
      else begin
        QRDBText6.DataField := 'Placilo';
        QRLabel19.Caption := 'Plaèilo';
      end;

      if frmListaPrispeli.cbPoSkupinah.Checked then begin
        QRGroup1.Enabled := true;
        QRBand1.Enabled := true;
        QRGroup1.ForceNewPage := frmListaPrispeli.cbNewPage.Checked;
        QRBand2.ForceNewPage := frmListaPrispeli.cbNewPage.Checked;
        QRBand2.Enabled := not frmListaPrispeli.cbNewPage.Checked;
      end
      else begin
        QRGroup1.Enabled := false;
        QRBand1.Enabled := false;
      end;

      if OutputBin_Izp_prm <> 0 then
        QuickReport.PrinterSettings.OutputBin :=  PodajOutputBin(OutputBin_Izp_prm);

      QuickReport.Preview;
      {QuickReport.Print;}

    except
      QuickReport.QRPrinter.Free;
      QuickReport.QRPrinter := nil;
    end;
  end;
end;

procedure TQRListaPrispeli.Naziv_obratePrint(sender: TObject;
  var Value: string);
begin
  with dmListe do
    Value := NazivObrata(frmListaPrispeli.IzbraniObrat);
end;

procedure TQRListaPrispeli.QRGroup1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  if dmListe.sqlPrispeliSKUPINA.AsString = '' then
    QRLabel13.Caption := 'INDIVIDUALNI GOSTI'
  else
    QRLabel13.Caption := dmListe.sqlPrispeliSKUPINA.AsString +
                         '    rezervacija : '+
                         IntToStr(dmListe.sqlPrispeliREZERVACIJA_ID.AsInteger);
end;

procedure TQRListaPrispeli.Od_datumaPrint(sender: TObject;
  var Value: String);
begin
  with dmListe do
    Value := DateToStr(DatumOd);
end;

procedure TQRListaPrispeli.Do_datumaPrint(sender: TObject;
  var Value: String);
begin
  with dmListe do
    Value := DateToStr(DatumDo);
end;

procedure TQRListaPrispeli.QRBand2BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
var
  I : integer;
begin
  QRMemo2.Lines.Text := '';
  for I:=0 to dmListe.SeznamPoTipih.Count-1 do
    QRMemo2.Lines.Text := QRMemo2.Lines.Text +
          RPad(NazivTipaSobe(StrToInt(dmListe.SeznamPoTipih.strings[I])),22) +
          RPad(IntToStr(Integer(dmListe.SeznamPoTipih.Objects[I]) div 10000000),14)+
          RPad(IntToStr((Integer(dmListe.SeznamPoTipih.Objects[I]) div 10000) mod 1000),14)+
          RPad(IntToStr(Integer(dmListe.SeznamPoTipih.Objects[I]) mod 10000),6)+#13;
end;

procedure TQRListaPrispeli.SkupGostiPrint(sender: TObject;
  var Value: String);
begin
  Value := frmListaPrispeli.SkupajGostov.Text;
end;

procedure TQRListaPrispeli.SkupSobePrint(sender: TObject;
  var Value: String);
begin
  Value := frmListaPrispeli.SkupajSob.Text;
end;

procedure TQRListaPrispeli.SkupNociPrint(sender: TObject;
  var Value: String);
begin
  Value := frmListaPrispeli.SkupajNoci.Text;
end;

end.
