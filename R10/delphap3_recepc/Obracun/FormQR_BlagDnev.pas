unit FormQR_BlagDnev;

// QuickReport simple list
// - Connect a datasource to the QuickReport component
// - Put QRDBText components on the Detail band

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, StdCtrls, ExtCtrls, DB, quickrpt, Qrctrls, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, QRExport, QRPDFFilt;

type
  TQR_BlagDnev = class(TForm)
    QuickReport: TQuickRep;
    PageHeader: TQRBand;
    PageNumber: TQRSysData;
    PageFooter: TQRBand;
    QRDateTime: TQRSysData;
    QRLabel1: TQRLabel;
    QRLabel9: TQRLabel;
    Naziv_obrate: TQRLabel;
    SkupajPlacila: TQRBand;
    QRShape2: TQRShape;
    QRLabel3: TQRLabel;
    DatumUraOd: TQRLabel;
    GlavaPacila: TQRBand;
    QRLabel2: TQRLabel;
    QRLabel4: TQRLabel;
    QRShape1: TQRShape;
    QRLabel6: TQRLabel;
    QRLabel13: TQRLabel;
    DatumUraDo: TQRLabel;
    SubDetail_Placila: TQRSubDetail;
    NazivPlacila: TQRDBText;
    Znesek_placila: TQRDBText;
    QRExpr1: TQRExpr;
    QRShape6: TQRShape;
    sqlDevizna_placila: TFDQuery;
    sqlDevizna_placilaTIP_PLACILO_ID: TFloatField;
    sqlDevizna_placilaTIP_PLACILO: TStringField;
    sqlDevizna_placilaVALUTA_ID: TFloatField;
    sqlDevizna_placilaOZNAKA: TStringField;
    sqlDevizna_placilaZNESEK_DEV: TFloatField;
    sqlDevizna_placilaZNESEK_SIT: TFloatField;
    SubDetail_dev_plac: TQRSubDetail;
    Glava_dev_plac: TQRBand;
    QRLabel15: TQRLabel;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRLabel16: TQRLabel;
    Group_dev_plac: TQRGroup;
    QRDBText7: TQRDBText;
    Skup_dev_plac_tip: TQRBand;
    SkupDevPlac_tip: TQRExpr;
    QRLabel18: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel23: TQRLabel;
    QRShape8: TQRShape;
    QRLabel24: TQRLabel;
    QRLabel25: TQRLabel;
    QRDBText2: TQRDBText;
    QRLabel17: TQRLabel;
    QRShape7: TQRShape;
    sqlDevizna_placilaOZN_VAL: TFloatField;
    sqlNeplacRac: TFDQuery;
    sqlNeplacRacRACUN_ID: TFloatField;
    sqlNeplacRacPRIJAVA_ID: TFloatField;
    sqlNeplacRacGOST_ID: TFloatField;
    sqlNeplacRacSTARI: TFloatField;
    sqlNeplacRacZNESEK: TFloatField;
    sqlNeplacRacDOLG: TFloatField;
    sqlNeplacRacSobaGosta: TIntegerField;
    sqlNeplacRacImeGosta: TStringField;
    SubDetail_NeplacRac: TQRSubDetail;
    QRDBText12: TQRDBText;
    QRDBText13: TQRDBText;
    QRDBText14: TQRDBText;
    QRDBText15: TQRDBText;
    NaslovNeplacRac: TQRBand;
    QRLabel12: TQRLabel;
    QRLabel28: TQRLabel;
    QRLabel29: TQRLabel;
    QRLabel30: TQRLabel;
    QRLabel31: TQRLabel;
    QRShape9: TQRShape;
    SkupajNeplaRac: TQRBand;
    QRLabel32: TQRLabel;
    QRShape10: TQRShape;
    QRExpr3: TQRExpr;
    QRShape11: TQRShape;
    QRDBText16: TQRDBText;
    QRDBText17: TQRDBText;
    QRExpr4: TQRExpr;
    QRLabel33: TQRLabel;
    QRLabel34: TQRLabel;
    QRLabel35: TQRLabel;
    sqlPlacaneStor: TFDQuery;
    sqlPlacaneStorKATEGORIJA: TFloatField;
    sqlPlacaneStorGOT_NEGOT: TFloatField;
    sqlPlacaneStorNAZIV: TStringField;
    sqlPlacaneStorSTR_MESTO_ID: TStringField;
    sqlPlacaneStorKOLICINA: TFloatField;
    sqlPlacaneStorZNESEK: TFloatField;
    sqlPlacaneStorDAVEK: TFloatField;
    sqlPlacaneStorPOPUST: TFloatField;
    sqlPlacaneStorCena: TFloatField;
    sqlPlacaneStorOsnova: TFloatField;
    sqlPlacaneStorPromet: TFloatField;
    sqlPlacaneStorV_Davek: TFloatField;
    Group_G_N: TQRGroup;
    OpisG_N: TQRLabel;
    NogaG_N: TQRBand;
    QRLabel7: TQRLabel;
    QRShape3: TQRShape;
    QRExpr2: TQRExpr;
    QRExpr6: TQRExpr;
    QRExpr9: TQRExpr;
    QRExpr10: TQRExpr;
    QRExpr11: TQRExpr;
    SkupajPlacStor: TQRBand;
    QRLabel5: TQRLabel;
    QRExpr7: TQRExpr;
    QRExpr8: TQRExpr;
    QRExpr15: TQRExpr;
    QRExpr16: TQRExpr;
    QRExpr17: TQRExpr;
    SubDetailPlacStor: TQRSubDetail;
    QRDBText19: TQRDBText;
    QRDBText8: TQRDBText;
    Kolicina: TQRDBText;
    Cena: TQRDBText;
    Znesek: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    QRDBText11: TQRDBText;
    QRDBText1: TQRDBText;
    GroupHeaderBand1: TQRBand;
    QRLabel8: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel27: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel26: TQRLabel;
    QRLabel37: TQRLabel;
    QRLabel38: TQRLabel;
    QRShape4: TQRShape;
    QRLabel39: TQRLabel;
    sqlPlacaneStorKONTO_ID: TStringField;
    QRGroup1: TQRGroup;
    SkupajZavezanec: TQRBand;
    QRLabel45: TQRLabel;
    QRExpr5: TQRExpr;
    QRDBText20: TQRDBText;
    SubDetailPrejemki: TQRSubDetail;
    GroupFooterBand1: TQRBand;
    GroupHeaderBand2: TQRBand;
    QRLabel48: TQRLabel;
    QRLabel49: TQRLabel;
    QRLabel50: TQRLabel;
    QRLabel51: TQRLabel;
    QRLabel52: TQRLabel;
    QRLabel53: TQRLabel;
    QRLabel54: TQRLabel;
    QRLabel55: TQRLabel;
    QRShape12: TQRShape;
    sqlRacuni_placila: TFDQuery;
    StevilkaPlac: TQRDBText;
    QRDBText21: TQRDBText;
    QRDBText22: TQRDBText;
    QRDBText23: TQRDBText;
    QRDBText24: TQRDBText;
    N_Znesek: TQRDBText;
    QRDBText25: TQRDBText;
    QRLabel56: TQRLabel;
    QRExpr12: TQRExpr;
    QRGroup2: TQRGroup;
    QRBand2: TQRBand;
    QRLabel57: TQRLabel;
    QRShape13: TQRShape;
    SkupB_znes: TQRExpr;
    Kartica: TQRDBText;
    QRShape14: TQRShape;
    sqlRacuni_placilaREZERVACIJA_ID: TFloatField;
    sqlRacuni_placilaNAZIV_OSEBA: TStringField;
    sqlRacuni_placilaOBRAT_ID: TFloatField;
    sqlRacuni_placilaNAZIV: TStringField;
    sqlRacuni_placilaDATUM_ZAC: TDateTimeField;
    sqlRacuni_placilaDATUM_KON: TDateTimeField;
    sqlRacuni_placilaDATUM: TDateTimeField;
    sqlRacuni_placilaTIP_KARTICE: TStringField;
    sqlRacuni_placilaDEVIZNI_ZNESEK: TFloatField;
    sqlRacuni_placilaOZNAKA: TStringField;
    sqlRacuni_placilaZNESEK_V_SIT: TFloatField;
    sqlRacuni_placilaVALUTA_ID: TFloatField;
    sqlRacuni_placilaZNESEK: TFloatField;
    sqlRacuni_placilaDATUM_PLAC: TDateTimeField;
    sqlRacuni_placilaRACUN_ID: TFloatField;
    sqlRacuni_placilaDatumPlacila: TDateTimeField;
    QRLabel58: TQRLabel;
    QRDBText26: TQRDBText;
    QRShape5: TQRShape;
    QRLabel36: TQRLabel;
    SkupPlacila: TQRLabel;
    QRLabel40: TQRLabel;
    SkupStoritve: TQRLabel;
    QRLabel41: TQRLabel;
    Razlika: TQRLabel;
    QRLabel44: TQRLabel;
    Kumulativa: TQRLabel;
    QRLabel42: TQRLabel;
    MinR: TQRLabel;
    QRLabel43: TQRLabel;
    MaxR: TQRLabel;
    QRLabel46: TQRLabel;
    MinAvR: TQRLabel;
    QRLabel47: TQRLabel;
    MaxAvR: TQRLabel;
    sqlRacuni_placilaTIP: TStringField;
    sqlRacuni_placilaTIP_PLACILO_ID: TFloatField;
    QRLabel59: TQRLabel;
    Voucher: TQRLabel;
    QRLabel61: TQRLabel;
    Skupaj: TQRLabel;
    sqlPlacaneStorPOPUST_INT: TFloatField;
    QRDBText27: TQRDBText;
    QRExpr13: TQRExpr;
    QRExpr14: TQRExpr;
    QRLabel62: TQRLabel;
    QRGroup3: TQRGroup;
    QRDBText28: TQRDBText;
    SkupajTIP: TQRBand;
    QRExpr18: TQRExpr;
    QRLabel60: TQRLabel;
    QRShape15: TQRShape;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    procedure Naziv_obratePrint(sender: TObject; var Value: string);
    procedure NazivPlac_seznamPrint(sender: TObject; var Value: string);
    procedure DatumUraOdPrint(sender: TObject; var Value: string);
    procedure DatumUraDoPrint(sender: TObject; var Value: string);
    procedure QuickReportBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure QuickReportNeedData(Sender: TObject; var MoreData: Boolean);
    procedure Group_dev_placBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure sqlNeplacRacCalcFields(DataSet: TDataSet);
    procedure QRLabel33Print(sender: TObject; var Value: String);
    procedure sqlPlacaneStorCalcFields(DataSet: TDataSet);
    procedure OpisG_NPrint(sender: TObject; var Value: String);
    procedure Glava_dev_placBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRDBText18Print(sender: TObject; var Value: String);
    procedure QRDBText20Print(sender: TObject; var Value: String);
    procedure KarticaPrint(sender: TObject; var Value: String);
    procedure sqlRacuni_placilaCalcFields(DataSet: TDataSet);
    procedure SkupajPlacStorBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRExpr1Print(sender: TObject; var Value: String);
    procedure QRExpr9Print(sender: TObject; var Value: String);
    procedure SkupajTIPBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRExpr18Print(sender: TObject; var Value: string);
  private
    { Private declarations }
    FPrvic,IztrOK,PromOK : Boolean;
  public
    { Public declarations }
    procedure TiskajBlagajniskiDnevnik;
  end;

var
  QR_BlagDnev: TQR_BlagDnev;

implementation

uses
  DataObracun, DataSQL, Global_params, UnitKonvertSQL, AppGlob, DataStor_Cenik, 
  UnitPrevod, StrFunc;

{$R *.DFM}

procedure TQR_BlagDnev.TiskajBlagajniskiDnevnik;
var
  Stavek : string;
begin

  Stavek := sqlRacuni_placila.SQL.Text;
  if OmejitevPlacilBD_prm <> '' then
    Stavek := Replace(Stavek, 'OmejitevReplace', ' and PLACILO.TIP_PLACILO_ID not in ('+OmejitevPlacilBD_prm+') ', False)
  else
    Stavek := Replace(Stavek, 'OmejitevReplace', '', False);
  sqlRacuni_placila.SQL.Text := Stavek;

  try
    QuickReport.Preview;
    {QuickReport.Print;}

  except
    QuickReport.QRPrinter.Free;
    QuickReport.QRPrinter := nil;
  end;
end;

procedure TQR_BlagDnev.Naziv_obratePrint(sender: TObject; var Value: string);
begin
  with dmObracun do
    Value := NazivObrata(TekociObrat);
end;

procedure TQR_BlagDnev.DatumUraOdPrint(sender: TObject; var Value: string);
begin
  with dmObracun do
    Value := DateTimeToStr(Int(DatumGlavaOd));
end;

procedure TQR_BlagDnev.DatumUraDoPrint(sender: TObject; var Value: string);
begin
  with dmObracun do
    Value := DateTimeToStr(Int(DatumGlavaDo));
end;

procedure TQR_BlagDnev.NazivPlac_seznamPrint(sender: TObject;
  var Value: string);
begin
  Value := AnsiUpperCase(Value);
end;

procedure TQR_BlagDnev.QuickReportBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
var
  Stavek : string;
  Valuta : integer;

  function OmejitevPlacilBD_str : string;
  begin
    if OmejitevPlacilBD_prm <> '' then
      Result := ' and (P.TIP <> 1 OR (P.TIP=1 and P.TIP_PLACILO_ID not in ('+OmejitevPlacilBD_prm+') )) '
    else
      Result := '';
  end;

begin
  QRLabel46.Enabled := AvansJeRacun_prm AND Dokument_id_prm;
  MinAvR.Enabled := AvansJeRacun_prm AND Dokument_id_prm;
  QRLabel47.Enabled := AvansJeRacun_prm AND Dokument_id_prm;
  MaxAvR.Enabled := AvansJeRacun_prm AND Dokument_id_prm;

  QRLabel2.Enabled := Recepcija_prm <> 'HIT';
  QRLabel40.Enabled := Recepcija_prm <> 'HIT';
  SkupStoritve.Enabled := Recepcija_prm <> 'HIT';
  QRLabel41.Enabled := Recepcija_prm <> 'HIT';
  Razlika.Enabled := Recepcija_prm <> 'HIT';

  QRLabel59.Enabled := Recepcija_prm = 'HIT';
  Voucher.Enabled := Recepcija_prm = 'HIT';
  QRLabel61.Enabled := Recepcija_prm = 'HIT';
  Skupaj.Enabled := Recepcija_prm = 'HIT';

  Kolicina.Enabled := Recepcija_prm <> 'HIT';
  QRDBText27.Enabled := Recepcija_prm = 'HIT';
  QRExpr13.Enabled := Recepcija_prm = 'HIT';
  QRExpr14.Enabled := Recepcija_prm = 'HIT';

  QRLabel27.Enabled := Recepcija_prm <> 'HIT';
  QRLabel62.Enabled := Recepcija_prm = 'HIT';

  if Recepcija_prm = 'HIT' then begin
    QRLabel59.Left := QRLabel40.Left;
    Voucher.Left := SkupStoritve.Left;
    QRLabel61.Left := QRLabel41.Left;
    Skupaj.Left := Razlika.Left;

    Cena.Left := Cena.Left - 52;
    Znesek.Left := Znesek.Left - 52;
    QRDBText9.Left := QRDBText9.Left - 52;

    QRExpr2.Left := QRExpr2.Left - 52;
    QRExpr6.Left := QRExpr6.Left - 52;

    QRExpr7.Left := QRExpr7.Left - 52;
    QRExpr8.Left := QRExpr8.Left - 52;

    QRLabel10.Left := QRLabel10.Left - 52;
    QRLabel14.Left := QRLabel14.Left - 52;
    QRLabel19.Left := QRLabel19.Left - 52;

    if not Prevedi_prm then
      QRLabel36.Caption := PrevedenTekst('Skupaj dnevni izkupièek');

    QRLabel48.Caption := PrevedenTekst('Rezervacije');
  end;

{  if Recepcija_prm <> 'HIT' then begin
    QRLabel44.Top := 138;
    Kumulativa.Top := 138;

    QRLabel42.Top := 163;
    MinR.Top := 163;
    QRLabel43.Top := 163;
    MaxR.Top := 163;

    QRLabel46.Top := 181;
    MinAvR.Top := 181;
    QRLabel47.Top := 181;
    MaxAvR.Top := 181;

    SkupajPlacStor.Height := 209;
  end; }

  if OutputBin_Izp_prm <> 0 then
    QuickReport.PrinterSettings.OutputBin :=  PodajOutputBin(OutputBin_Izp_prm);

  FPrvic := true;
  IztrOK := false;
  PromOK := false;

  with dmObracun do begin
    SqlIztrzek.Close;
    if not MsSQL then begin
      SqlIztrzek.SQL.Clear;
      if (Recepcija_prm = 'HIT') AND (not Prevedi_prm) then
        Stavek :=
          'select case when P.TIP=1 then 1 else 0 end TIP, P.TIP*10+P.ZAVEZ as ZAVEZANEC, '+
          '       P.TIP_PLACILO_ID, P.TIP_PLACILO, '+
          '       sum(P.ZNESEK) as ZNESEK, VALUTA.OZNAKA '+
          'from ( '+
          'SELECT 0.0 AS ZAVEZ, '+
          '       case when coalesce(RACUNI_PLACILA.PREJEMEK,0) = 1 then '+
          '                  case when RACUNI_PLACILA.RACUN_ID=0 or RACUNI_PLACILA.DATUM_PLAC > '+FormatSQLDateTime(DatumDo)+' then 1 '+
          '                       when RACUNI_PLACILA.DATUM_UPDATE < '+FormatSQLDateTime(DatumOd)+' then 2 '+
          '                       else 3 end '+
          '            else 0 end AS TIP, '+
          '       RACUNI_PLACILA.TIP_PLACILO_ID, PLACILO.TIP_PLACILO, '+
          '       RACUNI_PLACILA.ZNESEK, RACUNI_PLACILA.VALUTA_ID '+
          'FROM RACUNI_PLACILA, PLACILO '+
          'WHERE RACUNI_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID AND '+
          '      RACUNI_PLACILA.OBRAT_ID = ' +IntToStr(TekociObrat)+ ' AND ' +
          '      ((RACUNI_PLACILA.DATUM_PLAC >= '+FormatSQLDateTime(DatumOd)+' AND '+
          '        RACUNI_PLACILA.DATUM_PLAC <= '+FormatSQLDateTime(DatumDo)+') OR '+
          '       (nvl(RACUNI_PLACILA.PREJEMEK,0)=1 AND RACUNI_PLACILA.DATUM_UPDATE >= '+FormatSQLDateTime(DatumOd)+' AND '+
          '                                             RACUNI_PLACILA.DATUM_UPDATE <= '+FormatSQLDateTime(DatumDo)+')) AND '+
          '      RACUNI_PLACILA.STATUS <> 0 AND '+
          '      RACUNI_PLACILA.STATUS <> 3 AND '+
          '      PLACILO.ZAVEZANEC < 9 '+
          ') P, VALUTA '+
          'where decode(P.TIP, 0, '+IntToStr(VodilnaValuta_prm)+', P.VALUTA_ID) = VALUTA.VALUTA_ID '+ OmejitevPlacilBD_str +
          'group by P.TIP, P.ZAVEZ, P.TIP_PLACILO_ID, P.TIP_PLACILO, VALUTA.OZNAKA '+
          'having sum(P.ZNESEK) <> 0 '+
          'order by TIP, ZAVEZANEC, P.TIP_PLACILO_ID, P.TIP_PLACILO, VALUTA.OZNAKA'
      else
        Stavek :=
          'select case when P.TIP=1 then 1 else 0 end TIP, P.TIP*10+P.ZAVEZ as ZAVEZANEC, '+
          '       P.TIP_PLACILO_ID, P.TIP_PLACILO, '+
          '       sum(P.ZNESEK) as ZNESEK, VALUTA.OZNAKA '+
          'from ( '+
          'SELECT decode(PLACILO.ZAVEZANEC, 2, 0, PLACILO.ZAVEZANEC) AS ZAVEZ, '+
          '       case when coalesce(RACUNI_PLACILA.PREJEMEK,0) = 1 then '+
          '                  case when RACUNI_PLACILA.RACUN_ID=0 or RACUNI_PLACILA.DATUM_PLAC > '+FormatSQLDateTime(DatumDo)+' then 1 '+
          '                       when RACUNI_PLACILA.DATUM_UPDATE < '+FormatSQLDateTime(DatumOd)+' then 2 '+
          '                       else 3 end '+
          '            else 0 end AS TIP, '+
          '       RACUNI_PLACILA.TIP_PLACILO_ID, PLACILO.TIP_PLACILO, '+
          '       RACUNI_PLACILA.ZNESEK, RACUNI_PLACILA.VALUTA_ID '+
          'FROM RACUNI_PLACILA, PLACILO '+
          'WHERE RACUNI_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID AND '+
          '      RACUNI_PLACILA.OBRAT_ID = ' +IntToStr(TekociObrat)+ ' AND ' +
          '      ((RACUNI_PLACILA.DATUM_PLAC >= '+FormatSQLDateTime(DatumOd)+' AND '+
          '        RACUNI_PLACILA.DATUM_PLAC <= '+FormatSQLDateTime(DatumDo)+') OR '+
          '       (nvl(RACUNI_PLACILA.PREJEMEK,0)=1 AND RACUNI_PLACILA.DATUM_UPDATE >= '+FormatSQLDateTime(DatumOd)+' AND '+
          '                                             RACUNI_PLACILA.DATUM_UPDATE <= '+FormatSQLDateTime(DatumDo)+')) AND '+
          '      RACUNI_PLACILA.STATUS <> 0 AND '+
          '      RACUNI_PLACILA.STATUS <> 3 AND '+
          '      PLACILO.ZAVEZANEC < 9 '+
          ') P, VALUTA '+
          'where decode(P.TIP, 0, '+IntToStr(VodilnaValuta_prm)+', P.VALUTA_ID) = VALUTA.VALUTA_ID '+
          'group by P.TIP, P.ZAVEZ, P.TIP_PLACILO_ID, P.TIP_PLACILO, VALUTA.OZNAKA '+
          'having sum(P.ZNESEK) <> 0 '+
          'order by TIP, ZAVEZANEC, P.TIP_PLACILO_ID, P.TIP_PLACILO, VALUTA.OZNAKA';

      SqlIztrzek.SQL.Add(Stavek);
    end
    else begin
      SqlIztrzek.ParamByName('Obrat').AsInteger := TekociObrat;
      SqlIztrzek.ParamByName('DatumOd').AsDateTime := DatumOd;
      SqlIztrzek.ParamByName('DatumDo').AsDateTime:= DatumDo;
    end;

    SqlIztrzek.Open;

    if not (PrenosEuro_prm AND (Trunc(DatumGlavaDo) < EuroDatum_prm)) then begin
      QRLabel16.Caption := SIT_str;
      QRLabel18.Caption := SIT_str;
    end;

    if PrenosEuro_prm AND (Trunc(DatumGlavaDo) < EuroDatum_prm) then
      Valuta := SifraTolar
    else
      Valuta := VodilnaValuta_prm;

    sqlDevizna_placila.Close;
    sqlDevizna_placila.ParamByName('Obrat').AsInteger := TekociObrat;
    sqlDevizna_placila.ParamByName('VValuta').AsInteger := Valuta;
    sqlDevizna_placila.ParamByName('DatumOd').AsDateTime := DatumOd;
    sqlDevizna_placila.ParamByName('DatumDo').AsDateTime:= DatumDo;
    sqlDevizna_placila.Open;

    sqlNeplacRac.Close;
    sqlNeplacRac.ParamByName('Obrat').AsInteger := TekociObrat;
    sqlNeplacRac.ParamByName('OdDat').AsDateTime := DatumOd;
    sqlNeplacRac.ParamByName('DoDat').AsDateTime:= DatumDo;
    sqlNeplacRac.Open;


    if MsSql then
      Stavek := 'SELECT STORITEV_KRITERIJ.KRITERIJ_ID as KATEGORIJA, '+
                       'case when coalesce(PLACANE_STOR.STR_MESTO_ID,0)=0 then case when coalesce(STORITEV_KRITERIJ.STR_MESTO_ID,0)=0 then PLACANE_STOR.OBRAT_ID else STORITEV_KRITERIJ.STR_MESTO_ID end else PLACANE_STOR.STR_MESTO_ID end as GOT_NEGOT, '+
                       'STORITEV_KRITERIJ.NAZIV, STORITEV_KRITERIJ.KONTO_ID, '+
                       'CONVERT(VARCHAR(40),CASE STORITEV_KRITERIJ.STR_MESTO_ID WHEN null THEN STR_MESTO.KNJIG_SIFRA ELSE STORITEV_KRITERIJ.STR_MESTO_ID END) as STR_MESTO_ID, '+
                       'PLACANE_STOR.DAVEK, '+
                       'sum(PLACANE_STOR.KOLICINA) as Kolicina, '+
                       'sum(PLACANE_STOR.ZNESEK) as Znesek, '+
                       'sum(PLACANE_STOR.POPUST) as Popust, '+
                       '0.0 as Popust_int '+
                'FROM   PLACANE_STOR LEFT OUTER JOIN STR_MESTO ON PLACANE_STOR.OBRAT_ID=STR_MESTO.STR_MESTO_ID '+
                '                    LEFT OUTER JOIN STORITEV ON (PLACANE_STOR.STORITEV_ID=STORITEV.STORITEV_ID AND '+
                '                                                 PLACANE_STOR.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE) '+
                '                    LEFT OUTER JOIN STORITEV_KRITERIJ ON STORITEV.KRITERIJ_ID_1=STORITEV_KRITERIJ.KRITERIJ_ID '+
                'WHERE ISNULL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and '+
                      '(ISNULL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.OBRAT_ID=PLACANE_STOR.OBRAT_ID) and '+
                      'PLACANE_STOR.OBRAT_ID = :Obrat and '+
                      'PLACANE_STOR.DATUM >= :OdDat and '+
                      'PLACANE_STOR.DATUM <= :DoDat '+
                'GROUP BY '+
                      'STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV,STORITEV_KRITERIJ.KONTO_ID, '+
                      'case when coalesce(PLACANE_STOR.STR_MESTO_ID,0)=0 then case when coalesce(STORITEV_KRITERIJ.STR_MESTO_ID,0)=0 then PLACANE_STOR.OBRAT_ID else STORITEV_KRITERIJ.STR_MESTO_ID end else PLACANE_STOR.STR_MESTO_ID end, '+
                      'STORITEV_KRITERIJ.STR_MESTO_ID,STR_MESTO.KNJIG_SIFRA, '+
                      'PLACANE_STOR.DAVEK '+
                'ORDER BY '+
                      'STORITEV_KRITERIJ.STR_MESTO_ID,STORITEV_KRITERIJ.KONTO_ID,STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV, '+
                      'PLACANE_STOR.DAVEK '
    else if (Recepcija_prm = 'HIT') AND Bally_prm then
      Stavek := 'SELECT case when coalesce(STORITEV_KRITERIJ.STR_MESTO_ID,0)=0 then PLACANE_STOR.STR_MESTO_ID else STORITEV_KRITERIJ.STR_MESTO_ID end as KATEGORIJA, '+
                       'case when coalesce(STORITEV_KRITERIJ.STR_MESTO_ID,0)=0 then PLACANE_STOR.STR_MESTO_ID else STORITEV_KRITERIJ.STR_MESTO_ID end as GOT_NEGOT, '+
                       'STORITEV_KRITERIJ.NAZIV, '+
                       'case when coalesce(STORITEV_KRITERIJ.STR_MESTO_ID,0)=0 then IZVOR_SM.NAZIV else STORITEV_KRITERIJ.KONTO_ID end as KONTO_ID, '+
                       'case when coalesce(STORITEV_KRITERIJ.STR_MESTO_ID,0)=0 then IZVOR_SM.NAZIV else STORITEV_KRITERIJ.KONTO_ID end as STR_MESTO_ID, '+
                       'PLACANE_STOR.DAVEK, '+
                       'sum(PLACANE_STOR.KOLICINA) as Kolicina, '+
                       'sum(PLACANE_STOR.ZNESEK) as Znesek, '+
                       'sum(PLACANE_STOR.POPUST - PLACANE_STOR.POPUST_INT) as Popust, '+
                       'sum(PLACANE_STOR.POPUST_INT) as Popust_int '+
               ' FROM PLACANE_STOR, STORITEV, STORITEV_KRITERIJ, STR_MESTO, STR_MESTO IZVOR_SM '+
               ' WHERE PLACANE_STOR.OBRAT_ID = STR_MESTO.STR_MESTO_ID(+) and '+
                      'PLACANE_STOR.STR_MESTO_ID = IZVOR_SM.STR_MESTO_ID(+) and '+
                      'NVL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and '+
                      '(NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.OBRAT_ID=PLACANE_STOR.OBRAT_ID) and '+
                      'STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID(+) and '+
                      'PLACANE_STOR.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) and '+
                      'PLACANE_STOR.STORITEV_ID = STORITEV.STORITEV_ID(+) and '+
                      'PLACANE_STOR.OBRAT_ID = :Obrat and '+
                      'PLACANE_STOR.DATUM >= :OdDat and '+
                      'PLACANE_STOR.DATUM <= :DoDat '+
               ' GROUP BY '+
                      'case when coalesce(STORITEV_KRITERIJ.STR_MESTO_ID,0)=0 then PLACANE_STOR.STR_MESTO_ID else STORITEV_KRITERIJ.STR_MESTO_ID end, '+
                      'STORITEV_KRITERIJ.NAZIV, '+
                      'case when coalesce(STORITEV_KRITERIJ.STR_MESTO_ID,0)=0 then IZVOR_SM.NAZIV else STORITEV_KRITERIJ.KONTO_ID end, '+
                      'PLACANE_STOR.DAVEK '+
               ' ORDER BY '+
                      'GOT_NEGOT, KONTO_ID, '+
                      'STORITEV_KRITERIJ.NAZIV, '+
                      'PLACANE_STOR.DAVEK '
//      Stavek := 'SELECT STORITEV_KRITERIJ.KRITERIJ_ID as KATEGORIJA, '+
//                       'decode(nvl(STORITEV_KRITERIJ.STR_MESTO_ID,0),0,PLACANE_STOR.STR_MESTO_ID,STORITEV_KRITERIJ.STR_MESTO_ID) as GOT_NEGOT, '+
////                       'STORITEV_KRITERIJ.STR_MESTO_ID as GOT_NEGOT, '+
//                       'STORITEV_KRITERIJ.NAZIV, '+ //STORITEV_KRITERIJ.KONTO_ID, '+
//                       'decode(nvl(STORITEV_KRITERIJ.STR_MESTO_ID,0),0,IZVOR_SM.NAZIV,STORITEV_KRITERIJ.KONTO_ID) as KONTO_ID, '+
//                       'decode(nvl(STORITEV_KRITERIJ.STR_MESTO_ID,0),0,STR_MESTO.KNJIG_SIFRA,STORITEV_KRITERIJ.STR_MESTO_ID) as STR_MESTO_ID, '+
//                       'PLACANE_STOR.DAVEK, '+
//                       'sum(PLACANE_STOR.KOLICINA) as Kolicina, '+
//                       'sum(PLACANE_STOR.ZNESEK) as Znesek, '+
//                       'sum(PLACANE_STOR.POPUST - PLACANE_STOR.POPUST_INT) as Popust, '+
//                       'sum(PLACANE_STOR.POPUST_INT) as Popust_int '+
//                'FROM PLACANE_STOR, STORITEV, STORITEV_KRITERIJ, STR_MESTO, STR_MESTO IZVOR_SM '+
//                'WHERE PLACANE_STOR.OBRAT_ID = STR_MESTO.STR_MESTO_ID(+) and '+
//                      'PLACANE_STOR.STR_MESTO_ID = IZVOR_SM.STR_MESTO_ID(+) and '+
//                      'NVL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and '+
//                      '(NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.OBRAT_ID=PLACANE_STOR.OBRAT_ID) and '+
//                      'STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID(+) and '+
//                      'PLACANE_STOR.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) and '+
//                      'PLACANE_STOR.STORITEV_ID = STORITEV.STORITEV_ID(+) and '+
//                      'PLACANE_STOR.OBRAT_ID = :Obrat and '+
//                      'PLACANE_STOR.DATUM >= :OdDat and '+
//                      'PLACANE_STOR.DATUM <= :DoDat '+
//                'GROUP BY '+
//                      'STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV,STORITEV_KRITERIJ.KONTO_ID, '+
//                      'decode(nvl(STORITEV_KRITERIJ.STR_MESTO_ID,0),0,PLACANE_STOR.STR_MESTO_ID,STORITEV_KRITERIJ.STR_MESTO_ID), '+
//                      'decode(nvl(STORITEV_KRITERIJ.STR_MESTO_ID,0),0,IZVOR_SM.NAZIV,STORITEV_KRITERIJ.KONTO_ID), '+
//                      'STORITEV_KRITERIJ.STR_MESTO_ID,STR_MESTO.KNJIG_SIFRA, '+
//                      'PLACANE_STOR.DAVEK '+
//                'ORDER BY '+
//                      'STORITEV_KRITERIJ.STR_MESTO_ID,STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV, '+
//                      'PLACANE_STOR.DAVEK '
    else if (Recepcija_prm = 'HIT') AND (PlaciloIntV_prm <> 0) then
      Stavek := 'SELECT STORITEV_KRITERIJ.KRITERIJ_ID as KATEGORIJA, '+
                       'STORITEV_KRITERIJ.STR_MESTO_ID as GOT_NEGOT, '+
                       'STORITEV_KRITERIJ.NAZIV, STORITEV_KRITERIJ.KONTO_ID, '+
                       'decode(nvl(STORITEV_KRITERIJ.STR_MESTO_ID,0),0,STR_MESTO.KNJIG_SIFRA,STORITEV_KRITERIJ.STR_MESTO_ID) as STR_MESTO_ID, '+
                       'PLACANE_STOR.DAVEK, '+
                       'sum(PLACANE_STOR.KOLICINA) as Kolicina, '+
                       'sum(PLACANE_STOR.ZNESEK) as Znesek, '+
                       'sum(decode(PLACANE_STOR.GOT_NEGOT, '+IntToStr(PlaciloIntV_prm)+',0, 80,0, PLACANE_STOR.POPUST)) as Popust, '+
                       'sum(decode(PLACANE_STOR.GOT_NEGOT, '+IntToStr(PlaciloIntV_prm)+',PLACANE_STOR.POPUST, 80,PLACANE_STOR.POPUST, 0)) as Popust_int '+
                'FROM PLACANE_STOR, STORITEV, STORITEV_KRITERIJ, STR_MESTO '+
                'WHERE PLACANE_STOR.OBRAT_ID = STR_MESTO.STR_MESTO_ID(+) and '+
                      'NVL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and '+
                      '(NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.OBRAT_ID=PLACANE_STOR.OBRAT_ID) and '+
                      'STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID(+) and '+
                      'PLACANE_STOR.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) and '+
                      'PLACANE_STOR.STORITEV_ID = STORITEV.STORITEV_ID(+) and '+
                      'PLACANE_STOR.OBRAT_ID = :Obrat and '+
                      'PLACANE_STOR.DATUM >= :OdDat and '+
                      'PLACANE_STOR.DATUM <= :DoDat '+
                'GROUP BY '+
                      'STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV,STORITEV_KRITERIJ.KONTO_ID, '+
                      'STORITEV_KRITERIJ.STR_MESTO_ID,STR_MESTO.KNJIG_SIFRA, '+
                      'PLACANE_STOR.DAVEK '+
                'ORDER BY '+
                      'STORITEV_KRITERIJ.STR_MESTO_ID,STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV, '+
                      'PLACANE_STOR.DAVEK '
    else
      Stavek := 'SELECT STORITEV_KRITERIJ.KRITERIJ_ID as KATEGORIJA, '+
                       'case when coalesce(PLACANE_STOR.STR_MESTO_ID,0)=0 then case when coalesce(STORITEV_KRITERIJ.STR_MESTO_ID,0)=0 then PLACANE_STOR.OBRAT_ID else STORITEV_KRITERIJ.STR_MESTO_ID end else PLACANE_STOR.STR_MESTO_ID end as GOT_NEGOT, '+
                       'STORITEV_KRITERIJ.NAZIV, STORITEV_KRITERIJ.KONTO_ID, '+
                       'decode(nvl(STORITEV_KRITERIJ.STR_MESTO_ID,0),0,STR_MESTO.KNJIG_SIFRA,STORITEV_KRITERIJ.STR_MESTO_ID) as STR_MESTO_ID, '+
                       'PLACANE_STOR.DAVEK, '+
                       'sum(PLACANE_STOR.KOLICINA) as Kolicina, '+
                       'sum(PLACANE_STOR.ZNESEK) as Znesek, '+
                       'sum(PLACANE_STOR.POPUST) as Popust, '+
                       '0.0 as Popust_int '+
                'FROM PLACANE_STOR, STORITEV, STORITEV_KRITERIJ, STR_MESTO '+
                'WHERE PLACANE_STOR.OBRAT_ID = STR_MESTO.STR_MESTO_ID(+) and '+
                      'NVL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and '+
                      '(NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.OBRAT_ID=PLACANE_STOR.OBRAT_ID) and '+
                      'STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID(+) and '+
                      'PLACANE_STOR.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) and '+
                      'PLACANE_STOR.STORITEV_ID = STORITEV.STORITEV_ID(+) and '+
                      'PLACANE_STOR.OBRAT_ID = :Obrat and '+
                      'PLACANE_STOR.DATUM >= :OdDat and '+
                      'PLACANE_STOR.DATUM <= :DoDat '+
                'GROUP BY '+
                      'STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV,STORITEV_KRITERIJ.KONTO_ID, '+
                      'case when coalesce(PLACANE_STOR.STR_MESTO_ID,0)=0 then case when coalesce(STORITEV_KRITERIJ.STR_MESTO_ID,0)=0 then PLACANE_STOR.OBRAT_ID else STORITEV_KRITERIJ.STR_MESTO_ID end else PLACANE_STOR.STR_MESTO_ID end, '+
                      'STORITEV_KRITERIJ.STR_MESTO_ID,STR_MESTO.KNJIG_SIFRA, '+
                      'PLACANE_STOR.DAVEK '+
                'ORDER BY '+
                      'STORITEV_KRITERIJ.STR_MESTO_ID,KONTO_ID,STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV, '+
                      'PLACANE_STOR.DAVEK ';

    sqlPlacaneStor.Close;
    sqlPlacaneStor.SQL.Clear;
    sqlPlacaneStor.SQL.Add(KonvertSQL.Prevedi_SQL(Stavek));
    sqlPlacaneStor.ParamByName('Obrat').AsInteger := TekociObrat;
    sqlPlacaneStor.ParamByName('OdDat').AsDateTime := DatumGlavaOd;
    sqlPlacaneStor.ParamByName('DoDat').AsDateTime:= DatumGlavaDo;
    sqlPlacaneStor.Prepare;
    sqlPlacaneStor.Open;


    try
      sqlRacuni_placila.Close;
      sqlRacuni_placila.ParamByName('Obrat').AsInteger := TekociObrat;
      sqlRacuni_placila.ParamByName('OdDat').AsDateTime := DatumOd;
      sqlRacuni_placila.ParamByName('DoDat').AsDateTime := DatumDo;
      if Recepcija_prm='HIT' then begin
        sqlRacuni_placila.ParamByName('A_DNZ').AsInteger := 0;
        sqlRacuni_placila.ParamByName('A_DZ').AsInteger := 0;
        sqlRacuni_placila.ParamByName('StatR').AsString := 'X';
      end
      else begin
        sqlRacuni_placila.ParamByName('A_DNZ').AsInteger := AvansDNZ_prm;
        sqlRacuni_placila.ParamByName('A_DZ').AsInteger := AvansDZ_prm;
        sqlRacuni_placila.ParamByName('StatR').AsString := 'S';
      end;
      sqlRacuni_placila.Prepare;
      sqlRacuni_placila.Open;
    except
    end;
  end;
end;

procedure TQR_BlagDnev.QuickReportNeedData(Sender: TObject;
  var MoreData: Boolean);
begin
  MoreData := FPrvic;
  FPrvic := False;
end;

procedure TQR_BlagDnev.Group_dev_placBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  if sqlDevizna_placilaOZN_VAL.AsInteger = 999 then begin
    PrintBand := false;
    SubDetail_dev_plac.Enabled := false;
    Skup_dev_plac_tip.Enabled := false;
    {Glava_dev_plac.Enabled := false;}
  end
  else begin
    PrintBand := true;
    SubDetail_dev_plac.Enabled := true;
    Skup_dev_plac_tip.Enabled := true;
    SkupDevPlac_tip.Reset;
    {Glava_dev_plac.Enabled := true;}
  end;
end;

procedure TQR_BlagDnev.sqlNeplacRacCalcFields(DataSet: TDataSet);
begin
  sqlNeplacRac['ImeGosta'] := NazivGosta(sqlNeplacRacGOST_ID.Value);
  sqlNeplacRac['SobaGosta'] := StevilkaSobeGosta(sqlNeplacRacPRIJAVA_ID.AsInteger);
end;

procedure TQR_BlagDnev.QRLabel33Print(sender: TObject; var Value: String);
begin
  Value := FormatFloat('##,###,##0.00', QRExpr4.Value.dblResult - QRExpr3.Value.dblResult);
end;

procedure TQR_BlagDnev.sqlPlacaneStorCalcFields(DataSet: TDataSet);
begin
  if sqlPlacaneStorKOLICINA.AsFloat<>0 then
    sqlPlacaneStor['Cena'] := sqlPlacaneStorZNESEK.AsFloat /
                              sqlPlacaneStorKOLICINA.AsFloat
  else
    sqlPlacaneStor['Cena'] := 0;

  sqlPlacaneStor['Promet'] := sqlPlacaneStorZNESEK.AsFloat - sqlPlacaneStorPOPUST.AsFloat;

  if Recepcija_prm = 'HIT' then begin
    sqlPlacaneStor['Osnova'] := (sqlPlacaneStorPromet.AsFloat-sqlPlacaneStorPOPUST_INT.AsFloat) / (100 + sqlPlacaneStorDAVEK.AsFloat) * 100;

    sqlPlacaneStor['V_Davek'] := (sqlPlacaneStorPromet.AsFloat-sqlPlacaneStorPOPUST_INT.AsFloat) - sqlPlacaneStorOsnova.AsFloat;
  end
  else begin
    sqlPlacaneStor['Osnova'] := sqlPlacaneStorPromet.AsFloat / (100 + sqlPlacaneStorDAVEK.AsFloat) * 100;

    sqlPlacaneStor['V_Davek'] := sqlPlacaneStorPromet.AsFloat - sqlPlacaneStorOsnova.AsFloat;
  end;
end;

procedure TQR_BlagDnev.OpisG_NPrint(sender: TObject; var Value: String);

  function KontoIzKriterija(Sifra : LongInt) : string;
  begin
    Result := '';
    try
      dmSQL.Query('select KONTO_ID from STORITEV_KRITERIJ where KRITERIJ_ID='+IntToStr(Sifra), 'dbRecepc');
      if not dmSQL.Prazno then
        Result := dmSQL.SQL.FieldByName('KONTO_ID').AsString;
    except
    end;
  end;

begin
  Value := IntToStr(sqlPlacaneStorGOT_NEGOT.AsInteger) + ' - ' + sqlPlacaneStorKONTO_ID.AsString;
           {KontoIzKriterija(sqlPlacaneStorKATEGORIJA.AsInteger);}
end;

procedure TQR_BlagDnev.Glava_dev_placBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  PrintBand := not ((sqlDevizna_placilaOZN_VAL.AsInteger = 999) OR
                    (sqlDevizna_placila.EOF AND sqlDevizna_placila.BOF));
end;

procedure TQR_BlagDnev.QRDBText18Print(sender: TObject; var Value: String);
begin
  if Prevedi_prm then begin
    if dmObracun.SqlIztrzekZAVEZANEC.AsInteger = 0 then
      Value := PrevedenTekst('RAÈUNI')
    else if  dmObracun.SqlIztrzekZAVEZANEC.AsInteger = 1 then
      Value := PrevedenTekst('DOSTAVNICE')
    else if  dmObracun.SqlIztrzekZAVEZANEC.AsInteger div 10 = 1 then
      Value := PrevedenTekst('* PREJEMEK - PREJETI')
    else if  dmObracun.SqlIztrzekZAVEZANEC.AsInteger div 10 = 2 then
      Value := PrevedenTekst('PREJEMEK - KORIŠTENI')
    else if  dmObracun.SqlIztrzekZAVEZANEC.AsInteger div 10 = 3 then
      Value := PrevedenTekst('PREJEMEK - PREJETI IN KORIŠTENI')
    else
      Value := PrevedenTekst('INTERNO PLAÈILO');
  end
  else if (Recepcija_prm = 'HIT') then begin
    if (dmObracun.SqlIztrzekZAVEZANEC.AsInteger in [0,1]) then
      Value := PrevedenTekst('DNEVNI IZKUPIÈEK')
    else if  dmObracun.SqlIztrzekZAVEZANEC.AsInteger div 10 = 1 then
      Value := PrevedenTekst('* REZERVACIJE - PREJETO')
    else if  dmObracun.SqlIztrzekZAVEZANEC.AsInteger div 10 = 2 then
      Value := PrevedenTekst('REZERVACIJE - KORIŠÈENO')
    else if  dmObracun.SqlIztrzekZAVEZANEC.AsInteger div 10 = 3 then
      Value := PrevedenTekst('REZERVACIJE - PREJETO IN KORIŠÈENO')
    else
      Value := PrevedenTekst('INTERNO PLAÈILO');
  end
  else begin
    if dmObracun.SqlIztrzekZAVEZANEC.AsInteger = 0 then
      Value := PrevedenTekst('RAÈUNI')
    else if  dmObracun.SqlIztrzekZAVEZANEC.AsInteger = 1 then
      Value := PrevedenTekst('DOBAVNICE')
    else if  dmObracun.SqlIztrzekZAVEZANEC.AsInteger div 10 = 1 then
      Value := PrevedenTekst('* PREJEMEK - PREJETI')
    else if  dmObracun.SqlIztrzekZAVEZANEC.AsInteger div 10 = 2 then
      Value := PrevedenTekst('PREJEMEK - KORIŠÈENI')
    else if  dmObracun.SqlIztrzekZAVEZANEC.AsInteger div 10 = 3 then
      Value := PrevedenTekst('PREJEMEK - PREJETI IN KORIŠÈENI')
    else
      Value := PrevedenTekst('INTERNO PLAÈILO');
  end;
end;

procedure TQR_BlagDnev.QRDBText20Print(sender: TObject; var Value: String);
begin
  if (dmObracun.SqlIztrzekZAVEZANEC.AsInteger < 10) OR (Value = SIT_str) then
    Value := '';
end;

procedure TQR_BlagDnev.KarticaPrint(sender: TObject; var Value: String);
begin
  if sqlRacuni_placilaTIP_PLACILO_ID.AsInteger in [AvansDNZ_prm,AvansDZ_prm] then
    Value := PrevedenTekst('Vplaèila rezervacij - ') + sqlRacuni_placilaTIP_KARTICE.AsString
  else
    Value := sqlRacuni_placilaTIP.AsString + sqlRacuni_placilaTIP_KARTICE.AsString;
end;

procedure TQR_BlagDnev.sqlRacuni_placilaCalcFields(DataSet: TDataSet);
begin
  if sqlRacuni_placilaRACUN_ID.AsInteger = 0 then begin
    sqlRacuni_placila['DatumPlacila'] := null;
    if sqlRacuni_placilaVALUTA_ID.AsInteger <> VodilnaValuta_prm then
      sqlRacuni_placilaZNESEK_V_SIT.AsFloat := Tolarska_Cena(0, sqlRacuni_placilaDEVIZNI_ZNESEK.AsFloat, sqlRacuni_placilaVALUTA_ID.AsInteger, dmObracun.DatumDo)
    else
      sqlRacuni_placilaZNESEK_V_SIT.AsFloat := sqlRacuni_placilaDEVIZNI_ZNESEK.AsFloat;
  end
  else begin
    sqlRacuni_placilaDatumPlacila.AsDateTime := sqlRacuni_placilaDATUM_PLAC.AsDateTime;
    sqlRacuni_placilaZNESEK_V_SIT.AsFloat := sqlRacuni_placilaZNESEK.AsFloat;
  end;
end;

procedure TQR_BlagDnev.SkupajPlacStorBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
var
  Min_R,Max_R : LongInt;
  Min_AvR,Max_AvR : string;
  Iztrzek,Promet, Kumul, ZnesIntVoucher : Double;
  ZacDatum : TDateTime;
  Y,M,D : word;
begin
  with dmObracun do begin
    if IztrOK then
      Iztrzek := QRExpr1.Value.dblResult
    else
      Iztrzek := 0;

    if PromOK then
      Promet := QRExpr15.Value.dblResult
    else
      Promet := 0;

    SkupPlacila.Caption := FormatFloat('##,###,##0.00', Iztrzek);
    SkupStoritve.Caption:= FormatFloat('##,###,##0.00', Promet);
    Razlika.Caption     := FormatFloat('##,###,##0.00', Iztrzek - Promet);

    Kumul := 0;
    ZnesIntVoucher := 0;
    ZacDatum := Date;
    DecodeDate(DatumGlavaOd, Y,M,D);
    ZacDatum := EncodeDate(Y,M,1);

    try
      dmSQL.Query('select sum(ZNESEK) Kumulativa from SINT_PLACILA '+
                  'where OBRAT_ID = '+IntToStr(TekociObrat)+
                   ' and DATUM >= '+FormatSQLDate(ZacDatum)+
                   ' and DATUM < '+FormatSQLDate(DatumGlavaOd), 'dbRecepc');
      if not dmSQL.Prazno then
        Kumul := dmSQL.SQL.FieldByName('KUMULATIVA').AsFloat;
    except
    end;

    Kumulativa.Caption:= FormatFloat('##,###,##0.00', Kumul);

    if (Recepcija_prm = 'HIT') AND Bally_prm then begin
      try
{
       razdeljeno na reklamo, klug kartoco in bun ugodnosti:
       
select sum(case when PL.METODA=8 then PS.POPUST_INT else 0 end) ZNESEK_REKL,
       sum(case when PL.METODA=11 then PS.POPUST_INT else 0 end) ZNESEK_KK,  
       sum(case when PL.METODA not in (8,11) then PS.POPUST_INT else 0 end) ZNESEK_BU  
from PLACANE_STOR PS, PLACILO PL
                    where PS.GOT_NEGOT = PL.TIP_PLACILO_ID
                      and PS.POPUST_INT <> 0 
}

        dmSQL.Query('select sum(POPUST_INT) ZNESEK from PLACANE_STOR '+
                    'where OBRAT_ID = '+IntToStr(TekociObrat)+
                     ' and DATUM >= '+FormatSQLDate(DatumGlavaOd)+
                     ' and DATUM <= '+FormatSQLDate(DatumGlavaDo), 'dbRecepc');
        if not dmSQL.Prazno then
          ZnesIntVoucher := dmSQL.SQL.FieldByName('ZNESEK').AsFloat;
      except
      end;
    end
    else if Recepcija_prm = 'HIT' then begin
      try
        dmSQL.Query('select sum(ZNESEK) ZNESEK from PLACANE_STOR '+
                    'where OBRAT_ID = '+IntToStr(TekociObrat)+
                     ' and DATUM >= '+FormatSQLDate(DatumGlavaOd)+
                     ' and DATUM <= '+FormatSQLDate(DatumGlavaDo)+
                     ' and GOT_NEGOT in ('+IntToStr(PlaciloIntV_prm)+',80)', 'dbRecepc');
//                     ' and GOT_NEGOT = '+IntToStr(PlaciloIntV_prm), 'dbRecepc');
        if not dmSQL.Prazno then
          ZnesIntVoucher := dmSQL.SQL.FieldByName('ZNESEK').AsFloat;
      except
      end;
    end;

    Voucher.Caption:= FormatFloat('##,###,##0.00', ZnesIntVoucher);
    Skupaj.Caption:= FormatFloat('##,###,##0.00', Iztrzek + ZnesIntVoucher);

    Min_R := 0;
    Max_R := 0;
    Min_AvR := '';
    Max_AvR := '';

    if Dokument_id_prm then begin
      try
        if MsSQL then
          dmSQL.Query('select Min(RIGHT(REPLICATE('' '', 9) + DOKUMENT_ID, 9)) as MinRac, Max(RIGHT(REPLICATE('' '', 9) + DOKUMENT_ID, 9)) as MaxRac  from RACUNI '+
                      'where RACUNI.OBRAT_ID = '+IntToStr(TekociObrat)+
                       ' and RACUNI.DATUM_RACUNA >= '+FormatSQLDateTime(DatumOd)+
                       ' and RACUNI.DATUM_RACUNA <= '+FormatSQLDateTime(DatumDo)+
                       ' and RACUNI.VRSTA = 0 '+
                       ' and RACUNI.STATUS between 1 and 2 ', 'dbRecepc')
        else
          dmSQL.Query('select Min(LPAD(DOKUMENT_ID,9)) as MinRac, Max(LPAD(DOKUMENT_ID,9)) as MaxRac from RACUNI '+
                      'where RACUNI.OBRAT_ID = '+IntToStr(TekociObrat)+
                       ' and RACUNI.DATUM_RACUNA >= '+FormatSQLDateTime(DatumOd)+
                       ' and RACUNI.DATUM_RACUNA <= '+FormatSQLDateTime(DatumDo)+
                       ' and RACUNI.VRSTA = 0 '+
                       ' and RACUNI.STATUS between 1 and 2 ', 'dbRecepc');

        if not dmSQL.Prazno then begin
          Min_R := dmSQL.SQL.FieldByName('MinRac').AsInteger;
          Max_R := dmSQL.SQL.FieldByName('MaxRac').AsInteger;
        end;
      except
      end;

      if AvansJeRacun_prm then begin
        try
          dmSQL.Query('select Min(LPAD(DOKUMENT_ID,9)) as MinRac, Max(LPAD(DOKUMENT_ID,9)) as MaxRac  from RACUNI '+
                      'where RACUNI.OBRAT_ID = '+IntToStr(TekociObrat)+
                       ' and RACUNI.DATUM_RACUNA >= '+FormatSQLDateTime(DatumOd)+
                       ' and RACUNI.DATUM_RACUNA <= '+FormatSQLDateTime(DatumDo)+
                       ' and RACUNI.VRSTA = 1 '+
                       ' and RACUNI.STATUS between 1 and 2 ', 'dbRecepc');

          if not dmSQL.Prazno then begin
            Min_AvR := dmSQL.SQL.FieldByName('MinRac').AsString;
            Max_AvR := dmSQL.SQL.FieldByName('MaxRac').AsString;
          end;
        except
        end;
      end;

    end
    else begin
      try
        dmSQL.Query('select Min(RACUN_ID) as MinRac, Max(RACUN_ID) as MaxRac from RACUNI '+
                    'where RACUNI.OBRAT_ID = '+IntToStr(TekociObrat)+
                     ' and RACUNI.DATUM_RACUNA >= '+FormatSQLDateTime(DatumOd)+
                     ' and RACUNI.DATUM_RACUNA <= '+FormatSQLDateTime(DatumDo)+
                     ' and RACUNI.VRSTA = 0 '+
                     ' and RACUNI.STATUS between 1 and 2 ', 'dbRecepc');

        if not dmSQL.Prazno then begin
          Min_R := dmSQL.SQL.FieldByName('MinRac').AsInteger;
          Max_R := dmSQL.SQL.FieldByName('MaxRac').AsInteger;
        end;

      except
      end;
    end;

    MinR.Caption := IntToStr(Min_R);
    MaxR.Caption := IntToStr(Max_R);
    if AvansJeRacun_prm AND Dokument_id_prm then begin
      MinAvR.Caption := Trim(Min_AvR);
      MaxAvR.Caption := Trim(Max_AvR);
    end;
  end;
end;

procedure TQR_BlagDnev.SkupajTIPBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  PrintBand := dmObracun.SqlIztrzekTIP.AsInteger <> 1;
end;

procedure TQR_BlagDnev.QRExpr18Print(sender: TObject; var Value: string);
begin
  IztrOK := true;
end;

procedure TQR_BlagDnev.QRExpr1Print(sender: TObject; var Value: String);
begin
  IztrOK := true;
end;

procedure TQR_BlagDnev.QRExpr9Print(sender: TObject; var Value: String);
begin
  PromOK := true;
end;

end.
