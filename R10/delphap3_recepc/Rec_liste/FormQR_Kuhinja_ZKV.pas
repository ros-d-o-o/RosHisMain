unit FormQR_Kuhinja_ZKV;

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, quickrpt, Qrctrls, QRExport, QRPDFFilt;

type
  TQRKuhinja_ZKV = class(TForm)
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
    QRGroup1: TQRGroup;
    SkupajSoba: TQRBand;
    Soba: TQRDBText;
    QRStevGostov: TQRLabel;
    QRRojstniDan: TQRLabel;
    QRZ_V_soba: TQRLabel;
    QRZ_M_soba: TQRLabel;
    QROdhod: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRDrzave: TQRLabel;
    QRRestav: TQRLabel;
    QRBand1: TQRBand;
    QRLabel2: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel1: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRShape3: TQRShape;
    SkupajVseSobe: TQRBand;
    QRShape2: TQRShape;
    QRLabel8: TQRLabel;
    QRStGostSkup: TQRLabel;
    QRZ_V_skup: TQRLabel;
    QRZ_M_skup: TQRLabel;
    Detail: TQRBand;
    SobaGosta: TQRDBText;
    Rojstni_Dan: TQRDBText;
    QRDieta: TQRLabel;
    QRDBText1: TQRDBText;
    QRZ_V_g: TQRLabel;
    QRZ_M_g: TQRLabel;
    QRDBText2: TQRDBText;
    QROdhod_g: TQRLabel;
    QRGroup2: TQRGroup;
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
    procedure QuickReportBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure NaslovPrint(sender: TObject; var Value: String);
    procedure SkupajVseSobeBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure SobaPrint(sender: TObject; var Value: String);
  private
    { Private declarations }
    StevGostov,StGostovSkup,
    Z_V_soba,Z_M_soba,Z_V_skup,Z_M_skup : LongInt;
    RojstniDan,Odhod,Drzave,Restav,Dieta : string[10];
    ID_oper : byte;
  public
    { Public declarations }
  end;

var
  QRKuhinja_ZKV: TQRKuhinja_ZKV;

  procedure TiskajPorociloKihinji_ZKV(ID : byte);

implementation

uses DataListe, Global_params, DataSQL, AppGlob, UnitPrevod, FormKuhinja;

{$R *.DFM}

procedure TiskajPorociloKihinji_ZKV(ID : byte);
begin
  with QRKuhinja_ZKV do begin
    ID_oper := ID;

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

procedure TQRKuhinja_ZKV.QuickReportBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  StevGostov := 0;
  StGostovSkup := 0;
  Z_V_soba := 0;
  Z_M_soba := 0;
  Z_V_skup := 0;
  Z_M_skup := 0;
  RojstniDan := '';
  Odhod := '';
  Drzave := '';
  Restav := '';
  Dieta := '';

  SkupajSoba.Enabled := not Kuhinj_obroki_prm;

  if Kuhinj_obroki_prm then begin
    QRLabel10.Enabled := false;
    QRLabel19.Left := QRDBText1.Left;
    QRLabel1.Left := Rojstni_Dan.Left;
    QRLabel6.Left := QROdhod_g.Left;
    QRLabel11.Left := QRZ_V_g.Left;
    QRLabel12.Left := QRZ_M_g.Left;
    QRZ_V_skup.Left := QRZ_V_g.Left;
    QRZ_M_skup.Left := QRZ_M_g.Left;
    QRLabel4.Left := QRZ_V_g.Left + 18;
  end;

  with dmListe do
    case ID_oper of
      1 : begin
            if Prevedi_prm then
              QRLabel4.Caption := PrevedenTekst('Doruèci')
            else
              QRLabel4.Caption := PrevedenTekst('Zajtrki');

            QRDBText2.DataField := 'NAZIV_Z';

           { QRLabel5.Caption := 'PREGLED ZAJTRKOV';
            SubDetailObroki.DataSet := dmListe.sqlPrijave_obr_Z;
            QRDBText1.DataSet := dmListe.sqlPrijave_obr_Z;
            QRDBText2.DataSet := dmListe.sqlPrijave_obr_Z;
            QRExpr1.Expression := 'SUM(sqlPrijave_obr_Z.KOLICINA)';

            QRDBText5.DataField := 'KOLICINA_Z';
            QRExpr2.Expression := 'SUM(sqlNapovedKuh_dan.KOLICINA_Z)'; }
          end;
      2 : begin
            if Prevedi_prm then
              QRLabel4.Caption := PrevedenTekst('Ruèci')
            else
              QRLabel4.Caption := PrevedenTekst('Kosila');

            QRDBText2.DataField := 'NAZIV_K';

           { QRLabel5.Caption := 'PREGLED KOSIL';
            SubDetailObroki.DataSet := dmListe.sqlPrijave_obr_K;
            QRDBText1.DataSet := dmListe.sqlPrijave_obr_K;
            QRDBText2.DataSet := dmListe.sqlPrijave_obr_K;
            QRExpr1.Expression := 'SUM(sqlPrijave_obr_K.KOLICINA)';

            QRDBText5.DataField := 'KOLICINA_K';
            QRExpr2.Expression := 'SUM(sqlNapovedKuh_dan.KOLICINA_K)'; }
          end;
      3 : begin
            if Prevedi_prm then
              QRLabel4.Caption := PrevedenTekst('Veèere')
            else
              QRLabel4.Caption := PrevedenTekst('Veèerje');

            QRDBText2.DataField := 'NAZIV_V';

          {  QRLabel5.Caption := 'PREGLED VEÈERIJ';
            SubDetailObroki.DataSet := dmListe.sqlPrijave_obr_V;
            QRDBText1.DataSet := dmListe.sqlPrijave_obr_V;
            QRDBText2.DataSet := dmListe.sqlPrijave_obr_V;
            QRExpr1.Expression := 'SUM(sqlPrijave_obr_V.KOLICINA)';

            QRDBText5.DataField := 'KOLICINA_V';
            QRExpr2.Expression := 'SUM(sqlNapovedKuh_dan.KOLICINA_V)'; }
          end;
    end;
end;

procedure TQRKuhinja_ZKV.Naziv_obratePrint(sender: TObject; var Value: string);
begin
  with dmListe do
    if VecKategorij_prm AND (frmKuhinja.IzbranaKat<>0) then
      Value := NazivKategorije(frmKuhinja.IzbranaKat)
    else
      Value := NazivObrata(frmKuhinja.OdObrata);
end;

procedure TQRKuhinja_ZKV.Datum_odhodaPrint(sender: TObject; var Value: string);
begin
  with dmListe do
    Value := DateToStr(DatumDo);
end;

procedure TQRKuhinja_ZKV.DetailBeforePrint(Sender: TQRCustomBand;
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

  function PodatkiOK : boolean;
  begin
    with dmListe do
      case ID_oper of
        1 : Result := tblPrijave_obrKOLICINA_Z.AsInteger <> 0;
        2 : Result := tblPrijave_obrKOLICINA_K.AsInteger <> 0;
        3 : Result := tblPrijave_obrKOLICINA_V.AsInteger <> 0;
      end;
  end;

begin
  with dmListe do

    if PodatkiOK then begin
      QRZ_V_g.Caption := '0';
      QRZ_M_g.Caption := '0';
      QROdhod_g.Caption := '';

      Inc(StevGostov);
      Inc(StGostovSkup);

      if tblPrijave_obr['JeOtrok'] = 'DA' then begin
        case ID_oper of
          1 : QRZ_M_g.Caption := IntToStr(tblPrijave_obrKOLICINA_Z.AsInteger);
          2 : QRZ_M_g.Caption := IntToStr(tblPrijave_obrKOLICINA_K.AsInteger);
          3 : QRZ_M_g.Caption := IntToStr(tblPrijave_obrKOLICINA_V.AsInteger);
        end;
        if tblPrijave_obrProcent.AsFloat<>0 then
          QRZ_M_g.Caption := QRZ_M_g.Caption + ' ' + FloatToStr(tblPrijave_obrProcent.AsFloat)+ '%';

        case ID_oper of
          1 : Z_M_soba := Z_M_soba + tblPrijave_obrKOLICINA_Z.AsInteger;
          2 : Z_M_soba := Z_M_soba + tblPrijave_obrKOLICINA_K.AsInteger;
          3 : Z_M_soba := Z_M_soba + tblPrijave_obrKOLICINA_V.AsInteger;
        end;

        case ID_oper of
          1 : Z_M_skup := Z_M_skup + tblPrijave_obrKOLICINA_Z.AsInteger;
          2 : Z_M_skup := Z_M_skup + tblPrijave_obrKOLICINA_K.AsInteger;
          3 : Z_M_skup := Z_M_skup + tblPrijave_obrKOLICINA_V.AsInteger;
        end;
      end
      else begin
        case ID_oper of
          1 : QRZ_V_g.Caption := IntToStr(tblPrijave_obrKOLICINA_Z.AsInteger);
          2 : QRZ_V_g.Caption := IntToStr(tblPrijave_obrKOLICINA_K.AsInteger);
          3 : QRZ_V_g.Caption := IntToStr(tblPrijave_obrKOLICINA_V.AsInteger);
        end;

        case ID_oper of
          1 : Z_V_soba := Z_V_soba + tblPrijave_obrKOLICINA_Z.AsInteger;
          2 : Z_V_soba := Z_V_soba + tblPrijave_obrKOLICINA_K.AsInteger;
          3 : Z_V_soba := Z_V_soba + tblPrijave_obrKOLICINA_V.AsInteger;
        end;

        case ID_oper of
          1 : Z_V_skup := Z_V_skup + tblPrijave_obrKOLICINA_Z.AsInteger;
          2 : Z_V_skup := Z_V_skup + tblPrijave_obrKOLICINA_K.AsInteger;
          3 : Z_V_skup := Z_V_skup + tblPrijave_obrKOLICINA_V.AsInteger;
        end;
      end;

      if tblPrijave_obr['RojstniDan'] = 'DA' then
        RojstniDan := PrevedenTekst('DA');

      if tblPrijave_obr['DatumOdh'] = DatumDo then begin
        QROdhod_g.Caption := Odhod_Stat_str;
        Odhod := Odhod_Stat_str;
      end;

      if tblPrijave_obr['Restavracija'] <> '' then begin
        {if Recepcija_prm = 'PALACE' then
          Restav := 'flambe'
        else}
          Restav := NazivFlambe_prm;
      end;

      if tblPrijave_obr['DietaOpis'] <> '' then
        Dieta := NazivDiete_prm;

      PostaviOpisDrzav;
    end
    else
      PrintBand := false;

  if not Kuhinj_obroki_prm then
    PrintBand := false;
end;

procedure TQRKuhinja_ZKV.SkupajSobaBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  QRStevGostov.Caption := IntToStr(StevGostov);
  QRRojstniDan.Caption := RojstniDan;
  QRZ_V_soba.Caption := IntToStr(Z_V_soba);
  QRZ_M_soba.Caption := IntToStr(Z_M_soba);
  QROdhod.Caption := Odhod;
  QRRestav.Caption := Restav;
  QRDieta.Caption := Dieta;
  QRDrzave.Caption := Drzave;

  if (Recepcija_prm = 'DOBRNA') OR (Recepcija_prm = 'KRKA_ZDR') then
    Sender.Font.Size := 10;

  if (Recepcija_prm = 'KRKA_ZDR') then begin
    Soba.Font.Size := 10;
    Soba.Font.Style :=[fsBold];
  end;

  PrintBand := (Z_V_soba<>0) OR (Z_M_soba<>0);
end;

procedure TQRKuhinja_ZKV.SkupajSobaAfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
  StevGostov := 0;
  Z_V_soba := 0;
  Z_M_soba := 0;
  RojstniDan := '';
  Odhod := '';
  Drzave := '';
  Restav := '';
  Dieta := '';
end;

procedure TQRKuhinja_ZKV.SkupajVseSobeBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  QRStGostSkup.Caption := IntToStr(StGostovSkup);
  QRZ_V_skup.Caption := IntToStr(Z_V_skup);
  QRZ_M_skup.Caption := IntToStr(Z_M_skup);

  if (Recepcija_prm = 'DOBRNA') OR (Recepcija_prm = 'KRKA_ZDR') then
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

procedure TQRKuhinja_ZKV.NaslovPrint(sender: TObject; var Value: String);
begin
  if Prevedi_prm then
    case ID_oper of
      1 : Value := PrevedenTekst('IZVJEŠTAJ ZA KUHINJU - DORUÈCI');
      2 : Value := PrevedenTekst('IZVJEŠTAJ ZA KUHINJU - RUÈCI');
      3 : Value := PrevedenTekst('IZVJEŠTAJ ZA KUHINJU - VEÈERE');
    end
  else
    case ID_oper of
      1 : Value := PrevedenTekst('POROÈILO ZA KUHINJO - ZAJTRKI');
      2 : Value := PrevedenTekst('POROÈILO ZA KUHINJO - KOSILA');
      3 : Value := PrevedenTekst('POROÈILO ZA KUHINJO - VEÈERJE');
    end;
end;

procedure TQRKuhinja_ZKV.SobaPrint(sender: TObject; var Value: String);
begin
{  if Recepcija_prm='CATEZ' then
    if dmListe.tblPrijave_obrTIP_PROSTOR_ID.AsInteger in [1] then
      Soba.Font.Style := [fsBold]
    else
      Soba.Font.Style := [];}
end;

end.
