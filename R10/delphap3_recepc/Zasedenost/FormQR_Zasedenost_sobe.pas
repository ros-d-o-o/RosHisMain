unit FormQR_Zasedenost_sobe;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, StdCtrls, ExtCtrls, quickrpt, Qrctrls;

type
  TQRZasedenost_sobe = class(TForm)
    PageHeader: TQRBand;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
    QRShape1: TQRShape;
    QRLabel2: TQRLabel;
    QRLabel5: TQRLabel;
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
    Skup_Sobe: TQRLabel;
    QRLabel3: TQRLabel;
    QRShape2: TQRShape;
    QuickReport: TQuickRep;
    QRDBText1: TQRDBText;
    GroupObrat: TQRGroup;
    SkupajKategorija: TQRBand;
    QRLabel6: TQRLabel;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    SkupKat_Prodane: TQRExpr;
    Skup_Prodane: TQRExpr;
    SkupKat_Sobe: TQRLabel;
    SkupKat_Proste: TQRLabel;
    SkupKat_Proc: TQRLabel;
    Skup_proste: TQRLabel;
    Skup_procent: TQRLabel;
    GroupKategorija: TQRGroup;
    QRDBText7: TQRDBText;
    SkupajObrat: TQRBand;
    QRLabel7: TQRLabel;
    SkupObr_Sobe: TQRLabel;
    SkupObr_Prodane: TQRExpr;
    QRLabel12: TQRLabel;
    QRLabel14: TQRLabel;
    procedure DatumOdPrint(sender: TObject; var Value: string);
    procedure DatumDoPrint(sender: TObject; var Value: string);
    procedure Naziv_obratePrint(sender: TObject; var Value: string);
    procedure QRBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure Skup_ProdanePrint(sender: TObject; var Value: String);
    procedure Skup_ProstePrint(sender: TObject; var Value: String);
    procedure Skup_ProcPrint(sender: TObject; var Value: String);
    procedure SkupajKategorijaBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure SkupKat_ProdanePrint(sender: TObject; var Value: String);
    procedure SkupajObratBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure SkupObr_ProdanePrint(sender: TObject; var Value: String);
  private
    { Private declarations }
    Kapaciteta,Prodane : LongInt;
  public
    { Public declarations }
  end;

var
  QRZasedenost_sobe: TQRZasedenost_sobe;

  procedure TiskajZasedenost_sobe;

implementation

uses DataZased, FormZasedenost_sobe, DataSQL, AppGlob, Global_params;

{$R *.DFM}

procedure TiskajZasedenost_sobe;
begin
  with QRZasedenost_sobe do begin

    if frmZasedenost_S.cbVsiObrati.Checked then begin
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

procedure TQRZasedenost_sobe.DatumOdPrint(sender: TObject;
  var Value: string);
begin
  with dmZased do
    Value := DateToStr(DatumOd);
end;

procedure TQRZasedenost_sobe.DatumDoPrint(sender: TObject;
  var Value: string);
begin
  with dmZased do
    Value := DateToStr(DatumDo);
end;

procedure TQRZasedenost_sobe.Naziv_obratePrint(sender: TObject;
  var Value: string);
begin
  with dmZased do
    if frmZasedenost_S.cbVsiObrati.Checked then
      Value := NazivObrata(OceObrat)
    else
      Value := NazivObrata(TekociObrat);
end;

procedure TQRZasedenost_sobe.QRBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  with dmZased do begin
    Kapaciteta := 0;

   { try
      if VecObratov_prm then
        dmSQL.Query('select sum(KAPACITETA) as Kapaciteta from INVERTI ' +
                    ' where PROSTOR_ID = 0' +
                      ' and DATUM = '+FormatSQLDate(DatumDo), 'dbRecepc')
      else
        dmSQL.Query('select sum(KAPACITETA) as Kapaciteta from INVERTI ' +
                    ' where OBRAT_ID = '+IntToStr(TekociObrat)+
                      ' and PROSTOR_ID = 0' +
                      ' and DATUM = '+FormatSQLDate(DatumDo), 'dbRecepc');

      if not dmSQL.Prazno then
        Kapaciteta := dmSQL.SQL.FieldByName('Kapaciteta').AsInteger;
    except
    end;

    Kapaciteta := Kapaciteta * ABS(Trunc(DatumDo) - Trunc(DatumOd) + 1);  }

    Kapaciteta := frmZasedenost_S.SkupSob;

    Skup_Sobe.Caption := IntToStr(Kapaciteta);
  end;
end;

procedure TQRZasedenost_sobe.Skup_ProdanePrint(sender: TObject;
  var Value: String);
begin
  Prodane := Trunc(Skup_Prodane.Value.dblResult);
end;

procedure TQRZasedenost_sobe.Skup_ProstePrint(sender: TObject;
  var Value: String);
begin
  Value := IntToStr(Kapaciteta - Prodane);
end;

procedure TQRZasedenost_sobe.Skup_ProcPrint(sender: TObject;
  var Value: String);
var
  Procent : double;
begin
  if Kapaciteta <> 0 then
    Procent := Prodane / Kapaciteta * 100
  else
    Procent := 0;

  Value := FormatFloat('####0.00',Procent);
end;

procedure TQRZasedenost_sobe.SkupajKategorijaBeforePrint(
  Sender: TQRCustomBand; var PrintBand: Boolean);
begin
  with dmZased do begin
    Kapaciteta := 0;

    try
      dmSQL.Query('select sum(INVERTI.KAPACITETA) as Kapaciteta from INVERTI, TIP_PROSTOR ' +
                  ' where INVERTI.OBRAT_ID = '+IntToStr(frmZasedenost_S.sqlZasedenost_SOBRAT_ID.AsInteger)+
                    ' and INVERTI.PROSTOR_ID = 0' +
                    ' and INVERTI.DATUM >= '+FormatSQLDate(DatumOd) +
                    ' and INVERTI.DATUM <= '+FormatSQLDate(DatumDo) +
                    ' and INVERTI.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID ' +
                    ' and TIP_PROSTOR.KATEGORIJA_ID = '+IntToStr(frmZasedenost_S.sqlZasedenost_SKATEGORIJA_ID.AsInteger), 'dbRecepc');
      if not dmSQL.Prazno then
        Kapaciteta := dmSQL.SQL.FieldByName('Kapaciteta').AsInteger;
    except
    end;

    {Kapaciteta := Kapaciteta * ABS(Trunc(DatumDo) - Trunc(DatumOd) + 1);}

    SkupKat_Sobe.Caption := IntToStr(Kapaciteta);
  end;
end;

procedure TQRZasedenost_sobe.SkupajObratBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  with dmZased do begin
    Kapaciteta := 0;

    try
      dmSQL.Query('select sum(KAPACITETA) as Kapaciteta from INVERTI ' +
                  ' where OBRAT_ID = '+IntToStr(frmZasedenost_S.sqlZasedenost_SOBRAT_ID.AsInteger)+
                    ' and PROSTOR_ID = 0' +
                    ' and DATUM >= '+FormatSQLDate(DatumOd) +
                    ' and DATUM <= '+FormatSQLDate(DatumDo), 'dbRecepc');
      if not dmSQL.Prazno then
        Kapaciteta := dmSQL.SQL.FieldByName('Kapaciteta').AsInteger;
    except
    end;

    {Kapaciteta := Kapaciteta * ABS(Trunc(DatumDo) - Trunc(DatumOd) + 1);}

    SkupObr_Sobe.Caption := IntToStr(Kapaciteta);
  end;
end;

procedure TQRZasedenost_sobe.SkupKat_ProdanePrint(sender: TObject;
  var Value: String);
begin
  Prodane := Trunc(SkupKat_Prodane.Value.dblResult);
end;

procedure TQRZasedenost_sobe.SkupObr_ProdanePrint(sender: TObject;
  var Value: String);
begin
  Prodane := Trunc(SkupObr_Prodane.Value.dblResult);
end;

end.
