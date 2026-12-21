unit FormQR_Kuhinja;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, quickrpt, Qrctrls;

type
  TQRKuhinja = class(TForm)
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
    Detail: TQRBand;
    SobaGosta: TQRDBText;
    Rojstni_Dan: TQRDBText;
    Datum_odh: TQRDBText;
    PageFooter: TQRBand;
    QRDateTime: TQRSysData;
    QuickReport: TQuickRep;
    QRLabel1: TQRLabel;
    GrupSobe: TQRGroup;
    SkupajSoba: TQRBand;
    Soba: TQRDBText;
    Zajtrki: TQRDBText;
    Kosila: TQRDBText;
    Vecerje: TQRDBText;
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
    procedure QuickReportBeforePrint(Sender: TQuickRep;
      var PrintReport: Boolean);
  private
    { Private declarations }
    StevGostov,StGostovSkup,
    Z_V_soba,K_V_soba,V_V_soba,
    Z_M_soba,K_M_soba,V_M_soba,
    Z_V_skup,K_V_skup,V_V_skup,
    Z_M_skup,K_M_skup,V_M_skup : LongInt;
    RojstniDan,Odhod,Drzave,Restav : string[10];
  public
    { Public declarations }
  end;

var
  QRKuhinja: TQRKuhinja;

  procedure TiskajPorociloKihinji;

implementation

uses DataListe, Global_params;

{$R *.DFM}

procedure TiskajPorociloKihinji;
begin
  with QRKuhinja do begin
    try
      QuickReport.Preview;
      {QuickReport.Print;}

    except
      QuickReport.QRPrinter.Free;
      QuickReport.QRPrinter := nil;
    end;
  end;
end;

procedure TQRKuhinja.QuickReportBeforePrint(Sender: TQuickRep;
  var PrintReport: Boolean);
begin
  StevGostov := 0;
  StGostovSkup := 0;
  Z_V_soba := 0;  K_V_soba := 0;  V_V_soba := 0;
  Z_M_soba := 0;  K_M_soba := 0;  V_M_soba := 0;
  Z_V_skup := 0;  K_V_skup := 0;  V_V_skup := 0;
  Z_M_skup := 0;  K_M_skup := 0;  V_M_skup := 0;
  RojstniDan := '';
  Odhod := '';
  Drzave := '';
  Restav := '';
end;

procedure TQRKuhinja.Naziv_obratePrint(sender: TObject; var Value: string);
begin
  with dmListe do
    Value := NazivObrata(TekociObrat);
end;

procedure TQRKuhinja.Datum_odhodaPrint(sender: TObject; var Value: string);
begin
  with dmListe do
    Value := DateToStr(DatumDo);
end;

procedure TQRKuhinja.DetailBeforePrint(Sender: TQRCustomBand;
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
    Inc(StevGostov);
    Inc(StGostovSkup);

    if tblPrijave_obr['JeOtrok'] = 'DA' then begin
      Z_M_soba := Z_M_soba + tblPrijave_obrKOLICINA_Z.AsInteger;
      K_M_soba := K_M_soba + tblPrijave_obrKOLICINA_K.AsInteger;
      V_M_soba := V_M_soba + tblPrijave_obrKOLICINA_V.AsInteger;

      Z_M_skup := Z_M_skup + tblPrijave_obrKOLICINA_Z.AsInteger;
      K_M_skup := K_M_skup + tblPrijave_obrKOLICINA_K.AsInteger;
      V_M_skup := V_M_skup + tblPrijave_obrKOLICINA_V.AsInteger;
    end
    else begin
      Z_V_soba := Z_V_soba + tblPrijave_obrKOLICINA_Z.AsInteger;
      K_V_soba := K_V_soba + tblPrijave_obrKOLICINA_K.AsInteger;
      V_V_soba := V_V_soba + tblPrijave_obrKOLICINA_V.AsInteger;

      Z_V_skup := Z_V_skup + tblPrijave_obrKOLICINA_Z.AsInteger;
      K_V_skup := K_V_skup + tblPrijave_obrKOLICINA_K.AsInteger;
      V_V_skup := V_V_skup + tblPrijave_obrKOLICINA_V.AsInteger;
    end;

    if tblPrijave_obr['RojstniDan'] = 'DA' then
      RojstniDan := 'DA';

    if tblPrijave_obr['DatumOdh'] = DatumDo then
      Odhod := 'odhod';

    if tblPrijave_obr['Restavracija'] <> '' then begin
      if Recepcija_prm = 'PALACE' then
        Restav := 'flambe'
      else
        Restav := 'Bistro';
    end;

    PostaviOpisDrzav;
  end;

  PrintBand := false;
end;

procedure TQRKuhinja.SkupajSobaBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  QRStevGostov.Caption := IntToStr(StevGostov);
  QRRojstniDan.Caption := RojstniDan;
  QRZ_V_soba.Caption := IntToStr(Z_V_soba);
  QRZ_M_soba.Caption := IntToStr(Z_M_soba);
  QRK_V_soba.Caption := IntToStr(K_V_soba);
  QRK_M_soba.Caption := IntToStr(K_M_soba);
  QRV_V_soba.Caption := IntToStr(V_V_soba);
  QRV_M_soba.Caption := IntToStr(V_M_soba);
  QROdhod.Caption := Odhod;
  QRRestav.Caption := Restav;
  QRDrzave.Caption := Drzave;

  if Recepcija_prm = 'DOBRNA' then
    Sender.Font.Size := 10;
end;

procedure TQRKuhinja.SkupajSobaAfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
  StevGostov := 0;
  Z_V_soba := 0;  K_V_soba := 0;  V_V_soba := 0;
  Z_M_soba := 0;  K_M_soba := 0;  V_M_soba := 0;
  RojstniDan := '';
  Odhod := '';
  Drzave := '';
  Restav := '';
end;

procedure TQRKuhinja.SkupajObrokiBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  QRStGostSkup.Caption := IntToStr(StGostovSkup);
  QRZ_V_skup.Caption := IntToStr(Z_V_skup);
  QRZ_M_skup.Caption := IntToStr(Z_M_skup);
  QRK_V_skup.Caption := IntToStr(K_V_skup);
  QRK_M_skup.Caption := IntToStr(K_M_skup);
  QRV_V_skup.Caption := IntToStr(V_V_skup);
  QRV_M_skup.Caption := IntToStr(V_M_skup);

  if Recepcija_prm = 'DOBRNA' then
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

end.
