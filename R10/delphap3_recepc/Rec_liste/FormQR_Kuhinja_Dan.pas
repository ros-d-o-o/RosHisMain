unit FormQR_Kuhinja_Dan;

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, quickrpt, Qrctrls, QRExport, QRPDFFilt;

type
  TQRKuhinjaDan = class(TForm)
    PageHeader: TQRBand;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
    QRShape1: TQRShape;
    QRLabel2: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel3: TQRLabel;
    Datum_odhoda: TQRLabel;
    QRLabel9: TQRLabel;
    Naziv_obrate: TQRLabel;
    PageFooter: TQRBand;
    QRDateTime: TQRSysData;
    QuickReport: TQuickRep;
    QRLabel1: TQRLabel;
    SkupajSoba: TQRBand;
    Soba: TQRDBText;
    QRStevGostov: TQRLabel;
    QRRojstniDan: TQRLabel;
    QRZ_V_soba: TQRLabel;
    QRZ_M_soba: TQRLabel;
    QRK_V_soba: TQRLabel;
    QRK_M_soba: TQRLabel;
    QRV_V_soba: TQRLabel;
    QRV_M_soba: TQRLabel;
    QROdhod: TQRLabel;
    SkupajObroki: TQRBand;
    QRShape2: TQRShape;
    QRLabel8: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel18: TQRLabel;
    QRStGostSkup: TQRLabel;
    QRZ_V_skup: TQRLabel;
    QRZ_M_skup: TQRLabel;
    QRK_V_skup: TQRLabel;
    QRK_M_skup: TQRLabel;
    QRV_V_skup: TQRLabel;
    QRV_M_skup: TQRLabel;
    QRDrzave: TQRLabel;
    QRLabel19: TQRLabel;
    QRRestav: TQRLabel;
    SubDetailSobe: TQRSubDetail;
    SobaGosta: TQRDBText;
    Rojstni_Dan: TQRDBText;
    Zajtrki: TQRDBText;
    Kosila: TQRDBText;
    Vecerje: TQRDBText;
    Datum_odh: TQRDBText;
    SubDetailObroki: TQRSubDetail;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    GroupFooterBand1: TQRBand;
    QRShape3: TQRShape;
    QRLabel21: TQRLabel;
    QRExpr1: TQRExpr;
    QRBand1: TQRBand;
    QRLabel22: TQRLabel;
    QRSubDetail1: TQRSubDetail;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRBand2: TQRBand;
    QRShape4: TQRShape;
    QRLabel23: TQRLabel;
    QRExpr2: TQRExpr;
    QRBand3: TQRBand;
    QRLabel24: TQRLabel;
    QRSubDetail2: TQRSubDetail;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRBand4: TQRBand;
    QRShape5: TQRShape;
    QRLabel25: TQRLabel;
    QRExpr3: TQRExpr;
    GroupHeaderBand2: TQRBand;
    QRLabel26: TQRLabel;
    SubDetailNapoved: TQRSubDetail;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    GroupFooterBand2: TQRBand;
    QRShape6: TQRShape;
    QRLabel27: TQRLabel;
    QRExpr4: TQRExpr;
    QRExpr5: TQRExpr;
    QRDBText10: TQRDBText;
    QRDBText11: TQRDBText;
    QRExpr6: TQRExpr;
    QRExpr7: TQRExpr;
    QRLabel28: TQRLabel;
    QRLabel29: TQRLabel;
    QRLabel30: TQRLabel;
    QRLabel31: TQRLabel;
    QRLabel32: TQRLabel;
    QRLabel33: TQRLabel;
    QRLabel34: TQRLabel;
    QRLabel35: TQRLabel;
    QRLabel36: TQRLabel;
    QRLabel37: TQRLabel;
    QRLabel38: TQRLabel;
    QRLabel39: TQRLabel;
    QRLabel40: TQRLabel;
    QRDBText12: TQRDBText;
    QRDBText13: TQRDBText;
    QRDBText14: TQRDBText;
    QRDBText15: TQRDBText;
    QRDBText16: TQRDBText;
    QRDBText17: TQRDBText;
    QRExpr8: TQRExpr;
    QRExpr9: TQRExpr;
    QRExpr10: TQRExpr;
    QRExpr11: TQRExpr;
    QRExpr12: TQRExpr;
    QRExpr13: TQRExpr;
    QRShape7: TQRShape;
    QRDieta: TQRLabel;
    QRShape8: TQRShape;
    QROtrokProc: TQRLabel;
    QRFF_skup: TQRLabel;
    QRD_skup: TQRLabel;
    QRBand5: TQRBand;
    QRLabel41: TQRLabel;
    QRLabel42: TQRLabel;
    QRLabel43: TQRLabel;
    QRLabel44: TQRLabel;
    QRSubDetail3: TQRSubDetail;
    QRDBText25: TQRDBText;
    QRDBText26: TQRDBText;
    QRDBText27: TQRDBText;
    QRDBText28: TQRDBText;
    QRBand6: TQRBand;
    QRShape9: TQRShape;
    QRLabel45: TQRLabel;
    QRExpr14: TQRExpr;
    QRExpr15: TQRExpr;
    QRExpr16: TQRExpr;
    QRDBText18: TQRDBText;
    QRDBText19: TQRDBText;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    QRDBText20: TQRDBText;
    QRBand7: TQRBand;
    QRSubOpombe: TQRSubDetail;
    QRDBText21: TQRDBText;
    QRDBText22: TQRDBText;
    GroupHeaderBand3: TQRBand;
    QRLabel46: TQRLabel;
    QRGroup2: TQRGroup;
    QRDBText23: TQRDBText;
    procedure Naziv_obratePrint(sender: TObject; var Value: string);
    procedure Datum_odhodaPrint(sender: TObject; var Value: string);
    procedure DetailBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure SkupajSobaBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure SkupajSobaAfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure SkupajObrokiBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QuickReportBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure QuickReportNeedData(Sender: TObject; var MoreData: Boolean);
    procedure SobaPrint(sender: TObject; var Value: String);
  private
    { Private declarations }
    FPrvic : Boolean;
    StevGostov,StGostovSkup,
    Z_V_soba,K_V_soba,V_V_soba,
    Z_M_soba,K_M_soba,V_M_soba,
    Z_V_skup,K_V_skup,V_V_skup,
    Z_M_skup,K_M_skup,V_M_skup,
    FF_skup, D_skup : LongInt;
    RojstniDan,Odhod,Drzave,Restav,Dieta,OtrokProc : string[30];
  public
    { Public declarations }
  end;

var
  QRKuhinjaDan: TQRKuhinjaDan;

  procedure TiskajPorociloKihinji;

implementation

uses DataListe, Global_params, DataSQL, AppGlob, FormKuhinja_Dan;

{$R *.DFM}

procedure TiskajPorociloKihinji;
var
  TipProstora : LongInt;
begin
  with QRKuhinjaDan do begin
    with dmListe do begin
{      TipProstora := 1;
      try
        dmSQL.Query('select Min(TIP_PROSTOR_ID) as Tip from inverti '+
                    'where inverti.prostor_id=0 '+
                     ' and inverti.OBRAT_ID = '+IntToStr(TekociObrat)+
                     ' and inverti.datum >= '+FormatSQLDate(DatumDo)+
                     ' and inverti.datum <= '+FormatSQLDate(DatumDo), 'dbRecepc');
        if not dmSQL.Prazno then
          TipProstora := dmSQL.SQL.FieldByName('TIP').AsInteger;
      except
      end; }

//   !!!!!!!! 01.12.2021
//      sqlNapovedKuh_dan.Close;
//      sqlNapovedKuh_dan.ParamByName('OdObrat').AsInteger := frmKuhinjaDan.OdObrata;
//      sqlNapovedKuh_dan.ParamByName('DoObrat').AsInteger := frmKuhinjaDan.DoObrata;
//      sqlNapovedKuh_dan.paramByName('Kat').AsInteger := frmKuhinjaDan.IzbranaKat;
////      sqlNapovedKuh_dan.ParamByName('TipP').AsInteger := TipProstora;
//      sqlNapovedKuh_dan.ParamByName('DatR_Od').AsDateTime := DatumDo;
//      sqlNapovedKuh_dan.ParamByName('DatR_Do').AsDateTime := DatumDo;
//      sqlNapovedKuh_dan.ParamByName('DatDanes').AsDateTime := Date;
//      sqlNapovedKuh_dan.Prepare;
//      sqlNapovedKuh_dan.Open;
//
//      if DieteSifrant_prm then begin
//        sqlDiete.Close;
//        sqlDiete.paramByName('OdObrat').AsInteger:=frmKuhinjaDan.OdObrata;
//        sqlDiete.paramByName('DoObrat').AsInteger:=frmKuhinjaDan.DoObrata;
//        sqlDiete.paramByName('Datum').AsDateTime:=DatumDo;
//        sqlDiete.Open;
//
//        QRBand5.Enabled := true;
//        QRSubDetail3.Enabled := true;
//        QRBand6.Enabled := true;
//
//        if NazivDiete_prm <> 'Dieta' then
//          QRLabel41.Caption := 'PREGLED ' + NazivDiete_prm;
//        if Recepcija_prm='KRKA_ZDR' then begin
//          QRLabel42.Enabled := false;
//          QRLabel43.Enabled := false;
//          QRLabel44.Enabled := false;
//          QRDBText27.Enabled := false;
//          QRDBText28.Enabled := false;
//          QRExpr15.Enabled := false;
//          QRExpr16.Enabled := false;
//          QRBand5.Height := 40;
//          QRDBText26.DataField := 'KOLICINA';
//          QRExpr14.Expression := 'SUM(sqlDiete.KOLICINA)';
//        end;
//
//      end
//      else begin
//        QRBand5.Enabled := false;
//        QRSubDetail3.Enabled := false;
//        QRBand6.Enabled := false;
//      end;
//
//      QRDBText18.Enabled := KuhinjaDodatniObr_prm;
//      QRDBText19.Enabled := KuhinjaDodatniObr_prm;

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

procedure TQRKuhinjaDan.QuickReportBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  FPrvic := true;
  StevGostov := 0;
  StGostovSkup := 0;
  Z_V_soba := 0;  K_V_soba := 0;  V_V_soba := 0;
  Z_M_soba := 0;  K_M_soba := 0;  V_M_soba := 0;
  Z_V_skup := 0;  K_V_skup := 0;  V_V_skup := 0;
  Z_M_skup := 0;  K_M_skup := 0;  V_M_skup := 0;
  FF_skup  := 0;  D_skup   := 0;
  RojstniDan := '';
  OtrokProc := '';
  Odhod := '';
  Drzave := '';
  Restav := '';
  Dieta := '';

  QRFF_skup.Enabled := ObdelajFlambe_prm;
  QRD_skup.Enabled := ObdelajDiete_prm;

  if (Recepcija_prm<>'PALACE') {OR (Recepcija_prm='KRKA_ZDR') OR (Recepcija_prm='DOBRNA')} then begin
    QRLabel28.Enabled := false;
    QRLabel29.Enabled := false;
    QRLabel34.Enabled := false;
    QRLabel35.Enabled := false;
    QRLabel36.Enabled := false;
    QRLabel37.Enabled := false;
    QRLabel38.Enabled := false;
    QRLabel39.Enabled := false;
    QRDBText12.Enabled := false;
    QRDBText13.Enabled := false;
    QRDBText14.Enabled := false;
    QRDBText15.Enabled := false;
    QRDBText16.Enabled := false;
    QRDBText17.Enabled := false;
    QRExpr8.Enabled := false;
    QRExpr9.Enabled := false;
    QRExpr10.Enabled := false;
    QRExpr11.Enabled := false;
    QRExpr12.Enabled := false;
    QRExpr13.Enabled := false;
  end;


  QRSubOpombe.Enabled := g_ModulOpombe OR (Recepcija_prm='ADRIA');
  SubDetailObroki.Enabled := (Recepcija_prm='KRKA_ZDR');
end;

procedure TQRKuhinjaDan.Naziv_obratePrint(sender: TObject; var Value: string);
begin
  with dmListe do
    Value := frmKuhinjaDan.cbRestavracija.Text;
//    if VecKategorij_prm AND (frmKuhinjaDan.IzbranaKat<>0) then
//      Value := NazivKategorije(frmKuhinjaDan.IzbranaKat)
//    else
//      Value := NazivObrata(frmKuhinjaDan.OdObrata);
end;

procedure TQRKuhinjaDan.Datum_odhodaPrint(sender: TObject; var Value: string);
begin
  with dmListe do
    Value := DateToStr(DatumDo);
end;

procedure TQRKuhinjaDan.DetailBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);

  procedure PostaviOpisDrzav;
  var
    Drz : string;
  begin
    with dmListe do begin
      Drz := Trim(frmKuhinjaDan.sqlKuhinjaDRZAVA.AsString);

      if Pos(Drz,Drzave) = 0 then begin
        if Length(Drzave) = 0 then
          Drzave := Drz
        else
          Drzave := Drzave + ',' + Drz;
      end;
    end;
  end;

begin
  with dmListe do begin

    PrintBand := false;

    if frmKuhinjaDan.sqlKuhinjaPRIJAVA_ID.AsInteger = 0 then Exit;

    Inc(StevGostov);
    Inc(StGostovSkup);

    if frmKuhinjaDan.sqlKuhinjaOtrok.AsString = 'DA' then begin
      Z_M_soba := Z_M_soba + frmKuhinjaDan.sqlKuhinjaZ.AsInteger;
      K_M_soba := K_M_soba + frmKuhinjaDan.sqlKuhinjaK.AsInteger;
      V_M_soba := V_M_soba + frmKuhinjaDan.sqlKuhinjaV.AsInteger;

      Z_M_skup := Z_M_skup + frmKuhinjaDan.sqlKuhinjaZ.AsInteger;
      K_M_skup := K_M_skup + frmKuhinjaDan.sqlKuhinjaK.AsInteger;
      V_M_skup := V_M_skup + frmKuhinjaDan.sqlKuhinjaV.AsInteger;
    end
    else begin
      Z_V_soba := Z_V_soba + frmKuhinjaDan.sqlKuhinjaZ.AsInteger;
      K_V_soba := K_V_soba + frmKuhinjaDan.sqlKuhinjaK.AsInteger;
      V_V_soba := V_V_soba + frmKuhinjaDan.sqlKuhinjaV.AsInteger;

      Z_V_skup := Z_V_skup + frmKuhinjaDan.sqlKuhinjaZ.AsInteger;
      K_V_skup := K_V_skup + frmKuhinjaDan.sqlKuhinjaK.AsInteger;
      V_V_skup := V_V_skup + frmKuhinjaDan.sqlKuhinjaV.AsInteger;
    end;

//    if tblPrijave_obrFLAMBE.AsString = '1' then
//      Inc(FF_skup);
//
//    if tblPrijave_obrDIETA.AsString = '1' then
//      Inc(D_skup);
//
    if frmKuhinjaDan.sqlKuhinjaRojstniDan.AsString = 'DA' then
      RojstniDan := 'DA';

//    if (tblPrijave_obrProcent.AsFloat<>0) AND (OtrokProc='') then
//      OtrokProc := FormatFloat('##,###,##0',tblPrijave_obrProcent.AsFloat) + '%';

    if frmKuhinjaDan.sqlKuhinjaDatumOdh.AsDateTime = DatumDo then
      Odhod := Odhod_Stat_str
    else if Int(frmKuhinjaDan.sqlKuhinjaDATUMPRIH.AsDateTime) = DatumDo then
      Odhod := Prihod_Stat_str;


    if Restav = '' then begin
      if frmKuhinjaDan.sqlKuhinjaTIP_OBROKA_V.AsString<>'' then
        Restav := frmKuhinjaDan.sqlKuhinjaTIP_OBROKA_V.AsString
      else if frmKuhinjaDan.sqlKuhinjaTIP_OBROKA_K.AsString<>'' then
        Restav := frmKuhinjaDan.sqlKuhinjaTIP_OBROKA_K.AsString
      else if frmKuhinjaDan.sqlKuhinjaTIP_OBROKA_Z.AsString<>'' then
        Restav := frmKuhinjaDan.sqlKuhinjaTIP_OBROKA_Z.AsString;
    end;

    if ObdelajDiete_prm and (frmKuhinjaDan.sqlKuhinjaDietaOpis.AsString <> '') then begin
      if (Dieta = '')   then
        Dieta := frmKuhinjaDan.sqlKuhinjaDietaOpis.AsString
      else if Dieta <> frmKuhinjaDan.sqlKuhinjaDietaOpis.AsString then
        Dieta := NazivDiete_prm;
    end;

//    if tblPrijave_obr['Restavracija'] <> '' then begin
//      {if Recepcija_prm = 'PALACE' then
//        Restav := 'flambe'
//      else}
//        Restav := NazivFlambe_prm;
//    end;

//    if (tblPrijave_obr['DietaOpis'] <> '') AND (Dieta='') then
//      Dieta := tblPrijave_obr['DietaOpis'];
////      Dieta := NazivDiete_prm;

    PostaviOpisDrzav;
  end;
end;

procedure TQRKuhinjaDan.SkupajSobaBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  if StevGostov <> 0 then begin
    QRStevGostov.Caption := IntToStr(StevGostov);
    QRRojstniDan.Caption := RojstniDan;
    QRZ_V_soba.Caption := IntToStr(Z_V_soba);
    QRZ_M_soba.Caption := IntToStr(Z_M_soba);
    QRK_V_soba.Caption := IntToStr(K_V_soba);
    QRK_M_soba.Caption := IntToStr(K_M_soba);
    QRV_V_soba.Caption := IntToStr(V_V_soba);
    QRV_M_soba.Caption := IntToStr(V_M_soba);
    QROtrokProc.Caption := OtrokProc;
    QROdhod.Caption := Odhod;
    QRRestav.Caption := Restav;
    QRDieta.Caption := Dieta;
    QRDrzave.Caption := Drzave;
    QRShape8.Enabled := false;
  end
  else begin
    QRStevGostov.Caption := '';
    QRRojstniDan.Caption := '';
    QRZ_V_soba.Caption := '';
    QRZ_M_soba.Caption := '';
    QRK_V_soba.Caption := '';
    QRK_M_soba.Caption := '';
    QRV_V_soba.Caption := '';
    QRV_M_soba.Caption := '';
    QROtrokProc.Caption := '';
    QROdhod.Caption := '';
    QRRestav.Caption := '';
    QRDieta.Caption := '';
    QRDrzave.Caption := '';
    QRShape8.Enabled := true;
  end;

  if (Recepcija_prm = 'DOBRNA') OR (Recepcija_prm = 'KRKA_ZDR') OR (Recepcija_prm = 'DELFIN') then
    Sender.Font.Size := 10;

  if (Recepcija_prm = 'KRKA_ZDR') then begin
    Soba.Font.Size := 10;
    Soba.Font.Style :=[fsBold];
  end;
end;

procedure TQRKuhinjaDan.SkupajSobaAfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
  StevGostov := 0;
  Z_V_soba := 0;  K_V_soba := 0;  V_V_soba := 0;
  Z_M_soba := 0;  K_M_soba := 0;  V_M_soba := 0;
  RojstniDan := '';
  OtrokProc := '';
  Odhod := '';
  Drzave := '';
  Restav := '';
  Dieta := '';
end;

procedure TQRKuhinjaDan.SkupajObrokiBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  QRStGostSkup.Caption := IntToStr(StGostovSkup);
  QRZ_V_skup.Caption := IntToStr(Z_V_skup);
  QRZ_M_skup.Caption := IntToStr(Z_M_skup);
  QRK_V_skup.Caption := IntToStr(K_V_skup);
  QRK_M_skup.Caption := IntToStr(K_M_skup);
  QRV_V_skup.Caption := IntToStr(V_V_skup);
  QRV_M_skup.Caption := IntToStr(V_M_skup);

  if FF_skup <> 0 then
    QRFF_skup.Caption := IntToStr(FF_skup)
  else
    QRFF_skup.Caption := '';

  if D_skup <> 0 then
    QRD_skup.Caption := IntToStr(D_skup)
  else
    QRD_skup.Caption := '';

  if (Recepcija_prm = 'DOBRNA') OR (Recepcija_prm = 'KRKA_ZDR') OR (Recepcija_prm = 'DELFIN') then
    Sender.Font.Size := 10;

end;

{---- rezime obrokov po državah ---------

select DRZAVA.OZNAKA,DRZAVA.NAZIV,count(PRIJAVA_OBROKI.PRIJAVA_ID) as Gostov,
	   sum(PRIJAVA_OBROKI.KOLICINA_Z) as Zajtrki,
	   sum(PRIJAVA_OBROKI.KOLICINA_K) as Kosila,
	   sum(PRIJAVA_OBROKI.KOLICINA_V) as Vecerje
from PRIJAVA_OBROKI,PRIJAVA,GOST,DRZAVA
where PRIJAVA_OBROKI.PRIJAVA_ID=PRIJAVA.PRIJAVA_ID and
	  PRIJAVA.OBRAT_ID=2101011 and
	  PRIJAVA.GOST_ID=GOST.GOST_ID and
	  GOST.DRZAVA_ID=DRZAVA.DRZAVA_ID and
	  PRIJAVA_OBROKI.OBRAT_ID=2101011 and
	  PRIJAVA_OBROKI.DATUM=to_date('18.01.2000','dd.mm.yyyy')
group by DRZAVA.OZNAKA,DRZAVA.NAZIV
order by DRZAVA.OZNAKA
-----------------------------------------}

procedure TQRKuhinjaDan.QuickReportNeedData(Sender: TObject;
  var MoreData: Boolean);
begin
  MoreData := FPrvic;
  FPrvic := False;
end;

procedure TQRKuhinjaDan.SobaPrint(sender: TObject; var Value: String);
begin
{  if Recepcija_prm='CATEZ' then
    if dmListe.tblPrijave_obrTIP_PROSTOR_ID.AsInteger in [1] then
      Soba.Font.Style := [fsBold]
    else
      Soba.Font.Style := [];}
end;

end.
