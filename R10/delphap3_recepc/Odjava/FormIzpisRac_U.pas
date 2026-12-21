unit FormIzpisRac_U;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, DB, quickrpt, Qrctrls, Printers, QRPrntr,
  psReportQuick, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  System.StrUtils, QRPDFFilt, system.Math, QRPrev;

type
  TQRListForm = class(TForm)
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
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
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
    DavcStev: TQRLabel;
    sqlRacuni_placilaZAVEZANEC: TFloatField;
    sqlRacuni_storitveDAVEK_PROC: TFloatField;
    sqlRacuni_storitveProcentDavka: TStringField;
    QRDBTextProcent: TQRDBText;
    sqlRacuni_tarifeNazivTarife: TStringField;
    sqlRacuni_tarifeTARIFA_ID: TFloatField;
    ImeReceptorja_2: TQRLabel;
    OpisDobavnica: TQRLabel;
    OpisInfo: TQRLabel;
    ZiroRac: TQRLabel;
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
    lblKrajIzdaje: TQRLabel;
    Pozdrav_51: TQRLabel;
    lblE_mail: TQRLabel;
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
    Detail_Taksa: TQRSubDetail;
    GlavaTaksa: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    NogaTaksa: TQRBand;
    lblPlaciloTot: TQRLabel;
    ZnesekRacTot: TQRLabel;
    DevizniZnesekTot: TQRLabel;
    ValutaTot: TQRLabel;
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
    OpisInfoH: TQRLabel;
    GroupFooterBand1: TQRBand;
    lblDolgRacuna: TQRLabel;
    DolgRacunaZn: TQRDBText;
    lblSkupaj: TQRLabel;
    SkapajStorZn: TQRLabel;
    QRShape5: TQRShape;
    QRDBText24: TQRDBText;
    QRLabel9: TQRLabel;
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
    sqlRacuni_tarifeLASTNOSTI: TStringField;
    sqlRacuni_storitveVeza: TStringField;
    sqlRacuni_storitveVEZA_ID: TFloatField;
    sqlRacuni_placilaDATUM_UPDATE: TDateTimeField;
    OpisCPT: TQRLabel;
    ZnesekCPT: TQRLabel;
    LabelR1: TQRLabel;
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
    QRLabel55: TQRLabel;
    QRLabel56: TQRLabel;
    sqlRacuni_placilaMETODA: TFloatField;
    QRDBText27: TQRDBText;
    sqlRacuni_storitveBON_ID: TStringField;
    QRShape12: TQRShape;
    QRLabel57: TQRLabel;
    Slika1: TQRImage;
    Slika2: TQRImage;
    Uprava_1: TQRLabel;
    Uprava_2: TQRLabel;
    Uprava_3: TQRLabel;
    Uprava_4: TQRLabel;
    sqlBallyPriloga: TFDQuery;
    sqlBallyPrilogaVRS_ID: TFloatField;
    sqlBallyPrilogaVRSTA_STROSKA: TStringField;
    sqlBallyPrilogaSM_ID: TFloatField;
    sqlBallyPrilogaSTROSKOVNO_MESTO: TStringField;
    sqlBallyPrilogaLIKV_ID: TFloatField;
    sqlBallyPrilogaLIKVIDATOR: TStringField;
    sqlBallyPrilogaSTN_ID: TFloatField;
    sqlBallyPrilogaSTATISTICNI_NALOG: TStringField;
    sqlBallyPrilogaVR_AWARD: TFloatField;
    sqlBallyPrilogaTOCKE: TFloatField;
    Detail_Bally: TQRSubDetail;
    QRDBText28: TQRDBText;
    QRDBText29: TQRDBText;
    QRDBText30: TQRDBText;
    QRDBText31: TQRDBText;
    QRDBText32: TQRDBText;
    sqlBallyPrilogaZNESEK: TFloatField;
    GroupHeaderBand2: TQRBand;
    QRLabel58: TQRLabel;
    QRLabel59: TQRLabel;
    QRLabel60: TQRLabel;
    QRLabel61: TQRLabel;
    QRLabel62: TQRLabel;
    QRShape13: TQRShape;
    GroupFooterBand2: TQRBand;
    QRExpr4: TQRExpr;
    QRShape14: TQRShape;
    Crta1: TQRLabel;
    Crta2: TQRLabel;
    ChildBand5: TQRChildBand;
    qrOpomba: TQRLabel;
    Barkoda: TpsQrBarcode;
    Child_Fisk: TQRChildBand;
    psQrBarcode1: TpsQrBarcode;
    QRLabel63: TQRLabel;
    QRDBText33: TQRDBText;
    QRDBText34: TQRDBText;
    QRLabel64: TQRLabel;
    Child_Gost: TQRChildBand;
    QRShape1: TQRShape;
    ImeGosta_1: TQRLabel;
    ImeGosta_2: TQRLabel;
    ImeGosta_3: TQRLabel;
    ImeGosta_4: TQRLabel;
    lblSoba: TQRLabel;
    lblGostov: TQRLabel;
    lblStevilkeSob: TQRLabel;
    lblStGostov: TQRLabel;
    QrFurs2: TQRImage;
    QRDBText35: TQRDBText;
    QRLabel65: TQRLabel;
    QRLabel66: TQRLabel;
    QRLabel67: TQRLabel;
    ChildBand6: TQRChildBand;
    QRLabel68: TQRLabel;
    QRLabel69: TQRLabel;
    QRLabel70: TQRLabel;
    QRLabel71: TQRLabel;
    QRDBText36: TQRDBText;
    QRDBText37: TQRDBText;
    QRDBText38: TQRDBText;
    QRDBText39: TQRDBText;
    Detail_BallyKK: TQRSubDetail;
    GroupFooterBand3: TQRBand;
    GroupHeaderBand3: TQRBand;
    QRLabel72: TQRLabel;
    QRLabel73: TQRLabel;
    sqlBallyPlacKK: TFDQuery;
    sqlBallyPlacKKST_KARTICE: TFloatField;
    sqlBallyPlacKKST_TOCK: TFloatField;
    sqlBallyPlacKKZNESEK: TFloatField;
    QRLabel74: TQRLabel;
    QRLabel75: TQRLabel;
    QRLabel76: TQRLabel;
    QRLabel77: TQRLabel;
    QRLabel78: TQRLabel;
    lblTujaSifra: TQRLabel;
    QRPDFFilter1: TQRPDFFilter;
    sqlRacuni_placilaREZERVACIJA_ID: TFloatField;
    QRLabel79: TQRLabel;
    Crta3: TQRLabel;
    Crta4: TQRLabel;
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
    procedure NogaTaksaBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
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
    procedure OpisCPTPrint(sender: TObject; var Value: String);
    procedure ZnesekCPTPrint(sender: TObject; var Value: String);
    procedure QRLabel42Print(sender: TObject; var Value: String);
    procedure Klavzula1Print(sender: TObject; var Value: String);
    procedure Klavzula2Print(sender: TObject; var Value: String);
    procedure QRLabel52Print(sender: TObject; var Value: String);
    procedure QRExpr2Print(sender: TObject; var Value: String);
    procedure QRLabel55Print(sender: TObject; var Value: String);
    procedure QRDBTextDAT_RACPrint(sender: TObject; var Value: String);
    procedure QRDBText25Print(sender: TObject; var Value: String);
    procedure QuickReportBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure QuickReportAfterPrint(Sender: TObject);
    procedure Child_GostBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure Child_FiskBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure QRDBText35Print(sender: TObject; var Value: string);
    procedure Pozdrav_51Print(sender: TObject; var Value: string);
    procedure QRDBText44Print(sender: TObject; var Value: string);
    procedure QRLabel74Print(sender: TObject; var Value: string);
    procedure QRLabel75Print(sender: TObject; var Value: string);
    procedure QRLabel76Print(sender: TObject; var Value: string);
    procedure QRLabel77Print(sender: TObject; var Value: string);
    procedure QRLabel78Print(sender: TObject; var Value: string);
    procedure QRDBText27Print(sender: TObject; var Value: string);
    procedure FormResize(Sender: TObject);
  private
    { Private declarations }
    ZnesekZePlacano,Akontacija,AvansVR,ZnesekSkupaj : Double;
    Popust_1,Popust_2,Popust_3,Popust_4 : Double;
    Pr_Pop_1,Pr_Pop_2,Pr_Pop_3,Pr_Pop_4 : Double;
    P_Provizija, V_Provizija, V_ZNESEK, V_NETO_ZNESEK : Double;
    Koncni : boolean;
    JeStorno : boolean;
    IzpisKlavzule,IzpisiHIT_Tocke : boolean;
    DiskontiravaVrednost : Double;
    Rac_1,Rac_2, Rac_JEZIK_SK : LongInt;
    FPrvic : Boolean;
    QrkodaPicture : Tbitmap;
    Naziv_Razbiti : string;
    Proc_Razbiti,Neto_Razbiti,PDV_Razbiti,Bruto_Razbiti,PDVsum_Razbiti : Double;

    procedure PoljaGroupHeaderBand1(R_D : byte);
    procedure PostaviStevGostovInSob;
    procedure PostaviVidnostPolj_H_P_racun(init : boolean);
    procedure PostaviStoritve;
    procedure PostaviPlacila;
    procedure PostaviTarife;
    function ObstajaBallyPriloga : boolean;
    function ObstajaBallyPlaciloKK : boolean;
    procedure PostaviTakse;
    procedure PostaviOtrociNaRacunu;
    procedure PostaviLabele;
    procedure TiskajKartico;
    function PostaviTUJI(JS,Lab : Integer; var OK : boolean) : string;
    function PostaviTUJI_long(JS,Lab : Integer; var OK : boolean) : string;
    function PodatkiSlipEmaOK(StevRac:LongInt; var e1,e2,e3,e4,e5,e6,e7,e8,e9:String) : boolean;
    procedure btEmailClick(Sender: TObject);
    procedure KliciFormoEmail(pTipPrikaza: Byte);
  public
    { Public declarations }
  end;

var
  QRListForm: TQRListForm;

  procedure ObdelajIzpisRacuna(R_1,R_2 : LongInt; JEZIK_SK : LongInt);
  procedure ObdelajIzpisKartice;


implementation

uses
  DataOdjava, DataStor_Cenik, OdjavaGlob, DataSQL, Global_params, DataTecaji,
  UnitKonvertSQL, StrFunc, DataPartner, FormNosilec, UnitListeREC, UnitPrevod,
  AppGlob, RecpGlob, DataKronologija, FormReportToEmail, DataRezervDokumenti;

{$R *.DFM}

procedure ObdelajIzpisRacuna(R_1,R_2 : LongInt; JEZIK_SK : LongInt);
var
  DeviznaCenaSave : boolean;
  StCopies : integer;

  function PodajST_kopijOK(var St : integer) : boolean;
  begin
    Result := false;

    if StKopijIzPlacil_prm then
      with dmOdjava do
        try
          dmSQL.Query('select MAX (PLACILO.ST_KOPIJ) ST '+
                       ' from RACUNI_PLACILA, PLACILO '+
                      ' where RACUNI_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID '+
                        ' and RACUNI_PLACILA.RACUN_ID ='+IntToStr(tblRacuniRACUN_ID.AsInteger)+
                        ' and RACUNI_PLACILA.RACUN_ZAP='+IntToStr(tblRacuniRACUN_ZAP.AsInteger), 'dbRecepc');
          if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('ST').Value <> Null) then begin
            Result := true;
            St := dmSQL.SQL.FieldByName('ST').AsInteger;
          end;
        except
        end;
  end;

  function StKopijRacunov : integer;
  var
    StKopij : integer;
  begin
    Result := StKopijRac_prm;

    if PodajST_kopijOK(StKopij) then
      Result := StKopij;
  end;

  function StKopijDobavnic : integer;
  var
    StKopij : integer;
  begin
    Result := StKopijDob_prm;

    if PodajST_kopijOK(StKopij) then
      Result := StKopij;
  end;

  procedure Pripravi_StCopies;
  begin
    with dmOdjava do begin
      StCopies := 1;

      if dmOdjava.tblRacuni['STATUS'] = 3 then
        StCopies := StKopijStornoRac_prm
      else begin
        if ReadOnly OR dmOdjava.AutoOdjava OR PrazenRacun then
          StCopies := 1
        else
          StCopies := StKopijRacunov;
      end;

      if (tblRacuni['STATUS'] = 0) OR
         ((tblRacuni['STATUS'] = 4) AND (Recepcija_prm<>'GOLF') {mirovanje}) then begin
        StCopies := 1
      end
      else if (tblRacuni['STATUS'] = 2) AND (IzpisMirovanje_prm OR DnevniStornoIzpis_prm) AND
              (tblRacuniOPOMBA.AsString<>'') AND (copy(tblRacuniOPOMBA.AsString,1,12)='Storno raèun') then begin
        StCopies := StKopijStornoRac_prm;
      end;

      if tblRacuni['TIP_PLACILO_ID']=1 {PlaciloZavezanec} then begin
        if (not ReadOnly) AND (not PrazenRacun) AND (not dmOdjava.InfoRacun) then
          StCopies := StKopijDobavnic;
      end;

    end;
  end;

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

var
  E_racun : boolean;
  btTemp: TButton;
begin
  with QRListForm,dmOdjava do begin
    Rac_1 := R_1;
    Rac_2 := R_2;

    Rac_JEZIK_SK := JEZIK_SK;

    DeviznaCenaSave := DeviznaCena;


    if DeviznaCena AND (Recepcija_prm='PALACE') AND (SIT_str='KN') then begin
      DeviznaCena := (dmOdjava.tblRacuni['TIP_PLACILO_ID']=1) AND (dmOdjava.tblRacuni['VRSTA_PROMETA_ID']=1) {TujiGost};
    end;

    try
      if QuickReport.Available then begin

        try
          {QuickReport.Prepare;
          QuickReport.QRPrinter.Save('Racun'+FloatToStr(tblRacuniRACUN_ID.value)+'_'+FloatToStr(tblRacuniRACUN_ZAP.value)+'.QRP');}
          try
            if FiskalDLL_prm AND {FiskalSI_prm AND} FiskalQrKoda_prm AND (dmOdjava.tblRacuniFISKALIZACIJA.AsInteger=1) then begin
              if QrkodaPicture=nil then
                 QrkodaPicture:=Tbitmap.Create;
              QrkodaPicture:=MakeQR(pripraviFpodatek(dmOdjava.tblRacuniF_PODPIS.AsString, Furs_DS,
                                                     Int(dmOdjava.tblRacuniDATUM_RACUNA.AsDateTime),
                                                     Frac(dmOdjava.tblRacuniDATUM_RACUNA.AsDateTime),
                                                     dmOdjava.tblRacuniZNESEK_RACUNA.AsFloat));
              qrfurs2.Picture.Bitmap:=QrkodaPicture;
            end;
          except
          end;

          Pripravi_StCopies;

          if StCopies <> 0 then begin
            QuickReport.PrinterSettings.Copies := StCopies;

            E_racun := false;
//            if dmOdjava.InfoRacun AND
//              (MessageDlg(PrevedenTekst('Raèun prek elektronske pošte?'),mtWarning,[mbYes,mbNo],0)=mrYes) then begin
//              E_racun := true;
//            end;

            if (dmOdjava.InfoRacun AND PreviewInfRac_prm) OR
               ((not dmOdjava.InfoRacun) AND PreviewRacun_prm) OR
//               (UpperCase(AppGlob.UporabniskoIme) = 'ROS') OR
               VpogledRacuna OR E_racun then begin
              QuickReport.Preview;
            end
            else begin
              if RacunNaEmail_prm then
              begin
                // Èe je omogoèeno pošiljanje na mail najprej odpre okno za pošiljanje in iz njega
                // potem lahko tudi direkt tiskamo zato sta vidna oba gumba
                KliciFormoEmail(2);
              end
              else QuickReport.Print;
            end;
          end;


          if IzpisKart_prm AND (not JeStorno) {AND SporociloPotrdi('POTRDI IZPIS KART NA TISKANIK')} then
            TiskajKartico;

        except
          on E:exception do begin
            SplosnaNapaka('Napaka pri izpisu raèuna! PONOVI IZPIS PREKO OBDELAVE! ' + E.message);
            QuickReport.QRPrinter.Free;
            QuickReport.QRPrinter := nil;
          end;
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
    sqlBallyPriloga.Close;
    sqlBallyPlacKK.Close;
  end;
end;

procedure ObdelajIzpisKartice;
begin
  with QRListForm,dmOdjava do begin

    if IzpisKart_prm AND SporociloPotrdi('POTRDI IZPIS KART NA TISKANIK') then begin

      JeStorno := tblRacuni['STATUS'] = 3;
      Koncni := tblRacuni['RACUN_ZAP'] = 0;

      PostaviStoritve;

      TiskajKartico;

    end;
  end;
end;

procedure TQRListForm.TiskajKartico;
var
  K,Kol : Integer;

  procedure IzpisiPosameznoKarto;
  var
    Gost,Storitev,Datum,Ura,K_ta : string;
    Vrstica : string;

    procedure VpisiKartica_dat;
    var
      Kartica_dat : TextFile;
    begin
      Vrstica := Datum    + ',' +
                 Ura      + ',' +
                 Gost     + ',' +
                 Storitev + ',' + ',' +
                 K_ta;

      AssignFile(Kartica_dat,PotKarte_prm+'NAPKARTA.TXT');

      Rewrite(Kartica_dat);
      Writeln(Kartica_dat, Vrstica);
      CloseFile(Kartica_dat);
    end;

  begin
    with QRListForm do begin
      Gost := dmOdjava.ImeGosta_1;
      Storitev := sqlRacuni_storitveNazivStoritve.AsString;
      Datum := DateToStr(sqlRacuni_storitveDATUM.AsDateTime);
      Ura   := TimeToStr(sqlRacuni_storitveDATUM.AsDateTime);
      {Datum := FormatDateTime('dd.mm.yyyy hh:nn', Now);}
      K_ta := IntToStr(K) + '/' + IntToStr(Kol);
    end;

    VpisiKartica_dat;

    {Vrstica := dmOdjava.Kartica_str;
    Vrstica := Replace(Vrstica,'IME_PRIIMEK',Gost,false);
    Vrstica := Replace(Vrstica,'STORITEV',Storitev,false);
    Vrstica := Replace(Vrstica,'01.01.2000',Datum,false);
    Vrstica := Replace(Vrstica,'01:01:01',Ura,false);
    Vrstica := Replace(Vrstica,'1/1',K_ta,false);

    Tiskalnik.RawPrint(Vrstica);}

  end;

begin
  {Tiskalnik.ZacetekDokumenta('Racun_kartica');}

  sqlRacuni_storitve.First;

  while not sqlRacuni_storitve.EOF do begin

    if (sqlRacuni_storitveVRSTA_STORITVE.AsInteger = 5) AND
       (sqlRacuni_storitveSTS_AKT.AsInteger = 1) AND
       (Int(sqlRacuni_storitveDATUM.AsDateTime) >= Date) then begin

      Kol := sqlRacuni_storitveKOLICINA.AsInteger;
      for K:=1 to Kol do
        if SporociloPotrdi_1(PrevedenTekst('POTRDI IZPIS KART ZA "')+sqlRacuni_storitveNazivStoritve.AsString+
                           '"  ('+IntToStr(K) + '/' + IntToStr(Kol)+PrevedenTekst(') NA TISKALNIK')) then
          IzpisiPosameznoKarto;

    end;

    sqlRacuni_storitve.Next;
  end;

  {Tiskalnik.Tisk_P('xxxxx');}
  {Tiskalnik.KonecDokumenta;}
end;

procedure TQRListForm.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
QrkodaPicture.free;
end;

procedure TQRListForm.FormCreate(Sender: TObject);

  procedure DolociOpisGlave;
  begin
    try
      if (OpisGlava_1_prm <> '') OR (OpisGlava_2_prm <> '') then begin
        OpisGlava_1.Caption := OpisGlava_1_prm;
        OpisGlava_2.Caption := OpisGlava_2_prm;
        OpisGlava_3.Caption := OpisGlava_3_prm;
        OpisGlava_4.Caption := OpisGlava_4_prm;
      end
      else if Recepcija_prm = 'LARIX' then begin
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

  Glava_rac.Height := 180; //238;
  ImeGosta_3.Enabled := false;
  ImeGosta_4.Enabled := false;
  QRLabel67.Enabled := false;

  if Dokument_id_prm then begin
    if FiskalDLL_prm then begin
      QRDBText25.Enabled := true;
      QRDBText25.AutoSize := true;
      QRDBText25.Top := 107;
      QRLabel27.Enabled := false;
      QRLabel27.Top := 107;

      if Recepcija_prm='TERME_MB' then begin
        StevRacuna.Top := QRLabel67.Top;
        StevRacuna.Left := QRDBTextBiva_do.Left;
        StevRacuna.Alignment := taLeftJustify;
        Zaporedni.Top := QRLabel67.Top;
        Zaporedni.Left := StevRacuna.Left + 45;
        QRLabel67.Enabled := true;
      end
      else begin
        StevRacuna.Top := 127;
        StevRacuna.Alignment := taLeftJustify;
        StevRacuna.Font.Size := 8;
        Zaporedni.Top := 127;
        Zaporedni.Font.Size := 8;
        QRLabel67.Enabled := false;
      end;

      QRDBText24.Enabled := true;
      QRDBText24.AutoSize := true;
      //QRDBText25.Top := 107;
      QRLabel9.Enabled := false;

      QRDBText20.Top := QRDBText24.Top + 20;
      QRDBText20.Left := QRDBText20.Left - 52;
      QRDBText20.Alignment := taLeftJustify;
      QRDBText20.Font.Size := 8;
      QRLabel26.Top := QRDBText24.Top + 20;
      QRLabel26.Left := QRLabel26.Left - 52;
      QRLabel26.Font.Size := 8;
    end
    else begin
      QRDBText25.Enabled := true;
      QRDBText25.Top := 107;
      QRLabel27.Enabled := true;
      QRLabel27.Top := 107;
      StevRacuna.Left := 190;
      StevRacuna.Font.Size := 8;
      Zaporedni.Left := 237;
      Zaporedni.Font.Size := 8;
    end;
  end
  else begin
    QRDBText25.Enabled := false;
    QRLabel27.Enabled := false;
  end;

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
    QRDBText27.left := 170;
    QRDBTextPartner.left := 170;

    QRDBText2.Left := 48;
    QRDBText2.Width := 148;
  end
  else if AnalitRacun_prm then begin
    QRShape5.Left := 20;
    QRShape5.Width := 493;
    QRShape6.Left := 20;
    QRShape6.Width := 493;
    QRDBTextDatum.Enabled := true;
    QRDBTextStoritev.Left := 20;
    QRDBTextStoritev.Width := 200;
    QRDBTextDatum.Left := 224;
    QRDBTextDatum.Width := 50{60};
    QRDBTextProcent.Left := 275;
    QRDBTextProcent.Width := 33;
    QRDBTextKolicina.Left := 310;
    QRDBTextKolicina.Width := 35;
    QRDBTextCena.Left := 348;
    QRDBTextCena.Width := 65;
    QRDBTextZnesek.Left := 414;
    QRDBTextZnesek.Width := 100;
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
  end
  else if (Recepcija_prm='KRKA_ZDR') and PredponaNazivCenikovRacun_prm then begin
    QRShape5.Left := 12;
    QRShape5.Width := 504;
    QRShape6.Left := 12;
    QRShape6.Width := 504;
    QRDBTextDatum.Enabled := true;
    QRDBTextStoritev.Left := 12;
    QRDBTextStoritev.Width := 305;
    QRDBTextDatum.Enabled := false;
    QRDBTextProcent.Left := 251;
    QRDBTextProcent.Width := 33;
    QRDBTextKolicina.Left := 292;
    QRDBTextKolicina.Width := 41;
    QRDBTextCena.Left := 336;
    QRDBTextCena.Width := 73;
    QRDBTextZnesek.Left := 414;
    QRDBTextZnesek.Width := 100;
  end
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
  end;

  if (Recepcija_prm <> 'HIT') AND (not ((Recepcija_prm='PALACE')AND(SIT_str='KN'))) then begin
    QRShape7.Enabled := false;
    QRExpr1.Enabled := false;
    QRExpr2.Enabled := false;
    QRExpr3.Enabled := false;
  end;


  Detail_Taksa.Enabled := false;

  lblKrajIzdaje.Enabled := false;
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

  QRLabel65.Enabled := false;
  QRLabel66.Enabled := false;

  lblTujaSifra.Enabled := false;

  if (Recepcija_prm = 'UNIOR') OR
     (Recepcija_prm = 'DOBRNA') OR
     (Recepcija_prm = 'KRKA') then begin
    QuickReport.Page.TopMargin := 13{40};
    QuickReport.Page.LeftMargin := 33;
    OpisGlava_1.Enabled := false;
    OpisGlava_2.Enabled := false;
    OpisGlava_3.Enabled := false;
    OpisGlava_4.Enabled := false;
    ZiroRac.Enabled := false;
    DavcStev.Enabled := false;
    lblE_mail.Enabled := false;
    Noga_rac.Enabled := false;

    if OpisGlava_prm then begin
      DolociOpisGlave;

      ZiroRac.Enabled := true;
      DavcStev.Enabled := true;
      ZiroRac.Caption  := 'Trans. raèun: 04430-0000876606';
      DavcStev.Caption := 'ID dav. št. : SI85378135';

      OpisRac_Dobav.Font.Size := 12;
    end;
  end
  else if Recepcija_prm = 'GOLF' then begin
    QuickReport.Page.TopMargin := 13{40};
    QuickReport.Page.LeftMargin := 33;
    OpisGlava_1.Enabled := false;
    OpisGlava_2.Enabled := false;
    OpisGlava_3.Enabled := false;
    OpisGlava_4.Enabled := false;
    ZiroRac.Enabled := false;
    DavcStev.Enabled := false;
    lblE_mail.Enabled := false;

    lblSoba.Enabled := false;
    lblStevilkeSob.Enabled := false;
    lblGostov.Enabled := false;
    lblStGostov.Enabled := false;

    Noga_rac.Enabled := false;
    Pozdrav_11.Enabled := true;
    Pozdrav_21.Enabled := true;
    Pozdrav_31.Enabled := true;
    Pozdrav_41.Enabled := true;
    Pozdrav_51.Enabled := true;
  end
  else if Recepcija_prm = 'KAMP' then begin
    QuickReport.Page.TopMargin := 13{40};
    QuickReport.Page.LeftMargin := 33;

    ZiroRac.Enabled := false;
    DavcStev.Enabled := false;
    lblE_mail.Enabled := false;
    lblSoba.Caption := 'prostor';

    Noga_rac.Enabled := false;
    Pozdrav_11.Enabled := false;
    Pozdrav_21.Enabled := false;
    Pozdrav_31.Enabled := false;
    Pozdrav_41.Enabled := false;
    Pozdrav_51.Enabled := false;

    {DolociOpisGlave;}

    {ZiroRac.Enabled := true;
    DavcStev.Enabled := true;
    lblE_mail.Enabled := true;
    DavcStev.Caption := 'Tel.: +386 (0)4 5752000';
    ZiroRac.Caption := 'Internet: http://camping.bled.si';
    lblE_mail.Caption := 'E-mail : info@camping.bled.si';
    lblSoba.Caption := 'prostor';


    Noga_rac.Enabled := false;
    Pozdrav_11.Enabled := true;
    Pozdrav_21.Enabled := true;
    Pozdrav_31.Enabled := true;
    Pozdrav_41.Enabled := true;
    Pozdrav_51.Enabled := true;

    DolociOpisGlave;}
  end
  else if (Recepcija_prm = 'HIT') then begin
    Child_Fisk.ParentBand := Glava_HIT;
    Glava_rac.BandType := rbChild;
    Glava_fakt.BandType := rbChild;
    Glava_HIT.BandType := rbPageHeader;
    Glava_HIT.HasChild := true;
    ImeGosta_1.Left := 48;
    ImeGosta_2.Left := 48;
    ImeGosta_3.Left := 48;
    ImeGosta_4.Left := 48;
    QRShape1.Left := 48;
    QRShape1.Width := 465;
    psQrBarcode1.Left := 48;
    QRLabel63.Left := 48;
    QRDBText33.Left := QRLabel63.Left + 24;



    {Glava_HIT.Height := 172;}

    QRLabel28.Enabled := Prevedi_prm;
    QRLabel32.Enabled := Prevedi_prm;
    QRLabel33.Enabled := Prevedi_prm;
    lblPIB.Enabled := Prevedi_prm;
    lblPDU.Enabled := Prevedi_prm;
    QRLabel34.Enabled := Prevedi_prm;

    QuickReport.Page.TopMargin := 13{40};
    QuickReport.Page.LeftMargin := 33;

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
          (Recepcija_prm='DELFIN')OR(Recepcija_prm='ADRIA') then begin
    QuickReport.Page.TopMargin := 13{40};
    QuickReport.Page.LeftMargin := 33;
    OpisGlava_1.Enabled := false;
    OpisGlava_2.Enabled := false;
    OpisGlava_3.Enabled := false;
    OpisGlava_4.Enabled := false;

    if OpisGlava_prm then
      DolociOpisGlave;

    ZiroRac.Enabled := false;
    DavcStev.Enabled := false;
    lblE_mail.Enabled := false;
    DavcStev.Caption := 'Tel.: +386 (0)4 -----';
    ZiroRac.Caption := 'Internet: http://cmpingbled.s5.net';
    lblE_mail.Caption := 'E-mail : cmpingbled@s5.net';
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

    if Recepcija_prm = 'LARIX' then begin
      if OpisGlava_prm then begin
        DolociOpisGlave;

        ZiroRac.Enabled := true;
        DavcStev.Enabled := true;
        DavcStev.Caption := 'ID ŠT: SI39467481';
        ZiroRac.Caption := 'Telefon ( 04 ) 588 41 00';
      end;

      Pozdrav_11.Enabled := true;
      Pozdrav_21.Enabled := true;
      Pozdrav_31.Enabled := true;
      Pozdrav_41.Enabled := true;
      Pozdrav_41.Caption := 'Grazie, arrivederci!';
      Pozdrav_51.Enabled := false;
    end;

    if (Recepcija_prm = 'BLED_GHT')OR(Recepcija_prm = 'PALACE')OR(Recepcija_prm = 'OLIMJE')OR(Recepcija_prm = 'LARIX')OR(Recepcija_prm='CATEZ')OR(Recepcija_prm='DELFIN')OR(Recepcija_prm='ADRIA') then begin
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
    end;
    if Recepcija_prm = 'KRKA_ZDR' then begin
      Pozdrav_11.Enabled := true;
      Pozdrav_21.Enabled := true;
      Pozdrav_31.Enabled := true;
      Pozdrav_41.Enabled := true;
      Pozdrav_41.Caption := 'Grazie, arrivederci!';
      Pozdrav_51.Enabled := false;
      NogaRacuna.Height := 105 {68};
    end;

    if DodatniPodpisnik_prm then begin
      QRLabel47.Left := lblPodpis.Left;
      QRLabel47.Top := lblPodpis.Top + 30;
    end;

    if Recepcija_prm = 'DELFIN' then begin
      Pozdrav_51.Enabled := true;
      Pozdrav_51.Caption := 'Turistièna in promocijska taksa sta zaraèunani v imenu in za raèun Obèine Izola';
    end;

    if Recepcija_prm = 'OLIMJE' then begin
      OpisRac_Dobav.Font.Size := 12;
      {Pozdrav_11.Enabled := true;
      Pozdrav_21.Enabled := true;
      Pozdrav_31.Enabled := true;
      Pozdrav_41.Enabled := true;
      Pozdrav_41.Caption := 'Grazie, arrivederci!';}
      Pozdrav_51.Enabled := true;
      Pozdrav_51.Caption := 'Turistièna taksa je zaraèunana v imenu in za raèun obèine Podèetrtek';

      if Prevedi_prm AND (SIT_str='KN') then begin
        Pozdrav_41.Enabled := true;
        Pozdrav_41.Caption := 'PDV uraèunat u cijenu.';
        Pozdrav_51.Enabled := true;
        Pozdrav_51.Caption := 'Boravišna pristojba i porez na potrošnju neoporezivi sukladno èl. 8 st. 1. Zakona o PDV.';

        Detail_Taksa.Enabled := true;
        Detail_Taksa.Bands.HasFooter := false;
        QRDBText8.Enabled := false;
        QRDBText9.Enabled := false;
        QRDBText10.Enabled := false;

        Detail_Taksa.DataSet := sqlRacuni_otroci;
        QRDBText1.DataSet := sqlRacuni_otroci;
        QRDBText7.DataSet := sqlRacuni_otroci;

        QRDBText1.DataField := 'NAZIV';
        QRDBText1.Width := 200;
        QRDBText1.Font.Size := 8;
        QRDBText7.DataField := 'NAZIV_TT';
        QRDBText7.Left := 224;
        QRDBText7.Width := 280;
        QRDBText7.Font.Size := 8;
      end;
    end;
  end
  else if Recepcija_prm = 'ZDR_DOM' then begin
    QuickReport.Page.TopMargin := 20;
    QuickReport.Page.LeftMargin := 33;
    OpisGlava_1.Enabled := false;
    OpisGlava_2.Enabled := false;
    OpisGlava_3.Enabled := false;
    OpisGlava_4.Enabled := false;
    ZiroRac.Enabled := false;
    DavcStev.Enabled := false;
    lblE_mail.Enabled := false;

    lblKrajIzdaje.Enabled := true;
    lblKrajIzdaje.Top := 65;
    lblKrajIzdaje.Left := 350;

    lblHotel.Enabled := true;
    lblImeHotela.Enabled := true;

    OpisRac_Dobav.Enabled := false;
    QRLabel10.Enabled := false;
    QRLabel11.Enabled := false;
    QRLabel12.Enabled := false;

    StevRacuna.Left := 54;
    StevRacuna.Top := 86;
    Zaporedni.Left := 101;
    Zaporedni.Top := 86;
    OpisInfo.Top := 65;

    lblStRacun.Enabled := false;
    lblDatumRac.Enabled := false;
    lblDatumPrihod.Enabled := false;
    lblDatumOdhod.Enabled := false;
    QRShape1.Enabled := false;

    {NogaRacuna.Enabled := false;
    lblPodpis.Enabled := false;
    lblReceptor.Enabled := false;
    ImeReceptorja_1.Enabled := false;}
    Detail_tarife.Bands.HasFooter := false;


    lblDolgRacuna.Top := 90;
    DolgRacunaZn.Top := 90;
    ZneskiRacuna.Height := 112;

    Detail_Taksa.Enabled := true;

    Noga_rac.Enabled := true;
    Noga_rac.Height := 385;
    Pozdrav_1.Enabled := false;
    Pozdrav_2.Enabled := false;
    Pozdrav_3.Enabled := false;
    Pozdrav_4.Enabled := false;
  end
  else if Recepcija_prm = 'GARNI' then begin
    QuickReport.Page.TopMargin := 35;
    QuickReport.Page.LeftMargin := 28;

    ZiroRac.Enabled := true;
    ZiroRac.Caption := 'Trans. raèun: 90672-0000000352';
    DavcStev.Enabled := true;
    lblKrajIzdaje.Enabled := true;
    lblKrajIzdaje.Caption := 'Kraj izdaje: MARIBOR';
    lblKrajIzdaje.Font.Size := 10;
    lblKrajIzdaje.Font.Style := [fsItalic];
    lblE_mail.Enabled := false;

    Noga_rac.Enabled := true;
    ImeReceptorja_2.Enabled := false;
    DolociOpisGlave;
  end
  else begin
    QuickReport.Page.TopMargin := 38{65};
    QuickReport.Page.LeftMargin := 28;
    OpisGlava_1.Enabled := false;
    OpisGlava_2.Enabled := false;
    OpisGlava_3.Enabled := false;
    OpisGlava_4.Enabled := false;
    ZiroRac.Enabled := false;
    lblE_mail.Enabled := false;
    DavcStev.Enabled := true;
    DavcStev.Caption := 'ID ŠT: SI50534220';
    DavcStev.Left := 260;
    DavcStev.Top := 40;
    lblGostov.Enabled := false;
    lblStGostov.Enabled := false;
    Noga_rac.Enabled := true;
    ImeReceptorja_2.Enabled := false;
  end;

  LFoot1.Enabled := Recepcija_prm = 'CATEZ';
  LFoot2.Enabled := Recepcija_prm = 'CATEZ';
  LFoot3.Enabled := Recepcija_prm = 'CATEZ';
  LFoot4.Enabled := Recepcija_prm = 'CATEZ';
  LFoot5.Enabled := Recepcija_prm = 'CATEZ';
  LFoot6.Enabled := Recepcija_prm = 'CATEZ';
  LFoot7.Enabled := Recepcija_prm = 'CATEZ';
  LFoot8.Enabled := Recepcija_prm = 'CATEZ';
  QRShape8.Enabled := Recepcija_prm = 'CATEZ';
  QRShape9.Enabled := Recepcija_prm = 'CATEZ';
  QRShape10.Enabled := Recepcija_prm = 'CATEZ';

  if Recepcija_prm='TERME_MB' then begin
    QRLabel65.Top := lblHotel.Top;
    QRLabel66.Top := QRLabel65.Top;
    QRLabel65.Enabled := true;
    QRLabel66.Enabled := true;
  end;


  if (Recepcija_prm='PALACE') OR (Recepcija_prm='BLED_GHT') then
    QRLabel11.Caption := 'INVOICE';

  if (Recepcija_prm = 'CATEZ')OR(Recepcija_prm='DELFIN') then begin
    QRLabel11.Caption := 'INVOICE';
    lblHotel.Caption := 'Objekt:';

    {GroupHeaderBand1}
    QRLabel16.Caption := 'Storitev';
    QRLabel16.Left := QRDBTextStoritev.Left;

    QRLabel18.Caption := 'Rezerv.';
    QRLabel18.Left := QRDBTextDatum.Left;

    QRLabel21.Left := QRDBTextProcent.Left + QRDBTextProcent.Width - QRLabel21.Width;

    QRLabel13.Left := QRDBTextKolicina.Left + QRDBTextKolicina.Width - QRLabel13.Width;

    QRLabel17.Caption := 'Cena';
    QRLabel17.Left := QRDBTextCena.Left + QRDBTextCena.Width - QRLabel17.Width;

    QRLabel18.Enabled := AvansJeRacun_prm;
    QRLabel22.Enabled := false;
    QRLabel20.Enabled := false;


    Noga_rac.Enabled := true;
    ImeReceptorja_2.Enabled := false;
    Pozdrav_1.Enabled := false;
    Pozdrav_2.Enabled := false;
    Pozdrav_3.Enabled := false;
    Pozdrav_4.Enabled := false;

    QRDBSifP.DataField := 'STEVILKA';
    QRDBSifP.Enabled := false;
    QRDBTextNazivPlac.Width := 80+49;
  end;

  if TT_klavzula_prm<>'' then begin
    Pozdrav_51.Enabled := true;
    Pozdrav_51.Caption := TT_klavzula_prm;
    if Recepcija_prm='HIT' then begin
      Pozdrav_51.Top := 115;
      Pozdrav_51.Font.Size := 8;
      case AlignmentFoot_prm of
        0 : Pozdrav_51.Alignment := taCenter;
        1 : Pozdrav_51.Alignment := taLeftJustify;
        2 : Pozdrav_51.Alignment := taRightJustify;
      end;
    end;
  end;

  if Extrafoot_prm then begin
    Noga_rac.Enabled := true;
    ImeReceptorja_2.Enabled := false;
    Pozdrav_1.Enabled := false;
    Pozdrav_2.Enabled := false;
    Pozdrav_3.Enabled := false;
    Pozdrav_4.Enabled := false;

    QRShape8.Enabled := false;
    QRShape9.Enabled := false;
    QRShape10.Enabled := false;

    LFoot1.Font.Name := FontNameFoot_prm;
    LFoot2.Font.Name := FontNameFoot_prm;
    LFoot3.Font.Name := FontNameFoot_prm;
    LFoot4.Font.Name := FontNameFoot_prm;
    LFoot5.Font.Name := FontNameFoot_prm;
    LFoot6.Font.Name := FontNameFoot_prm;
    LFoot7.Font.Name := FontNameFoot_prm;
    LFoot8.Font.Name := FontNameFoot_prm;

    LFoot1.font.Size:=FontSizeFoot_prm;
    LFoot2.font.Size:=FontSizeFoot_prm;
    LFoot3.font.Size:=FontSizeFoot_prm;
    LFoot4.font.Size:=FontSizeFoot_prm;
    LFoot5.font.Size:=FontSizeFoot_prm;
    LFoot6.font.Size:=FontSizeFoot_prm;
    LFoot7.font.Size:=FontSizeMaliFoot_prm;
    LFoot8.font.Size:=FontSizeMaliFoot_prm;


    LFoot1.Caption:=foot1_prm;
    LFoot2.Caption:=foot2_prm;
    LFoot3.Caption:=foot3_prm;
    LFoot4.Caption:=foot4_prm;
    LFoot5.Caption:=foot5_prm;
    LFoot6.Caption:=foot6_prm;
    LFoot7.Caption:=foot7_prm;
    LFoot8.Caption:=foot8_prm;

    LFoot1.Enabled := foot1_prm <> '';
    LFoot2.Enabled := foot2_prm <> '';
    LFoot3.Enabled := foot3_prm <> '';
    LFoot4.Enabled := foot4_prm <> '';
    LFoot5.Enabled := foot5_prm <> '';
    LFoot6.Enabled := foot6_prm <> '';
    LFoot7.Enabled := foot7_prm <> '';
    LFoot8.Enabled := foot8_prm <> '';

    case AlignmentFoot_prm of
      0 : begin
            LFoot1.Alignment := taCenter;
            LFoot2.Alignment := taCenter;
            LFoot3.Alignment := taCenter;
            LFoot4.Alignment := taCenter;
            LFoot5.Alignment := taCenter;
            LFoot6.Alignment := taCenter;
            LFoot7.Alignment := taCenter;
            LFoot8.Alignment := taCenter;
          end;
      1 : begin
            LFoot1.Alignment := taLeftJustify;
            LFoot2.Alignment := taLeftJustify;
            LFoot3.Alignment := taLeftJustify;
            LFoot4.Alignment := taLeftJustify;
            LFoot5.Alignment := taLeftJustify;
            LFoot6.Alignment := taLeftJustify;
            LFoot7.Alignment := taLeftJustify;
            LFoot8.Alignment := taLeftJustify;

            LFoot1.Font.Style := [fsBold];

{            LFoot1.Font.Name := 'Lucida Console';
            LFoot6.Font.Name := 'Courier New';}
          end;
      2 : begin
            LFoot1.Alignment := taRightJustify;
            LFoot2.Alignment := taRightJustify;
            LFoot3.Alignment := taRightJustify;
            LFoot4.Alignment := taRightJustify;
            LFoot5.Alignment := taRightJustify;
            LFoot6.Alignment := taRightJustify;
            LFoot7.Alignment := taRightJustify;
            LFoot8.Alignment := taRightJustify;
          end;
    end;


    if VisinaFoot_prm<>0 then
      Noga_rac.Height:=VisinaFoot_prm;
  end;

  if DobavnicaJeFakt_prm AND (not Noga_rac.Enabled) then begin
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
    QuickReport.Page.BottomMargin := BottomMargin_prm; {115;}

  ChildBand3.Height := Detail_tarife.Height;
  ChildBand3.Font.Size := Detail_tarife.Font.Size;
  ChildBand3.Font.Style := Detail_tarife.Font.Style;

  if DDV_prm AND Prevedi_prm AND ((SIT_str = 'KN') OR (SIT_str = 'EUR')) then begin
  {  QRDBText3.Left := 228;
    QRLabel37.Left := 228;

    QRLabel1.Left := 255;
    QRLabel38.Left := 255;

    QRLabel43.Left := 284;
    QRDBText4.Left := 266;
    QRLabel39.Left := 266;
    QRExpr1.Left := 266;

    QRLabel44.Left := 369;
    QRDBText5.Left := 350;
    QRLabel40.Left := 350;
    QRExpr2.Left := 350;

    QRLabel45.Left := 452;
    QRDBText6.Left := 434;
    QRLabel41.Left := 434;
    QRExpr3.Left := 434;

    QRDBText4.Width := 65;
    QRLabel39.Width := 65;
    QRExpr1.Width := 65;

    QRDBText5.Width := 65;
    QRLabel40.Width := 65;
    QRExpr2.Width := 65;

    QRDBText6.Width := 65;
    QRLabel41.Width := 65;
    QRExpr3.Width := 65;

    QRLabel52.Enabled := true;
    QRLabel53.Enabled := true;  }
  end
  else begin
    QRDBText3.Left := 222;
    QRLabel37.Left := 222;

    QRLabel1.Left := 255;
    QRLabel38.Left := 255;

    QRLabel43.Left := 284;
    QRDBText4.Left := 266;
    QRLabel39.Left := 266;
    QRExpr1.Left := 266;

    QRLabel44.Left := 369;
    QRDBText5.Left := 350;
    QRLabel40.Left := 350;
    QRExpr2.Left := 350;

    QRLabel45.Left := 452;
    QRDBText6.Left := 434;
    QRLabel41.Left := 434;
    QRExpr3.Left := 434;

    QRDBText4.Width := 80;
    QRLabel39.Width := 80;
    QRExpr1.Width := 80;

    QRDBText5.Width := 80;
    QRLabel40.Width := 80;
    QRExpr2.Width := 80;

    QRDBText6.Width := 80;
    QRLabel41.Width := 80;
    QRExpr3.Width := 80;

    QRLabel52.Enabled := false;
    QRLabel53.Enabled := false;
  end;


  QRLabel36.Left := QRDBText2.Left;
  QRLabel36.Width := QRDBText2.Width;


  slika.Enabled := False;
  slika1.Enabled := False;
  slika2.Enabled := False;

// slika v glavi
  if (GSlikaZaGlavo <> '') and (FileExists(GSlikaZaGlavo)) then begin
    slika.top := GSlikaRacTop;
    slika.Left:= GSlikaRacLevo;
    slika.Picture.LoadFromFile(GSlikaZaGlavo);
    slika.enabled := True;
  end;

// slika na raèunu
  if (GSlikaZaRacun <> '') and (FileExists(GSlikaZaRacun)) then begin
    slika1.Top   := GSlikaRacTop;
    slika1.Left  := GSlikaRacLevo;
    Slika1.Width := GSlikaRacWidth;
    Slika1.Height:= GSlikaRacHeight;
    slika1.Picture.LoadFromFile(GSlikaZaRacun);
    slika1.enabled := True;
  end;

// slika na raèunu 2
  if (GSlikaZaRacun2 <> '') and (FileExists(GSlikaZaRacun2)) then begin
    slika2.Top   := GSlikaRacTop2;
    slika2.Left  := GSlikaRacLevo2;
    Slika2.Width := GSlikaRacWidth2;
    Slika2.Height:= GSlikaRacHeight2;
    slika2.Picture.LoadFromFile(GSlikaZaRacun2);
    slika2.enabled := True;
    slika2.SendToBack;
  end;


  if TRR_prm<>'' then begin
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
  end;


  OpisCPT.Enabled := PrintCPT_prm;
  ZnesekCPT.Enabled := PrintCPT_prm {OR (SifraHIT_Tocke_prm<>0)};


  Uprava_1.Enabled := false;
  Uprava_2.Enabled := false;
  Uprava_3.Enabled := false;
  Uprava_4.Enabled := false;

  if Recepcija_prm = 'BLED_GHT' then begin
    Uprava_1.Enabled := Uprava_1_prm <> '';
    Uprava_2.Enabled := Uprava_2_prm <> '';
    Uprava_3.Enabled := Uprava_3_prm <> '';
    Uprava_4.Enabled := Uprava_4_prm <> '';

    Uprava_1.Left := 400;
    Uprava_2.Left := 400;
    Uprava_3.Left := 400;
    Uprava_4.Left := 400;

    Uprava_1.Caption := Uprava_1_prm;
    Uprava_2.Caption := Uprava_2_prm;
    Uprava_3.Caption := Uprava_3_prm;
    Uprava_4.Caption := Uprava_4_prm;

    lblReceptor.Left := 16;
    lblPodpis.Left := 16;
    ImeReceptorja_1.Left := 92;
  end;


  Glava_fakt.Height := 270;
end;

procedure TQRListForm.FormResize(Sender: TObject);
var
  i,j, lastbtnidx: Integer;
  form: TQRStandardPreview;
  bt: TButton;
begin
  if (RacunNaEmail_prm) and (Sender.ClassName = 'TQRStandardPreview') then
  begin
    form := (Sender as TQRStandardPreview);
    for j:= 0 to form.ComponentCount -1 do
    begin
      if form.Components[j].Name = 'btEmail' then
      begin
        lastbtnidx := form.ToolBar1.ButtonCount - 1;
        bt := (form.Components[j] as TButton);
        bt.Left := form.ToolBar1.Buttons[lastbtnidx].Left + form.ToolBar1.Buttons[lastbtnidx].Width + 10;
        bt.Top := form.ToolBar1.Buttons[lastbtnidx].Top + 5;

        // Èe je gumb izven okna predogleda ga prilepimo na desno stran okna
        if (bt.Left + bt.Width) > form.Width then bt.Left := (bt.Left) - ((bt.Left + bt.Width) - form.Width) - 20;

        Break;
      end;
    end;
  end;
end;

procedure TQRListForm.PoljaGroupHeaderBand1(R_D : byte);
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
  QRLabel13.Left := 44;
  QRLabel16.Left := 96;
  QRLabel17.Left := 152;
  QRLabel18.Left := 232;
  QRLabel22.Left := 264;
  QRLabel20.Left := 324;
  QRLabel21.Left := 390;
  QRLabel15.Left := 488;

  QRLabel13.Enabled := true;
  QRLabel16.Enabled := true;
  QRLabel17.Enabled := true;
  QRLabel18.Enabled := true;
  QRLabel22.Enabled := true;
  QRLabel20.Enabled := true;
  QRLabel21.Enabled := true;
  QRLabel15.Enabled := true;

  if (R_D=1) AND NetoIzpis_prm then begin
    QRLabel13.Caption := 'Kolièina';
    QRLabel16.Caption := 'Neto cena';
    QRLabel17.Caption := 'Neto znesek';
    QRLabel18.Caption := 'Popust';
    QRLabel22.Caption := 'Osnova za davek';
    QRLabel20.Caption := 'Stopnja';
    QRLabel21.Caption := 'Davek';
    QRLabel15.Caption := 'Znesek';

    S := PostaviTUJI(Rac_JEZIK_SK, 22, OK);
    if OK then QRLabel13.Caption := S;
    S := PostaviTUJI(Rac_JEZIK_SK, 23, OK);
    if OK then QRLabel16.Caption := S;
    S := PostaviTUJI(Rac_JEZIK_SK, 24, OK);
    if OK then QRLabel17.Caption := S;
    S := PostaviTUJI(Rac_JEZIK_SK, 25, OK);
    if OK then QRLabel18.Caption := S;
    S := PostaviTUJI(Rac_JEZIK_SK, 26, OK);
    if OK then QRLabel22.Caption := S;
    S := PostaviTUJI(Rac_JEZIK_SK, 27, OK);
    if OK then QRLabel20.Caption := S;
    S := PostaviTUJI(Rac_JEZIK_SK, 28, OK);
    if OK then QRLabel21.Caption := S;
    S := PostaviTUJI(Rac_JEZIK_SK, 29, OK);
    if OK then QRLabel15.Caption := S;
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

    S := PostaviTUJI(Rac_JEZIK_SK, 17, OK);
    if OK then QRLabel16.Caption := S;
    S := PostaviTUJI(Rac_JEZIK_SK, 18, OK);
    if OK then QRLabel18.Caption := S;
    S := PostaviTUJI(Rac_JEZIK_SK, 19, OK);
    if OK then QRLabel21.Caption := S;
    S := PostaviTUJI(Rac_JEZIK_SK, 20, OK);
    if OK then QRLabel13.Caption := S;
    S := PostaviTUJI(Rac_JEZIK_SK, 21, OK);
    if OK then QRLabel17.Caption := S;
    S := PostaviTUJI(Rac_JEZIK_SK, 29, OK);
    if OK then QRLabel15.Caption := S;

    QRLabel18.Enabled := AvansJeRacun_prm;
    QRLabel22.Enabled := false;
    QRLabel20.Enabled := false;
  end;

  QRLabel43.Enabled := (Recepcija_prm='PALACE')AND(SIT_str='KN')AND(dmOdjava.tblRacuni['TIP_PLACILO_ID']=1);
  QRLabel44.Enabled := (Recepcija_prm='PALACE')AND(SIT_str='KN')AND(dmOdjava.tblRacuni['TIP_PLACILO_ID']=1);
  QRLabel45.Enabled := (Recepcija_prm='PALACE')AND(SIT_str='KN')AND(dmOdjava.tblRacuni['TIP_PLACILO_ID']=1);
  QRLabel53.Enabled := (Recepcija_prm='PALACE')AND(SIT_str='KN')AND(dmOdjava.tblRacuni['TIP_PLACILO_ID']=1);
  QRShape11.Enabled := (Recepcija_prm='PALACE')AND(SIT_str='KN')AND(dmOdjava.tblRacuni['TIP_PLACILO_ID']=1);

  S := PostaviTUJI(Rac_JEZIK_SK, 32, OK);
  if OK then QRLabel43.Caption := S;
  S := PostaviTUJI(Rac_JEZIK_SK, 33, OK);
  if OK then QRLabel44.Caption := S;
  S := PostaviTUJI(Rac_JEZIK_SK, 34, OK);
  if OK then QRLabel45.Caption := S;



  QRLabel46.Enabled := (R_D=1) AND DobavnicaJeFakt_prm AND (Recepcija_prm='PALACE')AND(SIT_str='KN')AND(dmOdjava.tblRacuni['TIP_PLACILO_ID']=1);
  QRLabel47.Enabled := (R_D=1) AND DobavnicaJeFakt_prm AND (Recepcija_prm='PALACE')AND(SIT_str='KN')AND(dmOdjava.tblRacuni['TIP_PLACILO_ID']=1);
  Podpisnik.Enabled := (R_D=1) AND DobavnicaJeFakt_prm AND (Recepcija_prm='PALACE')AND(SIT_str='KN')AND(dmOdjava.tblRacuni['TIP_PLACILO_ID']=1);

  S := PostaviTUJI(Rac_JEZIK_SK, 30, OK);
  if OK then QRLabel46.Caption := S;
  S := PostaviTUJI(Rac_JEZIK_SK, 12, OK);
  if OK then QRLabel47.Caption := S;

  Podpisnik.Caption := Podpisnik_prm;


  if (R_D=1) AND DobavnicaJeFakt_prm AND (dmOdjava.tblRacuni['TIP_PLACILO_ID']=1) then begin
    NogaRacuna.Height := 215; {192;}
    QRLabel48.Enabled := true;
    QRLabel49.Enabled := true;
    QRLabel50.Enabled := true;
    QRLabel51.Enabled := true;

    QRLabel55.Enabled := true;

    S := PostaviTUJI(Rac_JEZIK_SK, 31, OK);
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
  else if FiskalDLL_prm AND (not FiskalSI_prm) AND (not F_CROQRKODA) AND (dmOdjava.tblRacuni['TIP_PLACILO_ID']=0) AND (dmOdjava.tblRacuniFISKALIZACIJA.AsInteger=1) then begin
//  else if FiskalDLL_prm AND (not FiskalSI_prm) AND (dmOdjava.tblRacuni['TIP_PLACILO_ID']=0) AND (dmOdjava.tblRacuniFISKALIZACIJA.AsInteger=1) then begin
    NogaRacuna.Height := 215; {192;}
    QRLabel48.Enabled := false;
    QRLabel49.Enabled := true;
    QRLabel50.Enabled := true;
    QRLabel51.Enabled := false;

    QRLabel55.Enabled := false;

    QRLabel48.Caption := '';
    QRLabel49.Caption := 'JIR: ' + dmOdjava.tblRacuniF_OZNAKA_DU.AsString;
    QRLabel50.Caption := 'ZKI: ' + dmOdjava.tblRacuniF_PODPIS.AsString;
    QRLabel51.Caption := '';
  end
  else if (not SAVA_Tocka_prm) AND (not IzpisiHIT_Tocke) then begin

    if Recepcija_prm = 'KRKA_ZDR' then
      NogaRacuna.Height := 105
    else
      NogaRacuna.Height := 125;

    QRLabel48.Enabled := false;
    QRLabel49.Enabled := false;
    QRLabel50.Enabled := false;
    QRLabel51.Enabled := false;
    QRLabel55.Enabled := false;

  end;
end;


procedure TQRListForm.PostaviStevGostovInSob;

  procedure PostaviSobe;
  const
    MaxSob = 4;
  var
    dmSQL1:TdmSql;
    I : integer;
  begin
    lblStevilkeSob.Caption := Stev_OznakaSobe(dmOdjava.tblRacuniOBRAT_ID.AsInteger,dmOdjava.tblRacuniPROSTOR_ID.AsInteger);

    try
      dmSQL1:=TdmSql.Create(self);
      try
        dmSQL1.Query(KonvertSQL.Prevedi_SQL(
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

        while (not dmSQL1.SQL.Eof) AND (I<=MaxSob) do begin
          if I>0 then
            lblStevilkeSob.Caption := lblStevilkeSob.Caption + ',';
          Inc(I);
          lblStevilkeSob.Caption := lblStevilkeSob.Caption +
                                    Stev_OznakaSobe(dmOdjava.tblRacuniOBRAT_ID.AsInteger,dmSQL1.SQL.FieldByName('PROSTOR_ID').AsInteger);

          dmSQL1.SQL.Next;
        end;
      except
      end;
    finally
      dmSQL1.Free;
      dmSQL1:=Nil;
    end;

    if (I>MaxSob) OR (I<=1) then
      lblStevilkeSob.Caption := Stev_OznakaSobe(dmOdjava.tblRacuniOBRAT_ID.AsInteger,dmOdjava.tblRacuniPROSTOR_ID.AsInteger);

    lblStevilkeSobF.Caption := lblStevilkeSob.Caption;
  end;

  procedure PostaviRezervacije;
  const
    Max = 2;
  var
    dmSQL1:TdmSql;
    I : integer;
    S : string;
    OK : boolean;
  begin
    lblStGostov.Caption := '';
    I := 0;

    if (dmOdjava.tblRacuni['TIP_PLACILO_ID']=1) OR (ShowRez_naRacunu_prm) then begin
      try
        dmSQL1:=TdmSql.Create(self);
        try
          dmSQL1.Query(KonvertSQL.Prevedi_SQL(
                      'select distinct REZERVACIJA_ID from ('+
                      'select PRIJAVA.REZERVACIJA_ID '+
                      'from RACUN_PRIJAVE,PRIJAVA '+
                      'where RACUN_PRIJAVE.PRIJAVA_ID=PRIJAVA.PRIJAVA_ID and '+
                            'RACUN_PRIJAVE.RACUN_ID='+IntToStr(dmOdjava.tblRacuni['RACUN_ID'])+' and '+
                            'RACUN_PRIJAVE.STATUS<>3 '+
                      'union '+
                      'select PRIJAVA.REZERVACIJA_ID '+
                      'from RACUNI,PRIJAVA '+
                      'where RACUNI.PRIJAVA_ID=PRIJAVA.PRIJAVA_ID and '+
                            'RACUNI.RACUN_ID='+IntToStr(dmOdjava.tblRacuni['RACUN_ID'])+
                      ') Tabela'), 'dbRecepc');

          while (not dmSQL1.SQL.Eof) do begin

            if dmSQL1.SQL.FieldByName('REZERVACIJA_ID').AsInteger <> 0 then begin
              if (I<Max) then begin
                if I>0 then
                  lblStGostov.Caption := lblStGostov.Caption + ',';

                lblStGostov.Caption := lblStGostov.Caption + IntToStr(dmSQL1.SQL.FieldByName('REZERVACIJA_ID').AsInteger);
              end;

              Inc(I);
            end;
            dmSQL1.SQL.Next;
          end;
        except
        end;
      finally
        dmSQL1.Free;
        dmSQL1:=Nil;
      end;

      if (I>Max) then
        lblStGostov.Caption := lblStGostov.Caption + ',...';
    end;

    if (I > 0) then begin
      lblGostov.Caption := 'rezervac.:';
      S := PostaviTUJI(Rac_JEZIK_SK, 61, OK);
      if OK then
        lblGostov.Caption := S;
      lblTujaSifra.Caption := 'ref.:';
      S := PostaviTUJI(Rac_JEZIK_SK, 62, OK);
      if OK then
        lblTujaSifra.Caption := S;


      lblGostov.Enabled := true;
      lblStGostov.Enabled := true;

      if ShowTujaSifraRez_prm AND (dmOdjava.tblRacuniTUJA_SIFRA.AsString <> '') then begin
        lblStGostov.Caption := lblStGostov.Caption + #13#10 + dmOdjava.tblRacuniTUJA_SIFRA.AsString;
        lblTujaSifra.Enabled := true;
      end;
      lblStGostov.AutoSize := true;
      lblStGostov.AutoStretch := true;


    end
    else begin
      lblGostov.Enabled := false;
      lblStGostov.Enabled := false;
    end;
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
      lblStGostov.Caption := IntToStr(1);
      lblGostov.Enabled := false;
      lblStGostov.Enabled := false;
    end;

  end;

begin
  PostaviSobe;
// Igor 15.11.2013 >>
  if (Recepcija_prm = 'BLED_GHT') OR ShowRez_naRacunu_prm then
    PostaviRezervacije;
// Igor 15.11.2013 <<

  if (Recepcija_prm <> 'TERME_MB') AND (Recepcija_prm <> 'BLED_GHT') AND (Recepcija_prm <> 'PALACE') AND (not ShowRez_naRacunu_prm) then
    PostaviGoste;
end;

procedure TQRListForm.PostaviVidnostPolj_H_P_racun(init : boolean);
begin
  if (Recepcija_prm='HIT') then begin
    if init then begin
      lblDatumPrihod.Enabled := true;
      QRDBTextBiva_od.Enabled := true;
      lblDatumOdhod.Enabled := true;
      QRDBTextBiva_do.Enabled := true;
      lblSoba.Enabled := true;
      lblStevilkeSob.Enabled := true;
      lblGostov.Enabled := true;
      lblStGostov.Enabled := true;
    end
    else if (dmOdjava.tblRacuniHOTEL_PROST.AsInteger = 2) then begin
      lblDatumPrihod.Enabled := false;
      QRDBTextBiva_od.Enabled := false;
      lblDatumOdhod.Enabled := false;
      QRDBTextBiva_do.Enabled := false;
      lblSoba.Enabled := false;
      lblStevilkeSob.Enabled := false;
      lblGostov.Enabled := false;
      lblStGostov.Enabled := false;
    end;
  end;
end;

procedure TQRListForm.Pozdrav_51Print(sender: TObject; var Value: string);
var
  S : string;
  OK : boolean;
begin
  if TT_klavzula_prm<>'' then begin

    S := PostaviTUJI_long(Rac_JEZIK_SK, 53, OK);
    if OK then
      Value := S
    else
      Value := TT_klavzula_prm;

  end;
end;

procedure TQRListForm.PostaviStoritve;
var
  SkrijPaket : boolean;

  function Naziv_storitve_str : string;
  begin
    if MsSql then
      Result := 'cast(STORITEV.NAZIV as varchar(40)) '
    else
      Result := 'trim(substr(storitev.naziv||''                                        '',1,40)) ';
  end;

// Igor 06.11.2013 >>
  function DavekProc_str : string;
  begin
    if SkrijPaket then
      Result := '1.0'
    else
      Result := 'RACUN_STORITVE.DAVEK_PROC';
  end;
// Igor 06.11.2013 <<

  function Pogoj_AvansniRacunKotPlacilo : string;
  begin
    Result := '';

    if AvansJeRacun_prm AND AvansniRacunKotPlacilo_prm AND (dmOdjava.tblRacuniVRSTA.AsInteger<>1) then
      Result := ' and RACUN_STORITVE.VRSTA_STORITVE <> ' + IntToStr(VrstaStor_avans_prm) + ' ';

  end;

begin
  with dmOdjava do begin
    sqlRacuni_storitve.Close;
    sqlRacuni_storitve.SQL.Clear;


    SkrijPaket := SkrijPaket_prm;
    if (RacunDZ_prm AND NetoIzpis_prm AND SkrijPaket_prm AND (tblRacuni['TIP_PLACILO_ID']<>Null) AND (tblRacuniDAVCNAST.AsString<>'')) OR
       ((dmOdjava.tblRacuni['TIP_PLACILO_ID']=1) AND ((Recepcija_prm='TERME_MB') OR DobavnicaJeFakt_prm)) then
      SkrijPaket := false;

    if (Recepcija_prm='PALACE') AND (SIT_str<>'KN') AND AutoInfoRacun then begin
      sqlRacuni_storitve.SQL.Add(KonvertSQL.Prevedi_SQL(
            '(select R.VRSTA_STORITVE,R.STORITEV_ID,max(R.CENIK_AI) as CENIK_AI,R.VEZA_ID,R.BON_ID, '+
                    Naziv_storitve_str + ' as NAZIV,STORITEV.STS_AKT,R.DAVEK_PROC,SYSDATE as DATUM, '+
                    'sum(R.KOLICINA) as Kolicina, '+
                    'sum(R.VREDNOST_POPUSTA) as VredPopusta, '+
                    'sum(R.Znesek) as Znesek, '+
                    'sum(R.ZnesekVLT) as ZnesekVLT '+
             'from STORITEV, '+
                  '(SELECT RACUN_STORITVE.VRSTA_STORITVE, '+
                          'RACUN_STORITVE.STORITEV_ID, '+
                          'RACUN_STORITVE.CENIK_AI,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID, '+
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
             ' group by R.VRSTA_STORITVE,R.STORITEV_ID,R.VEZA_ID,R.BON_ID,'+
                       'STORITEV.NAZIV,STORITEV.STS_AKT,R.DAVEK_PROC,R.CENA_SIT) '+
            'union ' +
            '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,1.0 as CENIK_AI,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                    Naziv_storitve_str + ' as NAZIV,STORITEV.STS_AKT,'+DavekProc_str+' as DAVEK_PROC,SYSDATE as DATUM,'+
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
                   'RACUN_STORITVE.VRSTA_STORITVE>4 and '+
                   'nvl(RACUN_STORITVE.HK_RACUN_ID,0) = 0 '+
                   Pogoj_AvansniRacunKotPlacilo +
             ' group by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                      'STORITEV.NAZIV,'+DavekProc_str+',STORITEV.STS_AKT)'+
            'union ' +
            '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,1.0 as CENIK_AI,RACUN_STORITVE.HK_RACUN_ID as VEZA_ID,RACUN_STORITVE.BON_ID,'+
                    Naziv_storitve_str + ' as NAZIV,STORITEV.STS_AKT,'+DavekProc_str+' as DAVEK_PROC,RACUN_STORITVE.DATUM,'+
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
                   'RACUN_STORITVE.VRSTA_STORITVE = 7 and RACUN_STORITVE.STORITEV_ID in (1,2,3) and '+
                   'nvl(RACUN_STORITVE.HK_RACUN_ID,0) <> 0 '+
             ' group by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.HK_RACUN_ID,RACUN_STORITVE.BON_ID,'+
                      'STORITEV.NAZIV,'+DavekProc_str+',RACUN_STORITVE.DATUM,STORITEV.STS_AKT)'+
            'union ' +
            '(select HK_GAST.VRSTA_STORITVE, HK_GAST.STORITEV_ID, '+
                    '1.0 as CENIK_AI, HK_GAST.RACUN_ID as VEZA_ID, '''' as BON_ID, '+
                    'HK_GAST.NAZIV,''0'' as STS_AKT, HK_GAST.DAVEK_PROC, '+
                    'to_date(HK_GAST.DATUM_RACUNA,''dd.mm.yyyy hh24:mi:ss'') as DATUM, '+
		    'HK_GAST.RACUN_ID as KOLICINA, '+
		    '0.0 as VREDNOST_POPUSTA, '+
		    'HK_GAST.ZNESEK, '+
		    'HK_GAST.ZNESEK as ZNESEKVLT '+
               'from (select distinct RACUN_STORITVE.HK_RACUN_ID '+
                       'from RACUN_STORITVE '+
                      'where RACUN_STORITVE.STATUS<>3 and '+
                            'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) + ' and '+
                            'RACUN_STORITVE.RACUN_ZAP=' + IntToStr(tblRacuni['RACUN_ZAP']) + ' and '+
                            'nvl(RACUN_STORITVE.IZPIS_DANE,0)<>1 and '+
                            'RACUN_STORITVE.VRSTA_STORITVE>4 and '+
                            '(not (RACUN_STORITVE.VRSTA_STORITVE=7 and RACUN_STORITVE.STORITEV_ID in (1,2,3))) and '+
                            'nvl(RACUN_STORITVE.HK_RACUN_ID,0) <> 0) RS, HK_GAST '+
               'where RS.HK_RACUN_ID = HK_GAST.RACUN_ID(+) )' ));
    end

    else if AnalitRacun_prm then begin    { analitièna oblika storitev - po dnevih }

      if Recepcija_prm = 'BLED_GHT' then begin
        if JeStorno then begin
          if Koncni then
            sqlRacuni_storitve.SQL.Add(KonvertSQL.Prevedi_SQL(
            '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,max(RACUN_STORITVE.CENIK_AI) as CENIK_AI,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                    Naziv_storitve_str + ' as NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,SYSDATE as DATUM,'+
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
             ' group by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                      'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,RACUN_STORITVE.CENA_SIT) '+
            'union all ' +
            '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,1.0 as CENIK_AI,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                    Naziv_storitve_str + ' as NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,SYSDATE as DATUM,'+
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
             ' group by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                      'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC) '+
            'union all ' +
            '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.CENIK_AI,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                    Naziv_storitve_str + ' as NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,RACUN_STORITVE.DATUM as DATUM,'+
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
            '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,max(RACUN_STORITVE.CENIK_AI) as CENIK_AI,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                    Naziv_storitve_str + ' as NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,SYSDATE as DATUM,'+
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
             ' group by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                      'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,RACUN_STORITVE.CENA_SIT) '+
            'union all ' +
            '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,1.0 as CENIK_AI,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                    Naziv_storitve_str + ' as NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,SYSDATE as DATUM,'+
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
             ' group by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                      'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC) '+
            'union all ' +
            '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.CENIK_AI,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                    Naziv_storitve_str + ' as NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,RACUN_STORITVE.DATUM as DATUM,'+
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
//                   Pogoj_AvansniRacunKotPlacilo +
                   'RACUN_STORITVE.VRSTA_STORITVE>=8)'));
        end
        else begin
          if Koncni then
            sqlRacuni_storitve.SQL.Add(KonvertSQL.Prevedi_SQL(
            '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,max(RACUN_STORITVE.CENIK_AI) as CENIK_AI,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                    Naziv_storitve_str + ' as NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,SYSDATE as DATUM,'+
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
             ' group by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                      'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,RACUN_STORITVE.CENA_SIT) '+
            'union all ' +
            '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,1.0 as CENIK_AI,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                    Naziv_storitve_str + ' as NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,SYSDATE as DATUM,'+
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
             ' group by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                      'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC) '+
            'union all ' +
            '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.CENIK_AI,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                    Naziv_storitve_str + ' as NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,RACUN_STORITVE.DATUM as DATUM,'+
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
            '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,max(RACUN_STORITVE.CENIK_AI) as CENIK_AI,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                    Naziv_storitve_str + ' as NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,SYSDATE as DATUM,'+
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
             ' group by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                      'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,RACUN_STORITVE.CENA_SIT) '+
            'union all ' +
            '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,1.0 as CENIK_AI,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                    Naziv_storitve_str + ' as NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,SYSDATE as DATUM,'+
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
             ' group by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                      'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC) '+
            'union all ' +
            '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.CENIK_AI,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                    Naziv_storitve_str + ' as NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,RACUN_STORITVE.DATUM as DATUM,'+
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
//                   Pogoj_AvansniRacunKotPlacilo +
                   'RACUN_STORITVE.VRSTA_STORITVE>=8)'));
        end;
      end  {----  BLED_GHT -----}

      else begin
        if JeStorno then begin
          if Koncni then
            sqlRacuni_storitve.SQL.Add(KonvertSQL.Prevedi_SQL(
            '(select RACUN_STORITVE.DATUM,RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,max(RACUN_STORITVE.CENIK_AI) as CENIK_AI,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                    Naziv_storitve_str + ' as NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,'+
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
             ' group by RACUN_STORITVE.DATUM,RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                      'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,RACUN_STORITVE.CENA_SIT) '+
            'union ' +
            '(select RACUN_STORITVE.DATUM,RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,1.0 as CENIK_AI,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                    Naziv_storitve_str + ' as NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,'+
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
             ' group by RACUN_STORITVE.DATUM,RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                      'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC)'))
          else
            sqlRacuni_storitve.SQL.Add(KonvertSQL.Prevedi_SQL(
            '(select RACUN_STORITVE.DATUM,RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,max(RACUN_STORITVE.CENIK_AI) as CENIK_AI,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                    Naziv_storitve_str + ' as NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,'+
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
             ' group by RACUN_STORITVE.DATUM,RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                      'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,RACUN_STORITVE.CENA_SIT) '+
            'union ' +
            '(select RACUN_STORITVE.DATUM,RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,1.0 as CENIK_AI,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                    Naziv_storitve_str + ' as NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,'+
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
                   Pogoj_AvansniRacunKotPlacilo +
             ' group by RACUN_STORITVE.DATUM,RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                      'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC)'));
        end
        else begin
          if Koncni then
            sqlRacuni_storitve.SQL.Add(KonvertSQL.Prevedi_SQL(
            '(select RACUN_STORITVE.DATUM,RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,max(RACUN_STORITVE.CENIK_AI) as CENIK_AI,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                    Naziv_storitve_str + ' as NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,'+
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
             ' group by RACUN_STORITVE.DATUM,RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                      'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,RACUN_STORITVE.CENA_SIT) '+
            'union ' +
            '(select RACUN_STORITVE.DATUM,RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,1.0 as CENIK_AI,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                    Naziv_storitve_str + ' as NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,'+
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
             ' group by RACUN_STORITVE.DATUM,RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                      'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC)'))
          else
            sqlRacuni_storitve.SQL.Add(KonvertSQL.Prevedi_SQL(
            '(select RACUN_STORITVE.DATUM,RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,max(RACUN_STORITVE.CENIK_AI) as CENIK_AI,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                    Naziv_storitve_str + ' as NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,'+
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
             ' group by RACUN_STORITVE.DATUM,RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                      'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,RACUN_STORITVE.CENA_SIT) '+
            'union ' +
            '(select RACUN_STORITVE.DATUM,RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,1.0 as CENIK_AI,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                    Naziv_storitve_str + ' as NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,'+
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
                   Pogoj_AvansniRacunKotPlacilo +
             ' group by RACUN_STORITVE.DATUM,RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                      'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC)'));
        end;
      end;
    end

    else if Recepcija_prm = 'ZDR_DOM' then begin { Rogaška - TT posebej na dnu racuna }
      if JeStorno then begin
        if Koncni then
          sqlRacuni_storitve.SQL.Add(KonvertSQL.Prevedi_SQL(
          '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,max(RACUN_STORITVE.CENIK_AI) as CENIK_AI,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                  Naziv_storitve_str + ' as NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,SYSDATE as DATUM,'+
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
           ' group by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                    'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,RACUN_STORITVE.CENA_SIT) '+
          'union ' +
          '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,1.0 as CENIK_AI,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                  Naziv_storitve_str + ' as NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,SYSDATE as DATUM,'+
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
           ' group by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                    'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC)'))
        else
          sqlRacuni_storitve.SQL.Add(KonvertSQL.Prevedi_SQL(
          '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,max(RACUN_STORITVE.CENIK_AI) as CENIK_AI,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                  Naziv_storitve_str + ' as NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,SYSDATE as DATUM,'+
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
           ' group by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                    'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,RACUN_STORITVE.CENA_SIT) '+
          'union ' +
          '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,1.0 as CENIK_AI,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                  Naziv_storitve_str + ' as NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,SYSDATE as DATUM,'+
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
           ' group by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                    'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC)'));
      end
      else begin
        if Koncni then
          sqlRacuni_storitve.SQL.Add(KonvertSQL.Prevedi_SQL(
          '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,max(RACUN_STORITVE.CENIK_AI) as CENIK_AI,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                  Naziv_storitve_str + ' as NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,SYSDATE as DATUM,'+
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
           ' group by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                    'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,RACUN_STORITVE.CENA_SIT) '+
          'union ' +
          '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,1.0 as CENIK_AI,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                  Naziv_storitve_str + ' as NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,SYSDATE as DATUM,'+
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
           ' group by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                    'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC)'))
        else
          sqlRacuni_storitve.SQL.Add(KonvertSQL.Prevedi_SQL(
          '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,max(RACUN_STORITVE.CENIK_AI) as CENIK_AI,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                  Naziv_storitve_str + ' as NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,SYSDATE as DATUM,'+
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
           ' group by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                    'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,RACUN_STORITVE.CENA_SIT) '+
          'union ' +
          '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,1.0 as CENIK_AI,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                  Naziv_storitve_str + ' as NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,SYSDATE as DATUM,'+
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
           ' group by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                    'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC)'));
      end;
    end

    else if (Recepcija_prm = 'PALACE') AND (SIT_str<>'KN') then begin
        if JeStorno then begin
          if Koncni then
            sqlRacuni_storitve.SQL.Add(KonvertSQL.Prevedi_SQL(
            '(select R.VRSTA_STORITVE,R.STORITEV_ID,max(R.CENIK_AI) as CENIK_AI,R.VEZA_ID,R.BON_ID, '+
                    Naziv_storitve_str + ' as NAZIV,STORITEV.STS_AKT,R.DAVEK_PROC,SYSDATE as DATUM, '+
                    'sum(R.KOLICINA) as Kolicina, '+
                    'sum(R.VREDNOST_POPUSTA) as VredPopusta, '+
                    'sum(R.Znesek) as Znesek, '+
                    'sum(R.ZnesekVLT) as ZnesekVLT '+
             'from STORITEV, '+
                  '(SELECT RACUN_STORITVE.VRSTA_STORITVE, '+
                          'RACUN_STORITVE.STORITEV_ID, '+
                          'RACUN_STORITVE.CENIK_AI,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID, '+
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
             ' group by R.VRSTA_STORITVE,R.STORITEV_ID,R.VEZA_ID,R.BON_ID,'+
                       'STORITEV.NAZIV,STORITEV.STS_AKT,R.DAVEK_PROC,R.CENA_SIT) '+
            'union ' +
            '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,1.0 as CENIK_AI,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                    Naziv_storitve_str + ' as NAZIV,STORITEV.STS_AKT,'+DavekProc_str+' as DAVEK_PROC,SYSDATE as DATUM,'+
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
                   'RACUN_STORITVE.VRSTA_STORITVE in (5,6) ' +
             ' group by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                      'STORITEV.NAZIV,'+DavekProc_str+',STORITEV.STS_AKT) '+
            'union ' +
            '(select RACUN_STORITVE.VRSTA_STORITVE,decode(STORITEV_NAZIVI.NAZIV,null,RACUN_STORITVE.STORITEV_ID,0.0) as STORITEV_ID,'+
                    '1.0 as CENIK_AI,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                    'nvl(STORITEV_NAZIVI.NAZIV, STORITEV.NAZIV) as NAZIV,'+
                    'STORITEV.STS_AKT,'+DavekProc_str+' as DAVEK_PROC,SYSDATE as DATUM,'+
                    'sum(RACUN_STORITVE.KOLICINA) as Kolicina, '+
                    'sum(RACUN_STORITVE.VREDNOST_POPUSTA) as VredPopusta, '+
                    'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Znesek, '+
                    'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_VLT) as ZnesekVLT '+
             'from RACUN_STORITVE,STORITEV,STORITEV_NAZIVI '+
             'where RACUN_STORITVE.VRSTA_STORITVE=STORITEV_NAZIVI.VRSTA_STORITVE(+) and '+
                   'RACUN_STORITVE.STORITEV_ID=STORITEV_NAZIVI.STORITEV_ID(+) and '+
                   'STORITEV_NAZIVI.JEZIKOVNA_SKUPINA(+) = ' + IntToStr(Rac_JEZIK_SK) + ' and '+
                   'RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE(+) and '+
                   'RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID(+) and '+
                   'RACUN_STORITVE.STATUS=3 and '+
                   'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) + ' and '+
                   'nvl(RACUN_STORITVE.IZPIS_DANE,0)<>1 and '+
                   'RACUN_STORITVE.VRSTA_STORITVE in (9) ' +
                   Pogoj_AvansniRacunKotPlacilo +
             ' group by RACUN_STORITVE.VRSTA_STORITVE,decode(STORITEV_NAZIVI.NAZIV,null,RACUN_STORITVE.STORITEV_ID,0.0),'+
                       'RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                       'nvl(STORITEV_NAZIVI.NAZIV, STORITEV.NAZIV),'+DavekProc_str+',STORITEV.STS_AKT) '+
            'union ' +
            '(select decode(STR_MESTO.NAZIV,null,RACUN_STORITVE.VRSTA_STORITVE,94.0) as VRSTA_STORITVE,'+
                    'decode(STR_MESTO.NAZIV,null,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.STR_MESTO_ID) as STORITEV_ID,'+
//                  '94.0 as VRSTA_STORITVE, RACUN_STORITVE.STR_MESTO_ID as STORITEV_ID,'+
                    '1.0 as CENIK_AI,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                    'nvl(STR_MESTO.NAZIV,STORITEV.NAZIV) as NAZIV,''1'' as STS_AKT,'+DavekProc_str+' as DAVEK_PROC,SYSDATE as DATUM,'+
                    'sum(RACUN_STORITVE.KOLICINA) as Kolicina, '+
                    'sum(RACUN_STORITVE.VREDNOST_POPUSTA) as VredPopusta, '+
                    'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Znesek, '+
                    'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_VLT) as ZnesekVLT '+
             'from RACUN_STORITVE,STORITEV,STR_MESTO '+
             'where RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE(+) and '+
                   'RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID(+) and '+
                   'RACUN_STORITVE.STR_MESTO_ID=STR_MESTO.STR_MESTO_ID(+) and '+
                   'RACUN_STORITVE.STATUS=3 and '+
                   'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) + ' and '+
                   'nvl(RACUN_STORITVE.IZPIS_DANE,0)<>1 and '+
                   'RACUN_STORITVE.VRSTA_STORITVE in (7,8) ' +
             ' group by decode(STR_MESTO.NAZIV,null,RACUN_STORITVE.VRSTA_STORITVE,94.0),'+
                       'decode(STR_MESTO.NAZIV,null,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.STR_MESTO_ID),'+
                       'RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                       'RACUN_STORITVE.STR_MESTO_ID,'+DavekProc_str+',nvl(STR_MESTO.NAZIV,STORITEV.NAZIV))'))
          else
            sqlRacuni_storitve.SQL.Add(KonvertSQL.Prevedi_SQL(
            '(select R.VRSTA_STORITVE,R.STORITEV_ID,max(R.CENIK_AI) as CENIK_AI,R.VEZA_ID,R.BON_ID, '+
                    Naziv_storitve_str + ' as NAZIV,STORITEV.STS_AKT,R.DAVEK_PROC,SYSDATE as DATUM, '+
                    'sum(R.KOLICINA) as Kolicina, '+
                    'sum(R.VREDNOST_POPUSTA) as VredPopusta, '+
                    'sum(R.Znesek) as Znesek, '+
                    'sum(R.ZnesekVLT) as ZnesekVLT '+
             'from STORITEV, '+
                  '(SELECT RACUN_STORITVE.VRSTA_STORITVE, '+
                          'RACUN_STORITVE.STORITEV_ID, '+
                          'RACUN_STORITVE.CENIK_AI,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID, '+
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
             ' group by R.VRSTA_STORITVE,R.STORITEV_ID,R.VEZA_ID,R.BON_ID,'+
                       'STORITEV.NAZIV,STORITEV.STS_AKT,R.DAVEK_PROC,R.CENA_SIT) '+
            'union ' +
            '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,1.0 as CENIK_AI,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                    Naziv_storitve_str + ' as NAZIV,STORITEV.STS_AKT,'+DavekProc_str+' as DAVEK_PROC,SYSDATE as DATUM,'+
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
                   'RACUN_STORITVE.VRSTA_STORITVE in (5,6) ' +
             ' group by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                      'STORITEV.NAZIV,'+DavekProc_str+',STORITEV.STS_AKT) '+
            'union ' +
            '(select RACUN_STORITVE.VRSTA_STORITVE,decode(STORITEV_NAZIVI.NAZIV,null,RACUN_STORITVE.STORITEV_ID,0.0) as STORITEV_ID,'+
                    '1.0 as CENIK_AI,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                    'nvl(STORITEV_NAZIVI.NAZIV, STORITEV.NAZIV) as NAZIV,'+
                    'STORITEV.STS_AKT,'+DavekProc_str+' as DAVEK_PROC,SYSDATE as DATUM,'+
                    'sum(RACUN_STORITVE.KOLICINA) as Kolicina, '+
                    'sum(RACUN_STORITVE.VREDNOST_POPUSTA) as VredPopusta, '+
                    'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Znesek, '+
                    'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_VLT) as ZnesekVLT '+
             'from RACUN_STORITVE,STORITEV,STORITEV_NAZIVI '+
             'where RACUN_STORITVE.VRSTA_STORITVE=STORITEV_NAZIVI.VRSTA_STORITVE(+) and '+
                   'RACUN_STORITVE.STORITEV_ID=STORITEV_NAZIVI.STORITEV_ID(+) and '+
                   'STORITEV_NAZIVI.JEZIKOVNA_SKUPINA(+) = ' + IntToStr(Rac_JEZIK_SK) + ' and '+
                   'RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE(+) and '+
                   'RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID(+) and '+
                   'RACUN_STORITVE.STATUS=3 and '+
                   'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) + ' and '+
                   'RACUN_STORITVE.RACUN_ZAP=' + IntToStr(tblRacuni['RACUN_ZAP']) + ' and '+
                   'nvl(RACUN_STORITVE.IZPIS_DANE,0)<>1 and '+
                   'RACUN_STORITVE.VRSTA_STORITVE in (9) ' +
                   Pogoj_AvansniRacunKotPlacilo +
             ' group by RACUN_STORITVE.VRSTA_STORITVE,decode(STORITEV_NAZIVI.NAZIV,null,RACUN_STORITVE.STORITEV_ID,0.0),'+
                       'RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                       'nvl(STORITEV_NAZIVI.NAZIV, STORITEV.NAZIV),'+DavekProc_str+',STORITEV.STS_AKT) '+
            'union ' +
            '(select decode(STR_MESTO.NAZIV,null,RACUN_STORITVE.VRSTA_STORITVE,94.0) as VRSTA_STORITVE,'+
                    'decode(STR_MESTO.NAZIV,null,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.STR_MESTO_ID) as STORITEV_ID,'+
//                  '94.0 as VRSTA_STORITVE, RACUN_STORITVE.STR_MESTO_ID as STORITEV_ID,'+
                    '1.0 as CENIK_AI,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                    'nvl(STR_MESTO.NAZIV,STORITEV.NAZIV) as NAZIV,''1'' as STS_AKT,'+DavekProc_str+' as DAVEK_PROC,SYSDATE as DATUM,'+
                    'sum(RACUN_STORITVE.KOLICINA) as Kolicina, '+
                    'sum(RACUN_STORITVE.VREDNOST_POPUSTA) as VredPopusta, '+
                    'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Znesek, '+
                    'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_VLT) as ZnesekVLT '+
             'from RACUN_STORITVE,STORITEV,STR_MESTO '+
             'where RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE(+) and '+
                   'RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID(+) and '+
                   'RACUN_STORITVE.STR_MESTO_ID=STR_MESTO.STR_MESTO_ID(+) and '+
                   'RACUN_STORITVE.STATUS=3 and '+
                   'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) + ' and '+
                   'RACUN_STORITVE.RACUN_ZAP=' + IntToStr(tblRacuni['RACUN_ZAP']) + ' and '+
                   'nvl(RACUN_STORITVE.IZPIS_DANE,0)<>1 and '+
                   'RACUN_STORITVE.VRSTA_STORITVE in (7,8) ' +
             ' group by decode(STR_MESTO.NAZIV,null,RACUN_STORITVE.VRSTA_STORITVE,94.0),'+
                       'decode(STR_MESTO.NAZIV,null,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.STR_MESTO_ID),'+
                       'RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                       'RACUN_STORITVE.STR_MESTO_ID,'+DavekProc_str+',nvl(STR_MESTO.NAZIV,STORITEV.NAZIV))'))
        end
        else begin
          if Koncni then
            sqlRacuni_storitve.SQL.Add(KonvertSQL.Prevedi_SQL(
            '(select R.VRSTA_STORITVE,R.STORITEV_ID,max(R.CENIK_AI) as CENIK_AI,R.VEZA_ID,R.BON_ID, '+
                    Naziv_storitve_str + ' as NAZIV,STORITEV.STS_AKT,R.DAVEK_PROC,SYSDATE as DATUM, '+
                    'sum(R.KOLICINA) as Kolicina, '+
                    'sum(R.VREDNOST_POPUSTA) as VredPopusta, '+
                    'sum(R.Znesek) as Znesek, '+
                    'sum(R.ZnesekVLT) as ZnesekVLT '+
             'from STORITEV, '+
                  '(SELECT RACUN_STORITVE.VRSTA_STORITVE, '+
                          'RACUN_STORITVE.STORITEV_ID, '+
                          'RACUN_STORITVE.CENIK_AI,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID, '+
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
             ' group by R.VRSTA_STORITVE,R.STORITEV_ID,R.VEZA_ID,R.BON_ID,'+
                       'STORITEV.NAZIV,STORITEV.STS_AKT,R.DAVEK_PROC,R.CENA_SIT) '+
            'union ' +
            '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,1.0 as CENIK_AI,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                    Naziv_storitve_str + ' as NAZIV,STORITEV.STS_AKT,'+DavekProc_str+' as DAVEK_PROC,SYSDATE as DATUM,'+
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
                   'RACUN_STORITVE.VRSTA_STORITVE in (5,6) ' +
             ' group by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                      'STORITEV.NAZIV,'+DavekProc_str+',STORITEV.STS_AKT) '+
            'union ' +
            '(select RACUN_STORITVE.VRSTA_STORITVE,decode(STORITEV_NAZIVI.NAZIV,null,RACUN_STORITVE.STORITEV_ID,0.0) as STORITEV_ID,'+
                    '1.0 as CENIK_AI,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                    'nvl(STORITEV_NAZIVI.NAZIV, STORITEV.NAZIV) as NAZIV,'+
                    'STORITEV.STS_AKT,'+DavekProc_str+' as DAVEK_PROC,SYSDATE as DATUM,'+
                    'sum(RACUN_STORITVE.KOLICINA) as Kolicina, '+
                    'sum(RACUN_STORITVE.VREDNOST_POPUSTA) as VredPopusta, '+
                    'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Znesek, '+
                    'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_VLT) as ZnesekVLT '+
             'from RACUN_STORITVE,STORITEV,STORITEV_NAZIVI '+
             'where RACUN_STORITVE.VRSTA_STORITVE=STORITEV_NAZIVI.VRSTA_STORITVE(+) and '+
                   'RACUN_STORITVE.STORITEV_ID=STORITEV_NAZIVI.STORITEV_ID(+) and '+
                   'STORITEV_NAZIVI.JEZIKOVNA_SKUPINA(+) = ' + IntToStr(Rac_JEZIK_SK) + ' and '+
                   'RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE(+) and '+
                   'RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID(+) and '+
                   'RACUN_STORITVE.STATUS<>3 and '+
                   'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) + ' and '+
                   'nvl(RACUN_STORITVE.IZPIS_DANE,0)<>1 and '+
                   'RACUN_STORITVE.VRSTA_STORITVE in (9) ' +
                   Pogoj_AvansniRacunKotPlacilo +
             ' group by RACUN_STORITVE.VRSTA_STORITVE,decode(STORITEV_NAZIVI.NAZIV,null,RACUN_STORITVE.STORITEV_ID,0.0),'+
                       'RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                       'nvl(STORITEV_NAZIVI.NAZIV, STORITEV.NAZIV),'+DavekProc_str+',STORITEV.STS_AKT) '+
            'union ' +
            '(select decode(STR_MESTO.NAZIV,null,RACUN_STORITVE.VRSTA_STORITVE,94.0) as VRSTA_STORITVE,'+
                    'decode(STR_MESTO.NAZIV,null,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.STR_MESTO_ID) as STORITEV_ID,'+
//                  '94.0 as VRSTA_STORITVE, RACUN_STORITVE.STR_MESTO_ID as STORITEV_ID,'+
                    '1.0 as CENIK_AI,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                    'nvl(STR_MESTO.NAZIV,STORITEV.NAZIV) as NAZIV,''1'' as STS_AKT,'+DavekProc_str+' as DAVEK_PROC,SYSDATE as DATUM,'+
                    'sum(RACUN_STORITVE.KOLICINA) as Kolicina, '+
                    'sum(RACUN_STORITVE.VREDNOST_POPUSTA) as VredPopusta, '+
                    'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Znesek, '+
                    'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_VLT) as ZnesekVLT '+
             'from RACUN_STORITVE,STORITEV,STR_MESTO '+
             'where RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE(+) and '+
                   'RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID(+) and '+
                   'RACUN_STORITVE.STR_MESTO_ID=STR_MESTO.STR_MESTO_ID(+) and '+
                   'RACUN_STORITVE.STATUS<>3 and '+
                   'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) + ' and '+
                   'nvl(RACUN_STORITVE.IZPIS_DANE,0)<>1 and '+
                   'RACUN_STORITVE.VRSTA_STORITVE in (7,8) ' +
             ' group by decode(STR_MESTO.NAZIV,null,RACUN_STORITVE.VRSTA_STORITVE,94.0),'+
                       'decode(STR_MESTO.NAZIV,null,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.STR_MESTO_ID),'+
                       'RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                       'RACUN_STORITVE.STR_MESTO_ID,'+DavekProc_str+',nvl(STR_MESTO.NAZIV,STORITEV.NAZIV))'))
          else
            sqlRacuni_storitve.SQL.Add(KonvertSQL.Prevedi_SQL(
            '(select R.VRSTA_STORITVE,R.STORITEV_ID,max(R.CENIK_AI) as CENIK_AI,R.VEZA_ID,R.BON_ID, '+
                    Naziv_storitve_str + ' as NAZIV,STORITEV.STS_AKT,R.DAVEK_PROC,SYSDATE as DATUM, '+
                    'sum(R.KOLICINA) as Kolicina, '+
                    'sum(R.VREDNOST_POPUSTA) as VredPopusta, '+
                    'sum(R.Znesek) as Znesek, '+
                    'sum(R.ZnesekVLT) as ZnesekVLT '+
             'from STORITEV, '+
                  '(SELECT RACUN_STORITVE.VRSTA_STORITVE, '+
                          'RACUN_STORITVE.STORITEV_ID, '+
                          'RACUN_STORITVE.CENIK_AI,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID, '+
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
             ' group by R.VRSTA_STORITVE,R.STORITEV_ID,R.VEZA_ID,R.BON_ID,'+
                       'STORITEV.NAZIV,STORITEV.STS_AKT,R.DAVEK_PROC,R.CENA_SIT) '+
            'union ' +
            '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,1.0 as CENIK_AI,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                    Naziv_storitve_str + ' as NAZIV,STORITEV.STS_AKT,'+DavekProc_str+' as DAVEK_PROC,SYSDATE as DATUM,'+
//                    'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,SYSDATE as DATUM,'+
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
                   'RACUN_STORITVE.VRSTA_STORITVE in (5,6) ' +
             ' group by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                      'STORITEV.NAZIV,'+DavekProc_str+',STORITEV.STS_AKT) '+
            'union ' +
            '(select RACUN_STORITVE.VRSTA_STORITVE,decode(STORITEV_NAZIVI.NAZIV,null,RACUN_STORITVE.STORITEV_ID,0.0) as STORITEV_ID,'+
                    '1.0 as CENIK_AI,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                    'nvl(STORITEV_NAZIVI.NAZIV, STORITEV.NAZIV) as NAZIV,'+
                    'STORITEV.STS_AKT,'+DavekProc_str+' as DAVEK_PROC,SYSDATE as DATUM,'+
                    'sum(RACUN_STORITVE.KOLICINA) as Kolicina, '+
                    'sum(RACUN_STORITVE.VREDNOST_POPUSTA) as VredPopusta, '+
                    'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Znesek, '+
                    'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_VLT) as ZnesekVLT '+
             'from RACUN_STORITVE,STORITEV,STORITEV_NAZIVI '+
             'where RACUN_STORITVE.VRSTA_STORITVE=STORITEV_NAZIVI.VRSTA_STORITVE(+) and '+
                   'RACUN_STORITVE.STORITEV_ID=STORITEV_NAZIVI.STORITEV_ID(+) and '+
                   'STORITEV_NAZIVI.JEZIKOVNA_SKUPINA(+) = ' + IntToStr(Rac_JEZIK_SK) + ' and '+
                   'RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE(+) and '+
                   'RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID(+) and '+
                   'RACUN_STORITVE.STATUS<>3 and '+
                   'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) + ' and '+
                   'RACUN_STORITVE.RACUN_ZAP=' + IntToStr(tblRacuni['RACUN_ZAP']) + ' and '+
                   'nvl(RACUN_STORITVE.IZPIS_DANE,0)<>1 and '+
                   'RACUN_STORITVE.VRSTA_STORITVE in (9) ' +
                   Pogoj_AvansniRacunKotPlacilo +
             ' group by RACUN_STORITVE.VRSTA_STORITVE,decode(STORITEV_NAZIVI.NAZIV,null,RACUN_STORITVE.STORITEV_ID,0.0),'+
                       'RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                       'nvl(STORITEV_NAZIVI.NAZIV, STORITEV.NAZIV),'+DavekProc_str+',STORITEV.STS_AKT) '+
            'union ' +
            '(select decode(STR_MESTO.NAZIV,null,RACUN_STORITVE.VRSTA_STORITVE,94.0) as VRSTA_STORITVE,'+
                    'decode(STR_MESTO.NAZIV,null,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.STR_MESTO_ID) as STORITEV_ID,'+
//                  '94.0 as VRSTA_STORITVE, RACUN_STORITVE.STR_MESTO_ID as STORITEV_ID,'+
                    '1.0 as CENIK_AI,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                    'nvl(STR_MESTO.NAZIV,STORITEV.NAZIV) as NAZIV,''1'' as STS_AKT,'+DavekProc_str+' as DAVEK_PROC,SYSDATE as DATUM,'+
                    'sum(RACUN_STORITVE.KOLICINA) as Kolicina, '+
                    'sum(RACUN_STORITVE.VREDNOST_POPUSTA) as VredPopusta, '+
                    'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Znesek, '+
                    'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_VLT) as ZnesekVLT '+
             'from RACUN_STORITVE,STORITEV,STR_MESTO '+
             'where RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE(+) and '+
                   'RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID(+) and '+
                   'RACUN_STORITVE.STR_MESTO_ID=STR_MESTO.STR_MESTO_ID(+) and '+
                   'RACUN_STORITVE.STATUS<>3 and '+
                   'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) + ' and '+
                   'RACUN_STORITVE.RACUN_ZAP=' + IntToStr(tblRacuni['RACUN_ZAP']) + ' and '+
                   'nvl(RACUN_STORITVE.IZPIS_DANE,0)<>1 and '+
                   'RACUN_STORITVE.VRSTA_STORITVE in (7,8) ' +
             ' group by decode(STR_MESTO.NAZIV,null,RACUN_STORITVE.VRSTA_STORITVE,94.0),'+
                       'decode(STR_MESTO.NAZIV,null,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.STR_MESTO_ID),'+
                       'RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                       'RACUN_STORITVE.STR_MESTO_ID,'+DavekProc_str+',nvl(STR_MESTO.NAZIV,STORITEV.NAZIV))'));
        end;

    end

    else if SkrijPaket then begin  { sestavljanje paketnih storite }

      if MsSql then begin
        if JeStorno then begin
          if Koncni then
            sqlRacuni_storitve.SQL.Add(KonvertSQL.Prevedi_SQL(
            '(select R.VRSTA_STORITVE,R.STORITEV_ID,max(R.CENIK_AI) as CENIK_AI,R.VEZA_ID,R.BON_ID, '+
                    Naziv_storitve_str + ' as NAZIV,STORITEV.STS_AKT,R.DAVEK_PROC,SYSDATE as DATUM, '+
                    'sum(R.KOLICINA) as Kolicina, '+
                    'sum(R.VREDNOST_POPUSTA) as VredPopusta, '+
                    'sum(R.Znesek) as Znesek, '+
                    'sum(R.ZnesekVLT) as ZnesekVLT '+
             'from (SELECT RACUN_STORITVE.VRSTA_STORITVE, '+
                          'RACUN_STORITVE.STORITEV_ID, '+
                          'RACUN_STORITVE.CENIK_AI,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID, '+
                          'RACUN_STORITVE.DAVEK_PROC, '+
                          'RACUN_STORITVE.KOLICINA, '+
                          'RACUN_STORITVE.CENA_SIT, '+
                          'RACUN_STORITVE.VREDNOST_POPUSTA, '+
                          '(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) + IsNULL(D.Znesek,0) as Znesek, '+
                          '(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_VLT) + IsNULL(D.ZnesekVLT,0) as ZnesekVLT '+
                   'FROM RACUN_STORITVE LEFT OUTER JOIN '+
                        '(SELECT RACUN_STORITVE.CENIK_AI as POZICIJA, '+
                                'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Znesek, '+
                                'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_VLT) as ZnesekVLT '+
                         'FROM RACUN_STORITVE '+
                         'WHERE RACUN_STORITVE.STATUS=3 and '+
                               'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) + ' and '+
                               'IsNULL(RACUN_STORITVE.IZPIS_DANE,0)=1 and '+
                               'RACUN_STORITVE.VRSTA_STORITVE<>3 '+
                         'GROUP BY RACUN_STORITVE.CENIK_AI) D ON ( RACUN_STORITVE.POZICIJA = D.POZICIJA ) '+
                   'WHERE RACUN_STORITVE.STATUS=3 and '+
                         'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) + ' and '+
                         'RACUN_STORITVE.VRSTA_STORITVE in (3,4) '+
                   ') R LEFT OUTER JOIN STORITEV ON (R.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE AND R.STORITEV_ID=STORITEV.STORITEV_ID) '+
             ' group by R.VRSTA_STORITVE,R.STORITEV_ID,R.VEZA_ID,R.BON_ID,'+
                       'STORITEV.NAZIV,STORITEV.STS_AKT,R.DAVEK_PROC) '+//,R.ZNESEK) '+
            'union ' +
            '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,1.0 as CENIK_AI,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                    Naziv_storitve_str + ' as NAZIV,STORITEV.STS_AKT,1.0 as DAVEK_PROC,SYSDATE as DATUM,'+
                    'sum(RACUN_STORITVE.KOLICINA) as Kolicina, '+
                    'sum(RACUN_STORITVE.VREDNOST_POPUSTA) as VredPopusta, '+
                    'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Znesek, '+
                    'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_VLT) as ZnesekVLT '+
             'from RACUN_STORITVE LEFT OUTER JOIN STORITEV ON (RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE AND RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID) '+
             'where RACUN_STORITVE.STATUS=3 and '+
                   'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) + ' and '+
                   'IsNULL(RACUN_STORITVE.IZPIS_DANE,0)<>1 and '+
                   'RACUN_STORITVE.VRSTA_STORITVE>4 ' +
                   Pogoj_AvansniRacunKotPlacilo +
             ' group by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                      'STORITEV.NAZIV,STORITEV.STS_AKT)'))
          else
            sqlRacuni_storitve.SQL.Add(KonvertSQL.Prevedi_SQL(
            '(select R.VRSTA_STORITVE,R.STORITEV_ID,max(R.CENIK_AI) as CENIK_AI,R.VEZA_ID,R.BON_ID, '+
                    Naziv_storitve_str + ' as NAZIV,STORITEV.STS_AKT,R.DAVEK_PROC,SYSDATE as DATUM, '+
                    'sum(R.KOLICINA) as Kolicina, '+
                    'sum(R.VREDNOST_POPUSTA) as VredPopusta, '+
                    'sum(R.Znesek) as Znesek, '+
                    'sum(R.ZnesekVLT) as ZnesekVLT '+
             'from (SELECT  VRSTA_STORITVE, '+
                           'STORITEV_ID, '+
                           'CENIK_AI CENIK_AI, '+
//                           'Max(CENIK_AI) CENIK_AI, '+
                           'VEZA_ID, '+
                           'BON_ID, '+
                           'DAVEK_PROC, '+
                           'sum(KOLICINA) KOLICINA, '+
                           'case when sum(KOLICINA)<>0 then sum(Znesek)/sum(KOLICINA) else 0 end CENA_SIT, '+
                           'sum(VREDNOST_POPUSTA) VREDNOST_POPUSTA, '+
                           'SUM (Znesek) AS Znesek, '+
                           'SUM (ZnesekVLT) AS ZnesekVLT '+
             'from (SELECT RACUN_STORITVE.PRIJAVA_ID, CENIK.POGODBA_ID, '+
			                    'RACUN_STORITVE.VRSTA_STORITVE, '+
                          'RACUN_STORITVE.STORITEV_ID, '+
                          'RACUN_STORITVE.CENIK_AI,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID, '+
                          'RACUN_STORITVE.DAVEK_PROC, '+
                          'RACUN_STORITVE.KOLICINA, '+
                          'RACUN_STORITVE.CENA_SIT, '+
                          'RACUN_STORITVE.VREDNOST_POPUSTA, '+
                          '(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) + IsNULL(D.Znesek,0) as Znesek, '+
                          '(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_VLT) + IsNULL(D.ZnesekVLT,0) as ZnesekVLT '+
                   'FROM RACUN_STORITVE LEFT OUTER JOIN '+
                        '(SELECT RACUN_STORITVE.CENIK_AI as POZICIJA, '+
                                'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Znesek, '+
                                'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_VLT) as ZnesekVLT '+
                         'FROM RACUN_STORITVE '+
                         'WHERE RACUN_STORITVE.STATUS=3 and '+
                               'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) + ' and '+
                               'RACUN_STORITVE.RACUN_ZAP=' + IntToStr(tblRacuni['RACUN_ZAP']) + ' and '+
                               'IsNULL(RACUN_STORITVE.IZPIS_DANE,0)=1 and '+
                               'RACUN_STORITVE.VRSTA_STORITVE<>3 '+
                         'GROUP BY RACUN_STORITVE.CENIK_AI) D ON ( RACUN_STORITVE.POZICIJA = D.POZICIJA ) '+
                         ' LEFT OUTER JOIN CENIK on RACUN_STORITVE.CENIK_AI = CENIK.CENIK_AI '+
                   'WHERE RACUN_STORITVE.STATUS=3 and '+
                         'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) + ' and '+
                         'RACUN_STORITVE.RACUN_ZAP=' + IntToStr(tblRacuni['RACUN_ZAP']) + ' and '+
                         'RACUN_STORITVE.VRSTA_STORITVE in (3,4) '+
                   ') RP  group by PRIJAVA_ID, '+
                               'VRSTA_STORITVE, '+
                               'STORITEV_ID, '+
                               'POGODBA_ID, '+
                               'VEZA_ID, '+
                               'BON_ID, '+
                               'DAVEK_PROC '+
                               ', CENIK_AI '+
//                               ', ZNESEK '+
                   ') R LEFT OUTER JOIN STORITEV ON (R.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE AND R.STORITEV_ID=STORITEV.STORITEV_ID) '+
             ' group by R.VRSTA_STORITVE,R.STORITEV_ID,R.VEZA_ID,R.BON_ID,'+
                       'STORITEV.NAZIV,STORITEV.STS_AKT,R.DAVEK_PROC, R.CENA_SIT) '+
            'union ' +
            '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,1.0 as CENIK_AI,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                    Naziv_storitve_str + ' as NAZIV,STORITEV.STS_AKT,1.0 as DAVEK_PROC,SYSDATE as DATUM,'+
                    'sum(RACUN_STORITVE.KOLICINA) as Kolicina, '+
                    'sum(RACUN_STORITVE.VREDNOST_POPUSTA) as VredPopusta, '+
                    'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Znesek, '+
                    'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_VLT) as ZnesekVLT '+
             'from RACUN_STORITVE LEFT OUTER JOIN STORITEV ON (RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE AND RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID) '+
             'where RACUN_STORITVE.STATUS=3 and '+
                   'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) + ' and '+
                   'RACUN_STORITVE.RACUN_ZAP=' + IntToStr(tblRacuni['RACUN_ZAP']) + ' and '+
                   'IsNULL(RACUN_STORITVE.IZPIS_DANE,0)<>1 and '+
                   'RACUN_STORITVE.VRSTA_STORITVE>4 ' +
                   Pogoj_AvansniRacunKotPlacilo +
             ' group by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                      'STORITEV.NAZIV,STORITEV.STS_AKT)'));
        end
        else begin
          if Koncni then
            sqlRacuni_storitve.SQL.Add(KonvertSQL.Prevedi_SQL(
            '(select R.VRSTA_STORITVE,R.STORITEV_ID,max(R.CENIK_AI) as CENIK_AI,R.VEZA_ID,R.BON_ID, '+
                    Naziv_storitve_str + ' as NAZIV,STORITEV.STS_AKT,R.DAVEK_PROC,SYSDATE as DATUM, '+
                    'sum(R.KOLICINA) as Kolicina, '+
                    'sum(R.VREDNOST_POPUSTA) as VredPopusta, '+
                    'sum(R.Znesek) as Znesek, '+
                    'sum(R.ZnesekVLT) as ZnesekVLT '+
             'from (SELECT RACUN_STORITVE.VRSTA_STORITVE, '+
                          'RACUN_STORITVE.STORITEV_ID, '+
                          'RACUN_STORITVE.CENIK_AI,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID, '+
                          'RACUN_STORITVE.DAVEK_PROC, '+
                          'RACUN_STORITVE.KOLICINA, '+
                          'RACUN_STORITVE.CENA_SIT, '+
                          'RACUN_STORITVE.VREDNOST_POPUSTA, '+
                          '(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) + IsNULL(D.Znesek,0) as Znesek, '+
                          '(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_VLT) + IsNULL(D.ZnesekVLT,0) as ZnesekVLT '+
                   'FROM RACUN_STORITVE LEFT OUTER JOIN '+
                        '(SELECT RACUN_STORITVE.CENIK_AI as POZICIJA, '+
                                'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Znesek, '+
                                'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_VLT) as ZnesekVLT '+
                         'FROM RACUN_STORITVE '+
                         'WHERE RACUN_STORITVE.STATUS<>3 and '+
                               'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) + ' and '+
                               'IsNULL(RACUN_STORITVE.IZPIS_DANE,0)=1 and '+
                               'RACUN_STORITVE.VRSTA_STORITVE<>3 '+
                         'GROUP BY RACUN_STORITVE.CENIK_AI) D ON ( RACUN_STORITVE.POZICIJA = D.POZICIJA ) '+
                   'WHERE RACUN_STORITVE.STATUS<>3 and '+
                         'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) + ' and '+
                         'RACUN_STORITVE.VRSTA_STORITVE in (3,4) '+
                   ') R LEFT OUTER JOIN STORITEV ON (R.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE AND R.STORITEV_ID=STORITEV.STORITEV_ID) '+
             ' group by R.VRSTA_STORITVE,R.STORITEV_ID,R.VEZA_ID,R.BON_ID,'+
                       'STORITEV.NAZIV,STORITEV.STS_AKT,R.DAVEK_PROC) '+//,R.ZNESEK) '+
            'union ' +
            '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,1.0 as CENIK_AI,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                    Naziv_storitve_str + ' as NAZIV,STORITEV.STS_AKT,1.0 as DAVEK_PROC,SYSDATE as DATUM,'+
                    'sum(RACUN_STORITVE.KOLICINA) as Kolicina, '+
                    'sum(RACUN_STORITVE.VREDNOST_POPUSTA) as VredPopusta, '+
                    'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Znesek, '+
                    'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_VLT) as ZnesekVLT '+
             'from RACUN_STORITVE LEFT OUTER JOIN STORITEV ON (RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE AND RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID) '+
             'where RACUN_STORITVE.STATUS<>3 and '+
                   'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) + ' and '+
                   'IsNULL(RACUN_STORITVE.IZPIS_DANE,0)<>1 and '+
                   'RACUN_STORITVE.VRSTA_STORITVE>4 '+
                   Pogoj_AvansniRacunKotPlacilo +
             ' group by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                      'STORITEV.NAZIV,STORITEV.STS_AKT)'))
          else
            sqlRacuni_storitve.SQL.Add(KonvertSQL.Prevedi_SQL(
            '(select R.VRSTA_STORITVE,R.STORITEV_ID,max(R.CENIK_AI) as CENIK_AI,R.VEZA_ID,R.BON_ID, '+
                    Naziv_storitve_str + ' as NAZIV,STORITEV.STS_AKT,R.DAVEK_PROC,SYSDATE as DATUM, '+
                    'sum(R.KOLICINA) as Kolicina, '+
                    'sum(R.VREDNOST_POPUSTA) as VredPopusta, '+
                    'sum(R.Znesek) as Znesek, '+
                    'sum(R.ZnesekVLT) as ZnesekVLT '+
             'from (SELECT  VRSTA_STORITVE, '+
                           'STORITEV_ID, '+
                           'CENIK_AI CENIK_AI, '+
//                           'Max(CENIK_AI) CENIK_AI, '+
                           'VEZA_ID, '+
                           'BON_ID, '+
                           'DAVEK_PROC, '+
                           'sum(KOLICINA) KOLICINA, '+
                           'case when sum(KOLICINA)<>0 then sum(Znesek)/sum(KOLICINA) else 0 end CENA_SIT, '+
                           'sum(VREDNOST_POPUSTA) VREDNOST_POPUSTA, '+
                           'SUM (Znesek) AS Znesek, '+
                           'SUM (ZnesekVLT) AS ZnesekVLT '+
             'from (SELECT RACUN_STORITVE.PRIJAVA_ID, CENIK.POGODBA_ID, '+
			                    'RACUN_STORITVE.VRSTA_STORITVE, '+
                          'RACUN_STORITVE.STORITEV_ID, '+
                          'RACUN_STORITVE.CENIK_AI,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID, '+
                          'RACUN_STORITVE.DAVEK_PROC, '+
                          'RACUN_STORITVE.KOLICINA, '+
                          'RACUN_STORITVE.CENA_SIT, '+
                          'RACUN_STORITVE.VREDNOST_POPUSTA, '+
                          '(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) + IsNULL(D.Znesek,0) as Znesek, '+
                          '(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_VLT) + IsNULL(D.ZnesekVLT,0) as ZnesekVLT '+
                   'FROM RACUN_STORITVE LEFT OUTER JOIN '+
                        '(SELECT RACUN_STORITVE.CENIK_AI as POZICIJA, '+
                                'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Znesek, '+
                                'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_VLT) as ZnesekVLT '+
                         'FROM RACUN_STORITVE '+
                         'WHERE RACUN_STORITVE.STATUS<>3 and '+
                               'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) + ' and '+
                               'RACUN_STORITVE.RACUN_ZAP=' + IntToStr(tblRacuni['RACUN_ZAP']) + ' and '+
                               'IsNULL(RACUN_STORITVE.IZPIS_DANE,0)=1 and '+
                               'RACUN_STORITVE.VRSTA_STORITVE<>3 '+
                         'GROUP BY RACUN_STORITVE.CENIK_AI) D ON ( RACUN_STORITVE.POZICIJA = D.POZICIJA ) '+
                         ' LEFT OUTER JOIN CENIK on RACUN_STORITVE.CENIK_AI = CENIK.CENIK_AI '+
                   'WHERE RACUN_STORITVE.STATUS<>3 and '+
                         'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) + ' and '+
                         'RACUN_STORITVE.RACUN_ZAP=' + IntToStr(tblRacuni['RACUN_ZAP']) + ' and '+
                         'RACUN_STORITVE.VRSTA_STORITVE in (3,4) '+
                   ') RP  group by PRIJAVA_ID, '+
                               'VRSTA_STORITVE, '+
                               'STORITEV_ID, '+
                               'POGODBA_ID, '+
                               'VEZA_ID, '+
                               'BON_ID, '+
                               'DAVEK_PROC '+
                               ', CENIK_AI '+
//                               ', ZNESEK '+
                   ') R LEFT OUTER JOIN STORITEV ON (R.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE AND R.STORITEV_ID=STORITEV.STORITEV_ID) '+
             ' group by R.VRSTA_STORITVE,R.STORITEV_ID,R.VEZA_ID,R.BON_ID,'+
                       'STORITEV.NAZIV,STORITEV.STS_AKT,R.DAVEK_PROC, R.CENA_SIT) '+
            'union ' +
            '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,1.0 as CENIK_AI,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                    Naziv_storitve_str + ' as NAZIV,STORITEV.STS_AKT,1.0 as DAVEK_PROC,SYSDATE as DATUM,'+
                    'sum(RACUN_STORITVE.KOLICINA) as Kolicina, '+
                    'sum(RACUN_STORITVE.VREDNOST_POPUSTA) as VredPopusta, '+
                    'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Znesek, '+
                    'sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_VLT) as ZnesekVLT '+
             'from RACUN_STORITVE LEFT OUTER JOIN STORITEV ON (RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE AND RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID) '+
             'where RACUN_STORITVE.STATUS<>3 and '+
                   'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) + ' and '+
                   'RACUN_STORITVE.RACUN_ZAP=' + IntToStr(tblRacuni['RACUN_ZAP']) + ' and '+
                   'IsNULL(RACUN_STORITVE.IZPIS_DANE,0)<>1 and '+
                   'RACUN_STORITVE.VRSTA_STORITVE>4 '+
                   Pogoj_AvansniRacunKotPlacilo +
             ' group by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                      'STORITEV.NAZIV,STORITEV.STS_AKT)'));
        end;
      end  {MsSql}

      else if RacunStor_PrijID_prm AND SestejPoPaketu_prm then begin
        if JeStorno then begin
          if Koncni then
            sqlRacuni_storitve.SQL.Add(KonvertSQL.Prevedi_SQL(
            '(select R.VRSTA_STORITVE,R.STORITEV_ID,max(R.CENIK_AI) as CENIK_AI,R.VEZA_ID,R.BON_ID, '+
                    Naziv_storitve_str + ' as NAZIV,STORITEV.STS_AKT,R.DAVEK_PROC,SYSDATE as DATUM, '+
                    'sum(R.KOLICINA) as Kolicina, '+
                    'sum(R.VREDNOST_POPUSTA) as VredPopusta, '+
                    'sum(R.Znesek) as Znesek, '+
                    'sum(R.ZnesekVLT) as ZnesekVLT '+
             'from STORITEV, '+
                  '(SELECT RACUN_STORITVE.VRSTA_STORITVE, '+
                          'RACUN_STORITVE.STORITEV_ID, '+
                          'RACUN_STORITVE.CENIK_AI,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID, '+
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
             ' group by R.VRSTA_STORITVE,R.STORITEV_ID,R.VEZA_ID,R.BON_ID,'+
                       'STORITEV.NAZIV,STORITEV.STS_AKT,R.DAVEK_PROC,R.CENA_SIT) '+
            'union ' +
            '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,1.0 as CENIK_AI,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                    Naziv_storitve_str + ' as NAZIV,STORITEV.STS_AKT,1.0 as DAVEK_PROC,SYSDATE as DATUM,'+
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
                   Pogoj_AvansniRacunKotPlacilo +
             ' group by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                      'STORITEV.NAZIV,STORITEV.STS_AKT)'))
          else
            sqlRacuni_storitve.SQL.Add(KonvertSQL.Prevedi_SQL(
            '(select R.VRSTA_STORITVE,R.STORITEV_ID,max(R.CENIK_AI) as CENIK_AI,R.VEZA_ID,R.BON_ID, '+
                    Naziv_storitve_str + ' as NAZIV,STORITEV.STS_AKT,R.DAVEK_PROC,SYSDATE as DATUM, '+
                    'sum(R.KOLICINA) as Kolicina, '+
                    'sum(R.VREDNOST_POPUSTA) as VredPopusta, '+
                    'sum(R.Znesek) as Znesek, '+
                    'sum(R.ZnesekVLT) as ZnesekVLT '+
             'from STORITEV, '+
               '(SELECT  VRSTA_STORITVE, '+
                       ' STORITEV_ID, '+
                       ' Max(CENIK_AI) CENIK_AI, '+
                       ' VEZA_ID, '+
                       ' BON_ID, '+
                       ' DAVEK_PROC, '+
                       ' sum(KOLICINA) KOLICINA, '+
                       ' case when sum(KOLICINA)<>0 then sum(Znesek)/sum(KOLICINA) else 0 end CENA_SIT, '+
                       ' sum(VREDNOST_POPUSTA) VREDNOST_POPUSTA, '+
                       ' SUM (Znesek) AS Znesek, '+
                       ' SUM (ZnesekVLT) AS ZnesekVLT '+
               ' from '+
                  '(SELECT RACUN_STORITVE.PRIJAVA_ID, RACUN_STORITVE.VRSTA_STORITVE, '+
                          'RACUN_STORITVE.STORITEV_ID, CENIK.POGODBA_ID, '+
                          'RACUN_STORITVE.CENIK_AI,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID, '+
                          'RACUN_STORITVE.DAVEK_PROC, '+
                          'RACUN_STORITVE.KOLICINA, '+
                          'RACUN_STORITVE.CENA_SIT, '+
                          'RACUN_STORITVE.VREDNOST_POPUSTA, '+
                          '(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) + nvl(D.Znesek,0) as Znesek, '+
                          '(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_VLT) + nvl(D.ZnesekVLT,0) as ZnesekVLT '+
                   'FROM RACUN_STORITVE, CENIK, '+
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
                         'RACUN_STORITVE.CENIK_AI = CENIK.CENIK_AI(+) and '+
                         'RACUN_STORITVE.POZICIJA = D.POZICIJA(+) '+
                    ') group by PRIJAVA_ID, '+
                              ' VRSTA_STORITVE, '+
                              ' STORITEV_ID, '+
                              ' POGODBA_ID, '+
                              ' VEZA_ID, '+
                              ' BON_ID, '+
                              ' DAVEK_PROC '+
                              ' ,ZNESEK '+
                         ') R '+
             'where R.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE(+) and '+
                   'R.STORITEV_ID=STORITEV.STORITEV_ID(+) '+
             ' group by R.VRSTA_STORITVE,R.STORITEV_ID,R.VEZA_ID,R.BON_ID,'+
                       'STORITEV.NAZIV,STORITEV.STS_AKT,R.DAVEK_PROC,R.CENA_SIT) '+
            'union ' +
            '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,1.0 as CENIK_AI,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                    Naziv_storitve_str + ' as NAZIV,STORITEV.STS_AKT,1.0 as DAVEK_PROC,SYSDATE as DATUM,'+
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
                   Pogoj_AvansniRacunKotPlacilo +
             ' group by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                      'case when RACUN_STORITVE.VRSTA_STORITVE in (5,6,7) and STORITEV.STS_AKT=0 then RACUN_STORITVE.CENA_SIT end,'+
                      'STORITEV.NAZIV,STORITEV.STS_AKT)'));
        end
        else begin
          if Koncni then
            sqlRacuni_storitve.SQL.Add(KonvertSQL.Prevedi_SQL(
            '(select R.VRSTA_STORITVE,R.STORITEV_ID,max(R.CENIK_AI) as CENIK_AI,R.VEZA_ID,R.BON_ID, '+
                    Naziv_storitve_str + ' as NAZIV,STORITEV.STS_AKT,R.DAVEK_PROC,SYSDATE as DATUM, '+
                    'sum(R.KOLICINA) as Kolicina, '+
                    'sum(R.VREDNOST_POPUSTA) as VredPopusta, '+
                    'sum(R.Znesek) as Znesek, '+
                    'sum(R.ZnesekVLT) as ZnesekVLT '+
             'from STORITEV, '+
                  '(SELECT RACUN_STORITVE.VRSTA_STORITVE, '+
                          'RACUN_STORITVE.STORITEV_ID, '+
                          'RACUN_STORITVE.CENIK_AI,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID, '+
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
             ' group by R.VRSTA_STORITVE,R.STORITEV_ID,R.VEZA_ID,R.BON_ID,'+
                       'STORITEV.NAZIV,STORITEV.STS_AKT,R.DAVEK_PROC,R.CENA_SIT) '+
            'union ' +
            '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,1.0 as CENIK_AI,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                    Naziv_storitve_str + ' as NAZIV,STORITEV.STS_AKT,1.0 as DAVEK_PROC,SYSDATE as DATUM,'+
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
                   Pogoj_AvansniRacunKotPlacilo +
             ' group by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                      'STORITEV.NAZIV,STORITEV.STS_AKT)'))
          else
            sqlRacuni_storitve.SQL.Add(KonvertSQL.Prevedi_SQL(
            '(select R.VRSTA_STORITVE,R.STORITEV_ID,max(R.CENIK_AI) as CENIK_AI,R.VEZA_ID,R.BON_ID, '+
                    Naziv_storitve_str + ' as NAZIV,STORITEV.STS_AKT,R.DAVEK_PROC,SYSDATE as DATUM, '+
                    'sum(R.KOLICINA) as Kolicina, '+
                    'sum(R.VREDNOST_POPUSTA) as VredPopusta, '+
                    'sum(R.Znesek) as Znesek, '+
                    'sum(R.ZnesekVLT) as ZnesekVLT '+
             'from STORITEV, '+
               '(SELECT  VRSTA_STORITVE, '+
                       ' STORITEV_ID, '+
                       ' Max(CENIK_AI) CENIK_AI, '+
                       ' VEZA_ID, '+
                       ' BON_ID, '+
                       ' DAVEK_PROC, '+
                       ' sum(KOLICINA) KOLICINA, '+
                       ' case when sum(KOLICINA)<>0 then sum(Znesek)/sum(KOLICINA) else 0 end CENA_SIT, '+
                       ' sum(VREDNOST_POPUSTA) VREDNOST_POPUSTA, '+
                       ' SUM (Znesek) AS Znesek, '+
                       ' SUM (ZnesekVLT) AS ZnesekVLT '+
               ' from '+
                  '(SELECT RACUN_STORITVE.PRIJAVA_ID, RACUN_STORITVE.VRSTA_STORITVE, '+
                          'RACUN_STORITVE.STORITEV_ID, CENIK.POGODBA_ID, '+
                          'RACUN_STORITVE.CENIK_AI,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID, '+
                          'RACUN_STORITVE.DAVEK_PROC, '+
                          'RACUN_STORITVE.KOLICINA, '+
                          'RACUN_STORITVE.CENA_SIT, '+
                          'RACUN_STORITVE.VREDNOST_POPUSTA, '+
                          '(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) + nvl(D.Znesek,0) as Znesek, '+
                          '(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_VLT) + nvl(D.ZnesekVLT,0) as ZnesekVLT '+
                   'FROM RACUN_STORITVE, CENIK, '+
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
                         'RACUN_STORITVE.CENIK_AI = CENIK.CENIK_AI(+) and '+
                         'RACUN_STORITVE.POZICIJA = D.POZICIJA(+) '+
                    ') group by PRIJAVA_ID, '+
                              ' VRSTA_STORITVE, '+
                              ' STORITEV_ID, '+
                              ' POGODBA_ID, '+
                              ' VEZA_ID, '+
                              ' BON_ID, '+
                              ' DAVEK_PROC '+
                              ' ,ZNESEK '+
                         ') R '+
             'where R.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE(+) and '+
                   'R.STORITEV_ID=STORITEV.STORITEV_ID(+) '+
             ' group by R.VRSTA_STORITVE,R.STORITEV_ID,R.VEZA_ID,R.BON_ID,'+
                       'STORITEV.NAZIV,STORITEV.STS_AKT,R.DAVEK_PROC,R.CENA_SIT) '+
            'union ' +
            '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,1.0 as CENIK_AI,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                    Naziv_storitve_str + ' as NAZIV,STORITEV.STS_AKT,1.0 as DAVEK_PROC,SYSDATE as DATUM,'+
//                    'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,SYSDATE as DATUM,'+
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
                   Pogoj_AvansniRacunKotPlacilo +
             ' group by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                      'case when RACUN_STORITVE.VRSTA_STORITVE in (5,6,7) and STORITEV.STS_AKT=0 then RACUN_STORITVE.CENA_SIT end,'+
                      'STORITEV.NAZIV,STORITEV.STS_AKT)'));
//                      'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC)'));
        end;
      end

      else begin
        if JeStorno then begin
          if Koncni then
            sqlRacuni_storitve.SQL.Add(KonvertSQL.Prevedi_SQL(
            '(select R.VRSTA_STORITVE,R.STORITEV_ID,max(R.CENIK_AI) as CENIK_AI,R.VEZA_ID,R.BON_ID, '+
                    Naziv_storitve_str + ' as NAZIV,STORITEV.STS_AKT,R.DAVEK_PROC,SYSDATE as DATUM, '+
                    'sum(R.KOLICINA) as Kolicina, '+
                    'sum(R.VREDNOST_POPUSTA) as VredPopusta, '+
                    'sum(R.Znesek) as Znesek, '+
                    'sum(R.ZnesekVLT) as ZnesekVLT '+
             'from STORITEV, '+
                  '(SELECT RACUN_STORITVE.VRSTA_STORITVE, '+
                          'RACUN_STORITVE.STORITEV_ID, '+
                          'RACUN_STORITVE.CENIK_AI,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID, '+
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
             ' group by R.VRSTA_STORITVE,R.STORITEV_ID,R.VEZA_ID,R.BON_ID,'+
                       'STORITEV.NAZIV,STORITEV.STS_AKT,R.DAVEK_PROC,R.CENA_SIT) '+
            'union ' +
            '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,1.0 as CENIK_AI,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                    Naziv_storitve_str + ' as NAZIV,STORITEV.STS_AKT,1.0 as DAVEK_PROC,SYSDATE as DATUM,'+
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
                   Pogoj_AvansniRacunKotPlacilo +
             ' group by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                      'STORITEV.NAZIV,STORITEV.STS_AKT)'))
          else
            sqlRacuni_storitve.SQL.Add(KonvertSQL.Prevedi_SQL(
            '(select R.VRSTA_STORITVE,R.STORITEV_ID,max(R.CENIK_AI) as CENIK_AI,R.VEZA_ID,R.BON_ID, '+
                    Naziv_storitve_str + ' as NAZIV,STORITEV.STS_AKT,R.DAVEK_PROC,SYSDATE as DATUM, '+
                    'sum(R.KOLICINA) as Kolicina, '+
                    'sum(R.VREDNOST_POPUSTA) as VredPopusta, '+
                    'sum(R.Znesek) as Znesek, '+
                    'sum(R.ZnesekVLT) as ZnesekVLT '+
             'from STORITEV, '+
                  '(SELECT RACUN_STORITVE.VRSTA_STORITVE, '+
                          'RACUN_STORITVE.STORITEV_ID, '+
                          'RACUN_STORITVE.CENIK_AI,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID, '+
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
             ' group by R.VRSTA_STORITVE,R.STORITEV_ID,R.VEZA_ID,R.BON_ID,'+
                       'STORITEV.NAZIV,STORITEV.STS_AKT,R.DAVEK_PROC,R.CENA_SIT) '+
            'union ' +
            '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,1.0 as CENIK_AI,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                    Naziv_storitve_str + ' as NAZIV,STORITEV.STS_AKT,1.0 as DAVEK_PROC,SYSDATE as DATUM,'+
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
                   Pogoj_AvansniRacunKotPlacilo +
             ' group by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                      'STORITEV.NAZIV,STORITEV.STS_AKT)'));
        end
        else begin
          if Koncni then
            sqlRacuni_storitve.SQL.Add(KonvertSQL.Prevedi_SQL(
            '(select R.VRSTA_STORITVE,R.STORITEV_ID,max(R.CENIK_AI) as CENIK_AI,R.VEZA_ID,R.BON_ID, '+
                    Naziv_storitve_str + ' as NAZIV,STORITEV.STS_AKT,R.DAVEK_PROC,SYSDATE as DATUM, '+
                    'sum(R.KOLICINA) as Kolicina, '+
                    'sum(R.VREDNOST_POPUSTA) as VredPopusta, '+
                    'sum(R.Znesek) as Znesek, '+
                    'sum(R.ZnesekVLT) as ZnesekVLT '+
             'from STORITEV, '+
                  '(SELECT RACUN_STORITVE.VRSTA_STORITVE, '+
                          'RACUN_STORITVE.STORITEV_ID, '+
                          'RACUN_STORITVE.CENIK_AI,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID, '+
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
             ' group by R.VRSTA_STORITVE,R.STORITEV_ID,R.VEZA_ID,R.BON_ID,'+
                       'STORITEV.NAZIV,STORITEV.STS_AKT,R.DAVEK_PROC,R.CENA_SIT) '+
            'union ' +
            '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,1.0 as CENIK_AI,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                    Naziv_storitve_str + ' as NAZIV,STORITEV.STS_AKT,1.0 as DAVEK_PROC,SYSDATE as DATUM,'+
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
                   Pogoj_AvansniRacunKotPlacilo +
             ' group by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                      'STORITEV.NAZIV,STORITEV.STS_AKT)'))
          else
            sqlRacuni_storitve.SQL.Add(KonvertSQL.Prevedi_SQL(
            '(select R.VRSTA_STORITVE,R.STORITEV_ID,max(R.CENIK_AI) as CENIK_AI,R.VEZA_ID,R.BON_ID, '+
                    Naziv_storitve_str + ' as NAZIV,STORITEV.STS_AKT,R.DAVEK_PROC,SYSDATE as DATUM, '+
                    'sum(R.KOLICINA) as Kolicina, '+
                    'sum(R.VREDNOST_POPUSTA) as VredPopusta, '+
                    'sum(R.Znesek) as Znesek, '+
                    'sum(R.ZnesekVLT) as ZnesekVLT '+
             'from STORITEV, '+
                  '(SELECT RACUN_STORITVE.VRSTA_STORITVE, '+
                          'RACUN_STORITVE.STORITEV_ID, '+
                          'RACUN_STORITVE.CENIK_AI,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID, '+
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
             ' group by R.VRSTA_STORITVE,R.STORITEV_ID,R.VEZA_ID,R.BON_ID,'+
                       'STORITEV.NAZIV,STORITEV.STS_AKT,R.DAVEK_PROC,R.CENA_SIT) '+
            'union ' +
            '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,1.0 as CENIK_AI,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                    Naziv_storitve_str + ' as NAZIV,STORITEV.STS_AKT,1.0 as DAVEK_PROC,SYSDATE as DATUM,'+
//                    'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,SYSDATE as DATUM,'+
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
                   Pogoj_AvansniRacunKotPlacilo +
             ' group by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                      'STORITEV.NAZIV,STORITEV.STS_AKT)'));
//                      'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC)'));
        end;
      end;
    end

    else begin    { sinteticna oblita storitev - ni datuma }
      if JeStorno then begin
        if Koncni then
          sqlRacuni_storitve.SQL.Add(KonvertSQL.Prevedi_SQL(
          '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,max(RACUN_STORITVE.CENIK_AI) as CENIK_AI,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                  Naziv_storitve_str + ' as NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,SYSDATE as DATUM,'+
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
           ' group by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                    'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,RACUN_STORITVE.CENA_SIT) '+
          'union ' +
          '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,1.0 as CENIK_AI,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                  Naziv_storitve_str + ' as NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,SYSDATE as DATUM,'+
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
                   Pogoj_AvansniRacunKotPlacilo +
           ' group by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                    'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC)'))
        else
          sqlRacuni_storitve.SQL.Add(KonvertSQL.Prevedi_SQL(
          '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,max(RACUN_STORITVE.CENIK_AI) as CENIK_AI,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                  Naziv_storitve_str + ' as NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,SYSDATE as DATUM,'+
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
           ' group by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                    'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,RACUN_STORITVE.CENA_SIT) '+
          'union ' +
          '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,1.0 as CENIK_AI,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                  Naziv_storitve_str + ' as NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,SYSDATE as DATUM,'+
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
                   Pogoj_AvansniRacunKotPlacilo +
           ' group by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                    'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC)'));
      end
      else begin
        if Koncni then
          sqlRacuni_storitve.SQL.Add(KonvertSQL.Prevedi_SQL(
          '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,max(RACUN_STORITVE.CENIK_AI) as CENIK_AI,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                  Naziv_storitve_str + ' as NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,SYSDATE as DATUM,'+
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
           ' group by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                    'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,RACUN_STORITVE.CENA_SIT) '+
          'union ' +
          '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,1.0 as CENIK_AI,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                  Naziv_storitve_str + ' as NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,SYSDATE as DATUM,'+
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
                   Pogoj_AvansniRacunKotPlacilo +
           ' group by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                    'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC)'))
        else
          sqlRacuni_storitve.SQL.Add(KonvertSQL.Prevedi_SQL(
          '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,max(RACUN_STORITVE.CENIK_AI) as CENIK_AI,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                  Naziv_storitve_str + ' as NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,SYSDATE as DATUM,'+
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
           ' group by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                    'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,RACUN_STORITVE.CENA_SIT) '+
          'union ' +
          '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,1.0 as CENIK_AI,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                  Naziv_storitve_str + ' as NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC,SYSDATE as DATUM,'+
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
                   Pogoj_AvansniRacunKotPlacilo +
           ' group by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.BON_ID,'+
                    'STORITEV.NAZIV,STORITEV.STS_AKT,RACUN_STORITVE.DAVEK_PROC)'));
      end;
    end;

    sqlRacuni_storitve.Prepare;
    sqlRacuni_storitve.Open;
  end;

{  INFO

(select   R.VRSTA_STORITVE, R.STORITEV_ID, max (R.CENIK_AI) as CENIK_AI,
          R.VEZA_ID, R.BON_ID, STORITEV.NAZIV, STORITEV.STS_AKT, R.DAVEK_PROC,
          SYSDATE as DATUM, sum (R.KOLICINA) as KOLICINA,
          sum (R.VREDNOST_POPUSTA) as VREDPOPUSTA, sum (R.ZNESEK) as ZNESEK,
          sum (R.ZNESEKVLT) as ZNESEKVLT
     from STORITEV,
          (select RACUN_STORITVE.VRSTA_STORITVE, RACUN_STORITVE.STORITEV_ID,
                  RACUN_STORITVE.CENIK_AI, RACUN_STORITVE.VEZA_ID,
                  RACUN_STORITVE.BON_ID, RACUN_STORITVE.DAVEK_PROC,
                  RACUN_STORITVE.KOLICINA, RACUN_STORITVE.CENA_SIT,
                  RACUN_STORITVE.VREDNOST_POPUSTA,
                    (RACUN_STORITVE.KOLICINA * RACUN_STORITVE.CENA_SIT
                    )
                  + NVL (D.ZNESEK, 0) as ZNESEK,
                    (RACUN_STORITVE.KOLICINA * RACUN_STORITVE.CENA_VLT
                    )
                  + NVL (D.ZNESEKVLT, 0) as ZNESEKVLT
             from RACUN_STORITVE,
                  (select   RACUN_STORITVE.CENIK_AI as POZICIJA,
                            sum (  RACUN_STORITVE.KOLICINA
                                 * RACUN_STORITVE.CENA_SIT
                                ) as ZNESEK,
                            sum (  RACUN_STORITVE.KOLICINA
                                 * RACUN_STORITVE.CENA_VLT
                                ) as ZNESEKVLT
                       from RACUN_STORITVE
                      where RACUN_STORITVE.STATUS <> 3
                        and RACUN_STORITVE.RACUN_ID = 177685
                        and RACUN_STORITVE.RACUN_ZAP = 1
                        and NVL (RACUN_STORITVE.IZPIS_DANE, 0) = 1
                        and RACUN_STORITVE.VRSTA_STORITVE <> 3
                   group by RACUN_STORITVE.CENIK_AI) D
            where RACUN_STORITVE.STATUS <> 3
              and RACUN_STORITVE.RACUN_ID = 177685
              and RACUN_STORITVE.RACUN_ZAP = 1
              and RACUN_STORITVE.VRSTA_STORITVE in (3, 4)
              and RACUN_STORITVE.POZICIJA = D.POZICIJA(+)) R
    where R.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+)
          and R.STORITEV_ID = STORITEV.STORITEV_ID(+)
 group by R.VRSTA_STORITVE,
          R.STORITEV_ID,
          R.VEZA_ID,
          R.BON_ID,
          STORITEV.NAZIV,
          STORITEV.STS_AKT,
          R.DAVEK_PROC,
          R.CENA_SIT)
union
(
select   RACUN_STORITVE.VRSTA_STORITVE, 
         decode(RACUN_STORITVE.HK_RACUN_ID,0,RACUN_STORITVE.STORITEV_ID,0) as STORITEV_ID,
          1.0 as CENIK_AI, 
		  decode(RACUN_STORITVE.HK_RACUN_ID,0, RACUN_STORITVE.VEZA_ID, HK_GAST.RACUN_ID) as VEZA_ID, 
		  RACUN_STORITVE.BON_ID,
         decode(RACUN_STORITVE.HK_RACUN_ID,0, STORITEV.NAZIV, HK_GAST.NAZIV) as NAZIV, 
		 STORITEV.STS_AKT, RACUN_STORITVE.DAVEK_PROC, 
         decode(RACUN_STORITVE.HK_RACUN_ID,0, SysDate, to_date(HK_GAST.DATUM_RACUNA,'dd.mm.yyyy hh24:mi:ss')) as DATUM, 
		 decode(RACUN_STORITVE.HK_RACUN_ID,0,RACUN_STORITVE.KOLICINA, 1) as KOLICINA,
		 RACUN_STORITVE.VREDNOST_POPUSTA,
		 decode(RACUN_STORITVE.HK_RACUN_ID,0, RACUN_STORITVE.KOLICINA * RACUN_STORITVE.CENA_SIT, HK_GAST.ZNESEK) as ZNESEK,
		 decode(RACUN_STORITVE.HK_RACUN_ID,0, RACUN_STORITVE.KOLICINA * RACUN_STORITVE.CENA_VLT, HK_GAST.ZNESEK) as ZNESEKVLT
     from RACUN_STORITVE, STORITEV, HK_GAST
    where RACUN_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+)
      and RACUN_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID(+)
	  and RACUN_STORITVE.HK_RACUN_ID = HK_GAST.RACUN_ID(+)
      and RACUN_STORITVE.STATUS <> 3
      and RACUN_STORITVE.RACUN_ID = 177685
      and RACUN_STORITVE.RACUN_ZAP = 1
      and NVL (RACUN_STORITVE.IZPIS_DANE, 0) <> 1
      and RACUN_STORITVE.VRSTA_STORITVE > 4
)

 group by RACUN_STORITVE.VRSTA_STORITVE,
          RACUN_STORITVE.STORITEV_ID,
          RACUN_STORITVE.VEZA_ID,
          RACUN_STORITVE.BON_ID,
          STORITEV.NAZIV,
          STORITEV.STS_AKT,
          RACUN_STORITVE.DAVEK_proc,
          RACUN_STORITVE.HK_RACUN_ID


}
end;

procedure TQRListForm.PostaviPlacila;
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
                                    'PARTNER.NAZIV,PLACILO.TIP_PLACILO,PLACILO.ZAVEZANEC,PLACILO.TIP_PARTNER, PLACILO.METODA, ' +
                                    'RACUNI_PLACILA.REZERVACIJA_ID '+
                             'from RACUNI_PLACILA,PARTNER,PLACILO ' +
                             'where RACUNI_PLACILA.PARTNER_ID = PARTNER.PARTNER_ID(+) and ' +
                                   'RACUNI_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID(+) and ' +
                                   {'nvl(RACUNI_PLACILA.REZERVACIJA_ID,0) = 0 and ' +}
                                   'RACUNI_PLACILA.RACUN_ID = ' + IntToStr(tblRacuni['RACUN_ID'])))

// 24.01.2020 - korišèenje avansnega raèuna kot plaèilo
    else if AvansJeRacun_prm AND AvansniRacunKotPlacilo_prm AND (tblRacuniVRSTA.AsInteger<>1) then
      sqlRacuni_placila.SQL.Add(KonvertSQL.Prevedi_SQL(
                                'select RACUNI_PLACILA.RACUN_ID,RACUNI_PLACILA.STATUS, ' +
                                    'RACUNI_PLACILA.PARTNER_ID,RACUNI_PLACILA.ZNESEK, ' +
                                    'RACUNI_PLACILA.DEVIZNI_ZNESEK,RACUNI_PLACILA.VALUTA_ID, ' +
                                    'RACUNI_PLACILA.NETO_ZNESEK,RACUNI_PLACILA.STEVILKA,RACUNI_PLACILA.DATUM_UPDATE, ' +
                                    'RACUNI_PLACILA.TIP_PLACILO_ID,RACUNI_PLACILA.PROVIZIJA,RACUNI_PLACILA.STEVILKA_RACUNA_EMA, ' +
                                    'PARTNER.NAZIV,PLACILO.TIP_PLACILO,PLACILO.ZAVEZANEC,PLACILO.TIP_PARTNER, PLACILO.METODA, ' +
                                    'RACUNI_PLACILA.REZERVACIJA_ID '+
                             'from RACUNI_PLACILA,PARTNER,PLACILO ' +
                             'where RACUNI_PLACILA.PARTNER_ID = PARTNER.PARTNER_ID(+) and ' +
                                   'RACUNI_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID(+) and ' +
                                   {'nvl(RACUNI_PLACILA.REZERVACIJA_ID,0) = 0 and ' +}
                                   'RACUNI_PLACILA.RACUN_ID = ' + IntToStr(tblRacuni['RACUN_ID']) + ' and ' +
                                   'RACUNI_PLACILA.RACUN_ZAP = ' + IntToStr(tblRacuni['RACUN_ZAP']) +
                             ' union all '+
                             ' select RACUN_STORITVE.RACUN_ID, RACUN_STORITVE.STATUS, 0.0 as PARTNER_ID, ' +
                                    ' -RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT as ZNESEK, ' +
                                    ' -RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT as DEVIZNI_ZNESEK, ' +
                                    ' RACUN_STORITVE.VALUTA_ID, ' +
                                    ' -RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT as NETO_ZNESEK, ' +
                                    ' null as STEVILKA, null as DATUM_UPDATE, ' +
                                    ' RACUN_STORITVE.TIP_PLACILO_ID, 0.0 as PROVIZIJA, ' +
                                    ' null as STEVILKA_RACUNA_EMA, ' +
                                    ' null as NAZIV, ' +
                                    ' STORITEV.NAZIV || '' - '' || AR.DOKUMENT_ID || '' dne '' || to_char(AR.DATUM_RACUNA,''dd.mm.yyyy'') as TIP_PLACILO, ' +
                                    ' 0.0 ZVEZANEC, 0.0 as TIP_PARTNER, 9.0 METODA, ' +
                                    ' 0.0 REZERVACIJA_ID '+
                             ' from RACUN_STORITVE inner join STORITEV on STORITEV.VRSTA_STORITVE = RACUN_STORITVE.VRSTA_STORITVE ' +
                                                                    ' and STORITEV.STORITEV_ID = RACUN_STORITVE.STORITEV_ID ' +
                                                 ' left outer join RACUNI AR on AR.RACUN_ID = RACUN_STORITVE.VEZA_ID ' +
                                                                          ' and AR.RACUN_ZAP = 0 ' +
                                                          ' where RACUN_STORITVE.VRSTA_STORITVE = ' + IntToStr(VrstaStor_avans_prm) + ' and ' +
                                                                ' RACUN_STORITVE.RACUN_ID = ' + IntToStr(tblRacuni['RACUN_ID']) + ' and ' +
                                                                ' RACUN_STORITVE.RACUN_ZAP = ' + IntToStr(tblRacuni['RACUN_ZAP']) ))


    else if AvansJeRacun_prm OR ((Recepcija_prm='KRKA_ZDR') AND (tblRacuni['TIP_PLACILO_ID']=1)) OR (not AvansKotZePlacano_prm) then
      sqlRacuni_placila.SQL.Add(KonvertSQL.Prevedi_SQL(
                                'select RACUNI_PLACILA.RACUN_ID,RACUNI_PLACILA.STATUS, ' +
                                    'RACUNI_PLACILA.PARTNER_ID,RACUNI_PLACILA.ZNESEK, ' +
                                    'RACUNI_PLACILA.DEVIZNI_ZNESEK,RACUNI_PLACILA.VALUTA_ID, ' +
                                    'RACUNI_PLACILA.NETO_ZNESEK,RACUNI_PLACILA.STEVILKA,RACUNI_PLACILA.DATUM_UPDATE, ' +
                                    'RACUNI_PLACILA.TIP_PLACILO_ID,RACUNI_PLACILA.PROVIZIJA,RACUNI_PLACILA.STEVILKA_RACUNA_EMA, ' +
                                    'PARTNER.NAZIV,PLACILO.TIP_PLACILO,PLACILO.ZAVEZANEC,PLACILO.TIP_PARTNER, PLACILO.METODA, ' +
                                    'RACUNI_PLACILA.REZERVACIJA_ID '+
                             'from RACUNI_PLACILA,PARTNER,PLACILO ' +
                             'where RACUNI_PLACILA.PARTNER_ID = PARTNER.PARTNER_ID(+) and ' +
                                   'RACUNI_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID(+) and ' +
                                   {'nvl(RACUNI_PLACILA.REZERVACIJA_ID,0) = 0 and ' +}
                                   'RACUNI_PLACILA.RACUN_ID = ' + IntToStr(tblRacuni['RACUN_ID']) + ' and ' +
                                   'RACUNI_PLACILA.RACUN_ZAP = ' + IntToStr(tblRacuni['RACUN_ZAP'])))
    else if Bally_prm then
      sqlRacuni_placila.SQL.Add(KonvertSQL.Prevedi_SQL(
                                'select RACUNI_PLACILA.RACUN_ID,RACUNI_PLACILA.STATUS, ' +
                                    'RACUNI_PLACILA.PARTNER_ID,'+
                                    'SUM (RACUNI_PLACILA.ZNESEK) AS ZNESEK,'+
                                    'SUM (RACUNI_PLACILA.DEVIZNI_ZNESEK) AS DEVIZNI_ZNESEK,'+
                                    'RACUNI_PLACILA.VALUTA_ID,'+
                                    'SUM (RACUNI_PLACILA.NETO_ZNESEK) AS NETO_ZNESEK,'+
                                    'case when PLACILO.METODA in (8,11,12) then '''' else RACUNI_PLACILA.STEVILKA end as STEVILKA,'+
                                    'RACUNI_PLACILA.DATUM_UPDATE, ' +
                                    'RACUNI_PLACILA.TIP_PLACILO_ID,RACUNI_PLACILA.PROVIZIJA,RACUNI_PLACILA.STEVILKA_RACUNA_EMA, ' +
                                    'PARTNER.NAZIV,PLACILO.TIP_PLACILO,PLACILO.ZAVEZANEC,PLACILO.TIP_PARTNER, PLACILO.METODA, ' +
                                    'RACUNI_PLACILA.REZERVACIJA_ID '+
                             'from RACUNI_PLACILA,PARTNER,PLACILO ' +
                             'where RACUNI_PLACILA.PARTNER_ID = PARTNER.PARTNER_ID(+) and ' +
                                   'RACUNI_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID(+) and ' +
//                                   'nvl(RACUNI_PLACILA.REZERVACIJA_ID,0) = 0 and ' +
	                             'not ( (nvl(RACUNI_PLACILA.REZERVACIJA_ID,0)<>0 OR nvl(RACUNI_PLACILA.POGODBA_ID,0)<>0) and '+
      	                                 ' RACUNI_PLACILA.DATUM_UPDATE is not NULL) and '+
                                   'RACUNI_PLACILA.RACUN_ID = ' + IntToStr(tblRacuni['RACUN_ID']) + ' and ' +
                                   'RACUNI_PLACILA.RACUN_ZAP = ' + IntToStr(tblRacuni['RACUN_ZAP']) +
                             ' GROUP BY RACUNI_PLACILA.RACUN_ID, '+
                                      ' RACUNI_PLACILA.STATUS, '+
                                      ' RACUNI_PLACILA.PARTNER_ID, '+
                                      ' RACUNI_PLACILA.VALUTA_ID, '+
                                      ' case when PLACILO.METODA in (8,11,12) then '''' else RACUNI_PLACILA.STEVILKA end, '+
                                      ' RACUNI_PLACILA.DATUM_UPDATE, '+
                                      ' RACUNI_PLACILA.TIP_PLACILO_ID, '+
                                      ' RACUNI_PLACILA.PROVIZIJA, '+
                                      ' RACUNI_PLACILA.STEVILKA_RACUNA_EMA, '+
                                      ' PARTNER.NAZIV, '+
                                      ' PLACILO.TIP_PLACILO, '+
                                      ' PLACILO.ZAVEZANEC, '+
                                      ' PLACILO.TIP_PARTNER, '+
                                      ' PLACILO.METODA, RACUNI_PLACILA.REZERVACIJA_ID '))
    else
      sqlRacuni_placila.SQL.Add(KonvertSQL.Prevedi_SQL(
                                'select RACUNI_PLACILA.RACUN_ID,RACUNI_PLACILA.STATUS, ' +
                                    'RACUNI_PLACILA.PARTNER_ID,RACUNI_PLACILA.ZNESEK, ' +
                                    'RACUNI_PLACILA.DEVIZNI_ZNESEK,RACUNI_PLACILA.VALUTA_ID, ' +
                                    'RACUNI_PLACILA.NETO_ZNESEK,RACUNI_PLACILA.STEVILKA,RACUNI_PLACILA.DATUM_UPDATE, ' +
                                    'RACUNI_PLACILA.TIP_PLACILO_ID,RACUNI_PLACILA.PROVIZIJA,RACUNI_PLACILA.STEVILKA_RACUNA_EMA, ' +
                                    'PARTNER.NAZIV,PLACILO.TIP_PLACILO,PLACILO.ZAVEZANEC,PLACILO.TIP_PARTNER, PLACILO.METODA, ' +
                                    'RACUNI_PLACILA.REZERVACIJA_ID '+
                             'from RACUNI_PLACILA,PARTNER,PLACILO ' +
                             'where RACUNI_PLACILA.PARTNER_ID = PARTNER.PARTNER_ID(+) and ' +
                                   'RACUNI_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID(+) and ' +
//                                   'nvl(RACUNI_PLACILA.REZERVACIJA_ID,0) = 0 and ' +
	                             'not ( (nvl(RACUNI_PLACILA.REZERVACIJA_ID,0)<>0 OR nvl(RACUNI_PLACILA.POGODBA_ID,0)<>0) and '+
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
        IzpisKlavzule := (dmSQL.SQL.FieldByName('ZNESEK').AsFloat <> 0) OR (dmSQL.SQL.FieldByName('ZAVEZANEC').AsInteger = 1);
    except
    end;
  end;
end;

procedure TQRListForm.PostaviTarife;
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

// 24.01.2020 - korišèenje avansnega raèuna kot plaèilo
        else if AvansJeRacun_prm AND AvansniRacunKotPlacilo_prm AND (tblRacuniVRSTA.AsInteger<>1) then
          sqlRacuni_tarife.SQL.Add(KonvertSQL.Prevedi_SQL(
            'select RACUN_STORITVE.TARIFA_ID,TARIFA.NAZIV,RACUN_STORITVE.DAVEK_PROC,TARIFA.LASTNOSTI,'+
                   'sum((RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT)-RACUN_STORITVE.VREDNOST_POPUSTA) as BRUTO '+
            'from RACUN_STORITVE,TARIFA '+
            'where RACUN_STORITVE.TARIFA_ID=TARIFA.TARIFA_ID(+) and '+
                  'RACUN_STORITVE.STATUS<>3 and '+
                  'RACUN_STORITVE.VRSTA_STORITVE <> ' + IntToStr(VrstaStor_avans_prm) + ' and '+
                  'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) + ' and '+
                  'RACUN_STORITVE.RACUN_ZAP=' + IntToStr(tblRacuni['RACUN_ZAP']) +
            ' group by RACUN_STORITVE.TARIFA_ID,TARIFA.NAZIV,RACUN_STORITVE.DAVEK_PROC,TARIFA.LASTNOSTI ' +
            'union all '+
            'select RACUN_STORITVE.TARIFA_ID,''Avans '' || AR.DOKUMENT_ID || '' - '' || TARIFA.NAZIV,RACUN_STORITVE.DAVEK_PROC,TARIFA.LASTNOSTI, '+
                   'sum((RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT)-RACUN_STORITVE.VREDNOST_POPUSTA) as BRUTO '+
            'from RACUN_STORITVE '+
                 'left outer join RACUNI AR on AR.RACUN_ID = RACUN_STORITVE.VEZA_ID '+
                                           '  and AR.RACUN_ZAP = 0 '+
                 'left outer join TARIFA on TARIFA.TARIFA_ID = RACUN_STORITVE.TARIFA_ID '+
            'where RACUN_STORITVE.STATUS<>3 and '+
                  'RACUN_STORITVE.VRSTA_STORITVE = ' + IntToStr(VrstaStor_avans_prm) + ' and '+
                  'RACUN_STORITVE.RACUN_ID=' + IntToStr(tblRacuni['RACUN_ID']) + ' and '+
                  'RACUN_STORITVE.RACUN_ZAP=' + IntToStr(tblRacuni['RACUN_ZAP']) +
             ' group by RACUN_STORITVE.TARIFA_ID,TARIFA.NAZIV,RACUN_STORITVE.DAVEK_PROC,TARIFA.LASTNOSTI, AR.DOKUMENT_ID'))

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

function TQRListForm.ObstajaBallyPriloga : boolean;
begin
  with dmOdjava do begin
    sqlBallyPriloga.Close;
    sqlBallyPriloga.paramByName('Rac').AsInteger:=tblRacuniRACUN_ID.AsInteger;
    sqlBallyPriloga.paramByName('Zap').AsInteger:=tblRacuniRACUN_ZAP.AsInteger;
    sqlBallyPriloga.Prepare;
    sqlBallyPriloga.Open;

    Result := not (sqlBallyPriloga.Bof AND sqlBallyPriloga.Eof);

  end;
end;

function TQRListForm.ObstajaBallyPlaciloKK : boolean;
begin
  with dmOdjava do begin
    sqlBallyPlacKK.Close;

    sqlBallyPlacKK.SQL.Text :=
      'select RP.CMP_GOST_ID as st_kartice, sum(RP.CMP_TOCKE) as st_tock, sum(RP.ZNESEK_1) as znesek '+
      'from RACUNI_PLACILA RP '+
      'where RP.RACUN_ID = :Rac '+
      '  and RP.RACUN_ZAP = :Zap '+
      '  and RP.TIP_PLACILO_ID in ('+IntToStr(PlaciloKlubK_prm)+','+IntToStr(PlaciloTrgB_prm)+') '+
      '  and nvl(RP.CMP_GOST_ID,0) <> 0 '+
      'group by RP.CMP_GOST_ID';

    sqlBallyPlacKK.paramByName('Rac').AsInteger:=tblRacuniRACUN_ID.AsInteger;
    sqlBallyPlacKK.paramByName('Zap').AsInteger:=tblRacuniRACUN_ZAP.AsInteger;
    //sqlBallyPlacKK.paramByName('KK').AsString  :=IntToStr(PlaciloKlubK_prm)+','+IntToStr(PlaciloTrgB_prm);
    sqlBallyPlacKK.Prepare;
    sqlBallyPlacKK.Open;

    Result := not (sqlBallyPlacKK.Bof AND sqlBallyPlacKK.Eof);
  end;
end;

procedure TQRListForm.PostaviTakse;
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

procedure TQRListForm.PostaviOtrociNaRacunu;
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

function TQRListForm.PostaviTUJI(JS,Lab : Integer; var OK : boolean) : string;
begin
  OK := false;
  Result := '';

  Result := TujiNazivStoritve(JS, Labele, Lab);

  if Result <> '' then
    OK := true;
end;

function TQRListForm.PostaviTUJI_long(JS,Lab : Integer; var OK : boolean) : string;
var
  Naz_rac,Naz_rez : wideString;
begin
  OK := false;
  Result := '';

  PodajTujeNaziveStoritve(RecpGlob.FirmaObrat,JS, Labele, Lab, Naz_rac,Naz_rez);

  if Naz_rez<>'' then
    Result := Naz_rez
  else
    Result := Naz_rac;

  if Result <> '' then
    OK := true;
end;

procedure TQRListForm.PostaviLabele;
var
  OK : boolean;
  S : string;

  procedure PostaviSLO;
  begin
    lblStRacun.Caption := 'št.:';
    if Recepcija_prm = 'TERME_MB' then
      lblDatumRac.Caption := 'datum opr.stor.:'
    else
      lblDatumRac.Caption := 'datum raèuna :';
    lblDatumPrihod.Caption := 'datum prihoda :';
    lblDatumOdhod.Caption := 'datum odhoda :';
    //lblGost.Caption := 'gost : ';
    lblSoba.Caption := 'soba :';
    lblGostov.Caption := 'gostov :';
    lblSkupaj.Caption := 'Skupaj';
    lblSkupajStor.Caption := 'Skupaj storitve';
    if dmOdjava.tblRacuni['RACUN_ZAP'] = 0 then
      lblZePlacano.Caption := 'Že plaèano'
    else
      lblZePlacano.Caption := 'Stari dolg';
    lblPlacilo.Caption := 'Za plaèilo';
    if lblPlaciloTot <> nil then
      lblPlaciloTot.Caption := 'Za plaèilo';
    lblDolgRacuna.Caption := 'Dolg raèuna';
    lblPopust.Caption := 'Popust :';

    if Recepcija_prm <> 'ZDR_DOM' then begin
      lblPodpis.Caption := 'Podpis';
      lblReceptor.Caption := 'Receptor';
    end;
    if (Recepcija_prm <> 'BLED_BHT') AND (Recepcija_prm <> 'ZDR_DOM') then
      lblReceptor.Caption := 'Blagajnik';
    lblReceptor.Caption := 'Raèun izdal';

  end;

begin
  PostaviSLO;

  with dmOdjava do
    if JezikovnaSkupina_prm AND (Rac_JEZIK_SK>1) then begin

      OK := true;
      if OK then
        lblStRacun.Caption     := PostaviTUJI(Rac_JEZIK_SK, 1, OK);
      if OK then
        lblDatumRac.Caption    := PostaviTUJI(Rac_JEZIK_SK, 2, OK);
      if OK then
        lblDatumPrihod.Caption := PostaviTUJI(Rac_JEZIK_SK, 3, OK);
      if OK then
        lblDatumOdhod.Caption  := PostaviTUJI(Rac_JEZIK_SK, 4, OK);

    //  if OK then
    //    lblGost.Caption        := PostaviTUJI(Rac_JEZIK_SK, 5, OK);
      if OK then
        lblSoba.Caption        := PostaviTUJI(Rac_JEZIK_SK, 6, OK);
      if OK then
        lblGostov.Caption      := PostaviTUJI(Rac_JEZIK_SK, 14, OK);

      if OK then
        lblSkupaj.Caption      := PostaviTUJI(Rac_JEZIK_SK, 15, OK);
      if OK then
        lblSkupajStor.Caption  := PostaviTUJI(Rac_JEZIK_SK, 15, OK);
      if OK then
        if dmOdjava.tblRacuni['RACUN_ZAP'] = 0 then
          lblZePlacano.Caption := PostaviTUJI(Rac_JEZIK_SK, 7, OK)
        else
          lblZePlacano.Caption := PostaviTUJI(Rac_JEZIK_SK, 8, OK);
      if OK then begin
        lblPlacilo.Caption     := PostaviTUJI(Rac_JEZIK_SK, 9, OK);
        if lblPlaciloTot <> nil then
          lblPlaciloTot.Caption     := lblPlacilo.Caption;
      end;
      if OK then
        lblDolgRacuna.Caption  := PostaviTUJI(Rac_JEZIK_SK, 10, OK);
      if OK then
        lblPopust.Caption      := PostaviTUJI(Rac_JEZIK_SK, 11, OK);

      if Recepcija_prm <> 'ZDR_DOM' then begin
        if OK then
          lblPodpis.Caption      := PostaviTUJI(Rac_JEZIK_SK, 12, OK);
        if OK then
          lblReceptor.Caption    := PostaviTUJI(Rac_JEZIK_SK, 13, OK);
      end;

      if not OK then
        PostaviSLO;

      QRLabel25.Caption := lblStRacun.Caption;
      QRLabel29.Caption := lblDatumRac.Caption;
      QRLabel30.Caption := lblDatumPrihod.Caption;
      QRLabel31.Caption := lblDatumOdhod.Caption;

      S := PostaviTUJI(Rac_JEZIK_SK, 52, OK);
      if OK then QRLabel56.Caption := S;

      S := PostaviTUJI(Rac_JEZIK_SK, 54, OK);
      if OK then QRLabel72.Caption := S;
      S := PostaviTUJI(Rac_JEZIK_SK, 55, OK);
      if OK then QRLabel73.Caption := S;
      S := PostaviTUJI(Rac_JEZIK_SK, 56, OK);
      if OK then begin
        QRLabel74.Caption := S;
        QRLabel75.Caption := S;
      end;
      S := PostaviTUJI(Rac_JEZIK_SK, 57, OK);
      if OK then begin
        QRLabel76.Caption := S;
        QRLabel78.Caption := S;
      end;
      S := PostaviTUJI(Rac_JEZIK_SK, 58, OK);
      if OK then QRLabel77.Caption := S;

      {
      54 - Plaèila s klubsko kartico
      55 - Nabiranje toèk
      56 - Št. kartice:
      57 - število toèk:
      58 - znesek:
      }

    end;
end;


procedure TQRListForm.QuickReportAfterPrint(Sender: TObject);
begin
  with dmOdjava do
    if FiskalDLL_prm AND FiskalSI_prm AND (not dmOdjava.InfoRacun) AND (not JeStorno) then
      try
        dmSQL.Exec('update RACUNI set STKOPIJ = coalesce(STKOPIJ,-1)+1 '+
                     ' where RACUN_ID='+IntToStr(tblRacuniRACUN_ID.AsInteger)+
                       ' and RACUN_ZAP='+IntToStr(tblRacuniRACUN_ZAP.AsInteger), 'dbRecepc');

        dmSQL.Query('select STKOPIJ from RACUNI '+
                     ' where RACUN_ID='+IntToStr(dmOdjava.tblRacuniRACUN_ID.AsInteger)+
                       ' and RACUN_ZAP='+IntToStr(dmOdjava.tblRacuniRACUN_ZAP.AsInteger), 'dbRecepc');
        if not dmSQL.SQL.Eof AND (dmSQL.SQL.FieldByName('STKOPIJ').AsInteger > 0) then begin
          dmKronologija.VpisiKronologijo(TekociObrat,dmOdjava.TekocaOseba,Now,
                           'IZPIS KOPIJE '+IntToStr(dmSQL.SQL.FieldByName('STKOPIJ').AsInteger) +
                                         ' RAÈUNA   - R:'+
                           IntToStr(dmOdjava.tblRacuniRACUN_ID.AsInteger)+'/'+
                           IntToStr(dmOdjava.tblRacuniRACUN_ZAP.AsInteger)+
                           ' - P:'+IntToStr(dmOdjava.tblRacuniPRIJAVA_ID.AsInteger)+
                           ' - '  +ImeGosta_1);
        end;

      except
      end;
end;

procedure TQRListForm.QuickReportBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
var
  OK : boolean;
  S : string;
  vr : double;

  i, j, lastbtnidx: Integer;
  btEmail: TButton;
  flg: Boolean;

  function Tuji_NazivCRM_razreda(id : LongInt) : string;
  var
    TujiNaziv : string;
  begin
    Result := '';

    if JezikovnaSkupina_prm AND (Rac_JEZIK_SK>1) then
      TujiNaziv := TujiNazivStoritve(Rac_JEZIK_SK,
                                     88, id);

    if TujiNaziv <> '' then
      Result := TujiNaziv
    else
      Result := NazivCRM_razreda(id);
  end;

  function PlaciloRacuna(Plac : LongInt) : boolean;
  begin
    Result := false;
    with dmOdjava do
      try
       { dmSQL.Query('select RACUNI_PLACILA.VRSTA_REKLAME || '' / '' || VRSTA_REKLAME.NAZIV as VRSTA_STROSKA, '+
                           'RACUNI_PLACILA.STR_MESTO || '' / '' || STR_MESTO.NAZIV as STROSKOVNO_MESTO, '+
                           'RACUNI_PLACILA.LIKVIDATOR || '' / '' || OSEBJE.NAZIV as LIKVIDATOR, '+
                           'RACUNI_PLACILA.STAT_NALOG || '' / '' || STAT_NALOG.NAZIV as STATISTICNI_NALOG '+  }
        dmSQL.Query('select RACUNI_PLACILA.VRSTA_REKLAME as VRSTA_STROSKA, '+
                           'RACUNI_PLACILA.STR_MESTO as STROSKOVNO_MESTO, '+
                           'RACUNI_PLACILA.LIKVIDATOR as LIKVIDATOR, '+
                           'RACUNI_PLACILA.STAT_NALOG as STATISTICNI_NALOG '+
                     ' from RACUNI_PLACILA, VRSTA_REKLAME, STR_MESTO, OSEBJE, STAT_NALOG '+
                    ' where RACUNI_PLACILA.VRSTA_REKLAME = VRSTA_REKLAME.VRSTA_ID(+) '+
                      ' and RACUNI_PLACILA.STR_MESTO = STR_MESTO.STR_MESTO_ID(+) '+
                      ' and RACUNI_PLACILA.LIKVIDATOR = OSEBJE.OSEBA_ID(+) '+
                      ' and RACUNI_PLACILA.STAT_NALOG = STAT_NALOG.VRSTA_ID(+) '+
                      ' and RACUNI_PLACILA.RACUN_ID='+IntToStr(tblRacuniRACUN_ID.AsInteger)+
                      ' and RACUNI_PLACILA.RACUN_ZAP='+IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                      ' and RACUNI_PLACILA.TIP_PLACILO_ID='+IntToStr(Plac), 'dbRecepc');
        if not dmSQL.Prazno then
          Result := dmSQL.SQL.FieldByName('VRSTA_STROSKA').AsString <> '';
      except
      end;
  end;

  function JePodanDelovniNalog : boolean;
  begin
    Result := false;
    with dmOdjava do
      try
        if MsSql then
          dmSQL.Query('select RTrim(DN_ID) + '' - '' + NAZIV as DELOVNI_NALOG '+
                       ' from RACUNI_PLACILA, DN_GL '+
                      ' where RACUNI_PLACILA.STAT_NALOG = DN_GL.DN_AI '+
                        ' and RACUNI_PLACILA.RACUN_ID='+IntToStr(tblRacuniRACUN_ID.AsInteger)+
                        ' and RACUNI_PLACILA.RACUN_ZAP='+IntToStr(tblRacuniRACUN_ZAP.AsInteger), 'dbRecepc')
        else
          dmSQL.Query('select RTrim(DN_ID) || '' - '' || NAZIV as DELOVNI_NALOG '+
                       ' from RACUNI_PLACILA, DN_GL '+
                      ' where RACUNI_PLACILA.STAT_NALOG = DN_GL.DN_AI '+
                        ' and RACUNI_PLACILA.RACUN_ID='+IntToStr(tblRacuniRACUN_ID.AsInteger)+
                        ' and RACUNI_PLACILA.RACUN_ZAP='+IntToStr(tblRacuniRACUN_ZAP.AsInteger), 'dbRecepc');
        if not dmSQL.Prazno then
          Result := dmSQL.SQL.FieldByName('DELOVNI_NALOG').AsString <> '';
      except
      end;
  end;

begin

  if RacunNaEmail_prm then
  begin
    for i:=0 to Screen.FormCount - 1 do
      if Screen.Forms[i] is TQRStandardPreview then
      begin
        // Preverimo èe gumb za pošiljanje po mailu že obstaja
        flg := False;
        for j:= 0 to Screen.Forms[i].ComponentCount -1 do
        begin
          if Screen.Forms[i].Components[j].Name = 'btEmail' then
          begin
            flg := True;
            break;
          end;
        end;
        // Dodamo floating gumb na konec èe ne obstaja
        if not flg then
        begin
          lastbtnidx := TQRStandardPreview(Screen.Forms[i]).ToolBar1.ButtonCount - 1;
          btEmail := TButton.Create(TQRStandardPreview(Screen.Forms[i]));
          btEmail.Name := 'btEmail';
          btEmail.Caption := 'Pošlji na mail';
          btEmail.Visible  := True;
          btEmail.Font.Size := 11;
          btEmail.Font.Name := 'Arial';
          btEmail.Width := 120;
          btEmail.Left := TQRStandardPreview(Screen.Forms[i]).ToolBar1.Buttons[lastbtnidx].Left + TQRStandardPreview(Screen.Forms[i]).ToolBar1.Buttons[lastbtnidx].Width + 10;
          btEmail.Top := TQRStandardPreview(Screen.Forms[i]).ToolBar1.Buttons[lastbtnidx].Top + 2;
          btEmail.Height := TQRStandardPreview(Screen.Forms[i]).ToolBar1.Buttons[lastbtnidx].Height;
          btEmail.Parent := TQRStandardPreview(Screen.Forms[i]);
          btEmail.OnClick := btEmailClick;
          TQRStandardPreview(Screen.Forms[i]).OnResize := FormResize;
          Break;
        end;
      end;
  end;

  with dmOdjava do begin

    LabelR1.Enabled := false;
    LabelR1F.Enabled := (SIT_str='KN');

    PDVsum_Razbiti := 0;

    P_Provizija := 0;
    V_Provizija := 0;
    V_ZNESEK := 0;
    V_NETO_ZNESEK := 0;

    QRMemo1.Lines.Text := '';
    QRMemo1.Enabled := false;

    PostaviVidnostPolj_H_P_racun(true);
    ChildBand5.Enabled := false;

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

    end
    else begin
      OpisStorno.Enabled := false;
      OpisStornoF.Enabled := OpisStorno.Enabled;
      OpisStornoH.Enabled := OpisStorno.Enabled;
    end;

    if (tblRacuni['STATUS'] = 0) OR
       ((tblRacuni['STATUS'] = 4) AND (Recepcija_prm<>'GOLF') {mirovanje}) then begin
      OpisInfo.Enabled := dmOdjava.InfoRacun;
      OpisInfoF.Enabled := dmOdjava.InfoRacun;

      if Prevedi_prm then
        OpisInfo.Caption := PrevedenTekst('Ne vrijedi kao raèun')
      else
        OpisInfo.Caption := PrevedenTekst('Ne velja kot raèun');

      S := PostaviTUJI(Rac_JEZIK_SK, 38, OK);
      if OK then OpisInfo.Caption := S;

   {   if dmOdjava.InfoRacun AND (Recepcija_prm='PALACE') then begin
        if dmOdjava.AutoInfoRacun then
          OpisInfo.Caption := PrevedenTekst('INFO RAÈUN')
        else
          OpisInfo.Caption := PrevedenTekst('PREDOGLED RAÈUNA')
      end;  }


      if tblRacuni['STATUS'] = 4 then begin
        S := PostaviTUJI(Rac_JEZIK_SK, 39, OK);
        if OK then OpisInfo.Caption := OpisInfo.Caption + S
              else OpisInfo.Caption := OpisInfo.Caption + PrevedenTekst(' - mirovanje');
      end;

      if (tblRacuni['STATUS'] = 4) AND (IzpisMirovanje_prm) AND (tblRacuniOPOMBA.AsString<>'') then begin
        QRMemo1.Enabled := true;
        QRMemo1.Lines.Text := tblRacuniOPOMBA.AsString;
      end;
    end
// Igor 12.07.2012 >>
    else if (tblRacuni['STATUS'] = 2) AND (IzpisMirovanje_prm OR DnevniStornoIzpis_prm) AND
            (tblRacuniOPOMBA.AsString<>'') AND (copy(tblRacuniOPOMBA.AsString,1,12)='Storno raèun') then begin
      OpisInfo.Enabled := true;
      OpisInfoF.Enabled := true;
      {OpisInfo.Caption := tblRacuniOPOMBA.AsString;           { opomba oz. DOBROPIS }

      if PosEx(' ',dmOdjava.tblRacuniOPOMBA.AsString,Pos('/',dmOdjava.tblRacuniOPOMBA.AsString)) <> 0 then begin

        OpisInfo.Caption := Trim(Copy(dmOdjava.tblRacuniOPOMBA.AsString,
                                 1,
                                 PosEx(' ',dmOdjava.tblRacuniOPOMBA.AsString,Pos('/',dmOdjava.tblRacuniOPOMBA.AsString))));
        ChildBand5.Enabled := true;
        {qrOpomba.Caption := tblRacuniOPOMBA.AsString;}
        qrOpomba.Caption := Trim(Copy(dmOdjava.tblRacuniOPOMBA.AsString,
                                 PosEx(' ',dmOdjava.tblRacuniOPOMBA.AsString,Pos('/',dmOdjava.tblRacuniOPOMBA.AsString))+1,
                                 Length(dmOdjava.tblRacuniOPOMBA.AsString)-PosEx(' ',dmOdjava.tblRacuniOPOMBA.AsString,Pos('/',dmOdjava.tblRacuniOPOMBA.AsString))));
      end
      else
        OpisInfo.Caption := dmOdjava.tblRacuniOPOMBA.AsString;

    end
    else if JeStorno AND DnevniStornoIzpis_prm AND
         (tblRacuniOPOMBA.AsString<>'') then begin
      if (copy(tblRacuniOPOMBA.AsString,1,12)='Storno raèun') then begin
        OpisInfo.Enabled := true;
        OpisInfoF.Enabled := true;
        {OpisInfo.Caption := tblRacuniOPOMBA.AsString;}
        if PosEx(' ',tblRacuniOPOMBA.AsString,Pos('/',tblRacuniOPOMBA.AsString)) <> 0 then begin
          OpisInfo.Caption := Trim(Copy(tblRacuniOPOMBA.AsString,
                                   1,
                                   PosEx(' ',tblRacuniOPOMBA.AsString,Pos('/',tblRacuniOPOMBA.AsString))));
          ChildBand5.Enabled := true;
          {qrOpomba.Caption := tblRacuniOPOMBA.AsString;}
          qrOpomba.Caption := Trim(Copy(tblRacuniOPOMBA.AsString,
                                   PosEx(' ',tblRacuniOPOMBA.AsString,Pos('/',tblRacuniOPOMBA.AsString))+1,
                                   Length(tblRacuniOPOMBA.AsString)-PosEx(' ',tblRacuniOPOMBA.AsString,Pos('/',tblRacuniOPOMBA.AsString))));
        end
        else
          OpisInfo.Caption := tblRacuniOPOMBA.AsString;

      end
      else begin
        OpisInfo.Enabled := false;
        OpisInfoF.Enabled := false;
        ChildBand5.Enabled := true;
        qrOpomba.Caption := tblRacuniOPOMBA.AsString;
      end;
    end
// Igor 12.07.2012 <<
    else
      OpisInfo.Enabled := false;

    OpisInfoF.Enabled := OpisInfo.Enabled;
    OpisInfoF.Caption := OpisInfo.Caption;
    OpisInfoH.Enabled := OpisInfo.Enabled;
    OpisInfoH.Caption := OpisInfo.Caption;


    if InfoRac_precrtaj_prm  then begin
      if Recepcija_prm = 'BLED_GHT' then begin
        Crta1.Enabled := (tblRacuniSTATUS.AsInteger in [0,4]) AND OpisInfo.Enabled;
        Crta2.Enabled := (tblRacuniSTATUS.AsInteger in [0,4]) AND OpisInfo.Enabled;
      end
      else begin
        Crta1.Enabled := (tblRacuni['STATUS'] = 0) AND OpisInfo.Enabled;
        Crta2.Enabled := (tblRacuni['STATUS'] = 0) AND OpisInfo.Enabled;
      end;

      Crta1.Top := 250;
      Crta2.Top := 250;
      Crta1.Left := 100;
      Crta2.Left := -35;

      if Recepcija_prm = 'BLED_GHT' then begin
        Crta1.Font.Size := 20;
        Crta1.Font.Color := clInactiveCaption;     {clWindowText}
        Crta1.Caption := '..... Ne plaèati .......... Don''t pay .......... Zahlen Sie nicht .....';
        Crta2.Font.Size := 20;
        Crta2.Font.Color := clInactiveCaption;     {clWindowText}
        Crta2.Caption := '..... Non pagare ................................ Ne plaæaj ..................';

        Crta3.Enabled := (tblRacuniSTATUS.AsInteger in [0,4]) AND OpisInfo.Enabled;
        Crta3.Top := 650;
        Crta3.Left := 100;
        Crta3.Font.Size := 20;
        Crta3.Font.Color := clInactiveCaption;     {clWindowText}
        Crta3.Caption := '........... Samo za informacijo .........................................';

        Crta4.Enabled := (tblRacuniSTATUS.AsInteger in [0,4]) AND OpisInfo.Enabled;
        Crta4.Top := 650;
        Crta4.Left := -35;
        Crta4.Font.Size := 20;
        Crta4.Font.Color := clInactiveCaption;     {clWindowText}
        Crta4.Caption := '........................................ For information only ...........';

      end;

    end;

    if FiskalDLL_prm AND FiskalSI_prm  AND (dmOdjava.tblRacuniFISKALIZACIJA.AsInteger=1) AND (dmOdjava.tblRacuniF_PODPIS.AsString='') then begin
      Crta1.Enabled := true;
      Crta2.Enabled := true;
      OpisInfo.Enabled := true;
      OpisInfo.Caption := PrevedenTekst('Ne velja kot raèun');

      Crta1.Top := 250;
      Crta2.Top := 250;
      Crta1.Left := 100;
      Crta2.Left := -35;
    end;

    ChildBand6.Enabled := FiskalDLL_prm AND FiskalSI_prm  AND (dmOdjava.tblRacuniFISKALIZACIJA.AsInteger=1) AND (dmOdjava.tblRacuniF_STEVILKA_VKR.AsString<>'');


    GroupHeaderBand1.Enabled := false;

    QRLabel56.Enabled := false;
    QRLabel43.Enabled := false;
    QRLabel44.Enabled := false;
    QRLabel45.Enabled := false;
    QRLabel53.Enabled := false;
    QRShape11.Enabled := false;
    QRLabel46.Enabled := false;
    QRLabel47.Enabled := false;
    Podpisnik.Enabled := false;
    QRShape12.Enabled := false;
    QRLabel48.Enabled := false;
    QRLabel49.Enabled := false;
    QRLabel50.Enabled := false;
    QRLabel51.Enabled := false;
    QRLabel55.Enabled := false;
    QRLabel57.Enabled := false;
    QRLabel79.Enabled := false;

    QRLabel56.Enabled := Recepcija_prm='HIT';
    QRLabel43.Enabled := Recepcija_prm='HIT';
    QRLabel44.Enabled := Recepcija_prm='HIT';
    QRLabel45.Enabled := Recepcija_prm='HIT';
    QRShape11.Enabled := Recepcija_prm='HIT';
    if Recepcija_prm='HIT' then begin
      QRLabel43.Caption := 'Vrednost brez DDV';
      QRLabel44.Caption := 'DDV';
      QRLabel45.Caption := 'Vrednost z DDV';
      S := PostaviTUJI(Rac_JEZIK_SK, 32, OK);
      if OK then QRLabel43.Caption := S;
      S := PostaviTUJI(Rac_JEZIK_SK, 33, OK);
      if OK then QRLabel44.Caption := S;
      S := PostaviTUJI(Rac_JEZIK_SK, 34, OK);
      if OK then QRLabel45.Caption := S;
    end;

    GroupHeaderBand1.Enabled := (Recepcija_prm = 'CATEZ') OR (Recepcija_prm='DELFIN') OR (Recepcija_prm='PALACE');
    if GroupHeaderBand1.Enabled then
      PoljaGroupHeaderBand1(0);

    IzpisiHIT_Tocke := false;

    Detail_Bally.Enabled := false;
    GroupHeaderBand2.Enabled := false;
    GroupFooterBand2.Enabled := false;
    Detail_BallyKK.Enabled := false;
    GroupHeaderBand3.Enabled := false;
    GroupFooterBand3.Enabled := false;
    if Bally_prm AND (not BallyIzpisPriloge_prm) AND ObstajaBallyPriloga then begin
      NogaRacuna.Height := 150;
      Detail_Bally.Enabled := true;
      QRExpr4.Enabled := true;
      QRShape14.Enabled := true;
      GroupHeaderBand2.Enabled := true;
      GroupFooterBand2.Enabled := true;

      if BallyBarkodaRac_prm then begin
        Barkoda.Enabled := true;
        Barkoda.Barcode := 'H' + IntToStr(dmOdjava.tblRacuniRACUN_ID.AsInteger*100+dmOdjava.tblRacuniRACUN_ZAP.AsInteger);
      end
      else begin
        GroupFooterBand2.Height := 20;
        Barkoda.Enabled := false;
      end;

      QRLabel55.Enabled := true;
      DiskontiravaVrednost := dmOdjava.DiskontVrednost;
      QRLabel55.Caption := 'CMP              ' + FormatFloat('##,###,##0.00', DiskontiravaVrednost);

      QRLabel55.Left := 48;
      QRLabel55.Top := 21;
    end
    else if Bally_prm AND BallyBarkodaRac_prm then begin
      QRExpr4.Enabled := false;
      QRShape14.Enabled := false;
      GroupFooterBand2.Enabled := true;
      Barkoda.Enabled := true;
      Barkoda.Barcode := 'H' + IntToStr(dmOdjava.tblRacuniRACUN_ID.AsInteger*100+dmOdjava.tblRacuniRACUN_ZAP.AsInteger);
    end
    else if (Recepcija_prm='HIT') AND PlaciloRacuna(PlaciloIntV_prm) then begin
      IzpisiHIT_Tocke := true;
      QRLabel48.Enabled := true;
      QRLabel49.Enabled := true;
      QRLabel50.Enabled := true;
      QRLabel51.Enabled := true;
      QRLabel55.Enabled := true;

      QRLabel48.Font := QRLabel49.Font;
      QRLabel48.Left := 48;
      QRLabel49.Left := 48;
      QRLabel50.Left := 48;
      QRLabel51.Left := 48;
      QRLabel55.Left := 48;

      QRLabel48.Caption := 'Vrsta stroška:  ' + dmSQL.SQL.FieldByName('VRSTA_STROSKA').AsString;
      QRLabel49.Caption := 'Str. mesto:      ' + dmSQL.SQL.FieldByName('STROSKOVNO_MESTO').AsString;
      QRLabel50.Caption := 'Likvidator:      ' + dmSQL.SQL.FieldByName('LIKVIDATOR').AsString;
      QRLabel51.Caption := 'Stat. nalog:     ' + dmSQL.SQL.FieldByName('STATISTICNI_NALOG').AsString;

      DiskontiravaVrednost := dmOdjava.DiskontVrednost;
      QRLabel55.Caption := 'CMP              ' + FormatFloat('##,###,##0.00', DiskontiravaVrednost);

      QRLabel55.Top := 21;
      QRLabel48.Top := 38;
      QRLabel49.Top := 55;
      QRLabel50.Top := 72;
      QRLabel51.Top := 89;
      Pozdrav_51.Top := 115;
      NogaRacuna.Height := 229;
    end;

    if Bally_prm AND BallyIzpisPlacKK_prm AND ObstajaBallyPlaciloKK then begin
      Detail_BallyKK.Enabled := true;
      GroupHeaderBand3.Enabled := true;
    end;
    if Bally_prm AND BallyIzpisNoveT_prm AND (tblRacuni['CRM_ID']>0) AND (tblRacuniCMP_TOCKE.AsInteger <> 0) then begin
      GroupFooterBand3.Enabled := true;
    end;


// Igor 27.09.2013 >>
    if SAVA_Tocka_prm then begin
      QRLabel34.Enabled := false;

      if (dmOdjava.tblRacuni['CRM_ID']>0) then begin
        QRShape12.Enabled := true;
        QRLabel34.Enabled := true;
        QRLabel48.Enabled := true;
        QRLabel49.Enabled := true;
        QRLabel50.Enabled := true;
        QRLabel51.Enabled := true;
        QRLabel55.Enabled := true;
        QRLabel57.Enabled := true;
        QRLabel79.Enabled := true;

        QRLabel48.Font := QRLabel49.Font;
        QRLabel55.Font := QRLabel49.Font;
        QRLabel55.Top := QRLabel51.Top + 18;

  //      QRLabel48.Left := 48;
  //      QRLabel49.Left := 48;

  //      QRLabel48.Top := 58;
  //      QRLabel49.Top := 82;

        QRLabel34.Font.Size := 10;
        QRLabel34.Font.Style := [fsBold];
        QRLabel34.Left := QRLabel48.Left;
        S := PostaviTUJI_long(Rac_JEZIK_SK, 45, OK);
        if not OK then S := 'Podatki Sava Hotels & Resorts Ambasador';
        QRLabel34.Caption := S;

        S := PostaviTUJI_long(Rac_JEZIK_SK, 43, OK);
        if not OK then S := 'PZ gost: ';
        QRLabel48.Caption := S + FloatToStr(dmOdjava.tblRacuniCRM_ID.AsFloat);

        S := PostaviTUJI_long(Rac_JEZIK_SK, 44, OK);
        if not OK then S := 'Nivo èlanstva: ';
        QRLabel49.Caption := S + Tuji_NazivCRM_razreda(tblRacuniCrmRazred.AsInteger);


        if (not Lyoness_prm) OR (Lyoness_prm AND (dmOdjava.tblRacuniLYONESS_ID.AsString='')) then begin
    //-------------
          S := PostaviTUJI_long(Rac_JEZIK_SK, 40, OK);
          if not OK then S := 'Vrednost toèk na raèunu: ';

          vr := 0;
          if (tblRacuni['CRM_TOCKE']<>Null) AND StanjeCRM_racun_prm then
            vr := tblRacuniCRM_TOCKE.AsFloat
          else begin
            dmsql.query('select get_sttock_racun(1,'+inttostr(tblracuniobrat_id.asinteger)+','+
                                                     inttostr(tblracuniracun_id.asinteger)+','+
                                                     inttostr(tblracuniracun_zap.asinteger)+') crm_tocke from dual', 'dbrecepc');
            if not dmsql.prazno then
              vr := dmsql.sql.fieldbyname('crm_tocke').asfloat;
          end;

          if Pos('#01',S)>0 then begin
            StrFunc.Replace(S,'#01',FormatFloat('##,###,##0.00', vr),false);
            QRLabel50.Caption := S;
          end
          else
            QRLabel50.Caption := S + FormatFloat('##,###,##0.00', vr);

    //-------------
          S := PostaviTUJI_long(Rac_JEZIK_SK, 42, OK);
          if not OK then S := 'Korišèenih toèk na raèunu: ';

          vr := 0;
          if (tblRacuni['CRM_KORISTI']<>Null) AND StanjeCRM_racun_prm then
            vr := tblRacuniCRM_KORISTI.AsFloat
          else begin
            dmSQL.Query('select get_KORISCENO_RACUN(1,'+IntToStr(tblRacuniOBRAT_ID.AsInteger)+','+
                                                        IntToStr(tblRacuniRACUN_ID.AsInteger)+','+
                                                        IntToStr(tblRacuniRACUN_ZAP.AsInteger)+') CRM_TOCKE from dual', 'dbRecepc');
            if not dmSQL.Prazno then
              vr := -dmSQL.SQL.FieldByName('CRM_TOCKE').AsFloat;
          end;

          if Pos('#01',S)>0 then begin
            StrFunc.Replace(S,'#01',FormatFloat('##,###,##0.00', vr),false);
            QRLabel51.Caption := S;
          end
          else
            QRLabel51.Caption := S + FormatFloat('##,###,##0.00', vr);

    //-------------
          S := PostaviTUJI_long(Rac_JEZIK_SK, 41, OK);
          if not OK then S := 'Skupna vrednost toèk: ';

          vr := 0;
          if (tblRacuni['CRM_STANJE']<>Null) AND StanjeCRM_racun_prm then
            vr := tblRacuniCRM_STANJE.AsFloat
          else begin
            dmSQL.Query('select CRM_STANJE('+FloatToStr(tblRacuniCRM_ID.AsFloat)+') CRM_TOCKE from dual', 'dbRecepc');
            if not dmSQL.Prazno then
              vr := dmSQL.SQL.FieldByName('CRM_TOCKE').AsFloat;
          end;

          if Pos('#01',S)>0 then begin
            StrFunc.Replace(S,'#01',FormatFloat('##,###,##0.00', vr),false);
            QRLabel55.Caption := S;
          end
          else
            QRLabel55.Caption := S + FormatFloat('##,###,##0.00', vr);

    //-------------
          S := PostaviTUJI_long(Rac_JEZIK_SK, 46, OK);
          if not OK then S := 'Ne pozabite - za  korišèenje 1 brezplaène noèitve v #01 potrebujete #02 Kapljic';

          vr := VrednostCRM_Obrat_Soba(tblRacuniOBRAT_ID.AsInteger,tblRacuniPROSTOR_ID.AsInteger,
                                       tblRacuniCrmRazred.AsInteger,Int(tblRacuniDATUM_RACUNA.AsDateTime));

          StrFunc.Replace(S,'#01',NazivObrata(tblRacuniOBRAT_ID.AsInteger),false);
          StrFunc.Replace(S,'#02',FormatFloat('##,###,##0.00', vr),false);
          if vr<>0 then
            QRLabel57.Caption := S
          else
            QRLabel57.Caption := '';


    //-------------
          QRLabel79.Caption := '';
          S := PostaviTUJI_long(Rac_JEZIK_SK, 63, OK);       //zadnji ID
          if OK then begin
            //S := 'Brisanje poteklih kapljuc datum:#01 vrednost:#02';
            dmSQL.Query('select CRM_DATUM_BRISANJE, CRM_TOCK_BRISANJE from GOST where GOST_ID='+FloatToStr(dmOdjava.tblRacuniGOST_ID.AsFloat), 'dbRecepc');
            if (not dmSQL.SQL.Eof) AND (dmSQL.SQL.FieldByName('CRM_DATUM_BRISANJE').Value <> null) then begin
//                                       (dmSQL.SQL.FieldByName('CRM_TOCK_BRISANJE').AsFloat<>0) then begin

              StrFunc.Replace(S,'#01',FormatDateTime('dd.mm.yyyy', dmSQL.SQL.FieldByName('CRM_DATUM_BRISANJE').AsDateTime),false);
              StrFunc.Replace(S,'#02',FormatFloat('##,###,##0.00', dmSQL.SQL.FieldByName('CRM_TOCK_BRISANJE').AsFloat),false);
              QRLabel79.Caption := S;
            end;
          end;
        end

        else begin
    //-------------
          S := PostaviTUJI_long(Rac_JEZIK_SK, 41, OK);
          if not OK then S := 'Skupna vrednost toèk: ';

          vr := 0;
          dmSQL.Query('select CRM_STANJE('+FloatToStr(tblRacuniCRM_ID.AsFloat)+') CRM_TOCKE from dual', 'dbRecepc');
          if not dmSQL.Prazno then
            vr := dmSQL.SQL.FieldByName('CRM_TOCKE').AsFloat;

          if Pos('#01',S)>0 then begin
            StrFunc.Replace(S,'#01',FormatFloat('##,###,##0.00', vr),false);
            QRLabel50.Caption := S;
          end
          else
            QRLabel50.Caption := S + FormatFloat('##,###,##0.00', vr);

          QRLabel51.Caption := '';
    //-------------
          S := PostaviTUJI_long(Rac_JEZIK_SK, 50, OK);
          if not OK then S := 'Danes ste izbrali ugodnost Lyoness in vam tako iz naslova tega raèuna nismo pripisali kapljic programa Sava Hotels & Resorts Ambasador.';
          QRLabel55.Caption := S;

          S := PostaviTUJI_long(Rac_JEZIK_SK, 51, OK);
          if not OK then S := 'Vedno je izbira vaša – lahko se odloèite za ugodnost Lyoness ali pripis kapljic programa Sava Hotels & Resorts Ambasador.';
          QRLabel57.Caption := S;
        end;

      end

      else if (tblRacuni['TIP_PLACILO_ID']=0) AND ((not Lyoness_prm) OR (Lyoness_prm AND (dmOdjava.tblRacuniLYONESS_ID.AsString=''))) then begin
        QRShape12.Enabled := true;
        QRLabel34.Enabled := true;
        QRLabel48.Enabled := true;
        QRLabel49.Enabled := true;

        QRLabel34.Left := QRLabel48.Left;
        QRLabel34.Font := QRLabel49.Font;
        QRLabel48.Font := QRLabel49.Font;

        S := PostaviTUJI_long(Rac_JEZIK_SK, 47, OK);
        if not OK then S := 'Pristopite k programu zvestobe Sava Hotels & Resorts Ambasador in dostopajte do ugodnosti, ki si jih zaslužite...';
        QRLabel34.Caption := S;

        S := PostaviTUJI_long(Rac_JEZIK_SK, 48, OK);
        if not OK then S := 'Postanite Sava Hotels & Resorts Ambasador!';
        QRLabel48.Caption := S;

        S := PostaviTUJI_long(Rac_JEZIK_SK, 49, OK);
        if not OK then S := '';
        QRLabel49.Caption := S;



      end;

    end;
// Igor 27.09.2013 <<

{    if DelovniNalog_prm AND JePodanDelovniNalog then begin
      QRLabel48.Enabled := true;
      QRLabel48.Caption := 'Delovni nalog: ' + dmSQL.SQL.FieldByName('DELOVNI_NALOG').AsString;
    end;  }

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

    PostaviVidnostPolj_H_P_racun(false);

    PostaviStoritve;
    PostaviPlacila;

    if not ((tblRacuni['STATUS'] = 0) and (Recepcija_prm = 'BLED_GHT')) then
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
        QRLabel10.Enabled := false;
        QRLabel11.Enabled := false;
        QRLabel12.Enabled := false;
        QRLabel14.Enabled := false;
        QRLabel23.Enabled := false;
        QRLabel24.Enabled := false;
        OpisDobavnica.Enabled := false;
      end;

      if (Recepcija_prm = 'TERME_MB') OR DobavnicaJeFakt_prm then begin
        Glava_rac.BandType := rbChild;
        Glava_HIT.BandType := rbChild;
//        Glava_rac.HasChild := false;
        Child_Fisk.ParentBand := Glava_fakt;
        Glava_fakt.HasChild := true;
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
      end;

    end
    else begin
      OpisRac_Dobav.Caption := Racun_str;
      OpisRac_DobavH.Caption := Racun_str;
      if Recepcija_prm <> 'ZDR_DOM' then begin
        QRLabel10.Enabled := true;
        QRLabel11.Enabled := true;
        QRLabel12.Enabled := true;
        QRLabel14.Enabled := true;
        QRLabel23.Enabled := true;
        QRLabel24.Enabled := true;
      end;
      OpisDobavnica.Enabled := false;

      if (Recepcija_prm = 'TERME_MB') OR DobavnicaJeFakt_prm then begin
        Glava_fakt.BandType := rbChild;
        Glava_HIT.BandType := rbChild;
        Glava_fakt.HasChild := false;
        Glava_rac.BandType := rbPageHeader;
        Glava_rac.HasChild := true;
        Child_Fisk.ParentBand := Glava_rac;

        Pozdrav_1.Enabled := true;
        Pozdrav_2.Enabled := true;
        Pozdrav_3.Enabled := true;
        Pozdrav_4.Enabled := true;
        Klavzula1.Enabled := false;
        Klavzula2.Enabled := false;
      end;
    end;

    Child_Fisk.Enabled :=  FiskalDLL_prm AND (FiskalSI_prm OR F_CROQRKODA) AND (dmOdjava.tblRacuniFISKALIZACIJA.AsInteger=1);
//    Child_Fisk.Enabled :=  FiskalDLL_prm AND FiskalSI_prm AND (dmOdjava.tblRacuniFISKALIZACIJA.AsInteger=1);

    if (not JeStorno) AND (dmOdjava.tblRacuniZNESEK_RACUNA.AsFloat < 0) AND RacunDobropis_prm then begin
      OpisRac_Dobav.Caption := 'DOBROPIS';
      QRLabel10.Enabled := false;
      QRLabel11.Enabled := false;
      QRLabel12.Enabled := false;
    end;


    if AvansJeRacun_prm then begin
      if tblRacuniVRSTA.AsInteger=1 then
        QRLabel18.Caption := 'Rezerv.'
      else
        QRLabel18.Caption := '';
    end;

    if (Recepcija_prm <> 'TERME_MB') AND (Recepcija_prm <> 'HIT') {AND (not DobavnicaJeFakt_prm)} then begin
      if RacunDZ_prm AND //(tblRacuni['TIP_PLACILO_ID']<>Null) AND
                         ( (tblRacuniDAVCNAST.AsString<>'') {OR
                           ((tblRacuniTIP_PLACILO_ID.AsInteger=0) AND (tblRacuniPARTNER_ID.AsInteger<>0))} ) then begin
        Glava_rac.Height := 180; //268;
        ImeGosta_3.Enabled := true;
        ImeGosta_4.Enabled := true;
        GroupHeaderBand1.Enabled := true; {(Recepcija_prm<>'PALACE');}
        if GroupHeaderBand1.Enabled then
          PoljaGroupHeaderBand1(1);

        LabelR1.Enabled := (SIT_str='KN');
      end
      else begin
        Glava_rac.Height := 180; //238;
        ImeGosta_3.Enabled := false;
        ImeGosta_4.Enabled := false;
      end;
    end
    else if (Recepcija_prm = 'HIT') then begin
      if RacunDZ_prm AND //(tblRacuni['TIP_PLACILO_ID']<>Null) AND
                         ( (tblRacuniDAVCNAST.AsString<>'') {OR
                           ((tblRacuniTIP_PLACILO_ID.AsInteger=0) AND (tblRacuniPARTNER_ID.AsInteger<>0))} ) then begin
        //Glava_HIT.Height := 240;
        //Glava_HIT.Height := 260;
        ImeGosta_3.Enabled := true;
        ImeGosta_4.Enabled := true;
      end
      else begin
        //Glava_HIT.Height := 220;
        ImeGosta_3.Enabled := false;
        ImeGosta_4.Enabled := false;
      end;
    end
    else if (Recepcija_prm = 'TERME_MB') then begin
      if RacunDZ_prm AND (tblRacuniTIP_PLACILO_ID.AsInteger=0) AND
                         ( (tblRacuniDAVCNAST.AsString<>'') {OR
                           ((tblRacuniTIP_PLACILO_ID.AsInteger=0) AND (tblRacuniPARTNER_ID.AsInteger<>0))} ) then begin
        //Glava_HIT.Height := 240;
        //Glava_HIT.Height := 260;
        ImeGosta_3.Enabled := true;
        ImeGosta_4.Enabled := true;
      end
      else begin
        //Glava_HIT.Height := 220;
        ImeGosta_3.Enabled := false;
        ImeGosta_4.Enabled := false;
      end;
    end;


    if DodatniPodpisnik_prm then begin
      if tblRacuniTIP_PLACILO_ID.AsInteger=1 then begin
        S := PostaviTUJI(Rac_JEZIK_SK, 59, OK);
        if OK then
          lblPodpis.Caption := S
        else begin
          S := PostaviTUJI(Rac_JEZIK_SK, 12, OK);
          if OK then lblPodpis.Caption := S;
        end;
        S := PostaviTUJI(Rac_JEZIK_SK, 60, OK);
        if OK then
          QRLabel47.Caption := S
        else begin
          S := PostaviTUJI(Rac_JEZIK_SK, 12, OK);
          if OK then lblPodpis.Caption := S;
        end;


        QRLabel47.Enabled := true;
      end
      else begin
        S := PostaviTUJI(Rac_JEZIK_SK, 12, OK);
        if OK then lblPodpis.Caption := S;
        QRLabel47.Enabled := false;
      end;
    end;


    if (tblRacuni['STATUS'] = 0) then begin
      OpisRac_Dobav.Enabled := true;
      OpisRac_Dobav.Font.Size := 10;
      OpisRac_Dobav.Font.Style := [fsBold];
      QRLabel10.Enabled := true;
      QRLabel10.Font.Size := 10;
      QRLabel10.Font.Style := [fsBold];

      if Recepcija_prm = 'BLED_GHT' then begin
        OpisRac_Dobav.Caption := 'INFORMATIVNO';
        QRLabel10.Caption := 'NI ZA PLAÈILO';
      end
      else begin
        OpisRac_Dobav.Caption := 'INFORMACIJA';
        QRLabel10.Caption := 'ZA PLAÈILO';
      end;

      QRLabel11.Enabled := false;
      QRLabel12.Enabled := false;
    end;

    if (tblRacuniSTATUS.AsInteger in [0,4]) and (Recepcija_prm = 'BLED_GHT') then begin
      OpisRac_Dobav.Enabled := false;
      QRLabel10.Enabled := false;
      QRLabel11.Enabled := false;
      QRLabel12.Enabled := false;

      OpisInfo.Enabled := false;

      lblStRacun.Enabled := false;
      StevRacuna.Enabled := false;
      Zaporedni.Enabled := false;
      QRDBText25.Enabled := false;
      QRLabel27.Enabled := false;

      Detail_tarife.Enabled := false;
      QRDBText2.Enabled := false;
      QRDBText3.Enabled := false;
      QRLabel1.Enabled := false;
      QRDBText4.Enabled := false;
      QRDBText5.Enabled := false;
      QRDBText6.Enabled := false;
      QRLabel54.Enabled := false;

      lblPodpis.Enabled := false;

      QRShape12.Enabled := false;
      QRLabel34.Enabled := false;
      QRLabel48.Enabled := false;
      QRLabel49.Enabled := false;
      QRLabel50.Enabled := false;
      QRLabel51.Enabled := false;
      QRLabel55.Enabled := false;
      QRLabel57.Enabled := false;
      QRLabel79.Enabled := false;

    end;


    if DelovniNalog_prm AND JePodanDelovniNalog then begin
      QRLabel48.Enabled := true;
      QRLabel48.Caption := 'Delovni nalog: ' + dmSQL.SQL.FieldByName('DELOVNI_NALOG').AsString;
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

//  slika2.SendToBack;

  FPrvic := True;
end;

procedure TQRListForm.ZaporedniPrint(sender: TObject; var Value: string);
begin
  with dmOdjava do
    if tblRacuniRACUN_ZAP.value <> 0 then
      Value := '/ ' + IntToStr(tblRacuni['RACUN_ZAP'])
    else
      Value := '';
end;

procedure TQRListForm.ZnesekPop_1Print(sender: TObject; var Value: string);
var P : Double;
begin
  if (Recepcija_prm = 'BLED_GHT') OR
     (Recepcija_prm = 'KRKA_ZDR') OR
     (Recepcija_prm = 'PALACE') OR
     (Recepcija_prm = 'OLIMJE') OR
     (Recepcija_prm = 'LARIX') OR
     (Recepcija_prm = 'CATEZ') OR
     (Recepcija_prm = 'DELFIN') OR
     (Recepcija_prm = 'ADRIA') OR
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
end;

procedure TQRListForm.ZnesekPop_2Print(sender: TObject; var Value: string);
var P : Double;
begin
  if (Recepcija_prm = 'BLED_GHT') OR
     (Recepcija_prm = 'KRKA_ZDR') OR
     (Recepcija_prm = 'PALACE') OR
     (Recepcija_prm = 'OLIMJE') OR
     (Recepcija_prm = 'LARIX') OR
     (Recepcija_prm = 'CATEZ') OR
     (Recepcija_prm = 'DELFIN') OR
     (Recepcija_prm = 'ADRIA') OR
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
end;

procedure TQRListForm.ZnesekPop_3Print(sender: TObject; var Value: string);
var P : Double;
begin
  if (Recepcija_prm = 'BLED_GHT') OR
     (Recepcija_prm = 'KRKA_ZDR') OR
     (Recepcija_prm = 'PALACE') OR
     (Recepcija_prm = 'OLIMJE') OR
     (Recepcija_prm = 'LARIX') OR
     (Recepcija_prm = 'CATEZ') OR
     (Recepcija_prm = 'DELFIN') OR
     (Recepcija_prm = 'ADRIA') OR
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
end;

procedure TQRListForm.ZnesekPop_4Print(sender: TObject; var Value: string);
var P : Double;
begin
  if (Recepcija_prm = 'BLED_GHT') OR
     (Recepcija_prm = 'KRKA_ZDR') OR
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
end;

procedure TQRListForm.PlacanoInPopustiSkoziVmesneRacune;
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

procedure TQRListForm.ZneskiRacunaBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);

  function PostaviNazivPopusta(Popust_id : LongInt; Naziv : string) : string;
  var
    TujiNaziv : string;
  begin
    Result := Naziv;

    if JezikovnaSkupina_prm AND (Rac_JEZIK_SK>1) then begin
      TujiNaziv := TujiNazivStoritve(Rac_JEZIK_SK,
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
         (Recepcija_prm <> 'ADRIA') AND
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
        if (Pr_Pop_1<>0) AND (tblRacuniStatusPopusta_1.AsInteger<>99) then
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
        if (Pr_Pop_2<>0) AND (tblRacuniStatusPopusta_2.AsInteger<>99) then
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
        if (Pr_Pop_3<>0) AND (tblRacuniStatusPopusta_3.AsInteger<>99) then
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
        if (Pr_Pop_4<>0) AND (tblRacuniStatusPopusta_4.AsInteger<>99) then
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
                        ' and (REZERVACIJA_ID<>0 OR POGODBA_ID<>0)', 'dbRecepc');

        if not dmSQL.SQL.Eof then
          Result := dmSQL.SQL.FieldByName('ZNESEK').AsFloat;
      except
      end;
    end;
  end;

  function AvansiRacuna_storitev : double;
  begin
    with dmOdjava do begin
      Result := 0;
      try
          dmSQL.Query('select -SUM(KOLICINA * CENA_SIT) as Znesek from RACUN_STORITVE '+
                       'where RACUN_ID='+IntToStr(tblRacuniRACUN_ID.AsInteger)+
                        ' and RACUN_ZAP='+IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                        ' and VRSTA_STORITVE='+IntToStr(VrstaStor_avans_prm), 'dbRecepc');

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
// Igor 25.04.2013 >> ok
    if AvansJeRacun_prm OR ((Recepcija_prm='KRKA_ZDR') AND (tblRacuni['TIP_PLACILO_ID']=1)) OR (not AvansKotZePlacano_prm) then
// Igor 25.04.2013 <<
      Akontacija := 0
    else
      Akontacija := AkontacijaRacuna;

    AvansVR := 0;
    if AvansJeRacun_prm AND AvansniRacunKotPlacilo_prm AND (tblRacuniVRSTA.AsInteger<>1) then
      AvansVR := AvansiRacuna_storitev;

    if Koncni then
      PlacanoInPopustiSkoziVmesneRacune

    else begin
      ZnesekSkupaj := tblRacuniZNESEK_RACUNA.AsFloat-tblRacuniSTARI_DOLG.AsFloat + AvansVR;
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

    if (ZnesekZePlacano <> 0) OR (Akontacija <> 0) OR (AvansVR <> 0) then begin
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
end;

procedure TQRListForm.SkapajStoritvePrint(sender: TObject;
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
end;

procedure TQRListForm.SkapajStorZnPrint(sender: TObject;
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
end;

procedure TQRListForm.ZePlacanoZnPrint(sender: TObject; var Value: string);
var
  Vrednost : Double;
begin
  with dmOdjava do begin
    Vrednost := ABS(Akontacija + AvansVR - ZnesekZePlacano);
    if DevizniPrikaz_prm AND dmOdjava.DeviznaCena then begin
      if EuroAktiven_prm then   { euro - teèajnica }
        Vrednost := Vrednost * Tecaj
      else
        Vrednost := Vrednost / Tecaj;
    end;

    Value := FormatFloat('##,###,##0.00', Vrednost);
  end;
end;

procedure TQRListForm.ZnesekRacPrint(sender: TObject; var Value: string);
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
end;

procedure TQRListForm.DevizniZnesekPrint(sender: TObject;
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
end;

procedure TQRListForm.ValutaPrint(sender: TObject; var Value: String);
begin
  with dmOdjava do
    if DevizniPrikaz_prm AND dmOdjava.DeviznaCena then
      Value := SIT_str

    else if PrikazDeviznaCena then
      Value := OznakaValute;
end;

procedure TQRListForm.ValutaSPrint(sender: TObject; var Value: String);
begin
  with dmOdjava do
    if DevizniPrikaz_prm AND dmOdjava.DeviznaCena then
      Value := OznakaValute

    else
      Value := SIT_str;
end;

procedure TQRListForm.DolgRacunaZnPrint(sender: TObject;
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
end;

procedure TQRListForm.lblZePlacanoPrint(sender: TObject; var Value: string);
var
  OK : boolean;
begin
//  with dmOdjava do
//
//    if (Akontacija - ZnesekZePlacano) > 0 then
//      Value := PostaviTUJI(Rac_JEZIK_SK, 7, OK)
//    else
//      Value := PostaviTUJI(Rac_JEZIK_SK, 8, OK);
//
//    if not OK then begin
//      if (Akontacija - ZnesekZePlacano) > 0 then
//        Value := 'Že plaèano'
//      else
//        Value := 'Dolg';
//    end;

    Value := PostaviTUJI(dmOdjava.tblRacuniJEZIK_SK.AsInteger, 7, OK);
    if not OK then
      Value := 'Že plaèano';

end;

procedure TQRListForm.lblDolgRacunaPrint(sender: TObject;
  var Value: String);
begin
 { with dmOdjava do
    if tblRacuniDOLG_RACUNA.AsFloat > 0 then
      Value := 'Dolg raèuna'
    else
      Value := 'V dobro'; }
end;

procedure TQRListForm.NogaTaksaBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  with dmOdjava do begin
    if PrikazDeviznaCena then begin
    {if DeviznaCena then begin}
      DevizniZnesekTot.Enabled := true;
      ValutaTot.Enabled := true;
    end
    else begin
      DevizniZnesekTot.Enabled := false;
      ValutaTot.Enabled := false;
    end;
  end;
end;

function TQRListForm.PodatkiSlipEmaOK(StevRac:LongInt; var e1,e2,e3,e4,e5,e6,e7,e8,e9:String) : boolean;
var LTekst : String;
    LZacetek : Integer;
  slip: WideString;
  slipLines: TStringList;

  Function ParseSlipPrints (slipPrints: WideString): TStringList;
  var
    strRet: TStringList;
    strRetTemp: TStringList;
    i: Byte;
    valSelparator: WideString;
    // Interna funkcija, ki spremeni WideString v StringList
    function StrToList(const Str: WideString; const Delimiter: WideString): TStringList;
    var
      tmps: WideString;
      Dpos, Dlen: Integer;
    begin
      Dlen := Length(Delimiter);
      Result := TStringList.Create;
      tmpS := Str;
      Dpos := Pos(Delimiter, tmpS);
      while Dpos > 0 do begin
        Result.Add(Copy(tmpS, 1, Dpos - 1));
        Delete(tmpS, 1, Dpos - 1 + Dlen);
        Dpos := Pos(Delimiter, tmpS);
      end;
      Result.Add(tmpS);
    end;
  begin
    // Init - 9 polj
    valSelparator := chr(13)+chr(10);
    strRet := TStringList.Create;
    for i := 0 to 8 do
      strRet.Add('');
    // Parse
    if (slipPrints <> '') then
    begin
      strRetTemp := TStringList.Create;
      strRetTemp := StrToList(slipPrints, valSelparator);
      for i := 0 to strRetTemp.Count - 1 do
        begin
          if i < 9 then strRet[i] := strRetTemp[i];
        end;
    end;
    Result := strRet;
  end;

//procedure TfrmSplosniSifrantiMain.Button2Click(Sender: TObject);
//var
//  slip: WideString;
//  slipLines: TStringList;
//begin
//  qrySlipPrints.Active := False;
//  qrySlipPrints.SQL.Clear;
//  qrySlipPrints.SQL.Add('SELECT SLIP_PRINTS FROM SLIP_EMA WHERE STEVILKA_RACUNA = 16672 AND ROWNUM = 1');       //POZICIJA_ID
//  qrySlipPrints.Active := True;
//  slip := qrySlipPrints.FieldByName('SLIP_PRINTS').AsWideString;
//  slipLines := TStringList.Create;
//  slipLines := ParseSlipPrints(slip);
//  Label1.Caption := slipLines[0];
//  Label2.Caption := slipLines[1];
//  Label3.Caption := slipLines[2];
//  Label4.Caption := slipLines[3];
//  Label5.Caption := slipLines[4];
//  Label6.Caption := slipLines[5];
//  Label7.Caption := slipLines[6];
//  Label8.Caption := slipLines[7];
//  Label9.Caption := slipLines[8];
//end;

begin
  Result := false;
//  if JeStorno then
//    dmSQL.Query('select SLIP_PRINT,SLIP_PRINTS from SLIP_EMA where STEVILKA_RACUNA = '+IntToStr(StevRac)+
//                 '  and coalesce(PROJEKT_ID,2) = 2 and USPELO = ''ST''', 'dbRecepc')
//  else
//    dmSQL.Query('select SLIP_PRINT,SLIP_PRINTS from SLIP_EMA where STEVILKA_RACUNA = '+IntToStr(StevRac)+
//                 '  and coalesce(PROJEKT_ID,2) = 2 and USPELO = ''DA''', 'dbRecepc');
  if JeStorno then
    dmSQL.Query('select SLIP_PRINT,SLIP_PRINTS from SLIP_EMA '+
                ' where POZICIJA_ID = '+IntToStr(StevRac)+
                  ' and STEVILKA_RACUNA = '+IntToStr(sqlRacuni_placilaRACUN_ID.AsInteger)+
                  ' and coalesce(PROJEKT_ID,2) = 2 and USPELO = ''ST''', 'dbRecepc')
  else
    dmSQL.Query('select SLIP_PRINT,SLIP_PRINTS from SLIP_EMA '+
                ' where POZICIJA_ID = '+IntToStr(StevRac)+
                  ' and STEVILKA_RACUNA = '+IntToStr(sqlRacuni_placilaRACUN_ID.AsInteger)+
                  ' and coalesce(PROJEKT_ID,2) = 2 and USPELO = ''DA''', 'dbRecepc');

  if (not dmSQL.Prazno) then begin
    slip := dmSQL.SQL.FieldByName('SLIP_PRINTS').AsWideString;
    slipLines := TStringList.Create;
    slipLines := ParseSlipPrints(slip);
    e1 := slipLines[0];
    e2 := slipLines[1];
    e3 := slipLines[2];
    e4 := slipLines[3];
    e5 := slipLines[4];
    e6 := slipLines[5];
    e7 := slipLines[6];
    e8 := slipLines[7];
    e9 := slipLines[8];
    slipLines.Free;


//    LTekst := dmSQL.SQL.FieldByName('SLIP_PRINT').AsString;
//    LZacetek := pos('|P',LTekst);
//    DelFirst(LTekst,LZacetek+1);
//    LZacetek := pos('|P',LTekst);
//    DelFirst(LTekst,LZacetek+1);
//    LZacetek := pos('|P',LTekst);
//    DelFirst(LTekst,LZacetek+1);
//    LZacetek := pos('|P',LTekst);
//    e1 := copy(LTekst,1,LZacetek-1);
//    DelFirst(LTekst,LZacetek+1);
//    LZacetek := pos('|P',LTekst);
//    e2 := copy(LTekst,1,LZacetek-1);
//    DelFirst(LTekst,LZacetek+1);
//    LZacetek := pos('|P',LTekst);
//    e3 := copy(LTekst,1,LZacetek-1);
//    DelFirst(LTekst,LZacetek+1);
//    LZacetek := pos('|W',LTekst);
//    DelFirst(LTekst,LZacetek+1);
//    LZacetek := pos('|B',LTekst);
//    e4 := copy(LTekst,1,LZacetek-1);
//    DelFirst(LTekst,LZacetek+1);
//    LZacetek := pos('|P',LTekst);
//    e5 := copy(LTekst,1,LZacetek-1);
//    DelFirst(LTekst,LZacetek+1);
//    LZacetek := pos('|W',LTekst);
//    e6 := copy(LTekst,1,LZacetek-1);
//    DelFirst(LTekst,LZacetek+1);
//    LZacetek := pos('|P',LTekst);
//    e7 := copy(LTekst,1,LZacetek-1);
//    DelFirst(LTekst,LZacetek+1);
//    LZacetek := pos('|P',LTekst);
//    DelFirst(LTekst,LZacetek+1);
//    LZacetek := pos('|P',LTekst);
//    e8 := copy(LTekst,1,LZacetek-1);
//    DelFirst(LTekst,LZacetek+1);
//    e9 := copy(LTekst,1,Length(LTekst)-1);

    Result := true;
  end;
end;

procedure TQRListForm.Child_FiskBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  if FiskalQrKoda_prm then begin
    Child_Fisk.Height := 60;
    QRLabel63.Top := 5;
    QRDBText33.Top := 5;
    QRLabel64.Top := 30;
    QRDBText34.Top := 30;

    if F_CROQRKODA then begin
      Child_Fisk.Height := 100;
      QrFurs2.Height := 100;
      QrFurs2.Width := 100;
      QRLabel63.Caption := 'ZKI';
      QRLabel64.Caption := 'JIR';
    end;


    QRLabel63.Left := 120;
    QRDBText33.Left := 144;
    QRLabel64.Left := 120;
    QRDBText34.Left := 144;

    psQrBarcode1.Enabled := false;

    QrFurs2.Enabled := true;
    if Recepcija_prm='HIT' then
      QrFurs2.Left := 48
    else
      QrFurs2.Left := 12;

  end
  else begin
    Child_Fisk.Height := 40;
    QRLabel63.Top := 2;
    QRDBText33.Top := 2;
    QRLabel64.Top := 2;
    QRDBText34.Top := 2;

    if Recepcija_prm='HIT' then begin
      QRLabel63.Left := 48;
      QRDBText33.Left := QRLabel63.Left + 24;
    end
    else begin
      QRLabel63.Left := 12;
      QRDBText33.Left := 36;
    end;
    QRLabel64.Left := 276;
    QRDBText34.Left := 300;

    QrFurs2.Enabled := false;

    psQrBarcode1.Enabled := true;
    psQrBarcode1.Barcode := '41'+ pripraviFpodatek(dmOdjava.tblRacuniF_PODPIS.AsString, Furs_DS,
                                                   Int(dmOdjava.tblRacuniDATUM_RACUNA.AsDateTime),
                                                   Frac(dmOdjava.tblRacuniDATUM_RACUNA.AsDateTime),
                                                   dmOdjava.tblRacuniZNESEK_RACUNA.AsFloat);
  end;
end;

procedure TQRListForm.Child_GostBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  if not ImeGosta_3.Enabled then
    Child_Gost.Height := 62
  else
    Child_Gost.Height := 105;
end;

procedure TQRListForm.Detail_placilaBeforePrint(Sender: TQRCustomBand;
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
//    QRDBText11.DataField := 'NETO_ZNESEK';
    QRDBText11.Enabled := true;
    QRLabel5.Enabled := true;
    QRLabel5.Caption := FloatToStr(sqlRacuni_placilaPROVIZIJA.AsFloat) + '%';

    P_Provizija := sqlRacuni_placilaPROVIZIJA.AsFloat;
    V_Provizija := sqlRacuni_placilaZNESEK.AsFloat - sqlRacuni_placilaNETO_ZNESEK.AsFloat;
    V_ZNESEK := sqlRacuni_placilaZNESEK.AsFloat;
    V_NETO_ZNESEK := sqlRacuni_placilaNETO_ZNESEK.AsFloat;

  end
  else if (sqlRacuni_placilaZAVEZANEC.AsInteger = 1) AND (sqlRacuni_placilaTIP_PARTNER.AsInteger <> TipKreditor_prm) AND
          (Recepcija_prm <> 'HIT') AND
          (sqlRacuni_placilaZNESEK.AsFloat = sqlRacuni_placilaNETO_ZNESEK.AsFloat) AND
          (sqlRacuni_placilaSTEVILKA.AsString <> '') then begin
    QRDBText11.Enabled := true;
//    QRDBText11.DataField := 'STEVILKA';
    QRLabel5.Enabled := false;
    QRLabel5.Caption := '';
  end
  else begin
    QRDBText11.Enabled := false;
    QRLabel5.Enabled := false;
    QRLabel5.Caption := '';
  end;

  if PlaciloCek_prm <> 0 then begin
    QRDBSifP.Enabled := (sqlRacuni_placilaTIP_PLACILO_ID.AsInteger = PlaciloCek_prm) OR
                        (sqlRacuni_placilaMETODA.AsInteger = 2);
    if sqlRacuni_placilaTIP_PLACILO_ID.AsInteger = PlaciloCek_prm then begin
      QRDBText11.Enabled := true;
      QRLabel5.Enabled := false;
    end;

    QRDBText27.Enabled := sqlRacuni_placilaMETODA.AsInteger in [5,10];
    QRDBTextPartner.Enabled := not (sqlRacuni_placilaMETODA.AsInteger in [5,10]);
  end
  else if ((not AvansKotZePlacano_prm) AND (sqlRacuni_placila['DATUM_UPDATE'] <> null)) then begin
    if Recepcija_prm='HIT' then begin
      QRDBText11.Enabled := false;
      QRDBText27.Enabled := false; //sqlRacuni_placilaMETODA.AsInteger in [2,5,9,10];
      QRDBSifP.Enabled := not (sqlRacuni_placilaMETODA.AsInteger in [2,5,9,10]);
      QRDBTextPartner.Enabled := not (sqlRacuni_placilaMETODA.AsInteger in [2,5,9,10]);
    end
    else if Recepcija_prm='BLED_GHT' then begin
      QRDBText11.Enabled := true;
      QRDBText27.Enabled := (sqlRacuni_placilaMETODA.AsInteger in [2,5,9,10]);
//      QRDBText27.Enabled := false;
      QRDBSifP.Enabled := not (sqlRacuni_placilaMETODA.AsInteger in [2,5,9,10]);
      QRDBTextPartner.Enabled := not (sqlRacuni_placilaMETODA.AsInteger in [2,5,9,10]);
    end
    else begin
      QRDBText11.Enabled := true;
      QRDBText27.Enabled := false;
      QRDBSifP.Enabled := false;
//      QRDBText27.Enabled := sqlRacuni_placilaMETODA.AsInteger in [2,5,9,10];
//      QRDBSifP.Enabled := not (sqlRacuni_placilaMETODA.AsInteger in [2,5,9,10]);
      QRDBTextPartner.Enabled := not (sqlRacuni_placilaMETODA.AsInteger in [2,5,9,10]);
    end;
  end
  else if (sqlRacuni_placila['REZERVACIJA_ID'] <> null) then begin
      QRDBText11.Enabled := sqlRacuni_placila['DATUM_UPDATE'] <> null;
      QRDBText27.Enabled := (sqlRacuni_placilaMETODA.AsInteger in [2,5,9,10]);
//      QRDBText27.Enabled := false;
      QRDBSifP.Enabled := not (sqlRacuni_placilaMETODA.AsInteger in [2,5,9,10]);
      QRDBTextPartner.Enabled := not (sqlRacuni_placilaMETODA.AsInteger in [2,5,9,10]);
  end
  else if Recepcija_prm='ADRIA' then begin
    QRDBText27.Enabled := sqlRacuni_placilaMETODA.AsInteger in [2,5,9,10];
    QRDBSifP.Enabled := false;//not (sqlRacuni_placilaMETODA.AsInteger in [2,5,9,10]);
    QRDBTextPartner.Enabled := not (sqlRacuni_placilaMETODA.AsInteger in [2,5,9,10]);
  end
  else begin
    QRDBText27.Enabled := sqlRacuni_placilaMETODA.AsInteger in [2,5,9,10];
    QRDBSifP.Enabled := not (sqlRacuni_placilaMETODA.AsInteger in [1,2,5,9,10]);
    QRDBTextPartner.Enabled := not (sqlRacuni_placilaMETODA.AsInteger in [1,2,5,9,10]);
  end;

  if TB_prm AND (sqlRacuni_placilaTIP_PLACILO_ID.AsInteger in [PlaciloTB_prm,PlaciloTB21_prm]) AND (sqlRacuni_placilaSTEVILKA.AsString<>'') then begin
    QRDBTextPartner.Enabled := false;
    QRDBText27.Enabled := true;
  end;

  if AvansJeRacun_prm AND AvansniRacunKotPlacilo_prm AND (dmOdjava.tblRacuniVRSTA.AsInteger<>1) AND (sqlRacuni_placilaMETODA.AsInteger in [9]) then begin
//    QRDBTextNazivPlac.AutoSize := true
      QRDBText27.Enabled := false;
      QRDBSifP.Enabled := false;
      QRDBTextPartner.Enabled := false;
      QRDBTextNazivPlac.Width := 360;
  end
  else begin
    QRDBTextNazivPlac.AutoSize := false;
    if (Recepcija_prm = 'CATEZ')OR(Recepcija_prm='DELFIN') then
      QRDBTextNazivPlac.Width := 129
    else
      QRDBTextNazivPlac.Width := 121;
  end;

  if ICE_PrintSlip_prm AND PrintBand AND (sqlRacuni_placilaSTEVILKA_RACUNA_EMA.AsInteger<>0) then begin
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

procedure TQRListForm.QRDBText27Print(sender: TObject; var Value: string);
begin
  if TB_prm AND (sqlRacuni_placilaTIP_PLACILO_ID.AsInteger in [PlaciloTB_prm,PlaciloTB21_prm]) AND (sqlRacuni_placilaSTEVILKA.AsString<>'') then
    exit;

  if sqlRacuni_placila['REZERVACIJA_ID'] <> null then
    Value := '(R: ' + sqlRacuni_placilaREZERVACIJA_ID.AsString + ')';
end;


procedure TQRListForm.QRDBText11Print(sender: TObject; var Value: String);
begin
// Igor 16.05.2013 >> ok
  if (sqlRacuni_placilaTIP_PLACILO_ID.AsInteger = PlaciloCek_prm) OR
     ((not AvansKotZePlacano_prm) AND (sqlRacuni_placila['DATUM_UPDATE'] <> null)) then
// Igor 16.05.2013 <<
    Value := sqlRacuni_placilaDATUM_UPDATE.AsString

  else if (sqlRacuni_placilaZAVEZANEC.AsInteger = 1) AND (sqlRacuni_placilaTIP_PARTNER.AsInteger <> TipKreditor_prm) AND
          (Recepcija_prm <> 'HIT') AND
          (sqlRacuni_placilaZNESEK.AsFloat = sqlRacuni_placilaNETO_ZNESEK.AsFloat) AND
          (sqlRacuni_placilaSTEVILKA.AsString <> '') then
    Value := sqlRacuni_placilaSTEVILKA.AsString;
end;

procedure TQRListForm.QRDBTextBiva_odPrint(sender: TObject;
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

procedure TQRListForm.QRDBTextBiva_doPrint(sender: TObject;
  var Value: string);
begin
  if (Recepcija_prm <> 'HIT') AND (Recepcija_prm <> 'LARIX') then
    {if dmOdjava.tblRacuniRACUN_ZAP.value = 0 then}
      Value := dmOdjava.tblRacuni['DATUM_DO'];

  if (dmOdjava.tblRacuni['DATUM_OD_IZP'] <> null) AND (dmOdjava.tblRacuni['DATUM_DO_IZP'] <> null) then
    Value := DateToStr(dmOdjava.tblRacuniDATUM_DO_IZP.AsDateTime);
end;

procedure TQRListForm.ImeReceptorja_1Print(sender: TObject; var Value: string);
begin
  {Value := dmOdjava.ImeTekoceOsebe;}
  Value := NazivOsebja(dmOdjava.tblRacuni['OSEBA_ID']);
end;

procedure TQRListForm.ImeGosta_1Print(sender: TObject; var Value: string);
var
  Titula : string;
begin
  if ((Recepcija_prm = 'BLED_GHT')OR(Recepcija_prm = 'UNIOR')OR(Recepcija_prm = 'OLIMJE')OR(Recepcija_prm='CATEZ')OR(Recepcija_prm='DELFIN')OR(Recepcija_prm='ADRIA')OR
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

procedure TQRListForm.ImeGosta_2Print(sender: TObject;
  var Value: string);
begin
  {if RacunDZ_prm AND ( (dmOdjava.tblRacuniDAVCNAST.AsString<>'') OR
                       ((dmOdjava.tblRacuniTIP_PLACILO_ID.AsInteger=0) AND (dmOdjava.tblRacuniPARTNER_ID.AsInteger<>0)) ) then}

  if RacunDZ_prm AND (dmOdjava.tblRacuniDAVCNAST.AsString<>'') AND
                     (not ((dmOdjava.tblRacuni['TIP_PLACILO_ID']=1) AND (Recepcija_prm='TERME_MB'))) then
    Value := dmOdjava.tblRacuniNAZIV_PARTNER.AsString
  else
    Value := dmOdjava.ImeGosta_2;
end;

procedure TQRListForm.ImeGosta_3Print(sender: TObject; var Value: String);
begin
  Value := dmOdjava.tblRacuniNASLOV_PARTNER.AsString;
end;

procedure TQRListForm.ImeGosta_4Print(sender: TObject; var Value: String);
begin
  if copy(dmOdjava.tblRacuniDAVCNAST.AsString,1,1) <> '*' then
    Value := Trim(dmOdjava.tblRacuniKRAJ_PARTNER.AsString) + '   - ' + IdSt_str + dmOdjava.tblRacuniDAVCNAST.AsString
  else
    Value := Trim(dmOdjava.tblRacuniKRAJ_PARTNER.AsString);
end;

procedure TQRListForm.sqlRacuni_storitveCalcFields(DataSet: TDataSet);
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
  else if PredponaNazivCenikovRacun_prm AND (sqlRacuni_storitveVRSTA_STORITVE.AsInteger = Bivanje) then begin
    TujiNaziv := TujiNazivCenika(Rac_JEZIK_SK,
                                 sqlRacuni_storitveCENIK_AI.AsInteger,
                                 dmOdjava.tblRacuniOBRAT_ID.AsInteger);
    if TujiNaziv = '' then
      TujiNaziv := NazivCenika_C(sqlRacuni_storitveCENIK_AI.AsInteger);

    sqlRacuni_storitve['NazivStoritve'] := TujiNaziv;
  end
  else
    sqlRacuni_storitve['NazivStoritve'] := '';

  if JezikovnaSkupina_prm AND (Rac_JEZIK_SK>1) then begin
    TujiNaziv := TujiNazivStoritve_Obrat(Rac_JEZIK_SK,
                                         sqlRacuni_storitveVRSTA_STORITVE.AsInteger,
                                         sqlRacuni_storitveSTORITEV_ID.AsInteger,
                                         dmOdjava.tblRacuniOBRAT_ID.AsInteger);
//    TujiNaziv := TujiNazivStoritve(Rac_JEZIK_SK,
//                                   sqlRacuni_storitveVRSTA_STORITVE.AsInteger,
//                                   sqlRacuni_storitveSTORITEV_ID.AsInteger);
    if TujiNaziv <> '' then
      sqlRacuni_storitve['NazivStoritve'] := sqlRacuni_storitve['NazivStoritve'] + TujiNaziv
    else
      sqlRacuni_storitve['NazivStoritve'] := sqlRacuni_storitve['NazivStoritve'] + sqlRacuni_storitveNAZIV.AsString;
  end
  else
    sqlRacuni_storitve['NazivStoritve'] := sqlRacuni_storitve['NazivStoritve'] + sqlRacuni_storitveNAZIV.AsString;

  if (DarilniBonDLL_prm OR (Recepcija_prm='KRKA_ZDR')) AND
    (sqlRacuni_storitveVRSTA_STORITVE.AsInteger = dodatne) AND
    ((sqlRacuni_storitveSTORITEV_ID.AsInteger=StorId_BonDZ_prm) OR
     (sqlRacuni_storitveSTORITEV_ID.AsInteger=StorId_BonDNZ_prm) OR
     (sqlRacuni_storitveSTORITEV_ID.AsInteger=StorId_BonWEB_prm)) then begin
    sqlRacuni_storitve['NazivStoritve'] := sqlRacuni_storitve['NazivStoritve'] +
                                         ' - ' + sqlRacuni_storitveBON_ID.AsString;
    if DarilniBonBrezDLL_prm and DBonVarnostnaKoda_prm then
      sqlRacuni_storitve['NazivStoritve'] := sqlRacuni_storitve['NazivStoritve'] +
                                           ' - ' + BonV_Koda(sqlRacuni_storitveBON_ID.AsInteger);

  end
  else if
    (sqlRacuni_storitveVRSTA_STORITVE.AsInteger = dodatne) AND
    ((sqlRacuni_storitveSTORITEV_ID.AsInteger=StorId_NonShow_prm) OR
     (sqlRacuni_storitveSTORITEV_ID.AsInteger=StorId_Akontac_prm)) then begin
    sqlRacuni_storitve['NazivStoritve'] := sqlRacuni_storitve['NazivStoritve'] +
                                         ' - ' + sqlRacuni_storitveBON_ID.AsString;
  end;

  sqlRacuni_storitve['ProcentDavka'] := FloatToStr(sqlRacuni_storitveDAVEK_PROC.AsFloat)+'%';

  if AvansJeRacun_prm AND (sqlRacuni_storitveVRSTA_STORITVE.AsInteger = Akontac) then begin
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

procedure TQRListForm.sqlRacuni_placilaCalcFields(DataSet: TDataSet);
var
  TujiNaziv : string;
begin
  if JezikovnaSkupina_prm AND (Rac_JEZIK_SK>1) then begin
    TujiNaziv := TujiNazivStoritve(Rac_JEZIK_SK, Placila,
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

procedure TQRListForm.sqlRacuni_tarifeCalcFields(DataSet: TDataSet);
var
  TujiNaziv : string;
  Bruto : Double;
begin
  sqlRacuni_tarifeBRUTO.AsCurrency := Roundto(sqlRacuni_tarifeBRUTO.AsCurrency, -2);
//  sqlRacuni_tarifeBRUTO.AsFloat := Round(sqlRacuni_tarifeBRUTO.AsFloat*100)/100;

  sqlRacuni_tarife['Neto'] := sqlRacuni_tarifeBRUTO.AsFloat /
                             (100 + sqlRacuni_tarifeDAVEK_PROC.AsFloat) * 100;
  sqlRacuni_tarife['Davek'] := sqlRacuni_tarifeBRUTO.AsFloat - sqlRacuni_tarifeNeto.AsFloat;

  if JezikovnaSkupina_prm AND (Rac_JEZIK_SK>1) then begin
    TujiNaziv := TujiNazivStoritve(Rac_JEZIK_SK, Tarife,
                                   sqlRacuni_tarifeTARIFA_ID.AsInteger);
    if TujiNaziv <> '' then
      sqlRacuni_tarife['NazivTarife'] := TujiNaziv
    else
      sqlRacuni_tarife['NazivTarife'] := sqlRacuni_tarifeNAZIV.AsString;
  end
  else
    sqlRacuni_tarife['NazivTarife'] := sqlRacuni_tarifeNAZIV.AsString;
end;

procedure TQRListForm.sqlRacuni_taksaCalcFields(DataSet: TDataSet);
var
  TujiNaziv : string;
begin
  sqlRacuni_taksa['ZnesekStoritve'] := sqlRacuni_taksaZNESEK.AsFloat;

  if sqlRacuni_taksaKOLICINA.AsFloat<>0 then
    sqlRacuni_taksa['CenaStoritve'] := sqlRacuni_taksaZNESEK.AsFloat /
                                       sqlRacuni_taksaKOLICINA.AsFloat
  else
    sqlRacuni_taksa['CenaStoritve'] := 0;

  if JezikovnaSkupina_prm AND (Rac_JEZIK_SK>1) then begin
    TujiNaziv := TujiNazivStoritve(Rac_JEZIK_SK,
                                   sqlRacuni_taksaVRSTA_STORITVE.AsInteger,
                                   sqlRacuni_taksaSTORITEV_ID.AsInteger);
    if TujiNaziv <> '' then
      sqlRacuni_taksa['NazivStoritve'] := TujiNaziv
    else
      sqlRacuni_taksa['NazivStoritve'] := sqlRacuni_taksaNAZIV_S.AsString;
  end
  else
    sqlRacuni_taksa['NazivStoritve'] := sqlRacuni_taksaNAZIV_S.AsString;

  if JezikovnaSkupina_prm AND (Rac_JEZIK_SK>1) then begin
    TujiNaziv := TujiNazivStoritve(Rac_JEZIK_SK, Tarife,
                                   sqlRacuni_taksaTARIFA_ID.AsInteger);
    if TujiNaziv <> '' then
      sqlRacuni_taksa['NazivTarife'] := TujiNaziv
    else
      sqlRacuni_taksa['NazivTarife'] := sqlRacuni_taksaNAZIV_T.AsString;
  end
  else
    sqlRacuni_taksa['NazivTarife'] := sqlRacuni_taksaNAZIV_T.AsString;
end;



procedure TQRListForm.QuickReportNeedData(Sender: TObject;
  var MoreData: Boolean);
begin
  MoreData := FPrvic;
  FPrvic := False;
end;


procedure TQRListForm.Detail_tarifeBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  PrintBand := DDV_prm;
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

procedure TQRListForm.QRDBText3Print(sender: TObject; var Value: String);
begin
  if ChildBand3.Enabled then
    Value := FloatToStr(sqlRacuni_tarifeDAVEK_PROC.AsFloat - Proc_Razbiti)
  else if PP_prm AND (Proc_Razbiti<>0) then
    Value := FloatToStr(sqlRacuni_tarifeDAVEK_PROC.AsFloat - Proc_Razbiti) + '% + ' +
             FloatToStr(Proc_Razbiti);
end;

procedure TQRListForm.QRDBText44Print(sender: TObject; var Value: string);
begin
  Value := value;
end;

procedure TQRListForm.QRDBText4Print(sender: TObject; var Value: String);
begin
  if ChildBand3.Enabled then
    Value := FormatFloat('##,###,##0.00', sqlRacuni_tarifeNETO.AsFloat - Neto_Razbiti);
end;

procedure TQRListForm.QRDBText5Print(sender: TObject; var Value: String);
begin
  if ChildBand3.Enabled OR (PP_prm AND (Proc_Razbiti<>0)) then
    Value := FormatFloat('##,###,##0.00', sqlRacuni_tarifeDAVEK.AsFloat - PDV_Razbiti);
end;

procedure TQRListForm.QRDBText6Print(sender: TObject; var Value: String);
begin
  if ChildBand3.Enabled then
    Value := FormatFloat('##,###,##0.00', sqlRacuni_tarifeBRUTO.AsFloat - Bruto_Razbiti);
end;

procedure TQRListForm.QRLabel36Print(sender: TObject; var Value: String);
begin
  Value := Naziv_Razbiti;
end;

procedure TQRListForm.QRLabel37Print(sender: TObject; var Value: String);
begin
  Value := FloatToStr(Proc_Razbiti);
end;

procedure TQRListForm.QRLabel39Print(sender: TObject; var Value: String);
begin
  Value := FormatFloat('##,###,##0.00', Neto_Razbiti);
end;

procedure TQRListForm.QRLabel40Print(sender: TObject; var Value: String);
begin
  if PDV_Razbiti <> 0 then
    Value := FormatFloat('##,###,##0.00', PDV_Razbiti)
  else
    Value := '';
end;

procedure TQRListForm.QRLabel41Print(sender: TObject; var Value: String);
begin
  Value := FormatFloat('##,###,##0.00', Bruto_Razbiti);
end;

procedure TQRListForm.QRLabel52Print(sender: TObject; var Value: String);
begin
  if PDVsum_Razbiti <> 0 then
    Value := FormatFloat('##,###,##0.00', PDVsum_Razbiti)
  else
    Value := '';
end;

procedure TQRListForm.QRExpr2Print(sender: TObject; var Value: String);
begin
  if PDVsum_Razbiti <> 0 then
    Value := FormatFloat('##,###,##0.00', QRExpr2.Value.dblResult - PDVsum_Razbiti);
end;


procedure TQRListForm.QRDBText16Print(sender: TObject; var Value: String);
begin
  Value := DateToStr(Int(dmOdjava.tblRacuniDATUM_RACUNA.Value) + dmOdjava.tblRacuniROK_PLACILA.AsInteger {8});
end;

procedure TQRListForm.Glava_faktBeforePrint(Sender: TQRCustomBand;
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
          if copy(dmSQL.SQL.FieldByName('DAVCNAST').AsString,1,1) <> '*' then
            Partner_5.Caption := IdSt_str + dmSQL.SQL.FieldByName('DAVCNAST').AsString
          else
            Partner_5.Caption := '';
        end
        else begin
          Partner_4.Font.Style := [];
          if copy(dmSQL.SQL.FieldByName('DAVCNAST').AsString,1,1) <> '*' then
            Partner_4.Caption := IdSt_str + dmSQL.SQL.FieldByName('DAVCNAST').AsString
          else
            Partner_4.Caption := '';
        end;
      end

      else begin
        MemoNazivPartner.Lines.Text := tblRacuniNAZIV_PARTNER.AsString;
        Partner_2.Caption := tblRacuniNASLOV_PARTNER.AsString;
        Partner_3.Caption := tblRacuniKRAJ_PARTNER.AsString;
        if copy(tblRacuniDAVCNAST.AsString,1,1) <> '*' then
          Partner_4.Caption := IdSt_str + tblRacuniDAVCNAST.AsString
        else
          Partner_4.Caption := '';
      end;

    except
    end;

    if (NarocilnicaUJP_prm <> 0) AND (sqlRacuni_placilaTIP_PLACILO_ID.AsInteger=NarocilnicaUJP_prm) then begin
      QRLabel3.Caption := 'DOBAVNICA';
      QRLabel3.Font.Size := 12;
    end
    else begin
      QRLabel3.Caption := 'RAÈUN';
      QRLabel3.Font.Size := 14;
    end;
  end;
end;

procedure TQRListForm.StevRacunaFPrint(sender: TObject; var Value: String);
begin
  if Dokument_id_prm AND (Recepcija_prm='TERME_MB') then begin
    if FiskalSI_prm then
      Value :=       IntToStr(dmOdjava.tblRacuniF_POSLOVNI_PROSTOR_ID.AsInteger) +
               '-' + IntToStr(dmOdjava.tblRacuniF_POS_ID.AsInteger) +
               '-' + dmOdjava.tblRacuniDOKUMENT_ID.AsString
    else begin
      Value := dmOdjava.tblRacuniDOKUMENT_ID.AsString +  ' - ' +
               IntToStr(dmOdjava.tblRacuniRACUN_ID.AsInteger);

      if dmOdjava.tblRacuniRACUN_ZAP.value <> 0 then
        Value := Value + '/ ' + IntToStr(dmOdjava.tblRacuniRACUN_ZAP.AsInteger);
    end;
  end
  else if Dokument_id_prm then begin
    Value := {IntToStr(dmOdjava.tblRacuniOBRAT_ID.AsInteger) +  '/' +}
             dmOdjava.tblRacuniDOKUMENT_ID.AsString;
  end
  else begin
    Value := IntToStr(dmOdjava.tblRacuniOBRAT_ID.AsInteger) +  '/' +
             IntToStr(dmOdjava.tblRacuniRACUN_ID.AsInteger);

    if dmOdjava.tblRacuniRACUN_ZAP.value <> 0 then
      Value := Value + '/ ' + IntToStr(dmOdjava.tblRacuniRACUN_ZAP.AsInteger);
  end;

  if FiskalDLL_prm AND FiskalSI_prm AND (not dmOdjava.InfoRacun) then
    try
      dmSQL.Query('select STKOPIJ from RACUNI '+
                   ' where RACUN_ID='+IntToStr(dmOdjava.tblRacuniRACUN_ID.AsInteger)+
                     ' and RACUN_ZAP='+IntToStr(dmOdjava.tblRacuniRACUN_ZAP.AsInteger), 'dbRecepc');
      if not dmSQL.SQL.Eof AND (dmSQL.SQL.FieldByName('STKOPIJ').Value <> null) then
        Value := Value + ' kopija ' +IntToStr(dmSQL.SQL.FieldByName('STKOPIJ').AsInteger + 1);

    except
    end;

end;

procedure TQRListForm.QRDBText35Print(sender: TObject; var Value: string);
begin
  if Dokument_id_prm AND (Recepcija_prm='TERME_MB') AND FiskalSI_prm then begin
    Value := IntToStr(dmOdjava.tblRacuniRACUN_ID.AsInteger);

    if dmOdjava.tblRacuniRACUN_ZAP.value <> 0 then
      Value := Value + '/ ' + IntToStr(dmOdjava.tblRacuniRACUN_ZAP.AsInteger);
  end
  else
    Value := '';
end;



procedure TQRListForm.QRDBText12Print(sender: TObject; var Value: String);
begin
  {Value := Value +  '/' + IntToStr(dmOdjava.tblRacuniPARTNER_ID.AsInteger);}
  if Dokument_id_prm AND (Recepcija_prm='TERME_MB') then
    Value := IntToStr((dmOdjava.tblRacuniRACUN_ID.AsInteger * 100) + dmOdjava.tblRacuniRACUN_ZAP.AsInteger) +
             '-' + IntToStr(dmOdjava.tblRacuniPARTNER_ID.AsInteger)
  else if Dokument_id_prm then
    Value := Copy(dmOdjava.tblRacuniDOKUMENT_ID.AsString,2,Length(dmOdjava.tblRacuniDOKUMENT_ID.AsString)) +
             '-' + IntToStr(dmOdjava.tblRacuniPARTNER_ID.AsInteger)
  else
    Value := IntToStr((dmOdjava.tblRacuniRACUN_ID.AsInteger * 100) + dmOdjava.tblRacuniRACUN_ZAP.AsInteger) +
             '-' + IntToStr(dmOdjava.tblRacuniPARTNER_ID.AsInteger);
end;

procedure TQRListForm.QRDBTextKolicinaPrint(sender: TObject;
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

procedure TQRListForm.Detail_storitveBeforePrint(Sender: TQRCustomBand;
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
    ChildBand1.Enabled := true;
  end
  else begin
    QRDBTextProcent.Enabled := true;
    QRDBTextKolicina.Enabled := true;
    QRDBTextCena.Enabled := true;
    QRDBTextZnesek.Enabled := true;
    ChildBand1.Enabled := false;

    if ((Recepcija_prm='HIT') AND (sqlRacuni_storitveVRSTA_STORITVE.AsInteger >= 5) AND (sqlRacuni_storitveSTORITEV_ID.AsInteger <> SifraPTT_prm)) OR
       ((sqlRacuni_storitveVRSTA_STORITVE.AsInteger>=5) AND (sqlRacuni_storitveVRSTA_STORITVE.AsInteger<>8) AND SkrijCenoDS_Racun_prm) OR
       ((Recepcija_prm='UNIOR') AND (sqlRacuni_storitveVRSTA_STORITVE.AsInteger in [7,8]) AND SkrijCenoGIS_Racun_prm) OR
       ((sqlRacuni_storitveVRSTA_STORITVE.AsInteger =8) AND SkrijCenoGIS_Racun_prm) then
    {if ((Recepcija_prm='BLED_GHT') AND (sqlRacuni_storitveVRSTA_STORITVE.AsInteger >= 5)) OR
       ((Recepcija_prm='HIT')      AND (sqlRacuni_storitveVRSTA_STORITVE.AsInteger >= 5) AND ((sqlRacuni_storitveSTORITEV_ID.AsInteger <> SifraPTT_prm))) OR
       ((sqlRacuni_storitveVRSTA_STORITVE.AsInteger = 8)) then}
      QRDBTextCena.Enabled := false
    else
      QRDBTextCena.Enabled := true;

    if (sqlRacuni_storitveVRSTA_STORITVE.AsInteger =8) AND SkrijKolicGIS_Racun_prm then
      QRDBTextKolicina.Enabled := false
    else
      QRDBTextKolicina.Enabled := true;

    if RazbijZDR_Paket_prm AND (sqlRacuni_storitveVRSTA_STORITVE.AsInteger>=5) AND (sqlRacuni_storitveSTS_AKT.AsInteger=1) then begin
      QRDBTextCena.Enabled := false;
      QRDBTextKolicina.Enabled := false;
    end;

    if AnalitRacun_prm AND (Recepcija_prm='BLED_GHT') then begin
      if sqlRacuni_storitveVRSTA_STORITVE.AsInteger = 8 then begin
        QRDBTextDatum.Enabled := true;
        QRDBTextStoritev.Width := 200;
      end
      else begin
        QRDBTextDatum.Enabled := false;
        QRDBTextStoritev.Width := 218;
      end;
    end;

    if (Recepcija_prm='PALACE') then begin
      if dmOdjava.AutoInfoRacun AND (sqlRacuni_storitveVRSTA_STORITVE.AsInteger in [7,8,12]) AND (sqlRacuni_storitveVEZA_ID.AsFloat<>0) then begin
        QRDBTextDatum.Enabled := true;
        QRDBTextStoritev.Width := 200;
        QRDBTextKolicina.Font.Size := 8;
        QRDBTextCena.Enabled := false
      end
      else begin
        QRDBTextDatum.Enabled := false;
        QRDBTextStoritev.Width := 218;
        QRDBTextKolicina.Font.Size := 10;
      end;
    end;
  end;

  if NultaPostavka_prm then begin
    if ( ( (Recepcija_prm='OLIMJE') OR (Recepcija_prm='BLED_GHT') OR (Recepcija_prm='HIT') OR (Recepcija_prm='CATEZ')) AND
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

  if (sqlRacuni_storitveVRSTA_STORITVE.AsInteger=5) and (sqlRacuni_storitveSTORITEV_ID.AsInteger=SifraIzravnavaDDV_prm) then
    PrintBand := false;

  if (not DDV_prm) OR SkrijPaket_prm then
    QRDBTextProcent.Enabled := false;
end;

procedure TQRListForm.ProcPop_1Print(sender: TObject; var Value: String);
begin
  if Pr_Pop_1<>0 then
    Value := FloatToStr(ABS(Pr_Pop_1)) + '%';
end;

procedure TQRListForm.ProcPop_2Print(sender: TObject; var Value: String);
begin
  if Pr_Pop_2<>0 then
    Value := FloatToStr(ABS(Pr_Pop_2)) + '%';
end;

procedure TQRListForm.ProcPop_3Print(sender: TObject; var Value: String);
begin
  if Pr_Pop_3<>0 then
    Value := FloatToStr(ABS(Pr_Pop_3)) + '%';
end;

procedure TQRListForm.ProcPop_4Print(sender: TObject; var Value: String);
begin
  if Pr_Pop_4<>0 then
    Value := FloatToStr(ABS(Pr_Pop_4)) + '%';
end;

procedure TQRListForm.ChildBand1BeforePrint(Sender: TQRCustomBand;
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

procedure TQRListForm.lblImeHotelaPrint(sender: TObject;
  var Value: String);
var
  Naz_rac,Naz_rez : wideString;
begin
  PodajTujeNaziveStoritve(RecpGlob.FirmaObrat,Rac_JEZIK_SK, 94, dmOdjava.tblRacuniOBRAT_ID.AsInteger, Naz_rac,Naz_rez);

  if Naz_rac<>'' then
    Value := Naz_rac
  else
    Value := NazivObrata(dmOdjava.tblRacuniOBRAT_ID.AsInteger);
end;

procedure TQRListForm.OpisCPTPrint(sender: TObject; var Value: String);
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

procedure TQRListForm.ZnesekCPTPrint(sender: TObject; var Value: String);
var
  CPT_valuta : string;
begin
  with dmOdjava do
//    if (SifraHIT_Tocke_prm<>0) AND IzpisiHIT_Tocke then
//      Value   := OznakaValute + ' ' +
//                   Trim(FormatFloat('##,###,##0.00', (tblRacuniSkupajStoritve.AsFloat) * Tecaj))
//      Value   := Trim(FormatFloat('##,###,##0', Int(tblRacuniSkupajStoritve.AsFloat * Tecaj))) + ' ' + OznakaValute
//      Value   := Trim(FormatFloat('##,###,##0', Int(DiskontiravaVrednost * Tecaj))) + ' ' + OznakaValute
//      Value   := OpisHIT_Tock_prm + ' ' + Trim(FormatFloat('##,###,##0', Int(DiskontiravaVrednost * Tecaj)))
//
//    else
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

procedure TQRListForm.QRLabel42Print(sender: TObject; var Value: String);
begin
  Value := KrajIzdaje_prm;
end;

procedure TQRListForm.Klavzula1Print(sender: TObject; var Value: String);
begin
  Value := Klavzula1_prm;
end;

procedure TQRListForm.Klavzula2Print(sender: TObject; var Value: String);
begin
  Value := Klavzula2_prm;
end;

procedure TQRListForm.QRLabel55Print(sender: TObject; var Value: String);
var
  S1,S2,S3 : string;
  OK,JeNeto : boolean;
  Vr_prov : Double;
  Val_prov : string;
begin
  if (Recepcija_prm='HIT') OR SAVA_Tocka_prm then Exit;

  if (P_Provizija <> 0) AND (V_Provizija <> 0)  then begin

// Igor 27.08.2013 >>
    if NetoProvizija_prm then begin
      JeNeto := ABS( (V_ZNESEK - (V_ZNESEK / 100 * P_Provizija)) - V_NETO_ZNESEK) > 0.02;

      try
        dmSQL.Query(KonvertSQL.Prevedi_SQL(
         'select RACUN_STORITVE.RACUN_ID, RACUN_STORITVE.RACUN_ZAP, '+
               ' sum( (RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT)-RACUN_STORITVE.VREDNOST_POPUSTA ) as Bruto, '+
               ' sum(((RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT)-RACUN_STORITVE.VREDNOST_POPUSTA) / (100 + RACUN_STORITVE.DAVEK_PROC) * 100) as NETO, '+
               ' sum(case when nvl(STORITEV.NI_PROVIZIJA,0) = 1 then 0 '+
               '          when RACUN_STORITVE.VRSTA_STORITVE = 4 then 0 '+
               '          else (RACUN_STORITVE.KOLICINA*(RACUN_STORITVE.CENA_SIT-RACUN_STORITVE.CENA_TAKSE))-RACUN_STORITVE.VREDNOST_POPUSTA end) as NETO_BRUTO, '+
               ' sum(case when nvl(STORITEV.NI_PROVIZIJA,0) = 1 then 0 '+
               '	        when RACUN_STORITVE.VRSTA_STORITVE = 4 then 0 '+
               '          else ((RACUN_STORITVE.KOLICINA*(RACUN_STORITVE.CENA_SIT-RACUN_STORITVE.CENA_TAKSE))-RACUN_STORITVE.VREDNOST_POPUSTA) / (100 + RACUN_STORITVE.DAVEK_PROC) * 100 end) as NETO_NETO '+
         ' from RACUN_STORITVE,STORITEV '+
         ' where RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE '+
         '  and RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID '+
         '  and RACUN_STORITVE.RACUN_ID='+IntToStr(dmOdjava.tblRacuniRACUN_ID.AsInteger)+
         '  and RACUN_STORITVE.RACUN_ZAP='+IntToStr(dmOdjava.tblRacuniRACUN_ZAP.AsInteger)+
         'group by RACUN_STORITVE.RACUN_ID, RACUN_STORITVE.RACUN_ZAP'), 'dbRecepc');

        if not dmSQL.SQL.Eof then
          if JeNeto then
            V_Provizija := dmSQL.SQL.FieldByName('NETO_NETO').AsFloat / 100 * P_Provizija
          else
            V_Provizija := dmSQL.SQL.FieldByName('NETO').AsFloat / 100 * P_Provizija;
      except
      end;
    end;
// Igor 27.08.2013 <<

    S1 := PostaviTUJI(Rac_JEZIK_SK, 35, OK);
    if not OK then S1 := 'Provizija';

    if NetoProvizija_prm then
      S2 := PostaviTUJI(Rac_JEZIK_SK, 50, OK)
    else
      S2 := PostaviTUJI(Rac_JEZIK_SK, 36, OK);
    if not OK then S2 := 'DDV vkjuèen.';

    S3 := PostaviTUJI(Rac_JEZIK_SK, 37, OK);
    if not OK then S3 := 'Prièakujemo vaš raèun.';

    if dmOdjava.DeviznaCena then begin
      if EuroAktiven_prm then   { euro - teèajnica }
        Vr_prov := V_Provizija * dmOdjava.Tecaj
      else
        Vr_prov := V_Provizija / dmOdjava.Tecaj;

      Val_prov := dmOdjava.OznakaValute;
    end
    else begin
      Vr_prov := V_Provizija;
      Val_prov := SIT_str;
    end;


    Value := S1 + ' ' + FloatToStr(P_Provizija) + '% = ' +
                        FormatFloat('##,###,##0.00', Vr_prov) + ' ' + Val_prov + '. ' +
             S2 + ' ' +
             S3;
  end
  else
    Value := '';
end;

procedure TQRListForm.QRLabel74Print(sender: TObject; var Value: string);
begin
  Value := Value + ' ' + sqlBallyPlacKKST_KARTICE.AsString;
end;

procedure TQRListForm.QRLabel76Print(sender: TObject; var Value: string);
begin
  Value := Value + ' ' + sqlBallyPlacKKST_TOCK.AsString;
end;

procedure TQRListForm.QRLabel77Print(sender: TObject; var Value: string);
begin
  Value := Value + ' ' + FormatFloat('##,###,##0.00', sqlBallyPlacKKZNESEK.AsFloat);
end;

procedure TQRListForm.QRLabel75Print(sender: TObject; var Value: string);
begin
  Value := Value + ' ' + dmOdjava.tblRacuniCRM_ID.AsString;
end;

procedure TQRListForm.QRLabel78Print(sender: TObject; var Value: string);
begin
  Value := Value + ' ' + dmOdjava.tblRacuniCMP_TOCKE.AsString;
end;

procedure TQRListForm.QRDBTextDAT_RACPrint(sender: TObject;
  var Value: String);
begin
  if Recepcija_prm = 'OLIMJE' then // DIANA
    Value := FormatDateTime('dd.mm.yyyy', dmOdjava.tblRacuniDATUM_RACUNA.AsDateTime);
end;

procedure TQRListForm.QRDBText25Print(sender: TObject; var Value: String);
begin
  if FiskalDLL_prm then begin

    if FiskalSI_prm then
      Value :=       IntToStr(dmOdjava.tblRacuniF_POSLOVNI_PROSTOR_ID.AsInteger) +
               '-' + IntToStr(dmOdjava.tblRacuniF_POS_ID.AsInteger) +
               '-' + StrFunc.Replace(Value, 'A', '', False)
    else if (dmOdjava.tblRacuni['TIP_PLACILO_ID']=0) AND (dmOdjava.tblRacuniFISKALIZACIJA.AsInteger=1) then
      Value :=       Value +
               '/' + IntToStr(dmOdjava.tblRacuniF_POSLOVNI_PROSTOR_ID.AsInteger) +
               '/' + IntToStr(dmOdjava.tblRacuniF_POS_ID.AsInteger);
  end;


  if FiskalDLL_prm AND FiskalSI_prm AND (not dmOdjava.InfoRacun) then
    try
      dmSQL.Query('select STKOPIJ from RACUNI '+
                   ' where RACUN_ID='+IntToStr(dmOdjava.tblRacuniRACUN_ID.AsInteger)+
                     ' and RACUN_ZAP='+IntToStr(dmOdjava.tblRacuniRACUN_ZAP.AsInteger), 'dbRecepc');
      if not dmSQL.SQL.Eof AND (dmSQL.SQL.FieldByName('STKOPIJ').Value <> null) then
        Value := Value + ' kopija ' +IntToStr(dmSQL.SQL.FieldByName('STKOPIJ').AsInteger + 1);

    except
    end;
end;

// Event za gumb za pošiljanje po mailu
procedure TQRListForm.btEmailClick(Sender: TObject);
begin
  // Ker že imamo predogled vidimo samo gumb Pošlji na mail
  KliciFormoEmail(0);
end;

//pTipPrikaza 0 = Samo gumb Email, 1 = Samo gumb Tiskaj, 2 = Gumba Tiskaj in Email
procedure TQRListForm.KliciFormoEmail (pTipPrikaza: Byte);
var
  teloMaila: WideString;
  posiljateljEmail: string;
  posiljateljNaziv: string;
  zadeva: string;
  racNr: Integer;
  racZap: Integer;
  js: Integer;
  jsDesc:string;
  emailPredlogaID: Integer;
begin
  if frmReportToEmail = nil then
    Application.CreateForm(TfrmReportToEmail, frmReportToEmail);
  // Dodamo prejemnike na seznam
  frmReportToEmail.PocistiPrejemnike;
  dmSQL.Query('SELECT EMAIL FROM GOST WHERE GOST_ID =' + IntToStr(dmOdjava.tblRacuniGOST_ID.AsInteger), 'dbRecepc');
  // Oseba na raèunu
  if (not dmSQL.SQL.Eof) and (dmSQL.SQL.FieldByName('EMAIL').AsString <> '') then
  begin
    frmReportToEmail.DodajPrejemnika(dmSQL.SQL.FieldByName('EMAIL').AsString);
  end else
  begin
    // Drugaèe pa mail iz rezervacije
    dmSQL.Query('SELECT EMAIL FROM REZERVACIJA R  ' +
                'INNER JOIN PRIJAVA P ON P.REZERVACIJA_ID = R.REZERVACIJA_ID ' +
                'INNER JOIN RACUNI A ON A.PRIJAVA_ID = P.PRIJAVA_ID ' +
                'WHERE A.RACUN_ID =  ' + IntToStr(dmOdjava.tblRacuniRACUN_ID.AsInteger), 'dbRecepc');
    if (not dmSQL.SQL.Eof) and (dmSQL.SQL.FieldByName('EMAIL').AsString <> '') then
    begin
      frmReportToEmail.DodajPrejemnika(dmSQL.SQL.FieldByName('EMAIL').AsString);
    end;
  end;

  //Poišèemo vsebino maila in zadevo
  emailPredlogaID := 0;
  js := dmOdjava.tblRacuniJEZIK_SK.AsInteger;
  //dmSQL.Query('SELECT REZERV_DOK_PREDLOGA_AI, VSEBINA, SUBJECT VSEBINA, SUBJECT FROM REZERV_DOK_PREDLOGA WHERE VRSTA_PREDLOGE = 2 AND TIP = 6 AND COALESCE(V_UPORABI, 0) <> 2 AND JEZIKOVNA_SKUPINA = ' + IntToStr(js), 'dbRecepc');
  dmSQL.Query('SELECT P.REZERV_DOK_PREDLOGA_AI, P.VSEBINA, P.SUBJECT ' +
              'FROM REZERV_DOK_PREDLOGA P ' +
              'INNER JOIN REZERV_DOK_PREDLOGA_OBR O ON P.REZERV_DOK_PREDLOGA_AI = O.REZERV_DOK_PREDLOGA_AI '+
              'WHERE P.VRSTA_PREDLOGE = 2 AND TIP = 6 AND COALESCE(P.V_UPORABI, 0) <> 2 AND JEZIKOVNA_SKUPINA = ' + IntToStr(js) + ' AND O.OBRAT_ID = ' + dmOdjava.tblRacuniOBRAT_ID.AsString, 'dbRecepc');
  if (not dmSQL.SQL.Eof) then
  begin
    teloMaila := dmSQL.SQL.FieldByName('VSEBINA').AsWideString;
    zadeva := dmSQL.SQL.FieldByName('SUBJECT').AsString;
    emailPredlogaID := dmSQL.SQL.FieldByName('REZERV_DOK_PREDLOGA_AI').AsInteger;
  end else
  begin
    //dmSQL.Query('SELECT REZERV_DOK_PREDLOGA_AI, VSEBINA, SUBJECT VSEBINA, SUBJECT FROM REZERV_DOK_PREDLOGA WHERE VRSTA_PREDLOGE = 2 AND TIP = 6 AND COALESCE(V_UPORABI, 0) <> 2 AND JEZIKOVNA_SKUPINA = 0', 'dbRecepc');
      dmSQL.Query('SELECT P.REZERV_DOK_PREDLOGA_AI, P.VSEBINA, P.SUBJECT ' +
                  'FROM REZERV_DOK_PREDLOGA P ' +
                  'INNER JOIN REZERV_DOK_PREDLOGA_OBR O ON P.REZERV_DOK_PREDLOGA_AI = O.REZERV_DOK_PREDLOGA_AI '+
                  'WHERE P.VRSTA_PREDLOGE = 2 AND TIP = 6 AND COALESCE(P.V_UPORABI, 0) <> 2 AND JEZIKOVNA_SKUPINA = 0 AND O.OBRAT_ID = ' + dmOdjava.tblRacuniOBRAT_ID.AsString, 'dbRecepc');
    if (not dmSQL.SQL.Eof) then
    begin
      teloMaila := dmSQL.SQL.FieldByName('VSEBINA').AsWideString;
      zadeva := dmSQL.SQL.FieldByName('SUBJECT').AsString;
      emailPredlogaID := dmSQL.SQL.FieldByName('REZERV_DOK_PREDLOGA_AI').AsInteger;
    end;
  end;
  if zadeva = '' then zadeva := 'Raèun';

  // Poišèemo pošiljatelja
  dmRezervDokumenti.PripraviEmailNaslove(emailPredlogaID);
  posiljateljEmail := '';
  posiljateljNaziv := '';
  dmRezervDokumenti.VrniPosiljateljEmail(posiljateljEmail, posiljateljNaziv);
  // Èe pošiljatelja ne najde (ne obstaja predloga ga vzemi iz uporabnika)
  if posiljateljEmail = '' then
  begin
    dmSQL.Query('SELECT EMAIL FROM OSEBJE WHERE OSEBA_ID = ' + IntToStr(dmOdjava.TekocaOseba), 'dbRecepc');
    if (not dmSQL.SQL.Eof) then
      posiljateljEmail := dmSQL.SQL.FieldByName('EMAIL').AsString;
  end;

  dmSQL.Query('SELECT ISO_639_1 FROM JEZIKOVNA_SKUPINA WHERE JEZIKOVNA_SKUPINA = ' + IntToStr(js), 'dbRecepc');
  if (not dmSQL.SQL.Eof)
    then jsDesc := dmSQL.SQL.FieldByName('ISO_639_1').AsString
    else jsDesc := 'sl';

  // Nastavimo podatke za Report
  // Raèun že imamo
  racNr := dmOdjava.tblRacuniRACUN_ID.AsInteger;
  racZap := dmOdjava.tblRacuniRACUN_ZAP.AsInteger;
  // Priredimo report
  frmReportToEmail.ReportToSend := QuickReport;
  frmReportToEmail.PosiljateljEmail := posiljateljEmail;
  frmReportToEmail.PosiljateljNaziv := posiljateljNaziv;
  frmReportToEmail.Zadeva := zadeva + ' ' + IntToStr(racNr) + '/' + IntToStr(racZap);
  frmReportToEmail.TeloMaila := teloMaila;
//  frmReportToEmail.NazivDokumenta := zadeva +  '_' + IntToStr(racNr) + '_' + IntToStr(racZap) + '.pdf';
  frmReportToEmail.TipPrikaza := pTipPrikaza;

  // Parametri za pridobivanje PDF raèun apreko web servisa
  if Racun_preko_webservisa_prm  then
  begin
    frmReportToEmail.Param1 := 'ROS_H_1=' + IntToStr(racNr) + '*I*RACUN_ID|' + IntToStr(racZap) + '*I*RACUN_ZAP|0R1001033*S*OPT|' + jsDesc + '*S*JS';
    frmReportToEmail.Param2 := Racun_preko_webservisa_oblika_prm;
    frmReportToEmail.NazivDokumenta := zadeva +  '_' + IntToStr(racNr) + '_' + IntToStr(racZap) + '.' + frmReportToEmail.Param2;
  end else
  begin
    frmReportToEmail.Param1 := '';
    frmReportToEmail.Param2 := '';
    frmReportToEmail.NazivDokumenta := zadeva +  '_' + IntToStr(racNr) + '_' + IntToStr(racZap) + '.pdf';
  end;

  // Kronologija
  frmReportToEmail.ObratId := dmOdjava.tblRacuniOBRAT_ID.AsInteger;
  frmReportToEmail.OsebaId := dmOdjava.TekocaOseba;
  frmReportToEmail.KronologijaOpis := 'POŠILJANJE RAÈUNA PO MAILU R:' + IntToStr(racNr) + '/' + IntToStr(racZap) + ', PREJEMNIK:{PREJEMNIK} ' + ', POŠILJATELJ:' + posiljateljEmail;
  if pTipPrikaza = 0 then frmReportToEmail.Caption := 'Pošiljanje raèuna'
  else if pTipPrikaza = 1 then frmReportToEmail.Caption := 'Tiskanje raèuna'
  else frmReportToEmail.Caption := 'Pošiljanje in tiskanje raèuna';
  frmReportToEmail.ShowModal;
end;

end.



