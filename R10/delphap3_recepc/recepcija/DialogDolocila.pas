unit DialogDolocila;

interface

{$INCLUDE DEF_PRM.inc}


uses
Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs,
  DIALOGOSNOVA, StdCtrls, DBCtrls, wwdblook, ExtCtrls, Grids, DBGrids,
  Buttons, Mask, ComCtrls, Db, Wwdbigrd, Wwdbgrid, Wwdatsrc,
  wwdbdatetimepicker, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxDBEdit, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, cxCalendar, DBClient, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, dxSkinsCore, dxSkinOffice2010Blue, Vcl.WinXCtrls,
  cxLabel, cxDBLabel, cxClasses, cxCustomData, cxStyles, cxCustomPivotGrid,
  cxDBPivotGrid, cxFilter, cxData, cxDataStorage, cxNavigator,
  cxDataControllerConditionalFormattingRulesManagerDialog, cxDBData,
  cxGridLevel, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, cxCheckBox, dxDateRanges, Vcl.Menus, cxButtons, dxSkinOffice2010Silver,
  FormROpombe, DataROpomba, cxSpinEdit, cxButtonEdit, cxGroupBox, cxRadioGroup,
  dxScrollbarAnnotations;//, Data.DB;//, Data.DB;

const
  ZNESKOVNI_POPUST = 99;
  SESTAVLJENI_POPUST = 88;
  PROSTI_POPUST = 77;
var
  HitraR : boolean = false;

type
  TdlgDolocila = class(TdlgOsnova)
    sqlCeniki: TFDQuery;
    sqlCenikiNAZIV: TStringField;
    sqlCenikiCENIK_ID: TFloatField;
    sqlSubGost: TFDQuery;
    sqlSubGostNAZIV: TStringField;
    sqlSubGostNAS_POSTA: TStringField;
    sqlSubGostNAS_KRAJ: TStringField;
    sqlSubGostOZNAKA: TStringField;
    sqlSubGostDAT_ROJSTVA: TDateTimeField;
    sqlSubGostSPOL: TStringField;
    sqlSubGostNAS_ULICA: TStringField;
    sqlSubGostTEL: TStringField;
    sqlSubGostEMAIL: TStringField;
    sqlSubGostDRZAVA_ID: TFloatField;
    sqlSubGostFAX: TStringField;
    sqlSubGostGOST_ID: TFloatField;
    sqlSubGostPOPUST_ID: TFloatField;
    sqlSubGostODSTOTEK: TFloatField;
    dsSubGost: TwwDataSource;
    sqlSubGostOPOMBA: TStringField;
    sqlSubGostSTATUS: TStringField;
    sqlSubGostCRM: TStringField;
    sqlSubGostPARTNER_ID: TFloatField;
    btnOpomba: TSpeedButton;
    sqlSubGostTEL_GSM: TStringField;
    sqlSubGostPOZOR: TStringField;
    sqlStoritveRezerv: TFDQuery;
    dsStoritveRezerv: TDataSource;
    sqlStoritveRezervVRSTA_STORITVE: TFloatField;
    sqlStoritveRezervSTORITEV_ID: TFloatField;
    sqlStoritveRezervCENIK_AI: TFloatField;
    sqlStoritveRezervPOGODBA_ID: TFloatField;
    sqlStoritveRezervOBLIKA_STORITVE: TFloatField;
    sqlStoritveRezervKOLICINA: TFloatField;
    sqlStoritveRezervCENA: TFloatField;
    sqlStoritveRezervVALUTA_ID: TFloatField;
    sqlStoritveRezervPLACNIK: TStringField;
    sqlStoritveRezervOBRAT_ID: TFloatField;
    sqlStoritveRezervNAC_OBR_STORITEV: TFloatField;
    sqlStoritveRezervAG_POPUST_ODS: TFloatField;
    sqlStoritveRezervNazivvrste: TStringField;
    sqlStoritveRezervNazivstoritve: TStringField;
    sqlStoritveRezervOznaka: TStringField;
    sqlStoritveRezervCenaStor: TFloatField;
    sqlStoritveRezervOblika: TStringField;
    sqlStoritveRezervKoliko: TFloatField;
    sqlStoritveRezervMark: TStringField;
    sqlStoritveRezervPlacnik_ZDR: TStringField;
    sqlStoritveRezervCenik: TStringField;
    sqlStoritveRezervNacObrStor: TStringField;
    Panel8: TPanel;
    Label8: TLabel;
    Label9: TLabel;
    cbObroki: TComboBox;
    btnObroki: TButton;
    DBGridStoritve: TDBGrid;
    cbDieta: TCheckBox;
    cbFlambe: TCheckBox;
    pnlStatNivoji: TPanel;
    pnlTel: TPanel;
    Label12: TLabel;
    Label13: TLabel;
    Label15: TLabel;
    dbTel: TDBEdit;
    dbFax: TDBEdit;
    dbEmail: TDBEdit;
    Label10: TLabel;
    edTipGosta: TDBEdit;
    edNazivTipaGosta: TEdit;
    btnTipG: TButton;
    LabelTP: TLabel;
    edTipProgram: TDBEdit;
    edNazivTipaProg: TEdit;
    btnTipP: TButton;
    PanelPK: TPanel;
    Label25: TLabel;
    btnProdKanal: TButton;
    edProdKanal: TDBEdit;
    edNazivProdKanal: TEdit;
    pnlPromoK: TPanel;
    Label36: TLabel;
    dbPromokoda: TDBEdit;
    pnlTipSobe: TPanel;
    Label5: TLabel;
    btnTipProst: TButton;
    LabelSobaLezisce: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Labelstotrok: TLabel;
    edOseb: TDBEdit;
    DBRadioGroup1: TDBRadioGroup;
    edTipProstora: TDBEdit;
    edSteviloSob: TDBEdit;
    editOseb: TEdit;
    edOtrok: TDBEdit;
    edNazivTipaProstora: TEdit;
    PanelProstoriSobe: TPanel;
    PanelSobe: TPanel;
    btnNovaSoba: TButton;
    btnVseSobe: TButton;
    btnSpreminjanje: TButton;
    btnBrisanjeSobe: TButton;
    btnBrisiVse: TButton;
    Label21: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    SumOseb: TLabel;
    SumSob: TLabel;
    pnlOtroci: TPanel;
    Label29: TLabel;
    Label30: TLabel;
    Label31: TLabel;
    Label32: TLabel;
    Label33: TLabel;
    Label37: TLabel;
    edOtrok_1: TDBEdit;
    edPopId_1: TDBEdit;
    edNazivPop_1: TEdit;
    edPopP_1: TDBEdit;
    edOtrok_2: TDBEdit;
    edPopId_2: TDBEdit;
    edNazivPop_2: TEdit;
    edPopP_2: TDBEdit;
    edOtrok_3: TDBEdit;
    edPopId_3: TDBEdit;
    edNazivPop_3: TEdit;
    edPopP_3: TDBEdit;
    dbPopZnesek: TDBEdit;
    dbPopZnesek1: TDBEdit;
    dbPopZnesek2: TDBEdit;
    cxDBDateEdit1: TcxDBDateEdit;
    cxDBDateEdit2: TcxDBDateEdit;
    cxDBDateEdit3: TcxDBDateEdit;
    pnlVP: TPanel;
    Label11: TLabel;
    DBRadioGroup2: TDBRadioGroup;
    pnlOpombeRezNaslov: TPanel;
    MemoHis2: TMemo;
    pnlOpombeGospNaslov: TPanel;
    MemoGis2: TMemo;
    pnlOpombeZdrNaslov: TPanel;
    MemoZis2: TMemo;
    pnlOpombePogodbeNaslov: TPanel;
    MemoPog2: TMemo;
    pnlProstoriDodatniPodatki: TPanel;
    pnlProstori: TPanel;
    pnlRekapitulacija: TPanel;
    Label22: TLabel;
    VredRez: TLabel;
    Label16: TLabel;
    Label34: TLabel;
    cxDBLabel1: TcxDBLabel;
    cxDBLabel2: TcxDBLabel;
    sqlRS_dnevni: TFDQuery;
    dsRS_dnevni: TDataSource;
    sqlRS_dnevniREZERVACIJA_ID: TFloatField;
    sqlRS_dnevniDOLOCILO_ID: TFloatField;
    sqlRS_dnevniID_PROFIL: TFloatField;
    sqlRS_dnevniOPIS_PROFIL: TStringField;
    sqlRS_dnevniKOLICINA: TFloatField;
    sqlRS_dnevniVRSTA_STORITVE: TFloatField;
    sqlRS_dnevniSTORITEV_ID: TFloatField;
    sqlRS_dnevniNAZIV: TStringField;
    sqlRS_dnevniDATUM: TDateTimeField;
    sqlRS_dnevniCENA: TFloatField;
    sqlRS_dnevniCenik: TStringField;
    sqlRS_dnevniPOGODBA_ID: TFloatField;
    sqlSubGostZZZS: TStringField;
    sqlRS_dnevniVRSTA_NAZIV: TStringField;
    sqlRS_dnevniOBRAT_ID: TFloatField;
    sqlRS_dnevniCENIK_AI: TFloatField;
    sqlRS_dnevniVALUTA_ID: TFloatField;
    sqlRS_dnevniOBLIKA_STORITVE: TFloatField;
    sqlRS_dnevniNAC_OBR_STORITEV: TFloatField;
    sqlRS_dnevniAG_POPUST_ODS: TFloatField;
    sqlRS_dnevniPLACNIK: TStringField;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    sqlRS_dnevniFIKSNA_CENA: TStringField;
    sqlRS_dnevniOBROKI: TStringField;
    sqlRS_dnevniKUHINJA_ID: TFloatField;
    sqlRS_dnevniZAJTRK: TStringField;
    sqlRS_dnevniKUHINJA_ID_K: TFloatField;
    sqlRS_dnevniKOSILO: TStringField;
    sqlRS_dnevniKUHINJA_ID_V: TFloatField;
    sqlRS_dnevniVECERJA: TStringField;
    cxGrid1DBTableView1REZERVACIJA_ID: TcxGridDBColumn;
    cxGrid1DBTableView1DOLOCILO_ID: TcxGridDBColumn;
    cxGrid1DBTableView1ID_PROFIL: TcxGridDBColumn;
    cxGrid1DBTableView1OPIS_PROFIL: TcxGridDBColumn;
    cxGrid1DBTableView1KOLICINA: TcxGridDBColumn;
    cxGrid1DBTableView1VRSTA_STORITVE: TcxGridDBColumn;
    cxGrid1DBTableView1VRSTA_NAZIV: TcxGridDBColumn;
    cxGrid1DBTableView1STORITEV_ID: TcxGridDBColumn;
    cxGrid1DBTableView1POGODBA_ID: TcxGridDBColumn;
    cxGrid1DBTableView1NAZIV: TcxGridDBColumn;
    cxGrid1DBTableView1DATUM: TcxGridDBColumn;
    cxGrid1DBTableView1CENA: TcxGridDBColumn;
    cxGrid1DBTableView1Cenik: TcxGridDBColumn;
    cxGrid1DBTableView1OBRAT_ID: TcxGridDBColumn;
    cxGrid1DBTableView1CENIK_AI: TcxGridDBColumn;
    cxGrid1DBTableView1VALUTA_ID: TcxGridDBColumn;
    cxGrid1DBTableView1OBLIKA_STORITVE: TcxGridDBColumn;
    cxGrid1DBTableView1NAC_OBR_STORITEV: TcxGridDBColumn;
    cxGrid1DBTableView1AG_POPUST_ODS: TcxGridDBColumn;
    cxGrid1DBTableView1PLACNIK: TcxGridDBColumn;
    cxGrid1DBTableView1FIKSNA_CENA: TcxGridDBColumn;
    cxGrid1DBTableView1OBROKI: TcxGridDBColumn;
    cxGrid1DBTableView1KUHINJA_ID: TcxGridDBColumn;
    cxGrid1DBTableView1ZAJTRK: TcxGridDBColumn;
    cxGrid1DBTableView1KUHINJA_ID_K: TcxGridDBColumn;
    cxGrid1DBTableView1KOSILO: TcxGridDBColumn;
    cxGrid1DBTableView1KUHINJA_ID_V: TcxGridDBColumn;
    cxGrid1DBTableView1VECERJA: TcxGridDBColumn;
    sqlRS_dnevniDatumOd: TDateTimeField;
    sqlRS_dnevniDatumDo: TDateTimeField;
    cxGrid1DBTableView1DatumOd: TcxGridDBColumn;
    cxGrid1DBTableView1DatumDo: TcxGridDBColumn;
    cdsRS_prikaz: TClientDataSet;
    cdsRS_prikazREZERVACIJA_ID: TFloatField;
    cdsRS_prikazDOLOCILO_ID: TFloatField;
    cdsRS_prikazID_PROFIL: TFloatField;
    cdsRS_prikazOPIS_PROFIL: TStringField;
    cdsRS_prikazKOLICINA: TFloatField;
    cdsRS_prikazVRSTA_STORITVE: TFloatField;
    cdsRS_prikazVRSTA_NAZIV: TStringField;
    cdsRS_prikazSTORITEV_ID: TFloatField;
    cdsRS_prikazPOGODBA_ID: TFloatField;
    cdsRS_prikazNAZIV: TStringField;
    cdsRS_prikazDATUM: TDateTimeField;
    cdsRS_prikazCENA: TFloatField;
    cdsRS_prikazCenik: TStringField;
    cdsRS_prikazOBRAT_ID: TFloatField;
    cdsRS_prikazCENIK_AI: TFloatField;
    cdsRS_prikazVALUTA_ID: TFloatField;
    cdsRS_prikazOBLIKA_STORITVE: TFloatField;
    cdsRS_prikazNAC_OBR_STORITEV: TFloatField;
    cdsRS_prikazAG_POPUST_ODS: TFloatField;
    cdsRS_prikazPLACNIK: TStringField;
    cdsRS_prikazFIKSNA_CENA: TStringField;
    cdsRS_prikazOBROKI: TStringField;
    cdsRS_prikazKUHINJA_ID: TFloatField;
    cdsRS_prikazZAJTRK: TStringField;
    cdsRS_prikazKUHINJA_ID_K: TFloatField;
    cdsRS_prikazKOSILO: TStringField;
    cdsRS_prikazKUHINJA_ID_V: TFloatField;
    cdsRS_prikazVECERJA: TStringField;
    cdsRS_prikazDatumOd: TDateTimeField;
    cdsRS_prikazDatumDo: TDateTimeField;
    cdsRS_prikazDni: TIntegerField;
    cxGrid1DBTableView1Dni: TcxGridDBColumn;
    sqlRS_dnevniDni: TIntegerField;
    sqlRS_dnevniDat_do: TDateField;
    cdsRS_prikazDat_do: TDateField;
    cxGrid1DBTableView1Dat_do: TcxGridDBColumn;
    sqlRS_dnevni_save: TFDQuery;
    sqlRS_dnevniPostrezba: TStringField;
    cdsRS_prikazPostrezba: TStringField;
    cxGrid1DBTableView1Postrezba: TcxGridDBColumn;
    sqlRS_dnevniKOLIKO_Z: TFloatField;
    sqlRS_dnevniKOLIKO_K: TFloatField;
    sqlRS_dnevniKOLIKO_V: TFloatField;
    cdsRS_prikazKOLIKO_Z: TFloatField;
    cdsRS_prikazKOLIKO_K: TFloatField;
    cdsRS_prikazKOLIKO_V: TFloatField;
    Splitter1: TSplitter;
    cpDolocilo: TCategoryPanelGroup;
    cpSplosno: TCategoryPanel;
    Label17: TLabel;
    cbObrat: TComboBox;
    Obdobje: TLabel;
    edObdobjeOd: TwwDBDateTimePicker;
    DTdatum_zac: TwwDBDateTimePicker;
    Label28: TLabel;
    dt_uraprihoda: TwwDBDateTimePicker;
    Label18: TLabel;
    edDni: TEdit;
    Label1: TLabel;
    edObdobjeDo: TwwDBDateTimePicker;
    dt_datum_kon: TwwDBDateTimePicker;
    Label2: TLabel;
    edPartner: TDBEdit;
    edNazivPartnerja: TEdit;
    btnPartner: TButton;
    SpeedButton3: TButton;
    PanelObracunTT: TPanel;
    Label38: TLabel;
    Label3: TLabel;
    pnlStatus: TPanel;
    Label35: TLabel;
    lblOpcija: TLabel;
    cbStatus: TComboBox;
    edOpcija: TDBEdit;
    cpPodatkiGosta: TCategoryPanel;
    pnlPodatkiGosta: TPanel;
    Label4: TLabel;
    btnGost: TButton;
    btnVsebGost: TButton;
    Label24: TLabel;
    btnDrzava: TButton;
    Label14: TLabel;
    grdSubGost: TwwDBGrid;
    Label27: TLabel;
    edNazivGosta: TDBEdit;
    edGost: TDBEdit;
    edDrzava: TDBEdit;
    edNazivDrzava: TEdit;
    cbVrstaC: TwwDBLookupCombo;
    Panel9: TPanel;
    lbl_R: TLabel;
    lbl_R_vr: TLabel;
    lbl_K: TLabel;
    lbl_K_vr: TLabel;
    SpeedButton5: TButton;
    PanelStatusGosta: TPanel;
    LabelStatusOdobril: TLabel;
    Label26: TLabel;
    edOseba: TDBEdit;
    edNazivOseba: TEdit;
    cbStatGost: TDBLookupComboBox;
    cpStatNivoji: TCategoryPanel;
    cpProstori: TCategoryPanel;
    cpStoritve: TCategoryPanel;
    Panel1: TPanel;
    Panel7: TPanel;
    SpeedButton2: TButton;
    SpeedButton6: TButton;
    Label23: TLabel;
    Panel4: TPanel;
    cpOsnStoritve: TCategoryPanel;
    Panel2: TPanel;
    cbPoDnevih: TcxCheckBox;
    Panel3: TPanel;
    SpeedButton4: TButton;
    SpeedButton1: TButton;
    ScrollBox1: TScrollBox;
    cbZadnjaStoritev: TcxComboBox;
    cbPrvaStoritev: TcxComboBox;
    edOpisPog: TDBEdit;
    cbObracTT: TcxComboBox;
    cbObracPrij: TcxComboBox;
    btnSpreminjanjeStoritve: TcxButton;
    btnNovaStoritev: TcxButton;
    btnBrisanjeStoritve: TcxButton;
    pnlOpombeDolocila: TPanel;
    Label39: TLabel;
    VR_BB: TLabel;
    N_VR_BB: TLabel;
    Label40: TLabel;
    edStarost_1: TcxDBSpinEdit;
    edStarost_2: TcxDBSpinEdit;
    edStarost_3: TcxDBSpinEdit;
    Label41: TLabel;
    Label42: TLabel;
    Label43: TLabel;
    Label44: TLabel;
    cpStoritveDodatno: TCategoryPanel;
    Panel13: TPanel;
    Panel14: TPanel;
    SpeedButton9: TButton;
    SpeedButton10: TButton;
    cxGrid2: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridLevel1: TcxGridLevel;
    sqlRS_dodatno: TFDQuery;
    dsRS_dodatno: TDataSource;
    sqlRS_dodatnoREZERVACIJA_ID: TFloatField;
    sqlRS_dodatnoDOLOCILO_ID: TFloatField;
    sqlRS_dodatnoPOZICIJA_ID: TFloatField;
    sqlRS_dodatnoNAZIV: TStringField;
    sqlRS_dodatnoKOLICINA: TFloatField;
    sqlRS_dodatnoCENA: TFloatField;
    sqlRS_dodatnoVREDNOST: TFloatField;
    cxGridDBTableView1REZERVACIJA_ID: TcxGridDBColumn;
    cxGridDBTableView1DOLOCILO_ID: TcxGridDBColumn;
    cxGridDBTableView1POZICIJA_ID: TcxGridDBColumn;
    cxGridDBTableView1NAZIV: TcxGridDBColumn;
    cxGridDBTableView1KOLICINA: TcxGridDBColumn;
    cxGridDBTableView1CENA: TcxGridDBColumn;
    cxGridDBTableView1VREDNOST: TcxGridDBColumn;
    btnNovoRS_dodatno: TButton;
    btnVsebinaRS_dodatno: TButton;
    btnStornoRD_dodatno: TButton;
    Label45: TLabel;
    cxGrid3: TcxGrid;
    cxGridDBTableView2: TcxGridDBTableView;
    cxGridLevel2: TcxGridLevel;
    cxGridDBTableView2PROSTOR_ID: TcxGridDBColumn;
    cxGridDBTableView2KOLIKO_OSEB: TcxGridDBColumn;
    cxGridDBTableView2NAZIV_OSEBA: TcxGridDBColumn;
    cxGridDBTableView2Opis_Lege: TcxGridDBColumn;
    cxGridDBTableView2Oprema: TcxGridDBColumn;
    cxGridDBTableView2GOST_ID: TcxGridDBColumn;
    cxGridDBTableView2VRSTA_PROSTORA: TcxGridDBColumn;
    cxGridDBTableView2REZERVACIJA_ID: TcxGridDBColumn;
    cxGridDBTableView2DOLOCILO_ID: TcxGridDBColumn;
    cxGridDBTableView2TIP_PROSTOR_ID: TcxGridDBColumn;
    cxGridDBTableView2KORISTI_OSEB: TcxGridDBColumn;
    cxGridDBTableView2DATUM_UPDATE: TcxGridDBColumn;
    cxGridDBTableView2Nazivprostora: TcxGridDBColumn;
    cxGridDBTableView2FIKSIRANA: TcxGridDBColumn;
    cxGrid3Level1: TcxGridLevel;
    cxGrid3DBTableView1: TcxGridDBTableView;
    cxGrid3DBTableView1GOST_ID: TcxGridDBColumn;
    cxGrid3DBTableView1PRIIMEK: TcxGridDBColumn;
    cxGrid3DBTableView1IME: TcxGridDBColumn;
    cxGrid3DBTableView1SPOL: TcxGridDBColumn;
    cxGrid3DBTableView1DAT_ROJSTVA: TcxGridDBColumn;
    cxGrid3DBTableView1DRZAVA_ID: TcxGridDBColumn;
    cxGrid3DBTableView1TIP_OS_DOK: TcxGridDBColumn;
    cxGrid3DBTableView1ID_OS_DOK: TcxGridDBColumn;
    cxGridDBTableView2Column1: TcxGridDBColumn;
    cbVerzija: TcxDBComboBox;
    sqlSubGostCrmId: TStringField;
    rgSpol: TcxDBRadioGroup;
    sqlRS_dnevni_MsSQL: TFDQuery;
    edPomembnost: TDBEdit;
    pnlPlacnik: TPanel;
    Label46: TLabel;
    edPlacnik: TDBEdit;
    btnPlacnik: TButton;
    edNazivPlacnika: TEdit;
    procedure cbPrvaStoritev_Change(Sender: TObject);
    procedure cbZadnjaStoritev_Change(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure edTipGostaKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edTipProstoraKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edPartnerKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edNazivGostaKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnSpreminjanjeClick(Sender: TObject);
    procedure btnNovaSobaClick(Sender: TObject);
    procedure btnBrisanjeSobeClick(Sender: TObject);
    procedure btnNovaStoritevClick(Sender: TObject);
    procedure btnBrisanjeStoritveClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGridStoritveKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnGostClick(Sender: TObject);
    procedure edObdobjeDoExit(Sender: TObject);
    procedure edSteviloSobExit(Sender: TObject);
    procedure edNazivGostaExit(Sender: TObject);
    procedure edTipGostaExit(Sender: TObject);
    procedure edTipProstoraExit(Sender: TObject);
    procedure edOsebExit(Sender: TObject);
    procedure edPartnerExit(Sender: TObject);
    procedure btnPartnerClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure edGostExit(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure edTipProgramExit(Sender: TObject);
    procedure edTipProgramKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormCreate(Sender: TObject);
    procedure edObdobjeOdExit(Sender: TObject);
    procedure cbObratChange(Sender: TObject);
    procedure edDniChange(Sender: TObject);
    procedure btnDrzavaClick(Sender: TObject);
    procedure edDrzavaExit(Sender: TObject);
    procedure edDrzavaKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cbObrokiChange(Sender: TObject);
    procedure btnTipGClick(Sender: TObject);
    procedure btnTipPClick(Sender: TObject);
    procedure btnTipProstClick(Sender: TObject);
    procedure cbDietaClick(Sender: TObject);
    procedure cbFlambeClick(Sender: TObject);
    procedure btnVsebGostClick(Sender: TObject);
    procedure DBGrid1Enter(Sender: TObject);
    procedure edOtrokExit(Sender: TObject);
    procedure editOsebExit(Sender: TObject);
    procedure DBRadioGroup1Exit(Sender: TObject);
    procedure DBRadioGroup1Enter(Sender: TObject);
    procedure edProdKanalExit(Sender: TObject);
    procedure edProdKanalKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnProdKanalClick(Sender: TObject);
    function Dodajanje:Boolean;
    function Spreminjanje:Boolean;
    procedure btnVseSobeClick(Sender: TObject);
    procedure cbVrstaCChange(Sender: TObject);
    procedure cbVrstaCExit(Sender: TObject);
    procedure edNazivGostaEnter(Sender: TObject);
    procedure edNazivGostaChange(Sender: TObject);
    procedure grdSubGostExit(Sender: TObject);
    procedure grdSubGostKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure Memo2Change(Sender: TObject);
    procedure Memo1Exit(Sender: TObject);
    procedure Memo1Enter(Sender: TObject);
    procedure PrikaziZasedenostSob;
    procedure cbObratExit(Sender: TObject);
    procedure edDniExit(Sender: TObject);
    procedure btnBrisiVseClick(Sender: TObject);
    procedure edOsebaKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edOsebaExit(Sender: TObject);
    procedure SpeedButton3Click(Sender: TObject);
    procedure Memo3Enter(Sender: TObject);
    procedure edOtrok_1Exit(Sender: TObject);
    procedure edOtrok_2Exit(Sender: TObject);
    procedure edOtrok_3Exit(Sender: TObject);
    procedure edPopId_1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edPopId_2KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edPopId_3KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edPopId_1Exit(Sender: TObject);
    procedure edPopId_2Exit(Sender: TObject);
    procedure edPopId_3Exit(Sender: TObject);
    procedure btnObrokiClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure Memo4Change(Sender: TObject);
    procedure grdSubGostCalcCellColors(Sender: TObject; Field: TField;
      State: TGridDrawState; Highlight: Boolean; AFont: TFont;
      ABrush: TBrush);
    procedure SpeedButton5Click(Sender: TObject);
    procedure edOpcijaChange(Sender: TObject);
    procedure edOpcijaExit(Sender: TObject);
    procedure cbStatusChange(Sender: TObject);
    procedure cbStatusExit(Sender: TObject);
    procedure btnSpreminjanjeStoritveClick(Sender: TObject);
    procedure dbEmailExit(Sender: TObject);
    procedure dbPopZnesekExit(Sender: TObject);
    procedure dbPopZnesek1Exit(Sender: TObject);
    procedure dbPopZnesek2Exit(Sender: TObject);
    procedure cxDBDateEdit1PropertiesEditValueChanged(Sender: TObject);
    procedure cxDBDateEdit2PropertiesEditValueChanged(Sender: TObject);
    procedure cxDBDateEdit3PropertiesEditValueChanged(Sender: TObject);
    procedure btnOkClick(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure btnOpombaClick(Sender: TObject);
    procedure cbObracPrijChange(Sender: TObject);
    procedure cbObracTTChange(Sender: TObject);
    procedure cbPoDnevihClick(Sender: TObject);
    procedure cdsRS_prikazCalcFields(DataSet: TDataSet);
    procedure cpDolociloMouseWheel(Sender: TObject; Shift: TShiftState; WheelDelta:
        Integer; MousePos: TPoint; var Handled: Boolean);
    procedure cpDolociloMouseWheelDown(Sender: TObject; Shift: TShiftState;
        MousePos: TPoint; var Handled: Boolean);
    procedure cpDolociloMouseWheelUp(Sender: TObject; Shift: TShiftState; MousePos:
        TPoint; var Handled: Boolean);
    procedure cpPodatkiGostaCollapse(Sender: TObject);
    procedure cpPodatkiGostaExpand(Sender: TObject);
    procedure cpProstoriCollapse(Sender: TObject);
    procedure cpProstoriExpand(Sender: TObject);
    procedure cpSplosnoCollapse(Sender: TObject);
    procedure cpSplosnoExpand(Sender: TObject);
    procedure cpStatNivojiCollapse(Sender: TObject);
    procedure cpStatNivojiExpand(Sender: TObject);
    procedure cpStoritveCollapse(Sender: TObject);
    procedure cpStoritveEnter(Sender: TObject);
    procedure cxDBPivotGrid1DATUMGetDisplayText(Sender: TcxPivotGridField; ACell:
        TcxPivotGridDataCellViewInfo; var AText: string);
    procedure cxDBPivotGrid1DATUMGetGroupValueDisplayText(Sender:
        TcxPivotGridField; const AGroupValue: Variant; var AText: string);
    procedure cxDBPivotGrid1DblClick(Sender: TObject);
    procedure cxDBPivotGrid1KeyDown(Sender: TObject; var Key: Word; Shift:
        TShiftState);
    procedure cxGrid1DBTableView1DblClick(Sender: TObject);
    procedure cxGrid1DBTableView1KeyDown(Sender: TObject; var Key: Word; Shift:
        TShiftState);
    procedure DBGridStoritveDblClick(Sender: TObject);
    procedure DBRadioGroup2Exit(Sender: TObject);
    procedure DBRadioGroup2Enter(Sender: TObject);
    procedure grdSubGostDblClick(Sender: TObject);
    procedure MemoGis2Change(Sender: TObject);
    procedure MemoHis2Change(Sender: TObject);
    procedure MemoHis2Enter(Sender: TObject);
    procedure MemoHis2Exit(Sender: TObject);
    procedure MemoZis2Change(Sender: TObject);
    procedure rgSpol_oldExit(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
    procedure SpeedButton2Click(Sender: TObject);
    procedure SpeedButton4Click(Sender: TObject);
    procedure SpeedButton6Click(Sender: TObject);
    procedure sqlRS_dnevniCalcFields(DataSet: TDataSet);
    procedure sqlStoritveRezervCalcFields(DataSet: TDataSet);
    procedure Postavi_cPanele;
    procedure ScrollBox1MouseWheelDown(Sender: TObject; Shift: TShiftState;
        MousePos: TPoint; var Handled: Boolean);
    procedure ScrollBox1MouseWheelUp(Sender: TObject; Shift: TShiftState; MousePos:
        TPoint; var Handled: Boolean);
    procedure edGostEnter(Sender: TObject);
    procedure edStarost_1Exit(Sender: TObject);
    procedure edStarost_2Exit(Sender: TObject);
    procedure edStarost_3Exit(Sender: TObject);
    procedure edStarost_1PropertiesEditValueChanged(Sender: TObject);
    procedure edStarost_2PropertiesEditValueChanged(Sender: TObject);
    procedure edStarost_3PropertiesEditValueChanged(Sender: TObject);
    procedure sqlRS_dodatnoNewRecord(DataSet: TDataSet);
    procedure sqlRS_dodatnoCalcFields(DataSet: TDataSet);
    procedure btnNovoRS_dodatnoClick(Sender: TObject);
    procedure btnVsebinaRS_dodatnoClick(Sender: TObject);
    procedure btnStornoRD_dodatnoClick(Sender: TObject);
    procedure cxGridDBTableView1EditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure cxGrid2Exit(Sender: TObject);
    procedure cxGridDBTableView1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure SpeedButton9Click(Sender: TObject);
    procedure SpeedButton10Click(Sender: TObject);
    procedure cpStoritveDodatnoCollapse(Sender: TObject);
    procedure cpStoritveDodatnoExpand(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure cxGridDBTableView2Column1GetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure cxGridDBTableView2StylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure cxGridDBTableView2CustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure cbStatGostExit(Sender: TObject);
    procedure sqlSubGostCalcFields(DataSet: TDataSet);
    procedure edPlacnikExit(Sender: TObject);
    procedure btnPlacnikClick(Sender: TObject);
    procedure edPlacnikKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edObdobjeOdEnter(Sender: TObject);
  private
    { Private declarations }
//    PrvotnoDolocilo : Integer;
    dlgDolocilaInClose : Boolean;
    FIzvajamoDropDown, Init, AutoCalc : Boolean;
    FPreskociPreverjanjeGosta, TestGost, VseOk : Boolean;
    FStatRez : String;
    SaveZased : string;
    SaveDATUM_ZAC : TDateTime;
    SaveVrstaProstora : integer;
    SaveGost_id : Double;
    procedure Postavi_Info_splosno;
    procedure Postavi_Info_gost;
    procedure Postavi_Info_stat;
    procedure Postavi_Info_prostori;
    procedure Postavi_Info_dodatno;
    procedure PoazurirajGumbeSob;
    procedure PoazurirajGrid;
    procedure PoazurirajCancel;
    procedure PoazurirajEnableNazivaGosta;
    procedure ZascitiPanelo(Zasciti:Boolean);override;
    procedure PodajSkupajSob_Oseb(Pozor : boolean);
    procedure PrikaziVrednostRez;
    function KontrolirajSkupajSob_OK(var K_S : integer) : boolean;
    procedure PodajTG_TP_PK;
    procedure KontrolaDvojneRezervacije;
    procedure PrikaziCRM_HOTEL(prikazi:boolean);
    procedure PostaviObrokeInFlambe(CenikAI : Integer);
    procedure PrevetiInPostaviCenik_TG_TP_PK(CenikAI : Integer);
    procedure PodatkiGostaIzSifranta;
    procedure OdbelajZneskovno_1(Proc : double);
    procedure OdbelajZneskovno_2(Proc : double);
    procedure OdbelajZneskovno_3(Proc : double);
    procedure OsveziInPreracunajPopuste(ID : integer);
    function ZapriDolocilo : boolean;
    procedure KontrolaDolocila;
    procedure NapolniGostaDolocilo;
    procedure NapolniOpomboPogodbe;
    procedure SpreminjanjeStoritve_old;
    procedure SpreminjanjeStoritve(Profil_ID, Vrsta,Sifra,Pogodba,Cenik_ai,Kolicina : integer; Cena,Popust : double; naziv : string;
                                            Valuta,Oblika,NacObrStor,Placnik,Obrat : integer;
                                            Obroki : string;
                                            SM_Z,SM_K,SM_V, Kol_Z,Kol_K,Kol_V : integer);
    procedure BrisanjeStoritve(Profil_ID, VS, S_ID, Pog_ID, C_AI, Kol, Oblika : integer; DatOd,DatDo : TDateTime; Cena : double; naziv : string);
    procedure BrisanjeStoritve_old;
//    procedure ObdelajStoritev(ID : integer);
    procedure Odpri_sqlRS_dnevni;
    { zasciti vnos v vsa polja dialoga }

//    var frmOpombeDolocila: TfrmROpombe;
    procedure LoadOpombe;
    procedure OsveziCategoryPanele;

    const clRed = $006A6AFF;
    const clGreen = $0091FF91;
    const clLime = $0091FF91;
  public
    { Public declarations }
    procedure PoazurirajGumbeStoritev;
    function HitraRezervacija:Boolean;
    { hitra rezervacija preko dolocil }
  end;

var
  dlgDolocila: TdlgDolocila;

implementation

uses
  DataDolocila, {$IFDEF Rec_plahta}
  FormZasedenostSobe, {$ENDIF}
  UnitListeREC, UnitKonvertSQL, UnitPrevod, StrFunc, DialogRezerv_obroki,
  DataKronologija, FormOpombeCrmGost, DialogGosti, Globals, DialogRezervacije,
  {DataOpombe, DialogOpombe,} AppGlob,DataRezervacije,DataSQL,global_params,
  DataSobeRezervacije, FormIzbiraProstora, DataTipiProstorov,
  DialogSobeRezervacije,DataDolocilaOsnova,RecpGlob,DataProstori,DataStor_Cenik,DataStoritveRezervacije,
  FormHitraStoritev,DataGostiIzbira,DataGosti,FormDodajPartner,FrmPartnerOracle,DataPartner, FormStylesRcp;

{$R *.DFM}


function TdlgDolocila.Dodajanje:Boolean;

  function InsertDovoljen : boolean;
  begin
    Result := true;

    if (dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger > 0) AND (MaxStevDolocila_prm > 0) then begin

      dmSQL.Query('SELECT COUNT(1) as cnt ' +
                    'FROM REZERV_DOLOCILA '+
                   'WHERE REZERVACIJA_ID = '+IntToStr(dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger),'dbRecepc');
      if not dmSQL.Prazno then
        Result := dmSQL.SQL.FieldByName('cnt').AsInteger < MaxStevDolocila_prm;

        if not Result then
          MessageDlg(PrevedenTekst('Presegli ste dovoljeno število doloèil rezervacije! Nadaljevanje ni možno!'),mtError,[mbOk],0);

    end;

  end;

begin
  dmDolocila.SprozenPost_Insert := false;
  dmDolocila.SprozenPost_Modif := false;
  TestGost := false;

  if InsertDovoljen then begin

  //  dmDolocila.tblDolocila.Insert; //
    Result := IzvediOperacijo(voDodajanje); //07.09.2017 mqarjan nekopmpatibilno s clientdataset

    if Result AND (dmGlaveRezervacij.JeKongres) AND (not JeRazbij) then
      dmDolocila.PopraviKontingent(0);

    if (not Result) AND dmDolocila.SprozenPost_Insert then
      dmDolocila.tblDolocila.Delete;

  end;
end;

function TdlgDolocila.Spreminjanje:Boolean;

begin
  dmDolocila.SprozenPost_Insert := false;
  dmDolocila.SprozenPost_Modif := false;
  TestGost := false;
//   dmDolocila.tblDolocila.Edit;
  dmDolocila.PrvoSteviloSob  := dmDolocila.tblDolocilaKOLIKO_SOB.AsInteger;
  dmDolocila.PrvoSteviloOseb := dmDolocila.tblDolocilaKOLIKO_OSEB.AsInteger;

  Result := IzvediOperacijo(voSpreminjanje);
   if dmDolocila.tblDolocila.State=dsEdit then
     result:=True
   else

  if Result AND (dmGlaveRezervacij.JeKongres) AND (not JeRazbij) then
    dmDolocila.PopraviKontingent(0);
end;


procedure TdlgDolocila.cbPrvaStoritev_Change(Sender: TObject);
begin
  if dmDolocila.tblDolocila.State=dsBrowse then
    dmDolocila.tblDolocila.Edit;

  with dmDolocila,cbPrvaStoritev do begin
    {tblDolocila['TIP_OBROK_P'] := Items[ItemIndex];}
    tblDolocila['TIP_OBROK_P'] := CrkeStoritve[ItemIndex+1];

   tblDolocila['OBROKI'] := DolociObrokeGledeNa(tblDolocilaTIP_OBROK_P.AsString,tblDolocilaTIP_OBROK_O.AsString);
   cbObroki.ItemIndex := IndeksOdObrokov(tblDolocilaOBROKI.AsString);
  end;
end;

procedure TdlgDolocila.cbZadnjaStoritev_Change(Sender: TObject);
begin
  if dmDolocila.tblDolocila.State=dsBrowse then
    dmDolocila.tblDolocila.Edit;

  with dmDolocila,cbZadnjaStoritev do begin
    {tblDolocila['TIP_OBROK_O'] := Items[ItemIndex];}
    tblDolocila['TIP_OBROK_O'] := CrkeStoritve[ItemIndex+1];


   tblDolocila['OBROKI'] := DolociObrokeGledeNa(tblDolocilaTIP_OBROK_P.AsString,tblDolocilaTIP_OBROK_O.AsString);
   cbObroki.ItemIndex := IndeksOdObrokov(tblDolocilaOBROKI.AsString);
  end;
end;

procedure TdlgDolocila.cbObrokiChange(Sender: TObject);
begin
  if dmDolocila.tblDolocila.State=dsBrowse then
    dmDolocila.tblDolocila.Edit;

  with dmDolocila,cbZadnjaStoritev do
    tblDolocila['OBROKI'] := ObrokiOdIndeksa(cbObroki.ItemIndex);
end;

procedure TdlgDolocila.FormShow(Sender: TObject);
var
  I,Rez,Dol : Integer;
  StDni,C : Integer;
  StDniStr : String;
  jezik,valuta : Integer;
  NacObrac,vrstacenik:integer;
  procent : double;
begin
//  self.WindowState:=wsMaximized;

  dlgDolocilaInClose := false;


  if (dmDolocila.tblDolocila.Active = false) then
    dmDolocila.tblDolocila.Active := true;

//  if Destinacija_prm = 0 then
//    dmRecpGlob.KreirajSeznamObratovRezD(dmDolocila.tblDolocilaOBRAT_ID.AsInteger)
//  else
//    RecpGlob.SeznamObratovRezD := RecpGlob.SeznamObratov;

  with cbObrat do
    begin
      Items.Assign(RecpGlob.SeznamObratov);
      ItemIndex := PozicijaObrata(dmDolocila.tblDolocilaOBRAT_ID.AsInteger);
    end;

  dmDolocila.SprozenModif_storitev := false;

  btnCancel.Enabled := True;
  cbObrat.Enabled := True;{(dmGlaveRezervacij.tblGlaveRezervacij['STATUS'] ='Z') AND   !!!!}
                     {(dmDolocila.tblDolocila.State = dsInsert);}


  SpeedButton3.Visible := dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger <> 0;
  memoPog2.Visible := SpeedButton3.Visible;
  pnlOpombePogodbeNaslov.visible:=memoPog2.Visible;
  if memoPog2.Visible then
    NapolniOpomboPogodbe;

  Panel9.Visible := false;

  if edOtrok.Visible OR RezOtrokPopust_prm then
    Label7.Caption := PrevedenTekst('Število odraslih');

  if (Recepcija_prm='PALACE') OR (Recepcija_prm='HIT') then
    pnlOpombeZdrNaslov.Caption := PrevedenTekst(' Opombe Wellness')
  else if (Recepcija_prm='BLED_GHT') OR (Recepcija_prm='ADRIA') then
    pnlOpombeZdrNaslov.Caption := PrevedenTekst(' Opombe Gostinstvo');


  Rez := dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger;
  Dol := dmDolocila.tblDolocilaDOLOCILO_ID.AsInteger;
// Igor 28.05.2013 >>
  FStatRez := dmDolocila.tblDolocilaSTATUS_D.AsString;
  with dmDolocila,cbStatus do begin
    I := Pos(tblDolocilaSTATUS_D.AsString,CrkeStatusa);
    if I=0 then I := 1;
    ItemIndex := I-1;
  end;
// Igor 28.05.2013 <<

  PoazurirajEnableNazivaGosta;
  if dmDolocila.tblDolocilaGOST_ID.AsFloat<>0 then
    dmKronologija.gdpr_gost(AppGlob.Uporabnik, dmDolocila.tblDolocilaGOST_ID.AsFloat, 1, 'HIS', c_gdrp_gost_vpogled);

  if Vpogled_rez_prm AND (dmDolocila.tblDolocila.State<>dsInsert) then begin
    if Vpogled_rez_obrat0_prm then
        dmKronologija.VpisiKronologijo(0 ,AppGlob.Uporabnik,Now,
                         'VPOGLED V REZERVACIJE - REZ:'+
                         IntToStr(dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger)+'/'+
                         IntToStr(dmDolocila.tblDolocilaDOLOCILO_ID.AsInteger) +
                         ' - '     + dmDolocila.tblDolocilaNAZIV_OSEBA.AsString)
    else
        dmKronologija.VpisiKronologijo(dmDolocila.tblDolocilaOBRAT_ID.AsInteger,AppGlob.Uporabnik,Now,
                         'VPOGLED V REZERVACIJE - REZ:'+
                         IntToStr(dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger)+'/'+
                         IntToStr(dmDolocila.tblDolocilaDOLOCILO_ID.AsInteger) +
                         ' - '     + dmDolocila.tblDolocilaNAZIV_OSEBA.AsString);
  end;


  PrikaziCRM_HOTEL(false);

  if dmDolocila.tblDolocilaPOGODBA_ID.AsInteger <> 0 then begin
    dmSQL.Query('select STATUS from POGODBA where POGODBA_ID='+IntToStr(dmDolocila.tblDolocilaPOGODBA_ID.AsInteger), 'dbRecepc');
    if not dmSQL.Prazno then
      dmGlaveRezervacij.JeKongres := JePosebnaPogodba(dmSQL.SQL.FieldByName('STATUS').AsString)
    else
      dmGlaveRezervacij.JeKongres := false;
  end
  else
    dmGlaveRezervacij.JeKongres := false;

  cbVrstaC.Visible := false;
  cbVrstaC.Enabled := false;
  Label27.Visible := false;
//  rgSpol.Width := 183;

// Igor 19.12.2013 >>
  if FALSE{CenikTG_TP_PK_prm} then begin
// Igor 19.12.2013 <<
    if (dmDolocila.tblDolocilaPOGODBA_ID.AsInteger = 0) OR
       (dmDolocila.tblDolocilaPOGODBA_ID.AsInteger >= MAX_POG_CENIK) then begin
      cbVrstaC.Visible := true;
      cbVrstaC.Enabled := true;
      Label27.Visible := true;
      rgSpol.Width := 120;
      Init := true;
      sqlCeniki.Close;
      {sqlCeniki.SQL.Text := KonvertSQL.Prevedi_SQL(
                            'select NAZIV,CENIK_ID from VRSTA_CENIKA '+
                            ' where VRSTA<2 '+
                            '   and REC_ZDR='+IntToStr(1)+
                            ' union '+
                            'select RPad(To_char(POGODBA_ID),30) as NAZIV, POGODBA_ID as CENIK_ID '+
                             ' from REZERV_DOLOCILA '+
                            ' where REZERVACIJA_ID='+IntToStr(dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger)+
                            ' order by NAZIV ');}
      {sqlCeniki.SQL.Text := 'select NAZIV,CENIK_ID from VRSTA_CENIKA '+
                            ' where VRSTA<2 '+
                            '   and REC_ZDR='+IntToStr(1)+
                            ' order by NAZIV ';}
      sqlCeniki.paramByName('MaxPogCen').AsInteger:=MAX_POG_CENIK;
      sqlCeniki.paramByName('Obrat').AsInteger:=dmDolocila.tblDolocilaOBRAT_ID.AsInteger;
      sqlCeniki.paramByName('DatOd').AsDateTime:=dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime;
      sqlCeniki.paramByName('DatDo').AsDateTime:=dmDolocila.tblDolocilaDATUM_KON.AsDateTime;
      sqlCeniki.Open;

      if dmDolocila.tblDolocila.State=dsInsert then
        sqlCeniki.Locate('CENIK_ID',IND_CENIK,[])
      else
        sqlCeniki.Locate('CENIK_ID',dmDolocila.tblDolocilaPOGODBA_ID.AsInteger,[]);
      Init := false;
      cbVrstaC.LookupValue :=  sqlCenikiNAZIV.AsString;
      PodajTG_TP_PK;
    end;
  end;

  { povezemo M-S }
  with dmSobeRezervacije do
    begin
      sqlSobeRezervacije.Params[0].AsInteger := Rez;
      sqlSobeRezervacije.Params[1].AsInteger := Dol;
    end;
  sqlStoritveRezerv.Params[0].AsInteger := Rez;
  sqlStoritveRezerv.Params[1].AsInteger := Dol;

  sqlRS_dnevni.paramByName('RezId').AsInteger := Rez;
  sqlRS_dnevni.paramByName('DolId').AsInteger := Dol;

  sqlRS_dodatno.paramByName('RezId').AsInteger := Rez;
  sqlRS_dodatno.paramByName('DolId').AsInteger := Dol;


  cbPoDnevih.Checked := false;
  PoazurirajGrid;

  edNazivDrzava.Text := NazivDrzave(dmDolocila.tblDolocilaDRZAVA_ID.AsInteger,jezik,valuta);
  edNazivTipaGosta.Text := NazivTipaGosta(dmDolocila.tblDolocilaTIP_GOST_ID.AsInteger, NacObrac,vrstacenik);
  edNazivTipaProg.Text := NazivTipaPrograma(dmDolocila.tblDolocilaTIP_PROGRAM_ID.AsInteger,vrstacenik);
  edNazivProdKanal.Text := NazivProdKanal(dmDolocila.tblDolocilaTIP_PK_ID.AsInteger);
  edNazivTipaProstora.Text := NazivTipaProstora(dmDolocila.tblDolocilaOBRAT_ID.AsInteger,
                                                dmDolocila.tblDolocilaVRSTA_PROSTORA.AsInteger,dmDolocila.tblDolocilaTIP_PROSTORA.AsInteger);
  if edNazivOseba.enabled AND (dmDolocila.tblDolocilaOSEBA_ID_STAT.AsInteger>0) then
    edNazivOseba.Text := NazivOsebja(dmDolocila.tblDolocilaOSEBA_ID_STAT.AsInteger)
  else
    edNazivOseba.Text := '';

  if (dmDolocila.tblDolocila.State = dsInsert) and (dmDolocila.tblDolocilaGOST_ID.AsFloat<>0) and (Recepcija_prm='KRKA_ZDR') then
    dmDolocila.tblDolocilaCalcFields(dmDolocila.tblDolocila);


  edOpisPog.Visible := dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger <> 0;


  edNazivPop_1.Text := '';
  edNazivPop_2.Text := '';
  edNazivPop_3.Text := '';
  with dmDolocila do
    if RezOtrokPopust_prm then begin
      if tblDolocilaPOPUST_ID.AsInteger <> 0 then
        edNazivPop_1.Text := NazivPopusta(tblDolocilaOBRAT_ID.AsInteger,tblDolocilaPOPUST_ID.AsInteger, procent);
      if tblDolocilaPOPUST_ID_1.AsInteger <> 0 then
        edNazivPop_2.Text := NazivPopusta(tblDolocilaOBRAT_ID.AsInteger,tblDolocilaPOPUST_ID_1.AsInteger, procent);
      if tblDolocilaPOPUST_ID_2.AsInteger <> 0 then
        edNazivPop_3.Text := NazivPopusta(tblDolocilaOBRAT_ID.AsInteger,tblDolocilaPOPUST_ID_2.AsInteger, procent);

      edPopId_1.Enabled := tblDolocilaKOLIKO_OTROK.AsInteger <> 0;
      edPopId_2.Enabled := tblDolocilaKOLIKO_OTROK_1.AsInteger <> 0;
      edPopId_3.Enabled := tblDolocilaKOLIKO_OTROK_2.AsInteger <> 0;

      dbPopZnesek.Visible := tblDolocilaPOPUST_ZNES.AsFloat <> 0;
      dbPopZnesek.Enabled := tblDolocilaPOPUST_ZNES.AsFloat <> 0;
      dbPopZnesek1.Visible := tblDolocilaPOPUST_ZNES_1.AsFloat <> 0;
      dbPopZnesek1.Enabled := tblDolocilaPOPUST_ZNES_1.AsFloat <> 0;
      dbPopZnesek2.Visible := tblDolocilaPOPUST_ZNES_2.AsFloat <> 0;
      dbPopZnesek2.Enabled := tblDolocilaPOPUST_ZNES_2.AsFloat <> 0;
      Label41.Visible := dbPopZnesek.Visible;
      Label42.Visible := dbPopZnesek1.Visible;
      Label43.Visible := dbPopZnesek2.Visible;

    end;


  with dmDolocila,cbPrvaStoritev do
    begin
      Caption := PrevedenTekst('Doloèilo ')+IntToStr(Rez)+'-'+IntToStr(Dol);
      I := Pos(tblDolocilaTIP_OBROK_P.AsString,CrkeStoritve);
      if I=0 then I := 1;
      ItemIndex := I-1;
    end;
  with dmDolocila,cbZadnjaStoritev do
    begin
      I := Pos(tblDolocilaTIP_OBROK_O.AsString,CrkeStoritve);
      if I=0 then I := 1;
      ItemIndex := I-1;

      if VarIsNull(tblDolocila['PARTNER_ID']) then
        edNazivPartnerja.Clear
      else
        edNazivPartnerja.Text := NazivPartnerja(tblDolocilaPARTNER_ID.AsInteger);

      if DolociloRez_Placnik_prm then begin
        if VarIsNull(tblDolocila['NAR_PARTNER_ID']) then
          edNazivPlacnika.Clear
        else
          edNazivPlacnika.Text := NazivPartnerja(tblDolocilaNAR_PARTNER_ID.AsInteger);
      end;

    end;

  with dmDolocila do
    cbObroki.ItemIndex := IndeksOdObrokov(tblDolocilaOBROKI.AsString);


//  if gbOP.Enabled then
//    ActiveControl := edObdobjeOd;

  dmGlaveRezervacij.JeNapotnica := dmGlaveRezervacij.tblGlaveRezervacij['STATUS'] = 'Z';
  if (dmDolocila.tblDolocila.State=dsInsert) AND
     (dmGlaveRezervacij.tblGlaveRezervacij['STATUS'] ='Z') then begin

    StDniStr := Trim(dmGlaveRezervacij.tblGlaveRezervacijSTEVILO_DNI.AsString);

    if Length(StDniStr) > 0 then begin
      I := Pos('+',StDniStr);
      if I>0 then
        StDniStr := Trim(Copy(StDniStr,1,I-1));

      Val(StDniStr,StDni,C);
      if C=0 then
        edDni.Text := IntToStr(StDni);
        {dmDolocila.tblDolocila['DATUM_KON'] := dmDolocila.tblDolocila['DATUM_ZAC'] + StDni;}
    end;
  end
  else begin
    try
      StDni := dmDolocila.tblDolocila['DATUM_KON'] - dmDolocila.tblDolocila['DATUM_ZAC'];
    except
      StDni := 1;
    end;
    edDni.Text := IntToStr(StDni);
  end;

  editOseb.Text := IntToStr(dmDolocila.tblDolocilaKOLIKO_OSEB.AsInteger -
                            dmDolocila.tblDolocilaKOLIKO_OTROK.AsInteger -
                            dmDolocila.tblDolocilaKOLIKO_OTROK_1.AsInteger -
                            dmDolocila.tblDolocilaKOLIKO_OTROK_2.AsInteger);

  cbDieta.Checked := dmDolocila.tblDolocilaDIETA.AsInteger=1;
  cbFlambe.Checked := dmDolocila.tblDolocilaFLAMBE.AsInteger=1;
  cbObracTT.ItemIndex := dmDolocila.tblDolocilaNAC_OBR_TT.AsInteger;
  cbObracPrij.ItemIndex := dmDolocila.tblDolocilaNAC_OBR_PRIJAVNINA.AsInteger;

  if (not dmDolocila.OpombaJePolna) AND
     (not (JeKopija AND (dmDolocila.tblDolocila.State = dsInsert))) then begin
    MemoHis2.Text := dmDolocila.tblDolocilaOPOMBA.AsString;
    MemoHis2.Text := TrimRight(MemoHis2.Text + dmDolocila.tblDolocilaOPOMBA2.AsString);

    MemoGis2.Text := TrimRight(dmDolocila.tblDolocilaOPOMBA_G.AsString);

    MemoZis2.Text := dmDolocila.tblDolocilaOPOMBA_Z.AsString;
    MemoZis2.Text := TrimRight(MemoZis2.Text + dmDolocila.tblDolocilaOPOMBA_Z2.AsString);
  end;
  dmDolocila.OpombaJePolna := false;

  PodajSkupajSob_Oseb(false);
  PrikaziVrednostRez;

  if (dmDolocila.tblDolocila.State<>dsInsert) then
    PrikaziZasedenostSob;

//  DBRadioGroup2.ReadOnly := dmDolocila.tblDolocila.State<>dsInsert;
  grdSubGost.Top := edNazivGosta.Top+edNazivGosta.Height; { 110;}
  grdSubGost.Left := edDrzava.left;
  grdSubGost.Width := cpDolocilo.Width - grdSubGost.Left - 10;
  grdSubGost.Visible := false;
  grdSubGost.BringToFront; // nagaja èe je opcija vklopljena saj prekrije podatke

  Postavi_cPanele;
  if dmDolocila.tblDolocila.State <> dsInsert then
    Postavi_Info_stat;

//  if dmDolocila.tblDolocila.State=dsInsert then begin
//    pnlProstori.Enabled:=False;
//    pnlStatNivoji.Enabled:=False;
//  end;
  if edObdobjeOd.CanFocus then
    edObdobjeOd.SetFocus;

  // Opombe
  if g_ModulOpombe and g_Opombe_Dolocila then
  begin
    ScrollBox1.Visible := False;
    pnlOpombeDolocila.Width := 350;
    pnlOpombeDolocila.Visible := True;
    LoadOpombe;
  end else
  begin
    ScrollBox1.Visible := True;
    pnlOpombeDolocila.Visible := False;
  end;
end;

procedure TdlgDolocila.FormActivate(Sender: TObject);
begin
  if (dmDolocila.tblDolocila.State=dsInsert) AND (dmGlaveRezervacij.SifraGosta<>0) then begin
    if SAVA_Tocka_prm then
      PrikaziCRM_HOTEL(false)
    else
      PrikaziCRM_HOTEL(true);
  end;
end;


procedure TdlgDolocila.PodajTG_TP_PK;
var
  NacObrac,vrstacenik:integer;
  t_g,t_p,p_k : integer;
begin
  if (dmDolocila.tblDolocila.State=dsInsert) then begin
    dmSQL.Query('select TIP_GOST_ID, TIP_PROGRAM_ID, TIP_PK_ID '+
                   ' from VRSTA_CENIKA where CENIK_ID='+IntToStr(dmDolocila.tblDolocilaPOGODBA_ID.AsInteger), 'dbRecepc');
    if not dmSQL.Prazno then begin
      t_g:= dmSQL.SQL.FieldByName('TIP_GOST_ID').AsInteger;
      t_p:= dmSQL.SQL.FieldByName('TIP_PROGRAM_ID').AsInteger;
      p_k:= dmSQL.SQL.FieldByName('TIP_PK_ID').AsInteger;

      if t_g <> 0 then begin
        dmDolocila.tblDolocilaTIP_GOST_ID.AsInteger := t_g;
        edNazivTipaGosta.Text := NazivTipaGosta(dmDolocila.tblDolocilaTIP_GOST_ID.AsInteger, NacObrac,vrstacenik);
      end;

      if t_p <> 0 then begin
        dmDolocila.tblDolocilaTIP_PROGRAM_ID.AsInteger := t_p;
        edNazivTipaProg.Text := NazivTipaPrograma(dmDolocila.tblDolocilaTIP_PROGRAM_ID.AsInteger,vrstacenik);
      end;

      if p_k <> 0 then begin
        dmDolocila.tblDolocilaTIP_PK_ID.AsInteger := p_k;
        edNazivProdKanal.Text := NazivProdKanal(dmDolocila.tblDolocilaTIP_PK_ID.AsInteger);
      end;
    end;
  end;
end;


procedure TdlgDolocila.PrikaziZasedenostSob;
begin
{$IFDEF Rec_plahta}
  try
    if frmZasedenostSobe.Visible then begin

      frmZasedenostSobe.OsveziPodatkeInPrikaz(dmDolocila.tblDolocilaOBRAT_ID.AsInteger,
                                              dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime,
                                              dmDolocila.tblDolocilaDATUM_KON.AsDateTime);
      frmZasedenostSobe.Refresh;
    end;
  except
  end;


(*
  try
    if dlgPlahta.Visible {.Active} then begin
      if frmZasedenostSobe.Visible then
        frmZasedenostSobe.Close;

      frmZasedenostSobe.Show;
      frmZasedenostSobe.FormStyle := fsStayOnTop;

      frmZasedenostSobe.edDatumOd.Date := dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime;
      frmZasedenostSobe.edDatumDo.Date := dmDolocila.tblDolocilaDATUM_KON.AsDateTime;
      frmZasedenostSobe.PostaviPodatkeInPregled;

      dlgDolocila.Activate;
    end;
  except
  end;  *)

{$ENDIF}
end;

procedure TdlgDolocila.cbDietaClick(Sender: TObject);
begin
  if dmDolocila.tblDolocila.State=dsBrowse then
    dmDolocila.tblDolocila.Edit;

  dmDolocila.tblDolocilaDIETA.AsInteger := Ord(cbDieta.Checked);
end;

procedure TdlgDolocila.cbFlambeClick(Sender: TObject);
begin
  if dmDolocila.tblDolocila.State=dsBrowse then
    dmDolocila.tblDolocila.Edit;

  dmDolocila.tblDolocilaFLAMBE.AsInteger := Ord(cbFlambe.Checked);
end;

procedure TdlgDolocila.PrikaziVrednostRez;
var
  V : integer;
begin
  if DnevneCene_prm then
    VredRez.Caption := FormatFloat('###,###,##0.00',
                                   dmDolocila.VrednostRezervacije(dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger,
                                                                  dmDolocila.tblDolocilaDOLOCILO_ID.AsInteger,
                                                                  0, '*', V))
  else
    VredRez.Caption := FormatFloat('###,###,##0.00',
                                   dmDolocila.PodajVrednostRezervacije(dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger,
                                                                       dmDolocila.tblDolocilaDOLOCILO_ID.AsInteger, 0,0,0, V, -1));


//   ObdelajVR_BB;
//  with dmDolocila do begin
//    sqlVR_BB.Close;
//    sqlVR_BB.paramByName('RezId').AsInteger:=dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger;
//    sqlVR_BB.paramByName('DolId').AsInteger:=dmDolocila.tblDolocilaDOLOCILO_ID.AsInteger;
//    sqlVR_BB.paramByName('Verzija').AsString:='*';
//
//    sqlVR_BB.Open;
//
//    if not (sqlVR_BB.Eof and sqlVR_BB.Bof) then begin
//      VR_BB.Caption := FormatFloat('###,###,##0.00',sqlVR_BBVR.AsFloat);
//      N_VR_BB.Caption := FormatFloat('###,###,##0.00',sqlVR_BBN_VR.AsFloat);
//    end
//    else begin
//      VR_BB.Caption := '';
//      N_VR_BB.Caption := '';
//    end;
//  end;

end;

procedure TdlgDolocila.PodajSkupajSob_Oseb(Pozor : boolean);
var
  S,O : integer;
begin
  S := 0;
  O := 0;

  try
    dmSQL.Query('SELECT COUNT(PROSTOR_ID) as Sob, SUM(KOLIKO_OSEB) as Oseb ' +
                  'FROM REZERV_PROSTORI '+
                 'WHERE REZERVACIJA_ID = '+IntToStr(dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger) +
                  ' and DOLOCILO_ID = '+IntToStr(dmDolocila.tblDolocilaDOLOCILO_ID.AsInteger),'dbRecepc');
    if not dmSQL.Prazno then begin
      S := dmSQL.SQL.FieldByName('Sob').AsInteger;
      O := dmSQL.SQL.FieldByName('Oseb').AsInteger;
    end;
  except
  end;

  SumSob.Caption := IntToStr(S);
  SumOseb.Caption := IntToStr(O);

  if dmDolocila.tblDolocilaKOLIKO_SOB.AsInteger > S then
    SumSob.Color := clLime
  else
    SumSob.Color := clRed;

  if dmDolocila.tblDolocilaKOLIKO_OSEB.AsInteger > O then
    SumOseb.Color := clLime
  else
    SumOseb.Color := clRed;

  if Pozor AND (dmDolocila.tblDolocilaKOLIKO_SOB.AsInteger < S) then begin
    if Prevedi_prm then
      SplosnaNapaka('Sve fiksno rezervisane sobe su stavljene !')
    else
      SplosnaNapaka('Prekoraèeno je število fizièno rezerviranih sob !');
  end;
end;

function TdlgDolocila.KontrolirajSkupajSob_OK(var K_S : integer) : boolean;
var
  S,O : integer;
begin
  S := 0;
  O := 0;

  try
    dmSQL.Query('SELECT COUNT(PROSTOR_ID) as Sob, SUM(KOLIKO_OSEB) as Oseb ' +
                  'FROM REZERV_PROSTORI '+
                 'WHERE REZERVACIJA_ID = '+IntToStr(dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger) +
                  ' and DOLOCILO_ID = '+IntToStr(dmDolocila.tblDolocilaDOLOCILO_ID.AsInteger),'dbRecepc');
    if not dmSQL.Prazno then begin
      S := dmSQL.SQL.FieldByName('Sob').AsInteger;
      O := dmSQL.SQL.FieldByName('Oseb').AsInteger;
    end;
  except
  end;

  K_S := S;
  Result := true;

  if (dmDolocila.tblDolocilaKOLIKO_SOB.AsInteger <= S) then begin
    if (Recepcija_prm='PALACE') OR (Recepcija_prm='HIT') OR (Recepcija_prm='BLED_GHT') then begin
      MessageDlg(PrevedenTekst('Vse fizièno rezervirane sobe so podane! Nadaljevanje ni možno!'),mtError,[mbOk],0);
      Result := false;
    end
    else begin
      if Prevedi_prm then
        Result := MessageDlg(PrevedenTekst('Sve fiksno rezervisane sobe su stavljene! Nastavim ?'),mtConfirmation, [mbYes, mbNo], 0) = mrYes
      else
        Result := MessageDlg(PrevedenTekst('Vse fizièno rezervirane sobe so podane! Nadaljujem ?'),mtConfirmation, [mbYes, mbNo], 0) = mrYes;
    end;
  end;
end;


procedure TdlgDolocila.btnNovaSobaClick(Sender: TObject);
var
  TipProstor,Prostor,KolS, i : Integer;
  Napaka, Prosto_L : LongInt;
  Multi, VecTP, SobeIstiTP : boolean;
  Tekst : string;

  function KontrolaIstiTP : boolean;
  var
    TP, i : integer;
  begin
    TP := 0;
    Result := false;

    with dmSobeRezervacije,dmDolocila, frmIzbiraProstora.DBGrid1, frmIzbiraProstora.DBGrid1.datasource.dataset do begin

      for i:= 0 to SelectedList.Count-1 do begin
        if i < (tblDolocilaKOLIKO_SOB.AsInteger - KolS) then begin

          GotoBookmark(SelectedList.items[i]);

          if TP=0 then begin
            TP := frmIzbiraProstora.sqlProstori.FieldByName('TIP_PROSTOR_ID').AsInteger;
            Result := true;
          end
          else if Result then
            Result := TP = frmIzbiraProstora.sqlProstori.FieldByName('TIP_PROSTOR_ID').AsInteger;

        end;
      end;
    end;
  end;

  function SobaJeNeuporabne : boolean;
  begin
    Result := false;

    try
      with dmDolocila do
        dmSQL.Query('select PROSTOR_ID from PROSTOR ' +
                     'where PROSTOR_ID = '+IntToStr(Prostor) +
                      ' and OBRAT_ID = '+IntToStr(tblDolocilaOBRAT_ID.AsInteger) +
                      ' and STATUS_N = 3 '+
                      ' and DAT_NEUPORAB_OD < '+FormatSQLDate(tblDolocilaDATUM_KON.AsDateTime) +
                      ' and DAT_NEUPORAB_DO > '+FormatSQLDate(tblDolocilaDATUM_ZAC.AsDateTime) +
                    ' union '+
                    'select PROSTOR_ID from PROSTOR_STANJE ' +
                     'where PROSTOR_ID = '+IntToStr(Prostor) +
                      ' and OBRAT_ID = '+IntToStr(tblDolocilaOBRAT_ID.AsInteger) +
                      ' and STATUS = 3 '+
                      ' and DATUM_OD < '+FormatSQLDate(tblDolocilaDATUM_KON.AsDateTime) +
                      ' and DATUM_DO > '+FormatSQLDate(tblDolocilaDATUM_ZAC.AsDateTime), 'dbRecepc');

      Result := (not dmSQL.Prazno) AND
                (dmSQL.SQL.FieldByName('PROSTOR_ID').AsInteger = Prostor);

    except
    end;
  end;

  procedure ZapisiSobo(edit : boolean);
  begin
    if Prostor=0 then Exit;
    with dmSobeRezervacije,dmDolocila,frmIzbiraProstora do begin
      if SobaJeZeIzbrana(tblDolocilaREZERVACIJA_ID.AsInteger,
                         tblDolocilaDOLOCILO_ID.AsInteger,
                         Prostor) then begin
        if Prevedi_prm then
          SplosnaNapaka('Soba je veè odabrana !')
        else
          SplosnaNapaka('Ta soba je že izbrana !');
      end
      else if SobaJeNeuporabne then begin
        if Prevedi_prm then
          Tekst := PrevedenTekst('Soba ')+IntToStr(Prostor)+PrevedenTekst(' je u odabranom razdoblju neupotrebljiva!')
        else
          Tekst := PrevedenTekst('Soba ')+IntToStr(Prostor)+PrevedenTekst(' je v izbranem obdobju neuporabna!');

        Application.MessageBox(PChar(Tekst), PChar(PrevedenTekst('Napaka')),
                                MB_ICONHAND+MB_OK);
      end
      else if (tblDolocilaVRSTA_PROSTORA.AsInteger = 0) AND
              (not Invert_Prosto(tblDolocilaOBRAT_ID.AsInteger,
                                tblDolocilaVRSTA_PROSTORA.AsInteger,
                                TipProstor,  { tblDolocilaTIP_PROSTORA.AsInteger, }
                                Prostor, { stevilka sobe }
                                tblDolocilaTIP_GOST_ID.AsInteger,
                                tblDolocilaDATUM_ZAC.AsDateTime,
                                tblDolocilaDATUM_KON.AsDateTime,
                                1, { operacija zasedanja }
                                1, { koliko oseb - probamo samo za eno }
                                DolociM_Z,
                                Napaka, Prosto_L)) then begin
        if Prevedi_prm then
          Tekst := PrevedenTekst('Sobe ')+IntToStr(Prostor)+PrevedenTekst(' nije moguèe rezervisati !')
        else
          Tekst := PrevedenTekst('Sobe ')+IntToStr(Prostor)+PrevedenTekst(' ni možno rezervirati !');

        Application.MessageBox(PChar(Tekst), PChar(PrevedenTekst('Napaka')),
                                MB_ICONHAND+MB_OK);
      end
      else begin
        PoazurirajCancel;

        KontrolaDolocila;


//        if SobeIstiTP AND (dmDolocila.tblDolocilaTIP_PROSTORA.AsInteger<>TipProstor)then begin
//          if dmDolocila.tblDolocila.State=dsBrowse then
//            dmDolocila.tblDolocila.Edit;
//
//          dmDolocila.tblDolocilaTIP_PROSTORA.AsInteger := TipProstor;
//          dmDolocila.tblDolocilaPostaviPost;
//        end;


        sqlSobeRezervacije.Insert;
        sqlSobeRezervacije.FieldByName('REZERVACIJA_ID').AsFloat := tblDolocilaREZERVACIJA_ID.AsFloat;
        sqlSobeRezervacije['DOLOCILO_ID'] := tblDolocilaDOLOCILO_ID.AsInteger;

        sqlSobeRezervacije['VRSTA_PROSTORA']  := tblDolocilaVRSTA_PROSTORA.AsInteger;
        sqlSobeRezervacije['TIP_PROSTOR_ID']  := TipProstor;  { tblDolocilaTIP_PROSTORA.AsInteger;}
        sqlSobeRezervacije['PROSTOR_ID']      := Prostor;

        if tblDolocilaKOLIKO_SOB.AsInteger = 1 then
          sqlSobeRezervacije['KOLIKO_OSEB']  := tblDolocilaKOLIKO_OSEB.AsInteger
        else if (tblDolocilaKOLIKO_SOB.AsInteger > 1) AND (Round(tblDolocilaKOLIKO_OSEB.AsInteger/tblDolocilaKOLIKO_SOB.AsInteger)>=1) then
          sqlSobeRezervacije['KOLIKO_OSEB']  := Round(tblDolocilaKOLIKO_OSEB.AsInteger/tblDolocilaKOLIKO_SOB.AsInteger)
        else
          sqlSobeRezervacije['KOLIKO_OSEB']  := dmTipiProstorov.KapacitetaSobe(tblDolocilaVRSTA_PROSTORA.AsInteger,tblDolocilaTIP_PROSTORA.AsInteger);
        sqlSobeRezervacije['KORISTI_OSEB'] := 0;

//        if edit then begin
        if false then begin // naziv gosta prepiše vedno!!!
          if (tblDolocilaPARTNER_ID.asinteger=0) OR
             ((tblDolocilaPARTNER_ID.asinteger<>0) AND
              (tblDolocilaNAZIV_OSEBA.AsString<>edNazivPartnerja.Text)) then begin
            sqlSobeRezervacije['NAZIV_OSEBA'] := tblDolocilaNAZIV_OSEBA.AsString;

            if tblDolocilaGOST_ID.Value <> 0 then
              sqlSobeRezervacije['GOST_ID'] := tblDolocilaGOST_ID.Value;
          end;
        end
        else begin
          sqlSobeRezervacije['NAZIV_OSEBA'] := tblDolocilaNAZIV_OSEBA.AsString;

          if tblDolocilaGOST_ID.Value <> 0 then
            sqlSobeRezervacije['GOST_ID'] := tblDolocilaGOST_ID.Value;
        end;


        if edit then
          dlgSobeRezervacije.Dodajanje
        else
          sqlSobeRezervacije.Post;


//        if SobeIstiTP AND (dmDolocila.tblDolocilaTIP_PROSTORA.AsInteger<>TipProstor)then begin
//          if dmDolocila.tblDolocila.State=dsBrowse then
//            dmDolocila.tblDolocila.Edit;
//
//          dmDolocila.tblDolocilaTIP_PROSTORA.AsInteger := TipProstor;
//          dmDolocila.tblDolocilaPostaviPost;
//        end;


      end;
    end;
  end;

begin
  if not ZapriDolocilo then Exit;

  if not btnNovaSoba.Enabled then Exit;

  if not KontrolirajSkupajSob_OK(KolS) then Exit;

  if cxGrid3.CanFocus then
    cxGrid3.SetFocus;


  with dmSobeRezervacije,dmDolocila,frmIzbiraProstora do begin
    Multi := (tblDolocilaKOLIKO_SOB.AsInteger - KolS) > 1;
    VecTP := sqlSobeRezervacije.Eof and sqlSobeRezervacije.Bof;
    if IzbiraProstora(Multi, VecTP,
                      tblDolocilaOBRAT_ID.AsInteger, dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger,
                      tblDolocilaVRSTA_PROSTORA.AsInteger, tblDolocilaTIP_PROSTORA.AsInteger,
                      tblDolocilaDATUM_ZAC.AsDateTime,tblDolocilaDATUM_KON.AsDateTime,
                      tblDolocilaALI_ZASEDA_LEZ.AsString,
                      TipProstor,Prostor) then begin

      with frmIzbiraProstora.DBGrid1, frmIzbiraProstora.DBGrid1.datasource.dataset do begin

        if SelectedList.Count > 0 then begin

          DisableControls;

          SobeIstiTP := KontrolaIstiTP;

          if SobeIstiTP then begin
            for i:= 0 to SelectedList.Count-1 do begin
              if i < (tblDolocilaKOLIKO_SOB.AsInteger - KolS) then begin

                GotoBookmark(SelectedList.items[i]);

                TipProstor := frmIzbiraProstora.sqlProstori.FieldByName('TIP_PROSTOR_ID').AsInteger;
                Prostor := frmIzbiraProstora.sqlProstori.FieldByName('PROSTOR_ID').AsInteger;

                ZapisiSobo(false);
              end;
            end;
          end
          else
            MessageDlg(PrevedenTekst('Izbrane sobe niso istega tipa! Razdeli doloèilo!'),mtError,[mbOk],0);


          SelectedList.clear;
          EnableControls;
          frmIzbiraProstora.sqlProstori.Close;
        end
        else begin
          SobeIstiTP := true;
          ZapisiSobo(true);
        end;

        PoazurirajGumbeSob;
        PodajSkupajSob_Oseb(false);

      end;
    end
    else begin
      with frmIzbiraProstora.DBGrid1, frmIzbiraProstora.DBGrid1.datasource.dataset do begin
        if SelectedList.Count > 0 then
          SelectedList.clear;
        frmIzbiraProstora.sqlProstori.Close;
      end;
    end;
  end;
end;

procedure TdlgDolocila.btnVseSobeClick(Sender: TObject);
var
  OK : boolean;
  Iti,KolS : integer;
  Tekst : string;
begin
  if not ZapriDolocilo then Exit;

  if not btnNovaSoba.Enabled then Exit;

  if not KontrolirajSkupajSob_OK(KolS) then Exit;

  if cxGrid3.CanFocus then
    cxGrid3.SetFocus;

  if Prevedi_prm then
    Tekst := 'Potvrdi zapis svih soba'
  else
    Tekst := 'Potrdi zapisovanje vseh sob';

 if MessageDlg(PrevedenTekst(Tekst),mtConfirmation, [mbYes, mbNo], 0) = mrYes then
    with dmSobeRezervacije,dmDolocila,frmIzbiraProstora do
      if SeznamProstihSob(tblDolocilaOBRAT_ID.AsInteger,
                          tblDolocilaVRSTA_PROSTORA.AsInteger, tblDolocilaTIP_PROSTORA.AsInteger,
                          tblDolocilaDATUM_ZAC.AsDateTime,tblDolocilaDATUM_KON.AsDateTime) then begin

        PoazurirajCancel;
        OK := false;
        Iti := 1;

        sqlProstori.First;
        while (not sqlProstori.EOF) AND (Iti <= (tblDolocilaKOLIKO_SOB.AsInteger - KolS)) do begin

          sqlSobeRezervacije.Insert;
          sqlSobeRezervacije.FieldByName('REZERVACIJA_ID').AsFloat := tblDolocilaREZERVACIJA_ID.AsFloat;
          sqlSobeRezervacije['DOLOCILO_ID'] := tblDolocilaDOLOCILO_ID.AsInteger;
          sqlSobeRezervacije['PROSTOR_ID']  := frmIzbiraProstora.sqlProstoriPROSTOR_ID.AsInteger;
          if tblDolocilaKOLIKO_SOB.AsInteger = 1 then
            sqlSobeRezervacije['KOLIKO_OSEB']  := tblDolocilaKOLIKO_OSEB.AsInteger
          else if (tblDolocilaKOLIKO_SOB.AsInteger > 1) AND (Round(tblDolocilaKOLIKO_OSEB.AsInteger/tblDolocilaKOLIKO_SOB.AsInteger)>=1) then
            sqlSobeRezervacije['KOLIKO_OSEB']  := Round(tblDolocilaKOLIKO_OSEB.AsInteger/tblDolocilaKOLIKO_SOB.AsInteger)
          else
            sqlSobeRezervacije['KOLIKO_OSEB']  := dmTipiProstorov.KapacitetaSobe(tblDolocilaVRSTA_PROSTORA.AsInteger,tblDolocilaTIP_PROSTORA.AsInteger);
          sqlSobeRezervacije['VRSTA_PROSTORA']  := tblDolocilaVRSTA_PROSTORA.AsInteger;
          sqlSobeRezervacije['TIP_PROSTOR_ID']  := tblDolocilaTIP_PROSTORA.AsInteger;
          sqlSobeRezervacije['KORISTI_OSEB'] := 0;

          sqlSobeRezervacije['NAZIV_OSEBA'] := tblDolocilaNAZIV_OSEBA.AsString;

          if tblDolocilaGOST_ID.Value <> 0 then
            sqlSobeRezervacije['GOST_ID'] := tblDolocilaGOST_ID.Value;

          dmSobeRezervacije.sqlSobeRezervacije.Post;

          Inc(Iti);
          sqlProstori.Next;
        end;

        sqlProstori.Close;

        PoazurirajGumbeSob;
        PodajSkupajSob_Oseb(false);
      end;
end;


procedure TdlgDolocila.btnBrisanjeSobeClick(Sender: TObject);
var
  Tekst : string;
begin
  if not btnBrisanjeSobe.Enabled then Exit;
  with dmSobeRezervacije do
    begin
      PoazurirajCancel;

      if cxGrid3.CanFocus then
        cxGrid3.SetFocus;

      if Prevedi_prm then
        Tekst := 'Potvrdi brisanje sobe'
      else
        Tekst := 'Brišem tekoèo sobo ?';
      SplosnoBrisanje(sqlSobeRezervacije,Tekst);
      PoazurirajGumbeSob;
      PodajSkupajSob_Oseb(false);
    end;
end;

procedure TdlgDolocila.btnBrisiVseClick(Sender: TObject);
var
  Tekst : string;
begin
  if not btnBrisanjeSobe.Enabled then Exit;
  with dmSobeRezervacije do
    begin
      PoazurirajCancel;

      if cxGrid3.CanFocus then
        cxGrid3.SetFocus;

      if Prevedi_prm then
        Tekst := 'Potvrdi brisanje svih soba'
      else
        Tekst := 'Potrdi brisanje vseh sob';

      if MessageDlg(PrevedenTekst(Tekst),mtConfirmation, [mbYes, mbNo], 0) = mrYes then begin

        sqlSobeRezervacije.First;

        while not sqlSobeRezervacije.EOF do begin

          if sqlSobeRezervacijeFIKSIRANA.AsInteger = 1 then
            sqlSobeRezervacije.Next
          else
            sqlSobeRezervacije.Delete;
        end;

      end;
      PoazurirajGumbeSob;
      PodajSkupajSob_Oseb(false);
    end;
end;

procedure TdlgDolocila.btnCancelClick(Sender: TObject);
begin
//  showMessage('Kje je problem ?');
// if dmdolocila.tblDolocila.state<>dsBrowse
//  dmdolocila.tblDolocila.cancel;
  inherited;

end;

procedure TdlgDolocila.PoazurirajGumbeSob;
begin
  with dmSobeRezervacije do begin
    dmSobeRezervacije.sqlSobeRezervacije.Close;
    dmSobeRezervacije.sqlSobeRezervacije.Open;

    btnBrisanjeSobe.Enabled := not (sqlSobeRezervacije.EOF and sqlSobeRezervacije.BOF);
    btnBrisiVse.Enabled := btnBrisanjeSobe.Enabled;
    btnSpreminjanje.Enabled := btnBrisanjeSobe.Enabled;

    edTipProstora.Enabled := not btnBrisanjeSobe.Enabled;
    DBRadioGroup2.ReadOnly := not edTipProstora.Enabled;
    cbObrat.Enabled := not btnBrisanjeSobe.Enabled;
    btnTipProst.Enabled := not btnBrisanjeSobe.Enabled;

  end;
end;

procedure TdlgDolocila.PostaviObrokeInFlambe(CenikAI : Integer);
var
  Z,K,V,SifraZ,SifraK,SifraV:Integer;
  Indeks, IndeksP,IndeksO : integer;
  Zapri,Opozori : boolean;

  function OpozoriloOK : boolean;
  var
    Tekst : string;
  begin
    if Prevedi_prm then
      Tekst := 'Usluga i podani obroci nisu složeni!'
    else
      Tekst := 'Storitev in podani obroki niso skladni!';
    MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
    Result := true;
  end;

  function ObrokiStoritve(Dan : TdateTime) : string;
  begin
    Result := '';
    dmSQL.Query('select CENIK_AI, OBROKI, DATUM from REZERV_STORITVE_DNEVNI ' +
                 'where REZERVACIJA_ID = '+IntToStr(dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger) +
                  ' and DOLOCILO_ID = '+IntToStr(dmDolocila.tblDolocilaDOLOCILO_ID.AsInteger) +
                  ' and VRSTA_STORITVE = 3 '+
                  ' and DATUM = '+FormatSQLDate(Dan),'dbRecepc');

    if not dmSQL.Prazno then
      Result := dmSQL.SQL.FieldByName('OBROKI').AsString;
  end;

begin
  with dmDolocila do
    try
      if ObrokiIzVsehStoritev_prm then
        DolociObrokeIzRezervacije(tblDolocilaREZERVACIJA_ID.AsInteger,tblDolocilaDOLOCILO_ID.AsInteger,
                                  Z,K,V,SifraZ,SifraK,SifraV)
      else
        DolociObrokeStoritve(CenikAI,Z,K,V,SifraZ,SifraK,SifraV);

      Zapri := false;
      if dmDolocila.tblDolocila.State=dsBrowse then begin
        dmDolocila.tblDolocila.Edit;
        Zapri := true;
      end;

      Indeks := IndeksOdObrokov(IntToStr(Z)+IntToStr(K)+IntToStr(V));

      IndeksP := IndeksOdObrokov(ObrokiStoritve(dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime));
      IndeksO := IndeksOdObrokov(ObrokiStoritve(dmDolocila.tblDolocilaDATUM_KON.AsDateTime-1));
//      if IndeksP='' then
//        IndeksP := Indeks;
//      if IndeksO='' then
//        IndeksO := Indeks;
      Opozori := false;
//--
      if (IndeksP in [0,1]) AND (tblDolocilaTIP_OBROK_P.AsString <> 'N') then begin
        Opozori := true;
        tblDolocilaTIP_OBROK_P.AsString := 'N';
        cbPrvaStoritev.ItemIndex := Pos(tblDolocilaTIP_OBROK_P.AsString,CrkeStoritve)-1;
      end
      else if (not (IndeksP in [0,1])) AND (tblDolocilaTIP_OBROK_P.AsString <> 'K') AND (tblDolocilaTIP_OBROK_P.AsString <> 'V') then begin
        Opozori := true;
        if Recepcija_prm='BLED_GHT' then
          tblDolocilaTIP_OBROK_P.AsString:='V'
        else
          tblDolocilaTIP_OBROK_P.AsString:='K';
        cbPrvaStoritev.ItemIndex := Pos(tblDolocilaTIP_OBROK_P.AsString,CrkeStoritve)-1;
      end;

      if (IndeksO in [0]) AND (tblDolocilaTIP_OBROK_O.AsString <> 'N') then begin
        Opozori := true;
        tblDolocilaTIP_OBROK_O.AsString := 'N';
        cbZadnjaStoritev.ItemIndex := Pos(tblDolocilaTIP_OBROK_O.AsString,CrkeStoritve)-1;
      end
      else if (IndeksO in [1]) AND (tblDolocilaTIP_OBROK_O.AsString <> 'Z') then begin
        Opozori := true;
        tblDolocilaTIP_OBROK_O.AsString := 'Z';
        cbZadnjaStoritev.ItemIndex := Pos(tblDolocilaTIP_OBROK_O.AsString,CrkeStoritve)-1;
      end
      else if (IndeksO in [2,3]) AND (tblDolocilaTIP_OBROK_O.AsString <> 'Z') then begin
        Opozori := true;
        tblDolocilaTIP_OBROK_O.AsString := 'Z';
        cbZadnjaStoritev.ItemIndex := Pos(tblDolocilaTIP_OBROK_O.AsString,CrkeStoritve)-1;
      end
      else if (IndeksO in [4]) AND (tblDolocilaTIP_OBROK_P.AsString = 'K') AND (tblDolocilaTIP_OBROK_O.AsString <> 'Z') then begin
        Opozori := true;
        tblDolocilaTIP_OBROK_O.AsString:='Z';
        cbZadnjaStoritev.ItemIndex := Pos(tblDolocilaTIP_OBROK_O.AsString,CrkeStoritve)-1;
      end
      else if (IndeksO in [4]) AND (tblDolocilaTIP_OBROK_P.AsString = 'V') AND (tblDolocilaTIP_OBROK_O.AsString <> 'K') then begin
        Opozori := true;
        tblDolocilaTIP_OBROK_O.AsString:='K';
        cbZadnjaStoritev.ItemIndex := Pos(tblDolocilaTIP_OBROK_O.AsString,CrkeStoritve)-1;
      end;

//      if Opozori then
//        OpozoriloOK;


//--


      if (cbObroki.ItemIndex <> Indeks) AND
         (not ((cbObroki.ItemIndex=2)AND(Indeks=3))) {AND
         OpozoriloOK} then begin { ne ce je HB-K in HB-V }
        if (Indeks=3) AND (tblDolocilaTIP_OBROK_P.AsString='K') then
          cbObroki.ItemIndex := 2
        else if (Indeks=4) AND
                (((tblDolocilaTIP_OBROK_P.AsString<>'K') AND (tblDolocilaTIP_OBROK_O.AsString='Z')) OR
                 ((tblDolocilaTIP_OBROK_P.AsString='V') AND (tblDolocilaTIP_OBROK_O.AsString<>'Z'))) then begin
//          if Recepcija_prm='BLED_GHT' then begin
//            tblDolocilaTIP_OBROK_P.AsString:='V';
//            tblDolocilaTIP_OBROK_O.AsString:='K';
//          end
//          else begin
//            tblDolocilaTIP_OBROK_P.AsString:='K';
//            tblDolocilaTIP_OBROK_O.AsString:='Z';
//          end;
//          cbPrvaStoritev.ItemIndex := Pos(tblDolocilaTIP_OBROK_P.AsString,CrkeStoritve)-1;
//          cbZadnjaStoritev.ItemIndex := Pos(tblDolocilaTIP_OBROK_O.AsString,CrkeStoritve)-1;
          cbObroki.ItemIndex := Indeks;
        end
        else
          cbObroki.ItemIndex := Indeks;
        tblDolocila['OBROKI'] := ObrokiOdIndeksa(cbObroki.ItemIndex);
      end;

      if SifraZ<>0 then begin
        dmSQL.Query('select MAX(STS_AKT) as STS_AKT from STORITEV where VRSTA_STORITVE=2 '+
                      ' and STORITEV_ID in ('+IntToStr(SifraZ)+','+IntToStr(SifraK)+','+IntToStr(SifraV)+')','dbRecepc');

        if not dmSQL.Prazno then
          cbFlambe.Checked := dmSQL.SQL.FieldByName('STS_AKT').AsInteger=1;
      end;

      if Zapri then begin
        dmDolocila.tblDolocilaPostaviPost;
        //dmDolocila.tblDolocila.Post;
      end;

    except
    end
end;

// Igor 16.12.2013 >>
procedure TdlgDolocila.PrevetiInPostaviCenik_TG_TP_PK(CenikAI : Integer);
var
  Pog_id : integer;
  TG,TP,PK : integer;
  TG_p,TP_p,PK_p : integer;
  Zapri : boolean;
  NacObrac,vrstacenik:integer;
begin
  VseOk := true;
  if CenikTG_TP_PK_prm then begin
    TG_p := 0;
    TP_p := 0;
    PK_p := 0;
    if dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger <> 0 then begin
      dmSQL.Query('select TIP_GOST_ID, TIP_PROGRAM_ID, TIP_PK_ID '+
                   ' from POGODBA where POGODBA_ID='+IntToStr(dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger), 'dbRecepc');
      if not dmSQL.Prazno then begin
        TG_p:= dmSQL.SQL.FieldByName('TIP_GOST_ID').AsInteger;
        TP_p:= dmSQL.SQL.FieldByName('TIP_PROGRAM_ID').AsInteger;
        PK_p:= dmSQL.SQL.FieldByName('TIP_PK_ID').AsInteger;
      end;
    end;


    dmSQL.Query('select CENIK.POGODBA_ID, VRSTA_CENIKA.TIP_GOST_ID, VRSTA_CENIKA.TIP_PROGRAM_ID, VRSTA_CENIKA.TIP_PK_ID '+
                 ' from CENIK, VRSTA_CENIKA '+
                ' where CENIK.POGODBA_ID = VRSTA_CENIKA.CENIK_ID '+
                  ' and VRSTA_CENIKA.REC_ZDR = 1 '+
                  ' and CENIK.CENIK_AI= '+ IntToStr(CenikAI),'dbRecepc');

    if not dmSQL.Prazno then begin

      Pog_id := dmSQL.SQL.FieldByName('POGODBA_ID').AsInteger;

      if TG_p<>0 then
        TG := TG_p
      else
        TG := dmSQL.SQL.FieldByName('TIP_GOST_ID').AsInteger;

      if TP_p<>0 then
        TP := TP_p
      else
        TP := dmSQL.SQL.FieldByName('TIP_PROGRAM_ID').AsInteger;

      if PK_p<>0 then
        PK := PK_p
      else
        PK := dmSQL.SQL.FieldByName('TIP_PK_ID').AsInteger;

      Zapri := false;
      if dmDolocila.tblDolocila.State=dsBrowse then begin
        dmDolocila.tblDolocila.Edit;
        Zapri := true;
      end;

      with dmDolocila do begin

        if dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger = 0 then
          tblDolocilaPOGODBA_ID.AsInteger := Pog_id;

        if (TG <> 0) AND (tblDolocilaTIP_GOST_ID.AsInteger <> TG) then begin
          if MessageDlg(PrevedenTekst('Tip gosta v ceniku ni skladen s podatkom v doloèilu rezervacije! Potrdi prepis podatka ?'),mtConfirmation, [mbYes, mbNo], 0) = mrYes then begin
            tblDolocilaTIP_GOST_ID.AsInteger := TG;
            edNazivTipaGosta.Text := NazivTipaGosta(dmDolocila.tblDolocilaTIP_GOST_ID.AsInteger, NacObrac,vrstacenik);
          end
        end;

        if (TP <> 0) AND (tblDolocilaTIP_PROGRAM_ID.AsInteger <> TP) then begin
          if MessageDlg(PrevedenTekst('Tip programa v ceniku ni skladen s podatkom v doloèilu rezervacije! Potrdi prepis podatka ?'),mtConfirmation, [mbYes, mbNo], 0) = mrYes then begin
            tblDolocilaTIP_PROGRAM_ID.AsInteger := TP;
            edNazivTipaProg.Text := NazivTipaPrograma(dmDolocila.tblDolocilaTIP_PROGRAM_ID.AsInteger,vrstacenik);
          end;
        end;

        if (PK <> 0) AND (tblDolocilaTIP_PK_ID.AsInteger <> PK) then begin
          if MessageDlg(PrevedenTekst('Prodajni kanal v ceniku ni skladen s podatkom v doloèilu rezervacije! Potrdi prepis podatka ?'),mtConfirmation, [mbYes, mbNo], 0) = mrYes then begin
            tblDolocilaTIP_PK_ID.AsInteger := PK;
            edNazivProdKanal.Text := NazivProdKanal(dmDolocila.tblDolocilaTIP_PK_ID.AsInteger);
          end;
        end;
      end;

      if Zapri then begin
        VseOk := dmDolocila.tblDolocilaPostaviPost;
        //dmDolocila.tblDolocila.Post;
      end;

    end;
  end;
end;
// Igor 16.12.2013 <<

procedure TdlgDolocila.KontrolaDolocila;
begin
// marjan 24.05.2016
  if (dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger=0) or (dmDolocila.tblDolocila.Bof and dmDolocila.tblDolocila.eof) then Begin
    dmKronologija.VpisiKronologijo(dmDolocila.tblDolocilaOBRAT_ID.AsInteger,AppGlob.Uporabnik,Now,
                 'NAPAKA VPISA REZERVACIJE - REZ:'+
                 IntToStr(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger)+'/'+
                 IntToStr(dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger)+'/'+
                 IntToStr(dmDolocila.tblDolocilaDOLOCILO_ID.AsInteger));
    if dmDolocila.tblDolocila.ChangeCount>0 then begin
      if dmDolocila.tblDolocila.state<>dsBrowse then
         dmDolocila.tblDolocilaPostaviPost;
         //dmDolocila.tblDolocila.post;

      dmDolocila.tblDolocila.ApplyUpdates(-1);
      if dmDolocila.tblDolocila.changecount>0 then Begin
         dmDolocila.tblDolocila.cancelupdates;
         dmDolocila.tblDolocila.active:=false;
         dmDolocila.tblDolocila.active:=true;
         exit;
      end;
    end;
    dmDolocila.tblDolocila.Refresh;
  End;
end;


procedure TdlgDolocila.btnNovaStoritevClick(Sender: TObject);
var
//  DovoljeneVrsteStoritev : TMnozicaVrstStoritev;
  TekocaVrsta,Vrsta,Sifra,Pogodba,Cenik_ai,Oblika,Kolicina,NacObrStor,Valuta,Placnik,Obrat, Kat : Integer;
  Cena, CenaDnevna,Cenik_Cena, Popust : Double;
  CenaStor_str,Popust_str,Fiksna_cena : string;
  Glava : string;
  DatOd, DatDo, D1,D2 : TDateTime;
  Obroki : string;
  SM_Z,SM_K,SM_V, Kol_Z,Kol_K,Kol_V : integer;
  OK : boolean;
begin
  if not ZapriDolocilo then Exit;

  //  DovoljeneVrsteStoritev := [3..6];
  with dmStoritveRezervacije,dmDolocila do
    if BivanjeZeIzbrano(tblDolocilaREZERVACIJA_ID.AsInteger,
                        tblDolocilaDOLOCILO_ID.AsInteger) then
      begin
        TekocaVrsta := 5;
        Glava := 'Dodatne';
//        if ZeIzbraniDveDajatvi(tblDolocilaREZERVACIJA_ID.AsInteger,
//                               tblDolocilaDOLOCILO_ID.AsInteger) then
//          begin
//            {SplosnaNapaka('Izbrati je možno samo dve dajatvi !');
//            Exit;}
////            Exclude(DovoljeneVrsteStoritev,4); { izlocimo bivanje }
//            TekocaVrsta := 5;
//            Glava := 'Dodatne';
//          end
//        else
//          begin
////            Exclude(DovoljeneVrsteStoritev,3); { izlocimo bivanje }
//            TekocaVrsta := 4;
//            Glava := 'Dajatev';
//          end;
      end
    else
      begin
        TekocaVrsta := 3; { po defoltu bivanje }
        Glava := 'Bivanje';
      end;

  Kat := KategorijaTipaProstora(0,0,dmDolocila.tblDolocilaTIP_PROSTORA.AsInteger);
  Vrsta := TekocaVrsta;
  Kolicina := dmDolocila.tblDolocilaKOLIKO_OSEB.AsInteger;
  if frmHitraStoritev.IzbiraStoritve(1, Kat, Vrsta,Glava,
                                     Sifra,Pogodba,Cenik_ai,Valuta,Oblika,Kolicina,
                                     Cena,Popust, NacObrStor,Placnik, Obrat,
                                     DatOd, DatDo, Obroki, SM_Z,SM_K,SM_V, Kol_Z,Kol_K,Kol_V) then
    with dmStoritveRezervacije,dmDolocila do begin
//     if StoritevJeZeIzbrana(tblDolocilaREZERVACIJA_ID.AsInteger,
//                           tblDolocilaDOLOCILO_ID.AsInteger,Vrsta,Sifra) then begin
      if StoritevJeZeIzbrana(tblDolocilaREZERVACIJA_ID.AsInteger,
                             tblDolocilaDOLOCILO_ID.AsInteger,
                             Vrsta,Sifra, Oblika, DatOd, DatDo, Cena) then begin
        if Prevedi_prm then
          SplosnaNapaka('Usluga veè je odabrana !')
        else
          SplosnaNapaka('Ta storitev je že izbrana !')
      end

      else begin
        if (Vrsta=bivanje) AND BivanjeZeIzbrano(tblDolocilaREZERVACIJA_ID.AsInteger,
                                                tblDolocilaDOLOCILO_ID.AsInteger) then begin

//          if MessageDlg(PrevedenTekst('Osnovna storitev (bivanje) je že podana! Prekinitev ?'),mtConfirmation, [mbYes, mbNo], 0) <> mrNo then
//            Exit;
          MessageDlg(PrevedenTekst('Osnovna storitev (bivanje) je že podana! '),mtError,[mbOk],0);
          Exit;

        end;

        PoazurirajCancel;

        KontrolaDolocila;

        if Popust<>0 then
          Fiksna_cena := 'D'
        else
          Fiksna_cena := 'N';

        if (Vrsta>=5) AND (Oblika=0) AND (DatOd <> dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime) then begin
          D1 := DatOd;
          D2 := DatOd;
        end
        else if (Vrsta=5) AND (Oblika=1) then begin
          D1 := DatOd;
          D2 := DatDo;
        end
        else begin
          D1 := dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime;
          D2 := dmDolocila.tblDolocilaDATUM_KON.AsDateTime;
        end;


        OK := ZapisiRezerv_storitve_DnevneCene(dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger,
                                               dmDolocila.tblDolocilaDOLOCILO_ID.AsInteger,
                                               dmDolocila.tblDolocilaOBRAT_ID.AsInteger,
                                               D1, D2,
                                               dmDolocila.tblDolocilaKOLIKO_OSEB.AsInteger,
                                               dmDolocila.tblDolocilaTIP_PROSTORA.AsInteger,
                                               Pogodba,Vrsta,Sifra,Cenik_ai,Valuta,Cena,Popust,
                                               Oblika,Kolicina,NacObrStor,Placnik, Obrat,Fiksna_cena,
                                               Obroki, SM_Z,SM_K,SM_V, Kol_Z,Kol_K,Kol_V);
        if DnevneCene_prm AND (Vrsta=3) then begin

          CenaDnevna := Cena;
          try
            dmSQL.Query('select VR/CNT as CENA '+
                        'from ( '+
                         ' select sum(CENA) VR, count(1) CNT '+
                         ' from REZERV_STORITVE_DNEVNI '+
                         ' where REZERVACIJA_ID = '+IntToStr(dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger) +
                           ' and DOLOCILO_ID = '+IntToStr(dmDolocila.tblDolocilaDOLOCILO_ID.AsInteger) +
                           ' and VRSTA_STORITVE=3 ) D','dbRecepc');
            if not dmSQL.Prazno then begin
              CenaDnevna := dmSQL.SQL.FieldByName('CENA').AsFloat;
            end;



            dmSQL.Query('select coalesce(KOLICINA,1) Dni_Paket '+
                         ' from CENIK_SEST '+
                        ' where CENIK_AI = '+IntToStr(Cenik_ai) +
                          ' and VRSTA_STORITVE = 1','dbRecepc');
            CenaDnevna := CenaDnevna * dmSQL.SQL.FieldByName('Dni_Paket').AsFloat;

            Cenik_Cena := CenaStoritve(Cenik_ai,Valuta);
            if Cenik_Cena<>0 then
              Cena := Cenik_Cena;

            if (Cena <> CenaDnevna) AND (Cena <> 0) then begin
              Popust := 100 - (CenaDnevna * 100 / Cena);
              Cena := CenaDnevna;
            end;

          except
          end;
        end
        else
          OK := true;


        str(Cena:15:5,CenaStor_str);
        str(Popust:15:5,Popust_str);
        if Popust<>0 then
          Fiksna_cena := 'D'
        else
          Fiksna_cena := 'N';


        if OK then begin

          dmSQL.Exec('INSERT INTO REZERV_STORITVE '+
                            '( REZERVACIJA_ID, DOLOCILO_ID, VRSTA_STORITVE, STORITEV_ID, '+
                              'POGODBA_ID, VALUTA_ID, AG_POPUST_ODS, OBRAT_ID, '+
                              'CENA, CENIK_AI, OBLIKA_STORITVE, KOLICINA, NAC_OBR_STORITEV, FIKSNA_CENA, PLACNIK ) '+
                     'VALUES ('+IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger)+','+
                                IntToStr(tblDolocilaDOLOCILO_ID.AsInteger)+','+
                                IntToStr(Vrsta)+','+
                                IntToStr(Sifra)+','+
                                IntToStr(Pogodba)+','+
                                IntToStr(Valuta)+','+
                                Popust_str+','+
                                IntToStr(Obrat)+','+
                                CenaStor_str+','+
                                IntToStr(Cenik_ai)+','+
                                IntToStr(Oblika)+','+
                                IntToStr(Kolicina)+','+
                                IntToStr(NacObrStor)+','+
                                ''''+Fiksna_cena+''''+','+
                                IntToStr(Placnik)+')', 'DBRECEPC');


          dmKronologija.VpisiKronologijo(tblDolocilaOBRAT_ID.AsInteger,AppGlob.Uporabnik,Now,
                       'VPIS STORITVE REZ. - REZ:'+
                       IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger)+'/'+
                       IntToStr(tblDolocilaDOLOCILO_ID.AsInteger)+
                       ' - S:'  + IntToStr(Vrsta)+'/'+
                                  IntToStr(Sifra) +'/'+
                                  IntToStr(Pogodba) +' '+
                                  NazivStoritve(Vrsta,Sifra) +
                       ' ( '+Trim(FormatFloat('',Kolicina))+' x '+Trim(FormatFloat('##,###,##0.00', Cena))+' )');
        end;

            {tblStoritveRezervacije.Insert;
            tblStoritveRezervacije['REZERVACIJA_ID'] := tblDolocila['REZERVACIJA_ID'];
            tblStoritveRezervacije['DOLOCILO_ID'] := tblDolocila['DOLOCILO_ID'];
            tblStoritveRezervacije['VRSTA_STORITVE'] := Vrsta;
            tblStoritveRezervacije['STORITEV_ID'] := Sifra;
            tblStoritveRezervacije['POGODBA_ID'] := Pogodba;
            tblStoritveRezervacije['VALUTA_ID'] := Valuta;
            tblStoritveRezervacije['AG_POPUST_ODS'] := Popust;
            tblStoritveRezervacije['OBRAT_ID'] := Obrat;
            tblStoritveRezervacije['CENA'] := Cena;
            tblStoritveRezervacije['CENIK_AI'] := Cenik_ai;
            tblStoritveRezervacije['OBLIKA_STORITVE'] := Oblika;
            tblStoritveRezervacije['KOLICINA'] := Kolicina;
            tblStoritveRezervacije['PLACNIK'] := IntToStr(Placnik);

            tblStoritveRezervacije.Post;}

        PoazurirajGumbeStoritev;

        cdsRS_prikaz.Locate('VRSTA_STORITVE;STORITEV_ID;DATUM', VarArrayOf([Vrsta,Sifra,DatOd]),[]);

        if ObrokiIzVsehStoritev_prm then
          PostaviObrokeInFlambe(Cenik_ai)
        else if (Vrsta=bivanje) AND (Cenik_ai<>0) then
          PostaviObrokeInFlambe(Cenik_ai);

        if (Vrsta=bivanje) AND (Cenik_ai<>0) then
          PrevetiInPostaviCenik_TG_TP_PK(Cenik_ai);

        if (Vrsta=bivanje) then
          OsveziInPreracunajPopuste(0);

        if (Vrsta=bivanje) then
          LoadOpombe;

        if (Vrsta=bivanje) then
          SprozenModif_storitev := true;


      end;

      PrikaziVrednostRez;
//      sqlStoritveRezerv.Close;     odpiranje je že v PoazurirajGumbeStoritev
//      sqlStoritveRezerv.Open;
//
//      Odpri_sqlRS_dnevni;

    end;
end;

procedure TdlgDolocila.btnOkClick(Sender: TObject);
begin
//  showMessage('Kje je problem ?');
// if dmdolocila.tblDolocila.state<>dsBrowse
//  dmdolocila.tblDolocila.Post;
  inherited;

end;

procedure TdlgDolocila.btnOpombaClick(Sender: TObject);
//var
//  Izvor : TIzvor;
begin
//  with Izvor do begin
//    Cenik := sqlStoritveRezervPOGODBA_ID.AsInteger;
//    Pogodba := dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger;
//    Rezervac := dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger;
//    Dolocilo := dmDolocila.tblDolocilaDOLOCILO_ID.AsInteger;
//    Prijava := 0;
//    Gost := dmDolocila.tblDolocilaGOST_ID.AsInteger;
//    Racun := 0;
//  end;
//
//  dmOpombe.OpombaInit := true;
//  dlgOpombe.SetZapisIzvor(Izvor);
//  dlgOpombe.SetIzvor(4);  //doloèilo
//  dlgOpombe.SetTip(7);    //rezervacija
//  dlgOpombe.SetID(dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger,dmDolocila.tblDolocilaDOLOCILO_ID.AsInteger);
//  dmOpombe.OpombaInit := false;
//
//  if dlgOpombe.Visible then
//    dlgOpombe.RefreshOpombe();
//  dlgOpombe.Show;
end;

procedure TdlgDolocila.btnBrisanjeStoritveClick(Sender: TObject);
begin
  BrisanjeStoritve(cdsRS_prikazID_PROFIL.AsInteger,
                   cdsRS_prikazVRSTA_STORITVE.AsInteger,
                   cdsRS_prikazSTORITEV_ID.AsInteger,
                   cdsRS_prikazPOGODBA_ID.AsInteger,
                   cdsRS_prikazCENIK_AI.AsInteger,
                   cdsRS_prikazKOLICINA.AsInteger,
                   cdsRS_prikazOBLIKA_STORITVE.AsInteger,
                   cdsRS_prikazDatumOd.AsDateTime,
                   cdsRS_prikazDatumDo.AsDateTime,
                   cdsRS_prikazCENA.AsFloat,
                   cdsRS_prikazNAZIV.AsString);
end;

procedure TdlgDolocila.BrisanjeStoritve_old;
var
  Tekst : string;
begin
  if not btnBrisanjeStoritve.Enabled then Exit;
  with dmDolocila,dmStoritveRezervacije do
    begin
      PoazurirajCancel;
      if Prevedi_prm then
        Tekst := 'Potvrdi brisanje usluge'
      else
        Tekst := 'Brišem tekoèo storitev ?';
      {SplosnoBrisanje(sqlStoritve,Tekst);}
      if  MessageDlg(PrevedenTekst(Tekst),mtConfirmation, [mbYes, mbNo], 0) = mrYes then begin
        if sqlStoritveRezervVRSTA_STORITVE.AsInteger = 3 then begin  // bivanje pobriše vse zapise
          dmSQL.Exec('DELETE FROM REZERV_STORITVE '#13+
                     'WHERE REZERVACIJA_ID='+IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger)+
                     ' AND DOLOCILO_ID='+IntToStr(tblDolocilaDOLOCILO_ID.AsInteger)+
                     ' AND VRSTA_STORITVE='+IntToStr(sqlStoritveRezervVRSTA_STORITVE.AsInteger), 'dbRecepc');
//                     ' AND STORITEV_ID='+IntToStr(S_ID), 'dbRecepc');
          dmSQL.Exec('DELETE FROM REZERV_STORITVE_DNEVNI '#13+
                     'WHERE REZERVACIJA_ID='+IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger)+
                     ' AND DOLOCILO_ID='+IntToStr(tblDolocilaDOLOCILO_ID.AsInteger)+
                     ' AND VRSTA_STORITVE='+IntToStr(sqlStoritveRezervVRSTA_STORITVE.AsInteger), 'dbRecepc');
//                     ' AND STORITEV_ID='+IntToStr(S_ID), 'dbRecepc');
        end
        else begin
          dmSQL.Exec('DELETE FROM REZERV_STORITVE '#13+
                     'WHERE REZERVACIJA_ID='+IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger)+
                     ' AND DOLOCILO_ID='+IntToStr(tblDolocilaDOLOCILO_ID.AsInteger)+
                     ' AND VRSTA_STORITVE='+IntToStr(sqlStoritveRezervVRSTA_STORITVE.AsInteger)+
                     ' AND STORITEV_ID='+IntToStr(sqlStoritveRezervSTORITEV_ID.AsInteger), 'dbRecepc');
          dmSQL.Exec('DELETE FROM REZERV_STORITVE_DNEVNI '#13+
                     'WHERE REZERVACIJA_ID='+IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger)+
                     ' AND DOLOCILO_ID='+IntToStr(tblDolocilaDOLOCILO_ID.AsInteger)+
                     ' AND VRSTA_STORITVE='+IntToStr(sqlStoritveRezervVRSTA_STORITVE.AsInteger)+
                     ' AND STORITEV_ID='+IntToStr(sqlStoritveRezervSTORITEV_ID.AsInteger), 'dbRecepc');
        end;

        dmKronologija.VpisiKronologijo(tblDolocilaOBRAT_ID.AsInteger,AppGlob.Uporabnik,Now,
                     'BRISANJE STORITVE REZ. - REZ:'+
                     IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger)+'/'+
                     IntToStr(tblDolocilaDOLOCILO_ID.AsInteger)+
                     ' - S:'  + IntToStr(sqlStoritveRezervVRSTA_STORITVE.AsInteger)+'/'+
                                IntToStr(sqlStoritveRezervSTORITEV_ID.AsInteger) +'/'+
                                IntToStr(sqlStoritveRezervPOGODBA_ID.AsInteger) +' '+
                                sqlStoritveRezervNazivstoritve.AsString +
                     ' ( '+Trim(FormatFloat('',sqlStoritveRezervKOLICINA.AsFloat))+' x '+Trim(FormatFloat('##,###,##0.00', sqlStoritveRezervCENA.AsFloat))+' )');
      end;

      if ObrokiIzVsehStoritev_prm then
        PostaviObrokeInFlambe(sqlStoritveRezervCENIK_AI.AsInteger);

      if (sqlStoritveRezervVRSTA_STORITVE.AsInteger=bivanje) then
        OsveziInPreracunajPopuste(0);

      if (sqlStoritveRezervVRSTA_STORITVE.AsInteger=bivanje) then
        LoadOpombe;

      PoazurirajGumbeStoritev;
      PrikaziVrednostRez;
    end;
end;

// Igor 23.07.2013 >> ok
procedure TdlgDolocila.btnSpreminjanjeStoritveClick(Sender: TObject);
begin
  if dmDolocila.tblDolocila.State<>dsBrowse then begin
    if ZapriDolocilo then
      PoazurirajGumbeStoritev
    else
      Exit;
  end;

  if DnevneCene_prm then
    SpreminjanjeStoritve(cdsRS_prikazID_PROFIL.AsInteger,
                         cdsRS_prikazVRSTA_STORITVE.AsInteger,
                         cdsRS_prikazSTORITEV_ID.AsInteger,
                         cdsRS_prikazPOGODBA_ID.AsInteger,
                         cdsRS_prikazCENIK_AI.AsInteger,
                         cdsRS_prikazKOLICINA.AsInteger,
                         cdsRS_prikazCENA.AsFloat,
                         cdsRS_prikazAG_POPUST_ODS.AsFloat,
                         cdsRS_prikazNAZIV.AsString,
                         cdsRS_prikazVALUTA_ID.AsInteger,
                         cdsRS_prikazOBLIKA_STORITVE.AsInteger,
                         cdsRS_prikazNAC_OBR_STORITEV.AsInteger,
                         cdsRS_prikazPLACNIK.AsInteger,
                         cdsRS_prikazOBRAT_ID.AsInteger,
                         cdsRS_prikazOBROKI.AsString,
                         cdsRS_prikazKUHINJA_ID.AsInteger,
                         cdsRS_prikazKUHINJA_ID_K.AsInteger,
                         cdsRS_prikazKUHINJA_ID_V.AsInteger,
                         cdsRS_prikazKOLIKO_Z.AsInteger,
                         cdsRS_prikazKOLIKO_K.AsInteger,
                         cdsRS_prikazKOLIKO_V.AsInteger)


  else
    SpreminjanjeStoritve_old;
end;

procedure TdlgDolocila.SpreminjanjeStoritve_old;
var
  TekocaVrsta,Vrsta,Sifra,Pogodba,Cenik_ai,Oblika,Kolicina,NacObrStor,Valuta,Placnik,Obrat, Kat : Integer;
  Cena,CenaDnevna,Cenik_Cena, Popust : Double;
  CenaStor_str,Popust_str,Fiksna_cena : string;
  Tekst : string;
  Save_VS,Save_ID : integer;
  DatOd, DatDo : TDateTime;
  Obroki : string;
  SM_Z,SM_K,SM_V, Kol_Z,Kol_K,Kol_V : integer;
  OK : boolean;
begin
  exit;

  if not ZapriDolocilo then Exit;

  with dmStoritveRezervacije do begin
    Save_VS := sqlStoritveRezervVRSTA_STORITVE.AsInteger;
    Save_ID := sqlStoritveRezervSTORITEV_ID.AsInteger;

    Kat := KategorijaTipaProstora(0,0,dmDolocila.tblDolocilaTIP_PROSTORA.AsInteger);
    Vrsta := sqlStoritveRezervVRSTA_STORITVE.AsInteger;
    Sifra := sqlStoritveRezervSTORITEV_ID.AsInteger;
    Pogodba := sqlStoritveRezervPOGODBA_ID.AsInteger;
    Cenik_ai := sqlStoritveRezervCENIK_AI.AsInteger;
    Valuta := sqlStoritveRezervVALUTA_ID.AsInteger;
    Oblika := sqlStoritveRezervOBLIKA_STORITVE.AsInteger;
    Kolicina := sqlStoritveRezervKOLICINA.AsInteger;
    Cena := sqlStoritveRezervCENA.AsFloat;
    Popust := sqlStoritveRezervAG_POPUST_ODS.AsFloat;
    NacObrStor := sqlStoritveRezervNAC_OBR_STORITEV.AsInteger;
    Placnik := sqlStoritveRezervPLACNIK.AsInteger;
    Obrat := sqlStoritveRezervOBRAT_ID.AsInteger;
  end;

  if frmHitraStoritev.IzbiraStoritve(0, Kat, Vrsta,'',
                                     Sifra,Pogodba,Cenik_ai,Valuta,Oblika,Kolicina,
                                     Cena,Popust, NacObrStor,Placnik, Obrat,
                                     DatOd, DatDo, Obroki, SM_Z,SM_K,SM_V, Kol_Z,Kol_K,Kol_V) then
    with dmStoritveRezervacije,dmDolocila do begin

//      if ((Save_VS <> Vrsta) OR (Save_ID <> Sifra)) AND
//         StoritevJeZeIzbrana(tblDolocilaREZERVACIJA_ID.AsInteger,
//                             tblDolocilaDOLOCILO_ID.AsInteger,Vrsta,Sifra) then begin
      if ((Save_VS <> Vrsta) OR (Save_ID <> Sifra)) AND
         StoritevJeZeIzbrana(tblDolocilaREZERVACIJA_ID.AsInteger,
                             tblDolocilaDOLOCILO_ID.AsInteger,
                             Vrsta,Sifra, Oblika, DatOd, DatDo, Cena) then begin
        if Prevedi_prm then
          SplosnaNapaka('Usluga veè je odabrana !')
        else
          SplosnaNapaka('Ta storitev je že izbrana !')
      end

      else begin
        if (Vrsta=bivanje) AND (Save_VS<>Vrsta) AND BivanjeZeIzbrano(tblDolocilaREZERVACIJA_ID.AsInteger,
                                                                     tblDolocilaDOLOCILO_ID.AsInteger) then begin

//          if MessageDlg(PrevedenTekst('Osnovna storitev (bivanje) je že podana! Prekinitev ?'),mtConfirmation, [mbYes, mbNo], 0) <> mrNo then
//            Exit;
          MessageDlg(PrevedenTekst('Osnovna storitev (bivanje) je že podana! '),mtError,[mbOk],0);
          Exit;

        end;

        dmSQL.Exec('DELETE FROM REZERV_STORITVE '#13+
                   'WHERE REZERVACIJA_ID='+IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger)+
                   ' AND DOLOCILO_ID='+IntToStr(tblDolocilaDOLOCILO_ID.AsInteger)+
                   ' AND VRSTA_STORITVE='+IntToStr(Save_VS)+
                   ' AND STORITEV_ID='+IntToStr(Save_ID), 'dbRecepc');
        dmSQL.Exec('DELETE FROM REZERV_STORITVE_DNEVNI '#13+
                   'WHERE REZERVACIJA_ID='+IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger)+
                   ' AND DOLOCILO_ID='+IntToStr(tblDolocilaDOLOCILO_ID.AsInteger)+
                   ' AND VRSTA_STORITVE='+IntToStr(Save_VS)+
                   ' AND STORITEV_ID='+IntToStr(Save_ID), 'dbRecepc');

        PoazurirajCancel;

        if Popust<>0 then
          Fiksna_cena := 'D'
        else
          Fiksna_cena := 'N';

        OK := ZapisiRezerv_storitve_DnevneCene(dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger,
                                               dmDolocila.tblDolocilaDOLOCILO_ID.AsInteger,
                                               dmDolocila.tblDolocilaOBRAT_ID.AsInteger,
                                               dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime,
                                               dmDolocila.tblDolocilaDATUM_KON.AsDateTime,
                                               dmDolocila.tblDolocilaKOLIKO_OSEB.AsInteger,
                                               dmDolocila.tblDolocilaTIP_PROSTORA.AsInteger,
                                               Pogodba,Vrsta,Sifra,Cenik_ai,Valuta,Cena,Popust,
                                               Oblika,Kolicina,NacObrStor,Placnik, Obrat,Fiksna_cena,
                                               Obroki, SM_Z,SM_K,SM_V, Kol_Z,Kol_K,Kol_V);
        if DnevneCene_prm AND (Vrsta=3) then begin

          CenaDnevna := Cena;
          try
            dmSQL.Query('select VR/CNT as CENA '+
                        'from ( '+
                         ' select sum(CENA) VR, count(1) CNT '+
                         ' from REZERV_STORITVE_DNEVNI '+
                         ' where REZERVACIJA_ID = '+IntToStr(dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger) +
                           ' and DOLOCILO_ID = '+IntToStr(dmDolocila.tblDolocilaDOLOCILO_ID.AsInteger) +
                           ' and VRSTA_STORITVE=3 )','dbRecepc');
            if not dmSQL.Prazno then begin
              CenaDnevna := dmSQL.SQL.FieldByName('CENA').AsFloat;
            end;

            dmSQL.Query('select coalesce(KOLICINA,1) Dni_Paket '+
                         ' from CENIK_SEST '+
                        ' where CENIK_AI = '+IntToStr(Cenik_ai) +
                          ' and VRSTA_STORITVE = 1','dbRecepc');
            CenaDnevna := CenaDnevna * dmSQL.SQL.FieldByName('Dni_Paket').AsFloat;

            Cenik_Cena := CenaStoritve(Cenik_ai,Valuta);
            if Cenik_Cena<>0 then
              Cena := Cenik_Cena;

            if (Cena <> CenaDnevna) AND (Cena <> 0) then begin
              Popust := 100 - (CenaDnevna * 100 / Cena);
              Cena := CenaDnevna;
            end;

          except
          end;
        end
        else
          OK := true;

        str(Cena:15:5,CenaStor_str);
        str(Popust:15:5,Popust_str);
        if Popust<>0 then
          Fiksna_cena := 'D'
        else
          Fiksna_cena := 'N';

        if OK then begin
          dmSQL.Exec('INSERT INTO REZERV_STORITVE '+
                            '( REZERVACIJA_ID, DOLOCILO_ID, VRSTA_STORITVE, STORITEV_ID, '+
                              'POGODBA_ID, VALUTA_ID, AG_POPUST_ODS, OBRAT_ID, '+
                              'CENA, CENIK_AI, OBLIKA_STORITVE, KOLICINA, NAC_OBR_STORITEV, FIKSNA_CENA, PLACNIK ) '+
                     'VALUES ('+IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger)+','+
                                IntToStr(tblDolocilaDOLOCILO_ID.AsInteger)+','+
                                IntToStr(Vrsta)+','+
                                IntToStr(Sifra)+','+
                                IntToStr(Pogodba)+','+
                                IntToStr(Valuta)+','+
                                Popust_str+','+
                                IntToStr(Obrat)+','+
                                CenaStor_str+','+
                                IntToStr(Cenik_ai)+','+
                                IntToStr(Oblika)+','+
                                IntToStr(Kolicina)+','+
                                IntToStr(NacObrStor)+','+
                                ''''+Fiksna_cena+''''+','+
                                IntToStr(Placnik)+')', 'DBRECEPC');


          dmKronologija.VpisiKronologijo(tblDolocilaOBRAT_ID.AsInteger,AppGlob.Uporabnik,Now,
                       'SPREMEMBA STORITVE REZ. - REZ:'+
                       IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger)+'/'+
                       IntToStr(tblDolocilaDOLOCILO_ID.AsInteger)+
                       ' - S:'  + IntToStr(Vrsta)+'/'+
                                  IntToStr(Sifra) +'/'+
                                  IntToStr(Pogodba) +' '+
                                  NazivStoritve(Vrsta,Sifra) +
                       ' ( '+Trim(FormatFloat('',Kolicina))+' x '+Trim(FormatFloat('##,###,##0.00', Cena))+' )');

        end;

        PoazurirajGumbeStoritev;

        if ObrokiIzVsehStoritev_prm then
          PostaviObrokeInFlambe(Cenik_ai)
        else if (Vrsta=bivanje) AND (Cenik_ai<>0) then
          PostaviObrokeInFlambe(Cenik_ai);

        if (Vrsta=bivanje) AND (Cenik_ai<>0) then
          PrevetiInPostaviCenik_TG_TP_PK(Cenik_ai);

        if (Vrsta=bivanje) then
          OsveziInPreracunajPopuste(0);

        if (Vrsta=bivanje) then
          LoadOpombe;
      end;

      PrikaziVrednostRez;
    end;

end;


procedure TdlgDolocila.PoazurirajGumbeStoritev;
var
  i : integer;
begin
  sqlStoritveRezerv.Close;
  sqlStoritveRezerv.Open;

//      sqlRS_dnevni.Close;
//      sqlRS_dnevni.Open;
  Odpri_sqlRS_dnevni;

  sqlRS_dodatno.Close;
  sqlRS_dodatno.Open;

//  for i := 0 to cxDBPivotGrid1.FieldCount - 1 do
//    if cxDBPivotGrid1.Fields[i].Area in [faColumn, farow] then
//      cxDBPivotGrid1.Fields[i].ExpandAll;



// Igor 23.07.2013 >>  ok
  btnSpreminjanjeStoritve.Enabled := not (sqlRS_dnevni.EOF and sqlRS_dnevni.BOF);
// Igor 23.07.2013 <<
  btnBrisanjeStoritve.Enabled := not (sqlRS_dnevni.EOF and sqlRS_dnevni.BOF);
end;

procedure TdlgDolocila.PoazurirajGrid;
begin
  PoazurirajGumbeSob;
  PoazurirajGumbeStoritev;
end;

procedure TdlgDolocila.btnGostClick(Sender: TObject);
var
  Gost : Double;
  jezik,valuta : Integer;
  Naziv,naslov,kraj,rojen,opomba:string;
  drz_id, Part_id:integer;
  spo:string;

  function ImaPartnerja(G_id : Double; var P_id : LongInt) : boolean;
  begin
    result := false;
    P_id := 0;

    dmsql.query('SELECT PARTNER_ID FROM GOST WHERE GOST_ID='+FloatToStr(Gost),'dbRecepc');
    if not dmsql.Prazno AND (dmsql.sql.fieldbyname('PARTNER_ID').AsInteger<>0) then begin
      P_id := dmsql.sql.fieldbyname('PARTNER_ID').AsInteger;
      Result := true;
    end;
  end;

begin
  FPreskociPreverjanjeGosta := True;
   if edGost.CanFocus then
     edGost.setfocus;
  with dmDolocila,dmGostiIzbira {,dmGosti,frmGosti} do
    begin
      if ListaVsehGostov(Gost,Naziv,naslov,kraj,rojen,opomba,drz_id,spo) then begin

        if tblDolocila.State=dsBrowse then
          tblDolocila.Edit;

        tblDolocila['GOST_ID'] := Gost;
        tblDolocila['NAZIV_OSEBA'] := Naziv;
        tblDolocila['SPOL'] := spo;
        tblDolocila['DRZAVA_ID'] := drz_id;
        edNazivDrzava.Text := NazivDrzave(dmDolocila.tblDolocilaDRZAVA_ID.AsInteger,jezik,valuta);
        tblDolocila['STATUS_GOSTA'] := StatusGosta(tblDolocilaGOST_ID.Value);
        if Trim(Opomba) <> '' then begin
          dmDolocila.tblDolocilaOPOMBA.AsString := Trim(Opomba) + ' ' + dmDolocila.tblDolocilaOPOMBA.AsString;
          {Memo1.Text := dmDolocila.tblDolocilaOPOMBA.AsString + dmDolocila.tblDol_OpombeOPOMBA2.AsString;}
          MemoHis2.Text := dmDolocila.tblDolocilaOPOMBA.AsString + dmDolocila.tblDolocilaOPOMBA2.AsString;
        end;

        if (Recepcija_prm='DELFIN') and (tblDolocilaPARTNER_ID.AsInteger=0) and ImaPartnerja(tblDolocilaGOST_ID.AsFloat, Part_id) then begin
          tblDolocila['PARTNER_ID'] := Part_id;
          edNazivPartnerja.Text := NazivPartnerja(tblDolocilaPARTNER_ID.AsInteger);
        end;
        dmDolocila.tblDolocilaCalcFields(dmDolocila.tblDolocila);

        dmKronologija.gdpr_gost(AppGlob.Uporabnik, tblDolocilaGOST_ID.AsFloat, 1, 'HIS', c_gdrp_gost_vpogled);
        PrikaziCRM_HOTEL(true);
      end;
    end;
  FPreskociPreverjanjeGosta := False;
end;

procedure TdlgDolocila.PodatkiGostaIzSifranta;
var
  jezik,valuta : Integer;
begin
  with dmDolocila do
    if tblDolocilaGOST_ID.Value <> 0 then begin
      dmGosti.aktivengost:=tblDolocilaGOST_ID.Value;
      dmGosti.tblgosti.Close;
      dmGosti.tblgosti.Open;
      dlgGosti.IzPrijave := false;
      if dlgGosti.spreminjanje then begin

        if tblDolocila.State=dsBrowse then
          tblDolocila.Edit;

        if (Recepcija_prm='DELFIN') and (dmGosti.tblGostiPARTNER_ID.AsInteger<>0) and (tblDolocilaPARTNER_ID.AsInteger=0) then begin
          tblDolocila['PARTNER_ID'] := dmGosti.tblGostiPARTNER_ID.AsInteger;
          edNazivPartnerja.Text := NazivPartnerja(tblDolocilaPARTNER_ID.AsInteger);
        end;
        tblDolocila['GOST_ID'] := dmGosti.tblGostiGOST_ID.Value;
        tblDolocila['NAZIV_OSEBA'] := dmGosti.tblGostiNAZIV.AsString;
        tblDolocila['SPOL'] := dmGosti.tblGostiSPOL.AsString;
        tblDolocila['DRZAVA_ID'] := dmGosti.tblGostiDRZAVA_ID.AsInteger;
        edNazivDrzava.Text := NazivDrzave(dmDolocila.tblDolocilaDRZAVA_ID.AsInteger,jezik,valuta);
        tblDolocila['STATUS_GOSTA'] := StatusGosta(tblDolocilaGOST_ID.Value);
        if Trim(dmGosti.tblGostiOPOMBA.AsString) <> '' then begin
          dmDolocila.tblDolocilaOPOMBA.AsString := Trim(dmGosti.tblGostiOPOMBA.AsString) + ' ' + dmDolocila.tblDolocilaOPOMBA.AsString;
          {Memo1.Text := dmDolocila.tblDolocilaOPOMBA.AsString + dmDolocila.tblDol_OpombeOPOMBA2.AsString;}
          MemoHis2.Text := dmDolocila.tblDolocilaOPOMBA.AsString + dmDolocila.tblDolocilaOPOMBA2.AsString;
        end;
        dmDolocila.tblDolocilaCalcFields(dmDolocila.tblDolocila);
        PrikaziCRM_HOTEL(true);

      end;
    end
    else if not HIT_GOST_prm then begin
      { novi gost}
      dlgGosti.PriimekInImeGosta:=Trim(tblDolocilaNAZIV_OSEBA.AsString);
      dmGosti.RazbijPiimekImeGosta(dlgGosti.PriimekInImeGosta, dlgGosti.PriimekGosta, dlgGosti.ImeGosta);
      DrzavaId := tblDolocilaDRZAVA_ID.AsInteger;
      DatRojen:=0;
      IzbranaRez := 0;
      IzbraniNazivGosta := tblDolocilaNAZIV_OSEBA.AsString;
      dlgGosti.IzPrijave := false;

      if dlgGosti.dodajanje then begin

        if tblDolocila.State=dsBrowse then
          tblDolocila.Edit;

        if (Recepcija_prm='DELFIN') and (dmGosti.tblGostiPARTNER_ID.AsInteger<>0) and (tblDolocilaPARTNER_ID.AsInteger=0) then begin
          tblDolocila['PARTNER_ID'] := dmGosti.tblGostiPARTNER_ID.AsInteger;
          edNazivPartnerja.Text := NazivPartnerja(tblDolocilaPARTNER_ID.AsInteger);
        end;
        tblDolocila['GOST_ID'] := dmGosti.tblGostiGOST_ID.Value;
        tblDolocila['NAZIV_OSEBA'] := dmGosti.tblGostiNAZIV.AsString;
        tblDolocila['SPOL'] := dmGosti.tblGostiSPOL.AsString;
        tblDolocila['DRZAVA_ID'] := dmGosti.tblGostiDRZAVA_ID.AsInteger;
        edNazivDrzava.Text := NazivDrzave(dmDolocila.tblDolocilaDRZAVA_ID.AsInteger,jezik,valuta);
        tblDolocila['STATUS_GOSTA'] := StatusGosta(tblDolocilaGOST_ID.Value);
        if Trim(dmGosti.tblGostiOPOMBA.AsString) <> '' then begin
          dmDolocila.tblDolocilaOPOMBA.AsString := Trim(dmGosti.tblGostiOPOMBA.AsString) + ' ' + dmDolocila.tblDolocilaOPOMBA.AsString;
          {Memo1.Text := dmDolocila.tblDolocilaOPOMBA.AsString + dmDolocila.tblDol_OpombeOPOMBA2.AsString;}
          MemoHis2.Text := dmDolocila.tblDolocilaOPOMBA.AsString + dmDolocila.tblDolocilaOPOMBA2.AsString;
        end;
        PrikaziCRM_HOTEL(true);
      end;
    end;
end;

function PotrdiGosta : boolean;
begin
  Result := true;
  if (Recepcija_prm='PALACE') AND (not Prevedi_prm) AND (dmDolocila.tblDolocila.State=dsInsert) then
    Result := MessageDlg('Potrdi gosta!', mtWarning, [mbYes, mbNo], 0) = mrYes;
end;

procedure TdlgDolocila.edGostEnter(Sender: TObject);
begin
  inherited;
  SaveGost_id := dmDolocila.tblDolocilaGOST_ID.AsFloat;
end;

procedure TdlgDolocila.edGostExit(Sender: TObject);
begin
  FPreskociPreverjanjeGosta := True;
  if (dmDolocila.tblDolocila['GOST_ID']<>Null) and
      dmDolocila.PreveriStevilkoGosta(True) then
    begin
      if dmDolocila.tblDolocila.State=dsBrowse then
        dmDolocila.tblDolocila.Edit;
      dmDolocila.tblDolocila['NAZIV_OSEBA'] := dmGosti.tblGostiNAZIV.AsString;
      dmDolocila.tblDolocila['SPOL'] := dmGosti.tblGostiSPOL.AsString;
      if not PotrdiGosta then
         if edGost.CanFocus then
           edGost.setfocus;
      KontrolaDvojneRezervacije;
    end
    else
      Panel9.Visible := false;

  if SaveGost_id <> dmDolocila.tblDolocilaGOST_ID.AsFloat then begin
    dmDolocila.tblDolocilaCalcFields(dmDolocila.tblDolocila);
    LoadOpombe;
  end;


  PoazurirajEnableNazivaGosta;
  FPreskociPreverjanjeGosta := False;
end;

procedure TdlgDolocila.PoazurirajEnableNazivaGosta;
begin
  edNazivGosta.Enabled := dmDolocila.tblDolocila['GOST_ID']=Null;
  btnVsebGost.Visible := dmDolocila.tblDolocila['GOST_ID']<>Null;
end;

procedure TdlgDolocila.edObdobjeDoExit(Sender: TObject);
var
  StDni : Integer;
  OK : boolean;

  procedure KontrolirajOdmaknjenoObdobje;
  begin
    if (dmDolocila.tblDolocilaDATUM_KON.AsDateTime>Date+3650) AND (dmDolocila.tblDolocilaVRSTA_PROSTORA.AsInteger=0) AND
       PlahtaPosebProstori_prm AND (DefTipProstorEvent_prm<>0) AND
       (MessageDlg(PrevedenTekst('Spremenim vrsto prostora na posebni prostor?'), mtWarning, [mbYes, mbNo], 0) = mrYes) then begin
      dmDolocila.tblDolocilaVRSTA_PROSTORA.AsInteger := 1;
      dmDolocila.tblDolocilaTIP_PROSTORA.AsInteger := DefTipProstorEvent_prm;
    end;
  end;

begin
  if dmDolocila.tblDolocila['DATUM_KON'] = null then begin
   if edObdobjeDo.CanFocus then
     edObdobjeDo.setfocus;
    Exit;
  end;

  OK := false;
  StDni := dmDolocila.tblDolocila['DATUM_KON'] - dmDolocila.tblDolocila['DATUM_ZAC'];
  edDni.Text := IntToStr(StDni);

  if (dmDolocila.tblDolocila.State in [dsInsert,dsEdit]) then begin
    if (dmDolocila.tblDolocilaDATUM_KON.AsDateTime>Date+730) then begin
      if MessageDlg(PrevedenTekst('JE LETNICA PRAVILNA ???'), mtWarning, [mbYes, mbNo], 0) <> mrYes then
         if edObdobjeDo.CanFocus then
           edObdobjeDo.setfocus
      else
        OK := dmDolocila.PreveriDatumOdDo(True);
    end
    else if (dmDolocila.tblDolocilaDATUM_KON.AsDateTime<dmGlaveRezervacij.tblGlaveRezervacijDAT_OPCIJA.AsDateTime) then begin
      if MessageDlg(PrevedenTekst('Datum odhoda je manjši od datum opcije. Nadaljujem?'), mtWarning, [mbYes, mbNo], 0) <> mrYes then
         if edObdobjeDo.CanFocus then
           edObdobjeDo.setfocus
      else
        OK := dmDolocila.PreveriDatumOdDo(True);
    end
    else
      dmDolocila.PreveriDatumOdDo(True);

    if OK then
      KontrolirajOdmaknjenoObdobje;
  end;

  PrikaziZasedenostSob;
end;

procedure TdlgDolocila.DBRadioGroup1Enter(Sender: TObject);
begin
  inherited;
  SaveZased := dmDolocila.tblDolocilaALI_ZASEDA_LEZ.AsString;
end;

procedure TdlgDolocila.DBRadioGroup1Exit(Sender: TObject);
begin
  inherited;
  with dmDolocila do
    if (tblDolocila.State=dsInsert) AND (SaveZased<>tblDolocilaALI_ZASEDA_LEZ.AsString) then begin
      tblDolocila['KOLIKO_OSEB'] := SteviloOseb;
      tblDolocila['KOLIKO_OTROK'] := 0;
      tblDolocila['KOLIKO_OTROK_1'] := 0;
      tblDolocila['KOLIKO_OTROK_2'] := 0;
      tblDolocila['POPUST_ID']:= null;
      tblDolocila['POPUST_ID_1']:= null;
      tblDolocila['POPUST_ID_2']:= null;
      tblDolocila['POPUST_PROC']:= null;
      tblDolocila['POPUST_PROC_1']:= null;
      tblDolocila['POPUST_PROC_2']:= null;
      editOseb.Text := IntToStr(dmDolocila.tblDolocilaKOLIKO_OSEB.AsInteger -
                                dmDolocila.tblDolocilaKOLIKO_OTROK.AsInteger -
                                dmDolocila.tblDolocilaKOLIKO_OTROK_1.AsInteger -
                                dmDolocila.tblDolocilaKOLIKO_OTROK_2.AsInteger);
      PodajSkupajSob_Oseb(true);
    end;
end;

procedure KontrolaZakupa;
var
  Tekst : string;
  Pozor : boolean;

  function StavekZaZakup : string;
  var
    TipProstora : integer;
  begin
    Result := '';

    TipProstora := 1;
//    try
//      dmSQL.Query('select Min(TIP_PROSTOR_ID) as Tip from inverti '+
//                  'where inverti.prostor_id=0 '+
//                   ' and inverti.OBRAT_ID = '+IntToStr(dmDolocila.tblDolocilaOBRAT_ID.AsInteger)+
//                   ' and inverti.datum >= '+FormatSQLDate(dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime)+
//                   ' and inverti.datum <= '+FormatSQLDate(dmDolocila.tblDolocilaDATUM_KON.AsDateTime), 'dbRecepc');
//      if not dmSQL.Prazno then
//        TipProstora := dmSQL.SQL.FieldByName('TIP').AsInteger;
//    except
//    end;
//

    try
      if MSSQL then
        Result :=
           'select min(KOLIKO) as KOLIKO from ( '#13+
           'select DATUM, Decode(Sign(sum(KOLIKO_S)),1,sum(KOLIKO_S),0) KOLIKO from ( '#13+
           'select * from ( '#13+
           'select DATUM.DATUM, '#13+
           '       sum(CASE Sign(DATEDIFF(DAY, GETDATE(), DATUM.DATUM)-ZAKUP.OPCIJA+1) WHEN 1 THEN ZAKUP.STEVILO  ELSE 0 END ) AS KOLIKO_S '#13+       //!!!
           'from ZAKUP '#13+
           'LEFT JOIN DATUM ON DATUM.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO-1 '#13+
           'where DATUM.datum >= '+FormatSQLDate(dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime)+' AND '#13+
           '      DATUM.datum < '+FormatSQLDate(dmDolocila.tblDolocilaDATUM_KON.AsDateTime)+' AND '#13+
           '      ZAKUP.DATUM_DO > '+FormatSQLDate(dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime)+' AND '#13+
           '      ZAKUP.DATUM_OD < '+FormatSQLDate(dmDolocila.tblDolocilaDATUM_KON.AsDateTime)+' AND '#13+
           '      ZAKUP.POGODBA_ID = '+IntToStr(dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger)+' AND '#13+
           '      ZAKUP.OBRAT_ID = '+IntToStr(dmDolocila.tblDolocilaOBRAT_ID.AsInteger)+' '#13+
           'group by DATUM.DATUM '#13+
           ') X where KOLIKO_S>0 '#13+          // dodan X
           'union all '#13+
           'select DATUM.DATUM, '#13+
                 ' 0.0 AS KOLIKO_S '#13+
           'from DATUM '#13+
           'where DATUM.datum >= '+FormatSQLDate(dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime)+' AND '#13+
                 'DATUM.datum < '+FormatSQLDate(dmDolocila.tblDolocilaDATUM_KON.AsDateTime)+#13+
           'union all '#13+
           'select DATUM.DATUM, '#13+
           '       -sum(REZERV_DOLOCILA.KOLIKO_SOB) as KOLIKO_S '#13+
           'from REZERV_DOLOCILA,REZERVACIJA,DATUM '#13+
           'where DATUM.datum >= '+FormatSQLDate(dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime)+' AND '#13+
           '      DATUM.datum < '+FormatSQLDate(dmDolocila.tblDolocilaDATUM_KON.AsDateTime)+' AND '#13+
           '      REZERVACIJA.POGODBA_ID = '+IntToStr(dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger)+' and '#13+
           '      REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID and '#13+
           '      REZERV_DOLOCILA.DATUM_KON > '+FormatSQLDate(dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime)+' AND '#13+
           '      REZERV_DOLOCILA.DATUM_ZAC < '+FormatSQLDate(dmDolocila.tblDolocilaDATUM_KON.AsDateTime)+' AND '#13+
  //         '      REZERV_DOLOCILA.DATUM_ZAC >= '+FormatSQLDate(Date)+' AND '#13+
           '     (REZERV_DOLOCILA.REZERVACIJA_ID<>'+IntToStr(dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger)+
             ' OR REZERV_DOLOCILA.DOLOCILO_ID<>'+IntToStr(dmDolocila.tblDolocilaDOLOCILO_ID.AsInteger)+') AND '#13+
           '      REZERV_DOLOCILA.OBRAT_ID = '+IntToStr(dmDolocila.tblDolocilaOBRAT_ID.AsInteger)+' AND '#13+
           '      nvl(REZERV_DOLOCILA.STATUS,'' '') <> ''S'' AND '#13+
           '      DATUM.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV_DOLOCILA.DATUM_KON-1 '#13+
           'group by DATUM.DATUM '#13+
           ') Y '#13+                          // dodan Y
           'group by DATUM '#13+
           ') Z '#13                           // dodan Z
      else
        Result :=
           'select min(KOLIKO) as KOLIKO from ( '#13+
           'select DATUM, Decode(Sign(sum(KOLIKO_S)),1,sum(KOLIKO_S),0) KOLIKO from ( '#13+
           'select * from ( '#13+
           'select DATUM.DATUM, '#13+
           '       sum(Decode(Sign(DATUM.DATUM-Trunc(SysDate)-ZAKUP.OPCIJA+1),1,ZAKUP.STEVILO,0)) AS KOLIKO_S '#13+
           'from ZAKUP,DATUM '#13+
           'where DATUM.datum >= '+FormatSQLDate(dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime)+' AND '#13+
           '      DATUM.datum < '+FormatSQLDate(dmDolocila.tblDolocilaDATUM_KON.AsDateTime)+' AND '#13+
           '      ZAKUP.DATUM_DO > '+FormatSQLDate(dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime)+' AND '#13+
           '      ZAKUP.DATUM_OD < '+FormatSQLDate(dmDolocila.tblDolocilaDATUM_KON.AsDateTime)+' AND '#13+
           '      ZAKUP.POGODBA_ID = '+IntToStr(dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger)+' AND '#13+
           '      ZAKUP.OBRAT_ID = '+IntToStr(dmDolocila.tblDolocilaOBRAT_ID.AsInteger)+' AND '#13+
           '      DATUM.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO-1 '#13+
           'group by DATUM.DATUM '#13+
           ') where KOLIKO_S>0 '#13+
           'union all '#13+
           'select DATUM.DATUM, '#13+
                 ' 0.0 AS KOLIKO_S '#13+
           'from DATUM '#13+
           'where DATUM.datum >= '+FormatSQLDate(dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime)+' AND '#13+
                 'DATUM.datum < '+FormatSQLDate(dmDolocila.tblDolocilaDATUM_KON.AsDateTime)+#13+
           'union all '#13+
           'select DATUM.DATUM, '#13+
           '       -sum(REZERV_DOLOCILA.KOLIKO_SOB) as KOLIKO_S '#13+
           'from REZERV_DOLOCILA,REZERVACIJA,DATUM '#13+
           'where DATUM.datum >= '+FormatSQLDate(dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime)+' AND '#13+
           '      DATUM.datum < '+FormatSQLDate(dmDolocila.tblDolocilaDATUM_KON.AsDateTime)+' AND '#13+
           '      REZERVACIJA.POGODBA_ID = '+IntToStr(dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger)+' and '#13+
           '      REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID and '#13+
           '      REZERV_DOLOCILA.DATUM_KON > '+FormatSQLDate(dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime)+' AND '#13+
           '      REZERV_DOLOCILA.DATUM_ZAC < '+FormatSQLDate(dmDolocila.tblDolocilaDATUM_KON.AsDateTime)+' AND '#13+
  //         '      REZERV_DOLOCILA.DATUM_ZAC >= '+FormatSQLDate(Date)+' AND '#13+
           '     (REZERV_DOLOCILA.REZERVACIJA_ID<>'+IntToStr(dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger)+
             ' OR REZERV_DOLOCILA.DOLOCILO_ID<>'+IntToStr(dmDolocila.tblDolocilaDOLOCILO_ID.AsInteger)+') AND '#13+
           '      REZERV_DOLOCILA.OBRAT_ID = '+IntToStr(dmDolocila.tblDolocilaOBRAT_ID.AsInteger)+' AND '#13+
           '      nvl(REZERV_DOLOCILA.STATUS,'' '') <> ''S'' AND '#13+
           '      DATUM.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV_DOLOCILA.DATUM_KON-1 '#13+
           'group by DATUM.DATUM '#13+
           ') '#13+
           'group by DATUM '#13+
           ') '#13;

    except
    end;
  end;

begin
  with dlgDolocila do
  if (dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger <> 0) then begin

    try   { kontrola ali zakup sploh obstaja za obdobje +- 7 dni ??? }
      dmSQL.Query('select distinct ZAKUP.POGODBA_ID from ZAKUP '+
                  ' where ZAKUP.POGODBA_ID = '+IntToStr(dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger) +
                    ' and ZAKUP.DATUM_DO >= '+FormatSQLDate(dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime-7) +
                    ' and ZAKUP.DATUM_OD <= '+FormatSQLDate(dmDolocila.tblDolocilaDATUM_KON.AsDateTime+7),'dbRecepc');

      if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('POGODBA_ID').AsInteger = dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger) then begin

        dmSQL.Query(KonvertSQL.Prevedi_SQL(StavekZaZakup),'dbRecepc');

        if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('KOLIKO').AsInteger < dmDolocila.tblDolocilaKOLIKO_SOB.AsInteger) then begin

          Pozor := (dmDolocila.tblDolocila.State=dsInsert) OR
                   (dmDolocila.tblDolocilaKOLIKO_SOB.AsInteger > dmDolocila.FPrejsnjeSteviloSob);
// !!!!            (dmDolocila.tblDolocilaTIP_PROSTORA.AsInteger <> dmDolocila.FPrejsnjiTipSobe);
// !!!!            (dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime < dmDolocila.FPrejsnjeObdobjeOd);
// !!!!            (dmDolocila.tblDolocilaDATUM_KON.AsDateTime > dmDolocila.FPrejsnjeObdobjeDo);

          if AppGlob.PrivilegijGlob_S_OK AND ((not StopPrebukiranZakup_prm) OR (not Pozor)) then begin
            if Prevedi_prm then
              Tekst := 'Broj rezerviranih soba više je ob broja zakupa! Nastavim ?'
            else
              Tekst := 'Število rezerviranih sob presega število zakupljenih! Nadaljujem ?';

            if MessageDlg(PrevedenTekst(Tekst),mtConfirmation, [mbYes, mbNo], 0) <> mrYes then
               if edSteviloSob.CanFocus then
                 edSteviloSob.setfocus;
          end
          else begin
            if Prevedi_prm then
              SplosnaNapaka('Broj rezerviranih soba više je ob broja zakupa! PREBUKIRANJE NIJE DOZVOLJENO!')
            else
              SplosnaNapaka('Število rezerviranih sob presega število zakupljenih! PREBUKIRANJE NI DOVOLJENO!');
            if edSteviloSob.CanFocus then
              edSteviloSob.setfocus;
          end;

        end;
      end;
    except
    end;
  end;
end;

procedure TdlgDolocila.edSteviloSobExit(Sender: TObject);
begin
  with dmDolocila do
    begin
      if (tblDolocila.State=dsBrowse) OR (ModalResult=mrCancel) OR (ActiveControl=btnCancel) then Exit;

        if (tblDolocila.State=dsInsert) AND JeRazbij then begin
        if tblDolocilaKOLIKO_SOB.AsInteger >= StOsnSob_razbij then
          tblDolocilaKOLIKO_SOB.AsInteger := StOsnSob_razbij -1;
      end;


      if not PreveriSteviloSob(True) then Exit;
      if ((ActiveControl.Owner<>nil) AND (ActiveControl.Owner.Name='DBRadioGroup1')) OR (ActiveControl=edTipProstora) then Exit;

      if tblDolocilaKOLIKO_OSEB.AsInteger = 0 then begin
        tblDolocila['KOLIKO_OSEB'] := SteviloOseb;
        tblDolocila['KOLIKO_OTROK'] := 0;
        tblDolocila['KOLIKO_OTROK_1'] := 0;
        tblDolocila['KOLIKO_OTROK_2'] := 0;
        tblDolocila['POPUST_ID']:= null;
        tblDolocila['POPUST_ID_1']:= null;
        tblDolocila['POPUST_ID_2']:= null;
        tblDolocila['POPUST_PROC']:= null;
        tblDolocila['POPUST_PROC_1']:= null;
        tblDolocila['POPUST_PROC_2']:= null;
      end;

      editOseb.Text := IntToStr(dmDolocila.tblDolocilaKOLIKO_OSEB.AsInteger -
                                dmDolocila.tblDolocilaKOLIKO_OTROK.AsInteger -
                                dmDolocila.tblDolocilaKOLIKO_OTROK_1.AsInteger -
                                dmDolocila.tblDolocilaKOLIKO_OTROK_2.AsInteger);
      PodajSkupajSob_Oseb(true);

      KontrolaZakupa;
    end;
end;

procedure TdlgDolocila.KontrolaDvojneRezervacije;
var
  Tekst : string;
begin
    if ((dmDolocila.tblDolocila.State = dsInsert) OR dmGlaveRezervacij.JeIzPonudbe) and
     (dmDolocila.tblDolocilaNAZIV_OSEBA.AsString <> '') and
     ( (dmDolocila.tblDolocilaPARTNER_ID.AsInteger = 0) OR
       ((dmDolocila.tblDolocilaPARTNER_ID.AsInteger <> 0) and
        (dmDolocila.tblDolocilaNAZIV_OSEBA.AsString <> NazivPartnerja(dmDolocila.tblDolocilaPARTNER_ID.AsInteger))) ) then begin

    if Recepcija_prm = 'CATEZ' then
      dmSQL.Query(KonvertSQL.Prevedi_SQL(
                  'select REZERVACIJA_ID, DATUM_ZAC, DATUM_KON from REZERV_DOLOCILA '+
                  ' where REZERVACIJA_ID <> '+IntToStr(dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger) +
                    ' and NAZIV_OSEBA = ''' + dmDolocila.tblDolocilaNAZIV_OSEBA.AsString + '''' +
                    ' and nvl(STATUS,'''+' '+''')<>'''+'S''' +
                    ' and DATUM_ZAC > '+FormatSQLDate(Date)) +
                    ' order by DATUM_ZAC desc','dbRecepc')
    else
      dmSQL.Query(KonvertSQL.Prevedi_SQL(
                  'select REZERVACIJA_ID, DATUM_ZAC, DATUM_KON from REZERV_DOLOCILA '+
                  ' where REZERVACIJA_ID <> '+IntToStr(dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger) +
                    ' and NAZIV_OSEBA = ''' + dmDolocila.tblDolocilaNAZIV_OSEBA.AsString + '''' +
                    ' and nvl(STATUS,'''+' '+''')<>'''+'S''' +
                    ' and DATUM_KON > '+FormatSQLDate(dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime) +
                    ' and DATUM_ZAC < '+FormatSQLDate(dmDolocila.tblDolocilaDATUM_KON.AsDateTime)),'dbRecepc');
                   { ' and DATUM_ZAC = '+FormatSQLDate(dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime) +
                    ' and DATUM_KON = '+FormatSQLDate(dmDolocila.tblDolocilaDATUM_KON.AsDateTime)),'dbRecepc');}

    if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('REZERVACIJA_ID').AsInteger <> 0) then begin

      if Prevedi_prm then
        Tekst := PrevedenTekst('Rezervacija za gosta ') + dmDolocila.tblDolocilaNAZIV_OSEBA.AsString +
                 PrevedenTekst(' i za razdoblje od ') + DateToStr(dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime) +
                 PrevedenTekst(' do ') + DateToStr(dmDolocila.tblDolocilaDATUM_KON.AsDateTime) +
                 PrevedenTekst(' veè postoji. ') + #13#10#13#10 +
                 PrevedenTekst(' Br. rezervacije: ')+IntToStr(dmSQL.SQL.FieldByName('REZERVACIJA_ID').AsInteger) +
                 PrevedenTekst(' za razdoblje od ') + DateToStr(dmSQL.SQL.FieldByName('DATUM_ZAC').AsDateTime) +
                 PrevedenTekst(' do ') + DateToStr(dmSQL.SQL.FieldByName('DATUM_KON').AsDateTime)
      else
        Tekst := PrevedenTekst('Rezervacija za gosta ') + dmDolocila.tblDolocilaNAZIV_OSEBA.AsString +
                 PrevedenTekst(' in za obdobje od ') + DateToStr(dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime) +
                 PrevedenTekst(' do ') + DateToStr(dmDolocila.tblDolocilaDATUM_KON.AsDateTime) +
                 PrevedenTekst(' že obstaja. ') + #13#10#13#10 +
                 PrevedenTekst(' Št. rezervacije: ')+IntToStr(dmSQL.SQL.FieldByName('REZERVACIJA_ID').AsInteger) +
                 PrevedenTekst(' za obdobje od ') + DateToStr(dmSQL.SQL.FieldByName('DATUM_ZAC').AsDateTime) +
                 PrevedenTekst(' do ') + DateToStr(dmSQL.SQL.FieldByName('DATUM_KON').AsDateTime);

      MessageDlg(Tekst, mtWarning, [mbOk], 0);
    end
    else if Recepcija_prm = 'HIT' then begin
      dmSQL.Query(KonvertSQL.Prevedi_SQL(

                  'select GOST.NAZIV, PRIJAVA.OBRAT_ID, PRIJAVA.DAT_PRI, PRIJAVA.DAT_ODH, PREMESTITEV.PROSTOR_ID '+
                   ' from PRIJAVA, PREMESTITEV, GOST '+
                  ' where PRIJAVA.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID '+
                    ' and PREMESTITEV.VRSTA_STORITVE = 3 '+
                    ' and PREMESTITEV.STATUS = ''A'''+
                    ' and PRIJAVA.GOST_ID = GOST.GOST_ID '+
                    ' and PRIJAVA.PRIJAVLJEN = ''D'''+
                    ' and GOST.NAZIV like ''' + dmDolocila.tblDolocilaNAZIV_OSEBA.AsString + '''' +
                    ' and DAT_ODH > '+FormatSQLDate(dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime)),'dbRecepc');

      if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('PROSTOR_ID').AsInteger <> 0) then begin

        if Prevedi_prm then
          Tekst := PrevedenTekst('Gost ') + dmDolocila.tblDolocilaNAZIV_OSEBA.AsString + #13#10#13#10 +
                   PrevedenTekst('je veè prijavljen: hotel ') +IntToStr(dmSQL.SQL.FieldByName('OBRAT_ID').AsInteger) +
                                                  ' / soba ' +IntToStr(dmSQL.SQL.FieldByName('PROSTOR_ID').AsInteger) + #13#10#13#10 +
                   PrevedenTekst('za razdoblje od ') + DateToStr(dmSQL.SQL.FieldByName('DAT_PRI').AsDateTime) +
                   PrevedenTekst(' do ') + DateToStr(dmSQL.SQL.FieldByName('DAT_ODH').AsDateTime)
        else
          Tekst := PrevedenTekst('Gost ') + dmDolocila.tblDolocilaNAZIV_OSEBA.AsString + #13#10#13#10 +
                   PrevedenTekst('je že prijavljen: hotel ') +IntToStr(dmSQL.SQL.FieldByName('OBRAT_ID').AsInteger) +
                                                 ' / soba ' +IntToStr(dmSQL.SQL.FieldByName('PROSTOR_ID').AsInteger) + #13#10#13#10 +
                   PrevedenTekst('za obdobje od ') + DateToStr(dmSQL.SQL.FieldByName('DAT_PRI').AsDateTime) +
                   PrevedenTekst(' do ') + DateToStr(dmSQL.SQL.FieldByName('DAT_ODH').AsDateTime);

        MessageDlg(Tekst, mtWarning, [mbOk], 0);
      end;
    end;
  end;
end;

procedure TdlgDolocila.edNazivGostaExit(Sender: TObject);
begin
  if (ModalResult<>mrCancel) AND (ActiveControl<>btnCancel) then begin
    TestGost := false;
    if ActiveControl <> grdSubGost then
      grdSubGost.Visible := false;

    if dmDolocila.tblDolocila.State=dsBrowse then
      dmDolocila.tblDolocila.Edit;
    dmDolocila.tblDolocilaNAZIV_OSEBA.AsString := Trim(dmDolocila.tblDolocilaNAZIV_OSEBA.AsString);
    if not FPreskociPreverjanjeGosta then begin
      dmDolocila.PreveriGosta(True);

      if (ActiveControl <> edNazivGosta) AND (ActiveControl <> grdSubGost) then
        if not PotrdiGosta then
            if edNazivGosta.CanFocus then
              edNazivGosta.setfocus;
      if ActiveControl <> edNazivGosta then
        KontrolaDvojneRezervacije;
    end;
  end;
end;

procedure TdlgDolocila.edTipGostaExit(Sender: TObject);
var
  NacObrac,vrstacenik:integer;
begin
  if (ModalResult<>mrCancel) AND (ActiveControl<>btnCancel) then
    if not FIzvajamoDropDown then begin
      dmDolocila.PreveriTipGosta(True);
      if ActiveControl <> edTipGosta then
        edNazivTipaGosta.Text := NazivTipaGosta(dmDolocila.tblDolocilaTIP_GOST_ID.AsInteger, NacObrac,vrstacenik);
    end;
  FIzvajamoDropDown := False;
end;

procedure TdlgDolocila.edTipProgramExit(Sender: TObject);
var
  vrstacenik : integer;
begin
  if (ModalResult=mrCancel) OR (ActiveControl=btnCancel) OR (ActiveControl=edTipGosta) then
    Exit;
  if (ModalResult<>mrCancel) AND (ActiveControl<>btnCancel) then
    if not FIzvajamoDropDown then begin
      if dmDolocila.PreveriTipPrograma(True) then begin
        if ActiveControl <> edTipProgram then
          edNazivTipaProg.Text := NazivTipaPrograma(dmDolocila.tblDolocilaTIP_PROGRAM_ID.AsInteger,vrstacenik);
      end
      else begin
        if dlgDolocila.edTipProgram.CanFocus then
          dlgDolocila.edTipProgram.setfocus;
      end;
    end;
  FIzvajamoDropDown := False;
end;

procedure TdlgDolocila.edTipProstoraExit(Sender: TObject);
begin
  if (ModalResult=mrCancel) OR (ActiveControl=btnCancel) OR (ActiveControl=cbObrat) OR ((ActiveControl.Owner<>nil) AND (ActiveControl.Owner.Name='DBRadioGroup2')) then
    Exit;
  if (ModalResult<>mrCancel) then
    if not FIzvajamoDropDown  then begin
      dmDolocila.PreveriTipProstora(True);
      if ActiveControl <> edTipProstora then
        edNazivTipaProstora.Text := NazivTipaProstora(dmDolocila.tblDolocilaOBRAT_ID.AsInteger,
                                                dmDolocila.tblDolocilaVRSTA_PROSTORA.AsInteger,dmDolocila.tblDolocilaTIP_PROSTORA.AsInteger);
    end;
  FIzvajamoDropDown := False;

  editOseb.Text := IntToStr(dmDolocila.tblDolocilaKOLIKO_OSEB.AsInteger -
                            dmDolocila.tblDolocilaKOLIKO_OTROK.AsInteger -
                            dmDolocila.tblDolocilaKOLIKO_OTROK_1.AsInteger -
                            dmDolocila.tblDolocilaKOLIKO_OTROK_2.AsInteger);
end;

procedure TdlgDolocila.edOsebExit(Sender: TObject);
begin
  dmDolocila.PreveriSteviloOseb(True,True,0);
  PodajSkupajSob_Oseb(false);
end;

procedure TdlgDolocila.editOsebExit(Sender: TObject);
var
  StOs,C : Integer;
begin
  try
    Val(editOseb.Text,StOs,C);
    if (C=0) AND (StOs>=0) then begin
      if dmDolocila.tblDolocila.State=dsBrowse then
        dmDolocila.tblDolocila.Edit;

      dmDolocila.tblDolocilaKOLIKO_OSEB.AsInteger := StOs + dmDolocila.tblDolocilaKOLIKO_OTROK.AsInteger
                                                          + dmDolocila.tblDolocilaKOLIKO_OTROK_1.AsInteger
                                                          + dmDolocila.tblDolocilaKOLIKO_OTROK_2.AsInteger;
    end
    else
      editOseb.SetFocus;
  except
    editOseb.SetFocus;
  end;

  dmDolocila.PreveriSteviloOseb(True,True,0);
  PodajSkupajSob_Oseb(false);
end;

procedure TdlgDolocila.edOtrokExit(Sender: TObject);
var
  StOs,C : Integer;
begin
  try
    Val(editOseb.Text,StOs,C);
    if C=0 then begin
      if dmDolocila.tblDolocila.State=dsBrowse then
        dmDolocila.tblDolocila.Edit;

      dmDolocila.tblDolocilaKOLIKO_OSEB.AsInteger := StOs + dmDolocila.tblDolocilaKOLIKO_OTROK.AsInteger
                                                          + dmDolocila.tblDolocilaKOLIKO_OTROK_1.AsInteger
                                                          + dmDolocila.tblDolocilaKOLIKO_OTROK_2.AsInteger;
    end
    else
      editOseb.SetFocus;
  except
    editOseb.SetFocus;
  end;

  dmDolocila.PreveriSteviloOseb(True,True,4);
  PodajSkupajSob_Oseb(false);
end;

procedure TdlgDolocila.edTipGostaKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F2 then
    begin
      btnTipGClick(Self);
      Key := 0;
    end


  {if Key = VK_F2 then
    begin
      FIzvajamoDropDown := True;
      ActiveControl := cbNazivTipaGosta;
      cbNazivTipaGosta.DropDown;
      Key := 0;
    end; }
end;

procedure TdlgDolocila.edTipProgramKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F2 then
    begin
      btnTipPClick(Self);
      Key := 0;
    end

 { if Key = VK_F2 then
    begin
      FIzvajamoDropDown := True;
      ActiveControl := cbNazivTipaPrograma;
      cbNazivTipaPrograma.DropDown;
      Key := 0;
    end; }
end;

procedure TdlgDolocila.edTipProstoraKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F2 then
    begin
      btnTipProstClick(Self);
      Key := 0;
    end

 { if Key = VK_F2 then
    begin
      FIzvajamoDropDown := True;
      ActiveControl := cbNazivTipaProstora;
      cbNazivTipaProstora.DropDown;
      Key := 0;
    end; }
end;

procedure TdlgDolocila.edNazivGostaKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F2 then
    begin
      grdSubGost.Visible := false;
      {ActiveControl := edGost;}
      btnGostClick(Self);
      Key := 0;
    end
  else if Key = VK_F4 then
    begin
      grdSubGost.Visible := false;
      PodatkiGostaIzSifranta;
      Key := 0;
    end
  else if Key = VK_F5 then
    begin
      grdSubGost.Visible := false;
      btnVsebGostClick(Self);
      Key := 0;
    end
  else if Key = VK_F7 then
    begin
      if (Recepcija_prm='HIT') AND (dmDolocila.tblDolocilaGOST_ID.Value <> 0) then
        ListaCRM_HOTEL(1, dmDolocila.tblDolocilaGOST_ID.Value);
      Key := 0;
    end
  else if (Key = VK_Down) AND (grdSubGost.Visible) then
    begin
      if grdSubGost.CanFocus then
         grdSubGost.setfocus;
    end;
end;

procedure TdlgDolocila.btnVsebGostClick(Sender: TObject);
begin
  inherited;
  if dmDolocila.tblDolocilaGOST_ID.Value <> 0 then
    dmGostiIzbira.PrikazVsebineGosta(dmDolocila.tblDolocilaGOST_ID.Value);
end;

procedure TdlgDolocila.btnSpreminjanjeClick(Sender: TObject);
begin
  if not btnSpreminjanje.Enabled then Exit;
  PoazurirajCancel;

  if cxGrid3.CanFocus then
    cxGrid3.SetFocus;

  dlgSobeRezervacije.Spreminjanje;
  PodajSkupajSob_Oseb(false);
end;

procedure TdlgDolocila.DBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
  VK_ESCAPE:
    begin
      Close;
      Key := 0;
    end;
  VK_INSERT:
    begin
      btnNovaSobaClick(Sender);
      Key := 0;
    end;
  VK_DELETE:
    begin
      btnBrisanjeSobeClick(Sender);
      Key := 0;
    end;
  VK_RETURN:
    begin
      if btnSpreminjanje.Enabled then
        btnSpreminjanjeClick(Sender)
      else
        btnNovaSobaClick(Sender);
      Key := 0;
    end;
  end;
end;

procedure TdlgDolocila.DBGridStoritveKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
  VK_ESCAPE:
    begin
      Close;
      Key := 0;
    end;
  VK_INSERT:
    begin
      btnNovaStoritevClick(Sender);
      Key := 0;
    end;
  VK_DELETE:
    begin
      BrisanjeStoritve_old;
//      btnBrisanjeStoritveClick(Sender);
      Key := 0;
    end;
  VK_RETURN:
    begin
// Igor 23.07.2013 >>
      SpreminjanjeStoritve_old;
// Igor 23.07.2013 <<
      Key := 0;
    end;
  end;
end;

procedure TdlgDolocila.ZascitiPanelo(Zasciti:Boolean);
begin
  cpSplosno.Enabled := not Zasciti;
  cpPodatkiGosta.Enabled := not Zasciti;
  cpStatNivoji.Enabled := not Zasciti;
  cpProstori.Enabled := not Zasciti;
  cpStoritve.Enabled := not Zasciti;
  cpStoritveDodatno.Enabled := not Zasciti;
  cpOsnStoritve.Enabled := not Zasciti;

  btnCancel.Enabled := true;
  btnOk.Visible := not Zasciti;
end;

procedure TdlgDolocila.PoazurirajCancel;
begin
try
  with dmDolocila do
    if tblDolocila.State<>dsBrowse then begin
      if dmDolocila.tblDolocilaPostaviPost then begin
      //tblDolocila.Post;
      //  DBRadioGroup2.ReadOnly := true;
        btnCancel.Enabled := dmDolocila.SprozenPost_Insert or (not dmDolocila.SprozenPost_Modif);//  False;
      end;
    end;
  //btnCancel.Enabled := False;
except
end;
end;

function TdlgDolocila.ZapriDolocilo : boolean;
begin
  Result := false;
  if dmDolocila.tblDolocila.State in [dsInsert,dsEdit] then begin
    if dmDolocila.tblDolocilaPostaviPost then begin
      //dmDolocila.tblDolocila.Post;
      Result := true;
      btnCancel.Enabled := dmDolocila.SprozenPost_Insert or (not dmDolocila.SprozenPost_Modif);//  False;
      PrikaziVrednostRez;
    end;
  end
  else
    Result := true;
end;


function TdlgDolocila.HitraRezervacija:Boolean;
begin
  with dmGlaveRezervacij,dmDolocila do
    begin
      HitraR := true;
      { kreiramo novo rezervacijo }
      dmGlaveRezervacij.NovaRezervacija;

      dmDolocila.RefreshDolocilo;

      { poskusamo dodati nov zapis }
      Result := dlgDolocila.Dodajanje;
      if not Result then { preklic }
        begin
          tblGlaveRezervacij.Delete;
//          dmDolocila.TekociPrikaz := -1;
        end
      else
        begin
          tblGlaveRezervacij.Edit;
          tblGlaveRezervacij['PARTNER_ID;NAZIV_OSEBA;SPOL;OSEBA_ID;DRZAVA_ID'] :=
            tblDolocila['PARTNER_ID;NAZIV_OSEBA;SPOL;OSEBA_ID;DRZAVA_ID'];

          if (tblDolocila['GOST_ID']<>Null) and PreveriStevilkoGosta(false) then begin
            tblGlaveRezervacij['NAS_ULICA'] := dmGosti.tblGostiNAS_ULICA.AsString;
            tblGlaveRezervacij['NAS_POSTA'] := dmGosti.tblGostiNAS_KRAJ.AsString;
            tblGlaveRezervacij['POSTA_ID'] := dmGosti.tblGostiNAS_POSTA.AsString;
            tblGlaveRezervacij['DRZAVA_ID'] := dmGosti.tblGostiDRZAVA_ID.AsInteger;
            tblGlaveRezervacijSPOROCILA.AsString := dmGosti.tblGostiSPOROCILA.AsString;
            tblGlaveRezervacijSPOROCILA_PREK.AsString := dmGosti.tblGostiSPOROCILA_PREK.AsString;
            tblGlaveRezervacij['TEL'] := dmGosti.tblGostiTEL.AsString;
            tblGlaveRezervacij['TEL_GSM'] := dmGosti.tblGostiTEL_GSM.AsString;
            tblGlaveRezervacij['FAX'] := dmGosti.tblGostiFAX.AsString;
            tblGlaveRezervacij['EMAIL'] := dmGosti.tblGostiEMAIL.AsString;
          end;

// Igor 19.07.2018
          if tblGlaveRezervacij['DAT_OPCIJA']=Null then begin
            if dmRecpGlob.JeStatusZOpcijo(tblGlaveRezervacijSTATUS.AsString) then
              tblGlaveRezervacij['DAT_OPCIJA'] := dmRecpGlob.DolociDatumOpcijeDatumPrihoda(tblGlaveRezervacijSTATUS.AsString,
                                                                                           tblGlaveRezervacijDAT_REZERVACIJA.AsDateTime,
                                                                                           tblDolocilaDATUM_ZAC.AsDateTime,
                                                                                           tblDolocilaOBRAT_ID.AsInteger,
                                                                                           tblDolocilaTIP_GOST_ID.AsInteger)
          end
          else if not dmRecpGlob.JeStatusZOpcijo(tblGlaveRezervacijSTATUS.AsString) then begin
            tblGlaveRezervacij['DAT_OPCIJA'] := Null;
          end;

//          if tblGlaveRezervacij['DAT_OPCIJA']=Null then begin
//            if tblGlaveRezervacij['STATUS'] = 'Z' then
//              tblGlaveRezervacij['DAT_OPCIJA'] := Date
//            else if (not RezervacijaPotrjena) then begin
//              if (OpcijaDni_prm <> 0) AND (tblDolocilaDATUM_ZAC.AsDateTime-OpcijaDni_prm > tblGlaveRezervacijDAT_REZERVACIJA.AsDateTime+DefOpcija_prm) then
//                tblGlaveRezervacij['DAT_OPCIJA'] := tblDolocilaDATUM_ZAC.AsDateTime-OpcijaDni_prm
//              else if tblGlaveRezervacijDAT_REZERVACIJA.AsDateTime+DefOpcija_prm > tblDolocilaDATUM_ZAC.AsDateTime then
//                tblGlaveRezervacij['DAT_OPCIJA'] := tblDolocilaDATUM_ZAC.AsDateTime
//              else
//                tblGlaveRezervacij['DAT_OPCIJA'] := tblGlaveRezervacijDAT_REZERVACIJA.AsDateTime+DefOpcija_prm;
//            end;
//          end
//          else if RezervacijaPotrjena then begin
//            tblGlaveRezervacij['DAT_OPCIJA'] := Null;
//          end;

          tblGlaveRezervacijDATUM_UPDATE.AsDateTime := Now;

          tblGlaveRezervacij.Post;
          if (tblDolocila['GOST_ID']<>Null) AND (tblDolocilaGOST_ID.Value = dmGosti.tblGostiGOST_ID.Value) AND
                                                (dmGosti.tblGostiPOPUST_ID.AsInteger <> 0) then
          begin
//            if(RezervacijeNovaForma_prm)
//            then dlgRezervacijeNovo.PrepisiGostPopust(dmGosti.tblGostiGOST_ID.Value,dmGosti.tblGostiPOPUST_ID.AsInteger,dmGosti.tblGostiODSTOTEK.AsFloat)
//            else
            dlgRezervacije.PrepisiGostPopust(dmGosti.tblGostiGOST_ID.Value,dmGosti.tblGostiPOPUST_ID.AsInteger,dmGosti.tblGostiODSTOTEK.AsFloat);
          end;


        end;
      HitraR := false;
    end;
end;

procedure TdlgDolocila.NapolniGostaDolocilo;
var
  jezik: Integer;
  valuta: Integer;
  Opomba : string;
begin
  with dmDolocila do
  begin
    if (Recepcija_prm = 'DELFIN') and (sqlSubGostPARTNER_ID.AsInteger <> 0) and (tblDolocilaPARTNER_ID.AsInteger = 0) then
    begin
      tblDolocila['PARTNER_ID'] := sqlSubGostPARTNER_ID.AsInteger;
      edNazivPartnerja.Text := NazivPartnerja(tblDolocilaPARTNER_ID.AsInteger);
    end;
    tblDolocila['GOST_ID'] := sqlSubGostGOST_ID.Value;
    tblDolocila['NAZIV_OSEBA'] := sqlSubGostNAZIV.AsString;
    tblDolocila['SPOL'] := sqlSubGostSPOL.AsString;
    tblDolocila['DRZAVA_ID'] := sqlSubGostDRZAVA_ID.AsInteger;
    edNazivDrzava.Text := NazivDrzave(dmDolocila.tblDolocilaDRZAVA_ID.AsInteger, jezik, valuta);
    //tblDolocila['STATUS_GOSTA'] := StatusGosta(tblDolocilaGOST_ID.Value);
    dmSQL.Query('SELECT STALNOST,OPOMBA ' + 'FROM GOST WHERE GOST_ID=' + FloatToStr(tblDolocilaGOST_ID.Value), 'dbRecepc');
    if not dmSQL.Prazno then
    begin
      Opomba := Trim(dmSQL.SQL.FieldByName('OPOMBA').AsString);
      tblDolocila['STATUS_GOSTA'] := dmSQL.SQL.FieldByName('STALNOST').AsInteger;
      if Opomba <> '' then
      begin
        tblDolocilaOPOMBA.AsString := Opomba + ' ' + dmDolocila.tblDolocilaOPOMBA.AsString;
        {Memo1.Text := dmDolocila.tblDolocilaOPOMBA.AsString + dmDolocila.tblDol_OpombeOPOMBA2.AsString;}
        MemoHis2.Text := dmDolocila.tblDolocilaOPOMBA.AsString + dmDolocila.tblDolocilaOPOMBA2.AsString;
      end;
    end;
    if edGost.CanFocus then
       edGost.setfocus;

    dmDolocila.tblDolocilaCalcFields(dmDolocila.tblDolocila);

    dmKronologija.gdpr_gost(AppGlob.Uporabnik, tblDolocilaGOST_ID.AsFloat, 1, 'HIS', c_gdrp_gost_vpogled);
    PrikaziCRM_HOTEL(true);
  end;
end;

procedure TdlgDolocila.edPartnerExit(Sender: TObject);
begin
  inherited;
  edNazivPartnerja.Clear;
  if dmDolocila.PreveriPartnerja(True) and
    (dmDolocila.tblDolocilaPARTNER_ID.AsInteger>0) then
      edNazivPartnerja.Text := dmPartner.wstblPartnerNAZIV.AsString;

  if edNazivGosta.CanFocus and edNazivGosta.enabled then
     edNazivGosta.SetFocus
  else
    if edGost.CanFocus and edGost.enabled then
       edGost.SetFocus
  else
    if edDrzava.canfocus then
       edDrzava.SetFocus;
end;

procedure TdlgDolocila.edPlacnikExit(Sender: TObject);
begin
  edNazivPlacnika.Clear;
  if dmDolocila.PreveriPlacnika(true) and
    (dmDolocila.tblDolocilaNAR_PARTNER_ID.AsInteger>0) then begin

    edNazivPlacnika.Text := dmPartner.wstblPartnerNAZIV.AsString;

  end;

  if edNazivGosta.CanFocus and edNazivGosta.enabled then
     edNazivGosta.SetFocus
  else
    if edGost.CanFocus and edGost.enabled then
       edGost.SetFocus
  else
    if edDrzava.canfocus then
       edDrzava.SetFocus;
end;



procedure TdlgDolocila.btnPartnerClick(Sender: TObject);
var
  jezik,valuta : Integer;
  Sif,Drz : LongInt;
  Naz : string;
begin
  if ListaPartnerjev(Sif,Naz) then
    with dmDolocila do begin
      tblDolocilaPARTNER_ID.AsInteger := Sif;
      edNazivPartnerja.Text := Naz;

      Drz := DrzavaPartnerja(Sif);
      if Drz <> 0 then begin
        tblDolocila['DRZAVA_ID'] := Drz;
        edNazivDrzava.Text := NazivDrzave(dmDolocila.tblDolocilaDRZAVA_ID.AsInteger,jezik,valuta);
      end;

      if edNazivGosta.Enabled then Begin
        if edNazivGosta.CanFocus then
          edNazivGosta.setfocus;
      End
      else begin
       if rgSpol.CanFocus then
          rgSpol.setfocus;
      end;
    end;
end;

procedure TdlgDolocila.btnPlacnikClick(Sender: TObject);
var
  jezik,valuta : Integer;
  Sif,Drz : LongInt;
  Naz : string;
begin
  if ListaPartnerjev(Sif,Naz) then
    with dmDolocila do begin
      tblDolocilaNAR_PARTNER_ID.AsInteger := Sif;
      edNazivPlacnika.Text := Naz;

      if edNazivGosta.Enabled then Begin
        if edNazivGosta.CanFocus then
          edNazivGosta.setfocus;
      End
      else begin
       if rgSpol.CanFocus then
          rgSpol.setfocus;
      end;
    end;
end;

procedure TdlgDolocila.edPartnerKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  Partner : Integer;
  OK : boolean;
begin
  if Key = VK_F2 then
    begin
      btnPartnerClick(Self);
      Key := 0;
    end
  else if Key = VK_F4 then
    begin
            if NoviKreditor_prm then begin
              Key:=0;
              try
                if frmDodajPartner = nil then begin
                  frmDodajPartner:=TfrmDodajPartner.create(self);
                  Prevedi_formo(14, frmDodajPartner);
                end;

                Partner := dmDolocila.tblDolocilaPARTNER_ID.AsInteger;
                if Partner = 0 then
                  OK := Glob_Partner_insert AND frmDodajPartner.VstaviPartnerja(dmDolocila.tblDolocilaOBRAT_ID.AsInteger,AppGlob.Uporabnik,Partner)
                else
                  OK := Glob_Partner_update AND frmDodajPartner.VsebinaVstaviPartnerja(dmDolocila.tblDolocilaOBRAT_ID.AsInteger,AppGlob.Uporabnik,Partner);

                if OK then begin
                  dmDolocila.tblDolocila['PARTNER_ID'] := Partner;
                  edNazivPartnerja.Text := NazivPartnerja(Partner);
                end;
              finally
                frmDodajPartner.Free;
                frmDodajPartner:=Nil;
              end;
            end;
    end
  else if Key = VK_F12 then
    begin
      try
        if FrmPartnerSQL = nil then begin
          FrmPartnerSQL:=TFrmPartnerSQL.create(self);
          Prevedi_formo(18, FrmPartnerSQL);
        end;

        if FrmPartnerSQL.IzbiraPartnerja(Partner) then begin
          dmDolocila.tblDolocila['PARTNER_ID'] := Partner;
          edNazivPartnerja.Text := NazivPartnerja(Partner);
        end;
      finally
        FrmPartnerSQL.Free;
        FrmPartnerSQL:=Nil;
      end;

      Key := 0;
    end;
end;

procedure TdlgDolocila.edPlacnikKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F2 then
    begin
      btnPlacnikClick(Self);
      Key := 0;
    end
end;



procedure TdlgDolocila.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
var
  Tekst : string;

  function JeStatusOK(Status : string) : boolean;
  begin
    Result := Pos(Status, RezObveznaCenaStatusi_prm) > 0;
  end;

  function KontrolaStoritveOK : boolean;
  begin
    Result := true;

    with dmStoritveRezervacije,dmDolocila do
      if RezObveznaCena_prm and (tblDolocilaVRSTA_PROSTORA.AsInteger=0) and
        (not BivanjeZeIzbrano(tblDolocilaREZERVACIJA_ID.AsInteger,tblDolocilaDOLOCILO_ID.AsInteger)) then begin
        if (Recepcija_prm = 'BLED_GHT') AND
           JeStatusOK(dmGlaveRezervacij.tblGlaveRezervacij['STATUS']) then begin
          { ( RezObveznaCenaStatusi_prm OR
            (dmGlaveRezervacij.tblGlaveRezervacij['STATUS']='P') OR
            (dmGlaveRezervacij.tblGlaveRezervacij['STATUS']='T')) then begin}

          if Prevedi_prm then
            Tekst := 'U rezervaciji nije upisana usluga i cijea. UPIS USLUGE !'
          else
            Tekst := 'V rezervaciji ni podana storitev in cena. VPIS STORITVE !';

          MessageDlg(PrevedenTekst(Tekst),mtWarning, [mbOK], 0);
          Result := false;

        end
        else begin
          if Prevedi_prm then
            Tekst := 'U rezervaciji nije upisana usluga i cijea. UPIS USLUGE ?'
          else
            Tekst := 'V rezervaciji ni podana storitev in cena. VPIS STORITVE ?';

          Result := MessageDlg(PrevedenTekst(Tekst),mtConfirmation, [mbYes, mbNo], 0) = mrNo;
        end;
      end;
  end;

  function KontrolaPopustovOK : boolean;
  begin
    Result := true;

    if RezOtrokPopust_prm then begin
      if (dmDolocila.tblDolocilaPOPUST_ID.AsInteger <> 0) or
         (dmDolocila.tblDolocilaPOPUST_ID_1.AsInteger <> 0) or
         (dmDolocila.tblDolocilaPOPUST_ID_2.AsInteger <> 0) then begin

        dmSQL.Query('select distinct POPUST_ID '+
                     ' from REZERV_STORITVE_DNEVNI '+
                          ' inner join POGODBA_POPUSTI on POGODBA_POPUSTI.POG_REZ_ID = REZERV_STORITVE_DNEVNI.POGODBA_ID '+
                ' where REZERV_STORITVE_DNEVNI.REZERVACIJA_ID = '+FloatToStr(dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger) +
                  ' and REZERV_STORITVE_DNEVNI.DOLOCILO_ID = '+FloatToStr(dmDolocila.tblDolocilaDOLOCILO_ID.AsInteger) +
                  ' and REZERV_STORITVE_DNEVNI.VRSTA_STORITVE=3', 'dbRecepc');
        if not dmSQL.Prazno then begin
          if (dmDolocila.tblDolocilaPOPUST_ID.AsInteger <> 0) then
            Result := dmSQL.SQL.Locate('POPUST_ID',dmDolocila.tblDolocilaPOPUST_ID.AsInteger,[]);

          if Result and (dmDolocila.tblDolocilaPOPUST_ID_1.AsInteger <> 0) then
            Result := dmSQL.SQL.Locate('POPUST_ID',dmDolocila.tblDolocilaPOPUST_ID_1.AsInteger,[]);

          if Result and (dmDolocila.tblDolocilaPOPUST_ID_2.AsInteger <> 0) then
            Result := dmSQL.SQL.Locate('POPUST_ID',dmDolocila.tblDolocilaPOPUST_ID_2.AsInteger,[]);


          if not Result then
            MessageDlg(PrevedenTekst('Popust na rezevaciji ni dovoljen pri izbranem ceniku!'),mtWarning, [mbOK], 0);

        end;
      end;

    end;


  end;

  function KontrolaObrokovOK : boolean;
  begin
    Result := true;

    if (not btnObroki.Visible) OR (not btnObroki.enabled) then
      exit;


    dmSQL.Query('select Min(DATUM) OBR_OD, Max(DATUM) OBR_DO from PRIJAVA_OBROKI '+
                ' where REZERVACIJA_ID = '+FloatToStr(dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger) +
                  ' and DOLOCILO_ID = '+FloatToStr(dmDolocila.tblDolocilaDOLOCILO_ID.AsInteger) +
                  ' group by REZERVACIJA_ID', 'dbRecepc');

    if not dmSQL.Prazno then begin
      if (dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime <> dmSQL.SQL.FieldByName('OBR_OD').AsDateTime) OR
         (dmDolocila.tblDolocilaDATUM_KON.AsDateTime <> dmSQL.SQL.FieldByName('OBR_DO').AsDateTime) then begin

        if Prevedi_prm then
          Tekst := 'Termin rezervacije ni skladen s podanimi obroki. POPRAVI OBROKE ?'
        else
          Tekst := 'Termin rezervacije ni skladen s podanimi obroki. POPRAVI OBROKE ?';

        Result := MessageDlg(PrevedenTekst(Tekst),mtConfirmation, [mbYes, mbNo], 0) = mrNo;
      end;
    end;
  end;

begin
  if ModalResult<>mrOk then begin
// 06.05. marjan
    if (dmDolocila.tblDolocila['STATUS'] <> 'S') AND
       (((dmDolocila.tblDolocila.State <> dsBrowse) and (dmDolocila.tblDolocila.ChangeCount>0)) OR
        ((ModalResult=mrCancel) AND (dmDolocila.tblDolocila.State = dsInsert)) OR
        ((ModalResult=mrCancel) AND (dmDolocila.SprozenPost_Insert)) OR
        (HitraR AND (ModalResult=mrCancel) AND (not btnCancel.Enabled))) then begin
      if Prevedi_prm then
        Tekst := 'Prekid promjena ?'
      else
        Tekst := 'Preklièem spremembe  ?';

      if  MessageDlg(PrevedenTekst(Tekst),mtConfirmation, [mbYes, mbNo], 0) <> mrYes then
        begin
          CanClose := False;
          Exit;
        end;
    end;
  {  else if (ModalResult=mrCancel) AND (not btnCancel.Enabled) AND (dmDolocila.tblDolocila['STATUS'] <> 'S') then begin
      CanClose := false;
      Exit;
    end;  }

    if (ModalResult=mrCancel) AND (not btnCancel.Enabled) AND (dmDolocila.tblDolocila['STATUS'] <> 'S') AND (Recepcija_prm = 'BLED_GHT') AND (not KontrolaStoritveOK) then begin
      CanClose := False;
      if cxGrid1.CanFocus then
          cxGrid1.setfocus;
      btnNovaStoritevClick(Sender);
      Exit;
    end
//    else if (ModalResult=mrCancel) AND (dmDolocila.tblDolocila['STATUS'] <> 'S') AND (not dmDolocila.SprozenPost_Insert) AND dmDolocila.SprozenModif_storitev AND (not KontrolaPopustovOK) then begin
//      CanClose := False;
//      Exit;
//    end
    else if sqlRS_dodatno.State in [dsInsert,dsEdit] then begin
      sqlRS_dodatno.Cancel;
      CanClose := False;
      Exit;
    end;

    if (not btnCancel.Enabled) then
    begin
      CanClose := False;
      Exit;
    end;

  end
  else begin
    if (dmDolocila.tblDolocila['STATUS'] <> 'S') AND (not KontrolaStoritveOK) then begin
      CanClose := False;
      if cxGrid1.CanFocus then
          cxGrid1.setfocus;
      btnNovaStoritevClick(Sender);
      Exit;
    end;

//    if (dmDolocila.tblDolocila['STATUS'] <> 'S') AND (not KontrolaPopustovOK) then begin
//      CanClose := False;
////      if cxGrid1.CanFocus then
////          cxGrid1.setfocus;
//      Exit;
//    end;
//
    if (dmDolocila.tblDolocila['STATUS'] <> 'S') AND (not KontrolaObrokovOK) then begin
      CanClose := False;
      if cxGrid1.CanFocus then
          cxGrid1.setfocus;
      btnObrokiClick(Sender);
      Exit;
    end;
  end;

  if (ModalResult=mrOk) then begin
    if (dmDolocila.tblDolocila.state in [dsInsert,dsEdit]) then begin
      if not dmDolocila.tblDolocilaPostaviPost then begin
        CanClose := False;
        //ActiveControl := DBGridStoritve;
        Exit;
      end
      else if (dmDolocila.tblDolocila.State=dsInactive) then begin
        ShowMessage('Napaka zapisa rezervacije!');
        CanClose := true;
      end;
    end;

  end;

  dlgDolocilaInClose := CanClose;

  inherited;
end;

procedure TdlgDolocila.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  { prekinemo povezemo M-S }

  dlgDolocilaInClose := true;

  dmSobeRezervacije.sqlSobeRezervacije.Close;
  sqlStoritveRezerv.Close;
  sqlRS_dnevni.Close;
  sqlRS_dodatno.Close;

// Igor 19.12.2013 >>
  if FALSE{CenikTG_TP_PK_prm} then
    sqlCeniki.Close;
// Igor 19.12.2013 <<
end;


procedure TdlgDolocila.sqlStoritveRezervCalcFields(DataSet: TDataSet);
var
  Cenik_ai : integer;
begin
  sqlStoritveRezerv['Naziv vrste'] := NazivVrsteStoritve(sqlStoritveRezervVRSTA_STORITVE.AsInteger);
//    dmImena.ImeVrste[sqlStoritveRezervVRSTA_STORITVE.AsInteger];
  sqlStoritveRezerv['Naziv storitve'] := NazivStoritve(sqlStoritveRezervVRSTA_STORITVE.AsInteger,
                                                 sqlStoritveRezervSTORITEV_ID.AsInteger);

  sqlStoritveRezerv['Oznaka'] := OznakaValute(sqlStoritveRezervVALUTA_ID.AsInteger);

  sqlStoritveRezerv['Cenik'] := NazivCenika(sqlStoritveRezervPOGODBA_ID.AsInteger);

  if sqlStoritveRezervVRSTA_STORITVE.AsInteger > Dajatve then begin
    sqlStoritveRezerv['Koliko'] := sqlStoritveRezervKOLICINA.AsInteger;
    if sqlStoritveRezervOBLIKA_STORITVE.AsInteger = 1 then
      sqlStoritveRezerv['Oblika'] := Stor_traja_str
    else
      sqlStoritveRezerv['Oblika'] := Stor_kolic_str;
  end
  else if sqlStoritveRezervVRSTA_STORITVE.AsInteger = Dajatve then begin
    sqlStoritveRezerv['Koliko'] := sqlStoritveRezervKOLICINA.AsInteger;
    sqlStoritveRezerv['Oblika'] := '';
  end
  else begin
    sqlStoritveRezerv['Oblika'] := '';
  end;

  if sqlStoritveRezervVRSTA_STORITVE.AsInteger >= Dajatve then begin
    if sqlStoritveRezervNAC_OBR_STORITEV.AsInteger = 1 then
      sqlStoritveRezerv['NacObrStor'] := Prosti_rac_str
    else
      sqlStoritveRezerv['NacObrStor'] := Hotelski_rac_str;
  end;

  if sqlStoritveRezervVRSTA_STORITVE.AsInteger >= Zdr_stor then
    sqlStoritveRezerv['Placnik_ZDR'] := sqlStoritveRezervPLACNIK.AsString
  else
    sqlStoritveRezerv['Placnik_ZDR'] := '';

  if (sqlStoritveRezervCENIK_AI.AsInteger <> 0) AND (sqlStoritveRezervCENA.AsFloat <> 0) then begin
    sqlStoritveRezerv['Mark'] := '!';
    sqlStoritveRezerv['CenaStor'] := sqlStoritveRezervCENA.AsFloat;
    if (sqlStoritveRezervVRSTA_STORITVE.AsInteger > Dajatve) AND (sqlStoritveRezervOBLIKA_STORITVE.AsInteger = 1) then
      sqlStoritveRezerv['CenaStor'] := sqlStoritveRezervCENA.AsFloat * (dmDolocila.tblDolocilaDATUM_KON.AsDateTime-dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime);
  end
  else begin//if (sqlStoritveRezervCENA.AsFloat <> 0) then begin
    sqlStoritveRezerv['CenaStor'] := sqlStoritveRezervCENA.AsFloat;
  end;
//  else
//    sqlStoritveRezerv['CenaStor'] := CenaStoritveNaDan(sqlStoritveRezervPOGODBA_ID.AsInteger,
//                                             sqlStoritveRezervOBRAT_ID.AsInteger,
//                                             sqlStoritveRezervVRSTA_STORITVE.AsInteger,
//                                             sqlStoritveRezervSTORITEV_ID.AsInteger,
//                                             sqlStoritveRezervVALUTA_ID.AsInteger,
//                                             dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime,Cenik_ai);
end;


procedure TdlgDolocila.sqlSubGostCalcFields(DataSet: TDataSet);
begin
  if SAVA_Tocka_prm then
    if Trim(sqlSubGostCRM.AsString) <> '' then begin
      sqlSubGostCrmId.AsString := sqlSubGostGOST_ID.AsString;
    end;
end;

procedure TdlgDolocila.FormCreate(Sender: TObject);
begin
  inherited;

  if Maximized_Rez_prm then
    self.WindowState:=wsMaximized;

  cpDolocilo.ExpandAll;

  sqlSubGost.SQL.Text := KonvertSQL.Prevedi_SQL(StavekSqlSubGost);

  if not TipPrograma_prm then begin
    LabelTP.enabled := false;
    edTipProgram.enabled := false;
    edNazivTipaProg.enabled := false;
    btnTipP.enabled := false;
  end;

  if not TipProdKanal_prm then begin
    PanelPK.enabled:=False;
//    PanelPK.Height := 8;
//    Label25.Visible := false;
//    edProdKanal.Visible := false;
//    edNazivProdKanal.Visible := false;
//    btnProdKanal.Visible := false;
  end;

  if DefaultZaseda_prm = '' then begin
    LabelSobaLezisce.enabled := false;
    DBRadioGroup1.enabled := false;
  end;

  pnlPromoK.Enabled := PromoKoda_prm;

  pnlVP.enabled := PlahtaPosebProstori_prm;

  pnlTel.Visible := DolociloRez_Tel_prm;
  pnlTel.Enabled := DolociloRez_Tel_prm;
  if not pnlTel.Visible then
    pnlTel.TabStop := false;

  if not DolociloRez_Placnik_prm then begin
    pnlPlacnik.Visible := false;
    cpSplosno.Height := cpSplosno.Height - pnlPlacnik.Height;
  end;

  if not pnlTel.Enabled then
    cpPodatkiGosta.Height := cpPodatkiGosta.Height - pnlTel.Height;

  with cbObrat,dmDolocila do
    begin
      Items.Assign(RecpGlob.SeznamObratov);
      ItemIndex := PozicijaObrata(RecpGlob.TekociObrat);
    end;


  btnObroki.Visible := false;
  cbObroki.Visible := false;
  cbDieta.Visible := false;
  cbFlambe.Visible := false;


  btnObroki.Visible := RezObroki_prm and (not Kuhinja_NOVO_prm);
  btnObroki.Enabled := btnObroki.Visible;

  if Recepcija_prm='ZDR_DOM' then
    cbObroki.Items.Add('BOD');

  cbObroki.TabStop := Recepcija_prm <> 'PALACE';


  if (Recepcija_prm='PALACE') OR (Recepcija_prm='KRKA_ZDR') OR
     (Recepcija_prm='DOBRNA') OR (Recepcija_prm='OLIMJE') OR OpombaWellness_prm then begin
    pnlOpombeZdrNaslov.Visible := true;
    MemoZis2.Visible := true;
  end
  else begin
    pnlOpombeZdrNaslov.Visible := false;
    MemoZis2.Visible := false;
  end;

  if ((Recepcija_prm='PALACE') OR (Recepcija_prm='KRKA_ZDR') OR
      (Recepcija_prm='DOBRNA') OR (Recepcija_prm='OLIMJE') OR (Recepcija_prm='DELFIN')) and (not Kuhinja_NOVO_prm) then
    cbDieta.Visible := true
  else
    cbDieta.Visible := false;
  cbDieta.Enabled := cbDieta.Visible;

// Igor 20.08.2013 >>
  if (Recepcija_prm='DELFIN') AND cbDieta.Visible then
    cbDieta.Caption := 'Obroki potrjeni';

  if (Recepcija_prm='DELFIN') then
    Label2.Caption := 'Partner';
// Igor 20.08.2013 <<

  if (Recepcija_prm='KRKA_ZDR') then
    cbDieta.Caption := NazivDiete_prm;

  edPomembnost.Visible := (Recepcija_prm='KRKA_ZDR');

  PanelStatusGosta.Visible := (Recepcija_prm='HIT') OR (Recepcija_prm='PALACE') OR RezStatusGosta_prm;

  cbStatGost.visible := (Recepcija_prm='PALACE') OR RezStatusGosta_prm;
  Label26.visible := (Recepcija_prm='PALACE') OR RezStatusGosta_prm;

  LabelStatusOdobril.visible := Recepcija_prm='HIT';
  edOseba.visible := Recepcija_prm='HIT';
  edNazivOseba.visible := Recepcija_prm='HIT';
  if not edOseba.Visible then
    edOseba.TabStop := false;


  cbFlambe.Visible := ObdelajFlambeRez_prm AND (Recepcija_prm<>'HIT') and (not Kuhinja_NOVO_prm);
  cbFlambe.Enabled := cbFlambe.Visible;
  cbFlambe.Caption := NazivFlambe_prm;

// ZAÈASNO NEVIDNO !!!!
  cbDieta.Visible := false;
  cbFlambe.Visible := false;
// ZAÈASNO NEVIDNO !!!!


  Label3.Visible := SifPrijavnina_prm <> 0;
  cbObracPrij.Visible := SifPrijavnina_prm <> 0;

  {if (Recepcija_prm='PALACE') then begin
    cbFlambe.Visible := true;
  end
  else begin
    cbFlambe.Visible := false;
  end;}

  Labelstotrok.visible := ((Recepcija_prm = 'CATEZ') OR (Recepcija_prm = 'LARIX') OR RezOtrok_prm) AND (not RezOtrokPopust_prm);
  edOtrok.visible := ((Recepcija_prm = 'CATEZ') OR (Recepcija_prm = 'LARIX') OR RezOtrok_prm) AND (not RezOtrokPopust_prm);

//  gbOP = 510

//  if not pnlPromoK.Visible then begin
//    gbOP.Height := gbOP.Height - pnlPromoK.Height;
//    Panel5.Height := Panel5.Height  - pnlPromoK.Height;
//    dlgDolocila.Height := dlgDolocila.Height - pnlPromoK.Height;
//  end;
//
//  if not pnlVP.Visible then begin
//    gbOP.Height := gbOP.Height - pnlVP.Height;
//    Panel5.Height := Panel5.Height  - pnlVP.Height;
//    dlgDolocila.Height := dlgDolocila.Height - pnlVP.Height;
//  end;
//
//  if not pnlTel.Visible then begin
//    gbOP.Height := gbOP.Height - pnlTel.Height;
//    Panel5.Height := Panel5.Height  - pnlTel.Height;
//    dlgDolocila.Height := dlgDolocila.Height - pnlTel.Height;
//  end;

  if RezOtrokPopust_prm then begin
    pnlOtroci.visible := true;

    Label37.visible := Recepcija_prm='BLED_GHT';
    cxDBDateEdit1.visible := Recepcija_prm='BLED_GHT';
    cxDBDateEdit2.visible := Recepcija_prm='BLED_GHT';
    cxDBDateEdit3.visible := Recepcija_prm='BLED_GHT';

  end
  else begin
    pnlOtroci.enabled := false;
    pnlOtroci.visible := false;
//    gbOP.Height := gbOP.Height - pnlOtroci.Height;
//    Panel5.Height := Panel5.Height  - pnlOtroci.Height;
//    dlgDolocila.Height := dlgDolocila.Height - pnlOtroci.Height;
  end;

  if StatusRezervDolocilo_prm then begin
    pnlStatus.visible := true;
  end
  else begin
    pnlStatus.visible := false;
//    gbOP.Height := gbOP.Height - pnlStatus.Height;
//    Panel5.Height := Panel5.Height  - pnlStatus.Height;
//    dlgDolocila.Height := dlgDolocila.Height - pnlStatus.Height;
  end;

//  btnObroki.enabled := RezObroki_prm;


  if Prevedi_prm then begin

    cbPrvaStoritev.Properties.Items.Strings[0] := 'Doruèak';
    cbPrvaStoritev.Properties.Items.Strings[1] := 'Ruèak';
    cbPrvaStoritev.Properties.Items.Strings[2] := 'Veèera';
    cbPrvaStoritev.Properties.Items.Strings[3] := 'Noèenje';

    cbZadnjaStoritev.Properties.Items.Strings[0] := 'Doruèak';
    cbZadnjaStoritev.Properties.Items.Strings[1] := 'Ruèak';
    cbZadnjaStoritev.Properties.Items.Strings[2] := 'Veèera';
    cbZadnjaStoritev.Properties.Items.Strings[3] := 'Noèenje';
//    cxComboBox1.Properties.Items.Strings

    cbObroki.Items.Strings[2] := 'HB - R';
  end;

  btnBrisiVse.enabled := BrisiVseSobe_prm;

  dt_uraprihoda.Visible := Recepcija_prm='HIT';
  Label28.Visible := Recepcija_prm='HIT';

// Igor 03.06.2013 >>
  if Recepcija_prm='LARIX' then begin
    cbStatus.Items.Strings[2] := 'Avans';
    cbStatus.Items.Strings[3] := 'Seminar';
    cbStatus.Items.Strings[4] := 'Informativna';
    cbStatus.Items.Strings[5] := 'Ponudba';
    cbStatus.Items.Add('Opcija');
  end
  else if Recepcija_prm='BLED_GHT' then begin
    cbStatus.Items.Strings[2] := 'V teku';
    cbStatus.Items.Strings[5] := 'Potekla opcija';
    cbStatus.Items.Add('Neobvez. ponudba');
    cbStatus.Items.Add('Napotnica');
  end
  else if Recepcija_prm='HIT' then begin
//    cbStatus.Items.Strings[4] := 'Skupina';
    cbStatus.Items.Delete(4);
    cbStatus.Items.Delete(4);
  end
  else if Recepcija_prm='PALACE' then begin
    cbStatus.Items.Strings[5] := 'Sprejeta ponudba';
    if Prevedi_prm then begin
      cbStatus.Items.Strings[0] := 'Nepotvrðena';
      cbStatus.Items.Strings[1] := 'Potvrðena';
      cbStatus.Items.Strings[2] := 'Ugovorena';
      cbStatus.Items.Strings[4] := 'Ponuda';
      cbStatus.Items.Strings[5] := 'Prejeta ponuda';
    end;
  end
  else if Recepcija_prm='TERME_MB' then begin
    cbStatus.Items.Delete(4);
    cbStatus.Items.Delete(4);
  end
  else if Prevedi_prm then begin
    cbStatus.Items.Strings[0] := 'Nepotvrðena';
    cbStatus.Items.Strings[1] := 'Potvrðena';
    cbStatus.Items.Strings[2] := 'Ugovorena';
    cbStatus.Items.Strings[4] := 'Ponuda';
  end;
// Igor 03.06.2013 <<

//  btnOpomba.enabled := g_ModulOpombe;

// poskrbi za velikost forme
//  dlgDolocila.width:=1280;
//  dlgDolocila.height:=768;

  cxGridDBTableView2Column1.Visible := Rezerv_gosti_prm;
  cxGrid3Level1.Visible := Rezerv_gosti_prm;

  Label45.Visible := VerzijaDok_prm;
  cbVerzija.Visible := VerzijaDok_prm;


  if MsSQL then begin
    sqlRS_dnevni.SQL.Text := sqlRS_dnevni_MsSQL.SQL.Text;
  end;


end;

procedure TdlgDolocila.edObdobjeOdEnter(Sender: TObject);
begin
  inherited;
  SaveDATUM_ZAC := dmDolocila.tblDolocila['DATUM_ZAC'];
end;

procedure TdlgDolocila.edObdobjeOdExit(Sender: TObject);
var
  StDni : Integer;
  StDniStr : String;
  I,C : Integer;
begin
  inherited;
//  pnlProstori.Enabled:=True;
//  pnlStatNivoji.Enabled:=True;
  if dmDolocila.tblDolocila['DATUM_ZAC'] = null then begin
    if edObdobjeOd.CanFocus then
       edObdobjeOd.setfocus;
    Exit;
  end;


  if (dmGlaveRezervacij.tblGlaveRezervacij['STATUS'] ='Z') {AND
     ((dmDolocila.tblDolocila.State=dsInsert) OR (SaveDATUM_ZAC <> dmDolocila.tblDolocila['DATUM_ZAC']))} then begin
    try
      dmsql.Query('select DAT_VELJAV from NAPOTNICA '+
                 ' where NAPOTNICA_ID='+IntToStr(dmGlaveRezervacij.tblGlaveRezervacijNAS_ZNAK.AsInteger), 'dbRecepc');
      if not dmSQL.Prazno then begin
        if dmDolocila.tblDolocila['DATUM_ZAC'] > dmSQL.SQL.FieldByName('DAT_VELJAV').AsDateTime then
          if MessageDlg(PrevedenTekst('Datum prihoda rezervacije presega veljavnost napotnice (datum veljavnosti: '+DateToStr(dmSQL.SQL.FieldByName('DAT_VELJAV').AsDateTime)+') ! '+#13#10#13#10+'Nadaljujem ?'), mtWarning, [mbYes, mbNo], 0) <> mrYes then begin
            dmDolocila.tblDolocila['DATUM_ZAC'] := SaveDATUM_ZAC;
            ActiveControl:=edObdobjeOd;
            Exit;
          end;
      end;
    except
    end;
  end;

  if (dmDolocila.tblDolocila.State=dsInsert) AND
     (dmGlaveRezervacij.tblGlaveRezervacij['STATUS'] ='Z') then begin

    StDniStr := Trim(dmGlaveRezervacij.tblGlaveRezervacijSTEVILO_DNI.AsString);

    if Length(StDniStr) > 0 then begin
      I := Pos('+',StDniStr);
      if I>0 then
        StDniStr := Trim(Copy(StDniStr,1,I-1));

      Val(StDniStr,StDni,C);
      if C=0 then begin
        dmDolocila.tblDolocila['DATUM_KON'] := dmDolocila.tblDolocila['DATUM_ZAC'] + StDni;
        edDni.Text := IntToStr(StDni);
      end;
    end;

  end;

  if (dmDolocila.tblDolocila.State in [dsInsert,dsEdit]) then
    if (dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime>Date+730) then begin
      if MessageDlg(PrevedenTekst('JE LETNICA PRAVILNA ???'), mtWarning, [mbYes, mbNo], 0) <> mrYes then
        if edObdobjeOd.CanFocus then
           edObdobjeOd.setfocus;

    end;


(*  if (dmDolocila.tblDolocila.State in [dsInsert,dsEdit]) AND (OpcijaMinDni_prm <> 0) AND Stat then begin
    if (dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime-OpcijaMinDni_prm < dmGlaveRezervacij.tblGlaveRezervacijDAT_OPCIJA.AsDateTime) then begin
      if dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime-OpcijaMinDni_prm <=  dmGlaveRezervacij.tblGlaveRezervacijDAT_REZERVACIJA.AsDateTime then begin
        MessageDlg(PrevedenTekst('Datum prihoda je manjši od minimalnega možnega datuma opcije. Vpis rezervacije ni dovoljeno!'), mtError,[mbOk],0);
        ActiveControl:=edObdobjeOd;
        Exit;
      end
      else if MessageDlg(PrevedenTekst('Datum prihoda je manjši od minimalnega možnega datuma opcije. Ali popravimo datum opcije?'), mtWarning, [mbYes, mbNo], 0) = mrYes then begin
        dmGlaveRezervacij.tblGlaveRezervacij.Edit;
        dmGlaveRezervacij.tblGlaveRezervacij['DAT_OPCIJA'] := dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime-OpcijaMinDni_prm;
        dmGlaveRezervacij.tblGlaveRezervacij.Post;
      end
      else begin
        ActiveControl:=edObdobjeOd;
        Exit;
      end;
    end;
  end;   *)

  PrikaziZasedenostSob;
end;

procedure TdlgDolocila.cbObracTTChange(Sender: TObject);
begin
  if dmDolocila.tblDolocila.State=dsBrowse then
    dmDolocila.tblDolocila.Edit;

  dmDolocila.tblDolocilaNAC_OBR_TT.AsInteger := cbObracTT.ItemIndex;
end;

procedure TdlgDolocila.cbObracPrijChange(Sender: TObject);
begin
  if dmDolocila.tblDolocila.State=dsBrowse then
    dmDolocila.tblDolocila.Edit;

  dmDolocila.tblDolocilaNAC_OBR_PRIJAVNINA.AsInteger := cbObracPrij.ItemIndex;
end;

procedure TdlgDolocila.cbObratChange(Sender: TObject);
begin
  try
    if dmDolocila.tblDolocila.State=dsBrowse then
      dmDolocila.tblDolocila.Edit;

    dmDolocila.tblDolocila['OBRAT_ID'] := SifraObrataIzPozicije(cbObrat.ItemIndex);
  except
  end;
end;

procedure TdlgDolocila.edDniChange(Sender: TObject);
var
  StDni,C : Integer;
begin
  inherited;

  try
    Val(edDni.Text,StDni,C);
    if C=0 then begin
      if dmDolocila.tblDolocila.State=dsBrowse then
        dmDolocila.tblDolocila.Edit;

      dmDolocila.tblDolocila['DATUM_KON'] := dmDolocila.tblDolocila['DATUM_ZAC'] + StDni;
    end;
  except
  end;
end;

procedure TdlgDolocila.btnDrzavaClick(Sender: TObject);
var sifra:integer;
    naziv:string;
begin
  with dmDolocila do
    if ListaDrzav(sifra,naziv) then begin
      if dmDolocila.tblDolocila.State=dsBrowse then
        dmDolocila.tblDolocila.Edit;
      tblDolocila['DRZAVA_ID']:=sifra;
      edNazivDrzava.text:=naziv;
    end;
end;

procedure TdlgDolocila.edDrzavaExit(Sender: TObject);
var st,err,jezik,valuta:integer;
    Tekst : string;
begin
  if (ModalResult<>mrCancel) AND (ActiveControl<>btnCancel) then begin
    val(edDrzava.text,st,err);
    if (err=0) then begin
      edNazivDrzava.text:=NazivDrzave(st,jezik,valuta);
      if(edNazivDrzava.text='')then begin
        if Prevedi_prm then
          Tekst := 'Država ne postoji!'
        else
          Tekst := 'Vnešena številka države ne obstaja!';
        MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
        if edDrzava.CanFocus then
           edDrzava.setfocus;
        edDrzava.SelectAll;
      end;
    end
    else begin
      if Prevedi_prm then
        Tekst := 'Birani znaki nisu brojke!'
      else
        Tekst := 'Vnešeni znaki niso številke!';
      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
      if edDrzava.CanFocus then
         edDrzava.setfocus;
      edDrzava.SelectAll;
    end;
  end;
end;

procedure TdlgDolocila.edDrzavaKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F2 then
    begin
      btnDrzavaClick(Self);
      Key := 0;
    end
end;

procedure TdlgDolocila.btnTipGClick(Sender: TObject);
var sifra:integer;
    naziv:string;
  NacObrac,vrstacenik:integer;
begin
  if ListaTipovGosta(dmDolocila.tblDolocilaOBRAT_ID.AsInteger,dmDolocila.tblDolocilaDRZAVA_ID.AsInteger, sifra,naziv) then begin
    if dmDolocila.tblDolocila.State=dsBrowse then
      dmDolocila.tblDolocila.Edit;
    dmDolocila.tblDolocila['TIP_GOST_ID']:=sifra;
    edNazivTipaGosta.Text := NazivTipaGosta(dmDolocila.tblDolocilaTIP_GOST_ID.AsInteger, NacObrac,vrstacenik);
  end;
end;

procedure TdlgDolocila.btnTipPClick(Sender: TObject);
var sifra,vrstacenik:integer;
    naziv:string;
begin
  if ListaTipovProgramov(dmDolocila.tblDolocilaOBRAT_ID.AsInteger,dmDolocila.tblDolocilaTIP_GOST_ID.AsInteger, sifra,naziv) then begin
    if dmDolocila.tblDolocila.State=dsBrowse then
      dmDolocila.tblDolocila.Edit;
    dmDolocila.tblDolocila['TIP_PROGRAM_ID']:=sifra;
    edNazivTipaProg.Text := NazivTipaPrograma(dmDolocila.tblDolocilaTIP_PROGRAM_ID.AsInteger,vrstacenik);
  end;
end;

procedure TdlgDolocila.btnTipProstClick(Sender: TObject);
var sifra:integer;
    naziv:string;
begin
  if ListaTipovSob(dmDolocila.tblDolocilaOBRAT_ID.AsInteger,dmDolocila.tblDolocilaVRSTA_PROSTORA.AsInteger,
                   sifra,naziv) then begin
    if dmDolocila.tblDolocila.State=dsBrowse then
      dmDolocila.tblDolocila.Edit;
    dmDolocila.tblDolocila['TIP_PROSTORA']:=sifra;
    edNazivTipaProstora.Text := NazivTipaProstora(dmDolocila.tblDolocilaOBRAT_ID.AsInteger,
                                                dmDolocila.tblDolocilaVRSTA_PROSTORA.AsInteger,dmDolocila.tblDolocilaTIP_PROSTORA.AsInteger);
  end;
end;

procedure TdlgDolocila.DBGrid1Enter(Sender: TObject);
begin
  inherited;
  ZapriDolocilo;
end;

procedure TdlgDolocila.edProdKanalExit(Sender: TObject);
begin
  if (ModalResult=mrCancel) OR (ActiveControl=btnCancel) OR (ActiveControl=edTipGosta) OR (ActiveControl=edTipProgram) then
    Exit;
  if (ModalResult<>mrCancel) AND (ActiveControl<>btnCancel) then
    if not FIzvajamoDropDown then begin
      dmDolocila.PreveriTipProdKanala(True);
      if ActiveControl <> edProdKanal then
        edNazivProdKanal.Text := NazivProdKanal(dmDolocila.tblDolocilaTIP_PK_ID.AsInteger);
    end;
  FIzvajamoDropDown := False;
  if edTipProstora.CanFocus then
     edTipProstora.SetFocus
  else Begin
  if edSteviloSob.CanFocus then
     edSteviloSob.SetFocus
  End;

end;

procedure TdlgDolocila.edProdKanalKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F2 then
    begin
      btnProdKanalClick(Self);
      Key := 0;
    end
end;

procedure TdlgDolocila.btnProdKanalClick(Sender: TObject);
var sifra:integer;
    naziv:string;
begin
  if ListaProdKanalov(dmDolocila.tblDolocilaOBRAT_ID.AsInteger,dmDolocila.tblDolocilaTIP_GOST_ID.AsInteger,dmDolocila.tblDolocilaTIP_PROGRAM_ID.AsInteger, sifra,naziv) then begin
    if dmDolocila.tblDolocila.State=dsBrowse then
      dmDolocila.tblDolocila.Edit;
    dmDolocila.tblDolocila['TIP_PK_ID']:=sifra;
    edNazivProdKanal.Text := NazivProdKanal(dmDolocila.tblDolocilaTIP_PK_ID.AsInteger);
  end;
end;

procedure TdlgDolocila.Memo2Change(Sender: TObject);
begin
  inherited;
  if dmDolocila.tblDolocila.State=dsBrowse then
    dmDolocila.tblDolocila.Edit;
end;

procedure TdlgDolocila.Memo4Change(Sender: TObject);
begin
  inherited;
  if dmDolocila.tblDolocila.State=dsBrowse then
    dmDolocila.tblDolocila.Edit;
end;

procedure TdlgDolocila.cbVrstaCChange(Sender: TObject);
begin
  if Init then Exit;

  if dmDolocila.tblDolocila.State=dsBrowse then
    dmDolocila.tblDolocila.Edit;
  dmDolocila.tblDolocilaPOGODBA_ID.AsInteger := sqlCenikiCENIK_ID.AsInteger;
end;

procedure TdlgDolocila.cbVrstaCExit(Sender: TObject);
begin
  PodajTG_TP_PK;
end;

procedure TdlgDolocila.edNazivGostaEnter(Sender: TObject);
begin
  inherited;
  TestGost := true;
end;

procedure TdlgDolocila.edNazivGostaChange(Sender: TObject);

  procedure KontrolaObstojaGosta(Tekst : string);
  var
    Len : integer;
  begin
    Len := Length(Tekst);

    if (Len>4) {and (copy(Tekst,Len-1,1) = ' ')} then begin

      sqlSubGost.Close;
      sqlSubGost.paramByName('Naz').AsString:=Tekst + '%';
      sqlSubGost.Open;
      sqlSubGostCRM.Visible := SAVA_Tocka_prm or (Recepcija_prm = 'KRKA_ZDR');

      if not sqlSubGost.EOF then begin
        grdSubGost.Top := edNazivGosta.Top+edNazivGosta.Height; { 110;}
        grdSubGost.Left := edDrzava.left;
        grdSubGost.Visible := true;
      end
      else
        grdSubGost.Visible := false;

    end
    else
      grdSubGost.Visible := false;
  end;

begin
  if TestGost then
    KontrolaObstojaGosta(edNazivGosta.Text);
end;

procedure TdlgDolocila.grdSubGostExit(Sender: TObject);
begin
  if ActiveControl <> edNazivGosta then begin
    grdSubGost.Visible := false;
    if edGost.CanFocus then
       edGost.setfocus;
  end;
end;

procedure TdlgDolocila.grdSubGostKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_Return then
    NapolniGostaDolocilo;
end;

procedure TdlgDolocila.Memo1Exit(Sender: TObject);
begin
  inherited;
  if ((Recepcija_prm='PALACE') OR KopiOpombeRec_G_prm) and MemoHis2.Modified then
    MemoGis2.Lines := MemoHis2.Lines;

  if KopiOpombeRec_Z_prm and MemoHis2.Modified then
    MemoZis2.Lines := MemoHis2.Lines;
end;

procedure TdlgDolocila.Memo1Enter(Sender: TObject);
begin
  inherited;
  MemoHis2.Modified := false;
end;

procedure TdlgDolocila.cbObratExit(Sender: TObject);
begin
  inherited;
  PrikaziZasedenostSob;
end;

procedure TdlgDolocila.edDniExit(Sender: TObject);
begin
  inherited;
  edDniChange(Sender);
  PrikaziZasedenostSob;
end;

procedure TdlgDolocila.PrikaziCRM_HOTEL(prikazi:boolean);
var Nivo : string;
    Stanje : double;

  procedure PodajPrometGosta;
  var
    Stavek, Tekst : string;
  begin
    if MsSql then
      Stavek := 'select count(PRIJAVA.PRIJAVA_ID) as BIVANJ, '+
                '       sum(DATEDIFF(DAY, CAST(ROUND(CAST(PRIJAVA.DAT_PRI AS FLOAT),0,1) AS DATETIME),'+
                '                         CAST(ROUND(CAST(PRIJAVA.DAT_ODH AS FLOAT),0,1) AS DATETIME))) NOCI '+
                '  from PRIJAVA '+
                ' where PRIJAVA.PRIJAVLJEN<>''S'' '+
                '   and PRIJAVA.GOST_ID='+FloatToStr(dmDolocila.tblDolocilaGOST_ID.Value)
    else
      Stavek := 'select count(PRIJAVA.PRIJAVA_ID) as BIVANJ, '+
                '       sum(TRUNC(PRIJAVA.DAT_ODH)-TRUNC(PRIJAVA.DAT_PRI)) NOCI '+
                '  from PRIJAVA '+
                ' where PRIJAVA.PRIJAVLJEN<>''S'' '+
                '   and PRIJAVA.GOST_ID='+FloatToStr(dmDolocila.tblDolocilaGOST_ID.Value);

    dmSQL.Query(Stavek, 'DBRECEPC');
    if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('BIVANJ').AsInteger <> 0) then begin

      Tekst := 'Obiskov: ' + IntToStr(dmSQL.SQL.FieldByName('BIVANJ').AsInteger) + ', ' +
               'noèitev: ' + IntToStr(dmSQL.SQL.FieldByName('NOCI').AsInteger) + ';';


      if MessageDlg(PrevedenTekst('Gost ')+dmDolocila.tblDolocilaNAZIV_OSEBA.AsString+PrevedenTekst(' je ustvaril: ')+ #13#10#13#10 +
                    PrevedenTekst(Tekst)+#13#10#13#10#13#10+
                    'Potrdi prenos teksta v opombo?',mtConfirmation, [mbYes, mbNo], 0) = mrYes then begin
        MemoHis2.Text := Trim(Tekst) + #13#10 + MemoHis2.Text;
        {dmDolocila.tblDolocilaOPOMBA.AsString := Trim(Tekst) + #13#10 + dmDolocila.tblDolocilaOPOMBA.AsString;
        Memo1.Text := dmDolocila.tblDolocilaOPOMBA.AsString + dmDolocila.tblDol_OpombeOPOMBA2.AsString;}
      end;
    end;
  end;

begin
  Panel9.Visible := false;
  if SAVA_Tocka_prm AND (dmDolocila.tblDolocilaGOST_ID.AsFloat<>0) AND JeCRM_Gost(dmDolocila.tblDolocilaGOST_ID.AsFloat, Nivo, Stanje) then begin
    Panel9.Visible := true;
    lbl_R_vr.Caption := Nivo;
    lbl_K_vr.Caption := FormatFloat('##,###,##0.00', Stanje);

    if AutoCRM_opombe_prm AND prikazi then
      SpeedButton5Click(Self);
  end

  else if (Recepcija_prm='HIT') AND prikazi AND (dmDolocila.tblDolocilaGOST_ID.Value <> 0) AND ObstajaCRM_HOTEL(1, dmDolocila.tblDolocilaGOST_ID.Value) then
    ListaCRM_HOTEL(1, dmDolocila.tblDolocilaGOST_ID.Value)

  else if (Recepcija_prm='KRKA_ZDR') AND prikazi AND (dmDolocila.tblDolocilaGOST_ID.Value <> 0) then begin
    PodajPrometGosta;
  end;


  LoadOpombe;
end;


procedure TdlgDolocila.edOsebaKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  Sif : LongInt;
  Naz : string;
begin
  if Key = VK_F2 then
    begin
      if ListaOsebja(ID_Inspektor_prm, Sif,Naz) then
        with dmDolocila do begin
          if tblDolocila.State=dsBrowse then
            tblDolocila.Edit;
          tblDolocilaOSEBA_ID_STAT.AsInteger := Sif;
          edNazivOseba.Text := Naz;
        end;
      Key := 0;
    end;
end;

procedure TdlgDolocila.edOsebaExit(Sender: TObject);
begin
  if dmDolocila.tblDolocilaOSEBA_ID_STAT.AsInteger>0 then begin
    edNazivOseba.Text := NazivOsebja(dmDolocila.tblDolocilaOSEBA_ID_STAT.AsInteger);
    if edNazivOseba.Text='' then
    if edOseba.CanFocus then
       edOseba.setfocus;
  end;
end;

procedure TdlgDolocila.SpeedButton3Click(Sender: TObject);
begin
 NapolniOpomboPogodbe;
 if memoPog2.CanFocus then
   memoPog2.setfocus;
end;

procedure TdlgDolocila.NapolniOpomboPogodbe;
begin
  MemoPog2.Text := '';

  try
    dmSQL.Query(KonvertSQL.Prevedi_SQL(
                'select POGODBA.KON_OSEBA as OPIS, POGODBA.OPOMBE || POGODBA.OPOMBA2 as OPOMBA_POG '+
                 ' from POGODBA '+
                ' where POGODBA.POGODBA_ID='+IntToStr(dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger)), 'dbRecepc');

    if (not dmSQL.Prazno) then begin

      MemoPog2.Text := PrevedenTekst('•  POGODBA: ') + IntToStr(dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger) +
                    '  ' + dmSQL.SQL.FieldByName('OPIS').AsString +
                    #13#10#13#10;

      if TrimS(dmSQL.SQL.FieldByName('OPOMBA_POG').AsString,#13#10) <> '' then
        MemoPog2.Text := MemoPog2.Text +
                      TrimS(dmSQL.SQL.FieldByName('OPOMBA_POG').AsString,#13#10) +
                      #13#10;
    end;
  except
  end;
end;


procedure TdlgDolocila.Memo3Enter(Sender: TObject);
begin
//  Memo3.Text := '';
//
//  try
//    dmSQL.Query(KonvertSQL.Prevedi_SQL(
//                'select POGODBA.KON_OSEBA as OPIS, POGODBA.OPOMBE || POGODBA.OPOMBA2 as OPOMBA_POG '+
//                 ' from POGODBA '+
//                ' where POGODBA.POGODBA_ID='+IntToStr(dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger)), 'dbRecepc');
//
//    if (not dmSQL.Prazno) then begin
//
//      Memo3.Text := PrevedenTekst('•  POGODBA: ') + IntToStr(dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger) +
//                    '  ' + dmSQL.SQL.FieldByName('OPIS').AsString +
//                    #13#10#13#10;
//
//      if TrimS(dmSQL.SQL.FieldByName('OPOMBA_POG').AsString,#13#10) <> '' then
//        Memo3.Text := Memo3.Text +
//                      TrimS(dmSQL.SQL.FieldByName('OPOMBA_POG').AsString,#13#10) +
//                      #13#10;
//    end;
//  except
//  end;
end;

procedure TdlgDolocila.edOtrok_1Exit(Sender: TObject);
var
  StOs,C : Integer;
begin
  if dmDolocila.tblDolocilaKOLIKO_OTROK.AsInteger < 0 then begin
    edOtrok_1.SetFocus;
    Exit;
  end
  else begin
    try
      Val(editOseb.Text,StOs,C);
      if C<>0 then begin
        editOseb.SetFocus;
        Exit;
      end;
    except
      editOseb.SetFocus;
      Exit;
    end;

    if dmDolocila.tblDolocila.State=dsBrowse then
      dmDolocila.tblDolocila.Edit;

    dmDolocila.tblDolocilaKOLIKO_OSEB.AsInteger := StOs + dmDolocila.tblDolocilaKOLIKO_OTROK.AsInteger
                                                        + dmDolocila.tblDolocilaKOLIKO_OTROK_1.AsInteger
                                                        + dmDolocila.tblDolocilaKOLIKO_OTROK_2.AsInteger;


    if dmDolocila.tblDolocilaKOLIKO_OTROK.AsInteger > 0 then begin
      edPopId_1.Enabled := true;
      if dmDolocila.tblDolocilaPOPUST_ID.AsInteger = 0 then
        edPopId_1.SetFocus;
      dmDolocila.PreveriSteviloOseb(True,True,1);
    end
    else begin
      edPopId_1.Enabled := false;
      dmDolocila.tblDolocila['POPUST_ID']:= null;
      dmDolocila.tblDolocila['POPUST_PROC']:= null;
      dmDolocila.tblDolocila['POPUST_ZNES']:= null;
      dbPopZnesek.Visible := false;
      dbPopZnesek.Enabled := false;
      Label41.Visible := dbPopZnesek.Visible;

      edNazivPop_1.Text := '';
      if ActiveControl=edPopId_1 then
        if cbPrvaStoritev.CanFocus then
           cbPrvaStoritev.setfocus;
    end;

    PodajSkupajSob_Oseb(false);
  end;
end;

procedure TdlgDolocila.edOtrok_2Exit(Sender: TObject);
var
  StOs,C : Integer;
begin
  if dmDolocila.tblDolocilaKOLIKO_OTROK_1.AsInteger < 0 then begin
    if edOtrok_2.CanFocus then
      edOtrok_2.SetFocus;
    Exit;
  end
  else begin
    try
      Val(editOseb.Text,StOs,C);
      if C<>0 then begin
       if editOseb.CanFocus then
          editOseb.SetFocus;
        Exit;
      end;
    except
     if editOseb.CanFocus then
      editOseb.SetFocus;
      Exit;
    end;

    if dmDolocila.tblDolocila.State=dsBrowse then
      dmDolocila.tblDolocila.Edit;

    dmDolocila.tblDolocilaKOLIKO_OSEB.AsInteger := StOs + dmDolocila.tblDolocilaKOLIKO_OTROK.AsInteger
                                                        + dmDolocila.tblDolocilaKOLIKO_OTROK_1.AsInteger
                                                        + dmDolocila.tblDolocilaKOLIKO_OTROK_2.AsInteger;


    if dmDolocila.tblDolocilaKOLIKO_OTROK_1.AsInteger > 0 then begin
      edPopId_2.Enabled := true;
      if dmDolocila.tblDolocilaPOPUST_ID_1.AsInteger = 0 then
        edPopId_2.SetFocus;
      dmDolocila.PreveriSteviloOseb(True,True,2);
    end
    else begin
      edPopId_2.Enabled := false;
      dmDolocila.tblDolocila['POPUST_ID_1']:= null;
      dmDolocila.tblDolocila['POPUST_PROC_1']:= null;
      dmDolocila.tblDolocila['POPUST_ZNES_1']:= null;
      dbPopZnesek1.Visible := false;
      dbPopZnesek1.Enabled := false;
      Label42.Visible := dbPopZnesek1.Visible;
      edNazivPop_2.Text := '';
      if ActiveControl=edPopId_2 then
        if cbPrvaStoritev.CanFocus then
           cbPrvaStoritev.setfocus;
    end;

    PodajSkupajSob_Oseb(false);
  end;
end;

procedure TdlgDolocila.edOtrok_3Exit(Sender: TObject);
var
  StOs,C : Integer;
begin
  if dmDolocila.tblDolocilaKOLIKO_OTROK_2.AsInteger < 0 then begin
    edOtrok_3.SetFocus;
    Exit;
  end
  else begin
    try
      Val(editOseb.Text,StOs,C);
      if C<>0 then begin
        editOseb.SetFocus;
        Exit;
      end;
    except
      editOseb.SetFocus;
      Exit;
    end;

    if dmDolocila.tblDolocila.State=dsBrowse then
      dmDolocila.tblDolocila.Edit;

    dmDolocila.tblDolocilaKOLIKO_OSEB.AsInteger := StOs + dmDolocila.tblDolocilaKOLIKO_OTROK.AsInteger
                                                        + dmDolocila.tblDolocilaKOLIKO_OTROK_1.AsInteger
                                                        + dmDolocila.tblDolocilaKOLIKO_OTROK_2.AsInteger;


    if dmDolocila.tblDolocilaKOLIKO_OTROK_2.AsInteger > 0 then begin
      edPopId_3.Enabled := true;
      if dmDolocila.tblDolocilaPOPUST_ID_2.AsInteger = 0 then
        edPopId_3.SetFocus;
      dmDolocila.PreveriSteviloOseb(True,True,3);
    end
    else begin
      edPopId_3.Enabled := false;
      dmDolocila.tblDolocila['POPUST_ID_2']:= null;
      dmDolocila.tblDolocila['POPUST_PROC_2']:= null;
      dmDolocila.tblDolocila['POPUST_ZNES_2']:= null;
      dbPopZnesek2.Visible := false;
      dbPopZnesek2.Enabled := false;
      Label43.Visible := dbPopZnesek2.Visible;
      edNazivPop_3.Text := '';
      if ActiveControl=edPopId_3 then
        if cbPrvaStoritev.CanFocus then
           cbPrvaStoritev.setfocus;
    end;

    PodajSkupajSob_Oseb(false);
  end;
end;

procedure TdlgDolocila.OdbelajZneskovno_1(Proc : double);
begin
  dbPopZnesek.Visible := Proc = 0;
  dbPopZnesek.Enabled := Proc = 0;
  Label41.Visible := dbPopZnesek.Visible;
  if Proc <> 0 then begin
    if dmDolocila.tblDolocila.State=dsBrowse then
      dmDolocila.tblDolocila.Edit;
    dmDolocila.tblDolocilaPOPUST_ZNES.AsFloat := 0;
  end
  else
    OsveziInPreracunajPopuste(1);
end;

procedure TdlgDolocila.OdbelajZneskovno_2(Proc : double);
begin
  dbPopZnesek1.Visible := Proc = 0;
  dbPopZnesek1.Enabled := Proc = 0;
  Label42.Visible := dbPopZnesek1.Visible;
  if Proc <> 0 then begin
    if dmDolocila.tblDolocila.State=dsBrowse then
      dmDolocila.tblDolocila.Edit;
    dmDolocila.tblDolocilaPOPUST_ZNES_1.AsFloat := 0;
  end
  else
    OsveziInPreracunajPopuste(2);
end;

procedure TdlgDolocila.OdbelajZneskovno_3(Proc : double);
begin
  dbPopZnesek2.Visible := Proc = 0;
  dbPopZnesek2.Enabled := Proc = 0;
  Label43.Visible := dbPopZnesek2.Visible;
  if Proc <> 0 then begin
    if dmDolocila.tblDolocila.State=dsBrowse then
      dmDolocila.tblDolocila.Edit;
    dmDolocila.tblDolocilaPOPUST_ZNES_2.AsFloat := 0;
  end
  else
    OsveziInPreracunajPopuste(3);
end;

procedure TdlgDolocila.edPopId_1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var sifra:integer;
    naziv:string;
    odstotek,znesek:double;
    OK : boolean;
begin
  if Key = VK_F2 then begin
    Key := 0;
    if dmDolocila.tblDolocilaPOGODBA_ID.AsInteger <> 0 then
      OK := ListaPopustov_Pog(dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger, dmDolocila.tblDolocilaDOLOCILO_ID.AsInteger,
                              dmDolocila.tblDolocilaPOGODBA_ID.AsInteger,
                              dmDolocila.tblDolocilaOBRAT_ID.AsInteger,'P',sifra,naziv,odstotek,znesek)
    else
      OK := ListaPopustov(dmDolocila.tblDolocilaOBRAT_ID.AsInteger,'P',sifra,naziv,odstotek);

    if OK then begin
      if dmDolocila.tblDolocila.State=dsBrowse then
        dmDolocila.tblDolocila.Edit;

      dmDolocila.tblDolocilaPOPUST_ID.AsInteger := sifra;
      edNazivPop_1.Text:=naziv;
      dmDolocila.tblDolocilaPOPUST_PROC.AsFloat := odstotek;
      if (odstotek=0) AND (znesek<>0) then
        dmDolocila.tblDolocilaPOPUST_ZNES.AsFloat := znesek;

      OdbelajZneskovno_1(odstotek);

    end;
  end;
end;

procedure TdlgDolocila.edPopId_2KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var sifra:integer;
    naziv:string;
    odstotek,znesek:double;
    OK : boolean;
begin
  if Key = VK_F2 then begin
    Key := 0;
    if dmDolocila.tblDolocilaPOGODBA_ID.AsInteger <> 0 then
      OK := ListaPopustov_Pog(dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger, dmDolocila.tblDolocilaDOLOCILO_ID.AsInteger,
                              dmDolocila.tblDolocilaPOGODBA_ID.AsInteger,
                              dmDolocila.tblDolocilaOBRAT_ID.AsInteger,'P',sifra,naziv,odstotek,znesek)
    else
      OK := ListaPopustov(dmDolocila.tblDolocilaOBRAT_ID.AsInteger,'P',sifra,naziv,odstotek);

    if OK then begin
      if dmDolocila.tblDolocila.State=dsBrowse then
        dmDolocila.tblDolocila.Edit;

      dmDolocila.tblDolocilaPOPUST_ID_1.AsInteger := sifra;
      edNazivPop_2.Text:=naziv;
      dmDolocila.tblDolocilaPOPUST_PROC_1.AsFloat := odstotek;
      if (odstotek=0) AND (znesek<>0) then
        dmDolocila.tblDolocilaPOPUST_ZNES_1.AsFloat := znesek;

      OdbelajZneskovno_2(odstotek);
    end;
  end;
end;

procedure TdlgDolocila.edPopId_3KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var sifra:integer;
    naziv:string;
    odstotek,znesek:double;
    OK : boolean;
begin
  if Key = VK_F2 then begin
    Key := 0;
    if dmDolocila.tblDolocilaPOGODBA_ID.AsInteger <> 0 then
      OK := ListaPopustov_Pog(dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger, dmDolocila.tblDolocilaDOLOCILO_ID.AsInteger,
                              dmDolocila.tblDolocilaPOGODBA_ID.AsInteger,
                              dmDolocila.tblDolocilaOBRAT_ID.AsInteger,'P',sifra,naziv,odstotek,znesek)
    else
      OK := ListaPopustov(dmDolocila.tblDolocilaOBRAT_ID.AsInteger,'P',sifra,naziv,odstotek);

    if OK then begin
      if dmDolocila.tblDolocila.State=dsBrowse then
        dmDolocila.tblDolocila.Edit;

      dmDolocila.tblDolocilaPOPUST_ID_2.AsInteger := sifra;
      edNazivPop_3.Text:=naziv;
      dmDolocila.tblDolocilaPOPUST_PROC_2.AsFloat := odstotek;
      if (odstotek=0) AND (znesek<>0) then
        dmDolocila.tblDolocilaPOPUST_ZNES_2.AsFloat := znesek;

      OdbelajZneskovno_3(odstotek);
    end;
  end;
end;

procedure TdlgDolocila.edPopId_1Exit(Sender: TObject);
var
  odstotek : double;
begin
  if (ModalResult=mrCancel) OR (ActiveControl=btnCancel) OR (ActiveControl=editOseb) OR (ActiveControl=edOtrok_1) then
    Exit;

    with dmDolocila do begin
      if (tblDolocilaKOLIKO_OTROK.AsInteger > 0) AND (tblDolocilaPOPUST_ID.AsInteger=0) then begin
        edPopId_1.SetFocus;
      end
      else begin
        edNazivPop_1.Text := NazivPopustaVrsta_pog(dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger, dmDolocila.tblDolocilaDOLOCILO_ID.AsInteger,
                                                   dmDolocila.tblDolocilaPOGODBA_ID.AsInteger,
                                                   tblDolocilaOBRAT_ID.AsInteger,'P',tblDolocilaPOPUST_ID.AsInteger, odstotek);
        if edNazivPop_1.Text = '' then
          edPopId_1.SetFocus
        else begin
          if dmDolocila.tblDolocila.State=dsBrowse then
            dmDolocila.tblDolocila.Edit;
          tblDolocilaPOPUST_PROC.AsFloat :=odstotek;
          OdbelajZneskovno_1(odstotek);
        end;
      end;
    end;
end;

procedure TdlgDolocila.edPopId_2Exit(Sender: TObject);
var
  odstotek : double;
begin
  if (ModalResult=mrCancel) OR (ActiveControl=btnCancel) OR (ActiveControl=editOseb) OR (ActiveControl=edOtrok_2) then
    Exit;

    with dmDolocila do begin
      if (tblDolocilaKOLIKO_OTROK_1.AsInteger > 0) AND (tblDolocilaPOPUST_ID_1.AsInteger=0) then begin
        edPopId_2.SetFocus;
      end
      else begin
        edNazivPop_2.Text := NazivPopustaVrsta_pog(dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger, dmDolocila.tblDolocilaDOLOCILO_ID.AsInteger,
                                                   dmDolocila.tblDolocilaPOGODBA_ID.AsInteger,
                                                   tblDolocilaOBRAT_ID.AsInteger,'P',tblDolocilaPOPUST_ID_1.AsInteger, odstotek);
        if edNazivPop_2.Text = '' then
          edPopId_2.SetFocus
        else begin
          if dmDolocila.tblDolocila.State=dsBrowse then
            dmDolocila.tblDolocila.Edit;
          tblDolocilaPOPUST_PROC_1.AsFloat :=odstotek;
          OdbelajZneskovno_2(odstotek);
        end;
      end;
    end;
end;

procedure TdlgDolocila.edPopId_3Exit(Sender: TObject);
var
  odstotek : double;
begin
  if (ModalResult=mrCancel) OR (ActiveControl=btnCancel) OR (ActiveControl=editOseb) OR (ActiveControl=edOtrok_3) then
    Exit;

    with dmDolocila do begin
      if (tblDolocilaKOLIKO_OTROK_2.AsInteger > 0) AND (tblDolocilaPOPUST_ID_2.AsInteger=0) then begin
        edPopId_3.SetFocus;
      end
      else begin
        edNazivPop_3.Text := NazivPopustaVrsta_pog(dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger, dmDolocila.tblDolocilaDOLOCILO_ID.AsInteger,
                                                   dmDolocila.tblDolocilaPOGODBA_ID.AsInteger,
                                                   tblDolocilaOBRAT_ID.AsInteger,'P',tblDolocilaPOPUST_ID_2.AsInteger, odstotek);
        if edNazivPop_3.Text = '' then
          edPopId_3.SetFocus
        else begin
          if dmDolocila.tblDolocila.State=dsBrowse then
            dmDolocila.tblDolocila.Edit;
          tblDolocilaPOPUST_PROC_2.AsFloat :=odstotek;
          OdbelajZneskovno_3(odstotek);
        end;
      end;
    end;
end;


procedure DolociPopust(Year : integer; var PopustID : integer);
var
  Oseb,Sob,Kapaciteta : Integer;
  DodatnoLezisce, OK, Podan : boolean;
  Stavek : string;
begin
  PopustID := 0;
  OK := false;
  Podan := false;

  if not RezAvtoOtrokPopust_prm then
    Exit;

  with dmDolocila do begin
      Kapaciteta := tblDolocilaKOLIKO_SOB.AsInteger*
                    dmTipiProstorov.KapacitetaSobe(tblDolocilaVRSTA_PROSTORA.AsInteger,tblDolocilaTIP_PROSTORA.AsInteger);
      DodatnoLezisce := tblDolocilaKOLIKO_OSEB.AsInteger>=Kapaciteta;
  end;


  if dmDolocila.tblDolocilaPOGODBA_ID.AsInteger <> 0 then begin
    if PopustObrat_prm AND (dmDolocila.tblDolocilaOBRAT_ID.AsInteger<>0) then
      Stavek := 'SELECT P.POPUST_ID,P.ODSTOTEK,P.LETO_OD,P.LETO_DO,P.DODATNO_L '+
                ' FROM POPUST_OBRAT PO, POPUST P '+
                       ' left outer join POGODBA_POPUSTI PG on PG.POPUST_ID = P.POPUST_ID and PG.POG_REZ_ID = '+IntToStr(dmDolocila.tblDolocilaPOGODBA_ID.AsInteger)+
                ' WHERE coalesce(P.NEAKTIVNO,''0'')<>''1'' AND P.VRSTA='+#39+'P'+#39+
                  ' AND P.POPUST_ID=PO.POPUST_ID AND PO.OBRAT_ID='+IntToStr(dmDolocila.tblDolocilaOBRAT_ID.AsInteger)
    else
      Stavek := 'SELECT P.POPUST_ID,P.ODSTOTEK,P.LETO_OD,P.LETO_DO,P.DODATNO_L '+
                ' FROM POPUST P left outer join POGODBA_POPUSTI PG on PG.POPUST_ID = P.POPUST_ID and PG.POG_REZ_ID = '+IntToStr(dmDolocila.tblDolocilaPOGODBA_ID.AsInteger)+
                ' WHERE coalesce(P.NEAKTIVNO,''0'')<>''1'' AND P.VRSTA='+#39+'P'+#39;
  end
  else begin
    if PopustObrat_prm AND (dmDolocila.tblDolocilaOBRAT_ID.AsInteger<>0) then
      Stavek := 'SELECT P.POPUST_ID,P.ODSTOTEK,P.LETO_OD,P.LETO_DO,P.DODATNO_L '+
                ' FROM POPUST P,POPUST_OBRAT PO '+
                ' WHERE coalesce(P.NEAKTIVNO,''0'')<>''1'' AND P.VRSTA='+#39+'P'+#39+
                  ' AND P.POPUST_ID=PO.POPUST_ID AND PO.OBRAT_ID='+IntToStr(dmDolocila.tblDolocilaOBRAT_ID.AsInteger)
    else
      Stavek := 'SELECT P.POPUST_ID,P.ODSTOTEK,P.LETO_OD,P.LETO_DO,P.DODATNO_L FROM POPUST P WHERE coalesce(P.NEAKTIVNO,''0'')<>''1'' AND P.VRSTA='+#39+'P'+#39;
  end;

  if DodatnoLezisce then
    Stavek := Stavek + ' order by P.DODATNO_L desc,P.POPUST_ID'
  else
    Stavek := Stavek + ' AND P.DODATNO_L='+#39+'N'+#39+
                       ' order by P.POPUST_ID';

   dmsql.query(Stavek,'DBRECEPC');

    while (not dmsql.sql.EOF) AND (not OK) do begin
      if (Year >= dmsql.sql.FieldByName('LETO_OD').asinteger) AND
         (Year < dmsql.sql.FieldByName('LETO_DO').asinteger) then begin

        PopustID := dmsql.sql.FieldByName('POPUST_ID').AsInteger;
        Podan := true;

        if DodatnoLezisce then begin
          if dmsql.sql.FieldByName('DODATNO_L').AsString='D' then
            OK := true;
        end
        else
          OK := true;
      end;

      dmsql.SQL.next;
    end;


 {
  if PopustObrat_prm AND (Obrat<>0) then
    Stavek := 'SELECT P.POPUST_ID Popust, P.NAZIV Naziv, coalesce(PG.ODSTOTEK, PO.ODSTOTEK, P.ODSTOTEK) Odstotek, PG.ZNESEK '+
               ' FROM POPUST P,POPUST_OBRAT PO, POGODBA_POPUSTI PG '+
              ' WHERE coalesce(P.NEAKTIVNO,''0'')<>''1'' AND P.VRSTA='+#39+Vrsta+#39+' AND P.POPUST_ID=PO.POPUST_ID AND PO.OBRAT_ID='+IntToStr(Obrat) +
                ' AND PG.POPUST_ID=P.POPUST_ID '+
                ' AND PG.POG_REZ_ID='+IntToStr(Pog)
  else
    Stavek := 'SELECT P.POPUST_ID Popust, P.NAZIV Naziv, coalesce(PG.ODSTOTEK, P.ODSTOTEK) Odstotek, PG.ZNESEK '+
               ' FROM POPUST P, POGODBA_POPUSTI PG '+
              ' WHERE coalesce(P.NEAKTIVNO,''0'')<>''1'' AND P.VRSTA='+#39+Vrsta+#39 +
                ' AND PG.POPUST_ID=P.POPUST_ID '+
                ' AND PG.POG_REZ_ID='+IntToStr(Pog);

  dmsql.query(Stavek,'dbRecepc');

  if not dmSQL.Prazno then begin

    if izbira('Popusti','Popust;Naziv;Odstotek;Znesek',Database_ime,
             ['Naziv='+Stavek+';ORDER BY P.NAZIV;AND UPPER(P.NAZIV) LIKE ''$%'' ORDER BY P.NAZIV',
              'Popust='+Stavek+';ORDER BY P.POPUST_ID;AND P.POPUST_ID LIKE ''$%'' ORDER BY P.POPUST_ID',
              'Odstotek='+Stavek+';ORDER BY P.ODSTOTEK;AND P.ODSTOTEK LIKE ''$%'' ORDER BY P.ODSTOTEK'],
              Rezultat) then begin
      sifra:=Rezultat[0];
      naziv:=Rezultat[1];
      odstotek:=Rezultat[2];
      znesek:=Rezultat[3];
      Result:=True;
    end else begin
      sifra:=0;
      naziv:='';
      odstotek:=0;
      znesek:=0;
      Result:=False;
    end;

  end
  else begin

    if PopustObrat_prm AND (Obrat<>0) then
      Stavek := 'SELECT P.POPUST_ID Popust, P.NAZIV Naziv, decode(nvl(PO.ODSTOTEK,0),0,P.ODSTOTEK,PO.ODSTOTEK) Odstotek '+
                ' FROM POPUST P,POPUST_OBRAT PO '+
                ' WHERE NVL(P.NEAKTIVNO,0)<>1 AND P.VRSTA='+#39+Vrsta+#39+' AND P.POPUST_ID=PO.POPUST_ID AND PO.OBRAT_ID='+IntToStr(Obrat)
    else
      Stavek := 'SELECT P.POPUST_ID Popust, P.NAZIV Naziv, P.ODSTOTEK Odstotek FROM POPUST P WHERE NVL(P.NEAKTIVNO,0)<>1 AND P.VRSTA='+#39+Vrsta+#39;


    if izbira('Popusti','Popust;Naziv;Odstotek',Database_ime,
             ['Naziv='+Stavek+';ORDER BY P.NAZIV;AND UPPER(P.NAZIV) LIKE ''$%'' ORDER BY P.NAZIV',
              'Popust='+Stavek+';ORDER BY P.POPUST_ID;AND P.POPUST_ID LIKE ''$%'' ORDER BY P.POPUST_ID',
              'Odstotek='+Stavek+';ORDER BY P.ODSTOTEK;AND P.ODSTOTEK LIKE ''$%'' ORDER BY P.ODSTOTEK'],
              Rezultat) then begin
      sifra:=Rezultat[0];
      naziv:=Rezultat[1];
      odstotek:=Rezultat[2];
      znesek:=0;
      Result:=True;
    end else begin
      sifra:=0;
      naziv:='';
      odstotek:=0;
      znesek:=0;
      Result:=False;
    end;
  end;                   }


end;

procedure TdlgDolocila.cxDBDateEdit1PropertiesEditValueChanged(Sender: TObject);
var
  Year, P_id : Integer;
  odstotek : double;
  StOs,C : Integer;
begin
  inherited;

  if (not dlgDolocila.Visible) OR dlgDolocilaInClose then exit;

  StOs := 0;
  try
    Val(editOseb.Text,StOs,C);
  except
  end;

  if cxDBDateEdit1.EditValue=null then begin
    if dmDolocila.tblDolocila.State=dsBrowse then
      dmDolocila.tblDolocila.Edit;
    dmDolocila.tblDolocila['STAROST_1'] := null;
    dmDolocila.tblDolocilaKOLIKO_OTROK.AsInteger := 0;
//    edPopId_1.Enabled := false;
//    dmDolocila.tblDolocila['POPUST_ID']:= null;
//    dmDolocila.tblDolocila['POPUST_PROC']:= null;
//    dmDolocila.tblDolocila['POPUST_ZNES']:= null;
//    dbPopZnesek.Visible := false;
//    dbPopZnesek.Enabled := false;
//    Label41.Visible := dbPopZnesek.Visible;
//    edNazivPop_1.Text := '';
//    dmDolocila.tblDolocilaKOLIKO_OSEB.AsInteger := StOs + dmDolocila.tblDolocilaKOLIKO_OTROK.AsInteger
//                                                        + dmDolocila.tblDolocilaKOLIKO_OTROK_1.AsInteger
//                                                        + dmDolocila.tblDolocilaKOLIKO_OTROK_2.AsInteger;

    Exit;
  end;

  Year := Trunc((Date-cxDBDateEdit1.EditValue)/365);
  if dmDolocila.tblDolocila.State=dsBrowse then
    dmDolocila.tblDolocila.Edit;
  dmDolocila.tblDolocilaSTAROST_1.AsInteger := Year;

//  DolociPopust(Year, P_id);
//  if P_id<>0 then begin
//
//    if dmDolocila.tblDolocila.State=dsBrowse then
//      dmDolocila.tblDolocila.Edit;
//
//    dmDolocila.tblDolocilaPOPUST_ID.AsInteger := P_ID;
//
//    if dmDolocila.tblDolocilaKOLIKO_OTROK.AsInteger = 0 then
//      dmDolocila.tblDolocilaKOLIKO_OTROK.AsInteger := 1;
//
//    dmDolocila.tblDolocilaKOLIKO_OSEB.AsInteger := StOs + dmDolocila.tblDolocilaKOLIKO_OTROK.AsInteger
//                                                        + dmDolocila.tblDolocilaKOLIKO_OTROK_1.AsInteger
//                                                        + dmDolocila.tblDolocilaKOLIKO_OTROK_2.AsInteger;
//
//    edPopId_1.Enabled := true;
//
//    edNazivPop_1.Text := NazivPopustaVrsta_pog(dmDolocila.tblDolocilaPOGODBA_ID.AsInteger,dmDolocila.tblDolocilaOBRAT_ID.AsInteger,'P',dmDolocila.tblDolocilaPOPUST_ID.AsInteger, odstotek);
//    if edNazivPop_1.Text = '' then
//      edPopId_1.SetFocus
//    else begin
//      dmDolocila.tblDolocilaPOPUST_PROC.AsFloat :=odstotek;
//      OdbelajZneskovno_1(odstotek);
//     // edOtrok_1.SetFocus;
//    end;
//  end;
end;

procedure TdlgDolocila.cxDBDateEdit2PropertiesEditValueChanged(Sender: TObject);
var
  Year, P_id : Integer;
  odstotek : double;
  StOs,C : Integer;
begin
  inherited;

  if (not dlgDolocila.Visible) OR dlgDolocilaInClose then exit;

  StOs := 0;
  try
    Val(editOseb.Text,StOs,C);
  except
  end;

  if cxDBDateEdit2.EditValue=null then begin
    if dmDolocila.tblDolocila.State=dsBrowse then
      dmDolocila.tblDolocila.Edit;
    dmDolocila.tblDolocila['STAROST_2'] := null;
    dmDolocila.tblDolocilaKOLIKO_OTROK_1.AsInteger := 0;
//    edPopId_2.Enabled := false;
//    dmDolocila.tblDolocila['POPUST_ID_1']:= null;
//    dmDolocila.tblDolocila['POPUST_PROC_1']:= null;
//    dmDolocila.tblDolocila['POPUST_ZNES_1']:= null;
//    dbPopZnesek1.Visible := false;
//    dbPopZnesek1.Enabled := false;
//    Label42.Visible := dbPopZnesek1.Visible;
//    edNazivPop_2.Text := '';
//    dmDolocila.tblDolocilaKOLIKO_OSEB.AsInteger := StOs + dmDolocila.tblDolocilaKOLIKO_OTROK.AsInteger
//                                                        + dmDolocila.tblDolocilaKOLIKO_OTROK_1.AsInteger
//                                                        + dmDolocila.tblDolocilaKOLIKO_OTROK_2.AsInteger;

    Exit;
  end;

  Year := Trunc((Date-cxDBDateEdit2.EditValue)/365);
  if dmDolocila.tblDolocila.State=dsBrowse then
    dmDolocila.tblDolocila.Edit;
  dmDolocila.tblDolocilaSTAROST_2.AsInteger := Year;

//  DolociPopust(Year, P_id);
//  if P_id<>0 then begin
//
//    if dmDolocila.tblDolocila.State=dsBrowse then
//      dmDolocila.tblDolocila.Edit;
//
//    dmDolocila.tblDolocilaPOPUST_ID_1.AsInteger := P_ID;
//
//    if dmDolocila.tblDolocilaKOLIKO_OTROK_1.AsInteger = 0 then
//      dmDolocila.tblDolocilaKOLIKO_OTROK_1.AsInteger := 1;
//
//    dmDolocila.tblDolocilaKOLIKO_OSEB.AsInteger := StOs + dmDolocila.tblDolocilaKOLIKO_OTROK.AsInteger
//                                                        + dmDolocila.tblDolocilaKOLIKO_OTROK_1.AsInteger
//                                                        + dmDolocila.tblDolocilaKOLIKO_OTROK_2.AsInteger;
//
//    edPopId_2.Enabled := true;
//
//    edNazivPop_2.Text := NazivPopustaVrsta_pog(dmDolocila.tblDolocilaPOGODBA_ID.AsInteger,dmDolocila.tblDolocilaOBRAT_ID.AsInteger,'P',dmDolocila.tblDolocilaPOPUST_ID_1.AsInteger, odstotek);
//    if edNazivPop_2.Text = '' then
//      edPopId_2.SetFocus
//    else begin
//      dmDolocila.tblDolocilaPOPUST_PROC_1.AsFloat :=odstotek;
//      OdbelajZneskovno_2(odstotek);
//     // edOtrok_2.SetFocus;
//    end;
//  end;
end;

procedure TdlgDolocila.cxDBDateEdit3PropertiesEditValueChanged(Sender: TObject);
var
  Year, P_id : Integer;
  odstotek : double;
  StOs,C : Integer;
begin
  inherited;

  if (not dlgDolocila.Visible) OR dlgDolocilaInClose then exit;

  StOs := 0;
  try
    Val(editOseb.Text,StOs,C);
  except
  end;

  if cxDBDateEdit3.EditValue=null then begin
    if dmDolocila.tblDolocila.State=dsBrowse then
      dmDolocila.tblDolocila.Edit;
    dmDolocila.tblDolocila['STAROST_3'] := null;
    dmDolocila.tblDolocilaKOLIKO_OTROK_2.AsInteger := 0;
//    edPopId_3.Enabled := false;
//    dmDolocila.tblDolocila['POPUST_ID_2']:= null;
//    dmDolocila.tblDolocila['POPUST_PROC_2']:= null;
//    dmDolocila.tblDolocila['POPUST_ZNES_2']:= null;
//    dbPopZnesek2.Visible := false;
//    dbPopZnesek2.Enabled := false;
//    Label43.Visible := dbPopZnesek2.Visible;
//    edNazivPop_3.Text := '';
//    dmDolocila.tblDolocilaKOLIKO_OSEB.AsInteger := StOs + dmDolocila.tblDolocilaKOLIKO_OTROK.AsInteger
//                                                        + dmDolocila.tblDolocilaKOLIKO_OTROK_1.AsInteger
//                                                        + dmDolocila.tblDolocilaKOLIKO_OTROK_2.AsInteger;

    Exit;
  end;

  Year := Trunc((Date-cxDBDateEdit3.EditValue)/365);
  if dmDolocila.tblDolocila.State=dsBrowse then
    dmDolocila.tblDolocila.Edit;
  dmDolocila.tblDolocilaSTAROST_3.AsInteger := Year;

//  DolociPopust(Year, P_id);
//  if P_id<>0 then begin
//
//    if dmDolocila.tblDolocila.State=dsBrowse then
//      dmDolocila.tblDolocila.Edit;
//
//    dmDolocila.tblDolocilaPOPUST_ID_2.AsInteger := P_ID;
//
//    if dmDolocila.tblDolocilaKOLIKO_OTROK_2.AsInteger = 0 then
//      dmDolocila.tblDolocilaKOLIKO_OTROK_2.AsInteger := 1;
//
//    dmDolocila.tblDolocilaKOLIKO_OSEB.AsInteger := StOs + dmDolocila.tblDolocilaKOLIKO_OTROK.AsInteger
//                                                        + dmDolocila.tblDolocilaKOLIKO_OTROK_1.AsInteger
//                                                        + dmDolocila.tblDolocilaKOLIKO_OTROK_2.AsInteger;
//
//    edPopId_3.Enabled := true;
//
//    edNazivPop_3.Text := NazivPopustaVrsta_pog(dmDolocila.tblDolocilaPOGODBA_ID.AsInteger,dmDolocila.tblDolocilaOBRAT_ID.AsInteger,'P',dmDolocila.tblDolocilaPOPUST_ID_2.AsInteger, odstotek);
//    if edNazivPop_3.Text = '' then
//      edPopId_3.SetFocus
//    else begin
//      dmDolocila.tblDolocilaPOPUST_PROC_2.AsFloat :=odstotek;
//      OdbelajZneskovno_3(odstotek);
//     // edOtrok_3.SetFocus;
//    end;
//  end;
end;

procedure TdlgDolocila.edStarost_1Exit(Sender: TObject);
begin
//  if edStarost_1.Value = 0 then
//    dmDolocila.tblDolocila['STAROST_1'] := null;
end;

procedure TdlgDolocila.edStarost_1PropertiesEditValueChanged(Sender: TObject);
var
  Year, P_id : Integer;
  odstotek : double;
  StOs,C : Integer;
begin
  inherited;

  if (not dlgDolocila.Visible) OR dlgDolocilaInClose OR (dmDolocila.tblDolocila['REZERVACIJA_ID'] = null) then exit;

  StOs := 0;
  try
    Val(editOseb.Text,StOs,C);
  except
  end;

  if (edStarost_1.EditingValue=null) or (edStarost_1.EditingValue<0) then begin
    if dmDolocila.tblDolocila.State=dsBrowse then
      dmDolocila.tblDolocila.Edit;
    dmDolocila.tblDolocila['STAROST_1'] := null;
    dmDolocila.tblDolocila['DATUM_1'] := null;
    dmDolocila.tblDolocilaKOLIKO_OTROK.AsInteger := 0;
    edPopId_1.Enabled := false;
    dmDolocila.tblDolocila['POPUST_ID']:= null;
    dmDolocila.tblDolocila['POPUST_PROC']:= null;
    dmDolocila.tblDolocila['POPUST_ZNES']:= null;
    dbPopZnesek.Visible := false;
    dbPopZnesek.Enabled := false;
    Label41.Visible := dbPopZnesek.Visible;
    edNazivPop_1.Text := '';
    dmDolocila.tblDolocilaKOLIKO_OSEB.AsInteger := StOs + dmDolocila.tblDolocilaKOLIKO_OTROK.AsInteger
                                                        + dmDolocila.tblDolocilaKOLIKO_OTROK_1.AsInteger
                                                        + dmDolocila.tblDolocilaKOLIKO_OTROK_2.AsInteger;

    Exit;
  end;

  Year := edStarost_1.EditingValue;

  DolociPopust(Year, P_id);
  if P_id<>0 then begin

    if dmDolocila.tblDolocila.State=dsBrowse then
      dmDolocila.tblDolocila.Edit;

    dmDolocila.tblDolocilaPOPUST_ID.AsInteger := P_ID;

    if dmDolocila.tblDolocilaKOLIKO_OTROK.AsInteger = 0 then
      dmDolocila.tblDolocilaKOLIKO_OTROK.AsInteger := 1;

    dmDolocila.tblDolocilaKOLIKO_OSEB.AsInteger := StOs + dmDolocila.tblDolocilaKOLIKO_OTROK.AsInteger
                                                        + dmDolocila.tblDolocilaKOLIKO_OTROK_1.AsInteger
                                                        + dmDolocila.tblDolocilaKOLIKO_OTROK_2.AsInteger;

    edPopId_1.Enabled := true;

    edNazivPop_1.Text := NazivPopustaVrsta_pog(dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger, dmDolocila.tblDolocilaDOLOCILO_ID.AsInteger,
                                               dmDolocila.tblDolocilaPOGODBA_ID.AsInteger,
                                               dmDolocila.tblDolocilaOBRAT_ID.AsInteger,'P',dmDolocila.tblDolocilaPOPUST_ID.AsInteger, odstotek);
    if edNazivPop_1.Text = '' then
      edPopId_1.SetFocus
    else begin
      dmDolocila.tblDolocilaPOPUST_PROC.AsFloat :=odstotek;
      OdbelajZneskovno_1(odstotek);
     // edOtrok_1.SetFocus;
    end;
  end
  else begin
    if dmDolocila.tblDolocila.State=dsBrowse then
      dmDolocila.tblDolocila.Edit;

    if dmDolocila.tblDolocilaKOLIKO_OTROK.AsInteger = 0 then
      dmDolocila.tblDolocilaKOLIKO_OTROK.AsInteger := 1;

    dmDolocila.tblDolocilaKOLIKO_OSEB.AsInteger := StOs + dmDolocila.tblDolocilaKOLIKO_OTROK.AsInteger
                                                        + dmDolocila.tblDolocilaKOLIKO_OTROK_1.AsInteger
                                                        + dmDolocila.tblDolocilaKOLIKO_OTROK_2.AsInteger;

    edPopId_1.Enabled := true;
  end;
end;

procedure TdlgDolocila.edStarost_2Exit(Sender: TObject);
begin
//  if edStarost_2.Value = 0 then
//    dmDolocila.tblDolocila['STAROST_2'] := null;
end;

procedure TdlgDolocila.edStarost_2PropertiesEditValueChanged(Sender: TObject);
var
  Year, P_id : Integer;
  odstotek : double;
  StOs,C : Integer;
begin
  inherited;

  if (not dlgDolocila.Visible) OR dlgDolocilaInClose OR (dmDolocila.tblDolocila['REZERVACIJA_ID'] = null) then exit;

  StOs := 0;
  try
    Val(editOseb.Text,StOs,C);
  except
  end;

  if (edStarost_2.EditingValue=null) or (edStarost_2.EditingValue<0) then begin
    if dmDolocila.tblDolocila.State=dsBrowse then
      dmDolocila.tblDolocila.Edit;
    dmDolocila.tblDolocila['STAROST_2'] := null;
    dmDolocila.tblDolocila['DATUM_2'] := null;
    dmDolocila.tblDolocilaKOLIKO_OTROK_1.AsInteger := 0;
    edPopId_2.Enabled := false;
    dmDolocila.tblDolocila['POPUST_ID_1']:= null;
    dmDolocila.tblDolocila['POPUST_PROC_1']:= null;
    dmDolocila.tblDolocila['POPUST_ZNES_1']:= null;
    dbPopZnesek1.Visible := false;
    dbPopZnesek1.Enabled := false;
    Label42.Visible := dbPopZnesek1.Visible;
    edNazivPop_2.Text := '';
    dmDolocila.tblDolocilaKOLIKO_OSEB.AsInteger := StOs + dmDolocila.tblDolocilaKOLIKO_OTROK.AsInteger
                                                        + dmDolocila.tblDolocilaKOLIKO_OTROK_1.AsInteger
                                                        + dmDolocila.tblDolocilaKOLIKO_OTROK_2.AsInteger;

    Exit;
  end;

  Year := edStarost_2.EditingValue;

  DolociPopust(Year, P_id);
  if P_id<>0 then begin

    if dmDolocila.tblDolocila.State=dsBrowse then
      dmDolocila.tblDolocila.Edit;

    dmDolocila.tblDolocilaPOPUST_ID_1.AsInteger := P_ID;

    if dmDolocila.tblDolocilaKOLIKO_OTROK_1.AsInteger = 0 then
      dmDolocila.tblDolocilaKOLIKO_OTROK_1.AsInteger := 1;

    dmDolocila.tblDolocilaKOLIKO_OSEB.AsInteger := StOs + dmDolocila.tblDolocilaKOLIKO_OTROK.AsInteger
                                                        + dmDolocila.tblDolocilaKOLIKO_OTROK_1.AsInteger
                                                        + dmDolocila.tblDolocilaKOLIKO_OTROK_2.AsInteger;

    edPopId_2.Enabled := true;

    edNazivPop_2.Text := NazivPopustaVrsta_pog(dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger, dmDolocila.tblDolocilaDOLOCILO_ID.AsInteger,
                                               dmDolocila.tblDolocilaPOGODBA_ID.AsInteger,
                                               dmDolocila.tblDolocilaOBRAT_ID.AsInteger,'P',dmDolocila.tblDolocilaPOPUST_ID_1.AsInteger, odstotek);
    if edNazivPop_2.Text = '' then
      edPopId_2.SetFocus
    else begin
      dmDolocila.tblDolocilaPOPUST_PROC_1.AsFloat :=odstotek;
      OdbelajZneskovno_2(odstotek);
     // edOtrok_2.SetFocus;
    end;
  end
  else begin
    if dmDolocila.tblDolocila.State=dsBrowse then
      dmDolocila.tblDolocila.Edit;

    if dmDolocila.tblDolocilaKOLIKO_OTROK_1.AsInteger = 0 then
      dmDolocila.tblDolocilaKOLIKO_OTROK_1.AsInteger := 1;

    dmDolocila.tblDolocilaKOLIKO_OSEB.AsInteger := StOs + dmDolocila.tblDolocilaKOLIKO_OTROK.AsInteger
                                                        + dmDolocila.tblDolocilaKOLIKO_OTROK_1.AsInteger
                                                        + dmDolocila.tblDolocilaKOLIKO_OTROK_2.AsInteger;

    edPopId_2.Enabled := true;
  end;
end;

procedure TdlgDolocila.edStarost_3Exit(Sender: TObject);
begin
//  if edStarost_3.Value = 0 then
//    dmDolocila.tblDolocila['STAROST_3'] := null;
end;


procedure TdlgDolocila.edStarost_3PropertiesEditValueChanged(Sender: TObject);
var
  Year, P_id : Integer;
  odstotek : double;
  StOs,C : Integer;
begin
  inherited;

  if (not dlgDolocila.Visible) OR dlgDolocilaInClose OR (dmDolocila.tblDolocila['REZERVACIJA_ID'] = null) then exit;

  StOs := 0;
  try
    Val(editOseb.Text,StOs,C);
  except
  end;

  if (edStarost_3.EditingValue=null) or (edStarost_3.EditingValue<0) then begin
    if dmDolocila.tblDolocila.State=dsBrowse then
      dmDolocila.tblDolocila.Edit;
    dmDolocila.tblDolocila['STAROST_3'] := null;
    dmDolocila.tblDolocila['DATUM_3'] := null;
    dmDolocila.tblDolocilaKOLIKO_OTROK_2.AsInteger := 0;
    edPopId_3.Enabled := false;
    dmDolocila.tblDolocila['POPUST_ID_2']:= null;
    dmDolocila.tblDolocila['POPUST_PROC_2']:= null;
    dmDolocila.tblDolocila['POPUST_ZNES_2']:= null;
    dbPopZnesek2.Visible := false;
    dbPopZnesek2.Enabled := false;
    Label43.Visible := dbPopZnesek2.Visible;
    edNazivPop_3.Text := '';
    dmDolocila.tblDolocilaKOLIKO_OSEB.AsInteger := StOs + dmDolocila.tblDolocilaKOLIKO_OTROK.AsInteger
                                                        + dmDolocila.tblDolocilaKOLIKO_OTROK_1.AsInteger
                                                        + dmDolocila.tblDolocilaKOLIKO_OTROK_2.AsInteger;

    Exit;
  end;

  Year := edStarost_3.EditingValue;

  DolociPopust(Year, P_id);
  if P_id<>0 then begin

    if dmDolocila.tblDolocila.State=dsBrowse then
      dmDolocila.tblDolocila.Edit;

    dmDolocila.tblDolocilaPOPUST_ID_2.AsInteger := P_ID;

    if dmDolocila.tblDolocilaKOLIKO_OTROK_2.AsInteger = 0 then
      dmDolocila.tblDolocilaKOLIKO_OTROK_2.AsInteger := 1;

    dmDolocila.tblDolocilaKOLIKO_OSEB.AsInteger := StOs + dmDolocila.tblDolocilaKOLIKO_OTROK.AsInteger
                                                        + dmDolocila.tblDolocilaKOLIKO_OTROK_1.AsInteger
                                                        + dmDolocila.tblDolocilaKOLIKO_OTROK_2.AsInteger;

    edPopId_3.Enabled := true;

    edNazivPop_3.Text := NazivPopustaVrsta_pog(dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger, dmDolocila.tblDolocilaDOLOCILO_ID.AsInteger,
                                               dmDolocila.tblDolocilaPOGODBA_ID.AsInteger,
                                               dmDolocila.tblDolocilaOBRAT_ID.AsInteger,'P',dmDolocila.tblDolocilaPOPUST_ID_2.AsInteger, odstotek);
    if edNazivPop_3.Text = '' then
      edPopId_3.SetFocus
    else begin
      dmDolocila.tblDolocilaPOPUST_PROC_2.AsFloat :=odstotek;
      OdbelajZneskovno_3(odstotek);
     // edOtrok_3.SetFocus;
    end;
  end
  else begin
    if dmDolocila.tblDolocila.State=dsBrowse then
      dmDolocila.tblDolocila.Edit;

    if dmDolocila.tblDolocilaKOLIKO_OTROK_2.AsInteger = 0 then
      dmDolocila.tblDolocilaKOLIKO_OTROK_2.AsInteger := 1;

    dmDolocila.tblDolocilaKOLIKO_OSEB.AsInteger := StOs + dmDolocila.tblDolocilaKOLIKO_OTROK.AsInteger
                                                        + dmDolocila.tblDolocilaKOLIKO_OTROK_1.AsInteger
                                                        + dmDolocila.tblDolocilaKOLIKO_OTROK_2.AsInteger;

    edPopId_3.Enabled := true;
  end;
end;

procedure TdlgDolocila.btnObrokiClick(Sender: TObject);
begin
  if (dmDolocila.tblDolocila.State = dsEdit) OR (JeKopija AND RezObroki_prm) then begin
    if dmDolocila.tblDolocila.State = dsEdit then
      if dmDolocila.tblDolocilaPostaviPost then begin
        //dmDolocila.tblDolocila.Post;
        btnCancel.Enabled := dmDolocila.SprozenPost_Insert or (not dmDolocila.SprozenPost_Modif);//  False;
      end;
    PrikaziVrednostRez;
  end;

  try
    if dlgRezerv_obroki = nil then begin
      dlgRezerv_obroki:=TdlgRezerv_obroki.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('dlgRezerv_obroki');
      Prevedi_formo(18, dlgRezerv_obroki);
    end;

    dlgRezerv_obroki.ShowModal;
  finally
    dlgRezerv_obroki.Free;
    dlgRezerv_obroki:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TdlgDolocila.grdSubGostCalcCellColors(Sender: TObject;
  Field: TField; State: TGridDrawState; Highlight: Boolean; AFont: TFont;
  ABrush: TBrush);
begin
  if SAVA_Tocka_prm then
    if Trim(sqlSubGostCRM.AsString) <> '' then begin
//      if (State <> [gdSelected]) AND (State <> [gdSelected,gdFocused]) then begin
      if ((State <> [gdSelected]) AND (State <> [gdSelected,gdFocused]) AND grdSubGost.Focused) OR (not grdSubGost.Focused) then begin
        AFont.Color := Vcl.Graphics.clGreen;
        AFont.Style := [fsBold];
      end;
    end;

  if KontrolaZZZS_prm then
    if Trim(sqlSubGostZZZS.AsString) = 'DA' then begin
//      if (State <> [gdSelected]) AND (State <> [gdSelected,gdFocused]) then
      if ((State <> [gdSelected]) AND (State <> [gdSelected,gdFocused]) AND grdSubGost.Focused) OR (not grdSubGost.Focused) then begin
        AFont.Color := Vcl.Graphics.clGreen;
      end;
    end;

  if Trim(sqlSubGostPOZOR.AsString) = '2' then begin
    AFont.Color := Vcl.Graphics.clRed;
  end;
end;

procedure TdlgDolocila.SpeedButton5Click(Sender: TObject);
var Nivo : string;
    Stanje : double;
begin
  if SAVA_Tocka_prm AND (dmDolocila.tblDolocilaGOST_ID.AsFloat<>0) AND JeCRM_Gost(dmDolocila.tblDolocilaGOST_ID.AsFloat, Nivo, Stanje) then
    try
      if frmOpombeCRMGost = nil then begin
         frmOpombeCRMGost:=TfrmOpombeCRMGost.create(self);
         Prevedi_formo(11, frmOpombeCRMGost);
      end;

      frmOpombeCRMGost.PrikaziOpombeCRMGosta(dmDolocila.tblDolocilaGOST_ID.AsFloat, 1);
    finally
      frmOpombeCRMGost.Free;
      frmOpombeCRMGost:=Nil;
    end;
end;

procedure TdlgDolocila.DBRadioGroup2Enter(Sender: TObject);
begin
  inherited;
  SaveVrstaProstora := dmDolocila.tblDolocilaVRSTA_PROSTORA.AsInteger;
end;

procedure TdlgDolocila.DBRadioGroup2Exit(Sender: TObject);
var
  tekst : string;
begin
  inherited;

  if SaveVrstaProstora = dmDolocila.tblDolocilaVRSTA_PROSTORA.AsInteger then Exit;

  if dmDolocila.tblDolocila.State=dsInsert then begin
    if dmDolocila.tblDolocilaVRSTA_PROSTORA.AsInteger = 0 then
      dmDolocila.tblDolocilaTIP_PROSTORA.AsInteger := 0
    else
      dmDolocila.tblDolocilaTIP_PROSTORA.AsInteger := DefTipProstorEvent_prm;
  end
  else begin
    if dmDolocila.tblDolocilaVRSTA_PROSTORA.AsInteger = 0 then
      tekst := 'Spremenim vrsto prostora na soba?'
    else
      tekst := 'Spremenim vrsto prostora na posebni prostor?';

    if MessageDlg(PrevedenTekst(tekst), mtWarning, [mbYes, mbNo], 0) = mrYes then begin
      if dmDolocila.tblDolocilaVRSTA_PROSTORA.AsInteger = 0 then
        dmDolocila.tblDolocilaTIP_PROSTORA.AsInteger := 0
      else
        dmDolocila.tblDolocilaTIP_PROSTORA.AsInteger := DefTipProstorEvent_prm;
    end
    else begin
      if dmDolocila.tblDolocilaVRSTA_PROSTORA.AsInteger = 0 then
        dmDolocila.tblDolocilaVRSTA_PROSTORA.AsInteger := 1
      else
        dmDolocila.tblDolocilaVRSTA_PROSTORA.AsInteger := 0;
      DBRadioGroup2.SetFocus;
    end;
  end;

  SaveVrstaProstora := dmDolocila.tblDolocilaVRSTA_PROSTORA.AsInteger;
end;

// Igor 23.05.2013 >>
procedure TdlgDolocila.edOpcijaChange(Sender: TObject);
begin
  if (dmDolocila.tblDolocila.State in [dsInsert,dsEdit]) AND
     (edOpcija.Text = '  .  .    ') then
    dmDolocila.tblDolocila['DAT_OPCIJA'] := null;
end;

procedure TdlgDolocila.edOpcijaExit(Sender: TObject);
begin
  if (dmDolocila.tblDolocila.State in [dsInsert,dsEdit]) AND
     (dmDolocila.tblDolocila['DAT_OPCIJA'] <> null) then
    if (dmDolocila.tblDolocilaDAT_OPCIJA.AsDateTime>Date+730) OR
       (dmDolocila.tblDolocilaDAT_OPCIJA.AsDateTime<=Date) then
      if MessageDlg(PrevedenTekst('JE LETNICA PRAVILNA ???'), mtWarning, [mbYes, mbNo], 0) <> mrYes then
        if edOpcija.CanFocus then
           edOpcija.setfocus;
end;

procedure TdlgDolocila.cbStatGostExit(Sender: TObject);
begin
  inherited;
  if (ModalResult=mrCancel) OR (ActiveControl=btnCancel) OR edOseba.visible OR pnlTel.Visible then
    Exit;

//  if (ModalResult=mrCancel) OR (ActiveControl=cbObrat) OR ((ActiveControl.Owner<>nil) AND (ActiveControl.Owner.Name='edObdobjeOd')) then
//    Exit;

  if (ActiveControl=cbObrat) OR (ActiveControl=edObdobjeOd) then begin

    if not cpStatNivoji.Collapsed then begin

      if edTipGosta.CanFocus then
        edTipGosta.SetFocus;

    end
    else if edTipProstora.CanFocus then
        edTipProstora.SetFocus
    else if edSteviloSob.CanFocus then
      edSteviloSob.SetFocus;

  end;

end;

procedure TdlgDolocila.cbStatusChange(Sender: TObject);
var
  Z : integer;
begin
  with dmDolocila,cbStatus do
    begin
      if tblDolocila.State=dsBrowse then
        tblDolocila.Edit;

      Z := Pos('Z',CrkeStatusa);
      if Z=0 then Z := 1;
      if ItemIndex = Z-1 then
        ItemIndex := 0;

      tblDolocila['STATUS_D'] := CrkeStatusa[ItemIndex+1];
      dmGlaveRezervacij.TekociStatus := tblDolocila['STATUS_D'];
    end;
end;

procedure TdlgDolocila.cbStatusExit(Sender: TObject);
var
  Tekst : string;
  I : integer;
begin
  with dmDolocila,cbStatus do
    if (tblDolocila.State <> dsInsert) AND (tblDolocila['STATUS_D'] <> FStatRez) then begin

      if Prevedi_prm then
        Tekst := 'Potvrdi promjenu statusa rezervacije'
      else
        Tekst := 'Potrdi spremembo statusa rezervacije';

      if MessageDlg(PrevedenTekst(Tekst),mtConfirmation, [mbYes, mbNo], 0) <> mrYes then begin
        tblDolocila['STATUS_D'] := FStatRez;
        dmGlaveRezervacij.TekociStatus := tblDolocila['STATUS_D'];
        I := Pos(tblDolocila['STATUS_D'],CrkeStatusa);
        if I=0 then I := 1;
        ItemIndex := I-1;
      end;
    end;


  with dmDolocila do
    begin
      if tblDolocila['DAT_OPCIJA']=Null then begin
        if tblDolocila.State=dsBrowse then
          tblDolocila.Edit;

        if not dmGlaveRezervacij.RezervacijaPotrjena then
          tblDolocila['DAT_OPCIJA'] := dmGlaveRezervacij.tblGlaveRezervacij['DAT_REZERVACIJA']+DefOpcija_prm;
      end
      else if dmGlaveRezervacij.RezervacijaPotrjena  then begin
        if tblDolocila.State=dsBrowse then
          tblDolocila.Edit;
        tblDolocila['DAT_OPCIJA'] := Null;
      end;
    end;

end;

procedure TdlgDolocila.dbEmailExit(Sender: TObject);
var
  ok : boolean;
begin
  if (ActiveControl=btnCancel) OR (dmDolocila.tblDolocilaEMAIL.AsString='') then Exit;

  dmDolocila.tblDolocilaEMAIL.AsString := dmGosti.PocistiEmail(dmDolocila.tblDolocilaEMAIL.AsString, ok);
  if not ok then begin
    if dbEmail.CanFocus then
       dbEmail.setfocus;
    dbEmail.SelectAll;
  end
  else Begin
  if edTipGosta.CanFocus then
     edTipGosta.SetFocus;
  End;

end;

procedure TdlgDolocila.DBGridStoritveDblClick(Sender: TObject);
begin
  inherited;
  if sqlStoritveRezerv.bof and sqlStoritveRezerv.Eof then
     btnNovaStoritev.Click
  else
    SpreminjanjeStoritve_old;
end;

procedure TdlgDolocila.OsveziInPreracunajPopuste(ID : integer);
var
  Params : array[0..1] of Variant;
  CenaBiv, AgPop : Double;
  OK : boolean;

  function PreracunajPopust(Znesek : double) : double;
  begin
    if CenaBiv<>0 then
      Result := 100 - (Znesek * 100 / CenaBiv)
    else
      Result := 0;
  end;

begin
  case ID of
    0 : OK := (dmDolocila.tblDolocilaPOPUST_ZNES.AsFloat <> 0) OR
              (dmDolocila.tblDolocilaPOPUST_ZNES_1.AsFloat <> 0) OR
              (dmDolocila.tblDolocilaPOPUST_ZNES_2.AsFloat <> 0);
    1 : OK := dmDolocila.tblDolocilaPOPUST_ZNES.AsFloat <> 0;
    2 : OK := dmDolocila.tblDolocilaPOPUST_ZNES_1.AsFloat <> 0;
    3 : OK := dmDolocila.tblDolocilaPOPUST_ZNES_2.AsFloat <> 0;
  end;

  if OK then begin
    Params[0] := dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger;
    Params[1] := dmDolocila.tblDolocilaDOLOCILO_ID.AsInteger;
    dmSQL.QueryPrm('select VRSTA_STORITVE, STORITEV_ID, POGODBA_ID, CENIK_AI, CENA, VALUTA_ID, AG_POPUST_ODS '+
                    ' from REZERV_STORITVE '+
                    'where VRSTA_STORITVE=3 '+
                     ' and REZERVACIJA_ID=:R_id and DOLOCILO_ID=:D_id', 'dbRecepc', Params);
    if not dmSQL.Prazno then begin
      AgPop := dmSQL.SQL.FieldByName('AG_POPUST_ODS').AsFloat;
      CenaBiv := CenaCelegaBivanjaNaDan(dmSQL.SQL.FieldByName('CENIK_AI').AsInteger,dmSQL.SQL.FieldByName('VALUTA_ID').AsInteger,
                                        dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime, dmDolocila.tblDolocilaDATUM_KON.AsDateTime);
      if AgPop<>0 then
        CenaBiv := CenaBiv * (100-AgPop) / 100;
    end
    else
      CenaBiv := 0;

    if dmDolocila.tblDolocila.State=dsBrowse then
      dmDolocila.tblDolocila.Edit;

    case ID of
      0 : begin
            if dmDolocila.tblDolocilaPOPUST_ZNES.AsFloat <> 0 then begin
              dmDolocila.tblDolocilaPOPUST_PROC.AsFloat := PreracunajPopust(dmDolocila.tblDolocilaPOPUST_ZNES.AsFloat);
            end;

            if dmDolocila.tblDolocilaPOPUST_ZNES_1.AsFloat <> 0 then begin
              dmDolocila.tblDolocilaPOPUST_PROC_1.AsFloat := PreracunajPopust(dmDolocila.tblDolocilaPOPUST_ZNES_1.AsFloat);
            end;

            if dmDolocila.tblDolocilaPOPUST_ZNES_2.AsFloat <> 0 then begin
              dmDolocila.tblDolocilaPOPUST_PROC_2.AsFloat := PreracunajPopust(dmDolocila.tblDolocilaPOPUST_ZNES_2.AsFloat);
            end;
          end;

      1 : begin
            dmDolocila.tblDolocilaPOPUST_PROC.AsFloat := PreracunajPopust(dmDolocila.tblDolocilaPOPUST_ZNES.AsFloat);
          end;
      2 : begin
            dmDolocila.tblDolocilaPOPUST_PROC_1.AsFloat := PreracunajPopust(dmDolocila.tblDolocilaPOPUST_ZNES_1.AsFloat);
          end;
      3 : begin
            dmDolocila.tblDolocilaPOPUST_PROC_2.AsFloat := PreracunajPopust(dmDolocila.tblDolocilaPOPUST_ZNES_2.AsFloat);
          end;
    end;
  end
  else begin
    if dmDolocila.tblDolocila.State=dsBrowse then
      dmDolocila.tblDolocila.Edit;
    case ID of
      1 : dmDolocila.tblDolocilaPOPUST_PROC.AsFloat := 0;
      2 : dmDolocila.tblDolocilaPOPUST_PROC_1.AsFloat := 0;
      3 : dmDolocila.tblDolocilaPOPUST_PROC_2.AsFloat := 0;
    end;
  end;
end;

procedure TdlgDolocila.dbPopZnesekExit(Sender: TObject);
begin
  OsveziInPreracunajPopuste(1);
end;

procedure TdlgDolocila.dbPopZnesek1Exit(Sender: TObject);
begin
  OsveziInPreracunajPopuste(2);
end;

procedure TdlgDolocila.dbPopZnesek2Exit(Sender: TObject);
begin
  OsveziInPreracunajPopuste(3);
end;

procedure TdlgDolocila.grdSubGostDblClick(Sender: TObject);
begin
  inherited;
  NapolniGostaDolocilo;
end;

procedure TdlgDolocila.MemoGis2Change(Sender: TObject);
begin
  inherited;
  if dmDolocila.tblDolocila.State=dsBrowse then
    dmDolocila.tblDolocila.Edit;
end;

procedure TdlgDolocila.MemoHis2Change(Sender: TObject);
begin
  inherited;
  if dmDolocila.tblDolocila.State=dsBrowse then
    dmDolocila.tblDolocila.Edit;
  end;

procedure TdlgDolocila.MemoHis2Enter(Sender: TObject);
begin
  inherited;
  MemoHis2.Modified := false;
end;

procedure TdlgDolocila.MemoHis2Exit(Sender: TObject);
begin
  inherited;
  if ((Recepcija_prm='PALACE') OR KopiOpombeRec_G_prm) and MemoHis2.Modified then
    MemoGis2.Lines := MemoHis2.Lines;

  if KopiOpombeRec_Z_prm and MemoHis2.Modified then
    MemoZis2.Lines := MemoHis2.Lines;
end;

procedure TdlgDolocila.MemoZis2Change(Sender: TObject);
begin
  inherited;
  if dmDolocila.tblDolocila.State=dsBrowse then
    dmDolocila.tblDolocila.Edit;
end;

procedure TdlgDolocila.rgSpol_oldExit(Sender: TObject);
begin
  inherited;
//  if not pnlTel.Visible then
//     edTipGosta.SetFocus;
end;

procedure TdlgDolocila.sqlRS_dnevniCalcFields(DataSet: TDataSet);
begin
//  sqlRS_dnevniCENIK.AsString := NazivCenika(sqlRS_dnevniPOGODBA_ID.AsInteger);
  sqlRS_dnevniDatumOd.AsDateTime := sqlRS_dnevniDatum.AsDateTime;
  sqlRS_dnevniDatumDo.AsDateTime := sqlRS_dnevniDatum.AsDateTime + 1;
end;

procedure TdlgDolocila.sqlRS_dodatnoCalcFields(DataSet: TDataSet);
begin
  sqlRS_dodatnoVREDNOST.AsFloat := sqlRS_dodatnoKOLICINA.AsFloat * sqlRS_dodatnoCENA.AsFloat;
end;

procedure TdlgDolocila.sqlRS_dodatnoNewRecord(DataSet: TDataSet);

  function NewPozicija : integer;
  begin
    Result := 1;
    try
      dmSQL.Query('SELECT max(POZICIJA_ID) ID ' +
                    'FROM REZERV_STORITVE_DODATNO '+
                   'WHERE REZERVACIJA_ID = '+IntToStr(dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger) +
                    ' and DOLOCILO_ID = '+IntToStr(dmDolocila.tblDolocilaDOLOCILO_ID.AsInteger),'dbRecepc');

      if not dmSQL.Prazno then
        Result := dmSQL.SQL.FieldByName('ID').AsInteger + 1;

    except
    end;
  end;

begin
  inherited;
  sqlRS_dodatnoREZERVACIJA_ID.AsInteger := dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger;
  sqlRS_dodatnoDOLOCILO_ID.AsInteger := dmDolocila.tblDolocilaDOLOCILO_ID.AsInteger;
  sqlRS_dodatnoPOZICIJA_ID.AsInteger := NewPozicija;
  sqlRS_dodatnoKOLICINA.AsFloat := 1;
  sqlRS_dodatnoCENA.AsFloat := 0;
end;

procedure TdlgDolocila.SpreminjanjeStoritve(Profil_ID, Vrsta,Sifra,Pogodba,Cenik_ai,Kolicina : integer; Cena,Popust : double; naziv : string;
                                            Valuta,Oblika,NacObrStor,Placnik,Obrat : integer;
                                            Obroki : string;
                                            SM_Z,SM_K,SM_V, Kol_Z,Kol_K,Kol_V : integer);
var
  Kat : Integer;
  CenaDnevna,Cenik_Cena,SaveCena : double;
  CenaStor_str,Popust_str,Fiksna_cena : string;
  Tekst : string;
  Save_VS,Save_ID : integer;
  DatOd, DatDo, DatumPak, D1,D2 : TDateTime;
  OK : boolean;

  function SamoSpremembaObrokov : boolean;
  begin
    Result := false;

    Result :=  DnevneCene_prm and (Vrsta=bivanje) and
               (cdsRS_prikazVRSTA_STORITVE.AsInteger = Vrsta) and
               (cdsRS_prikazSTORITEV_ID.AsInteger = Sifra) and
               (cdsRS_prikazPOGODBA_ID.AsInteger = Pogodba) and
               (cdsRS_prikazCENIK_AI.AsInteger = Cenik_ai) and
               (cdsRS_prikazCENA.AsFloat = Cena) and
               (cdsRS_prikazAG_POPUST_ODS.AsFloat = Popust);
  end;

begin
  if not ZapriDolocilo then Exit;

  VseOk := true;
  Save_VS := Vrsta;
  Save_ID := Sifra;
  SaveCena := Cena;

  Kat := KategorijaTipaProstora(0,0,dmDolocila.tblDolocilaTIP_PROSTORA.AsInteger);

  if (Vrsta=3) then begin
    if cbPoDnevih.Checked then begin
      DatOd := cdsRS_prikazDATUM.AsDateTime;
      DatDo := cdsRS_prikazDATUM.AsDateTime+1;
    end
    else begin
      DatOd := cdsRS_prikazDatumOd.AsDateTime;
      DatDo := cdsRS_prikazDatumDo.AsDateTime;
    end;
  end
  else if (Vrsta=5) AND (cdsRS_prikazOBLIKA_STORITVE.AsInteger=0) then begin
    DatOd := cdsRS_prikazDatumOd.AsDateTime;
    DatDo := cdsRS_prikazDatumOd.AsDateTime;
  end
  else if (Vrsta=5) AND (cdsRS_prikazOBLIKA_STORITVE.AsInteger=1) then begin
    DatOd := cdsRS_prikazDatumOd.AsDateTime;
    DatDo := cdsRS_prikazDatumDo.AsDateTime;
  end;


  if frmHitraStoritev.IzbiraStoritve(0, Kat, Vrsta,'',
                                     Sifra,Pogodba,Cenik_ai,Valuta,Oblika,Kolicina,
                                     Cena,Popust, NacObrStor,Placnik, Obrat,
                                     DatOd, DatDo, Obroki, SM_Z,SM_K,SM_V, Kol_Z,Kol_K,Kol_V) then
    with dmStoritveRezervacije,dmDolocila do begin

      if ( (Vrsta >= 5) AND
           ( (Save_ID <> Sifra) OR
             ((Save_ID = Sifra) AND (cdsRS_prikazOBLIKA_STORITVE.AsInteger<>Oblika)) ) AND
          StoritevJeZeIzbrana(tblDolocilaREZERVACIJA_ID.AsInteger,
                              tblDolocilaDOLOCILO_ID.AsInteger,
                              Vrsta,Sifra, Oblika, DatOd, DatDo, Cena) )
         OR
         ( (Vrsta >= 5) AND
           ( (Save_ID = Sifra) AND (Oblika=0) AND (cdsRS_prikazDatumOd.AsDateTime<>DatOd) ) AND
          StoritevJeZeIzbrana(tblDolocilaREZERVACIJA_ID.AsInteger,
                              tblDolocilaDOLOCILO_ID.AsInteger,
                              Vrsta,Sifra, Oblika, DatOd, DatDo, Cena) )
         OR
         ( (Vrsta >= 5) AND
           ( (Save_ID = Sifra) AND (Oblika=1) AND (cdsRS_prikazDatumOd.AsDateTime>DatOd) ) AND
          StoritevJeZeIzbrana(tblDolocilaREZERVACIJA_ID.AsInteger,
                              tblDolocilaDOLOCILO_ID.AsInteger,
                              Vrsta,Sifra, Oblika, DatOd, cdsRS_prikazDatumOd.AsDateTime, Cena) )
         OR
         ( (Vrsta >= 5) AND
           ( (Save_ID = Sifra) AND (Oblika=1) AND (cdsRS_prikazDatumDo.AsDateTime>DatDo) ) AND
          StoritevJeZeIzbrana(tblDolocilaREZERVACIJA_ID.AsInteger,
                              tblDolocilaDOLOCILO_ID.AsInteger,
                              Vrsta,Sifra, Oblika, cdsRS_prikazDatumDo.AsDateTime, DatDo, Cena) )   then begin


//      if (Vrsta >= 5) AND
//         ((Save_ID <> Sifra) OR
//          ((Save_ID = Sifra) AND (cdsRS_prikazOBLIKA_STORITVE.AsInteger<>Oblika)) OR
//          ((Save_ID = Sifra) AND (Oblika=0) AND (cdsRS_prikazDatumOd.AsDateTime<>DatOd)) OR
//          ((Save_ID = Sifra) AND (Oblika=1) AND (cdsRS_prikazDatumOd.AsDateTime>DatOd)) OR
//          ((Save_ID = Sifra) AND (Oblika=1) AND (cdsRS_prikazDatumDo.AsDateTime<DatDo)) ) AND
//         StoritevJeZeIzbrana(tblDolocilaREZERVACIJA_ID.AsInteger,
//                             tblDolocilaDOLOCILO_ID.AsInteger,
//                             Vrsta,Sifra, Oblika, DatOd, DatDo, Cena) then begin


        if Prevedi_prm then
          SplosnaNapaka('Usluga veè je odabrana !')
        else
          SplosnaNapaka('Ta storitev je že izbrana !')
      end

      else begin
//        if (Vrsta=bivanje) AND (Save_VS<>Vrsta) AND BivanjeZeIzbrano(tblDolocilaREZERVACIJA_ID.AsInteger,
//                                                                     tblDolocilaDOLOCILO_ID.AsInteger) then begin
//
//          if MessageDlg(PrevedenTekst('Osnovna storitev (bivanje) je že podana! Prekinitev ?'),mtConfirmation, [mbYes, mbNo], 0) <> mrNo then
//            Exit;
//
//        end;

        if SamoSpremembaObrokov then begin
          sqlUpdateRS_samo_kuh.Close;
          sqlUpdateRS_samo_kuh.ParamByName('Rez_Id').AsInteger := dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger;
          sqlUpdateRS_samo_kuh.ParamByName('Dol_Id').AsInteger := dmDolocila.tblDolocilaDOLOCILO_ID.AsInteger;

          sqlUpdateRS_samo_kuh.ParamByName('DatOd').AsDateTime := DatOd;
          sqlUpdateRS_samo_kuh.ParamByName('DatDo').AsDateTime := DatDo-1;

          sqlUpdateRS_samo_kuh.ParamByName('Obroki').AsString := Obroki;
          sqlUpdateRS_samo_kuh.ParamByName('SM_Z').AsInteger := SM_Z;
          sqlUpdateRS_samo_kuh.ParamByName('SM_K').AsInteger := SM_K;
          sqlUpdateRS_samo_kuh.ParamByName('SM_V').AsInteger := SM_V;

          sqlUpdateRS_samo_kuh.ParamByName('Kolicina').AsInteger := Kolicina;
          sqlUpdateRS_samo_kuh.ParamByName('Kol_Z').AsInteger := Kol_Z;
          sqlUpdateRS_samo_kuh.ParamByName('Kol_K').AsInteger := Kol_K;
          sqlUpdateRS_samo_kuh.ParamByName('Kol_V').AsInteger := Kol_V;

          sqlUpdateRS_samo_kuh.ExecSQL;

          dmKronologija.VpisiKronologijo(tblDolocilaOBRAT_ID.AsInteger,AppGlob.Uporabnik,Now,
                       'SPREMEMBA OBROKOV STORITVE REZ. - REZ:'+
                       IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger)+'/'+
                       IntToStr(tblDolocilaDOLOCILO_ID.AsInteger)+
                       ' - S:'  + IntToStr(Vrsta)+'/'+
                                  IntToStr(Sifra) +'/'+
                                  IntToStr(Pogodba) +' '+
                                  NazivStoritve(Vrsta,Sifra) +
                       ' ( '+Trim(FormatFloat('',Kolicina))+' x '+Trim(FormatFloat('##,###,##0.00', Cena))+' ) ' +
                       FormatDateTime('dd.mm.yyyy',Int(DatOd))+' - '+FormatDateTime('dd.mm.yyyy',Int(DatDo)));

        end


        else if DnevneCene_prm AND (Vrsta=bivanje) AND
           ((DatOd <> dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime) OR (DatDo <> dmDolocila.tblDolocilaDATUM_KON.AsDateTime)) then begin

          sqlUpdateRS_Dnevni.Close;
          sqlUpdateRS_Dnevni.ParamByName('Rez_Id').AsInteger := dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger;
          sqlUpdateRS_Dnevni.ParamByName('Dol_Id').AsInteger := dmDolocila.tblDolocilaDOLOCILO_ID.AsInteger;

          sqlUpdateRS_Dnevni.ParamByName('DatOd').AsDateTime := DatOd;
          sqlUpdateRS_Dnevni.ParamByName('DatDo').AsDateTime := DatDo-1;

//          DatumPak := cdsRS_prikazDATUM.AsDateTime;
//          repeat
//            cdsRS_prikaz.Prior;
//            if (cdsRS_prikazSTORITEV_ID.AsInteger = Sifra) then
//              DatumPak := cdsRS_prikazDATUM.AsDateTime;
//          until (cdsRS_prikazSTORITEV_ID.AsInteger <> Sifra) OR (cdsRS_prikaz.Bof);
//          sqlUpdateRS_Dnevni.ParamByName('DatPak').AsDateTime := DatumPak;
//          sqlUpdateRS_Dnevni.ParamByName('DatPak').AsDateTime := dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime;

          sqlUpdateRS_Dnevni.ParamByName('TP_Id').AsInteger := dmDolocila.tblDolocilaTIP_PROSTORA.AsInteger;

          sqlUpdateRS_Dnevni.ParamByName('ObrId').AsInteger := dmDolocila.tblDolocilaOBRAT_ID.AsInteger;
          sqlUpdateRS_Dnevni.ParamByName('PogId').AsInteger := Pogodba;
          sqlUpdateRS_Dnevni.ParamByName('VS').AsInteger := Vrsta;
          sqlUpdateRS_Dnevni.ParamByName('Sid').AsInteger := Sifra;
          sqlUpdateRS_Dnevni.ParamByName('ValId').AsInteger := Valuta;

          sqlUpdateRS_Dnevni.ParamByName('PopAg_ods').AsFloat := Popust;

          sqlUpdateRS_Dnevni.ParamByName('Obroki').AsString := Obroki;
          sqlUpdateRS_Dnevni.ParamByName('SM_Z').AsInteger := SM_Z;
          sqlUpdateRS_Dnevni.ParamByName('SM_K').AsInteger := SM_K;
          sqlUpdateRS_Dnevni.ParamByName('SM_V').AsInteger := SM_V;

          sqlUpdateRS_Dnevni.ParamByName('Kol_Z').AsInteger := Kol_Z;
          sqlUpdateRS_Dnevni.ParamByName('Kol_K').AsInteger := Kol_K;
          sqlUpdateRS_Dnevni.ParamByName('Kol_V').AsInteger := Kol_V;

          sqlUpdateRS_Dnevni.ExecSQL;

          dmKronologija.VpisiKronologijo(tblDolocilaOBRAT_ID.AsInteger,AppGlob.Uporabnik,Now,
                       'SPREMEMBA STORITVE REZ. - REZ:'+
                       IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger)+'/'+
                       IntToStr(tblDolocilaDOLOCILO_ID.AsInteger)+
                       ' - S:'  + IntToStr(Vrsta)+'/'+
                                  IntToStr(Sifra) +'/'+
                                  IntToStr(Pogodba) +' '+
                                  NazivStoritve(Vrsta,Sifra) +
                       ' ( '+Trim(FormatFloat('',Kolicina))+' x '+Trim(FormatFloat('##,###,##0.00', Cena))+' ) ' +
                       FormatDateTime('dd.mm.yyyy',Int(DatOd))+' - '+FormatDateTime('dd.mm.yyyy',Int(DatDo)));

        end
        else begin
          if Vrsta=bivanje then begin  // bivanje pobriše vse zapise
            dmSQL.Exec('DELETE FROM REZERV_STORITVE '#13+
                       'WHERE REZERVACIJA_ID='+IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger)+
                       ' AND DOLOCILO_ID='+IntToStr(tblDolocilaDOLOCILO_ID.AsInteger)+
                       ' AND VRSTA_STORITVE='+IntToStr(Save_VS), 'dbRecepc');
            dmSQL.Exec('DELETE FROM REZERV_STORITVE_DNEVNI '#13+
                       'WHERE REZERVACIJA_ID='+IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger)+
                       ' AND DOLOCILO_ID='+IntToStr(tblDolocilaDOLOCILO_ID.AsInteger)+
                       ' AND VRSTA_STORITVE='+IntToStr(Save_VS), 'dbRecepc');
          end
          else begin
            str(SaveCena:15:5,CenaStor_str);

            dmSQL.Exec('DELETE FROM REZERV_STORITVE '#13+
                       'WHERE REZERVACIJA_ID='+IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger)+
                       ' AND DOLOCILO_ID='+IntToStr(tblDolocilaDOLOCILO_ID.AsInteger)+
                       ' AND VRSTA_STORITVE='+IntToStr(Save_VS)+
                       ' AND STORITEV_ID='+IntToStr(Save_ID)+
                       ' and OBLIKA_STORITVE='+IntToStr(cdsRS_prikazOBLIKA_STORITVE.AsInteger)+
                       ' and CENA = '+CenaStor_str,'dbRecepc');

            if Save_VS = Dajatve then
              dmSQL.Exec('DELETE FROM REZERV_STORITVE_DNEVNI '#13+
                         'WHERE REZERVACIJA_ID='+IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger)+
                         ' AND DOLOCILO_ID='+IntToStr(tblDolocilaDOLOCILO_ID.AsInteger)+
                         ' AND VRSTA_STORITVE='+IntToStr(Save_VS)+
                         ' AND STORITEV_ID='+IntToStr(Save_ID)+
                         ' and OBLIKA_STORITVE='+IntToStr(cdsRS_prikazOBLIKA_STORITVE.AsInteger)+
                         ' and CENA = '+CenaStor_str,'dbRecepc')
            else
              dmSQL.Exec('DELETE FROM REZERV_STORITVE_DNEVNI '#13+
                         'WHERE REZERVACIJA_ID='+IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger)+
                         ' AND DOLOCILO_ID='+IntToStr(tblDolocilaDOLOCILO_ID.AsInteger)+
                         ' AND VRSTA_STORITVE='+IntToStr(Save_VS)+
                         ' AND STORITEV_ID='+IntToStr(Save_ID)+
                         ' and OBLIKA_STORITVE='+IntToStr(cdsRS_prikazOBLIKA_STORITVE.AsInteger)+
                         ' and ((OBLIKA_STORITVE=0 and DATUM='+FormatSQLDateTime(cdsRS_prikazDatumOd.AsDateTime)+')'+
                               ' or '+
                                '(OBLIKA_STORITVE=1 and DATUM>='+FormatSQLDateTime(cdsRS_prikazDatumOd.AsDateTime)+' and DATUM<'+FormatSQLDateTime(cdsRS_prikazDatumDo.AsDateTime)+')) '+
                         ' and CENA = '+CenaStor_str,'dbRecepc');
          end;

          PoazurirajCancel;

          if Popust<>0 then
            Fiksna_cena := 'D'
          else
            Fiksna_cena := 'N';

          if (Vrsta>=5) AND (Oblika=0) AND (DatOd <> dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime) then begin
            D1 := DatOd;
            D2 := DatOd;
          end
          else if (Vrsta=5) AND (Oblika=1) then begin
            D1 := DatOd;
            D2 := DatDo;
          end
          else begin
            D1 := dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime;
            D2 := dmDolocila.tblDolocilaDATUM_KON.AsDateTime;
          end;


          OK := ZapisiRezerv_storitve_DnevneCene(dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger,
                                                 dmDolocila.tblDolocilaDOLOCILO_ID.AsInteger,
                                                 dmDolocila.tblDolocilaOBRAT_ID.AsInteger,
                                                 D1, D2,
                                                 dmDolocila.tblDolocilaKOLIKO_OSEB.AsInteger,
                                                 dmDolocila.tblDolocilaTIP_PROSTORA.AsInteger,
                                                 Pogodba,Vrsta,Sifra,Cenik_ai,Valuta,Cena,Popust,
                                                 Oblika,Kolicina,NacObrStor,Placnik, Obrat,Fiksna_cena,
                                                 Obroki, SM_Z,SM_K,SM_V, Kol_Z,Kol_K,Kol_V);
          if DnevneCene_prm AND (Vrsta=3) then begin

            CenaDnevna := Cena;
            try
              dmSQL.Query('select VR/CNT as CENA '+
                          'from ( '+
                           ' select sum(CENA) VR, count(1) CNT '+
                           ' from REZERV_STORITVE_DNEVNI '+
                           ' where REZERVACIJA_ID = '+IntToStr(dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger) +
                             ' and DOLOCILO_ID = '+IntToStr(dmDolocila.tblDolocilaDOLOCILO_ID.AsInteger) +
                             ' and VRSTA_STORITVE=3 ) c ','dbRecepc');
              if not dmSQL.Prazno then begin
                CenaDnevna := dmSQL.SQL.FieldByName('CENA').AsFloat;
              end;

              dmSQL.Query('select coalesce(KOLICINA,1) Dni_Paket '+
                           ' from CENIK_SEST '+
                          ' where CENIK_AI = '+IntToStr(Cenik_ai) +
                            ' and VRSTA_STORITVE = 1','dbRecepc');
              CenaDnevna := CenaDnevna * dmSQL.SQL.FieldByName('Dni_Paket').AsFloat;

              Cenik_Cena := CenaStoritve(Cenik_ai,Valuta);
              if Cenik_Cena<>0 then
                Cena := Cenik_Cena;

              if (Cena <> CenaDnevna) AND (Cena <> 0) then begin
                Popust := 100 - (CenaDnevna * 100 / Cena);
                Cena := CenaDnevna;
              end;

            except
            end;
          end
          else
            OK := true;


          str(Cena:15:5,CenaStor_str);
          str(Popust:15:5,Popust_str);
          if Popust<>0 then
            Fiksna_cena := 'D'
          else
            Fiksna_cena := 'N';

          if OK then begin
            dmSQL.Exec('INSERT INTO REZERV_STORITVE '+
                              '( REZERVACIJA_ID, DOLOCILO_ID, VRSTA_STORITVE, STORITEV_ID, '+
                                'POGODBA_ID, VALUTA_ID, AG_POPUST_ODS, OBRAT_ID, '+
                                'CENA, CENIK_AI, OBLIKA_STORITVE, KOLICINA, NAC_OBR_STORITEV, FIKSNA_CENA, PLACNIK ) '+
                       'VALUES ('+IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger)+','+
                                  IntToStr(tblDolocilaDOLOCILO_ID.AsInteger)+','+
                                  IntToStr(Vrsta)+','+
                                  IntToStr(Sifra)+','+
                                  IntToStr(Pogodba)+','+
                                  IntToStr(Valuta)+','+
                                  Popust_str+','+
                                  IntToStr(Obrat)+','+
                                  CenaStor_str+','+
                                  IntToStr(Cenik_ai)+','+
                                  IntToStr(Oblika)+','+
                                  IntToStr(Kolicina)+','+
                                  IntToStr(NacObrStor)+','+
                                  ''''+Fiksna_cena+''''+','+
                                  IntToStr(Placnik)+')', 'DBRECEPC');


            dmKronologija.VpisiKronologijo(tblDolocilaOBRAT_ID.AsInteger,AppGlob.Uporabnik,Now,
                         'SPREMEMBA STORITVE REZ. - REZ:'+
                         IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger)+'/'+
                         IntToStr(tblDolocilaDOLOCILO_ID.AsInteger)+
                         ' - S:'  + IntToStr(Vrsta)+'/'+
                                    IntToStr(Sifra) +'/'+
                                    IntToStr(Pogodba) +' '+
                                    NazivStoritve(Vrsta,Sifra) +
                         ' ( '+Trim(FormatFloat('',Kolicina))+' x '+Trim(FormatFloat('##,###,##0.00', Cena))+' )');
          end;
        end;


        PoazurirajGumbeStoritev;
        if not cdsRS_prikaz.Locate('VRSTA_STORITVE;STORITEV_ID;DATUM', VarArrayOf([Vrsta,Sifra,DatOd]),[]) then
          cdsRS_prikaz.Locate('VRSTA_STORITVE;STORITEV_ID', VarArrayOf([Vrsta,Sifra]),[]);

        if ObrokiIzVsehStoritev_prm then
          PostaviObrokeInFlambe(Cenik_ai)
        else if (Vrsta=bivanje) AND (Cenik_ai<>0) AND
                ((DatOd = dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime) OR (DatDo = dmDolocila.tblDolocilaDATUM_KON.AsDateTime)) then
          PostaviObrokeInFlambe(Cenik_ai);


        if (Vrsta=bivanje) AND (Cenik_ai<>0) then
          PrevetiInPostaviCenik_TG_TP_PK(Cenik_ai);

        if (Vrsta=bivanje) then
          OsveziInPreracunajPopuste(0);

        if (Vrsta=bivanje) then
          LoadOpombe;

        if (Vrsta=bivanje) then
          SprozenModif_storitev := true;
      end;

      PrikaziVrednostRez;
    end;

  if VseOk and cxGrid1.CanFocus then
    cxGrid1.SetFocus;
end;

procedure TdlgDolocila.BrisanjeStoritve(Profil_ID, VS, S_ID, Pog_ID, C_AI, Kol, Oblika : integer; DatOd,DatDo : TDateTime; Cena : double; naziv : string);
var
  Tekst, CenaStor_str : string;
begin
  if not btnBrisanjeStoritve.Enabled then Exit;
  with dmDolocila,dmStoritveRezervacije do
    begin
      PoazurirajCancel;
//      if Prevedi_prm then
//        Tekst := 'Potvrdi brisanje usluge'
//      else
//        Tekst := 'Brišem izbrano storitev ?';

      if VS = 3 then
        Tekst := 'Brišem celotno bivanje iz doloèila rezervacije?'
      else
        Tekst := 'Brišem izbrano storitev ?';

      if  MessageDlg(PrevedenTekst(Tekst),mtConfirmation, [mbYes, mbNo], 0) = mrYes then begin
        if VS = 3 then begin  // bivanje pobriše vse zapise
          dmSQL.Exec('DELETE FROM REZERV_STORITVE '#13+
                     'WHERE REZERVACIJA_ID='+IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger)+
                     ' AND DOLOCILO_ID='+IntToStr(tblDolocilaDOLOCILO_ID.AsInteger)+
                     ' AND VRSTA_STORITVE='+IntToStr(VS), 'dbRecepc');
//                     ' AND STORITEV_ID='+IntToStr(S_ID), 'dbRecepc');
          dmSQL.Exec('DELETE FROM REZERV_STORITVE_DNEVNI '#13+
                     'WHERE REZERVACIJA_ID='+IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger)+
                     ' AND DOLOCILO_ID='+IntToStr(tblDolocilaDOLOCILO_ID.AsInteger)+
                     ' AND VRSTA_STORITVE='+IntToStr(VS), 'dbRecepc');
//                     ' AND STORITEV_ID='+IntToStr(S_ID), 'dbRecepc');
        end
        else if VS = Dajatve then begin
          dmSQL.Exec('DELETE FROM REZERV_STORITVE '#13+
                     'WHERE REZERVACIJA_ID='+IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger)+
                     ' AND DOLOCILO_ID='+IntToStr(tblDolocilaDOLOCILO_ID.AsInteger)+
                     ' AND VRSTA_STORITVE='+IntToStr(VS)+
                     ' AND STORITEV_ID='+IntToStr(S_ID),'dbRecepc');
          dmSQL.Exec('DELETE FROM REZERV_STORITVE_DNEVNI '#13+
                     'WHERE REZERVACIJA_ID='+IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger)+
                     ' AND DOLOCILO_ID='+IntToStr(tblDolocilaDOLOCILO_ID.AsInteger)+
                     ' AND VRSTA_STORITVE='+IntToStr(VS)+
                     ' AND STORITEV_ID='+IntToStr(S_ID),'dbRecepc');
        end
        else begin
          str(Cena:15:5,CenaStor_str);

          dmSQL.Exec('DELETE FROM REZERV_STORITVE '#13+
                     'WHERE REZERVACIJA_ID='+IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger)+
                     ' AND DOLOCILO_ID='+IntToStr(tblDolocilaDOLOCILO_ID.AsInteger)+
                     ' AND VRSTA_STORITVE='+IntToStr(VS)+
                     ' AND STORITEV_ID='+IntToStr(S_ID)+
                     ' and OBLIKA_STORITVE='+IntToStr(Oblika)+
                     ' and CENA = '+CenaStor_str,'dbRecepc');
          dmSQL.Exec('DELETE FROM REZERV_STORITVE_DNEVNI '#13+
                     'WHERE REZERVACIJA_ID='+IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger)+
                     ' AND DOLOCILO_ID='+IntToStr(tblDolocilaDOLOCILO_ID.AsInteger)+
                     ' AND VRSTA_STORITVE='+IntToStr(VS)+
                     ' AND STORITEV_ID='+IntToStr(S_ID)+
                     ' and OBLIKA_STORITVE='+IntToStr(Oblika)+
                     ' and ((OBLIKA_STORITVE=0 and DATUM='+FormatSQLDateTime(DatOd)+')'+
                           ' or '+
                            '(OBLIKA_STORITVE=1 and DATUM>='+FormatSQLDateTime(DatOd)+' and DATUM<'+FormatSQLDateTime(DatDo)+')) '+
                     ' and CENA = '+CenaStor_str,'dbRecepc');
        end;

        dmKronologija.VpisiKronologijo(tblDolocilaOBRAT_ID.AsInteger,AppGlob.Uporabnik,Now,
                     'BRISANJE STORITVE REZ. - REZ:'+
                     IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger)+'/'+
                     IntToStr(tblDolocilaDOLOCILO_ID.AsInteger)+
                     ' - S:'  + IntToStr(VS)+'/'+
                                IntToStr(S_ID) +'/'+
                                IntToStr(Pog_ID) +' '+
                                Naziv +
                     ' ( '+Trim(FormatFloat('',Kol))+' x '+Trim(FormatFloat('##,###,##0.00', Cena))+' )');
      end;

      if ObrokiIzVsehStoritev_prm then
        PostaviObrokeInFlambe(C_AI);

      if (VS = bivanje) then
        OsveziInPreracunajPopuste(0);

      if (VS = bivanje) then
        LoadOpombe;


      PoazurirajGumbeStoritev;
      PrikaziVrednostRez;
    end;
end;

procedure TdlgDolocila.cbPoDnevihClick(Sender: TObject);
begin
  Odpri_sqlRS_dnevni;
end;

procedure TdlgDolocila.cdsRS_prikazCalcFields(DataSet: TDataSet);
begin
  if not AutoCalc then exit;

  cdsRS_prikazCENIK.AsString := NazivCenika(cdsRS_prikazPOGODBA_ID.AsInteger);
  cdsRS_prikazDNI.AsInteger := Trunc(cdsRS_prikazDatumDo.AsDateTime - cdsRS_prikazDatumOd.AsDateTime);

  if (cdsRS_prikazVRSTA_STORITVE.AsInteger<5) OR (cdsRS_prikazOBLIKA_STORITVE.AsInteger=1) then
    cdsRS_prikazDat_do.AsDateTime := cdsRS_prikazDatumDo.AsDateTime;


  if cdsRS_prikazVRSTA_STORITVE.AsInteger=3 then
    cdsRS_prikazPostrezba.AsString := dlgDolocila.cbObroki.Items.Strings[dmDolocila.IndeksOdObrokov(cdsRS_prikazOBROKI.AsString)];

end;

procedure TdlgDolocila.OsveziCategoryPanele;
begin
  // Osveži vse, ki so vidni
  if (cpStatNivoji.Visible) and (cpStatNivoji.Collapsed = False) then
  begin
    cpStatNivoji.Height := cpStatNivoji.Height + 1;
    cpStatNivoji.Height := cpStatNivoji.Height - 1;
  end;
  if (cpProstori.Visible) and (cpProstori.Collapsed = False) then
  begin
    cpProstori.Height := cpProstori.Height + 1;
    cpProstori.Height := cpProstori.Height - 1;
  end;
  if (cpStoritve.Visible) and (cpStoritve.Collapsed = False) then
  begin
    cpStoritve.Height := cpStoritve.Height + 1;
    cpStoritve.Height := cpStoritve.Height - 1;
  end;
  if (cpStoritveDodatno.Visible) and (cpStoritveDodatno.Collapsed = False) then
  begin
    cpStoritveDodatno.Height := cpStoritveDodatno.Height + 1;
    cpStoritveDodatno.Height := cpStoritveDodatno.Height - 1;
  end;
end;

procedure TdlgDolocila.Postavi_Info_splosno;
begin
  cpSplosno.Caption := 'S P L O Š N O';

  if cpSplosno.Collapsed then begin
    cpSplosno.Caption := Pad(cpSplosno.Caption,99) + 'Obrat: ' + cbObrat.Text +
                                                     '      Obdobje: ' + edObdobjeOd.Text + ' - ' + edObdobjeDo.Text;
    if dmDolocila.tblDolocilaPARTNER_ID.AsInteger<>0 then
      cpSplosno.Caption := cpSplosno.Caption + '      Partner: ' + edNazivPartnerja.Text;
    if dmDolocila.tblDolocilaNAR_PARTNER_ID.AsInteger<>0 then
      cpSplosno.Caption := cpSplosno.Caption + '      Plaènik: ' + edNazivPlacnika.Text;

  end;
end;

procedure TdlgDolocila.Postavi_Info_gost;
begin
  cpPodatkiGosta.Caption := 'P O D A T K I   O   G O S T U';

  if cpPodatkiGosta.Collapsed then
    cpPodatkiGosta.Caption := Pad(cpPodatkiGosta.Caption,92) + 'Gost: ' + edNazivGosta.Text;
end;

procedure TdlgDolocila.Postavi_Info_stat;
begin
  cpStatNivoji.Caption := 'S T A T I S T I È N I   N I V O J I';

  if cpStatNivoji.Collapsed then
    cpStatNivoji.Caption := Pad(cpStatNivoji.Caption,92) + 'Tip gosta:' + edNazivTipaGosta.Text + //';  ' +
                                                           '      Tip programa: ' + edNazivTipaProg.Text  + //';  ' +
                                                           '      Prodajni kanal: ' + edNazivProdKanal.Text;
end;


procedure TdlgDolocila.Postavi_Info_prostori;
begin
  cpProstori.Caption := 'P R O S T O R I';

  if cpProstori.Collapsed then begin
    cpProstori.Caption := Pad(cpProstori.Caption,98) + 'Tip prostora: ' + edNazivTipaProstora.Text +
                                                       '      Sob: ' + edSteviloSob.Text +
                                                       '      Oseb: ' + dmDolocila.tblDolocilaSteviloOseb.AsString;
  end;
end;

procedure TdlgDolocila.Postavi_Info_dodatno;
begin
  cpStoritveDodatno.Caption := 'P O L J U B N E   S T O R I T V E';

  if cpStoritveDodatno.Collapsed AND (not (sqlRS_dodatno.Eof and sqlRS_dodatno.bof)) then begin
    cpStoritveDodatno.Caption := Pad(cpStoritveDodatno.Caption,91) + 'Storitve: '+IntToStr(sqlRS_dodatno.RecordCount)+'x';
  end;
end;


procedure TdlgDolocila.cpPodatkiGostaCollapse(Sender: TObject);
begin
//  cpPodatkiGosta.Expand;
  Postavi_Info_gost;
  OsveziCategoryPanele;
end;

procedure TdlgDolocila.cpPodatkiGostaExpand(Sender: TObject);
begin
  Postavi_Info_gost;
  OsveziCategoryPanele;
end;

procedure TdlgDolocila.cpProstoriCollapse(Sender: TObject);
begin
//  cpProstori.Expand;
  Postavi_Info_prostori;
  OsveziCategoryPanele;
end;

procedure TdlgDolocila.cpProstoriExpand(Sender: TObject);
begin
  Postavi_Info_prostori;
  OsveziCategoryPanele;
end;

procedure TdlgDolocila.cpSplosnoCollapse(Sender: TObject);
begin
//  cpSplosno.Expand;
  Postavi_Info_splosno;
  OsveziCategoryPanele;
end;

procedure TdlgDolocila.cpSplosnoExpand(Sender: TObject);
begin
  Postavi_Info_splosno;
  OsveziCategoryPanele;
end;

procedure TdlgDolocila.cpStoritveCollapse(Sender: TObject);
begin
  cpStoritve.Expand;
  OsveziCategoryPanele;
end;

procedure TdlgDolocila.cpStoritveDodatnoCollapse(Sender: TObject);
begin
  Postavi_Info_dodatno;
  OsveziCategoryPanele;
end;

procedure TdlgDolocila.cpStoritveDodatnoExpand(Sender: TObject);
begin
  Postavi_Info_dodatno;
  OsveziCategoryPanele;
end;

procedure TdlgDolocila.cpStoritveEnter(Sender: TObject);
begin
  inherited;
  if ZapriDolocilo then
    PoazurirajGumbeStoritev
  else begin
//    if PCdolocila.ActivePage<>TabDolocila then
//      PCdolocila.ActivePage:=TabDolocila;
  end;
end;


//procedure TdlgDolocila.ObdelajStoritev(ID : integer);
//var
//   FocusedRecordIndex : integer;
//   Profil,Vrsta,Sifra,Pogodba,Cenik_ai,Kolicina,
//   Valuta,Oblika,NacObrStor,Placnik,Obrat : integer;
//   Cena,Popust : double;
//   NazivS : string;
//
//  procedure PodajVsebinoZapisa;
//  begin
////FocusedRecordIndex  :=
////         myPivotGrid.ViewData.Cells[myPivotGrid.ViewData.FocusedCell.Y,myPivotGrid.ViewData.FocusedCell.X].Owner.Row.RecordIndex;
////   ShowMessage(VarToStr(myPivotGrid.ViewData.Cells[myPivotGrid.ViewData.FocusedCell.Y,myPivotGrid.ViewData.FocusedCell.X].Owner.Row.DataController.Values[FocusedRecordIndex, cxDBPivotGrid1STORITEV_ID.Index]));
//
//
//      FocusedRecordIndex  :=
//         cxDBPivotGrid1.ViewData.Cells[cxDBPivotGrid1.ViewData.FocusedCell.Y,cxDBPivotGrid1.ViewData.FocusedCell.X].Owner.Row.RecordIndex;
//
//      Profil := cxDBPivotGrid1.ViewData.Cells[cxDBPivotGrid1.ViewData.FocusedCell.Y,
//                                             cxDBPivotGrid1.ViewData.FocusedCell.X].Owner.Row.DataController.Values[FocusedRecordIndex,cxDBPivotGrid1ID_PROFIL.Index];
//      Vrsta := StrToInt(VarToStr(cxDBPivotGrid1.ViewData.Cells[cxDBPivotGrid1.ViewData.FocusedCell.Y,
//                                             cxDBPivotGrid1.ViewData.FocusedCell.X].Owner.Row.DataController.Values[FocusedRecordIndex,cxDBPivotGrid1VRSTA_STORITVE.Index]));
//      Sifra := cxDBPivotGrid1.ViewData.Cells[cxDBPivotGrid1.ViewData.FocusedCell.Y,
//                                             cxDBPivotGrid1.ViewData.FocusedCell.X].Owner.Row.DataController.Values[FocusedRecordIndex,cxDBPivotGrid1STORITEV_ID.Index];
//      Pogodba := cxDBPivotGrid1.ViewData.Cells[cxDBPivotGrid1.ViewData.FocusedCell.Y,
//                                             cxDBPivotGrid1.ViewData.FocusedCell.X].Owner.Row.DataController.Values[FocusedRecordIndex,cxDBPivotGrid1POGODBA_ID.Index];
//      Cenik_ai := cxDBPivotGrid1.ViewData.Cells[cxDBPivotGrid1.ViewData.FocusedCell.Y,
//                                             cxDBPivotGrid1.ViewData.FocusedCell.X].Owner.Row.DataController.Values[FocusedRecordIndex,cxDBPivotGrid1CENIK_AI.Index];
//      Kolicina := cxDBPivotGrid1.ViewData.Cells[cxDBPivotGrid1.ViewData.FocusedCell.Y,
//                                             cxDBPivotGrid1.ViewData.FocusedCell.X].Owner.Row.DataController.Values[FocusedRecordIndex,cxDBPivotGrid1KOLICINA.Index];
//      Cena := cxDBPivotGrid1.ViewData.Cells[cxDBPivotGrid1.ViewData.FocusedCell.Y,
//                                             cxDBPivotGrid1.ViewData.FocusedCell.X].Owner.Row.DataController.Values[FocusedRecordIndex,cxDBPivotGrid1CENA.Index];
//      NazivS := cxDBPivotGrid1.ViewData.Cells[cxDBPivotGrid1.ViewData.FocusedCell.Y,
//                                             cxDBPivotGrid1.ViewData.FocusedCell.X].Owner.Row.DataController.Values[FocusedRecordIndex,cxDBPivotGrid1NAZIV.Index];
//
//      Valuta := cxDBPivotGrid1.ViewData.Cells[cxDBPivotGrid1.ViewData.FocusedCell.Y,
//                                             cxDBPivotGrid1.ViewData.FocusedCell.X].Owner.Row.DataController.Values[FocusedRecordIndex,cxDBPivotGrid1VALUTA_ID.Index];
//      Oblika := cxDBPivotGrid1.ViewData.Cells[cxDBPivotGrid1.ViewData.FocusedCell.Y,
//                                             cxDBPivotGrid1.ViewData.FocusedCell.X].Owner.Row.DataController.Values[FocusedRecordIndex,cxDBPivotGrid1OBLIKA_STORITVE.Index];
//      Popust := cxDBPivotGrid1.ViewData.Cells[cxDBPivotGrid1.ViewData.FocusedCell.Y,
//                                             cxDBPivotGrid1.ViewData.FocusedCell.X].Owner.Row.DataController.Values[FocusedRecordIndex,cxDBPivotGrid1AG_POPUST_ODS.Index];
//      NacObrStor := cxDBPivotGrid1.ViewData.Cells[cxDBPivotGrid1.ViewData.FocusedCell.Y,
//                                             cxDBPivotGrid1.ViewData.FocusedCell.X].Owner.Row.DataController.Values[FocusedRecordIndex,cxDBPivotGrid1NAC_OBR_STORITEV.Index];
//      Placnik := cxDBPivotGrid1.ViewData.Cells[cxDBPivotGrid1.ViewData.FocusedCell.Y,
//                                             cxDBPivotGrid1.ViewData.FocusedCell.X].Owner.Row.DataController.Values[FocusedRecordIndex,cxDBPivotGrid1PLACNIK.Index];
//      Obrat := cxDBPivotGrid1.ViewData.Cells[cxDBPivotGrid1.ViewData.FocusedCell.Y,
//                                             cxDBPivotGrid1.ViewData.FocusedCell.X].Owner.Row.DataController.Values[FocusedRecordIndex,cxDBPivotGrid1OBRAT_ID.Index];
//  end;
//
//begin
//  case ID of
//    0 : begin // brisanje
//          PodajVsebinoZapisa;
//          BrisanjeStoritve(Profil, Vrsta, Sifra, Pogodba, Cenik_ai, Kolicina, Cena, NazivS);
//        end;
//    1 : begin // spreminjanje
//          PodajVsebinoZapisa;
//          SpreminjanjeStoritve(Profil, Vrsta, Sifra, Pogodba, Cenik_ai, Kolicina, Cena,Popust, NazivS, Valuta,Oblika,NacObrStor,Placnik,Obrat);
//        end;
//  end;
//end;

procedure TdlgDolocila.cxDBPivotGrid1DATUMGetGroupValueDisplayText(Sender:
    TcxPivotGridField; const AGroupValue: Variant; var AText: string);
begin
//  AText := FormatDateTime('mm.dd', StrToDate(AText));
end;

procedure TdlgDolocila.cxDBPivotGrid1DATUMGetDisplayText(Sender:
    TcxPivotGridField; ACell: TcxPivotGridDataCellViewInfo; var AText: string);
begin
//  AText := FormatDateTime('mm.dd', StrToDate(AText));
end;

procedure TdlgDolocila.cxDBPivotGrid1DblClick(Sender: TObject);
var
   FocusedRecordIndex : integer;
begin
//  FocusedRecordIndex  :=
//       cxDBPivotGrid1.ViewData.Cells[cxDBPivotGrid1.ViewData.FocusedCell.Y,cxDBPivotGrid1.ViewData.FocusedCell.X].Owner.Row.RecordIndex;
//  if FocusedRecordIndex < 0 then
//     btnNovaStoritevClick(Sender)
//  else
//    ObdelajStoritev(1);
end;

procedure TdlgDolocila.cxDBPivotGrid1KeyDown(Sender: TObject; var Key: Word;
    Shift: TShiftState);
var
   FocusedRecordIndex : integer;
begin
//  case Key of
//  VK_ESCAPE:
//    begin
//      Close;
//      Key := 0;
//    end;
//  VK_INSERT:
//    begin
//      btnNovaStoritevClick(Sender);
//      Key := 0;
//    end;
//  VK_DELETE:
//    begin
//      FocusedRecordIndex  :=
//         cxDBPivotGrid1.ViewData.Cells[cxDBPivotGrid1.ViewData.FocusedCell.Y,cxDBPivotGrid1.ViewData.FocusedCell.X].Owner.Row.RecordIndex;
//
//      if FocusedRecordIndex >= 0 then
//        ObdelajStoritev(0);
//
//      Key := 0;
//    end;
//  VK_RETURN:
//    begin
//      FocusedRecordIndex  :=
//         cxDBPivotGrid1.ViewData.Cells[cxDBPivotGrid1.ViewData.FocusedCell.Y,cxDBPivotGrid1.ViewData.FocusedCell.X].Owner.Row.RecordIndex;
//
//      if FocusedRecordIndex < 0 then
//        btnNovaStoritevClick(Sender)
//      else
//        ObdelajStoritev(1);
//
//      Key := 0;
//    end;
//  end;
end;


//procedure <AForm>.<AcxDBPivotGridDateField>GetGroupValueDisplayText(Sender: TcxPivotGridField; const AGroupValue: Variant; var AText: String);
//begin
//  AText := FormatDateTime('mm.dd.yyyy', StrToDate(AText));
//end;

procedure TdlgDolocila.Odpri_sqlRS_dnevni;
var
  NiPrvi : boolean;
  I : integer;

  Lociraj : boolean;
  TmpID,TmpVrsta,TmpSifra : Integer;
  TmpDatOd : TDateTime;

  SaveVRSTA, SaveSTORITEV, SavePOGODBA_ID, SaveRECEPTOR_ID, SaveRACUN_ID, SaveRACUN_ZAP, SaveOBLIKA : Integer;
  SaveCena : Double;
  SaveObroki, SaveAktivna, SaveOBRACUN, SaveOBRAT : String;
  SaveDatum : TDateTime;

  procedure InitSave;
  begin
    SaveVRSTA       := 0;
    SaveSTORITEV    := 0;
    SavePOGODBA_ID  := 0;
    SaveCena        := 0;
    SaveObroki      := '';
    SaveAktivna     := '';
    SaveOBRACUN     := '';
    SaveOBLIKA      := -1;
    SaveOBRAT       := '';
    SaveRACUN_ID    := 0;
    SaveRACUN_ZAP   := 0;
    SaveRECEPTOR_ID := 0;
    SaveDatum       := 0;
  end;

  procedure UpdateSave;
  begin
    SaveVRSTA         := sqlRS_dnevniVRSTA_STORITVE.AsInteger;
    SaveSTORITEV      := sqlRS_dnevniSTORITEV_ID.AsInteger;
    SavePOGODBA_ID    := sqlRS_dnevniPOGODBA_ID.AsInteger;
    SaveCena          := sqlRS_dnevniCENA.AsFloat;
    SaveObroki        := sqlRS_dnevniOBROKI.AsString;
//    SaveAktivna       := sqlRS_dnevniAktivna.AsString;

//    SaveOBRACUN       := sqlRS_dnevniOBRACUN.AsString;
    SaveOBLIKA        := sqlRS_dnevniOBLIKA_STORITVE.AsInteger;

    SaveOBRAT         := sqlRS_dnevniOBRAT_ID.AsString;
    SaveDatum         := sqlRS_dnevniDATUM.AsDateTime;


  end;

  function JeSprememba : boolean;
  begin
    Result :=  cbPoDnevih.Checked OR
      (SaveVRSTA         <> sqlRS_dnevniVRSTA_STORITVE.AsInteger) OR
      (SaveSTORITEV      <> sqlRS_dnevniSTORITEV_ID.AsInteger) OR
      (SavePOGODBA_ID    <> sqlRS_dnevniPOGODBA_ID.AsInteger) OR
      (ABS(SaveCena - sqlRS_dnevniCENA.AsFloat) > 0.01) OR
      (SaveObroki        <> sqlRS_dnevniOBROKI.AsString) OR
//      (SaveCena          <> sqlRS_dnevniCENA.AsFloat) OR
//      (SaveAktivna       <> sqlRS_dnevniAktivna.AsString) OR

//      (SaveOBRACUN       <> sqlRS_dnevniOBRACUN.AsString) OR
//      (SaveOBLIKA        <> sqlRS_dnevniOBLIKA.AsString) OR

      (SaveOBRAT         <> sqlRS_dnevniOBRAT_ID.AsString);


    if (not Result) and (sqlRS_dnevniVRSTA_STORITVE.AsInteger >= 5) then
      Result := SaveOBLIKA        <> sqlRS_dnevniOBLIKA_STORITVE.AsInteger;

    if (not Result) and (sqlRS_dnevniVRSTA_STORITVE.AsInteger >= 5) AND
                        (sqlRS_dnevniOBLIKA_STORITVE.AsInteger = 1) then begin
      Result := SaveDatum + 1     <> sqlRS_dnevniDATUM.AsDateTime;

      if not Result then
        SaveDatum         := sqlRS_dnevniDATUM.AsDateTime;

    end
    else if (not Result) and (sqlRS_dnevniVRSTA_STORITVE.AsInteger >= 5) AND
                             (sqlRS_dnevniOBLIKA_STORITVE.AsInteger <> 1) then begin
      Result := SaveDatum <> sqlRS_dnevniDATUM.AsDateTime;
    end;

  end;

begin
  Lociraj := false;
  if cdsRS_prikazSTORITEV_ID.AsInteger <> 0 then begin
    Lociraj := true;
    TmpID    := cdsRS_prikazID_PROFIL.AsInteger;
    TmpVrsta := cdsRS_prikazVRSTA_STORITVE.AsInteger;
    TmpSifra := cdsRS_prikazSTORITEV_ID.AsInteger;
    TmpDatOd := cdsRS_prikazDATUM.AsDateTime;
  end;

  sqlRS_dnevni.Close;
  sqlRS_dnevni.Open;


  cdsRS_prikaz.Close;
  cdsRS_prikaz.CreateDataSet;

  sqlRS_dnevni.First;
  try
    AutoCalc := false;
    NiPrvi := false;
    InitSave;

    if not sqlRS_dnevni.EOF then begin
      while not sqlRS_dnevni.EOF do begin
//        if (sqlRS_dnevniKOLICINA.AsInteger <> 0) OR (sqlRS_dnevniSTATUS.AsString = 'A') then begin


            if JeSprememba then begin
              UpdateSave;

              cdsRS_prikaz.insert;
              for i:=0 to cdsRS_prikaz.fieldcount-1 do
                cdsRS_prikaz.fields[i] := sqlRS_dnevni.fields[i];

              cdsRS_prikaz.post;
            end
            else begin

              cdsRS_prikaz.Edit;
//              cdsRS_prikazKOLIKO.AsFloat := cdsRS_prikazKOLIKO.AsFloat + sqlRS_dnevniKOLIKO.AsFloat;
              cdsRS_prikazDatumDO.AsDateTime := sqlRS_dnevniDatum.AsDateTime + 1;
              cdsRS_prikaz.post;

            end;

//        end;

        sqlRS_dnevni.Next;
      end;

      AutoCalc := true;
      cdsRS_prikaz.Edit;
      cdsRS_prikaz.post;
    end
    else
      AutoCalc := true;
  except
  end;

  if Lociraj then
    if not cdsRS_prikaz.Locate('ID_PROFIL;VRSTA_STORITVE;STORITEV_ID;DATUM', VarArrayOf([TmpID,TmpVrsta,TmpSifra,TmpDatOd]),[]) then
      cdsRS_prikaz.First

  else
    cdsRS_prikaz.First;
end;

procedure TdlgDolocila.cxGrid1DBTableView1DblClick(Sender: TObject);
begin
  if cdsRS_prikaz.Bof and cdsRS_prikaz.Eof then
     btnNovaStoritev.Click
  else
    SpreminjanjeStoritve(cdsRS_prikazID_PROFIL.AsInteger,
                         cdsRS_prikazVRSTA_STORITVE.AsInteger,
                         cdsRS_prikazSTORITEV_ID.AsInteger,
                         cdsRS_prikazPOGODBA_ID.AsInteger,
                         cdsRS_prikazCENIK_AI.AsInteger,
                         cdsRS_prikazKOLICINA.AsInteger,
                         cdsRS_prikazCENA.AsFloat,
                         cdsRS_prikazAG_POPUST_ODS.AsFloat,
                         cdsRS_prikazNAZIV.AsString,
                         cdsRS_prikazVALUTA_ID.AsInteger,
                         cdsRS_prikazOBLIKA_STORITVE.AsInteger,
                         cdsRS_prikazNAC_OBR_STORITEV.AsInteger,
                         cdsRS_prikazPLACNIK.AsInteger,
                         cdsRS_prikazOBRAT_ID.AsInteger,
                         cdsRS_prikazOBROKI.AsString,
                         cdsRS_prikazKUHINJA_ID.AsInteger,
                         cdsRS_prikazKUHINJA_ID_K.AsInteger,
                         cdsRS_prikazKUHINJA_ID_V.AsInteger,
                         cdsRS_prikazKOLIKO_Z.AsInteger,
                         cdsRS_prikazKOLIKO_K.AsInteger,
                         cdsRS_prikazKOLIKO_V.AsInteger);
end;

procedure TdlgDolocila.cxGrid1DBTableView1KeyDown(Sender: TObject; var Key:
    Word; Shift: TShiftState);
begin
  case Key of
  VK_ESCAPE:
    begin
      Close;
      Key := 0;
    end;
  VK_INSERT:
    begin
      btnNovaStoritev.Click;
      Key := 0;
    end;
  VK_DELETE:
    begin
      BrisanjeStoritve(cdsRS_prikazID_PROFIL.AsInteger,
                       cdsRS_prikazVRSTA_STORITVE.AsInteger,
                       cdsRS_prikazSTORITEV_ID.AsInteger,
                       cdsRS_prikazPOGODBA_ID.AsInteger,
                       cdsRS_prikazCENIK_AI.AsInteger,
                       cdsRS_prikazKOLICINA.AsInteger,
                       cdsRS_prikazOBLIKA_STORITVE.AsInteger,
                       cdsRS_prikazDatumOd.AsDateTime,
                       cdsRS_prikazDatumDo.AsDateTime,
                       cdsRS_prikazCENA.AsFloat,
                       cdsRS_prikazNAZIV.AsString);
      Key := 0;
    end;
  VK_RETURN:
    begin
      Key := 0;
      SpreminjanjeStoritve(cdsRS_prikazID_PROFIL.AsInteger,
                           cdsRS_prikazVRSTA_STORITVE.AsInteger,
                           cdsRS_prikazSTORITEV_ID.AsInteger,
                           cdsRS_prikazPOGODBA_ID.AsInteger,
                           cdsRS_prikazCENIK_AI.AsInteger,
                           cdsRS_prikazKOLICINA.AsInteger,
                           cdsRS_prikazCENA.AsFloat,
                           cdsRS_prikazAG_POPUST_ODS.AsFloat,
                           cdsRS_prikazNAZIV.AsString,
                           cdsRS_prikazVALUTA_ID.AsInteger,
                           cdsRS_prikazOBLIKA_STORITVE.AsInteger,
                           cdsRS_prikazNAC_OBR_STORITEV.AsInteger,
                           cdsRS_prikazPLACNIK.AsInteger,
                           cdsRS_prikazOBRAT_ID.AsInteger,
                           cdsRS_prikazOBROKI.AsString,
                           cdsRS_prikazKUHINJA_ID.AsInteger,
                           cdsRS_prikazKUHINJA_ID_K.AsInteger,
                           cdsRS_prikazKUHINJA_ID_V.AsInteger,
                           cdsRS_prikazKOLIKO_Z.AsInteger,
                           cdsRS_prikazKOLIKO_K.AsInteger,
                           cdsRS_prikazKOLIKO_V.AsInteger);
      Key := 0;
    end;
  end;
end;


procedure TdlgDolocila.SpeedButton2Click(Sender: TObject);
begin
  if cpProstori.Height < 400 then begin
    cpProstori.Height := cpProstori.Height + 10;
    OsveziCategoryPanele;
  end;
end;

procedure TdlgDolocila.SpeedButton6Click(Sender: TObject);
begin
  if cpProstori.Height > 260 then begin
    cpProstori.Height := cpProstori.Height - 10;
    OsveziCategoryPanele;
  end;
end;

procedure TdlgDolocila.SpeedButton4Click(Sender: TObject);
begin
  if cpStoritve.Height < 400 then begin
    cpStoritve.Height := cpStoritve.Height + 10;
    OsveziCategoryPanele;
  end;
end;

procedure TdlgDolocila.SpeedButton9Click(Sender: TObject);
begin
  if cpStoritveDodatno.Height < 400 then begin
    cpStoritveDodatno.Height := cpStoritveDodatno.Height + 10;
    OsveziCategoryPanele;
  end;
end;

procedure TdlgDolocila.SpeedButton10Click(Sender: TObject);
begin
  if cpStoritveDodatno.Height > 180 then begin
    cpStoritveDodatno.Height := cpStoritveDodatno.Height - 10;
    OsveziCategoryPanele;
  end;
end;

procedure TdlgDolocila.SpeedButton1Click(Sender: TObject);
begin
  if cpStoritve.Height > 140 then begin
    cpStoritve.Height := cpStoritve.Height - 10;
    OsveziCategoryPanele;
  end;
end;

procedure TdlgDolocila.Postavi_cPanele;
begin
  cpSplosno.Collapsed := false;
  cpPodatkiGosta.Collapsed := false;
  cpStatNivoji.Collapsed := dmDolocila.tblDolocila.State <> dsInsert;
  cpProstori.Collapsed := false;
  cpStoritve.Collapsed := false;
  cpStoritveDodatno.Collapsed := true;
  cpOsnStoritve.Collapsed := true;
end;

procedure TdlgDolocila.cpDolociloMouseWheel(Sender: TObject; Shift:
    TShiftState; WheelDelta: Integer; MousePos: TPoint; var Handled: Boolean);
var
  I: Integer;
begin
//  Handled := PtInRect(cpDolocilo.ClientRect, cpDolocilo.ScreenToClient(MousePos));
//  if Handled then
//    for I := 1 to Mouse.WheelScrollLines do
//    try
//      if WheelDelta > 0 then
//        cpDolocilo.Perform(WM_VSCROLL, SB_LINEUP, 0)
//      else
//        cpDolocilo.Perform(WM_VSCROLL, SB_LINEDOWN, 0);
//    finally
//      cpDolocilo.Perform(WM_VSCROLL, SB_ENDSCROLL, 0);
//    end;
end;

procedure TdlgDolocila.cpDolociloMouseWheelDown(Sender: TObject; Shift:
    TShiftState; MousePos: TPoint; var Handled: Boolean);
begin
  cpDolocilo.VertScrollBar.Position := cpDolocilo.VertScrollBar.Position + 20;
end;

procedure TdlgDolocila.cpDolociloMouseWheelUp(Sender: TObject; Shift:
    TShiftState; MousePos: TPoint; var Handled: Boolean);
begin
  cpDolocilo.VertScrollBar.Position := cpDolocilo.VertScrollBar.Position - 20;
end;

procedure TdlgDolocila.cpStatNivojiCollapse(Sender: TObject);
begin
  Postavi_Info_stat;
  OsveziCategoryPanele;
end;

procedure TdlgDolocila.cpStatNivojiExpand(Sender: TObject);
begin
  Postavi_Info_stat;
  OsveziCategoryPanele;
end;

procedure TdlgDolocila.ScrollBox1MouseWheelDown(Sender: TObject; Shift:
    TShiftState; MousePos: TPoint; var Handled: Boolean);
begin
  ScrollBox1.VertScrollBar.Position := ScrollBox1.VertScrollBar.Position + 20;
end;

procedure TdlgDolocila.ScrollBox1MouseWheelUp(Sender: TObject; Shift:
    TShiftState; MousePos: TPoint; var Handled: Boolean);
begin
  ScrollBox1.VertScrollBar.Position := ScrollBox1.VertScrollBar.Position - 20;
end;

procedure TdlgDolocila.LoadOpombe;
var
  OpombeParams: TOpombeParameters;
  doRefresh: Boolean;
  id, id1: Integer;
begin
  // Naložimo opombe
  if g_ModulOpombe and g_Opombe_Dolocila then
  begin
    // Napolnimo parametre forme
    with OpombeParams do
    begin
      InicijalizacijaParametrov;
      // Èe ima dovoljenje za urejanje pogodbe potem lahko tudi ureja opombe ZL (Klemen, Igor, Željko) - 5.4.2020
      Dovoljenje_Urejanje := g_prio_UrejanjeOpomb;
      Dovoljenje_Brisanje := g_prio_BrisanjeOpomb;
      Dovoljenje_UrejanjeVseh := g_prio_UrejanjeVsehOpomb;

      Dovoljenje_TekocaOseba := AppGlob.Uporabnik;
      Pogled_FilterPoTipu := True;
      Pogled_FilterPoIzvoru := True;
      Pogled_OmogociZgoscenPogled := false;
      Pogled_ZgoscenPogledPrivzeto := true;
      Pogled_DatumVnosaDanesMinusDni := false;
//      Pogled_DatumVnosaDanesMinusDniStevilo := 730;  // To je za omejitev za danes minus število dni od vnosa opombe.
      STRM_SamoDoloceneDestinacije := NaborDestinacija_prm; //UrejanjeSamoDolocenihDestinacijSeznam_prm;
      STRM_RecepZdravParameter := Recepc_Zdrav_prm;
      STRM_TekociObrat := TekociObrat;

      PrivzetiIzvorZaDodajanje  := 4;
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
    if Assigned(dmDolocila.frmOpombeDolocila) // Definirano v private od forme
      then doRefresh := True
      else doRefresh := False;

    // Naredimo novo instanco forme
    if doRefresh = False then dmDolocila.frmOpombeDolocila := TfrmROpombe.Create(pnlOpombeDolocila);

    // Pripravimo parametre za podatke
    // Ker gre za iz veè razliènih virov uporabimo frmOpombeRezervacije.TOpombeInputIDsList objekt
    dmDolocila.frmOpombeDolocila.TOpombeInputIDsListClear;

//  with Izvor do begin
//    Cenik := sqlStoritveRezervPOGODBA_ID.AsInteger;
//    Pogodba := dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger;
//    Rezervac := dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger;
//    Dolocilo := dmDolocila.tblDolocilaDOLOCILO_ID.AsInteger;
//    Prijava := 0;
//    Gost := dmDolocila.tblDolocilaGOST_ID.AsInteger;
//    Racun := 0;
//  end;

    id := -1;
    if (dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger > 0)
      then id := dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger
      else id := -1;
    if id > 0 then dmDolocila.frmOpombeDolocila.TOpombeInputIDsListAdd(3, id, 0);  // Parametri za rezervacijo

    id1 := -1;
    if (dmDolocila.tblDolocilaDOLOCILO_ID.AsInteger > 0)
      then id1 := dmDolocila.tblDolocilaDOLOCILO_ID.AsInteger
      else id1 := -1;
    if (id > 0) AND (id1 > 0) then dmDolocila.frmOpombeDolocila.TOpombeInputIDsListAdd(4, id, id1);  // Parametri za doloèilo

    id := -1;
    if (dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger > 0)
      then id := dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger
      else id := -1;
    if id > 0 then dmDolocila.frmOpombeDolocila.TOpombeInputIDsListAdd(2, id, 0);  // Parametri za pogodbo


    dmsql.query('SELECT POGODBA_ID FROM REZERV_STORITVE_DNEVNI '+
                 'WHERE REZERVACIJA_ID='+IntToStr(dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger)+
                 ' AND DOLOCILO_ID='+IntToStr(dmDolocila.tblDolocilaDOLOCILO_ID.AsInteger)+
                 ' AND VRSTA_STORITVE=3 '+
                 ' AND DATUM=' +FormatSQLDate(dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime), 'dbRecepc');
    id := -1;
    if (dmSQL.SQL.FieldByName('POGODBA_ID').AsInteger > 0)
      then id := dmSQL.SQL.FieldByName('POGODBA_ID').AsInteger
      else id := -1;
    if id > 0 then dmDolocila.frmOpombeDolocila.TOpombeInputIDsListAdd(1, id, 0);  // Parametri za cenik

//    id := -1;
//    if (sqlStoritveRezervPOGODBA_ID.AsInteger > 0)
//      then id := sqlStoritveRezervPOGODBA_ID.AsInteger
//      else id := -1;
//    if id > 0 then frmOpombeDolocila.TOpombeInputIDsListAdd(1, id, 0);  // Parametri za cenik
//
    id := -1;
    if (dmDolocila.tblDolocilaGOST_ID.AsInteger > 0)
      then id := dmDolocila.tblDolocilaGOST_ID.AsInteger
      else id := -1;
    if id > 0 then dmDolocila.frmOpombeDolocila.TOpombeInputIDsListAdd(6, id, 0);  // Parametri za gosta

    // Glede na to ali forma že obstaja naredimo refresh ali novi load
    if doRefresh then begin
      OpombeParams.Pogled_ZgoscenPogledPrivzeto := dmDolocila.frmOpombeDolocila.sbCondensedView.Down;
      dmDolocila.frmOpombeDolocila.OsveziOpombe(OpombeParams);       // Parametri opomb
    end
    else
      dmDolocila.frmOpombeDolocila.NaloziOpombe(OpombeParams,       // Parametri opomb
                                      pnlOpombeDolocila);  // Panela v katero se bo naložila opomba
//    DebugMsg('NALAGANJE OPOMB');
  end;
end;

procedure TdlgDolocila.btnNovoRS_dodatnoClick(Sender: TObject);
begin
  cxGrid2.SetFocus;
  sqlRS_dodatno.Append;

  try
    cxGridDBTableView1.Controller.FocusedColumnIndex := 0;
  except
  end;
end;

procedure TdlgDolocila.btnVsebinaRS_dodatnoClick(Sender: TObject);
begin
  cxGrid2.SetFocus;
  sqlRS_dodatno.Edit;

  try
    cxGridDBTableView1.Controller.FocusedColumnIndex := 1;
  except
  end;
end;

procedure TdlgDolocila.btnStornoRD_dodatnoClick(Sender: TObject);
begin
  if MessageDlg('Potrdi brisanje!', mtWarning, [mbYes, mbNo], 0) = mrYes then
    sqlRS_dodatno.Delete;
end;

procedure TdlgDolocila.cxGridDBTableView1EditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
var
  I: Integer;
begin
  inherited;
//  if (Key = VK_TAB) OR (Key = VK_RETURN) then
//  begin
//    I := 0;
//    repeat
//    begin
//      inc(I);
//      cxGridDBTableView1.Controller.FocusNextCell(True);
//    end
//    until
//      (cxGridDBTableView1.Controller.FocusedColumn.Options.Editing or (I > cxGridDBTableView1.VisibleColumnCount));
//    Key := 0;
//  end;
end;

procedure TdlgDolocila.cxGridDBTableView1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  I: Integer;
begin
  inherited;
//  if (Key = VK_TAB) OR (Key = VK_RETURN) then
//  begin
//    I := 0;
//    repeat
//    begin
//      inc(I);
//      cxGridDBTableView1.Controller.FocusNextCell(True);
//    end
//    until ((sqlRS_dodatno.State in [dsInsert,dsEdit]) or (I > cxGridDBTableView1.VisibleColumnCount));
////      (cxGridDBTableView1.Controller.FocusedColumn.Options.Editing or (I > cxGridDBTableView1.VisibleColumnCount));
//    Key := 0;
//  end;
end;

procedure TdlgDolocila.cxGridDBTableView2Column1GetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
//  inherited;
//  AText := IntToStr(ARecord.Index + 1);
end;

procedure TdlgDolocila.cxGridDBTableView2CustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
//  if AViewInfo.GridRecord.Selected then ACanvas.Brush.Color := frmStyles.styleCelicaIzbrana.Color;
  // Za stornirane obarvamo tekst v style styleStornoVrstica
  if AViewInfo.GridRecord.Values[TcxGridDBTableView(Sender).GetColumnByFieldName('FIKSIRANA').Index] = 1 then
    ACanvas.Font.Color := frmStylesRcp.StyleRed.TextColor;
end;

procedure TdlgDolocila.cxGridDBTableView2StylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  Fix : Variant;
begin
//  Fix := ARecord.Values[cxGridDBTableView2FIKSIRANA.Index];
//  if(VarIsNull(Fix)) then Fix := 0;
//
//  if(Fix = 1) then
//    AStyle := frmStylesRcp.StyleRed;
end;

procedure TdlgDolocila.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  Prostor : Integer;
begin
//{  inherited;
//  if Key = VK_F5 then
//    with dmDolocila do
//      begin
//        frmIzbiraProstora.SeznamProstihSob(tblDolocilaOBRAT_ID.AsInteger,
//                                           tblDolocilaVRSTA_PROSTORA.AsInteger,
//                                           Prostor);
//        Key := 0;
//      end;}
end;


procedure TdlgDolocila.FormKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
  if (Key = #27) and (Self.Visible) and (btnCancel.Enabled) then Self.Close
  // To mora biti tukaj!!!
end;

procedure TdlgDolocila.cxGrid2Exit(Sender: TObject);
begin
  if (ModalResult<>mrCancel) AND (sqlRS_dodatno.State in [dsInsert,dsEdit]) then
    sqlRS_dodatno.Post;
end;


end.

