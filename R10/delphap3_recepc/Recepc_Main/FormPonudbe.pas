unit FormPonudbe;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms,
  Dialogs, DB, Mask, StdCtrls, Grids, DBGrids, Buttons, ExtCtrls, ComCtrls,
  MipsComp, CheckLst, DBClient, Provider, cxGraphics, cxLookAndFeels,
  cxLookAndFeelPainters, Menus, dxSkinsCore, dxSkinOffice2010Blue, RzPanel,
  RzRadGrp, cxButtons, RzButton, RzRadChk, RzLstBox, RzChkLst, cxControls,
  cxStyles, cxEdit, cxInplaceContainer, cxVGrid, cxDBVGrid, dxSkinscxPCPainter,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxDBData, cxGridLevel,
  cxClasses, cxButtonEdit, cxCheckBox, dxRibbonSkins, dxSkinsdxBarPainter,
  cxSpinEdit, cxLabel, cxContainer, cxTextEdit, cxGrid, cxMaskEdit,
  cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBExtLookupComboBox,
  cxBarEditItem, dxBar, dxBarExtItems, dxRibbon, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridCustomView,
  cxCalendar, cxDBLookupComboBox, FloatingWindow, cxCalc, cxDBEdit, RzEdit,
  RzSpnEdt, cxMemo, cxPropertiesStore, cxCustomPivotGrid, cxDBPivotGrid,
  wwdblook, DBCtrls, OleCtrls, SHDocVw, MSHTML, ActiveX, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxNavigator, dxCore, cxDateUtils,
  FireDAC.UI.Intf, FireDAC.Stan.Def, FireDAC.Stan.Pool, FireDAC.Phys,
  FireDAC.Phys.Oracle, FireDAC.Phys.OracleDef, FireDAC.VCLUI.Wait, IniFiles, Service1,uServiceProvider,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxDateRanges, dxSkinOffice2010Silver,
  dxScrollbarAnnotations, dxBarBuiltInMenu;

type
  TfrmPonudbe = class(TForm)
    Query1:  TFDQuery;
    Panel2:  TPanel;
    Panel3:  TPanel;
    sqlHoteli: TFDQuery;
    sqlH_osn: TFDQuery;
    sqlSkupine: TFDQuery;
    sqlS_osn: TFDQuery;
    Panel6:  TPanel;
    btnPonudba: TcxButton;
    RadioGroup1: TRzRadioGroup;
    Panel4:  TRzPanel;
    Label18: TLabel;
    Naslov:  TLabel;
    Label8:  TLabel;
    Label24: TLabel;
    Label16: TLabel;
    Label9:  TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Panel5:  TRzPanel;
    Panel9:  TRzPanel;
    lbl_R:   TLabel;
    lbl_R_vr: TLabel;
    lbl_K:   TLabel;
    lbl_K_vr: TLabel;
    edSpol:  TRzRadioGroup;
    btnPodatGosta: TcxButton;
    btnVsebinaGosta: TcxButton;
    btnPocisti: TcxButton;
    SpeedButton5: TcxButton;
    sqlPonudbe: TFDQuery;
    sqlPonudbeNAZIV_OBRAT: TStringField;
    sqlPonudbeCENIK_OPIS: TStringField;
    sqlPonudbeNATIV_TIP_PROSTORA: TStringField;
    sqlPonudbeNAZIV_STORITVE: TStringField;
    sqlPonudbeSERVICE: TStringField;
    sqlPonudbeCENA: TFloatField;
    sqlPonudbeCENA_IZ_CENIKA: TFloatField;
    sqlPonudbeVrednost: TFloatField;
    sqlPonudbeVELJA_OD: TDateTimeField;
    sqlPonudbeVELJA_DO: TDateTimeField;
    sqlPonudbePROSTIH: TFloatField;
    sqlPonudbeMIN_OSEB: TFloatField;
    sqlPonudbeMAX_OSEB: TFloatField;
    sqlPonudbeSTORITEV_ID: TFloatField;
    sqlPonudbeOBRAT_ID: TFloatField;
    sqlPonudbePOGODBA_ID: TFloatField;
    sqlPonudbePARTNER_ID: TFloatField;
    sqlPonudbeVRSTA_STORITVE: TFloatField;
    sqlPonudbeTIP_PROSTOR_ID: TFloatField;
    sqlPonudbeCENIK_AI: TFloatField;
    sqlPonudbeCENA_NA_SOBO: TFloatField;
    sqlPonudbeKATEGORIJA_ID: TFloatField;
    sqlPonudbeSKUPINA_ID: TFloatField;
    sqlPonudbeLEGA_ID: TFloatField;
    sqlPonudbeOBROKI: TStringField;
    sqlPonudbeHOTEL_ID: TFloatField;
    sqlPonudbeTIP_GOST_ID: TFloatField;
    sqlPonudbeTIP_PROGRAM_ID: TFloatField;
    sqlPonudbeTIP_PK_ID: TFloatField;
    sqlPonudbeKOL_PAKET: TFloatField;
    grdw:    TcxGridDBTableView;
    grdLevel1: TcxGridLevel;
    grd:     TcxGrid;
    dsPonudbe: TDataSource;
    sqlSubGost: TFDQuery;
    sqlSubGostNAZIV: TStringField;
    sqlSubGostNAS_KRAJ: TStringField;
    sqlSubGostNAS_ULICA: TStringField;
    sqlSubGostDAT_ROJSTVA: TDateTimeField;
    sqlSubGostCRM: TStringField;
    sqlSubGostSTATUS: TStringField;
    sqlSubGostOPOMBA: TStringField;
    sqlSubGostOZNAKA: TStringField;
    sqlSubGostTEL: TStringField;
    sqlSubGostEMAIL: TStringField;
    sqlSubGostSPOL: TStringField;
    sqlSubGostNAS_POSTA: TStringField;
    sqlSubGostDRZAVA_ID: TFloatField;
    sqlSubGostFAX: TStringField;
    sqlSubGostGOST_ID: TFloatField;
    sqlSubGostPOPUST_ID: TFloatField;
    sqlSubGostODSTOTEK: TFloatField;
    sqlPon_all: TFDQuery;
    sqlPon_exact: TFDQuery;
    tblPonudbe: TClientDataSet;
    tblPonudbeNAZIV_OBRAT: TStringField;
    tblPonudbeCENIK_OPIS: TStringField;
    tblPonudbeSTORITEV_ID: TFloatField;
    tblPonudbeNAZIV_STORITVE: TStringField;
    tblPonudbeSERVICE: TStringField;
    tblPonudbeCENA: TFloatField;
    tblPonudbeCENA_IZ_CENIKA: TFloatField;
    tblPonudbeVrednost: TFloatField;
    tblPonudbeNATIV_TIP_PROSTORA: TStringField;
    tblPonudbePROSTIH: TFloatField;
    tblPonudbeMIN_OSEB: TFloatField;
    tblPonudbeMAX_OSEB: TFloatField;
    tblPonudbeOBRAT_ID: TFloatField;
    tblPonudbePOGODBA_ID: TFloatField;
    tblPonudbePARTNER_ID: TFloatField;
    tblPonudbeVRSTA_STORITVE: TFloatField;
    tblPonudbeTIP_PROSTOR_ID: TFloatField;
    tblPonudbeCENIK_AI: TFloatField;
    tblPonudbeCENA_NA_SOBO: TFloatField;
    tblPonudbeKATEGORIJA_ID: TFloatField;
    tblPonudbeSKUPINA_ID: TFloatField;
    tblPonudbeLEGA_ID: TFloatField;
    tblPonudbeOBROKI: TStringField;
    tblPonudbeHOTEL_ID: TFloatField;
    tblPonudbeTIP_GOST_ID: TFloatField;
    tblPonudbeTIP_PROGRAM_ID: TFloatField;
    tblPonudbeTIP_PK_ID: TFloatField;
    tblPonudbeKOL_PAKET: TFloatField;
    tblPonudbeVELJA_DO: TDateTimeField;
    tblPonudbeVELJA_OD: TDateTimeField;
    dssubgost: TDataSource;
    sqldestinacije: TFDQuery;
    sqldestinacijeDESTINACIJA_ID: TFloatField;
    sqldestinacijeNAZIV: TStringField;
    sqldestinacijeI: TFloatField;
    dsdest:  TDataSource;
    pdestinacije: TDataSetProvider;
    photeli: TDataSetProvider;
    dshoteli: TDataSource;
    pskupine: TDataSetProvider;
    dsskupine: TDataSource;
    pnlCenik: TRzPanel;
    Label11: TLabel;
    RzGroupBox1: TRzGroupBox;
    grdtipnast: TcxGrid;
    grdtipnastW: TcxGridDBTableView;
    grdtipnastWSKUPINA_ID: TcxGridDBColumn;
    grdtipnastWSKUPINA_NAZIV: TcxGridDBColumn;
    grdtipnastWI: TcxGridDBColumn;
    cxGridLevel2: TcxGridLevel;
    RzGroupBox2: TRzGroupBox;
    grdnastanitev: TcxGrid;
    grdnastanitevW: TcxGridDBTableView;
    grdnastanitevWHOTEL_ID: TcxGridDBColumn;
    grdnastanitevWHOTEL_NAZIV: TcxGridDBColumn;
    grdnastanitevWI: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    RzGroupBox3: TRzGroupBox;
    grddestinac: TcxGrid;
    grddestinacW: TcxGridDBTableView;
    grddestinacWDESTINACIJA_ID: TcxGridDBColumn;
    grddestinacWNAZIV: TcxGridDBColumn;
    grddestinacWI: TcxGridDBColumn;
    grddestinacLevel1: TcxGridLevel;
    SpeedButton3: TcxButton;
    SpeedButton4: TcxButton;
    cxButton1: TcxButton;
    cxButton2: TcxButton;
    cxButton3: TcxButton;
    cxButton4: TcxButton;
    grdwNAZIV_OBRAT: TcxGridDBColumn;
    grdwCENIK_OPIS: TcxGridDBColumn;
    grdwSTORITEV_ID: TcxGridDBColumn;
    grdwNAZIV_STORITVE: TcxGridDBColumn;
    grdwSERVICE: TcxGridDBColumn;
    grdwCENA: TcxGridDBColumn;
    grdwCENA_IZ_CENIKA: TcxGridDBColumn;
    grdwVrednost: TcxGridDBColumn;
    grdwNATIV_TIP_PROSTORA: TcxGridDBColumn;
    grdwPROSTIH: TcxGridDBColumn;
    grdwMIN_OSEB: TcxGridDBColumn;
    grdwMAX_OSEB: TcxGridDBColumn;
    grdwOBRAT_ID: TcxGridDBColumn;
    grdwPOGODBA_ID: TcxGridDBColumn;
    grdwPARTNER_ID: TcxGridDBColumn;
    grdwVRSTA_STORITVE: TcxGridDBColumn;
    grdwTIP_PROSTOR_ID: TcxGridDBColumn;
    grdwCENIK_AI: TcxGridDBColumn;
    grdwCENA_NA_SOBO: TcxGridDBColumn;
    grdwKATEGORIJA_ID: TcxGridDBColumn;
    grdwSKUPINA_ID: TcxGridDBColumn;
    grdwLEGA_ID: TcxGridDBColumn;
    grdwOBROKI: TcxGridDBColumn;
    grdwHOTEL_ID: TcxGridDBColumn;
    grdwTIP_GOST_ID: TcxGridDBColumn;
    grdwTIP_PROGRAM_ID: TcxGridDBColumn;
    grdwTIP_PK_ID: TcxGridDBColumn;
    grdwKOL_PAKET: TcxGridDBColumn;
    grdwVELJA_DO: TcxGridDBColumn;
    grdwVELJA_OD: TcxGridDBColumn;
    grdwcponudba: TcxGridDBColumn;
    grdwcrezervacija: TcxGridDBColumn;
    btnSeznamRez: TcxButton;
    cxStyleRepository1: TcxStyleRepository;
    cxStyle1: TcxStyle;
    dxBarManager1: TdxBarManager;
    dxBarManager1Bar1: TdxBar;
    btnzapri: TdxBarLargeButton;
    dxBarManager1Bar2: TdxBar;
    wr:      TcxGridViewRepository;
    lgostov: TcxGridDBTableView;
    lgostovNAZIV: TcxGridDBColumn;
    lgostovNAS_KRAJ: TcxGridDBColumn;
    lgostovNAS_ULICA: TcxGridDBColumn;
    lgostovDAT_ROJSTVA: TcxGridDBColumn;
    lgostovCRM: TcxGridDBColumn;
    lgostovSTATUS: TcxGridDBColumn;
    lgostovOPOMBA: TcxGridDBColumn;
    lgostovOZNAKA: TcxGridDBColumn;
    lgostovTEL: TcxGridDBColumn;
    lgostovEMAIL: TcxGridDBColumn;
    lgostovSPOL: TcxGridDBColumn;
    lgostovNAS_POSTA: TcxGridDBColumn;
    lgostovDRZAVA_ID: TcxGridDBColumn;
    lgostovFAX: TcxGridDBColumn;
    lgostovGOST_ID: TcxGridDBColumn;
    lgostovPOPUST_ID: TcxGridDBColumn;
    lgostovODSTOTEK: TcxGridDBColumn;
    edNaslov: TcxTextEdit;
    edPosta: TcxTextEdit;
    edDrz_id: TcxTextEdit;
    edDrzava: TcxTextEdit;
    edPosta_id: TcxTextEdit;
    edTel:   TcxTextEdit;
    edMail:  TcxTextEdit;
    edFax:   TcxTextEdit;
    edGost_id: TcxTextEdit;
    cbPog:   TcxCheckBox;
    cbSkup:  TcxCheckBox;
    cbRazsiri: TcxCheckBox;
    cbPonudbe: TcxCheckBox;
    grdwpaket: TcxGridDBColumn;
    grdwOpisStor: TcxGridDBColumn;
    sqlPon_exact_ms: TFDQuery;
    cxStyle2: TcxStyle;
    cxStyle3: TcxStyle;
    edDatumOd: TcxBarEditItem;
    edDatumDo: TcxBarEditItem;
    pnl_infopaket: TROS_L_okno;
    memo_paketinfo: TMemo;
    edGost: TcxTextEdit;
    grdSubGostDBTableView1: TcxGridDBTableView;
    grdSubGostLevel1: TcxGridLevel;
    grdSubGost: TcxGrid;
    grdSubGostDBTableView1NAZIV: TcxGridDBColumn;
    grdSubGostDBTableView1NAS_KRAJ: TcxGridDBColumn;
    grdSubGostDBTableView1NAS_ULICA: TcxGridDBColumn;
    grdSubGostDBTableView1DAT_ROJSTVA: TcxGridDBColumn;
    grdSubGostDBTableView1CRM: TcxGridDBColumn;
    grdSubGostDBTableView1STATUS: TcxGridDBColumn;
    grdSubGostDBTableView1OPOMBA: TcxGridDBColumn;
    grdSubGostDBTableView1OZNAKA: TcxGridDBColumn;
    grdSubGostDBTableView1TEL: TcxGridDBColumn;
    grdSubGostDBTableView1EMAIL: TcxGridDBColumn;
    grdSubGostDBTableView1SPOL: TcxGridDBColumn;
    grdSubGostDBTableView1GOST_ID: TcxGridDBColumn;
    cxStyle4: TcxStyle;
    sqlPonudbeDEST: TStringField;
    tblPonudbeDEST: TStringField;
    grdwDEST: TcxGridDBColumn;
    Panel1: TPanel;
    btn_zapripaketinfo: TcxButton;
    sqlService: TFDQuery;
    sqlService_ms: TFDQuery;
    dsService: TDataSource;
    psService: TDataSetProvider;
    Label1: TLabel;
    RzGroupBox4: TRzGroupBox;
    grdService: TcxGrid;
    grdServiceW: TcxGridDBTableView;
    cxGridLevel3: TcxGridLevel;
    cxButton5: TcxButton;
    cxButton6: TcxButton;
    grdServiceWSERVICE_ID: TcxGridDBColumn;
    grdServiceWSERVICE_NAZIV: TcxGridDBColumn;
    grdServiceWI: TcxGridDBColumn;
    edOseb: TdxBarSpinEdit;
    grdPromGostDBTableView1: TcxGridDBTableView;
    grdPromGostLevel1: TcxGridLevel;
    grdPromGost: TcxGrid;
    sqlPromGost: TFDQuery;
    dsPromGost: TDataSource;
    sqlPromGostOPERACIJA: TStringField;
    sqlPromGostR_ID: TFloatField;
    sqlPromGostD_ID: TFloatField;
    sqlPromGostHOTEL: TStringField;
    sqlPromGostIME_GOSTA: TStringField;
    sqlPromGostPRIHOD: TDateTimeField;
    sqlPromGostODHOD: TDateTimeField;
    sqlPromGostTIP_PROSTOR: TStringField;
    sqlPromGostSOB: TFloatField;
    sqlPromGostOSEB: TFloatField;
    sqlPromGostPRIJ: TFloatField;
    sqlPromGostOPOMBA: TStringField;
    sqlPromGostCENIK: TStringField;
    sqlPromGostS_ID: TFloatField;
    sqlPromGostSTORITEV: TStringField;
    sqlPromGostCENA: TFloatField;
    sqlPromGostPOG: TFloatField;
    sqlPromGostPARTNER: TStringField;
    sqlPromGostSTATUS_R: TStringField;
    sqlPromGostSTATUS: TStringField;
    grdPromGostDBTableView1OPERACIJA: TcxGridDBColumn;
    grdPromGostDBTableView1R_ID: TcxGridDBColumn;
    grdPromGostDBTableView1D_ID: TcxGridDBColumn;
    grdPromGostDBTableView1HOTEL: TcxGridDBColumn;
    grdPromGostDBTableView1IME_GOSTA: TcxGridDBColumn;
    grdPromGostDBTableView1PRIHOD: TcxGridDBColumn;
    grdPromGostDBTableView1ODHOD: TcxGridDBColumn;
    grdPromGostDBTableView1TIP_PROSTOR: TcxGridDBColumn;
    grdPromGostDBTableView1SOB: TcxGridDBColumn;
    grdPromGostDBTableView1OSEB: TcxGridDBColumn;
    grdPromGostDBTableView1PRIJ: TcxGridDBColumn;
    grdPromGostDBTableView1OPOMBA: TcxGridDBColumn;
    grdPromGostDBTableView1CENIK: TcxGridDBColumn;
    grdPromGostDBTableView1S_ID: TcxGridDBColumn;
    grdPromGostDBTableView1STORITEV: TcxGridDBColumn;
    grdPromGostDBTableView1CENA: TcxGridDBColumn;
    grdPromGostDBTableView1POG: TcxGridDBColumn;
    grdPromGostDBTableView1PARTNER: TcxGridDBColumn;
    grdPromGostDBTableView1STATUS_R: TcxGridDBColumn;
    grdPromGostDBTableView1STATUS: TcxGridDBColumn;
    sqlPromGostP_ID: TFloatField;
    sqlPromGostDNI: TFloatField;
    grdPromGostDBTableView1P_ID: TcxGridDBColumn;
    grdPromGostDBTableView1DNI: TcxGridDBColumn;
    sqlPromGostOBRAT_ID: TFloatField;
    sqlPromGost_ms: TFDQuery;
    edPodatkiG: TcxTextEdit;
    edStatus: TcxTextEdit;
    edOpomba: TcxMemo;
    edRojen: TcxTextEdit;
    edDni: TcxBarEditItem;
    dxTEL: TdxBarLargeButton;
    dxStTel: TdxBarEdit;
    dxButtonDummy: TdxBarLargeButton;
    pnlCall_C: TROS_L_okno;
    Panel7: TPanel;
    cxButton7: TcxButton;
    sqlCall_LOG: TFDQuery;
    sqlCall_LOGTEL: TStringField;
    sqlCall_LOGDATUM: TDateTimeField;
    sqlCall_LOGIME_GOSTA: TStringField;
    sqlCall_LOGGOST_ID: TFloatField;
    sqlCall_LOGNAZIV: TStringField;
    Panel8: TPanel;
    dsCall_LOG: TDataSource;
    grdCall_LOGDBTableView1: TcxGridDBTableView;
    grdCall_LOGLevel1: TcxGridLevel;
    grdCall_LOG: TcxGrid;
    grdCall_LOGDBTableView1DATUM: TcxGridDBColumn;
    grdCall_LOGDBTableView1IME_GOSTA: TcxGridDBColumn;
    grdCall_LOGDBTableView1OPOMBA: TcxGridDBColumn;
    grdCall_LOGDBTableView1NAZIV: TcxGridDBColumn;
    Label2: TLabel;
    edLogGost: TcxTextEdit;
    edLogGostId: TcxTextEdit;
    edLogOpomba: TcxMemo;
    cxPropertiesStore1: TcxPropertiesStore;
    edLogTel: TcxTextEdit;
    edLogDat: TcxTextEdit;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    dxTel_LOG: TdxBarLargeButton;
    dxBarButton1: TdxBarButton;
    dxBarButton2: TdxBarButton;
    sqlSubGostSPOROCILA: TStringField;
    dxBarLargeButton1: TdxBarLargeButton;
    sqlSubGostSPOROCILA_PREK: TStringField;
    pnl_zasedenost: TROS_L_okno;
    cxDBPivotGrid1: TcxDBPivotGrid;
    cxDBPivotGrid1NAZIV_HOT: TcxDBPivotGridField;
    cxDBPivotGrid1NAZIV_KAT: TcxDBPivotGridField;
    cxDBPivotGrid1NAZIV_TIP: TcxDBPivotGridField;
    cxDBPivotGrid1DATUM: TcxDBPivotGridField;
    cxDBPivotGrid1PROSTO: TcxDBPivotGridField;
    dxBarLargeButton2: TdxBarLargeButton;
    Label6: TLabel;
    cxLookupComboBox1: TcxLookupComboBox;
    Panel10: TPanel;
    cxDateEdit1: TcxDateEdit;
    Label7: TLabel;
    Label10: TLabel;
    cxDateEdit2: TcxDateEdit;
    btnRefresh: TButton;
    cxButton8: TcxButton;
    dxInfoBON: TdxBarLargeButton;
    WB: TWebBrowser;
    btnNovaRez: TcxButton;
    sqlPon_brez_invr: TFDQuery;
    cbCheckZased: TcxCheckBox;
    sqlPonudbeODBITEK_DAN: TFloatField;
    sqlPonudbeOBLIKA_PAKETA: TFloatField;
    sqlSubGostTEL_GSM: TStringField;
    sqlSubGostPOZOR: TStringField;
	  //edTelGSM: TcxTextEdit;
    tbldestinacije: TClientDataSet;
    tbldestinacijeDESTINACIJA_ID: TFloatField;
    tbldestinacijeNAZIV: TStringField;
    tbldestinacijeI: TFloatField;
    tblhoteli: TClientDataSet;
    tblhoteliHOTEL_ID: TFloatField;
    tblhoteliHOTEL_NAZIV: TStringField;
    tblhoteliI: TFloatField;
    tblhoteliDESTINACIJA_ID: TFloatField;
    tblhoteliOBRAT_ID: TFloatField;
    tblskupine: TClientDataSet;
    tblskupineSKUPINA_ID: TFloatField;
    tblskupineSKUPINA_NAZIV: TStringField;
    tblskupineI: TFloatField;
    tblService: TClientDataSet;
    tblServiceSERVICE_ID: TFloatField;
    tblServiceSERVICE_NAZIV: TStringField;
    tblServiceI: TFloatField;
    edTelGSM : TcxTextEdit;
    sqlCall_LOGOPOMBA: TStringField;
    sqlSubGostZZZS: TStringField;
    grdSubGostDBTableView1NAS_POSTA: TcxGridDBColumn;
    grdSubGostDBTableView1DRZAVA_ID: TcxGridDBColumn;
    grdSubGostDBTableView1FAX: TcxGridDBColumn;
    grdSubGostDBTableView1POPUST_ID: TcxGridDBColumn;
    grdSubGostDBTableView1ODSTOTEK: TcxGridDBColumn;
    grdSubGostDBTableView1SPOROCILA: TcxGridDBColumn;
    grdSubGostDBTableView1SPOROCILA_PREK: TcxGridDBColumn;
    grdSubGostDBTableView1TEL_GSM: TcxGridDBColumn;
    grdSubGostDBTableView1POZOR: TcxGridDBColumn;
    grdSubGostDBTableView1ZZZS: TcxGridDBColumn;
    sqlPon_brez_invrTPS: TFDQuery;
    sqlPromGostSOBA: TFloatField;
    grdPromGostDBTableView1SOBA: TcxGridDBColumn;
    sqlSubGostCrmId: TStringField;
    grdSubGostDBTableView1CrmId: TcxGridDBColumn;
    sqlPon_brez_invr_all: TFDQuery;
    sqlPon_all_old: TFDQuery;
    pnlBottom: TPanel;
    btClose: TButton;
    procedure cbDestinacChange(Sender: TObject);
    procedure grdPonudbeEnter(Sender: TObject);
    procedure cbDestinacClickCheck(Sender: TObject);
    procedure cbHoteliClickCheck(Sender: TObject);
    procedure edDatumOdExit(Sender: TObject);
    procedure edGostChange(Sender: TObject);
    procedure edGostEnter(Sender: TObject);
    procedure edGostExit(Sender: TObject);
    procedure edGostKeyDown(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure FormCreate(Sender: TObject);
    procedure btnPodatGostaClick(Sender: TObject);
    procedure btnVsebinaGostaClick(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: char);
    procedure edPosta_idKeyDown(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure edDrz_idKeyDown(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure edDrz_idExit(Sender: TObject);
    procedure edPosta_idExit(Sender: TObject);
    procedure btnSeznamRezClick(Sender: TObject);
    procedure btnRezervirajClick(Sender: TObject);
    procedure SpeedButton5Click(Sender: TObject);
    procedure btnPocistiClick(Sender: TObject);
    procedure sqlPonudbeCalcFields(DataSet: TDataSet);
    procedure edOsebChange(Sender: TObject);
    procedure btnPonudbaClick(Sender: TObject);
    procedure tblPonudbeCalcFields(DataSet: TDataSet);
    procedure SpeedButton2Click(Sender: TObject);
    procedure RadioGroup1Click(Sender: TObject);
    procedure btnRez_ponudbaClick(Sender: TObject);
    procedure cxGrid2DBTableView1IPropertiesChange(Sender: TObject);
    procedure cxGridDBTableView1IPropertiesChange(Sender: TObject);
    procedure SpeedButton3Click(Sender: TObject);
    procedure SpeedButton4Click(Sender: TObject);
    procedure cxButton1Click(Sender: TObject);
    procedure cxButton2Click(Sender: TObject);
    procedure cxButton3Click(Sender: TObject);
    procedure cxButton4Click(Sender: TObject);
    procedure grdwcponudbaPropertiesButtonClick(Sender: TObject;
      AButtonIndex: integer);
    procedure grdwcrezervacijaPropertiesButtonClick(Sender: TObject;
      AButtonIndex: integer);
    procedure btnzapriClick(Sender: TObject);
    procedure lgostovCustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var FDone: boolean);
    procedure grdwpaketPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure FormShow(Sender: TObject);
    procedure btn_zapripaketinfoClick(Sender: TObject);
    procedure grdwOpisStorPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure pnl_infopaketShow(Sender: TObject);
    procedure grdSubGostExit(Sender: TObject);
    procedure grdSubGostDBTableView1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure grdSubGostDBTableView1DblClick(Sender: TObject);
    procedure grdSubGostDBTableView1CustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var FDone: Boolean);
    procedure grddestinacWCustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var FDone: Boolean);
    procedure grdnastanitevWCustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var FDone: Boolean);
    procedure grdtipnastWCustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var FDone: Boolean);
    procedure tblhoteliFilterRecord(DataSet: TDataSet; var Accept: Boolean);
    procedure grdServiceWCustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var FDone: Boolean);
    procedure cxButton5Click(Sender: TObject);
    procedure cxButton6Click(Sender: TObject);
    procedure edDniExit(Sender: TObject);
    procedure edOsebExit(Sender: TObject);
    procedure edGost_idPropertiesChange(Sender: TObject);
    procedure grdPromGostDBTableView1OPERACIJAPropertiesButtonClick(
      Sender: TObject; AButtonIndex: Integer);
    procedure grdPromGostDBTableView1CustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var FDone: Boolean);
    procedure edDniCurChange(Sender: TObject);
    procedure dxTELClick(Sender: TObject);
    procedure dxStTelExit(Sender: TObject);
    procedure cxButton7Click(Sender: TObject);
    procedure edLogOpombaExit(Sender: TObject);
    procedure dxTel_LOGClick(Sender: TObject);
    procedure dxBarLargeButton1Click(Sender: TObject);
    procedure dxBarLargeButton2Click(Sender: TObject);
    procedure cxLookupComboBox1PropertiesEditValueChanged(Sender: TObject);
    procedure cxDateEdit1PropertiesEditValueChanged(Sender: TObject);
    procedure cxButton8Click(Sender: TObject);
    procedure cxDBPivotGrid1CustomDrawCell(Sender: TcxCustomPivotGrid;
      ACanvas: TcxCanvas; AViewInfo: TcxPivotGridDataCellViewInfo;
      var FDone: Boolean);
    procedure cxDBPivotGrid1CustomDrawColumnHeader(Sender: TcxCustomPivotGrid;
      ACanvas: TcxCanvas; AViewInfo: TcxPivotGridHeaderCellViewInfo;
      var FDone: Boolean);
    procedure btnRefreshClick(Sender: TObject);
    procedure dxInfoBonClick(Sender: TObject);
    procedure btnNovaRezClick(Sender: TObject);
    procedure sqlSubGostCalcFields(DataSet: TDataSet);
    procedure btCloseClick(Sender: TObject);
  private
    { Private declarations }
    tabindex: integer;
    Hint:     string;
    StDni, StOseb: integer;
    IzbranaDestinac: integer;
    Destinac_str, Hoteli_str, Skupine_str, Postrezba_str, VrstaCenika_str: string;
    DestinacAll_str : string;
    SeznamDestinac, SeznamHotelov, SeznamSkupin: TStringList;

    OdKreditor, DoKreditor:     longint;
    S_Sob, S_Gostov, S_Nocitev: longint;

    SifraGosta, ID_Gosta_tel: double;
    TestGost, Prvic :  boolean;
    Curr_CALL_C_ID : Integer;
    NazivGosta,Telefon,E_mail : string;
    Sporocila,Sporocila_prek : string;

    Opis_JS, Opis_VS, Opis_ID : integer;
    HTMLWindow2: IHTMLWindow2;
    procedure PostaviPregled;
    function NizDestinacij: string;
    function NizAllDestinacij : string;
    function NizHotelov: string;
    function NizSkupin: string;
    function NizPostrezba: string;
    function NizVrstaCenika: string;
    procedure PostaviVisino;
    procedure KreirajSeznamDestinac;
    procedure NapolniSeznamHotelov;
    procedure KreirajSeznamHotelov;
    procedure KreirajSeznamSkupin;
    procedure KreirajSeznamService;
    procedure IzbiraGostaIzSeznama;
    procedure PrikaziPrijavGosta;
    procedure PrikaziCRM_HOTEL;
    function KopirajPodatke: TClientdataset;
    procedure ZapisiRezervacijo(Stat: integer);
    procedure ZapisiGosta;
    procedure VpisiCallCenter_log;
    procedure UpdateCallCenter_log(ID : integer);
    procedure ObdelajCallCenter(Komunikacija : integer);
    procedure PocistiGosta;
    procedure PocistiCallCenter_log;
    procedure PodajOpis;
    procedure PostaviInPrikaziZasedenost;
  public
    { Public declarations }
    Def_Datum : TDateTime;
    Def_Destinac, Def_Obrat : integer;
    procedure PrikaziPonudbe;
//    procedure prikaz;
  end;

var
  frmPonudbe: TfrmPonudbe;
  fTopIndex:  integer;

implementation

uses
  DataObracun, DataSQL, UnitListeREC, FormQR_Prom_kreditor, Global_params, 
  UnitKonvertSQL, FormQR_Rezerv_kreditor, StrFunc, UnitPrevod, AsciiStandard, 
  OdjavaGlob, RecpGlob, DataGosti, DialogGosti, DataGostiIzbira, DialogOsnova, 
  Rezervacije, DataAIRezervacije, AppGlob, FormOpombeCrmGost, DataProstori, 
  DataKronologija, FormRecpMainHotel, DialogDodatneStoritve, Globals,
  DataAIOsnovaSeqRCP, FormGostiABC, DataZasedenost, FormInfoBon, DataStor_Cenik,
  BazeROS, DataDolocila, FormRCG_case, FormStylesRcp;

{$R *.DFM}

//procedure TfrmPonudbe.prikaz;
//begin
//
//  Self.DragMode    := dmManual;
//  Self.DragKind    := dkDock;
//  Self.BorderStyle := bsNone;
//  if not Self.Visible then
//  begin
////    self.ManualDock(frmRecpMain.pc);
////    if tabindex = -1 then
//      //tabindex := MainNarocila.fp.PageCount - 1;
////      tabindex := frmRecpMain.gettabindex(self);
//
//  end;
//  frmRecpMain.pc.Pages[tabindex].BringToFront;
//  if not Self.Visible then
//  begin
//    frmRecpMain.pc.ActivePage := frmRecpMain.pc.Pages[tabindex];
//    Show;
//  end
//  else
//  if frmRecpMain.pc.PageCount > 0 then
//  begin
//    frmRecpMain.pc.ActivePage := frmRecpMain.pc.Pages[tabindex];
//    frmRecpMain.pc.ActivePage.BringToFront;
//  end;
//
//end;

function SifraDestinacIzPozicije(Pozicija: integer): integer;
begin
  if (Pozicija < 0) or (Pozicija >= frmPonudbe.SeznamDestinac.Count) then
    Pozicija := 0;
  if frmPonudbe.SeznamDestinac.Count = 0 then
    Result := 0
  else
    Result := integer(frmPonudbe.SeznamDestinac.Objects[Pozicija]);
end;

function SifraHotelaIzPozicije(Pozicija: integer): integer;
begin
  if (Pozicija < 0) or (Pozicija >= frmPonudbe.SeznamHotelov.Count) then
    Pozicija := 0;
  if frmPonudbe.SeznamHotelov.Count = 0 then
    Result := 0
  else
    Result := integer(frmPonudbe.SeznamHotelov.Objects[Pozicija]);
end;

function SifraSkupineIzPozicije(Pozicija: integer): integer;
begin
  if (Pozicija < 0) or (Pozicija >= frmPonudbe.SeznamSkupin.Count) then
    Pozicija := 0;
  if frmPonudbe.SeznamSkupin.Count = 0 then
    Result := 0
  else
    Result := integer(frmPonudbe.SeznamSkupin.Objects[Pozicija]);
end;

function TfrmPonudbe.KopirajPodatke: TClientDataset;
var
  i:      integer;
  tabela: TclientDataset;
  bWasReadOnly : boolean;
  curField : TField;

  procedure ObdelajOdbitek;
  var
    Vr_odbitka : double;
  begin
    Vr_odbitka := 0;
    if Odbitek_prm AND
      ( (sqlPonudbe.FieldByName('ODBITEK_DAN').AsInteger = 1) OR (StDni > 1) ) then begin

      dmSQL.Query('select CENIK_SEST.VRSTA_STORITVE,CENIK_SEST.STORITEV_ID, CENIK_SEST.DOVOLJEN_POPUST '+
                  'from CENIK_SEST, CENIK_SESTAV_VR '+
                  'where CENIK_SEST.SES_CENIK_AI = CENIK_SESTAV_VR.SES_CENIK_AI '+
                   ' and CENIK_SESTAV_VR.VALUTA_ID = '+IntToStr(978) +
                   ' and CENIK_SESTAV_VR.CENA = 0 '+
                   ' and CENIK_SEST.VRSTA_STORITVE > 4 '+
                   ' and CENIK_SEST.CENIK_AI = '+IntToStr(sqlPonudbe.FieldByName('CENIK_AI').AsInteger),'dbRecepc');

      while not dmSQL.SQL.EOF do begin

        Vr_odbitka := Vr_odbitka +
                      VrednostOdbitka(sqlPonudbe.FieldByName('OBRAT_ID').AsInteger,
                                      dmSQL.SQL.FieldByName('VRSTA_STORITVE').AsInteger,
                                      dmSQL.SQL.FieldByName('STORITEV_ID').AsInteger,
                                      978,
                                      sqlPonudbe.FieldByName('CENIK_AI').AsInteger,
                                      edDatumOd.EditValue, edDatumDo.EditValue,
                                      sqlPonudbe.FieldByName('OBLIKA_PAKETA').AsInteger);

        dmSQL.SQL.Next;
      end;

      Vr_odbitka := Vr_odbitka / StDni;
    end;


    if Vr_odbitka <> 0 then begin

      tabela.FieldByName('CENA').AsFloat := tabela.FieldByName('CENA').AsFloat + Vr_odbitka;

      if tabela.FieldByName('CENA_NA_SOBO').AsInteger = 1 then
        tabela.FieldByName('Vrednost').AsFloat := tabela.FieldByName('CENA').AsFloat * StDni
      else
        tabela.FieldByName('Vrednost').AsFloat := tabela.FieldByName('CENA').AsFloat * StDni * StOseb;

    end;

  end;

begin
  tabela := TClientDataset.Create(self);
  tabela.active := False;

  tabela.FieldDefs.Clear;

  tabela.FieldDefs.Assign(sqlPonudbe.FieldDefs);
  //dodama calculated field vrednost

  tabela.FieldDefs.Add('Vrednost', ftFloat, 0, False);
  //podatki
  tabela.CreateDataSet;
  tabela.Open;

  //  sqlponudbe.First;

  while not sqlPonudbe.EOF do
  begin
    tabela.Insert;
    for i := 0 to sqlPonudbe.FieldCount - 1 do
      try
        curField := tabela.FieldByName(sqlPonudbe.Fields[i].FieldName);
        bWasReadOnly := curField.ReadOnly;

        if(bWasReadOnly) then curField.ReadOnly := false;

        curField.DisplayLabel := sqlPonudbe.Fields[i].DisplayLabel;
        curField.AsVariant    := sqlPonudbe.Fields[i].AsVariant;
        curField.DisplayWidth := sqlPonudbe.Fields[i].DisplayWidth;

        if(bWasReadOnly) then curField.ReadOnly := true;
      except
        on e: Exception do
          ShowMessage('NAPAKA :' + e.message);
      end;
    //      tblponudbe.Fields[i].AsVariant:=sqlponudbe.Fields[i].AsVariant;

    ObdelajOdbitek;

    tabela.post;
    try
      sqlPonudbe.Next;
    except
    end;
  end;

  tabela.FieldByName('STORITEV_ID').Alignment := taLeftJustify;
  tabela.FieldByName('PROSTIH').Alignment     := taLeftJustify;
  tabela.FieldByName('MIN_OSEB').Alignment    := taLeftJustify;
  tabela.FieldByName('MAX_OSEB').Alignment    := taLeftJustify;
  TFloatField(tabela.FieldByName('CENA')).DisplayFormat := '##,###,##0.00';
  TFloatField(tabela.FieldByName('CENA_IZ_CENIKA')).DisplayFormat := '##,###,##0.00';
  TFloatField(tabela.FieldByName('Vrednost')).DisplayFormat := '##,###,##0.00';

  Result := tabela;
end;


function TfrmPonudbe.NizDestinacij: string;
var
  I:     integer;
  D_str: string;
begin
  Result := '';
  D_str  := '';
  //  for I := 0 to cbDestinac.Items.Count-1 do begin
  //    if cbDestinac.ItemChecked[I] then begin
  //      if D_str<>'' then
  //        D_str := D_str + ',';

  //      D_str := D_str + IntToStr(SifraDestinacIzPozicije(I));
  //    end;
  //  end;
  //  Result := D_str;

//  tbldestinacije.DisableControls;
  tbldestinacije.First;
  while not tbldestinacije.EOF do begin
    if tbldestinacijeI.AsInteger = 1 then
    begin
      if D_str <> '' then
        D_str := D_str + ',';

      D_str := D_str + tbldestinacijeDESTINACIJA_ID.AsString;

    end;
    tbldestinacije.Next;
  end;
//  tbldestinacije.EnableControls;
  Result := D_str;

end;

function TfrmPonudbe.NizAllDestinacij: string;
var
  I:     integer;
  D_str: string;
begin
  Result := '';
  D_str  := '';

//  tbldestinacije.DisableControls;
  tbldestinacije.First;
  while not tbldestinacije.EOF do begin
   // if tbldestinacijeI.AsInteger = 1 then
    begin
      if D_str <> '' then
        D_str := D_str + ',';

      D_str := D_str + tbldestinacijeDESTINACIJA_ID.AsString;

    end;
    tbldestinacije.Next;
  end;
//  tbldestinacije.EnableControls;
  Result := D_str;

end;

function TfrmPonudbe.NizHotelov: string;
var
  I:     integer;
  H_str: string;
begin
  Result := '';
  H_str  := '';
  //  for I := 0 to cbHoteli.Items.Count-1 do begin
  //    if cbHoteli.ItemChecked[I] then begin
  //      if H_str<>'' then
  //        H_str := H_str + ',';

  //      H_str := H_str + IntToStr(SifraHotelaIzPozicije(I));
  //    end;
  //  end;
  //  Result := H_str;
  if not tblhoteli.Active then
    exit;

  tblhoteli.First;
  while not tblhoteli.EOF do
  begin
    if tblhoteliI.AsInteger = 1 then
    begin

      if H_str <> '' then
        H_str := H_str + ',';

      H_str := H_str + tblhoteliHOTEL_ID.AsString;

    end;

    tblhoteli.Next;

  end;
  Result := H_str;
end;

function TfrmPonudbe.NizSkupin: string;
var
  I:     integer;
  S_str: string;
begin
  Result := '';
  S_str  := '';
  //  for I := 0 to cbSkupine.Items.Count-1 do begin
  //    if cbSkupine.ItemChecked[I] then begin
  //      if S_str<>'' then
  //        S_str := S_str + ',';

  //      S_str := S_str + IntToStr(SifraSkupineIzPozicije(I));
  //    end;
  //  end;
  //  Result := S_str;

  if not tblskupine.Active then
    Exit;

  tblskupine.First;
  while not tblskupine.EOF do
  begin
    if tblskupineI.AsInteger = 1 then
    begin
      if S_str <> '' then
        S_str := S_str + ',';

      S_str := S_str + tblskupineSKUPINA_ID.AsString;
    end;
    tblskupine.Next;
  end;
  Result := S_str;
end;

function TfrmPonudbe.NizPostrezba: string;
var
  I, N:  integer;
  P_str: string;
begin
  Result := '';
  P_str  := '';
  N      := 0;

  if not tblService.Active then
    Exit;

  tblService.First;
  while not tblService.EOF do
  begin
    if tblServiceI.AsInteger = 1 then
    begin
      Inc(N);
      if P_str <> '' then
        P_str := P_str + ',';

      if tblServiceSERVICE_NAZIV.AsString = 'Najem' then
        P_str := P_str + '''' + '--' + ''''
      else
        P_str := P_str + '''' + tblServiceSERVICE_NAZIV.AsString + '''';
    end;
    tblService.Next;
  end;
  Result := P_str;

{  for i := 0 to pnlservice.ControlCount - 1 do
  begin
    if pnlservice.Controls[i] is TcxCheckBox then
    begin
      if TcxCheckBox(pnlservice.Controls[i]).Checked then
      begin
        Inc(N);
        if P_str <> '' then
          P_str := P_str + ',';

        if TcxCheckBox(pnlservice.Controls[i]).Caption = 'Najem' then
          P_str := P_str + '''' + '--' + ''''
        else
          P_str := P_str + '''' + TcxCheckBox(pnlservice.Controls[i]).Caption + '''';
      end;

    end;
  end;   }

  if (P_str = '') or (N = 4) then
    P_str := '-1';

  Result := P_str;
end;

function TfrmPonudbe.NizVrstaCenika: string;
begin
  Result := '0';

  if cbSkup.Checked then
    Result := Result + ',1';

  if cbPog.Checked then
    Result := Result + ',2';
end;

procedure TfrmPonudbe.KreirajSeznamDestinac;
begin
  //  if Assigned(SeznamDestinac) then
  //    SeznamDestinac.Free;
  tbldestinacije.Open;
  //  SeznamDestinac := TStringList.Create;
  //  SeznamDestinac.Clear;

  //  //  SeznamDestinac.AddObject('Vse destinacije', Pointer(0));

  //  dmSQL.Query('select DESTINACIJA_ID, NAZIV from DESTINACIJE ' +
  //    ' order by DESTINACIJA_ID', 'dbRecepc');

  //  while not dmSQL.SQL.EOF do
  //  begin
  //    SeznamDestinac.AddObject(dmSQL.SQL.FieldByName('NAZIV').AsString,
  //      Pointer(dmSQL.SQL.FieldByName(
  //      'DESTINACIJA_ID').AsInteger));
  //    dmSQL.SQL.Next;
  //  end;
end;

procedure TfrmPonudbe.NapolniSeznamHotelov;
var
  Stavek: string;
begin
  //  if Assigned(SeznamHotelov) then
  //    SeznamHotelov.free;

  Destinac_str := NizDestinacij;
  DestinacAll_str := NizAllDestinacij;

  //  SeznamHotelov := TStringList.Create;
  //  SeznamHotelov.Clear;

  tblhoteli.Close;

  if DestinacAll_str <> '' then
  begin

    Stavek := sqlH_osn.SQL.Text;
    Stavek := Replace(Stavek, ':HINT_replace', Hint, False);
//    sqlHoteli.SQL.Text := KonvertSQL.Prevedi_SQL(Replace(Stavek, ':DESTINACIJA_ID_replace',Destinac_str, False));
    sqlHoteli.SQL.Text := KonvertSQL.Prevedi_SQL(Replace(Stavek, ':DESTINACIJA_ID_replace',DestinacAll_str, False));

    tblhoteli.Open;



    //    while not sqlHoteli.EOF do begin
    //      SeznamHotelov.AddObject(sqlHoteli.FieldByName('HOTEL_NAZIV').AsString,
    //                              Pointer(sqlHoteli.FieldByName('HOTEL_ID').AsInteger));
    //      sqlHoteli.Next;
    //    end;
  end;
end;

procedure TfrmPonudbe.KreirajSeznamHotelov;
var
  Stavek: string;
begin
  //  if Assigned(SeznamHotelov) then
  //    SeznamHotelov.free;


  Destinac_str := NizDestinacij;
  tblhoteli.Filtered:=False;
  tblhoteli.Filtered:=true;


  //  SeznamHotelov := TStringList.Create;
  //  SeznamHotelov.Clear;

//  tblhoteli.Close;

//  if Destinac_str <> '' then
//  begin
//
//    Stavek := sqlH_osn.SQL.Text;
//    Stavek := Replace(Stavek, ':HINT_replace', Hint, False);
////    sqlHoteli.SQL.Text := KonvertSQL.Prevedi_SQL(Replace(Stavek, ':DESTINACIJA_ID_replace',Destinac_str, False));
////    sqlHoteli.SQL.Text := KonvertSQL.Prevedi_SQL(Replace(Stavek, ':DESTINACIJA_ID_replace',DestinacAll_str, False));
//
////    tblhoteli.Open;
//
//
//    //    while not sqlHoteli.EOF do begin
//    //      SeznamHotelov.AddObject(sqlHoteli.FieldByName('HOTEL_NAZIV').AsString,
//    //                              Pointer(sqlHoteli.FieldByName('HOTEL_ID').AsInteger));
//    //      sqlHoteli.Next;
//    //    end;
//  end;
end;

procedure TfrmPonudbe.KreirajSeznamSkupin;
var
  Stavek: string;
begin
  //  if Assigned(SeznamSkupin) then
  //    SeznamSkupin.free;

  Hoteli_str := NizHotelov;

  //  SeznamSkupin := TStringList.Create;
  //  SeznamSkupin.Clear;
  tblskupine.Close;
  if Hoteli_str <> '' then
  begin
    Stavek := sqlS_osn.SQL.Text;
    Stavek := Replace(Stavek, ':HINT_replace', Hint, False);
    sqlSkupine.SQL.Text := KonvertSQL.Prevedi_SQL(Replace(Stavek, ':HOTEL_ID_replace', Hoteli_str, False));
    //  sqlHoteli.ParamByName('DESTINACIJA_ID_replace').AsString := D_str;
    //    sqlSkupine.Open;
    tblskupine.Open;


    //    while not sqlSkupine.EOF do begin
    //      SeznamSkupin.AddObject(sqlSkupine.FieldByName('SKUPINA_NAZIV').AsString,
    //                             Pointer(sqlSkupine.FieldByName('SKUPINA_ID').AsInteger));
    //      sqlSkupine.Next;
    //    end;
  end;
end;

procedure TfrmPonudbe.KreirajSeznamService;
begin
  tblService.Open;
end;

procedure TfrmPonudbe.lgostovCustomDrawCell(Sender: TcxCustomGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; var FDone: boolean);
var
  //  ARec: TRect;
  status: string;
begin
  inherited;
  status :=
    VarAsType(AViewInfo.GridRecord.DisplayTexts[lgostovCRM.Index], varString);
  if SAVA_Tocka_prm then
    if Trim(Status) <> '' then
      ACanvas.Canvas.Font.Color := clGreen;

end;

function StVrstic(C: integer): integer;
var
  O: integer;
begin
  if C mod 3 > 0 then
    O := 1
  else
    O := 0;

  Result := Trunc(C / 3) + O;
end;

procedure TfrmPonudbe.PostaviVisino;
var
  V, L: integer;
begin
  //  V := pnlGlava.Height + pnlDestinac.Height + pnlHoteli.Height + pnlSkupine.Height + pnlService.Height +
  //       pnlCenik.Height + Panel6.Height + 6;
  //  if V < 240 then
  //    Panel2.Height := 240
  //  else
  //    Panel2.Height := V;

  //  grdSubGost.Top := edGost.Top + edGost.Height;
  //  grdSubGost.Left := edGost.Left;
  //  L := Panel4.Left + Panel4.Width - grdSubGost.Width;
  //  if L > Panel4.Left + edGost.Left then
  //    grdSubGost.Left := Panel4.Left + edGost.Left
  //  else
  //    grdSubGost.Left := L;
end;

procedure TfrmPonudbe.cbDestinacClickCheck(Sender: TObject);
var
  I: integer;
begin
  KreirajSeznamHotelov;

  //  cbHoteli.Height := 600;
  //  with cbHoteli do begin
  //    Items.Assign(SeznamHotelov);
  //    ItemIndex := 0;
  //    cbHoteli.Height := StVrstic(cbHoteli.Items.Count) * 20;
  //    if cbHoteli.Height < 20 then
  //      pnlHoteli.Height := 32
  //    else
  //      pnlHoteli.Height := cbHoteli.Height + 12;
  //  end;
  //  PostaviVisino;

  //  for I := 0 to cbHoteli.Items.Count-1 do begin
  //    cbHoteli.Checked[I] := true;
  //  end;

  cbHoteliClickCheck(Self);
end;

procedure TfrmPonudbe.cbHoteliClickCheck(Sender: TObject);
var
  I: integer;
begin
  KreirajSeznamSkupin;

  //  cbSkupine.Height := 600;
  //  with cbSkupine do begin
  //    Items.Assign(SeznamSkupin);
  //    ItemIndex := 0;
  //    cbSkupine.Height := StVrstic(cbSkupine.Items.Count) * 20;
  //    if cbSkupine.Height < 20 then
  //      pnlSkupine.Height := 32
  //    else
  //      pnlSkupine.Height := cbSkupine.Height + 12;
  //  end;
  //  PostaviVisino

  //  for I := 0 to cbSkupine.Items.Count-1 do begin
  //    if SifraSkupineIzPozicije(I) in [20,21] then
  //      cbSkupine.ItemChecked[I] := true;
  //  end;
end;

procedure TfrmPonudbe.cxButton1Click(Sender: TObject);
begin
  tblhoteli.First;
  while not tblhoteli.EOF do
  begin
    tblhoteli.edit;
    tblhoteliI.AsInteger := 1;
    tblhoteli.Post;
    tblhoteli.Next;
  end;

  KreirajSeznamSkupin;
end;

procedure TfrmPonudbe.cxButton2Click(Sender: TObject);
begin
  tblhoteli.First;
  while not tblhoteli.EOF do
  begin
    tblhoteli.edit;
    tblhoteliI.AsInteger := 0;
    tblhoteli.Post;
    tblhoteli.Next;
  end;
  KreirajSeznamSkupin;
end;

procedure TfrmPonudbe.cxButton3Click(Sender: TObject);
begin
  tblskupine.First;
  while not tblskupine.EOF do
  begin
    tblskupine.Edit;
    tblskupineI.AsInteger := 1;
    tblskupine.Post;
    tblskupine.Next;
  end;
end;

procedure TfrmPonudbe.cxButton4Click(Sender: TObject);
begin
  tblskupine.First;
  while not tblskupine.EOF do
  begin
    tblskupine.Edit;
    tblskupineI.AsInteger := 0;
    tblskupine.Post;
    tblskupine.Next;
  end;
end;

procedure TfrmPonudbe.cxButton5Click(Sender: TObject);
begin
  tblService.First;
  while not tblService.EOF do
  begin
    tblService.Edit;
    tblServiceI.AsInteger := 1;
    tblService.Post;
    tblService.Next;
  end;
end;

procedure TfrmPonudbe.cxButton6Click(Sender: TObject);
begin
  tblService.First;
  while not tblService.EOF do
  begin
    tblService.Edit;
    tblServiceI.AsInteger := 0;
    tblService.Post;
    tblService.Next;
  end;
end;

procedure TfrmPonudbe.cxButton7Click(Sender: TObject);
begin
  pnlCall_C.Hide;
end;

procedure TfrmPonudbe.cxButton8Click(Sender: TObject);
begin
  pnl_zasedenost.Hide;
end;

procedure TfrmPonudbe.cxGrid2DBTableView1IPropertiesChange(Sender: TObject);
begin
  KreirajSeznamHotelov;
  KreirajSeznamSkupin;
end;

procedure TfrmPonudbe.cxGridDBTableView1IPropertiesChange(Sender: TObject);
begin
  KreirajSeznamSkupin;
end;

procedure TfrmPonudbe.UpdateCallCenter_log(ID : integer);
begin
  if ID = 1 then
    dmSQL.Exec('UPDATE CALL_C_LOG SET OPOMBA = '''+edLogOpomba.Text+''''+
                 ' where CALL_C_ID = '+IntToStr(Curr_CALL_C_ID), 'dbRecepc')
  else
    dmSQL.Exec('UPDATE CALL_C_LOG SET IME_GOSTA = '''+edGost.Text+''''+
                                   ', GOST_ID = ' +  FloatToStr(SifraGosta) +
                 ' where CALL_C_ID = '+IntToStr(Curr_CALL_C_ID), 'dbRecepc');

  sqlCall_LOG.Close;
  sqlCall_LOG.ParamByName('TEL').AsString := Telefon;
  sqlCall_LOG.Open;

  edLogGost.Text := edGost.Text;
  edLogGostId.Text := FloatToStr(SifraGosta);

  if Call_C_Log_prm then
    pnlCall_C.Visible := true;
end;

procedure TfrmPonudbe.VpisiCallCenter_log;
var
  Datum : TDateTime;
begin
  Curr_CALL_C_ID := dmAIOsnovaSeqRCP.NovaSifra('AICALL_C_LOG');
  Datum := Now;

  dmSQL.Exec('INSERT INTO CALL_C_LOG (CALL_C_ID, TEL, DATUM, OSEBA_ID, IME_GOSTA, GOST_ID, OPOMBA) ' +
    'VALUES (' + IntToStr(Curr_CALL_C_ID) + ',' +
                 '''' + Telefon + '''' + ',' +
                 FormatSQLDateTime(Datum) + ',' +
                 IntToStr(AppGlob.Uporabnik) + ',' +
                 'NULL, NULL, NULL ' + ')','DBRECEPC');

  sqlCall_LOG.Close;
  sqlCall_LOG.ParamByName('TEL').AsString := Telefon;
  sqlCall_LOG.Open;

  edLogTel.Text := Telefon;
  edLogDat.Text := DateToStr(Datum);
  edLogGost.Text := '';
  edLogGostId.Text := '';
  edLogOpomba.Text := '';

  if Call_C_Log_prm then begin
    pnlCall_C.Visible := true;
    pnlCall_C.Repaint;
  end;
//  edGost.SetFocus;
end;

procedure TfrmPonudbe.ObdelajCallCenter(Komunikacija : integer);
var
//  Params : array[0..1] of Variant;
  dmSQL1: TdmSql;
  jezik, valuta: integer;
  Call_Tel,Call_Email : string;
  OK : boolean;

  procedure PrikaziGosta;
  begin
    SifraGosta     := dmsql1.sql.FieldByName('GOST_ID').AsFloat;
    dmKronologija.gdpr_gost(AppGlob.Uporabnik, SifraGosta, 1, 'HIS', c_gdrp_gost_vpogled);
    edGost.Text     := dmsql1.sql.FieldByName('NAZIV').AsString;
    edNaslov.Text   := dmsql1.sql.FieldByName('NAS_ULICA').AsString;
    edPosta_id.Text := dmsql1.sql.FieldByName('NAS_POSTA').AsString;
    edPosta.Text    := dmsql1.sql.FieldByName('NAS_KRAJ').AsString;
    edTel.Text      := dmsql1.sql.FieldByName('TEL').AsString;
    edTelGSM.Text   := dmsql1.sql.FieldByName('TEL_GSM').AsString;
    edFax.Text      := dmsql1.sql.FieldByName('FAX').AsString;
    edMail.Text     := dmsql1.sql.FieldByName('EMAIL').AsString;
    Sporocila       := dmsql1.sql.FieldByName('SPOROCILA').AsString;
    Sporocila_prek  := dmsql1.SQL.FieldByName('SPOROCILA_PREK').AsString;
    if dmsql1.sql.FieldByName('SPOL').AsString = 'Z' then
      edSpol.ItemIndex := 1
    else
      edSpol.ItemIndex := 0;
    edDrz_id.Text := dmsql1.sql.FieldByName('DRZAVA_ID').AsString;
    edDrzava.Text := NazivDrzave(dmsql1.sql.FieldByName('DRZAVA_ID').AsInteger, jezik, valuta);

    edGost_id.Text := FloatToStr(SifraGosta);

    edPodatkiG.Text  := Trim(edNaslov.Text) +', '+
                        Trim(edPosta_id.Text) +' '+
                        Trim(edPosta.Text) +', '+
                        Trim(edDrzava.Text);
    edStatus.Text := NazivStatusGosta(dmsql1.sql.FieldByName('STALNOST').AsInteger);
    edRojen.Text := FormatDateTime('dd.mm.yyyy',dmsql1.sql.FieldByName('DAT_ROJSTVA').AsDateTime);
    edOpomba.Text := dmsql1.sql.FieldByName('OPOMBA').AsString;

    if ActiveControl = edGost then
      edPodatkiG.SetFocus;

    PrikaziCRM_HOTEL;
    UpdateCallCenter_log(0);
    PrikaziPrijavGosta;
  end;

  procedure IzbiraGostaIzSeznamaTEL;
  var
    Gost: double;
    Naziv, naslov, kraj, rojen, opomba: string;
    drz_id : integer;
    spo:    string;
  begin
    if ListaGostovTEL(Call_Tel{Telefon}, Gost, Naziv, naslov, kraj, rojen, opomba, drz_id, spo) then begin

      dmsql1.query('SELECT GOST_ID, NAZIV, NAS_ULICA, NAS_POSTA, NAS_KRAJ, TEL, TEL_GSM, FAX, EMAIL, DRZAVA_ID, SPOL, POPUST_ID, ODSTOTEK, STALNOST, DAT_ROJSTVA, OPOMBA, SPOROCILA, SPOROCILA_PREK ' +
                    ' FROM GOST WHERE GOST_ID=' + FloatToStr(Gost), 'dbRecepc');
      if not dmsql1.Prazno then
        PrikaziGosta
      else begin
        PocistiGosta;
//        edGost.SetFocus;
      end;

    end
    else begin
      PocistiGosta;
//      edGost.SetFocus;
    end;
  end;

  procedure IzbiraGostaIzSeznamaEMAIL;
  var
    Gost: double;
    Naziv, naslov, kraj, rojen, opomba: string;
    drz_id : integer;
    spo:    string;
  begin
    if ListaGostovMAIL(Call_Email, Gost, Naziv, naslov, kraj, rojen, opomba, drz_id, spo) then begin

      dmsql1.query('SELECT GOST_ID, NAZIV, NAS_ULICA, NAS_POSTA, NAS_KRAJ, TEL, TEL_GSM, FAX, EMAIL, DRZAVA_ID, SPOL, POPUST_ID, ODSTOTEK, STALNOST, DAT_ROJSTVA, OPOMBA, SPOROCILA, SPOROCILA_PREK ' +
                    ' FROM GOST WHERE GOST_ID=' + FloatToStr(Gost), 'dbRecepc');
      if not dmsql1.Prazno then
        PrikaziGosta
      else begin
        PocistiGosta;
//        edGost.SetFocus;
      end;

    end
    else begin
      PocistiGosta;
//      edGost.SetFocus;
    end;
  end;

  function EdiniGost : boolean;
  begin
    dmSQL1.SQL.Next;
    Result := dmSQL1.SQL.EOF;
    if Result then
      dmSQL1.SQL.First;
  end;

  procedure Komunikacija_Telefon;
  begin
    Call_Tel := LTrim0(LTrimS(Telefon,'+'));

    if Length(Call_Tel)>8 then
      Call_Tel := Copy(Call_Tel, Length(Call_Tel)-7, 8);

//    Params[0] := Call_Tel;
//    Params[1] := Call_Tel;
    dmsql1.Query('select GOST_ID, NAZIV, NAS_ULICA, NAS_POSTA, NAS_KRAJ, TEL, TEL_GSM, FAX, EMAIL, DRZAVA_ID, SPOL, POPUST_ID, ODSTOTEK, STALNOST, DAT_ROJSTVA, OPOMBA, SPOROCILA, SPOROCILA_PREK '+
                    ' from GOST '+
//                   ' where REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(TEL,''('',''''),'')'',''''),''/'',''''),''.'',''''),'','',''''),''-'',''''),'' '',''''),''+'','''') like ''%:Tel%'''+
//                      ' or REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(FAX,''('',''''),'')'',''''),''/'',''''),''.'',''''),'','',''''),''-'',''''),'' '',''''),''+'','''') like ''%:Tel%'''
                   ' where REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(TEL,''('',''''),'')'',''''),''/'',''''),''.'',''''),'','',''''),''-'',''''),'' '',''''),''+'','''') like ''%'+Call_Tel+'%'''+
                      ' or REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(TEL_GSM,''('',''''),'')'',''''),''/'',''''),''.'',''''),'','',''''),''-'',''''),'' '',''''),''+'','''') like ''%'+Call_Tel+'%'''+
                      ' or REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(FAX,''('',''''),'')'',''''),''/'',''''),''.'',''''),'','',''''),''-'',''''),'' '',''''),''+'','''') like ''%'+Call_Tel+'%'''
                   , 'dbRecepc');
    if not dmsql1.Prazno then begin

//        if ((dmsql1.sql.FieldByName('TEL').AsString = Call_Tel{Telefon}) OR
//            (dmsql1.sql.FieldByName('TEL_GSM').AsString = Call_Tel{Telefon}) OR
//            (dmsql1.sql.FieldByName('FAX').AsString = Call_Tel{Telefon})) AND EdiniGost then
      if ( (Pos(Call_Tel, dmsql1.sql.FieldByName('TEL').AsString) <> 0) OR
           (Pos(Call_Tel, dmsql1.sql.FieldByName('TEL_GSM').AsString) <> 0) OR
           (Pos(Call_Tel, dmsql1.sql.FieldByName('FAX').AsString) <> 0)) AND EdiniGost then

        PrikaziGosta
      else
        IzbiraGostaIzSeznamaTEL;
    end
    else begin
      PocistiGosta;
//      edGost.SetFocus;
      MessageDlg(PrevedenTekst('Iskana telefonska številka ni vpisana v seznamu gostov!'), mtWarning, [mbOK], 0);
    end;
  end;

  procedure Komunikacija_Email;
  begin
    Call_Email := UpperCase(E_mail);
    dmsql1.Query('select GOST_ID, NAZIV, NAS_ULICA, NAS_POSTA, NAS_KRAJ, TEL, TEL_GSM, FAX, EMAIL, DRZAVA_ID, SPOL, POPUST_ID, ODSTOTEK, STALNOST, DAT_ROJSTVA, OPOMBA, SPOROCILA, SPOROCILA_PREK '+
                    ' from GOST '+
                   ' where upper(GOST.EMAIL) like ''%'+Call_Email+'%'''
                   , 'dbRecepc');
    if not dmsql1.Prazno then begin

      if EdiniGost then

        PrikaziGosta
      else
        IzbiraGostaIzSeznamaEMAIL;
    end
    else begin
      PocistiGosta;
//      edGost.SetFocus;
      MessageDlg(PrevedenTekst('Gost z iskanim elektronski naslov ne obstaja v seznamu!'), mtWarning, [mbOK], 0);

      if NazivGosta<>'' then begin
        edGost.Text     := NazivGosta;
//  edNaslov.Text   := '';
//  edPosta_id.Text := '';
//  edPosta.Text    := '';
//  edDrz_id.Text   := '';
//  edDrzava.Text   := '';
//  edTel.Text      := Telefon;
//  edTelGSM.Text   := '';
        edMail.Text     := E_mail;

      end;

    end;
  end;


begin
  TestGost := False;
  OK := false;

  try
    dmSQL1 := TdmSql.Create(self);

    if ID_Gosta_tel<>0 then begin
      dmsql1.Query('select GOST_ID, NAZIV, NAS_ULICA, NAS_POSTA, NAS_KRAJ, TEL, TEL_GSM, FAX, EMAIL, DRZAVA_ID, SPOL, POPUST_ID, ODSTOTEK, STALNOST, DAT_ROJSTVA, OPOMBA, SPOROCILA, SPOROCILA_PREK '+
                      ' from GOST '+
                   ' where GOST_ID = ' +  FloatToStr(ID_Gosta_tel)
                     , 'dbRecepc');
      if not dmsql1.Prazno then begin
        PrikaziGosta;
        OK := true;
      end;
    end;

    if not OK then begin

      if Komunikacija = 1 then
        Komunikacija_Telefon

      else if Komunikacija = 2 then
        Komunikacija_Email;


    end;

  finally
    dmSQL1.Free;
    dmSQL1 := nil;
  end;
end;

procedure TfrmPonudbe.dxBarLargeButton1Click(Sender: TObject);
begin
  try
    if frmGostiABC = nil then begin
      frmGostiABC:=TfrmGostiABC.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmGostiABC');
      Prevedi_formo(16, frmGostiABC);
    end;

    frmGostiABC.ObdelajListoGostovABC;
  finally
    frmGostiABC.Free;
    frmGostiABC:=Nil;
  end;
end;

procedure TfrmPonudbe.PostaviInPrikaziZasedenost;
var
  i : integer;
  OdObr, DoObr : integer;
//  f:TcxFilterCriteriaItemList;
begin
  OdObr := 1;
  DoObr := 999999;

  if Hoteli_str <> '' then begin
    dmSQL.Query('select MIN(STR_MESTO_ID) as OD_OBRATA, MAX(STR_MESTO_ID) as DO_OBRATA from HOTEL_STRM_KAT where HOTEL_ID in ('+Hoteli_str+')', 'dbRecepc');
    if not dmSQL.Prazno then begin
      OdObr := dmSQL.SQL.FieldByName('OD_OBRATA').AsInteger;
      DoObr := dmSQL.SQL.FieldByName('DO_OBRATA').AsInteger;
    end;
  end;

  dmZasedenost.PrikaziZasedenost(Destinac_str, OdObr,DoObr, cxDateEdit1.EditValue, cxDateEdit2.EditValue, 1,0,0);

  //if Prvic then begin
    for i := 0 to cxDBPivotGrid1.FieldCount - 1 do
      if cxDBPivotGrid1.Fields[i].Area in [faColumn, farow] then
        cxDBPivotGrid1.Fields[i].ExpandAll;
    Prvic := false;
  {  for i := 0 to pivot.FieldCount - 1 do
      if pivot.Fields[i].Area in [faColumn, farow] then
        pivot.Fields[i].CollapseAll;
    pivotexpanded := False; }
  //end;


//  cxDBPivotGrid1.DataController.Filter.FilterText:='NAZIV_HOT=''STR - HOTEL STRUNJAN (REC)''';
//  cxDBPivotGrid1.DataController.Filter.Active:=TRue;


end;

procedure TfrmPonudbe.dxBarLargeButton2Click(Sender: TObject);
begin
  cxDateEdit1.EditValue := edDatumOd.EditValue;
  if StDni > 10 then
    cxDateEdit2.EditValue := edDatumDo.EditValue
  else
    cxDateEdit2.EditValue := edDatumOd.EditValue+10;

  PostaviInPrikaziZasedenost;

  pnl_zasedenost.Top := ((Screen.Height - pnl_zasedenost.Height) div 2);
  pnl_zasedenost.Left := ((Screen.Width - pnl_zasedenost.Width) div 2);
  pnl_zasedenost.Show;
end;

procedure TfrmPonudbe.dxInfoBonClick(Sender: TObject);
begin
  try
    if frmInfoBon = nil then begin
      frmInfoBon:=TfrmInfoBon.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmInfoBon');
      Prevedi_formo(16, frmInfoBon);
    end;

    frmInfoBon.PrikaziInfoBON(frmPonudbe.Top);
  finally
    frmInfoBon.Free;
    frmInfoBon:=Nil;
  end;
end;

procedure TfrmPonudbe.cxDateEdit1PropertiesEditValueChanged(Sender: TObject);
begin
  if cxDateEdit2.EditValue <= cxDateEdit1.EditValue then
    cxDateEdit2.EditValue := cxDateEdit1.EditValue + 1;

  PostaviInPrikaziZasedenost;
end;

procedure TfrmPonudbe.cxDBPivotGrid1CustomDrawCell(Sender: TcxCustomPivotGrid;
  ACanvas: TcxCanvas; AViewInfo: TcxPivotGridDataCellViewInfo;
  var FDone: Boolean);
var
  I : Integer;
  Datum : TDateTime;
begin
 { if (not AViewInfo.Selected) AND
     (Pos('Total',AViewInfo.Column.GetDisplayText) = 0) AND
     (Pos('Total',AViewInfo.Row.GetDisplayText) = 0) then begin
     // 7 – Sobota, 1 - Nedelja
    if (DayOfWeek(StrToDateTime(AViewInfo.Column.GetDisplayText)) in [1,7]) then begin
      ACanvas.Brush.Color := clInfoBk; // clBtnFace;// clInfoBk;// clGreen //Barva Poljubna
    end;
  end; }

  if (not AViewInfo.Selected) then begin
    if (Pos('Total',AViewInfo.Column.GetDisplayText) = 0) AND
       (Pos('Total',AViewInfo.Row.GetDisplayText) = 0) then begin
     // 7 – Sobota, 1 - Nedelja
      if (DayOfWeek(StrToDateTime(AViewInfo.Column.GetDisplayText)) in [1,7]) then begin
        ACanvas.Brush.Color := clInfoBk; // clBtnFace;// clInfoBk;// clGreen //Barva Poljubna
      end;
    end
    else if AViewInfo.IsTotal AND (not AViewInfo.IsGrandTotal) then begin
      if (Pos('(REC)',AViewInfo.Row.GetDisplayText) <> 0) then
        ACanvas.Brush.Color := clMoneyGreen
      else
        ACanvas.Brush.Color := clSkyBlue;
    end;
  end;


(*  Datum := VarAsType(AViewInfo. DataField.Values[cxDBPivotGrid1DATUM.Index], varDate);
//    TcxCustomPivotGrid (Sender).ViewData. CellsAsText [AViewInfo. RowIndex, AViewInfo. ColumnIndex]);
//  Datum := VarAsType(AViewInfo.DataField.Values { .GridRecord.DisplayTexts[cxDBPivotGrid1DATUM.Index]}, varDate);

  if DayOfWeek(Datum) in [1,7] then begin
    ACanvas.Canvas.Brush.Color := clBtnFace;
    //Exit;
  end; *)
end;

procedure TfrmPonudbe.cxDBPivotGrid1CustomDrawColumnHeader(
  Sender: TcxCustomPivotGrid; ACanvas: TcxCanvas;
  AViewInfo: TcxPivotGridHeaderCellViewInfo; var FDone: Boolean);
var
  Datum : TDateTime;
  FBounds: TRect;
begin
(*  FBounds := AViewInfo.Bounds;
  ACanvas.FillRect(FBounds);
//  InflateRect(FBounds, -8, -8);
//  OffsetRect(FBounds, -4, -4);

  Datum := StrToDateTime(AViewInfo.DisplayText);
  if DayOfWeek(Datum) in [1,7] then begin
    ACanvas.Brush.Color := clInfoBk;
    //ACanvas.TextExtent('ddd');
    ACanvas.DrawTexT(formatdatetime('ddd dd.mm',Datum),FBounds, cxWordBreak or cxShowEndEllipsis);
    FDone := True;
  end;   *)
end;

procedure TfrmPonudbe.dxStTelExit(Sender: TObject);
begin
  if CallC_prm AND (Telefon <> dxStTel.CurText) then begin
    Telefon := dxStTel.CurText;
    VpisiCallCenter_log;
    ObdelajCallCenter(1);
  end;
end;

procedure TfrmPonudbe.dxTELClick(Sender: TObject);
var
  OK : boolean;
  RCG_id : Integer;
  ROS_id : integer;

  procedure PrecitajTEL;
  var
    s:string;
    AsciiFile:TextFile;
  begin
    AssignFile(AsciiFile,CallC_Pot_File_prm+CallC_File_prm);
    system.Reset(AsciiFile);
    ReadLn(AsciiFile,s);
    system.Close(AsciiFile);

    //if Telefon <> s then begin   - zapiše log tudi, èe je ista tel. številka
      Telefon := s;
      dxStTel.Text := Telefon;
      VpisiCallCenter_log;
    //end;
  end;

  procedure PrecitajSaleForce;
  var
    SalesforceIduporabnika : string;
    rezultat : GetLastRsTp;
  begin
    SalesforceIduporabnika := AppGlob.UporabniskoIme + SalesForceDomena_prm;
    try
      OK := false;
      repeat
//        rezultat := GetService1Soap.SfGetLast(SalesforceIduporabnika);
        rezultat := uServiceProvider.ClientSvc.Service.SfGetLast(SalesforceIduporabnika);
        OK := rezultat.Success; //  .fault = '';

        if OK then begin
          Telefon := rezultat.PhoneNumber;
          dxStTel.Text := Telefon;

          if rezultat.ROSGostId<>'' then
            try
              ID_Gosta_tel := StrToFloat(rezultat.ROSGostId);
            except
            end;

          if Telefon<>'' then
            VpisiCallCenter_log
          else
            OK := false;
        end;

        if not OK then
          OK := MessageDlg(PrevedenTekst('Pri povezavi s SalesForce je prišlo do napake! ')+rezultat.Message_+#13#13+
                           PrevedenTekst('Ali ponovim postopek?'),mtWarning,[mbYes,mbNo],0)=mrNo;
      until OK;
    finally
      rezultat.Free;
    end;
  end;

  procedure OdpriRezervacijo;
  begin
    Rezervacije.VsebinaRezervacije(ROS_id);
  end;

  procedure OdpriSeznam(storno : boolean);
  begin
    Rezervacije.SeznamRezervacijDirekt(TekociObrat,8,RCG_id, storno);  // po ref.st.
  end;

  function ObstajaRez_id(Rez_id : integer) : boolean;
  var
    Stavek : string;
    Params : array[0..0] of Variant;
  begin
    Stavek := 'select REZERVACIJA_ID from REZERVACIJA where REZERVACIJA_ID = :Rez_id';
    Params[0] := Rez_id;
    dmSQL.QueryPrm(Stavek, 'dbRecepc', Params);
    Result := (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('REZERVACIJA_ID').AsInteger = Rez_id);

    if not Result then
      MessageDlg(PrevedenTekst('Rezervacija št.'+IntToStr(Rez_id)+' ne obstaja!'),mtError,[mbOk],0);
  end;

  function ObstajaRez_RCG_id : boolean;
  var
    Stavek : string;
    Params : array[0..0] of Variant;
  begin
    Stavek := 'select Min(R.REZERVACIJA_ID) R_ID, count(RD.REZERVACIJA_ID) STORNO, count(1) CNT '+
              ' from REZERVACIJA R left outer join REZERV_DOLOCILA RD on RD.REZERVACIJA_ID = R.REZERVACIJA_ID and coalesce(RD.STATUS,'' '')=''S'''+
              ' where RCG_ID = :RCG_id';
    Params[0] := RCG_id;
    dmSQL.QueryPrm(Stavek, 'dbRecepc', Params);

    if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('CNT').AsInteger>0) AND (dmSQL.SQL.FieldByName('R_ID').AsInteger<>0) then begin
      Result := true;

      if (dmSQL.SQL.FieldByName('CNT').AsInteger=1) then
        Rezervacije.VsebinaRezervacije(dmSQL.SQL.FieldByName('R_ID').AsInteger)
      else
        OdpriSeznam(dmSQL.SQL.FieldByName('STORNO').AsInteger<>0);

    end
    else
      Result := false;

  end;


var
  Komunikacija : integer;
begin
  Telefon := '';
  E_mail := '';
  ID_Gosta_tel := 0;


  if RCG_prm then begin
    OK := frmRCG_case.ObdelajRCG(RCG_id, ROS_id, Komunikacija, NazivGosta, Telefon, E_mail);

    if OK then begin

      if (ROS_id <> 0) AND ObstajaRez_id(ROS_id) then
        OdpriRezervacijo
      else if not ObstajaRez_RCG_id then
        ObdelajCallCenter(Komunikacija);

    end;

  end
  else begin

    if SalesForce_prm then
      PrecitajSaleForce
    else
      PrecitajTEL;

    if Telefon<>'' then
      ObdelajCallCenter(1);
  end;
end;

procedure TfrmPonudbe.dxTel_LOGClick(Sender: TObject);
begin
//    Rezervacije.SeznamRezervacijDirekt(TekociObrat,8,347651);  // po ref.st.

  if Curr_CALL_C_ID <> 0 then
    pnlCall_C.Visible := true;
end;

procedure TfrmPonudbe.PrikaziPonudbe;
var
  D: TDateTime;
  I: integer;
begin
  TestGost := False;

  RadioGroup1.ItemIndex := 3;

  IzbranaDestinac := 0;
  if RecpGlob.KontrolaPogOce_prm and (Destinacija_prm <> 0) then
    IzbranaDestinac := Destinacija_prm;

  //pnlDestinac.Visible := RecpGlob.KontrolaPogOce_prm AND (Destinacija_prm=0);
  grddestinac.Visible := RecpGlob.KontrolaPogOce_prm and (Destinacija_prm = 0);

  // if pnlDestinac.Visible then begin
  KreirajSeznamDestinac;

  NapolniSeznamHotelov;
  //    cbDestinac.Height := 600;
  //    with cbDestinac do begin
  //      Items.Assign(SeznamDestinac);
  //      ItemIndex := 0;
  //      cbDestinac.Height := StVrstic(cbDestinac.Items.Count-1) * 20;
  //      if cbDestinac.Height < 20 then
  //        pnlDestinac.Height := 32
  //      else
  //        pnlDestinac.Height := cbDestinac.Height + 12;
  //    end;
  // end;
  cbDestinacClickCheck(Self);
{   try
     tblService.Active:=True;
   except
         on e:exception do
         showmessage(e.Message);
   end;     }
  KreirajSeznamService;
  //  cbPostrezba.Checked[1] := true;
{  for I := 0 to cbPostrezba.Items.Count-1 do
    cbPostrezba.Checked[I] := true; }


  edDatumOd.EditValue := Date;
  edDatumDo.EditValue := Date + 1;
  edDatumOdExit(Self);

  dxStTel.Text := '';
  Telefon := '';
  Curr_CALL_C_ID := 0;

  edOseb.CurValue := 2;
  StOseb := 2;
  btnPocistiClick(Self);

  //  ActiveControl := edDatumOd;
  edDatumOd.SetFocus(True);

  tblPonudbe.Active := False;

  //  ShowModal;
  Show;

end;

procedure TfrmPonudbe.PostaviPregled;
var
  Stavek:     string;
  MejniCenik: integer;
  StartTime, StopTime: TDateTime;

(*  !!!!!

natanèen prikaz paketov: dnevne cene + paketi = št. noèitev
  WHERE :StNocitev BETWEEN CENIK_SEST.KOLICINA AND CASE WHEN CENIK_SEST.KOLICINA = 1 THEN 255 ELSE CENIK_SEST.KOLICINA END

vse kar pade v obmoèje št. noèitev: dnevne cene + paketi s kolièinoz manjšo ali enako s št. noèitev
  WHERE CENIK_SEST.KOLICINA BETWEEN 1 AND :StNocitev


*)

  procedure ShraniText;
  var
    AsciiFile:TextFile;
    FileName : string;
  begin
    try
      FileName := ExeFilePath + 'SQL_PON.TXT';

      if not FileExists(FileName) then begin
        AssignFile(AsciiFile,FileName);
        Rewrite(AsciiFile);
        system.Reset(AsciiFile);
        system.Append(AsciiFile);
        Write(AsciiFile,'[SQL]');
        Flush(AsciiFile);
        CloseFile(AsciiFile);
      end;

      with TIniFile.Create(FileName) do begin
        WriteString('SQL', sqlPonudbe.SQL.Text,'!!!!!!!!!!!!!!!!!!!!!!!!!!');
        Free;
      end;

    except
    end;

  end;


begin
  Destinac_str    := NizDestinacij;
  Hoteli_str      := NizHotelov;
  Skupine_str     := NizSkupin;
  Postrezba_str   := NizPostrezba;
  VrstaCenika_str := NizVrstaCenika;

  if (Destinac_str <> '') and (Hoteli_str <> '') and (Skupine_str <> '') then
  begin

    StartTime := Now;

    sqlponudbe.active := False;
    sqlPonudbe.Close;


    if MsSQL then begin
      Stavek := sqlPon_exact_ms.SQL.Text;
    end
    else begin
      if not cbCheckZased.Checked then begin
        if cbRazsiri.Checked then
          Stavek := sqlPon_brez_invr_all.SQL.Text
        else
          Stavek := sqlPon_brez_invr.SQL.Text;
      end
      else begin
        if cbRazsiri.Checked then
          Stavek := sqlPon_all.SQL.Text
        else
          Stavek := sqlPon_exact.SQL.Text;
      end;
    end;


    Stavek := Replace(Stavek, ':HINT_replace', Hint, False);

    Stavek := Replace(Stavek, '999000', IntToStr(MAX_POG_CENIK), False);
    Stavek := Replace(Stavek, ':DESTINACIJA_ID_replace', Destinac_str, False);
    Stavek := Replace(Stavek, ':HOTEL_ID_replace', Hoteli_str, False);
    Stavek := Replace(Stavek, ':SKUPINA_ID_replace', Skupine_str, False);
    Stavek := Replace(Stavek, ':POSTREZBA_replace', Postrezba_str, False);
    Stavek := Replace(Stavek, ':VRSTA_CENIKA_replace', VrstaCenika_str, False);

    sqlPonudbe.SQL.Text := Stavek;

(*
// begin ??
   sqlPonudbe.ResourceOptions.ParamCreate := False;

  with sqlPonudbe.Params do begin
    Clear;
    with Add do begin
      Name := 'DatumOd';
      DataType := ftDateTime;
      ParamType := ptInput;
    end;

    with Add do begin
      Name := 'DatumDo';
      DataType := ftDateTime;
      ParamType := ptInput;
    end;

    with Add do begin
      Name := 'PONUDBA';
      DataType := ftDateTime;
      ParamType := ptInput;
    end;

    with Add do begin
      Name := 'StNocitev';
      DataType := ftInteger;
      ParamType := ptInput;
    end;

    with Add do begin
      Name := 'MEJNI_CENIK_ID';
      DataType := ftInteger;
      ParamType := ptInput;
    end;
    with Add do begin
      Name := 'MAX_POG_CENIK';
      DataType := ftInteger;
      ParamType := ptInput;
    end;
  end;


// end ??
*)

    if cbPog.Checked then
      MejniCenik := 0
    else
      MejniCenik := MAX_POG_CENIK;

    if MsSQL then begin

      Stavek := Replace(Stavek, ':DatumOd','CONVERT(datetime,'''+FormatDateTime('dd.mm.yyyy',edDatumOd.EditValue)+''',104)', False);
      Stavek := Replace(Stavek, ':DatumDo', 'CONVERT(datetime,'''+FormatDateTime('dd.mm.yyyy',edDatumDo.EditValue - 1)+''',104)', False);
      Stavek := Replace(Stavek, ':StNocitev', IntToStr(Trunc(edDatumDo.EditValue - edDatumOd.EditValue)), False);
      Stavek := Replace(Stavek, ':PONUDBA', IntToStr(Ord(cbPonudbe.Checked)), False);
      Stavek := Replace(Stavek, ':MEJNI_CENIK_ID', IntToStr(MejniCenik), False);
      Stavek := Replace(Stavek, ':MAX_POG_CENIK', IntToStr(MAX_POG_CENIK), False);

      sqlPonudbe.SQL.Text := Stavek;

      //ShraniText;

    end
    else begin

      sqlPonudbe.ParamByName('DatumOd').AsDateTime := edDatumOd.EditValue;
      sqlPonudbe.ParamByName('DatumDo').AsDateTime := edDatumDo.EditValue - 1;
      //sqlPonudbe.ParamByName('DatumOd').AsDateTime :=StrToDate(edDatumOd.EditValue);
      //sqlPonudbe.ParamByName('DatumDo').AsDateTime :=StrToDate(edDatumOd.EditValue);
      sqlPonudbe.ParamByName('StNocitev').AsInteger := Trunc(edDatumDo.EditValue - edDatumOd.EditValue);
      sqlPonudbe.ParamByName('PONUDBA').AsInteger := Ord(cbPonudbe.Checked);
      sqlPonudbe.ParamByName('MEJNI_CENIK_ID').AsInteger := MejniCenik;
      sqlPonudbe.ParamByName('MAX_POG_CENIK').AsInteger := MAX_POG_CENIK;
      if cbCheckZased.Checked AND cbRazsiri.Checked then begin
        sqlPonudbe.ParamByName('WEB').AsInteger     := -1;
//        sqlPonudbe.ParamByName('POGODBA_ID_REPLACE').AsString := '-1';
        sqlPonudbe.ParamByName('TIP_PROSTOR_ID_REPLACE').AsString := '-1';
      end;

    end;


//    sqlPonudbe.Prepare;
    sqlPonudbe.Open;

    if tblPonudbe <> nil then
    begin
      tblPonudbe.Close;
      tblPonudbe.Free;
      tblPonudbe := nil;
    end;

    tblPonudbe := KopirajPodatke;
    dsPonudbe.DataSet := tblPonudbe;
    sqlPonudbe.Close;

    StopTime := Now;
    dmKronologija.VpisiKronologijo(0, AppGlob.Uporabnik, Now,
      'PONUDBA - Start: ' + FormatDateTime('dd.mm.yyyy hh:nn:ss', StartTime) +
      ' Stop: ' + FormatDateTime('hh:nn:ss', StopTime) + ' Traja: ' +
      FormatDateTime('hh:nn:ss', StopTime - StartTime) + '  - ' + Hint);

  end;
end;

procedure TfrmPonudbe.cbDestinacChange(Sender: TObject);
begin
  //  IzbranaDestinac := SifraDestinacIzPozicije(cbDestinac.ItemIndex);
end;

procedure TfrmPonudbe.grddestinacWCustomDrawCell(Sender: TcxCustomGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
  var FDone: Boolean);
var
  I : Integer;
begin
  I := VarAsType(AViewInfo.GridRecord.DisplayTexts[grddestinacWI.Index], varInteger);
  if I = 1 then begin
    ACanvas.Canvas.Brush.Color := clSkyBlue; // clMoneyGreen {...  $0080FFFF};
//    ACanvas.Canvas.Font.Color := clWhite;
//    ACanvas.Canvas.Font.Style := [fsBold];
  end else if AViewInfo.GridRecord.Focused then begin
    ACanvas.Canvas.Brush.Color := clWhite;
    ACanvas.Canvas.Font.Color := clBlack;
  end;
end;

procedure TfrmPonudbe.grdnastanitevWCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var FDone: Boolean);
var
  I : Integer;
begin
try
  I := VarAsType(AViewInfo.GridRecord.DisplayTexts[grdnastanitevWI.Index], varInteger);
  if I = 1 then begin
    ACanvas.Canvas.Brush.Color := clSkyBlue; // clMoneyGreen {...  $0080FFFF};
//    ACanvas.Canvas.Font.Color := clWhite;
//    ACanvas.Canvas.Font.Style := [fsBold];
  end else if AViewInfo.GridRecord.Focused then begin
    ACanvas.Canvas.Brush.Color := clWhite;
    ACanvas.Canvas.Font.Color := clBlack;
  end;
except

end;
end;

procedure TfrmPonudbe.grdPonudbeEnter(Sender: TObject);
begin
  PostaviPregled;
end;

procedure TfrmPonudbe.grdPromGostDBTableView1CustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var FDone: Boolean);
var
  oper,status: string;
  prij: integer;
begin
  try
//    if AViewInfo.GridRecord.Focused then
//      Exit;

    oper := VarAsType(AViewInfo.GridRecord.DisplayTexts[grdPromGostDBTableView1OPERACIJA.Index], varString);
    status := VarAsType(AViewInfo.GridRecord.DisplayTexts[grdPromGostDBTableView1STATUS.Index], varString);
    prij := VarAsType(AViewInfo.GridRecord.DisplayTexts[grdPromGostDBTableView1PRIJ.Index], varInteger);

    if (status = 'S') then begin
      ACanvas.Canvas.Brush.Color := clWhite;
      ACanvas.Canvas.Font.Color := clSilver;
    end

    else if (prij = 0) then begin
      ACanvas.Canvas.Brush.Color := clWhite;
      //ACanvas.Canvas.Font.Color := clSilver;
      ACanvas.Canvas.Font.Color := clRed;
//      ACanvas.Canvas.Font.Style := [fsItalic]
    end

    else if oper = 'R' then begin
      ACanvas.Canvas.Brush.Color := clMoneyGreen;
      ACanvas.Canvas.Font.Color := clBlack;
    end

    else begin
      ACanvas.Canvas.Brush.Color := clSilver; //$00DFDFDF;
      ACanvas.Canvas.Font.Color := clBlack;
    end;

  except
  end;
end;

procedure TfrmPonudbe.grdPromGostDBTableView1OPERACIJAPropertiesButtonClick(
  Sender: TObject; AButtonIndex: Integer);
begin
   if sqlPromGostOPERACIJA.AsString = 'R' then
     Rezervacije.VsebinaRezervacije(sqlPromGostR_ID.AsInteger)
   else begin
      try
        if DlgDodatneStoritve = nil then begin
           DlgDodatneStoritve:=TDlgDodatneStoritve.create(self);
           Prevedi_formo(11, DlgDodatneStoritve);
        end;

        TekociObrat := sqlPromGostOBRAT_ID.AsInteger;
        Tekocaprijava := sqlPromGostP_ID.AsInteger;
        DlgDodatneStoritve.IzpisDodatnih:=False;
        DlgDodatneStoritve.Showmodal;

      finally
        DlgDodatneStoritve.Free;
        DlgDodatneStoritve:=Nil;
      end;
   end;
end;

procedure TfrmPonudbe.ZapisiGosta;
var
  jezik, valuta: integer;
begin
  SifraGosta      := sqlSubGostGOST_ID.Value;
  dmKronologija.gdpr_gost(AppGlob.Uporabnik, SifraGosta, 1, 'HIS', c_gdrp_gost_vpogled);
  edGost_id.Text  := FloatToStr(SifraGosta);
  edGost.Text     := sqlSubGostNAZIV.AsString;
  edNaslov.Text   := sqlSubGostNAS_ULICA.AsString;
  edPosta_id.Text := sqlSubGostNAS_POSTA.AsString;
  edPosta.Text    := sqlSubGostNAS_KRAJ.AsString;
  edTel.Text      := sqlSubGostTEL.AsString;
  edTelGSM.Text   := sqlSubGostTEL_GSM.AsString;
  edFax.Text      := sqlSubGostFAX.AsString;
  edMail.Text     := sqlSubGostEMAIL.AsString;
  Sporocila       := sqlSubGostSPOROCILA.AsString;
  Sporocila_prek  := sqlSubGostSPOROCILA_PREK.AsString;
  if sqlSubGostSPOL.AsString = 'Z' then
    edSpol.ItemIndex := 1
  else
    edSpol.ItemIndex := 0;
  edDrz_id.Text := sqlSubGostDRZAVA_ID.AsString;
  edDrzava.Text := NazivDrzave(sqlSubGostDRZAVA_ID.AsInteger, jezik, valuta);

  edPodatkiG.Text  := Trim(edNaslov.Text) +', '+
                      Trim(edPosta_id.Text) +' '+
                      Trim(edPosta.Text) +', '+
                      Trim(edDrzava.Text);
  edStatus.Text := sqlSubGostSTATUS.AsString;
  edRojen.Text := FormatDateTime('dd.mm.yyyy',sqlSubGostDAT_ROJSTVA.AsDateTime);
  edOpomba.Text := sqlSubGostOPOMBA.AsString;


  edPodatkiG.SetFocus;
  PrikaziCRM_HOTEL;
  if Curr_CALL_C_ID<>0 then
    UpdateCallCenter_log(0);
  PrikaziPrijavGosta;
end;

procedure TfrmPonudbe.grdServiceWCustomDrawCell(Sender: TcxCustomGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
  var FDone: Boolean);
var
  I : Integer;
begin
try
  I := VarAsType(AViewInfo.GridRecord.DisplayTexts[grdServiceWI.Index], varInteger);
  if I = 1 then begin
    ACanvas.Canvas.Brush.Color := clSkyBlue; // clMoneyGreen {...  $0080FFFF};
//    ACanvas.Canvas.Font.Color := clWhite;
//    ACanvas.Canvas.Font.Style := [fsBold];
  end else if AViewInfo.GridRecord.Focused then begin
    ACanvas.Canvas.Brush.Color := clWhite;
    ACanvas.Canvas.Font.Color := clBlack;
  end;
except

end;
end;

procedure TfrmPonudbe.grdSubGostDBTableView1CustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var FDone: Boolean);
var
  status: string;
begin
  inherited;

  if AViewInfo.GridRecord.Focused {and grdSubGost.Focused} then
    Exit;


  status := VarAsType(AViewInfo.GridRecord.DisplayTexts[sqlSubGostCRM.Index], varString);
  if SAVA_Tocka_prm then
    if Trim(Status) <> '' then begin
      ACanvas.Canvas.Font.Color := clGreen;
      ACanvas.Canvas.Font.Style := [fsBold];
    end;

  status := VarAsType(AViewInfo.GridRecord.DisplayTexts[sqlSubGostZZZS.Index], varString);
  if KontrolaZZZS_prm then
    if Trim(status) = 'DA' then
      ACanvas.Canvas.Font.Color := clGreen;

  status := VarAsType(AViewInfo.GridRecord.DisplayTexts[sqlSubGostPOZOR.Index], varString);
  if Trim(status) = '2' then begin
    ACanvas.Canvas.Font.Color := clRed;
  end;

end;

procedure TfrmPonudbe.grdSubGostDBTableView1DblClick(Sender: TObject);
begin
  ZapisiGosta;
end;

procedure TfrmPonudbe.grdSubGostDBTableView1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
var
  jezik, valuta: integer;
begin
  if Key = VK_Return then begin
    ZapisiGosta;
  end;
end;

procedure TfrmPonudbe.grdSubGostExit(Sender: TObject);
begin
  if ActiveControl <> edGost then
    grdSubGost.Visible := false;
end;

procedure TfrmPonudbe.grdtipnastWCustomDrawCell(Sender: TcxCustomGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
  var FDone: Boolean);
var
  I : Integer;
begin
  I := VarAsType(AViewInfo.GridRecord.DisplayTexts[grdtipnastWI.Index], varInteger);
  if I = 1 then begin
    ACanvas.Canvas.Brush.Color := clSkyBlue; // clMoneyGreen {...  $0080FFFF};
//    ACanvas.Canvas.Font.Color := clWhite;
//    ACanvas.Canvas.Font.Style := [fsBold];
  end else if AViewInfo.GridRecord.Focused then begin
    ACanvas.Canvas.Brush.Color := clWhite;
    ACanvas.Canvas.Font.Color := clBlack;
  end;
end;

procedure TfrmPonudbe.edDatumOdExit(Sender: TObject);
begin
  if edDatumDo.EditValue <= edDatumOd.EditValue then
    edDatumDo.EditValue := edDatumOd.EditValue + 1;

  StDni := Trunc(edDatumDo.EditValue) - Trunc(edDatumOd.EditValue);
  edDni.EditValue := StDni;
end;

procedure TfrmPonudbe.edDniCurChange(Sender: TObject);
begin
  try
    StDni := Trunc(edDni.CurEditValue);
    edDatumDo.EditValue := edDatumOd.EditValue + StDni;
  finally
  end;
end;

procedure TfrmPonudbe.edDniExit(Sender: TObject);
begin
  edDni.EditValue := StDni;
end;

procedure TfrmPonudbe.edOsebChange(Sender: TObject);
var
  C: integer;
begin
  try
    StOseb := Trunc(edOseb.CurValue);
    //Val(edOseb.EditValue, StOseb, C);
  except
  end;
end;


procedure TfrmPonudbe.edOsebExit(Sender: TObject);
begin
  edOseb.CurValue := StOseb;
end;

procedure TfrmPonudbe.grdwcponudbaPropertiesButtonClick(Sender: TObject;
  AButtonIndex: integer);
begin
  btnRez_ponudbaClick(Sender);
end;

procedure TfrmPonudbe.grdwcrezervacijaPropertiesButtonClick(Sender: TObject;
  AButtonIndex: integer);
begin
  btnRezervirajClick(Sender);
end;

procedure LoadHtmlIntoBrowser(browser: TWebBrowser; const html: String);
var
  memStream: TMemoryStream;
begin
  //-------------------
  // Load a blank page.
  //-------------------
  browser.Navigate('about:blank');
  while browser.ReadyState <> READYSTATE_COMPLETE do begin
    Sleep(5);
    Application.ProcessMessages;
  end;
  //---------------
  // Load the html.
  //---------------
  memStream := TMemoryStream.Create;
  memStream.Write(Pointer(html)^,Length(html));
  memStream.Seek(0,0);
  (browser.Document as IPersistStreamInit).Load(
    TStreamAdapter.Create(memStream));
  memStream.Free;
end;

procedure TfrmPonudbe.pnl_infopaketShow(Sender: TObject);
var
  aStream: TMemoryStream;
  HTMLStr:String;
var
  Firma_id : integer;

begin
(*  //memo_paketinfo.Lines.Clear;

  wb.Navigate('about:blank');
  dmSQL.Query('select DESTINACIJA_ID,NAZIV,FIRMA from DESTINACIJE '+
              ' where '+IntToStr(tblPonudbe.fieldByName('OBRAT_ID').AsInteger)+' between STRM_ID_OD and STRM_ID_DO', 'dbRecepc');
  if not dmSQL.Prazno then
    Firma_id := dmSQL.SQL.FieldByName('FIRMA').AsInteger;

  tblPonudbe.Active := true;

  dmSQL.Query('select NAZIV, NAZIV_REZ, OPIS from STORITEV_NAZIVI ' +
                    ' where JEZIKOVNA_SKUPINA = '+IntToStr(Opis_JS) +
                      ' and (STORITEV_NAZIVI.FIRMA = ' + IntToStr(Firma_id) + ' OR STORITEV_NAZIVI.FIRMA = 0) '+
                      ' and VRSTA_STORITVE = '+IntToStr(Opis_VS) +
                      ' and STORITEV_ID = ' + IntToStr(Opis_ID),'dbRecepc');
  if (not dmSQL.Prazno) then begin
    HTMLStr:='<HTML>'+dmSQL.SQL.FieldByName('OPIS').AsString+'</HTML>';
  end;
 //HTMLStr:= StringReplace(StringReplace(Trim(HTMLStr), #13, ' ', [rfReplaceAll]), #10, ' ', [rfReplaceAll]);

 LoadHtmlIntoBrowser(wb,HTMLStr);
*)
end;

procedure TfrmPonudbe.PodajOpis;
var
  Firma_id : integer;
  HTMLStr:String;
begin
  memo_paketinfo.Lines.Clear;
  wb.Navigate('about:blank');

  dmSQL.Query('select DESTINACIJA_ID,NAZIV,FIRMA from DESTINACIJE '+
              ' where '+IntToStr(tblPonudbe.fieldByName('OBRAT_ID').AsInteger)+' between STRM_ID_OD and STRM_ID_DO', 'dbRecepc');
  if not dmSQL.Prazno then
    Firma_id := dmSQL.SQL.FieldByName('FIRMA').AsInteger;

  tblPonudbe.Active := true;

  dmSQL.Query('select NAZIV, NAZIV_REZ, OPIS from STORITEV_NAZIVI ' +
                    ' where JEZIKOVNA_SKUPINA = '+IntToStr(Opis_JS) +
                      ' and (STORITEV_NAZIVI.FIRMA = ' + IntToStr(Firma_id) + ' OR STORITEV_NAZIVI.FIRMA = 0) '+
                      ' and VRSTA_STORITVE = '+IntToStr(Opis_VS) +
                      ' and STORITEV_ID = ' + IntToStr(Opis_ID),'dbRecepc');
  if (not dmSQL.Prazno) then begin
    if copy(dmSQL.SQL.FieldByName('OPIS').AsString,1,1) = '<' then begin
      HTMLStr:='<HTML>'+dmSQL.SQL.FieldByName('OPIS').AsString+'</HTML>';
      LoadHtmlIntoBrowser(wb,HTMLStr);
      WB.Visible := true;
      memo_paketinfo.Visible := false;
    end
    else begin
      memo_paketinfo.Lines.add(dmSQL.SQL.FieldByName('OPIS').AsString);
      WB.Visible := false;
      memo_paketinfo.Visible := true;
    end;
  end;

  pnl_infopaket.Show;
end;


procedure TfrmPonudbe.grdwOpisStorPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  Opis_JS := 2;
  Opis_VS := 3;
  Opis_ID := tblPonudbe.FieldByName('STORITEV_ID').AsInteger;
  dmGosti.tbl_JS.Locate('JEZIKOVNA_SKUPINA',Opis_JS,[]);
  cxLookupComboBox1.EditValue := dmGosti.tbl_JS.FieldByName('NAZIV').AsString;

  PodajOpis;
end;

procedure TfrmPonudbe.grdwpaketPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  Opis_JS := 2;
  Opis_VS := 92;
  Opis_ID := tblPonudbe.FieldByName('POGODBA_ID').AsInteger;
  dmGosti.tbl_JS.Locate('JEZIKOVNA_SKUPINA',Opis_JS,[]);
  cxLookupComboBox1.EditValue := dmGosti.tbl_JS.FieldByName('NAZIV').AsString;

  PodajOpis;
end;

procedure TfrmPonudbe.cxLookupComboBox1PropertiesEditValueChanged(
  Sender: TObject);
begin
  Opis_JS := dmGosti.tbl_JS['JEZIKOVNA_SKUPINA'];
  PodajOpis;
end;


procedure TfrmPonudbe.edGostChange(Sender: TObject);

  procedure KontrolaObstojaGosta(Tekst: string);
  var
    Len: integer;
  begin
    Len := Length(Tekst);

    if (Len > 4) then
    begin

      sqlSubGost.Close;
      sqlSubGost.paramByName('Naz').AsString := Tekst + '%';
      sqlSubGost.Open;
      sqlSubGostCRM.Visible := SAVA_Tocka_prm;

      if not sqlSubGost.EOF then
        grdSubGost.Visible := true
      else
        grdSubGost.Visible := false;

    end
    else
      grdSubGost.Visible := false;
  end;

begin
  if TestGost then begin
    SifraGosta     := 0;
    edGost_id.Text := FloatToStr(SifraGosta);
    KontrolaObstojaGosta(edGost.Text);
  end;
end;

procedure TfrmPonudbe.edGostEnter(Sender: TObject);
begin
  TestGost := True;
end;

procedure TfrmPonudbe.edGostExit(Sender: TObject);
begin
  TestGost := False;
  if grdSubGost.Visible then
    grdSubGost.SetFocus

  else begin
    if SifraGosta=0 then begin
      edPodatkiG.Text := '';
      edStatus.Text := '';
      edRojen.Text := '';
      edMail.Text := '';
      if Curr_CALL_C_ID<>0 then
        UpdateCallCenter_log(0);
    end;
  end;
//  if ActiveControl <> grdSubGost then
//    grdSubGost.Visible := False;


  edGost.Text := Trim(edGost.Text);
end;

procedure TfrmPonudbe.IzbiraGostaIzSeznama;
var
  dmSQL1: TdmSql;
  Gost: double;
  jezik, valuta: integer;
  Naziv, naslov, kraj, rojen, opomba: string;
  drz_id : integer;
  spo:    string;
begin
  if ListaVsehGostov(Gost, Naziv, naslov, kraj, rojen, opomba, drz_id, spo) then
  begin

    try
      dmSQL1 := TdmSql.Create(self);
      dmsql1.query('SELECT NAZIV, NAS_ULICA, NAS_POSTA, NAS_KRAJ, TEL, TEL_GSM, FAX, EMAIL, DRZAVA_ID, SPOL, POPUST_ID, ODSTOTEK, STALNOST, DAT_ROJSTVA, OPOMBA, SPOROCILA, SPOROCILA_PREK ' +
                    ' FROM GOST WHERE GOST_ID=' + FloatToStr(Gost), 'dbRecepc');
      if not dmsql1.Prazno then
      begin

        SifraGosta     := Gost;
        dmKronologija.gdpr_gost(AppGlob.Uporabnik, SifraGosta, 1, 'HIS', c_gdrp_gost_vpogled);
        edGost.Text     := dmsql1.sql.FieldByName('NAZIV').AsString;
        edNaslov.Text   := dmsql1.sql.FieldByName('NAS_ULICA').AsString;
        edPosta_id.Text := dmsql1.sql.FieldByName('NAS_POSTA').AsString;
        edPosta.Text    := dmsql1.sql.FieldByName('NAS_KRAJ').AsString;
        edTel.Text      := dmsql1.sql.FieldByName('TEL').AsString;
        edTelGSM.Text   := dmsql1.sql.FieldByName('TEL_GSM').AsString;
        edFax.Text      := dmsql1.sql.FieldByName('FAX').AsString;
        edMail.Text     := dmsql1.sql.FieldByName('EMAIL').AsString;
        Sporocila       := dmsql1.sql.FieldByName('SPOROCILA').AsString;
        Sporocila_prek  := dmsql1.SQL.FieldByName('SPOROCILA_PREK').AsString;
        if dmsql1.sql.FieldByName('SPOL').AsString = 'Z' then
          edSpol.ItemIndex := 1
        else
          edSpol.ItemIndex := 0;
        edDrz_id.Text := dmsql1.sql.FieldByName('DRZAVA_ID').AsString;
        edDrzava.Text := NazivDrzave(dmsql1.sql.FieldByName('DRZAVA_ID').AsInteger, jezik, valuta);

        edGost_id.Text := FloatToStr(SifraGosta);

        edPodatkiG.Text  := Trim(edNaslov.Text) +', '+
                            Trim(edPosta_id.Text) +' '+
                            Trim(edPosta.Text) +', '+
                            Trim(edDrzava.Text);
        edStatus.Text := NazivStatusGosta(dmsql1.sql.FieldByName('STALNOST').AsInteger);
        edRojen.Text := FormatDateTime('dd.mm.yyyy',dmsql1.sql.FieldByName('DAT_ROJSTVA').AsDateTime);
        edOpomba.Text := dmsql1.sql.FieldByName('OPOMBA').AsString;

        if ActiveControl = edGost then
          edPodatkiG.SetFocus;

        PrikaziCRM_HOTEL;
        if Curr_CALL_C_ID<>0 then
          UpdateCallCenter_log(0);
        PrikaziPrijavGosta;
      end;

    finally
      dmSQL1.Free;
      dmSQL1 := nil;
    end;

  end;
end;

procedure TfrmPonudbe.edGostKeyDown(Sender: TObject; var Key: word; Shift: TShiftState);

begin
  if Key = VK_F2 then
  begin
    grdSubGost.Visible := False;
    ActiveControl := edGost;
    IzbiraGostaIzSeznama;
    Key := 0;
  end
  else if Key = VK_F4 then
  begin
    btnPodatGostaClick(Self);
    Key := 0;
  end
  else if Key = VK_F5 then
  begin
    btnVsebinaGostaClick(Self);
    Key := 0;
  end
  else if (Key = VK_Down) AND (grdSubGost.Visible) then
  begin
    grdSubGost.SetFocus;
  end

  else  if key = vk_Escape then
    PocistiGosta;
end;

procedure TfrmPonudbe.edGost_idPropertiesChange(Sender: TObject);
begin
  sqlPromGost.Close;
  grdPromGost.Visible := false;

  if (SifraGosta<>0) AND (edGost_id.Text <> FloatToStr(SifraGosta)) then begin
    SifraGosta := 0;
    edPodatkiG.Text := '';
    edStatus.Text := '';
    edRojen.Text := '';
    edMail.Text := '';
    edOpomba.Text := '';
    edGost_id.Text := FloatToStr(SifraGosta);
  end;

end;

procedure TfrmPonudbe.edLogOpombaExit(Sender: TObject);
begin
  UpdateCallCenter_log(1);
end;

procedure TfrmPonudbe.FormCreate(Sender: TObject);
begin
  if WinMinimize_prm then begin
    Self.BorderIcons := [biSystemMenu,biMaximize];
  end;

  tabindex := -1;

  //  OnKeyPress := dlgOsnova.FormKeyPress;
  sqlSubGost.SQL.Text := KonvertSQL.Prevedi_SQL(StavekSqlSubGost);

  RadioGroup1.Visible := UpperCase(AppGlob.UporabniskoIme) = 'ROS';

  if MsSQL then begin
    sqlService.SQL.Text := sqlService_ms.SQL.Text;
    sqlPromGost.SQL.Text := sqlPromGost_ms.SQL.Text;
  end;

  if (not CallC_prm) AND (not RCG_prm) then begin
    dxTEL.Visible := ivNever;
    dxStTel.Visible := ivNever;
    dxTel_LOG.Visible := ivNever;
  end;

  if RCG_prm then begin
    dxTEL.Caption := 'RCG';
    dxTEL.Hint := 'Vzpostavitev s RCG sistemom';
  end;


//  dxBarLargeButton2.Visible := ivNever;
  if not (DarilniBonDLL_prm AND DBonVarnostnaKoda_prm AND (DBonVarnostnaKodaModel_prm=0)) then
    dxInfoBON.Visible := ivNever;

  cbCheckZased.Visible := not MsSQL;
  cbCheckZased.Checked := Recepcija_prm <> 'BLED_GHT'; 
end;

procedure TfrmPonudbe.btnPodatGostaClick(Sender: TObject);
var
  jezik, valuta: integer;
begin
  if SifraGosta <> 0 then
  begin
    dmGosti.aktivengost := SifraGosta;
    dmGosti.tblgosti.Close;
    dmGosti.tblgosti.Open;
    dlgGosti.IzPrijave := False;
    if dlgGosti.spreminjanje then
    begin

      edGost.Text     := dmGosti.tblGostiNAZIV.AsString;
      dmKronologija.gdpr_gost(AppGlob.Uporabnik, SifraGosta, 1, 'HIS', c_gdrp_gost_vpogled);
      edNaslov.Text   := dmGosti.tblGostiNAS_ULICA.AsString;
      edPosta_id.Text := dmGosti.tblGostiNAS_POSTA.AsString;
      edPosta.Text    := dmGosti.tblGostiNAS_KRAJ.AsString;
      edTel.Text      := dmGosti.tblGostiTEL.AsString;
      edTelGSM.Text   := dmGosti.tblGostiTEL_GSM.AsString;
      edFax.Text      := dmGosti.tblGostiFAX.AsString;
      edMail.Text     := dmGosti.tblGostiEMAIL.AsString;
      Sporocila       := dmGosti.tblGostiSPOROCILA.AsString;
      Sporocila_prek  := dmGosti.tblGostiSPOROCILA_PREK.AsString;
      if dmGosti.tblGostiSPOL.AsString = 'Z' then
        edSpol.ItemIndex := 1
      else
        edSpol.ItemIndex := 0;
      edDrz_id.Text := dmGosti.tblGostiDRZAVA_ID.AsString;
      edDrzava.Text := NazivDrzave(dmGosti.tblGostiDRZAVA_ID.AsInteger, jezik, valuta);

      SifraGosta     := dmGosti.tblGostiGOST_ID.Value;
      edGost_id.Text := FloatToStr(SifraGosta);

      edPodatkiG.Text  := Trim(edNaslov.Text) +', '+
                          Trim(edPosta_id.Text) +' '+
                          Trim(edPosta.Text) +', '+
                          Trim(edDrzava.Text);
      edStatus.Text := NazivStatusGosta(dmGosti.tblGostiSTALNOST.AsInteger);
      edRojen.Text := FormatDateTime('dd.mm.yyyy',dmGosti.tblGostiDAT_ROJSTVA.AsDateTime);
      edOpomba.Text := dmGosti.tblGostiOPOMBA.AsString;

      if ActiveControl = edGost then
        edPodatkiG.SetFocus;

      PrikaziCRM_HOTEL;
      PrikaziPrijavGosta;
    end;
  end
  else if not HIT_GOST_prm then
  begin
    { novi gost}
    dlgGosti.PriimekInImeGosta := Trim(edGost.Text);
    dmGosti.RazbijPiimekImeGosta(dlgGosti.PriimekInImeGosta, dlgGosti.PriimekGosta, dlgGosti.ImeGosta);

{            DrzavaId := tblGlaveRezervacijDRZAVA_ID.AsInteger;
            DatRojen:=0;
            IzbranaRez := 0;
            IzbraniNazivGosta := tblGlaveRezervacijNAZIV_OSEBA.AsString;}

    dlgGosti.IzPrijave := False;
    if dlgGosti.dodajanje then
    begin

      edGost.Text     := dmGosti.tblGostiNAZIV.AsString;
      edNaslov.Text   := dmGosti.tblGostiNAS_ULICA.AsString;
      edPosta_id.Text := dmGosti.tblGostiNAS_POSTA.AsString;
      edPosta.Text    := dmGosti.tblGostiNAS_KRAJ.AsString;
      edTel.Text      := dmGosti.tblGostiTEL.AsString;
      edTelGSM.Text   := dmGosti.tblGostiTEL_GSM.AsString;
      edFax.Text      := dmGosti.tblGostiFAX.AsString;
      edMail.Text     := dmGosti.tblGostiEMAIL.AsString;
      Sporocila       := dmGosti.tblGostiSPOROCILA.AsString;
      Sporocila_prek  := dmGosti.tblGostiSPOROCILA_PREK.AsString;
      if dmGosti.tblGostiSPOL.AsString = 'Z' then
        edSpol.ItemIndex := 1
      else
        edSpol.ItemIndex := 0;
      edDrz_id.Text := dmGosti.tblGostiDRZAVA_ID.AsString;
      edDrzava.Text := NazivDrzave(dmGosti.tblGostiDRZAVA_ID.AsInteger, jezik, valuta);

      SifraGosta     := dmGosti.tblGostiGOST_ID.Value;
      edGost_id.Text := FloatToStr(SifraGosta);

      edPodatkiG.Text  := Trim(edNaslov.Text) +', '+
                          Trim(edPosta_id.Text) +' '+
                          Trim(edPosta.Text) +', '+
                          Trim(edDrzava.Text);
      edStatus.Text := NazivStatusGosta(dmGosti.tblGostiSTALNOST.AsInteger);
      edRojen.Text := FormatDateTime('dd.mm.yyyy',dmGosti.tblGostiDAT_ROJSTVA.AsDateTime);
      edOpomba.Text := dmGosti.tblGostiOPOMBA.AsString;

      if ActiveControl = edGost then
        edPodatkiG.SetFocus;

      PrikaziCRM_HOTEL;
      PrikaziPrijavGosta;
    end;
  end;
end;

procedure TfrmPonudbe.btnVsebinaGostaClick(Sender: TObject);
begin
  if SifraGosta <> 0 then
    dmGostiIzbira.PrikazVsebineGosta(SifraGosta);
end;

procedure TfrmPonudbe.btnzapriClick(Sender: TObject);
begin
  Close;
//  frmRecpMain.pc.SelectNextPage(False, True);
end;

procedure TfrmPonudbe.btn_zapripaketinfoClick(Sender: TObject);
begin
  pnl_infopaket.Hide;
end;

procedure TfrmPonudbe.FormKeyPress(Sender: TObject; var Key: char);
begin
  if Key = #13 then
  begin                        { if it's an enter key }
    Key := #0;                                   { eat enter key }
    Perform(WM_NEXTDLGCTL, 0, 0);                { move to next control }
  end;
end;

procedure TfrmPonudbe.FormShow(Sender: TObject);
begin
  pnl_infopaket.visible := false;
  pnl_infopaket.Top := 201;
  pnl_infopaket.Left := 230;
  grdSubGost.Visible := false;
  grdSubGost.Top := edGost.Top + edGost.Height;
  grdSubGost.Left := edGost.Left;
  grdSubGost.Width := Panel4.Width - grdSubGost.Left - 10;  //1200;

  pnlCall_C.Visible := false;
  pnlCall_C.Top := 50;
  pnlCall_C.Left := 1;

  pnl_Zasedenost.Visible := false;
  Prvic := true;

  if Def_Datum <> 0 then begin
    edDatumOd.EditValue := Def_Datum;
    edDatumDo.EditValue := Def_Datum + 1;
    edDatumOdExit(Self);
  end;

  if Def_Destinac <> 0 then begin
    tbldestinacije.First;
    while not tbldestinacije.EOF do begin
      tbldestinacije.Edit;
      if tbldestinacijeDESTINACIJA_ID.AsInteger = Def_Destinac then
        tbldestinacijeI.AsInteger := 1
      else
        tbldestinacijeI.AsInteger := 0;
      tbldestinacije.Post;
      tbldestinacije.Next;
    end;
    KreirajSeznamHotelov;

    tblhoteli.First;
    while not tblhoteli.EOF do begin
      tblhoteli.edit;
      if tblhoteliOBRAT_ID.AsInteger = Def_Obrat then
        tblhoteliI.AsInteger := 1
      else
        tblhoteliI.AsInteger := 0;
      tblhoteli.Post;
      tblhoteli.Next;
    end;

    KreirajSeznamSkupin;
  end;

  dmBazeROS.PreveriPripravljenostConnectaZaZahtevneSQL;
//  Def_Destinac, Def_Obrat

  if RCG_prm then begin
    dxTEL.Enabled := Glob_CallCenter;
    dxStTel.Enabled := Glob_CallCenter;
    dxTel_LOG.Enabled := Glob_CallCenter;
  end;

end;

procedure TfrmPonudbe.edPosta_idKeyDown(Sender: TObject; var Key: word;
  Shift: TShiftState);
var
  sifra, naziv: string;
begin
  if Key = VK_F2 then
  begin
    if ListaPost(sifra, naziv) then
    begin
      edPosta_id.Text := sifra;
      edPosta.Text    := naziv;
    end;
    Key := 0;
  end;
end;

procedure TfrmPonudbe.edPosta_idExit(Sender: TObject);
var
  p: string;
begin
  p := NazivPoste(edPosta_id.Text);
  if p <> '' then
    edPosta.Text := P;
end;

procedure TfrmPonudbe.edDrz_idKeyDown(Sender: TObject; var Key: word;
  Shift: TShiftState);
var
  sifra: integer;
  naziv: string;
begin
  if Key = VK_F2 then
  begin
    if ListaDrzav(sifra, naziv) then
    begin
      edDrz_id.Text := IntToStr(sifra);
      edDrzava.Text := naziv;
    end;
    Key := 0;
  end;
end;

procedure TfrmPonudbe.edDrz_idExit(Sender: TObject);
var
  st, err, jezik, valuta: integer;
  Tekst: string;
begin
  if (ModalResult <> mrCancel) then
  begin
    val(edDrz_id.Text, st, err);
    if (err = 0) then
    begin
      edDrzava.Text := NazivDrzave(st, jezik, valuta);
      if (edDrzava.Text = '') then
      begin
        if Prevedi_prm then
          Tekst := 'Država ne postoji!'
        else
          Tekst := 'Vnešena številka države ne obstaja!';
        MessageDlg(PrevedenTekst(Tekst), mtError, [mbOK], 0);
        ActiveControl := edDrz_id;
        edDrz_id.SelectAll;
      end;
    end
    else
    begin
      if Prevedi_prm then
        Tekst := 'Birani znaki nisu brojke!'
      else
        Tekst := 'Vnešeni znaki niso številke!';
      MessageDlg(PrevedenTekst(Tekst), mtError, [mbOK], 0);
      ActiveControl := edDrz_id;
      edDrz_id.SelectAll;
    end;
  end;
end;

procedure TfrmPonudbe.btCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TfrmPonudbe.btnNovaRezClick(Sender: TObject);
begin
  RecpGlob.JeIzRCG := true;
  Rezervacije.PocasnaRezervacija(TekociObrat);
end;

procedure TfrmPonudbe.btnSeznamRezClick(Sender: TObject);
begin
  Rezervacije.SeznamRezervacij(TekociObrat);
end;

procedure TfrmPonudbe.btnRez_ponudbaClick(Sender: TObject);
begin
  ZapisiRezervacijo(0);
end;

procedure TfrmPonudbe.btnRefreshClick(Sender: TObject);
begin
  PostaviInPrikaziZasedenost;
end;

procedure TfrmPonudbe.btnRezervirajClick(Sender: TObject);
begin
  ZapisiRezervacijo(1);
end;

procedure TfrmPonudbe.ZapisiRezervacijo(Stat: integer);
var
  g:Tguid;
  koda:string;
  R_id: longint;
  KolikoR, KolikoP: longint;
  TG, TP, PK, Nosilec : integer;
  Status_rez, ZacObr, Cena_str: string;
  SM_Z,SM_K,SM_V, Kol_Z,Kol_K,Kol_V : integer;

  function DatumOpcije_str: string;
  var
    Datum : TDateTime;
  begin
    if Status_rez = 'P' then
      Result := 'NULL'
    else begin
      if dmRecpGlob.JeStatusZOpcijo(Status_rez) then begin
        Datum := dmRecpGlob.DolociDatumOpcije(Status_rez,
                                              Date,
                                              tblPonudbe.FieldByName('OBRAT_ID').AsInteger,
                                              R_id);
        if Datum<Date then
          Datum := Date;

        Result := FormatSQLDate(Date);
      end
      else
        Result := 'NULL';

    end;
  end;

  function Partner_id_str: string;
  begin
    if tblPonudbe.FieldByName('PARTNER_ID').AsInteger <> 0 then
      Result := IntToStr(tblPonudbe.FieldByName('PARTNER_ID').AsInteger)
    else
      Result := 'NULL';
  end;

  function Pogodba_id_str: string;
  begin
    if tblPonudbe.FieldByName('PARTNER_ID').AsInteger <> 0 then
      Result := IntToStr(tblPonudbe.FieldByName('POGODBA_ID').AsInteger)
    else
      Result := 'NULL';
  end;

  function Proc_Avans_str: string;
  begin
    if DefProcentAvansa_prm<>0 then
      Result := IntToStr(DefProcentAvansa_prm)
    else
      Result := 'NULL';
  end;


  function Gost_id_str: string;
  begin
    if SifraGosta <> 0 then
      Result := FloatToStr(SifraGosta)
    else
      Result := 'NULL';
  end;

  function Spol_str: string;
  begin
    if edSpol.ItemIndex = 1 then
      Result := 'Z'
    else
      Result := 'M';
  end;

  function Drz_id_str: string;
  begin
    if edDrz_id.Text <> '' then
      Result := edDrz_id.Text
    else
      Result := 'NULL';
  end;

  procedure DolociKoliko(Stat: string; Koliko: longint; var Kol_R, Kol_P: longint);
  begin
    if (Stat = 'P') or (Stat = 'R') or (Stat = 'A') or (Stat = 'M') or (Stat = 'S') then
    begin
      Kol_R := 0;
      Kol_P := Koliko;
    end
    else
    begin
      Kol_R := Koliko;
      Kol_P := 0;
    end;
  end;

  procedure PodajObroke_SM;
  begin
      dmStor_cenik.sqlObroki_SM.Close;
      dmStor_cenik.sqlObroki_SM.ParamByName('Cenik_ai').AsInteger := tblPonudbe.FieldByName('CENIK_AI').AsInteger;
      dmStor_cenik.sqlObroki_SM.Open;
      if not (dmStor_cenik.sqlObroki_SM.Eof AND dmStor_cenik.sqlObroki_SM.Bof) then begin
        SM_Z := dmStor_cenik.sqlObroki_SMKUHINJA_ID.AsInteger;
        SM_K := dmStor_cenik.sqlObroki_SMKUHINJA_ID_K.AsInteger;
        SM_V := dmStor_cenik.sqlObroki_SMKUHINJA_ID_V.AsInteger;

        if tblPonudbe.FieldByName('OBROKI').AsString[1] = '1' then
          Kol_Z := Trunc(edOseb.CurValue)
        else
          Kol_Z := 0;

        if tblPonudbe.FieldByName('OBROKI').AsString[2] = '1' then
          Kol_K := Trunc(edOseb.CurValue)
        else
          Kol_K := 0;
        if tblPonudbe.FieldByName('OBROKI').AsString[3] = '1' then
          Kol_V := Trunc(edOseb.CurValue)
        else
          Kol_V := 0;
      end;
      dmStor_cenik.sqlObroki_SM.Close;
  end;

begin
  if (edGost.Text = '') {or (edDrz_id.Text = '')} then
  begin
    MessageDlg(PrevedenTekst('Manjkajo podatki o gostu!'), mtError, [mbOK], 0);
    Exit;
  end;

  R_id := dmAIRezervacije.NovaSifra('REZERVACIJA_ID');

  if Stat = 0 then
    Status_rez := 'U'  {'W'}
  else
    Status_rez := DefStatusRez_prm;

  if tblPonudbe.FieldByName('TIP_GOST_ID').AsInteger <> 0 then
    TG := tblPonudbe.FieldByName('TIP_GOST_ID').AsInteger
  else if DefTG_rez_prm <> 0 then
    TG := DefTG_rez_prm
  else
    TG :=  1;

  if tblPonudbe.FieldByName('TIP_PROGRAM_ID').AsInteger <> 0 then
    TP := tblPonudbe.FieldByName('TIP_PROGRAM_ID').AsInteger
  else if DefTP_rez_prm <> 0 then
    TP := DefTP_rez_prm
  else
    TP := 1;

  if tblPonudbe.FieldByName('TIP_PK_ID').AsInteger <> 0 then
    PK := tblPonudbe.FieldByName('TIP_PK_ID').AsInteger
  else if DefPK_rez_prm <> 0 then
    PK := DefPK_rez_prm
  else
    PK := 0;

  if ObvezenProdajnik_prm OR PrikazInspektor_prm then
    Nosilec := 0
  else
    Nosilec := AppGlob.Uporabnik;

  if tblPonudbe.FieldByName('SERVICE').AsString = 'BB' then
    ZacObr := 'N'
  else if tblPonudbe.FieldByName('SERVICE').AsString = 'FB' then
    ZacObr := 'K'
  else
    ZacObr := 'V';

  g := Tguid.Empty;
  koda:=g.NewGuid.ToString;
  Koda:=koda.Replace('-','');
  Koda:=koda.Replace('{','');
  Koda:=koda.Replace('}','');

  dmSQL.Exec(
    'INSERT INTO REZERVACIJA ( REZERVACIJA_ID, OBRAT_ID, STATUS, DAT_REZERVACIJA, DAT_OPCIJA, ' +
    'PARTNER_ID, POGODBA_ID, PROC_AVANS, ' +
    'NAZIV_OSEBA, NAS_ULICA, POSTA_ID, NAS_POSTA, SPOL, ' +
    'OSEBA_ID, TEL, TEL_GSM, FAX, EMAIL, SPOROCILA, SPOROCILA_PREK, DRZAVA_ID, NOSILEC_ID, RGUID ) ' +
    'VALUES (' + IntToStr(R_id) + ',' +
    IntToStr(tblPonudbe.FieldByName('OBRAT_ID').AsInteger) + ',' +
    '''' + Status_rez + '''' + ',' + FormatSQLDate(Date) + ',' +
    DatumOpcije_str + ',' + Partner_id_str + ',' + Pogodba_id_str + ',' + Proc_Avans_str + ',' +
    '''' + edGost.Text + '''' + ',' + '''' + edNaslov.Text +
    '''' + ',' + '''' + edPosta_id.Text + '''' + ',' + '''' +
    edPosta.Text + '''' + ',' + '''' + Spol_str + '''' + ',' +
    IntToStr(AppGlob.Uporabnik) + ',' + '''' + edTel.Text + '''' + ',' + '''' + edTelGSM.Text + '''' +
    ',' + '''' + edFax.Text + '''' + ',' + '''' + edMail.Text +  '''' + ',' + '''' + Sporocila + '''' + ',' +  '''' + Sporocila_prek + '''' +
    ',' + Drz_id_str + ',' + IntToStr(Nosilec) + ',' + '''' + Koda +  '''' +
    ')', 'DBRECEPC');



  dmSQL.Exec('INSERT INTO REZERV_DOLOCILA ( REZERVACIJA_ID, DOLOCILO_ID, OBRAT_ID, ' +
    'DATUM_ZAC, DATUM_KON, ' + 'NAZIV_OSEBA, GOST_ID, ALI_ZASEDA_LEZ, VRSTA_PROSTORA, TIP_PROSTORA, '
    + 'KOLIKO_SOB, KOLIKO_OSEB, ' +
    'KOLIKO_OTROK, KOLIKO_OTROK_1, KOLIKO_OTROK_2, KORISTI_OSEB, ' +
    'TIP_OBROK_P, TIP_OBROK_O, ' + 'TIP_GOST_ID, TIP_PROGRAM_ID, TIP_PK_ID, ' +
    'OSEBA_ID, SPOL, DRZAVA_ID, ' + 'OBROKI, DIETA, FLAMBE, ' +
    'PARTNER_ID, POGODBA_ID) ' + 'VALUES (' + IntToStr(R_id) +
    ',' + IntToStr(1) + ',' + IntToStr(tblPonudbe.FieldByName('OBRAT_ID').AsInteger) +
    ',' + FormatSQLDate(edDatumOd.EditValue) + ',' + FormatSQLDate(edDatumDo.EditValue) +
    ',' + '''' + edGost.Text + '''' + ',' + Gost_id_str + ',' +
    '''' + 'N' + '''' + ',' + IntToStr(0) + ',' + IntToStr(tblPonudbe.FieldByName('TIP_PROSTOR_ID').AsInteger) + ',' +
    IntToStr(1) + ',' + IntToStr(Trunc(edOseb.CurValue)) + ',' +
    IntToStr(0) + ',' + IntToStr(0) + ',' + IntToStr(0) + ',' + IntToStr(0) + ',' + '''' + ZacObr +
    '''' + ',' + '''' + 'Z' + '''' + ',' + IntToStr(TG) + ',' +
    IntToStr(TP) + ',' + IntToStr(PK) + ',' + IntToStr(AppGlob.Uporabnik) +
    ',' + '''' + Spol_str + '''' + ',' + Drz_id_str + ',' + '''' +
    tblPonudbe.FieldByName('OBROKI').AsString + '''' + ',' + '''' +
    '0' + '''' + ',' + '''' + '0' + '''' + ',' + Partner_id_str +
    ',' + Pogodba_id_str + ')',
    'DBRECEPC');


    PodajObroke_SM;
    dmDolocila.ZapisiRezerv_storitve_DnevneCene(R_id, 1,
                                                tblPonudbe.FieldByName('OBRAT_ID').AsInteger,
                                                edDatumOd.EditValue,
                                                edDatumDo.EditValue,
                                                Trunc(edOseb.CurValue),
                                                tblPonudbe.FieldByName('TIP_PROSTOR_ID').AsInteger,
                                                tblPonudbe.FieldByName('POGODBA_ID').AsInteger,
                                                3,tblPonudbe.FieldByName('STORITEV_ID').AsInteger,
                                                tblPonudbe.FieldByName('CENIK_AI').AsInteger,978,
                                                tblPonudbe.FieldByName('CENA').AsFloat,0,
                                                0,Trunc(edOseb.CurValue),0,0, tblPonudbe.FieldByName('OBRAT_ID').AsInteger,'N',
                                                tblPonudbe.FieldByName('OBROKI').AsString, SM_Z,SM_K,SM_V, Kol_Z,Kol_K,Kol_V);



  str(tblPonudbe.FieldByName('CENA_IZ_CENIKA').AsFloat: 13: 2, Cena_str);

  dmSQL.Exec('INSERT INTO REZERV_STORITVE (REZERVACIJA_ID, DOLOCILO_ID, OBRAT_ID, ' +
    'VRSTA_STORITVE, STORITEV_ID, POGODBA_ID, ' + 'VALUTA_ID, CENA, CENIK_AI, ' +
    'OBLIKA_STORITVE, KOLICINA, NAC_OBR_STORITEV, PLACNIK, FIKSNA_CENA, AG_POPUST_ODS) ' +
    'VALUES (' + IntToStr(R_id) + ',' + IntToStr(1) + ',' +
    IntToStr(tblPonudbe.FieldByName('OBRAT_ID').AsInteger) + ',' +
    IntToStr(3) + ',' + IntToStr(tblPonudbe.FieldByName('STORITEV_ID').AsInteger) +
    ',' + IntToStr(tblPonudbe.FieldByName('POGODBA_ID').AsInteger) +
    ',' + IntToStr(978) + ',' + Cena_str + ',' +
    IntToStr(tblPonudbe.FieldByName('CENIK_AI').AsInteger) + ',' +
    IntToStr(0) + ',' + IntToStr(1) + ',' + IntToStr(0) + ',' + IntToStr(0) + ',' + '''' + 'N' + '''' + ',' + IntToStr(0) + ')',
    'DBRECEPC');

  dmKronologija.gdpr_rezervacija(AppGlob.Uporabnik, R_id, 1, 'HIS', c_gdrp_gost);

  if Stat <> 0 then
  begin
    DolociKoliko(DefStatusRez_prm, 1, KolikoR, KolikoP);

    Invert_Zasedi(tblPonudbe.FieldByName('OBRAT_ID').AsInteger,
      0,
      tblPonudbe.FieldByName('TIP_PROSTOR_ID').AsInteger,
      0, { stevilka sobe ni podana }
      edDatumOd.EditValue,
      edDatumDo.EditValue,
      1, { operacija zasedanja }
      KolikoR, KolikoP,
      $FF);
  end;

  Rezervacije.VsebinaRezervacijeIzPonudbe(R_id);
end;

procedure TfrmPonudbe.PrikaziPrijavGosta;
begin
  if SifraGosta <> 0 then begin

    dmSQL.Query('select PRIJAVA_ID, GOST_ID from PRIJAVA'+
                ' where PRIJAVLJEN <> ''S'' AND GOST_ID = '+FloatToStr(SifraGosta), 'dbRecepc');
    if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('GOST_ID').AsFloat=SifraGosta) then begin
//      btnVsebinaGostaClick(Self);

      sqlPromGost.Close;
      sqlPromGost.paramByName('G_ID').AsFloat := SifraGosta;
      sqlPromGost.Open;
      //sqlPromGost.Last;

      grdPromGost.Visible := true;
//      grdPromGost.SetFocus;
//      grdPromGost.Repaint;
//      frmPonudbe.Repaint;
    end;

  end;
end;

procedure TfrmPonudbe.PrikaziCRM_HOTEL;
var
  Nivo:   string;
  Stanje: double;
begin
  Panel9.Visible := False;
  if SAVA_Tocka_prm and (SifraGosta <> 0) and JeCRM_Gost(SifraGosta, Nivo, Stanje) then
  begin
    Panel9.Visible   := True;
    lbl_R_vr.Caption := Nivo;
    lbl_K_vr.Caption := FormatFloat('##,###,##0.00', Stanje);

    if AutoCRM_opombe_prm then
      SpeedButton5Click(Self);
  end

  else if (Recepcija_prm = 'HIT') and (SifraGosta <> 0) and
    ObstajaCRM_HOTEL(1, SifraGosta) then
    ListaCRM_HOTEL(1, SifraGosta);
end;

procedure TfrmPonudbe.SpeedButton5Click(Sender: TObject);
var
  Nivo:   string;
  Stanje: double;
begin
  if SAVA_Tocka_prm and (SifraGosta <> 0) and JeCRM_Gost(SifraGosta, Nivo, Stanje) then
    try
      if frmOpombeCRMGost = nil then
      begin
        frmOpombeCRMGost := TfrmOpombeCRMGost.Create(self);
        Prevedi_formo(11, frmOpombeCRMGost);
      end;

      frmOpombeCRMGost.PrikaziOpombeCRMGosta(SifraGosta, 1);
    finally
      frmOpombeCRMGost.Free;
      frmOpombeCRMGost := nil;
    end;
end;


procedure TfrmPonudbe.PocistiGosta;
begin
  sqlSubGost.Close;
  SifraGosta      := 0;
  edGost.Text     := '';
  edNaslov.Text   := '';
  edPosta_id.Text := '';
  edPosta.Text    := '';
  edDrz_id.Text   := '';
  edDrzava.Text   := '';
  edTel.Text      := '';
  edTelGSM.Text   := '';
  edMail.Text     := '';
  Sporocila       := '';
  Sporocila_prek  := '';
  edFax.Text      := '';
  edSpol.ItemIndex := 0;
  edGost_id.Text  := '';
  edPodatkiG.Text := '';
  edStatus.Text := '';
  edRojen.Text := '';
  edOpomba.Text := '';
end;

procedure TfrmPonudbe.PocistiCallCenter_log;
begin
  Telefon := '';
  dxStTel.Text := '';
  Curr_CALL_C_ID := 0;
  pnlCall_C.Hide;
  sqlCall_LOG.Close;
end;

procedure TfrmPonudbe.btnPocistiClick(Sender: TObject);
begin
  PocistiGosta;
  PocistiCallCenter_log;
  frmRCG_case.PocistiRCG_case;
end;

procedure TfrmPonudbe.sqlPonudbeCalcFields(DataSet: TDataSet);
begin
  if sqlPonudbeCENA_NA_SOBO.AsInteger = 1 then
    sqlPonudbeVrednost.AsFloat := sqlPonudbeCENA.AsFloat * StDni
  else
    sqlPonudbeVrednost.AsFloat := sqlPonudbeCENA.AsFloat * StDni * StOseb;
end;

procedure TfrmPonudbe.sqlSubGostCalcFields(DataSet: TDataSet);
begin
  if SAVA_Tocka_prm then
    if Trim(sqlSubGostCRM.AsString) <> '' then begin
      sqlSubGostCrmId.AsString := sqlSubGostGOST_ID.AsString;
    end;
end;

procedure TfrmPonudbe.tblhoteliFilterRecord(DataSet: TDataSet;
  var Accept: Boolean);
begin
  Accept := Pos(tblhoteliDESTINACIJA_ID.AsString, Destinac_str) > 0;
end;

procedure TfrmPonudbe.tblPonudbeCalcFields(DataSet: TDataSet);
begin
  tblPonudbe.FieldByName('Vrednost').AsFloat := tblPonudbe.FieldByName('CENA').AsFloat * StDni * StOseb;
end;


procedure TfrmPonudbe.btnPonudbaClick(Sender: TObject);
begin
  PostaviPregled;
end;

procedure TfrmPonudbe.SpeedButton2Click(Sender: TObject);
var
  I: integer;
begin
  //  for I := 0 to cbDestinac.Items.Count-1 do begin
  //    cbDestinac.ItemChecked[I] := true;
  //  end;
  cbDestinacClickCheck(Self);
end;

procedure TfrmPonudbe.SpeedButton3Click(Sender: TObject);
begin
//  tbldestinacije.DisableControls;
  tbldestinacije.First;
  while not tbldestinacije.EOF do
  begin
    tbldestinacije.Edit;
    tbldestinacijeI.AsInteger := 1;
    tbldestinacije.Post;
    tbldestinacije.Next;
  end;
//  tbldestinacije.EnableControls;
  KreirajSeznamHotelov;
  KreirajSeznamSkupin;
end;

procedure TfrmPonudbe.SpeedButton4Click(Sender: TObject);
begin
//  tbldestinacije.DisableControls;
  tbldestinacije.First;
  while not tbldestinacije.EOF do
  begin
    tbldestinacije.Edit;
    tbldestinacijeI.AsInteger := 0;
    tbldestinacije.Post;
    tbldestinacije.Next;
  end;
//  tbldestinacije.EnableControls;
  KreirajSeznamHotelov;
  KreirajSeznamSkupin;
end;

procedure TfrmPonudbe.RadioGroup1Click(Sender: TObject);
begin
  // SELECT /*+ALL_ROWS*/
  case RadioGroup1.ItemIndex of
    1: Hint := '/*+RULE*/';
    2: Hint := '/*+CHOOSE*/';
    3: Hint := '/*+ALL_ROWS*/';
    4: Hint := '/*+FIRST_ROWS*/';
    else
      Hint := '';
  end;
end;

end.


