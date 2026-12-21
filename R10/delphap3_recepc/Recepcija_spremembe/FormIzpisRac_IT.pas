unit FormIzpisRac_IT;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  StdCtrls, ExtCtrls, DB, quickrpt, Qrctrls, Printers, QRPrntr, 
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TQRListFormIT = class(TForm)
    Glava_rac: TQRBand;
    OpisRac_Dobav: TQRLabel;
    lblStRacun: TQRLabel;
    StevRacuna: TQRDBText;
    QRDBTextDAT_RAC: TQRDBText;
    QRDBTextBiva_od: TQRDBText;
    QRDBTextBiva_do: TQRDBText;
    lblDatumRac: TQRLabel;
    lblDatumPrihod: TQRLabel;
    lblDatumOdhod: TQRLabel;
    lblGost: TQRLabel;
    lblSoba: TQRLabel;
    ZneskiRacuna: TQRBand;
    QuickReport: TQuickRep;
    Zaporedni: TQRLabel;
    ZnesekPop_1: TQRLabel;
    ZnesekPop_2: TQRLabel;
    ZnesekPop_3: TQRLabel;
    ZnesekPop_4: TQRLabel;
    lblPopust: TQRLabel;
    NogaRacuna: TQRBand;
    lblPodpis: TQRLabel;
    lblReceptor: TQRLabel;
    OpisStorno: TQRLabel;
    ImeReceptorja_1: TQRLabel;
    ImeGosta_2: TQRLabel;
    ImeGosta_1: TQRLabel;
    sqlRacuni_placila: TFDQuery;
    sqlRacuni_placilaRACUN_ID: TFloatField;
    sqlRacuni_placilaSTATUS: TFloatField;
    sqlRacuni_placilaPARTNER_ID: TFloatField;
    sqlRacuni_placilaZNESEK: TFloatField;
    sqlRacuni_placilaNAZIV: TStringField;
    sqlRacuni_placilaTIP_PLACILO: TStringField;
    sqlRacuni_storitve: TFDQuery;
    sqlRacuni_storitveVRSTA_STORITVE: TFloatField;
    sqlRacuni_storitveSTORITEV_ID: TFloatField;
    sqlRacuni_storitveNAZIV: TStringField;
    sqlRacuni_storitveKOLICINA: TFloatField;
    sqlRacuni_storitveZNESEK: TFloatField;
    sqlRacuni_storitveZnesekStoritve: TFloatField;
    sqlRacuni_storitveCenaStoritve: TFloatField;
    Detail_storitve: TQRSubDetail;
    QRDBTextStoritev: TQRDBText;
    QRDBTextKolicina: TQRDBText;
    QRDBTextCena: TQRDBText;
    QRDBTextZnesek: TQRDBText;
    Detail_placila: TQRSubDetail;
    QRDBTextNazivPlac: TQRDBText;
    QRDBSifP: TQRDBText;
    QRDBTextPartner: TQRDBText;
    QRDBTextZnesPlac: TQRDBText;
    Noga_rac: TQRBand;
    Pozdrav_1: TQRLabel;
    Pozdrav_2: TQRLabel;
    Pozdrav_3: TQRLabel;
    Pozdrav_4: TQRLabel;
    sqlRacuni_storitveNazivStoritve: TStringField;
    sqlRacuni_placilaNazivPlacila: TStringField;
    sqlRacuni_placilaTIP_PLACILO_ID: TFloatField;
    NazivPop_1: TQRLabel;
    NazivPop_2: TQRLabel;
    NazivPop_3: TQRLabel;
    NazivPop_4: TQRLabel;
    sqlRacuni_placilaDEVIZNI_ZNESEK: TFloatField;
    sqlRacuni_placilaVALUTA_ID: TFloatField;
    sqlRacuni_placilaOznakaValute: TStringField;
    QRDBTextValuta: TQRDBText;
    sqlRacuni_tarife: TFDQuery;
    sqlRacuni_tarifeNAZIV: TStringField;
    sqlRacuni_tarifeDAVEK_PROC: TFloatField;
    sqlRacuni_tarifeBRUTO: TFloatField;
    sqlRacuni_tarifeNeto: TFloatField;
    Detail_tarife: TQRSubDetail;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRLabel1: TQRLabel;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    sqlRacuni_tarifeDavek: TFloatField;
    GlavaTarife: TQRBand;
    sqlRacuni_placilaZAVEZANEC: TFloatField;
    sqlRacuni_storitveDAVEK_PROC: TFloatField;
    sqlRacuni_storitveProcentDavka: TStringField;
    QRDBTextProcent: TQRDBText;
    sqlRacuni_tarifeNazivTarife: TStringField;
    sqlRacuni_tarifeTARIFA_ID: TFloatField;
    ImeReceptorja_2: TQRLabel;
    OpisDobavnica: TQRLabel;
    OpisInfo: TQRLabel;
    OpisGlava_1: TQRLabel;
    OpisGlava_2: TQRLabel;
    OpisGlava_3: TQRLabel;
    OpisGlava_4: TQRLabel;
    sqlRacuni_storitveSTS_AKT: TStringField;
    sqlRacuni_storitveDATUM: TDateTimeField;
    QRDBTextDatum: TQRDBText;
    Pozdrav_11: TQRLabel;
    Pozdrav_21: TQRLabel;
    Pozdrav_31: TQRLabel;
    Pozdrav_41: TQRLabel;
    Pozdrav_51: TQRLabel;
    lblGostov: TQRLabel;
    lblStGostov: TQRLabel;
    lblStevilkeSob: TQRLabel;
    sqlRacuni_taksa: TFDQuery;
    StringField2: TStringField;
    sqlRacuni_taksaVRSTA_STORITVE: TFloatField;
    sqlRacuni_taksaSTORITEV_ID: TFloatField;
    sqlRacuni_taksaNAZIV_S: TStringField;
    sqlRacuni_taksaTARIFA_ID: TFloatField;
    sqlRacuni_taksaNAZIV_T: TStringField;
    sqlRacuni_taksaKOLICINA: TFloatField;
    sqlRacuni_taksaZNESEK: TFloatField;
    sqlRacuni_taksaCenaStoritve: TFloatField;
    sqlRacuni_taksaZnesekStoritve: TFloatField;
    sqlRacuni_taksaNazivStoritve: TStringField;
    sqlRacuni_placilaNETO_ZNESEK: TFloatField;
    QRDBText11: TQRDBText;
    sqlRacuni_placilaSTEVILKA: TStringField;
    Glava_fakt: TQRBand;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    lblStRacunF: TQRLabel;
    StevRacunaF: TQRDBText;
    QRLabel6: TQRLabel;
    QRDBText13: TQRDBText;
    QRLabel7: TQRLabel;
    QRDBText14: TQRDBText;
    QRLabel8: TQRLabel;
    QRDBText15: TQRDBText;
    QRShape2: TQRShape;
    lblGostF: TQRLabel;
    ImeGosta_1F: TQRLabel;
    ImeGosta_2F: TQRLabel;
    lblSobaF: TQRLabel;
    lblStevilkeSobF: TQRLabel;
    QRLabel19: TQRLabel;
    QRDBText16: TQRDBText;
    OpisInfoF: TQRLabel;
    OpisStornoF: TQRLabel;
    Partner_2: TQRLabel;
    Partner_3: TQRLabel;
    Partner_4: TQRLabel;
    QRLabel4: TQRLabel;
    QRDBText12: TQRDBText;
    Klavzula1: TQRLabel;
    Klavzula2: TQRLabel;
    ProcPop_1: TQRLabel;
    MemoNazivPartner: TQRMemo;
    ProcPop_2: TQRLabel;
    ProcPop_3: TQRLabel;
    ProcPop_4: TQRLabel;
    sqlRacuni_placilaPROVIZIJA: TFloatField;
    QRLabel5: TQRLabel;
    sqlRacuni_storitveCENIK_AI: TFloatField;
    ChildBand1: TQRChildBand;
    Osnova: TQRLabel;
    NetoCena: TQRLabel;
    Davek: TQRLabel;
    Popust: TQRLabel;
    NetoZnesek: TQRLabel;
    GroupHeaderBand1: TQRBand;
    QRLabel13: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel18: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel22: TQRLabel;
    QRShape3: TQRShape;
    QRDBText17: TQRDBText;
    QRDBText18: TQRDBText;
    QRDBText19: TQRDBText;
    sqlRacuni_storitveVREDPOPUSTA: TFloatField;
    lblHotel: TQRLabel;
    lblImeHotela: TQRLabel;
    Glava_HIT: TQRBand;
    OpisRac_DobavH: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabel24: TQRLabel;
    QRLabel25: TQRLabel;
    QRDBText20: TQRDBText;
    QRLabel26: TQRLabel;
    OpisStornoH: TQRLabel;
    QRLabel29: TQRLabel;
    QRDBText21: TQRDBText;
    QRLabel30: TQRLabel;
    QRDBText22: TQRDBText;
    QRLabel31: TQRLabel;
    QRDBText23: TQRDBText;
    QRShape4: TQRShape;
    ImeGosta_1H: TQRLabel;
    ImeGosta_2H: TQRLabel;
    lblSobaH: TQRLabel;
    lblStevilkeSobH: TQRLabel;
    lblGostovH: TQRLabel;
    lblStGostovH: TQRLabel;
    OpisInfoH: TQRLabel;
    GroupFooterBand1: TQRBand;
    lblDolgRacuna: TQRLabel;
    DolgRacunaZn: TQRDBText;
    lblSkupaj: TQRLabel;
    SkapajStorZn: TQRLabel;
    QRShape5: TQRShape;
    QRDBText24: TQRDBText;
    QRLabel9: TQRLabel;
    ImeGosta_3H: TQRLabel;
    QRDBText25: TQRDBText;
    QRLabel27: TQRLabel;
    lblSkupajStor: TQRLabel;
    SkapajStoritve: TQRLabel;
    QRShape6: TQRShape;
    ChildBand2: TQRChildBand;
    lblZePlacano: TQRLabel;
    ZePlacanoZn: TQRLabel;
    lblPlacilo: TQRLabel;
    ZnesekRac: TQRLabel;
    DevizniZnesek: TQRLabel;
    Valuta: TQRLabel;
    sqlRacuni_placilaTIP_PARTNER: TFloatField;
    lblPIB: TQRLabel;
    lblPDU: TQRLabel;
    QRShape7: TQRShape;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRExpr3: TQRExpr;
    QRLabel28: TQRLabel;
    QRLabel32: TQRLabel;
    QRLabel33: TQRLabel;
    QRLabel34: TQRLabel;
    QRLabel35: TQRLabel;
    QRDBText26: TQRDBText;
    sqlRacuni_storitveZNESEKVLT: TFloatField;
    ValutaS: TQRLabel;
    sqlRacuni_otroci: TFDQuery;
    sqlRacuni_otrociPRIJAVA_ID: TFloatField;
    sqlRacuni_otrociNAZIV: TStringField;
    sqlRacuni_otrociNAZIV_TT: TStringField;
    ChildBand3: TQRChildBand;
    QRLabel36: TQRLabel;
    QRLabel37: TQRLabel;
    QRLabel38: TQRLabel;
    QRLabel39: TQRLabel;
    QRLabel40: TQRLabel;
    QRLabel41: TQRLabel;
    Slika: TQRImage;
    LFoot1: TQRLabel;
    QRShape8: TQRShape;
    QRShape9: TQRShape;
    LFoot2: TQRLabel;
    LFoot3: TQRLabel;
    LFoot4: TQRLabel;
    LFoot5: TQRLabel;
    LFoot6: TQRLabel;
    LFoot7: TQRLabel;
    LFoot8: TQRLabel;
    QRShape10: TQRShape;
    ChildBand4: TQRChildBand;
    ema1: TQRLabel;
    ema2: TQRLabel;
    ema3: TQRLabel;
    ema4: TQRLabel;
    ema5: TQRLabel;
    ema6: TQRLabel;
    ema7: TQRLabel;
    ema8: TQRLabel;
    ema9: TQRLabel;
    sqlRacuni_placilaSTEVILKA_RACUNA_EMA: TFloatField;
    ImeGosta_3: TQRLabel;
    ImeGosta_4: TQRLabel;
    sqlRacuni_tarifeLASTNOSTI: TStringField;
    sqlRacuni_storitveVeza: TStringField;
    sqlRacuni_storitveVEZA_ID: TFloatField;
    sqlRacuni_placilaDATUM_UPDATE: TDateTimeField;
    ImeGosta_4H: TQRLabel;
    OpisCPT: TQRLabel;
    ZnesekCPT: TQRLabel;
    QRLabel42: TQRLabel;
    LabelR1F: TQRLabel;
    QRLabel43: TQRLabel;
    QRLabel44: TQRLabel;
    QRLabel45: TQRLabel;
    QRShape11: TQRShape;
    QRLabel46: TQRLabel;
    QRLabel47: TQRLabel;
    Podpisnik: TQRLabel;
    QRLabel48: TQRLabel;
    QRLabel49: TQRLabel;
    QRLabel50: TQRLabel;
    QRLabel51: TQRLabel;
    Partner_5: TQRLabel;
    QRLabel52: TQRLabel;
    QRLabel53: TQRLabel;
    QRLabel54: TQRLabel;
    QRMemo1: TQRMemo;
    QRDBText1: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    QRDBText27: TQRDBText;
    QRDBText28: TQRDBText;
    QRDBText29: TQRDBText;
    QRLabel10: TQRLabel;
    QRDBText30: TQRDBText;
    QRDBText31: TQRDBText;
    QRDBText32: TQRDBText;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel55: TQRLabel;
    QRLabel56: TQRLabel;
    QRLabel57: TQRLabel;
    QRLabel58: TQRLabel;
    QRLabel59: TQRLabel;
    QRLabel60: TQRLabel;
    QRShape1: TQRShape;
    QRDBText33: TQRDBText;
    QRLabel61: TQRLabel;
    QRLabel62: TQRLabel;
    QRLabel63: TQRLabel;
    QRLabel64: TQRLabel;
    QRDBText34: TQRDBText;
    QRLabel65: TQRLabel;
    QRDBText35: TQRDBText;
    QRShape12: TQRShape;
    QRLabel66: TQRLabel;
    QRLabel67: TQRLabel;
    QRLabel68: TQRLabel;
    QRLabel69: TQRLabel;
    QRLabel70: TQRLabel;
    QRLabel71: TQRLabel;
    QRLabel72: TQRLabel;
    QRLabel73: TQRLabel;
    QRLabel74: TQRLabel;
    QRLabel75: TQRLabel;
    QRLabel76: TQRLabel;
    QRLabel77: TQRLabel;
    QRLabel78: TQRLabel;
    QRLabel79: TQRLabel;
    QRLabel80: TQRLabel;
    QRLabel81: TQRLabel;
    QRLabel82: TQRLabel;
    QRShape13: TQRShape;
    QRMemo2: TQRMemo;
    QRLabel83: TQRLabel;
    QRLabel84: TQRLabel;
    QRLabel85: TQRLabel;
    QRLabel86: TQRLabel;
    QRLabel87: TQRLabel;
    QRLabel88: TQRLabel;
    QRLabel89: TQRLabel;
    QRDBText36: TQRDBText;
    QRDBText37: TQRDBText;
    QRDBText38: TQRDBText;
    QRDBText39: TQRDBText;
    QRLabel90: TQRLabel;
    QRDBText40: TQRDBText;
    QRDBText41: TQRDBText;
    QRLabel91: TQRLabel;
    QRDBText42: TQRDBText;
    QRLabel92: TQRLabel;
    QRLabel93: TQRLabel;
    QRLabel94: TQRLabel;
    QRLabel95: TQRLabel;
    QRShape14: TQRShape;
    QRShape15: TQRShape;
    QRExpr4: TQRExpr;
    QRExpr5: TQRExpr;
    QRExpr6: TQRExpr;
    QRLabel96: TQRLabel;
    QRLabel97: TQRLabel;
    QRLabel98: TQRLabel;
    QRLabel99: TQRLabel;
    QRLabel100: TQRLabel;
    QRLabel101: TQRLabel;
    QRDBText43: TQRDBText;
    QRLabel102: TQRLabel;
    QRDBText44: TQRDBText;
    QRLabel103: TQRLabel;
    QRDBText45: TQRDBText;
    QRLabel104: TQRLabel;
    QRLabel105: TQRLabel;
    QRDBText46: TQRDBText;
    QRLabel106: TQRLabel;
    QRLabel107: TQRLabel;
    QRLabel108: TQRLabel;
    QRLabel109: TQRLabel;
    QRLabel110: TQRLabel;
    QRLabel111: TQRLabel;
    QRLabel112: TQRLabel;
    procedure ZaporedniPrint(sender: TObject; var Value: string);
    procedure ZnesekPop_1Print(sender: TObject; var Value: string);
    procedure ZnesekPop_2Print(sender: TObject; var Value: string);
    procedure ZnesekPop_3Print(sender: TObject; var Value: string);
    procedure ZnesekPop_4Print(sender: TObject; var Value: string);
    procedure ZnesekRacPrint(sender: TObject; var Value: string);
    procedure lblZePlacanoPrint(sender: TObject; var Value: string);
    procedure ZePlacanoZnPrint(sender: TObject; var Value: string);
    procedure PlacanoInPopustiSkoziVmesneRacune;
    procedure QRDBTextBiva_doPrint(sender: TObject; var Value: string);
    procedure ImeReceptorja_1Print(sender: TObject; var Value: string);
    procedure ImeGosta_2Print(sender: TObject; var Value: string);
    procedure ImeGosta_1Print(sender: TObject; var Value: string);
    procedure sqlRacuni_storitveCalcFields(DataSet: TDataSet);
    procedure QuickReportBeforePrint(Sender: TQuickRep;
      var PrintReport: Boolean);
    procedure QuickReportNeedData(Sender: TObject; var MoreData: Boolean);
    procedure ZneskiRacunaBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure Detail_placilaBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure DevizniZnesekPrint(sender: TObject; var Value: String);
    procedure ValutaPrint(sender: TObject; var Value: String);
    procedure sqlRacuni_placilaCalcFields(DataSet: TDataSet);
    procedure sqlRacuni_tarifeCalcFields(DataSet: TDataSet);
    procedure Detail_tarifeBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure FormCreate(Sender: TObject);
    procedure sqlRacuni_taksaCalcFields(DataSet: TDataSet);
    procedure QRDBText16Print(sender: TObject; var Value: String);
    procedure Glava_faktBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure StevRacunaFPrint(sender: TObject; var Value: String);
    procedure QRDBTextBiva_odPrint(sender: TObject; var Value: String);
    procedure QRDBText12Print(sender: TObject; var Value: String);
    procedure QRDBTextKolicinaPrint(sender: TObject; var Value: String);
    procedure Detail_storitveBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure ProcPop_1Print(sender: TObject; var Value: String);
    procedure ProcPop_2Print(sender: TObject; var Value: String);
    procedure ProcPop_3Print(sender: TObject; var Value: String);
    procedure ProcPop_4Print(sender: TObject; var Value: String);
    procedure ChildBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure lblImeHotelaPrint(sender: TObject; var Value: String);
    procedure SkapajStorZnPrint(sender: TObject; var Value: String);
    procedure lblDolgRacunaPrint(sender: TObject; var Value: String);
    procedure ImeGosta_1HPrint(sender: TObject; var Value: String);
    procedure ImeGosta_2HPrint(sender: TObject; var Value: String);
    procedure ImeGosta_3HPrint(sender: TObject; var Value: String);
    procedure SkapajStoritvePrint(sender: TObject; var Value: String);
    procedure DolgRacunaZnPrint(sender: TObject; var Value: String);
    procedure ValutaSPrint(sender: TObject; var Value: String);
    procedure QRDBText3Print(sender: TObject; var Value: String);
    procedure QRDBText4Print(sender: TObject; var Value: String);
    procedure QRDBText5Print(sender: TObject; var Value: String);
    procedure QRDBText6Print(sender: TObject; var Value: String);
    procedure QRLabel36Print(sender: TObject; var Value: String);
    procedure QRLabel37Print(sender: TObject; var Value: String);
    procedure QRLabel39Print(sender: TObject; var Value: String);
    procedure QRLabel40Print(sender: TObject; var Value: String);
    procedure QRLabel41Print(sender: TObject; var Value: String);
    procedure ImeGosta_3Print(sender: TObject; var Value: String);
    procedure ImeGosta_4Print(sender: TObject; var Value: String);
    procedure QRDBText11Print(sender: TObject; var Value: String);
    procedure ImeGosta_4HPrint(sender: TObject; var Value: String);
    procedure OpisCPTPrint(sender: TObject; var Value: String);
    procedure ZnesekCPTPrint(sender: TObject; var Value: String);
    procedure QRLabel42Print(sender: TObject; var Value: String);
    procedure Klavzula1Print(sender: TObject; var Value: String);
    procedure Klavzula2Print(sender: TObject; var Value: String);
    procedure QRLabel52Print(sender: TObject; var Value: String);
    procedure QRExpr2Print(sender: TObject; var Value: String);
    procedure VrednostNaNicPrint(sender: TObject; var Value: String);
    procedure StevRacunaPrint(sender: TObject; var Value: String);
  private
    { Private declarations }
    ZnesekZePlacano,Akontacija,ZnesekSkupaj : Double;
    Popust_1,Popust_2,Popust_3,Popust_4 : Double;
    Pr_Pop_1,Pr_Pop_2,Pr_Pop_3,Pr_Pop_4 : Double;
    Koncni : boolean;
    JeStorno : boolean;
    IzpisKlavzule : boolean;
    Rac_1,Rac_2 : LongInt;
    FPrvic : Boolean;

    Naziv_Razbiti : string;
    Proc_Razbiti,Neto_Razbiti,PDV_Razbiti,Bruto_Razbiti,PDVsum_Razbiti : Double;

    procedure PoljaGroupHeaderBand1(R_D : byte);
    procedure PostaviStevGostovInSob;
    procedure PostaviStoritve;
    procedure PostaviPlacila;
    procedure PostaviTarife;
    procedure PostaviTakse;
    procedure PostaviOtrociNaRacunu;
    procedure PostaviLabele;
    function PostaviTUJI(JS,Lab : Integer; var OK : boolean) : string;
    function PodatkiSlipEmaOK(StevRac:LongInt; var e1,e2,e3,e4,e5,e6,e7,e8,e9:String) : boolean;
  public
    { Public declarations }
  end;

var
  QRListFormIT: TQRListFormIT;

  procedure ObdelajIzpisRacuna_IT(R_1,R_2 : LongInt);


implementation

uses
  DataOdjava, DataStor_Cenik, OdjavaGlob, DataSQL, Global_params, DataTecaji, 
  UnitKonvertSQL, StrFunc, DataPartner, FormNosilec, UnitListeREC, UnitPrevod;

{$R *.DFM}

procedure ObdelajIzpisRacuna_IT(R_1,R_2 : LongInt);
var
  DeviznaCenaSave : boolean;

  function TujaSkupina : boolean;
  begin
    Result := true;
    dmSQL.Query('select DRZAVA_ID from PARTNER where PARTNER_ID='+IntToStr(dmOdjava.tblRacuniSKUPINA_ID.AsInteger), 'dbRecepc');
    if (not dmSQL.SQL.Eof) AND (dmSQL.SQL.FieldByName('DRZAVA_ID').AsInteger<>0) then begin

      Result := dmSQL.SQL.FieldByName('DRZAVA_ID').AsInteger<>1

    end;
  end;

  function TujiGost : boolean;
  begin
    Result := true;
    dmSQL.Query('select DRZAVA_ID from GOST where GOST_ID='+FloatToStr(dmOdjava.tblRacuniGOST_ID.AsFloat), 'dbRecepc');
    if (not dmSQL.SQL.Eof) AND (dmSQL.SQL.FieldByName('DRZAVA_ID').AsInteger<>0) then begin

      Result := dmSQL.SQL.FieldByName('DRZAVA_ID').AsInteger<>1

    end;
  end;

begin
  with QRListFormIT,dmOdjava do begin
    Rac_1 := R_1;
    Rac_2 := R_2;

    DeviznaCenaSave := DeviznaCena;


    if DeviznaCena AND (Recepcija_prm='PALACE') AND (SIT_str='KN') then begin
      DeviznaCena := (dmOdjava.tblRacuni['TIP_PLACILO_ID']=1) AND (dmOdjava.tblRacuni['VRSTA_PROMETA_ID']=1) {TujiGost};
    end;

    try
      if QuickReport.Available then begin

        try
          {QuickReport.Prepare;
          QuickReport.QRPrinter.Save('Racun'+FloatToStr(tblRacuniRACUN_ID.value)+'_'+FloatToStr(tblRacuniRACUN_ZAP.value)+'.QRP');}

          if (dmOdjava.InfoRacun AND PreviewInfRac_prm) OR
             ((not dmOdjava.InfoRacun) AND PreviewRacun_prm) then
            QuickReport.Preview
          else
            QuickReport.Print;


        except
          SplosnaNapaka('Napaka pri izpisu raèuna! PONOVI IZPIS PREKO OBDELAVE!');
          QuickReport.QRPrinter.Free;
          QuickReport.QRPrinter := nil;
        end;

      end
      else begin
        SplosnaNapaka('Napaka pri povezavi na printer!');
      end;

    except
      SplosnaNapaka('Napaka pri delu s printerjem!');
    end;

    QuickReport.PrinterSettings.Copies := 1;

    DeviznaCena := DeviznaCenaSave;

    sqlRacuni_storitve.Close;
    sqlRacuni_placila.Close;
    sqlRacuni_tarife.Close;
    sqlRacuni_taksa.Close;
    sqlRacuni_otroci.Close;
  end;
end;


procedure TQRListFormIT.FormCreate(Sender: TObject);

  procedure DolociOpisGlave;
  begin
    try
      if Recepcija_prm = 'LARIX' then begin
        OpisGlava_1.Caption := '';
        OpisGlava_2.Caption := 'HIT Alpinea, Družba za turizem, d.d.';
        OpisGlava_3.Caption := 'Borovška 99, 4280 Kranjska Gora';
        OpisGlava_4.Caption := 'S L O V E N I J A';
      end
      else begin
        dmSQL.Query('select NAZIV1,NAZIV2,NAZIV3,NAZIV4 '+
                    'from INI_PRINTER', 'dbRecepc');

        if not dmSQL.SQL.Eof then begin
          OpisGlava_1.Caption := dmSQL.SQL.FieldByName('NAZIV1').AsString;
          OpisGlava_2.Caption := dmSQL.SQL.FieldByName('NAZIV2').AsString;
          OpisGlava_3.Caption := dmSQL.SQL.FieldByName('NAZIV3').AsString;
          OpisGlava_4.Caption := dmSQL.SQL.FieldByName('NAZIV4').AsString;
        end;
      end;
      OpisGlava_1.Enabled := true;
      OpisGlava_2.Enabled := true;
      OpisGlava_3.Enabled := true;
      OpisGlava_4.Enabled := true;
    except
    end;
  end;

begin
  Detail_placila.Font.Size := 10;
  Detail_placila.Font.Style := [];

//  Glava_rac.Height := 238;
  ImeGosta_3.Enabled := false;
  ImeGosta_4.Enabled := false;

// novo
  QRDBText25.Enabled := false;
  QRLabel27.Enabled := false;
// novo

{  if Dokument_id_prm then begin
    QRDBText25.Enabled := true;
    QRDBText25.Top := 107;
    QRLabel27.Enabled := true;
    QRLabel27.Top := 107;
    StevRacuna.Left := 190;
    StevRacuna.Font.Size := 8;
    Zaporedni.Left := 237;
    Zaporedni.Font.Size := 8;
  end
  else begin
    QRDBText25.Enabled := false;
    QRLabel27.Enabled := false;
  end; }

{  if (Recepcija_prm = 'HIT') then begin
    QRShape5.Left := 48;
    QRShape5.Width := 465;
    QRShape6.Left := 48;
    QRShape6.Width := 465;
    QRDBTextDatum.Enabled := false;
    QRDBTextStoritev.Left := 48;
    QRDBTextStoritev.Width := 200;
    QRDBTextProcent.Left := 251;
    QRDBTextProcent.Width := 33;
    QRDBTextKolicina.Left := 292;
    QRDBTextKolicina.Width := 41;
    QRDBTextCena.Left := 336;
    QRDBTextCena.Width := 73;
    QRDBTextZnesek.Left := 414;
    QRDBTextZnesek.Width := 100;

    Detail_placila.Font.Size := 8;
    Detail_placila.Font.Style := [fsItalic];
    QRDBTextNazivPlac.left := 48;
    QRDBSifP.left := 130;
    QRDBSifP.Alignment := taLeftJustify;
    QRDBSifP.Width := 40;
    QRDBTextPartner.left := 170;

    QRDBText2.Left := 48;
    QRDBText2.Width := 148;
  end
  else if AvansJeRacun_prm then begin
    QRShape5.Left := 30;
    QRShape5.Width := 483;
    QRShape6.Left := 30;
    QRShape6.Width := 483;
    QRDBTextStoritev.Left := 30;
    QRDBTextStoritev.Width := 218;
    QRDBTextDatum.DataField := 'VEZA';
    {QRDBTextProcent.Left := 251;
    QRDBTextProcent.Width := 33;
    QRDBTextKolicina.Left := 292;
    QRDBTextKolicina.Width := 41;
    QRDBTextCena.Left := 336;
    QRDBTextCena.Width := 73;
    QRDBTextZnesek.Left := 414;
    QRDBTextZnesek.Width := 100;}
{  end
  else begin
    QRShape5.Left := 30;
    QRShape5.Width := 483;
    QRShape6.Left := 30;
    QRShape6.Width := 483;
    QRDBTextDatum.Enabled := false;
    QRDBTextStoritev.Left := 30;
    QRDBTextStoritev.Width := 218;
    QRDBTextProcent.Left := 251;
    QRDBTextProcent.Width := 33;
    QRDBTextKolicina.Left := 292;
    QRDBTextKolicina.Width := 41;
    QRDBTextCena.Left := 336;
    QRDBTextCena.Width := 73;
    QRDBTextZnesek.Left := 414;
    QRDBTextZnesek.Width := 100;
  end;  }
    QRDBTextDatum.Enabled := false;
    QRDBText7.Enabled := false;

  if (Recepcija_prm <> 'HIT') AND (not ((Recepcija_prm='PALACE')AND(SIT_str='KN'))) then begin
    QRShape7.Enabled := false;
    QRExpr1.Enabled := false;
    QRExpr2.Enabled := false;
    QRExpr3.Enabled := false;

    QRShape15.Enabled := false;
    QRExpr4.Enabled := false;
    QRExpr5.Enabled := false;
    QRExpr6.Enabled := false;
  end;


  Pozdrav_11.Enabled := false;
  Pozdrav_21.Enabled := false;
  Pozdrav_31.Enabled := false;
  Pozdrav_41.Enabled := false;
  Pozdrav_51.Enabled := false;
  QRLabel34.Enabled := false;

  { FONT TARIFE }
  Detail_tarife.Height := 16;
  Detail_tarife.Font.Size := 8;
  Detail_tarife.Font.Style := [fsItalic];

  lblHotel.Enabled := false;
  lblImeHotela.Enabled := false;

  if (Recepcija_prm = 'HIT') then begin
    Glava_rac.BandType := rbChild;
    Glava_fakt.BandType := rbChild;
    Glava_HIT.BandType := rbPageHeader;

    {Glava_HIT.Height := 172;}

    QRLabel28.Enabled := Prevedi_prm;
    QRLabel32.Enabled := Prevedi_prm;
    QRLabel33.Enabled := Prevedi_prm;
    lblPIB.Enabled := Prevedi_prm;
    lblPDU.Enabled := Prevedi_prm;
    QRLabel34.Enabled := Prevedi_prm;

    Noga_rac.Enabled := false;

    Pozdrav_11.Enabled := false;
    Pozdrav_21.Enabled := false;
    Pozdrav_31.Enabled := false;
    Pozdrav_41.Enabled := false;
    Pozdrav_51.Enabled := false;

    if Prevedi_prm then begin
      QRLabel9.Enabled := false;
      QRDBText20.Enabled := false;
      QRLabel26.Enabled := false;
    end;


    { FONT TARIFE }
    Detail_tarife.Height := 12;
    Detail_tarife.Font.Size := 6;
    Detail_tarife.Font.Style := [];

    {DolociOpisGlave;}

  end
  else if (Recepcija_prm = 'BLED_GHT')OR(Recepcija_prm = 'PALACE')OR(Recepcija_prm = 'OLIMJE')OR
          (Recepcija_prm = 'KRKA_ZDR')OR(Recepcija_prm = 'LARIX')OR(Recepcija_prm='CATEZ')OR
          (Recepcija_prm='DELFIN')OR(Recepcija_prm='FDRIA') then begin
    OpisGlava_1.Enabled := false;
    OpisGlava_2.Enabled := false;
    OpisGlava_3.Enabled := false;
    OpisGlava_4.Enabled := false;

    if OpisGlava_prm then
      DolociOpisGlave;

    {lblSoba.Caption := 'prostor';}
    lblGostov.Enabled := false;
    lblStGostov.Enabled := false;


    Noga_rac.Enabled := false;
    Pozdrav_11.Enabled := false;
    Pozdrav_21.Enabled := false;
    Pozdrav_31.Enabled := false;
    Pozdrav_41.Enabled := false;
    Pozdrav_51.Enabled := false;

    if (Recepcija_prm <> 'OLIMJE') then begin
      { FONT TARIFE }
      Detail_tarife.Height := 12;
      Detail_tarife.Font.Size := 6;
      Detail_tarife.Font.Style := [];
    end;

{    if (Recepcija_prm = 'BLED_GHT')OR(Recepcija_prm = 'PALACE')OR(Recepcija_prm = 'OLIMJE')OR(Recepcija_prm = 'LARIX')OR(Recepcija_prm='CATEZ')OR(Recepcija_prm='DELFIN')OR(Recepcija_prm='FDRIA') then begin
      lblHotel.Enabled := true;
      lblImeHotela.Enabled := true;
      lblHotel.Top := 106;
      lblImeHotela.Top := 108;
      lblDatumRac.Top := 126;
      QRDBTextDAT_RAC.Top := 126;
      lblDatumPrihod.Top := 144;
      QRDBTextBiva_od.Top := 144;
      lblDatumOdhod.Top := 162;
      QRDBTextBiva_do.Top := 162;
    end; }


  end
  else begin
    OpisGlava_1.Enabled := false;
    OpisGlava_2.Enabled := false;
    OpisGlava_3.Enabled := false;
    OpisGlava_4.Enabled := false;
    lblGostov.Enabled := false;
    lblStGostov.Enabled := false;
    Noga_rac.Enabled := true;
    ImeReceptorja_2.Enabled := false;
  end;

  if TT_klavzula_prm<>'' then begin
    Pozdrav_51.Enabled := true;
    Pozdrav_51.Caption := TT_klavzula_prm;
  end;

  if Extrafoot_prm then begin
    Noga_rac.Enabled := true;
    ImeReceptorja_2.Enabled := false;
    Pozdrav_1.Enabled := false;
    Pozdrav_2.Enabled := false;
    Pozdrav_3.Enabled := false;
    Pozdrav_4.Enabled := false;

    LFoot7.Enabled := false;
    LFoot8.Enabled := false;
    QRShape8.Enabled := false;
    QRShape9.Enabled := false;
    QRShape10.Enabled := false;


    LFoot1.font.Size:=FontSizeFoot_prm;
    LFoot2.font.Size:=FontSizeFoot_prm;
    LFoot3.font.Size:=FontSizeFoot_prm;
    LFoot4.font.Size:=FontSizeFoot_prm;
    LFoot5.font.Size:=FontSizeFoot_prm;
    LFoot6.font.Size:=FontSizeFoot_prm;

    LFoot1.Caption:=foot1_prm;
    LFoot2.Caption:=foot2_prm;
    LFoot3.Caption:=foot3_prm;
    LFoot4.Caption:=foot4_prm;
    LFoot5.Caption:=foot5_prm;
    LFoot6.Caption:=foot6_prm;

    LFoot1.Enabled := foot1_prm <> '';
    LFoot2.Enabled := foot2_prm <> '';
    LFoot3.Enabled := foot3_prm <> '';
    LFoot4.Enabled := foot4_prm <> '';
    LFoot5.Enabled := foot5_prm <> '';
    LFoot6.Enabled := foot6_prm <> '';

    case AlignmentFoot_prm of
      0 : begin
            LFoot1.Alignment := taCenter;
            LFoot2.Alignment := taCenter;
            LFoot3.Alignment := taCenter;
            LFoot4.Alignment := taCenter;
            LFoot5.Alignment := taCenter;
            LFoot6.Alignment := taCenter;
          end;
      1 : begin
            LFoot1.Alignment := taLeftJustify;
            LFoot2.Alignment := taLeftJustify;
            LFoot3.Alignment := taLeftJustify;
            LFoot4.Alignment := taLeftJustify;
            LFoot5.Alignment := taLeftJustify;
            LFoot6.Alignment := taLeftJustify;
          end;
      2 : begin
            LFoot1.Alignment := taRightJustify;
            LFoot2.Alignment := taRightJustify;
            LFoot3.Alignment := taRightJustify;
            LFoot4.Alignment := taRightJustify;
            LFoot5.Alignment := taRightJustify;
            LFoot6.Alignment := taRightJustify;
          end;
    end;


    if VisinaFoot_prm<>0 then
      Noga_rac.Height:=VisinaFoot_prm;
  end;

  if DobavnicaJeFakt_prm AND (not Noga_rac.Enabled) then begin
//    Noga_rac.Enabled := true;
    ImeReceptorja_2.Enabled := false;
    Pozdrav_1.Enabled := false;
    Pozdrav_2.Enabled := false;
    Pozdrav_3.Enabled := false;
    Pozdrav_4.Enabled := false;

    LFoot7.Enabled := false;
    LFoot8.Enabled := false;
    QRShape8.Enabled := false;
    QRShape9.Enabled := false;
    QRShape10.Enabled := false;

    LFoot1.Enabled := false;
    LFoot2.Enabled := false;
    LFoot3.Enabled := false;
    LFoot4.Enabled := false;
    LFoot5.Enabled := false;
    LFoot6.Enabled := false;
  end;


  if TopMargin_prm <> 0 then
    QuickReport.Page.TopMargin := TopMargin_prm;

  if LeftMargin_prm <> 0 then
    QuickReport.Page.LeftMargin := LeftMargin_prm;

  if BottomMargin_prm <> 0 then
    QuickReport.Page.BottomMargin := BottomMargin_prm;

  ChildBand3.Height := Detail_tarife.Height;
  ChildBand3.Font.Size := Detail_tarife.Font.Size;
  ChildBand3.Font.Style := Detail_tarife.Font.Style;

  QRLabel52.Enabled := false;
  QRLabel53.Enabled := false;


  QRLabel36.Left := QRDBText2.Left;
  QRLabel36.Width := QRDBText2.Width;

  if GSlikaZaGlavo <> '' then begin

    slika.Picture.LoadFromFile(GSlikaZaGlavo);
    slika.top := GSlikaRacTop;
    slika.Left:= GSlikaRacLevo;
  end;

// slika v glavi
  if GSlikaZaGlavo = '' then begin
    slika.Enabled := False;
  end else begin
    slika.enabled := True;
  end;

{  if TRR_prm<>'' then begin
    ZiroRac.Caption := TRR_prm;
    ZiroRac.Enabled := true;
  end;

  if IDST_prm<>'' then begin
    DavcStev.Caption := IDST_prm;
    DavcStev.Enabled := true;
  end;

  if EMAIL_prm<>'' then begin
    lblE_mail.Caption := EMAIL_prm;
    lblE_mail.Enabled := true;
  end; }


  OpisCPT.Enabled := PrintCPT_prm;
  ZnesekCPT.Enabled := PrintCPT_prm;

end;

procedure TQRListFormIT.PoljaGroupHeaderBand1(R_D : byte);
var
  OK : boolean;
  S : string;

  function TujaAgencija : boolean;
  begin
    Result := true;
    dmSQL.Query('select DRZAVA_ID from PARTNER where PARTNER_ID='+IntToStr(dmOdjava.tblRacuniPARTNER_ID.AsInteger), 'dbRecepc');
    if (not dmSQL.SQL.Eof) AND (dmSQL.SQL.FieldByName('DRZAVA_ID').AsInteger<>0) then begin

      Result := dmSQL.SQL.FieldByName('DRZAVA_ID').AsInteger<>1

    end
    else begin

      dmSQL.Query('select REZERVACIJA.DRZAVA_ID from PRIJAVA,REZERVACIJA '+
                  ' where PRIJAVA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID '+
                    ' and PRIJAVA.PRIJAVA_ID='+IntToStr(dmOdjava.tblRacuniPRIJAVA_ID.AsInteger), 'dbRecepc');
      if (not dmSQL.SQL.Eof) AND (dmSQL.SQL.FieldByName('DRZAVA_ID').AsInteger<>0) then begin

        Result := dmSQL.SQL.FieldByName('DRZAVA_ID').AsInteger<>1
      end;
    end;
  end;

begin
  {GroupHeaderBand1}

  QRLabel13.Enabled := true;
  QRLabel16.Enabled := true;
  QRLabel17.Enabled := true;
  QRLabel18.Enabled := true;
  QRLabel22.Enabled := true;
  QRLabel20.Enabled := true;
  QRLabel21.Enabled := true;
  QRLabel15.Enabled := true;

  QRLabel11.Enabled := true;
  QRLabel12.Enabled := true;
  QRLabel55.Enabled := true;
  QRLabel56.Enabled := true;
  QRLabel57.Enabled := true;
  QRLabel58.Enabled := true;
  QRLabel59.Enabled := true;
  QRLabel60.Enabled := true;

  if (R_D=1) AND NetoIzpis_prm then begin
    QRLabel13.Caption := 'Kolièina';
    QRLabel16.Caption := 'Neto cena';
    QRLabel17.Caption := 'Neto znesek';
    QRLabel18.Caption := 'Popust';
    QRLabel22.Caption := 'Osnova za davek';
    QRLabel20.Caption := 'Stopnja';
    QRLabel21.Caption := 'Davek';
    QRLabel15.Caption := 'Znesek';

    S := PostaviTUJI(dmOdjava.tblRacuniJEZIK_SK.AsInteger, 22, OK);
    if OK then QRLabel13.Caption := S;
    S := PostaviTUJI(dmOdjava.tblRacuniJEZIK_SK.AsInteger, 23, OK);
    if OK then QRLabel16.Caption := S;
    S := PostaviTUJI(dmOdjava.tblRacuniJEZIK_SK.AsInteger, 24, OK);
    if OK then QRLabel17.Caption := S;
    S := PostaviTUJI(dmOdjava.tblRacuniJEZIK_SK.AsInteger, 25, OK);
    if OK then QRLabel18.Caption := S;
    S := PostaviTUJI(dmOdjava.tblRacuniJEZIK_SK.AsInteger, 26, OK);
    if OK then QRLabel22.Caption := S;
    S := PostaviTUJI(dmOdjava.tblRacuniJEZIK_SK.AsInteger, 27, OK);
    if OK then QRLabel20.Caption := S;
    S := PostaviTUJI(dmOdjava.tblRacuniJEZIK_SK.AsInteger, 28, OK);
    if OK then QRLabel21.Caption := S;
    S := PostaviTUJI(dmOdjava.tblRacuniJEZIK_SK.AsInteger, 29, OK);
    if OK then QRLabel15.Caption := S;

    QRLabel11.Caption := QRLabel13.Caption;
    QRLabel12.Caption := QRLabel16.Caption;
    QRLabel55.Caption := QRLabel17.Caption;
    QRLabel56.Caption := QRLabel18.Caption;
    QRLabel57.Caption := QRLabel22.Caption;
    QRLabel58.Caption := QRLabel20.Caption;
    QRLabel59.Caption := QRLabel21.Caption;
    QRLabel60.Caption := QRLabel15.Caption;
  end
  else begin
    QRLabel16.Caption := 'Storitev';
    QRLabel16.Left := QRDBTextStoritev.Left;

    QRLabel18.Caption := 'Rezerv.';
    QRLabel18.Left := QRDBTextDatum.Left;

    QRLabel21.Left := QRDBTextProcent.Left + QRDBTextProcent.Width - QRLabel21.Width;
    QRLabel21.Enabled := not SkrijPaket_prm;

    QRLabel13.Left := QRDBTextKolicina.Left + QRDBTextKolicina.Width - QRLabel13.Width;

    QRLabel17.Caption := 'Cena';
    QRLabel17.Left := QRDBTextCena.Left + QRDBTextCena.Width - QRLabel17.Width;

    QRLabel12.Left := QRDBText1.Left;
    QRLabel56.Left := QRDBText7.Left;
    QRLabel59.Left := QRDBText8.Left + QRDBText8.Width - QRLabel59.Width;
    QRLabel11.Left := QRDBText9.Left + QRDBText9.Width - QRLabel11.Width;
    QRLabel55.Left := QRDBText10.Left + QRDBText10.Width - QRLabel55.Width;

    S := PostaviTUJI(dmOdjava.tblRacuniJEZIK_SK.AsInteger, 17, OK);
    if OK then QRLabel16.Caption := S;
    S := PostaviTUJI(dmOdjava.tblRacuniJEZIK_SK.AsInteger, 18, OK);
    if OK then QRLabel18.Caption := S;
    S := PostaviTUJI(dmOdjava.tblRacuniJEZIK_SK.AsInteger, 19, OK);
    if OK then QRLabel21.Caption := S;
    S := PostaviTUJI(dmOdjava.tblRacuniJEZIK_SK.AsInteger, 20, OK);
    if OK then QRLabel13.Caption := S;
    S := PostaviTUJI(dmOdjava.tblRacuniJEZIK_SK.AsInteger, 21, OK);
    if OK then QRLabel17.Caption := S;
    S := PostaviTUJI(dmOdjava.tblRacuniJEZIK_SK.AsInteger, 29, OK);
    if OK then QRLabel15.Caption := S;

    QRLabel18.Enabled := AvansJeRacun_prm;
    QRLabel22.Enabled := false;
    QRLabel20.Enabled := false;


    QRLabel11.Caption := QRLabel13.Caption;
    QRLabel12.Caption := QRLabel16.Caption;
    QRLabel55.Caption := QRLabel17.Caption;
    QRLabel56.Caption := QRLabel18.Caption;
    QRLabel57.Caption := QRLabel22.Caption;
    QRLabel58.Caption := QRLabel20.Caption;
    QRLabel59.Caption := QRLabel21.Caption;
    QRLabel60.Caption := QRLabel15.Caption;

    QRLabel11.Enabled := QRLabel13.Enabled;
    QRLabel12.Enabled := QRLabel16.Enabled;
    QRLabel55.Enabled := QRLabel17.Enabled;
    QRLabel56.Enabled := QRLabel18.Enabled;
    QRLabel57.Enabled := QRLabel22.Enabled;
    QRLabel58.Enabled := QRLabel20.Enabled;
    QRLabel59.Enabled := QRLabel21.Enabled;
    QRLabel60.Enabled := QRLabel15.Enabled;
  end;

  QRLabel43.Enabled := dmOdjava.tblRacuni['TIP_PLACILO_ID']=0; //(Recepcija_prm='PALACE')AND(SIT_str='KN')AND(dmOdjava.tblRacuni['TIP_PLACILO_ID']=1);
  QRLabel44.Enabled := dmOdjava.tblRacuni['TIP_PLACILO_ID']=0; //(Recepcija_prm='PALACE')AND(SIT_str='KN')AND(dmOdjava.tblRacuni['TIP_PLACILO_ID']=1);
  QRLabel45.Enabled := dmOdjava.tblRacuni['TIP_PLACILO_ID']=0; //(Recepcija_prm='PALACE')AND(SIT_str='KN')AND(dmOdjava.tblRacuni['TIP_PLACILO_ID']=1);
//  QRLabel53.Enabled := (Recepcija_prm='PALACE')AND(SIT_str='KN')AND(dmOdjava.tblRacuni['TIP_PLACILO_ID']=1);
  QRShape11.Enabled := dmOdjava.tblRacuni['TIP_PLACILO_ID']=0; //(Recepcija_prm='PALACE')AND(SIT_str='KN')AND(dmOdjava.tblRacuni['TIP_PLACILO_ID']=1);

  S := PostaviTUJI(dmOdjava.tblRacuniJEZIK_SK.AsInteger, 32, OK);
  if OK then QRLabel43.Caption := S;
  S := PostaviTUJI(dmOdjava.tblRacuniJEZIK_SK.AsInteger, 33, OK);
  if OK then QRLabel44.Caption := S;
  S := PostaviTUJI(dmOdjava.tblRacuniJEZIK_SK.AsInteger, 34, OK);
  if OK then QRLabel45.Caption := S;


  QRLabel92.Enabled := QRLabel43.Enabled;
  QRLabel93.Enabled := QRLabel44.Enabled;
  QRLabel94.Enabled := QRLabel53.Enabled;
  QRLabel95.Enabled := QRLabel45.Enabled;
  QRShape14.Enabled := QRShape11.Enabled;

  QRLabel92.Caption := QRLabel43.Caption;
  QRLabel93.Caption := QRLabel44.Caption;
  QRLabel94.Caption := QRLabel53.Caption;
  QRLabel95.Caption := QRLabel45.Caption;


  QRLabel46.Enabled := (R_D=1) AND DobavnicaJeFakt_prm AND (Recepcija_prm='PALACE')AND(SIT_str='KN')AND(dmOdjava.tblRacuni['TIP_PLACILO_ID']=1);
  QRLabel47.Enabled := (R_D=1) AND DobavnicaJeFakt_prm AND (Recepcija_prm='PALACE')AND(SIT_str='KN')AND(dmOdjava.tblRacuni['TIP_PLACILO_ID']=1);
  Podpisnik.Enabled := (R_D=1) AND DobavnicaJeFakt_prm AND (Recepcija_prm='PALACE')AND(SIT_str='KN')AND(dmOdjava.tblRacuni['TIP_PLACILO_ID']=1);

  S := PostaviTUJI(dmOdjava.tblRacuniJEZIK_SK.AsInteger, 30, OK);
  if OK then QRLabel46.Caption := S;
  S := PostaviTUJI(dmOdjava.tblRacuniJEZIK_SK.AsInteger, 12, OK);
  if OK then QRLabel47.Caption := S;

  Podpisnik.Caption := Podpisnik_prm;

  if (R_D=1) AND DobavnicaJeFakt_prm AND (dmOdjava.tblRacuni['TIP_PLACILO_ID']=1) then begin
    NogaRacuna.Height := 192;
    QRLabel48.Enabled := true;
    QRLabel49.Enabled := true;
    QRLabel50.Enabled := true;
    QRLabel51.Enabled := true;
    S := PostaviTUJI(dmOdjava.tblRacuniJEZIK_SK.AsInteger, 31, OK);
    if OK then QRLabel48.Caption := S;

    if dmOdjava.DeviznaCena then begin
      if TujaAgencija then begin
        QRLabel49.Caption := Banka2_prm;
        QRLabel50.Caption := Banka2TRR_prm;
        QRLabel51.Caption := Banka2IBAN_prm;
      end
      else begin
        QRLabel49.Caption := Banka3_prm;
        QRLabel50.Caption := Banka3TRR_prm;
        QRLabel51.Caption := Banka3IBAN_prm;
      end;
    end
    else begin
      QRLabel49.Caption := Banka1_prm;
      QRLabel50.Caption := Banka1TRR_prm;
      QRLabel51.Caption := Banka1IBAN_prm;
    end;
  end
  else begin
    if Recepcija_prm = 'KRKA_ZDR' then
      NogaRacuna.Height := 105
    else
      NogaRacuna.Height := 125;

    QRLabel48.Enabled := false;
    QRLabel49.Enabled := false;
    QRLabel50.Enabled := false;
    QRLabel51.Enabled := false;
  end;
end;


procedure TQRListFormIT.PostaviStevGostovInSob;

  procedure PostaviSobe;
  const
    MaxSob = 4;
  var
    I : integer;
  begin
    lblStevilkeSob.Caption := Stev_OznakaSobe(dmOdjava.tblRacuniOBRAT_ID.AsInteger,dmOdjava.tblRacuniPROSTOR_ID.AsInteger);

    try
      dmSQL.Query(KonvertSQL.Prevedi_SQL(
                  'select distinct PROSTOR_ID from ('+
                  'select PREMESTITEV.PROSTOR_ID '+
                  'from RACUN_PRIJAVE,PREMESTITEV '+
                  'where RACUN_PRIJAVE.PRIJAVA_ID=PREMESTITEV.PRIJAVA_ID and '+
                        'PREMESTITEV.STATUS='+#39+'A'+#39+' and '+
                        'PREMESTITEV.VRSTA_STORITVE=3 and '+
                        'RACUN_PRIJAVE.RACUN_ID='+IntToStr(dmOdjava.tblRacuni['RACUN_ID'])+' and '+
                        'RACUN_PRIJAVE.STATUS<>3 '+
                  'union '+
                  'select PREMESTITEV.PROSTOR_ID '+
                  'from RACUNI,PREMESTITEV '+
                  'where RACUNI.PRIJAVA_ID=PREMESTITEV.PRIJAVA_ID and '+
                        'PREMESTITEV.STATUS='+#39+'A'+#39+' and '+
                        'PREMESTITEV.VRSTA_STORITVE=3 and '+
                        'RACUNI.RACUN_ID='+IntToStr(dmOdjava.tblRacuni['RACUN_ID'])+
                  ') Tabela'), 'dbRecepc');

      I := 0;
      lblStevilkeSob.Caption := '';

      while (not dmSQL.SQL.Eof) AND (I<=MaxSob) do begin
        if I>0 then
          lblStevilkeSob.Caption := lblStevilkeSob.Caption + ',';
        Inc(I);
        lblStevilkeSob.Caption := lblStevilkeSob.Caption +
                                  Stev_OznakaSobe(dmOdjava.tblRacuniOBRAT_ID.AsInteger,dmSQL.SQL.FieldByName('PROSTOR_ID').AsInteger);

        dmSQL.SQL.Next;
      end;
    except
    end;

    if (I>MaxSob) OR (I=1) then
      lblStevilkeSob.Caption := Stev_OznakaSobe(dmOdjava.tblRacuniOBRAT_ID.AsInteger,dmOdjava.tblRacuniPROSTOR_ID.AsInteger);

    QRLabel108.Caption := lblStevilkeSob.Caption;
    lblStevilkeSobF.Caption := lblStevilkeSob.Caption;
    lblStevilkeSobH.Caption := lblStevilkeSob.Caption;
  end;

  procedure PostaviGoste;
  var
    StevGostov : Integer;
  begin
    StevGostov := 0;

    try
      dmSQL.Query('select count(prijava_id) as gostov from RACUN_PRIJAVE ' +
                  'where RACUN_ID = ' + IntToStr(dmOdjava.tblRacuni['RACUN_ID']) +
                  ' and STATUS<>3', 'dbRecepc');

      if (not dmSQL.SQL.Eof) AND
         (dmSQL.SQL.FieldByName('GOSTOV').AsInteger <> 0) then
        StevGostov := dmSQL.SQL.FieldByName('GOSTOV').AsInteger;
    except
    end;

    if (StevGostov <> 0) then begin
      lblStGostov.Caption := IntToStr(StevGostov+1);
      lblGostov.Enabled := true;
      lblStGostov.Enabled := true;
    end
    else begin
      lblGostov.Enabled := false;
      lblStGostov.Enabled := false;
    end;

    lblStGostovH.Caption := lblStGostov.Caption;
    lblGostovH.Enabled := lblGostov.Enabled;
    lblStGostovH.Enabled := lblStGostov.Enabled;
  end;

begin
  PostaviSobe;

  if (Recepcija_prm <> 'TERME_MB') AND (Recepcija_prm <> 'BLED_GHT') AND (Recepcija_prm <> 'PALACE') then
    PostaviGoste;
end;

procedure TQRListFormIT.PostaviStoritve;
var
  SkrijPaket : boolean;
begin
  with dmOdjava do begin
    sqlRacuni_storitve.Close;
    sqlRacuni_storitve.SQL.Clear;


    SkrijPaket := SkrijPaket_prm;
    if RacunDZ_prm AND NetoIzpis_prm AND SkrijPaket_prm AND (tblRacuni['TIP_PLACILO_ID']<>Null) AND (tblRacuniDAVCNAST.AsString<>'') then
      SkrijPaket := false;

    if AnalitRacun_prm then begin    { analitièna oblika storitev - po dnevih }

      if Recepcija_prm = 'BLED_GHT' then begin
        if JeStorno then begin
          if Koncni then
            sqlRacuni_storitve.SQL.Add(KonvertSQL.Prevedi_SQL(
            '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,1.0 as CENIK_AI,RACUN_STORITVE.VEZA_ID,'+
                    'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,SYSDATE as DATUM,'+
                    'sum(RACUN_STORITVE.KOLICINA) as Kolicina, '+
                    'sum(RACUN_STORITVE.VREDNOST_POPUSTA) as VredPopusta, '+
                    'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Znesek, '+
                    'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_VLT) as ZnesekVLT '+
             'from RACUN_STORITVE,STORITEV '+
             'where RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE(+) and '+
                   'RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID(+) and '+
                   'RACUN_STORITVE.STATUS=3 and '+
                   'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) + ' and '+
                   'RACUN_STORITVE.VRSTA_STORITVE in (3,4)' +
             ' group by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,'+
                      'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,RACUN_STORITVE.CENA_SIT) '+
            'union all ' +
            '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,1.0 as CENIK_AI,RACUN_STORITVE.VEZA_ID,'+
                    'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,SYSDATE as DATUM,'+
                    'sum(RACUN_STORITVE.KOLICINA) as Kolicina, '+
                    'sum(RACUN_STORITVE.VREDNOST_POPUSTA) as VredPopusta, '+
                    'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Znesek, '+
                    'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_VLT) as ZnesekVLT '+
             'from RACUN_STORITVE,STORITEV '+
             'where RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE(+) and '+
                   'RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID(+) and '+
                   'RACUN_STORITVE.STATUS=3 and '+
                   'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) + ' and '+
                   'RACUN_STORITVE.VRSTA_STORITVE BETWEEN 5 AND 7' +
             ' group by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,'+
                      'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC) '+
            'union all ' +
            '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.CENIK_AI,RACUN_STORITVE.VEZA_ID,'+
                    'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,RACUN_STORITVE.DATUM as DATUM,'+
                    'RACUN_STORITVE.KOLICINA as Kolicina, '+
                    'RACUN_STORITVE.VREDNOST_POPUSTA as VredPopusta, '+
                    'RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT as Znesek, '+
                    'RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_VLT as ZnesekVLT '+
             'from RACUN_STORITVE,STORITEV '+
             'where RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE(+) and '+
                   'RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID(+) and '+
                   'RACUN_STORITVE.STATUS=3 and '+
                   'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) + ' and '+
                   'RACUN_STORITVE.VRSTA_STORITVE>=8)'))
          else
            sqlRacuni_storitve.SQL.Add(KonvertSQL.Prevedi_SQL(
            '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,1.0 as CENIK_AI,RACUN_STORITVE.VEZA_ID,'+
                    'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,SYSDATE as DATUM,'+
                    'sum(RACUN_STORITVE.KOLICINA) as Kolicina, '+
                    'sum(RACUN_STORITVE.VREDNOST_POPUSTA) as VredPopusta, '+
                    'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Znesek, '+
                    'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_VLT) as ZnesekVLT '+
             'from RACUN_STORITVE,STORITEV '+
             'where RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE(+) and '+
                   'RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID(+) and '+
                   'RACUN_STORITVE.STATUS=3 and '+
                   'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) + ' and '+
                   'RACUN_STORITVE.RACUN_ZAP=' + IntToStr(tblRacuni['RACUN_ZAP']) + ' and '+
                   'RACUN_STORITVE.VRSTA_STORITVE in (3,4)' +
             ' group by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,'+
                      'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,RACUN_STORITVE.CENA_SIT) '+
            'union all ' +
            '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,1.0 as CENIK_AI,RACUN_STORITVE.VEZA_ID,'+
                    'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,SYSDATE as DATUM,'+
                    'sum(RACUN_STORITVE.KOLICINA) as Kolicina, '+
                    'sum(RACUN_STORITVE.VREDNOST_POPUSTA) as VredPopusta, '+
                    'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Znesek, '+
                    'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_VLT) as ZnesekVLT '+
             'from RACUN_STORITVE,STORITEV '+
             'where RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE(+) and '+
                   'RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID(+) and '+
                   'RACUN_STORITVE.STATUS=3 and '+
                   'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) + ' and '+
                   'RACUN_STORITVE.RACUN_ZAP=' + IntToStr(tblRacuni['RACUN_ZAP']) + ' and '+
                   'RACUN_STORITVE.VRSTA_STORITVE BETWEEN 5 AND 7' +
             ' group by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,'+
                      'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC) '+
            'union all ' +
            '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.CENIK_AI,RACUN_STORITVE.VEZA_ID,'+
                    'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,RACUN_STORITVE.DATUM as DATUM,'+
                    'RACUN_STORITVE.KOLICINA as Kolicina, '+
                    'RACUN_STORITVE.VREDNOST_POPUSTA as VredPopusta, '+
                    'RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT as Znesek, '+
                    'RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_VLT as ZnesekVLT '+
             'from RACUN_STORITVE,STORITEV '+
             'where RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE(+) and '+
                   'RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID(+) and '+
                   'RACUN_STORITVE.STATUS=3 and '+
                   'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) + ' and '+
                   'RACUN_STORITVE.RACUN_ZAP=' + IntToStr(tblRacuni['RACUN_ZAP']) + ' and '+
                   'RACUN_STORITVE.VRSTA_STORITVE>=8)'));
        end
        else begin
          if Koncni then
            sqlRacuni_storitve.SQL.Add(KonvertSQL.Prevedi_SQL(
            '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,1.0 as CENIK_AI,RACUN_STORITVE.VEZA_ID,'+
                    'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,SYSDATE as DATUM,'+
                    'sum(RACUN_STORITVE.KOLICINA) as Kolicina, '+
                    'sum(RACUN_STORITVE.VREDNOST_POPUSTA) as VredPopusta, '+
                    'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Znesek, '+
                    'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_VLT) as ZnesekVLT '+
             'from RACUN_STORITVE,STORITEV '+
             'where RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE(+) and '+
                   'RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID(+) and '+
                   'RACUN_STORITVE.STATUS<>3 and '+
                   'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) + ' and '+
                   'RACUN_STORITVE.VRSTA_STORITVE in (3,4)' +
             ' group by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,'+
                      'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,RACUN_STORITVE.CENA_SIT) '+
            'union all ' +
            '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,1.0 as CENIK_AI,RACUN_STORITVE.VEZA_ID,'+
                    'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,SYSDATE as DATUM,'+
                    'sum(RACUN_STORITVE.KOLICINA) as Kolicina, '+
                    'sum(RACUN_STORITVE.VREDNOST_POPUSTA) as VredPopusta, '+
                    'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Znesek, '+
                    'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_VLT) as ZnesekVLT '+
             'from RACUN_STORITVE,STORITEV '+
             'where RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE(+) and '+
                   'RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID(+) and '+
                   'RACUN_STORITVE.STATUS<>3 and '+
                   'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) + ' and '+
                   'RACUN_STORITVE.VRSTA_STORITVE BETWEEN 5 AND 7' +
             ' group by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,'+
                      'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC) '+
            'union all ' +
            '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.CENIK_AI,RACUN_STORITVE.VEZA_ID,'+
                    'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,RACUN_STORITVE.DATUM as DATUM,'+
                    'RACUN_STORITVE.KOLICINA as Kolicina, '+
                    'RACUN_STORITVE.VREDNOST_POPUSTA as VredPopusta, '+
                    'RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT as Znesek, '+
                    'RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_VLT as ZnesekVLT '+
             'from RACUN_STORITVE,STORITEV '+
             'where RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE(+) and '+
                   'RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID(+) and '+
                   'RACUN_STORITVE.STATUS<>3 and '+
                   'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) + ' and '+
                   'RACUN_STORITVE.VRSTA_STORITVE>=8)'))
             {' order by RACUN_STORITVE.DATUM, RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID)'))}
          else
            sqlRacuni_storitve.SQL.Add(KonvertSQL.Prevedi_SQL(
            '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,1.0 as CENIK_AI,RACUN_STORITVE.VEZA_ID,'+
                    'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,SYSDATE as DATUM,'+
                    'sum(RACUN_STORITVE.KOLICINA) as Kolicina, '+
                    'sum(RACUN_STORITVE.VREDNOST_POPUSTA) as VredPopusta, '+
                    'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Znesek, '+
                    'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_VLT) as ZnesekVLT '+
             'from RACUN_STORITVE,STORITEV '+
             'where RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE(+) and '+
                   'RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID(+) and '+
                   'RACUN_STORITVE.STATUS<>3 and '+
                   'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) + ' and '+
                   'RACUN_STORITVE.RACUN_ZAP=' + IntToStr(tblRacuni['RACUN_ZAP']) + ' and '+
                   'RACUN_STORITVE.VRSTA_STORITVE in (3,4)' +
             ' group by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,'+
                      'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,RACUN_STORITVE.CENA_SIT) '+
            'union all ' +
            '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,1.0 as CENIK_AI,RACUN_STORITVE.VEZA_ID,'+
                    'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,SYSDATE as DATUM,'+
                    'sum(RACUN_STORITVE.KOLICINA) as Kolicina, '+
                    'sum(RACUN_STORITVE.VREDNOST_POPUSTA) as VredPopusta, '+
                    'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Znesek, '+
                    'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_VLT) as ZnesekVLT '+
             'from RACUN_STORITVE,STORITEV '+
             'where RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE(+) and '+
                   'RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID(+) and '+
                   'RACUN_STORITVE.STATUS<>3 and '+
                   'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) + ' and '+
                   'RACUN_STORITVE.RACUN_ZAP=' + IntToStr(tblRacuni['RACUN_ZAP']) + ' and '+
                   'RACUN_STORITVE.VRSTA_STORITVE BETWEEN 5 AND 7' +
             ' group by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,'+
                      'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC) '+
            'union all ' +
            '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.CENIK_AI,RACUN_STORITVE.VEZA_ID,'+
                    'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,RACUN_STORITVE.DATUM as DATUM,'+
                    'RACUN_STORITVE.KOLICINA as Kolicina, '+
                    'RACUN_STORITVE.VREDNOST_POPUSTA as VredPopusta, '+
                    'RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT as Znesek, '+
                    'RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_VLT as ZnesekVLT '+
             'from RACUN_STORITVE,STORITEV '+
             'where RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE(+) and '+
                   'RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID(+) and '+
                   'RACUN_STORITVE.STATUS<>3 and '+
                   'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) + ' and '+
                   'RACUN_STORITVE.RACUN_ZAP=' + IntToStr(tblRacuni['RACUN_ZAP']) + ' and '+
                   'RACUN_STORITVE.VRSTA_STORITVE>=8)'));
        end;
      end  {----  BLED_GHT -----}

      else begin
        if JeStorno then begin
          if Koncni then
            sqlRacuni_storitve.SQL.Add(KonvertSQL.Prevedi_SQL(
            '(select RACUN_STORITVE.DATUM,RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,1.0 as CENIK_AI,RACUN_STORITVE.VEZA_ID,'+
                    'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,'+
                    'sum(RACUN_STORITVE.KOLICINA) as Kolicina, '+
                    'sum(RACUN_STORITVE.VREDNOST_POPUSTA) as VredPopusta, '+
                    'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Znesek, '+
                    'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_VLT) as ZnesekVLT '+
             'from RACUN_STORITVE,STORITEV '+
             'where RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE(+) and '+
                   'RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID(+) and '+
                   'RACUN_STORITVE.STATUS=3 and '+
                   'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) + ' and '+
                   'RACUN_STORITVE.VRSTA_STORITVE in (3,4)' +
             ' group by RACUN_STORITVE.DATUM,RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,'+
                      'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,RACUN_STORITVE.CENA_SIT) '+
            'union ' +
            '(select RACUN_STORITVE.DATUM,RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,1.0 as CENIK_AI,RACUN_STORITVE.VEZA_ID,'+
                    'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,'+
                    'sum(RACUN_STORITVE.KOLICINA) as Kolicina, '+
                    'sum(RACUN_STORITVE.VREDNOST_POPUSTA) as VredPopusta, '+
                    'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Znesek, '+
                    'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_VLT) as ZnesekVLT '+
             'from RACUN_STORITVE,STORITEV '+
             'where RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE(+) and '+
                   'RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID(+) and '+
                   'RACUN_STORITVE.STATUS=3 and '+
                   'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) + ' and '+
                   'RACUN_STORITVE.VRSTA_STORITVE>4' +
             ' group by RACUN_STORITVE.DATUM,RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,'+
                      'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC)'))
          else
            sqlRacuni_storitve.SQL.Add(KonvertSQL.Prevedi_SQL(
            '(select RACUN_STORITVE.DATUM,RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,1.0 as CENIK_AI,RACUN_STORITVE.VEZA_ID,'+
                    'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,'+
                    'sum(RACUN_STORITVE.KOLICINA) as Kolicina, '+
                    'sum(RACUN_STORITVE.VREDNOST_POPUSTA) as VredPopusta, '+
                    'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Znesek, '+
                    'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_VLT) as ZnesekVLT '+
             'from RACUN_STORITVE,STORITEV '+
             'where RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE(+) and '+
                   'RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID(+) and '+
                   'RACUN_STORITVE.STATUS=3 and '+
                   'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) + ' and '+
                   'RACUN_STORITVE.RACUN_ZAP=' + IntToStr(tblRacuni['RACUN_ZAP']) + ' and '+
                   'RACUN_STORITVE.VRSTA_STORITVE in (3,4)' +
             ' group by RACUN_STORITVE.DATUM,RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,'+
                      'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,RACUN_STORITVE.CENA_SIT) '+
            'union ' +
            '(select RACUN_STORITVE.DATUM,RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,1.0 as CENIK_AI,RACUN_STORITVE.VEZA_ID,'+
                    'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,'+
                    'sum(RACUN_STORITVE.KOLICINA) as Kolicina, '+
                    'sum(RACUN_STORITVE.VREDNOST_POPUSTA) as VredPopusta, '+
                    'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Znesek, '+
                    'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_VLT) as ZnesekVLT '+
             'from RACUN_STORITVE,STORITEV '+
             'where RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE(+) and '+
                   'RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID(+) and '+
                   'RACUN_STORITVE.STATUS=3 and '+
                   'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) + ' and '+
                   'RACUN_STORITVE.RACUN_ZAP=' + IntToStr(tblRacuni['RACUN_ZAP']) + ' and '+
                   'RACUN_STORITVE.VRSTA_STORITVE>4' +
             ' group by RACUN_STORITVE.DATUM,RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,'+
                      'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC)'));
        end
        else begin
          if Koncni then
            sqlRacuni_storitve.SQL.Add(KonvertSQL.Prevedi_SQL(
            '(select RACUN_STORITVE.DATUM,RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,1.0 as CENIK_AI,RACUN_STORITVE.VEZA_ID,'+
                    'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,'+
                    'sum(RACUN_STORITVE.KOLICINA) as Kolicina, '+
                    'sum(RACUN_STORITVE.VREDNOST_POPUSTA) as VredPopusta, '+
                    'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Znesek, '+
                    'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_VLT) as ZnesekVLT '+
             'from RACUN_STORITVE,STORITEV '+
             'where RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE(+) and '+
                   'RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID(+) and '+
                   'RACUN_STORITVE.STATUS<>3 and '+
                   'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) + ' and '+
                   'RACUN_STORITVE.VRSTA_STORITVE in (3,4)' +
             ' group by RACUN_STORITVE.DATUM,RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,'+
                      'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,RACUN_STORITVE.CENA_SIT) '+
            'union ' +
            '(select RACUN_STORITVE.DATUM,RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,1.0 as CENIK_AI,RACUN_STORITVE.VEZA_ID,'+
                    'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,'+
                    'sum(RACUN_STORITVE.KOLICINA) as Kolicina, '+
                    'sum(RACUN_STORITVE.VREDNOST_POPUSTA) as VredPopusta, '+
                    'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Znesek, '+
                    'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_VLT) as ZnesekVLT '+
             'from RACUN_STORITVE,STORITEV '+
             'where RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE(+) and '+
                   'RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID(+) and '+
                   'RACUN_STORITVE.STATUS<>3 and '+
                   'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) + ' and '+
                   'RACUN_STORITVE.VRSTA_STORITVE>4' +
             ' group by RACUN_STORITVE.DATUM,RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,'+
                      'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC)'))
          else
            sqlRacuni_storitve.SQL.Add(KonvertSQL.Prevedi_SQL(
            '(select RACUN_STORITVE.DATUM,RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,1.0 as CENIK_AI,RACUN_STORITVE.VEZA_ID,'+
                    'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,'+
                    'sum(RACUN_STORITVE.KOLICINA) as Kolicina, '+
                    'sum(RACUN_STORITVE.VREDNOST_POPUSTA) as VredPopusta, '+
                    'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Znesek, '+
                    'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_VLT) as ZnesekVLT '+
             'from RACUN_STORITVE,STORITEV '+
             'where RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE(+) and '+
                   'RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID(+) and '+
                   'RACUN_STORITVE.STATUS<>3 and '+
                   'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) + ' and '+
                   'RACUN_STORITVE.RACUN_ZAP=' + IntToStr(tblRacuni['RACUN_ZAP']) + ' and '+
                   'RACUN_STORITVE.VRSTA_STORITVE in (3,4)' +
             ' group by RACUN_STORITVE.DATUM,RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,'+
                      'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,RACUN_STORITVE.CENA_SIT) '+
            'union ' +
            '(select RACUN_STORITVE.DATUM,RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,1.0 as CENIK_AI,RACUN_STORITVE.VEZA_ID,'+
                    'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,'+
                    'sum(RACUN_STORITVE.KOLICINA) as Kolicina, '+
                    'sum(RACUN_STORITVE.VREDNOST_POPUSTA) as VredPopusta, '+
                    'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Znesek, '+
                    'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_VLT) as ZnesekVLT '+
             'from RACUN_STORITVE,STORITEV '+
             'where RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE(+) and '+
                   'RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID(+) and '+
                   'RACUN_STORITVE.STATUS<>3 and '+
                   'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) + ' and '+
                   'RACUN_STORITVE.RACUN_ZAP=' + IntToStr(tblRacuni['RACUN_ZAP']) + ' and '+
                   'RACUN_STORITVE.VRSTA_STORITVE>4' +
             ' group by RACUN_STORITVE.DATUM,RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,'+
                      'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC)'));
        end;
      end;
    end

    else if Recepcija_prm = 'ZDR_DOM' then begin { Rogaška - TT posebej na dnu racuna }
      if JeStorno then begin
        if Koncni then
          sqlRacuni_storitve.SQL.Add(KonvertSQL.Prevedi_SQL(
          '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,1.0 as CENIK_AI,RACUN_STORITVE.VEZA_ID,'+
                  'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,SYSDATE as DATUM,'+
                  'sum(RACUN_STORITVE.KOLICINA) as Kolicina, '+
                  'sum(RACUN_STORITVE.VREDNOST_POPUSTA) as VredPopusta, '+
                  'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Znesek, '+
                  'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_VLT) as ZnesekVLT '+
           'from RACUN_STORITVE,STORITEV '+
           'where RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE(+) and '+
                 'RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID(+) and '+
                 'RACUN_STORITVE.STATUS=3 and '+
                 'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) + ' and '+
                 'RACUN_STORITVE.VRSTA_STORITVE=3' +
           ' group by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,'+
                    'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,RACUN_STORITVE.CENA_SIT) '+
          'union ' +
          '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,1.0 as CENIK_AI,RACUN_STORITVE.VEZA_ID,'+
                  'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,SYSDATE as DATUM,'+
                  'sum(RACUN_STORITVE.KOLICINA) as Kolicina, '+
                  'sum(RACUN_STORITVE.VREDNOST_POPUSTA) as VredPopusta, '+
                  'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Znesek, '+
                  'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_VLT) as ZnesekVLT '+
           'from RACUN_STORITVE,STORITEV,TARIFA '+
           'where RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE(+) and '+
                 'RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID(+) and '+
	         'RACUN_STORITVE.TARIFA_ID=TARIFA.TARIFA_ID(+) and '+
	         'TARIFA.TARIFA_ID<>' + IntToStr(TarifaTakse_prm) + ' and '+
                 'RACUN_STORITVE.STATUS=3 and '+
                 'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) + ' and '+
                 'RACUN_STORITVE.VRSTA_STORITVE<>3' +
           ' group by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,'+
                    'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC)'))
        else
          sqlRacuni_storitve.SQL.Add(KonvertSQL.Prevedi_SQL(
          '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,1.0 as CENIK_AI,RACUN_STORITVE.VEZA_ID,'+
                  'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,SYSDATE as DATUM,'+
                  'sum(RACUN_STORITVE.KOLICINA) as Kolicina, '+
                  'sum(RACUN_STORITVE.VREDNOST_POPUSTA) as VredPopusta, '+
                  'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Znesek, '+
                  'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_VLT) as ZnesekVLT '+
           'from RACUN_STORITVE,STORITEV '+
           'where RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE(+) and '+
                 'RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID(+) and '+
                 'RACUN_STORITVE.STATUS=3 and '+
                 'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) + ' and '+
                 'RACUN_STORITVE.RACUN_ZAP=' + IntToStr(tblRacuni['RACUN_ZAP']) + ' and '+
                 'RACUN_STORITVE.VRSTA_STORITVE=3' +
           ' group by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,'+
                    'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,RACUN_STORITVE.CENA_SIT) '+
          'union ' +
          '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,1.0 as CENIK_AI,RACUN_STORITVE.VEZA_ID,'+
                  'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,SYSDATE as DATUM,'+
                  'sum(RACUN_STORITVE.KOLICINA) as Kolicina, '+
                  'sum(RACUN_STORITVE.VREDNOST_POPUSTA) as VredPopusta, '+
                  'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Znesek, '+
                  'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_VLT) as ZnesekVLT '+
           'from RACUN_STORITVE,STORITEV,TARIFA '+
           'where RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE(+) and '+
                 'RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID(+) and '+
	         'RACUN_STORITVE.TARIFA_ID=TARIFA.TARIFA_ID(+) and '+
	         'TARIFA.TARIFA_ID<>' + IntToStr(TarifaTakse_prm) + ' and '+
                 'RACUN_STORITVE.STATUS=3 and '+
                 'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) + ' and '+
                 'RACUN_STORITVE.RACUN_ZAP=' + IntToStr(tblRacuni['RACUN_ZAP']) + ' and '+
                 'RACUN_STORITVE.VRSTA_STORITVE<>3' +
           ' group by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,'+
                    'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC)'));
      end
      else begin
        if Koncni then
          sqlRacuni_storitve.SQL.Add(KonvertSQL.Prevedi_SQL(
          '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,1.0 as CENIK_AI,RACUN_STORITVE.VEZA_ID,'+
                  'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,SYSDATE as DATUM,'+
                  'sum(RACUN_STORITVE.KOLICINA) as Kolicina, '+
                  'sum(RACUN_STORITVE.VREDNOST_POPUSTA) as VredPopusta, '+
                  'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Znesek, '+
                  'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_VLT) as ZnesekVLT '+
           'from RACUN_STORITVE,STORITEV '+
           'where RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE(+) and '+
                 'RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID(+) and '+
                 'RACUN_STORITVE.STATUS<>3 and '+
                 'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) + ' and '+
                 'RACUN_STORITVE.VRSTA_STORITVE=3' +
           ' group by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,'+
                    'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,RACUN_STORITVE.CENA_SIT) '+
          'union ' +
          '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,1.0 as CENIK_AI,RACUN_STORITVE.VEZA_ID,'+
                  'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,SYSDATE as DATUM,'+
                  'sum(RACUN_STORITVE.KOLICINA) as Kolicina, '+
                  'sum(RACUN_STORITVE.VREDNOST_POPUSTA) as VredPopusta, '+
                  'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Znesek, '+
                  'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_VLT) as ZnesekVLT '+
           'from RACUN_STORITVE,STORITEV,TARIFA '+
           'where RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE(+) and '+
                 'RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID(+) and '+
	         'RACUN_STORITVE.TARIFA_ID=TARIFA.TARIFA_ID(+) and '+
	         'TARIFA.TARIFA_ID<>' + IntToStr(TarifaTakse_prm) + ' and '+
                 'RACUN_STORITVE.STATUS<>3 and '+
                 'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) + ' and '+
                 'RACUN_STORITVE.VRSTA_STORITVE<>3' +
           ' group by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,'+
                    'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC)'))
        else
          sqlRacuni_storitve.SQL.Add(KonvertSQL.Prevedi_SQL(
          '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,1.0 as CENIK_AI,RACUN_STORITVE.VEZA_ID,'+
                  'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,SYSDATE as DATUM,'+
                  'sum(RACUN_STORITVE.KOLICINA) as Kolicina, '+
                  'sum(RACUN_STORITVE.VREDNOST_POPUSTA) as VredPopusta, '+
                  'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Znesek, '+
                  'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_VLT) as ZnesekVLT '+
           'from RACUN_STORITVE,STORITEV '+
           'where RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE(+) and '+
                 'RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID(+) and '+
                 'RACUN_STORITVE.STATUS<>3 and '+
                 'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) + ' and '+
                 'RACUN_STORITVE.RACUN_ZAP=' + IntToStr(tblRacuni['RACUN_ZAP']) + ' and '+
                 'RACUN_STORITVE.VRSTA_STORITVE=3' +
           ' group by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,'+
                    'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,RACUN_STORITVE.CENA_SIT) '+
          'union ' +
          '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,1.0 as CENIK_AI,RACUN_STORITVE.VEZA_ID,'+
                  'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,SYSDATE as DATUM,'+
                  'sum(RACUN_STORITVE.KOLICINA) as Kolicina, '+
                  'sum(RACUN_STORITVE.VREDNOST_POPUSTA) as VredPopusta, '+
                  'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Znesek, '+
                  'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_VLT) as ZnesekVLT '+
           'from RACUN_STORITVE,STORITEV,TARIFA '+
           'where RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE(+) and '+
                 'RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID(+) and '+
	         'RACUN_STORITVE.TARIFA_ID=TARIFA.TARIFA_ID(+) and '+
	         'TARIFA.TARIFA_ID<>' + IntToStr(TarifaTakse_prm) + ' and '+
                 'RACUN_STORITVE.STATUS<>3 and '+
                 'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) + ' and '+
                 'RACUN_STORITVE.RACUN_ZAP=' + IntToStr(tblRacuni['RACUN_ZAP']) + ' and '+
                 'RACUN_STORITVE.VRSTA_STORITVE<>3' +
           ' group by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,'+
                    'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC)'));
      end;
    end

    else if SkrijPaket then begin  { sestavljanje paketnih storite }
      if JeStorno then begin
        if Koncni then
          sqlRacuni_storitve.SQL.Add(KonvertSQL.Prevedi_SQL(
          '(select R.VRSTA_STORITVE,R.STORITEV_ID,1.0 as CENIK_AI,R.VEZA_ID, '+
                  'STORITEV.NAZIV,STORITEV.STS_AKT,R.DAVEK_PROC,SYSDATE as DATUM, '+
                  'sum(R.KOLICINA) as Kolicina, '+
                  'sum(R.VREDNOST_POPUSTA) as VredPopusta, '+
                  'sum(R.Znesek) as Znesek, '+
                  'sum(R.ZnesekVLT) as ZnesekVLT '+
           'from STORITEV, '+
                '(SELECT RACUN_STORITVE.VRSTA_STORITVE, '+
                        'RACUN_STORITVE.STORITEV_ID, '+
                        'RACUN_STORITVE.CENIK_AI,RACUN_STORITVE.VEZA_ID, '+
                        'RACUN_STORITVE.DAVEK_PROC, '+
                        'RACUN_STORITVE.KOLICINA, '+
                        'RACUN_STORITVE.CENA_SIT, '+
                        'RACUN_STORITVE.VREDNOST_POPUSTA, '+
                        '(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) + nvl(D.Znesek,0) as Znesek, '+
                        '(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_VLT) + nvl(D.ZnesekVLT,0) as ZnesekVLT '+
                 'FROM RACUN_STORITVE, '+
                      '(SELECT RACUN_STORITVE.CENIK_AI as POZICIJA, '+
                              'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Znesek, '+
                              'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_VLT) as ZnesekVLT '+
                       'FROM RACUN_STORITVE '+
                       'WHERE RACUN_STORITVE.STATUS=3 and '+
                             'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) + ' and '+
                             'nvl(RACUN_STORITVE.IZPIS_DANE,0)=1 and '+
                             'RACUN_STORITVE.VRSTA_STORITVE<>3 ' +
                       'GROUP BY RACUN_STORITVE.CENIK_AI) D '+
                 'WHERE RACUN_STORITVE.STATUS=3 and '+
                       'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) + ' and '+
                       'RACUN_STORITVE.VRSTA_STORITVE in (3,4) and '+
                       'RACUN_STORITVE.POZICIJA = D.POZICIJA(+) ) R '+
           'where R.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE(+) and '+
                 'R.STORITEV_ID=STORITEV.STORITEV_ID(+) '+
           ' group by R.VRSTA_STORITVE,R.STORITEV_ID,R.VEZA_ID,'+
                     'STORITEV.NAZIV,STORITEV.STS_AKT,R.DAVEK_PROC,R.CENA_SIT) '+
          'union ' +
          '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,1.0 as CENIK_AI,RACUN_STORITVE.VEZA_ID,'+
                  'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,SYSDATE as DATUM,'+
                  'sum(RACUN_STORITVE.KOLICINA) as Kolicina, '+
                  'sum(RACUN_STORITVE.VREDNOST_POPUSTA) as VredPopusta, '+
                  'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Znesek, '+
                  'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_VLT) as ZnesekVLT '+
           'from RACUN_STORITVE,STORITEV '+
           'where RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE(+) and '+
                 'RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID(+) and '+
                 'RACUN_STORITVE.STATUS=3 and '+
                 'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) + ' and '+
                 'nvl(RACUN_STORITVE.IZPIS_DANE,0)<>1 and '+
                 'RACUN_STORITVE.VRSTA_STORITVE>4 ' +
           ' group by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,'+
                    'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC)'))
        else
          sqlRacuni_storitve.SQL.Add(KonvertSQL.Prevedi_SQL(
          '(select R.VRSTA_STORITVE,R.STORITEV_ID,1.0 as CENIK_AI,R.VEZA_ID, '+
                  'STORITEV.NAZIV,STORITEV.STS_AKT,R.DAVEK_PROC,SYSDATE as DATUM, '+
                  'sum(R.KOLICINA) as Kolicina, '+
                  'sum(R.VREDNOST_POPUSTA) as VredPopusta, '+
                  'sum(R.Znesek) as Znesek, '+
                  'sum(R.ZnesekVLT) as ZnesekVLT '+
           'from STORITEV, '+
                '(SELECT RACUN_STORITVE.VRSTA_STORITVE, '+
                        'RACUN_STORITVE.STORITEV_ID, '+
                        'RACUN_STORITVE.CENIK_AI,RACUN_STORITVE.VEZA_ID, '+
                        'RACUN_STORITVE.DAVEK_PROC, '+
                        'RACUN_STORITVE.KOLICINA, '+
                        'RACUN_STORITVE.CENA_SIT, '+
                        'RACUN_STORITVE.VREDNOST_POPUSTA, '+
                        '(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) + nvl(D.Znesek,0) as Znesek, '+
                        '(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_VLT) + nvl(D.ZnesekVLT,0) as ZnesekVLT '+
                 'FROM RACUN_STORITVE, '+
                      '(SELECT RACUN_STORITVE.CENIK_AI as POZICIJA, '+
                              'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Znesek, '+
                              'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_VLT) as ZnesekVLT '+
                       'FROM RACUN_STORITVE '+
                       'WHERE RACUN_STORITVE.STATUS=3 and '+
                             'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) + ' and '+
                             'RACUN_STORITVE.RACUN_ZAP=' + IntToStr(tblRacuni['RACUN_ZAP']) + ' and '+
                             'nvl(RACUN_STORITVE.IZPIS_DANE,0)=1 and '+
                             'RACUN_STORITVE.VRSTA_STORITVE<>3 ' +
                       'GROUP BY RACUN_STORITVE.CENIK_AI) D '+
                 'WHERE RACUN_STORITVE.STATUS=3 and '+
                       'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) + ' and '+
                       'RACUN_STORITVE.RACUN_ZAP=' + IntToStr(tblRacuni['RACUN_ZAP']) + ' and '+
                       'RACUN_STORITVE.VRSTA_STORITVE in (3,4) and '+
                       'RACUN_STORITVE.POZICIJA = D.POZICIJA(+) ) R '+
           'where R.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE(+) and '+
                 'R.STORITEV_ID=STORITEV.STORITEV_ID(+) '+
           ' group by R.VRSTA_STORITVE,R.STORITEV_ID,R.VEZA_ID,'+
                     'STORITEV.NAZIV,STORITEV.STS_AKT,R.DAVEK_PROC,R.CENA_SIT) '+
          'union ' +
          '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,1.0 as CENIK_AI,RACUN_STORITVE.VEZA_ID,'+
                  'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,SYSDATE as DATUM,'+
                  'sum(RACUN_STORITVE.KOLICINA) as Kolicina, '+
                  'sum(RACUN_STORITVE.VREDNOST_POPUSTA) as VredPopusta, '+
                  'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Znesek, '+
                  'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_VLT) as ZnesekVLT '+
           'from RACUN_STORITVE,STORITEV '+
           'where RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE(+) and '+
                 'RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID(+) and '+
                 'RACUN_STORITVE.STATUS=3 and '+
                 'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) + ' and '+
                 'RACUN_STORITVE.RACUN_ZAP=' + IntToStr(tblRacuni['RACUN_ZAP']) + ' and '+
                 'nvl(RACUN_STORITVE.IZPIS_DANE,0)<>1 and '+
                 'RACUN_STORITVE.VRSTA_STORITVE>4 ' +
           ' group by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,'+
                    'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC)'));
      end
      else begin
        if Koncni then
          sqlRacuni_storitve.SQL.Add(KonvertSQL.Prevedi_SQL(
          '(select R.VRSTA_STORITVE,R.STORITEV_ID,1.0 as CENIK_AI,R.VEZA_ID, '+
                  'STORITEV.NAZIV,STORITEV.STS_AKT,R.DAVEK_PROC,SYSDATE as DATUM, '+
                  'sum(R.KOLICINA) as Kolicina, '+
                  'sum(R.VREDNOST_POPUSTA) as VredPopusta, '+
                  'sum(R.Znesek) as Znesek, '+
                  'sum(R.ZnesekVLT) as ZnesekVLT '+
           'from STORITEV, '+
                '(SELECT RACUN_STORITVE.VRSTA_STORITVE, '+
                        'RACUN_STORITVE.STORITEV_ID, '+
                        'RACUN_STORITVE.CENIK_AI,RACUN_STORITVE.VEZA_ID, '+
                        'RACUN_STORITVE.DAVEK_PROC, '+
                        'RACUN_STORITVE.KOLICINA, '+
                        'RACUN_STORITVE.CENA_SIT, '+
                        'RACUN_STORITVE.VREDNOST_POPUSTA, '+
                        '(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) + nvl(D.Znesek,0) as Znesek, '+
                        '(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_VLT) + nvl(D.ZnesekVLT,0) as ZnesekVLT '+
                 'FROM RACUN_STORITVE, '+
                      '(SELECT RACUN_STORITVE.CENIK_AI as POZICIJA, '+
                              'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Znesek, '+
                              'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_VLT) as ZnesekVLT '+
                       'FROM RACUN_STORITVE '+
                       'WHERE RACUN_STORITVE.STATUS<>3 and '+
                             'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) + ' and '+
                             'nvl(RACUN_STORITVE.IZPIS_DANE,0)=1 and '+
                             'RACUN_STORITVE.VRSTA_STORITVE<>3 ' +
                       'GROUP BY RACUN_STORITVE.CENIK_AI) D '+
                 'WHERE RACUN_STORITVE.STATUS<>3 and '+
                       'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) + ' and '+
                       'RACUN_STORITVE.VRSTA_STORITVE in (3,4) and '+
                       'RACUN_STORITVE.POZICIJA = D.POZICIJA(+) ) R '+
           'where R.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE(+) and '+
                 'R.STORITEV_ID=STORITEV.STORITEV_ID(+) '+
           ' group by R.VRSTA_STORITVE,R.STORITEV_ID,R.VEZA_ID,'+
                     'STORITEV.NAZIV,STORITEV.STS_AKT,R.DAVEK_PROC,R.CENA_SIT) '+
          'union ' +
          '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,1.0 as CENIK_AI,RACUN_STORITVE.VEZA_ID,'+
                  'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,SYSDATE as DATUM,'+
                  'sum(RACUN_STORITVE.KOLICINA) as Kolicina, '+
                  'sum(RACUN_STORITVE.VREDNOST_POPUSTA) as VredPopusta, '+
                  'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Znesek, '+
                  'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_VLT) as ZnesekVLT '+
           'from RACUN_STORITVE,STORITEV '+
           'where RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE(+) and '+
                 'RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID(+) and '+
                 'RACUN_STORITVE.STATUS<>3 and '+
                 'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) + ' and '+
                 'nvl(RACUN_STORITVE.IZPIS_DANE,0)<>1 and '+
                 'RACUN_STORITVE.VRSTA_STORITVE>4 '+
           ' group by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,'+
                    'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC)'))
        else
          sqlRacuni_storitve.SQL.Add(KonvertSQL.Prevedi_SQL(
          '(select R.VRSTA_STORITVE,R.STORITEV_ID,1.0 as CENIK_AI,R.VEZA_ID, '+
                  'STORITEV.NAZIV,STORITEV.STS_AKT,R.DAVEK_PROC,SYSDATE as DATUM, '+
                  'sum(R.KOLICINA) as Kolicina, '+
                  'sum(R.VREDNOST_POPUSTA) as VredPopusta, '+
                  'sum(R.Znesek) as Znesek, '+
                  'sum(R.ZnesekVLT) as ZnesekVLT '+
           'from STORITEV, '+
                '(SELECT RACUN_STORITVE.VRSTA_STORITVE, '+
                        'RACUN_STORITVE.STORITEV_ID, '+
                        'RACUN_STORITVE.CENIK_AI,RACUN_STORITVE.VEZA_ID, '+
                        'RACUN_STORITVE.DAVEK_PROC, '+
                        'RACUN_STORITVE.KOLICINA, '+
                        'RACUN_STORITVE.CENA_SIT, '+
                        'RACUN_STORITVE.VREDNOST_POPUSTA, '+
                        '(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) + nvl(D.Znesek,0) as Znesek, '+
                        '(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_VLT) + nvl(D.ZnesekVLT,0) as ZnesekVLT '+
                 'FROM RACUN_STORITVE, '+
                      '(SELECT RACUN_STORITVE.CENIK_AI as POZICIJA, '+
                              'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Znesek, '+
                              'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_VLT) as ZnesekVLT '+
                       'FROM RACUN_STORITVE '+
                       'WHERE RACUN_STORITVE.STATUS<>3 and '+
                             'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) + ' and '+
                             'RACUN_STORITVE.RACUN_ZAP=' + IntToStr(tblRacuni['RACUN_ZAP']) + ' and '+
                             'nvl(RACUN_STORITVE.IZPIS_DANE,0)=1 and '+
                             'RACUN_STORITVE.VRSTA_STORITVE<>3 '+
                       'GROUP BY RACUN_STORITVE.CENIK_AI) D '+
                 'WHERE RACUN_STORITVE.STATUS<>3 and '+
                       'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) + ' and '+
                       'RACUN_STORITVE.RACUN_ZAP=' + IntToStr(tblRacuni['RACUN_ZAP']) + ' and '+
                       'RACUN_STORITVE.VRSTA_STORITVE in (3,4) and '+
                       'RACUN_STORITVE.POZICIJA = D.POZICIJA(+) ) R '+
           'where R.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE(+) and '+
                 'R.STORITEV_ID=STORITEV.STORITEV_ID(+) '+
           ' group by R.VRSTA_STORITVE,R.STORITEV_ID,R.VEZA_ID,'+
                     'STORITEV.NAZIV,STORITEV.STS_AKT,R.DAVEK_PROC,R.CENA_SIT) '+
          'union ' +
          '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,1.0 as CENIK_AI,RACUN_STORITVE.VEZA_ID,'+
                  'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,SYSDATE as DATUM,'+
                  'sum(RACUN_STORITVE.KOLICINA) as Kolicina, '+
                  'sum(RACUN_STORITVE.VREDNOST_POPUSTA) as VredPopusta, '+
                  'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Znesek, '+
                  'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_VLT) as ZnesekVLT '+
           'from RACUN_STORITVE,STORITEV '+
           'where RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE(+) and '+
                 'RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID(+) and '+
                 'RACUN_STORITVE.STATUS<>3 and '+
                 'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) + ' and '+
                 'RACUN_STORITVE.RACUN_ZAP=' + IntToStr(tblRacuni['RACUN_ZAP']) + ' and '+
                 'nvl(RACUN_STORITVE.IZPIS_DANE,0)<>1 and '+
                 'RACUN_STORITVE.VRSTA_STORITVE>4 '+
           ' group by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,'+
                    'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC)'));
      end;
    end

    else begin    { sinteticna oblita storitev - ni datuma }
      if JeStorno then begin
        if Koncni then
          sqlRacuni_storitve.SQL.Add(KonvertSQL.Prevedi_SQL(
          '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,1.0 as CENIK_AI,RACUN_STORITVE.VEZA_ID,'+
                  'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,SYSDATE as DATUM,'+
                  'sum(RACUN_STORITVE.KOLICINA) as Kolicina, '+
                  'sum(RACUN_STORITVE.VREDNOST_POPUSTA) as VredPopusta, '+
                  'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Znesek, '+
                  'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_VLT) as ZnesekVLT '+
           'from RACUN_STORITVE,STORITEV '+
           'where RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE(+) and '+
                 'RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID(+) and '+
                 'RACUN_STORITVE.STATUS=3 and '+
                 'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) + ' and '+
                 'RACUN_STORITVE.VRSTA_STORITVE in (3,4)' +
           ' group by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,'+
                    'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,RACUN_STORITVE.CENA_SIT) '+
          'union ' +
          '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,1.0 as CENIK_AI,RACUN_STORITVE.VEZA_ID,'+
                  'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,SYSDATE as DATUM,'+
                  'sum(RACUN_STORITVE.KOLICINA) as Kolicina, '+
                  'sum(RACUN_STORITVE.VREDNOST_POPUSTA) as VredPopusta, '+
                  'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Znesek, '+
                  'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_VLT) as ZnesekVLT '+
           'from RACUN_STORITVE,STORITEV '+
           'where RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE(+) and '+
                 'RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID(+) and '+
                 'RACUN_STORITVE.STATUS=3 and '+
                 'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) + ' and '+
                 'RACUN_STORITVE.VRSTA_STORITVE>4' +
           ' group by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,'+
                    'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC)'))
        else
          sqlRacuni_storitve.SQL.Add(KonvertSQL.Prevedi_SQL(
          '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,1.0 as CENIK_AI,RACUN_STORITVE.VEZA_ID,'+
                  'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,SYSDATE as DATUM,'+
                  'sum(RACUN_STORITVE.KOLICINA) as Kolicina, '+
                  'sum(RACUN_STORITVE.VREDNOST_POPUSTA) as VredPopusta, '+
                  'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Znesek, '+
                  'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_VLT) as ZnesekVLT '+
           'from RACUN_STORITVE,STORITEV '+
           'where RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE(+) and '+
                 'RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID(+) and '+
                 'RACUN_STORITVE.STATUS=3 and '+
                 'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) + ' and '+
                 'RACUN_STORITVE.RACUN_ZAP=' + IntToStr(tblRacuni['RACUN_ZAP']) + ' and '+
                 'RACUN_STORITVE.VRSTA_STORITVE in (3,4)' +
           ' group by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,'+
                    'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,RACUN_STORITVE.CENA_SIT) '+
          'union ' +
          '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,1.0 as CENIK_AI,RACUN_STORITVE.VEZA_ID,'+
                  'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,SYSDATE as DATUM,'+
                  'sum(RACUN_STORITVE.KOLICINA) as Kolicina, '+
                  'sum(RACUN_STORITVE.VREDNOST_POPUSTA) as VredPopusta, '+
                  'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Znesek, '+
                  'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_VLT) as ZnesekVLT '+
           'from RACUN_STORITVE,STORITEV '+
           'where RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE(+) and '+
                 'RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID(+) and '+
                 'RACUN_STORITVE.STATUS=3 and '+
                 'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) + ' and '+
                 'RACUN_STORITVE.RACUN_ZAP=' + IntToStr(tblRacuni['RACUN_ZAP']) + ' and '+
                 'RACUN_STORITVE.VRSTA_STORITVE>4' +
           ' group by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,'+
                    'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC)'));
      end
      else begin
        if Koncni then
          sqlRacuni_storitve.SQL.Add(KonvertSQL.Prevedi_SQL(
          '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,1.0 as CENIK_AI,RACUN_STORITVE.VEZA_ID,'+
                  'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,SYSDATE as DATUM,'+
                  'sum(RACUN_STORITVE.KOLICINA) as Kolicina, '+
                  'sum(RACUN_STORITVE.VREDNOST_POPUSTA) as VredPopusta, '+
                  'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Znesek, '+
                  'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_VLT) as ZnesekVLT '+
           'from RACUN_STORITVE,STORITEV '+
           'where RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE(+) and '+
                 'RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID(+) and '+
                 'RACUN_STORITVE.STATUS<>3 and '+
                 'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) + ' and '+
                 'RACUN_STORITVE.VRSTA_STORITVE in (3,4)' +
           ' group by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,'+
                    'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,RACUN_STORITVE.CENA_SIT) '+
          'union ' +
          '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,1.0 as CENIK_AI,RACUN_STORITVE.VEZA_ID,'+
                  'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,SYSDATE as DATUM,'+
                  'sum(RACUN_STORITVE.KOLICINA) as Kolicina, '+
                  'sum(RACUN_STORITVE.VREDNOST_POPUSTA) as VredPopusta, '+
                  'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Znesek, '+
                  'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_VLT) as ZnesekVLT '+
           'from RACUN_STORITVE,STORITEV '+
           'where RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE(+) and '+
                 'RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID(+) and '+
                 'RACUN_STORITVE.STATUS<>3 and '+
                 'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) + ' and '+
                 'RACUN_STORITVE.VRSTA_STORITVE>4' +
           ' group by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,'+
                    'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC)'))
        else
          sqlRacuni_storitve.SQL.Add(KonvertSQL.Prevedi_SQL(
          '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,1.0 as CENIK_AI,RACUN_STORITVE.VEZA_ID,'+
                  'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,SYSDATE as DATUM,'+
                  'sum(RACUN_STORITVE.KOLICINA) as Kolicina, '+
                  'sum(RACUN_STORITVE.VREDNOST_POPUSTA) as VredPopusta, '+
                  'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Znesek, '+
                  'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_VLT) as ZnesekVLT '+
           'from RACUN_STORITVE,STORITEV '+
           'where RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE(+) and '+
                 'RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID(+) and '+
                 'RACUN_STORITVE.STATUS<>3 and '+
                 'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) + ' and '+
                 'RACUN_STORITVE.RACUN_ZAP=' + IntToStr(tblRacuni['RACUN_ZAP']) + ' and '+
                 'RACUN_STORITVE.VRSTA_STORITVE in (3,4)' +
           ' group by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,'+
                    'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,RACUN_STORITVE.CENA_SIT) '+
          'union ' +
          '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,1.0 as CENIK_AI,RACUN_STORITVE.VEZA_ID,'+
                  'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,SYSDATE as DATUM,'+
                  'sum(RACUN_STORITVE.KOLICINA) as Kolicina, '+
                  'sum(RACUN_STORITVE.VREDNOST_POPUSTA) as VredPopusta, '+
                  'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Znesek, '+
                  'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_VLT) as ZnesekVLT '+
           'from RACUN_STORITVE,STORITEV '+
           'where RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE(+) and '+
                 'RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID(+) and '+
                 'RACUN_STORITVE.STATUS<>3 and '+
                 'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) + ' and '+
                 'RACUN_STORITVE.RACUN_ZAP=' + IntToStr(tblRacuni['RACUN_ZAP']) + ' and '+
                 'RACUN_STORITVE.VRSTA_STORITVE>4' +
           ' group by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,'+
                    'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC)'));
      end;
    end;

    sqlRacuni_storitve.Prepare;
    sqlRacuni_storitve.Open;
  end;
end;

procedure TQRListFormIT.PostaviPlacila;
begin
  with dmOdjava do begin
    sqlRacuni_placila.Close;
    sqlRacuni_placila.SQL.Clear;

    if Koncni then
      sqlRacuni_placila.SQL.Add(KonvertSQL.Prevedi_SQL(
                                'select RACUNI_PLACILA.RACUN_ID,RACUNI_PLACILA.STATUS, ' +
                                    'RACUNI_PLACILA.PARTNER_ID,RACUNI_PLACILA.ZNESEK, ' +
                                    'RACUNI_PLACILA.DEVIZNI_ZNESEK,RACUNI_PLACILA.VALUTA_ID, ' +
                                    'RACUNI_PLACILA.NETO_ZNESEK,RACUNI_PLACILA.STEVILKA,RACUNI_PLACILA.DATUM_UPDATE, ' +
                                    'RACUNI_PLACILA.TIP_PLACILO_ID,RACUNI_PLACILA.PROVIZIJA,RACUNI_PLACILA.STEVILKA_RACUNA_EMA, ' +
                                    'PARTNER.NAZIV,PLACILO.TIP_PLACILO,PLACILO.ZAVEZANEC,PLACILO.TIP_PARTNER ' +
                             'from RACUNI_PLACILA,PARTNER,PLACILO ' +
                             'where RACUNI_PLACILA.PARTNER_ID = PARTNER.PARTNER_ID(+) and ' +
                                   'RACUNI_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID(+) and ' +
                                   {'nvl(RACUNI_PLACILA.REZERVACIJA_ID,0) = 0 and ' +}
                                   'RACUNI_PLACILA.RACUN_ID = ' + IntToStr(tblRacuni['RACUN_ID'])))
    else if AvansJeRacun_prm then
      sqlRacuni_placila.SQL.Add(KonvertSQL.Prevedi_SQL(
                                'select RACUNI_PLACILA.RACUN_ID,RACUNI_PLACILA.STATUS, ' +
                                    'RACUNI_PLACILA.PARTNER_ID,RACUNI_PLACILA.ZNESEK, ' +
                                    'RACUNI_PLACILA.DEVIZNI_ZNESEK,RACUNI_PLACILA.VALUTA_ID, ' +
                                    'RACUNI_PLACILA.NETO_ZNESEK,RACUNI_PLACILA.STEVILKA,RACUNI_PLACILA.DATUM_UPDATE, ' +
                                    'RACUNI_PLACILA.TIP_PLACILO_ID,RACUNI_PLACILA.PROVIZIJA,RACUNI_PLACILA.STEVILKA_RACUNA_EMA, ' +
                                    'PARTNER.NAZIV,PLACILO.TIP_PLACILO,PLACILO.ZAVEZANEC,PLACILO.TIP_PARTNER ' +
                             'from RACUNI_PLACILA,PARTNER,PLACILO ' +
                             'where RACUNI_PLACILA.PARTNER_ID = PARTNER.PARTNER_ID(+) and ' +
                                   'RACUNI_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID(+) and ' +
                                   {'nvl(RACUNI_PLACILA.REZERVACIJA_ID,0) = 0 and ' +}
                                   'RACUNI_PLACILA.RACUN_ID = ' + IntToStr(tblRacuni['RACUN_ID']) + ' and ' +
                                   'RACUNI_PLACILA.RACUN_ZAP = ' + IntToStr(tblRacuni['RACUN_ZAP'])))
    else
      sqlRacuni_placila.SQL.Add(KonvertSQL.Prevedi_SQL(
                                'select RACUNI_PLACILA.RACUN_ID,RACUNI_PLACILA.STATUS, ' +
                                    'RACUNI_PLACILA.PARTNER_ID,RACUNI_PLACILA.ZNESEK, ' +
                                    'RACUNI_PLACILA.DEVIZNI_ZNESEK,RACUNI_PLACILA.VALUTA_ID, ' +
                                    'RACUNI_PLACILA.NETO_ZNESEK,RACUNI_PLACILA.STEVILKA,RACUNI_PLACILA.DATUM_UPDATE, ' +
                                    'RACUNI_PLACILA.TIP_PLACILO_ID,RACUNI_PLACILA.PROVIZIJA,RACUNI_PLACILA.STEVILKA_RACUNA_EMA, ' +
                                    'PARTNER.NAZIV,PLACILO.TIP_PLACILO,PLACILO.ZAVEZANEC,PLACILO.TIP_PARTNER ' +
                             'from RACUNI_PLACILA,PARTNER,PLACILO ' +
                             'where RACUNI_PLACILA.PARTNER_ID = PARTNER.PARTNER_ID(+) and ' +
                                   'RACUNI_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID(+) and ' +
//                                   'nvl(RACUNI_PLACILA.REZERVACIJA_ID,0) = 0 and ' +
	                             'not (nvl(RACUNI_PLACILA.REZERVACIJA_ID,0) <> 0 and '+
      	                                 ' RACUNI_PLACILA.DATUM_UPDATE is not NULL) and '+
                                   'RACUNI_PLACILA.RACUN_ID = ' + IntToStr(tblRacuni['RACUN_ID']) + ' and ' +
                                   'RACUNI_PLACILA.RACUN_ZAP = ' + IntToStr(tblRacuni['RACUN_ZAP'])));




    sqlRacuni_placila.Prepare;
    sqlRacuni_placila.Open;

    {PlaciloZavezanec := false;
    if not (sqlRacuni_placila.EOF AND sqlRacuni_placila.BOF) then
      PlaciloZavezanec := sqlRacuni_placilaZAVEZANEC.AsInteger = 1;}


    IzpisKlavzule := false;
    try
      if Koncni then
        dmSQL.Query(KonvertSQL.Prevedi_SQL(
                     'select RACUNI_PLACILA.ZNESEK,PLACILO.ZAVEZANEC '+
                      'from RACUNI_PLACILA,PLACILO '+
                     'where RACUNI_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID(+) '+
                      ' and PLACILO.METODA = 3 '+
                      ' and PLACILO.TIP_PARTNER <> ' + IntToStr(TipKreditor_prm) +
                      ' and RACUNI_PLACILA.RACUN_ID = ' + IntToStr(tblRacuni['RACUN_ID'])), 'dbRecepc')
      else
        dmSQL.Query(KonvertSQL.Prevedi_SQL(
                     'select RACUNI_PLACILA.ZNESEK,PLACILO.ZAVEZANEC '+
                      'from RACUNI_PLACILA,PLACILO '+
                     'where RACUNI_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID(+) '+
                      ' and PLACILO.METODA = 3 '+
                      ' and PLACILO.TIP_PARTNER <> ' + IntToStr(TipKreditor_prm) +
                      ' and RACUNI_PLACILA.RACUN_ID = ' + IntToStr(tblRacuni['RACUN_ID']) +
                      ' and RACUNI_PLACILA.RACUN_ZAP = ' + IntToStr(tblRacuni['RACUN_ZAP'])), 'dbRecepc');

      if not dmSQL.SQL.Eof then
        IzpisKlavzule := dmSQL.SQL.FieldByName('ZNESEK').AsFloat <> 0;
    except
    end;
  end;
end;

procedure TQRListFormIT.PostaviTarife;
begin
  with dmOdjava do begin
    sqlRacuni_tarife.Close;
    sqlRacuni_tarife.SQL.Clear;

    if Recepcija_prm = 'ZDR_DOM' then begin { Rogaška - TT posebej na dnu racuna }
      if JeStorno then begin
        if Koncni then
          sqlRacuni_tarife.SQL.Add(KonvertSQL.Prevedi_SQL(
            'select RACUN_STORITVE.TARIFA_ID,TARIFA.NAZIV,RACUN_STORITVE.DAVEK_PROC,TARIFA.LASTNOSTI,'+
                   'sum((RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT)-RACUN_STORITVE.VREDNOST_POPUSTA) as BRUTO '+
            'from RACUN_STORITVE,TARIFA '+
            'where RACUN_STORITVE.TARIFA_ID=TARIFA.TARIFA_ID(+) and '+
                  'TARIFA.TARIFA_ID<>' + IntToStr(TarifaTakse_prm) + ' and '+
                  'RACUN_STORITVE.STATUS=3 and '+
                  'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) +
            ' group by RACUN_STORITVE.TARIFA_ID,TARIFA.NAZIV,RACUN_STORITVE.DAVEK_PROC,TARIFA.LASTNOSTI'))
        else
          sqlRacuni_tarife.SQL.Add(KonvertSQL.Prevedi_SQL(
            'select RACUN_STORITVE.TARIFA_ID,TARIFA.NAZIV,RACUN_STORITVE.DAVEK_PROC,TARIFA.LASTNOSTI,'+
                   'sum((RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT)-RACUN_STORITVE.VREDNOST_POPUSTA) as BRUTO '+
            'from RACUN_STORITVE,TARIFA '+
            'where RACUN_STORITVE.TARIFA_ID=TARIFA.TARIFA_ID(+) and '+
                  'TARIFA.TARIFA_ID<>' + IntToStr(TarifaTakse_prm) + ' and '+
                  'RACUN_STORITVE.STATUS=3 and '+
                  'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) + ' and '+
                  'RACUN_STORITVE.RACUN_ZAP=' + IntToStr(tblRacuni['RACUN_ZAP']) +
            ' group by RACUN_STORITVE.TARIFA_ID,TARIFA.NAZIV,RACUN_STORITVE.DAVEK_PROC,TARIFA.LASTNOSTI'));
      end
      else begin
        if Koncni then
          sqlRacuni_tarife.SQL.Add(KonvertSQL.Prevedi_SQL(
            'select RACUN_STORITVE.TARIFA_ID,TARIFA.NAZIV,RACUN_STORITVE.DAVEK_PROC,TARIFA.LASTNOSTI,'+
                   'sum((RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT)-RACUN_STORITVE.VREDNOST_POPUSTA) as BRUTO '+
            'from RACUN_STORITVE,TARIFA '+
            'where RACUN_STORITVE.TARIFA_ID=TARIFA.TARIFA_ID(+) and '+
                  'TARIFA.TARIFA_ID<>' + IntToStr(TarifaTakse_prm) + ' and '+
                  'RACUN_STORITVE.STATUS<>3 and '+
                  'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) +
            ' group by RACUN_STORITVE.TARIFA_ID,TARIFA.NAZIV,RACUN_STORITVE.DAVEK_PROC,TARIFA.LASTNOSTI'))
        else
          sqlRacuni_tarife.SQL.Add(KonvertSQL.Prevedi_SQL(
            'select RACUN_STORITVE.TARIFA_ID,TARIFA.NAZIV,RACUN_STORITVE.DAVEK_PROC,TARIFA.LASTNOSTI,'+
                   'sum((RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT)-RACUN_STORITVE.VREDNOST_POPUSTA) as BRUTO '+
            'from RACUN_STORITVE,TARIFA '+
            'where RACUN_STORITVE.TARIFA_ID=TARIFA.TARIFA_ID(+) and '+
                  'TARIFA.TARIFA_ID<>' + IntToStr(TarifaTakse_prm) + ' and '+
                  'RACUN_STORITVE.STATUS<>3 and '+
                  'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) + ' and '+
                  'RACUN_STORITVE.RACUN_ZAP=' + IntToStr(tblRacuni['RACUN_ZAP']) +
            ' group by RACUN_STORITVE.TARIFA_ID,TARIFA.NAZIV,RACUN_STORITVE.DAVEK_PROC,TARIFA.LASTNOSTI'));
      end;
    end

    else begin
      if JeStorno then begin
        if Koncni then
          sqlRacuni_tarife.SQL.Add(KonvertSQL.Prevedi_SQL(
            'select RACUN_STORITVE.TARIFA_ID,TARIFA.NAZIV,RACUN_STORITVE.DAVEK_PROC,TARIFA.LASTNOSTI,'+
                   'sum((RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT)-RACUN_STORITVE.VREDNOST_POPUSTA) as BRUTO '+
            'from RACUN_STORITVE,TARIFA '+
            'where RACUN_STORITVE.TARIFA_ID=TARIFA.TARIFA_ID(+) and '+
                  'RACUN_STORITVE.STATUS=3 and '+
                  'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) +
            ' group by RACUN_STORITVE.TARIFA_ID,TARIFA.NAZIV,RACUN_STORITVE.DAVEK_PROC,TARIFA.LASTNOSTI'))
        else
          sqlRacuni_tarife.SQL.Add(KonvertSQL.Prevedi_SQL(
            'select RACUN_STORITVE.TARIFA_ID,TARIFA.NAZIV,RACUN_STORITVE.DAVEK_PROC,TARIFA.LASTNOSTI,'+
                   'sum((RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT)-RACUN_STORITVE.VREDNOST_POPUSTA) as BRUTO '+
            'from RACUN_STORITVE,TARIFA '+
            'where RACUN_STORITVE.TARIFA_ID=TARIFA.TARIFA_ID(+) and '+
                  'RACUN_STORITVE.STATUS=3 and '+
                  'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) + ' and '+
                  'RACUN_STORITVE.RACUN_ZAP=' + IntToStr(tblRacuni['RACUN_ZAP']) +
            ' group by RACUN_STORITVE.TARIFA_ID,TARIFA.NAZIV,RACUN_STORITVE.DAVEK_PROC,TARIFA.LASTNOSTI'));
      end
      else begin
        if Koncni then
          sqlRacuni_tarife.SQL.Add(KonvertSQL.Prevedi_SQL(
            'select RACUN_STORITVE.TARIFA_ID,TARIFA.NAZIV,RACUN_STORITVE.DAVEK_PROC,TARIFA.LASTNOSTI,'+
                   'sum((RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT)-RACUN_STORITVE.VREDNOST_POPUSTA) as BRUTO '+
            'from RACUN_STORITVE,TARIFA '+
            'where RACUN_STORITVE.TARIFA_ID=TARIFA.TARIFA_ID(+) and '+
                  'RACUN_STORITVE.STATUS<>3 and '+
                  'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) +
            ' group by RACUN_STORITVE.TARIFA_ID,TARIFA.NAZIV,RACUN_STORITVE.DAVEK_PROC,TARIFA.LASTNOSTI'))
        else
          sqlRacuni_tarife.SQL.Add(KonvertSQL.Prevedi_SQL(
            'select RACUN_STORITVE.TARIFA_ID,TARIFA.NAZIV,RACUN_STORITVE.DAVEK_PROC,TARIFA.LASTNOSTI,'+
                   'sum((RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT)-RACUN_STORITVE.VREDNOST_POPUSTA) as BRUTO '+
            'from RACUN_STORITVE,TARIFA '+
            'where RACUN_STORITVE.TARIFA_ID=TARIFA.TARIFA_ID(+) and '+
                  'RACUN_STORITVE.STATUS<>3 and '+
                  'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) + ' and '+
                  'RACUN_STORITVE.RACUN_ZAP=' + IntToStr(tblRacuni['RACUN_ZAP']) +
            ' group by RACUN_STORITVE.TARIFA_ID,TARIFA.NAZIV,RACUN_STORITVE.DAVEK_PROC,TARIFA.LASTNOSTI'));
      end;
    end;

    sqlRacuni_tarife.Prepare;
    sqlRacuni_tarife.Open;
  end;
end;

procedure TQRListFormIT.PostaviTakse;
begin
  with dmOdjava do begin
    sqlRacuni_taksa.Close;
    sqlRacuni_taksa.SQL.Clear;

    if JeStorno then begin
      if Koncni then
        sqlRacuni_taksa.SQL.Add(KonvertSQL.Prevedi_SQL(
          'select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,STORITEV.NAZIV as NAZIV_S,'+
                 'RACUN_STORITVE.TARIFA_ID,TARIFA.NAZIV as NAZIV_T,'+
	         'sum(RACUN_STORITVE.KOLICINA) as Kolicina,'+
		 'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Znesek '+
          'from RACUN_STORITVE,STORITEV,TARIFA '+
          'where RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE(+) and '+
                'RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID(+) and '+
	        'RACUN_STORITVE.TARIFA_ID=TARIFA.TARIFA_ID(+) and '+
                'TARIFA.TARIFA_ID=' + IntToStr(TarifaTakse_prm) + ' and '+
                'RACUN_STORITVE.VRSTA_STORITVE<>3 and '+
                'RACUN_STORITVE.STATUS=3 and '+
                'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) +
          ' group by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,STORITEV.NAZIV,'+
                   'RACUN_STORITVE.TARIFA_ID,TARIFA.NAZIV'))
      else
        sqlRacuni_taksa.SQL.Add(KonvertSQL.Prevedi_SQL(
          'select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,STORITEV.NAZIV as NAZIV_S,'+
                 'RACUN_STORITVE.TARIFA_ID,TARIFA.NAZIV as NAZIV_T,'+
	         'sum(RACUN_STORITVE.KOLICINA) as Kolicina,'+
		 'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Znesek '+
          'from RACUN_STORITVE,STORITEV,TARIFA '+
          'where RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE(+) and '+
                'RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID(+) and '+
	        'RACUN_STORITVE.TARIFA_ID=TARIFA.TARIFA_ID(+) and '+
                'TARIFA.TARIFA_ID=' + IntToStr(TarifaTakse_prm) + ' and '+
                'RACUN_STORITVE.VRSTA_STORITVE<>3 and '+
                'RACUN_STORITVE.STATUS=3 and '+
                'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) + ' and '+
                'RACUN_STORITVE.RACUN_ZAP=' + IntToStr(tblRacuni['RACUN_ZAP']) +
          ' group by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,STORITEV.NAZIV,'+
                   'RACUN_STORITVE.TARIFA_ID,TARIFA.NAZIV'));
    end
    else begin
      if Koncni then
        sqlRacuni_taksa.SQL.Add(KonvertSQL.Prevedi_SQL(
          'select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,STORITEV.NAZIV as NAZIV_S,'+
                 'RACUN_STORITVE.TARIFA_ID,TARIFA.NAZIV as NAZIV_T,'+
	         'sum(RACUN_STORITVE.KOLICINA) as Kolicina,'+
		 'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Znesek '+
          'from RACUN_STORITVE,STORITEV,TARIFA '+
          'where RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE(+) and '+
                'RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID(+) and '+
	        'RACUN_STORITVE.TARIFA_ID=TARIFA.TARIFA_ID(+) and '+
                'TARIFA.TARIFA_ID=' + IntToStr(TarifaTakse_prm) + ' and '+
                'RACUN_STORITVE.VRSTA_STORITVE<>3 and '+
                'RACUN_STORITVE.STATUS<>3 and '+
                'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) +
          ' group by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,STORITEV.NAZIV,'+
                   'RACUN_STORITVE.TARIFA_ID,TARIFA.NAZIV'))
      else
        sqlRacuni_taksa.SQL.Add(KonvertSQL.Prevedi_SQL(
          'select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,STORITEV.NAZIV as NAZIV_S,'+
                 'RACUN_STORITVE.TARIFA_ID,TARIFA.NAZIV as NAZIV_T,'+
	         'sum(RACUN_STORITVE.KOLICINA) as Kolicina,'+
		 'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Znesek '+
          'from RACUN_STORITVE,STORITEV,TARIFA '+
          'where RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE(+) and '+
                'RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID(+) and '+
	        'RACUN_STORITVE.TARIFA_ID=TARIFA.TARIFA_ID(+) and '+
                'TARIFA.TARIFA_ID=' + IntToStr(TarifaTakse_prm) + ' and '+
                'RACUN_STORITVE.VRSTA_STORITVE<>3 and '+
                'RACUN_STORITVE.STATUS<>3 and '+
                'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) + ' and '+
                'RACUN_STORITVE.RACUN_ZAP=' + IntToStr(tblRacuni['RACUN_ZAP']) +
          ' group by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,STORITEV.NAZIV,'+
                   'RACUN_STORITVE.TARIFA_ID,TARIFA.NAZIV'));
    end;

    sqlRacuni_taksa.Prepare;
    sqlRacuni_taksa.Open;
  end;
end;

procedure TQRListFormIT.PostaviOtrociNaRacunu;
(*  --- prva varianta ----
select G.PRIJAVA_ID,G.NAZIV,G.DAT_ROJSTVA,G.STAR,
       S.NAZIV_TT,S.L_OD,S.L_DO
from (
select distinct RACUNI.PRIJAVA_ID,GOST.NAZIV,GOST.DAT_ROJSTVA,
       Trunc((Trunc(SysDate) - DAT_ROJSTVA)/365) as STAR
from RACUNI,PRIJAVA,GOST
where PRIJAVA.GOST_ID=GOST.GOST_ID
  and RACUNI.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID
  and RACUNI.RACUN_ID = :Rac
union all
select RACUN_PRIJAVE.PRIJAVA_ID,GOST.NAZIV,GOST.DAT_ROJSTVA,
       Trunc((Trunc(SysDate) - DAT_ROJSTVA)/365) as STAR
from RACUN_PRIJAVE,PRIJAVA,GOST
where PRIJAVA.GOST_ID=GOST.GOST_ID
  and RACUN_PRIJAVE.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID
  and RACUN_PRIJAVE.RACUN_ID = :Rac
) G,
(
select STORITEV.NAZIV as NAZIV_TT,STORITEV.PLANSKA_CENA L_OD,STORITEV.MINIMALNACENA L_DO
from STORITEV where VRSTA_STORITVE=4
) S
where G.STAR >= S.L_OD
  and G.STAR < S.L_DO
  and S.L_DO < 999
*)

var
  ID_Dajatev : string;
begin
  with dmOdjava do begin
    ID_Dajatev := '1';
    if ZahtevaDajatve2_prm then
      ID_Dajatev := ID_Dajatev + ',' + IntToStr(SifraDajatve2_prm);

    sqlRacuni_otroci.Close;
    sqlRacuni_otroci.SQL.Text :=
        'select distinct RACUNI.PRIJAVA_ID,GOST.NAZIV,STORITEV.NAZIV as NAZIV_TT '+
        'from RACUNI,PRIJAVA,GOST,PREMESTITEV,STORITEV '+
        'where PRIJAVA.GOST_ID=GOST.GOST_ID '+
         ' and RACUNI.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID '+
         ' and STORITEV.STORITEV_ID not in ('+ID_Dajatev+') '+
         ' and PREMESTITEV.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE '+
         ' and PREMESTITEV.STORITEV_ID = STORITEV.STORITEV_ID '+
         ' and RACUNI.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID '+
         ' and PREMESTITEV.VRSTA_STORITVE = 4 '+
         ' and PREMESTITEV.STATUS = ''A''' +
         ' and RACUNI.RACUN_ID = '+IntToStr(tblRacuni['RACUN_ID']) +
        ' union all '+
        'select RACUN_PRIJAVE.PRIJAVA_ID,GOST.NAZIV,STORITEV.NAZIV as NAZIV_TT '+
        'from RACUN_PRIJAVE,PRIJAVA,GOST,PREMESTITEV,STORITEV '+
        'where PRIJAVA.GOST_ID=GOST.GOST_ID '+
         ' and RACUN_PRIJAVE.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID '+
         ' and STORITEV.STORITEV_ID not in ('+ID_Dajatev+') '+
         ' and PREMESTITEV.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE '+
         ' and PREMESTITEV.STORITEV_ID = STORITEV.STORITEV_ID '+
         ' and RACUN_PRIJAVE.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID '+
         ' and PREMESTITEV.VRSTA_STORITVE = 4 '+
         ' and PREMESTITEV.STATUS = ''A'''+
         ' and RACUN_PRIJAVE.RACUN_ID = '+IntToStr(tblRacuni['RACUN_ID']);

    {sqlRacuni_otroci.paramByName('Rac').AsInteger := tblRacuni['RACUN_ID'];
    sqlRacuni_otroci.paramByName('Stor').AsString := ID_Dajatev;}
    sqlRacuni_otroci.Prepare;
    sqlRacuni_otroci.Open;
  end;
end;

function TQRListFormIT.PostaviTUJI(JS,Lab : Integer; var OK : boolean) : string;
begin
  OK := false;
  Result := '';

  Result := TujiNazivStoritve(JS, Labele, Lab);

  if Result <> '' then
    OK := true;
end;

procedure TQRListFormIT.PostaviLabele;
var
  OK : boolean;

  procedure PostaviSLO;
  begin
    lblStRacun.Caption := 'št.:';
    if Recepcija_prm = 'TERME_MB' then
      lblDatumRac.Caption := 'datum opr.stor.:'
    else
      lblDatumRac.Caption := 'datum raèuna :';
    lblDatumPrihod.Caption := 'datum prihoda :';
    lblDatumOdhod.Caption := 'datum odhoda :';
    lblGost.Caption := 'gost : ';
    lblSoba.Caption := 'soba :';
    lblGostov.Caption := 'gostov :';
    lblSkupaj.Caption := 'Skupaj';
    lblSkupajStor.Caption := 'Skupaj storitve';
    if dmOdjava.tblRacuni['RACUN_ZAP'] = 0 then
      lblZePlacano.Caption := 'Že plaèano'
    else
      lblZePlacano.Caption := 'Stari dolg';
    lblPlacilo.Caption := 'Za plaèilo';
    lblDolgRacuna.Caption := 'Dolg raèuna';
    lblPopust.Caption := 'Popust :';

    if Recepcija_prm <> 'ZDR_DOM' then begin
      lblPodpis.Caption := 'Podpis';
      lblReceptor.Caption := 'Receptor';
    end;
    if (Recepcija_prm <> 'BLED_BHT') AND (Recepcija_prm <> 'ZDR_DOM') then
      lblReceptor.Caption := 'Blagajnik';
  end;

begin
//  PostaviSLO;

  with dmOdjava do
    if JezikovnaSkupina_prm AND (tblRacuniJEZIK_SK.AsInteger>1) then begin

      OK := true;
      if OK then
        lblStRacun.Caption     := PostaviTUJI(tblRacuniJEZIK_SK.AsInteger, 1, OK);
      if OK then
        lblDatumRac.Caption    := PostaviTUJI(tblRacuniJEZIK_SK.AsInteger, 2, OK);
      if OK then
        lblDatumPrihod.Caption := PostaviTUJI(tblRacuniJEZIK_SK.AsInteger, 3, OK);
      if OK then
        lblDatumOdhod.Caption  := PostaviTUJI(tblRacuniJEZIK_SK.AsInteger, 4, OK);

      if OK then
        lblGost.Caption        := PostaviTUJI(tblRacuniJEZIK_SK.AsInteger, 5, OK);
      if OK then
        lblSoba.Caption        := PostaviTUJI(tblRacuniJEZIK_SK.AsInteger, 6, OK);
      if OK then
        lblGostov.Caption      := PostaviTUJI(tblRacuniJEZIK_SK.AsInteger, 14, OK);
      lblSobaH.Caption := lblSoba.Caption;
      lblGostovH.Caption := lblGostov.Caption;

      if OK then
        lblSkupaj.Caption      := PostaviTUJI(tblRacuniJEZIK_SK.AsInteger, 15, OK);
      if OK then
        lblSkupajStor.Caption  := PostaviTUJI(tblRacuniJEZIK_SK.AsInteger, 15, OK);
      if OK then
        if dmOdjava.tblRacuni['RACUN_ZAP'] = 0 then
          lblZePlacano.Caption := PostaviTUJI(tblRacuniJEZIK_SK.AsInteger, 7, OK)
        else
          lblZePlacano.Caption := PostaviTUJI(tblRacuniJEZIK_SK.AsInteger, 8, OK);
      if OK then begin
        lblPlacilo.Caption     := PostaviTUJI(tblRacuniJEZIK_SK.AsInteger, 9, OK);
      end;
      if OK then
        lblDolgRacuna.Caption  := PostaviTUJI(tblRacuniJEZIK_SK.AsInteger, 10, OK);
      if OK then
        lblPopust.Caption      := PostaviTUJI(tblRacuniJEZIK_SK.AsInteger, 11, OK);

      if OK then
        lblPodpis.Caption      := PostaviTUJI(tblRacuniJEZIK_SK.AsInteger, 12, OK);
      if OK then
        lblReceptor.Caption    := PostaviTUJI(tblRacuniJEZIK_SK.AsInteger, 13, OK);

//      if not OK then
//        PostaviSLO;
    end;

    QRLabel105.Caption := lblStRacun.Caption;
    QRLabel101.Caption := lblDatumRac.Caption;
    QRLabel102.Caption := lblDatumPrihod.Caption;
    QRLabel103.Caption := lblDatumOdhod.Caption;
    QRLabel107.Caption := lblSoba.Caption;
    QRLabel81.Caption := lblSkupaj.Caption;
    QRLabel66.Caption := lblSkupajStor.Caption;
    QRLabel83.Caption := lblZePlacano.Caption;
    QRLabel84.Caption := lblPlacilo.Caption;
    QRLabel91.Caption := lblDolgRacuna.Caption;
    QRLabel68.Caption := lblPopust.Caption;
    QRLabel98.Caption := lblPodpis.Caption;
    QRLabel96.Caption := lblReceptor.Caption;

end;


procedure TQRListFormIT.QuickReportBeforePrint(Sender: TQuickRep;
  var PrintReport: Boolean);
begin
  with dmOdjava do begin

//    LabelR1.Enabled := false;
//    LabelR1F.Enabled := (SIT_str='KN');

    PDVsum_Razbiti := 0;

    QRMemo1.Lines.Text := '';
    QRMemo1.Enabled := false;

    if (Recepcija_prm = 'HIT') then begin
      QRShape5.Left := 48;
      QRShape5.Width := 465;
      QRShape6.Left := 48;
      QRShape6.Width := 465;
      QRDBTextDatum.Enabled := false;
      QRDBTextStoritev.Left := 48;
      QRDBTextStoritev.Width := 200;
      QRDBTextProcent.Left := 251;
      QRDBTextProcent.Width := 33;
      QRDBTextKolicina.Left := 292;
      QRDBTextKolicina.Width := 41;
      QRDBTextCena.Left := 336;
      QRDBTextCena.Width := 73;
      QRDBTextZnesek.Left := 414;
      QRDBTextZnesek.Width := 100;

      Detail_placila.Font.Size := 8;
      Detail_placila.Font.Style := [fsItalic];
      QRDBTextNazivPlac.left := 48;
      QRDBSifP.left := 130;
      QRDBSifP.Alignment := taLeftJustify;
      QRDBSifP.Width := 40;
      QRDBTextPartner.left := 170;

      QRDBText2.Left := 48;
      QRDBText2.Width := 148;
    end;


    if OutputBin_Rac_prm <> 0 then
      QuickReport.PrinterSettings.OutputBin :=  PodajOutputBin(OutputBin_Rac_prm);

    PostaviLabele;

    JeStorno := tblRacuni['STATUS'] = 3;
    if JeStorno then begin
      OpisStorno.Enabled := true;
      OpisStornoF.Enabled := OpisStorno.Enabled;
      OpisStornoH.Enabled := OpisStorno.Enabled;
      QuickReport.PrinterSettings.Copies := 1;
    end
    else begin
      OpisStorno.Enabled := false;
      OpisStornoF.Enabled := OpisStorno.Enabled;
      OpisStornoH.Enabled := OpisStorno.Enabled;
      if ReadOnly OR dmOdjava.AutoOdjava OR PrazenRacun then
        QuickReport.PrinterSettings.Copies := 1
      else
        QuickReport.PrinterSettings.Copies := StKopijRac_prm;
    end;

    if (tblRacuni['STATUS'] = 0) OR
       ((tblRacuni['STATUS'] = 4) AND (Recepcija_prm<>'GOLF') {mirovanje}) then begin
      OpisInfo.Enabled := dmOdjava.InfoRacun;
      OpisInfoF.Enabled := dmOdjava.InfoRacun;

      if Prevedi_prm then
        OpisInfo.Caption := PrevedenTekst('Ne vrijedi kao raèun')
      else
        OpisInfo.Caption := PrevedenTekst('Ne velja kot raèun');

      if tblRacuni['STATUS'] = 4 then
        OpisInfo.Caption := OpisInfo.Caption + PrevedenTekst(' - mirovanje');

      QuickReport.PrinterSettings.Copies := 1;

      if (tblRacuni['STATUS'] = 4) AND (IzpisMirovanje_prm) AND (tblRacuniOPOMBA.AsString<>'') then begin
        QRMemo1.Enabled := true;
        QRMemo1.Lines.Text := tblRacuniOPOMBA.AsString;
      end;
    end
    else if (tblRacuni['STATUS'] = 2) AND (IzpisMirovanje_prm) AND
            (tblRacuniOPOMBA.AsString<>'') AND (copy(tblRacuniOPOMBA.AsString,1,12)='Storno raèun') then begin
      OpisInfo.Enabled := true;
      OpisInfoF.Enabled := true;

      OpisInfo.Caption := tblRacuniOPOMBA.AsString;           { opomba oz. DOBROPIS }

      QuickReport.PrinterSettings.Copies := 1;
    end
    else
      OpisInfo.Enabled := false;

    OpisInfoF.Enabled := OpisInfo.Enabled;
    OpisInfoF.Caption := OpisInfo.Caption;
    OpisInfoH.Enabled := OpisInfo.Enabled;
    OpisInfoH.Caption := OpisInfo.Caption;

    QRLabel111.Enabled := OpisInfo.Enabled;
    QRLabel111.Caption := OpisInfo.Caption;

    QRLabel112.Enabled := OpisStorno.Enabled;
    QRLabel112.Caption := OpisStorno.Caption;

    GroupHeaderBand1.Enabled := false;

//    QRLabel43.Enabled := false;
//    QRLabel44.Enabled := false;
//    QRLabel45.Enabled := false;
    QRLabel53.Enabled := false;
//    QRShape11.Enabled := false;

//    QRLabel92.Enabled := false;
//    QRLabel93.Enabled := false;
//    QRLabel94.Enabled := false;
//    QRLabel95.Enabled := false;
//    QRShape14.Enabled := false;



    QRLabel46.Enabled := false;
    QRLabel47.Enabled := false;
    Podpisnik.Enabled := false;
    QRLabel48.Enabled := false;
    QRLabel49.Enabled := false;
    QRLabel50.Enabled := false;
    QRLabel51.Enabled := false;


    GroupHeaderBand1.Enabled := (Recepcija_prm = 'CATEZ') OR (Recepcija_prm='DELFIN') OR (Recepcija_prm='PALACE');
    if GroupHeaderBand1.Enabled then
      PoljaGroupHeaderBand1(0);

    QRLabel109.Enabled := tblRacuni['TIP_PLACILO_ID']=1;
    QRLabel110.Enabled := tblRacuni['TIP_PLACILO_ID']=1;

    {if Recepcija_prm = 'PALACE' then}
    if not KoncniRezime_prm then
      Koncni := false
    else
      Koncni := tblRacuni['RACUN_ZAP'] = 0;

    if (tblRacuniRACUN_ID.AsInteger <> Rac_1) AND (tblRacuniRACUN_ID.AsInteger <> Rac_2) then
      Application.MessageBox(PChar(PrevedenTekst('Napaèni raèun. Raè:')+IntToStr(Rac_1)+'/'+IntToStr(Rac_2)+
                                   PrevedenTekst(' - najden:')+IntToStr(tblRacuniRACUN_ID.AsInteger)+
                                   PrevedenTekst('. PONOVI IZPIS PREKO OBDELAVE!')),
                             PChar(PrevedenTekst('Napaka')),
                             MB_ICONHAND+MB_OK);

    if (Recepcija_prm <> 'GOLF') then
      PostaviStevGostovInSob;

    PostaviStoritve;
    PostaviPlacila;
    PostaviTarife;
    if Recepcija_prm = 'ZDR_DOM' then { Rogaška - TT posebej na dnu racuna }
      PostaviTakse;

    if (Recepcija_prm = 'OLIMJE') AND Prevedi_prm AND (SIT_str='KN') then
      PostaviOtrociNaRacunu;

    if tblRacuni['TIP_PLACILO_ID']=1 {PlaciloZavezanec} then begin
      if (Recepcija_prm = 'ZDR_DOM') OR (Recepcija_prm = 'GARNI') then
        OpisDobavnica.Enabled := true
      else begin
        OpisRac_Dobav.Caption := Dobavnica_str;
        OpisRac_DobavH.Caption := Dobavnica_str;
        QRLabel104.Caption := Dobavnica_str;
   //     QRLabel10.Enabled := false;
   //     QRLabel11.Enabled := false;
   //     QRLabel12.Enabled := false;
        QRLabel14.Enabled := false;
        QRLabel23.Enabled := false;
        QRLabel24.Enabled := false;
        OpisDobavnica.Enabled := false;
      end;

      if (Recepcija_prm = 'TERME_MB') OR DobavnicaJeFakt_prm then begin
        Glava_rac.BandType := rbChild;
        Glava_HIT.BandType := rbChild;
        Glava_fakt.BandType := rbPageHeader;
        GroupHeaderBand1.Enabled := true;
        if GroupHeaderBand1.Enabled then
          PoljaGroupHeaderBand1(1);

        if IzpisKlavzule then begin
          Pozdrav_1.Enabled := false;
          Pozdrav_2.Enabled := false;
          Pozdrav_3.Enabled := false;
          Pozdrav_4.Enabled := false;
          Klavzula1.Enabled := true;
          Klavzula2.Enabled := true;
        end
        else begin
          Pozdrav_1.Enabled := true;
          Pozdrav_2.Enabled := true;
          Pozdrav_3.Enabled := true;
          Pozdrav_4.Enabled := true;
          Klavzula1.Enabled := false;
          Klavzula2.Enabled := false;
        end;
      end
      else begin
        if (not ReadOnly) AND (not PrazenRacun) then
          QuickReport.PrinterSettings.Copies := StKopijDob_prm;
      end;

    end
    else begin
      OpisRac_Dobav.Caption := Racun_str;
      OpisRac_DobavH.Caption := Racun_str;
      QRLabel104.Caption := Racun_str;
      if Recepcija_prm <> 'ZDR_DOM' then begin
  //      QRLabel10.Enabled := true;
  //      QRLabel11.Enabled := true;
  //      QRLabel12.Enabled := true;
        QRLabel14.Enabled := true;
        QRLabel23.Enabled := true;
        QRLabel24.Enabled := true;
      end;
      OpisDobavnica.Enabled := false;

      if (Recepcija_prm = 'TERME_MB') OR DobavnicaJeFakt_prm then begin
        Glava_fakt.BandType := rbChild;
        Glava_HIT.BandType := rbChild;
        Glava_rac.BandType := rbPageHeader;

        Pozdrav_1.Enabled := true;
        Pozdrav_2.Enabled := true;
        Pozdrav_3.Enabled := true;
        Pozdrav_4.Enabled := true;
        Klavzula1.Enabled := false;
        Klavzula2.Enabled := false;
      end;
    end;

    if AvansJeRacun_prm then begin
      if tblRacuniVRSTA.AsInteger=1 then
        QRLabel18.Caption := 'Rezerv.'
      else
        QRLabel18.Caption := '';
    end;

    if (Recepcija_prm <> 'TERME_MB') AND (Recepcija_prm <> 'HIT') {AND (not DobavnicaJeFakt_prm)} then begin
      if RacunDZ_prm AND (tblRacuni['TIP_PLACILO_ID']<>Null) AND
                         ( (tblRacuniDAVCNAST.AsString<>'') {OR
                           ((tblRacuniTIP_PLACILO_ID.AsInteger=0) AND (tblRacuniPARTNER_ID.AsInteger<>0))} ) then begin
//        Glava_rac.Height := 268;
        ImeGosta_3.Enabled := true;
        ImeGosta_4.Enabled := true;
        GroupHeaderBand1.Enabled := true; {(Recepcija_prm<>'PALACE');}
        if GroupHeaderBand1.Enabled then
          PoljaGroupHeaderBand1(1);

  //      LabelR1.Enabled := (SIT_str='KN');
      end
      else begin
//        Glava_rac.Height := 238;
        ImeGosta_3.Enabled := false;
        ImeGosta_4.Enabled := false;
      end;
    end
    else if Recepcija_prm = 'HIT' then begin
      if RacunDZ_prm AND (tblRacuni['TIP_PLACILO_ID']<>Null) AND
                         ( (tblRacuniDAVCNAST.AsString<>'') {OR
                           ((tblRacuniTIP_PLACILO_ID.AsInteger=0) AND (tblRacuniPARTNER_ID.AsInteger<>0))} ) then begin
        Glava_HIT.Height := 240;
        ImeGosta_3H.Enabled := true;
        ImeGosta_4H.Enabled := true;
      end
      else begin
        Glava_HIT.Height := 220;
        ImeGosta_3H.Enabled := false;
        ImeGosta_4H.Enabled := false;
      end;
    end;

    {if (not (tblRacuni_stor.EOF AND tblRacuni_stor.BOF)) AND
       (tblRacuniRACUN_ID.AsInteger <> tblRacuni_storRACUN_ID.AsInteger) then
      SplosnaNapaka('Napaène storitve raèuna. Raè:'+IntToStr(tblRacuniRACUN_ID.AsInteger)+
                                ' - storitve:'+IntToStr(tblRacuni_storRACUN_ID.AsInteger)+'. PONOVI IZPIS PREKO OBDELAVE!');}

    if (not (sqlRacuni_placila.EOF AND sqlRacuni_placila.BOF)) AND (sqlRacuni_placila['RACUN_ID']<>Null) AND
       (tblRacuniRACUN_ID.AsInteger <> sqlRacuni_placilaRACUN_ID.AsInteger) then
      Application.MessageBox(PChar(PrevedenTekst('Napaèna plaèila raèuna. Raè:')+IntToStr(tblRacuniRACUN_ID.AsInteger)+
                                   PrevedenTekst(' - plaèila:')+IntToStr(sqlRacuni_placilaRACUN_ID.AsInteger)+
                                   PrevedenTekst('. PONOVI IZPIS PREKO OBDELAVE!')),
                             PChar(PrevedenTekst('Napaka')),
                             MB_ICONHAND+MB_OK);
  end;


  FPrvic := True;
end;

procedure TQRListFormIT.ZaporedniPrint(sender: TObject; var Value: string);
begin
  with dmOdjava do
    if (not Dokument_id_prm) AND (tblRacuniRACUN_ZAP.value <> 0) then
      Value := '/ ' + IntToStr(tblRacuni['RACUN_ZAP'])
    else
      Value := '';

  if JeStorno then
    Value := '/ S';
end;

procedure TQRListFormIT.ZnesekPop_1Print(sender: TObject; var Value: string);
var P : Double;
begin
  if (Recepcija_prm = 'BLED_GHT') OR
     (Recepcija_prm = 'PALACE') OR
     (Recepcija_prm = 'OLIMJE') OR
     (Recepcija_prm = 'LARIX') OR
     (Recepcija_prm = 'CATEZ') OR
     (Recepcija_prm = 'DELFIN') OR
     (Recepcija_prm = 'FDRIA') OR
     (Recepcija_prm = 'HIT') then
    P := (-1) * Popust_1
  else
    P := Popust_1;

  if DevizniPrikaz_prm AND dmOdjava.DeviznaCena then begin
    if EuroAktiven_prm then   { euro - teèajnica }
      P := P * dmOdjava.Tecaj
    else
      P := P / dmOdjava.Tecaj;
  end;

  Value := FormatFloat('##,###,##0.00', P{opust_1});

  if dmOdjava.tblRacuni['TIP_PLACILO_ID']=1 then
    Value := FormatFloat('##,###,##0.00', 0);
end;

procedure TQRListFormIT.ZnesekPop_2Print(sender: TObject; var Value: string);
var P : Double;
begin
  if (Recepcija_prm = 'BLED_GHT') OR
     (Recepcija_prm = 'PALACE') OR
     (Recepcija_prm = 'OLIMJE') OR
     (Recepcija_prm = 'LARIX') OR
     (Recepcija_prm = 'CATEZ') OR
     (Recepcija_prm = 'DELFIN') OR
     (Recepcija_prm = 'FDRIA') OR
     (Recepcija_prm = 'HIT') then
    P := (-1) * Popust_2
  else
    P := Popust_2;

  if DevizniPrikaz_prm AND dmOdjava.DeviznaCena then begin
    if EuroAktiven_prm then   { euro - teèajnica }
      P := P * dmOdjava.Tecaj
    else
      P := P / dmOdjava.Tecaj;
  end;

  Value := FormatFloat('##,###,##0.00', P{opust_2});

  if dmOdjava.tblRacuni['TIP_PLACILO_ID']=1 then
    Value := FormatFloat('##,###,##0.00', 0);
end;

procedure TQRListFormIT.ZnesekPop_3Print(sender: TObject; var Value: string);
var P : Double;
begin
  if (Recepcija_prm = 'BLED_GHT') OR
     (Recepcija_prm = 'PALACE') OR
     (Recepcija_prm = 'OLIMJE') OR
     (Recepcija_prm = 'LARIX') OR
     (Recepcija_prm = 'CATEZ') OR
     (Recepcija_prm = 'DELFIN') OR
     (Recepcija_prm = 'FDRIA') OR
     (Recepcija_prm = 'HIT') then
    P := (-1) * Popust_3
  else
    P := Popust_3;

  if DevizniPrikaz_prm AND dmOdjava.DeviznaCena then begin
    if EuroAktiven_prm then   { euro - teèajnica }
      P := P * dmOdjava.Tecaj
    else
      P := P / dmOdjava.Tecaj;
  end;

  Value := FormatFloat('##,###,##0.00', P{opust_3});

  if dmOdjava.tblRacuni['TIP_PLACILO_ID']=1 then
    Value := FormatFloat('##,###,##0.00', 0);
end;

procedure TQRListFormIT.ZnesekPop_4Print(sender: TObject; var Value: string);
var P : Double;
begin
  if (Recepcija_prm = 'BLED_GHT') OR
     (Recepcija_prm = 'PALACE') OR
     (Recepcija_prm = 'OLIMJE') OR
     (Recepcija_prm = 'LARIX') OR
     (Recepcija_prm = 'CATEZ') OR
     (Recepcija_prm = 'DELFIN') OR
     (Recepcija_prm = 'FDRIA') OR
     (Recepcija_prm = 'HIT') then
    P := (-1) * Popust_4
  else
    P := Popust_4;

  if DevizniPrikaz_prm AND dmOdjava.DeviznaCena then begin
    if EuroAktiven_prm then   { euro - teèajnica }
      P := P * dmOdjava.Tecaj
    else
      P := P / dmOdjava.Tecaj;
  end;

  Value := FormatFloat('##,###,##0.00', P{opust_4});

  if dmOdjava.tblRacuni['TIP_PLACILO_ID']=1 then
    Value := FormatFloat('##,###,##0.00', 0);
end;

procedure TQRListFormIT.PlacanoInPopustiSkoziVmesneRacune;
var
  ZnPop1,P_Pop1,
  ZnPop2,P_Pop2,
  ZnPop3,P_Pop3,
  ZnPop4,P_Pop4 : Double;
begin
  ZnPop1 := 0;
  P_Pop1 := 999;
  ZnPop2 := 0;
  P_Pop2 := 999;
  ZnPop3 := 0;
  P_Pop3 := 999;
  ZnPop4 := 0;
  P_Pop4 := 999;

  ZnesekSkupaj := 0;
  ZnesekZePlacano := 0;
  Popust_1 := 0;
  Popust_2 := 0;
  Popust_3 := 0;
  Popust_4 := 0;

  with dmOdjava do begin
    try
      dmSQL.Query('select RACUN_ZAP,STATUS,ZNESEK_RACUNA,STARI_DOLG,DOLG_RACUNA,'+
                         'PROC_POPUST_1,VR_PROC_POPUST_1,ZNESEK_POPUST_1,'+
                         'PROC_POPUST_2,VR_PROC_POPUST_2,ZNESEK_POPUST_2,'+
                         'PROC_POPUST_3,VR_PROC_POPUST_3,ZNESEK_POPUST_3,'+
                         'PROC_POPUST_4,VR_PROC_POPUST_4,ZNESEK_POPUST_4 '+
                  'from RACUNI where RACUN_ID='+
                  IntToStr(tblRacuniRACUN_ID.AsInteger), 'dbRecepc');

      while not dmSQL.SQL.Eof do begin
        if JeStorno OR
           ((not JeStorno) AND (dmSQL.SQL.FieldByName('STATUS').AsInteger <> 3)) then begin

          ZnesekSkupaj := ZnesekSkupaj + (dmSQL.SQL.FieldByName('ZNESEK_RACUNA').AsFloat-
                                          dmSQL.SQL.FieldByName('STARI_DOLG').AsFloat);

          if dmSQL.SQL.FieldByName('RACUN_ZAP').AsInteger <> 0 then
            ZnesekZePlacano := ZnesekZePlacano + (dmSQL.SQL.FieldByName('ZNESEK_RACUNA').AsFloat-
                                                  dmSQL.SQL.FieldByName('DOLG_RACUNA').AsFloat);


          Popust_1 :=  Popust_1 + (dmSQL.SQL.FieldByName('VR_PROC_POPUST_1').AsFloat +
                                   dmSQL.SQL.FieldByName('ZNESEK_POPUST_1').AsFloat);
          Popust_2 :=  Popust_2 + (dmSQL.SQL.FieldByName('VR_PROC_POPUST_2').AsFloat +
                                   dmSQL.SQL.FieldByName('ZNESEK_POPUST_2').AsFloat);
          Popust_3 :=  Popust_3 + (dmSQL.SQL.FieldByName('VR_PROC_POPUST_3').AsFloat +
                                   dmSQL.SQL.FieldByName('ZNESEK_POPUST_3').AsFloat);
          Popust_4 :=  Popust_4 + (dmSQL.SQL.FieldByName('VR_PROC_POPUST_4').AsFloat +
                                   dmSQL.SQL.FieldByName('ZNESEK_POPUST_4').AsFloat);

          ZnPop1 := ZnPop1 + dmSQL.SQL.FieldByName('ZNESEK_POPUST_1').AsFloat;
          ZnPop2 := ZnPop2 + dmSQL.SQL.FieldByName('ZNESEK_POPUST_2').AsFloat;
          ZnPop3 := ZnPop3 + dmSQL.SQL.FieldByName('ZNESEK_POPUST_3').AsFloat;
          ZnPop4 := ZnPop4 + dmSQL.SQL.FieldByName('ZNESEK_POPUST_4').AsFloat;

          if (P_Pop1=999) then begin
            Pr_Pop_1 := dmSQL.SQL.FieldByName('PROC_POPUST_1').AsFloat;
            P_Pop1 := Pr_Pop_1;
          end
          else if P_Pop1<>dmSQL.SQL.FieldByName('PROC_POPUST_1').AsFloat then
            Pr_Pop_1 := 0;

          if (P_Pop2=999) then begin
            Pr_Pop_2 := dmSQL.SQL.FieldByName('PROC_POPUST_2').AsFloat;
            P_Pop2 := Pr_Pop_2;
          end
          else if P_Pop2<>dmSQL.SQL.FieldByName('PROC_POPUST_2').AsFloat then
            Pr_Pop_2 := 0;

          if (P_Pop3=999) then begin
            Pr_Pop_3 := dmSQL.SQL.FieldByName('PROC_POPUST_3').AsFloat;
            P_Pop3 := Pr_Pop_3;
          end
          else if P_Pop3<>dmSQL.SQL.FieldByName('PROC_POPUST_3').AsFloat then
            Pr_Pop_3 := 0;

          if (P_Pop4=999) then begin
            Pr_Pop_4 := dmSQL.SQL.FieldByName('PROC_POPUST_4').AsFloat;
            P_Pop4 := Pr_Pop_4;
          end
          else if P_Pop4<>dmSQL.SQL.FieldByName('PROC_POPUST_4').AsFloat then
            Pr_Pop_4 := 0;

        end;

        dmSQL.SQL.Next;
      end;

      if ZnPop1<>0 then Pr_Pop_1 := 0;
      if ZnPop2<>0 then Pr_Pop_2 := 0;
      if ZnPop3<>0 then Pr_Pop_3 := 0;
      if ZnPop4<>0 then Pr_Pop_4 := 0;

      ZnesekZePlacano := - ZnesekZePlacano;

    except
    end;
  end;
end;

procedure TQRListFormIT.ZneskiRacunaBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);

  function PostaviNazivPopusta(Popust_id : LongInt; Naziv : string) : string;
  var
    TujiNaziv : string;
  begin
    Result := Naziv;

    if JezikovnaSkupina_prm AND (dmOdjava.tblRacuniJEZIK_SK.AsInteger>1) then begin
      TujiNaziv := TujiNazivStoritve(dmOdjava.tblRacuniJEZIK_SK.AsInteger,
                                     Popusti, Popust_id);
      if TujiNaziv <> '' then
        Result := TujiNaziv
      else
        Result := Naziv;
    end;
  end;

  procedure PostaviVidnostPopustov;
  var
    ObstajaPopust : boolean;
  begin
    with dmOdjava do begin
      if (tblRacuni['POPUST_ID_1'] <> Null) OR
         (tblRacuni['POPUST_ID_2'] <> Null) OR
         (tblRacuni['POPUST_ID_3'] <> Null) OR
         (tblRacuni['POPUST_ID_4'] <> Null) then
        ObstajaPopust := true
      else
        ObstajaPopust := false;



      if (Recepcija_prm <> 'UNIOR') AND
         (Recepcija_prm <> 'PALACE') AND
         (Recepcija_prm <> 'OLIMJE') AND
         (Recepcija_prm <> 'KRKA_ZDR') AND
         (Recepcija_prm <> 'LARIX') AND
         (Recepcija_prm <> 'CATEZ') AND
         (Recepcija_prm <> 'DELFIN') AND
         (Recepcija_prm <> 'FDRIA') AND
         (Recepcija_prm <> 'HIT') AND
         (Recepcija_prm <> 'BLED_GHT') then begin
        if ObstajaPopust then
          lblPopust.Enabled := true
        else

          lblPopust.Enabled := false;
      end
      else
        lblPopust.Enabled := false;


      if tblRacuni['POPUST_ID_1'] <> Null then begin
        NazivPop_1.Enabled := true;
        NazivPop_1.Caption := PostaviNazivPopusta(tblRacuniPOPUST_ID_1.AsInteger,
                                                  tblRacuniNazivPopusta_1.AsString);
        ZnesekPop_1.Enabled := true;
        if Pr_Pop_1<>0 then
          ProcPop_1.Enabled := true
        else
          ProcPop_1.Enabled := false;
      end
      else begin
        NazivPop_1.Enabled := false;
        NazivPop_1.Caption := '';
        ZnesekPop_1.Enabled := false;
        ProcPop_1.Enabled := false;
      end;

      if tblRacuni['POPUST_ID_2'] <> Null then begin
        NazivPop_2.Enabled := true;
        NazivPop_2.Caption := PostaviNazivPopusta(tblRacuniPOPUST_ID_2.AsInteger,
                                                  tblRacuniNazivPopusta_2.AsString);
        ZnesekPop_2.Enabled := true;
        if Pr_Pop_2<>0 then
          ProcPop_2.Enabled := true
        else
          ProcPop_2.Enabled := false;
      end
      else begin
        NazivPop_2.Enabled := false;
        NazivPop_2.Caption := '';
        ZnesekPop_2.Enabled := false;
        ProcPop_2.Enabled := false;
      end;

      if tblRacuni['POPUST_ID_3'] <> Null then begin
        NazivPop_3.Enabled := true;
        NazivPop_3.Caption := PostaviNazivPopusta(tblRacuniPOPUST_ID_3.AsInteger,
                                                  tblRacuniNazivPopusta_3.AsString);
        ZnesekPop_3.Enabled := true;
        if Pr_Pop_3<>0 then
          ProcPop_3.Enabled := true
        else
          ProcPop_3.Enabled := false;
      end
      else begin
        NazivPop_3.Enabled := false;
        NazivPop_3.Caption := '';
        ZnesekPop_3.Enabled := false;
        ProcPop_3.Enabled := false;
      end;

      if tblRacuni['POPUST_ID_4'] <> Null then begin
        NazivPop_4.Enabled := true;
        NazivPop_4.Caption := PostaviNazivPopusta(tblRacuniPOPUST_ID_4.AsInteger,
                                                  tblRacuniNazivPopusta_4.AsString);
        ZnesekPop_4.Enabled := true;
        if Pr_Pop_4<>0 then
          ProcPop_4.Enabled := true
        else
          ProcPop_4.Enabled := false;
      end
      else begin
        NazivPop_4.Enabled := false;
        NazivPop_4.Caption := '';
        ZnesekPop_4.Enabled := false;
        ProcPop_4.Enabled := false;
      end;


      if ObstajaPopust then begin
        QRShape5.Enabled := true;
        lblSkupaj.Enabled := true;
        SkapajStorZn.Enabled := true;
        ZneskiRacuna.Height := 100;
      end
      else begin
        QRShape5.Enabled := false;
        lblSkupaj.Enabled := false;
        SkapajStorZn.Enabled := false;
        ZneskiRacuna.Height := 26;
      end;
    end;
  end;

  function AkontacijaRacuna : double;
  begin
    with dmOdjava do begin
      Result := 0;
      try
        {if Koncni then
          dmSQL.Query('select SUM(RACUNI_PLACILA.ZNESEK) as Znesek from RACUNI_PLACILA '+
                       'where RACUN_ID='+IntToStr(tblRacuniRACUN_ID.AsInteger)+
                        ' and REZERVACIJA_ID<>0', 'dbRecepc')
        else}
          dmSQL.Query('select SUM(RACUNI_PLACILA.ZNESEK) as Znesek from RACUNI_PLACILA '+
                       'where RACUN_ID='+IntToStr(tblRacuniRACUN_ID.AsInteger)+
                        ' and RACUN_ZAP='+IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                        ' and DATUM_UPDATE is not NULL '+
                        ' and REZERVACIJA_ID<>0', 'dbRecepc');

        if not dmSQL.SQL.Eof then
          Result := dmSQL.SQL.FieldByName('ZNESEK').AsFloat;
      except
      end;
    end;
  end;

begin
  NazivPop_1.Enabled := true;
  NazivPop_2.Enabled := true;
  NazivPop_3.Enabled := true;
  NazivPop_4.Enabled := true;

  ZnesekPop_1.Enabled := true;
  ZnesekPop_2.Enabled := true;
  ZnesekPop_3.Enabled := true;
  ZnesekPop_4.Enabled := true;

  Pr_Pop_1 := 0;
  Pr_Pop_2 := 0;
  Pr_Pop_3 := 0;
  Pr_Pop_4 := 0;

  with dmOdjava do begin
    if AvansJeRacun_prm then
      Akontacija := 0
    else
      Akontacija := AkontacijaRacuna;

    if Koncni then
      PlacanoInPopustiSkoziVmesneRacune

    else begin
      ZnesekSkupaj := tblRacuniZNESEK_RACUNA.AsFloat-tblRacuniSTARI_DOLG.AsFloat;
      ZnesekZePlacano := tblRacuniSTARI_DOLG.value;
      Popust_1 := (tblRacuniVR_PROC_POPUST_1.AsFloat + tblRacuniZNESEK_POPUST_1.AsFloat);
      Popust_2 := (tblRacuniVR_PROC_POPUST_2.AsFloat + tblRacuniZNESEK_POPUST_2.AsFloat);
      Popust_3 := (tblRacuniVR_PROC_POPUST_3.AsFloat + tblRacuniZNESEK_POPUST_3.AsFloat);
      Popust_4 := (tblRacuniVR_PROC_POPUST_4.AsFloat + tblRacuniZNESEK_POPUST_4.AsFloat);

      if tblRacuniZNESEK_POPUST_1.AsFloat=0 then
        Pr_Pop_1 := tblRacuniPROC_POPUST_1.AsFloat;
      if tblRacuniZNESEK_POPUST_2.AsFloat=0 then
        Pr_Pop_2 := tblRacuniPROC_POPUST_2.AsFloat;
      if tblRacuniZNESEK_POPUST_3.AsFloat=0 then
        Pr_Pop_3 := tblRacuniPROC_POPUST_3.AsFloat;
      if tblRacuniZNESEK_POPUST_4.AsFloat=0 then
        Pr_Pop_4 := tblRacuniPROC_POPUST_4.AsFloat;
    end;

    if (ZnesekZePlacano <> 0) OR (Akontacija <> 0) then begin
      lblZePlacano.Enabled := true;
      ZePlacanoZn.Enabled := true;
    end
    else begin
      lblZePlacano.Enabled := false;
      ZePlacanoZn.Enabled := false;
    end;


    if tblRacuniDOLG_RACUNA.AsFloat <> 0 then begin
      lblDolgRacuna.Enabled := true;
      DolgRacunaZn.Enabled := true;
    end
    else begin
      lblDolgRacuna.Enabled := false;
      DolgRacunaZn.Enabled := false;
    end;

    if DevizniPrikaz_prm AND dmOdjava.DeviznaCena then begin
      DevizniZnesek.Enabled := true;
      Valuta.Enabled := true;
      ValutaS.Enabled := true;
    end
    else if PrikazDeviznaCena AND
           (not (PrenosEuro_prm AND (tblRacuniDATUM_RACUNA.AsDateTime > EuroDatum_prm) AND (Valuta_id = SifraTolar) )) then begin
    {if DeviznaCena then begin}
      DevizniZnesek.Enabled := true;
      Valuta.Enabled := true;
      ValutaS.Enabled := true{false};
    end
    else begin
      DevizniZnesek.Enabled := false;
      Valuta.Enabled := false;
      ValutaS.Enabled := true{false};
    end;


    PostaviVidnostPopustov;

    if Recepcija_prm = 'ZDR_DOM' then begin
      lblPlacilo.Enabled := false;
      ZnesekRac.Enabled := false;
      DevizniZnesek.Enabled := false;
      Valuta.Enabled := false;
      ValutaS.Enabled := false;
    end;
  end;

  QRLabel68.Enabled := lblPopust.Enabled;
  QRLabel69.Enabled := NazivPop_1.Enabled;
  QRLabel70.Enabled := NazivPop_2.Enabled;
  QRLabel71.Enabled := NazivPop_3.Enabled;
  QRLabel72.Enabled := NazivPop_4.Enabled;

  QRLabel69.Caption := NazivPop_1.Caption;
  QRLabel70.Caption := NazivPop_2.Caption;
  QRLabel71.Caption := NazivPop_3.Caption;
  QRLabel72.Caption := NazivPop_4.Caption;

  QRLabel73.Enabled := ZnesekPop_1.Enabled;
  QRLabel74.Enabled := ZnesekPop_2.Enabled;
  QRLabel75.Enabled := ZnesekPop_3.Enabled;
  QRLabel76.Enabled := ZnesekPop_4.Enabled;

  QRLabel77.Enabled := ProcPop_1.Enabled;
  QRLabel78.Enabled := ProcPop_2.Enabled;
  QRLabel79.Enabled := ProcPop_3.Enabled;
  QRLabel80.Enabled := ProcPop_4.Enabled;

  QRLabel83.Enabled := lblZePlacano.Enabled;
  QRLabel85.Enabled := ZePlacanoZn.Enabled;
  QRLabel91.Enabled := lblDolgRacuna.Enabled;
  QRDBText42.Enabled := DolgRacunaZn.Enabled;
  QRLabel88.Enabled := DevizniZnesek.Enabled;
  QRLabel89.Enabled := Valuta.Enabled;
  QRLabel87.Enabled := ValutaS.Enabled
end;

procedure TQRListFormIT.SkapajStoritvePrint(sender: TObject;
  var Value: String);
var
  Vrednost : Double;
begin
  with dmOdjava do begin
    Vrednost := ZnesekSkupaj+Popust_1+Popust_2+Popust_3+Popust_4;
    if DevizniPrikaz_prm AND dmOdjava.DeviznaCena then begin
      if EuroAktiven_prm then   { euro - teèajnica }
        Vrednost := Vrednost * Tecaj
      else
        Vrednost := Vrednost / Tecaj;
    end;

    Value := FormatFloat('##,###,##0.00', Vrednost);
  end;

  if dmOdjava.tblRacuni['TIP_PLACILO_ID']=1 then
    Value := FormatFloat('##,###,##0.00', 0);
end;

procedure TQRListFormIT.SkapajStorZnPrint(sender: TObject;
  var Value: String);
var
  Vrednost : Double;
begin
  with dmOdjava do begin
    Vrednost := ZnesekSkupaj;
    if DevizniPrikaz_prm AND dmOdjava.DeviznaCena then begin
      if EuroAktiven_prm then   { euro - teèajnica }
        Vrednost := Vrednost * Tecaj
      else
        Vrednost := Vrednost / Tecaj;
    end;

    Value := FormatFloat('##,###,##0.00', Vrednost);
  end;

  if dmOdjava.tblRacuni['TIP_PLACILO_ID']=1 then
    Value := FormatFloat('##,###,##0.00', 0);
end;

procedure TQRListFormIT.ZePlacanoZnPrint(sender: TObject; var Value: string);
var
  Vrednost : Double;
begin
  with dmOdjava do begin
    Vrednost := ABS(Akontacija - ZnesekZePlacano);
    if DevizniPrikaz_prm AND dmOdjava.DeviznaCena then begin
      if EuroAktiven_prm then   { euro - teèajnica }
        Vrednost := Vrednost * Tecaj
      else
        Vrednost := Vrednost / Tecaj;
    end;

    Value := FormatFloat('##,###,##0.00', Vrednost);
  end;

  if dmOdjava.tblRacuni['TIP_PLACILO_ID']=1 then
    Value := FormatFloat('##,###,##0.00', 0);
end;

procedure TQRListFormIT.ZnesekRacPrint(sender: TObject; var Value: string);
var
  Vrednost : Double;
begin
  with dmOdjava do begin
    Vrednost := tblRacuniZNESEK_RACUNA.AsFloat-Akontacija;
    if DevizniPrikaz_prm AND dmOdjava.DeviznaCena then begin
      if EuroAktiven_prm then   { euro - teèajnica }
        Vrednost := Vrednost * Tecaj
      else
        Vrednost := Vrednost / Tecaj;
    end;

    Value := FormatFloat('##,###,##0.00', Vrednost);
  end;

  if dmOdjava.tblRacuni['TIP_PLACILO_ID']=1 then
    Value := FormatFloat('##,###,##0.00', 0);
end;

procedure TQRListFormIT.DevizniZnesekPrint(sender: TObject;
  var Value: String);
begin
  with dmOdjava do
    if DevizniPrikaz_prm AND dmOdjava.DeviznaCena then
      Value := FormatFloat('##,###,##0.00', tblRacuniZNESEK_RACUNA.AsFloat-Akontacija)

    else if PrikazDeviznaCena then begin
      if EuroAktiven_prm then   { euro - teèajnica }
        Value := FormatFloat('##,###,##0.00', (tblRacuniZNESEK_RACUNA.AsFloat-Akontacija)  * Tecaj)
      else
        Value := FormatFloat('##,###,##0.00', (tblRacuniZNESEK_RACUNA.AsFloat-Akontacija)  / Tecaj);
    end;

  if dmOdjava.tblRacuni['TIP_PLACILO_ID']=1 then
    Value := FormatFloat('##,###,##0.00', 0);
end;

procedure TQRListFormIT.ValutaPrint(sender: TObject; var Value: String);
begin
  with dmOdjava do
    if DevizniPrikaz_prm AND dmOdjava.DeviznaCena then
      Value := SIT_str

    else if PrikazDeviznaCena then
      Value := OznakaValute;
end;

procedure TQRListFormIT.ValutaSPrint(sender: TObject; var Value: String);
begin
  with dmOdjava do
    if DevizniPrikaz_prm AND dmOdjava.DeviznaCena then
      Value := OznakaValute

    else
      Value := SIT_str;
end;

procedure TQRListFormIT.DolgRacunaZnPrint(sender: TObject;
  var Value: String);
var
  Vrednost : Double;
begin
  with dmOdjava do
    if DevizniPrikaz_prm AND dmOdjava.DeviznaCena then begin
      if EuroAktiven_prm then   { euro - teèajnica }
        Value := FormatFloat('##,###,##0.00', tblRacuniDOLG_RACUNA.AsFloat * Tecaj)
      else
        Value := FormatFloat('##,###,##0.00', tblRacuniDOLG_RACUNA.AsFloat / Tecaj);
    end;

  if dmOdjava.tblRacuni['TIP_PLACILO_ID']=1 then
    Value := FormatFloat('##,###,##0.00', 0);
end;

procedure TQRListFormIT.lblZePlacanoPrint(sender: TObject; var Value: string);
var
  OK : boolean;
begin
  with dmOdjava do

    if (Akontacija - ZnesekZePlacano) > 0 then
      Value := PostaviTUJI(tblRacuniJEZIK_SK.AsInteger, 7, OK)
    else
      Value := PostaviTUJI(tblRacuniJEZIK_SK.AsInteger, 8, OK);

    if not OK then begin
      if (Akontacija - ZnesekZePlacano) > 0 then
        Value := 'Že plaèano'
      else
        Value := 'Dolg';
    end;
end;

procedure TQRListFormIT.lblDolgRacunaPrint(sender: TObject;
  var Value: String);
begin
 { with dmOdjava do
    if tblRacuniDOLG_RACUNA.AsFloat > 0 then
      Value := 'Dolg raèuna'
    else
      Value := 'V dobro'; }
end;

function TQRListFormIT.PodatkiSlipEmaOK(StevRac:LongInt; var e1,e2,e3,e4,e5,e6,e7,e8,e9:String) : boolean;
var LTekst : String;
    LZacetek : Integer;
begin
  Result := false;
  if JeStorno then
    dmSQL.Query('select SLIP_PRINT from SLIP_EMA where STEVILKA_RACUNA = '+IntToStr(StevRac)+
                 '  and PROJEKT_ID = 2 and USPELO = ''ST''', 'dbRecepc')
  else
    dmSQL.Query('select SLIP_PRINT from SLIP_EMA where STEVILKA_RACUNA = '+IntToStr(StevRac)+
                 '  and PROJEKT_ID = 2 and USPELO = ''DA''', 'dbRecepc');

  if (not dmSQL.Prazno) then begin
    LTekst := dmSQL.SQL.FieldByName('SLIP_PRINT').AsString;

    LZacetek := pos('|P',LTekst);
    DelFirst(LTekst,LZacetek+1);
    LZacetek := pos('|P',LTekst);
    DelFirst(LTekst,LZacetek+1);
    LZacetek := pos('|P',LTekst);
    DelFirst(LTekst,LZacetek+1);
    LZacetek := pos('|P',LTekst);
    e1 := copy(LTekst,1,LZacetek-1);
    DelFirst(LTekst,LZacetek+1);
    LZacetek := pos('|P',LTekst);
    e2 := copy(LTekst,1,LZacetek-1);
    DelFirst(LTekst,LZacetek+1);
    LZacetek := pos('|P',LTekst);
    e3 := copy(LTekst,1,LZacetek-1);
    DelFirst(LTekst,LZacetek+1);
    LZacetek := pos('|W',LTekst);
    DelFirst(LTekst,LZacetek+1);
    LZacetek := pos('|B',LTekst);
    e4 := copy(LTekst,1,LZacetek-1);
    DelFirst(LTekst,LZacetek+1);
    LZacetek := pos('|P',LTekst);
    e5 := copy(LTekst,1,LZacetek-1);
    DelFirst(LTekst,LZacetek+1);
    LZacetek := pos('|W',LTekst);
    e6 := copy(LTekst,1,LZacetek-1);
    DelFirst(LTekst,LZacetek+1);
    LZacetek := pos('|P',LTekst);
    e7 := copy(LTekst,1,LZacetek-1);
    DelFirst(LTekst,LZacetek+1);
    LZacetek := pos('|P',LTekst);
    DelFirst(LTekst,LZacetek+1);
    LZacetek := pos('|P',LTekst);
    e8 := copy(LTekst,1,LZacetek-1);
    DelFirst(LTekst,LZacetek+1);
    e9 := copy(LTekst,1,Length(LTekst)-1);

    Result := true;
  end;
end;

procedure TQRListFormIT.Detail_placilaBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
var
  e1,e2,e3,e4,e5,e6,e7,e8,e9:String;
begin
  ChildBand4.Enabled := false;

  if JeStorno OR ((not JeStorno) AND (sqlRacuni_placila['STATUS'] <> 3)) then
    PrintBand := true
  else
    PrintBand := false;

  if DeviznaPlacila_prm then
    QRDBTextValuta.Enabled := true
  else
    QRDBTextValuta.Enabled := false;

  if (sqlRacuni_placilaZAVEZANEC.AsInteger = 1) AND (sqlRacuni_placilaTIP_PARTNER.AsInteger <> TipKreditor_prm) AND
     (Recepcija_prm <> 'HIT') AND (sqlRacuni_placilaZNESEK.AsFloat <> sqlRacuni_placilaNETO_ZNESEK.AsFloat) then begin
    QRDBText11.Enabled := true;
    QRLabel5.Enabled := true;
    QRLabel5.Caption := FloatToStr(sqlRacuni_placilaPROVIZIJA.AsFloat) + '%';
  end
  else begin
    QRDBText11.Enabled := false;
    QRLabel5.Enabled := false;
    QRLabel5.Caption := '';
  end;

  QRDBText39.Enabled := QRDBText11.Enabled;
  QRLabel90.Enabled := QRLabel5.Enabled;
  QRLabel90.Caption := QRLabel5.Caption;


  if PlaciloCek_prm <> 0 then begin
    QRDBSifP.Enabled := sqlRacuni_placilaTIP_PLACILO_ID.AsInteger = PlaciloCek_prm;
    if sqlRacuni_placilaTIP_PLACILO_ID.AsInteger = PlaciloCek_prm then begin
      QRDBText11.Enabled := true;
      QRLabel5.Enabled := false;
    end;
  end;

  if Obdelaj_EMA_prm AND PrintBand AND (sqlRacuni_placilaSTEVILKA_RACUNA_EMA.AsInteger<>0) then begin
    if PodatkiSlipEmaOK(sqlRacuni_placilaSTEVILKA_RACUNA_EMA.AsInteger, e1,e2,e3,e4,e5,e6,e7,e8,e9) then begin
      ChildBand4.Enabled := True;
      ema1.Caption := e1;
      ema2.Caption := e2;
      ema3.Caption := e3;
      ema4.Caption := e4;
      ema5.Caption := e5;
      ema6.Caption := e6;
      ema7.Caption := e7;
      ema8.Caption := e8;
      ema9.Caption := e9;
    end;
  end;
end;

procedure TQRListFormIT.QRDBText11Print(sender: TObject; var Value: String);
begin
  if sqlRacuni_placilaTIP_PLACILO_ID.AsInteger = PlaciloCek_prm then
    Value := sqlRacuni_placilaDATUM_UPDATE.AsString;

  if dmOdjava.tblRacuni['TIP_PLACILO_ID']=1 then
    Value := FormatFloat('##,###,##0.00', 0);
end;

procedure TQRListFormIT.QRDBTextBiva_odPrint(sender: TObject;
  var Value: String);
begin
  if (Recepcija_prm <> 'HIT') AND (Recepcija_prm <> 'LARIX') then begin
    if Koncni then
    {if dmOdjava.tblRacuniRACUN_ZAP.value = 0 then}
      Value := DateToStr(Int(dmOdjava.tblRacuniBivaOd.Value))
    else
      Value := dmOdjava.tblRacuni['DATUM_OD'];
  end;

  if (dmOdjava.tblRacuni['DATUM_OD_IZP'] <> null) AND (dmOdjava.tblRacuni['DATUM_DO_IZP'] <> null) then
    Value := DateToStr(dmOdjava.tblRacuniDATUM_OD_IZP.AsDateTime);
end;

procedure TQRListFormIT.QRDBTextBiva_doPrint(sender: TObject;
  var Value: string);
begin
  if (Recepcija_prm <> 'HIT') AND (Recepcija_prm <> 'LARIX') then
    {if dmOdjava.tblRacuniRACUN_ZAP.value = 0 then}
      Value := dmOdjava.tblRacuni['DATUM_DO'];

  if (dmOdjava.tblRacuni['DATUM_OD_IZP'] <> null) AND (dmOdjava.tblRacuni['DATUM_DO_IZP'] <> null) then
    Value := DateToStr(dmOdjava.tblRacuniDATUM_DO_IZP.AsDateTime);
end;

procedure TQRListFormIT.ImeReceptorja_1Print(sender: TObject; var Value: string);
begin
  {Value := dmOdjava.ImeTekoceOsebe;}
  Value := NazivOsebja(dmOdjava.tblRacuni['OSEBA_ID']);
end;

procedure TQRListFormIT.ImeGosta_1Print(sender: TObject; var Value: string);
var
  Titula : string;
begin
  if ((Recepcija_prm = 'BLED_GHT')OR(Recepcija_prm = 'UNIOR')OR(Recepcija_prm = 'OLIMJE')OR(Recepcija_prm='CATEZ')OR(Recepcija_prm='DELFIN')OR(Recepcija_prm='FDRIA')OR
      (Recepcija_prm = 'PALACE')OR(Recepcija_prm = 'KRKA_ZDR')OR(Recepcija_prm = 'HIT')OR(Recepcija_prm = 'LARIX')OR(Recepcija_prm = 'DOBRNA')) AND
     (dmOdjava.tblRacuniImeGosta.AsString = dmOdjava.ImeGosta_1) then begin
    Titula := Trim(TitulaGosta(dmOdjava.tblRacuniGOST_ID.Value));

    if Titula <> '' then
      Value := Titula + '  ' + dmOdjava.ImeGosta_1
    else
      Value := dmOdjava.ImeGosta_1;
  end
  else
    Value := dmOdjava.ImeGosta_1;
end;

procedure TQRListFormIT.ImeGosta_2Print(sender: TObject;
  var Value: string);
begin
  {if RacunDZ_prm AND ( (dmOdjava.tblRacuniDAVCNAST.AsString<>'') OR
                       ((dmOdjava.tblRacuniTIP_PLACILO_ID.AsInteger=0) AND (dmOdjava.tblRacuniPARTNER_ID.AsInteger<>0)) ) then}
  if RacunDZ_prm AND (dmOdjava.tblRacuniDAVCNAST.AsString<>'') then
    Value := dmOdjava.tblRacuniNAZIV_PARTNER.AsString
  else
    Value := dmOdjava.ImeGosta_2;
end;

procedure TQRListFormIT.ImeGosta_3Print(sender: TObject; var Value: String);
begin
  Value := dmOdjava.tblRacuniNASLOV_PARTNER.AsString;
end;

procedure TQRListFormIT.ImeGosta_4Print(sender: TObject; var Value: String);
begin
  Value := Trim(dmOdjava.tblRacuniKRAJ_PARTNER.AsString) + '   - ' + IdSt_str + dmOdjava.tblRacuniDAVCNAST.AsString;
end;

procedure TQRListFormIT.ImeGosta_1HPrint(sender: TObject; var Value: String);
var
  Titula : string;
begin
  if dmOdjava.tblRacuniImeGosta.AsString = dmOdjava.ImeGosta_1 then begin
    Titula := Trim(TitulaGosta(dmOdjava.tblRacuniGOST_ID.Value));

    if Titula <> '' then
      Value := Titula + '  ' + dmOdjava.ImeGosta_1
    else
      Value := dmOdjava.ImeGosta_1;
  end
  else
    Value := dmOdjava.ImeGosta_1;


{  if (dmOdjava.tblRacuniImeGosta.AsString <> dmOdjava.ImeGosta_1) AND
     (frmNosilec.rgD_P.ItemIndex = 1) then
    Value := dmOdjava.ImeGosta_1

  else begin
    Titula := Trim(TitulaGosta(dmOdjava.tblRacuniGOST_ID.Value));

    if Titula <> '' then
      Value := Titula + '  ' + dmOdjava.tblRacuniImeGosta.AsString
    else
      Value := dmOdjava.tblRacuniImeGosta.AsString;
  end; }
end;

procedure TQRListFormIT.ImeGosta_2HPrint(sender: TObject; var Value: String);
begin
  if RacunDZ_prm AND ( (dmOdjava.tblRacuniDAVCNAST.AsString<>'') {OR
                       ((dmOdjava.tblRacuniTIP_PLACILO_ID.AsInteger=0) AND (dmOdjava.tblRacuniPARTNER_ID.AsInteger<>0))} ) then
    Value := dmOdjava.tblRacuniNAZIV_PARTNER.AsString
  else
    Value := dmOdjava.ImeGosta_2;

 { if (dmOdjava.tblRacuniImeGosta.AsString = dmOdjava.ImeGosta_1) OR
     ((dmOdjava.tblRacuniImeGosta.AsString <> dmOdjava.ImeGosta_1) AND
      (frmNosilec.rgD_P.ItemIndex = 1)) then
    Value := dmOdjava.ImeGosta_2
  else
    Value := dmOdjava.ImeGosta_1; }
end;

procedure TQRListFormIT.ImeGosta_3HPrint(sender: TObject; var Value: String);
begin
  Value := dmOdjava.tblRacuniNASLOV_PARTNER.AsString;

  {if (dmOdjava.tblRacuniImeGosta.AsString = dmOdjava.ImeGosta_1) OR
     ((dmOdjava.tblRacuniImeGosta.AsString <> dmOdjava.ImeGosta_1) AND
      (frmNosilec.rgD_P.ItemIndex = 1)) then
    Value := ''
  else
    Value := dmOdjava.ImeGosta_2;}
end;

procedure TQRListFormIT.ImeGosta_4HPrint(sender: TObject; var Value: String);
begin
  Value := Trim(dmOdjava.tblRacuniKRAJ_PARTNER.AsString) + '   - ' + IdSt_str + dmOdjava.tblRacuniDAVCNAST.AsString;
end;

procedure TQRListFormIT.sqlRacuni_storitveCalcFields(DataSet: TDataSet);
var
  TujiNaziv : string;
begin
  {sqlRacuni_storitve['ZnesekStoritve'] := sqlRacuni_storitveCENA_SIT.AsFloat *
                                          sqlRacuni_storitveKOLICINA.AsFloat;}

  if DevizniPrikaz_prm AND dmOdjava.DeviznaCena then
    sqlRacuni_storitve['ZnesekStoritve'] := sqlRacuni_storitveZNESEKVLT.AsFloat
  else
    sqlRacuni_storitve['ZnesekStoritve'] := sqlRacuni_storitveZNESEK.AsFloat;

  if sqlRacuni_storitveKOLICINA.AsFloat<>0 then
    sqlRacuni_storitve['CenaStoritve'] := sqlRacuni_storitveZnesekStoritve.AsFloat /
                                          sqlRacuni_storitveKOLICINA.AsFloat
  else
    sqlRacuni_storitve['CenaStoritve'] := 0;


  if GastroNaziv_prm AND (sqlRacuni_storitveVRSTA_STORITVE.AsInteger = Gastro) then
    sqlRacuni_storitve['NazivStoritve'] := Trim(NazivObrata(sqlRacuni_storitveCENIK_AI.AsInteger)) + ' - '
  else
    sqlRacuni_storitve['NazivStoritve'] := '';

  if JezikovnaSkupina_prm AND (dmOdjava.tblRacuniJEZIK_SK.AsInteger>1) then begin
    TujiNaziv := TujiNazivStoritve(dmOdjava.tblRacuniJEZIK_SK.AsInteger,
                                   sqlRacuni_storitveVRSTA_STORITVE.AsInteger,
                                   sqlRacuni_storitveSTORITEV_ID.AsInteger);
    if TujiNaziv <> '' then
      sqlRacuni_storitve['NazivStoritve'] := sqlRacuni_storitve['NazivStoritve'] + TujiNaziv
    else
      sqlRacuni_storitve['NazivStoritve'] := sqlRacuni_storitve['NazivStoritve'] + sqlRacuni_storitveNAZIV.AsString;
  end
  else
    sqlRacuni_storitve['NazivStoritve'] := sqlRacuni_storitve['NazivStoritve'] + sqlRacuni_storitveNAZIV.AsString;

  sqlRacuni_storitve['ProcentDavka'] := FloatToStr(sqlRacuni_storitveDAVEK_PROC.AsFloat)+'%';

  if sqlRacuni_storitveVRSTA_STORITVE.AsInteger = Akontac then begin
    if dmOdjava.tblRacuniVRSTA.AsInteger = 1 then begin

      dmSQL.Query('select REZERVACIJA_ID from RACUNI_PLACILA '+
                  ' where RACUN_ID = '+IntToStr(dmOdjava.tblRacuni['RACUN_ID']), 'dbRecepc');

      if (not dmSQL.SQL.Eof) AND (dmSQL.SQL.FieldByName('REZERVACIJA_ID').AsInteger <> 0) then
        sqlRacuni_storitve['VEZA'] := IntToStr(dmSQL.SQL.FieldByName('REZERVACIJA_ID').AsInteger);

    end
    else begin
      {dmSQL.Query('select REZERVACIJA_ID from RACUNI_PLACILA '+
                  ' where RACUN_ID = '+IntToStr(dmOdjava.tblRacuni['RACUN_ID']), 'dbRecepc');

      if (not dmSQL.SQL.Eof) AND (dmSQL.SQL.FieldByName('REZERVACIJA_ID').AsInteger <> 0) then
        sqlRacuni_storitve['VEZA'] := IntToStr(dmSQL.SQL.FieldByName('VEZA_ID').AsInteger);}

      sqlRacuni_storitve['VEZA'] := DokumentRacuna(sqlRacuni_storitveVEZA_ID.AsInteger,0);
    end;
  end;
end;

procedure TQRListFormIT.sqlRacuni_placilaCalcFields(DataSet: TDataSet);
var
  TujiNaziv : string;
begin
  if JezikovnaSkupina_prm AND (dmOdjava.tblRacuniJEZIK_SK.AsInteger>1) then begin
    TujiNaziv := TujiNazivStoritve(dmOdjava.tblRacuniJEZIK_SK.AsInteger, Placila,
                                   sqlRacuni_placilaTIP_PLACILO_ID.AsInteger);
    if TujiNaziv <> '' then
      sqlRacuni_placila['NazivPlacila'] := TujiNaziv
    else
      sqlRacuni_placila['NazivPlacila'] := sqlRacuni_placilaTIP_PLACILO.AsString;
  end
  else
    sqlRacuni_placila['NazivPlacila'] := sqlRacuni_placilaTIP_PLACILO.AsString;

  if (sqlRacuni_placilaVALUTA_ID.AsInteger = 0) OR
     (sqlRacuni_placilaVALUTA_ID.AsInteger = VodilnaValuta_prm) then
    sqlRacuni_placilaOznakaValute.AsString := SIT_str
  else
    sqlRacuni_placilaOznakaValute.AsString := dmTecaji.VrniOznakoValute(sqlRacuni_placilaVALUTA_ID.AsInteger);
end;

procedure TQRListFormIT.sqlRacuni_tarifeCalcFields(DataSet: TDataSet);
var
  TujiNaziv : string;
begin
  sqlRacuni_tarife['Neto'] := sqlRacuni_tarifeBRUTO.AsFloat /
                             (100 + sqlRacuni_tarifeDAVEK_PROC.AsFloat) * 100;
  sqlRacuni_tarife['Davek'] := sqlRacuni_tarifeBRUTO.AsFloat - sqlRacuni_tarifeNeto.AsFloat;

  if JezikovnaSkupina_prm AND (dmOdjava.tblRacuniJEZIK_SK.AsInteger>1) then begin
    TujiNaziv := TujiNazivStoritve(dmOdjava.tblRacuniJEZIK_SK.AsInteger, Tarife,
                                   sqlRacuni_tarifeTARIFA_ID.AsInteger);
    if TujiNaziv <> '' then
      sqlRacuni_tarife['NazivTarife'] := TujiNaziv
    else
      sqlRacuni_tarife['NazivTarife'] := sqlRacuni_tarifeNAZIV.AsString;
  end
  else
    sqlRacuni_tarife['NazivTarife'] := sqlRacuni_tarifeNAZIV.AsString;
end;

procedure TQRListFormIT.sqlRacuni_taksaCalcFields(DataSet: TDataSet);
var
  TujiNaziv : string;
begin
  sqlRacuni_taksa['ZnesekStoritve'] := sqlRacuni_taksaZNESEK.AsFloat;

  if sqlRacuni_taksaKOLICINA.AsFloat<>0 then
    sqlRacuni_taksa['CenaStoritve'] := sqlRacuni_taksaZNESEK.AsFloat /
                                       sqlRacuni_taksaKOLICINA.AsFloat
  else
    sqlRacuni_taksa['CenaStoritve'] := 0;

  if JezikovnaSkupina_prm AND (dmOdjava.tblRacuniJEZIK_SK.AsInteger>1) then begin
    TujiNaziv := TujiNazivStoritve(dmOdjava.tblRacuniJEZIK_SK.AsInteger,
                                   sqlRacuni_taksaVRSTA_STORITVE.AsInteger,
                                   sqlRacuni_taksaSTORITEV_ID.AsInteger);
    if TujiNaziv <> '' then
      sqlRacuni_taksa['NazivStoritve'] := TujiNaziv
    else
      sqlRacuni_taksa['NazivStoritve'] := sqlRacuni_taksaNAZIV_S.AsString;
  end
  else
    sqlRacuni_taksa['NazivStoritve'] := sqlRacuni_taksaNAZIV_S.AsString;

  if JezikovnaSkupina_prm AND (dmOdjava.tblRacuniJEZIK_SK.AsInteger>1) then begin
    TujiNaziv := TujiNazivStoritve(dmOdjava.tblRacuniJEZIK_SK.AsInteger, Tarife,
                                   sqlRacuni_taksaTARIFA_ID.AsInteger);
    if TujiNaziv <> '' then
      sqlRacuni_taksa['NazivTarife'] := TujiNaziv
    else
      sqlRacuni_taksa['NazivTarife'] := sqlRacuni_taksaNAZIV_T.AsString;
  end
  else
    sqlRacuni_taksa['NazivTarife'] := sqlRacuni_taksaNAZIV_T.AsString;
end;

procedure TQRListFormIT.QuickReportNeedData(Sender: TObject;
  var MoreData: Boolean);
begin
  MoreData := FPrvic;
  FPrvic := False;
end;


procedure TQRListFormIT.Detail_tarifeBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  PrintBand := DDV_prm AND (dmOdjava.tblRacuni['TIP_PLACILO_ID']<>1);
  ChildBand3.Enabled := false;

  Proc_Razbiti := 0;
  Neto_Razbiti := 0;
  PDV_Razbiti := 0;
  Bruto_Razbiti := 0;

  try
    if DDV_prm AND Prevedi_prm AND ((SIT_str = 'KN') OR (SIT_str = 'EUR')) AND (sqlRacuni_tarifeLASTNOSTI.AsInteger <> 0) then begin

      dmSQL.Query('select NAZIV,DAVEK_PROC from TARIFA where TARIFA_ID='+IntToStr(sqlRacuni_tarifeLASTNOSTI.AsInteger), 'dbRecepc');

      if (not dmSQL.SQL.Eof) AND (dmSQL.SQL.FieldByName('DAVEK_PROC').AsFloat<>0) then begin
        ChildBand3.Enabled := not PP_prm;
        QRLabel54.Enabled := PP_prm;

        Naziv_Razbiti := dmSQL.SQL.FieldByName('NAZIV').AsString;
        Proc_Razbiti := dmSQL.SQL.FieldByName('DAVEK_PROC').AsFloat;

        Neto_Razbiti := sqlRacuni_tarifeNETO.AsFloat * Proc_Razbiti / sqlRacuni_tarifeDAVEK_PROC.AsFloat;
        Bruto_Razbiti := sqlRacuni_tarifeBRUTO.AsFloat * Proc_Razbiti / sqlRacuni_tarifeDAVEK_PROC.AsFloat;
        PDV_Razbiti := Bruto_Razbiti - Neto_Razbiti;
        PDVsum_Razbiti := PDVsum_Razbiti + PDV_Razbiti;
      end;
    end;
  except
  end;
end;

procedure TQRListFormIT.QRDBText3Print(sender: TObject; var Value: String);
begin
  if ChildBand3.Enabled then
    Value := FloatToStr(sqlRacuni_tarifeDAVEK_PROC.AsFloat - Proc_Razbiti)
  else if PP_prm AND (Proc_Razbiti<>0) then
    Value := FloatToStr(sqlRacuni_tarifeDAVEK_PROC.AsFloat - Proc_Razbiti) + '% + ' +
             FloatToStr(Proc_Razbiti);
end;

procedure TQRListFormIT.QRDBText4Print(sender: TObject; var Value: String);
begin
  if ChildBand3.Enabled then
    Value := FormatFloat('##,###,##0.00', sqlRacuni_tarifeNETO.AsFloat - Neto_Razbiti);
end;

procedure TQRListFormIT.QRDBText5Print(sender: TObject; var Value: String);
begin
  if ChildBand3.Enabled OR (PP_prm AND (Proc_Razbiti<>0)) then
    Value := FormatFloat('##,###,##0.00', sqlRacuni_tarifeDAVEK.AsFloat - PDV_Razbiti);
end;

procedure TQRListFormIT.QRDBText6Print(sender: TObject; var Value: String);
begin
  if ChildBand3.Enabled then
    Value := FormatFloat('##,###,##0.00', sqlRacuni_tarifeBRUTO.AsFloat - Bruto_Razbiti);
end;

procedure TQRListFormIT.QRLabel36Print(sender: TObject; var Value: String);
begin
  Value := Naziv_Razbiti;
end;

procedure TQRListFormIT.QRLabel37Print(sender: TObject; var Value: String);
begin
  Value := FloatToStr(Proc_Razbiti);
end;

procedure TQRListFormIT.QRLabel39Print(sender: TObject; var Value: String);
begin
  Value := FormatFloat('##,###,##0.00', Neto_Razbiti);
end;

procedure TQRListFormIT.QRLabel40Print(sender: TObject; var Value: String);
begin
  if PDV_Razbiti <> 0 then
    Value := FormatFloat('##,###,##0.00', PDV_Razbiti)
  else
    Value := '';
end;

procedure TQRListFormIT.QRLabel41Print(sender: TObject; var Value: String);
begin
  Value := FormatFloat('##,###,##0.00', Bruto_Razbiti);
end;

procedure TQRListFormIT.QRLabel52Print(sender: TObject; var Value: String);
begin
  if PDVsum_Razbiti <> 0 then
    Value := FormatFloat('##,###,##0.00', PDVsum_Razbiti)
  else
    Value := '';
end;

procedure TQRListFormIT.QRExpr2Print(sender: TObject; var Value: String);
begin
  if PDVsum_Razbiti <> 0 then
    Value := FormatFloat('##,###,##0.00', QRExpr2.Value.dblResult - PDVsum_Razbiti);
end;


procedure TQRListFormIT.QRDBText16Print(sender: TObject; var Value: String);
begin
  Value := DateToStr(Int(dmOdjava.tblRacuniDATUM_RACUNA.Value) + dmOdjava.tblRacuniROK_PLACILA.AsInteger {8});
end;

procedure TQRListFormIT.Glava_faktBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
var
  OK : boolean;
  Memo : string;
  MemoList : TStringList;
  Partner : LongInt;

  {function SifraPartnerja : LongInt;
  begin
    Result := 0;
    with dmOdjava do
      try
        if Koncni then
          dmSQL.Query('select RACUNI_PLACILA.PARTNER_ID from RACUNI_PLACILA ' +
                       'where RACUNI_PLACILA.RACUN_ID = ' + IntToStr(tblRacuni['RACUN_ID']), 'dbRecepc')
        else
          dmSQL.Query('select RACUNI_PLACILA.PARTNER_ID from RACUNI_PLACILA ' +
                       'where RACUNI_PLACILA.RACUN_ID = ' + IntToStr(tblRacuni['RACUN_ID']) +
                        ' and RACUNI_PLACILA.RACUN_ZAP = ' + IntToStr(tblRacuni['RACUN_ZAP']), 'dbRecepc');

        if not dmSQL.SQL.Eof then
          Result := dmSQL.SQL.FieldByName('PARTNER_ID').AsInteger;
      except
      end;
  end;}

begin
  with dmOdjava do begin
   {Partner_1.Caption := '';}
    MemoNazivPartner.Lines.Text := '';
    Partner_2.Caption := '';
    Partner_3.Caption := '';
    Partner_4.Caption := '';
    Partner_5.Caption := '';
    OK := false;

    try
      Partner := tblRacuniPARTNER_ID.AsInteger;
      if Partner<>0 then
        OK := true;

      if OK then begin
        dmSQL.Query(KonvertSQL.Prevedi_SQL(
                    'select PARTNER.NAZIV, PARTNER.NAZIVMEMO, PARTNER.NAS_ULICA, PARTNER.POSTA_ID, PARTNER.NAZIVPOSTA, '+
                          ' PARTNER.DAVCNAST, PARTNER.DRZAVA_ID, DRZAVA.NAZIV as NAZIV_D '+
                     ' from PARTNER, DRZAVA '+
                    ' where PARTNER.DRZAVA_ID = DRZAVA.DRZAVA_ID(+) '+
                      ' and PARTNER.PARTNER_ID ='+IntToStr(Partner)), 'dbRecepc');
        OK := (not dmSQL.Prazno);
      end;

      if OK then begin
        if dmSQL.SQL.FieldByName('NAZIVMEMO').AsString = '' then
          MemoNazivPartner.Lines.Text:=dmSQL.SQL.FieldByName('NAZIV').AsString
        else
          MemoNazivPartner.Lines.Text:=dmSQL.SQL.FieldByName('NAZIVMEMO').AsString;

     {  MemoList := TStringList.Create;
        MemoList.Text := wstblPartnerNAZIVMEMO.Value;
        Memo := Trim(copy(ListToStr(MemoList,' '),1,50));
        MemoList.Free;

        if Memo<>'' then
          Partner_1.Caption := Memo
        else
          Partner_1.Caption := wstblPartner['NAZIV'];   }

        Partner_2.Caption := Trim(dmSQL.SQL.FieldByName('NAS_ULICA').AsString);

        Partner_3.Caption := Trim(dmSQL.SQL.FieldByName('POSTA_ID').AsString)+'  '+Trim(dmSQL.SQL.FieldByName('NAZIVPOSTA').AsString);

        if (dmSQL.SQL.FieldByName('DRZAVA_ID').AsInteger<>0) and (dmSQL.SQL.FieldByName('NAZIV_D').AsString<>'') then begin
          Partner_4.Font.Style := [fsBold];
          Partner_4.Caption := dmSQL.SQL.FieldByName('NAZIV_D').AsString;
          Partner_5.Caption := IdSt_str + dmSQL.SQL.FieldByName('DAVCNAST').AsString;
        end
        else begin
          Partner_4.Font.Style := [];
          Partner_4.Caption := IdSt_str + dmSQL.SQL.FieldByName('DAVCNAST').AsString;
        end;
      end

      else begin
        MemoNazivPartner.Lines.Text := tblRacuniNAZIV_PARTNER.AsString;
        Partner_2.Caption := tblRacuniNASLOV_PARTNER.AsString;
        Partner_3.Caption := tblRacuniKRAJ_PARTNER.AsString;
        Partner_4.Caption := IdSt_str + tblRacuniDAVCNAST.AsString;
      end;

    except
    end;
  end;
end;

procedure TQRListFormIT.StevRacunaFPrint(sender: TObject; var Value: String);
begin
  if Dokument_id_prm then begin
    Value := {IntToStr(dmOdjava.tblRacuniOBRAT_ID.AsInteger) +  '/' +}
             dmOdjava.tblRacuniDOKUMENT_ID.AsString;
  end
  else begin
    Value := IntToStr(dmOdjava.tblRacuniOBRAT_ID.AsInteger) +  '/' +
             IntToStr(dmOdjava.tblRacuniRACUN_ID.AsInteger);

    if dmOdjava.tblRacuniRACUN_ZAP.value <> 0 then
      Value := Value + '/ ' + IntToStr(dmOdjava.tblRacuniRACUN_ZAP.AsInteger);
  end;
end;

procedure TQRListFormIT.QRDBText12Print(sender: TObject; var Value: String);
begin
  {Value := Value +  '/' + IntToStr(dmOdjava.tblRacuniPARTNER_ID.AsInteger);}

  if Dokument_id_prm then
    Value := Copy(dmOdjava.tblRacuniDOKUMENT_ID.AsString,2,Length(dmOdjava.tblRacuniDOKUMENT_ID.AsString)) +
             '-' + IntToStr(dmOdjava.tblRacuniPARTNER_ID.AsInteger)
  else
    Value := IntToStr((dmOdjava.tblRacuniRACUN_ID.AsInteger * 100) + dmOdjava.tblRacuniRACUN_ZAP.AsInteger) +
             '-' + IntToStr(dmOdjava.tblRacuniPARTNER_ID.AsInteger);
end;

procedure TQRListFormIT.StevRacunaPrint(sender: TObject;
  var Value: String);
begin
  if Dokument_id_prm then begin
    Value := {IntToStr(dmOdjava.tblRacuniOBRAT_ID.AsInteger) +  '/' +}
             dmOdjava.tblRacuniDOKUMENT_ID.AsString;
  end
end;


procedure TQRListFormIT.QRDBTextKolicinaPrint(sender: TObject;
  var Value: String);
begin
  {if sqlRacuni_storitveVRSTA_STORITVE.AsInteger = 8 then begin
    case sqlRacuni_storitveKOLICINA.AsInteger of
      1 : Value := Value + ' priloga';
      2 : Value := Value + ' prilogi';
      3 : Value := Value + ' priloge';
      4 : Value := Value + ' priloge';
      else Value := Value + ' prilog';
    end;
  end;}
end;

procedure TQRListFormIT.Detail_storitveBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  if  NetoIzpis_prm AND
      ( ( (dmOdjava.tblRacuni['TIP_PLACILO_ID']=1) AND ((Recepcija_prm='TERME_MB') OR DobavnicaJeFakt_prm)
        ) OR
        ( RacunDZ_prm AND (dmOdjava.tblRacuni['TIP_PLACILO_ID']<>Null) AND (Recepcija_prm<>'HIT') AND
           ( (dmOdjava.tblRacuniDAVCNAST.AsString<>'') {OR
             ((dmOdjava.tblRacuniTIP_PLACILO_ID.AsInteger=0) AND (dmOdjava.tblRacuniPARTNER_ID.AsInteger<>0))}
           )
        )
      ) then begin
    QRDBTextProcent.Enabled := false;
    QRDBTextKolicina.Enabled := false;
    QRDBTextCena.Enabled := false;
    QRDBTextZnesek.Enabled := false;

    QRDBText8.Enabled := false;
    QRDBText9.Enabled := false;
    QRDBText10.Enabled := false;
    QRDBText27.Enabled := false;

    ChildBand1.Enabled := true;
  end
  else begin
    QRDBTextProcent.Enabled := true;
    QRDBTextKolicina.Enabled := true;
    QRDBTextCena.Enabled := true;
    QRDBTextZnesek.Enabled := true;

    QRDBText8.Enabled := true;
    QRDBText9.Enabled := true;
    QRDBText10.Enabled := true;
    QRDBText27.Enabled := true;

    ChildBand1.Enabled := false;


    if ((Recepcija_prm='BLED_GHT') AND (sqlRacuni_storitveVRSTA_STORITVE.AsInteger >= 5)) OR
       ((Recepcija_prm='HIT')      AND (sqlRacuni_storitveVRSTA_STORITVE.AsInteger >= 5) AND ((sqlRacuni_storitveSTORITEV_ID.AsInteger <> SifraPTT_prm))) OR
       ((sqlRacuni_storitveVRSTA_STORITVE.AsInteger = 8)) then
       {if sqlRacuni_storitveVRSTA_STORITVE.AsInteger = 8 then}
      QRDBTextCena.Enabled := false
    else
      QRDBTextCena.Enabled := true;

  end;

  QRDBText10.Enabled := QRDBTextCena.Enabled;

  if NultaPostavka_prm then begin
    if ( ( (Recepcija_prm='OLIMJE') OR (Recepcija_prm='BLED_GHT')) AND
         ( (sqlRacuni_storitveCenaStoritve.AsFloat=0) OR (sqlRacuni_storitveKOLICINA.AsFloat=0)) AND
         (sqlRacuni_storitveZnesekStoritve.AsFloat=0)
        )
       OR
       ( (Recepcija_prm<>'OLIMJE') AND (Recepcija_prm<>'BLED_GHT') AND
         (sqlRacuni_storitveKOLICINA.AsFloat=0) AND
         (sqlRacuni_storitveZnesekStoritve.AsFloat=0)
        ) then
      PrintBand := false
    else
      PrintBand := true;
  end;

  if (not DDV_prm) OR SkrijPaket_prm then begin
    QRDBTextProcent.Enabled := false;
    QRDBText8.Enabled := false;
  end;
end;

procedure TQRListFormIT.ProcPop_1Print(sender: TObject; var Value: String);
begin
  if Pr_Pop_1<>0 then
    Value := FloatToStr(Pr_Pop_1) + '%';
end;

procedure TQRListFormIT.ProcPop_2Print(sender: TObject; var Value: String);
begin
  if Pr_Pop_2<>0 then
    Value := FloatToStr(Pr_Pop_2) + '%';
end;

procedure TQRListFormIT.ProcPop_3Print(sender: TObject; var Value: String);
begin
  if Pr_Pop_3<>0 then
    Value := FloatToStr(Pr_Pop_3) + '%';
end;

procedure TQRListFormIT.ProcPop_4Print(sender: TObject; var Value: String);
begin
  if Pr_Pop_4<>0 then
    Value := FloatToStr(Pr_Pop_4) + '%';
end;

procedure TQRListFormIT.ChildBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
var
  N_C,N_V,DDV,POP,OSN : Double;
begin
  N_C := sqlRacuni_storitveCenaStoritve.AsFloat /
         (100+sqlRacuni_storitveDAVEK_PROC.AsFloat) * 100;
  N_V := sqlRacuni_storitveZNESEK.AsFloat /
         (100+sqlRacuni_storitveDAVEK_PROC.AsFloat) * 100;

  POP := sqlRacuni_storitveVredPopusta.AsFloat /
         (100+sqlRacuni_storitveDAVEK_PROC.AsFloat) * 100;

  OSN := (sqlRacuni_storitveZNESEK.AsFloat - sqlRacuni_storitveVredPopusta.AsFloat) /
         (100+sqlRacuni_storitveDAVEK_PROC.AsFloat) * 100;

  DDV := (sqlRacuni_storitveZNESEK.AsFloat - sqlRacuni_storitveVredPopusta.AsFloat) - OSN;

  if DevizniPrikaz_prm AND dmOdjava.DeviznaCena then begin
    if EuroAktiven_prm then begin  { euro - teèajnica }
      N_C := N_C * dmOdjava.Tecaj;
      N_V := N_V * dmOdjava.Tecaj;
      POP := POP * dmOdjava.Tecaj;
      OSN := OSN * dmOdjava.Tecaj;
      DDV := DDV * dmOdjava.Tecaj;
    end
    else begin
      N_C := N_C / dmOdjava.Tecaj;
      N_V := N_V / dmOdjava.Tecaj;
      POP := POP / dmOdjava.Tecaj;
      OSN := OSN / dmOdjava.Tecaj;
      DDV := DDV / dmOdjava.Tecaj;
    end;
  end;

  NetoCena.Caption := FormatFloat('##,###,##0.00', N_C);
  NetoZnesek.Caption := FormatFloat('##,###,##0.00', N_V);
  Popust.Caption := FormatFloat('##,###,##0.00', POP);
  Davek.Caption := FormatFloat('##,###,##0.00', DDV);
  Osnova.Caption := FormatFloat('##,###,##0.00', OSN);
end;

procedure TQRListFormIT.lblImeHotelaPrint(sender: TObject;
  var Value: String);
begin
  Value := NazivObrata(dmOdjava.tblRacuniOBRAT_ID.AsInteger);
end;

procedure TQRListFormIT.OpisCPTPrint(sender: TObject; var Value: String);
var
  CPT_valuta : string;
begin
  with dmOdjava do
    if PrintCPT_prm AND ( (not UpostevajVLT_CPT_prm) OR
                          (UpostevajVLT_CPT_prm AND (not PrikazDeviznaCena)) ) then begin
      Value   := CPT_string_prm;

      if SestaviText_CPT_prm then begin
        if Je_v_EvroObdobju(tblRacuniOBRAT_ID.AsInteger,tblRacuniDATUM_RACUNA.Value) then
          CPT_valuta := 'SIT'
        else
          CPT_valuta := 'EUR';

        if EuroAktiven_prm then   { euro - teèajnica }
          Value   := Value +
                   ' ( '+ Trim(FormatFloat('##,###,##0.000', CPT_tecaj_prm)) +' ) = ' +
                   CPT_Valuta + ' ' +
                   Trim(FormatFloat('##,###,##0.00', (tblRacuniZNESEK_RACUNA.AsFloat-Akontacija)  * CPT_tecaj_prm))
        else
          Value   := Value +
                   ' ( '+ Trim(FormatFloat('##,###,##0.000', CPT_tecaj_prm)) +' ) = ' +
                   CPT_Valuta + ' ' +
                   Trim(FormatFloat('##,###,##0.00', (tblRacuniZNESEK_RACUNA.AsFloat-Akontacija)  / CPT_tecaj_prm));
      end;
    end
    else
      Value   := '';
end;

procedure TQRListFormIT.ZnesekCPTPrint(sender: TObject; var Value: String);
var
  CPT_valuta : string;
begin
  with dmOdjava do
    if PrintCPT_prm AND (not SestaviText_CPT_prm) AND
                        ( (not UpostevajVLT_CPT_prm) OR
                          (UpostevajVLT_CPT_prm AND (not PrikazDeviznaCena)) ) then begin

      if Je_v_EvroObdobju(tblRacuniOBRAT_ID.AsInteger,tblRacuniDATUM_RACUNA.Value) then
        CPT_valuta := 'SIT'
      else
        CPT_valuta := 'EUR';

      if EuroAktiven_prm then   { euro - teèajnica }
        Value   := CPT_valuta + ' ' +
                   Trim(FormatFloat('##,###,##0.00', (tblRacuniZNESEK_RACUNA.AsFloat-Akontacija)  * CPT_tecaj_prm))
      else
        Value   := CPT_valuta + ' ' +
                   Trim(FormatFloat('##,###,##0.00', (tblRacuniZNESEK_RACUNA.AsFloat-Akontacija)  / CPT_tecaj_prm));
    end
    else
      Value   := '';
end;

procedure TQRListFormIT.QRLabel42Print(sender: TObject; var Value: String);
begin
  Value := KrajIzdaje_prm;
end;

procedure TQRListFormIT.Klavzula1Print(sender: TObject; var Value: String);
begin
  Value := Klavzula1_prm;
end;

procedure TQRListFormIT.Klavzula2Print(sender: TObject; var Value: String);
begin
  Value := Klavzula2_prm;
end;

procedure TQRListFormIT.VrednostNaNicPrint(sender: TObject;
  var Value: String);
begin
  if dmOdjava.tblRacuni['TIP_PLACILO_ID']=1 then
    Value := FormatFloat('##,###,##0.00', 0);
end;

end.
