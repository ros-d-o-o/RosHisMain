unit DialogRezervacije;

interface

uses
  {Winapi.}Windows, Winapi.Messages, System.SysUtils, System.Variants,vcl.wwdblook, System.Classes, Vcl.Graphics,
  Vcl.Controls, {Vcl.}Forms, Vcl.Dialogs, ExtCtrls, ComCtrls, Grids, DBGrids, StdCtrls, DBCtrls, Mask,
  Buttons, DB, wwdbedit, Wwdotdot, Wwdbcomb, wwdbdatetimepicker, Menus, Wwkeycb,
  Wwdbdlg, Wwdatsrc, Wwdbigrd, Wwdbgrid, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxCheckListBox,
  cxDBCheckListBox, dxSkinsCore, WideStrings, SqlExpr, Service1,uServiceProvider,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  DBXDynalink, cxTextEdit, cxDBEdit, dxSkinOffice2010Blue, Math, cxCustomListBox,
  Vcl.WinXCtrls, cxMaskEdit, cxDropDownEdit, Vcl.ToolWin, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  cxDataControllerConditionalFormattingRulesManagerDialog, cxDBData,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid, dxDateRanges, dxSkinOffice2010Silver,
  FormROpombe, DataROpomba, cxCheckBox, cxCheckComboBox, cxDBExtLookupComboBox, cxDBLookupComboBox, dxmdaset, cxGroupBox, cxRadioGroup, cxLabel,
  cxButtons, dxScrollbarAnnotations, cxCalendar, cxMemo, Soap.XSBuiltIns, Data.FmtBcd, StrUtils, DialogRezerv_dok;

type Tkodiraj=function(str:ShortString):ShortString;
type TDEkodiraj=function(str:ShortString):ShortString;

type
  TdlgRezervacije = class(TForm)
    StatusBar1: TStatusBar;
    Panel1: TPanel;
    btnPotrdi: TBitBtn;
    btnCancel: TBitBtn;
    pnlRekapitulacija: TPanel;
    Label28: TLabel;
    SumSob: TLabel;
    Label29: TLabel;
    SumOseb: TLabel;
    Label30: TLabel;
    SumDol: TLabel;
    Label31: TLabel;
    VredRez: TLabel;
    sqlDokument: TFDQuery;
    sqlDokumentTIP_PLACILO_ID: TFloatField;
    sqlDokumentTIP_PLACILO: TStringField;
    dsDokument: TDataSource;
    popWord: TPopupMenu;
    miObvestilo: TMenuItem;
    Obvestilorezervacija1: TMenuItem;
    Obvestilodoloilo1: TMenuItem;
    Ponudba1: TMenuItem;
    Potrdilo1: TMenuItem;
    N1: TMenuItem;
    Polonica1: TMenuItem;
    clr: TColorDialog;
    {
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
    }
    wwDataSource1: TwwDataSource;
    Obvestilovsadoloilo1: TMenuItem;
    Polonicaakajoi1: TMenuItem;
    Storno1: TMenuItem;
    Opozorilo1: TMenuItem;
    Obvestilooplailu1: TMenuItem;
    SQLConnection1: TSQLConnection;
    btnOpomba: TSpeedButton;
    sqlSubGost: TFDQuery;
    sqlSubGostNAZIV: TStringField;
    sqlSubGostSPOL: TStringField;
    sqlSubGostDAT_ROJSTVA: TDateTimeField;
    sqlSubGostDRZAVA_ID: TFloatField;
    sqlSubGostOZNAKA: TStringField;
    sqlSubGostCRM: TStringField;
    sqlSubGostSTATUS: TStringField;
    sqlSubGostNAS_ULICA: TStringField;
    sqlSubGostNAS_POSTA: TStringField;
    sqlSubGostNAS_KRAJ: TStringField;
    sqlSubGostTEL: TStringField;
    sqlSubGostTEL_GSM: TStringField;
    sqlSubGostFAX: TStringField;
    sqlSubGostEMAIL: TStringField;
    sqlSubGostGOST_ID: TFloatField;
    sqlSubGostPOPUST_ID: TFloatField;
    sqlSubGostODSTOTEK: TFloatField;
    sqlSubGostOPOMBA: TStringField;
    sqlSubGostPARTNER_ID: TFloatField;
    sqlSubGostSPOROCILA: TStringField;
    sqlSubGostSPOROCILA_PREK: TStringField;
    sqlSubGostPOZOR: TStringField;
    memoOpombaDol: TDBMemo;
    sqlSubGostZZZS: TStringField;
    cpRezervacija: TCategoryPanelGroup;
    cpDokument: TCategoryPanel;
    edDok_1: TDBEdit;
    edDok_2: TDBEdit;
    edDok_3: TDBEdit;
    edDok_4: TDBEdit;
    edDok_5: TDBEdit;
    edDok_6: TDBEdit;
    btnBrowse1: TSpeedButton;
    btnBrowse2: TSpeedButton;
    btnBrowse3: TSpeedButton;
    btnBrowse4: TSpeedButton;
    btnBrowse5: TSpeedButton;
    btnBrowse6: TSpeedButton;
    btn_W1: TSpeedButton;
    btn_W2: TSpeedButton;
    btn_W3: TSpeedButton;
    btn_W4: TSpeedButton;
    btn_W5: TSpeedButton;
    btn_W6: TSpeedButton;
    btnMail1: TSpeedButton;
    btnMail2: TSpeedButton;
    btnMail3: TSpeedButton;
    btnMail4: TSpeedButton;
    btnMail5: TSpeedButton;
    btnMail6: TSpeedButton;
    cpPopust: TCategoryPanel;
    grdPopust: TDBGrid;
    btnDodajanjePopust: TButton;
    btnSpreminjanjePopust: TButton;
    btnBrisanjePopust: TButton;
    pnlPop_gumbi: TPanel;
    cpPlacila: TCategoryPanel;
    pnlProdajaPlacila: TPanel;
    LabelProcentPlacila: TLabel;
    Label13: TLabel;
    edZnes_avans: TDBEdit;
    cbProcAvans: TwwDBComboBox;
    pnl_plac_gumbi: TPanel;
    btnDodajanjePlacila: TButton;
    btnSpreminjanjePlacila: TButton;
    btnBrisanjePlacila: TButton;
    grdPlacila: TDBGrid;
    cpAlarmi: TCategoryPanel;
    Panel2: TPanel;
    Panel3: TPanel;
    Panel6: TPanel;
    pnlAlarm_gumbi: TPanel;
    btnNovoAlarmi: TButton;
    btnVsebinaAlarmi: TButton;
    btnStornoAlarmi: TButton;
    grdAlarmi: TDBGrid;
    cpNapotnica: TCategoryPanel;
    Label27: TLabel;
    dbZisNasZnak: TDBEdit;
    SpeedButton3: TButton;
    Label17: TLabel;
    cbZZZS_zdrav: TwwDBComboBox;
    Label19: TLabel;
    cbStatusZdrav: TwwDBComboBox;
    edOpisZdrav: TDBEdit;
    Label20: TLabel;
    cbParticipac: TwwDBComboBox;
    Label33: TLabel;
    DatZdravnik: TwwDBDateTimePicker;
    uraZdravnik: TwwDBDateTimePicker;
    Label4: TLabel;
    dbZisAmbulanta: TDBEdit;
    Panel5: TPanel;
    Label22: TLabel;
    Label23: TLabel;
    Label21: TLabel;
    cbDF1: TwwDBComboBox;
    cbDF2: TwwDBComboBox;
    cbDF3: TwwDBComboBox;
    cbKF: TwwDBComboBox;
    cpDragon: TCategoryPanel;
    Panel8: TPanel;
    Panel9: TPanel;
    btnDragonNovo: TSpeedButton;
    btnDragonVsebina: TSpeedButton;
    btnDragonStorno: TSpeedButton;
    OpisDragon: TLabel;
    Panel11: TPanel;
    grdDragon: TDBGrid;
    cpDodatno: TCategoryPanel;
    Label34: TLabel;
    edProdajnik: TDBEdit;
    edNazivProdajnik: TEdit;
    btnProdajnik: TButton;
    Label47: TLabel;
    DBskrbnik: TDBEdit;
    Label45: TLabel;
    edAgent: TDBEdit;
    edNazivAgent: TEdit;
    btnAgent: TButton;
    pnlOpomba: TPanel;
    Memo1: TMemo;
    Label26: TLabel;
    cbTipPlaciloid: TDBLookupComboBox;
    DBdokumentPl: TDBEdit;
    btnOpombaDok: TButton;
    SpeedButton1: TButton;
    SpeedButton2: TButton;
    cpSplosno: TCategoryPanel;
    Label7: TLabel;
    cbObrat: TComboBox;
    Label2: TLabel;
    Label37: TLabel;
    Label10: TLabel;
    edDatum: TwwDBDateTimePicker;
    lblOpcija: TLabel;
    edOpcija: TwwDBDateTimePicker;
    Label15: TLabel;
    edSteviloDni: TDBEdit;
    edTujaSif: TDBEdit;
    pnlBarva: TPanel;
    btnBarva: TButton;
    btnTel: TButton;
    lblPogodba: TLabel;
    edPogodba: TDBEdit;
    btnPogodba: TButton;
    edNazivPartnerjaPog: TEdit;
    Label11: TLabel;
    edPartner: TDBEdit;
    edNazivPartnerja: TEdit;
    btnPartner: TButton;
    Label36: TLabel;
    edPlacnik: TDBEdit;
    edNazivPlacnika: TEdit;
    btnPlacnik: TButton;
    cpKontakt: TCategoryPanel;
    Label18: TLabel;
    edOseba: TDBEdit;
    btnGost: TButton;
    Label35: TLabel;
    Naslov: TLabel;
    edNaslov: TDBEdit;
    Label3: TLabel;
    edPostaID: TDBEdit;
    edPosta: TDBEdit;
    edDrzava: TDBEdit;
    edNazivDrzava: TEdit;
    lblTelefon: TLabel;
    dbTel: TDBEdit;
    DbGsm: TDBEdit;
    DBfax: TDBEdit;
    lblEmail: TLabel;
    DBEmail: TDBEdit;
    cbSporocila_prek: TcxDBCheckListBox;
    Label42: TLabel;
    cbVabilo: TwwDBComboBox;
    cbJezikSkupina: TwwDBLookupCombo;
    pnlKK: TPanel;
    Label39: TLabel;
    btnKK: TButton;
    Label40: TLabel;
    Label41: TLabel;
    dbKK: TDBEdit;
    dbKKcvc: TDBEdit;
    dbKKveljavnost: TDBEdit;
    pnlPZ: TPanel;
    lbl_R: TLabel;
    lbl_R_vr: TLabel;
    lbl_K: TLabel;
    lbl_K_vr: TLabel;
    btnPz: TButton;
    grdSubGost: TwwDBGrid;
    Label46: TLabel;
    lblFax: TLabel;
    Label43: TLabel;
    btnPosta: TButton;
    Label24: TLabel;
    btnDrzava: TButton;
    lblSpol: TLabel;
    Label44: TLabel;
    cpDolocila: TCategoryPanel;
    pnlDolocilaEdit: TPanel;
    btnNovi: TButton;
    btnSpreminjanje: TButton;
    Label8: TLabel;
    btnKopiranje: TButton;
    btnRazbij: TButton;
    fldSearch: TEdit;
    btnStorno: TButton;
    btnWord: TButton;
    btnMail: TButton;
    grdDolocila: TDBGrid;
    Splitter1: TSplitter;
    ScrollBox1: TScrollBox;
    Panel4: TPanel;
    pnlOpombeRezNaslov: TPanel;
    Panel7: TPanel;
    SpeedButton4: TButton;
    SpeedButton5: TButton;
    memoOpombaPog: TDBMemo;
    pnlOpombeDolNaslov: TPanel;
    memoOpombaRez: TDBMemo;
    pnlOpombePogNaslov: TPanel;
    Panel10: TPanel;
    Panel12: TPanel;
    cpKronologija: TCategoryPanel;
    Panel13: TPanel;
    Panel14: TPanel;
    SpeedButton9: TButton;
    SpeedButton10: TButton;
    sqlKronolog: TFDQuery;
    dsKronolog: TDataSource;
    sqlKronologDATUM_URA: TDateTimeField;
    sqlKronologOPIS_OPERACIJE: TStringField;
    sqlKronologOSEBA_ID: TFloatField;
    sqlKronologOSEBA: TStringField;
    sqlKronologOBRAT_ID: TFloatField;
    sqlKronologOBRAT: TStringField;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1DATUM_URA: TcxGridDBColumn;
    cxGrid1DBTableView1OPIS_OPERACIJE: TcxGridDBColumn;
    cxGrid1DBTableView1OSEBA_ID: TcxGridDBColumn;
    cxGrid1DBTableView1OSEBA: TcxGridDBColumn;
    cxGrid1DBTableView1OBRAT_ID: TcxGridDBColumn;
    cxGrid1DBTableView1OBRAT: TcxGridDBColumn;
    cbAllKronolog: TCheckBox;
    edOpisPog: TDBEdit;
    cbStatus: TcxComboBox;
    edRCG_ID: TDBEdit;
    Label1: TLabel;
    pnlOpombeRezervacije: TPanel;
    Label5: TLabel;
    edPosProstor: TEdit;
    cbPosProstorAutocreate: TDBCheckBox;
    btnPosProstorAdd: TButton;
    Label6: TLabel;
    VR_BB: TLabel;
    Label9: TLabel;
    N_VR_BB: TLabel;
    DBEdit1: TDBEdit;
    Label12: TLabel;
    cpGosti: TCategoryPanel;
    Panel15: TPanel;
    Panel16: TPanel;
    btGostiDodaj: TButton;
    btGostiUredi: TButton;
    btGostiBrisi: TButton;
    grdGostiGosti: TcxGrid;
    grd_TV_GostiGosti: TcxGridDBTableView;
    grd_LV_GostiGosti: TcxGridLevel;
    grd_TV_GostiGostiREZERV_GOSTI_AI: TcxGridDBColumn;
    grd_TV_GostiGostiREZERVACIJA_ID: TcxGridDBColumn;
    grd_TV_GostiGostiDOLOCILO_ID: TcxGridDBColumn;
    grd_TV_GostiGostiGOST_ID: TcxGridDBColumn;
    grd_TV_GostiGostiPRIIMEK: TcxGridDBColumn;
    grd_TV_GostiGostiIME: TcxGridDBColumn;
    grd_TV_GostiGostiSPOL: TcxGridDBColumn;
    grd_TV_GostiGostiDAT_ROJSTVA: TcxGridDBColumn;
    grd_TV_GostiGostiDRZAVA_ID: TcxGridDBColumn;
    grd_TV_GostiGostiTIP_OS_DOK: TcxGridDBColumn;
    grd_TV_GostiGostiID_OS_DOK: TcxGridDBColumn;
    grd_TV_GostiGostiOSEBA_ID: TcxGridDBColumn;
    grd_TV_GostiGostiDATUM_VPISA: TcxGridDBColumn;
    grd_TV_GostiGostiREZERV_PROSTORI_AI: TcxGridDBColumn;
    grdGostiSobe: TcxGrid;
    grd_TV_GostiSobe: TcxGridDBTableView;
    grd_LV_GostiSobe: TcxGridLevel;
    Splitter2: TSplitter;
    grd_TV_GostiSobePROSTOR_ID: TcxGridDBColumn;
    grd_TV_GostiSobeTIP_PROSTOR_ID: TcxGridDBColumn;
    grd_TV_GostiSobeTIP_PROSTORA: TcxGridDBColumn;
    grd_TV_GostiSobeNAZIV_OSEBA: TcxGridDBColumn;
    grd_TV_GostiSobeDATUM_ZAC: TcxGridDBColumn;
    grd_TV_GostiSobeDATUM_KON: TcxGridDBColumn;
    grd_TV_GostiSobeKOLIKO_SOB: TcxGridDBColumn;
    grd_TV_GostiSobeSOB: TcxGridDBColumn;
    grd_TV_GostiSobeKOLIKO_OSEB: TcxGridDBColumn;
    grd_TV_GostiSobeOSEB: TcxGridDBColumn;
    grd_TV_GostiSobeST_OSEB_SOBE: TcxGridDBColumn;
    grd_TV_GostiSobeST_GOSTOV_SOBE: TcxGridDBColumn;
    grd_TV_GostiSobeFIKSIRANA: TcxGridDBColumn;
    grd_TV_GostiSobeREZERV_PROSTORI_AI: TcxGridDBColumn;
    grd_TV_GostiSobeDOLOCILO_ID: TcxGridDBColumn;
    grd_TV_GostiGostiProstor_id: TcxGridDBColumn;
    Panel17: TPanel;
    Button4: TButton;
    Button5: TButton;
    btGostiPovezi: TButton;
    btGostiRazvezi: TButton;
    gvRepViews: TcxGridViewRepository;
    gvRepViews_TV_drzave: TcxGridDBTableView;
    gvRepViews_TV_drzaveDRZAVA_ID: TcxGridDBColumn;
    gvRepViews_TV_drzaveOZNAKA: TcxGridDBColumn;
    gvRepViews_TV_drzaveNAZIV: TcxGridDBColumn;
    gvRepViews_TV_dokumenti: TcxGridDBTableView;
    gvRepViews_TV_dokumentiNAZIV: TcxGridDBColumn;
    gvRepViews_TV_dokumentiDOKUMENT_TIP: TcxGridDBColumn;
    sqlSubGostCrmId: TStringField;
    edSpol: TcxDBRadioGroup;
    Shape1: TShape;
    Panel24: TPanel;
    Label14: TLabel;
    lbl_B_date: TLabel;
    pmPosiljDokNovo: TPopupMenu;
    pmiPonudba: TMenuItem;
    pmiPotrditev: TMenuItem;
    pmiStorno: TMenuItem;
    pmiDelovniNalog: TMenuItem;
    N2: TMenuItem;
    pmiEsporoiloPoMeri: TMenuItem;
    PopupMenu1: TPopupMenu;
    MenuItem1: TMenuItem;
    MenuItem2: TMenuItem;
    MenuItem3: TMenuItem;
    MenuItem4: TMenuItem;
    MenuItem5: TMenuItem;
    MenuItem6: TMenuItem;
    cpDokument1: TCategoryPanel;
    Panel18: TPanel;
    btnDokPon1: TButton;
    btnDokPot1: TButton;
    btnDokStor1: TButton;
    btnDokOst1: TButton;
    btnDokPol1: TButton;
    btnDokPripni1: TButton;
    cbDokAktualni: TcxCheckBox;
    Panel22: TPanel;
    grdDok1: TcxGrid;
    grdDok1Dokumenti_tv: TcxGridDBTableView;
    grdDok1Dokumenti_tvDOKUMENT_AI: TcxGridDBColumn;
    grdDok1Dokumenti_tvREZERVACIJA_ID: TcxGridDBColumn;
    grdDok1Dokumenti_tvTIP_DOKUMENT: TcxGridDBColumn;
    grdDok1Dokumenti_tvPOT_DOKUMENT: TcxGridDBColumn;
    grdDok1Dokumenti_tvOSEBA_ID: TcxGridDBColumn;
    grdDok1Dokumenti_tvOSEBA_NAZIV: TcxGridDBColumn;
    grdDok1Dokumenti_tvDATUM_DOKUMENTA: TcxGridDBColumn;
    grdDok1Dokumenti_tvDATUM_POSLAN: TcxGridDBColumn;
    grdDok1Dokumenti_tvVSEBINA: TcxGridDBColumn;
    grdDok1Dokumenti_tvSTATUS: TcxGridDBColumn;
    grdDok1Dokumenti_tvSTATUS_NAZIV: TcxGridDBColumn;
    grdDok1_lv: TcxGridLevel;
    Panel23: TPanel;
    btDok1Vsebina: TButton;
    btDok1Brisi: TButton;
    btDok1Nast: TButton;
    cpPosiljanjeDokumentacije: TCategoryPanel;
    Panel19: TPanel;
    btPosiljDokVsebina: TButton;
    btPosiljDokPonovi: TButton;
    btPosiljDokNast: TButton;
    btPosiljDokNovo: TcxButton;
    Panel20: TPanel;
    Panel21: TPanel;
    grdPosiljDok: TcxGrid;
    grdPosiljDokPoslano_tv: TcxGridDBTableView;
    grdPosiljDokPoslano_tvREZERV_POSILJ_DOK_AI: TcxGridDBColumn;
    grdPosiljDokPoslano_tvREZERVACIJA_ID: TcxGridDBColumn;
    grdPosiljDokPoslano_tvSUBJECT: TcxGridDBColumn;
    grdPosiljDokPoslano_tvNASLOV_PREJEMNIK: TcxGridDBColumn;
    grdPosiljDokPoslano_tvNASLOV_POSILJATELJ: TcxGridDBColumn;
    grdPosiljDokPoslano_tvNASLOV_REPLYTO: TcxGridDBColumn;
    grdPosiljDokPoslano_tvSTATUS: TcxGridDBColumn;
    grdPosiljDokPoslano_tvOSEBA_NAZIV: TcxGridDBColumn;
    grdPosiljDokPoslano_tvDATUM_KREIRANJA: TcxGridDBColumn;
    grdPosiljDokPoslano_tvDATUM_POSLAN: TcxGridDBColumn;
    grdPosiljDokPoslano_tvSTATUS_NAZIV: TcxGridDBColumn;
    grdPosiljDok_lv: TcxGridLevel;
    grdDok1Dokumenti_tvTIP_DOKUMENT_NAZIV: TcxGridDBColumn;
    btPosiljDokHitro: TcxButton;
    pmPosljiDokHitro: TPopupMenu;
    MenuItem11: TMenuItem;
    pmPosljiDokHitroNASLOV: TMenuItem;
    M1: TMenuItem;
    M2: TMenuItem;
    pmDokumenti1: TPopupMenu;
    pmDok1Vsebina: TMenuItem;
    pmDok1Uredi: TMenuItem;
    pmDok1Kopirajpotdodokumenta: TMenuItem;
    pmDok1Odprimestodatoteke: TMenuItem;
    pmDok1ShranikotPDF: TMenuItem;
    pmDok1Kopirajinuredi: TMenuItem;
    pmDok1Ponovnoposlji: TMenuItem;
    pmDok1HitroNASLOV: TMenuItem;
    pmDok1HitroPodmeni: TMenuItem;
    btnVsebGost: TButton;
    btnSFgost: TButton;
    btnRampe: TButton;
    brGostUvozi: TButton;
    cxDBMemo1: TcxDBMemo;
    cxDBCheckBox1: TcxDBCheckBox;
    btnDokPon: TButton;
    btnDokPot: TButton;
    btnDokStor: TButton;
    btnDokOst: TButton;
    btnDokPol: TButton;
    btnDokPripni: TButton;
    btnKoristi: TButton;
    btnPlaciloVracilo: TButton;
    Label16: TLabel;
    edPlacilaPlacnik: TDBEdit;
    edPlacilaPlacnikNaziv: TEdit;
    btPlacilaPlacnikSelect: TButton;
    btPlacilaPlacnikClear: TButton;
    btnEVrocanje: TButton;
    grdDok1Dokumenti_tvEVROCANJE_ID: TcxGridDBColumn;
    cxDBCheckBox2: TcxDBCheckBox;
    grdSubGost1: TwwDBGrid;
    sqlSubGostPRIIMEK: TStringField;
    sqlSubGostIME: TStringField;
    sqlSubGostTIP_OS_DOK: TStringField;
    sqlSubGostID_OS_DOK: TStringField;
    procedure cbStatusChange(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure edDatumExit(Sender: TObject);
    procedure btnNoviClick(Sender: TObject);
    procedure btnSpreminjanjeClick(Sender: TObject);
    procedure btnBrisanjeClick(Sender: TObject);
    procedure btnPostaClick(Sender: TObject);
    procedure grdDolocilaDblClick(Sender: TObject);
    procedure grdDolocilaKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure grdDolocilaKeyPress(Sender: TObject; var Key: Char);
    procedure btnPogodbaClick(Sender: TObject);
    procedure edPogodbaExit(Sender: TObject);
    procedure cbObratChange(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure edPartnerExit(Sender: TObject);
    procedure btnDodajanjePlacilaClick(Sender: TObject);
    procedure btnSpreminjanjePlacilaClick(Sender: TObject);
    procedure IzisiRacun;
    procedure btnBrisanjePlacilaClick(Sender: TObject);
    procedure grdPlacilaDblClick(Sender: TObject);
    procedure grdPlacilaKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edPartnerKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edPostaIDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edPogodbaKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnStornoClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure btnWordClick(Sender: TObject);
    procedure btnPartnerClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure btnGostClick(Sender: TObject);
    procedure edOsebaKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edOsebaChange(Sender: TObject);
    procedure cbStatusZdravExit(Sender: TObject);
    procedure btnKopiranjeClick(Sender: TObject);
    procedure btnDrzavaClick(Sender: TObject);
    procedure edDrzavaKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edDrzavaExit(Sender: TObject);
    procedure btnDodajanjePopustClick(Sender: TObject);
    procedure btnSpreminjanjePopustClick(Sender: TObject);
    procedure btnBrisanjePopustClick(Sender: TObject);
    procedure grdPopustDblClick(Sender: TObject);
    procedure grdPopustKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnRazbijClick(Sender: TObject);
    procedure edOsebaExit(Sender: TObject);
    procedure DatZdravnikKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure miObvestiloClick(Sender: TObject);
    procedure Potrdilo1Click(Sender: TObject);
    procedure Polonica1Click(Sender: TObject);
    procedure edProdajnikExit(Sender: TObject);
    procedure edProdajnikKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnProdajnikClick(Sender: TObject);
    procedure Obvestilorezervacija1Click(Sender: TObject);
    procedure Obvestilodoloilo1Click(Sender: TObject);
    procedure edOpcijaChange(Sender: TObject);
    procedure edOpcijaExit(Sender: TObject);
    procedure Ponudba1Click(Sender: TObject);
    procedure edPlacnikExit(Sender: TObject);
    procedure edPlacnikKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnPlacnikClick(Sender: TObject);
    procedure pnlBarvaClick(Sender: TObject);
    procedure btnBarvaClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure grdSubGostExit(Sender: TObject);
    procedure grdSubGostKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edOsebaEnter(Sender: TObject);
    procedure btnMailClick(Sender: TObject);
    procedure Obvestilovsadoloilo1Click(Sender: TObject);
    procedure cbStatusExit(Sender: TObject);
    procedure edPogodbaEnter(Sender: TObject);
    procedure btnOpombaDokClick(Sender: TObject);
    procedure Memo1Enter(Sender: TObject);
    procedure Memo1Exit(Sender: TObject);
    procedure grdSubGostCalcCellColors(Sender: TObject; Field: TField;
      State: TGridDrawState; Highlight: Boolean; AFont: TFont;
      ABrush: TBrush);
    procedure btnPzClick(Sender: TObject);
    procedure Polonicaakajoi1Click(Sender: TObject);
    procedure btn_W1Click(Sender: TObject);
    procedure btnBrowse1Clic(Sender: TObject);
    procedure btnBrowse2Click(Sender: TObject);
    procedure btnBrowse3Click(Sender: TObject);
    procedure btn_W2Click(Sender: TObject);
    procedure btn_W3Click(Sender: TObject);
    procedure btnKKClick(Sender: TObject);
    procedure pnlKKEnter(Sender: TObject);
    procedure pnlKKExit(Sender: TObject);
    procedure dbKKExit(Sender: TObject);
    procedure dbKKKeyPress(Sender: TObject; var Key: Char);
    procedure dbKKveljavnostKeyPress(Sender: TObject; var Key: Char);
    procedure dbKKcvcKeyPress(Sender: TObject; var Key: Char);
    procedure Storno1Click(Sender: TObject);
    procedure btnMail1Click(Sender: TObject);
    procedure btnMail2Click(Sender: TObject);
    procedure btnMail3Click(Sender: TObject);
    procedure Opozorilo1Click(Sender: TObject);
    procedure DBEmailExit(Sender: TObject);
    procedure cbVabiloExit(Sender: TObject);
    procedure cbSporocila_prekExit(Sender: TObject);
    procedure edAgentExit(Sender: TObject);
    procedure edAgentKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnAgentClick(Sender: TObject);
    procedure Obvestilooplailu1Click(Sender: TObject);
    procedure SpeedButton3Click(Sender: TObject);
    procedure btnBrowse4Click(Sender: TObject);
    procedure btnBrowse5Click(Sender: TObject);
    procedure btnBrowse6Click(Sender: TObject);
    procedure btnDokPripniClick(Sender: TObject);
    procedure btnDokOstClick(Sender: TObject);
    procedure btnDokPolClick(Sender: TObject);
    procedure btnDokPonClick(Sender: TObject);
    procedure btnDokPotClick(Sender: TObject);
    procedure btnDokStorClick(Sender: TObject);
    procedure btn_W4Click(Sender: TObject);
    procedure btn_W5Click(Sender: TObject);
    procedure btn_W6Click(Sender: TObject);
    procedure btnMail4Click(Sender: TObject);
    procedure btnMail5Click(Sender: TObject);
    procedure btnMail6Click(Sender: TObject);
    procedure grdDolocilaTitleClick(Column: TColumn);
    procedure btnOpombaClick(Sender: TObject);
    procedure cpKontaktniPodatkiExit(Sender: TObject);
    procedure cpSplosnoExit(Sender: TObject);
    procedure grdDolocilaDrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure btnDragonNovoClick(Sender: TObject);
    procedure grdDragonKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnDragonVsebinaClick(Sender: TObject);
    procedure btnDragonStornoClick(Sender: TObject);
    procedure btnTelClick(Sender: TObject);
    procedure dbTelExit(Sender: TObject);
    procedure DbGsmExit(Sender: TObject);
    procedure DBfaxExit(Sender: TObject);
    procedure grdAlarmiDblClick(Sender: TObject);
    procedure grdSubGostDblClick(Sender: TObject);
    procedure btnNovoAlarmiClick(Sender: TObject);
    procedure btnVsebinaAlarmiClick(Sender: TObject);
    procedure btnStornoAlarmiClick(Sender: TObject);
    procedure cbAllKronologClick(Sender: TObject);
    procedure cbJezikSkupinaExit(Sender: TObject);
    procedure cpAlarmiCollapse(Sender: TObject);
    procedure cpAlarmiExpand(Sender: TObject);
    procedure cpDodatnoCollapse(Sender: TObject);
    procedure cpDodatnoExpand(Sender: TObject);
    procedure cpDokumentCollapse(Sender: TObject);
    procedure cpDokumentExpand(Sender: TObject);
    procedure cpDolocilaCollapse(Sender: TObject);
    procedure cpDolocilaEnter(Sender: TObject);
    procedure cpKontaktCollapse(Sender: TObject);
    procedure cpKontaktExpand(Sender: TObject);
    procedure cpKronologijaExpand(Sender: TObject);
    procedure cpPlacilaCollapse(Sender: TObject);
    procedure cpPlacilaEnter(Sender: TObject);
    procedure cpPlacilaExpand(Sender: TObject);
    procedure cpPopustCollapse(Sender: TObject);
    procedure cpPopustEnter(Sender: TObject);
    procedure cpPopustExpand(Sender: TObject);
    procedure cpRezervacijaMouseWheel(Sender: TObject; Shift: TShiftState;
        WheelDelta: Integer; MousePos: TPoint; var Handled: Boolean);
    procedure cpRezervacijaMouseWheelDown(Sender: TObject; Shift: TShiftState;
        MousePos: TPoint; var Handled: Boolean);
    procedure cpRezervacijaMouseWheelUp(Sender: TObject; Shift: TShiftState;
        MousePos: TPoint; var Handled: Boolean);
    procedure cpSplosnoCollapse(Sender: TObject);
    procedure cpSplosnoExpand(Sender: TObject);
    procedure edZnes_avansKeyDown(Sender: TObject; var Key: Word; Shift:
        TShiftState);
    procedure ScrollBox1MouseWheel(Sender: TObject; Shift: TShiftState; WheelDelta:
        Integer; MousePos: TPoint; var Handled: Boolean);
    procedure ScrollBox1MouseWheelDown(Sender: TObject; Shift: TShiftState;
        MousePos: TPoint; var Handled: Boolean);
    procedure ScrollBox1MouseWheelUp(Sender: TObject; Shift: TShiftState; MousePos:
        TPoint; var Handled: Boolean);
    procedure SpeedButton10Click(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
    procedure SpeedButton2Click(Sender: TObject);
    procedure SpeedButton4Click(Sender: TObject);
    procedure SpeedButton5Click(Sender: TObject);
    procedure SpeedButton9Click(Sender: TObject);
    procedure cxGrid1DBTableView1FocusedRecordChanged(
      Sender: TcxCustomGridTableView; APrevFocusedRecord,
      AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure btnPosProstorAddClick(Sender: TObject);
    procedure cpNapotnicaCollapse(Sender: TObject);
    procedure cpNapotnicaExpand(Sender: TObject);
    procedure cpGostiCollapse(Sender: TObject);
    procedure cpGostiExpand(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure Button5Click(Sender: TObject);
    procedure btGostiDodajClick(Sender: TObject);
    procedure btGostiUrediClick(Sender: TObject);
    procedure btGostiBrisiClick(Sender: TObject);
    procedure btGostiPoveziClick(Sender: TObject);
    procedure btGostiRazveziClick(Sender: TObject);
    procedure grd_TV_GostiGostiCustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure grd_TV_GostiSobeCustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure cpGostiExit(Sender: TObject);
    procedure cpGostiEnter(Sender: TObject);
    procedure sqlSubGostCalcFields(DataSet: TDataSet);
    procedure edSpolEnter(Sender: TObject);
    procedure edSpolExit(Sender: TObject);
    procedure btnDokPon1Click(Sender: TObject);
    procedure btnDokPot1Click(Sender: TObject);
    procedure btnDokStor1Click(Sender: TObject);
    procedure btnDokOst1Click(Sender: TObject);
    procedure btDok1VsebinaClick(Sender: TObject);
    procedure btDok1BrisiClick(Sender: TObject);
    procedure btDok1NastClick(Sender: TObject);
    procedure grdDok1Dokumenti_tvDblClick(Sender: TObject);
    procedure pmiPonudbaClick(Sender: TObject);
    procedure btPosiljDokVsebinaClick(Sender: TObject);
    procedure btPosiljDokPonoviClick(Sender: TObject);
    procedure btPosiljDokNastClick(Sender: TObject);
    procedure grdPosiljDokPoslano_tvDblClick(Sender: TObject);
    procedure cbDokAktualniPropertiesChange(Sender: TObject);
    procedure grdDok1Dokumenti_tvSelectionChanged(Sender: TcxCustomGridTableView);
    procedure pmPosljiDokHitroNASLOVClick(Sender: TObject);
    procedure btnDokPripni1Click(Sender: TObject);
    procedure grdDok1Dokumenti_tvPOT_DOKUMENTGetProperties(Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AProperties: TcxCustomEditProperties);
    procedure pmDok1VsebinaClick(Sender: TObject);
    procedure pmDok1KopirajpotdodokumentaClick(Sender: TObject);
    procedure pmDok1OdprimestodatotekeClick(Sender: TObject);
    procedure pmDok1PonovnoposljiClick(Sender: TObject);
    procedure pmDok1UrediClick(Sender: TObject);
    procedure pmDok1KopirajinurediClick(Sender: TObject);
    procedure btnRampeClick(Sender: TObject);
    procedure btnVsebGostClick(Sender: TObject);
    procedure btnSFgostClick(Sender: TObject);
    procedure brGostUvoziClick(Sender: TObject);
    procedure grd_TV_GostiGostiPRIIMEKPropertiesValidate(Sender: TObject; var DisplayValue: TcxEditValue; var ErrorText: TCaption; var Error: Boolean);
    procedure grd_TV_GostiGostiInitEdit(Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit);
    procedure grd_TV_GostiGostiEditKeyDown(Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure btnKoristiClick(Sender: TObject);
    procedure btPlacilaPlacnikSelectClick(Sender: TObject);
    procedure btPlacilaPlacnikClearClick(Sender: TObject);
    procedure edPlacilaPlacnikKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure grdPlacilaCellClick(Column: TColumn);
    procedure btnPlaciloVraciloClick(Sender: TObject);
    procedure btnEVrocanjeClick(Sender: TObject);
    procedure grd_TV_GostiGostiPRIIMEKPropertiesChange(Sender: TObject);
    procedure grdSubGost1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure grd_TV_GostiGostiEditChanged(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem);
    procedure grd_TV_GostiGostiEditValueChanged(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem);
    procedure grd_TV_GostiGostiFocusedRecordChanged(
      Sender: TcxCustomGridTableView; APrevFocusedRecord,
      AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure grd_TV_GostiGostiEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure grd_TV_GostiGostiFocusedItemChanged(
      Sender: TcxCustomGridTableView; APrevFocusedItem,
      AFocusedItem: TcxCustomGridTableItem);
    procedure grd_TV_GostiGostiIMEPropertiesChange(Sender: TObject);
    procedure grdGostiSobeEnter(Sender: TObject);
  private
    { Private declarations }
    editingGridControl: TwinControl; // Variabla, ki drži kontrolo, ki se ureja v gridu
    Init : boolean;
    Stornirano, E_mail : boolean;
    FPrikaziDveProviziji : Boolean;
    FIzPogodbe, TestGost : Boolean;
    FIzNapotnice : Boolean;
    FStatRez : String;
    PrvaPog : Integer;
    NoviVnosKK,Odkodiran : boolean;

    ID_Gosta_tel: double;
    Telefon : string;
    DatumOpcijeSave : TDateTime;
    Procedure PripraviBMformo(pforma : Tform);
    procedure Postavi_cPanele;
    procedure Postavi_Info_splosno;
    procedure Postavi_Info_kontakt;
    procedure Postavi_Info_placil;
    procedure Postavi_Info_popust;
    procedure Postavi_Info_dodatno;
    procedure Postavi_Info_alarmi;
    procedure Postavi_Info_gosti;
    procedure Postavi_Info_dokument;
    procedure PostaviPanele(dostop : boolean);
    procedure PoazurirajDostopa_Prioriteta;
    procedure PoazurirajGumbeGrida;
    procedure PoazurirajGumbePlacil;
    procedure PoazurirajGumbePopust;
    procedure PoazurirajVidnostOpcije;
    procedure PoazurirajGumbeDokumentov;
    procedure PoazurirajPoljaNapotnice;
    procedure UpostevajPogodbo;
    procedure PoazurirajStatusRezervacije;
    procedure dsDolocilaDataChange(Sender: TObject; Field: TField);
    procedure PrepisiPogodbenePopuste(P_old,Pog : integer);
    procedure PrikaziCRM_HOTEL;
    procedure PodajSkupajDol_Sob_Oseb;
    function Odkodiraj_KK(Niz : string) : string;
    function Zakodiraj_KK(Niz : string) : string;
    procedure Kontroliraj_KK(Niz : string);
    procedure NapolniGostaRezervacija;
    procedure NapolniRezerv_Gosti;
//    function GostIzSifranta : boolean;
    procedure ObdelajCallCenter;
    procedure PripraviKronologijo;
//    var frmOpombeRezervacije: TfrmROpombe;
    procedure LoadOpombe;
    procedure PrikazKreiranjePosebnegaProstora;
    procedure OsveziCategoryPanele;
    const clRed = $006A6AFF;
    const clGreen = $0091FF91;
    const clLime = $0091FF91;
    procedure OdpriOknoZaPosiljanjeDok(rezid: Integer; pTipOkna: Byte; predpona: string); overload;
    procedure OdpriOknoZaPosiljanjeDok(rezid: Integer; pTipOkna: Byte; predpona: string; pTipPosiljanja: Byte); overload;
    procedure PrikaziRampe(Id : integer);
    procedure CmShownEditor(var Msg: TMsg); Message WM_User;
    procedure KontrolaObstojaGosta_grdSubGost1(Tekst : string);
    function GetDlgRezervDok: TdlgRezerv_dok;
  public
    { Public declarations }
    function Dodajanje:Boolean;
    function Spreminjanje:Boolean;
    function SpreminjanjeIzPonudbe:Boolean;
    function KopirajPogDolocilo:boolean;
    procedure PrepisiGostPopust(G_Id : double; PopId : integer; Proc : double);
    procedure PripraviInPosljiMail(PotW : string);
  end;

var
  dlgRezervacije: TdlgRezervacije;
  gostiFokusirani: Boolean;

implementation

uses DataRezervacije, DataDolocila, DialogDolocila,
  FinGlob,
  DataPogodbe, FormPogodbeniCenik,
  DialogOsnova, FrmPartnerOracle,
  RecpGlob, DataGosti, DataGostiIzbira,
  FormDodajPartner, Global_params, UnitListeREC, FormPogPopust, DataSQL,
  DataNapotnice, UnitKonvertSQL, DataPartner, DataPlacilaRez,
  FormPlacilaRez, FormTerminiZdravnik, FormIzpisAvRacuna, DataKronologija,
  FormRezervAvans, DialogGosti, Globals, FormProstoriRez,
  DataSobeRezervacije, AppGlob, UnitPrevod, FormOpombeCrmGost,
  RecpWord, StrFunc, Rezervacije, {DataOpombe, DialogOpombe,} FormTerminiDragon,
  DialogRezerv_alarmi, UnitRezervacijaPosebnegaProstora, FormStylesRcp, DataDrzaveSkupni, DataOsebniDokumenti,
  ShellApi, DataRezervDokumenti, DialogRezerv_dokNast, ClipBrd,
  DialogPalisada, FormUvozGosti, DataAIOsnovaSeqRCP, FormOpombaKK;

{$R *.DFM}

Procedure TdlgRezervacije.PripraviBMformo(pforma : Tform);
Begin
//pforma.WindowState:=wsMaximized;
  pforma.BorderIcons:=pforma.BorderIcons- [biMinimize];

  if Maximized_Rez_prm AND (pforma.WindowState=wsMaximized) then
    Exit;

  pforma.Top:=dlgRezervacije.Top; // 10 za border height
  pforma.left:=dlgRezervacije.Left;
  pforma.width:=dlgRezervacije.width;
  pforma.Height:=dlgRezervacije.Height;
  pforma.Position:=poDesigned;
  pforma.WindowState:=wsNormal;
End;

procedure TdlgRezervacije.PrepisiPogodbenePopuste(P_old,Pog : integer);
begin
  try
    dmSQL.Exec('delete from REZERV_POPUSTI where REZERV_POPUSTI.POG_REZ_ID='+IntToStr(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger)+
               ' and REZERV_POPUSTI.POPUST_ID in (select POGODBA_POPUSTI.POPUST_ID from POGODBA_POPUSTI,POPUST '+
               ' where POGODBA_POPUSTI.POPUST_ID = POPUST.POPUST_ID '+
                 ' and POPUST.VRSTA = '''+'R'''+
                 ' and POGODBA_POPUSTI.POG_REZ_ID in ('+IntToStr(P_old)+','+IntToStr(Pog)+'))', 'dbRecepc');

    if Pog <> 0 then
      dmSQL.Exec('insert INTO REZERV_POPUSTI (POG_REZ_ID, POPUST_ID, ODSTOTEK, ZNESEK, VALUTA_ID, POZICIJA) '+
                 '(select '+IntToStr(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger)+
                       ', POGODBA_POPUSTI.POPUST_ID, POGODBA_POPUSTI.ODSTOTEK'+
                       ', POGODBA_POPUSTI.ZNESEK, POGODBA_POPUSTI.VALUTA_ID, POGODBA_POPUSTI.POZICIJA '+
                  ' from POGODBA_POPUSTI,POPUST '+
                 ' where POGODBA_POPUSTI.POPUST_ID = POPUST.POPUST_ID '+
                   ' and POPUST.VRSTA = '''+'R'''+
                   ' and POGODBA_POPUSTI.POG_REZ_ID='+IntToStr(Pog)+')', 'dbRecepc');
  except
  end;
end;

procedure TdlgRezervacije.PrepisiGostPopust(G_Id : double; PopId : integer; Proc : double);
var
  ProcStr : string;
begin
  if G_Id <> 0 then
  try
    if PopId <> 0 then
      dmSQL.Exec('delete from REZERV_POPUSTI where REZERV_POPUSTI.POG_REZ_ID='+IntToStr(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger)+
                 ' and REZERV_POPUSTI.POPUST_ID = '+IntToStr(PopId), 'dbRecepc');

    dmSQL.Exec('delete from REZERV_POPUSTI where REZERV_POPUSTI.POG_REZ_ID='+IntToStr(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger)+
               ' and REZERV_POPUSTI.POPUST_ID in (select POPUST_ID from PARTNER_POPUST '+
                   'where PARTNER_ID='+FloatToStr(G_Id)+
                    ' and PART_GOST=1 and (OBRAT_ID is null OR OBRAT_ID = '+IntToStr(TekociObrat)+'))', 'dbRecepc');


    dmSQL.Exec('insert INTO REZERV_POPUSTI (POG_REZ_ID, POPUST_ID, ODSTOTEK, POZICIJA) '+
               '(select '+IntToStr(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger)+
               ', POPUST_ID, ODSTOTEK, '+IntToStr(1)+' from PARTNER_POPUST '+
                   'where PARTNER_ID='+FloatToStr(G_Id)+
                    ' and PART_GOST=1 and (OBRAT_ID is null OR OBRAT_ID = '+IntToStr(TekociObrat)+'))', 'dbRecepc');


    if PopId <> 0 then begin
      dmSQL.Query('SELECT POPUST_ID from REZERV_POPUSTI where POG_REZ_ID='+IntToStr(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger)+
                 ' and POPUST_ID = '+IntToStr(PopId), 'dbRecepc');
      if dmSQL.Prazno then begin
        str(Proc:13:2,ProcStr);
        dmSQL.Exec('insert INTO REZERV_POPUSTI (POG_REZ_ID, POPUST_ID, ODSTOTEK, POZICIJA) '+
                   ' values('+IntToStr(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger)+
                          ','+IntToStr(PopId)+','+ ProcStr +','+IntToStr(1)+')', 'dbRecepc');
      end;
    end;

    frmPogPopust.sqlPopust.Close;
    frmPogPopust.sqlPopust.Open;

  except
  end;
end;

procedure TdlgRezervacije.OsveziCategoryPanele;
begin
  // Osveži vse, ki so vidni
  if (cpDolocila.Visible) and (cpDolocila.Collapsed = False) then
  begin
    cpDolocila.Height := cpDolocila.Height + 1;
    cpDolocila.Height := cpDolocila.Height - 1;
  end;
  if (cpDokument.Visible) and (cpDokument.Collapsed = False) then
  begin
    cpDokument.Height := cpDokument.Height + 1;
    cpDokument.Height := cpDokument.Height - 1;
  end;
  if (cpPlacila.Visible) and (cpPlacila.Collapsed = False) then
  begin
    cpPlacila.Height := cpPlacila.Height + 1;
    cpPlacila.Height := cpPlacila.Height - 1;
  end;
  if (cpAlarmi.Visible) and (cpAlarmi.Collapsed = False) then
  begin
    cpAlarmi.Height := cpAlarmi.Height + 1;
    cpAlarmi.Height := cpAlarmi.Height - 1;
  end;
  if (cpGosti.Visible) and (cpGosti.Collapsed = False) then
  begin
    cpGosti.Height := cpGosti.Height + 1;
    cpGosti.Height := cpGosti.Height - 1;
  end;
  if (cpDragon.Visible) and (cpDragon.Collapsed = False) then
  begin
    cpDragon.Height := cpDragon.Height + 1;
    cpDragon.Height := cpDragon.Height - 1;
  end;
  if (cpKronologija.Visible) and (cpKronologija.Collapsed = False) then
  begin
    cpKronologija.Height := cpKronologija.Height + 1;
    cpKronologija.Height := cpKronologija.Height - 1;
  end;
end;

procedure TdlgRezervacije.PrikazKreiranjePosebnegaProstora;
begin
  if (dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger > 0) and (dmGlaveRezervacij.tblGlaveRezervacijOBRAT_ID.AsInteger > 0) and (dmGlaveRezervacij.tblGlaveRezervacijPROSTOR_ID.AsInteger <= 0) then
  begin
    btnPosProstorAdd.Enabled := True;
    cbPosProstorAutocreate.Enabled := True;
  end
  else
  begin
    btnPosProstorAdd.Enabled := False;
    cbPosProstorAutocreate.Enabled := False;
  end;
end;

procedure TdlgRezervacije.NapolniGostaRezervacija;
var
  jezik: Integer;
  valuta: Integer;
begin
  with dmGlaveRezervacij do
  begin
    {if (Recepcija_prm='DELFIN') and (sqlSubGostPARTNER_ID.AsInteger<>0) and (tblGlaveRezervacijPARTNER_ID.AsInteger=0) then begin
        tblGlaveRezervacij['PARTNER_ID'] := sqlSubGostPARTNER_ID.AsInteger;
        edNazivPartnerja.Text := NazivPartnerja(tblGlaveRezervacijPARTNER_ID.AsInteger);
      end;}
    tblGlaveRezervacij['NAZIV_OSEBA'] := sqlSubGostNAZIV.AsString;
    tblGlaveRezervacij['NAS_ULICA'] := sqlSubGostNAS_ULICA.AsString;
    tblGlaveRezervacij['POSTA_ID'] := sqlSubGostNAS_POSTA.AsString;
    tblGlaveRezervacij['NAS_POSTA'] := sqlSubGostNAS_KRAJ.AsString;
    tblGlaveRezervacij['TEL'] := sqlSubGostTEL.AsString;
    tblGlaveRezervacij['TEL_GSM'] := sqlSubGostTEL_GSM.AsString;
    tblGlaveRezervacij['FAX'] := sqlSubGostFAX.AsString;
    tblGlaveRezervacij['EMAIL'] := sqlSubGostEMAIL.AsString;
    tblGlaveRezervacij['SPOROCILA'] := sqlSubGostSPOROCILA.AsString;
    tblGlaveRezervacij['SPOROCILA_PREK'] := sqlSubGostSPOROCILA_PREK.AsString;
    tblGlaveRezervacij['SPOL'] := sqlSubGostSPOL.AsString;
    tblGlaveRezervacij['DRZAVA_ID'] := sqlSubGostDRZAVA_ID.AsInteger;
    edNazivDrzava.Text := NazivDrzave(dmGlaveRezervacij.tblGlaveRezervacijDRZAVA_ID.AsInteger, jezik, valuta);
    SifraGosta := sqlSubGostGOST_ID.Value;
    dmKronologija.gdpr_gost(AppGlob.Uporabnik, SifraGosta, 1, 'HIS', c_gdrp_gost_vpogled);
    PrepisiGostPopust(SifraGosta, sqlSubGostPOPUST_ID.AsInteger, sqlSubGostODSTOTEK.AsFloat);
    PrikaziCRM_HOTEL;

    if edNaslov.CanFocus then
      edNaslov.SetFocus;
  end;
end;

procedure TdlgRezervacije.NapolniRezerv_Gosti;
var
  jezik: Integer;
  valuta: Integer;
begin
  with dmGlaveRezervacij do
  begin

//    sqlRezerv_gostiGOST_ID: TFloatField;
    sqlRezerv_gostiPRIIMEK.AsString := sqlSubGostPRIIMEK.AsString;
    sqlRezerv_gostiIME.AsString := sqlSubGostIME.AsString;
    sqlRezerv_gostiSPOL.AsString := sqlSubGostSPOL.AsString;
    sqlRezerv_gostiDAT_ROJSTVA.AsDateTime := sqlSubGostDAT_ROJSTVA.AsDateTime;
    sqlRezerv_gostiDRZAVA_ID.AsInteger := sqlSubGostDRZAVA_ID.AsInteger;
    sqlRezerv_gostiTIP_OS_DOK.AsString := sqlSubGostTIP_OS_DOK.AsString;
    sqlRezerv_gostiID_OS_DOK.AsString := sqlSubGostID_OS_DOK.AsString;

    grdSubGost1.Visible := false;

    if grdGostiGosti.CanFocus then
      grdGostiGosti.SetFocus;


  end;
end;


function TdlgRezervacije.Dodajanje:Boolean;
var
  jezik,valuta : Integer;
begin
  FIzPogodbe := dmGlaveRezervacij.IzPogodbe;
  FIzNapotnice := dmGlaveRezervacij.IzNapotnice;
  TestGost := false;
  dmGlaveRezervacij.JeIzPonudbe := false;
  UpostevajPogodbo;
  cbObrat.Enabled := True;
//  if cbobrat.CanFocus then // marjan 27.07.2018
//    cbObrat.SetFocus;
  with dmGlaveRezervacij do
    begin
      tblGlaveRezervacij.Insert;
      tblGlaveRezervacij['PROSTOR_AUTOCREATE'] := 0;
      if TekociStatus<>'' then
        tblGlaveRezervacij['STATUS'] := TekociStatus;
      if FIzPogodbe then begin{ prenesemo dodatne podatke }
        tblGlaveRezervacij['PARTNER_ID'] := dmPogodbe.tblPogodbe['POG_PARTNER_ID'];
        if dmPogodbe.tblPogodbeNAR_PARTNER_ID.AsInteger<>0 then
          tblGlaveRezervacijNAR_PARTNER_ID.asInteger := dmPogodbe.tblPogodbeNAR_PARTNER_ID.AsInteger;
        tblGlaveRezervacij['NAC_OBRAC_PRO'] := dmPogodbe.tblPogodbe['NAC_OBRAC_PRO'];
        tblGlaveRezervacij['ZNE_PROVIZIJA1'] := dmPogodbe.tblPogodbe['ZNE_PROVIZIJA1'];
        tblGlaveRezervacij['ZNE_PROVIZIJA2'] := dmPogodbe.tblPogodbe['ZNE_PROVIZIJA2'];
        if (dmPogodbe.tblPogodbeOSEBA_ID.AsInteger<>0) AND (PrometNosilec_pog_prm OR (Recepcija_prm='KRKA_ZDR')) then
          tblGlaveRezervacij['NOSILEC_ID'] := dmPogodbe.tblPogodbeOSEBA_ID.AsInteger;
        PrepisiPogodbenePopuste(0,tblGlaveRezervacijPOGODBA_ID.AsInteger);
      end;

      if FIzNapotnice then begin
        tblGlaveRezervacij['PARTNER_ID;NAZIV_OSEBA;NAS_ULICA;POSTA_ID;NAS_POSTA;DRZAVA_ID;SPOL;DAT_REZERVACIJA;DAT_OPCIJA;ZZZS_ZDRAV;STEVILO_DNI;DAT_ZDRAVNIK'] :=
          dmNapotnice.sqlNapot_lista['PARTNER_ID;NAZIV_OSEBA;NAS_ULICA;POSTA_ID;NAS_POSTA;DRZAVA_ID;SPOL;DAT_IZDAJE;DAT_PREJEM;ZZZS_ZDRAV;STEVILO_DNI;DAT_ZDRAVNIK'];
        SifraGosta := dmNapotnice.sqlNapot_listaGOST_ID.Value;
        if SifraGosta<>0 then begin
          dmsql.query('SELECT TEL, TEL_GSM, FAX, EMAIL FROM GOST WHERE GOST_ID='+FloatToStr(SifraGosta),'dbRecepc');
          if (not dmsql.Prazno) then begin
            if dmsql.sql.fieldbyname('TEL').AsString<>'' then
              tblGlaveRezervacij['TEL'] := dmsql.sql.fieldbyname('TEL').AsString;
            if dmsql.sql.fieldbyname('TEL_GSM').AsString<>'' then
              tblGlaveRezervacij['TEL_GSM'] := dmsql.sql.fieldbyname('TEL_GSM').AsString;
            if dmsql.sql.fieldbyname('FAX').AsString<>'' then
              tblGlaveRezervacij['FAX'] := dmsql.sql.fieldbyname('FAX').AsString;
            if dmsql.sql.fieldbyname('EMAIL').AsString<>'' then
              tblGlaveRezervacij['EMAIL'] := dmsql.sql.fieldbyname('EMAIL').AsString;
          end;
        end;

        dmKronologija.gdpr_gost(AppGlob.Uporabnik, SifraGosta, 1, 'HIS', c_gdrp_gost_vpogled);
        tblGlaveRezervacijNAS_ZNAK.AsString := IntToStr(dmNapotnice.sqlNapot_listaNAPOTNICA_ID.AsInteger);
        if tblGlaveRezervacij['DRZAVA_ID'] = null then
          tblGlaveRezervacij['DRZAVA_ID'] := DrzavaDomaci_prm;


        edNazivPartnerja.Text := NazivPartnerja(tblGlaveRezervacijPARTNER_ID.AsInteger);
        if tblGlaveRezervacijPOGODBA_ID.AsInteger <> 0 then begin
          edNazivPartnerjaPog.Text := NazivPartnerjaIzPog(tblGlaveRezervacijPOGODBA_ID.AsInteger);
        end
        else
          edNazivPartnerjaPog.Clear;
        edNazivPartnerjaPog.Visible := (tblGlaveRezervacijPOGODBA_ID.AsInteger <> 0) AND (edNazivPartnerjaPog.Text<>edNazivPartnerja.Text);
        edOpisPog.Visible := tblGlaveRezervacijPOGODBA_ID.AsInteger <> 0;

        edNazivDrzava.Text := NazivDrzave(tblGlaveRezervacijDRZAVA_ID.AsInteger,jezik,valuta);
        edNazivPlacnika.Text := NazivPartnerja(tblGlaveRezervacijNAR_PARTNER_ID.AsInteger);
        edPlacilaPlacnikNaziv.Text := NazivPartnerja(tblGlaveRezervacijAVANS_PARTNER_ID.AsInteger);

        if DefProdajnik_nap_prm <> 0 then
          tblGlaveRezervacij['NOSILEC_ID'] := DefProdajnik_nap_prm;

        {tblGlaveRezervacij['PARTNER_ID'] := dmNapotnice.sqlNapotnice['PARTNER_ID'];
        tblGlaveRezervacij['NAZIV_OSEBA'] := dmNapotnice.sqlNapotnice['NAZIV_OSEBA'];
        tblGlaveRezervacij['NAS_ULICA'] := dmNapotnice.sqlNapotnice['NAS_ULICA'];
        tblGlaveRezervacij['POSTA_ID'] := dmNapotnice.sqlNapotnice['POSTA_ID'];
        N+AZIV_OSEBA;NAS_ULICA;POSTA_ID;NAS_POSTA;TEL;FAX;EMAIL;DRZAVA_ID}
      end;

      Caption := PrevedenTekst('Nova rezervacija (')+
                 IntToStr(tblGlaveRezervacijREZERVACIJA_ID.AsInteger)+')';
      btnTEL.Visible := CallC_prm;

      repeat

        dmDolocila.RefreshDolocilo;

        Result := ShowModal = mrOk;
        if Result then
          begin
            if tblGlaveRezervacij.State<>dsBrowse then
              tblGlaveRezervacij.Post;
            dmKronologija.gdpr_rezervacija(AppGlob.Uporabnik, tblGlaveRezervacijREZERVACIJA_ID.AsInteger, 1, 'HIS', c_gdrp_gost);
          end
        else
          begin
            tblGlaveRezervacij.Cancel;
//            dmDolocila.TekociPrikaz := Null;
          end;
      until tblGlaveRezervacij.State=dsBrowse;
    end;
    btnTEL.Visible := false;
end;

function TdlgRezervacije.Spreminjanje:Boolean;
begin
  FIzPogodbe := dmGlaveRezervacij.IzPogodbe;
  TestGost := false;
  dmGlaveRezervacij.JeIzPonudbe := false;
  UpostevajPogodbo;
//  ActiveControl := cbStatus;
//  if edDatum.CanFocus then
//    edDatum.setfocus;
  with dmGlaveRezervacij do
    begin
      tblGlaveRezervacij.Edit;
      Caption := PrevedenTekst('Spreminjanje rezervacije (')+
                 IntToStr(tblGlaveRezervacijREZERVACIJA_ID.AsInteger)+')';
      dmKronologija.gdpr_rezervacija(AppGlob.Uporabnik, tblGlaveRezervacijREZERVACIJA_ID.AsInteger, 1, 'HIS', c_gdrp_gost_vpogled);
      repeat

        dmDolocila.RefreshDolocilo;

        Result := ShowModal = mrOk;
        if Result then
          begin
            if tblGlaveRezervacij.State<>dsBrowse then
              tblGlaveRezervacij.Post
          end
        else
          tblGlaveRezervacij.Cancel;
      until tblGlaveRezervacij.State=dsBrowse;
    end;
end;

function TdlgRezervacije.SpreminjanjeIzPonudbe:Boolean;
begin
  FIzPogodbe := dmGlaveRezervacij.IzPogodbe;
  TestGost := false;
  dmGlaveRezervacij.JeIzPonudbe := true;
  UpostevajPogodbo;
//  ActiveControl := cbStatus;
//  if edDatum.CanFocus then
//    edDatum.setfocus;
  with dmGlaveRezervacij do
    begin
      tblGlaveRezervacij.Edit;
      Caption := PrevedenTekst('Vpis rezervacije (')+
                 IntToStr(tblGlaveRezervacijREZERVACIJA_ID.AsInteger)+')';
      dmKronologija.gdpr_rezervacija(AppGlob.Uporabnik, tblGlaveRezervacijREZERVACIJA_ID.AsInteger, 1, 'HIS', c_gdrp_gost_vpogled);
      repeat

        dmDolocila.RefreshDolocilo;

        Result := ShowModal = mrOk;
        if Result then begin
          if tblGlaveRezervacij.State<>dsBrowse then
            tblGlaveRezervacij.Post;
        end;

      until (tblGlaveRezervacij.State=dsBrowse);

    end;
  dmGlaveRezervacij.JeIzPonudbe := false;
end;

function TdlgRezervacije.KopirajPogDolocilo : boolean;
begin
  Result := true;
  dmGlaveRezervacij.JeIzPonudbe := false;
//  if grdDolocila.CanFocus then
//    grdDolocila.setfocus;

  with dmDolocila do begin
    JeKopija := true;
    JeRazbij := false;
    OpombaJePolna := false;
    dlgDolocila.Dodajanje;
    JeKopija := false;
    OpombaJePolna := false;
  end;


  PodajSkupajDol_Sob_Oseb;
  PoazurirajGumbeGrida;

  with dmGlaveRezervacij do
    begin
      tblGlaveRezervacij.Edit;
      Caption := PrevedenTekst('Spreminjanje rezervacije (')+
                 IntToStr(tblGlaveRezervacijREZERVACIJA_ID.AsInteger)+')';
      dmKronologija.gdpr_rezervacija(AppGlob.Uporabnik, tblGlaveRezervacijREZERVACIJA_ID.AsInteger, 1, 'HIS', c_gdrp_gost_vpogled);

      repeat

        dmDolocila.RefreshDolocilo;

        Result := ShowModal = mrOk;
        if Result then
          begin
            if tblGlaveRezervacij.State<>dsBrowse then
              tblGlaveRezervacij.Post
          end
        else
          tblGlaveRezervacij.Cancel;
      until tblGlaveRezervacij.State=dsBrowse;
    end;

end;

procedure TdlgRezervacije.UpostevajPogodbo;
begin
  edPogodba.Enabled := not FIzPogodbe;
  btnPogodba.Enabled := not FIzPogodbe;

//  edPogodba.Visible := not FIzPogodbe;
//  btnPogodba.Visible := not FIzPogodbe;
//  lblPogodba.Visible := not FIzPogodbe;
//  edPartner.Enabled := not FIzPogodbe;
//  btnPartner.Enabled := not FIzPogodbe;
end;

procedure TdlgRezervacije.cbVabiloExit(Sender: TObject);
var
  jezik,valuta : Integer;
  ok : boolean;
begin
  if (ActiveControl=btnCancel) then Exit;

  if (Recepcija_prm='KRKA_ZDR') AND
     (dmGlaveRezervacij.tblGlaveRezervacijEMAIL.AsString<>'') AND
     (dmGlaveRezervacij.tblGlaveRezervacijVABILO.AsString <> 'D') AND
     (dmGlaveRezervacij.tblGlaveRezervacijVABILO.AsString <> 'N') then begin
    MessageDlg(PrevedenTekst('Podatek ni podan!'),mtError,[mbOk],0);
    if cbVabilo.CanFocus then
       cbVabilo.setfocus;
    Exit;
  end;

  if (dmGlaveRezervacij.tblGlaveRezervacijVABILO.AsString <> 'D') then begin

    dmGlaveRezervacij.tblGlaveRezervacij['JEZIK_SK'] := null;
    cbJezikSkupina.Enabled := true; {false;}
    if (ActiveControl=nil) or (ActiveControl = cbJezikSkupina) then begin
      if cbSporocila_prek.CanFocus then
         cbSporocila_prek.setfocus;
      {if DBLookupComboBox1.Visible then
        ActiveControl := DBLookupComboBox1
      else
        ActiveControl := DBEdit4}
    end;

  end
  else begin
    cbJezikSkupina.Enabled := true;
    if (ActiveControl = btnCancel) OR (ActiveControl = nil) then exit;
//    if (ActiveControl=nil) or (ActiveControl = cbTipPlaciloid) or (ActiveControl = DBdokumentPl) then Begin
      if cbJezikSkupina.CanFocus then
         cbJezikSkupina.setfocus;
//    End;

    if (dmGlaveRezervacij.tblGlaveRezervacijJEZIK_SK.AsInteger = 0) AND
       (dmGlaveRezervacij.tblGlaveRezervacijDRZAVA_ID.AsInteger <> 0) then begin

      ok := false;
      if dmGlaveRezervacij.SifraGosta<>0 then begin
        dmsql.query('SELECT JEZIK_SK FROM GOST WHERE GOST_ID='+FloatToStr(dmGlaveRezervacij.SifraGosta),'dbRecepc');
        if (not dmsql.Prazno) AND (dmsql.sql.fieldbyname('JEZIK_SK').AsInteger<>0) then begin
          if dmGlaveRezervacij.tblGlaveRezervacij.State=dsBrowse then
            dmGlaveRezervacij.tblGlaveRezervacij.Edit;
          dmGlaveRezervacij.tblGlaveRezervacijJEZIK_SK.AsInteger := dmsql.sql.fieldbyname('JEZIK_SK').AsInteger;
          ok := true;
        end;
      end;

      if not ok then begin
        NazivDrzave(dmGlaveRezervacij.tblGlaveRezervacijDRZAVA_ID.AsInteger,jezik,valuta);
        if jezik<>0 then begin
          if dmGlaveRezervacij.tblGlaveRezervacij.State=dsBrowse then
            dmGlaveRezervacij.tblGlaveRezervacij.Edit;

          dmGlaveRezervacij.tblGlaveRezervacijJEZIK_SK.AsInteger := jezik;
        end;
      end;

    end;
  end;
end;

procedure TdlgRezervacije.cbSporocila_prekExit(Sender: TObject);
begin
  cbSporocila_prek.ItemIndex:=-1;
  if dmGlaveRezervacij.tblGlaveRezervacijSPOROCILA_PREK.AsString = PadChr('0',Length(dmGlaveRezervacij.tblGlaveRezervacijSPOROCILA_PREK.AsString),'0') then
    dmGlaveRezervacij.tblGlaveRezervacijSPOROCILA.AsString := 'N'
  else
    dmGlaveRezervacij.tblGlaveRezervacijSPOROCILA.AsString := 'D';
 if grdDolocila.CanFocus then
    grdDolocila.setfocus;

end;

procedure TdlgRezervacije.cbStatusChange(Sender: TObject);
var
  Z : integer;
begin
  if Init then Exit;

  with dmGlaveRezervacij,cbStatus do
    begin
      if tblGlaveRezervacij.State=dsBrowse then
        tblGlaveRezervacij.Edit;

      Z := Pos('Z',CrkeStatusa);
      if Z=0 then Z := 1;
      if ItemIndex = Z-1 then
        ItemIndex := 0;

      tblGlaveRezervacij['STATUS'] := CrkeStatusa[ItemIndex+1];
      TekociStatus := tblGlaveRezervacij['STATUS'];
    end;
  PoazurirajVidnostOpcije;
  PoazurirajPoljaNapotnice;
end;

procedure TdlgRezervacije.PoazurirajGumbeDokumentov;
begin
  btnDokPon.Enabled := true; //dmGlaveRezervacij.tblGlaveRezervacijSTATUS.AsString<>'P';
  btnDokPot.Enabled := (dmGlaveRezervacij.tblGlaveRezervacijSTATUS.AsString='P') OR
                       (dmGlaveRezervacij.tblGlaveRezervacijSTATUS.AsString='G') OR
                       (dmGlaveRezervacij.tblGlaveRezervacijSTATUS.AsString='Z') OR
                       (Recepcija_prm='KRKA_ZDR');

  btnDokPon1.Enabled := true; //dmGlaveRezervacij.tblGlaveRezervacijSTATUS.AsString<>'P';
  btnDokPot1.Enabled := (dmGlaveRezervacij.tblGlaveRezervacijSTATUS.AsString='P') OR
                        (dmGlaveRezervacij.tblGlaveRezervacijSTATUS.AsString='G') OR
                        (dmGlaveRezervacij.tblGlaveRezervacijSTATUS.AsString='Z') OR
                        (Recepcija_prm='KRKA_ZDR');
end;

procedure TdlgRezervacije.PoazurirajStatusRezervacije;
var
  I : Integer;
begin
  with dmGlaveRezervacij,cbStatus do
//    if ( (Recepcija_prm='LARIX') AND (tblGlaveRezervacijSTATUS.AsString<>'R') ) OR
//       ( (Recepcija_prm<>'LARIX') AND (tblGlaveRezervacijSTATUS.AsString<>'P') AND
//                                      (tblGlaveRezervacijSTATUS.AsString<>'Z') ) then
    if (tblGlaveRezervacijSTATUS.AsString<>StatusRezAvans_prm) AND (tblGlaveRezervacijSTATUS.AsString<>'Z') then
      begin
        if tblGlaveRezervacij.State=dsBrowse then
          tblGlaveRezervacij.Edit;

//        if Recepcija_prm='LARIX' then
//          tblGlaveRezervacijSTATUS.AsString := 'R'
//        else
//          tblGlaveRezervacijSTATUS.AsString := 'P';
        tblGlaveRezervacijSTATUS.AsString := StatusRezAvans_prm;

        tblGlaveRezervacij['DAT_OPCIJA'] := Null;
        TekociStatus := tblGlaveRezervacij['STATUS'];
        FStatRez := tblGlaveRezervacij['STATUS'];
        tblGlaveRezervacij.Post;
        I := Pos(TekociStatus,CrkeStatusa);
        if I=0 then I := 1;
        ItemIndex := I-1;
        PoazurirajVidnostOpcije;
        PoazurirajPoljaNapotnice;
      end;
end;

function PrivilegijOK : boolean;
begin
  Result := not Prioriteta_prm;

  if (not Result) AND (AppGlob.Privilegiji <> '') then
    Result := (AppGlob.Privilegiji[1] = 'X');{ OR
              (AppGlob.Privilegiji[1] = 'L');}
end;

function Privilegij_XX_OK : boolean;
begin
  Result := not Prioriteta_prm;

  if (not Result) AND (AppGlob.Privilegiji <> '') then
    Result := copy(AppGlob.Privilegiji,1,2) = 'XX';
end;

procedure TdlgRezervacije.FormShow(Sender: TObject);
var
  I,jezik,valuta : Integer;
  Nivo_id : Integer;
  Nivo : string;
  Stanje : double;
  BrisiDatum, BrisiStanje : string;
  sql_work: TFDQuery;
begin
  Init := true;
//  self.WindowState:=wsMaximized;
  dmDolocila.dsDolocila.OnDataChange := dsDolocilaDataChange;

  PostaviPanele(true);


  if ShowTujaSifraRez_prm then
    edTujaSif.ReadOnly := dmGlaveRezervacij.tblGlaveRezervacijOSEBA_ID.AsInteger = 9998;


  with dmGlaveRezervacij,cbStatus do
    begin
      {if tblGlaveRezervacij.state <> dsInsert then
        TekociStatus := tblGlaveRezervacij['STATUS'];}
      JeNapotnica := tblGlaveRezervacij['STATUS'] = 'Z';
      cbStatus.Enabled := not JeNapotnica;
      edDatum.ReadOnly := not JeNapotnica;

      if not FIzNapotnice then
        SifraGosta := 0;

      FStatRez := tblGlaveRezervacij['STATUS'];
      I := Pos(tblGlaveRezervacij['STATUS'],CrkeStatusa);
      if (not DefStatusRezNull_prm) AND (I=0) then I := 1;
      ItemIndex := I-1;
      PoazurirajVidnostOpcije;
      PoazurirajPoljaNapotnice;
      PoazurirajGumbeDokumentov;
      cbStatus.Enabled := not JeNapotnica;

      if (dmGlaveRezervacij.tblGlaveRezervacij.State=dsInsert) and cbObrat.CanFocus then
        cbObrat.SetFocus
      else if cbStatus.Enabled then
        cbStatus.SetFocus
      else if edDatum.CanFocus then
        edDatum.SetFocus;
    end;

  btnCancel.Enabled := True;
//  lblDrugaProvizija.Visible := FPrikaziDveProviziji;
//  lblProcent.Visible := FPrikaziDveProviziji;
//  fldDrugaProvizija.Visible := FPrikaziDveProviziji;
  cbObrat.Enabled := True;
  Stornirano := false;
  pnlPZ.Visible := false;
  Panel10.Visible := pnlPZ.Visible;
  if FIzPogodbe then
    begin
      cbObrat.Style := csDropDownList;
      cbObrat.ItemIndex := PozicijaObrata(dmGlaveRezervacij.tblGlaveRezervacijOBRAT_ID.AsInteger);
    end
  else
    begin
      cbObrat.Style := csDropDownList;
      cbObrat.ItemIndex := PozicijaObrata(dmGlaveRezervacij.tblGlaveRezervacijOBRAT_ID.AsInteger);
      {cbObrat.Style := csSimple;}
    end;
  if FIzPogodbe then begin
    edPartnerExit(Self);
    edNazivPlacnika.Text := NazivPartnerja(dmGlaveRezervacij.tblGlaveRezervacijNAR_PARTNER_ID.AsInteger);
    edNazivPartnerjaPog.Visible := false;
    edOpisPog.Visible := false;
  end
  else if not FIzNapotnice then begin
    if dmGlaveRezervacij.tblGlaveRezervacij.State=dsInsert then begin
      edNazivPartnerja.Clear;
      edNazivPartnerjaPog.Clear;
      edNazivPartnerjaPog.Visible := false;
      edOpisPog.Visible := false;
      edNazivPlacnika.Clear;
    end
    else begin
      if dmGlaveRezervacij.tblGlaveRezervacijPARTNER_ID.AsInteger<>0 then
        edNazivPartnerja.Text := NazivPartnerja(dmGlaveRezervacij.tblGlaveRezervacijPARTNER_ID.AsInteger)
      else
        edNazivPartnerja.Clear;

      if dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger <> 0 then begin
        edNazivPartnerjaPog.Text := NazivPartnerjaIzPog(dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger);
      end
      else
        edNazivPartnerjaPog.Clear;
      edNazivPartnerjaPog.Visible := (dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger <> 0) AND (edNazivPartnerjaPog.Text<>edNazivPartnerja.Text);
      edOpisPog.Visible := dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger <> 0;

      if dmGlaveRezervacij.tblGlaveRezervacijNAR_PARTNER_ID.AsInteger<>0 then
        edNazivPlacnika.Text := NazivPartnerja(dmGlaveRezervacij.tblGlaveRezervacijNAR_PARTNER_ID.AsInteger)
      else
        edNazivPlacnika.Clear;
    end;
  end;

  {if dmGlaveRezervacij.tblGlaveRezervacij.State=dsInsert then
    edNazivDrzava.Clear
  else}

  edNazivDrzava.Text := NazivDrzave(dmGlaveRezervacij.tblGlaveRezervacijDRZAVA_ID.AsInteger,jezik,valuta);
//  if edNazivProdajnik.Visible then
  edNazivProdajnik.Text := NazivOsebja(dmGlaveRezervacij.tblGlaveRezervacijNOSILEC_ID.AsInteger);


  if edNazivAgent.Visible then
    edNazivAgent.Text := NazivOsebja(dmGlaveRezervacij.tblGlaveRezervacijAGENT_ID.AsInteger);

  cbJezikSkupina.Enabled := true; {dmGlaveRezervacij.tblGlaveRezervacijVABILO.AsString = 'D';}


  if dmGlaveRezervacij.tblGlaveRezervacijBARVA.AsInteger <> 0 then
    pnlBarva.Color := dmGlaveRezervacij.tblGlaveRezervacijBARVA.AsInteger
  else
    pnlBarva.Color := clBtnFace;


  if dmGlaveRezervacij.GostIzSifranta AND (dmGlaveRezervacij.SifraGosta<>0) then
    dmKronologija.gdpr_gost(AppGlob.Uporabnik, dmGlaveRezervacij.SifraGosta, 1, 'HIS', c_gdrp_gost_vpogled);

  if Vpogled_rez_prm AND (dmGlaveRezervacij.tblGlaveRezervacij.State<>dsInsert) then begin
    if Vpogled_rez_obrat0_prm then
        dmKronologija.VpisiKronologijo(0 ,AppGlob.Uporabnik,Now,
                         'VPOGLED V REZERVACIJE - REZ:'+
                         IntToStr(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger)+
                         ' - '     + dmGlaveRezervacij.tblGlaveRezervacijNAZIV_OSEBA.AsString)
    else
        dmKronologija.VpisiKronologijo(dmGlaveRezervacij.tblGlaveRezervacijOBRAT_ID.AsInteger,AppGlob.Uporabnik,Now,
                         'VPOGLED V REZERVACIJE - REZ:'+
                         IntToStr(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger)+
                         ' - '     + dmGlaveRezervacij.tblGlaveRezervacijNAZIV_OSEBA.AsString);
  end;

  if SAVA_Tocka_prm AND dmGlaveRezervacij.GostIzSifranta AND (dmGlaveRezervacij.SifraGosta<>0) AND
     JeCRM_Gost_1(dmGlaveRezervacij.SifraGosta, Nivo_id, Nivo, Stanje, BrisiDatum, BrisiStanje) then begin
//     JeCRM_Gost  (dmGlaveRezervacij.SifraGosta, Nivo, Stanje) then begin
    pnlPZ.Visible := true;
    Panel10.Visible := pnlPZ.Visible;
    lbl_R_vr.Caption := Nivo;
    lbl_K_vr.Caption := FormatFloat('##,###,##0.00', Stanje);
    lbl_B_date.Caption := BrisiDatum;
  end;

  with frmPogPopust do begin
    sqlPopust.SQL.Clear;
    sqlPopust.SQL.Add('SELECT * FROM REZERV_POPUSTI '+
                      'WHERE POG_REZ_ID = '+IntToStr(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger)+
                      ' ORDER BY POZICIJA');
    {sqlPopust.paramByName('Rez').AsInteger := dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger;}
    sqlPopust.Open;
    Pog_Rez := 1;
  end;

  with dmPlacilaRez do begin
    sqlPlacila.Close;
    sqlPlacila.SQL.Clear;
    sqlPlacila.SQL.Add('SELECT * FROM RACUNI_PLACILA '+
                        'WHERE REZERVACIJA_ID = :Rez '+
                         ' and STATUS<>3');
    sqlPlacila.paramByName('Rez').AsInteger:=dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger;
    sqlPlacila.Open;
  end;

  if (RezOtrok_prm OR RezOtrokPopust_prm) then
    grdDolocila.Columns.Items[7].Title.Caption := PrevedenTekst('Oseb(otrok)')
  else
    grdDolocila.Columns.Items[7].Title.Caption := PrevedenTekst('Št. oseb');
  grdDolocila.Columns.Items[13].Visible := VerzijaDok_prm;
  grdDolocila.Columns.Items[14].Visible := DolociloRez_Placnik_prm;

  if Dragon_prm then begin
    frmTerminiDragon.sqlRezerv_tran.Close;
    frmTerminiDragon.sqlRezerv_tran.paramByName('Rez').AsInteger:=dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger;
    frmTerminiDragon.sqlRezerv_tran.Open;
  end;

  if RezervAlarmi_prm then begin
    dmGlaveRezervacij.sqlRezerv_alarmi.Close;
    dmGlaveRezervacij.sqlRezerv_alarmi.paramByName('REZERVACIJA_ID').AsInteger:=dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger;
    dmGlaveRezervacij.sqlRezerv_alarmi.Open;
  end;

  if Rezerv_gosti_prm then begin
    dmGlaveRezervacij.sqlRezerv_gosti.Close;
    dmGlaveRezervacij.sqlRezerv_gosti.paramByName('REZERVACIJA_ID').AsInteger:=dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger;
//    dmGlaveRezervacij.sqlRezerv_gosti.Open;

    dmGlaveRezervacij.sqlRezerv_rooming.Close;
    dmGlaveRezervacij.sqlRezerv_rooming.paramByName('REZERVACIJA_ID').AsInteger:=dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger;
//    dmGlaveRezervacij.sqlRezerv_rooming.Open;
  end;

  if dmGlaveRezervacij.tblGlaveRezervacijAVANS_PARTNER_ID.AsInteger <> 0
    then edPlacilaPlacnikNaziv.Text := NazivPartnerja(dmGlaveRezervacij.tblGlaveRezervacijAVANS_PARTNER_ID.AsInteger)
    else edPlacilaPlacnikNaziv.Clear;

  Postavi_cPanele;

  PodajSkupajDol_Sob_Oseb;

  Postavi_Info_dodatno;
  Postavi_Info_alarmi;
  Postavi_Info_gosti;


  PoazurirajGumbeGrida;
  PoazurirajGumbePlacil;
  PoazurirajGumbePopust;

  PoazurirajDostopa_Prioriteta;


  if Recepcija_prm = 'ADRIA' then begin
    cbProcAvans.Items.Clear;
    cbProcAvans.Items.Add('0 %'+#9+'');
    cbProcAvans.Items.Add('15 %'+#9+'15');
    cbProcAvans.Items.Add('30 %'+#9+'30');
    cbProcAvans.Items.Add('50 %'+#9+'50');
    cbProcAvans.Items.Add('100 %'+#9+'100');
  end
  else if Recepcija_prm = 'LARIX' then begin
    cbProcAvans.Items.Clear;
    cbProcAvans.Items.Add('0 %'+#9+'');
    cbProcAvans.Items.Add('30 %'+#9+'30');
    cbProcAvans.Items.Add('50 %'+#9+'50');
    cbProcAvans.Items.Add('100 %'+#9+'100');
  end
  else if Recepcija_prm = 'DOBRNA' then begin
    cbProcAvans.Items.Clear;
    cbProcAvans.Items.Add('0 %'+#9+'');
    cbProcAvans.Items.Add('30 %'+#9+'30');
    cbProcAvans.Items.Add('40 %'+#9+'40');
    cbProcAvans.Items.Add('50 %'+#9+'50');
    cbProcAvans.Items.Add('100 %'+#9+'100');
  end
  else if Recepcija_prm = 'BLED_GHT' then begin
    cbProcAvans.Items.Clear;
//    cbProcAvans.Items.Add('0 %'+#9+'');
    cbProcAvans.Items.Add('30 %'+#9+'30');
    cbProcAvans.Items.Add('50 %'+#9+'50');
    cbProcAvans.Items.Add('100 %'+#9+'100');
  end
  else if Recepcija_prm = 'UNIOR' then begin
    cbProcAvans.Items.Clear;
      cbProcAvans.Items.Clear;
      cbProcAvans.Items.Add('0 %'+#9+'');
      cbProcAvans.Items.Add('20 %'+#9+'20');
      cbProcAvans.Items.Add('30 %'+#9+'30');
      cbProcAvans.Items.Add('40 %'+#9+'40');
      cbProcAvans.Items.Add('50 %'+#9+'50');
      cbProcAvans.Items.Add('100 %'+#9+'100');
  end
  else begin
    if PrivilegijOK then begin
      cbProcAvans.Items.Clear;
      cbProcAvans.Items.Add('0 %'+#9+'');
      cbProcAvans.Items.Add('20 %'+#9+'20');
      cbProcAvans.Items.Add('30 %'+#9+'30');
      cbProcAvans.Items.Add('50 %'+#9+'50');
      cbProcAvans.Items.Add('100 %'+#9+'100');
    end
    else begin
      cbProcAvans.Items.Clear;
      cbProcAvans.Items.Add('20 %'+#9+'20');
      cbProcAvans.Items.Add('30 %'+#9+'30');
      cbProcAvans.Items.Add('50 %'+#9+'50');
      cbProcAvans.Items.Add('100 %'+#9+'100');
    end;
  end;

  if (Recepcija_prm = 'BLED_GHT') OR (Recepcija_prm = 'DOBRNA') OR (Recepcija_prm = 'HIT') OR ShowPodatkiRez_prm then begin
    btnOpombaDok.Enabled := Glob_KK_Gost;
    btnOpombaDok.Visible := dmGlaveRezervacij.tblGlaveRezervacijPODATKI.AsString <> '';
  end;

  Odkodiran := false;
  NoviVnosKK := (dmGlaveRezervacij.tblGlaveRezervacijKK_1.AsString = '') AND
                (dmGlaveRezervacij.tblGlaveRezervacijKK_2.AsString = '') AND
                (dmGlaveRezervacij.tblGlaveRezervacijKK_VELJ.AsString = '');
  if NoviVnosKK then begin
    dbKK.PasswordChar := #0;
    dbKK.ReadOnly := false;
    dbKKcvc.PasswordChar := #0;
    dbKKcvc.ReadOnly := false;
    dbKKveljavnost.PasswordChar := #0;
    dbKKveljavnost.ReadOnly := false;
  end
  else begin
    dbKK.PasswordChar := '*';
    dbKK.ReadOnly := true;
    dbKKcvc.PasswordChar := '*';
    dbKKcvc.ReadOnly := true;
    dbKKveljavnost.PasswordChar := '*';
    dbKKveljavnost.ReadOnly := true;
  end;


  if grdSubGost.Enabled then Begin
    grdSubGost.Top := edOseba.Top+edOseba.Height+2;
    grdSubGost.Left := edOseba.Left;
    grdSubGost.Height := 120;
    grdSubGost.Width := cpRezervacija.Width - grdSubGost.Left - 10;  //1200;
    grdSubGost.BringToFront;
  End;
  if grdSubGost1.Enabled then Begin
    grdSubGost1.Top := grdGostiGosti.Top+46;
    grdSubGost1.Left := grdGostiGosti.Left+13;
    grdSubGost1.Height := 80;
    grdSubGost1.Width := cpRezervacija.Width - grdSubGost1.Left - 100;  //1200;
    grdSubGost1.BringToFront;
  End;


//  CPrezervacija.Height:=dlgRezervacije.Height;
//  cpSplosno.collapsed:=False;
//  cpDolocila.collapsed:=False;
//  cpKontaktniPodatki.collapsed:=False;
//  cpSplosno.Expand;
//  cpDolocila.Expand;
//  cpKontaktniPodatki.Expand;

  if (not DefStatusRezNull_prm) AND edDatum.CanFocus then
    edDatum.SetFocus;

// KREIRANJE POSEBNEGA PROSTORA ------------------

  //Dovolimo samo èe obstaja pogodba
  // Èe že obstaja naložimo informacijo o prostoru
  if (dmGlaveRezervacij.tblGlaveRezervacijPROSTOR_ID.AsInteger > 0) then
  begin
    sql_work := TFDQuery.Create(Self);
    sql_work.ConnectionName := 'DBRECEPC';
    sql_work.SQL.Text := 'SELECT PROSTOR_ID, OPIS_LEGE FROM PROSTOR WHERE OBRAT_ID > 0 AND VRSTA_PROSTORA = 1 AND PROSTOR_ID = :PROSTOR_ID';
    sql_work.ParamByName('PROSTOR_ID').AsInteger := dmGlaveRezervacij.tblGlaveRezervacijPROSTOR_ID.AsInteger;
    sql_work.Active := True;
    if (Trim(sql_work.FieldByName('OPIS_LEGE').AsString) <> '')
      then edPosProstor.Text := sql_work.FieldByName('PROSTOR_ID').AsString + '-' + sql_work.FieldByName('OPIS_LEGE').AsString
      else edPosProstor.Text := sql_work.FieldByName('PROSTOR_ID').AsString;
    FreeAndNil(sql_work);
    // Onemogoèimo spreminjanje
    btnPosProstorAdd.Enabled := False;
    cbPosProstorAutocreate.Enabled := False;
  end
  else edPosProstor.Text := '';
  PrikazKreiranjePosebnegaProstora();

// ----------------------------------------------

  if not dmGlaveRezervacij.memSpol.Active then dmGlaveRezervacij.memSpol.Active := True;

  // Priprava podatkov za Dokumenti in pošiljanje dokumentacije - nova verzija
  if (Rezerv_posilj_dok_v2_prm = '1') or (Rezerv_posilj_dok_v2_prm = '2') then
  begin
    dmRezervDokumenti.PripraviPregledDokumentov(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger, cbDokAktualni.Checked);
    if dmRezervDokumenti.sqlRezDok.RecordCount > 0 then
    begin
      grdDok1Dokumenti_tv.DataController.SelectRows(0,0);
      btDok1Brisi.Enabled := (grdDok1Dokumenti_tv.Controller.SelectedRowCount = 1);
      btDok1Vsebina.Enabled := (grdDok1Dokumenti_tv.Controller.SelectedRowCount = 1);
    end else
    begin
      btPosiljDokHitro.Enabled := False;
      btDok1Brisi.Enabled := False;
      btDok1Vsebina.Enabled := False;
    end;
    dmRezervDokumenti.PripraviPregledPoslanihMailov(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger);
    if dmRezervDokumenti.sqlRezPoslano.RecordCount > 0 then
    begin
      btPosiljDokVsebina.Enabled := True;
      btPosiljDokPonovi.Enabled := True;
      btnCancel.Enabled := False;  // Disablamo gumb Preklièi, ki dejansko lahko z opozorilom izbriše rezervacijo
    end else
    begin
      btPosiljDokVsebina.Enabled := False;
      btPosiljDokPonovi.Enabled := False;
    end;

  end;

  if Rampe_prm then
    PrikaziRampe(1);

  Init := false;

  // Opombe
  if g_ModulOpombe and g_Opombe_Rezervacije then
  begin
    ScrollBox1.Visible := False;
    pnlOpombeRezervacije.Width := 350;
    pnlOpombeRezervacije.Visible := True;
    LoadOpombe;
  end else
  begin
    ScrollBox1.Visible := True;
    pnlOpombeRezervacije.Visible := False;
  end;

end;

procedure TdlgRezervacije.PoazurirajPoljaNapotnice;
begin
  if dmGlaveRezervacij.JeNapotnica then begin
  {if dmGlaveRezervacij.tblGlaveRezervacij['STATUS'] ='Z' then begin}
    cpPopust.Visible := false;
    LabelProcentPlacila.Visible := false;
    cbProcAvans.Visible := false;
//    Label5.Visible := false;
//    DBRadioGroup1.Visible := false;
//    Label6.Visible := false;
//    dbZneProvizije1.Visible := false;
//    Label12.Visible := false;
//    lblDrugaProvizija.Visible := false;
//    fldDrugaProvizija.Visible := false;
//    lblProcent.Visible := false;

    lblPogodba.Visible := false;
    edPogodba.Visible := false;
    btnPogodba.Visible := false;

    Label15.Visible := true;
//    Label15.Left := 8;
    edSteviloDni.Visible := true;
//    edSteviloDni.Left := 76;

    {bStatus.Enabled := false;}
    Label10.Caption := PrevedenTekst('Datum izdaje');
    lblOpcija.Caption := PrevedenTekst('Datum prejema');

    Label27.Visible := true;
    dbZisNasZnak.Visible := true;

    Label17.Visible := true;
    cbZZZS_zdrav.Visible := true;
    Label19.Visible := true;
    cbStatusZdrav.Visible := true;

    if dmGlaveRezervacij.tblGlaveRezervacijSTAT_ZDRAV.AsString = 'A' then
      edOpisZdrav.Visible := true
    else
      edOpisZdrav.Visible := false;
    Label20.Visible := true;
    cbParticipac.Visible := true;

    Label33.Visible := true;
    DatZdravnik.Visible := true;
    UraZdravnik.Visible := true;

    Label4.Visible := true;
    dbZisAmbulanta.Visible := true;

    cpPlacila.Visible := true;
    cpNapotnica.Visible := true;

    Label34.Enabled := (Recepcija_prm = 'KRKA_ZDR') OR PrikazProdajnik_prm OR PrikazInspektor_prm;
    edProdajnik.Enabled := (Recepcija_prm = 'KRKA_ZDR') OR PrikazProdajnik_prm OR PrikazInspektor_prm;
    edNazivProdajnik.Enabled := (Recepcija_prm = 'KRKA_ZDR') OR PrikazProdajnik_prm OR PrikazInspektor_prm;
    btnProdajnik.Enabled := (Recepcija_prm = 'KRKA_ZDR') OR PrikazProdajnik_prm OR PrikazInspektor_prm;

    Label45.Visible := PrikazAgent_prm;
    edAgent.Visible := PrikazAgent_prm;
    edNazivAgent.Visible := PrikazAgent_prm;
    btnAgent.Visible := PrikazAgent_prm;
  end
  else begin
    cpPopust.Visible := true;
    LabelProcentPlacila.Visible := (Recepcija_prm = 'CATEZ') OR (Recepcija_prm = 'ADRIA') OR (Recepcija_prm = 'LARIX') OR (Recepcija_prm = 'DELFIN') OR ZnesekAvansa_prm OR ProcentAvansa_prm ;
    if (Recepcija_prm = 'CATEZ') OR (Recepcija_prm = 'ADRIA') OR (Recepcija_prm = 'LARIX') OR ProcentAvansa_prm then
      LabelProcentPlacila.Caption := PrevedenTekst('Procent plaèila')
    else
      LabelProcentPlacila.Caption := PrevedenTekst('Znesek plaèila');

    if LabelProcentPlacila.Visible AND PrikazProdajnik_prm then begin
//      LabelProcentPlacila.Top := Label45.Top;
//      cbProcAvans.Top := edNazivAgent.Top;
//      edZnes_Avans.Top := edNazivAgent.Top;
//      LabelProcentPlacila.Left := Label45.Left;
//      cbProcAvans.Left := edNazivAgent.Left;
//      edZnes_Avans.Left := edNazivAgent.Left;
    end;

    cbProcAvans.Visible := (Recepcija_prm = 'CATEZ') OR (Recepcija_prm = 'ADRIA') OR (Recepcija_prm = 'LARIX') OR ProcentAvansa_prm;
    edZnes_Avans.Visible := (Recepcija_prm = 'DELFIN') OR ZnesekAvansa_prm;

//  UNIOR   28.9.2018
    if cbProcAvans.Visible AND edZnes_Avans.Visible then begin
//      edZnes_Avans.Left := cbProcAvans.Left + cbProcAvans.Width + 10;
      Label13.Visible := true;
    end;


    Label34.Enabled := (Recepcija_prm = 'KRKA_ZDR') OR PrikazProdajnik_prm OR PrikazInspektor_prm;
    edProdajnik.Enabled := (Recepcija_prm = 'KRKA_ZDR') OR PrikazProdajnik_prm OR PrikazInspektor_prm;
    edNazivProdajnik.Enabled := (Recepcija_prm = 'KRKA_ZDR') OR PrikazProdajnik_prm OR PrikazInspektor_prm;
    btnProdajnik.Enabled := (Recepcija_prm = 'KRKA_ZDR') OR PrikazProdajnik_prm OR PrikazInspektor_prm;

    Label45.Visible := PrikazAgent_prm;
    edAgent.Visible := PrikazAgent_prm;
    edNazivAgent.Visible := PrikazAgent_prm;
    btnAgent.Visible := PrikazAgent_prm;

//    Label5.Visible := true;
//    DBRadioGroup1.Visible := true;
//    Label6.Visible := true;
//    dbZneProvizije1.Visible := true;
//    Label12.Visible := true;
//    lblDrugaProvizija.Visible := true;
//    fldDrugaProvizija.Visible := true;
//    lblProcent.Visible := true;

    lblPogodba.Visible := true;
    edPogodba.Visible := true;
    btnPogodba.Visible := true;

    Label15.Visible := false;
    edSteviloDni.Visible := false;

    {cbStatus.Enabled := true;}
    Label10.Caption := PrevedenTekst('Datum');
    lblOpcija.Caption := PrevedenTekst('Opcija');

    Label27.Visible := false;
    dbZisNasZnak.Visible := false;

    Label17.Visible := false;
    cbZZZS_zdrav.Visible := false;
    Label19.Visible := false;
    cbStatusZdrav.Visible := false;
    edOpisZdrav.Visible := false;
    Label20.Visible := false;
    cbParticipac.Visible := false;

    Label33.Visible := false;
    DatZdravnik.Visible := false;
    UraZdravnik.Visible := false;

    Label4.Visible := false;
    dbZisAmbulanta.Visible := false;

    cpNapotnica.Visible := false;
    cpPlacila.Visible := true;
  end;

end;


procedure TdlgRezervacije.PoazurirajVidnostOpcije;
begin
  with cbStatus do
    begin
//      lblOpcija.Visible := ItemIndex=(Items.Count-1);
//      edOpcija.Visible := lblOpcija.Visible;
    end;
end;


procedure TdlgRezervacije.edDatumExit(Sender: TObject);
var
  Datum : TDateTime;
begin
  with dmGlaveRezervacij do begin
    if (tblGlaveRezervacij['DAT_OPCIJA']=Null) OR (tblGlaveRezervacijSTATUS.AsString <> FStatRez) then begin
      if dmRecpGlob.JeStatusZOpcijo(tblGlaveRezervacijSTATUS.AsString) then begin
        if tblGlaveRezervacij.State=dsBrowse then
          tblGlaveRezervacij.Edit;
        Datum := dmRecpGlob.DolociDatumOpcije(tblGlaveRezervacijSTATUS.AsString,
                                              tblGlaveRezervacijDAT_REZERVACIJA.AsDateTime,
                                              tblGlaveRezervacijOBRAT_ID.AsInteger,
                                              tblGlaveRezervacijREZERVACIJA_ID.AsInteger);
        if Datum<Date then
          tblGlaveRezervacij['DAT_OPCIJA'] := Date
        else
          tblGlaveRezervacij['DAT_OPCIJA'] := Datum;
      end
      else begin
        if tblGlaveRezervacij.State=dsBrowse then
          tblGlaveRezervacij.Edit;
        tblGlaveRezervacij['DAT_OPCIJA'] := Null;
      end;
    end
    else if not dmRecpGlob.JeStatusZOpcijo(tblGlaveRezervacijSTATUS.AsString) then begin
      if tblGlaveRezervacij.State=dsBrowse then
        tblGlaveRezervacij.Edit;
      tblGlaveRezervacij['DAT_OPCIJA'] := Null;
    end;

    DatumOpcijeSave := tblGlaveRezervacijDAT_OPCIJA.AsDateTime;

//      if tblGlaveRezervacij['DAT_OPCIJA']=Null then begin
//        if tblGlaveRezervacij.State=dsBrowse then
//          tblGlaveRezervacij.Edit;
//
//        if tblGlaveRezervacij['STATUS'] = 'Z' then
//          tblGlaveRezervacij['DAT_OPCIJA'] := Date
//
//        else if ((Recepcija_prm='KRKA_ZDR') AND (tblGlaveRezervacijSTATUS.AsString <> 'P')) OR
//                ((Recepcija_prm<>'KRKA_ZDR') AND (not RezervacijaPotrjena))  then
////        else if not RezervacijaPotrjena then
//          tblGlaveRezervacij['DAT_OPCIJA'] := tblGlaveRezervacij['DAT_REZERVACIJA']+DefOpcija_prm;
//
//      end
//      else if ((Recepcija_prm='KRKA_ZDR') AND (tblGlaveRezervacijSTATUS.AsString = 'P')) OR
//              ((Recepcija_prm<>'KRKA_ZDR') AND RezervacijaPotrjena) then begin
//        if tblGlaveRezervacij.State=dsBrowse then
//          tblGlaveRezervacij.Edit;
//        tblGlaveRezervacij['DAT_OPCIJA'] := Null;
//      end;
    end;
end;
procedure TdlgRezervacije.PodajSkupajDol_Sob_Oseb;
var
  D,S,O, V : integer;
begin
  dmDolocila.RefreshDolocilo;


  D := 0;
  S := 0;
  O := 0;

  try
    dmSQL.Query(KonvertSQL.Prevedi_SQL(
                'SELECT COUNT(DOLOCILO_ID) as Dol, SUM(KOLIKO_SOB) as Sob, SUM(KOLIKO_OSEB) as Oseb ' +
                  'FROM REZERV_DOLOCILA '+
                 'WHERE nvl(REZERV_DOLOCILA.STATUS,'''+' '+''')<>'''+'S''' +
                  ' and REZERVACIJA_ID = '+IntToStr(dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger)),'dbRecepc');
    if not dmSQL.Prazno then begin
      D := dmSQL.SQL.FieldByName('Dol').AsInteger;
      S := dmSQL.SQL.FieldByName('Sob').AsInteger;
      O := dmSQL.SQL.FieldByName('Oseb').AsInteger;
    end;
  except
  end;

  SumDol.Caption := IntToStr(D);
  SumSob.Caption := IntToStr(S);
  SumOseb.Caption := IntToStr(O);
  if DnevneCene_prm then
    VredRez.Caption := FormatFloat('###,###,##0.00',
                                   dmDolocila.VrednostRezervacije(dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger,0, 0, '*', V))
  else
    VredRez.Caption := FormatFloat('###,###,##0.00',
                                   dmDolocila.PodajVrednostRezervacije(dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger,0, 0,0,0, V, -1));

  btnRampe.Enabled := D > 0;


//   ObdelajVR_BB;
//  with dmDolocila do begin
//    sqlVR_BB.Close;
//    sqlVR_BB.paramByName('RezId').AsInteger:=dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger;
//    sqlVR_BB.paramByName('DolId').AsInteger:=0;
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


  if Dragon_prm then begin
    frmTerminiDragon.sqlStoritev_tran.Close;
    frmTerminiDragon.sqlStoritev_tran.paramByName('Rez').AsInteger:=dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger;
    frmTerminiDragon.sqlStoritev_tran.Open;

    if not (frmTerminiDragon.sqlStoritev_tran.Eof AND frmTerminiDragon.sqlStoritev_tran.Bof) then begin
      if frmTerminiDragon.sqlStoritev_tranSUM_KOL.AsInteger <> frmTerminiDragon.sqlStoritev_tranKOLICINA.AsInteger then
        OpisDragon.Caption := frmTerminiDragon.sqlStoritev_tranNAZIV.AsString + '...; Skupaj kolièina: '+ frmTerminiDragon.sqlStoritev_tranSUM_KOL.AsString
      else
        OpisDragon.Caption := frmTerminiDragon.sqlStoritev_tranNAZIV.AsString + '; kolièina: '+ frmTerminiDragon.sqlStoritev_tranSUM_KOL.AsString;
      if frmTerminiDragon.sqlStoritev_tranSUM_KOL.AsInteger = frmTerminiDragon.sqlRezerv_tranSUM_KOL.AsInteger then
        OpisDragon.Color := clLime
      else
        OpisDragon.Color := clRed;

      if not (frmTerminiDragon.sqlRezerv_tran.Eof AND frmTerminiDragon.sqlRezerv_tran.Bof) then begin
        btnDragonNovo.Enabled := false;
        btnDragonVsebina.Enabled := true;
        btnDragonStorno.Enabled := true;
      end
      else begin
        btnDragonNovo.Enabled := true;
        btnDragonVsebina.Enabled := false;
        btnDragonStorno.Enabled := false;
      end;
    end
    else begin
      if not (frmTerminiDragon.sqlRezerv_tran.Eof AND frmTerminiDragon.sqlRezerv_tran.Bof) then begin
        OpisDragon.Caption := 'STORNO';
        OpisDragon.Color := clLime;
        btnDragonNovo.Enabled := false;
        btnDragonVsebina.Enabled := false;
        btnDragonStorno.Enabled := true;
      end
      else begin
        OpisDragon.Caption := '';
        OpisDragon.Color := clBtnFace;
        btnDragonNovo.Enabled := false;
        btnDragonVsebina.Enabled := false;
        btnDragonStorno.Enabled := false;
      end;
    end;


  end;

  if Rezerv_gosti_prm then begin
    dmGlaveRezervacij.sqlRezerv_gosti.Close;
    dmGlaveRezervacij.sqlRezerv_gosti.Open;

    dmGlaveRezervacij.sqlRezerv_rooming.Close;
    dmGlaveRezervacij.sqlRezerv_rooming.Open;
  end;

end;



procedure TdlgRezervacije.btnNoviClick(Sender: TObject);
var
  DatumOpcije : TDateTime;
begin
  if not btnNovi.Enabled then Exit;

    if grdDolocila.CanFocus then
       grdDolocila.setfocus;

  if dmGlaveRezervacij.tblGlaveRezervacij.state <> dsBrowse then
    Exit;
  PripraviBmFormo(dlgDolocila);
  if dlgDolocila.Dodajanje then begin


    PodajSkupajDol_Sob_Oseb;

    with dmGlaveRezervacij,dmDolocila do
      if (StrToInt(SumDol.Caption)=1) AND dmRecpGlob.JeStatusOpcijeDatumPrihoda(tblGlaveRezervacijSTATUS.AsString) then begin

        if SatusRezTabela_prm then begin
          if (tblGlaveRezervacijDAT_OPCIJA.AsDateTime = DatumOpcijeSave) OR
             (tblGlaveRezervacijDAT_OPCIJA.AsDateTime <= Date) OR (tblGlaveRezervacijDAT_OPCIJA.AsDateTime > tblDolocilaDATUM_ZAC.AsDateTime) then begin


            DatumOpcije := dmRecpGlob.DolociDatumOpcijeDatumPrihoda(tblGlaveRezervacijSTATUS.AsString,
                                                                    tblGlaveRezervacijDAT_REZERVACIJA.AsDateTime,
                                                                    tblDolocilaDATUM_ZAC.AsDateTime,
                                                                    tblDolocilaOBRAT_ID.AsInteger,
                                                                    tblDolocilaTIP_GOST_ID.AsInteger);

            if (tblGlaveRezervacijDAT_OPCIJA.AsDateTime < Date) OR (tblGlaveRezervacijDAT_OPCIJA.AsDateTime > tblDolocilaDATUM_ZAC.AsDateTime) then begin
              MessageDlg(PrevedenTekst('Na podlagi datuma prihoda se bo spremenil datum opcije rezervacija na '+FormatDateTime('dd.mm.yyyy',DatumOpcije)+'.'),mtWarning, [mbOK], 0);
              tblGlaveRezervacij.Edit;
              tblGlaveRezervacij['DAT_OPCIJA'] := DatumOpcije;
              tblGlaveRezervacij.Post;
            end

            else if (tblGlaveRezervacijDAT_OPCIJA.AsDateTime <> DatumOpcije) AND
               (MessageDlg(PrevedenTekst('Na podlagi datuma prihoda se bo spremenil datum opcije rezervacija na '+FormatDateTime('dd.mm.yyyy',DatumOpcije)+'.'+#13#10+
                                         ' Potrdi spremembo datuma opcije! '),  mtConfirmation, [mbYes, mbNo], 0) = mrYes) then begin
              tblGlaveRezervacij.Edit;
              tblGlaveRezervacij['DAT_OPCIJA'] := DatumOpcije;
              tblGlaveRezervacij.Post;
            end;
          end;
        end

        else if (OpcijaDni_prm <> 0) then begin  // Delfin
          if (tblDolocilaDATUM_ZAC.AsDateTime-OpcijaDni_prm > tblGlaveRezervacijDAT_REZERVACIJA.AsDateTime+DefOpcija_prm) then begin
            tblGlaveRezervacij.Edit;
            tblGlaveRezervacij['DAT_OPCIJA'] := tblDolocilaDATUM_ZAC.AsDateTime-OpcijaDni_prm;
            tblGlaveRezervacij.Post;
          end
          else if tblGlaveRezervacijDAT_REZERVACIJA.AsDateTime+DefOpcija_prm > tblDolocilaDATUM_ZAC.AsDateTime then begin
            tblGlaveRezervacij.Edit;
            tblGlaveRezervacij['DAT_OPCIJA'] := tblDolocilaDATUM_ZAC.AsDateTime;
            tblGlaveRezervacij.Post;
          end;
        end;

      end;


//      if (StrToInt(SumDol.Caption)=1) AND (not RezervacijaPotrjena) AND
//         (OpcijaDni_prm <> 0) then begin
//
//        if (tblDolocilaDATUM_ZAC.AsDateTime-OpcijaDni_prm > tblGlaveRezervacijDAT_REZERVACIJA.AsDateTime+DefOpcija_prm) then begin
//          tblGlaveRezervacij.Edit;
//          tblGlaveRezervacij['DAT_OPCIJA'] := tblDolocilaDATUM_ZAC.AsDateTime-OpcijaDni_prm;
//          tblGlaveRezervacij.Post;
//        end
//        else if tblGlaveRezervacijDAT_REZERVACIJA.AsDateTime+DefOpcija_prm > tblDolocilaDATUM_ZAC.AsDateTime then begin
//          tblGlaveRezervacij.Edit;
//          tblGlaveRezervacij['DAT_OPCIJA'] := tblDolocilaDATUM_ZAC.AsDateTime;
//          tblGlaveRezervacij.Post;
//        end;
//
//      end;
    PoazurirajGumbeGrida;
  end;
end;

procedure TdlgRezervacije.btnOpombaClick(Sender: TObject);
//var
//  Izvor : TIzvor;
begin
//  with Izvor do begin
//    Cenik := 0;
//    Pogodba := dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger;
//    Rezervac := dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger;
//    Dolocilo := 0;
//    Prijava := 0;
//    Gost := dmGlaveRezervacij.SifraGosta;
//    Racun := 0;
//  end;
//
//  dmOpombe.OpombaInit := true;
//  dlgOpombe.SetZapisIzvor(Izvor);
//  dlgOpombe.SetIzvor(3);  //rezervacija
//  dlgOpombe.SetTip(7);    //rezervacija
//  dlgOpombe.SetID(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger,0);
//  dmOpombe.OpombaInit := false;
//
//  if dlgOpombe.Visible then
//    dlgOpombe.RefreshOpombe();
//  dlgOpombe.Show;
end;

procedure TdlgRezervacije.btnKopiranjeClick(Sender: TObject);
begin
  if not btnNovi.Enabled then Exit;

    if grdDolocila.CanFocus then
       grdDolocila.setfocus;

  with dmDolocila do begin
    JeKopija := true;
    JeRazbij := false;
    OpombaJePolna := false;
    //tblDolocila.GetCurrentRecord(RecKopija);
    ShraniDolociloVBuffer();
    dlgDolocila.Dodajanje;
    JeKopija := false;
    OpombaJePolna := false;
  end;


  PodajSkupajDol_Sob_Oseb;
  PoazurirajGumbeGrida;
end;

procedure TdlgRezervacije.btnKoristiClick(Sender: TObject);
var
  KolikoR,KolikoP : LongInt;
  M_Z, Pozic : integer;
  Tekst : string;
begin
  with dmDolocila do begin

    if dmDolocila.tblDolocilaKORISTI_OSEB.AsInteger <= 0 then
      Tekst := 'Potrdi spremembo oznake za korišèenje izbranega doloèilo ?'
    else
      Tekst := 'Potrdi spremembo oznake za sprostitev korišèenja izbranega doloèilo ?';

    if MessageDlg(PrevedenTekst(Tekst),mtConfirmation, [mbYes, mbNo], 0) <> mrYes then Exit;

      if dmDolocila.tblDolocilaKORISTI_OSEB.AsInteger <= 0 then begin
        dmsql.exec('update REZERV_DOLOCILA set KORISTI_OSEB = KOLIKO_OSEB ' +
                   ' where REZERVACIJA_ID = '+IntToStr(dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger) +
                     ' and DOLOCILO_ID = '+IntToStr(dmDolocila.tblDolocilaDOLOCILO_ID.AsInteger), 'dbRecepc');
        dmsql.exec('update REZERV_PROSTORI set KORISTI_OSEB = KOLIKO_OSEB ' +
                   ' where KORISTI_OSEB = 0 '+
                     ' and REZERVACIJA_ID = '+IntToStr(dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger) +
                     ' and DOLOCILO_ID = '+IntToStr(dmDolocila.tblDolocilaDOLOCILO_ID.AsInteger), 'dbRecepc');
      end
      else begin
        dmsql.exec('update REZERV_DOLOCILA set KORISTI_OSEB = 0 ' +
                   ' where REZERVACIJA_ID = '+IntToStr(dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger) +
                     ' and DOLOCILO_ID = '+IntToStr(dmDolocila.tblDolocilaDOLOCILO_ID.AsInteger), 'dbRecepc');
        dmsql.exec('update REZERV_PROSTORI set KORISTI_OSEB = 0 ' +
                   ' where KORISTI_OSEB = KOLIKO_OSEB '+
                     ' and REZERVACIJA_ID = '+IntToStr(dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger) +
                     ' and DOLOCILO_ID = '+IntToStr(dmDolocila.tblDolocilaDOLOCILO_ID.AsInteger), 'dbRecepc');
      end;


    if dmGlaveRezervacij.NiPonudba AND (tblDolocilaVRSTA_PROSTORA.AsInteger=0) AND (tblDolocilaDATUM_ZAC.AsDateTime>=Date) then begin
      M_Z := DolociM_Z;
      dmGlaveRezervacij.DolociKoliko(tblDolocilaKOLIKO_SOB.AsInteger,KolikoR,KolikoP);

      if dmDolocila.tblDolocilaKORISTI_OSEB.AsInteger <= 0 then begin
        OdZasediSobe(tblDolocilaOBRAT_ID.AsInteger,
                     tblDolocilaDATUM_ZAC.AsDateTime,
                     tblDolocilaDATUM_KON.AsDateTime,
                     KolikoR,KolikoP,
                     tblDolocilaTIP_PROSTORA.AsInteger,
                     M_Z);
        dmSobeRezervacije.OdZasediFizicneSobe(
                     tblDolocilaDATUM_ZAC.AsDateTime,
                     tblDolocilaDATUM_KON.AsDateTime,
                     M_Z);
      end
      else begin
        ZasediSobe(tblDolocilaOBRAT_ID.AsInteger,
                     tblDolocilaDATUM_ZAC.AsDateTime,
                     tblDolocilaDATUM_KON.AsDateTime,
                     KolikoR,KolikoP,
                     tblDolocilaTIP_PROSTORA.AsInteger,
                     M_Z);
        dmSobeRezervacije.ZasediFizicneSobe(
                     tblDolocilaDATUM_ZAC.AsDateTime,
                     tblDolocilaDATUM_KON.AsDateTime,
                     M_Z);
      end;

    end;

//    if Facility AND (tblDolocilaDATUM_ZAC.AsDateTime>=Date) AND (tblDolocilaVRSTA_PROSTORA.AsInteger=0) then
//      dmSobeRezervacije.ObdelavaNadFizicnimiSobami(0,tblDolocilaREZERVACIJA_ID.AsInteger,tblDolocilaDOLOCILO_ID.AsInteger);


    PodajSkupajDol_Sob_Oseb;
    PoazurirajGumbeGrida;

  end;
end;

procedure TdlgRezervacije.btnRampeClick(Sender: TObject);
begin
  dmsql.Query('select * from RAMPE '+
              ' where REZERVACIJA_ID = '+IntToStr(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger), 'dbRecepc');
  if (not dmSQL.Prazno) then begin

    dlgPalisada.Rampa_Novi := false;
    dlgPalisada.RampaAi := dmSQL.SQL.FieldByName('RAMPE_AI').AsInteger;
    dlgPalisada.ObratId := TekociObrat;
    dlgPalisada.RezervacijaId := dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger;
    dlgPalisada.RacunId := 0;
    dlgPalisada.PrijavaId := 0;
    dlgPalisada.daturaod := dmSQL.SQL.FieldByName('DATUMURA_OD').AsDateTime;
    dlgPalisada.daturado := dmSQL.SQL.FieldByName('DATUMURA_DO').AsDateTime;
    dlgPalisada.RegTablice := dmSQL.SQL.FieldByName('REGTABLICE').AsString;
    dlgPalisada.StoritevId := dmSQL.SQL.FieldByName('STORITEV_ID').AsInteger;
    dlgPalisada.TipProstorId := dmDolocila.tblDolocilaTIP_PROSTORA.AsInteger;
    dlgPalisada.ProstorId := 0;

  end
  else begin

    dlgPalisada.Rampa_Novi := true;
    dlgPalisada.RampaAi := 0;
    dlgPalisada.ObratId := TekociObrat;
    dlgPalisada.RezervacijaId := dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger;
    dlgPalisada.RacunId := 0;
    dlgPalisada.PrijavaId := 0;
    dlgPalisada.daturaod := dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime;
    dlgPalisada.daturado := dmDolocila.tblDolocilaDATUM_KON.AsDateTime + StrToTime('23:59:00');
    dlgPalisada.RegTablice := '';
    dlgPalisada.StoritevId := 0;
    dlgPalisada.TipProstorId := dmDolocila.tblDolocilaTIP_PROSTORA.AsInteger;
    dlgPalisada.ProstorId := 0;

  end;

  dlgPalisada.ShowModal;

end;

procedure TdlgRezervacije.PrikaziRampe(Id : integer);
var
  P_Id : LongInt;
  Prijave : string;
begin

  if Id=1 then begin

    dmsql.Query('select count(REZERVACIJA_ID) cnt from RAMPE '+
                ' where REZERVACIJA_ID = '+IntToStr(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger),'DBRECEPC');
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


procedure TdlgRezervacije.btnRazbijClick(Sender: TObject);
var
  Rez,Dol,NewDol,OsnOseb,Stev_S,Stev_O, Prostor,Oper : LongInt;

  procedure PopraviOsnovnoRezervacijo;
  begin
    with dmDolocila do
      if tblDolocila.Locate('REZERVACIJA_ID;DOLOCILO_ID', VarArrayOf([Rez,Dol]),[]) then begin
        tblDolocila.Edit;

        if tblDolocilaKOLIKO_SOB.AsInteger - Stev_S > 1 then begin
          tblDolocilaKOLIKO_SOB.AsInteger := tblDolocilaKOLIKO_SOB.AsInteger - Stev_S;
          tblDolocilaKOLIKO_OSEB.AsInteger := OsnOseb - Stev_O;
        end
        else begin
          tblDolocilaKOLIKO_SOB.AsInteger := 1;
          {tblDolocilaKOLIKO_OSEB.AsInteger := 1;}
        end;
        if tblDolocilaKOLIKO_OSEB.AsInteger < tblDolocilaKOLIKO_SOB.AsInteger then
          tblDolocilaKOLIKO_OSEB.AsInteger := tblDolocilaKOLIKO_SOB.AsInteger;
        dlgDolocila.MemoHis2.Text := tblDolocilaOPOMBA.AsString + tblDolocilaOPOMBA2.AsString;
        dlgDolocila.MemoGis2.Text := tblDolocilaOPOMBA_G.AsString;
        dlgDolocila.MemoZis2.Text := tblDolocilaOPOMBA_Z.AsString + tblDolocilaOPOMBA_Z2.AsString;
        {dlgDolocila.Memo1.Text := tblDolocilaOPOMBA.AsString + tblDolocilaOPOMBA2.AsString;
        dlgDolocila.Memo2.Text := tblDolocilaOPOMBA_G.AsString;}

        //tblDolocila.Post;
        tblDolocilaPostaviPost;
      end;
  end;

begin
  if not btnNovi.Enabled then Exit;
    if grdDolocila.CanFocus then
       grdDolocila.setfocus;


  with dmDolocila do begin
    JeKopija := true;
    JeRazbij := true;
    OpombaJePolna := false;
    Rez := tblDolocilaREZERVACIJA_ID.AsInteger;
    Dol := tblDolocilaDOLOCILO_ID.AsInteger;
    StOsnSob_razbij := tblDolocilaKOLIKO_SOB.AsInteger;
    OsnOseb := tblDolocilaKOLIKO_OSEB.AsInteger;
    //tblDolocila.GetCurrentRecord(RecKopija);
    ShraniDolociloVBuffer();

    Oper := frmProstoriRez.IzberiProstorRez(Rez,Dol, Prostor);
    if Oper = 1 then begin
      NewDol := dmDolocila.NovaSifraSQL(Rez);
      dmSQL.Exec('update REZERV_PROSTORI set DOLOCILO_ID = '+IntToStr(NewDol)+
                 ' where REZERVACIJA_ID = '+IntToStr(Rez)+
                   ' and DOLOCILO_ID = '+IntToStr(Dol)+
                   ' and PROSTOR_ID = '+IntToStr(Prostor), 'dbRecepc');
    end;

    if dlgDolocila.Dodajanje then
    begin
      Stev_S := tblDolocilaKOLIKO_SOB.AsInteger;
      Stev_O := tblDolocilaKOLIKO_OSEB.AsInteger;

      if Oper = 1 then
      begin
        dmSQL.Exec('update REZERV_PROSTORI set NAZIV_OSEBA = ''' + tblDolocilaNAZIV_OSEBA.AsString + '''' +
                   ' where REZERVACIJA_ID = '+IntToStr(Rez)+
                     ' and DOLOCILO_ID = '+IntToStr(NewDol)+
                     ' and PROSTOR_ID = '+IntToStr(Prostor), 'dbRecepc');
      end;

      PopraviOsnovnoRezervacijo;

      if Oper = 2 then
      begin
        with dmSobeRezervacije do
        begin
          sqlSobeRezervacije.Params[0].AsInteger := Rez;
          sqlSobeRezervacije.Params[1].AsInteger := Dol;
          sqlSobeRezervacije.Open;
          if sqlSobeRezervacije.Locate('REZERVACIJA_ID;DOLOCILO_ID;PROSTOR_ID', VarArrayOf([Rez,Dol,Prostor]),[]) then
            sqlSobeRezervacije.Delete;
        end;
      end;
    end
    else begin
      if Oper = 1 then begin
        dmSQL.Exec('update REZERV_PROSTORI set DOLOCILO_ID = '+IntToStr(Dol)+
                   ' where REZERVACIJA_ID = '+IntToStr(Rez)+
                     ' and DOLOCILO_ID = '+IntToStr(NewDol)+
                     ' and PROSTOR_ID = '+IntToStr(Prostor), 'dbRecepc');
      end;
    end;

    JeKopija := false;
    JeRazbij := false;
    OpombaJePolna := false;
  end;

  PodajSkupajDol_Sob_Oseb;
end;

procedure TdlgRezervacije.btnSFgostClick(Sender: TObject);
var
  niz : string;
begin
  grdSubGost.Visible := false;
  grdSubGost1.Visible := false;

  with dmGlaveRezervacij do
    if GostIzSifranta then begin
      dmGosti.aktivengost:=dmGlaveRezervacij.SifraGosta;
      dmGosti.tblgosti.Close;
      dmGosti.tblgosti.Open;

      if  (dmGosti.tblGostiTUJA_SIFRA.AsString<>'') then begin
        niz := SalesForcePovezava_prm + dmGosti.tblGostiTUJA_SIFRA.AsString;
        ShellAPI.ShellExecute(Forms.Application.Handle,'open',PChar(niz),nil,nil,windows.SW_SHOWNORMAL);
      end;
    end;
end;

procedure TdlgRezervacije.btnSpreminjanjeClick(Sender: TObject);
begin
  Init := true;
  if not btnSpreminjanje.Enabled then Exit;
    if grdDolocila.CanFocus then
       grdDolocila.setfocus;

  if dmGlaveRezervacij.tblGlaveRezervacij.state <> dsBrowse then
    Exit;


  dmDolocila.OpombaJePolna := false;
  dmDolocila.tblDolocila.Refresh;
  PripraviBMformo(dlgDolocila);

  if dmDolocila.DolociloJeStornirano OR (not AppGlob.PrivilegijGlob_S_OK) OR (not dmGlaveRezervacij.Privilegij_LastnikRez) then Begin
//!!!!    dlgDolocila.PCdolocila.enabled:=false;
    dlgDolocila.Vpogled;
  End
  else Begin
//!!!!    dlgDolocila.PCdolocila.enabled:=true;
    dlgDolocila.Spreminjanje;
  End;
//  PoazurirajGumbeGrida;
  Init := false;



  PodajSkupajDol_Sob_Oseb;
end;

procedure TdlgRezervacije.btnBrisanjeClick(Sender: TObject);
begin
 { if not btnBrisanje.Enabled then Exit;
  SplosnoBrisanje(dmDolocila.tblDolocila,'Brišem tekoèe doloèilo ?');
//  PoazurirajGumbeGrida; }
end;

procedure TdlgRezervacije.btnPosProstorAddClick(Sender: TObject);
var
  i: Integer;
  status: string;
  sql_work, sqlUpdate: TFDQuery;
begin
  if (dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger <= 0) then
  begin
    ShowMessage('Številka pogodbe je obvezen podatek!');
    Exit;
  end;
  if (dmGlaveRezervacij.tblGlaveRezervacijOBRAT_ID.AsInteger <= 0) then
  begin
    ShowMessage('Obrat je obvezen podatek!');
    Exit;
  end;
  status := '';
  if MessageDlg('Rezervaciji boste priredili poseben virtalni prostor!' + sLineBreak + sLineBreak + 'Ali ste preprièani, da želite nadaljevati?', mtConfirmation, [mbYes, mbNo], -1) = mrYes then
  begin
    i := UnitRezervacijaPosebnegaProstora.TRezervacijaPosebnegaProstora.RezervirajPosebnoSobo(1,
                                                                                              dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger,
                                                                                              dmGlaveRezervacij.tblGlaveRezervacijOBRAT_ID.AsInteger,
                                                                                              dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger,
                                                                                              status);
    if i > 0 then // Pozitivna vrnjena številka i je številka rezerviranega prostora
    begin
      // Zabeležimo rezervirani prostor v dataset
      dmGlaveRezervacij.tblGlaveRezervacijPROSTOR_ID.AsInteger := i;

      // in naredimo takoj update, èe uporabnik sluèajno pritisne Cancel
      sqlUpdate := TFDQuery.Create(Self);
      sqlUpdate.ConnectionName := 'DBRECEPC';
      sqlUpdate.SQL.Text := 'UPDATE REZERVACIJA SET PROSTOR_ID = :PROSTOR_ID WHERE REZERVACIJA_ID = :REZERVACIJA_ID';
      sqlUpdate.ParamByName('PROSTOR_ID').AsInteger := i;
      sqlUpdate.ParamByName('REZERVACIJA_ID').AsInteger := dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger;
      sqlUpdate.ExecSQL;
      FreeAndNil(sqlUpdate);

      // Napolnimo informacijo o prostoru
      sql_work := TFDQuery.Create(Self);
      sql_work.ConnectionName := 'DBRECEPC';
      sql_work.SQL.Text := 'SELECT PROSTOR_ID, OPIS_LEGE FROM PROSTOR WHERE OBRAT_ID > 0 AND VRSTA_PROSTORA = 1 AND PROSTOR_ID = :PROSTOR_ID';
      sql_work.ParamByName('PROSTOR_ID').AsInteger := i;
      sql_work.Active := True;
      if (Trim(sql_work.FieldByName('OPIS_LEGE').AsString) <> '')
        then edPosProstor.Text := sql_work.FieldByName('PROSTOR_ID').AsString + '-' + sql_work.FieldByName('OPIS_LEGE').AsString
        else edPosProstor.Text := sql_work.FieldByName('PROSTOR_ID').AsString;
      FreeAndNil(sql_work);
      // Onemogoèimo spreminjanje
      btnPosProstorAdd.Enabled := False;
      cbPosProstorAutocreate.Enabled := False;
      ShowMessage('Uspešno rezerviran prostor št. ' + IntToStr(i))
    end else ShowMessage('Napaka pri rezervaciji prostora: ' + sLineBreak + sLineBreak + status);
  end;
end;

procedure TdlgRezervacije.btnPostaClick(Sender: TObject);
var sifra,naziv:string;
begin
  if ListaPost(sifra,naziv) then
    with dmGlaveRezervacij do
      begin
        if tblGlaveRezervacij.State=dsBrowse then
          tblGlaveRezervacij.Edit;
        tblGlaveRezervacij['POSTA_ID'] := sifra; {tblPostePOSTA_ID.AsString;}
        tblGlaveRezervacij['NAS_POSTA'] := naziv; {tblPosteNAZIVPOSTA.AsString;}
      end;
end;

procedure TdlgRezervacije.btnDrzavaClick(Sender: TObject);
var sifra:integer;
    naziv:string;
begin
  with dmGlaveRezervacij do
    if ListaDrzav(sifra,naziv) then begin
      if tblGlaveRezervacij.State=dsBrowse then
        tblGlaveRezervacij.Edit;
      tblGlaveRezervacij['DRZAVA_ID']:=sifra;
      edNazivDrzava.text:=naziv;
    end;
end;

procedure TdlgRezervacije.btnEVrocanjeClick(Sender: TObject);
var
  sifra, zzzs, recID, i: integer;
  filename, destinacSQL: string;
begin
  zzzs := 0;
  if dmGlaveRezervacij.SifraGosta > 0 then
  begin
    dmSQL.Query('SELECT ZZZSSTEV FROM GOST WHERE GOST_ID =  ' + IntToStr(Trunc(dmGlaveRezervacij.SifraGosta)), 'DBRECEPC');
    if not dmSQL.Prazno and IsNumber(dmSQL.SQL.Fields[0].AsString) then zzzs := dmSQL.SQL.Fields[0].AsInteger;
  end;

  destinacSQL := '';
  if (NaborDestinacija_prm <> '') and (NaborDestinacija_prm <> '0') then
  begin
    destinacSQL := 'AND RIZDDZSTIZV IN (SELECT RIZDDZSTIZV FROM DESTINACIJE WHERE DESTINACIJA_ID IN(' + NaborDestinacija_prm + '))';
  end;

//  if not dmSQL.Prazno then
//  begin
    if ListaEVrocanje(zzzs, destinacSQL, sifra) then begin
      if sifra > 0 then
      begin

        // Ime datoteke
        filename := '';
        dmSQL.Query('SELECT IMEDATOTEKE FROM EVROCANJE WHERE EVROCANJE_ID = ' + IntToStr(sifra), 'DBRECEPC');
        if not dmSQL.Prazno then
        begin
          filename := dmSQL.SQL.Fields[0].AsString;
        end else
        begin
          ShowMessage('Napaka!!! Izbrana datoteka za eVroèanje ne obstaja.');
          dmKronologija.VpisiKronologijo(dmGlaveRezervacij.tblGlaveRezervacijOBRAT_ID.AsInteger,
                                 AppGlob.Uporabnik, Now,
                                 'NAPAKA EVROCANJE DOKUMENT NE OBSTAJA - REZ:'+
                                 dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsString + ' - DOK:' + filename);
          Exit;
        end;

        // ID dokumenta
        if MsSql
        then dmSQL.Query('SELECT NEXT VALUE FOR REZERV_DOKUMENTI_SEQ', 'DBRECEPC')
        else dmSQL.Query('SELECT REZERV_DOKUMENTI_SEQ.NEXTVAL FROM DUAL', 'DBRECEPC');
        if not dmSQL.Prazno then recID := dmSQL.SQL.Fields[0].AsInteger;

        //Dodamo dokument
        dmSQL.Exec('INSERT INTO REZERV_DOKUMENTI ( ' +
                   'DOKUMENT_AI, REZERVACIJA_ID, TIP_DOKUMENT, ' +
                   'POT_DOKUMENT, OSEBA_ID, ' +
                   'JEZIKOVNA_SKUPINA, DATUM_DOKUMENTA, ' +
                   'STATUS, POGODBA_ID, ' +
                   'MICEGL_AI, EVROCANJE_ID) ' +
                  'SELECT ' + IntToStr(recID) + ' AS DOKUMENT_AI, ' +
                    dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsString + ', ' +
                    QuotedStr('DOK') + ' AS TIP_DOKUMENT, ' +
                    'IMEDATOTEKE, ' +
                    IntToStr(AppGlob.Uporabnik) + ', ' +
                    '0 AS JEZIKOVNA_SKUPINA, ' +
                    FormatSQLDateTime(Date) + ' AS DATUM_DOKUMENTA, ' +
                    '1 AS STATUS, ' +
                    '0 AS POGODBA_ID, ' +
                    '0 AS MICEGL_AI, ' +
                    'EVROCANJE_ID ' +
                  'FROM EVROCANJE WHERE EVROCANJE_ID = ' + IntToStr(sifra), 'DBRECEPC');

        // Vpišemo rezervacijo  v eVrocanje
        dmSQL.Exec('UPDATE EVROCANJE SET HIS_REZERVACIJA_ID = ' + dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsString +' WHERE EVROCANJE_ID = ' + IntToStr(sifra), 'DBRECEPC');

        // Osvežimo grid
        dmRezervDokumenti.PripraviPregledDokumentov(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger, cbDokAktualni.Checked);
        // Izberimo dodani dokument na gridu
        for i := 0 to grdDok1Dokumenti_tv.DataController.RecordCount - 1 do
        begin
          //if (grdDok1Dokumenti_tv.DataController.Values[i, grdDok1Dokumenti_tvPOT_DOKUMENT.Index] = filename_dok) then
          if (grdDok1Dokumenti_tv.DataController.Values[i, grdDok1Dokumenti_tvDOKUMENT_AI.Index] = recID) then
          begin
            grdDok1Dokumenti_tv.DataController.SelectRows(i,i);
            Break;
          end;
        end;
        dmKronologija.VpisiKronologijo(dmGlaveRezervacij.tblGlaveRezervacijOBRAT_ID.AsInteger,
                               AppGlob.Uporabnik, Now,
                               'DODAJANJE EVROCANJE DOKUMENTA - REZ:'+
                               dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsString + ' - DOK:' + filename);
      end;
    end;
//  end;
end;

procedure TdlgRezervacije.grdDok1Dokumenti_tvDblClick(Sender: TObject);
begin
  btDok1Vsebina.Click;
end;

procedure TdlgRezervacije.grdDok1Dokumenti_tvPOT_DOKUMENTGetProperties(Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AProperties: TcxCustomEditProperties);
begin
//  // Za stare dokumente je poravnava v desno, ker prikazujemo celotno pot, ostale pa v levo
//  if grdDok1Dokumenti_tv.DataController.Values[ARecord.RecordIndex, grdDok1Dokumenti_tvDOKUMENT_AI.Index] <> 0
//    then AProperties := frmStylesRcp.stylesEditRepositoryTextItemAlignLeft.Properties
//    else AProperties := frmStylesRcp.stylesEditRepositoryTextItemAlignRight.Properties;
end;

procedure TdlgRezervacije.grdDok1Dokumenti_tvSelectionChanged(Sender: TcxCustomGridTableView);
var
  i, recid, status, dokAi, evrocanjeId: Integer;
  tip, tipRec, itemName, tipNaziv:string;
  foundDiff, hasItems: Boolean;
  mi: TMenuItem;
begin
  // !!! Nastavi da je vir rezervacija
  dmRezervDokumenti.pVirDok := 1;

  if (grdDok1Dokumenti_tv.Controller.FocusedRowIndex >= 0) AND (grdDok1Dokumenti_tv.Controller.SelectedRowCount > 0) then
  begin
    tip := '';
    foundDiff := False;
    for i := 0 to grdDok1Dokumenti_tv.Controller.SelectedRowCount - 1 do
    begin
      recid := grdDok1Dokumenti_tv.Controller.SelectedRecords[i].RecordIndex;
      // Preskoèimo stare dokumente
      if StrToIntDef(VarToStr(grdDok1Dokumenti_tv.DataController.Values[recid, grdDok1Dokumenti_tvDOKUMENT_AI.Index]),0) = 0 then Continue;
      // Poišèemo tip dokumenta
      tipRec := UpperCase(VarToStr(grdDok1Dokumenti_tv.DataController.Values[recid, grdDok1Dokumenti_tvTIP_DOKUMENT_NAZIV.Index]));
      if (tipRec = 'DOKUMENT') then Continue;
      if (tip = '') then tip := tipRec;
      if tip <> tipRec then
      begin
        foundDiff := True;
        Break;
      end;
    end;
    if (not foundDiff) AND (tip <> '') then
    begin
      // Naložimo
      pmPosljiDokHitroNASLOV.Caption := tip;
//      pmDok1HitroNASLOV.Caption := 'Hitro pošlji ' + tip;
      hasItems := True;
      while hasItems do
      begin
        hasItems := False;
        // Poišèemo meni item iz skupine 1 (variabilni del)
        for i := 0 to pmPosljiDokHitro.Items.Count - 1 do
        begin
          if pmPosljiDokHitro.Items[i].GroupIndex = 1 then
          begin
            hasItems := True;
            itemName := pmPosljiDokHitro.Items[i].Name;
            Break;
          end;
        end;
        // Èe obstaja ga izbrišemo
        if hasItems then
        begin
          for i := 0 to pmPosljiDokHitro.Items.Count - 1 do
          begin
            if pmPosljiDokHitro.Items[i].Name = itemName then
            begin
              mi := pmPosljiDokHitro.Items[i];
              mi.Free;
              Break;
            end;
          end;
        end;
      end;

//      While pmDok1HitroNASLOV.Count > 0 Do
//      begin
//         pmDok1HitroNASLOV.Items[pmDok1HitroNASLOV.Count - 1].Free;
//         pmDok1HitroNASLOV.Delete(pmDok1HitroNASLOV.Count - 1);
//      end;

      i := 0;
      if tip = 'PONUDBA' then i := 4
      else if tip = 'POTRDITEV' then i := 1
      else if tip = 'STORNO' then i := 5
      else if tip = 'OSTALO' then i := 2;

      if i > 0 then
      begin
        dmRezervDokumenti.PripraviPredloge(2, i, 0, dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger);
      end;
      if dmRezervDokumenti.sqlRezDokPredloga.Active and (dmRezervDokumenti.sqlRezDokPredloga.RecordCount > 0) then
      begin
        while not dmRezervDokumenti.sqlRezDokPredloga.Eof do
        begin
          mi := TMenuItem.Create(pmPosljiDokHitro);
          mi.Caption := dmRezervDokumenti.sqlRezDokPredlogaNAZIV.AsString;
          mi.Name := 'PREDLOGA' + dmRezervDokumenti.sqlRezDokPredlogaREZERV_DOK_PREDLOGA_AI.AsString;
          mi.GroupIndex := 1;
          mi.Tag := i;
          mi.OnClick := pmPosljiDokHitroNASLOVClick;
          pmPosljiDokHitro.Items.Add(mi);
//          pmDok1HitroNASLOV.Items.Add(mi);
          dmRezervDokumenti.sqlRezDokPredloga.Next;
        end;
        btPosiljDokHitro.Enabled := True;
//        pmDok1HitroNASLOV.Enabled := True;
      end else
      begin
        btPosiljDokHitro.Enabled := True;
//        pmDok1HitroNASLOV.Enabled := True;
      end;
    end else
    begin
      btPosiljDokHitro.Enabled := False;
//      pmDok1HitroNASLOV.Enabled := False;
    end;

    pmDok1Vsebina.Visible := True;
    pmDok1Uredi.Visible := True;
    pmDok1Kopirajinuredi.Visible := False;
    pmDok1Kopirajpotdodokumenta.Visible := True;
    pmDok1Odprimestodatoteke.Visible := True;
    pmDok1Ponovnoposlji.Visible := True;
    pmDok1HitroNASLOV.Visible := False;


//    if (grdDok1Dokumenti_tv.Controller.SelectedRowCount = 0) or (grdDok1Dokumenti_tv.Controller.SelectedRowCount > 1) then
//    begin
//      pmDok1Vsebina.Enabled := False;
//      pmDok1Uredi.Enabled := False;
//      pmDok1Kopirajpotdodokumenta.Enabled := False;
//      pmDok1Odprimestodatoteke.Enabled := False;
//      pmDok1Ponovnoposlji.Enabled := False;
////      pmDok1HitroNASLOV.Visible := True;
//    end else
    if grdDok1Dokumenti_tv.Controller.SelectedRowCount = 1 then
    begin

//      recid := grdDok1Dokumenti_tv.Controller.SelectedRecords[0].RecordIndex;
//      status := grdDok1Dokumenti_tv.DataController.Values[recid, grdDok1Dokumenti_tvSTATUS.Index];

      recid := grdDok1Dokumenti_tv.Controller.SelectedRecords[0].RecordIndex;
      status := StrToIntDef(VarToStr(grdDok1Dokumenti_tv.DataController.Values[recid, grdDok1Dokumenti_tvSTATUS.Index]), 0);
      dokAi := StrToIntDef(VarToStr(grdDok1Dokumenti_tv.DataController.Values[recid, grdDok1Dokumenti_tvDOKUMENT_AI.Index]), 0);
      tipNaziv := UpperCase(VarToStr(grdDok1Dokumenti_tv.DataController.Values[recid, grdDok1Dokumenti_tvTIP_DOKUMENT_NAZIV.Index]));
      evrocanjeId := StrToIntDef(VarToStr(grdDok1Dokumenti_tv.DataController.Values[recid, grdDok1Dokumenti_tvEVROCANJE_ID.Index]), 0);

      // Izbran stari dokument
      if dokAi = 0 then
      begin
        pmDok1Vsebina.Visible := True;
        pmDok1Uredi.Visible := False;
        pmDok1Kopirajinuredi.Visible := False;
        pmDok1Kopirajpotdodokumenta.Visible := True;
        pmDok1Kopirajpotdodokumenta.Enabled := True;
        pmDok1Odprimestodatoteke.Visible := True;
        pmDok1Odprimestodatoteke.Enabled := True;
        pmDok1Ponovnoposlji.Visible := True;
        pmDok1Ponovnoposlji.Enabled := Priprava_dokumentov_dovoli_posiljanje_starih_prm;
//        pmDok1HitroNASLOV.Visible := False;
        btDok1Brisi.Enabled := False;
        btDok1Vsebina.Enabled := True;
      end else
      // Lasten dokument
      if tipNaziv = 'DOKUMENT' then
      begin
        pmDok1Vsebina.Visible := True;
        pmDok1Uredi.Visible := False;
        pmDok1Kopirajinuredi.Visible := False;
        // eVrocanje
        if evrocanjeId > 0 then
        begin
          pmDok1Kopirajpotdodokumenta.Visible := False;
          pmDok1Kopirajpotdodokumenta.Enabled := False;
          pmDok1Odprimestodatoteke.Visible := False;
          pmDok1Odprimestodatoteke.Enabled := False;
        end else
        begin
          pmDok1Kopirajpotdodokumenta.Visible := True;
          pmDok1Kopirajpotdodokumenta.Enabled := True;
          pmDok1Odprimestodatoteke.Visible := True;
          pmDok1Odprimestodatoteke.Enabled := True;
        end;
        pmDok1Ponovnoposlji.Visible := False;
//        pmDok1HitroNASLOV.Visible := True;

        btDok1Brisi.Enabled := not (status in [2,3]);
        btDok1Vsebina.Enabled := True;
      end else
      // Novi dokumenti
      begin
        pmDok1Vsebina.Visible := True;
        pmDok1Uredi.Visible := True;
        pmDok1Kopirajinuredi.Visible := True;
        pmDok1Uredi.Enabled := Priprava_dokumentov_dovoli_urejanje_poslanih_prm or (not (status in [2,3])); // Ni poslan - ni pdf-a ali napaka
        pmDok1Kopirajpotdodokumenta.Visible := True;
        pmDok1Kopirajpotdodokumenta.Enabled := (status in [2,3]); // Poslan
        pmDok1Odprimestodatoteke.Visible := True;
        pmDok1Odprimestodatoteke.Enabled := (status in [2,3]); // Poslan
        pmDok1Ponovnoposlji.Visible := False;

        btDok1Brisi.Enabled := not (status in [2,3]);
        btDok1Vsebina.Enabled := True;
//        pmDok1HitroNASLOV.Visible := True;
      end;
    end else
    begin
      pmDok1Vsebina.Visible := False;
      pmDok1Uredi.Visible := False;
      pmDok1Kopirajpotdodokumenta.Visible := False;
      pmDok1Odprimestodatoteke.Visible := False;
      pmDok1Ponovnoposlji.Visible := False;
//      pmDok1HitroNASLOV.Visible := True;

      btDok1Brisi.Enabled := False;
      btDok1Vsebina.Enabled := False;
    end;

  end else
  begin
    btPosiljDokHitro.Enabled := False;
  end;
end;

procedure TdlgRezervacije.grdDolocilaDblClick(Sender: TObject);
begin
  with dmDolocila do
    if tblDolocila.EOF and tblDolocila.BOF then
      btnNoviClick(Sender)
    else
      btnSpreminjanjeClick(Sender);
end;

procedure TdlgRezervacije.grdDolocilaDrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn; State: TGridDrawState);
begin
  if dmDolocila.tblDolocilaSTATUS.AsString='S' then
    with Sender as TDBGrid do begin
      if Recepcija_prm='DOBRNA' then
        Canvas.Font.Color:= clRed
      else
        Canvas.Font.Color:= clSilver;
      DefaultDrawColumnCell(Rect,DataCol,Column,State);
    end;
end;

procedure TdlgRezervacije.grdDolocilaKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  case Key of
  VK_ESCAPE:
    begin
      ModalResult := mrCancel;
      Key := 0;
    end;
  VK_INSERT:
    begin
      btnNoviClick(Sender);
      Key := 0;
    end;
  VK_DELETE:
    begin
      btnBrisanjeClick(Sender);
      Key := 0;
    end;
  VK_RETURN:
    begin
      btnSpreminjanjeClick(Sender);
      Key := 0;
    end;
  end;
end;

procedure TdlgRezervacije.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
//  if (Key = VK_INSERT) and grdGostiGosti.Focused  { .grd_TV_GostiGosti.   .Focused} then begin
//    btGostiDodajClick(Sender);
//    Key := 0;
//  end;

 if (Key = VK_INSERT) AND (ActiveControl<>grdPopust) AND (ActiveControl<>grdPlacila) AND (ActiveControl<>grdGostiGosti) then begin
      btnNoviClick(Sender);
      Key := 0;
  end;
end;

procedure TdlgRezervacije.Postavi_Info_splosno;
begin
  cpSplosno.Caption := 'S P L O Š N O';

  if cpSplosno.Collapsed then begin
    cpSplosno.Caption := Pad(cpSplosno.Caption,98) + 'Obrat: ' + cbObrat.Text +
                                                     '      Status: ' + cbStatus.Text;
    if dmGlaveRezervacij.tblGlaveRezervacijPARTNER_ID.AsInteger<>0 then
      cpSplosno.Caption := cpSplosno.Caption + '      Partner: ' + edNazivPartnerja.Text;
    if dmGlaveRezervacij.tblGlaveRezervacijNAR_PARTNER_ID.AsInteger<>0 then
      cpSplosno.Caption := cpSplosno.Caption + '      Plaènik: ' + edNazivPlacnika.Text;

  end;
end;

procedure TdlgRezervacije.Postavi_Info_kontakt;
begin
  cpKontakt.Caption := 'K O N T A K T N I   P O D A T K I';

  if cpKontakt.Collapsed then
    cpKontakt.Caption := Pad(cpKontakt.Caption,89) + 'Oseba: ' + edOseba.Text;  //dmGlaveRezervacij.tblGlaveRezervacijNAZIV_OSEBA.asString;
end;

procedure TdlgRezervacije.Postavi_Info_placil;
begin
  cpPlacila.Caption := 'P L A È I L A';
  if cpPlacila.Collapsed AND (not (dmPlacilaRez.sqlPlacila.Eof and dmPlacilaRez.sqlPlacila.bof)) then begin
    dmSQL.Query('SELECT sum(ZNESEK) ZNESEK, sum(case when RACUN_ID<>0 then ZNESEK else 0 end) KORISTI FROM RACUNI_PLACILA '+
                 'WHERE STATUS<>3 AND REZERVACIJA_ID = '+IntToStr(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger),'dbRecepc');
    if not dmSQL.Prazno then
      if AvansJeRacun_prm then
        cpPlacila.Caption := Pad(cpPlacila.Caption,100) + 'Plaèilo: '+FormatFloat('###,###,##0.00',dmSQL.SQL.FieldByName('ZNESEK').AsFloat)+' EUR'
      else
        cpPlacila.Caption := Pad(cpPlacila.Caption,100) + 'Plaèilo: '+FormatFloat('###,###,##0.00',dmSQL.SQL.FieldByName('ZNESEK').AsFloat)+' EUR'
                                                   + ' / Korišèeno: '+FormatFloat('###,###,##0.00',dmSQL.SQL.FieldByName('KORISTI').AsFloat)+' EUR';
  end;
end;

procedure TdlgRezervacije.Postavi_Info_popust;
begin
  cpPopust.Caption := 'P O P U S T I,  P R O V I Z I J E';
  if cpPopust.Collapsed AND (not (frmPogPopust.sqlPopust.Eof and frmPogPopust.sqlPopust.bof)) then begin
    dmSQL.Query('SELECT ODSTOTEK, ZNESEK FROM REZERV_POPUSTI '+
                 'WHERE POG_REZ_ID = '+IntToStr(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger),'dbRecepc');
    if not dmSQL.Prazno then begin
      cpPopust.Caption := Pad(cpPopust.Caption,91) + 'Popust: ';
      while not dmSQL.SQL.Eof do begin

        if dmSQL.SQL.FieldByName('ODSTOTEK').AsFloat <> 0 then
          cpPopust.Caption := cpPopust.Caption + FormatFloat('###,###,##0.00',dmSQL.SQL.FieldByName('ODSTOTEK').AsFloat)+' %;  ';
        if dmSQL.SQL.FieldByName('ZNESEK').AsFloat <> 0 then
          cpPopust.Caption := cpPopust.Caption + FormatFloat('###,###,##0.00',dmSQL.SQL.FieldByName('ZNESEK').AsFloat)+' EUR;  ';

        dmsql.SQL.next;
      end;
      cpPopust.Caption := RTrimS(cpPopust.Caption,';  ');
    end;
  end;
end;

procedure TdlgRezervacije.Postavi_Info_dodatno;
begin
  cpDodatno.Caption := 'D O D A T N O';

  if cpDodatno.Collapsed AND (edNazivProdajnik.Text<>'') then begin
    cpDodatno.Caption := Pad(cpDodatno.Caption,97) + Label34.Caption+' ' + edNazivProdajnik.Text;

    if DBskrbnik.Text<>'' then
      cpDodatno.Caption := cpDodatno.Caption + '      '+Label47.Caption+' ' + DBskrbnik.Text;

    if PrikazAgent_prm and (edNazivAgent.Text<>'') then
      cpDodatno.Caption := cpDodatno.Caption + '      '+Label45.Caption+' ' + edNazivAgent.Text;

  end;
end;


procedure TdlgRezervacije.Postavi_Info_alarmi;
begin
  cpAlarmi.Caption := 'A L A R M I';
  if cpAlarmi.Collapsed AND (not (dmGlaveRezervacij.sqlRezerv_alarmi.Eof and dmGlaveRezervacij.sqlRezerv_alarmi.bof)) then begin

    cpAlarmi.Caption := Pad(cpAlarmi.Caption,100) + 'Alarmi: '+IntToStr(dmGlaveRezervacij.sqlRezerv_alarmi.RecordCount)+'x';

  end;
end;

procedure TdlgRezervacije.Postavi_Info_gosti;
begin
  cpGosti.Caption := 'G O S T I';
  if cpGosti.Collapsed AND (not (dmGlaveRezervacij.sqlRezerv_gosti.Eof and dmGlaveRezervacij.sqlRezerv_gosti.bof)) then begin

    cpGosti.Caption := Pad(cpGosti.Caption,100) + 'Gostov: '+IntToStr(dmGlaveRezervacij.sqlRezerv_gosti.RecordCount)+'x';

  end;
end;

procedure TdlgRezervacije.Postavi_Info_dokument;
var
  I : integer;
begin
  cpDokument.Caption := 'D O K U M E N T I';
  if cpDokument.Collapsed then begin

    I:= 0;
    if dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_1.AsString <> '' then
      Inc(I);
    if dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_2.AsString <> '' then
      Inc(I);
    if dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_3.AsString <> '' then
      Inc(I);
    if dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_4.AsString <> '' then
      Inc(I);
    if dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_5.AsString <> '' then
      Inc(I);
    if dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_6.AsString <> '' then
      Inc(I);

    if I > 0 then
      cpDokument.Caption := Pad(cpDokument.Caption,96) + 'Dokumenti: '+IntToStr(I)+'x';

  end;
end;

procedure TdlgRezervacije.Postavi_cPanele;
begin
  cpSplosno.Collapsed := false;
  cpKontakt.Collapsed := false;
  cpNapotnica.Collapsed := true;
  cpPopust.Collapsed := dmGlaveRezervacij.tblGlaveRezervacij.State <> dsInsert;
  cpPlacila.Collapsed := true;

  if (ObvezenProdajnik_prm OR PrikazInspektor_prm OR ObvezenProdajnikRez_prm) AND (dmGlaveRezervacij.tblGlaveRezervacij.State = dsInsert) then
    cpDodatno.Collapsed := false
  else
    cpDodatno.Collapsed := true;

  cpDolocila.Collapsed := false;
  cpDokument.Collapsed := false;
  cpAlarmi.Collapsed := true;
  cpGosti.Collapsed := true;
  cpDragon.Collapsed := true;
  cpKronologija.Collapsed := true;

//  Postavi_Info_placil;
end;




procedure TdlgRezervacije.PostaviPanele(dostop : boolean);
begin
  cpSplosno.Enabled := dostop;
  cpKontakt.Enabled := dostop;

  pnl_plac_gumbi.Enabled := dostop;
  pnlProdajaPlacila.Enabled := dostop;
  pnlPop_gumbi.Enabled := dostop;

  cpDragon.Enabled := dostop;
  cpAlarmi.Enabled := dostop;
  cpGosti.Enabled := dostop;
  cpNapotnica.Enabled := dostop;

  if (Rezerv_posilj_dok_v2_prm = '0') then
  begin
    cpDokument1.Visible := False;
    cpPosiljanjeDokumentacije.Visible := False;
  end;
  if (Rezerv_posilj_dok_v2_prm = '1') then
  begin
    cpDokument.Visible := False;
  end;

  // stari dokumenti
  if (Rezerv_posilj_dok_v2_prm = '0') or (Rezerv_posilj_dok_v2_prm = '2') then
  begin
    cpDokument.Enabled := dostop;

    edDok_1.ReadOnly := not Glob_RezDokument_Edit;
    edDok_2.ReadOnly := not Glob_RezDokument_Edit;
    edDok_3.ReadOnly := not Glob_RezDokument_Edit;
    edDok_4.ReadOnly := not Glob_RezDokument_Edit;
    edDok_5.ReadOnly := not Glob_RezDokument_Edit;
    edDok_6.ReadOnly := not Glob_RezDokument_Edit;

    edDok_1.Enabled := dostop;
    edDok_2.Enabled := dostop;
    edDok_3.Enabled := dostop;
    edDok_4.Enabled := dostop;
    edDok_5.Enabled := dostop;
    edDok_6.Enabled := dostop;
    btnBrowse1.Enabled := dostop;
    btnBrowse2.Enabled := dostop;
    btnBrowse3.Enabled := dostop;
    btnBrowse4.Enabled := dostop;
    btnBrowse5.Enabled := dostop;
    btnBrowse6.Enabled := dostop;
    btnMail1.Enabled := dostop;
    btnMail2.Enabled := dostop;
    btnMail3.Enabled := dostop;
    btnMail4.Enabled := dostop;
    btnMail5.Enabled := dostop;
    btnMail6.Enabled := dostop;
  end;
  // novi dokumenti
  if (Rezerv_posilj_dok_v2_prm = '1') or (Rezerv_posilj_dok_v2_prm = '2') then
  begin
    cpDokument1.Enabled := dostop;
    cpPosiljanjeDokumentacije.Enabled := dostop;

    btDok1Nast.Visible := Glob_RezDokument_Nastavitve;
    btPosiljDokNast.Visible := Glob_RezDokument_Nastavitve;
  end;

  btnNovi.Enabled := dostop;

  cbStatus.Enabled := true;
end;

procedure TdlgRezervacije.PoazurirajDostopa_Prioriteta;
begin
  if (not AppGlob.PrivilegijGlob_S_krka_OK) OR
     ((dmGlaveRezervacij.tblGlaveRezervacij.State<>dsInsert) AND
      ((not AppGlob.PrivilegijGlob_S_OK) OR (not dmGlaveRezervacij.Privilegij_LastnikRez))) then begin

    PostaviPanele(false);

    if btnPotrdi.CanFocus then
       btnPotrdi.setfocus;
  end;
end;

procedure TdlgRezervacije.PoazurirajGumbeGrida;
var
  Prazno : Boolean;
begin
  with dmDolocila do
    Prazno := tblDolocila.EOF and tblDolocila.BOF;

  btnDodajanjePlacila.Enabled := (not Prazno) AND (StrToInt(SumDol.Caption)>=1) AND Glob_PlacilaRezerv;

  btnSpreminjanje.Enabled := not Prazno;
  {btnBrisanje.Enabled := not Prazno;}
  btnKopiranje.Enabled := (not Prazno) AND AppGlob.PrivilegijGlob_S_OK AND dmGlaveRezervacij.Privilegij_LastnikRez;
  btnWord.Enabled := not Prazno AND AppGlob.PrivilegijGlob_S_OK AND dmGlaveRezervacij.Privilegij_LastnikRez;
  btnMail.Enabled := not Prazno AND AppGlob.PrivilegijGlob_S_OK AND dmGlaveRezervacij.Privilegij_LastnikRez;
  btnStorno.Enabled := (not Prazno) and (not dmDolocila.DolociloJeStornirano) and PrivilegijOK and AppGlob.PrivilegijGlob_S_OK AND dmGlaveRezervacij.Privilegij_LastnikRez;
  btnRazbij.Enabled := (not Prazno) and (dmDolocila.tblDolocilaKOLIKO_SOB.AsInteger > 1) and AppGlob.PrivilegijGlob_S_OK AND dmGlaveRezervacij.Privilegij_LastnikRez;
  cbObrat.Enabled := {FIzPogodbe and} Prazno;

  btnKoristi.Visible := (not Prazno) and (not dmDolocila.DolociloJeStornirano) and Glob_KoristiRezerv;
  if btnKoristi.Visible then begin
    if dmDolocila.tblDolocilaKORISTI_OSEB.AsInteger <= 0 then begin
      btnKoristi.Caption := 'Koristi';
      btnKoristi.ImageIndex := 367;
    end
    else begin
      btnKoristi.Caption := 'Sprosti';
      btnKoristi.ImageIndex := 373;
    end;
  end;
end;

procedure TdlgRezervacije.PoazurirajGumbePlacil;
var
  Prazno : Boolean;
  i, vrid: Integer;
//  plac_vr_list: TStringList;
  plac_vr_in_list: Boolean;
begin
  with dmPlacilaRez do
    Prazno := sqlPlacila.EOF and sqlPlacila.BOF;

  if not Assigned(Placila_za_vracilo_array) then
  begin
    Placila_za_vracilo_array := TStringList.Create;
    Placila_za_vracilo_array.Delimiter := ',';
    Placila_za_vracilo_array.DelimitedText := Placila_za_vracilo_list_prm;
  end;

  vrid := 0;
  if not Prazno then vrid := dmPlacilaRez.sqlPlacilaTIP_PLACILO_ID.AsInteger;
  plac_vr_in_list := False;
  if (vrid > 0) and (Placila_za_vracilo_array.Count > 0) then
  begin
    for i := 0 to Placila_za_vracilo_array.Count - 1 do
    begin
      if Placila_za_vracilo_array[i] = IntToStr(vrid) then
      begin
        plac_vr_in_list := True;
        Break;
      end;
    end;
  end;

  {btnDodajanjePlacila.Enabled := (Recepcija_prm<>'CATEZ') OR ((Recepcija_prm='CATEZ') and PrivilegijOK);}
  btnSpreminjanjePlacila.Enabled := (not Prazno) and Glob_PlacilaRezerv {and PrivilegijOK};
  btnBrisanjePlacila.Enabled := (not Prazno) and PrivilegijOK and Glob_PlacilaRezerv;
  btnPlaciloVracilo.Enabled := (not Prazno) and PrivilegijOK and Glob_PlacilaRezerv and
                               Glob_PlacilaRezerv_vracilo and // Prioriteta za vraèilo: Placila_na_rezervaciji_vracilo
                               (AvansJeRacun_prm = False) and // Za Avans ne sme biti raèun
                               (svcURL_rez_prm <> '') and     // Ima URL za web plaèila  INI: svcURL REZERVACIJA
                               (dmPlacilaRez.sqlPlacilaRACUN_ID.AsInteger = 0) and // Ni uporabljeno
                               (Placila_za_vracilo_list_prm <> '') and  // V INiju je nastavljena lista plaèil za katere velja vraèilo INI: REZERVACIJE PLACILA ZA VRACILO SEZNAM
                               plac_vr_in_list and // Izbrano plaèilo je na listi INI: REZERVACIJE PLACILA ZA VRACILO SEZNAM
                               (dmPlacilaRez.sqlPlacilaZNESEK.AsFloat > 0 ) and
                               (dmPlacilaRez.sqlPlacilaLIKVIDATOR.AsInteger = 0 );  // V polje LIKVIDATOR se zapiše POZICIJA zapisa, ki je bil vrnjen. Èe obstaja je že vrnjen.
  Postavi_Info_placil;
end;

procedure TdlgRezervacije.PoazurirajGumbePopust;
var
  Prazno : Boolean;
begin
  with frmPogPopust do
    Prazno := sqlPopust.EOF and sqlPopust.BOF;

  btnSpreminjanjePopust.Enabled := (not Prazno) {and PrivilegijOK};
  btnBrisanjePopust.Enabled := (not Prazno) and PrivilegijOK;
  btnDodajanjePopust.Enabled := PrivilegijOK;

  Postavi_Info_popust;
end;

procedure TdlgRezervacije.grdDolocilaKeyPress(Sender: TObject;
  var Key: Char);
begin
  if Key in ['0'..'9'] then
    begin
      fldSearch.Text := fldSearch.Text+Key;
      fldSearch.SelStart := Length(fldSearch.Text)+1;
      if not dmDolocila.Search(fldSearch.Text) then
        fldSearch.Text := '';
      Key := #0;
    end
  else if Key = #8 then { del }
    begin
      if fldSearch.Text<>'' then
        begin
          fldSearch.Text := Copy(fldSearch.Text,1,Length(fldSearch.Text)-1);
          if not dmDolocila.Search(fldSearch.Text) then
            fldSearch.Text := '';
          Key := #0;
        end;
    end;
end;

procedure TdlgRezervacije.grdDolocilaTitleClick(Column: TColumn);
begin
//  dmDolocila.tblDolocila.IndexFieldNames := Column.FieldName;
end;

procedure TdlgRezervacije.btnPogodbaClick(Sender: TObject);
var
  Pogodba : Integer;
begin
  {!!! ListaPogodb(Pogodba); !!!}
  if frmPogodbeniCenik.Izbira(dmGlaveRezervacij.tblGlaveRezervacijOBRAT_ID.AsInteger, Pogodba) AND (PrvaPog <> Pogodba) then
    begin
      if dmGlaveRezervacij.tblGlaveRezervacij.State=dsBrowse then
        dmGlaveRezervacij.tblGlaveRezervacij.Edit;
      dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger := Pogodba;
      edPogodba.Modified := true;
      edPogodbaExit(Sender);
    end;
end;

procedure TdlgRezervacije.edPogodbaEnter(Sender: TObject);
begin
  PrvaPog := dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger;
end;

procedure TdlgRezervacije.edPogodbaExit(Sender: TObject);
var
  jezik,valuta : Integer;
  Stop : boolean;

  function DatumskaOmejitev_OK : boolean;
  begin
    Result := true;

    if dmPogodbe.tblPogodbeDAT_VELJ_DO.AsDateTime <= Date then
      Result := false

    else if (dmPogodbe.tblPogodbe['DAT_MAX_VPIS'] <> null) and
       (dmPogodbe.tblPogodbeDAT_MAX_VPIS.AsDateTime < dmGlaveRezervacij.tblGlaveRezervacijDAT_REZERVACIJA.AsDateTime) then begin
      Result := false;
      Stop := true;
    end;
  end;

  procedure Preveri_StatisticneNivoje;
  begin
    with dmGlaveRezervacij,dmPogodbe do begin
      JeUpdateStatNivoDolocil := false;

      if (PrvaPog <> dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger) and
         (dmGlaveRezervacij.tblGlaveRezervacij.State <> dsInsert) then begin

        dmSQL.Query('select min(case when TIP_GOST_ID<>'+IntToStr(tblPogodbeTIP_GOST_ID.AsInteger)+' then TIP_GOST_ID end) TG, '+
                          ' min(case when TIP_PROGRAM_ID<>'+IntToStr(tblPogodbeTIP_PROGRAM_ID.AsInteger)+' then TIP_PROGRAM_ID end) TP, '+
                          ' min(case when TIP_PK_ID<>'+IntToStr(tblPogodbeTIP_PK_ID.AsInteger)+' then TIP_PK_ID end) PK '+
                     ' from REZERV_DOLOCILA '+
                    ' where coalesce(STATUS,'' '')<>''S'''+
                      ' and REZERVACIJA_ID = '+IntToStr(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger), 'dbRecepc');

        if (not dmSQL.Prazno) and ((dmSQL.SQL.FieldByName('TG').AsInteger <> 0) or
                                   (dmSQL.SQL.FieldByName('TP').AsInteger <> 0) or
                                   (dmSQL.SQL.FieldByName('PK').AsInteger <> 0)) and
           (MessageDlg(PrevedenTekst('Statistièni nivoji v doloèilih rezervije niso skladni s podatki v pogodbi! Potrdi prepis podatka ?'),mtConfirmation, [mbYes, mbNo], 0) = mrYes) then begin
//            update

          JeUpdateStatNivoDolocil := true;
//          dmsql.exec('update REZERV_DOLOCILA set TIP_GOST_ID = '+IntToStr(tblPogodbeTIP_GOST_ID.AsInteger)+
//                                              ', TIP_PROGRAM_ID = '+IntToStr(tblPogodbeTIP_PROGRAM_ID.AsInteger)+
//                                              ', TIP_PK_ID = '+IntToStr(tblPogodbeTIP_PK_ID.AsInteger)+
//                     ' where REZERV_DOLOCILA.REZERVACIJA_ID = '+IntToStr(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger), 'dbRecepc');

        end;
      end;
    end;

  end;


begin
  with dmGlaveRezervacij,dmPogodbe do
    if (tblGlaveRezervacij.State<>dsBrowse) AND (edPogodba.Modified) then begin
      Stop := false;

      if (tblGlaveRezervacij['POGODBA_ID']<>Null) then begin

        if dmPogodbe.LocatePogodba(tblGlaveRezervacijPOGODBA_ID.AsInteger) and DatumskaOmejitev_OK then begin
          tblGlaveRezervacij['PARTNER_ID'] := tblPogodbe['POG_PARTNER_ID'];
          tblGlaveRezervacijNAR_PARTNER_ID.asInteger := dmPogodbe.tblPogodbeNAR_PARTNER_ID.AsInteger;

          tblGlaveRezervacij['NAC_OBRAC_PRO'] := tblPogodbe['NAC_OBRAC_PRO'];
          tblGlaveRezervacij['ZNE_PROVIZIJA1'] := tblPogodbe['ZNE_PROVIZIJA1'];
          tblGlaveRezervacij['ZNE_PROVIZIJA2'] := tblPogodbe['ZNE_PROVIZIJA2'];

          tblGlaveRezervacijSPOL.AsString := ' ';

          if (dmPogodbe.tblPogodbeOSEBA_ID.AsInteger<>0) AND (PrometNosilec_pog_prm OR (Recepcija_prm='KRKA_ZDR')) then begin
            tblGlaveRezervacij['NOSILEC_ID'] := tblPogodbeOSEBA_ID.AsInteger;
//            if edNazivProdajnik.Visible then
            edNazivProdajnik.Text := NazivOsebja(tblGlaveRezervacijNOSILEC_ID.AsInteger);
          end;

          edNazivPartnerja.Text := NazivPartnerja(tblGlaveRezervacijPARTNER_ID.AsInteger);
          if dmGlaveRezervacij.tblGlaveRezervacijNAR_PARTNER_ID.AsInteger<>0 then
            edNazivPlacnika.Text := NazivPartnerja(dmGlaveRezervacij.tblGlaveRezervacijNAR_PARTNER_ID.AsInteger)
          else
            edNazivPlacnika.Clear;

          if tblGlaveRezervacijPOGODBA_ID.AsInteger <> 0 then begin
            edNazivPartnerjaPog.Text := NazivPartnerjaIzPog(tblGlaveRezervacijPOGODBA_ID.AsInteger);
          end
          else
            edNazivPartnerjaPog.Clear;
          edNazivPartnerjaPog.Visible := (tblGlaveRezervacijPOGODBA_ID.AsInteger <> 0) AND (edNazivPartnerjaPog.Text<>edNazivPartnerja.Text);
          edOpisPog.Visible := tblGlaveRezervacijPOGODBA_ID.AsInteger <> 0;


          edNazivDrzava.Text := NazivDrzave(tblGlaveRezervacijDRZAVA_ID.AsInteger,jezik,valuta);

          PrepisiPogodbenePopuste(PrvaPog,tblGlaveRezervacijPOGODBA_ID.AsInteger);
          frmPogPopust.sqlPopust.Close;
          frmPogPopust.sqlPopust.Open;

          edPogodba.Modified := false;


          Preveri_StatisticneNivoje;


        end
        else begin
          if Stop then
            SplosnaNapaka(PrevedenTekst('Izbira pogodbe ni dovoljeno. Datum vpisa nove rezervacije na pogodbi je poteklo!'))
          else begin
            if Prevedi_prm then
              SplosnaNapaka('Pogrešan broj ugovora !')
            else
              SplosnaNapaka('Napaèna številka pogodbe !');
          end;
          tblGlaveRezervacijPOGODBA_ID.FocusControl;
        end;

      end
      else if PrvaPog <> 0 then begin
        PrepisiPogodbenePopuste(PrvaPog, 0);
        frmPogPopust.sqlPopust.Close;
        frmPogPopust.sqlPopust.Open;

        edPogodba.Modified := false;
      end;
      PrikazKreiranjePosebnegaProstora();
      LoadOpombe;
    end;
end;

procedure TdlgRezervacije.cbObratChange(Sender: TObject);
begin
  try
    PrikazKreiranjePosebnegaProstora();
    if dmGlaveRezervacij.tblGlaveRezervacij.State=dsBrowse then
      dmGlaveRezervacij.tblGlaveRezervacij.Edit;
    dmGlaveRezervacij.tblGlaveRezervacij['OBRAT_ID'] := SifraObrataIzPozicije(cbObrat.ItemIndex);
  except
  end;
end;

procedure TdlgRezervacije.FormCreate(Sender: TObject);
var
  I : integer;
  Stavek : string;
begin
  if Maximized_Rez_prm then
    self.WindowState:=wsMaximized;

  cpRezervacija.ExpandAll;

  with cbObrat,dmGlaveRezervacij do
    begin
      Items.Assign(RecpGlob.SeznamObratov);
      ItemIndex := PozicijaObrata(RecpGlob.TekociObrat);
      {TekociObrat := 1;}
    end;
  OnKeyPress := dlgOsnova.FormKeyPress;
  dmDolocila.dsDolocila.OnDataChange := dsDolocilaDataChange;

  sqlSubGost.SQL.Text := KonvertSQL.Prevedi_SQL(StavekSqlSubGost);


  if Auto_Agenc_prm  OR PrikazPlacnik_prm OR (Recepcija_prm='BLED_GHT') then begin
    Label36.Enabled := true;
    edPlacnik.Enabled := true;
    edNazivPlacnika.Enabled := true;
    btnPlacnik.Enabled := true;
  end
  else begin
    Label36.Enabled := false;
    edPlacnik.Enabled := false;
    edNazivPlacnika.Enabled := false;
    btnPlacnik.Enabled := false;
  end;

  pnlBarva.Visible := PlahtaMreza_prm;
  btnBarva.Visible := PlahtaMreza_prm;

  Label37.Enabled := ShowTujaSifraRez_prm;
  edTujaSif.Enabled := ShowTujaSifraRez_prm;

  btnSFgost.Visible := ShowTujaSifraGost_prm;
  btnVsebGost.Visible := (Recepcija_prm = 'KRKA_ZDR');


//  Label48.Visible := ShowRelacija_prm;
//  DBrelacija.Visible := ShowRelacija_prm;
  cxDBCheckBox1.Visible := ShowRelacija_prm;
  cxDBMemo1.Visible := ShowRelacija_prm;

  cxDBCheckBox2.Visible := ShowPrtljaga_prm;


  if Auto_Agenc_prm OR PrikazPlacnik_prm OR (Recepcija_prm='BLED_GHT') OR PlahtaMreza_prm OR ShowTujaSifraRez_prm OR ShowRelacija_prm then begin

    if (ShowTujaSifraRez_prm OR ShowRelacija_prm) and (not (Auto_Agenc_prm OR PrikazPlacnik_prm OR (Recepcija_prm='BLED_GHT'))) then begin
//      Label37.Top := Label36.Top;
//      edTujaSif.Top := edPlacnik.Top;

//      Label48.Top := Label37.Top;
//      DBrelacija.Top := edTujaSif.Top;

//      dlgRezervacije.Height := 662{619};
//      Panel3.Height := 400;
    end
    else if ShowTujaSifraRez_prm OR ShowRelacija_prm then begin
//      dlgRezervacije.Height := 682;
//      Panel3.Height := 420;
    end
    else begin
//      dlgRezervacije.Height := 662;
//      Panel3.Height := 400;//378;
    end;

    if (not ShowTujaSifraRez_prm) AND ShowRelacija_prm then begin
//      Label48.Left := Label37.Left;
//      DBrelacija.Left := edTujaSif.Left;
    end;

  end
  else begin
//    dlgRezervacije.Height := 538;
//    Panel3.Height := 376;
  end;

  pnlKK.Visible := Rez_KredKard_prm;
//  if pnlKK.Visible then
//    dlgRezervacije.Height := dlgRezervacije.Height + pnlKK.Height;

  cpDragon.Visible := Dragon_prm;


  cpAlarmi.Visible := RezervAlarmi_prm;
  cpGosti.Visible := Rezerv_gosti_prm;
  // cpGost/grid gosti uporablja dmDrzaveSkupni zato poskrbimo da so države na voljo
  if Rezerv_gosti_prm then
  begin
    dmOsebniDokumenti.sqlOsebniDokumenti.Active := True;
    dmDrzaveSkupni.sqlDrzava.Active := True;
  end;

  cpDokument.Visible := DokumentiWord_prm AND (DokumentiWordCnt_prm > 0);
  btnMail1.Visible := cpDokument.Visible AND (Recepcija_prm='BLED_GHT');
  btnMail2.Visible := cpDokument.Visible AND (Recepcija_prm='BLED_GHT');
  btnMail3.Visible := cpDokument.Visible AND (Recepcija_prm='BLED_GHT');
  btnMail4.Visible := cpDokument.Visible AND (Recepcija_prm='BLED_GHT');
  btnMail5.Visible := cpDokument.Visible AND (Recepcija_prm='BLED_GHT');
  btnMail6.Visible := cpDokument.Visible AND (Recepcija_prm='BLED_GHT');
  if cpDokument.Visible then begin
    cpDokument.Height := (DokumentiWordCnt_prm * 24) + 25 + 31;

//    dlgRezervacije.Height := dlgRezervacije.Height + pnlDokum.Height;
  end;


  if Auto_Agenc_prm OR (Recepcija_prm='CATEZ') OR (Recepcija_prm='BLED_GHT') then begin
    if MsSql then begin
      Stavek := sqlDokument.SQL.Text;
      Stavek := Replace(Stavek, 'from dual', ' ', False);
      sqlDokument.SQL.Text := Stavek;
    end;

    sqlDokument.Open;
    cbTipPlaciloid.Enabled := true;
//    DBdokumentPl.Left := 223;
  end
  else begin
    cbTipPlaciloid.Enabled := false;
//    DBdokumentPl.Left := 72;
  end;

  if AvansJeRacun_prm then begin
    btnBrisanjePlacila.Caption := PrevedenTekst('Storno');
  end;


  if SatusRezTabela_prm then begin

    cbStatus.Properties.Items.Clear;

    for I:=1 to Length(CrkeStatusa) do
      cbStatus.Properties.Items.Add(dmRecpGlob.OpisStatusRezervacije(2, copy(CrkeStatusa,I,1)));

  end
  else if Recepcija_prm='LARIX' then begin
    cbStatus.Properties.Items.Strings[2] := 'Avans';
    cbStatus.Properties.Items.Strings[3] := 'Seminar';
    cbStatus.Properties.Items.Strings[4] := 'Informativna';
    cbStatus.Properties.Items.Strings[5] := 'Ponudba';
    cbStatus.Properties.Items.Add('Opcija');
  end
  else if (Recepcija_prm='PALACE') AND Prevedi_prm then begin
    cbStatus.Properties.Items.Strings[5] := 'Sprejeta ponudba';
    if Prevedi_prm then begin
      cbStatus.Properties.Items.Strings[0] := 'Nepotvrðena';
      cbStatus.Properties.Items.Strings[1] := 'Potvrðena';
      cbStatus.Properties.Items.Strings[2] := 'Ugovorena';
      cbStatus.Properties.Items.Strings[4] := 'Ponuda';
      cbStatus.Properties.Items.Strings[5] := 'Prejeta ponuda';
    end;
  end
  else if (Recepcija_prm='BLED_GHT') OR (Recepcija_prm='KRKA_ZDR') OR (Recepcija_prm='HIT') OR (Recepcija_prm='PALACE') then begin
    cbStatus.Properties.Items.Clear;

    for I:=1 to Length(CrkeStatusa) do
      cbStatus.Properties.Items.Add(dmRecpGlob.OpisStatusRezervacije(2, copy(CrkeStatusa,I,1)));

  end
//  else if Recepcija_prm='HIT' then begin
//    cbStatus.Items.Strings[2] := 'Non refundable';
////    cbStatus.Items.Strings[4] := 'Skupina';
//    cbStatus.Items.Delete(4);
//    cbStatus.Items.Delete(4);
//  end
  else if Recepcija_prm='TERME_MB' then begin
    cbStatus.Properties.Items.Delete(4);
    cbStatus.Properties.Items.Delete(4);
  end
  else if Prevedi_prm then begin
    cbStatus.Properties.Items.Strings[0] := 'Nepotvrðena';
    cbStatus.Properties.Items.Strings[1] := 'Potvrðena';
    cbStatus.Properties.Items.Strings[2] := 'Ugovorena';
    cbStatus.Properties.Items.Strings[4] := 'Ponuda';
  end;

  Potrdilo1.Visible := ObdelajPrejemek_prm OR PotrdiloVzorec_prm;
  Ponudba1.Visible := PonudbaVzorec_prm;
  Obvestilooplailu1.Visible := Recepcija_prm = 'UNIOR';
  Storno1.Visible := StornoVzorec_prm;
  N1.Visible := Poloznica_prm;
  Polonica1.Visible := Poloznica_prm;
  Polonicaakajoi1.Visible := Poloznica_prm and (Recepcija_prm='DELFIN');

  btnDokPol.Visible := Poloznica_prm;
  btnDokPol1.Visible := Poloznica_prm;

  btnEVrocanje.Visible := KontrolaZZZS_prm;

  btnPlaciloVracilo.Visible := Placila_za_vracilo_list_prm<>'';

  miObvestilo.Visible  := not PotrdiDolocilo_prm;

  Obvestilorezervacija1.Visible := PotrdiDolocilo_prm;
  Obvestilodoloilo1.Visible := PotrdiDolocilo_prm;
  ObvestiloVsadoloilo1.Visible := PotrdiDolocilo_prm;

//  edDatum.ReadOnly := Recepcija_prm='CATEZ';

  if PrikazInspektor_prm then
    Label34.Caption := 'Gostitelj:'
  else if (Recepcija_prm='BLED_GHT') then
    Label34.Caption := 'Vpisnik:';


  Label47.Visible := true;
  DBskrbnik.Visible := true;

  if Recepcija_prm='KRKA_ZDR' then begin
    Label47.Caption := 'Skrbnik:';
    Label47.Visible := true;
    DBskrbnik.Visible := true;

//    Label47.Top := Label34.Top;
//    DBskrbnik.Top := edProdajnik.Top;
//
//    Label34.Top := Label34.Top + 22;
//    edProdajnik.Top := edProdajnik.Top + 22;
//    edNazivProdajnik.Top := edNazivProdajnik.Top + 22;
//    btnProdajnik.Top := btnProdajnik.Top + 22;
//    Label45.Top := Label45.Top + 22;
//    edAgent.Top := edAgent.Top + 22;
//    edNazivAgent.Top := edNazivAgent.Top + 22;
//    btnAgent.Top := btnAgent.Top + 22;
//    pnlBarva.Top := pnlBarva.Top + 22;
//    btnBarva.Top := btnBarva.Top + 22;
  end;

  if (Recepcija_prm = 'KRKA_ZDR') OR (Recepcija_prm = 'BLED_GHT') OR (Recepcija_prm = 'ADRIA') then begin
    Label44.Visible := false;
    cbSporocila_prek.Visible := false;
  end;

  if SkrijGostFax_prm then begin
    lblFax.Visible := false;
    DBfax.Visible := false;
  end;

//  pnlOpombeRezNaslov.Caption := ' Opombe Rezervacije';
  if Recepcija_prm = 'BLED_GHT' then
    pnlOpombeRezNaslov.Caption := ' Opombe za prodajo INTERNO';


  edRCG_ID.Visible := RCG_prm;
  Label1.Visible := RCG_prm;

  btnRampe.Visible := Rampe_prm;
  btnRampe.Caption := RampeCaption_prm;


//  btnOpomba.Visible := g_ModulOpombe;


//  dlgRezervacije.width:=1280;
//  dlgRezervacije.height:=768;
//  cpDolocila.Height:=500;
end;

procedure TdlgRezervacije.edPartnerExit(Sender: TObject);
begin
  edNazivPartnerja.Clear;
  if dmGlaveRezervacij.PreveriPartnerja and
    (dmGlaveRezervacij.tblGlaveRezervacijPARTNER_ID.AsInteger>0) then begin

    if dmGlaveRezervacij.tblGlaveRezervacij.State=dsBrowse then
      dmGlaveRezervacij.tblGlaveRezervacij.Edit;
    edNazivPartnerja.Text := dmPartner.wstblPartnerNAZIV.AsString;


    edNazivPartnerjaPog.Visible := (dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger <> 0) AND (edNazivPartnerjaPog.Text<>edNazivPartnerja.Text);
    edOpisPog.Visible := dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger <> 0;



{    if dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger = 0 then begin
      dmGlaveRezervacij.tblGlaveRezervacijZNE_PROVIZIJA1.AsFloat := dmPartner.wstblPartnerPROVIZIJA.AsFloat;
      dmGlaveRezervacij.tblGlaveRezervacijNAC_OBRAC_PRO.AsFloat := dmPartner.wstblPartnerNAC_OBRACUN.AsFloat;


            edNazivPartnerja.Text := NazivPartnerja(tblGlaveRezervacijPARTNER_ID.AsInteger);
            edNazivDrzava.Text := NazivDrzave(tblGlaveRezervacijDRZAVA_ID.AsInteger,jezik,valuta);

            PrepisiPogodbenePopuste(tblGlaveRezervacijPOGODBA_ID.AsInteger);
            frmPogPopust.sqlPopust.Close;
            frmPogPopust.sqlPopust.Open;
    end; }
  end;
end;

procedure TdlgRezervacije.btnDodajanjePlacilaClick(Sender: TObject);
begin
  if (not btnDodajanjePlacila.Enabled) or (not pnl_plac_gumbi.Enabled) then Exit;

  if Trim(dmGlaveRezervacij.tblGlaveRezervacijNAZIV_OSEBA.AsString)='' then begin
    if Prevedi_prm then
      SplosnaNapaka('Naziv gosta u rezervaciji nije upisan !')
    else
      SplosnaNapaka('Naziv gosta v rezervaciji ni podan !');
    Exit;
  end;


  with dmPlacilaRez do begin
    sqlPlacila.Insert;
    sqlPlacila['REZERVACIJA_ID'] := dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger;
    if dmGlaveRezervacij.tblGlaveRezervacijPARTNER_ID.AsInteger<>0 then
      sqlPlacila['TIP_PLACILO_ID'] := AvansDZ_prm
    else
      sqlPlacila['TIP_PLACILO_ID'] := AvansDNZ_prm;

    frmPlacilaRez.DodajanjePlacila;

    sqlPlacila.Close;
    sqlPlacila.Open;
  end;

  PoazurirajGumbePlacil;
  if btnSpreminjanjePlacila.Enabled then
    PoazurirajStatusRezervacije;
end;


procedure TdlgRezervacije.IzisiRacun;
begin
  try
    if frmIzpisAvRacuna = nil then begin
      frmIzpisAvRacuna:=TfrmIzpisAvRacuna.create(self);
    end;

    frmIzpisAvRacuna.IzpisAvansnegaRacuna(dmPlacilaRez.sqlPlacilaRACUN_ID.AsInteger,
                                          dmPlacilaRez.sqlPlacilaRACUN_ZAP.AsInteger,
                                          dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger,
                                          dmGlaveRezervacij.tblGlaveRezervacijJEZIK_SK.AsInteger,
                                          false);

  finally
    frmIzpisAvRacuna.Free;
    frmIzpisAvRacuna:=Nil;
  end;
end;

procedure TdlgRezervacije.btnSpreminjanjePlacilaClick(Sender: TObject);
var
  Tekst : string;
begin
  if (not btnSpreminjanjePlacila.Enabled) or (not pnl_plac_gumbi.Enabled) then Exit;

  if (Obdelaj_EMA_prm OR Obdelaj_ICE_prm OR Obdelaj_SixPay_prm) AND (dmPlacilaRez.sqlPlacilaSTEVILKA_RACUNA_EMA.AsInteger<>0) then Exit;


  if AvansJeRacun_prm then begin
    try
      if frmAvans = nil then begin
        frmAvans:=TfrmAvans.create(self);
      end;

      frmAvans.ShowModal;

    finally
      frmAvans.Free;
      frmAvans:=Nil;
    end;

    with dmPlacilaRez do begin
      sqlPlacila.Close;
      sqlPlacila.Open;
    end;
    PoazurirajGumbePlacil;
    Exit;
  end;

  if (not Racun_Avansi_prm) AND
    ((dmPlacilaRez.sqlPlacilaRACUN_ID.AsInteger <> 0) OR
     (dmPlacilaRez.sqlPlacila['RCP_PLACILO_ID'] <> null) OR
     ( (dmPlacilaRez.sqlPlacilaSTATUS.AsInteger = 1) AND
       (dmPlacilaRez.sqlPlacilaDATUM_UPDATE.AsDateTime < Date) )) then begin

    if AvansJeRacun_prm then begin
      if Prevedi_prm then
        SplosnaNapaka('Akontaciju veè obuhvaèa raèun. Promjena nije dozvoljena !')
      else
        SplosnaNapaka('Akontacija je obraèunana. Spreminjanje ni možno !');

      if Prevedi_prm then
        Tekst := 'Potvrdi izpis raèuna'
      else
        Tekst := 'Potrdi ponovni izpis raèuna';

      if MessageDlg(PrevedenTekst(Tekst),mtConfirmation, [mbYes, mbNo], 0) = mrYes then
        IzisiRacun;
    end
    else
      frmPlacilaRez.VpogledPlacila;

    Exit;
  end;

  frmPlacilaRez.SpreminjanjePlacila;
  with dmPlacilaRez do begin
    sqlPlacila.Close;
    sqlPlacila.Open;
  end;
  PoazurirajGumbePlacil;
end;

function StatusRacunaOK(Rac : LongInt) : boolean;
begin
  Result := false;
  try
    dmSQL.Query('SELECT STATUS FROM RACUNI '+
                 'WHERE RACUN_ID = '+IntToStr(Rac),'dbRecepc');
    if not dmSQL.Prazno then
      Result := dmSQL.SQL.FieldByName('STATUS').AsInteger = 1;
  except
  end;
end;

procedure TdlgRezervacije.btnBrisanjePlacilaClick(Sender: TObject);
var
  OK : boolean;
  TipKartice: String;
  Tekst : string;

  function BrisanjeAvansaDovoljeno : boolean;
  begin
    Result := true;
    if (dmPlacilaRez.sqlPlacila['TIP_PLACILO_ID'] = AvansDZ_prm) OR
       (dmPlacilaRez.sqlPlacila['TIP_PLACILO_ID'] = AvansDB_prm) then
      Result := true

    else if (dmPlacilaRez.sqlPlacila['TIP_PLACILO_ID'] = AvansWEB_prm) then
      Result := dmPlacilaRez.sqlPlacila['RCP_PLACILO_ID'] = null

    else if (dmPlacilaRez.sqlPlacila['TIP_PLACILO_ID'] = AvansREC_prm) OR
            (dmPlacilaRez.sqlPlacila['TIP_PLACILO_ID'] = AvansREC_DZ_prm) then
      Result := dmPlacilaRez.sqlPlacilaPREJEMEK.AsInteger = 1;

    if Result and (dmPlacilaRez.sqlPlacilaRACUN_AVANSI_ID.AsInteger<>0) then begin
      try
        dmSQL.Query('SELECT * FROM RACUN_AVANSIGL GL '+
                   ' WHERE GL.TIP_PLACILO_ID = '+IntToStr(AvansDNZ_prm) +
                     ' AND EXISTS '+
                     ' ( '+
                     '   SELECT NULL '+
                     '   FROM B2B_NAV_LOG_view L '+
                     '   WHERE L.NAPAKE IS NULL '+
                     '     AND L.DOCUMENT_NO = ''A''||GL.RACUN_AVANSI_ID||''R''||CASE WHEN COALESCE(GL.RACUN_ID,0) = 0 THEN TO_CHAR(GL.REZERVACIJA_ID) ELSE GL.RACUN_ID||''Z''||GL.RACUN_ZAP END||''T''' +
                     ' ) '+
                     ' AND GL.RACUN_AVANSI_ID = '+IntToStr(dmPlacilaRez.sqlPlacilaRACUN_AVANSI_ID.AsInteger),'dbRecepc');
        Result := dmSQL.Prazno;
      except
      end;
    end;


//    else if (dmPlacilaRez.sqlPlacila['TIP_PLACILO_ID'] = AvansDNZ_prm) then begin
//
////      dmSQL.Query('SELECT * FROM RACUN_AVANSIGL GL '+
////                 ' WHERE GL.TIP_PLACILO_ID = '+IntToStr(AvansDNZ_prm) +
////                   ' AND EXISTS '+
////                   ' ( '+
////                   '   SELECT NULL '+
////                   '   FROM B2B_NAV_LOG L '+
////                   '   WHERE L.NAPAKE IS NULL '+
////                   '     AND L.DOCUMENT_NO = ''A''||GL.RACUN_AVANSI_ID||''R''||CASE WHEN COALESCE(GL.RACUN_ID,0) = 0 THEN TO_CHAR(GL.REZERVACIJA_ID) ELSE GL.RACUN_ID||''Z''||GL.RACUN_ZAP END||''T''' +
////                   ' ) '+
////                   ' AND GL.RACUN_AVANSI_ID = '+IntToStr(dmPlacilaRez.sqlPlacilaRACUN_AVANSI_ID.AsInteger),'dbRecepc');
//      try
//        dmSQL.Query('SELECT * FROM RACUN_AVANSIGL GL '+
//                   ' WHERE GL.TIP_PLACILO_ID = '+IntToStr(AvansDNZ_prm) +
//                     ' AND EXISTS '+
//                     ' ( '+
//                     '   SELECT NULL '+
//                     '   FROM B2B_NAV_LOG_view L '+
//                     '   WHERE L.NAPAKE IS NULL '+
//                     '     AND L.DOCUMENT_NO = ''A''||GL.RACUN_AVANSI_ID||''R''||CASE WHEN COALESCE(GL.RACUN_ID,0) = 0 THEN TO_CHAR(GL.REZERVACIJA_ID) ELSE GL.RACUN_ID||''Z''||GL.RACUN_ZAP END||''T''' +
//                     ' ) '+
//                     ' AND GL.RACUN_AVANSI_ID = '+IntToStr(dmPlacilaRez.sqlPlacilaRACUN_AVANSI_ID.AsInteger),'dbRecepc');
//        Result := dmSQL.Prazno;
//      except
//      end;
//    end;
  end;

begin
  if (not btnBrisanjePlacila.Enabled) or (not pnl_plac_gumbi.Enabled) then
    Exit;

  if (Racun_avansi_prm AND
          (dmPlacilaRez.sqlPlacilaRACUN_ID.AsInteger = 0) AND
          (dmPlacilaRez.sqlPlacila['RCP_PLACILO_ID'] = null) AND
          BrisanjeAvansaDovoljeno
      ) OR

     ((not Racun_avansi_prm) AND AvansJeRacun_prm AND
          StatusRacunaOK(dmPlacilaRez.sqlPlacilaRACUN_ID.AsInteger) AND
          ( (dmPlacilaRez.sqlPlacilaSTATUS.AsInteger = 0) OR
            (dmPlacilaRez.sqlPlacilaSTATUS.AsInteger = 1)
          )
     ) OR

     ((not Racun_avansi_prm) AND (not AvansJeRacun_prm) AND
          (dmPlacilaRez.sqlPlacilaRACUN_ID.AsInteger = 0) AND
          (dmPlacilaRez.sqlPlacila['LIKVIDATOR'] = null) AND
          (dmPlacilaRez.sqlPlacila['RCP_PLACILO_ID'] = null) AND
          ( (dmPlacilaRez.sqlPlacilaSTATUS.AsInteger = 0) OR
            (Glob_PlacilaRezerv_delete) OR
            ((dmPlacilaRez.sqlPlacilaSTATUS.AsInteger = 1) AND
             (dmPlacilaRez.sqlPlacilaDATUM_UPDATE.AsDateTime > Date))
          )
     ) then begin

    if AvansJeRacun_prm AND (dmPlacilaRez.sqlPlacilaRACUN_ID.AsInteger <> 0) then begin
      if Prevedi_prm then
        Tekst := 'Potvrdi storno uplate'
      else
        Tekst := 'Storniranje tekoèega plaèila ?';

      if MessageDlg(PrevedenTekst(Tekst),mtConfirmation, [mbYes, mbNo], 0) = mrYes then begin
        if dmPlacilaRez.StornoPlacila then begin
          IzisiRacun;
          with dmPlacilaRez do begin
            sqlPlacila.Close;
            sqlPlacila.Open;
          end;
        end;
      end;
    end
    else begin

      if (Recepcija_prm='CATEZ') then begin
        if ((dmPlacilaRez.sqlPlacila['TIP_PLACILO_ID'] = AvansDZ_prm) OR
            (dmPlacilaRez.sqlPlacila['TIP_PLACILO_ID'] = AvansDB_prm) OR
            (dmPlacilaRez.sqlPlacila['TIP_PLACILO_ID'] = AvansDNZ_prm)) AND (not Privilegij_XX_OK) then begin
          SplosnaNapaka('Brisanje ni dovoljeno !');
          Exit;
        end;
      end;


      OK := true;
      if (Obdelaj_EMA_prm OR Obdelaj_ICE_prm OR Obdelaj_SixPay_prm) AND (dmPlacilaRez.sqlPlacilaSTEVILKA_RACUNA_EMA.AsInteger<>0) then begin
        if Prevedi_prm then
          Tekst := 'Potvrdi stornaciju KARTIÈNE UPLATA'
        else
          Tekst := 'Potrdi storniranje KARTIÈNEGA PLAÈILA';
        OK := Application.MessageBox(PChar(PrevedenTekst(Tekst)), PChar(PrevedenTekst('Storno')),
                                     MB_ICONINFORMATION+MB_YESNO) = IDYES;

        if OK then begin
          dlgRezervacije.Enabled := false;

          if Obdelaj_SixPay_prm then
            OK := ObdelajStorno_SixPay(dmPlacilaRez.sqlPlacilaREZERVACIJA_ID.AsInteger,
                                       dmPlacilaRez.sqlPlacilaSTEVILKA_RACUNA_EMA.AsInteger,
                                       dmPlacilaRez.sqlPlacilaDEVIZNI_ZNESEK.AsFloat, VodilnaValuta_prm,
                                       dmPlacilaRez.sqlPlacilaOSEBA_ID.AsInteger)


          else if Obdelaj_ICE_prm then
            OK := ObdelajStorno_ICE(IniDat_ICE_prm, IntToStr(dmPlacilaRez.sqlPlacilaOBRAT_ID.AsInteger)+' REZ:'+IntToStr(dmPlacilaRez.sqlPlacilaREZERVACIJA_ID.AsInteger),
                                    dmPlacilaRez.sqlPlacilaSTEVILKA_RACUNA_EMA.AsString,
                                    dmPlacilaRez.sqlPlacilaREZERVACIJA_ID.AsInteger,
                                    dmPlacilaRez.sqlPlacilaDEVIZNI_ZNESEK.AsFloat, VodilnaValuta_prm,
                                    St_POS_prm, dmPlacilaRez.sqlPlacilaOSEBA_ID.AsInteger);

          {else if Obdelaj_EMA_prm then
            OK := ObdelajStorno_EMA(tblRacuni_placSTEVILKA_RACUNA_EMA.AsInteger,
                                    tblRacuni_placPOZICIJA.AsInteger,
                                    tblRacuni_placOSEBA_ID.AsInteger,
                                    tblRacuni_placZNESEK.AsFloat);}

          dlgRezervacije.Enabled := true;

          if OK then
            dmKronologija.VpisiKronologijo(TekociObrat,AppGlob.Uporabnik,Now,
                             'STORNIRANJE KARTIÈNEGA PLAÈILA - REZ:'+
                             IntToStr(dmPlacilaRez.sqlPlacilaREZERVACIJA_ID.AsInteger)+
                             ' - ' + dmGlaveRezervacij.tblGlaveRezervacijNAZIV_OSEBA.AsString+
                             ' - ' + dmPlacilaRez.sqlPlacilaNaziv_placila.Value+' '+
                             FormatFloat('###,###,##0.00',dmPlacilaRez.sqlPlacilaDEVIZNI_ZNESEK.AsFloat));
        end;
      end;

      if OK then begin
        if Prevedi_prm then
          Tekst := 'Potvrdi brisanje uplate'
        else
          Tekst := 'Brišem tekoèe plaèilo ?';
        SplosnoBrisanje(dmPlacilaRez.sqlPlacila,Tekst);
      end;
    end;
    PoazurirajGumbePlacil;
  end
  else begin
    if Prevedi_prm then
      SplosnaNapaka('Akontaciju veè obuhvaèa raèun. Brisanje nije dozvoljeno !')
    else
      SplosnaNapaka('Akontacija je obraèunana. Brisanje ni možno !');
  end;
end;

procedure TdlgRezervacije.grdPlacilaCellClick(Column: TColumn);
begin
  PoazurirajGumbePlacil;
end;

procedure TdlgRezervacije.grdPlacilaDblClick(Sender: TObject);
begin
  with dmPlacilaRez do
    if sqlPlacila.EOF and sqlPlacila.BOF then
      btnDodajanjePlacilaClick(Sender)
    else
      btnSpreminjanjePlacilaClick(Sender);
end;

procedure TdlgRezervacije.grdPlacilaKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
  VK_ESCAPE:
    begin
      ModalResult := mrCancel;
      Key := 0;
    end;
  VK_INSERT:
    begin
      btnDodajanjePlacilaClick(Sender);
      Key := 0;
    end;
  VK_DELETE:
    begin
      btnBrisanjePlacilaClick(Sender);
      Key := 0;
    end;
  VK_RETURN:
    begin
      btnSpreminjanjePlacilaClick(Sender);
      Key := 0;
    end;
  end;
end;

procedure TdlgRezervacije.edPartnerKeyDown(Sender: TObject; var Key: Word;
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

                Partner := dmGlaveRezervacij.tblGlaveRezervacijPARTNER_ID.AsInteger;
                if Partner = 0 then
                  OK := Glob_Partner_insert AND frmDodajPartner.VstaviPartnerja(dmGlaveRezervacij.tblGlaveRezervacijOBRAT_ID.AsInteger,AppGlob.Uporabnik,Partner)
                else
                  OK := Glob_Partner_update AND frmDodajPartner.VsebinaVstaviPartnerja(dmGlaveRezervacij.tblGlaveRezervacijOBRAT_ID.AsInteger,AppGlob.Uporabnik,Partner);

                if OK then begin
                  if dmGlaveRezervacij.tblGlaveRezervacij.State=dsBrowse then
                    dmGlaveRezervacij.tblGlaveRezervacij.Edit;
                  dmGlaveRezervacij.tblGlaveRezervacij['PARTNER_ID'] := Partner;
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
          dmGlaveRezervacij.tblGlaveRezervacij['PARTNER_ID'] := Partner;
          edNazivPartnerja.Text := NazivPartnerja(Partner);
        end;
      finally
        FrmPartnerSQL.Free;
        FrmPartnerSQL:=Nil;
      end;

      Key := 0;
    end;
end;

procedure TdlgRezervacije.edPostaIDKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F2 then
    begin
      btnPostaClick(Self);
      Key := 0;
    end;
end;

procedure TdlgRezervacije.edPogodbaKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F2 then
    begin
      btnPogodbaClick(Self);
      Key := 0;
    end;
end;

procedure TdlgRezervacije.btnStornoClick(Sender: TObject);
var
  Tekst : string;
  R_id_prehod : Integer;
begin
  if not btnStorno.Enabled then Exit;

  if Prevedi_prm then
    Tekst := 'Storniram odabranu odredbu ?'
  else
    Tekst := 'Storniram izbrano doloèilo ?';

  if MessageDlg(PrevedenTekst(Tekst),mtConfirmation, [mbYes, mbNo], 0) <> mrYes then Exit;

  dmDolocila.StorniranjeDolocila(R_id_prehod);


  PodajSkupajDol_Sob_Oseb;
  PoazurirajGumbeGrida;

  with dmPlacilaRez do
    if Recepcija_prm='HIT' then begin
      sqlPlacila.Close;
      sqlPlacila.Open;
      PoazurirajGumbePlacil;
    end;

  with dmDolocila do
    if tblDolocila.EOF and tblDolocila.BOF then begin
      Stornirano := true;
      dlgRezervacije.Close;
    end;

  if R_id_prehod<>0 then begin
    with dmGlaveRezervacij,dmDolocila do begin

      AktivnaRezerv := R_id_prehod;
      tblGlaveRezervacij.Close;
      tblGlaveRezervacij.Open;

      if tblGlaveRezervacijREZERVACIJA_ID.AsInteger=R_id_prehod then begin

        tblGlaveRezervacij.Edit;
        Caption := PrevedenTekst('Spreminjanje rezervacije (')+
                   IntToStr(tblGlaveRezervacijREZERVACIJA_ID.AsInteger)+')';

//        dmDolocila.TekociPrikaz := Null;
//        dmDolocila.TekociPrikaz := dmGlaveRezervacij.tblGlaveRezervacij['REZERVACIJA_ID'];

        dlgRezervacije.FormShow(Self);
      end;
    end;
  end;
end;

procedure TdlgRezervacije.dsDolocilaDataChange(Sender: TObject; Field: TField);
begin
  PoazurirajGumbeGrida;

  if dlgRezervacije.Active and
     (not (dmDolocila.tblDolocila.EOF and dmDolocila.tblDolocila.BOF)) then
    LoadOpombe;
end;

procedure TdlgRezervacije.FormActivate(Sender: TObject);
begin
  Screen.Cursor := crDefault;
//  cpSplosno.collapsed:=False;
//  cpDolocila.collapsed:=False;
//  cpKontaktniPodatki.collapsed:=False;
end;

procedure TdlgRezervacije.btnWordClick(Sender: TObject);
begin
    if grdDolocila.CanFocus then
       grdDolocila.setfocus;

  E_mail := false;

  if Trim(dmGlaveRezervacij.tblGlaveRezervacijNAZIV_OSEBA.AsString) = '' then begin
    if Prevedi_prm then
      SplosnaNapaka('Naziv gosta u rezervaciji nije upisan !')
    else
      SplosnaNapaka('Naziv gosta v rezervaciji ni podan !');
    Exit;
  end;

  if dmGlaveRezervacij.tblGlaveRezervacijDRZAVA_ID.AsInteger = 0 then begin
    if Prevedi_prm then
      SplosnaNapaka('Država u rezervaciji nije upisana !')
    else
      SplosnaNapaka('Država v rezervaciji ni podana !');
    Exit;
  end;

  if (Recepcija_prm='CATEZ') OR Poloznica_prm OR PotrdiDolocilo_prm OR PonudbaVzorec_prm OR PotrdiloVzorec_prm then begin
    with Sender as TBitBtn do
      popWord.Popup(dlgRezervacije.Left+btnWord.Left+10, dlgRezervacije.Top+cpDolocila.Top+grdDolocila.Top+55);
//      popWord.Popup(dlgRezervacije.Left+Left+3,dlgRezervacije.Top+pnlDolocilaMainPanel.Top{pnlDolocila.Top}+Top+Height+28);
  end
  else
    dmDolocila.IzpisVWord(1,0, false,E_mail);
end;

procedure TdlgRezervacije.btnMailClick(Sender: TObject);
begin
    if grdDolocila.CanFocus then
       grdDolocila.setfocus;
  E_mail := true;

  if Trim(dmGlaveRezervacij.tblGlaveRezervacijNAZIV_OSEBA.AsString) = '' then begin
    if Prevedi_prm then
      SplosnaNapaka('Naziv gosta u rezervaciji nije upisan !')
    else
      SplosnaNapaka('Naziv gosta v rezervaciji ni podan !');
    Exit;
  end;

  if dmGlaveRezervacij.tblGlaveRezervacijDRZAVA_ID.AsInteger = 0 then begin
    if Prevedi_prm then
      SplosnaNapaka('Država u rezervaciji nije upisana !')
    else
      SplosnaNapaka('Država v rezervaciji ni podana !');
    Exit;
  end;

  if (Recepcija_prm='CATEZ') OR Poloznica_prm OR PotrdiDolocilo_prm OR PonudbaVzorec_prm OR PotrdiloVzorec_prm then begin
    with Sender as TBitBtn do
      popWord.Popup(dlgRezervacije.Left+btnMail.Left+10, dlgRezervacije.Top+cpDolocila.Top+grdDolocila.Top+55);
  end
  else
    dmDolocila.IzpisVWord(1,0, false,E_mail);
end;

procedure TdlgRezervacije.miObvestiloClick(Sender: TObject);
begin
  dmDolocila.IzpisVWord(1,0, false,E_mail);
end;

procedure TdlgRezervacije.Obvestilorezervacija1Click(Sender: TObject);
begin
  dmDolocila.IzpisVWord(1,0, false,E_mail);
end;

procedure TdlgRezervacije.Obvestilodoloilo1Click(Sender: TObject);
begin
  if dmDolocila.tblDolocilaSTATUS.AsString <> 'S' then
    dmDolocila.IzpisVWord(1,1, false,E_mail);
end;

procedure TdlgRezervacije.Obvestilooplailu1Click(Sender: TObject);
begin
  dmDolocila.IzpisVWord(6,0, false,true);
end;

procedure TdlgRezervacije.Obvestilovsadoloilo1Click(Sender: TObject);
begin
  dmDolocila.IzpisVWord(1,2, false,E_mail);
end;

procedure TdlgRezervacije.Ponudba1Click(Sender: TObject);
begin
  dmDolocila.IzpisVWord(4,0, false,E_mail);
end;

procedure TdlgRezervacije.Storno1Click(Sender: TObject);
begin
  dmDolocila.IzpisVWord(5,0, false,E_mail);
end;

procedure TdlgRezervacije.Opozorilo1Click(Sender: TObject);
begin
  dmDolocila.IzpisVWord(2,0, false,E_mail);
end;

procedure TdlgRezervacije.Potrdilo1Click(Sender: TObject);
begin
  dmDolocila.IzpisVWord(3,0, false,E_mail);
end;

procedure TdlgRezervacije.Polonica1Click(Sender: TObject);
begin
  dmDolocila.IzpisPoloznice(1, false);
end;

procedure TdlgRezervacije.Polonicaakajoi1Click(Sender: TObject);
begin
  dmDolocila.IzpisPoloznice(2, false);
end;

procedure TdlgRezervacije.btnPartnerClick(Sender: TObject);
var
  jezik,valuta : Integer;
  Sif : LongInt;
  Naz : string;
//  Partner : Integer;
begin
  if ListaPartnerjev(Sif,Naz) then
    with dmGlaveRezervacij do begin
      if tblGlaveRezervacij.State=dsBrowse then
        tblGlaveRezervacij.Edit;
      tblGlaveRezervacijPARTNER_ID.AsInteger := Sif;
      edNazivPartnerja.Text := Naz;

      edNazivDrzava.Text := NazivDrzave(dmGlaveRezervacij.tblGlaveRezervacijDRZAVA_ID.AsInteger,jezik,valuta);
      if edPogodba.Enabled and edPogodba.Visible then Begin
        if edPogodba.CanFocus then
           edPogodba.setfocus;
      End
      else Begin
        if edOseba.CanFocus then
           edOseba.setfocus;
      End;
    end;
end;

function JeRezPrazna(Rez : integer) : boolean;
begin
  dmSQL.Query('SELECT COUNT(DOLOCILO_ID) as Dol ' +
                'FROM REZERV_DOLOCILA '+
               'WHERE REZERVACIJA_ID = '+IntToStr(Rez),'dbRecepc');
  Result := dmSQL.Prazno OR (dmSQL.SQL.FieldByName('Dol').AsInteger=0);
end;

procedure TdlgRezervacije.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
var
  Tekst, stat: string;
begin
  if Stornirano then begin
    Stornirano := false;
    CanClose := True;
    PostaviPanele(true);
    ModalResult := mrOk;
    Exit;
  end
  else if (ModalResult=mrCancel) AND (btnCancel.Enabled) AND dmGlaveRezervacij.JeIzPonudbe then begin
    if MessageDlg(PrevedenTekst('Po potrditvi prekinitvi vpisa rezervacija ne bo zapisana!'+#13#13+'            Potrdi prekinitev vpisa  '),mtConfirmation, [mbYes, mbNo], 0) = mrYes then begin
      dmRezervDokumenti.BrisiDokumentacijoRezervacije(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger, dmGlaveRezervacij.tblGlaveRezervacijOBRAT_ID.AsInteger);
      dmGlaveRezervacij.tblGlaveRezervacij.Delete;
      CanClose := true;
      PostaviPanele(true);
      Exit;
    end
    else begin
      CanClose := false;
      Exit;
    end;
  end
  else if (ModalResult=mrCancel) AND (not btnCancel.Enabled) then begin
    CanClose := false;
    Exit;
  end
  else if (ModalResult=mrCancel) AND (btnCancel.Enabled) AND (dmRezervDokumenti.sqlRezPoslano.RecordCount > 0) then
  begin // Dogajalo se je da se je rezervacija pobrisala a imela poslane dokument - s tem to prepreèimo
    CanClose := false;
    Exit;
  end;

  CanClose := True;
  PostaviPanele(true);

  if Prevedi_prm then
    Tekst := 'Lista odredba je prazna ! Ako nastavite, rezervacija èe biti pobrisana !'+#13+'Nastavi ?'
  else
    Tekst := 'Seznam doloèil je prazen ! Èe boste nadaljevali, bo rezervacija pobrisana !'+#13+'Nadaljujem ?';


  with dmDolocila do
    if tblDolocila.EOF and tblDolocila.BOF then begin
      if (ModalResult=mrCancel) and (dmGlaveRezervacij.tblGlaveRezervacij.State=dsInsert) then
        Exit
      else if JeRezPrazna(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger) AND
             (MessageDlg(PrevedenTekst(Tekst),mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      begin
//        if dmGlaveRezervacij.tblGlaveRezervacij.State<>dsInsert then
        dmKronologija.VpisiKronologijo(dmGlaveRezervacij.tblGlaveRezervacijOBRAT_ID.AsInteger,AppGlob.Uporabnik,Now,
                         'PREKINITEV VPISA REZERVACIJE - REZ:'+
                         IntToStr(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger)+
                         ' - '     + dmGlaveRezervacij.tblGlaveRezervacijNAZIV_OSEBA.AsString);
        dmRezervDokumenti.BrisiDokumentacijoRezervacije(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger, dmGlaveRezervacij.tblGlaveRezervacijOBRAT_ID.AsInteger);
        dmGlaveRezervacij.tblGlaveRezervacij.Delete;
//        else
//          dmGlaveRezervacij.tblGlaveRezervacij.Cancel;
        ModalResult := mrCancel;
      end
      else begin
        CanClose := False;

        dmDolocila.RefreshDolocilo;

      end;
    end
    else if (ModalResult=mrOk) AND (dmGlaveRezervacij.tblGlaveRezervacij.State in [dsInsert,dsEdit]) then
    begin
      dmGlaveRezervacij.tblGlaveRezervacij.Post;
      CanClose := dmGlaveRezervacij.tblGlaveRezervacij.State=dsBrowse;
    end
    else if (dmGlaveRezervacij.tblGlaveRezervacij.State=dsInactive) then begin
      ShowMessage('Napaka zapisa rezervacije!');
      CanClose := true;
    end;


end;

procedure TdlgRezervacije.btnGostClick(Sender: TObject);
var
  dmSQL1:TdmSql;
  Gost, Pop_proc : double;
  jezik,valuta : Integer;
  Naziv,naslov,kraj,rojen,opomba:string;
  drz_id, Pop_id:integer;
  spo:string;
begin
  if edOseba.CanFocus then
     edOseba.setfocus;
  with dmGlaveRezervacij,dmGostiIzbira {,dmGosti,frmGosti} do
    begin
      if ListaVsehGostov(Gost,Naziv,naslov,kraj,rojen,opomba,drz_id,spo) then begin
        if tblGlaveRezervacij.State=dsBrowse then
          tblGlaveRezervacij.Edit;

        try
          dmSQL1:=TdmSql.Create(self);
          dmsql1.query('SELECT NAZIV, NAS_ULICA, NAS_POSTA, NAS_KRAJ, TEL, TEL_GSM, FAX, EMAIL, DRZAVA_ID, SPOL, POPUST_ID, ODSTOTEK, PARTNER_ID, SPOROCILA, SPOROCILA_PREK '+
                      'FROM GOST WHERE GOST_ID='+FloatToStr(Gost),'dbRecepc');
          if not dmsql1.Prazno then begin
              {if (Recepcija_prm='DELFIN') and (dmsql1.sql.fieldbyname('PARTNER_ID').AsInteger<>0) and (tblGlaveRezervacijPARTNER_ID.AsInteger=0) then begin
                tblGlaveRezervacij['PARTNER_ID'] := dmsql1.sql.fieldbyname('PARTNER_ID').AsInteger;
                edNazivPartnerja.Text := NazivPartnerja(tblGlaveRezervacijPARTNER_ID.AsInteger);
              end;}
            tblGlaveRezervacij['NAZIV_OSEBA'] := dmsql1.sql.fieldbyname('NAZIV').AsString;
            tblGlaveRezervacij['SPOL'] := dmsql1.sql.fieldbyname('SPOL').AsString;
            tblGlaveRezervacij['DRZAVA_ID'] := dmsql1.sql.fieldbyname('DRZAVA_ID').AsInteger;
            Pop_id   := dmsql1.sql.fieldbyname('POPUST_ID').AsInteger;
            Pop_proc := dmsql1.sql.fieldbyname('ODSTOTEK').AsFloat;
          //  if not FIzPogodbe then begin
              tblGlaveRezervacij['NAS_ULICA'] := dmsql1.sql.fieldbyname('NAS_ULICA').AsString;
              tblGlaveRezervacij['POSTA_ID'] := dmsql1.sql.fieldbyname('NAS_POSTA').AsString;
              tblGlaveRezervacij['NAS_POSTA'] := dmsql1.sql.fieldbyname('NAS_KRAJ').AsString;
              tblGlaveRezervacij['TEL'] := dmsql1.sql.fieldbyname('TEL').AsString;
              tblGlaveRezervacij['TEL_GSM'] := dmsql1.sql.fieldbyname('TEL_GSM').AsString;
              tblGlaveRezervacij['FAX'] := dmsql1.sql.fieldbyname('FAX').AsString;
              tblGlaveRezervacij['EMAIL'] := dmsql1.sql.fieldbyname('EMAIL').AsString;
              tblGlaveRezervacij['SPOROCILA'] := dmsql1.sql.fieldbyname('SPOROCILA').AsString;
              tblGlaveRezervacij['SPOROCILA_PREK'] := dmsql1.sql.fieldbyname('SPOROCILA_PREK').AsString;
          //  end;

          SifraGosta := Gost;
          dmKronologija.gdpr_gost(AppGlob.Uporabnik, SifraGosta, 1, 'HIS', c_gdrp_gost_vpogled);
          PrepisiGostPopust(SifraGosta, Pop_id, Pop_proc);
          edNazivDrzava.Text := NazivDrzave(dmGlaveRezervacij.tblGlaveRezervacijDRZAVA_ID.AsInteger,jezik,valuta);
          PrikaziCRM_HOTEL;
        end;

        finally
          dmSQL1.Free;
          dmSQL1:=Nil;
        end;

      end;
    end;
end;

{function TdlgRezervacije.GostIzSifranta : boolean;
begin
  with dmGlaveRezervacij do begin
    Result := SifraGosta <> 0;

    if not Result then begin
      try
        dmSQL.Query(KonvertSQL.Prevedi_SQL(
                    'SELECT GOST_ID,NAZIV_OSEBA  ' +
                      'FROM REZERV_DOLOCILA '+
                     'WHERE nvl(STATUS,'''+' '+''')<>'''+'S''' +
                      ' and REZERVACIJA_ID = '+IntToStr(tblGlaveRezervacijREZERVACIJA_ID.AsInteger)),'dbRecepc');
        if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('GOST_ID').AsInteger<>0) AND
                                  (Trim(dmSQL.SQL.FieldByName('NAZIV_OSEBA').AsString)=Trim(tblGlaveRezervacijNAZIV_OSEBA.AsString)) then begin

          Result := true;
          SifraGosta := dmSQL.SQL.FieldByName('GOST_ID').AsInteger;
        end;
      except
      end;
    end;
  end;
end;}

procedure TdlgRezervacije.edOsebaKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  jezik,valuta : Integer;
begin
  if Key = VK_F2 then
    begin
      grdSubGost.Visible := false;
        if edOseba.CanFocus then
           edOseba.setfocus;
      btnGostClick(Self);
      Key := 0;
    end
  else if Key = VK_F4 then
    begin
      grdSubGost.Visible := false;
      with dmGlaveRezervacij do
        if GostIzSifranta then begin
          dmGosti.aktivengost:=dmGlaveRezervacij.SifraGosta;
          dmGosti.tblgosti.Close;
          dmGosti.tblgosti.Open;
          dlgGosti.IzPrijave := false;
          if dlgGosti.spreminjanje then begin
            if tblGlaveRezervacij.State=dsBrowse then
              tblGlaveRezervacij.Edit;

            {if (Recepcija_prm='DELFIN') and (dmGosti.tblGostiPARTNER_ID.AsInteger<>0) and (tblGlaveRezervacijPARTNER_ID.AsInteger=0) then begin
              tblGlaveRezervacij['PARTNER_ID'] := dmGosti.tblGostiPARTNER_ID.AsInteger;
              edNazivPartnerja.Text := NazivPartnerja(tblGlaveRezervacijPARTNER_ID.AsInteger);
            end;}

            tblGlaveRezervacij['NAZIV_OSEBA'] := dmGosti.tblGostiNAZIV.AsString;
          //  if not FIzPogodbe then begin
              tblGlaveRezervacij['NAS_ULICA'] := dmGosti.tblGostiNAS_ULICA.AsString;
              tblGlaveRezervacij['POSTA_ID'] := dmGosti.tblGostiNAS_POSTA.AsString;
              tblGlaveRezervacij['NAS_POSTA'] := dmGosti.tblGostiNAS_KRAJ.AsString;
              tblGlaveRezervacij['TEL'] := dmGosti.tblGostiTEL.AsString;
              tblGlaveRezervacij['TEL_GSM'] := dmGosti.tblGostiTEL_GSM.AsString;
              tblGlaveRezervacij['FAX'] := dmGosti.tblGostiFAX.AsString;
              tblGlaveRezervacij['EMAIL'] := dmGosti.tblGostiEMAIL.AsString;
              tblGlaveRezervacij['SPOROCILA'] := dmGosti.tblGostiSPOROCILA.AsString;
              tblGlaveRezervacij['SPOROCILA_PREK'] := dmGosti.tblGostiSPOROCILA_PREK.AsString;
         //   end;
            tblGlaveRezervacij['SPOL'] := dmGosti.tblGostiSPOL.AsString;
            tblGlaveRezervacij['DRZAVA_ID'] := dmGosti.tblGostiDRZAVA_ID.AsInteger;
            edNazivDrzava.Text := NazivDrzave(dmGlaveRezervacij.tblGlaveRezervacijDRZAVA_ID.AsInteger,jezik,valuta);
            SifraGosta := dmGosti.tblGostiGOST_ID.Value;
            PrepisiGostPopust(SifraGosta, dmGosti.tblGostiPOPUST_ID.AsInteger, dmGosti.tblGostiODSTOTEK.AsFloat);
            PrikaziCRM_HOTEL;
          end;
        end
        else if not HIT_GOST_prm then begin
          { novi gost}
          ActiveControl := edNaslov;
          ActiveControl := edOseba;

          if tblGlaveRezervacij.State=dsInsert then begin
            dlgGosti.PriimekInImeGosta:=Trim(tblGlaveRezervacijNAZIV_OSEBA.AsString);
            dmGosti.RazbijPiimekImeGosta(dlgGosti.PriimekInImeGosta, dlgGosti.PriimekGosta, dlgGosti.ImeGosta);
            {dlgGosti.PriimekGosta:=Trim(Edit1.text);
            dlgGosti.ImeGosta:=Trim(Edit2.text);}
            DrzavaId := tblGlaveRezervacijDRZAVA_ID.AsInteger;
            DatRojen:=0;
            IzbranaRez := 0;
            IzbraniNazivGosta := tblGlaveRezervacijNAZIV_OSEBA.AsString;
          end
          else begin
            dlgGosti.PriimekInImeGosta:=Trim(tblGlaveRezervacijNAZIV_OSEBA.AsString);
            dmGosti.RazbijPiimekImeGosta(dlgGosti.PriimekInImeGosta, dlgGosti.PriimekGosta, dlgGosti.ImeGosta);
            IzbranaRez := tblGlaveRezervacijREZERVACIJA_ID.AsInteger;
            IzbraniNazivGosta := tblGlaveRezervacijNAZIV_OSEBA.AsString;
          end;

          dlgGosti.IzPrijave := false;
          if dlgGosti.dodajanje then begin
            if tblGlaveRezervacij.State=dsBrowse then
              tblGlaveRezervacij.Edit;

            {if (Recepcija_prm='DELFIN') and (dmGosti.tblGostiPARTNER_ID.AsInteger<>0) and (tblGlaveRezervacijPARTNER_ID.AsInteger=0) then begin
              tblGlaveRezervacij['PARTNER_ID'] := dmGosti.tblGostiPARTNER_ID.AsInteger;
              edNazivPartnerja.Text := NazivPartnerja(tblGlaveRezervacijPARTNER_ID.AsInteger);
            end;}

            tblGlaveRezervacij['NAZIV_OSEBA'] := dmGosti.tblGostiNAZIV.AsString;
         //   if not FIzPogodbe then begin
              tblGlaveRezervacij['NAS_ULICA'] := dmGosti.tblGostiNAS_ULICA.AsString;
              tblGlaveRezervacij['POSTA_ID'] := dmGosti.tblGostiNAS_POSTA.AsString;
              tblGlaveRezervacij['NAS_POSTA'] := dmGosti.tblGostiNAS_KRAJ.AsString;
              tblGlaveRezervacij['TEL'] := dmGosti.tblGostiTEL.AsString;
              tblGlaveRezervacij['TEL_GSM'] := dmGosti.tblGostiTEL_GSM.AsString;
              tblGlaveRezervacij['FAX'] := dmGosti.tblGostiFAX.AsString;
              tblGlaveRezervacij['EMAIL'] := dmGosti.tblGostiEMAIL.AsString;
              tblGlaveRezervacij['SPOROCILA'] := dmGosti.tblGostiSPOROCILA.AsString;
              tblGlaveRezervacij['SPOROCILA_PREK'] := dmGosti.tblGostiSPOROCILA_PREK.AsString;
         //   end;
            tblGlaveRezervacij['SPOL'] := dmGosti.tblGostiSPOL.AsString;
            tblGlaveRezervacij['DRZAVA_ID'] := dmGosti.tblGostiDRZAVA_ID.AsInteger;
            edNazivDrzava.Text := NazivDrzave(dmGlaveRezervacij.tblGlaveRezervacijDRZAVA_ID.AsInteger,jezik,valuta);
            SifraGosta := dmGosti.tblGostiGOST_ID.Value;
            PrepisiGostPopust(SifraGosta, dmGosti.tblGostiPOPUST_ID.AsInteger, dmGosti.tblGostiODSTOTEK.AsFloat);
            PrikaziCRM_HOTEL;
          end;
        end;
      Key := 0;
    end
  else if Key = VK_F5 then
    begin
      grdSubGost.Visible := false;
      if dmGlaveRezervacij.GostIzSifranta then
        dmGostiIzbira.PrikazVsebineGosta(dmGlaveRezervacij.SifraGosta);
      Key := 0;
    end
  else if Key = VK_F7 then
    begin
      if (Recepcija_prm='HIT') AND (dmGlaveRezervacij.SifraGosta <> 0) then
        ListaCRM_HOTEL(1, dmGlaveRezervacij.SifraGosta);
      Key := 0;
    end

  else if (Key = VK_Down) AND (grdSubGost.Visible) then
    begin
        if grdSubGost.CanFocus then
           grdSubGost.setfocus;

    end;
end;

procedure TdlgRezervacije.edOsebaChange(Sender: TObject);

  procedure KontrolaObstojaGosta(Tekst : string);
  var
    Len : integer;
  begin
//    Len := Length(edOseba.Text);
    Len := Length(Tekst);

    if (Len>4) {and (copy(Tekst,Len-1,1) = ' ')} then begin
    //  MessageDlg('test',mtConfirmation, [mbYes, mbNo], 0);

      sqlSubGost.Close;
      sqlSubGost.paramByName('Naz').AsString:=Tekst + '%';
      sqlSubGost.Open;
      sqlSubGostCRM.Visible := SAVA_Tocka_prm or (Recepcija_prm = 'KRKA_ZDR');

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
    dmGlaveRezervacij.SifraGosta := 0;
    KontrolaObstojaGosta(edOseba.Text);
  end;
end;

procedure TdlgRezervacije.cbStatusZdravExit(Sender: TObject);
begin
  if dmGlaveRezervacij.tblGlaveRezervacijSTAT_ZDRAV.AsString = 'A' then begin
    edOpisZdrav.Visible := true;
        if edOpisZdrav.CanFocus then
           edOpisZdrav.setfocus;
  end
  else begin
    edOpisZdrav.Visible := false;
        if cbParticipac.CanFocus then
           cbParticipac.setfocus;
  end;
end;

procedure TdlgRezervacije.edDrzavaKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F2 then
    begin
      btnDrzavaClick(Self);
      Key := 0;
    end

end;

procedure TdlgRezervacije.edDrzavaExit(Sender: TObject);
var st,err,jezik,valuta:integer;
    Tekst : string;
begin
  if ModalResult<>mrCancel then begin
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

procedure TdlgRezervacije.btnDodajanjePopustClick(Sender: TObject);
begin
  if (not btnDodajanjePopust.Enabled) or (not pnlPop_gumbi.Enabled) then Exit;

  with frmPogPopust do begin
    sqlPopust.Insert;
    sqlPopust['POG_REZ_ID'] := dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger;
    sqlPopust['POZICIJA'] := NovaPozicija_pop_rez(sqlPopustPOG_REZ_ID.AsInteger);
    sqlPopust['ODSTOTEK'] := 0;
    sqlPopust['ZNESEK'] := 0;

    PopObrat := dmGlaveRezervacij.tblGlaveRezervacijOBRAT_ID.AsInteger;

    DodajanjePopusta;

//    sqlPopust.Close;
//    sqlPopust.Open;
  end;

  PoazurirajGumbePopust;
end;

procedure TdlgRezervacije.btnSpreminjanjePopustClick(Sender: TObject);
begin
  if (not btnSpreminjanjePopust.Enabled) or (not pnlPop_gumbi.Enabled) then Exit;

  with frmPogPopust do begin
    PopObrat := dmGlaveRezervacij.tblGlaveRezervacijOBRAT_ID.AsInteger;

    SpreminjanjePopusta;

//    sqlPopust.Close;
//    sqlPopust.Open;
  end;

  PoazurirajGumbePopust;
end;

procedure TdlgRezervacije.btnBrisanjePopustClick(Sender: TObject);
var
  Tekst : string;
begin
  if (not btnBrisanjePopust.Enabled) or (not pnlPop_gumbi.Enabled) then Exit;

  if Prevedi_prm then
    Tekst := 'Potvrdi brisanje popusta'
  else
    Tekst := 'Brišem tekoèi popust ?';

  SplosnoBrisanje(frmPogPopust.sqlPopust,Tekst);
//  frmPogPopust.sqlPopust.Close;
//  frmPogPopust.sqlPopust.Open;
  PoazurirajGumbePopust;
end;

procedure TdlgRezervacije.grdPopustDblClick(Sender: TObject);
begin
  with frmPogPopust do
    if sqlPopust.EOF and sqlPopust.BOF then
      btnDodajanjePopustClick(Sender)
    else
      btnSpreminjanjePopustClick(Sender);
end;

procedure TdlgRezervacije.grdPopustKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
  VK_ESCAPE:
    begin
      ModalResult := mrCancel;
      Key := 0;
    end;
  VK_INSERT:
    begin
      btnDodajanjePopustClick(Sender);
      Key := 0;
    end;
  VK_DELETE:
    begin
      btnBrisanjePopustClick(Sender);
      Key := 0;
    end;
  VK_RETURN:
    begin
      btnSpreminjanjePopustClick(Sender);
      Key := 0;
    end;
  end;

end;

procedure TdlgRezervacije.grdPosiljDokPoslano_tvDblClick(Sender: TObject);
begin
  btPosiljDokVsebina.Click;
end;

procedure TdlgRezervacije.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  frmPogPopust.sqlPopust.Close;
  dmPlacilaRez.sqlPlacila.Close;
  if pnlOpomba.Visible then
    pnlOpomba.Visible  := false;
  {if Auto_Agenc_prm then
    sqlDokument.Close;}
end;

procedure TdlgRezervacije.edOsebaExit(Sender: TObject);
begin
  TestGost := false;
  if ActiveControl <> grdSubGost then
    grdSubGost.Visible := false;

  if dmGlaveRezervacij.tblGlaveRezervacij.State=dsBrowse then
    dmGlaveRezervacij.tblGlaveRezervacij.Edit;
  dmGlaveRezervacij.tblGlaveRezervacijNAZIV_OSEBA.AsString := Trim(dmGlaveRezervacij.tblGlaveRezervacijNAZIV_OSEBA.AsString);
end;

procedure TdlgRezervacije.DatZdravnikKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
var
  Dat_Ura : TDateTime;
begin
  if Key = VK_F2 then
    begin
      Dat_Ura := dmGlaveRezervacij.tblGlaveRezervacijDAT_ZDRAVNIK.AsDateTime;
      if frmTerminiZdravnik.PodajTerminZdravnika(Dat_Ura) then begin
        if dmGlaveRezervacij.tblGlaveRezervacij.State=dsBrowse then
          dmGlaveRezervacij.tblGlaveRezervacij.Edit;
        dmGlaveRezervacij.tblGlaveRezervacijDAT_ZDRAVNIK.AsDateTime := Dat_Ura;
      end;
    end;
end;

{procedure TdlgRezervacije.btnPrenosClick(Sender: TObject);
var
  rezervacija : Integer;
  Naziv, Tekst : string;
begin
  if (not btnPrenos.Enabled) OR
     (not btnPrenos.Visible) then Exit;

  if ListaVsehRezervacij(dmGlaveRezervacij.tblGlaveRezervacijOBRAT_ID.AsInteger,rezervacija,Naziv) then begin

    if Prevedi_prm then
      Tekst := 'Lista odredba je prazna ! Ako nastavite, rezervacija èe biti pobrisana !'+#13+'Nastavi ?'
    else
      Tekst := 'Potrdi prenos akontacije '+#13+#13+
               'iz rezervacije št. '+
                IntToStr(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger)+' - '+
                dmGlaveRezervacij.tblGlaveRezervacijNAZIV_OSEBA.AsString +#13+#13+
               'v  rezervacijo št.'+IntToStr(rezervacija)+' - '+Naziv;

    if MessageDlg(Tekst,mtConfirmation, [mbYes, mbNo], 0) = mrYes then begin
      try
        dmSQL.Exec('update RACUNI_PLACILA set REZERVACIJA_ID='+IntToStr(rezervacija)+
                   ' where REZERVACIJA_ID='+IntToStr(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger)+
                     ' and RACUN_ID='+IntToStr(dmPlacilaRez.sqlPlacilaRACUN_ID.AsInteger)+
                     ' and RACUN_ZAP='+IntToStr(dmPlacilaRez.sqlPlacilaRACUN_ZAP.AsInteger)+
                     ' and POZICIJA='+IntToStr(dmPlacilaRez.sqlPlacilaPOZICIJA.AsInteger), 'dbRecepc');

        dmKronologija.VpisiKronologijo(dmGlaveRezervacij.tblGlaveRezervacijOBRAT_ID.AsInteger,AppGlob.Uporabnik,Now,
                         'PRENOS AKONTACIJE - REZ:'+
                         IntToStr(dmPlacilaRez.sqlPlacilaREZERVACIJA_ID.AsInteger)+
                         ' - '  +dmGlaveRezervacij.tblGlaveRezervacijNAZIV_OSEBA.AsString+' - ' +
                         dmPlacilaRez.sqlPlacilaNaziv_Placila.Value+' '+
                         FormatFloat('###,###,##0.00',dmPlacilaRez.sqlPlacilaDEVIZNI_ZNESEK.AsFloat) +
                         ' v - REZ:'+IntToStr(rezervacija));
      except
      end;

      with dmPlacilaRez do begin
        sqlPlacila.Close;
        sqlPlacila.Open;
      end;
      PoazurirajGumbePlacil;
    end;
  end;
end;}

procedure TdlgRezervacije.edProdajnikExit(Sender: TObject);
begin
  if ObvezenProdajnik_prm OR ObvezenProdajnikRez_prm OR (dmGlaveRezervacij.tblGlaveRezervacijNOSILEC_ID.AsInteger>0) then begin
    if ObvezenProdajnik_prm OR ObvezenProdajnikRez_prm OR PrikazInspektor_prm then
      edNazivProdajnik.Text := NazivOsebjaFunkcija(ID_Prodajnik_prm, dmGlaveRezervacij.tblGlaveRezervacijNOSILEC_ID.AsInteger)
    else
      edNazivProdajnik.Text := NazivOsebja(dmGlaveRezervacij.tblGlaveRezervacijNOSILEC_ID.AsInteger);
    if edNazivProdajnik.Text='' then
      if edProdajnik.CanFocus then
         edProdajnik.setfocus;
  end;
end;

procedure TdlgRezervacije.edProdajnikKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if Key = VK_F2 then
    begin
      btnProdajnikClick(Self);
      Key := 0;
    end
end;

procedure TdlgRezervacije.edSpolEnter(Sender: TObject);
begin
  Shape1.Pen.Color := clHighlight;
end;

procedure TdlgRezervacije.edSpolExit(Sender: TObject);
begin
  Shape1.Pen.Color := clActiveBorder;
end;

procedure TdlgRezervacije.edAgentExit(Sender: TObject);
begin
  edNazivAgent.Text := NazivOsebja(dmGlaveRezervacij.tblGlaveRezervacijAGENT_ID.AsInteger);
  if edNazivAgent.Text='' then
     if edAgent.CanFocus then
        edAgent.setfocus;
end;

procedure TdlgRezervacije.edAgentKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F2 then
    begin
      btnAgentClick(Self);
      Key := 0;
    end
end;

procedure TdlgRezervacije.btnProdajnikClick(Sender: TObject);
var
  Sif : LongInt;
  Naz : string;
begin
  if ListaOsebja(ID_Prodajnik_prm, Sif,Naz) then
    with dmGlaveRezervacij do begin
      if tblGlaveRezervacij.State=dsBrowse then
        tblGlaveRezervacij.Edit;
      tblGlaveRezervacijNOSILEC_ID.AsInteger := Sif;
      edNazivProdajnik.Text := Naz;
    end;
end;

procedure TdlgRezervacije.btnAgentClick(Sender: TObject);
var
  Sif : LongInt;
  Naz : string;
begin
  if ListaOsebja(ID_Agent_prm, Sif,Naz) then
    with dmGlaveRezervacij do begin
      if tblGlaveRezervacij.State=dsBrowse then
        tblGlaveRezervacij.Edit;
      tblGlaveRezervacijAGENT_ID.AsInteger := Sif;
      edNazivAgent.Text := Naz;
    end;
end;



procedure TdlgRezervacije.edOpcijaChange(Sender: TObject);
begin
  if (dmGlaveRezervacij.tblGlaveRezervacij.State in [dsInsert,dsEdit]) AND
     (edOpcija.Text = '  .  .    ') then
    dmGlaveRezervacij.tblGlaveRezervacij['DAT_OPCIJA'] := null;
end;

procedure TdlgRezervacije.edOpcijaExit(Sender: TObject);
begin
  if dmGlaveRezervacij.JeNapotnica then Exit;


  if (dmGlaveRezervacij.tblGlaveRezervacij.State in [dsInsert,dsEdit]) AND
     (dmGlaveRezervacij.tblGlaveRezervacij['DAT_OPCIJA'] <> null) then begin
    if (dmGlaveRezervacij.tblGlaveRezervacijDAT_OPCIJA.AsDateTime>Date+730) then begin
      if MessageDlg(PrevedenTekst('JE LETNICA PRAVILNA ???'), mtWarning, [mbYes, mbNo], 0) <> mrYes then
     if edOpcija.CanFocus then
        edOpcija.setfocus;
    end
    else if (dmGlaveRezervacij.tblGlaveRezervacijDAT_OPCIJA.AsDateTime<Date) then
      if MessageDlg(PrevedenTekst('Opcija je potekla! Spremeni?'), mtWarning, [mbYes, mbNo], 0) = mrYes then Begin
        if edOpcija.CanFocus then Begin
          edOpcija.setfocus;
//          ActiveControl:=edOpcija;
        End;
      End;

  end;

//    if (dmGlaveRezervacij.tblGlaveRezervacijDAT_OPCIJA.AsDateTime>Date+730) OR
//       (dmGlaveRezervacij.tblGlaveRezervacijDAT_OPCIJA.AsDateTime<=Date) then
//      if MessageDlg(PrevedenTekst('JE LETNICA PRAVILNA ???'), mtWarning, [mbYes, mbNo], 0) <> mrYes then
//        ActiveControl:=edOpcija;
end;

procedure TdlgRezervacije.edPlacilaPlacnikKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if Key = VK_F2 then
  begin
    btPlacilaPlacnikSelect.Click;
    Key := 0;
  end;
end;

procedure TdlgRezervacije.edPlacnikExit(Sender: TObject);
begin
  edNazivPlacnika.Clear;
  if dmGlaveRezervacij.PreveriPlacnika and
    (dmGlaveRezervacij.tblGlaveRezervacijNAR_PARTNER_ID.AsInteger>0) then begin

    if dmGlaveRezervacij.tblGlaveRezervacij.State=dsBrowse then
      dmGlaveRezervacij.tblGlaveRezervacij.Edit;
    edNazivPlacnika.Text := dmPartner.wstblPartnerNAZIV.AsString;

  end;
  if edoseba.CanFocus then
     edoseba.SetFocus;
end;

procedure TdlgRezervacije.edPlacnikKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  Partner : Integer;
  OK : boolean;
begin
  if Key = VK_F2 then
    begin
      btnPlacnikClick(Self);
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

                Partner := dmGlaveRezervacij.tblGlaveRezervacijNAR_PARTNER_ID.AsInteger;
                if Partner = 0 then
                  OK := Glob_Partner_insert AND frmDodajPartner.VstaviPartnerja(dmGlaveRezervacij.tblGlaveRezervacijOBRAT_ID.AsInteger,AppGlob.Uporabnik,Partner)
                else
                  OK := Glob_Partner_update AND frmDodajPartner.VsebinaVstaviPartnerja(dmGlaveRezervacij.tblGlaveRezervacijOBRAT_ID.AsInteger,AppGlob.Uporabnik,Partner);

                if OK then begin
                  if dmGlaveRezervacij.tblGlaveRezervacij.State=dsBrowse then
                    dmGlaveRezervacij.tblGlaveRezervacij.Edit;
                  dmGlaveRezervacij.tblGlaveRezervacij['NAR_PARTNER_ID'] := Partner;
                  edNazivPlacnika.Text := NazivPartnerja(Partner);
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
          dmGlaveRezervacij.tblGlaveRezervacij['NAR_PARTNER_ID'] := Partner;
          edNazivPlacnika.Text := NazivPartnerja(Partner);
        end;
      finally
        FrmPartnerSQL.Free;
        FrmPartnerSQL:=Nil;
      end;

      Key := 0;
    end;
end;

procedure TdlgRezervacije.btnPlaciloVraciloClick(Sender: TObject);
const
  Tar_id : integer = 10;
var varCopyData: Variant;
    i, curRec, topRec, poz1, poz2, tp: Integer;
    odgovorws: ResponseType;
    znesekT: TXSdecimal;
    znesek: Double;
    OK: boolean;
    // Variable za vnos avansnih raèunov
    Znesek_str,Saldo_str, DavekProc_str,Davek_str : string;
    Tar_proc,Davek : Double;
    AvansID : LongInt;
begin
  if MessageDlg('Ali ste preprièani, da želite kreirati vraèilo za plaèilo ' + dmPlacilaRez.sqlPlacilaTIP_PLACILO_ID.AsString + ' - ' +
                UpperCase(dmPlacilaRez.sqlPlacilaNaziv_placila.AsString) + ' v znesku ' + FormatFloat('###,###,##0.00', dmPlacilaRez.sqlPlacilaZNESEK.AsFloat) + '?' ,mtConfirmation, [mbYes, mbNo], 0) = mrYes then
  begin

    try

      // Klic servisa za vraèilo za web plaèila - samo èe umamo URL servisa za Web plaèila
      if svcURL_rez_prm <> '' then
      begin

        znesekT := TXSdecimal.Create;
        znesekT.AsBcd := Currencytobcd(dmPlacilaRez.sqlPlacilaZNESEK.AsFloat);

        // Klic R16 servisa
//        odgovorws := GetService1Soap.PayRRefund(dmPlacilaRez.sqlPlacilaSTEVILKA.AsString, znesekT);
        odgovorws := uServiceProvider.ClientSvc.Service.PayRRefund(dmPlacilaRez.sqlPlacilaSTEVILKA.AsString, znesekT);
        if odgovorws.fault <> '' then
        begin
          ShowMessage(odgovorWS.fault);
          OK := False;
        end else OK := True;

      end else OK := True;

      if OK then
      begin

        poz1 := dmPlacilaRez.sqlPlacilaPOZICIJA.AsInteger;
        tp := dmPlacilaRez.sqlPlacilaTIP_PLACILO_ID.AsInteger;
        znesek := dmPlacilaRez.sqlPlacilaZNESEK.AsFloat;

        varCopyData := VarArrayCreate([0, dmPlacilaRez.sqlPlacila.FieldCount - 1], varVariant);
        for i := 0 to dmPlacilaRez.sqlPlacila.FieldCount - 1 do
        begin
          if (dmPlacilaRez.sqlPlacila.Fields[i].Name = 'sqlPlacilaZNESEK') or
             (dmPlacilaRez.sqlPlacila.Fields[i].Name = 'sqlPlacilaNETO_ZNESEK') or
             (dmPlacilaRez.sqlPlacila.Fields[i].Name = 'sqlPlacilaDEVIZNI_ZNESEK') or
             (dmPlacilaRez.sqlPlacila.Fields[i].Name = 'sqlPlacilaDEVIZNI_NETO_ZNESEK') or
             (dmPlacilaRez.sqlPlacila.Fields[i].Name = 'sqlPlacilaZNESEK_1')  then varCopyData[i] := dmPlacilaRez.sqlPlacila.Fields[i].Value * -1
          else if (dmPlacilaRez.sqlPlacila.Fields[i].Name = 'sqlPlacilaDATUM_PLAC') or
                  (dmPlacilaRez.sqlPlacila.Fields[i].Name = 'sqlPlacilaDATUM_UPDATE') then varCopyData[i] := Now
          else varCopyData[i] := dmPlacilaRez.sqlPlacila.Fields[i].Value;
        end;

        dmPlacilaRez.sqlPlacila.Append;
        for i := 0 to dmPlacilaRez.sqlPlacila.FieldCount - 1 do
          dmPlacilaRez.sqlPlacila.Fields[i].Value := varCopyData[i];

        // Zabeležimo novo pozicijo. Dobi se z postom inserta
        poz2 := dmPlacilaRez.sqlPlacilaPOZICIJA.AsInteger;


        if Racun_Avansi_prm then
        begin
          if true
             {(dmPlacilaRez.sqlPlacila['TIP_PLACILO_ID'] = AvansWEB_prm) OR
             (dmPlacilaRez.sqlPlacila['TIP_PLACILO_ID'] = AvansDNZ_prm)} then begin

            AvansID := dmAIOsnovaSeqRCP.NovaSifra('RACUN_AVANSI_ID');

            dmPlacilaRez.sqlPlacilaSTATUS.AsInteger := 1;
            dmPlacilaRez.sqlPlacilaDATUM_UPDATE.AsDateTime := Int(dmPlacilaRez.sqlPlacilaDATUM_UPDATE.AsDateTime) + EncodeTime(12,0,0,0);
            dmPlacilaRez.sqlPlacilaRACUN_AVANSI_ID.AsInteger := AvansID;


            str(dmPlacilaRez.sqlPlacilaDEVIZNI_ZNESEK.AsFloat:13:2,Znesek_str);
            Saldo_str := '0.0';

            Tar_proc := 0;
            Davek := 0;
            dmSQL.Query('select DAVEK_PROC from TARIFA where TARIFA_ID = '+IntToStr(Tar_id), 'DBRECEPC');
            if (not dmSQL.Prazno) then
              Tar_proc := dmSQL.SQL.FieldByName('DAVEK_PROC').AsFloat;

            Davek := dmPlacilaRez.sqlPlacilaDEVIZNI_ZNESEK.AsFloat * Tar_proc / (100 + Tar_proc);

            str(Tar_proc:13:2,DavekProc_str);
            str(Davek:13:2,Davek_str);

            dmSQL.Exec('insert into RACUN_AVANSIGL '+
                         '(RACUN_AVANSI_ID, '+
                          'DATUM, IZVOR, NAMEN, '+
                          'RACUN_ID, RACUN_ZAP, REZERVACIJA_ID, '+
                          'TIP_PLACILO_ID, NAZIV_GOST, PARTNER_ID, OBRAT_ID, '+
                          'VALUTA_ID, SKLICNASTEVILKO, VEZA_ERP, '+
                          'ZNESEK_RACUNA, SALDO) '+
                         'values ('+IntToStr(AvansID)+','+
                                    FormatSQLDateTime(dmPlacilaRez.sqlPlacilaDATUM_UPDATE.AsDateTime)+','+
                                    IntToStr(2)+','+
                                    IntToStr(1)+','+
                                    IntToStr(0)+','+
                                    IntToStr(0)+','+
                                    IntToStr(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger)+','+
                                    IntToStr(dmPlacilaRez.sqlPlacilaTIP_PLACILO_ID.AsInteger)+','+
                                    #39+DvaApostrofa(dmGlaveRezervacij.tblGlaveRezervacijNAZIV_OSEBA.AsString)+#39+','+
                                    IntToStr(dmPlacilaRez.sqlPlacilaPARTNER_ID.AsInteger)+','+
                                    IntToStr(dmGlaveRezervacij.tblGlaveRezervacijOBRAT_ID.AsInteger)+','+
                                    IntToStr(dmPlacilaRez.sqlPlacilaVALUTA_ID.AsInteger)+','+
                                    #39+dmPlacilaRez.sqlPlacilaSTEVILKA.AsString+#39+','+
                                    'null'+','+
                                    Znesek_str+','+
                                    Saldo_str+')', 'DBRECEPC');

            dmSQL.Exec('insert into RACUN_AVANSIVR '+
                         '(RACUN_AVANSI_ID, '+
                          'TARIFA_ID, DAVEK_PROC, DAVEK) '+
                         'values ('+IntToStr(AvansID)+','+
                                    IntToStr(Tar_id)+','+
                                    DavekProc_str+','+
                                    Davek_str+')', 'DBRECEPC');
          end
          else if dmPlacilaRez.sqlPlacila['TIP_PLACILO_ID'] = AvansREC_prm then begin

            AvansID := dmPlacilaRez.sqlPlacilaRACUN_AVANSI_ID.AsInteger;
            if AvansID<>0 then begin
              str(dmPlacilaRez.sqlPlacilaDEVIZNI_ZNESEK.AsFloat:13:2,Znesek_str);
              dmSQL.Exec('update RACUN_AVANSIGL set SALDO = SALDO - '+Znesek_str+' where RACUN_AVANSI_ID = '+IntToStr(AvansID), 'DBRECEPC');
            end;

          end;

          // Naredimo update polja RACUN_AVANSI_ID
        end;

        dmPlacilaRez.sqlPlacila.Post;

        // Naredimo update polja likvidator z pozicijo vraèila
        dmSQL.ExecPrm('update RACUNI_PLACILA set LIKVIDATOR = ' + IntToStr(poz2) + ' where REZERVACIJA_ID = ' + dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsString +
                   ' and TIP_PLACILO_ID = ' + IntToStr(tp) + ' and POZICIJA = ' + IntToStr(poz1) + ' and ZNESEK = :ZNESEK', 'dbRecepc', [znesek]);

        dmPlacilaRez.sqlPlacila.Refresh;

      end;

    except

    end;

  end;
end;

procedure TdlgRezervacije.btnPlacnikClick(Sender: TObject);
var
  Sif : LongInt;
  Naz : string;
begin
  if ListaPartnerjev(Sif,Naz) then
    with dmGlaveRezervacij do begin
      if tblGlaveRezervacij.State=dsBrowse then
        tblGlaveRezervacij.Edit;
      tblGlaveRezervacijNAR_PARTNER_ID.AsInteger := Sif;
      edNazivPlacnika.Text := Naz;
    end;
end;

procedure TdlgRezervacije.pmDok1KopirajinurediClick(Sender: TObject);
var
  newRecID, Iti, i: Integer;
  nazivDok, sql, imeDokPos, Verzija, DokumentNaziv, imeDok: string;
begin
  if dmRezervDokumenti.sqlRezDok.RecordCount > 0 then
  begin

    if MsSql
    then dmSQL.Query('SELECT NEXT VALUE FOR REZERV_DOKUMENTI_SEQ', 'dbRecepc')
    else dmSQL.Query('SELECT REZERV_DOKUMENTI_SEQ.NEXTVAL FROM DUAL', 'dbRecepc');

    if not dmSQL.Prazno then
    begin
      newRecID := dmSQL.SQL.Fields[0].AsInteger;

      // Naziv dokumenta
      dmSQL.Query('SELECT POT_DOKUMENT FROM REZERV_DOKUMENTI WHERE REZERVACIJA_ID = ' + dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsString + ' ORDER BY DOKUMENT_AI', 'dbRecepc');
      if not dmSQL.Prazno then
      begin
        Iti := 0;
        while not dmSQL.SQL.Eof do
        begin
          imeDokPos := dmSQL.SQL.Fields[0].AsString + '.HTML';
          Verzija := copy(imeDokPos, Pos('-',imeDokPos)+1, Pos('.',imeDokPos) - Pos('-',imeDokPos) - 1);

          if IsNumeric(Verzija) then Iti := StrToInt(Verzija);
          dmSQL.SQL.Next;
        end;
        Iti := Iti + 1;
      end;
      DokumentNaziv := dmRezervDokumenti.sqlRezDokPOT_DOKUMENT.AsString;
      if Pos('-', DokumentNaziv) > 0 then
      begin
        DokumentNaziv := LeftStr(DokumentNaziv, LastDelimiter('-',DokumentNaziv) - 1);
      end;
      imeDok := DokumentNaziv + '-' + IntToStr(Iti);

      sql := 'INSERT INTO REZERV_DOKUMENTI (DOKUMENT_AI, REZERVACIJA_ID, TIP_DOKUMENT, POT_DOKUMENT, VERZIJA, OSEBA_ID, JEZIKOVNA_SKUPINA, DATUM_DOKUMENTA, VSEBINA, STATUS) ' +
              'SELECT ' + IntToStr(newRecID)+ ' AS DOKUMENT_AI, REZERVACIJA_ID, TIP_DOKUMENT, ' + QuotedStr(imeDok) +' AS POT_DOKUMENT, VERZIJA, ' + IntToStr(AppGlob.Uporabnik) + ' AS OSEBA_ID, JEZIKOVNA_SKUPINA ';
      if MsSql
      then sql := sql + ', GETDATE() '
      else sql := sql + ', SYSDATE ';
      sql := sql + ', VSEBINA, 1 AS STATUS ' +
                    'FROM REZERV_DOKUMENTI ' +
                    'WHERE DOKUMENT_AI = ' + dmRezervDokumenti.sqlRezDokDOKUMENT_AI.AsString;

      dmSQL.Exec(sql, 'dbRecepc');

      dmRezervDokumenti.PripraviPregledDokumentov(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger, cbDokAktualni.Checked);
      if dmRezervDokumenti.sqlRezDok.Locate('DOKUMENT_AI', newRecID ) then
      begin
        GetDlgRezervDok;
        dlgRezerv_dok.TipOkna := 4; // Urejanje dokumenta
        dlgRezerv_dok.ShowModal;
      end;

    end;
  end;
end;

procedure TdlgRezervacije.pmDok1KopirajpotdodokumentaClick(Sender: TObject);
var
  filepath: string;
  recid: Integer;
begin
  if (grdDok1Dokumenti_tv.Controller.FocusedRowIndex >= 0) AND (grdDok1Dokumenti_tv.Controller.SelectedRowCount > 0) then
  begin
    filepath := '';
    recid := grdDok1Dokumenti_tv.Controller.SelectedRecords[0].RecordIndex;
    if (grdDok1Dokumenti_tv.DataController.Values[recid, grdDok1Dokumenti_tvDOKUMENT_AI.Index] = 0) then
    begin
      filepath := string(grdDok1Dokumenti_tv.DataController.Values[recid, grdDok1Dokumenti_tvPOT_DOKUMENT.Index]);
      GetDlgRezervDok;
      filepath := dlgRezerv_dok.PreveriPotDatoteke(filepath);
    end else
    // Lasten dokument
    if (grdDok1Dokumenti_tv.DataController.Values[recid, grdDok1Dokumenti_tvTIP_DOKUMENT_NAZIV.Index] <> Null) and (UpperCase(grdDok1Dokumenti_tv.DataController.Values[recid, grdDok1Dokumenti_tvTIP_DOKUMENT_NAZIV.Index]) = 'DOKUMENT') then
    begin
      filepath := PotDokumentiWord_prm + string(grdDok1Dokumenti_tv.DataController.Values[recid, grdDok1Dokumenti_tvPOT_DOKUMENT.Index]);
    end else
    begin
      filepath := FPotZaWord + 'Dokument\' + string(grdDok1Dokumenti_tv.DataController.Values[recid, grdDok1Dokumenti_tvPOT_DOKUMENT.Index]);
      GetDlgRezervDok;
      filepath := dlgRezerv_dok.PreveriPotDatoteke(filepath + '.pdf');
//      if FileExists(filepath + '.pdf') then filepath := filepath + '.pdf'
//      else begin
      if filepath = '' then
      begin
        filepath := '';
        ShowMessage('PDF Dokument še ni kreiran!');
      end;
    end;

    if filepath <> '' then
    begin
      Clipboard.Clear;
      Clipboard.AsText := filepath;
    end;
  end;
end;

procedure TdlgRezervacije.pmDok1OdprimestodatotekeClick(Sender: TObject);
var
  filepath: string;
  recid: Integer;
begin
  if (grdDok1Dokumenti_tv.Controller.FocusedRowIndex >= 0) AND (grdDok1Dokumenti_tv.Controller.SelectedRowCount > 0) then
  begin
    filepath := '';
    recid := grdDok1Dokumenti_tv.Controller.SelectedRecords[0].RecordIndex;
    if (grdDok1Dokumenti_tv.DataController.Values[recid, grdDok1Dokumenti_tvDOKUMENT_AI.Index] = 0) then
    begin
      filepath := string(grdDok1Dokumenti_tv.DataController.Values[recid, grdDok1Dokumenti_tvPOT_DOKUMENT.Index]);
      GetDlgRezervDok;
      filepath := dlgRezerv_dok.PreveriPotDatoteke(filepath);
    end else
    // Lasten dokument
    if (grdDok1Dokumenti_tv.DataController.Values[recid, grdDok1Dokumenti_tvTIP_DOKUMENT_NAZIV.Index] <> Null) and (UpperCase(grdDok1Dokumenti_tv.DataController.Values[recid, grdDok1Dokumenti_tvTIP_DOKUMENT_NAZIV.Index]) = 'DOKUMENT') then
    begin
      filepath := PotDokumentiWord_prm + string(grdDok1Dokumenti_tv.DataController.Values[recid, grdDok1Dokumenti_tvPOT_DOKUMENT.Index]);
    end else
    begin
      filepath := FPotZaWord + 'Dokument\' + string(grdDok1Dokumenti_tv.DataController.Values[recid, grdDok1Dokumenti_tvPOT_DOKUMENT.Index]);
      GetDlgRezervDok;
      filepath := dlgRezerv_dok.PreveriPotDatoteke(filepath + '.pdf');
//      if FileExists(filepath + '.pdf') then filepath := filepath + '.pdf'
//      else begin
      if filepath = '' then
      begin
        filepath := '';
        ShowMessage('PDF Dokument še ni kreiran!');
      end;
    end;

    if filepath <> '' then
    begin
      try
        Screen.Cursor := crHourGlass;
        try
          ShellExecute(Handle, nil, PChar('explorer.exe'), PChar('/select, "' + filepath + '"'), nil, SW_SHOWNORMAL);
        except end;
      finally
        Screen.Cursor := crDefault;
      end;
    end;
  end;
end;

procedure TdlgRezervacije.pmDok1PonovnoposljiClick(Sender: TObject);
var
  recid: Integer;
  filepath: string;
begin
  // Ponovno pošiljanje starih dokumentov iz novega naèina
  if (grdDok1Dokumenti_tv.Controller.SelectedRowCount = 1) then
  begin
    recid := grdDok1Dokumenti_tv.Controller.SelectedRecords[0].RecordIndex;
    if grdDok1Dokumenti_tv.DataController.Values[recid, grdDok1Dokumenti_tvDOKUMENT_AI.Index] = 0 then
    begin
      filepath := grdDok1Dokumenti_tv.DataController.Values[recid, grdDok1Dokumenti_tvPOT_DOKUMENT.Index];
      GetDlgRezervDok;
      filepath := dlgRezerv_dok.PreveriPotDatoteke(filepath);
      if filepath <> ''
        then PripraviInPosljiMail(filepath)
        else ShowMessage('Dokument za pošiljanje ni podan!');
    end;
  end;
end;

procedure TdlgRezervacije.pmDok1UrediClick(Sender: TObject);
var
  recid, docid: Integer;
begin
  if grdDok1Dokumenti_tv.Controller.SelectedRowCount = 1 then
  begin
    recid := grdDok1Dokumenti_tv.Controller.SelectedRecords[0].RecordIndex;
    docid := grdDok1Dokumenti_tv.DataController.Values[recid, grdDok1Dokumenti_tvDOKUMENT_AI.Index];
    if (docid > 0) and  // ni stari dokument
       (((grdDok1Dokumenti_tv.DataController.Values[recid, grdDok1Dokumenti_tvSTATUS.Index] = 1) or (grdDok1Dokumenti_tv.DataController.Values[recid, grdDok1Dokumenti_tvSTATUS.Index] = 10)) or Priprava_dokumentov_dovoli_urejanje_poslanih_prm) and // ima status nov dokumenta ali napaka ali pa nastavitev v INI  - PRIPRAVA DOKUMENTOV DOVOLI UREJANJE POSLANIH
       (grdDok1Dokumenti_tv.DataController.Values[recid, grdDok1Dokumenti_tvTIP_DOKUMENT_NAZIV.Index] <> Null) and (UpperCase(grdDok1Dokumenti_tv.DataController.Values[recid, grdDok1Dokumenti_tvTIP_DOKUMENT_NAZIV.Index]) <> 'DOKUMENT') then // Ni lasten dokument
    begin
      GetDlgRezervDok;
      dlgRezerv_dok.TipOkna := 4; // Urejanje dokumenta
      dlgRezerv_dok.ShowModal;
    end;
  end;
end;

procedure TdlgRezervacije.pmDok1VsebinaClick(Sender: TObject);
begin
  btDok1Vsebina.Click;
end;

procedure TdlgRezervacije.pmiPonudbaClick(Sender: TObject);
begin
  OdpriOknoZaPosiljanjeDok(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger, 1, '', (Sender as TMenuItem).Tag);
end;

procedure TdlgRezervacije.pmPosljiDokHitroNASLOVClick(Sender: TObject);
var
  i, recId, dokId, predlogaAi, tip_posiljanja: Integer;
  listDokId: TStringList;
  predlogaMeni, tipNaziv: string;
begin

  // Katera predloga je bila izbrana
  predlogaMeni := (Sender as TMenuItem).Name;
  if not predlogaMeni.StartsWith('PREDLOGA') then Exit;
  predlogaAi := StrToInt(predlogaMeni.Substring(8));

  // Zberemo izbrane dokumente
  listDokId := TStringList.Create;
  try
    for i := 0 to grdDok1Dokumenti_tv.Controller.SelectedRowCount - 1 do
    begin
      recid := grdDok1Dokumenti_tv.Controller.SelectedRecords[i].RecordIndex;
      dokId := StrToIntDef(VarToStr(grdDok1Dokumenti_tv.DataController.Values[recid, grdDok1Dokumenti_tvDOKUMENT_AI.Index]), 0);

      if dokId <= 0 then Continue;

      tipNaziv := UpperCase(VarToStr(grdDok1Dokumenti_tv.DataController.Values[recId, grdDok1Dokumenti_tvTIP_DOKUMENT_NAZIV.Index]));
      if tipNaziv = 'DOKUMENT' then Continue;

      listDokId.Add(IntToStr(dokId));
    end;

    tip_posiljanja := (Sender as TMenuItem).Tag;

    // Klièemo pošiljanje
    if (predlogaAi > 0) and (listDokId.Count > 0) then
    begin
      GetDlgRezervDok;

      // Shranimo rezervacijo
      if (dmGlaveRezervacij.tblGlaveRezervacij.State in [dsInsert,dsEdit])
      then dmGlaveRezervacij.tblGlaveRezervacij.Post;

      dlgRezerv_dok.cbDokAktualni.Checked := cbDokAktualni.Checked;
      dlgRezerv_dok.HitroPosiljanjeDokumentacije(predlogaAi, listDokId, tip_posiljanja, dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger, True, '', '', 0, 1);

      // Osveži gride
      dmRezervDokumenti.PripraviPregledDokumentov(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger, cbDokAktualni.Checked);
      dmRezervDokumenti.PripraviPregledPoslanihMailov(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger);
      if dmRezervDokumenti.sqlRezPoslano.RecordCount > 0 then
      begin
        btPosiljDokVsebina.Enabled := True;
        btPosiljDokPonovi.Enabled := True;
        btnCancel.Enabled := False;  // Disablamo gumb Preklièi, ki dejansko lahko z opozorilom izbriše rezervacijo
      end else
      begin
        btPosiljDokVsebina.Enabled := False;
        btPosiljDokPonovi.Enabled := False;
      end;
    end;
  finally
    listDokId.Free;
  end;

end;

procedure TdlgRezervacije.pnlBarvaClick(Sender: TObject);
begin
  clr.Color := pnlBarva.Color;
  if clr.Execute then begin
    pnlBarva.Color := clr.Color;
    with dmGlaveRezervacij do begin
      if tblGlaveRezervacij.State=dsBrowse then
        tblGlaveRezervacij.Edit;
      tblGlaveRezervacijBARVA.AsInteger := clr.Color;
    end;
  end;
end;

procedure TdlgRezervacije.btnBarvaClick(Sender: TObject);
begin
  with dmGlaveRezervacij do begin
    pnlBarva.Color := clBtnFace;
    if tblGlaveRezervacij.State=dsBrowse then
      tblGlaveRezervacij.Edit;
    tblGlaveRezervacijBARVA.AsInteger := 0;
  end;
end;

procedure TdlgRezervacije.grdSubGostExit(Sender: TObject);
begin
  if ActiveControl <> edOseba then
    grdSubGost.Visible := false;
end;

procedure TdlgRezervacije.grdSubGostKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_Return then
    NapolniGostaRezervacija;
end;

procedure TdlgRezervacije.grdSubGost1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_Return then
    NapolniRezerv_Gosti;
end;


procedure TdlgRezervacije.edOsebaEnter(Sender: TObject);
begin
  TestGost := true;
end;

procedure TdlgRezervacije.PrikaziCRM_HOTEL;
var Nivo_id : Integer;
    Nivo : string;
    Stanje : double;
    BrisiDatum, BrisiStanje : string;
begin
  pnlPZ.Visible := false;
  if SAVA_Tocka_prm AND dmGlaveRezervacij.GostIzSifranta AND (dmGlaveRezervacij.SifraGosta<>0) AND //JeCRM_Gost(dmGlaveRezervacij.SifraGosta, Nivo, Stanje) then begin
     JeCRM_Gost_1(dmGlaveRezervacij.SifraGosta, Nivo_id, Nivo, Stanje, BrisiDatum, BrisiStanje) then begin

    pnlPZ.Visible := true;
    Panel10.Visible := pnlPZ.Visible;
    lbl_R_vr.Caption := Nivo;
    lbl_K_vr.Caption := FormatFloat('##,###,##0.00', Stanje);
    lbl_B_date.Caption := BrisiDatum;

    if AutoCRM_opombe_prm then
      btnPzClick(Self);
  end

  else if (Recepcija_prm='HIT') AND (dmGlaveRezervacij.SifraGosta <> 0) AND ObstajaCRM_HOTEL(1, dmGlaveRezervacij.SifraGosta) then
    ListaCRM_HOTEL(1, dmGlaveRezervacij.SifraGosta);


  LoadOpombe;
end;

procedure TdlgRezervacije.cbStatusExit(Sender: TObject);
var
  Tekst, Status_pog : string;
  I : integer;

  function PodatkiRezervacijeOK : boolean;
  begin
    Result := true;

    if (Recepcija_prm = 'BLED_GHT') AND
       ((dmGlaveRezervacij.tblGlaveRezervacij['STATUS']='P') OR
        (dmGlaveRezervacij.tblGlaveRezervacij['STATUS']='T')) then begin

      dmSQL.Query(KonvertSQL.Prevedi_SQL(
          'select REZERV_DOLOCILA.REZERVACIJA_ID, REZERV_DOLOCILA.DOLOCILO_ID '+
           ' from REZERV_DOLOCILA, REZERV_STORITVE '+
          ' where REZERV_DOLOCILA.REZERVACIJA_ID = REZERV_STORITVE.REZERVACIJA_ID(+) '+
           ' and REZERV_DOLOCILA.DOLOCILO_ID = REZERV_STORITVE.DOLOCILO_ID(+) '+
           ' and nvl(REZERV_DOLOCILA.STATUS,'''+' '+''')<>'''+'S''' +
           ' and REZERV_STORITVE.DOLOCILO_ID is null '+
           ' and REZERV_DOLOCILA.REZERVACIJA_ID = '+IntToStr(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger)), 'dbRecepc');

      if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('DOLOCILO_ID').AsInteger<>0) then begin

        Result := false;

        Tekst := 'Rezervacija '+ IntToStr(dmSQL.SQL.FieldByName('REZERVACIJA_ID').AsInteger) +
                 ' / ' + IntToStr(dmSQL.SQL.FieldByName('DOLOCILO_ID').AsInteger) +
                 ' nima podane storitve. Sprememba statusa rezervacije ni dovoljena! ';

        MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
      end;
    end;
  end;

  function StatusOK : boolean;
  begin
    Result := true;

    if (Recepcija_prm='BLED_GHT') and (dmGlaveRezervacij.tblGlaveRezervacij['STATUS']='I') then begin

      if  (dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger <> 0) then begin
        dmSQL.Query('select STATUS from POGODBA where POGODBA_ID='+IntToStr(dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger), 'dbRecepc');

        Status_pog := dmSQL.SQL.FieldByName('STATUS').AsString;

        if (not dmSQL.Prazno) AND JePosebnaPogodba(dmSQL.SQL.FieldByName('STATUS').AsString) then begin
          dmSQL.Query('select R.REZERVACIJA_ID '+
                       ' from REZERVACIJA R '+
                            ' inner join REZERV_DOLOCILA RD on RD.REZERVACIJA_ID = R.REZERVACIJA_ID '+
                                                         ' and coalesce(RD.STATUS,'' '') <> ''S'''+
                      'where R.REZERVACIJA_ID <> '+IntToStr(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger) +
                       ' and R.POGODBA_ID='+IntToStr(dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger), 'dbRecepc');
          Result := dmSQL.Prazno;
        end
        else
          Result := false;
      end
      else
        Result := false;

    end;
  end;

  procedure BrisiOsebnePodatke;
  var
    jezik,valuta: Integer;
  begin
    if Status_pog = 'K' then begin
      dmGlaveRezervacij.tblGlaveRezervacijNAS_ULICA.AsString := '';
      dmGlaveRezervacij.tblGlaveRezervacijPOSTA_ID.AsString := '';
      dmGlaveRezervacij.tblGlaveRezervacijNAS_POSTA.AsString := '';
      dmGlaveRezervacij.tblGlaveRezervacijTEL.AsString := '';
      dmGlaveRezervacij.tblGlaveRezervacijTEL_GSM.AsString := '';
      dmGlaveRezervacij.tblGlaveRezervacijFAX.AsString := '';
      dmGlaveRezervacij.tblGlaveRezervacijEMAIL.AsString := '';
      dmGlaveRezervacij.tblGlaveRezervacijDRZAVA_ID.AsInteger := NeznanaDrzav_prm;
      edNazivDrzava.Text := NazivDrzave(dmGlaveRezervacij.tblGlaveRezervacijDRZAVA_ID.AsInteger,jezik,valuta);
    end;
  end;


begin
  with dmGlaveRezervacij,cbStatus do begin

    if Init then Exit;

    Status_pog := '';

    if trim(tblGlaveRezervacijSTATUS.AsString) = ''  then begin
      MessageDlg(PrevedenTekst('Status rezervacije ni podan!'),mtError,[mbOk],0);
      if cbStatus.CanFocus then
         cbStatus.setfocus;
      Exit;
    end;


    if (tblGlaveRezervacij.State = dsInsert) AND (not StatusOK) then begin

      MessageDlg(PrevedenTekst('Izbrani status v obièajni rezervaciji ni dovoljen!'),mtError,[mbOk],0);

      tblGlaveRezervacij['STATUS'] := FStatRez;
      TekociStatus := tblGlaveRezervacij['STATUS'];
      I := Pos(tblGlaveRezervacij['STATUS'],CrkeStatusa);
      if (not DefStatusRezNull_prm) AND (I=0) then I := 1;
      ItemIndex := I-1;
      if cbStatus.CanFocus then
         cbStatus.setfocus;

    end

    else if (tblGlaveRezervacij.State = dsInsert) then begin
      edDatumExit(Self);
      FStatRez := tblGlaveRezervacij['STATUS'];

      if (Recepcija_prm='BLED_GHT') AND (tblGlaveRezervacijSTATUS.AsString = 'I') then
        BrisiOsebnePodatke;
    end

    else if (tblGlaveRezervacij.State <> dsInsert) AND (tblGlaveRezervacij['STATUS'] <> FStatRez) then begin

      if Prevedi_prm then
        Tekst := 'Potvrdi promjenu statusa rezervacije'
      else
        Tekst := 'Potrdi spremembo statusa rezervacije';

      if (not PodatkiRezervacijeOK) OR
         (MessageDlg(PrevedenTekst(Tekst),mtConfirmation, [mbYes, mbNo], 0) <> mrYes) then begin

        tblGlaveRezervacij['STATUS'] := FStatRez;
        TekociStatus := tblGlaveRezervacij['STATUS'];
        I := Pos(tblGlaveRezervacij['STATUS'],CrkeStatusa);
        if (not DefStatusRezNull_prm) AND (I=0) then I := 1;
        ItemIndex := I-1;

      end
      else begin
        edDatumExit(Self);
        FStatRez := tblGlaveRezervacij['STATUS'];

//        if (Recepcija_prm='BLED_GHT') AND (tblGlaveRezervacijSTATUS.AsString = 'I') then
//          BrisiOsebnePodatke;
      end;
    end;
  end;


  PoazurirajGumbeDokumentov;
end;

procedure TdlgRezervacije.btnOpombaDokClick(Sender: TObject);
begin
  pnlOpomba.Visible := true;
//  pnlOpomba.Top := edPosta.Top;
//  pnlOpomba.Left := cbTipPlaciloid.Left;
//  pnlOpomba.Width := 500;
//  pnlOpomba.Height := 150;
  if Memo1.CanFocus then
     Memo1.setfocus;

end;

procedure TdlgRezervacije.Memo1Enter(Sender: TObject);
var
  Opomba : string;
begin
  if not frmOpombaKK.PodajOpomboKK(Opomba) then
    exit;


  Memo1.Text := Odkodiraj_KK(dmGlaveRezervacij.tblGlaveRezervacijPODATKI.AsString);

  dmKronologija.VpisiKronologijo(dmGlaveRezervacij.tblGlaveRezervacijOBRAT_ID.AsInteger,AppGlob.Uporabnik,now,
                                 'VPOGLED V PODATKE KREDITNE KARTICE -REZ:'+IntToStr(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger)+
                                 ' - '     + dmGlaveRezervacij.tblGlaveRezervacijNAZIV_OSEBA.AsString+
                                 ' - opomba: '+Opomba);

end;

procedure TdlgRezervacije.Memo1Exit(Sender: TObject);
var
  Niz : string;
begin
  if pnlOpomba.Visible then begin
    pnlOpomba.Visible := false;
{  Niz := Zakodiraj_KK(Copy(Memo1.Text,1,500));
  if dmGlaveRezervacij.tblGlaveRezervacijPODATKI.AsString <> Niz then begin
    if dmGlaveRezervacij.tblGlaveRezervacij.State=dsBrowse then
      dmGlaveRezervacij.tblGlaveRezervacij.Edit;

    dmGlaveRezervacij.tblGlaveRezervacijPODATKI.AsString := Niz;
  end;}
  end;
end;

function TdlgRezervacije.Odkodiraj_KK(Niz : string) : string;
var nit: Thandle;
  kodiraj: Tkodiraj;
  dekodiraj: TDEkodiraj;
begin
  try
    nit := LoadLibrary(PCHAR(extractFilePath(Application.ExeName) + 'crypt.dll'));
    if nit > 0 then begin
      @kodiraj := GetprocAddress(nit, 'kodiraj');
      @dekodiraj := GetProcAddress(nit, 'dekodiraj');
    end;

    Result:=dekodiraj(Niz);


    freelibrary(nit);

  except
    MessageDlg(PrevedenTekst('Napaka pri zapisovanu podatkov'),mtError,[mbOk],0);
  end;
end;

function TdlgRezervacije.Zakodiraj_KK(Niz: string): string;
var nit: Thandle;
  kodiraj: Tkodiraj;
  dekodiraj: TDEkodiraj;
begin
  try
    nit := LoadLibrary(PCHAR(extractFilePath(Application.ExeName) + 'crypt.dll'));
    if nit > 0 then begin
      @kodiraj := GetprocAddress(nit, 'kodiraj');
      @dekodiraj := GetProcAddress(nit, 'dekodiraj');
    end;

    Result := kodiraj(Niz);

    freelibrary(nit);
  except
    MessageDlg(PrevedenTekst('Napaka pri zapisovanu podatkov'),mtError,[mbOk],0);
  end;
end;

procedure TdlgRezervacije.pnlKKEnter(Sender: TObject);
var
 pom1,pom2,pom3:string;
begin
  dlgRezervacije.OnKeyPress := nil;

//  btnKK.Visible := Glob_KK_Gost AND (not NoviVnosKK);
  btnKK.Visible := Glob_KK_Gost OR (NoviVnosKK);
  Odkodiran := false;

  if (dmGlaveRezervacij.tblGlaveRezervacijKK_1.AsString = '') AND
     (dmGlaveRezervacij.tblGlaveRezervacijKK_2.AsString = '') AND
     (dmGlaveRezervacij.tblGlaveRezervacijKK_VELJ.AsString = '') then begin

    dbKK.PasswordChar := #0;
    dbKK.ReadOnly := false;
    dbKKcvc.PasswordChar := #0;
    dbKKcvc.ReadOnly := false;
    dbKKveljavnost.PasswordChar := #0;
    dbKKveljavnost.ReadOnly := false;

    Odkodiran := true;
    if dmGlaveRezervacij.tblGlaveRezervacij.State=dsBrowse then
      dmGlaveRezervacij.tblGlaveRezervacij.Edit;

    if dmGlaveRezervacij.tblGlaveRezervacijKK_1.AsString <> '' then
      dmGlaveRezervacij.tblGlaveRezervacijKK_1.AsString := Odkodiraj_KK(dmGlaveRezervacij.tblGlaveRezervacijKK_1.AsString);
    if dmGlaveRezervacij.tblGlaveRezervacijKK_2.AsString <> '' then
      dmGlaveRezervacij.tblGlaveRezervacijKK_2.AsString := Odkodiraj_KK(dmGlaveRezervacij.tblGlaveRezervacijKK_2.AsString);
    if dmGlaveRezervacij.tblGlaveRezervacijKK_VELJ.AsString <> '' then
      dmGlaveRezervacij.tblGlaveRezervacijKK_VELJ.AsString := Odkodiraj_KK(dmGlaveRezervacij.tblGlaveRezervacijKK_VELJ.AsString);
  end
  else begin
    dbKK.PasswordChar := '*';
    dbKK.ReadOnly := true;
    dbKKcvc.PasswordChar := '*';
    dbKKcvc.ReadOnly := true;
    dbKKveljavnost.PasswordChar := '*';
    dbKKveljavnost.ReadOnly := true;
  end;
end;

procedure TdlgRezervacije.pnlKKExit(Sender: TObject);
begin
  OnKeyPress := dlgOsnova.FormKeyPress;

  if (dmGlaveRezervacij.tblGlaveRezervacijKK_1.AsString = '') AND
     (dmGlaveRezervacij.tblGlaveRezervacijKK_2.AsString = '') AND
     (dmGlaveRezervacij.tblGlaveRezervacijKK_VELJ.AsString = '') then begin
    NoviVnosKK := true;
    Odkodiran := false;
  end
  else begin
    dbKK.PasswordChar := '*';
    dbKK.ReadOnly := true;
    dbKKcvc.PasswordChar := '*';
    dbKKcvc.ReadOnly := true;
    dbKKveljavnost.PasswordChar := '*';
    dbKKveljavnost.ReadOnly := true;
  end;

  btnKK.Visible := false;

  if Odkodiran then begin
    if dmGlaveRezervacij.tblGlaveRezervacij.State=dsBrowse then
      dmGlaveRezervacij.tblGlaveRezervacij.Edit;
    dmGlaveRezervacij.tblGlaveRezervacijKK_1.AsString := Zakodiraj_KK(dmGlaveRezervacij.tblGlaveRezervacijKK_1.AsString);
    dmGlaveRezervacij.tblGlaveRezervacijKK_2.AsString := Zakodiraj_KK(dmGlaveRezervacij.tblGlaveRezervacijKK_2.AsString);
    dmGlaveRezervacij.tblGlaveRezervacijKK_VELJ.AsString := Zakodiraj_KK(dmGlaveRezervacij.tblGlaveRezervacijKK_VELJ.AsString);
    Odkodiran := false;
  end;
end;

procedure TdlgRezervacije.btnKKClick(Sender: TObject);
var
  Opomba : string;
begin
  if not Odkodiran then begin
    if dmGlaveRezervacij.tblGlaveRezervacij.State=dsBrowse then
      dmGlaveRezervacij.tblGlaveRezervacij.Edit;

    if not frmOpombaKK.PodajOpomboKK(Opomba)then
      exit;


    dbKK.PasswordChar := #0;
    dbKK.ReadOnly := false;
    dbKKcvc.PasswordChar := #0;
    dbKKcvc.ReadOnly := false;
    dbKKveljavnost.PasswordChar := #0;
    dbKKveljavnost.ReadOnly := false;

    dmGlaveRezervacij.tblGlaveRezervacijKK_1.AsString := Odkodiraj_KK(dmGlaveRezervacij.tblGlaveRezervacijKK_1.AsString);
    dmGlaveRezervacij.tblGlaveRezervacijKK_2.AsString := Odkodiraj_KK(dmGlaveRezervacij.tblGlaveRezervacijKK_2.AsString);
    dmGlaveRezervacij.tblGlaveRezervacijKK_VELJ.AsString := Odkodiraj_KK(dmGlaveRezervacij.tblGlaveRezervacijKK_VELJ.AsString);
    Odkodiran := true;

    dmKronologija.VpisiKronologijo(dmGlaveRezervacij.tblGlaveRezervacijOBRAT_ID.AsInteger,AppGlob.Uporabnik,now,
                                   'VPOGLED V PODATKE KREDITNE KARTICE -REZ:'+IntToStr(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger)+
                                   ' - '     + dmGlaveRezervacij.tblGlaveRezervacijNAZIV_OSEBA.AsString+
                                   ' - opomba: '+Opomba);
  end;
end;

procedure TdlgRezervacije.SpeedButton3Click(Sender: TObject);
var
  St : integer;
begin
  St := 0;
  try
    St := StrToInt(dmGlaveRezervacij.tblGlaveRezervacijNAS_ZNAK.AsString);
  except
  end;

  if St<>0 then
    Rezervacije.OdpriNapotnico(St);
end;

procedure TdlgRezervacije.Kontroliraj_KK(Niz : string);
var
  StKK, Velj : string;
begin
  if (Copy(Niz,1,Length(StartKK_prm)) = StartKK_prm) then begin

    StKK := Copy(Niz, Pos(StartStKK_prm,Niz)+1, Pos('=',Niz)-Pos(StartStKK_prm,Niz)-1);

    dmGlaveRezervacij.tblGlaveRezervacijKK_1.AsString := StKK;

    Velj := Copy(Niz, Pos(StopVljKK_prm,Niz)+1, 4);

    dmGlaveRezervacij.tblGlaveRezervacijKK_VELJ.AsString := Copy(Velj,3,2) + '.20' + Copy(Velj,1,2);

  end;
end;

procedure TdlgRezervacije.dbKKKeyPress(Sender: TObject; var Key: Char);
var
  CardNo, Expiry: string;
begin
  if JeNizKK(Trim(dbKK.Text+Key)) and ParseCardTrack2(dbKK.Text, CardNo, Expiry) then begin
    dmGlaveRezervacij.tblGlaveRezervacijKK_1.AsString := CardNo;
    dmGlaveRezervacij.tblGlaveRezervacijKK_VELJ.AsString := Expiry;
    dmGlaveRezervacij.tblGlaveRezervacijKK_2.AsString := '';

//    dbKK.Text := CardNo; // '5365 0401 0880 4059'
    Key := #0;
    Perform(WM_NEXTDLGCTL, 0, 0);
//    dbKKveljavnost.Text := Expiry; // '06/30'
  end;


//  if (Key = #13) and (Length(dbKK.Text) > 22) then  Key := #0; // upoštevaj enter samo do 22 znaka, èe gre za roèni vnos
//
//  if (Key = StopVljKK_prm) then // prebran je znak +
//  begin
//    dbKK.Text := copy(dbKK.Text, Pos(StartStKK_prm, dbKK.Text)+1, Length(dbKK.Text)-Pos(StartStKK_prm, dbKK.Text)+1);
//
//    if (Length(dbKK.Text) = 16) then // èe je številka dolga 16 znakov gre za klasièno KK, vstavi presledke
//      dbKK.Text := copy(dbKK.Text, 1, 4) + ' ' + copy(dbKK.Text, 5, 4) + ' ' + copy(dbKK.Text, 9, 4) + ' ' + copy(dbKK.Text, 13, 4);
//
//    Key := #0;
//    Perform(WM_NEXTDLGCTL, 0, 0);
//
//    dbKKveljavnost.Text := StopVljKK_prm; // znak prepiš v polje za veljavnost, zato da boš lahko testiral ali gre za vnos preko èitlaca
//  end;
//
  if (Key = #13) then Perform(WM_NEXTDLGCTL, 0, 0);
//
//
//{  if Copy(DBEdit7.Text,1,Length(StartKK_prm)) = StartKK_prm then begin
//    dlgRezervacije.OnKeyPress := nil;
//
//    if Key in [#13] then
//      Key := #0;
//
//    if Pos(StopKK_prm,DBEdit7.Text) <> 0 then
//      Perform(WM_NEXTDLGCTL, 0, 0);
//
//  end;}
end;

procedure TdlgRezervacije.dbKKveljavnostKeyPress(Sender: TObject; var Key: Char);
begin
//  if (Key = #13) and (Pos(StopVljKK_prm, dbKKveljavnost.Text) > 0) then Key := #0; // èe gre za vnos preko èitalca ne upoštevaj enter
//
//  if (Key = StopKK_prm) then
//  begin
//    dbKKveljavnost.Text := copy(dbKKveljavnost.Text, 3, 2) + '/' + copy(dbKKveljavnost.Text, 1, 2);
//
//    Key := #0;
//    Perform(WM_NEXTDLGCTL, 0, 0);
//  end;
//
  if (Key = #13) then Perform(WM_NEXTDLGCTL, 0, 0);
end;

procedure TdlgRezervacije.grdDragonKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
  VK_ESCAPE:
    begin
      ModalResult := mrCancel;
      Key := 0;
    end;
  end;
end;

procedure TdlgRezervacije.grdGostiSobeEnter(Sender: TObject);
begin
  grdSubGost1.Visible := false;
end;

procedure TdlgRezervacije.dbTelExit(Sender: TObject);
var
  ok : boolean;
begin
  if (ActiveControl=btnCancel) OR (dmGlaveRezervacij.tblGlaveRezervacijTEL.AsString='') then Exit;

  dmGlaveRezervacij.tblGlaveRezervacijTEL.AsString := dmGosti.PocistiTelefon(dmGlaveRezervacij.tblGlaveRezervacijTEL.AsString, ok);
  if not ok then begin
    if dbTel.CanFocus then
      dbTel.setfocus;
    dbTel.SelectAll;
  end;
end;

procedure TdlgRezervacije.dbKKcvcKeyPress(Sender: TObject; var Key: Char);
begin
  if (Key = #13) then Perform(WM_NEXTDLGCTL, 0, 0);
end;

procedure TdlgRezervacije.dbKKExit(Sender: TObject);
begin
//  Kontroliraj_KK(DBEdit7.Text);
//  OnKeyPress := dlgOsnova.FormKeyPress;
end;

procedure TdlgRezervacije.sqlSubGostCalcFields(DataSet: TDataSet);
begin
  if SAVA_Tocka_prm then
    if Trim(sqlSubGostCRM.AsString) <> '' then begin
      sqlSubGostCrmId.AsString := sqlSubGostGOST_ID.AsString;
    end;
end;

procedure TdlgRezervacije.grdSubGostCalcCellColors(Sender: TObject;
  Field: TField; State: TGridDrawState; Highlight: Boolean; AFont: TFont;
  ABrush: TBrush);
begin
  if SAVA_Tocka_prm then
    if Trim(sqlSubGostCRM.AsString) <> '' then begin
//      if (State <> [gdSelected]) AND (State <> [gdSelected,gdFocused]) then begin
      if ((State <> [gdSelected]) AND (State <> [gdSelected,gdFocused]) AND grdSubGost.Focused) OR (not grdSubGost.Focused) then begin
        AFont.Color := Vcl.Graphics.clGreen;
//      Highlight := true;
        AFont.Style := [fsBold];
      end;
    end;

  if KontrolaZZZS_prm then
    if Trim(sqlSubGostZZZS.AsString) = 'DA' then begin
//      if  (State <> [gdSelected]) AND (State <> [gdSelected,gdFocused]) then
      if ((State <> [gdSelected]) AND (State <> [gdSelected,gdFocused]) AND grdSubGost.Focused) OR (not grdSubGost.Focused) then begin
        AFont.Color := Vcl.Graphics.clGreen;
      end;
    end;


  if Trim(sqlSubGostPOZOR.AsString) = '2' then begin
    AFont.Color := Vcl.Graphics.clRed;
  end;
end;

procedure TdlgRezervacije.btnPzClick(Sender: TObject);
var Nivo : string;
    Stanje : double;
begin
  if SAVA_Tocka_prm AND dmGlaveRezervacij.GostIzSifranta AND (dmGlaveRezervacij.SifraGosta<>0) AND JeCRM_Gost(dmGlaveRezervacij.SifraGosta, Nivo, Stanje) then
    try
      if frmOpombeCRMGost = nil then begin
         frmOpombeCRMGost:=TfrmOpombeCRMGost.create(self);
         Prevedi_formo(11, frmOpombeCRMGost);
      end;

      frmOpombeCRMGost.PrikaziOpombeCRMGosta(dmGlaveRezervacij.SifraGosta, 1);
    finally
      frmOpombeCRMGost.Free;
      frmOpombeCRMGost:=Nil;
    end;
end;

procedure TdlgRezervacije.btn_W1Click(Sender: TObject);
var
  PotW : string;
begin
  PotW := dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_1.AsString;

  if PotW <> '' then
    PrikaziDokumentWord(PotW);
end;

procedure TdlgRezervacije.btn_W2Click(Sender: TObject);
var
  PotW : string;
begin
  PotW := dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_2.AsString;

  if PotW <> '' then
    PrikaziDokumentWord(PotW);
end;

procedure TdlgRezervacije.btn_W3Click(Sender: TObject);
var
  PotW : string;
begin
  PotW := dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_3.AsString;

  if PotW <> '' then
    PrikaziDokumentWord(PotW);
end;

procedure TdlgRezervacije.btn_W4Click(Sender: TObject);
var
  PotW : string;
begin
  PotW := dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_4.AsString;

  if PotW <> '' then
    PrikaziDokumentWord(PotW);
end;

procedure TdlgRezervacije.btn_W5Click(Sender: TObject);
var
  PotW : string;
begin
  PotW := dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_5.AsString;

  if PotW <> '' then
    PrikaziDokumentWord(PotW);
end;

procedure TdlgRezervacije.btn_W6Click(Sender: TObject);
var
  PotW : string;
begin
  PotW := dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_6.AsString;

  if PotW <> '' then
    PrikaziDokumentWord(PotW);
end;

procedure TdlgRezervacije.btPlacilaPlacnikClearClick(Sender: TObject);
begin
  with dmGlaveRezervacij do begin
      if tblGlaveRezervacij.State=dsBrowse then
        tblGlaveRezervacij.Edit;
      tblGlaveRezervacijAVANS_PARTNER_ID.AsVariant := Null;
      edPlacilaPlacnikNaziv.Text := '';
    end;
end;

procedure TdlgRezervacije.btPlacilaPlacnikSelectClick(Sender: TObject);
var
  jezik,valuta : Integer;
  Sif : LongInt;
  Naz : string;
//  Partner : Integer;
begin
  if ListaPlacnikovRezervacija(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger,Sif,Naz) then
    with dmGlaveRezervacij do begin
      if tblGlaveRezervacij.State=dsBrowse then
        tblGlaveRezervacij.Edit;
      tblGlaveRezervacijAVANS_PARTNER_ID.AsInteger := Sif;
      edPlacilaPlacnikNaziv.Text := Naz;

    end;
end;

procedure TdlgRezervacije.btPosiljDokNastClick(Sender: TObject);
begin
  if not Assigned(dlgRezerv_dokNast)
    then dlgRezerv_dokNast := TdlgRezerv_dokNast.Create(Self);
  dlgRezerv_dokNast.PageControl1.ActivePage := dlgRezerv_dokNast.tsPE;
  dlgRezerv_dokNast.pVirDok := 1; // Prikazuje samo nastavitve za rezervacije
  dlgRezerv_dokNast.ShowModal;
end;

procedure TdlgRezervacije.btPosiljDokPonoviClick(Sender: TObject);
var msg, naziv: string;
    posiljDokAi, status, rec: Integer;
begin
  if (grdPosiljDokPoslano_tv.DataController.RecordCount = 0) or
     (grdPosiljDokPoslano_tv.Controller.SelectedRowCount = 0) then
    Exit;

  rec := grdPosiljDokPoslano_tv.Controller.SelectedRecords[0].RecordIndex;
  if VarIsNull(grdPosiljDokPoslano_tv.DataController.Values[rec, grdPosiljDokPoslano_tvREZERV_POSILJ_DOK_AI.Index]) then
    Exit;

  posiljDokAi := grdPosiljDokPoslano_tv.DataController.Values[rec, grdPosiljDokPoslano_tvREZERV_POSILJ_DOK_AI.Index];
  status := StrToIntDef(VarToStr(grdPosiljDokPoslano_tv.DataController.Values[rec, grdPosiljDokPoslano_tvSTATUS.Index]), 0);
  naziv := VarToStr(grdPosiljDokPoslano_tv.DataController.Values[rec, grdPosiljDokPoslano_tvSUBJECT.Index]);
  if status < 2
    then msg := 'Ali ste preprièani, da želite poslati sporoèilo'
    else msg := 'Ali ste preprièani, da želite ponovno poslati sporoèilo';

  if (MessageDlg(msg + ' ' + naziv + '?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    GetDlgRezervDok;
    dlgRezerv_dok.RezId := dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger;
    dlgRezerv_dok.PogId := 0;
    dlgRezerv_dok.cbDokAktualni.Checked := cbDokAktualni.Checked;
    dlgRezerv_dok.PosljiEmailDokumentacije(posiljDokAi, False, '');
    dmRezervDokumenti.PripraviPregledPoslanihMailov(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger);
  end;
end;

procedure TdlgRezervacije.btPosiljDokVsebinaClick(Sender: TObject);
begin
  OdpriOknoZaPosiljanjeDok(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger, 2, '');
end;

procedure TdlgRezervacije.btnBrowse1Clic(Sender: TObject);
var
  PotW : string;
begin
  PotW := dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_1.AsString;
  if dmGlaveRezervacij.PodajImeDoc(IntToStr(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger)+'_1', PotW) then begin
    if dmGlaveRezervacij.tblGlaveRezervacij.State=dsBrowse then
      dmGlaveRezervacij.tblGlaveRezervacij.Edit;
    dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_1.AsString := PotW;
  end;
end;

procedure TdlgRezervacije.btnBrowse2Click(Sender: TObject);
var
  PotW : string;
begin
  PotW := dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_2.AsString;
  if dmGlaveRezervacij.PodajImeDoc(IntToStr(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger)+'_2', PotW) then begin
    if dmGlaveRezervacij.tblGlaveRezervacij.State=dsBrowse then
      dmGlaveRezervacij.tblGlaveRezervacij.Edit;
    dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_2.AsString := PotW;
  end;
end;

procedure TdlgRezervacije.btnBrowse3Click(Sender: TObject);
var
  PotW : string;
begin
  PotW := dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_3.AsString;
  if dmGlaveRezervacij.PodajImeDoc(IntToStr(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger)+'_3', PotW) then begin
    if dmGlaveRezervacij.tblGlaveRezervacij.State=dsBrowse then
      dmGlaveRezervacij.tblGlaveRezervacij.Edit;
    dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_3.AsString := PotW;
  end;
end;

procedure TdlgRezervacije.btnBrowse4Click(Sender: TObject);
var
  PotW : string;
begin
  PotW := dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_4.AsString;
  if dmGlaveRezervacij.PodajImeDoc(IntToStr(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger)+'_4', PotW) then begin
    if dmGlaveRezervacij.tblGlaveRezervacij.State=dsBrowse then
      dmGlaveRezervacij.tblGlaveRezervacij.Edit;
    dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_4.AsString := PotW;
  end;
end;

procedure TdlgRezervacije.btnBrowse5Click(Sender: TObject);
var
  PotW : string;
begin
  PotW := dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_5.AsString;
  if dmGlaveRezervacij.PodajImeDoc(IntToStr(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger)+'_5', PotW) then begin
    if dmGlaveRezervacij.tblGlaveRezervacij.State=dsBrowse then
      dmGlaveRezervacij.tblGlaveRezervacij.Edit;
    dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_5.AsString := PotW;
  end;
end;

procedure TdlgRezervacije.btnBrowse6Click(Sender: TObject);
var
  PotW : string;
begin
  PotW := dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_6.AsString;
  if dmGlaveRezervacij.PodajImeDoc(IntToStr(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger)+'_6', PotW) then begin
    if dmGlaveRezervacij.tblGlaveRezervacij.State=dsBrowse then
      dmGlaveRezervacij.tblGlaveRezervacij.Edit;
    dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_6.AsString := PotW;
  end;
end;

procedure TdlgRezervacije.PripraviInPosljiMail(PotW : string);
var
  Naziv_OS,Oddelek_OS,Tel_OS,Fax_OS,Email_OS, Titula,Nagovor : string;
  JS : integer;
begin
  if PotW = '' then begin
    MessageDlg(PrevedenTekst('Dokument ni podan!'),mtError,[mbOk],0);
    Exit;
  end;

  with dmGlaveRezervacij.tblGlaveRezervacij do
    if State<>dsBrowse then begin
      Post;
      dlgRezervacije.btnCancel.Enabled := False;
    end;

  PodajPodatkeIzDrzave(dmGlaveRezervacij.tblGlaveRezervacijDRZAVA_ID.AsInteger,
                       dmGlaveRezervacij.tblGlaveRezervacijSPOL.AsString,
                       JS,Titula,Nagovor);

  if PodatkiOsebja(AppGlob.Uporabnik, Naziv_OS,Oddelek_OS,Tel_OS,Fax_OS,Email_OS) then begin

    if Email_OS = '' then begin
      MessageDlg(PrevedenTekst('Elektronski naslov rezervatorja ni podan!'),mtError,[mbOk],0);
      Exit;
    end;

    if dmGlaveRezervacij.tblGlaveRezervacijEMAIL.AsString = '' then begin
      MessageDlg(PrevedenTekst('Elektronski naslov gosta ni podan!'),mtError,[mbOk],0);
      Exit;
    end;


    if (MessageDlg(PrevedenTekst('Pošlji dokument prek elektronske pošte'),mtConfirmation, [mbYes, mbNo], 0) = mrYes) then begin

      if dmDolocila.PosliMail_html(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger, JS,
                                Naziv_OS, Email_OS, dmGlaveRezervacij.tblGlaveRezervacijEMAIL.AsString, PotW) then

        dlgRezervacije.btnCancel.Enabled := False;

        dmKronologija.VpisiKronologijo(dmGlaveRezervacij.tblGlaveRezervacijOBRAT_ID.AsInteger,AppGlob.Uporabnik,Now,
                         'POŠILJANJE DOKUMENTA REZERVACIJE - REZ:'+
                         IntToStr(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger)+
                         ' - '     + dmGlaveRezervacij.tblGlaveRezervacijNAZIV_OSEBA.AsString +
                         ' - DOK:' + ExtractFileName(PotW) +
                         ' - email:'+dmGlaveRezervacij.tblGlaveRezervacijEMAIL.AsString);
    end;
  end;

end;

procedure TdlgRezervacije.btnDokPripni1Click(Sender: TObject);
var
  pot, filename_dok, new_filename_dok, path_filename_dok: string;
  recID, i: Integer;
  Ok, Retry, IdiVen: Boolean;
begin
//  if dmGlaveRezervacij.PodajImeDoc(IntToStr(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger), pot) then
//  begin
//    // Najrej naredimo kontrolo èe dokument obstaja (file siste, in tabela)

  if dmGlaveRezervacij.OpenDoc.Execute AND (Length(dmGlaveRezervacij.OpenDoc.FileName)<>0) then
  begin

    filename_dok := ExtractFileName(dmGlaveRezervacij.OpenDoc.FileName);
    // Novo ime dokumenta z prilepljeno številko rezervacija
    new_filename_dok := Copy(filename_dok,1,Pos('.',filename_dok) - 1) +
                          '_' + dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsString +
                          ExtractFileExt(dmGlaveRezervacij.OpenDoc.FileName);

//    path_filename_dok := PotDokumentiWord_prm +
//                          Copy(filename_dok,1,Pos('.',filename_dok) - 1) +
//                          '_' + dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsString +
//                          ExtractFileExt(dmGlaveRezervacij.OpenDoc.FileName);
    path_filename_dok := PotDokumentiWord_prm + new_filename_dok;

    // Èe file že obstaja ga preimenujem
    if FileExists(path_filename_dok) then begin
      RenameFile(path_filename_dok,
                 PotDokumentiWord_prm +
                  Copy(filename_dok, 1, Pos('.',filename_dok)-1) +
                  '_' + dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsString +
                  '_' + FormatDateTime('dd-mm-yyyy-hh-nn-ss',Now) + ExtractFileExt(dmGlaveRezervacij.OpenDoc.FileName)
                );
    end;

    // Dejansko izvedemo kopiranje izbranega dokumenta v mapo z lastnimi dokumenti in novim imenom
    Retry := False;
    IdiVen := False;
    Ok := False;

    repeat
      if BrisiDokumenti_prm then
        Ok := RenameFile(dmGlaveRezervacij.OpenDoc.FileName, path_filename_dok)
      else
        Ok := CopyFile(Pchar(dmGlaveRezervacij.OpenDoc.FileName), Pchar(path_filename_dok), false);

      if Ok then begin
        IdiVen := true;
      end
      else begin
        Retry := true;
        IdiVen := MessageDlg(PrevedenTekst('Pri prenosu dokumenta je prišlo do napake! Preveri ali je izvorni dokument odprt.'+ sLineBreak + sLineBreak +
                                           'Ponovim postopek?'),mtConfirmation, [mbYes, mbNo], 0) <> mrYes;
      end;
    until IdiVen;

    if Ok then
    begin
      // Kontrola èe zapis dokumenta že obstaja v bazi
      dmSQL.Query('SELECT DOKUMENT_AI FROM REZERV_DOKUMENTI WHERE REZERVACIJA_ID = ' + dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsString +
                  ' AND TIP_DOKUMENT = ' + QuotedStr('DOK') +
                  //' AND POT_DOKUMENT = ' + QuotedStr(filename_dok)
                  ' AND POT_DOKUMENT = ' + QuotedStr(new_filename_dok)
                  , 'DBRECEPC');
      if not dmSQL.Prazno then
      begin
        dmSQL.Exec('UPDATE REZERV_DOKUMENTI SET OSEBA_ID = '+IntToStr(AppGlob.Uporabnik) +
                   ', DATUM_DOKUMENTA = ' + FormatSQLDateTime(Now) +
                   ', DATUM_POSLAN = NULL ' +
                   ', STATUS = 1 ' +
                   'WHERE REZERVACIJA_ID = ' + dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsString +
                   ' AND TIP_DOKUMENT = ' + QuotedStr('DOK') +
//                   ' AND POT_DOKUMENT = ' + QuotedStr(filename_dok)
                   ' AND POT_DOKUMENT = ' + QuotedStr(new_filename_dok)
                   , 'DBRECEPC');
        dmKronologija.VpisiKronologijo(dmGlaveRezervacij.tblGlaveRezervacijOBRAT_ID.AsInteger,
                                       AppGlob.Uporabnik, Now,
                                       'POSODABLJANJE LASTNEGA DOKUMENTA - REZ:'+
//                                       dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsString + ' - DOK:' + filename_dok);
                                        dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsString + ' - DOK:' + new_filename_dok);
        // Osvežimo grid
        dmRezervDokumenti.PripraviPregledDokumentov(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger, cbDokAktualni.Checked);
        // Izberimo dodani dokument na gridu
        for i := 0 to grdDok1Dokumenti_tv.DataController.RecordCount - 1 do
        begin
          //if (grdDok1Dokumenti_tv.DataController.Values[i, grdDok1Dokumenti_tvPOT_DOKUMENT.Index] = filename_dok) then
          if (grdDok1Dokumenti_tv.DataController.Values[i, grdDok1Dokumenti_tvPOT_DOKUMENT.Index] = new_filename_dok) then
          begin
            grdDok1Dokumenti_tv.DataController.SelectRows(i,i);
            Break;
          end;
        end;
      end else
      begin

        // ID dokumenta
        if MsSql
        then dmSQL.Query('SELECT NEXT VALUE FOR REZERV_DOKUMENTI_SEQ', 'DBRECEPC')
        else dmSQL.Query('SELECT REZERV_DOKUMENTI_SEQ.NEXTVAL FROM DUAL', 'DBRECEPC');
        if not dmSQL.Prazno then recID := dmSQL.SQL.Fields[0].AsInteger;

        // Shranimo lasten dokument v bazo
        dmRezervDokumenti.sqlRezDok.Insert;
        dmRezervDokumenti.sqlRezDokDOKUMENT_AI.AsInteger := recID;
        dmRezervDokumenti.sqlRezDokREZERVACIJA_ID.AsInteger := dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger;
        dmRezervDokumenti.sqlRezDokPOGODBA_ID.AsInteger := 0;
        dmRezervDokumenti.sqlRezDokTIP_DOKUMENT.AsString := 'DOK';
//        dmRezervDokumenti.sqlRezDokPOT_DOKUMENT.AsString := filename_dok;
        dmRezervDokumenti.sqlRezDokPOT_DOKUMENT.AsString := new_filename_dok;
        dmRezervDokumenti.sqlRezDokVERZIJA.AsString := '';
        dmRezervDokumenti.sqlRezDokOSEBA_ID.AsInteger := AppGlob.Uporabnik;
        dmRezervDokumenti.sqlRezDokJEZIKOVNA_SKUPINA.AsInteger := 0;
        dmRezervDokumenti.sqlRezDokDATUM_DOKUMENTA.AsDateTime := Now;
    //    dmRezervDokumenti.sqlRezDokVSEBINA.AsWideString := '';
        dmRezervDokumenti.sqlRezDokSTATUS.AsInteger := 1;
        dmRezervDokumenti.sqlRezDok.Post;
        // Osvežimo grid
        dmRezervDokumenti.PripraviPregledDokumentov(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger, cbDokAktualni.Checked);
        // Izberimo dodani dokument na gridu
        for i := 0 to grdDok1Dokumenti_tv.DataController.RecordCount - 1 do
        begin
          //if (grdDok1Dokumenti_tv.DataController.Values[i, grdDok1Dokumenti_tvPOT_DOKUMENT.Index] = filename_dok) then
          if (grdDok1Dokumenti_tv.DataController.Values[i, grdDok1Dokumenti_tvPOT_DOKUMENT.Index] = new_filename_dok) then
          begin
            grdDok1Dokumenti_tv.DataController.SelectRows(i,i);
            Break;
          end;
        end;
        dmKronologija.VpisiKronologijo(dmGlaveRezervacij.tblGlaveRezervacijOBRAT_ID.AsInteger,
                               AppGlob.Uporabnik, Now,
                               'DODAJANJE LASTNEGA DOKUMENTA - REZ:'+
//                               dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsString + ' - DOK:' + filename_dok);
                               dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsString + ' - DOK:' + new_filename_dok);
      end;
    end;
  end;
//  end;
end;

procedure TdlgRezervacije.btnDokPripniClick(Sender: TObject);
var
  PotW : string;
  OK : boolean;
begin
//  Pripni dokumet
  OK := false;
  if dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_1.AsString = '' then begin
    PotW := dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_1.AsString;
    if dmGlaveRezervacij.PodajImeDoc(IntToStr(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger)+'_1', PotW) then begin
      if dmGlaveRezervacij.tblGlaveRezervacij.State=dsBrowse then
        dmGlaveRezervacij.tblGlaveRezervacij.Edit;
      dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_1.AsString := PotW;
      OK := true;
    end;
  end
  else if dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_2.AsString = '' then begin
    PotW := dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_2.AsString;
    if dmGlaveRezervacij.PodajImeDoc(IntToStr(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger)+'_2', PotW) then begin
      if dmGlaveRezervacij.tblGlaveRezervacij.State=dsBrowse then
        dmGlaveRezervacij.tblGlaveRezervacij.Edit;
      dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_2.AsString := PotW;
      OK := true;
    end;
  end
  else if dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_3.AsString = '' then begin
    PotW := dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_3.AsString;
    if dmGlaveRezervacij.PodajImeDoc(IntToStr(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger)+'_3', PotW) then begin
      if dmGlaveRezervacij.tblGlaveRezervacij.State=dsBrowse then
        dmGlaveRezervacij.tblGlaveRezervacij.Edit;
      dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_3.AsString := PotW;
      OK := true;
    end;
  end
  else if dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_4.AsString = '' then begin
    PotW := dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_4.AsString;
    if dmGlaveRezervacij.PodajImeDoc(IntToStr(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger)+'_4', PotW) then begin
      if dmGlaveRezervacij.tblGlaveRezervacij.State=dsBrowse then
        dmGlaveRezervacij.tblGlaveRezervacij.Edit;
      dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_4.AsString := PotW;
      OK := true;
    end;
  end
  else if dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_5.AsString = '' then begin
    PotW := dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_5.AsString;
    if dmGlaveRezervacij.PodajImeDoc(IntToStr(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger)+'_5', PotW) then begin
      if dmGlaveRezervacij.tblGlaveRezervacij.State=dsBrowse then
        dmGlaveRezervacij.tblGlaveRezervacij.Edit;
      dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_5.AsString := PotW;
      OK := true;
    end;
  end
  else if dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_6.AsString = '' then begin
    PotW := dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_6.AsString;
    if dmGlaveRezervacij.PodajImeDoc(IntToStr(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger)+'_6', PotW) then begin
      if dmGlaveRezervacij.tblGlaveRezervacij.State=dsBrowse then
        dmGlaveRezervacij.tblGlaveRezervacij.Edit;
      dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_6.AsString := PotW;
      OK := true;
    end;
  end;

  if OK then
    dmKronologija.VpisiKronologijo(dmGlaveRezervacij.tblGlaveRezervacijOBRAT_ID.AsInteger,AppGlob.Uporabnik,Now,
                     'PRIPETI DOKUMENT REZERVACIJE - REZ:'+
                     IntToStr(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger)+
                     ' - '     + dmGlaveRezervacij.tblGlaveRezervacijNAZIV_OSEBA.AsString +
                     ' - DOK:' + ExtractFileName(PotW));

end;

procedure TdlgRezervacije.btnDokOst1Click(Sender: TObject);
begin
  OdpriOknoZaPosiljanjeDok(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger, 0, 'OST');
end;

procedure TdlgRezervacije.btnDokOstClick(Sender: TObject);
begin
  dlgRezervacije.btnCancel.Enabled := False;
  dmDolocila.IzpisVWord(2,0, false,false);
end;

procedure TdlgRezervacije.btnDokPolClick(Sender: TObject);
begin
  dmDolocila.IzpisPoloznice(1, false);
end;

procedure TdlgRezervacije.btnDokPon1Click(Sender: TObject);
begin
  OdpriOknoZaPosiljanjeDok(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger, 0, 'PON');
end;

procedure TdlgRezervacije.OdpriOknoZaPosiljanjeDok(rezid: Integer; pTipOkna: Byte; predpona: string);
begin
  OdpriOknoZaPosiljanjeDok(rezid, pTipOkna, predpona, 0);
end;

procedure TdlgRezervacije.OdpriOknoZaPosiljanjeDok(rezid: Integer; pTipOkna: Byte; predpona: string; pTipPosiljanja: Byte);
var i: Integer;
begin
  GetDlgRezervDok;

  // Shranimo rezervacijo
  if ((pTipOkna = 0) or // Priprava dokumenta
     ( pTipOkna = 1)) and // Pošiljanje maila
     (dmGlaveRezervacij.tblGlaveRezervacij.State in [dsInsert,dsEdit])
  then dmGlaveRezervacij.tblGlaveRezervacij.Post;

  dlgRezerv_dok.RezId := rezid;
  dlgRezerv_dok.PogId := 0;
  dlgRezerv_dok.Predpona := predpona;
  dlgRezerv_dok.TipOkna := pTipOkna;
  dlgRezerv_dok.TrenutniObrat := dmGlaveRezervacij.tblGlaveRezervacijOBRAT_ID.AsInteger;
  dlgRezerv_dok.TipPosiljanja := pTipPosiljanja;
  dlgRezerv_dok.pVirDok := 1; // Rezervacija

  // Èe želimo pripraviti mail pošljemo oknu izbran dokument, da ga leta lahko oznaèi
  if Assigned(dlgRezerv_dok.PredIzbraniDokumenti)
    then dlgRezerv_dok.PredIzbraniDokumenti.Clear
    else dlgRezerv_dok.PredIzbraniDokumenti := TStringList.Create;

//  dlgRezerv_dok.PredIzbraniDokumenti := '';
  if (pTipOkna = 1) and (grdDok1Dokumenti_tv.Controller.SelectedRowCount > 0) then
  begin
    for i := 0 to grdDok1Dokumenti_tv.Controller.SelectedRowCount - 1 do
    begin
      dlgRezerv_dok.PredIzbraniDokumenti.Add(grdDok1Dokumenti_tv.DataController.Values[grdDok1Dokumenti_tv.Controller.SelectedRecords[i].RecordIndex, grdDok1Dokumenti_tvPOT_DOKUMENT.Index]);
//      DodajPredIzbraniDokument
    end;
  end;
//    then dlgRezerv_dok.PredIzbraniDokumenti := grdDok1Dokumenti_tv.DataController.Values[grdDok1Dokumenti_tv.Controller.SelectedRows[0].Index, grdDok1Dokumenti_tvPOT_DOKUMENT.Index]
//    else dlgRezerv_dok.PredIzbraniDokumenti := '';

//  dlgRezerv_dok.PrivzetaJS := 0;
  if dmGlaveRezervacij.tblGlaveRezervacijJEZIK_SK.AsInteger > 0  // Izbrana je jezikovna skupina na rezervaciji
    then dlgRezerv_dok.PrivzetaJS := dmGlaveRezervacij.tblGlaveRezervacijJEZIK_SK.AsInteger
  else
  begin
    // Èe ni izbrana jo dobimo iz države
    dmSQL.Query('SELECT PRIVZET_JEZIK_SK FROM DRZAVA WHERE DRZAVA_ID = '+ dmGlaveRezervacij.tblGlaveRezervacijDRZAVA_ID.AsString, 'DBRECEPC');
    dlgRezerv_dok.PrivzetaJS := dmSQL.SQL.Fields[0].AsInteger;
  end;

//  dlgRezerv_dok.GostID := dmGlaveRezervacij.SifraGosta;
  dlgRezerv_dok.ShowModal;

//  if dlgRezerv_dok.ModalResult = mrOk then
//  begin
    // Osveži grid
    if pTipOkna = 0 then // Z dokumenti
    begin
      if (dlgRezerv_dok.PredIzbraniDokumenti.Count > 0) and (dlgRezerv_dok.PredIzbraniDokumenti[0] <> '') then
      begin
        dmRezervDokumenti.PripraviPregledDokumentov(rezid, cbDokAktualni.Checked);
        // Oznaèim dokument, ki smo ga skreirali
        grdDok1Dokumenti_tv.Controller.ClearSelection;
        if (grdDok1Dokumenti_tv.DataController.RecordCount > 0) then
        begin
          for i := 0 to grdDok1Dokumenti_tv.DataController.RecordCount - 1 do
          begin
            if (dlgRezerv_dok.PredIzbraniDokumenti[0] = grdDok1Dokumenti_tv.DataController.Values[i, grdDok1Dokumenti_tvPOT_DOKUMENT.Index]) then
            begin
              grdDok1Dokumenti_tv.DataController.SelectRows(i,i);
            end;
          end;
        end;
      end;
    end
    else if pTipOkna = 1 then  // Z dokumenti in poslanim
    begin
      if dlgRezerv_dok.btOK.ModalResult = mrOk then
      begin
        dmRezervDokumenti.PripraviPregledDokumentov(rezid, cbDokAktualni.Checked);
        dmRezervDokumenti.PripraviPregledPoslanihMailov(rezid);
        if dmRezervDokumenti.sqlRezPoslano.RecordCount > 0 then
        begin
          btPosiljDokVsebina.Enabled := True;
          btPosiljDokPonovi.Enabled := True;
          btnCancel.Enabled := False;  // Disablamo gumb Preklièi, ki dejansko lahko z opozorilom izbriše rezervacijo
        end else
        begin
          btPosiljDokVsebina.Enabled := False;
          btPosiljDokPonovi.Enabled := False;
        end;
      end;
    end;
//  end;

end;

procedure TdlgRezervacije.btnDokPonClick(Sender: TObject);
begin
  dlgRezervacije.btnCancel.Enabled := False;
  dmDolocila.IzpisVWord(4,0, false,false);
end;

procedure TdlgRezervacije.btnDokPot1Click(Sender: TObject);
begin
  OdpriOknoZaPosiljanjeDok(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger, 0, 'POT');
end;

procedure TdlgRezervacije.btnDokPotClick(Sender: TObject);
begin
  dlgRezervacije.btnCancel.Enabled := False;
  dmDolocila.IzpisVWord(1,0, false,false);
end;

procedure TdlgRezervacije.btnDokStor1Click(Sender: TObject);
begin
  OdpriOknoZaPosiljanjeDok(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger, 0, 'STO');
end;

procedure TdlgRezervacije.btnDokStorClick(Sender: TObject);
begin
  dmDolocila.IzpisVWord(5,0, false,false);
end;

procedure TdlgRezervacije.btnMail1Click(Sender: TObject);
begin
  PripraviInPosljiMail(dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_1.AsString);
end;

procedure TdlgRezervacije.btnMail2Click(Sender: TObject);
begin
  PripraviInPosljiMail(dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_2.AsString);
end;

procedure TdlgRezervacije.btnMail3Click(Sender: TObject);
begin
  PripraviInPosljiMail(dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_3.AsString);
end;
procedure TdlgRezervacije.btnMail4Click(Sender: TObject);
begin
  PripraviInPosljiMail(dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_4.AsString);
end;

procedure TdlgRezervacije.btnMail5Click(Sender: TObject);
begin
  PripraviInPosljiMail(dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_5.AsString);
end;

procedure TdlgRezervacije.btnMail6Click(Sender: TObject);
begin
  PripraviInPosljiMail(dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_6.AsString);
end;

procedure TdlgRezervacije.cpKontaktniPodatkiExit(Sender: TObject);
begin
//grdDolocila.SetFocus;
end;

procedure TdlgRezervacije.cpSplosnoExit(Sender: TObject);
begin
// edoseba.SetFocus;
end;

procedure TdlgRezervacije.DbGsmExit(Sender: TObject);
var
  ok : boolean;
begin
  if (ActiveControl=btnCancel) OR (dmGlaveRezervacij.tblGlaveRezervacijTEL_GSM.AsString='') then Exit;

  dmGlaveRezervacij.tblGlaveRezervacijTEL_GSM.AsString := dmGosti.PocistiTelefon(dmGlaveRezervacij.tblGlaveRezervacijTEL_GSM.AsString, ok);
  if not ok then begin
   if DbGsm.CanFocus then
     DbGsm.setfocus;
    DbGsm.SelectAll;
  end;
end;

procedure TdlgRezervacije.DBfaxExit(Sender: TObject);
var
  ok : boolean;
begin
  if (ActiveControl=btnCancel) OR (dmGlaveRezervacij.tblGlaveRezervacijFAX.AsString='') then Exit;

  dmGlaveRezervacij.tblGlaveRezervacijFAX.AsString := dmGosti.PocistiTelefon(dmGlaveRezervacij.tblGlaveRezervacijFAX.AsString, ok);
  if not ok then begin
   if DBfax.CanFocus then
     DBfax.setfocus;
    DBfax.SelectAll;
  end;
end;

procedure TdlgRezervacije.DBEmailExit(Sender: TObject);
var
  ok,napaka : boolean;
  niz,epom, email : string;
begin
  if (ActiveControl=btnCancel) OR (dmGlaveRezervacij.tblGlaveRezervacijEMAIL.AsString='') then Exit;

  email := '';
  niz := dmGlaveRezervacij.tblGlaveRezervacijEMAIL.AsString;
  niz := TrimS(niz,';');
  while Pos(';;',niz)>0 do
    niz := Replace(niz,';;',';',false);


  napaka := false;
  repeat

    if Pos(';',niz)<>0 then
      epom := Copy(niz,1,Pos(';',niz)-1)
    else
      epom := niz;

    if Pos(';',niz)<>0 then
      niz := Copy(niz,Pos(';',niz)+1, Length(niz))
    else
      niz := '';

    if email <> '' then
      email := email + ';';

    email := email + dmGosti.PocistiEmail(epom, ok);
    if not napaka then
      napaka := not ok;

  until (niz='');

  dmGlaveRezervacij.tblGlaveRezervacijEMAIL.AsString := email;
//  dmGlaveRezervacij.tblGlaveRezervacijEMAIL.AsString := dmGosti.PocistiEmail(dmGlaveRezervacij.tblGlaveRezervacijEMAIL.AsString, ok);

  if napaka then begin
   if dbEmail.CanFocus then
     dbEmail.setfocus;
    dbEmail.SelectAll;
  end;
end;

procedure TdlgRezervacije.grdSubGostDblClick(Sender: TObject);
begin
  NapolniGostaRezervacija;
end;


//---------- DRAGON

procedure TdlgRezervacije.btnDragonNovoClick(Sender: TObject);
begin
  if frmTerminiDragon.ObdelajDragonDodaj(dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime) then begin
    frmTerminiDragon.sqlRezerv_tran.Close;
    frmTerminiDragon.sqlRezerv_tran.paramByName('Rez').AsInteger:=dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger;
    frmTerminiDragon.sqlRezerv_tran.Open;
    PodajSkupajDol_Sob_Oseb;
  end;
end;

procedure TdlgRezervacije.btnDragonVsebinaClick(Sender: TObject);
var
  KolSpremembe : integer;
begin
  KolSpremembe := frmTerminiDragon.sqlStoritev_tranSUM_KOL.AsInteger - frmTerminiDragon.sqlRezerv_tranSUM_KOL.AsInteger;

  if frmTerminiDragon.ObdelajDragonSprememba(KolSpremembe) then begin
    frmTerminiDragon.sqlRezerv_tran.Close;
    frmTerminiDragon.sqlRezerv_tran.paramByName('Rez').AsInteger:=dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger;
    frmTerminiDragon.sqlRezerv_tran.Open;
    PodajSkupajDol_Sob_Oseb;
  end;
end;

procedure TdlgRezervacije.btnDragonStornoClick(Sender: TObject);
begin
  if MessageDlg(PrevedenTekst('Storniranje DRAGON rezervacije ?'),mtConfirmation, [mbYes, mbNo], 0) = mrYes then begin
    if frmTerminiDragon.ObdelajDragonCancel then begin
      frmTerminiDragon.sqlRezerv_tran.Close;
      frmTerminiDragon.sqlRezerv_tran.paramByName('Rez').AsInteger:=dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger;
      frmTerminiDragon.sqlRezerv_tran.Open;
      PodajSkupajDol_Sob_Oseb;
    end;
  end;
end;



procedure TdlgRezervacije.ObdelajCallCenter;
var
  dmSQL1: TdmSql;
  jezik, valuta: integer;
  Call_Tel : string;
  OK : boolean;

  procedure PrikaziGosta;
  var
    Pop_id:integer;
    Pop_proc : double;
  begin
    with dmGlaveRezervacij do begin
      tblGlaveRezervacij['NAZIV_OSEBA'] := dmsql1.sql.fieldbyname('NAZIV').AsString;
      tblGlaveRezervacij['SPOL'] := dmsql1.sql.fieldbyname('SPOL').AsString;
      tblGlaveRezervacij['DRZAVA_ID'] := dmsql1.sql.fieldbyname('DRZAVA_ID').AsInteger;
      Pop_id   := dmsql1.sql.fieldbyname('POPUST_ID').AsInteger;
      Pop_proc := dmsql1.sql.fieldbyname('ODSTOTEK').AsFloat;
      tblGlaveRezervacij['NAS_ULICA'] := dmsql1.sql.fieldbyname('NAS_ULICA').AsString;
      tblGlaveRezervacij['POSTA_ID'] := dmsql1.sql.fieldbyname('NAS_POSTA').AsString;
      tblGlaveRezervacij['NAS_POSTA'] := dmsql1.sql.fieldbyname('NAS_KRAJ').AsString;
      tblGlaveRezervacij['TEL'] := dmsql1.sql.fieldbyname('TEL').AsString;
      tblGlaveRezervacij['TEL_GSM'] := dmsql1.sql.fieldbyname('TEL_GSM').AsString;
      tblGlaveRezervacij['FAX'] := dmsql1.sql.fieldbyname('FAX').AsString;
      tblGlaveRezervacij['EMAIL'] := dmsql1.sql.fieldbyname('EMAIL').AsString;
      tblGlaveRezervacij['SPOROCILA'] := dmsql1.sql.fieldbyname('SPOROCILA').AsString;
      tblGlaveRezervacij['SPOROCILA_PREK'] := dmsql1.sql.fieldbyname('SPOROCILA_PREK').AsString;
      SifraGosta := dmsql1.sql.fieldbyname('GOST_ID').AsFloat;
      dmKronologija.gdpr_gost(AppGlob.Uporabnik, SifraGosta, 1, 'HIS', c_gdrp_gost_vpogled);
      PrepisiGostPopust(SifraGosta, Pop_id, Pop_proc);
      edNazivDrzava.Text := NazivDrzave(dmGlaveRezervacij.tblGlaveRezervacijDRZAVA_ID.AsInteger,jezik,valuta);
      PrikaziCRM_HOTEL;
    end;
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
        PrikaziGosta;

    end;
  end;

  function EdiniGost : boolean;
  begin
    dmSQL1.SQL.Next;
    Result := dmSQL1.SQL.EOF;
    if Result then
      dmSQL1.SQL.First;
  end;

begin
  TestGost := False;
  OK := false;
  try
    dmSQL1 := TdmSql.Create(self);
    Call_Tel := LTrim0(LTrimS(Telefon,'+'));

    if Length(Call_Tel)>8 then
      Call_Tel := Copy(Call_Tel, Length(Call_Tel)-7, 8);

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
      dmsql1.Query('select GOST_ID, NAZIV, NAS_ULICA, NAS_POSTA, NAS_KRAJ, TEL, TEL_GSM, FAX, EMAIL, DRZAVA_ID, SPOL, POPUST_ID, ODSTOTEK, STALNOST, DAT_ROJSTVA, OPOMBA, SPOROCILA, SPOROCILA_PREK '+
                      ' from GOST '+
  //                   ' where REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(TEL,''('',''''),'')'',''''),''/'',''''),''.'',''''),'','',''''),''-'',''''),'' '',''''),''+'','''') like ''%:Tel%'''+
  //                      ' or REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(FAX,''('',''''),'')'',''''),''/'',''''),''.'',''''),'','',''''),''-'',''''),'' '',''''),''+'','''') like ''%:Tel%'''
                     ' where REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(TEL,''('',''''),'')'',''''),''/'',''''),''.'',''''),'','',''''),''-'',''''),'' '',''''),''+'','''') like ''%'+Call_Tel+'%'''+
                        ' or REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(TEL_GSM,''('',''''),'')'',''''),''/'',''''),''.'',''''),'','',''''),''-'',''''),'' '',''''),''+'','''') like ''%'+Call_Tel+'%'''+
                        ' or REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(FAX,''('',''''),'')'',''''),''/'',''''),''.'',''''),'','',''''),''-'',''''),'' '',''''),''+'','''') like ''%'+Call_Tel+'%'''
                     , 'dbRecepc');
      if not dmsql1.Prazno then begin

        if ( (Pos(Call_Tel, dmsql1.sql.FieldByName('TEL').AsString) <> 0) OR
             (Pos(Call_Tel, dmsql1.sql.FieldByName('TEL_GSM').AsString) <> 0) OR
             (Pos(Call_Tel, dmsql1.sql.FieldByName('FAX').AsString) <> 0)) AND EdiniGost then

          PrikaziGosta
        else
          IzbiraGostaIzSeznamaTEL;
      end
      else begin
        MessageDlg(PrevedenTekst('Iskana telefonska številka ni vpisana v seznamu gostov!'), mtWarning, [mbOK], 0);
      end;
    end;

  finally
    dmSQL1.Free;
    dmSQL1 := nil;
  end;
end;


procedure TdlgRezervacije.btnTelClick(Sender: TObject);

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
//      VpisiCallCenter_log;
    //end;
  end;

  procedure PrecitajSaleForce;
  var
    SalesforceIduporabnika : string;
    rezultat : GetLastRsTp;
    OK : boolean;
  begin
    SalesforceIduporabnika := AppGlob.UporabniskoIme + SalesForceDomena_prm;
    try
      OK := false;
      repeat
        rezultat := uServiceProvider.ClientSvc.Service.SfGetLast(SalesforceIduporabnika);
        OK := rezultat.Success; //  .fault = '';

        if OK then begin
          Telefon := rezultat.PhoneNumber;

          if rezultat.ROSGostId<>'' then
            try
              ID_Gosta_tel := StrToFloat(rezultat.ROSGostId);
            except
            end;

//          if Telefon<>'' then
//            VpisiCallCenter_log
//          else
          if Telefon='' then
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

begin
  Telefon := '';
  ID_Gosta_tel := 0;

  if SalesForce_prm then
    PrecitajSaleForce
  else
    PrecitajTEL;

  if Telefon<>'' then
    ObdelajCallCenter;
end;

procedure TdlgRezervacije.grdAlarmiDblClick(Sender: TObject);
begin
  if (dmGlaveRezervacij.sqlRezerv_alarmi.Eof and dmGlaveRezervacij.sqlRezerv_alarmi.Bof) then
    btnNovoAlarmi.Click
  else
    btnVsebinaAlarmi.click;
end;

procedure TdlgRezervacije.btnNovoAlarmiClick(Sender: TObject);
var
  Email : string;
begin
  EmailOsebja(AppGlob.Uporabnik, Email);

  dmGlaveRezervacij.sqlRezerv_alarmi.Insert;
  dmGlaveRezervacij.sqlRezerv_alarmiREZERVACIJA_ID.AsInteger := dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger;
  dmGlaveRezervacij.sqlRezerv_alarmiDATUM.AsDateTime := Now;
  dmGlaveRezervacij.sqlRezerv_alarmiOSEBA_ID.AsInteger := AppGlob.Uporabnik;//  TekocaOseba; // marjan 11.09.2018 globals.tekocaoseba iz form recpmain hotel ni bila vidna !
  if Email <> '' then
    dmGlaveRezervacij.sqlRezerv_alarmiPREJEMNIK.AsString := Email;

  if dlgRezerv_Alarmi.ShowModal = mrOk then begin
    dmGlaveRezervacij.sqlRezerv_alarmi.Post;
    dmGlaveRezervacij.sqlRezerv_alarmi.Close;
    dmGlaveRezervacij.sqlRezerv_alarmi.Open;
  end
  else
    dmGlaveRezervacij.sqlRezerv_alarmi.Cancel;

end;

procedure TdlgRezervacije.btnVsebGostClick(Sender: TObject);
begin
  ObdelajVsebinaGostov;
end;

procedure TdlgRezervacije.btnVsebinaAlarmiClick(Sender: TObject);
begin
  dmGlaveRezervacij.sqlRezerv_alarmi.Edit;

  if dlgRezerv_Alarmi.ShowModal = mrOk then begin
    dmGlaveRezervacij.sqlRezerv_alarmi.Post;
    dmGlaveRezervacij.sqlRezerv_alarmi.Close;
    dmGlaveRezervacij.sqlRezerv_alarmi.Open;
  end
  else
    dmGlaveRezervacij.sqlRezerv_alarmi.Cancel;
end;

procedure TdlgRezervacije.btnStornoAlarmiClick(Sender: TObject);
begin
  if not (dmGlaveRezervacij.sqlRezerv_alarmi.Eof and dmGlaveRezervacij.sqlRezerv_alarmi.Bof) then
    if MessageDlg(PrevedenTekst('Potrdi brisanje izbranega alarma?'),mtConfirmation, [mbYes, mbNo], 0) = mrYes then begin
      dmGlaveRezervacij.sqlRezerv_alarmi.Edit;
      dmGlaveRezervacij.sqlRezerv_alarmiSTATUS.AsString := 'S';
      dmGlaveRezervacij.sqlRezerv_alarmi.Post;
      dmGlaveRezervacij.sqlRezerv_alarmi.Close;
      dmGlaveRezervacij.sqlRezerv_alarmi.Open;
    end;
end;

procedure TdlgRezervacije.cbJezikSkupinaExit(Sender: TObject);
begin
// if grdDolocila.CanFocus then
//   grdDolocila.SetFocus;
end;

procedure TdlgRezervacije.cpAlarmiCollapse(Sender: TObject);
begin
  Postavi_Info_alarmi;
  OsveziCategoryPanele;
end;

procedure TdlgRezervacije.cpAlarmiExpand(Sender: TObject);
begin
  Postavi_Info_alarmi;
  OsveziCategoryPanele;
end;

procedure TdlgRezervacije.cpDokumentCollapse(Sender: TObject);
begin
  Postavi_Info_dokument;
  OsveziCategoryPanele;
end;

procedure TdlgRezervacije.cpDokumentExpand(Sender: TObject);
begin
  Postavi_Info_dokument;
  OsveziCategoryPanele;
end;

procedure TdlgRezervacije.cpDolocilaCollapse(Sender: TObject);
begin
  cpDolocila.Expand;
  OsveziCategoryPanele;
end;

procedure TdlgRezervacije.cpDolocilaEnter(Sender: TObject);
begin
  with dmGlaveRezervacij.tblGlaveRezervacij do
    if State<>dsBrowse then begin
      Post;
      if not dmGlaveRezervacij.JeIzPonudbe then
        btnCancel.Enabled := False;
    end;
end;

procedure TdlgRezervacije.cpGostiCollapse(Sender: TObject);
begin
  Postavi_Info_gosti;
  OsveziCategoryPanele;
end;

procedure TdlgRezervacije.cpGostiEnter(Sender: TObject);
begin
  gostiFokusirani := True;
  // Sproži CustomDrawCell event na TableView-u
  grd_TV_GostiSobe.Invalidate();
  grd_TV_GostiGosti.Invalidate();
end;

procedure TdlgRezervacije.cpGostiExit(Sender: TObject);
begin
  gostiFokusirani := False;
  // Sproži CustomDrawCell event na TableView-u
  grd_TV_GostiSobe.Invalidate();
  grd_TV_GostiGosti.Invalidate();
  grdSubGost1.Visible := false;
end;

procedure TdlgRezervacije.cpGostiExpand(Sender: TObject);
begin
  Postavi_Info_gosti;
  OsveziCategoryPanele;
end;

procedure TdlgRezervacije.cpKontaktCollapse(Sender: TObject);
begin
//  cpKontakt.Expand;
  Postavi_Info_kontakt;
  OsveziCategoryPanele;
end;

procedure TdlgRezervacije.cpKontaktExpand(Sender: TObject);
begin
  Postavi_Info_kontakt;
  OsveziCategoryPanele;
end;

procedure TdlgRezervacije.PripraviKronologijo;
var
  Niz : string;
begin
  Niz := '';

  if not cbAllKronolog.Checked then
    Niz := Niz + '%DOKUMENT';

  Niz := Niz + '%REZ:' + IntToStr(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger) + '%';

//  if not cbAllKronolog.Checked then
//    Niz := Niz + 'DOKUMENT%';

  sqlKronolog.Close;
  sqlKronolog.paramByName('Dat_Od').AsDateTime := dmGlaveRezervacij.tblGlaveRezervacijDAT_REZERVACIJA.AsDateTime;
  sqlKronolog.paramByName('Naz').AsString := Niz;
  sqlKronolog.Open;
end;

procedure TdlgRezervacije.cbAllKronologClick(Sender: TObject);
begin
  PripraviKronologijo;
end;

procedure TdlgRezervacije.cbDokAktualniPropertiesChange(Sender: TObject);
begin
  dmRezervDokumenti.PripraviPregledDokumentov(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger, cbDokAktualni.Checked);
end;

procedure TdlgRezervacije.cpDodatnoCollapse(Sender: TObject);
begin
  Postavi_Info_dodatno;
  OsveziCategoryPanele;
end;

procedure TdlgRezervacije.cpDodatnoExpand(Sender: TObject);
begin
  Postavi_Info_dodatno;
  OsveziCategoryPanele;
end;

procedure TdlgRezervacije.cpKronologijaExpand(Sender: TObject);
begin
  PripraviKronologijo;
  OsveziCategoryPanele;
end;

procedure TdlgRezervacije.cpNapotnicaCollapse(Sender: TObject);
begin
  OsveziCategoryPanele;
end;

procedure TdlgRezervacije.cpNapotnicaExpand(Sender: TObject);
begin
  OsveziCategoryPanele;
end;

procedure TdlgRezervacije.cpPlacilaCollapse(Sender: TObject);
begin
  Postavi_Info_placil;
  OsveziCategoryPanele;
end;

procedure TdlgRezervacije.cpPlacilaEnter(Sender: TObject);
begin
  with dmGlaveRezervacij.tblGlaveRezervacij do
    if State<>dsBrowse then begin
      Post;
      if not dmGlaveRezervacij.JeIzPonudbe then
        btnCancel.Enabled := False;
    end;
end;

procedure TdlgRezervacije.cpPlacilaExpand(Sender: TObject);
begin
  Postavi_Info_placil;
  OsveziCategoryPanele;
end;

procedure TdlgRezervacije.cpPopustCollapse(Sender: TObject);
begin
  Postavi_Info_popust;
  OsveziCategoryPanele;
end;

procedure TdlgRezervacije.cpPopustEnter(Sender: TObject);
begin
  with dmGlaveRezervacij.tblGlaveRezervacij do
    if State<>dsBrowse then begin
      Post;
      if not dmGlaveRezervacij.JeIzPonudbe then
        btnCancel.Enabled := False;
    end;
end;

procedure TdlgRezervacije.cpPopustExpand(Sender: TObject);
begin
  Postavi_Info_popust;
  OsveziCategoryPanele;
end;

procedure TdlgRezervacije.cpSplosnoCollapse(Sender: TObject);
begin
//  cpSplosno.Expand;
  Postavi_Info_splosno;
  OsveziCategoryPanele;
end;

procedure TdlgRezervacije.cpSplosnoExpand(Sender: TObject);
begin
  Postavi_Info_splosno;
  OsveziCategoryPanele;
end;

procedure TdlgRezervacije.edZnes_avansKeyDown(Sender: TObject; var Key: Word;
    Shift: TShiftState);

  procedure IzracunZnesekAvansa;
  var
    V : integer;
  begin
    if DnevneCene_prm then
      dmGlaveRezervacij.tblGlaveRezervacijZNES_AVANS.AsFloat :=
          RoundTo( dmDolocila.VrednostRezervacije(dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger,0, 0, '*', V) *
                   dmGlaveRezervacij.tblGlaveRezervacijPROC_AVANS.AsFloat / 100,
                   -2)
    else
      dmGlaveRezervacij.tblGlaveRezervacijZNES_AVANS.AsFloat :=
          RoundTo( dmDolocila.PodajVrednostRezervacije(dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger,0, 0,0,0, V, -1) *
                   dmGlaveRezervacij.tblGlaveRezervacijPROC_AVANS.AsFloat / 100,
                   -2);
  end;

begin
  if (Key = VK_F2) AND cbProcAvans.Visible AND edZnes_Avans.Visible then
    begin
      if MessageDlg(PrevedenTekst('Potrdi izraèun vrednosti avansa?'),mtConfirmation, [mbYes, mbNo], 0) = mrYes then
        IzracunZnesekAvansa;
      Key := 0;
    end;
end;

procedure TdlgRezervacije.SpeedButton1Click(Sender: TObject);
begin
  if cpAlarmi.Height < 400 then
  begin
    cpAlarmi.Height := cpAlarmi.Height + 10;
    OsveziCategoryPanele;
  end;
end;

procedure TdlgRezervacije.SpeedButton2Click(Sender: TObject);
begin
  if cpAlarmi.Height > 140 then
  begin
    cpAlarmi.Height := cpAlarmi.Height - 10;
    OsveziCategoryPanele;
  end;
end;

procedure TdlgRezervacije.btGostiDodajClick(Sender: TObject);
var
  sqChkDol, sqChkGost: TdmSQL;
  priimek, ime, spol, tip_os_dok, id_os_dok: string;
  dat_roj: TDateTime;
  drzava_id, pos: Integer;
  naziv: string;
  fnd: Boolean;
begin
  if dmGlaveRezervacij.sqlRezerv_gosti.State in [dsInsert, dsEdit]
    then dmGlaveRezervacij.sqlRezerv_gosti.Post;

  // Init
  fnd := False;
  priimek := '';
  ime := '';
  spol := '';
  tip_os_dok := '';
  id_os_dok := '';
  dat_roj := nullDate;
  drzava_id := 0;

  if dmGlaveRezervacij.sqlRezerv_gosti.RecordCount = 0 then
  begin
    // Èe še ni zapisa in èe obstaja samo eno doloèilo z nastavljenim gostom prenesemo gosta iz doloèila
    sqChkDol := TdmSQL.Create(nil);
    try
      sqChkDol.Query('SELECT * FROM REZERV_DOLOCILA WHERE REZERVACIJA_ID = ' + IntToStr(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger), 'dbRecepc');
      if (not sqChkDol.Prazno) and (sqChkDol.SQL.RecordCount = 1) and (sqChkDol.SQL.FieldByName('GOST_ID').AsInteger > 0) then
      begin
        sqChkGost := TdmSQL.Create(nil);
        try
          sqChkGost.Query('SELECT * FROM GOST WHERE GOST_ID = ' + sqChkDol.SQL.FieldByName('GOST_ID').AsString, 'dbRecepc');
          if not sqChkGost.Prazno then
          begin
            fnd := True;
            // Naziv gosta je potrebno razbiti na priimek in ime
            naziv := Trim(sqChkGost.SQL.FieldByName('NAZIV').AsString);
            if naziv.Contains(' ') then
            begin
              while naziv.Contains('  ') do Replace(naziv, '  ', ' ', False);
              pos := LastDelimiter(' ', naziv);
              priimek := Trim(naziv.Substring(0, pos));
              ime := Trim(naziv.Substring(pos));
            end else
            begin
              priimek := naziv;
              ime := '';
            end;
            spol := sqChkGost.SQL.FieldByName('SPOL').AsString;
            tip_os_dok := sqChkGost.SQL.FieldByName('TIP_OS_DOK').AsString;
            id_os_dok := sqChkGost.SQL.FieldByName('ID_OS_DOK').AsString;
            dat_roj := sqChkGost.SQL.FieldByName('DAT_ROJSTVA').AsDateTime;
            drzava_id := sqChkGost.SQL.FieldByName('DRZAVA_ID').AsInteger;
          end;
        finally
          FreeAndNil(sqChkGost);
        end;
      end;
    finally
      FreeAndNil(sqChkDol);
    end;
  end;
  dmGlaveRezervacij.sqlRezerv_gosti.Insert;
  if fnd then
  begin
    dmGlaveRezervacij.sqlRezerv_gostiPRIIMEK.AsString := priimek;
    dmGlaveRezervacij.sqlRezerv_gostiIME.AsString := ime;
    dmGlaveRezervacij.sqlRezerv_gostiSPOL.AsString := spol;
    dmGlaveRezervacij.sqlRezerv_gostiTIP_OS_DOK.AsString := tip_os_dok;
    dmGlaveRezervacij.sqlRezerv_gostiID_OS_DOK.AsString := id_os_dok;
    dmGlaveRezervacij.sqlRezerv_gostiDAT_ROJSTVA.AsDateTime := dat_roj;
    dmGlaveRezervacij.sqlRezerv_gostiDRZAVA_ID.AsInteger := drzava_id;
  end;
  grdGostiGosti.SetFocus;
  grd_TV_GostiGosti.Controller.EditingController.ShowEdit(grd_TV_GostiGostiPRIIMEK);
end;

procedure TdlgRezervacije.btGostiUrediClick(Sender: TObject);
begin
  dmGlaveRezervacij.sqlRezerv_gosti.Edit;
end;

procedure TdlgRezervacije.brGostUvoziClick(Sender: TObject);
begin
  if not Assigned(frmUvozGosti) then frmUvozGosti := TfrmUvozGosti.Create(Self);
  frmUvozGosti.pTipUvoza := 0;
  frmUvozGosti.pRezervacijaID := dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger;
  frmUvozGosti.pPogodbaID := 0;
  frmUvozGosti.Caption := 'Uvoz gostov za rezervacijo ' + dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.asString;

  frmUvozGosti.ShowModal;
  if frmUvozGosti.doRefresh then
  begin
    dmGlaveRezervacij.sqlRezerv_gosti.Close;
    dmGlaveRezervacij.sqlRezerv_gosti.Open;
  end;
end;

procedure TdlgRezervacije.btDok1BrisiClick(Sender: TObject);
var
  msg: string;

begin
  if (dmRezervDokumenti.sqlRezDok.Active = True) and
      (dmRezervDokumenti.sqlRezDok.RecordCount > 0) then
  begin
    // Poslanih ne dovolimo brisat
    if dmRezervDokumenti.sqlRezDokSTATUS.AsInteger in [2, 3, 10] then
    begin
      ShowMessage('Brisanje dokumenta ' + dmRezervDokumenti.sqlRezDokPOT_DOKUMENT.AsString + ' ni možno, saj je že poslan ali v fazi pošiljanja!');
      Exit;
    end;
    if (MessageDlg('Ali ste preprièani, da želite izbrisati dokument ' + dmRezervDokumenti.sqlRezDokPOT_DOKUMENT.AsString  + '?',mtConfirmation, mbYesNo, 0) = mrYes) then
    begin
      dmKronologija.VpisiKronologijo(TekociObrat,
                                     AppGlob.Uporabnik, Now,
                                     'BRISANJE DOKUMENTA REZERVACIJE - REZ:'+
                                     dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsString + ' - DOK:' + dmRezervDokumenti.sqlRezDokPOT_DOKUMENT.AsString);

      if dmRezervDokumenti.sqlRezDokEVROCANJE_ID.AsInteger > 0 then
      begin
        dmSQL.Exec('UPDATE EVROCANJE SET HIS_REZERVACIJA_ID = NULL WHERE EVROCANJE_ID = ' + dmRezervDokumenti.sqlRezDokEVROCANJE_ID.AsString, 'DBRECEPC');
      end;

      dmRezervDokumenti.sqlRezDok.Delete;

      btDok1Brisi.Enabled := (grdDok1Dokumenti_tv.Controller.SelectedRowCount = 1);
      btDok1Vsebina.Enabled := (grdDok1Dokumenti_tv.Controller.SelectedRowCount = 1);

    end;
  end;
end;

procedure TdlgRezervacije.btDok1NastClick(Sender: TObject);
begin
  if not Assigned(dlgRezerv_dokNast)
    then dlgRezerv_dokNast := TdlgRezerv_dokNast.Create(Self);
  dlgRezerv_dokNast.PageControl1.ActivePage := dlgRezerv_dokNast.tsPD;
  dlgRezerv_dokNast.pVirDok := 1; // Prikazuje samo nastavitve za rezervacije
  dlgRezerv_dokNast.ShowModal;
end;

procedure TdlgRezervacije.btDok1VsebinaClick(Sender: TObject);
var
  recid: Integer;
  filepath: string;
begin
  if grdDok1Dokumenti_tv.Controller.SelectedRowCount > 0 then
  begin
    recid := grdDok1Dokumenti_tv.Controller.SelectedRecords[0].RecordIndex;
    // Dokumenti poslani na stari naèin
    if (grdDok1Dokumenti_tv.DataController.Values[recid, grdDok1Dokumenti_tvDOKUMENT_AI.Index] = 0) then
    begin
      filepath := string(grdDok1Dokumenti_tv.DataController.Values[recid, grdDok1Dokumenti_tvPOT_DOKUMENT.Index]);
      // Potegne pot dokumenta za normalne ali arhivske mape. Paè kje se dokument nahaja.
      GetDlgRezervDok;
      filepath := dlgRezerv_dok.PreveriPotDatoteke(filepath);
      if filepath <> ''
        then PrikaziDokumentWord(filepath)
        else ShowMessage('Izbrani dokument ne obstaja!');
    end else
    // Lasten dokument
    if (grdDok1Dokumenti_tv.DataController.Values[recid, grdDok1Dokumenti_tvTIP_DOKUMENT_NAZIV.Index] <> Null) and (UpperCase(grdDok1Dokumenti_tv.DataController.Values[recid, grdDok1Dokumenti_tvTIP_DOKUMENT_NAZIV.Index]) = 'DOKUMENT') then
    begin
      // eVroèanje
      if (dmRezervDokumenti.sqlRezDokEVROCANJE_ID.AsInteger > 0) then
      begin
        try
          GetDlgRezervDok;
          dlgRezerv_dok.TipOkna := 5;
          dlgRezerv_dok.pVirDok := 1; // Rezervacija
          dlgRezerv_dok.ShowModal;
        finally
        end;
      end else
      begin
        try
          Screen.Cursor := crHourGlass;
          filepath := PotDokumentiWord_prm + string(grdDok1Dokumenti_tv.DataController.Values[recid, grdDok1Dokumenti_tvPOT_DOKUMENT.Index]);
          ShellExecute(Handle, 'open', PChar(filepath), nil, nil,SW_SHOWNORMAL) ;
        finally
          Screen.Cursor := crDefault;
        end;
      end;
    end else
    // Novi dokument
    begin
      GetDlgRezervDok;
      dlgRezerv_dok.TipOkna := 3;
      dlgRezerv_dok.pVirDok := 1; // Rezervacija
      dlgRezerv_dok.ShowModal;
    end;
  end;
end;

procedure TdlgRezervacije.btGostiBrisiClick(Sender: TObject);
var msg: string;
begin
  if dlgRezervacije.grd_TV_GostiGosti.Controller.SelectedRecordCount > 1
  then msg := 'Ali ste preprièani, da želite izbrisati izbrane goste?'
  else msg := 'Ali ste preprièani, da želite izbrisati izbranega gosta?';

  if (MessageDlg(msg,mtConfirmation, mbYesNo, 0) = mrYes) then
    dmGlaveRezervacij.sqlRezerv_gosti.Delete;
end;

procedure TdlgRezervacije.Button4Click(Sender: TObject);
begin
  if cpGosti.Height < 400 then
  begin
    cpGosti.Height := cpGosti.Height + 10;
    OsveziCategoryPanele;
  end;
end;

procedure TdlgRezervacije.Button5Click(Sender: TObject);
begin
  if cpGosti.Height > 140 then
  begin
    cpGosti.Height := cpGosti.Height - 10;
    OsveziCategoryPanele;
  end;
end;

procedure TdlgRezervacije.btGostiPoveziClick(Sender: TObject);
var
  i : integer;
  AI,RecIdx,ColIdx : integer;
begin

  if dlgRezervacije.grd_TV_GostiGosti.Controller.SelectedRecordCount > 0 then begin

    for i := 0 to dlgRezervacije.grd_TV_GostiGosti.Controller.SelectedRecordCount - 1 do begin
      RecIdx := dlgRezervacije.grd_TV_GostiGosti.Controller.SelectedRecords[i].RecordIndex;
      AI := dlgRezervacije.grd_TV_GostiGosti.DataController.Values[RecIdx, grd_TV_GostiGostiREZERV_GOSTI_AI.Index];

      if dmGlaveRezervacij.sqlRezerv_gosti.Locate('REZERV_GOSTI_AI',AI,[]) then begin
        dmGlaveRezervacij.sqlRezerv_gosti.Edit;
        dmGlaveRezervacij.sqlRezerv_gostiREZERV_PROSTORI_AI.AsInteger := dmGlaveRezervacij.sqlRezerv_roomingREZERV_PROSTORI_AI.AsInteger;
        dmGlaveRezervacij.sqlRezerv_gosti.Post;
      end;

    end;

  end
  else begin
    dmGlaveRezervacij.sqlRezerv_gosti.Edit;
    dmGlaveRezervacij.sqlRezerv_gostiREZERV_PROSTORI_AI.AsInteger := dmGlaveRezervacij.sqlRezerv_roomingREZERV_PROSTORI_AI.AsInteger;
    dmGlaveRezervacij.sqlRezerv_gosti.Post;
  end;


//  with dlgRezervacije.cxGrid1DBTableView1, dlgRezervacije.cxGrid1DBTableView1.DataController.DataSource.DataSet do begin
//
//    if SelectedList.
//
//  end;
//
//    .Controller.
//
//    cxGridLevel1
//
//      with frmIzbiraProstora.DBGrid1, frmIzbiraProstora.DBGrid1.datasource.dataset do begin
//
//        if SelectedList.Count > 0 then begin
//
//          DisableControls;
//
//          SobeIstiTP := KontrolaIstiTP;
//
//          if SobeIstiTP then begin
//            for i:= 0 to SelectedList.Count-1 do begin
//              if i < (tblDolocilaKOLIKO_SOB.AsInteger - KolS) then begin
//
//                GotoBookmark(SelectedList.items[i]);
//
//                TipProstor := frmIzbiraProstora.sqlProstori.FieldByName('TIP_PROSTOR_ID').AsInteger;
//                Prostor := frmIzbiraProstora.sqlProstori.FieldByName('PROSTOR_ID').AsInteger;
//
//                ZapisiSobo(false);
//              end;
//            end;
//          end
//          else
//            MessageDlg(PrevedenTekst('Izbrane sobe niso istega tipa! Razdeli doloèilo!'),mtError,[mbOk],0);
//
//
//          SelectedList.clear;
//          EnableControls;
//          frmIzbiraProstora.sqlProstori.Close;
//        end
//        else begin
//          SobeIstiTP := true;
//          ZapisiSobo(true);
//        end;
//
//        PoazurirajGumbeSob;
//        PodajSkupajSob_Oseb(false);
//
//      end;

end;

procedure TdlgRezervacije.btGostiRazveziClick(Sender: TObject);
var
  i : integer;
  AI,RecIdx,ColIdx : integer;
begin
//  if dlgRezervacije.cxGridDBTableView1.Controller.SelectedRecordCount > 0 then begin
//
//    for i := 0 to dlgRezervacije.cxGridDBTableView1.Controller.SelectedRecordCount - 1 do begin
//      RecIdx := dlgRezervacije.cxGridDBTableView1.Controller.SelectedRecords[i].RecordIndex;
//      AI := dlgRezervacije.cxGridDBTableView1.DataController.Values[RecIdx, cxGridDBTableView1REZERV_GOSTI_AI.Index];
//
//      dmGlaveRezervacij.sqlRezervGostiProstorUpdate.ParamByName('REZERV_GOSTI_AI').AsInteger := AI;
//      dmGlaveRezervacij.sqlRezervGostiProstorUpdate.ParamByName('REZERV_PROSTORI_AI').DataType := ftInteger;
//      dmGlaveRezervacij.sqlRezervGostiProstorUpdate.ParamByName('REZERV_PROSTORI_AI').Clear;
//      dmGlaveRezervacij.sqlRezervGostiProstorUpdate.ExecSQL;
//
//      if dmGlaveRezervacij.sqlRezerv_gosti.Locate('REZERV_GOSTI_AI',AI,[]) then begin
//        dmGlaveRezervacij.sqlRezerv_gosti.Edit;
//        dmGlaveRezervacij.sqlRezerv_gosti['REZERV_PROSTORI_AI'] := null;
//        dmGlaveRezervacij.sqlRezerv_gosti.Post;
//      end;
//
//    end;
//
//  end
//  else begin
//    dmGlaveRezervacij.sqlRezerv_gosti.Edit;
//    dmGlaveRezervacij.sqlRezerv_gosti['REZERV_PROSTORI_AI'] := null;
//    dmGlaveRezervacij.sqlRezerv_gosti.Post;
//  end;

  for i := 0 to dlgRezervacije.grd_TV_GostiGosti.Controller.SelectedRecordCount - 1 do begin
    RecIdx := dlgRezervacije.grd_TV_GostiGosti.Controller.SelectedRecords[i].RecordIndex;
    AI := dlgRezervacije.grd_TV_GostiGosti.DataController.Values[RecIdx, grd_TV_GostiGostiREZERV_GOSTI_AI.Index];

    dmGlaveRezervacij.sqlRezervGostiProstorUpdate.ParamByName('REZERV_GOSTI_AI').AsInteger := AI;
    dmGlaveRezervacij.sqlRezervGostiProstorUpdate.ParamByName('REZERV_PROSTORI_AI').DataType := ftInteger;
    dmGlaveRezervacij.sqlRezervGostiProstorUpdate.ParamByName('REZERV_PROSTORI_AI').Clear;
    dmGlaveRezervacij.sqlRezervGostiProstorUpdate.ExecSQL;

  end;
  dmGlaveRezervacij.sqlRezerv_gosti.Refresh;
end;

procedure TdlgRezervacije.SpeedButton4Click(Sender: TObject);
begin
  if cpDolocila.Height < 400 then
  begin
    cpDolocila.Height := cpDolocila.Height + 10;
    OsveziCategoryPanele;
  end;
end;

procedure TdlgRezervacije.SpeedButton5Click(Sender: TObject);
begin
  if cpDolocila.Height > 140 then
  begin
    cpDolocila.Height := cpDolocila.Height - 10;
    OsveziCategoryPanele;
  end;
end;

procedure TdlgRezervacije.cpRezervacijaMouseWheel(Sender: TObject; Shift:
    TShiftState; WheelDelta: Integer; MousePos: TPoint; var Handled: Boolean);
var
  I: Integer;
begin
//  Handled := PtInRect(cpRezervacija.ClientRect, cpRezervacija.ScreenToClient(MousePos));
//  if Handled then
//    for I := 1 to Mouse.WheelScrollLines do
//    try
//      if WheelDelta > 0 then
//        cpRezervacija.Perform(WM_VSCROLL, SB_LINEUP, 0)
//      else
//        cpRezervacija.Perform(WM_VSCROLL, SB_LINEDOWN, 0);
//    finally
//      cpRezervacija.Perform(WM_VSCROLL, SB_ENDSCROLL, 0);
//    end;
end;

procedure TdlgRezervacije.cpRezervacijaMouseWheelDown(Sender: TObject; Shift:
    TShiftState; MousePos: TPoint; var Handled: Boolean);
begin
  cpRezervacija.VertScrollBar.Position := cpRezervacija.VertScrollBar.Position + 20;
end;

procedure TdlgRezervacije.cpRezervacijaMouseWheelUp(Sender: TObject; Shift:
    TShiftState; MousePos: TPoint; var Handled: Boolean);
begin
  cpRezervacija.VertScrollBar.Position := cpRezervacija.VertScrollBar.Position - 20;
end;

procedure TdlgRezervacije.ScrollBox1MouseWheel(Sender: TObject; Shift:
    TShiftState; WheelDelta: Integer; MousePos: TPoint; var Handled: Boolean);
var
  I: Integer;
begin
//  Handled := PtInRect(ScrollBox1.ClientRect, ScrollBox1.ScreenToClient(MousePos));
//  if Handled then
//    for I := 1 to Mouse.WheelScrollLines do
//    try
//      if WheelDelta > 0 then
//        ScrollBox1.Perform(WM_VSCROLL, SB_LINEUP, 0)
//      else
//        ScrollBox1.Perform(WM_VSCROLL, SB_LINEDOWN, 0);
//    finally
//      ScrollBox1.Perform(WM_VSCROLL, SB_ENDSCROLL, 0);
//    end;
end;

procedure TdlgRezervacije.ScrollBox1MouseWheelDown(Sender: TObject; Shift:
    TShiftState; MousePos: TPoint; var Handled: Boolean);
begin
  ScrollBox1.VertScrollBar.Position := ScrollBox1.VertScrollBar.Position + 20;
end;

procedure TdlgRezervacije.ScrollBox1MouseWheelUp(Sender: TObject; Shift:
    TShiftState; MousePos: TPoint; var Handled: Boolean);
begin
  ScrollBox1.VertScrollBar.Position := ScrollBox1.VertScrollBar.Position - 20;
end;

procedure TdlgRezervacije.SpeedButton10Click(Sender: TObject);
begin
  if cpKronologija.Height > 140 then
    cpKronologija.Height := cpKronologija.Height - 10;
end;

procedure TdlgRezervacije.SpeedButton9Click(Sender: TObject);
begin
  if cpKronologija.Height < 600 then
    cpKronologija.Height := cpKronologija.Height + 10;
end;

procedure TdlgRezervacije.LoadOpombe;
var
  OpombeParams: TOpombeParameters;
  doRefresh: Boolean;
  id,id1: Integer;
begin
  if Init then Exit;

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

      PrivzetiIzvorZaDodajanje  := 3;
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
    if Assigned(dmGlaveRezervacij.frmOpombeRezervacije) // Definirano v private od forme
      then doRefresh := True
      else doRefresh := False;

    // Naredimo novo instanco forme
    if doRefresh = False then dmGlaveRezervacij.frmOpombeRezervacije := TfrmROpombe.Create(pnlOpombeRezervacije);

    // Pripravimo parametre za podatke
    // Ker gre za iz veè razliènih virov uporabimo frmOpombeRezervacije.TOpombeInputIDsList objekt
    dmGlaveRezervacij.frmOpombeRezervacije.TOpombeInputIDsListClear;

    id := -1;
    if (dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger > 0)
      then id := dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger
      else id := -1;
    if id > 0 then dmGlaveRezervacij.frmOpombeRezervacije.TOpombeInputIDsListAdd(3, id, 0);  // Parametri za rezervacijo

    id1 := -1;
    if (dmDolocila.tblDolocilaDOLOCILO_ID.AsInteger > 0)
      then id1 := dmDolocila.tblDolocilaDOLOCILO_ID.AsInteger
      else id1 := -1;
    if (id > 0) AND (id1 > 0) then dmGlaveRezervacij.frmOpombeRezervacije.TOpombeInputIDsListAdd(4, id, id1);  // Parametri za doloèilo

    id := -1;
    if (dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger > 0)
      then id := dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger
      else id := -1;
    if id > 0 then dmGlaveRezervacij.frmOpombeRezervacije.TOpombeInputIDsListAdd(2, id, 0);  // Parametri za pogodbo

    id := -1;
    if (dmGlaveRezervacij.SifraGosta > 0)
      then id := Trunc(dmGlaveRezervacij.SifraGosta)
      else id := -1;
    if id > 0 then dmGlaveRezervacij.frmOpombeRezervacije.TOpombeInputIDsListAdd(6, id, 0);  // Parametri za gosta


    // Glede na to ali forma že obstaja naredimo refresh ali novi load
    if doRefresh then begin
      OpombeParams.Pogled_ZgoscenPogledPrivzeto := dmGlaveRezervacij.frmOpombeRezervacije.sbCondensedView.Down;
      dmGlaveRezervacij.frmOpombeRezervacije.OsveziOpombe(OpombeParams);       // Parametri opomb
    end
    else
      dmGlaveRezervacij.frmOpombeRezervacije.NaloziOpombe(OpombeParams,       // Parametri opomb
                                             pnlOpombeRezervacije);  // Panela v katero se bo naložila opomba
//    DebugMsg('NALAGANJE OPOMB');
  end;
end;


procedure TdlgRezervacije.cxGrid1DBTableView1FocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
//  LoadOpombe;
end;


procedure TdlgRezervacije.grd_TV_GostiGostiCustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  if AViewInfo.GridRecord.Selected or AViewInfo.GridRecord.Focused then
  begin

    if gostiFokusirani then
    begin
      ACanvas.Brush.Color := frmStylesRcp.styleCxGridSelection.Color;
      ACanvas.Font.Color := clWhite;
    end else
    begin
      ACanvas.Brush.Color := clWhite;
      ACanvas.Font.Color := clBlack;
    end;

  end;
end;

procedure TdlgRezervacije.grd_TV_GostiGostiEditChanged(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem);
begin
// Zapišemo kontrolo, ki jo urejamo
//  editingGridControl := Screen.ActiveControl;
end;

procedure TdlgRezervacije.grd_TV_GostiGostiEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
var
  col: TcxGridDBColumn;
  curRecIndex : integer;
  ime, priimek : string;
begin
//  col := grd_TV_GostiGosti.Columns[AItem.Index];
//  curRecIndex := grd_TV_GostiGosti.DataController.FocusedRecordIndex;
//
//  if (col.Index = grd_TV_GostiGostiIME.Index) OR
//     (col.Index = grd_TV_GostiGostiPRIIMEK.Index) then begin
//
//    if grd_TV_GostiGosti.DataController.Values[curRecIndex, grd_TV_GostiGostiIME.Index]<>null then
//      ime := grd_TV_GostiGosti.DataController.Values[curRecIndex, grd_TV_GostiGostiIME.Index];
//    if grd_TV_GostiGosti.DataController.Values[curRecIndex, grd_TV_GostiGostiPRIIMEK.Index]<>null then
//      priimek := grd_TV_GostiGosti.DataController.Values[curRecIndex, grd_TV_GostiGostiPRIIMEK.Index];
//  end;
end;

procedure TdlgRezervacije.grd_TV_GostiGostiEditKeyDown(Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
  Shift: TShiftState);
var
  i: Integer;
begin
  if Key = VK_TAB then
  begin
    i := 0;
    repeat
      begin
        inc(i);
        grd_TV_GostiGosti.Controller.FocusNextCell(True);
        grd_TV_GostiGosti.Controller.EditingController.ShowEdit();
      end
    until (grd_TV_GostiGosti.Controller.FocusedColumn.Options.Editing or (i > grd_TV_GostiGosti.VisibleColumnCount));
    Key := 0;
  end
  else if (Key = VK_Down) AND (grdSubGost1.Visible) then
  begin
    if grdSubGost1.CanFocus then
      grdSubGost1.setfocus;
  end
  else if Key = VK_INSERT then
  begin
    btGostiDodajClick(Sender);
    Key := 0;
  end;
end;

procedure TdlgRezervacije.grd_TV_GostiGostiEditValueChanged(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem);
var
  col: TcxGridDBColumn;
  curRecIndex : integer;
  ime, priimek : string;
begin
//  col := grd_TV_GostiGosti.Columns[AItem.Index];
//
//  if (col.Index = grd_TV_GostiGostiIME.Index) OR
//     (col.Index = grd_TV_GostiGostiPRIIMEK.Index) then begin
//
//
//    curRecIndex := grd_TV_GostiGosti.DataController.FocusedRecordIndex;
//
//    if grd_TV_GostiGosti.DataController.Values[curRecIndex, grd_TV_GostiGostiIME.Index]<>null then
//      ime := grd_TV_GostiGosti.DataController.Values[curRecIndex, grd_TV_GostiGostiIME.Index];
//    if grd_TV_GostiGosti.DataController.Values[curRecIndex, grd_TV_GostiGostiPRIIMEK.Index]<>null then
//      priimek := grd_TV_GostiGosti.DataController.Values[curRecIndex, grd_TV_GostiGostiPRIIMEK.Index];
//  end;
end;

procedure TdlgRezervacije.grd_TV_GostiGostiFocusedItemChanged(
  Sender: TcxCustomGridTableView; APrevFocusedItem,
  AFocusedItem: TcxCustomGridTableItem);
begin
  grdSubGost1.Visible := false;

//  TestGost := false;
//  if ActiveControl <> grdSubGost1 then
//    grdSubGost1.Visible := false;
//
//  TestGost := true;
end;

procedure TdlgRezervacije.grd_TV_GostiGostiFocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
  grdSubGost1.Visible := false;
end;


procedure TdlgRezervacije.KontrolaObstojaGosta_grdSubGost1(Tekst : string);
var
  Len : integer;
  curRecIndex : integer;
begin
  Len := Length(Tekst);

  if (Len>4) {and (copy(Tekst,Len-1,1) = ' ')} then begin

    sqlSubGost.Close;
    sqlSubGost.paramByName('Naz').AsString:=Tekst + '%';
    sqlSubGost.Open;
    sqlSubGostCRM.Visible := SAVA_Tocka_prm or (Recepcija_prm = 'KRKA_ZDR');

    if not sqlSubGost.EOF then begin
      curRecIndex := grd_TV_GostiGosti.DataController.FocusedRecordIndex;
      grdSubGost1.Top := grdGostiGosti.Top+46+(curRecIndex*22);
      grdSubGost1.Visible := true;
    end
    else
      grdSubGost1.Visible := false;

  end
  else
    grdSubGost1.Visible := false;
end;

procedure TdlgRezervacije.grd_TV_GostiGostiPRIIMEKPropertiesChange(
  Sender: TObject);
begin
  TcxCustomEdit(Sender).PostEditValue;
  KontrolaObstojaGosta_grdSubGost1(Trim(grd_TV_GostiGostiPRIIMEK.EditValue));
end;

procedure TdlgRezervacije.grd_TV_GostiGostiIMEPropertiesChange(Sender: TObject);
begin
  TcxCustomEdit(Sender).PostEditValue;
  KontrolaObstojaGosta_grdSubGost1(Trim(grd_TV_GostiGostiPRIIMEK.EditValue) + ' ' + Trim(grd_TV_GostiGostiIME.EditValue));
end;

procedure TdlgRezervacije.grd_TV_GostiGostiInitEdit(Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit);
begin
  // Validacija posameznega polja
  // Težava je v tem, da èe nisi naredil neke spremembe po defaultu ne dela validacije zato je rešeno z PostMessage
  // ???Validate se sproži dva krat, èe potrdiš z enter, da skoèi v naslednjo celico???? TAB je ok.
  // Trenutno sem izklopil obvestila. Paè ne spusti dalje, èe ni podatkov
  PostMessage(Handle, WM_User, Integer(AEdit), 0);
end;

procedure TdlgRezervacije.CmShownEditor(var Msg: TMsg);
begin
  if TObject(Msg.Message) is TcxCustomEdit then
  begin
    TcxCustomEdit(Msg.Message).DoEditing;
    TcxCustomEdit(Msg.Message).ModifiedAfterEnter := true;
  end;
end;

procedure TdlgRezervacije.grd_TV_GostiGostiPRIIMEKPropertiesValidate(Sender: TObject; var DisplayValue: TcxEditValue; var ErrorText: TCaption; var Error: Boolean);
begin
  if (DisplayValue = Null) or (DisplayValue = '') then
  begin
    Error := True;
    ErrorText := 'Obvezen podatek!';
  end;
end;

procedure TdlgRezervacije.grd_TV_GostiSobeCustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  if AViewInfo.GridRecord.Selected or AViewInfo.GridRecord.Focused then
  begin

    if gostiFokusirani then
    begin
      ACanvas.Brush.Color := frmStylesRcp.styleCxGridSelection.Color;
      ACanvas.Font.Color := clWhite;
    end else
    begin
      ACanvas.Brush.Color := clWhite;
      ACanvas.Font.Color := clBlack;
    end;

  end;
end;

function TdlgRezervacije.GetDlgRezervDok: TdlgRezerv_dok;
begin
  if not Assigned(dlgRezerv_dok) then
    dlgRezerv_dok := TdlgRezerv_dok.Create(Self);
  Result := dlgRezerv_dok;
end;

end.
