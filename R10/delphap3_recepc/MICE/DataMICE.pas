unit DataMICE;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Provider, DB, DBClient, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, dxmdaset, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, cxDBData, cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses, cxControls, cxGridCustomView, cxGrid, System.StrUtils,
  System.DateUtils, Generics.Collections, Generics.Defaults, System.UITypes, System.ImageList, Vcl.ImgList, cxImageList;

//type
//  TDodatneStoritve = class // Prijavnina, taksa,...
//    VrstaStoritve: Integer;
//    StoritevID: Integer;
//    Naziv: string;
//    DatumOd : TDateTime;
//    DatumDo : TDateTime;
//    StDni: Integer; // Zaradi prijavnine
//    Kolicina: Integer;
//    Cena: Double;
//    Vrednost: Double;
//    ObratID: Integer;
//  end;

type
  TdmMICE = class(TDataModule)
    sqlMICE_gl: TFDQuery;
    dsMICE_gl: TDataSource;
    sqlMICE_glMICEGL_AI: TFloatField;
    sqlMICE_glNAZIV: TStringField;
    sqlMICE_glJEZIKOVNA_SKUPINA: TFloatField;
    sqlMICE_glDATUM_URA_OD: TDateTimeField;
    sqlMICE_glDATUM_URA_DO: TDateTimeField;
    sqlMICE_glPOGODBA_ID: TFloatField;
    sqlMICE_glOSEBA_ID: TFloatField;
    sqlMICE_glPARTNER_ID: TFloatField;
    sqlMICE_glPLACNIK_ID: TFloatField;
    sqlMICE_glDN_ID: TFloatField;
    sqlMICE_glSTATUS: TFloatField;
    sqlMICE_vr: TFDQuery;
    dsMICE_vr: TDataSource;
    sqlMICE_vrMICEGL_AI: TFloatField;
    sqlMICE_vrMICEVR_AI: TFloatField;
    sqlMICE_vrMICE_VIR_ID: TFloatField;
    sqlMICE_vrMICE_TIP_ID: TFloatField;
    sqlMICE_vrNAZIV: TStringField;
    sqlMICE_vrDATUM_URA_OD: TDateTimeField;
    sqlMICE_vrDATUM_URA_DO: TDateTimeField;
    sqlMICE_vrSTRM_ID: TFloatField;
    sqlMICE_vrMICE_LOKACIJA_ID: TFloatField;
    sqlMICE_vrKOLICINA: TFloatField;
    sqlMICE_vrCENA: TFloatField;
    sqlMICE_vrPOPUST_PROCENT: TFloatField;
    sqlMICE_vrPOPUST_ZNESEK: TFloatField;
    sqlMICE_vrZNESEK: TFloatField;
    sqlMICE_vrTARIFA_ID: TFloatField;
    sqlMICE_vrPOGODBA_ID: TFloatField;
    sqlMICE_vrPARTNER_ID: TFloatField;
    sqlMICE_vrPLACNIK_ID: TFloatField;
    sqlMICE_vrOSEBA_ID: TFloatField;
    sqlMICE_vrDATUM_KREIRANJA: TDateTimeField;
    sqlMICE_vrSPREMENIL_ID: TFloatField;
    sqlMICE_vrDATUM_SPREMEMBE: TDateTimeField;
    sqlMICE_vrOPOMBA: TMemoField;
    sqlMICE_vrV_UPORABI: TFloatField;
    sqlMICE_vrPONUDBA_DANE: TFloatField;
    sqlMICE_vrFAKTURA_DANE: TFloatField;
    sqlMICE_vrFAKTURA_ID: TFloatField;
    sqlMICE_GL_AI: TFDQuery;
    sqlMICE_VR_AI: TFDQuery;
    sqlJSall: TFDQuery;
    sqlJSallJEZIKOVNA_SKUPINA: TFloatField;
    sqlJSallNAZIV: TStringField;
    sqlJSallISO_OZNAKA: TStringField;
    dsJSall: TDataSource;
    sqlJS: TFDQuery;
    sqlJSJEZIKOVNA_SKUPINA: TFloatField;
    sqlJSNAZIV: TStringField;
    sqlJSISO_OZNAKA: TStringField;
    dsJS: TDataSource;
    sqlWork: TFDQuery;
    sqlVir: TFDQuery;
    sqlTip: TFDQuery;
    sqlTipMICE_TIP_ID: TFloatField;
    sqlTipNAZIV: TStringField;
    sqlVirMICE_VIR_ID: TFloatField;
    sqlVirMICE_TIP_ID: TFloatField;
    sqlVirNAZIV: TStringField;
    sqlVirTARIFA_ID: TFloatField;
    sqlVirSTRM_ID: TFloatField;
    sqlVirCENA: TFloatField;
    sqlVirPONUDBA_DANE: TFloatField;
    sqlVirFAKTURA_DANE: TFloatField;
    sqlVirPOPUST_DANE: TFloatField;
    dsTip: TDataSource;
    dsVir: TDataSource;
    sqlLokacija: TFDQuery;
    dsLokacija: TDataSource;
    sqlLokacijaMICE_LOKACIJA_ID: TFloatField;
    sqlLokacijaNAZIV: TStringField;
    sqlLokacijaSTRM_ID: TFloatField;
    memGl_status: TdxMemData;
    memGl_statusstatus_id: TIntegerField;
    memGl_statusstatus_opis: TStringField;
    dsGlStatus: TDataSource;
    sqlSchedDogodki: TFDQuery;
    sqlSchedVir: TFDQuery;
    FloatField1: TFloatField;
    FloatField2: TFloatField;
    FloatField3: TFloatField;
    FloatField4: TFloatField;
    StringField1: TStringField;
    DateTimeField1: TDateTimeField;
    DateTimeField2: TDateTimeField;
    FloatField5: TFloatField;
    FloatField6: TFloatField;
    FloatField7: TFloatField;
    FloatField8: TFloatField;
    FloatField9: TFloatField;
    FloatField10: TFloatField;
    FloatField11: TFloatField;
    FloatField12: TFloatField;
    FloatField13: TFloatField;
    FloatField14: TFloatField;
    FloatField15: TFloatField;
    FloatField16: TFloatField;
    DateTimeField3: TDateTimeField;
    FloatField17: TFloatField;
    DateTimeField4: TDateTimeField;
    MemoField1: TMemoField;
    FloatField18: TFloatField;
    FloatField19: TFloatField;
    FloatField20: TFloatField;
    FloatField21: TFloatField;
    sqlSchedDogodkiMICEGL_AI: TFloatField;
    sqlSchedDogodkiMICEVR_AI: TFloatField;
    sqlSchedDogodkiMICE_VIR_ID: TFloatField;
    sqlSchedDogodkiMICE_TIP_ID: TFloatField;
    sqlSchedDogodkiNAZIV: TStringField;
    sqlSchedDogodkiDATUM_URA_OD: TDateTimeField;
    sqlSchedDogodkiDATUM_URA_DO: TDateTimeField;
    sqlSchedDogodkiSTRM_ID: TFloatField;
    sqlSchedDogodkiMICE_LOKACIJA_ID: TFloatField;
    sqlSchedDogodkiKOLICINA: TFloatField;
    sqlSchedDogodkiCENA: TFloatField;
    sqlSchedDogodkiPOPUST_PROCENT: TFloatField;
    sqlSchedDogodkiPOPUST_ZNESEK: TFloatField;
    sqlSchedDogodkiZNESEK: TFloatField;
    sqlSchedDogodkiTARIFA_ID: TFloatField;
    sqlSchedDogodkiPOGODBA_ID: TFloatField;
    sqlSchedDogodkiPARTNER_ID: TFloatField;
    sqlSchedDogodkiPLACNIK_ID: TFloatField;
    sqlSchedDogodkiOSEBA_ID: TFloatField;
    sqlSchedDogodkiDATUM_KREIRANJA: TDateTimeField;
    sqlSchedDogodkiSPREMENIL_ID: TFloatField;
    sqlSchedDogodkiDATUM_SPREMEMBE: TDateTimeField;
    sqlSchedDogodkiOPOMBA: TMemoField;
    sqlSchedDogodkiV_UPORABI: TFloatField;
    sqlSchedDogodkiPONUDBA_DANE: TFloatField;
    sqlSchedDogodkiFAKTURA_DANE: TFloatField;
    sqlSchedDogodkiFAKTURA_ID: TFloatField;
    sqlMICE_glPARTNER_NAZIV: TStringField;
    sqlMICE_glPLACNIK_NAZIV: TStringField;
    sqlMICE_glOSEBA_NAZIV: TStringField;
    sqlMICE_glJEZIKOVNA_SKUPINA_NAZIV: TStringField;
    sqlMICE_glSTATUS_NAZIV: TStringField;
    sqlMICE_vrMICE_TIP_NAZIV: TStringField;
    sqlMICE_vrMICE_VIR_NAZIV: TStringField;
    sqlMICE_vrOSEBA_NAZIV: TStringField;
    sqlMICE_vrPARTNER_NAZIV: TStringField;
    sqlMICE_vrPLACNIK_NAZIV: TStringField;
    sqlMICE_vrLOKACIJA_NAZIV: TStringField;
    sqlMICE_vr_edit: TFDQuery;
    sqlSchedDogodek: TFDQuery;
    FloatField43: TFloatField;
    FloatField44: TFloatField;
    FloatField45: TFloatField;
    FloatField46: TFloatField;
    StringField9: TStringField;
    DateTimeField9: TDateTimeField;
    DateTimeField10: TDateTimeField;
    FloatField47: TFloatField;
    FloatField48: TFloatField;
    FloatField49: TFloatField;
    FloatField50: TFloatField;
    FloatField51: TFloatField;
    FloatField52: TFloatField;
    FloatField53: TFloatField;
    FloatField54: TFloatField;
    FloatField55: TFloatField;
    FloatField56: TFloatField;
    FloatField57: TFloatField;
    FloatField58: TFloatField;
    DateTimeField11: TDateTimeField;
    FloatField59: TFloatField;
    DateTimeField12: TDateTimeField;
    MemoField3: TMemoField;
    FloatField60: TFloatField;
    FloatField61: TFloatField;
    FloatField62: TFloatField;
    FloatField63: TFloatField;
    sqlKongresiAktivni: TFDQuery;
    dsKongresiAktivni: TDataSource;
    sqlKongresiAktivniMICEGL_AI: TFloatField;
    sqlKongresiAktivniNAZIV: TStringField;
    sqlKongresiAktivniDATUM_URA_OD: TDateTimeField;
    sqlKongresiAktivniDATUM_URA_DO: TDateTimeField;
    sqlKongresiAktivniPOGODBA_ID: TFloatField;
    sqlKongresiAktivniPARTNER_NAZIV: TStringField;
    sqlKongresiAktivniSTATUS_NAZIV: TStringField;
    sqlMICE_vr_editMICEGL_AI: TFloatField;
    sqlMICE_vr_editMICEVR_AI: TFloatField;
    sqlMICE_vr_editMICE_VIR_ID: TFloatField;
    sqlMICE_vr_editMICE_TIP_ID: TFloatField;
    sqlMICE_vr_editNAZIV: TStringField;
    sqlMICE_vr_editDATUM_URA_OD: TDateTimeField;
    sqlMICE_vr_editDATUM_URA_DO: TDateTimeField;
    sqlMICE_vr_editSTRM_ID: TFloatField;
    sqlMICE_vr_editMICE_LOKACIJA_ID: TFloatField;
    sqlMICE_vr_editKOLICINA: TFloatField;
    sqlMICE_vr_editCENA: TFloatField;
    sqlMICE_vr_editPOPUST_PROCENT: TFloatField;
    sqlMICE_vr_editPOPUST_ZNESEK: TFloatField;
    sqlMICE_vr_editZNESEK: TFloatField;
    sqlMICE_vr_editTARIFA_ID: TFloatField;
    sqlMICE_vr_editPOGODBA_ID: TFloatField;
    sqlMICE_vr_editPARTNER_ID: TFloatField;
    sqlMICE_vr_editPLACNIK_ID: TFloatField;
    sqlMICE_vr_editOSEBA_ID: TFloatField;
    sqlMICE_vr_editDATUM_KREIRANJA: TDateTimeField;
    sqlMICE_vr_editSPREMENIL_ID: TFloatField;
    sqlMICE_vr_editDATUM_SPREMEMBE: TDateTimeField;
    sqlMICE_vr_editOPOMBA: TMemoField;
    sqlMICE_vr_editV_UPORABI: TFloatField;
    sqlMICE_vr_editPONUDBA_DANE: TFloatField;
    sqlMICE_vr_editFAKTURA_DANE: TFloatField;
    sqlMICE_vr_editFAKTURA_ID: TFloatField;
    sqlMICE_vr_editMICE_TIP_NAZIV: TStringField;
    sqlMICE_vr_editMICE_VIR_NAZIV: TStringField;
    sqlMICE_vr_editOSEBA_NAZIV: TStringField;
    sqlMICE_vr_editPARTNER_NAZIV: TStringField;
    sqlMICE_vr_editPLACNIK_NAZIV: TStringField;
    sqlMICE_vr_editLOKACIJA_NAZIV: TStringField;
    sqlKongresiAktivniPARTNER_ID: TFloatField;
    sqlKongresiAktivniPLACNIK_ID: TFloatField;
    sqlMICE_glBARVA: TFloatField;
    sqlSchedDogodkiBARVA: TFloatField;
    sqlSchedDogodekBARVA: TFloatField;
    sqlKongresiAktivniPLACNIK_NAZIV: TStringField;
    sqlMICE_glKON_OSEBA: TStringField;
    sqlMICE_glKON_EMAIL: TStringField;
    sqlMICE_glKON_TEL: TStringField;
    sqlMICE_vrSPREMENIL_NAZIV: TStringField;
    sqlMICE_vrDAVEK_PROC: TFloatField;
    sqlMICE_vr_editSPREMENIL_NAZIV: TStringField;
    sqlMICE_vr_editDAVEK_PROC: TFloatField;
    sqlSchedDogodkiPARTNER_NAZIV: TStringField;
    sqlSchedDogodekPARTNER_NAZIV: TStringField;
    sqlSchedDogodkiKONGRES_NAZIV: TStringField;
    sqlSchedDogodekKONGRES_NAZIV: TStringField;
    sqlMICE_glPRIKAZ_NA_PLAHTI_DANE: TFloatField;
    sqlMICE_glDATUM_OPCIJE: TDateTimeField;
    sqlSchedDogodekSTATUS_ID: TFloatField;
    sqlSchedDogodekSTATUS_NAZIV: TStringField;
    sqlSchedDogodkiSTATUS_ID: TFloatField;
    sqlSchedDogodkiSTATUS_NAZIV: TStringField;
    sqlStoritveNast: TFDQuery;
    dsStoritveNast: TDataSource;
    sqlStoritveNastMICE_VIR_ID: TFloatField;
    sqlStoritveNastMICE_TIP_ID: TFloatField;
    sqlStoritveNastNAZIV: TStringField;
    sqlStoritveNastTARIFA_ID: TFloatField;
    sqlStoritveNastSTRM_ID: TFloatField;
    sqlStoritveNastCENA: TFloatField;
    sqlStoritveNastPONUDBA_DANE: TFloatField;
    sqlStoritveNastFAKTURA_DANE: TFloatField;
    sqlStoritveNastPOPUST_DANE: TFloatField;
    sqlLokacijaNast: TFDQuery;
    dsLokacijaNast: TDataSource;
    sqlLokacijaNastMICE_LOKACIJA_ID: TFloatField;
    sqlLokacijaNastNAZIV: TStringField;
    sqlLokacijaNastSTRM_ID: TFloatField;
    sqlStrMesto: TFDQuery;
    dsStrMesto: TDataSource;
    sqlStrMestoSTRM_ID: TFloatField;
    sqlStrMestoNAZIV: TStringField;
    sqlStrMestoTIP_STR_MESTO: TFloatField;
    sqlStrMestoTIP_STR_MESTO_NAZIV: TStringField;
    GVRepository: TcxGridViewRepository;
    StrMesto_tv: TcxGridDBTableView;
    StrMesto_tvSTRM_ID: TcxGridDBColumn;
    StrMesto_tvNAZIV: TcxGridDBColumn;
    StrMesto_tvTIP_STR_MESTO: TcxGridDBColumn;
    StrMesto_tvTIP_STR_MESTO_NAZIV: TcxGridDBColumn;
    StrMestoAll_tv: TcxGridDBTableView;
    StrMestoAll_tvSTRM_ID: TcxGridDBColumn;
    StrMestoAll_tvNAZIV: TcxGridDBColumn;
    StrMestoAll_tvTIP_STR_MESTO: TcxGridDBColumn;
    StrMestoAll_tvTIP_STR_MESTO_NAZIV: TcxGridDBColumn;
    sqlVirKONTO_ID: TStringField;
    sqlStoritveNastKONTO_ID: TStringField;
    sqlMICE_gl_edit: TFDQuery;
    sqlMICE_gl_editMICEGL_AI: TFloatField;
    sqlMICE_gl_editNAZIV: TStringField;
    sqlMICE_gl_editJEZIKOVNA_SKUPINA: TFloatField;
    sqlMICE_gl_editDATUM_URA_OD: TDateTimeField;
    sqlMICE_gl_editDATUM_URA_DO: TDateTimeField;
    sqlMICE_gl_editPOGODBA_ID: TFloatField;
    sqlMICE_gl_editOSEBA_ID: TFloatField;
    sqlMICE_gl_editPARTNER_ID: TFloatField;
    sqlMICE_gl_editPLACNIK_ID: TFloatField;
    sqlMICE_gl_editDN_ID: TFloatField;
    sqlMICE_gl_editSTATUS: TFloatField;
    sqlMICE_gl_editBARVA: TFloatField;
    sqlMICE_gl_editKON_OSEBA: TStringField;
    sqlMICE_gl_editKON_EMAIL: TStringField;
    sqlMICE_gl_editKON_TEL: TStringField;
    sqlMICE_gl_editPRIKAZ_NA_PLAHTI_DANE: TFloatField;
    sqlMICE_gl_editDATUM_OPCIJE: TDateTimeField;
    sqlMICE_gl_editPARTNER_NAZIV: TStringField;
    sqlMICE_gl_editPLACNIK_NAZIV: TStringField;
    sqlMICE_gl_editOSEBA_NAZIV: TStringField;
    sqlMICE_gl_editJEZIKOVNA_SKUPINA_NAZIV: TStringField;
    sqlMICE_gl_editSTATUS_NAZIV: TStringField;
    sqlMICE_glST_OSEB: TFloatField;
    sqlMICE_gl_editST_OSEB: TFloatField;
    sqlMICE_vrTIP_POSTAVITVE: TStringField;
    sqlMICE_vr_editTIP_POSTAVITVE: TStringField;
    sqlMICE_vrPREJEMNIKI: TStringField;
    sqlMICE_vr_editPREJEMNIKI: TStringField;
    sqlStoritveNastDN_DANE: TFloatField;
    sqlMICE_vrDN_DANE: TFloatField;
    sqlMICE_vr_editDN_DANE: TFloatField;
    sqlLokacijaNastV_UPORABI: TFloatField;
    sqlStoritveNastV_UPORABI: TFloatField;
    sqlSchedDogodekTIP_POSTAVITVE: TStringField;
    sqlSchedDogodekPREJEMNIKI: TStringField;
    sqlSchedDogodekDN_DANE: TFloatField;
    sqlSchedDogodekPOGODBA_NAZIV: TStringField;
    sqlSchedDogodkiTIP_POSTAVITVE: TStringField;
    sqlSchedDogodkiPREJEMNIKI: TStringField;
    sqlSchedDogodkiDN_DANE: TFloatField;
    sqlSchedDogodkiPOGODBA_NAZIV: TStringField;
    sqlSchedDogodkiSKRBNIK_NAZIV: TStringField;
    sqlSchedDogodekSKRBNIK_NAZIV: TStringField;
    sqlSchedDogodkiDATUM_OPCIJE: TDateTimeField;
    sqlSchedDogodekDATUM_OPCIJE: TDateTimeField;
    sqlSchedStoritveDogodka: TFDQuery;
    sqlSchedStoritveDogodkaMICEGL_AI: TFloatField;
    sqlSchedStoritveDogodkaMICEVR_AI: TFloatField;
    sqlSchedStoritveDogodkaMICE_VIR_ID: TFloatField;
    sqlSchedStoritveDogodkaMICE_TIP_ID: TFloatField;
    sqlSchedStoritveDogodkaNAZIV: TStringField;
    sqlSchedStoritveDogodkaDATUM_URA_OD: TDateTimeField;
    sqlSchedStoritveDogodkaDATUM_URA_DO: TDateTimeField;
    sqlSchedStoritveDogodkaSTRM_ID: TFloatField;
    sqlSchedStoritveDogodkaMICE_LOKACIJA_ID: TFloatField;
    sqlSchedStoritveDogodkaKOLICINA: TFloatField;
    sqlSchedStoritveDogodkaCENA: TFloatField;
    sqlSchedStoritveDogodkaPOPUST_PROCENT: TFloatField;
    sqlSchedStoritveDogodkaPOPUST_ZNESEK: TFloatField;
    sqlSchedStoritveDogodkaZNESEK: TFloatField;
    sqlSchedStoritveDogodkaTARIFA_ID: TFloatField;
    sqlSchedStoritveDogodkaPOGODBA_ID: TFloatField;
    sqlSchedStoritveDogodkaPARTNER_ID: TFloatField;
    sqlSchedStoritveDogodkaPLACNIK_ID: TFloatField;
    sqlSchedStoritveDogodkaOSEBA_ID: TFloatField;
    sqlSchedStoritveDogodkaDATUM_KREIRANJA: TDateTimeField;
    sqlSchedStoritveDogodkaSPREMENIL_ID: TFloatField;
    sqlSchedStoritveDogodkaDATUM_SPREMEMBE: TDateTimeField;
    sqlSchedStoritveDogodkaOPOMBA: TMemoField;
    sqlSchedStoritveDogodkaPONUDBA_DANE: TFloatField;
    sqlSchedStoritveDogodkaFAKTURA_DANE: TFloatField;
    sqlSchedStoritveDogodkaFAKTURA_ID: TFloatField;
    sqlSchedStoritveDogodkaTIP_POSTAVITVE: TStringField;
    sqlSchedStoritveDogodkaPREJEMNIKI: TStringField;
    sqlSchedStoritveDogodkaDN_DANE: TFloatField;
    sqlSchedStoritveDogodkaV_UPORABI: TFloatField;
    sqlSchedStoritveDogodkaBARVA: TFloatField;
    sqlSchedStoritveDogodkaPARTNER_NAZIV: TStringField;
    sqlSchedStoritveDogodkaKONGRES_NAZIV: TStringField;
    sqlSchedStoritveDogodkaSTATUS_ID: TFloatField;
    sqlSchedStoritveDogodkaPOGODBA_NAZIV: TStringField;
    sqlSchedStoritveDogodkaSKRBNIK_NAZIV: TStringField;
    sqlSchedStoritveDogodkaDATUM_OPCIJE: TDateTimeField;
    sqlSchedStoritveDogodkaSTATUS_NAZIV: TStringField;
    sqlLokacijaNastDESTINACIJA_ID: TFloatField;
    sqlStoritveNastDESTINACIJA_ID: TFloatField;
    sqlDestinacijeAll: TFDQuery;
    dsDestinacijeAll: TDataSource;
    sqlDestinacijeAllDESTINACIJA_ID: TFloatField;
    sqlDestinacijeAllNAZIV: TStringField;
    sqlDestinacijeAllFIRMA: TStringField;
    sqlDestinacijeAllSTRM_ID_OD: TFloatField;
    sqlDestinacijeAllSTRM_ID_DO: TFloatField;
    DestinacijeAll_tv: TcxGridDBTableView;
    DestinacijeAll_tvDESTINACIJA_ID: TcxGridDBColumn;
    DestinacijeAll_tvNAZIV: TcxGridDBColumn;
    DestinacijeAll_tvFIRMA: TcxGridDBColumn;
    DestinacijeAll_tvSTRM_ID_OD: TcxGridDBColumn;
    DestinacijeAll_tvSTRM_ID_DO: TcxGridDBColumn;
    sqlStrMestoDESTINACIJA_ID: TFloatField;
    sqlStrMestoFIRMA: TStringField;
    StrMesto_tvDESTINACIJA_ID: TcxGridDBColumn;
    StrMesto_tvFIRMA: TcxGridDBColumn;
    StrMestoAll_tvDESTINACIJA_ID: TcxGridDBColumn;
    StrMestoAll_tvFIRMA: TcxGridDBColumn;
    sqlStrMestoAll: TFDQuery;
    FloatField22: TFloatField;
    StringField2: TStringField;
    FloatField23: TFloatField;
    StringField3: TStringField;
    FloatField24: TFloatField;
    StringField4: TStringField;
    dsStrMestoAll: TDataSource;
    sqlStrMestoDest: TFDQuery;
    dsStrMestoDest: TDataSource;
    sqlStrMestoDestSTRM_ID: TFloatField;
    sqlStrMestoDestNAZIV: TStringField;
    sqlStrMestoDestTIP_STR_MESTO: TFloatField;
    sqlStrMestoDestTIP_STR_MESTO_NAZIV: TStringField;
    sqlStrMestoDestDESTINACIJA_ID: TFloatField;
    sqlStrMestoDestFIRMA: TStringField;
    StrMestoDest_tv: TcxGridDBTableView;
    StrMestoDest_tvSTRM_ID: TcxGridDBColumn;
    StrMestoDest_tvNAZIV: TcxGridDBColumn;
    StrMestoDest_tvTIP_STR_MESTO: TcxGridDBColumn;
    StrMestoDest_tvTIP_STR_MESTO_NAZIV: TcxGridDBColumn;
    StrMestoDest_tvDESTINACIJA_ID: TcxGridDBColumn;
    StrMestoDest_tvFIRMA: TcxGridDBColumn;
    sqlMICE_vrSTEVILO: TFloatField;
    sqlMICE_vr_editSTEVILO: TFloatField;
    sqlTipTIP: TFloatField;
    sqlDestinacijeFilteredAll: TFDQuery;
    dsDestinacijeFilteredAll: TDataSource;
    sqlDestinacijeFilteredAllDESTINACIJA_ID: TFloatField;
    sqlDestinacijeFilteredAllNAZIV: TStringField;
    sqlDestinacijeFilteredAllFIRMA: TStringField;
    sqlDestinacijeFilteredAllSTRM_ID_OD: TFloatField;
    sqlDestinacijeFilteredAllSTRM_ID_DO: TFloatField;
    dsVirPlahta: TDataSource;
    sqlVirPlahta: TFDQuery;
    sqlVirPlahtaMICE_VIR_ID: TFloatField;
    sqlVirPlahtaMICE_TIP_ID: TFloatField;
    sqlVirPlahtaNAZIV: TStringField;
    sqlVirPlahtaTARIFA_ID: TFloatField;
    sqlVirPlahtaSTRM_ID: TFloatField;
    sqlVirPlahtaCENA: TFloatField;
    sqlVirPlahtaPONUDBA_DANE: TFloatField;
    sqlVirPlahtaFAKTURA_DANE: TFloatField;
    sqlVirPlahtaPOPUST_DANE: TFloatField;
    sqlVirPlahtaKONTO_ID: TStringField;
    sqlVirPlahtaDN_DANE: TFloatField;
    sqlVirPlahtaV_UPORABI: TFloatField;
    sqlVirPlahtaDESTINACIJA_ID: TFloatField;
    sqlMICE_vrMICE_TIP_TIP: TFloatField;
    sqlMICE_vr_editMICE_TIP_TIP: TFloatField;
    sqlTipPRIKAZ_NA_PLAHTI_DANE: TFloatField;
    sqlTipPlahta: TFDQuery;
    dsTipPlahta: TDataSource;
    sqlTipPlahtaMICE_TIP_ID: TFloatField;
    sqlTipPlahtaNAZIV: TStringField;
    sqlTipPlahtaTIP: TFloatField;
    sqlTipPlahtaPRIKAZ_NA_PLAHTI_DANE: TFloatField;
    sqlSchedDogodekSTEVILO: TFloatField;
    sqlSchedDogodkiSTEVILO: TFloatField;
    sqlSchedStoritveDogodkaSTEVILO: TFloatField;
    sqlMICE_glOPOMBA: TMemoField;
    sqlMICE_gl_editOPOMBA: TMemoField;
    sqlTipFAKTURA_DANE: TFloatField;
    sqlMicePlacila: TFDQuery;
    dsMicePlacila: TDataSource;
    sqlMicePlacilaMICEPLACILO_AI: TFloatField;
    sqlMicePlacilaMICEGL_AI: TFloatField;
    sqlMicePlacilaPARTNER_ID: TFloatField;
    sqlMicePlacilaPOGODBA_ID: TFloatField;
    sqlMicePlacilaZNESEK: TFloatField;
    sqlMicePlacilaKORISCENO: TFloatField;
    sqlMicePlacilaDATUM_PLAC: TDateTimeField;
    sqlMicePlacilaVALUTA_ID: TFloatField;
    sqlMicePlacilaSKLIC: TStringField;
    sqlMicePlacilaFAKTURA_ID: TFloatField;
    sqlMicePlacilaOSEBA_ID: TFloatField;
    sqlMicePlacilaDATUM_KREIRANJA: TDateTimeField;
    sqlMicePlacilaSPREMENIL_ID: TFloatField;
    sqlMicePlacilaDATUM_SPREMEMBE: TDateTimeField;
    sqlMicePlacilaPARTNER_NAZIV: TStringField;
    sqlPlacniki: TFDQuery;
    dsPlacniki: TDataSource;
    sqlPlacnikiPLACNIK_ID: TFloatField;
    sqlPlacnikiPLACNIK_NAZIV: TStringField;
    sqlMiceGlPlacniki: TFDQuery;
    dsMiceGlPlacniki: TDataSource;
    sqlMiceGlPlacnikiMICEGL_AI: TFloatField;
    sqlMiceGlPlacnikiPLACNIK_ID: TFloatField;
    sqlMiceGlPlacnikiKON_OSEBA: TStringField;
    sqlMiceGlPlacnikiKON_EMAIL: TStringField;
    sqlMiceGlPlacnikiKON_TEL: TStringField;
    sqlMiceGlPlacnikiV_UPORABI: TFloatField;
    sqlMiceGlPlacnikiNAZIV: TStringField;
    sqlTipSORT: TFloatField;
    sqlStoritveNastSORT: TFloatField;
    sqlMicePlacilaTIP_VNOSA: TFloatField;
    sqlMicePlacilaPROCENT: TFloatField;
    sqlMicePlacilaTEKST: TStringField;
    sqlMicePlacilaMGUID: TStringField;
    sqlMicePlacilaTIP_VNOSA_NAZIV: TStringField;
    sqlMicePlacilaZAHTEVANO: TFloatField;
    sqlMicePlacila_edit: TFDQuery;
    sqlMicePlacila_editMICEPLACILO_AI: TFloatField;
    sqlMicePlacila_editMICEGL_AI: TFloatField;
    sqlMicePlacila_editPARTNER_ID: TFloatField;
    sqlMicePlacila_editPOGODBA_ID: TFloatField;
    sqlMicePlacila_editZNESEK: TFloatField;
    sqlMicePlacila_editKORISCENO: TFloatField;
    sqlMicePlacila_editDATUM_PLAC: TDateTimeField;
    sqlMicePlacila_editVALUTA_ID: TFloatField;
    sqlMicePlacila_editSKLIC: TStringField;
    sqlMicePlacila_editFAKTURA_ID: TFloatField;
    sqlMicePlacila_editOSEBA_ID: TFloatField;
    sqlMicePlacila_editDATUM_KREIRANJA: TDateTimeField;
    sqlMicePlacila_editSPREMENIL_ID: TFloatField;
    sqlMicePlacila_editDATUM_SPREMEMBE: TDateTimeField;
    sqlMicePlacila_editTIP_VNOSA: TFloatField;
    sqlMicePlacila_editPROCENT: TFloatField;
    sqlMicePlacila_editTEKST: TStringField;
    sqlMicePlacila_editMGUID: TStringField;
    sqlMicePlacila_editZAHTEVANO: TFloatField;
    sqlMicePlacila_editSTEVILKA: TStringField;
    sqlMicePlacila_editPARTNER_NAZIV: TStringField;
    sqlMicePlacila_editTIP_VNOSA_NAZIV: TStringField;
    sqlMicePlacilaSTEVILKA: TStringField;
    sqlMicePlacilaLIKVIDATOR: TFloatField;
    sqlMicePlacila_editLIKVIDATOR: TFloatField;
    sqlMICE_glSTRM_ID: TFloatField;
    sqlMICE_gl_editSTRM_ID: TFloatField;
    sqlSchedDogodkiENOTA: TStringField;
    sqlSchedDogodekENOTA: TStringField;
    qryIzracunZneskov: TFDQuery;
    qryIzracunZneskovSUM_PROSTORI: TFloatField;
    qryIzracunZneskovSUM_GASTRO: TFloatField;
    qryIzracunZneskovSUM_TEHN: TFloatField;
    qryIzracunZneskovSUM_ZUNANJI: TFloatField;
    qryIzracunZneskovSUM_OSTALO: TFloatField;
    sqlPovezaneStoritve: TFDQuery;
    sqlPovezaneStoritveMICEVR_AI: TFloatField;
    sqlPovezaneStoritveMICE_VIR_ID: TFloatField;
    sqlPovezaneStoritveNAZIV_STORITVE: TStringField;
    dsPovezaneStoritve: TDataSource;
    qryJeStoritevVuporabi: TFDQuery;
    sqlTipPostNast: TFDQuery;
    dsTipPostNast: TDataSource;
    sqlTipPostNastMICE_NASTAVITEV_AI: TFloatField;
    sqlTipPostNastTIP_NAST: TFloatField;
    sqlTipPostNastNAZIV: TStringField;
    sqlTipPostNastSTRM_ID: TFloatField;
    sqlTipPostNastV_UPORABI: TFloatField;
    sqlTipPostNastSORT: TFloatField;
    sqlTipPostNastDESTINACIJA_ID: TFloatField;
    sqlTipPostNull: TFDQuery;
    dsTipPostNull: TDataSource;
    sqlTipPostNullNAZIV: TStringField;
    sqlMICE_vrENOTA: TStringField;
    sqlMICE_vr_editENOTA: TStringField;
    sqlStoritveNastST_NA_VOLJO: TFloatField;
    sqlMICE_glOPOMBA2: TMemoField;
    sqlMICE_gl_editOPOMBA2: TMemoField;
    sqlPredlOpNast: TFDQuery;
    dsPredlOpNast: TDataSource;
    sqlPredlOpNastMICE_NASTAVITEV_AI: TFloatField;
    sqlPredlOpNastTIP_NAST: TFloatField;
    sqlPredlOpNastNAZIV: TStringField;
    sqlPredlOpNastDESTINACIJA_ID: TFloatField;
    sqlPredlOpNastSTRM_ID: TFloatField;
    sqlPredlOpNastOPIS: TMemoField;
    sqlPredlOpNastV_UPORABI: TFloatField;
    sqlPredlOpNastSORT: TFloatField;
    sqlPredlOpNastFILTER1: TFloatField;
    sqlPredlOpNastFILTER2: TFloatField;
    sqlTipAll: TFDQuery;
    FloatField25: TFloatField;
    StringField5: TStringField;
    FloatField26: TFloatField;
    FloatField27: TFloatField;
    FloatField28: TFloatField;
    FloatField29: TFloatField;
    dsTipAll: TDataSource;
    sqlMICE_vrOPOMBA2: TMemoField;
    sqlMICE_vr_editOPOMBA2: TMemoField;
    sqlStoritveNastOPOMBA: TMemoField;
    sqlStoritveNastOPOMBA2: TMemoField;
    sqlTarifa: TFDQuery;
    dsTarifa: TDataSource;
    sqlTarifaTARIFA_ID: TFloatField;
    sqlTarifaNAZIV: TStringField;
    sqlTarifaOZNAKA: TStringField;
    sqlTarifaDAVEK_PROC: TFloatField;
    sqlTarifaTIP: TStringField;
    sqlTarifaLASTNOSTI: TStringField;
    sqlTarifaMETODA_ID: TFloatField;
    sqlTarifaDDV_NEGRE: TFloatField;
    sqlTarifaNAZIV2: TStringField;
    sqlTarifaKNJ_SIFRA: TStringField;
    sqlTarifaV_UPORABI: TFloatField;
    sqlTarifaDAVEK_PROC2: TFloatField;
    procedure MDataModuleCreate(Sender: TObject);
    procedure sqlMICE_glAfterPost(DataSet: TDataSet);
    procedure sqlMICE_glAfterDelete(DataSet: TDataSet);
    procedure sqlMICE_vrAfterDelete(DataSet: TDataSet);
    procedure sqlMICE_vrAfterPost(DataSet: TDataSet);
    procedure sqlMICE_vrMICE_TIP_IDChange(Sender: TField);
    procedure sqlMICE_vrMICE_VIR_IDChange(Sender: TField);
    procedure sqlMICE_vr_editAfterDelete(DataSet: TDataSet);
    procedure sqlMICE_vr_editAfterPost(DataSet: TDataSet);
    procedure sqlTipAfterPost(DataSet: TDataSet);
    procedure sqlTipBeforePost(DataSet: TDataSet);
    procedure sqlTipAfterDelete(DataSet: TDataSet);
    procedure sqlStoritveNastBeforePost(DataSet: TDataSet);
    procedure sqlStoritveNastAfterPost(DataSet: TDataSet);
    procedure sqlStoritveNastAfterDelete(DataSet: TDataSet);
    procedure sqlLokacijaNastAfterPost(DataSet: TDataSet);
    procedure sqlLokacijaNastAfterDelete(DataSet: TDataSet);
    procedure sqlLokacijaNastBeforePost(DataSet: TDataSet);
    procedure sqlMICE_gl_editAfterDelete(DataSet: TDataSet);
    procedure sqlMICE_gl_editAfterPost(DataSet: TDataSet);
    procedure sqlMicePlacilaAfterPost(DataSet: TDataSet);
    procedure sqlMicePlacilaAfterDelete(DataSet: TDataSet);
    procedure sqlMicePlacilaBeforePost(DataSet: TDataSet);
    procedure sqlMiceGlPlacnikiAfterPost(DataSet: TDataSet);
    procedure sqlMicePlacila_editAfterDelete(DataSet: TDataSet);
    procedure sqlMicePlacila_editAfterPost(DataSet: TDataSet);
    procedure sqlMicePlacila_editBeforePost(DataSet: TDataSet);
    procedure sqlTipPostNastAfterDelete(DataSet: TDataSet);
    procedure sqlTipPostNastAfterPost(DataSet: TDataSet);
    procedure sqlTipPostNastBeforePost(DataSet: TDataSet);
    procedure sqlPredlOpNastAfterDelete(DataSet: TDataSet);
    procedure sqlPredlOpNastAfterPost(DataSet: TDataSet);
    procedure sqlPredlOpNastBeforePost(DataSet: TDataSet);
  private
    { Private declarations }
    var sqlStoritveNast_predloga: string;
    var sqlLokacijaNast_predloga: string;
    var sqlTipPostNast_predloga: string;
    function TaksaOK (pPogodbaId: Integer) : boolean;
    function PrijavninaOK(pPogodbaId, pTipGost: Integer)  : boolean;
  public
    { Public declarations }
    const defaultTipZaProstorID = 1;
    var sqlIzbraniObrati_predloga: string;
    var omejene_destinacije: string;
    var memSqlMICE_vr: string;
    var miceVrPogledPoPlacnikih: Boolean;
    var memOpombaHTMLnast, memOpombaHTMLeditorContent: WideString;
    //var memStoritveOpomba1HTMLnast, memStoritveOpomba1HTMLnastContent, memStoritveOpomba2HTMLnast, memStoritveOpomba2HTMLnastContent: WideString;

    function VrniMICE_GL_AI: Integer;
    function VrniMICE_VR_AI: Integer;
    function VrniNazivPartnerja(pPartnerID: string): string;
    procedure NaloziVir(pTipID: string);
    procedure NaloziVirZaPlahto(pTipID: string; pDestinacijaID: Integer);
//    procedure NaloziLokacijo(pStrmID: string);
    procedure NaloziLokacijo(pStrmID: string; pDestinacijaID: string; pPrikaziVse: Boolean);
    procedure PosodobiCasVGlaviKongresa(pMICEGL_AI: Integer);
    procedure PobrisiStoritve(pMICEGL_AI: Integer);
    procedure KopirajStoritve(pIz_MICEGL_AI, pV_MICEGL_AI: Integer);
    function VrniDelovniNalogIdIzPogodbe(pPogodbaID: integer; var naziv: string): Integer;
    function VrniNazivPogodbe(pPogodbaID: integer; var pSkbnikID,  pSkbnikNaziv: string): string;
    procedure VrniDelovniNalog(pDN_AI: integer; var dn_id, dn_naziv: string);
    function VrniDestinacijoIzStrm(pSTRM: integer): Integer;
    procedure PripraviNastavitveStoritve(pTipStoritve: Variant);
    procedure PripraviNastavitveLokacija(pTipStrmID: Variant);
    procedure PripraviNastavitveTipPostavitve(pTipStrmID: Variant);
    function VrniTipIzTipaStoritve(pTipStor: Variant): Integer;
    function PocistiHTML(pHTML: WideString): WideString;
    function PremakniDogodekMedPogodbami(pMiceGl, pIzPogodbe, pNaPogodbo: Integer): string;
    function KopirajDogodekMedPogodbami(pMiceGl, pIzPogodbe, pNaPogodbo: Integer): string;
    procedure PosodobiMiceGlPlacnike(pMiceGlAi: Integer);
    procedure PripraviPovezaneStoritve(pMiceVrAi: Integer);
    function JeStoritevVUporabi(pTipID, pVidID, pMiceTrenutnVR: Integer; pZacetek, pKonec: TDateTime; var msg: string): Boolean;
    procedure VrniSkupniZnesekBivanj(pPogodbaID, pPlacId: Integer; var pSumVredPlac: Double; var pSumVredVsi: Double);
    procedure VrniMinMaxCasDogodkaIzStoritev(pMICEGL_AI: Integer; var pDatumUraOd, pDatumUraDo: TDateTime);
//    procedure RazprsiStoritevPoDnevih(pMiceVrAi: Integer);
//    function KontrolaCasaVGlaviGledeNaStoritev(pStoritevAI: Integer): Boolean;
  end;

var
  dmMICE: TdmMICE;


implementation

{$R *.dfm}

uses
  AppGlob, BazeRos, Global_params, DataSQL, StrFunc, DataRezervDokumenti, DataStor_cenik
  {$IFDEF PROGRAM_PRODAJA}
    , Globals1
  {$ELSE}
    , Globals, RecpGlob
  {$ENDIF}
  ;


procedure TdmMICE.MDataModuleCreate(Sender: TObject);
begin
  inherited;

  memSqlMICE_vr := sqlMICE_vr.SQL.Text;

  sqlMICE_GL_AI.SQL.Clear;
  sqlMICE_VR_AI.SQL.Clear;
  if MSSQL then
  begin
    sqlMICE_GL_AI.SQL.Text := 'SELECT NEXT VALUE FOR MICEGL_AI';
    sqlMICE_VR_AI.SQL.Text := 'SELECT NEXT VALUE FOR MICEVR_AI';
    sqlJSall.SQL.Text := StringReplace(sqlJSall.SQL.Text, 'FROM DUAL', ' ', [rfReplaceAll, rfIgnoreCase]);
    sqlStrMestoAll.SQL.Text := StringReplace(sqlStrMestoAll.SQL.Text, 'FROM DUAL', ' ', [rfReplaceAll, rfIgnoreCase]);
    sqlDestinacijeAll.SQL.Text := StringReplace(sqlDestinacijeAll.SQL.Text, 'FROM DUAL', ' ', [rfReplaceAll, rfIgnoreCase]);
    sqlDestinacijeFilteredAll.SQL.Text := StringReplace(sqlDestinacijeFilteredAll.SQL.Text, 'FROM DUAL', ' ', [rfReplaceAll, rfIgnoreCase]);
    sqlTipAll.SQL.Text := StringReplace(sqlTipAll.SQL.Text, 'FROM DUAL', ' ', [rfReplaceAll, rfIgnoreCase]);
//    sqlTipPostNull.SQL.Text := 'SELECT '' '' AS NAZIV UNION ALL SELECT NAZIV FROM (' + sqlTipPostNull.SQL.Text + ') X';
    sqlTipPostNull.SQL.Text := 'SELECT '' '' AS NAZIV UNION ALL SELECT NAZIV FROM (SELECT NAZIV FROM MICE_NASTAVITVE  WHERE TIP_NAST=1 AND V_UPORABI = 1 ) X';
  end else
  begin
    sqlMICE_GL_AI.SQL.Text := 'SELECT MICEGL_AI.NEXTVAL FROM DUAL';
    sqlMICE_VR_AI.SQL.Text := 'SELECT MICEVR_AI.NEXTVAL FROM DUAL';
    //sqlTipPostNull.SQL.Text := 'SELECT '' '' AS NAZIV FROM DUAL UNION ALL SELECT NAZIV FROM (' + sqlTipPostNull.SQL.Text + ') X';
    sqlTipPostNull.SQL.Text := 'SELECT '' '' AS NAZIV FROM DUAL UNION ALL SELECT NAZIV FROM (SELECT NAZIV FROM MICE_NASTAVITVE  WHERE TIP_NAST=1 AND V_UPORABI = 1 ORDER BY SORT, MICE_NASTAVITEV_AI) X';
  end;

  sqlJS.Active := True;
//  if MSSQL then sqlJSall.SQL.Text := StringReplace(sqlJSall.SQL.Text, 'FROM DUAL', ' ', [rfReplaceAll, rfIgnoreCase]);
  sqlJSall.Active := True;
  memGl_status.Active := True;
  sqlTip.Active := True;
  sqlTipPlahta.Active := True;
  sqlStrMestoAll.Active := True;
  sqlDestinacijeAll.Active := True;
  sqlTipPostNull.Active := True;


  // Omejimo na destinacijo ali seznam destinacij v query-ju za VIR
  //if(Destinacija_prm > 0) then sqlVir.SQL.Append(' AND FIRMA IN (SELECT FIRMA FROM DESTINACIJE WHERE DESTINACIJA_ID = ' + IntToStr(Destinacija_prm) + ')')
//  if(Destinacija_prm > 0) then
//  begin
//    sqlVir.SQL.Append(' AND STRM_ID IN (SELECT STR_MESTO_ID FROM STR_MESTO WHERE FIRMA IN (SELECT FIRMA FROM DESTINACIJE WHERE DESTINACIJA_ID =  ' + IntToStr(Destinacija_prm) + ') AND TIP_STR_MESTO = 14)');
//    sqlSchedDogodki.SQL.Append(' AND STRM_ID IN (SELECT STR_MESTO_ID FROM STR_MESTO WHERE FIRMA IN (SELECT FIRMA FROM DESTINACIJE WHERE DESTINACIJA_ID =  ' + IntToStr(Destinacija_prm) + ') AND TIP_STR_MESTO = 14)');
//  end else if (UrejanjeSamoDolocenihDestinacijSeznam_prm <> '') and (UrejanjeSamoDolocenihDestinacijSeznam_prm <> '0') then
//  begin
//    sqlVir.SQL.Append(' AND STRM_ID IN (SELECT STR_MESTO_ID FROM STR_MESTO WHERE FIRMA IN (SELECT FIRMA FROM DESTINACIJE WHERE DESTINACIJA_ID IN (' + UrejanjeSamoDolocenihDestinacijSeznam_prm + ')) AND TIP_STR_MESTO = 14)');
//    sqlSchedDogodki.SQL.Append(' AND STRM_ID IN (SELECT STR_MESTO_ID FROM STR_MESTO WHERE FIRMA IN (SELECT FIRMA FROM DESTINACIJE WHERE DESTINACIJA_ID IN (' + UrejanjeSamoDolocenihDestinacijSeznam_prm + ')) AND TIP_STR_MESTO = 14)');
//  end;

  omejene_destinacije := '';
  {$IFDEF PROGRAM_PRODAJA}
    if (UrejanjeSamoDolocenihDestinacijSeznam_prm <> '') and (UrejanjeSamoDolocenihDestinacijSeznam_prm <> '0') then
    begin
      omejene_destinacije := UrejanjeSamoDolocenihDestinacijSeznam_prm;
    end;
  {$ELSE}
    if (NaborDestinacija_prm <> '') and (NaborDestinacija_prm <> '0') then
    begin
      omejene_destinacije := NaborDestinacija_prm;
    end;
  {$ENDIF}

  // Pripravimo del Queryja, ki selektira obrate glede na nastavitve v iniju. porabimo tako: ...AND STRM_ID IN (' + sqlIzbraniObrati_predloga + ')'
  // Pred uporabo obvezno preverimo, èe sqlIzbraniObrati_predloga ni prazen
  // ZL 8.8.24 SPREMEMBA VIDNIH TIPOV
  sqlIzbraniObrati_predloga := '';
  if(Destinacija_prm > 0) then // and (CentralnoUPR_prm = False)  then
  begin
    sqlDestinacijeFilteredAll.SQL.Append(' WHERE DESTINACIJA_ID = ' + IntToStr(Destinacija_prm));
    sqlVirPlahta.SQL.Append(' AND (DESTINACIJA_ID = ' + IntToStr(Destinacija_prm) + ' OR DESTINACIJA_ID = 0)');
    sqlIzbraniObrati_predloga := 'SELECT STR_MESTO_ID FROM STR_MESTO WHERE FIRMA IN (SELECT FIRMA FROM DESTINACIJE WHERE DESTINACIJA_ID =  ' + IntToStr(Destinacija_prm) + ') AND TIP_STR_MESTO <> 99';
  end else if (omejene_destinacije <> '') and (omejene_destinacije <> '0') then // (UrejanjeSamoDolocenihDestinacijSeznam_prm <> '') and (UrejanjeSamoDolocenihDestinacijSeznam_prm <> '0') then
  begin
    sqlDestinacijeFilteredAll.SQL.Append(' WHERE DESTINACIJA_ID IN (' + omejene_destinacije + ') ');
    sqlVirPlahta.SQL.Append(' AND (DESTINACIJA_ID IN (' + omejene_destinacije + ')  OR DESTINACIJA_ID = 0)');
    sqlIzbraniObrati_predloga := 'SELECT STR_MESTO_ID FROM STR_MESTO WHERE FIRMA IN (SELECT FIRMA FROM DESTINACIJE WHERE DESTINACIJA_ID IN (' + omejene_destinacije + ')) AND TIP_STR_MESTO <> 99';
//    sqlDestinacijeFilteredAll.SQL.Append(' WHERE DESTINACIJA_ID IN (' + UrejanjeSamoDolocenihDestinacijSeznam_prm + ') ');
//    sqlVirPlahta.SQL.Append(' AND (DESTINACIJA_ID IN (' + UrejanjeSamoDolocenihDestinacijSeznam_prm + ')  OR DESTINACIJA_ID = 0)');
//    sqlIzbraniObrati_predloga := 'SELECT STR_MESTO_ID FROM STR_MESTO WHERE FIRMA IN (SELECT FIRMA FROM DESTINACIJE WHERE DESTINACIJA_ID IN (' + UrejanjeSamoDolocenihDestinacijSeznam_prm + ')) AND TIP_STR_MESTO <> 99';
  end;
  sqlVirPlahta.SQL.Append(' ORDER BY MICE_VIR.SORT');
  sqlDestinacijeFilteredAll.Active := True;

//  if(Destinacija_prm > 0) then
//  begin
//    sqlVir.SQL.Append(' AND STRM_ID IN (SELECT STR_MESTO_ID FROM STR_MESTO WHERE FIRMA IN (SELECT FIRMA FROM DESTINACIJE WHERE DESTINACIJA_ID =  ' + IntToStr(Destinacija_prm) + ') AND TIP_STR_MESTO <> 99)');
//    sqlSchedDogodki.SQL.Append(' AND STRM_ID IN (SELECT STR_MESTO_ID FROM STR_MESTO WHERE FIRMA IN (SELECT FIRMA FROM DESTINACIJE WHERE DESTINACIJA_ID =  ' + IntToStr(Destinacija_prm) + ') AND TIP_STR_MESTO <> 99)');
//  end else if (UrejanjeSamoDolocenihDestinacijSeznam_prm <> '') and (UrejanjeSamoDolocenihDestinacijSeznam_prm <> '0') then
//  begin
//    sqlVir.SQL.Append(' AND STRM_ID IN (SELECT STR_MESTO_ID FROM STR_MESTO WHERE FIRMA IN (SELECT FIRMA FROM DESTINACIJE WHERE DESTINACIJA_ID IN (' + UrejanjeSamoDolocenihDestinacijSeznam_prm + ')) AND TIP_STR_MESTO <> 99)');
//    sqlSchedDogodki.SQL.Append(' AND STRM_ID IN (SELECT STR_MESTO_ID FROM STR_MESTO WHERE FIRMA IN (SELECT FIRMA FROM DESTINACIJE WHERE DESTINACIJA_ID IN (' + UrejanjeSamoDolocenihDestinacijSeznam_prm + ')) AND TIP_STR_MESTO <> 99)');
//  end;

  if sqlIzbraniObrati_predloga <> '' then
  begin
    sqlVir.SQL.Append(' AND (STRM_ID IN (' + sqlIzbraniObrati_predloga + ') OR STRM_ID = 0)');
    sqlSchedDogodki.SQL.Append(' AND (MICE_VR.STRM_ID IN (' + sqlIzbraniObrati_predloga + ') OR MICE_VR.STRM_ID = 0)');
  end;

  // Pusti vse ker gre za nastavitve
//  // Obrati
//  if sqlIzbraniObrati_predloga <> '' then
//  begin
//    sqlStrMesto.SQL.Append(' WHERE STR_MESTO_ID IN (' + sqlIzbraniObrati_predloga + ')');
//  end;
  sqlStrMesto.Active := True;

  sqlStoritveNast_predloga := sqlStoritveNast.SQL.Text;
  sqlLokacijaNast_predloga := sqlLokacijaNast.SQL.Text;
  sqlTipPostNast_predloga := sqlTipPostNast.SQL.Text;

  // Ali so stornirani skrijemo na plahti - globalna nastavitev
  if MICE_skrij_stornirane_na_plahti then sqlSchedDogodki.SQL.Add('  AND MICE_GL.STATUS <> 4 ');

end;

procedure TdmMICE.sqlLokacijaNastAfterDelete(DataSet: TDataSet);
begin
  inherited;
  sqlLokacijaNast.ApplyUpdates(-1);
  sqlLokacijaNast.CommitUpdates;
end;

procedure TdmMICE.sqlLokacijaNastAfterPost(DataSet: TDataSet);
begin
  inherited;
  sqlLokacijaNast.ApplyUpdates(-1);
  sqlLokacijaNast.CommitUpdates;
end;

procedure TdmMICE.sqlLokacijaNastBeforePost(DataSet: TDataSet);
var
  maxid: Integer;
begin
  inherited;

  // Kontrole

  // komentirano, ke rje lahko 0, ki pomeni vsa stroškovna mesta
//  if sqlLokacijaNastSTRM_ID.AsInteger = 0 then
//  begin
//    ShowMessage('Stroškovno mesto je obvezen podatek!');
//    Abort;
//  end;
  if sqlLokacijaNastNAZIV.AsString = '' then
  begin
    ShowMessage('Naziv lokacije je obvezen podatek!');
    Abort;
  end;

  // Nov ID pri vnosu
  if sqlLokacijaNast.State in [dsInsert] then
  begin
    dmSQL.Query('SELECT COALESCE(MAX(MICE_LOKACIJA_ID),0) + 1 FROM MICE_LOKACIJA', 'DBRECEPC');
    maxid := dmSQL.SQL.Fields[0].AsInteger;
    sqlLokacijaNastMICE_LOKACIJA_ID.AsInteger := maxid;
  end;
end;

procedure TdmMICE.sqlMiceGlPlacnikiAfterPost(DataSet: TDataSet);
begin
  inherited;
  if miceVrPogledPoPlacnikih then
  begin
    sqlMiceGlPlacniki.ApplyUpdates(-1);
    sqlMiceGlPlacniki.CommitUpdates;
  end;
end;

procedure TdmMICE.sqlMicePlacilaAfterDelete(DataSet: TDataSet);
begin
  inherited;
  sqlMicePlacila.ApplyUpdates(-1);
  sqlMicePlacila.CommitUpdates;
end;

procedure TdmMICE.sqlMicePlacilaAfterPost(DataSet: TDataSet);
begin
  inherited;
  sqlMicePlacila.ApplyUpdates(-1);
  sqlMicePlacila.CommitUpdates;
end;

procedure TdmMICE.sqlMicePlacilaBeforePost(DataSet: TDataSet);
var
  dmSQL1 :TdmSQL;
  g:Tguid;
  guid_koda:string;
begin
  inherited;
  // Nov ID pri vnosu
  if sqlMicePlacila.State in [dsInsert] then
  begin
    dmSQL1 := TdmSQL.Create(nil);
    if MSSQL
      then dmSQL1.Query('SELECT NEXT VALUE FOR MICEPLACILO_AI', 'DBRECEPC')
      else dmSQL1.Query('SELECT MICEPLACILO_AI.NEXTVAL FROM DUAL', 'DBRECEPC');

    if not dmSQL1.Prazno
      then sqlMicePlacilaMICEPLACILO_AI.AsInteger := dmSQL1.SQL.Fields[0].AsInteger
      else raise Exception.Create('Napaka pri dodajajnju zapisa');

    // Pri kreiranju zahtevka kreiram GUID
    if sqlMicePlacilaTIP_VNOSA.AsInteger = 0 then
    begin
      g := Tguid.Empty;
      guid_koda:=g.NewGuid.ToString;
      guid_koda:=guid_koda.Replace('-','');
      guid_koda:=guid_koda.Replace('{','');
      guid_koda:=guid_koda.Replace('}','');
      sqlMicePlacilaMGUID.AsString := guid_koda;
    end;

    dmSQL1.Free;
  end;
end;

procedure TdmMICE.sqlMicePlacila_editAfterDelete(DataSet: TDataSet);
begin
  inherited;
  sqlMicePlacila_edit.ApplyUpdates(-1);
  sqlMicePlacila_edit.CommitUpdates;
end;

procedure TdmMICE.sqlMicePlacila_editAfterPost(DataSet: TDataSet);
begin
  inherited;
  sqlMicePlacila_edit.ApplyUpdates(-1);
  sqlMicePlacila_edit.CommitUpdates;
end;

procedure TdmMICE.sqlMicePlacila_editBeforePost(DataSet: TDataSet);
var
  dmSQL1 :TdmSQL;
  g:Tguid;
  guid_koda:string;
begin
  inherited;
  // Nov ID pri vnosu
  if sqlMicePlacila_edit.State in [dsInsert] then
  begin
    dmSQL1 := TdmSQL.Create(nil);
    if MSSQL
      then dmSQL1.Query('SELECT NEXT VALUE FOR MICEPLACILO_AI', 'DBRECEPC')
      else dmSQL1.Query('SELECT MICEPLACILO_AI.NEXTVAL FROM DUAL', 'DBRECEPC');

    if not dmSQL1.Prazno
      then sqlMicePlacila_editMICEPLACILO_AI.AsInteger := dmSQL1.SQL.Fields[0].AsInteger
      else raise Exception.Create('Napaka pri dodajajnju zapisa');

    // Pri kreiranju zahtevka kreiram GUID
    if sqlMicePlacila_editTIP_VNOSA.AsInteger = 0 then
    begin
      g := Tguid.Empty;
      guid_koda:=g.NewGuid.ToString;
      guid_koda:=guid_koda.Replace('-','');
      guid_koda:=guid_koda.Replace('{','');
      guid_koda:=guid_koda.Replace('}','');
      sqlMicePlacila_editMGUID.AsString := guid_koda;
    end;

    dmSQL1.Free;
  end;
end;

procedure TdmMICE.sqlMICE_glAfterDelete(DataSet: TDataSet);
begin
  inherited;
  sqlMICE_gl.ApplyUpdates(-1);
  sqlMICE_gl.CommitUpdates;
end;

procedure TdmMICE.sqlMICE_glAfterPost(DataSet: TDataSet);
begin
  inherited;
  sqlMICE_gl.ApplyUpdates(-1);
  sqlMICE_gl.CommitUpdates;
end;

procedure TdmMICE.sqlMICE_gl_editAfterDelete(DataSet: TDataSet);
begin
  inherited;
  sqlMICE_gl_edit.ApplyUpdates(-1);
  sqlMICE_gl_edit.CommitUpdates;
end;

procedure TdmMICE.sqlMICE_gl_editAfterPost(DataSet: TDataSet);
begin
  inherited;
  sqlMICE_gl_edit.ApplyUpdates(-1);
  sqlMICE_gl_edit.CommitUpdates;
end;

procedure TdmMICE.sqlMICE_vrAfterDelete(DataSet: TDataSet);
begin
  inherited;
  sqlMICE_vr.ApplyUpdates(-1);
  sqlMICE_vr.CommitUpdates;
  PosodobiMiceGlPlacnike(dmMICE.sqlMICE_glMICEGL_AI.AsInteger);
end;

procedure TdmMICE.sqlMICE_vrAfterPost(DataSet: TDataSet);
begin
  inherited;
  sqlMICE_vr.ApplyUpdates(-1);
  sqlMICE_vr.CommitUpdates;
  PosodobiMiceGlPlacnike(dmMICE.sqlMICE_glMICEGL_AI.AsInteger);
end;

procedure TdmMICE.sqlMICE_vrMICE_TIP_IDChange(Sender: TField);
//var
//  dest: Integer;
begin
  inherited;
//  dest := VrniDestinacijoIzStrm(sqlMICE_vrSTRM_ID.AsInteger);
  NaloziVir(sqlMICE_vrMICE_TIP_ID.AsString);
  // Naložimo še stroškovno mesto iz vira - dogovor Klemen 23.5.2024
  if (sqlVir.RecordCount > 0) and (sqlVirSTRM_ID.AsString <> '')  then
  begin
    sqlMICE_vrSTRM_ID.AsInteger := sqlVirSTRM_ID.AsInteger;
  end;
end;

procedure TdmMICE.sqlMICE_vrMICE_VIR_IDChange(Sender: TField);
begin
  inherited;
  NaloziLokacijo(sqlMICE_vrSTRM_ID.AsString, '', False);
end;

procedure TdmMICE.sqlMICE_vr_editAfterDelete(DataSet: TDataSet);
begin
  inherited;
  sqlMICE_vr_edit.ApplyUpdates(-1);
  sqlMICE_vr_edit.CommitUpdates;
end;

procedure TdmMICE.sqlMICE_vr_editAfterPost(DataSet: TDataSet);
begin
  inherited;
  sqlMICE_vr_edit.ApplyUpdates(-1);
  sqlMICE_vr_edit.CommitUpdates;
end;

procedure TdmMICE.sqlPredlOpNastAfterDelete(DataSet: TDataSet);
begin
  inherited;
  sqlPredlOpNast.ApplyUpdates(-1);
  sqlPredlOpNast.CommitUpdates;
end;

procedure TdmMICE.sqlPredlOpNastAfterPost(DataSet: TDataSet);
begin
  inherited;
  sqlPredlOpNast.ApplyUpdates(-1);
  sqlPredlOpNast.CommitUpdates;
end;

procedure TdmMICE.sqlPredlOpNastBeforePost(DataSet: TDataSet);
var
  htmlOpomba: WideString;
  maxid: integer;
begin
  inherited;

  // Kontrole
  if sqlPredlOpNastNAZIV.AsString = '' then
  begin
    ShowMessage('Naziv predloge opombe je obvezen podatek!');
    Abort;
  end;

  htmlOpomba := dmMICE.PocistiHTML(memOpombaHTMLeditorContent);
  if memOpombaHTMLnast <> htmlOpomba then
  begin
    if (dmMICE.sqlPredlOpNast.State in [dsInsert, dsEdit]) = False then dmMICE.sqlPredlOpNast.Edit;
    if (memOpombaHTMLeditorContent <> '<p>&nbsp;</p>') and (memOpombaHTMLeditorContent <> '<body><p>&nbsp;</p></body>')
      then sqlPredlOpNast.FieldByName('OPIS').AsWideString := htmlOpomba
      else sqlPredlOpNast.FieldByName('OPIS').AsWideString := '';
  end;

  if sqlPredlOpNast.State in [dsEdit, dsInsert] then
  begin
    if sqlPredlOpNastSORT.AsString = '' then sqlPredlOpNastSORT.AsInteger := 0;
  end;

  // Nov ID pri vnosu
  if sqlPredlOpNast.State in [dsInsert] then
  begin
    dmSQL.Query('SELECT COALESCE(MAX(MICE_NASTAVITEV_AI),0) + 1 FROM MICE_NASTAVITVE', 'DBRECEPC');
    maxid := dmSQL.SQL.Fields[0].AsInteger;
    sqlPredlOpNastMICE_NASTAVITEV_AI.AsInteger := maxid;
  end;
end;

procedure TdmMICE.sqlStoritveNastAfterDelete(DataSet: TDataSet);
begin
  inherited;
  sqlStoritveNast.ApplyUpdates(-1);
  sqlStoritveNast.CommitUpdates;
end;

procedure TdmMICE.sqlStoritveNastAfterPost(DataSet: TDataSet);
begin
  inherited;
  sqlStoritveNast.ApplyUpdates(-1);
  sqlStoritveNast.CommitUpdates;
end;

procedure TdmMICE.sqlStoritveNastBeforePost(DataSet: TDataSet);
var
  maxid: Integer;
begin
  inherited;

  // Kontrole
  if sqlStoritveNastMICE_TIP_ID.AsInteger = 0 then
  begin
    ShowMessage('Tip storitve je obvezen podatek!');
    Abort;
  end;
  if sqlStoritveNastNAZIV.AsString = '' then
  begin
    ShowMessage('Naziv storitve je obvezen podatek!');
    Abort;
  end;
  // komentirano, ker je lahko 0, ki pomeni vsa stroškovna mesta
//  if sqlStoritveNastSTRM_ID.AsInteger = 0 then
//  begin
//    ShowMessage('Stroškovno mesto je obvezen podatek!');
//    Abort;
//  end;
  if sqlStoritveNastCENA.AsInteger = 0 then
  begin
    if MessageDlg('Cena je 0!' + sLineBreak + sLineBreak +
                  'Ali želite nadaljevati z ceno 0?', mtWarning, [mbYes,mbNo], 0) = mrNo then Abort;
  end;

  // Opozori, èe nova konto številka ne obstaja v STORITEV_KRITERIJ
  if (sqlStoritveNastKONTO_ID.Value <> Null) and
     (sqlStoritveNastKONTO_ID.Value <> '') and
     (sqlStoritveNastKONTO_ID.OldValue <> sqlStoritveNastKONTO_ID.Value) then
  begin
    if MSSQL then
      dmSQL.Query('SELECT COUNT(*) AS CNT FROM (SELECT TOP 1 * FROM STORITEV_KRITERIJ WHERE KONTO_ID = ' + QuotedStr(Trim(sqlStoritveNastKONTO_ID.Value)) + ') s', 'DBRECEPC')
    else
      dmSQL.Query('SELECT COUNT(*) AS CNT FROM STORITEV_KRITERIJ WHERE KONTO_ID = ' + QuotedStr(Trim(sqlStoritveNastKONTO_ID.Value)) + ' AND ROWNUM = 1', 'DBRECEPC');
    if dmSQL.SQL.Fields[0].AsInteger = 0 then
    begin
      if MessageDlg('Vnešen konto še ne obstaja v bazi!' + sLineBreak + sLineBreak +
                  'Ali želite nadaljevati z vnešenim kontom?', mtWarning, [mbYes,mbNo], 0) = mrNo then Abort;
    end;
  end;

  // Nov ID pri vnosu
  if sqlStoritveNast.State in [dsInsert] then
  begin
    dmSQL.Query('SELECT COALESCE(MAX(MICE_VIR_ID),0) + 1 FROM MICE_VIR', 'DBRECEPC');
    maxid := dmSQL.SQL.Fields[0].AsInteger;
    sqlStoritveNastMICE_VIR_ID .AsInteger := maxid;
  end;
end;

procedure TdmMICE.sqlTipAfterDelete(DataSet: TDataSet);
begin
  inherited;
  sqlTip.ApplyUpdates(-1);
  sqlTip.CommitUpdates;
end;

procedure TdmMICE.sqlTipAfterPost(DataSet: TDataSet);
begin
  inherited;
  sqlTip.ApplyUpdates(-1);
  sqlTip.CommitUpdates;

  // Osvežimo za plahto
  sqlTipPlahta.Close;
  sqlTipPlahta.Active := True;
end;

procedure TdmMICE.sqlTipBeforePost(DataSet: TDataSet);
var maxid: Integer;
begin
  inherited;

  // Kontrole
  if sqlTipNAZIV.AsString = '' then
  begin
    ShowMessage('Naziv tipa storitve je obvezen!');
    sqlTipNAZIV.FocusControl;
    Abort;
  end;

  // Nov ID pri vnosu
  if sqlTip.State in [dsInsert] then
  begin
    dmSQL.Query('SELECT COALESCE(MAX(MICE_TIP_ID),0) + 1 FROM MICE_TIP', 'DBRECEPC');
    maxid := dmSQL.SQL.Fields[0].AsInteger;
    sqlTipMICE_TIP_ID.AsInteger := maxid;
  end;
end;

procedure TdmMICE.sqlTipPostNastAfterDelete(DataSet: TDataSet);
begin
  inherited;
  sqlTipPostNast.ApplyUpdates(-1);
  sqlTipPostNast.CommitUpdates;
end;

procedure TdmMICE.sqlTipPostNastAfterPost(DataSet: TDataSet);
begin
  inherited;
  sqlTipPostNast.ApplyUpdates(-1);
  sqlTipPostNast.CommitUpdates;

  sqlTipPostNull.Close;
  sqlTipPostNull.Active := True;
end;

procedure TdmMICE.sqlTipPostNastBeforePost(DataSet: TDataSet);
var
  maxid: Integer;
begin
  inherited;

  // Kontrole
  if sqlTipPostNastNAZIV.AsString = '' then
  begin
    if MessageDlg('Vnesli ste prazen opis postaitve!' + sLineBreak + sLineBreak +
                  'Ali ste preprièani, želite nadaljevati z praznim opisom?', mtWarning, [mbYes,mbNo], 0) = mrNo then Abort;
  end;

  if sqlTipPostNast.State in [dsEdit, dsInsert] then
  begin
    if sqlTipPostNastSORT.AsString = '' then sqlTipPostNastSORT.AsInteger := 0;
  end;

  // Nov ID pri vnosu
  if sqlTipPostNast.State in [dsInsert] then
  begin
    dmSQL.Query('SELECT COALESCE(MAX(MICE_NASTAVITEV_AI),0) + 1 FROM MICE_NASTAVITVE', 'DBRECEPC');
    maxid := dmSQL.SQL.Fields[0].AsInteger;
    sqlTipPostNastMICE_NASTAVITEV_AI.AsInteger := maxid;
  end;
end;

function TdmMICE.VrniMICE_GL_AI: Integer;
begin
  sqlMICE_GL_AI.Close;
  sqlMICE_GL_AI.Active := True;
  Result := sqlMICE_GL_AI.Fields[0].AsInteger;
  sqlMICE_GL_AI.Close;
end;

function TdmMICE.VrniMICE_VR_AI: Integer;
begin
  sqlMICE_VR_AI.Close;
  sqlMICE_VR_AI.Active := True;
  Result := sqlMICE_VR_AI.Fields[0].AsInteger;
  sqlMICE_VR_AI.Close;
end;

function TdmMICE.VrniNazivPartnerja(pPartnerID: string): string;
begin
  if (pPartnerID = '') or (pPartnerID = '0')
  then Result := ''
  else begin
    sqlWork.Close;
    sqlWork.SQL.Text := 'SELECT NAZIV FROM PARTNER WHERE PARTNER_ID = ' + pPartnerID;
    sqlWork.Active := True;
    if sqlWork.RecordCount <> 0
      then Result := sqlWork.Fields[0].AsString
      else Result := '';
    sqlWork.Close;
  end;
end;

function TdmMICE.VrniDelovniNalogIdIzPogodbe(pPogodbaID: integer; var naziv: string): Integer;
begin
  naziv := '';
  Result := 0;
  if (pPogodbaID > 0) then
  begin
    sqlWork.Close;
    sqlWork.SQL.Text := 'SELECT POGODBA.DN_AI, DN_GL.DN_ID, DN_GL.NAZIV ' +
                        'FROM POGODBA ' +
                        'LEFT JOIN DN_GL ON DN_GL.DN_AI = POGODBA.DN_AI ' +
                        'WHERE POGODBA_ID = ' + IntToStr(pPogodbaID);
    sqlWork.Active := True;
    if sqlWork.RecordCount > 0 then
    begin
      Result := sqlWork.FieldByName('DN_AI').AsInteger;
      naziv := sqlWork.FieldByName('DN_ID').AsString + '-' + sqlWork.FieldByName('NAZIV').AsString;
    end;
    sqlWork.Close;
  end;
end;

function TdmMICE.VrniNazivPogodbe(pPogodbaID: integer; var pSkbnikID,  pSkbnikNaziv: string): string;
begin
  Result := '';

  if (pPogodbaID > 0) then
  begin
    sqlWork.Close;
    sqlWork.SQL.Text := 'SELECT KON_OSEBA, POGODBA.OSEBA_ID, OSEBJE.NAZIV FROM POGODBA LEFT JOIN OSEBJE ON POGODBA.OSEBA_ID = OSEBJE.OSEBA_ID WHERE POGODBA_ID = ' + IntToStr(pPogodbaID);
    sqlWork.Active := True;
    if sqlWork.RecordCount > 0 then
    begin
      Result := sqlWork.Fields[0].AsString;
      pSkbnikID := sqlWork.Fields[1].AsString;
      pSkbnikNaziv := sqlWork.Fields[2].AsString;
    end;
    sqlWork.Close;
  end;
end;

procedure TdmMICE.VrniDelovniNalog(pDN_AI: integer; var dn_id, dn_naziv: string);
begin
  dn_id := '';
  dn_naziv := '';
  if (pDN_AI > 0) then
  begin
    sqlWork.Close;
    sqlWork.SQL.Text := 'SELECT DN_AI, DN_ID, NAZIV ' +
                        'FROM DN_GL ' +
                        'WHERE DN_AI = ' + IntToStr(pDN_AI);
    sqlWork.Active := True;
    if sqlWork.RecordCount > 0 then
    begin
      dn_id := sqlWork.FieldByName('DN_ID').AsString;
      dn_naziv := sqlWork.FieldByName('NAZIV').AsString;
    end;
    sqlWork.Close;
  end;
end;

procedure TdmMICE.NaloziVir(pTipID: string);
begin
  sqlVir.Close;
  if (pTipID <> '') and (pTipID <> '0') then
  begin
    sqlVir.ParamByName('MICE_TIP_ID').AsInteger := StrToInt(pTipID);
    sqlVir.Active := True;
  end;

end;

procedure TdmMICE.NaloziVirZaPlahto(pTipID: string; pDestinacijaID: Integer);
begin
  sqlVirPlahta.Close;
  if (pTipID <> '') and (pTipID <> '0') then
  begin
    sqlVirPlahta.ParamByName('MICE_TIP_ID').AsInteger := StrToInt(pTipID);
    sqlVirPlahta.ParamByName('DESTINACIJA_ID').AsInteger := pDestinacijaID;
    sqlVirPlahta.Active := True;
  end;

end;

function TdmMICE.VrniDestinacijoIzStrm(pSTRM: integer): Integer;
var
  dmqryWork: TdmSQL;
begin
  dmqryWork := TdmSQL.Create(nil);
  dmqryWork.Query('SELECT DS.DESTINACIJA_ID FROM STR_MESTO SM ' +
                  'LEFT JOIN DESTINACIJE DS ON SM.FIRMA = DS.FIRMA ' +
                  'WHERE SM.STR_MESTO_ID = ' + IntToStr(pSTRM), 'dbRecepc');

  if not dmqryWork.Prazno
    then Result := dmqryWork.SQL.Fields[0].AsInteger
    else Result := 0;
  dmqryWork.SQL.Close;
  //dmqryWork := nil;
end;

procedure TdmMICE.NaloziLokacijo(pStrmID: string; pDestinacijaID: string; pPrikaziVse: Boolean);
begin
  sqlLokacija.Close;
  if pPrikaziVse then
  begin
    sqlLokacija.SQL.Text := 'SELECT * FROM MICE_LOKACIJA WHERE COALESCE(V_UPORABI,0) = 1 AND (DESTINACIJA_ID = 0 OR DESTINACIJA_ID = :DESTINACIJA_ID)';
    sqlLokacija.ParamByName('DESTINACIJA_ID').AsInteger := StrToInt(pDestinacijaID);
    sqlLokacija.Active := True;
  end else
  begin
    sqlLokacija.SQL.Text := 'SELECT * FROM MICE_LOKACIJA WHERE COALESCE(V_UPORABI,0) = 1 AND STRM_ID = :STRM_ID';
    if (pStrmID <> '') and (pStrmID <> '0') then
    begin
      sqlLokacija.ParamByName('STRM_ID').AsInteger := StrToInt(pStrmID);
      sqlLokacija.Active := True;
    end;
  end;

end;


procedure TdmMICE.PosodobiCasVGlaviKongresa(pMICEGL_AI: Integer);
begin
  dmMICE.sqlWork.Close;
  dmMICE.sqlWork.SQL.Text := 'UPDATE MICE_GL ' +
                              'SET DATUM_URA_OD = (SELECT MIN(DATUM_URA_OD) FROM MICE_VR WHERE MICEGL_AI = :MICEGL_AI), ' +
                              'DATUM_URA_DO = (SELECT MAX(DATUM_URA_DO) FROM MICE_VR WHERE MICEGL_AI = :MICEGL_AI) ' +
                              'WHERE MICEGL_AI = :MICEGL_AI';
  dmMICE.sqlWork.ParamByName('MICEGL_AI').AsInteger := pMICEGL_AI;
  dmMICE.sqlWork.ExecSQL;

end;

procedure TdmMICE.VrniMinMaxCasDogodkaIzStoritev(pMICEGL_AI: Integer; var pDatumUraOd, pDatumUraDo: TDateTime);
begin
  pDatumUraOd := 0;
  pDatumUraDo := 0;
  dmMICE.sqlWork.Close;
  dmMICE.sqlWork.SQL.Text := 'SELECT MIN(DATUM_URA_OD) AS DMIN, MAX(DATUM_URA_DO) AS DMAX FROM MICE_VR WHERE MICEGL_AI = :MICEGL_AI';
  dmMICE.sqlWork.ParamByName('MICEGL_AI').AsInteger := pMICEGL_AI;
  dmMICE.sqlWork.Active := True;
  if dmMICE.sqlWork.REcordCount > 0 then
  begin
    pDatumUraOd := dmMICE.sqlWork.Fields[0].AsDateTime;
    pDatumUraDo := dmMICE.sqlWork.Fields[1].AsDateTime;
  end;
  dmMICE.sqlWork.Close;
end;

//function TdmMICE.KontrolaCasaVGlaviGledeNaStoritev(pStoritevAI: Integer): Boolean;
//begin
//  dmMICE.sqlWork.Close;
//  dmMICE.sqlWork.SQL.Text := 'UPDATE MICE_GL ' +
//                              'SET DATUM_URA_OD = (SELECT MIN(DATUM_URA_OD) FROM MICE_VR WHERE MICEGL_AI = :MICEGL_AI), ' +
//                              'DATUM_URA_DO = (SELECT MAX(DATUM_URA_DO) FROM MICE_VR WHERE MICEGL_AI = :MICEGL_AI) ' +
//                              'WHERE MICEGL_AI = :MICEGL_AI';
//  dmMICE.sqlWork.ParamByName('MICEGL_AI').AsInteger := pMICEGL_AI;
//  dmMICE.sqlWork.ExecSQL;
//
//end;

procedure TdmMICE.PobrisiStoritve(pMICEGL_AI: Integer);
var
  sqlTemp: TFDQuery;
begin
  sqlTemp := TFDQuery.Create(nil);
  sqlTemp.ConnectionName := 'DBRECEPC';

  sqlTemp.SQL.Text := 'DELETE FROM MICE_VR WHERE MICEGL_AI = :MICEGL_AI' ;
  sqlTemp.ParamByName('MICEGL_AI').AsInteger := pMICEGL_AI;
  sqlTemp.ExecSQL;
  sqlTemp.Close;
  sqlTemp.Free;
end;

procedure TdmMICE.KopirajStoritve(pIz_MICEGL_AI, pV_MICEGL_AI: Integer);
var
  sqlTemp, sqlIns: TFDQuery;
  fldList: TStringList;
  i, nextvr_ai: Integer;
  sql: string;
begin
  sqlTemp := TFDQuery.Create(nil);
  sqlTemp.ConnectionName := 'DBRECEPC';

  sqlIns := TFDQuery.Create(nil);
  sqlIns.ConnectionName := 'DBRECEPC';

  // Pridobimo vsa polja
  sqlTemp.SQL.Text := 'SELECT * FROM MICE_VR WHERE MICEGL_AI = :MICEGL_AI' ;
  sqlTemp.ParamByName('MICEGL_AI').AsInteger := pIz_MICEGL_AI;
  sqlTemp.Active := True;

  fldList := TStringList.Create;
  for i := 0 to sqlTemp.FieldCount -1 do
  begin
    fldList.Append(sqlTemp.Fields[i].FieldName);
  end;

  sqlTemp.First;
  while not sqlTemp.Eof do
  begin
    // Sestavimo insert stavek s selectom
    sql := 'INSERT INTO MICE_VR (';
    for i := 0 to fldList.Count - 1 do
    begin
      if i > 0 then sql := sql + ',';
      sql := sql + fldList[i];
    end;
    sql := sql + ') ';
    sql := sql + 'SELECT ';
    for i := 0 to fldList.Count - 1 do
    begin
      if i > 0 then sql := sql + ',';
      if fldList[i] = 'MICEGL_AI' then
      begin
        sql := sql + IntToStr(pV_MICEGL_AI)
      end
      else if fldList[i] = 'MICEVR_AI' then
      begin
        nextvr_ai := VrniMICE_VR_AI;
        sql := sql + IntToStr(nextvr_ai)
      end
      else sql := sql + fldList[i];
    end;
    sql := sql + ' FROM MICE_VR WHERE MICEVR_AI =' + sqlTemp.FieldByName('MICEVR_AI').AsString;

    sqlIns.SQL.Clear;
    sqlIns.SQL.Text := sql;
    sqlIns.ExecSQL;

    sqlTemp.Next;
  end;

  sqlTemp.Close;
  sqlTemp.Free;
  sqlIns.Close;
  sqlIns.Free;
end;

procedure TdmMICE.PripraviNastavitveStoritve(pTipStoritve: Variant);
var
  sql, sqlWhere: string;
begin
  sqlWhere := '';
  // Izbrani obrati  - kometirano ker v nastavitvah naj bodo vsi obrati
//  if sqlIzbraniObrati_predloga <> '' then
//  begin
//    sqlWhere := ' STRM_ID IN (' + sqlIzbraniObrati_predloga + ') ';
//  end;

  // Izbrani tip storitve (VIR)
  if (pTipStoritve <> Null) and (pTipStoritve > 0) then
  begin
    if sqlWhere <> '' then sqlWhere := sqlWhere + ' AND ';
    sqlWhere := sqlWhere + ' MICE_TIP_ID =  ' + IntToStr(pTipStoritve);
  end;

  sql := sqlStoritveNast_predloga;
  if sqlWhere <> '' then sql := sql + ' WHERE ' + sqlWhere;

  sqlStoritveNast.Close;
  sqlStoritveNast.SQL.Text := sql;
  sqlStoritveNast.Active := True;

end;

procedure TdmMICE.PripraviNastavitveLokacija(pTipStrmID: Variant);
var
  sql, sqlWhere: string;
begin
  sqlWhere := '';
  // Izbrani obrati
  if sqlIzbraniObrati_predloga <> '' then
  begin
    sqlWhere := ' STRM_ID IN (' + sqlIzbraniObrati_predloga + ') ';
  end;

  // Izbrani tip storitve (VIR)
  if (pTipStrmID <> Null) and (pTipStrmID > 0) then
  begin
    if sqlWhere <> '' then sqlWhere := sqlWhere + ' AND ';
    sqlWhere := sqlWhere + ' STRM_ID =  ' + IntToStr(pTipStrmID);
  end;

  sql := sqlLokacijaNast_predloga;
  if sqlWhere <> '' then sql := sql + ' WHERE ' + sqlWhere;

  sqlLokacijaNast.Close;
  sqlLokacijaNast.SQL.Text := sql;
  sqlLokacijaNast.Active := True;

end;

procedure TdmMICE.PripraviNastavitveTipPostavitve(pTipStrmID: Variant);
//var
//  sql, sqlWhere: string;
begin
// Za enkat brez omejitve obratov

//  sqlWhere := '';
//  // Izbrani obrati
//  if sqlIzbraniObrati_predloga <> '' then
//  begin
//    sqlWhere := ' STRM_ID IN (' + sqlIzbraniObrati_predloga + ') ';
//  end;
//
//  // Izbrani tip storitve (VIR)
//  if (pTipStrmID <> Null) and (pTipStrmID > 0) then
//  begin
//    if sqlWhere <> '' then sqlWhere := sqlWhere + ' AND ';
//    sqlWhere := sqlWhere + ' STRM_ID =  ' + IntToStr(pTipStrmID);
//  end
//  else sqlWhere := sqlWhere + ' OR 0 = 0 ';

//  sql := sqlTipPostNast_predloga;
//  if sqlWhere <> '' then sql := sql + ' AND ' + sqlWhere;

  sqlTipPostNast.Close;
  //sqlTipPostNast.SQL.Text := sql;
  sqlTipPostNast.SQL.Text := sqlTipPostNast_predloga;
  sqlTipPostNast.Active := True;

end;

function TdmMICE.VrniTipIzTipaStoritve(pTipStor: Variant): Integer;
var
  dmqryWork: TdmSQL;
begin
  if (pTipStor = Null) //or
//      (pTipStor = '') or
//      (pTipStor = '0')
      then Result := 0
  else begin
    dmqryWork := TdmSQL.Create(nil);
    dmqryWork.Query('SELECT TIP FROM MICE_TIP WHERE MICE_TIP_ID = ' + IntToStr(Integer(pTipStor)), 'DBRECEPC');
    if not dmqryWork.Prazno
      then Result := dmqryWork.SQL.Fields[0].AsInteger
      else Result := 0;
    FreeAndNil(dmqryWork);
  end;
end;

function TdmMICE.PocistiHTML(pHTML: WideString): WideString;
var
  s: WideString;
begin
  s := pHTML;

  // Poèisti podvojene body, ki jih html editor vèasih ustvari
  while Pos(WideString('<body><body>'), s) > 0 do StrFunc.ReplaceWide(S,'<body><body>', '', false);
  while Pos(WideString('</body></body>'), s) > 0 do StrFunc.ReplaceWide(S,'</body></body>', '', false);

  Result := s;
end;


function TdmMICE.PremakniDogodekMedPogodbami(pMiceGl, pIzPogodbe, pNaPogodbo: Integer): string;
var
  smFilter, sql: string;
  dmqryStoritve, dmqryKontrola, dmqryNewPOgodba: TdmSQL;
  skrbnik, dn_ai, partner_new, placnik_new: Integer;
  storitveDrugiPlacnik, odg: Boolean;
begin
  // INIT
  placnik_new := 0;
  partner_new := 0;
  dn_ai := 0;
  skrbnik := 0;

  // Kontrola stroškovnim mest na storitvah
  dmqryNewPOgodba := TdmSQL.Create(nil);
  dmqryNewPOgodba.Query('SELECT PG.OCE_STRM_ID, PG.OSEBA_ID, PG.DN_AI, PG.POG_PARTNER_ID, PG.NAR_PARTNER_ID FROM POGODBA PG WHERE PG.POGODBA_ID = ' + IntToStr(pNaPogodbo), 'DBRECEPC');
  if not dmqryNewPOgodba.Prazno then
  begin

    skrbnik := dmqryNewPOgodba.SQL.FieldByName('OSEBA_ID').AsInteger;
    dn_ai := dmqryNewPOgodba.SQL.FieldByName('DN_AI').AsInteger;
    partner_new := dmqryNewPOgodba.SQL.FieldByName('POG_PARTNER_ID').AsInteger;
    placnik_new := dmqryNewPOgodba.SQL.FieldByName('NAR_PARTNER_ID').AsInteger;
    if placnik_new = 0 then placnik_new := partner_new;

    if (dmqryNewPOgodba.SQL.FieldByName('OCE_STRM_ID').AsInteger > 0)
      then smFilter := ' AND (MVR.DESTINACIJA_ID = 0 OR MVR.DESTINACIJA_ID = ' + dmqryNewPOgodba.SQL.Fields[0].AsString + ') '
      else
    begin
      // Drugaèe omejimo glede na nastavitev v iniju
      if(Destinacija_prm > 0) then // and (CentralnoUPR_prm = False)  then
      begin
        smFilter :=  ' AND (MVR.DESTINACIJA_ID = 0 OR MVR.DESTINACIJA_ID = ' + IntToStr(Destinacija_prm) + ') ';
      end else if (UrejanjeSamoDolocenihDestinacijSeznam_prm <> '') and (UrejanjeSamoDolocenihDestinacijSeznam_prm <> '0') then
      begin
        smFilter :=  ' AND (MVR.DESTINACIJA_ID = 0 OR MVR.DESTINACIJA_ID IN (' + UrejanjeSamoDolocenihDestinacijSeznam_prm + ')) ';
      end;
    end;
  end;

  storitveDrugiPlacnik := False;
  dmqryStoritve := TdmSQL.Create(nil);
  dmqryStoritve.Query('SELECT MICE_VIR_ID, NAZIV, PARTNER_ID, PLACNIK_ID FROM MICE_VR WHERE MICEGL_AI = ' + IntToStr(pMiceGl), 'DBRECEPC');
  if not dmqryStoritve.Prazno then
  begin
    while not dmqryStoritve.SQL.Eof  do
    begin
      dmqryKontrola := TdmSQL.Create(nil);
      dmqryKontrola.Query('SELECT MVR.MICE_VIR_ID, MVR.NAZIV, MVR.DESTINACIJA_ID ' +
                          'FROM MICE_VIR MVR ' +
                          ' WHERE MVR.MICE_VIR_ID = ' + dmqryStoritve.SQL.FieldByName('MICE_VIR_ID').AsString + smFilter, 'DBRECEPC');
      if dmqryKontrola.Prazno then
      begin
        ShowMessage('Storitev ' + dmqryStoritve.SQL.FieldByName('MICE_VIR_ID').AsString + '-' + dmqryStoritve.SQL.FieldByName('NAZIV').AsString + ' ni na voljo v pogodbi ' + IntToStr(pNaPogodbo) + '!');
        Result := 'NAPAKA';
        Abort;
      end;


      if storitveDrugiPlacnik = False then
      begin
        if dmqryStoritve.SQL.FieldByName('PARTNER_ID').AsInteger <> dmqryStoritve.SQL.FieldByName('PLACNIK_ID').AsInteger
          then storitveDrugiPlacnik := True;
      end;

      dmqryStoritve.SQL.Next;
    end;
  end;

  // PARTNER:
  //  na glavi in storitvah se nastavi iz nove pogodbe
  // PLAÈNIK
  // - na storitvah - èe je prejšnji plaènik enak kot plaènik prejšnjemu plaèniku v glavi nastavi plaènika iz nove pogodbe

  odg := True;
  if storitveDrugiPlacnik then
  begin
    odg := (MessageDlg('Na glavi dogodka se bosta spremenila Partner in Plaènik, na storitvah se bo spremenil Partner.' + sLineBreak +
                       'Ali želiš, da se na vseh storitvah Plaènik izenaèi z novim Partnerjem?', mtConfirmation, mbYesNo, 0) = mrYes);
  end;

  // update gl, vr, placila , rezerv_dokumenti, posilj_dok
  dmBazeRos.dbRecepcija.StartTransaction;
  try
    dmSQL.Exec('UPDATE REZERV_POSILJ_DOK SET POGODBA_ID = ' + IntToStr(pNaPogodbo) + ' WHERE POGODBA_ID = ' + IntToStr(pIzPogodbe) + ' AND MICEGL_AI = ' + IntToStr(pMiceGl) + ' AND REZERVACIJA_ID = 0', 'DBRECEPC');
    dmSQL.Exec('UPDATE REZERV_DOKUMENTI SET POGODBA_ID = ' + IntToStr(pNaPogodbo) + ' WHERE POGODBA_ID = ' + IntToStr(pIzPogodbe) + ' AND MICEGL_AI = ' + IntToStr(pMiceGl) + ' AND REZERVACIJA_ID = 0', 'DBRECEPC');
    dmSQL.Exec('UPDATE MICE_PLACILA SET POGODBA_ID = ' + IntToStr(pNaPogodbo) + ' WHERE POGODBA_ID = ' + IntToStr(pIzPogodbe) + ' AND MICEGL_AI = ' + IntToStr(pMiceGl), 'DBRECEPC');

    sql := 'UPDATE MICE_VR SET POGODBA_ID = ' + IntToStr(pNaPogodbo) + ', PARTNER_ID = '+  IntToStr(partner_new);
    if odg then sql := sql + ', PLACNIK_ID = '+  IntToStr(placnik_new);
    sql := sql + ' WHERE POGODBA_ID = ' + IntToStr(pIzPogodbe) + ' AND MICEGL_AI = ' + IntToStr(pMiceGl);
    dmSQL.Exec(sql, 'DBRECEPC');
    //dmSQL.Exec('UPDATE MICE_VR SET POGODBA_ID = ' + IntToStr(pNaPogodbo) + ', PARTNER_ID = '+  IntToStr(partner_new) + ' WHERE POGODBA_ID = ' + IntToStr(pIzPogodbe) + ' AND MICEGL_AI = ' + IntToStr(pMiceGl), 'DBRECEPC');

    dmSQL.Exec('UPDATE MICE_GL SET POGODBA_ID = ' + IntToStr(pNaPogodbo) + ', PARTNER_ID = '+  IntToStr(partner_new) +
                                  ', PLACNIK_ID = '+  IntToStr(placnik_new) +', OSEBA_ID = ' + IntToStr(skrbnik) +
                                  ' WHERE POGODBA_ID = ' + IntToStr(pIzPogodbe) + ' AND MICEGL_AI = ' + IntToStr(pMiceGl), 'DBRECEPC');

    if dn_ai > 0 then
    begin
      dmSQL.Exec('UPDATE DN_GL SET OSEBA_ID = ' + IntToStr(skrbnik) + ' WHERE DN_AI = ' + IntToStr(dn_ai), 'DBRECEPC');
      dmSQL.Exec('UPDATE MICE_GL SET DN_ID = ' + IntToStr(dn_ai) + ' WHERE POGODBA_ID = ' + IntToStr(pNaPogodbo) + ' AND MICEGL_AI = ' + IntToStr(pMiceGl), 'DBRECEPC');
    end else
    begin
      dmSQL.Exec('UPDATE MICE_GL SET DN_ID = NULL WHERE POGODBA_ID = ' + IntToStr(pNaPogodbo) + ' AND MICEGL_AI = ' + IntToStr(pMiceGl), 'DBRECEPC');
    end;
    PosodobiMiceGlPlacnike(pMiceGl);

    dmBazeRos.dbRecepcija.Commit;
  except
    on E: Exception do
    begin
      ShowMessage(E.Message);
      Result := 'Napaka:' + E.Message;
      dmBazeRos.dbRecepcija.Rollback;
    end;
  end;
  Result := 'OK';
end;

function TdmMICE.KopirajDogodekMedPogodbami(pMiceGl, pIzPogodbe, pNaPogodbo: Integer): string;
var
  smFilter, sql: string;
  dmqryStoritve, dmqryKontrola, dmqryNewPOgodba: TdmSQL;
  skrbnik, dn_ai, partner_old, partner_new, placnik_old, placnik_new: Integer;
  storitveDrugiPlacnik, odg: Boolean;

  dmqryGl, dmqryVr: TdmSQL;
  gl_ai, vr_ai: Integer;
  sqlFnd, sqlUpd: TFDQuery;
  pogodba_start, pogodba_end, gl_start, gl_new_start, vr_start, vr_end, timeStart, timeEnd, timeStartNew, timeEndNew, maxTimeEnd: TDateTime;
  diff, diff_days_gl, diff_days_vr: Int64;
begin
  vr_start := 0;

  // Kontrola stroškovnim mest na storitvah
  dmqryNewPOgodba := TdmSQL.Create(nil);
  dmqryNewPOgodba.Query('SELECT PG.OCE_STRM_ID, PG.OSEBA_ID, PG.DN_AI, PG.POG_PARTNER_ID, PG.NAR_PARTNER_ID, PG.DAT_VELJ_OD, PG.DAT_VELJ_DO FROM POGODBA PG WHERE PG.POGODBA_ID = ' + IntToStr(pNaPogodbo), 'DBRECEPC');
  if not dmqryNewPOgodba.Prazno then
  begin

    skrbnik := dmqryNewPOgodba.SQL.FieldByName('OSEBA_ID').AsInteger;
    dn_ai := dmqryNewPOgodba.SQL.FieldByName('DN_AI').AsInteger;
    partner_new := dmqryNewPOgodba.SQL.FieldByName('POG_PARTNER_ID').AsInteger;
    placnik_new := dmqryNewPOgodba.SQL.FieldByName('NAR_PARTNER_ID').AsInteger;
    pogodba_start := dmqryNewPOgodba.SQL.FieldByName('DAT_VELJ_OD').AsDateTime;
    pogodba_end := dmqryNewPOgodba.SQL.FieldByName('DAT_VELJ_DO').AsDateTime;
    if placnik_new = 0 then placnik_new := partner_new;

    if (dmqryNewPOgodba.SQL.FieldByName('OCE_STRM_ID').AsInteger > 0)
      then smFilter := ' AND (MVR.DESTINACIJA_ID = 0 OR MVR.DESTINACIJA_ID = ' + dmqryNewPOgodba.SQL.Fields[0].AsString + ') '
      else
    begin
      // Drugaèe omejimo glede na nastavitev v iniju
      if(Destinacija_prm > 0) then // and (CentralnoUPR_prm = False)  then
      begin
        smFilter :=  ' AND (MVR.DESTINACIJA_ID = 0 OR MVR.DESTINACIJA_ID = ' + IntToStr(Destinacija_prm) + ') ';
      end else if (UrejanjeSamoDolocenihDestinacijSeznam_prm <> '') and (UrejanjeSamoDolocenihDestinacijSeznam_prm <> '0') then
      begin
        smFilter :=  ' AND (MVR.DESTINACIJA_ID = 0 OR MVR.DESTINACIJA_ID IN (' + UrejanjeSamoDolocenihDestinacijSeznam_prm + ')) ';
      end;
    end;
  end else
  begin
    ShowMessage('NAPAKA: Ciljna pogodba ne obstaja!');
    Result := 'NAPAKA';
    Exit;
  end;

  // Kontrola ali imajo storitve drugega plaènika kot je partner
  storitveDrugiPlacnik := False;
  dmqryStoritve := TdmSQL.Create(nil);
  dmqryStoritve.Query('SELECT MICE_VIR_ID, NAZIV, PARTNER_ID, PLACNIK_ID, DATUM_URA_OD FROM MICE_VR WHERE MICEGL_AI = ' + IntToStr(pMiceGl), 'DBRECEPC');
  if not dmqryStoritve.Prazno then
  begin
    while not dmqryStoritve.SQL.Eof  do
    begin
      dmqryKontrola := TdmSQL.Create(nil);
      dmqryKontrola.Query('SELECT MVR.MICE_VIR_ID, MVR.NAZIV, MVR.DESTINACIJA_ID ' +
                          'FROM MICE_VIR MVR ' +
                          ' WHERE MVR.MICE_VIR_ID = ' + dmqryStoritve.SQL.FieldByName('MICE_VIR_ID').AsString + smFilter, 'DBRECEPC');
      if dmqryKontrola.Prazno then
      begin
        ShowMessage('Storitev ' + dmqryStoritve.SQL.FieldByName('MICE_VIR_ID').AsString + '-' + dmqryStoritve.SQL.FieldByName('NAZIV').AsString + ' ni na voljo v pogodbi ' + IntToStr(pNaPogodbo) + '!' + sLineBreak +
                    'Kopiranje je prekinjeno!');
        Result := 'NAPAKA';
        Abort;
      end;

      if storitveDrugiPlacnik = False then
      begin
        if dmqryStoritve.SQL.FieldByName('PARTNER_ID').AsInteger <> dmqryStoritve.SQL.FieldByName('PLACNIK_ID').AsInteger
          then storitveDrugiPlacnik := True;
      end;

      // Najdemo najnižji datum storitve
      if vr_start = 0
        then vr_start := dmqryStoritve.SQL.FieldByName('DATUM_URA_OD').AsDateTime
        else if (vr_start > dmqryStoritve.SQL.FieldByName('DATUM_URA_OD').AsDateTime) then vr_start := dmqryStoritve.SQL.FieldByName('DATUM_URA_OD').AsDateTime;

      dmqryStoritve.SQL.Next;
    end;
  end;

  // PARTNER:
  //  na glavi in storitvah se nastavi iz nove pogodbe
  // PLAÈNIK
  // - na storitvah - èe je prejšnji plaènik enak kot plaènik prejšnjemu plaèniku v glavi nastavi plaènika iz nove pogodbe

  odg := True;
  if storitveDrugiPlacnik then
  begin
    odg := (MessageDlg('Na glavi dogodka se bosta spremenila Partner in Plaènik, na storitvah se bo spremenil Partner.' + sLineBreak +
                       'Ali želiš, da se na vseh storitvah Plaènik izenaèi z novim Partnerjem?', mtConfirmation, mbYesNo, 0) = mrYes);
  end;

  dmqryGl := TdmSQL.Create(nil);
  dmqryGl.Query('SELECT DATUM_URA_OD FROM MICE_GL WHERE MICEGL_AI = ' + IntToStr(pMiceGl), 'DBRECEPC');
  if not dmqryGl.Prazno then
  begin
    gl_start := dmqryGl.SQL.Fields[0].AsDateTime;
  end else
  begin
    ShowMessage('NAPAKA: Izvorna glava dogodka ne obstaja!');
    Result := 'NAPAKA';
    Exit;
  end;
  FreeAndNil(dmqryGl);

  // Èe je tukaj vr_start=0 potem ni storitev -> nastavimo od glave dogodka
  if vr_start = 0 then vr_start := gl_start;

  // update gl, vr
  dmBazeRos.dbRecepcija.StartTransaction;
  try

    gl_ai := VrniMICE_GL_AI;
    sql :=  'INSERT INTO MICE_GL ( ' +
               'MICEGL_AI , NAZIV, JEZIKOVNA_SKUPINA, ' +
               'DATUM_URA_OD, DATUM_URA_DO, POGODBA_ID, ' +
               'OSEBA_ID, PARTNER_ID, PLACNIK_ID, ' +
               'DN_ID, STATUS, BARVA, ' +
               'KON_OSEBA, KON_EMAIL, KON_TEL, ' +
               'PRIKAZ_NA_PLAHTI_DANE, DATUM_OPCIJE, ST_OSEB, ' +
               'OPOMBA, STRM_ID, OPOMBA2) ' +
            'SELECT ' +
               IntToStr(gl_ai) + ', NAZIV, JEZIKOVNA_SKUPINA, ' +
               'DATUM_URA_OD, DATUM_URA_DO,  ' + IntToStr(pNaPogodbo) + ', ' +
               IntToStr(skrbnik) + ', ' + IntToStr(partner_new) + ', ';

     if odg
      then sql := sql + IntToStr(placnik_new) + ', '
      else sql := sql + 'PLACNIK_ID, ';

     sql :=  sql + 'NULL, STATUS, BARVA, ' +
               'KON_OSEBA, KON_EMAIL, KON_TEL, ' +
               'PRIKAZ_NA_PLAHTI_DANE, DATUM_OPCIJE, ST_OSEB, ' +
               'OPOMBA, STRM_ID, OPOMBA2 ' +
            'FROM MICE_GL ' +
            'WHERE MICEGL_AI = ' + IntToStr(pMiceGl);

    dmSQL.Exec(sql, 'DBRECEPC');

    dmqryStoritve.Query('SELECT * FROM MICE_VR WHERE MICEGL_AI = ' + IntToStr(pMiceGl), 'DBRECEPC');
    if not dmqryStoritve.Prazno then
    begin
      while not dmqryStoritve.SQL.Eof  do
      begin
        vr_ai := VrniMICE_VR_AI;

        sql := 'INSERT INTO MICE_VR ( ' +
                 'MICEGL_AI, MICEVR_AI, MICE_VIR_ID, ' +
                 'MICE_TIP_ID, NAZIV, DATUM_URA_OD, ' +
                 'DATUM_URA_DO, STRM_ID, MICE_LOKACIJA_ID, ' +
                 'KOLICINA, CENA, POPUST_PROCENT, ' +
                 'POPUST_ZNESEK, ZNESEK, TARIFA_ID, ' +
                 'POGODBA_ID, PARTNER_ID, PLACNIK_ID, ' +
                 'OSEBA_ID, DATUM_KREIRANJA, SPREMENIL_ID, ' +
                 'DATUM_SPREMEMBE, OPOMBA, PONUDBA_DANE, ' +
                 'FAKTURA_DANE, FAKTURA_ID, TIP_POSTAVITVE, ' +
                 'PREJEMNIKI, DN_DANE, V_UPORABI, ' +
                 'STEVILO, ENOTA, OPOMBA2) ' +
              'SELECT ' +
                 IntToStr(gl_ai) + ', ' + IntToStr(vr_ai) + ', MICE_VIR_ID, ' +
                 'MICE_TIP_ID, NAZIV, DATUM_URA_OD, ' +
                 'DATUM_URA_DO, STRM_ID, MICE_LOKACIJA_ID, ' +
                 'KOLICINA, CENA, POPUST_PROCENT, ' +
                 'POPUST_ZNESEK, ZNESEK, TARIFA_ID, ' +
                 IntToStr(pNaPogodbo) + ', ' + IntToStr(partner_new) + ', ' +  IntToStr(placnik_new) + ', ' +
                 IntToStr(skrbnik) +', DATUM_KREIRANJA, SPREMENIL_ID, ' +
                 'DATUM_SPREMEMBE, OPOMBA, PONUDBA_DANE, ' +
                 'FAKTURA_DANE, NULL, TIP_POSTAVITVE, ' +
                 'PREJEMNIKI, DN_DANE, V_UPORABI, ' +
                 'STEVILO, ENOTA, OPOMBA2 ' +
              'FROM MICE_VR WHERE MICEGL_AI = ' + IntToStr(pMiceGl) + ' AND MICEVR_AI = ' + dmqryStoritve.SQL.FieldByName('MICEVR_AI').AsString ;

        dmSQL.Exec(sql, 'DBRECEPC');

        dmqryStoritve.SQL.Next;
      end;
      PosodobiMiceGlPlacnike(gl_ai);
    end;

    // Ugotovimo ali je poteben premik glave in storitev glede na zaèetni datum nove pogodbe
    maxTimeEnd := 0;
    //diff_gl := MinutesBetween(Trunc(gl_start), pogodba_start);
    diff_days_gl := DaysBetween(Trunc(gl_start), pogodba_start);
    // MinutesBetween vrne samo razliko, ne pa tudi +/- zato je treba roèno nastavit
    if Trunc(gl_start) > pogodba_start
      then diff_days_gl := diff_days_gl * -1;

    //diff_vr := MinutesBetween(Trunc(vr_start), pogodba_start);
    diff_days_vr := DaysBetween(Trunc(vr_start), pogodba_start);
    // MinutesBetween vrne samo razliko, ne pa tudi +/- zato je treba roèno nastavit
    if Trunc(vr_start) > pogodba_start
      then diff_days_vr := diff_days_vr * -1;

    dmSQL.Query('SELECT * FROM MICE_VR WHERE MICEGL_AI = ' + IntToStr(gl_ai), 'DBRECEPC');

    if (diff_days_gl <> 0) or (diff_days_vr <> 0) then
    begin
      if MessageDlg('Zaèetni èas dogodka se razlikuje od zaèetnega èasa pogodbe!' + sLineBreak + sLineBreak +
                    'Ali želite premakniti èas dogodka, da bo usklajen z pogodbo?', mtWarning,[mbYes,mbNo],0) = mrYes then
      begin
        sqlFnd := TFDQuery.Create(nil);
        sqlFnd.ConnectionName := 'DBRECEPC';
        sqlUpd := TFDQuery.Create(nil);
        sqlUpd.ConnectionName := 'DBRECEPC';

        sqlFnd.SQL.Text := 'SELECT DATUM_URA_OD, DATUM_URA_DO FROM MICE_VR WHERE MICEVR_AI = :MICEVR_AI';
        sqlUpd.SQL.Text := 'UPDATE MICE_VR SET DATUM_URA_OD = :DATUM_URA_OD, DATUM_URA_DO = :DATUM_URA_DO, DATUM_SPREMEMBE = :DATUM_SPREMEMBE, SPREMENIL_ID = :SPREMENIL_ID WHERE MICEVR_AI = :MICEVR_AI';

        while not dmSQL.SQL.Eof do
        begin
          sqlFnd.Close;
          sqlFnd.ParamByName('MICEVR_AI').AsInteger := dmSQL.SQL.FieldByName('MICEVR_AI').AsInteger;
          sqlFnd.Active := True;
          if sqlFnd.RecordCount > 0 then
          begin

            timeStartNew := IncDay(sqlFnd.FieldByName('DATUM_URA_OD').AsDateTime, diff_days_vr);
            timeEndNew := IncDay(sqlFnd.FieldByName('DATUM_URA_DO').AsDateTime, diff_days_vr);

            sqlUpd.Close;
            sqlUpd.ParamByName('MICEVR_AI').AsInteger := dmSQL.SQL.FieldByName('MICEVR_AI').AsInteger;
            sqlUpd.ParamByName('DATUM_URA_OD').AsDateTime := timeStartNew;
            sqlUpd.ParamByName('DATUM_URA_DO').AsDateTime := timeEndNew;
            sqlUpd.ParamByName('DATUM_SPREMEMBE').AsDateTime := Now;
            sqlUpd.ParamByName('SPREMENIL_ID').AsInteger := tekocaoseba;
            sqlUpd.ExecSQL;

          end;
          dmSQL.SQL.Next;
        end;

        // Premaknemo glavo dogodka - uporabimo zaèetni in konèni èas od storitev. Èe ne obstajajo pa od pogodbe
        dmqryVr := TdmSQL.Create(nil);
        dmqryVr.Query('SELECT MIN(DATUM_URA_OD), MAX(DATUM_URA_DO) FROM MICE_VR WHERE MICEGL_AI = ' + IntToStr(gl_ai), 'DBRECEPC');
        if not dmqryVr.Prazno then
        begin
          vr_start := dmqryVr.SQL.Fields[0].AsDateTime;
          vr_end := dmqryVr.SQL.Fields[1].AsDateTime;
        end else
        begin
          vr_start := pogodba_start;
          vr_end := pogodba_end;
        end;
        dmqryVr.SQL.Close;
        FreeAndNil(dmqryVr);

        timeStart := pogodba_start + TimeOf(vr_start);
        timeEnd := pogodba_end + TimeOf(vr_end);

        sqlUpd.SQL.Text := 'UPDATE MICE_GL SET DATUM_URA_OD = :DATUM_URA_OD, DATUM_URA_DO = :DATUM_URA_DO WHERE MICEGL_AI = :MICEGL_AI';
        sqlUpd.Close;
        sqlUpd.ParamByName('MICEGL_AI').AsInteger := gl_ai;
        sqlUpd.ParamByName('DATUM_URA_OD').AsDateTime := vr_start;
        sqlUpd.ParamByName('DATUM_URA_DO').AsDateTime := vr_end;
        sqlUpd.ExecSQL;

        FreeAndNil(sqlFnd);
        FreeAndNil(sqlUpd);
      end;
    end;

    dmBazeRos.dbRecepcija.Commit;
  except
    on E: Exception do
    begin
      ShowMessage(E.Message);
      Result := 'Napaka:' + E.Message;
      dmBazeRos.dbRecepcija.Rollback;
    end;
  end;
  FreeAndNil(dmqryNewPOgodba);
  FreeAndNil(dmqryStoritve);
  FreeAndNil(dmqryKontrola);
  Result := 'OK';
end;


procedure TdmMICE.PosodobiMiceGlPlacnike(pMiceGlAi: Integer);
var
  dmqryStoritvePlacniki, dmqryKontrola, dmqryUpdate: TdmSQL;
begin

  // Dodajanje manjkajoèih
  dmqryUpdate := TdmSQL.Create(nil);
  dmqryKontrola := TdmSQL.Create(nil);
  dmqryStoritvePlacniki := TdmSQL.Create(nil);
  dmqryStoritvePlacniki.Query('SELECT PLACNIK_ID FROM MICE_VR WHERE MICEGL_AI = ' + IntToStr(pMiceGlAi) + ' AND COALESCE(PONUDBA_DANE,0) = 1 GROUP BY PLACNIK_ID, V_UPORABI', 'DBRECEPC');
  if not dmqryStoritvePlacniki.Prazno then
  begin
    while not dmqryStoritvePlacniki.SQL.Eof  do
    begin
      dmqryKontrola.Query('SELECT * FROM MICE_GL_PLACNIKI WHERE MICEGL_AI = ' + IntToStr(pMiceGlAi) + ' AND PLACNIK_ID = ' + dmqryStoritvePlacniki.SQL.FieldByName('PLACNIK_ID').AsString, 'DBRECEPC');
      if dmqryKontrola.Prazno then
      begin
        dmqryUpdate.Exec('INSERT INTO MICE_GL_PLACNIKI (MICEGL_AI, PLACNIK_ID, V_UPORABI) VALUES ('+ IntToStr(pMiceGlAi) + ',' + dmqryStoritvePlacniki.SQL.FieldByName('PLACNIK_ID').AsString + ', 1)' , 'DBRECEPC');
      end else
      begin
        if dmqryKontrola.SQL.FieldByName('V_UPORABI').AsInteger <> 1
          then dmqryUpdate.Exec('UPDATE MICE_GL_PLACNIKI SET V_UPORABI = 1 WHERE MICEGL_AI = ' + IntToStr(pMiceGlAi) + ' AND PLACNIK_ID = ' + dmqryStoritvePlacniki.SQL.FieldByName('PLACNIK_ID').AsString , 'DBRECEPC');
      end;
      dmqryStoritvePlacniki.SQL.Next;
    end;
  end;
  // Deaktivacija odstranjenih
  dmqryUpdate.Exec('UPDATE MICE_GL_PLACNIKI SET V_UPORABI = 0 WHERE MICEGL_AI = ' + IntToStr(pMiceGlAi) + ' AND PLACNIK_ID NOT IN (SELECT PLACNIK_ID FROM MICE_VR WHERE MICEGL_AI = ' + IntToStr(pMiceGlAi) + ' AND COALESCE(PONUDBA_DANE,0) = 1 GROUP BY PLACNIK_ID)', 'DBRECEPC');

  FreeAndNil(dmqryStoritvePlacniki);
  FreeAndNil(dmqryKontrola);
  FreeAndNil(dmqryUpdate);

end;

procedure TdmMICE.PripraviPovezaneStoritve(pMiceVrAi: Integer);
begin
  sqlPovezaneStoritve.Close;
  sqlPovezaneStoritve.ParamByName('MICEVR_AI').AsInteger := pMiceVrAi;
  sqlPovezaneStoritve.Active := True;
end;

function TdmMICE.JeStoritevVUporabi(pTipID, pVidID, pMiceTrenutnVR: Integer; pZacetek, pKonec: TDateTime; var msg: string): Boolean;
begin
  // Naredimo kontrolo èe je enaka storitev že v uporabi pri katerem drugem dogodku
  qryJeStoritevVuporabi.Close;
  qryJeStoritevVuporabi.ParamByName('MICE_TIP_ID').AsInteger := pTipID;
  qryJeStoritevVuporabi.ParamByName('MICE_VIR_ID').AsInteger := pVidID;
  qryJeStoritevVuporabi.ParamByName('DAT_ZAC').AsDateTime := pZacetek;
  qryJeStoritevVuporabi.ParamByName('DAT_KON').AsDateTime := pKonec;
  qryJeStoritevVuporabi.ParamByName('MICEVR_AI').AsInteger := pMiceTrenutnVR; // To je tukaj, da ne najte trenutno storitve èe delamo spremembo
  qryJeStoritevVuporabi.Active := True;

  msg := '';
  if (qryJeStoritevVuporabi.RecordCount > 0) and
      (qryJeStoritevVuporabi.FieldByName('NA_VOLJO').AsInteger > 0) and  // Upošteva se samo èe je nastavljena neka vrednost
      (qryJeStoritevVuporabi.FieldByName('STEVILO_UPORABLJENIH').AsInteger >= qryJeStoritevVuporabi.FieldByName('NA_VOLJO').AsInteger)  then
  begin
    Result := True;
    if qryJeStoritevVuporabi.FieldByName('NA_VOLJO').AsInteger > 1
      then msg := 'Storitev je v izbranem terminu kolièinsko omejena na ' + qryJeStoritevVuporabi.FieldByName('NA_VOLJO').AsString + ' in je že porabljena!'
      else msg := 'Storitev je v izbranem terminu že v uporabi!'
  end else Result := False;
  qryJeStoritevVuporabi.Close;
end;

procedure TdmMICE.VrniSkupniZnesekBivanj(pPogodbaID, pPlacId: Integer; var pSumVredPlac: Double; var pSumVredVsi: Double);
var
  dmQryRezStor: TdmSQL;
  tempSQL, sql1: string;
  TT_ok, Prij_OK: Boolean;
//  datumOd, datumDo: TDateTime;
  VR_TT, prijavVred, sumVredPlac, sumVredVsi: Double;
//  j, obrat_id: Integer;
//  TRezervacijeDodatneStoritveList:  TObjectList<TDodatneStoritve>;
//  Tds: TDodatneStoritve;
  C_ai: LongInt;
begin

  //QUERY ZA SPREMEMBO NA DOLOÈILIH
  //SELECT COUNT(DOLOCILO_ID), MAX(DATUM_UPDATE) FROM REZERV_DOLOCILA WHERE POGODBA_ID = 1019 AND COALESCE(STATUS, ' ') <> 'S'

  sumVredPlac := 0;
  sumVredVsi := 0;

  dmQryRezStor := TdmSQL.Create(nil);
  dmQryRezStor.Query('SELECT RD.REZERVACIJA_ID, RD.DOLOCILO_ID, COALESCE(RD.NAR_PARTNER_ID, REZ.NAR_PARTNER_ID) AS PLACNIK_ID, RD.OBRAT_ID, RD.DATUM_ZAC, RD.DATUM_KON, RD.TIP_GOST_ID, RD.NAC_OBR_TT, RD.NAC_OBR_PRIJAVNINA, RD.KOLIKO_OSEB, RD.OBRAT_ID ' +
                    ' FROM REZERV_DOLOCILA RD ' +
                      'INNER JOIN REZERVACIJA REZ ON REZ.REZERVACIJA_ID = RD.REZERVACIJA_ID ' +
                      'WHERE RD.POGODBA_ID = ' + IntToStr(pPogodbaID) + ' AND COALESCE(RD.STATUS,'' '') <> ''S'' ', 'dbRecepc');  //AND COALESCE(RD.NAR_PARTNER_ID, REZ.NAR_PARTNER_ID) = ' + IntToStr(pPlacId)

  if not dmQryRezStor.Prazno then
  begin

//        TRezervacijeDodatneStoritveList:= TObjectList<TDodatneStoritve>.Create(false);

    dmRezervDokumenti.sqlPonudbaRez_html.Close;
    dmRezervDokumenti.sqlPonudbaRez_html.SQL.Clear;
    // Dodamo with stavek
    if mssql
      then sql1 := dmRezervDokumenti.sqlPonudbaRez_html_prefix_MsSql.SQL.Text
      else sql1 := dmRezervDokumenti.sqlPonudbaRez_html_prefix.SQL.Text;

    // Nastavimo parametre na rezervacija in doloèilo na Prefixu
    StrFunc.Replace(sql1, '--/*?FILTER_REZERVACIJA_DOLOCILO*/', '/*?FILTER_REZERVACIJA_DOLOCILO*/', False);
    StrFunc.Replace(sql1, '/*?FILTER_POGODBA_PLACNIK*/', '--/*?FILTER_POGODBA_PLACNIK*/', False);

    if mssql
      then sql1 := sql1 + dmRezervDokumenti.sqlPonubdaRez_html_osn_MsSql.SQL.Text
      else sql1 := sql1 + dmRezervDokumenti.sqlPonudbaRez_html_osn.SQL.Text;

    dmRezervDokumenti.sqlPonudbaRez_html.SQL.Text := sql1;

    while not dmQryRezStor.SQL.Eof do
    begin

//          obrat_id := 0;

      dmRezervDokumenti.sqlPonudbaRez_html.Close;
      dmRezervDokumenti.sqlPonudbaRez_html.paramByName('RezId').AsInteger := dmQryRezStor.SQL.FieldByName('REZERVACIJA_ID').AsInteger;
      dmRezervDokumenti.sqlPonudbaRez_html.paramByName('DolId').AsInteger := dmQryRezStor.SQL.FieldByName('DOLOCILO_ID').AsInteger;
      dmRezervDokumenti.sqlPonudbaRez_html.paramByName('Verzija').AsString := '*';
      dmRezervDokumenti.sqlPonudbaRez_html.Active := True;

      TT_ok := false;
      Prij_OK := false;

      while not dmRezervDokumenti.sqlPonudbaRez_html.Eof do
      begin

        if (pPlacId = dmQryRezStor.SQL.FieldByName('PLACNIK_ID').AsInteger)
          then sumVredPlac := sumVredPlac + dmRezervDokumenti.sqlPonudbaRez_html.FieldByName('VRED').AsFloat;
        sumVredVsi := sumVredVsi + dmRezervDokumenti.sqlPonudbaRez_html.FieldByName('VRED').AsFloat;

        if not TT_ok
          then TT_ok := dmRezervDokumenti.sqlPonudbaRez_html.FieldByName('VRSTA_STORITVE').AsInteger = 4;
        if not Prij_OK
          then
            Prij_OK := (dmRezervDokumenti.sqlPonudbaRez_html.FieldByName('VRSTA_STORITVE').AsInteger = 5) and
                       (dmRezervDokumenti.sqlPonudbaRez_html.FieldByName('STORITEV_ID').AsInteger = SifPrijavnina_prm);

        dmRezervDokumenti.sqlPonudbaRez_html.Next;
      end;

      // Nimamo storitve takse med storitvami doloèila
      if not TT_ok AND TT_NaRez_prm AND (dmQryRezStor.SQL.FieldByName('NAC_OBR_TT').AsInteger = 0) and TaksaOK(pPogodbaID) then
      begin
        tempSQL  := dmRezervDokumenti.sqlPonTT_osn.SQL.Text;
        tempSQL := Replace(tempSQL, ':KRITERIJ_replace', Kriterij_TT_prm, False);
        // Za MSSQL ne smemo Def_S_id podajat kot parameter, ker imaq težave, èe se nahaja v group by v kombinaciji z COALESCE  - ZL - 28.11.2022
        if MSSQL then tempSQL := Replace(tempSQL, ':Def_S_id', IntToStr(SifraDajatve1_prm), False);

        dmRezervDokumenti.sqlPonudbaTT.SQL.Text := tempSQL;

        dmRezervDokumenti.sqlPonudbaTT.Close;
        dmRezervDokumenti.sqlPonudbaTT.paramByName('RezId').AsInteger := dmQryRezStor.SQL.FieldByName('REZERVACIJA_ID').AsInteger;
        dmRezervDokumenti.sqlPonudbaTT.paramByName('DolId').AsInteger := dmQryRezStor.SQL.FieldByName('DOLOCILO_ID').AsInteger;
        dmRezervDokumenti.sqlPonudbaTT.paramByName('Verzija').AsString := '*';
        // Za Oracle pustimo parameter
        if not MSSQL then dmRezervDokumenti.sqlPonudbaTT.paramByName('Def_S_id').AsInteger := SifraDajatve1_prm;
        dmRezervDokumenti.sqlPonudbaTT.paramByName('DATUM_ZAC').AsDateTime := dmQryRezStor.SQL.FieldByName('DATUM_ZAC').AsDateTime;
        dmRezervDokumenti.sqlPonudbaTT.Open;

        if dmRezervDokumenti.sqlPonudbaTT.RecordCount > 0 then
        begin
          while not dmRezervDokumenti.sqlPonudbaTT.Eof do
          begin

//                datumOd := dmRezervDokumenti.sqlPonudbaTT.FieldByName('DATUM_ZAC').AsDateTime;
//                datumDo := dmRezervDokumenti.sqlPonudbaTT.FieldByName('DATUM_KON').AsDateTime;

            // Dobim znesek takse za vse dneve
            VR_TT := VrednostStoritve(999999,
                                      dmRezervDokumenti.sqlPonudbaTT.FieldByName('OBRAT_ID').AsInteger,
                                      4,
                                      dmRezervDokumenti.sqlPonudbaTT.FieldByName('STORITEV_ID').AsInteger,
                                      DefValuta_prm,
                                      dmRezervDokumenti.sqlPonudbaTT.FieldByName('DATUM_ZAC').AsDateTime,
                                      dmRezervDokumenti.sqlPonudbaTT.FieldByName('DATUM_KON').AsDateTime);

            if (pPlacId = dmQryRezStor.SQL.FieldByName('PLACNIK_ID').AsInteger)
              then sumVredPlac := sumVredPlac +  (VR_TT / Trunc(dmRezervDokumenti.sqlPonudbaTT.FieldByName('DATUM_KON').AsDateTime - dmRezervDokumenti.sqlPonudbaTT.FieldByName('DATUM_ZAC').AsDateTime) * dmRezervDokumenti.sqlPonudbaTT.FieldByName('STOSEB').AsInteger * Trunc(dmRezervDokumenti.sqlPonudbaTT.FieldByName('DATUM_KON').AsDateTime - dmRezervDokumenti.sqlPonudbaTT.FieldByName('DATUM_ZAC').AsDateTime));
            sumVredVsi := sumVredVsi + (VR_TT / Trunc(dmRezervDokumenti.sqlPonudbaTT.FieldByName('DATUM_KON').AsDateTime - dmRezervDokumenti.sqlPonudbaTT.FieldByName('DATUM_ZAC').AsDateTime) * dmRezervDokumenti.sqlPonudbaTT.FieldByName('STOSEB').AsInteger * Trunc(dmRezervDokumenti.sqlPonudbaTT.FieldByName('DATUM_KON').AsDateTime - dmRezervDokumenti.sqlPonudbaTT.FieldByName('DATUM_ZAC').AsDateTime));

//                fnd := False;
//                for j := 0 to TRezervacijeDodatneStoritveList.Count -1 do
//                begin
//                  if (TRezervacijeDodatneStoritveList[j].VrstaStoritve = 4) and
//                     (TRezervacijeDodatneStoritveList[j].StoritevID = dmRezervDokumenti.sqlPonudbaTT.FieldByName('STORITEV_ID').AsInteger) and
//                     (TRezervacijeDodatneStoritveList[j].DatumOd = datumOd) and
//                     (TRezervacijeDodatneStoritveList[j].DatumDo = datumDo) and
//                     (TRezervacijeDodatneStoritveList[j].ObratID = obrat_id) then
//                  begin
//                    TRezervacijeDodatneStoritveList[j].Kolicina := TRezervacijeDodatneStoritveList[j].Kolicina + dmRezervDokumenti.sqlPonudbaTT.FieldByName('STOSEB').AsInteger;
//                    TRezervacijeDodatneStoritveList[j].Vrednost := TRezervacijeDodatneStoritveList[j].Vrednost + (
//                                                                      Trunc(dmRezervDokumenti.sqlPonudbaTT.FieldByName('DATUM_KON').AsDateTime - dmRezervDokumenti.sqlPonudbaTT.FieldByName('DATUM_ZAC').AsDateTime) *
//                                                                      dmRezervDokumenti.sqlPonudbaTT.FieldByName('STOSEB').AsInteger *
//                                                                      TRezervacijeDodatneStoritveList[j].Cena);
//                    fnd := True;
//                    Break;
//                  end;
//                end;
//                if not fnd then
//                begin
//                  Tds := TDodatneStoritve.Create;
//                  Tds.VrstaStoritve := 4;
//                  Tds.StoritevID := dmRezervDokumenti.sqlPonudbaTT.FieldByName('STORITEV_ID').AsInteger;
//                  Tds.DatumOd := datumOd;
//                  Tds.DatumDo := datumDo;
//                  Tds.Kolicina := dmRezervDokumenti.sqlPonudbaTT.FieldByName('STOSEB').AsInteger;
//                  Tds.StDni := Trunc(dmRezervDokumenti.sqlPonudbaTT.FieldByName('DATUM_KON').AsDateTime - dmRezervDokumenti.sqlPonudbaTT.FieldByName('DATUM_ZAC').AsDateTime);
//                  Tds.Cena := VR_TT / Tds.StDni;
//                  Tds.Vrednost := Tds.Cena * Tds.Kolicina * Tds.StDni;
//                  Tds.ObratID := obrat_id;
//                  TRezervacijeDodatneStoritveList.Add(Tds);
//                end;
            dmRezervDokumenti.sqlPonudbaTT.Next;
          end;
        end;
//          end else
//          begin
//            TT_ok := False; // Reset TT_ok
      end;

      // Prijavnina
      if not Prij_OK  AND (SifPrijavnina_prm<>0) AND (PrijavninaNaRez_prm=1) AND
       (dmQryRezStor.SQL.FieldByName('NAC_OBR_PRIJAVNINA').AsInteger = 0) and (PrijavninaOK(pPogodbaID, dmQryRezStor.SQL.FieldByName('TIP_GOST_ID').AsInteger)) then
      begin
        prijavVred := CenaStoritveNaDan(999999,
                                        dmQryRezStor.SQL.FieldByName('OBRAT_ID').AsInteger,
                                        5,
                                        SifPrijavnina_prm,
                                        DefValuta_prm,
                                        dmQryRezStor.SQL.FieldByName('DATUM_ZAC').AsDateTime,
                                        C_ai);

        if (pPlacId = dmQryRezStor.SQL.FieldByName('PLACNIK_ID').AsInteger)
          then sumVredPlac := sumVredPlac + (dmQryRezStor.SQL.FieldByName('KOLIKO_OSEB').AsInteger * prijavVred);
        sumVredVsi := sumVredVsi + (dmQryRezStor.SQL.FieldByName('KOLIKO_OSEB').AsInteger * prijavVred);

//            datumOd := dmQryRezStor.SQL.FieldByName('DATUM_ZAC').AsDateTime;
//            datumDo := dmQryRezStor.SQL.FieldByName('DATUM_KON').AsDateTime;
//
//            fnd := False;
//            for j := 0 to TRezervacijeDodatneStoritveList.Count -1 do
//            begin
//              if (TRezervacijeDodatneStoritveList[j].VrstaStoritve = 5) and
//                 (TRezervacijeDodatneStoritveList[j].StoritevID = SifPrijavnina_prm) and
//                 (TRezervacijeDodatneStoritveList[j].DatumOd = datumOd) and
//                 (TRezervacijeDodatneStoritveList[j].DatumDo = datumDo) and
//                 (TRezervacijeDodatneStoritveList[j].ObratID = obrat_id) then
//              begin
//                TRezervacijeDodatneStoritveList[j].Kolicina := TRezervacijeDodatneStoritveList[j].Kolicina + dmQryRezStor.SQL.FieldByName('KOLIKO_OSEB').AsInteger;
//                TRezervacijeDodatneStoritveList[j].Vrednost := TRezervacijeDodatneStoritveList[j].Kolicina * TRezervacijeDodatneStoritveList[j].Cena;
//                fnd := True;
//                Break;
//              end;
//            end;
//            if not fnd then
//            begin
//              Tds := TDodatneStoritve.Create;
//              Tds.VrstaStoritve := 5;
//              Tds.StoritevID := SifPrijavnina_prm;
//              Tds.DatumOd := datumOd;
//              Tds.DatumDo := datumDo;
//              Tds.Kolicina := dmQryRezStor.SQL.FieldByName('KOLIKO_OSEB').AsInteger; // dmRezervDokumenti.sqlPonudbaTT.FieldByName('STOSEB').AsInteger;
//              Tds.StDni := 1;
//              Tds.Cena := prijavVred;
//              Tds.Vrednost := Tds.Kolicina * Tds.Cena;
//              Tds.ObratID := obrat_id;
//              TRezervacijeDodatneStoritveList.Add(Tds);
//            end;
//          end else
//          begin
//            Prij_OK := False; // Reset Prij_OK
      end;

//          // + Lastne dodatna ponudba - storitve prosto vnešene na rezervaciji ->  ZA ENKRAT NE UPOŠTEVAMO, KER TAM NIMAMO DAVÈNE STOPNJE

      dmQryRezStor.SQL.Next;
    end;


  end;

  pSumVredPlac := sumVredPlac;
  pSumVredVsi := sumVredVsi;
end;

function TdmMICE.TaksaOK (pPogodbaId: Integer) : boolean;
var dmsqlTT: TdmSQL;
begin
  result := true;

  if (pPogodbaId <> 0) then
  begin
    dmsqlTT := TdmSQL.Create(nil);
    dmsqlTT.query('SELECT TT_V_CENI FROM POGODBA WHERE POGODBA_ID='+IntToStr(pPogodbaId),'DBRECEPC');
    if (not dmsqlTT.Prazno) then
    begin
      if (dmsqlTT.sql.FieldByName('TT_V_CENI').AsInteger = 1) then
      begin
        Result := False;
      end;
    end;
    dmsqlTT.Free;
  end;
end;

function TdmMICE.PrijavninaOK(pPogodbaId, pTipGost: Integer)  : boolean;
var dmsqlPR: TdmSQL;
begin
  result := True;

  if (pPogodbaId <> 0) then
  begin
    dmsqlPR := TdmSQL.Create(nil);
    dmsqlPR.query('SELECT PRIJAVNINA, PRIJAVNINA_V_CENI FROM POGODBA WHERE POGODBA_ID='+IntToStr(pPogodbaId),'DBRECEPC');
    if (not dmsqlPR.Prazno) then
    begin
//            PRIJAVNINA = 0 -- tip gosta; 1 -- NE; 2 -- DA

      if (dmsqlPR.sql.FieldByName('PRIJAVNINA').AsInteger = 0) then
      begin
        dmsqlPR.query('SELECT PRIJAVNINA FROM TIP_GOST WHERE TIP_GOST_ID='+IntToStr(pTipGost),'DBRECEPC');

        if not dmsqlPR.Prazno and (dmsqlPR.sql.FieldByName('PRIJAVNINA').AsInteger = 0) then
          Result := False;
      end
      else if (dmsqlPR.sql.FieldByName('PRIJAVNINA').AsInteger = 1) OR (dmsqlPR.sql.FieldByName('PRIJAVNINA_V_CENI').AsInteger = 1) then
      begin
        Result := False;
      end;
    end;
  end;
end;

//procedure TdmMICE.RazprsiStoritevPoDnevih(pMiceVrAi: Integer);
//var
//  varCopyData: Variant;
//  i: Integer;
//  sql, sqlWhere: string;
//  dmqryStoritev, dmqryUpdate: TdmSQL;
//  dt1, dt2: TDateTime;
//  d1, d2, d: TDate;
//  t1, t2: TTime;
//begin
//
//  dmqryStoritev := TdmSQL.Create(nil);
//  dmqryStoritev.Query('SELECT * FROM MICE_VR WHERE MICEVR_AI = ' + IntToStr(pMiceVrAi), 'DBRECEPC');
//  dt1 := dmqryStoritev.SQL.FieldByName('DATUM_URA_OD').AsDateTime;
//  dt2 := dmqryStoritev.SQL.FieldByName('DATUM_URA_DO').AsDateTime;
//  d1 := DateOf(dt1);
//  d2 := DateOf(dt2);
//  t1 := Frac(dt1);
//  t2 := Frac(dt2);
//
//  if d1 = d2 then Exit;
//  if t1 > t2 then Exit;
//
//  varCopyData := VarArrayCreate([0, dmqryStoritev.SQL.FieldCount-1], varVariant);
//  d := IncDay(d1, 1);  // Zaènemo z drugim dnevom. Prvega bomo samo spremenili
//  while d <= d2 do
//  begin
//    for i := 0 to dmqryStoritev.SQL.FieldCount - 1 do
//    begin
//      if dmqryStoritev.SQL.Fields[i].FieldName = 'MICEVR_AI' then varCopyData[i] := VrniMICE_VR_AI
//      else if dmqryStoritev.SQL.Fields[i].FieldName = 'DATUM_URA_OD' then varCopyData[i] := d + t1
//      else if dmqryStoritev.SQL.Fields[i].FieldName = 'DATUM_URA_DO' then varCopyData[i] := d + t2
//      else varCopyData[i] := dmqryStoritev.SQL.Fields[i].Value;
//    end;
//
//    dmMICE.sqlMICE_vr.Append;
//    for i := 0 to dmMICE.sqlMICE_vr.FieldCount - 1 do
//      dmMICE.sqlMICE_vr.Fields[i].Value := varCopyData[i];
//
//    d := IncDay(d, 1);
//  end;
//  dmqryUpdate := TdmSQL.Create(nil);
//  dmqryUpdate.Exec('UPDATE MICE_VR SET DATUM_URA_DO = ' + FormatSQLDate(d1 + T2) + '  WHERE MICEVR_AI = ' + IntToStr(pMiceVrAi), 'DBRECEPC');
//
//end;

end.
