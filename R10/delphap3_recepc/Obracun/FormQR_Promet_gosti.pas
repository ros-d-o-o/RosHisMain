unit FormQR_Promet_gosti;

interface

uses
  Windows, Variants, SysUtils, Messages, Classes, Graphics, Controls, StdCtrls, 
  ExtCtrls, Forms, Quickrpt, QRCtrls, Db, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, QRExport, QRPDFFilt;

type
  TQR_Promet_gosti = class(TQuickRep)
    DetailBand1: TQRBand;
    QRDBText2: TQRDBText;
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
    QRBand1: TQRBand;
    QRLabel7: TQRLabel;
    QRExpr6: TQRExpr;
    QRShape2: TQRShape;
    QRLabel17: TQRLabel;
    QRLabel5: TQRLabel;
    QRDBText7: TQRDBText;
    QRDBText1: TQRDBText;
    QRExpr1: TQRExpr;
    QRLabel4: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabel24: TQRLabel;
    QRExpr2: TQRExpr;
    QRExpr3: TQRExpr;
    QRExpr4: TQRExpr;
    QRExpr5: TQRExpr;
    QRLabel18: TQRLabel;
    QRLabel19: TQRLabel;
    ChildBand1: TQRChildBand;
    QRDBText3: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    QRDBText11: TQRDBText;
    QRSubDetail1: TQRSubDetail;
    GroupFooterBand1: TQRBand;
    GroupHeaderBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    Skupaj: TQRLabel;
    sqlSumStor: TFDQuery;
    sqlSumStorVRSTA_STORITVE: TFloatField;
    sqlSumStorSTORITEV_ID: TFloatField;
    sqlSumStorNAZIV: TStringField;
    sqlSumStorKOLICINA: TFloatField;
    sqlSumStorVREDNOST: TFloatField;
    sqlSumStorCena_sit: TFloatField;
    QRDBText15: TQRDBText;
    QRDBText16: TQRDBText;
    QRDBText17: TQRDBText;
    QRDBText18: TQRDBText;
    QRLabel30: TQRLabel;
    QRLabel3: TQRLabel;
    QRDBText12: TQRDBText;
    QRDBText13: TQRDBText;
    QRDBText14: TQRDBText;
    QRDBText19: TQRDBText;
    QRDBText20: TQRDBText;
    QRDBText21: TQRDBText;
    QRDBText22: TQRDBText;
    QRDBText23: TQRDBText;
    QRLabel10: TQRLabel;
    Naziv_obrate: TQRLabel;
    QRGroup1: TQRGroup;
    QRShape3: TQRShape;
    QRGroup2: TQRGroup;
    QRDBText24: TQRDBText;
    QRLabel11: TQRLabel;
    QRLabel25: TQRLabel;
    QRLabel26: TQRLabel;
    QRLabel27: TQRLabel;
    QRLabel28: TQRLabel;
    QRDBText28: TQRDBText;
    QRLabel29: TQRLabel;
    QRDBText29: TQRDBText;
    QRDBText25: TQRDBText;
    QRDBText26: TQRDBText;
    QRDBText27: TQRDBText;
    QRDBText30: TQRDBText;
    QRShape4: TQRShape;
    sqlGosti: TFDQuery;
    sqlGostiNAZIV: TStringField;
    QRSubDetail2: TQRSubDetail;
    GroupHeaderBand2: TQRBand;
    QRLabel16: TQRLabel;
    QRDBText31: TQRDBText;
    GroupFooterBand2: TQRBand;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    procedure DatumOdPrint(sender: TObject; var Value: String);
    procedure DatumDoPrint(sender: TObject; var Value: String);
    procedure QRBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure sqlSumStorCalcFields(DataSet: TDataSet);
    procedure DetailBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRDBText18Print(sender: TObject; var Value: String);
    procedure QRLabel30Print(sender: TObject; var Value: String);
    procedure Naziv_obratePrint(sender: TObject; var Value: String);
  private
    SumStor : Double;
  public

  end;

var
  QR_Promet_gosti: TQR_Promet_gosti;

  procedure TiskajPrometGosti;


implementation

uses
  DataObracun, Global_params, FormPromet_gosti, DataSQL, AppGlob, 
  UnitKonvertSQL;


{$R *.DFM}

procedure TiskajPrometGosti;
begin
  with QR_Promet_gosti do begin
    if Recepcija_prm='HIT' then begin
      QRLabel24.Caption := 'Neto noèitve';
      QRDBText11.DataField := 'NetoNocitve';
      QRExpr5.Expression := 'SUM(sqlPromGost.PROMET_H-sqlPromGost.POPUST)';
    end;

    if frmPrometGosti.rgOblika.ItemIndex >= 1 then begin
      QRDBText2.Font.Style := [fsBold];
      ChildBand1.Enabled := false;
    end
    else begin
      QRGroup1.Enabled := false;
      QRSubDetail1.Enabled := false;
    end;

    QRGroup2.Enabled := frmPrometGosti.rgOblika.ItemIndex in  [2,3];
    GroupHeaderBand2.Enabled := frmPrometGosti.rgOblika.ItemIndex in  [2,3];
    QRSubDetail2.Enabled := frmPrometGosti.rgOblika.ItemIndex in  [2,3];
    GroupFooterBand2.Enabled := frmPrometGosti.rgOblika.ItemIndex in  [2,3];

    if frmPrometGosti.rgOblika.ItemIndex = 2 then begin
      DetailBand1.Height := 90;
      QRDBText2.Enabled := false;
      QRDBText7.Enabled := false;
      QRDBText1.Enabled := false;

      QRLabel11.Enabled := true;
      QRDBText25.Enabled := true;
      QRLabel25.Enabled := true;
      QRDBText26.Enabled := true;
      QRLabel26.Enabled := true;
      QRDBText27.Enabled := true;
      QRLabel27.Enabled := true;
      QRDBText30.Enabled := true;
      QRLabel28.Enabled := true;
      QRDBText28.Enabled := true;
      QRLabel29.Enabled := true;
      QRDBText29.Enabled := true;

      QRLabel11.Top := QRLabel11.Top - 20;
      QRDBText25.Top := QRDBText25.Top - 20;
      QRLabel25.Top := QRLabel25.Top - 20;
      QRDBText26.Top := QRDBText26.Top - 20;
      QRLabel26.Top := QRLabel26.Top - 20;
      QRDBText27.Top := QRDBText27.Top - 20;
      QRLabel27.Top := QRLabel27.Top - 20;
      QRDBText30.Top := QRDBText30.Top - 20;
      QRLabel28.Top := QRLabel28.Top - 20;
      QRDBText28.Top := QRDBText28.Top - 20;
      QRLabel29.Top := QRLabel29.Top - 20;
      QRDBText29.Top := QRDBText29.Top - 20;

      QRShape4.Enabled := true;
    end
    else begin
      DetailBand1.Height := 20;
      QRDBText2.Enabled := true;
      QRDBText7.Enabled := true;
      QRDBText1.Enabled := true;

      QRLabel11.Enabled := false;
      QRDBText25.Enabled := false;
      QRLabel25.Enabled := false;
      QRDBText26.Enabled := false;
      QRLabel26.Enabled := false;
      QRDBText27.Enabled := false;
      QRLabel27.Enabled := false;
      QRDBText30.Enabled := false;
      QRLabel28.Enabled := false;
      QRDBText28.Enabled := false;
      QRLabel29.Enabled := false;
      QRDBText29.Enabled := false;

      QRShape4.Enabled := false;
    end;

    if OutputBin_Izp_prm <> 0 then
      QR_Promet_gosti.PrinterSettings.OutputBin :=  PodajOutputBin(OutputBin_Izp_prm);

    try
      Preview;

    except
      QRPrinter.Free;
      QRPrinter := nil;
    end;
  end;
end;

procedure TQR_Promet_gosti.DatumOdPrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    Value := DateToStr(DatumOd);
end;

procedure TQR_Promet_gosti.DatumDoPrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    Value := DateToStr(DatumDo);
end;

procedure TQR_Promet_gosti.QRBand1BeforePrint(Sender: TQRCustomBand;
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

procedure TQR_Promet_gosti.sqlSumStorCalcFields(DataSet: TDataSet);
begin
  if sqlSumStorKOLICINA.AsFloat<>0 then
    sqlSumStor['Cena_sit'] := sqlSumStorVREDNOST.AsFloat /
                              sqlSumStorKOLICINA.AsFloat
  else
    sqlSumStor['Cena_sit'] := 0;
end;

procedure TQR_Promet_gosti.DetailBand1BeforePrint(Sender: TQRCustomBand;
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
  if frmPrometGosti.rgOblika.ItemIndex >= 1 then begin
    racuni_str := '-1';

    if MsSQL then
      Stavek := 'select distinct RACUN_ID from ( '+
                'select RACUNI.RACUN_ID, RACUNI.PRIJAVA_ID, '+
                       'Decode(RACUNI.GOST_ID,0,RACUNI.NAZIV_GOST,GOST.NAZIV) as NAZIV_GOSTA, '+
                       'TIP_GOST.NAZIV as NAZIV_TIPA,PARTNER.NAZIV as NAZIV_PARTNER '+
                'from RACUNI LEFT OUTER JOIN GOST ON RACUNI.GOST_ID=GOST.GOST_ID '+
                           ' LEFT OUTER JOIN PRIJAVA ON RACUNI.PRIJAVA_ID=PRIJAVA.PRIJAVA_ID '+
                           ' LEFT OUTER JOIN PARTNER ON RACUNI.PARTNER_ID=PARTNER.PARTNER_ID '+
                           ' LEFT OUTER JOIN TIP_GOST ON PRIJAVA.TIP_GOST_ID=TIP_GOST.TIP_GOST_ID '+
                'where RACUNI.DATUM_RACUNA >= ' + FormatSQLDate(dmObracun.DatumOd) +
                 ' and RACUNI.DATUM_RACUNA <= ' + FormatSQLDate(dmObracun.DatumDo+1) +
                 ' and RACUNI.OBRAT_ID >= ' + IntToStr(frmPrometGosti.OdObrat) +
                 ' and RACUNI.OBRAT_ID <= ' + IntToStr(frmPrometGosti.DoObrat) +
                 ' and RACUNI.STATUS <> 3 ) Rac '+
                 'where NAZIV_GOSTA Like '''+NvlToSpace(frmPrometGosti.sqlPromGostNAZIV_GOSTA.AsString)+{'%}''''+
                  ' and nvl(NAZIV_TIPA,'' '') Like '''+NvlToSpace(frmPrometGosti.sqlPromGostNAZIV_TIPA.AsString)+{'%}''''+
                  ' and nvl(NAZIV_PARTNER,'' '') Like '''+NvlToSpace(frmPrometGosti.sqlPromGostNAZIV_PARTNER.AsString)+{'%}''''
    else
      Stavek := 'select distinct RACUN_ID from ( '+
                'select RACUNI.RACUN_ID, RACUNI.PRIJAVA_ID, '+
                       'Decode(RACUNI.GOST_ID,0,RACUNI.NAZIV_GOST,GOST.NAZIV) as NAZIV_GOSTA, '+
                       'TIP_GOST.NAZIV as NAZIV_TIPA,PARTNER.NAZIV as NAZIV_PARTNER '+
                'from RACUNI, GOST, PRIJAVA, TIP_GOST, PARTNER '+
                'where RACUNI.GOST_ID = GOST.GOST_ID(+) ' +
                 ' and RACUNI.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID(+) '+
                 ' and PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+) '+
                 ' and RACUNI.PARTNER_ID = PARTNER.PARTNER_ID(+) '+
                 ' and RACUNI.DATUM_RACUNA >= ' + FormatSQLDate(dmObracun.DatumOd) +
                 ' and RACUNI.DATUM_RACUNA <= ' + FormatSQLDate(dmObracun.DatumDo+1) +
                 ' and RACUNI.OBRAT_ID >= ' + IntToStr(frmPrometGosti.OdObrat) +
                 ' and RACUNI.OBRAT_ID <= ' + IntToStr(frmPrometGosti.DoObrat) +
                 ' and RACUNI.STATUS <> 3 ) Rac '+
                 'where NAZIV_GOSTA Like '''+NvlToSpace(frmPrometGosti.sqlPromGostNAZIV_GOSTA.AsString)+{'%}''''+
                  ' and nvl(NAZIV_TIPA,'' '') Like '''+NvlToSpace(frmPrometGosti.sqlPromGostNAZIV_TIPA.AsString)+{'%}''''+
                  ' and nvl(NAZIV_PARTNER,'' '') Like '''+NvlToSpace(frmPrometGosti.sqlPromGostNAZIV_PARTNER.AsString)+{'%}'''';

    if frmPrometGosti.rgOblika.ItemIndex = 2 then
      Stavek := Stavek + ' and PRIJAVA_ID = ' + IntToStr(frmPrometGosti.sqlPromGostPRIJAVA_ID.AsInteger);

    dmSQL.Query(KonvertSQL.Prevedi_SQL(Stavek), 'dbRecepc');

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

    Stavek := 'select GOST.NAZIV from RACUN_PRIJAVE,PRIJAVA,GOST '+
              'where PRIJAVA.GOST_ID = GOST.GOST_ID '+
               ' and RACUN_PRIJAVE.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID '+
               ' and RACUN_PRIJAVE.RACUN_ID in ('+racuni_str+')';

    sqlGosti.Close;
    sqlGosti.SQL.Text := KonvertSQL.Prevedi_SQL(Stavek);
    sqlGosti.Open;

    SumStor := 0;
  end;
end;

procedure TQR_Promet_gosti.QRDBText18Print(sender: TObject;
  var Value: String);
begin
  SumStor := SumStor + sqlSumStorVREDNOST.AsFloat;
end;

procedure TQR_Promet_gosti.QRLabel30Print(sender: TObject;
  var Value: String);
begin
  Value := FormatFloat('##,###,##0.00',SumStor);
end;

procedure TQR_Promet_gosti.Naziv_obratePrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    if frmPrometGosti.cbVsiObrati.Checked then
      Value := NazivObrata(OceObrat)
    else
      Value := NazivObrata(TekociObrat);
end;

end.
