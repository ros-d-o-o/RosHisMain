unit FormQR_GibanjeZased;

// QuickReport simple list 
// - Connect a datasource to the QuickReport component
// - Put QRDBText components on the Detail band

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, quickrpt, Qrctrls, QRExport, QRPDFFilt;

type
  TQRGibanjeZased = class(TForm)
    QuickReport: TQuickRep;
    PageHeader: TQRBand;
    Detail: TQRBand;
    PageNumber: TQRSysData;
    PageFooter: TQRBand;
    QRDateTime: TQRSysData;
    PoljeOpis: TQRDBText;
    Datum_odh: TQRDBText;
    Konc_obrok: TQRDBText;
    Naslov: TQRLabel;
    QRShape1: TQRShape;
    QRLabel2: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel3: TQRLabel;
    Datum_od: TQRLabel;
    QRLabel9: TQRLabel;
    Naziv_obrate: TQRLabel;
    Datum_do: TQRLabel;
    QRLabel12: TQRLabel;
    Group_datum: TQRGroup;
    ImeGosta: TQRDBText;
    SkupDatum: TQRBand;
    QRExpr3: TQRExpr;
    QRShape2: TQRShape;
    QRShape3: TQRShape;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRLabel1: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRExpr4: TQRExpr;
    QRExpr5: TQRExpr;
    QRExpr6: TQRExpr;
    QRExpr7: TQRExpr;
    QRExpr8: TQRExpr;
    QRExpr9: TQRExpr;
    QRExpr10: TQRExpr;
    QRBand1: TQRBand;
    QRExpr11: TQRExpr;
    QRLabel17: TQRLabel;
    QRExpr12: TQRExpr;
    QRDBText9: TQRDBText;
    QRLabel18: TQRLabel;
    QRExpr13: TQRExpr;
    QRDBText10: TQRDBText;
    QRLabel19: TQRLabel;
    QRExpr14: TQRExpr;
    QRDBText11: TQRDBText;
    QRDBText12: TQRDBText;
    QRLabel20: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel23: TQRLabel;
    QRDBText13: TQRDBText;
    QRLabel24: TQRLabel;
    QRExpr15: TQRExpr;
    QRExpr16: TQRExpr;
    QRExpr17: TQRExpr;
    QRExpr18: TQRExpr;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    procedure Naziv_obratePrint(sender: TObject; var Value: string);
    procedure Datum_odPrint(sender: TObject; var Value: string);
    procedure Datum_doPrint(sender: TObject; var Value: String);
    procedure QRBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure SkupDatumBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  QRGibanjeZased: TQRGibanjeZased;

  procedure TiskajGibanjeZasedenosti;

implementation

uses DataListe, FormGibanjeZased, Global_params, DataSQL, AppGlob,
  UnitPrevod;

{$R *.DFM}

procedure TiskajGibanjeZasedenosti;
begin
  with QRGibanjeZased do begin

    case frmGibanjeZased.rgOblika.ItemIndex of
      1 :  begin
             Group_datum.Enabled := true;
             SkupDatum.Enabled := true;
             PoljeOpis.DataField := 'OZNAKA';
           end;
      2 :  begin
             Group_datum.Enabled := true;
             SkupDatum.Enabled := true;
             PoljeOpis.DataField := 'NazivKategor';
           end;
      3 :  begin
             Group_datum.Enabled := true;
             SkupDatum.Enabled := true;
             PoljeOpis.DataField := 'NazivTipProst';
           end;
      4 :  begin
             Group_datum.Enabled := true;
             SkupDatum.Enabled := true;
             PoljeOpis.DataField := 'NazivTipGost';
           end;
      5 :  begin
             Group_datum.Enabled := true;
             SkupDatum.Enabled := true;
             PoljeOpis.DataField := 'NazivTipProg';
           end;
      6 :  begin
             Group_datum.Enabled := true;
             SkupDatum.Enabled := true;
             PoljeOpis.DataField := 'NazivProdKanal';
           end;
      7 :  begin
             Group_datum.Enabled := true;
             SkupDatum.Enabled := true;
             PoljeOpis.DataField := 'REGIJA';
           end;
      else begin
             Group_datum.Enabled := false;
             SkupDatum.Enabled := false;
             PoljeOpis.DataField := 'DATUM';
           end;
    end;

    QRDBText11.Enabled := frmGibanjeZased.rgOblika.ItemIndex in [0,2,3];
    QRDBText12.Enabled := frmGibanjeZased.rgOblika.ItemIndex in [0,2,3];

    if frmGibanjeZased.cbSum.Checked then begin
      Group_datum.Enabled := false;
      PoljeOpis.Enabled := frmGibanjeZased.rgOblika.ItemIndex <> 0;
      QRLabel2.Enabled := false;
      QRLabel1.Enabled := false;
      QRLabel7.Enabled := false;
      QRLabel10.Enabled := false;
      Datum_odh.Enabled := false;
      QRDBText1.Enabled := false;
      QRDBText4.Enabled := false;
      QRDBText6.Enabled := false;
//      QRDBText11.Enabled := false;
//      QRDBText12.Enabled := false;

      QRExpr3.Enabled := false;
      QRExpr2.Enabled := false;
//      QRLabel20.Enabled := frmGibanjeZased.rgOblika.ItemIndex in [0,2,3];
      QRExpr6.Enabled := false;
      QRExpr8.Enabled := false;
//      QRLabel21.Enabled := frmGibanjeZased.rgOblika.ItemIndex in [0,2,3];

      QRLabel6.Caption := PrevedenTekst('Prodanih sob');
      QRLabel13.Caption := PrevedenTekst('Noèitev');
    end;

    if not (frmGibanjeZased.cbZakup.Checked AND (frmGibanjeZased.rgOblika.ItemIndex in [0,1,2,3])) then begin
      QRLabel18.Enabled := false;
      QRDBText9.Enabled := false;
      QRExpr13.Enabled := false;

      QRLabel19.Enabled := false;
      QRDBText10.Enabled := false;
      QRExpr14.Enabled := false;

      QRLabel5.Left := QRLabel2.Left + 40;
      Konc_obrok.Left := Datum_odh.Left + 40;
      QRExpr1.Left := QRExpr3.Left + 40;

      QRLabel1.Left := QRLabel2.Left + 80;
      QRDBText1.Left := Datum_odh.Left + 80;
      QRExpr2.Left := QRExpr3.Left + 80;

      QRLabel4.Left := QRLabel2.Left + 120;
      QRDBText2.Left := Datum_odh.Left + 120;
      QRExpr4.Left := QRExpr3.Left + 120;
      QRExpr17.Left := QRExpr3.Left + 120;


      QRLabel8.Left := QRLabel7.Left + 40;
      QRDBText5.Left := QRDBText4.Left + 40;
      QRExpr7.Left := QRExpr6.Left + 40;

      QRLabel10.Left := QRLabel7.Left + 80;
      QRDBText6.Left := QRDBText4.Left + 80;
      QRExpr8.Left := QRExpr6.Left + 80;

      QRLabel11.Left := QRLabel7.Left + 120;
      QRDBText7.Left := QRDBText4.Left + 120;
      QRExpr9.Left := QRExpr6.Left + 120;
      QRExpr18.Left := QRExpr6.Left + 120;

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

procedure TQRGibanjeZased.Naziv_obratePrint(sender: TObject; var Value: string);
begin
  with dmListe do
    Value := NazivObrata(frmGibanjeZased.IzbraniObrat);
end;

procedure TQRGibanjeZased.Datum_odPrint(sender: TObject; var Value: string);
begin
  with dmListe do
    Value := DateToStr(DatumOd);
end;

procedure TQRGibanjeZased.Datum_doPrint(sender: TObject;
  var Value: String);
begin
  with dmListe do
    Value := DateToStr(DatumDo);
end;

procedure TQRGibanjeZased.QRBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
var
  K_Sob,K_Oseb : LongInt;
  Proc_Oseb,Proc_Sob : Double;
begin
  with dmListe do begin
    try
      if (frmGibanjeZased.rgOblika.ItemIndex = 2) and (frmGibanjeZased.OmejiSif <> 0) then
        dmSQL.Query('select sum(inverti.KAPACITETA) as KAP_SOB, sum(inverti.KAPACITETA*inverti.KAPACITETA_L) as KAP_OSEB '+
                    'from inverti, tip_prostor '+
                    'where inverti.TIP_PROSTOR_ID = tip_prostor.TIP_PROSTOR_ID '+
                     ' and tip_prostor.KATEGORIJA_ID = '+IntToStr(frmGibanjeZased.OmejiSif)+
                     ' and inverti.PROSTOR_ID=0 '+
                     ' and inverti.OBRAT_ID = '+IntToStr(frmGibanjeZased.IzbraniObrat)+
                     ' and inverti.DATUM >= '+FormatSQLDate(DatumOd)+
                     ' and inverti.DATUM <= '+FormatSQLDate(DatumDo), 'dbRecepc')
      else if (frmGibanjeZased.rgOblika.ItemIndex = 3) and (frmGibanjeZased.OmejiSif <> 0) then
        dmSQL.Query('select sum(KAPACITETA) as KAP_SOB, sum(KAPACITETA*KAPACITETA_L) as KAP_OSEB '+
                    'from inverti '+
                    'where PROSTOR_ID=0 '+
                     ' and OBRAT_ID = '+IntToStr(frmGibanjeZased.IzbraniObrat)+
                     ' and TIP_PROSTOR_ID = '+IntToStr(frmGibanjeZased.OmejiSif)+
                     ' and DATUM >= '+FormatSQLDate(DatumOd)+
                     ' and DATUM <= '+FormatSQLDate(DatumDo), 'dbRecepc')
      else
        dmSQL.Query('select sum(KAPACITETA) as KAP_SOB, sum(KAPACITETA*KAPACITETA_L) as KAP_OSEB '+
                    'from inverti '+
                    'where PROSTOR_ID=0 '+
                     ' and OBRAT_ID = '+IntToStr(frmGibanjeZased.IzbraniObrat)+
                     ' and DATUM >= '+FormatSQLDate(DatumOd)+
                     ' and DATUM <= '+FormatSQLDate(DatumDo), 'dbRecepc');

      if not dmSQL.Prazno then begin
        K_Sob := dmSQL.SQL.FieldByName('KAP_SOB').AsInteger;
        K_Oseb := dmSQL.SQL.FieldByName('KAP_OSEB').AsInteger;
      end;
    except
    end;

    if K_Sob <> 0 then
      Proc_Sob := QRExpr12.Value.intResult * 100 / K_Sob;
    if K_Oseb <> 0 then
      Proc_Oseb := QRExpr11.Value.intResult * 100 / K_Oseb;

    QRLabel22.Caption := FormatFloat('####0',Proc_Sob) + ' %';
    QRLabel23.Caption := FormatFloat('####0',Proc_Oseb) + ' %';
  end;
end;

procedure TQRGibanjeZased.SkupDatumBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
var
  K_Sob,K_Oseb : LongInt;
  Proc_Oseb,Proc_Sob : Double;
  OdD, DoD : TDateTime;
begin
  with dmListe do begin
    try

      if frmGibanjeZased.cbSum.Checked then begin
        OdD := DatumOd;
        DoD := DatumDo;
      end
      else begin
        OdD := frmGibanjeZased.sqlGibZasedDATUM.AsDateTime;
        DoD := frmGibanjeZased.sqlGibZasedDATUM.AsDateTime;
      end;

      if (frmGibanjeZased.rgOblika.ItemIndex = 2) and (frmGibanjeZased.OmejiSif <> 0) then
        dmSQL.Query('select sum(inverti.KAPACITETA) as KAP_SOB, sum(inverti.KAPACITETA*inverti.KAPACITETA_L) as KAP_OSEB '+
                    'from inverti, tip_prostor '+
                    'where inverti.TIP_PROSTOR_ID = tip_prostor.TIP_PROSTOR_ID '+
                     ' and tip_prostor.KATEGORIJA_ID = '+IntToStr(frmGibanjeZased.OmejiSif)+
                     ' and inverti.PROSTOR_ID=0 '+
                     ' and inverti.OBRAT_ID = '+IntToStr(frmGibanjeZased.IzbraniObrat)+
                     ' and inverti.DATUM >= '+FormatSQLDate(OdD)+
                     ' and inverti.DATUM <= '+FormatSQLDate(DoD), 'dbRecepc')
      else if (frmGibanjeZased.rgOblika.ItemIndex = 3) and (frmGibanjeZased.OmejiSif <> 0) then
        dmSQL.Query('select sum(KAPACITETA) as KAP_SOB, sum(KAPACITETA*KAPACITETA_L) as KAP_OSEB '+
                    'from inverti '+
                    'where PROSTOR_ID=0 '+
                     ' and OBRAT_ID = '+IntToStr(frmGibanjeZased.IzbraniObrat)+
                     ' and TIP_PROSTOR_ID = '+IntToStr(frmGibanjeZased.OmejiSif)+
                     ' and DATUM >= '+FormatSQLDate(OdD)+
                     ' and DATUM <= '+FormatSQLDate(DoD), 'dbRecepc')
      else
        dmSQL.Query('select sum(KAPACITETA) as KAP_SOB, sum(KAPACITETA*KAPACITETA_L) as KAP_OSEB '+
                    'from inverti '+
                    'where PROSTOR_ID=0 '+
                     ' and OBRAT_ID = '+IntToStr(frmGibanjeZased.IzbraniObrat)+
                     ' and DATUM >= '+FormatSQLDate(OdD)+
                     ' and DATUM <= '+FormatSQLDate(DoD), 'dbRecepc');


      if not dmSQL.Prazno then begin
        K_Sob := dmSQL.SQL.FieldByName('KAP_SOB').AsInteger;
        K_Oseb := dmSQL.SQL.FieldByName('KAP_OSEB').AsInteger;
      end;
    except
    end;

    if K_Sob <> 0 then
      Proc_Sob := QRExpr5.Value.intResult * 100 / K_Sob;
    if K_Oseb <> 0 then
      Proc_Oseb := QRExpr10.Value.intResult * 100 / K_Oseb;

    QRLabel20.Caption := FormatFloat('####0',Proc_Sob) + ' %';
    QRLabel21.Caption := FormatFloat('####0',Proc_Oseb) + ' %';
  end;
end;

end.
