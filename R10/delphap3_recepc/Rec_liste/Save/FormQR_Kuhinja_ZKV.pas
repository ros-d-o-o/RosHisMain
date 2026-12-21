unit FormQR_Kuhinja_ZKV;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, quickrpt, Qrctrls;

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
    GrupSobe: TQRGroup;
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
    SubDetailSobe: TQRSubDetail;
    Datum_odh: TQRDBText;
    Vecerje: TQRDBText;
    Kosila: TQRDBText;
    Zajtrki: TQRDBText;
    Rojstni_Dan: TQRDBText;
    SobaGosta: TQRDBText;
    SkupajVseSobe: TQRBand;
    QRShape2: TQRShape;
    QRLabel8: TQRLabel;
    QRStGostSkup: TQRLabel;
    QRZ_V_skup: TQRLabel;
    QRZ_M_skup: TQRLabel;
    SubDetailObroki: TQRSubDetail;
    GroupHeaderBand1: TQRBand;
    QRLabel5: TQRLabel;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    GroupFooterBand1: TQRBand;
    QRShape1: TQRShape;
    QRLabel7: TQRLabel;
    QRExpr1: TQRExpr;
    SubDetailNapoved: TQRSubDetail;
    GroupFooterBand2: TQRBand;
    GroupHeaderBand2: TQRBand;
    QRLabel13: TQRLabel;
    QRShape4: TQRShape;
    QRLabel14: TQRLabel;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRExpr2: TQRExpr;
    QRExpr3: TQRExpr;
    procedure Naziv_obratePrint(sender: TObject; var Value: string);
    procedure Datum_odhodaPrint(sender: TObject; var Value: string);
    procedure DetailBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure SkupajSobaBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure SkupajSobaAfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure QuickReportBeforePrint(Sender: TQuickRep;
      var PrintReport: Boolean);
    procedure NaslovPrint(sender: TObject; var Value: String);
    procedure QuickReportNeedData(Sender: TObject; var MoreData: Boolean);
    procedure SkupajVseSobeBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    { Private declarations }
    FPrvic : Boolean;
    StevGostov,StGostovSkup,
    Z_V_soba,Z_M_soba,Z_V_skup,Z_M_skup : LongInt;
    RojstniDan,Odhod,Drzave,Restav : string[10];
    ID_oper : byte;
  public
    { Public declarations }
  end;

var
  QRKuhinja_ZKV: TQRKuhinja_ZKV;

  procedure TiskajPorociloKihinji_ZKV(ID : byte);

implementation

uses DataListe, Global_params, DataSQL, AppGlob;

{$R *.DFM}

procedure TiskajPorociloKihinji_ZKV(ID : byte);
var
  TipProstora : LongInt;
begin
  with QRKuhinja_ZKV do begin
    ID_oper := ID;

    with dmListe do begin
      TipProstora := 1;
      try
        dmSQL.Query('select Min(TIP_PROSTOR_ID) as Tip from inverti '+
                    'where inverti.prostor_id=0 '+
                     ' and inverti.OBRAT_ID = '+IntToStr(TekociObrat)+
                     ' and inverti.datum >= '+FormatSQLDate(DatumDo)+
                     ' and inverti.datum <= '+FormatSQLDate(DatumDo), 'dbRecepc');
        if not dmSQL.Prazno then
          TipProstora := dmSQL.SQL.FieldByName('TIP').AsInteger;
      except
      end;

      sqlNapovedKuh_dan.Close;
      sqlNapovedKuh_dan.ParamByName('Obrat').AsInteger := TekociObrat;
      sqlNapovedKuh_dan.ParamByName('TipP').AsInteger := TipProstora;
      sqlNapovedKuh_dan.ParamByName('DatR_Od').AsDateTime := DatumDo;
      sqlNapovedKuh_dan.ParamByName('DatR_Do').AsDateTime := DatumDo;
      sqlNapovedKuh_dan.ParamByName('DatDanes').AsDateTime := Date;
      sqlNapovedKuh_dan.Prepare;
      sqlNapovedKuh_dan.Open;
    end;

    try
      QuickReport.Preview;
      {QuickReport.Print;}

    except
      QuickReport.QRPrinter.Free;
      QuickReport.QRPrinter := nil;
    end;
  end;
end;

procedure TQRKuhinja_ZKV.QuickReportBeforePrint(Sender: TQuickRep;
  var PrintReport: Boolean);
begin
  FPrvic := true;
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

  with dmListe do
    case ID_oper of
      1 : begin
            QRLabel4.Caption := 'Zajtrki';

            QRLabel5.Caption := 'PREGLED ZAJTRKOV';
            SubDetailObroki.DataSet := dmListe.sqlPrijave_obr_Z;
            QRDBText1.DataSet := dmListe.sqlPrijave_obr_Z;
            QRDBText2.DataSet := dmListe.sqlPrijave_obr_Z;
            QRExpr1.Expression := 'SUM(sqlPrijave_obr_Z.KOLICINA)';

            QRDBText5.DataField := 'KOLICINA_Z';
            QRExpr2.Expression := 'SUM(sqlNapovedKuh_dan.KOLICINA_Z)';
          end;
      2 : begin
            QRLabel4.Caption := 'Kosila';

            QRLabel5.Caption := 'PREGLED KOSIL';
            SubDetailObroki.DataSet := dmListe.sqlPrijave_obr_K;
            QRDBText1.DataSet := dmListe.sqlPrijave_obr_K;
            QRDBText2.DataSet := dmListe.sqlPrijave_obr_K;
            QRExpr1.Expression := 'SUM(sqlPrijave_obr_K.KOLICINA)';

            QRDBText5.DataField := 'KOLICINA_K';
            QRExpr2.Expression := 'SUM(sqlNapovedKuh_dan.KOLICINA_K)';
          end;
      3 : begin
            QRLabel4.Caption := 'Veèerje';

            QRLabel5.Caption := 'PREGLED VEÈERIJ';
            SubDetailObroki.DataSet := dmListe.sqlPrijave_obr_V;
            QRDBText1.DataSet := dmListe.sqlPrijave_obr_V;
            QRDBText2.DataSet := dmListe.sqlPrijave_obr_V;
            QRExpr1.Expression := 'SUM(sqlPrijave_obr_V.KOLICINA)';

            QRDBText5.DataField := 'KOLICINA_V';
            QRExpr2.Expression := 'SUM(sqlNapovedKuh_dan.KOLICINA_V)';
          end;
    end;
end;

procedure TQRKuhinja_ZKV.Naziv_obratePrint(sender: TObject; var Value: string);
begin
  with dmListe do
    Value := NazivObrata(TekociObrat);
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
      Inc(StevGostov);
      Inc(StGostovSkup);

      if tblPrijave_obr['JeOtrok'] = 'DA' then begin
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

procedure TQRKuhinja_ZKV.SkupajSobaBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  QRStevGostov.Caption := IntToStr(StevGostov);
  QRRojstniDan.Caption := RojstniDan;
  QRZ_V_soba.Caption := IntToStr(Z_V_soba);
  QRZ_M_soba.Caption := IntToStr(Z_M_soba);
  QROdhod.Caption := Odhod;
  QRRestav.Caption := Restav;
  QRDrzave.Caption := Drzave;

  if Recepcija_prm = 'DOBRNA' then
    Sender.Font.Size := 10;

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
end;

procedure TQRKuhinja_ZKV.SkupajVseSobeBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  QRStGostSkup.Caption := IntToStr(StGostovSkup);
  QRZ_V_skup.Caption := IntToStr(Z_V_skup);
  QRZ_M_skup.Caption := IntToStr(Z_M_skup);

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

procedure TQRKuhinja_ZKV.NaslovPrint(sender: TObject; var Value: String);
begin
  case ID_oper of
    1 : Value := 'POROÈILO ZA KUHINJO - ZAJTRKI';
    2 : Value := 'POROÈILO ZA KUHINJO - KOSILA';
    3 : Value := 'POROÈILO ZA KUHINJO - VEÈERJE';
  end;
end;

procedure TQRKuhinja_ZKV.QuickReportNeedData(Sender: TObject;
  var MoreData: Boolean);
begin
  MoreData := FPrvic;
  FPrvic := False;
end;

end.
