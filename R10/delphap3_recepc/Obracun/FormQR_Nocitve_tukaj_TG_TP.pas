unit FormQR_Nocitve_tukaj_TG_TP;

interface

uses Windows,Variants, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls, QRExport, QRPDFFilt;

type
  TQR_Noc_tukaj_TG_TP = class(TQuickRep)
    DetailBand1: TQRBand;
    PageFooterBand1: TQRBand;
    QRDateTime: TQRSysData;
    PageHeaderBand1: TQRBand;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
    QRLabel2: TQRLabel;
    QRShape1: TQRShape;
    QRLabel8: TQRLabel;
    DatumOd: TQRLabel;
    QRLabel13: TQRLabel;
    DatumDo: TQRLabel;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    SkupTG: TQRBand;
    K_Gostov: TQRExpr;
    QRBand1: TQRBand;
    QRLabel7: TQRLabel;
    QRDBText1: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRExpr3: TQRExpr;
    QRDBText11: TQRDBText;
    QRLabel16: TQRLabel;
    QRShape2: TQRShape;
    QRDBText2: TQRDBText;
    QRDBText9: TQRDBText;
    SkupTP: TQRBand;
    QRLabel21: TQRLabel;
    QRExpr12: TQRExpr;
    QRExpr13: TQRExpr;
    QRExpr14: TQRExpr;
    QRExpr15: TQRExpr;
    QRExpr6: TQRExpr;
    QRExpr7: TQRExpr;
    QRExpr8: TQRExpr;
    QRExpr9: TQRExpr;
    SkupStrMesto: TQRBand;
    QRLabel1: TQRLabel;
    QRExpr18: TQRExpr;
    QRExpr19: TQRExpr;
    QRExpr20: TQRExpr;
    QRExpr21: TQRExpr;
    QRDBText10: TQRDBText;
    SkupPK: TQRBand;
    QRLabel4: TQRLabel;
    QRExpr24: TQRExpr;
    QRExpr25: TQRExpr;
    QRExpr26: TQRExpr;
    QRExpr27: TQRExpr;
    QRDBText12: TQRDBText;
    QRDBText13: TQRDBText;
    QRDBText14: TQRDBText;
    QRDBText15: TQRDBText;
    QRExpr30: TQRExpr;
    QRExpr31: TQRExpr;
    QRExpr32: TQRExpr;
    QRExpr33: TQRExpr;
    QRExpr34: TQRExpr;
    QRLabel10: TQRLabel;
    Naziv_obrate: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRExpr4: TQRExpr;
    QRExpr5: TQRExpr;
    QRExpr10: TQRExpr;
    QRExpr11: TQRExpr;
    QRExpr16: TQRExpr;
    QRExpr17: TQRExpr;
    QRExpr22: TQRExpr;
    QRExpr23: TQRExpr;
    QRExpr28: TQRExpr;
    QRExpr29: TQRExpr;
    QRDBText16: TQRDBText;
    SkupKat: TQRBand;
    QRDBText17: TQRDBText;
    QRExpr35: TQRExpr;
    QRExpr36: TQRExpr;
    QRExpr37: TQRExpr;
    QRExpr38: TQRExpr;
    QRExpr39: TQRExpr;
    QRExpr40: TQRExpr;
    QRExpr41: TQRExpr;
    QRLabel18: TQRLabel;
    QRDBText18: TQRDBText;
    QRLabel20: TQRLabel;
    QRExpr42: TQRExpr;
    QRExpr43: TQRExpr;
    QRExpr44: TQRExpr;
    QRExpr45: TQRExpr;
    QRExpr46: TQRExpr;
    QRExpr47: TQRExpr;
    QRExpr48: TQRExpr;
    QRLabel22: TQRLabel;
    QRDBText19: TQRDBText;
    QRExpr49: TQRExpr;
    QRExpr50: TQRExpr;
    QRExpr51: TQRExpr;
    QRExpr52: TQRExpr;
    QRExpr53: TQRExpr;
    GroupDestinac: TQRGroup;
    GroupObrat: TQRGroup;
    GroupTG: TQRGroup;
    GroupTP: TQRGroup;
    GroupPK: TQRGroup;
    GroupKat: TQRGroup;
    SkupDestinac: TQRBand;
    QRDBText20: TQRDBText;
    QRLabel23: TQRLabel;
    QRExpr54: TQRExpr;
    QRExpr55: TQRExpr;
    QRExpr56: TQRExpr;
    QRExpr57: TQRExpr;
    QRExpr58: TQRExpr;
    QRExpr59: TQRExpr;
    QRExpr60: TQRExpr;
    QRExpr61: TQRExpr;
    QRLabel24: TQRLabel;
    QRExpr62: TQRExpr;
    QRDBText21: TQRDBText;
    QRDBText22: TQRDBText;
    QRDBText23: TQRDBText;
    QRDBText24: TQRDBText;
    QRDBText25: TQRDBText;
    QRDBText26: TQRDBText;
    QRDBText27: TQRDBText;
    QRLabel25: TQRLabel;
    QRDBText28: TQRDBText;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    procedure DatumOdPrint(sender: TObject; var Value: String);
    procedure DatumDoPrint(sender: TObject; var Value: String);
    procedure GroupTPBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure GroupPKBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure GroupTGBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure Naziv_obratePrint(sender: TObject; var Value: String);
    procedure SkupStrMestoBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure GroupKatBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure SkupKatBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure SkupDestinacBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    function KapacitetaLezisc(Obr_1,Obr_2 : LongInt) : LongInt;
    function KapacitetaLeziscKat(Obr_1,Obr_2,Kat : LongInt) : LongInt;
  public

  end;

var
  QR_Noc_tukaj_TG_TP: TQR_Noc_tukaj_TG_TP;

  procedure TiskajNocitve_tukaj_TG_TP;


implementation

uses DataObracun, Global_params, FormNocitve_tukaj_TG_TP, DataSQL, AppGlob;


{$R *.DFM}

procedure TiskajNocitve_tukaj_TG_TP;
begin
  with QR_Noc_tukaj_TG_TP do begin

    GroupDestinac.Enabled := frmNuc_tukaj_TG_TP.cb_Dest.Checked;
    SkupDestinac.Enabled := frmNuc_tukaj_TG_TP.cb_Dest.Checked;

    GroupObrat.Enabled := frmNuc_tukaj_TG_TP.cbVsiObrati.Checked AND frmNuc_tukaj_TG_TP.cb_Obrat.Checked;
    SkupStrMesto.Enabled := frmNuc_tukaj_TG_TP.cbVsiObrati.Checked AND frmNuc_tukaj_TG_TP.cb_Obrat.Checked;

    GroupKat.Enabled := frmNuc_tukaj_TG_TP.cb_Kat.Checked;
    SkupKat.Enabled := frmNuc_tukaj_TG_TP.cb_Kat.Checked;

    GroupTG.Enabled := frmNuc_tukaj_TG_TP.cb_TG.Checked;
    SkupTG.Enabled := frmNuc_tukaj_TG_TP.cb_TG.Checked;

    GroupTP.Enabled := frmNuc_tukaj_TG_TP.cb_TP.Checked;
    SkupTP.Enabled := frmNuc_tukaj_TG_TP.cb_TP.Checked;

    GroupPK.Enabled := frmNuc_tukaj_TG_TP.cb_PK.Checked;
    SkupPK.Enabled := frmNuc_tukaj_TG_TP.cb_PK.Checked;

    DetailBand1.Enabled := frmNuc_tukaj_TG_TP.cb_Drz.Checked;

    if not DetailBand1.Enabled then begin
      SkupPK.Font.Style := [];

      QRLabel4.Enabled := DetailBand1.Enabled;
      QRDBText12.Enabled := not DetailBand1.Enabled;

      if not GroupPK.Enabled then begin
        SkupTP.Font.Style := [];

        QRLabel21.Enabled := GroupPK.Enabled;
        QRDBText13.Enabled := not GroupPK.Enabled;

        if not GroupTP.Enabled then begin
          SkupTG.Font.Style := [];

          QRLabel16.Enabled := GroupTP.Enabled;
          QRDBText14.Enabled := not GroupTP.Enabled;
        end;
      end;
    end;

    QRDBText21.Enabled := DetailBand1.Enabled;
    QRDBText22.Enabled := GroupPK.Enabled AND (not DetailBand1.Enabled);
    QRDBText23.Enabled := GroupTP.Enabled AND (not GroupPK.Enabled) AND (not DetailBand1.Enabled);
    QRDBText24.Enabled := GroupTG.Enabled AND (not GroupTP.Enabled) AND (not GroupPK.Enabled) AND (not DetailBand1.Enabled);
    QRDBText25.Enabled := GroupKat.Enabled AND (not GroupTG.Enabled) AND (not GroupTP.Enabled) AND (not GroupPK.Enabled) AND (not DetailBand1.Enabled);
    QRDBText26.Enabled := GroupObrat.Enabled AND (not GroupKat.Enabled) AND (not GroupTG.Enabled) AND (not GroupTP.Enabled) AND (not GroupPK.Enabled) AND (not DetailBand1.Enabled);
    QRDBText27.Enabled := GroupDestinac.Enabled AND (not GroupObrat.Enabled) AND (not GroupKat.Enabled) AND (not GroupTG.Enabled) AND (not GroupTP.Enabled) AND (not GroupPK.Enabled) AND (not DetailBand1.Enabled);
    QRDBText28.Enabled := (not GroupDestinac.Enabled) AND (not GroupObrat.Enabled) AND (not GroupKat.Enabled) AND (not GroupTG.Enabled) AND (not GroupTP.Enabled) AND (not GroupPK.Enabled) AND (not DetailBand1.Enabled);

    QRLabel22.Enabled := frmNuc_tukaj_TG_TP.cb_Promet.Checked;
    QRDBText19.Enabled := frmNuc_tukaj_TG_TP.cb_Promet.Checked;
    QRExpr49.Enabled := frmNuc_tukaj_TG_TP.cb_Promet.Checked;
    QRExpr50.Enabled := frmNuc_tukaj_TG_TP.cb_Promet.Checked;
    QRExpr51.Enabled := frmNuc_tukaj_TG_TP.cb_Promet.Checked;
    QRExpr52.Enabled := frmNuc_tukaj_TG_TP.cb_Promet.Checked;
    QRExpr53.Enabled := frmNuc_tukaj_TG_TP.cb_Promet.Checked;
    QRExpr48.Enabled := frmNuc_tukaj_TG_TP.cb_Promet.Checked;


    if OutputBin_Izp_prm <> 0 then
      QR_Noc_tukaj_TG_TP.PrinterSettings.OutputBin :=  PodajOutputBin(OutputBin_Izp_prm);


    try
      Preview;

    except
      QRPrinter.Free;
      QRPrinter := nil;
    end;
  end;
end;

procedure TQR_Noc_tukaj_TG_TP.DatumOdPrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    Value := DateToStr(DatumOd);
end;

procedure TQR_Noc_tukaj_TG_TP.DatumDoPrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    Value := DateToStr(DatumDo);
end;

function TQR_Noc_tukaj_TG_TP.KapacitetaLezisc(Obr_1,Obr_2 : LongInt) : LongInt;
begin
  with dmObracun do begin
    Result := 0;

    try
      dmSQL.Query('select sum(KAPACITETA*KAPACITETA_L) as Kapaciteta from INVERTI ' +
                  ' where PROSTOR_ID = 0' +
                    ' and OBRAT_ID >= ' + IntToStr(Obr_1)+
                    ' and OBRAT_ID <= ' + IntToStr(Obr_2)+
                    ' and DATUM >= '+FormatSQLDate(DatumOd) +
                    ' and DATUM <= '+FormatSQLDate(DatumDo), 'dbRecepc');

      if not dmSQL.Prazno then
        Result := dmSQL.SQL.FieldByName('Kapaciteta').AsInteger;
    except
    end;

    {Result := Result * ABS(Trunc(DatumDo) - Trunc(DatumOd) + 1);}

  end;
end;

function TQR_Noc_tukaj_TG_TP.KapacitetaLeziscKat(Obr_1,Obr_2,Kat : LongInt) : LongInt;
begin
  with dmObracun do begin
    Result := 0;

    try
      dmSQL.Query('select sum(INVERTI.KAPACITETA*INVERTI.KAPACITETA_L) as Kapaciteta from INVERTI,TIP_PROSTOR ' +
                  ' where INVERTI.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID '+
                    ' and TIP_PROSTOR.VRSTA_PROSTORA = 0 '+
	            ' and TIP_PROSTOR.KATEGORIJA_ID = ' + IntToStr(Kat)+
                    ' and INVERTI.PROSTOR_ID = 0 ' +
                    ' and INVERTI.OBRAT_ID >= ' + IntToStr(Obr_1)+
                    ' and INVERTI.OBRAT_ID <= ' + IntToStr(Obr_2)+
                    ' and INVERTI.DATUM >= '+FormatSQLDate(DatumOd) +
                    ' and INVERTI.DATUM <= '+FormatSQLDate(DatumDo), 'dbRecepc');

      if not dmSQL.Prazno then
        Result := dmSQL.SQL.FieldByName('Kapaciteta').AsInteger;
    except
    end;

    {Result := Result * ABS(Trunc(DatumDo) - Trunc(DatumOd) + 1);}

  end;
end;


procedure TQR_Noc_tukaj_TG_TP.GroupPKBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  PrintBand := DetailBand1.Enabled;
end;

procedure TQR_Noc_tukaj_TG_TP.GroupTPBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  PrintBand := DetailBand1.Enabled OR GroupPK.Enabled;
end;

procedure TQR_Noc_tukaj_TG_TP.GroupTGBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  PrintBand := DetailBand1.Enabled OR GroupPK.Enabled OR GroupTP.Enabled;
end;

procedure TQR_Noc_tukaj_TG_TP.Naziv_obratePrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    if frmNuc_tukaj_TG_TP.cbVsiObrati.Checked then
      Value := NazivObrata(OceObrat)
    else
      Value := NazivObrata(TekociObrat);
end;

procedure TQR_Noc_tukaj_TG_TP.SkupStrMestoBeforePrint(
  Sender: TQRCustomBand; var PrintBand: Boolean);
var
  SkupLezisc : LongInt;
  SkupProc : Double;
begin
  SkupLezisc := KapacitetaLezisc(dmObracun.sqlNoci_tukajTG_TPOBRAT_ID.AsInteger,dmObracun.sqlNoci_tukajTG_TPOBRAT_ID.AsInteger);

  if SkupLezisc <> 0 then begin
    if Recepcija_prm = 'PALACE' then
      SkupProc := (QRExpr21.Value.intResult {- QRExpr46.Value.dblResult} - QRExpr11.Value.intResult) / SkupLezisc * 100
    else
      SkupProc := (QRExpr21.Value.intResult {- QRExpr46.Value.dblResult}) / SkupLezisc * 100;
  end
  else
    SkupProc := 0;

  QRLabel11.Caption := FormatFloat('####0.00',SkupProc) + '%';
end;

procedure TQR_Noc_tukaj_TG_TP.SkupDestinacBeforePrint(
  Sender: TQRCustomBand; var PrintBand: Boolean);
var
  SkupLezisc, Obr1, Obr2 : LongInt;
  SkupProc : Double;
begin
  Obr1 := frmNuc_tukaj_TG_TP.OdObrata;
  Obr2 := frmNuc_tukaj_TG_TP.DoObrata;

  try
    dmSQL.Query('select STRM_ID_OD, STRM_ID_DO from DESTINACIJE where DESTINACIJA_ID=' + IntToStr(dmObracun.sqlNoci_tukajTG_TPDESTINACIJA_ID.AsInteger), 'dbRecepc');

    if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('STRM_ID_OD').AsInteger<>0) AND
                              (dmSQL.SQL.FieldByName('STRM_ID_DO').AsInteger<>0) then begin
      Obr1 := dmSQL.SQL.FieldByName('STRM_ID_OD').AsInteger;
      Obr2 := dmSQL.SQL.FieldByName('STRM_ID_DO').AsInteger;
    end;
  except
  end;


  SkupLezisc := KapacitetaLezisc(Obr1, Obr2);

  if SkupLezisc <> 0 then begin
    if Recepcija_prm = 'PALACE' then
      SkupProc := (QRExpr61.Value.intResult - QRExpr58.Value.intResult) / SkupLezisc * 100
    else
      SkupProc := (QRExpr61.Value.intResult ) / SkupLezisc * 100;
  end
  else
    SkupProc := 0;

  QRLabel24.Caption := FormatFloat('####0.00',SkupProc) + '%';
end;

procedure TQR_Noc_tukaj_TG_TP.QRBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
var
  SkupLezisc : LongInt;
  SkupProc : Double;
begin
  SkupLezisc := KapacitetaLezisc(frmNuc_tukaj_TG_TP.OdObrata,frmNuc_tukaj_TG_TP.DoObrata);

  if SkupLezisc <> 0 then  begin
    if Recepcija_prm = 'PALACE' then
      SkupProc := (QRExpr9.Value.intResult {- QRExpr47.Value.dblResult} - QRExpr16.Value.intResult) / SkupLezisc * 100
    else
      SkupProc := (QRExpr9.Value.intResult {- QRExpr47.Value.dblResult}) / SkupLezisc * 100;
  end
  else
    SkupProc := 0;

  QRLabel12.Caption := FormatFloat('####0.00',SkupProc) + '%';
end;

procedure TQR_Noc_tukaj_TG_TP.GroupKatBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  PrintBand := DetailBand1.Enabled OR GroupTG.Enabled OR GroupPK.Enabled OR GroupTP.Enabled;
end;

procedure TQR_Noc_tukaj_TG_TP.SkupKatBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
var
  SkupLezisc, Obr1, Obr2 : LongInt;
  SkupProc : Double;
begin
  if frmNuc_tukaj_TG_TP.cb_Obrat.Checked then begin
    Obr1 := dmObracun.sqlNoci_tukajTG_TPOBRAT_ID.AsInteger;
    Obr2 := dmObracun.sqlNoci_tukajTG_TPOBRAT_ID.AsInteger;
  end
  else begin
    Obr1 := frmNuc_tukaj_TG_TP.OdObrata;
    Obr2 := frmNuc_tukaj_TG_TP.DoObrata;
  end;

  SkupLezisc := KapacitetaLeziscKat(Obr1,Obr2, dmObracun.sqlNoci_tukajTG_TPKATEGORIJA_ID.AsInteger);

  if SkupLezisc <> 0 then begin
    if Recepcija_prm = 'PALACE' then
      SkupProc := (QRExpr41.Value.intResult {- QRExpr45.Value.dblResult} - QRExpr38.Value.intResult) / SkupLezisc * 100
    else
      SkupProc := (QRExpr41.Value.intResult {- QRExpr45.Value.dblResult}) / SkupLezisc * 100;
  end
  else
    SkupProc := 0;

  QRLabel18.Caption := FormatFloat('####0.00',SkupProc) + '%';
end;

end.
