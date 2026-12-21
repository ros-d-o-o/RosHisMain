unit FormSaldoSobe;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms,
  Dialogs, Db, Wwdatsrc, Grids, Wwdbigrd, Wwdbgrid, StdCtrls, ExtCtrls,
  ComCtrls, Mask, DBCtrls, Buttons, checklst, wwdbedit, Wwdotdot, Wwdbcomb, 
  DBClient, wwclient, Menus, FireDAC.Stan.Intf, FireDAC.Stan.Option, 
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client, FormROpombe, DataROpomba, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges, cxDBData, cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxClasses, cxGridCustomView, cxGrid, System.UITypes, cxLabel, cxButtons, ClipBrd,
  dxScrollbarAnnotations, cxImage;

type
  TfrmPodatkiSobe = class(TForm)
    pnlGlava: TPanel;
    Label1: TLabel;
    sqlGosti: TFDQuery;
    dsGosti: TwwDataSource;
    pnlGosti: TPanel;
    pnlGosti1: TPanel;
    btnPayTV: TButton;
    btnPodatGosta: TButton;
    Label2: TLabel;
    pnlPodatki: TPanel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    prihodOd: TLabel;
    REZERVACIJA_ID: TDBEdit;
    POSTAVKA_ID: TDBEdit;
    SKUPINA_ID: TDBEdit;
    TIP_GOST_ID: TDBEdit;
    DAT_PRI: TDBEdit;
    DAT_ODH: TDBEdit;
    StatusBar1: TStatusBar;
    pnlFunkcijeSpodaj: TPanel;
    pnlKriterijS: TPanel;
    pnlGrdStoritve: TPanel;
    Panel7: TPanel;
    SumSob: TLabel;
    pnlStoritve: TPanel;
    Label3: TLabel;
    cbHotel: TCheckBox;
    cbDodatne: TCheckBox;
    pnlStoritveZaGoste: TPanel;
    pnlRekapitulacija: TPanel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    sqlGostiIMEGOSTA: TStringField;
    sqlGostiDRZAVA: TStringField;
    sqlGostiSKUPINA_ID: TFloatField;
    sqlGostiSKUPINA: TStringField;
    sqlGostiPRIHOD: TDateTimeField;
    sqlGostiODHOD: TDateTimeField;
    sqlGostiREZERVACIJA_ID: TFloatField;
    sqlGostiPOSTAVKA_ID: TFloatField;
    sqlGostiTIP_GOST_ID: TFloatField;
    sqlGostiNASLOV: TStringField;
    sqlGostiKRAJ: TStringField;
    sqlGostiROJEN: TStringField;
    sqlGostiOPOMBAPRIJ: TStringField;
    sqlGostiOPOMBAGOSTA: TStringField;
    sqlGostiPRIJAVA: TFloatField;
    sqlGostiGOST: TFloatField;
    DBEdit1: TDBEdit;
    DBEdit3: TDBEdit;
    sqlGostiSOBA: TFloatField;
    sqlGostiTIPGOSTA: TStringField;
    sqlGostiCNT: TFloatField;
    sqlGostiPRIJAVLJEN: TStringField;
    dbOpomba: TDBText;
    DBEdit4: TDBEdit;
    dbSoba: TDBText;
    sqlDodStor: TFDQuery;
    sqlDodStorSTORITEV: TFloatField;
    sqlDodStorNAZIV: TStringField;
    sqlDodStorDATUM: TDateTimeField;
    sqlDodStorDatumDo: TStringField;
    sqlDodStorKolicina: TFloatField;
    sqlDodStorCena: TFloatField;
    sqlDodStorZnesek: TFloatField;
    sqlDodStorOZNAKA: TStringField;
    sqlDodStorOBRACUN: TStringField;
    sqlDodStorOblika_stor: TStringField;
    sqlDodStorAktivna: TStringField;
    sqlDodStorVRSTA: TStringField;
    sqlDodStorGastRac: TFloatField;
    sqlDodStorPlacilo: TStringField;
    sqlDodStorOBLIKA: TStringField;
    sqlDodStorKONEC: TDateTimeField;
    sqlDodStorNAC_OBR: TFloatField;
    sqlDodStorPREMESTITEV_ID: TFloatField;
    sqlDodStorOSEBA_ID: TFloatField;
    sqlDodStorPOGODBA_ID: TFloatField;
    sqlDodStorDAT_PLACILO: TDateTimeField;
    sqlDodStorRACUN_ZAP_PLACILO: TFloatField;
    sqlDodStorRACUN_ID_PLACILO: TFloatField;
    sqlDodStorVRSTA_STORITVE: TFloatField;
    sqlDodStorPRIJAVLJEN: TStringField;
    sqlDodStorCENA_SIT: TFloatField;
    sqlDodStorCENA_VLT: TFloatField;
    sqlDodStorVALUTA_ID: TFloatField;
    sqlDodStorKOLIKO: TFloatField;
    sqlDodStorSTATUS: TStringField;
    sqlDodStorOBLIKA_STORITVE: TFloatField;
    dsDodstor: TwwDataSource;
    btnCancel: TButton;
    sqlDodStorPRIJAVA_ID: TFloatField;
    cbVsiGosti: TCheckBox;
    Label7: TLabel;
    cbHotRac: TCheckBox;
    cbProstRac: TCheckBox;
    sqlDodStorImeGosta: TStringField;
    Label12: TLabel;
    cbImeGosta: TCheckBox;
    btnOdjava: TButton;
    btnProsti: TButton;
    btnPosamStor: TButton;
    btnOdjavaModul: TButton;
    btnDeljeni: TButton;
    sqlGostiPlacilo: TStringField;
    Label13: TLabel;
    DBEdit5: TDBEdit;
    sqlGostiAvans: TStringField;
    Label14: TLabel;
    DBEdit6: TDBEdit;
    sqlGostiALI_ZASEDA_LEZ: TStringField;
    Label20: TLabel;
    ALI_ZASEDA_LEZ: TwwDBComboBox;
    sqlRacun: TFDQuery;
    sqlRacunRACUN_ID: TFloatField;
    sqlRacunDATUM_RACUNA: TDateTimeField;
    sqlRacunZNESEK_RACUNA: TFloatField;
    sqlRacunDOLG_RACUNA: TFloatField;
    sqlRacunVR_PROC_POPUST_1: TFloatField;
    sqlRacunVR_PROC_POPUST_2: TFloatField;
    sqlRacunVR_PROC_POPUST_3: TFloatField;
    sqlRacunVR_PROC_POPUST_4: TFloatField;
    sqlRacunZNESEK_POPUST_1: TFloatField;
    sqlRacunZNESEK_POPUST_2: TFloatField;
    sqlRacunZNESEK_POPUST_3: TFloatField;
    sqlRacunZNESEK_POPUST_4: TFloatField;
    sqlRacunHOTEL_PROST: TFloatField;
    sqlPrijava: TFDQuery;
    sqlPrijavaVRSTA_STORITVE: TFloatField;
    sqlPrijavaPRIJAVLJEN: TStringField;
    sqlPrijavaSTATUS: TStringField;
    sqlPrijavaNAC_OBR_STORITEV: TFloatField;
    sqlPrijavaDAT_ZAC: TDateTimeField;
    sqlPrijavaDAT_KON: TDateTimeField;
    sqlPrijavaCENA_SIT: TFloatField;
    sqlPrijavaKOLICINA: TFloatField;
    sqlPrijavaCENA_VLT: TFloatField;
    sqlPrijavaVALUTA_ID: TFloatField;
    sqlPrijavaOBLIKA_STORITVE: TFloatField;
    Panel_H: TPanel;
    Label18: TLabel;
    Label15: TLabel;
    edKoristi_H: TEdit;
    Label16: TLabel;
    edPlaca_H: TEdit;
    Label17: TLabel;
    edDolg_H: TEdit;
    Panel_P: TPanel;
    Label19: TLabel;
    edKoristi_P: TEdit;
    edPlaca_P: TEdit;
    edDolg_P: TEdit;
    Label21: TLabel;
    Label22: TLabel;
    Label23: TLabel;
    sqlGostiVeza: TStringField;
    DBText3: TDBText;
    cdsStor_prikaz: TClientDataSet;
    sqlDodStorCENIK_AI: TFloatField;
    sqlLomljenCenik: TFDQuery;
    sqlLomljenCenikCENA: TFloatField;
    sqlLomljenCenikCENIK_AI: TFloatField;
    sqlLomljenCenikDAT_VELJ_OD: TDateTimeField;
    sqlLomljenCenikDAT_VELJ_DO: TDateTimeField;
    cdsStor_osnova: TClientDataSet;
    sqlDodStorPOPUST_ODS: TFloatField;
    btnVsebinaGosta: TButton;
    btnCNS: TSpeedButton;
    pnlBonus: TPanel;
    Label24: TLabel;
    edPosrednik: TEdit;
    Label25: TLabel;
    pnlDokument: TPanel;
    Label26: TLabel;
    edDokument: TEdit;
    cbPaketne: TCheckBox;
    sqlDodStorIZPIS_DANE: TFloatField;
    sqlDodStorOBRAT: TStringField;
    sqlDodStorNAZIV_OSEBJE: TStringField;
    cdsStor_prikazSTORITEV: TFloatField;
    cdsStor_prikazNAZIV: TStringField;
    cdsStor_prikazDATUM: TDateTimeField;
    cdsStor_prikazDatumDo: TStringField;
    cdsStor_prikazKolicina: TFloatField;
    cdsStor_prikazCena: TFloatField;
    cdsStor_prikazZnesek: TFloatField;
    cdsStor_prikazOZNAKA: TStringField;
    cdsStor_prikazOBRACUN: TStringField;
    cdsStor_prikazImeGosta: TStringField;
    cdsStor_prikazOblika_stor: TStringField;
    cdsStor_prikazAktivna: TStringField;
    cdsStor_prikazVRSTA: TStringField;
    cdsStor_prikazOBRAT: TStringField;
    cdsStor_prikazGastRac: TFloatField;
    cdsStor_prikazPlacilo: TStringField;
    cdsStor_prikazNAZIV_OSEBJE: TStringField;
    cdsStor_prikazOBLIKA: TStringField;
    cdsStor_prikazKONEC: TDateTimeField;
    cdsStor_prikazNAC_OBR: TFloatField;
    cdsStor_prikazPREMESTITEV_ID: TFloatField;
    cdsStor_prikazOSEBA_ID: TFloatField;
    cdsStor_prikazPOGODBA_ID: TFloatField;
    cdsStor_prikazDAT_PLACILO: TDateTimeField;
    cdsStor_prikazRACUN_ZAP_PLACILO: TFloatField;
    cdsStor_prikazRACUN_ID_PLACILO: TFloatField;
    cdsStor_prikazVRSTA_STORITVE: TFloatField;
    cdsStor_prikazPRIJAVLJEN: TStringField;
    cdsStor_prikazCENA_SIT: TFloatField;
    cdsStor_prikazCENA_VLT: TFloatField;
    cdsStor_prikazVALUTA_ID: TFloatField;
    cdsStor_prikazKOLIKO: TFloatField;
    cdsStor_prikazSTATUS: TStringField;
    cdsStor_prikazOBLIKA_STORITVE: TFloatField;
    cdsStor_prikazPRIJAVA_ID: TFloatField;
    cdsStor_prikazCENIK_AI: TFloatField;
    cdsStor_prikazPOPUST_ODS: TFloatField;
    cdsStor_prikazIZPIS_DANE: TFloatField;
    cdsStor_osnovaSTORITEV: TFloatField;
    cdsStor_osnovaNAZIV: TStringField;
    cdsStor_osnovaDATUM: TDateTimeField;
    cdsStor_osnovaDatumDo: TStringField;
    cdsStor_osnovaKolicina: TFloatField;
    cdsStor_osnovaCena: TFloatField;
    cdsStor_osnovaZnesek: TFloatField;
    cdsStor_osnovaOZNAKA: TStringField;
    cdsStor_osnovaOBRACUN: TStringField;
    cdsStor_osnovaImeGosta: TStringField;
    cdsStor_osnovaOblika_stor: TStringField;
    cdsStor_osnovaAktivna: TStringField;
    cdsStor_osnovaVRSTA: TStringField;
    cdsStor_osnovaOBRAT: TStringField;
    cdsStor_osnovaGastRac: TFloatField;
    cdsStor_osnovaPlacilo: TStringField;
    cdsStor_osnovaNAZIV_OSEBJE: TStringField;
    cdsStor_osnovaOBLIKA: TStringField;
    cdsStor_osnovaKONEC: TDateTimeField;
    cdsStor_osnovaNAC_OBR: TFloatField;
    cdsStor_osnovaPREMESTITEV_ID: TFloatField;
    cdsStor_osnovaOSEBA_ID: TFloatField;
    cdsStor_osnovaPOGODBA_ID: TFloatField;
    cdsStor_osnovaDAT_PLACILO: TDateTimeField;
    cdsStor_osnovaRACUN_ZAP_PLACILO: TFloatField;
    cdsStor_osnovaRACUN_ID_PLACILO: TFloatField;
    cdsStor_osnovaVRSTA_STORITVE: TFloatField;
    cdsStor_osnovaPRIJAVLJEN: TStringField;
    cdsStor_osnovaCENA_SIT: TFloatField;
    cdsStor_osnovaCENA_VLT: TFloatField;
    cdsStor_osnovaVALUTA_ID: TFloatField;
    cdsStor_osnovaKOLIKO: TFloatField;
    cdsStor_osnovaSTATUS: TStringField;
    cdsStor_osnovaOBLIKA_STORITVE: TFloatField;
    cdsStor_osnovaPRIJAVA_ID: TFloatField;
    cdsStor_osnovaCENIK_AI: TFloatField;
    cdsStor_osnovaPOPUST_ODS: TFloatField;
    cdsStor_osnovaIZPIS_DANE: TFloatField;
    sqlGostiFIKSNA_CENA: TStringField;
    sqlGostiTIP_PROGRAM_ID: TFloatField;
    sqlGostiTIPPROGRAMA: TStringField;
    Label27: TLabel;
    TIP_PROGRAM_ID: TDBEdit;
    DBEdit8: TDBEdit;
    sqlGostiPRIJ_ODJ: TStringField;
    pnlOpomba1: TPanel;
    edOpomba: TEdit;
    sqlDodStorCenik: TStringField;
    cdsStor_osnovaCenik: TStringField;
    cdsStor_prikazCenik: TStringField;
    sqlRacunOBRAT_ID: TFloatField;
    sqlDodStorRECEPTOR_ID: TFloatField;
    cdsStor_prikazRECEPTOR_ID: TFloatField;
    cdsStor_osnovaRECEPTOR_ID: TFloatField;
    btnTiskaj: TButton;
    btnTiskajGosti: TButton;
    btnRacuniSobe: TButton;
    popRacuni: TPopupMenu;
    Recepcija1: TMenuItem;
    Gastronomija1: TMenuItem;
    GASTRONOMIJAPAKETI1: TMenuItem;
    Label36: TLabel;
    DBLookupComboBox1: TDBLookupComboBox;
    sqlGostiPLACILO_ID: TFloatField;
    DBText4: TDBText;
    sqlGostiNAZIV: TStringField;
    pnlOpomba: TPanel;
    Memo1: TMemo;
    Panel13: TPanel;
    btnOpomba1: TButton;
    sqlGostiCRM: TStringField;
    sqlGostiSTATUS: TStringField;
    pnlPZ: TPanel;
    lbl_R: TLabel;
    lbl_R_vr: TLabel;
    lbl_K: TLabel;
    lbl_K_vr: TLabel;
    btnPZopomba: TButton;
    btnPrijavnica: TButton;
    btnprintPrijavnica: TButton;
    btnZamenjajGosta: TButton;
    btnInfo: TButton;
    sqlGostiTIP_OBROK_P: TStringField;
    sqlGostiTIP_OBROK_O: TStringField;
    TIP_OBROK_O: TwwDBComboBox;
    TIP_OBROK_P: TwwDBComboBox;
    pnlRez: TPanel;
    pnlRezPodatki: TPanel;
    Label28: TLabel;
    lblRezOdDo: TLabel;
    Label29: TLabel;
    lblRezTP: TLabel;
    Label30: TLabel;
    lblRezSob: TLabel;
    Label31: TLabel;
    lblRezStor: TLabel;
    btnSpreminjanjeR: TcxButton;
    btnSpreminjanjeDolocila: TcxButton;
    Label32: TLabel;
    lblRezOseb: TLabel;
    sqlDodStorFIKSNA_CENA: TStringField;
    cdsStor_prikazFIKSNA_CENA: TStringField;
    cdsStor_osnovaFIKSNA_CENA: TStringField;
    btnVoucher: TButton;
    sqlGostiPOGODBA_ID: TFloatField;
    sqlGostiCENIK_ID: TFloatField;
    btnOpomba: TButton;
    btnBujenje: TButton;
    sqlGostiSTAROST: TFloatField;
    gpGumbiStoritve: TGridPanel;
    btnSpremembeS: TButton;
    btnNovaStor: TButton;
    btnSpremStor: TButton;
    btnBrisanjeStor: TButton;
    btnTelefon: TButton;
    btnPrenos: TButton;
    btnMiniBar: TButton;
    btnStornoS: TButton;
    pnlPodatkiGosta: TPanel;
    sqlGostiDAT_ROJSTVA: TDateTimeField;
    sqlJaGostiCRM: TFDQuery;
    sqlJaGosti_S: TFDQuery;
    sqlJaGosti: TFDQuery;
    sqlJaG_MsSQL: TFDQuery;
    sqlNeG_MsSQL: TFDQuery;
    sqlNeGosti: TFDQuery;
    sqlNeGosti_S: TFDQuery;
    sqlNeGostiCRM: TFDQuery;
    sqlDnevneCene: TFDQuery;
    btnKljuc: TSpeedButton;
    ScrollBox1: TScrollBox;
    Splitter1: TSplitter;
    pnlOpombeSoba: TPanel;
    btnZamenjaj: TButton;
    sqlHBFB_BB: TFDQuery;
    sqlHBFB_BBCENIK_AI: TFloatField;
    sqlHBFB_BBVRSTA_STORITVE: TFloatField;
    sqlHBFB_BBSTORITEV_ID: TFloatField;
    sqlHBFB_BBNAZIV: TStringField;
    sqlHBFB_BBTIP_OBROK: TStringField;
    sqlHBFB_BBTIP_OBROKA: TStringField;
    sqlHBFB_BBDS_VS: TFloatField;
    sqlHBFB_BBDS_ID: TFloatField;
    sqlHBFB_BBDS_NAZIV: TStringField;
    sqlHBFB_BBDS_TIP_OBROK: TStringField;
    sqlHBFB_BBDS_TIP_OBROKA: TStringField;
    sqlHBFB_BBDS_OBROKI: TStringField;
    sqlHBFB_BBSM: TFloatField;
    sqlHBFB_BBKUHINJA_ID: TFloatField;
    sqlHBFB_BBKUHINJA_ID_K: TFloatField;
    sqlHBFB_BBKUHINJA_ID_V: TFloatField;
    sqlHBFB_BBDS_POGODBA_ID: TFloatField;
    sqlHBFB_BBDS_CENIK_AI: TFloatField;
    sqlHBFB_BBVALUTA_ID: TFloatField;
    sqlHBFB_BBCENA: TFloatField;
    sqlHBFB_BBOTROK: TFloatField;
    pnlBB: TPanel;
    Label33: TLabel;
    Label34: TLabel;
    Label35: TLabel;
    edVR_BB: TEdit;
    edN_VR_BB: TEdit;
    sqlVR_BB: TFDQuery;
    sqlVR_BBVR: TFloatField;
    sqlVR_BBN_VR: TFloatField;
    sqlVR_BB_osn: TFDQuery;
    FDQuery1: TFDQuery;
    BitBtn1: TBitBtn;
    sqlDodStorOBROKI: TStringField;
    sqlDodStorObroki_ZKV: TStringField;
    cdsStor_osnovaOBROKI: TStringField;
    cdsStor_osnovaObroki_ZKV: TStringField;
    cdsStor_prikazOBROKI: TStringField;
    cdsStor_prikazObroki_ZKV: TStringField;
    btnBlokadaGis: TSpeedButton;
    btnTB: TBitBtn;
    btnKuponi: TButton;
    btnRampe: TButton;
    Label37: TLabel;
    lbl_B_date: TLabel;
    cbPoDnevih: TCheckBox;
    cbMultiSelect: TCheckBox;
    grdGosti1: TcxGrid;
    grdGosti1_tv: TcxGridDBTableView;
    grdGosti1_lv: TcxGridLevel;
    grdGosti1_tvIMEGOSTA: TcxGridDBColumn;
    grdGosti1_tvDRZAVA: TcxGridDBColumn;
    grdGosti1_tvCRM: TcxGridDBColumn;
    grdGosti1_tvSTATUS: TcxGridDBColumn;
    grdGosti1_tvSTAROST: TcxGridDBColumn;
    grdGosti1_tvOPOMBAGOSTA: TcxGridDBColumn;
    grdGosti1_tvPRIJAVA: TcxGridDBColumn;
    grdGosti1_tvGOST: TcxGridDBColumn;
    grdStoritve1: TcxGrid;
    grdStoritve1_tv: TcxGridDBTableView;
    grdStoritve1_lv: TcxGridLevel;
    grdStoritve1_tvSTORITEV: TcxGridDBColumn;
    grdStoritve1_tvNAZIV: TcxGridDBColumn;
    grdStoritve1_tvDATUM: TcxGridDBColumn;
    grdStoritve1_tvDatumDo: TcxGridDBColumn;
    grdStoritve1_tvKolicina: TcxGridDBColumn;
    grdStoritve1_tvCena: TcxGridDBColumn;
    grdStoritve1_tvZnesek: TcxGridDBColumn;
    grdStoritve1_tvOZNAKA: TcxGridDBColumn;
    grdStoritve1_tvOBRACUN: TcxGridDBColumn;
    grdStoritve1_tvImeGosta: TcxGridDBColumn;
    grdStoritve1_tvObroki_ZKV: TcxGridDBColumn;
    grdStoritve1_tvOblika_stor: TcxGridDBColumn;
    grdStoritve1_tvAktivna: TcxGridDBColumn;
    grdStoritve1_tvVRSTA: TcxGridDBColumn;
    grdStoritve1_tvCenik: TcxGridDBColumn;
    grdStoritve1_tvOBRAT: TcxGridDBColumn;
    grdStoritve1_tvGastRac: TcxGridDBColumn;
    grdStoritve1_tvPlacilo: TcxGridDBColumn;
    grdStoritve1_tvNAZIV_OSEBJE: TcxGridDBColumn;
    grdStoritve1_tvPREMESTITEV_ID: TcxGridDBColumn;
    grdStoritve1_tvPRIJAVA_ID: TcxGridDBColumn;
    stylesRepository: TcxStyleRepository;
    styleCxGridGostSelectedInactive: TcxStyle;
    styleDefault: TcxStyle;
    StyleRed: TcxStyle;
    styleCxGridGostSelected: TcxStyle;
    styleCxGridStoritveSelectedInactive: TcxStyle;
    styleCxGridStoritveSelected: TcxStyle;
    grdStoritve1_tvVRSTA_STORITVE: TcxGridDBColumn;
    grdGosti1_tvPRIJAVLJEN: TcxGridDBColumn;
    pnlRez_KK: TPanel;
    btnRez_KK: TBitBtn;
    Label38: TLabel;
    TIP_PK_ID: TDBEdit;
    DBEdit7: TDBEdit;
    sqlGostiTIP_PK_ID: TFloatField;
    sqlGostiTIP_PK: TStringField;
    btnObroki: TButton;
    sqlDodStorOPOMBA: TStringField;
    cdsStor_osnovaOPOMBA: TStringField;
    cdsStor_prikazOPOMBA: TStringField;
    grdStoritve1_tvOPOMBA: TcxGridDBColumn;
    sqlJaG_MsSQL_old: TFDQuery;
    pnlGosti2: TPanel;
    btnIdent: TButton;
    sqlDodStorPLACANO_DO: TDateTimeField;
    cdsStor_prikazPLACANO_DO: TDateTimeField;
    cdsStor_osnovaPLACANO_DO: TDateTimeField;
    procedure sqlDodStorCalcFields(DataSet: TDataSet);
    procedure cbVsiGostiClick(Sender: TObject);
    procedure cbHotelClick(Sender: TObject);
    procedure cbDodatneClick(Sender: TObject);
    procedure cbHotRacClick(Sender: TObject);
    procedure cbProstRacClick(Sender: TObject);
    procedure cbImeGostaClick(Sender: TObject);
    procedure btnSpremStorClick(Sender: TObject);
    procedure btnOdjavaModulClick(Sender: TObject);
    procedure btnOdjavaClick(Sender: TObject);
    procedure btnPosamStorClick(Sender: TObject);
    procedure btnProstiClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnDeljeniClick(Sender: TObject);
    procedure sqlGostiCalcFields(DataSet: TDataSet);
    procedure cdsStor_prikazCalcFields(DataSet: TDataSet);
    procedure btnTiskajClick(Sender: TObject);
    procedure btnPodatGostaClick(Sender: TObject);
    procedure btnVsebinaGostaClick(Sender: TObject);
    procedure btnNovaStorClick(Sender: TObject);
    procedure btnBrisanjeStorClick(Sender: TObject);
    procedure btnTelefonClick(Sender: TObject);
    procedure btnPayTVClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure btnPrenosClick(Sender: TObject);
    procedure btnCNSClick(Sender: TObject);
    procedure edPosrednikKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edDokumentKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cbPaketneClick(Sender: TObject);
    procedure btnTiskajGostiClick(Sender: TObject);
    procedure btnSpremembeSClick(Sender: TObject);
    procedure edOpombaExit(Sender: TObject);
    procedure btnRacuniSobeClick(Sender: TObject);
    procedure Recepcija1Click(Sender: TObject);
    procedure Gastronomija1Click(Sender: TObject);
    procedure GASTRONOMIJAPAKETI1Click(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure btnStornoSClick(Sender: TObject);
    procedure dsGostiDataChange(Sender: TObject; Field: TField);
    procedure btnZamenjajGostaClick(Sender: TObject);
    procedure btnOpomba1Click(Sender: TObject);
    procedure Memo1Enter(Sender: TObject);
    procedure Memo1Exit(Sender: TObject);
    procedure btnprintPrijavnicaClick(Sender: TObject);
    procedure btnPrijavnicaClick(Sender: TObject);
    procedure btnPZopombaClick(Sender: TObject);
    procedure btnInfoClick(Sender: TObject);
    procedure btnSpreminjanjeRClick(Sender: TObject);
    procedure btnSpreminjanjeDolocilaClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnVoucherClick(Sender: TObject);
    procedure btnOpombaClick(Sender: TObject);
    procedure btnBujenjeClick(Sender: TObject);
    procedure btnKljucClick(Sender: TObject);
    procedure btnMiniBarClick(Sender: TObject);
    procedure btnZamenjajClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure btnBlokadaGisClick(Sender: TObject);
    procedure btnTBClick(Sender: TObject);
    procedure btnKuponiClick(Sender: TObject);
    procedure btnRampeClick(Sender: TObject);
    procedure cbPoDnevihClick(Sender: TObject);
    procedure cbMultiSelectClick(Sender: TObject);
    procedure grdGosti1_tvCustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure grdStoritve1_tvCustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure grdStoritve1_tvKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure grdStoritve1_tvSelectionChanged(Sender: TcxCustomGridTableView);
    procedure grdGosti1_tvSelectionChanged(Sender: TcxCustomGridTableView);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure grdGosti1_tvFocusedRecordChanged(Sender: TcxCustomGridTableView; APrevFocusedRecord, AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure grdGosti1_tvCellClick(Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure btnRez_KKClick(Sender: TObject);
    procedure TIP_GOST_IDKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure TIP_PROGRAM_IDKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure TIP_PK_IDKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnObrokiClick(Sender: TObject);
    procedure grdStoritve1_tvOPOMBAGetCellHint(Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord; ACellViewInfo: TcxGridTableDataCellViewInfo;
      const AMousePos: TPoint; var AHintText: TCaption; var AIsHintMultiLine: Boolean; var AHintTextRect: TRect);
    procedure SKUPINA_IDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure grdStoritve1_tvDblClick(Sender: TObject);
    procedure btnIdentClick(Sender: TObject);
  private
    { Private declarations }
    JeIndividualni,SpremembaDS,PozorObr : boolean;
    Inicializacija,JeShow, AutoCalc,AutoCalcG : boolean;
    ObratId,SobaId : LongInt;
    RezID,DolID : integer;

    BG_Kol_Prij, BG_Kol_Stop : integer;
    BG_PrijStop : boolean;
    BG_PrijaveSobe : string;

    function PostaviGosteOK : boolean;
    procedure PrikaziBonusPosrednika;
    procedure PrikaziDokumentPlacila;
    procedure PostaviStoritve;
    procedure PostaviPrikazStoritve;
    procedure PostaviSaldo;
    function StatusObdelaveGostaOK(Prijava : LongInt) : boolean;
    procedure PrenosStoritve;
    procedure OznaciPayTV;
    procedure CheckRacuniSobe;
    procedure PrikaziRacuneSobe(ID : integer);
    procedure StornoOdjaveInPrenos;
    procedure SpremeniNacinObracunaDajatvam(P_Id : integer; D_od,D_do : TDateTime; novzapis:string);
    var frmOpombeSoba: TfrmROpombe;
    procedure LoadOpombe;
    procedure PreveriInPrikaziBlokadaGis;
    procedure OdpriBlokadaGis(Pid : integer);
    procedure PrikaziBlokadaGis;
    procedure PrikaziAkcija_kuponi(Id : integer);
    procedure PrikaziRampe(Id : integer);
    procedure PreveriInPrikazi_Rez_KK(Id : integer);
  public
    { Public declarations }
    procedure PrikaziPodatkeSobe(Obrat,Soba : integer);
  end;

type
    TcxViewInfoAcess = class(TcxGridTableDataCellViewInfo);
    TcxPainterAccess = class(TcxGridTableDataCellPainter);

var
  frmPodatkiSobe: TfrmPodatkiSobe;
  clRedSelected: TColor;

implementation

uses
  AppGlob, UnitKonvertSQL, Global_params, UnitListeREC, DataSQL, Globals,
  DataTecaji, DataStor_Cenik, DialogGosti, DataGosti, DataPrijava,
  DataPremestitve, DialogDodatneStoritve, DialogDodajStoritev, DataOdjava,
  FormOdjava, FormQR_SaldoSobe, FormImpulziDS, FormPrenosNPL, DataKronologija,
  FormMailToPayTV, FormCNS, DataPlacilaRez, FormPlacilaRez,
  FormQR_StoritveGostov, FormSprememba, UnitPrevod, DataCheckPTT, StrFunc,
  FormQR_Obrazec_Sava, FormQR_Obrazec_Morje, FormOpombeCrmGost, Rezervacije,
  RecpGlob, DataRezervacije, FormZgodovinaGosta, {DialogOpombe, DataOpombe,}
  FormVoucher, FormBujenje, FormDodajBujenje, DataBelezke, FormMiniBar,
  DataKartPrij, Service1,uServiceProvider, FormRez_TB, DialogPalisada, FormStylesRcp, cxDateUtils,
  FormRez_KK, FormDodajRez_KK, DialogObrokiPrem, DialogKiosk;

{$R *.DFM}

function PrivilegijOK : boolean;
begin
  Result := true;

  if Prioriteta_prm then begin
    Result := false;

    if AppGlob.Privilegiji <> '' then
      Result := AppGlob.Privilegiji[1] = 'X'
  end;
end;

function PrivilegijXX_OK : boolean;
begin
  Result := false;

  if Prioriteta_prm then begin
    Result := false;

    if AppGlob.Privilegiji <> '' then
      Result := (AppGlob.Privilegiji[1] = 'X') AND (AppGlob.Privilegiji[2] = 'X');
  end;
end;

function StornoHotelKredit : boolean;
begin
  Result := StornoHotelKredit_prm AND (Glob_StornoHotelKredit OR PrivilegijXX_OK);
end;

procedure TfrmPodatkiSobe.PrikaziPodatkeSobe(Obrat,Soba : integer);
begin
  ObratId := Obrat;
  SobaId := Soba;

  RezID := 0;
  DolID := 0;
  Inicializacija := true;
  JeShow := true;
  pnlOpomba.Visible := false;

  if btnPayTV.Visible AND CheckPyTVsoba_prm then
    btnPayTV.Enabled := dmCheckPTT.SobaPyTV_OK(SobaId,ObratId);

  btnIdent.Visible := Recepcija_prm='BLED_GHT';
  btnIdent.Enabled := false;

  pnlBonus.Visible := BonusSistem_prm;
  edPosrednik.Text := '';

  pnlDokument.Visible := false;
  edDokument.Text := '';

  SumSob.Caption := IntToStr(0);
  cbHotel.Checked := true;
  cbDodatne.Checked := true;
  cbHotRac.Checked := true;
  cbProstRac.Checked := true;
  cbVsiGosti.Checked := true;
  cbPaketne.Checked := Recepcija_prm <> 'CATEZ';
  cbPaketne.Enabled := PrivilegijOK;

  btnZamenjajGosta.Visible := Glob_ZamenjajGosta;
//  btnOpomba.Visible := g_ModulOpombe;
  btnBujenje.Visible := (CheckPTT_prm=1) OR (CheckPTT_prm=2) OR (CheckPYTV_prm=1);

  Label25.Caption := '';

  cbImeGosta.Checked := false;
  grdStoritve1_tvImeGosta.Visible := False;

  cbPoDnevih.Checked := false;
  cbMultiSelect.Checked := false;

  AutoCalcG := false;

  if PostaviGosteOK then begin
   { PostaviStoritve;
    Inicializacija := false;
    OznaciPayTV;
    PrikaziDokumentPlacila;

    CheckRacuniSobe; }

    ShowModal;
  end;
end;

procedure TfrmPodatkiSobe.FormShow(Sender: TObject);
begin
  SpremembaDS := false;

  PostaviStoritve;
  Inicializacija := false;
  OznaciPayTV;
  PrikaziDokumentPlacila;
  if not dmodjava.tblRacuni.Active then
     dmodjava.tblRacuni.Open;
  CheckRacuniSobe;

//  Inicializacija := true;
  btnBlokadaGis.Visible := BlokadaGis_prm;
  if BlokadaGis_prm then
    PreveriInPrikaziBlokadaGis;
  Inicializacija := false;

  if TiskajAkcija_prm then
    PrikaziAkcija_kuponi(1);

  if Rampe_prm then
    PrikaziRampe(1);

  if pnlRez_KK.Visible then
    PreveriInPrikazi_Rez_KK(1);


  btnZamenjaj.Visible := BivanjeProstiRac_prm and (sqlGostiREZERVACIJA_ID.AsInteger <> 0);


end;

procedure TfrmPodatkiSobe.PrikaziBonusPosrednika;
begin
  if BonusSistem_prm then begin
    TekocaPrijava:=sqlGostiPRIJAVA.AsInteger;

    dmSQL.Query('select PRIJAVA_POSREDNIK.GOST_ID, GOST.NAZIV '+
                 ' from PRIJAVA_POSREDNIK, GOST '+
                ' where PRIJAVA_POSREDNIK.GOST_ID = GOST.GOST_ID '+
                  ' and PRIJAVA_POSREDNIK.PRIJAVA_ID = '+IntToStr(TekocaPrijava), 'dbRecepc');

    if (not dmSQL.Prazno) then
      edPosrednik.Text := dmSQL.SQL.FieldByName('NAZIV').AsString;
  end;
end;

procedure TfrmPodatkiSobe.PrikaziDokumentPlacila;
var
  PlacS,PartS,ZnesS : string;
begin
  if not BonusSistem_prm then
    Exit;

  TekocaPrijava:=sqlGostiPRIJAVA.AsInteger;

  dmSQL.Query(KonvertSQL.Prevedi_SQL(
              'select PLACILO.TIP_PLACILO, RACUNI_PLACILA.PARTNER_ID, sum(RACUNI_PLACILA.DEVIZNI_ZNESEK) as ZNESEK, VALUTA.OZNAKA '+
              'from RACUNI_PLACILA,PLACILO,VALUTA '+
              'where RACUNI_PLACILA.TIP_PLACILO_ID=PLACILO.TIP_PLACILO_ID '+
               ' and RACUNI_PLACILA.VALUTA_ID=VALUTA.VALUTA_ID '+
               ' and RACUNI_PLACILA.RACUN_ID=0 '+
               ' and RACUNI_PLACILA.REZERVACIJA_ID='+IntToStr(-TekocaPrijava)+
              ' group by PLACILO.TIP_PLACILO,RACUNI_PLACILA.PARTNER_ID,VALUTA.OZNAKA'), 'dbRecepc');

  if not dmSQL.Prazno then begin
    PlacS := Trim(dmSQL.SQL.FieldByName('TIP_PLACILO').AsString);
    ZnesS := FormatFloat('###,###,##0.00',dmSQL.SQL.FieldByName('ZNESEK').AsFloat)+ ' ' +
             Trim(dmSQL.SQL.FieldByName('OZNAKA').AsString);

    if dmSQL.SQL.FieldByName('PARTNER_ID').AsInteger <> 0 then
      PartS := NazivPartnerja(dmSQL.SQL.FieldByName('PARTNER_ID').AsInteger);

    edDokument.Text := PlacS  + '  ' + PartS + '   ' + ZnesS;
  end;

  if BonusSistem_prm AND
     ( ((edDokument.Text <> '') AND (Trim(sqlGostiAvans.AsString)<>'')) OR
       (Trim(sqlGostiAvans.AsString)='') ) then
    pnlDokument.Visible := true;
end;

function TfrmPodatkiSobe.PostaviGosteOK : boolean;
var
  Gostov : Integer;
  OdjavljeniGosti : boolean;

  procedure SestejGoste;
  begin
    Gostov := 0;
    JeIndividualni := false;

    sqlGosti.DisableControls;
    sqlGosti.First;
    while not sqlGosti.EOF do begin

      Inc(Gostov);
      if not JeIndividualni then
        JeIndividualni := NacObracZaPrijavo(sqlGostiPRIJAVA.AsInteger) <> 1;

      if not OdjavljeniGosti then
        OdjavljeniGosti := sqlGostiPRIJ_ODJ.AsString='N';

      if sqlGostiPRIJ_ODJ.AsString<>'N' then
        dmKronologija.gdpr_gost(TekocaOseba, sqlGostiGOST.AsFloat, 1, 'HIS', c_gdrp_gost_vpogled);


      sqlGosti.Next;
    end;

    sqlGosti.First;
    sqlGosti.EnableControls;
    SumSob.Caption := IntToStr(Gostov);

    if ({(Recepcija_prm='PALACE') OR} SkrijHR_skup_prm) AND (not JeIndividualni) then
      cbHotRac.Checked := false
    else
      cbHotRac.Checked := true;

    PrikaziBonusPosrednika;
  end;

begin
  Result := true;
  AutoCalcG := false;
  OdjavljeniGosti := false;

  sqlGosti.Close;
  if SAVA_Tocka_prm then
    sqlGosti.SQL.Text := sqlJaGostiCRM.SQL.Text
  else if Soba_Gost_status_prm then
    sqlGosti.SQL.Text := sqlJaGosti_S.SQL.Text
  else
    sqlGosti.SQL.Text := sqlJaGosti.SQL.Text;
  sqlGosti.paramByName('Obrat').AsInteger:=ObratId;
  sqlGosti.paramByName('Soba').AsInteger:=SobaId;
  sqlGosti.Open;
  sqlGostiCRM.Visible := SAVA_Tocka_prm OR (Recepcija_prm='KRKA_ZDR');
  if Recepcija_prm='KRKA_ZDR' then
    sqlGostiCRM.DisplayLabel := 'Pomembnost';
  sqlGostiSTATUS.Visible := SAVA_Tocka_prm OR Soba_Gost_status_prm;

  if not (sqlGosti.EOF AND sqlGosti.BOF) then begin

    SestejGoste;

  end
  else begin

    sqlGosti.Close;
    if SAVA_Tocka_prm then
      sqlGosti.SQL.Text := sqlNeGostiCRM.SQL.Text
    else if Soba_Gost_status_prm then
      sqlGosti.SQL.Text := sqlNeGosti_S.SQL.Text
    else
      sqlGosti.SQL.Text := sqlNeGosti.SQL.Text;
    sqlGosti.paramByName('Obrat').AsInteger:=ObratId;
    sqlGosti.paramByName('Soba').AsInteger:=SobaId;
    sqlGosti.paramByName('Danes').AsDateTime:=Date;
    sqlGosti.Open;
    if not (sqlGosti.EOF AND sqlGosti.BOF) then begin

      SestejGoste;

    end
    else
      Result := false;
  end;

  btnStornoS.Visible := OdjavljeniGosti;
end;

procedure TfrmPodatkiSobe.PostaviStoritve;
var
  P_Id,i : LongInt;
  Stavek,StavekOsn,StavekTmp : string;
  NiPrvi : boolean;

  SaveVRSTA, SaveSTORITEV, SavePOGODBA_ID, SavePRIJAVA_ID, SaveRECEPTOR_ID, SaveRACUN_ID, SaveRACUN_ZAP : Integer;
  SaveCena : Double;
  SaveAktivna, SaveOBRACUN, SaveOBLIKA, SaveOBRAT, SaveOBROKI, SaveOPOMBA : String;

  function CenikJeLomljen : boolean;
  var
    Pogodba,Obrat,Vrsta,Storitev : LongInt;
    OK : boolean;
    StavekC : string;
  begin
    Result := false;

//    if (sqlDodStorVRSTA_STORITVE.AsInteger in [3,4]) or
//       ((sqlDodStorVRSTA_STORITVE.AsInteger > 4) and
//        (sqlDodStorVRSTA_STORITVE.AsInteger <> Paketi) and
//        (sqlDodStorOBLIKA_STORITVE.asInteger=1)) then begin
//                                     !!! NAPAKA - Sestavljene DS, ki vsebujejo obroke --> napaèna cena;
//                                                  ostale trajajoèe dodatne storitve sploh ne najde, ker nimajo sestave

    if (sqlDodStorVRSTA_STORITVE.AsInteger = 3) then begin
// !!!!   if (sqlDodStorVRSTA_STORITVE.AsInteger in [3,4]) then begin

      dmSQL.Query('select POGODBA_ID,OBRAT_ID,VRSTA_STORITVE,STORITEV_ID from CENIK'+
                    ' where CENIK_AI='+IntToStr(sqlDodStorCENIK_AI.AsInteger), 'dbRecepc');

      if (not dmSQL.Prazno) AND
         (dmSQL.SQL.FieldByName('STORITEV_ID').AsInteger<>0) then begin

        Pogodba := dmSQL.SQL.FieldByName('POGODBA_ID').AsInteger;
        Obrat := dmSQL.SQL.FieldByName('OBRAT_ID').AsInteger;
        Vrsta := dmSQL.SQL.FieldByName('VRSTA_STORITVE').AsInteger;
        Storitev := dmSQL.SQL.FieldByName('STORITEV_ID').AsInteger;

        if MsSQL then
          StavekC :=
           'SELECT PRVA.CENA as CENA, PRVA.CENIK_AI, PRVA.DAT_VELJ_OD as DAT_VELJ_OD, '+
                  'MIN(ISNULL(DRUGA.DAT_VELJ_OD,'+FormatSQLDate(sqlDodStorDATUMDO.AsDateTime)+')) as DAT_VELJ_DO '+
           'FROM ( '+
           'select CENIK.CENIK_AI,'+FormatSQLDate(sqlDodStorDATUM.AsDateTime)+' as dat_velj_od,SUM(CENIK_SESTAV_VR.CENA) as CENA '+
           'from CENIK,CENIK_SEST,CENIK_SESTAV_VR '+
           'where CENIK_SEST.SES_CENIK_AI = CENIK_SESTAV_VR.SES_CENIK_AI '+
            ' and CENIK_SESTAV_VR.VALUTA_ID = '+IntToStr(sqlDodStorVALUTA_ID.AsInteger)+
            ' and CENIK_SEST.VRSTA_STORITVE < 5 '+
            ' and CENIK_SEST.CENIK_AI = CENIK.CENIK_AI '+
            ' and CENIK.POGODBA_ID = '+IntToStr(Pogodba)+
            ' and CENIK.OBRAT_ID = '+IntToStr(Obrat)+
            ' and CENIK.VRSTA_STORITVE = '+IntToStr(Vrsta)+
            ' and CENIK.STORITEV_ID = '+IntToStr(Storitev)+
            ' and CENIK.DAT_VELJ_OD = (select MAX(DAT_VELJ_OD) from CENIK '+
            '                          where DAT_VELJ_OD <= '+FormatSQLDate(sqlDodStorDATUM.AsDateTime)+
            '                          and OBRAT_ID = '+IntToStr(Obrat)+
            '                          and POGODBA_ID = '+IntToStr(Pogodba)+
            '                          and VRSTA_STORITVE = '+IntToStr(Vrsta)+
            '                          and STORITEV_ID = '+IntToStr(Storitev)+') '+
            ' group by CENIK.CENIK_AI '+
           'union '+
           'select CENIK.CENIK_AI,CENIK.DAT_VELJ_OD,SUM(CENIK_SESTAV_VR.CENA) as CENA '+
           'from CENIK,CENIK_SEST,CENIK_SESTAV_VR '+
           'where CENIK_SEST.SES_CENIK_AI = CENIK_SESTAV_VR.SES_CENIK_AI '+
            ' and CENIK_SESTAV_VR.VALUTA_ID = '+IntToStr(sqlDodStorVALUTA_ID.AsInteger)+
            ' and CENIK_SEST.VRSTA_STORITVE < 5 '+
            ' and CENIK_SEST.CENIK_AI = CENIK.CENIK_AI '+
            ' and CENIK.POGODBA_ID = '+IntToStr(Pogodba)+
            ' and CENIK.OBRAT_ID = '+IntToStr(Obrat)+
            ' and CENIK.VRSTA_STORITVE = '+IntToStr(Vrsta)+
            ' and CENIK.STORITEV_ID = '+IntToStr(Storitev)+
            ' and CENIK.DAT_VELJ_OD >= '+FormatSQLDate(sqlDodStorDATUM.AsDateTime)+
            ' and CENIK.DAT_VELJ_OD <  '+FormatSQLDate(sqlDodStorDATUMDO.AsDateTime)+
            ' group by CENIK.CENIK_AI,CENIK.DAT_VELJ_OD '+
           ') PRVA left outer join '+
           '( '+
           'select CENIK.CENIK_AI,CENIK.DAT_VELJ_OD,SUM(CENIK_SESTAV_VR.CENA) as CENA '+
           'from CENIK,CENIK_SEST,CENIK_SESTAV_VR '+
           'where CENIK_SEST.SES_CENIK_AI = CENIK_SESTAV_VR.SES_CENIK_AI '+
            ' and CENIK_SESTAV_VR.VALUTA_ID = '+IntToStr(sqlDodStorVALUTA_ID.AsInteger)+
            ' and CENIK_SEST.VRSTA_STORITVE < 5 '+
            ' and CENIK_SEST.CENIK_AI = CENIK.CENIK_AI '+
            ' and CENIK.POGODBA_ID = '+IntToStr(Pogodba)+
            ' and CENIK.OBRAT_ID = '+IntToStr(Obrat)+
            ' and CENIK.VRSTA_STORITVE = '+IntToStr(Vrsta)+
            ' and CENIK.STORITEV_ID = '+IntToStr(Storitev)+
            ' and CENIK.DAT_VELJ_OD >= '+FormatSQLDate(sqlDodStorDATUM.AsDateTime)+
            ' and CENIK.DAT_VELJ_OD <  '+FormatSQLDate(sqlDodStorDATUMDO.AsDateTime)+
            ' group by CENIK.CENIK_AI,CENIK.DAT_VELJ_OD '+
           ') DRUGA on DRUGA.DAT_VELJ_OD > PRVA.DAT_VELJ_OD '+
           'GROUP BY PRVA.DAT_VELJ_OD, PRVA.CENA, PRVA.CENIK_AI '+
           'ORDER BY PRVA.DAT_VELJ_OD '
        else
          StavekC :=
           'SELECT PRVA.CENA as CENA, PRVA.CENIK_AI, PRVA.DAT_VELJ_OD as DAT_VELJ_OD, '+
                  'MIN(NVL(DRUGA.DAT_VELJ_OD,'+FormatSQLDate(sqlDodStorDATUMDO.AsDateTime)+')) as DAT_VELJ_DO '+
           'FROM ( '+
           'select CENIK.CENIK_AI,'+FormatSQLDate(sqlDodStorDATUM.AsDateTime)+' as dat_velj_od,SUM(CENIK_SESTAV_VR.CENA) as CENA '+
           'from CENIK,CENIK_SEST,CENIK_SESTAV_VR '+
           'where CENIK_SEST.SES_CENIK_AI = CENIK_SESTAV_VR.SES_CENIK_AI '+
            ' and CENIK_SESTAV_VR.VALUTA_ID = '+IntToStr(sqlDodStorVALUTA_ID.AsInteger)+
            ' and CENIK_SEST.VRSTA_STORITVE < 5 '+
            ' and CENIK_SEST.CENIK_AI = CENIK.CENIK_AI '+
            ' and CENIK.POGODBA_ID = '+IntToStr(Pogodba)+
            ' and CENIK.OBRAT_ID = '+IntToStr(Obrat)+
            ' and CENIK.VRSTA_STORITVE = '+IntToStr(Vrsta)+
            ' and CENIK.STORITEV_ID = '+IntToStr(Storitev)+
            ' and CENIK.DAT_VELJ_OD = (select MAX(DAT_VELJ_OD) from CENIK '+
            '                          where DAT_VELJ_OD <= '+FormatSQLDate(sqlDodStorDATUM.AsDateTime)+
            '                          and OBRAT_ID = '+IntToStr(Obrat)+
            '                          and POGODBA_ID = '+IntToStr(Pogodba)+
            '                          and VRSTA_STORITVE = '+IntToStr(Vrsta)+
            '                          and STORITEV_ID = '+IntToStr(Storitev)+') '+
            ' group by CENIK.CENIK_AI '+
           'union '+
           'select CENIK.CENIK_AI,CENIK.DAT_VELJ_OD,SUM(CENIK_SESTAV_VR.CENA) as CENA '+
           'from CENIK,CENIK_SEST,CENIK_SESTAV_VR '+
           'where CENIK_SEST.SES_CENIK_AI = CENIK_SESTAV_VR.SES_CENIK_AI '+
            ' and CENIK_SESTAV_VR.VALUTA_ID = '+IntToStr(sqlDodStorVALUTA_ID.AsInteger)+
            ' and CENIK_SEST.VRSTA_STORITVE < 5 '+
            ' and CENIK_SEST.CENIK_AI = CENIK.CENIK_AI '+
            ' and CENIK.POGODBA_ID = '+IntToStr(Pogodba)+
            ' and CENIK.OBRAT_ID = '+IntToStr(Obrat)+
            ' and CENIK.VRSTA_STORITVE = '+IntToStr(Vrsta)+
            ' and CENIK.STORITEV_ID = '+IntToStr(Storitev)+
            ' and CENIK.DAT_VELJ_OD >= '+FormatSQLDate(sqlDodStorDATUM.AsDateTime)+
            ' and CENIK.DAT_VELJ_OD <  '+FormatSQLDate(sqlDodStorDATUMDO.AsDateTime)+
            ' group by CENIK.CENIK_AI,CENIK.DAT_VELJ_OD '+
           ') PRVA, '+
           '( '+
           'select CENIK.CENIK_AI,CENIK.DAT_VELJ_OD,SUM(CENIK_SESTAV_VR.CENA) as CENA '+
           'from CENIK,CENIK_SEST,CENIK_SESTAV_VR '+
           'where CENIK_SEST.SES_CENIK_AI = CENIK_SESTAV_VR.SES_CENIK_AI '+
            ' and CENIK_SESTAV_VR.VALUTA_ID = '+IntToStr(sqlDodStorVALUTA_ID.AsInteger)+
            ' and CENIK_SEST.VRSTA_STORITVE < 5 '+
            ' and CENIK_SEST.CENIK_AI = CENIK.CENIK_AI '+
            ' and CENIK.POGODBA_ID = '+IntToStr(Pogodba)+
            ' and CENIK.OBRAT_ID = '+IntToStr(Obrat)+
            ' and CENIK.VRSTA_STORITVE = '+IntToStr(Vrsta)+
            ' and CENIK.STORITEV_ID = '+IntToStr(Storitev)+
            ' and CENIK.DAT_VELJ_OD >= '+FormatSQLDate(sqlDodStorDATUM.AsDateTime)+
            ' and CENIK.DAT_VELJ_OD <  '+FormatSQLDate(sqlDodStorDATUMDO.AsDateTime)+
            ' group by CENIK.CENIK_AI,CENIK.DAT_VELJ_OD '+
           ') DRUGA '+
           'WHERE DRUGA.DAT_VELJ_OD(+) > PRVA.DAT_VELJ_OD '+
           'GROUP BY PRVA.DAT_VELJ_OD, PRVA.CENA, PRVA.CENIK_AI '+
           'ORDER BY PRVA.DAT_VELJ_OD ';


        if false {DnevneCene_prm} then begin
          sqlLomljenCenik.Close;
          sqlLomljenCenik.SQL.Clear;
          sqlLomljenCenik.SQL.Text := sqlDnevneCene.SQL.Text;
          sqlLomljenCenik.paramByName('PogId').AsInteger:=Pogodba;
          sqlLomljenCenik.paramByName('ObrId').AsInteger:=Obrat;
          sqlLomljenCenik.paramByName('VS').AsInteger:=Vrsta;
          sqlLomljenCenik.paramByName('SId').AsInteger:=Storitev;
          sqlLomljenCenik.paramByName('ValId').AsInteger:=sqlDodStorVALUTA_ID.AsInteger;
          sqlLomljenCenik.paramByName('DatOd').AsDateTime:=Int(sqlDodStorDATUM.AsDateTime);
          sqlLomljenCenik.paramByName('DatDo').AsDateTime:=sqlDodStorDatumDo.AsDateTime-1;
          sqlLomljenCenik.paramByName('TPId').AsInteger:=1;
          sqlLomljenCenik.Open;

          OK := false;
          while (not sqlLomljenCenik.Eof) AND (not OK) do begin

            OK := ((sqlLomljenCenikCENIK_AI.AsInteger <> sqlDodStorCENIK_AI.AsInteger) OR
                   (sqlLomljenCenikCENA.AsFloat <> sqlDodStorCena.AsFloat)) AND
                  (sqlLomljenCenikCENA.AsFloat <> 0);

            if not OK then
              sqlLomljenCenik.Next;
          end;

        end
        else begin
          sqlLomljenCenik.Close;
          sqlLomljenCenik.SQL.Clear;
          sqlLomljenCenik.SQL.add(StavekC); {KonvertSQL.Prevedi_SQL(StavekC));}
           {sqlLomljenCenik.paramByName('Pog').AsInteger:=Pogodba;
            sqlLomljenCenik.paramByName('Obrat').AsInteger:=Obrat;
            sqlLomljenCenik.paramByName('Vrsta').AsInteger:=Vrsta;
            sqlLomljenCenik.paramByName('Stor').AsInteger:=Storitev;
            sqlLomljenCenik.paramByName('Val').AsInteger:=sqlDodStorVALUTA_ID.AsInteger;
            sqlLomljenCenik.paramByName('Dat_Od').AsDateTime:=sqlDodStorDATUM.AsDateTime;
            sqlLomljenCenik.paramByName('Dat_Do').AsDateTime:=sqlDodStorDatumDo.AsDateTime;}
          sqlLomljenCenik.Open;

          OK := false;
          while (not sqlLomljenCenik.Eof) AND (not OK) do begin

            OK := (sqlLomljenCenikCENIK_AI.AsInteger <> sqlDodStorCENIK_AI.AsInteger) AND
                  (sqlLomljenCenikCENA.AsFloat <> sqlDodStorCena.AsFloat) AND
                  (sqlLomljenCenikCENA.AsFloat <> 0);

            if not OK then
              sqlLomljenCenik.Next;
          end;
        end;

        Result := OK;
      end;
    end;
  end;

  procedure ObdelajStoritevLomljenegaCenika;
  var
    i : integer;
    Cena,Cena_Daj : Double;
  begin
    sqlLomljenCenik.First;

    while not sqlLomljenCenik.Eof do begin

      cdsStor_osnova.insert;
      for i:=0 to cdsStor_osnova.fieldcount-1 do
        cdsStor_osnova.fields[i] := sqlDodStor.fields[i];

      cdsStor_osnovaCENIK_AI.AsInteger := sqlLomljenCenikCENIK_AI.AsInteger;

      if (cdsStor_osnovaVRSTA_STORITVE.AsInteger = Bivanje) AND
         (cdsStor_osnovaPOPUST_ODS.AsFloat <> 0)  then begin
        Cena_Daj := OsnovnaCenaDajatevIzBivanja(cdsStor_osnovaCENIK_AI.AsInteger,cdsStor_osnovaVALUTA_ID.AsInteger);

        Cena := sqlLomljenCenikCENA.AsFloat -((sqlLomljenCenikCENA.AsFloat-Cena_Daj)*cdsStor_osnovaPOPUST_ODS.AsFloat/100);

        if cdsStor_osnovaVALUTA_ID.AsInteger = VodilnaValuta_prm then
          cdsStor_osnovaCENA_SIT.AsFloat := Cena
        else
          cdsStor_osnovaCENA_VLT.AsFloat := Cena;
      end
      else begin
        if cdsStor_osnovaVALUTA_ID.AsInteger = VodilnaValuta_prm then
          cdsStor_osnovaCENA_SIT.AsFloat := sqlLomljenCenikCENA.AsFloat
        else
          cdsStor_osnovaCENA_VLT.AsFloat := sqlLomljenCenikCENA.AsFloat;
      end;

      cdsStor_osnovaDATUM.AsDateTime := sqlLomljenCenikDAT_VELJ_OD.AsDateTime;
      cdsStor_osnovaKONEC.AsDateTime := sqlLomljenCenikDAT_VELJ_DO.AsDateTime;

      cdsStor_osnova.post;

      sqlLomljenCenik.Next;
    end;
  end;

//  SaveVRSTA, SaveSTORITEV, SavePOGODBA_ID, SaveNAC_OBR, SaveOBLIKA, SaveRECEPTOR_ID, SaveRACUN_ID, SaveRACUN_ZAP : Integer;
//  SaveCena : Double;
//  SaveAktivna : String;

  procedure InitSave;
  begin
    SaveVRSTA       := 0;
    SaveSTORITEV    := 0;
    SavePOGODBA_ID  := 0;
    SaveCena        := 0;
    SaveAktivna     := '';
    SaveOBRACUN     := '';
    SaveOBROKI      := '';
    SaveOPOMBA      := '';
    SaveOBLIKA      := '';
    SaveOBRAT       := '';
    SaveRACUN_ID    := 0;
    SaveRACUN_ZAP   := 0;
    SavePRIJAVA_ID  := 0;
    SaveRECEPTOR_ID := 0;
  end;

  procedure UpdateSave;
  begin
    SaveVRSTA         := sqlDodStorVRSTA_STORITVE.AsInteger;
    SaveSTORITEV      := sqlDodStorSTORITEV.AsInteger;
    SavePOGODBA_ID    := sqlDodStorPOGODBA_ID.AsInteger;
    SaveCena          := sqlDodStorCENA.AsFloat;
    SaveAktivna       := sqlDodStorAktivna.AsString;

    SaveOBROKI        := sqlDodStorOBROKI.AsString;

    SaveOPOMBA        := sqlDodStorOPOMBA.AsString;

    SaveOBRACUN       := sqlDodStorOBRACUN.AsString;
    SaveOBLIKA        := sqlDodStorOBLIKA.AsString;

    SaveOBRAT         := sqlDodStorOBRAT.AsString;

    SaveRACUN_ID      := sqlDodStorRACUN_ID_PLACILO.AsInteger;
    SaveRACUN_ZAP     := sqlDodStorRACUN_ZAP_PLACILO.AsInteger;

    SavePRIJAVA_ID    := sqlDodStorPRIJAVA_ID.AsInteger;
    SaveRECEPTOR_ID   := sqlDodStorRECEPTOR_ID.AsInteger;
  end;

  function JeSprememba : boolean;
  begin
    if SaveAktivna<>'A' then
      SaveAktivna       := sqlDodStorAktivna.AsString;

//    if (sqlDodStorVRSTA_STORITVE.AsInteger=5) AND (sqlDodStorOBLIKA_STORITVE.AsInteger=1) then
    if (sqlDodStorVRSTA_STORITVE.AsInteger>=5) then
      Result := true

    else
      Result :=  cbPoDnevih.Checked OR
        (SaveVRSTA         <> sqlDodStorVRSTA_STORITVE.AsInteger) OR
        (SaveSTORITEV      <> sqlDodStorSTORITEV.AsInteger) OR
        (SavePOGODBA_ID    <> sqlDodStorPOGODBA_ID.AsInteger) OR
        (ABS(SaveCena - sqlDodStorCENA.AsFloat) > 0.01) OR
//        (SaveCena          <> sqlDodStorCENA.AsFloat) OR
//        (SaveAktivna       <> sqlDodStorAktivna.AsString) OR

        (SaveOBROKI        <> sqlDodStorOBROKI.AsString) OR

        (SaveOPOMBA        <> sqlDodStorOPOMBA.AsString) OR

        (SaveOBRACUN       <> sqlDodStorOBRACUN.AsString) OR
        (SaveOBLIKA        <> sqlDodStorOBLIKA.AsString) OR

        (SaveOBRAT         <> sqlDodStorOBRAT.AsString) OR
        (SaveRACUN_ID      <> sqlDodStorRACUN_ID_PLACILO.AsInteger) OR
        (SaveRACUN_ZAP     <> sqlDodStorRACUN_ZAP_PLACILO.AsInteger) OR

        (SavePRIJAVA_ID    <> sqlDodStorPRIJAVA_ID.AsInteger) OR

        (SaveRECEPTOR_ID   <> sqlDodStorRECEPTOR_ID.AsInteger);
  end;

begin
  if DnevneCene_prm then
    StavekOsn :=
      'select P.VRSTA_STORITVE, P.STORITEV, P.NAZIV,'+#13+
      '       P.PRIJAVLJEN, P.KOLIKO,'+#13+
      '       P.CENA_SIT,P.CENA_VLT,P.VALUTA_ID,P.OZNAKA,'+#13+
      '       P.DATUM, P.VRSTA,'+#13+
      '       cast(P.OBRACUN as varchar(14)) as OBRACUN,'+#13+
      '       cast(P.OBLIKA as varchar(10)) as OBLIKA,'+#13+
      '       P.NAC_OBR,P.OBLIKA_STORITVE,P.KONEC,'+#13+
      '       P.PREMESTITEV_ID, P.PRIJAVA_ID, P.CENIK_AI, P.POPUST_ODS,'+#13+
      '       P.OSEBA_ID,P.RECEPTOR_ID,P.POGODBA_ID,P.STATUS , P.IZPIS_DANE,'+#13+
      '       P.DAT_PLACILO,P.RACUN_ID_PLACILO,P.RACUN_ZAP_PLACILO, P.PLACANO_DO,'+#13+
      '       P.OBRAT, P.NAZIV_OSEBJE, P_FIX_C as FIKSNA_CENA, P.OBROKI, P.OPOMBA '+#13+
      ' from ('+#13+
              'select PREMESTITEV.VRSTA_STORITVE, PREMESTITEV.STORITEV_ID STORITEV, STORITEV.NAZIV NAZIV,'+#13+
                     'PREMESTITEV.PRIJAVLJEN, PREMESTITEV.KOLICINA KOLIKO, '+#13+
                     'PREMESTITEV.CENA_SIT,PREMESTITEV.CENA_VLT,PREMESTITEV.VALUTA_ID,VALUTA.OZNAKA,'+#13+
                     'PREMESTITEV.DAT_ZAC DATUM, VRSTA_STORITVE.NAZIV VRSTA,'+#13+
                     'CASE PREMESTITEV.NAC_OBR_STORITEV WHEN 0 THEN '''+Hotelski_rac_str+''' WHEN 1 THEN '''+Prosti_rac_str+''' ELSE ''---'' END OBRACUN, '+#13+
                     'CASE coalesce(PREMESTITEV.OBLIKA_STORITVE,0) WHEN 0 THEN '''+Stor_kolic_str+''' WHEN 1 THEN '''+Stor_traja_str+''' ELSE ''---'' END OBLIKA, '+#13+
                     'PREMESTITEV.NAC_OBR_STORITEV NAC_OBR,PREMESTITEV.OBLIKA_STORITVE,PREMESTITEV.DAT_KON KONEC, '+#13+
                     'PREMESTITEV.PREMESTITEV_ID, PREMESTITEV.PRIJAVA_ID, PREMESTITEV.CENIK_AI, PREMESTITEV.POPUST_ODS, '+#13+
                     'PREMESTITEV.OSEBA_ID,PREMESTITEV.RECEPTOR_ID,PREMESTITEV.POGODBA_ID,PREMESTITEV.STATUS, PREMESTITEV.IZPIS_DANE,'+#13+
                     'PREMESTITEV.DAT_PLACILO,PREMESTITEV.RACUN_ID_PLACILO,PREMESTITEV.RACUN_ZAP_PLACILO, R.PLACANO_DO, '+#13+    //  RACUNI.DATUM_DO as PLACANO_DO, '+#13+
                     'STR_MESTO.NAZIV OBRAT, OSEBJE.NAZIV NAZIV_OSEBJE, PREMESTITEV.OBROKI, PREMESTITEV.OPOMBA '+#13+
              'from PREMESTITEV '+#13+
                            'INNER JOIN VALUTA on PREMESTITEV.VALUTA_ID = VALUTA.VALUTA_ID '+#13+
                            'LEFT OUTER JOIN VRSTA_STORITVE ON PREMESTITEV.VRSTA_STORITVE=VRSTA_STORITVE.VRSTA_STORITVE '+#13+
                            'LEFT OUTER JOIN STORITEV ON (PREMESTITEV.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE AND PREMESTITEV.STORITEV_ID=STORITEV.STORITEV_ID) '+#13+
                            'LEFT OUTER JOIN STR_MESTO ON PREMESTITEV.OSEBA_ID=STR_MESTO.STR_MESTO_ID '+#13+
                            'LEFT OUTER JOIN OSEBJE ON PREMESTITEV.RECEPTOR_ID=OSEBJE.OSEBA_ID '+#13+
//                            'LEFT OUTER JOIN RACUNI ON PREMESTITEV.RACUN_ID_PLACILO=RACUNI.RACUN_ID and PREMESTITEV.RACUN_ZAP_PLACILO=RACUNI.RACUN_ZAP '+#13+
                            'LEFT OUTER JOIN (select RACUN_ID, max(DATUM_DO) as PLACANO_DO from RACUNI where STATUS not in (0,3) group by RACUN_ID) R ON PREMESTITEV.RACUN_ID_PLACILO=R.RACUN_ID '+#13+
             ' ) P'+#13

  else if MsSQL then
    StavekOsn :=
      'select P.VRSTA_STORITVE, P.STORITEV, P.NAZIV,'+#13+
      '       P.PRIJAVLJEN, P.KOLIKO,'+#13+
      '       P.CENA_SIT,P.CENA_VLT,P.VALUTA_ID,P.OZNAKA,'+#13+
      '       P.DATUM, P.VRSTA,'+#13+
      '       P.OBRACUN,'+#13+
      '       P.OBLIKA,'+#13+
      '       P.NAC_OBR,P.OBLIKA_STORITVE,P.KONEC,'+#13+
      '       P.PREMESTITEV_ID, P.PRIJAVA_ID, P.CENIK_AI, P.POPUST_ODS,'+#13+
      '       P.OSEBA_ID,P.RECEPTOR_ID,P.POGODBA_ID,P.STATUS , P.IZPIS_DANE,'+#13+
      '       P.DAT_PLACILO,P.RACUN_ID_PLACILO,P.RACUN_ZAP_PLACILO,'+#13+
      '       P.OBRAT, P.NAZIV_OSEBJE, P_FIX_C as FIKSNA_CENA, P.OBROKI, P.OPOMBA '+#13+
      ' from ('+#13+
              'select PREMESTITEV.VRSTA_STORITVE, PREMESTITEV.STORITEV_ID STORITEV, STORITEV.NAZIV NAZIV,'+#13+
                     'PREMESTITEV.PRIJAVLJEN, PREMESTITEV.KOLICINA KOLIKO, '+#13+
                     'PREMESTITEV.CENA_SIT,PREMESTITEV.CENA_VLT,PREMESTITEV.VALUTA_ID,VALUTA.OZNAKA,'+#13+
                     'PREMESTITEV.DAT_ZAC DATUM, VRSTA_STORITVE.NAZIV VRSTA,'+#13+
                     'CASE PREMESTITEV.NAC_OBR_STORITEV WHEN ''0'' THEN '''+Hotelski_rac_str+''' WHEN ''1'' THEN '''+Prosti_rac_str+''' ELSE ''---'' END OBRACUN, '+#13+
                     'CASE ISNULL(PREMESTITEV.OBLIKA_STORITVE,0) WHEN 0 THEN '''+Stor_kolic_str+''' WHEN 1 THEN '''+Stor_traja_str+''' ELSE ''---'' END OBLIKA, '+#13+
                     'PREMESTITEV.NAC_OBR_STORITEV NAC_OBR,PREMESTITEV.OBLIKA_STORITVE,PREMESTITEV.DAT_KON KONEC, '+#13+
                     'PREMESTITEV.PREMESTITEV_ID, PREMESTITEV.PRIJAVA_ID, PREMESTITEV.CENIK_AI, PREMESTITEV.POPUST_ODS, '+#13+
                     'PREMESTITEV.OSEBA_ID,PREMESTITEV.RECEPTOR_ID,PREMESTITEV.POGODBA_ID,PREMESTITEV.STATUS, PREMESTITEV.IZPIS_DANE,'+#13+
                     'PREMESTITEV.DAT_PLACILO,PREMESTITEV.RACUN_ID_PLACILO,PREMESTITEV.RACUN_ZAP_PLACILO, '+#13+
                     'STR_MESTO.NAZIV OBRAT, OSEBJE.NAZIV NAZIV_OSEBJE, PREMESTITEV.OBROKI, PREMESTITEV.OPOMBA '+#13+
              'from VALUTA, PREMESTITEV '+#13+
                            'LEFT OUTER JOIN VRSTA_STORITVE ON PREMESTITEV.VRSTA_STORITVE=VRSTA_STORITVE.VRSTA_STORITVE '+#13+
                            'LEFT OUTER JOIN STORITEV ON (PREMESTITEV.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE AND PREMESTITEV.STORITEV_ID=STORITEV.STORITEV_ID) '+#13+
                            'LEFT OUTER JOIN STR_MESTO ON PREMESTITEV.OSEBA_ID=STR_MESTO.STR_MESTO_ID '+#13+
                            'LEFT OUTER JOIN OSEBJE ON PREMESTITEV.RECEPTOR_ID=OSEBJE.OSEBA_ID '+#13+
              'where PREMESTITEV.VALUTA_ID = VALUTA.VALUTA_ID'+#13+
             ' ) P'+#13
  else
    StavekOsn :=
      'select P.VRSTA_STORITVE, P.STORITEV, P.NAZIV,'+#13+
      '       P.PRIJAVLJEN, P.KOLIKO,'+#13+
      '       P.CENA_SIT,P.CENA_VLT,P.VALUTA_ID,P.OZNAKA,'+#13+
      '       P.DATUM, P.VRSTA,'+#13+
      '       cast(P.OBRACUN as varchar(14)) as OBRACUN,'+#13+
      '       cast(P.OBLIKA as varchar(10)) as OBLIKA,'+#13+
//      '       P.OBRACUN,'+#13+
//      '       P.OBLIKA,'+#13+
      '       P.NAC_OBR,P.OBLIKA_STORITVE,P.KONEC,'+#13+
      '       P.PREMESTITEV_ID, P.PRIJAVA_ID, P.CENIK_AI, P.POPUST_ODS,'+#13+
      '       P.OSEBA_ID,P.RECEPTOR_ID,P.POGODBA_ID,P.STATUS , P.IZPIS_DANE,'+#13+
      '       P.DAT_PLACILO,P.RACUN_ID_PLACILO,P.RACUN_ZAP_PLACILO,'+#13+
      '       P.OBRAT, P.NAZIV_OSEBJE, P_FIX_C as FIKSNA_CENA, P.OBROKI, P.OPOMBA '+#13+
      ' from ('+#13+
              'select PREMESTITEV.VRSTA_STORITVE, PREMESTITEV.STORITEV_ID STORITEV, STORITEV.NAZIV NAZIV,'+#13+
              'PREMESTITEV.PRIJAVLJEN, PREMESTITEV.KOLICINA KOLIKO, '+#13+
              'PREMESTITEV.CENA_SIT,PREMESTITEV.CENA_VLT,PREMESTITEV.VALUTA_ID,VALUTA.OZNAKA,'+#13+
              'PREMESTITEV.DAT_ZAC DATUM, VRSTA_STORITVE.NAZIV VRSTA,'+#13+
              'decode(PREMESTITEV.NAC_OBR_STORITEV,''0'','''+Hotelski_rac_str+''',''1'','''+Prosti_rac_str+''',''---'') OBRACUN, '+#13+
              'decode(nvl(PREMESTITEV.OBLIKA_STORITVE,0),0,'''+Stor_kolic_str+''',1,'''+Stor_traja_str+''',''---'') OBLIKA, '+#13+
              'PREMESTITEV.NAC_OBR_STORITEV NAC_OBR,PREMESTITEV.OBLIKA_STORITVE,PREMESTITEV.DAT_KON KONEC, '+#13+
              'PREMESTITEV.PREMESTITEV_ID, PREMESTITEV.PRIJAVA_ID, PREMESTITEV.CENIK_AI, PREMESTITEV.POPUST_ODS, '+#13+
              'PREMESTITEV.OSEBA_ID,PREMESTITEV.RECEPTOR_ID,PREMESTITEV.POGODBA_ID,PREMESTITEV.STATUS, PREMESTITEV.IZPIS_DANE,'+#13+
              'PREMESTITEV.DAT_PLACILO,PREMESTITEV.RACUN_ID_PLACILO,PREMESTITEV.RACUN_ZAP_PLACILO, '+#13+
              'STR_MESTO.NAZIV OBRAT, OSEBJE.NAZIV NAZIV_OSEBJE, PREMESTITEV.OBROKI, PREMESTITEV.OPOMBA '+#13+
              'from PREMESTITEV, VALUTA, VRSTA_STORITVE, STORITEV, STR_MESTO, OSEBJE '+#13+
              'where PREMESTITEV.VALUTA_ID = VALUTA.VALUTA_ID'+#13+
              ' and PREMESTITEV.VRSTA_STORITVE=VRSTA_STORITVE.VRSTA_STORITVE(+)'+#13+
              ' and PREMESTITEV.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE(+)'+#13+
              ' and PREMESTITEV.STORITEV_ID=STORITEV.STORITEV_ID(+)'+#13+
              ' and PREMESTITEV.OSEBA_ID=STR_MESTO.STR_MESTO_ID(+)'+#13+
              ' and PREMESTITEV.RECEPTOR_ID=OSEBJE.OSEBA_ID(+)'+#13+
              ' and PREMESTITEV.IZPIS_DANE<>1'+#13+
            ' union '+#13+
              'select PREMESTITEV.VRSTA_STORITVE, PREMESTITEV.STORITEV_ID STORITEV, STORITEV.NAZIV NAZIV,'+#13+
              'PREMESTITEV.PRIJAVLJEN, sum(PREMESTITEV.KOLICINA) KOLIKO, '+#13+
              'PREMESTITEV.CENA_SIT,PREMESTITEV.CENA_VLT,PREMESTITEV.VALUTA_ID,VALUTA.OZNAKA,'+#13+
              'min(PREMESTITEV.DAT_ZAC) DATUM, VRSTA_STORITVE.NAZIV VRSTA,'+#13+
              'decode(PREMESTITEV.NAC_OBR_STORITEV,''0'','''+Hotelski_rac_str+''',''1'','''+Prosti_rac_str+''',''---'') OBRACUN, '+#13+
              'decode(nvl(PREMESTITEV.OBLIKA_STORITVE,0),0,'''+Stor_kolic_str+''',1,'''+Stor_traja_str+''',''---'') OBLIKA, '+#13+
              'PREMESTITEV.NAC_OBR_STORITEV NAC_OBR,PREMESTITEV.OBLIKA_STORITVE,max(PREMESTITEV.DAT_ZAC) KONEC, '+#13+
              'min(PREMESTITEV.PREMESTITEV_ID) PREMESTITEV_ID, PREMESTITEV.PRIJAVA_ID, PREMESTITEV.CENIK_AI, PREMESTITEV.POPUST_ODS, '+#13+
              'PREMESTITEV.OSEBA_ID,PREMESTITEV.RECEPTOR_ID,PREMESTITEV.POGODBA_ID,PREMESTITEV.STATUS, PREMESTITEV.IZPIS_DANE,'+#13+
              'PREMESTITEV.DAT_PLACILO,PREMESTITEV.RACUN_ID_PLACILO,PREMESTITEV.RACUN_ZAP_PLACILO, '+#13+
              'STR_MESTO.NAZIV OBRAT, OSEBJE.NAZIV NAZIV_OSEBJE, PREMESTITEV.OBROKI, PREMESTITEV.OPOMBA '+#13+
              'from PREMESTITEV, VALUTA, VRSTA_STORITVE, STORITEV, STR_MESTO, OSEBJE '+#13+
              'where PREMESTITEV.VALUTA_ID = VALUTA.VALUTA_ID'+#13+
              ' and PREMESTITEV.VRSTA_STORITVE=VRSTA_STORITVE.VRSTA_STORITVE(+)'+#13+
              ' and PREMESTITEV.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE(+)'+#13+
              ' and PREMESTITEV.STORITEV_ID=STORITEV.STORITEV_ID(+)'+#13+
              ' and PREMESTITEV.OSEBA_ID=STR_MESTO.STR_MESTO_ID(+)'+#13+
              ' and PREMESTITEV.RECEPTOR_ID=OSEBJE.OSEBA_ID(+)'+#13+
              ' and PREMESTITEV.IZPIS_DANE=1'+#13+
              ' group by PREMESTITEV.VRSTA_STORITVE, PREMESTITEV.STORITEV_ID, STORITEV.NAZIV,'+#13+
              '       PREMESTITEV.PRIJAVLJEN,'+#13+
              '       PREMESTITEV.CENA_SIT,PREMESTITEV.CENA_VLT,PREMESTITEV.VALUTA_ID,VALUTA.OZNAKA,'+#13+
              '       VRSTA_STORITVE.NAZIV,'+#13+
              '       decode(PREMESTITEV.NAC_OBR_STORITEV,''0'','''+Hotelski_rac_str+''',''1'','''+Prosti_rac_str+''',''---''), '+#13+
              '       decode(nvl(PREMESTITEV.OBLIKA_STORITVE,0),0,'''+Stor_kolic_str+''',1,'''+Stor_traja_str+''',''---''), '+#13+
              '       PREMESTITEV.NAC_OBR_STORITEV,PREMESTITEV.OBLIKA_STORITVE,'+#13+
              '       PREMESTITEV.PRIJAVA_ID, PREMESTITEV.CENIK_AI, PREMESTITEV.POPUST_ODS,'+#13+
              '       PREMESTITEV.OSEBA_ID,PREMESTITEV.RECEPTOR_ID,PREMESTITEV.POGODBA_ID,PREMESTITEV.STATUS , PREMESTITEV.IZPIS_DANE,'+#13+
              '       PREMESTITEV.DAT_PLACILO,PREMESTITEV.RACUN_ID_PLACILO,PREMESTITEV.RACUN_ZAP_PLACILO,'+#13+
              '      STR_MESTO.NAZIV, OSEBJE.NAZIV, PREMESTITEV.OBROKI'+#13+
             ' ) P'+#13;


  Stavek := '';

  P_Id := sqlGostiPRIJAVA.AsInteger;
  sqlGosti.DisableControls;

  sqlGosti.First;
  NiPrvi := false;
  while not sqlGosti.EOF do begin

    if NiPrvi then
      Stavek := Stavek + ' union all '
    else
      NiPrvi := true;

    StavekTmp := StavekOsn;
    StavekTmp := Replace(StavekTmp, 'P_FIX_C', ''''+sqlGostiFIKSNA_CENA.AsString+'''', False);

    Stavek := Stavek  + StavekTmp + ' where P.PRIJAVA_ID = ' + IntToStr(sqlGostiPRIJAVA.AsInteger);

    if (sqlGostiPRIJ_ODJ.AsString='N') then
      Stavek := Stavek  +  ' and not((P.VRSTA_STORITVE>=4) and (P.RACUN_ID_PLACILO is not null))';


    sqlGosti.Next;
  end;

  if sqlGosti.Locate('PRIJAVA',P_Id,[])
    then grdGosti1_tv.DataController.ChangeRowSelection(grdGosti1_tv.DataController.GetRowIndexByRecordIndex(grdGosti1_tv.Controller.FocusedRow.RecordIndex, False), True);

  sqlGosti.EnableControls;

  if DnevneCene_prm then
    Stavek := Stavek + ' order by PRIJAVA_ID,VRSTA_STORITVE,DATUM,STORITEV,DAT_PLACILO,PREMESTITEV_ID'
  else if MsSQL then
    Stavek := 'select * from ('+ Stavek + ') A order by VRSTA_STORITVE,STORITEV,PREMESTITEV_ID'
  else if Recepcija_prm='HIT' then
    Stavek := Stavek + ' order by VRSTA_STORITVE,STORITEV,DAT_PLACILO,DATUM,PRIJAVA_ID,PREMESTITEV_ID'
  else
    Stavek := Stavek + ' order by VRSTA_STORITVE,DATUM,STORITEV,PRIJAVA_ID,PREMESTITEV_ID';




(*
            'select PREMESTITEV.VRSTA_STORITVE, PREMESTITEV.STORITEV_ID STORITEV, STORITEV.NAZIV NAZIV,'+#13+
            'PREMESTITEV.PRIJAVLJEN, PREMESTITEV.KOLICINA KOLIKO, '+#13+
            'PREMESTITEV.CENA_SIT,PREMESTITEV.CENA_VLT,PREMESTITEV.VALUTA_ID,VALUTA.OZNAKA,'+#13+
            'PREMESTITEV.DAT_ZAC DATUM, VRSTA_STORITVE.NAZIV VRSTA,'+#13+
            'decode(PREMESTITEV.NAC_OBR_STORITEV,''0'',''Hotelski raèun'',''1'','''+Prosti_rac_str+''',''---'') OBRACUN, '+#13+
            'decode(nvl(PREMESTITEV.OBLIKA_STORITVE,0),0,'''+Stor_kolic_str+''',1,'''+Stor_traja_str+''',''---'') OBLIKA, '+#13+
            'PREMESTITEV.NAC_OBR_STORITEV NAC_OBR,PREMESTITEV.OBLIKA_STORITVE,PREMESTITEV.DAT_KON KONEC, '+#13+
            'PREMESTITEV.PREMESTITEV_ID, PREMESTITEV.PRIJAVA_ID, PREMESTITEV.CENIK_AI, PREMESTITEV.POPUST_ODS, '+#13+
            'PREMESTITEV.OSEBA_ID,PREMESTITEV.POGODBA_ID,PREMESTITEV.STATUS, PREMESTITEV.IZPIS_DANE,'+#13+
            'PREMESTITEV.DAT_PLACILO,PREMESTITEV.RACUN_ID_PLACILO,PREMESTITEV.RACUN_ZAP_PLACILO, '+#13+
            'STR_MESTO.NAZIV OBRAT, OSEBJE.NAZIV NAZIV_OSEBJE '+#13+
            'from PREMESTITEV, VALUTA, VRSTA_STORITVE, STORITEV, STR_MESTO, OSEBJE '+#13+
            'where PREMESTITEV.VALUTA_ID = VALUTA.VALUTA_ID'+#13+
            ' and PREMESTITEV.VRSTA_STORITVE=VRSTA_STORITVE.VRSTA_STORITVE(+)'+#13+
            ' and PREMESTITEV.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE(+)'+#13+
            ' and PREMESTITEV.STORITEV_ID=STORITEV.STORITEV_ID(+)'+#13+
            ' and PREMESTITEV.OSEBA_ID=STR_MESTO.STR_MESTO_ID(+)'+#13+
            ' and PREMESTITEV.RECEPTOR_ID=OSEBJE.OSEBA_ID(+)'+#13;


  Stavek := '';

  P_Id := sqlGostiPRIJAVA.AsInteger;
  sqlGosti.DisableControls;

  sqlGosti.First;
  NiPrvi := false;
  while not sqlGosti.EOF do begin

    if NiPrvi then
      Stavek := Stavek + ' union all '
    else
      NiPrvi := true;

    Stavek := Stavek  + StavekOsn + ' and PREMESTITEV.PRIJAVA_ID = ' + IntToStr(sqlGostiPRIJAVA.AsInteger);

    if (sqlGostiPRIJ_ODJ.AsString='N') then
      Stavek := Stavek  +  ' and not((PREMESTITEV.VRSTA_STORITVE>=4) and (PREMESTITEV.RACUN_ID_PLACILO is not null))';


    sqlGosti.Next;
  end;

  sqlGosti.EnableControls;
  sqlGosti.Locate('PRIJAVA',P_Id,[]);

  if MsSQL then
    Stavek := 'select * from ('+ Stavek + ') A order by VRSTA_STORITVE,STORITEV,PREMESTITEV_ID'
  else
    Stavek := Stavek + ' order by VRSTA_STORITVE,DATUM,STORITEV,PRIJAVA_ID,PREMESTITEV_ID';

*)

(*{  if cbHotel.Checked AND (not cbDodatne.Checked) then
    Stavek := Stavek + ' and PREMESTITEV.VRSTA_STORITVE<=4'+#13
  else if (not cbHotel.Checked) AND cbDodatne.Checked then
    Stavek := Stavek + ' and PREMESTITEV.VRSTA_STORITVE>4'+#13;

  if cbHotRac.Checked AND (not cbProstRac.Checked) then
    Stavek := Stavek + ' and PREMESTITEV.NAC_OBR_STORITEV=0'+#13
  else if (not cbHotRac.Checked) AND cbProstRac.Checked then
    Stavek := Stavek + ' and PREMESTITEV.NAC_OBR_STORITEV=1'+#13;  }


  Stavek := Stavek + ' and PREMESTITEV.PRIJAVA_ID in (';
 { if cbVsiGosti.Checked then begin}

    P_Id := sqlGostiPRIJAVA.AsInteger;
    sqlGosti.DisableControls;

    sqlGosti.First;
    NiPrvi := false;
    while not sqlGosti.EOF do begin

      if NiPrvi then
        Stavek := Stavek + ','
      else
        NiPrvi := true;

      Stavek := Stavek + IntToStr(sqlGostiPRIJAVA.AsInteger);

      sqlGosti.Next;
    end;

    sqlGosti.EnableControls;
    sqlGosti.Locate('PRIJAVA',P_Id,[]);
 { end

  else begin
    Stavek := Stavek + IntToStr(sqlGostiPRIJAVA.AsInteger);
  end;  }

  Stavek := Stavek + ') order by PREMESTITEV.VRSTA_STORITVE,PREMESTITEV.STORITEV_ID,PREMESTITEV.PREMESTITEV_ID';
  *)

  sqldodstor.SQL.Clear;
  sqldodstor.SQL.add(KonvertSQL.Prevedi_SQL(Stavek));
  sqldodstor.open;

  cdsStor_osnova.Close;
  {cdsStor_osnova.FieldDefs:=sqlDodStor.FieldDefs;}
  cdsStor_osnova.CreateDataSet;

  sqlDodStor.First;
  try
    AutoCalc := false;
    NiPrvi := false;
    InitSave;

    if not sqlDodStor.EOF then begin
      while not sqlDodStor.EOF do begin
        if (sqlDodStorKOLICINA.AsInteger <> 0) OR (sqlDodStorSTATUS.AsString = 'A') then begin

          if DnevneCene_prm then begin

            if JeSprememba then begin
              UpdateSave;

              if (sqlDodStorVRSTA_STORITVE.AsInteger>=5) AND (sqlDodStorOBLIKA_STORITVE.AsInteger=1) AND
                 (sqlDodStorRACUN_ID_PLACILO.AsInteger<>0) AND (sqlDodStorRACUN_ZAP_PLACILO.AsInteger<>0) AND
                 (sqlDodStorKONEC.AsDateTime > sqlDodStorPLACANO_DO.AsDateTime) then begin

                cdsStor_osnova.insert;
                for i:=0 to cdsStor_osnova.fieldcount-1 do
                  cdsStor_osnova.fields[i] := sqlDodStor.fields[i];
                cdsStor_osnovaKONEC.AsDateTime := sqlDodStorPLACANO_DO.AsDateTime;
                cdsStor_osnova.post;

                cdsStor_osnova.insert;
                for i:=0 to cdsStor_osnova.fieldcount-1 do
                  cdsStor_osnova.fields[i] := sqlDodStor.fields[i];
                cdsStor_osnovaDATUM.AsDateTime := sqlDodStorPLACANO_DO.AsDateTime;
                cdsStor_osnova['RACUN_ID_PLACILO'] := 0;
                cdsStor_osnova['RACUN_ZAP_PLACILO'] := 0;
                cdsStor_osnova['DAT_PLACILO'] := null;
                cdsStor_osnova.post;

              end
              else begin
                cdsStor_osnova.insert;
                for i:=0 to cdsStor_osnova.fieldcount-1 do
                  cdsStor_osnova.fields[i] := sqlDodStor.fields[i];

                cdsStor_osnova.post;
              end;
            end
            else begin

              cdsStor_osnova.Edit;
              cdsStor_osnovaSTATUS.AsString := SaveAktivna;
              cdsStor_osnovaAktivna.AsString := SaveAktivna;
              cdsStor_osnovaKOLIKO.AsFloat := cdsStor_osnovaKOLIKO.AsFloat + sqlDodStorKOLIKO.AsFloat;
              cdsStor_osnovaKONEC.AsDateTime := sqlDodStorKONEC.AsDateTime;
              cdsStor_osnova.post;

            end;
          end


          else if LomiCenik_prm AND (sqlDodStorFIKSNA_CENA.AsString<>'D') AND CenikJeLomljen then
            ObdelajStoritevLomljenegaCenika

          else begin
            cdsStor_osnova.insert;
            for i:=0 to cdsStor_osnova.fieldcount-1 do
              cdsStor_osnova.fields[i] := sqlDodStor.fields[i];

            cdsStor_osnova.post;
          end;
        end;

        sqlDodStor.Next;
      end;

      AutoCalc := true;
      {cdsStor_osnova.Edit;
      cdsStor_osnova.post;}
    end
    else
      AutoCalc := true;
  except
  end;

  PostaviPrikazStoritve;

  PostaviSaldo;
end;

procedure TfrmPodatkiSobe.PostaviPrikazStoritve;
var
  i : LongInt;
  Vpis,OK : boolean;
begin
  cdsStor_prikaz.Close;
  {cdsStor_prikaz.FieldDefs:=cdsStor_osnova.FieldDefs;}
  cdsStor_prikaz.CreateDataSet;
  cdsStor_prikaz.DisableControls;
  cdsStor_osnova.First;
  try
    AutoCalc := false;
    Vpis := false;

    while not cdsStor_osnova.EOF do begin

      OK := true;

      if cbHotel.Checked AND (not cbDodatne.Checked) then
        OK := cdsStor_osnovaVRSTA_STORITVE.AsInteger <= 4
      else if (not cbHotel.Checked) AND cbDodatne.Checked then
        OK := cdsStor_osnovaVRSTA_STORITVE.AsInteger > 4;

      if OK then begin
        if cbHotRac.Checked AND (not cbProstRac.Checked) then
          OK := cdsStor_osnovaNAC_OBR.AsInteger = 0
        else if (not cbHotRac.Checked) AND cbProstRac.Checked then
          OK := cdsStor_osnovaNAC_OBR.AsInteger = 1;
      end;

      if OK then begin
        if not cbPaketne.Checked then
          OK := cdsStor_osnovaIZPIS_DANE.AsInteger = 0;
      end;

      if OK then begin
        if not cbVsiGosti.Checked then
          OK := cdsStor_osnovaPRIJAVA_ID.AsInteger = sqlGostiPRIJAVA.AsInteger;
      end;

      if OK then begin
        Vpis := true;
        cdsStor_prikaz.insert;
        for i:=0 to cdsStor_prikaz.fieldcount-1 do
          cdsStor_prikaz.fields[i] := cdsStor_osnova.fields[i];

        cdsStor_prikaz.post;
      end;

      cdsStor_osnova.Next;
    end;

    if Vpis then begin
      AutoCalc := true;
      cdsStor_prikaz.Edit;
      cdsStor_prikaz.post;
    end
    else
      AutoCalc := true;

  except
  end;

  cdsStor_prikaz.EnableControls;

  if grdStoritve1_tv.DataController.RecordCount > 0 then
  begin
    grdStoritve1_tv.DataController.FocusedRowIndex := 0;
    grdStoritve1_tv.Controller.FocusedRow.Selected := True;
  end
  else btnSpremembeS.Enabled := False;

end;

procedure TfrmPodatkiSobe.PostaviSaldo;
var
  P_Id : LongInt;
  Koristi_H,Koristi_P,KoristiAll_H,KoristiAll_P,
  Placa_H,Placa_P : Double;

  function Tolarska_Cena(Cena_SIT,Cena_VLT : Double; Valuta : LongInt; Datum : TDateTime) : Double;
  begin
    Result := Cena_SIT;

    if (Cena_SIT = 0) AND (Cena_VLT <> 0) then begin
      try
        if EuroAktiven_prm then   { euro - teèajnica }
          Result := Cena_VLT / dmTecaji.VrniTec(Datum,1, Valuta)
        else
          Result := Cena_VLT * dmTecaji.VrniTec(Datum,1, Valuta);
      except
      end;
    end;
  end;

  function PrijavaJeNosilec(Prijava : LongInt) : boolean;
  begin
    sqlRacun.Close;
    sqlRacun.paramByName('Prijava').AsInteger:=Prijava;
    sqlRacun.Open;

    Result := not (sqlRacun.Eof AND sqlRacun.Bof);
  end;

  (*procedure DolociKoriscenoVrednost(Prijava : LongInt);

    function KolicinaStoritve : Double;
    var
      DatumPrijOd,DatumPrijDo,
      DatStorOd,DatStorDo : TDateTime;
    begin
      DatumPrijOd := Int(sqlPrijava['DAT_ZAC']);
      DatumPrijDo := Int(sqlPrijava['DAT_KON']);

      if DatumPrijOd < Date then
        DatStorOd := DatumPrijOd
      else
        DatStorOd := Date;

      if (sqlPrijava['STATUS'] = 'A') AND (sqlPrijava['PRIJAVLJEN'] = 'D') then
        DatStorDo := Date
      else begin
        if DatumPrijDo < Date then
          DatStorDo := DatumPrijDo
        else
          DatStorDo := Date;
      end;

      Result := DatStorDo - DatStorOd;
    end;

    function KolicinaStoritveAll : Double;
    var
      DatumPrijOd,DatumPrijDo,
      DatStorOd,DatStorDo : TDateTime;
    begin
      DatumPrijOd := Int(sqlPrijava['DAT_ZAC']);
      DatumPrijDo := Int(sqlPrijava['DAT_KON']);

      Result := DatumPrijDo - DatumPrijOd;
    end;

    procedure ObdelajHotelskeStoritve;
    var
      Koliko,KolikoAll,Cena : Double;
    begin
      Koliko := KolicinaStoritve;
      KolikoAll := KolicinaStoritveAll;

      Cena := Tolarska_Cena(sqlPrijavaCENA_SIT.AsFloat,
                            sqlPrijavaCENA_VLT.AsFloat,
                            sqlPrijavaVALUTA_ID.AsInteger,
                            Date);

      if Koliko<>0 then begin
        if sqlPrijavaNAC_OBR_STORITEV.AsInteger = 1 then
          Koristi_P := Koristi_P + (Koliko * Cena)
        else
          Koristi_H := Koristi_H + (Koliko * Cena);
      end;

      if KolikoAll<>0 then begin
        if sqlPrijavaNAC_OBR_STORITEV.AsInteger = 1 then
          KoristiAll_P := KoristiAll_P + (KolikoAll * Cena)
        else
          KoristiAll_H := KoristiAll_H + (KolikoAll * Cena);
      end;
    end;

    procedure ObdelajDodatneStoritve;
    var
      Cena : Double;
    begin
      if (sqlPrijavaCENA_SIT.AsFloat = 0) AND (sqlPrijavaCENA_VLT.AsFloat <> 0) then
        Cena := Tolarska_Cena(sqlPrijavaCENA_SIT.AsFloat,
                              sqlPrijavaCENA_VLT.AsFloat,
                              sqlPrijavaVALUTA_ID.AsInteger,
                              Date)
      else
        Cena := sqlPrijavaCENA_SIT.AsFloat;

      if (sqlPrijava['DAT_ZAC'] <= Now) then begin
        if sqlPrijavaNAC_OBR_STORITEV.AsInteger = 1 then
          Koristi_P := Koristi_P + (sqlPrijavaKOLICINA.value * Cena)
        else
          Koristi_H := Koristi_H + (sqlPrijavaKOLICINA.value * Cena);
      end;

      if sqlPrijavaNAC_OBR_STORITEV.AsInteger = 1 then
        KoristiAll_P := KoristiAll_P + (sqlPrijavaKOLICINA.value * Cena)
      else
        KoristiAll_H := KoristiAll_H + (sqlPrijavaKOLICINA.value * Cena);
    end;

  begin
    sqlPrijava.Close;
    sqlPrijava.paramByName('Prijava').AsInteger:=Prijava;
    sqlPrijava.Open;

    while not sqlPrijava.Eof do begin

      if (sqlPrijava['VRSTA_STORITVE'] = Bivanje) OR
         (sqlPrijava['VRSTA_STORITVE'] = Dajatve) then
        ObdelajHotelskeStoritve
      else begin
        if sqlPrijavaOBLIKA_STORITVE.AsInteger = 1 then
          ObdelajHotelskeStoritve
        else
          ObdelajDodatneStoritve;
      end;

      sqlPrijava.Next;
    end;
  end;*)

  procedure DolociPlacanoVrednost(Prijava : LongInt);
  var
    PlacaVred,PopustVred : Double;
  begin
    sqlRacun.First;

    while not sqlRacun.EOF do begin

      {if (tblRacuni['DATUM_RACUNA'] < DatumDo) then begin}

        PlacaVred := (sqlRacunZNESEK_RACUNA.AsFloat -
                      sqlRacunDOLG_RACUNA.AsFloat);
        if PrenosEuro_prm AND (VodilnaValuta_prm=SifraEuro) AND
           (not Je_v_EvroObdobju(sqlRacunOBRAT_ID.AsInteger,sqlRacunDATUM_RACUNA.Value)) then
          PlacaVred := PlacaVred / 239.64;

        PopustVred := (sqlRacunVR_PROC_POPUST_1.AsFloat +
                       sqlRacunZNESEK_POPUST_1.AsFloat +
                       sqlRacunVR_PROC_POPUST_2.AsFloat +
                       sqlRacunZNESEK_POPUST_2.AsFloat +
                       sqlRacunVR_PROC_POPUST_3.AsFloat +
                       sqlRacunZNESEK_POPUST_3.AsFloat +
                       sqlRacunVR_PROC_POPUST_4.AsFloat +
                       sqlRacunZNESEK_POPUST_4.AsFloat);
        if PrenosEuro_prm AND (VodilnaValuta_prm=SifraEuro) AND
           (not Je_v_EvroObdobju(sqlRacunOBRAT_ID.AsInteger,sqlRacunDATUM_RACUNA.Value)) then
          PopustVred := PopustVred / 239.64;

        if sqlRacunHOTEL_PROST.AsInteger = 1 then
          Placa_P := Placa_P + PlacaVred + PopustVred
        else
          Placa_H := Placa_H + PlacaVred + PopustVred;

      {end;}

      sqlRacun.Next;
    end;
    sqlRacun.Close;
  end;

  procedure ObdelajSaldo(Prijava : LongInt);
  begin
    {DolociKoriscenoVrednost(Prijava);}

    if PrijavaJeNosilec(Prijava) then begin
      DolociPlacanoVrednost(Prijava);
    end
  end;

  procedure DolociKoriscenoVrednostStoritev;

    function KolicinaStoritve : Double;
    var
      DatumPrijOd,DatumPrijDo,
      DatStorOd,DatStorDo : TDateTime;
    begin
      DatumPrijOd := Int(cdsStor_osnovaDATUM.AsDateTime);
      DatumPrijDo := Int(cdsStor_osnovaKONEC.AsDateTime);

      if DatumPrijOd < Date then
        DatStorOd := DatumPrijOd
      else
        DatStorOd := Date;

      if (cdsStor_osnovaSTATUS.AsString = 'A') AND (cdsStor_osnovaPRIJAVLJEN.AsString = 'D') then
        DatStorDo := Date
      else begin
        if DatumPrijDo < Date then
          DatStorDo := DatumPrijDo
        else
          DatStorDo := Date;
      end;

      Result := DatStorDo - DatStorOd;
    end;

    function KolicinaStoritveAll : Double;
    var
      DatumPrijOd,DatumPrijDo,
      DatStorOd,DatStorDo : TDateTime;
    begin
      DatumPrijOd := Int(cdsStor_osnovaDATUM.AsDateTime);
      DatumPrijDo := Int(cdsStor_osnovaKONEC.AsDateTime);

      Result := DatumPrijDo - DatumPrijOd;
    end;

    procedure ObdelajHotelskeStoritve;
    var
      Koliko,KolikoAll,Cena : Double;
    begin
      Koliko := KolicinaStoritve;
      KolikoAll := KolicinaStoritveAll;

      Cena := Tolarska_Cena(cdsStor_osnovaCENA_SIT.AsFloat,
                            cdsStor_osnovaCENA_VLT.AsFloat,
                            cdsStor_osnovaVALUTA_ID.AsInteger,
                            Date);

      if Koliko<>0 then begin
        if cdsStor_osnovaNAC_OBR.AsInteger = 1 then
          Koristi_P := Koristi_P + (Koliko * Cena)
        else
          Koristi_H := Koristi_H + (Koliko * Cena);
      end;

      if KolikoAll<>0 then begin
        if cdsStor_osnovaNAC_OBR.AsInteger = 1 then
          KoristiAll_P := KoristiAll_P + (KolikoAll * Cena)
        else
          KoristiAll_H := KoristiAll_H + (KolikoAll * Cena);
      end;
    end;

    procedure ObdelajDodatneStoritve;
    var
      Cena : Double;
    begin
      if (cdsStor_osnovaCENA_SIT.AsFloat = 0) AND (cdsStor_osnovaCENA_VLT.AsFloat <> 0) then
        Cena := Tolarska_Cena(cdsStor_osnovaCENA_SIT.AsFloat,
                              cdsStor_osnovaCENA_VLT.AsFloat,
                              cdsStor_osnovaVALUTA_ID.AsInteger,
                              Date)
      else
        Cena := cdsStor_osnovaCENA_SIT.AsFloat;

      if (cdsStor_osnovaDATUM.AsDateTime <= Now) then begin
        if cdsStor_osnovaNAC_OBR.AsInteger = 1 then
          Koristi_P := Koristi_P + (cdsStor_osnovaKOLIKO.Value * Cena)
        else
          Koristi_H := Koristi_H + (cdsStor_osnovaKOLIKO.Value * Cena);
      end;

      if cdsStor_osnovaNAC_OBR.AsInteger = 1 then
        KoristiAll_P := KoristiAll_P + (cdsStor_osnovaKOLIKO.Value * Cena)
      else
        KoristiAll_H := KoristiAll_H + (cdsStor_osnovaKOLIKO.Value * Cena);
    end;

  begin
    cdsStor_osnova.First;
    while not cdsStor_osnova.EOF do begin

      if cbVsiGosti.Checked OR
         (cdsStor_osnovaPRIJAVA_ID.AsInteger = sqlGostiPRIJAVA.AsInteger) then begin

        if (cdsStor_osnovaVRSTA_STORITVE.AsInteger = Bivanje) OR
           (cdsStor_osnovaVRSTA_STORITVE.AsInteger = Dajatve) then
          ObdelajHotelskeStoritve
        else begin
          if cdsStor_osnovaOBLIKA_STORITVE.AsInteger = 1 then
            ObdelajHotelskeStoritve
          else
            ObdelajDodatneStoritve;
        end;
      end;

      cdsStor_osnova.Next;
    end;
  end;

  procedure ObdelajVR_BB;
  var
    Stavek, Prijave : string;
  begin
    if cbVsiGosti.Checked then begin

      AutoCalcG := false;
      P_Id := sqlGostiPRIJAVA.AsInteger;
      sqlGosti.DisableControls;

      Prijave := '';

      sqlGosti.First;
      while not sqlGosti.EOF do begin

        if Prijave<>'' then
          Prijave := Prijave + ',';
        Prijave := Prijave + IntToStr(sqlGostiPRIJAVA.AsInteger);

        sqlGosti.Next;
      end;

      AutoCalcG := true;
      sqlGosti.Locate('PRIJAVA',P_Id,[]);
      sqlGosti.EnableControls;

//      Inicializacija := false;
      AutoCalcG := true;

    end
    else
      Prijave := IntToStr(sqlGostiPRIJAVA.AsInteger);

    Stavek := sqlVR_BB_osn.SQL.Text;
    sqlVR_BB.SQL.Text := Replace(Stavek, ':Prijave', Prijave, False);

    sqlVR_BB.Close;
    sqlVR_BB.Open;


    if not (sqlVR_BB.Eof and sqlVR_BB.Bof) then begin
      edVR_BB.Text := FormatFloat('###,###,##0.00',sqlVR_BBVR.AsFloat);
      edN_VR_BB.Text := FormatFloat('###,###,##0.00',sqlVR_BBN_VR.AsFloat);
    end
    else begin
      edVR_BB.Text := '';
      edN_VR_BB.Text := '';
    end;

  end;

begin
  Koristi_H := 0;
  Koristi_P := 0;
  KoristiAll_H := 0;
  KoristiAll_P := 0;
  Placa_H := 0;
  Placa_P := 0;
  AutoCalcG := false;

  DolociKoriscenoVrednostStoritev;

  if cbVsiGosti.Checked then begin

    AutoCalcG := false;
    P_Id := sqlGostiPRIJAVA.AsInteger;
    sqlGosti.DisableControls;

    sqlGosti.First;
    while not sqlGosti.EOF do begin

      if (sqlGostiPRIJ_ODJ.AsString='D') then
        ObdelajSaldo(sqlGostiPRIJAVA.AsInteger);

      sqlGosti.Next;
    end;

    Inicializacija := false;
    AutoCalcG := true;

    sqlGosti.Locate('PRIJAVA',P_Id,[]);
    sqlGosti.EnableControls;
  end

  else begin
    if (sqlGostiPRIJ_ODJ.AsString='D') then
      ObdelajSaldo(sqlGostiPRIJAVA.AsInteger);
  end;

  edKoristi_H.Text := FormatFloat('###,###,##0.00',Koristi_H);
  edPlaca_H.Text := FormatFloat('###,###,##0.00',Placa_H);

  edKoristi_P.Text := FormatFloat('###,###,##0.00',Koristi_P);
  edPlaca_P.Text := FormatFloat('###,###,##0.00',Placa_P);

  if (Recepcija_prm='PALACE') OR (Recepcija_prm='BLED_GHT') OR (Recepcija_prm='HIT') OR (Recepcija_prm='DOBRNA') OR (Recepcija_prm='KRKA_ZDR') then begin
    edDolg_H.Text := FormatFloat('###,###,##0.00',KoristiAll_H-Placa_H);
    edDolg_P.Text := FormatFloat('###,###,##0.00',KoristiAll_P-Placa_P);
  end
  else begin
    edDolg_H.Text := FormatFloat('###,###,##0.00',Koristi_H-Placa_H);
    edDolg_P.Text := FormatFloat('###,###,##0.00',Koristi_P-Placa_P);
  end;



  if ({(Recepcija_prm='PALACE') OR} SkrijHR_skup_prm) AND (not cbHotRac.Checked) AND (not JeIndividualni) then begin
    {Panel_H.Visible := false;}
    Label18.Visible := false;
    Label15.Visible := false;
    Label16.Visible := false;
    Label17.Visible := false;
    edKoristi_H.Visible := false;
    edPlaca_H.Visible := false;
    edDolg_H.Visible := false;
  end
  else begin
    {Panel_H.Visible := true;}
    Label18.Visible := true;
    Label15.Visible := true;
    Label16.Visible := true;
    Label17.Visible := true;
    edKoristi_H.Visible := true;
    edPlaca_H.Visible := true;
    edDolg_H.Visible := true;
  end;

  if (Koristi_P=0) AND (Placa_P=0) AND (KoristiAll_P=0) AND edKoristi_H.Visible then begin
    Label19.Visible := false;
    Label21.Visible := false;
    Label22.Visible := false;
    Label23.Visible := false;
    edKoristi_P.Visible := false;
    edPlaca_P.Visible := false;
    edDolg_P.Visible := false;
  end
  else begin
    Label19.Visible := true;
    Label21.Visible := true;
    Label22.Visible := true;
    Label23.Visible := true;
    edKoristi_P.Visible := true;
    edPlaca_P.Visible := true;
    edDolg_P.Visible := true;
  end;

  if TB_prm then
    ObdelajVR_BB;
end;


procedure TfrmPodatkiSobe.grdGosti1_tvSelectionChanged(Sender: TcxCustomGridTableView);
var Nivo_id : Integer;
    Nivo : string;
    Stanje : double;
    BrisiDatum, BrisiStanje : string;
//
//  procedure PrikaziPodatkeRez;
//  begin
//    pnlRez.Visible := sqlGostiREZERVACIJA_ID.AsInteger <> 0;
//
//    if pnlRez.Visible then begin
////Igor 21.02.2013 >> ok
//{      if pnlPZ.Visible then
//        pnlRez.Left := pnlPZ.Left + pnlPZ.Width
//      else
//        pnlRez.Left := pnlPZ.Left;}
//// marjan 22.09.2018
////      if pnlPZ.Visible then begin
////        pnlPZ.Left := 846;
////        pnlRez.Left := 846 + pnlPZ.Width
////      end
////      else
////        pnlRez.Left := 846;
////Igor 21.02.2013 <<
//
//    end;
//
//    if (sqlGostiREZERVACIJA_ID.AsInteger <> 0) AND
//       ((RezID <> sqlGostiREZERVACIJA_ID.AsInteger) OR
//        (DolID <> sqlGostiPOSTAVKA_ID.AsInteger)) then begin
//      RezID := sqlGostiREZERVACIJA_ID.AsInteger;
//      DolID := sqlGostiPOSTAVKA_ID.AsInteger;
//
//      try
////Igor 20.02.2013 >> ok
//        dmSQL.Query(KonvertSQL.Prevedi_SQL(
//            'select REZERV_DOLOCILA.DATUM_ZAC, REZERV_DOLOCILA.DATUM_KON, '+
//                   'TIP_PROSTOR.NAZIV as Tip_prostora, '+
//                   'REZERV_DOLOCILA.KOLIKO_SOB as Sob, '+
//                   'REZERV_DOLOCILA.KOLIKO_OSEB as OSEB, '+
////                   'REZERV_DOLOCILA.KOLIKO_OSEB - '+
////                   '(nvl(REZERV_DOLOCILA.KOLIKO_OTROK,0) + nvl(REZERV_DOLOCILA.KOLIKO_OTROK_1,0) + nvl(REZERV_DOLOCILA.KOLIKO_OTROK_2,0)) as OSEB, '+
//                   'nvl(REZERV_DOLOCILA.KOLIKO_OTROK,0) + nvl(REZERV_DOLOCILA.KOLIKO_OTROK_1,0) + nvl(REZERV_DOLOCILA.KOLIKO_OTROK_2,0) as OTROK, '+
//                   'STORITEV.NAZIV as Storitev '+
//            'from REZERV_DOLOCILA, REZERV_STORITVE, TIP_PROSTOR, STORITEV '+
//            'where REZERV_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) '+
//             ' and REZERV_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID(+) '+
//             ' and nvl(REZERV_STORITVE.VRSTA_STORITVE,3) = 3 '+
//             ' and REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID '+
//             ' and REZERV_DOLOCILA.REZERVACIJA_ID = REZERV_STORITVE.REZERVACIJA_ID(+) '+
//             ' and REZERV_DOLOCILA.DOLOCILO_ID = REZERV_STORITVE.DOLOCILO_ID(+) '+
//             ' and REZERV_DOLOCILA.REZERVACIJA_ID = '+IntToStr(sqlGostiREZERVACIJA_ID.AsInteger)+
//             ' and REZERV_DOLOCILA.DOLOCILO_ID = '+IntToStr(sqlGostiPOSTAVKA_ID.AsInteger)), 'dbRecepc');
////Igor 20.02.2013 <<
//
//        if not dmSQL.Prazno then begin
//          lblRezOdDo.Caption := dmSQL.SQL.FieldByName('DATUM_ZAC').AsString + ' - ' +
//                                dmSQL.SQL.FieldByName('DATUM_KON').AsString;
//          lblRezTP.Caption := dmSQL.SQL.FieldByName('Tip_prostora').AsString;
//          lblRezSob.Caption := dmSQL.SQL.FieldByName('Sob').AsString;
//          lblRezOseb.Caption := dmSQL.SQL.FieldByName('Oseb').AsString;
//          if dmSQL.SQL.FieldByName('Otrok').AsInteger <> 0 then
//            lblRezOseb.Caption := lblRezOseb.Caption + ' (' +dmSQL.SQL.FieldByName('Otrok').AsString+')';
//          lblRezStor.Caption := dmSQL.SQL.FieldByName('Storitev').AsString;
//        end;
//      except
//      end;
//    end;
//  end;

begin
//  edOpomba.Text := sqlGostiOPOMBAPRIJ.AsString;
//
//  pnlPZ.Visible := SAVA_Tocka_prm AND (sqlGostiCRM.AsString <> '') AND (sqlGostiGOST.Value <> 0);
//
//  if pnlPZ.Visible then begin
////    JeCRM_Gost  (sqlGostiGOST.Value, Nivo, Stanje);
//    JeCRM_Gost_1(sqlGostiGOST.Value, Nivo_id, Nivo, Stanje, BrisiDatum, BrisiStanje);
//    lbl_R_vr.Caption := Nivo;
//    lbl_K_vr.Caption := FormatFloat('##,###,##0.00', Stanje);
//    lbl_B_date.Caption := BrisiDatum;
////Igor 21.02.2013 >> ok
//    pnlPZ.Left := 928;
////Igor 21.02.2013 <<
//  end;
//
//  PrikaziPodatkeRez;
//
//  if Inicializacija then Exit;
//
//  if not cbVsiGosti.Checked then begin
//    PostaviPrikazStoritve;
//    PostaviSaldo;
//  end;
end;

procedure TfrmPodatkiSobe.grdStoritve1_tvCustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
var temp: Variant;
  colorText, colorBackground: TColor;
  APainter: TcxPainterAccess;
  iconNr: Integer;
begin
  temp := AViewInfo.GridRecord.Values[TcxGridDBTableView(Sender).GetColumnByFieldName('Placilo').Index];
  if ((temp <> Null) and (VarToStr(temp) <> ''))
    then if AViewInfo.Selected then ACanvas.Font.Color := clRedSelected else ACanvas.Font.Color := clRed
    else if AViewInfo.Selected then ACanvas.Font.Color := clWhite else ACanvas.Font.Color := clBlack;

  // Prikaz ikonce Opomba in opombe kot tooltip - opomba se prikazuje v proceduri grdStoritve1_tvOPOMBAGetCellHint - ZL - 31.08.2023
  if (AViewInfo.Item.Index = grdStoritve1_tvOPOMBA.Index) then
  begin
    APainter := TcxPainterAccess(TcxViewInfoAcess(AViewInfo).GetPainterClass.Create(ACanvas, AViewInfo));

    if AViewInfo.Text <> ''
      then iconNr := 123
      else iconNr := -1;

    with APainter do
    begin
      try
        // Barva celice
        if AViewInfo.Selected
          then ACanvas.FillRect(AViewInfo.Bounds, clHighlight)
          else ACanvas.FillRect(AViewInfo.Bounds, clWhite);
        // Okvir celice
        DrawBorders;
        // Izris ikonce
        if iconNr > -1 then
        begin
          frmStylesRcp.IkoneRcp.Draw(ACanvas.Canvas,
                                        AViewInfo.ClientBounds.Left + 1,
                                        AViewInfo.ClientBounds.Top + 1,
                                        iconNr);
        end;
      finally
        Free;
      end;
    end;
    ADone := True;
  end;
end;

procedure TfrmPodatkiSobe.grdStoritve1_tvDblClick(Sender: TObject);
begin
  if btnSpremembeS.Enabled then btnSpremembeSClick(Sender);
end;

procedure TfrmPodatkiSobe.grdStoritve1_tvKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  case key of
    VK_INSERT : begin
                  key:=0;
                  if btnNovaStor.Enabled then btnNovaStorClick(Sender);
                end;
    VK_RETURN : begin
                  key:=0;
                  if btnSpremStor.Enabled then btnSpremStorClick(Sender);
                end;
    VK_DELETE : begin
                  key:=0;
                  if btnBrisanjeStor.Enabled then btnBrisanjeStorClick(Sender);
                end;
  end;
end;

procedure TfrmPodatkiSobe.grdStoritve1_tvOPOMBAGetCellHint(Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  ACellViewInfo: TcxGridTableDataCellViewInfo; const AMousePos: TPoint; var AHintText: TCaption; var AIsHintMultiLine: Boolean; var AHintTextRect: TRect);
begin
  AHintText := VarToStr(ARecord.Values[Sender.Index]);
//  AIsHintMultiLine := True;
end;

procedure TfrmPodatkiSobe.grdStoritve1_tvSelectionChanged(Sender: TcxCustomGridTableView);
var
  i, cntSel, zadnjaVrstaStor: Integer;
  jeMixedSelectedStor, jeBivanjeVMultiSelectu: Boolean;
  jeVsManjEnako4t: Boolean;

  function DatumNiOK : boolean;
  begin
    Result := false;
    if cdsStor_prikaz.fieldbyname('DatumDo').AsString <> '' then
      Result := cdsStor_prikaz.fieldbyname('DatumDo').AsDateTime  < Date;
  end;
begin
  if cdsStor_prikaz.fieldbyname('VRSTA_STORITVE').asinteger = 0 then
    exit;

  // Išèemo število izbranih vrstic in ali so izbrane enake vrste storitev
  cntSel := grdStoritve1_tv.Controller.SelectedRecordCount;
  jeMixedSelectedStor := False;
  jeBivanjeVMultiSelectu := False;
  jeVsManjEnako4t := False;
  if cntSel > 0 then
  begin
    zadnjaVrstaStor := 0;
    for i:= 0 to cntSel - 1 do
    begin


      if zadnjaVrstaStor = 0
      then zadnjaVrstaStor := grdStoritve1_tv.DataController.Values[grdStoritve1_tv.Controller.SelectedRecords[i].RecordIndex, grdStoritve1_tvVRSTA_STORITVE.Index]
      else begin
        if zadnjaVrstaStor <> grdStoritve1_tv.DataController.Values[grdStoritve1_tv.Controller.SelectedRecords[i].RecordIndex, grdStoritve1_tvVRSTA_STORITVE.Index] then
        begin
          jeMixedSelectedStor := True;
        end;
      end;
      // Ugotovimo ali je bivanje v multiselectu
      if grdStoritve1_tv.DataController.Values[grdStoritve1_tv.Controller.SelectedRecords[i].RecordIndex, grdStoritve1_tvVRSTA_STORITVE.Index] = Bivanje
        then jeBivanjeVMultiSelectu := True;

      if grdStoritve1_tv.DataController.Values[grdStoritve1_tv.Controller.SelectedRecords[i].RecordIndex, grdStoritve1_tvVRSTA_STORITVE.Index] <= 4
        then jeVsManjEnako4t := True;
    end;
  end;

  btnNovaStor.Enabled := (sqlGostiPRIJAVLJEN.AsString='D');

  btnSpremembeS.Enabled := not ((cdsStor_prikaz.fieldbyname('VRSTA_STORITVE').asinteger in [5,6,Paketi,11]) AND
                                ( (cdsStor_prikaz.fieldbyname('OBLIKA_STORITVE').asinteger = 0) OR
                                  ((cdsStor_prikaz.fieldbyname('OBLIKA_STORITVE').asinteger = 1) and DatumNiOK) )
                               )
                           and ((cntSel = 1) or ((cntSel > 1) and (jeMixedSelectedStor = False)))
                           and ((cdsStor_PrikazRACUN_ZAP_PLACILO.AsInteger=0) or (cdsStor_PrikazSTATUS.AsString='A'));

  btnKljuc.Enabled := cdsStor_prikaz.fieldbyname('VRSTA_STORITVE').asinteger = 3;


  btnSpremStor.Enabled := ( (BivanjeProstiRac_prm AND (cdsStor_prikaz.fieldbyname('VRSTA_STORITVE').asinteger >= Bivanje)) OR
                            ((not BivanjeProstiRac_prm) AND (cdsStor_prikaz.fieldbyname('VRSTA_STORITVE').asinteger >= Dajatve)) ) AND
                          {(cdsStor_prikaz.fieldbyname('VRSTA_STORITVE').asinteger>=4) AND}
                          (sqlGostiPRIJAVLJEN.AsString='D') AND
                          (cdsStor_prikazIZPIS_DANE.AsInteger <> 1) and
                          (((not BivanjeProstiRac_prm) AND (NOT jeBivanjeVMultiSelectu)) or BivanjeProstiRac_prm);

  btnBrisanjeStor.Enabled := ( (cdsStor_prikaz.fieldbyname('VRSTA_STORITVE').asinteger in [5,6,Paketi,11]) OR
                               ((cdsStor_prikaz.fieldbyname('VRSTA_STORITVE').asinteger in [7,12]) and ((cdsStor_prikazRECEPTOR_ID.AsInteger<>0) or StornoHotelKredit)) OR
                               ((cdsStor_prikaz.fieldbyname('VRSTA_STORITVE').asinteger in [8,10]) and (Ticketing_prm or StornoHotelKredit)) ) AND
                             (sqlGostiPRIJAVLJEN.AsString='D') AND
                             (cdsStor_prikazIZPIS_DANE.AsInteger <> 1) AND
                             ((NOT jeMixedSelectedStor) AND NOT jeBivanjeVMultiSelectu);

  // Èe je vrsta storitve <= 4 ne dovolimo prenosa storitev ZL - 17.12.24
  btnPrenos.Enabled := (cntSel > 0) and (not jeVsManjEnako4t);
end;

procedure TfrmPodatkiSobe.grdGosti1_tvCellClick(Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
var
  str: string;
begin
  if AButton = mbRight then
  begin
    Clipboard.Clear;
    if ACellViewInfo.GridRecord.Values[ACellViewInfo.Item.Index] <> Null then
    begin
      str := ACellViewInfo.GridRecord.Values[ACellViewInfo.Item.Index];
      Clipboard.AsText := str;
    end;
  end;
end;

procedure TfrmPodatkiSobe.grdGosti1_tvCustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  if cbVsiGosti.Checked = False then
  begin
    if AViewInfo.GridRecord.Values[TcxGridDBTableView(Sender).GetColumnByFieldName('PRIJAVLJEN').Index] = 'N' then
    begin
      if AViewInfo.Selected
//          then ACanvas.Font.Color := TColor(rgb(252, 217, 217))
        then ACanvas.Font.Color := clRedSelected
        else ACanvas.Font.Color := clRed;
    end else
    begin
      if AViewInfo.Selected
        then ACanvas.Font.Color := TColor(rgb(235, 235, 235))
        else ACanvas.Font.Color := TColor(rgb(129, 129, 129));
    end;
  end else
  begin
    if SAVA_Tocka_prm then begin
      if (AViewInfo.GridRecord.Values[TcxGridDBTableView(Sender).GetColumnByFieldName('CRM').Index] <> Null) and
         (AViewInfo.GridRecord.Values[TcxGridDBTableView(Sender).GetColumnByFieldName('CRM').Index] <> '') then
      begin
        ACanvas.Font.Style := [fsBold];
        if AViewInfo.GridRecord.Values[TcxGridDBTableView(Sender).GetColumnByFieldName('PRIJAVLJEN').Index] = 'N' then
          //ACanvas.Font.Color := clRed
        begin
          if AViewInfo.Selected
            then ACanvas.Font.Color := clRedSelected
            else ACanvas.Font.Color := clRed;
        end else if (AViewInfo.Selected = False) AND (AViewInfo.Focused = False) then
          ACanvas.Font.Color := clGreen;
      end else
      if AViewInfo.GridRecord.Values[TcxGridDBTableView(Sender).GetColumnByFieldName('PRIJAVLJEN').Index] = 'N' then
      begin
        if AViewInfo.Selected
          then ACanvas.Font.Color := clRedSelected
          else ACanvas.Font.Color := clRed;  //TColor(rgb(129, 129, 129));
      end;
//        ACanvas.Font.Color := clRed;
    end
    else if AViewInfo.GridRecord.Values[TcxGridDBTableView(Sender).GetColumnByFieldName('PRIJAVLJEN').Index] = 'N' then
//      ACanvas.Font.Color := clRed;
      if AViewInfo.Selected
          then ACanvas.Font.Color := clRedSelected
          else ACanvas.Font.Color := clRed;
  end;
end;

procedure TfrmPodatkiSobe.grdGosti1_tvFocusedRecordChanged(Sender: TcxCustomGridTableView; APrevFocusedRecord, AFocusedRecord: TcxCustomGridRecord;
  ANewItemRecordFocusingChanged: Boolean);
var Nivo_id : Integer;
    Nivo : string;
    Stanje : double;
    BrisiDatum, BrisiStanje : string;

  procedure PrikaziPodatkeRez;
  begin
    pnlRez.Visible := sqlGostiREZERVACIJA_ID.AsInteger <> 0;

    if pnlRez.Visible then begin
//Igor 21.02.2013 >> ok
{      if pnlPZ.Visible then
        pnlRez.Left := pnlPZ.Left + pnlPZ.Width
      else
        pnlRez.Left := pnlPZ.Left;}
// marjan 22.09.2018
//      if pnlPZ.Visible then begin
//        pnlPZ.Left := 846;
//        pnlRez.Left := 846 + pnlPZ.Width
//      end
//      else
//        pnlRez.Left := 846;
//Igor 21.02.2013 <<

    end;

    if (sqlGostiREZERVACIJA_ID.AsInteger <> 0) AND
       ((RezID <> sqlGostiREZERVACIJA_ID.AsInteger) OR
        (DolID <> sqlGostiPOSTAVKA_ID.AsInteger)) then begin
      RezID := sqlGostiREZERVACIJA_ID.AsInteger;
      DolID := sqlGostiPOSTAVKA_ID.AsInteger;

      try
//Igor 20.02.2013 >> ok
        dmSQL.Query(KonvertSQL.Prevedi_SQL(
            'select REZERV_DOLOCILA.DATUM_ZAC, REZERV_DOLOCILA.DATUM_KON, '+
                   'TIP_PROSTOR.NAZIV as Tip_prostora, '+
                   'REZERV_DOLOCILA.KOLIKO_SOB as Sob, '+
                   'REZERV_DOLOCILA.KOLIKO_OSEB as OSEB, '+
//                   'REZERV_DOLOCILA.KOLIKO_OSEB - '+
//                   '(nvl(REZERV_DOLOCILA.KOLIKO_OTROK,0) + nvl(REZERV_DOLOCILA.KOLIKO_OTROK_1,0) + nvl(REZERV_DOLOCILA.KOLIKO_OTROK_2,0)) as OSEB, '+
                   'nvl(REZERV_DOLOCILA.KOLIKO_OTROK,0) + nvl(REZERV_DOLOCILA.KOLIKO_OTROK_1,0) + nvl(REZERV_DOLOCILA.KOLIKO_OTROK_2,0) as OTROK, '+
                   'STORITEV.NAZIV as Storitev '+
            'from REZERV_DOLOCILA, REZERV_STORITVE, TIP_PROSTOR, STORITEV '+
            'where REZERV_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) '+
             ' and REZERV_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID(+) '+
             ' and nvl(REZERV_STORITVE.VRSTA_STORITVE,3) = 3 '+
             ' and REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID '+
             ' and REZERV_DOLOCILA.REZERVACIJA_ID = REZERV_STORITVE.REZERVACIJA_ID(+) '+
             ' and REZERV_DOLOCILA.DOLOCILO_ID = REZERV_STORITVE.DOLOCILO_ID(+) '+
             ' and REZERV_DOLOCILA.REZERVACIJA_ID = '+IntToStr(sqlGostiREZERVACIJA_ID.AsInteger)+
             ' and REZERV_DOLOCILA.DOLOCILO_ID = '+IntToStr(sqlGostiPOSTAVKA_ID.AsInteger)), 'dbRecepc');
//Igor 20.02.2013 <<

        if not dmSQL.Prazno then begin
          lblRezOdDo.Caption := dmSQL.SQL.FieldByName('DATUM_ZAC').AsString + ' - ' +
                                dmSQL.SQL.FieldByName('DATUM_KON').AsString;
          lblRezTP.Caption := dmSQL.SQL.FieldByName('Tip_prostora').AsString;
          lblRezSob.Caption := dmSQL.SQL.FieldByName('Sob').AsString;
          lblRezOseb.Caption := dmSQL.SQL.FieldByName('Oseb').AsString;
          if dmSQL.SQL.FieldByName('Otrok').AsInteger <> 0 then
            lblRezOseb.Caption := lblRezOseb.Caption + ' (' +dmSQL.SQL.FieldByName('Otrok').AsString+')';
          lblRezStor.Caption := dmSQL.SQL.FieldByName('Storitev').AsString;
        end;
      except
      end;
    end;
  end;

begin
  if Inicializacija then Exit;

  edOpomba.Text := sqlGostiOPOMBAPRIJ.AsString;

  pnlPZ.Visible := SAVA_Tocka_prm AND (sqlGostiCRM.AsString <> '') AND (sqlGostiGOST.Value <> 0);

  if pnlPZ.Visible then begin
//    JeCRM_Gost  (sqlGostiGOST.Value, Nivo, Stanje);
    JeCRM_Gost_1(sqlGostiGOST.Value, Nivo_id, Nivo, Stanje, BrisiDatum, BrisiStanje);
    lbl_R_vr.Caption := Nivo;
    lbl_K_vr.Caption := FormatFloat('##,###,##0.00', Stanje);
    lbl_B_date.Caption := BrisiDatum;
//Igor 21.02.2013 >> ok
    pnlPZ.Left := 928;
//Igor 21.02.2013 <<
  end;

  PrikaziPodatkeRez;

  if BlokadaGis_prm and (BG_PrijaveSobe<>'') then begin
    OdpriBlokadaGis(sqlGostiPRIJAVA.AsInteger);
    PrikaziBlokadaGis;
  end;


  if not cbVsiGosti.Checked then begin
    PostaviPrikazStoritve;
    PostaviSaldo;
  end;
end;

function NazivObrata(Sifra : LongInt) : string;
begin
  Result := '';
  try
    dmSQL.Query('select NAZIV from STR_MESTO where STR_MESTO_ID='+IntToStr(Sifra), 'dbRecepc');
    if not dmSQL.Prazno then
      Result := dmSQL.SQL.FieldByName('NAZIV').AsString;
  except
  end;
end;

function NazivOsebja(Sifra : LongInt) : string;
begin
  Result := '';
  try
    dmSQL.Query('select NAZIV from OSEBJE where OSEBA_ID='+IntToStr(Sifra), 'dbRecepc');
    if not dmSQL.Prazno then
      Result := dmSQL.SQL.FieldByName('NAZIV').AsString;
  except
  end;
end;

function NazivGosta_prijava(Prijava : LongInt) : string;
begin
  Result := '';
  try
    dmSQL.Query('select GOST.NAZIV from PRIJAVA,GOST where PRIJAVA.GOST_ID=GOST.GOST_ID and PRIJAVA.OBRAT_ID='+
                 IntToStr(frmPodatkiSobe.ObratId)+' and PRIJAVA.PRIJAVA_ID='+IntToStr(Prijava), 'dbRecepc');
    if not dmSQL.Prazno then
      Result := dmSQL.SQL.FieldByName('NAZIV').AsString;
  except
  end;
end;

procedure TfrmPodatkiSobe.sqlDodStorCalcFields(DataSet: TDataSet);
var
  Kol : Double;
begin
(*  if sqlDodStorVRSTA_STORITVE.AsInteger in [7,8] then begin
    sqlDodStor['NazivStrMesto'] := NazivObrata(sqlDodStorOSEBA_ID.AsInteger);
    sqlDodStor['GastRac'] := sqlDodStorPOGODBA_ID.AsInteger;
  end
  else begin
    sqlDodStor['NazivStrMesto'] := NazivOsebja(sqlDodStorOSEBA_ID.AsInteger);
  end;

  {if sqldodstor.fieldbyname('RACUN_ID_PLACILO').asinteger=0 then begin}
  if sqlDodStorRACUN_ID_PLACILO.AsInteger<>0 then begin
    sqlDodStor['Placilo'] := IntToStr(sqlDodStorRACUN_ID_PLACILO.AsInteger) + '/' +
                             IntToStr(sqlDodStorRACUN_ZAP_PLACILO.AsInteger) + '   ' +
                             DateToStr(sqlDodStorDAT_PLACILO.AsDateTime);
  end; *)

  if sqlDodStorVALUTA_ID.AsInteger = VodilnaValuta_prm then
    sqlDodStor['Cena'] := sqlDodStorCENA_SIT.AsFloat
  else
    sqlDodStor['Cena'] := sqlDodStorCENA_VLT.AsFloat;

  if (sqlDodStorVRSTA_STORITVE.AsInteger<5) OR (sqlDodStorOBLIKA_STORITVE.AsInteger=1) then begin
    sqlDodStorKolicina.AsFloat := Int(sqlDodStorKONEC.AsDateTime) - Int(sqlDodStorDATUM.AsDateTime);
    if (sqlDodStorKolicina.AsFloat=0) and (sqlDodStorRACUN_ZAP_PLACILO.value<>null) then
      sqlDodStorKolicina.AsFloat:=1;
    sqlDodStor['DatumDo'] := DateToStr(sqlDodStorKONEC.AsDateTime);
    sqlDodStor['Aktivna'] := sqlDodStorSTATUS.AsString;
  end
  else begin
    sqlDodStorKolicina.AsFloat := sqlDodStorKOLIKO.AsFloat;
    if (sqlDodStorKolicina.AsFloat=0) and (sqlDodStorRACUN_ZAP_PLACILO.value<>null) then
      sqlDodStorKolicina.AsFloat:=1;

    sqlDodStor['DatumDo'] := '';
    sqlDodStor['Aktivna'] := '';
  end;

(*  if (sqlDodStorVRSTA_STORITVE.AsInteger in [5,6]) then
    sqlDodStor['Oblika_stor'] := sqlDodStorOBLIKA.AsString
  else
    sqlDodStor['Oblika_stor'] := '';

  sqlDodStorZnesek.AsFloat := sqlDodStorKolicina.AsFloat * sqlDodStorCena.AsFloat;

  if cbImeGosta.Checked then
    sqlDodStorImeGosta.AsString := NazivGosta_prijava(sqlDodStorPRIJAVA_ID.AsInteger)
  else
    sqlDodStorImeGosta.AsString := '';  *)

  if (sqlDodStorVRSTA_STORITVE.AsInteger in [3,5]) and (sqlDodStorOBROKI.AsString<>'') then begin
    sqlDodStorObroki_ZKV.AsString := sqlDodStorOBROKI.AsString;

  end;

end;

procedure TfrmPodatkiSobe.cdsStor_prikazCalcFields(DataSet: TDataSet);
var
  Pog : Integer;
  Kol : Double;
begin
  if not AutoCalc then exit;

  if (cdsStor_PrikazVRSTA_STORITVE.AsInteger in [7,8,10,12]) OR (cdsStor_prikazRECEPTOR_ID.AsInteger=0) then begin
    {cdsStor_Prikaz['NazivStrMesto'] := NazivObrata(cdsStor_PrikazOSEBA_ID.AsInteger);}
    cdsStor_Prikaz['GastRac'] := cdsStor_PrikazPOGODBA_ID.Value;
  end;
 { else begin
    cdsStor_Prikaz['NazivStrMesto'] := NazivOsebja(cdsStor_PrikazOSEBA_ID.AsInteger);
  end; }

  {if cdsStor_Prikaz.fieldbyname('RACUN_ID_PLACILO').asinteger=0 then begin}
  if cdsStor_PrikazRACUN_ID_PLACILO.AsInteger<>0 then begin
    cdsStor_Prikaz['Placilo'] := IntToStr(cdsStor_PrikazRACUN_ID_PLACILO.AsInteger) + '/' +
                             IntToStr(cdsStor_PrikazRACUN_ZAP_PLACILO.AsInteger) + '  ' +
                             DateToStr(cdsStor_PrikazDAT_PLACILO.AsDateTime);
  end
  else if cdsStor_PrikazRACUN_ZAP_PLACILO.AsInteger<>0 then begin
    cdsStor_Prikaz['Placilo'] := DateTimeToStr(cdsStor_PrikazDAT_PLACILO.AsDateTime)+ ' / ' +
                                 IntToStr(Abs(cdsStor_PrikazRACUN_ZAP_PLACILO.AsInteger));
  end;


  if cdsStor_PrikazVALUTA_ID.AsInteger = VodilnaValuta_prm then
    cdsStor_Prikaz['Cena'] := cdsStor_PrikazCENA_SIT.AsFloat
  else
    cdsStor_Prikaz['Cena'] := cdsStor_PrikazCENA_VLT.AsFloat;

  if (cdsStor_PrikazPOGODBA_ID.Value=0) OR (cdsStor_PrikazPOGODBA_ID.Value>IND_CENIK) OR (cdsStor_PrikazVRSTA_STORITVE.AsInteger in [7,8,10,12]) then
    Pog := IND_CENIK
  else
    Pog := cdsStor_PrikazPOGODBA_ID.AsInteger;
  cdsStor_Prikaz['Cenik'] := NazivCenika(Pog);

  if (cdsStor_PrikazVRSTA_STORITVE.AsInteger<5) OR (cdsStor_PrikazOBLIKA_STORITVE.AsInteger=1) then begin
    cdsStor_PrikazKolicina.AsFloat := Int(cdsStor_PrikazKONEC.AsDateTime) - Int(cdsStor_PrikazDATUM.AsDateTime);
    cdsStor_Prikaz['DatumDo'] := DateToStr(cdsStor_PrikazKONEC.AsDateTime);
    cdsStor_Prikaz['Aktivna'] := cdsStor_PrikazSTATUS.AsString;
  end
  else if (cdsStor_prikazIZPIS_DANE.AsInteger=1) then begin
    cdsStor_PrikazKolicina.AsFloat := cdsStor_PrikazKOLIKO.AsFloat;
    cdsStor_Prikaz['DatumDo'] := DateToStr(cdsStor_PrikazKONEC.AsDateTime);
    cdsStor_Prikaz['Aktivna'] := '';
  end
  else begin
    cdsStor_PrikazKolicina.AsFloat := cdsStor_PrikazKOLIKO.AsFloat;
    cdsStor_Prikaz['DatumDo'] := '';
    cdsStor_Prikaz['Aktivna'] := '';
  end;

  if (cdsStor_PrikazVRSTA_STORITVE.AsInteger in [5,6,Paketi]) then
    cdsStor_Prikaz['Oblika_stor'] := cdsStor_PrikazOBLIKA.AsString
  else
    cdsStor_Prikaz['Oblika_stor'] := '';

  cdsStor_PrikazZnesek.AsFloat := cdsStor_PrikazKolicina.AsFloat * cdsStor_PrikazCena.AsFloat;

  if cbImeGosta.Checked then
    cdsStor_PrikazImeGosta.AsString := NazivGosta_prijava(cdsStor_PrikazPRIJAVA_ID.AsInteger)
  else
    cdsStor_PrikazImeGosta.AsString := '';

  if (cdsStor_PrikazVRSTA_STORITVE.AsInteger in [3,5]) and (cdsStor_PrikazOBROKI.AsString<>'') then begin

    cdsStor_PrikazObroki_ZKV.AsString := '';

    if copy(cdsStor_PrikazOBROKI.AsString,1,1)<>'0' then
      cdsStor_PrikazObroki_ZKV.AsString := cdsStor_PrikazObroki_ZKV.AsString + 'Z ';
    if copy(cdsStor_PrikazOBROKI.AsString,2,1)<>'0' then
      cdsStor_PrikazObroki_ZKV.AsString := cdsStor_PrikazObroki_ZKV.AsString + 'K ';
    if copy(cdsStor_PrikazOBROKI.AsString,3,1)<>'0' then
      cdsStor_PrikazObroki_ZKV.AsString := cdsStor_PrikazObroki_ZKV.AsString + 'V ';
    cdsStor_PrikazObroki_ZKV.AsString := Trim(cdsStor_PrikazObroki_ZKV.AsString);

  end;

end;

function TfrmPodatkiSobe.StatusObdelaveGostaOK(Prijava : LongInt) : boolean;
var
  Tekst : string;
begin
  dmSQL.Query('select TIP_KART from KARTPRIJ where PRIJAVA_ID='+IntToStr(Prijava), 'dbRecepc');
  if not dmSQL.Prazno then
    Result := dmSQL.SQL.FieldByName('TIP_KART').AsString <> 'O'
  else
    Result := true;

  if not Result then begin
    if Prevedi_prm then
      Tekst := 'Podac toga gosta se ovog momenta obraðuju u raèunu!'
    else
      Tekst := 'Podatki tega gosta se trenutno obdelujejo v raèunu!';
    MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
  end;
end;

procedure TfrmPodatkiSobe.PrenosStoritve;
var st_gosta : double;
    naziv,naslov,kraj,rojen,opomba:string;
    Soba,Tip:integer;
    OK : boolean;
    Pozicija,ObracStor : LongInt;
    Tekst : string;

  procedure PrenesiStoritev;
  begin
    with dmPremestitve do begin

      ObracStor := NacObracZaPrijavo(PrijavaPrenos);
      Pozicija := SteviloPremestitev(PrijavaPrenos)+1;

      if cdsStor_prikazOBLIKA_STORITVE.AsInteger = 1 then begin
        dmSQL.Query('select DAT_PRI, DAT_ODH from PRIJAVA where PRIJAVA_ID='+IntToStr(PrijavaPrenos), 'dbRecepc');
        if (not dmSQL.Prazno) AND
           (dmSQL.SQL.FieldByName('DAT_ODH').AsDateTime >= Date) AND
           (cdsStor_prikazSTATUS.AsString = 'A') then begin

          dmsql.exec('UPDATE PREMESTITEV SET PRIJAVA_ID='+IntToStr(PrijavaPrenos)+
                                          ', PREMESTITEV_ID='+IntToStr(Pozicija)+
                                          ', NAC_OBR_STORITEV='+IntToStr(ObracStor)+
                                          ', DAT_KON='+FormatSQLDate(dmSQL.SQL.FieldByName('DAT_ODH').AsDateTime)+
                                          ', STATUS='+#39+'A'+#39+
                      ' WHERE PRIJAVA_ID='+IntToStr(cdsStor_prikaz.fieldbyname('PRIJAVA_ID').asinteger)+
                        ' AND PREMESTITEV_ID='+IntToStr(cdsStor_prikaz.fieldbyname('PREMESTITEV_ID').asinteger),'DBRECEPC');
        end


        else begin

          dmsql.exec('UPDATE PREMESTITEV SET PRIJAVA_ID='+IntToStr(PrijavaPrenos)+
                                          ', PREMESTITEV_ID='+IntToStr(Pozicija)+
                                          ', NAC_OBR_STORITEV='+IntToStr(ObracStor)+
                                          ', STATUS='+#39+'N'+#39+
                      ' WHERE PRIJAVA_ID='+IntToStr(cdsStor_prikaz.fieldbyname('PRIJAVA_ID').asinteger)+
                        ' AND PREMESTITEV_ID='+IntToStr(cdsStor_prikaz.fieldbyname('PREMESTITEV_ID').asinteger),'DBRECEPC');
        end;
      end
      else begin

        dmsql.exec('UPDATE PREMESTITEV SET PRIJAVA_ID='+IntToStr(PrijavaPrenos)+
                                        ', PREMESTITEV_ID='+IntToStr(Pozicija)+
                                        ', NAC_OBR_STORITEV='+IntToStr(ObracStor)+
                    ' WHERE PRIJAVA_ID='+IntToStr(cdsStor_prikaz.fieldbyname('PRIJAVA_ID').asinteger)+
                      ' AND PREMESTITEV_ID='+IntToStr(cdsStor_prikaz.fieldbyname('PREMESTITEV_ID').asinteger),'DBRECEPC');
      end;

      dmKronologija.VpisiKronologijo(Tekociobrat,Tekocaoseba,now,
           'PRENOS STORITVE MED GOSTI, -P:'+IntToStr(cdsStor_prikaz.fieldbyname('PRIJAVA_ID').asinteger)+
           ' v -P:'+IntToStr(PrijavaPrenos)+' -'+naziv+' - soba: '+IntToStr(Soba)+' -S:'+
           cdsStor_prikaz.fieldbyname('NAZIV').asString);
    end;
  end;

  procedure PrikaziGostaInPrenos;
  var
    Izbira, i : Integer;
    premID, prijID:string;
  begin
    with dmPremestitve do begin

      if grdStoritve1_tv.Controller.SelectedRecordCount > 1 then begin

        if MessageDlg(PrevedenTekst('Potrdi prenos izbranih storitev na gosta '+naziv+' - soba: '+IntToStr(Soba)),mtConfirmation,[mbYes,mbNo],0)=mrYes then begin

          grdStoritve1_tv.DataController.DataSource.DataSet.DisableControls;
          for i:= 0 to grdStoritve1_tv.Controller.SelectedRecordCount - 1 do
          begin
            prijID := grdStoritve1_tv.DataController.Values[grdStoritve1_tv.Controller.SelectedRecords[i].RecordIndex, grdStoritve1_tvPRIJAVA_ID.Index];
            premID := grdStoritve1_tv.DataController.Values[grdStoritve1_tv.Controller.SelectedRecords[i].RecordIndex, grdStoritve1_tvPREMESTITEV_ID.Index];
            if cdsStor_prikaz.Locate('PRIJAVA_ID;PREMESTITEV_ID',  VarArrayOf([prijID, premID]), []) then
            begin
              if (cdsStor_prikaz.fieldbyname('RACUN_ID_PLACILO').asinteger=0) then
                PrenesiStoritev;
            end;
          end;
          grdStoritve1_tv.Controller.ClearSelection;
          grdStoritve1_tv.DataController.DataSource.DataSet.EnableControls;
        end;
      end
      else begin

        frmPrenos.PripraviPrikaz_DS;
        frmPrenos.Label2.Caption := cdsStor_prikazNAZIV.AsString;

        Izbira := frmPrenos.PotrdiPrenos_Izbira;

        if Izbira in [1,2] then begin

          frmPrenos.Top := frmPodatkiSobe.Top + frmPodatkiSobe.Height -
                           frmPrenos.Height - 19;
          frmPrenos.Left := frmPodatkiSobe.Left + frmPodatkiSobe.Width -
                           frmPrenos.Width;
          frmPrenos.Show;
          frmPrenos.Refresh;

          {if Izbira = 2 then begin
            dlgDodajStoritev.showmodal;
          end;}

          PrenesiStoritev;

          frmPrenos.PripraviPrikaz_DS;
          sqlPrenosDS.Locate('PREMESTITEV_ID',Pozicija,[]);


          frmPrenos.btnOk.Visible := false;
          frmPrenos.btnOk.Enabled := false;
          frmPrenos.btnCancel.Visible := false;
          frmPrenos.btnCancel.Enabled := false;

          frmPrenos.btnNovi_g.Visible := true;
          frmPrenos.btnNovi_s.Visible := true;
          frmPrenos.btnClose.Visible := true;
          frmPrenos.btnNovi_g.Enabled := true;
          frmPrenos.btnNovi_s.Enabled := true;
          frmPrenos.btnClose.Enabled := true;


          frmPrenos.btnAll.Visible := false;
          frmPrenos.btnDeli.Visible := false;
          frmPrenos.btnAll.Enabled := false;
          frmPrenos.btnDeli.Enabled := false;
          frmPrenos.Label2.Visible := false;

          frmPrenos.Refresh;
          frmPrenos.FormStyle := fsStayOnTop;
          frmPrenos.ActiveControl := frmPrenos.grdPrenos;

        {  windows.Sleep(3000);
          frmPrenos.Close;  }
        end;
      end;

      {sqlPrenosDS.Close;}
    end;
  end;

begin
  if cdsStor_prikaz.fieldbyname('VRSTA_STORITVE').asinteger<=4 then Exit;

  TekocaPrijava:=cdsStor_prikaz.fieldbyname('PRIJAVA_ID').asinteger;

  if not StatusObdelaveGostaOK(cdsStor_prikaz.fieldbyname('PRIJAVA_ID').asinteger) then
    Exit;

  if (cdsStor_prikaz.fieldbyname('RACUN_ID_PLACILO').asinteger<>0) OR
     (cdsStor_prikaz.fieldbyname('PRIJAVLJEN').asstring<>'D') then begin
    if Prevedi_prm then
      Tekst := 'Uslugu veè obuhaèa raèunu, promjena nije dozvoljena!'
    else
      Tekst := 'Storitev je že zajeta v raèunu, ni je možno spreminjati!';
    MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
    Exit;
  end;

  OK := false;

  if Prevedi_prm then
    Tekst := 'Prenos izabrane usluge drugome gostu?'
  else
    Tekst := 'Prenos izbrane storitve drugemu gostu?';


  if frmPrenos.Visible then
    OK := true

  else if MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrYes then begin
    if ListaZasedenihSob(TekociObrat,9,Soba,Tip) AND
       ListaGostovSobe(TekociObrat,Soba,st_gosta,naziv,naslov,kraj,rojen,opomba,dmPremestitve.PrijavaPrenos) then
      OK := true;
  end;

  if OK then begin
    PrikaziGostaInPrenos;
    frmPodatkiSobe.Activate;

    PostaviStoritve;
  end;
end;


procedure TfrmPodatkiSobe.cbVsiGostiClick(Sender: TObject);
begin
  if Inicializacija then Exit;

  // Osvežimo grid z gosti zaradi barv èrk
  grdGosti1_tv.Invalidate();

  if cbVsiGosti.Checked then
    Label25.Caption := ''
  else
    Label25.Caption := 'Po gostu';

  PostaviPrikazStoritve;
  PostaviSaldo;

  if BlokadaGis_prm then
    PrikaziBlokadaGis;

end;

procedure TfrmPodatkiSobe.cbHotelClick(Sender: TObject);
begin
  if Inicializacija then Exit;

  if (not cbHotel.Checked) AND (not cbDodatne.Checked) then
    cbDodatne.Checked := true
  else
    PostaviPrikazStoritve;
    {PostaviStoritve;}
end;

procedure TfrmPodatkiSobe.cbDodatneClick(Sender: TObject);
begin
  if Inicializacija then Exit;

  if (not cbDodatne.Checked) AND (not cbHotel.Checked) then
    cbHotel.Checked := true
  else
    PostaviPrikazStoritve;
    {PostaviStoritve;}
end;

procedure TfrmPodatkiSobe.cbPaketneClick(Sender: TObject);
begin
  if Inicializacija then Exit;

  PostaviPrikazStoritve;
end;

procedure TfrmPodatkiSobe.cbPoDnevihClick(Sender: TObject);
begin
  if cbPoDnevih.Checked then
    cbImeGosta.Checked := true;

  PostaviStoritve;
end;

procedure TfrmPodatkiSobe.cbHotRacClick(Sender: TObject);
begin
  if Inicializacija then Exit;

  if (not cbHotRac.Checked) AND (not cbProstRac.Checked) then
    cbProstRac.Checked := true
  else begin
    PostaviPrikazStoritve;
    {PostaviStoritve;}
    PostaviSaldo;
  end;
end;

procedure TfrmPodatkiSobe.cbProstRacClick(Sender: TObject);
begin
  if Inicializacija then Exit;

  if (not cbProstRac.Checked) AND (not cbHotRac.Checked) then
    cbHotRac.Checked := true
  else begin
    PostaviPrikazStoritve;
    {PostaviStoritve;}
    PostaviSaldo;
  end;
end;

procedure TfrmPodatkiSobe.cbImeGostaClick(Sender: TObject);
begin
  if Inicializacija then Exit;

  if cbImeGosta.Checked then begin
    cdsStor_prikazImeGosta.Visible := true;
    grdStoritve1_tvImeGosta.Visible := True;
    PostaviPrikazStoritve;
    {PostaviStoritve;}
  end
  else
  begin
    cdsStor_prikazImeGosta.Visible := false;
    grdStoritve1_tvImeGosta.Visible := False;
  end;
end;

procedure TfrmPodatkiSobe.cbMultiSelectClick(Sender: TObject);
begin
//  if cbMultiSelect.Checked then
//    grdStoritve.Options := grdStoritve.Options + [dgMultiSelect]
//  else begin
//    grdStoritve.Options := grdStoritve.Options - [dgMultiSelect];
//    grdStoritve.SelectedList.Clear;
//  end;
end;

procedure TfrmPodatkiSobe.btnNovaStorClick(Sender: TObject);
var SifraPogodbe, VrstaS,PogodbaID,VrstaStor,Stor,Ceni_ai,PremestitevId,Valuta:integer;
    Cena:double;
begin
  VrstaStor := 0;
  Stor := 0;
  try
    if DlgDodatneStoritve = nil then begin
       DlgDodatneStoritve:=TDlgDodatneStoritve.create(self);
       Prevedi_formo(11, DlgDodatneStoritve);
    end;
    if DlgDodajStoritev = nil then begin
       DlgDodajStoritev:=TDlgDodajStoritev.create(self);
       Prevedi_formo(11, DlgDodajStoritev);
    end;


    if cbVsiGosti.Checked AND (sqlGostiPRIJAVLJEN.AsString='N') then begin

      if cbVsiGosti.Checked then
        sqlGosti.First;

      if cbVsiGosti.Checked AND (sqlGostiPRIJAVLJEN.AsString='N') then begin
        repeat
          sqlGosti.Next;
        until sqlGosti.EOF OR (sqlGostiPRIJAVLJEN.AsString<>'N');

        if sqlGosti.EOF then
          sqlGosti.First;
      end;

    end;


    TekocaPrijava:=sqlGostiPRIJAVA.AsInteger;

    if StatusObdelaveGostaOK(TekocaPrijava) then begin
      SifraPogodbe:=999999;
      TekocaValuta := VodilnaValuta_prm;
      DatumCenika := DatumAktualnegaCenika(TekociObrat);

      if Recepc_Zdrav_prm = 'Z' then
        VrstaS := Zdravstvo
      else
        VrstaS := Dodatne;


//      if IzberiStoritevCenika(VrstaS,SifraPogodbe,TekociObrat,TekocaValuta,0,DatumCenika,false,
//                              VrstaStor,Stor,Valuta,Ceni_ai,Cena) then begin
      if IzberiStoritev_CenikainPogodbe(VrstaS,SifraPogodbe,sqlGostiCENIK_ID.AsInteger{sqlGostiPOGODBA_ID.AsInteger},TekociObrat,TekocaValuta,0,DatumCenika,false,
                                        PogodbaID,VrstaStor,Stor,Valuta,Ceni_ai,Cena) then begin
        if TekocaValuta<>Valuta then begin
          TekocaValuta:=Valuta;
        end;
        DlgDodatneStoritve.DatBiva_od:=sqlGostiPRIHOD.AsDateTime;
        DlgDodatneStoritve.DatBiva_do:=sqlGostiODHOD.AsDateTime;
        DlgDodatneStoritve.podatki1.Text:=sqlGostiIMEGOSTA.AsString;
        DlgDodatneStoritve.stsobe.Text:=sqlGostiSOBA.AsString;
        dlgDodajStoritev.Pogodba:=PogodbaID;
        dlgDodajStoritev.VrstaStoritve:=VrstaStor;
        dlgDodajStoritev.StoritevId:=Stor;
        dlgDodajStoritev.CenikAi:=Ceni_ai;
        dlgDodajStoritev.cenaZaVnos:=Cena;
        dlgDodajStoritev.NazivGost:=sqlGostiIMEGOSTA.AsString;
        dlgDodajStoritev.StrMesto := TekociObrat;
        dlgDodajStoritev.DS_obroki := '';
        dlgDodajStoritev.NoviVpis := true;
        dlgDodajStoritev.Zapisi := true;
        dlgDodajStoritev.Prijavljen := sqlGostiPRIJAVLJEN.AsString;
        dlgDodajStoritev.JeFiktivna := false; //VrstaProstora(ObratId,SobaId) <> 0;
        dlgDodajStoritev.JeAuto := false;
        dlgDodajStoritev.JeNacObr := false;
        dlgDodajStoritev.NacObrEnabled := true;

        dlgDodajStoritev.showmodal;
        //dlgDodajStoritev.JeFiktivna := false;
        PostaviStoritve;
        cdsStor_prikaz.Locate('PRIJAVA_ID;VRSTA_STORITVE;STORITEV',
                     VarArrayOf([sqlGostiPRIJAVA.AsInteger,VrstaStor,Stor]),[]);
        grdStoritve1_tv.Controller.FocusedRow.Selected := True;
      end;
    end;
  finally
    DlgDodatneStoritve.Free;
    DlgDodatneStoritve:=Nil;
    DlgDodajStoritev.Free;
    DlgDodajStoritev:=Nil;
  end;
end;

procedure TfrmPodatkiSobe.SpremeniNacinObracunaDajatvam(P_Id : integer; D_od,D_do : TDateTime; novzapis:string);
var
  dmSQL1:TdmSql;
  ZapisiOK : boolean;
  TT_ZAV_str : string;

  procedure RazbijStritve;
  var
    Stavek : string;
    Pozicija : integer;
  begin
    Pozicija := SteviloPremestitev(P_Id);
    Stavek :=
      'insert into PREMESTITEV '+
      '       (PRIJAVA_ID, '+
      '       PREMESTITEV_ID, '+
      '       OBRAT_ID, '+
      '       VRSTA_PROSTORA, '+
      '       TIP_PROSTOR_ID, '+
      '       PROSTOR_ID, '+
      '       STATUS, '+
      '       DAT_ZAC, '+
      '       DAT_KON, '+
      '       VRSTA_STORITVE, '+
      '       STORITEV_ID, '+
      '       CENIK_AI, '+
      '       CENA_SIT, '+
      '       CENA_VLT, '+
      '       JEZIKOVNA_SKUPINA, '+
      '       VALUTA_ID, '+
      '       POPUST_ID, '+
      '       POPUST_ODS, '+
      '       AG_POPUST_ID, '+
      '       AG_POPUST_ODS, '+
      '       DAT_PLACILO, '+
      '       PRIJAVLJEN, '+
      '       KOLICINA, '+
      '       IZPIS_DANE, '+
      '       NAC_OBR_STORITEV, '+
      '       RACUN_ID_PLACILO, '+
      '       RACUN_ZAP_PLACILO, '+
      '       POGODBA_ID, '+
      '       OSEBA_ID, '+
      '       OBLIKA_STORITVE, '+
      '       RECEPTOR_ID) '+
      '( '+
      'SELECT PR.PRIJAVA_ID, '+
      '       rownum + '+IntToStr(Pozicija)+' PREMESTITEV_ID, '+
      '       PR.OBRAT_ID, '+
      '       PR.VRSTA_PROSTORA, '+
      '       PR.TIP_PROSTOR_ID, '+
      '       PR.PROSTOR_ID, '+
      '       case when case when DATUM.D2>trunc(PR.DAT_KON) then trunc(PR.DAT_KON) else DATUM.D2 end < trunc(sysdate) then ''N'' '+
      '            when case when DATUM.D1<trunc(PR.DAT_ZAC) then trunc(PR.DAT_ZAC) else DATUM.D1 end > trunc(sysdate) then ''B''  '+
      '            else ''A'' end STATUS, '+
      '       case when DATUM.D1<trunc(PR.DAT_ZAC) then trunc(PR.DAT_ZAC) else DATUM.D1 end DAT_ZAC, '+
      '       case when DATUM.D2>trunc(PR.DAT_KON) then trunc(PR.DAT_KON) else DATUM.D2 end DAT_KON, '+
      '       PR.VRSTA_STORITVE, '+
      '       PR.STORITEV_ID, '+
      '       PR.CENIK_AI, '+
      '       PR.CENA_SIT, '+
      '       PR.CENA_VLT, '+
      '       PR.JEZIKOVNA_SKUPINA, '+
      '       PR.VALUTA_ID, '+
      '       PR.POPUST_ID, '+
      '       PR.POPUST_ODS, '+
      '       PR.AG_POPUST_ID, '+
      '       PR.AG_POPUST_ODS, '+
      '       PR.DAT_PLACILO, '+
      '       PR.PRIJAVLJEN, '+
      '       PR.KOLICINA, '+
      '       PR.IZPIS_DANE, '+
      '       PR.NAC_OBR_STORITEV, '+
      '       PR.RACUN_ID_PLACILO, '+
      '       PR.RACUN_ZAP_PLACILO, '+
      '       PR.POGODBA_ID, '+
      '       PR.OSEBA_ID, '+
      '       PR.OBLIKA_STORITVE, '+
      '       PR.RECEPTOR_ID '+
      '  FROM PREMESTITEV PR, STORITEV S,  '+
      '       (select PRIJAVA_ID, trunc(DAT_ZAC) D1, trunc(DAT_KON) D2 from PREMESTITEV  '+
      '        where VRSTA_STORITVE = 3) DATUM '+
      ' WHERE DATUM.PRIJAVA_ID = PR.PRIJAVA_ID '+
      '       AND DATUM.D1 < trunc(PR.DAT_KON)-1 AND DATUM.D2 > trunc(PR.DAT_ZAC) '+
      '       AND S.KRITERIJ_ID_1 '+TT_ZAV_str+' ('+Kriterij_TT_prm+') '+
      '       AND PR.VRSTA_STORITVE = S.VRSTA_STORITVE '+
      '       AND PR.STORITEV_ID = S.STORITEV_ID '+
      '       AND PR.VRSTA_STORITVE = 4 '+
      '       AND PR.PRIJAVA_ID = '+IntToStr(P_id) +
      ') ';


    dmsql.exec(Stavek,'dbrecepc');


    Stavek :=
      'delete from PREMESTITEV '+
      'where PRIJAVA_ID = '+IntToStr(P_id) +
      '  AND PREMESTITEV_ID in ( '+
        'select PREMESTITEV_ID from PREMESTITEV PR, STORITEV S '+
        'where  S.KRITERIJ_ID_1 '+TT_ZAV_str+' ('+Kriterij_TT_prm+') '+
        '       AND PR.VRSTA_STORITVE = S.VRSTA_STORITVE '+
        '       AND PR.STORITEV_ID = S.STORITEV_ID '+
        '       AND PR.PREMESTITEV_ID <= '+IntToStr(Pozicija) +
        '       AND PR.VRSTA_STORITVE = 4 '+
        '       AND PR.PRIJAVA_ID = '+IntToStr(P_id) +')';

    dmsql.exec(Stavek,'dbrecepc');

  end;

  procedure ObdelajDajatve;
  begin
    dmSQL1.Query('select distinct PR.STORITEV_ID '+
                 ' from PREMESTITEV PR, STORITEV S '+
                ' where S.KRITERIJ_ID_1 '+TT_ZAV_str+' ('+Kriterij_TT_prm+') '+
                  ' AND PR.VRSTA_STORITVE = S.VRSTA_STORITVE '+
                  ' AND PR.STORITEV_ID = S.STORITEV_ID '+
                  ' AND PR.VRSTA_STORITVE = 4 '+
                  ' AND PR.PRIJAVA_ID = '+IntToStr(P_id)+
                  ' AND trunc(PR.DAT_KON) > '+FormatSQLDate(D_od) +
                  ' AND trunc(PR.DAT_ZAC) < '+FormatSQLDate(D_do), 'dbRecepc');

    ZapisiOK := true;
    while not dmSQL1.SQL.EOF do begin

      dmSQL.Query('select PR.PREMESTITEV_ID, PR.STORITEV_ID,trunc(PR.DAT_ZAC) DAT_ZAC, trunc(PR.DAT_KON) DAT_KON '+
                 ' from PREMESTITEV PR '+
                ' where PR.STORITEV_ID = '+IntToStr(dmSQL1.SQL.FieldByName('STORITEV_ID').AsInteger)+
                  ' AND PR.VRSTA_STORITVE = 4 '+
                  ' AND PR.PRIJAVA_ID = '+IntToStr(P_id)+
                  ' AND ((trunc(PR.DAT_ZAC) = '+FormatSQLDate(D_od) + ' AND trunc(PR.DAT_KON) <= '+FormatSQLDate(D_do)+')'+
                  '   OR (trunc(PR.DAT_ZAC) >= '+FormatSQLDate(D_od)+ ' AND trunc(PR.DAT_KON) = '+FormatSQLDate(D_do) +'))', 'dbRecepc');
      if dmSQL.Prazno OR (dmSQL.SQL.FieldByName('STORITEV_ID').AsInteger<>dmSQL1.SQL.FieldByName('STORITEV_ID').AsInteger) then
        ZapisiOK := false;

      dmSQL1.SQL.Next;
    end;

    if not ZapisiOK then
      RazbijStritve;

    dmSQL1.SQL.First;
    while not dmSQL1.SQL.EOF do begin

      dmSQL.Query('select PR.PREMESTITEV_ID, PR.STORITEV_ID,trunc(PR.DAT_ZAC) DAT_ZAC, trunc(PR.DAT_KON) DAT_KON, PR.RACUN_ID_PLACILO '+
                 ' from PREMESTITEV PR '+
                ' where PR.STORITEV_ID = '+IntToStr(dmSQL1.SQL.FieldByName('STORITEV_ID').AsInteger)+
                  ' AND PR.VRSTA_STORITVE = 4 '+
                  ' AND PR.PRIJAVA_ID = '+IntToStr(P_id)+
                  ' AND ((trunc(PR.DAT_ZAC) = '+FormatSQLDate(D_od) + ' AND trunc(PR.DAT_KON) <= '+FormatSQLDate(D_do)+')'+
                  '   OR (trunc(PR.DAT_ZAC) >= '+FormatSQLDate(D_od)+ ' AND trunc(PR.DAT_KON) = '+FormatSQLDate(D_do) +'))', 'dbRecepc');

      if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('STORITEV_ID').AsInteger=dmSQL1.SQL.FieldByName('STORITEV_ID').AsInteger) AND
         (dmSQL.SQL.FieldByName('RACUN_ID_PLACILO').AsInteger=0) then
        SpremeniNacinObracunaStoritvi(P_id,dmSQL.SQL.FieldByName('PREMESTITEV_ID').AsInteger,novzapis);

      dmSQL1.SQL.Next;
    end;

  end;

begin
  dmSQL1:=TdmSql.Create(self);

  TT_ZAV_str := ' IN ';
  ObdelajDajatve;

  TT_ZAV_str := ' NOT IN ';
  ObdelajDajatve;

  dmSQL1.Free;
  dmSQL1:=Nil;

end;


procedure TfrmPodatkiSobe.btnSpremStorClick(Sender: TObject);
var sifraPogodbe,ceni_ai,PremestitevId,PrijavaId,Valuta:integer;
    cena:double;
    datum:TdateTime;
    Tekst, novzapis, premID, prijID:string;
    curRec, topRec, focRec :Integer;
    i : integer;
//    vrstastor,stor,


  procedure ObdelajStoritev;
  begin
    if cdsStor_prikaz.fieldbyname('NAC_OBR').asinteger=0 then novzapis:='1'
                                                         else novzapis:='0';

    if DnevneCene_prm AND (cdsStor_prikaz.fieldbyname('VRSTA_STORITVE').asinteger in [3,4]) then
      SpremeniNacinObracunaStoritviDnevni(cdsStor_prikaz.fieldbyname('PRIJAVA_ID').asinteger,
                                          cdsStor_prikaz.fieldbyname('VRSTA_STORITVE').asinteger,
                                          cdsStor_prikaz.fieldbyname('STORITEV').asinteger,
                                          Int(cdsStor_prikaz.fieldbyname('Datum').AsDateTime),
                                          cdsStor_prikaz.fieldbyname('DatumDo').AsDateTime,
                                          novzapis)
    else
      SpremeniNacinObracunaStoritvi(cdsStor_prikaz.fieldbyname('PRIJAVA_ID').asinteger,
                                    cdsStor_prikaz.fieldbyname('PREMESTITEV_ID').asinteger,novzapis);

    if cdsStor_prikaz.fieldbyname('VRSTA_STORITVE').asinteger = 3 then begin
      SpremeniNacinObracunaPaketnimStoritvam(cdsStor_prikaz.fieldbyname('PRIJAVA_ID').asinteger,
                                             cdsStor_prikaz.fieldbyname('CENIK_AI').asinteger,
                                             Int(cdsStor_prikaz.fieldbyname('Datum').AsDateTime),
                                             cdsStor_prikaz.fieldbyname('DatumDo').AsDateTime,
                                             novzapis);

      if BivanjeTTProstiRac_prm then
        SpremeniNacinObracunaDajatvam(cdsStor_prikaz.fieldbyname('PRIJAVA_ID').asinteger,
                                      Int(cdsStor_prikaz.fieldbyname('Datum').AsDateTime),
                                      cdsStor_prikaz.fieldbyname('DatumDo').AsDateTime,
                                      novzapis);
    end;

    dmKronologija.VpisiKronologijo(Tekociobrat,Tekocaoseba,now,
         'SPREMEMBA NAC_OBR NA '+novzapis+', -P:'+IntToStr(PrijavaId)+
         ' -'+sqlGostiIMEGOSTA.AsString+' -S:'+cdsStor_prikaz.fieldbyname('NAZIV').asString+' -Cena:'+FormatFloat('##,###,##0.00',cdsStor_prikaz.fieldbyname('CENA').AsFloat));
  end;

begin
  if (not btnSpremStor.Enabled) OR
//     (cdsStor_prikaz.fieldbyname('VRSTA_STORITVE').asinteger<4) OR
     (sqlGostiPRIJAVLJEN.AsString<>'D') OR
     (cdsStor_prikazIZPIS_DANE.AsInteger = 1) then Exit;

  curRec := grdStoritve1_tv.DataController.RecNo;
  topRec := grdStoritve1_tv.Controller.TopRecordIndex;
  focRec := grdStoritve1_tv.Controller.FocusedRowIndex;

  PrijavaId:=cdsStor_prikaz.fieldbyname('PRIJAVA_ID').asinteger;
  PremestitevId:=cdsStor_prikaz.fieldbyname('PREMESTITEV_ID').asinteger;

  if StatusObdelaveGostaOK(PrijavaId) then begin
    {sprememba nacina obracuna}
    if cdsStor_prikaz.fieldbyname('RACUN_ID_PLACILO').asinteger=0 then begin

// Dotatke trajajoèe storitve - sprememba in naèuna obraèuna !!!
      if (cdsStor_prikaz.fieldbyname('OBLIKA_STORITVE').asinteger=1) AND
         (cdsStor_prikaz.fieldbyname('DatumDo').AsDateTime>=Date) AND (SpremembaDS) then begin

        try
          if DlgDodatneStoritve = nil then begin
             DlgDodatneStoritve:=TDlgDodatneStoritve.create(self);
             Prevedi_formo(11, DlgDodatneStoritve);
          end;
          if DlgDodajStoritev = nil then begin
             DlgDodajStoritev:=TDlgDodajStoritev.create(self);
             Prevedi_formo(11, DlgDodajStoritev);
          end;

          {!!!}
          DlgDodatneStoritve.DatBiva_od:=sqlGostiPRIHOD.AsDateTime;
          DlgDodatneStoritve.DatBiva_do:=sqlGostiODHOD.AsDateTime;
          dlgDodajStoritev.Pogodba:=cdsStor_prikaz.fieldbyname('POGODBA_ID').asinteger;
          dlgDodajStoritev.VrstaStoritve:=cdsStor_prikaz.fieldbyname('VRSTA_STORITVE').asinteger;
          dlgDodajStoritev.StoritevId:=cdsStor_prikaz.fieldbyname('STORITEV').asinteger;
          dlgDodajStoritev.cenaZaVnos:=cdsStor_prikaz.fieldbyname('CENA').asinteger;
          TekocaValuta:=cdsStor_prikaz.fieldbyname('VALUTA_ID').asinteger;
          dlgDodajStoritev.kolicina.text:=cdsStor_prikaz.fieldbyname('KOLICINA').AsString;
          dlgDodajStoritev.obracun.ItemIndex:=cdsStor_prikaz.fieldbyname('NAC_OBR').asinteger;
          dlgDodajStoritev.edDatumOd.Text := DateToStr(Int(cdsStor_prikaz.fieldbyname('Datum').AsDateTime));
          dlgDodajStoritev.edDatumDo.Text := cdsStor_prikaz.fieldbyname('DatumDo').AsString;
          dlgDodajStoritev.StrMesto:=cdsStor_prikaz.fieldbyname('OSEBA_ID').asinteger;
          dlgDodajStoritev.DS_obroki:=cdsStor_prikaz.fieldbyname('OBROKI').asString;
          dlgDodajStoritev.Prijavljen := sqlGostiPRIJAVLJEN.AsString;

          TekocaPrijava := PrijavaId;
          TekocaPremestitev := PremestitevId;

          dlgDodajStoritev.Zapisi := true;
          dlgDodajStoritev.NoviVpis := false;
          dlgDodajStoritev.JeFiktivna := false; //VrstaProstora(ObratId,SobaId) <> 0;
          dlgDodajStoritev.JeAuto := false;
          dlgDodajStoritev.JeNacObr := not SpremembaDS;
          dlgDodajStoritev.NacObrEnabled := true;
          if (cdsStor_prikaz.fieldbyname('RACUN_ID_PLACILO').asinteger=0) and
             cdsStor_prikaz.Locate('PRIJAVA_ID;PREMESTITEV_ID',  VarArrayOf([PrijavaId, PremestitevId]), []) then
            dlgDodajStoritev.NacObrEnabled := cdsStor_prikaz.fieldbyname('RACUN_ID_PLACILO').asinteger=0;

          if dlgDodajStoritev.showmodal = mrOK then begin
            dmKronologija.VpisiKronologijo(Tekociobrat,Tekocaoseba,now,
                 'SPREMEMBA DODATNE STORITVE, -P:'+IntToStr(PrijavaId)+
                 ' -'+sqlGostiIMEGOSTA.AsString+' -S:'+cdsStor_prikaz.fieldbyname('NAZIV').asString);
            PostaviStoritve;
//            cdsStor_prikaz.Locate('PRIJAVA_ID;PREMESTITEV_ID',VarArrayOf([PrijavaId,PremestitevId]),[]);
          end;

        finally
          DlgDodatneStoritve.Free;
          DlgDodatneStoritve:=Nil;
          DlgDodajStoritev.Free;
          DlgDodajStoritev:=Nil;
        end;

      end
//
// Za vse ostale storitve gra samo za spremembo naèuna obraèuna !!!
//      else if (cdsStor_prikaz.fieldbyname('VRSTA_STORITVE').asinteger = 3) AND
//              (Int(cdsStor_prikaz.fieldbyname('Datum').AsDateTime)+1 <> cdsStor_prikaz.fieldbyname('DatumDo').AsDateTime) then begin
//
//        try
//          if DlgDodatneStoritve = nil then begin
//             DlgDodatneStoritve:=TDlgDodatneStoritve.create(self);
//             Prevedi_formo(11, DlgDodatneStoritve);
//          end;
//          if DlgDodajStoritev = nil then begin
//             DlgDodajStoritev:=TDlgDodajStoritev.create(self);
//             Prevedi_formo(11, DlgDodajStoritev);
//          end;
//
//          {!!!}
//          DlgDodatneStoritve.DatBiva_od:=Int(cdsStor_prikaz.fieldbyname('Datum').AsDateTime);
//          DlgDodatneStoritve.DatBiva_do:=cdsStor_prikaz.fieldbyname('DatumDo').AsDateTime;
//          dlgDodajStoritev.Pogodba:=cdsStor_prikaz.fieldbyname('POGODBA_ID').asinteger;
//          dlgDodajStoritev.VrstaStoritve:=cdsStor_prikaz.fieldbyname('VRSTA_STORITVE').asinteger;
//          dlgDodajStoritev.StoritevId:=cdsStor_prikaz.fieldbyname('STORITEV').asinteger;
//          dlgDodajStoritev.cenaZaVnos:=cdsStor_prikaz.fieldbyname('CENA').asinteger;
//          TekocaValuta:=cdsStor_prikaz.fieldbyname('VALUTA_ID').asinteger;
//          dlgDodajStoritev.kolicina.text:=cdsStor_prikaz.fieldbyname('KOLICINA').AsString;
//          dlgDodajStoritev.obracun.ItemIndex:=cdsStor_prikaz.fieldbyname('NAC_OBR').asinteger;
//          dlgDodajStoritev.edDatumOd.Text := DateToStr(Int(cdsStor_prikaz.fieldbyname('Datum').AsDateTime));
//          dlgDodajStoritev.edDatumDo.Text := cdsStor_prikaz.fieldbyname('DatumDo').AsString;
//          dlgDodajStoritev.StrMesto:=cdsStor_prikaz.fieldbyname('OSEBA_ID').asinteger;
//          dlgDodajStoritev.DS_obroki:=cdsStor_prikaz.fieldbyname('OBROKI').asString;
//          dlgDodajStoritev.Prijavljen := sqlGostiPRIJAVLJEN.AsString;
//
//          TekocaPrijava := PrijavaId;
//          TekocaPremestitev := PremestitevId;
//
//          dlgDodajStoritev.Zapisi := true;
//          dlgDodajStoritev.NoviVpis := false;
//          dlgDodajStoritev.JeFiktivna := false; //VrstaProstora(ObratId,SobaId) <> 0;
//          dlgDodajStoritev.JeAuto := false;
//          dlgDodajStoritev.JeNacObr := not SpremembaDS;
//
//          if dlgDodajStoritev.showmodal = mrOK then begin
//            if dlgDodajStoritev.obracun.ItemIndex<>cdsStor_prikaz.fieldbyname('NAC_OBR').asinteger then begin
//              if cdsStor_prikaz.fieldbyname('NAC_OBR').asinteger=0 then novzapis:='1'
//                                                               else novzapis:='0';
//              if cdsStor_prikaz.fieldbyname('VRSTA_STORITVE').asinteger = 3 then begin
//                SpremeniNacinObracunaPaketnimStoritvam(PrijavaId,
//                                                       cdsStor_prikaz.fieldbyname('CENIK_AI').asinteger,
//                                                       DlgDodajStoritev.Dat1, //Int(cdsStor_prikaz.fieldbyname('Datum').AsDateTime),
//                                                       DlgDodajStoritev.Dat2, //cdsStor_prikaz.fieldbyname('DatumDo').AsDateTime,
//                                                       novzapis);
//
//                if BivanjeTTProstiRac_prm then
//                  SpremeniNacinObracunaDajatvam(PrijavaId,
//                                                DlgDodajStoritev.Dat1, //Int(cdsStor_prikaz.fieldbyname('Datum').AsDateTime),
//                                                DlgDodajStoritev.Dat2, //cdsStor_prikaz.fieldbyname('DatumDo').AsDateTime,
//                                                novzapis);
//              end;
//
//              dmKronologija.VpisiKronologijo(Tekociobrat,Tekocaoseba,now,
//                   'SPREMEMBA NAC_OBR NA '+novzapis+', -P:'+IntToStr(PrijavaId)+
//                   ' -'+sqlGostiIMEGOSTA.AsString+' -S:'+cdsStor_prikaz.fieldbyname('NAZIV').asString);
//              PostaviStoritve;
//              cdsStor_prikaz.Locate('PRIJAVA_ID;PREMESTITEV_ID',VarArrayOf([PrijavaId,PremestitevId]),[]);
//            end;
//          end;
//
//        finally
//          DlgDodatneStoritve.Free;
//          DlgDodatneStoritve:=Nil;
//          DlgDodajStoritev.Free;
//          DlgDodajStoritev:=Nil;
//        end;
//
//      end
//
//      else begin
// --------------------------------
      else begin

        if Prevedi_prm then
          Tekst := 'PROMJENITI NAÈIN OBRAÈUNAVANJA USLUGE?'
        else
          Tekst := 'SPREMENIM NAÈIN OBRAÈUNA STORITVE?';

//        if (not PozorObr) OR
//           (PozorObr AND (MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrYes)) then begin
        if MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrYes then
        begin

          if cdsStor_prikaz.fieldbyname('NAC_OBR').asinteger=0
            then novzapis:='1'
            else novzapis:='0';

          if grdStoritve1_tv.Controller.SelectedRecordCount > 0 then
          begin
            grdStoritve1_tv.DataController.DataSource.DataSet.DisableControls;
            for i:= 0 to grdStoritve1_tv.Controller.SelectedRecordCount - 1 do
            begin
              prijID := grdStoritve1_tv.DataController.Values[grdStoritve1_tv.Controller.SelectedRecords[i].RecordIndex, grdStoritve1_tvPRIJAVA_ID.Index];
              premID := grdStoritve1_tv.DataController.Values[grdStoritve1_tv.Controller.SelectedRecords[i].RecordIndex, grdStoritve1_tvPREMESTITEV_ID.Index];
              if cdsStor_prikaz.Locate('PRIJAVA_ID;PREMESTITEV_ID',  VarArrayOf([prijID, premID]), []) then
              begin
                if (cdsStor_prikaz.fieldbyname('RACUN_ID_PLACILO').asinteger=0) then
                  ObdelajStoritev;
              end;
            end;
            grdStoritve1_tv.Controller.ClearSelection;
            grdStoritve1_tv.DataController.DataSource.DataSet.EnableControls;
          end
          else begin
            ObdelajStoritev;
          end;

//          dmKronologija.VpisiKronologijo(Tekociobrat,Tekocaoseba,now,
//               'SPREMEMBA NAC_OBR NA '+novzapis+', -P:'+IntToStr(PrijavaId)+
//               ' -'+sqlGostiIMEGOSTA.AsString+' -S:'+cdsStor_prikaz.fieldbyname('NAZIV').asString);

          PostaviStoritve;
//          cdsStor_prikaz.Locate('PRIJAVA_ID;PREMESTITEV_ID',VarArrayOf([PrijavaId,PremestitevId]),[]);

        end;
      end;
    end
    else begin
      if Prevedi_prm then
        Tekst := 'Uslugu veè obuhvaèa raèun, promjena nije dozvoljena!'
      else
        Tekst := 'Storitev je že zajeta v raèunu, ni je možno spreminjati!';
      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
    end;
  end;

  if (grdStoritve1_tv.DataController.RecordCount > 0) and (curRec > 0) and (grdStoritve1_tv.DataController.RecordCount >= curRec) then
  begin
    grdStoritve1_tv.Controller.FocusedRow.Selected := False;
    grdStoritve1_tv.DataController.RecNo := curRec;
    grdStoritve1_tv.Controller.TopRecordIndex := topRec;
    grdStoritve1_tv.Controller.FocusedRowIndex := focRec;
    grdStoritve1_tv.Controller.FocusedRow.Selected := True;
  end;
end;

procedure TfrmPodatkiSobe.btnVoucherClick(Sender: TObject);
begin
    if TiskajVoucher_prm then begin
      try
        if frmVocher = nil then begin
          frmVocher:=TfrmVocher.create(self);
          KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmVocher');
          Prevedi_formo(16, frmVocher);
        end;

        frmVocher.Tiskaj_Listke_Skup(sqlGostiREZERVACIJA_ID.AsInteger,sqlGostiSOBA.AsInteger, 'A');
      finally
        frmVocher.Free;
        frmVocher:=Nil;
      end;
    end;
end;

procedure TfrmPodatkiSobe.btnBrisanjeStorClick(Sender: TObject);
var
  curRec, topRec, focRec :Integer;
  PremestitevId,PrijavaId, VrstaStor,Stor : Integer;
  Tekst : string;
  OK : boolean;

  procedure ZapisiProtiknjizbo;
  var
    SifraPogodbe, ID : integer;
  begin
    try
      if DlgDodatneStoritve = nil then begin
         DlgDodatneStoritve:=TDlgDodatneStoritve.create(self);
         Prevedi_formo(11, DlgDodatneStoritve);
      end;
      if DlgDodajStoritev = nil then begin
         DlgDodajStoritev:=TDlgDodajStoritev.create(self);
         Prevedi_formo(11, DlgDodajStoritev);
      end;

      TekocaPrijava := PrijavaId;
      SifraPogodbe:=cdsStor_prikaz.fieldbyname('POGODBA_ID').asinteger;

      DlgDodatneStoritve.DatBiva_od:=sqlGostiPRIHOD.AsDateTime;
      DlgDodatneStoritve.DatBiva_do:=sqlGostiODHOD.AsDateTime;
      DlgDodatneStoritve.podatki1.Text:=sqlGostiIMEGOSTA.AsString;
      DlgDodatneStoritve.stsobe.Text:=sqlGostiSOBA.AsString;
      dlgDodajStoritev.Pogodba:=SifraPogodbe;
      dlgDodajStoritev.VrstaStoritve:=VrstaStor;
      dlgDodajStoritev.StoritevId:=Stor;
      dlgDodajStoritev.CenikAi:=cdsStor_prikaz.fieldbyname('CENIK_AI').asinteger;
      dlgDodajStoritev.CenaZaVnos:=cdsStor_prikaz.fieldbyname('CENA_SIT').AsFloat ;

      if (cdsStor_PrikazVRSTA_STORITVE.AsInteger=5) AND (cdsStor_PrikazOBLIKA_STORITVE.AsInteger=1) then
        dlgDodajStoritev.KolicinaS := - Trunc(Int(Date) - Int(cdsStor_PrikazDATUM.AsDateTime))
      else
        dlgDodajStoritev.KolicinaS := -cdsStor_prikaz.fieldbyname('KOLICINA').asinteger;

      dlgDodajStoritev.OblikaStor.ItemIndex := cdsStor_prikazOBLIKA_STORITVE.asinteger;

      TekocaValuta := cdsStor_prikaz.fieldbyname('VALUTA_ID').asinteger;
      dlgDodajStoritev.NazivGost:=sqlGostiIMEGOSTA.AsString;
      dlgDodajStoritev.StrMesto := cdsStor_prikaz.fieldbyname('OSEBA_ID').asinteger;
      dlgDodajStoritev.DS_obroki:=''; //cdsStor_prikaz.fieldbyname('OBROKI').asString;
      dlgDodajStoritev.NoviVpis := true;
      dlgDodajStoritev.Zapisi := true;
      dlgDodajStoritev.Prijavljen := sqlGostiPRIJAVLJEN.AsString;
      dlgDodajStoritev.JeFiktivna := false; //VrstaProstora(ObratId,SobaId) <> 0;
      dlgDodajStoritev.JeAuto := true;
      dlgDodajStoritev.JeNacObr := false;
      dlgDodajStoritev.NacObrEnabled := true;
      TekocaPremestitev := 0;
      dlgDodajStoritev.showmodal;
      //dlgDodajStoritev.JeFiktivna := false;

      if (PremestitevId <> TekocaPremestitev) AND (TekocaPremestitev<>0) AND
         (  ((cdsStor_prikazOBLIKA_STORITVE.asinteger=0) AND
             (dlgDodajStoritev.KolicinaS = -cdsStor_prikaz.fieldbyname('KOLICINA').asinteger)) OR
            ((cdsStor_prikazOBLIKA_STORITVE.asinteger=1) AND
             (dlgDodajStoritev.KolicinaS = - Trunc(Int(Date) - Int(cdsStor_PrikazDATUM.AsDateTime))) )
//            ((cdsStor_prikazOBLIKA_STORITVE.asinteger=1) AND (cdsStor_prikazSTATUS.AsString='N') AND
//             (dlgDodajStoritev.KolicinaS=-cdsStor_prikaz.fieldbyname('KOLICINA').asinteger))
         )   then begin

        ID :=SteviloProtiknjizb(PrijavaId)-1;
//      DAT_PLACILO RACUN_ID_PLACILO RACUN_ZAP_PLACILO
        if cdsStor_prikazOBLIKA_STORITVE.asinteger=1 then begin
          dmsql.exec('UPDATE PREMESTITEV SET RACUN_ZAP_PLACILO='+IntToStr(ID)+
                                            ', DAT_PLACILO='+FormatSQLDateTime(Now)+
                                            ', DAT_KON='+FormatSQLDateTime(Date)+
                                            ', STATUS=''N'''+
                        ' WHERE PRIJAVA_ID='+IntToStr(PrijavaId)+
                          ' AND PREMESTITEV_ID in ('+IntToStr(PremestitevId)+')','DBRECEPC');
          dmsql.exec('UPDATE PREMESTITEV SET RACUN_ZAP_PLACILO='+IntToStr(ID)+
                                            ', DAT_PLACILO='+FormatSQLDateTime(Now)+
                        ' WHERE PRIJAVA_ID='+IntToStr(PrijavaId)+
                          ' AND PREMESTITEV_ID in ('+IntToStr(TekocaPremestitev)+')','DBRECEPC')
        end
        else
          dmsql.exec('UPDATE PREMESTITEV SET RACUN_ZAP_PLACILO='+IntToStr(ID)+
                                            ', DAT_PLACILO='+FormatSQLDateTime(Now)+
                        ' WHERE PRIJAVA_ID='+IntToStr(PrijavaId)+
                          ' AND PREMESTITEV_ID in ('+IntToStr(PremestitevId)+','+IntToStr(TekocaPremestitev)+')','DBRECEPC');

      end;

      PostaviStoritve;
//      cdsStor_prikaz.Locate('PRIJAVA_ID;PREMESTITEV_ID',VarArrayOf([PrijavaId,PremestitevId]),[]);

    finally
      DlgDodatneStoritve.Free;
      DlgDodatneStoritve:=Nil;
      DlgDodajStoritev.Free;
      DlgDodajStoritev:=Nil;
    end;
  end;

begin
  if (not btnBrisanjeStor.Enabled) OR
     (cdsStor_prikaz.fieldbyname('VRSTA_STORITVE').asinteger<=4) OR
     ((cdsStor_prikaz.fieldbyname('VRSTA_STORITVE').asinteger in [8,10]) and (not Ticketing_prm) and (not StornoHotelKredit)) OR
     ((cdsStor_prikaz.fieldbyname('VRSTA_STORITVE').asinteger in [7,12]) and (cdsStor_prikazRECEPTOR_ID.AsInteger=0) and (not StornoHotelKredit)) OR
     (cdsStor_prikaz.fieldbyname('RACUN_ZAP_PLACILO').asinteger < 0)  then
     Exit;

  curRec := grdStoritve1_tv.DataController.RecNo;
  topRec := grdStoritve1_tv.Controller.TopRecordIndex;
  focRec := grdStoritve1_tv.Controller.FocusedRowIndex;

  PrijavaId:=cdsStor_prikaz.fieldbyname('PRIJAVA_ID').asinteger;
  PremestitevId:=cdsStor_prikaz.fieldbyname('PREMESTITEV_ID').asinteger;

  DatumObracuna := DatumZadnjegaObracuna(TekociObrat);

  if StatusObdelaveGostaOK(PrijavaId) then begin

//-----------

    PremestitevId:=cdsStor_prikaz.fieldbyname('PREMESTITEV_ID').asinteger;
    Stor:=cdsStor_prikaz.fieldbyname('STORITEV').asinteger;
    VrstaStor:=cdsStor_prikaz.fieldbyname('VRSTA_STORITVE').asinteger;

    if ( ((cdsStor_prikaz.fieldbyname('OBLIKA_STORITVE').asinteger=1) AND
          (cdsStor_prikaz.fieldbyname('DATUM').value>=Trunc(DatumObracuna))) OR
         ((cdsStor_prikaz.fieldbyname('OBLIKA_STORITVE').asinteger<>1) AND
          (cdsStor_prikaz.fieldbyname('DATUM').value>DatumObracuna))
          ) AND
       (BrisiDnevneDS_prm) AND
       (cdsStor_prikaz.fieldbyname('RACUN_ID_PLACILO').asinteger=0) then begin
//    if (cdsStor_prikaz.fieldbyname('DATUM').value>DatumObracuna) AND
//       (cdsStor_prikaz.fieldbyname('RACUN_ID_PLACILO').asinteger=0) then begin

      if ( (cdsStor_prikazRECEPTOR_ID.AsInteger<>0) OR
           ((cdsStor_prikazRECEPTOR_ID.AsInteger=0) AND BrisiAvtoDS_prm)
          )  AND
         ( cdsStor_prikazIZPIS_DANE.AsInteger = 0
          ) AND
         ( {( ((VrstaStor=5)or(VrstaStor=6)) and (Recepc_Zdrav_prm<>'Z')
            ) OR
           ( (VrstaStor=7) and (Recepc_Zdrav_prm='Z')
            ) OR}
           ( VrstaStor in [5,6,7,Paketi,11,12]
            ) OR
           ( (VrstaStor=8) and (Ticketing_prm)
            )
          ) then begin

        if Prevedi_prm then
          Tekst := 'Potvrdi brisanje usluge'
        else
          Tekst := 'Odstranim izbrano storitev?';

        if MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrYes then begin

          OK := true;
          if VrstaStor=5 then
            OK := DlgDodajStoritev.PobrisiWlan_Stor(PrijavaId,PremestitevId,cdsStor_prikazCENIK_AI.asinteger);

          if OK then begin
            if (Recepcija_prm = 'DELFIN') AND (VrstaStor=5) AND (cdsStor_prikaz.fieldbyname('OBLIKA_STORITVE').asinteger=0) then
              PreveriStoritevObrok_zapisi(-cdsStor_prikaz.fieldbyname('KOLICINA').asinteger, VrstaStor,Stor, Tekociobrat,PrijavaId, cdsStor_prikaz.fieldbyname('DATUM').AsDateTime);


            BrisiDolocenoStoritev(PrijavaId,PremestitevId);
            dmKronologija.VpisiKronologijo (Tekociobrat,Tekocaoseba,now,
                'BRISANJE DODATNE STORITVE  -P:'+IntToStr(PrijavaId)+
                 ' -'+sqlGostiIMEGOSTA.AsString+' -S:'+cdsStor_prikaz.fieldbyname('NAZIV').asString);
            PostaviStoritve;
          end;
        end;

      end
      else begin
        if Prevedi_prm then
          Tekst := 'Usluga je automatsko poknjižena! Brisanje nije dozvoljeno!'+#13+#13+
                   'Dali želite upis STORNO?'+#13
        else
          Tekst := 'Storitev ni dodatna-enostavna, ni je moè zbrisati!'+#13+#13+
                   'Ali želite zapisati protiknjižbo izbani storitvi?'+#13;

        if MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0) = mrYes then
          ZapisiProtiknjizbo;
      end;
    end
    else if (cdsStor_prikaz.fieldbyname('RACUN_ID_PLACILO').asinteger<>0) OR
            (cdsStor_prikaz.fieldbyname('CENA_SIT').AsFloat * cdsStor_prikaz.fieldbyname('KOLICINA').asinteger < 0) then begin
      Tekst := 'Brisanje storitve ni dovoljeno!';
      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
    end
    else begin
      if Prevedi_prm then
        Tekst := 'Napravljen je veè dnevni obraèun! Brisanje nije dozvoljeno!'+#13+#13+
                 'Dali želite upis STORNO?'+#13
      else
        Tekst := 'Storitev je že obraèunana,  brisanje ni dovoljeno!'+#13+#13+
                 'Ali želite zapisati protiknjižbo izbani storitvi?'+#13;

      if MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0) = mrYes then
        ZapisiProtiknjizbo;
    end;



//-----------

(*
    if Prevedi_prm then
      Tekst := 'Potvrdi brisanje usluge'
    else
      Tekst := 'Odstranim izbrano storitev?';

    if MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrYes then
      if (cdsStor_prikaz.fieldbyname('DATUM').value>DatumObracuna) AND
         (cdsStor_prikaz.fieldbyname('RACUN_ID_PLACILO').asinteger=0) then begin

        PremestitevId:=cdsStor_prikaz.fieldbyname('PREMESTITEV_ID').asinteger;
        Stor:=cdsStor_prikaz.fieldbyname('STORITEV').asinteger;
        VrstaStor:=cdsStor_prikaz.fieldbyname('VRSTA_STORITVE').asinteger;

        if ( (cdsStor_prikazRECEPTOR_ID.AsInteger<>0) OR
             ((cdsStor_prikazRECEPTOR_ID.AsInteger=0) AND BrisiAvtoDS_prm)
            )  AND
           ( cdsStor_prikazIZPIS_DANE.AsInteger = 0
            ) AND
           ( {( ((VrstaStor=5)or(VrstaStor=6)) and (Recepc_Zdrav_prm<>'Z')
              ) OR
             ( (VrstaStor=7) and (Recepc_Zdrav_prm='Z')
              ) OR}
             ( VrstaStor in [5,6,7]
              ) OR
             ( (VrstaStor=8) and (Ticketing_prm)
              )
            ) then begin
          BrisiDolocenoStoritev(PrijavaId,PremestitevId);
          dmKronologija.VpisiKronologijo (Tekociobrat,Tekocaoseba,now,
              'BRISANJE DODATNE STORITVE  -P:'+IntToStr(PrijavaId)+
               ' -'+sqlGostiIMEGOSTA.AsString+' -S:'+cdsStor_prikaz.fieldbyname('NAZIV').asString);
          PostaviStoritve;

        end
        else begin
          if Prevedi_prm then
            Tekst := 'Usluga je automatsko poknjižena! Brisanje nije dozvoljeno!'
          else
            Tekst := 'Storitev ni dodatna-enostavna, ni je moè zbrisati!';

          MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
        end;
      end
      else begin
        if Prevedi_prm then
          Tekst := 'Napravljen je veè dnevni obraèun! Brisanje nije dozvoljeno!'
        else
          Tekst := 'Storitev je že obraèunana, ni je moè zbrisati!';

        MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
      end;  *)
  end;

  if (grdStoritve1_tv.DataController.RecordCount > 0) and (curRec > 0) and (grdStoritve1_tv.DataController.RecordCount >= curRec) then
  begin
    grdStoritve1_tv.Controller.FocusedRow.Selected := False;
    grdStoritve1_tv.DataController.RecNo := curRec;
    grdStoritve1_tv.Controller.TopRecordIndex := topRec;
    grdStoritve1_tv.Controller.FocusedRowIndex := focRec;
    grdStoritve1_tv.Controller.FocusedRow.Selected := True;
  end;
end;

procedure TfrmPodatkiSobe.btnTelefonClick(Sender: TObject);
begin
  try
    if frmImpulziDS = nil then begin
      frmImpulziDS:=TfrmImpulziDS.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmImpulziDS');
      Prevedi_formo(12, frmImpulziDS);
    end;

    if cbVsiGosti.Checked then
      sqlGosti.First;
    TekocaPrijava:=sqlGostiPRIJAVA.AsInteger;

    frmImpulziDS.Prijavljen := sqlGostiPRIJAVLJEN.AsString;
    frmImpulziDS.ObdelajImpulze_Prijava(sqlGostiSOBA.AsInteger,TekocaPrijava,sqlGostiIMEGOSTA.AsString);
    PostaviStoritve;
  finally
    frmImpulziDS.Free;
    frmImpulziDS:=Nil;
  end;
end;

procedure TfrmPodatkiSobe.btnOdjavaModulClick(Sender: TObject);
begin
  frmOdjava.ShowModal;

  if PostaviGosteOK then
    PostaviStoritve
  else
    Close;
end;

procedure TfrmPodatkiSobe.btnOpombaClick(Sender: TObject);
//var
//  Izvor : TIzvor;
begin
//  with Izvor do begin
//    Cenik := sqlGostiCENIK_ID.AsInteger;
//    Pogodba := sqlGostiPOGODBA_ID.AsInteger;
//    Rezervac := sqlGostiREZERVACIJA_ID.AsInteger;
//    Dolocilo := sqlGostiPOSTAVKA_ID.AsInteger;
//    Prijava := sqlGostiPRIJAVA.AsInteger;
//    Gost := sqlGostiGOST.AsFloat;
//    Racun := 0;
//  end;
//
//  dmOpombe.OpombaInit := true;
//  dlgOpombe.SetZapisIzvor(Izvor);
//  dlgOpombe.SetIzvor(5);  //prijava
//  dlgOpombe.SetTip(6);    //soba
//  dlgOpombe.SetID(sqlGostiPRIJAVA.AsInteger,0);
//  dmOpombe.OpombaInit := false;
//
//  if dlgOpombe.Visible then
//    dlgOpombe.RefreshOpombe();
//  dlgOpombe.Show;
end;

procedure TfrmPodatkiSobe.btnObrokiClick(Sender: TObject);
begin
    try
      if DlgObrokiPrem = nil then begin
         DlgObrokiPrem:=TDlgObrokiPrem.create(self);
         Prevedi_formo(11, DlgObrokiPrem);
      end;

      if (cbVsiGosti.Checked) and (sqlGosti.RecordCount > 1)
        then DlgObrokiPrem.Privzeto_Prikaz_za := 1 //Cela soba
        else DlgObrokiPrem.Privzeto_Prikaz_za := 0;
      DlgObrokiPrem.ProstorId := sqlGostiSOBA.AsInteger;
      DlgObrokiPrem.dsGostiVSobi := dsGosti;
      TekocaPrijava := sqlGostiPRIJAVA.AsInteger;

      DlgObrokiPrem.Showmodal;

      if DlgObrokiPrem.ImaSpremembeStoritev then PostaviStoritve;

    finally
      DlgObrokiPrem.Free;
      DlgObrokiPrem:=Nil;
    end;
end;

procedure TfrmPodatkiSobe.btnOdjavaClick(Sender: TObject);
var
  GostId : double;
begin
  if cbVsiGosti.Checked then
    GostId := 0
  else
    GostId := sqlGostiGOST.Value;

  frmOdjava.DirektnaOdjavaSobe(SobaId,GostId);

  if PostaviGosteOK then
    PostaviStoritve
  else
    Close;
end;

procedure TfrmPodatkiSobe.btnDeljeniClick(Sender: TObject);
var
  GostId : double;
begin
  if cbVsiGosti.Checked then
    GostId := 0
  else
    GostId := sqlGostiGOST.Value;

  frmOdjava.DirektnoDeljeniSobe(SobaId,GostId);

  if PostaviGosteOK then
    PostaviStoritve
  else
    Close;
end;

procedure TfrmPodatkiSobe.btnPosamStorClick(Sender: TObject);
var
  GostId : double;
begin
  if cbVsiGosti.Checked then
    GostId := 0
  else
    GostId := sqlGostiGOST.Value;

  frmOdjava.DirektnoPosameznaStorSobe(SobaId,GostId);
  PostaviStoritve;
end;

procedure TfrmPodatkiSobe.btnProstiClick(Sender: TObject);
var
  GostId : double;
begin
  if cbVsiGosti.Checked then
    GostId := 0
  else
    GostId := sqlGostiGOST.Value;

  frmOdjava.DirektniProstiSobe(SobaId,GostId);
  PostaviStoritve;
end;

procedure TfrmPodatkiSobe.btnIdentClick(Sender: TObject);
begin
  if MessageDlg(PrevedenTekst('Potrdi identifikacijo gosta'),mtConfirmation,[mbYes,mbNo],0)=mrYes then begin

    dmsql.exec('update PRIJAVA set PREPOZNAVA_OBRAZA = 1 '+
                ' where PRIJAVA_ID='+IntToStr(sqlGostiPRIJAVA.AsInteger),'DBRECEPC');

    sqlGosti.Close;
    sqlGosti.Open;

  end;
end;

procedure TfrmPodatkiSobe.btnInfoClick(Sender: TObject);
var
  GostId : double;
begin
  if cbVsiGosti.Checked then
    GostId := 0
  else
    GostId := sqlGostiGOST.Value;

  frmOdjava.DirektnoInfoRacunSobe(SobaId,GostId,JeIndividualni);

  if PostaviGosteOK then
    PostaviStoritve
  else
    Close;
end;


procedure TfrmPodatkiSobe.btnMiniBarClick(Sender: TObject);
begin
  try
    if frmMiniBar = nil then begin
      frmMiniBar:=TfrmMiniBar.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmMiniBar');
      Prevedi_formo(12, frmMiniBar);
    end;

    if cbVsiGosti.Checked then
      sqlGosti.First;
    TekocaPrijava:=sqlGostiPRIJAVA.AsInteger;

    frmMiniBar.Prijavljen := sqlGostiPRIJAVLJEN.AsString;
    frmMiniBar.ObdelajMiniBar(sqlGostiSOBA.AsInteger,TekocaPrijava,sqlGostiIMEGOSTA.AsString);

    PostaviStoritve;
  finally
    frmMiniBar.Free;
    frmMiniBar:=Nil;
  end;
end;

procedure TfrmPodatkiSobe.FormCreate(Sender: TObject);
begin

  clRedSelected := TColor(rgb(255, 168, 168));

  if DefaultZaseda_prm = '' then begin
    Label20.Visible := false;
    ALI_ZASEDA_LEZ.Visible := false;
  end;

  btnPayTV.Visible := CheckPYTV_prm=1;
  btnCNS.Visible := CheckCNS_prm=1;
  btnIdent.Visible := false;

//  if (CheckCNS_prm=1) AND (CheckPYTV_prm=1) then begin
//    Label2.Top := 2;
//    SumSob.Top := 2;
//    btnPodatGosta.Top := 17;
//    btnVsebinaGosta.Top := 42;
//    btnPayTV.Top := 67;
//    btnCNS.Top := 92;
//  end
//  else begin
//    Label2.Top := 8;
//    SumSob.Top := 8;
//    btnPodatGosta.Top := 29;
//    btnVsebinaGosta.Top := 57;
//    if CheckPYTV_prm=1 then
//      btnPayTV.Top := 85;
//    if CheckCNS_prm=1 then
//      btnCNS.Top := 85;
//  end;

  if MsSQL then begin
    sqlJaGosti.SQL.Text := sqlJaG_MsSQL.SQL.Text;
    sqlNeGosti.SQL.Text := sqlNeG_MsSQL.SQL.Text;
    sqlJaGosti_S.SQL.Text := sqlJaG_MsSQL.SQL.Text;
    sqlNeGosti_S.SQL.Text := sqlNeG_MsSQL.SQL.Text;
  end;

  btnSpremembeS.Visible := FormSpremembe_prm;
  btnZamenjaj.Visible := false;//Recepcija_prm = 'BLED_GHT';

  btnprintPrijavnica.Visible := PrintObrazec_prm;
  btnPrijavnica.Visible := SAVA_Tocka_prm;
  btnPZopomba.Visible := SAVA_Tocka_prm;

  if Recepcija_prm='HIT' then
    edOpomba.MaxLength := 150;

  edOpomba.ReadOnly := g_ModulOpombe;


  if Prij_Dokument_prm then begin
//    pnlPodatkiGosta.Height := 162;
    Label36.Visible := true;
    DBLookupComboBox1.Visible := true;
    DBText4.Visible := true;
  end
  else begin
    pnlPodatki.Height := pnlPodatki.Height-30;
    Label36.Visible := false;
    DBLookupComboBox1.Visible := false;
    DBText4.Visible := false;
  end;
  pnlrez.Enabled:=true;
  btnVoucher.Visible := TiskajVoucher_prm;
  btnMiniBar.Visible := Facility;
  btnKuponi.Visible := TiskajAkcija_prm;
  btnRampe.Visible := Rampe_prm;
  btnRampe.Caption := RampeCaption_prm;
  btnObroki.Visible := Kuhinja_NOVO_prm and ObrokiPrem_prm;

  btnTB.Visible := TB_prm;
  pnlRez_KK.Visible := Obdelaj_SixPay_prm and Rezerviraj_SixPay_prm;
end;

procedure TfrmPodatkiSobe.FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  case key of
    VK_ESCAPE : begin
                  key:=0;
                  if pnlOpomba.Visible
                    then pnlOpomba.Visible := false
                    else btnCancel.Click;
                end;
  end;
end;

procedure TfrmPodatkiSobe.sqlGostiCalcFields(DataSet: TDataSet);
var
  Prva,VecSob : boolean;
  PogId : Integer;
begin
  if (not AutoCalcG) OR Inicializacija then exit;

  PogId := 0;

  if sqlGostiREZERVACIJA_ID.AsInteger <> 0 then begin
    try
      dmSQL.Query(KonvertSQL.Prevedi_SQL(
                  'select REZERVACIJA.POGODBA_ID, REZERVACIJA.NAR_PARTNER_ID, PARTNER.NAZIV, PLACILO.TIP_PLACILO,REZERVACIJA.DOKUMENT '+
                  'from REZERVACIJA '+
                      ' left outer join REZERV_DOLOCILA on REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID '+
                                                     ' and REZERV_DOLOCILA.DOLOCILO_ID = '+IntToStr(sqlGostiPOSTAVKA_ID.AsInteger) +
                      ' left outer join PLACILO on REZERVACIJA.PLACILO_ID=PLACILO.TIP_PLACILO_ID '+
                      ' left outer join PARTNER on PARTNER.PARTNER_ID = coalesce(REZERV_DOLOCILA.NAR_PARTNER_ID,REZERVACIJA.NAR_PARTNER_ID) '+
                  'where REZERVACIJA.REZERVACIJA_ID='+IntToStr(sqlGostiREZERVACIJA_ID.AsInteger)), 'dbRecepc');

      if not dmSQL.Prazno AND ((Trim(dmSQL.SQL.FieldByName('NAZIV').AsString)<>'')OR
                               (Trim(dmSQL.SQL.FieldByName('TIP_PLACILO').AsString)<>'')OR
                               (Trim(dmSQL.SQL.FieldByName('DOKUMENT').AsString)<>''))  then begin
        sqlGosti['Placilo'] := Trim(dmSQL.SQL.FieldByName('NAZIV').AsString) + ' ' +
                               Trim(dmSQL.SQL.FieldByName('TIP_PLACILO').AsString) + ' ' +
                               Trim(dmSQL.SQL.FieldByName('DOKUMENT').AsString);
        PogId := dmSQL.SQL.FieldByName('POGODBA_ID').AsInteger;
      end;


      if AvansJeRacun_prm then
        dmSQL.Query(KonvertSQL.Prevedi_SQL(
                              'select sum(KOLICINA*CENA_SIT) as ZNESEK from RACUN_STORITVE '+
                              ' where VEZA_ID in (select RACUN_ID from RACUNI_PLACILA '+
                                                 ' where STATUS<>3 '+
                                                   ' and RACUN_ID<>0 '+
                                                   ' and REZERVACIJA_ID='+IntToStr(sqlGostiREZERVACIJA_ID.AsInteger)+')'+
                              ' and STATUS<>3'), 'dbRecepc')
      else begin
        if PogId <> 0 then
          dmSQL.Query(KonvertSQL.Prevedi_SQL(
                      'select PLACILO.TIP_PLACILO, sum(RACUNI_PLACILA.DEVIZNI_ZNESEK) as ZNESEK, VALUTA.OZNAKA '+
                      'from RACUNI_PLACILA,PLACILO,VALUTA '+
                      'where RACUNI_PLACILA.TIP_PLACILO_ID=PLACILO.TIP_PLACILO_ID '+
                       ' and RACUNI_PLACILA.VALUTA_ID=VALUTA.VALUTA_ID '+
                       ' and RACUNI_PLACILA.RACUN_ID=0 '+
                       ' and RACUNI_PLACILA.STATUS<>3 '+
                       ' and (RACUNI_PLACILA.REZERVACIJA_ID='+IntToStr(sqlGostiREZERVACIJA_ID.AsInteger)+
                       '   or RACUNI_PLACILA.POGODBA_ID='+IntToStr(PogId)+')'+
                      ' group by PLACILO.TIP_PLACILO,VALUTA.OZNAKA'), 'dbRecepc')
        else
          dmSQL.Query(KonvertSQL.Prevedi_SQL(
                      'select PLACILO.TIP_PLACILO, sum(RACUNI_PLACILA.DEVIZNI_ZNESEK) as ZNESEK, VALUTA.OZNAKA '+
                      'from RACUNI_PLACILA,PLACILO,VALUTA '+
                      'where RACUNI_PLACILA.TIP_PLACILO_ID=PLACILO.TIP_PLACILO_ID '+
                       ' and RACUNI_PLACILA.VALUTA_ID=VALUTA.VALUTA_ID '+
                       ' and RACUNI_PLACILA.RACUN_ID=0 '+
                       ' and RACUNI_PLACILA.STATUS<>3 '+
                       ' and RACUNI_PLACILA.REZERVACIJA_ID='+IntToStr(sqlGostiREZERVACIJA_ID.AsInteger)+
                      ' group by PLACILO.TIP_PLACILO,VALUTA.OZNAKA'), 'dbRecepc');
      end;

      if not dmSQL.Prazno then begin   { PAZI NA VEC VRSTIC }
        if AvansJeRacun_prm then
          sqlGosti['Avans'] := FormatFloat('###,###,##0.00',dmSQL.SQL.FieldByName('ZNESEK').AsFloat)
        else
          sqlGosti['Avans'] := Trim(dmSQL.SQL.FieldByName('TIP_PLACILO').AsString) + '   ' +
                               FormatFloat('###,###,##0.00',dmSQL.SQL.FieldByName('ZNESEK').AsFloat)+ ' ' +
                               Trim(dmSQL.SQL.FieldByName('OZNAKA').AsString);
      end;

//      if Trim(sqlGostiAvans.AsString) <> '' then begin
        dmSQL.Query(KonvertSQL.Prevedi_SQL(
                    'select DISTINCT PREMESTITEV.PROSTOR_ID '+
                    'from PRIJAVA,PREMESTITEV '+
                    'where PRIJAVA.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID '+
                     ' and PREMESTITEV.VRSTA_STORITVE=3 '+
                     ' and PREMESTITEV.STATUS='+#39+'A'+#39+
                     ' and PRIJAVA.PRIJAVLJEN='+#39+'D'+#39+
                     ' and PRIJAVA.REZERVACIJA_ID='+IntToStr(sqlGostiREZERVACIJA_ID.AsInteger)+
                    ' order by PREMESTITEV.PROSTOR_ID'), 'dbRecepc');

        VecSob := false;
        if (not dmSQL.Prazno) then begin
//          sqlGosti['Veza'] :=  'Avans je vezan na veè sob: ';
          sqlGosti['Veza'] :=  'Rezervacija je vezana na sobe: ';
          Prva := true;

          while not dmSQL.SQL.EOF do begin

            if (sqlGostiSOBA.AsInteger <> dmSQL.SQL.FieldByName('PROSTOR_ID').AsInteger) then
              VecSob := true;

            if Prva then
              sqlGosti['Veza'] := sqlGosti['Veza'] + IntToStr(dmSQL.SQL.FieldByName('PROSTOR_ID').AsInteger)
            else
              sqlGosti['Veza'] := sqlGosti['Veza'] + ', '+ IntToStr(dmSQL.SQL.FieldByName('PROSTOR_ID').AsInteger);

            Prva := false;

            dmSQL.SQL.Next
          end;

        end;
        if not VecSob then
          sqlGosti['Veza'] := '';

//      end;
    except
    end;
  end;
end;

procedure TfrmPodatkiSobe.btnTiskajClick(Sender: TObject);
begin
  try
    if QRSaldoSobe = nil then begin
      QRSaldoSobe:=TQRSaldoSobe.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRSaldoSobe');
      Prevedi_formo(18, QRSaldoSobe);
    end;

    TiskajSaldoSobe;
  finally
    QRSaldoSobe.Free;
    QRSaldoSobe:=Nil;
  end;
end;

procedure TfrmPodatkiSobe.btnPodatGostaClick(Sender: TObject);
var
  OK : boolean;
begin
  dmGosti.aktivengost:=sqlGostiGOST.Value;
  dmGosti.tblgosti.Close;
  dmGosti.tblgosti.Open;

  dlgGosti.IzPrijave := true;
  OK := dlgGosti.spreminjanje;
  if OK OR HIT_GOST_prm then begin
    sqlGosti.Close;
    sqlGosti.Open;
  end;
end;

procedure TfrmPodatkiSobe.btnVsebinaGostaClick(Sender: TObject);
var Obrat_save,Obrat : integer;
    st_gosta : double;
begin
  try
    if frmZgodovinaGosta = nil then begin
      frmZgodovinaGosta:=TfrmZgodovinaGosta.create(self);
      Prevedi_formo(18, frmZgodovinaGosta);
    end;

    st_gosta := sqlGostiGOST.Value;
    frmZgodovinaGosta.ObdelajZgodovinoGosta(st_gosta);

  finally
    frmZgodovinaGosta.Free;
    frmZgodovinaGosta:=Nil;
  end;

{  try
    if DlgDodatneStoritve = nil then begin
       DlgDodatneStoritve:=TDlgDodatneStoritve.create(self);
       Prevedi_formo(11, DlgDodatneStoritve);
    end;

    Obrat_save := TekociObrat;
    if Recepcija_prm='HIT' then
      Obrat := TekociObrat
    else
      Obrat := 0;
    st_gosta := sqlGostiGOST.Value;
    if ListaPrijavGosta(Obrat,st_gosta,Tekocaprijava,TekociObrat) then begin
      TekocaValuta:=VodilnaValuta_prm;
      DatumCenika  := DatumAktualnegaCenika(TekociObrat);
      DlgDodatneStoritve.IzpisDodatnih:=False;
      DlgDodatneStoritve.Showmodal;
    end;
    TekociObrat := Obrat_save;

  finally
    DlgDodatneStoritve.Free;
    DlgDodatneStoritve:=Nil;
  end;  }
end;

procedure TfrmPodatkiSobe.btnPayTVClick(Sender: TObject);
begin
  if btnPayTV.Visible and btnPayTV.Enabled then begin

    if cbVsiGosti.Checked then
      sqlGosti.First;
    TekocaPrijava:=sqlGostiPRIJAVA.AsInteger;

    try
      if frmMailToPayTV = nil then begin
        frmMailToPayTV:=TfrmMailToPayTV.create(self);
        Prevedi_formo(18, frmMailToPayTV);
      end;

      frmMailToPayTV.SporociloToPayTV(SobaId,ObratId,TekocaPrijava, sqlGostiSKUPINA_ID.AsInteger,sqlGostiREZERVACIJA_ID.AsInteger);

    finally
      frmMailToPayTV.Free;
      frmMailToPayTV:=Nil;
    end;

    OznaciPayTV;
  end;
end;

procedure TfrmPodatkiSobe.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  try
    if frmPrenos.Visible then
      frmPrenos.Close;

//    if g_ModulOpombe AND dlgOpombe.Visible then
//      dlgOpombe.Close;

  except
  end;
end;

procedure TfrmPodatkiSobe.btnPrenosClick(Sender: TObject);
begin
  PrenosStoritve;
end;


procedure TfrmPodatkiSobe.OznaciPayTV;

  function SporociloOddano : boolean;
  begin
    Result := false;

    dmSQL.Query('select PRIJAVLJEN from TELPRIJ'+
                  ' where (PRIJAVLJEN = '+#39+'A'+#39+' or PRIJAVLJEN = '+#39+'X'+#39+')'+
                    ' and OBRAT_ID='+IntToStr(ObratId)+
                    ' and PROSTOR_ID='+IntToStr(SobaID), 'dbRecepc');

    Result := (not dmSQL.Prazno) AND
              ((dmSQL.SQL.FieldByName('PRIJAVLJEN').AsString = 'A') OR
               (dmSQL.SQL.FieldByName('PRIJAVLJEN').AsString = 'X'));
  end;

begin
  if btnPayTV.Visible then begin
    if SporociloOddano then begin
      btnPayTV.Caption := 'Pay TV     ';
      btnPayTV.Font.Color := clRed;
      btnPayTV.Font.Style := [fsBold];
    end
    else begin
      btnPayTV.Caption := 'Pay TV         ';
      btnPayTV.Font.Color := clWindowText;
      btnPayTV.Font.Style := [];
    end;
  end;
end;

procedure TfrmPodatkiSobe.btnBujenjeClick(Sender: TObject);
begin
  try
    if frmBujenje = nil then
       frmBujenje:=TfrmBujenje.create(self);
    if frmDodajBujenje = nil then
       frmDodajBujenje:=TfrmDodajBujenje.create(self);
    Prevedi_formo(18, frmBujenje);
    Prevedi_formo(18, frmDodajBujenje);

    dmBelezke.TekociObrat := TekociObrat;
    frmBujenje.ObdelajBujenje(SobaId);
  finally
    frmBujenje.Free;
    frmBujenje:=Nil;
    frmDodajBujenje.Free;
    frmDodajBujenje:=Nil;
  end;
end;

procedure TfrmPodatkiSobe.btnCNSClick(Sender: TObject);
begin
  try
    if frmCNS = nil then begin
      frmCNS:=TfrmCNS.create(self);
      Prevedi_formo(18, frmCNS);
    end;

    frmCNS.PrikaziVrednostiCNS(SobaId,TekociObrat);
  finally
    frmCNS.Free;
    frmCNS:=Nil;
  end;
end;

procedure TfrmPodatkiSobe.btnKljucClick(Sender: TObject);
var
  P_Id : LongInt;
  K1, K2 : boolean;
begin
  if MessageDlg(PrevedenTekst('Ponovna izdelava kljuèev sobe?'),mtConfirmation,[mbYes,mbNo],0)=mrYes then begin
    if cbVsiGosti.Checked then begin

      AutoCalcG := false;
      P_Id := sqlGostiPRIJAVA.AsInteger;
      sqlGosti.DisableControls;

      sqlGosti.First;
      while not sqlGosti.EOF do begin

        if (sqlGostiPRIJ_ODJ.AsString='D') then begin
          dmKartPrij.SaltoCancel := true;
          if SpremeniGostaKartPrijOK(TekociObrat,sqlGostiPRIJAVA.AsInteger,
                                     sqlGostiGOST.AsFloat, sqlGostiSKUPINA_ID.AsInteger,
                                     sqlGostiSOBA.AsInteger, sqlGostiSOBA.AsInteger, cdsStor_prikazCENIK_AI.AsInteger,
                                     sqlGostiIMEGOSTA.AsString,cdsStor_prikazNAZIV.AsString,
                                     sqlGostiPRIHOD.AsDateTime,sqlGostiODHOD.AsDateTime,
                                     sqlGostiTIP_GOST_ID.AsInteger,sqlGostiPLACILO_ID.AsInteger, K1, K2) then begin
  //          if SifChipKart_prm<>0 then
  //            PrenesiChipKarticoGostu(false, 1, SifChipKart_prm);
  //          if K2 AND (SifChipKart2_prm<>0) then
  //            PrenesiChipKarticoGostu(false, 2, SifChipKart2_prm);
          end;
          dmKartPrij.SaltoCancel := false;
        end;

        sqlGosti.Next;
      end;

      Inicializacija := false;
      AutoCalcG := true;

      sqlGosti.Locate('PRIJAVA',P_Id,[]);
      sqlGosti.EnableControls;
    end

    else begin
      if (sqlGostiPRIJ_ODJ.AsString='D') then begin
        dmKartPrij.SaltoCancel := true;
        if SpremeniGostaKartPrijOK(TekociObrat,sqlGostiPRIJAVA.AsInteger,
                                   sqlGostiGOST.AsFloat, sqlGostiSKUPINA_ID.AsInteger,
                                   sqlGostiSOBA.AsInteger, sqlGostiSOBA.AsInteger, cdsStor_prikazCENIK_AI.AsInteger,
                                   sqlGostiIMEGOSTA.AsString,cdsStor_prikazNAZIV.AsString,
                                   sqlGostiPRIHOD.AsDateTime,sqlGostiODHOD.AsDateTime,
                                   sqlGostiTIP_GOST_ID.AsInteger,sqlGostiPLACILO_ID.AsInteger, K1, K2) then begin
  //          if SifChipKart_prm<>0 then
  //            PrenesiChipKarticoGostu(false, 1, SifChipKart_prm);
  //          if K2 AND (SifChipKart2_prm<>0) then
  //            PrenesiChipKarticoGostu(false, 2, SifChipKart2_prm);
        end;
        dmKartPrij.SaltoCancel := false;
      end;
    end;
  end;
end;

procedure TfrmPodatkiSobe.btnKuponiClick(Sender: TObject);
begin
  PrikaziAkcija_kuponi(0);
end;

procedure TfrmPodatkiSobe.PrikaziAkcija_kuponi(Id : integer);
var
  P_Id : LongInt;
  Prijave : string;
begin
  if cbVsiGosti.Checked then begin

    AutoCalcG := false;
    P_Id := sqlGostiPRIJAVA.AsInteger;
    sqlGosti.DisableControls;

    Prijave := '';

    sqlGosti.First;
    while not sqlGosti.EOF do begin

      if Prijave<>'' then
        Prijave := Prijave + ',';
      Prijave := Prijave + IntToStr(sqlGostiPRIJAVA.AsInteger);

      sqlGosti.Next;
    end;

    AutoCalcG := true;
    sqlGosti.Locate('PRIJAVA',P_Id,[]);
    sqlGosti.EnableControls;

//    Inicializacija := false;
    AutoCalcG := true;

  end
  else
    Prijave := IntToStr(sqlGostiPRIJAVA.AsInteger);

  if Id=1 then begin

    dmsql.Query('select PRIJAVA_ID from AKCIJA_KUPONI '+
                ' where PRIJAVA_ID in ('+Prijave+')','DBRECEPC');
    if (not dmSQL.Prazno) then begin
      btnKuponi.Caption := AnsiUpperCase(btnKuponi.Caption);
      btnKuponi.Font.Color := $0000B000;
      btnKuponi.Font.Style := [fsBold];
    end
    else begin
      btnKuponi.Caption := Copy(btnKuponi.Caption,1,1) + AnsiLowerCase(Copy(btnKuponi.Caption,2,Length(btnKuponi.Caption)-1));
      btnKuponi.Font.Color := clWindowText;
      btnKuponi.Font.Style := [];
    end;

  end
  else
    Lista_Akcija_kuponi(Prijave);

end;

procedure TfrmPodatkiSobe.btnRampeClick(Sender: TObject);
begin
  dmsql.Query('select * from RAMPE '+
              ' where PRIJAVA_ID = '+IntToStr(sqlGostiPRIJAVA.AsInteger), 'dbRecepc');
  if (not dmSQL.Prazno) then begin

    dlgPalisada.Rampa_Novi := false;
    dlgPalisada.RampaAi := dmSQL.SQL.FieldByName('RAMPE_AI').AsInteger;
    dlgPalisada.ObratId := TekociObrat;
    dlgPalisada.RezervacijaId := 0;
    dlgPalisada.RacunId := 0;
    dlgPalisada.PrijavaId := sqlGostiPRIJAVA.AsInteger;
    dlgPalisada.daturaod := dmSQL.SQL.FieldByName('DATUMURA_OD').AsDateTime;
    dlgPalisada.daturado := dmSQL.SQL.FieldByName('DATUMURA_DO').AsDateTime;
    dlgPalisada.RegTablice := dmSQL.SQL.FieldByName('REGTABLICE').AsString;
    dlgPalisada.StoritevId := dmSQL.SQL.FieldByName('STORITEV_ID').AsInteger;
    dlgPalisada.TipProstorId := TipProstoraSobe(TekociObrat,sqlGostiSOBA.AsInteger);
    dlgPalisada.ProstorId := sqlGostiSOBA.AsInteger;

  end
  else begin

    dlgPalisada.Rampa_Novi := true;
    dlgPalisada.RampaAi := 0;
    dlgPalisada.ObratId := TekociObrat;
    dlgPalisada.RezervacijaId := 0;
    dlgPalisada.RacunId := 0;
    dlgPalisada.PrijavaId := sqlGostiPRIJAVA.AsInteger;
    dlgPalisada.daturaod := sqlGostiPRIHOD.AsDateTime;
    dlgPalisada.daturado := sqlGostiODHOD.AsDateTime + StrToTime('23:59:00');
    dlgPalisada.RegTablice := '';
    dlgPalisada.StoritevId := 0;
    dlgPalisada.TipProstorId := TipProstoraSobe(TekociObrat,sqlGostiSOBA.AsInteger);
    dlgPalisada.ProstorId := sqlGostiSOBA.AsInteger;

  end;

  dlgPalisada.ShowModal;
end;

procedure TfrmPodatkiSobe.PrikaziRampe(Id : integer);
var
  P_Id : LongInt;
  Prijave : string;
begin
  if cbVsiGosti.Checked then begin

    AutoCalcG := false;
    P_Id := sqlGostiPRIJAVA.AsInteger;
    sqlGosti.DisableControls;

    Prijave := '';

    sqlGosti.First;
    while not sqlGosti.EOF do begin

      if Prijave<>'' then
        Prijave := Prijave + ',';
      Prijave := Prijave + IntToStr(sqlGostiPRIJAVA.AsInteger);

      sqlGosti.Next;
    end;

    AutoCalcG := true;
    sqlGosti.Locate('PRIJAVA',P_Id,[]);
    sqlGosti.EnableControls;

//    Inicializacija := false;
    AutoCalcG := true;

  end
  else
    Prijave := IntToStr(sqlGostiPRIJAVA.AsInteger);

  if Id=1 then begin

    dmsql.Query('select count(PRIJAVA_ID) cnt from RAMPE '+
                ' where PRIJAVA_ID in ('+Prijave+')','DBRECEPC');
    if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('CNT').AsInteger>0) then begin
      if Pos(' ',btnRampe.Caption)<>0 then
        btnRampe.Caption := Trim(Copy(btnRampe.Caption,1,Pos(' ',btnRampe.Caption)));
//      btnRampe.Caption := AnsiUpperCase(btnRampe.Caption);

      if dmSQL.SQL.FieldByName('CNT').AsInteger > 1 then
        btnRampe.Caption := btnRampe.Caption + ' (' + dmSQL.SQL.FieldByName('CNT').AsString + ')';

      btnRampe.Font.Color := $0000B000;
      btnRampe.Font.Style := [fsBold];
    end
    else begin
      if Pos(' ',btnRampe.Caption)<>0 then
        btnRampe.Caption := Trim(Copy(btnRampe.Caption,1,Pos(' ',btnRampe.Caption)));

//      btnRampe.Caption := Copy(btnRampe.Caption,1,1) + AnsiLowerCase(Copy(btnRampe.Caption,2,Length(btnRampe.Caption)-1));
      btnRampe.Font.Color := clWindowText;
      btnRampe.Font.Style := [];
    end;

  end;

end;


procedure TfrmPodatkiSobe.edPosrednikKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var st_gosta : double;
    drzava : integer;
    naziv,naslov,kraj,rojen,opomba,spol,Tekst : string;
    Novi : boolean;

  procedure NoviPosrednik;
  begin
    dmsql.exec('insert into PRIJAVA_POSREDNIK (PRIJAVA_ID,REZERVACIJA_ID,GOST_ID)'+
               ' values ('+ IntToStr(TekocaPrijava) +','+
                            IntToStr(0) +','+
                            FloatToStr(st_gosta) + ')','DBRECEPC');
  end;

  procedure UpdatePosrednik;
  begin
    dmsql.exec('update PRIJAVA_POSREDNIK set GOST_ID='+FloatToStr(st_gosta)+
                ' where PRIJAVA_ID='+IntToStr(TekocaPrijava),'DBRECEPC');
  end;

  procedure DeletePosrednik;
  begin
    dmsql.exec('delete from PRIJAVA_POSREDNIK where PRIJAVA_ID='+IntToStr(TekocaPrijava),'DBRECEPC');
  end;

  procedure PodatkiPosrednika;
  begin
    dmSQL.Query('select PRIJAVA_POSREDNIK.GOST_ID, GOST.NAZIV '+
                 ' from PRIJAVA_POSREDNIK, GOST '+
                ' where PRIJAVA_POSREDNIK.GOST_ID = GOST.GOST_ID '+
                  ' and PRIJAVA_POSREDNIK.PRIJAVA_ID = '+IntToStr(TekocaPrijava), 'dbRecepc');

    if (not dmSQL.Prazno) then begin
      dmGosti.aktivengost:=dmSQL.SQL.FieldByName('GOST_ID').Value;
      dmGosti.tblgosti.Close;
      dmGosti.tblgosti.Open;
      dlgGosti.IzPrijave := true;
      DlgGosti.Spreminjanje;
    end;
  end;

begin
  if cbVsiGosti.Checked then
    sqlGosti.First;
  TekocaPrijava:=sqlGostiPRIJAVA.AsInteger;

  case key of
    VK_F4     : if edPosrednik.Text <> '' then
                  PodatkiPosrednika;

    VK_F2     : begin
                  key:=0;
                  Novi := edPosrednik.Text = '';
                  if ListaVsehGostov(st_gosta,naziv, naslov,kraj,rojen,opomba,drzava,spol) then begin
                    if Novi then begin
                      edPosrednik.Text := naziv;
                      NoviPosrednik;
                    end
                    else begin
                      if Prevedi_prm then
                        Tekst := 'Potvrdi promjeno posrednika!'
                      else
                        Tekst := 'Potrdi zamenjavo posrednika!';

                      if MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrYes then begin
                        edPosrednik.Text := naziv;
                        UpdatePosrednik;
                      end;
                    end;
                  end;
                end;
    VK_DELETE : begin
                  key:=0;
                  if edPosrednik.Text <> '' then begin
                    if Prevedi_prm then
                      Tekst := 'Potvrdi brisanje posrednika!'
                    else
                      Tekst := 'Potrdi brisanje posrednika!';

                    if MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrYes then begin
                      edPosrednik.Text := '';
                      DeletePosrednik;
                    end;
                  end;
                end;
  end;
end;

procedure TfrmPodatkiSobe.edDokumentKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  Novi : boolean;
  Tekst : string;

  procedure ObdelajPlacilo;
  begin
    with dmPlacilaRez do begin
      sqlPlacila.Close;
      sqlPlacila.paramByName('Rez').AsInteger:=-TekocaPrijava;
      sqlPlacila.Open;

      if Novi then begin
        sqlPlacila.Insert;
        sqlPlacila['REZERVACIJA_ID'] := -TekocaPrijava;

        frmPlacilaRez.DodajanjePlacila;
      end
      else
        frmPlacilaRez.SpreminjanjePlacila;

      sqlPlacila.Close;
      sqlPlacila.Open;

      if not (sqlPlacila.EOF AND sqlPlacila.BOF) then
        edDokument.Text := Trim(sqlPlacilaNaziv_placila.AsString) + '  ' +
                           Trim(sqlPlacilaPartner.AsString) + '   ' +
                           FormatFloat('###,###,##0.00',sqlPlacilaZNESEK.AsFloat)+ ' ' +
                           Trim(sqlPlacilaValuta.AsString)
      else
        edDokument.Text := '';
    end;
  end;

  procedure DeletePlacila;
  begin
    dmsql.exec('delete from RACUNI_PLACILA where REZERVACIJA_ID='+IntToStr(-TekocaPrijava),'DBRECEPC');
  end;

begin
  if cbVsiGosti.Checked then
    sqlGosti.First;
  TekocaPrijava:=sqlGostiPRIJAVA.AsInteger;

  case key of
    VK_F2     : begin
                  key:=0;
                  Novi := edDokument.Text = '';

                  ObdelajPlacilo;
                end;
    VK_DELETE : begin
                  key:=0;
                  if edDokument.Text <> '' then begin
                    if Prevedi_prm then
                      Tekst := 'Potvrdi brisanje uplate!'
                    else
                      Tekst := 'Potrdi brisanje plaèila!';

                    if MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrYes then begin
                      edDokument.Text := '';
                      DeletePlacila;
                    end;
                  end;
                end;
  end;
end;

procedure TfrmPodatkiSobe.btnTiskajGostiClick(Sender: TObject);
var
  Save_ch : boolean;
begin
  try
    if QRStoritveGostov = nil then begin
      QRStoritveGostov:=TQRStoritveGostov.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRStoritveGostov');
      Prevedi_formo(18, QRStoritveGostov);
    end;

    Save_ch := cbVsiGosti.Checked;
    cbVsiGosti.Checked := false;

    TiskajStoritveGostovSobe;

    cbVsiGosti.Checked := Save_ch;
  finally
    QRStoritveGostov.Free;
    QRStoritveGostov:=Nil;
  end;
end;

procedure TfrmPodatkiSobe.btnSpremembeSClick(Sender: TObject);
var
  P_Id : LongInt;
  PrijavaId,PremestitevId:integer;
  curRec, topRec, focRec :Integer;
begin
  curRec := grdStoritve1_tv.DataController.RecNo;
  topRec := grdStoritve1_tv.Controller.TopRecordIndex;
  focRec := grdStoritve1_tv.Controller.FocusedRowIndex;

  if btnSpremembeS.Enabled AND (cdsStor_prikaz.fieldbyname('VRSTA_STORITVE').asinteger >= 5) then begin

    SpremembaDS := true;
    PozorObr := true;
    btnSpremStorClick(self);
    SpremembaDS := false;
    PozorObr := false;


  end
  else begin

    try
      if frmSprememba = nil then begin
        frmSprememba:=TfrmSprememba.create(self);
        KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmSprememba');
        Prevedi_formo(18, frmSprememba);
      end;

      if cbVsiGosti.Checked AND (sqlGostiPRIJAVLJEN.AsString='N') then begin
        repeat
          sqlGosti.Next;
        until sqlGosti.EOF OR (sqlGostiPRIJAVLJEN.AsString<>'N');
      end;


      if cdsStor_prikazVRSTA_STORITVE.AsInteger in [3,4] then begin
        if (cdsStor_prikazPRIJAVA_ID.AsInteger<>sqlGostiPRIJAVA.AsInteger) {OR (cdsStor_prikazAktivna.AsString<>'A')} then begin
          sqlGosti.Locate('PRIJAVA',cdsStor_prikazPRIJAVA_ID.AsInteger,[]);
  //        cdsStor_prikaz.Locate('PRIJAVA_ID;VRSTA_STORITVE;STATUS',
  //                   VarArrayOf([sqlGostiPRIJAVA.AsInteger,cdsStor_prikazVRSTA_STORITVE.AsInteger,'A']),[]);
        end;
      end
      else
        cdsStor_prikaz.Locate('PRIJAVA_ID;VRSTA_STORITVE;STATUS',
                     VarArrayOf([sqlGostiPRIJAVA.AsInteger,3,'A']),[]);

      P_Id := sqlGostiPRIJAVA.AsInteger;
      PrijavaId:=cdsStor_prikaz.fieldbyname('PRIJAVA_ID').asinteger;
      PremestitevId:=cdsStor_prikaz.fieldbyname('PREMESTITEV_ID').asinteger;


      if (cdsStor_prikazVRSTA_STORITVE.AsInteger in [3,4]) AND
         ( (sqlGostiPRIJAVLJEN.AsString = 'D') OR
           ((sqlGostiPRIJAVLJEN.AsString = 'N') AND (cdsStor_prikazRACUN_ID_PLACILO.AsInteger=0))
         ) then begin

        if frmSprememba.ShowModal = mrOK then begin
          if frmSprememba.Selitev_v_sobo<>0 then begin
            sqlGosti.Close;
            sqlGosti.paramByName('Obrat').AsInteger:=ObratId;
            sqlGosti.paramByName('Soba').AsInteger:=frmSprememba.Selitev_v_sobo;
            sqlGosti.Open;
            sqlGosti.Locate('PRIJAVA',P_Id,[]);
            PostaviStoritve;
          end
          else begin
            sqlGosti.Close;
            sqlGosti.Open;
            sqlGosti.Locate('PRIJAVA',P_Id,[]);
            PostaviStoritve;
          end;
//          cdsStor_prikaz.Locate('PRIJAVA_ID;PREMESTITEV_ID',VarArrayOf([PrijavaId,PremestitevId]),[]);

        end;
      end;

    finally
      frmSprememba.Free;
      frmSprememba:=Nil;
    end;
  end;

  if (grdStoritve1_tv.DataController.RecordCount > 0) and (curRec > 0) and (grdStoritve1_tv.DataController.RecordCount >= curRec) then
  begin
    grdStoritve1_tv.Controller.FocusedRow.Selected := False;
    grdStoritve1_tv.DataController.RecNo := curRec;
    grdStoritve1_tv.Controller.TopRecordIndex := topRec;
    grdStoritve1_tv.Controller.FocusedRowIndex := focRec;
    grdStoritve1_tv.Controller.FocusedRow.Selected := True;
  end;

end;

procedure TfrmPodatkiSobe.edOpombaExit(Sender: TObject);
var
  Tekst : string;
  P_Id : LongInt;
begin
  if Prevedi_prm then
    Tekst := 'Potvrdi upis napomene!'
  else
    Tekst := 'Potrdi vpis opombe!';

  if edOpomba.Modified AND (MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrYes) then begin
    dmsql.exec('update PRIJAVA set OPOMBA='+#39+DvaApostrofa(edOpomba.Text)+#39+
                ' where PRIJAVA_ID='+IntToStr(sqlGostiPRIJAVA.AsInteger),'DBRECEPC');
    P_Id := sqlGostiPRIJAVA.AsInteger;
    sqlGosti.Close;
    sqlGosti.Open;
    sqlGosti.Locate('PRIJAVA',P_Id,[]);
  end
  else
    edOpomba.Text := sqlGostiOPOMBAPRIJ.AsString;
  edOpomba.Modified := false;
end;


procedure TfrmPodatkiSobe.PrikaziRacuneSobe(ID : integer);
var
  P_Id : LongInt;
  Prijave,HK_racuni : string;
begin
  if cbVsiGosti.Checked then begin

    AutoCalcG := false;
    P_Id := sqlGostiPRIJAVA.AsInteger;
    sqlGosti.DisableControls;

    Prijave := '';

    sqlGosti.First;
    while not sqlGosti.EOF do begin

      if Prijave<>'' then
        Prijave := Prijave + ',';
      Prijave := Prijave + IntToStr(sqlGostiPRIJAVA.AsInteger);

      sqlGosti.Next;
    end;

    AutoCalcG := true;
    sqlGosti.Locate('PRIJAVA',P_Id,[]);
    sqlGosti.EnableControls;

//    Inicializacija := false;
    AutoCalcG := true;

  end
  else
    Prijave := IntToStr(sqlGostiPRIJAVA.AsInteger);


  HK_racuni := '';

  if not MSSql then begin
    dmSQL.Query('select distinct POGODBA_ID from PREMESTITEV where VRSTA_STORITVE>=7 and PRIJAVA_ID in ('+Prijave+')', 'dbRecepc');

    while not dmSQL.SQL.EOF do begin

      if HK_racuni<>'' then
        HK_racuni := HK_racuni + ',';
      HK_racuni := HK_racuni + IntToStr(dmSQL.SQL.FieldByName('POGODBA_ID').AsInteger);

      dmSQL.SQL.Next
    end;
  end;

  case ID of
    1  : Lista_RacunovSobe_Gast(Prijave,HK_racuni,0);
    2  : Lista_RacunovSobe_Gast(Prijave,HK_racuni,1);
    else Lista_RacunovSobe_Rec(Prijave);
  end;
end;

procedure TfrmPodatkiSobe.btnRacuniSobeClick(Sender: TObject);
begin
  if ShowRacuniSobe_prm OR CheckRacuniSobe_prm then begin
    //with Sender as TBitBtn do
    with Sender as TButton do
      popRacuni.Popup(frmPodatkiSobe.Left+btnRacuniSobe.Left,frmPodatkiSobe.Top+statusbar1.Top-54);
//      popRacuni.Popup(frmPodatkiSobe.Left+pnlPrintRacuni.Left+Left+10,frmPodatkiSobe.Top+pnlFunkcijeSpodaj.Top-24);
  end
  else
    PrikaziRacuneSobe(0);
end;

procedure TfrmPodatkiSobe.CheckRacuniSobe;
var
  P_Id : LongInt;
  Prijave,Stavek : string;
begin
  btnRacuniSobe.Font.Color := clWindowText;
  btnRacuniSobe.Font.Style := [];

  if CheckRacuniSobe_prm then begin

    if cbVsiGosti.Checked then begin

      AutoCalcG := false;
      P_Id := sqlGostiPRIJAVA.AsInteger;
      sqlGosti.DisableControls;

      Prijave := '';

      sqlGosti.First;
      while not sqlGosti.EOF do begin

        if Prijave<>'' then
          Prijave := Prijave + ',';
        Prijave := Prijave + IntToStr(sqlGostiPRIJAVA.AsInteger);

        sqlGosti.Next;
      end;

      AutoCalcG := true;
      sqlGosti.Locate('PRIJAVA',P_Id,[]);
      sqlGosti.EnableControls;

//      Inicializacija := false;
      AutoCalcG := true;

    end
    else
      Prijave := IntToStr(sqlGostiPRIJAVA.AsInteger);

    try
      {dmSQL.Query('select RACUNI.RACUN_ID from RACUNI '+
                  ' where RACUNI.PRIJAVA_ID in ('+Prijave+')', 'dbRecepc');}
      {dmSQL.Query('select RP.RACUN_ID from RACPLACI RP '+
                  ' where RP.PLACILO_ID = ' + IntToStr(GastPlacId_prm) +
                    ' and RP.GOST_PRIJAVA_ID in ('+Prijave+')', 'dbRecepc');}

      {dmSQL.Query(KonvertSQL.Prevedi_SQL(
                  'select sum(RS.ZNESEK * (1 - NVL(RS.CENA_NABAVNA,0)/100 ) * DECODE(R.PLACANO,0,0,RP.DELNI_ZNESEK/R.PLACANO)) AS ZNESEK '+
                   ' from RACPLACI RP, RACGLAVA R, RACPOZIC RS '+
                  ' where RP.RACUN_ID = RS.RACUN_ID '+
                    ' and RP.RACUN_ID = R.RACUN_ID '+
                    ' and RP.PLACILO_ID = ' + IntToStr(GastPlacId_prm) +
                    ' and RP.GOST_PRIJAVA_ID in ('+Prijave+')'), 'dbRecepc');}

      Stavek :=
        'select sum(ZNESEK) as ZNESEK from ( '+
        'select sum(RS.ZNESEK * (1 - ISNULL(RS.CENA_NABAVNA,0)/100 ) * CASE R.PLACANO WHEN 0 THEN 0 ELSE RP.DELNI_ZNESEK/R.PLACANO END ) AS ZNESEK '+
         ' from RACPLACI RP, RACGLAVA R, RACPOZIC RS '+
        ' where RP.RACUN_ID = RS.RACUN_ID '+
          ' and RP.RACUN_ID = R.RACUN_ID '+
          ' and RP.PLACILO_ID = ' + IntToStr(GastPlacId_prm) +
          ' and RP.GOST_PRIJAVA_ID in ('+Prijave+')';

      if CheckRacuniZDR_prm then
        Stavek := Stavek +
        ' union all '+
        'SELECT isnull(sum((Z2.VREDGOST * (CASE WHEN R.ZA_PLACILO = 0 THEN 0 ELSE (RP.ZNESEK_SIT/R.ZA_PLACILO) END))),0) AS ZNESEK '+
         ' FROM WEL_DOT.ZAKLANAL Z2, WEL_DOT.ZAKLJUCI Z1, WEL_DOT.RACUNI R, WEL_DOT.RACUNI_PLACILA RP, '+
              ' WEL_DOT.VRSTEPLACIL PL '+
        ' WHERE Z1.TIP_KNJ = Z2. TIP_KNJ '+
          ' AND Z1.STEV_KNJ = Z2.STEV_KNJ '+
          ' AND Z1.STEVGOST = R.STEV_KNJ '+
          ' AND R.STEV_KNJ = RP.STEV_KNJ '+
          ' AND RP.VRSTAPLACILA = PL.VRSTA_ID '+
          ' AND PL.KREDITNAK = ''R'' '+
          ' AND Z1.PRIJAVA_ID_REC IN ('+Prijave+')'+
          ' AND Z2.VREDGOST <> 0 '+
        ' union all '+
        'SELECT isnull(sum((Z2.VREDGOST * (CASE WHEN R.ZA_PLACILO = 0 THEN 0 ELSE (RP.ZNESEK_SIT/R.ZA_PLACILO) END))),0) AS ZNESEK '+
         ' FROM WEL_SMT.ZAKLANAL Z2, WEL_SMT.ZAKLJUCI Z1, WEL_SMT.RACUNI R, WEL_SMT.RACUNI_PLACILA RP, '+
              ' WEL_SMT.VRSTEPLACIL PL '+
        ' WHERE Z1.TIP_KNJ = Z2. TIP_KNJ '+
          ' AND Z1.STEV_KNJ = Z2.STEV_KNJ '+
          ' AND Z1.STEVGOST = R.STEV_KNJ '+
          ' AND R.STEV_KNJ = RP.STEV_KNJ '+
          ' AND RP.VRSTAPLACILA = PL.VRSTA_ID '+
          ' AND PL.KREDITNAK = ''R'' '+
          ' AND Z1.PRIJAVA_ID_REC IN ('+Prijave+')'+
          ' AND Z2.VREDGOST <> 0 '+
        ' union all '+
        'SELECT isnull(sum((Z2.VREDGOST * (CASE WHEN R.ZA_PLACILO = 0 THEN 0 ELSE (RP.ZNESEK_SIT/R.ZA_PLACILO) END))),0) AS ZNESEK '+
         ' FROM WEL_STR.ZAKLANAL Z2, WEL_STR.ZAKLJUCI Z1, WEL_STR.RACUNI R, WEL_STR.RACUNI_PLACILA RP, '+
              ' WEL_STR.VRSTEPLACIL PL '+
        ' WHERE Z1.TIP_KNJ = Z2. TIP_KNJ '+
          ' AND Z1.STEV_KNJ = Z2.STEV_KNJ '+
          ' AND Z1.STEVGOST = R.STEV_KNJ '+
          ' AND R.STEV_KNJ = RP.STEV_KNJ '+
          ' AND RP.VRSTAPLACILA = PL.VRSTA_ID '+
          ' AND PL.KREDITNAK = ''R'' '+
          ' AND Z1.PRIJAVA_ID_REC IN ('+Prijave+')'+
          ' AND Z2.VREDGOST <> 0 ';

      Stavek := Stavek + ') A ';

      dmSQL.Query(Stavek, 'dbRecepc');

      if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('ZNESEK').AsFloat<>0) then begin
        btnRacuniSobe.Font.Color := clRed;
        btnRacuniSobe.Font.Style := [fsBold];
      end;
      dmSQL.SQL.Close;
    except
    end;
  end;
end;

procedure TfrmPodatkiSobe.Recepcija1Click(Sender: TObject);
begin
  PrikaziRacuneSobe(0);
end;

procedure TfrmPodatkiSobe.Gastronomija1Click(Sender: TObject);
begin
  PrikaziRacuneSobe(1);
end;

procedure TfrmPodatkiSobe.GASTRONOMIJAPAKETI1Click(Sender: TObject);
begin
  PrikaziRacuneSobe(2);
end;

procedure TfrmPodatkiSobe.FormActivate(Sender: TObject);

  function ObstajaMiniBar(S_id : LongInt; DatOd : TDateTime) : boolean;
  begin
    Result := false;
    dmSQL.Query('select MB.MINIBAR_ID from MINIBAR MB '+
                ' where coalesce(MB.PRIJAVA_ID,0) = 0 '+
                  ' and MB.OBRAT_ID = '+IntToStr(TekociObrat)+
                  ' and MB.PROSTOR_ID = '+IntToStr(S_id)+
                  ' and MB.DATUM >= '+FormatSQLDate(DatOd), 'dbRecepc');
    Result := not dmSQL.Prazno;
  end;

begin
  if JeShow then begin
    if btnRacuniSobe.Font.Color = clRed then
      MessageDlg(PrevedenTekst('Pozor, obstaja gastro raèun s paketnimi storitvami!'),mtWarning,[mbOk],0);


    if Facility AND ObstajaMiniBar(sqlGostiSOBA.AsInteger,sqlGostiPRIHOD.AsDateTime) then begin
      if MessageDlg(PrevedenTekst('Pozor, obstajajo nerazporejene MINIBAR storitvami! Prikaži seznam?'),mtConfirmation,[mbYes,mbNo],0)=mrYes then
        btnMiniBarClick(self);
    end;


//    if g_ModulOpombe then
//      btnOpombaClick(Self);

    if g_ModulOpombe and g_Opombe_Rezervacije then
    begin
      Splitter1.Visible := true;
      pnlOpombeSoba.Width := 350;
      pnlOpombeSoba.Visible := True;
      LoadOpombe;
    end else
    begin
      Splitter1.Visible := false;
      pnlOpombeSoba.Visible := False;
    end;


    JeShow := false;
  end;
end;

procedure TfrmPodatkiSobe.StornoOdjaveInPrenos;
var
  Tekst : string;
  Soba,Obrat : LongInt;
begin
  if (sqlGostiPRIJ_ODJ.AsString<>'N') then Exit;


  if Prevedi_prm then
    Tekst := 'Potvrdi storno operacije ''Odjava gosta in prenos troškova'''
  else
    Tekst := 'Potrdi storniranje operacije ''Odjava gosta in prenos stroškov''';

  if MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrYes then begin

    TekocaPrijava := sqlGostiPRIJAVA.AsInteger;


    dmSQL.Query('select OBRAT_ID,PROSTOR_ID from PREMESTITEV '+
                ' where VRSTA_STORITVE=3 '+
                  ' and STATUS='+#39+'A'+#39+
                  ' and PRIJAVA_ID='+IntToStr(TekocaPrijava), 'dbRecepc');

    if (not dmSQL.Prazno) then begin
      Obrat := dmSQL.SQL.FieldByName('OBRAT_ID').Value;
      Soba := dmSQL.SQL.FieldByName('PROSTOR_ID').Value;


      dmsql.exec('update PRIJAVA set PRIJAVLJEN='+#39+'D'+#39+' where PRIJAVA_ID='+IntToStr(TekocaPrijava),'DBRECEPC');

      dmsql.exec('update PREMESTITEV set PRIJAVLJEN='+#39+'D'+#39+' where PRIJAVA_ID='+IntToStr(TekocaPrijava),'DBRECEPC');

      dmsql.exec('update KARTPRIJ set TIP_KART=coalesce(TIP_KART_STOP,'+#39+'R'+#39+') where PRIJAVA_ID='+IntToStr(TekocaPrijava),'DBRECEPC');

      dmsql.exec('update PROSTOR set STATUS_PROSTOR=1 where PROSTOR_ID='+IntToStr(Soba)+
                                                      ' and OBRAT_ID='+IntToStr(Obrat),'DBRECEPC');

      dmsql.exec('delete from PRIJAVA_ODJAVA where PRIJAVA_ID_ODJ='+IntToStr(TekocaPrijava),'DBRECEPC');

      dmKronologija.VpisiKronologijo(Tekociobrat,Tekocaoseba,now,
           'STORNO ODJAVA IN PRENOS, -P:'+IntToStr(TekocaPrijava)+
           ' -'+sqlGostiIMEGOSTA.AsString);

      if Prevedi_prm then
        Tekst := 'Radnja je završena!'
      else
        Tekst := 'Postopek je zakljuèen!';

      MessageDlg(PrevedenTekst(Tekst),mtWarning,[mbOk],0);
    end
    else begin
      if Prevedi_prm then
        Tekst := 'Greška u radnji!'
      else
        Tekst := 'Napaka v postopku!';
      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
    end;

    if PostaviGosteOK then
      PostaviStoritve
    else
      Close;

  end;
end;

procedure TfrmPodatkiSobe.SKUPINA_IDKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var prijava_id, sifra, skupinaId, rezId :integer;
    naziv, prijave:string;
    odg: Boolean;
begin
  case key of
    VK_F2 : begin
              Key:=0;
              if ListaPartnerjev(sifra,naziv) then
              begin
                if (sifra <> sqlGostiSKUPINA_ID.AsInteger) or
                   ((sifra = sqlGostiSKUPINA_ID.AsInteger) and cbVsiGosti.Checked and (sqlGosti.RecordCount > 1)) then
                begin
                  if (cbVsiGosti.Checked = False) or ((cbVsiGosti.Checked) and (sqlGosti.RecordCount = 1))
                    then odg := MessageDlg('Ali ste preprièani, da želite izbranemu gostu spremeniti PARTNERJA?',mtConfirmation,[mbYes,mbNo],0) = mrYes
                    else odg := True;

                  if odg then
                  begin
                    skupinaId := sqlGostiSKUPINA_ID.AsInteger;
                    rezId := sqlGostiREZERVACIJA_ID.AsInteger;

                    sqlGostiSKUPINA_ID.AsInteger := sifra;
                    dmsql.exec('UPDATE PRIJAVA SET SKUPINA_ID ='+IntToStr(sifra)+
                              ' WHERE PRIJAVA_ID=' + sqlGostiPRIJAVA.AsString,'DBRECEPC');
                    sqlGostiSKUPINA.AsString := naziv;

                    if cbVsiGosti.Checked then
                    begin
                      // Skupina
                      if (skupinaId > 0) and (rezId > 0) then
                      begin
                        if MessageDlg('Želite spremeniti PARTNERJA za celo skupino?',mtConfirmation,[mbYes,mbNo],0) = mrYes then
                        begin
                          prijava_id := sqlGostiPRIJAVA.AsInteger;
                          try
                            AutoCalcG := false;
                            sqlGosti.DisableControls;

                            prijave := '';

                            sqlGosti.First;
                            while not sqlGosti.EOF do begin

                              if prijave<>'' then
                                prijave := prijave + ',';
                              prijave := prijave + IntToStr(sqlGostiPRIJAVA.AsInteger);

                              if (sqlGostiSKUPINA_ID.AsInteger = skupinaId) and
                                 (sqlGostiREZERVACIJA_ID.AsInteger = rezId) then
                              begin
                                sqlGostiSKUPINA_ID.AsInteger := sifra;
                                sqlGostiSKUPINA.AsString := naziv;
                              end;

                              sqlGosti.Next;
                            end;

                            AutoCalcG := true;
                            sqlGosti.Locate('PRIJAVA',prijava_id,[]);

                            if prijave <> '' then
                            begin
                              dmsql.exec('UPDATE PRIJAVA SET SKUPINA_ID ='+IntToStr(sifra)+
                                         ' WHERE SKUPINA_ID=' + IntToStr(skupinaId) + ' AND REZERVACIJA_ID = ' + IntToStr(rezId) + ' AND PRIJAVA_ID <> ' + IntToStr(prijava_id),'DBRECEPC');
//                                         ' WHERE PRIJAVA_ID IN (' + prijave + ') AND SKUPINA_ID=' + IntToStr(skupinaId) + ' AND REZERVACIJA_ID = ' + IntToStr(rezId) + ' AND PRIJAVA_ID <> ' + IntToStr(prijava_id),'DBRECEPC');

                            end;
                          finally
                            sqlGosti.EnableControls;
                          end;

                        end;
                      end else
                      if (sqlGosti.RecordCount > 1) then
                      begin
                        if MessageDlg('Želite spremeniti PARTNERJA za celo sobo?',mtConfirmation,[mbYes,mbNo],0) = mrYes then
                        begin
                          prijava_id := sqlGostiPRIJAVA.AsInteger;
                          try
                            AutoCalcG := false;
                            sqlGosti.DisableControls;

                            prijave := '';

                            sqlGosti.First;
                            while not sqlGosti.EOF do begin

                              if prijave<>'' then
                                prijave := prijave + ',';
                              prijave := prijave + IntToStr(sqlGostiPRIJAVA.AsInteger);

                              sqlGostiSKUPINA_ID.AsInteger := sifra;
                              sqlGostiSKUPINA.AsString := naziv;

                              sqlGosti.Next;
                            end;

                            AutoCalcG := true;
                            sqlGosti.Locate('PRIJAVA',prijava_id,[]);

                            if prijave <> '' then
                            begin
                              dmsql.exec('UPDATE PRIJAVA SET SKUPINA_ID ='+IntToStr(sifra)+
                                         ' WHERE PRIJAVA_ID IN (' + prijave + ')','DBRECEPC');
                            end;
                          finally
                            sqlGosti.EnableControls;
                          end;
                        end;
                      end;
                    end;
                  end;
                end;
              end;
            end;
  else Key:=0;
  end;
end;


procedure TfrmPodatkiSobe.TIP_GOST_IDKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
var prijava_id, sifra, skupinaId, rezId :integer;
    naziv, prijave:string;
    odg: Boolean;
begin
  case key of
    VK_F2 : begin
              Key:=0;
              if ListaTipovGosta(ObratId,DrzavaId, sifra, naziv) then
              begin
                if (sifra <> sqlGostiTIP_GOST_ID.AsInteger) or
                   ((sifra = sqlGostiTIP_GOST_ID.AsInteger) and cbVsiGosti.Checked and (sqlGosti.RecordCount > 1)) then
                begin
                  if (cbVsiGosti.Checked = False) or ((cbVsiGosti.Checked) and (sqlGosti.RecordCount = 1))
                    then odg := MessageDlg('Ali ste preprièani, da želite izbranemu gostu spremeniti TIP GOSTA?',mtConfirmation,[mbYes,mbNo],0) = mrYes
                    else odg := True;

                  if odg then
                  begin
                    sqlGostiTIP_GOST_ID.AsInteger := sifra;
                    dmsql.exec('UPDATE PRIJAVA SET TIP_GOST_ID ='+IntToStr(sifra)+
                              ' WHERE PRIJAVA_ID=' + sqlGostiPRIJAVA.AsString,'DBRECEPC');
                    sqlGostiTIPGOSTA.AsString := naziv;
                    skupinaId := sqlGostiSKUPINA_ID.AsInteger;
                    rezId := sqlGostiREZERVACIJA_ID.AsInteger;

                    if cbVsiGosti.Checked then
                    begin
                      // Skupina
                      if (skupinaId > 0) and (rezId > 0) then
                      begin
                        if MessageDlg('Želite spremeniti TIP GOSTA za celo skupino?',mtConfirmation,[mbYes,mbNo],0) = mrYes then
                        begin
                          prijava_id := sqlGostiPRIJAVA.AsInteger;
                          try
                            AutoCalcG := false;
                            sqlGosti.DisableControls;

                            prijave := '';

                            sqlGosti.First;
                            while not sqlGosti.EOF do begin

                              if prijave<>'' then
                                prijave := prijave + ',';
                              prijave := prijave + IntToStr(sqlGostiPRIJAVA.AsInteger);

                              if (sqlGostiSKUPINA_ID.AsInteger = skupinaId) and
                                 (sqlGostiREZERVACIJA_ID.AsInteger = rezId) then
                              begin
                                sqlGostiTIP_GOST_ID.AsInteger := sifra;
                                sqlGostiTIPGOSTA.AsString := naziv;
                              end;

                              sqlGosti.Next;
                            end;

                            AutoCalcG := true;
                            sqlGosti.Locate('PRIJAVA',prijava_id,[]);

                            if prijave <> '' then
                            begin
                              dmsql.exec('UPDATE PRIJAVA SET TIP_GOST_ID ='+IntToStr(sifra)+
                                         ' WHERE SKUPINA_ID=' + sqlGostiSKUPINA_ID.AsString + ' AND REZERVACIJA_ID = ' + sqlGostiREZERVACIJA_ID.AsString + ' AND PRIJAVA_ID <> ' + IntToStr(prijava_id),'DBRECEPC');

                            end;
                          finally
                            sqlGosti.EnableControls;
                          end;

                        end;
                      end else
                      if (sqlGosti.RecordCount > 1) then
                      begin
                        if MessageDlg('Želite spremeniti TIP GOSTA za celo sobo?',mtConfirmation,[mbYes,mbNo],0) = mrYes then
                        begin
                          prijava_id := sqlGostiPRIJAVA.AsInteger;
                          try
                            AutoCalcG := false;
                            sqlGosti.DisableControls;

                            prijave := '';

                            sqlGosti.First;
                            while not sqlGosti.EOF do begin

                              if prijave<>'' then
                                prijave := prijave + ',';
                              prijave := prijave + IntToStr(sqlGostiPRIJAVA.AsInteger);

                              sqlGostiTIP_GOST_ID.AsInteger := sifra;
                              sqlGostiTIPGOSTA.AsString := naziv;

                              sqlGosti.Next;
                            end;

                            AutoCalcG := true;
                            sqlGosti.Locate('PRIJAVA',prijava_id,[]);

                            if prijave <> '' then
                            begin
                              dmsql.exec('UPDATE PRIJAVA SET TIP_GOST_ID ='+IntToStr(sifra)+
                                         ' WHERE PRIJAVA_ID IN (' + prijave + ')','DBRECEPC');
                            end;
                          finally
                            sqlGosti.EnableControls;
                          end;
                        end;
                      end;
                    end;
                  end;
                end;
              end;
            end;
  else Key:=0;
  end;
end;

procedure TfrmPodatkiSobe.TIP_PK_IDKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
var prijava_id, sifra, skupinaId, rezId:integer;
    naziv, prijave:string;
    odg: Boolean;
begin
  case key of
    VK_F2 : begin
              Key:=0;
              if ListaProdKanalov(ObratId,sqlGostiTIP_GOST_ID.AsInteger, sqlGostiTIP_PROGRAM_ID.AsInteger, sifra, naziv) then
              begin
                if (sifra <> sqlGostiTIP_PK_ID.AsInteger) or
                   ((sifra = sqlGostiTIP_PK_ID.AsInteger) and cbVsiGosti.Checked and (sqlGosti.RecordCount > 1)) then
                begin
                  if (cbVsiGosti.Checked = False) or ((cbVsiGosti.Checked) and (sqlGosti.RecordCount = 1))
                    then odg := MessageDlg('Ali ste preprièani, da želite izbranemu gostu spremeniti TIP PRODAJNEGA KANALA?',mtConfirmation,[mbYes,mbNo],0) = mrYes
                    else odg := True;

                  if odg then
                  begin
                    sqlGostiTIP_PK_ID.AsInteger := sifra;
                    dmsql.exec('UPDATE PRIJAVA SET TIP_PK_ID ='+IntToStr(sifra)+
                              ' WHERE PRIJAVA_ID=' + sqlGostiPRIJAVA.AsString,'DBRECEPC');
                    sqlGostiTIP_PK.AsString := naziv;
                    skupinaId := sqlGostiSKUPINA_ID.AsInteger;
                    rezId := sqlGostiREZERVACIJA_ID.AsInteger;

                    if cbVsiGosti.Checked then
                    begin
                      // Skupina
                      if (skupinaId > 0) and (rezId > 0) then
                      begin
                        if MessageDlg('Želite spremeniti TIP PRODAJNEGA KANALA za celo skupino?',mtConfirmation,[mbYes,mbNo],0) = mrYes then
                        begin
                          prijava_id := sqlGostiPRIJAVA.AsInteger;
                          try
                            AutoCalcG := false;
                            sqlGosti.DisableControls;

                            prijave := '';

                            sqlGosti.First;
                            while not sqlGosti.EOF do begin

                              if prijave<>'' then
                                prijave := prijave + ',';
                              prijave := prijave + IntToStr(sqlGostiPRIJAVA.AsInteger);

                              if (sqlGostiSKUPINA_ID.AsInteger = skupinaId) and
                                 (sqlGostiREZERVACIJA_ID.AsInteger = rezId) then
                              begin
                                sqlGostiTIP_PK_ID.AsInteger := sifra;
                                sqlGostiTIP_PK.AsString := naziv;
                              end;

                              sqlGosti.Next;
                            end;

                            AutoCalcG := true;
                            sqlGosti.Locate('PRIJAVA',prijava_id,[]);

                            if prijave <> '' then
                            begin
                              dmsql.exec('UPDATE PRIJAVA SET TIP_PK_ID ='+IntToStr(sifra)+
                                         ' WHERE SKUPINA_ID = ' + IntToStr(skupinaId) + ' AND REZERVACIJA_ID = ' + IntToStr(rezId) + ' AND PRIJAVA_ID <> ' + IntToStr(prijava_id),'DBRECEPC');

                            end;
                          finally
                            sqlGosti.EnableControls;
                          end;

                        end;
                      end else
                      // Cela soba
                      if (sqlGosti.RecordCount > 1) then
                      begin
                        if MessageDlg('Želite spremeniti TIP PRODAJNEGA KANALA za celo sobo?',mtConfirmation,[mbYes,mbNo],0) = mrYes then
                        begin
                          prijava_id := sqlGostiPRIJAVA.AsInteger;
                          try
                            AutoCalcG := false;
                            sqlGosti.DisableControls;

                            prijave := '';

                            sqlGosti.First;
                            while not sqlGosti.EOF do begin

                              if prijave<>'' then
                                prijave := prijave + ',';
                              prijave := prijave + IntToStr(sqlGostiPRIJAVA.AsInteger);

                              sqlGostiTIP_PK_ID.AsInteger := sifra;
                              sqlGostiTIP_PK.AsString := naziv;

                              sqlGosti.Next;
                            end;

                            AutoCalcG := true;
                            sqlGosti.Locate('PRIJAVA',prijava_id,[]);

                            if prijave <> '' then
                            begin
                              dmsql.exec('UPDATE PRIJAVA SET TIP_PK_ID ='+IntToStr(sifra)+
                                         ' WHERE PRIJAVA_ID IN (' + prijave + ')','DBRECEPC');
                            end;
                          finally
                            sqlGosti.EnableControls;
                          end;
                        end;
                      end;
                    end;
                  end;
                end;
              end;
            end;
  else Key:=0;
  end;
end;

procedure TfrmPodatkiSobe.TIP_PROGRAM_IDKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
var prijava_id, sifra, skupinaId, rezId:integer;
    naziv, prijave:string;
    odg: Boolean;
begin
  case key of
    VK_F2 : begin
              Key:=0;
              if ListaTipovProgramov(ObratId,sqlGostiTIP_GOST_ID.AsInteger, sifra, naziv) then begin
                if (sifra <> sqlGostiTIP_PROGRAM_ID.AsInteger) or
                   ((sifra = sqlGostiTIP_PROGRAM_ID.AsInteger) and cbVsiGosti.Checked and (sqlGosti.RecordCount > 1)) then
                begin
                  if (cbVsiGosti.Checked = False) or ((cbVsiGosti.Checked) and (sqlGosti.RecordCount = 1))
                    then odg := MessageDlg('Ali ste preprièani, da želite izbranemu gostu spremeniti TIP PROGRAMA?',mtConfirmation,[mbYes,mbNo],0) = mrYes
                    else odg := True;

                  if odg then
                  begin
                    sqlGostiTIP_PROGRAM_ID.AsInteger := sifra;
                    dmsql.exec('UPDATE PRIJAVA SET TIP_PROGRAM_ID ='+IntToStr(sifra)+
                              ' WHERE PRIJAVA_ID=' + sqlGostiPRIJAVA.AsString,'DBRECEPC');
                    sqlGostiTIPPROGRAMA.AsString := naziv;
                    skupinaId := sqlGostiSKUPINA_ID.AsInteger;
                    rezId := sqlGostiREZERVACIJA_ID.AsInteger;

                    if cbVsiGosti.Checked then
                    begin
                      // Skupina
                      if (skupinaId > 0) and (rezId > 0) then
                      begin
                        if MessageDlg('Želite spremeniti TIP PROGRAMA za celo skupino?',mtConfirmation,[mbYes,mbNo],0) = mrYes then
                        begin
                          prijava_id := sqlGostiPRIJAVA.AsInteger;
                          try
                            AutoCalcG := false;
                            sqlGosti.DisableControls;

                            prijave := '';

                            sqlGosti.First;
                            while not sqlGosti.EOF do begin

                              if prijave<>'' then
                                prijave := prijave + ',';
                              prijave := prijave + IntToStr(sqlGostiPRIJAVA.AsInteger);

                              if (sqlGostiSKUPINA_ID.AsInteger = skupinaId) and
                                 (sqlGostiREZERVACIJA_ID.AsInteger = rezId) then
                              begin
                                sqlGostiTIP_PROGRAM_ID.AsInteger := sifra;
                                sqlGostiTIPPROGRAMA.AsString := naziv;
                              end;

                              sqlGosti.Next;
                            end;

                            AutoCalcG := true;
                            sqlGosti.Locate('PRIJAVA',prijava_id,[]);

                            if prijave <> '' then
                            begin
                              dmsql.exec('UPDATE PRIJAVA SET TIP_PROGRAM_ID ='+IntToStr(sifra)+
                                         ' WHERE SKUPINA_ID=' + sqlGostiSKUPINA_ID.AsString + ' AND REZERVACIJA_ID = ' + sqlGostiREZERVACIJA_ID.AsString + ' AND PRIJAVA_ID <> ' + IntToStr(prijava_id),'DBRECEPC');

                            end;
                          finally
                            sqlGosti.EnableControls;
                          end;

                        end;
                      end else
                      if (sqlGosti.RecordCount > 1) then
                      begin
                        if MessageDlg('Želite spremeniti TIP PROGRAMA za celo sobo?',mtConfirmation,[mbYes,mbNo],0) = mrYes then
                        begin
                          prijava_id := sqlGostiPRIJAVA.AsInteger;
                          try
                            AutoCalcG := false;
                            sqlGosti.DisableControls;

                            prijave := '';

                            sqlGosti.First;
                            while not sqlGosti.EOF do begin

                              if prijave<>'' then
                                prijave := prijave + ',';
                              prijave := prijave + IntToStr(sqlGostiPRIJAVA.AsInteger);

                              sqlGostiTIP_PROGRAM_ID.AsInteger := sifra;
                              sqlGostiTIPPROGRAMA.AsString := naziv;

                              sqlGosti.Next;
                            end;

                            AutoCalcG := true;
                            sqlGosti.Locate('PRIJAVA',prijava_id,[]);

                            if prijave <> '' then
                            begin
                              dmsql.exec('UPDATE PRIJAVA SET TIP_PROGRAM_ID ='+IntToStr(sifra)+
                                         ' WHERE PRIJAVA_ID IN (' + prijave + ')','DBRECEPC');
                            end;
                          finally
                            sqlGosti.EnableControls;
                          end;
                        end;
                      end;
                    end;
                  end;
                end;
              end;
            end;
  else Key:=0;
  end
end;

procedure TfrmPodatkiSobe.btnStornoSClick(Sender: TObject);
begin
  StornoOdjaveInPrenos;
end;

procedure TfrmPodatkiSobe.dsGostiDataChange(Sender: TObject;
  Field: TField);
begin
  btnStornoS.Enabled := (sqlGostiPRIJ_ODJ.AsString='N') AND (sqlGostiODHOD.AsDateTime>=Date);

  btnIdent.Enabled := sqlGostiOPOMBAGOSTA.AsString.Contains('dokument')  ;


  LoadOpombe;
end;

procedure TfrmPodatkiSobe.btnZamenjajGostaClick(Sender: TObject);
var Naziv,Priimek,Ime,naslov,kraj,rojen,opomba,spo:string;
    st_gosta : double;
    drz_id:integer;
    Tekst : string;
    OK : boolean;
    Obr_id, Soba : integer;
    Obrat : string;
begin
  if ListaVsehGostov(st_gosta,Naziv,naslov,kraj,rojen,opomba,drz_id,spo) then begin
    dmsql.query('SELECT PRIJAVLJEN, PRIJAVA_ID FROM PRIJAVA WHERE GOST_ID='+FloatToStr(st_gosta)+' AND PRIJAVLJEN=''D''','DBRECEPC');
    if (not dmsql.Prazno) AND
       (dmsql.sql.fieldbyname('PRIJAVLJEN').AsString = 'D') then begin
      if Prevedi_prm then
        Tekst := 'Birani gost je veè prijavljen!'
      else
        Tekst := 'Izbrani gost je že prijavljen!';

      if SobaPrijaveOK(dmsql.sql.fieldbyname('PRIJAVA_ID').AsInteger, Obr_id, Soba, Obrat) then
        Tekst := Tekst + #13#10#13#10+ 'Obrat : ' + Obrat +
                               #13#10+ 'Soba :  ' + IntToStr(Soba);

      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
    end
    else begin
      OK := true;

      if eTurizem_prm and eTurizemObvezni_prm then begin

        dmGosti.aktivengost:=st_gosta;
        dmGosti.tblgosti.Close;
        dmGosti.tblgosti.Open;

        if ((dmGosti.tblGostiSPOL.asstring <> 'M') AND
            (dmGosti.tblGostiSPOL.asstring <> 'Z')) OR
           (dmGosti.tblGostiDat_rojstva.AsDateTime = 0) OR
           (dmGosti.tblGostiDrzava_Id.asInteger = 0) OR
           (dmGosti.tblGostiTIP_OS_DOK.AsString = '') OR
           (dmGosti.tblGostiID_OS_DOK.AsString = '') then begin

          if MessageDlg(PrevedenTekst('Podatki o gostu niso popolni! Dopolni podate?'),mtConfirmation,[mbYes,mbNo],0)=mrYes then begin
            dlgGosti.IzPrijave := true;
            OK := dlgGosti.spreminjanje;
          end
          else
            OK := false;

        end;
      end;

      if OK then begin
        TekocaPrijava:=sqlGostiPRIJAVA.AsInteger;
        if Prevedi_prm then
          Tekst := 'Potvrdi promjeno gost!'+#13+#13+
                    sqlGostiIMEGOSTA.AsString + '  br.: '+FloatToStr(sqlGostiGOST.value)+'          '+#13+
                    'u ' +#13+
                    Naziv  + '  br.: '+  FloatToStr(st_gosta)+'          '+#13
        else
          Tekst := 'Potrdi zamenjavo gosta!'+#13+#13+
                    sqlGostiIMEGOSTA.AsString + '  št.: '+FloatToStr(sqlGostiGOST.value)+'          '+#13+
                    'v ' +#13+
                    Naziv  + '  št.: '+  FloatToStr(st_gosta)+'          '+#13;

        if MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrYes then begin
          try
            dmsql.exec('update PRIJAVA SET GOST_ID='+FloatToStr(st_gosta)+
                       ' where PRIJAVA_ID='+IntToStr(TekocaPrijava),'DBRECEPC');
            dmsql.exec('update KARTPRIJ SET IMEGOSTA='+#39+Naziv+#39+
                       ' where PRIJAVA_ID='+IntToStr(TekocaPrijava),'DBRECEPC');

            dmKronologija.VpisiKronologijo(Tekociobrat,Tekocaoseba,now,
                 'ZAMENJAVA GOSTA PRIJAVE -P:'+IntToStr(TekocaPrijava)+
                    ' -G:'+FloatToStr(sqlGostiGOST.value)+' '+sqlGostiIMEGOSTA.AsString+
                 ' --> G:'+FloatToStr(st_gosta)          +' '+Naziv);

            sqlGosti.Close;
            sqlGosti.Open;

          except
          end;
        end;
      end;
    end;
  end;
end;

procedure TfrmPodatkiSobe.btnOpomba1Click(Sender: TObject);
begin
  if not pnlOpomba.Visible then begin
    pnlOpomba.Visible := true;
    pnlOpomba.BringToFront;
    pnlOpomba.Top := pnlKriterijS.Top - 60;
    pnlOpomba.Left := pnlOpomba1.Left;
    pnlOpomba.Width := pnlOpomba1.Width;
    pnlOpomba.Height := 400;
    ActiveControl := Memo1;
  end
  else
    pnlOpomba.Visible := false;
end;

procedure TfrmPodatkiSobe.Memo1Enter(Sender: TObject);
var
  Firma_id : integer;
begin
  Memo1.Text := '';

  try
    dmSQL.Query(KonvertSQL.Prevedi_SQL(
                'select REZERV_DOLOCILA.OPOMBA || REZERV_DOLOCILA.OPOMBA2 as OPOMBA_REC, '+
                       'REZERV_DOLOCILA.OPOMBA_G, REZERV_DOLOCILA.OPOMBA_Z || REZERV_DOLOCILA.OPOMBA_Z2 as OPOMBA_Z, '+
                       'REZERVACIJA.OPOMBA as OPOMBA_REZ, '+
                       'POGODBA.OPOMBE || POGODBA.OPOMBA2 as OPOMBA_POG '+
                 ' from REZERVACIJA,REZERV_DOLOCILA,POGODBA '+
                ' where REZERVACIJA.POGODBA_ID = POGODBA.POGODBA_ID(+) '+
                  ' and REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID(+) '+
                  ' and REZERV_DOLOCILA.REZERVACIJA_ID='+IntToStr(sqlGostiREZERVACIJA_ID.AsInteger) +
                  ' and REZERV_DOLOCILA.DOLOCILO_ID='+IntToStr(sqlGostiPOSTAVKA_ID.AsInteger)), 'dbRecepc');

    if (not dmSQL.Prazno) then begin

      if TrimS(dmSQL.SQL.FieldByName('OPOMBA_REC').AsString,#13#10) <> '' then
        Memo1.Text := PrevedenTekst('•  OPOMBA - RECEPCIJA:') + #13#10#13#10 +
                      TrimS(dmSQL.SQL.FieldByName('OPOMBA_REC').AsString,#13#10) +
                      #13#10+#13#10+#13#10;

      if TrimS(dmSQL.SQL.FieldByName('OPOMBA_G').AsString,#13#10) <> '' then
        Memo1.Text := Memo1.Text +
                      PrevedenTekst('•  OPOMBA - GOSPODINJSTVO:') + #13#10#13#10 +
                      TrimS(dmSQL.SQL.FieldByName('OPOMBA_G').AsString,#13#10) +
                      #13#10+#13#10+#13#10;

      if TrimS(dmSQL.SQL.FieldByName('OPOMBA_Z').AsString,#13#10) <> '' then
        Memo1.Text := Memo1.Text +
                      PrevedenTekst('•  OPOMBA - WELLNESS:') + #13#10#13#10 +
                      TrimS(dmSQL.SQL.FieldByName('OPOMBA_Z').AsString,#13#10) +
                      #13#10+#13#10+#13#10;

      if TrimS(dmSQL.SQL.FieldByName('OPOMBA_REZ').AsString,#13#10) <> '' then
        Memo1.Text := Memo1.Text +
                      PrevedenTekst('•  OPOMBA - REZERVACIJE:') + #13#10#13#10 +
                      TrimS(dmSQL.SQL.FieldByName('OPOMBA_REZ').AsString,#13#10) +
                      #13#10+#13#10+#13#10;

      if TrimS(dmSQL.SQL.FieldByName('OPOMBA_POG').AsString,#13#10) <> '' then
        Memo1.Text := Memo1.Text +
                      PrevedenTekst('•  OPOMBA - POGODBE:') + #13#10#13#10 +
                      TrimS(dmSQL.SQL.FieldByName('OPOMBA_POG').AsString,#13#10) +
                      #13#10+#13#10+#13#10;
    end;




    if cdsStor_prikazVRSTA_STORITVE.AsInteger in [3] then begin
      if (cdsStor_prikazPRIJAVA_ID.AsInteger<>sqlGostiPRIJAVA.AsInteger) OR (cdsStor_prikazAktivna.AsString<>'A') then begin
        cdsStor_prikaz.Locate('PRIJAVA_ID;VRSTA_STORITVE;STATUS',
                   VarArrayOf([sqlGostiPRIJAVA.AsInteger,cdsStor_prikazVRSTA_STORITVE.AsInteger,'A']),[]);
      end;
    end
    else
      cdsStor_prikaz.Locate('PRIJAVA_ID;VRSTA_STORITVE;STATUS',
                   VarArrayOf([sqlGostiPRIJAVA.AsInteger,3,'A']),[]);


    dmSQL.Query('select DESTINACIJA_ID,NAZIV,FIRMA from DESTINACIJE '+
                ' where '+IntToStr(ObratId)+' between STRM_ID_OD and STRM_ID_DO', 'dbRecepc');
    if not dmSQL.Prazno then
      Firma_id := dmSQL.SQL.FieldByName('FIRMA').AsInteger;

    dmSQL.Query('select NAZIV, NAZIV_REZ, OPIS from STORITEV_NAZIVI ' +
                      ' where JEZIKOVNA_SKUPINA = '+IntToStr(2) +
                        ' and (STORITEV_NAZIVI.FIRMA = ' + IntToStr(Firma_id) + ' OR STORITEV_NAZIVI.FIRMA = 0) '+
                        ' and VRSTA_STORITVE = '+IntToStr(92) +
                        ' and STORITEV_ID = ' + IntToStr(cdsStor_prikazPOGODBA_ID.AsInteger),'dbRecepc');
    if (not dmSQL.Prazno) AND
       (TrimS(dmSQL.SQL.FieldByName('OPIS').AsString,#13#10) <> '') then
        Memo1.Text := Memo1.Text +
                      PrevedenTekst('•  OPIS - CENIKA:') + #13#10#13#10 +
                      TrimS(dmSQL.SQL.FieldByName('OPIS').AsString,#13#10) +
                      #13#10+#13#10+#13#10;

    dmSQL.Query('select NAZIV, NAZIV_REZ, OPIS from STORITEV_NAZIVI ' +
                      ' where JEZIKOVNA_SKUPINA = '+IntToStr(2) +
                        ' and (STORITEV_NAZIVI.FIRMA = ' + IntToStr(Firma_id) + ' OR STORITEV_NAZIVI.FIRMA = 0) '+
                        ' and VRSTA_STORITVE = '+IntToStr(3) +
                        ' and STORITEV_ID = ' + IntToStr(cdsStor_prikazSTORITEV.AsInteger),'dbRecepc');
    if (not dmSQL.Prazno) AND
       (TrimS(dmSQL.SQL.FieldByName('OPIS').AsString,#13#10) <> '') then
        Memo1.Text := Memo1.Text +
                      PrevedenTekst('•  OPIS - STORITVE:') + #13#10#13#10 +
                      TrimS(dmSQL.SQL.FieldByName('OPIS').AsString,#13#10) +
                      #13#10+#13#10+#13#10;



  except
  end;
end;

procedure TfrmPodatkiSobe.Memo1Exit(Sender: TObject);
begin
  pnlOpomba.Visible := false;
end;

procedure TfrmPodatkiSobe.btnprintPrijavnicaClick(Sender: TObject);
begin
  if PrintObrazec_prm then begin
    if MessageDlg('Potrdi izpis obrazca - anketa gosta',mtConfirmation,[mbYes,mbNo],0)<>mrYes then
      Exit;

    if Kiosk_prm then begin
      try
        if dlgKiosk = nil then begin
          dlgKiosk:=TdlgKiosk.create(self);
        end;

        dlgKiosk.ObdelajObrazec(sqlGostiGOST.Value, TekociObrat, sqlGostiSOBA.AsInteger);

      finally
        dlgKiosk.Free;
        dlgKiosk:=Nil;
      end;
    end

    else if Recepcija_prm = 'BLED_GHT' then begin
      try
        if QR_Obrazec_Sava = nil then begin
          QR_Obrazec_Sava:=TQR_Obrazec_Sava.create(self);
          KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_Obrazec_Sava');
          Prevedi_formo(18, QR_Obrazec_Sava);
        end;

        TiskajObrazec_Sava(sqlGostiGOST.Value, 0, TekociObrat, sqlGostiSOBA.AsInteger, DateToStr(sqlGostiPRIHOD.AsDateTime), DateToStr(sqlGostiODHOD.AsDateTime),
                            '','','','','','','','',IntToStr(sqlGostiSOBA.AsInteger));

      finally
        QR_Obrazec_Sava.Free;
        QR_Obrazec_Sava:=Nil;
      end;
    end

    else begin
      try
        if QR_Obrazec_Morje = nil then begin
          QR_Obrazec_Morje:=TQR_Obrazec_Morje.create(self);
          KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_Obrazec_Morje');
          Prevedi_formo(18, QR_Obrazec_Morje);
        end;

        TiskajObrazec_Morje(sqlGostiGOST.Value,0, DateToStr(sqlGostiPRIHOD.AsDateTime), DateToStr(sqlGostiODHOD.AsDateTime),
                            '','','','','','','','',IntToStr(sqlGostiSOBA.AsInteger));

      finally
        QR_Obrazec_Morje.Free;
        QR_Obrazec_Morje:=Nil;
      end;
    end;

  end;
end;

procedure TfrmPodatkiSobe.btnPrijavnicaClick(Sender: TObject);
begin
  Odpri_PZ_prijavnico(sqlGostiGOST.Value, true);
end;

procedure TfrmPodatkiSobe.btnPZopombaClick(Sender: TObject);
begin
  if SAVA_Tocka_prm AND (sqlGostiCRM.AsString <> '') AND (sqlGostiGOST.Value <> 0) then
    try
      if frmOpombeCRMGost = nil then begin
         frmOpombeCRMGost:=TfrmOpombeCRMGost.create(self);
         Prevedi_formo(11, frmOpombeCRMGost);
      end;

      frmOpombeCRMGost.PrikaziOpombeCRMGosta(sqlGostiGOST.Value, 1);
    finally
      frmOpombeCRMGost.Free;
      frmOpombeCRMGost:=Nil;
    end;
end;

procedure TfrmPodatkiSobe.btnSpreminjanjeRClick(Sender: TObject);
begin
  JeIzPlahte := false;
  Rezervacije.VsebinaRezervacije(sqlGostiREZERVACIJA_ID.AsInteger);
end;

procedure TfrmPodatkiSobe.btnSpreminjanjeDolocilaClick(Sender: TObject);
begin
  JeIzPlahte := false;
  Rezervacije.VsebinaRez_Dolocila(sqlGostiREZERVACIJA_ID.AsInteger,sqlGostiPOSTAVKA_ID.AsInteger);
end;

procedure TfrmPodatkiSobe.LoadOpombe;
var
  OpombeParams: TOpombeParameters;
  doRefresh: Boolean;
  id,id1: Integer;
begin
  // Naložimo opombe
  if g_ModulOpombe and g_Opombe_Rezervacije then
  begin
    // Napolnimo parametre forme
    with OpombeParams do
    begin
      InicijalizacijaParametrov;
      // Èe ima dovoljenje za urejanje pogodbe potem lahko tudi ureja opombe ZL (Klemen, Igor, Željko) - 5.4.2020
      Dovoljenje_Urejanje := g_prio_UrejanjeOpomb;
      Dovoljenje_Brisanje := g_prio_BrisanjeOpomb;
      Dovoljenje_UrejanjeVseh := g_prio_UrejanjeVsehOpomb;

      Dovoljenje_TekocaOseba := tekocaoseba;
      Pogled_FilterPoTipu := True;
      Pogled_FilterPoIzvoru := True;
      Pogled_OmogociZgoscenPogled := false;
      Pogled_ZgoscenPogledPrivzeto := true;
      Pogled_DatumVnosaDanesMinusDni := false;
//      Pogled_DatumVnosaDanesMinusDniStevilo := 730;  // To je za omejitev za danes minus število dni od vnosa opombe.
      STRM_SamoDoloceneDestinacije := NaborDestinacija_prm; //UrejanjeSamoDolocenihDestinacijSeznam_prm;
      STRM_RecepZdravParameter := Recepc_Zdrav_prm;
      STRM_TekociObrat := TekociObrat;

      if sqlGostiPRIJAVA.AsInteger > 0 then
        PrivzetiIzvorZaDodajanje  := 5;
      DovoliDodajanjeZaRazlicneIzvore := False;

      // Katero funcijo mora imeti uporabnik, da se pojavi na seznamu za alarmiranje opomb
      // Privzeto je '12,42'. Vrednost se vzame iz INI parametra FUNKCIJA PREJEMNIK ALARMA (ID_Prejemnik_prm)
      Dovoljenje_FunkcijaPrejemnikaAlarma := ID_Prejemnik_prm;
      // Kontrola firme se vzame iz INI parametra KontrolaFirma (KontrolaFirma_prm)
      // Privzeto je FALSE
      Kontrola_firma := KontrolaFirma_prm;
      // Firma_obrat se vzame iz INI parametra FirmaObrat (FirmaObrat)
      // Privzeto je 0
      Firma_obrat := FirmaObrat;

    end;

    // OPTIMIZACIJA - kreiramo novo formo z opombami samo èe ne obstaja
    if Assigned(frmOpombeSoba) // Definirano v private od forme
      then doRefresh := True
      else doRefresh := False;

    // Naredimo novo instanco forme
    if doRefresh = False then frmOpombeSoba := TfrmROpombe.Create(pnlOpombeSoba);

    // Pripravimo parametre za podatke
    // Ker gre za iz veè razliènih virov uporabimo frmOpombeRezervacije.TOpombeInputIDsList objekt
    frmOpombeSoba.TOpombeInputIDsListClear;


    id := -1;
    if (sqlGostiCENIK_ID.AsInteger > 0)
      then id := sqlGostiCENIK_ID.AsInteger
      else id := -1;
    if id > 0 then frmOpombeSoba.TOpombeInputIDsListAdd(1, id, 0);  // Parametri za cenik

    id := -1;
    if (sqlGostiREZERVACIJA_ID.AsInteger > 0)
      then id := sqlGostiREZERVACIJA_ID.AsInteger
      else id := -1;
    if id > 0 then frmOpombeSoba.TOpombeInputIDsListAdd(3, id, 0);  // Parametri za rezervacijo

    id1 := -1;
    if (sqlGostiPOSTAVKA_ID.AsInteger > 0)
      then id1 := sqlGostiPOSTAVKA_ID.AsInteger
      else id1 := -1;
    if (id > 0) AND (id1 > 0) then frmOpombeSoba.TOpombeInputIDsListAdd(4, id, id1);  // Parametri za doloèilo

    id := -1;
    if (sqlGostiPOGODBA_ID.AsInteger > 0)
      then id := sqlGostiPOGODBA_ID.AsInteger
      else id := -1;
    if id > 0 then frmOpombeSoba.TOpombeInputIDsListAdd(2, id, 0);  // Parametri za pogodbo

    id := -1;
    if (sqlGostiPRIJAVA.AsInteger >= 0)
      then id := sqlGostiPRIJAVA.AsInteger
      else id := -1;
    if id >= 0 then frmOpombeSoba.TOpombeInputIDsListAdd(5, id, 0);  // Parametri za prijavo


    id := -1;
    if (sqlGostiGOST.AsFloat > 0)
      then id := Trunc(sqlGostiGOST.AsFloat)
      else id := -1;
    if id > 0 then frmOpombeSoba.TOpombeInputIDsListAdd(6, id, 0);  // Parametri za gosta


    // Glede na to ali forma že obstaja naredimo refresh ali novi load
    if doRefresh then begin
      OpombeParams.Pogled_ZgoscenPogledPrivzeto := frmOpombeSoba.sbCondensedView.Down;
      frmOpombeSoba.OsveziOpombe(OpombeParams);       // Parametri opomb
    end
    else
      frmOpombeSoba.NaloziOpombe(OpombeParams,       // Parametri opomb
                                             pnlOpombeSoba);  // Panela v katero se bo naložila opomba
//    DebugMsg('NALAGANJE OPOMB');
  end;
end;

procedure TfrmPodatkiSobe.btnZamenjajClick(Sender: TObject);
begin
  if (sqlGostiREZERVACIJA_ID.AsInteger <> 0) and
     (MessageDlg(PrevedenTekst('Zamenjava naèina obraèuna storitev za celo skupino?'),mtConfirmation,[mbYes,mbNo],0)=mrYes) then begin

    dmsql.exec('update PREMESTITEV set NAC_OBR_STORITEV = case when NAC_OBR_STORITEV=1 then 0 else 1 end '+
               ' where PRIJAVA_ID in ( '+
                 ' select PRIJAVA_ID from PRIJAVA '+
                  ' where REZERVACIJA_ID = '+IntToStr(sqlGostiREZERVACIJA_ID.AsInteger) +
                  ' and PRIJAVLJEN = ''D'') '+
                ' and RACUN_ZAP_PLACILO is null '+
                ' and RACUN_ID_PLACILO is null','DBRECEPC');

    dmKronologija.VpisiKronologijo(Tekociobrat,Tekocaoseba,now,
         'ZAMENJAVA NAÈINA OBRAÈUNA STORITEV ZA SKUPINO - REZ:'+IntToStr(sqlGostiREZERVACIJA_ID.AsInteger)+
         ' -P:'+IntToStr(sqlGostiPRIJAVA.AsInteger)+' -'+sqlGostiIMEGOSTA.AsString);

    PostaviStoritve;
  end;
end;

//procedure TfrmPodatkiSobe.btnZamenjajClick(Sender: TObject);
//var
//  P_Id : LongInt;
//
////----
////select CS.CENIK_AI,
////       CS.VRSTA_STORITVE, CS.STORITEV_ID,
////       S.NAZIV, S.TIP_OBROK, S.TIP_OBROKA, S.OBROKI,
////       C.POGODBA_ID, C.OBRAT_ID, C.DAT_VELJ_DO, C.DAT_VELJ_OD, C.CENIK_ID, C.NAZIV, C.STORITEV_ID,
////       CB.POGODBA_ID, CB.OBRAT_ID, CB.DAT_VELJ_DO, CB.DAT_VELJ_OD, CB.CENIK_ID, CB.CENIK_AI, CB.NAZIV, CB.STORITEV_ID
////from CENIK_SEST CS
////     inner join STORITEV S on S.STORITEV_ID = CS.STORITEV_ID
////                          and S.VRSTA_STORITVE = CS.VRSTA_STORITVE
////                          and S.TIP_OBROK  <> 'Z'
////     inner join CENIK C on C.CENIK_AI = CS.CENIK_AI
////     inner join
////       (
////        select
////          C.POGODBA_ID, C.OBRAT_ID, C.DAT_VELJ_DO, C.DAT_VELJ_OD, C.CENIK_ID, C.CENIK_AI, C.NAZIV, C.STORITEV_ID, S.TIP_OBROKA,
////          max(case when S.TIP_OBROK in ('Z') then 1 else 0 end) as zajtrk,
////          max(case when S.TIP_OBROK in ('K', 'V') then 1 else 0 end) as kosilo_vecerja
////        from CENIK C
////          inner join CENIK_SEST CS
////            on CS.CENIK_AI = C.CENIK_AI
////            and CS.VRSTA_STORITVE = 2
////          inner join STORITEV S
////            on CS.STORITEV_ID = S.STORITEV_ID
////            and CS.VRSTA_STORITVE = S.VRSTA_STORITVE
////        --where C.cenik_id = 1607
////        group by
////          C.POGODBA_ID, C.OBRAT_ID, C.DAT_VELJ_DO, C.DAT_VELJ_OD, C.CENIK_ID, C.CENIK_AI, C.NAZIV, C.STORITEV_ID, S.TIP_OBROKA
////        having max(case when S.TIP_OBROK in ('Z') then 1 else 0 end) = 1
////           and max(case when S.TIP_OBROK in ('K', 'V') then 1 else 0 end) = 0
////      ) CB on CB.CENIK_ID = C.CENIK_ID
////                          AND CB.TIP_OBROKA = S.TIP_OBROKA
////where CS.VRSTA_STORITVE=2 and CS.CENIK_AI = 1763528
////----
//
//
//  function Je_HBFB : boolean;
//  var
//    CenikId, StorId : integer;
//  begin
//    Result := false;
//
//    dmSQL.Query('select CS.CENIK_AI, '+
//                       'CS.VRSTA_STORITVE, CS.STORITEV_ID, '+
//                       'S.NAZIV, S.TIP_OBROK, S.TIP_OBROKA, S.OBROKI, '+
//                       'C.CENIK_ID, C.POGODBA_ID, C.OBRAT_ID, C.DAT_VELJ_OD, C.DAT_VELJ_DO, C.STORITEV_ID S_ID, '+
//                       'C.STORITEV_ID-trunc(C.STORITEV_ID,-2)+trunc(C.STORITEV_ID,-3) + 100 BIVANJE_ID '+
//                 ' from CENIK_SEST CS '+
//                      ' inner join STORITEV S on S.STORITEV_ID = CS.STORITEV_ID '+
//                                           ' AND S.VRSTA_STORITVE = CS.VRSTA_STORITVE '+
//                                           ' AND S.TIP_OBROK  <> ''Z'''+
//                      ' inner join CENIK C on C.CENIK_AI = CS.CENIK_AI '+
//                ' where CS.VRSTA_STORITVE=2 and CS.CENIK_AI = ' + IntToStr(cdsStor_prikazCENIK_AI.AsInteger),'dbRecepc');
//
//    if (not dmSQL.Prazno) {AND
//       (TrimS(dmSQL.SQL.FieldByName('OPIS').AsString,#13#10) <> '')} then begin
//
//      CenikId := dmSQL.SQL.FieldByName('CENIK_ID').AsInteger;
//      StorId := dmSQL.SQL.FieldByName('BIVANJE_ID').AsInteger;
//
//      dmSQL.Query('select POGODBA_ID, OBRAT_ID, VRSTA_STORITVE, STORITEV_ID, CENIK_AI, NAZIV '+
//                   ' from CENIK '+
//                  ' where CENIK_ID = ' + IntToStr(CenikId) +
//                    ' and STORITEV_ID = ' + IntToStr(StorId),'dbRecepc');
//
//
//
//      Result := true;
//    end;
//
//  end;
//
//  procedure ZapisiDodatnoStoritev;
//  begin
//    TekocaPrijava := P_Id;
//    TekocaPremestitev:=SteviloPremestitev(TekocaPrijava);
//    DmPremestitve.ZapisiVPremestitve(0,0,0,0,0, sqlHBFB_BBDS_POGODBA_ID.AsInteger,
//                                     sqlHBFB_BBDS_VS.AsInteger,
//                                     sqlHBFB_BBDS_ID.AsInteger,
//                                     sqlHBFB_BBDS_CENIK_AI.AsInteger,
//                                     sqlHBFB_BBCena.AsFloat,
//                                     0,0,
//                                     'A',sqlGostiPRIHOD.AsDateTime ,sqlGostiODHOD.AsDateTime,0,
//                                     1,0,0,0,0,sqlHBFB_BBVALUTA_ID.AsInteger,sqlHBFB_BBDS_OBROKI.AsString,'D', 0,sqlHBFB_BBSM.AsInteger,0,0,0,
//                                     sqlHBFB_BBKUHINJA_ID.AsInteger,sqlHBFB_BBKUHINJA_ID_K.AsInteger,sqlHBFB_BBKUHINJA_ID_V.AsInteger);
//
//  end;
//
//  function ObdelavaHBFB_BB_ok : boolean;
//  var
//    DefCenik : integer;
//    OK : boolean;
//    Cena : double;
//  begin
//    Result := false;
//
//    if Je_HBFB then begin
//
//      DefCenik := PostaviPrivzetiCenik(Tekociobrat,IND_CENIK);
//
//      sqlHBFB_BB.Close;
//      sqlHBFB_BB.paramByName('Obrat').AsInteger:=TekociObrat;
//      sqlHBFB_BB.paramByName('cenik_ai').AsInteger:=cdsStor_prikazCENIK_AI.AsInteger;
//      sqlHBFB_BB.paramByName('Ind_cenik').AsInteger:=IND_CENIK;
//      sqlHBFB_BB.paramByName('Def_cenik').AsInteger:=DefCenik;
//      sqlHBFB_BB.paramByName('Danes').AsDateTime:=Date;
//      sqlHBFB_BB.paramByName('JeOtrok').AsInteger:=0;
//      sqlHBFB_BB.Open;
//
//      Cena := 0;
//      OK := false;
//      while (not sqlHBFB_BB.Eof) do begin
//
//        Cena := Cena + sqlHBFB_BBCena.AsFloat;
//
//        ZapisiDodatnoStoritev;
//
//        sqlHBFB_BB.Next;
//      end;
//
//      sqlHBFB_BB.Close;
//    end;
//  end;
//
//begin
////  try
////    if frmSprememba = nil then begin
////      frmSprememba:=TfrmSprememba.create(self);
////      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmSprememba');
////      Prevedi_formo(18, frmSprememba);
////    end;
////
////    if cbVsiGosti.Checked AND (sqlGostiPRIJAVLJEN.AsString='N') then begin
////      repeat
////        sqlGosti.Next;
////      until sqlGosti.EOF OR (sqlGostiPRIJAVLJEN.AsString<>'N');
////    end;
////
////
////    if cdsStor_prikazVRSTA_STORITVE.AsInteger in [3,4] then begin
////      if (cdsStor_prikazPRIJAVA_ID.AsInteger<>sqlGostiPRIJAVA.AsInteger) OR (cdsStor_prikazAktivna.AsString<>'A') then begin
////        cdsStor_prikaz.Locate('PRIJAVA_ID;VRSTA_STORITVE;STATUS',
////                   VarArrayOf([sqlGostiPRIJAVA.AsInteger,cdsStor_prikazVRSTA_STORITVE.AsInteger,'A']),[]);
////      end;
////    end
////    else
////      cdsStor_prikaz.Locate('PRIJAVA_ID;VRSTA_STORITVE;STATUS',
////                   VarArrayOf([sqlGostiPRIJAVA.AsInteger,3,'A']),[]);
////
////    P_Id := sqlGostiPRIJAVA.AsInteger;
////
////    if (cdsStor_prikazVRSTA_STORITVE.AsInteger in [3,4]) AND
////       ( (sqlGostiPRIJAVLJEN.AsString = 'D') OR
////         ((sqlGostiPRIJAVLJEN.AsString = 'N') AND (cdsStor_prikazRACUN_ID_PLACILO.AsInteger=0))
////       ) then begin
////
////      if ObdelavaHBFB_BB_ok then begin
////        sqlGosti.Close;
////        sqlGosti.Open;
////        sqlGosti.Locate('PRIJAVA',P_Id,[]);
////        PostaviStoritve;
////      end;
////    end;
////
////  finally
////    frmSprememba.Free;
////    frmSprememba:=Nil;
////  end;
//end;


procedure TfrmPodatkiSobe.BitBtn1Click(Sender: TObject);
var
  odgovorWS: ResponseType;
  AjpesIdNO : integer;
  GostEmso, GostIme, GostPriimek : string;


  function PodatkiOsebeOK : boolean;
  begin
    Result := TekocaOseba <> 0;
  end;

  function PodatkiGostaOK : boolean;
  var
    Params : array[0..0] of Variant;
  begin
    Result := false;
    Params[0] := sqlGostiPRIJAVA.AsInteger;  //!!!!!
    dmSQL.QueryPrm('select KG.IDNO, KG.ZST, KG.IME, KG.PRI,G.EMSO, '+
                         ' KG.CASPRIHODA, KG.CASODHODA, KG.OBRAT_ID, KG.KATEGORIJA_ID, KG.PROSTOR_ID, KG.PRIJAVA_ID '+
                    ' from KNJIGA_GOSTOV KG inner join GOST G on G.GOST_ID = KG.GOST_ID '+
                   ' where KG.PRIJAVA_ID = :Prijava_Id '+
                   ' order by KG.KG_AI desc ','dbRecepc', Params);

    if (not dmSQL.Prazno) then begin
      AjpesIdNO := dmSQL.SQL.FieldByName('IDNO').AsInteger;
      GostEmso := dmSQL.SQL.FieldByName('EMSO').AsString;
      GostIme := dmSQL.SQL.FieldByName('IME').AsString;
      GostPriimek := dmSQL.SQL.FieldByName('PRI').AsString;
      Result := (AjpesIdNO<>0) AND (GostEmso<>'') AND (GostIme<>'') AND (GostPriimek<>'');
    end;
  end;

begin
//  const osebaId: Integer; const idNoAjpes: string; const emso: string; const name_: string; const surname: string): ResponseType;

//if ws=nil then
//   ws:=GetService1Soap;
//Memo1.Lines.Clear;

//EMSO  0911006500954
//Ime   TESTNA
//Pri   OSEBA132

  if PodatkiOsebeOK AND PodatkiGostaOK then begin

//    odgovorWS := GetService1Soap.HisTbBalance(TekocaOseba, IntToStr(AjpesIdNO),GostEmso,GostIme,GostPriimek);
//    if odgovorWS.fault='' then begin
//      edN_VR_BB.Text := odgovorWS.data1
//  //     memo1.Lines.Add('Saldo: '+odgovorWS.data1);
//
//    end
//    else
//      MessageDlg(PrevedenTekst('Napaka: '+odgovorWS.fault),mtError,[mbOk],0);


  end;
end;


procedure TfrmPodatkiSobe.PreveriInPrikaziBlokadaGis;
var
  Stavek, Prijave : string;
  P_id : LongInt;
begin
  BG_Kol_Prij := 0;
  BG_Kol_Stop := 0;
  BG_PrijStop := false;

  AutoCalcG := false;
  P_Id := sqlGostiPRIJAVA.AsInteger;
  sqlGosti.DisableControls;

  Prijave := '';

  sqlGosti.First;
  while not sqlGosti.EOF do begin

    if Prijave<>'' then
      Prijave := Prijave + ',';
    Prijave := Prijave + IntToStr(sqlGostiPRIJAVA.AsInteger);

    sqlGosti.Next;
  end;

  AutoCalcG := true;
  sqlGosti.Locate('PRIJAVA',P_Id,[]);
  sqlGosti.EnableControls;

//  Inicializacija := false;
  AutoCalcG := true;

//  dmsql.Query('select TIP_KART_STOP from KARTPRIJ '+
//             ' where TIP_KART_STOP is not null and PRIJAVA_ID in ('+Prijave+')','DBRECEPC');

  BG_PrijaveSobe := Prijave;

  OdpriBlokadaGis(P_id);

  PrikaziBlokadaGis;
end;

procedure TfrmPodatkiSobe.OdpriBlokadaGis(Pid : integer);
begin
  dmsql.Query('select count(PRIJAVA_ID) CNT_PRIJ, '+
                    ' count(case when TIP_KART_STOP is not null then 1 end) CNT_Stop, '+
                    ' max(case when PRIJAVA_ID='+IntToStr(Pid)+' then TIP_KART_STOP end) PRIJ_Stop '+
               ' from KARTPRIJ '+
              ' where PRIJAVA_ID in ('+BG_PrijaveSobe+')','DBRECEPC');

  BG_Kol_Prij := dmSQL.SQL.FieldByName('CNT_PRIJ').AsInteger;
  BG_Kol_Stop := dmSQL.SQL.FieldByName('CNT_Stop').AsInteger;
  BG_PrijStop := dmSQL.SQL.FieldByName('PRIJ_Stop').AsString = 'S';
  btnBlokadaGis.Down := BG_PrijStop;
end;

procedure TfrmPodatkiSobe.PrikaziBlokadaGis;
begin
    if btnBlokadaGis.Down then begin
      if BG_Kol_Prij = BG_Kol_Stop then
        btnBlokadaGis.Caption := PrevedenTekst('Odblokiraj GIS sobe')
      else
        btnBlokadaGis.Caption := PrevedenTekst('Odblokiraj GIS gosta');
      btnBlokadaGis.Font.Color := clRed;
      btnBlokadaGis.Font.Style := [fsBold];
    end
    else begin
      if ((BG_Kol_Prij <> BG_Kol_Stop) and (BG_Kol_Stop <> 0)) OR (not cbVsiGosti.Checked) then
        btnBlokadaGis.Caption := PrevedenTekst('Blokiraj GIS gosta')
      else
        btnBlokadaGis.Caption := PrevedenTekst('Blokiraj GIS sobe');
      btnBlokadaGis.Font.Color := clGreen;
      btnBlokadaGis.Font.Style := [fsBold];
    end;
end;

procedure TfrmPodatkiSobe.btnBlokadaGisClick(Sender: TObject);
var
  Tekst, Stavek, Prijave : string;
  P_id : LongInt;
begin
  Inicializacija := true;
  Prijave := '';
  if cbVsiGosti.Checked then begin

    AutoCalcG := false;
    P_Id := sqlGostiPRIJAVA.AsInteger;
    sqlGosti.DisableControls;

    Prijave := '';

    sqlGosti.First;
    while not sqlGosti.EOF do begin

      if sqlGostiPRIJAVLJEN.AsString='D' then begin
        if Prijave<>'' then
          Prijave := Prijave + ',';
        Prijave := Prijave + IntToStr(sqlGostiPRIJAVA.AsInteger);
      end;

      sqlGosti.Next;
    end;

    AutoCalcG := true;
    sqlGosti.Locate('PRIJAVA',P_Id,[]);
    sqlGosti.EnableControls;

    AutoCalcG := true;

  end
  else
    Prijave := IntToStr(sqlGostiPRIJAVA.AsInteger);

  Inicializacija := false;

  if btnBlokadaGis.Down then
    Tekst := PrevedenTekst('Potrdi blokiranje sobe za gostinsko blagajno?')
  else
    Tekst := PrevedenTekst('Potrdi odblokiranje sobe za gostinsko blagajno?');

  if (Prijave<>'') and (MessageDlg(Tekst,mtConfirmation,[mbYes,mbNo],0)=mrYes) then begin

    if btnBlokadaGis.Down then begin
      dmsql.exec('update KARTPRIJ set TIP_KART=''S'''+
                                    ',TIP_KART_STOP=''S'''+
                 ' where PRIJAVA_ID in ('+Prijave+')','DBRECEPC');

      dmKronologija.VpisiKronologijo (Tekociobrat,Tekocaoseba,now,
                  'BLOKIRANJE GIS  -Soba:'+IntToStr(sqlGostiSOBA.AsInteger)+' P:'+Prijave);
    end
    else begin
      dmsql.exec('update KARTPRIJ set TIP_KART=''R'''+
                                    ',TIP_KART_STOP=null'+
                 ' where PRIJAVA_ID in ('+Prijave+')','DBRECEPC');
      dmKronologija.VpisiKronologijo (Tekociobrat,Tekocaoseba,now,
                  'ODBLOKIRANJE GIS  -Soba:'+IntToStr(sqlGostiSOBA.AsInteger)+' P:'+Prijave);
    end;

    OdpriBlokadaGis(sqlGostiPRIJAVA.AsInteger);
    PrikaziBlokadaGis;
  end
  else
    btnBlokadaGis.Down := not btnBlokadaGis.Down;

end;

procedure TfrmPodatkiSobe.btnTBClick(Sender: TObject);
var
  P_Id : LongInt;
  Prijave : string;
begin

  AutoCalcG := false;
  P_Id := sqlGostiPRIJAVA.AsInteger;
  sqlGosti.DisableControls;

  Prijave := '';

  sqlGosti.First;
  while not sqlGosti.EOF do begin

    if Prijave<>'' then
      Prijave := Prijave + ',';
    Prijave := Prijave + IntToStr(sqlGostiPRIJAVA.AsInteger);

    sqlGosti.Next;
  end;

  AutoCalcG := true;
  sqlGosti.Locate('PRIJAVA',P_Id,[]);
  sqlGosti.EnableControls;

//  Inicializacija := false;
  AutoCalcG := true;


  frmRez_TB.tb_Soba := SobaId;
  frmRez_TB.tb_Obrat := TekociObrat;
  frmRez_TB.tb_Prijave := Prijave;

  frmRez_TB.ShowModal;

end;

procedure TfrmPodatkiSobe.btnRez_KKClick(Sender: TObject);
begin
  PreveriInPrikazi_Rez_KK(0);
end;

procedure TfrmPodatkiSobe.PreveriInPrikazi_Rez_KK(Id : integer);
var
  P_Id : LongInt;
  Prijave : string;
begin
  AutoCalcG := false;
  P_Id := sqlGostiPRIJAVA.AsInteger;
  sqlGosti.DisableControls;

  Prijave := '';

  sqlGosti.First;
  while not sqlGosti.EOF do begin

    if Prijave<>'' then
      Prijave := Prijave + ',';
    Prijave := Prijave + IntToStr(sqlGostiPRIJAVA.AsInteger);
//      Prijave := Prijave + IntToStr(-sqlGostiPRIJAVA.AsInteger);

    sqlGosti.Next;
  end;

  AutoCalcG := true;
  sqlGosti.Locate('PRIJAVA',P_Id,[]);
  sqlGosti.EnableControls;

//    Inicializacija := false;
  AutoCalcG := true;

  if Id=1 then begin

    dmsql.Query('select PRIJAVA_ID from RACUNI_PLACILA RP '+
                ' where RP.PRIJAVA_ID in ('+Prijave+')' +
                  ' and RP.STATUS <> 3 '+
                  ' and RP.TIP_PLACILO_ID = 6','DBRECEPC');
    if (not dmSQL.Prazno) then begin
//      btnRez_KK.Caption := AnsiUpperCase(btnKuponi.Caption);
      btnRez_KK.Font.Color := clRed;//$0000B000;
      btnRez_KK.Font.Style := [fsBold];
    end
    else begin
//      btnRez_KK.Caption := Copy(btnKuponi.Caption,1,1) + AnsiLowerCase(Copy(btnKuponi.Caption,2,Length(btnKuponi.Caption)-1));
      btnRez_KK.Font.Color := clWindowText;
      btnRez_KK.Font.Style := [];
    end;

  end

  else begin
    try
      if frmDodajRez_KK = nil then begin
         frmDodajRez_KK:=TfrmDodajRez_KK.create(self);
         Prevedi_formo(11, frmDodajRez_KK);
      end;
      if frmRez_KK = nil then begin
         frmRez_KK:=TfrmRez_KK.create(self);
         Prevedi_formo(11, frmRez_KK);
      end;

      frmRez_KK.kk_Prijava_id := P_Id;
      frmRez_KK.kk_Prijave := Prijave;

      frmRez_KK.showModal;

    finally
      frmRez_KK.Free;
      frmRez_KK:=Nil;
      frmDodajRez_KK.Free;
      frmDodajRez_KK:=Nil;
    end;
  end;

end;

end.
