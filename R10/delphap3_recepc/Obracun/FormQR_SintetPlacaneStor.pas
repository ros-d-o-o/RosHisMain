unit FormQR_SintetPlacaneStor;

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
  TQRSintetPlacaneStor = class(TForm)
    PageHeader: TQRBand;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
    QRLabel9: TQRLabel;
    Naziv_obrate: TQRLabel;
    QRLabel3: TQRLabel;
    DatumOd: TQRLabel;
    QRLabel13: TQRLabel;
    DatumDo: TQRLabel;
    Detail: TQRBand;
    PageFooter: TQRBand;
    QRDateTime: TQRSysData;
    QRBand1: TQRBand;
    QRLabel6: TQRLabel;
    QuickReport: TQuickRep;
    Kolicina: TQRDBText;
    Cena: TQRDBText;
    Znesek: TQRDBText;
    QRLabel1: TQRLabel;
    QRShape1: TQRShape;
    NogaG_N: TQRBand;
    QRLabel7: TQRLabel;
    QRShape2: TQRShape;
    NogaKateg: TQRBand;
    QRLabel10: TQRLabel;
    QRShape3: TQRShape;
    OpisKategirije: TQRLabel;
    Group_G_N: TQRGroup;
    OpisG_N: TQRLabel;
    Group_Kateg: TQRGroup;
    QRExpr3: TQRExpr;
    QRExpr4: TQRExpr;
    QRExpr5: TQRExpr;
    QRLabel11: TQRLabel;
    QRLabel27: TQRLabel;
    QRLabel28: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabel24: TQRLabel;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRExpr6: TQRExpr;
    QRExpr7: TQRExpr;
    QRExpr8: TQRExpr;
    QRDBText10: TQRDBText;
    QRDBText11: TQRDBText;
    QRDBText12: TQRDBText;
    QRExpr9: TQRExpr;
    QRExpr10: TQRExpr;
    QRExpr11: TQRExpr;
    QRExpr12: TQRExpr;
    QRExpr13: TQRExpr;
    QRExpr14: TQRExpr;
    QRExpr15: TQRExpr;
    QRExpr16: TQRExpr;
    QRExpr17: TQRExpr;
    sqlPlacaneStor: TFDQuery;
    sqlPlacaneStorCena: TFloatField;
    sqlPlacaneStorOsnova: TFloatField;
    sqlPlacaneStorKATEGORIJA: TFloatField;
    sqlPlacaneStorGOT_NEGOT: TFloatField;
    sqlPlacaneStorNAZIV: TStringField;
    sqlPlacaneStorKOLICINA: TFloatField;
    sqlPlacaneStorZNESEK: TFloatField;
    sqlPlacaneStorDAVEK: TFloatField;
    sqlPlacaneStorPOPUST: TFloatField;
    sqlPlacaneStorPromet: TFloatField;
    sqlPlacaneStorV_Davek: TFloatField;
    QRDBText1: TQRDBText;
    sqlPlacaneStorKONTO_ID: TStringField;
    QRDBText2: TQRDBText;
    QRLabel2: TQRLabel;
    sqlPlacaneStorSTR_MESTO_ID: TStringField;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    procedure DatumOdPrint(sender: TObject; var Value: string);
    procedure DatumDoPrint(sender: TObject; var Value: string);
    procedure Naziv_obratePrint(sender: TObject; var Value: string);
    procedure OpisG_NPrint(sender: TObject; var Value: string);
    procedure OpisKategirijePrint(sender: TObject; var Value: string);
    procedure Group_KategBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure NogaKategBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure sqlPlacaneStorCalcFields(DataSet: TDataSet);
    procedure Group_G_NBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure NogaG_NBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QuickReportBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
  private
    { Private declarations }
    ID_oper : byte;
    ID_VsiObrati : boolean;
  public
    { Public declarations }
  end;

var
  QRSintetPlacaneStor: TQRSintetPlacaneStor;

  procedure ObdelajSintetikoPlacaneStoritve(ID : byte);

implementation

uses
  DataObracun, DataStor_Cenik, DataProstori, OdjavaGlob, UnitKonvertSQL, 
  DataSQL, AppGlob, Global_params, UnitListeREC, UnitPrevod;

{$R *.DFM}

procedure ObdelajSintetikoPlacaneStoritve(ID : byte);
var
  Stavek : string;
begin       { ObdelajPlacaneStoritve }
  QRSintetPlacaneStor.ID_oper := ID;
  QRSintetPlacaneStor.ID_VsiObrati := false{VsiObrati};

  with QRSintetPlacaneStor,dmObracun do begin

    if MsSql then begin
      if ID_oper = 1 then begin   { pregled za obrat }
        Stavek := 'SELECT 1.0 as KATEGORIJA, '+
                         'PLACANE_STOR.GOT_NEGOT, STORITEV_KRITERIJ.NAZIV, STORITEV_KRITERIJ.KONTO_ID, '+
                         'CONVERT(VARCHAR(40),CASE STORITEV_KRITERIJ.STR_MESTO_ID WHEN null THEN PLACANE_STOR.STR_MESTO_ID ELSE STORITEV_KRITERIJ.STR_MESTO_ID END) as STR_MESTO_ID, '+
                         'PLACANE_STOR.DAVEK, '+
                         'sum(PLACANE_STOR.KOLICINA) as Kolicina, '+
                         'sum(PLACANE_STOR.ZNESEK) as Znesek, '+
                         'sum(PLACANE_STOR.POPUST) as Popust '+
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
                        'PLACANE_STOR.GOT_NEGOT, '+
                        'STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV, STORITEV_KRITERIJ.KONTO_ID, '+
                        'STORITEV_KRITERIJ.STR_MESTO_ID,PLACANE_STOR.STR_MESTO_ID, '+
                        'PLACANE_STOR.DAVEK '+
                  'ORDER BY '+
                        'PLACANE_STOR.GOT_NEGOT, '+
                        'STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV, '+
                        'PLACANE_STOR.DAVEK ';
      end

      else if ID_oper = 2 then begin                  { pregled po kategorijah }
        Stavek := 'SELECT PLACANE_STOR.KATEGORIJA, '+
                         'PLACANE_STOR.GOT_NEGOT, STORITEV_KRITERIJ.NAZIV, STORITEV_KRITERIJ.KONTO_ID, '+
                         'CONVERT(VARCHAR(40),CASE STORITEV_KRITERIJ.STR_MESTO_ID WHEN null THEN PLACANE_STOR.STR_MESTO_ID ELSE STORITEV_KRITERIJ.STR_MESTO_ID END) as STR_MESTO_ID, '+
                         'PLACANE_STOR.DAVEK, '+
                         'sum(PLACANE_STOR.KOLICINA) as Kolicina, '+
                         'sum(PLACANE_STOR.ZNESEK) as Znesek, '+
                         'sum(PLACANE_STOR.POPUST) as Popust '+
                  'FROM   PLACANE_STOR LEFT OUTER JOIN STR_MESTO ON PLACANE_STOR.OBRAT_ID=STR_MESTO.STR_MESTO_ID '+
                  '                    LEFT OUTER JOIN STORITEV ON (PLACANE_STOR.STORITEV_ID=STORITEV.STORITEV_ID AND '+
                  '                                                 PLACANE_STOR.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE) '+
                  '                    LEFT OUTER JOIN STORITEV_KRITERIJ ON STORITEV.KRITERIJ_ID_1=STORITEV_KRITERIJ.KRITERIJ_ID '+
                  'WHERE ISNULL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and '+
                        '(ISNULL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.OBRAT_ID=PLACANE_STOR.OBRAT_ID) and '+
                        'PLACANE_STOR.OBRAT_ID = :Obrat and '+
                        'PLACANE_STOR.KATEGORIJA >= :KatOd and '+
                        'PLACANE_STOR.KATEGORIJA <= :KatDo and '+
                        'PLACANE_STOR.DATUM >= :OdDat and '+
                        'PLACANE_STOR.DATUM <= :DoDat '+
                  'GROUP BY '+
                        'PLACANE_STOR.KATEGORIJA,PLACANE_STOR.GOT_NEGOT, '+
                        'STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV, STORITEV_KRITERIJ.KONTO_ID, '+
                        'STORITEV_KRITERIJ.STR_MESTO_ID,PLACANE_STOR.STR_MESTO_ID, '+
                        'PLACANE_STOR.DAVEK '+
                  'ORDER BY '+
                        'PLACANE_STOR.KATEGORIJA,PLACANE_STOR.GOT_NEGOT, '+
                        'STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV, '+
                        'PLACANE_STOR.DAVEK ';
      end

      else if (ID_oper = 4) then begin                  { po plaèilih in plaènikih }
        Stavek := 'SELECT PLACANE_STOR.GOT_NEGOT as KATEGORIJA, '+
                         'PLACANE_STOR.PARTNER_ID as GOT_NEGOT, STORITEV_KRITERIJ.NAZIV, STORITEV_KRITERIJ.KONTO_ID, '+
                         'CONVERT(VARCHAR(40),CASE STORITEV_KRITERIJ.STR_MESTO_ID WHEN null THEN PLACANE_STOR.STR_MESTO_ID ELSE STORITEV_KRITERIJ.STR_MESTO_ID END) as STR_MESTO_ID, '+
                         'PLACANE_STOR.DAVEK, '+
                         'sum(PLACANE_STOR.KOLICINA) as Kolicina, '+
                         'sum(PLACANE_STOR.ZNESEK) as Znesek, '+
                         'sum(PLACANE_STOR.POPUST) as Popust '+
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
                        'PLACANE_STOR.GOT_NEGOT,PLACANE_STOR.PARTNER_ID, '+
                        'STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV, STORITEV_KRITERIJ.KONTO_ID, '+
                        'STORITEV_KRITERIJ.STR_MESTO_ID,PLACANE_STOR.STR_MESTO_ID, '+
                        'PLACANE_STOR.DAVEK '+
                  'ORDER BY '+
                        'PLACANE_STOR.GOT_NEGOT,PLACANE_STOR.PARTNER_ID, '+
                        'STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV, '+
                        'PLACANE_STOR.DAVEK ';
      end

      else if (ID_oper = 5) then begin                  { DNZ / DZ }
        Stavek := 'SELECT 1.0 as KATEGORIJA, '+
                         'PLACILO.ZAVEZANEC as GOT_NEGOT, STORITEV_KRITERIJ.NAZIV, STORITEV_KRITERIJ.KONTO_ID, '+
                         'CONVERT(VARCHAR(40),CASE STORITEV_KRITERIJ.STR_MESTO_ID WHEN null THEN PLACANE_STOR.STR_MESTO_ID ELSE STORITEV_KRITERIJ.STR_MESTO_ID END) as STR_MESTO_ID, '+
                         'PLACANE_STOR.DAVEK, '+
                         'sum(PLACANE_STOR.KOLICINA) as Kolicina, '+
                         'sum(PLACANE_STOR.ZNESEK) as Znesek, '+
                         'sum(PLACANE_STOR.POPUST) as Popust '+
                  'FROM   PLACANE_STOR LEFT OUTER JOIN STR_MESTO ON PLACANE_STOR.OBRAT_ID=STR_MESTO.STR_MESTO_ID '+
                  '                    LEFT OUTER JOIN STORITEV ON (PLACANE_STOR.STORITEV_ID=STORITEV.STORITEV_ID AND '+
                  '                                                 PLACANE_STOR.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE) '+
                  '                    LEFT OUTER JOIN STORITEV_KRITERIJ ON STORITEV.KRITERIJ_ID_1=STORITEV_KRITERIJ.KRITERIJ_ID '+
                  '     , PLACILO  '+
                  'WHERE ISNULL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and '+
                        '(ISNULL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.OBRAT_ID=PLACANE_STOR.OBRAT_ID) and '+
                        'PLACANE_STOR.GOT_NEGOT = PLACILO.TIP_PLACILO_ID and '+
                        'PLACANE_STOR.OBRAT_ID = :Obrat and '+
                        'PLACANE_STOR.DATUM >= :OdDat and '+
                        'PLACANE_STOR.DATUM <= :DoDat '+
                  'GROUP BY '+
                        'PLACILO.ZAVEZANEC, '+
                        'STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV, STORITEV_KRITERIJ.KONTO_ID, '+
                        'STORITEV_KRITERIJ.STR_MESTO_ID,PLACANE_STOR.STR_MESTO_ID, '+
                        'PLACANE_STOR.DAVEK '+
                  'ORDER BY '+
                        'GOT_NEGOT, '+
                        'STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV, '+
                        'PLACANE_STOR.DAVEK ';
      end

      else begin                  { sumarni pregled }
        Stavek := 'SELECT STORITEV_KRITERIJ.KRITERIJ_ID as KATEGORIJA, '+
                         'STORITEV_KRITERIJ.STR_MESTO_ID as GOT_NEGOT, '+
                         'STORITEV_KRITERIJ.NAZIV, STORITEV_KRITERIJ.KONTO_ID, '+
                         'CONVERT(VARCHAR(40),CASE STORITEV_KRITERIJ.STR_MESTO_ID WHEN null THEN PLACANE_STOR.STR_MESTO_ID ELSE STORITEV_KRITERIJ.STR_MESTO_ID END) as STR_MESTO_ID, '+
                         'PLACANE_STOR.DAVEK, '+
                         'sum(PLACANE_STOR.KOLICINA) as Kolicina, '+
                         'sum(PLACANE_STOR.ZNESEK) as Znesek, '+
                         'sum(PLACANE_STOR.POPUST) as Popust '+
                  'FROM   PLACANE_STOR LEFT OUTER JOIN STR_MESTO ON PLACANE_STOR.OBRAT_ID=STR_MESTO.STR_MESTO_ID '+
                  '                    LEFT OUTER JOIN STORITEV ON (PLACANE_STOR.STORITEV_ID=STORITEV.STORITEV_ID AND '+
                  '                                                 PLACANE_STOR.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE) '+
                  '                    LEFT OUTER JOIN STORITEV_KRITERIJ ON STORITEV.KRITERIJ_ID_1=STORITEV_KRITERIJ.KRITERIJ_ID '+
                  'WHERE ISNULL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and '+
                        '(ISNULL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.OBRAT_ID=PLACANE_STOR.OBRAT_ID) and '+
                        'NVL(STORITEV_KRITERIJ.PROMET_DA_NE,''D'') = ''D'' and '+
                        'PLACANE_STOR.OBRAT_ID = :Obrat and '+
                        'PLACANE_STOR.DATUM >= :OdDat and '+
                        'PLACANE_STOR.DATUM <= :DoDat '+
                  'GROUP BY '+
                        'STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV, STORITEV_KRITERIJ.KONTO_ID, '+
                        'STORITEV_KRITERIJ.STR_MESTO_ID,PLACANE_STOR.STR_MESTO_ID, '+
                        'PLACANE_STOR.DAVEK '+
                  'ORDER BY '+
                        'STORITEV_KRITERIJ.STR_MESTO_ID,STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV, '+
                        'PLACANE_STOR.DAVEK ';
      end;
    end

    else begin  { oracle }
      if ID_oper = 1 then begin   { pregled za obrat }
        Stavek := 'SELECT 1.0 as KATEGORIJA, '+
                         'PLACANE_STOR.GOT_NEGOT, STORITEV_KRITERIJ.NAZIV, STORITEV_KRITERIJ.KONTO_ID, '+
                         'to_char(decode(nvl(STORITEV_KRITERIJ.STR_MESTO_ID,0),0,PLACANE_STOR.STR_MESTO_ID,STORITEV_KRITERIJ.STR_MESTO_ID)) as STR_MESTO_ID, '+
                         'PLACANE_STOR.DAVEK, '+
                         'sum(PLACANE_STOR.KOLICINA) as Kolicina, '+
                         'sum(PLACANE_STOR.ZNESEK) as Znesek, '+
                         'sum(PLACANE_STOR.POPUST) as Popust '+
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
                        'PLACANE_STOR.GOT_NEGOT, '+
                        'STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV, STORITEV_KRITERIJ.KONTO_ID, '+
                        'STORITEV_KRITERIJ.STR_MESTO_ID,PLACANE_STOR.STR_MESTO_ID, '+
                        'PLACANE_STOR.DAVEK '+
                  'ORDER BY '+
                        'PLACANE_STOR.GOT_NEGOT, '+
                        'STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV, '+
                        'PLACANE_STOR.DAVEK ';
      end

      else if ID_oper = 2 then begin                  { pregled po kategorijah }
        Stavek := 'SELECT PLACANE_STOR.KATEGORIJA, '+
                         'PLACANE_STOR.GOT_NEGOT, STORITEV_KRITERIJ.NAZIV, STORITEV_KRITERIJ.KONTO_ID, '+
                         'to_char(decode(nvl(STORITEV_KRITERIJ.STR_MESTO_ID,0),0,PLACANE_STOR.STR_MESTO_ID,STORITEV_KRITERIJ.STR_MESTO_ID)) as STR_MESTO_ID, '+
                         'PLACANE_STOR.DAVEK, '+
                         'sum(PLACANE_STOR.KOLICINA) as Kolicina, '+
                         'sum(PLACANE_STOR.ZNESEK) as Znesek, '+
                         'sum(PLACANE_STOR.POPUST) as Popust '+
                  'FROM PLACANE_STOR, STORITEV, STORITEV_KRITERIJ, STR_MESTO '+
                  'WHERE PLACANE_STOR.OBRAT_ID = STR_MESTO.STR_MESTO_ID(+) and '+
                        'NVL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and '+
                        '(NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.OBRAT_ID=PLACANE_STOR.OBRAT_ID) and '+
                        'STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID(+) and '+
                        'PLACANE_STOR.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) and '+
                        'PLACANE_STOR.STORITEV_ID = STORITEV.STORITEV_ID(+) and '+
                        'PLACANE_STOR.OBRAT_ID = :Obrat and '+
                        'PLACANE_STOR.KATEGORIJA >= :KatOd and '+
                        'PLACANE_STOR.KATEGORIJA <= :KatDo and '+
                        'PLACANE_STOR.DATUM >= :OdDat and '+
                        'PLACANE_STOR.DATUM <= :DoDat '+
                  'GROUP BY '+
                        'PLACANE_STOR.KATEGORIJA,PLACANE_STOR.GOT_NEGOT, '+
                        'STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV, STORITEV_KRITERIJ.KONTO_ID, '+
                        'STORITEV_KRITERIJ.STR_MESTO_ID,PLACANE_STOR.STR_MESTO_ID, '+
                        'PLACANE_STOR.DAVEK '+
                  'ORDER BY '+
                        'PLACANE_STOR.KATEGORIJA,PLACANE_STOR.GOT_NEGOT, '+
                        'STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV, '+
                        'PLACANE_STOR.DAVEK ';
      end

// Igor 04.11.2013 >>
      else if (ID_oper = 6) then begin                  { pregled po kategorijah in DNZ / DZ }
        Stavek := 'SELECT PLACANE_STOR.KATEGORIJA, '+
                         'PLACILO.ZAVEZANEC as GOT_NEGOT, STORITEV_KRITERIJ.NAZIV, STORITEV_KRITERIJ.KONTO_ID, '+
                         'to_char(decode(nvl(STORITEV_KRITERIJ.STR_MESTO_ID,0),0,PLACANE_STOR.STR_MESTO_ID,STORITEV_KRITERIJ.STR_MESTO_ID)) as STR_MESTO_ID, '+
                         'PLACANE_STOR.DAVEK, '+
                         'sum(PLACANE_STOR.KOLICINA) as Kolicina, '+
                         'sum(PLACANE_STOR.ZNESEK) as Znesek, '+
                         'sum(PLACANE_STOR.POPUST) as Popust '+
                  'FROM PLACANE_STOR, STORITEV, STORITEV_KRITERIJ, STR_MESTO, PLACILO  '+
                  'WHERE PLACANE_STOR.OBRAT_ID = STR_MESTO.STR_MESTO_ID(+) and '+
                        'NVL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and '+
                        '(NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.OBRAT_ID=PLACANE_STOR.OBRAT_ID) and '+
                        'STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID(+) and '+
                        'PLACANE_STOR.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) and '+
                        'PLACANE_STOR.STORITEV_ID = STORITEV.STORITEV_ID(+) and '+
                        'PLACANE_STOR.GOT_NEGOT = PLACILO.TIP_PLACILO_ID and '+
                        'PLACANE_STOR.OBRAT_ID = :Obrat and '+
                        'PLACANE_STOR.KATEGORIJA >= :KatOd and '+
                        'PLACANE_STOR.KATEGORIJA <= :KatDo and '+
                        'PLACANE_STOR.DATUM >= :OdDat and '+
                        'PLACANE_STOR.DATUM <= :DoDat '+
                  'GROUP BY '+
                        'PLACANE_STOR.KATEGORIJA,PLACILO.ZAVEZANEC, '+
                        'STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV, STORITEV_KRITERIJ.KONTO_ID, '+
                        'STORITEV_KRITERIJ.STR_MESTO_ID,PLACANE_STOR.STR_MESTO_ID, '+
                        'PLACANE_STOR.DAVEK '+
                  'ORDER BY '+
                        'PLACANE_STOR.KATEGORIJA,GOT_NEGOT, '+
                        'STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV, '+
                        'PLACANE_STOR.DAVEK ';
      end
// Igor 04.11.2013 <<

      else if (ID_oper = 4) AND (Recepcija_prm='BLED_GHT') then begin                  { po plaèilih in plaènikih }
        Stavek := 'SELECT PLACANE_STOR.GOT_NEGOT as KATEGORIJA, '+
                         'PLACANE_STOR.PARTNER_ID as GOT_NEGOT, STORITEV_KRITERIJ.NAZIV, STORITEV_KRITERIJ.KONTO_ID, '+
                         'rpad(DECODE(STORITEV_KRITERIJ.KONTO_ID,265330,'''',STR_MESTO.D_NALOG),40,'' '') AS STR_MESTO_ID, '+
  //                       'rpad(nvl(DECODE(STORITEV_KRITERIJ.PROMET_DA_NE,''N'','''',STR_MESTO.D_NALOG),'' ''),40,'' '') AS STR_MESTO_ID, '+
                         'PLACANE_STOR.DAVEK, '+
                         'sum(PLACANE_STOR.KOLICINA) as Kolicina, '+
                         'sum(PLACANE_STOR.ZNESEK) as Znesek, '+
                         'sum(PLACANE_STOR.POPUST) as Popust '+
                  'FROM PLACANE_STOR, STORITEV, STORITEV_KRITERIJ, STR_MESTO '+
                  'WHERE STR_MESTO.STR_MESTO_ID = DECODE(NVL(STORITEV_KRITERIJ.STR_MESTO_ID,0), 0, PLACANE_STOR.STR_MESTO_ID, STORITEV_KRITERIJ.STR_MESTO_ID) and '+
                        'NVL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and '+
                        '(NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.OBRAT_ID=PLACANE_STOR.OBRAT_ID) and '+
                        'STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID(+) and '+
                        'PLACANE_STOR.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) and '+
                        'PLACANE_STOR.STORITEV_ID = STORITEV.STORITEV_ID(+) and '+
                        'PLACANE_STOR.OBRAT_ID = :Obrat and '+
                        'PLACANE_STOR.DATUM >= :OdDat and '+
                        'PLACANE_STOR.DATUM <= :DoDat '+
                  'GROUP BY '+
                        'PLACANE_STOR.GOT_NEGOT,PLACANE_STOR.PARTNER_ID, '+
                        'STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV, STORITEV_KRITERIJ.KONTO_ID, '+
                        'DECODE(NVL(STORITEV_KRITERIJ.STR_MESTO_ID,0), 0, PLACANE_STOR.STR_MESTO_ID, STORITEV_KRITERIJ.STR_MESTO_ID), '+
                        'DECODE(STORITEV_KRITERIJ.KONTO_ID,265330,'''',STR_MESTO.D_NALOG), '+
                        'PLACANE_STOR.DAVEK '+
                  'ORDER BY '+
                        'PLACANE_STOR.GOT_NEGOT,PLACANE_STOR.PARTNER_ID, '+
                        'STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV, '+
                        'PLACANE_STOR.DAVEK ';
      end
      else if (ID_oper = 4) AND (Recepcija_prm<>'BLED_GHT') then begin                  { po plaèilih in plaènikih }
        Stavek := 'SELECT PLACANE_STOR.GOT_NEGOT as KATEGORIJA, '+
                         'PLACANE_STOR.PARTNER_ID as GOT_NEGOT, STORITEV_KRITERIJ.NAZIV, STORITEV_KRITERIJ.KONTO_ID, '+
                         'to_char(decode(nvl(STORITEV_KRITERIJ.STR_MESTO_ID,0),0,PLACANE_STOR.STR_MESTO_ID,STORITEV_KRITERIJ.STR_MESTO_ID)) as STR_MESTO_ID, '+
                         'PLACANE_STOR.DAVEK, '+
                         'sum(PLACANE_STOR.KOLICINA) as Kolicina, '+
                         'sum(PLACANE_STOR.ZNESEK) as Znesek, '+
                         'sum(PLACANE_STOR.POPUST) as Popust '+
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
                        'PLACANE_STOR.GOT_NEGOT,PLACANE_STOR.PARTNER_ID, '+
                        'STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV, STORITEV_KRITERIJ.KONTO_ID, '+
                        'STORITEV_KRITERIJ.STR_MESTO_ID,PLACANE_STOR.STR_MESTO_ID, '+
                        'PLACANE_STOR.DAVEK '+
                  'ORDER BY '+
                        'PLACANE_STOR.GOT_NEGOT,PLACANE_STOR.PARTNER_ID, '+
                        'STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV, '+
                        'PLACANE_STOR.DAVEK ';
      end

      else if (ID_oper = 5) then begin                  { DNZ / DZ }
        Stavek := 'SELECT 1.0 as KATEGORIJA, '+
                         'PLACILO.ZAVEZANEC as GOT_NEGOT, STORITEV_KRITERIJ.NAZIV, STORITEV_KRITERIJ.KONTO_ID, '+
                         'to_char(decode(nvl(STORITEV_KRITERIJ.STR_MESTO_ID,0),0,PLACANE_STOR.STR_MESTO_ID,STORITEV_KRITERIJ.STR_MESTO_ID)) as STR_MESTO_ID, '+
                         'PLACANE_STOR.DAVEK, '+
                         'sum(PLACANE_STOR.KOLICINA) as Kolicina, '+
                         'sum(PLACANE_STOR.ZNESEK) as Znesek, '+
                         'sum(PLACANE_STOR.POPUST) as Popust '+
                  'FROM PLACANE_STOR, STORITEV, STORITEV_KRITERIJ, STR_MESTO, PLACILO  '+
                  'WHERE PLACANE_STOR.OBRAT_ID = STR_MESTO.STR_MESTO_ID(+) and '+
                        'NVL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and '+
                        '(NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.OBRAT_ID=PLACANE_STOR.OBRAT_ID) and '+
                        'STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID(+) and '+
                        'PLACANE_STOR.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) and '+
                        'PLACANE_STOR.STORITEV_ID = STORITEV.STORITEV_ID(+) and '+
                        'PLACANE_STOR.GOT_NEGOT = PLACILO.TIP_PLACILO_ID and '+
                        'PLACANE_STOR.OBRAT_ID = :Obrat and '+
                        'PLACANE_STOR.DATUM >= :OdDat and '+
                        'PLACANE_STOR.DATUM <= :DoDat '+
                  'GROUP BY '+
                        'PLACILO.ZAVEZANEC, '+
                        'STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV, STORITEV_KRITERIJ.KONTO_ID, '+
                        'STORITEV_KRITERIJ.STR_MESTO_ID,PLACANE_STOR.STR_MESTO_ID, '+
                        'PLACANE_STOR.DAVEK '+
                  'ORDER BY '+
                        'GOT_NEGOT, '+
                        'STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV, '+
                        'PLACANE_STOR.DAVEK ';
      end

      else begin                  { sumarni pregled }
        Stavek := 'SELECT STORITEV_KRITERIJ.KRITERIJ_ID as KATEGORIJA, '+
                         'STORITEV_KRITERIJ.STR_MESTO_ID as GOT_NEGOT, '+
                         'STORITEV_KRITERIJ.NAZIV, STORITEV_KRITERIJ.KONTO_ID, '+
                         'to_char(decode(nvl(STORITEV_KRITERIJ.STR_MESTO_ID,0),0,PLACANE_STOR.STR_MESTO_ID,STORITEV_KRITERIJ.STR_MESTO_ID)) as STR_MESTO_ID, '+
                         'PLACANE_STOR.DAVEK, '+
                         'sum(PLACANE_STOR.KOLICINA) as Kolicina, '+
                         'sum(PLACANE_STOR.ZNESEK) as Znesek, '+
                         'sum(PLACANE_STOR.POPUST) as Popust '+
                  'FROM PLACANE_STOR, STORITEV, STORITEV_KRITERIJ, STR_MESTO '+
                  'WHERE PLACANE_STOR.OBRAT_ID = STR_MESTO.STR_MESTO_ID(+) and '+
                        'NVL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and '+
                        '(NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.OBRAT_ID=PLACANE_STOR.OBRAT_ID) and '+
                        'STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID(+) and '+
                        'PLACANE_STOR.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) and '+
                        'PLACANE_STOR.STORITEV_ID = STORITEV.STORITEV_ID(+) and '+
                        'NVL(STORITEV_KRITERIJ.PROMET_DA_NE,''D'') = ''D'' and '+
                        'PLACANE_STOR.OBRAT_ID = :Obrat and '+
                        'PLACANE_STOR.DATUM >= :OdDat and '+
                        'PLACANE_STOR.DATUM <= :DoDat '+
                  'GROUP BY '+
                        'STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV, STORITEV_KRITERIJ.KONTO_ID, '+
                        'STORITEV_KRITERIJ.STR_MESTO_ID,PLACANE_STOR.STR_MESTO_ID, '+
                        'PLACANE_STOR.DAVEK '+
                  'ORDER BY '+
                        'STORITEV_KRITERIJ.STR_MESTO_ID,STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV, '+
                        'PLACANE_STOR.DAVEK ';
      end;
    end;

    sqlPlacaneStor.Close;
    sqlPlacaneStor.SQL.Clear;
    sqlPlacaneStor.SQL.Add(KonvertSQL.Prevedi_SQL(Stavek));
    sqlPlacaneStor.ParamByName('OBRAT').AsInteger := TekociObrat;
    sqlPlacaneStor.ParamByName('ODDAT').AsDateTime := DatumOd;
    sqlPlacaneStor.ParamByName('DODAT').AsDateTime:= DatumDo;
// Igor 04.11.2013 >>
    if ID in [2,6] then begin
// Igor 04.11.2013 >>
      sqlPlacaneStor.ParamByName('KATOD').AsInteger := KategorijaOd;
      sqlPlacaneStor.ParamByName('KATDO').AsInteger := KategorijaDo;
    end;
    sqlPlacaneStor.Prepare;
    sqlPlacaneStor.Open;
  end;

  with QRSintetPlacaneStor do begin

    Group_Kateg.Enabled := ID_oper in [2,4,6];
    if Recepcija_prm='BLED_GHT' then begin
      QRDBText2.Enabled := ID_oper in [4];
      QRLabel2.Enabled := ID_oper in [4];
    end
    else begin
      QRDBText2.Enabled := ID_oper in [1,4,5];
      QRLabel2.Enabled := ID_oper in [1,4,5];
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



procedure TQRSintetPlacaneStor.DatumOdPrint(sender: TObject; var Value: string);
begin
  with dmObracun do
    Value := DateToStr(Int(DatumOd));
end;

procedure TQRSintetPlacaneStor.DatumDoPrint(sender: TObject; var Value: string);
begin
  with dmObracun do
    Value := DateToStr(Int(DatumDo));
end;

procedure TQRSintetPlacaneStor.Naziv_obratePrint(sender: TObject;
  var Value: string);
begin
  with dmObracun do
    Value := NazivObrata(TekociObrat);
end;

  function NazivPlacila(Sifra : LongInt) : string;
  begin
    Result := '';
    try
      dmSQL.Query('select TIP_PLACILO from PLACILO where TIP_PLACILO_ID='+IntToStr(Sifra), 'dbRecepc');
      if not dmSQL.Prazno then
        Result := dmSQL.SQL.FieldByName('TIP_PLACILO').AsString;
    except
    end;
  end;

procedure TQRSintetPlacaneStor.OpisKategirijePrint(sender: TObject;
  var Value: string);
begin
  with dmObracun do
    if ID_oper in [2,6] then
      Value := NazivKategorije(sqlPlacaneStorKATEGORIJA.AsInteger)
    else
      Value := NazivPlacila(sqlPlacaneStorKATEGORIJA.AsInteger);
end;

procedure TQRSintetPlacaneStor.OpisG_NPrint(sender: TObject; var Value: string);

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
  with dmObracun do
    if ID_oper = 3 then begin
      Value := IntToStr(sqlPlacaneStorGOT_NEGOT.AsInteger) + ' - ' + sqlPlacaneStorKONTO_ID.AsString;
               {KontoIzKriterija(sqlPlacaneStorKATEGORIJA.AsInteger);}
    end
    else if ID_oper = 4 then begin
      Value := '***  '+NazivPartnerja(sqlPlacaneStorGOT_NEGOT.AsInteger);
    end
    else if ((Recepcija_prm = 'HIT') OR Obrac_PoPlacilih_prm) AND (not (ID_oper in [5,6])) then begin
      Value := '***  '+NazivPlacila(sqlPlacaneStorGOT_NEGOT.AsInteger);
    end
    else begin
      if sqlPlacaneStor['GOT_NEGOT'] = 0 then
        Value := PrevedenTekst('***  RAÈUNI')
      else
        Value := PrevedenTekst('***  DOBAVNICE');
    end;

  {    Value := '***  GOTOVINSKO PLAÈILO'
    else
      Value := '***  NEGOTOVINSKO PLAÈILO'; }
end;

procedure TQRSintetPlacaneStor.Group_KategBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  PrintBand := ID_oper in [2,4,6];
end;

procedure TQRSintetPlacaneStor.NogaKategBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  PrintBand := ID_oper in [2,4,6];
end;

procedure TQRSintetPlacaneStor.Group_G_NBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  if ID_oper = 4 then
    PrintBand := sqlPlacaneStorGOT_NEGOT.AsInteger <> 0;

  QRExpr3.Reset;
  QRExpr6.Reset;
  QRExpr9.Reset;
  QRExpr10.Reset;
  QRExpr11.Reset;
end;

procedure TQRSintetPlacaneStor.NogaG_NBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  if ID_oper = 4 then
    PrintBand := sqlPlacaneStorGOT_NEGOT.AsInteger <> 0;
end;

procedure TQRSintetPlacaneStor.sqlPlacaneStorCalcFields(DataSet: TDataSet);
begin
  if sqlPlacaneStorKOLICINA.AsFloat<>0 then
    sqlPlacaneStor['Cena'] := sqlPlacaneStorZNESEK.AsFloat /
                              sqlPlacaneStorKOLICINA.AsFloat
  else
    sqlPlacaneStor['Cena'] := 0;

  sqlPlacaneStor['Promet'] := sqlPlacaneStorZNESEK.AsFloat - sqlPlacaneStorPOPUST.AsFloat;

  sqlPlacaneStor['Osnova'] := sqlPlacaneStorPromet.AsFloat / (100 + sqlPlacaneStorDAVEK.AsFloat) * 100;

  sqlPlacaneStor['V_Davek'] := sqlPlacaneStorPromet.AsFloat - sqlPlacaneStorOsnova.AsFloat;

end;

procedure TQRSintetPlacaneStor.QuickReportBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  Group_Kateg.Enabled := ID_oper in [2,4,6];
 (* if ID_oper = 3 then begin
    Group_Kateg.Expression := 'sqlPlacaneStor.GOT_NEGOT';
    Group_G_N.Expression := 'sqlPlacaneStor.PARTNER_ID';
  end; *)
end;

end.
