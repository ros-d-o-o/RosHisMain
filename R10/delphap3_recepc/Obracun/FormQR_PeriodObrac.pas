unit FormQR_PeriodObrac;

// QuickReport simple list
// - Connect a datasource to the QuickReport component
// - Put QRDBText components on the Detail band

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, StdCtrls, ExtCtrls, DB, quickrpt, Qrctrls, QRPRNTR, QRExpr, 
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  QRExport, QRPDFFilt;

type
  TQRPeriodObrac = class(TForm)
    QuickReport: TQuickRep;
    PageHeader: TQRBand;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
    QRShape1: TQRShape;
    QRLabel9: TQRLabel;
    Naziv_obrate: TQRLabel;
    PageFooter: TQRBand;
    QRDateTime: TQRSysData;
    tblSQL_PeriodObr: TFDQuery;
    GrupVrsta: TQRGroup;
    NogaVrste: TQRBand;
    OpisVrste: TQRLabel;
    QRLabel1: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    Skupaj_Storitve: TQRBand;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel10: TQRLabel;
    DatumOd: TQRLabel;
    QRLabel13: TQRLabel;
    DatumDo: TQRLabel;
    QRLabel2: TQRLabel;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    Sk_stor: TQRExpr;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    sqlPeriod_iztr: TFDQuery;
    sqlPeriod_iztrTIP_PLACILO_ID: TFloatField;
    sqlPeriod_iztrTIP_PLACILO: TStringField;
    sqlPeriod_iztrZNESEK: TFloatField;
    SubDetail_placila: TQRSubDetail;
    QRDBText1: TQRDBText;
    QRDBText6: TQRDBText;
    Skupaj_placila: TQRBand;
    QRLabel3: TQRLabel;
    Sk_plac: TQRExpr;
    Glava_placil: TQRBand;
    QRLabel11: TQRLabel;
    Glava_storitev: TQRBand;
    QRLabel12: TQRLabel;
    QRShape2: TQRShape;
    QRBand1: TQRBand;
    QRShape3: TQRShape;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel18: TQRLabel;
    SkupStoritve: TQRLabel;
    SkupPlacila: TQRLabel;
    ZacetSaldo: TQRLabel;
    KoncSaldo: TQRLabel;
    SkupPopust: TQRLabel;
    Razlika: TQRLabel;
    QRLabel19: TQRLabel;
    tblSQL_PeriodObrVRSTA_STORITVE: TFloatField;
    tblSQL_PeriodObrSTORITEV_ID: TFloatField;
    tblSQL_PeriodObrNAZIV: TStringField;
    tblSQL_PeriodObrKOLICINA: TFloatField;
    tblSQL_PeriodObrZNESEK: TFloatField;
    tblSQL_PeriodObrOBRAT_ID: TFloatField;
    tblSQL_PeriodObrCena: TFloatField;
    sqlPeriod_popust: TFDQuery;
    SubDetail_popust: TQRSubDetail;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    Skupaj_popust: TQRBand;
    QRLabel20: TQRLabel;
    Sk_pop: TQRExpr;
    sqlPeriod_popustPOPUST_ID: TFloatField;
    sqlPeriod_popustNAZIV: TStringField;
    sqlPeriod_popustZNESEK: TFloatField;
    Glava_popust: TQRBand;
    QRShape4: TQRShape;
    QRLabel21: TQRLabel;
    tblSQL_PeriodObrDAVEK_PROC: TFloatField;
    tblSQL_PeriodObrOsnova: TFloatField;
    tblSQL_PeriodObrDavek: TFloatField;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    QRDBText11: TQRDBText;
    QRLabel22: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabel24: TQRLabel;
    QRExpr3: TQRExpr;
    QRExpr4: TQRExpr;
    QRExpr5: TQRExpr;
    QRExpr6: TQRExpr;
    tblSQL_PeriodObrDOMACI_TUJ: TFloatField;
    GroupD_T: TQRGroup;
    QRLabel25: TQRLabel;
    NogaD_T: TQRBand;
    QRLabel26: TQRLabel;
    QRExpr7: TQRExpr;
    QRExpr8: TQRExpr;
    QRExpr9: TQRExpr;
    QRExpr10: TQRExpr;
    QRLabel27: TQRLabel;
    QRLabel28: TQRLabel;
    QRLabel29: TQRLabel;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    procedure QRLabel2Print(sender: TObject; var Value: string);
    procedure DatumOdPrint(sender: TObject; var Value: string);
    procedure DatumDoPrint(sender: TObject; var Value: string);
    procedure Naziv_obratePrint(sender: TObject; var Value: string);
    procedure QuickReportBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure QuickReportNeedData(Sender: TObject; var MoreData: Boolean);
    procedure QRBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure tblSQL_PeriodObrCalcFields(DataSet: TDataSet);
    procedure FormCreate(Sender: TObject);
    procedure QRLabel25Print(sender: TObject; var Value: String);
    procedure QRLabel8Print(sender: TObject; var Value: String);
    procedure NogaVrsteBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    { Private declarations }
    FPrvic : Boolean;
  public
    { Public declarations }
  end;

var
  QRPeriodObrac: TQRPeriodObrac;

  procedure TiskajPeriodniObracun(Izpis : boolean);

implementation

uses
  DataObracun, DataStor_Cenik, OdjavaGlob, DataSQL, AppGlob, Global_params, 
  UnitKonvertSQL, UnitPrevod;

{$R *.DFM}

procedure TiskajPeriodniObracun(Izpis : boolean);

const
  Stavek =
    'SELECT SINT_STORITVE.VRSTA_STORITVE, '+
           '0.0 as DOMACI_TUJ, '+
           'SINT_STORITVE.STORITEV_ID, '+
           'STORITEV.NAZIV, '+
           'SINT_STORITVE.DAVEK_PROC, '+
           'sum(SINT_STORITVE.KOLICINA) as Kolicina, '+
           'sum(SINT_STORITVE.ZNESEK) as Znesek, '+
           'SINT_STORITVE.OBRAT_ID '+
    'FROM SINT_STORITVE, STORITEV '+
    'WHERE ( SINT_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) ) AND '+
          '( SINT_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID(+) ) AND '+
          '( SINT_STORITVE.OBRAT_ID =:OBRAT ) AND '+
          '( SINT_STORITVE.DATUM >=:DATUMOD ) AND '+
          '( SINT_STORITVE.DATUM <= :DATUMDO ) '+
    'GROUP BY '+
          'SINT_STORITVE.VRSTA_STORITVE, '+
          'SINT_STORITVE.STORITEV_ID, '+
          'STORITEV.NAZIV, '+
          'SINT_STORITVE.DAVEK_PROC, '+
          'SINT_STORITVE.OBRAT_ID '+
    'ORDER BY '+
          'SINT_STORITVE.VRSTA_STORITVE, '+
          'SINT_STORITVE.STORITEV_ID, SINT_STORITVE.DAVEK_PROC ';

  StavekKRKA_ZDR =
    'SELECT SINT_STORITVE.VRSTA_STORITVE, '+
           'SINT_STORITVE.DOMACI_TUJ, '+
           'SINT_STORITVE.STORITEV_ID, '+
           'STORITEV.NAZIV, '+
           'SINT_STORITVE.DAVEK_PROC, '+
           'sum(SINT_STORITVE.KOLICINA) as Kolicina, '+
           'sum(SINT_STORITVE.ZNESEK) as Znesek, '+
           'SINT_STORITVE.OBRAT_ID '+
    'FROM SINT_STORITVE, STORITEV '+
    'WHERE ( SINT_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) ) AND '+
          '( SINT_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID(+) ) AND '+
          '( SINT_STORITVE.OBRAT_ID =:OBRAT ) AND '+
          '( SINT_STORITVE.DATUM >=:DATUMOD ) AND '+
          '( SINT_STORITVE.DATUM <= :DATUMDO ) '+
    'GROUP BY '+
          'SINT_STORITVE.VRSTA_STORITVE, '+
          'SINT_STORITVE.DOMACI_TUJ, '+
          'SINT_STORITVE.STORITEV_ID, '+
          'STORITEV.NAZIV, '+
          'SINT_STORITVE.DAVEK_PROC, '+
          'SINT_STORITVE.OBRAT_ID '+
    'ORDER BY '+
          'SINT_STORITVE.VRSTA_STORITVE, SINT_STORITVE.DOMACI_TUJ, '+
          'SINT_STORITVE.STORITEV_ID, SINT_STORITVE.DAVEK_PROC ';

begin
  with QRPeriodObrac,dmObracun do begin
    tblSQL_PeriodObr.Close;
    if (Recepcija_prm = 'KRKA_ZDR') OR (Recepcija_prm = 'ADRIA') OR
       ((Recepcija_prm = 'HIT') AND Prevedi_prm) then
      tblSQL_PeriodObr.SQL.Text := KonvertSQL.Prevedi_SQL(StavekKRKA_ZDR)
    else
      tblSQL_PeriodObr.SQL.Text := KonvertSQL.Prevedi_SQL(Stavek);


    tblSQL_PeriodObr.ParamByName('OBRAT').AsInteger := TekociObrat;
    tblSQL_PeriodObr.ParamByName('DATUMOD').AsDateTime := DatumOd;
    tblSQL_PeriodObr.ParamByName('DATUMDO').AsDateTime:= DatumDo;
    tblSQL_PeriodObr.Prepare;
    tblSQL_PeriodObr.Open;

    sqlPeriod_iztr.Close;
    sqlPeriod_iztr.ParamByName('OBRAT').AsInteger := TekociObrat;
    sqlPeriod_iztr.ParamByName('DATUMOD').AsDateTime := DatumOd;
    sqlPeriod_iztr.ParamByName('DATUMDO').AsDateTime:= DatumDo;
    sqlPeriod_iztr.Prepare;
    sqlPeriod_iztr.Open;

    sqlPeriod_popust.Close;
    sqlPeriod_popust.ParamByName('OBRAT').AsInteger := TekociObrat;
    sqlPeriod_popust.ParamByName('DATUMOD').AsDateTime := DatumOd;
    sqlPeriod_popust.ParamByName('DATUMDO').AsDateTime:= DatumDo;
    sqlPeriod_popust.Prepare;
    sqlPeriod_popust.Open;

    if OutputBin_Izp_prm <> 0 then
      QuickReport.PrinterSettings.OutputBin :=  PodajOutputBin(OutputBin_Izp_prm);

    try
      if Izpis then
        QuickReport.Print
      else
        QuickReport.Preview;

    except
      QuickReport.QRPrinter.Free;
      QuickReport.QRPrinter := nil;
    end;
  end;
end;

procedure TQRPeriodObrac.QRLabel2Print(sender: TObject; var Value: string);
begin
  Value := NazivVrsteStoritve(tblSQL_PeriodObrVRSTA_STORITVE.AsInteger);
end;

procedure TQRPeriodObrac.DatumOdPrint(sender: TObject; var Value: string);
begin
  with dmObracun do
    Value := DateToStr(DatumOd);
end;

procedure TQRPeriodObrac.DatumDoPrint(sender: TObject; var Value: string);
begin
  with dmObracun do
    Value := DateToStr(DatumDo);
end;

procedure TQRPeriodObrac.Naziv_obratePrint(sender: TObject;
  var Value: string);
begin
  with dmObracun do
    Value := NazivObrata(TekociObrat);
end;

procedure TQRPeriodObrac.QuickReportBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  FPrvic := true;
end;

procedure TQRPeriodObrac.QuickReportNeedData(Sender: TObject;
  var MoreData: Boolean);
begin
  MoreData := FPrvic;
  FPrvic := False;
end;

procedure TQRPeriodObrac.QRBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
var
  ZacetniSaldo,KoncniSaldo,
  SkupajStoritev,SkupajPlacila,SkupajPopusti,
  VredRazlika : Double;
  DatumOd_MinusEna : TDateTime;
begin
  with dmObracun do begin
    SkupajStoritev := 0;
    SkupajPlacila  := 0;
    SkupajPopusti  := 0;
    ZacetniSaldo := 0;
    KoncniSaldo := 0;

    if Sk_stor.Value.Kind <>  resError then begin
      if (Sk_stor.Value.Kind = resInt) then
        SkupajStoritev := Sk_stor.Value.intResult
      else
        SkupajStoritev := Sk_stor.Value.dblResult;
    end;

    if Sk_plac.Value.Kind <> resError then begin
      if (Sk_plac.Value.Kind = resInt) then
        SkupajPlacila  := Sk_plac.Value.intResult
      else
        SkupajPlacila  := Sk_plac.Value.dblResult;
    end;

    if (Sk_pop.Value.Kind <> resError) then  begin
      if (Sk_pop.Value.Kind = resInt) then
        SkupajPopusti := Sk_pop.Value.intResult
      else
        SkupajPopusti := Sk_pop.Value.dblResult;
    end;


    if (Recepcija_prm='KRKA_ZDR') OR (SkrijSaldo_prm) then begin
      DatumOd_MinusEna := DatumOd;

      dmSQL.Query('select OBRACUN.DATUM from OBRACUN '+
                  'where OBRACUN.DATUM_URA_DO = (select OBRACUN.DATUM_URA_OD '+
                                                'from OBRACUN '+
                                                'where OBRAT_ID='+IntToStr(TekociObrat)+
                                                 ' and OBRACUN.DATUM = '+FormatSQLDate(DatumOd)+')', 'dbRecepc');
      if (not dmSQL.Prazno) then
        DatumOd_MinusEna := dmSQL.SQL.FieldByName('DATUM').AsDateTime;


      dmSQL.Query('select sum(dolg) as DOLG from sint_prijave'+
                  ' where OBRAT_ID='+IntToStr(TekociObrat)+
                    ' and DATUM='+FormatSQLDate(DatumOd_MinusEna), 'dbRecepc');
      if (not dmSQL.Prazno) then
        ZacetniSaldo := dmSQL.SQL.FieldByName('DOLG').AsFloat;

      if PrenosEuro_prm AND (VodilnaValuta_prm=SifraEuro) AND (DatumOd_MinusEna < EuroDatum_prm) then
        ZacetniSaldo := ZacetniSaldo / 239.64;

      dmSQL.Query('select sum(dolg) as DOLG from sint_prijave'+
                  ' where OBRAT_ID='+IntToStr(TekociObrat)+
                    ' and DATUM='+FormatSQLDate(DatumDo), 'dbRecepc');
      if (not dmSQL.Prazno) then
        KoncniSaldo := dmSQL.SQL.FieldByName('DOLG').AsFloat;
    end
    else begin
      dmSQL.Query('select ZACETNI_SALDO from OBRACUN'+
                  ' where OBRAT_ID='+IntToStr(TekociObrat)+
                    ' and DATUM='+FormatSQLDate(DatumOd), 'dbRecepc');
      if (not dmSQL.Prazno) then
        ZacetniSaldo := dmSQL.SQL.FieldByName('ZACETNI_SALDO').AsFloat;

      dmSQL.Query('select KONCNI_SALDO from OBRACUN'+
                  ' where OBRAT_ID='+IntToStr(TekociObrat)+
                    ' and DATUM='+FormatSQLDate(DatumDo), 'dbRecepc');
      if (not dmSQL.Prazno) then
        KoncniSaldo := dmSQL.SQL.FieldByName('KONCNI_SALDO').AsFloat;
    end;



    VredRazlika := KoncniSaldo-(ZacetniSaldo+SkupajStoritev - SkupajPlacila - SkupajPopusti);

    ZacetSaldo.Caption := FormatFloat('##,###,##0.00', ZacetniSaldo);
    SkupStoritve.Caption := FormatFloat('##,###,##0.00', SkupajStoritev);
    SkupPlacila.Caption := FormatFloat('##,###,##0.00', SkupajPlacila);
    SkupPopust.Caption := FormatFloat('##,###,##0.00', SkupajPopusti);
    KoncSaldo.Caption := FormatFloat('##,###,##0.00', KoncniSaldo);

    if (Abs(VredRazlika)>0.01) AND (Recepcija_prm<>'KRKA_ZDR') then begin
      QRLabel19.Enabled := true;
      Razlika.Enabled := true;
      Razlika.Caption := FormatFloat('##,###,##0.00', VredRazlika);
    end
    else begin
      QRLabel19.Enabled := false;
      Razlika.Enabled := false;
    end;
  end;
end;

procedure TQRPeriodObrac.tblSQL_PeriodObrCalcFields(DataSet: TDataSet);
begin
  if tblSQL_PeriodObrKOLICINA.AsFloat<>0 then
    tblSQL_PeriodObr['Cena'] := tblSQL_PeriodObrZNESEK.AsFloat /
                                tblSQL_PeriodObrKOLICINA.AsFloat
  else
    tblSQL_PeriodObr['Cena'] := 0;

  tblSQL_PeriodObr['Osnova'] := tblSQL_PeriodObrZNESEK.AsFloat / (100 + tblSQL_PeriodObrDAVEK_PROC.AsFloat) * 100;

  tblSQL_PeriodObr['Davek'] := tblSQL_PeriodObrZNESEK.AsFloat - tblSQL_PeriodObrOsnova.AsFloat;

  {sqlRacuni_storitve['ProcentDavka'] := FloatToStr(sqlRacuni_storitveDAVEK_PROC.AsFloat)+'%';}
end;

procedure TQRPeriodObrac.FormCreate(Sender: TObject);
begin
  if (Recepcija_prm <> 'DOBRNA') AND
     (Recepcija_prm <> 'HIT') AND
     (Recepcija_prm <> 'LARIX') AND
     (Recepcija_prm <> 'TERME_MB') AND
     (Recepcija_prm <> 'DELFIN') AND
     (Recepcija_prm <> 'ADRIA') AND
     (Recepcija_prm <> 'CATEZ') AND
     (Recepcija_prm <> 'UNIOR') AND
     (Recepcija_prm <> 'ZDR_DOM') then begin
    QRLabel22.Enabled := false;
    QRLabel23.Enabled := false;
    QRLabel24.Enabled := false;

    QRDBText11.Enabled := false;
    QRDBText9.Enabled := false;
    QRDBText10.Enabled := false;

    QRExpr3.Enabled := false;
    QRExpr4.Enabled := false;
    QRExpr5.Enabled := false;
    QRExpr6.Enabled := false;
    QRExpr9.Enabled := false;
    QRExpr10.Enabled := false;

    QRLabel4.Left := 302;
    QRLabel5.Left := 430;
    QRLabel6.Left := 574;

    QRDBText3.Left := 276;
    QRDBText4.Left := 376;
    QRDBText5.Left := 530;

    QRExpr1.Left := 276;
    QRExpr2.Left := 530;
    QRExpr7.Left := 276;
    QRExpr8.Left := 530;
    Sk_stor.Left := 530;


    QRDBText6.Left := 490;
    Sk_plac.Left := 490;

    QRDBText8.Left := 490;
    Sk_pop.Left := 490;

    QRLabel27.Left := 276-58;
    QRLabel29.Left := 276-58;
    QRLabel28.Left := 276;
  end;

  if (Recepcija_prm = 'KRKA_ZDR') OR (Recepcija_prm = 'ADRIA') OR
     ((Recepcija_prm = 'HIT') AND Prevedi_prm) then begin
    GroupD_T.Enabled := true;
    NogaD_T.Enabled := true;
  end
  else begin
    GroupD_T.Enabled := false;
    NogaD_T.Enabled := false;
  end;

  if Recepcija_prm = 'PALACE' then begin
    NogaVrste.Height := 41;
    QRLabel27.Enabled := false;
    QRLabel28.Enabled := false;
    QRLabel29.Enabled := false;
  end
  else begin
    NogaVrste.Height := 31;
    QRLabel27.Enabled := false;
    QRLabel28.Enabled := false;
    QRLabel29.Enabled := false;
  end;
end;

procedure TQRPeriodObrac.QRLabel25Print(sender: TObject;
  var Value: String);
begin
  if tblSQL_PeriodObrDOMACI_TUJ.AsInteger = 1 then
    Value := PrevedenTekst('Tuji gosti')
  else
    Value := PrevedenTekst('Domaèi gosti');
end;

procedure TQRPeriodObrac.QRLabel8Print(sender: TObject; var Value: String);
begin
  if (Recepcija_prm = 'KRKA_ZDR') OR (Recepcija_prm = 'ADRIA') OR
     ((Recepcija_prm = 'HIT') AND Prevedi_prm) then
    Value := PrevedenTekst('Skupaj - ') + NazivVrsteStoritve(tblSQL_PeriodObrVRSTA_STORITVE.AsInteger);
end;

procedure TQRPeriodObrac.NogaVrsteBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
var
  Noc_otroci : integer;

  function NocitveOtroci : Integer;
  begin
    Result := 0;

    dmSQL.Query('select count(1) as NOC_OTROK '+
                'from SINT_PRIJAVE '+
                'where SINT_PRIJAVE.OBRAT_ID='+IntToStr(dmObracun.TekociObrat)+
                 ' and SINT_PRIJAVE.STATUS=3 '+
                 ' and SINT_PRIJAVE.PRIJAVLJEN='+#39+'D'+#39+
                 ' and SINT_PRIJAVE.DATUM>='+FormatSQLDate(dmObracun.DatumOd) +
                 ' and SINT_PRIJAVE.DATUM<='+FormatSQLDate(dmObracun.DatumDo), 'dbRecepc');

    {dmSQL.Query('select count(1) as NOC_OTROK '+
                'from SINT_PRIJAVE,PRIJAVA,GOST '+
                'where SINT_PRIJAVE.OBRAT_ID='+IntToStr(dmObracun.TekociObrat)+
                 ' and SINT_PRIJAVE.PRIJAVA_ID=PRIJAVA.PRIJAVA_ID '+
                 ' and SINT_PRIJAVE.OBRAT_ID=PRIJAVA.OBRAT_ID '+
                 ' and PRIJAVA.GOST_ID=GOST.GOST_ID '+
                 ' and GOST.STALNOST=3 '+
                 ' and SINT_PRIJAVE.PRIJAVLJEN<>'+#39+'M'+#39+
                 ' and SINT_PRIJAVE.DATUM>='+FormatSQLDate(dmObracun.DatumOd) +
                 ' and SINT_PRIJAVE.DATUM<='+FormatSQLDate(dmObracun.DatumDo), 'dbRecepc');}

    if (not dmSQL.Prazno) then
      Result := dmSQL.SQL.FieldByName('NOC_OTROK').AsInteger;
  end;

begin
  QRLabel27.Enabled := false;
  QRLabel28.Enabled := false;
  QRLabel29.Enabled := false;

  if (Recepcija_prm='PALACE') AND (tblSQL_PeriodObrVRSTA_STORITVE.AsInteger=1) then begin
    Noc_otroci := NocitveOtroci;

    if Noc_otroci <> 0 then begin
      QRLabel28.Caption := IntToStr(Noc_otroci);
      QRLabel27.Enabled := true;
      QRLabel28.Enabled := true;
      QRLabel29.Enabled := true;
    end;
  end;
end;

end.
