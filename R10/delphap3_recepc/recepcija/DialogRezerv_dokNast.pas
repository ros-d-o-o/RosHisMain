unit DialogRezerv_dokNast;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges, Data.DB, cxDBData, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid, Vcl.DBCtrls, HTMLUn2, HtmlView, cxContainer, cxCheckBox, cxDropDownEdit,
  cxSplitter, Vcl.ExtDlgs, System.Net.URLClient, System.Net.HttpClient, System.Net.HttpClientComponent, cxDBLookupComboBox, cxGroupBox, cxRadioGroup,
  Vcl.Menus, cxButtons, FireDAC.Comp.Client, cxButtonEdit, dxSkinsCore, dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxmdaset, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def, FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys,
  FireDAC.Phys.SQLite, FireDAC.Phys.SQLiteDef, FireDAC.Stan.ExprFuncs, FireDAC.VCLUI.Wait, FireDAC.Phys.SQLiteVDataSet, FireDAC.Stan.Param,
  FireDAC.DatS, FireDAC.DApt.Intf, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Stan.StorageBin,
  dxScrollbarAnnotations, FireDAC.Phys.SQLiteWrapper.Stat, cxTextEdit, dxTokenEdit, dxDBTokenEdit, System.UITypes, HtmlGlobals,
  cxEditRepositoryItems, Vcl.Edge, Winapi.WebView2;

type
  TdlgRezerv_dokNast = class(TForm)
    pnlVrstaVzorca: TPanel;
    pnlNastavitve: TPanel;
    pnlButtons: TPanel;
    btClose: TButton;
    PageControl1: TPageControl;
    tsPD: TTabSheet;
    tsPR: TTabSheet;
    tsPE: TTabSheet;
    pnlPDleft: TPanel;
    pnlPDLeftTop: TPanel;
    btPDDodaj: TButton;
    pnlPDLeftList: TPanel;
    btPDBrisi: TButton;
    grdPredlogeDok: TcxGrid;
    grdPredlogeDok_tv: TcxGridDBTableView;
    grdPredlogeDok_lv: TcxGridLevel;
    PageControl2: TPageControl;
    tsPDHtml: TTabSheet;
    tsPDPredogled: TTabSheet;
    Panel1: TPanel;
    btPDHtmlLoad: TButton;
    memPDHtml: TDBMemo;
    HtmlViewer1: THtmlViewer;
    pnlPELeft: TPanel;
    pnlPELeftTop: TPanel;
    btPEDodaj: TButton;
    btPEBrisi: TButton;
    pnlPELeftList: TPanel;
    grdPredlogeEposte: TcxGrid;
    grdPredlogeEposte_tv: TcxGridDBTableView;
    cxGridDBTableView2: TcxGridDBTableView;
    grdPredlogeEposte_lv: TcxGridLevel;
    PageControl3: TPageControl;
    tsPEHtml: TTabSheet;
    Panel5: TPanel;
    btPEHtmlLoad: TButton;
    memPEHtml: TDBMemo;
    tsPEPredogled: TTabSheet;
    HtmlViewer2: THtmlViewer;
    pnlPRLeft: TPanel;
    Panel3: TPanel;
    btPRDodaj: TButton;
    btPRBrisi: TButton;
    Panel4: TPanel;
    grdPriloge: TcxGrid;
    grdPriloge_tv: TcxGridDBTableView;
    cxGridDBTableView3: TcxGridDBTableView;
    grdPriloge_lv: TcxGridLevel;
    grdPredlogeDok_tvREZERV_DOK_PREDLOGA_AI: TcxGridDBColumn;
    grdPredlogeDok_tvVRSTA_PREDLOGE: TcxGridDBColumn;
    grdPredlogeDok_tvTIP: TcxGridDBColumn;
    grdPredlogeDok_tvJEZIKOVNA_SKUPINA: TcxGridDBColumn;
    grdPredlogeDok_tvNAZIV: TcxGridDBColumn;
    grdPredlogeDok_tvVELJA_OD: TcxGridDBColumn;
    grdPredlogeDok_tvVELJA_DO: TcxGridDBColumn;
    grdPredlogeDok_tvPOT_DOKUMENT: TcxGridDBColumn;
    grdPredlogeDok_tvV_UPORABI: TcxGridDBColumn;
    cbPDPrikaziVse: TcxCheckBox;
    cbPRPrikaziVse: TcxCheckBox;
    cbPEPrikaziVse: TcxCheckBox;
    grdPredlogeEposte_tvREZERV_DOK_PREDLOGA_AI: TcxGridDBColumn;
    grdPredlogeEposte_tvVRSTA_PREDLOGE: TcxGridDBColumn;
    grdPredlogeEposte_tvJEZIKOVNA_SKUPINA: TcxGridDBColumn;
    grdPredlogeEposte_tvNAZIV: TcxGridDBColumn;
    grdPredlogeEposte_tvVELJA_OD: TcxGridDBColumn;
    grdPredlogeEposte_tvVELJA_DO: TcxGridDBColumn;
    grdPredlogeEposte_tvNASLOV_REPLYTO: TcxGridDBColumn;
    grdPredlogeEposte_tvSUBJECT: TcxGridDBColumn;
    grdPredlogeEposte_tvV_UPORABI: TcxGridDBColumn;
    grdPriloge_tvREZERV_DOK_PREDLOGA_AI: TcxGridDBColumn;
    grdPriloge_tvVRSTA_PREDLOGE: TcxGridDBColumn;
    grdPriloge_tvJEZIKOVNA_SKUPINA: TcxGridDBColumn;
    grdPriloge_tvNAZIV: TcxGridDBColumn;
    grdPriloge_tvVELJA_OD: TcxGridDBColumn;
    grdPriloge_tvVELJA_DO: TcxGridDBColumn;
    grdPriloge_tvPOT_DOKUMENT: TcxGridDBColumn;
    grdPriloge_tvV_UPORABI: TcxGridDBColumn;
    cxSplitter3: TcxSplitter;
    cxSplitter1: TcxSplitter;
    OpenTextFileDialog1: TOpenTextFileDialog;
    NetHTTPRequest1: TNetHTTPRequest;
    NetHTTPClient1: TNetHTTPClient;
    tsPDObrati: TTabSheet;
    grdPredlogeDokObrati: TcxGrid;
    grdPredlogeDokObrati_tv: TcxGridDBTableView;
    grdPredlogeDokObrati_lv: TcxGridLevel;
    grdPredlogeDokObrati_tvOBRAT_ID: TcxGridDBColumn;
    grdPredlogeDokObrati_tvDESTINACIJA: TcxGridDBColumn;
    grdPredlogeDokObrati_tvOBRAT: TcxGridDBColumn;
    Panel6: TPanel;
    btPDObratiPocisti: TcxButton;
    btPDObratiIzberiVse: TcxButton;
    tsPEObrati: TTabSheet;
    Panel7: TPanel;
    btPEObratiPocisti: TcxButton;
    btPEObratiIzberiVse: TcxButton;
    grdPredlogeEposteObrat: TcxGrid;
    grdPredlogeEposteObrati_tv: TcxGridDBTableView;
    grdPredlogeEposteObrat_lv: TcxGridLevel;
    Panel9: TPanel;
    btPrilogeObratiPocisti: TcxButton;
    btPrilogeObratiIzberiVse: TcxButton;
    grdPrilogeObrati: TcxGrid;
    grdPrilogeObrati_tv: TcxGridDBTableView;
    grdPrilogeObrati_lv: TcxGridLevel;
    grdPredlogeEposteObrati_tvOBRAT_ID: TcxGridDBColumn;
    grdPredlogeEposteObrati_tvDESTINACIJA: TcxGridDBColumn;
    grdPredlogeEposteObrati_tvOBRAT: TcxGridDBColumn;
    grdPrilogeObrati_tvOBRAT_ID: TcxGridDBColumn;
    grdPrilogeObrati_tvDESTINACIJA: TcxGridDBColumn;
    grdPrilogeObrati_tvOBRAT: TcxGridDBColumn;
    OpenDialog1: TOpenDialog;
    grdPredlogeEposte_tvTIP: TcxGridDBColumn;
    grdPriloge_tvPREDOGLED: TcxGridDBColumn;
    tsNastavitve: TTabSheet;
    pnlSMTP: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    btPosljiTestMail: TButton;
    edTestEmail: TEdit;
    lblSMTPServer: TLabel;
    lblSMTPUser: TLabel;
    lblSMTPPort: TLabel;
    lblSMTPAuthM: TLabel;
    lblSMTPUseSSL: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    lblEmailEncoding: TLabel;
    btOsveziIniParametre: TButton;
    Label8: TLabel;
    lblSendCopyToSender: TLabel;
    Label9: TLabel;
    lblSendHiddenCopyToEmail: TLabel;
    grdPredlogeDok_tvSORT: TcxGridDBColumn;
    grdPredlogeEposte_tvSORT: TcxGridDBColumn;
    grdPriloge_tvSORT: TcxGridDBColumn;
    tsPEEmailNaslovi: TTabSheet;
    pnlEmailNasloviPosiljatelj: TPanel;
    pnlEmailNasloviReplyTo: TPanel;
    pnlDatumVeljavnostiGlava: TPanel;
    Label10: TLabel;
    Panel10: TPanel;
    Label11: TLabel;
    rbEmlSetSenderINI: TcxRadioButton;
    rbEmlSetSenderCustom: TcxRadioButton;
    grdEmlSenderINI: TcxGrid;
    grdEmlSenderINI_tv: TcxGridDBTableView;
    cxGridDBTableView4: TcxGridDBTableView;
    grdEmlSenderINI_lv: TcxGridLevel;
    dsEmlSenderINI: TDataSource;
    memEmailNaslovi: TFDMemTable;
    memEmailNasloviTipNastavitve: TSmallintField;
    memEmailNasloviJeINI: TSmallintField;
    memEmailNasloviIDnastavitve: TIntegerField;
    memEmailNasloviOpisNastavitve: TStringField;
    memEmailNasloviAktivno: TSmallintField;
    memEmailNasloviSort: TIntegerField;
    memEmailNasloviTrenutniPodatek: TStringField;
    ConnLocal: TFDConnection;
    sqlEmlSenderINI: TFDQuery;
    grdEmailSenderCustom: TcxGrid;
    grdEmailSenderCustom_tv: TcxGridDBTableView;
    cxGridDBTableView5: TcxGridDBTableView;
    grdEmailSenderCustom_lv: TcxGridLevel;
    sqlEmlSenderCustom: TFDQuery;
    dsEmlSenderCustom: TDataSource;
    LocalDatasets: TFDLocalSQL;
    grdEmlSenderINI_tvTipNastavitve: TcxGridDBColumn;
    grdEmlSenderINI_tvIDnastavitve: TcxGridDBColumn;
    grdEmlSenderINI_tvOpisNastavitve: TcxGridDBColumn;
    grdEmlSenderINI_tvAktivno: TcxGridDBColumn;
    grdEmlSenderINI_tvSort: TcxGridDBColumn;
    grdEmlSenderINI_tvTrenutniPodatek: TcxGridDBColumn;
    grdEmailSenderCustom_tvTipNastavitve: TcxGridDBColumn;
    grdEmailSenderCustom_tvJeINI: TcxGridDBColumn;
    grdEmailSenderCustom_tvIDnastavitve: TcxGridDBColumn;
    grdEmailSenderCustom_tvOpisNastavitve: TcxGridDBColumn;
    grdEmailSenderCustom_tvAktivno: TcxGridDBColumn;
    grdEmailSenderCustom_tvSort: TcxGridDBColumn;
    grdEmailSenderCustom_tvTrenutniPodatek: TcxGridDBColumn;
    sqlLocalWork: TFDQuery;
    grdEmailSenderCustom_tvColumn1: TcxGridDBColumn;
    grdPredlogeEposte_tvNASLOV_SENDER: TcxGridDBColumn;
    rbEmlSetReplyToINI: TcxRadioButton;
    rbEmlSetReplyToCustom: TcxRadioButton;
    grdEmlReplyToINI: TcxGrid;
    grdEmlReplyToINI_tv: TcxGridDBTableView;
    grdEmlReplyToINI_tvZap: TcxGridDBColumn;
    grdEmlReplyToINI_tvTipNastavitve: TcxGridDBColumn;
    grdEmlReplyToINI_tvIDnastavitve: TcxGridDBColumn;
    grdEmlReplyToINI_tvAktivno: TcxGridDBColumn;
    grdEmlReplyToINI_tvOpisNastavitve: TcxGridDBColumn;
    grdEmlReplyToINI_tvTrenutniPodatek: TcxGridDBColumn;
    cxGridDBTableView6: TcxGridDBTableView;
    grdEmlReplyToINI_lv: TcxGridLevel;
    grdEmailReplyToCustom: TcxGrid;
    grdEmailReplyToCustom_tv: TcxGridDBTableView;
    grdEmailReplyToCustom_tvSort: TcxGridDBColumn;
    grdEmailReplyToCustom_tvAktivno: TcxGridDBColumn;
    cxGridDBColumn9: TcxGridDBColumn;
    grdEmailReplyToCustom_tvTipNastavitve: TcxGridDBColumn;
    grdEmailReplyToCustom_tvJeINI: TcxGridDBColumn;
    grdEmailReplyToCustom_tvIDnastavitve: TcxGridDBColumn;
    grdEmailReplyToCustom_tvOpisNastavitve: TcxGridDBColumn;
    grdEmailReplyToCustom_tvTrenutniPodatek: TcxGridDBColumn;
    cxGridDBTableView7: TcxGridDBTableView;
    grdEmailReplyToCustom_lv: TcxGridLevel;
    sqlEmlReplyToINI: TFDQuery;
    dsEmlReplyToINI: TDataSource;
    sqlEmlReplyToCustom: TFDQuery;
    dsEmlReplyToCustom: TDataSource;
    Label12: TLabel;
    lblSMTPSSLVer: TLabel;
    pnlEmailNasloviPrejemnik: TPanel;
    Panel12: TPanel;
    Label13: TLabel;
    rbEmlSetRecRez: TcxRadioButton;
    rbEmlSetRecCustom: TcxRadioButton;
    btnEmlSetRecAdd: TButton;
    edtEmlSetRec: TEdit;
    edtEmlSetRecList: TdxTokenEdit;
    chkKopijaPosiljatelju: TCheckBox;
    Label14: TLabel;
    cbFilter: TComboBox;
    grdPriloge_tvTIP: TcxGridDBColumn;
    PageControl4: TPageControl;
    tsPRObrati: TTabSheet;
    tsPRDest: TTabSheet;
    grdPrilogeDest: TcxGrid;
    grdPrilogeDest_tv: TcxGridDBTableView;
    grdPrilogeDest_lv: TcxGridLevel;
    Panel2: TPanel;
    btPrilogeDestPocisti: TcxButton;
    btPrilogeDestIzberiVse: TcxButton;
    grdPrilogeDest_tvFIRMA: TcxGridDBColumn;
    grdPrilogeDest_tvNAZIV: TcxGridDBColumn;
    tsPDDest: TTabSheet;
    Panel8: TPanel;
    btPDDestPocisti: TcxButton;
    btPDDestIzberiVse: TcxButton;
    grdPredlogeDokDest: TcxGrid;
    grdPredlogeDokDest_tv: TcxGridDBTableView;
    grdPredlogeDokDest_lv: TcxGridLevel;
    grdPredlogeDokDest_tvFIRMA: TcxGridDBColumn;
    grdPredlogeDokDest_tvNAZIV: TcxGridDBColumn;
    tsPEDest: TTabSheet;
    Panel11: TPanel;
    btPEDestPocisti: TcxButton;
    btPEDestIzberiVse: TcxButton;
    grdPredlogeEposteDest: TcxGrid;
    grdPredlogeEposteDest_tv: TcxGridDBTableView;
    grdPredlogeEposteDest_lv: TcxGridLevel;
    grdPredlogeEposteDest_tvFIRMA: TcxGridDBColumn;
    grdPredlogeEposteDest_tvNAZIV: TcxGridDBColumn;
    grdPrilogeDest_tvDESTINACIJA_ID: TcxGridDBColumn;
    grdPredlogeEposteDest_tvDESTINACIJA_ID: TcxGridDBColumn;
    grdPredlogeDokDest_tvDESTINACIJA_ID: TcxGridDBColumn;
    rbEmlSetRecEmpty: TcxRadioButton;
    pnlEmailNasloviSkp: TPanel;
    Panel13: TPanel;
    Label15: TLabel;
    rbEmlSetSkpCustom: TcxRadioButton;
    rbEmlSetSkpINI: TcxRadioButton;
    grdEmlSkpINI: TcxGrid;
    grdEmlSkpINI_tv: TcxGridDBTableView;
    cxGridDBColumn7: TcxGridDBColumn;
    cxGridDBColumn8: TcxGridDBColumn;
    cxGridDBColumn10: TcxGridDBColumn;
    cxGridDBColumn11: TcxGridDBColumn;
    cxGridDBColumn12: TcxGridDBColumn;
    cxGridDBColumn13: TcxGridDBColumn;
    grdEmlSkpINI_lv: TcxGridLevel;
    sqlEmlSkpINI: TFDQuery;
    dsEmlSkpINI: TDataSource;
    sqlEmlSkpCustom: TFDQuery;
    dsEmlSkpCustom: TDataSource;
    grdEmlSkpCustom: TcxGrid;
    grdEmailSkpCustom_tv: TcxGridDBTableView;
    grdEmailSkpCustom_tvZap: TcxGridDBColumn;
    grdEmailSkpCustom_tvAktivno: TcxGridDBColumn;
    cxGridDBColumn3: TcxGridDBColumn;
    grdEmailSkpCustom_tvTipNastavitve: TcxGridDBColumn;
    grdEmailSkpCustom_tvJeINI: TcxGridDBColumn;
    grdEmailSkpCustom_tvIDnastavitve: TcxGridDBColumn;
    grdEmailSkpCustom_tvOpisNastavitve: TcxGridDBColumn;
    grdEmailSkpCustom_tvTrenutniPodatek: TcxGridDBColumn;
    cxGridDBTableView8: TcxGridDBTableView;
    grdEmlSkpCustom_lv: TcxGridLevel;
    btPEKopiraj: TButton;
    btPDKopiraj: TButton;
    grdEmailSkpCustom_tvSort: TcxGridDBColumn;
    cxEditRepository1: TcxEditRepository;
    erPremikNoben: TcxEditRepositoryButtonItem;
    erPremikOba: TcxEditRepositoryButtonItem;
    erPremikBrezGor: TcxEditRepositoryButtonItem;
    erPremikBrezDol: TcxEditRepositoryButtonItem;
    procedure FormShow(Sender: TObject);
    procedure btPDHtmlLoadClick(Sender: TObject);
    procedure grdPriloge_tvDblClick(Sender: TObject);
    procedure HtmlViewer1ImageRequest(Sender: TObject; const SRC: ThtString; var Stream: TStream);
    procedure HtmlViewer2ImageRequest(Sender: TObject; const SRC: ThtString; var Stream: TStream);
    procedure cbPEPrikaziVsePropertiesChange(Sender: TObject);
    procedure cbPDPrikaziVsePropertiesChange(Sender: TObject);
    procedure cbPRPrikaziVsePropertiesChange(Sender: TObject);
    procedure memPDHtmlChange(Sender: TObject);
    procedure memPEHtmlChange(Sender: TObject);
    procedure tsPDPredogledShow(Sender: TObject);
    procedure tsPEPredogledShow(Sender: TObject);
    procedure grdPredlogeDokObrati_tvMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure grdPredlogeDok_tvFocusedRecordChanged(Sender: TcxCustomGridTableView; APrevFocusedRecord, AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure grdPredlogeEposte_tvFocusedRecordChanged(Sender: TcxCustomGridTableView; APrevFocusedRecord, AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure tsPDObratiShow(Sender: TObject);
    procedure grdPredlogeDokObrati_tvSelectionChanged(Sender: TcxCustomGridTableView);
    procedure btPDObratiIzberiVseClick(Sender: TObject);
    procedure btPDObratiPocistiClick(Sender: TObject);
    procedure btPDDodajClick(Sender: TObject);
    procedure btPDBrisiClick(Sender: TObject);
    procedure grdPredlogeDokObratiEnter(Sender: TObject);
    procedure memPDHtmlExit(Sender: TObject);
    procedure grdPredlogeDokExit(Sender: TObject);
    procedure grdPredlogeDok_tvCustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure grdPredlogeEposteObrati_tvSelectionChanged(Sender: TcxCustomGridTableView);
    procedure tsPEObratiShow(Sender: TObject);
    procedure btPEObratiIzberiVseClick(Sender: TObject);
    procedure btPrilogeObratiIzberiVseClick(Sender: TObject);
    procedure btPEObratiPocistiClick(Sender: TObject);
    procedure btPrilogeObratiPocistiClick(Sender: TObject);
    procedure grdPriloge_tvFocusedRecordChanged(Sender: TcxCustomGridTableView; APrevFocusedRecord, AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure grdPrilogeObrati_tvSelectionChanged(Sender: TcxCustomGridTableView);
    procedure tsPRShow(Sender: TObject);
    procedure btPEDodajClick(Sender: TObject);
    procedure btPRDodajClick(Sender: TObject);
    procedure btPEBrisiClick(Sender: TObject);
    procedure btPRBrisiClick(Sender: TObject);
    procedure btPEHtmlLoadClick(Sender: TObject);
    procedure grdPriloge_tvPREDOGLEDPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    procedure PageControl1Change(Sender: TObject);
    procedure btOsveziIniParametreClick(Sender: TObject);
    procedure btPosljiTestMailClick(Sender: TObject);
    procedure grdPredlogeEposteExit(Sender: TObject);
    procedure grdPrilogeExit(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure rbEmlSetSenderINIClick(Sender: TObject);
    procedure rbEmlSetSenderCustomClick(Sender: TObject);
    procedure grdEmailSenderCustom_tvColumn1PropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    procedure grdEmailSenderCustom_tvCustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure grdEmailSenderCustom_tvEditChanged(Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem);
    procedure grdEmailSenderCustom_tvAktivnoPropertiesEditValueChanged(Sender: TObject);
    procedure rbEmlSetReplyToINIClick(Sender: TObject);
    procedure rbEmlSetReplyToCustomClick(Sender: TObject);
    procedure grdEmailReplyToCustom_tvEditChanged(Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem);
    procedure cxGridDBColumn9PropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    procedure btCloseClick(Sender: TObject);
    procedure btnEmlSetRecAddClick(Sender: TObject);
    procedure rbEmlSetRecRezClick(Sender: TObject);
    procedure rbEmlSetRecCustomClick(Sender: TObject);
    procedure edtEmlSetRecListExit(Sender: TObject);
    procedure chkKopijaPosiljateljuClick(Sender: TObject);
    procedure cbFilterChange(Sender: TObject);
    procedure btPrilogeDestIzberiVseClick(Sender: TObject);
    procedure btPrilogeDestPocistiClick(Sender: TObject);
    procedure grdPrilogeDest_tvSelectionChanged(Sender: TcxCustomGridTableView);
    procedure btPDDestIzberiVseClick(Sender: TObject);
    procedure btPDDestPocistiClick(Sender: TObject);
    procedure grdPredlogeDokDest_tvSelectionChanged(Sender: TcxCustomGridTableView);
    procedure btPEDestIzberiVseClick(Sender: TObject);
    procedure btPEDestPocistiClick(Sender: TObject);
    procedure grdPredlogeEposteDest_tvSelectionChanged(Sender: TcxCustomGridTableView);
    procedure rbEmlSetRecEmptyClick(Sender: TObject);
    procedure rbEmlSetSkpINIClick(Sender: TObject);
    procedure rbEmlSetSkpCustomClick(Sender: TObject);
    procedure grdEmailSkpCustom_tvEditChanged(Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem);
    procedure btPDKopirajClick(Sender: TObject);
    procedure btPEKopirajClick(Sender: TObject);
    procedure erPremikObaPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure grdEmailSenderCustom_tvColumn1GetProperties(Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;var AProperties: TcxCustomEditProperties);
  private
    { Private declarations }
    FUseEdgeBrowser: Boolean;
    FEdgeViewer1: TEdgeBrowser;
    FEdgeViewer2: TEdgeBrowser;
    FPendingHtml1: string;
    FPendingHtml2: string;
    procedure PripraviObrate(pGrdTV: TcxGridDBTableView; pQry: TFDQuery);
    procedure ShraniNastPredlogeDokumentov;
    procedure ShraniNastPredlogeEposte;
    procedure ShraniNastPriloge;
    procedure OsveziParametre();
    procedure ShraniNastavitveEmailov(pTipNastavitve: Integer);
    procedure LoadNastavitveEmailov(pTipNastavitve: Integer);
    procedure PremikEmailNastavitve(pButtonIndex, pTipNastavitve: Integer);
    procedure PripraviEmailNaslove;
    function JeVidenZavihekDestinacija(pVrsta,pTip: Integer): Byte;
    procedure OdpriIzbranoPrilogo;
    procedure NaloziSlikoZaHtmlViewer(const ASRC: ThtString; var AStream: TStream);

    procedure IzberiVseObrate(AMasterTV, ADetailTV: TcxGridDBTableView; AMasterIDCol, ADetailIDCol: TcxGridDBColumn);
    procedure PocistiObrate(AMasterTV, ADetailTV: TcxGridDBTableView; AMasterIDCol: TcxGridDBColumn);
    procedure ShraniIzbiroObrata(AMasterTV, ADetailTV: TcxGridDBTableView; AMasterIDCol, ADetailIDCol: TcxGridDBColumn);


    function PotrdiSprememboPredloge(const ASporocilo: string): Boolean;
    function GetEdgeUserDataFolder: string;
    function GetEdgeViewer1: TEdgeBrowser;
    function GetEdgeViewer2: TEdgeBrowser;
    procedure SetUseEdgeBrowser(const Value: Boolean);
    procedure LoadHtmlPreview1(const AHtml: string);
    procedure LoadHtmlPreview2(const AHtml: string);
    procedure EdgeViewer1CreateWebViewCompleted(Sender: TCustomEdgeBrowser; AResult: HResult);
    procedure EdgeViewer2CreateWebViewCompleted(Sender: TCustomEdgeBrowser; AResult: HResult);

//    function VrniTipPrilogeIzCbFilter: Integer;
  public
    { Public declarations }
    pVirDok: Integer;
    property UseEdgeBrowser_prm: Boolean read FUseEdgeBrowser write SetUseEdgeBrowser;
  end;

var
  dlgRezerv_dokNast: TdlgRezerv_dokNast;
  LocIniFileName : string;

implementation

{$R *.dfm}

uses FormStylesRcp, DataSQL, ShellApi, System.IOUtils, System.IniFiles, appGlob, Global_params, Globals, SMTP, DataRezervDokumenti, DataKronologija;

procedure TdlgRezerv_dokNast.btCloseClick(Sender: TObject);
begin
  if dmRezervDokumenti.sqlNastPredlogeDokumentov.State in [dsEdit, dsInsert] then dmRezervDokumenti.sqlNastPredlogeDokumentov.Post;
  if dmRezervDokumenti.sqlNastPredlogeEmailov.State in [dsEdit, dsInsert] then dmRezervDokumenti.sqlNastPredlogeEmailov.Post;
end;

procedure TdlgRezerv_dokNast.btnEmlSetRecAddClick(Sender: TObject);
var editorTxt, newTxt: string;
begin
  if edtEmlSetRec.Text <> '' then
  begin
    if dmRezervDokumenti.IsValidEmailRegEx(edtEmlSetRec.Text) then
    begin
      editorTxt := edtEmlSetRecList.Text;

      newTxt := edtEmlSetRec.Text;
      edtEmlSetRecList.Properties.Tokens.Add(newTxt, newTxt, '', nil, -1);
      if (editorTxt <> '') then
        editorTxt := editorTxt + ';' + newTxt
      else
        editorTxt := newTxt;
      edtEmlSetRecList.Text := editorTxt;
      edtEmlSetRec.Text := '';
      edtEmlSetRec.SetFocus;
      ShraniNastavitveEmailov(3);
    end else
    begin
      ShowMessage('vnešen email naslov je napaèen!' + sLineBreak + 'Popravite in poskusite ponovno.');
      edtEmlSetRec.SetFocus;
    end;
  end;
end;

procedure TdlgRezerv_dokNast.btOsveziIniParametreClick(Sender: TObject);
begin
  OsveziParametre();
end;

procedure TdlgRezerv_dokNast.btPDBrisiClick(Sender: TObject);
begin
  if (MessageDlg('Ali ste preprièani, da želite izbrisati predlogo dokumenta ' + dmRezervDokumenti.sqlNastPredlogeDokumentovNAZIV.AsString  + '?',mtConfirmation, mbYesNo, 0) = mrYes) then
  begin
    dmKronologija.VpisiKronologijo(0,AppGlob.Uporabnik,Now, 'BRISANJE PREDLOGE DOKUMENTOV - PREDLOGA:'+ dmRezervDokumenti.sqlNastPredlogeDokumentovNAZIV.AsString + ' PREDLOGA_AI:' + dmRezervDokumenti.sqlNastPredlogeDokumentovREZERV_DOK_PREDLOGA_AI.AsString);

    // Najprej izbrišemo nastavitve obratov
    dmSQL.ExecPrm('DELETE FROM REZERV_DOK_PREDLOGA_OBR WHERE REZERV_DOK_PREDLOGA_AI = :ID',
                  'dbRecepc',
                  [dmRezervDokumenti.sqlNastPredlogeDokumentovREZERV_DOK_PREDLOGA_AI.AsInteger]);
    // Brisanje predloge
    dmRezervDokumenti.sqlNastPredlogeDokumentov.Delete;
  end;
end;

procedure TdlgRezerv_dokNast.btPDDestIzberiVseClick(Sender: TObject);
begin
  IzberiVseObrate(grdPredlogeDok_tv,
                  grdPredlogeDokDest_tv,
                  grdPredlogeDok_tvREZERV_DOK_PREDLOGA_AI,
                  grdPredlogeDokDest_tvDESTINACIJA_ID);
end;

procedure TdlgRezerv_dokNast.btPDDestPocistiClick(Sender: TObject);
begin
  PocistiObrate(grdPredlogeDok_tv,
                grdPredlogeDokDest_tv,
                grdPredlogeDok_tvREZERV_DOK_PREDLOGA_AI);
end;

procedure TdlgRezerv_dokNast.btPDDodajClick(Sender: TObject);
begin
  dmRezervDokumenti.sqlNastPredlogeDokumentov.Append;
  dmRezervDokumenti.sqlNastPredlogeDokumentovVRSTA_PREDLOGE.AsInteger := 1;
  dmRezervDokumenti.sqlNastPredlogeDokumentovJEZIKOVNA_SKUPINA.AsInteger := 0;
  dmRezervDokumenti.sqlNastPredlogeDokumentovV_UPORABI.AsInteger := 2;
  dmRezervDokumenti.sqlNastPredlogeDokumentovTIP.AsInteger := 0;
  dmRezervDokumenti.sqlNastPredlogeDokumentovSORT.AsInteger := 0;
  grdPredlogeDokObrati_tv.Controller.ClearSelection;
  if grdPredlogeDok.CanFocusEx then grdPredlogeDok.SetFocus;
end;

procedure TdlgRezerv_dokNast.btPDHtmlLoadClick(Sender: TObject);
begin
  if OpenTextFileDialog1.Execute then
  begin
    if not (dmRezervDokumenti.sqlNastPredlogeDokumentov.State in [dsEdit, dsInsert])
      then dmRezervDokumenti.sqlNastPredlogeDokumentov.Edit;
    memPDHtml.Lines.LoadFromFile(OpenTextFileDialog1.FileName);
  end;
end;

procedure TdlgRezerv_dokNast.btPDKopirajClick(Sender: TObject);
begin
  if dmRezervDokumenti.sqlNastPredlogeDokumentov.RecordCount > 0 then
  begin
    if dmRezervDokumenti.KopirajPredlogoDokumenta(dmRezervDokumenti.sqlNastPredlogeDokumentov) > 0
    then dmRezervDokumenti.sqlNastPredlogeDokumentov.Refresh;
  end;
end;

procedure TdlgRezerv_dokNast.btPDObratiIzberiVseClick(Sender: TObject);
var i, id, obrat: Integer;
begin
  if grdPredlogeDok_tv.Controller.FocusedRow <> Nil then
  begin
    ShraniNastPredlogeDokumentov;
    grdPredlogeDokObrati_tv.Controller.SelectAll;
    // Naèin kako dobiti vrednost izbranega zapisa ne glede na to, èe je uporabnik posortiral vrstice
    id := Integer(grdPredlogeDok_tv.Controller.FocusedRow.Values[grdPredlogeDok_tvREZERV_DOK_PREDLOGA_AI.Index]); // Integer(grdPredlogeDok_tv.DataController.Values[grdPredlogeDok_tv.Controller.FocusedRowIndex, grdPredlogeDok_tvREZERV_DOK_PREDLOGA_AI.Index]);
    for i := 0 to grdPredlogeDokObrati_tv.DataController.RecordCount - 1 do
    begin
      obrat := Integer(grdPredlogeDokObrati_tv.DataController.Values[i, grdPredlogeDokObrati_tvOBRAT_ID.Index]);
      dmRezervDokumenti.ShraniObrat(id, obrat, True);
    end;
  end;
end;

procedure TdlgRezerv_dokNast.btPDObratiPocistiClick(Sender: TObject);
var id: Integer;
begin
  if grdPredlogeDok_tv.Controller.FocusedRow <> Nil then
  begin
    ShraniNastPredlogeDokumentov;
    grdPredlogeDokObrati_tv.Controller.ClearSelection;
    // Najprej izbrišemo nastavitve obratov
    id := Integer(grdPredlogeDok_tv.Controller.FocusedRow.Values[grdPredlogeDok_tvREZERV_DOK_PREDLOGA_AI.Index]);
    dmSQL.ExecPrm('DELETE FROM REZERV_DOK_PREDLOGA_OBR WHERE REZERV_DOK_PREDLOGA_AI = :ID AND TIP_NAST = 0',
                  'dbRecepc',
                  [id]);
  end;
end;

procedure TdlgRezerv_dokNast.btPEBrisiClick(Sender: TObject);
begin
  if (MessageDlg('Ali ste preprièani, da želite izbrisati predlogo e-pošte ' + dmRezervDokumenti.sqlNastPredlogeEmailovNAZIV.AsString  + '?',mtConfirmation, mbYesNo, 0) = mrYes) then
  begin
    dmKronologija.VpisiKronologijo(0,AppGlob.Uporabnik,Now, 'BRISANJE EMAIL PREDLOGE - PREDLOGA:'+ dmRezervDokumenti.sqlNastPredlogeEmailovNAZIV.AsString + ' PREDLOGA_AI:' + dmRezervDokumenti.sqlNastPredlogeEmailovREZERV_DOK_PREDLOGA_AI.AsString);
    // Najprej izbrišemo nastavitve obratov
    dmSQL.ExecPrm('DELETE FROM REZERV_DOK_PREDLOGA_OBR WHERE REZERV_DOK_PREDLOGA_AI = :ID',
                  'dbRecepc',
                  [dmRezervDokumenti.sqlNastPredlogeEmailovREZERV_DOK_PREDLOGA_AI.AsInteger]);
    // Brisanje predloge
    dmRezervDokumenti.sqlNastPredlogeEmailov.Delete;
  end;
end;

procedure TdlgRezerv_dokNast.btPEDestIzberiVseClick(Sender: TObject);
begin
  IzberiVseObrate(grdPredlogeEposte_tv,
                  grdPredlogeEposteDest_tv,
                  grdPredlogeEposte_tvREZERV_DOK_PREDLOGA_AI,
                  grdPredlogeEposteDest_tvDESTINACIJA_ID);
end;

procedure TdlgRezerv_dokNast.btPEDestPocistiClick(Sender: TObject);
begin
  PocistiObrate(grdPredlogeEposte_tv,
                grdPredlogeEposteDest_tv,
                grdPredlogeEposte_tvREZERV_DOK_PREDLOGA_AI);
end;

procedure TdlgRezerv_dokNast.btPEDodajClick(Sender: TObject);
begin
  dmRezervDokumenti.sqlNastPredlogeEmailov.Append;
  dmRezervDokumenti.sqlNastPredlogeEmailovVRSTA_PREDLOGE.AsInteger := 2;
  dmRezervDokumenti.sqlNastPredlogeEmailovJEZIKOVNA_SKUPINA.AsInteger := 0;
  dmRezervDokumenti.sqlNastPredlogeEmailovV_UPORABI.AsInteger := 2;
  dmRezervDokumenti.sqlNastPredlogeEmailovTIP.AsInteger := 0;
  dmRezervDokumenti.sqlNastPredlogeEmailovSORT.AsInteger := 0;
  grdPredlogeEposteObrati_tv.Controller.ClearSelection;
  if grdPredlogeEposte.CanFocusEx then grdPredlogeEposte.SetFocus;
end;

procedure TdlgRezerv_dokNast.btPEHtmlLoadClick(Sender: TObject);
begin
  if OpenTextFileDialog1.Execute then
  begin
    if not (dmRezervDokumenti.sqlNastPredlogeEmailov.State in [dsEdit, dsInsert])
      then dmRezervDokumenti.sqlNastPredlogeEmailov.Edit;
    memPEHtml.Lines.LoadFromFile(OpenTextFileDialog1.FileName);
  end;
end;

procedure TdlgRezerv_dokNast.btPEKopirajClick(Sender: TObject);
begin
  if dmRezervDokumenti.sqlNastPredlogeEmailov.RecordCount > 0 then
  begin
    if dmRezervDokumenti.KopirajPredlogoDokumenta(dmRezervDokumenti.sqlNastPredlogeEmailov) > 0
    then dmRezervDokumenti.sqlNastPredlogeEmailov.Refresh;
  end;
end;

procedure TdlgRezerv_dokNast.btPEObratiIzberiVseClick(Sender: TObject);
begin
  IzberiVseObrate(grdPredlogeEposte_tv,
                  grdPredlogeEposteObrati_tv,
                  grdPredlogeEposte_tvREZERV_DOK_PREDLOGA_AI,
                  grdPredlogeEposteObrati_tvOBRAT_ID);
end;

procedure TdlgRezerv_dokNast.btPEObratiPocistiClick(Sender: TObject);
begin
  PocistiObrate(grdPredlogeEposte_tv,
                grdPredlogeEposteObrati_tv,
                grdPredlogeEposte_tvREZERV_DOK_PREDLOGA_AI);
end;

procedure TdlgRezerv_dokNast.btPRBrisiClick(Sender: TObject);
begin
  if (MessageDlg('Ali ste preprièani, da želite izbrisati prilogo ' + dmRezervDokumenti.sqlNastPrilogeNAZIV.AsString  + '?',mtConfirmation, mbYesNo, 0) = mrYes) then
  begin
    dmKronologija.VpisiKronologijo(0,AppGlob.Uporabnik,Now, 'BRISANJE PRILOGE - PRILOGA:'+ dmRezervDokumenti.sqlNastPrilogeNAZIV.AsString + ' PREDLOGA_AI:' + dmRezervDokumenti.sqlNastPrilogeREZERV_DOK_PREDLOGA_AI.AsString);
    // Najprej izbrišemo nastavitve obratov
    dmSQL.ExecPrm('DELETE FROM REZERV_DOK_PREDLOGA_OBR WHERE REZERV_DOK_PREDLOGA_AI = :ID',
                  'dbRecepc',
                  [dmRezervDokumenti.sqlNastPrilogeREZERV_DOK_PREDLOGA_AI.AsInteger]);
    // Brisanje predloge
    dmRezervDokumenti.sqlNastPriloge.Delete;
  end;
end;

procedure TdlgRezerv_dokNast.btPRDodajClick(Sender: TObject);
begin
  if OpenDialog1.Execute then
  begin
    if OpenDialog1.FileName <> '' then
    begin
      dmRezervDokumenti.sqlNastPriloge.Append;
      dmRezervDokumenti.sqlNastPrilogeVRSTA_PREDLOGE.AsInteger := 3;
      dmRezervDokumenti.sqlNastPrilogeJEZIKOVNA_SKUPINA.AsInteger := 0;
      dmRezervDokumenti.sqlNastPrilogeV_UPORABI.AsInteger := 2;
      if Integer(cbFilter.Items.Objects[cbFilter.ItemIndex]) = 0
        then dmRezervDokumenti.sqlNastPrilogeTIP.AsInteger := 1
        else dmRezervDokumenti.sqlNastPrilogeTIP.AsInteger := Integer(cbFilter.Items.Objects[cbFilter.ItemIndex]);
      dmRezervDokumenti.sqlNastPrilogeSORT.AsInteger := 0;
      dmRezervDokumenti.sqlNastPrilogePOT_DOKUMENT.AsString := OpenDialog1.FileName;
      dmRezervDokumenti.sqlNastPrilogeNAZIV.AsString := TPath.GetFileNameWithoutExtension(OpenDialog1.FileName);
      dmRezervDokumenti.sqlNastPriloge.Post;
      grdPrilogeObrati_tv.Controller.ClearSelection;
      if grdPriloge.CanFocusEx then grdPriloge.SetFocus;
    end;
  end;
end;

procedure TdlgRezerv_dokNast.btPrilogeDestIzberiVseClick(Sender: TObject);
begin
  IzberiVseObrate(grdPriloge_tv,
                  grdPrilogeDest_tv,
                  grdPriloge_tvREZERV_DOK_PREDLOGA_AI,
                  grdPrilogeDest_tvDESTINACIJA_ID);
end;

procedure TdlgRezerv_dokNast.btPrilogeDestPocistiClick(Sender: TObject);
begin
  PocistiObrate(grdPriloge_tv,
                grdPrilogeDest_tv,
                grdPriloge_tvREZERV_DOK_PREDLOGA_AI);
end;

procedure TdlgRezerv_dokNast.btPrilogeObratiIzberiVseClick(Sender: TObject);
var i, id, obrat: Integer;
begin
  if grdPriloge_tv.Controller.FocusedRow <> Nil then
  begin
    ShraniNastPriloge;
    grdPrilogeObrati_tv.Controller.SelectAll;
    id := Integer(grdPriloge_tv.Controller.FocusedRow.Values[grdPriloge_tvREZERV_DOK_PREDLOGA_AI.Index]);
    for i := 0 to grdPrilogeObrati_tv.DataController.RecordCount - 1 do
    begin
      obrat := Integer(grdPrilogeObrati_tv.DataController.Values[i, grdPrilogeObrati_tvOBRAT_ID.Index]);
      dmRezervDokumenti.ShraniObrat(id, obrat, True);
    end;
  end;
end;

procedure TdlgRezerv_dokNast.btPrilogeObratiPocistiClick(Sender: TObject);
var id: Integer;
begin
  if grdPriloge_tv.Controller.FocusedRow <> Nil then
  begin
    ShraniNastPriloge;
    grdPrilogeObrati_tv.Controller.ClearSelection;
    // Najprej izbrišemo nastavitve obratov
    id := Integer(grdPriloge_tv.Controller.FocusedRow.Values[grdPriloge_tvREZERV_DOK_PREDLOGA_AI.Index]);
    dmSQL.ExecPrm('DELETE FROM REZERV_DOK_PREDLOGA_OBR WHERE REZERV_DOK_PREDLOGA_AI = :ID AND TIP_NAST = 0',
                  'dbRecepc',
                  [id]);
  end;
end;

procedure TdlgRezerv_dokNast.btPosljiTestMailClick(Sender: TObject);
var rez: string;
begin

  if edTestEmail.Text = '' then Exit;

  SMTP.PocistiPrejemnike;
  SMTP.DodajPrejemnika(edTestEmail.Text, True);

  SMTP.posljimail(SMTP_host_prm,
                  SMTP_port_prm,
                  SMTP_user_prm,
                  SMTP_pass_prm,
                  SMTP_UseSSL_prm,
                  SMTP_SSL_VER_prm,
                  AUTHm_prm,
                  EmailNaslov_prm,
                  EmailIme_prm,
                  'To je testno sporoèilo èæžšðÈÆŽŠÐ',
                  'To je vsebina testnega sporoèila èæžšðÈÆŽŠÐ',
                  EmailEncoding_prm,
                  EmailPosiljatelj,
                  Email_poslji_bcc_na_mail_prm,
                  rez);
  if rez = ''
    then ShowMessage('Sporoèilo je poslano!')
    else ShowMessage('Napaka pri pošiljanju sporoèila!' + sLineBreak + sLineBreak + rez);
end;

procedure TdlgRezerv_dokNast.cbFilterChange(Sender: TObject);
begin
  dmRezervDokumenti.FiltrirajNastavitve(Integer(cbFilter.Items.Objects[cbFilter.ItemIndex]));
  dmRezervDokumenti.PripraviNastavitvePredlogeDok(cbPDPrikaziVse.Checked.ToInteger);
  dmRezervDokumenti.PripraviNastavitvePredlogeEmail(cbPEPrikaziVse.Checked.ToInteger);
  dmRezervDokumenti.PripraviNastavitvePriloge(cbPRPrikaziVse.Checked.ToInteger, Integer(cbFilter.Items.Objects[cbFilter.ItemIndex]));
  grdPriloge_tvTIP.Visible := (Integer(cbFilter.Items.Objects[cbFilter.ItemIndex]) = 0);
end;

procedure TdlgRezerv_dokNast.cbPDPrikaziVsePropertiesChange(Sender: TObject);
begin
  dmRezervDokumenti.PripraviNastavitvePredlogeDok(cbPDPrikaziVse.Checked.ToInteger);
end;

procedure TdlgRezerv_dokNast.cbPEPrikaziVsePropertiesChange(Sender: TObject);
begin
  dmRezervDokumenti.PripraviNastavitvePredlogeEmail(cbPEPrikaziVse.Checked.ToInteger);
end;

procedure TdlgRezerv_dokNast.cbPRPrikaziVsePropertiesChange(Sender: TObject);
begin
  dmRezervDokumenti.PripraviNastavitvePriloge(cbPRPrikaziVse.Checked.ToInteger, Integer(cbFilter.Items.Objects[cbFilter.ItemIndex]));
end;

procedure TdlgRezerv_dokNast.chkKopijaPosiljateljuClick(Sender: TObject);
begin
  ShraniNastavitveEmailov(3);
end;

procedure TdlgRezerv_dokNast.cxGridDBColumn9PropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
begin
  PremikEmailNastavitve(AButtonIndex, 6);
end;

procedure TdlgRezerv_dokNast.edtEmlSetRecListExit(Sender: TObject);
begin
  if rbEmlSetRecCustom.Checked then ShraniNastavitveEmailov(3);
end;

procedure TdlgRezerv_dokNast.erPremikObaPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  gridView: TcxCustomGridView;
begin
  if (Sender is TcxButtonEdit) and (TcxButtonEdit(Sender).Parent is TcxGridSite) then
  begin
    gridView := TcxGridSite(TcxButtonEdit(Sender).Parent).GridView;
    if gridView = grdEmailSenderCustom_tv then
      PremikEmailNastavitve(AButtonIndex, 2)
    else if gridView = grdEmailReplyToCustom_tv then
      PremikEmailNastavitve(AButtonIndex, 4)
    else if gridView = grdEmailSkpCustom_tv then
      PremikEmailNastavitve(AButtonIndex, 6);
  end;
end;

procedure TdlgRezerv_dokNast.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  // datamodul messagedlg odklop
  dmRezervDokumenti.OnPotrdiSpremembo := nil;
end;

procedure TdlgRezerv_dokNast.FormCreate(Sender: TObject);
var i: Integer;

  procedure DodajNastavitev(ATip, AID, AJeINI: Integer; const AOpis: string; const APodatek: string = '');
  begin
    memEmailNaslovi.Append;
    memEmailNasloviTipNastavitve.AsInteger := ATip;
    memEmailNasloviIDnastavitve.AsInteger := AID;
    memEmailNasloviJeINI.AsInteger := AJeINI;
    memEmailNasloviOpisNastavitve.AsString := AOpis;
    memEmailNasloviAktivno.AsInteger := 0;
    memEmailNasloviSort.AsInteger := 0;
    memEmailNasloviTrenutniPodatek.AsString := APodatek;
    memEmailNaslovi.Post;
  end;

begin
  // INIT email naslovov
  ConnLocal.Connected := True;
  if memEmailNaslovi.Active then memEmailNaslovi.Close;
  memEmailNaslovi.Active := True;

  for i := 1 to 6 do
  begin
    DodajNastavitev(i, 0, 0, 'Brez Email naslova');
    DodajNastavitev(i, 1, 1, 'Uporabnik - Email');
    DodajNastavitev(i, 2, 1, 'Uporabnik - ReplyTo1 email');
    DodajNastavitev(i, 5, 1, 'Uporabnik - ReplyTo2 email');
    DodajNastavitev(i, 6, 1, 'Predloga - Pošiljatelj email');
    DodajNastavitev(i, 3, 1, 'Predloga - ReplyTo email');
    DodajNastavitev(i, 4, 1, 'INI nastavitev - EMAIL_NASLOV');
    DodajNastavitev(i, 8, 1, 'INI nastavitev - E_MAIL POSLJI BCC NA NASLOV', Email_poslji_bcc_na_mail_prm);
    DodajNastavitev(i, 9, 0, 'Str.mesto - EMAIL NASLOV');
  end;

  cbFilter.Clear;
  cbFilter.AddItem('Vse nastavitve', TObject(0));
  cbFilter.AddItem('Rezervacije', TObject(1));
  cbFilter.AddItem('Raèun', TObject(2));
  cbFilter.AddItem('MICE', TObject(3));

end;

procedure TdlgRezerv_dokNast.FormShow(Sender: TObject);
begin
  UseEdgeBrowser_prm := HTMLEditorUseEdgeBrowser_prm;
  dmRezervDokumenti.PripraviJezikovneSkupine;

  // datamodul messagedlg posredujemo dialog vprašanje
  dmRezervDokumenti.OnPotrdiSpremembo := PotrdiSprememboPredloge;

  cbFilter.ItemIndex := pVirDok;
  dmRezervDokumenti.FiltrirajNastavitve(Integer(cbFilter.Items.Objects[cbFilter.ItemIndex]));
  grdPriloge_tvTIP.Visible := (Integer(cbFilter.Items.Objects[cbFilter.ItemIndex]) = 0);


  dmRezervDokumenti.PripraviNastavitvePredlogeDok(cbPDPrikaziVse.Checked.ToInteger);
  if dmRezervDokumenti.sqlNastPredlogeDokumentov.RecordCount > 0 then grdPredlogeDok_tv.DataController.SelectRows(0, 0);

  dmRezervDokumenti.PripraviNastavitvePredlogeEmail(cbPEPrikaziVse.Checked.ToInteger);
  if dmRezervDokumenti.sqlNastPredlogeEmailov.RecordCount > 0 then grdPredlogeEposte_tv.DataController.SelectRows(0, 0);

  dmRezervDokumenti.PripraviNastavitvePriloge(cbPRPrikaziVse.Checked.ToInteger, Integer(cbFilter.Items.Objects[cbFilter.ItemIndex]));
  if dmRezervDokumenti.sqlNastPriloge.RecordCount > 0 then grdPriloge_tv.DataController.SelectRows(0, 0);

  dmRezervDokumenti.sqlSM.Close;
  dmRezervDokumenti.sqlSM.Active := True;

  dmRezervDokumenti.sqlDestinacije.Close;
  dmRezervDokumenti.sqlDestinacije.Active := True;

  // Vidnost tabov
  PageControl2.TabIndex := 0;
  PageControl3.TabIndex := 0;
  PageControl1.TabIndex := 0;

end;

procedure TdlgRezerv_dokNast.PageControl1Change(Sender: TObject);
begin
  if PageControl1.ActivePage = tsNastavitve then OsveziParametre();
end;

procedure TdlgRezerv_dokNast.OsveziParametre();
var
  Ini: TIniFile;
begin

  if IniFileName <> '' then
  begin
    Ini := TIniFile.Create(IniFileName);
    try
      SMTP_host_prm    := Ini.ReadString('PARAMETRI','SMTP HOST','');
      SMTP_user_prm    := Ini.ReadString('PARAMETRI','SMTP USER','');
      SMTP_pass_prm    := Ini.ReadString('PARAMETRI','SMTP PASS','');
      SMTP_port_prm    := Ini.ReadInteger('PARAMETRI','SMTP PORT',25);
      SMTP_UseSSL_prm  := Ini.ReadString('PARAMETRI','SMTP USE SSL','0') = '1';
      SMTP_SSL_VER_prm  := Ini.ReadString('PARAMETRI','SMTP SSL VER','1') ;
      AUTHm_prm        := Ini.ReadInteger('PARAMETRI','SMTP AUTHM',2);
      EmailEncoding_prm := Ini.ReadString('PARAMETRI','E_MAIL KODIRANJE','UTF-8');
      EmailPosiljatelj := Ini.ReadString('PARAMETRI','E_MAIL DODAJ POSILJATELJA','0') = '1';
      Email_poslji_bcc_na_mail_prm := Ini.ReadString('PARAMETRI','E_MAIL POSLJI BCC NA NASLOV','');
    finally
      Ini.Free;
    end;
  end;

  lblSMTPServer.Caption := SMTP_host_prm;
  lblSMTPUser.Caption := SMTP_user_prm;
  lblSMTPPort.Caption := IntToStr(SMTP_port_prm);
  lblSMTPUseSSL.Caption := BoolToStr(SMTP_UseSSL_prm, True);
  lblSMTPSSLVer.Caption := SMTP_SSL_VER_prm;
  lblSMTPAuthM.Caption := IntToStr(AUTHm_prm);
  lblEmailEncoding.Caption := EmailEncoding_prm;
  lblSendCopyToSender.Caption := BoolToStr(EmailPosiljatelj, True);
  lblSendHiddenCopyToEmail.Caption := Email_poslji_bcc_na_mail_prm
end;

procedure TdlgRezerv_dokNast.PripraviObrate(pGrdTV: TcxGridDBTableView; pQry: TFDQuery);
var
  i, idx: Integer;
  fnd: Boolean;
begin
  try
    // Prej naredimo reset vse onaèenih
    pGrdTV.OnSelectionChanged := nil;
    for i:= 0 to pGrdTV.DataController.RecordCount - 1 do
    begin
      pGrdTV.DataController.ChangeRowSelection(i, False);
    end;

    // Oznaèimo tiste iz query-ja
    if pQry.RecordCount > 0 then
    begin
      if pQry.FieldByName('REZERV_DOK_PREDLOGA_AI').AsInteger > 0 then
      begin
        dmSQL.QueryPrm('SELECT OBRAT_ID FROM REZERV_DOK_PREDLOGA_OBR WHERE REZERV_DOK_PREDLOGA_AI = :ID AND TIP_NAST = 0',
                       'dbRecepc',
                       [pQry.FieldByName('REZERV_DOK_PREDLOGA_AI').AsInteger]);
        for i:= 0 to pGrdTV.DataController.RecordCount - 1 do
        begin
          // Poišèemo to kar je izbrano
          fnd := False;
          dmSQL.SQL.First;
          while not dmSQL.SQL.EOF do
          begin

            if (pGrdTV = grdPredlogeDokDest_tv) or (pGrdTV = grdPredlogeEposteDest_tv) or (pGrdTV = grdPrilogeDest_tv)
              then idx := pGrdTV.GetColumnByFieldName('DESTINACIJA_ID').Index
              else idx := pGrdTV.GetColumnByFieldName('OBRAT_ID').Index;

            if dmSQL.SQL.Fields[0].AsInteger = pGrdTV.DataController.Values[i, idx] then
            begin
              fnd := True;
              Break;
            end;

            dmSQL.SQL.Next;
          end;
          pGrdTV.DataController.ChangeRowSelection(i, fnd);
        end;

      end;
    end;
  finally
    if pGrdTV = grdPredlogeDokObrati_tv then pGrdTV.OnSelectionChanged := grdPredlogeDokObrati_tvSelectionChanged
    else if pGrdTV = grdPredlogeDokDest_tv then pGrdTV.OnSelectionChanged := grdPredlogeDokDest_tvSelectionChanged
    else if pGrdTV = grdPredlogeEposteObrati_tv then pGrdTV.OnSelectionChanged := grdPredlogeEposteObrati_tvSelectionChanged
    else if pGrdTV = grdPredlogeEposteDest_tv then pGrdTV.OnSelectionChanged := grdPredlogeEposteDest_tvSelectionChanged
    else if pGrdTV = grdPrilogeObrati_tv then pGrdTV.OnSelectionChanged := grdPrilogeObrati_tvSelectionChanged
    else if pGrdTV = grdPrilogeDest_tv then pGrdTV.OnSelectionChanged := grdPrilogeDest_tvSelectionChanged;
  end;
end;

procedure TdlgRezerv_dokNast.rbEmlSetRecCustomClick(Sender: TObject);
begin
//  ShraniNastavitveEmailov(3);
  edtEmlSetRec.Enabled := rbEmlSetRecCustom.Checked;
  btnEmlSetRecAdd.Enabled := rbEmlSetRecCustom.Checked;
  edtEmlSetRecList.Enabled := rbEmlSetRecCustom.Checked;
  if edtEmlSetRec.Enabled then edtEmlSetRec.SetFocus;
end;

procedure TdlgRezerv_dokNast.rbEmlSetRecEmptyClick(Sender: TObject);
begin
  ShraniNastavitveEmailov(3);
end;

procedure TdlgRezerv_dokNast.rbEmlSetRecRezClick(Sender: TObject);
begin
  ShraniNastavitveEmailov(3);
end;

procedure TdlgRezerv_dokNast.rbEmlSetReplyToCustomClick(Sender: TObject);
begin
  ShraniNastavitveEmailov(2);
end;

procedure TdlgRezerv_dokNast.rbEmlSetReplyToINIClick(Sender: TObject);
begin
//  LoadNastavitveEmailov(2);
  ShraniNastavitveEmailov(2);
end;

procedure TdlgRezerv_dokNast.rbEmlSetSenderCustomClick(Sender: TObject);
begin
  ShraniNastavitveEmailov(1);
end;

procedure TdlgRezerv_dokNast.LoadNastavitveEmailov(pTipNastavitve: Integer);
var
  nast, p, editorTxt: string;
  nastList, nastPartList: TStringList;
  i, j, maxsort: Integer;
  isINI: Boolean;
  predlogaID, memTipNastavitveINI, memTipNastavitveCustom: Integer;
begin
  if grdPredlogeEposte_tv.Controller.SelectedRowCount < 1 then Exit;

  try

    rbEmlSetSenderINI.OnClick := nil;
    rbEmlSetSenderCustom.OnClick := nil;

    rbEmlSetReplyToINI.OnClick := nil;
    rbEmlSetReplyToCustom.OnClick := nil;

    rbEmlSetRecRez.OnClick := nil;
    rbEmlSetRecCustom.OnClick := nil;

    chkKopijaPosiljatelju.OnClick := nil;

    rbEmlSetSkpINI.OnClick := nil;
    rbEmlSetSkpCustom.OnClick := nil;

    rbEmlSetRecEmpty.OnClick := nil;

    if pTipNastavitve = 1 then
    begin
      memTipNastavitveINI := 1;
      memTipNastavitveCustom := 2;
    end
    else if pTipNastavitve = 2 then
    begin
      memTipNastavitveINI := 3;
      memTipNastavitveCustom := 4;
    end
    else if pTipNastavitve = 3 then
    begin
      edtEmlSetRecList.Text := '';
      edtEmlSetRecList.Properties.Tokens.Clear;
    end
    else if pTipNastavitve = 4 then
    begin
      memTipNastavitveINI := 5;
      memTipNastavitveCustom := 6;
    end;

    isINI := False;
    predlogaID := grdPredlogeEposte_tv.DataController.Values[grdPredlogeEposte_tv.Controller.SelectedRecords[0].RecordIndex, grdPredlogeEposte_tvREZERV_DOK_PREDLOGA_AI.Index];
    // Priprava podatkov za maile - pošiljatelj
//    dmSQL.Query('SELECT NASTAVITEV FROM REZERV_DOK_PREDLOGA_OBR WHERE TIP_NAST = ' + IntToStr(pTipNastavitve) + ' AND REZERV_DOK_PREDLOGA_AI = ' + IntToStr(predlogaID), 'dbRecepc');
    dmSQL.QueryPrm('SELECT NASTAVITEV FROM REZERV_DOK_PREDLOGA_OBR WHERE TIP_NAST = :TIP_NAST AND REZERV_DOK_PREDLOGA_AI = :ID',
                   'dbRecepc',
                   [pTipNastavitve, predlogaID]);
    // Èe ni niè našel potem so ini nastavitve
    if dmSQL.Prazno or (dmSQL.SQL.Fields[0].AsString = '') then
    begin
      isINI := True;
      // Izbrana je ini nastavitev
      if pTipNastavitve = 1 then //Pošiljatelj
      begin
  //      grdEmlSenderINI.Enabled := False;
  //      grdEmailSenderCustom.Enabled := True;
        rbEmlSetSenderINI.Checked := True;
        grdEmlSenderINI.Visible := rbEmlSetSenderINI.Checked;
        grdEmailSenderCustom.Visible := not rbEmlSetSenderINI.Checked;
        chkKopijaPosiljatelju.Checked := False;
      end else if pTipNastavitve = 2 then //ReplyTo
      begin
  //      grdEmlReplyToINI.Enabled := False;
  //      grdEmailReplyToCustom.Enabled := True;
        rbEmlSetReplyToINI.Checked := True;
        grdEmlReplyToINI.Visible := rbEmlSetReplyToINI.Checked;
        grdEmailReplyToCustom.Visible := not rbEmlSetReplyToINI.Checked;
      end else if pTipNastavitve = 3 then //Prejemnik
      begin
        rbEmlSetRecRez.Checked := True;
        edtEmlSetRec.Enabled := not rbEmlSetRecRez.Checked;
        btnEmlSetRecAdd.Enabled := not rbEmlSetRecRez.Checked;
        edtEmlSetRecList.Enabled := not rbEmlSetRecRez.Checked;
        edtEmlSetRecList.Text := '';
        edtEmlSetRecList.Properties.Tokens.Clear;
        chkKopijaPosiljatelju.Checked := False;
      end else if pTipNastavitve = 4 then //Skp
      begin
        rbEmlSetSkpINI.Checked := True;
        grdEmlSkpINI.Visible := rbEmlSetSkpINI.Checked;
        grdEmlSkpCustom.Visible := not rbEmlSetSkpINI.Checked;
      end;

      if pTipNastavitve = 3 then //Prejemnik
      begin

      end else
      begin
        // Èe je prazno poberemo nastavitve od INI
        sqlLocalWork.SQL.Text := 'SELECT * FROM memEmailNaslovi WHERE TipNastavitve = ' + IntToStr(memTipNastavitveINI) + ' AND IDnastavitve = :IDnastavitve';
        memEmailNaslovi.First;
        maxsort := -1;
        while not memEmailNaslovi.Eof do
        begin
          if memEmailNasloviTipNastavitve.AsInteger = memTipNastavitveCustom then  // Za INi nastavitvijo se takoj nahaja custom nastavitev
          begin
            sqlLocalWork.Active := False;
            sqlLocalWork.ParamByName('IDnastavitve').AsInteger := memEmailNasloviIDnastavitve.AsInteger;
            sqlLocalWork.Active := True;
            memEmailNaslovi.Edit;
            memEmailNasloviSort.AsInteger := sqlLocalWork.FieldByName('Sort').AsInteger;
            memEmailNasloviAktivno.AsInteger := sqlLocalWork.FieldByName('Aktivno').AsInteger;
            memEmailNasloviTrenutniPodatek.AsString := sqlLocalWork.FieldByName('TrenutniPodatek').AsString;
            memEmailNaslovi.Post;
            if sqlLocalWork.FieldByName('Sort').AsInteger > maxsort then maxsort := sqlLocalWork.FieldByName('Sort').AsInteger;
          end;
          memEmailNaslovi.Next;

        end;
        // Oštevilèimo do konca tudi neaktivne
        memEmailNaslovi.First;
        while not memEmailNaslovi.Eof do
        begin
          if (memEmailNasloviTipNastavitve.AsInteger = memTipNastavitveCustom) and
             (memEmailNasloviAktivno.AsInteger = 0) then
          begin
            Inc(maxsort);
            memEmailNaslovi.Edit;
            memEmailNasloviSort.AsInteger := maxsort;
            memEmailNaslovi.Post;
          end;
          memEmailNaslovi.Next;
        end;
      end;
    end else
    begin
      isINI := False;
      nast := dmSQL.SQL.Fields[0].AsString;
      nastList := TStringList.Create;
      dmRezervDokumenti.Split('|', nast, nastList);
      for i := 0 to nastList.Count - 1 do
      begin
        if (i = 0) then
        begin
//          if pTipNastavitve = 3 then // Prejemnik
//          begin
            nastPartList := TStringList.Create;
            dmRezervDokumenti.Split(';', nastList[i], nastPartList);
            if (nastPartList[0] = 'TRUE') then isINI := True;
            if pTipNastavitve = 3 then
            begin
              if (nastPartList[0] = 'EMPTY') then rbEmlSetRecEmpty.Checked := True else rbEmlSetRecEmpty.Checked := False;
              if (nastPartList.Count > 1) and (pTipNastavitve = 3)
                then chkKopijaPosiljatelju.Checked := (nastPartList[1] = '1')
            end;
//          end else
//          if (nastList[i] = 'TRUE') then isINI := True;
        end else
        begin
          nastPartList := TStringList.Create;
          dmRezervDokumenti.Split(';', nastList[i], nastPartList);
          if pTipNastavitve = 3 then //Prejemnik
          begin
            // Za prejemnika ni treba parsat ampak samo preberi nastavljene maile in jih zapiši v edtEmlSetRecList
            editorTxt := '';
            edtEmlSetRecList.Text := '';
            edtEmlSetRecList.Properties.Tokens.Clear;
            for j := 0 to nastPartList.Count - 1 do
            begin
              if nastPartList[j] <> '' then
              begin
                editorTxt := edtEmlSetRecList.Text;
                edtEmlSetRecList.Properties.Tokens.Add(nastPartList[j], nastPartList[j], '', nil, -1);
                if (editorTxt <> '') then
                  editorTxt := editorTxt + ';' + nastPartList[j]
                else
                  editorTxt := nastPartList[j];
                edtEmlSetRecList.Text := editorTxt;
              end;
            end;
          end else
          begin
            // Izbrana je custom nastavitev - preberemo iz nastavitve
            memEmailNaslovi.First;
            while not memEmailNaslovi.Eof do
            begin
              if (memEmailNasloviTipNastavitve.AsInteger = memTipNastavitveCustom) and
                 (memEmailNasloviIDnastavitve.AsInteger = StrToInt(nastPartList[0])) then
              begin
                // Najdemo trenutni podatek
                p := '';
                for j := 0 to dmRezervDokumenti.listEmailNaslovi.Count -1 do
                begin
                  // Trenutno podatek je za vsako naszvitev enak zato vzamemo prvega, ki ni prazen
                  if (dmRezervDokumenti.listEmailNaslovi[j].ID = memEmailNasloviIDnastavitve.AsInteger) and
                     (dmRezervDokumenti.listEmailNaslovi[j].Email <> '') then
                  begin
                    p := dmRezervDokumenti.listEmailNaslovi[j].Email;
                    Break;
                  end;
                end;
                memEmailNaslovi.Edit;
                memEmailNasloviSort.AsInteger := i;
                memEmailNasloviAktivno.AsInteger := StrToInt(nastPartList[1]);
                memEmailNasloviTrenutniPodatek.AsString := p;
                memEmailNaslovi.Post;
              end;
              memEmailNaslovi.Next;
            end;
          end;
        end;
      end;
    end;

    if pTipNastavitve = 1 then //Pošiljatelj
    begin
  //    grdEmlSenderINI.Enabled := isINI;
  //    grdEmailSenderCustom.Enabled := not isINI;
      rbEmlSetSenderINI.OnClick := nil;
      rbEmlSetSenderCustom.OnClick := nil;
      if isINI
        then rbEmlSetSenderINI.Checked := True
        else rbEmlSetSenderCustom.Checked := True;
      sqlEmlSenderINI.Active := False;
      sqlEmlSenderINI.Active := True;
      sqlEmlSenderCustom.Active := False;
      sqlEmlSenderCustom.Active := True;
      grdEmlSenderINI.Visible := isINI;
      grdEmailSenderCustom.Visible := not isINI;
      rbEmlSetSenderINI.OnClick := rbEmlSetSenderINIClick;
      rbEmlSetSenderCustom.OnClick := rbEmlSetSenderCustomClick;
    end else if pTipNastavitve = 2 then //ReplyTo
    begin
  //    grdEmlReplyToINI.Enabled := isINI;
  //    grdEmailReplyToCustom.Enabled := not isINI;
      rbEmlSetReplyToINI.OnClick := nil;
      rbEmlSetReplyToCustom.OnClick := nil;
      if isINI
        then rbEmlSetReplyToINI.Checked := True
        else rbEmlSetReplyToCustom.Checked := True;
      sqlEmlReplyToINI.Active := False;
      sqlEmlReplyToINI.Active := True;
      sqlEmlReplyToCustom.Active := False;
      sqlEmlReplyToCustom.Active := True;
      grdEmlReplyToINI.Visible := isINI;
      grdEmailReplyToCustom.Visible := not isINI;
      rbEmlSetReplyToINI.OnClick := rbEmlSetReplyToINIClick;
      rbEmlSetReplyToCustom.OnClick := rbEmlSetReplyToCustomClick;
    end else if pTipNastavitve = 3 then //Prejemnik
    begin
      rbEmlSetRecRez.OnClick := nil;
      rbEmlSetRecCustom.OnClick := nil;
      if (rbEmlSetRecEmpty.Checked = False) then
      begin
        if isINI
          then rbEmlSetRecRez.Checked := True
          else rbEmlSetRecCustom.Checked := True;
      end;
      edtEmlSetRec.Enabled := not rbEmlSetRecRez.Checked;
      btnEmlSetRecAdd.Enabled := not rbEmlSetRecRez.Checked;
      edtEmlSetRecList.Enabled := not rbEmlSetRecRez.Checked;
      rbEmlSetRecRez.OnClick := rbEmlSetRecRezClick;
      rbEmlSetRecCustom.OnClick := rbEmlSetRecCustomClick;
      chkKopijaPosiljatelju.OnClick := chkKopijaPosiljateljuClick;
    end else if pTipNastavitve = 4 then //Skp
    begin
      rbEmlSetSkpINI.OnClick := nil;
      rbEmlSetSkpCustom.OnClick := nil;
      if isINI
        then rbEmlSetSkpINI.Checked := True
        else rbEmlSetSkpCustom.Checked := True;
      sqlEmlSkpINI.Active := False;
      sqlEmlSkpINI.Active := True;
      sqlEmlSkpCustom.Active := False;
      sqlEmlSkpCustom.Active := True;
      grdEmlSkpINI.Visible := isINI;
      grdEmlSkpCustom.Visible := not isINI;
      rbEmlSetSkpINI.OnClick := rbEmlSetSkpINIClick;
      rbEmlSetSkpCustom.OnClick := rbEmlSetSkpCustomClick;
    end;
  finally
    rbEmlSetSenderINI.OnClick := rbEmlSetSenderINIClick;
    rbEmlSetSenderCustom.OnClick := rbEmlSetSenderCustomClick;

    rbEmlSetReplyToINI.OnClick := rbEmlSetReplyToINIClick;
    rbEmlSetReplyToCustom.OnClick := rbEmlSetReplyToCustomClick;

    rbEmlSetRecRez.OnClick := rbEmlSetRecRezClick;
    rbEmlSetRecCustom.OnClick := rbEmlSetRecCustomClick;
    chkKopijaPosiljatelju.OnClick := chkKopijaPosiljateljuClick;

    rbEmlSetSkpINI.OnClick := rbEmlSetSkpINIClick;
    rbEmlSetSkpCustom.OnClick := rbEmlSetSkpCustomClick;

    rbEmlSetRecEmpty.OnClick := rbEmlSetRecEmptyClick;
  end;
end;

procedure TdlgRezerv_dokNast.ShraniNastavitveEmailov(pTipNastavitve: Integer);
var
  useINI: Boolean;
  nast, n:string;
  tipMemNast: Byte;
  predlogaID: Integer;
begin
  if grdPredlogeEposte_tv.Controller.SelectedRowCount < 1 then Exit;

  predlogaID := grdPredlogeEposte_tv.DataController.Values[grdPredlogeEposte_tv.Controller.SelectedRecords[0].RecordIndex, grdPredlogeEposte_tvREZERV_DOK_PREDLOGA_AI.Index];
  nast := '';
  if pTipNastavitve = 1 then  // Pošiljatelj
  begin
    if sqlEmlSenderCustom.State in [dsEdit, dsInsert] then sqlEmlSenderCustom.Post;
    if rbEmlSetSenderCustom.Checked
      then useINI := False
      else useINI := True;
    grdEmlSenderINI.Visible := not rbEmlSetSenderCustom.Checked;
    grdEmailSenderCustom.Visible := rbEmlSetSenderCustom.Checked;
    tipMemNast := 2;
  end
  else if pTipNastavitve = 2 then  // ReplyTo
  begin
    if sqlEmlReplyToCustom.State in [dsEdit, dsInsert] then sqlEmlReplyToCustom.Post;
    if rbEmlSetReplyToCustom.Checked
      then useINI := False
      else useINI := True;
    grdEmlReplyToINI.Visible := not rbEmlSetReplyToCustom.Checked;
    grdEmailReplyToCustom.Visible := rbEmlSetReplyToCustom.Checked;
    tipMemNast := 4;
  end
  else if pTipNastavitve = 3 then  // Prejemnik
  begin
    if rbEmlSetRecCustom.Checked
      then useINI := False
      else useINI := True;
    edtEmlSetRec.Enabled := rbEmlSetRecCustom.Checked;
    btnEmlSetRecAdd.Enabled := rbEmlSetRecCustom.Checked;
    edtEmlSetRecList.Enabled := rbEmlSetRecCustom.Checked;
  end
  else if pTipNastavitve = 4 then  // Bcc
  begin
    if sqlEmlSkpCustom.State in [dsEdit, dsInsert] then sqlEmlSkpCustom.Post;
    if rbEmlSetSkpCustom.Checked
      then useINI := False
      else useINI := True;
    grdEmlSkpINI.Visible := not rbEmlSetSkpCustom.Checked;
    grdEmlSkpCustom.Visible := rbEmlSetSkpCustom.Checked;
    tipMemNast := 6;
  end;

  if useINI
    then nast := 'TRUE'
    else nast := 'FALSE';

  if pTipNastavitve = 3 then
  begin

    if chkKopijaPosiljatelju.Checked
      then n := ';1'
      else n := ';0';

    if (rbEmlSetRecEmpty.Checked) then
    begin
      nast := 'EMPTY';
      nast := nast + n + '|'
    end
    else
    //if (useINI = False) and (edtEmlSetRecList.Text = '') then
    if (rbEmlSetRecCustom.Checked) and (edtEmlSetRecList.Text = '') then
    begin
      ShowMessage('Izbrana je opicija za vnos lastnih prejemnikov, vendar noben prejemnik ni vnešen. Izbrana bo privzeta opcija prejemnika iz rezervacije');
      nast := 'TRUE';
      rbEmlSetRecRez.OnClick := nil;
      rbEmlSetRecCustom.OnClick := nil;
      rbEmlSetRecRez.Checked := True;
      rbEmlSetRecRez.OnClick := rbEmlSetRecRezClick;
      rbEmlSetRecCustom.OnClick := rbEmlSetRecCustomClick;
    end else
      // Prejemnike ne zapisujemo v mem tabelo
      nast := nast + n + '|' + edtEmlSetRecList.Text;
  end else
  begin
    sqlLocalWork.Active := False;
    sqlLocalWork.SQL.Text := 'SELECT * FROM memEmailNaslovi WHERE TipNastavitve = ' + IntToStr(tipMemNast) + ' ORDER BY Sort';
    sqlLocalWork.Active := True;
    sqlLocalWork.First;
    while not sqlLocalWork.Eof do
    begin
      nast := nast + '|' + sqlLocalWork.FieldByName('IDnastavitve').AsString + ';' + sqlLocalWork.FieldByName('Aktivno').AsString;
      sqlLocalWork.Next;
    end;
  end;

  // Shranimo nastavitev
//  dmSQL.Query('SELECT NASTAVITEV FROM REZERV_DOK_PREDLOGA_OBR WHERE TIP_NAST = ' + IntToStr(pTipNastavitve) + ' AND REZERV_DOK_PREDLOGA_AI = ' + IntToStr(predlogaID), 'dbRecepc');
//  if dmSQL.Prazno
//    then dmSQL.Exec('INSERT INTO REZERV_DOK_PREDLOGA_OBR (REZERV_DOK_PREDLOGA_AI, TIP_NAST, NASTAVITEV) VALUES (' + IntToStr(predlogaID) + ', ' + IntToStr(pTipNastavitve) + ', ' + QuotedStr(nast) + ')', 'dbRecepc')
//    else dmSQL.Exec('UPDATE REZERV_DOK_PREDLOGA_OBR SET NASTAVITEV =  ' + QuotedStr(nast) + ' WHERE REZERV_DOK_PREDLOGA_AI = ' + IntToStr(predlogaID) + ' AND TIP_NAST = ' + IntToStr(pTipNastavitve), 'dbRecepc');
  // Shranimo nastavitev
  dmSQL.QueryPrm('SELECT NASTAVITEV FROM REZERV_DOK_PREDLOGA_OBR WHERE TIP_NAST = :TIP_NAST AND REZERV_DOK_PREDLOGA_AI = :ID',
                  'dbRecepc',
                  [pTipNastavitve, predlogaID]);
  if dmSQL.Prazno then
    dmSQL.ExecPrm('INSERT INTO REZERV_DOK_PREDLOGA_OBR (REZERV_DOK_PREDLOGA_AI, TIP_NAST, NASTAVITEV) VALUES (:ID, :TIP_NAST, :NASTAVITEV)',
                  'dbRecepc',
                  [predlogaID, pTipNastavitve, nast])
  else
    dmSQL.ExecPrm('UPDATE REZERV_DOK_PREDLOGA_OBR SET NASTAVITEV = :NASTAVITEV WHERE REZERV_DOK_PREDLOGA_AI = :ID AND TIP_NAST = :TIP_NAST',
                  'dbRecepc',
                  [nast, predlogaID, pTipNastavitve]);
end;

procedure TdlgRezerv_dokNast.rbEmlSetSenderINIClick(Sender: TObject);
begin
//  LoadNastavitveEmailov(1);
  ShraniNastavitveEmailov(1);
end;

procedure TdlgRezerv_dokNast.rbEmlSetSkpCustomClick(Sender: TObject);
begin
  ShraniNastavitveEmailov(4);
end;

procedure TdlgRezerv_dokNast.rbEmlSetSkpINIClick(Sender: TObject);
begin
  ShraniNastavitveEmailov(4);
end;

procedure TdlgRezerv_dokNast.ShraniNastPredlogeDokumentov;
begin
  if dmRezervDokumenti.sqlNastPredlogeDokumentov.State in [dsEdit, dsInsert] then
    dmRezervDokumenti.sqlNastPredlogeDokumentov.Post;
end;

procedure TdlgRezerv_dokNast.ShraniNastPredlogeEposte;
begin
  if dmRezervDokumenti.sqlNastPredlogeEmailov.State in [dsEdit, dsInsert] then
    dmRezervDokumenti.sqlNastPredlogeEmailov.Post;
end;

procedure TdlgRezerv_dokNast.ShraniNastPriloge;
begin
  if dmRezervDokumenti.sqlNastPriloge.State in [dsEdit, dsInsert] then
    dmRezervDokumenti.sqlNastPriloge.Post;
end;

procedure TdlgRezerv_dokNast.grdEmailReplyToCustom_tvEditChanged(Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem);
begin
  ShraniNastavitveEmailov(2);
end;

procedure TdlgRezerv_dokNast.grdEmailSenderCustom_tvAktivnoPropertiesEditValueChanged(Sender: TObject);
begin
  if sqlEmlSenderCustom.State in [dsEdit, dsInsert] then sqlEmlSenderCustom.Post;
end;

procedure TdlgRezerv_dokNast.PremikEmailNastavitve(pButtonIndex, pTipNastavitve: Integer);
var recid, IDnast, SortNast, IDreplace, SortReplace: Integer;
begin
  if ((pTipNastavitve = 2) and (grdEmailSenderCustom_tv.Controller.SelectedRowCount = 1)) or
     ((pTipNastavitve = 4) and (grdEmailReplyToCustom_tv.Controller.SelectedRowCount = 1)) or
     ((pTipNastavitve = 6) and (grdEmailSkpCustom_tv.Controller.SelectedRowCount = 1)) then
  begin
//    if memEmailNaslovi.State in [dsEdit, dsInsert] then memEmailNaslovi.Post;

    if pTipNastavitve = 2 then
    begin
      recid := grdEmailSenderCustom_tv.Controller.SelectedRecords[0].RecordIndex;
      IDnast := grdEmailSenderCustom_tv.DataController.Values[recid, grdEmailSenderCustom_tvIDnastavitve.Index];
      SortNast := grdEmailSenderCustom_tv.DataController.Values[recid, grdEmailSenderCustom_tvSort.Index];
    end
    else if pTipNastavitve = 4 then
    begin
      recid := grdEmailReplyToCustom_tv.Controller.SelectedRecords[0].RecordIndex;
      IDnast := grdEmailReplyToCustom_tv.DataController.Values[recid, grdEmailReplyToCustom_tvIDnastavitve.Index];
      SortNast := grdEmailReplyToCustom_tv.DataController.Values[recid, grdEmailReplyToCustom_tvSort.Index];
    end
    else if pTipNastavitve = 6 then
    begin
      recid := grdEmailSkpCustom_tv.Controller.SelectedRecords[0].RecordIndex;
      IDnast := grdEmailSkpCustom_tv.DataController.Values[recid, grdEmailSkpCustom_tvIDnastavitve.Index];
      SortNast := grdEmailSkpCustom_tv.DataController.Values[recid, grdEmailSkpCustom_tvSort.Index];
    end;

    // Poišèemo zapis s katerim bomo zamenjali sort
    sqlLocalWork.SQL.Text := 'SELECT * FROM memEmailNaslovi WHERE TipNastavitve = ' + IntToStr(pTipNastavitve) + ' AND Sort = :Sort'; // AND Aktivno = 1';
    sqlLocalWork.Active := False;

    if pButtonIndex = 0
      then sqlLocalWork.ParamByName('Sort').AsInteger := (SortNast - 1)
      else sqlLocalWork.ParamByName('Sort').AsInteger := (SortNast + 1);
    sqlLocalWork.Active := True;

    if sqlLocalWork.RecordCount > 0 then
    begin
      IDreplace := sqlLocalWork.FieldByName('IDnastavitve').AsInteger;
      SortReplace := sqlLocalWork.FieldByName('Sort').AsInteger;

      // Naredimo zamenjavo
      sqlLocalWork.Active := False;
      sqlLocalWork.SQL.Text := 'UPDATE memEmailNaslovi SET Sort = :Sort WHERE TipNastavitve = ' + IntToStr(pTipNastavitve) + ' AND IDnastavitve = :IDnastavitve'; // AND Aktivno = 1';

      sqlLocalWork.ParamByName('IDnastavitve').AsInteger := IDnast;
      sqlLocalWork.ParamByName('Sort').AsInteger := SortReplace;
      sqlLocalWork.ExecSQL;

      sqlLocalWork.ParamByName('IDnastavitve').AsInteger := IDreplace;
      sqlLocalWork.ParamByName('Sort').AsInteger := SortNast;
      sqlLocalWork.ExecSQL;

      //Shranimo v bazo in osvežimo
      if pTipNastavitve = 2 then
      begin
        ShraniNastavitveEmailov(1);
        sqlEmlSenderCustom.Close;
        sqlEmlSenderCustom.Active := True;
        sqlEmlSenderCustom.Locate('Sort', SortReplace);
      end
      else if pTipNastavitve = 4 then
      begin
        ShraniNastavitveEmailov(2);
        sqlEmlReplyToCustom.Close;
        sqlEmlReplyToCustom.Active := True;
        sqlEmlReplyToCustom.Locate('Sort', SortReplace);
      end
      else if pTipNastavitve = 6 then
      begin
        ShraniNastavitveEmailov(4);
        sqlEmlSkpCustom.Close;
        sqlEmlSkpCustom.Active := True;
        sqlEmlSkpCustom.Locate('Sort', SortReplace);
      end;
    end;
  end;
end;

procedure TdlgRezerv_dokNast.PripraviEmailNaslove;
var
  predlogaEmailID: Integer;
  i: Integer;
begin
  if not (dmRezervDokumenti.sqlNastPredlogeEmailov.state in [dsInsert]) then
  begin
    predlogaEmailID := 0;
    if grdPredlogeEposte_tv.Controller.SelectedRowCount > 0 then
      predlogaEmailID := grdPredlogeEposte_tv.DataController.Values[grdPredlogeEposte_tv.Controller.SelectedRecords[0].RecordIndex, grdPredlogeEposte_tvREZERV_DOK_PREDLOGA_AI.Index];
    // Email naslovi
    dmRezervDokumenti.PripraviEmailNaslove(predlogaEmailID);
    // Resetiramo nastavitve
    memEmailNaslovi.First;
    while not memEmailNaslovi.Eof do
    begin
      memEmailNaslovi.Edit;
      memEmailNasloviSort.AsInteger := -1;
      memEmailNasloviAktivno.AsInteger := 0;
      memEmailNasloviTrenutniPodatek.AsString := '';
      memEmailNaslovi.Post;
      memEmailNaslovi.Next;
    end;
    sqlEmlSenderINI.Active := False;
    sqlEmlSenderCustom.Active := False;
    // V vsakem primeru pripravimo podatke za INI
    memEmailNaslovi.First;
    while not memEmailNaslovi.Eof do
    begin
      if memEmailNasloviTipNastavitve.AsInteger = 1 then
      // Pošiljatelj
      begin
        if Assigned(dmRezervDokumenti.listEmailNaslovi) then
        begin
          for i := 0 to dmRezervDokumenti.listEmailNaslovi.Count - 1 do
          begin
            if dmRezervDokumenti.listEmailNaslovi[i].IsPosiljatelj then
            begin
              if dmRezervDokumenti.listEmailNaslovi[i].ID = memEmailNasloviIDnastavitve.AsInteger then
              begin
                memEmailNaslovi.Edit;
                memEmailNasloviSort.AsInteger := dmRezervDokumenti.listEmailNaslovi[i].PosiljateljSort + 1;
                // V arrayu se zaène z 0
                memEmailNasloviAktivno.AsInteger := 1;
                memEmailNaslovi.Post;
                Break;
              end;
            end;
          end;
        end;
      end
      else if memEmailNasloviTipNastavitve.AsInteger = 3 then
      // ReplyTo
      begin
        if Assigned(dmRezervDokumenti.listEmailNaslovi) then
        begin
          for i := 0 to dmRezervDokumenti.listEmailNaslovi.Count - 1 do
          begin
            if dmRezervDokumenti.listEmailNaslovi[i].IsReplyTo then
            begin
              if dmRezervDokumenti.listEmailNaslovi[i].ID = memEmailNasloviIDnastavitve.AsInteger then
              begin
                memEmailNaslovi.Edit;
                memEmailNasloviSort.AsInteger := dmRezervDokumenti.listEmailNaslovi[i].ReplyToSort + 1;
                // V arrayu se zaène z 0
                memEmailNasloviAktivno.AsInteger := 1;
                memEmailNaslovi.Post;
                Break;
              end;
            end;
          end;
        end;
      end
      else if memEmailNasloviTipNastavitve.AsInteger = 5 then
      // Skp
      begin
        if Assigned(dmRezervDokumenti.listEmailNaslovi) then
        begin
          for i := 0 to dmRezervDokumenti.listEmailNaslovi.Count - 1 do
          begin
            if dmRezervDokumenti.listEmailNaslovi[i].isBcc then
            begin
              if dmRezervDokumenti.listEmailNaslovi[i].ID = memEmailNasloviIDnastavitve.AsInteger then
              begin
                memEmailNaslovi.Edit;
                memEmailNasloviSort.AsInteger := dmRezervDokumenti.listEmailNaslovi[i].BccSort + 1;
                // V arrayu se zaène z 0
                memEmailNasloviAktivno.AsInteger := 1;
                memEmailNaslovi.Post;
                Break;
              end;
            end;
          end;
        end;
      end;
      memEmailNaslovi.Next;
    end;
    // Napolnimo trenutni podatek
    if Assigned(dmRezervDokumenti.listEmailNaslovi) then
    begin
      memEmailNaslovi.First;
      while not memEmailNaslovi.Eof do
      begin
        for i := 0 to dmRezervDokumenti.listEmailNaslovi.Count - 1 do
        begin
          if dmRezervDokumenti.listEmailNaslovi[i].ID = memEmailNasloviIDnastavitve.AsInteger then
          begin
            memEmailNaslovi.Edit;
            memEmailNasloviTrenutniPodatek.AsString := dmRezervDokumenti.listEmailNaslovi[i].Email;
            memEmailNaslovi.Post;
            Break;
          end;
        end;
        memEmailNaslovi.Next;
      end;
    end;
    //Sender
    LoadNastavitveEmailov(1);
    //ReplyTo
    LoadNastavitveEmailov(2);
    //Prejemnik
    LoadNastavitveEmailov(3);
    //Skp
    LoadNastavitveEmailov(4);
  end;

end;

procedure TdlgRezerv_dokNast.grdEmailSenderCustom_tvColumn1GetProperties(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AProperties: TcxCustomEditProperties);
var
  jePrva, jeZadnja: Boolean;
begin
  if (ARecord = nil) or (not ARecord.IsData) then
    Exit;

  jePrva := (ARecord.Index = 0);
  jeZadnja := (ARecord.Index = Sender.GridView.ViewData.RecordCount - 1);

  if jePrva and jeZadnja then
    AProperties := erPremikNoben.Properties
  else if jePrva then
    AProperties := erPremikBrezGor.Properties
  else if jeZadnja then
    AProperties := erPremikBrezDol.Properties
  else
    AProperties := erPremikOba.Properties;
end;

procedure TdlgRezerv_dokNast.grdEmailSenderCustom_tvColumn1PropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
begin
  PremikEmailNastavitve(AButtonIndex, 2);
end;

procedure TdlgRezerv_dokNast.grdEmailSenderCustom_tvCustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  // Za NEAKTIVNE obarvamo tekst v style styleStornoVrstica
  if (AViewInfo.GridRecord.Values[TcxGridDBTableView(Sender).GetColumnByFieldName('Aktivno').Index] = 0)
  then
    if AViewInfo.Selected
      then ACanvas.Font.Color := TColor(rgb(235, 235, 235))
      else ACanvas.Font.Color := TColor(rgb(129, 129, 129)); // frmStyles.styleStornoVrstica.TextColor;
end;

procedure TdlgRezerv_dokNast.grdEmailSenderCustom_tvEditChanged(Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem);
begin
  ShraniNastavitveEmailov(1);
end;

procedure TdlgRezerv_dokNast.grdEmailSkpCustom_tvEditChanged(Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem);
begin
  ShraniNastavitveEmailov(4);
end;

procedure TdlgRezerv_dokNast.grdPredlogeDokDest_tvSelectionChanged(Sender: TcxCustomGridTableView);
begin
  ShraniIzbiroObrata(grdPredlogeDok_tv,
                     grdPredlogeDokDest_tv,
                     grdPredlogeDok_tvREZERV_DOK_PREDLOGA_AI,
                     grdPredlogeDokDest_tvDESTINACIJA_ID);
end;

procedure TdlgRezerv_dokNast.grdPredlogeDokExit(Sender: TObject);
begin
  ShraniNastPredlogeDokumentov();
end;

procedure TdlgRezerv_dokNast.grdPredlogeDokObratiEnter(Sender: TObject);
begin
  ShraniNastPredlogeDokumentov;
end;

procedure TdlgRezerv_dokNast.grdPredlogeDokObrati_tvMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  AHitTest: TcxCustomGridHitTest;
//  selectedRecord: TcxCustomGridRecord;
  recID: Integer;
  isChecked: Boolean;
  gridTv: TcxCustomGridView;
begin
//  if grdPredlogeDokObrati_tv.Controller.IsFilterRowFocused then Exit;
//  if (Sender as TcxGridDBTableView).Controller.IsFilterRowFocused then Exit;
//  if TcxGridSite(Sender).GridView.Controller.IsFilterRowFocused then Exit;
  if (Button = mbLeft) or (Button = mbRight) then
  begin
    recID := -1;
    AHitTest := TcxGridSite(Sender).ViewInfo.GetHitTest(X, Y);   // Kaj je rezultat hitesta preveriš z AHitTest.classname

    // Ni potrebno, ker spodaj preverjam recid
//    if (AHitTest is TcxGridFilterHitTest) then Exit;

    // Èe je kliknil znotraj checkboxa premaknemo hit test na celico desno
    // Problem je ker se pri izbiri checkboxa fokusiranje zgodi naknadno zato lahko oznaèimo na zadnje fokusirano celico.
    // Drugega naèina kako najti izbrani zapis nisem našel - ZL 13.2.2020
    if (AHitTest is TcxGridCheckBoxHitTest) then
    begin
      Exit; // Gremo ven, ker se tukaj že naredi izbira zapisa
//      AHitTest := TcxGridSite(Sender).ViewInfo.GetHitTest(X + 15, Y);
    end;

    if (AHitTest is TcxGridRecordCellHitTest) then // Oznaèil je celico v gridu
    begin
      recID := TcxGridRecordCellHitTest(AHitTest).GridRecord.Index;
    end
    else if (AHitTest is TcxGridRowIndicatorHitTest) then  // Oznaèil je indikator zapisa v gridu
    begin
      recID := TcxGridRowIndicatorHitTest(AHitTest).GridRecord.Index;
    end;

    // Èe nismo uspeli doloèit zapisa naredimo Exit da prepreèimo napako
    if recID < 0 then Exit;

    gridTv := TcxGridSite(Sender).GridView;

    // Preverimo èe je izbran
    isChecked := gridTv.DataController.IsRowSelected(recID);
    // Obrnemo izbiro
    if isChecked then
      gridTv.DataController.ChangeRowSelection(recID, False)
    else
      gridTv.DataController.ChangeRowSelection(recID, True);

  end;
end;

procedure TdlgRezerv_dokNast.grdPredlogeDokObrati_tvSelectionChanged(Sender: TcxCustomGridTableView);
var id, obrat: Integer;
begin
  if (grdPredlogeDokObrati_tv.Controller.FocusedRowIndex >= 0) then
  begin
    if (grdPredlogeDok_tv.Controller.FocusedRow.Values[grdPredlogeDok_tvREZERV_DOK_PREDLOGA_AI.Index] <> Null) then
    begin
      id := Integer(grdPredlogeDok_tv.Controller.FocusedRow.Values[grdPredlogeDok_tvREZERV_DOK_PREDLOGA_AI.Index]);
      obrat := Integer(grdPredlogeDokObrati_tv.Controller.FocusedRow.Values[grdPredlogeDokObrati_tvOBRAT_ID.Index]);

      dmRezervDokumenti.ShraniObrat(id, obrat, grdPredlogeDokObrati_tv.DataController.IsRowSelected(grdPredlogeDokObrati_tv.Controller.FocusedRowIndex ));
    end else
    begin
      grdPredlogeDokObrati_tv.DataController.ChangeRowSelection(grdPredlogeDokObrati_tv.Controller.FocusedRowIndex , False);
    end;
  end;
end;

procedure TdlgRezerv_dokNast.grdPredlogeDok_tvCustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  // Za NEAKTIVNE obarvamo tekst v style styleStornoVrstica
  if (AViewInfo.GridRecord.Values[TcxGridDBTableView(Sender).GetColumnByFieldName('V_UPORABI').Index] = 2) or
     ((AViewInfo.GridRecord.Values[TcxGridDBTableView(Sender).GetColumnByFieldName('VELJA_OD').Index] <> Null) and (VarToDateTime(AViewInfo.GridRecord.Values[TcxGridDBTableView(Sender).GetColumnByFieldName('VELJA_OD').Index]) > Date) ) or
     ((AViewInfo.GridRecord.Values[TcxGridDBTableView(Sender).GetColumnByFieldName('VELJA_DO').Index] <> Null) and (VarToDateTime(AViewInfo.GridRecord.Values[TcxGridDBTableView(Sender).GetColumnByFieldName('VELJA_DO').Index]) < Date))
  then
    if AViewInfo.Selected
      then ACanvas.Font.Color := TColor(rgb(235, 235, 235))
      else ACanvas.Font.Color := TColor(rgb(129, 129, 129)); // frmStyles.styleStornoVrstica.TextColor;
end;

procedure TdlgRezerv_dokNast.grdPredlogeDok_tvFocusedRecordChanged(Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
var i:Byte;
begin
  i := JeVidenZavihekDestinacija(dmRezervDokumenti.sqlNastPredlogeDokumentovVRSTA_PREDLOGE.AsInteger,
                                 dmRezervDokumenti.sqlNastPredlogeDokumentovTIP.AsInteger);
  tsPDDest.TabVisible := True;
  tsPDObrati.TabVisible := True;
  tsPDDest.TabVisible := (i = 1);
  tsPDObrati.TabVisible := (i = 0);

  if PageControl2.ActivePage = tsPDPredogled then LoadHtmlPreview1(memPDHtml.Text);
//  if PageControl2.ActivePage = tsPDObrati then PripraviObrate(grdPredlogeDokObrati_tv, dmRezervDokumenti.sqlNastPredlogeDokumentov);
//  if PageControl2.ActivePage = tsPDDest then PripraviObrate(grdPredlogeDokDest_tv, dmRezervDokumenti.sqlNastPredlogeDokumentov);

  if i = 0
    then PripraviObrate(grdPredlogeDokObrati_tv, dmRezervDokumenti.sqlNastPredlogeDokumentov)
    else PripraviObrate(grdPredlogeDokDest_tv, dmRezervDokumenti.sqlNastPredlogeDokumentov);
end;

procedure TdlgRezerv_dokNast.grdPredlogeEposteDest_tvSelectionChanged(Sender: TcxCustomGridTableView);
begin
  ShraniIzbiroObrata(grdPredlogeEposte_tv,
                     grdPredlogeEposteDest_tv,
                     grdPredlogeEposte_tvREZERV_DOK_PREDLOGA_AI,
                     grdPredlogeEposteDest_tvDESTINACIJA_ID);
end;

procedure TdlgRezerv_dokNast.grdPredlogeEposteExit(Sender: TObject);
begin
  ShraniNastPredlogeEposte();
end;

procedure TdlgRezerv_dokNast.grdPredlogeEposteObrati_tvSelectionChanged(Sender: TcxCustomGridTableView);
begin
  ShraniIzbiroObrata(grdPredlogeEposte_tv,
                     grdPredlogeEposteObrati_tv,
                     grdPredlogeEposte_tvREZERV_DOK_PREDLOGA_AI,
                     grdPredlogeEposteObrati_tvOBRAT_ID);
end;

procedure TdlgRezerv_dokNast.grdPredlogeEposte_tvFocusedRecordChanged(Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
var i:Byte;
begin
  i := JeVidenZavihekDestinacija(dmRezervDokumenti.sqlNastPredlogeEmailovVRSTA_PREDLOGE.AsInteger, dmRezervDokumenti.sqlNastPredlogeEmailovTIP.AsInteger);
  tsPEDest.TabVisible := True;
  tsPEObrati.TabVisible := True;
  tsPEDest.TabVisible := (i = 1);
  tsPEObrati.TabVisible := (i = 0);

  if PageControl3.ActivePage = tsPEPredogled then LoadHtmlPreview2(memPEHtml.Text);
//  if PageControl3.ActivePage = tsPEObrati then PripraviObrate(grdPredlogeEposteObrati_tv, dmRezervDokumenti.sqlNastPredlogeEmailov);
//  if PageControl3.ActivePage = tsPEDest then PripraviObrate(grdPredlogeEposteDest_tv, dmRezervDokumenti.sqlNastPredlogeEmailov);

  if i = 0
      then PripraviObrate(grdPredlogeEposteObrati_tv, dmRezervDokumenti.sqlNastPredlogeEmailov)
      else PripraviObrate(grdPredlogeEposteDest_tv, dmRezervDokumenti.sqlNastPredlogeEmailov);

  PripraviEmailNaslove;
end;


procedure TdlgRezerv_dokNast.grdPrilogeDest_tvSelectionChanged(Sender: TcxCustomGridTableView);
begin
  ShraniIzbiroObrata(grdPriloge_tv,
                     grdPrilogeDest_tv,
                     grdPriloge_tvREZERV_DOK_PREDLOGA_AI,
                     grdPrilogeDest_tvDESTINACIJA_ID);
end;

procedure TdlgRezerv_dokNast.grdPrilogeExit(Sender: TObject);
begin
  ShraniNastPriloge();
end;

procedure TdlgRezerv_dokNast.grdPrilogeObrati_tvSelectionChanged(Sender: TcxCustomGridTableView);
var id, obrat: Integer;
begin
  if (grdPrilogeObrati_tv.Controller.FocusedRowIndex >= 0) then
  begin
    if (grdPriloge_tv.DataController.Values[grdPriloge_tv.Controller.FocusedRowIndex, grdPriloge_tvREZERV_DOK_PREDLOGA_AI.Index] <> Null) then
    begin
      id := Integer(grdPriloge_tv.DataController.Values[grdPriloge_tv.Controller.FocusedRowIndex, grdPriloge_tvREZERV_DOK_PREDLOGA_AI.Index]);
      obrat :=Integer(grdPrilogeObrati_tv.DataController.Values[grdPrilogeObrati_tv.Controller.FocusedRowIndex, grdPrilogeObrati_tvOBRAT_ID.Index]);

      dmRezervDokumenti.ShraniObrat(id, obrat, grdPrilogeObrati_tv.DataController.IsRowSelected(grdPrilogeObrati_tv.Controller.FocusedRowIndex));
    end else
    begin
      grdPrilogeObrati_tv.DataController.ChangeRowSelection(grdPrilogeObrati_tv.Controller.FocusedRowIndex, False);
    end;
  end;
end;

procedure TdlgRezerv_dokNast.grdPriloge_tvDblClick(Sender: TObject);
var filepath: string;
begin
  OdpriIzbranoPrilogo;
end;

procedure TdlgRezerv_dokNast.grdPriloge_tvFocusedRecordChanged(Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
var i:Byte;
begin
  i := JeVidenZavihekDestinacija(dmRezervDokumenti.sqlNastPrilogeVRSTA_PREDLOGE.AsInteger, dmRezervDokumenti.sqlNastPrilogeTIP.AsInteger);
  tsPRDest.TabVisible := True;
  tsPRObrati.TabVisible := True;
  tsPRDest.TabVisible := (i = 1);
  tsPRObrati.TabVisible := (i = 0);
  if i = 0
    then PripraviObrate(grdPrilogeObrati_tv, dmRezervDokumenti.sqlNastPriloge)
    else PripraviObrate(grdPrilogeDest_tv, dmRezervDokumenti.sqlNastPriloge);
end;

procedure TdlgRezerv_dokNast.grdPriloge_tvPREDOGLEDPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
begin
  OdpriIzbranoPrilogo;
end;

procedure TdlgRezerv_dokNast.HtmlViewer1ImageRequest(Sender: TObject; const SRC: ThtString; var Stream: TStream);
begin
  NaloziSlikoZaHtmlViewer(SRC, Stream);
end;

procedure TdlgRezerv_dokNast.HtmlViewer2ImageRequest(Sender: TObject; const SRC: ThtString ; var Stream: TStream);
begin
  NaloziSlikoZaHtmlViewer(SRC, Stream);
end;

procedure TdlgRezerv_dokNast.memPDHtmlChange(Sender: TObject);
begin
  if PageControl2.ActivePage = tsPDHtml then LoadHtmlPreview1(memPDHtml.Text);
end;

procedure TdlgRezerv_dokNast.memPDHtmlExit(Sender: TObject);
begin
//  ShraniNastPredlogeDokumentov;
end;

procedure TdlgRezerv_dokNast.memPEHtmlChange(Sender: TObject);
begin
  if PageControl3.ActivePage = tsPEHtml then LoadHtmlPreview2(memPEHtml.Text);
end;

procedure TdlgRezerv_dokNast.tsPDObratiShow(Sender: TObject);
begin
  PripraviObrate(grdPredlogeDokObrati_tv, dmRezervDokumenti.sqlNastPredlogeDokumentov);
end;

procedure TdlgRezerv_dokNast.tsPDPredogledShow(Sender: TObject);
begin
  LoadHtmlPreview1(memPDHtml.Text);
end;

procedure TdlgRezerv_dokNast.tsPEObratiShow(Sender: TObject);
begin
  PripraviObrate(grdPredlogeEposteObrati_tv, dmRezervDokumenti.sqlNastPredlogeEmailov);
end;

procedure TdlgRezerv_dokNast.tsPEPredogledShow(Sender: TObject);
begin
  LoadHtmlPreview2(memPEHtml.Text);
end;

procedure TdlgRezerv_dokNast.tsPRShow(Sender: TObject);
begin
  PripraviObrate(grdPrilogeObrati_tv, dmRezervDokumenti.sqlNastPriloge);
end;

function TdlgRezerv_dokNast.JeVidenZavihekDestinacija(pVrsta, pTip: Integer): Byte;
begin
  // Doloèi ali bo viden zavihek Obrat ali Destinacija. Za MICE se uporablja destinacija
  case pVrsta of
    1:  // Predloge dokumentov
    begin
      case pTip of
        11,12,14,15: Result := 1;  // Kongresne predloge
        else Result := 0;
      end;
    end;
    2:  // Predloge malov
    begin
      case pTip of
        11,12,14,15: Result := 1;  // Kongresne predloge mailov
        else Result := 0;
      end;
    end;
    3:  // Priloge
    begin
      case pTip of
        3: Result := 1;  // Kongresne priloge
        else Result := 0;
      end;
    end;
    else Result := 0;
  end;
end;

procedure TdlgRezerv_dokNast.OdpriIzbranoPrilogo;
var
  filepath: string;
begin
  if (grdPriloge_tv.Controller.SelectedRowCount = 0) or
     (grdPriloge_tv.Controller.FocusedRow = nil) or
     (not grdPriloge_tv.Controller.FocusedRow.IsData) then
    Exit;

  filepath := Trim(VarToStr(grdPriloge_tv.DataController.Values[
    grdPriloge_tv.Controller.SelectedRecords[0].RecordIndex,
    grdPriloge_tvPOT_DOKUMENT.Index]));
  if filepath = '' then
    Exit;

  Screen.Cursor := crHourGlass;
  try
    ShellExecute(Handle, 'open', PChar(filepath), nil, nil, SW_SHOWNORMAL);
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TdlgRezerv_dokNast.NaloziSlikoZaHtmlViewer(const ASRC: ThtString; var AStream: TStream);
var
  wStrm: TMemoryStream;
  sSrc: string;
begin
  sSrc := string(ASRC);
  if sSrc.StartsWith('HTTP://', True) or sSrc.StartsWith('HTTPS://', True) then
  begin
    wStrm := TMemoryStream.Create;
    try
      NetHTTPRequest1.Get(sSrc, wStrm);
      AStream := wStrm;
    except
      wStrm.Free;
      AStream := nil;
    end;
  end;
end;

procedure TdlgRezerv_dokNast.IzberiVseObrate(AMasterTV, ADetailTV: TcxGridDBTableView;
  AMasterIDCol, ADetailIDCol: TcxGridDBColumn);
var
  i, id, obrat: Integer;
begin
  if AMasterTV.Controller.FocusedRow = nil then
    Exit;

  if (AMasterTV.DataController.DataSet <> nil) and
     (AMasterTV.DataController.DataSet.State in [dsEdit, dsInsert]) then
    AMasterTV.DataController.DataSet.Post;

  ADetailTV.Controller.SelectAll;
  id := Integer(AMasterTV.Controller.FocusedRow.Values[AMasterIDCol.Index]);
  for i := 0 to ADetailTV.DataController.RecordCount - 1 do
  begin
    obrat := Integer(ADetailTV.DataController.Values[i, ADetailIDCol.Index]);
    dmRezervDokumenti.ShraniObrat(id, obrat, True);
  end;
end;

procedure TdlgRezerv_dokNast.PocistiObrate(AMasterTV, ADetailTV: TcxGridDBTableView;
  AMasterIDCol: TcxGridDBColumn);
var
  id: Integer;
begin
  if AMasterTV.Controller.FocusedRow = nil then
    Exit;

  if AMasterTV.DataController.DataSet.State in [dsEdit, dsInsert] then
    AMasterTV.DataController.DataSet.Post;

  ADetailTV.Controller.ClearSelection;
  id := Integer(AMasterTV.Controller.FocusedRow.Values[AMasterIDCol.Index]);
  dmSQL.ExecPrm('DELETE FROM REZERV_DOK_PREDLOGA_OBR WHERE REZERV_DOK_PREDLOGA_AI = :ID AND TIP_NAST = 0',
                'dbRecepc',
                [id]);
end;

procedure TdlgRezerv_dokNast.ShraniIzbiroObrata(AMasterTV, ADetailTV: TcxGridDBTableView;
  AMasterIDCol, ADetailIDCol: TcxGridDBColumn);
var
  id, obrat: Integer;
begin
  if (AMasterTV.Controller.FocusedRow = nil) or
     (ADetailTV.Controller.FocusedRow = nil) then
    Exit;

  if AMasterTV.Controller.FocusedRow.Values[AMasterIDCol.Index] <> Null then
  begin
    id := Integer(AMasterTV.Controller.FocusedRow.Values[AMasterIDCol.Index]);
    obrat := Integer(ADetailTV.Controller.FocusedRow.Values[ADetailIDCol.Index]);
    dmRezervDokumenti.ShraniObrat(
      id, obrat, ADetailTV.DataController.IsRowSelected(ADetailTV.Controller.FocusedRowIndex));
  end
  else
    ADetailTV.DataController.ChangeRowSelection(ADetailTV.Controller.FocusedRowIndex, False);
end;

function TdlgRezerv_dokNast.PotrdiSprememboPredloge(const ASporocilo: string): Boolean;
begin
  Result := MessageDlg(ASporocilo, mtConfirmation, [mbYes, mbNo], 0) = mrYes;
end;

function TdlgRezerv_dokNast.GetEdgeUserDataFolder: string;
var
  LBaseDir, LAppName: string;
begin
  LBaseDir := GetEnvironmentVariable('LOCALAPPDATA');
  if LBaseDir = '' then
    LBaseDir := TPath.GetTempPath;
  LAppName := ChangeFileExt(ExtractFileName(ParamStr(0)), '');
  if LAppName = '' then
    LAppName := 'AI_Recepcija';
  Result := TPath.Combine(TPath.Combine(LBaseDir, LAppName), 'WebView2');
end;

procedure TdlgRezerv_dokNast.SetUseEdgeBrowser(const Value: Boolean);
begin
  FUseEdgeBrowser := Value;
  HtmlViewer1.Visible := not FUseEdgeBrowser;
  HtmlViewer2.Visible := not FUseEdgeBrowser;
  if FUseEdgeBrowser then
  begin
    if FEdgeViewer1 <> nil then
      FEdgeViewer1.Visible := True;
    if FEdgeViewer2 <> nil then
      FEdgeViewer2.Visible := True;
  end
  else
  begin
    if FEdgeViewer1 <> nil then
      FEdgeViewer1.Visible := False;
    if FEdgeViewer2 <> nil then
      FEdgeViewer2.Visible := False;
  end;
end;

function TdlgRezerv_dokNast.GetEdgeViewer1: TEdgeBrowser;
begin
  if FEdgeViewer1 = nil then
  begin
    FEdgeViewer1 := TEdgeBrowser.Create(Self);
    FEdgeViewer1.Parent := tsPDPredogled;
    FEdgeViewer1.Align := alClient;
    FEdgeViewer1.UserDataFolder := GetEdgeUserDataFolder;
    FEdgeViewer1.OnCreateWebViewCompleted := EdgeViewer1CreateWebViewCompleted;
    FEdgeViewer1.CreateWebView;
  end;
  Result := FEdgeViewer1;
end;

function TdlgRezerv_dokNast.GetEdgeViewer2: TEdgeBrowser;
begin
  if FEdgeViewer2 = nil then
  begin
    FEdgeViewer2 := TEdgeBrowser.Create(Self);
    FEdgeViewer2.Parent := tsPEPredogled;
    FEdgeViewer2.Align := alClient;
    FEdgeViewer2.UserDataFolder := GetEdgeUserDataFolder;
    FEdgeViewer2.OnCreateWebViewCompleted := EdgeViewer2CreateWebViewCompleted;
    FEdgeViewer2.CreateWebView;
  end;
  Result := FEdgeViewer2;
end;

procedure TdlgRezerv_dokNast.LoadHtmlPreview1(const AHtml: string);
var
  LEdge: TEdgeBrowser;
begin
  if FUseEdgeBrowser then
  begin
    FPendingHtml1 := AHtml;
    if PageControl2.ActivePage = tsPDPredogled then
    begin
      LEdge := GetEdgeViewer1;
      if LEdge.WebViewCreated then
        LEdge.NavigateToString(AHtml)
      else
        LEdge.CreateWebView;
    end;
  end
  else
    HtmlViewer1.LoadFromString(AHtml);
end;

procedure TdlgRezerv_dokNast.LoadHtmlPreview2(const AHtml: string);
var
  LEdge: TEdgeBrowser;
begin
  if FUseEdgeBrowser then
  begin
    FPendingHtml2 := AHtml;
    if PageControl3.ActivePage = tsPEPredogled then
    begin
      LEdge := GetEdgeViewer2;
      if LEdge.WebViewCreated then
        LEdge.NavigateToString(AHtml)
      else
        LEdge.CreateWebView;
    end;
  end
  else
    HtmlViewer2.LoadFromString(AHtml);
end;

procedure TdlgRezerv_dokNast.EdgeViewer1CreateWebViewCompleted(Sender: TCustomEdgeBrowser; AResult: HResult);
begin
  if Succeeded(AResult) then
  begin
    if FPendingHtml1 <> '' then
      Sender.NavigateToString(FPendingHtml1);
  end
  else
  begin
    if FEdgeViewer1 <> nil then
      FEdgeViewer1.Visible := False;
    HtmlViewer1.Visible := True;
    if FPendingHtml1 <> '' then
      HtmlViewer1.LoadFromString(FPendingHtml1);
  end;
end;

procedure TdlgRezerv_dokNast.EdgeViewer2CreateWebViewCompleted(Sender: TCustomEdgeBrowser; AResult: HResult);
begin
  if Succeeded(AResult) then
  begin
    if FPendingHtml2 <> '' then
      Sender.NavigateToString(FPendingHtml2);
  end
  else
  begin
    if FEdgeViewer2 <> nil then
      FEdgeViewer2.Visible := False;
    HtmlViewer2.Visible := True;
    if FPendingHtml2 <> '' then
      HtmlViewer2.LoadFromString(FPendingHtml2);
  end;
end;

end.

