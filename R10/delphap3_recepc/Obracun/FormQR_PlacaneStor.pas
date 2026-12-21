unit FormQR_PlacaneStor;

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
  TQRPlacaneStor = class(TForm)
    PageHeader: TQRBand;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
    QRLabel9: TQRLabel;
    Naziv_obrate: TQRLabel;
    QRLabel3: TQRLabel;
    DatumOd: TQRLabel;
    QRLabel13: TQRLabel;
    DatumDo: TQRLabel;
    PageFooter: TQRBand;
    QRDateTime: TQRSysData;
    SkupajStoritve: TQRBand;
    QRLabel6: TQRLabel;
    QuickReport: TQuickRep;
    NogaG_N: TQRBand;
    QRLabel7: TQRLabel;
    NogaVrste: TQRBand;
    QRLabel8: TQRLabel;
    QRShape2: TQRShape;
    NogaKateg: TQRBand;
    QRLabel10: TQRLabel;
    QRShape3: TQRShape;
    OpisKategirije: TQRLabel;
    Group_G_N: TQRGroup;
    OpisG_N: TQRLabel;
    Group_Vrsta: TQRGroup;
    VrstaStor: TQRLabel;
    Group_Kateg: TQRGroup;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRExpr3: TQRExpr;
    QRExpr4: TQRExpr;
    QRExpr5: TQRExpr;
    SubDetail_Storitve: TQRSubDetail;
    GlavaStoritve: TQRBand;
    QRLabel11: TQRLabel;
    Naziv_Storitve: TQRLabel;
    Kolicina: TQRDBText;
    Cena: TQRDBText;
    Znesek: TQRDBText;
    SubDetail_Davek: TQRSubDetail;
    GlavaDavka: TQRBand;
    QRLabel12: TQRLabel;
    SkupajDavek: TQRBand;
    QRLabel14: TQRLabel;
    sql_PlacStor: TFDQuery;
    sql_PlacStorTIP_PLACILO_ID: TFloatField;
    sql_PlacStorVRSTA_STORITVE: TFloatField;
    sql_PlacStorSTORITEV_ID: TFloatField;
    sql_PlacStorKOLICINA: TFloatField;
    sql_PlacStorZNESEK: TFloatField;
    sql_PlacStorCena: TFloatField;
    sql_Davek: TFDQuery;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    sql_DavekTIP_PLACILO_ID: TFloatField;
    sql_DavekTARIFA_ID: TFloatField;
    sql_DavekDAVEK_PROC: TFloatField;
    sql_DavekNAZIV: TStringField;
    sql_DavekZNESEK: TFloatField;
    sql_DavekBRUTO: TFloatField;
    sql_DavekPOPUST: TFloatField;
    sql_DavekOsnova: TFloatField;
    sql_DavekDavek: TFloatField;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    Group_Kateg_davek: TQRGroup;
    Noga_G_N_davek: TQRBand;
    QRLabel16: TQRLabel;
    QRShape4: TQRShape;
    QRExpr6: TQRExpr;
    QRExpr7: TQRExpr;
    QRExpr8: TQRExpr;
    QRExpr9: TQRExpr;
    QRExpr10: TQRExpr;
    Group_G_N_Davek: TQRGroup;
    QRLabel15: TQRLabel;
    Noga_kateg_davek: TQRBand;
    QRLabel17: TQRLabel;
    QRLabel18: TQRLabel;
    QRShape5: TQRShape;
    QRExpr11: TQRExpr;
    QRExpr12: TQRExpr;
    QRExpr13: TQRExpr;
    QRExpr14: TQRExpr;
    QRExpr15: TQRExpr;
    QRExpr16: TQRExpr;
    QRExpr17: TQRExpr;
    QRExpr18: TQRExpr;
    QRExpr19: TQRExpr;
    QRExpr20: TQRExpr;
    QRLabel26: TQRLabel;
    QRLabel27: TQRLabel;
    QRLabel28: TQRLabel;
    QRLabel30: TQRLabel;
    QRLabel31: TQRLabel;
    QRLabel32: TQRLabel;
    QRLabel33: TQRLabel;
    QRLabel34: TQRLabel;
    QRLabel35: TQRLabel;
    QRLabel36: TQRLabel;
    QRShape1: TQRShape;
    QRShape8: TQRShape;
    QRShape7: TQRShape;
    sql_PlacStorKATEGORIJA: TFloatField;
    sql_DavekKATEGORIJA: TFloatField;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRBand1: TQRBand;
    QRLabel4: TQRLabel;
    MinR: TQRLabel;
    QRLabel19: TQRLabel;
    MaxR: TQRLabel;
    sql_PlacStorDAVEK_PROC: TFloatField;
    sql_PlacStorBRUTO: TFloatField;
    sql_PlacStorPOPUST: TFloatField;
    sql_PlacStorOsnova: TFloatField;
    sql_PlacStorDavek: TFloatField;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    QRDBText11: TQRDBText;
    QRDBText12: TQRDBText;
    QRLabel5: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabel24: TQRLabel;
    QRExpr21: TQRExpr;
    QRExpr22: TQRExpr;
    QRExpr23: TQRExpr;
    QRExpr24: TQRExpr;
    QRExpr25: TQRExpr;
    QRExpr26: TQRExpr;
    QRExpr27: TQRExpr;
    QRExpr28: TQRExpr;
    QRExpr29: TQRExpr;
    QRExpr30: TQRExpr;
    QRExpr31: TQRExpr;
    QRExpr32: TQRExpr;
    QRExpr33: TQRExpr;
    QRExpr34: TQRExpr;
    QRExpr35: TQRExpr;
    QRExpr36: TQRExpr;
    ChildBand1: TQRChildBand;
    QRLabel25: TQRLabel;
    QRLabel29: TQRLabel;
    QRLabel37: TQRLabel;
    QRLabel38: TQRLabel;
    QRLabel39: TQRLabel;
    QRLabel40: TQRLabel;
    QRLabel41: TQRLabel;
    sql_DavekLASTNOSTI: TStringField;
    QRLabel42: TQRLabel;
    MinAvR: TQRLabel;
    QRLabel44: TQRLabel;
    MaxAvR: TQRLabel;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    procedure DatumOdPrint(sender: TObject; var Value: string);
    procedure DatumDoPrint(sender: TObject; var Value: string);
    procedure Naziv_obratePrint(sender: TObject; var Value: string);
    procedure Naziv_StoritvePrint(sender: TObject; var Value: string);
    procedure OpisG_NPrint(sender: TObject; var Value: string);
    procedure VrstaStorPrint(sender: TObject; var Value: string);
    procedure OpisKategirijePrint(sender: TObject; var Value: string);
    procedure Group_KategBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure NogaKategBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure sql_PlacStorCalcFields(DataSet: TDataSet);
    procedure QuickReportBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure QuickReportNeedData(Sender: TObject; var MoreData: Boolean);
    procedure sql_DavekCalcFields(DataSet: TDataSet);
    procedure QRLabel17Print(sender: TObject; var Value: String);
    procedure QRLabel15Print(sender: TObject; var Value: String);
    procedure Group_Kateg_davekBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure Noga_kateg_davekBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure SubDetail_DavekBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRDBText2Print(sender: TObject; var Value: String);
    procedure QRDBText3Print(sender: TObject; var Value: String);
    procedure QRDBText4Print(sender: TObject; var Value: String);
    procedure QRDBText5Print(sender: TObject; var Value: String);
    procedure QRDBText6Print(sender: TObject; var Value: String);
    procedure QRDBText7Print(sender: TObject; var Value: String);
    procedure QRLabel25Print(sender: TObject; var Value: String);
    procedure QRLabel29Print(sender: TObject; var Value: String);
    procedure QRLabel37Print(sender: TObject; var Value: String);
    procedure QRLabel38Print(sender: TObject; var Value: String);
    procedure QRLabel39Print(sender: TObject; var Value: String);
    procedure QRLabel40Print(sender: TObject; var Value: String);
    procedure QRLabel41Print(sender: TObject; var Value: String);
  private
    { Private declarations }
    ID_oper,Perioda_dan : byte;
    ID_VsiObrati,ID_VezaniObrati : boolean;
    FPrvic : Boolean;
    PopustOK : boolean;

    Naziv_Razbiti : string;
    Proc_Razbiti,Znesek_Razbiti,Popust_Razbiti,Neto_Razbiti,PDV_Razbiti,Bruto_Razbiti : Double;

  public
    { Public declarations }
  end;

var
  QRPlacaneStor: TQRPlacaneStor;

  procedure ObdelajPlacaneStoritve(ID,Per_dan : byte; Izpis,VsiObrati, VezaniObrati : boolean);

implementation

uses
  DataObracun, DataStor_Cenik, DataProstori, OdjavaGlob, DataSQL,
  UnitKonvertSQL, AppGlob, Global_params, UnitPrevod, StrFunc, UnitListeREC;

{$R *.DFM}

procedure ObdelajPlacaneStoritve(ID,Per_dan : byte; Izpis,VsiObrati, VezaniObrati : boolean);
var
  Datum_1,Datum_2, Stavek : String;
  OdObr,DoObr : Integer;
begin       { ObdelajPlacaneStoritve }
  QRPlacaneStor.ID_oper := ID;
  QRPlacaneStor.Perioda_dan := Per_dan;
  QRPlacaneStor.ID_VsiObrati := VsiObrati;
  QRPlacaneStor.ID_VezaniObrati := VezaniObrati;

  with QRPlacaneStor,dmObracun do begin
    if ID_VsiObrati then begin
      OdObr := 1;
      DoObr := 999999999;
    end
    else begin
      OdObr := TekociObrat;
      DoObr := TekociObrat;
    end;
    DateTimeToString(Datum_1, 'dd.mm.yyyy hh:nn:ss' , DatumOd);
    DateTimeToString(Datum_2, 'dd.mm.yyyy hh:nn:ss' , DatumDo);

    if VezaniObrati then begin   { VezaniObrati }
      sql_PlacStor.Close;
      sql_PlacStor.SQL.Clear;

      Stavek := KonvertSQL.Prevedi_SQL(
                'select RACUN_STORITVE.TIP_PLACILO_ID,'+
                       'RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,'+
                       'RACUN_STORITVE.DAVEK_PROC,'+
                       'RACUN_STORITVE.TIP_PLACILO_ID as KATEGORIJA,'+
                       'sum(RACUN_STORITVE.KOLICINA) as Kolicina,'+
                       'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Znesek,'+
                       'sum((RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT)-RACUN_STORITVE.VREDNOST_POPUSTA) as Bruto,'+
                       'sum(RACUN_STORITVE.VREDNOST_POPUSTA) as Popust '+
                'from RACUNI,RACUN_STORITVE '+
                'where RACUNI.RACUN_ID=RACUN_STORITVE.RACUN_ID '+
                 ' and RACUNI.RACUN_ZAP=RACUN_STORITVE.RACUN_ZAP '+
                 ' and RACUNI.OBRAT_ID :VezaniObrazi_replace '+
                 ' and RACUNI.DATUM_RACUNA >= :OdDat '+
                 ' and RACUNI.DATUM_RACUNA <= :DoDat '+
                 ' and RACUNI.STATUS between 1 and 2 '+
                'group by RACUN_STORITVE.TIP_PLACILO_ID,'+
                         'RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.DAVEK_PROC '+
                'order by RACUN_STORITVE.TIP_PLACILO_ID,'+
                         'RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.DAVEK_PROC');

      Stavek := Replace(Stavek, ':VezaniObrazi_replace', NizVezanihObratov(VezaniObrati), False);
      sql_PlacStor.SQL.Add(Stavek);

      sql_PlacStor.ParamByName('Obrat').AsInteger := TekociObrat;
      sql_PlacStor.ParamByName('OdDat').AsDateTime := DatumOd;
      sql_PlacStor.ParamByName('DoDat').AsDateTime:= DatumDo;
      sql_PlacStor.Prepare;
      sql_PlacStor.Open;



      sql_Davek.Close;
      sql_Davek.SQL.Clear;

      Stavek := KonvertSQL.Prevedi_SQL(
                'select RACUN_STORITVE.TIP_PLACILO_ID,'+
                       'RACUN_STORITVE.TARIFA_ID,RACUN_STORITVE.DAVEK_PROC,TARIFA.NAZIV,TARIFA.LASTNOSTI,'+
                       'RACUN_STORITVE.TIP_PLACILO_ID as KATEGORIJA,'+
                       'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Znesek,'+
                       'sum((RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT)-RACUN_STORITVE.VREDNOST_POPUSTA) as Bruto,'+
                       'sum(RACUN_STORITVE.VREDNOST_POPUSTA) as Popust '+
                'from RACUNI,RACUN_STORITVE,TARIFA '+
                'where RACUNI.RACUN_ID=RACUN_STORITVE.RACUN_ID '+
                 ' and RACUNI.RACUN_ZAP=RACUN_STORITVE.RACUN_ZAP '+
                 ' and RACUN_STORITVE.TARIFA_ID=TARIFA.TARIFA_ID(+) '+
                 ' and RACUNI.OBRAT_ID :VezaniObrazi_replace '+
                 ' and RACUNI.DATUM_RACUNA >= :OdDat '+
                 ' and RACUNI.DATUM_RACUNA <= :DoDat '+
                 ' and RACUNI.STATUS between 1 and 2 '+
                'group by RACUN_STORITVE.TIP_PLACILO_ID,'+
                         'RACUN_STORITVE.TARIFA_ID,RACUN_STORITVE.DAVEK_PROC,TARIFA.NAZIV,TARIFA.LASTNOSTI '+
                'order by RACUN_STORITVE.TIP_PLACILO_ID,RACUN_STORITVE.TARIFA_ID');

      Stavek := Replace(Stavek, ':VezaniObrazi_replace', NizVezanihObratov(VezaniObrati), False);
      sql_Davek.SQL.Add(Stavek);

      sql_Davek.ParamByName('Obrat').AsInteger := TekociObrat;
      sql_Davek.ParamByName('OdDat').AsDateTime := DatumOd;
      sql_Davek.ParamByName('DoDat').AsDateTime:= DatumDo;
      sql_Davek.Prepare;
      sql_Davek.Open;

    end
    else if ID_oper = 1 then begin   { pregled za obrat }
      sql_PlacStor.Close;
      sql_PlacStor.SQL.Clear;
      sql_PlacStor.SQL.Add(KonvertSQL.Prevedi_SQL(
                'select RACUN_STORITVE.TIP_PLACILO_ID,'+
                       'RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,'+
                       'RACUN_STORITVE.DAVEK_PROC,'+
                       'RACUN_STORITVE.TIP_PLACILO_ID as KATEGORIJA,'+
                       'sum(RACUN_STORITVE.KOLICINA) as Kolicina,'+
                       'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Znesek,'+
                       'sum((RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT)-RACUN_STORITVE.VREDNOST_POPUSTA) as Bruto,'+
                       'sum(RACUN_STORITVE.VREDNOST_POPUSTA) as Popust '+
                'from RACUNI,RACUN_STORITVE '+
                'where RACUNI.RACUN_ID=RACUN_STORITVE.RACUN_ID '+
                 ' and RACUNI.RACUN_ZAP=RACUN_STORITVE.RACUN_ZAP '+
                 ' and RACUNI.OBRAT_ID >= '+IntToStr(OdObr)+
                 ' and RACUNI.OBRAT_ID <= '+IntToStr(DoObr)+
                 ' and RACUNI.DATUM_RACUNA >= To_Date('+#39 +Datum_1+ #39+','+#39+'DD.MM.YYYY HH24:MI:SS'+#39+') '+
                 ' and RACUNI.DATUM_RACUNA <= To_Date('+#39 +Datum_2+ #39+','+#39+'DD.MM.YYYY HH24:MI:SS'+#39+') '+
                 ' and RACUNI.STATUS between 1 and 2 '+
                'group by RACUN_STORITVE.TIP_PLACILO_ID,'+
                         'RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.DAVEK_PROC '+
                'order by RACUN_STORITVE.TIP_PLACILO_ID,'+
                         'RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.DAVEK_PROC'));
      sql_PlacStor.Prepare;
      sql_PlacStor.Open;


      sql_Davek.Close;
      sql_Davek.SQL.Clear;
      sql_Davek.SQL.Add(KonvertSQL.Prevedi_SQL(
                'select RACUN_STORITVE.TIP_PLACILO_ID,'+
                       'RACUN_STORITVE.TARIFA_ID,RACUN_STORITVE.DAVEK_PROC,TARIFA.NAZIV,TARIFA.LASTNOSTI,'+
                       'RACUN_STORITVE.TIP_PLACILO_ID as KATEGORIJA,'+
                       'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Znesek,'+
                       'sum((RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT)-RACUN_STORITVE.VREDNOST_POPUSTA) as Bruto,'+
                       'sum(RACUN_STORITVE.VREDNOST_POPUSTA) as Popust '+
                'from RACUNI,RACUN_STORITVE,TARIFA '+
                'where RACUNI.RACUN_ID=RACUN_STORITVE.RACUN_ID '+
                 ' and RACUNI.RACUN_ZAP=RACUN_STORITVE.RACUN_ZAP '+
                 ' and RACUN_STORITVE.TARIFA_ID=TARIFA.TARIFA_ID(+) '+
                 ' and RACUNI.OBRAT_ID >= '+IntToStr(OdObr)+
                 ' and RACUNI.OBRAT_ID <= '+IntToStr(DoObr)+
                 ' and RACUNI.DATUM_RACUNA >= To_Date('+#39 +Datum_1+ #39+','+#39+'DD.MM.YYYY HH24:MI:SS'+#39+') '+
                 ' and RACUNI.DATUM_RACUNA <= To_Date('+#39 +Datum_2+ #39+','+#39+'DD.MM.YYYY HH24:MI:SS'+#39+') '+
                 ' and RACUNI.STATUS between 1 and 2 '+
                'group by RACUN_STORITVE.TIP_PLACILO_ID,'+
                         'RACUN_STORITVE.TARIFA_ID,RACUN_STORITVE.DAVEK_PROC,TARIFA.NAZIV,TARIFA.LASTNOSTI '+
                'order by RACUN_STORITVE.TIP_PLACILO_ID,RACUN_STORITVE.TARIFA_ID'));
      sql_Davek.Prepare;
      sql_Davek.Open;


    end
    else if ID_oper = 2 then begin                  { pregled po kategorijah }
      sql_PlacStor.Close;
      sql_PlacStor.SQL.Clear;
      sql_PlacStor.SQL.Add(KonvertSQL.Prevedi_SQL(
                'select decode(TIP_PROSTOR.KATEGORIJA_ID,null,1,TIP_PROSTOR.KATEGORIJA_ID) as KATEGORIJA,'+
                       'RACUN_STORITVE.TIP_PLACILO_ID,'+
                       'RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,'+
                       'RACUN_STORITVE.DAVEK_PROC,'+
                       'sum(RACUN_STORITVE.KOLICINA) as Kolicina,'+
                       'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Znesek,'+
                       'sum((RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT)-RACUN_STORITVE.VREDNOST_POPUSTA) as Bruto,'+
                       'sum(RACUN_STORITVE.VREDNOST_POPUSTA) as Popust '+
                'from RACUNI,RACUN_STORITVE,PROSTOR,TIP_PROSTOR '+
                'where RACUNI.RACUN_ID=RACUN_STORITVE.RACUN_ID '+
                 ' and RACUNI.RACUN_ZAP=RACUN_STORITVE.RACUN_ZAP '+
                 ' and PROSTOR.VRSTA_PROSTORA=TIP_PROSTOR.VRSTA_PROSTORA(+) '+
                 ' and PROSTOR.TIP_PROSTOR_ID=TIP_PROSTOR.TIP_PROSTOR_ID(+) '+
                 ' and RACUNI.OBRAT_ID=PROSTOR.OBRAT_ID(+) '+
                 ' and RACUNI.PROSTOR_ID=PROSTOR.PROSTOR_ID(+) '+
                 ' and RACUNI.OBRAT_ID >= '+IntToStr(OdObr)+
                 ' and RACUNI.OBRAT_ID <= '+IntToStr(DoObr)+
                 ' and RACUNI.DATUM_RACUNA >= To_Date('+#39 +Datum_1+ #39+','+#39+'DD.MM.YYYY HH24:MI:SS'+#39+') '+
                 ' and RACUNI.DATUM_RACUNA <= To_Date('+#39 +Datum_2+ #39+','+#39+'DD.MM.YYYY HH24:MI:SS'+#39+') '+
                 ' and RACUNI.STATUS between 1 and 2 '+
                'group by decode(TIP_PROSTOR.KATEGORIJA_ID,null,1,TIP_PROSTOR.KATEGORIJA_ID),'+
                         'RACUN_STORITVE.TIP_PLACILO_ID,'+
                         'RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.DAVEK_PROC '+
                'order by KATEGORIJA,RACUN_STORITVE.TIP_PLACILO_ID,'+
                         'RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.DAVEK_PROC'));
      sql_PlacStor.Prepare;
      sql_PlacStor.Open;


      sql_Davek.Close;
      sql_Davek.SQL.Clear;
      sql_Davek.SQL.Add(KonvertSQL.Prevedi_SQL(
                'select decode(TIP_PROSTOR.KATEGORIJA_ID,null,1,TIP_PROSTOR.KATEGORIJA_ID) as KATEGORIJA,'+
                       'RACUN_STORITVE.TIP_PLACILO_ID,'+
                       'RACUN_STORITVE.TARIFA_ID,RACUN_STORITVE.DAVEK_PROC,TARIFA.NAZIV,TARIFA.LASTNOSTI,'+
                       'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Znesek,'+
                       'sum((RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT)-RACUN_STORITVE.VREDNOST_POPUSTA) as Bruto,'+
                       'sum(RACUN_STORITVE.VREDNOST_POPUSTA) as Popust '+
                'from RACUNI,RACUN_STORITVE,PROSTOR,TIP_PROSTOR,TARIFA '+
                'where RACUNI.RACUN_ID=RACUN_STORITVE.RACUN_ID '+
                 ' and RACUNI.RACUN_ZAP=RACUN_STORITVE.RACUN_ZAP '+
                 ' and RACUN_STORITVE.TARIFA_ID=TARIFA.TARIFA_ID(+) '+
                 ' and PROSTOR.VRSTA_PROSTORA=TIP_PROSTOR.VRSTA_PROSTORA(+) '+
                 ' and PROSTOR.TIP_PROSTOR_ID=TIP_PROSTOR.TIP_PROSTOR_ID(+) '+
                 ' and RACUNI.OBRAT_ID=PROSTOR.OBRAT_ID(+) '+
                 ' and RACUNI.PROSTOR_ID=PROSTOR.PROSTOR_ID(+) '+
                 ' and RACUNI.OBRAT_ID >= '+IntToStr(OdObr)+
                 ' and RACUNI.OBRAT_ID <= '+IntToStr(DoObr)+
                 ' and RACUNI.DATUM_RACUNA >= To_Date('+#39 +Datum_1+ #39+','+#39+'DD.MM.YYYY HH24:MI:SS'+#39+') '+
                 ' and RACUNI.DATUM_RACUNA <= To_Date('+#39 +Datum_2+ #39+','+#39+'DD.MM.YYYY HH24:MI:SS'+#39+') '+
                 ' and RACUNI.STATUS between 1 and 2 '+
                'group by decode(TIP_PROSTOR.KATEGORIJA_ID,null,1,TIP_PROSTOR.KATEGORIJA_ID),'+
                         'RACUN_STORITVE.TIP_PLACILO_ID,'+
                         'RACUN_STORITVE.TARIFA_ID,RACUN_STORITVE.DAVEK_PROC,TARIFA.NAZIV,TARIFA.LASTNOSTI '+
                'order by KATEGORIJA,RACUN_STORITVE.TIP_PLACILO_ID,RACUN_STORITVE.TARIFA_ID'));
      sql_Davek.Prepare;
      sql_Davek.Open;

    {  sql_PlacStor.Close;
      sql_PlacStor.ParamByName('Obrat').AsInteger := TekociObrat;
      sql_PlacStor.ParamByName('OdDat').AsDateTime := DatumOd;
      sql_PlacStor.ParamByName('DoDat').AsDateTime:= DatumDo;
      sql_PlacStor.Prepare;
      sql_PlacStor.Open;

      sql_Davek.Close;
      sql_Davek.ParamByName('Obrat').AsInteger := TekociObrat;
      sql_Davek.ParamByName('OdDat').AsDateTime := DatumOd;
      sql_Davek.ParamByName('DoDat').AsDateTime:= DatumDo;
      sql_Davek.Prepare;
      sql_Davek.Open;  }
    end
    else if ID_oper = 3 then begin                  { pregled po datumu plaèila RACUNI.DATUM_DDV }
      sql_PlacStor.Close;
      sql_PlacStor.SQL.Clear;
      sql_PlacStor.SQL.Add(KonvertSQL.Prevedi_SQL(
                'select RACUN_STORITVE.TIP_PLACILO_ID,'+
                       'RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,'+
                       'RACUN_STORITVE.DAVEK_PROC,'+
                       'RACUN_STORITVE.TIP_PLACILO_ID as KATEGORIJA,'+
                       'sum(RACUN_STORITVE.KOLICINA) as Kolicina,'+
                       'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Znesek,'+
                       'sum((RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT)-RACUN_STORITVE.VREDNOST_POPUSTA) as Bruto,'+
                       'sum(RACUN_STORITVE.VREDNOST_POPUSTA) as Popust '+
                'from RACUNI,RACUN_STORITVE '+
                'where RACUNI.RACUN_ID=RACUN_STORITVE.RACUN_ID '+
                 ' and RACUNI.RACUN_ZAP=RACUN_STORITVE.RACUN_ZAP '+
                 ' and RACUNI.OBRAT_ID >= '+IntToStr(OdObr)+
                 ' and RACUNI.OBRAT_ID <= '+IntToStr(DoObr)+
                 ' and RACUNI.DATUM_DDV >= To_Date('+#39 +Datum_1+ #39+','+#39+'DD.MM.YYYY HH24:MI:SS'+#39+') '+
                 ' and RACUNI.DATUM_DDV <= To_Date('+#39 +Datum_2+ #39+','+#39+'DD.MM.YYYY HH24:MI:SS'+#39+') '+
                 ' and RACUNI.STATUS between 1 and 2 '+
                'group by RACUN_STORITVE.TIP_PLACILO_ID,'+
                         'RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.DAVEK_PROC '+
                'order by RACUN_STORITVE.TIP_PLACILO_ID,'+
                         'RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.DAVEK_PROC'));
      sql_PlacStor.Prepare;
      sql_PlacStor.Open;


      sql_Davek.Close;
      sql_Davek.SQL.Clear;
      sql_Davek.SQL.Add(KonvertSQL.Prevedi_SQL(
                'select RACUN_STORITVE.TIP_PLACILO_ID,'+
                       'RACUN_STORITVE.TARIFA_ID,RACUN_STORITVE.DAVEK_PROC,TARIFA.NAZIV,TARIFA.LASTNOSTI,'+
                       'RACUN_STORITVE.TIP_PLACILO_ID as KATEGORIJA,'+
                       'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Znesek,'+
                       'sum((RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT)-RACUN_STORITVE.VREDNOST_POPUSTA) as Bruto,'+
                       'sum(RACUN_STORITVE.VREDNOST_POPUSTA) as Popust '+
                'from RACUNI,RACUN_STORITVE,TARIFA '+
                'where RACUNI.RACUN_ID=RACUN_STORITVE.RACUN_ID '+
                 ' and RACUNI.RACUN_ZAP=RACUN_STORITVE.RACUN_ZAP '+
                 ' and RACUN_STORITVE.TARIFA_ID=TARIFA.TARIFA_ID(+) '+
                 ' and RACUNI.OBRAT_ID >= '+IntToStr(OdObr)+
                 ' and RACUNI.OBRAT_ID <= '+IntToStr(DoObr)+
                 ' and RACUNI.DATUM_DDV >= To_Date('+#39 +Datum_1+ #39+','+#39+'DD.MM.YYYY HH24:MI:SS'+#39+') '+
                 ' and RACUNI.DATUM_DDV <= To_Date('+#39 +Datum_2+ #39+','+#39+'DD.MM.YYYY HH24:MI:SS'+#39+') '+
                 ' and RACUNI.STATUS between 1 and 2 '+
                'group by RACUN_STORITVE.TIP_PLACILO_ID,'+
                         'RACUN_STORITVE.TARIFA_ID,RACUN_STORITVE.DAVEK_PROC,TARIFA.NAZIV,TARIFA.LASTNOSTI '+
                'order by RACUN_STORITVE.TIP_PLACILO_ID,RACUN_STORITVE.TARIFA_ID'));
      sql_Davek.Prepare;
      sql_Davek.Open;


      Naslov.Caption := 'PREGLED PLAÈANIH STORITEV IN DAVKA PO DATUMU PLAÈILA';
    end;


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

{-----------------------------------------------------}

procedure TQRPlacaneStor.DatumOdPrint(sender: TObject; var Value: string);
begin
  with dmObracun do
    if Perioda_dan=0 then
      Value := DateToStr(Int(DatumGlavaOd))
    else
      Value := DateTimeToStr(DatumOd);
end;

procedure TQRPlacaneStor.DatumDoPrint(sender: TObject; var Value: string);
begin
  with dmObracun do
    if Perioda_dan=0 then
      Value := DateToStr(Int(DatumGlavaDo))
    else
      Value := DateTimeToStr(DatumDo);
end;

procedure TQRPlacaneStor.Naziv_obratePrint(sender: TObject;
  var Value: string);
begin
  with dmObracun do
    if ID_VezaniObrati then
      Value := SeznamVezanihObratov(TekociObrat)
    else if ID_VsiObrati then
      Value := NazivObrata(OceObrat)
    else
      Value := NazivObrata(TekociObrat);
end;

procedure TQRPlacaneStor.Naziv_StoritvePrint(sender: TObject;
  var Value: string);
begin
  with dmObracun do
    Value := NazivStoritve(sql_PlacStorVRSTA_STORITVE.AsInteger,
                           sql_PlacStorSTORITEV_ID.AsInteger);
end;

procedure TQRPlacaneStor.OpisKategirijePrint(sender: TObject;
  var Value: string);
begin
  try
    with dmObracun do
      Value := NazivKategorije(sql_PlacStorKATEGORIJA.AsInteger);
  except
  end;
end;

procedure TQRPlacaneStor.OpisG_NPrint(sender: TObject; var Value: string);
begin
  with dmObracun do
    if sql_PlacStorTIP_PLACILO_ID.AsInteger = 0 then
      Value := PrevedenTekst('***  DAVÈNI NEZAVEZANEC')
    else
      Value := PrevedenTekst('***  DAVÈNI ZAVEZANEC');
end;

procedure TQRPlacaneStor.VrstaStorPrint(sender: TObject;
  var Value: string);
begin
  with dmObracun do
    Value := NazivVrsteStoritve(sql_PlacStorVRSTA_STORITVE.AsInteger);
end;

procedure TQRPlacaneStor.Group_KategBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  PrintBand := ID_oper = 2;
end;

procedure TQRPlacaneStor.NogaKategBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  PrintBand := ID_oper = 2;
end;

procedure TQRPlacaneStor.sql_PlacStorCalcFields(DataSet: TDataSet);
begin
  if sql_PlacStorKOLICINA.AsFloat <> 0 then
    sql_PlacStor['Cena'] := sql_PlacStorZNESEK.AsFloat / sql_PlacStorKOLICINA.AsFloat
  else
    sql_PlacStor['Cena'] := 0;

  sql_PlacStor['Osnova'] := sql_PlacStorBRUTO.AsFloat / (100 + sql_PlacStorDAVEK_PROC.AsFloat) * 100;

  sql_PlacStor['Davek'] := sql_PlacStorBRUTO.AsFloat - sql_PlacStorOsnova.AsFloat;
end;

procedure TQRPlacaneStor.sql_DavekCalcFields(DataSet: TDataSet);
begin
  sql_Davek['Osnova'] := sql_DavekBRUTO.AsFloat / (100 + sql_DavekDAVEK_PROC.AsFloat) * 100;

  sql_Davek['Davek'] := sql_DavekBRUTO.AsFloat - sql_DavekOsnova.AsFloat;
end;

procedure TQRPlacaneStor.QuickReportBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  QRLabel42.Enabled := AvansJeRacun_prm AND Dokument_id_prm;
  MinAvR.Enabled := AvansJeRacun_prm AND Dokument_id_prm;
  QRLabel44.Enabled := AvansJeRacun_prm AND Dokument_id_prm;
  MaxAvR.Enabled := AvansJeRacun_prm AND Dokument_id_prm;

  FPrvic := true;
end;

procedure TQRPlacaneStor.QuickReportNeedData(Sender: TObject;
  var MoreData: Boolean);
begin
  MoreData := FPrvic;
  FPrvic := False;
end;

procedure TQRPlacaneStor.QRLabel17Print(sender: TObject;
  var Value: String);
begin
  try
    with dmObracun do
      Value := NazivKategorije(sql_DavekKATEGORIJA.AsInteger);
  except
  end;
end;

procedure TQRPlacaneStor.QRLabel15Print(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    if sql_DavekTIP_PLACILO_ID.AsInteger = 0 then
      Value := PrevedenTekst('***  DAVÈNI NEZAVEZANEC')
    else
      Value := PrevedenTekst('***  DAVÈNI ZAVEZANEC');
end;

procedure TQRPlacaneStor.Group_Kateg_davekBeforePrint(
  Sender: TQRCustomBand; var PrintBand: Boolean);
begin
  PrintBand := ID_oper = 2;
end;

procedure TQRPlacaneStor.Noga_kateg_davekBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  PrintBand := ID_oper = 2;
end;

procedure TQRPlacaneStor.QRBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
var
  Min_R,Max_R : LongInt;
  Min_AvR,Max_AvR : string;
begin
  Min_R := 0;
  Max_R := 0;
  Min_AvR := '';
  Max_AvR := '';

  with dmObracun do begin

    if Dokument_id_prm then begin
      try
        if MsSQL then begin
          if ID_VsiObrati then
            dmSQL.Query('select Min(RIGHT(REPLICATE('' '', 9) + DOKUMENT_ID, 9)) as MinRac, Max(RIGHT(REPLICATE('' '', 9) + DOKUMENT_ID, 9)) as MaxRac  from RACUNI '+
                        'where RACUNI.DATUM_RACUNA >= '+FormatSQLDateTime(DatumOd)+
                         ' and RACUNI.DATUM_RACUNA <= '+FormatSQLDateTime(DatumDo)+
                         ' and RACUNI.VRSTA = 0 '+
                         ' and RACUNI.STATUS between 1 and 2 ', 'dbRecepc')
          else
            dmSQL.Query('select Min(RIGHT(REPLICATE('' '', 9) + DOKUMENT_ID, 9)) as MinRac, Max(RIGHT(REPLICATE('' '', 9) + DOKUMENT_ID, 9)) as MaxRac  from RACUNI '+
                        'where RACUNI.OBRAT_ID = '+IntToStr(TekociObrat)+
                         ' and RACUNI.DATUM_RACUNA >= '+FormatSQLDateTime(DatumOd)+
                         ' and RACUNI.DATUM_RACUNA <= '+FormatSQLDateTime(DatumDo)+
                         ' and RACUNI.VRSTA = 0 '+
                         ' and RACUNI.STATUS between 1 and 2 ', 'dbRecepc');
        end
        else begin
          if ID_VsiObrati then
            dmSQL.Query('select Min(LPAD(DOKUMENT_ID,9)) as MinRac, Max(LPAD(DOKUMENT_ID,9)) as MaxRac from RACUNI '+
                        'where RACUNI.DATUM_RACUNA >= '+FormatSQLDateTime(DatumOd)+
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
        end;

        if not dmSQL.Prazno then begin
          Min_R := dmSQL.SQL.FieldByName('MinRac').AsInteger;
          Max_R := dmSQL.SQL.FieldByName('MaxRac').AsInteger;
        end;
      except
      end;

      if AvansJeRacun_prm then begin
        try
          if ID_oper = 3 then begin
            if ID_VsiObrati then
              dmSQL.Query('select Min(LPAD(DOKUMENT_ID,9)) as MinRac, Max(LPAD(DOKUMENT_ID,9)) as MaxRac from RACUNI '+
                          'where RACUNI.DATUM_DDV >= '+FormatSQLDateTime(DatumOd)+
                           ' and RACUNI.DATUM_DDV <= '+FormatSQLDateTime(DatumDo)+
                           ' and RACUNI.VRSTA = 1 '+
                           ' and RACUNI.STATUS between 1 and 2 ', 'dbRecepc')
            else
              dmSQL.Query('select Min(LPAD(DOKUMENT_ID,9)) as MinRac, Max(LPAD(DOKUMENT_ID,9)) as MaxRac from RACUNI '+
                          'where RACUNI.OBRAT_ID = '+IntToStr(TekociObrat)+
                           ' and RACUNI.DATUM_DDV >= '+FormatSQLDateTime(DatumOd)+
                           ' and RACUNI.DATUM_DDV <= '+FormatSQLDateTime(DatumDo)+
                           ' and RACUNI.VRSTA = 1 '+
                           ' and RACUNI.STATUS between 1 and 2 ', 'dbRecepc');
          end
          else begin
            if ID_VsiObrati then
              dmSQL.Query('select Min(LPAD(DOKUMENT_ID,9)) as MinRac, Max(LPAD(DOKUMENT_ID,9)) as MaxRac  from RACUNI '+
                          'where RACUNI.DATUM_RACUNA >= '+FormatSQLDateTime(DatumOd)+
                           ' and RACUNI.DATUM_RACUNA <= '+FormatSQLDateTime(DatumDo)+
                           ' and RACUNI.VRSTA = 1 '+
                           ' and RACUNI.STATUS between 1 and 2 ', 'dbRecepc')
            else
              dmSQL.Query('select Min(LPAD(DOKUMENT_ID,9)) as MinRac, Max(LPAD(DOKUMENT_ID,9)) as MaxRac  from RACUNI '+
                          'where RACUNI.OBRAT_ID = '+IntToStr(TekociObrat)+
                           ' and RACUNI.DATUM_RACUNA >= '+FormatSQLDateTime(DatumOd)+
                           ' and RACUNI.DATUM_RACUNA <= '+FormatSQLDateTime(DatumDo)+
                           ' and RACUNI.VRSTA = 1 '+
                           ' and RACUNI.STATUS between 1 and 2 ', 'dbRecepc');
          end;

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
        if ID_VsiObrati then
          dmSQL.Query('select Min(RACUN_ID) as MinRac, Max(RACUN_ID) as MaxRac from RACUNI '+
                      'where RACUNI.DATUM_RACUNA >= '+FormatSQLDateTime(DatumOd)+
                       ' and RACUNI.DATUM_RACUNA <= '+FormatSQLDateTime(DatumDo)+
                       ' and RACUNI.VRSTA = 0 '+
                       ' and RACUNI.STATUS between 1 and 2 ', 'dbRecepc')
        else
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

procedure TQRPlacaneStor.SubDetail_DavekBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  ChildBand1.Enabled := false;

  Proc_Razbiti := 0;
  Znesek_Razbiti := 0;
  Popust_Razbiti := 0;
  Neto_Razbiti := 0;
  PDV_Razbiti := 0;
  Bruto_Razbiti := 0;

  try
    if DDV_prm AND ((SIT_str = 'KN') OR (SIT_str = 'EUR')) AND (sql_DavekLASTNOSTI.AsInteger <> 0) then begin

      dmSQL.Query('select NAZIV,DAVEK_PROC from TARIFA where TARIFA_ID='+IntToStr(sql_DavekLASTNOSTI.AsInteger), 'dbRecepc');

      if (not dmSQL.SQL.Eof) AND (dmSQL.SQL.FieldByName('DAVEK_PROC').AsFloat<>0) then begin
        ChildBand1.Enabled := true;

        Naziv_Razbiti := dmSQL.SQL.FieldByName('NAZIV').AsString;
        Proc_Razbiti := dmSQL.SQL.FieldByName('DAVEK_PROC').AsFloat;


        Znesek_Razbiti := sql_DavekZNESEK.AsFloat * Proc_Razbiti / sql_DavekDAVEK_PROC.AsFloat;
        Popust_Razbiti := sql_DavekPOPUST.AsFloat * Proc_Razbiti / sql_DavekDAVEK_PROC.AsFloat;
        Neto_Razbiti := sql_DavekOsnova.AsFloat * Proc_Razbiti / sql_DavekDAVEK_PROC.AsFloat;
        Bruto_Razbiti := sql_DavekBRUTO.AsFloat * Proc_Razbiti / sql_DavekDAVEK_PROC.AsFloat;
        PDV_Razbiti := Bruto_Razbiti - Neto_Razbiti;
      end;
    end;
  except
  end;
end;

procedure TQRPlacaneStor.QRDBText2Print(sender: TObject;
  var Value: String);
begin
  if ChildBand1.Enabled then
    Value := FloatToStr(sql_DavekDAVEK_PROC.AsFloat - Proc_Razbiti);
end;

procedure TQRPlacaneStor.QRDBText3Print(sender: TObject;
  var Value: String);
begin
  if ChildBand1.Enabled then
    Value := FormatFloat('##,###,##0.00', sql_DavekZNESEK.AsFloat - Znesek_Razbiti);
end;

procedure TQRPlacaneStor.QRDBText4Print(sender: TObject;
  var Value: String);
begin
  if ChildBand1.Enabled then
    Value := FormatFloat('##,###,##0.00', sql_DavekPOPUST.AsFloat - Popust_Razbiti);
end;

procedure TQRPlacaneStor.QRDBText5Print(sender: TObject;
  var Value: String);
begin
  if ChildBand1.Enabled then
    Value := FormatFloat('##,###,##0.00', sql_DavekBRUTO.AsFloat - Bruto_Razbiti);
end;

procedure TQRPlacaneStor.QRDBText6Print(sender: TObject;
  var Value: String);
begin
  if ChildBand1.Enabled then
    Value := FormatFloat('##,###,##0.00', sql_DavekOsnova.AsFloat - Neto_Razbiti);
end;

procedure TQRPlacaneStor.QRDBText7Print(sender: TObject;
  var Value: String);
begin
  if ChildBand1.Enabled then
    Value := FormatFloat('##,###,##0.00', sql_DavekDAVEK.AsFloat - PDV_Razbiti);
end;

procedure TQRPlacaneStor.QRLabel25Print(sender: TObject;
  var Value: String);
begin
  Value := Naziv_Razbiti;
end;

procedure TQRPlacaneStor.QRLabel29Print(sender: TObject;
  var Value: String);
begin
  Value := FloatToStr(Proc_Razbiti);
end;

procedure TQRPlacaneStor.QRLabel37Print(sender: TObject;
  var Value: String);
begin
  Value := FormatFloat('##,###,##0.00', Znesek_Razbiti);
end;

procedure TQRPlacaneStor.QRLabel38Print(sender: TObject;
  var Value: String);
begin
  Value := FormatFloat('##,###,##0.00', Popust_Razbiti);
end;

procedure TQRPlacaneStor.QRLabel39Print(sender: TObject;
  var Value: String);
begin
  Value := FormatFloat('##,###,##0.00', Bruto_Razbiti);
end;

procedure TQRPlacaneStor.QRLabel40Print(sender: TObject;
  var Value: String);
begin
  Value := FormatFloat('##,###,##0.00', Neto_Razbiti);
end;

procedure TQRPlacaneStor.QRLabel41Print(sender: TObject;
  var Value: String);
begin
  Value := FormatFloat('##,###,##0.00', PDV_Razbiti);
end;

end.
