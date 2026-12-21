unit FormQR_Kuhinja_DanPregled;

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, quickrpt, Qrctrls, QRExport, QRPDFFilt;

type
  TQRKuhinjaDanPregled = class(TForm)
    PageHeader: TQRBand;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
    QRShape1: TQRShape;
    QRLabel2: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel3: TQRLabel;
    Datum_odhoda: TQRLabel;
    QRLabel9: TQRLabel;
    Naziv_obrate: TQRLabel;
    PageFooter: TQRBand;
    QRDateTime: TQRSysData;
    QuickReport: TQuickRep;
    QRLabel1: TQRLabel;
    SkupajObroki: TQRBand;
    QRShape2: TQRShape;
    QRLabel8: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel14: TQRLabel;
    QRStGostSkup: TQRLabel;
    QRZ_V_skup: TQRLabel;
    QRZ_M_skup: TQRLabel;
    QRK_V_skup: TQRLabel;
    QRK_M_skup: TQRLabel;
    QRV_V_skup: TQRLabel;
    QRV_M_skup: TQRLabel;
    QRLabel19: TQRLabel;
    SubDetailSobe: TQRSubDetail;
    SobaGosta: TQRDBText;
    Rojstni_Dan: TQRDBText;
    Zajtrki: TQRDBText;
    Kosila: TQRDBText;
    Vecerje: TQRDBText;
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
    QRDBText18: TQRDBText;
    QRDBText19: TQRDBText;
    QRDBText20: TQRDBText;
    QRDBText21: TQRDBText;
    QRDBText22: TQRDBText;
    QRDBText23: TQRDBText;
    QRDBText24: TQRDBText;
    QRLabel41: TQRLabel;
    QRLabel42: TQRLabel;
    QRBand5: TQRBand;
    QRLabel6: TQRLabel;
    QRSubDetail3: TQRSubDetail;
    QRDBText25: TQRDBText;
    QRDBText26: TQRDBText;
    QRBand6: TQRBand;
    QRShape8: TQRShape;
    QRLabel13: TQRLabel;
    QRExpr14: TQRExpr;
    QRDBText27: TQRDBText;
    QRDBText28: TQRDBText;
    QRExpr15: TQRExpr;
    QRExpr16: TQRExpr;
    QRLabel17: TQRLabel;
    QRLabel18: TQRLabel;
    QRLabel43: TQRLabel;
    QRShape9: TQRShape;
    QRDBText29: TQRDBText;
    QRLabel44: TQRLabel;
    QRFF_skup: TQRLabel;
    QRD_skup: TQRLabel;
    QRDBText30: TQRDBText;
    QRDBText31: TQRDBText;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    QRGroup2: TQRGroup;
    QRDBText32: TQRDBText;
    procedure Naziv_obratePrint(sender: TObject; var Value: string);
    procedure Datum_odhodaPrint(sender: TObject; var Value: string);
    procedure DetailBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure SkupajObrokiBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QuickReportBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure QuickReportNeedData(Sender: TObject; var MoreData: Boolean);
    procedure FormCreate(Sender: TObject);
    procedure SobaGostaPrint(sender: TObject; var Value: String);
    procedure QRDBText23Print(sender: TObject; var Value: string);
  private
    { Private declarations }
    FPrvic : Boolean;
    StevGostov,StGostovSkup,
    Z_V_soba,K_V_soba,V_V_soba,
    Z_M_soba,K_M_soba,V_M_soba,
    Z_V_skup,K_V_skup,V_V_skup,
    Z_M_skup,K_M_skup,V_M_skup,
    FF_skup, D_skup : LongInt;
    RojstniDan,Odhod,Drzave,Restav,Dieta : string[10];
  public
    { Public declarations }
  end;

var
  QRKuhinjaDanPregled: TQRKuhinjaDanPregled;

  procedure TiskajPregledZaKuhinjo;

implementation

uses DataListe, Global_params, DataSQL, AppGlob, FormKuhinja_Dan;

{$R *.DFM}

procedure TiskajPregledZaKuhinjo;
var
  TipProstora : LongInt;
begin
  with QRKuhinjaDanPregled do begin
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
      end;   }

//      sqlNapovedKuh_dan.Close;
//      sqlNapovedKuh_dan.ParamByName('OdObrat').AsInteger := frmKuhinja.OdObrata;
//      sqlNapovedKuh_dan.ParamByName('DoObrat').AsInteger := frmKuhinja.DoObrata;
//      sqlNapovedKuh_dan.paramByName('Kat').AsInteger:=frmKuhinja.IzbranaKat;
//      sqlNapovedKuh_dan.ParamByName('DatR_Od').AsDateTime := DatumDo;
//      sqlNapovedKuh_dan.ParamByName('DatR_Do').AsDateTime := DatumDo;
//      sqlNapovedKuh_dan.ParamByName('DatDanes').AsDateTime := Date;
//      sqlNapovedKuh_dan.Prepare;
//      sqlNapovedKuh_dan.Open;
//
//      if DieteSifrant_prm then begin
//        sqlDiete.Close;
//        sqlDiete.paramByName('OdObrat').AsInteger:=frmKuhinja.OdObrata;
//        sqlDiete.paramByName('DoObrat').AsInteger:=frmKuhinja.DoObrata;
//        sqlDiete.paramByName('Datum').AsDateTime:=DatumDo;
//        sqlDiete.Open;
//
//        QRBand5.Enabled := true;
//        QRSubDetail3.Enabled := true;
//        QRBand6.Enabled := true;
//
//        if NazivDiete_prm <> 'Dieta' then
//          QRLabel6.Caption := 'PREGLED ' + NazivDiete_prm;
//        if Recepcija_prm='KRKA_ZDR' then begin
//          QRLabel17.Enabled := false;
//          QRLabel18.Enabled := false;
//          QRLabel43.Enabled := false;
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
//        QRBand5.Enabled := true;
//        QRSubDetail3.Enabled := true;
//        QRBand6.Enabled := true;
//      end;
//
//      QRDBText30.Enabled := KuhinjaDodatniObr_prm;
//      QRDBText31.Enabled := KuhinjaDodatniObr_prm;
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

procedure TQRKuhinjaDanPregled.QRDBText23Print(sender: TObject;
  var Value: string);
begin
  if Value='' then begin
    if frmKuhinjaDan.sqlKuhinjaTIP_OBROKA_V.AsString<>'' then
      Value := frmKuhinjaDan.sqlKuhinjaTIP_OBROKA_V.AsString
    else if frmKuhinjaDan.sqlKuhinjaTIP_OBROKA_K.AsString<>'' then
      Value := frmKuhinjaDan.sqlKuhinjaTIP_OBROKA_K.AsString
    else if frmKuhinjaDan.sqlKuhinjaTIP_OBROKA_Z.AsString<>'' then
      Value := frmKuhinjaDan.sqlKuhinjaTIP_OBROKA_Z.AsString;
  end;

end;

procedure TQRKuhinjaDanPregled.QuickReportBeforePrint(Sender: TCustomQuickRep;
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

  QRLabel29.Caption := NazivFlambe_prm;

  if (Recepcija_prm = 'DOBRNA') OR (Recepcija_prm = 'KRKA_ZDR') OR (Recepcija_prm = 'DELFIN') then
    SubDetailSobe.Font.Size := 10;

  if (Recepcija_prm = 'KRKA_ZDR') OR (Recepcija_prm = 'DELFIN') then begin
    SobaGosta.Font.Size := 10;
    SobaGosta.Font.Style :=[fsBold];
  end;

end;

procedure TQRKuhinjaDanPregled.Naziv_obratePrint(sender: TObject; var Value: string);
begin
  with dmListe do
    Value := frmKuhinjaDan.cbRestavracija.Text;
//    if VecKategorij_prm AND (frmKuhinja.IzbranaKat<>0) then
//      Value := NazivKategorije(frmKuhinja.IzbranaKat)
//    else
//      Value := NazivObrata(frmKuhinja.OdObrata);
end;

procedure TQRKuhinjaDanPregled.Datum_odhodaPrint(sender: TObject; var Value: string);
begin
  with dmListe do
    Value := DateToStr(DatumDo);
end;

procedure TQRKuhinjaDanPregled.DetailBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);

  procedure PostaviOpisDrzav;
  var
    Drz : string;
  begin
    with dmListe do begin
      Drz := Trim(tblPrijave_obrDRZAVA.AsString);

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
    QRShape9.Enabled := false;
    Zajtrki.Enabled := true;
    Kosila.Enabled := true;
    Vecerje.Enabled := true;

    if frmKuhinjaDan.sqlKuhinjaPRIJAVA_ID.AsInteger = 0 then begin
      QRShape9.Enabled := true;
      Zajtrki.Enabled := false;
      Kosila.Enabled := false;
      Vecerje.Enabled := false;
      Exit;
    end;

    Inc(StevGostov);
    Inc(StGostovSkup);

    if frmKuhinjaDan.sqlKuhinja['Otrok'] = 'DA' then begin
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

//    if frmKuhinjaDan.sqlKuhinjaFLAMBE.AsString = '1' then
//      Inc(FF_skup);
//
//    if frmKuhinjaDan.sqlKuhinjaDIETA.AsString = '1' then
//      Inc(D_skup);

    if frmKuhinjaDan.sqlKuhinja['RojstniDan'] = 'DA' then
      RojstniDan := 'DA';

    if frmKuhinjaDan.sqlKuhinja['DatumOdh'] = DatumDo then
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
      Dieta := frmKuhinjaDan.sqlKuhinjaDietaOpis.AsString;
    end;

    PostaviOpisDrzav;
  end;

end;

procedure TQRKuhinjaDanPregled.SkupajObrokiBeforePrint(Sender: TQRCustomBand;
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

procedure TQRKuhinjaDanPregled.QuickReportNeedData(Sender: TObject;
  var MoreData: Boolean);
begin
  MoreData := FPrvic;
  FPrvic := False;
end;

procedure TQRKuhinjaDanPregled.FormCreate(Sender: TObject);
begin
  if DieteSifrant_prm then begin
  {  QRLabel10.Enabled := false;
    QRDBText18.Enabled := false; }

    QRDBText29.Left := QRDBText29.Left - 50;
    QRDBText19.Left := QRDBText19.Left - 50;
    QRDBText20.Left := QRDBText20.Left - 50;
    QRDBText21.Left := QRDBText21.Left - 50;
    Rojstni_Dan.Left := Rojstni_Dan.Left - 50;
    QRDBText22.Left := QRDBText22.Left - 50;
    Zajtrki.Left := Zajtrki.Left - 50;
    Kosila.Left := Kosila.Left - 50;
    Vecerje.Left := Vecerje.Left - 50;
    QRDBText23.Left := QRDBText23.Left - 50;
    QRDBText24.Left := QRDBText24.Left - 50;

    QRDBText24.Width := QRDBText24.Width + 50;

    QRLabel44.Left := QRLabel44.Left - 50;
    QRLabel19.Left := QRLabel19.Left - 50;
    QRLabel11.Left := QRLabel11.Left - 50;
    QRLabel12.Left := QRLabel12.Left - 50;
    QRLabel1.Left := QRLabel1.Left - 50;
    QRLabel14.Left := QRLabel14.Left - 50;
    QRLabel4.Left := QRLabel4.Left - 50;
    QRLabel5.Left := QRLabel5.Left - 50;
    QRLabel7.Left := QRLabel7.Left - 50;

    QRLabel41.Left := QRLabel41.Left - 50;
    QRZ_V_skup.Left := QRZ_V_skup.Left - 50;
    QRK_V_skup.Left := QRK_V_skup.Left - 50;
    QRV_V_skup.Left := QRV_V_skup.Left - 50;
    QRLabel42.Left := QRLabel42.Left - 50;
    QRZ_M_skup.Left := QRZ_M_skup.Left - 50;
    QRK_M_skup.Left := QRK_M_skup.Left - 50;
    QRV_M_skup.Left := QRV_M_skup.Left - 50;
    QRFF_skup.Left := QRFF_skup.Left - 50;
    QRD_skup.Left := QRD_skup.Left - 50;
  end;
end;

procedure TQRKuhinjaDanPregled.SobaGostaPrint(sender: TObject;
  var Value: String);
begin
{  if Recepcija_prm='CATEZ' then
    if dmListe.tblPrijave_obrTIP_PROSTOR_ID.AsInteger in [1] then
      SobaGosta.Font.Style := [fsBold]
    else
      SobaGosta.Font.Style := [];}
end;

end.
