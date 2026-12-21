unit FormQR_Promet_osebje;

interface

uses
  Windows, Variants, SysUtils, Messages, Classes, Graphics, Controls, StdCtrls, 
  ExtCtrls, Forms, Quickrpt, QRCtrls, Db, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, QRExport, QRPDFFilt;

type
  TQR_Promet_osebje = class(TQuickRep)
    Detail_oseba: TQRBand;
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
    QRLabel17: TQRLabel;
    QRLabel5: TQRLabel;
    QRDBText7: TQRDBText;
    QRLabel4: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabel24: TQRLabel;
    QRLabel10: TQRLabel;
    Naziv_obrate: TQRLabel;
    QRGroup2: TQRGroup;
    QRDBText24: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    QRDBText11: TQRDBText;
    QRBand1: TQRBand;
    QRLabel7: TQRLabel;
    QRExpr6: TQRExpr;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRExpr3: TQRExpr;
    QRExpr4: TQRExpr;
    QRExpr5: TQRExpr;
    QRLabel18: TQRLabel;
    QRLabel19: TQRLabel;
    QRBand2: TQRBand;
    QRShape3: TQRShape;
    QRExpr7: TQRExpr;
    QRExpr8: TQRExpr;
    QRExpr9: TQRExpr;
    QRLabel1: TQRLabel;
    QRLabel3: TQRLabel;
    QRExpr10: TQRExpr;
    QRExpr11: TQRExpr;
    QRExpr12: TQRExpr;
    QRDBText1: TQRDBText;
    sqlSumStor: TFDQuery;
    sqlSumStorVRSTA_STORITVE: TFloatField;
    sqlSumStorSTORITEV_ID: TFloatField;
    sqlSumStorNAZIV: TStringField;
    sqlSumStorKOLICINA: TFloatField;
    sqlSumStorVREDNOST: TFloatField;
    sqlSumStorCena_sit: TFloatField;
    GroupHeaderBand1: TQRBand;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRSubDetail1: TQRSubDetail;
    QRDBText15: TQRDBText;
    QRDBText16: TQRDBText;
    QRDBText17: TQRDBText;
    QRDBText18: TQRDBText;
    GroupFooterBand1: TQRBand;
    Skupaj: TQRLabel;
    QRLabel30: TQRLabel;
    QRShape4: TQRShape;
    QRLabel16: TQRLabel;
    QRDBText2: TQRDBText;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    QRDBText12: TQRDBText;
    QRDBText13: TQRDBText;
    QRLabel25: TQRLabel;
    QRLabel26: TQRLabel;
    procedure DatumOdPrint(sender: TObject; var Value: String);
    procedure DatumDoPrint(sender: TObject; var Value: String);
    procedure QRBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure Naziv_obratePrint(sender: TObject; var Value: String);
    procedure QRBand2BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRGroup2BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRDBText18Print(sender: TObject; var Value: String);
    procedure QRLabel30Print(sender: TObject; var Value: String);
    procedure sqlSumStorCalcFields(DataSet: TDataSet);
  private
    ID_oper : byte;
    SumStor : Double;
  public

  end;

var
  QR_Promet_osebje: TQR_Promet_osebje;

  procedure TiskajPrometOsebje(ID : byte);


implementation

uses
  DataObracun, Global_params, FormPromet_osebje, DataSQL, AppGlob, 
  UnitKonvertSQL;


{$R *.DFM}

procedure TiskajPrometOsebje(ID : byte);
begin
  with QR_Promet_osebje do begin
    ID_oper := ID;

    if Recepcija_prm='HIT' then begin
      QRLabel24.Caption := 'Neto noèitve';
      QRDBText11.DataField := 'NetoNocitve';
      QRExpr5.Expression := 'SUM(sqlPromGost.PROMET_H-sqlPromGost.POPUST)';
    end;

    QRSubDetail1.Enabled := frmPrometOsebje.rgOblika.ItemIndex >= 1;
    QRShape4.Enabled := frmPrometOsebje.rgOblika.ItemIndex > 1;


    if OutputBin_Izp_prm <> 0 then
      QR_Promet_osebje.PrinterSettings.OutputBin :=  PodajOutputBin(OutputBin_Izp_prm);

    try
      Preview;

    except
      QRPrinter.Free;
      QRPrinter := nil;
    end;
  end;
end;

procedure TQR_Promet_osebje.DatumOdPrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    Value := DateToStr(DatumOd);
end;

procedure TQR_Promet_osebje.DatumDoPrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    Value := DateToStr(DatumDo);
end;

procedure TQR_Promet_osebje.QRBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  if Recepcija_prm = 'HIT' then begin
    if QRExpr3.Value.dblResult <> 0 then
      QRLabel18.Caption := FormatFloat('##,###,##0.00',(QRExpr2.Value.dblResult * 100 /
                                                        (QRExpr3.Value.dblResult)))
    else
      QRLabel18.Caption := '0';
  end
  else begin
    if QRExpr3.Value.dblResult + QRExpr4.Value.dblResult <> 0 then
      QRLabel18.Caption := FormatFloat('##,###,##0.00',(QRExpr2.Value.dblResult * 100 /
                                                        (QRExpr3.Value.dblResult + QRExpr4.Value.dblResult)))
    else
      QRLabel18.Caption := '0';
  end;


  if QRExpr1.Value.dblResult <> 0 then
    QRLabel19.Caption := FormatFloat('##,###,##0.00',(QRExpr3.Value.dblResult + QRExpr4.Value.dblResult - QRExpr2.Value.dblResult) /
                                                     QRExpr1.Value.dblResult)
  else
    QRLabel19.Caption := '0';
end;

procedure TQR_Promet_osebje.Naziv_obratePrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    if frmPrometOsebje.cbVsiObrati.Checked then
      Value := NazivObrata(OceObrat)
    else
      Value := NazivObrata(TekociObrat);
end;

procedure TQR_Promet_osebje.QRBand2BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  if Recepcija_prm = 'HIT' then begin
    if QRExpr10.Value.dblResult <> 0 then
      QRLabel1.Caption := FormatFloat('##,###,##0.00',(QRExpr9.Value.dblResult * 100 /
                                                        (QRExpr10.Value.dblResult)))
    else
      QRLabel1.Caption := '0';
  end
  else begin
    if QRExpr10.Value.dblResult + QRExpr11.Value.dblResult <> 0 then
      QRLabel1.Caption := FormatFloat('##,###,##0.00',(QRExpr9.Value.dblResult * 100 /
                                                        (QRExpr10.Value.dblResult + QRExpr11.Value.dblResult)))
    else
      QRLabel1.Caption := '0';
  end;


  if QRExpr7.Value.dblResult <> 0 then
    QRLabel3.Caption := FormatFloat('##,###,##0.00',(QRExpr10.Value.dblResult + QRExpr11.Value.dblResult - QRExpr9.Value.dblResult) /
                                                     QRExpr7.Value.dblResult)
  else
    QRLabel3.Caption := '0';
end;

procedure TQR_Promet_osebje.QRGroup2BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
var
  Stavek, racuni_str : string;

  function NvlToSpace(S : string) : string;
  begin
    Result := S;
    if Result='' then
      Result := ' ';
  end;

begin
  PrintBand := ID_oper <> 1;

  if ID_oper >= 1 then begin
    racuni_str := '0';

    Stavek :=   'select distinct RACUNI.RACUN_ID '+
                'from RACUNI, PRIJAVA, TIP_GOST, REZERVACIJA, POGODBA '+
                'where REZERVACIJA.POGODBA_ID = POGODBA.POGODBA_ID(+) '+
                 '  and PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+) '+
                 ' and PRIJAVA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID(+) '+
                 ' and RACUNI.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID(+) '+
                 ' and RACUNI.STATUS in (1,2) '+
                 ' and RACUNI.OBRAT_ID >= ' + IntToStr(frmPrometOsebje.OdObrat) +
                 ' and RACUNI.OBRAT_ID <= ' + IntToStr(frmPrometOsebje.DoObrat) +
                 ' and RACUNI.DATUM_RACUNA >= ' + FormatSQLDate(dmObracun.DatumOd) +
                 ' and RACUNI.DATUM_RACUNA <= ' + FormatSQLDate(dmObracun.DatumDo+1);

    if ID_oper = 2 then
      Stavek := Stavek +
                 ' and decode(nvl(POGODBA.OSEBA_ID,0), '+
                 '            0, decode(nvl(REZERVACIJA.NOSILEC_ID,0), '+
                 '                      0, decode(nvl(PRIJAVA.OSEBA_ID,0), '+
		 '                                0, ''Odjava'', '+
                 '                               ''Prijava''), '+
                 '                     ''Rezervacija''), '+
                 '           ''Pogodba'') Like '''+NvlToSpace(frmPrometOsebje.sqlPromGostOPIS.AsString)+{'%}''''+
                 ' and TIP_GOST.NAZIV Like '''+NvlToSpace(frmPrometOsebje.sqlPromGostNAZIV_TIPA.AsString)+{'%}'''';

    Stavek := Stavek +
                 ' and decode(nvl(POGODBA.OSEBA_ID,0), '+
                 '            0, decode(nvl(REZERVACIJA.NOSILEC_ID,0), '+
                 '                      0, decode(nvl(PRIJAVA.OSEBA_ID,0), '+
                 '                                0, RACUNI.OSEBA_ID, '+
                 '                                PRIJAVA.OSEBA_ID), '+
                 '                      REZERVACIJA.NOSILEC_ID), '+
                 '            POGODBA.OSEBA_ID) = ' + IntToStr(frmPrometOsebje.sqlPromGostOSEBA.AsInteger);


    dmSQL.Query(Stavek, 'dbRecepc');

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

procedure TQR_Promet_osebje.QRDBText18Print(sender: TObject;
  var Value: String);
begin
  SumStor := SumStor + sqlSumStorVREDNOST.AsFloat;
end;

procedure TQR_Promet_osebje.QRLabel30Print(sender: TObject;
  var Value: String);
begin
  Value := FormatFloat('##,###,##0.00',SumStor);
end;

procedure TQR_Promet_osebje.sqlSumStorCalcFields(DataSet: TDataSet);
begin
  if sqlSumStorKOLICINA.AsFloat<>0 then
    sqlSumStor['Cena_sit'] := sqlSumStorVREDNOST.AsFloat /
                              sqlSumStorKOLICINA.AsFloat
  else
    sqlSumStor['Cena_sit'] := 0;
end;

end.
