unit FormQR_Prom_kreditor;

interface

uses
  Windows, Variants, SysUtils, Messages, Classes, Graphics, Controls, StdCtrls, 
  ExtCtrls, Forms, Quickrpt, QRCtrls, Db, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, QRExport, QRPDFFilt;

type
  TQR_Prom_kreditor = class(TQuickRep)
    PageFooterBand1: TQRBand;
    QRDateTime: TQRSysData;
    PageHeaderBand1: TQRBand;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRShape1: TQRShape;
    QRLabel3: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel8: TQRLabel;
    DatumOd: TQRLabel;
    QRLabel13: TQRLabel;
    DatumDo: TQRLabel;
    GroupPartner: TQRGroup;
    SkupPartner: TQRBand;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    K_Gostov: TQRExpr;
    K_Nocitev: TQRExpr;
    K_BRUTO: TQRExpr;
    QRBand1: TQRBand;
    QRLabel7: TQRLabel;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRExpr3: TQRExpr;
    sqlStorRacun: TFDQuery;
    sqlStorRacunVRSTA_STORITVE: TFloatField;
    sqlStorRacunSTORITEV_ID: TFloatField;
    sqlStorRacunNAZIV: TStringField;
    sqlStorRacunKOLICINA: TFloatField;
    sqlStorRacunCena_sit: TFloatField;
    sqlStorRacunVREDNOST: TFloatField;
    QRDBText10: TQRDBText;
    QRDBText11: TQRDBText;
    SubDetail_stor: TQRSubDetail;
    Storitev: TQRDBText;
    Kolicina: TQRDBText;
    Cena: TQRDBText;
    Vrednost: TQRDBText;
    NogaStoritev: TQRBand;
    Skupaj: TQRLabel;
    SkupStor: TQRExpr;
    dsProm_kred: TDataSource;
    GlavaStor: TQRBand;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRExpr5: TQRExpr;
    QRExpr6: TQRExpr;
    QRExpr7: TQRExpr;
    QRExpr11: TQRExpr;
    QRExpr4: TQRExpr;
    QRExpr8: TQRExpr;
    QRExpr9: TQRExpr;
    QRExpr10: TQRExpr;
    QRShape2: TQRShape;
    QRShape3: TQRShape;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel18: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabel24: TQRLabel;
    SubDetail_racun: TQRSubDetail;
    QRDBText7: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText12: TQRDBText;
    QRDBText13: TQRDBText;
    QRDBText14: TQRDBText;
    SubDetail_SumStor: TQRSubDetail;
    QRDBText15: TQRDBText;
    QRDBText16: TQRDBText;
    QRDBText17: TQRDBText;
    QRDBText18: TQRDBText;
    NogaSumStor: TQRBand;
    GlavaSumStor: TQRBand;
    QRLabel25: TQRLabel;
    QRLabel26: TQRLabel;
    QRLabel27: TQRLabel;
    QRLabel28: TQRLabel;
    QRLabel29: TQRLabel;
    sqlSumStor: TFDQuery;
    sqlSumStorVRSTA_STORITVE: TFloatField;
    sqlSumStorSTORITEV_ID: TFloatField;
    sqlSumStorNAZIV: TStringField;
    sqlSumStorKOLICINA: TFloatField;
    sqlSumStorVREDNOST: TFloatField;
    sqlSumStorCena_sit: TFloatField;
    QRLabel30: TQRLabel;
    QRMemo1: TQRMemo;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    procedure DatumOdPrint(sender: TObject; var Value: String);
    procedure DatumDoPrint(sender: TObject; var Value: String);
    procedure GroupPartnerBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure DetailBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure sqlStorRacunCalcFields(DataSet: TDataSet);
    procedure QR_Prom_kreditorBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure SkupPartnerBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRDBText14Print(sender: TObject; var Value: String);
    procedure QR_Prom_kreditorNeedData(Sender: TObject;
      var MoreData: Boolean);
    procedure sqlSumStorCalcFields(DataSet: TDataSet);
    procedure NogaSumStorAfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure QRDBText18Print(sender: TObject; var Value: String);
    procedure QRLabel30Print(sender: TObject; var Value: String);
  private
    ID_oper,PrintOpomba : byte;
    FPrvic,PrintSumStor : Boolean;
    SumStor : Double;
  public

  end;

var
  QR_Prom_kreditor: TQR_Prom_kreditor;

  procedure TiskajPrometKreditorjev(ID,Opom : byte);


implementation

uses
  FormProm_kreditor, DataObracun, Global_params, UnitKonvertSQL, DataSQL, 
  AppGlob, UnitPrevod;


{$R *.DFM}

procedure TiskajPrometKreditorjev(ID,Opom : byte);
begin
  with QR_Prom_kreditor do begin
    ID_oper := ID;
    PrintOpomba := Opom;

    if frmProm_kreditor.ID_oper=1 then
      Naslov.Caption := PrevedenTekst('PROMET KREDITORJEV - PO PLAÈNIKIH')
    else
      Naslov.Caption := PrevedenTekst('PROMET KREDITORJEV - PO SKUPINAH');


    if Recepcija_prm='HIT' then begin
      QRLabel24.Caption := PrevedenTekst('Neto noèitve');
      QRExpr11.Expression := 'SUM(sqlProm_kred.Prom_H-sqlProm_kred.Popust)';
      QRExpr10.Expression := 'SUM(sqlProm_kred.Prom_H-sqlProm_kred.Popust)';
    end;

    if OutputBin_Izp_prm <> 0 then
      QR_Prom_kreditor.PrinterSettings.OutputBin :=  PodajOutputBin(OutputBin_Izp_prm);

    try
      Preview;

    except
      QRPrinter.Free;
      QRPrinter := nil;
    end;
  end;
end;

procedure TQR_Prom_kreditor.DatumOdPrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    Value := DateToStr(DatumOd);
end;

procedure TQR_Prom_kreditor.DatumDoPrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    Value := DateToStr(DatumDo);
end;

procedure TQR_Prom_kreditor.GroupPartnerBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
var
  Stavek, racuni_str : string;
begin
  PrintBand := ID_oper >= 1;
  PrintSumStor := false;


  if ID_oper = 1 then begin
    racuni_str := '-1';

    if frmProm_kreditor.ID_oper=1 then
      dmSQL.Query('select distinct RACUNI_PLACILA.RACUN_ID '+
                  'from RACUNI_PLACILA '+
                  'where RACUNI_PLACILA.PARTNER_ID = ' + IntToStr(frmProm_kreditor.sqlProm_kredPARTNER_ID.AsInteger) +
                   ' and RACUNI_PLACILA.DATUM_PLAC >= ' + FormatSQLDate(dmObracun.DatumOd) +
                   ' and RACUNI_PLACILA.DATUM_PLAC <= ' + FormatSQLDate(dmObracun.DatumDo+1) +
                   ' and RACUNI_PLACILA.OBRAT_ID >= ' + IntToStr(frmProm_kreditor.OdObrat) +
                   ' and RACUNI_PLACILA.OBRAT_ID <= ' + IntToStr(frmProm_kreditor.DoObrat) +
                   ' and RACUNI_PLACILA.STATUS <> 3 ', 'dbRecepc')
    else
      dmSQL.Query('select distinct RACUNI.RACUN_ID '+
                  'from RACUNI '+
                  'where RACUNI.SKUPINA_ID = ' + IntToStr(frmProm_kreditor.sqlProm_kredPARTNER_ID.AsInteger) +
                   ' and RACUNI.DATUM_RACUNA >= ' + FormatSQLDate(dmObracun.DatumOd) +
                   ' and RACUNI.DATUM_RACUNA <= ' + FormatSQLDate(dmObracun.DatumDo+1) +
                   ' and RACUNI.OBRAT_ID >= ' + IntToStr(frmProm_kreditor.OdObrat) +
                   ' and RACUNI.OBRAT_ID <= ' + IntToStr(frmProm_kreditor.DoObrat) +
                   ' and RACUNI.STATUS <> 3 ', 'dbRecepc');

    while not dmSQL.SQL.EOF do begin

      racuni_str := racuni_str + ',' + IntToStr(dmSQL.SQL.FieldByName('RACUN_ID').AsInteger);

      dmSQL.SQL.Next;
    end;


    Stavek := '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,STORITEV.NAZIV, '+
                     ' sum(RACUN_STORITVE.KOLICINA) as Kolicina, '+
                     ' sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Vrednost '+
              ' from RACUN_STORITVE,STORITEV '+
              ' where RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE(+) and '+
                    ' RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID(+) and '+
                    ' RACUN_STORITVE.STATUS<>3 and '+
                    ' RACUN_STORITVE.RACUN_ID in ('+racuni_str+') and  '+
                    ' RACUN_STORITVE.VRSTA_STORITVE=3 '+
              ' group by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID, '+
                       ' STORITEV.NAZIV,RACUN_STORITVE.CENA_SIT) '+
             ' union '+
             ' (select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,STORITEV.NAZIV, '+
                     ' sum(RACUN_STORITVE.KOLICINA) as Kolicina, '+
                     ' sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Vrednost '+
              ' from RACUN_STORITVE,STORITEV '+
              ' where RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE(+) and '+
                    ' RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID(+) and '+
                    ' RACUN_STORITVE.STATUS<>3 and '+
                    ' RACUN_STORITVE.RACUN_ID in ('+racuni_str+') and '+
                    ' RACUN_STORITVE.VRSTA_STORITVE<>3 '+
              ' group by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID, '+
                       ' STORITEV.NAZIV)';

    sqlSumStor.Close;
    sqlSumStor.SQL.Text := KonvertSQL.Prevedi_SQL(Stavek);
    sqlSumStor.Open;

    SumStor := 0;
  end;
end;

procedure TQR_Prom_kreditor.DetailBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
//  PrintBand := ID_oper = 2;
  SubDetail_racun.Enabled := ID_oper = 2;
  SubDetail_stor.Enabled := ID_oper = 2;
  NogaStoritev.Enabled := ID_oper = 2;
  GlavaStor.Enabled := ID_oper = 2;

  SubDetail_SumStor.Enabled := (not PrintSumStor) AND (ID_oper = 1);
  GlavaSumStor.Enabled := (not PrintSumStor) AND (ID_oper = 1);
  NogaSumStor.Enabled := (not PrintSumStor) AND (ID_oper = 1);
end;

procedure TQR_Prom_kreditor.sqlStorRacunCalcFields(DataSet: TDataSet);
begin
  if sqlStorRacunKOLICINA.AsFloat<>0 then
    sqlStorRacun['Cena_sit'] := sqlStorRacunVREDNOST.AsFloat /
                                sqlStorRacunKOLICINA.AsFloat
  else
    sqlStorRacun['Cena_sit'] := 0;
end;

procedure TQR_Prom_kreditor.sqlSumStorCalcFields(DataSet: TDataSet);
begin
  if sqlSumStorKOLICINA.AsFloat<>0 then
    sqlSumStor['Cena_sit'] := sqlSumStorVREDNOST.AsFloat /
                              sqlSumStorKOLICINA.AsFloat
  else
    sqlSumStor['Cena_sit'] := 0;
end;


procedure TQR_Prom_kreditor.QR_Prom_kreditorBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  FPrvic := true;

  if ID_oper = 2 then begin
    sqlStorRacun.SQL.Text := KonvertSQL.Prevedi_SQL(sqlStorRacun.SQL.Text);
    sqlStorRacun.Open;
  end;

  QRLabel1.Enabled := ID_oper <> 2;
  QRLabel2.Enabled := ID_oper <> 2;
  QRLabel10.Enabled := ID_oper = 2;

  QRDBText8.Enabled := ID_oper = 0;
  QRDBText9.Enabled := ID_oper = 0;
  QRLabel11.Enabled := ID_oper >= 1;

  if ID_oper >= 1 then
    SkupPartner.Height := 40
  else
    SkupPartner.Height := 24;
end;

procedure TQR_Prom_kreditor.SkupPartnerBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  if Recepcija_prm = 'HIT' then begin
    if QRExpr6.Value.dblResult <> 0 then
      QRLabel16.Caption := FormatFloat('##,###,##0.00',(QRExpr5.Value.dblResult * 100 /
                                                        (QRExpr6.Value.dblResult)))
    else
      QRLabel16.Caption := '0';
  end
  else begin
    if QRExpr6.Value.dblResult + QRExpr7.Value.dblResult <> 0 then
      QRLabel16.Caption := FormatFloat('##,###,##0.00',(QRExpr5.Value.dblResult * 100 /
                                                        (QRExpr6.Value.dblResult + QRExpr7.Value.dblResult)))
    else
      QRLabel16.Caption := '0';
  end;

  if K_Nocitev.Value.dblResult <> 0 then
    QRLabel17.Caption := FormatFloat('##,###,##0.00',(QRExpr6.Value.dblResult + QRExpr7.Value.dblResult - QRExpr5.Value.dblResult) /
                                                     K_Nocitev.Value.dblResult)
  else
    QRLabel17.Caption := '0';


  if (PrintOpomba=2) AND (frmProm_kreditor.sqlProm_kred['OPOMBA']<>'') AND (frmProm_kreditor.sqlProm_kred['OPOMBA']<>Null) then begin
    SkupPartner.Height := 40;
    QRMemo1.Lines.Text := frmProm_kreditor.sqlProm_kred['OPOMBA'];
  end
  else begin
    QRMemo1.Lines.Text := '';
    if ID_oper >= 1 then
      SkupPartner.Height := 40
    else
      SkupPartner.Height := 24;
  end;
end;

procedure TQR_Prom_kreditor.QRBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  if Recepcija_prm = 'HIT' then begin
    if QRExpr8.Value.dblResult <> 0 then
      QRLabel18.Caption := FormatFloat('##,###,##0.00',(QRExpr4.Value.dblResult * 100 /
                                                        (QRExpr8.Value.dblResult)))
    else
      QRLabel18.Caption := '0';
  end
  else begin
    if QRExpr8.Value.dblResult + QRExpr9.Value.dblResult <> 0 then
      QRLabel18.Caption := FormatFloat('##,###,##0.00',(QRExpr4.Value.dblResult * 100 /
                                                        (QRExpr8.Value.dblResult + QRExpr9.Value.dblResult)))
    else
      QRLabel18.Caption := '0';
  end;

  if QRExpr2.Value.dblResult <> 0 then
    QRLabel19.Caption := FormatFloat('##,###,##0.00',(QRExpr8.Value.dblResult + QRExpr9.Value.dblResult - QRExpr4.Value.dblResult) /
                                                     QRExpr2.Value.dblResult)
  else
    QRLabel19.Caption := '0';
end;

procedure TQR_Prom_kreditor.QRDBText14Print(sender: TObject;
  var Value: String);
begin
  if Recepcija_prm = 'HIT' then
    Value := FormatFloat('##,###,##0.00',frmProm_kreditor.sqlProm_kredProm_H.AsFloat-
                                         frmProm_kreditor.sqlProm_kredPopust.AsFloat);
end;

procedure TQR_Prom_kreditor.QR_Prom_kreditorNeedData(Sender: TObject;
  var MoreData: Boolean);
begin
  MoreData := FPrvic;
  FPrvic := False;
end;

procedure TQR_Prom_kreditor.NogaSumStorAfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
  PrintSumStor := true;
end;

procedure TQR_Prom_kreditor.QRDBText18Print(sender: TObject;
  var Value: String);
begin
  SumStor := SumStor + sqlSumStorVREDNOST.AsFloat; 
end;

procedure TQR_Prom_kreditor.QRLabel30Print(sender: TObject;
  var Value: String);
begin
  Value := FormatFloat('##,###,##0.00',SumStor);
end;

end.
