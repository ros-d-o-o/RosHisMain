unit FormQR_Kuhinja_dan_Stolpic;

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, quickrpt, Qrctrls, QRExport, QRPDFFilt;

type
  TQRKuhinjaDan_stolpic = class(TForm)
    PageHeader: TQRBand;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
    QRLabel3: TQRLabel;
    Datum_odhoda: TQRLabel;
    QRLabel9: TQRLabel;
    Naziv_obrate: TQRLabel;
    PageFooter: TQRBand;
    QRDateTime: TQRSysData;
    QuickReport: TQuickRep;
    GrupSobe: TQRGroup;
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
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRStGostSkup: TQRLabel;
    QRZ_V_skup: TQRLabel;
    QRZ_M_skup: TQRLabel;
    QRK_V_skup: TQRLabel;
    QRK_M_skup: TQRLabel;
    QRV_V_skup: TQRLabel;
    QRV_M_skup: TQRLabel;
    QRDieta: TQRLabel;
    QRShape8: TQRShape;
    QRBand5: TQRBand;
    QRLabel19: TQRLabel;
    QRLabel28: TQRLabel;
    QRLabel34: TQRLabel;
    QRLabel35: TQRLabel;
    QRLabel36: TQRLabel;
    QRLabel37: TQRLabel;
    QRShape9: TQRShape;
    QRLabel29: TQRLabel;
    QRLabel38: TQRLabel;
    QRLabel39: TQRLabel;
    QRLabel41: TQRLabel;
    QRBand2: TQRBand;
    SobaGosta: TQRDBText;
    Rojstni_Dan: TQRDBText;
    Zajtrki: TQRDBText;
    Kosila: TQRDBText;
    Vecerje: TQRDBText;
    Datum_odh: TQRDBText;
    QRLabel26: TQRLabel;
    QRLabel30: TQRLabel;
    QRLabel31: TQRLabel;
    QRLabel32: TQRLabel;
    QRLabel33: TQRLabel;
    QRShape1: TQRShape;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRPostrez: TQRLabel;
    QRGroup1: TQRGroup;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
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
  private
    { Private declarations }
    FPrvic : Boolean;
    StevGostov,StGostovSkup,
    Z_V_soba,K_V_soba,V_V_soba,
    Z_M_soba,K_M_soba,V_M_soba,
    Z_V_skup,K_V_skup,V_V_skup,
    Z_M_skup,K_M_skup,V_M_skup : LongInt;
    Restav_cnt : LongInt;
    RojstniDan,Odhod,Drzave,Restav,Postrez : string[10];
    Dieta : string[14];
  public
    { Public declarations }
  end;

var
  QRKuhinjaDan_stolpic: TQRKuhinjaDan_stolpic;

  procedure TiskajPorociloKihinji_stolpic;

implementation

uses DataListe, Global_params, DataSQL, AppGlob, FormKuhinja, FormKuhinja_Dan;

{$R *.DFM}

procedure TiskajPorociloKihinji_stolpic;
var
  TipProstora : LongInt;
begin
  with QRKuhinjaDan_stolpic do begin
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
      end;    }

//      sqlNapovedKuh_dan.Close;
//      sqlNapovedKuh_dan.ParamByName('OdObrat').AsInteger := frmKuhinja.OdObrata;
//      sqlNapovedKuh_dan.ParamByName('DoObrat').AsInteger := frmKuhinja.DoObrata;
//      sqlNapovedKuh_dan.paramByName('Kat').AsInteger:=frmKuhinja.IzbranaKat;
//      sqlNapovedKuh_dan.ParamByName('DatR_Od').AsDateTime := DatumDo;
//      sqlNapovedKuh_dan.ParamByName('DatR_Do').AsDateTime := DatumDo;
//      sqlNapovedKuh_dan.ParamByName('DatDanes').AsDateTime := Date;
//      sqlNapovedKuh_dan.Prepare;
//      sqlNapovedKuh_dan.Open;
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

procedure TQRKuhinjaDan_stolpic.QuickReportBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  FPrvic := true;
  StevGostov := 0;
  StGostovSkup := 0;
  Z_V_soba := 0;  K_V_soba := 0;  V_V_soba := 0;
  Z_M_soba := 0;  K_M_soba := 0;  V_M_soba := 0;
  Z_V_skup := 0;  K_V_skup := 0;  V_V_skup := 0;
  Z_M_skup := 0;  K_M_skup := 0;  V_M_skup := 0;
  RojstniDan := '';
  Odhod := '';
  Drzave := '';
  Restav_cnt := 0;
  Restav := '';
  Dieta := '';
  Postrez := '';
end;

procedure TQRKuhinjaDan_stolpic.Naziv_obratePrint(sender: TObject; var Value: string);
begin
  with dmListe do
    Value := frmKuhinjaDan.cbRestavracija.Text;
//    if VecKategorij_prm AND (frmKuhinja.IzbranaKat<>0) then
//      Value := NazivKategorije(frmKuhinja.IzbranaKat)
//    else
//      Value := NazivObrata(frmKuhinja.OdObrata);
end;

procedure TQRKuhinjaDan_stolpic.Datum_odhodaPrint(sender: TObject; var Value: string);
begin
  with dmListe do
    Value := DateToStr(DatumDo);
end;

procedure TQRKuhinjaDan_stolpic.DetailBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);

  procedure PostaviOpisDrzav;
  var
    Drz : string;
  begin
    with dmListe do begin
      Drz :=  Trim(frmKuhinjaDan.sqlKuhinjaDRZAVA.AsString);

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

    if frmKuhinjaDan.sqlKuhinjaRojstniDan.AsString = 'DA' then
      RojstniDan := 'DA';

    if frmKuhinjaDan.sqlKuhinjaDatumOdh.AsDateTime = DatumDo then
      Odhod := 'Odh.'; {Odhod_Stat_str;}

//    if Restav = '' then begin
      if frmKuhinjaDan.sqlKuhinjaTIP_OBROKA_V.AsString<>'' then begin
        Restav := frmKuhinjaDan.sqlKuhinjaTIP_OBROKA_V.AsString;
        Restav_cnt := Restav_cnt + frmKuhinjaDan.sqlKuhinjaV.AsInteger;
      end
      else if frmKuhinjaDan.sqlKuhinjaTIP_OBROKA_K.AsString<>'' then begin
        Restav := frmKuhinjaDan.sqlKuhinjaTIP_OBROKA_K.AsString;
        Restav_cnt := Restav_cnt + frmKuhinjaDan.sqlKuhinjaK.AsInteger;
      end
      else if frmKuhinjaDan.sqlKuhinjaTIP_OBROKA_Z.AsString<>'' then begin
        Restav := frmKuhinjaDan.sqlKuhinjaTIP_OBROKA_Z.AsString;
        Restav_cnt := Restav_cnt + frmKuhinjaDan.sqlKuhinjaZ.AsInteger;
      end;
//    end;   !!!!!!
    if Restav <> '' then begin
      if Restav_cnt<>0 then
        Dieta := IntToStr(Restav_cnt) + ' ' + Restav
      else
        Dieta := Restav;
    end;

    if ObdelajDiete_prm and (frmKuhinjaDan.sqlKuhinjaDietaOpis.AsString <> '') then begin
      if (Dieta = '')   then
        Dieta := frmKuhinjaDan.sqlKuhinjaDietaOpis.AsString
      else if Dieta <> frmKuhinjaDan.sqlKuhinjaDietaOpis.AsString then
        Dieta := NazivDiete_prm;
    end;

//    if frmKuhinjaDan.sqlKuhinja['DietaOpis'] <> '' then
//      Dieta := NazivDiete_prm;

// ???????
//    if frmKuhinjaDan.sqlKuhinja['Postrezba'] <> '' then
//      Postrez := 'BB';

    PostaviOpisDrzav;
  end;
end;

procedure TQRKuhinjaDan_stolpic.SkupajSobaBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  QRStevGostov.Caption := '';
  QRRojstniDan.Caption := '';
  QRZ_V_soba.Caption := '';
  QRZ_M_soba.Caption := '';
  QRK_V_soba.Caption := '';
  QRK_M_soba.Caption := '';
  QRV_V_soba.Caption := '';
  QRV_M_soba.Caption := '';
  QROdhod.Caption := '';
  QRDieta.Caption := '';
  QRPostrez.Caption := '';

  if StevGostov <> 0 then begin
    QRStevGostov.Caption := IntToStr(StevGostov);
    QRRojstniDan.Caption := Restav;  //RojstniDan;
    if Z_V_soba<>0 then
      QRZ_V_soba.Caption := IntToStr(Z_V_soba);
    if Z_M_soba<>0 then
      QRZ_M_soba.Caption := IntToStr(Z_M_soba);
    if K_V_soba<>0 then
      QRK_V_soba.Caption := IntToStr(K_V_soba);
    if K_M_soba<>0 then
      QRK_M_soba.Caption := IntToStr(K_M_soba);
    if V_V_soba<>0 then
      QRV_V_soba.Caption := IntToStr(V_V_soba);
    if V_M_soba<>0 then
      QRV_M_soba.Caption := IntToStr(V_M_soba);
    QROdhod.Caption := Odhod;
    QRDieta.Caption := Dieta;
    QRPostrez.Caption := Postrez;
    //QRShape8.Enabled := false;
  end
  else begin
    //QRShape8.Enabled := true;
  end;

  if (Recepcija_prm = 'DOBRNA') OR (Recepcija_prm = 'KRKA_ZDR') OR (Recepcija_prm = 'DELFIN') then
    Sender.Font.Size := 10;

  if (Recepcija_prm = 'KRKA_ZDR') OR (Recepcija_prm = 'DELFIN') then begin
    Soba.Font.Size := 10;
    Soba.Font.Style :=[fsBold];
  end;
end;

procedure TQRKuhinjaDan_stolpic.SkupajSobaAfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
  StevGostov := 0;
  Z_V_soba := 0;  K_V_soba := 0;  V_V_soba := 0;
  Z_M_soba := 0;  K_M_soba := 0;  V_M_soba := 0;
  RojstniDan := '';
  Odhod := '';
  Drzave := '';
  Restav_cnt := 0;
  Restav := '';
  Dieta := '';
  Postrez := '';
end;

procedure TQRKuhinjaDan_stolpic.SkupajObrokiBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
var
  St_G, St_Z, St_K, St_V : LongInt;
begin
  QRStGostSkup.Caption := IntToStr(StGostovSkup);
  QRZ_V_skup.Caption := IntToStr(Z_V_skup);
  QRZ_M_skup.Caption := IntToStr(Z_M_skup);
  QRK_V_skup.Caption := IntToStr(K_V_skup);
  QRK_M_skup.Caption := IntToStr(K_M_skup);
  QRV_V_skup.Caption := IntToStr(V_V_skup);
  QRV_M_skup.Caption := IntToStr(V_M_skup);

  if (Recepcija_prm = 'DOBRNA') OR (Recepcija_prm = 'KRKA_ZDR') OR (Recepcija_prm = 'DELFIN') then
    Sender.Font.Size := 10;

  with dmListe do begin
    St_G := 0;
    St_Z := 0;
    St_K := 0;
    St_V := 0;

//    sqlNapovedKuh_dan.First;
//    while not sqlNapovedKuh_dan.Eof do begin
//
//      St_G := St_G + sqlNapovedKuh_danOSEB.AsInteger;
//      St_Z := St_Z + sqlNapovedKuh_danKOLICINA_Z.AsInteger;
//      St_K := St_K + sqlNapovedKuh_danKOLICINA_K.AsInteger;
//      St_V := St_V + sqlNapovedKuh_danKOLICINA_V.AsInteger;
//
//
//      sqlNapovedKuh_dan.Next;
//    end;

    QRLabel6.Caption := IntToStr(St_G);
    QRLabel7.Caption := IntToStr(St_Z);
    QRLabel10.Caption := IntToStr(St_K);
    QRLabel11.Caption := IntToStr(St_V);
  end;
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

procedure TQRKuhinjaDan_stolpic.QuickReportNeedData(Sender: TObject;
  var MoreData: Boolean);
begin
//  MoreData := FPrvic;
//  FPrvic := False;
end;

end.
