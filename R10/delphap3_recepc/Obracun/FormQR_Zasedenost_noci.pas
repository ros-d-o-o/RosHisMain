unit FormQR_Zasedenost_noci;

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, StdCtrls, ExtCtrls, quickrpt, Qrctrls, QRExport, QRPDFFilt;

type
  TQRZasedenost_noci = class(TForm)
    PageHeader: TQRBand;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
    QRShape1: TQRShape;
    QRLabel2: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel9: TQRLabel;
    Naziv_obrate: TQRLabel;
    QRLabel1: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel8: TQRLabel;
    DatumOd: TQRLabel;
    QRLabel13: TQRLabel;
    DatumDo: TQRLabel;
    Detail: TQRBand;
    PageFooter: TQRBand;
    QRDateTime: TQRSysData;
    QRBand1: TQRBand;
    Skup_Lezisca: TQRLabel;
    QRLabel3: TQRLabel;
    QRShape2: TQRShape;
    QuickReport: TQuickRep;
    QRLabel7: TQRLabel;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    GroupObrat: TQRGroup;
    SkupajKategorija: TQRBand;
    QRDBText8: TQRDBText;
    QRLabel11: TQRLabel;
    Skup_domaci: TQRExpr;
    Skup_Tuji: TQRExpr;
    Skup_Nocitve: TQRExpr;
    Skup_procent: TQRLabel;
    Skup_povpDni: TQRLabel;
    Skup_prijave: TQRExpr;
    SkupKat_Lezisca: TQRLabel;
    SkupKat_domaci: TQRExpr;
    SkupKat_tuji: TQRExpr;
    SkupKat_Nocitve: TQRExpr;
    SkupKat_procent: TQRLabel;
    SkupKat_PopDni: TQRLabel;
    SkupKat_prijave: TQRExpr;
    GroupKategorija: TQRGroup;
    QRDBText9: TQRDBText;
    SkupajObrat: TQRBand;
    QRLabel12: TQRLabel;
    SkupObr_prijave: TQRExpr;
    SkupObr_Lezisca: TQRLabel;
    SkupObr_domaci: TQRExpr;
    SkupObr_tuji: TQRExpr;
    SkupObr_Nocitve: TQRExpr;
    SkupObr_procent: TQRLabel;
    SkupObr_PopDni: TQRLabel;
    GroupDatum: TQRGroup;
    QRDBText10: TQRDBText;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    procedure DatumOdPrint(sender: TObject; var Value: string);
    procedure DatumDoPrint(sender: TObject; var Value: string);
    procedure Naziv_obratePrint(sender: TObject; var Value: string);
    procedure QRBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure Skup_NocitvePrint(sender: TObject; var Value: String);
    procedure Skup_procentPrint(sender: TObject; var Value: String);
    procedure Skup_povpDniPrint(sender: TObject; var Value: String);
    procedure SkupajKategorijaBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure SkupKat_NocitvePrint(sender: TObject; var Value: String);
    procedure SkupKat_PopDniPrint(sender: TObject; var Value: String);
    procedure SkupajKategorijaAfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure SkupObr_NocitvePrint(sender: TObject; var Value: String);
    procedure SkupajObratAfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure SkupajObratBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure SkupObr_PopDniPrint(sender: TObject; var Value: String);
  private
    { Private declarations }
    Kapaciteta, Nocitve,Prijave : LongInt;
  public
    { Public declarations }
  end;

var
  QRZasedenost_noci: TQRZasedenost_noci;

  procedure TiskajZasedenost_nocitve;


implementation

uses DataObracun, FormZasedenost_noci, DataSQL, AppGlob, Global_params;

{$R *.DFM}

procedure TiskajZasedenost_nocitve;
begin
  with QRZasedenost_noci do begin

    if frmZasedenost_N.cbVsiObrati.Checked then begin
      GroupObrat.Enabled := true;
      SkupajObrat.Enabled := true;
    end
    else begin
      GroupObrat.Enabled := false;
      SkupajObrat.Enabled := false;
    end;

    if VecKategorij_prm then begin
      GroupKategorija.Enabled := true;
      SkupajKategorija.Enabled := true;
    end
    else begin
      GroupKategorija.Enabled := false;
      SkupajKategorija.Enabled := false;
    end;

    if (frmZasedenost_N.cbTipi.Checked) AND (frmZasedenost_N.cbDnevi.Checked) then begin
      GroupDatum.Enabled := true;
      QRDBText10.DataField := 'DATUM';
      GroupDatum.Expression := 'sqlZasedenost_N.DATUM';
    end
    else if (frmZasedenost_N.cbTipi.Checked) AND (frmZasedenost_N.cbMeseci.Checked) then begin
      GroupDatum.Enabled := true;
      QRDBText10.DataField := 'MESEC';
      GroupDatum.Expression := 'sqlZasedenost_N.MESEC';
    end
    else if (frmZasedenost_N.cbTipi.Checked) AND (frmZasedenost_N.cbDneviTeden.Checked) then begin
      GroupDatum.Enabled := true;
      QRDBText10.DataField := 'DANV_TEDNU';
      GroupDatum.Expression := 'sqlZasedenost_N.DANV_TEDNU';
    end
    else
      GroupDatum.Enabled := false;


    if (not frmZasedenost_N.cbTipi.Checked) AND (frmZasedenost_N.cbDnevi.Checked) then begin
      QRLabel2.Caption := 'Datum';
      QRDBText1.DataField := 'DATUM';
    end
    else if (not frmZasedenost_N.cbTipi.Checked) AND (frmZasedenost_N.cbMeseci.Checked) then begin
      QRLabel2.Caption := 'Mesec';
      QRDBText1.DataField := 'MESEC';
    end
    else if (not frmZasedenost_N.cbTipi.Checked) AND (frmZasedenost_N.cbDneviTeden.Checked) then begin
      QRLabel2.Caption := 'Dan v tednu';
      QRDBText1.DataField := 'DANV_TEDNU';
    end
    else
      QRDBText1.DataField := 'NAZIV_TP';

    QRDBText7.Enabled := (not frmZasedenost_N.cbDnevi.Checked) and (not frmZasedenost_N.cbDneviTeden.Checked) and (not frmZasedenost_N.cbMeseci.Checked);

    Detail.Enabled := true;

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

procedure TQRZasedenost_noci.DatumOdPrint(sender: TObject;
  var Value: string);
begin
  with dmObracun do
    Value := DateToStr(DatumOd);
end;

procedure TQRZasedenost_noci.DatumDoPrint(sender: TObject;
  var Value: string);
begin
  with dmObracun do
    Value := DateToStr(DatumDo);
end;

procedure TQRZasedenost_noci.Naziv_obratePrint(sender: TObject;
  var Value: string);
begin
  with dmObracun do
    if frmZasedenost_N.cbVsiObrati.Checked then
      Value := NazivObrata(OceObrat)
    else
      Value := NazivObrata(TekociObrat);
end;

procedure TQRZasedenost_noci.QRBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  with dmObracun do begin
    Kapaciteta := 0;

   { try
      dmSQL.Query('select sum(KAPACITETA*KAPACITETA_L) as Kapaciteta from INVERTI ' +
                  ' where PROSTOR_ID = 0' +
                    ' and OBRAT_ID >= ' + IntToStr(frmZasedenost_N.OdObrata)+
                    ' and OBRAT_ID <= ' + IntToStr(frmZasedenost_N.DoObrata)+
                    ' and DATUM = '+FormatSQLDate(DatumDo), 'dbRecepc');

      if not dmSQL.Prazno then
        Kapaciteta := dmSQL.SQL.FieldByName('Kapaciteta').AsInteger;
    except
    end;

    Kapaciteta := Kapaciteta * ABS(Trunc(DatumDo) - Trunc(DatumOd) + 1); }

    Kapaciteta := frmZasedenost_N.SkupLezisc;

    Skup_Lezisca.Caption := IntToStr(Kapaciteta);
  end;
end;

procedure TQRZasedenost_noci.Skup_NocitvePrint(sender: TObject;
  var Value: String);
begin
  Nocitve := Trunc(Skup_Nocitve.Value.dblResult);
end;

procedure TQRZasedenost_noci.Skup_procentPrint(sender: TObject;
  var Value: String);
var
  Procent : double;
begin
  if Kapaciteta <> 0 then
    Procent := Nocitve / Kapaciteta * 100
  else
    Procent := 0;

  Value := FormatFloat('####0.00',Procent);
end;

procedure TQRZasedenost_noci.Skup_povpDniPrint(sender: TObject;
  var Value: String);
var
  PovpDni : double;
begin
  Prijave := Trunc(Skup_prijave.Value.dblResult);
  if Prijave <> 0 then
    PovpDni := Nocitve / Prijave
  else
    PovpDni := 0;

  Value := FormatFloat('####0.00',PovpDni);
end;

procedure TQRZasedenost_noci.SkupajKategorijaBeforePrint(
  Sender: TQRCustomBand; var PrintBand: Boolean);
begin
  with dmObracun do begin
    Kapaciteta := 0;

    try
      dmSQL.Query('select sum(INVERTI.KAPACITETA*KAPACITETA_L) as Kapaciteta from INVERTI, TIP_PROSTOR ' +
                  ' where INVERTI.OBRAT_ID = '+IntToStr(frmZasedenost_N.sqlZasedenost_NOBRAT_ID.AsInteger)+
                    ' and INVERTI.PROSTOR_ID = 0' +
                    ' and INVERTI.DATUM >= '+FormatSQLDate(DatumOd) +
                    ' and INVERTI.DATUM <= '+FormatSQLDate(DatumDo) +
                    ' and INVERTI.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID ' +
                    ' and TIP_PROSTOR.KATEGORIJA_ID = '+IntToStr(frmZasedenost_N.sqlZasedenost_NKATEGORIJA_ID.AsInteger), 'dbRecepc');
      if not dmSQL.Prazno then
        Kapaciteta := dmSQL.SQL.FieldByName('Kapaciteta').AsInteger;
    except
    end;

    {Kapaciteta := Kapaciteta * ABS(Trunc(DatumDo) - Trunc(DatumOd) + 1);}

    SkupKat_Lezisca.Caption := IntToStr(Kapaciteta);
  end;
end;

procedure TQRZasedenost_noci.SkupKat_NocitvePrint(sender: TObject;
  var Value: String);
begin
  Nocitve := Trunc(SkupKat_Nocitve.Value.dblResult);
end;

procedure TQRZasedenost_noci.SkupKat_PopDniPrint(sender: TObject;
  var Value: String);
var
  PovpDni : double;
begin
  Prijave := Trunc(SkupKat_prijave.Value.dblResult);
  if Prijave <> 0 then
    PovpDni := Nocitve / Prijave
  else
    PovpDni := 0;

  Value := FormatFloat('####0.00',PovpDni);
end;

procedure TQRZasedenost_noci.SkupajKategorijaAfterPrint(
  Sender: TQRCustomBand; BandPrinted: Boolean);
begin
  SkupKat_prijave.Reset;
end;

procedure TQRZasedenost_noci.SkupObr_NocitvePrint(sender: TObject;
  var Value: String);
begin
  Nocitve := Trunc(SkupObr_Nocitve.Value.dblResult);
end;

procedure TQRZasedenost_noci.SkupajObratAfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
  SkupObr_prijave.Reset;
end;

procedure TQRZasedenost_noci.SkupajObratBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  with dmObracun do begin
    Kapaciteta := 0;

    try
      dmSQL.Query('select sum(KAPACITETA*KAPACITETA_L) as Kapaciteta from INVERTI ' +
                  ' where OBRAT_ID = '+IntToStr(frmZasedenost_N.sqlZasedenost_NOBRAT_ID.AsInteger)+
                    ' and PROSTOR_ID = 0' +
                    ' and DATUM >= '+FormatSQLDate(DatumOd) +
                    ' and DATUM <= '+FormatSQLDate(DatumDo), 'dbRecepc');
      if not dmSQL.Prazno then
        Kapaciteta := dmSQL.SQL.FieldByName('Kapaciteta').AsInteger;
    except
    end;

    {Kapaciteta := Kapaciteta * ABS(Trunc(DatumDo) - Trunc(DatumOd) + 1);}

    SkupObr_Lezisca.Caption := IntToStr(Kapaciteta);
  end;
end;

procedure TQRZasedenost_noci.SkupObr_PopDniPrint(sender: TObject;
  var Value: String);
var
  PovpDni : double;
begin
  Prijave := Trunc(SkupObr_prijave.Value.dblResult);
  if Prijave <> 0 then
    PovpDni := Nocitve / Prijave
  else
    PovpDni := 0;

  Value := FormatFloat('####0.00',PovpDni);
end;

end.
