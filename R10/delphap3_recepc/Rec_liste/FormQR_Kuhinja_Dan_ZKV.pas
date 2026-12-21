unit FormQR_Kuhinja_Dan_ZKV;

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, quickrpt, Qrctrls, QRExport, QRPDFFilt;

type
  TQRKuhinjaDan_ZKV = class(TForm)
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
    SobaGosta: TQRDBText;
    Rojstni_Dan: TQRDBText;
    QRDieta: TQRLabel;
    QRDBText1: TQRDBText;
    QRZ_V_g: TQRLabel;
    QRZ_M_g: TQRLabel;
    QRDBText2: TQRDBText;
    QROdhod_g: TQRLabel;
    QRGroup2: TQRGroup;
    QRGroup3: TQRGroup;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRLabel5: TQRLabel;
    Detail: TQRSubDetail;
    QRSubDetail2: TQRSubDetail;
    QRDBText5: TQRDBText;
    GroupFooterBand1: TQRBand;
    QRDBText6: TQRDBText;
    GroupHeaderBand1: TQRBand;
    QRLabel7: TQRLabel;
    QRLabel13: TQRLabel;
    QRShape1: TQRShape;
    QRZ_V_skupaj: TQRLabel;
    QRZ_M_skupaj: TQRLabel;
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
    procedure SkupajVseSobeAfterPrint(Sender: TQRCustomBand; BandPrinted: Boolean);
    procedure SkupajVseSobeBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure SobaPrint(sender: TObject; var Value: String);
    procedure QuickReportNeedData(Sender: TObject; var MoreData: Boolean);
    procedure GroupFooterBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    { Private declarations }
    FPrvic : Boolean;
    StevGostov,StGostovSkup,
    Z_V_soba,Z_M_soba,Z_V_skup,Z_M_skup,Z_V_skupaj,Z_M_skupaj : LongInt;
    RojstniDan,Odhod,Drzave,Restav,Dieta : string[30];
    ID_oper : byte;
  public
    { Public declarations }
  end;

var
  QRKuhinjaDan_ZKV: TQRKuhinjaDan_ZKV;

  procedure TiskajPorociloKihinji_ZKV(ID : byte);

implementation

uses DataListe, Global_params, DataSQL, AppGlob, UnitPrevod, FormKuhinja_Dan;

{$R *.DFM}

procedure TiskajPorociloKihinji_ZKV(ID : byte);
begin
  with QRKuhinjaDan_ZKV do begin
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

procedure TQRKuhinjaDan_ZKV.QuickReportBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  FPrvic := true;
  StevGostov := 0;
  StGostovSkup := 0;
  Z_V_soba := 0;
  Z_M_soba := 0;
  Z_V_skup := 0;
  Z_M_skup := 0;
  Z_V_skupaj := 0;
  Z_M_skupaj := 0;
  RojstniDan := '';
  Odhod := '';
  Drzave := '';
  Restav := '';
  Dieta := '';

  SkupajSoba.Enabled := not Kuhinj_obroki_prm;

  if Kuhinj_obroki_prm then begin
//    QRLabel10.Enabled := false;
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

            QRGroup3.Expression := 'KUHINJA_ID';
            QRDBText4.DataField := 'OBRAT_Z';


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

            QRGroup3.Expression := 'KUHINJA_ID_K';
            QRDBText4.DataField := 'OBRAT_K';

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

            QRGroup3.Expression := 'KUHINJA_ID_V';
            QRDBText4.DataField := 'OBRAT_V';

          {  QRLabel5.Caption := 'PREGLED VEÈERIJ';
            SubDetailObroki.DataSet := dmListe.sqlPrijave_obr_V;
            QRDBText1.DataSet := dmListe.sqlPrijave_obr_V;
            QRDBText2.DataSet := dmListe.sqlPrijave_obr_V;
            QRExpr1.Expression := 'SUM(sqlPrijave_obr_V.KOLICINA)';

            QRDBText5.DataField := 'KOLICINA_V';
            QRExpr2.Expression := 'SUM(sqlNapovedKuh_dan.KOLICINA_V)'; }
          end;
    end;


    QRSubDetail2.Enabled := g_ModulOpombe OR (Recepcija_prm='ADRIA');
end;

procedure TQRKuhinjaDan_ZKV.QuickReportNeedData(Sender: TObject;
  var MoreData: Boolean);
begin
  MoreData := FPrvic;
  FPrvic := False;
end;

procedure TQRKuhinjaDan_ZKV.Naziv_obratePrint(sender: TObject; var Value: string);
begin
  with dmListe do
    if VecKategorij_prm AND (frmKuhinjaDan.IzbranaKat<>0) then
      Value := NazivKategorije(frmKuhinjaDan.IzbranaKat)
    else
      Value := NazivObrata(frmKuhinjaDan.OdObrata);
end;

procedure TQRKuhinjaDan_ZKV.Datum_odhodaPrint(sender: TObject; var Value: string);
begin
  with dmListe do
    Value := DateToStr(DatumDo);
end;

procedure TQRKuhinjaDan_ZKV.DetailBeforePrint(Sender: TQRCustomBand;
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

  function PodatkiOK : boolean;
  begin
    with dmListe do
      case ID_oper of
        1 : Result := frmKuhinjaDan.sqlKuhinjaZ.AsInteger <> 0;
        2 : Result := frmKuhinjaDan.sqlKuhinjaK.AsInteger <> 0;
        3 : Result := frmKuhinjaDan.sqlKuhinjaV.AsInteger <> 0;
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

      if frmKuhinjaDan.sqlKuhinjaOtrok.AsString = 'DA' then begin
        case ID_oper of
          1 : QRZ_M_g.Caption := IntToStr(frmKuhinjaDan.sqlKuhinjaZ.AsInteger);
          2 : QRZ_M_g.Caption := IntToStr(frmKuhinjaDan.sqlKuhinjaK.AsInteger);
          3 : QRZ_M_g.Caption := IntToStr(frmKuhinjaDan.sqlKuhinjaV.AsInteger);
        end;
//        if tblPrijave_obrProcent.AsFloat<>0 then
//          QRZ_M_g.Caption := QRZ_M_g.Caption + ' ' + FloatToStr(tblPrijave_obrProcent.AsFloat)+ '%';

        case ID_oper of
          1 : Z_M_soba := Z_M_soba + frmKuhinjaDan.sqlKuhinjaZ.AsInteger;
          2 : Z_M_soba := Z_M_soba + frmKuhinjaDan.sqlKuhinjaK.AsInteger;
          3 : Z_M_soba := Z_M_soba + frmKuhinjaDan.sqlKuhinjaV.AsInteger;
        end;

        case ID_oper of
          1 : Z_M_skup := Z_M_skup + frmKuhinjaDan.sqlKuhinjaZ.AsInteger;
          2 : Z_M_skup := Z_M_skup + frmKuhinjaDan.sqlKuhinjaK.AsInteger;
          3 : Z_M_skup := Z_M_skup + frmKuhinjaDan.sqlKuhinjaV.AsInteger;
        end;

        case ID_oper of
          1 : Z_M_skupaj := Z_M_skupaj + frmKuhinjaDan.sqlKuhinjaZ.AsInteger;
          2 : Z_M_skupaj := Z_M_skupaj + frmKuhinjaDan.sqlKuhinjaK.AsInteger;
          3 : Z_M_skupaj := Z_M_skupaj + frmKuhinjaDan.sqlKuhinjaV.AsInteger;
        end;
      end
      else begin
        case ID_oper of
          1 : QRZ_V_g.Caption := IntToStr(frmKuhinjaDan.sqlKuhinjaZ.AsInteger);
          2 : QRZ_V_g.Caption := IntToStr(frmKuhinjaDan.sqlKuhinjaK.AsInteger);
          3 : QRZ_V_g.Caption := IntToStr(frmKuhinjaDan.sqlKuhinjaV.AsInteger);
        end;

        case ID_oper of
          1 : Z_V_soba := Z_V_soba + frmKuhinjaDan.sqlKuhinjaZ.AsInteger;
          2 : Z_V_soba := Z_V_soba + frmKuhinjaDan.sqlKuhinjaK.AsInteger;
          3 : Z_V_soba := Z_V_soba + frmKuhinjaDan.sqlKuhinjaV.AsInteger;
        end;

        case ID_oper of
          1 : Z_V_skup := Z_V_skup + frmKuhinjaDan.sqlKuhinjaZ.AsInteger;
          2 : Z_V_skup := Z_V_skup + frmKuhinjaDan.sqlKuhinjaK.AsInteger;
          3 : Z_V_skup := Z_V_skup + frmKuhinjaDan.sqlKuhinjaV.AsInteger;
        end;

        case ID_oper of
          1 : Z_V_skupaj := Z_V_skupaj + frmKuhinjaDan.sqlKuhinjaZ.AsInteger;
          2 : Z_V_skupaj := Z_V_skupaj + frmKuhinjaDan.sqlKuhinjaK.AsInteger;
          3 : Z_V_skupaj := Z_V_skupaj + frmKuhinjaDan.sqlKuhinjaV.AsInteger;
        end;
      end;

      if TerminiObrokov_prm and (not ObdelajDiete_prm) then begin

        case ID_oper of
          1 : if Restav = '' then
                Restav := frmKuhinjaDan.sqlKuhinjaURA_Z.AsString
              else if Restav <> frmKuhinjaDan.sqlKuhinjaURA_Z.AsString then
                Restav := Restav + ', ' + frmKuhinjaDan.sqlKuhinjaURA_Z.AsString;
          2 : if Restav = '' then
                Restav := frmKuhinjaDan.sqlKuhinjaURA_K.AsString
              else if Restav <> frmKuhinjaDan.sqlKuhinjaURA_K.AsString then
                Restav := Restav + ', ' + frmKuhinjaDan.sqlKuhinjaURA_K.AsString;
          3 : if Restav = '' then
                Restav := frmKuhinjaDan.sqlKuhinjaURA_V.AsString
              else if Restav <> frmKuhinjaDan.sqlKuhinjaURA_V.AsString then
                Restav := Restav + ', ' + frmKuhinjaDan.sqlKuhinjaURA_V.AsString;
        end;

        case ID_oper of
          1 : if Dieta = '' then
                Dieta := frmKuhinjaDan.sqlKuhinjaTIP_OBROKA_Z.AsString;
          2 : if Dieta = '' then
                Dieta := frmKuhinjaDan.sqlKuhinjaTIP_OBROKA_K.AsString;
          3 : if Dieta = '' then
                Dieta := frmKuhinjaDan.sqlKuhinjaTIP_OBROKA_V.AsString;
        end;
      end
      else begin
        case ID_oper of
          1 : if Restav = '' then
                Restav := frmKuhinjaDan.sqlKuhinjaTIP_OBROKA_Z.AsString;
          2 : if Restav = '' then
                Restav := frmKuhinjaDan.sqlKuhinjaTIP_OBROKA_K.AsString;
          3 : if Restav = '' then
                Restav := frmKuhinjaDan.sqlKuhinjaTIP_OBROKA_V.AsString;
        end;

        if ObdelajDiete_prm and (frmKuhinjaDan.sqlKuhinjaDietaOpis.AsString <> '') then begin
          if (Dieta = '')   then
            Dieta := frmKuhinjaDan.sqlKuhinjaDietaOpis.AsString
          else if Dieta <> frmKuhinjaDan.sqlKuhinjaDietaOpis.AsString then
            Dieta := NazivDiete_prm;
        end;

      end;

      if frmKuhinjaDan.sqlKuhinjaRojstniDan.AsString = 'DA' then
        RojstniDan := PrevedenTekst('DA');

      if frmKuhinjaDan.sqlKuhinjaDatumOdh.AsDateTime = DatumDo then begin
        QROdhod_g.Caption := Odhod_Stat_str;
        Odhod := Odhod_Stat_str;
      end
      else if Int(frmKuhinjaDan.sqlKuhinjaDATUMPRIH.AsDateTime) = DatumDo then begin
        QROdhod_g.Caption := Prihod_Stat_str;
        Odhod := Prihod_Stat_str;
      end;

//      if tblPrijave_obr['Restavracija'] <> '' then begin
//        {if Recepcija_prm = 'PALACE' then
//          Restav := 'flambe'
//        else}
//          Restav := NazivFlambe_prm;
//      end;
//
      PostaviOpisDrzav;
    end
    else
      PrintBand := false;

  if not Kuhinj_obroki_prm then
    PrintBand := false;
end;

procedure TQRKuhinjaDan_ZKV.SkupajSobaBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
//  QRStevGostov.Caption := IntToStr(StevGostov);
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

procedure TQRKuhinjaDan_ZKV.SkupajSobaAfterPrint(Sender: TQRCustomBand;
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

procedure TQRKuhinjaDan_ZKV.SkupajVseSobeBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  QRStGostSkup.Caption := IntToStr(StGostovSkup);
  QRZ_V_skup.Caption := IntToStr(Z_V_skup);
  QRZ_M_skup.Caption := IntToStr(Z_M_skup);

  if (Recepcija_prm = 'DOBRNA') OR (Recepcija_prm = 'KRKA_ZDR') then
    Sender.Font.Size := 10;

end;


procedure TQRKuhinjaDan_ZKV.GroupFooterBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  QRZ_V_skupaj.Caption := IntToStr(Z_V_skupaj);
  QRZ_M_skupaj.Caption := IntToStr(Z_M_skupaj);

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

procedure TQRKuhinjaDan_ZKV.NaslovPrint(sender: TObject; var Value: String);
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

procedure TQRKuhinjaDan_ZKV.SkupajVseSobeAfterPrint(Sender: TQRCustomBand;
    BandPrinted: Boolean);
begin
  StGostovSkup := 0;
  Z_V_skup := 0;
  Z_M_skup := 0;
end;

procedure TQRKuhinjaDan_ZKV.SobaPrint(sender: TObject; var Value: String);
begin
{  if Recepcija_prm='CATEZ' then
    if dmListe.tblPrijave_obrTIP_PROSTOR_ID.AsInteger in [1] then
      Soba.Font.Style := [fsBold]
    else
      Soba.Font.Style := [];}
end;

end.
