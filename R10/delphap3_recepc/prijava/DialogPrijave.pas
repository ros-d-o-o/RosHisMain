unit DialogPrijave;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms,
  Dialogs,  StdCtrls, Buttons, ExtCtrls, ComCtrls, Mask, DBCtrls,
  wwdbedit, Wwdotdot, Wwdbcomb, Db, wwdbdatetimepicker,
  Wwdatsrc, wwdblook, Menus, Grids, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit, cxDBEdit, dxSkinsCore,
  dxSkinOffice2010Blue, DIALOGOSNOVA,
  FormROpombe, DataROpomba, cxMaskEdit, cxDropDownEdit, cxCheckBox;


//{$DEFINE HIT_GOST}

type Tkodiraj=function(str:ShortString):ShortString;
type TDEkodiraj=function(str:ShortString):ShortString;

type
  TdlgPrijave = class(TForm)
    pnlButtons: TPanel;
    Panel1: TPanel;
    ScrollBox1: TScrollBox;
    Label1: TLabel;
    PRIJAVA_ID: TDBEdit;
    Panel2: TPanel;
    Panel3: TPanel;
    Panel4: TPanel;
    Label2: TLabel;
    GOST_ID: TDBEdit;
    Label3: TLabel;
    podatki2: TEdit;
    Label4: TLabel;
    podatki3: TEdit;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    podatki4: TEdit;
    podatki5: TEdit;
    SpeedButton1: TSpeedButton;
    btnOK_vpis: TBitBtn;
    btnOK_ohrani: TBitBtn;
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
    Edit1: TEdit;
    Edit2: TEdit;
    pnlIme: TPanel;
    podatki1: TEdit;
    sqlCeniki: TFDQuery;
    sqlCenikiNAZIV: TStringField;
    sqlCenikiCENIK_ID: TFloatField;
    lblF4: TSpeedButton;
    lblF5: TSpeedButton;
    popGost: TPopupMenu;
    miHotelska: TMenuItem;
    miIgralniska: TMenuItem;
    Button1: TBitBtn;
    Panel5: TPanel;
    Label8: TLabel;
    REZERVACIJA_ID: TDBEdit;
    Label9: TLabel;
    POSTAVKA_ID: TDBEdit;
    Label10: TLabel;
    SKUPINA_ID: TDBEdit;
    skupina: TEdit;
    Label11: TLabel;
    TIP_GOST_ID: TDBEdit;
    tip_gosta: TEdit;
    Label31: TLabel;
    TIP_PROGRAM_ID: TDBEdit;
    tip_program: TEdit;
    Panel6: TPanel;
    Panel7: TPanel;
    ov4: TLabel;
    Panel8: TPanel;
    grdDodatne: TStringGrid;
    btnDS: TButton;
    lblF7: TSpeedButton;
    lbl_K_vr: TLabel;
    lbl_K: TLabel;
    lbl_R: TLabel;
    lbl_R_vr: TLabel;
    pnlKK: TPanel;
    DBEdit7: TcxDBTextEdit;
    Label40: TLabel;
    DBEdit8: TcxDBTextEdit;
    Label41: TLabel;
    DBEdit9: TcxDBTextEdit;
    SpeedButton2: TSpeedButton;
    Label42: TLabel;
    Label39: TLabel;
    DBEdit3: TDBEdit;
    btnOK_vpis_prijavnica: TBitBtn;
    btnOpomba: TSpeedButton;
    pnlHitriGost: TPanel;
    Podatki6: TComboBox;
    Podatki7: TMaskEdit;
    Label43: TLabel;
    Podatki8: TEdit;
    Podatki9: TEdit;
    Podatki10: TwwDBComboBox;
    Podatki11: TEdit;
    Label44: TLabel;
    Label45: TLabel;
    Label53: TLabel;
    btnOk: TBitBtn;
    btnCancel: TBitBtn;
    StatusBar: TStatusBar;
    Label35: TLabel;
    TIP_PK_ID: TDBEdit;
    tip_prodkanal: TEdit;
    pnlDatumi: TPanel;
    pnlProstor: TPanel;
    prihodOd: TLabel;
    Label19: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    DAT_PRI: TDBEdit;
    DAT_ODH: TDBEdit;
    wwDBDateTimePicker1: TwwDBDateTimePicker;
    wwDBDateTimePicker2: TwwDBDateTimePicker;
    StDni: TLabel;
    edDni: TEdit;
    Label16: TLabel;
    Label17: TLabel;
    TIP_OBROK_P: TwwDBComboBox;
    TIP_OBROK_O: TwwDBComboBox;
    Label14: TLabel;
    Label15: TLabel;
    CAS_PRI: TEdit;
    CAS_ODH: TwwDBEdit;
    Label23: TLabel;
    TIP_PROSTOR_ID: TEdit;
    TIPPROSTORA: TEdit;
    Label24: TLabel;
    PROSTOR_ID: TEdit;
    LegaSobe: TLabel;
    Label20: TLabel;
    ALI_ZASEDA_LEZ: TwwDBComboBox;
    Label30: TLabel;
    KOLICINA: TEdit;
    pnlStoritve: TPanel;
    Label22: TLabel;
    VALUTA_ID: TEdit;
    VALUTA: TEdit;
    Label34: TLabel;
    cbPogodbaID: TwwDBLookupCombo;
    Label25: TLabel;
    STORITEV_ID: TEdit;
    STORITEV: TEdit;
    CenaStoritve_B: TEdit;
    ov1: TLabel;
    Label26: TLabel;
    DAJATEV1_ID: TEdit;
    DAJATEV1: TEdit;
    CenaDajatve1: TEdit;
    ov2: TLabel;
    ov3: TLabel;
    CenaDajatve2: TEdit;
    DAJATEV2: TEdit;
    cbPrijavnina: TComboBox;
    DAJATEV2_ID: TEdit;
    POPUST_ID: TEdit;
    Label28: TLabel;
    POPUST: TEdit;
    POPUST_ODS: TEdit;
    ZnizanaCena_B: TEdit;
    Label21: TLabel;
    Label27: TLabel;
    pnlOstalo: TPanel;
    Label33: TLabel;
    cbObroki: TComboBox;
    Label18: TLabel;
    cmbFiksnaCena: TwwDBComboBox;
    Label29: TLabel;
    JEZIKOVNA_SKUPINA: TEdit;
    JEZIKOVNASKUPINA: TEdit;
    Label32: TLabel;
    DBEdit1: TDBEdit;
    Label36: TLabel;
    DBLookupComboBox1: TDBLookupComboBox;
    Label38: TLabel;
    edProdajnik: TDBEdit;
    edNazivProdajnik: TEdit;
    Label37: TLabel;
    DBEdit2: TDBEdit;
    Label46: TLabel;
    Edit3: TEdit;

    Splitter1: TSplitter;
    pnlOpombePrijava: TPanel;
    wwDBComboBox1: TwwDBComboBox;
    wwDBComboBox2: TwwDBComboBox;
    wwDBComboBox3: TwwDBComboBox;
    Label47: TLabel;
    btn_ScanLista: TSpeedButton;
    TimerScan: TTimer;
    btnAvtoScan: TSpeedButton;
    edReg: TDBEdit;
    lblReg: TLabel;
    sqlCene_stor: TFDQuery;
    sqlCene_storPOGODBA_ID: TFloatField;
    sqlCene_storOBRAT_ID: TFloatField;
    sqlCene_storD_OD: TDateTimeField;
    sqlCene_storD_DO: TDateTimeField;
    sqlCene_storVRSTA_STORITVE: TFloatField;
    sqlCene_storSTORITEV_ID: TFloatField;
    sqlCene_storCENIK_AI: TFloatField;
    sqlCene_storCENA: TFloatField;    procedure GOST_IDChange(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure SKUPINA_IDExit(Sender: TObject);
    procedure SKUPINA_IDChange(Sender: TObject);
    procedure SKUPINA_IDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure TIP_GOST_IDExit(Sender: TObject);
    procedure TIP_GOST_IDChange(Sender: TObject);
    procedure TIP_GOST_IDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure JEZIKOVNA_SKUPINAKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure JEZIKOVNA_SKUPINAChange(Sender: TObject);
    procedure JEZIKOVNA_SKUPINAExit(Sender: TObject);
    procedure VALUTA_IDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure VALUTA_IDExit(Sender: TObject);
    procedure VALUTA_IDChange(Sender: TObject);
    procedure TIP_PROSTOR_IDChange(Sender: TObject);
    procedure TIP_PROSTOR_IDExit(Sender: TObject);
    procedure TIP_PROSTOR_IDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure PROSTOR_IDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure PROSTOR_IDExit(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure podatki1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure STORITEV_IDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DAJATEV1_IDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DAJATEV2_IDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnOkClick(Sender: TObject);
    procedure STORITEV_IDExit(Sender: TObject);
    procedure DAT_ODHExit(Sender: TObject);
    procedure DAJATEV1_IDExit(Sender: TObject);
    procedure DAJATEV2_IDExit(Sender: TObject);
    procedure DAJATEV2_IDChange(Sender: TObject);
    procedure POPUST_IDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure POPUST_IDExit(Sender: TObject);
    procedure POPUST_IDChange(Sender: TObject);
    procedure REZERVACIJA_IDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure REZERVACIJA_IDExit(Sender: TObject);
    procedure REZERVACIJA_IDChange(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure STORITEV_IDChange(Sender: TObject);
    procedure DAJATEV1_IDChange(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure DAT_PRIChange(Sender: TObject);
    procedure DAT_PRIExit(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
    procedure TIP_PROGRAM_IDChange(Sender: TObject);
    procedure TIP_PROGRAM_IDExit(Sender: TObject);
    procedure TIP_PROGRAM_IDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormCreate(Sender: TObject);
    procedure POPUST_ODSExit(Sender: TObject);
    procedure btnOK_ohraniClick(Sender: TObject);
    procedure btnOK_vpisClick(Sender: TObject);
    procedure pnlButtonsEnter(Sender: TObject);
    procedure DAT_PRIEnter(Sender: TObject);
    procedure cbPogodbaIDChange(Sender: TObject);
    procedure cbPogodbaIDExit(Sender: TObject);
    procedure Edit1Exit(Sender: TObject);
    procedure Edit2Exit(Sender: TObject);
    procedure pnlImeEnter(Sender: TObject);
    procedure pnlImeExit(Sender: TObject);
    procedure podatki1Exit(Sender: TObject);
    procedure POPUST_ODSChange(Sender: TObject);
    procedure ZnizanaCena_BExit(Sender: TObject);
    procedure cbObrokiEnter(Sender: TObject);
    procedure cbObrokiExit(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure lblF4Click(Sender: TObject);
    procedure miHotelskaClick(Sender: TObject);
    procedure miIgralniskaClick(Sender: TObject);
    procedure lblF5Click(Sender: TObject);
    procedure FormPaint(Sender: TObject);
    procedure TIP_PK_IDChange(Sender: TObject);
    procedure TIP_PK_IDExit(Sender: TObject);
    procedure TIP_PK_IDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnDSClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure grdDodatneKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure lblF7Click(Sender: TObject);
    procedure DBLookupComboBox1Exit(Sender: TObject);
    procedure cbPogodbaIDEnter(Sender: TObject);
    procedure edProdajnikChange(Sender: TObject);
    procedure edProdajnikExit(Sender: TObject);
    procedure edProdajnikKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure pnlKKEnter(Sender: TObject);
    procedure pnlKKExit(Sender: TObject);
    procedure SpeedButton2Click(Sender: TObject);
    procedure DBEdit7Exit(Sender: TObject);
    procedure DBEdit7KeyPress(Sender: TObject; var Key: Char);
    procedure DBEdit9KeyPress(Sender: TObject; var Key: Char);
    procedure DBEdit8KeyPress(Sender: TObject; var Key: Char);
    procedure DBEdit3KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBEdit3Exit(Sender: TObject);
    procedure btnOK_vpis_prijavnicaClick(Sender: TObject);
    procedure btnOpombaClick(Sender: TObject);
    procedure Podatki8Exit(Sender: TObject);
    procedure Podatki7Exit(Sender: TObject);
    procedure Podatki6Exit(Sender: TObject);
    procedure Podatki8KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure pnlHitriGostExit(Sender: TObject);
    procedure Podatki10Exit(Sender: TObject);
    procedure Podatki11Exit(Sender: TObject);
    procedure pnlHitriGostEnter(Sender: TObject);
    procedure Podatki6KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure grdDodatneDblClick(Sender: TObject);

    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure wwDBComboBox1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure wwDBComboBox2KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure wwDBComboBox3KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btn_ScanListaClick(Sender: TObject);
    procedure TimerScanTimer(Sender: TObject);
    procedure btnAvtoScanClick(Sender: TObject);
    private
    { Private declarations }
    FormHeight : Integer;
    IdiVen,Stop : boolean;
    IzpisiObrazecOK : boolean;
    FKart_ai : LongInt;
    FNovaPrijava : Boolean;
    SpremembaP_TG : boolean;
    FTestiraj : Boolean;
    FNacObrac, ObracunTT_rez,ObracunPrij_rez : integer;
    Gost_id_rez : double;
    ImeGosta_rez,
    StatGost_rez : string;
    StatOdobril_rez : integer;
    FDolzinaPaketa : integer;
    Pogodba_id, Sifrapogodbe : Integer;
    PogodbaRezervacije : Boolean;
    Gost : String;
    OsnovaBivanja:Double;
    Daj1Cena:Double;
    Daj2Cena:Double;
    PopustOds:Double;
    Storitev_ai:LongInt;
    Dajatev1_ai:LongInt;
    Dajatev2_ai:LongInt;
    TekocaValutaTT : Integer;
    PrvoBivanje,PrvoBivanje_ai,PrvaValuta,PrvaSoba,PrviTipPr,PrviPopust:Integer;
    OblikaPaketa,OdbitekNaDan : Integer;
    PrviObrokP,PrviObrokO,PrviZaseda : string;
    PrvaValTT,PrvaTT1_ai,PrvaTT2_ai:Integer;
    PrviPrihod,PrviOdhod:TDateTime;
    PrviObroki:string;
    PrvaCenaBiv,PrvaCenaDaj1,PrvaCenaDaj2:Double;
    PrviPopustOds,PrviAgPopust:Double;
    RezervacijaTipa,RezervacijaSobe,RezSobeOK : Integer;{stevilka sobe, ki ji zmanjsamo inverte rezervacije}
    Oskupina,Otipgosta,Otipprogram,OProdKanal,Orezervacija,Opostavka,OPostrezba,ONosilec, OURA_Z,OURA_K,OURA_V:integer;
    ODatPri,Odatodh:TDateTime;
    OobrokP,OobrokO,Oalizaseda,OOpomba:string;
    AgPopust : Double;
    Dni,OstaneDni : integer;
    PrenesiDS_rez,CheckDS_rez : boolean;
    DodatnoLezisce : boolean;
    Drz_id_rez : integer;
    ObrokiSave, ObrokiIzRez : integer;
    SifPog_Curr, TG_otrok : integer;
    NoviVnosKK,Odkodiran : boolean;
    FiksnaCenaOtroka : boolean;
    FiksnaCenaZnesek, Korekcija_ceneZnesek : double;
    PopustIdIzRez : integer;
    PopustIzRez : Double;
    AvtoScan : boolean;
    procedure NovaStoritev;
    procedure ZascitiPanelo(Zasciti:Boolean);
    procedure zacetek;
    function NiZZZS_cenik : boolean;
    procedure PreveriCenoIzRez(Pog_ID,S_ID,S_AI : integer);
    procedure PripraviPremestitev;
    function AliJeGostPrijavljen:boolean;
    procedure KontrolaMirovanja;
    procedure PostaviPorociloZaKuhinjo;
    procedure PotrditevPremestitve;
    procedure PotrditevPrijave;
    procedure PotrditevStorno;
    procedure KeyDown(var Key: Word; Shift: TShiftState); override;
    Function PrepisRezervacije(RezervacijaId,DolociloId:LongInt):boolean;
    procedure PopravljanjePodatkovGosta;
    procedure PopravljanjePodatkovGostaHIT;
    procedure PomocInsertaGosta;
    procedure PomocEditaGosta;
    Procedure DolocisteviloPaketov(pozor : boolean);
    Procedure DolocisteviloPaketovPodaljsanja;
    procedure Osvezi_AI_IzCenika;
    procedure DolociPostrezbo;
    function Storitev_Ni_popust : boolean;
    procedure PostaviOtroskiPopust(brisi : boolean;Soba : LongInt);
    procedure PostaviStoritevNaSobo_ZaSostanovalca(Soba : LongInt);
    procedure Kontrola_DodLezezisce_PostaviPopust(Tip,Soba : LongInt);
    procedure DolociSaldoZaPopravek;
    procedure DolociSaldoZaPopravekCene;
    function PodatkiOK : boolean;
    function PodatkiG_OK : boolean;
    function PodatkiGosta_OK : boolean;
    procedure PostaviDajatve(Vpis : boolean; SifBiv,AiBiv : Integer);
    procedure Postavi_cbPogodbaID;
    procedure PrikazVsebineGosta;
    procedure PostaviVidnostZnizaneCene;
    procedure OpozoriRojstniDan(G_id:double; RD:TDateTime);
    procedure PrikazCRM(G_id:double);
    function PoisciOproscenOK : boolean;
    function PrijavninaTG : integer;
    procedure IzpisiObrazec(ID : integer);
    procedure Obdelaj_Rez_KK;
    procedure Obdelaj_DoplaciloSoba(Soba,Tip : Integer; Popust : double);
    procedure PrenesiDodatneStoritveGostu;
    procedure PredlagajCenik(Tip:integer);
    procedure PreveriCenik_kategorija;
    procedure PrikaziStDni;
    procedure PrikaziCRM_HOTEL;
    procedure PrikaziClanKluba;
    function Odkodiraj_KK(Niz : string) : string;
    function Zakodiraj_KK(Niz : string) : string;
    procedure Kontroliraj_KK(Niz : string);
    procedure KontrolirajGostovePodateInRezervacije;
    procedure KontrolirajGostovePodateInRoomingLista;
    procedure PodatkiEnabled(dostop : boolean);
    procedure PodatkiDokumentaIzIR;
    procedure ObdelajPopust;
    procedure Obdelaj_TT_V_ceni_bivanja;
    var frmOpombePrijava: TfrmROpombe;
    procedure LoadOpombe;
  public
    { Public declarations }
    KasnejsiPrihod : boolean;
    property NovaPrijava: Boolean Read FNovaPrijava Write FNovaPrijava;
    procedure PripraviPodatkeOhranitve;
    procedure Obdelaj_KampStopnico(TipP,Soba : Integer; novi : boolean; DatumOd : TDateTime);
    function FormatFloatPopust(Pop : Double) : string;

    function Dodajanje:Boolean;
    function Spreminjanje:Boolean;
    function Vpogled:Boolean;
    procedure PosredujWebCheckInPodatke(pRezervGostAi, pKartAi: Integer; pIme, pPriimek, pSpol, pTipOsDok, pIdOsDok: string; pDrzavaId: Integer; pDatRojstva: TDateTime);
  private
    isPrijavaIzRoomingListe: Boolean;
    rmIme, rmPriimek, rmSpol, rmTipOsDok, rmIdOsDok: string;
    rmRezervGostAi, rmGostId, rmRezervacijaId, rmDolociloId, rmProstorId, rmDrzavaId: Integer;
    rmDatRojstva: TDateTime;


  end;

const skupinskinacinobracuna=0;

var
  dlgPrijave: TdlgPrijave;

implementation

uses
  DataPrijava, {$IFDEF HIT_GOST}
  HITosebe_API, {$ENDIF}
  DialogDodatneStoritve, FormPrenosREZ, FormQR_Obrazec_Morje,
  DialogDodajStoritev, OdjavaGlob, UnitPrevod, FormPotrdiBox,
  FormQR_Obrazec_Sava, FormOpombeCrmGost, FormIzbiraProstora,
  FormPogodbeniCenik, DataPogodbe, FormListek, FormVoucher, {DataOpombe, DialogOpombe,}
  DialogGosti, DataSQL,global_params,Globals,UnitKonvertSQL,
  UnitListeREC,DataProstori,DataPremestitve,DataGosti,DataKartPrij,DataStor_Cenik,
  StrFunc,FormDodajPartner,FormPrijavaTipi,AppGlob,DataCheckPTT,
  FormPrenosNPL,DataTecaji,IniFiles,DataKronologija,BazeROS,DataAIOsnovaSeqRCP,
  RecpGlob, FormTerminiObrokov, FormStylesRcp, DialogPalisada, FormOpombaKK,
  FormDodajRez_KK, FormRez_KK; {, RecpGlob;}

{$R *.DFM}


function TdlgPrijave.Dodajanje:Boolean;
begin
//  Caption := dlgPrijave.Glava(0);
  dlgPrijave.ZascitiPanelo(false);
  Panel7.Enabled := true;
  pnlProstor.Enabled := true;
  pnlStoritve.Enabled := true;

  pnlOstalo.Enabled := true;
  cbObroki.Enabled := true;
  JEZIKOVNA_SKUPINA.Enabled := true;

  DAT_PRI.Enabled := true;
  DAT_ODH.Enabled := true;


//  dlgPrijave.PostaviZacetniFokus;
//  if Edit1.canfocus then
//     Edit1.setfocus;
  dmPrijave.tblPrijave.Insert;
  Result := ShowModal = mrOk;
end;

function TdlgPrijave.Spreminjanje:Boolean;
begin
  dmPrijave.tblPrijave.Close;
  dmPrijave.tblPrijave.Open;

//  Caption := dlgPrijave.Glava(1);
  dlgPrijave.ZascitiPanelo(false);

//  Panel7.Enabled := not DnevneCene_prm;
  pnlProstor.Enabled := not DnevneCene_prm;
  pnlStoritve.Enabled := not DnevneCene_prm;

//  pnlOstalo.Enabled := not DnevneCene_prm;
  cbObroki.Enabled := not DnevneCene_prm;
  JEZIKOVNA_SKUPINA.Enabled := not DnevneCene_prm;

  DAT_PRI.Enabled := not DnevneCene_prm;
  DAT_ODH.Enabled := not DnevneCene_prm;

//  dlgPrijave.PostaviZacetniFokus;
//  if Edit1.canfocus then
//     Edit1.setfocus;
  dmPrijave.tblPrijave.Edit;

  Result := ShowModal = mrOk;
end;

function TdlgPrijave.Vpogled : Boolean;
begin
  dmPrijave.tblPrijave.Close;
  dmPrijave.tblPrijave.Open;

//  Caption := dlgPrijave.Glava(3);
  dlgPrijave.ZascitiPanelo(true);
  Panel7.Enabled := true;
  pnlProstor.Enabled := true;
  pnlStoritve.Enabled := true;
  pnlOstalo.Enabled := true;
  cbObroki.Enabled := true;
  JEZIKOVNA_SKUPINA.Enabled := true;
  DAT_PRI.Enabled := true;
  DAT_ODH.Enabled := true;


//  dlgPrijave.PostaviZacetniFokus;
  btnOk.Visible := true;
  ActiveControl := btnOK;
//  btnOK.SetFocus;   forma še ni aktivna in SetFokus javi napako

  Result := ShowModal = mrOk;
end;


procedure TdlgPrijave.wwDBComboBox1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var ID : Integer;
begin
  case key of
    VK_F2 : begin
              Key:=0;
              if frmTerminiObrokov = nil then begin
                 frmTerminiObrokov:=TfrmTerminiObrokov.create(self);
              end;

              if frmTerminiObrokov.PodajTerminObrokov(dmPrijave.tblPrijaveTIP_OBROK_P.asString, ID) then begin
                if ID<>0 then
                  DmPrijave.TblPrijaveURA_Z.AsInteger:=ID;
              end;
            end;
  end;
end;

procedure TdlgPrijave.wwDBComboBox2KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var ID : Integer;
begin
  case key of
    VK_F2 : begin
              Key:=0;
              if frmTerminiObrokov = nil then begin
                 frmTerminiObrokov:=TfrmTerminiObrokov.create(self);
              end;

              if frmTerminiObrokov.PodajTerminObrokov(dmPrijave.tblPrijaveTIP_OBROK_P.asString, ID) then begin
                if ID<>0 then
                  DmPrijave.TblPrijaveURA_K.AsInteger:=ID;
              end;
            end;
  end;
end;

procedure TdlgPrijave.wwDBComboBox3KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var ID : Integer;
begin
  case key of
    VK_F2 : begin
              Key:=0;
              if frmTerminiObrokov = nil then begin
                 frmTerminiObrokov:=TfrmTerminiObrokov.create(self);
              end;

              if frmTerminiObrokov.PodajTerminObrokov(dmPrijave.tblPrijaveTIP_OBROK_P.asString, ID) then begin
                if ID<>0 then
                  DmPrijave.TblPrijaveURA_V.AsInteger:=ID;
              end;
            end;
  end;
end;

procedure TdlgPrijave.PripraviPodatkeOhranitve;
begin
    Oskupina:=dmPrijave.tblPrijaveSKUPINA_ID.asinteger;
    Otipgosta:=dmPrijave.tblPrijaveTIP_GOST_ID.asinteger;
    Otipprogram:=dmPrijave.tblPrijaveTIP_PROGRAM_ID.asinteger;
    OProdKanal:=dmPrijave.tblPrijaveTIP_PK_ID.asinteger;
    ONosilec:=dmPrijave.tblPrijaveNOSILEC_ID.asinteger;
    Orezervacija:=dmPrijave.tblPrijaveREZERVACIJA_ID.asinteger;
    Opostavka:=dmPrijave.tblPrijavePOSTAVKA_ID.asinteger;
    ODatPri:=dmPrijave.tblPrijaveDAT_PRI.value;
    Odatodh:=dmPrijave.tblPrijaveDAT_ODH.value;
    OobrokP:=dmPrijave.tblPrijaveTIP_OBROK_P.asstring;
    OobrokO:=dmPrijave.tblPrijaveTIP_OBROK_O.asstring;
    OPostrezba:=cbObroki.ItemIndex;
    OURA_Z:=dmPrijave.tblPrijaveURA_Z.asinteger;
    OURA_K:=dmPrijave.tblPrijaveURA_K.asinteger;
    OURA_V:=dmPrijave.tblPrijaveURA_V.asinteger;
    Oalizaseda:=dmPrijave.tblPrijaveALI_ZASEDA_LEZ.asstring;
    OOpomba:=dmPrijave.tblPrijaveOpomba.asstring;

    {ohrani gosta}
    {if (Recepcija_prm='KAMP') OR (Recepcija_prm='BLED_GHT')  then}
      dlggosti.OhraniGosta_id := dmPrijave.TblPrijaveGost_Id.Value;
end;

function sifraSpola:integer;
begin
  if dmPrijave.tblPrijaveALI_ZASEDA_LEZ.asstring='N' then result:=$FF else
    if TekociSpol='M' then result:=0 else result:=1;
end;

function PrvaSifraSpola:integer;
begin
  if dlgPrijave.PrviZaseda='N' then result:=$FF else
    if TekociSpol='M' then result:=0 else result:=1;
end;

procedure TdlgPrijave.KontrolaMirovanja;
var
  Tekst : string;
begin
  Tekst := '';

  dmsql.query('select RACUNI.RACUN_ID, GOST.NAZIV as ImeGosta, STR_MESTO.NAZIV as Obrat, RACUNI.DATUM_RACUNA '+
                'from RACUNI, GOST, STR_MESTO '+
               'where RACUNI.STATUS = 4 '+
                ' and RACUNI.GOST_ID = GOST.GOST_ID '+
                ' and RACUNI.OBRAT_ID = STR_MESTO.STR_MESTO_ID '+
                ' and RACUNI.GOST_ID = '+FloatToStr(dmPrijave.tblPrijaveGost_id.Value),'DBRECEPC');

  if (not dmsql.Prazno) then begin
    Tekst :=   PrevedenTekst('Gost  ')+Trim(dmsql.sql.fieldbyname('ImeGosta').AsString)+
               PrevedenTekst('  ima raèun v mirovanju (št.: ')+IntToStr(dmsql.sql.fieldbyname('RACUN_ID').AsInteger)+
               PrevedenTekst(',  datum: ')+DateToStr(dmsql.sql.fieldbyname('DATUM_RACUNA').AsDateTime)+
               ', '+Trim(dmsql.sql.fieldbyname('Obrat').AsString)+') !';
  end;

  if PlaciloDolg_prm <> 0 then begin

    dmsql.query(KonvertSQL.Prevedi_SQL(
                'select RACUNI.RACUN_ID, GOST.NAZIV as ImeGosta, STR_MESTO.NAZIV as Obrat, RACUNI.DATUM_RACUNA '+
                  'from RACUNI, RACUNI_PLACILA, GOST, STR_MESTO '+
                 'where RACUNI.STATUS in (1,2) '+
                  ' and nvl(RACUNI.DAVCNASTEVILKA,0) <> 99 '+
                  ' and RACUNI.GOST_ID = GOST.GOST_ID '+
                  ' and RACUNI.OBRAT_ID = STR_MESTO.STR_MESTO_ID '+
                  ' and RACUNI.RACUN_ID = RACUNI_PLACILA.RACUN_ID '+
                  ' and RACUNI.RACUN_ZAP = RACUNI_PLACILA.RACUN_ZAP '+
                  ' and RACUNI_PLACILA.TIP_PLACILO_ID = '+IntToStr(PlaciloDolg_prm)+
                  ' and RACUNI.GOST_ID = '+FloatToStr(dmPrijave.tblPrijaveGost_id.Value)),'DBRECEPC');

    if (not dmsql.Prazno) then begin
      if Tekst <> '' then
        Tekst := Tekst + #13#13;

      Tekst := Tekst +
                 PrevedenTekst('Gost  ')+Trim(dmsql.sql.fieldbyname('ImeGosta').AsString)+
                 PrevedenTekst('  ima raèun v dolgu (št.: ')+IntToStr(dmsql.sql.fieldbyname('RACUN_ID').AsInteger)+
                 PrevedenTekst(',  datum: ')+DateToStr(dmsql.sql.fieldbyname('DATUM_RACUNA').AsDateTime)+
                 ', '+Trim(dmsql.sql.fieldbyname('Obrat').AsString)+') !';
    end;
  end;

  if Tekst <> '' then
    frmPotrdiBox.PotrdiOpozorilo(Tekst, true);
//    MessageDlg(Tekst ,mtWarning,[mbOk],0);
end;

procedure TdlgPrijave.PrikaziCRM_HOTEL;
begin
//  if (Recepcija_prm='HIT') AND (dmPrijave.tblPrijaveGost_id.Value <> 0) AND ObstajaCRM_HOTEL(0, dmPrijave.tblPrijaveGost_id.Value) then
//    ListaCRM_HOTEL(0, dmPrijave.tblPrijaveGost_id.Value);
end;

procedure TdlgPrijave.PrikaziClanKluba;
var
  NivoKluba, Tekst : string;
begin
  if (Recepcija_prm='HIT') AND CheckClanKluba_prm AND (dmPrijave.tblPrijaveGost_id.Value <> 0) then begin
    if JeClakKluba(dmPrijave.tblPrijaveGost_id.Value, NivoKluba) then begin

      Tekst :=   PrevedenTekst('Gost  ')+NazivGostaIzSifranta(dmPrijave.tblPrijaveGost_id.Value)+
                 PrevedenTekst(' je imetnik kartice  -  ')+ NivoKluba + '    ';

      MessageDlg(Tekst ,mtWarning,[mbOk],0);
    end;
  end;
end;

function TdlgPrijave.AliJeGostPrijavljen:boolean;
var
  Tekst : string;
  Obr_id, Soba : integer;
  Obrat : string;
begin
(*
  result := false;
  dmsql.query('SELECT PRIJAVLJEN FROM PRIJAVA '+
              ' WHERE GOST_ID='+FloatToStr(dmPrijave.tblPrijaveGost_id.Value)+
                ' AND OBRAT_ID='+IntToStr(Globals.TekociObrat)+
                ' AND PRIJAVLJEN=''D''','DBRECEPC');
  if (not dmsql.Prazno) AND
     (dmsql.sql.fieldbyname('PRIJAVLJEN').AsString = 'D') then begin
    if Prevedi_prm then
      Tekst := 'Birani gost je veè prijavljen!'
    else
      Tekst := 'Izbrani gost je že prijavljen!';

    MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
    result:=true;

    if Priimek__Ime_prm then begin
      ActiveControl := Edit2;
      Edit2.SelectAll;
    end
    else begin
      ActiveControl:=Podatki1;
      Podatki1.SelectAll;
    end;
  end
  else begin

    dmsql.query('SELECT PRIJAVLJEN FROM PRIJAVA WHERE GOST_ID='+
                FloatToStr(dmPrijave.tblPrijaveGost_id.Value)+' AND PRIJAVLJEN=''D''','DBRECEPC');

    if (not dmsql.Prazno) AND
       (dmsql.sql.fieldbyname('PRIJAVLJEN').AsString = 'D') then begin
      if Prevedi_prm then
        Tekst := 'Birani gost je veè prijavljen u drugem hotelu!'
      else
        Tekst := 'Izbrani gost je že prijavljen v drugem hotelu!';

      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
      result:= Recepcija_prm <> 'HIT';

    end;

    if result then begin
      if Priimek__Ime_prm then begin
        ActiveControl := Edit2;
        Edit2.SelectAll;
      end
      else begin
        ActiveControl:=Podatki1;
        Podatki1.SelectAll;
      end;
    end
    else begin

      KontrolaMirovanja;
  //    PrikaziCRM_HOTEL;
      PrikaziClanKluba;

    end;

  end;  *)



  {if Recepcija_prm = 'HIT' then
    dmsql.query('SELECT PRIJAVLJEN FROM PRIJAVA '+
                ' WHERE GOST_ID='+FloatToStr(dmPrijave.tblPrijaveGost_id.Value)+
                  ' AND OBRAT_ID='+IntToStr(Globals.TekociObrat)+
                  ' AND PRIJAVLJEN=''D''','DBRECEPC')
  else}

  dmsql.query('SELECT PRIJAVLJEN, PRIJAVA_ID FROM PRIJAVA WHERE GOST_ID='+
              FloatToStr(dmPrijave.tblPrijaveGost_id.Value)+' AND PRIJAVLJEN=''D''','DBRECEPC');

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
    result:=true;

    if Priimek__Ime_prm then begin
      Edit2.SetFocus;
      Edit2.SelectAll;
    end
    else begin
      Podatki1.SetFocus;
      Podatki1.SelectAll;
    end;
  end
  else begin
    KontrolaMirovanja;
//    PrikaziCRM_HOTEL;
    PrikaziClanKluba;

    result := false;
  end;

end;

Procedure TdlgPrijave.DolocisteviloPaketov(pozor : boolean);
var dnevi:integer;
begin
  Dnevi:=trunc(int(tekociOdhod)-int(TekociPrihod));
  dmsql.query('SELECT KOLICINA FROM CENIK_SEST WHERE (VRSTA_STORITVE<3) AND (CENIK_AI='+
               IntToStr(Storitev_ai)+')','DBRECEPC');
  if dmsql.sql.fieldbyname('KOLICINA').Asinteger=0
    then Dni:=1
    else Dni:=dmsql.sql.fieldbyname('KOLICINA').Asinteger;
  FdolzinaPaketa:=Dni;
{----------koliko paketov-------}
  OstaneDni := dnevi mod Dni;
  if (dnevi mod Dni)=0                                { èe se paket izide veè krat}
    then kolicina.text:=inttostr(dnevi div Dni)
    else if (dnevi div Dni)=0                         { èe ni niti za en paket}
          then kolicina.text:='1'
          else if (((dnevi mod Dni) / Dni)>0.5) AND (OblikaPaketa=0) AND (not Odbitek_prm)
            then kolicina.text:=IntToStr((dnevi div Dni)+1)
            else kolicina.text:=IntToStr(dnevi div Dni);

  if (Recepcija_prm='HIT') AND (OstaneDni <> 0) AND pozor then
    MessageDlg(PrevedenTekst('Izbrano datumsko obdobje se ne ujema s številom dni paketa!  '),mtInformation,[mbOk],0);

end;

Procedure TdlgPrijave.DolocisteviloPaketovPodaljsanja;
var dnevi:integer;
begin
  Dnevi:=trunc(int(tekociOdhod)-int(PrviOdhod));
  dmsql.query('SELECT KOLICINA FROM CENIK_SEST WHERE (VRSTA_STORITVE<3) AND (CENIK_AI='+
               IntToStr(Storitev_ai)+')','DBRECEPC');
  if dmsql.sql.fieldbyname('KOLICINA').Asinteger=0
    then Dni:=1
    else Dni:=dmsql.sql.fieldbyname('KOLICINA').Asinteger;
  FdolzinaPaketa:=Dni;
{----------koliko paketov-------}

  OstaneDni := dnevi mod Dni;
  if (dnevi mod Dni)=0                                { èe se paket izide veè krat}
    then kolicina.text:=inttostr(dnevi div Dni)
    else if (((dnevi mod Dni) / Dni)>0.75){0.5} AND (OblikaPaketa=0) AND (not Odbitek_prm)
      then begin
           kolicina.text:=IntToStr((dnevi div Dni)+1);
           OstaneDni:=0;
      end
      else kolicina.text:=IntToStr(dnevi div Dni);
end;

Procedure IzprazniInverteRezervacije(RezervacijaId,DolociloId,TipPr,ProstorId:LongInt;DatZac,DatKon:TDateTime;M_Z:integer);
var status,zaseda,spol:string;
    SeSob, modul:double;
    kdaj,potrjena,rezervirana,kolikooseb,kolikosob,koristioseb:integer;

  function PrviVpisSobe : boolean;
  var
    Napaka, Prosto_L : LongInt;
  begin
     Result := Invert_KontrolaProsto(Globals.TekociObrat,0,TipPr,ProstorId,
                                     DatZac,DatKon,
                                     1, { operacija zasedanja }
                                     1, { koliko oseb }
                                     $FF,
                                     Napaka, Prosto_L);
  end;

begin
{ izprazni inverte rezervacije }
  if dmprijave.tblprijaverezervacija_id.asinteger>0 then
    if DolociloObstaja(RezervacijaId,DolociloId,status,zaseda,spol,kolikooseb,kolikosob,koristioseb) then begin

      if dmRecpGlob.StatusRezNeZaseda(status) then begin    {status U je ponudba, ki ne zasede invertov}
        if dmRecpGlob.StatusRezPotrjena(status) then begin
          potrjena:=1;rezervirana:=0;
        end
        else begin
          potrjena:=0;rezervirana:=1;
        end;

//      if not ((status='U')OR(status='V')OR(status='W')OR(status='X')) then begin    {status U je ponudba, ki ne zasede invertov}
//        if (status='P') OR (status='R') OR (status='A') then begin potrjena:=1;rezervirana:=0;end
//                                                        else begin potrjena:=0;rezervirana:=1;end;
        {modul:=kolikooseb/kolikosob;
        if frac(modul)=0 then kdaj:=trunc(modul) else kdaj:=trunc(modul)+1;}

        try
          dmsql.query('select count(distinct PREMESTITEV.PROSTOR_ID) as SOB '+
                      'from PRIJAVA,PREMESTITEV '+
                      'where PREMESTITEV.VRSTA_STORITVE = 3 '+
                       ' and PREMESTITEV.PRIJAVLJEN = '+#39+'D'+#39+
                       ' and PREMESTITEV.STATUS = '+#39+'A'+#39+
                       ' and PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID '+
                       ' and PREMESTITEV.OBRAT_ID = PRIJAVA.OBRAT_ID '+
                       ' and PRIJAVA.OBRAT_ID = '+IntToStr(Globals.TekociObrat) +
                       ' and PRIJAVA.PRIJAVA_ID <> '+IntToStr(TekocaPrijava) +
                       ' and PRIJAVA.REZERVACIJA_ID = '+IntToStr(RezervacijaId) +
                       ' and PRIJAVA.POSTAVKA_ID = '+IntToStr(DolociloId),'DBRECEPC');
          if (not dmsql.Prazno) then begin
            if (dmsql.sql.fieldbyname('SOB').AsInteger=0) AND (koristioseb>0) then
              SeSob := Trunc((kolikooseb-koristioseb) / (kolikooseb/kolikosob))
            else
              SeSob := kolikosob - dmsql.sql.fieldbyname('SOB').AsInteger;
          end
          else
            SeSob := Trunc((kolikooseb-koristioseb) / (kolikooseb/kolikosob));
        except
          SeSob := kolikosob;
        end;

{ tip rezervacije }
        if (PrviVpisSobe OR (Zaseda='D')) AND (SeSob>0) then begin
          if Zaseda='D' then begin
            if spol='Z' then
              M_Z := 1
            else
              M_Z := 0;
          end;
          Invert_Zasedi (Globals.TekociObrat,0,dlgPrijave.RezervacijaTipa{TipPr},0,DatZac,DatKon,0,rezervirana,potrjena,M_Z);
        end;
        PostaviKoristiOsebDolocila(RezervacijaId,DolociloId,koristioseb+1);
{ soba rezervacije }
	if (dlgPrijave.RezervacijaSobe>-999999) then begin
          if dlgPrijave.RezSobeOK>-999999 then
            Invert_Zasedi (Globals.TekociObrat,0,dlgPrijave.RezervacijaTipa{TipPr},dlgPrijave.RezervacijaSobe{ProstorId},DatZac,DatKon,0,rezervirana,potrjena,M_Z);
          PostaviKoristiOsebProstori(RezervacijaId,DolociloId,dlgPrijave.RezervacijaTipa{TipPr},dlgPrijave.RezervacijaSobe{ProstorId});
        end
        else if status='Z' then begin  { napotnica }
          PostaviProstorRezervacije(RezervacijaId,DolociloId,TipPr,ProstorId);
        end;
      end;
    end;
end;
{!}
Function CenaSPopustom(ZacCena,Procent,AgPop:Double):Double;
begin
  Result:=ZacCena;

  if Procent<>0 then
    Result := Result - (Result*Procent/100);

  if AgPop<>0 then
    Result := Result - (Result*AgPop/100);
end;

Function CenaBivAllPopusti(ZacCena:Double):Double;
var CenaDajatev:Double;
begin
  Result:=ZacCena;

  if dlgPrijave.AgPopust<>0 then
    Result := Result - (Result*dlgPrijave.AgPopust/100);

  if dlgPrijave.PopustOds<>0 then begin
    cenadajatev:=OsnovnaCenaDajatevIzBivanja(dlgPrijave.Storitev_ai,TekocaValuta);
    Result := Result - ((Result-CenaDajatev)*dlgPrijave.PopustOds/100);
  end;
end;

Function CenaBivSPopustom(ZacCena:Double):Double;
var CenaDajatev:Double;
begin
  if dlgPrijave.PopustOds<>0 then begin
    cenadajatev:=OsnovnaCenaDajatevIzBivanja(dlgPrijave.Storitev_ai,TekocaValuta);
    Result:=ZacCena-((ZacCena-CenaDajatev)*dlgPrijave.PopustOds/100);
  end
  else
    Result:=ZacCena;
end;

procedure TdlgPrijave.PostaviVidnostZnizaneCene;
var
  PopustId : Integer;
begin
  PopustId:=0;
  try
    if popust_id.text='' then PopustId:=0
                         else PopustId:=StrToInt(Popust_id.text);
  except
  end;

  ZnizanaCena_B.Visible := PopustId<>0;
  ov4.Visible := PopustId<>0;
  ZnizanaCena_B.Enabled := ZnizanaCena_B.Visible AND (dlgPrijave.PopustOds=0);
end;

procedure TdlgPrijave.OpozoriRojstniDan(G_id:double; RD:TDateTime);
var
  Rojen : TDateTime;
  Y_g,M_g,D_g,
  Y_d,M_d,D_d : word;
begin
  if PrijavaShowRD_prm then begin
    Rojen := 0;
    if G_id<>0 then begin
      dmsql.query('SELECT DAT_ROJSTVA FROM GOST WHERE GOST_ID='+FloatToStr(G_id),'DBRECEPC');
      if not dmsql.Prazno then
        Rojen := dmsql.sql.fieldbyname('DAT_ROJSTVA').AsDateTime;
    end
    else
      Rojen := RD;

    if Rojen <> 0 then begin
      DecodeDate(Rojen, Y_g,M_g,D_g);
      DecodeDate(Date, Y_d,M_d,D_d);

      if (M_g = M_d) AND (D_g = D_d) then
        MessageDlg(PrevedenTekst('GOST DANES PRAZNUJE ROJSTNI DAN !  '),mtInformation,[mbOk],0);
    end;
  end;
end;

procedure TdlgPrijave.PrikazCRM(G_id:double);
var Nivo : string;
    Stanje : double;
begin
  if SAVA_Tocka_prm AND (G_id<>0) AND JeCRM_Gost(G_id, Nivo, Stanje) then begin

    lbl_R_vr.Caption := Nivo;
    lbl_K_vr.Caption := FormatFloat('##,###,##0.00', Stanje);

    lbl_R.Visible := true;
    lbl_R_vr.Visible := true;
    lbl_K.Visible := true;
    lbl_K_vr.Visible := true;
    lblF7.Visible := true;

    if AutoCRM_opombe_prm AND FNovaPrijava then
      lblF7Click(Self);
  end
  else begin
    lbl_R.Visible := false;
    lbl_R_vr.Visible := false;
    lbl_K.Visible := false;
    lbl_K_vr.Visible := false;
    lblF7.Visible := false;
  end;

  if G_id<>0 then
    OpozoriRojstniDan(G_id, DatRojen);

  LoadOpombe;
end;

procedure TdlgPrijave.PodatkiEnabled(dostop : boolean);
var
  Nivo:string;
  Stanje:double;
begin
  pnlHitriGost.Enabled := dostop;
  {Podatki6.Enabled := dostop;
  Podatki7.Enabled := dostop;
  Podatki8.Enabled := dostop;
  Podatki9.Enabled := dostop;
  Podatki10.Enabled := dostop;
  Podatki11.Enabled := dostop;}

  Podatki7.ReadOnly := SAVA_Tocka_prm AND (dmPrijave.tblPrijaveGost_id.Value<>0) AND JeCRM_Gost(dmPrijave.tblPrijaveGost_id.Value, Nivo,Stanje) and (not Glob_UpdateCRM_podatkeGosta);

  if dostop then
    Podatki6.SetFocus;
end;

procedure TdlgPrijave.GOST_IDChange(Sender: TObject);
begin
  podatki1.text:='';
  podatki2.text:='';
  podatki3.text:='';
  podatki4.text:='';
  podatki5.text:='';

  DrzavaId:=0;
  JezikSKId:=0;
  TekociSpol:='';
  DatRojen:=0;
  TipDokumenta:='';
  IdDokumenta:='';
  NasUlica := '';
  NasKraj := '';
  Gsm := '';
  email := '';

  Podatki6.ItemIndex := -1;
  Podatki7.text:='';
  Edit3.text:='';
  Podatki8.text:='';
  Podatki9.text:='';
  Podatki10.ItemIndex := -1;
  Podatki11.text:='';
  PodatkiEnabled(false);

  Edit1.text:='';
  Edit2.text:='';
  PrikazCRM(0);
end;

function TdlgPrijave.NiZZZS_cenik : boolean;
begin
  Result := true;
  dmsql.query('select ZZZS from VRSTA_CENIKA '+
              ' where REC_ZDR=1 and CENIK_ID = '+IntToStr(SifraPogodbe),'DBRECEPC');
  if (not dmsql.Prazno) then
    Result := (dmSQL.SQL.FieldByName('ZZZS').AsInteger <> 1);
end;

procedure TdlgPrijave.PreveriCenoIzRez(Pog_ID,S_ID,S_AI : integer);
var
  Rez_Pog_id, Rez_S_ID, Rez_C_AI, Rez_obr_id : integer;
  Rez_Cena, Cenik_Cena : double;
  Rez_FiksC : string;
begin
  dmsql.query('select POGODBA_ID, STORITEV_ID, CENIK_AI, OBRAT_ID, CENA, AG_POPUST_ODS, FIKSNA_CENA from REZERV_STORITVE_DNEVNI '+
              ' where REZERVACIJA_ID = ' + IntToStr(dmPrijave.tblPrijaveREZERVACIJA_ID.AsInteger) +
                ' and DOLOCILO_ID = ' + IntToStr(dmPrijave.tblPrijavePOSTAVKA_ID.AsInteger) +
                ' and VRSTA_STORITVE = 3' +
                ' and DATUM='+FormatSQLDate(TekociPrihod),'DBRECEPC');
  if dmsql.sql.RowsAffected  = 0 then
    dmsql.query('select POGODBA_ID, STORITEV_ID, CENIK_AI, OBRAT_ID, CENA, AG_POPUST_ODS, FIKSNA_CENA from REZERV_STORITVE '+
                ' where REZERVACIJA_ID = ' + IntToStr(dmPrijave.tblPrijaveREZERVACIJA_ID.AsInteger) +
                  ' and DOLOCILO_ID = ' + IntToStr(dmPrijave.tblPrijavePOSTAVKA_ID.AsInteger) +
                  ' and VRSTA_STORITVE = 3','DBRECEPC');

  Rez_Pog_id := dmsql.sql.fieldbyname('POGODBA_ID').AsInteger;
  Rez_S_ID := dmsql.sql.fieldbyname('STORITEV_ID').AsInteger;
  Rez_C_AI := dmsql.sql.fieldbyname('CENIK_AI').AsInteger;
  Rez_obr_id := dmsql.sql.fieldbyname('OBRAT_ID').AsInteger;
  Rez_Cena := dmsql.sql.fieldbyname('CENA').AsFloat;
  if dmsql.sql.fieldbyname('FIKSNA_CENA').AsString <> '' then
    Rez_FiksC := dmsql.sql.fieldbyname('FIKSNA_CENA').AsString
  else
    Rez_FiksC := 'N';

  if {(Rez_FiksC = 'D') AND} (Pog_ID = Rez_Pog_id) AND (S_ID = Rez_S_ID) then begin

    if S_AI <> 0 then
      Cenik_Cena := CenaStoritve(S_AI,TekocaValuta)
    else
      Cenik_Cena := CenaStoritveNaDan(Pog_ID, {Rez_obr_id} Globals.TekociObrat,
                                   3,S_ID,TekocaValuta,DatumCenika,S_ai);

    if (Cenik_Cena <> Rez_cena) AND (Cenik_Cena <> 0) then begin
      AgPopust := 100 - (Rez_cena * 100 / Cenik_Cena);
      dmPrijave.tblPrijaveFIKSNA_CENA.AsString := 'D';
    end
    else if (Rez_FiksC = 'D') OR (Rez_FiksC = 'N') then
      dmPrijave.tblPrijaveFIKSNA_CENA.AsString := Rez_FiksC;

  end
  else begin
    AgPopust := 0;
    if FNovaPrijava AND (not FiksnaCenaOtroka) then
      dmPrijave.tblPrijaveFIKSNA_CENA.AsString := 'N';
  end;

  PrviAgPopust:=AgPopust;
end;


function IndexOfSpol(S:string) : Integer;
begin
  if S='Z' then
    Result := 1
  else if S='M' then
    Result := 0
  else
    Result := -1;
end;

function IndexOfObjectText(const S: String): Integer;
var
  I : Integer;
begin
  Result := -1;
  for I := 0 to dlgPrijave.Podatki10.Items.Count-1 do
  begin
    if copy(dlgPrijave.Podatki10.Items.Strings[I],
            Pos(#9,dlgPrijave.Podatki10.Items.Strings[I])+1,
            Length(dlgPrijave.Podatki10.Items.Strings[I])-Pos(#9,dlgPrijave.Podatki10.Items.Strings[I])) = S then
    begin
      Result := I;
      Exit;
    end;
  end;
end;

procedure TdlgPrijave.PodatkiDokumentaIzIR;
begin
  if (Recepcija_prm='HIT') AND eTurizem_prm then begin
    dmSql.query(KonvertSQL.Prevedi_SQL(
              'SELECT KG.TIP_DOKUMENTA_AJPES, KG.STEVILKA_OS_DOK '+
              'FROM IR.V_ROS_KNJIGA_GOSTOV KG WHERE KG.ID_GOSTA='+FloatToStr(dmGosti.tblGostiGost_id.Value)),'DBRECEPC');
    if not dmSql.Prazno then begin
      Podatki10.ItemIndex := IndexOfObjectText(dmSql.sql.fieldbyname('TIP_DOKUMENTA_AJPES').asstring);
      Podatki11.text := Trim(dmSql.sql.fieldbyname('STEVILKA_OS_DOK').asstring);
    end;
  end;
end;

procedure TdlgPrijave.PripraviPremestitev;
var st_gosta : double;
    drzava,JS,cenikai,daj1ai,daj2ai:integer;
    Naziv,Priimek,Ime,naslov,kraj,rojen,opomba,spol,Dokum,Obroki,TipDok,IdDok,tel,mail:string;
    jezikId,valutaId,valutaIdTT,tipprostorId,prostorId,storitevId,Dajatev1Id,Dajatev2Id,PopustId,pogodbaId:integer;
    OsnCena, cena,cenad1,cenad2,popods,cenadajatev:double;
    DatRoj:TDateTime;
begin
  SpremembaP_TG := false;
  FTestiraj    := False;
  DatumCenika  := DatumAktualnegaCenika(Globals.TekociObrat);
  DatumObracuna:=Trunc(DatumZadnjegaObracuna(Globals.TekociObrat));
  TekocaPrijava:= dmPrijave.tblPrijavePRIJAVA_ID.asinteger;
  PrviPrihod   := dmPrijave.tblPrijaveDAT_PRI.value;
  PrviOdhod    := dmPrijave.tblPrijaveDAT_ODH.value;
  PrviObrokP   := dmPrijave.tblPrijaveTIP_OBROK_P.asstring;
  PrviObrokO   := dmPrijave.tblPrijaveTIP_OBROK_O.asstring;
  PrviZaseda   := dmPrijave.tblPrijaveALI_ZASEDA_LEZ.AsString;

  if scrollbox1.enabled then begin
    skupina_id.SetFocus;
    dmPrijave.tblPrijaveDAT_PRI.value:=DatumObracuna;
  end;
  TekociPrihod := dmPrijave.tblPrijaveDAT_PRI.value;
  TekociOdhod  := dmPrijave.tblPrijaveDAT_ODH.value;
//  if PodatkiGosta(StrToFloat(GOST_ID.text),Naziv,Priimek,Ime,naslov,kraj,rojen,opomba,drzava,spol,Dokum) then begin
  if PodatkiGosta2(StrToFloat(GOST_ID.text),Naziv,Priimek,Ime,naslov,kraj,rojen,opomba,drzava,JS,spol,Dokum,TipDok,IdDok,tel,mail,DatRoj) then begin
    Podatki1.text:=dmGosti.PocistiTekst(Naziv);
    Edit1.Text:=dmGosti.PocistiTekst(Priimek);
    Edit2.Text:=dmGosti.PocistiTekst(Ime);
    if Recepcija_prm='HIT' then begin
      Podatki2.text:=Naslov + ' - ' +Kraj;
      Podatki3.text:=Dokum;
      Podatki4.text:=Rojen;
    end
    else begin
      Podatki2.text:=Naslov;
      Podatki3.text:=Kraj;
      Podatki4.text:=Rojen;
    end;
    Podatki5.text:=Opomba;

    Podatki6.ItemIndex := IndexOfSpol(spol);
    Podatki7.text:=FormatDateTime('dd.mm.yyyy',Int(DatRoj));
    Edit3.text:=dmGosti.StarostOsebe(DatRoj);
    Podatki8.text:=IntToStr(drzava);
    Podatki9.text:=Naziv_Drzave(drzava);
    if Podatki9.text='' then
      Podatki8.text := Podatki9.text;
    Podatki10.ItemIndex := IndexOfObjectText(TipDok);
    Podatki11.text:=Trim(IdDok);
    PodatkiEnabled(false);

    DrzavaId:=drzava;
    JezikSKId:=JS;
    TekociSpol:=spol;
    DatRojen := DatRoj;
    TipDokumenta := TipDok;
    IdDokumenta := IdDok;
    NasUlica := naslov;
    NasKraj := kraj;
    Gsm := tel;
    email := mail;

    {dmsql.query('SELECT DAT_ROJSTVA FROM GOST WHERE GOST_ID='+FloatToStr(dmPrijave.TblPrijaveGost_id.Value),'DBRECEPC');
    if not dmsql.Prazno then
      DatRojen := dmsql.sql.fieldbyname('DAT_ROJSTVA').AsDateTime;}

    PrikazCRM(dmPrijave.tblPrijaveGost_id.Value);

    DBEdit1.Hint := dmPrijave.tblPrijaveOPOMBA.AsString;
  end
  else begin
    Podatki1.text:='';
    Podatki2.text:='';
    Podatki3.text:='';
    Podatki4.text:='';
    Podatki5.text:='';

    DrzavaId:=0;
    JezikSKId:=0;
    TekociSpol:='';
    DatRojen:=0;
    TipDokumenta:='';
    IdDokumenta:='';
    NasUlica := '';
    NasKraj := '';
    Gsm := '';
    email := '';

    Podatki6.ItemIndex := -1;
    Podatki7.text:='';
    Edit3.text:='';
    Podatki8.text:='';
    Podatki9.text:='';
    Podatki10.ItemIndex := -1;
    Podatki11.text:='';
    PodatkiEnabled(false);

    PrikazCRM(0);
    Edit1.text:='';
    Edit2.text:='';
  end;
  if PodatkiBivanjaPrijave(TekocaPrijava,jezikId,valutaId,valutaIdTT,tipprostorId,prostorId,storitevId,Dajatev1Id,Dajatev2Id,PopustId,pogodbaId,cenikai,daj1ai,daj2ai,cena,cenad1,cenad2,popods,AgPopust,Obroki) then begin
    PrvoBivanje:=storitevId;
    PrvoBivanje_ai:=cenikai;
    PrvaValuta:=ValutaId;
    PrviPopust:=PopustId;
    PrvaSoba:=ProstorId;
    PrviTipPr:=TipProstorId;
    Jezikovna_skupina.text:=inttostr(jezikId);
    valuta_id.text:=inttostr(valutaId);
    TekocaValuta:=ValutaId;
    TekocaValutaTT:=ValutaIdTT;
    ov2.caption:=OznakaValute(TekocaValutaTT);
    ov3.caption:=ov2.caption;
    PrviObroki := Obroki;
    cbObroki.ItemIndex := dmPremestitve.IndeksOdObrokov(Obroki);
    ObrokiSave := cbObroki.ItemIndex;
    ObrokiIzRez := -1;


    {if ValutaDajatveSIT_prm then
      TekocaValutaTT := VodilnaValuta_prm
    else
      TekocaValutaTT := TekocaValuta;}
    tip_prostor_id.text:=inttostr(tipprostorId);
    Prostor_id.text:=inttostr(prostorId);
    storitev_id.text:=inttostr(storitevId);
    if dajatev1Id=0 then begin dajatev1_id.Text:=''; CenaDajatve1.text:=''; end
                    else dajatev1_id.text:=inttostr(dajatev1Id);
    if dajatev2Id=0 then begin dajatev2_id.Text:=''; CenaDajatve2.text:=''; end
                    else dajatev2_id.text:=inttostr(dajatev2id);
    if popustId=0 then popust_id.text:=''
                  else begin
                         popust_id.text:=inttostr(popustId);
                         PopustOds:=popods;
                         Popust_ods.text:=FormatFloatPopust(popods);
                       end;
    if dmPrijave.TblPrijaveREZERVACIJA_ID.asinteger=0 then PogodbaRezervacije:=False
                                                      else PogodbaRezervacije:=True;
    sifrapogodbe:=pogodbaId;
    Postavi_cbPogodbaID;
    Storitev_ai:=cenikai;
    PrvaValTT:=ValutaIdTT;
    PrvaTT1_ai:=daj1ai;
    PrvaTT2_ai:=daj2ai;
    Dajatev1_ai:=daj1ai;Dajatev2_ai:=daj2ai;

    PrvaCenaBiv := cena;
    PrvaCenaDaj1 := cenad1;
    PrvaCenaDaj2 := cenad2;

    Daj1Cena:=cenad1;Daj2Cena:=cenad2;
    PrviPopustOds:=popods;
    PrviAgPopust:=AgPopust;

    if EksaktnaCenaIzRez_prm AND (dmPrijave.tblPrijaveREZERVACIJA_ID.AsInteger <> 0) AND (dmPrijave.tblPrijave.state<>dsBrowse) AND NiZZZS_cenik then begin
      PreveriCenoIzRez(sifrapogodbe,storitevId,cenikai);
    end;

    PopustOds:=popods;
    cenaDajatev:=OsnovnaCenaDajatevIzBivanja(Storitev_ai,TekocaValuta);
    cena:=cena-CenaDajatev;
    if popods<>100 then
      OsnovaBivanja:=(cena*100)/(100-popods)
    else
      OsnovaBivanja:=OsnovnaCenaBivanja(PrvoBivanje_ai,TekocaValuta);
    OsnovaBivanja:=OsnovaBivanja+CenaDajatev;
    DolociSteviloPaketov(false);


    storitev.text:=NazivStoritve_Oblika(3,storitevId,OblikaPaketa,OdbitekNaDan);
    CenaStoritve_B.text:=FormatFloat('##,###,##0.00',OsnovaBivanja);
    ZnizanaCena_B.text:=FormatFloat('##,###,##0.00',CenaBivSPopustom(OsnovaBivanja));

    if AgPopust<>0 then begin
      if AgPopust<>100 then
        OsnovaBivanja:=(OsnovaBivanja*100)/(100-AgPopust)
      else
        OsnovaBivanja:=OsnovnaCenaBivanja(PrvoBivanje_ai,TekocaValuta);
    end;


    if SkrijPogodbeneCene(SifraPogodbe) then begin
      CenaStoritve_B.Visible := false;
      ov1.Visible := false;
      ZnizanaCena_B.Visible := false;
      ov4.Visible := false;
    end
    else begin
      CenaStoritve_B.Visible := true;
      ov1.Visible := true;
      PostaviVidnostZnizaneCene;
    end;

    if dajatev1Id<>0 then begin
                            dajatev1.text:=NazivStoritve(4,dajatev1Id);
                            CenaDajatve1.text:=FormatFloat('##,###,##0.00',Daj1Cena);
                          end;
    if dajatev2Id<>0 then begin
                            dajatev2.text:=NazivStoritve(4,dajatev2Id);
                            CenaDajatve2.text:=FormatFloat('##,###,##0.00',Daj2Cena);
                          end;
  end else begin
    Jezikovna_skupina.text:='';
    valuta_id.text:='';
    tip_prostor_id.text:='';Prostor_id.text:='';
    storitev_id.text:='';
    dajatev1_id.text:='';dajatev2_id.text:='';
    popust_id.text:='';
    sifrapogodbe:=PostaviPrivzetiCenik(Globals.TekociObrat,IND_CENIK);
    Postavi_cbPogodbaID;
    PogodbaRezervacije:=False;
    Storitev_ai:=0;OsnovaBivanja:=0;
    Dajatev1_ai:=0;Dajatev2_ai:=0;
    Daj1Cena:=0;Daj2Cena:=0;
    PopustOds:=0;
    AgPopust := 0;
  end;
  PrikaziStDni;
end;

procedure TdlgPrijave.DolociPostrezbo;
var
  Z,K,V,SifraZ,SifraK,SifraV:Integer;
begin
  try
//    if (ObrokiIzRez<>-1) and (ObrokiIzRez=ObrokiSave) then
//      Exit;

    if ((Recepcija_prm='PALACE')OR(Recepcija_prm='ADRIA')) AND (PopustOds=100) AND ( (Date - Int(DatRojen)) < (Status_otrok_prm * 365) ) then
      cbObroki.ItemIndex := 0
    else begin
      DolociObrokeStoritve(Storitev_ai,Z,K,V,SifraZ,SifraK,SifraV);
      cbObroki.ItemIndex := dmPremestitve.IndeksOdObrokov(IntToStr(Z)+
                                                          IntToStr(K)+
                                                          IntToStr(V));
      {if True then
        KontrolaObrokov}
    end;

    ObrokiSave := cbObroki.ItemIndex;

  except
  end
end;

function TdlgPrijave.Storitev_Ni_popust : boolean;
var
  Vrednost,err:Integer;
begin
  Result := false;

  { 05.08.2016
   if (Recepcija_prm='CATEZ') AND (storitev_id.text <> '') then begin
    Val(Storitev_id.text,Vrednost,err);
    if err=0 then begin
      dmsql.query('select NI_POPUST from storitev where VRSTA_STORITVE=3 '+
                    ' and STORITEV_ID='+IntToStr(Vrednost),'DBRECEPC');

      Result := dmsql.sql.fieldbyname('NI_POPUST').AsInteger = 1;
      if Result then
        Popust_id.text:='';

    end;
  end;}
end;

procedure TdlgPrijave.PostaviOtroskiPopust(brisi : boolean;Soba : LongInt);
var
  Year, ItaOseba : Integer;
  Podan,PodanIzRez,OK : boolean;
  PopustID, SkupId : LongInt;
  PopustProc,PopustZnes : Double;
begin
  Podan := false;
  PodanIzRez := false;
  FiksnaCenaOtroka := false;
  FiksnaCenaZnesek := 0;
  PopustIzRez := 0;
  PopustIdIzRez := 0;
  if Storitev_Ni_popust then Exit;

  SkupId := 0;
  PopustProc := 0;

  if dmPrijave.TblPrijaveGost_id.Value<>0 then begin
    DatRojen := Date-20*356;
    dmsql.query('SELECT DAT_ROJSTVA, PARTNER_ID FROM GOST WHERE GOST_ID='+FloatToStr(dmPrijave.TblPrijaveGost_id.Value),'DBRECEPC');
    if not dmsql.Prazno then begin
      DatRojen := dmsql.sql.fieldbyname('DAT_ROJSTVA').AsDateTime;
      SkupId := dmsql.sql.fieldbyname('PARTNER_ID').AsInteger;
    end;
  end;

  Year := Trunc((Date-DatRojen)/365);

  if brisi then begin
    Popust_id.text:='';

// Igor 29.10.2013 >>  ok
    if (Recepcija_prm='DELFIN') then begin
      TG_otrok := 0;
      if dmPrijave.tblPrijaveOBRAT_ID.AsInteger=1001011 then begin
        if Year<13 then begin
          TG_otrok := 3;
          dmPrijave.tblPrijaveTIP_GOST_ID.asinteger := 3;
        end
        else if dmPrijave.tblPrijaveTIP_GOST_ID.asinteger = 3 then begin
          if Otipgosta<>0 then
            dmPrijave.tblprijaveTIP_GOST_ID.asinteger := Otipgosta
          else
            dmPrijave.tblprijaveTIP_GOST_ID.asinteger := 1;
        end;
      end;

      if (SkupId<>0) and (dmPrijave.tblPrijaveSKUPINA_ID.AsInteger=0) then begin
        dmPrijave.tblPrijave['SKUPINA_ID'] := SkupId;
        skupina.Text := NazivPartnerja(dmPrijave.tblPrijaveSKUPINA_ID.AsInteger);
      end;

    end;
// Igor 29.10.2013 <<
  end;

  Podan := false;
  PodanIzRez := false;
  PopustID := 0;
  OK := false;

  if RezOtrokPopust_prm AND (dmPrijave.tblPrijaveREZERVACIJA_ID.asinteger<>0) then begin

    ItaOseba := 1;
    if Soba<>0 then begin
      dmsql.query(KonvertSQL.Prevedi_SQL(
                  'select count(PRIJAVA.PRIJAVA_ID) as ST_G '+
                   ' from PRIJAVA, PREMESTITEV '+
                   'where PRIJAVA.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID '+
                    ' and PREMESTITEV.VRSTA_STORITVE = 3 '+
                    ' and PREMESTITEV.STATUS = '+#39+'A'+#39+
                    ' and PRIJAVA.PRIJAVLJEN = '+#39+'D'+#39+
                  //  ' and PREMESTITEV.PROSTOR_ID = '+IntToStr(Soba)+
                    ' and PRIJAVA.REZERVACIJA_ID = '+IntToStr(dmPrijave.tblPrijaveREZERVACIJA_ID.asinteger)+
                    ' and PRIJAVA.POSTAVKA_ID = '+IntToStr(dmPrijave.tblPrijavePOSTAVKA_ID.asinteger)),'DBRECEPC');
      if not dmsql.Prazno then
        ItaOseba := dmsql.sql.FieldByName('ST_G').AsInteger+1;
    end;

    dmsql.query(KonvertSQL.Prevedi_SQL(
                'select round((KOLIKO_OSEB-coalesce(KOLIKO_OTROK,0)-coalesce(KOLIKO_OTROK_1,0)-coalesce(KOLIKO_OTROK_2,0))/KOLIKO_SOB) as ODRASLI, '+
                       'round(coalesce(KOLIKO_OTROK,0)/KOLIKO_SOB) as OTROK_1, POPUST_ID as P_ID_1, POPUST_PROC as P_PROC_1, POPUST_ZNES as P_ZN_1, '+
	                     'round(coalesce(KOLIKO_OTROK_1,0)/KOLIKO_SOB) as OTROK_2, POPUST_ID_1 as P_ID_2, POPUST_PROC_1 as P_PROC_2, POPUST_ZNES_1 as P_ZN_2, '+
	                     'round(coalesce(KOLIKO_OTROK_2,0)/KOLIKO_SOB) as OTROK_3, POPUST_ID_2 as P_ID_3, POPUST_PROC_2 as P_PROC_3, POPUST_ZNES_2 as P_ZN_3 '+
                 ' from REZERV_DOLOCILA '+
                 'where REZERVACIJA_ID = '+IntToStr(dmPrijave.tblPrijaveREZERVACIJA_ID.asinteger)+
                  ' and DOLOCILO_ID = '+IntToStr(dmPrijave.tblPrijavePOSTAVKA_ID.asinteger)),'DBRECEPC');
//    if (not dmsql.Prazno) AND
//       ( (dmsql.sql.FieldByName('OTROK_1').AsInteger<>0) OR
//         (dmsql.sql.FieldByName('OTROK_2').AsInteger<>0) OR
//         (dmsql.sql.FieldByName('OTROK_3').AsInteger<>0) ) then begin
    if (not dmsql.Prazno) AND
       ( ((dmsql.sql.FieldByName('OTROK_1').AsInteger<>0) and (dmsql.sql.FieldByName('P_ID_1').AsInteger<>0)) OR
         ((dmsql.sql.FieldByName('OTROK_2').AsInteger<>0) and (dmsql.sql.FieldByName('P_ID_2').AsInteger<>0)) OR
         ((dmsql.sql.FieldByName('OTROK_3').AsInteger<>0) and (dmsql.sql.FieldByName('P_ID_3').AsInteger<>0)) ) then begin

      Podan := true;
      PodanIzRez := true;

      if ItaOseba > dmsql.sql.FieldByName('ODRASLI').AsInteger then begin
        ItaOseba := ItaOseba - dmsql.sql.FieldByName('ODRASLI').AsInteger;
        if ItaOseba <= dmsql.sql.FieldByName('OTROK_1').AsInteger then begin
          PopustID := dmsql.sql.FieldByName('P_ID_1').AsInteger;
          PopustProc := dmsql.sql.FieldByName('P_PROC_1').AsFloat;
          PopustZnes := dmsql.sql.FieldByName('P_ZN_1').AsFloat;
        end
        else if ItaOseba <= (dmsql.sql.FieldByName('OTROK_1').AsInteger+
                             dmsql.sql.FieldByName('OTROK_2').AsInteger) then begin
          PopustID := dmsql.sql.FieldByName('P_ID_2').AsInteger;
          PopustProc := dmsql.sql.FieldByName('P_PROC_2').AsFloat;
          PopustZnes := dmsql.sql.FieldByName('P_ZN_2').AsFloat;
        end
        else if ItaOseba <= (dmsql.sql.FieldByName('OTROK_1').AsInteger+
                             dmsql.sql.FieldByName('OTROK_2').AsInteger+
                             dmsql.sql.FieldByName('OTROK_3').AsInteger) then begin
          PopustID := dmsql.sql.FieldByName('P_ID_3').AsInteger;
          PopustProc := dmsql.sql.FieldByName('P_PROC_3').AsFloat;
          PopustZnes := dmsql.sql.FieldByName('P_ZN_3').AsFloat;
        end;

      end;
    end;


    if RezOtrokPopustSamoRez_prm then begin            {  upoštevanje popustov izkljuèno iz rezervacije - èe ni popusta na rez. se ne upoštavajo otroški popusti ob prijavi  }
      Podan := true;
      PodanIzRez := true;
    end;

  end;


  if (not Podan) AND ((Recepcija_prm = 'CATEZ') OR PopustObrat_prm) then begin
    try
      if DodatnoLezisce then
        dmsql.query(KonvertSQL.Prevedi_SQL(
                    'SELECT POPUST.POPUST_ID,decode(coalesce(POPUST_OBRAT.ODSTOTEK,0),0,POPUST.ODSTOTEK,POPUST_OBRAT.ODSTOTEK) ODSTOTEK,'+
                           'POPUST.LETO_OD,POPUST.LETO_DO,POPUST.DODATNO_L '+
                     ' FROM POPUST,POPUST_OBRAT WHERE POPUST.VRSTA='+#39+'P'+#39+
                      ' AND coalesce(POPUST.NEAKTIVNO,''0'')<>''1'' '+
                      ' AND POPUST.POPUST_ID=POPUST_OBRAT.POPUST_ID '+
                      ' AND POPUST_OBRAT.OBRAT_ID='+IntToStr(Globals.TekociObrat) +
                    ' order by POPUST.DODATNO_L desc,POPUST.POPUST_ID'),'DBRECEPC')
      else
        dmsql.query(KonvertSQL.Prevedi_SQL(
                    'SELECT POPUST.POPUST_ID,decode(coalesce(POPUST_OBRAT.ODSTOTEK,0),0,POPUST.ODSTOTEK,POPUST_OBRAT.ODSTOTEK) ODSTOTEK,'+
                           'POPUST.LETO_OD,POPUST.LETO_DO,POPUST.DODATNO_L '+
                     ' FROM POPUST,POPUST_OBRAT WHERE POPUST.VRSTA='+#39+'P'+#39+
                      ' AND coalesce(POPUST.NEAKTIVNO,''0'')<>''1'' '+
                      ' AND POPUST.POPUST_ID=POPUST_OBRAT.POPUST_ID '+
                      ' AND POPUST_OBRAT.OBRAT_ID='+IntToStr(Globals.TekociObrat) +
                      ' AND POPUST.DODATNO_L='+#39+'N'+#39+
                    ' order by POPUST.POPUST_ID'),'DBRECEPC');

      OK := (not dmsql.Prazno);
    except
      OK := false;
    end;
  end
  else
    OK := false;


  if (not Podan) AND (not OK) AND (dmPrijave.tblPrijaveRezervacija_id.asinteger<>0) AND (Pogodba_id<>0) then begin
(*
select * from REZERV_POPUSTI WHERE POG_REZ_ID IN (
select REZERVACIJA_ID from rezervacija where pogodba_ID=54)
*)
    try
      if DodatnoLezisce then
        dmsql.query('SELECT POGODBA_POPUSTI.POPUST_ID,POGODBA_POPUSTI.ODSTOTEK,POGODBA_POPUSTI.LETO_OD,POGODBA_POPUSTI.LETO_DO,POPUST.DODATNO_L '+
                     ' FROM POGODBA_POPUSTI,POPUST WHERE POPUST.VRSTA='+#39+'P'+#39+
                      ' AND POGODBA_POPUSTI.POPUST_ID = POPUST.POPUST_ID '+
                      ' AND POGODBA_POPUSTI.POG_REZ_ID='+IntToStr(Pogodba_id) +
                    ' order by POPUST.DODATNO_L desc,POGODBA_POPUSTI.POPUST_ID','DBRECEPC')
      else
        dmsql.query('SELECT POGODBA_POPUSTI.POPUST_ID,POGODBA_POPUSTI.ODSTOTEK,POGODBA_POPUSTI.LETO_OD,POGODBA_POPUSTI.LETO_DO,POPUST.DODATNO_L  '+
                     ' FROM POGODBA_POPUSTI,POPUST WHERE POPUST.VRSTA='+#39+'P'+#39+
                      ' AND POGODBA_POPUSTI.POPUST_ID = POPUST.POPUST_ID '+
                      ' AND POGODBA_POPUSTI.POG_REZ_ID='+IntToStr(Pogodba_id) +
                      ' AND POPUST.DODATNO_L='+#39+'N'+#39+
                    ' order by POGODBA_POPUSTI.POPUST_ID','DBRECEPC');

      OK := (not dmsql.Prazno);
    except
      OK := false;
    end;
  end;



  if (not Podan) AND (not OK) then begin
    if DodatnoLezisce then
      dmsql.query('SELECT POPUST_ID,ODSTOTEK,LETO_OD,LETO_DO,DODATNO_L FROM POPUST WHERE VRSTA='+#39+'P'+#39+
                  ' AND coalesce(NEAKTIVNO,''0'')<>''1'' '+
                  ' order by DODATNO_L desc,POPUST_ID','DBRECEPC')
    else
      dmsql.query('SELECT POPUST_ID,ODSTOTEK,LETO_OD,LETO_DO,DODATNO_L FROM POPUST WHERE VRSTA='+#39+'P'+#39+
                  ' AND DODATNO_L='+#39+'N'+#39+
                  ' AND coalesce(NEAKTIVNO,''0'')<>''1'' '+
                  ' order by POPUST_ID','DBRECEPC');
  end;

  if (not Podan) then begin
    OK := false;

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
  end;

  if Podan AND (PopustID<>0) then begin
    if PodanIzRez then begin
      PopustIdIzRez := PopustID;
      PopustIzRez := PopustProc;
    end;
    Popust_id.text:=inttostr(PopustID);
    if {(PopustProc <> 0) AND} (PopustZnes<>0) then begin

      FiksnaCenaOtroka := true;
      FiksnaCenaZnesek := PopustZnes;
      dmPrijave.tblPrijaveFIKSNA_CENA.AsString := 'D';

      ZnizanaCena_B.text:=FormatFloat('##,###,##0.00',PopustZnes);

      ZnizanaCena_BExit(Self);

      {PopustOds := PopustProc;
      Popust_ods.text := FormatFloatPopust(PopustProc);
      Popust_ods.Enabled := PopustOds = 0;}
    end;

  end;
end;

procedure TdlgPrijave.PostaviStoritevNaSobo_ZaSostanovalca(Soba : LongInt);
var
  Params3 : array[0..2] of Variant;
  Params5 : array[0..5] of Variant;
  Cenik, DefCenik : Integer;
  Obroki : string;
begin
  if FNovaPrijava then begin

    if Soba<>0 then begin
      Params3[0] := Globals.TekociObrat;
      Params3[1] := Soba;
      Params3[2] := TekocaPrijava;

      dmsql.QueryPrm(KonvertSQL.Prevedi_SQL(
            'select PR.PRIJAVA_ID, PR.STORITEV_ID, PR.POGODBA_ID, PR.CENIK_AI, PR.OBROKI, S.CENA_NA_SOBO, S.NAZIV '+
            'from PREMESTITEV PR '+
                ' inner join STORITEV S on S.STORITEV_ID = PR.STORITEV_ID '+
                                     ' and S.VRSTA_STORITVE = PR.VRSTA_STORITVE '+
                                     ' and S.CENA_NA_SOBO = 1 '+
            'where PR.VRSTA_STORITVE = 3 '+
            '  and PR.PRIJAVLJEN = ''D'''+
            '  and PR.STATUS = ''A'''+
            '  and PR.OBRAT_ID = :Obrat '+
            '  and PR.PROSTOR_ID = :Soba '+
            '  and PR.DAT_KON > '+FormatSQLDate(TekociPrihod) +
            '  and PR.PRIJAVA_ID <> :Prijava '+
            ' order by PR.PRIJAVA_ID'),'DBRECEPC', Params3);

      if (not dmsql.Prazno) then begin

        if Cena_na_sobo_enotna_storitev_prm then begin

          storitev_id.text := IntToStr(dmsql.sql.FieldByName('STORITEV_ID').AsInteger);
          storitev.text := dmsql.sql.FieldByName('NAZIV').AsString;
          SifraPogodbe := dmsql.sql.FieldByName('POGODBA_ID').AsInteger;
          Storitev_ai := dmsql.sql.FieldByName('CENIK_AI').AsInteger;

          CenaStoritve_B.text:=FormatFloat('##,###,##0.00', 0);
          ZnizanaCena_B.text:=FormatFloat('##,###,##0.00',CenaBivSPopustom(0));

          if not FiksnaCenaOtroka then begin
            AgPopust := 100;
          end;
//          cbObroki.ItemIndex := dmPremestitve.IndeksOdObrokov(dmsql.sql.FieldByName('OBROKI').AsString);
          DolociPostrezbo;

        end
        else begin

          Cenik := dmsql.sql.FieldByName('POGODBA_ID').AsInteger;
          Obroki := dmsql.sql.FieldByName('OBROKI').AsString;

          DefCenik := PostaviPrivzetiCenik(Globals.TekociObrat,IND_CENIK);

          Params5[0] := Cenik;
          Params5[1] := TekocaValuta;
          Params5[2] := DefCenik;
          Params5[3] := Date;
          Params5[4] := Globals.TekociObrat;
          Params5[5] := Obroki;

          dmsql.QueryPrm(KonvertSQL.Prevedi_SQL(                                        // UPOŠTEVAJ ŠE S.TIP_OBROKA
                'select * from ( '+
                'select case when C.POGODBA_ID=:Cenik then 0 else 1 end as Sort, '+
                      ' C.POGODBA_ID, C.STORITEV_ID, C.CENIK_AI, C.NAZIV, '+
                      ' SUM(CASE SO.TIP_OBROK WHEN ''Z'' THEN 1 ELSE 0 END) || '+
                      ' SUM(CASE SO.TIP_OBROK WHEN ''K'' THEN 1 ELSE 0 END) || '+
                      ' SUM(CASE SO.TIP_OBROK WHEN ''V'' THEN 1 ELSE 0 END) AS OBROKI '+
                'from CENIK C '+
                    ' inner join CENIK_VR on CENIK_VR.SES_CENIK_AI = C.CENIK_AI '+
                                       ' and CENIK_VR.VALUTA_ID = :ValId '+
                                       ' and CENIK_VR.CENA = 0 '+
                    ' left outer join CENIK_SEST CS on CS.CENIK_AI = C.CENIK_AI '+
                                            ' and CS.VRSTA_STORITVE = 2 '+
                    ' left outer join STORITEV SO on SO.VRSTA_STORITVE = CS.VRSTA_STORITVE '+
                                               ' and SO.STORITEV_ID = CS.STORITEV_ID '+
                    ' inner join STORITEV S on S.VRSTA_STORITVE = C.VRSTA_STORITVE '+
                                         ' and S.STORITEV_ID = C.STORITEV_ID '+
                                         ' and S.CENA_NA_SOBO = 1 '+
                'where C.POGODBA_ID in (:DefCenik,:Cenik) '+
                 ' and :Datum between C.DAT_VELJ_OD AND C.DAT_VELJ_DO '+
                 ' and C.OBRAT_ID = :Obrat '+
                'group by C.POGODBA_ID, C.STORITEV_ID, C.CENIK_AI, C.NAZIV '+
                ') C '+
                'where Obroki = :Obroki '+
                'order by Sort '),'DBRECEPC', Params5);

          if (not dmsql.Prazno) then begin
            storitev_id.text := IntToStr(dmsql.sql.FieldByName('STORITEV_ID').AsInteger);
            storitev.text := dmsql.sql.FieldByName('NAZIV').AsString;
            SifraPogodbe := dmsql.sql.FieldByName('POGODBA_ID').AsInteger;
            Storitev_ai := dmsql.sql.FieldByName('CENIK_AI').AsInteger;
            CenaStoritve_B.text:=FormatFloat('##,###,##0.00', 0);
            ZnizanaCena_B.text:=FormatFloat('##,###,##0.00',CenaBivSPopustom(0));
            cbObroki.ItemIndex := dmPremestitve.IndeksOdObrokov(Obroki);
            DolociPostrezbo;
          end;
        end;

      end;
    end;

  end;
end;


procedure TdlgPrijave.Kontrola_DodLezezisce_PostaviPopust(Tip,Soba : LongInt);
var
  Napaka, Prosto_L : LongInt;
begin
  if FNovaPrijava then begin
    if Soba<>0 then begin
      Invert_KontrolaProsto(Globals.TekociObrat,0,Tip,Soba,
                            TekociPrihod,TekociOdhod,
                            1, { operacija zasedanja }
                            1, { koliko oseb }
                            $FF,
                            Napaka, Prosto_L);

      if Napaka = 2 then
        DodatnoLezisce := true
      else
        DodatnoLezisce := false;
    end
    else
      DodatnoLezisce := false;

//    PostaviStoritevNaSobo_ZaSostanovalca(Soba);
    PostaviOtroskiPopust(true, Soba);
  end;
end;

procedure TdlgPrijave.zacetek;
var drzava,js: integer;
    Naziv,Priimek,Ime, naslov, kraj, opomba, rojen, spol,Dokum,TipDok,IdDok,tel,mail : string;
    Tip,status,nadstropje:integer;
    Lega : string;
    DatRoj:TDateTime;
begin
  pnlButtons.Enabled := true;
  SpremembaP_TG := false;
  DodatnoLezisce := false;
  Drz_id_rez := DrzavaDomaci_prm;
  ObracunTT_rez := ObracunTT_prm;
  ObracunPrij_rez := ObracunTT_prm;
  Gost_id_rez := 0;
  ImeGosta_rez := '';
  StatGost_rez := '';
  StatOdobril_rez := 0;

  dlgPrijave.PrenesiDS_rez := false;
  CheckDS_rez := true;
  dmPremestitve.sqlPrenosREZ.Close;


  dmgosti.ScanAI := 0;
  dmgosti.JeScan := false;


  FTestiraj := False;
  gost:='---';
  podatki1.Text:='';
  Edit1.text:='';
  Edit2.text:='';
  LegaSobe.Caption := '';
  KrajRojen := '';

  dmPremestitve.Dieta:=0;
  dmPremestitve.DietaID:=0;
  dmPremestitve.Flambe:=0;

  FKart_ai := 0;
  DatumCenika  := DatumAktualnegaCenika(Globals.TekociObrat);

  TG_otrok := 0;
  FiksnaCenaOtroka := false;
  FiksnaCenaZnesek := 0;
  Korekcija_ceneZnesek := 0;

  if ZapisiDef_prm then begin
    if DefTGEvent_prm<>0 then begin
      dmprijave.tblPrijaveTIP_GOST_ID.AsInteger := DefTGEvent_prm;
    end;

    if DefTPEvent_prm<>0 then begin
      dmprijave.tblPrijaveTIP_PROGRAM_ID.AsInteger := DefTPEvent_prm;
    end;

    if DefPKEvent_prm<>0 then begin
      dmprijave.tblPrijaveTIP_PK_ID.AsInteger := DefPKEvent_prm;
    end;
  end;

  if izbranasoba=-9999 then begin
    dmPrijave.tblPrijaveSKUPINA_ID.asinteger:=Oskupina;
    dmPrijave.tblPrijaveTIP_GOST_ID.asinteger:=Otipgosta;
    dmPrijave.tblPrijaveTIP_PROGRAM_ID.asinteger:=Otipprogram;
    dmPrijave.tblPrijaveTIP_PK_ID.asinteger:=OProdKanal;
    dmPrijave.tblPrijaveNOSILEC_ID.asinteger:=ONosilec;
    dmPrijave.tblPrijaveREZERVACIJA_ID.asinteger:=Orezervacija;
    dmPrijave.tblPrijavePOSTAVKA_ID.asinteger:=Opostavka;
    if KasnejsiPrihod then begin
      dmPrijave.tblPrijaveDAT_PRI.value:=ODatPri;
      TekociPrihod:=dmPrijave.tblPrijaveDAT_PRI.value;
      DatumCenika :=dmPrijave.tblPrijaveDAT_PRI.value;
    end;
    dmPrijave.tblPrijaveDAT_ODH.value:=Odatodh;
    dmPrijave.tblPrijaveTIP_OBROK_P.asstring:=OobrokP;
    dmPrijave.tblPrijaveTIP_OBROK_O.asstring:=OobrokO;
    cbObroki.ItemIndex:=OPostrezba;
    dmPrijave.tblPrijaveURA_Z.asinteger := OURA_Z;
    dmPrijave.tblPrijaveURA_K.asinteger := OURA_K;
    dmPrijave.tblPrijaveURA_V.asinteger := OURA_V;
    dmPrijave.tblPrijaveALI_ZASEDA_LEZ.asstring:=Oalizaseda;
    dmPrijave.tblPrijaveOpomba.asstring:=OOpomba;
    TekociOdhod := dmPrijave.TblPrijavedat_odh.value;

    if PrijavaDodatno_prm AND (not PrijavaDodatnoOhrani_prm) then begin
      Panel8.Visible := FNovaPrijava;
      grdDodatne.Visible := false;
      dlgPrijave.Height := FormHeight;
//      dlgPrijave.Position := poScreenCenter;
    end;


  end
  else if izbranasoba=-9 then begin
    dmPrijave.tblPrijaveSKUPINA_ID.asinteger:=Oskupina;
    dmPrijave.tblPrijaveTIP_GOST_ID.asinteger:=Otipgosta;
    dmPrijave.tblPrijaveTIP_PROGRAM_ID.asinteger:=Otipprogram;
    dmPrijave.tblPrijaveTIP_PK_ID.asinteger:=OProdKanal;
    dmPrijave.tblPrijaveNOSILEC_ID.asinteger:=ONosilec;
    dmPrijave.tblPrijaveREZERVACIJA_ID.asinteger:=Orezervacija;
    dmPrijave.tblPrijavePOSTAVKA_ID.asinteger:=Opostavka;
    dmPrijave.tblPrijaveTIP_OBROK_P.asstring:=OobrokP;
    dmPrijave.tblPrijaveTIP_OBROK_O.asstring:=OobrokO;
    cbObroki.ItemIndex:=OPostrezba;
    dmPrijave.tblPrijaveURA_Z.asinteger := OURA_Z;
    dmPrijave.tblPrijaveURA_K.asinteger := OURA_K;
    dmPrijave.tblPrijaveURA_V.asinteger := OURA_V;
    dmPrijave.tblPrijaveALI_ZASEDA_LEZ.asstring:=Oalizaseda;
    dmPrijave.tblPrijaveOpomba.asstring:=OOpomba;
    TekociOdhod := dmPrijave.TblPrijavedat_odh.value;
    dmPrijave.TblPrijaveGost_Id.Value := dlggosti.OhraniGosta_id;
   //  if PodatkiGosta(StrToFloat(GOST_ID.text),Naziv,Priimek,Ime,naslov,kraj,rojen,opomba,drzava,spol,Dokum) then begin
    if PodatkiGosta2(StrToFloat(GOST_ID.text),Naziv,Priimek,Ime,naslov,kraj,rojen,opomba,drzava,js,spol,Dokum,TipDok,IdDok,tel,mail,DatRoj) then begin
      Podatki1.text:=dmGosti.PocistiTekst(Naziv);
      Edit1.text:=dmGosti.PocistiTekst(Priimek);
      Edit2.text:=dmGosti.PocistiTekst(Ime);
      if Recepcija_prm='HIT' then begin
        Podatki2.text:=Naslov + ' - ' +Kraj;
        Podatki3.text:=Dokum;
        Podatki4.text:=Rojen;
      end
      else begin
        Podatki2.text:=Naslov;
        Podatki3.text:=Kraj;
        Podatki4.text:=Rojen;
      end;
      Podatki5.text:=Opomba;

      Podatki6.ItemIndex := IndexOfSpol(spol);
      Podatki7.text:=FormatDateTime('dd.mm.yyyy',Int(DatRoj));
      DatRojen := DatRoj;
      Edit3.text:=dmGosti.StarostOsebe(DatRoj);
      Podatki8.text:=IntToStr(drzava);
      Podatki9.text:=Naziv_Drzave(drzava);
      if Podatki9.text='' then
        Podatki8.text := Podatki9.text;
      Podatki10.ItemIndex := IndexOfObjectText(TipDok);
      Podatki11.text:=Trim(IdDok);
      PodatkiEnabled(false);

      DrzavaId:=drzava;
      JezikSKId:=js;
      TekociSpol:=spol;
      TipDokumenta := TipDok;
      IdDokumenta := IdDok;
      NasUlica := naslov;
      NasKraj := kraj;
      Gsm := tel;
      email := mail;
      PrikazCRM(dmPrijave.tblPrijaveGost_id.Value);
    end;
  end
  else begin
    TekociSpol := '';
    SifraPogodbe:=PostaviPrivzetiCenik(Globals.TekociObrat,IND_CENIK);
    Postavi_cbPogodbaID;
    PogodbaRezervacije:=False;
    kolicina.text:='1';
    valuta_id.text:='';
    storitev.text:='';
    Storitev_ai:=0;
    CenaStoritve_B.Visible := true;
    ov1.Visible := true;
    ZnizanaCena_B.Visible := false;
    ov4.Visible := false;
    jezikovna_skupina.text:='';
    storitev_id.text:='';
    dajatev1_id.text:='';
    dajatev2_id.text:='';
    popust_id.text:='';
    AgPopust:=0;
    cbObroki.ItemIndex := 0;
    ObrokiSave := cbObroki.ItemIndex;
    ObrokiIzRez := -1;

    tip_prostor_id.text:='';
    if izbranasoba>0 then PROSTOR_ID.text:=inttostr(izbranasoba)
                     else PROSTOR_ID.text:='';
  end;

  if IzbranaRez<>0 then begin
    dmPrijave.tblPrijaveRezervacija_id.asinteger:=IzbranaRez;
    dmPrijave.tblPrijavePostavka_id.asinteger:=IzbranaRez_dol;

    FKart_ai := IzbranKart_ai;
    if IzbranGost_id<>0 then
      dmPrijave.tblPrijaveGOST_ID.Value:=IzbranGost_id;

    if isPrijavaIzRoomingListe then
    begin
      Edit1.Text := rmPriimek;
      Edit2.Text := rmIme;
      Podatki6.ItemIndex := IndexOfSpol(rmSpol);
      Podatki7.Text := FormatDateTime('dd.mm.yyyy',Int(rmDatRojstva));
      DatRojen := rmDatRojstva;
      Edit3.text := dmGosti.StarostOsebe(DatRojen);
      DrzavaId := rmDrzavaId;
      Podatki8.Text := IntToStr(DrzavaId);
      Podatki9.text:= Naziv_Drzave(DrzavaId);
      Podatki10.ItemIndex := IndexOfObjectText(rmTipOsDok);
      Podatki11.Text := rmIdOsDok;
    end else
    begin
      if (IzbranGost_id=0) AND (not OhraniImeGostaIzRezerv_prm) then
        IzbraniNazivGosta := '';

      podatki1.Text:=IzbraniNazivGosta;
      dmGosti.RazbijPiimekImeGosta(IzbraniNazivGosta, Priimek,Ime);
      Edit1.text:=Priimek;
      Edit2.text:=Ime;



      if DrzavaRezervGosta_prm then begin
        DrzavaId:=Drz_id_rez;
        JezikSKId:=0;
      end;
    end;
    PrepisRezervacije(IzbranaRez,IzbranaRez_dol);
  end
  else if IzbranKart_ai<>0 then begin
    FKart_ai := IzbranKart_ai;
    if IzbranGost_id<>0 then
      dmPrijave.tblPrijaveGOST_ID.Value:=IzbranGost_id;
    podatki1.Text:=IzbraniNazivGosta;
    dmGosti.RazbijPiimekImeGosta(IzbraniNazivGosta, Priimek,Ime);
    Edit1.text:=Priimek;
    Edit2.text:=Ime;

    dmPrijave.tblPrijaveSKUPINA_ID.Asinteger:=dmKartPrij.sqlPripravaKPPLACNIK_ID.AsInteger;
    if SobaObstaja(Globals.TekociObrat,0,izbranasoba,tip,status,nadstropje,Lega) then begin
      Tip_prostor_id.text:=inttostr(tip);
      Tipprostora.text:=NazivTipaSobe(tip);
    end;
    PROSTOR_ID.text:=inttostr(izbranasoba);
    dmPrijave.tblPrijaveDAT_ODH.AsDateTime:=dmKartPrij.sqlPripravaKPDAT_ODH.AsDateTime;
    TekociOdhod  := dmPrijave.tblPrijaveDAT_ODH.value;
  end
  else begin
    IzbraniNazivGosta := '';
  end;

  if izbranasoba=-9 then
    REZERVACIJA_ID.SetFocus
  else begin
    if Priimek__Ime_prm then begin
//      ActiveControl := Edit1;
      Edit1.SetFocus;
      Edit1.SelectAll;
    end
    else begin
      Podatki1.SetFocus;
      Podatki1.SelectAll;
    end;

    if HIT_GOST_prm then begin
      podatki1.Text := '';
      FTestiraj := True;
      pnlImeExit(Self);
    end;
  end;

  PrikaziStDni;
//!!!  FTestiraj := true;
end;

procedure TdlgPrijave.FormActivate(Sender: TObject);
begin
  FTestiraj := True;
  dlggosti.OhraniGosta_id := 0;
end;

procedure TdlgPrijave.PomocEditaGosta;
var
  OK : boolean;
begin
  dlgGosti.IzPrijave := true;
  OK := dlgGosti.spreminjanje;
  if OK OR HIT_GOST_prm then
    with dmGosti do begin
      dmPrijave.tblPrijaveGOST_ID.Value:=tblGostiGost_id.Value;
      podatki1.text:=tblGostiNaziv.asstring;
      Edit1.Text:=tblGostiPriimek.AsString;
      Edit2.Text:=tblGostiIme.AsString;
      if Recepcija_prm='HIT' then begin
        Podatki2.text:=tblGostiNas_ulica.asstring+' - '+tblGostiNas_posta.asstring+' '+tblGostiNas_kraj.asstring;;
        Podatki3.text:=tblGostiTIP_OS_DOK.AsString+' '+tblGostiID_OS_DOK.AsString;
        Podatki4.text:=tblGostiDat_rojstva.asstring+' '+tblGostiKraj_rojstva.asstring;
      end
      else begin
        Podatki2.text:=tblGostiNas_ulica.asstring;
        Podatki3.text:=tblGostiNas_posta.asstring+' '+tblGostiNas_kraj.asstring;
        Podatki4.text:=tblGostiDat_rojstva.asstring+' '+tblGostiKraj_rojstva.asstring;
      end;
      Podatki5.text:=tblGostiOpomba.asstring;

      Podatki6.ItemIndex := IndexOfSpol(tblGostiSPOL.asstring);
      Podatki7.text:=FormatDateTime('dd.mm.yyyy',Int(tblGostiDat_rojstva.AsDateTime));
      DatRojen := tblGostiDat_rojstva.AsDateTime;
      Edit3.text:=dmGosti.StarostOsebe(tblGostiDat_rojstva.AsDateTime);
      Podatki8.text:=IntToStr(tblGostiDrzava_Id.asInteger);
      Podatki9.text:=Naziv_Drzave(tblGostiDrzava_Id.asInteger);
      if Podatki9.text='' then
        Podatki8.text := Podatki9.text;
      Podatki10.ItemIndex := IndexOfObjectText(tblGostiTIP_OS_DOK.AsString);
      Podatki11.text:=Trim(tblGostiID_OS_DOK.AsString);
      if Recepcija_prm='HIT' then
        PodatkiDokumentaIzIR;
      PodatkiEnabled(false);

      DrzavaId:=tblGostiDrzava_Id.asInteger;
      JezikSKId:=tblGostiJEZIK_SK.AsInteger;
      Tekocispol:=tblGostiSPOL.asstring;
      gost:=Podatki1.text;
      PrikazCRM(dmPrijave.tblPrijaveGost_id.Value);
    end;
    {else
      gost:='---';}

  if Priimek__Ime_prm then begin
    Edit2.SetFocus;
    Edit2.SelectAll;
  end
  else begin
    Podatki1.SetFocus;
    Podatki1.SelectAll;
  end;
end;

procedure TdlgPrijave.PopravljanjePodatkovGostaHIT;
begin
{$IFDEF HIT_GOST}
  if Priimek__Ime_prm then
    Podatki1.text := Trim(Trim(Edit1.Text) + ' ' + Trim(Edit2.Text));

  if not(gost_id.text='0') then begin
    dmGosti.aktivengost:=StrToFloat(Gost_id.text);

    if HIT_GOST_OK(dmGosti.aktivengost, dmGosti.tblgostiSTALNOST.AsString,dmGosti.tblgostiOSEBA_ID_STAT.AsInteger) then begin
      dmGosti.tblgosti.Close;
      dmGosti.tblgosti.Open;
      Edit2.SetFocus;
      Edit2.SelectAll;
      with dmGosti do begin
        dmPrijave.tblPrijaveGOST_ID.Value:=tblGostiGost_id.Value;
        podatki1.text:=tblGostiNaziv.asstring;
        Edit1.Text:=tblGostiPriimek.AsString;
        Edit2.Text:=tblGostiIme.AsString;
        if Recepcija_prm='HIT' then begin
          Podatki2.text:=tblGostiNas_ulica.asstring+' - '+tblGostiNas_posta.asstring+' '+tblGostiNas_kraj.asstring;;
          Podatki3.text:=tblGostiTIP_OS_DOK.AsString+' '+tblGostiID_OS_DOK.AsString;
          Podatki4.text:=tblGostiDat_rojstva.asstring+' '+tblGostiKraj_rojstva.asstring;
        end
        else begin
          Podatki2.text:=tblGostiNas_ulica.asstring;
          Podatki3.text:=tblGostiNas_posta.asstring+' '+tblGostiNas_kraj.asstring;
          Podatki4.text:=tblGostiDat_rojstva.asstring+' '+tblGostiKraj_rojstva.asstring;
        end;
        Podatki5.text:=tblGostiOpomba.asstring;

        Podatki6.ItemIndex := IndexOfSpol(tblGostiSPOL.asstring);
        Podatki7.text:=FormatDateTime('dd.mm.yyyy',Int(tblGostiDat_rojstva.AsDateTime));
        DatRojen := tblGostiDat_rojstva.AsDateTime;
        Edit3.text:=dmGosti.StarostOsebe(tblGostiDat_rojstva.AsDateTime);
        Podatki8.text:=IntToStr(tblGostiDrzava_Id.asInteger);
        Podatki9.text:=Naziv_Drzave(tblGostiDrzava_Id.asInteger);
        if Podatki9.text='' then
          Podatki8.text := Podatki9.text;
        Podatki10.ItemIndex := IndexOfObjectText(tblGostiTIP_OS_DOK.AsString);
        Podatki11.text:=Trim(tblGostiID_OS_DOK.AsString);
        if Recepcija_prm='HIT' then
          PodatkiDokumentaIzIR;
        PodatkiEnabled(false);

        DrzavaId:=tblGostiDrzava_Id.asInteger;
        JezikSKId:=tblGostiJEZIK_SK.AsInteger;
        Tekocispol:=tblGostiSPOL.asstring;
        gost:=Podatki1.text;
        PrikazCRM(dmPrijave.tblPrijaveGost_id.Value);
      end;
    end;

    if Priimek__Ime_prm then begin
      Edit2.SetFocus;
      Edit2.SelectAll;
    end
    else begin
      Podatki1.SetFocus;
      Podatki1.SelectAll;
    end;

    if AliJeGostPrijavljen then gost:='---'
    else begin
      gost:=Podatki1.text;
      REZERVACIJA_ID.SetFocus;
    end;
  end;
{$ENDIF}
end;

procedure TdlgPrijave.PopravljanjePodatkovGosta;
var Naziv,Priimek,Ime,naslov,kraj,rojen,opomba,spol_g,Dokum,TipDok,IdDok:string;
    st_gosta : double;
    drzava,JS:integer;
    DatRoj:TDateTime;
begin
  if Priimek__Ime_prm then
    Podatki1.text := Trim(Trim(Edit1.Text) + ' ' + Trim(Edit2.Text));

  if not(gost_id.text='0') then begin
    dmGosti.aktivengost:=StrToFloat(Gost_id.text);
    dmGosti.tblgosti.Close;
    dmGosti.tblgosti.Open;
    PomocEditaGosta;
    if AliJeGostPrijavljen then gost:='---'
    else begin
      gost:=Podatki1.text;
      REZERVACIJA_ID.SetFocus;
    end;
  end

  else begin
    Podatki1.text := dmGosti.PocistiTekst(Podatki1.text);

    naziv:=podatki1.text;
    if dmGosti.PrikaziGosta(Naziv,Priimek,Ime,st_gosta,drzava,JS,naslov,kraj,rojen,opomba,spol_g,Dokum,TipDok,IdDok,DatRoj) then begin
      dmGosti.aktivengost:=st_gosta;
      dmGosti.tblgosti.Close;
      dmGosti.tblgosti.Open;
      PomocEditaGosta;
      if AliJeGostPrijavljen then gost:='---'
      else begin
        gost:=Podatki1.text;
        REZERVACIJA_ID.SetFocus;
      end;
    end

    else begin
      PomocInsertaGosta;
      if gost='---' then exit;
      if AliJeGostPrijavljen then gost:='---'
      else begin
        gost:=Podatki1.text;
        REZERVACIJA_ID.SetFocus;
      end;
    end;
  end;
end;

procedure TdlgPrijave.PomocInsertaGosta;
begin
  dlgGosti.PriimekInImeGosta:=Trim(podatki1.text);
  dlgGosti.PriimekGosta:=Trim(Edit1.text);
  dlgGosti.ImeGosta:=Trim(Edit2.text);

  if (Trim(dlgGosti.PriimekInImeGosta)='') {OR (Trim(podatki4.text)='')} then begin
    DatRojen := 0;
    if (Recepcija_prm='HIT') OR (Recepcija_prm='BLED_GHT') then begin
      DrzavaId := 0;
      JezikSKId:=0;
    end;
  end;
    {DatRojen := Date;}

  if HIT_GOST_prm then begin
{$IFDEF HIT_GOST}
    if HIT_GOST_OK(0, StatGost_rez,StatOdobril_rez) then begin
      dmGosti.tblgosti.Close;
      dmGosti.tblgosti.Open;
      with dmGosti do begin
        dmPrijave.tblPrijaveGOST_ID.Value:=tblGostiGost_id.Value;
        podatki1.text:=tblGostiNaziv.asstring;
        Edit1.Text:=tblGostiPriimek.AsString;
        Edit2.Text:=tblGostiIme.AsString;
        if Recepcija_prm='HIT' then begin
          Podatki2.text:=tblGostiNas_ulica.asstring+' - '+tblGostiNas_posta.asstring+' '+tblGostiNas_kraj.asstring;;
          Podatki3.text:=tblGostiTIP_OS_DOK.AsString+' '+tblGostiID_OS_DOK.AsString;
          Podatki4.text:=tblGostiDat_rojstva.asstring+' '+tblGostiKraj_rojstva.asstring;
        end
        else begin
          Podatki2.text:=tblGostiNas_ulica.asstring;
          Podatki3.text:=tblGostiNas_posta.asstring+' '+tblGostiNas_kraj.asstring;
          Podatki4.text:=tblGostiDat_rojstva.asstring+' '+tblGostiKraj_rojstva.asstring;
        end;
        Podatki5.text:=tblGostiOpomba.asstring;

        Podatki6.ItemIndex := IndexOfSpol(tblGostiSPOL.asstring);
        Podatki7.text:=FormatDateTime('dd.mm.yyyy',Int(tblGostiDat_rojstva.AsDateTime));
        DatRojen := tblGostiDat_rojstva.AsDateTime;
        Edit3.text:=dmGosti.StarostOsebe(tblGostiDat_rojstva.AsDateTime);
        Podatki8.text:=IntToStr(tblGostiDrzava_Id.asInteger);
        Podatki9.text:=Naziv_Drzave(tblGostiDrzava_Id.asInteger);
        if Podatki9.text='' then
          Podatki8.text := Podatki9.text;
        Podatki10.ItemIndex := IndexOfObjectText(tblGostiTIP_OS_DOK.AsString);
        Podatki11.text:=Trim(tblGostiID_OS_DOK.AsString);
        if Recepcija_prm='HIT' then
          PodatkiDokumentaIzIR;
        PodatkiEnabled(false);

        DrzavaId:=tblGostiDrzava_Id.asInteger;
        JezikSKId:=tblGostiJEZIK_SK.AsInteger;
        Tekocispol:=tblGostiSPOL.asstring;
        gost:=Podatki1.text;
        PrikazCRM(dmPrijave.tblPrijaveGost_id.Value);

        if AliJeGostPrijavljen then gost:='---'
        else begin
          gost:=Podatki1.text;
          REZERVACIJA_ID.SetFocus;
        end;
      end;

      {if Priimek__Ime_prm then begin
        ActiveControl := Edit1;
        Edit1.SelectAll;
      end
      else begin
        ActiveControl:=Podatki1;
        Podatki1.SelectAll;
      end;}

    end
    else begin
      gost:='---';

      if Priimek__Ime_prm then begin
        Edit1.SetFocus;
        Edit1.SelectAll;
      end
      else begin
        Podatki1.SetFocus;
        Podatki1.SelectAll;
      end;
      IdiVen := true;
      Close;
    end;
{$ENDIF}
  end

  else begin
    dlgGosti.IzPrijave := true;
    if dlgGosti.dodajanje then begin
      with dmGosti do begin
        dmPrijave.tblPrijaveGOST_ID.Value:=tblGostiGost_id.Value;
        podatki1.text:=tblGostiNaziv.asstring;
        Edit1.Text:=tblGostiPriimek.AsString;
        Edit2.Text:=tblGostiIme.AsString;
        if Recepcija_prm='HIT' then begin
          Podatki2.text:=tblGostiNas_ulica.asstring+' - '+tblGostiNas_posta.asstring+' '+tblGostiNas_kraj.asstring;;
          Podatki3.text:=tblGostiTIP_OS_DOK.AsString+' '+tblGostiID_OS_DOK.AsString;
          Podatki4.text:=tblGostiDat_rojstva.asstring+' '+tblGostiKraj_rojstva.asstring;
        end
        else begin
          Podatki2.text:=tblGostiNas_ulica.asstring;
          Podatki3.text:=tblGostiNas_posta.asstring+' '+tblGostiNas_kraj.asstring;
          Podatki4.text:=tblGostiDat_rojstva.asstring+' '+tblGostiKraj_rojstva.asstring;
        end;
        Podatki5.text:=tblGostiOpomba.asstring;

        Podatki6.ItemIndex := IndexOfSpol(tblGostiSPOL.asstring);
        Podatki7.text:=FormatDateTime('dd.mm.yyyy',Int(tblGostiDat_rojstva.AsDateTime));
        DatRojen := tblGostiDat_rojstva.AsDateTime;
        Edit3.text:=dmGosti.StarostOsebe(tblGostiDat_rojstva.AsDateTime);
        Podatki8.text:=IntToStr(tblGostiDrzava_Id.asInteger);
        Podatki9.text:=Naziv_Drzave(tblGostiDrzava_Id.asInteger);
        if Podatki9.text='' then
          Podatki8.text := Podatki9.text;
        Podatki10.ItemIndex := IndexOfObjectText(tblGostiTIP_OS_DOK.AsString);
        Podatki11.text:=Trim(tblGostiID_OS_DOK.AsString);
        if Recepcija_prm='HIT' then
          PodatkiDokumentaIzIR;
        PodatkiEnabled(false);

        DrzavaId:=tblGostiDrzava_Id.asInteger;
        JezikSKId:=tblGostiJEZIK_SK.AsInteger;
        Tekocispol:=tblGostiSPOL.asstring;
        gost:=Podatki1.text;
        PrikazCRM(dmPrijave.tblPrijaveGost_id.Value);

        if AliJeGostPrijavljen then gost:='---'
        else begin
          gost:=Podatki1.text;
          REZERVACIJA_ID.SetFocus;
        end;
      end
    end
    else begin
      gost:='---';

      if Priimek__Ime_prm then begin
        Edit1.SetFocus;
        Edit1.SelectAll;
      end
      else begin
        Podatki1.SetFocus;
        Podatki1.SelectAll;
      end;
    end;
  end;
end;

procedure TdlgPrijave.PrikazVsebineGosta;
var Obrat_save,Obrat:integer;
    st_gosta : double;
    CurrPrij,Val_save,Prij_save : LongInt;
begin
  if dmPrijave.tblPrijaveGost_id.Value=0 then Exit;
  try
    if DlgDodatneStoritve = nil then begin
       DlgDodatneStoritve:=TDlgDodatneStoritve.create(self);
       Prevedi_formo(11, DlgDodatneStoritve);
    end;

    Obrat_save := Globals.TekociObrat;
    if Recepcija_prm='HIT' then
      Obrat := Globals.TekociObrat
    else
      Obrat := 0;
    st_gosta := dmPrijave.tblPrijaveGost_id.Value;

    Val_save  := TekocaValuta;
    Prij_save := TekocaPrijava;

    if ListaPrijavGosta(Obrat,st_gosta,CurrPrij,Globals.TekociObrat) then begin
      TekocaPrijava := CurrPrij;
      TekocaValuta:=VodilnaValuta_prm;
      DlgDodatneStoritve.IzpisDodatnih:=False;
      DlgDodatneStoritve.Showmodal;
    end;

    TekocaValuta := Val_save;
    TekocaPrijava := Prij_save;
    Globals.TekociObrat := Obrat_save;
  finally
    DlgDodatneStoritve.Free;
    DlgDodatneStoritve:=Nil;
  end;
end;

procedure TdlgPrijave.podatki1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var Naziv,Priimek,Ime,naslov,kraj,rojen,opomba:string;
    st_gosta : double;
    drz_id,JS:integer;
    spo,Dokum,TipDok,IdDok,tel,mail:string;
    ok:boolean;
    DatRoj:TDateTime;
begin
  case key of
    VK_F2 : if not HIT_GOST_prm then begin
              Key:=0;
              if ListaVsehGostov(st_gosta,Naziv,naslov,kraj,rojen,opomba,drz_id,spo) then
             // if PodatkiGosta(st_gosta,Naziv,Priimek,Ime,naslov,kraj,rojen,opomba,drz_id,spo,Dokum) then begin
              if PodatkiGosta2(st_gosta,Naziv,Priimek,Ime,naslov,kraj,rojen,opomba,drz_id,JS,spo,Dokum,TipDok,IdDok,tel,mail,DatRoj) then begin
                dmPrijave.tblPrijaveGOST_ID.Value:=st_gosta;
                podatki1.text:=dmGosti.PocistiTekst(naziv);
                Edit1.Text:=dmGosti.PocistiTekst(Priimek);
                Edit2.Text:=dmGosti.PocistiTekst(Ime);
                if Recepcija_prm='HIT' then begin
                  Podatki2.text:=Naslov + ' - ' +Kraj;
                  Podatki3.text:=Dokum;
                  Podatki4.text:=Rojen;
                end
                else begin
                  Podatki2.text:=Naslov;
                  Podatki3.text:=Kraj;
                  Podatki4.text:=Rojen;
                end;
                Podatki5.text:=opomba;

                Podatki6.ItemIndex := IndexOfSpol(spo);
                Podatki7.text:=FormatDateTime('dd.mm.yyyy',Int(DatRoj));
//                DatRojen := DatRoj;
                Edit3.text:=dmGosti.StarostOsebe(DatRoj);
                Podatki8.text:=IntToStr(drz_id);
                Podatki9.text:=Naziv_Drzave(drz_id);
                if Podatki9.text='' then
                  Podatki8.text := Podatki9.text;
                Podatki10.ItemIndex := IndexOfObjectText(TipDok);
                Podatki11.text:=Trim(IdDok);
                PodatkiEnabled(false);

                DrzavaId:=drz_id;
                JezikSKId:=JS;
                TekociSpol:=spo;
                TipDokumenta := TipDok;
                IdDokumenta := IdDok;
                NasUlica := naslov;
                NasKraj := kraj;
                Gsm := tel;
                email := mail;
                PrikazCRM(dmPrijave.tblPrijaveGost_id.Value);
                if AliJeGostPrijavljen then gost:='---'
                else begin
                  gost:=Podatki1.text;
                  REZERVACIJA_ID.SetFocus;
                  KontrolirajGostovePodateInRezervacije;

                  if (Recepcija_prm<>'HIT') AND (dmprijave.tblPrijaveGOST_ID.AsFloat<>0) AND (not PodatkiGosta_OK) then begin
                    PodatkiEnabled(true);
                    PodatkiG_OK;
                  end;

// 23.05.2017 >>
                 { if (Recepcija_prm<>'HIT') AND (dmprijave.tblPrijaveGOST_ID.AsFloat<>0) AND ObvezenRojen_prm AND (Trim(rojen)='') then
                    PopravljanjePodatkovGosta;  }
// 23.05.2017 <<
                end;
              end;
              Podatki1.selectall;
            end;
    VK_F4 : begin
              PopravljanjePodatkovGosta;

            end;
    VK_F6 : begin
              PopravljanjePodatkovGostaHIT;

            end;
    VK_F5 : begin
              PrikazVsebineGosta;

            end;
    VK_F7 : begin
              lblF7Click(self);

            end;
    VK_F3 : begin
              SpeedButton1Click(self);
            end;
  end;
end;

procedure TdlgPrijave.KontrolirajGostovePodateInRezervacije;
var
  R_Nas_ulica,R_Nas_posta,R_Nas_kraj,R_TEL,R_TEL_GSM,R_FAX,R_EMAIL,R_Sporocila,R_Sporocila_prek : string;
  G_Nas_ulica,G_Nas_posta,G_Nas_kraj,G_TEL,G_TEL_GSM,G_FAX,G_EMAIL,G_Sporocila,G_Sporocila_prek : string;
begin
  if (Recepcija_prm='KRKA_ZDR') AND
     (dmprijave.tblPrijaveGOST_ID.AsFloat<>0) AND
     (dmprijave.tblPrijaveREZERVACIJA_ID.AsInteger<>0) then begin

    dmSQL.Query('select REZERVACIJA.PARTNER_ID, REZERVACIJA.NAS_ULICA, REZERVACIJA.POSTA_ID, REZERVACIJA.NAS_POSTA, '+
                       'REZERVACIJA.TEL, REZERVACIJA.TEL_GSM, REZERVACIJA.FAX, REZERVACIJA.EMAIL, '+
                       'REZERVACIJA.SPOROCILA, REZERVACIJA.SPOROCILA_PREK, REZERV_DOLOCILA.KORISTI_OSEB, REZERV_DOLOCILA.GOST_ID '+
                 ' from REZERVACIJA left outer join REZERV_DOLOCILA on REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID '+
                                                                 ' and REZERV_DOLOCILA.DOLOCILO_ID='+IntToStr(dmprijave.tblPrijavePOSTAVKA_ID.AsInteger) +
                ' where REZERVACIJA.REZERVACIJA_ID='+IntToStr(dmprijave.tblPrijaveREZERVACIJA_ID.AsInteger), 'DBRECEPC');

    if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('KORISTI_OSEB').AsInteger=0) then begin

      R_Nas_ulica  := dmSQL.SQL.FieldByName('NAS_ULICA').AsString;
      R_Nas_posta  := dmSQL.SQL.FieldByName('POSTA_ID').AsString;
      R_Nas_kraj   := dmSQL.SQL.FieldByName('NAS_POSTA').AsString;
      R_TEL        := dmSQL.SQL.FieldByName('TEL').AsString;
      R_TEL_GSM    := dmSQL.SQL.FieldByName('TEL_GSM').AsString;
      R_FAX        := dmSQL.SQL.FieldByName('FAX').AsString;
      R_EMAIL      := dmGosti.Check_Filter_EmailGosta_prm(dmSQL.SQL.FieldByName('EMAIL').AsString);
      R_Sporocila  := dmSQL.SQL.FieldByName('SPOROCILA').AsString;
      R_Sporocila_prek  := dmSQL.SQL.FieldByName('SPOROCILA_PREK').AsString;


      dmSQL.Query('select NAS_ULICA, NAS_POSTA POSTA_ID, NAS_KRAJ NAS_POSTA, TEL, TEL_GSM, FAX, EMAIL, SPOROCILA, SPOROCILA_PREK, ZZZSSTEV '+
                   ' from GOST where GOST_ID='+FloatToStr(dmprijave.tblPrijaveGOST_ID.AsFloat), 'DBRECEPC');


      if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('ZZZSSTEV').AsString = '') then begin

        G_Nas_ulica  := dmSQL.SQL.FieldByName('NAS_ULICA').AsString;
        G_Nas_posta  := dmSQL.SQL.FieldByName('POSTA_ID').AsString;
        G_Nas_kraj   := dmSQL.SQL.FieldByName('NAS_POSTA').AsString;
        G_TEL        := dmSQL.SQL.FieldByName('TEL').AsString;
        G_TEL_GSM    := dmSQL.SQL.FieldByName('TEL_GSM').AsString;
        G_FAX        := dmSQL.SQL.FieldByName('FAX').AsString;
        G_EMAIL      := dmSQL.SQL.FieldByName('EMAIL').AsString;
        G_Sporocila  := dmSQL.SQL.FieldByName('SPOROCILA').AsString;
        G_Sporocila_prek  := dmSQL.SQL.FieldByName('SPOROCILA_PREK').AsString;


        if (R_Nas_ulica <> G_Nas_ulica) OR
           (R_Nas_posta <> G_Nas_posta) OR
           (R_Nas_kraj  <> G_Nas_kraj) OR
           (R_TEL       <> G_TEL) OR
           (R_TEL_GSM   <> G_TEL_GSM) OR
           (R_FAX       <> G_FAX) OR
           (R_EMAIL     <> G_EMAIL) OR
           (R_Sporocila <> G_Sporocila) OR
           (R_Sporocila_prek <> G_Sporocila_prek) then begin

          if MessageDlg('Podatki rezervacije se razlikujejo s podatki gostove kartoteke. '+#13#10+#13#10+
                        'Potrdi prepis podatkov z rezervacije?',mtConfirmation,[mbYes,mbNo],0)=mrYes then begin

            dmGosti.aktivengost:=dmprijave.tblPrijaveGOST_ID.AsFloat;
            dmGosti.tblgosti.Close;
            dmGosti.tblgosti.Open;
            dmGosti.tblgosti.Edit;
            if (R_Nas_ulica <> G_Nas_ulica) then
              dmGosti.tblgostiNAS_ULICA.AsString := R_Nas_ulica;
            if (R_Nas_posta <> G_Nas_posta) then
              dmGosti.tblgostiNAS_POSTA.AsString := R_Nas_posta;
            if (R_Nas_kraj  <> G_Nas_kraj) then
              dmGosti.tblgostiNAS_KRAJ.AsString := R_Nas_kraj;
            if (R_TEL       <> G_TEL) then
              dmGosti.tblgostiTEL.AsString := R_TEL;
            if (R_TEL_GSM   <> G_TEL_GSM) then
              dmGosti.tblgostiTEL_GSM.AsString := R_TEL_GSM;
            if (R_FAX       <> G_FAX) then
              dmGosti.tblgostiFAX.AsString := R_FAX;
            if (R_EMAIL     <> G_EMAIL) then
              dmGosti.tblgostiEMAIL.AsString := dmGosti.Check_Filter_EmailGosta_prm(R_EMAIL);
            if (R_Sporocila <> G_Sporocila) then
              dmGosti.tblgostiSPOROCILA.AsString := R_Sporocila;
            if (R_Sporocila_prek <> G_Sporocila_prek) then
              dmGosti.tblgostiSPOROCILA_PREK.AsString := R_Sporocila_prek;

            PomocEditaGosta;
            if AliJeGostPrijavljen then gost:='---'
            else begin
              gost:=Podatki1.text;
              REZERVACIJA_ID.SetFocus;
            end;
          end;



        end;
      end;

    end;
  end;
end;

procedure TdlgPrijave.KontrolirajGostovePodateInRoomingLista;
var
  R_Nas_ulica,R_Nas_posta,R_Nas_kraj,R_TEL,R_TEL_GSM,R_FAX,R_EMAIL,R_Sporocila,R_Sporocila_prek : string;
  G_Nas_ulica,G_Nas_posta,G_Nas_kraj,G_TEL,G_TEL_GSM,G_FAX,G_EMAIL,G_Sporocila,G_Sporocila_prek : string;
begin
  if (isPrijavaIzRoomingListe) AND
     (dmprijave.tblPrijaveGOST_ID.AsFloat<>0)  then
  begin

    dmSQL.Query('select REZERVACIJA.PARTNER_ID, REZERVACIJA.NAS_ULICA, REZERVACIJA.POSTA_ID, REZERVACIJA.NAS_POSTA, '+
                       'REZERVACIJA.TEL, REZERVACIJA.TEL_GSM, REZERVACIJA.FAX, REZERVACIJA.EMAIL, '+
                       'REZERVACIJA.SPOROCILA, REZERVACIJA.SPOROCILA_PREK, REZERV_DOLOCILA.KORISTI_OSEB, REZERV_DOLOCILA.GOST_ID '+
                 ' from REZERVACIJA left outer join REZERV_DOLOCILA on REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID '+
                                                                 ' and REZERV_DOLOCILA.DOLOCILO_ID='+IntToStr(dmprijave.tblPrijavePOSTAVKA_ID.AsInteger) +
                ' where REZERVACIJA.REZERVACIJA_ID='+IntToStr(dmprijave.tblPrijaveREZERVACIJA_ID.AsInteger), 'DBRECEPC');

    if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('KORISTI_OSEB').AsInteger=0) then begin

      R_Nas_ulica  := dmSQL.SQL.FieldByName('NAS_ULICA').AsString;
      R_Nas_posta  := dmSQL.SQL.FieldByName('POSTA_ID').AsString;
      R_Nas_kraj   := dmSQL.SQL.FieldByName('NAS_POSTA').AsString;
      R_TEL        := dmSQL.SQL.FieldByName('TEL').AsString;
      R_TEL_GSM    := dmSQL.SQL.FieldByName('TEL_GSM').AsString;
      R_FAX        := dmSQL.SQL.FieldByName('FAX').AsString;
      R_EMAIL      := dmGosti.Check_Filter_EmailGosta_prm(dmSQL.SQL.FieldByName('EMAIL').AsString);
      R_Sporocila  := dmSQL.SQL.FieldByName('SPOROCILA').AsString;
      R_Sporocila_prek  := dmSQL.SQL.FieldByName('SPOROCILA_PREK').AsString;


      dmSQL.Query('select NAS_ULICA, NAS_POSTA POSTA_ID, NAS_KRAJ NAS_POSTA, TEL, TEL_GSM, FAX, EMAIL, SPOROCILA, SPOROCILA_PREK, ZZZSSTEV '+
                   ' from GOST where GOST_ID='+FloatToStr(dmprijave.tblPrijaveGOST_ID.AsFloat), 'DBRECEPC');


      if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('ZZZSSTEV').AsString = '') then begin

        G_Nas_ulica  := dmSQL.SQL.FieldByName('NAS_ULICA').AsString;
        G_Nas_posta  := dmSQL.SQL.FieldByName('POSTA_ID').AsString;
        G_Nas_kraj   := dmSQL.SQL.FieldByName('NAS_POSTA').AsString;
        G_TEL        := dmSQL.SQL.FieldByName('TEL').AsString;
        G_TEL_GSM    := dmSQL.SQL.FieldByName('TEL_GSM').AsString;
        G_FAX        := dmSQL.SQL.FieldByName('FAX').AsString;
        G_EMAIL      := dmSQL.SQL.FieldByName('EMAIL').AsString;
        G_Sporocila  := dmSQL.SQL.FieldByName('SPOROCILA').AsString;
        G_Sporocila_prek  := dmSQL.SQL.FieldByName('SPOROCILA_PREK').AsString;


        if (R_Nas_ulica <> G_Nas_ulica) OR
           (R_Nas_posta <> G_Nas_posta) OR
           (R_Nas_kraj  <> G_Nas_kraj) OR
           (R_TEL       <> G_TEL) OR
           (R_TEL_GSM   <> G_TEL_GSM) OR
           (R_FAX       <> G_FAX) OR
           (R_EMAIL     <> G_EMAIL) OR
           (R_Sporocila <> G_Sporocila) OR
           (R_Sporocila_prek <> G_Sporocila_prek) then begin

          if MessageDlg('Podatki rezervacije se razlikujejo s podatki gostove kartoteke. '+#13#10+#13#10+
                        'Potrdi prepis podatkov z rezervacije?',mtConfirmation,[mbYes,mbNo],0)=mrYes then begin

            dmGosti.aktivengost:=dmprijave.tblPrijaveGOST_ID.AsFloat;
            dmGosti.tblgosti.Close;
            dmGosti.tblgosti.Open;
            dmGosti.tblgosti.Edit;
            if (R_Nas_ulica <> G_Nas_ulica) then
              dmGosti.tblgostiNAS_ULICA.AsString := R_Nas_ulica;
            if (R_Nas_posta <> G_Nas_posta) then
              dmGosti.tblgostiNAS_POSTA.AsString := R_Nas_posta;
            if (R_Nas_kraj  <> G_Nas_kraj) then
              dmGosti.tblgostiNAS_KRAJ.AsString := R_Nas_kraj;
            if (R_TEL       <> G_TEL) then
              dmGosti.tblgostiTEL.AsString := R_TEL;
            if (R_TEL_GSM   <> G_TEL_GSM) then
              dmGosti.tblgostiTEL_GSM.AsString := R_TEL_GSM;
            if (R_FAX       <> G_FAX) then
              dmGosti.tblgostiFAX.AsString := R_FAX;
            if (R_EMAIL     <> G_EMAIL) then
              dmGosti.tblgostiEMAIL.AsString := dmGosti.Check_Filter_EmailGosta_prm(R_EMAIL);
            if (R_Sporocila <> G_Sporocila) then
              dmGosti.tblgostiSPOROCILA.AsString := R_Sporocila;
            if (R_Sporocila_prek <> G_Sporocila_prek) then
              dmGosti.tblgostiSPOROCILA_PREK.AsString := R_Sporocila_prek;

            PomocEditaGosta;
            if AliJeGostPrijavljen then gost:='---'
            else begin
              gost:=Podatki1.text;
              REZERVACIJA_ID.SetFocus;
            end;
          end;



        end;
      end;

    end;
  end;
end;


procedure TdlgPrijave.pnlImeEnter(Sender: TObject);
var Nivo : string;
    Stanje : double;
begin
  lblF4.Visible := true;
  lblF5.Visible := dmPrijave.tblPrijaveGost_id.Value<>0;
  btn_ScanLista.enabled:=True;
  TimerScan.Enabled := btn_ScanLista.enabled;


//  lblF7.Visible := SAVA_Tocka_prm AND (dmPrijave.tblPrijaveGost_id.Value<>0) AND JeCRM_Gost(dmPrijave.tblPrijaveGost_id.Value, Nivo, Stanje);
                   //(Recepcija_prm='HIT') AND (dmPrijave.tblPrijaveGost_id.Value<>0);

  Ftestiraj := True;
  SpeedButton1.enabled:=True;
  {if not(gost='---') then gost:=Podatki1.text;}
  if (gost='---') OR (IzbraniNazivGosta<>'') then begin
    gost:='---';
    {IzbraniNazivGosta := '';}
  end
  else
    gost:=Podatki1.text;
end;

procedure TdlgPrijave.ObdelajPopust;
var Soba,err,Vrednost:integer;
    Tip,status,nadstropje:integer;
    Lega : string;
begin
  Val(Prostor_id.text,Soba,err);
  if err=0 then begin
    if not SobaObstaja(Globals.TekociObrat,0,Soba,Tip,status,nadstropje,Lega) then begin
      Soba := 0; Tip := 0;
    end;
  end
  else begin
    Soba := 0; Tip := 0;
  end;

  {PostaviOtroskiPopust(true);}
  Kontrola_DodLezezisce_PostaviPopust(Tip,Soba);

  Val(Storitev_id.text,Vrednost,err);
  if err=0 then
    PostaviDajatve(true, Vrednost,Storitev_ai);
end;

procedure TdlgPrijave.pnlImeExit(Sender: TObject);
var st_gosta : double;
    drzava,JS:LongInt;
    Naziv,Priimek,Ime,naslov,kraj,rojen,opomba,spol_g,Dokum,TipDok,IdDok:string;
    jezik,valuta:integer;
    DatRoj:TDateTime;

  procedure PreveriGostaIzPredpriprave;
  var
    Soba,Tip,status,nadstropje:integer;
    Lega : string;
    st_gosta : double;
    Skupina_id,Prostorid, RezId,DolId : LongInt;
    Datpri,Datodh : TDateTime;
    Naziv : string;
  begin
    dmsql.query('select KART_AI,PROSTOR_ID,DAT_PRI,DAT_ODH,PLACNIK_ID,REZERVACIJA_ID,DOLOCILO_ID from KARTPRIJ '+
                'where IMEGOSTA like ''%'+DvaApostrofa(Podatki1.text)+'%'''+
                 ' and OBRAT_ID = '+IntToStr(Globals.TekociObrat)+
                 ' and TIP_KART=''P''','DBRECEPC');
    if (not dmsql.Prazno) then begin
      FKart_ai  := dmsql.sql.fieldbyname('KART_AI').AsInteger;
      RezId     := dmsql.sql.fieldbyname('REZERVACIJA_ID').AsInteger;
      DolId     := dmsql.sql.fieldbyname('DOLOCILO_ID').AsInteger;
      Skupina_id:= dmsql.sql.fieldbyname('PLACNIK_ID').AsInteger;
      Datpri    := dmsql.sql.fieldbyname('DAT_PRI').AsDateTime;
      Datodh    := dmsql.sql.fieldbyname('DAT_ODH').AsDateTime;
      Prostorid := dmsql.sql.fieldbyname('PROSTOR_ID').AsInteger;
    end

    else if dmPrijave.tblPrijaveGost_id.Value <> 0 then begin
      dmsql.query('select KART_AI,PROSTOR_ID,DAT_PRI,DAT_ODH,PLACNIK_ID,REZERVACIJA_ID,DOLOCILO_ID from KARTPRIJ '+
                  'where PRIJAVA_ID = '+FloatToStr(dmPrijave.tblPrijaveGost_id.Value)+
                   ' and OBRAT_ID = '+IntToStr(Globals.TekociObrat)+
                   ' and TIP_KART=''P''','DBRECEPC');
      if (not dmsql.Prazno) then begin
        FKart_ai  := dmsql.sql.fieldbyname('KART_AI').AsInteger;
        RezId     := dmsql.sql.fieldbyname('REZERVACIJA_ID').AsInteger;
        DolId     := dmsql.sql.fieldbyname('DOLOCILO_ID').AsInteger;
        Skupina_id:= dmsql.sql.fieldbyname('PLACNIK_ID').AsInteger;
        Datpri    := dmsql.sql.fieldbyname('DAT_PRI').AsDateTime;
        Datodh    := dmsql.sql.fieldbyname('DAT_ODH').AsDateTime;
        Prostorid := dmsql.sql.fieldbyname('PROSTOR_ID').AsInteger;
      end;
    end;

    if (FKart_ai = 0) AND (dmPrijave.tblPrijaveREZERVACIJA_ID.asinteger <> 0) then begin
//Igor 20.02.2013 >> ok
      if (Recepcija_prm='LARIX') AND (izbranasoba=-9999) AND (prostor_id.text<>'') then
        izbranasoba := StrToInt(prostor_id.text);

      if izbranasoba>0 then
        dmsql.query('select count(1) as CNT from KARTPRIJ '+
                    'where REZERVACIJA_ID = '+IntToStr(dmPrijave.tblPrijaveREZERVACIJA_ID.asinteger)+
                     ' and DOLOCILO_ID = '+IntToStr(dmPrijave.tblPrijavePOSTAVKA_ID.asinteger)+
                     ' and PROSTOR_ID = '+IntToStr(izbranasoba)+
                     ' and OBRAT_ID = '+IntToStr(Globals.TekociObrat)+
                     ' and TIP_KART=''P''','DBRECEPC')
      else
//Igor 20.02.2013 <<
        dmsql.query('select count(1) as CNT from KARTPRIJ '+
                    'where REZERVACIJA_ID = '+IntToStr(dmPrijave.tblPrijaveREZERVACIJA_ID.asinteger)+
                     ' and DOLOCILO_ID = '+IntToStr(dmPrijave.tblPrijavePOSTAVKA_ID.asinteger)+
                     ' and OBRAT_ID = '+IntToStr(Globals.TekociObrat)+
                     ' and TIP_KART=''P''','DBRECEPC');
      if (not dmsql.Prazno) AND (dmsql.sql.fieldbyname('CNT').AsInteger = 1) then begin
//Igor 20.02.2013 >> ok
        if izbranasoba>0 then
          dmsql.query('select KART_AI,PROSTOR_ID,DAT_PRI,DAT_ODH,PLACNIK_ID,REZERVACIJA_ID,DOLOCILO_ID from KARTPRIJ '+
                      'where REZERVACIJA_ID = '+IntToStr(dmPrijave.tblPrijaveREZERVACIJA_ID.asinteger)+
                       ' and DOLOCILO_ID = '+IntToStr(dmPrijave.tblPrijavePOSTAVKA_ID.asinteger)+
                       ' and PROSTOR_ID = '+IntToStr(izbranasoba)+
                       ' and OBRAT_ID = '+IntToStr(Globals.TekociObrat)+
                       ' and TIP_KART=''P''','DBRECEPC')
        else
//Igor 20.02.2013 <<
          dmsql.query('select KART_AI,PROSTOR_ID,DAT_PRI,DAT_ODH,PLACNIK_ID,REZERVACIJA_ID,DOLOCILO_ID from KARTPRIJ '+
                      'where REZERVACIJA_ID = '+IntToStr(dmPrijave.tblPrijaveREZERVACIJA_ID.asinteger)+
                       ' and DOLOCILO_ID = '+IntToStr(dmPrijave.tblPrijavePOSTAVKA_ID.asinteger)+
                       ' and OBRAT_ID = '+IntToStr(Globals.TekociObrat)+
                       ' and TIP_KART=''P''','DBRECEPC');
        if (not dmsql.Prazno) then begin
          FKart_ai  := dmsql.sql.fieldbyname('KART_AI').AsInteger;
          RezId     := dmsql.sql.fieldbyname('REZERVACIJA_ID').AsInteger;
          DolId     := dmsql.sql.fieldbyname('DOLOCILO_ID').AsInteger;
          Skupina_id:= dmsql.sql.fieldbyname('PLACNIK_ID').AsInteger;
          Datpri    := dmsql.sql.fieldbyname('DAT_PRI').AsDateTime;
          Datodh    := dmsql.sql.fieldbyname('DAT_ODH').AsDateTime;
          Prostorid := dmsql.sql.fieldbyname('PROSTOR_ID').AsInteger;
        end;
      end
      else if (not dmsql.Prazno) AND (dmsql.sql.fieldbyname('CNT').AsInteger > 1) then begin
        { izbira iz liste }
        IzbiraPredPripravePrekoGosta(Globals.TekociObrat,
                                     dmPrijave.tblPrijaveREZERVACIJA_ID.asinteger,
                                     dmPrijave.tblPrijavePOSTAVKA_ID.asinteger, 0,
                                     FKart_ai,st_gosta,Naziv,Skupina_id,Prostorid,Datpri,Datodh,RezId,DolId);
      end;
    end;


    if FKart_ai <> 0 then begin
      IzbranKart_ai := FKart_ai;
      if dmPrijave.tblPrijaveREZERVACIJA_ID.asinteger=0 then begin
        dmPrijave.tblPrijaveREZERVACIJA_ID.asinteger := RezId;
        dmPrijave.tblPrijavePOSTAVKA_ID.asinteger := DolId;
        dmPrijave.tblPrijaveSKUPINA_ID.Asinteger := Skupina_id;
      end;

      {dmPrijave.tblPrijaveDAT_PRI.AsDateTime:=Datpri;}
      dmPrijave.tblPrijaveDAT_ODH.AsDateTime:=DatOdh;
      {TekociPrihod := dmPrijave.tblPrijaveDAT_PRI.value;}
      TekociOdhod  := dmPrijave.tblPrijaveDAT_ODH.value;

      if (PROSTOR_ID.text = '') OR (izbranasoba<>ProstorId) then begin
        Soba := ProstorId;
        if SobaObstaja(Globals.TekociObrat,0,Soba, tip,status,nadstropje,Lega) then begin
          Tip_prostor_id.text:=inttostr(tip);
          Tipprostora.text:=NazivTipaSobe(tip);
        end;
        PROSTOR_ID.text:=inttostr(Soba);
        izbranasoba := Soba;
      end;

    end;
  end;

begin
  lblF4.Visible := false;
  lblF5.Visible := false;
//  lblF7.Visible := false;

  if (not FTestiraj)or(activecontrol=btnCancel) then Exit;

  if (Trim(podatki1.text)='') {OR HIT_GOST_prm} then begin
    pomocInsertaGosta;
    if gost='---' then exit;
    if AliJeGostPrijavljen then begin
      gost:='---'; exit;
    end
    else
      gost:=Podatki1.text;
  end
  else if not(podatki1.text=gost) then begin
    Naziv:=Trim(Podatki1.text);
    Priimek:=Trim(Edit1.Text);
    Ime:=Trim(Edit2.Text);
    if (dmGosti.ScanAI <> 0) and (DatRojen=0) and (Podatki7.text<>'') then
      try
        DatRojen := Int(StrToDate(Podatki7.Text));
      except
      end;


      if dmGosti.PrikaziGosta(Naziv,Priimek,Ime,st_gosta,drzava,JS,naslov,kraj,rojen,opomba,spol_g,Dokum,TipDok,IdDok,DatRoj) then begin
      dmPrijave.tblPrijaveGost_id.Value:=st_gosta;
      Podatki1.text:=dmGosti.PocistiTekst(Naziv);
      Edit1.Text:=dmGosti.PocistiTekst(Priimek);
      Edit2.Text:=dmGosti.PocistiTekst(Ime);

      // Èe gre za online checkin upoštevaj dokument, ki ga je gost vnesel
      if isPrijavaIzRoomingListe then
      begin
        if TipDok <> rmTipOsDok then TipDok := rmTipOsDok;
        if IdDok <> rmIdOsDok then IdDok := rmIdOsDok;
      end;

      if Recepcija_prm='HIT' then begin
        Podatki2.text:=Naslov + ' - ' +Kraj;
        Podatki3.text:=Dokum;
        Podatki4.text:=Rojen;
      end
      else begin
        Podatki2.text:=Naslov;
        Podatki3.text:=Kraj;
        Podatki4.text:=Rojen;
      end;
      Podatki5.text:=Opomba;

      Podatki6.ItemIndex := IndexOfSpol(spol_g);
      Podatki7.text:=FormatDateTime('dd.mm.yyyy',Int(DatRoj));
//      DatRojen := DatRoj;
      Edit3.text:=dmGosti.StarostOsebe(DatRoj);
      Podatki8.text:=IntToStr(drzava);
      Podatki9.text:=Naziv_Drzave(drzava);
      if Podatki9.text='' then
        Podatki8.text := Podatki9.text;

      if OhraniImeGostaIzRezerv_prm then begin
        Podatki10.ItemIndex := IndexOfObjectText(TipDok);
        Podatki11.text:=Trim(IdDok);
      end
      else begin
        Podatki10.ItemIndex := -1;
        Podatki11.text:='';
      end;

      PodatkiEnabled(false);

      DrzavaId:=drzava;
      JezikSKId:=JS;
      TekociSpol:=spol_g;
      TipDokumenta := TipDok;
      IdDokumenta := IdDok;
      NasUlica := naslov;
      NasKraj := kraj;
      Gsm := '';
      email := '';
//      Gsm := tel;
//      email := mail;
      PrikazCRM(dmPrijave.tblPrijaveGost_id.Value);
      if AliJeGostPrijavljen then begin
        gost:='---'; exit;
      end
      else
        gost:=Podatki1.text;

      KontrolirajGostovePodateInRezervacije;

      if (Recepcija_prm<>'HIT') AND (dmprijave.tblPrijaveGOST_ID.AsFloat<>0) AND (not PodatkiGosta_OK) then begin
        PodatkiEnabled(true);
        PodatkiG_OK;
      end;

// 23.05.2017 >>
    {  if (Recepcija_prm<>'HIT') AND (dmprijave.tblPrijaveGOST_ID.AsFloat<>0) AND ObvezenRojen_prm AND (Trim(rojen)='') then
        PopravljanjePodatkovGosta;  }
// 23.05.2017 <<

    end
    else if (not HitraPrijava_prm) then begin
      pomocInsertaGosta;
      if gost='---' then exit;
      if AliJeGostPrijavljen then begin
        gost:='---'; exit;
      end
      else
        gost:=Podatki1.text;
    end
    else if Priimek__Ime_prm AND ((Priimek='') OR (Ime='')) then begin
      gost := '---';
      Edit2.SetFocus;
      Edit2.SelectAll;
    end
    else begin
      dmPrijave.tblPrijaveGost_id.Value:=0;
      Podatki1.text:=Naziv;
      Edit1.Text:=Priimek;
      Edit2.Text:=Ime;
// Igor 05.03.2018
//      Podatki2.text:='';
//      Podatki3.text:='';
//      Podatki4.text:='';
//      Podatki5.text:='';
//      Podatki6.ItemIndex := -1;
//      Podatki7.text:='';
//      Podatki8.text:='';
//      Podatki9.text:='';
//      Podatki10.ItemIndex := -1;
//      Podatki11.text:='';
// Igor 05.03.2018
      PodatkiEnabled(false);
      PrikazCRM(0);
      if DrzavaRezervGosta_prm then begin
        DrzavaId:=Drz_id_rez;
        JezikSKId:=0;
      end;

      if IzbranaRez<>0 then begin
        Podatki8.Text := IntToStr(DrzavaId);
        Podatki9.text:=Naziv_Drzave(DrzavaId);
      end;

      PodatkiEnabled(true);

      {DlgSpoli.Top := dlgPrijave.Top + Panel1.Height + podatki1.Top + podatki1.Height + 30;
      DlgSpoli.Left := dlgPrijave.Left + Panel4.Width;
      DlgSpoli.Oblika := 0;
      if DlgSpoli.showmodal=mrOK then begin
        gost:=Podatki1.text;
        Podatki4.text:=DateToStr(DatRojen) + ' ' + KrajRojen;
        OpozoriRojstniDan(0, DatRojen);
      end
      else begin
        gost := '---';
        if Priimek__Ime_prm then begin
          ActiveControl := Edit1;
          Edit1.SelectAll;
        end
        else begin
          ActiveControl:=Podatki1;
          Podatki1.SelectAll;
        end;
        Exit;
      end;}
    end;
  end;

//  KontrolirajGostovePodateInRezervacije;

  if IzbranaSoba<>-9999 then begin
    NazivDrzave(DrzavaID,jezik,valuta);
    if DefValuta_prm <> 0 then
      TekocaValuta := DefValuta_prm
    else
      TekocaValuta:=valuta;
    if ValutaDajatveSIT_prm then
      TekocaValutaTT := VodilnaValuta_prm
    else
      TekocaValutaTT := TekocaValuta;
    Valuta_id.text:=inttostr(TekocaValuta);
    if JezikSKId<>0 then
      jezikovna_skupina.text:=inttostr(JezikSKId)
    else
      jezikovna_skupina.text:=inttostr(jezik);
  end;
  btn_ScanLista.enabled:=false;
  TimerScan.Enabled := btn_ScanLista.enabled;
  SpeedButton1.enabled:=False;

  if (PisiMetra_prm OR PisiVCVision_prm OR PisiSALTO_prm OR PisiRFID_prm OR PisiInhova_prm OR PisiDataPan_prm OR PisiProTrade_prm OR PisiOrbitaLock_prm OR
      PisiOnity_prm OR PisiGantner_prm OR PisiKonica_prm) AND (FKart_ai=0) AND (not ObvezenGost_prm) then
    PreveriGostaIzPredpriprave
  else if (PisiMetra_prm OR PisiVCVision_prm OR PisiSALTO_prm OR PisiRFID_prm OR PisiInhova_prm OR PisiDataPan_prm OR PisiProTrade_prm OR PisiOrbitaLock_prm OR
           PisiOnity_prm OR PisiGantner_prm OR PisiKonica_prm) AND (FKart_ai<>0) AND (IzbranGost_id<>0) AND (DmPrijave.TblPrijaveGost_Id.Value<>IzbranGost_id) then
    FKart_ai:=0;

  ObdelajPopust;
end;

procedure TdlgPrijave.podatki1Exit(Sender: TObject);
var
  Priimek,Ime : string;
begin
  if (not FTestiraj)or(ActiveControl=btnCancel) then Exit;

  Podatki1.text := dmGosti.PocistiTekst(Podatki1.text);

  dmGosti.RazbijPiimekImeGosta(Podatki1.text, Priimek,Ime);
  Edit1.text:=Priimek;
  Edit2.text:=Ime;

end;

procedure TdlgPrijave.Edit1Exit(Sender: TObject);
var
  ok : boolean;

  function PoisciGostaPregID(G_id : double) : boolean;
  var
//        Skupina_id,Prostorid, RezId,DolId : LongInt;
//      Datpri,Datodh : TDateTime;
//      st_gosta : double;
      drz_id,JS: integer;
      Naziv,Priimek,Ime, naslov, kraj, opomba, rojen, spo,Dokum, Lega,TipDok,IdDok,tel,mail : string;
//      tip,status,nadstropje:integer;
      DatRoj:TDateTime;
  begin
    Result := false;

    dmsql.query('SELECT GOST_ID FROM GOST WHERE V_UPORABI=1 and CRM=1 and GOST_ID='+FloatToStr(G_id),'DBRECEPC');
    if not dmsql.Prazno then begin

      dmPrijave.tblPrijaveGOST_ID.Value:=G_id;
      //if PodatkiGosta(st_gosta,Naziv,Priimek,Ime,naslov,kraj,rojen,opomba,drz_id,spo,Dokum) then begin
      if PodatkiGosta2(G_id,Naziv,Priimek,Ime,naslov,kraj,rojen,opomba,drz_id,JS,spo,Dokum,TipDok,IdDok,tel,mail,DatRoj) then begin
        IzbranGost_id  := G_id;
        Podatki1.text:=dmGosti.PocistiTekst(Naziv);
        Edit1.text:=dmGosti.PocistiTekst(Priimek);
        Edit2.text:=dmGosti.PocistiTekst(Ime);
        if Recepcija_prm='HIT' then begin
          Podatki2.text:=Naslov + ' - ' +Kraj;
          Podatki3.text:=Dokum;
          Podatki4.text:=Rojen;
        end
        else begin
          Podatki2.text:=Naslov;
          Podatki3.text:=Kraj;
          Podatki4.text:=Rojen;
        end;
        Podatki5.text:=Opomba;

        Podatki6.ItemIndex := IndexOfSpol(spo);
        Podatki7.text:=FormatDateTime('dd.mm.yyyy',Int(DatRoj));
        DatRojen := DatRoj;
        Edit3.text:=dmGosti.StarostOsebe(DatRoj);
        Podatki8.text:=IntToStr(drz_id);
        Podatki9.text:=Naziv_Drzave(drz_id);
        if Podatki9.text='' then
          Podatki8.text := Podatki9.text;
        Podatki10.ItemIndex := IndexOfObjectText(TipDok);
        Podatki11.text:=IdDok;
        PodatkiEnabled(false);

        DrzavaId:=drz_id;
        JezikSKId:=JS;
        TekociSpol:=spo;
        TipDokumenta := TipDok;
        IdDokumenta := IdDok;
        NasUlica := naslov;
        NasKraj := kraj;
        Gsm := tel;
        email := mail;
        PrikazCRM(dmPrijave.tblPrijaveGost_id.Value);
        if AliJeGostPrijavljen then begin
          gost:='---';  Exit;
        end
        else begin
          gost:=Podatki1.text;
          Edit2.SetFocus;
//          REZERVACIJA_ID.SetFocus;
          if (Recepcija_prm<>'HIT') AND (dmprijave.tblPrijaveGOST_ID.AsFloat<>0) AND (not PodatkiGosta_OK) then begin
            PodatkiEnabled(true);
            PodatkiG_OK;
          end;
          Edit2.SetFocus;
        end;
      end;


      Result := true;
    end;

  end;

begin
  if (not FTestiraj)or(ActiveControl=btnCancel) then Exit;

  ok := false;
  if SAVA_Tocka_prm and IsNumeric(Edit1.Text) then
    ok := PoisciGostaPregID(StrToFloat(Edit1.Text));


  if not ok then begin

    Edit1.Text := dmGosti.PocistiTekst(Edit1.Text);

    if Edit1.Text = '' then begin
      pomocInsertaGosta; exit;
    end
    else begin
      Podatki1.text := Trim(Trim(Edit1.Text) + ' ' + Trim(Edit2.Text));
    end;
  end;

end;

procedure TdlgPrijave.Edit2Exit(Sender: TObject);
begin
  if (not FTestiraj)or(ActiveControl=btnCancel) then Exit;

  Edit2.Text := dmGosti.PocistiTekst(Edit2.Text);

  Podatki1.text := Trim(Trim(Edit1.Text) + ' ' + Trim(Edit2.Text));

end;


procedure TdlgPrijave.SKUPINA_IDExit(Sender: TObject);
var
  Tekst : string;
begin
  if (not FTestiraj)or(activecontrol=btnCancel) then Exit;

  skupina.text:=NazivPartnerja(dmprijave.tblprijaveskupina_id.asinteger);
  if(not((skupina_id.text='0')or(skupina_id.text='')))and(skupina.text='')then begin
    if Prevedi_prm then
      Tekst := 'Agencija ili grupa ne postoji!'
    else
      Tekst := 'Vnešena številka skupine ne obstaja!';

    MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
    Skupina_id.SetFocus;
    Skupina_id.SelectAll;
  end;
end;

procedure TdlgPrijave.SKUPINA_IDChange(Sender: TObject);
begin
  skupina.text:=NazivPartnerja(dmprijave.tblprijaveskupina_id.asinteger);
end;

procedure TdlgPrijave.SKUPINA_IDKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var Partner:integer;
    Naziv:string;
    OK : boolean;
begin
  case key of
    VK_F2 : begin
              Key:=0;
              if ListaPartnerjev(Partner,naziv) then begin
                DmPrijave.TblPrijaveSkupina_id.AsInteger:=Partner;
                Skupina.text:=Naziv;
              end;
            end;
    VK_F4 : if NoviKreditor_prm then begin
              Key:=0;
              try
                if frmDodajPartner = nil then begin
                  frmDodajPartner:=TfrmDodajPartner.create(self);
                  Prevedi_formo(14, frmDodajPartner);
                end;

                Partner := DmPrijave.TblPrijaveSkupina_id.AsInteger;
                if Partner = 0 then
                  OK := Glob_Partner_insert AND frmDodajPartner.VstaviPartnerja(Globals.TekociObrat,TekocaOseba, Partner)
                else
                  OK := Glob_Partner_update AND frmDodajPartner.VsebinaVstaviPartnerja(Globals.TekociObrat,TekocaOseba, Partner);

                if OK then
                  DmPrijave.TblPrijaveSkupina_id.AsInteger:=Partner;
              finally
                frmDodajPartner.Free;
                frmDodajPartner:=Nil;
              end;
            end;
  end;
end;

procedure TdlgPrijave.Osvezi_AI_IzCenika;
var
  Vrednost,err:Integer;
  OsnCena : Double;

  procedure KontrolaBivanja;
  var
    Obrat : Integer;
  begin
    Val(Storitev_id.text,Vrednost,err);
    if err=0 then begin

      Obrat := Globals.TekociObrat;
      if (Recepcija_prm='CATEZ') AND (Storitev_ai <> 0) then begin
        dmsql.query('select OBRAT_ID from CENIK where CENIK_AI='+IntToStr(Storitev_ai),'DBRECEPC');
        if (not dmsql.Prazno) AND
           (dmsql.sql.fieldbyname('OBRAT_ID').AsInteger <> 0) then
          Obrat := dmsql.sql.fieldbyname('OBRAT_ID').AsInteger;
      end;

      OsnCena := CenaStoritveNaDan(SifraPogodbe,Obrat,
                                   3,Vrednost,TekocaValuta,DatumCenika,Storitev_ai);
      if AgPopust<>0 then
        OsnCena := OsnCena * (100-AgPopust) / 100;
      CenaStoritve_B.text:=FormatFloat('##,###,##0.00',OsnCena);
      ZnizanaCena_B.text:=FormatFloat('##,###,##0.00',CenaBivSPopustom(OsnCena));

      OsnovaBivanja:=OsnovnaCenaBivanja(Storitev_ai,TekocaValuta);
      DolocisteviloPaketov(false);

      if Storitev_ai = 0 then begin
        storitev_id.text := '';
        Storitev.text := '';
      end;
    end;
  end;

  procedure KontrolaDajatve_1;
  begin
    Val(dajatev1_id.text,Vrednost,err);
    if err=0 then begin
      Daj1Cena:=CenaStoritveNaDan(IND_CENIK{SifraPogodbe},Globals.TekociObrat,
                                  4,Vrednost,TekocaValutaTT,DatumCenika,Dajatev1_ai);
      CenaDajatve1.text:=FormatFloat('##,###,##0.00',Daj1Cena);

      if Dajatev1_ai = 0 then begin
        dajatev1_id.text := '';
        Dajatev1.text := '';
      end;
    end;
  end;

  procedure KontrolaDajatve_2;
  begin
    Val(dajatev2_id.text,Vrednost,err);
    if err=0 then begin
      Daj2Cena:=CenaStoritveNaDan(IND_CENIK{SifraPogodbe},Globals.TekociObrat,
                                  4,Vrednost,TekocaValutaTT,DatumCenika,Dajatev2_ai);
      CenaDajatve2.text:=FormatFloat('##,###,##0.00',Daj2Cena);

      if Dajatev2_ai = 0 then begin
        dajatev2_id.text := '';
        Dajatev2.text := '';
      end;
    end;
  end;

begin
  if storitev_id.text <> '' then
    KontrolaBivanja;

  if dajatev1_id.text <> '' then
    KontrolaDajatve_1;

  if dajatev2_id.text <> '' then
    KontrolaDajatve_2;
end;

procedure TdlgPrijave.TIP_GOST_IDExit(Sender: TObject);
var vrstacenik:integer;
    Tekst : string;

  function PostavljenCenikTP : boolean;
  var
    VrstaCenika : Integer;
  begin
    Result := false;

    if PrikazCenikov_prm AND (DmPrijave.TblPrijaveTip_program_id.AsInteger<>0) then begin
      NazivTipaPrograma(DmPrijave.TblPrijaveTip_program_id.AsInteger,VrstaCenika);
      if VrstaCenika<>0 then begin
        SifraPogodbe:=VrstaCenika;
        Postavi_cbPogodbaID;
        Result := true;
      end;
    end;
  end;

begin
  if (not FTestiraj)or(activecontrol=btnCancel) then Exit;

  tip_gosta.text:=NazivTipaGostaAktiv(DmPrijave.TblPrijaveOBRAT_ID.AsInteger,DrzavaId, DmPrijave.TblPrijaveTip_gost_id.AsInteger,FNacObrac,vrstacenik);
  if(tip_gosta.text='')then begin
    if Prevedi_prm then
      Tekst := 'Tip gosta ne postoji!'
    else
      Tekst := 'Vnešena številka tipa gosta ne obstaja!';

    MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
    Tip_gost_id.SetFocus;
    Tip_gost_id.SelectAll;
  end
  else if PogodbaRezervacije=False then begin
    if FNovaPrijava AND (not PostavljenCenikTP) then begin
      SifraPogodbe:=PostaviPrivzetiCenik(Globals.TekociObrat,IND_CENIK-vrstacenik);
      Postavi_cbPogodbaID;
    end;
    Osvezi_AI_IzCenika;

//    if Recepcija_prm='KRKA_ZDR' then
//      SpremembaP_TG :=  frmPrijavaTipi.ObdelajTipeGostov(DmPrijave.TblPrijaveTip_gost_id.AsInteger,
//                                                         tip_gosta.text, FNovaPrijava);

  end;
end;

procedure TdlgPrijave.TIP_GOST_IDChange(Sender: TObject);
var stevilo,err,vrstacenik:integer;
begin
  Val(tip_gost_id.text,stevilo,err);
  if err=0 then tip_gosta.text:=NazivTipaGostaAktiv(DmPrijave.TblPrijaveOBRAT_ID.AsInteger,DrzavaId, stevilo,FNacObrac,vrstacenik)
           else tip_gosta.text:='';
end;

procedure TdlgPrijave.TIP_GOST_IDKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var sifra:integer;
    naziv:string;
begin
  case key of
    VK_F2 : begin
              Key:=0;
              if ListaTipovGosta(DmPrijave.TblPrijaveOBRAT_ID.AsInteger,DrzavaId, sifra,naziv) then begin
                DmPrijave.TblPrijaveTip_gost_id.AsInteger:=sifra;
                Tip_gosta.text:=naziv;
              end;
            end;
  end;
end;

procedure TdlgPrijave.TIP_PROGRAM_IDChange(Sender: TObject);
var stevilo,err, VrstaCenika:integer;
begin
  Val(tip_program_id.text,stevilo,err);
  if err=0 then tip_program.text:=NazivTipaProgramaAktiv(DmPrijave.TblPrijaveOBRAT_ID.AsInteger,DmPrijave.TblPrijaveTip_gost_id.AsInteger, stevilo,VrstaCenika)
           else tip_program.text:='';
end;

procedure TdlgPrijave.TIP_PROGRAM_IDExit(Sender: TObject);
var
  Tekst : string;
  VrstaCenika,NObr : integer;
begin
  if (not FTestiraj) or (ActiveControl=btnCancel) or (ActiveControl=TIP_GOST_ID) then Exit;

  tip_program.text:=NazivTipaProgramaAktiv(DmPrijave.TblPrijaveOBRAT_ID.AsInteger,DmPrijave.TblPrijaveTip_gost_id.AsInteger, DmPrijave.TblPrijaveTip_program_id.AsInteger,VrstaCenika);
  if(tip_program.text='')then begin
    if Prevedi_prm then
      Tekst := 'Tip programa ne postoji!'
    else
      Tekst := 'Vnešena številka tipa programa ne obstaja!';

    MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
    Tip_program_id.SetFocus;
    Tip_program_id.SelectAll;
  end
  else if (PogodbaRezervacije=False) OR
          ( (Recepcija_prm='CATEZ') AND  (SifraPogodbe>MAX_POG_CENIK) ) then begin
    if (FNovaPrijava AND PrikazCenikov_prm) OR (Recepcija_prm='CATEZ') then begin
      if VrstaCenika<>0 then
        SifraPogodbe:=VrstaCenika
      else begin
        if (PogodbaRezervacije=False) AND
           (NazivTipaGosta(DmPrijave.TblPrijaveTip_gost_id.AsInteger,NObr,VrstaCenika)<>'') then
          SifraPogodbe:=PostaviPrivzetiCenik(Globals.TekociObrat,IND_CENIK-VrstaCenika);
      end;
      Postavi_cbPogodbaID;
    end;
    Osvezi_AI_IzCenika;
  end;
end;

procedure TdlgPrijave.TIP_PROGRAM_IDKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var sifra:integer;
    naziv:string;
begin
  case key of
    VK_F2 : begin
              Key:=0;
              if ListaTipovProgramov(DmPrijave.TblPrijaveOBRAT_ID.AsInteger,DmPrijave.TblPrijaveTip_gost_id.AsInteger, sifra,naziv) then begin
                DmPrijave.TblPrijaveTip_program_id.AsInteger:=sifra;
                Tip_program.text:=naziv;
              end;
            end;
  end;
end;

procedure TdlgPrijave.JEZIKOVNA_SKUPINAKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
var sifra:integer;
    naziv:string;
begin
  case key of
    VK_F2 : begin
              Key:=0;
              if ListaJezikovnihSkupin(sifra,naziv) then begin
                Jezikovna_Skupina.text:=inttostr(sifra);
                JezikovnaSkupina.text:=naziv;
              end;
            end;
  end;
end;

procedure TdlgPrijave.JEZIKOVNA_SKUPINAChange(Sender: TObject);
var stevilo,err:integer;
begin
  Val(jezikovna_skupina.text,stevilo,err);
  if err=0 then JezikovnaSkupina.text:=NazivJezikovneSkupine(stevilo)
           else JezikovnaSkupina.text:='';
end;

procedure TdlgPrijave.JEZIKOVNA_SKUPINAExit(Sender: TObject);
var stevilo,err:integer;
    Tekst : string;
begin
  if not FTestiraj then Exit;
  Val(jezikovna_skupina.text,stevilo,err);
  if err=0 then begin
    JezikovnaSkupina.text:=NazivJezikovneSkupine(stevilo);
    if(JezikovnaSkupina.text='')then begin
      if Prevedi_prm then
        Tekst := 'Birani unos ne postoji!'
      else
        Tekst := 'Vnešena številka jezikovne skupine ne obstaja!';

      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
      Jezikovna_Skupina.SetFocus;
      Jezikovna_Skupina.SelectAll;
    end;
  end else begin
      if Prevedi_prm then
        Tekst := 'Birani znaki nisu brojke!'
      else
        Tekst := 'Vnešeni znaki niso številke!';
      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
      Jezikovna_Skupina.SetFocus;
      Jezikovna_Skupina.SelectAll;
  end;
end;

procedure TdlgPrijave.VALUTA_IDKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var sifra:integer;
    naziv,oznaka:string;
begin
  case key of
    VK_F2 : begin
              Key:=0;
              if ListaValut(sifra,naziv,oznaka) then begin
                Valuta_id.text:=inttostr(sifra);
                Valuta.text:=naziv;
                ov1.caption:=oznaka;
                ov2.caption:=oznaka;
                ov3.caption:=oznaka;
                ov4.caption:=oznaka;
                TekocaValuta:=sifra;
                if ValutaDajatveSIT_prm then begin
                  TekocaValutaTT := VodilnaValuta_prm;
                  ov2.caption:=SIT_str;
                  ov3.caption:=SIT_str;
                end
                else
                  TekocaValutaTT := TekocaValuta;
              end;
            end;
  end;
end;

procedure TdlgPrijave.VALUTA_IDExit(Sender: TObject);
var stevilo,err:integer;
    Tekst,oznaka:string;
begin
  if not FTestiraj then Exit;
  Val(Valuta_id.text,stevilo,err);
  if err=0 then begin
    Valuta.text:=NazivValute(stevilo,oznaka);
    if(Valuta.text='')then begin
      if Prevedi_prm then
        Tekst := 'Birani unos ne postoji!'
      else
        Tekst := 'Vnešena številka valute ne obstaja!';

      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
      Valuta_id.SetFocus;
      Valuta_id.SelectAll;
    end else begin
      TekocaValuta:=stevilo;
      ov1.caption:=oznaka;
      ov4.caption:=oznaka;
    {  ov2.caption:=oznaka;
      ov3.caption:=oznaka;
      if ValutaDajatveSIT_prm then begin
        TekocaValutaTT := VodilnaValuta_prm;
        ov2.caption:=SIT_str;
        ov3.caption:=SIT_str;
      end
      else
        TekocaValutaTT := TekocaValuta;  !!!!!!}
    end;
  end else begin
      if Prevedi_prm then
        Tekst := 'Birani znaki nisu brojke!'
      else
        Tekst := 'Vnešeni znaki niso številke!';
      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
      Valuta_id.SetFocus;
      Valuta_id.SelectAll;
  end;
end;

procedure TdlgPrijave.VALUTA_IDChange(Sender: TObject);
var stevilo,err:integer;
    oznaka:string;
begin
  Storitev_id.text:='';
  Dajatev1_id.text:='';
  Dajatev2_id.text:='';
  Val(Valuta_id.text,stevilo,err);
  if err=0 then begin
    Valuta.text:=NazivValute(stevilo,oznaka);
    if not(Valuta.text='')then begin
      ov1.caption:=oznaka;
      ov2.caption:=oznaka;
      ov3.caption:=oznaka;
      ov4.caption:=oznaka;
      TekocaValuta:=stevilo;
      if ValutaDajatveSIT_prm then begin
        TekocaValutaTT := VodilnaValuta_prm;
        ov2.caption:=SIT_str;
        ov3.caption:=SIT_str;
      end
      else
        TekocaValutaTT := TekocaValuta;
    end;
  end else Valuta.text:='';
end;

procedure TdlgPrijave.PredlagajCenik(Tip:integer);
var
  Kat : integer;
begin
  if CenikKategorija_prm AND
    ( (dmPrijave.TblPrijaveREZERVACIJA_ID.asinteger=0) OR
      ((dmPrijave.TblPrijaveREZERVACIJA_ID.asinteger<>0) AND (Storitev_id.text = '')) ) then begin

    Kat := KategorijaTipaProstora(0,0,Tip);

    try
      dmsql.Query(KonvertSQL.Prevedi_SQL(
                  'select VRSTA_CENIKA.CENIK_ID, VRSTA_CENIKA.NAZIV '+
                   ' from VRSTA_CENIKA,VRSTA_CENIKA_OBRAT '+
                  ' where VRSTA_CENIKA.VRSTA < 2 '+
                    ' and VRSTA_CENIKA.REC_ZDR = 1 '+
                    ' and VRSTA_CENIKA.CENIK_ID = VRSTA_CENIKA_OBRAT.CENIK_ID '+
                    ' and VRSTA_CENIKA_OBRAT.OBRAT_ID = ' + inttostr(Globals.TekociObrat) +
                    ' and decode(VRSTA_CENIKA_OBRAT.KATEGORIJA_ID,0,'+inttostr(Kat)+',VRSTA_CENIKA_OBRAT.KATEGORIJA_ID) = '+inttostr(Kat)),'dbRecepc');

      if (not dmsql.Prazno) AND (dmSQL.sql.fieldbyname('CENIK_ID').AsInteger <> 0) then begin
        sifrapogodbe:=dmSQL.sql.fieldbyname('CENIK_ID').AsInteger;
        Postavi_cbPogodbaID;
      end;
    except
    end;
  end;
end;

procedure TdlgPrijave.PreveriCenik_kategorija;
var
  Kat,Tip,err : integer;
  Tekst : string;
begin
  if CenikKategorija_prm then begin

    Val(Tip_prostor_id.text,Tip,err);
    Kat := KategorijaTipaProstora(0,0,Tip);

    try
      dmsql.Query(KonvertSQL.Prevedi_SQL(
                  'select VRSTA_CENIKA.CENIK_ID, VRSTA_CENIKA.NAZIV, VRSTA_CENIKA_OBRAT.OBRAT_ID '+
                   ' from VRSTA_CENIKA,VRSTA_CENIKA_OBRAT '+
                  ' where VRSTA_CENIKA.VRSTA < 2 '+
                    ' and VRSTA_CENIKA.REC_ZDR = 1 '+
                    ' and VRSTA_CENIKA.CENIK_ID = ' + inttostr(sifrapogodbe) +
                    ' and VRSTA_CENIKA.CENIK_ID = VRSTA_CENIKA_OBRAT.CENIK_ID(+) '+
                    ' and coalesce(VRSTA_CENIKA_OBRAT.OBRAT_ID,'+inttostr(Globals.TekociObrat)+') = '+inttostr(Globals.TekociObrat) +
                    ' and decode(coalesce(VRSTA_CENIKA_OBRAT.KATEGORIJA_ID,0),0,'+inttostr(Kat)+',VRSTA_CENIKA_OBRAT.KATEGORIJA_ID) = '+inttostr(Kat)),'dbRecepc');

      {if (not dmsql.Prazno) AND (dmSQL.sql.fieldbyname('CENIK_ID').AsInteger <> 0) AND
         (sifrapogodbe <> dmSQL.sql.fieldbyname('CENIK_ID').AsInteger) AND
         (dmSQL.sql.fieldbyname('OBRAT_ID').Value <> null) then begin}
      if (dmsql.Prazno) OR (dmSQL.sql.fieldbyname('CENIK_ID').AsInteger <> sifrapogodbe) then begin

        if Prevedi_prm then
          Tekst := 'Vrsta cenika ni skladna s kategorija objekta!'
        else
          Tekst := 'Vrsta cenika ni skladna s kategorijo objekta!';

        MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);

      end;
    except
    end;
  end;
end;

procedure TdlgPrijave.TIP_PROSTOR_IDChange(Sender: TObject);
var stevilo,err:integer;
begin
  Prostor_id.text:='';
  Val(Tip_prostor_id.text,stevilo,err);
  if err=0 then Tipprostora.text:=NazivTipaSobe(stevilo)
           else TipProstora.text:='';
end;

procedure TdlgPrijave.TIP_PROSTOR_IDExit(Sender: TObject);
var stevilo,err:integer;
    Tekst : string;
begin
  if not FTestiraj then Exit;
  if not(Tip_prostor_id.text='') then begin
    Val(Tip_prostor_id.text,stevilo,err);
    if err=0 then begin
      Tipprostora.text:=NazivTipaSobe(stevilo);
      if(Tipprostora.text='')then begin
        if Prevedi_prm then
          Tekst := 'Tip soba ne postoji!'
        else
          Tekst := 'Vnešena številka tipa prostora ne obstaja!';

        MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
        Tip_prostor_id.SetFocus;
        Tip_prostor_id.SelectAll;
      end;
    end else begin
      if Prevedi_prm then
        Tekst := 'Birani znaki nisu brojke!'
      else
        Tekst := 'Vnešeni znaki niso številke!';
      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
      Tip_prostor_id.SetFocus;
      Tip_prostor_id.SelectAll;
    end;

    if FNovaPrijava AND (ActiveControl<>Tip_prostor_id) then
      PredlagajCenik(stevilo);

  end;
end;

procedure TdlgPrijave.TIP_PROSTOR_IDKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var sifra:integer;
    naziv:string;
begin
  case key of
    VK_F2 : begin
              Key:=0;
              if ListaTipovSob(Globals.TekociObrat,0,sifra,naziv) then begin
                Tip_Prostor_id.text:=inttostr(sifra);
                Tipprostora.text:=naziv;
              end;
            end;
  end;
end;

procedure TdlgPrijave.PROSTOR_IDKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var TipSobe,Soba,Tip,status,err:integer;
    st_gosta : double;
    prijavaId:integer;
    naziv,naslov,kraj,rojen,opomba:string;
begin
  case key of
    VK_F2 : begin
              Key:=0;

              if tip_prostor_id.text='' then
                tip := 0
              else
                val(tip_prostor_id.text,tip,err);

              if frmIzbiraProstora.IzbiraProstora(false,true,
                                                  Globals.TekociObrat, 0, 0,
                                                  tip,
                                                  Trunc(TekociPrihod),Trunc(TekociOdhod),
                                                  'N', TipSobe,Soba) then begin

                Prostor_id.text:=inttostr(Soba);

              end;



{              if tip_prostor_id.text='' then begin
                if ListaVsehSob(Globals.TekociObrat,0,Soba,Tip,status) then Prostor_id.text:=inttostr(Soba);
              end else begin
                val(tip_prostor_id.text,tip,err);
                if ListaSobTipa(Globals.TekociObrat,0,tip,Soba,status) then Prostor_id.text:=inttostr(Soba);
              end;}
            end;
    VK_F3 : begin
              Key:=0;
              if ListaVsehSob(Globals.TekociObrat,0,Soba,Tip,status) then Prostor_id.text:=inttostr(Soba);
            end;
    VK_F4 : begin
              if dmPrijave.tblPrijaveREZERVACIJA_ID.asinteger>0 then
                if ListaRezerviranihSob(dmPrijave.tblPrijaveREZERVACIJA_ID.asinteger,dmPrijave.tblPrijavePOSTAVKA_ID.asinteger,soba,tip) then Prostor_id.text:=inttostr(Soba);
            end;
    VK_F5 : begin
              val(prostor_id.text,soba,err);
              if err=0 then ListaGostovVSobi(Globals.TekociObrat,Soba,st_gosta,naziv,naslov,kraj,rojen,opomba,prijavaID);
            end;
  end;
end;

function Priselitev(tip,soba:integer):boolean;
var
  Napaka, Prosto_L,KolikoR,KolikoP : LongInt;
  StatusS, M_Z : integer;
  Tekst : string;
  OdDatuma : TDateTime;

  function SobaJeNeuporabne : boolean;
  begin
    Result := false;

    try
      dmSQL.Query('select PROSTOR_ID from PROSTOR ' +
                   'where PROSTOR_ID = '+IntToStr(Soba) +
                    ' and OBRAT_ID = '+IntToStr(Globals.TekociObrat) +
                    ' and STATUS_N = 3 '+
                    ' and DAT_NEUPORAB_OD < '+FormatSQLDate(TekociOdhod) +
                    ' and DAT_NEUPORAB_DO > '+FormatSQLDate(TekociPrihod) +
                  ' union '+
                  'select PROSTOR_ID from PROSTOR_STANJE ' +
                   'where PROSTOR_ID = '+IntToStr(Soba) +
                    ' and OBRAT_ID = '+IntToStr(Globals.TekociObrat) +
                    ' and STATUS = 3 '+
                    ' and DATUM_OD < '+FormatSQLDate(TekociOdhod) +
                    ' and DATUM_DO > '+FormatSQLDate(TekociPrihod), 'dbRecepc');

      Result := (not dmSQL.Prazno) AND
                (dmSQL.SQL.FieldByName('PROSTOR_ID').AsInteger = Soba);

    except
    end;
  end;

begin
  M_Z:=SifraSpola;
  StatusS := StatusSobe(Globals.TekociObrat,0,soba);

  if StatusS = 1 then begin
    Result:=True;
    if dlgPrijave.FNovaPrijava OR (dlgPrijave.PrvaSoba<>soba) then begin

      dmsql.query('select GOST.NAZIV from PREMESTITEV,PRIJAVA,GOST '+
                  'where PRIJAVA.PRIJAVLJEN = '+#39+'D'+#39+
                   ' and PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID '+
                   ' and PREMESTITEV.OBRAT_ID = PRIJAVA.OBRAT_ID '+
                   ' and PRIJAVA.GOST_ID = GOST.GOST_ID '+
                   ' and PREMESTITEV.OBRAT_ID = '+IntToStr(Globals.TekociObrat) +
                   ' and PREMESTITEV.VRSTA_STORITVE = 3 '+
                   ' and PREMESTITEV.STATUS = '+#39+'A'+#39+
                   ' and PREMESTITEV.PROSTOR_ID = '+IntToStr(Soba) +
                   ' order by PREMESTITEV.PRIJAVA_ID','DBRECEPC');
      if (not dmsql.Prazno) AND
         (dmsql.sql.fieldbyname('NAZIV').AsString <> '') then begin
        if Prevedi_prm then
          Tekst := PrevedenTekst('U sobi je gost  " ')+dmsql.sql.fieldbyname('NAZIV').AsString+PrevedenTekst(' " !  Dali dodam gosta?')
        else
          Tekst := PrevedenTekst('V sobi je gost  " ')+dmsql.sql.fieldbyname('NAZIV').AsString+PrevedenTekst(' " !  Priselitev?');
      end
      else begin
        if Prevedi_prm then
          Tekst := PrevedenTekst('Soba nije slobodna!  Dali dodam gosta?')
        else
          Tekst := PrevedenTekst('Soba ni prazna!  Priselitev?');
      end;

      if MessageDlg(Tekst,mtConfirmation,[mbYes,mbNo],0)=mrYes then
        Result:=True
      else
        Result:=False;
    end;

    if SobaJeNeuporabne then begin
      if Prevedi_prm then
        Tekst := 'Soba je neupotrebljiva! '
      else
        Tekst := 'Soba je neuporabna! ';

      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
      Result:=False;
    end;

    if Result AND (not dlgPrijave.FNovaPrijava) then begin
{------------------------------------------------------------
select GOST.NAZIV,PRIJAVA.DAT_PRI,PRIJAVA.DAT_ODH from PREMESTITEV,PRIJAVA,GOST
                  where PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID
                    and PREMESTITEV.OBRAT_ID = PRIJAVA.OBRAT_ID
                    and PRIJAVA.GOST_ID = GOST.GOST_ID
                    and PREMESTITEV.OBRAT_ID = 1001011
                    and PREMESTITEV.VRSTA_STORITVE = 3
                    and PREMESTITEV.PRIJAVLJEN ='D'
                    and PREMESTITEV.STATUS = 'A'
                    and PREMESTITEV.PROSTOR_ID = 1120
					and PREMESTITEV.DAT_KON >= to_date('18.02.2003','dd.mm.yyyy')
                   order by PREMESTITEV.PRIJAVA_ID
---------------------------------------------------------------                   }
      dmsql.query('select PREMESTITEV.DAT_KON from PREMESTITEV,PRIJAVA '+
                  'where PRIJAVA.PRIJAVLJEN = '+#39+'D'+#39+
                   ' and PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID '+
                   ' and PREMESTITEV.OBRAT_ID = PRIJAVA.OBRAT_ID '+
                   ' and PREMESTITEV.OBRAT_ID = '+IntToStr(Globals.TekociObrat) +
                   ' and PREMESTITEV.VRSTA_STORITVE = 3 '+
                   ' and PREMESTITEV.STATUS = '+#39+'A'+#39+
                   ' and PREMESTITEV.DAT_KON > '+FormatSQLDate(Date) +
                   ' and PREMESTITEV.PROSTOR_ID = '+IntToStr(Soba) +
                   ' order by PREMESTITEV.DAT_KON DESC','DBRECEPC');
      if (dmsql.Prazno) OR
         (dmsql.sql.fieldbyname('DAT_KON').AsDateTime < TekociOdhod) then begin

        if dmsql.sql.fieldbyname('DAT_KON').AsDateTime > TekociPrihod then
          OdDatuma := dmsql.sql.fieldbyname('DAT_KON').AsDateTime
        else
          OdDatuma := TekociPrihod;

        Result := Invert_Prosto(Globals.TekociObrat,0,Tip,Soba, 0,
                                {TekociPrihod}OdDatuma,TekociOdhod,
                                0, { operacija zasedanja }
                                1, { koliko oseb }
                                M_Z,
                                Napaka, Prosto_L);
      end;
    end;

  end

  else if (StatusS = 3) OR SobaJeNeuporabne then begin
    if Prevedi_prm then
      Tekst := 'Soba je neupotrebljiva! '
    else
      Tekst := 'Soba je neuporabna! ';

    MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
    Result:=False;
  end

  else begin
    Result:=True;

    if StatusS = 2 then begin
      if Prevedi_prm then
        Tekst := 'Soba nije oèišèena! Prijava gosta?'
      else
        Tekst := 'Soba ni oèišèena! Prijava gosta?';

      if MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrYes then
        Result:=True
      else
        Result:=False;
    end;

    if Result then   { RezervacijaSobe}
      if Soba <> dlgPrijave.RezervacijaSobe then
        Result := Invert_Prosto(Globals.TekociObrat,0,Tip,Soba, 0,
                                TekociPrihod,TekociOdhod,
                                0, { operacija zasedanja }
                                1, { koliko oseb }
                                M_Z,
                                Napaka, Prosto_L);
  end;

  if Result then begin
    dlgPrijave.PostaviStoritevNaSobo_ZaSostanovalca(Soba);
    dlgPrijave.Kontrola_DodLezezisce_PostaviPopust(Tip,Soba);
  end;

end;

procedure TdlgPrijave.PROSTOR_IDExit(Sender: TObject);
var Soba,err:integer;
    tip,status,nadstropje:integer;
    Tekst,Lega : string;

  procedure PoisciInPostaviStoritev;
  var
    Biv : LongInt;
  begin
    try
      dmSQL.Query('SELECT BIVANJE FROM PROSTOR WHERE OBRAT_ID='+inttostr(Globals.TekociObrat)+' AND PROSTOR_ID='+inttostr(Soba),'DBRECEPC');

      if (not dmSQL.Prazno) AND
         (dmSQL.SQL.FieldByName('BIVANJE').AsInteger<>0) then begin

        Biv := dmSQL.SQL.FieldByName('BIVANJE').AsInteger;

        storitev_id.text:=inttostr(Biv);
        storitev.text:=NazivStoritve(3,Biv);

        OsnovaBivanja := CenaStoritveNaDan(sifrapogodbe,Globals.TekociObrat,3,Biv,TekocaValuta,DatumCenika,Storitev_ai);

        CenaStoritve_B.text:=FormatFloat('##,###,##0.00',OsnovaBivanja);

        if (SifPrijavnina_prm<>0) AND (DefoltPrijavnina_prm=1) then
          cbPrijavnina.ItemIndex := 0;
      end;
    except
    end;
  end;

begin
  if not FTestiraj then Exit;

  Val(Prostor_id.text,Soba,err);
  if (ActiveControl=TIP_PROSTOR_ID) AND ((err<>0) OR (Soba=0)) then Exit;

  if err=0 then begin
    if SobaObstaja(Globals.TekociObrat,0,Soba,tip,status,nadstropje,Lega) then begin
      LegaSobe.Caption := Lega;
      if Tip_prostor_id.text='' then begin
        Tip_prostor_id.text:=inttostr(tip);
        Tipprostora.text:=NazivTipaSobe(tip);
        Prostor_id.text:=inttostr(soba);
        if not Priselitev(tip,soba) then begin
          dlgPrijave.Prostor_id.SetFocus;
          Prostor_id.SelectAll;
        end;
      end else begin
        if not(Tip_prostor_id.text=inttostr(tip)) then begin
          if Prevedi_prm then
            Tekst := 'Tip sobe ne odgovara! Dali odabrem drugi tip sobe?'
          else
            Tekst := 'Tip prostora ni ustrezen! Ali doloèim ustrezen tip?';

          if MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrYes then begin
            Tip_prostor_id.text:=inttostr(tip);
            Tipprostora.text:=NazivTipaSobe(tip);
            Prostor_id.text:=inttostr(soba);
            if not Priselitev(tip,soba) then begin
              dlgPrijave.Prostor_id.SetFocus;
              Prostor_id.SelectAll;
            end;
          end else begin
            Prostor_id.SetFocus;
            Prostor_id.SelectAll;
          end;
        end else if not Priselitev(tip,soba) then begin
                          dlgPrijave.Prostor_id.SetFocus;
                          Prostor_id.SelectAll;
                        end;
      end;

      if FNovaPrijava AND (ActiveControl<>Prostor_id) then
        PredlagajCenik(tip);

      if FNovaPrijava AND (ActiveControl<>Prostor_id) AND (storitev_id.text='') then
        PoisciInPostaviStoritev;
    end
    else begin
      if Prevedi_prm then
        Tekst := 'Broj sobe ne postoji!'
      else
        Tekst := 'Vnešena številka prostora ne obstaja!';

      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
      Prostor_id.SetFocus;
      Prostor_id.SelectAll;
    end;
  end else begin
      if Prevedi_prm then
        Tekst := 'Birani znaki nisu brojke!'
      else
        Tekst := 'Vnešeni znaki niso številke!';
      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
      Prostor_id.SetFocus;
      Prostor_id.SelectAll;
  end;
end;


function PrivilegijOK : boolean;
begin
  Result := true;

  if Prioriteta_prm then begin
    Result := false;

    if AppGlob.Privilegiji <> '' then
      Result := AppGlob.Privilegiji[1] = 'X'
  end;
end;

procedure TdlgPrijave.FormShow(Sender: TObject);
begin
  if grdDodatne.Visible then begin
    grdDodatne.Cells[1,0] := PrevedenTekst('Šifra');
    grdDodatne.Cells[2,0] := PrevedenTekst('Storitev');
    grdDodatne.Cells[3,0] := PrevedenTekst('Kolièina');
    grdDodatne.Cells[4,0] := PrevedenTekst('Cena');
    grdDodatne.Cells[5,0] := PrevedenTekst('Znesek');
    grdDodatne.Cells[6,0] := PrevedenTekst('Valuta');
    grdDodatne.Cells[7,0] := PrevedenTekst('Oblika');
    grdDodatne.Cells[8,0] := PrevedenTekst('Naèin obraèuna');
  end;

  if PrintObrazec_prm then
    Button1.Caption := PrevedenTekst('Prijavnica');


  IdiVen := false;
  Odkodiran := false;

  if (not ZahtevaDajatve2_prm) AND (SifPrijavnina_prm<>0) then begin
    Label27.Visible := false;
    cbPrijavnina.Visible := false;
  end;

  if PrijavaDodatno_prm then begin
    Panel8.Visible := FNovaPrijava;
    grdDodatne.Visible := false;
    dlgPrijave.Height := FormHeight;
//    dlgPrijave.Position := poScreenCenter;
  end;

  sqlCeniki.Close;
  sqlCeniki.paramByName('MaxPogCen').AsInteger:=MAX_POG_CENIK;
  sqlCeniki.paramByName('Obrat').AsInteger:=dmPrijave.tblPrijaveOBRAT_ID.AsInteger;
  sqlCeniki.paramByName('DatOd').AsDateTime:=dmPrijave.tblPrijaveDAT_PRI.value;
  sqlCeniki.paramByName('DatDo').AsDateTime:=dmPrijave.tblPrijaveDAT_ODH.value;
  sqlCeniki.Open;

  FKart_ai := 0;
  StatusBar.Panels[0].text:=PrevedenTekst('Obrat: ')+TekociNazivObrata;
  StatusBar.Panels[1].text:=PrevedenTekst('Receptor: ')+TekociNazivOsebe;
  if FNovaPrijava then begin
                    Button1.Visible := false;
                    Panel3.enabled:=True;
                    Rezervacija_id.enabled:=True;
                    Dat_pri.enabled:=False;
                    if KasnejsiPrihod then begin
                      Dat_pri.enabled:=true;
                      {dmPrijave.tblPrijave['DAT_PRI'] := null;}
                    end;
                    if Prevedi_prm then
                      prihodOd.Caption:=PrevedenTekst('Dolazak :')
                    else
                      prihodOd.Caption:=PrevedenTekst('Prihod :');
                    btn_ScanLista.enabled:=true;
                    TimerScan.Enabled := btn_ScanLista.enabled;
                    SpeedButton1.enabled:=True;
                    btnOk.Visible := false;
                    btnOK_vpis.Visible := true;
                    btnOK_ohrani.Visible := true;
                    btnOK_vpis_prijavnica.Visible := Recepcija_prm='BLED_GHT';

                    if (not ZahtevaDajatve2_prm) AND (SifPrijavnina_prm<>0) then begin
                      Label27.Visible := true;
                      Label27.Caption := PrevedenTekst('Prijavnina :');
                      cbPrijavnina.Visible := true;
                      cbPrijavnina.Left:=DAJATEV1_ID.Left;
                      cbPrijavnina.width:=DAJATEV1_ID.width;
                      cbPrijavnina.ItemIndex := DefoltPrijavnina_prm;
                    end;

                    zacetek;
                  end else begin
              //      if not KasnejsiPrihod then
              //        KasnejsiPrihod:=Recepcija_prm='DELFIN';

                    Panel3.enabled:=False;
                    lblF4.Visible := false;
                    lblF5.Visible := false;
                    btn_ScanLista.enabled:=false;
                    TimerScan.Enabled := btn_ScanLista.enabled;
                    lblF7.Visible := false;
                    Button1.Visible := HIT_GOST_prm OR PrintObrazec_prm;

             //       Rezervacija_id.enabled:=dlgPrijave.KasnejsiPrihod;

                    Dat_pri.enabled := not DnevneCene_prm;
                    if Prevedi_prm then
                      prihodOd.Caption:=PrevedenTekst('Selidba :')
                    else
                      prihodOd.Caption:=PrevedenTekst('Selitev :');
                    SpeedButton1.enabled:=False;
                    btnOk.Visible := true;
                    btnOK_vpis.Visible := false;
                    btnOK_ohrani.Visible := false;
                    btnOK_vpis_prijavnica.Visible := false;

                    Pripravipremestitev;
                    PripraviPodatkeOhranitve;

                    if izbranasoba=-9 then begin
                      {dlgPrijave.Refresh;}
//                      PripraviPodatkeOhranitve;
                      NovaPrijava:=true;

                      if dmprijave.tblprijave.State <> dsBrowse then
                        dmprijave.tblprijave.Cancel;
                      dmprijave.tblprijave.insert;

                      Panel3.enabled:=True;
                      Rezervacija_id.enabled:=True;
                      Dat_pri.enabled:=False;
                      if Prevedi_prm then
                        prihodOd.Caption:=PrevedenTekst('Dolazak :')
                      else
                        prihodOd.Caption:=PrevedenTekst('Prihod :');
                      SpeedButton1.enabled:=True;
                      btnOk.Visible := false;
                      btnOK_vpis.Visible := true;
                      btnOK_ohrani.Visible := true;
                      btnOK_vpis_prijavnica.Visible := Recepcija_prm='BLED_GHT';

                      zacetek;
                    end
                    else
                      dmKronologija.gdpr_gost(TekocaOseba, dmPrijave.tblPrijaveGost_id.AsFloat, 1, 'HIS', c_gdrp_gost_vpogled);

                  end;


  if cbPogodbaID.Visible then
    cbPogodbaID.Enabled := PrivilegijOK;

  POPUST_ID.ReadOnly := not PrivilegijOK;


  if HIT_GOST_prm then begin
    Edit1.ReadOnly := true;
    Edit2.ReadOnly := true;
    podatki1.ReadOnly := true;
  end;

  NoviVnosKK := (dmPrijave.tblPrijaveKK_1.AsString = '') AND
                (dmPrijave.tblPrijaveKK_2.AsString = '') AND
                (dmPrijave.tblPrijaveKK_VELJ.AsString = '');

//  dlgPrijave.WindowState:=wsMaximized;
  dlgPrijave.BorderIcons:=dlgPrijave.BorderIcons- [biMinimize];

//  LoadOpombe;
end;

procedure TdlgPrijave.STORITEV_IDKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var vrstastor,stor,ceni_ai,Valuta,TipPr:Longint;
    cena:Double;
begin
  vrstastor := 0; stor := 0;
  try
    TipPr:=strtoint(tip_prostor_id.text);
  except
    TipPr:=0;
  end;

  case key of
    VK_F2 : begin
              Key:=0;
              if IzberiStoritevCenika(3,         { 3 - BIVANJE }
                          SifraPogodbe,
                          Globals.TekociObrat,
                          TekocaValuta,
                          TipPr,
                          DatumCenika,true,
                          vrstastor,stor,Valuta,ceni_ai,cena) then begin
                if TekocaValuta<>Valuta then begin
                  TekocaValuta:=Valuta;
                  Valuta_id.text := IntToStr(TekocaValuta);
                end;
                storitev_id.text:=inttostr(stor);
                storitev.text:=NazivStoritve_Oblika(3,stor,OblikaPaketa,OdbitekNaDan);
                Storitev_ai:=ceni_ai;
                {CenaStoritve_B.text:=FormatFloat('##,###,##0.00',CenaStoritve(ceni_ai,TekocaValuta));}
                CenaStoritve_B.text:=FormatFloat('##,###,##0.00',Cena);
                ZnizanaCena_B.text:=FormatFloat('##,###,##0.00',CenaBivSPopustom(Cena));
                if SkrijPogodbeneCene(SifraPogodbe) then begin
                  CenaStoritve_B.Visible := false;
                  ov1.Visible := false;
                  ZnizanaCena_B.Visible := false;
                  ov4.Visible := false;
                end
                else begin
                  CenaStoritve_B.Visible := true;
                  ov1.Visible := true;
                  PostaviVidnostZnizaneCene;
                end;
                OsnovaBivanja:=OsnovnaCenaBivanja(Storitev_ai,TekocaValuta);
                DolociPostrezbo;
              end;
            end;
  end;
end;

procedure TdlgPrijave.DAJATEV1_IDKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var vrstastor,stor,ceni_ai,Valuta:Longint;
    cena:Double;
begin
  vrstastor := 0; stor := 0;
  case key of
    VK_F2 : begin
              Key:=0;
              if IzberiStoritevCenika(4,         { 4 - DAJATVE }
                          IND_CENIK{SifraPogodbe},
                          Globals.TekociObrat,
                          TekocaValutaTT, 0,
                          DatumCenika,false,
                          vrstastor,stor,Valuta,ceni_ai,cena) then begin

                dajatev1_id.text:=inttostr(stor);
                dajatev1.text:=NazivStoritve(4,stor);
                Dajatev1_ai:=ceni_ai;

                if TekocaValutaTT<>Valuta then begin
                  TekocaValutaTT:=Valuta;
                  ov2.caption:=OznakaValute(TekocaValutaTT);
                  ov3.caption:=ov2.caption;
                  {if not ValutaDajatveSIT_prm then
                    Valuta_id.text := IntToStr(TekocaValutaTT);}
                  Daj1Cena:=CenaStoritve(Dajatev1_ai,TekocaValutaTT);
                  CenaDajatve1.text:=FormatFloat('##,###,##0.00',Daj1Cena);

                  if dajatev2_id.Text<>''then begin
                    Daj2Cena:=CenaStoritve(Dajatev2_ai,TekocaValutaTT);
                    CenaDajatve2.text:=FormatFloat('##,###,##0.00',Daj2Cena);
                  end;
                end
                else begin
                  Daj1Cena:=CenaStoritve(Dajatev1_ai,TekocaValutaTT);
                  CenaDajatve1.text:=FormatFloat('##,###,##0.00',Daj1Cena);
                end;
              end;
            end;
  end;
end;

procedure TdlgPrijave.DAJATEV2_IDKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var vrstastor,stor,ceni_ai,Valuta:Longint;
    cena:Double;
begin
  vrstastor := 0; stor := 0;
  case key of
    VK_F2 : begin
              Key:=0;
              if IzberiStoritevCenika(4,         { 4 - DAJATVE }
                          IND_CENIK{SifraPogodbe},
                          Globals.TekociObrat,
                          TekocaValutaTT, 0,
                          DatumCenika,false,
                          vrstastor,stor,Valuta,ceni_ai,cena) then begin

                dajatev2_id.text:=inttostr(stor);
                dajatev2.text:=NazivStoritve(4,stor);
                Dajatev2_ai:=ceni_ai;

                if TekocaValutaTT<>Valuta then begin
                  TekocaValutaTT:=Valuta;
                  ov2.caption:=OznakaValute(TekocaValutaTT);
                  ov3.caption:=ov2.caption;
                  {if not ValutaDajatveSIT_prm then
                    Valuta_id.text := IntToStr(TekocaValuta);}
                  Daj2Cena:=CenaStoritve(Dajatev2_ai,TekocaValutaTT);
                  CenaDajatve2.text:=FormatFloat('##,###,##0.00',Daj2Cena);

                  if dajatev1_id.Text<>''then begin
                    Daj1Cena:=CenaStoritve(Dajatev1_ai,TekocaValutaTT);
                    CenaDajatve1.text:=FormatFloat('##,###,##0.00',Daj1Cena);
                  end;
                end
                else begin
                  Daj2Cena:=CenaStoritve(Dajatev2_ai,TekocaValutaTT);
                  CenaDajatve2.text:=FormatFloat('##,###,##0.00',Daj2Cena);
                end;
              end;
            end;
  end;
end;

function NovaPozicija(P_ID : LongInt)  : Integer;
begin
  Result := 1;
  dmSQL.Query('select Max(PREMESTITEV_ID) as POZICIJA from PREMESTITEV'+
              ' where PRIJAVA_ID='+IntToStr(P_ID), 'DBRECEPC');

  if (not dmSQL.Prazno) AND
     (dmSQL.SQL.FieldByName('POZICIJA').AsInteger<>0) then
    Result := dmSQL.SQL.FieldByName('POZICIJA').AsInteger + 1;
end;

function TdlgPrijave.PoisciOproscenOK : boolean;
begin
  Result := false;
  try
    if OproscenJeTG_TP_prm = 0 then
      dmsql.query('SELECT OPROSCEN FROM TIP_GOST WHERE TIP_GOST_ID='+IntToStr(DmPrijave.TblPrijaveTIP_GOST_ID.AsInteger),'DBRECEPC')
    else
      dmsql.query('SELECT OPROSCEN FROM TIP_PROGRAM WHERE TIP_PROGRAM_ID='+IntToStr(DmPrijave.TblPrijaveTIP_PROGRAM_ID.AsInteger),'DBRECEPC');

    if not dmsql.Prazno then
      Result := dmsql.sql.fieldbyname('OPROSCEN').AsString = '1';
  except
  end;
end;

// Igor 25.06.2013 >> ok
function TdlgPrijave.PrijavninaTG : integer;
var
  OK : boolean;
begin
  Result := 1;
  OK := false;
  try
    if (dmPrijave.tblPrijaveRezervacija_id.asinteger<>0) AND (Pogodba_id<>0) then begin
      dmsql.query(KonvertSQL.Prevedi_SQL(
                  'SELECT PRIJAVNINA FROM POGODBA '+
                  'WHERE POGODBA_ID='+IntToStr(Pogodba_id)),'DBRECEPC');
      if (not dmsql.Prazno) AND (dmsql.sql.fieldbyname('PRIJAVNINA').AsInteger>0) then begin
        Result := dmsql.sql.fieldbyname('PRIJAVNINA').AsInteger-1;
        OK := true;
      end;
    end;

    if not OK  then begin
      dmsql.query(KonvertSQL.Prevedi_SQL(
                  'SELECT PRIJAVNINA FROM TIP_GOST '+
                  'WHERE TIP_GOST_ID='+IntToStr(DmPrijave.TblPrijaveTIP_GOST_ID.AsInteger)),'DBRECEPC');

      if not dmsql.Prazno then
        Result := dmsql.sql.fieldbyname('PRIJAVNINA').AsInteger;
    end;
  except
  end;
end;
// Igor 25.06.2013 <<

function NacinObracunaStoritve(TG_ID : LongInt) : LongInt;
begin
  Result := 0;
  dmSQL.Query('select TIP_GOST.NAC_OBR_STORITEV from TIP_GOST'+
              ' where TIP_GOST.TIP_GOST_ID = '+IntToStr(TG_ID), 'DBRECEPC');

  if (not dmSQL.Prazno) then
    Result := dmSQL.SQL.FieldByName('NAC_OBR_STORITEV').AsInteger;
end;

function VpisStoritveGostuOK(PrijavaID,ObratID,ObracStor,Vrsta,Storitev,CenikAI : LongInt;
                             Kolicina, ValutaId : LongInt; CenaStor : Double;
                             Racun,Izvor,Receptor : LongInt) : boolean;
var
  Pozicija : LongInt;
  Sedaj : TDateTime;
  CenaStorSIT_str,CenaStorVLT_str : string;
begin
  Result := false;

  try
    Sedaj := Now;
    if ValutaId=VodilnaValuta_prm then begin
      str(CenaStor:16:5,CenaStorSIT_str);
      str(0,CenaStorVLT_str);
    end
    else begin
      str(0,CenaStorSIT_str);
      str(CenaStor:16:5,CenaStorVLT_str);
    end;
    Pozicija := NovaPozicija(PrijavaID);

    dmSQL.Exec('insert into PREMESTITEV '+
               '(PRIJAVA_ID,PREMESTITEV_ID,OBRAT_ID,STATUS,PRIJAVLJEN,IZPIS_DANE,NAC_OBR_STORITEV,'+
                'DAT_ZAC,DAT_KON,VRSTA_PROSTORA,VRSTA_STORITVE,STORITEV_ID,CENIK_AI,'+
                'KOLICINA,VALUTA_ID,CENA_SIT,CENA_VLT,POGODBA_ID,OSEBA_ID,RECEPTOR_ID) '+
               'values ('+IntToStr(PrijavaID)+','+
                          IntToStr(Pozicija)+','+
                          IntToStr(ObratID)+','+
                          #39+'N'+#39+',' + #39+'D'+#39+',' + '0' +','+
                          IntToStr(ObracStor)+','+
                          FormatSQLDateTime(Sedaj)+','+
                          FormatSQLDateTime(Sedaj)+','+
                         '0' +','+
                          IntToStr(Vrsta)+','+
                          IntToStr(Storitev)+','+
                          IntToStr(CenikAI)+','+
                          IntToStr(Kolicina)+','+
                          IntToStr(ValutaId)+','+
                          CenaStorSIT_str+','+
                          CenaStorVLT_str+','+
                          IntToStr(Racun)+','+
                          IntToStr(Izvor)+','+
                          IntToStr(Receptor)+')', 'DBRECEPC');
    Result := true;
  except
  end;
end;

procedure PrenesiTelefoneGostu(Soba : LongInt);
var
  Telefon,Cenik_ai,ObracStor : LongInt;
  I : Integer;
begin
  if (Recepcija_prm<>'ZDR_DOM') OR (dmprijave.tblPrijaveALI_ZASEDA_LEZ.AsString<>'D') then begin
    Telefon := dmCheckPTT.TelefonVSobi(Soba,Globals.TekociObrat);

    if Telefon <> 0 then begin

      with dmPremestitve do begin
        dsPrenosNPL.DataSet := sqlPTT_Sobe;

        sqlPTT_Sobe.Close;
        sqlPTT_Sobe.paramByName('Stor').AsInteger := SifraPTT_prm;
        sqlPTT_Sobe.paramByName('Tele').AsInteger := Telefon;
        sqlPTT_Sobe.paramByName('Datum').AsDateTime := Date;
        sqlPTT_Sobe.ParamByName('VValuta').AsInteger := VodilnaValuta_prm;
        sqlPTT_Sobe.ParamByName('Firma').AsInteger := Globals.FirmaObrat;
        sqlPTT_Sobe.Open;

        if not sqlPTT_Sobe.EOF then begin

          frmPrenos.grdPrenos.Columns[1].width := 88;
          frmPrenos.grdPrenos.Columns[2].Width := 0;
          frmPrenos.grdPrenos.Columns[7].Width := 0;
          if frmPrenos.PotrdiPrenos(2) then begin
            CenaStoritveNaDan(IND_CENIK,Globals.TekociObrat,Dodatne,SifraPTT_prm,VodilnaValuta_prm,DatumCenika, Cenik_ai);
            ObracStor := NacinObracunaStoritve(dmprijave.tblPrijaveTIP_GOST_ID.AsInteger);

            with frmPrenos.grdPrenos, frmPrenos.grdPrenos.datasource.dataset do begin
              if SelectedRows.Count > 0 then begin
                for I:= 0 to SelectedRows.Count-1 do begin
                  GotoBookmark(TBookmark(SelectedRows.items[i]));

                  VpisStoritveGostuOK(dmprijave.tblPrijavePRIJAVA_ID.AsInteger,Globals.TekociObrat,ObracStor,
                                      Dodatne,SifraPTT_prm,Cenik_ai,
                                      sqlPTT_Sobe.FieldByName('KOLIKO').AsInteger,
                                      sqlPTT_Sobe.FieldByName('VALUTA_ID').AsInteger,
                                      sqlPTT_Sobe.FieldByName('CENA').AsFloat,
                                      IND_CENIK,Globals.TekociObrat,TekocaOseba);

                  dmCheckPTT.OznaciStatusImpulza(sqlPTT_Sobe.FieldByName('CENIK_AI').AsInteger,
                                                 dmprijave.tblPrijavePRIJAVA_ID.AsInteger);
                end;
              end
              else begin
                sqlPTT_Sobe.First;
                while not sqlPTT_Sobe.EOF do begin
                  VpisStoritveGostuOK(dmprijave.tblPrijavePRIJAVA_ID.AsInteger,Globals.TekociObrat,ObracStor,
                                      Dodatne,SifraPTT_prm,Cenik_ai,
                                      sqlPTT_Sobe.FieldByName('KOLIKO').AsInteger,
                                      sqlPTT_Sobe.FieldByName('VALUTA_ID').AsInteger,
                                      sqlPTT_Sobe.FieldByName('CENA').AsFloat,
                                      IND_CENIK,Globals.TekociObrat,TekocaOseba);

                  dmCheckPTT.OznaciStatusImpulza(sqlPTT_Sobe.FieldByName('CENIK_AI').AsInteger,
                                                 dmprijave.tblPrijavePRIJAVA_ID.AsInteger);

                  sqlPTT_Sobe.Next;
                end;
              end;
            end;

          end;
          frmPrenos.grdPrenos.Columns[1].width := 60;
          frmPrenos.grdPrenos.Columns[2].Width := 60;
          frmPrenos.grdPrenos.Columns[7].Width := 70;
        end;

        sqlPTT_Sobe.Close;
      end;

    end;
  end;
end;

procedure PrenesiNeplacaneStorGosta;
var
  Pozicija,ObracStor : LongInt;
  I : Integer;
begin
  with dmPremestitve do begin
(*  ta stavek v Palace - poèasno delovanje; 13.03.2007 spremenjen
select GOST.NAZIV as ImeGosta, PREMESTITEV.VRSTA_STORITVE, PREMESTITEV.STORITEV_ID,
       STORITEV.NAZIV as Storitev, PREMESTITEV.DAT_ZAC,PREMESTITEV.DAT_KON,
       PREMESTITEV.KOLICINA, PREMESTITEV.CENA_SIT,
       PREMESTITEV.CENA_VLT, PREMESTITEV.VALUTA_ID,
       PREMESTITEV.PRIJAVA_ID, PREMESTITEV.PREMESTITEV_ID, PRIJAVA.GOST_ID,
       PREMESTITEV.OBRAT_ID, PREMESTITEV.CENIK_AI, PREMESTITEV.POGODBA_ID,
       PREMESTITEV.OBLIKA_STORITVE
from PREMESTITEV, PRIJAVA, GOST, STORITEV
where PREMESTITEV.PRIJAVA_ID=PRIJAVA.PRIJAVA_ID and
      PREMESTITEV.PRIJAVLJEN<>PRIJAVA.PRIJAVLJEN and
      PREMESTITEV.VRSTA_STORITVE>4 and
      PREMESTITEV.PRIJAVLJEN='D' and
      PREMESTITEV.RACUN_ID_PLACILO is null and
      ( ((PREMESTITEV.VRSTA_STORITVE=4 OR PREMESTITEV.OBLIKA_STORITVE=1) AND (PREMESTITEV.CENA_SIT<>0 or PREMESTITEV.CENA_VLT<>0) AND Trunc(PREMESTITEV.DAT_ZAC)<>Trunc(PREMESTITEV.DAT_KON) ) OR
        (PREMESTITEV.VRSTA_STORITVE>4 AND (PREMESTITEV.KOLICINA*PREMESTITEV.CENA_SIT<>0 or PREMESTITEV.KOLICINA*PREMESTITEV.CENA_VLT<>0) ) ) and
      PREMESTITEV.IZPIS_DANE = 0 and
      PRIJAVA.GOST_ID = GOST.GOST_ID and
      PREMESTITEV.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) and
      PREMESTITEV.STORITEV_ID = STORITEV.STORITEV_ID(+) and
      PRIJAVA.GOST_ID = :Gost and
      PRIJAVA.OBRAT_ID = :Obrat
order by PREMESTITEV.DAT_ZAC

  ta stavek v Èatežu - poèasno delovanje; 17.03.2010 spremenjen PREMESTITEV.OBRAT_ID=:Obrat
select GOST.NAZIV as ImeGosta,
       PREMESTITEV.VRSTA_STORITVE, PREMESTITEV.STORITEV_ID,
       STORITEV.NAZIV as Storitev, PREMESTITEV.DAT_ZAC,PREMESTITEV.DAT_KON,
       PREMESTITEV.KOLICINA, PREMESTITEV.CENA_SIT,
       PREMESTITEV.CENA_VLT, PREMESTITEV.VALUTA_ID,
       PREMESTITEV.PRIJAVA_ID, PREMESTITEV.PREMESTITEV_ID, PRIJAVA.GOST_ID,
       PREMESTITEV.OBRAT_ID, PREMESTITEV.CENIK_AI, PREMESTITEV.POGODBA_ID,
       PREMESTITEV.OBLIKA_STORITVE
from  GOST, STORITEV, PREMESTITEV, PRIJAVA
where PRIJAVA.GOST_ID = GOST.GOST_ID and
      PREMESTITEV.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) and
      PREMESTITEV.STORITEV_ID = STORITEV.STORITEV_ID(+) and
      ( ((PREMESTITEV.VRSTA_STORITVE=4 OR PREMESTITEV.OBLIKA_STORITVE=1) AND (PREMESTITEV.CENA_SIT<>0 or PREMESTITEV.CENA_VLT<>0) AND Trunc(PREMESTITEV.DAT_ZAC)<>Trunc(PREMESTITEV.DAT_KON) ) OR
        (PREMESTITEV.VRSTA_STORITVE>4 AND (PREMESTITEV.KOLICINA*PREMESTITEV.CENA_SIT<>0 or PREMESTITEV.KOLICINA*PREMESTITEV.CENA_VLT<>0) ) ) and
      PREMESTITEV.PRIJAVLJEN<>PRIJAVA.PRIJAVLJEN and
      PREMESTITEV.IZPIS_DANE = 0 and
      PREMESTITEV.RACUN_ID_PLACILO is null and
      PREMESTITEV.VRSTA_STORITVE>4 and
      PRIJAVA.OBRAT_ID = PREMESTITEV.OBRAT_ID and
      PRIJAVA.PRIJAVA_ID=PREMESTITEV.PRIJAVA_ID and
      PRIJAVA.PRIJAVLJEN = 'N' and
      PRIJAVA.OBRAT_ID = :Obrat and
      PRIJAVA.GOST_ID = :Gost
order by PREMESTITEV.DAT_ZAC
*)

// Igor 22.07.2013 >> ok
// obdela tudi TT
    dsPrenosNPL.DataSet := sqlPrenosNPL;
// Igor 22.07.2013 <<
    sqlPrenosNPL.Close;
    sqlPrenosNPL.paramByName('Gost').AsFloat := dmprijave.tblPrijaveGOST_ID.Value;
    sqlPrenosNPL.paramByName('Obrat').AsInteger := Globals.TekociObrat;
    sqlPrenosNPL.Open;

    if not sqlPrenosNPL.EOF then begin

     // with frmPrenos.grdPrenos, frmPrenos.grdPrenos.datasource.dataset do begin
     //   DisableControls;	{Disable hitrejše izvajanje}
     //   SelectAll;	        { Oznaèimo vse }
     //   EnableControls;	{ Re-enable grid }
     // end;

      frmPrenos.grdPrenos.Columns[1].width := 88;
      if frmPrenos.PotrdiPrenos(1) then begin
        ObracStor := NacinObracunaStoritve(dmprijave.tblPrijaveTIP_GOST_ID.AsInteger);

        with frmPrenos.grdPrenos, frmPrenos.grdPrenos.datasource.dataset do begin
          if SelectedRows.Count > 0 then begin
            for I:= 0 to SelectedRows.Count-1 do begin
              GotoBookmark(TBookmark(SelectedRows.items[i]));
              Pozicija := NovaPozicija(dmprijave.tblPrijavePRIJAVA_ID.AsInteger);

              dmsql.exec('UPDATE PREMESTITEV SET PRIJAVA_ID='+IntToStr(dmprijave.tblPrijavePRIJAVA_ID.AsInteger)+
                                              ', PREMESTITEV_ID='+IntToStr(Pozicija)+
                                              ', NAC_OBR_STORITEV='+IntToStr(ObracStor)+
                                              ', STATUS='+#39+'N'+#39+
                          ' WHERE PRIJAVA_ID='+IntToStr(sqlPrenosNPLPRIJAVA_ID.AsInteger)+
                            ' AND PREMESTITEV_ID='+IntToStr(sqlPrenosNPLPREMESTITEV_ID.AsInteger),'DBRECEPC');
            end;
          end
          else begin
            sqlPrenosNPL.First;
            while not sqlPrenosNPL.EOF do begin

              Pozicija := NovaPozicija(dmprijave.tblPrijavePRIJAVA_ID.AsInteger);

              dmsql.exec('UPDATE PREMESTITEV SET PRIJAVA_ID='+IntToStr(dmprijave.tblPrijavePRIJAVA_ID.AsInteger)+
                                              ', PREMESTITEV_ID='+IntToStr(Pozicija)+
                                              ', NAC_OBR_STORITEV='+IntToStr(ObracStor)+
                                              ', STATUS='+#39+'N'+#39+
                          ' WHERE PRIJAVA_ID='+IntToStr(sqlPrenosNPLPRIJAVA_ID.AsInteger)+
                            ' AND PREMESTITEV_ID='+IntToStr(sqlPrenosNPLPREMESTITEV_ID.AsInteger),'DBRECEPC');

              sqlPrenosNPL.Next;
            end;
          end;
        end;

      end;
      frmPrenos.grdPrenos.Columns[1].width := 60;
    end;
    sqlPrenosNPL.Close;
  end;
end;

procedure PodajPrenosRezerviraneStorGostu;
var
  Kontrola : integer;
begin
  with dmPremestitve do
    if dlgPrijave.FNovaPrijava then begin

//      if dlgPrijave.PrenesiDS_rez then Exit;

      if KontrolaKoristiStor_prm then begin
        Kontrola := 1;
        dmsql.query('select KOLIKO_OSEB, KORISTI_OSEB from REZERV_DOLOCILA '+
                    ' where REZERVACIJA_ID='+IntToStr(dmPrijave.tblPrijaveREZERVACIJA_ID.asinteger)+
                      ' and DOLOCILO_ID='+IntToStr(dmPrijave.tblPrijavePOSTAVKA_ID.asinteger),'DBRECEPC');
        if (not dmSQL.Prazno) then begin
          if (dmSQL.SQL.FieldByName('KORISTI_OSEB').AsInteger>=dmSQL.SQL.FieldByName('KOLIKO_OSEB').AsInteger) then
            Kontrola := 0
          else if (dmSQL.SQL.FieldByName('KORISTI_OSEB').AsInteger+1=dmSQL.SQL.FieldByName('KOLIKO_OSEB').AsInteger) then
            Kontrola := 2;
        end;
      end
      else
        Kontrola := 0;

      if Prijava_prikaz_DS_z_rezervacije_prm and (Kontrola = 0) then begin
        // SAVA 18.8.2026 -- ko je rezervacije izkorišèena, se DS veè ne knjižijo
        Exit;
      end;


//      dlgPrijave.PrenesiDS_rez := true;

    {  dsPrenosNPL.DataSet := sqlPrenosREZ;}
      sqlPrenosREZ_osn.Close;
      sqlPrenosREZ_osn.paramByName('Rez').AsInteger := dmPrijave.tblPrijaveREZERVACIJA_ID.asinteger;
      sqlPrenosREZ_osn.paramByName('Dol').AsInteger := dmPrijave.tblPrijavePOSTAVKA_ID.asinteger;
      if Recepcija_prm = 'PALACE' then
        sqlPrenosREZ_osn.paramByName('Samoplacnik').AsString := IntToStr(SifPlacSam_prm)
      else
        sqlPrenosREZ_osn.paramByName('Samoplacnik').AsString := '999';
      sqlPrenosREZ_osn.paramByName('Kontrola').AsInteger := Kontrola;

//      SifPrijavnina_prm,SifPrijavnina2_prm
// rezerv_storitve.KORISTI   !!!!!!

      sqlPrenosREZ_osn.Open;
      DmPremestitve.PolniRez;

      if not sqlPrenosREZ.EOF then begin

        {frmPrenos.grdPrenos.Columns[1].Width := 0;
        frmPrenos.grdPrenos.Columns[2].Width := 0;
        frmPrenos.grdPrenos.Columns[5].Width := 0;
        {sqlPrenosREZZNESEK.Visible := false;}

        if Prijava_prikaz_DS_z_rezervacije_prm or (Kontrola = 0) then begin
          if frmPrenosREZ.PotrdiPrenosREZ(3) then
            dlgPrijave.PrenesiDS_rez := true
          else
            dlgPrijave.PrenesiDS_rez := false;
        end
        else
          dlgPrijave.PrenesiDS_rez := true;  // prepri DS brez prikaja in vprašanja - Sava : 11.12.2025

        {frmPrenos.grdPrenos.Columns[1].width := 60;
        frmPrenos.grdPrenos.Columns[2].Width := 60;
        frmPrenos.grdPrenos.Columns[5].Width := 64;}
      end
      else begin
        sqlPrenosREZ_osn.Close;
        sqlPrenosREZ.Close;
      end;
    end;
end;

procedure PrenesiRezerviraneStorGostu(Pop_id : integer; Pop_proc : Double);
var
  Pozicija,ObracStor,Obracun : LongInt;
  P_id : integer;
  P_proc, Cena : Double;
  I, SM : Integer;
  OK : boolean;
  Obroki, Aktiv : string;
  NaDatum : TDateTime;

  procedure VpisStoritveGostu;
  var
    Cen_AI, Oblika, Iti : integer;
  begin
    with dmPremestitve do begin

(*      if (sqlPrenosREZPREMESTITEV_ID.AsInteger <> 0) OR {storitev vedno hotelska : CAS_NORM=1}
         (sqlPrenosREZVRSTA_STORITVE.AsInteger = Zdr_stor) OR
         (sqlPrenosREZVRSTA_STORITVE.AsInteger = Zdravstvo) then
        Obracun := 0
      else
        Obracun := ObracStor;   *)

      if (sqlPrenosREZPREMESTITEV_ID.AsInteger <> 0) then {storitev vedno hotelska : CAS_NORM=1}
        Obracun := 0
      else if sqlPrenosREZ['NAC_OBR_STORITEV'] = null then begin
        if (sqlPrenosREZVRSTA_STORITVE.AsInteger = Zdr_stor) OR
           (sqlPrenosREZVRSTA_STORITVE.AsInteger = Zdravstvo) then
          Obracun := 0
        else
          Obracun := ObracStor;
      end
      else
        Obracun := sqlPrenosREZNAC_OBR_STORITEV.AsInteger;

      PostaviStrMestoStoritve(Globals.TekociObrat,sqlPrenosREZVRSTA_STORITVE.AsInteger,sqlPrenosREZSTORITEV_ID.AsInteger, SM);
      if SM=0 then
        SM := Globals.TekociObrat;

      if sqlPrenosREZOBROKI.AsString<>'' then begin
        Obroki := sqlPrenosREZOBROKI.AsString;
      end
      else begin
        Obroki := '';
      end;

      if sqlPrenosREZDATUM.AsDateTime < Now then
        NaDatum := Now
      else
        NaDatum := sqlPrenosREZDATUM.AsDateTime + 0.5;


      if (sqlPrenosREZVRSTA_STORITVE.AsInteger = Paketi) AND (sqlPrenosREZOBLIKA_STORITVE.AsInteger=1) then begin

        P_id := Pop_id;
        P_proc := Pop_proc;

        Iti := 1;
        repeat
          Cena := CenaPaketa_OblikaStor(sqlPrenosREZPOGODBA_ID.AsInteger,
                                        sqlPrenosREZOBRAT_ID.AsInteger,
                                        sqlPrenosREZVRSTA_STORITVE.AsInteger,
                                        sqlPrenosREZSTORITEV_ID.AsInteger,
                                        sqlPrenosREZVALUTA_ID.AsInteger,
                                        1, Trunc(TekociPrihod),TekociOdhod,
                                        Cen_AI, Oblika);
          if sqlPrenosREZAG_POPUST_ODS.AsFloat <> 0 then
            Cena := Cena * (100-sqlPrenosREZAG_POPUST_ODS.AsFloat) / 100;
          Cena := Cena - (Cena*Pop_proc/100);

          TekocaPremestitev:=SteviloPremestitev(TekocaPrijava);
          DmPremestitve.ZapisiVPremestitve(0,0,0,0,0,sqlPrenosREZPOGODBA_ID.AsInteger,
                                           sqlPrenosREZVRSTA_STORITVE.AsInteger,
                                           sqlPrenosREZSTORITEV_ID.AsInteger,
                                           sqlPrenosREZCENIK_AI.AsInteger,
                                           Cena,
                                           0,0,
                                           'A',TekociPrihod,TekociOdhod,Obracun,
                                           1,P_id,P_proc,0,0,sqlPrenosREZVALUTA_ID.AsInteger,Obroki,'D', 0, SM,0,0,0,
                                           0,0,0);


          Cena := CenaPaketa_OblikaStor(sqlPrenosREZPOGODBA_ID.AsInteger,
                                        sqlPrenosREZOBRAT_ID.AsInteger,
                                        sqlPrenosREZVRSTA_STORITVE.AsInteger,
                                        sqlPrenosREZSTORITEV_ID.AsInteger,
                                        sqlPrenosREZVALUTA_ID.AsInteger,
                                        0, Trunc(TekociPrihod),TekociOdhod,
                                        Cen_AI, Oblika);
          if sqlPrenosREZAG_POPUST_ODS.AsFloat <> 0 then
            Cena := Cena * (100-sqlPrenosREZAG_POPUST_ODS.AsFloat) / 100;
          Cena := Cena - (Cena*Pop_proc/100);

          TekocaPremestitev:=SteviloPremestitev(TekocaPrijava);
          DmPremestitve.ZapisiVPremestitve(-1,0,0,0,0,sqlPrenosREZPOGODBA_ID.AsInteger,
                                           sqlPrenosREZVRSTA_STORITVE.AsInteger,
                                           sqlPrenosREZSTORITEV_ID.AsInteger,
                                           sqlPrenosREZCENIK_AI.AsInteger,
                                           Cena,
                                           1 {sqlPrenosREZKOLIKO.AsInteger},0,
                                           'N',NaDatum,NaDatum,Obracun,
                                           0,P_id,P_proc,0,0,sqlPrenosREZVALUTA_ID.AsInteger,Obroki,'D', 0, SM,0,0,0,
                                           0,0,0);

          Inc(Iti);
        until Iti > sqlPrenosREZKOLICINA.AsInteger;
      end
      else begin
        if sqlPrenosREZVRSTA_STORITVE.AsInteger = Paketi then begin
          Cena := CenaStoritveNaDan_Paket(sqlPrenosREZPOGODBA_ID.AsInteger,
                                          sqlPrenosREZOBRAT_ID.AsInteger,
                                          sqlPrenosREZVRSTA_STORITVE.AsInteger,
                                          sqlPrenosREZSTORITEV_ID.AsInteger,
                                          sqlPrenosREZVALUTA_ID.AsInteger,
                                          Trunc(TekociPrihod),TekociOdhod,
                                          Cen_AI, Oblika);
          if sqlPrenosREZAG_POPUST_ODS.AsFloat <> 0 then
            Cena := Cena * (100-sqlPrenosREZAG_POPUST_ODS.AsFloat) / 100;
        end
        else
          Cena := sqlPrenosREZCENA.AsFloat;

        if sqlPrenosREZVRSTA_STORITVE.AsInteger = Paketi {> 5} then begin
          P_id := Pop_id;
          P_proc := Pop_proc;
          Cena := Cena - (Cena*Pop_proc/100);
        end
        else begin
          P_id := 0;
          P_proc := 0;
        end;

        if sqlPrenosREZOBLIKA_STORITVE.AsInteger=1 then begin

          if sqlPrenosREZDATUM_DO.AsDateTime = TekociOdhod then
            Aktiv := 'A'
          else
            Aktiv := 'N';

          Iti := 1;
          repeat
            TekocaPremestitev:=SteviloPremestitev(TekocaPrijava);
            DmPremestitve.ZapisiVPremestitve(0,0,0,0,0,sqlPrenosREZPOGODBA_ID.AsInteger,
                                             sqlPrenosREZVRSTA_STORITVE.AsInteger,
                                             sqlPrenosREZSTORITEV_ID.AsInteger,
                                             sqlPrenosREZCENIK_AI.AsInteger,
                                             Cena,
                                             0,0,
                                             Aktiv,sqlPrenosREZDATUM.AsDateTime {TekociPrihod}, sqlPrenosREZDATUM_DO.AsDateTime {TekociOdhod},Obracun,
                                             1,P_id,P_proc,0,0,sqlPrenosREZVALUTA_ID.AsInteger,Obroki,'D', 0, SM,0,0,0,
                                             sqlPrenosREZKUHINJA_ID.AsInteger,sqlPrenosREZKUHINJA_ID_K.AsInteger,sqlPrenosREZKUHINJA_ID_V.AsInteger);
            Inc(Iti);
          until Iti > sqlPrenosREZKOLICINA.AsInteger;
        end
        else begin
          if sqlPrenosREZKOLICINA.AsInteger <> 0 then begin
            TekocaPremestitev:=SteviloPremestitev(TekocaPrijava);
            DmPremestitve.ZapisiVPremestitve(-1,0,0,0,0,sqlPrenosREZPOGODBA_ID.AsInteger,
                                             sqlPrenosREZVRSTA_STORITVE.AsInteger,
                                             sqlPrenosREZSTORITEV_ID.AsInteger,
                                             sqlPrenosREZCENIK_AI.AsInteger,
                                             Cena,
                                             sqlPrenosREZKOLICINA.AsInteger,0,
                                             'N',NaDatum,NaDatum,Obracun,
                                             0,P_id,P_proc,0,0,sqlPrenosREZVALUTA_ID.AsInteger,Obroki,'D', 0, SM,0,0,0,
                                             sqlPrenosREZKUHINJA_ID.AsInteger,sqlPrenosREZKUHINJA_ID_K.AsInteger,sqlPrenosREZKUHINJA_ID_V.AsInteger);
          end;
        end;
      end;

      PostaviKoristiStoritve(dmPrijave.tblPrijaveREZERVACIJA_ID.asinteger,
                             dmPrijave.tblPrijavePOSTAVKA_ID.asinteger,
                             sqlPrenosREZVRSTA_STORITVE.AsInteger,
                             sqlPrenosREZSTORITEV_ID.AsInteger,
                             sqlPrenosREZKOLICINA.AsInteger);
    end;
  end;

begin
  with dmPremestitve do begin
    OK := false;

    if sqlPrenosREZ.Active then
      OK := dlgPrijave.PrenesiDS_rez
    else begin
      {dsPrenosNPL.DataSet := sqlPrenosREZ;}
      sqlPrenosREZ_osn.Close;
      sqlPrenosREZ_osn.paramByName('Rez').AsInteger := dmPrijave.tblPrijaveREZERVACIJA_ID.asinteger;
      sqlPrenosREZ_osn.paramByName('Dol').AsInteger := dmPrijave.tblPrijavePOSTAVKA_ID.asinteger;
      sqlPrenosREZ_osn.Open;
      DmPremestitve.PolniRez;

      if not sqlPrenosREZ.EOF then begin

       // with frmPrenos.grdPrenos, frmPrenos.grdPrenos.datasource.dataset do begin
       //   DisableControls;	{Disable hitrejše izvajanje}
       //   SelectAll;	        { Oznaèimo vse }
       //   EnableControls;	{ Re-enable grid }
       // end;

        frmPrenos.grdPrenos.Columns[1].width := 0;
        frmPrenos.grdPrenos.Columns[2].Width := 0;
        frmPrenos.grdPrenos.Columns[5].Width := 0;
        if frmPrenos.PotrdiPrenos(3) then
          OK := true;
       end;
    end;

    if OK then begin
      ObracStor := NacinObracunaStoritve(dmprijave.tblPrijaveTIP_GOST_ID.AsInteger);

      with frmPrenosREZ.grdPrenos, frmPrenosREZ.grdPrenos.datasource.dataset do begin
        if SelectedRows.Count > 0 then begin
          for I:= 0 to SelectedRows.Count-1 do begin
            GotoBookmark(TBookmark(SelectedRows.items[i]));

            VpisStoritveGostu;

          end;
        end
        else begin
          sqlPrenosREZ.First;
          while not sqlPrenosREZ.EOF do begin

            VpisStoritveGostu;

            sqlPrenosREZ.Next;
          end;
        end;
      end;
    end;
    frmPrenos.grdPrenos.Columns[1].width := 60;
    frmPrenos.grdPrenos.Columns[2].Width := 60;
    frmPrenos.grdPrenos.Columns[5].Width := 64;
    sqlPrenosREZ_osn.Close;
    sqlPrenosREZ.Close;
  end;
end;


procedure TdlgPrijave.Obdelaj_DoplaciloSoba(Soba,Tip : Integer; Popust : double);
var
  Cenik_ai, ObracStor, Valuta, SifraDPL, SM : LongInt;
  AktualiCenik : Integer;
  Cena : Double;
  Aktivna:string;
  CD1,CD2 : TDateTime;

  function RazlicneCene : boolean;
  begin
    Result := false;

    sqlCene_stor.Close;
    sqlCene_stor.paramByName('PogId').AsInteger:=AktualiCenik;
    sqlCene_stor.paramByName('ObrId').AsInteger:=Tekociobrat;
    sqlCene_stor.ParamByName('VS').AsInteger := Dodatne;
    sqlCene_stor.ParamByName('Sid').AsInteger := SifraDPL;
    sqlCene_stor.ParamByName('ValId').AsInteger := Valuta;
    sqlCene_stor.paramByName('D_od').AsDateTime:=TekociPrihod;
    sqlCene_stor.paramByName('D_do').AsDateTime:=TekociOdhod;
    sqlCene_stor.Open;

    Result := sqlCene_stor.RowsAffected > 1;
  end;


  procedure Vpisi_Dolacilo_Gostu;
  begin
    dmsql.Query('select STORITEV_ID_DPL from TIP_PROSTOR where TIP_PROSTOR_ID='+IntToStr(Tip), 'DBRECEPC');
    if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('STORITEV_ID_DPL').AsInteger<>0) then begin
      SifraDPL := dmSQL.SQL.FieldByName('STORITEV_ID_DPL').AsInteger;

      dmSQL.Query('select PREMESTITEV_ID from PREMESTITEV '+
                  'where VRSTA_STORITVE = '+IntToStr(Dodatne)+
                   ' and STORITEV_ID = '+IntToStr(SifraDPL)+
                   ' and STATUS = '+#39+'A'+#39+
                   ' and PRIJAVA_ID = '+IntToStr(TekocaPrijava), 'DBRECEPC');

      if (dmSQL.Prazno) then begin
//        AktualiCenik := PostaviPrivzetiCenik(Globals.TekociObrat,IND_CENIK);

        if TekocaValuta = VodilnaValuta_prm then begin
          Valuta := VodilnaValuta_prm;
          AktualiCenik := dlgPrijave.Sifrapogodbe;
          Cena := CenaStoritveNaDan(AktualiCenik,Globals.TekociObrat,Dodatne,SifraDPL,Valuta,DatumCenika, Cenik_ai);

          if (Cenik_ai = 0) AND (AktualiCenik <> IND_CENIK) then begin
            AktualiCenik := IND_CENIK;
            Cena := CenaStoritveNaDan(AktualiCenik,Globals.TekociObrat,Dodatne,SifraDPL,Valuta,DatumCenika, Cenik_ai);
          end;

        end
        else begin
          Valuta := TekocaValuta;
          AktualiCenik := IND_CENIK;
          Cena := CenaStoritveNaDan(AktualiCenik,Globals.TekociObrat,Dodatne,SifraDPL,Valuta,DatumCenika, Cenik_ai);
          if Cena = 0 then begin
            Valuta := VodilnaValuta_prm;
            Cena := CenaStoritveNaDan(AktualiCenik,Globals.TekociObrat,Dodatne,SifraDPL,Valuta,DatumCenika, Cenik_ai);
          end;
        end;

        if Cenik_ai <> 0 then begin

//---
          if (Cena<>0) and RazlicneCene then begin

            sqlCene_stor.First;
            while not sqlCene_stor.Eof do begin

              Cena := sqlCene_storCENA.AsFloat;
              Cenik_ai := sqlCene_storCENIK_AI.AsInteger;

              if DoplacTP_NaOsebo_prm AND (Popust<>0) then
                Cena := Cena - (Cena*Popust/100);


              if sqlCene_storD_OD.AsDateTime < TekociPrihod then
                CD1 := TekociPrihod
              else
                CD1 := sqlCene_storD_OD.AsDateTime;

              if sqlCene_storD_DO.AsDateTime > TekociOdhod then
                CD2 := TekociOdhod
              else
                CD2 := sqlCene_storD_DO.AsDateTime;

              if (CD2<TekociOdhod) then
                Aktivna := 'N'
              else
                Aktivna := 'A';

              ObracStor := NacinObracunaStoritve(dmprijave.tblPrijaveTIP_GOST_ID.AsInteger);

              TekocaPremestitev:=SteviloPremestitev(TekocaPrijava);
              DmPremestitve.ZapisiVPremestitve(0,0,0,0,0,AktualiCenik,
                                               Dodatne, SifraDPL, Cenik_ai,Cena,
                                               0,0,Aktivna,
                                               CD1,CD2,ObracStor,
                                               1,0,0,0,0,Valuta,'','D', 0, Globals.TekociObrat,0,0,0, 0,0,0);

              sqlCene_stor.Next;
            end;

          end
          else begin
            if DoplacTP_NaOsebo_prm AND (Popust<>0) then
              Cena := Cena - (Cena*Popust/100);

            ObracStor := NacinObracunaStoritve(dmprijave.tblPrijaveTIP_GOST_ID.AsInteger);

            {PostaviStrMestoStoritve(Globals.TekociObrat,Dodatne, SifraDPL, SM);
            if SM=0 then
              SM := Globals.TekociObrat;}

            TekocaPremestitev:=SteviloPremestitev(TekocaPrijava);
            DmPremestitve.ZapisiVPremestitve(0,0,0,0,0,AktualiCenik,
                                             Dodatne, SifraDPL, Cenik_ai,Cena,
                                             0,0,'A',
                                             TekociPrihod,TekociOdhod,ObracStor,
                                             1,0,0,0,0,Valuta,'','D', 0, Globals.TekociObrat,0,0,0, 0,0,0);
          end;
          sqlCene_stor.Close;
//---
//          if DoplacTP_NaOsebo_prm AND (Popust<>0) then
//            Cena := Cena - (Cena*Popust/100);
//
//          ObracStor := NacinObracunaStoritve(dmprijave.tblPrijaveTIP_GOST_ID.AsInteger);
//
//          {PostaviStrMestoStoritve(Globals.TekociObrat,Dodatne, SifraDPL, SM);
//          if SM=0 then
//            SM := Globals.TekociObrat;}
//
//          TekocaPremestitev:=SteviloPremestitev(TekocaPrijava);
//          DmPremestitve.ZapisiVPremestitve(0,0,0,0,0,AktualiCenik,
//                                           Dodatne, SifraDPL, Cenik_ai,Cena,
//                                           0,0,'A',
//                                           TekociPrihod,TekociOdhod,ObracStor,
//                                           1,0,0,0,0,Valuta,'','D', 0, Globals.TekociObrat,0,0,0, 0,0,0);
        end;
      end;
    end;
  end;

begin
  if DoplacTP_NaOsebo_prm then
    Vpisi_Dolacilo_Gostu

  else begin
    dmsql.Query('select PRIJAVA_ID from PREMESTITEV '+
                'where PREMESTITEV.OBRAT_ID = '+IntToStr(Globals.TekociObrat) +
                 ' and PREMESTITEV.VRSTA_STORITVE = 3 '+
                 ' and PREMESTITEV.PRIJAVLJEN = '+#39+'D'+#39+
                 ' and PREMESTITEV.STATUS = '+#39+'A'+#39+
                 ' and PREMESTITEV.PROSTOR_ID = '+IntToStr(Soba) +
                 ' and PRIJAVA_ID <> '+IntToStr(TekocaPrijava), 'DBRECEPC');

    if dmSQL.Prazno then
      Vpisi_Dolacilo_Gostu;
  end;
end;

procedure TdlgPrijave.Obdelaj_KampStopnico(TipP,Soba : Integer; novi : boolean; DatumOd : TDateTime);
var
  Sql1:TFDQuery;
  StGostov, Stor_Stopnica,
  Stor_PrviGost, Prijava_PrviGost,
  StorAi_PrviGost, Pogodba_PrviGost,
  Valuta_PrviGost, Jezik_PrviGost, PopustId_PrviGost : Integer;
  OsnCena,CenaBivanja,CenaDodStor,Procent, PopustOds_PrviGost, AgPopust_PrviGost : Double;
  Obroki_PrviGost : string;
  stevecKolicine,Pop_Id, NaDan : integer;
  EnDan:boolean;

  function SteviloGostovVSobi : Integer;
  begin
    Result := 0;
    dmsql.Query('select count(1) as CNT from PREMESTITEV,PRIJAVA,GOST '+
                'where PRIJAVA.GOST_ID = GOST.GOST_ID '+
                 ' and Sign(Trunc(SysDate) - GOST.DAT_ROJSTVA  - (4 * 365)) = 1 '+
                 ' and PREMESTITEV.OBRAT_ID = PRIJAVA.OBRAT_ID '+
                 ' and PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID '+
                 ' and PREMESTITEV.OBRAT_ID = '+IntToStr(Globals.TekociObrat) +
                 ' and PREMESTITEV.VRSTA_STORITVE = 3 '+
                 ' and PREMESTITEV.PRIJAVLJEN = '+#39+'D'+#39+
                 ' and PREMESTITEV.STATUS = '+#39+'A'+#39+
                 ' and PREMESTITEV.PROSTOR_ID = '+IntToStr(Soba), 'DBRECEPC');

    {dmsql.Query('select count(1) as CNT from PREMESTITEV '+
                'where PREMESTITEV.OBRAT_ID = '+IntToStr(Globals.TekociObrat) +
                 ' and PREMESTITEV.VRSTA_STORITVE = 3 '+
                 ' and PREMESTITEV.PRIJAVLJEN = '+#39+'D'+#39+
                 ' and PREMESTITEV.STATUS = '+#39+'A'+#39+
                 ' and PREMESTITEV.PROSTOR_ID = '+IntToStr(Soba), 'DBRECEPC');
                 {' and PRIJAVA_ID <> '+IntToStr(TekocaPrijava), 'DBRECEPC');}

    if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('CNT').AsInteger <> 0) then
      Result := dmSQL.SQL.FieldByName('CNT').AsInteger;
  end;

  function StoritevZaStGostov(T_P, StGostov : Integer) : Integer;
  begin
    Result := 0;

    dmsql.Query('select STORITEV.STORITEV_ID from STORITEV, TIP_PROSTOR_STORITEV '+
                'where TIP_PROSTOR_STORITEV.STORITEV_ID = STORITEV.STORITEV_ID '+
                 ' and TIP_PROSTOR_STORITEV.TIP_PROSTOR_ID = '+IntToStr(T_P) +
                 ' and STORITEV.CENA_NA_SOBO <> 0 and STORITEV.VRSTA_STORITVE=3 '+
                 ' and STORITEV.PLANSKA_CENA <= '+IntToStr(StGostov) +
                 ' and STORITEV.MINIMALNACENA >= '+IntToStr(StGostov), 'DBRECEPC');

    if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('STORITEV_ID').AsInteger <> 0) then
      Result := dmSQL.SQL.FieldByName('STORITEV_ID').AsInteger;

   { else begin

      dmsql.Query('select STORITEV_ID from STORITEV '+
                  'where CENA_NA_SOBO <> 0 and VRSTA_STORITVE=3 '+
                   ' and PLANSKA_CENA <= '+IntToStr(StGostov) +
                   ' and MINIMALNACENA >= '+IntToStr(StGostov), 'DBRECEPC');

      if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('STORITEV_ID').AsInteger <> 0) then
        Result := dmSQL.SQL.FieldByName('STORITEV_ID').AsInteger;

    end; }
  end;

  function StoritevPrvegaGosta : Integer;
  begin
    Result := 0;
    dmsql.Query('select PREMESTITEV.PRIJAVA_ID, PREMESTITEV.STORITEV_ID,PREMESTITEV.CENIK_AI,'+
                       'PREMESTITEV.POGODBA_ID, PREMESTITEV.JEZIKOVNA_SKUPINA, PREMESTITEV.VALUTA_ID,'+
	               'PREMESTITEV.POPUST_ID, PREMESTITEV.POPUST_ODS, PREMESTITEV.AG_POPUST_ODS,'+
                       'PREMESTITEV.OBROKI, PREMESTITEV.DAT_KON, STORITEV.CENA_NA_SOBO '+
                ' from PREMESTITEV, STORITEV '+
                'where PREMESTITEV.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE'+
                 ' and PREMESTITEV.STORITEV_ID = STORITEV.STORITEV_ID'+
                 ' and PREMESTITEV.OBRAT_ID = '+IntToStr(Globals.TekociObrat) +
                 ' and PREMESTITEV.VRSTA_STORITVE = 3 '+
                 ' and PREMESTITEV.PRIJAVLJEN = '+#39+'D'+#39+
                 ' and PREMESTITEV.STATUS = '+#39+'A'+#39+
                 ' and PREMESTITEV.PROSTOR_ID = '+IntToStr(Soba) +
                 ' and STORITEV.CENA_NA_SOBO = 1 '+
                 ' and STORITEV.MINIMALNACENA <> 0 and STORITEV.PLANSKA_CENA <> 0 '+
                ' order by PRIJAVA_ID', 'DBRECEPC');

    if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('STORITEV_ID').AsInteger <> 0) then begin
      Result := dmSQL.SQL.FieldByName('STORITEV_ID').AsInteger;

      Prijava_PrviGost := dmSQL.SQL.FieldByName('PRIJAVA_ID').AsInteger;
      StorAi_PrviGost := dmSQL.SQL.FieldByName('CENIK_AI').AsInteger;
      Pogodba_PrviGost := dmSQL.SQL.FieldByName('POGODBA_ID').AsInteger;
      Valuta_PrviGost := dmSQL.SQL.FieldByName('VALUTA_ID').AsInteger;
      Jezik_PrviGost := dmSQL.SQL.FieldByName('JEZIKOVNA_SKUPINA').AsInteger;
      PopustId_PrviGost := dmSQL.SQL.FieldByName('POPUST_ID').AsInteger;
      PopustOds_PrviGost := dmSQL.SQL.FieldByName('POPUST_ODS').AsFloat;
      AgPopust_PrviGost := dmSQL.SQL.FieldByName('AG_POPUST_ODS').AsFloat;
      Obroki_PrviGost := dmSQL.SQL.FieldByName('OBROKI').AsString;
      TekociOdhod := dmSQL.SQL.FieldByName('DAT_KON').AsDateTime;
    end;
  end;

  procedure ZamenjajStoriterPrvemuGostu(Stor1, Stor2 : integer);
  var
    Iti, SM : Integer;
  begin
    {Odstranimo premestitve planirane naprej}
    TekocaPrijava := Prijava_PrviGost;
    TekocaPremestitev:=SteviloPremestitev(TekocaPrijava);
    DatumCenika  := DatumAktualnegaCenika(Globals.TekociObrat);
    DatumObracuna:=Trunc(DatumZadnjegaObracuna(Globals.TekociObrat));

    TekociPrihod := DatumOd;

    BrisiStatusB(Prijava_PrviGost);

    BrisiDodatneStoritve(Prijava_PrviGost,StorAi_PrviGost,trunc(TekociPrihod)+1);


    {Premestitve z statusom A priredimo Dat_kon in status èe je potrebno}
    if trunc(TekociPrihod)<=DatumObracuna
      then dmsql.exec('UPDATE PREMESTITEV SET DAT_KON='+FormatSQLDate(TekociPrihod)+
                           ', STATUS='+#39+'N'+#39+
                      ' WHERE PRIJAVA_ID='+IntToStr(Prijava_PrviGost)+
                        ' AND VRSTA_STORITVE = 3 ' +
                        ' AND STATUS='+#39+'A'+#39,'DBRECEPC')
      else dmsql.exec('UPDATE PREMESTITEV SET DAT_KON='+FormatSQLDate(TekociPrihod)+
                      ' WHERE PRIJAVA_ID='+IntToStr(Prijava_PrviGost)+
                        ' AND VRSTA_STORITVE = 3 ' +
                        ' AND STATUS='+#39+'A'+#39,'DBRECEPC');


    OsnCena := CenaStoritveNaDan(Pogodba_PrviGost,Globals.TekociObrat,3,Stor_Stopnica,Valuta_PrviGost,DatumCenika,StorAi_PrviGost);
    CenaBivanja:=OsnovnaCenaBivanja(StorAi_PrviGost,Valuta_PrviGost);
    NazivStoritve_Oblika(3,Stor_Stopnica,OblikaPaketa,OdbitekNaDan);
    DolocisteviloPaketov(false);

  {  Zapis Bivanja }
    if trunc(TekociPrihod)<=DatumObracuna
      then DmPremestitve.ZapisiVPremestitve(0,0,TipP,Soba,Jezik_PrviGost,Pogodba_PrviGost,3,Stor_Stopnica,StorAi_PrviGost,
                                            CenaSPopustom(CenaBivanja,PopustOds_PrviGost,AgPopust_PrviGost),0,0,'A',TekociPrihod,TekociOdhod,skupinskinacinobracuna,0,PopustId_PrviGost,PopustOds_PrviGost,0,AgPopust_PrviGost,Valuta_PrviGost,
                                            Obroki_PrviGost,'D', 0,Globals.TekociObrat,0,0,0, 0,0,0)
      else DmPremestitve.ZapisiVPremestitve(0,0,TipP,Soba,Jezik_PrviGost,Pogodba_PrviGost,3,Stor_Stopnica,StorAi_PrviGost,
                                            CenaSPopustom(CenaBivanja,PopustOds_PrviGost,AgPopust_PrviGost),0,0,'B',TekociPrihod,TekociOdhod,skupinskinacinobracuna,0,PopustId_PrviGost,PopustOds_PrviGost,0,AgPopust_PrviGost,Valuta_PrviGost,
                                            Obroki_PrviGost,'D', 0,Globals.TekociObrat,0,0,0, 0,0,0);

  {  Zapis Dodatnih in zdravstvenih storitev èe se je storitev ali valuta spremenila}

    Sql1:=TFDQuery.create(Self);
    Sql1.Sql.clear;
    Sql1.sql.Add('SELECT VRSTA_STORITVE,STORITEV_ID,KOLICINA,IZPIS_DANE,SES_CENIK_AI,DOVOLJEN_POPUST FROM CENIK_SEST WHERE (CENIK_AI='+
                  IntToStr(StorAi_PrviGost)+') AND (VRSTA_STORITVE>4)');
    sql1.ConnectionName:='DBRECEPC';
    sql1.Open;

    while not(sql1.EOF) do begin
      CenaDodStor:=CenaSestavine(sql1.fieldbyname('SES_CENIK_AI').AsInteger,Valuta_PrviGost);
      stevecKolicine:=0;

      if (sql1.fieldbyname('DOVOLJEN_POPUST').AsInteger = 1) then begin     {ni dovoljen popust}
        Pop_Id := 0;
        Procent := 0;
      end
      else begin
        Pop_Id := PopustId_PrviGost;
        Procent := PopustOds_PrviGost;
      end;

      PostaviStrMestoStoritve(Globals.TekociObrat,sql1.fieldbyname('VRSTA_STORITVE').asinteger,sql1.fieldbyname('STORITEV_ID').asinteger, SM);
      if SM=0 then
        SM := Globals.TekociObrat;

      EnDan := false; {Odbitek_prm AND ((Trunc(TekociOdhod)-Trunc(PrviPrihod))=1) AND (OdbitekNaDan<>1);}

      while not(stevecKolicine=strtoint(kolicina.text))do begin

        if (sql1.fieldbyname('KOLICINA').asinteger=1)and (Dni>1) and
           ( (sql1.fieldbyname('VRSTA_STORITVE').asinteger=6) OR {èe je ena zdravstvena}
             ((sql1.fieldbyname('VRSTA_STORITVE').asinteger=5)AND(CenaDodStor=0)) )
            then begin
              if sql1.fieldbyname('VRSTA_STORITVE').asinteger=6 then
                NaDan := DmPremestitve.NaTretjiDan(Fdolzinapaketa)
              else
                NaDan := Fdolzinapaketa;
              DmPremestitve.ZapisiVPremestitve(NaDan,0,TipP,Soba,Jezik_PrviGost,Pogodba_PrviGost,
                            sql1.fieldbyname('VRSTA_STORITVE').asinteger,
                            sql1.fieldbyname('STORITEV_ID').asinteger,
                            sql1.fieldbyname('SES_CENIK_AI').AsInteger,
                            CenaSPopustom(CenaDodStor,Procent,AgPopust_PrviGost),
                            (sql1.fieldbyname('KOLICINA').asinteger),
                            sql1.fieldbyname('IZPIS_DANE').AsInteger,'N',
                            {TekociPrihod+((steveckolicine)*FdolzinaPaketa),TekociOdhod,}
                            TekociPrihod+((steveckolicine)*Fdolzinapaketa),
                            TekociOdhod-((strtoint(kolicina.text)-steveckolicine-1)*Fdolzinapaketa),
                            skupinskinacinobracuna,0,Pop_Id,Procent,0,AgPopust_PrviGost,Valuta_PrviGost,'','D', StorAi_PrviGost,SM,0,0,0, 0,0,0);
            end
            else begin
              if not (Odbitek_prm AND (CenaDodStor=0) AND EnDan) then
                DmPremestitve.ZapisiVPremestitve(0,0,TipP,Soba,Jezik_PrviGost,Pogodba_PrviGost,
                              sql1.fieldbyname('VRSTA_STORITVE').asinteger,
                              sql1.fieldbyname('STORITEV_ID').asinteger,
                              sql1.fieldbyname('SES_CENIK_AI').AsInteger,
                              CenaSPopustom(CenaDodStor,Procent,AgPopust_PrviGost),
                              (sql1.fieldbyname('KOLICINA').asinteger),
                              sql1.fieldbyname('IZPIS_DANE').AsInteger,'N',
                              {TekociPrihod+((steveckolicine)*FdolzinaPaketa),TekociOdhod,}
                              TekociPrihod+((steveckolicine)*Fdolzinapaketa),
                              TekociOdhod-((strtoint(kolicina.text)-steveckolicine-1)*Fdolzinapaketa),
                              skupinskinacinobracuna,0,Pop_Id,Procent,0,AgPopust_PrviGost,Valuta_PrviGost,'','D', StorAi_PrviGost,SM,0,0,0, 0,0,0);
            end;
        stevecKolicine:=StevecKolicine+1;
      end;

      if (OstaneDni>0) AND (sql1.fieldbyname('KOLICINA').asinteger=1) AND (Dni>1) AND (OblikaPaketa=1) AND
         (sql1.fieldbyname('VRSTA_STORITVE').asinteger=5) AND (CenaDodStor=0) then begin

        {  ???
        CenaDodStor := DolociPovpCenoPribitka(Globals.TekociObrat,StorAi_PrviGost,
                                              sql1.fieldbyname('VRSTA_STORITVE').asinteger,
                                              sql1.fieldbyname('STORITEV_ID').asinteger,
                                              Valuta_PrviGost,Fdolzinapaketa,TekociPrihod);}
        for Iti:=1 to OstaneDni do
                DmPremestitve.ZapisiVPremestitve(0,0,TipP,Soba,Jezik_PrviGost,Pogodba_PrviGost,
                              sql1.fieldbyname('VRSTA_STORITVE').asinteger,
                              sql1.fieldbyname('STORITEV_ID').asinteger,
                              sql1.fieldbyname('SES_CENIK_AI').AsInteger,
                              CenaSPopustom(CenaDodStor,Procent,AgPopust_PrviGost),
                              (sql1.fieldbyname('KOLICINA').asinteger),
                              sql1.fieldbyname('IZPIS_DANE').AsInteger,'N',
                              {TekociPrihod+((steveckolicine)*FdolzinaPaketa),TekociOdhod,}
                              TekociPrihod+((steveckolicine)*Fdolzinapaketa) + (Iti-1),
                              TekociOdhod-((strtoint(kolicina.text)-steveckolicine-1)*Fdolzinapaketa) + (Iti-1),
                              skupinskinacinobracuna,0,Pop_Id,Procent,0,AgPopust_PrviGost,Valuta_PrviGost,'','D', StorAi_PrviGost,SM,0,0,0, 0,0,0);
      end;

      sql1.next;
    end;
    sql1.free;
  end;

begin
  StGostov := SteviloGostovVSobi;

  if (novi AND (StGostov = KampStopnica_prm)) {4} OR
     ((not novi) AND (StGostov = KampStopnica_prm-1)) {3} then begin

    Stor_Stopnica := StoritevZaStGostov(TipP, StGostov);
    Stor_PrviGost := StoritevPrvegaGosta;

    if (Stor_Stopnica<>0) AND (Stor_PrviGost<>0) AND (Stor_Stopnica<>Stor_PrviGost) then
      ZamenjajStoriterPrvemuGostu(Stor_PrviGost, Stor_Stopnica);

  end;
end;

procedure Obdelaj_SU(Soba,Tip,Cenik : Integer; novi : boolean);
var
  Cenik_ai, ObracStor, Valuta, SifraSU : LongInt;
  Cena : Double;
  PrijId,PremId : LongInt;

  procedure PodajCeno_SU;
  begin
    { cena iz podanega cenika }
    if TekocaValuta = VodilnaValuta_prm then begin
      Valuta := VodilnaValuta_prm;
      Cena := CenaStoritveNaDan(Cenik,Globals.TekociObrat,Dodatne,SifraSU,Valuta,DatumCenika, Cenik_ai);
    end
    else begin
      Valuta := TekocaValuta;
      Cena := CenaStoritveNaDan(Cenik,Globals.TekociObrat,Dodatne,SifraSU,Valuta,DatumCenika, Cenik_ai);
      if Cena = 0 then begin
        Valuta := VodilnaValuta_prm;
        Cena := CenaStoritveNaDan(Cenik,Globals.TekociObrat,Dodatne,SifraSU,Valuta,DatumCenika, Cenik_ai);
      end;
    end;

    if Cena = 0 then begin
      { cena iz podanega cenika je 0 --> išèemo iz IND_CENIK }
      if TekocaValuta = VodilnaValuta_prm then begin
        Valuta := VodilnaValuta_prm;
        Cena := CenaStoritveNaDan(IND_CENIK,Globals.TekociObrat,Dodatne,SifraSU,Valuta,DatumCenika, Cenik_ai);
      end
      else begin
        Valuta := TekocaValuta;
        Cena := CenaStoritveNaDan(IND_CENIK,Globals.TekociObrat,Dodatne,SifraSU,Valuta,DatumCenika, Cenik_ai);
        if Cena = 0 then begin
          Valuta := VodilnaValuta_prm;
          Cena := CenaStoritveNaDan(IND_CENIK,Globals.TekociObrat,Dodatne,SifraSU,Valuta,DatumCenika, Cenik_ai);
        end;
      end;
    end;
  end;

  procedure Vpisi_SU_Gostu;
  begin
   { dmsql.Query('select SU.STORITEV_ID '+
                'from PREMESTITEV,STORITEV S, STORITEV SU '+
                'where PREMESTITEV.VRSTA_STORITVE = S.VRSTA_STORITVE '+
                 ' and PREMESTITEV.STORITEV_ID = S.STORITEV_ID '+
                 ' and PREMESTITEV.VRSTA_STORITVE = 3 '+
                 ' and PREMESTITEV.STATUS = '+#39+'A'+#39+
                 ' and PREMESTITEV.PRIJAVA_ID = '+IntToStr(TekocaPrijava) +
                 ' and S.TARIFA_ID = SU.TARIFA_ID '+
                 ' and SU.VRSTA_STORITVE = 5 '+
                 ' and SU.STORITEV_ID in ('+IntToStr(Sif_SU_prm)+','+IntToStr(Sif_SU_0_prm)+')', 'DBRECEPC');
    if not dmSQL.Prazno then
      SifraSU := dmSQL.SQL.FieldByName('STORITEV_ID').AsInteger
    else }

    dmsql.Query('select STORITEV_ID_SU from TIP_PROSTOR where TIP_PROSTOR_ID='+IntToStr(Tip), 'DBRECEPC');
    if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('STORITEV_ID_SU').AsInteger>0) then begin
      SifraSU := dmSQL.SQL.FieldByName('STORITEV_ID_SU').AsInteger;

      PodajCeno_SU;
      if Cena=0 then begin
        SifraSU := Sif_SU_prm;
        PodajCeno_SU;
      end;
    end
    else if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('STORITEV_ID_SU').AsInteger<0) then begin
      Exit;
    end
    else begin
      SifraSU := Sif_SU_prm;
      PodajCeno_SU;
    end;


    dmSQL.Query('select PREMESTITEV_ID,DAT_ZAC,RACUN_ID_PLACILO from PREMESTITEV '+
                'where VRSTA_STORITVE = '+IntToStr(Dodatne)+
                 ' and STORITEV_ID = '+IntToStr(SifraSU)+
                 ' and STATUS = '+#39+'A'+#39+
                 ' and PRIJAVA_ID = '+IntToStr(TekocaPrijava), 'DBRECEPC');

    if (dmSQL.Prazno) then begin
      if dmPrijave.tblPrijaveALI_ZASEDA_LEZ.asstring='N' then begin

        ObracStor := NacinObracunaStoritve(dmprijave.tblPrijaveTIP_GOST_ID.AsInteger);

        TekocaPremestitev:=SteviloPremestitev(TekocaPrijava);
        DmPremestitve.ZapisiVPremestitve(0,0,0,0,0,IND_CENIK,
                                         Dodatne, SifraSU, Cenik_ai,CenaSPopustom(Cena,0,dlgPrijave.AgPopust),
                                         0,0,'A',
                                         TekociPrihod,TekociOdhod,ObracStor,
                                         1,0,0,0,dlgPrijave.AgPopust,Valuta,'','D', 0,Globals.TekociObrat,0,0,0, 0,0,0);
      end;
    end
    else begin
      if (dmPrijave.tblPrijaveALI_ZASEDA_LEZ.asstring='D') AND (dmSQL.SQL.FieldByName('RACUN_ID_PLACILO').AsInteger=0) then begin
        PremId := dmSQL.SQL.FieldByName('PREMESTITEV_ID').AsInteger;

        if Trunc(dmSQL.SQL.FieldByName('DAT_ZAC').AsDateTime) >= Trunc(TekociPrihod) then
          dmSQL.Exec('delete from PREMESTITEV '+
                           'where PRIJAVA_ID='+IntToStr(TekocaPrijava)+
                            ' and PREMESTITEV_ID='+IntToStr(PremId),'DBRECEPC')
        else
          dmsql.exec('UPDATE PREMESTITEV SET DAT_KON='+FormatSQLDate(TekociPrihod)+
                                          ', STATUS='+#39+'N'+#39+
                           'where PRIJAVA_ID='+IntToStr(TekocaPrijava)+
                            ' and PREMESTITEV_ID='+IntToStr(PremId),'DBRECEPC');
      end;
    end;
  end;

  procedure BrisiAliKrajsaj_SU_Gostu;
  begin
   { dmsql.Query('select SU.STORITEV_ID '+
                'from PREMESTITEV,STORITEV S, STORITEV SU '+
                'where PREMESTITEV.VRSTA_STORITVE = S.VRSTA_STORITVE '+
                 ' and PREMESTITEV.STORITEV_ID = S.STORITEV_ID '+
                 ' and PREMESTITEV.VRSTA_STORITVE = 3 '+
                 ' and PREMESTITEV.STATUS = '+#39+'A'+#39+
                 ' and PREMESTITEV.PRIJAVA_ID = '+IntToStr(PrijId) +
                 ' and S.TARIFA_ID = SU.TARIFA_ID '+
                 ' and SU.VRSTA_STORITVE = 5 '+
                 ' and SU.STORITEV_ID in ('+IntToStr(Sif_SU_prm)+','+IntToStr(Sif_SU_0_prm)+')', 'DBRECEPC');
    if not dmSQL.Prazno then
      SifraSU := dmSQL.SQL.FieldByName('STORITEV_ID').AsInteger
    else }

    dmsql.Query('select STORITEV_ID_SU from TIP_PROSTOR where TIP_PROSTOR_ID='+IntToStr(Tip), 'DBRECEPC');
    if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('STORITEV_ID_SU').AsInteger>0) then begin
      SifraSU := dmSQL.SQL.FieldByName('STORITEV_ID_SU').AsInteger;

      PodajCeno_SU;
      if Cena=0 then
        SifraSU := Sif_SU_prm;
    end
    else if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('STORITEV_ID_SU').AsInteger<0) then begin
      Exit;
    end
    else
      SifraSU := Sif_SU_prm;


    dmSQL.Query('select PREMESTITEV_ID,DAT_ZAC,RACUN_ID_PLACILO from PREMESTITEV '+
                'where VRSTA_STORITVE = '+IntToStr(Dodatne)+
                 ' and STORITEV_ID = '+IntToStr(SifraSU)+
                 ' and STATUS = '+#39+'A'+#39+
                 ' and PRIJAVA_ID = '+IntToStr(PrijId), 'DBRECEPC');

    if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('RACUN_ID_PLACILO').AsInteger=0)  then begin
      PremId := dmSQL.SQL.FieldByName('PREMESTITEV_ID').AsInteger;

      if Trunc(dmSQL.SQL.FieldByName('DAT_ZAC').AsDateTime) >= Trunc(TekociPrihod) then
        dmSQL.Exec('delete from PREMESTITEV '+
                         'where PRIJAVA_ID='+IntToStr(PrijId)+
                          ' and PREMESTITEV_ID='+IntToStr(PremId),'DBRECEPC')
      else
        dmsql.exec('UPDATE PREMESTITEV SET DAT_KON='+FormatSQLDate(TekociPrihod)+
                                        ', STATUS='+#39+'N'+#39+
                         'where PRIJAVA_ID='+IntToStr(PrijId)+
                          ' and PREMESTITEV_ID='+IntToStr(PremId),'DBRECEPC');

    end;
  end;

begin
  dmsql.Query('select PRIJAVA_ID from PREMESTITEV '+
              'where PREMESTITEV.OBRAT_ID = '+IntToStr(Globals.TekociObrat) +
               ' and PREMESTITEV.VRSTA_STORITVE = 3 '+
               ' and PREMESTITEV.PRIJAVLJEN = '+#39+'D'+#39+
               ' and PREMESTITEV.STATUS = '+#39+'A'+#39+
               ' and PREMESTITEV.PROSTOR_ID = '+IntToStr(Soba) +
               ' and PRIJAVA_ID <> '+IntToStr(TekocaPrijava), 'DBRECEPC');

  if dmSQL.Prazno then begin
    if novi then
      Vpisi_SU_Gostu
    else begin
      PrijId := TekocaPrijava;
      BrisiAliKrajsaj_SU_Gostu;
    end;
  end
  else begin
    if novi then begin
      PrijId := dmSQL.SQL.FieldByName('PRIJAVA_ID').AsInteger;
      BrisiAliKrajsaj_SU_Gostu;
    end;
  end;
end;


procedure PrenesiDoplaciloNadstandard(Storitev,TipProstor : integer);
var
  Cenik_ai, ObracStor, Valuta : LongInt;
  Cena : Double;
begin
  if dlgPrijave.PoisciOproscenOK AND
     ( (Sif_Stor_Doplac_prm=0) OR
       ((Sif_Stor_Doplac_prm<>0) AND (Storitev=Sif_Stor_Doplac_prm)) ) AND
     ( (Sif_TP_NeDoplac_prm=0) OR
       ((Sif_TP_NeDoplac_prm<>0) AND (TipProstor<>Sif_TP_NeDoplac_prm)) ) then begin

    dmSQL.Query('select PREMESTITEV_ID from PREMESTITEV '+
                'where VRSTA_STORITVE = '+IntToStr(Dodatne)+
                 ' and STORITEV_ID = '+IntToStr(Sif_Doplacilo_prm)+
                 ' and STATUS = '+#39+'A'+#39+
                 ' and PRIJAVA_ID = '+IntToStr(TekocaPrijava), 'DBRECEPC');

    if (dmSQL.Prazno) then begin
        if TekocaValuta = VodilnaValuta_prm then begin
          Valuta := VodilnaValuta_prm;
          Cena := CenaStoritveNaDan(IND_CENIK,Globals.TekociObrat,Dodatne,Sif_Doplacilo_prm,Valuta,DatumCenika, Cenik_ai);
        end
        else begin
          Valuta := TekocaValuta;
          Cena := CenaStoritveNaDan(IND_CENIK,Globals.TekociObrat,Dodatne,Sif_Doplacilo_prm,Valuta,DatumCenika, Cenik_ai);
          if Cena = 0 then begin
            Valuta := VodilnaValuta_prm;
            Cena := CenaStoritveNaDan(IND_CENIK,Globals.TekociObrat,Dodatne,Sif_Doplacilo_prm,Valuta,DatumCenika, Cenik_ai);
          end;
        end;

        if Cena <> 0 then begin
          ObracStor := NacinObracunaStoritve(dmprijave.tblPrijaveTIP_GOST_ID.AsInteger);

          TekocaPremestitev:=SteviloPremestitev(TekocaPrijava);
          DmPremestitve.ZapisiVPremestitve(0,0,0,0,0,IND_CENIK,
                                           Dodatne, Sif_Doplacilo_prm, Cenik_ai,Cena,
                                           0,0,'A',
                                           TekociPrihod,TekociOdhod,ObracStor,
                                           1,0,0,0,0,Valuta,'','D', 0,Globals.TekociObrat,0,0,0, 0,0,0);
        end;
    end;
  end;
end;

procedure PrenesiZdravstvoTipPrograma;
var
  SifraZ_paketa,SifraW_paketa, Cenik_ai, ObracStor, Valuta, SM : LongInt;
  Cena : Double;

  procedure ZapisiStoritev(Vrsta, Sifra : integer);
  begin
    dmSQL.Query('select PREMESTITEV_ID from PREMESTITEV '+
                'where VRSTA_STORITVE = '+IntToStr(Vrsta)+
                 ' and STORITEV_ID = '+IntToStr(Sifra)+
                 ' and PRIJAVA_ID = '+IntToStr(TekocaPrijava), 'DBRECEPC');

    if (dmSQL.Prazno) {OR (dmSQL.SQL.FieldByName('PREMESTITEV_ID').AsInteger <> 0)} then begin

      if dlgPrijave.SifraPogodbe<>IND_CENIK then begin
        if TekocaValuta = VodilnaValuta_prm then begin
          Valuta := VodilnaValuta_prm;
          Cena := CenaStoritveNaDan(dlgPrijave.SifraPogodbe,Globals.TekociObrat,Vrsta,Sifra,Valuta,DatumCenika, Cenik_ai);
          if Cena = 0 then begin
            Valuta := TekocaValuta;
            Cena := CenaStoritveNaDan(dlgPrijave.SifraPogodbe,Globals.TekociObrat,Vrsta,Sifra,Valuta,DatumCenika, Cenik_ai);
          end;
        end
        else begin
          Valuta := TekocaValuta;
          Cena := CenaStoritveNaDan(dlgPrijave.SifraPogodbe,Globals.TekociObrat,Vrsta,Sifra,Valuta,DatumCenika, Cenik_ai);
          if Cena = 0 then begin
            Valuta := VodilnaValuta_prm;
            Cena := CenaStoritveNaDan(dlgPrijave.SifraPogodbe,Globals.TekociObrat,Vrsta,Sifra,Valuta,DatumCenika, Cenik_ai);
          end;
        end;
      end;

      if Cena=0 then begin
        if TekocaValuta = VodilnaValuta_prm then begin
          Valuta := VodilnaValuta_prm;
          Cena := CenaStoritveNaDan(IND_CENIK,Globals.TekociObrat,Vrsta,Sifra,Valuta,DatumCenika, Cenik_ai);
        end
        else begin
          Valuta := TekocaValuta;
          Cena := CenaStoritveNaDan(IND_CENIK,Globals.TekociObrat,Vrsta,Sifra,Valuta,DatumCenika, Cenik_ai);
          if Cena = 0 then begin
            Valuta := VodilnaValuta_prm;
            Cena := CenaStoritveNaDan(IND_CENIK,Globals.TekociObrat,Vrsta,Sifra,Valuta,DatumCenika, Cenik_ai);
          end;
        end;
      end;


      PostaviStrMestoStoritve(Globals.TekociObrat,Vrsta,Sifra, SM);
      if SM=0 then
        SM := Globals.TekociObrat;

      {ObracStor := NacinObracunaStoritve(dmprijave.tblPrijaveTIP_GOST_ID.AsInteger);}
      ObracStor := 0;

      TekocaPremestitev:=SteviloPremestitev(TekocaPrijava);
      DmPremestitve.ZapisiVPremestitve(3,0,0,0,0,IND_CENIK,
                                       Vrsta,Sifra, Cenik_ai,
                                       Cena, 1,0,'N',
                                       TekociPrihod,TekociOdhod,ObracStor,
                                       0,0,0,0,0,Valuta,'','D', 0, SM,0,0,0, 0,0,0);
    end;
  end;

begin
  SifraZ_paketa := 0;
  SifraW_paketa := 0;
  Cena := 0;
  Cenik_ai := 0;
  Valuta := VodilnaValuta_prm;

  dmSQL.Query('select STORITEV_ID_ZDR,STORITEV_ID_WEL from TIP_PROGRAM '+
              ' where TIP_PROGRAM_ID = '+IntToStr(dmPrijave.tblPrijaveTIP_PROGRAM_ID.AsInteger), 'DBRECEPC');

  if (not dmSQL.Prazno) AND
     ((dmSQL.SQL.FieldByName('STORITEV_ID_ZDR').AsInteger <> 0) OR
      (dmSQL.SQL.FieldByName('STORITEV_ID_WEL').AsInteger <> 0)) then begin
    SifraZ_paketa := dmSQL.SQL.FieldByName('STORITEV_ID_ZDR').AsInteger;
    SifraW_paketa := dmSQL.SQL.FieldByName('STORITEV_ID_WEL').AsInteger;
  end;

  if SifraZ_paketa <> 0 then
    ZapisiStoritev(Zdr_stor, SifraZ_paketa);

  if SifraW_paketa <> 0 then
    ZapisiStoritev(Zdr_stor1, SifraW_paketa);

end;

procedure PrenesiChipKarticoGostu(Vpisi : boolean; ID, Sifra : integer);
var
  Cenik_ai, ObracStor, Valuta : LongInt;
  Cena : Double;
  Tekst : string;
begin
  if PisiVingCard_prm OR PisiMetra_prm OR PisiVCVision_prm OR PisiSALTO_prm OR PisiRFID_prm OR PisiInhova_prm OR PisiDataPan_prm OR PisiProTrade_prm OR PisiOrbitaLock_prm OR
     PisiOnity_prm OR PisiGantner_prm OR PisiKonica_prm then begin

    if not Vpisi then begin
      if ID = 1 then begin
        if Prevedi_prm then
          Tekst := 'Potvrdi upis dodatne usluge "Chip kartica" gostu!'
        else
          Tekst := 'Potrdi vpis dodatne storitve "Chip kartica" gostu?';
      end
      else begin
        if Prevedi_prm then
          Tekst := 'Potvrdi upis dodatne usluge "Chip kartica 2" gostu!'
        else
          Tekst := 'Potrdi vpis dodatne storitve "Chip kartica 2" gostu?';
      end;

      Vpisi := MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrYes;
    end;

    if not Vpisi then Exit;

    {if TekocaValuta = VodilnaValuta_prm then begin}
      Valuta := VodilnaValuta_prm;
      Cena := CenaStoritveNaDan(IND_CENIK,Globals.TekociObrat,Dodatne,Sifra,Valuta,DatumCenika, Cenik_ai);
    {end
    else begin
      Valuta := TekocaValuta;
      Cena := CenaStoritveNaDan(IND_CENIK,Globals.TekociObrat,Zdr_stor,SifraZ_paketa,Valuta,DatumCenika, Cenik_ai);
      if Cena = 0 then begin
        Valuta := VodilnaValuta_prm;
        Cena := CenaStoritveNaDan(IND_CENIK,Globals.TekociObrat,Zdr_stor,SifraZ_paketa,Valuta,DatumCenika, Cenik_ai);
      end;
    end;}


    ObracStor := NacinObracunaStoritve(dmprijave.tblPrijaveTIP_GOST_ID.AsInteger);
    {ObracStor := 0;}

    TekocaPremestitev:=SteviloPremestitev(TekocaPrijava);
    DmPremestitve.ZapisiVPremestitve(-1,0,0,0,0,IND_CENIK,
                                     Dodatne, Sifra, Cenik_ai,
                                     Cena, 1,0,'N',
                                     Now,Now,ObracStor,
                                     0,0,0,0,0,Valuta,'','D', 0,Globals.TekociObrat,0,0,0, 0,0,0);
  end;
end;

procedure PrenesiKavcijoGostu(ID, Sifra : integer);
var
  Cenik_ai, ObracStor, Valuta : LongInt;
  Cena : Double;
  Tekst : string;
  OK : boolean;
begin
  if ID = 1 then begin
    if Prevedi_prm then
      Tekst := 'Potvrdi upis dodatne usluge "Kavcija" gostu!'
    else
      Tekst := 'Potrdi vpis dodatne storitve "Kavcija" gostu?';
  end
  else begin
    if Prevedi_prm then
      Tekst := 'Potvrdi upis dodatne usluge "Kavcija 2" gostu!'
    else
      Tekst := 'Potrdi vpis dodatne storitve "Kavcija 2" gostu?';
  end;

  OK := MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrYes;

  if not OK then Exit;

  {if TekocaValuta = VodilnaValuta_prm then begin}
    Valuta := VodilnaValuta_prm;
    Cena := CenaStoritveNaDan(IND_CENIK,Globals.TekociObrat,Dodatne,Sifra,Valuta,DatumCenika, Cenik_ai);
  {end
  else begin
    Valuta := TekocaValuta;
    Cena := CenaStoritveNaDan(IND_CENIK,Globals.TekociObrat,Zdr_stor,SifraZ_paketa,Valuta,DatumCenika, Cenik_ai);
    if Cena = 0 then begin
      Valuta := VodilnaValuta_prm;
      Cena := CenaStoritveNaDan(IND_CENIK,Globals.TekociObrat,Zdr_stor,SifraZ_paketa,Valuta,DatumCenika, Cenik_ai);
    end;
  end;}


  ObracStor := NacinObracunaStoritve(dmprijave.tblPrijaveTIP_GOST_ID.AsInteger);
  {ObracStor := 0;}

  TekocaPremestitev:=SteviloPremestitev(TekocaPrijava);
  DmPremestitve.ZapisiVPremestitve(-1,0,0,0,0,IND_CENIK,
                                   Dodatne, Sifra, Cenik_ai,
                                   Cena, 1,0,'N',
                                   Now,Now,ObracStor,
                                   0,0,0,0,0,Valuta,'','D', 0,Globals.TekociObrat,0,0,0, 0,0,0);
end;

procedure PrenesiPrijavnino(Popust : double; Starost : integer);
var
  SifPrij, Cenik_ai, ObracStor, Valuta : LongInt;
  Cena : Double;
  Hour, Min, Sec, MSec: Word;
  Cena_str : string;
  Params4 : array[0..3] of Variant;
  CenaOk : boolean;
begin
  CenaOk := false;
  DecodeTime(Now, Hour, Min, Sec, MSec);

  if (SifPrijavnina2_prm <> 0) AND (Hour > UraPrijavnina_prm) then
    SifPrij := SifPrijavnina2_prm
  else begin
    SifPrij := SifPrijavnina_prm;


    Params4[0] := Date;
    Params4[1] := IND_CENIK;
    Params4[2] := Globals.TekociObrat;
    Params4[3] := Starost;

    dmSQL.QueryPrm(
          'select S.STORITEV_ID, CVR.CENA, C.CENIK_AI '+
           ' from CENIK C '+
                ' inner join STORITEV S on S.STORITEV_ID = C.STORITEV_ID '+
                                     ' and S.VRSTA_STORITVE = C.VRSTA_STORITVE '+
                                     ' and S.PRIJAVNINA is not null '+
                                     ' and S.MAX_POPUST = 0 '+
               ' inner join CENIK_VR CVR on CVR.SES_CENIK_AI = C.CENIK_AI '+
           ' where C.VRSTA_STORITVE=5 '+
             ' and :Datum between C.DAT_VELJ_OD AND C.DAT_VELJ_DO '+
             ' and C.POGODBA_ID = :Pogodba_id '+
             ' and C.OBRAT_ID = :Obrat_id '+
             ' and :Star between S.PLANSKA_CENA and S.MINIMALNACENA ', 'DBRECEPC', Params4);

    if (not dmSQL.Prazno) AND (dmsql.sql.fieldbyname('STORITEV_ID').AsInteger<>0) then begin
      SifPrij := dmsql.sql.fieldbyname('STORITEV_ID').AsInteger;
      Cena := dmsql.sql.fieldbyname('CENA').AsFloat;
      Cenik_ai := dmsql.sql.fieldbyname('CENIK_AI').AsInteger;
      Valuta := TekocaValuta;
      CenaOk := true;
    end;
  end;

  dmSQL.Query('select PREMESTITEV_ID from PREMESTITEV '+
              'where VRSTA_STORITVE = '+IntToStr(Dodatne)+
               ' and STORITEV_ID = '+IntToStr(SifPrij)+
               ' and PRIJAVA_ID = '+IntToStr(TekocaPrijava), 'DBRECEPC');

  if (dmSQL.Prazno) then begin

      if not CenaOk then begin
        Valuta := TekocaValuta;
        Cena := CenaStoritveNaDan(IND_CENIK,Globals.TekociObrat,Dodatne,SifPrij,Valuta,DatumCenika, Cenik_ai);
        if Cena = 0 then begin
          Valuta := VodilnaValuta_prm;
          Cena := CenaStoritveNaDan(IND_CENIK,Globals.TekociObrat,Dodatne,SifPrij,Valuta,DatumCenika, Cenik_ai);
        end;
      end;

      if (dmPrijave.tblPrijaveRezervacija_id.asinteger<>0) AND (CenaPrijavnina_old_prm<>0) AND (DatumPrijavnina_old_prm<>0) AND (DatumPrijavnina_old_prm<=Date) then begin

         dmSQL.Query('select DATUM_CREATE from REZERV_DOLOCILA '+
              'where REZERVACIJA_ID = '+IntToStr(dmPrijave.tblPrijaveRezervacija_id.asinteger) +
               ' and DOLOCILO_ID = '+IntToStr(dmPrijave.tblPrijavePOSTAVKA_ID.asinteger), 'DBRECEPC');
         if (not dmSQL.Prazno) AND (dmsql.sql.fieldbyname('DATUM_CREATE').AsDateTime<=DatumPrijavnina_old_prm) then
           Cena := CenaPrijavnina_old_prm;
      end;


      if (SifPrijavnina2_prm <> 0) { moravci - kamp }  AND (Popust<>0) then
        Cena := Cena - (Cena*Popust/100);


    if (NacinObracunaStoritve(dmprijave.tblPrijaveTIP_GOST_ID.AsInteger) = 1) AND (dlgPrijave.ObracunPrij_rez = 1) then
      ObracStor := 1
    else
      ObracStor := 0;

    TekocaPremestitev:=SteviloPremestitev(TekocaPrijava);
    DmPremestitve.ZapisiVPremestitve(-1,0,0,0,0,IND_CENIK,
                                     Dodatne, SifPrij, Cenik_ai,
                                     Cena, 1,0,'N',
                                     Now,Now,ObracStor,
                                     0,0,0,0,0,Valuta,'','D', 0,Globals.TekociObrat,0,0,0, 0,0,0);

// Prijavnina vkljuèena v ceno bivanja
    if (Cena<>0) AND (dmPrijave.tblPrijaveRezervacija_id.asinteger<>0) AND (dlgPrijave.Pogodba_id<>0) then begin

      dmsql.query('select TT_V_CENI, PRIJAVNINA_V_CENI from POGODBA '+
                  'where POGODBA_ID = '+IntToStr(dlgPrijave.Pogodba_id),'DBRECEPC');

      if (not dmsql.Prazno) AND (dmsql.sql.fieldbyname('PRIJAVNINA_V_CENI').AsInteger=1) then begin

          str(Cena:15:5,Cena_str);
          dmsql.exec('UPDATE PREMESTITEV SET CENA_SIT=CENA_SIT-'+Cena_str+
                      ' WHERE PRIJAVA_ID='+IntToStr(TekocaPrijava)+
                        ' AND VRSTA_STORITVE = 3 ' +
                        ' AND STATUS='+#39+'A'+#39,'DBRECEPC');

      end;
    end;

  end;
end;

procedure TdlgPrijave.PostaviPorociloZaKuhinjo;
var
  Z,K,V, Z1,K1,V1, ZZ,KK,VV,
  SifraZ,SifraK,SifraV:Integer;
  Prvi_Z,Prvi_K,Prvi_V:Integer;
  PrviFlambe : integer;
  PrihOK,OdhOK : boolean;
  Rez_id, Dol_id : integer;
begin
  DolociObrokeStoritve(Storitev_ai,Z,K,V,SifraZ,SifraK,SifraV);

  if (not FNovaPrijava) then begin
    Z1 := StrToInt(copy(PrviObroki,1,1));
    K1 := StrToInt(copy(PrviObroki,2,1));
    V1 := StrToInt(copy(PrviObroki,3,1));
    Rez_id := 0;
    Dol_id := 0;
  end
  else begin
    Z1 := 0; K1 := 0; V1 := 0;
    Rez_id := dmprijave.tblPrijaveREZERVACIJA_ID.AsInteger;
    Dol_id := dmprijave.tblPrijavePOSTAVKA_ID.AsInteger;
  end;

  ZZ := StrToInt(copy(dmPremestitve.ObrokiOdIndeksa(cbObroki.ItemIndex),1,1));
  KK := StrToInt(copy(dmPremestitve.ObrokiOdIndeksa(cbObroki.ItemIndex),2,1));
  VV := StrToInt(copy(dmPremestitve.ObrokiOdIndeksa(cbObroki.ItemIndex),3,1));

  Z := ZZ; K := KK; V := VV;

  PrihOK := false;
  OdhOK  := false;

  if not FNovaPrijava then begin
    dmSql.query('SELECT DIETA,DIETA_ID,FLAMBE,STORITEV_ID_Z,STORITEV_ID_K,STORITEV_ID_V  FROM PRIJAVA_OBROKI '+
                'WHERE OBRAT_ID='+inttostr(Globals.TekociObrat)+
                 ' AND DATUM='+FormatSQLDate(dmprijave.tblPrijaveDAT_PRI.value)+
                 ' AND PRIJAVA_ID='+IntToStr(dmprijave.tblPrijavePRIJAVA_ID.asinteger), 'DBRECEPC');

    if not dmSQL.Prazno then begin
      dmPremestitve.Dieta := dmSQL.SQL.FieldByName('DIETA').AsInteger;
      dmPremestitve.DietaID := dmSQL.SQL.FieldByName('DIETA_ID').AsInteger;
      PrviFlambe := dmSQL.SQL.FieldByName('FLAMBE').AsInteger;
      Prvi_Z := dmSQL.SQL.FieldByName('STORITEV_ID_Z').AsInteger;
      Prvi_K := dmSQL.SQL.FieldByName('STORITEV_ID_K').AsInteger;
      Prvi_V := dmSQL.SQL.FieldByName('STORITEV_ID_V').AsInteger;
    end;
  end;

  dmSQL.Query('select MAX(STS_AKT) as STS_AKT from STORITEV where VRSTA_STORITVE=2 '+
                ' and STORITEV_ID in ('+IntToStr(SifraZ)+','+IntToStr(SifraK)+','+IntToStr(SifraV)+')','dbRecepc');
  if not dmSQL.Prazno then
    dmPremestitve.Flambe := dmSQL.SQL.FieldByName('STS_AKT').AsInteger;



  if (not FNovaPrijava) AND (PrviObroki = dmPremestitve.ObrokiOdIndeksa(cbObroki.ItemIndex)) then begin

    if PrviOdhod > Int(dmprijave.tblPrijaveDAT_ODH.value) then begin
      PobrisiPorociloKuhinji(Globals.TekociObrat,dmprijave.tblPrijaveDAT_ODH.value+1,dmprijave.tblPrijavePRIJAVA_ID.asinteger);
      PrirediDanOdhoda(DmPrijave.TblPrijaveTIP_OBROK_O.asstring,Z,K,V);
      dmsql.Exec('UPDATE PRIJAVA_OBROKI SET KOLICINA_Z='+IntToStr(Z)+
                                         ', KOLICINA_K='+IntToStr(K)+
                                         ', KOLICINA_V='+IntToStr(V)+
                 ' WHERE OBRAT_ID='+IntToStr(Globals.TekociObrat)+
                   ' AND DATUM='+FormatSQLDate(dmprijave.tblPrijaveDAT_ODH.value)+
                   ' AND PRIJAVA_ID='+IntToStr(dmprijave.tblPrijavePRIJAVA_ID.asinteger),'dbRecepc');
      OdhOK := true;
    end
    else if PrviOdhod < Int(dmprijave.tblPrijaveDAT_ODH.value) then begin
      dmsql.Exec('UPDATE PRIJAVA_OBROKI SET KOLICINA_Z='+IntToStr(ZZ)+
                                         ', KOLICINA_K='+IntToStr(KK)+
                                         ', KOLICINA_V='+IntToStr(VV)+
                 ' WHERE OBRAT_ID='+IntToStr(Globals.TekociObrat)+
                   ' AND DATUM='+FormatSQLDate(PrviOdhod)+
                   ' AND PRIJAVA_ID='+IntToStr(dmprijave.tblPrijavePRIJAVA_ID.asinteger),'dbRecepc');

      ZapisiPorociloKuhinji(Globals.TekociObrat, PrviOdhod+1,
                            Int(dmprijave.tblPrijaveDAT_ODH.value)-1,
                            dmprijave.tblPrijavePRIJAVA_ID.asinteger,
                            StrToInt(prostor_id.text),ZZ,KK,VV,SifraZ,SifraK,SifraV,
                            dmPremestitve.Dieta,PrviFlambe{dmPremestitve.Flambe},dmPremestitve.DietaID, Rez_id,Dol_id);

      PrirediDanOdhoda(DmPrijave.TblPrijaveTIP_OBROK_O.asstring,Z,K,V);
      ZapisiPorociloKuhinji(Globals.TekociObrat,
                           Int(dmprijave.tblPrijaveDAT_ODH.value),
                           Int(dmprijave.tblPrijaveDAT_ODH.value),
                           dmprijave.tblPrijavePRIJAVA_ID.asinteger,
                           StrToInt(prostor_id.text),Z,K,V,SifraZ,SifraK,SifraV,
                           dmPremestitve.Dieta,PrviFlambe{dmPremestitve.Flambe},dmPremestitve.DietaID, Rez_id,Dol_id);
      OdhOK := true;
    end;

    if (PrvaSoba <> StrToInt(prostor_id.text)) then
      dmsql.Exec('UPDATE PRIJAVA_OBROKI SET PROSTOR_ID='+prostor_id.text+
                 ' WHERE OBRAT_ID='+IntToStr(Globals.TekociObrat)+
                   ' AND DATUM>='+FormatSQLDate(dmprijave.tblPrijaveDAT_PRI.value)+
                   ' AND PRIJAVA_ID='+IntToStr(dmprijave.tblPrijavePRIJAVA_ID.asinteger),'dbRecepc');

    if (PrvoBivanje<>StrToInt(Storitev_id.text)) AND ((PrviFlambe <> dmPremestitve.Flambe) OR
                                                      (Prvi_Z <> SifraZ) OR (Prvi_K <> SifraK) OR (Prvi_V <> SifraV)) then
      dmsql.Exec('UPDATE PRIJAVA_OBROKI SET FLAMBE='+IntToStr(dmPremestitve.Flambe)+
                                         ', STORITEV_ID_Z='+IntToStr(SifraZ)+
                                         ', STORITEV_ID_K='+IntToStr(SifraK)+
                                         ', STORITEV_ID_V='+IntToStr(SifraV)+
                 ' WHERE OBRAT_ID='+IntToStr(Globals.TekociObrat)+
                   ' AND DATUM>='+FormatSQLDate(dmprijave.tblPrijaveDAT_PRI.value)+
                   ' AND PRIJAVA_ID='+IntToStr(dmprijave.tblPrijavePRIJAVA_ID.asinteger),'dbRecepc');


    if (not OdhOK) AND (PrviObrokO <> dmprijave.tblPrijaveTIP_OBROK_O.asstring) then begin
      Z := ZZ; K := KK; V := VV;
      PrirediDanOdhoda(DmPrijave.TblPrijaveTIP_OBROK_O.asstring,Z,K,V);
      dmsql.Exec('UPDATE PRIJAVA_OBROKI SET KOLICINA_Z='+IntToStr(Z)+
                                         ', KOLICINA_K='+IntToStr(K)+
                                         ', KOLICINA_V='+IntToStr(V)+
                 ' WHERE OBRAT_ID='+IntToStr(Globals.TekociObrat)+
                   ' AND DATUM='+FormatSQLDate(dmprijave.tblPrijaveDAT_ODH.value)+
                   ' AND PRIJAVA_ID='+IntToStr(dmprijave.tblPrijavePRIJAVA_ID.asinteger),'dbRecepc');
    end;

    if (not PrihOK) AND (PrviObrokP <> dmprijave.tblPrijaveTIP_OBROK_P.asstring) AND
                        (Int(PrviPrihod)=Int(dmPrijave.tblPrijaveDAT_PRI.value)) then begin
      Z := ZZ; K := KK; V := VV;
      PrirediDanPrihoda(DmPrijave.TblPrijaveTIP_OBROK_P.asstring,Z,K,V);
      dmsql.Exec('UPDATE PRIJAVA_OBROKI SET KOLICINA_Z='+IntToStr(Z)+
                                         ', KOLICINA_K='+IntToStr(K)+
                                         ', KOLICINA_V='+IntToStr(V)+
                 ' WHERE OBRAT_ID='+IntToStr(Globals.TekociObrat)+
                   ' AND DATUM='+FormatSQLDate(dmprijave.tblPrijaveDAT_PRI.value)+
                   ' AND PRIJAVA_ID='+IntToStr(dmprijave.tblPrijavePRIJAVA_ID.asinteger),'dbRecepc');
    end;
  end


  else begin   { FNovaPrijava = true  ali sprememba postržbe }

    if FNovaPrijava OR (Int(PrviPrihod)=Int(dmPrijave.tblPrijaveDAT_PRI.value))
                    OR (Int(dmprijave.tblPrijaveDAT_ODH.value) <= Int(dmprijave.tblPrijaveDAT_PRI.value)) then
      PobrisiPorociloKuhinji(Globals.TekociObrat,dmprijave.tblPrijaveDAT_PRI.value,dmprijave.tblPrijavePRIJAVA_ID.asinteger)
    else
      PobrisiPorociloKuhinji(Globals.TekociObrat,dmprijave.tblPrijaveDAT_PRI.value+1,dmprijave.tblPrijavePRIJAVA_ID.asinteger);


    if Int(dmprijave.tblPrijaveDAT_ODH.value) > Int(dmprijave.tblPrijaveDAT_PRI.value) then begin
      if FNovaPrijava OR (Int(PrviPrihod)=Int(dmPrijave.tblPrijaveDAT_PRI.value)) then begin
        PrirediDanPrihoda(DmPrijave.TblPrijaveTIP_OBROK_P.asstring,Z,K,V);
        ZapisiPorociloKuhinji(Globals.TekociObrat,
                              Int(dmprijave.tblPrijaveDAT_PRI.value),
                              Int(dmprijave.tblPrijaveDAT_PRI.value),
                              dmprijave.tblPrijavePRIJAVA_ID.asinteger,
                              StrToInt(prostor_id.text),Z,K,V,SifraZ,SifraK,SifraV,
                              dmPremestitve.Dieta,dmPremestitve.Flambe,dmPremestitve.DietaID, Rez_id,Dol_id);
      end
      else begin
        PrirediDanSelitve(DmPrijave.TblPrijaveTIP_OBROK_P.asstring,Z1,K1,V1);
        Z := Z1 OR ZZ;  { if Z1=1 OR ZZ=1 then Z=1 ....}
        K := K1 OR KK;
        V := V1 OR VV;

        dmsql.Exec('UPDATE PRIJAVA_OBROKI SET KOLICINA_Z='+IntToStr(Z)+
                                           ', KOLICINA_K='+IntToStr(K)+
                                           ', KOLICINA_V='+IntToStr(V)+
                   ' WHERE OBRAT_ID='+IntToStr(Globals.TekociObrat)+
                     ' AND DATUM='+FormatSQLDate(dmprijave.tblPrijaveDAT_PRI.value)+
                     ' AND PRIJAVA_ID='+IntToStr(dmprijave.tblPrijavePRIJAVA_ID.asinteger),'dbRecepc');
      end;
    end;


    if (Int(dmprijave.tblPrijaveDAT_ODH.value) - Int(dmprijave.tblPrijaveDAT_PRI.value)) > 1 then
      ZapisiPorociloKuhinji(Globals.TekociObrat,
                            Int(dmprijave.tblPrijaveDAT_PRI.value)+1,
                            Int(dmprijave.tblPrijaveDAT_ODH.value)-1,
                            dmprijave.tblPrijavePRIJAVA_ID.asinteger,
                            StrToInt(prostor_id.text),ZZ,KK,VV,SifraZ,SifraK,SifraV,
                            dmPremestitve.Dieta,dmPremestitve.Flambe,dmPremestitve.DietaID, Rez_id,Dol_id);


    Z := ZZ; K := KK; V := VV;
    PrirediDanOdhoda(DmPrijave.TblPrijaveTIP_OBROK_O.asstring,Z,K,V);
    ZapisiPorociloKuhinji(Globals.TekociObrat,
                          Int(dmprijave.tblPrijaveDAT_ODH.value),
                          Int(dmprijave.tblPrijaveDAT_ODH.value),
                          dmprijave.tblPrijavePRIJAVA_ID.asinteger,
                          StrToInt(prostor_id.text),Z,K,V,SifraZ,SifraK,SifraV,
                          dmPremestitve.Dieta,dmPremestitve.Flambe,dmPremestitve.DietaID, Rez_id,Dol_id);
  end;
end;

procedure TdlgPrijave.DolociSaldoZaPopravek;
var
  KoristiVred : Double;
  Nocitev : Integer;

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

  procedure DolociKoriscenoVrednost(Prijava : LongInt);

    function KolicinaStoritve : Double;
    var
      DatumPrijOd,DatumPrijDo,
      DatStorOd,DatStorDo : TDateTime;
    begin
      DatumPrijOd := Int(sqlPrijava['DAT_ZAC']);
      DatumPrijDo := Int(sqlPrijava['DAT_KON']);

      if DatumPrijOd < Int(DatumObracuna) then
        DatStorOd := DatumPrijOd
      else
        DatStorOd := Int(DatumObracuna);

      if (sqlPrijava['STATUS'] = 'A') AND (sqlPrijava['PRIJAVLJEN'] = 'D') then
        DatStorDo := Int(DatumObracuna)
      else begin
        if DatumPrijDo < Int(DatumObracuna) then
          DatStorDo := DatumPrijDo
        else
          DatStorDo := Int(DatumObracuna);
      end;

      Result := DatStorDo - DatStorOd;
    end;

    procedure ObdelajHotelskeStoritve;
    var
      Koliko,Cena : Double;
    begin
      Koliko := KolicinaStoritve;

      if sqlPrijava['VRSTA_STORITVE'] = Bivanje then
        Nocitev := Nocitev + Trunc(Koliko);

      Cena := Tolarska_Cena(sqlPrijavaCENA_SIT.AsFloat,
                            sqlPrijavaCENA_VLT.AsFloat,
                            sqlPrijavaVALUTA_ID.AsInteger,
                            Date);

      if Koliko<>0 then
        KoristiVred := KoristiVred + (Koliko * Cena);

    end;

    procedure ObdelajDodatneStoritve;
    var
      Cena : Double;
    begin
      if (sqlPrijava['DAT_ZAC'] <= DatumObracuna) then begin

        if (sqlPrijavaCENA_SIT.AsFloat = 0) AND (sqlPrijavaCENA_VLT.AsFloat <> 0) then
          Cena := Tolarska_Cena(sqlPrijavaCENA_SIT.AsFloat,
                                sqlPrijavaCENA_VLT.AsFloat,
                                sqlPrijavaVALUTA_ID.AsInteger,
                                Date)
        else
          Cena := sqlPrijavaCENA_SIT.AsFloat;

        KoristiVred := KoristiVred + (sqlPrijavaKOLICINA.value * Cena);

      end;
    end;

  begin
    KoristiVred := 0;
    Nocitev := 0;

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
    sqlPrijava.Close;
  end;

  procedure VpisiStatistiko(Nocitev : integer);
  begin
  end;

begin         { DolociSaldoZaPopravek }

  DolociKoriscenoVrednost(TekocaPrijava);

  sqlPrijava.Close;

  if KoristiVred <> 0 then begin

    VpisStoritveGostuOK(-TekocaPrijava, Globals.TekociObrat, 0, Dodatne, SifraPopravek_prm, 0,
                        1, VodilnaValuta_prm, KoristiVred, IND_CENIK, Globals.TekociObrat,TekocaOseba);

    VpisiStatistiko(Nocitev);

  end;
end;

procedure TdlgPrijave.DolociSaldoZaPopravekCene;
var
  RazlikaVred, RazlikaVred_N ,Cena1,Cena2 : Double;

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

begin         { DolociSaldoZaPopravekCene }

  {--- bivanje ---}
  RazlikaVred := 0;
  RazlikaVred_N := 0;

  Cena1 := PrvaCenaBiv;
  if PrvaValuta <> VodilnaValuta_prm then
    Cena1 := Tolarska_Cena(0, Cena1, PrvaValuta, Date);

  Cena2 := CenaBivAllPopusti(OsnovnaCenaBivanja(Storitev_ai,TekocaValuta));  {!napaka!  CenaBivSPopustom(...) }
  if TekocaValuta <> VodilnaValuta_prm then
    Cena2 := Tolarska_Cena(0, Cena2, TekocaValuta, Date);

  if (PrvoBivanje_ai <> Storitev_ai) OR (Cena1 <> Cena2) then begin
    RazlikaVred := (Cena2 - Cena1) * (Int(DatumObracuna) - Int(TekociPrihod));
  end;

  {--- prostor iz bivanje ---}
  Cena1 := CenaSPopustom(OsnovnaCenaProstoraIzBivanja(PrvoBivanje_ai,PrvaValuta),PrviPopustOds,PrviAgPopust);
  if PrvaValuta <> VodilnaValuta_prm then
    Cena1 := Tolarska_Cena(0, Cena1, PrvaValuta, Date);

  Cena2 := CenaSPopustom(OsnovnaCenaProstoraIzBivanja(Storitev_ai,TekocaValuta),dlgPrijave.PopustOds,dlgPrijave.AgPopust);
  if TekocaValuta <> VodilnaValuta_prm then
    Cena2 := Tolarska_Cena(0, Cena2, TekocaValuta, Date);

  if (PrvoBivanje_ai <> Storitev_ai) OR (Cena1 <> Cena2) then begin
    RazlikaVred_N := (Cena2 - Cena1) * (Int(DatumObracuna) - Int(TekociPrihod));
  end;


  if RazlikaVred_N <> 0 then
    VpisStoritveGostuOK(-TekocaPrijava, Globals.TekociObrat, 0, Dodatne, SifraPopravek_prm, 0,         { delež na noèitev }
                        1, VodilnaValuta_prm, RazlikaVred_N, IND_CENIK, Globals.TekociObrat,TekocaOseba);

  if (RazlikaVred-RazlikaVred_N) <> 0 then
    VpisStoritveGostuOK(-TekocaPrijava, Globals.TekociObrat, 0, Dodatne, SifraPopravekO_prm, 0,         { delež na obroke }
                        1, VodilnaValuta_prm, RazlikaVred-RazlikaVred_N, IND_CENIK, Globals.TekociObrat,TekocaOseba);


  {--- dajatev 1 ---}
  RazlikaVred := 0;

  Cena1 := PrvaCenaDaj1;
  if PrvaValTT <> VodilnaValuta_prm then
    Cena1 := Tolarska_Cena(0, Cena1, PrvaValTT, Date);

  Cena2 := CenaStoritve(Dajatev1_ai,TekocaValutaTT);
  if TekocaValutaTT <> VodilnaValuta_prm then
    Cena2 := Tolarska_Cena(0, Cena2, TekocaValutaTT, Date);

  if (PrvaTT1_ai <> Dajatev1_ai) OR (Cena1 <> Cena2) then begin
    RazlikaVred := (Cena2 - Cena1) * (Int(DatumObracuna) - Int(TekociPrihod));
  end;

  if RazlikaVred <> 0 then
    VpisStoritveGostuOK(-TekocaPrijava, Globals.TekociObrat, 0, Dodatne, SifraPopravekT1_prm, 0,
                        1, VodilnaValuta_prm, RazlikaVred, IND_CENIK, Globals.TekociObrat,TekocaOseba);



  {--- dajatev 2 ---}
  RazlikaVred := 0;

  Cena1 := PrvaCenaDaj2;
  if PrvaValTT <> VodilnaValuta_prm then
    Cena1 := Tolarska_Cena(0, Cena1, PrvaValTT, Date);

  Cena2 := CenaStoritve(Dajatev2_ai,TekocaValutaTT);
  if TekocaValutaTT <> VodilnaValuta_prm then
    Cena2 := Tolarska_Cena(0, Cena2, TekocaValutaTT, Date);

  if (PrvaTT2_ai <> Dajatev2_ai) OR (Cena1 <> Cena2) then begin
    RazlikaVred := (Cena2 - Cena1) * (Int(DatumObracuna) - Int(TekociPrihod));
  end;

  if RazlikaVred <> 0 then
    VpisStoritveGostuOK(-TekocaPrijava, Globals.TekociObrat, 0, Dodatne, SifraPopravekT2_prm, 0,
                        1, VodilnaValuta_prm, RazlikaVred, IND_CENIK, Globals.TekociObrat,TekocaOseba);




 { Cena1 := CenaCelegaBivanjaNaDan(PrvoBivanje_ai,PrvaValuta);
  if PrvaValuta <> VodilnaValuta_prm then
    Cena1 := Tolarska_Cena(0, Cena1, PrvaValuta, Date);

  Cena2 := CenaCelegaBivanjaNaDan(Storitev_ai,TekocaValuta);
  if PrvaValuta <> VodilnaValuta_prm then
    Cena2 := Tolarska_Cena(0, Cena2, TekocaValuta, Date);

  if (PrvoBivanje_ai <> Storitev_ai) OR (Cena1 <> Cena2) then begin
    RazlikaVred := (Cena2 - Cena1) * (Int(DatumObracuna) - Int(TekociPrihod));
  end;


  Cena1 := CenaStoritve(PrvaTT1_ai,PrvaValTT);
  if PrvaValTT <> VodilnaValuta_prm then
    Cena1 := Tolarska_Cena(0, Cena1, PrvaValTT, Date);

  Cena2 := CenaStoritve(Dajatev1_ai,TekocaValutaTT);
  if TekocaValutaTT <> VodilnaValuta_prm then
    Cena2 := Tolarska_Cena(0, Cena2, TekocaValutaTT, Date);

  if (PrvaTT1_ai <> Dajatev1_ai) OR (Cena1 <> Cena2) then begin
    RazlikaVred := RazlikaVred + ( (Cena2 - Cena1) * (Int(DatumObracuna) - Int(TekociPrihod)) );
  end;


  Cena1 := CenaStoritve(PrvaTT2_ai,PrvaValTT);
  if PrvaValTT <> VodilnaValuta_prm then
    Cena1 := Tolarska_Cena(0, Cena1, PrvaValTT, Date);

  Cena2 := CenaStoritve(Dajatev2_ai,TekocaValutaTT);
  if TekocaValutaTT <> VodilnaValuta_prm then
    Cena2 := Tolarska_Cena(0, Cena2, TekocaValutaTT, Date);

  if (PrvaTT2_ai <> Dajatev2_ai) OR (Cena1 <> Cena2) then begin
    RazlikaVred := RazlikaVred + ( (Cena2 - Cena1) * (Int(DatumObracuna) - Int(TekociPrihod)) );
  end;
          }

{  if PrvoBivanje_ai <> Storitev_ai then begin
    Cena1 := CenaCelegaBivanjaNaDan(PrvoBivanje_ai,PrvaValuta);
    if PrvaValuta <> VodilnaValuta_prm then
      Cena1 := Tolarska_Cena(0, Cena1, PrvaValuta, Date);

    Cena2 := CenaCelegaBivanjaNaDan(Storitev_ai,TekocaValuta);
    if PrvaValuta <> VodilnaValuta_prm then
      Cena2 := Tolarska_Cena(0, Cena2, TekocaValuta, Date);

    RazlikaVred := (Cena2 - Cena1) * (Int(DatumObracuna) - Int(TekociPrihod));
  end;

  if PrvaTT1_ai <> Dajatev1_ai then begin
    Cena1 := CenaStoritve(PrvaTT1_ai,PrvaValTT);
    if PrvaValTT <> VodilnaValuta_prm then
      Cena1 := Tolarska_Cena(0, Cena1, PrvaValTT, Date);

    Cena2 := CenaStoritve(Dajatev1_ai,TekocaValutaTT);
    if TekocaValutaTT <> VodilnaValuta_prm then
      Cena2 := Tolarska_Cena(0, Cena2, TekocaValutaTT, Date);

    RazlikaVred := RazlikaVred + ( (Cena2 - Cena1) * (Int(DatumObracuna) - Int(TekociPrihod)) );
  end;

  if PrvaTT2_ai <> Dajatev2_ai then begin
    Cena1 := CenaStoritve(PrvaTT2_ai,PrvaValTT);
    if PrvaValTT <> VodilnaValuta_prm then
      Cena1 := Tolarska_Cena(0, Cena1, PrvaValTT, Date);

    Cena2 := CenaStoritve(Dajatev2_ai,TekocaValutaTT);
    if TekocaValutaTT <> VodilnaValuta_prm then
      Cena2 := Tolarska_Cena(0, Cena2, TekocaValutaTT, Date);

    RazlikaVred := RazlikaVred + ( (Cena2 - Cena1) * (Int(DatumObracuna) - Int(TekociPrihod)) );
  end;  }


end;



function TdlgPrijave.PodatkiOK : boolean;
var
  TP_id,P_id : LongInt;

  function ImeGostaOK : boolean;
  begin
    Result := true;
    if not HIT_GOST_prm then begin

      if (Length(Trim(Edit1.Text)) < 1) OR
         (Length(Trim(Edit2.Text)) < 1) OR
         (Length(Trim(Podatki1.text)) < 2) then
        Result := false;

    end;
  end;

  function TT_ok : boolean;
  var
    Y_g,M_g,D_g,
    Y_d,M_d,D_d : word;
  begin
    Result := true;

    DecodeDate(DatRojen, Y_g,M_g,D_g);
    DecodeDate(Date, Y_d,M_d,D_d);

    dmsql.query('select MINIMALNACENA as LETO_DO from STORITEV '+
                ' where MAX_POPUST=0 and VRSTA_STORITVE=4 and STORITEV_ID='+IntToStr(StrToInt(Dajatev1_Id.text)),'DBRECEPC');
    if (not dmsql.Prazno) then
      Result := (Y_g > Y_d - dmsql.sql.fieldbyname('LETO_DO').AsInteger)
                OR
                ((Y_g = Y_d - dmsql.sql.fieldbyname('LETO_DO').AsInteger) AND
                 (M_g > M_d))
                OR
                ((Y_g = Y_d - dmsql.sql.fieldbyname('LETO_DO').AsInteger) AND
                 (M_g = M_d) AND
                 (D_g >= D_d));

  end;

  function StopDolgoBivanje : boolean;
  begin
    Result := false;

    if (dmPrijave.tblPrijaveDAT_ODH.AsDateTime - dmPrijave.tblPrijaveDAT_PRI.AsDateTime) > 180 then begin
      dmsql.query('select P.PRIJAVA_ID, S.STORITEV_ID, S.TTOBRACUN '+
                   ' from PREMESTITEV P '+
                        ' inner join STORITEV S on S.VRSTA_STORITVE = P.VRSTA_STORITVE '+
                                             ' and S.STORITEV_ID = P.STORITEV_ID '+
                  ' where P.VRSTA_STORITVE=4 '+
                    ' and P.STATUS=''A'''+
                    ' and P.PRIJAVA_ID='+IntToStr(dmPrijave.tblprijavePRIJAVA_ID.asinteger),'DBRECEPC');
      if (not dmsql.Prazno) AND
         (dmPrijave.tblprijavePRIJAVA_ID.asinteger = dmsql.sql.fieldbyname('PRIJAVA_ID').AsInteger) AND
         (dmsql.sql.fieldbyname('STORITEV_ID').AsInteger <> 0) AND
         (dmsql.sql.fieldbyname('TTOBRACUN').value = null) then
        Result := false
      else
        Result := true;
    end;
  end;


begin
  Result := true;

  if dmPrijave.tblprijaveTIP_GOST_ID.asinteger=0 then begin
    Result := false;
    TIP_GOST_ID.SetFocus;
  end
  else if TipPrograma_prm AND (dmPrijave.tblprijaveTIP_PROGRAM_ID.asinteger=0) then begin
    Result := false;
    TIP_PROGRAM_ID.SetFocus;
  end
  else if TipProdKanal_prm AND (Recepcija_prm<>'CATEZ') AND (dmPrijave.tblprijaveTIP_PK_ID.asinteger=0) then begin
    Result := false;
    TIP_PK_ID.SetFocus;
  end
  else if ObvezenProdajnik_prm AND (dmPrijave.tblprijaveNOSILEC_ID.asinteger=0) then begin
    Result := false;
    edProdajnik.SetFocus;
  end
  else if (trim(tip_prostor_id.text)='') AND pnlProstor.Enabled then begin
    Result := false;
    TIP_PROSTOR_ID.SetFocus;
  end
  else if ((trim(prostor_id.text)='') OR (trim(prostor_id.text)='0')) AND pnlProstor.Enabled then begin
    Result := false;
    PROSTOR_ID.SetFocus;
  end
  else if ((trim(Storitev_Id.text)='') OR (trim(Storitev_Id.text)='0')) AND pnlProstor.Enabled then begin
    Result := false;
    STORITEV_ID.SetFocus;
  end
  else if ZahtevaDajatve_prm AND (trim(Dajatev1_id.text)='') AND pnlProstor.Enabled then begin
    Result := false;
    Dajatev1_id.SetFocus;
  end
  else if ZahtevaDajatve2_prm AND (trim(Dajatev2_id.text)='') AND pnlProstor.Enabled then begin
    Result := false;
    Dajatev2_id.SetFocus;
  end;

  if Result AND TerminiObrokov_prm AND TerminiObrokovObvezni_prm AND (dmPrijave.tblprijaveURA_Z.AsInteger<=0) AND
     (StrToInt(copy(dmPremestitve.ObrokiOdIndeksa(cbObroki.ItemIndex),1,1)) <> 0) then begin
    Result := false;
    wwDBComboBox1.SetFocus;
  end;
  if Result AND TerminiObrokov_prm AND TerminiObrokovObvezni_prm AND (dmPrijave.tblprijaveURA_K.AsInteger<=0) AND
     (StrToInt(copy(dmPremestitve.ObrokiOdIndeksa(cbObroki.ItemIndex),2,1)) <> 0) then begin
    Result := false;
    wwDBComboBox2.SetFocus;
  end;
  if Result AND TerminiObrokov_prm AND TerminiObrokovObvezni_prm AND (dmPrijave.tblprijaveURA_V.AsInteger<=0) AND
     (StrToInt(copy(dmPremestitve.ObrokiOdIndeksa(cbObroki.ItemIndex),3,1)) <> 0) then begin
    Result := false;
    wwDBComboBox3.SetFocus;
  end;



  if Result AND pnlProstor.Enabled then begin
    TP_id := strtoint(tip_prostor_id.text);
    P_id :=  strtoint(prostor_id.text);

    dmSQL.Query('select TIP_PROSTOR_ID '+
                'from PROSTOR '+
                ' where OBRAT_ID = '+inttostr(Globals.TekociObrat)+
                  ' and PROSTOR_ID = '+IntToStr(P_id), 'DBRECEPC');

    if (not dmSQL.Prazno) AND (TP_id <> dmSQL.SQL.FieldByName('TIP_PROSTOR_ID').AsInteger) then begin
      Result := false;
      TIP_PROSTOR_ID.SetFocus;
    end;
  end;

  if Result AND Prij_Dokument_prm AND (dmPrijave.tblPrijave['PLACILO_ID'] = null) then begin
    Result := false;
    DBLookupComboBox1.SetFocus;
  end;

  if (Recepcija_prm='DELFIN') and (dmPrijave.tblprijaveTIP_GOST_ID.asinteger=5) and (dmPrijave.tblprijaveSKUPINA_ID.asinteger=0) then begin
    Result := false;
    SKUPINA_ID.SetFocus;
  end;


  if eTurizem_prm AND eTurizemObvezni_prm {AND FNovaPrijava} then begin

    if (not ImeGostaOK) OR
       (Podatki6.ItemIndex = -1) OR
       (DatRojen = 0) OR (DatRojen <= EncodeDate(1900,1,1)) OR
       (Trim(Podatki8.text) = '') OR dmGosti.PrepovedDrzav(Trim(Podatki8.text)) OR
       (Podatki10.ItemIndex = -1) OR (Trim(Podatki11.text) = '') then begin
      Result := false;
      MessageDlg(PrevedenTekst('Podatki o gostu niso popolni!'),mtError,[mbOk],0);
      PodatkiEnabled(true);
      if Priimek__Ime_prm then begin
        Edit1.SetFocus;
        Edit1.SelectAll;
      end
      else begin
        Podatki1.SetFocus;
        Podatki1.SelectAll;
      end;
    end

    else if eTurizemStopDolgoBivanje_prm AND StopDolgoBivanje then begin
//           ((dmPrijave.tblPrijaveDAT_ODH.AsDateTime - dmPrijave.tblPrijaveDAT_PRI.AsDateTime) > 180) then begin
      Result := false;
      MessageDlg(PrevedenTekst('Gostovo bivanje daljše od 180 dni ni dovoljeno!'),mtError,[mbOk],0);
      DAT_ODH.SetFocus;
    end

    else if not TT_ok then begin
      Result := false;
      MessageDlg(PrevedenTekst('Izbrana vrsta turistiène takse ni skladna s podatkom o datumu rojstva gosta!'),mtError,[mbOk],0);
      DAJATEV1_ID.SetFocus;
    end;

  end;
end;

procedure ZapisiV_LOG_PRIJ(Opis,koda : string);
var
  AsciiFile:TextFile;
  FileName : string;
begin
  try
    FileName := ExeFilePath + 'PRIJAVA_ERR_LOG.TXT';

    if not FileExists(FileName) then begin
      AssignFile(AsciiFile,FileName);
      Rewrite(AsciiFile);
      system.Reset(AsciiFile);
      system.Append(AsciiFile);
      Write(AsciiFile,'[PRI]');
      Flush(AsciiFile);
      CloseFile(AsciiFile);
    end;

    with TIniFile.Create(FileName) do begin
      WriteString('PRI', Opis,koda);
      Free;
    end;

  except
  end;
end;


procedure TdlgPrijave.PotrditevPrijave;
var Sql1:TFDQuery;
    Pop_Id,PopustId,TipPr,Prostorid,Jezik:LongInt;
    Procent:Double;
    CenaDajatve,CenaDodStor:Double;
    NaDan,M_Z,stevecKolicine:integer;
    DomTuj,Opis,PriimekInIme,Priimek,Ime,Titula : string;
    Nas_ulica,Nas_posta,Nas_kraj,TEL,TEL_GSM,FAX,EMAIL,Sporocila,Sporocila_prek : string;
    VpisOK ,ChipOK,EnDan, OK : boolean;
    Status, Stat_id,Tekst : string;
    NacinObracuna,Iti, SM, Na_Sobo, StarostGosta : Integer;

  procedure PripaziLista_Akcija_kuponi;
  var
    Prijave : string;
  begin
    Prijave := '';

    dmsql.query('select P.PRIJAVA_ID '+
                 ' from PREMESTITEV PR, PRIJAVA P '+
                ' where P.PRIJAVA_ID = PR.PRIJAVA_ID '+
                  ' AND PR.VRSTA_STORITVE = 3 '+
                  ' AND PR.PRIJAVLJEN = ''D'''+
                  ' AND PR.STATUS = ''A'''+
                  ' AND PR.OBRAT_ID = ' + IntToStr(Globals.TekociObrat) +
                  ' AND PR.PROSTOR_ID = ' + IntToStr(ProstorId) +
                ' order by P.PRIJAVA_ID','DBRECEPC');

    while (not dmSQL.SQL.Eof) do begin
      if Prijave<>'' then
        Prijave := Prijave + ',';
      Prijave := Prijave + IntToStr(dmSQL.SQL.FieldByName('PRIJAVA_ID').AsInteger);

      dmsql.SQL.Next;
    end;

    if Prijave='' then
      Prijave := IntToStr(dmprijave.tblPrijavePRIJAVA_ID.asinteger);

    dmsql.Query('select PRIJAVA_ID from AKCIJA_KUPONI '+
                ' where PRIJAVA_ID in ('+Prijave+')','DBRECEPC');
    if (not dmSQL.Prazno) then begin
      Lista_Akcija_kuponi(Prijave);
    end;
  end;


  function NovaZaporednaStevilka(D_T : string) : Integer;
  begin
    Result := dmprijave.tblPrijavePRIJAVA_ID.asinteger;

    if Prevedi_prm {AND (OpisDrzava_str = 'Hrvatska')} then begin
      try
        if Recepcija_prm='PALACE' then begin
          if D_T = 'T' then
            dmSQL.Query('select max(PRIJAVA.ZAPORED_DT_ID) MAX_P_ID '+
                        'from PRIJAVA '+
                        'where PRIJAVA.ZAPORED_DT_ID<2000000', 'DBRECEPC')
          else
            dmSQL.Query('select max(PRIJAVA.ZAPORED_DT_ID) MAX_P_ID '+
                        'from PRIJAVA '+
                        'where PRIJAVA.ZAPORED_DT_ID>2000000', 'DBRECEPC');

        end
        else
          dmSQL.Query('select max(PRIJAVA.ZAPORED_DT_ID) MAX_P_ID '+
                      'from PRIJAVA,GOST '+
                      'where PRIJAVA.GOST_ID=GOST.GOST_ID '+
                       ' and GOST.TIP_GOST='''+D_T+'''', 'DBRECEPC');

        if (not dmSQL.Prazno) then
          Result := dmSQL.SQL.FieldByName('MAX_P_ID').AsInteger + 1;
      except
      end;
    end
    else if Racun_IT_prm then begin
      try
        dmSQL.Query('select max(PRIJAVA.ZAPORED_DT_ID) MAX_P_ID '+
                    'from PRIJAVA', 'DBRECEPC');

        if (not dmSQL.Prazno) then
          Result := dmSQL.SQL.FieldByName('MAX_P_ID').AsInteger + 1;
      except
      end;
    end;
  end;

  function GostoviPodatkiOK : boolean;
  var  P_id : LongInt;
  begin
    P_id := dmSQL.SQL.FieldByName('PARTNER_ID').AsInteger;
    Result := false;
    try
      dmSQL.Query('select KON_OSEBA,NAS_ULICA,NAZIVPOSTA from PARTNER '+
                  'where PARTNER_ID='+IntToStr(P_id), 'dbRecepc');

      if (not dmSQL.Prazno) AND
         ((dmSQL.SQL.FieldByName('NAS_ULICA').AsString<>Nas_ulica) OR
          (dmSQL.SQL.FieldByName('NAZIVPOSTA').AsString<>Nas_kraj)) then
        Result := true;

    except
    end;
  end;

  procedure BrisanjeBLOKIRANE_SOBE;
  begin
    try
      dmSQL.Query('select * from BLOKIRANE_SOBE '+
                  ' where OBLIKA=0 '+
                    ' and OBRAT_ID='+IntToStr(Globals.TekociObrat)+
                    ' and PROSTOR_ID='+IntToStr(ProstorId)+
                    ' and DATUM_ZAC='+FormatSQLDate(Int(TekociPrihod)), 'dbRecepc');

      if (not dmSQL.Prazno) AND
         (dmSQL.SQL.FieldByName('PROSTOR_ID').AsInteger = ProstorId) then begin

        dmKronologija.VpisiKronologijo(Globals.TekociObrat,TekocaOseba,Now,
                     'BRISANJE BLOKIRANE SOBE (A) - BS:'+
                     IntToStr(dmSQL.SQL.FieldByName('BLOKIRANA_AI').AsInteger)+
                     ' - Soba:' + IntToStr(dmSQL.SQL.FieldByName('PROSTOR_ID').AsInteger)+
                     ' - ' + dmSQL.SQL.FieldByName('NAZIV_OSEBA').AsString+
                     '   ' + DateToStr(dmSQL.SQL.FieldByName('DATUM_ZAC').AsDateTime)+
                     ' - ' + DateToStr(dmSQL.SQL.FieldByName('DATUM_KON').AsDateTime));

        if Facility then
          dmCheckPTT.ZapisiStatusSobeFacility(0, Globals.TekociObrat, ProstorId,
                                              dmSQL.SQL.FieldByName('DATUM_ZAC').AsDateTime,
                                              dmSQL.SQL.FieldByName('DATUM_KON').AsDateTime,
                                              dmSQL.SQL.FieldByName('NAZIV_OSEBA').AsString);

        dmSQL.Exec('delete from BLOKIRANE_SOBE '+
                  ' where OBLIKA=0 '+
                    ' and OBRAT_ID='+IntToStr(Globals.TekociObrat)+
                    ' and PROSTOR_ID='+IntToStr(ProstorId)+
                    ' and DATUM_ZAC='+FormatSQLDate(TekociPrihod), 'dbRecepc');

      end;

    except
    end;
  end;


  procedure SpremeniPodatkeRampe;
  begin
    dmsql.Query('select * from RAMPE '+
                ' where coalesce(PRIJAVA_ID,0)=0 and REZERVACIJA_ID='+IntToStr(dmPrijave.tblPrijaveREZERVACIJA_ID.AsInteger), 'dbRecepc');
    if (not dmSQL.Prazno) then begin

      dlgPalisada.Rampa_Novi := false;
      dlgPalisada.RampaAi := dmSQL.SQL.FieldByName('RAMPE_AI').AsInteger;
      dlgPalisada.ObratId := TekociObrat;
      dlgPalisada.RezervacijaId := dmPrijave.tblPrijaveREZERVACIJA_ID.AsInteger;
      dlgPalisada.RacunId := 0;
      dlgPalisada.PrijavaId := TekocaPrijava;
      dlgPalisada.daturaod := TekociPrihod + StrToTime('00:00:01');
      dlgPalisada.daturado := TekociOdhod + StrToTime('23:59:00');
      dlgPalisada.RegTablice := dmSQL.SQL.FieldByName('REGTABLICE').AsString;
      dlgPalisada.StoritevId := dmSQL.SQL.FieldByName('STORITEV_ID').AsInteger;
      dlgPalisada.TipProstorId := TipPr;
      dlgPalisada.ProstorId := ProstorId;

      if dlgPalisada.SpremeniRampe then
        MessageDlg(PrevedenTekst('Podatki o registrski tablici za parkirišèe so aktivirani!  '),mtInformation,[mbOk],0);
    end;

  end;


var
  K1, K2 : boolean;
  Datum_od, Datum_do : TDateTime;
  KolikoDni_Paketov,Dolzina_Paketa : integer;
begin
{  DmPremestitve.ZapisiVPremestitve
  (Èez_koliko_dni,Tip_Prostora,ProstorId,Jezik,PogodbaId,VrstaStoritve,StoritevId,CenikAi,
  CenaZaVnos,Kolicina,status,Datum_zacetka,Datum_konca,PopustId,Procent_popusta); }

  pnlButtons.Enabled := false;
  VpisOK := true;
  Stop := false;
  if not PodatkiOK then begin
    Stop := true;
    pnlButtons.Enabled := true;
    Exit;
  end;

  try
    if Oracle AND Transaction_prm then begin
      dmSQL.Exec('COMMIT', 'dbRecepc');
      dmBazeROS.dbRecepcija.Commit;

      if dmBazeRos.DBRECEPCIJA.InTransaction then
        dmBazeRos.DBRECEPCIJA.Commit;
    end;
  except
  end;

  if Oracle AND Transaction_prm then
    dmBazeRos.DBRECEPCIJA.StartTransaction;
TRY
  PriimekInIme := Trim(Podatki1.text);
  Priimek      := Trim(Edit1.Text);
  Ime          := Trim(Edit2.Text);
  M_Z:=SifraSpola;

  TipPr:=strtoint(tip_prostor_id.text);
  ProstorId:=strtoint(prostor_id.text);
  Jezik:=strtoint(jezikovna_skupina.text);
  if popust_id.text='' then PopustId:=0
                       else PopustId:=StrToInt(Popust_id.text);

  {if (ObracunTT_prm=1) then}
  if (NacinObracunaStoritve(dmprijave.tblPrijaveTIP_GOST_ID.AsInteger) = 1) AND (ObracunTT_rez = 1) then
    NacinObracuna := 1
  else
    NacinObracuna := 0;


{  Zapis Gosta èe še ni! }
  if (DrzavaId=DrzavaDomaci_prm) OR
     ((not Prevedi_prm) AND (not PrevediAll_prm) AND (DrzavaId=705)) then
    DomTuj := 'D'
  else
    DomTuj := 'T';

  StarostGosta :=  Trunc((Date-DatRojen)/365);

  If dmPrijave.TblPrijaveGost_id.Value=0 then begin
    TekociGost := dmAIOsnovaSeqRCP.NovaSifra('GOST_ID');

    Titula := TilulaIzDrzave(DrzavaId,TekociSpol);

    if (Date - Int(DatRojen)) < (Status_otrok_prm * 365) then begin
      if VrniStatus_id('OTROK', stat_id) then
        Status := stat_id
      else
        Status := '1';
    end
    else
      Status := '1';

    if ((Recepcija_prm = 'PALACE') OR RezStatusGosta_prm) AND (StatGost_rez<>'') then
      Status := StatGost_rez;


    VpisOK := false;

    if (dmprijave.tblPrijaveREZERVACIJA_ID.AsInteger <> 0) AND (Recepcija_prm<>'DELFIN') AND (Recepcija_prm<>'BLED_GHT') then begin
      try
        if DolociloRez_Tel_prm then begin
          dmSQL.Query(KonvertSQL.Prevedi_SQL(
                      'select REZERVACIJA.PARTNER_ID, REZERVACIJA.NAS_ULICA, REZERVACIJA.POSTA_ID, REZERVACIJA.NAS_POSTA, '+
                             'coalesce(REZERV_DOLOCILA.TEL,REZERVACIJA.TEL) TEL, REZERVACIJA.TEL_GSM, coalesce(REZERV_DOLOCILA.FAX,REZERVACIJA.FAX) FAX, coalesce(REZERV_DOLOCILA.EMAIL,REZERVACIJA.EMAIL) EMAIL, '+
                             'REZERVACIJA.SPOROCILA, REZERVACIJA.SPOROCILA_PREK, REZERV_DOLOCILA.KORISTI_OSEB '+
                       ' from REZERVACIJA, REZERV_DOLOCILA '+
                      ' where REZERVACIJA.REZERVACIJA_ID = REZERV_DOLOCILA.REZERVACIJA_ID '+
                        ' and REZERV_DOLOCILA.DOLOCILO_ID='+IntToStr(dmprijave.tblPrijavePOSTAVKA_ID.AsInteger) +
                        ' and REZERVACIJA.REZERVACIJA_ID='+IntToStr(dmprijave.tblPrijaveREZERVACIJA_ID.AsInteger)), 'DBRECEPC');
          OK := not dmSQL.Prazno;
        end
        else
          OK := false;

        if not OK then
          dmSQL.Query('select REZERVACIJA.PARTNER_ID, REZERVACIJA.NAS_ULICA, REZERVACIJA.POSTA_ID, REZERVACIJA.NAS_POSTA, '+
                             'REZERVACIJA.TEL, REZERVACIJA.TEL_GSM, REZERVACIJA.FAX, REZERVACIJA.EMAIL, '+
                             'REZERVACIJA.SPOROCILA, REZERVACIJA.SPOROCILA_PREK, REZERV_DOLOCILA.KORISTI_OSEB '+
                       ' from REZERVACIJA left outer join REZERV_DOLOCILA on REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID '+
                                                                       ' and REZERV_DOLOCILA.DOLOCILO_ID='+IntToStr(dmprijave.tblPrijavePOSTAVKA_ID.AsInteger) +
                      ' where REZERVACIJA.REZERVACIJA_ID='+IntToStr(dmprijave.tblPrijaveREZERVACIJA_ID.AsInteger), 'DBRECEPC');

        if (not dmSQL.Prazno) then begin

          Nas_ulica  := DvaApostrofa(dmSQL.SQL.FieldByName('NAS_ULICA').AsString);
          Nas_posta  := DvaApostrofa(dmSQL.SQL.FieldByName('POSTA_ID').AsString);
          Nas_kraj   := DvaApostrofa(dmSQL.SQL.FieldByName('NAS_POSTA').AsString);
          TEL        := dmSQL.SQL.FieldByName('TEL').AsString;
          TEL_GSM    := dmSQL.SQL.FieldByName('TEL_GSM').AsString;
          FAX        := dmSQL.SQL.FieldByName('FAX').AsString;
          EMAIL      := dmGosti.Check_Filter_EmailGosta_prm(dmSQL.SQL.FieldByName('EMAIL').AsString);
          Sporocila  := dmSQL.SQL.FieldByName('SPOROCILA').AsString;
          Sporocila_prek  := dmSQL.SQL.FieldByName('SPOROCILA_PREK').AsString;

          if ((Recepcija_prm<>'KRKA_ZDR') OR
              ((Recepcija_prm='KRKA_ZDR') AND (dmSQL.SQL.FieldByName('KORISTI_OSEB').AsInteger=0))) AND
             ((dmSQL.SQL.FieldByName('PARTNER_ID').AsInteger=0) OR GostoviPodatkiOK) then begin

// Igor 23.01.2013 >> ok
            DmSql.exec('INSERT INTO GOST (GOST_ID,TIP_GOST,STALNOST,'+
                                         'NAZIV,PRIIMEK,IME,'+
                                         'SPOL,DRZAVA_ID,DRZAVLJAN_ID,SPOROCILA,SPOROCILA_PREK,DAT_ROJSTVA,KRAJ_ROJSTVA,TITULA,'+
                                         'NAS_ULICA, NAS_POSTA, NAS_KRAJ, '+
                                         'TEL, TEL_GSM, FAX, EMAIL, OSEBA_ID_STAT, '+
                                         'DATUM_SPREMEMBE, OSEBA_ID_SPREMEMBE,TIP_OS_DOK,ID_OS_DOK)'+
                       ' VALUES ('+FloatToStr(TekociGost)+','+#39+DomTuj+#39+','+#39+Status+#39+','+
                                 #39+DvaApostrofa(PriimekInIme)+#39+','+#39+DvaApostrofa(Priimek)+#39+','+#39+DvaApostrofa(Ime)+#39+','+
                                 #39+TekociSpol+#39+','+IntToStr(DrzavaId)+','+IntToStr(DrzavaId)+','+
                                 #39+Sporocila+#39+','+#39+Sporocila_prek+#39+','+FormatSQLDate(DatRojen)+','+#39+DvaApostrofa(KrajRojen)+#39+','+#39+Titula+#39+','+
                                 #39+Nas_ulica+#39+','+#39+Nas_posta+#39+','+#39+Nas_kraj+#39+','+
                                 #39+TEL+#39+','+#39+TEL_GSM+#39+','+#39+FAX+#39+','+#39+EMAIL+#39+','+IntToStr(StatOdobril_rez)+','+
                                 FormatSQLDateTime(Now)+','+IntToStr(TekocaOseba)+','+
                                 #39+TipDokumenta+#39+','+#39+IdDokumenta+#39+')','DBRECEPC');
            dmKronologija.VpisiKronologijo(Globals.TekociObrat,TekocaOseba,now,'HITRI VPIS GOSTA    -G:'+FloatToStr(TekociGost)+' -'+PriimekInIme);
            dmKronologija.gdpr_gost(TekocaOseba, TekociGost, 1, 'HIS', c_gdrp_gost);
            VpisOK := true;
          end
          else
            VpisOK := false;

        end;
      except
        on e:exception do begin
          ZapisiV_LOG_PRIJ(IntToStr(Globals.TekociObrat)+' '+ Pad(DateTimeToStr(Now),22)+'P:'+dmprijave.tblPrijavePRIJAVA_ID.asstring+' -'+PriimekInIme,'1 - ERR :'+e.message);
          VpisOK := false;
        end;
      end;
    end;

    if not VpisOK then
      try
        DmSql.exec('INSERT INTO GOST (GOST_ID,TIP_GOST,STALNOST,NAZIV,PRIIMEK,IME,SPOL,DRZAVA_ID,DRZAVLJAN_ID,SPOROCILA,DAT_ROJSTVA,KRAJ_ROJSTVA,TITULA,DATUM_SPREMEMBE,OSEBA_ID_SPREMEMBE,TIP_OS_DOK,ID_OS_DOK)'+
                   ' VALUES ('+FloatToStr(TekociGost)+','+#39+DomTuj+#39+','+#39+Status+#39+','+
                             #39+DvaApostrofa(PriimekInIme)+#39+','+#39+DvaApostrofa(Priimek)+#39+','+#39+DvaApostrofa(Ime)+#39+','+#39+TekociSpol+#39+','+IntToStr(DrzavaId)+','+IntToStr(DrzavaId)+','+
                             #39+'N'+#39+','+FormatSQLDate(DatRojen)+','+#39+DvaApostrofa(KrajRojen)+#39+','+#39+Titula+#39+','+
                             FormatSQLDateTime(Now)+','+IntToStr(TekocaOseba)+','+
                             #39+TipDokumenta+#39+','+#39+IdDokumenta+#39+')','DBRECEPC');

        dmKronologija.VpisiKronologijo(Globals.TekociObrat,TekocaOseba,now,'HITRI VPIS GOSTA    -G:'+FloatToStr(TekociGost)+' -'+PriimekInIme);
        dmKronologija.gdpr_gost(TekocaOseba, TekociGost, 1, 'HIS', c_gdrp_gost);
        VpisOK := true;
      except
        on e:exception do begin
          ZapisiV_LOG_PRIJ(IntToStr(Globals.TekociObrat)+' '+ Pad(DateTimeToStr(Now),22)+'P:'+dmprijave.tblPrijavePRIJAVA_ID.asstring+' -'+PriimekInIme,'2 - ERR :'+e.message);
          VpisOK := false;
        end;
      end;
// Igor 23.01.2013 <<

    DmPrijave.TblPrijaveGost_Id.Value:=TekociGost;

    if (dmgosti.ScanAi <> 0) then begin
      dmsql.exec('delete from SCAN_GOST where SCAN_AI='+IntToStr(dmgosti.ScanAi),'DBRECEPC');

      dmKronologija.VpisiKronologijo(Globals.TekociObrat,TekocaOseba,now, 'GOSTOVI PODATKI PREBRANI PREK ÈITALCA DOKUMENTOV -G:'+FloatToStr(dmgosti.tblGostiGOST_ID.Value)+' -'+dmgosti.tblGostiNAZIV.AsString);
    end;
    dmgosti.ScanAi := 0;


  end;


  if VpisOK then begin
    try

      if (Recepcija_prm='HIT') AND (dmPremestitve.ObrokiOdIndeksa(cbObroki.ItemIndex) = '000') then begin
        dmPrijave.tblPrijaveTIP_OBROK_P.asstring := 'N';
        dmPrijave.tblPrijaveTIP_OBROK_O.asstring := 'N';
      end;

      dmPrijave.tblPrijaveZAPORED_DT_ID.AsInteger := NovaZaporednaStevilka(DomTuj);
      dmPrijave.tblPrijaveDATUM_ODHODA.Value := dmPrijave.tblprijaveDAT_ODH.value + StrToTime('11:00:00');

      dmprijave.tblprijave.post;
    except
      on e:exception do begin
        ZapisiV_LOG_PRIJ(IntToStr(Globals.TekociObrat)+' '+ Pad(DateTimeToStr(Now),22)+'P:'+dmprijave.tblPrijavePRIJAVA_ID.asstring+' -'+PriimekInIme,'3 - ERR :'+e.message);
        VpisOK := false;
      end;
    end;
  end;


  if VpisOK then begin
  {  Zapis Bivanja }
    if (PopustIzRez<>0) AND (PopustIdIzRez<>PopustId) then begin
      FiksnaCenaOtroka := false;
      FiksnaCenaZnesek := 0;
    end;


    Obdelaj_TT_V_ceni_bivanja;

    if DnevneCene_prm then
      VpisOK := DmPremestitve.ZapisiVPremestitvePoDnevih(0,TipPr,ProstorId,Jezik,SifraPogodbe,3,StrToInt(Storitev_Id.text),Storitev_Ai,
                                       CenaBivAllPopusti(OsnovaBivanja),0,0,'A',TekociPrihod,TekociOdhod,skupinskinacinobracuna,0,PopustId,PopustOds,0,AgPopust,TekocaValuta,
                                       dmPremestitve.ObrokiOdIndeksa(cbObroki.ItemIndex),'D', 0,Globals.TekociObrat,0,0,0,
                                       dmPrijave.tblPrijaveREZERVACIJA_ID.asinteger, dmPrijave.tblPrijavePOSTAVKA_ID.asinteger,
                                       dmPrijave.tblPrijaveFIKSNA_CENA.AsString, FiksnaCenaZnesek, Korekcija_ceneZnesek)
    else
      DmPremestitve.ZapisiVPremestitve(0,0,TipPr,ProstorId,Jezik,SifraPogodbe,3,StrToInt(Storitev_Id.text),Storitev_Ai,
                                       CenaBivAllPopusti(OsnovaBivanja),0,0,'A',TekociPrihod,TekociOdhod,skupinskinacinobracuna,0,PopustId,PopustOds,0,AgPopust,TekocaValuta,
                                       dmPremestitve.ObrokiOdIndeksa(cbObroki.ItemIndex),'D', 0,Globals.TekociObrat,0,0,0, 0,0,0);


  {  Zapis Dajatev 1 }
    if VpisOK AND (not((Dajatev1_Id.text='')or(Dajatev1_Id.text='0'))) then
      if DnevneCene_prm then
        VpisOK := DmPremestitve.ZapisiVPremestitvePoDnevih(0,TipPr,ProstorId,Jezik,IND_CENIK{SifraPogodbe},4,StrToInt(Dajatev1_Id.text),Dajatev1_Ai,
                                                 Daj1Cena,0,0,'A',TekociPrihod,TekociOdhod,NacinObracuna,0,0,0,0,0,TekocaValutaTT,
                                                 '','D', 0,Globals.TekociObrat,0,0,0, 0,0, 'N', 0, 0)
      else
        DmPremestitve.ZapisiVPremestitve(0,0,TipPr,ProstorId,Jezik,IND_CENIK{SifraPogodbe},4,StrToInt(Dajatev1_Id.text),Dajatev1_Ai,Daj1Cena,0,0,'A',TekociPrihod,TekociOdhod,NacinObracuna,0,0,0,0,0,TekocaValutaTT,'','D', 0,Globals.TekociObrat,0,0,0, 0,0,0);

  {  Zapis Dajatev 2 }
    if VpisOK AND (not((Dajatev2_Id.text='')or(Dajatev2_Id.text='0'))) then
      if DnevneCene_prm then
        VpisOK := DmPremestitve.ZapisiVPremestitvePoDnevih(0,TipPr,ProstorId,Jezik,IND_CENIK{SifraPogodbe},4,StrToInt(Dajatev2_Id.text),Dajatev2_Ai,
                                                 Daj2Cena,0,0,'A',TekociPrihod,TekociOdhod,NacinObracuna,0,0,0,0,0,TekocaValutaTT,
                                                 '','D', 0,Globals.TekociObrat,0,0,0, 0,0, 'N',0, 0)
      else
        DmPremestitve.ZapisiVPremestitve(0,0,TipPr,ProstorId,Jezik,IND_CENIK{SifraPogodbe},4,StrToInt(Dajatev2_Id.text),Dajatev2_Ai,Daj2Cena,0,0,'A',TekociPrihod,TekociOdhod,NacinObracuna,0,0,0,0,0,TekocaValutaTT,'','D', 0,Globals.TekociObrat,0,0,0, 0,0,0);

    if false {VpisOK} {not DnevneCene_prm} then begin  { obdelava paketnih storitev }
    {  Zapis Dodatnih in zdravstvenih storitev }
      Sql1:=TFDQuery.create(self);
      Sql1.Sql.clear;
      if DnevneCene_prm then
        Sql1.sql.Add('select CS.VRSTA_STORITVE,CS.STORITEV_ID,CS.KOLICINA,CS.IZPIS_DANE,CS.SES_CENIK_AI,CS.DOVOLJEN_POPUST,CS.PER_STAY,'+
                            'P.CENIK_AI, Min(P.DAT_ZAC) D_od, Max(P.DAT_KON) D_do, coalesce(CSP.KOLICINA,1) KOL_PAKET '+
                     ' from PREMESTITEV P inner join CENIK_SEST CS on CS.CENIK_AI = P.CENIK_AI '+
                                                                ' and CS.VRSTA_STORITVE>4 '+
                                        ' left outer join CENIK_SEST CSP on CSP.CENIK_AI = P.CENIK_AI '+
                                                                      ' and CSP.VRSTA_STORITVE=1 '+
                     ' where P.PRIJAVA_ID='+IntToStr(dmprijave.tblPrijavePRIJAVA_ID.AsInteger)+' and P.VRSTA_STORITVE=3 '+
                     ' group by P.CENIK_AI, CS.VRSTA_STORITVE,CS.STORITEV_ID,CS.KOLICINA,CS.IZPIS_DANE,CS.SES_CENIK_AI,CS.DOVOLJEN_POPUST,CS.PER_STAY,CSP.KOLICINA'+
                     ' order by D_od')
      else
        Sql1.sql.Add('SELECT VRSTA_STORITVE,STORITEV_ID,KOLICINA,IZPIS_DANE,SES_CENIK_AI,DOVOLJEN_POPUST FROM CENIK_SEST WHERE (CENIK_AI='+
                      IntToStr(Storitev_Ai)+') AND (VRSTA_STORITVE>4)');
      sql1.ConnectionName:='DBRECEPC';
      sql1.Open;
      while not(sql1.EOF) do begin
        CenaDodStor:=CenaSestavine(sql1.fieldbyname('SES_CENIK_AI').AsInteger,TekocaValuta);
        stevecKolicine:=0;

        if DnevneCene_prm then begin
          Datum_od := sql1.fieldbyname('D_od').AsDateTime;
          Datum_do := sql1.fieldbyname('D_do').AsDateTime;
          Dolzina_Paketa := sql1.fieldbyname('KOL_PAKET').AsInteger;

          if sql1.fieldbyname('PER_STAY').AsInteger = 1 then
            KolikoDni_Paketov := 1
          else if ((Trunc(sql1.fieldbyname('D_do').AsDateTime) - Trunc(sql1.fieldbyname('D_od').AsDateTime)) div Dolzina_Paketa) = 0 then
            KolikoDni_Paketov := 1
          else
            KolikoDni_Paketov := (Trunc(sql1.fieldbyname('D_do').AsDateTime) - Trunc(sql1.fieldbyname('D_od').AsDateTime)) div Dolzina_Paketa;
          OstaneDni := 0;
        end
        else begin
          Datum_od := TekociPrihod;
          Datum_do := TekociOdhod;
          Dolzina_Paketa := Fdolzinapaketa;
          KolikoDni_Paketov := strtoint(kolicina.text);
        end;


        if (not (DnevneCene_prm and FiksnaCenaOtroka)) AND
           (not (Odbitek_prm AND (sql1.fieldbyname('VRSTA_STORITVE').asinteger=5) AND(CenaDodStor=0) AND FiksnaCenaOtroka)) then begin
//        if not (Odbitek_prm AND (sql1.fieldbyname('VRSTA_STORITVE').asinteger=5) AND(CenaDodStor=0) AND FiksnaCenaOtroka) then begin

      //    if (sql1.fieldbyname('DOVOLJEN_POPUST').AsInteger = 1) OR     {ni dovoljen popust}
      //       (sql1.fieldbyname('IZPIS_DANE').AsInteger = 0) then begin  {izpis na racunu}
          if (sql1.fieldbyname('DOVOLJEN_POPUST').AsInteger = 1) then begin     {ni dovoljen popust}
            Pop_Id := 0;
            Procent := 0;
          end
          else begin
            Pop_Id := PopustId;
            Procent := PopustOds;
          end;

          PostaviStrMestoStoritve(Globals.TekociObrat,sql1.fieldbyname('VRSTA_STORITVE').asinteger,sql1.fieldbyname('STORITEV_ID').asinteger, SM);
          if SM=0 then
            SM := Globals.TekociObrat;

          EnDan := Odbitek_prm AND ((Trunc(TekociOdhod)-Trunc(TekociPrihod))=1) AND (OdbitekNaDan<>1);

          while not(stevecKolicine = KolikoDni_Paketov)do begin
            if (sql1.fieldbyname('KOLICINA').asinteger=1)and (Dni>1) and
               ( (sql1.fieldbyname('VRSTA_STORITVE').asinteger in [6,11]) OR {èe je ena zdravstvena}
                 ((sql1.fieldbyname('VRSTA_STORITVE').asinteger=5)AND(CenaDodStor=0)) )
                then begin
                  if sql1.fieldbyname('VRSTA_STORITVE').asinteger in [6,11] then
                    NaDan := DmPremestitve.NaTretjiDan(Dolzina_Paketa)
                  else
                    NaDan := Dolzina_Paketa;
                  DmPremestitve.ZapisiVPremestitve(NaDan,0,TipPr,ProstorId,Jezik,SifraPogodbe,
                                sql1.fieldbyname('VRSTA_STORITVE').asinteger,
                                sql1.fieldbyname('STORITEV_ID').asinteger,
                                sql1.fieldbyname('SES_CENIK_AI').AsInteger,
                                CenaSPopustom(CenaDodStor,Procent,0{AgPopust}),
                                (sql1.fieldbyname('KOLICINA').asinteger),
                                sql1.fieldbyname('IZPIS_DANE').AsInteger,'N',
                                {TekociPrihod+((steveckolicine)*FdolzinaPaketa),TekociOdhod,}
                                Datum_od +((steveckolicine)*Dolzina_Paketa),
                                Datum_do -((KolikoDni_Paketov-steveckolicine-1)*Dolzina_Paketa),
                                skupinskinacinobracuna,0,Pop_Id,Procent,0,AgPopust,TekocaValuta,'','D', Storitev_Ai,SM,0,0,0, 0,0,0);
                end
                else begin
                  if (Dolzina_Paketa>1) AND (KolikoDni_Paketov>1) AND (stevecKolicine>0) then  //paket za veè dni, paket veèkrat --> pri prvem paketu je DS na 1.dan, pri saslednjek na zadnji dan
                    NaDan := Dolzina_Paketa
                  else
                    NaDan := 0;
                  if not (Odbitek_prm AND (CenaDodStor=0) AND EnDan) then
                    DmPremestitve.ZapisiVPremestitve(NaDan,0,TipPr,ProstorId,Jezik,SifraPogodbe,
                                  sql1.fieldbyname('VRSTA_STORITVE').asinteger,
                                  sql1.fieldbyname('STORITEV_ID').asinteger,
                                  sql1.fieldbyname('SES_CENIK_AI').AsInteger,
                                  CenaSPopustom(CenaDodStor,Procent,0{AgPopust}),
                                  (sql1.fieldbyname('KOLICINA').asinteger),
                                  sql1.fieldbyname('IZPIS_DANE').AsInteger,'N',
                                  Datum_od +((steveckolicine)*Dolzina_Paketa),
                                  Datum_do -((KolikoDni_Paketov-steveckolicine-1)*Dolzina_Paketa),
                                  skupinskinacinobracuna,0,Pop_Id,Procent,0,AgPopust,TekocaValuta,'','D', Storitev_Ai,SM,0,0,0, 0,0,0);
                end;
            stevecKolicine:=StevecKolicine+1;
          end;

          if (OstaneDni>0) AND (sql1.fieldbyname('KOLICINA').asinteger=1) AND (Dni>1) AND (OblikaPaketa=1) AND
             (sql1.fieldbyname('VRSTA_STORITVE').asinteger=5) AND (CenaDodStor=0) then begin

            {  ???
            CenaDodStor := DolociPovpCenoPribitka(Globals.TekociObrat,Storitev_Ai,
                                                  sql1.fieldbyname('VRSTA_STORITVE').asinteger,
                                                  sql1.fieldbyname('STORITEV_ID').asinteger,
                                                  TekocaValuta,Fdolzinapaketa,TekociPrihod);}
            for Iti:=1 to OstaneDni do
                    DmPremestitve.ZapisiVPremestitve(0,0,TipPr,ProstorId,Jezik,SifraPogodbe,
                                  sql1.fieldbyname('VRSTA_STORITVE').asinteger,
                                  sql1.fieldbyname('STORITEV_ID').asinteger,
                                  sql1.fieldbyname('SES_CENIK_AI').AsInteger,
                                  CenaSPopustom(CenaDodStor,Procent,0{AgPopust}),
                                  (sql1.fieldbyname('KOLICINA').asinteger),
                                  sql1.fieldbyname('IZPIS_DANE').AsInteger,'N',
                                  Datum_od +((steveckolicine)*Dolzina_Paketa) + (Iti-1),
                                  Datum_do -((KolikoDni_Paketov-steveckolicine-1)*Dolzina_Paketa) + (Iti-1),
                                  skupinskinacinobracuna,0,Pop_Id,Procent,0,AgPopust,TekocaValuta,'','D', Storitev_Ai,SM,0,0,0, 0,0,0);
          end;

        end;

        sql1.next;
      end;
      sql1.free;
    end;
  end;

  if VpisOK then begin
  {  Sprememba statusa prostora! }
    PostaviStatusSobe(Globals.TekociObrat,0,ProstorId,1, false);

  {  Inverti }
    IzprazniInverteRezervacije(StrToInt(Rezervacija_Id.text),StrToInt(Postavka_Id.text),TipPr,ProstorId,TekociPrihod,TekociOdhod,M_Z);
    if (Recepcija_prm='PALACE') then
      Invert_Zasedi_ST ( Globals.TekociObrat,0,TipPr,ProstorId,DatumObracuna,TekociOdhod,1,1,M_Z)
    else
      Invert_Zasedi_ST ( Globals.TekociObrat,0,TipPr,ProstorId,TekociPrihod,TekociOdhod,1,1,M_Z);

    if PrenosGost_id_v_rezerv_prm then begin
      if (PriimekInIme = ImeGosta_rez) AND (Gost_id_rez=0) then begin
        dmSql.exec('update REZERV_DOLOCILA set GOST_ID='+FloatToStr(dmPrijave.tblPrijaveGOST_ID.Value)+
                   ' where coalesce(STATUS,'' '') <> ''S'''+
                     ' and NAZIV_OSEBA = '''+ImeGosta_rez+''''+
                     ' and coalesce(GOST_ID,0) = 0 '+
                     ' and REZERVACIJA_ID = '+IntToStr(dmPrijave.tblPrijaveREZERVACIJA_ID.AsInteger) ,'DBRECEPC');
        dmKronologija.VpisiKronologijo(Globals.TekociObrat,TekocaOseba,now,'VPIS ID GOSTA V REZERVACIJO -P:'+dmprijave.tblPrijavePRIJAVA_ID.asstring+
                                                                                              ' -G:'+FloatToStr(dmPrijave.tblPrijaveGOST_ID.Value)+' -'+PriimekInIme+
                                                                                             ' REZ:'+IntToStr(dmPrijave.tblPrijaveREZERVACIJA_ID.AsInteger));

      end;
    end;
  end;

  if VpisOK then begin
  {  Poroèilo kuhinji }
    try
      PostaviPorociloZaKuhinjo;
    except
      on e:exception do begin
        ZapisiV_LOG_PRIJ(IntToStr(Globals.TekociObrat)+' '+ Pad(DateTimeToStr(Now),22)+'P:'+dmprijave.tblPrijavePRIJAVA_ID.asstring+' -'+PriimekInIme,'4 - ERR :'+e.message);
      end;
    end;

  {  kronologija }
    if KasnejsiPrihod AND (dmPrijave.TblPrijaveDat_Pri.value<DatumObracuna) then
      opis:='VPIS PRIJAVE NAZAJ  -P:'+dmprijave.tblPrijavePRIJAVA_ID.asstring+' -'+PriimekInIme+' -S:'+STORITEV.text+' -Soba:'+PROSTOR_ID.text+' -Odhod:'+FormatDateTime('dd.mm.yyyy',Int(TekociOdhod))
    else
      opis:='VPIS PRIJAVE GOSTA  -P:'+dmprijave.tblPrijavePRIJAVA_ID.asstring+' -'+PriimekInIme+' -S:'+STORITEV.text+' -Soba:'+PROSTOR_ID.text+' -Odhod:'+FormatDateTime('dd.mm.yyyy',Int(TekociOdhod));
    try
      dmKronologija.VpisiKronologijo(Globals.TekociObrat,TekocaOseba,now,Opis);
      dmKronologija.gdpr_gost(TekocaOseba, dmPrijave.tblPrijaveGost_id.AsFloat, 1, 'HIS', c_gdrp_prijava);
    except
      on e:exception do begin
        ZapisiV_LOG_PRIJ(IntToStr(Globals.TekociObrat)+' '+ Pad(DateTimeToStr(Now),22)+'P:'+dmprijave.tblPrijavePRIJAVA_ID.asstring+' -'+PriimekInIme,'5 - ERR :'+e.message);
      end;
    end;


    try
      PrenesiRezerviraneStorGostu(PopustId,PopustOds);
    except
      on e:exception do begin
        ZapisiV_LOG_PRIJ(IntToStr(Globals.TekociObrat)+' '+ Pad(DateTimeToStr(Now),22)+'P:'+dmprijave.tblPrijavePRIJAVA_ID.asstring+' -'+PriimekInIme,'6 - ERR :'+e.message);
      end;
    end;


    Na_Sobo := Storitve_NaSobo(3,StrToInt(Storitev_Id.text));
    if Na_Sobo=0 then
      try
        Obdelaj_DoplaciloSoba(ProstorId,TipPr,dlgPrijave.PopustOds);
      except
        on e:exception do begin
          ZapisiV_LOG_PRIJ(IntToStr(Globals.TekociObrat)+' '+ Pad(DateTimeToStr(Now),22)+'P:'+dmprijave.tblPrijavePRIJAVA_ID.asstring+' -'+PriimekInIme,'7 - ERR :'+e.message);
        end;
      end;

    if (Recepcija_prm='CATEZ') AND (Na_Sobo=0) AND (PopustId=0) then
      try
        Obdelaj_SU(ProstorId,TipPr,SifraPogodbe,true);
      except
        on e:exception do begin
          ZapisiV_LOG_PRIJ(IntToStr(Globals.TekociObrat)+' '+ Pad(DateTimeToStr(Now),22)+'P:'+dmprijave.tblPrijavePRIJAVA_ID.asstring+' -'+PriimekInIme,'8 - ERR :'+e.message);
        end;
      end;


    if (Sif_Doplacilo_prm<>0) then
      try
        PrenesiDoplaciloNadstandard(StrToInt(Storitev_Id.text),TipPr);
      except
        on e:exception do begin
          ZapisiV_LOG_PRIJ(IntToStr(Globals.TekociObrat)+' '+ Pad(DateTimeToStr(Now),22)+'P:'+dmprijave.tblPrijavePRIJAVA_ID.asstring+' -'+PriimekInIme,'9 - ERR :'+e.message);
        end;
      end;

    try
      if (Recepcija_prm='KRKA_ZDR') then
        PrenesiZdravstvoTipPrograma;

      if (SifPrijavnina_prm<>0) AND cbPrijavnina.Visible AND (cbPrijavnina.ItemIndex=1) then
        PrenesiPrijavnino(dlgPrijave.PopustOds, StarostGosta);

      PrenesiTelefoneGostu(ProstorId);
      PrenesiNeplacaneStorGosta;

      if (Recepcija_prm='KRKA_ZDR') AND SpremembaP_TG then
        frmPrijavaTipi.ZapisiPrijaviTipeGostov(FNovaPrijava);

      if SifKavcija1_prm<>0 then
         PrenesiKavcijoGostu(1, SifKavcija1_prm);
      if SifKavcija2_prm<>0 then
         PrenesiKavcijoGostu(2, SifKavcija2_prm);

    except
      on e:exception do begin
        ZapisiV_LOG_PRIJ(IntToStr(Globals.TekociObrat)+' '+ Pad(DateTimeToStr(Now),22)+'P:'+dmprijave.tblPrijavePRIJAVA_ID.asstring+' -'+PriimekInIme,'10 - ERR :'+e.message);
      end;
    end;

    if PrijavaDodatno_prm AND grdDodatne.Visible AND
       (grdDodatne.Cells[1,grdDodatne.RowCount-1]<>'') then
      PrenesiDodatneStoritveGostu;



    dlggosti.OhraniGosta_id := 0;


    {dmPrijave.tblPrijaveZAPORED_DT_ID.AsInteger := NovaZaporednaStevilka(DomTuj);
    dmprijave.tblprijave.post;}


    if (izbranasoba=-9999)or(izbranasoba=-99999) then begin
      izbranasoba:=-9999;
      IzbranKart_ai := 0;
      Oskupina:=dmPrijave.tblPrijaveSKUPINA_ID.asinteger;
      Otipgosta:=dmPrijave.tblPrijaveTIP_GOST_ID.asinteger;
      Otipprogram:=dmPrijave.tblPrijaveTIP_PROGRAM_ID.asinteger;
      OProdKanal:=dmPrijave.tblPrijaveTIP_PK_ID.asinteger;
      ONosilec:=dmPrijave.tblPrijaveNOSILEC_ID.asinteger;
      Orezervacija:=dmPrijave.tblPrijaveREZERVACIJA_ID.asinteger;
      Opostavka:=dmPrijave.tblPrijavePOSTAVKA_ID.asinteger;
      ODatPri:=dmPrijave.tblPrijaveDAT_PRI.value;
      Odatodh:=dmPrijave.tblPrijaveDAT_ODH.value;
      OobrokP:=dmPrijave.tblPrijaveTIP_OBROK_P.asstring;
      OobrokO:=dmPrijave.tblPrijaveTIP_OBROK_O.asstring;
      OPostrezba:=cbObroki.ItemIndex;
      OURA_Z:=dmPrijave.tblPrijaveURA_Z.asinteger;
      OURA_K:=dmPrijave.tblPrijaveURA_K.asinteger;
      OURA_V:=dmPrijave.tblPrijaveURA_V.asinteger;
      Oalizaseda:=dmPrijave.tblPrijaveALI_ZASEDA_LEZ.asstring;
      OOpomba:=dmPrijave.tblPrijaveOpomba.asstring;

      {ohrani gosta}
      if OhraniGosta_prm OR (Recepcija_prm='KAMP') {OR (Recepcija_prm='BLED_GHT')} OR (Recepcija_prm='PALACE') OR
                            (Recepcija_prm='KRKA_ZDR') OR (Recepcija_prm='OLIMJE') then begin
        dlggosti.OhraniGosta_id := dmPrijave.TblPrijaveGost_Id.Value;
      end;

      {dmprijave.tblprijave.post;}

    end
    else begin
      if izbranaSoba<0 then begin
        izbranasoba:=-10000;
        {dmprijave.tblprijave.post;}
      end
      else begin
        {dmprijave.tblprijave.post;}
      end;
    end;

    try
      dmCheckPTT.SprostiTelefon(ProstorId,Globals.TekociObrat,dmprijave.tblPrijavePRIJAVA_ID.AsInteger);
    except
      on e:exception do begin
        ZapisiV_LOG_PRIJ(IntToStr(Globals.TekociObrat)+' '+ Pad(DateTimeToStr(Now),22)+'P:'+dmprijave.tblPrijavePRIJAVA_ID.asstring+' -'+PriimekInIme,'11 - ERR :'+e.message);
      end;
    end;

    if Facility then begin
      if (dmPrijave.tblPrijaveREZERVACIJA_ID.AsInteger <> 0) AND
         (RezervacijaSobe <>  ProstorId) AND (RezervacijaSobe <> 0) AND (RezervacijaSobe <> -999999) then
        dmCheckPTT.ZapisiFacility(4, dmprijave.tblPrijaveREZERVACIJA_ID.AsInteger,dmprijave.tblPrijavePOSTAVKA_ID.AsInteger, RezervacijaSobe,RezervacijaSobe);

      dmCheckPTT.ZapisiFacility(1, dmprijave.tblPrijavePRIJAVA_ID.AsInteger,0, ProstorId,ProstorId);
    end;

    if Rampe_prm AND Rampe_SamoPrijava_prm AND (dmPrijave.tblPrijaveREZERVACIJA_ID.AsInteger <> 0) then begin
      SpremeniPodatkeRampe;
    end;



    try
      dmGosti.PostaviSteviloBivanj(DmPrijave.TblPrijaveGost_Id.Value, 1);
    except
      on e:exception do begin
        ZapisiV_LOG_PRIJ(IntToStr(Globals.TekociObrat)+' '+ Pad(DateTimeToStr(Now),22)+'P:'+dmprijave.tblPrijavePRIJAVA_ID.asstring+' -'+PriimekInIme,'12 - ERR :'+e.message);
      end;
    end;

  {$IFDEF HIT_GOST}
    if HIT_GOST_prm then
      try
        Sprejemna_Tabela(1,Globals.TekociObrat,
                         AppGlob.UporabniskoIme,
                         DmPrijave.TblPrijaveGost_Id.Value,
                         dmPrijave.tblPrijaveDAT_PRI.value,
                         dmPrijave.tblPrijaveDAT_ODH.value);

      {  if (not PisiMetra_prm) AND TiskajNalepko_prm then
          Tiskaj_Nalepko(DmPrijave.TblPrijaveGost_Id.Value,
                         ProstorId,
                         Priimek,Ime,
                         storitev.text,
                         dmPrijave.tblPrijaveDAT_PRI.value,
                         dmPrijave.tblPrijaveDAT_ODH.value); }

      except
        MessageDlg(PrevedenTekst('Napaka pri povezavi z IR'),mtError,[mbOk],0);
      end;
  {$ENDIF}

    if Oracle AND Transaction_prm then
      dmBazeRos.DBRECEPCIJA.Commit;

    {if KasnejsiPrihod AND (dmPrijave.TblPrijaveDat_Pri.value<DatumObracuna) then
      DolociSaldoZaPopravek;}


                       {Obrat,Prijava,Placnik,Soba,CenikAi : LongInt;
                        ImeGosta,ImeStor : string;
                        DatumOd,DatumDo : TDateTime;}
    try
      K2 := false;
      if FKart_ai = 0 then
        ChipOK := VpisGostaKartPrijOK(Globals.TekociObrat,TekocaPrijava,
                                      dmPrijave.TblPrijaveGost_Id.Value,
                                      dmprijave.tblPrijaveSKUPINA_ID.asInteger,
                                      ProstorId,Storitev_Ai,
                                      PriimekInIme,Storitev.Text,
                                      TekociPrihod,TekociOdhod,
                                      dmPrijave.tblPrijaveTIP_GOST_ID.asInteger,
                                      dmPrijave.tblPrijavePLACILO_ID.AsInteger, K1, K2)
      else
        ChipOK := VpisGostaIzPredpripraveKartPrijOK(FKart_ai,Globals.TekociObrat,TekocaPrijava,
                                                    dmPrijave.TblPrijaveGost_Id.Value,
                                                    dmprijave.tblPrijaveSKUPINA_ID.asInteger,
                                                    ProstorId,Storitev_Ai,
                                                    PriimekInIme,Storitev.Text,
                                                    TekociPrihod,TekociOdhod,
                                                    dmPrijave.tblPrijaveTIP_GOST_ID.asInteger,
                                                    dmPrijave.tblPrijavePLACILO_ID.AsInteger);

      if ChipOK then begin
        if SifChipKart_prm<>0 then
          PrenesiChipKarticoGostu(true, 1, SifChipKart_prm);
        if K2 AND (SifChipKart2_prm<>0) then
          PrenesiChipKarticoGostu(true, 2, SifChipKart2_prm);
      end;

    except
      on e:exception do begin
        ZapisiV_LOG_PRIJ(IntToStr(Globals.TekociObrat)+' '+ Pad(DateTimeToStr(Now),22)+'P:'+dmprijave.tblPrijavePRIJAVA_ID.asstring+' -'+PriimekInIme,'13 - ERR :'+e.message);
      end;
    end;

    if (Recepcija_prm='BLED_GHT') AND IzpisiObrazecOK then
      IzpisiObrazec(0);

    if (Recepcija_prm='CATEZ') AND (KampStopnica_prm<>0) AND (OsnovaBivanja=0) then
      Obdelaj_KampStopnico(TipPr,ProstorId, true, TekociPrihod);


  {$IFDEF HIT_GOST}
    if HIT_GOST_prm then
      try
        if (not PisiMetra_prm) AND TiskajNalepko_prm then
          Tiskaj_Nalepko(DmPrijave.TblPrijaveGost_Id.Value,
                         Stev_OznakaSobe_N(Globals.TekociObrat,ProstorId),
                         Priimek,Ime,
                         storitev.text,
                         dmPrijave.tblPrijaveDAT_PRI.value,
                         dmPrijave.tblPrijaveDAT_ODH.value);

      except
        MessageDlg(PrevedenTekst('Napaka pri izpisu nalepke'),mtError,[mbOk],0);
      end;
  {$ENDIF}

    if TiskajListke_prm then begin
      try
        if frmListek = nil then begin
          frmListek:=TfrmListek.create(self);
          KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmListek');
          Prevedi_formo(16, frmListek);
        end;

        frmListek.Tiskaj_Listke(DmPrijave.TblPrijavePrijava_id.AsInteger, 'A');
      finally
        frmListek.Free;
        frmListek:=Nil;
      end;
    end;

    if TiskajAkcija_prm then begin         { prijava novega gosta }
      dmPremestitve.ObdelajAkcija_kuponi(0, dmPrijave.TblPrijavePrijava_id.AsInteger,
                                            dmPrijave.tblPrijaveDAT_PRI.value,
                                            dmPrijave.tblPrijaveDAT_ODH.value, 0);
    end;

    if TiskajAkcija_prm AND (IzbranaSoba<>-99999) then begin
      PripaziLista_Akcija_kuponi;
    end;


    {if TiskajVoucher_prm then begin
      try
        if frmVocher = nil then begin
          frmVocher:=TfrmVocher.create(self);
          KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmVocher');
          Prevedi_formo(16, frmVocher);
        end;

        frmVocher.Tiskaj_Listke(DmPrijave.TblPrijavePrijava_id.AsInteger, 'A');
      finally
        frmVocher.Free;
        frmVocher:=Nil;
      end;
    end;}


    if Prijava_BlokiranaSoba_prm then begin
      BrisanjeBLOKIRANE_SOBE;
    end;

    if eTurizem_prm then
      dmGosti.Obdelaj_eTurizem_podatke(1, dmprijave.tblPrijavePRIJAVA_ID.AsInteger, DmPrijave.TblPrijaveGost_Id.Value, 0);

    // Vpis iz rooming liste (Onlinecheckin)
    // - nastavimo PRIJAVA_ID in KART_AI v REZERV_GOSTI
    if VpisOK and isPrijavaIzRoomingListe then
    begin
      dmSQL.Exec('UPDATE REZERV_GOSTI SET PRIJAVA_ID = ' + dmPrijave.tblPrijavePRIJAVA_ID.asString +  ',' +
                   ' KART_AI = ' +  IntToStr(dmKartPrij.Kart_ai) +
                   ' WHERE REZERV_GOSTI_AI = ' + IntToStr(rmRezervGostAi), 'DBRECEPC');
      isPrijavaIzRoomingListe := False;
    end;


//    Rez_KK
    if Obdelaj_SixPay_prm and Rezerviraj_SixPay_prm then
      Obdelaj_Rez_KK;



    VpisOK := True;
  end
  else begin
    VpisOK := False;
    if Oracle AND Transaction_prm then
      dmBazeRos.DBRECEPCIJA.RollBack;
  end;

EXCEPT

  on e:exception do begin

    ZapisiV_LOG_PRIJ(IntToStr(Globals.TekociObrat)+' '+ Pad(DateTimeToStr(Now),22)+'P:'+dmprijave.tblPrijavePRIJAVA_ID.asstring+' -'+PriimekInIme,'14 - ERR :'+e.message);

    VpisOK := False;
    if Oracle AND Transaction_prm then
      dmBazeRos.DBRECEPCIJA.RollBack
    else begin
      if dmprijave.tblPrijavePRIJAVA_ID.AsInteger = TekocaPrijava then begin
        dmSQL.Exec('delete from PRIJAVA where PRIJAVA_ID='+IntToStr(TekocaPrijava), 'dbRecepc');
        dmSQL.Exec('delete from PREMESTITEV where PRIJAVA_ID='+IntToStr(TekocaPrijava), 'dbRecepc');
        dmSQL.Exec('delete from PRIJAVA_OBROKI where PRIJAVA_ID='+IntToStr(TekocaPrijava), 'dbRecepc');
        dmSQL.Exec('delete from KARTPRIJ where PRIJAVA_ID='+IntToStr(TekocaPrijava), 'dbRecepc');
        dmSQL.Exec('delete from TELPRIJ where PRIJAVA_ID='+IntToStr(TekocaPrijava), 'dbRecepc');
        dmSQL.Exec('delete from KNJIGA_GOSTOV where PRIJAVA_ID='+IntToStr(TekocaPrijava), 'dbRecepc');
      end;
    end;

  end;
 { if Prevedi_prm then
    Tekst := 'Upis prijave gosta nije uspeo! Ponovi radnjo.'
  else
    Tekst := 'Zapis prijave ni uspel! Ponovi prijavo.';

  MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);  }
END;

  if not VpisOK then begin
    try
      if dmprijave.tblPrijavePRIJAVA_ID.AsInteger = TekocaPrijava then begin
        dmSQL.Exec('delete from PRIJAVA where PRIJAVA_ID='+IntToStr(TekocaPrijava), 'dbRecepc');
        dmSQL.Exec('delete from PREMESTITEV where PRIJAVA_ID='+IntToStr(TekocaPrijava), 'dbRecepc');
        dmSQL.Exec('delete from PRIJAVA_OBROKI where PRIJAVA_ID='+IntToStr(TekocaPrijava), 'dbRecepc');
        dmSQL.Exec('delete from KARTPRIJ where PRIJAVA_ID='+IntToStr(TekocaPrijava), 'dbRecepc');
        dmSQL.Exec('delete from TELPRIJ where PRIJAVA_ID='+IntToStr(TekocaPrijava), 'dbRecepc');
        dmSQL.Exec('delete from KNJIGA_GOSTOV where PRIJAVA_ID='+IntToStr(TekocaPrijava), 'dbRecepc');
      end;
    except
    end;

    if Prevedi_prm then
      Tekst := '!!!  UPIS PRIJAVE GOSTA NIJE USPEO! PONOVI RADNJO.  !!!'
    else
      Tekst := '!!!  ZAPIS PRIJAVE GOSTA NI USPEL! PONOVI PRIJAVO.  !!!';
    MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
    try
      dmKronologija.VpisiKronologijo(Globals.TekociObrat,TekocaOseba,now,'NAPAKA PRIJAVE GOSTA -P:'+dmprijave.tblPrijavePRIJAVA_ID.asstring+' -'+PriimekInIme+' -Soba:'+PROSTOR_ID.text+' -Odhod:'+FormatDateTime('dd.mm.yyyy',Int(TekociOdhod)));
    except
    end;
  end;

  if VpisOK then begin
    if (IzbranaSoba=-9999) {OR ((izbranaSoba<0) AND (IzbranaRez=0)) !!!!?????} then begin
    {if (izbranaSoba<0) AND (IzbranaRez=0) then begin}
      dmprijave.tblprijave.insert;
      zacetek;
      FTestiraj := true;
    end;
  end
  else
    close;

  pnlButtons.Enabled := true;

end;

procedure TdlgPrijave.PotrditevPremestitve;
var Sql1:TFDQuery;
    Pop_Id,PopustId,TipPr,Prostorid,Jezik:LongInt;
    Procent:Double;
    CenaDajatve,CenaDodStor:Double;
    NaDan,M_Z,PrviM_Z,StevecKolicine:integer;
    Opis,PriimekInIme,Priimek,Ime:string;
    Z,K,V,SifraZ,SifraK,SifraV:Integer;
    ZakleniPTT, EnDan,ObdelajCelPaket : boolean;
    Tekst : string;
    NacinObracuna,Iti, SM : Integer;

  DatPlac_B,DatPlac_D1,DatPlac_D2 : TDateTime;
  RacIdPlac_B,RacZapPlac_B,
  RacIdPlac_D1,RacZapPlac_D1,
  RacIdPlac_D2,RacZapPlac_D2 : Integer;


  procedure PreveriInObdelajPakete;
  var
    dmSQLtmp : TdmSql;
    Cena,C1,C2, Popust : Double;
    CenaSIT_str,CenaVLT_str : string;
    Cen_AI,Oblika : integer;
  begin
    dmSQLtmp:=TdmSql.Create(nil);

    dmSQLtmp.Query('select PRIJAVA_ID, PREMESTITEV_ID, VRSTA_STORITVE, STORITEV_ID, POGODBA_ID, '+
                          'CENIK_AI, OBLIKA_STORITVE, VALUTA_ID, POPUST_ODS, AG_POPUST_ODS, OBRAT_ID, DAT_ZAC '+
                   ' from PREMESTITEV '+
                  ' where OBLIKA_STORITVE = 1 '+
                    ' and VRSTA_STORITVE ='+IntToStr(Paketi)+
                    ' and STATUS='+#39+'A'+#39+
                    ' and PRIJAVA_ID = '+IntToStr(TekocaPrijava), 'dbRecepc');
    if not dmSQLtmp.SQL.Eof then begin
      while (not dmSQLtmp.SQL.Eof) do begin

        Cena := CenaStoritveNaDan_Paket(dmSQLtmp.SQL.FieldByName('POGODBA_ID').AsInteger,
                                        dmSQLtmp.SQL.FieldByName('OBRAT_ID').AsInteger,
                                        dmSQLtmp.SQL.FieldByName('VRSTA_STORITVE').AsInteger,
                                        dmSQLtmp.SQL.FieldByName('STORITEV_ID').AsInteger,
                                        dmSQLtmp.SQL.FieldByName('VALUTA_ID').AsInteger,
                                        dmSQLtmp.SQL.FieldByName('DAT_ZAC').AsDateTime, TekociOdhod,
                                        Cen_AI, Oblika);

        if dmSQLtmp.SQL.FieldByName('AG_POPUST_ODS').AsFloat <> 0 then
          Cena := Cena * (100-dmSQLtmp.SQL.FieldByName('AG_POPUST_ODS').AsFloat) / 100;
        if dmSQLtmp.SQL.FieldByName('POPUST_ODS').AsFloat <> 0 then
          Cena := Cena * (100-dmSQLtmp.SQL.FieldByName('POPUST_ODS').AsFloat) / 100;

        if dmSQLtmp.SQL.FieldByName('VALUTA_ID').AsInteger=VodilnaValuta_prm then begin
          C1:=Cena;
          C2:=0;
        end
        else begin
          C1:=0;
          C2:=Cena;
        end;

        str(C1:15:5,CenaSIT_str);
        str(C2:15:5,CenaVLT_str);

        dmsql.Exec('update PREMESTITEV set CENA_SIT = '+CenaSIT_str+
                                        ', CENA_VLT = '+CenaVLT_str+
                                        ', CENIK_AI = '+IntToStr(Cen_AI)+
                                        ', DAT_KON = '+FormatSQLDate(TekociOdhod)+
                    ' where OBLIKA_STORITVE = 1 '+
                      ' and VRSTA_STORITVE = '+IntToStr(Paketi)+
                      ' and STORITEV_ID = '+IntToStr(dmSQLtmp.SQL.FieldByName('STORITEV_ID').AsInteger)+
                      ' and PREMESTITEV_ID = '+IntToStr(dmSQLtmp.SQL.FieldByName('PREMESTITEV_ID').AsInteger)+
                      ' and PRIJAVA_ID = '+IntToStr(TekocaPrijava), 'dbRecepc');

        dmSQLtmp.SQL.Next;
      end;
    end;

    dmSQLtmp.Free;
    dmSQLtmp:=Nil;
  end;

  function JeSprememba : boolean;
  begin
    Result := (PrvaSoba<>ProstorId) OR
              (PrviM_Z<>M_Z) OR
              (PrviOdhod <> TekociOdhod) OR
              (PrvoBivanje_ai<>Storitev_Ai) OR (PrvaValuta<>StrToInt(Valuta_id.text)) OR (PrviPopust<>PopustId) OR
              (PrviAgPopust<>dlgPrijave.AgPopust) OR
              (PrvaTT1_ai <> Dajatev1_ai) OR (PrvaTT2_ai <> Dajatev2_ai) OR
//              (PrvaCenaBiv<>CenaBivAllPopusti(OsnovaBivanja)) OR
              (PrvaCenaDaj1<>Daj1Cena) OR (PrvaCenaDaj2<>Daj2Cena) OR
              (PrviObroki <> dmPremestitve.ObrokiOdIndeksa(cbObroki.ItemIndex));
  end;

var
  K1, K2 : boolean;
begin
{  DmPremestitve.ZapisiVPremestitve
  (Èez_koliko_dni,Tip_Prostora,ProstorId,Jezik,PogodbaId,VrstaStoritve,StoritevId,CenikAi,
  CenaZaVnos,Kolicina,status,Datum_zacetka,Datum_konca,PopustId,Procent_popusta); }


// ÈATEŽ - spremenba storitve PHOBS --> ROS ==> AgPopust=0
  if (Recepcija_prm='CATEZ') AND (AgPopust<>0) AND (PrvoBivanje_ai <> Storitev_ai) then begin
    AgPopust := 0;
    dmPrijave.tblPrijaveFIKSNA_CENA.AsString := 'N';
  end;

  pnlButtons.Enabled := false;
  Stop := false;
  if not PodatkiOK then begin
    Stop := true;
    pnlButtons.Enabled := true;
    Exit;
  end;

  try
    if Oracle AND Transaction_prm then begin
      dmSQL.Exec('COMMIT', 'dbRecepc');
      dmBazeROS.dbRecepcija.Commit;

      if dmBazeRos.DBRECEPCIJA.InTransaction then
        dmBazeRos.DBRECEPCIJA.Commit;
    end;
  except
  end;

  if Oracle AND Transaction_prm then
    dmBazeRos.DBRECEPCIJA.StartTransaction;
TRY
  {dodloèimo tekoèo premestitev}
  TekocaPremestitev:=SteviloPremestitev(TekocaPrijava);
  PriimekInIme:=Trim(Podatki1.text);
  Priimek      := Trim(Edit1.Text);
  Ime          := Trim(Edit2.Text);

  M_Z:=SifraSpola;
  PrviM_Z:=PrvaSifraSpola;
  TipPr:=strtoint(tip_prostor_id.text);
  ProstorId:=strtoint(prostor_id.text);
  Jezik:=strtoint(jezikovna_skupina.text);
  if popust_id.text='' then PopustId:=0
                       else PopustId:=StrToInt(Popust_id.text);

  DatPlac_B := 0;
  RacIdPlac_B := 0;
  RacZapPlac_B := 0;
  DatPlac_D1 := 0;
  RacIdPlac_D1 := 0;
  RacZapPlac_D1 := 0;
  DatPlac_D2 := 0;
  RacIdPlac_D2 := 0;
  RacZapPlac_D2 := 0;


  if {(not DnevneCene_prm) AND} JeSprememba then begin

    dmSQL.Query('select DAT_PLACILO, RACUN_ID_PLACILO, RACUN_ZAP_PLACILO '+
                 ' from PREMESTITEV '+
                ' where STATUS = '+#39+'A'+#39+
                  ' and VRSTA_STORITVE = 3 '+
                  ' and PRIJAVA_ID = '+IntToStr(TekocaPrijava), 'DBRECEPC');
    if (not dmSQL.Prazno) then begin
      DatPlac_B := dmSQL.SQL.FieldByName('DAT_PLACILO').AsDateTime;
      RacIdPlac_B := dmSQL.SQL.FieldByName('RACUN_ID_PLACILO').AsInteger;
      RacZapPlac_B := dmSQL.SQL.FieldByName('RACUN_ZAP_PLACILO').AsInteger;
    end;

    if not((Dajatev1_Id.text='')or(Dajatev1_Id.text='0'))then begin
      dmSQL.Query('select PREMESTITEV.DAT_PLACILO, PREMESTITEV.RACUN_ID_PLACILO, PREMESTITEV.RACUN_ZAP_PLACILO '+
                   ' from PREMESTITEV,STORITEV '+
                  ' where (STORITEV.KRITERIJ_ID_1 in ('+Kriterij_TT_prm+') or 0 in ('+Kriterij_TT_prm+')) '+
                    ' and PREMESTITEV.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE '+
                    ' and PREMESTITEV.STORITEV_ID=STORITEV.STORITEV_ID '+
                    ' and PREMESTITEV.STATUS = '+#39+'A'+#39+
                    ' and PREMESTITEV.VRSTA_STORITVE = 4 '+
                    ' and PREMESTITEV.PRIJAVA_ID = '+IntToStr(TekocaPrijava), 'DBRECEPC');
      if (not dmSQL.Prazno) then begin
        DatPlac_D1 := dmSQL.SQL.FieldByName('DAT_PLACILO').AsDateTime;
        RacIdPlac_D1 := dmSQL.SQL.FieldByName('RACUN_ID_PLACILO').AsInteger;
        RacZapPlac_D1 := dmSQL.SQL.FieldByName('RACUN_ZAP_PLACILO').AsInteger;
      end;
    end;

    if not((Dajatev2_Id.text='')or(Dajatev2_Id.text='0'))then begin
      dmSQL.Query('select PREMESTITEV.DAT_PLACILO, PREMESTITEV.RACUN_ID_PLACILO, PREMESTITEV.RACUN_ZAP_PLACILO '+
                   ' from PREMESTITEV,STORITEV '+
                  ' where (STORITEV.KRITERIJ_ID_1 not in ('+Kriterij_TT_prm+') or 0 in ('+Kriterij_TT_prm+')) '+
                    ' and PREMESTITEV.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE '+
                    ' and PREMESTITEV.STORITEV_ID=STORITEV.STORITEV_ID '+
                    ' and PREMESTITEV.STATUS = '+#39+'A'+#39+
                    ' and PREMESTITEV.VRSTA_STORITVE = 4 '+
                    ' and PREMESTITEV.PRIJAVA_ID = '+IntToStr(TekocaPrijava), 'DBRECEPC');
      if (not dmSQL.Prazno) then begin
        DatPlac_D2 := dmSQL.SQL.FieldByName('DAT_PLACILO').AsDateTime;
        RacIdPlac_D2 := dmSQL.SQL.FieldByName('RACUN_ID_PLACILO').AsInteger;
        RacZapPlac_D2 := dmSQL.SQL.FieldByName('RACUN_ZAP_PLACILO').AsInteger;
      end;
    end;


    {Odstranimo premestitve planirane naprej}
    BrisiStatusB(TekocaPrijava);

    ObdelajCelPaket := false;
    if Odbitek_prm AND (trunc(TekociPrihod)=DatumObracuna) then begin
      try
        dmSQL.Query('select PREMESTITEV.DAT_ZAC '+
                    'from PREMESTITEV,CENIK_SEST '+
                    'where PREMESTITEV.CENIK_AI = CENIK_SEST.CENIK_AI '+
                     ' and CENIK_SEST.VRSTA_STORITVE > 4 '+
                     ' and PREMESTITEV.VRSTA_STORITVE = 3 '+
                     ' and PREMESTITEV.STATUS = '+#39+'A'+#39+
                     ' and PREMESTITEV.RACUN_ID_PLACILO is null '+
                     ' and PREMESTITEV.CENIK_AI = '+IntToStr(Storitev_Ai) +
                     ' and PREMESTITEV.PRIJAVA_ID = '+IntToStr(TekocaPrijava), 'DBRECEPC');

        if (not dmSQL.Prazno) then begin
          TekociPrihod := dmSQL.SQL.FieldByName('DAT_ZAC').AsDateTime;
          ObdelajCelPaket := true;
          DolocisteviloPaketov(false);
        end;
      except
      end;
    end;

    NacinObracuna := 0;
    try
      dmSQL.Query('select MAX(NAC_OBR_STORITEV) as NAC_OBR_STORITEV '+
                  'from PREMESTITEV '+
                  'where PREMESTITEV.VRSTA_STORITVE = 4 '+
                   ' and PREMESTITEV.STATUS = '+#39+'A'+#39+
                   ' and PREMESTITEV.PRIJAVA_ID = '+IntToStr(TekocaPrijava), 'DBRECEPC');

      if (not dmSQL.Prazno) then begin
        NacinObracuna := dmSQL.SQL.FieldByName('NAC_OBR_STORITEV').AsInteger;
      end;
    except
    end;


    {èe se je spremenilo bivanje ali valuta potem briši dodatne in zdr storitve}
    {if not((PrvoBivanje_ai=Storitev_Ai)and(PrvaValuta=StrToInt(Valuta_id.text)))then}
    if (PrvoBivanje_ai<>Storitev_Ai) OR (PrvaValuta<>StrToInt(Valuta_id.text)) OR (PrviPopust<>PopustId) OR ObdelajCelPaket then
      BrisiDodatneStoritve(TekocaPrijava,PrvoBivanje_ai,trunc(TekociPrihod)+1);

    {èe se je skrajšalo bivanje potem briši presežene dodatne in zdr storitve}
    if (PrvoBivanje_ai=Storitev_Ai)and(PrvaValuta=StrToInt(Valuta_id.text))and(PrviPopust=PopustId)and
       (trunc(TekociOdhod)<trunc(PrviOdhod))then
      BrisiDodatneStoritve(TekocaPrijava,PrvoBivanje_ai,trunc(TekociOdhod)+1);

    {Premestitve z statusom A priredimo Dat_kon in status èe je potrebno}
    if trunc(TekociPrihod)<=DatumObracuna
      then dmsql.exec('UPDATE PREMESTITEV SET DAT_KON='+FormatSQLDate(TekociPrihod)+
                           ', STATUS='+#39+'N'+#39+
                      ' WHERE PRIJAVA_ID='+IntToStr(TekocaPrijava)+
                        ' AND VRSTA_STORITVE < 5 ' +
                        ' AND STATUS='+#39+'A'+#39,'DBRECEPC')
      else dmsql.exec('UPDATE PREMESTITEV SET DAT_KON='+FormatSQLDate(TekociPrihod)+
                      ' WHERE PRIJAVA_ID='+IntToStr(TekocaPrijava)+
                        ' AND VRSTA_STORITVE < 5 ' +
                        ' AND STATUS='+#39+'A'+#39,'DBRECEPC');


  {  Zapis Bivanja }
    if DnevneCene_prm then
      {VpisOK :=} DmPremestitve.ZapisiVPremestitvePoDnevih(0,TipPr,ProstorId,Jezik,SifraPogodbe,3,StrToInt(Storitev_Id.text),Storitev_Ai,
                                       CenaBivAllPopusti(OsnovaBivanja),0,0,'A',TekociPrihod,TekociOdhod,skupinskinacinobracuna,0,PopustId,PopustOds,0,AgPopust,TekocaValuta,
                                       dmPremestitve.ObrokiOdIndeksa(cbObroki.ItemIndex),'D', 0,Globals.TekociObrat,0,0,0,
                                       dmPrijave.tblPrijaveREZERVACIJA_ID.asinteger, dmPrijave.tblPrijavePOSTAVKA_ID.asinteger,
                                       dmPrijave.tblPrijaveFIKSNA_CENA.AsString, FiksnaCenaZnesek, Korekcija_ceneZnesek)
    else begin
      if trunc(TekociPrihod)<=DatumObracuna
        then DmPremestitve.ZapisiVPremestitve(0,0,TipPr,ProstorId,Jezik,SifraPogodbe,3,StrToInt(Storitev_Id.text),Storitev_Ai,
                                              CenaBivAllPopusti(OsnovaBivanja),0,0,'A',TekociPrihod,TekociOdhod,skupinskinacinobracuna,0,PopustId,PopustOds,0,AgPopust,TekocaValuta,
                                              dmPremestitve.ObrokiOdIndeksa(cbObroki.ItemIndex),'D', 0,Globals.TekociObrat,DatPlac_B,RacIdPlac_B,RacZapPlac_B, 0,0,0)
        else DmPremestitve.ZapisiVPremestitve(0,0,TipPr,ProstorId,Jezik,SifraPogodbe,3,StrToInt(Storitev_Id.text),Storitev_Ai,
                                              CenaBivAllPopusti(OsnovaBivanja),0,0,'B',TekociPrihod,TekociOdhod,skupinskinacinobracuna,0,PopustId,PopustOds,0,AgPopust,TekocaValuta,
                                              dmPremestitve.ObrokiOdIndeksa(cbObroki.ItemIndex),'D', 0,Globals.TekociObrat,DatPlac_B,RacIdPlac_B,RacZapPlac_B, 0,0,0);
    end;

  {  Zapis Dajatev 1 }
    if not((Dajatev1_Id.text='')or(Dajatev1_Id.text='0'))then
      if DnevneCene_prm then
        {VpisOK :=} DmPremestitve.ZapisiVPremestitvePoDnevih(0,TipPr,ProstorId,Jezik,IND_CENIK{SifraPogodbe},4,StrToInt(Dajatev1_Id.text),Dajatev1_Ai,
                                                 Daj1Cena,0,0,'A',TekociPrihod,TekociOdhod,NacinObracuna,0,0,0,0,0,TekocaValutaTT,
                                                 '','D', 0,Globals.TekociObrat,0,0,0, 0,0, 'N', 0, 0)
      else begin
        if trunc(TekociPrihod)<=DatumObracuna
        then DmPremestitve.ZapisiVPremestitve(0,0,TipPr,ProstorId,Jezik,IND_CENIK{SifraPogodbe},4,StrToInt(Dajatev1_Id.text),Dajatev1_Ai,Daj1Cena,0,0,'A',TekociPrihod,TekociOdhod,NacinObracuna,0,0,0,0,0,TekocaValutaTT,'','D', 0,Globals.TekociObrat,DatPlac_D1,RacIdPlac_D1,RacZapPlac_D1, 0,0,0)
        else DmPremestitve.ZapisiVPremestitve(0,0,TipPr,ProstorId,Jezik,IND_CENIK{SifraPogodbe},4,StrToInt(Dajatev1_Id.text),Dajatev1_Ai,Daj1Cena,0,0,'B',TekociPrihod,TekociOdhod,NacinObracuna,0,0,0,0,0,TekocaValutaTT,'','D', 0,Globals.TekociObrat,DatPlac_D1,RacIdPlac_D1,RacZapPlac_D1, 0,0,0);
      end;

  {  Zapis Dajatev 2 }
    if not((Dajatev2_Id.text='')or(Dajatev2_Id.text='0'))then
      if DnevneCene_prm then
        {VpisOK :=} DmPremestitve.ZapisiVPremestitvePoDnevih(0,TipPr,ProstorId,Jezik,IND_CENIK{SifraPogodbe},4,StrToInt(Dajatev2_Id.text),Dajatev2_Ai,
                                                 Daj2Cena,0,0,'A',TekociPrihod,TekociOdhod,NacinObracuna,0,0,0,0,0,TekocaValutaTT,
                                                 '','D', 0,Globals.TekociObrat,0,0,0, 0,0, 'N',0, 0)
      else begin
        if trunc(TekociPrihod)<=DatumObracuna
        then DmPremestitve.ZapisiVPremestitve(0,0,TipPr,ProstorId,Jezik,IND_CENIK{SifraPogodbe},4,StrToInt(Dajatev2_Id.text),Dajatev2_Ai,Daj2Cena,0,0,'A',TekociPrihod,TekociOdhod,NacinObracuna,0,0,0,0,0,TekocaValutaTT,'','D', 0,Globals.TekociObrat,DatPlac_D2,RacIdPlac_D2,RacZapPlac_D2, 0,0,0)
        else DmPremestitve.ZapisiVPremestitve(0,0,TipPr,ProstorId,Jezik,IND_CENIK{SifraPogodbe},4,StrToInt(Dajatev2_Id.text),Dajatev2_Ai,Daj2Cena,0,0,'B',TekociPrihod,TekociOdhod,NacinObracuna,0,0,0,0,0,TekocaValutaTT,'','D', 0,Globals.TekociObrat,DatPlac_D2,RacIdPlac_D2,RacZapPlac_D2, 0,0,0);
      end;


    if false then begin

      {  Zapis Dodatnih in zdravstvenih storitev èe se je storitev ali valuta spremenila}
        {if not((PrvoBivanje_ai=Storitev_Ai)and(PrvaValuta=StrToInt(Valuta_id.text)))then begin}
        if (PrvoBivanje_ai<>Storitev_Ai) OR (PrvaValuta<>StrToInt(Valuta_id.text)) OR (PrviPopust<>PopustId) OR ObdelajCelPaket then begin
          Sql1:=TFDQuery.create(self);
          Sql1.Sql.clear;
          Sql1.sql.Add('SELECT VRSTA_STORITVE,STORITEV_ID,KOLICINA,IZPIS_DANE,SES_CENIK_AI,DOVOLJEN_POPUST FROM CENIK_SEST WHERE (CENIK_AI='+
                        IntToStr(Storitev_Ai)+') AND (VRSTA_STORITVE>4)');
          sql1.ConnectionName:='DBRECEPC';
          sql1.Open;
          while not(sql1.EOF) do begin
            CenaDodStor:=CenaSestavine(sql1.fieldbyname('SES_CENIK_AI').AsInteger,TekocaValuta);
            stevecKolicine:=0;

      //      if (sql1.fieldbyname('DOVOLJEN_POPUST').AsInteger = 1) OR     {ni dovoljen popust}
      //         (sql1.fieldbyname('IZPIS_DANE').AsInteger = 0) then begin  {izpis na racunu}
            if (sql1.fieldbyname('DOVOLJEN_POPUST').AsInteger = 1) then begin     {ni dovoljen popust}
              Pop_Id := 0;
              Procent := 0;
            end
            else begin
              Pop_Id := PopustId;
              Procent := PopustOds;
            end;

            PostaviStrMestoStoritve(Globals.TekociObrat,sql1.fieldbyname('VRSTA_STORITVE').asinteger,sql1.fieldbyname('STORITEV_ID').asinteger, SM);
            if SM=0 then
              SM := Globals.TekociObrat;

            EnDan := Odbitek_prm AND ((Trunc(TekociOdhod)-Trunc(PrviPrihod{TekociPrihod}))=1) AND (OdbitekNaDan<>1);

            while not(stevecKolicine=strtoint(kolicina.text))do begin
              if (sql1.fieldbyname('KOLICINA').asinteger=1)and (Dni>1) and
                 ( (sql1.fieldbyname('VRSTA_STORITVE').asinteger in [6,11]) OR {èe je ena zdravstvena}
                   ((sql1.fieldbyname('VRSTA_STORITVE').asinteger=5)AND(CenaDodStor=0)) )
                  then begin
                    if sql1.fieldbyname('VRSTA_STORITVE').asinteger in [6,11] then
                      NaDan := DmPremestitve.NaTretjiDan(Fdolzinapaketa)
                    else
                      NaDan := Fdolzinapaketa;
                    DmPremestitve.ZapisiVPremestitve(NaDan,0,TipPr,ProstorId,Jezik,SifraPogodbe,
                                  sql1.fieldbyname('VRSTA_STORITVE').asinteger,
                                  sql1.fieldbyname('STORITEV_ID').asinteger,
                                  sql1.fieldbyname('SES_CENIK_AI').AsInteger,
                                  CenaSPopustom(CenaDodStor,Procent,AgPopust),
                                  (sql1.fieldbyname('KOLICINA').asinteger),
                                  sql1.fieldbyname('IZPIS_DANE').AsInteger,'N',
                                  {TekociPrihod+((steveckolicine)*FdolzinaPaketa),TekociOdhod,}
                                  TekociPrihod+((steveckolicine)*Fdolzinapaketa),
                                  TekociOdhod-((strtoint(kolicina.text)-steveckolicine-1)*Fdolzinapaketa),
                                  skupinskinacinobracuna,0,Pop_Id,Procent,0,AgPopust,TekocaValuta,'','D', Storitev_Ai,SM,0,0,0, 0,0,0);
                  end
                  else begin
                    if not (Odbitek_prm AND (CenaDodStor=0) AND EnDan) then
                      DmPremestitve.ZapisiVPremestitve(0,0,TipPr,ProstorId,Jezik,SifraPogodbe,
                                    sql1.fieldbyname('VRSTA_STORITVE').asinteger,
                                    sql1.fieldbyname('STORITEV_ID').asinteger,
                                    sql1.fieldbyname('SES_CENIK_AI').AsInteger,
                                    CenaSPopustom(CenaDodStor,Procent,AgPopust),
                                    (sql1.fieldbyname('KOLICINA').asinteger),
                                    sql1.fieldbyname('IZPIS_DANE').AsInteger,'N',
                                    {TekociPrihod+((steveckolicine)*FdolzinaPaketa),TekociOdhod,}
                                    TekociPrihod+((steveckolicine)*Fdolzinapaketa),
                                    TekociOdhod-((strtoint(kolicina.text)-steveckolicine-1)*Fdolzinapaketa),
                                    skupinskinacinobracuna,0,Pop_Id,Procent,0,AgPopust,TekocaValuta,'','D', Storitev_Ai,SM,0,0,0, 0,0,0);
                  end;
              stevecKolicine:=StevecKolicine+1;
            end;

            if (OstaneDni>0) AND (sql1.fieldbyname('KOLICINA').asinteger=1) AND (Dni>1) AND (OblikaPaketa=1) AND
               (sql1.fieldbyname('VRSTA_STORITVE').asinteger=5) AND (CenaDodStor=0) then begin

            {  ???
              CenaDodStor := DolociPovpCenoPribitka(Globals.TekociObrat,Storitev_Ai,
                                                    sql1.fieldbyname('VRSTA_STORITVE').asinteger,
                                                    sql1.fieldbyname('STORITEV_ID').asinteger,
                                                    TekocaValuta,Fdolzinapaketa,TekociPrihod);}
              for Iti:=1 to OstaneDni do
                      DmPremestitve.ZapisiVPremestitve(0,0,TipPr,ProstorId,Jezik,SifraPogodbe,
                                    sql1.fieldbyname('VRSTA_STORITVE').asinteger,
                                    sql1.fieldbyname('STORITEV_ID').asinteger,
                                    sql1.fieldbyname('SES_CENIK_AI').AsInteger,
                                    CenaSPopustom(CenaDodStor,Procent,AgPopust),
                                    (sql1.fieldbyname('KOLICINA').asinteger),
                                    sql1.fieldbyname('IZPIS_DANE').AsInteger,'N',
                                    {TekociPrihod+((steveckolicine)*FdolzinaPaketa),TekociOdhod,}
                                    TekociPrihod+((steveckolicine)*Fdolzinapaketa) + (Iti-1),
                                    TekociOdhod-((strtoint(kolicina.text)-steveckolicine-1)*Fdolzinapaketa) + (Iti-1),
                                    skupinskinacinobracuna,0,Pop_Id,Procent,0,AgPopust,TekocaValuta,'','D', Storitev_Ai,SM,0,0,0, 0,0,0);
            end;

            sql1.next;
          end;
          sql1.free;
        end;

      {  Zapis Dodatnih in zdravstvenih storitev èe se je podaljšalo bivanje}
        if (PrvoBivanje_ai=Storitev_Ai)and(PrvaValuta=StrToInt(Valuta_id.text))and(PrviPopust=PopustId)and(not ObdelajCelPaket) and
           (trunc(PrviOdhod)<trunc(TekociOdhod))then begin
           {ali je podaljšanje za paket}
           DolocisteviloPaketovPodaljsanja;
           Sql1:=TFDQuery.create(self);
           Sql1.Sql.clear;
           Sql1.sql.Add('SELECT VRSTA_STORITVE,STORITEV_ID,KOLICINA,IZPIS_DANE,SES_CENIK_AI,DOVOLJEN_POPUST FROM CENIK_SEST WHERE (CENIK_AI='+
                         IntToStr(Storitev_Ai)+') AND (VRSTA_STORITVE>4)');
           sql1.ConnectionName:='DBRECEPC';
           sql1.Open;
           while not(sql1.EOF) do begin
             CenaDodStor:=CenaSestavine(sql1.fieldbyname('SES_CENIK_AI').AsInteger,TekocaValuta);
             stevecKolicine:=0;

      //       if (sql1.fieldbyname('DOVOLJEN_POPUST').AsInteger = 1) OR     {ni dovoljen popust}
      //          (sql1.fieldbyname('IZPIS_DANE').AsInteger = 0) then begin  {izpis na racunu}
             if (sql1.fieldbyname('DOVOLJEN_POPUST').AsInteger = 1) then begin     {ni dovoljen popust}
               Pop_Id := 0;
               Procent := 0;
             end
             else begin
               Pop_Id := PopustId;
               Procent := PopustOds;
             end;

             PostaviStrMestoStoritve(Globals.TekociObrat,sql1.fieldbyname('VRSTA_STORITVE').asinteger,sql1.fieldbyname('STORITEV_ID').asinteger, SM);
             if SM=0 then
               SM := Globals.TekociObrat;

             while not(stevecKolicine=strtoint(kolicina.text))do begin
               if (sql1.fieldbyname('KOLICINA').asinteger=1)and (Dni>1) and
                  ( (sql1.fieldbyname('VRSTA_STORITVE').asinteger in [6,11]) OR {èe je ena zdravstvena}
                    ((sql1.fieldbyname('VRSTA_STORITVE').asinteger=5)AND(CenaDodStor=0)) )
                   then begin
                     if sql1.fieldbyname('VRSTA_STORITVE').asinteger in [6,11] then
                       NaDan := DmPremestitve.NaTretjiDan(Fdolzinapaketa)
                     else
                       NaDan := Fdolzinapaketa;
                     DmPremestitve.ZapisiVPremestitve(NaDan,0,TipPr,ProstorId,Jezik,SifraPogodbe,
                                  sql1.fieldbyname('VRSTA_STORITVE').asinteger,
                                  sql1.fieldbyname('STORITEV_ID').asinteger,
                                  sql1.fieldbyname('SES_CENIK_AI').AsInteger,
                                  CenaSPopustom(CenaDodStor,Procent,AgPopust),
                                  (sql1.fieldbyname('KOLICINA').asinteger),
                                  sql1.fieldbyname('IZPIS_DANE').AsInteger,'N',
                                  {PrviOdhod+((steveckolicine)*FdolzinaPaketa),TekociOdhod,}
                                  PrviOdhod+((steveckolicine)*Fdolzinapaketa),
                                  TekociOdhod-((strtoint(kolicina.text)-steveckolicine-1)*Fdolzinapaketa),
                                  skupinskinacinobracuna,0,Pop_Id,Procent,0,AgPopust,TekocaValuta,'','D', Storitev_Ai,SM,0,0,0, 0,0,0);
                   end
                   else DmPremestitve.ZapisiVPremestitve(0,0,TipPr,ProstorId,Jezik,SifraPogodbe,
                                  sql1.fieldbyname('VRSTA_STORITVE').asinteger,
                                  sql1.fieldbyname('STORITEV_ID').asinteger,
                                  sql1.fieldbyname('SES_CENIK_AI').AsInteger,
                                  CenaSPopustom(CenaDodStor,Procent,AgPopust),
                                  (sql1.fieldbyname('KOLICINA').asinteger),
                                  sql1.fieldbyname('IZPIS_DANE').AsInteger,'N',
                                  {PrviOdhod+((steveckolicine)*FdolzinaPaketa),TekociOdhod,}
                                  PrviOdhod+((steveckolicine)*Fdolzinapaketa),
                                  TekociOdhod-((strtoint(kolicina.text)-steveckolicine-1)*Fdolzinapaketa),
                                  skupinskinacinobracuna,0,Pop_Id,Procent,0,AgPopust,TekocaValuta,'','D', Storitev_Ai,SM,0,0,0, 0,0,0);
              stevecKolicine:=StevecKolicine+1;
             end;

             if (OstaneDni>0) AND (sql1.fieldbyname('KOLICINA').asinteger=1) AND (Dni>1) AND (OblikaPaketa=1) AND
                (sql1.fieldbyname('VRSTA_STORITVE').asinteger=5) AND (CenaDodStor=0) then begin
               for Iti:=1 to OstaneDni do
                       DmPremestitve.ZapisiVPremestitve(0,0,TipPr,ProstorId,Jezik,SifraPogodbe,
                                     sql1.fieldbyname('VRSTA_STORITVE').asinteger,
                                     sql1.fieldbyname('STORITEV_ID').asinteger,
                                     sql1.fieldbyname('SES_CENIK_AI').AsInteger,
                                     CenaSPopustom(CenaDodStor,Procent,AgPopust),
                                     (sql1.fieldbyname('KOLICINA').asinteger),
                                     sql1.fieldbyname('IZPIS_DANE').AsInteger,'N',
                                     {TekociPrihod+((steveckolicine)*FdolzinaPaketa),TekociOdhod,}
                                     TekociPrihod+((steveckolicine)*Fdolzinapaketa) + (Iti-1),
                                     TekociOdhod-((strtoint(kolicina.text)-steveckolicine-1)*Fdolzinapaketa) + (Iti-1),
                                     skupinskinacinobracuna,0,Pop_Id,Procent,0,AgPopust,TekocaValuta,'','D', Storitev_Ai,SM,0,0,0, 0,0,0);
             end
             else if (OstaneDni>0) AND (sql1.fieldbyname('KOLICINA').asinteger>=Dni) then begin
               DmPremestitve.ZapisiVPremestitve(0,0,TipPr,ProstorId,Jezik,SifraPogodbe,
                                  sql1.fieldbyname('VRSTA_STORITVE').asinteger,
                                  sql1.fieldbyname('STORITEV_ID').asinteger,
                                  sql1.fieldbyname('SES_CENIK_AI').AsInteger,
                                  CenaSPopustom(CenaDodStor,Procent,AgPopust),
                                  OstaneDni,
                                  sql1.fieldbyname('IZPIS_DANE').AsInteger,'N',
                                  {PrviOdhod+((steveckolicine)*FdolzinaPaketa),TekociOdhod,}
                                  PrviOdhod+((steveckolicine)*Fdolzinapaketa),
                                  TekociOdhod-((strtoint(kolicina.text)-steveckolicine-1)*Fdolzinapaketa),
                                  skupinskinacinobracuna,0,Pop_Id,Procent,0,AgPopust,TekocaValuta,'','D', Storitev_Ai,SM,0,0,0, 0,0,0);
             end;

             sql1.next;
           end;
           sql1.free;
        end;
    end;

    if DnevneCene_prm then
      dmsql.exec('DELETE PREMESTITEV WHERE PRIJAVA_ID='+IntToStr(TekocaPrijava)+
                          ' AND VRSTA_STORITVE < 5 ' +
                          ' AND DAT_ZAC = DAT_KON ','DBRECEPC');


  { Sprememba datumna trajajoèim dodatnim storitvam }
    try
      dmsql.exec(KonvertSQL.Prevedi_SQL(
                 'UPDATE PREMESTITEV SET DAT_KON='+FormatSQLDate(TekociOdhod)+
                 ' WHERE PRIJAVA_ID='+IntToStr(TekocaPrijava)+
                 ' AND (VRSTA_STORITVE = ' + IntToStr(Dodatne) +
                   ' OR VRSTA_STORITVE = ' + IntToStr(Zdr_stor) +
                   ' OR VRSTA_STORITVE = ' + IntToStr(Paketi) + ')' +
                 ' and coalesce(OBLIKA_STORITVE,0) = 1 ' +
                 ' AND STATUS='+#39+'A'+#39),'DBRECEPC');
    except
    end;

  end;  // JeSprememba

//  PreveriInObdelajPakete;

{  Sprememba statusa prostora! èe se je prostor spremenil}
  ZakleniPTT := false;
  if (PrvaSoba<>ProstorId) AND   {soba je spremenjena}
     (trunc(TekociPrihod)<=DatumObracuna) {ni sprememba v naprej}   then begin
    if AliJeSobaPrazna(Globals.TekociObrat,PrvaSoba) then begin
      PostaviStatusSobe(Globals.TekociObrat,0,Prvasoba,StatusSobeOdjava_prm, false);
      ZakleniPTT := true;
    end;
    PostaviStatusSobe(Globals.TekociObrat,0,ProstorId,1, false);
  end;

{  Inverti èe se je prostor spremenil oz. datumska sprememba}
  if (PrvaSoba<>ProstorId) OR (PrviM_Z<>M_Z) then begin
    Invert_Zasedi_ST ( Globals.TekociObrat,0,PrviTipPr,PrvaSoba,TekociPrihod,PrviOdhod,0,1,PrviM_Z);
    Invert_Zasedi_ST ( Globals.TekociObrat,0,TipPr,ProstorId,TekociPrihod,TekociOdhod,1,1,M_Z);
  end else begin
    if TekociOdhod<PrviOdhod then
      Invert_Zasedi_ST ( Globals.TekociObrat,0,PrviTipPr,PrvaSoba,TekociOdhod,PrviOdhod,0,1,M_Z);
    if TekociOdhod>PrviOdhod then
      Invert_Zasedi_ST ( Globals.TekociObrat,0,PrviTipPr,PrvaSoba,PrviOdhod,TekociOdhod,1,1,M_Z);
  end;
{  Poroèilo kuhinji }
  try
    PostaviPorociloZaKuhinjo;
  except
  end;

{  kronologija }
  if KasnejsiPrihod AND (trunc(TekociPrihod)<DatumObracuna) then
    opis:='VPIS PREMESTITVE NAZAJ  -P:'+dmprijave.tblPrijavePRIJAVA_ID.asstring+' -'+PriimekInIme+' -S:'+STORITEV.text+' -Soba:'+PROSTOR_ID.text
  else if trunc(TekociPrihod)>DatumObracuna then
    opis:='VPIS PREMESTITVE NAPREJ -P:'+dmprijave.tblPrijavePRIJAVA_ID.asstring+' -'+PriimekInIme+' -S:'+STORITEV.text+' -Soba:'+PROSTOR_ID.text
  else
    opis:='VPIS PREMESTITVE GOSTA  -P:'+dmprijave.tblPrijavePRIJAVA_ID.asstring+' -'+PriimekInIme+' -S:'+STORITEV.text+' -Soba:'+PROSTOR_ID.text;
  if (PrviOdhod <> TekociOdhod) then
    opis := opis + ' -Odhod:'+FormatDateTime('dd.mm.yyyy',Int(TekociOdhod));
  try
    dmKronologija.VpisiKronologijo(Globals.TekociObrat,TekocaOseba,now,Opis);
  except
  end;

  try
    if ZakleniPTT then
      dmCheckPTT.ZakleniTelefon(PrvaSoba,Globals.TekociObrat,dmprijave.tblPrijavePRIJAVA_ID.AsInteger, true)
    else if PyTV_ChOutVsiGosti_prm then
      dmCheckPTT.ZakleniTelefon(PrvaSoba,Globals.TekociObrat,dmprijave.tblPrijavePRIJAVA_ID.AsInteger, false);

    if PrvaSoba<>ProstorId then
      dmCheckPTT.SprostiTelefon(ProstorId,Globals.TekociObrat,dmprijave.tblPrijavePRIJAVA_ID.AsInteger);

    if PrvaSoba<>ProstorId then
      dmCheckPTT.SpremeniBujenje(PrvaSoba,ProstorId,Globals.TekociObrat,dmprijave.tblPrijavePRIJAVA_ID.AsInteger);
  except
  end;


  if (Recepcija_prm='CATEZ') AND (PopustId=0) then
    try
      if PrvaSoba<>ProstorId then
        Obdelaj_SU(PrvaSoba,PrviTipPr,SifraPogodbe,false);

      Obdelaj_SU(ProstorId,TipPr,SifraPogodbe,true);
    except
    end;

  dmPrijave.tblPrijaveDAT_PRI.value := PrviPrihod;
  if (TekociOdhod<>PrviOdhod) OR (PrvaTT1_ai<>Dajatev1_ai) then
    dmPrijave.tblPrijaveDATUM_SPREMEMBE.Value := now;
  dmPrijave.tblPrijaveDATUM_ODHODA.Value := dmPrijave.tblprijaveDAT_ODH.value + StrToTime('11:00:00');

  dmPrijave.tblPrijave.post;

  if (Recepcija_prm='KRKA_ZDR') AND SpremembaP_TG then
    frmPrijavaTipi.ZapisiPrijaviTipeGostov(FNovaPrijava);


  if Facility AND (trunc(TekociPrihod)=DatumObracuna) {AND ((PrvaSoba<>ProstorId) OR (PrviOdhod <> TekociOdhod))} then
    dmCheckPTT.ZapisiFacility(1, dmprijave.tblPrijavePRIJAVA_ID.AsInteger,0, ProstorId,ProstorId);



{$IFDEF HIT_GOST}
  if HIT_GOST_prm then
    try
      if dmPrijave.tblPrijaveDAT_ODH.value < PrviOdhod then
        Sprejemna_Tabela(2,Globals.TekociObrat,
                         AppGlob.UporabniskoIme,
                         DmPrijave.TblPrijaveGost_Id.Value,
                         dmPrijave.tblPrijaveDAT_PRI.value,
                         dmPrijave.tblPrijaveDAT_ODH.value);

      if dmPrijave.tblPrijaveDAT_ODH.value > PrviOdhod then
        Sprejemna_Tabela(3,Globals.TekociObrat,
                         AppGlob.UporabniskoIme,
                         DmPrijave.TblPrijaveGost_Id.Value,
                         dmPrijave.tblPrijaveDAT_PRI.value,
                         dmPrijave.tblPrijaveDAT_ODH.value);

      if (not PisiMetra_prm) AND TiskajNalepko_prm AND
         ( (dmPrijave.tblPrijaveDAT_ODH.value <> PrviOdhod) OR
           (ProstorId <> PrvaSoba) ) then
        Tiskaj_Nalepko(DmPrijave.TblPrijaveGost_Id.Value,
                       Stev_OznakaSobe_N(Globals.TekociObrat,ProstorId),
                       Priimek,Ime,
                       storitev.text,
                       dmPrijave.tblPrijaveDAT_PRI.value,
                       dmPrijave.tblPrijaveDAT_ODH.value);
    except
      MessageDlg(PrevedenTekst('Napaka pri povezavi z IR'),mtError,[mbOk],0);
    end;
{$ENDIF}

  if (Orezervacija <> dmPrijave.tblPrijaveREZERVACIJA_ID.asinteger) OR
     (Opostavka <> dmPrijave.tblPrijavePOSTAVKA_ID.asinteger)  then
    PostaviKoristiDolocila(dmPrijave.tblPrijaveREZERVACIJA_ID.asinteger,dmPrijave.tblPrijavePOSTAVKA_ID.asinteger,1);


  if Oracle AND Transaction_prm then
    dmBazeRos.DBRECEPCIJA.Commit;


  if KasnejsiPrihod AND (trunc(TekociPrihod)<DatumObracuna) then
    DolociSaldoZaPopravekCene;

                     {Obrat,Prijava,Placnik,Soba_old,Soba_new,CenikAi : LongInt;
                      ImeGosta,ImeStor : string;
                      DatumOd,DatumDo : TDateTime;}
  if (trunc(TekociPrihod)<=DatumObracuna) then
    if SpremeniGostaKartPrijOK(Globals.TekociObrat,TekocaPrijava,
                               dmPrijave.TblPrijaveGost_Id.Value,
                               dmprijave.tblPrijaveSKUPINA_ID.asInteger,
                               PrvaSoba, ProstorId,Storitev_Ai,
                               PriimekInIme,Storitev.Text,
                               PrviPrihod,TekociOdhod,
                               dmPrijave.tblPrijaveTIP_GOST_ID.asInteger,
                               dmPrijave.tblPrijavePLACILO_ID.AsInteger, K1, K2) then  begin
      if SifChipKart_prm<>0 then
        PrenesiChipKarticoGostu(false, 1, SifChipKart_prm);
      if K2 AND (SifChipKart2_prm<>0) then
        PrenesiChipKarticoGostu(false, 2, SifChipKart2_prm);
    end;


  if (Recepcija_prm='CATEZ') AND (KampStopnica_prm<>0) AND (OsnovaBivanja=0) then begin
    if PrvaSoba<>ProstorId then
      Obdelaj_KampStopnico(PrviTipPr,PrvaSoba, false, TekociPrihod);

    Obdelaj_KampStopnico(TipPr,ProstorId, true, TekociPrihod);
  end;

  if TiskajListke_prm and
     ( Glob_ListekPremestitev OR
       (dmPrijave.tblPrijaveDAT_ODH.value <> PrviOdhod) OR
       (PrvoBivanje_ai<>Storitev_Ai)
     ) then begin
    try
      if frmListek = nil then begin
        frmListek:=TfrmListek.create(self);
        KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmListek');
        Prevedi_formo(16, frmListek);
      end;

      if trunc(TekociPrihod)<=DatumObracuna then
        frmListek.Tiskaj_Listke(DmPrijave.TblPrijavePrijava_id.AsInteger, 'A')
      else
        frmListek.Tiskaj_Listke(DmPrijave.TblPrijavePrijava_id.AsInteger, 'B');
    finally
      frmListek.Free;
      frmListek:=Nil;
    end;
  end;


  if TiskajAkcija_prm then begin         { sprememba prijave gosta }
    dmPremestitve.ObdelajAkcija_kuponi(1, dmPrijave.TblPrijavePrijava_id.AsInteger,
                                          dmPrijave.tblPrijaveDAT_PRI.value,
                                          dmPrijave.tblPrijaveDAT_ODH.value, 0);
  end;


  {if TiskajVoucher_prm and
     ( (dmPrijave.tblPrijaveDAT_ODH.value <> PrviOdhod) OR
       (PrvoBivanje_ai<>Storitev_Ai)
     ) then begin
    try
      if frmVocher = nil then begin
        frmVocher:=TfrmVocher.create(self);
        KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmVocher');
        Prevedi_formo(16, frmVocher);
      end;

      if trunc(TekociPrihod)<=DatumObracuna then
        frmVocher.Tiskaj_Listke(DmPrijave.TblPrijavePrijava_id.AsInteger, 'A')
      else
        frmVocher.Tiskaj_Listke(DmPrijave.TblPrijavePrijava_id.AsInteger, 'B');
    finally
      frmVocher.Free;
      frmVocher:=Nil;
    end;
  end;}


  if eTurizem_prm then
    dmGosti.Obdelaj_eTurizem_podatke(2, dmprijave.tblPrijavePRIJAVA_ID.AsInteger, DmPrijave.TblPrijaveGost_Id.Value, 0);


EXCEPT

  on e:exception do begin

    ZapisiV_LOG_PRIJ(IntToStr(Globals.TekociObrat)+' '+ Pad(DateTimeToStr(Now),22)+'P:'+dmprijave.tblPrijavePRIJAVA_ID.asstring+' -'+PriimekInIme,'21 - ERR :'+e.message);


    if Oracle AND Transaction_prm then
      dmBazeRos.DBRECEPCIJA.RollBack;

    if Prevedi_prm then
      Tekst := '!!!  UPIS PREMEŠTANJA GOSTA NIJE USPELO! PONOVI RADNJO.  !!!'
    else
      Tekst := '!!!  ZAPIS PREMESTITVE GOSTA NI USPEL! PONOVI PREMESTITEV.  !!!';

    MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
    try
      dmKronologija.VpisiKronologijo(Globals.TekociObrat,TekocaOseba,now,'NAPAKA PREMESTITEVE GOSTA -P:'+dmprijave.tblPrijavePRIJAVA_ID.asstring+' -'+PriimekInIme+' -Soba:'+PROSTOR_ID.text);
    except
    end;
  end;

END;

  pnlButtons.Enabled := true;
  close;
end;

procedure TdlgPrijave.PotrditevStorno;
var TipPr,Prostorid,VrstaPr,Jezik:LongInt;
    M_Z:integer;
    Opis,PriimekInIme:string;
    Z,K,V,SifraZ,SifraK,SifraV:Integer;
    ok:boolean;
    ZakleniPTT : boolean;
    Tekst : string;
begin
  try
    if Oracle AND Transaction_prm then begin
      dmSQL.Exec('COMMIT', 'dbRecepc');
      dmBazeROS.dbRecepcija.Commit;

      if dmBazeRos.DBRECEPCIJA.InTransaction then
        dmBazeRos.DBRECEPCIJA.Commit;
    end;
  except
  end;

  if Oracle AND Transaction_prm then
    dmBazeRos.DBRECEPCIJA.StartTransaction;
TRY
  ok:=false;
//  if LahkoStorniramPrijavo(Globals.TekociObrat,TekocaPrijava) then begin
  if dmPrijave.TblPrijaveDATUM_PRIHODA.value>DatumZadnjegaObracuna(Globals.TekociObrat) then begin
    if AliObstajaKaksenRacun(TekocaPrijava) then begin
      if Prevedi_prm then
        Tekst := 'Gost veè ima raèun!  Storno nije moguè!'
      else
        Tekst := 'Gost že ima raèun!  Storniranje ni možno!';
      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
    end
    else begin
      if AliObstajoNeplacaneDS(TekocaPrijava) then begin
        if Prevedi_prm then
          Tekst := 'Gost veè ima dodatne usluge!  Storno nije moguè!'
        else
          Tekst := 'Gost ima neporavnane dodatne stroške!  Storniranje ni možno!';
        MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
      end
      else begin
        if AliObstajoOdjavePrijave(TekocaPrijava) then begin
          if Prevedi_prm then
            Tekst := 'Gost ima vezane odjavljene goste!  Storno nije moguè!'
          else
            Tekst := 'Gost ima povezane odjavljene goste!  Storniranje ni možno!';
          MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
        end
        else begin
          if MessageDlg('Storniram prijavo?',mtconfirmation,[mbYes,mbNo],0)=mrYes then begin
            {dmsql.exec('UPDATE PRIJAVA SET PRIJAVLJEN=''S'' WHERE PRIJAVA_ID='+
                        IntToStr(TekocaPrijava),'DBRECEPC');}

            dmsql.exec('UPDATE PRIJAVA SET PRIJAVLJEN=''S'' '+
                                         ',DATUM_SPREMEMBE='+FormatSQLDateTime(Now)+
                                         ',DATUM_ODHODA='+FormatSQLDateTime(Now)+
                       ' WHERE PRIJAVA_ID='+IntToStr(TekocaPrijava),'DBRECEPC');

            dmsql.exec('UPDATE PREMESTITEV SET PRIJAVLJEN=''S'' WHERE RACUN_ID_PLACILO IS NULL AND PRIJAVA_ID='+
                        IntToStr(TekocaPrijava),'DBRECEPC');


            ok:=True;
          end;
        end;
      end;
    end;
  end else begin
    if Prevedi_prm then
      Tekst := 'Napravljen je veè dnevni obracun!  Storno nije moguè!'
    else
      Tekst := 'Storitve gosta že zajema obraèun!  Storniranje ni možno!';

    MessageDlg(PrevedenTekst(Tekst), mtError,[mbOk],0);
  end;

  if ok then begin
    PriimekInIme:=Trim(Podatki1.text);
    M_Z:=SifraSpola;
    TipPr:=strtoint(tip_prostor_id.text);
    ProstorId:=strtoint(prostor_id.text);
    Jezik:=strtoint(jezikovna_skupina.text);

    if dmPrijave.TblPrijaveREZERVACIJA_ID.AsInteger <> 0 then begin
      dmsql.exec('UPDATE REZERV_DOLOCILA SET KORISTI_OSEB=CASE WHEN KORISTI_OSEB=0 then KORISTI_OSEB else KORISTI_OSEB-1 end '+
                 ' WHERE REZERVACIJA_ID='+IntToStr(dmPrijave.TblPrijaveREZERVACIJA_ID.AsInteger)+
                   ' AND DOLOCILO_ID='+IntToStr(dmPrijave.TblPrijavePOSTAVKA_ID.AsInteger)+
                   ' AND coalesce(STATUS,'' '')<>''S''','DBRECEPC');

      dmsql.exec('UPDATE REZERV_PROSTORI SET KORISTI_OSEB=CASE WHEN KORISTI_OSEB=0 then KORISTI_OSEB else KORISTI_OSEB-1 end '+
                 ' WHERE REZERVACIJA_ID='+IntToStr(dmPrijave.TblPrijaveREZERVACIJA_ID.AsInteger)+
                   ' AND DOLOCILO_ID='+IntToStr(dmPrijave.TblPrijavePOSTAVKA_ID.AsInteger)+
                   ' AND PROSTOR_ID='+IntToStr(ProstorId),'DBRECEPC');

      dmsql.exec('update REZERV_STORITVE_DNEVNI set KORISTI = CASE WHEN KORISTI=0 then KORISTI else KORISTI-1 end '+
                 'where exists (select null from '+
                 '( '+
                 'select distinct '+
                 '       rs.REZERVACIJA_ID, rs.DOLOCILO_ID, '+
                 '       rs.VRSTA_STORITVE, rs.STORITEV_ID '+
                 'from prijava p '+
                 '     join premestitev pr on pr.PRIJAVA_ID = p.PRIJAVA_ID '+
                 '     join rezerv_storitve_dnevni rs on rs.REZERVACIJA_ID = p.REZERVACIJA_ID '+
                 '                                   and rs.DOLOCILO_ID = p.POSTAVKA_ID '+
                 '                                   and rs.VRSTA_STORITVE = pr.VRSTA_STORITVE '+
                 '                                   and rs.STORITEV_ID = pr.STORITEV_ID '+
                 'where p.prijava_id = '+IntToStr(TekocaPrijava) +
                 '  and pr.vrsta_storitve>=5 '+
                 ') X where X.REZERVACIJA_ID = rezerv_storitve_dnevni.REZERVACIJA_ID and '+
                 '          X.DOLOCILO_ID = rezerv_storitve_dnevni.DOLOCILO_ID and '+
                 '          X.VRSTA_STORITVE =rezerv_storitve_dnevni.VRSTA_STORITVE and '+
                 '          X.STORITEV_ID = rezerv_storitve_dnevni.STORITEV_ID) ','DBRECEPC');

      dmsql.exec('update REZERV_STORITVE_DNEVNI set KORISTI = 0 '+
                 ' where REZERVACIJA_ID='+IntToStr(dmPrijave.TblPrijaveREZERVACIJA_ID.AsInteger)+
                 '   and DOLOCILO_ID='+IntToStr(dmPrijave.TblPrijavePOSTAVKA_ID.AsInteger)+
                 '   and not exists (select null from PRIJAVA where PRIJAVA.REZERVACIJA_ID = REZERV_STORITVE_DNEVNI.REZERVACIJA_ID '+
                                                ' and PRIJAVA.POSTAVKA_ID = REZERV_STORITVE_DNEVNI.DOLOCILO_ID '+
//                                                ' and PRIJAVA.PRIJAVA_ID <> '+IntToStr(TekocaPrijava) +
                                                ' and PRIJAVA.PRIJAVLJEN = ''D'') ','DBRECEPC');



    end;

  {  Sprememba statusa prostora! }
      ZakleniPTT := false;
      VrstaPr := VrstaProstora(Globals.TekociObrat,ProstorId);
      if AliJeSobaPrazna(Globals.TekociObrat,ProstorId) then begin
        PostaviStatusSobe(Globals.TekociObrat,VrstaPr,ProstorId,StatusSobeOdjava_prm, false);
        ZakleniPTT := true;
      end;

  {  Inverti èe se je prostor spremenil oz. datumska sprememba}
      if VrstaPr = 0 then
        Invert_Zasedi_ST ( Globals.TekociObrat,0,TipPr,ProstorId,TekociPrihod,TekociOdhod,0,1,M_Z);
  {  Poroèilo kuhinji }
      PobrisiPorociloKuhinji(Globals.TekociObrat,dmprijave.tblPrijaveDAT_PRI.value,dmprijave.tblPrijavePRIJAVA_ID.asinteger);
  //  DolociObrokeStoritve(Storitev_ai,Z,K,V,SifraZ,SifraK,SifraV);
  //  PrirediDanPrihoda(DmPrijave.TblPrijaveTIP_OBROK_P.asstring,Z,K,V);
  //  ZapisiPorociloKuhinji(Globals.TekociObrat,dmprijave.tblPrijaveDAT_PRI.value,dmprijave.tblPrijavePRIJAVA_ID.asinteger,ProstorId,Z,K,V,SifraZ,SifraK,SifraV);
  {  kronologija }
    opis:='STORNO PRIJAVE GOSTA  -P:'+dmprijave.tblPrijavePRIJAVA_ID.asstring+' -'+PriimekInIme+' -S:'+STORITEV.text+' -Soba:'+PROSTOR_ID.text;
    dmKronologija.VpisiKronologijo(Globals.TekociObrat,TekocaOseba,now,Opis);
    dmKronologija.gdpr_gost(TekocaOseba, dmPrijave.tblPrijaveGost_id.AsFloat, 1, 'HIS', c_gdrp_prijava_storno);

                       {Obrat,Prijava,Placnik,Soba_old,Soba_new,CenikAi : LongInt;
                        ImeGosta,ImeStor : string;
                        DatumOd,DatumDo : TDateTime;}
    SpremeniGostaTipKartPrijOK(TekocaPrijava,'X');

    if ZakleniPTT then
      dmCheckPTT.ZakleniTelefon(ProstorId,Globals.TekociObrat,dmprijave.tblPrijavePRIJAVA_ID.AsInteger, true)
    else if PyTV_ChOutVsiGosti_prm then
      dmCheckPTT.ZakleniTelefon(ProstorId,Globals.TekociObrat,dmprijave.tblPrijavePRIJAVA_ID.AsInteger, false);

    if Facility then
      dmCheckPTT.ZapisiFacility(2, dmprijave.tblPrijavePRIJAVA_ID.AsInteger,0, ProstorId,ProstorId);



    dmGosti.PostaviSteviloBivanj(DmPrijave.TblPrijaveGost_Id.Value, -1);

{$IFDEF HIT_GOST}
    if HIT_GOST_prm then
      try
        Sprejemna_Tabela(2,Globals.TekociObrat,
                         AppGlob.UporabniskoIme,
                         DmPrijave.TblPrijaveGost_Id.Value,
                         dmPrijave.tblPrijaveDAT_PRI.value,
                         dmPrijave.tblPrijaveDAT_PRI.value);

      except
      end;
{$ENDIF}

  end;


  if Oracle AND Transaction_prm then
    dmBazeRos.DBRECEPCIJA.Commit;


  if eTurizem_prm then
    dmGosti.Obdelaj_eTurizem_podatke(3, dmprijave.tblPrijavePRIJAVA_ID.AsInteger, DmPrijave.TblPrijaveGost_Id.Value, 0);


  if TiskajAkcija_prm then begin         { storno prijave gosta }
    dmPremestitve.ObdelajAkcija_kuponi(4, dmPrijave.TblPrijavePrijava_id.AsInteger,
                                          dmPrijave.tblPrijaveDAT_PRI.value,
                                          dmPrijave.tblPrijaveDAT_ODH.value, 0);
  end;


EXCEPT
  if Oracle AND Transaction_prm then
    dmBazeRos.DBRECEPCIJA.RollBack;

  if Prevedi_prm then
    Tekst := 'Storno prijave gosta nije uspelo! Ponovi radnjo.'
  else
    Tekst := 'Storno prijave ni uspelo! Ponovi prijavo.';

  MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
END;

  close;
end;

procedure TdlgPrijave.btnOkClick(Sender: TObject);
begin
  IzpisiObrazecOK := false;
  if scrollbox1.enabled
    then if FNovaPrijava then PotrditevPrijave
                         else PotrditevPremestitve
    else PotrditevStorno;
end;

procedure TdlgPrijave.btnOK_ohraniClick(Sender: TObject);
begin
  IzpisiObrazecOK := false;
  IzbranaSoba:=-99999;
  if scrollbox1.enabled
    then if FNovaPrijava then PotrditevPrijave
                         else PotrditevPremestitve
    else PotrditevStorno;
end;

procedure TdlgPrijave.btnOK_vpisClick(Sender: TObject);
begin
try
  IzpisiObrazecOK := false;
  if IzbranaSoba<0 then
    IzbranaSoba:=-10000;
  if scrollbox1.enabled
    then if FNovaPrijava then PotrditevPrijave
                         else PotrditevPremestitve
    else PotrditevStorno;
except
end;
end;

procedure TdlgPrijave.btnOK_vpis_prijavnicaClick(Sender: TObject);
begin
try
  IzpisiObrazecOK := true;
  if IzbranaSoba<0 then
    IzbranaSoba:=-10000;
  if scrollbox1.enabled
    then if FNovaPrijava then PotrditevPrijave
                         else PotrditevPremestitve
    else PotrditevStorno;
except
end;
end;

procedure TdlgPrijave.PostaviDajatve(Vpis : boolean; SifBiv,AiBiv : Integer);
var
  Year,SifDaj2, Prijavnina : Integer;
  OK,Oproscen : boolean;
  SifraTT : LongInt;
  Stavek : string;
begin
  if ( ZahtevaDajatve_prm AND ((Dajatev1_id.text='') OR Vpis OR PovezavaBiv_Dajatev_prm) ) OR
     ( ZahtevaDajatve2_prm AND ((Dajatev2_id.text='') OR Vpis OR PovezavaBiv_Dajatev_prm) ) OR
     ( (SifPrijavnina_prm<>0) AND cbPrijavnina.Visible AND (DefoltPrijavnina_prm=1) AND (PrijavninaStarost_prm<>0) ) then begin

    Year := Trunc((Date-DatRojen)/365);

    Oproscen := PoisciOproscenOK;

  end;


  if ZahtevaDajatve_prm AND ((Dajatev1_id.text='') OR Vpis OR PovezavaBiv_Dajatev_prm) then begin
    with dmPremestitve do begin

      if Auto_TT_prm AND CheckVkljucenaTT_prm AND
         (SifraTT_Vkljuc_prm <> 0) AND (TT_Vkljucena(AiBiv)) then begin

        SifraTT := SifraTT_Vkljuc_prm;

      end

      else begin
        SifraTT := SifraDajatve1_prm;

        OK := false;
        //Year := Trunc((Date-DatRojen)/365);
        //Oproscen := PoisciOproscenOK;

        if PovezavaBiv_Dajatev_prm then begin
          sqlTaksa.Close;
          Stavek := sqlTT_Bivanje.SQL.Text;
          Stavek := Replace(Stavek, ':KRITERIJ_komplat_replace', 'STORITEV.KRITERIJ_ID_1 in ('+Kriterij_TT_prm+') or 0 in ('+Kriterij_TT_prm+')', False);
          sqlTaksa.SQL.Text := Stavek;
          sqlTaksa.paramByName('Biv_id').AsInteger:=SifBiv;
          sqlTaksa.paramByName('Valuta').AsInteger:=TekocaValutaTT;
          sqlTaksa.paramByName('Obr').AsInteger:=Globals.TekociObrat;
          sqlTaksa.paramByName('Pog').AsInteger:=IND_CENIK;
          sqlTaksa.paramByName('Vrsta').AsInteger:=Dajatve;
          sqlTaksa.paramByName('Danes').AsDateTime:=Date;
          sqlTaksa.Open;
          OK := not (sqlTaksa.Eof and sqlTaksa.Bof);
        end;

        if not OK then begin
          sqlTaksa.Close;
          Stavek := sqlTT_osn.SQL.Text;
          Stavek := Replace(Stavek, ':KRITERIJ_komplat_replace', 'STORITEV.KRITERIJ_ID_1 in ('+Kriterij_TT_prm+') or 0 in ('+Kriterij_TT_prm+')', False);
          sqlTaksa.SQL.Text := Stavek;
          sqlTaksa.paramByName('Valuta').AsInteger:=TekocaValutaTT;
          sqlTaksa.paramByName('Obr').AsInteger:=Globals.TekociObrat;
          sqlTaksa.paramByName('Pog').AsInteger:=IND_CENIK;
          sqlTaksa.paramByName('Vrsta').AsInteger:=Dajatve;
          sqlTaksa.paramByName('Danes').AsDateTime:=Date;
          sqlTaksa.Open;
        end;

        OK := false;
        sqlTaksa.First;
        while (not sqlTaksa.EOF) AND (not OK) do begin
          if (Oproscen AND ((sqlTaksaOPROSCEN.AsInteger=1)OR(sqlTaksaLETO_OD.AsInteger=999))) OR
             ((Year >= sqlTaksaLETO_OD.AsInteger) AND
              (Year <  sqlTaksaLETO_DO.AsInteger)) then begin

            SifraTT := sqlTaksaSTORITEV_ID.AsInteger;

            if Oproscen then begin
              if (sqlTaksaOPROSCEN.AsInteger=1) OR
                 (sqlTaksaLETO_OD.AsInteger=999) then
                OK := true;
            end
            else
              OK := true;

          end;

          sqlTaksa.next;
        end;
        sqlTaksa.Close;
      end;
    end;

    dajatev1_id.text:=IntToStr(SifraTT);
    Dajatev1.text:=NazivStoritve(4,SifraTT);
    Daj1Cena:=CenaStoritveNaDan(IND_CENIK{SifraPogodbe},Globals.TekociObrat,
                                4,SifraTT,TekocaValutaTT,DatumCenika,Dajatev1_ai);
    CenaDajatve1.text:=FormatFloat('##,###,##0.00',Daj1Cena);
  end;


  if ZahtevaDajatve2_prm AND ((Dajatev2_id.text='') OR Vpis OR PovezavaBiv_Dajatev_prm) then begin
    with dmPremestitve do begin
      if (Recepcija_prm='CATEZ') then begin
        if Oproscen OR (Daj1Cena=0) then Exit;
        dmsql.query('select D.STORITEV_ID from STORITEV D, STORITEV B '+
                    ' where D.KRITERIJ_ID_1 = B.KRITERIJ_ID_1 '+
                      ' and D.VRSTA_STORITVE=4 '+
                      ' and B.VRSTA_STORITVE=3 '+
                      ' and B.STORITEV_ID='+IntToStr(SifBiv),'DBRECEPC');
        if (not dmsql.Prazno) AND
           (dmsql.sql.fieldbyname('STORITEV_ID').AsInteger <> 0) then
          SifDaj2 := dmsql.sql.fieldbyname('STORITEV_ID').AsInteger
        else
          SifDaj2 := SifraDajatve2_prm;

        dajatev2_id.text:=IntToStr(SifDaj2);
        Dajatev2.text:=NazivStoritve(4,SifDaj2);
        Daj2Cena:=CenaStoritveNaDan(IND_CENIK{SifraPogodbe},Globals.TekociObrat,
                                    4,SifDaj2,TekocaValutaTT,DatumCenika,Dajatev2_ai);
        CenaDajatve2.text:=FormatFloat('##,###,##0.00',Daj2Cena);
      end
      else begin
      (*  OK := false;
        if PovezavaBiv_Dajatev_prm then begin
          sqlTaksa.Close;
          Stavek := sqlTT_Bivanje.SQL.Text;
          Stavek := Replace(Stavek, ':KRITERIJ_komplat_replace', 'STORITEV.KRITERIJ_ID_1 not in ('+Kriterij_TT_prm+') or 0 in ('+Kriterij_TT_prm+')', False);
          sqlTaksa.SQL.Text := Stavek;
          sqlTaksa.paramByName('Biv_id').AsInteger:=SifBiv;
          sqlTaksa.paramByName('Valuta').AsInteger:=TekocaValutaTT;
          sqlTaksa.paramByName('Obr').AsInteger:=Globals.TekociObrat;
          sqlTaksa.paramByName('Pog').AsInteger:=IND_CENIK;
          sqlTaksa.paramByName('Vrsta').AsInteger:=Dajatve;
          sqlTaksa.paramByName('Danes').AsDateTime:=Date;
          sqlTaksa.Open;
          OK := not (sqlTaksa.Eof and sqlTaksa.Bof);
        end;

        if OK then
          SifDaj2 := sqlTaksaSTORITEV_ID.AsInteger
        else
          SifDaj2 := SifraDajatve2_prm;

        dajatev2_id.text:=IntToStr(SifDaj2);
        Dajatev2.text:=NazivStoritve(4,SifDaj2);
        Daj2Cena:=CenaStoritveNaDan(IND_CENIK{SifraPogodbe},Globals.TekociObrat,
                                    4,SifDaj2,TekocaValutaTT,DatumCenika,Dajatev2_ai);
        CenaDajatve2.text:=FormatFloat('##,###,##0.00',Daj2Cena);    *)

//---
        SifDaj2 := 0;
        OK := false;

        if PovezavaBiv_Dajatev_prm then begin
          sqlTaksa.Close;
          Stavek := sqlTT_Bivanje.SQL.Text;
          Stavek := Replace(Stavek, ':KRITERIJ_komplat_replace', 'STORITEV.KRITERIJ_ID_1 not in ('+Kriterij_TT_prm+') or 0 in ('+Kriterij_TT_prm+')', False);
          sqlTaksa.SQL.Text := Stavek;
          sqlTaksa.paramByName('Biv_id').AsInteger:=SifBiv;
          sqlTaksa.paramByName('Valuta').AsInteger:=TekocaValutaTT;
          sqlTaksa.paramByName('Obr').AsInteger:=Globals.TekociObrat;
          sqlTaksa.paramByName('Pog').AsInteger:=IND_CENIK;
          sqlTaksa.paramByName('Vrsta').AsInteger:=Dajatve;
          sqlTaksa.paramByName('Danes').AsDateTime:=Date;
          sqlTaksa.Open;
          OK := not (sqlTaksa.Eof and sqlTaksa.Bof);
        end;

        if not OK then begin
          sqlTaksa.Close;
          Stavek := sqlTT_osn.SQL.Text;
          Stavek := Replace(Stavek, ':KRITERIJ_komplat_replace', 'STORITEV.KRITERIJ_ID_1 not in ('+Kriterij_TT_prm+') or 0 in ('+Kriterij_TT_prm+')', False);
          sqlTaksa.SQL.Text := Stavek;
          sqlTaksa.paramByName('Valuta').AsInteger:=TekocaValutaTT;
          sqlTaksa.paramByName('Obr').AsInteger:=Globals.TekociObrat;
          sqlTaksa.paramByName('Pog').AsInteger:=IND_CENIK;
          sqlTaksa.paramByName('Vrsta').AsInteger:=Dajatve;
          sqlTaksa.paramByName('Danes').AsDateTime:=Date;
          sqlTaksa.Open;
        end;

        OK := false;
        sqlTaksa.First;
        while (not sqlTaksa.EOF) AND (not OK) do begin
          if (Oproscen AND ((sqlTaksaOPROSCEN.AsInteger=1)OR(sqlTaksaLETO_OD.AsInteger=999))) OR
             ((Year >= sqlTaksaLETO_OD.AsInteger) AND
              (Year <  sqlTaksaLETO_DO.AsInteger)) then begin

            SifDaj2 := sqlTaksaSTORITEV_ID.AsInteger;

            if Oproscen then begin
              if (sqlTaksaOPROSCEN.AsInteger=1) OR
                 (sqlTaksaLETO_OD.AsInteger=999) then
                OK := true;
            end
            else
              OK := true;

          end;
          if SifDaj2=0 then
            SifDaj2 := sqlTaksaSTORITEV_ID.AsInteger;

          sqlTaksa.next;
        end;
        sqlTaksa.Close;

        if SifDaj2=0 then
          SifDaj2 := SifraDajatve2_prm;

        dajatev2_id.text:=IntToStr(SifDaj2);
        Dajatev2.text:=NazivStoritve(4,SifDaj2);
        Daj2Cena:=CenaStoritveNaDan(IND_CENIK{SifraPogodbe},Globals.TekociObrat,
                                    4,SifDaj2,TekocaValutaTT,DatumCenika,Dajatev2_ai);
        CenaDajatve2.text:=FormatFloat('##,###,##0.00',Daj2Cena);

//----


      end;
    end;
  end;

  if (SifPrijavnina_prm<>0) AND cbPrijavnina.Visible AND (DefoltPrijavnina_prm=1) AND (PrijavninaStarost_prm<>0) then begin
    //Year := Trunc((Date-DatRojen)/365);
    if Year >= PrijavninaStarost_prm then begin
      Prijavnina := PrijavninaTG;
      if Prijavnina = 2  then begin // agencija, ko je TT na  prostem raèunu
        if ObracunPrij_rez = 1 then
          cbPrijavnina.ItemIndex := 1
        else
          cbPrijavnina.ItemIndex := 0;
      end
      else if (Prijavnina = 1) AND (OsnovaBivanja=0) then begin     // Ind., cena je 0 --> vprašanje
        cbPrijavnina.ItemIndex := Ord(MessageDlg(PrevedenTekst('Potrdi vpis prijavnine?'),mtConfirmation,[mbYes,mbNo],0)=mrYes);
      end
      else
        cbPrijavnina.ItemIndex := Prijavnina;
    end
    else
      cbPrijavnina.ItemIndex := 0;
  end;
end;

procedure TdlgPrijave.Obdelaj_TT_V_ceni_bivanja;
begin
  Korekcija_ceneZnesek := 0;

  if ( (ZahtevaDajatve_prm AND (Daj1Cena<>0) ) OR
       (ZahtevaDajatve2_prm AND (Daj2Cena<>0) ) ) AND
     ((dmPrijave.tblPrijaveRezervacija_id.asinteger<>0) AND (Pogodba_id<>0)) then begin


      dmsql.query('select TT_V_CENI, PRIJAVNINA_V_CENI from POGODBA '+
                  'where POGODBA_ID = '+IntToStr(Pogodba_id),'DBRECEPC');

      if (not dmsql.Prazno) then begin

        if ZahtevaDajatve_prm AND (Daj1Cena<>0) AND (dmsql.sql.fieldbyname('TT_V_CENI').AsInteger=1) then
          Korekcija_ceneZnesek := Korekcija_ceneZnesek + Daj1Cena;

        if ZahtevaDajatve2_prm AND (Daj2Cena<>0) AND (dmsql.sql.fieldbyname('TT_V_CENI').AsInteger=1) then
          Korekcija_ceneZnesek := Korekcija_ceneZnesek + Daj2Cena;

      end;

    end;

end;



procedure TdlgPrijave.STORITEV_IDExit(Sender: TObject);
var Vrednost,err:Integer;
    OsnCena : Double;
    Tekst : string;

  function PlacanVnaprej : boolean;
  begin
    Result := false;
    dmsql.query('select PREMESTITEV.STORITEV_ID,PREMESTITEV.CENIK_AI,RACUNI.DATUM_DO '+
                'from PREMESTITEV, RACUNI '+
                'where PREMESTITEV.RACUN_ID_PLACILO = RACUNI.RACUN_ID '+
                 ' and PREMESTITEV.RACUN_ZAP_PLACILO = RACUNI.RACUN_ZAP '+
                 ' and PREMESTITEV.VRSTA_STORITVE = 3 '+
                 ' and PREMESTITEV.STATUS = ''A''' +
                 ' and PREMESTITEV.RACUN_ID_PLACILO is not NULL ' +
                 ' and PREMESTITEV.PRIJAVA_ID = '+IntToStr(TekocaPrijava),'DBRECEPC');

    if (not dmsql.Prazno) AND
       (dmsql.sql.fieldbyname('DATUM_DO').AsDateTime > TekociPrihod) then
      Result := true;
  end;

  procedure KontrolaPlacaneStoritve;
  begin
    if not FNovaPrijava then begin
      if (Vrednost <> PrvoBivanje) AND PlacanVnaprej then begin

        if Prevedi_prm then
          Tekst := 'Usluga je plaèane unapred! Dali održim prvo uslugu?'
        else
          Tekst := 'Storitev je plaèane vnaprej! V primeru spremembe bo '+#13+
                   'prišlo do razhajanja na raèunu. Ali obdržim prvotno storitev?';

        if MessageDlg(PrevedenTekst(Tekst),mtError,[mbYes,mbNo],0)=mrYes then begin
          Vrednost := PrvoBivanje;
          Storitev_id.text := IntToStr(PrvoBivanje);
          Storitev.text:=NazivStoritve_Oblika(3,PrvoBivanje,OblikaPaketa,OdbitekNaDan);
          Storitev_ai := PrvoBivanje_ai;
        end;
      end;
    end;
  end;

  function CenaNicOK : boolean;
  var
    Tip,Soba : Integer;
  begin
    Result := false;
    if (Recepcija_prm='CATEZ') then begin
      if not PrivilegijOK then begin
        Tip :=strtoint(tip_prostor_id.text);
        Soba:=strtoint(prostor_id.text);

        dmsql.Query('select BLOKADA_CENE_0 from TIP_PROSTOR '+
                    'where TIP_PROSTOR_ID = '+IntToStr(Tip), 'DBRECEPC');
        if (not dmsql.Prazno) AND (dmsql.sql.fieldbyname('BLOKADA_CENE_0').AsInteger = 1) then begin
          dmsql.Query('select PRIJAVA_ID from PREMESTITEV '+
                      'where PREMESTITEV.OBRAT_ID = '+IntToStr(Globals.TekociObrat) +
                       ' and PREMESTITEV.VRSTA_STORITVE = 3 '+
                       ' and PREMESTITEV.PRIJAVLJEN = '+#39+'D'+#39+
                       ' and PREMESTITEV.STATUS = '+#39+'A'+#39+
                       ' and PREMESTITEV.PROSTOR_ID = '+IntToStr(Soba) +
                       ' and PRIJAVA_ID <> '+IntToStr(TekocaPrijava), 'DBRECEPC');

          if dmSQL.Prazno then begin
            if Prevedi_prm then
              Tekst := 'Usluga s cijeno 0,00 nije dozvoljena!'
            else
              Tekst := 'Storitev s ceno 0,00 ni dovoljena!';

            MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
            Result := false;
          end
          else begin
            if Prevedi_prm then
              Tekst := 'Cijena usluge je 0,00! Dali nastavim?'
            else
              Tekst := 'Osnovna cena bivanja je 0,00! Nadajujem?';

            Result := MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrYes;
          end;
        end
        else begin
          if Prevedi_prm then
            Tekst := 'Cijena usluge je 0,00! Dali nastavim?'
          else
            Tekst := 'Osnovna cena bivanja je 0,00! Nadajujem?';

          Result := MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrYes;
        end;
      end
      else begin
        if Prevedi_prm then
          Tekst := 'Cijena usluge je 0,00! Dali nastavim?'
        else
          Tekst := 'Osnovna cena bivanja je 0,00! Nadajujem?';

        Result := MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrYes;
      end;
    end

    else if (Recepcija_prm='BLED_GHT') then begin
      if not Glob_PrijavaCenaNic then begin

        Tip :=strtoint(tip_prostor_id.text);
        Soba:=strtoint(prostor_id.text);

        dmSQL.Query('SELECT BIVANJE FROM PROSTOR WHERE OBRAT_ID='+inttostr(Globals.TekociObrat)+' AND PROSTOR_ID='+inttostr(Soba),'DBRECEPC');
        if (not dmSQL.Prazno) AND
           (dmSQL.SQL.FieldByName('BIVANJE').AsInteger=Vrednost) then begin
          Tekst := 'Osnovna cena bivanja je 0,00! Nadajujem?';
          Result := MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrYes;
        end

        else begin

          dmsql.Query('select PRIJAVA_ID from PREMESTITEV '+
                      'where PREMESTITEV.OBRAT_ID = '+IntToStr(Globals.TekociObrat) +
                       ' and PREMESTITEV.VRSTA_STORITVE = 3 '+
                       ' and PREMESTITEV.PRIJAVLJEN = '+#39+'D'+#39+
                       ' and PREMESTITEV.STATUS = '+#39+'A'+#39+
                       ' and PREMESTITEV.PROSTOR_ID = '+IntToStr(Soba) +
                       ' and PRIJAVA_ID <> '+IntToStr(TekocaPrijava), 'DBRECEPC');

          if not dmSQL.Prazno then begin
            Tekst := 'Osnovna cena bivanja je 0,00! Nadajujem?';
            Result := MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrYes;
          end

          else begin
            Tekst := 'Storitev s ceno 0,00 ni dovoljena!';
            MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
            Result := false;
          end;
        end;

      end
      else begin
        if Prevedi_prm then
          Tekst := 'Cijena usluge je 0,00! Dali nastavim?'
        else
          Tekst := 'Osnovna cena bivanja je 0,00! Nadajujem?';

        Result := MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrYes;
      end;
    end

    else begin
      if Prevedi_prm then
        Tekst := 'Cijena usluge je 0,00! Dali nastavim?'
      else
        Tekst := 'Osnovna cena bivanja je 0,00! Nadajujem?';

      Result := MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrYes;
    end;
  end;

begin
  if not FTestiraj then Exit;

  Val(Storitev_id.text,Vrednost,err);
  if ((ActiveControl=VALUTA_ID) OR (ActiveControl=cbPogodbaID)) AND ((err<>0) OR (Vrednost=0)) then Exit;

  if (not Storitev_Ni_popust) AND (Recepcija_prm='CATEZ') AND (Popust_id.text='') then
    PostaviOtroskiPopust(true, 0);

  if err=0 then begin
    Storitev.text:=NazivStoritve_Oblika(3,Vrednost,OblikaPaketa,OdbitekNaDan);
    if(Storitev.text='')then begin
      if Prevedi_prm then
        Tekst := 'Usluga ne postoji!'
      else
        Tekst := 'Vnešena številka bivanja ne obstaja!';

      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
      Storitev_Id.SetFocus;
      Storitev_Id.SelectAll;
    end else begin
      KontrolaPlacaneStoritve;

      if EksaktnaCenaIzRez_prm AND (dmPrijave.tblPrijaveREZERVACIJA_ID.AsInteger <> 0) AND NiZZZS_cenik then begin
        PreveriCenoIzRez(sifrapogodbe,Vrednost,Storitev_ai);
      end;

      if Storitev_ai <> 0 then
        OsnCena := CenaStoritve(Storitev_ai,TekocaValuta)
      else
        OsnCena := CenaStoritveNaDan(sifrapogodbe,Globals.TekociObrat,3,Vrednost,TekocaValuta,DatumCenika,Storitev_ai);


      if AgPopust<>0 then
        OsnCena := OsnCena * (100-AgPopust) / 100;
      CenaStoritve_B.text:=FormatFloat('##,###,##0.00',OsnCena);
      ZnizanaCena_B.text:=FormatFloat('##,###,##0.00',CenaBivSPopustom(OsnCena));

      if Cena_na_sobo_enotna_storitev_prm then
        dlgPrijave.PostaviStoritevNaSobo_ZaSostanovalca(StrToInt(prostor_id.text));


      if SkrijPogodbeneCene(SifraPogodbe) then begin
        CenaStoritve_B.Visible := false;
        ov1.Visible := false;
        ZnizanaCena_B.Visible := false;
        ov4.Visible := false;
      end
      else begin
        CenaStoritve_B.Visible := true;
        ov1.Visible := true;
        PostaviVidnostZnizaneCene;
      end;

      if Storitev_ai=0 then begin
        if Prevedi_prm then
          Tekst := 'Usluga ne postoji u cijenovniku!'
        else
          Tekst := 'Izbrano bivanja ne obstaja v ceniku!';

        MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
        Storitev_Id.SetFocus;
        Storitev_Id.SelectAll;
      end
      else begin
        OsnovaBivanja:=OsnovnaCenaBivanja(Storitev_ai,TekocaValuta);
        DolocisteviloPaketov(true);

        if OsnovaBivanja=0 then begin
          if CenaNicOK then
            PostaviDajatve(false,Vrednost,Storitev_ai)
          else begin
            Storitev_Id.SetFocus;
            Storitev_Id.SelectAll;
          end;

        end
        else
          PostaviDajatve(false,Vrednost,Storitev_ai);

        if Storitev_id.Modified then
          DolociPostrezbo;
      end;
    end;
  end else begin
      if Prevedi_prm then
        Tekst := 'Birani znaki nisu brojke!'
      else
        Tekst := 'Vnešeni znaki niso številke!';
      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
    Storitev_Id.SetFocus;
    Storitev_Id.SelectAll;
  end;
end;

procedure TdlgPrijave.DAT_ODHExit(Sender: TObject);
var
  Tekst : string;
begin
  if not FTestiraj then Exit;

  PrikaziStDni;

 { DatumObracuna:=Trunc(DatumZadnjegaObracuna(Globals.TekociObrat));
  if dmPrijave.TblPrijaveDat_Pri.value<DatumObracuna then begin
    MessageDlg('Datum prihoda ni ustrezen!',mtError,[mbOk],0);
    ActiveControl:=DAT_ODH;
    DAT_ODH.SelectAll;
  end
  else}
  if (dmPrijave.TblPrijaveDat_Pri.value > dmPrijave.TblPrijaveDat_Odh.value)or
     (dmPrijave.TblPrijaveDat_Odh.value<date) then begin
    if Prevedi_prm then
      Tekst := 'Birani datum ne odgovara!'
    else
      Tekst := 'Vnešen datum ni ustrezen!';

    MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
    DAT_ODH.SetFocus;
    DAT_ODH.SelectAll;
  end else begin
    TekociPrihod:=dmPrijave.TblPrijaveDat_Pri.value;
    TekociOdhod :=dmPrijave.TblPrijaveDat_Odh.value;
    if not(storitev_id.Text='')then DolocisteviloPaketov(true);
  end;
end;

procedure TdlgPrijave.DAJATEV1_IDExit(Sender: TObject);
var Vrednost,err,cen_ai:Integer;
    Tekst : string;

  procedure KontrolaVeljavnosti;
  var
    TT_vklj : boolean;
  begin
    if Auto_TT_prm AND CheckVkljucenaTT_prm AND (SifraTT_Vkljuc_prm <> 0) then begin

      TT_vklj := TT_Vkljucena(Storitev_ai);

      if TT_vklj AND (Vrednost <> SifraTT_Vkljuc_prm) then begin
        if MessageDlg(PrevedenTekst('Izbrana tur. taksa ni ustrezna, ker je tur. taksa vkljuèena v ceno osnovne storitve. Postavi ustrezno?'),mtWarning,[mbYes,mbNo],0)=mrYes then begin
          Vrednost := SifraTT_Vkljuc_prm;
          Dajatev1_id.text := IntToStr(SifraTT_Vkljuc_prm);
          Dajatev1_Id.SetFocus;
          Dajatev1_Id.SelectAll;
        end;
      end
      else if (not TT_vklj) AND (Vrednost = SifraTT_Vkljuc_prm) then begin
        if MessageDlg(PrevedenTekst('Izbrana tur. taksa ni ustrezna, ker tur. taksa NI vkljuèena v ceno osnovne storitve. Postavi ustrezno?'),mtWarning,[mbYes,mbNo],0)=mrYes then begin
          PostaviDajatve(true,StrToInt(Storitev_Id.text),Storitev_ai);
          Dajatev1_Id.SetFocus;
          Dajatev1_Id.SelectAll;
        end;
      end;
    end;
  end;

begin
  if not FTestiraj then Exit;

  if Dajatev1_id.text='' then begin
{    if MessageDlg('Ali je dajatev (taksa,zavarovanje) potrebna?',mtWarning,[mbYes,mbNo],0)=mrYes then begin}
    if ZahtevaDajatve_prm then begin
      Dajatev1_Id.SetFocus;
      Dajatev1_Id.SelectAll;
    end
    else begin
      Dajatev1.text:='';cenaDajatve1.text:='';
    end;
    exit;
  end;

  Val(Dajatev1_id.text,Vrednost,err);
  if err=0 then begin
    Dajatev1.text:=NazivStoritve(4,vrednost);
    if(Dajatev1.text='')then begin
      if Prevedi_prm then
        Tekst := 'Dažbina ne postoji!'
      else
        Tekst := 'Vnešena številka dajatve ne obstaja!';

      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
      Dajatev1_Id.SetFocus;
      Dajatev1_Id.SelectAll;
    end else begin
      Daj1Cena:=CenaStoritveNaDan(IND_CENIK{SifraPogodbe},Globals.TekociObrat,4,vrednost,TekocaValutaTT,DatumCenika,cen_ai);
      if Cen_ai=0 then begin
        if Prevedi_prm then
          Tekst := 'Dažbina ne postoji u cijenovniku!'
        else
          Tekst := 'Izbrana dajatev ne obstaja v ceniku!';

        MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
        Dajatev1_Id.SetFocus;
        Dajatev1_Id.SelectAll;
      end
      else begin
        Dajatev1_ai:=cen_ai;
        CenaDajatve1.text:=FormatFloat('##,###,##0.00',Daj1Cena);

        KontrolaVeljavnosti;
      end;
    end;
  end else begin
      if Prevedi_prm then
        Tekst := 'Birani znaki nisu brojke!'
      else
        Tekst := 'Vnešeni znaki niso številke!';
      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
    Dajatev1_Id.SetFocus;
    Dajatev1_Id.SelectAll;
  end;
end;

procedure TdlgPrijave.DAJATEV2_IDExit(Sender: TObject);
var Vrednost,err,cen_ai:Integer;
    Tekst : string;
begin
  if not FTestiraj then Exit;
  if Dajatev2_id.text='' then begin
{    if MessageDlg('Ali je dajatev (taksa,zavarovanje) potrebna?',mtWarning,[mbYes,mbNo],0)=mrYes then begin}
    if ZahtevaDajatve2_prm then begin
      if (Recepcija_prm='CATEZ') AND (PoisciOproscenOK OR (Daj1Cena=0)) then Exit;

      Dajatev2_Id.SetFocus;
      Dajatev2_Id.SelectAll;
    end
    else begin
      Dajatev2.text:='';cenaDajatve2.text:='';
    end;
    exit;
  end;

  Val(Dajatev2_id.text,Vrednost,err);
  if err=0 then begin
    Dajatev2.text:=NazivStoritve(4,vrednost);
    if(Dajatev2.text='')then begin
      if Prevedi_prm then
        Tekst := 'Dažbina ne postoji!'
      else
        Tekst := 'Vnešena številka dajatve ne obstaja!';

      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
      Dajatev2_Id.SetFocus;
      Dajatev2_Id.SelectAll;
    end else begin
      if Dajatev1_id.text=Dajatev2_id.text then begin
        MessageDlg(PrevedenTekst('Vnešena številka dajatve se ponavlja!'),mtError,[mbOk],0);
        Dajatev2_Id.SetFocus;
        Dajatev2_Id.SelectAll;
      end else begin
        Daj2Cena:=CenaStoritveNaDan(IND_CENIK{SifraPogodbe},Globals.TekociObrat,4,vrednost,TekocaValutaTT,DatumCenika,cen_ai);
        if Cen_ai=0 then begin
          if Prevedi_prm then
            Tekst := 'Dažbina ne postoji u cijenovniku!'
          else
            Tekst := 'Izbrana dajatev ne obstaja v ceniku!';

          MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
          Dajatev2_Id.SetFocus;
          Dajatev2_Id.SelectAll;
        end
        else begin
          Dajatev2_ai:=cen_ai;
          CenaDajatve2.text:=FormatFloat('##,###,##0.00',Daj2Cena);
        end;
      end;
    end;
  end else begin
      if Prevedi_prm then
        Tekst := 'Birani znaki nisu brojke!'
      else
        Tekst := 'Vnešeni znaki niso številke!';
      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
    Dajatev2_Id.SetFocus;
    Dajatev2_Id.SelectAll;
  end;
end;

procedure TdlgPrijave.DAJATEV2_IDChange(Sender: TObject);
begin
  dajatev2.text:='';
  cenadajatve2.text:='0,00';
end;

procedure TdlgPrijave.POPUST_IDKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var sifra:integer;
    naziv:string;
    odstotek:double;
begin
  case key of
    VK_F2 : if not POPUST_ID.ReadOnly then begin
              Key:=0;
              if ListaPopustov(Globals.TekociObrat,'P',sifra,naziv,odstotek) then begin
                Popust_id.text:=inttostr(sifra);
                Popust.text:=naziv;
                PopustOds:=odstotek;
                Popust_ods.text:=FormatFloatPopust(odstotek);
              end;
            end;
    VK_Delete : begin
                  Popust_id.text:='';
                  {Popust.text:='';
                  PopustOds:=0;
                  Popust_ods.text:='0.00';
                  POPUST_ODS.Enabled := false;}
                end;
  end;
end;

procedure TdlgPrijave.POPUST_IDExit(Sender: TObject);
var stevilo,err:integer;
    procent,OsnCena:double;
    Tekst : string;
begin
  if not FTestiraj then Exit;
  if (Popust_id.text='')or(Popust_id.text='0')then begin
    PopustOds:=0;
    {Popust_ods.Enabled := false;}
    exit;
  end;

  Val(Popust_id.text,stevilo,err);
  if err=0 then begin
    Popust.text:=NazivPopusta(Globals.TekociObrat,stevilo, procent);
    //Popust.text:=NazivPopusta_rez(dmPrijave.tblPrijaveREZERVACIJA_ID.asinteger,Globals.TekociObrat,stevilo, procent);
    if(Popust.text='')then begin
      if Prevedi_prm then
        Tekst := 'Popust ne postoji!'
      else
        Tekst := 'Vnešena številka popusta ne obstaja!';
      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
      Popust_id.SetFocus;
      Popust_id.SelectAll;
      {Popust_ods.Enabled := false;}
    end else begin
      if {!!!! 28.08.2024 !!! (PopustIzRez<>0) AND} (PopustIdIzRez=stevilo) then begin
        PopustOds:=PopustIzRez;
        Popust_ods.text:=FormatFloatPopust(PopustOds);
      end
      else if not ((procent=0) AND (PopustOds<>0)) then begin
        PopustOds:=procent;
        Popust_ods.text:=FormatFloatPopust(PopustOds);
      end;
      {Popust_ods.Enabled := true;}

      OsnCena := CenaStoritve(Storitev_ai,TekocaValuta);
      if AgPopust<>0 then
        OsnCena := OsnCena * (100-AgPopust) / 100;
      ZnizanaCena_B.text:=FormatFloat('##,###,##0.00',CenaBivSPopustom(OsnCena));
      PostaviVidnostZnizaneCene;

    end;
  end else begin
      if Prevedi_prm then
        Tekst := 'Birani znaki nisu brojke!'
      else
        Tekst := 'Vnešeni znaki niso številke!';
      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
      Popust_id.SetFocus;
      Popust_id.SelectAll;
      {Popust_ods.Enabled := false;}
  end;
end;

procedure TdlgPrijave.POPUST_IDChange(Sender: TObject);
var stevilo,err:integer;
    procent:double;
begin
  Val(Popust_id.text,stevilo,err);
  if (err=0) AND (stevilo<>0) then begin
    Popust.text:=NazivPopusta(Globals.TekociObrat,stevilo, procent);
    //Popust.text:=NazivPopusta_rez(dmPrijave.tblPrijaveREZERVACIJA_ID.asinteger,Globals.TekociObrat,stevilo, procent);
    if {!!!! 28.08.2024 !!! (PopustIzRez<>0) AND} (PopustIdIzRez=stevilo) then
      PopustOds:=PopustIzRez
    else
      PopustOds:=procent;
    Popust_ods.text:=FormatFloatPopust(PopustOds);
    POPUST_ODS.Enabled := PopustOds = 0;
    if (Recepcija_prm='PALACE') AND (PopustOds=100) AND ( (Date - Int(DatRojen)) < (Status_otrok_prm * 365) ) then begin
      cbObroki.ItemIndex := 0;
      ObrokiSave := cbObroki.ItemIndex;
    end;
  end else begin
    Popust.text:='';
    PopustOds:=0;
    Popust_ods.text:='0.00';
    POPUST_ODS.Enabled := false;
  end;
  PostaviVidnostZnizaneCene;
end;

Function TdlgPrijave.PrepisRezervacije(RezervacijaId,DolociloId:LongInt):boolean;
var Sql2:TFDQuery;
    Soba,SobaTmp,SteviloSob,Obrat_id_stor,SifBivanja:Integer;
    OsnCena : Double;
    OK, Biv_OK,TT1_OK,TT2_OK : boolean;
    Naziv,Obroki, OP:string;
    DatPrihod : TDateTime;


  procedure PreveriGostaIzPredpriprave;
  var
    Soba,Tip,status,nadstropje:integer;
    Lega : string;
    st_gosta : double;
    Skupina_id,Prostorid, RezId,DolId,drz_id,JS : LongInt;
    Datpri,Datodh : TDateTime;
    Naziv,Priimek,Ime,naslov,kraj,rojen,opomba,spo,Dokum,TipDok,IdDok,tel,mail:string;
    DatRoj:TDateTime;
  begin
//Igor 20.02.2013 >> ok
    if (Recepcija_prm='LARIX') AND (izbranasoba=-9999) AND (prostor_id.text<>'') then
      izbranasoba := StrToInt(prostor_id.text);
//Igor 20.02.2013 <<

    if izbranasoba>0 then
      dmsql.query('select count(1) as CNT from KARTPRIJ '+
                  'where REZERVACIJA_ID = '+IntToStr(dmPrijave.tblPrijaveREZERVACIJA_ID.asinteger)+
                   ' and DOLOCILO_ID = '+IntToStr(dmPrijave.tblPrijavePOSTAVKA_ID.asinteger)+
                   ' and PROSTOR_ID = '+IntToStr(izbranasoba)+
                   ' and OBRAT_ID = '+IntToStr(Globals.TekociObrat)+
                   ' and TIP_KART=''P''','DBRECEPC')
    else
      dmsql.query('select count(1) as CNT from KARTPRIJ '+
                  'where REZERVACIJA_ID = '+IntToStr(dmPrijave.tblPrijaveREZERVACIJA_ID.asinteger)+
                   ' and DOLOCILO_ID = '+IntToStr(dmPrijave.tblPrijavePOSTAVKA_ID.asinteger)+
                   ' and OBRAT_ID = '+IntToStr(Globals.TekociObrat)+
                   ' and TIP_KART=''P''','DBRECEPC');
    if (not dmsql.Prazno) AND (dmsql.sql.fieldbyname('CNT').AsInteger = 1) then begin
      if izbranasoba>0 then
        dmsql.query('select KART_AI,PROSTOR_ID,IMEGOSTA,DAT_PRI,DAT_ODH,PRIJAVA_ID,PLACNIK_ID,REZERVACIJA_ID,DOLOCILO_ID from KARTPRIJ '+
                    'where REZERVACIJA_ID = '+IntToStr(dmPrijave.tblPrijaveREZERVACIJA_ID.asinteger)+
                     ' and DOLOCILO_ID = '+IntToStr(dmPrijave.tblPrijavePOSTAVKA_ID.asinteger)+
                     ' and PROSTOR_ID = '+IntToStr(izbranasoba)+
                     ' and OBRAT_ID = '+IntToStr(Globals.TekociObrat)+
                     ' and TIP_KART=''P''','DBRECEPC')
      else
        dmsql.query('select KART_AI,PROSTOR_ID,IMEGOSTA,DAT_PRI,DAT_ODH,PRIJAVA_ID,PLACNIK_ID,REZERVACIJA_ID,DOLOCILO_ID from KARTPRIJ '+
                    'where REZERVACIJA_ID = '+IntToStr(dmPrijave.tblPrijaveREZERVACIJA_ID.asinteger)+
                     ' and DOLOCILO_ID = '+IntToStr(dmPrijave.tblPrijavePOSTAVKA_ID.asinteger)+
                     ' and OBRAT_ID = '+IntToStr(Globals.TekociObrat)+
                     ' and TIP_KART=''P''','DBRECEPC');
      if (not dmsql.Prazno) then begin
        FKart_ai  := dmsql.sql.fieldbyname('KART_AI').AsInteger;
        Datodh    := dmsql.sql.fieldbyname('DAT_ODH').AsDateTime;
        Prostorid := dmsql.sql.fieldbyname('PROSTOR_ID').AsInteger;
        st_gosta  := dmsql.sql.fieldbyname('PRIJAVA_ID').AsFloat;
        Naziv     := dmsql.sql.fieldbyname('IMEGOSTA').AsString;
      end;
    end
    else if (not dmsql.Prazno) AND (dmsql.sql.fieldbyname('CNT').AsInteger > 1) then begin
      { izbira iz liste }
      IzbiraPredPripravePrekoGosta(Globals.TekociObrat,
                                   dmPrijave.tblPrijaveREZERVACIJA_ID.asinteger,
                                   dmPrijave.tblPrijavePOSTAVKA_ID.asinteger,
                                   izbranasoba,
                                   FKart_ai,st_gosta,Naziv,Skupina_id,Prostorid,Datpri,Datodh,RezId,DolId);
    end;


    if FKart_ai <> 0 then begin
      IzbranKart_ai := FKart_ai;
      dmPrijave.tblPrijaveDAT_ODH.AsDateTime:=DatOdh;
      TekociOdhod  := dmPrijave.tblPrijaveDAT_ODH.value;

      if (PROSTOR_ID.text = '') OR (izbranasoba<>ProstorId) then begin
        Soba := ProstorId;
        if SobaObstaja(Globals.TekociObrat,0,Soba, tip,status,nadstropje,Lega) then begin
          Tip_prostor_id.text:=inttostr(tip);
          Tipprostora.text:=NazivTipaSobe(tip);
        end;
        PROSTOR_ID.text:=inttostr(Soba);
        izbranasoba := Soba;
      end;

      if (st_gosta = 0) OR (not ObvezenGost_prm) then begin
        podatki1.text:=Naziv;
        dmGosti.RazbijPiimekImeGosta(Naziv, Priimek,Ime);
        Edit1.text:=Priimek;
        Edit2.text:=Ime;
      end
      else begin
        dmPrijave.tblPrijaveGOST_ID.Value:=st_gosta;
        //if PodatkiGosta(st_gosta,Naziv,Priimek,Ime,naslov,kraj,rojen,opomba,drz_id,spo,Dokum) then begin
        if PodatkiGosta2(st_gosta,Naziv,Priimek,Ime,naslov,kraj,rojen,opomba,drz_id,JS,spo,Dokum,TipDok,IdDok,tel,mail,DatRoj) then begin
          IzbranGost_id  := st_gosta;
          Podatki1.text:=dmGosti.PocistiTekst(Naziv);
          Edit1.text:=dmGosti.PocistiTekst(Priimek);
          Edit2.text:=dmGosti.PocistiTekst(Ime);
          if Recepcija_prm='HIT' then begin
            Podatki2.text:=Naslov + ' - ' +Kraj;
            Podatki3.text:=Dokum;
            Podatki4.text:=Rojen;
          end
          else begin
            Podatki2.text:=Naslov;
            Podatki3.text:=Kraj;
            Podatki4.text:=Rojen;
          end;
          Podatki5.text:=Opomba;

          Podatki6.ItemIndex := IndexOfSpol(spo);
          Podatki7.text:=FormatDateTime('dd.mm.yyyy',Int(DatRoj));
//          DatRojen := DatRoj;
          Edit3.text:=dmGosti.StarostOsebe(DatRoj);
          Podatki8.text:=IntToStr(drz_id);
          Podatki9.text:=Naziv_Drzave(drz_id);
          if Podatki9.text='' then
            Podatki8.text := Podatki9.text;
          Podatki10.ItemIndex := IndexOfObjectText(TipDok);
          Podatki11.text:=IdDok;
          PodatkiEnabled(false);

          DrzavaId:=drz_id;
          JezikSKId:=JS;
          TekociSpol:=spo;
          TipDokumenta := TipDok;
          IdDokumenta := IdDok;
          NasUlica := naslov;
          NasKraj := kraj;
          Gsm := tel;
          email := mail;
          PrikazCRM(dmPrijave.tblPrijaveGost_id.Value);
        end else begin
          Podatki1.text:='';
          Podatki2.text:='';
          Podatki3.text:='';
          Podatki4.text:='';
          Podatki5.text:='';

          DrzavaId:=0;
          JezikSKId:=0;
          TekociSpol:='';
          DatRojen:=0;
          TipDokumenta:='';
          IdDokumenta:='';
          NasUlica := '';
          NasKraj := '';
          Gsm := '';
          email := '';

          Podatki6.ItemIndex := -1;
          Podatki7.text:='';
          Edit3.text:='';
          Podatki8.text:='';
          Podatki9.text:='';
          Podatki10.ItemIndex := -1;
          Podatki11.text:='';
          PodatkiEnabled(false);
          PrikazCRM(0);
          Edit1.text:='';
          Edit2.text:='';
        end;
      end;
    end;
  end;

  procedure PreveriInPodajTerminiObrokov;
  begin
    if (cbObroki.ItemIndex <> 0) AND (dmPrijave.tblPrijaveURA_Z.asinteger = 0) then begin

      dmsql.query('select URA_Z, URA_K, URA_V from PRIJAVA '+
                  ' where REZERVACIJA_ID='+IntToStr(RezervacijaId)+
                    ' and PRIJAVLJEN=''D'' order by PRIJAVA_ID','DBRECEPC');
      if (not dmsql.Prazno) then begin

        if dmsql.sql.fieldbyname('URA_Z').Value <> null then
          dmPrijave.tblPrijaveURA_Z.asinteger := dmsql.sql.fieldbyname('URA_Z').AsInteger;
        if dmsql.sql.fieldbyname('URA_K').Value <> null then
          dmPrijave.tblPrijaveURA_K.asinteger := dmsql.sql.fieldbyname('URA_K').AsInteger;
        if dmsql.sql.fieldbyname('URA_V').Value <> null then
          dmPrijave.tblPrijaveURA_V.asinteger := dmsql.sql.fieldbyname('URA_V').AsInteger;
      end;
    end;
  end;

begin
//  if DnevneCene_prm and (not dlgPrijave.FNovaPrijava) then exit;

  Biv_OK := false;
  TT1_OK := false;
  TT2_OK := false;

  Sql2:=TFDQuery.create(self);
  Sql2.Sql.clear;
  sql2.sql.add('SELECT GOST_ID,NAZIV_OSEBA,PARTNER_ID,NAC_OBR_TT,NAC_OBR_PRIJAVNINA,TIP_GOST_ID,TIP_PROGRAM_ID,TIP_PK_ID,'+
                      'DATUM_ZAC,DATUM_KON,TIP_OBROK_P,TIP_OBROK_O,OBROKI,DIETA,FLAMBE,POGODBA_ID,TIP_PROSTORA,ALI_ZASEDA_LEZ,STATUS,DRZAVA_ID,STATUS_GOSTA,OSEBA_ID_STAT,OPOMBA '+
               'FROM REZERV_DOLOCILA WHERE REZERVACIJA_ID='+IntToStr(RezervacijaId)+
               ' AND DOLOCILO_ID='+IntToStr(DolociloId));
  sql2.ConnectionName:='DBRECEPC';
  sql2.Open;
  if sql2.FieldByName('STATUS').asstring='S' then begin
    MessageDlg(PrevedenTekst('Rezervacija je STORNIRANA!'),mtError,[mbOk],0);
    Result:=False;
    sql2.free;
    exit;
  end;

  if (IzbranaSoba=-9) AND (Recepcija_prm<>'UNIOR') then begin
    if sql2.FieldByName('datum_kon').value>TekociOdhod then
      dmPrijave.TblPrijavedat_odh.value:=sql2.FieldByName('datum_kon').value;
    TekociOdhod := dmPrijave.TblPrijavedat_odh.value;
    exit;
  end;

  ImeGosta_rez := sql2.FieldByName('NAZIV_OSEBA').asstring;
  Gost_id_rez := sql2.FieldByName('gost_id').AsFloat;
  dmPrijave.TblPrijaveSkupina_id.asinteger:=sql2.FieldByName('Partner_id').asinteger;
  ObracunTT_rez := sql2.FieldByName('NAC_OBR_TT').asinteger;
  ObracunPrij_rez := sql2.FieldByName('NAC_OBR_PRIJAVNINA').asinteger;


  if (Recepcija_prm = 'DELFIN') AND (TG_otrok=3) then
    dmPrijave.TblPrijaveTip_gost_id.asinteger:=3
  else
    dmPrijave.TblPrijaveTip_gost_id.asinteger:=sql2.FieldByName('Tip_gost_id').asinteger;
  Otipgosta:=dmPrijave.tblPrijaveTIP_GOST_ID.asinteger;
  dmPrijave.TblPrijaveTip_program_id.asinteger:=sql2.FieldByName('Tip_program_id').asinteger;
  dmPrijave.TblPrijaveTip_pk_id.asinteger:=sql2.FieldByName('Tip_pk_id').asinteger;
  if (sql2.FieldByName('datum_kon').value>TekociOdhod) OR (Recepcija_prm='UNIOR') then
    dmPrijave.TblPrijavedat_odh.value:=sql2.FieldByName('datum_kon').value;
  TekociOdhod := dmPrijave.TblPrijavedat_odh.value;
  dmPrijave.TblPrijavetip_obrok_p.asstring:=sql2.FieldByName('Tip_obrok_p').asstring;
  dmPrijave.TblPrijavetip_obrok_o.asstring:=sql2.FieldByName('Tip_obrok_o').asstring;
  cbObroki.ItemIndex := dmPremestitve.IndeksOdObrokov(sql2.FieldByName('Obroki').asstring);
  ObrokiSave := cbObroki.ItemIndex;
  Obroki := sql2.FieldByName('Obroki').asstring;
// Igor 20.09.2013 >> ok
  if Recepcija_prm<>'DELFIN' then
    dmPremestitve.Dieta := sql2.FieldByName('DIETA').asinteger;
// Igor 20.09.2013 <<
  dmPremestitve.Flambe := sql2.FieldByName('FLAMBE').asinteger;
  StatGost_rez := sql2.FieldByName('STATUS_GOSTA').asString;
  StatOdobril_rez := sql2.FieldByName('OSEBA_ID_STAT').asInteger;

  dmPrijave.tblprijaveALI_ZASEDA_LEZ.asstring:=sql2.FieldByName('ali_zaseda_lez').asstring;
  if PrenosOpombeRez_prm then begin
//    OP := sql2.FieldByName('OPOMBA').asstring;
//    dmPrijave.tblprijaveOPOMBA.AsString := Replace(OP, #$0D#$0A,' ',false);
    dmPrijave.tblprijaveOPOMBA.AsString := sql2.FieldByName('OPOMBA').asstring;
  end;

  if DrzavaRezervGosta_prm then
    Drz_id_rez:=sql2.FieldByName('DRZAVA_ID').asinteger;

  Pogodba_id := sql2.FieldByName('Pogodba_id').asinteger;
  if (sql2.FieldByName('Pogodba_id').asinteger>0) AND (sql2.FieldByName('Pogodba_id').asinteger<MAX_POG_CENIK) then
    dmPrijave.tblPrijavePOGODBA_ID.AsInteger := sql2.FieldByName('Pogodba_id').asinteger;
  if (sql2.FieldByName('Pogodba_id').asinteger>0) AND (PrikazCenikov_prm OR (Recepcija_prm='PALACE')OR(Recepcija_prm='BLED_GHT'))
     then begin
       SifraPogodbe:=CenikIzPogodbe(sql2.FieldByName('Pogodba_id').asinteger);
       if (SifraPogodbe=0) OR (SifraPogodbe=MAX_POG_CENIK) then
         SifraPogodbe:=sql2.FieldByName('Pogodba_id').asinteger;
       Postavi_cbPogodbaID;
       PogodbaRezervacije:=True;
     end else begin
       SifraPogodbe:=PostaviPrivzetiCenik(Globals.TekociObrat,IND_CENIK);
       Postavi_cbPogodbaID;
       PogodbaRezervacije:=False;
     end;

  if dlgPrijave.FNovaPrijava then begin
    Tip_Prostor_id.text:=sql2.FieldByName('Tip_prostora').asstring;
    RezervacijaTipa := sql2.FieldByName('Tip_prostora').asInteger;

    if izbranasoba>0 then begin
      PROSTOR_ID.text:=inttostr(izbranasoba);
      RezervacijaSobe := izbranasoba;
    end;

    if (PisiMetra_prm OR PisiVCVision_prm OR PisiSALTO_prm OR PisiRFID_prm OR PisiInhova_prm OR PisiDataPan_prm OR PisiProTrade_prm OR PisiOrbitaLock_prm OR
        PisiOnity_prm OR PisiGantner_prm OR PisiKonica_prm) AND (IzbranKart_ai=0) then
      PreveriGostaIzPredpriprave;


    SobaTmp := izbranasoba;
    SteviloSob:=SteviloRezerviranihSob(RezervacijaId,DolociloId);

    if SteviloSob=1 then begin
      Soba:=KateraSobaRezervirana(RezervacijaId,DolociloId,RezSobeOK,Naziv);
      RezervacijaSobe:=Soba;
      {Prostor_id.text:=IntToStr(KateraSobaRezervirana(RezervacijaId,DolociloId,RezervacijaSobe,IzbraniNazivGosta))}
      if (izbranasoba<=0) AND (Soba>0) then
        Prostor_id.text:=IntToStr(Soba)
      else if (izbranasoba>0) AND (Soba>0) AND (izbranasoba<>Soba) AND (IzbranKart_ai>0) then
        MessageDlg('Na rezervaciji in v predpripravi kljuèa sta razlièni številki sobe!' ,mtWarning,[mbOk],0);

    end
    else if (SteviloSob>1) AND (izbranasoba<=0) then begin  {POTREBNO JE IZBRAT REZERVIRANO SOBO ÈE JE !!!}
      repeat
        Soba:=IzbiraRezerviraneSobe(RezervacijaId,DolociloId,RezSobeOK,IzbraniNazivGosta);
        if Soba>-999999 then begin
          RezervacijaSobe:=Soba;
          Prostor_id.text:=IntToStr(Soba);
          izbranasoba := Soba;
        end;
      until Soba>-999999;
    end
    else if (SteviloSob>1) AND (izbranasoba>0) then begin
      {RezSobeOK := SobaRezervacijeKoriscena(RezervacijaId,DolociloId,RezervacijaSobe);}
      {Soba:=KateraNekoriscenaSobaRezervirana(RezervacijaId,DolociloId,RezervacijaSobe,Naziv);}
      Soba := SobaRezervacijeKoriscena(RezervacijaId,DolociloId,RezervacijaSobe, RezSobeOK);
      if Soba>-999999 then
        RezervacijaSobe:=Soba;
    end
    else if (SteviloSob<1) then
      RezervacijaSobe:=-999999;

    //if RezervacijaSobe>-999999 then
    //  Kontrola_DodLezezisce_PostaviPopust(RezervacijaTipa,RezervacijaSobe);
  end; {samo FNovaPrijava}


  if int(TekociPrihod) < sql2.FieldByName('datum_zac').value then
    DatPrihod := sql2.FieldByName('datum_zac').value
  else
    DatPrihod := int(TekociPrihod);

  {prepisemo nosilca iz rezervacije}
  if dlgPrijave.FNovaPrijava then begin
    sql2.Close;
    Sql2.Sql.clear;
// Igor 06.06.2013 >> ok
    sql2.SQL.add('select NOSILEC_ID,POGODBA_ID,KK_1,KK_2,KK_VELJ from REZERVACIJA '+
                 ' where REZERVACIJA_ID='+IntToStr(dmprijave.tblPrijaveREZERVACIJA_ID.AsInteger));
    sql2.Open;
    if not sql2.EOF then begin

      if sql2.fieldbyname('NOSILEC_ID').asInteger <> 0 then
        dmPrijave.tblPrijaveNOSILEC_ID.asinteger := sql2.fieldbyname('NOSILEC_ID').asInteger;

      if (sql2.FieldByName('POGODBA_ID').asinteger>0) AND (sql2.FieldByName('POGODBA_ID').asinteger<MAX_POG_CENIK) then
        dmPrijave.tblPrijavePOGODBA_ID.AsInteger := sql2.FieldByName('POGODBA_ID').asinteger;

// ODMAKNJENO 21.02.2019
//      if Rez_KredKard_prm AND
//         ((sql2.fieldbyname('KK_1').asString <> '') OR
//          (sql2.fieldbyname('KK_2').asString <> '') OR
//          (sql2.fieldbyname('KK_VELJ').asString <> '')) then begin
//        dmPrijave.tblPrijaveKK_1.AsString := sql2.fieldbyname('KK_1').asString;
//        dmPrijave.tblPrijaveKK_2.AsString := sql2.fieldbyname('KK_2').asString;
//        dmPrijave.tblPrijaveKK_VELJ.AsString := sql2.fieldbyname('KK_VELJ').asString;
//      end;
    end;
// Igor 06.06.2013 <<
  end;

  {prepisemo se rezervirane storitve}
  sql2.Close;
  Sql2.Sql.clear;

  OK := false;
  if DnevneCene_prm then begin
    if PrenosTT_RezPrij_prm then
        sql2.SQL.add('SELECT VRSTA_STORITVE,STORITEV_ID,POGODBA_ID,VALUTA_ID,AG_POPUST_ODS,CENA,CENIK_AI,OBRAT_ID,FIKSNA_CENA, OBROKI FROM REZERV_STORITVE_DNEVNI '+
                     'WHERE VRSTA_STORITVE <= 4 AND REZERVACIJA_ID='+
                     IntToStr(RezervacijaId)+' AND DOLOCILO_ID='+IntToStr(DolociloId)+' AND DATUM='+FormatSQLDate(DatPrihod))
      else
        sql2.SQL.add('SELECT VRSTA_STORITVE,STORITEV_ID,POGODBA_ID,VALUTA_ID,AG_POPUST_ODS,CENA,CENIK_AI,OBRAT_ID,FIKSNA_CENA, OBROKI FROM REZERV_STORITVE_DNEVNI '+
                     'WHERE VRSTA_STORITVE < 4 AND REZERVACIJA_ID='+
      //               'WHERE VRSTA_STORITVE <= 4 AND REZERVACIJA_ID='+   // ob renosu TT iz rez. ne upošteva otroških TT
                     IntToStr(RezervacijaId)+' AND DOLOCILO_ID='+IntToStr(DolociloId)+' AND DATUM='+FormatSQLDate(DatPrihod));
    sql2.Open;
    OK := not (sql2.Bof and sql2.EOF);
  end;

  if not OK then begin
    Sql2.Sql.clear;
    if PrenosTT_RezPrij_prm then
        sql2.SQL.add('SELECT VRSTA_STORITVE,STORITEV_ID,POGODBA_ID,VALUTA_ID,AG_POPUST_ODS,CENA,CENIK_AI,OBRAT_ID,FIKSNA_CENA, '''' as OBROKI FROM REZERV_STORITVE '+
                     'WHERE VRSTA_STORITVE <= 4 AND REZERVACIJA_ID='+
                     IntToStr(RezervacijaId)+' AND DOLOCILO_ID='+IntToStr(DolociloId))
      else
        sql2.SQL.add('SELECT VRSTA_STORITVE,STORITEV_ID,POGODBA_ID,VALUTA_ID,AG_POPUST_ODS,CENA,CENIK_AI,OBRAT_ID,FIKSNA_CENA, '''' as OBROKI FROM REZERV_STORITVE '+
                     'WHERE VRSTA_STORITVE < 4 AND REZERVACIJA_ID='+
      //               'WHERE VRSTA_STORITVE <= 4 AND REZERVACIJA_ID='+   // ob renosu TT iz rez. ne upošteva otroških TT
                     IntToStr(RezervacijaId)+' AND DOLOCILO_ID='+IntToStr(DolociloId));
    sql2.Open;
  end;

  Dajatev1_id.text:='';Dajatev2_id.text:='';
  While not sql2.EOF do begin
    if sql2.fieldbyname('VRSTA_STORITVE').asinteger=3 then begin
      if sql2.fieldbyname('VALUTA_ID').asInteger<>0 then begin
        TekocaValuta  := sql2.fieldbyname('VALUTA_ID').asInteger;
        if ValutaDajatveSIT_prm then
          TekocaValutaTT := VodilnaValuta_prm
        else
          TekocaValutaTT := TekocaValuta;
        Valuta_id.text:=inttostr(TekocaValuta);
      end;

      SifBivanja := sql2.fieldbyname('STORITEV_ID').asInteger;
      storitev_id.text:=sql2.fieldbyname('STORITEV_ID').asstring;
      Storitev.text:=NazivStoritve_Oblika(3,sql2.fieldbyname('STORITEV_ID').asInteger,OblikaPaketa,OdbitekNaDan);

      AgPopust := sql2.fieldbyname('AG_POPUST_ODS').asFloat;
      if AgPopust <> 0 then
        dmPrijave.tblPrijaveFIKSNA_CENA.AsString := 'D'
      else if sql2.fieldbyname('FIKSNA_CENA').AsString <> '' then
        dmPrijave.tblPrijaveFIKSNA_CENA.AsString := sql2.fieldbyname('FIKSNA_CENA').AsString
      else
        dmPrijave.tblPrijaveFIKSNA_CENA.AsString := 'N';


      if sql2.fieldbyname('POGODBA_ID').asInteger<>0 then begin
        SifraPogodbe := sql2.fieldbyname('POGODBA_ID').asInteger;
        Postavi_cbPogodbaID;
        PogodbaRezervacije:=True;
      end;

      if (sql2.fieldbyname('CENIK_AI').AsInteger <> 0) AND EksaktnaCenaIzRez_prm AND NiZZZS_cenik then begin
        Obrat_id_stor := sql2.fieldbyname('OBRAT_ID').AsInteger;
        OsnCena := CenaStoritveNaDan(SifraPogodbe,Obrat_id_stor,
                                     3,sql2.fieldbyname('STORITEV_ID').asInteger,TekocaValuta,DatumCenika,Storitev_ai);

        if Storitev_ai=0 then
          MessageDlg(PrevedenTekst('PODANO BIVANJE V REZERVACIJI NE OBSTAJA V CENIKU!'),mtError,[mbOk],0);

        if (OsnCena <> sql2.fieldbyname('CENA').AsFloat) AND (OsnCena <> 0) then
          AgPopust := 100 - (sql2.fieldbyname('CENA').AsFloat * 100 / OsnCena);

      end
      else if sql2.fieldbyname('CENIK_AI').AsInteger <> 0 then begin
        Obrat_id_stor := sql2.fieldbyname('OBRAT_ID').AsInteger;
        OsnCena := CenaStoritveNaDan(SifraPogodbe,Obrat_id_stor,
                                     3,sql2.fieldbyname('STORITEV_ID').asInteger,TekocaValuta,DatumCenika,Storitev_ai);
        {Storitev_ai := sql2.fieldbyname('CENIK_AI').AsInteger;
        OsnCena := CenaStoritve(Storitev_ai,TekocaValuta);}
      end
      else begin
        OsnCena := CenaStoritveNaDan(SifraPogodbe,Globals.TekociObrat,
                                     3,sql2.fieldbyname('STORITEV_ID').asInteger,TekocaValuta,DatumCenika,Storitev_ai);
      end;

      if AgPopust<>0 then
        OsnCena := OsnCena * (100-AgPopust) / 100;
      CenaStoritve_B.text:=FormatFloat('##,###,##0.00',OsnCena);
      ZnizanaCena_B.text:=FormatFloat('##,###,##0.00',CenaBivSPopustom(OsnCena));
      if SkrijPogodbeneCene(SifraPogodbe) then begin
        CenaStoritve_B.Visible := false;
        ov1.Visible := false;
        ZnizanaCena_B.Visible := false;
        ov4.Visible := false;
      end
      else begin
        CenaStoritve_B.Visible := true;
        ov1.Visible := true;
        PostaviVidnostZnizaneCene;
      end;

      OsnovaBivanja:=OsnovnaCenaBivanja(Storitev_ai,TekocaValuta);
      DolocisteviloPaketov(false);

//      if Obroki = '' then
        DolociPostrezbo;  { iz doloèila rezervacije je prazno }

      if DnevneCene_prm and (sql2.fieldbyname('OBROKI').asstring<>'') then begin
        cbObroki.ItemIndex := dmPremestitve.IndeksOdObrokov(sql2.fieldbyname('OBROKI').asstring);
        ObrokiSave := cbObroki.ItemIndex;
        ObrokiIzRez := ObrokiSave;
      end;

      Biv_OK := true;
    end
    else if (dajatev1_id.text='') AND (Recepcija_prm<>'PALACE') then begin
      if sql2.fieldbyname('VALUTA_ID').asInteger<>0 then begin
        TekocaValutaTT  := sql2.fieldbyname('VALUTA_ID').asInteger;
        ov2.caption:=OznakaValute(TekocaValutaTT);
        ov3.caption:=ov2.caption;
      end;
      dajatev1_id.text:=sql2.fieldbyname('STORITEV_ID').asstring;
      Dajatev1.text:=NazivStoritve(4,sql2.fieldbyname('STORITEV_ID').asInteger);
      Daj1Cena:=CenaStoritveNaDan(IND_CENIK{SifraPogodbe},Globals.TekociObrat,
                                  4,sql2.fieldbyname('STORITEV_ID').asInteger,TekocaValutaTT,DatumCenika,Dajatev1_ai);
      CenaDajatve1.text:=FormatFloat('##,###,##0.00',Daj1Cena);
      TT1_OK := true;
    end
    else if ZahtevaDajatve2_prm then begin
      dajatev2_id.text:=sql2.fieldbyname('STORITEV_ID').asstring;
      Dajatev2.text:=NazivStoritve(4,sql2.fieldbyname('STORITEV_ID').asInteger);
      Daj2Cena:=CenaStoritveNaDan(IND_CENIK{SifraPogodbe},Globals.TekociObrat,
                                  4,sql2.fieldbyname('STORITEV_ID').asInteger,TekocaValutaTT,DatumCenika,Dajatev2_ai);
      CenaDajatve2.text:=FormatFloat('##,###,##0.00',Daj2Cena);
      TT2_OK := true;
    end;

    sql2.next;
  end;
  sql2.free;

  if dlgPrijave.FNovaPrijava AND (RezervacijaSobe>-999999) then begin
    Kontrola_DodLezezisce_PostaviPopust(RezervacijaTipa,RezervacijaSobe);
    PostaviStoritevNaSobo_ZaSostanovalca(RezervacijaSobe);
  end;


  if Biv_OK then
    PostaviDajatve(false,SifBivanja,Storitev_ai);

  if (izbranasoba = -9999) OR (SobaTmp = -9999) then   { preko ohranitve }
    cbObroki.ItemIndex:=OPostrezba;

  if TerminiObrokov_prm and dlgPrijave.FNovaPrijava then
    PreveriInPodajTerminiObrokov;


 (* if Biv_OK AND ZahtevaDajatve_prm AND (not TT1_OK) then begin
    dajatev1_id.text:=IntToStr(1);
    Dajatev1.text:=NazivStoritve(4,1);
    Daj1Cena:=CenaStoritveNaDan(IND_CENIK{SifraPogodbe},Globals.TekociObrat,
                                4,1,TekocaValutaTT,DatumCenika,Dajatev1_ai);
    CenaDajatve1.text:=FormatFloat('##,###,##0.00',Daj1Cena);
    TT1_OK := true;
  end;

  if Biv_OK AND TT1_OK AND ZahtevaDajatve2_prm AND (not TT2_OK) then begin
    dajatev2_id.text:=IntToStr(2);
    Dajatev2.text:=NazivStoritve(4,2);
    Daj2Cena:=CenaStoritveNaDan(IND_CENIK{SifraPogodbe},Globals.TekociObrat,
                                4,2,TekocaValutaTT,DatumCenika,Dajatev2_ai);
    CenaDajatve2.text:=FormatFloat('##,###,##0.00',Daj2Cena);
    TT2_OK := true;
  end; *)


  LoadOpombe;
end;

procedure TdlgPrijave.REZERVACIJA_IDKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var rezervacija,dolocilo:integer;
    status:string;
begin
  case key of
    VK_F2 : begin
              Key:=0;
              if ListaVsehDolocil(Globals.TekociObrat,rezervacija,dolocilo,status) then begin
                if status='S' then begin
                  MessageDlg(PrevedenTekst('Rezervacija je STORNIRANA!'),mtError,[mbOk],0);
                  Rezervacija_id.SetFocus;
                  Rezervacija_id.SelectAll;
                end else begin
                  dmPrijave.tblPrijaveRezervacija_id.asinteger:=rezervacija;
                  dmPrijave.tblPrijavePostavka_id.asinteger:=dolocilo;
                end;
              end;
            end;
  end;
end;

procedure TdlgPrijave.REZERVACIJA_IDExit(Sender: TObject);
var dolociloId,stevdolocil,RezervacijaId:integer;
    Tekst,status:string;
begin
  if (ActiveControl=podatki1) OR (ActiveControl=Edit1) OR (ActiveControl=Edit2) then Exit;

  if dmPrijave.tblPrijave['REZERVACIJA_ID'] = Null then
    dmPrijave.tblPrijave['REZERVACIJA_ID'] := 0;
  RezervacijaId:=dmPrijave.tblPrijaveRezervacija_id.asinteger;
  if (not FTestiraj)or(RezervacijaId=0) then begin
    if FNovaPrijava then begin
      RezervacijaSobe:=0;
      sifrapogodbe:=PostaviPrivzetiCenik(Globals.TekociObrat,IND_CENIK);
      Postavi_cbPogodbaID;
      PogodbaRezervacije:=False;
      PostaviStoritevNaSobo_ZaSostanovalca(izbranasoba);
    end;
    Exit;
  end;

  if (RezervacijaId>0)and(dmPrijave.tblPrijavePostavka_id.asinteger=0) then begin
    stevdolocil:=SteviloDolocilRezervacije(RezervacijaId,Globals.TekociObrat);
    if stevdolocil>0 then begin
      if stevdolocil>1 then begin
        if ListaDolocilRezervacije(Globals.TekociObrat,RezervacijaId,dolociloId,status) then begin
          if status='S' then begin
            MessageDlg(PrevedenTekst('Rezervacija je STORNIRANA!'),mtError,[mbOk],0);
            Rezervacija_id.SetFocus;
            Rezervacija_id.SelectAll;
          end else begin
            dmPrijave.tblPrijavePostavka_id.asinteger:=dolociloId;
            PrepisRezervacije(RezervacijaId,DolociloId);
            if CheckDS_rez then
              PodajPrenosRezerviraneStorGostu;
          end;
        end else begin
          rezervacija_id.SetFocus;
          rezervacija_id.selectall;
        end;
      end else begin
        DolociloId:=NajvecjeDolociloRezervacije(RezervacijaId,Globals.TekociObrat);
        dmPrijave.tblPrijavePostavka_id.asinteger:=DolociloId;
        PrepisRezervacije(RezervacijaId,DolociloId);
        if CheckDS_rez then
          PodajPrenosRezerviraneStorGostu;
      end;
    end else begin
      if Prevedi_prm then
        Tekst := 'Rezervacije ne postoji!'
      else
        Tekst := 'Vnešena številka rezervacije ne obstaja!';

      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
      Rezervacija_id.SetFocus;
      Rezervacija_id.SelectAll;
    end;
  end else begin
    PrepisRezervacije(dmPrijave.tblPrijaveRezervacija_id.asinteger,dmPrijave.tblPrijavePostavka_id.asinteger);
    if CheckDS_rez then
      PodajPrenosRezerviraneStorGostu;
  end;

end;

procedure TdlgPrijave.REZERVACIJA_IDChange(Sender: TObject);
begin
  If (Dmprijave.tblPrijave.state in [dsEdit, dsInsert]) then
     Dmprijave.tblPrijavePostavka_id.AsInteger:=0;
end;

procedure TdlgPrijave.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
{ contol + enter ne dela !!}
end;

procedure TdlgPrijave.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin                        { if it's an enter key }
    Key := #0;                                   { eat enter key }
    Perform(WM_NEXTDLGCTL, 0, 0);                { move to next control }
  end;

end;

procedure TdlgPrijave.STORITEV_IDChange(Sender: TObject);
begin
  storitev.text:='';
  Storitev_ai:=0;
  cenastoritve_b.text:='0,00';
  ZnizanaCena_B.text:='0,00';
end;

procedure TdlgPrijave.DAJATEV1_IDChange(Sender: TObject);
begin
  dajatev1.text:='';
  cenadajatve1.text:='0,00';
end;

procedure TdlgPrijave.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
var
  Tekst : string;
begin
  if (ModalResult=mrCancel) AND (dmPrijave.tblPrijave.State <> dsBrowse) then begin
    if IdiVen then
      CanClose := true
    else begin
      if Prevedi_prm then
        Tekst := 'POTVRDI PREKID UPISA GOSTA?'
      else
        Tekst := 'POTRDI PREKINITEV VPISA GOSTA?';

      CanClose := MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrYes;
    end;

    if CanClose then
      dmPrijave.tblPrijave.Cancel;
  end

  else if {FNovaPrijava AND} Stop then
    CanClose := false

  else begin
    if (IzbranaSoba=-9999) OR (dmPrijave.tblPrijave.State=dsInsert) {OR ((izbranaSoba<0) AND (IzbranaRez=0)) !!!???} then begin
      CanClose := True;
      if ModalResult=mrOk then
        CanClose := False
      else
        if dmPrijave.tblPrijave.State <> dsBrowse then
          dmPrijave.tblPrijave.Cancel;
    end
    else begin

///
      CanClose := True;
      if ModalResult=mrOk then
        begin
          if dmPrijave.tblPrijave.State <> dsBrowse then
            try
              dmPrijave.tblPrijave.Post;
            except  { prestrezemo morebitno napako }
              CanClose := False;
              raise;
            end;
        end
      else
        if dmPrijave.tblPrijave.State <> dsBrowse then
          dmPrijave.tblPrijave.Cancel;
////


    end;
  end;

  if CanClose then
    KasnejsiPrihod:=false;
end;

procedure TdlgPrijave.PrikaziStDni;
begin
  edDni.Text := IntToStr(Trunc(dmPrijave.TblPrijaveDAT_ODH.value)-Trunc(dmPrijave.TblPrijaveDAT_PRI.value));
//  StDni.Caption := 'Št. dni: '+IntToStr(Trunc(dmPrijave.TblPrijaveDAT_ODH.value)-Trunc(dmPrijave.TblPrijaveDAT_PRI.value));
end;

procedure TdlgPrijave.DAT_PRIChange(Sender: TObject);
begin
  {CAS_PRI.text:=timeToStr(dmPrijave.tblPrijaveDAT_PRI.Value);}
end;

procedure TdlgPrijave.DAT_PRIEnter(Sender: TObject);
begin
  if dmPrijave.tblPrijave['DAT_PRI'] <> null then begin
    CAS_PRI.text:=timeToStr(dmPrijave.tblPrijaveDAT_PRI.Value);
    dmPrijave.tblPrijaveDAT_PRI.Value := Int(dmPrijave.tblPrijaveDAT_PRI.Value);
  end
  else
    CAS_PRI.text:=timeToStr(Now);
end;

procedure TdlgPrijave.DAT_PRIExit(Sender: TObject);
var
  Tekst : string;
  OK : boolean;
begin
  if not FTestiraj then Exit;
  DatumObracuna:=Trunc(DatumZadnjegaObracuna(Globals.TekociObrat));

  PrikaziStDni;

  if FNovaPrijava then begin
    if (dmPrijave.TblPrijaveDat_Pri.value<DatumObracuna) AND (dmPrijave.TblPrijaveDat_Pri.AsString<>'') AND
                                                             (dmPrijave.TblPrijaveDat_Pri.AsString<>'30.12.1899') then begin
      if Prevedi_prm then
        Tekst := 'POTVRDI KASNIJI DOLAZAK GOSTA!'
      else
        Tekst := 'POTRDI KASNEJŠI PRIHOD GOSTA!';

      if KasnejsiPrihod AND (MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrYes) then begin

        OK := true;
        if (DatumObracuna-dmPrijave.TblPrijaveDat_Pri.value) > 1 then begin
          if Prevedi_prm then
            Tekst := PrevedenTekst('Upisan je dolazak gosta za ')+IntToStr(Trunc(DatumObracuna)-Trunc(dmPrijave.TblPrijaveDat_Pri.value))+PrevedenTekst(' dana natrag.  Promjena datuma? ')
          else
            Tekst := PrevedenTekst('Podan je prihod gosta za ')+IntToStr(Trunc(DatumObracuna)-Trunc(dmPrijave.TblPrijaveDat_Pri.value))+PrevedenTekst(' dni nazaj.  Spremeni datum? ');
          OK := MessageDlg(Tekst,mtConfirmation,[mbYes,mbNo],0)=mrNo;
        end;

        if OK then begin
          dmPrijave.tblPrijaveDAT_PRI.Value := dmPrijave.tblPrijaveDAT_PRI.Value + StrToTime('23:59:59'{CAS_PRI.text});
          TekociPrihod:=dmPrijave.tblPrijaveDAT_PRI.value;
          DatumCenika :=dmPrijave.tblPrijaveDAT_PRI.value;
        end
        else begin
          DAT_PRI.SetFocus;
          DAT_PRI.SelectAll;
        end;
      end
      else begin
        if Prevedi_prm then
          Tekst := 'Birani datum ne odgovara!'
        else
          Tekst := 'Vnešen datum ni ustrezen!';
        MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
        DAT_PRI.SetFocus;
        DAT_PRI.SelectAll;
      end;
    end
    else if (dmPrijave.TblPrijaveDat_Pri.value>DatumObracuna) OR (dmPrijave.TblPrijaveDat_Pri.AsString='') OR
                                                                 (dmPrijave.TblPrijaveDat_Pri.AsString='30.12.1899') then begin
      if Prevedi_prm then
        Tekst := 'Birani datum ne odgovara!'
      else
        Tekst := 'Vnešen datum ni ustrezen!';
      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
      DAT_PRI.SetFocus;
      DAT_PRI.SelectAll;
    end
    else begin

      OK := true;
      if KasnejsiPrihod then begin
        if Prevedi_prm then
          Tekst := 'Datum dolazka nije promjenjen. Promjena datuma? '
        else
          Tekst := 'Datum prihoda kljub kasnejšemu prihodu ni spremenjen.  Spremeni datum? ';
        OK := MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrNo;
      end;

      if OK then begin
        dmPrijave.tblPrijaveDAT_PRI.Value := dmPrijave.tblPrijaveDAT_PRI.Value + StrToTime(CAS_PRI.text);
        TekociPrihod:=dmPrijave.tblPrijaveDAT_PRI.value;
        DatumCenika :=dmPrijave.tblPrijaveDAT_PRI.value;
      end
      else begin
        DAT_PRI.SetFocus;
        DAT_PRI.SelectAll;
      end;
    end;
  end

  else begin
    if dmPrijave.TblPrijaveDat_Pri.value<DatumObracuna then begin
      if Prevedi_prm then
        Tekst := PrevedenTekst('Potvrdi promenu od  ')+FormatDateTime('dd.mm.yyyy',Int(dmPrijave.TblPrijaveDat_Pri.value))+PrevedenTekst('  UNAPRED!')
      else
        Tekst := PrevedenTekst('Potrdi spremembo od  ')+FormatDateTime('dd.mm.yyyy',Int(dmPrijave.TblPrijaveDat_Pri.value))+PrevedenTekst('  NAPREJ!');

      if KasnejsiPrihod AND (Int(dmPrijave.TblPrijaveDat_Pri.value)>=Int(PrviPrihod)) AND
        (MessageDlg(Tekst,mtConfirmation,[mbYes,mbNo],0)=mrYes) then begin
        {dmPrijave.tblPrijaveDAT_PRI.Value := dmPrijave.tblPrijaveDAT_PRI.Value + StrToTime(CAS_PRI.text);}
        TekociPrihod:=dmPrijave.tblPrijaveDAT_PRI.value;
        DatumCenika :=dmPrijave.tblPrijaveDAT_PRI.value;
      end
      else begin
        if Prevedi_prm then
          Tekst := 'Birani datum ne odgovara!'
        else
          Tekst := 'Vnešen datum ni ustrezen!';
        MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
        DAT_PRI.SetFocus;
        DAT_PRI.SelectAll;
      end;
    end
    else begin
      OK := true;
      if KasnejsiPrihod AND (Recepcija_prm<>'DELFIN') then begin
        if Prevedi_prm then
          Tekst := 'Datum nije promjenjen. Promjena datuma? '
        else
          Tekst := 'Datum ni spremenjen.  Spremeni datum? ';
        OK := MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrNo;
      end;

      if OK then begin
        TekociPrihod:=dmPrijave.tblPrijaveDAT_PRI.value;
        DatumCenika :=dmPrijave.tblPrijaveDAT_PRI.value;
      end
      else begin
        DAT_PRI.SetFocus;
        DAT_PRI.SelectAll;
      end;
    end;
  end;
end;

procedure TdlgPrijave.KeyDown(var Key: Word; Shift: TShiftState);
begin
   if (ssCtrl in Shift) and (Key=VK_RETURN) then
     begin
       Key := 0;
     end
   else
     inherited;
end;

procedure TdlgPrijave.SpeedButton1Click(Sender: TObject);
var Skupina_id,Prostorid, RezId,DolId : LongInt;
    Datpri,Datodh : TDateTime;
    st_gosta : double;
    drz_id,JS: integer;
    Naziv,Priimek,Ime, naslov, kraj, opomba, rojen, spo,Dokum, Lega,TipDok,IdDok,tel,mail : string;
    tip,status,nadstropje:integer;
    DatRoj:TDateTime;
begin
  if IzbiraPredPripravePrekoGosta(Globals.TekociObrat,0,0,0, FKart_ai,st_gosta,Naziv,Skupina_id,Prostorid,Datpri,Datodh,RezId,DolId) then begin
    IzbranKart_ai := FKart_ai;
    if st_gosta = 0 then begin
      dmPrijave.tblPrijaveGOST_ID.Value:=st_gosta;
      podatki1.text:=Naziv;
      dmGosti.RazbijPiimekImeGosta(Naziv, Priimek,Ime);
      Edit1.text:=Priimek;
      Edit2.text:=Ime;

      if dmGosti.PrikaziGosta(Naziv,Priimek,Ime,st_gosta,drz_id,JS,naslov,kraj,rojen,opomba,spo,Dokum,TipDok,IdDok,DatRoj) then begin
        dmPrijave.tblPrijaveGost_id.Value:=st_gosta;
        Podatki1.text:=dmGosti.PocistiTekst(Naziv);
        Edit1.Text:=dmGosti.PocistiTekst(Priimek);
        Edit2.Text:=dmGosti.PocistiTekst(Ime);
        if Recepcija_prm='HIT' then begin
          Podatki2.text:=Naslov + ' - ' +Kraj;
          Podatki3.text:=Dokum;
          Podatki4.text:=Rojen;
        end
        else begin
          Podatki2.text:=Naslov;
          Podatki3.text:=Kraj;
          Podatki4.text:=Rojen;
        end;
        Podatki5.text:=Opomba;

        Podatki6.ItemIndex := IndexOfSpol(spo);
        Podatki7.text:=FormatDateTime('dd.mm.yyyy',Int(DatRoj));
//        DatRojen := DatRoj;
        Edit3.text:=dmGosti.StarostOsebe(DatRoj);
        Podatki8.text:=IntToStr(drz_id);
        Podatki9.text:=Naziv_Drzave(drz_id);
        if Podatki9.text='' then
          Podatki8.text := Podatki9.text;
        Podatki10.ItemIndex := IndexOfObjectText(TipDok);
        Podatki11.text:=IdDok;
        PodatkiEnabled(false);

        DrzavaId:=drz_id;
        JezikSKId:=JS;
        TekociSpol:=spo;
        TipDokumenta := TipDok;
        IdDokumenta := IdDok;
        NasUlica := naslov;
        NasKraj := kraj;
        Gsm := '';
        email := '';
//      Gsm := tel;
//      email := mail;

        PrikazCRM(dmPrijave.tblPrijaveGost_id.Value);
        if AliJeGostPrijavljen then begin
          gost:='---'; exit;
        end
        else begin
          gost:=Podatki1.text;
          REZERVACIJA_ID.SetFocus;
        end;
      end
      else if (not HitraPrijava_prm) then begin
        pomocInsertaGosta;
        if gost='---' then exit;
        if AliJeGostPrijavljen then begin
          gost:='---'; exit;
        end
        else begin
          gost:=Podatki1.text;
          REZERVACIJA_ID.SetFocus;
        end;
      end
      else if Priimek__Ime_prm AND ((Priimek='') OR (Ime='')) then begin
        gost := '---';
        Edit2.SetFocus;
        Edit2.SelectAll;
      end
      else begin
        PodatkiEnabled(true);

        {DlgSpoli.Top := dlgPrijave.Top + Panel1.Height + podatki1.Top + podatki1.Height + 30;
        DlgSpoli.Left := dlgPrijave.Left + Panel4.Width;
        DlgSpoli.Oblika := 0;
        if DlgSpoli.showmodal=mrOK then begin
          gost:=Podatki1.text;
          Podatki4.text:=DateToStr(DatRojen) + ' ' + KrajRojen;
          activecontrol:=REZERVACIJA_ID;
          OpozoriRojstniDan(0, DatRojen);
        end
        else begin
          gost := '---';
          if Priimek__Ime_prm then begin
            ActiveControl := Edit1;
            Edit1.SelectAll;
          end
          else begin
            ActiveControl:=Podatki1;
            Podatki1.SelectAll;
          end;
          Exit;
        end;}
      end;
      {repeat until DlgSpoli.showmodal=mrOK;}

    end else begin
      dmPrijave.tblPrijaveGOST_ID.Value:=st_gosta;
      //if PodatkiGosta(st_gosta,Naziv,Priimek,Ime,naslov,kraj,rojen,opomba,drz_id,spo,Dokum) then begin
      if PodatkiGosta2(st_gosta,Naziv,Priimek,Ime,naslov,kraj,rojen,opomba,drz_id,JS,spo,Dokum,TipDok,IdDok,tel,mail,DatRoj) then begin
        IzbranGost_id  := st_gosta;
        Podatki1.text:=dmGosti.PocistiTekst(Naziv);
        Edit1.text:=dmGosti.PocistiTekst(Priimek);
        Edit2.text:=dmGosti.PocistiTekst(Ime);
        if Recepcija_prm='HIT' then begin
          Podatki2.text:=Naslov + ' - ' +Kraj;
          Podatki3.text:=Dokum;
          Podatki4.text:=Rojen;
        end
        else begin
          Podatki2.text:=Naslov;
          Podatki3.text:=Kraj;
          Podatki4.text:=Rojen;
        end;
        Podatki5.text:=Opomba;

        Podatki6.ItemIndex := IndexOfSpol(spo);
        Podatki7.text:=FormatDateTime('dd.mm.yyyy',Int(DatRoj));
//        DatRojen := DatRoj;
        Edit3.text:=dmGosti.StarostOsebe(DatRoj);
        Podatki8.text:=IntToStr(drz_id);
        Podatki9.text:=Naziv_Drzave(drz_id);
        if Podatki9.text='' then
          Podatki8.text := Podatki9.text;
        Podatki10.ItemIndex := IndexOfObjectText(TipDok);
        Podatki11.text:=IdDok;
        PodatkiEnabled(false);

        DrzavaId:=drz_id;
        JezikSKId:=JS;
        TekociSpol:=spo;
        TipDokumenta := TipDok;
        IdDokumenta := IdDok;
        NasUlica := naslov;
        NasKraj := kraj;
        Gsm := tel;
        email := mail;
        PrikazCRM(dmPrijave.tblPrijaveGost_id.Value);
        if AliJeGostPrijavljen then begin
          gost:='---';  Exit;
        end
        else begin
          gost:=Podatki1.text;
          REZERVACIJA_ID.SetFocus;
        end;
      end else begin
        Podatki1.text:='';
        Podatki2.text:='';
        Podatki3.text:='';
        Podatki4.text:='';
        Podatki5.text:='';

        DrzavaId:=0;
        JezikSKId:=0;
        TekociSpol:='';
        DatRojen:=0;
        TipDokumenta:='';
        IdDokumenta:='';
        NasUlica := '';
        NasKraj := '';
        Gsm := '';
        email := '';

        Podatki6.ItemIndex := -1;
        Podatki7.text:='';
        Edit3.text:='';
        Podatki8.text:='';
        Podatki9.text:='';
        Podatki10.ItemIndex := -1;
        Podatki11.text:='';
        PodatkiEnabled(false);
        PrikazCRM(0);
        Edit1.text:='';
        Edit2.text:='';
      end;
    end;

    dmPrijave.tblPrijaveSKUPINA_ID.Asinteger:=Skupina_id;
    if SobaObstaja(Globals.TekociObrat,0,Prostorid,tip,status,nadstropje,Lega) then begin
      Tip_prostor_id.text:=inttostr(tip);
      Tipprostora.text:=NazivTipaSobe(tip);
    end;
    PROSTOR_ID.text:=inttostr(Prostorid);
    izbranasoba := Prostorid;
    {dmPrijave.tblPrijaveDAT_PRI.AsDateTime:=Datpri;}
    dmPrijave.tblPrijaveDAT_ODH.AsDateTime:=Datodh;
    TekociPrihod := dmPrijave.tblPrijaveDAT_PRI.value;
    TekociOdhod  := dmPrijave.tblPrijaveDAT_ODH.value;
    dmPrijave.tblPrijaveRezervacija_id.asinteger := RezId;
    dmPrijave.tblPrijavePOSTAVKA_ID.asinteger := DolId;
  end
  else
    FKart_ai := 0;
end;

procedure TdlgPrijave.FormCreate(Sender: TObject);
begin
//  inherited;

  if not JezikovnaSkupina_prm then begin
    Label29.Visible := false;
    JEZIKOVNA_SKUPINA.Visible := false;
    JEZIKOVNASKUPINA.Visible := false;
  end;

  if not TipPrograma_prm then begin
    Label31.Visible := false;
    TIP_PROGRAM_ID.Visible := false;
    tip_program.Visible := false;
  end;


  if PrijavaDodatno_prm then begin
//    Panel8.Visible := false;
    grdDodatne.Visible := false;
    grdDodatne.ColWidths[0] := 10;
    grdDodatne.ColWidths[1] := 60;
    grdDodatne.ColWidths[2] := 224;
    grdDodatne.ColWidths[3] := 60;
    grdDodatne.ColWidths[4] := 100;
    grdDodatne.ColWidths[5] := 100;
    grdDodatne.ColWidths[6] := 45;
    grdDodatne.ColWidths[7] := 80;
    grdDodatne.ColWidths[8] := 100;

    grdDodatne.Cells[1,0] := 'Šifra';
    grdDodatne.Cells[2,0] := 'Storitev';
    grdDodatne.Cells[3,0] := 'Kolièina';
    grdDodatne.Cells[4,0] := 'Cena';
    grdDodatne.Cells[5,0] := 'Znesek';
    grdDodatne.Cells[6,0] := 'Valuta';
    grdDodatne.Cells[7,0] := 'Oblika';
    grdDodatne.Cells[8,0] := 'Naèin obraèuna';
  end
  else begin
    Panel8.Visible := false;
    grdDodatne.Visible := false;
  end;

  Label38.Visible := false;
  edProdajnik.Visible := false;
  edNazivProdajnik.Visible := false;

  if Prij_Dokument_prm then begin
    Panel7.Height := 405;
    Label36.Visible := true;
    DBLookupComboBox1.Visible := true;
    Label37.Visible := true;
    DBEdit2.Visible := true;
  end
  else if ObvezenProdajnik_prm then begin
    Panel7.Height := 405;
    Label36.Visible := false;
    DBLookupComboBox1.Visible := false;
    Label37.Visible := false;
    DBEdit2.Visible := false;

    Label38.Visible := true;
    edProdajnik.Visible := true;
    edNazivProdajnik.Visible := true;
    Label38.Top := Label36.Top;
    edProdajnik.Top := DBLookupComboBox1.Top;
    edNazivProdajnik.Top := DBLookupComboBox1.Top;
  end
  else begin
    Panel7.Height := 375;
    Label36.Visible := false;
    DBLookupComboBox1.Visible := false;
    Label37.Visible := false;
    DBEdit2.Visible := false;
  end;

  if PrikazInspektor_prm then begin
    Panel7.Height := Panel7.Height + 30;

    Label38.Visible := true;
    edProdajnik.Visible := true;
    edNazivProdajnik.Visible := true;

    Label38.Caption := 'Gostitelj';
  end;

  pnlKK.Visible := Rez_KredKard_prm;

//  dlgPrijave.Height := 870;

  dlgPrijave.Height := Panel1.Height + pnlButtons.Height + StatusBar.Height +
                       Panel2.Height + Panel5.Height + Panel7.Height;

  if TipProdKanal_prm then
    dlgPrijave.Height := dlgPrijave.Height + Panel6.Height;

  if PrijavaDodatno_prm then
    dlgPrijave.Height := dlgPrijave.Height + Panel8.Height;

  if pnlKK.Visible then
    dlgPrijave.Height := dlgPrijave.Height + pnlKK.Height;

  dlgPrijave.Height := dlgPrijave.Height + 45;//39;

  FormHeight := dlgPrijave.Height;



  if DefaultZaseda_prm = '' then begin
    Label20.Visible := false;
    ALI_ZASEDA_LEZ.Visible := false;
  end;

  if not ZahtevaDajatve2_prm then begin
    Label27.Visible := false;
    DAJATEV2_ID.Visible := false;
    DAJATEV2.Visible := false;
    CenaDajatve2.Visible := false;
    ov3.Visible := false;
  end;

  if Recepcija_prm='ZDR_DOM' then
    cbObroki.Items.Add('BOD');

  if PrikazCenikov_prm OR (Recepcija_prm='PALACE') OR (Recepcija_prm='OLIMJE') then begin
    Label34.Visible := true;
    Label34.Enabled := true;
    cbPogodbaID.Visible := true;
    cbPogodbaID.Enabled := true;
    VALUTA.Width := 165;
  end
  else begin
    Label34.Visible := false;
    Label34.Enabled := false;
    cbPogodbaID.Visible := false;
    cbPogodbaID.Enabled := false;
    VALUTA.Width := 363;
  end;

  if (Recepcija_prm='HIT') OR (Recepcija_prm='LARIX') then
    Label24.Caption := 'Soba :'
  else if (Recepcija_prm='BLED_GHT') then
    Label24.Caption := 'Soba / prostor :';
  {else
    Label24.Caption := PrevedenTekst('Prostor :');}

  if (Recepcija_prm='HIT') then
    Label5.Caption := 'Dokument :';

  if Priimek__Ime_prm then begin
    Edit1.Enabled := true;
    Edit1.Visible := true;
    Edit2.Enabled := true;
    Edit2.Visible := true;
    podatki1.Enabled := false;
    podatki1.Visible := false;
  end
  else begin
    Edit1.Enabled := false;
    Edit1.Visible := false;
    Edit2.Enabled := false;
    Edit2.Visible := false;
    podatki1.Enabled := true;
    podatki1.Visible := true;
  end;

  if Prevedi_prm then begin
    TIP_OBROK_P.Items.Strings[0] := 'Noèenje'+#9+'N';
    TIP_OBROK_P.Items.Strings[1] := 'Doruèak'+#9+'Z';
    TIP_OBROK_P.Items.Strings[2] := 'Ruèak'+#9+'K';
    TIP_OBROK_P.Items.Strings[3] := 'Veèera'+#9+'V';

    TIP_OBROK_O.Items.Strings[0] := 'Noèenje'+#9+'N';
    TIP_OBROK_O.Items.Strings[1] := 'Doruèak'+#9+'Z';
    TIP_OBROK_O.Items.Strings[2] := 'Ruèak'+#9+'K';
    TIP_OBROK_O.Items.Strings[3] := 'Veèera'+#9+'V';

    cmbFiksnaCena.Items.Strings[0] := 'Promjena cijene'+#9+'N';
    cmbFiksnaCena.Items.Strings[1] := 'Fiksna cijena'+#9+'D';

    cbObroki.Items.Strings[2] := 'HB - R';

  end;

  Label47.Visible := TerminiObrokov_prm;
  wwDBComboBox1.Visible := TerminiObrokov_prm;
  wwDBComboBox2.Visible := TerminiObrokov_prm;
  wwDBComboBox3.Visible := TerminiObrokov_prm;


  btn_ScanLista.Visible := ScanDokument_prm OR MobilScanDokument_prm;
  btnAvtoScan.Visible := btn_ScanLista.Visible AND MobilScanDokument_prm;
  AvtoScan := AvtoScan_prm;
  if AvtoScan then begin
    btnAvtoScan.Font.Color := clGreen;
    btnAvtoScan.Font.Style := [fsBold];
  end
  else begin
    btnAvtoScan.Font.Color := clWindowText;
    btnAvtoScan.Font.Style := [];
  end;


  if PisiMetra_prm OR PisiVCVision_prm OR PisiSALTO_prm OR PisiRFID_prm OR PisiInhova_prm OR PisiDataPan_prm OR PisiProTrade_prm OR PisiOrbitaLock_prm OR
     PisiOnity_prm OR PisiGantner_prm OR PisiKonica_prm then
    SpeedButton1.Visible := true
  else
    SpeedButton1.Visible := false;

  if PrintObrazec_prm then
    Button1.Caption := 'Prijavnica';

  ov1.Caption := SIT_str;
  ov2.Caption := SIT_str;
  ov3.Caption := SIT_str;
  ov4.Caption := SIT_str;

//  btnOpomba.Visible := g_ModulOpombe;
  if g_ModulOpombe and g_Opombe_Rezervacije then
  begin
    Splitter1.Visible := true;
    pnlOpombePrijava.Width := 350;
    pnlOpombePrijava.Visible := True;
    dlgPrijave.Width := 1350;
//    LoadOpombe;
  end else
  begin
    Splitter1.Visible := false;
    pnlOpombePrijava.Visible := False;
    dlgPrijave.Width := 1020;
  end;


  Label32.Visible := not g_ModulOpombe;
  DBEdit1.Visible := not g_ModulOpombe;

  lblReg.Visible := PrijavaRegOznaka_prm;
  edReg.Visible := PrijavaRegOznaka_prm;


  if eTurizem_prm then begin
    Podatki10.Items.Clear;
    Podatki10.Items.Add('Osebna izkaznica'+#9+'I');
    Podatki10.Items.Add('Potni list'+#9+'P');
    Podatki10.Items.Add('Vozniško dovoljenje'+#9+'V');
    Podatki10.Items.Add('Otroci, državljani RS, brez dokumenta'+#9+'L');
    if Recepcija_prm <> 'KRKA_ZDR' then begin
      Podatki10.Items.Add('Obmejna prepustnica'+#9+'F');
      Podatki10.Items.Add('Potne listine po mednarodni pogodbi'+#9+'H');
      Podatki10.Items.Add('Orožni list'+#9+'O');
      Podatki10.Items.Add('Upravne listine'+#9+'U');
    end;
  end;

  podatki2.Visible := not eTurizem_prm;
  podatki3.Visible := not eTurizem_prm;
  podatki4.Visible := not eTurizem_prm;

  pnlHitriGost.Visible := eTurizem_prm;
  pnlHitriGost.Left := 1;
  pnlHitriGost.Top := 28;
  Podatki6.Visible := eTurizem_prm;
  Podatki7.Visible := eTurizem_prm;
  Edit3.Visible := eTurizem_prm;
  Podatki8.Visible := eTurizem_prm;
  Podatki9.Visible := eTurizem_prm;
  Podatki10.Visible := eTurizem_prm;
  Podatki11.Visible := eTurizem_prm;
end;

procedure TdlgPrijave.POPUST_ODSExit(Sender: TObject);
var err:integer;
    procent,OsnCena:double;
begin
  Val(vvPiko(Popust_ODS.text),procent,err);
  if err=0 then begin
    Popust_ods.text:=FormatFloatPopust(procent);
    PopustOds:=procent;
  end else begin
    Popust_ods.text:='0.00';
    PopustOds:=0;
  end;

  OsnCena := CenaStoritve(Storitev_ai,TekocaValuta);
  if AgPopust<>0 then
    OsnCena := OsnCena * (100-AgPopust) / 100;
  ZnizanaCena_B.text:=FormatFloat('##,###,##0.00',CenaBivSPopustom(OsnCena));
  PostaviVidnostZnizaneCene;

  if PopustOds <> 0 then
    POPUST_ODS.Font.Color := clRed
  else
    POPUST_ODS.Font.Color := clWindowText;
end;

procedure TdlgPrijave.ZnizanaCena_BExit(Sender: TObject);
var
  err:integer;
  ZnizCena,OsnCena,CenaDajatev:double;
begin
  {Val(vvPiko(ZnizanaCena_B.text),ZnizCena,err);}
  try
    ZnizCena := StrFunc.Str2Float(ZnizanaCena_B.text);

    OsnCena := CenaCelegaBivanjaNaDan(Storitev_ai,TekocaValuta, 0,0);
             //CenaStoritve(Storitev_ai,TekocaValuta);

    if AgPopust<>0 then
      OsnCena := OsnCena * (100-AgPopust) / 100;
    CenaDajatev:=OsnovnaCenaDajatevIzBivanja(Storitev_ai,TekocaValuta);

    if (OsnCena-CenaDajatev)<>0 then
      PopustOds := (OsnCena-ZnizCena) * 100 / (OsnCena-CenaDajatev)
    else
      PopustOds := 0;

    Popust_ods.text:=FormatFloatPopust(PopustOds);
    POPUST_ODSExit(Sender);
    {ZnizanaCena_B.text:=FormatFloat('##,###,##0.00',ZnizCena);}
  except
    Popust_ods.text:='0.00';
    PopustOds:=0;
  end;
end;

function TdlgPrijave.FormatFloatPopust(Pop : Double) : string;
begin
  if Frac(Pop*100) <> 0 then
    Result := FormatFloat('##,###,##0.00000',Pop)
  else
    Result := FormatFloat('##,###,##0.00',Pop);
end;

procedure TdlgPrijave.pnlButtonsEnter(Sender: TObject);
begin
  if FNovaPrijava then begin
   { if (ActiveControl=btnOK_ohrani) OR (ActiveControl=btnOK_vpis) OR (ActiveControl=btnCancel) then
      Exit;  }

    if (izbranasoba=-9999)or(izbranasoba=-99999) then
      btnOK_ohrani.SetFocus;
    {else
      ActiveControl:=btnOK_vpis;}
  end;
end;

procedure TdlgPrijave.cbPogodbaIDChange(Sender: TObject);
var
  S : string;
begin

{  cbPogodbaID.ItemIndex := cbPogodbaID.Items.IndexOf('SKUPINSKI'+#9+'999998');}
{  cbPogodbaID.ItemIndex := cbPogodbaID.Items.IndexOf(cbPogodbaID.GetComboDisplay(IntToStr(sifrapogodbe))+#9+IntToStr(sifrapogodbe));}

  {cbPogodbaID. Field. Items.}

  {S := Copy(cbPogodbaID.Items[cbPogodbaID.ItemIndex],1, Pos(#9,cbPogodbaID.Items[cbPogodbaID.ItemIndex])-1 );}
  if PrikazCenikov_prm OR (Recepcija_prm='PALACE') OR (Recepcija_prm='OLIMJE') then
    {sifrapogodbe:= StrToInt(cbPogodbaID.GetComboValue(S));}
    SifPog_Curr := sqlCenikiCENIK_ID.AsInteger;
//    SifraPogodbe := sqlCenikiCENIK_ID.AsInteger;
end;

procedure TdlgPrijave.cbPogodbaIDEnter(Sender: TObject);
begin
  SifPog_Curr := SifraPogodbe;
end;

procedure TdlgPrijave.cbPogodbaIDExit(Sender: TObject);
begin
  if cbPogodbaID.Modified then begin
    Storitev_id.text:='';
    SifraPogodbe := SifPog_Curr;
    if (SifraPogodbe = MAX_POG_CENIK) AND (dmPrijave.tblPrijavePOGODBA_ID.AsInteger<>0) then
      SifraPogodbe := dmPrijave.tblPrijavePOGODBA_ID.AsInteger;

    LoadOpombe;
  end;

  if SifraPogodbe<=MAX_POG_CENIK then
    cbPogodbaID.LookupValue :=  'Pogodbeni'
  else begin
    sqlCeniki.Locate('CENIK_ID',SifraPogodbe,[]);
    cbPogodbaID.LookupValue :=  sqlCenikiNAZIV.AsString;
  end;

  PreveriCenik_kategorija;
end;

procedure TdlgPrijave.Postavi_cbPogodbaID;

  function CenikJeIndividualni(sif : LongInt) : boolean;
  begin
    Result := false;
    if (sif<=MAX_POG_CENIK) then
      Result := false
    else begin
      dmsql.query('SELECT * FROM VRSTA_CENIKA WHERE REC_ZDR=1 and CENIK_ID='+IntToStr(sif),'DBRECEPC');
      if (not dmsql.Prazno) AND
         (dmsql.sql.fieldbyname('CENIK_ID').AsInteger = sif) then
        Result := dmsql.sql.fieldbyname('VRSTA').AsInteger = 0;
    end;
  end;

begin
  cbPogodbaID.TabStop := true;
  if PrikazCenikov_prm OR (Recepcija_prm='PALACE') OR (Recepcija_prm='OLIMJE') then begin
    if (Recepcija_prm='BLED_GHT') AND (SifraPogodbe<=MAX_POG_CENIK) then begin
      Label34.Visible := true;
      cbPogodbaID.Visible := true;
      cbPogodbaID.TabStop := false;

      cbPogodbaID.LookupValue :=  'Pogodbeni';//sqlCenikiNAZIV.AsString;
    end
    else if not CenikJeIndividualni(sifrapogodbe) then begin
    {if (sifrapogodbe<>999995) AND (sifrapogodbe<>999994) AND (sifrapogodbe<=SKU_CENIK) then begin}
      Label34.Visible := false;
      cbPogodbaID.Visible := false;
    end
    else begin
      Label34.Visible := true;
      cbPogodbaID.Visible := true;

      sqlCeniki.Locate('CENIK_ID',SifraPogodbe,[]);
      cbPogodbaID.LookupValue :=  sqlCenikiNAZIV.AsString;
      {cbPogodbaID.ItemIndex := cbPogodbaID.Items.IndexOf(cbPogodbaID.GetComboDisplay(IntToStr(sifrapogodbe))+#9+IntToStr(sifrapogodbe));}
    end;
  end;
end;

procedure TdlgPrijave.POPUST_ODSChange(Sender: TObject);
begin
  if PopustOds <> 0 then
    POPUST_ODS.Font.Color := clRed
  else
    POPUST_ODS.Font.Color := clWindowText;
end;

procedure TdlgPrijave.cbObrokiEnter(Sender: TObject);
begin
//  ObrokiSave := cbObroki.ItemIndex;
end;

procedure TdlgPrijave.cbObrokiExit(Sender: TObject);
begin
  if not PrivilegijOK then begin
    if not ((ObrokiSave in [2,3]) AND
            (cbObroki.ItemIndex in [2,3])) then
      cbObroki.ItemIndex := ObrokiSave;
  end
  else begin
    if not ( ((ObrokiSave in [2,3]) AND
              (cbObroki.ItemIndex in [2,3])) OR
             (ObrokiSave >= cbObroki.ItemIndex) ) then
      cbObroki.ItemIndex := ObrokiSave;
  end;

  if Recepcija_prm='DELFIN' then begin
    if cbObroki.ItemIndex=1 then
      dmPrijave.TblPrijaveTIP_OBROK_P.AsString := 'N'
    else if cbObroki.ItemIndex=2 then
      dmPrijave.TblPrijaveTIP_OBROK_P.AsString := 'K'
    else if cbObroki.ItemIndex=3 then
      dmPrijave.TblPrijaveTIP_OBROK_P.AsString := 'V'
    else if (dmPrijave.TblPrijaveTIP_OBROK_P.AsString <> 'K') AND (dmPrijave.TblPrijaveTIP_OBROK_P.AsString <> 'V') then
      dmPrijave.TblPrijaveTIP_OBROK_P.AsString := ZacetniObrok_prm;
  end;

end;

procedure TdlgPrijave.Button1Click(Sender: TObject);
begin
  if PrintObrazec_prm then
    IzpisiObrazec(1);

{$IFDEF HIT_GOST}
  if HIT_GOST_prm then
    Tiskaj_Nalepko(DmPrijave.TblPrijaveGost_Id.Value,
                   Stev_OznakaSobe_N(Globals.TekociObrat,strtoint(prostor_id.text)),
                   Trim(Edit1.text),Trim(Edit2.text),
                   storitev.text,
                   dmPrijave.tblPrijaveDAT_PRI.value,
                   dmPrijave.tblPrijaveDAT_ODH.value);

{$ENDIF}
end;

procedure TdlgPrijave.lblF4Click(Sender: TObject);
begin
  if HIT_GOST_prm then begin
    with Sender as TSpeedButton do
      popGost.Popup(dlgPrijave.Left+Left+3,dlgPrijave.Top+Top+Height+30);
  end
  else
    PopravljanjePodatkovGosta;
end;

procedure TdlgPrijave.miHotelskaClick(Sender: TObject);
begin
  if not(gost_id.text='0') then
    PopravljanjePodatkovGosta;
end;

procedure TdlgPrijave.miIgralniskaClick(Sender: TObject);
begin
  if not(gost_id.text='0') then
    PopravljanjePodatkovGostaHIT;
end;

procedure TdlgPrijave.lblF5Click(Sender: TObject);
begin
  PrikazVsebineGosta;
end;

procedure TdlgPrijave.lblF7Click(Sender: TObject);
begin
  if SAVA_Tocka_prm AND (dmPrijave.tblPrijaveGost_id.Value<>0) then
    try
      if frmOpombeCRMGost = nil then begin
         frmOpombeCRMGost:=TfrmOpombeCRMGost.create(self);
         Prevedi_formo(11, frmOpombeCRMGost);
      end;

      frmOpombeCRMGost.PrikaziOpombeCRMGosta(dmPrijave.tblPrijaveGost_id.Value, 2);
    finally
      frmOpombeCRMGost.Free;
      frmOpombeCRMGost:=Nil;
    end;


//  if (Recepcija_prm='HIT') AND (dmPrijave.tblPrijaveGost_id.Value<>0) then
//    ListaCRM_HOTEL(0, dmPrijave.tblPrijaveGost_id.Value);
end;

procedure TdlgPrijave.IzpisiObrazec(ID : integer);
begin
  if PrintObrazec_prm then begin
   { if (ID=0) AND (MessageDlg('Potrdi izpis obrazca - anketa gosta',mtConfirmation,[mbYes,mbNo],0)<>mrYes) then
      Exit; }

    if Recepcija_prm = 'BLED_GHT' then begin
      try
        if QR_Obrazec_Sava = nil then begin
          QR_Obrazec_Sava:=TQR_Obrazec_Sava.create(self);
          KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_Obrazec_Sava');
          Prevedi_formo(18, QR_Obrazec_Sava);
        end;

        if ID=0 then
          TiskajObrazec_Sava(dmPrijave.TblPrijaveGost_Id.Value,0,Globals.TekociObrat,StrToInt(prostor_id.text),
                              DateToStr(dmPrijave.tblPrijaveDAT_PRI.value),
                              DateToStr(dmPrijave.tblPrijaveDAT_ODH.value),
                              '','','','','','','','',prostor_id.text)
        else
          TiskajObrazec_Sava(dmPrijave.TblPrijaveGost_Id.Value,0,Globals.TekociObrat,StrToInt(prostor_id.text),
                              DateToStr(PrviPrihod),DateToStr(TekociOdhod),
                              '','','','','','','','',prostor_id.text);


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

        if ID=0 then
          TiskajObrazec_Morje(dmPrijave.TblPrijaveGost_Id.Value,0,
                              DateToStr(dmPrijave.tblPrijaveDAT_PRI.value),
                              DateToStr(dmPrijave.tblPrijaveDAT_ODH.value),
                              '','','','','','','','',prostor_id.text)
        else
          TiskajObrazec_Morje(dmPrijave.TblPrijaveGost_Id.Value,0,
                              DateToStr(PrviPrihod),DateToStr(TekociOdhod),
                              '','','','','','','','',prostor_id.text);


      finally
        QR_Obrazec_Morje.Free;
        QR_Obrazec_Morje:=Nil;
      end;
    end;
  end;
end;

procedure TdlgPrijave.Obdelaj_Rez_KK;
var
  P_Id : LongInt;
  Prijave : string;
begin
  try
    if frmDodajRez_KK = nil then begin
       frmDodajRez_KK:=TfrmDodajRez_KK.create(self);
       Prevedi_formo(11, frmDodajRez_KK);
    end;
    if frmRez_KK = nil then begin
       frmRez_KK:=TfrmRez_KK.create(self);
       Prevedi_formo(11, frmRez_KK);
    end;


    P_Id := dmPrijave.TblPrijavePRIJAVA_ID.AsInteger;
    Prijave := IntToStr(dmPrijave.TblPrijavePRIJAVA_ID.AsInteger);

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

procedure TdlgPrijave.FormPaint(Sender: TObject);
begin
  if IdiVen then
    Close;
end;

procedure TdlgPrijave.TIP_PK_IDChange(Sender: TObject);
var stevilo,err:integer;
begin
  Val(tip_pk_id.text,stevilo,err);
  if err=0 then tip_prodkanal.text:=NazivProdKanalAktiv(DmPrijave.TblPrijaveOBRAT_ID.AsInteger,DmPrijave.TblPrijaveTip_gost_id.AsInteger,DmPrijave.TblPrijaveTip_program_id.AsInteger, stevilo)
           else tip_prodkanal.text:='';
end;

procedure TdlgPrijave.TIP_PK_IDExit(Sender: TObject);
var
  Tekst : string;
  VrstaCenika,NObr : integer;
begin
  if (not FTestiraj) or (ActiveControl=btnCancel) or (ActiveControl=TIP_GOST_ID) or (ActiveControl=TIP_PROGRAM_ID) then Exit;

  tip_prodkanal.text:=NazivProdKanalAktiv(DmPrijave.TblPrijaveOBRAT_ID.AsInteger,DmPrijave.TblPrijaveTip_gost_id.AsInteger,DmPrijave.TblPrijaveTip_program_id.AsInteger, DmPrijave.TblPrijaveTIP_PK_ID.AsInteger);
  if(tip_prodkanal.text='')then begin
    if Prevedi_prm then
      Tekst := 'Prodajni kanal ne postoji!'
    else
      Tekst := 'Vnešena številka prodajnega kanala ne obstaja!';

    MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
    Tip_pk_id.SetFocus;
    Tip_pk_id.SelectAll;
  end;
end;

procedure TdlgPrijave.TIP_PK_IDKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var sifra:integer;
    naziv:string;
begin
  case key of
    VK_F2 : begin
              Key:=0;
              if ListaProdKanalov(DmPrijave.TblPrijaveOBRAT_ID.AsInteger,DmPrijave.TblPrijaveTip_gost_id.AsInteger,DmPrijave.TblPrijaveTip_program_id.AsInteger, sifra,naziv) then begin
                DmPrijave.TblPrijaveTIP_PK_ID.AsInteger:=sifra;
                tip_prodkanal.text:=naziv;
              end;
            end;
  end;
end;

procedure TdlgPrijave.edProdajnikChange(Sender: TObject);
var stevilo,err:integer;
begin
  Val(edProdajnik.text,stevilo,err);
  if err=0 then edNazivProdajnik.text:=NazivOsebjaFunkcija(ID_Prodajnik_prm, stevilo)
           else edNazivProdajnik.text:='';
end;

procedure TdlgPrijave.edProdajnikExit(Sender: TObject);
var
  Tekst : string;
  VrstaCenika,NObr : integer;
begin
  if (not FTestiraj) or(activecontrol=btnCancel) then Exit;

// Igor 16.10.2013 >> ok
  if ObvezenProdajnik_prm OR (DmPrijave.TblPrijaveNOSILEC_ID.AsInteger>0) then begin
// Igor 16.10.2013 <<
    edNazivProdajnik.text:=NazivOsebjaFunkcija(ID_Prodajnik_prm, DmPrijave.TblPrijaveNOSILEC_ID.AsInteger);
    if(edNazivProdajnik.text='')then begin
      if Prevedi_prm then
        Tekst := 'Šifra prodajnika ne postoji!'
      else
        Tekst := 'Vnešena številka prodajnika ne obstaja!';

      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
      edProdajnik.SetFocus;
      edProdajnik.SelectAll;
    end;
  end;
end;

procedure TdlgPrijave.edProdajnikKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var sifra:integer;
    naziv:string;
begin
  case key of
    VK_F2 : begin
              Key:=0;
              if ListaOsebja(ID_Prodajnik_prm, sifra,naziv) then begin
                DmPrijave.TblPrijaveNOSILEC_ID.AsInteger:=sifra;
                edNazivProdajnik.text:=naziv;
              end;
            end;
  end;
end;

procedure TdlgPrijave.btnDSClick(Sender: TObject);
var
  I : Integer;
begin
  if not grdDodatne.Visible then begin
    grdDodatne.Visible := true;

      dlgPrijave.Height := FormHeight + grdDodatne.Height;
//      dlgPrijave.Position := poScreenCenter;

//    dlgPrijave.Height := 870;//768;
//    if Prij_Dokument_prm then
//      dlgPrijave.Height := dlgPrijave.Height + 28;
//// Igor 05.06.2013 >> ok
//    if pnlKK.Visible then
//      dlgPrijave.Height := dlgPrijave.Height + pnlKK.Height;
// Igor 05.06.2013 <<
    dlgPrijave.Top := dlgPrijave.Top - 80;
    if dlgPrijave.Top < 1 then
      dlgPrijave.Top := 1;
    grdDodatne.RowCount := 2;
    for I:=1 to grdDodatne.ColCount-1 do
      grdDodatne.Cells[I,grdDodatne.RowCount-1] := '';
  end;

  grdDodatne.SetFocus;
end;

procedure TdlgPrijave.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if PrijavaDodatno_prm then begin
    if grdDodatne.Visible then
      dlgPrijave.Top := dlgPrijave.Top + 80;
  end;
  isPrijavaIzRoomingListe := False;

  TimerScan.Enabled := false;
end;

procedure TdlgPrijave.grdDodatneKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);


  procedure BrisiStoritev;
  var
    I,J : Integer;
  begin
      if grdDodatne.Row < grdDodatne.RowCount - 1 then begin

        for J:=grdDodatne.Row to grdDodatne.RowCount-1 do
          for I:=1 to grdDodatne.ColCount-1 do
            grdDodatne.Cells[I,J] := grdDodatne.Cells[I,J+1];

      end;


      for I:=1 to grdDodatne.ColCount-1 do
        grdDodatne.Cells[I,grdDodatne.RowCount - 1] := '';

      if grdDodatne.RowCount > 2 then
        grdDodatne.RowCount := grdDodatne.RowCount - 1;
  end;

begin
  case key of
    VK_INSERT : begin
                  key:=0;
                  NovaStoritev;
                end;
    VK_DELETE : begin
                  key:=0;
                  BrisiStoritev;
                end;
  end;
end;

procedure TdlgPrijave.PrenesiDodatneStoritveGostu;

  procedure VpisStoritveGostu(Iti : integer);
  var
    Cena : double;
    Code : Integer;
    ValStr : string;

    Aktivna:string;
    CD1,CD2 : TDateTime;
    Cen_AI : integer;

    function RazlicneCene : boolean;
    begin
      Result := false;

      sqlCene_stor.Close;
      sqlCene_stor.paramByName('PogId').AsInteger:=IND_CENIK;
      sqlCene_stor.paramByName('ObrId').AsInteger:=Tekociobrat;
      sqlCene_stor.ParamByName('VS').AsInteger := StrToInt(grdDodatne.Cells[10,Iti]);
      sqlCene_stor.ParamByName('Sid').AsInteger := StrToInt(grdDodatne.Cells[1,Iti]);
      sqlCene_stor.ParamByName('ValId').AsInteger := TekocaValuta;
      sqlCene_stor.paramByName('D_od').AsDateTime:=TekociPrihod;
      sqlCene_stor.paramByName('D_do').AsDateTime:=TekociOdhod;
      sqlCene_stor.Open;

      Result := sqlCene_stor.RowsAffected > 1;
    end;

  begin
    ValStr := Unformat(grdDodatne.Cells[4,Iti]);
    Val(ValStr, Cena, Code);
    if Code <> 0 then begin
      Cena := 0;
    end;

    with dmPremestitve do begin

      if grdDodatne.Cells[14,Iti]='1' then begin

        if (Cena<>0) and RazlicneCene then begin

          sqlCene_stor.First;
          while not sqlCene_stor.Eof do begin

            Cena := sqlCene_storCENA.AsFloat;
            Cen_AI := sqlCene_storCENIK_AI.AsInteger;

            if sqlCene_storD_OD.AsDateTime < TekociPrihod then
              CD1 := TekociPrihod
            else
              CD1 := sqlCene_storD_OD.AsDateTime;

            if sqlCene_storD_DO.AsDateTime > TekociOdhod then
              CD2 := TekociOdhod
            else
              CD2 := sqlCene_storD_DO.AsDateTime;

            if (CD2<TekociOdhod) then
              Aktivna := 'N'
            else
              Aktivna := 'A';

            TekocaPremestitev:=SteviloPremestitev(TekocaPrijava);
            DmPremestitve.ZapisiVPremestitve(0,0,0,0,0,StrToInt(grdDodatne.Cells[9,Iti]),
                                             StrToInt(grdDodatne.Cells[10,Iti]),
                                             StrToInt(grdDodatne.Cells[1,Iti]),
                                             StrToInt(grdDodatne.Cells[11,Iti]),
                                             Cena,
                                             0,0,
                                             Aktivna,CD1,CD2,StrToInt(grdDodatne.Cells[13,Iti]),
                                             1,0,0,0,0,StrToInt(grdDodatne.Cells[12,Iti]),'','D', 0,
                                             StrToInt(grdDodatne.Cells[15,Iti]),0,0,0, 0,0,0);

            sqlCene_stor.Next;
          end;

        end
        else begin
          TekocaPremestitev:=SteviloPremestitev(TekocaPrijava);
          DmPremestitve.ZapisiVPremestitve(0,0,0,0,0,StrToInt(grdDodatne.Cells[9,Iti]),
                                           StrToInt(grdDodatne.Cells[10,Iti]),
                                           StrToInt(grdDodatne.Cells[1,Iti]),
                                           StrToInt(grdDodatne.Cells[11,Iti]),
                                           Cena,
                                           0,0,
                                           'A',TekociPrihod,TekociOdhod,StrToInt(grdDodatne.Cells[13,Iti]),
                                           1,0,0,0,0,StrToInt(grdDodatne.Cells[12,Iti]),'','D', 0,
                                           StrToInt(grdDodatne.Cells[15,Iti]),0,0,0, 0,0,0);


        end;
        sqlCene_stor.Close;
//---
//        TekocaPremestitev:=SteviloPremestitev(TekocaPrijava);
//        DmPremestitve.ZapisiVPremestitve(0,0,0,0,0,StrToInt(grdDodatne.Cells[9,Iti]),
//                                         StrToInt(grdDodatne.Cells[10,Iti]),
//                                         StrToInt(grdDodatne.Cells[1,Iti]),
//                                         StrToInt(grdDodatne.Cells[11,Iti]),
//                                         Cena,
//                                         0,0,
//                                         'A',TekociPrihod,TekociOdhod,StrToInt(grdDodatne.Cells[13,Iti]),
//                                         1,0,0,0,0,StrToInt(grdDodatne.Cells[12,Iti]),'','D', 0,
//                                         StrToInt(grdDodatne.Cells[15,Iti]),0,0,0, 0,0,0);
      end
      else begin
        TekocaPremestitev:=SteviloPremestitev(TekocaPrijava);
        DmPremestitve.ZapisiVPremestitve(-1,0,0,0,0,StrToInt(grdDodatne.Cells[9,Iti]),
                                         StrToInt(grdDodatne.Cells[10,Iti]),
                                         StrToInt(grdDodatne.Cells[1,Iti]),
                                         StrToInt(grdDodatne.Cells[11,Iti]),
                                         Cena,
                                         StrToInt(grdDodatne.Cells[3,Iti]),0,
                                         'N',Now,Now,StrToInt(grdDodatne.Cells[13,Iti]),
                                         0,0,0,0,0,StrToInt(grdDodatne.Cells[12,Iti]),'','D', 0,
                                         StrToInt(grdDodatne.Cells[15,Iti]),0,0,0, 0,0,0);
      end;
    end;
  end;

var
  J : integer;
begin
  for J:=1 to grdDodatne.RowCount-1 do
    VpisStoritveGostu(J);
end;

procedure TdlgPrijave.NovaStoritev;
var VrstaStor,Stor,Ceni_ai,Valuta:integer;
    Cena:double;
    Obracun,Oblika,SM, Koliko : Integer;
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

    if IzberiStoritevCenika(Dodatne,IND_CENIK,Globals.TekociObrat,VodilnaValuta_prm,0,DatumCenika,false,
                            VrstaStor,Stor,Valuta,Ceni_ai,Cena) then begin
      if TekocaValuta<>Valuta then begin
        TekocaValuta:=Valuta;
      end;
      DlgDodatneStoritve.DatBiva_do:=TekociOdhod;
      DlgDodatneStoritve.podatki1.Text:='';
      DlgDodatneStoritve.stsobe.Text:='';
      dlgDodajStoritev.Pogodba:=IND_CENIK;
      dlgDodajStoritev.VrstaStoritve:=VrstaStor;
      dlgDodajStoritev.StoritevId:=Stor;
      dlgDodajStoritev.CenikAi:=Ceni_ai;
      dlgDodajStoritev.cenaZaVnos:=Cena;
      dlgDodajStoritev.NazivGost:='';
      dlgDodajStoritev.StrMesto := Globals.TekociObrat;
      dlgDodajStoritev.DS_obroki:='';
      dlgDodajStoritev.Zapisi := false;
      dlgDodajStoritev.NoviVpis := true;
      dlgDodajStoritev.Prijavljen := 'D';
      dlgDodajStoritev.JeFiktivna := false; //VrstaProstora(ObratId,SobaId) <> 0;
      dlgDodajStoritev.JeAuto := false; //VrstaProstora(ObratId,SobaId) <> 0;

      if dlgDodajStoritev.PodajDodStor(Obracun,Oblika,SM, Koliko, Cena) then begin

        if (grdDodatne.RowCount > 2) OR
           (grdDodatne.Cells[1,grdDodatne.RowCount-1]<>'') then
          grdDodatne.RowCount := grdDodatne.RowCount + 1;

        grdDodatne.Cells[1,grdDodatne.RowCount-1] := IntToStr(Stor);
        grdDodatne.Cells[2,grdDodatne.RowCount-1] := NazivStoritve(VrstaStor,Stor);

        if Oblika = 1 then begin
          Koliko := Trunc(TekociOdhod) - Trunc(TekociPrihod);
          grdDodatne.Cells[7,grdDodatne.RowCount-1] := Stor_traja_str;
        end
        else
          grdDodatne.Cells[7,grdDodatne.RowCount-1] := Stor_kolic_str;

        grdDodatne.Cells[3,grdDodatne.RowCount-1] := IntToStr(Koliko);
        grdDodatne.Cells[4,grdDodatne.RowCount-1] := LeftPad(FormatFloat('##,###,##0.00',Cena),8);
        grdDodatne.Cells[5,grdDodatne.RowCount-1] := LeftPad(FormatFloat('##,###,##0.00',Koliko*Cena),8);
        grdDodatne.Cells[6,grdDodatne.RowCount-1] := OznakaValute(TekocaValuta);


        if Obracun = 1 then
          grdDodatne.Cells[8,grdDodatne.RowCount-1] := Prosti_rac_str
        else
          grdDodatne.Cells[8,grdDodatne.RowCount-1] := Hotelski_rac_str;

        grdDodatne.Cells[9,grdDodatne.RowCount-1] := IntToStr(IND_CENIK);
        grdDodatne.Cells[10,grdDodatne.RowCount-1] := IntToStr(VrstaStor);
        grdDodatne.Cells[11,grdDodatne.RowCount-1] := IntToStr(Ceni_ai);
        grdDodatne.Cells[12,grdDodatne.RowCount-1] := IntToStr(TekocaValuta);
        grdDodatne.Cells[13,grdDodatne.RowCount-1] := IntToStr(Obracun);
        grdDodatne.Cells[14,grdDodatne.RowCount-1] := IntToStr(Oblika);
        grdDodatne.Cells[15,grdDodatne.RowCount-1] := IntToStr(SM);
      end;

      dlgDodajStoritev.Zapisi := true;

    end;
  finally
    DlgDodatneStoritve.Free;
    DlgDodatneStoritve:=Nil;
    DlgDodajStoritev.Free;
    DlgDodajStoritev:=Nil;
  end;
end;

procedure TdlgPrijave.DBLookupComboBox1Exit(Sender: TObject);
begin
  if (not FTestiraj)or(activecontrol=btnCancel)or(activecontrol=DBEdit1) then Exit;

  if dmPrijave.tblPrijave['PLACILO_ID'] = null then
    DBLookupComboBox1.SetFocus;
end;

// Igor 05.06.2013 >>
function TdlgPrijave.Odkodiraj_KK(Niz : string) : string;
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

function TdlgPrijave.Zakodiraj_KK(Niz : string) : string;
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

procedure TdlgPrijave.pnlKKEnter(Sender: TObject);
begin
  dlgPrijave.OnKeyPress := nil;

  SpeedButton2.Visible := Glob_KK_Gost AND (not NoviVnosKK);
  Odkodiran := false;

  if NoviVnosKK then begin
    DBEdit7.Properties.EchoMode := eemNormal;
    DBEdit7.Properties.PasswordChar := #0;
    DBEdit7.Properties.ReadOnly := false;
    DBEdit8.Properties.EchoMode := eemNormal;
    DBEdit8.Properties.PasswordChar := #0;
    DBEdit8.Properties.ReadOnly := false;
    DBEdit9.Properties.EchoMode := eemNormal;
    DBEdit9.Properties.PasswordChar := #0;
    DBEdit9.Properties.ReadOnly := false;

    Odkodiran := true;
    if dmPrijave.tblPrijaveKK_1.AsString <> '' then
      dmPrijave.tblPrijaveKK_1.AsString := Odkodiraj_KK(dmPrijave.tblPrijaveKK_1.AsString);
    if dmPrijave.tblPrijaveKK_2.AsString <> '' then
      dmPrijave.tblPrijaveKK_2.AsString := Odkodiraj_KK(dmPrijave.tblPrijaveKK_2.AsString);
    if dmPrijave.tblPrijaveKK_VELJ.AsString <> '' then
      dmPrijave.tblPrijaveKK_VELJ.AsString := Odkodiraj_KK(dmPrijave.tblPrijaveKK_VELJ.AsString);
  end
  else begin
    DBEdit7.Properties.EchoMode := eemPassword;
    DBEdit7.Properties.PasswordChar := '*';
    DBEdit7.Properties.ReadOnly := true;
    DBEdit8.Properties.EchoMode := eemPassword;
    DBEdit8.Properties.PasswordChar := '*';
    DBEdit8.Properties.ReadOnly := true;
    DBEdit9.Properties.EchoMode := eemPassword;
    DBEdit9.Properties.PasswordChar := '*';
    DBEdit9.Properties.ReadOnly := true;
  end;
end;

procedure TdlgPrijave.pnlKKExit(Sender: TObject);
begin
  OnKeyPress := dlgOsnova.FormKeyPress;

  DBEdit7.Properties.EchoMode := eemPassword;
  DBEdit7.Properties.PasswordChar := '*';
  DBEdit7.Properties.ReadOnly := true;
  DBEdit8.Properties.EchoMode := eemPassword;
  DBEdit8.Properties.PasswordChar := '*';
  DBEdit8.Properties.ReadOnly := true;
  DBEdit9.Properties.EchoMode := eemPassword;
  DBEdit9.Properties.PasswordChar := '*';
  DBEdit9.Properties.ReadOnly := true;
  SpeedButton2.Visible := false;

  if Odkodiran then begin
    dmPrijave.tblPrijaveKK_1.AsString := Zakodiraj_KK(dmPrijave.tblPrijaveKK_1.AsString);
    dmPrijave.tblPrijaveKK_2.AsString := Zakodiraj_KK(dmPrijave.tblPrijaveKK_2.AsString);
    dmPrijave.tblPrijaveKK_VELJ.AsString := Zakodiraj_KK(dmPrijave.tblPrijaveKK_VELJ.AsString);
    Odkodiran := false;
  end;
end;

procedure TdlgPrijave.SpeedButton2Click(Sender: TObject);
var
  Opomba : string;
begin
  if not Odkodiran then begin

    if not frmOpombaKK.PodajOpomboKK(Opomba)then
      exit;


    DBEdit7.Properties.EchoMode := eemNormal;
    DBEdit7.Properties.PasswordChar := #0;
    DBEdit7.Properties.ReadOnly := false;
    DBEdit8.Properties.EchoMode := eemNormal;
    DBEdit8.Properties.PasswordChar := #0;
    DBEdit8.Properties.ReadOnly := false;
    DBEdit9.Properties.EchoMode := eemNormal;
    DBEdit9.Properties.PasswordChar := #0;
    DBEdit9.Properties.ReadOnly := false;
    dmPrijave.tblPrijaveKK_1.AsString := Odkodiraj_KK(dmPrijave.tblPrijaveKK_1.AsString);
    dmPrijave.tblPrijaveKK_2.AsString := Odkodiraj_KK(dmPrijave.tblPrijaveKK_2.AsString);
    dmPrijave.tblPrijaveKK_VELJ.AsString := Odkodiraj_KK(dmPrijave.tblPrijaveKK_VELJ.AsString);
    Odkodiran := true;

    dmKronologija.VpisiKronologijo(Globals.TekociObrat,AppGlob.Uporabnik,now,
                                   'VPOGLED V PODATKE KREDITNE KARTICE -G:'+FloatToStr(dmPrijave.tblPrijaveGOST_ID.Value)+' - '+Trim(Podatki1.text)+
                                   ' - opomba: '+Opomba);
  end;
end;

procedure TdlgPrijave.Kontroliraj_KK(Niz : string);
var
  StKK, Velj : string;
begin
  if (Copy(Niz,1,1) = '^') OR (Pos('^',Niz) <> 0) then begin

    StKK := Copy(Niz, Pos('b',Niz)+1, Pos('=',Niz)-Pos('b',Niz)-1);

    dmPrijave.tblPrijaveKK_1.AsString := StKK;

    Velj := Copy(Niz, Pos('=',Niz)+1, 4);

    dmPrijave.tblPrijaveKK_VELJ.AsString := Copy(Velj,3,2) + '.20' + Copy(Velj,1,2);

  end;
end;

procedure TdlgPrijave.DBEdit3Exit(Sender: TObject);
var
  Stop : boolean;

  {function DatumskaOmejitev_OK : boolean;
  begin
    Result := true;

    if dmPogodbe.tblPogodbeDAT_VELJ_DO.AsDateTime <= Date then
      Result := false

    else if (dmPogodbe.tblPogodbe['DAT_MAX_VPIS'] <> null) and
       (dmPogodbe.tblPogodbeDAT_MAX_VPIS.AsDateTime < dmPrijave.tblPrijaveDAT_PRI.AsDateTime) then begin
      Result := false;
      Stop := true;
    end;
  end; }

begin
  Stop := false;

  if (dmPrijave.tblPrijave['POGODBA_ID']<>Null) then begin

    if dmPogodbe.LocatePogodba(dmPrijave.tblPrijavePOGODBA_ID.AsInteger){ and DatumskaOmejitev_OK} then begin
      if (dmPrijave.tblPrijaveREZERVACIJA_ID.AsInteger=0) or (dmPrijave.tblPrijaveSKUPINA_ID.AsInteger=0) then
        dmPrijave.tblPrijaveSKUPINA_ID.AsInteger := dmPogodbe.tblPogodbe['POG_PARTNER_ID'];
      Pogodba_id := dmPrijave.tblPrijavePOGODBA_ID.AsInteger;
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
      dmPrijave.tblPrijavePOGODBA_ID.FocusControl;
    end;
  end;

end;

procedure TdlgPrijave.DBEdit3KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  Pogodba : integer;
begin
  if Key = VK_F2 then begin
    Key := 0;
    if frmPogodbeniCenik.Izbira(Globals.TekociObrat, Pogodba) then begin
      dmPrijave.tblPrijavePOGODBA_ID.asinteger:=Pogodba;
      if dmPogodbe.LocatePogodba(dmPrijave.tblPrijavePOGODBA_ID.AsInteger) then
        dmPrijave.tblPrijaveSKUPINA_ID.AsInteger := dmPogodbe.tblPogodbe['POG_PARTNER_ID'];
    end;
  end;
end;


procedure TdlgPrijave.DBEdit7Exit(Sender: TObject);
begin
//  Kontroliraj_KK(DBEdit7.Text);
end;

procedure TdlgPrijave.DBEdit7KeyPress(Sender: TObject; var Key: Char);
var
  CardNo, Expiry: string;
begin
  if JeNizKK(Trim(DBEdit7.Text+Key)) and ParseCardTrack2(DBEdit7.Text, CardNo, Expiry) then begin
    dmPrijave.tblPrijaveKK_1.AsString := CardNo;
    dmPrijave.tblPrijaveKK_VELJ.AsString := Expiry;
    dmPrijave.tblPrijaveKK_2.AsString := '';

//    DBEdit7.Text := CardNo; // '5365 0401 0880 4059'
    Key := #0;
    Perform(WM_NEXTDLGCTL, 0, 0);
//    DBEdit9.Text := Expiry; // '06/30'
  end;

//
//  if (Key = #13) and (Length(DBEdit7.Text) > 22) then  Key := #0; // upoštevaj enter samo do 22 znaka, èe gre za roèni vnos
////  if (Key = #13) then  Key := #0; // pri roènem vnosu gre v naslednje polje z TAB
//
//  if (Key = StopVljKK_prm) then // prebran je znak +
//  begin
//    DBEdit7.Text := copy(DBEdit7.Text, Pos(StartStKK_prm, DBEdit7.Text)+1, Length(DBEdit7.Text)-Pos(StartStKK_prm, DBEdit7.Text)+1);
//
//    if (Length(DBEdit7.Text) = 16) then // èe je številka dolga 16 znakov gre za klasièno KK, vstavi presledke
//      DBEdit7.Text := copy(DBEdit7.Text, 1, 4) + ' ' + copy(DBEdit7.Text, 5, 4) + ' ' + copy(DBEdit7.Text, 9, 4) + ' ' + copy(DBEdit7.Text, 13, 4);
//
//    Key := #0;
//    Perform(WM_NEXTDLGCTL, 0, 0);
//
//    DBEdit9.Text := StopVljKK_prm; // znak prepiš v polje za veljavnost, zato da boš lahko testiral ali gre za vnos preko èitlaca
//  end;
//
  if (Key = #13) then Perform(WM_NEXTDLGCTL, 0, 0);

end;

procedure TdlgPrijave.DBEdit9KeyPress(Sender: TObject; var Key: Char);
begin
//  if (Key = #13) and (Pos(StopVljKK_prm, DBEdit9.Text) > 0) then Key := #0; // èe gre za vnos preko èitalca ne upoštevaj enter
//
//  if (Key = StopKK_prm) then
//  begin
//    DBEdit9.Text := copy(DBEdit9.Text, 3, 2) + '/' + copy(DBEdit9.Text, 1, 2);
//
//    Key := #0;
//    Perform(WM_NEXTDLGCTL, 0, 0);
//  end;
//
  if (Key = #13) then Perform(WM_NEXTDLGCTL, 0, 0);
end;

procedure TdlgPrijave.DBEdit8KeyPress(Sender: TObject; var Key: Char);
begin
  if (Key = #13) then Perform(WM_NEXTDLGCTL, 0, 0);
end;

procedure TdlgPrijave.grdDodatneDblClick(Sender: TObject);
begin
 NovaStoritev;//
end;

// Igor 05.06.2013 <<


function TdlgPrijave.PodatkiGosta_OK : boolean;
begin
  Result := true;

  if eTurizem_prm and eTurizemObvezni_prm then begin
    if (Podatki6.ItemIndex = -1) OR (DatRojen = 0) OR (DatRojen <= EncodeDate(1900,1,1)) OR
       (Podatki8.text = '') OR (DrzavaId=0) OR dmGosti.PrepovedDrzav(Podatki8.text) OR
       (Podatki10.ItemIndex = -1) OR (TipDokumenta = '') OR
       (Podatki11.text = '') OR (IdDokumenta = '') then begin
      Result := false;
    end;
  end;
end;

function TdlgPrijave.PodatkiG_OK : boolean;
begin
  Result := true;

  if (Podatki6.ItemIndex = -1) then begin
    Podatki6.SetFocus;
    Result := false;
  end
  else if (DatRojen = 0) OR (DatRojen <= EncodeDate(1900,1,1)) then begin
    Podatki7.SetFocus;
    Result := false;
  end
  else if (Podatki8.text = '') OR (DrzavaId=0) OR dmGosti.PrepovedDrzav(Podatki8.text) then begin
    Podatki8.SetFocus;
    Result := false;
  end
  else if (Podatki10.ItemIndex = -1) OR (TipDokumenta = '') then begin
    Podatki10.SetFocus;
    Result := false;
  end
  else if (Podatki11.text = '') OR (IdDokumenta = '') then begin
    Podatki11.SetFocus;
    Result := false;
  end;
end;


procedure TdlgPrijave.pnlHitriGostEnter(Sender: TObject);
begin
  inherited;
  lblF4.Visible := true;
end;

procedure TdlgPrijave.pnlHitriGostExit(Sender: TObject);
begin
  lblF4.Visible := false;
  if (ActiveControl=nil) OR (ActiveControl=btnCancel) OR
     (ActiveControl=Podatki1) OR (ActiveControl=Edit1) OR (ActiveControl=Edit2) then Exit;

  if eTurizem_prm and eTurizemObvezni_prm and PodatkiG_OK then begin
    PodatkiEnabled(false);
    gost:=Podatki1.text;

    if dmprijave.tblPrijaveGOST_ID.AsFloat<>0 then begin
      dmGosti.aktivengost:=dmprijave.tblPrijaveGOST_ID.AsFloat;
      dmGosti.tblgosti.Close;
      dmGosti.tblgosti.Open;
      dmGosti.tblgosti.Edit;

      if (dmGosti.tblGostiSPOL.asstring<>TekociSpol) then
        dmGosti.tblGostiSPOL.asString := TekociSpol;
      if (dmGosti.tblGostiDat_rojstva.AsDateTime<>DatRojen) then
        dmGosti.tblGostiDat_rojstva.AsDateTime := DatRojen;
      if (dmGosti.tblGostiDrzava_Id.asInteger<>DrzavaId) then
        dmGosti.tblGostiDrzava_Id.asInteger := DrzavaId;
      if (dmGosti.tblGostiDrzavljan_Id.asInteger<>DrzavaId) then
        dmGosti.tblGostiDrzavljan_Id.asInteger := DrzavaId;
      if (dmGosti.tblGostiTIP_OS_DOK.AsString<>TipDokumenta) then
        dmGosti.tblGostiTIP_OS_DOK.AsString := TipDokumenta;
      if (dmGosti.tblGostiID_OS_DOK.AsString<>IdDokumenta) then
        dmGosti.tblGostiID_OS_DOK.AsString := IdDokumenta;
      if (Edit1.Text<>'') AND (dmGosti.tblGostiPRIIMEK.AsString<>Edit1.Text) then
        dmGosti.tblGostiPRIIMEK.AsString := Edit1.Text;
      if (Edit2.Text<>'') AND (dmGosti.tblGostiIME.AsString<>Edit2.Text) then
        dmGosti.tblGostiIME.AsString := Edit2.Text;

      dmGosti.tblgosti.Post;


    end;

  end;
// Igor 10.08.2018 !!!!
  if dmPrijave.tblPrijaveRezervacija_id.asinteger<>0 then begin
    CheckDS_rez := false;
    REZERVACIJA_IDExit(Self);
    CheckDS_rez := true;
  end
  else
    ObdelajPopust;

end;



procedure TdlgPrijave.Podatki6Exit(Sender: TObject);
begin
  if (not FTestiraj) OR (ActiveControl=nil) OR (ActiveControl=btnCancel) OR
     (ActiveControl=Podatki1) OR (ActiveControl=Edit1) OR (ActiveControl=Edit2) then Exit;

  if eTurizem_prm and eTurizemObvezni_prm AND (Podatki6.ItemIndex = -1) then
    Podatki6.SetFocus
  else
    if Podatki6.text='Moški' then TekociSpol:='M' else TekociSpol:='Z';
end;

procedure TdlgPrijave.Podatki6KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case key of
    VK_F4 : begin
              PopravljanjePodatkovGosta;
            end;
  end;
end;

procedure TdlgPrijave.Podatki7Exit(Sender: TObject);
begin
  if (not FTestiraj) OR (ActiveControl=nil) OR (activecontrol=btnCancel) OR
     (ActiveControl=Podatki6) OR
     (ActiveControl=Podatki1) OR (ActiveControl=Edit1) OR (ActiveControl=Edit2) then Exit;

  try
    DatRojen := Int(StrToDate(Podatki7.Text));

    if (DatRojen >= Date) OR
       (DatRojen <= EncodeDate(1900,1,1)) then begin
      MessageDlg(PrevedenTekst('Vnešeni datum ni ustrezen!'),mtError,[mbOk],0);
      Podatki7.SetFocus;
    end
    else
      Edit3.text:=dmGosti.StarostOsebe(DatRojen);


  except
    if eTurizem_prm and eTurizemObvezni_prm then
      Podatki7.SetFocus
    else
      DatRojen := 0;
  end;
end;

procedure TdlgPrijave.Podatki8Exit(Sender: TObject);
var st,err,jezik,valuta:integer;
begin
  if (not FTestiraj) OR (ActiveControl=nil) OR (activecontrol=btnCancel) OR
     (ActiveControl=Podatki6) OR (ActiveControl=Podatki7) OR
     (ActiveControl=Podatki1) OR (ActiveControl=Edit1) OR (ActiveControl=Edit2) then Exit;

  val(Podatki8.text,st,err);
  if (err=0) then begin
    Podatki9.text:=NazivDrzave(st,jezik,valuta);
    if(Podatki9.text='')then begin
      MessageDlg(PrevedenTekst('Vnešena številka države ne obstaja!'),mtError,[mbOk],0);
      Podatki8.SetFocus;
      Podatki8.SelectAll;
    end
    else
      DrzavaId := st;
  end else begin
    MessageDlg(PrevedenTekst('Vnešeni znaki niso število!'),mtError,[mbOk],0);
    Podatki8.SetFocus;
    Podatki8.SelectAll;
  end;
end;

procedure TdlgPrijave.Podatki8KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var sifra:integer;
    naziv:string;
begin
  case key of
    VK_F2 : begin
              Key:=0;
              if ListaDrzav(sifra,naziv) then begin
                DrzavaId := sifra;
                Podatki8.Text := IntToStr(sifra);
                Podatki9.text:=naziv;
              end;
            end;
    VK_F4 : begin
              PopravljanjePodatkovGosta;
            end;
  end;
end;

procedure TdlgPrijave.Podatki10Exit(Sender: TObject);
begin
  if (not FTestiraj) OR (ActiveControl=nil) OR (activecontrol=btnCancel) OR
     (ActiveControl=Podatki6) OR (ActiveControl=Podatki7) OR (ActiveControl=Podatki8) OR
     (ActiveControl=Podatki1) OR (ActiveControl=Edit1) OR (ActiveControl=Edit2) then Exit;

  if eTurizem_prm and eTurizemObvezni_prm AND (Podatki10.ItemIndex=-1) then
    Podatki10.SetFocus
  else
    TipDokumenta := copy(Podatki10.Items[Podatki10.ItemIndex],
                         Pos(#9,Podatki10.Items[Podatki10.ItemIndex])+1,
                         Length(Podatki10.Items[Podatki10.ItemIndex])-Pos(#9,Podatki10.Items[Podatki10.ItemIndex]));
end;



procedure TdlgPrijave.Podatki11Exit(Sender: TObject);
begin
  Podatki11.Text := Trim(Podatki11.Text);
  IdDokumenta := Podatki11.Text;
  if (not FTestiraj) OR (ActiveControl=nil) OR (activecontrol=btnCancel) OR
     (ActiveControl=Podatki6) OR (ActiveControl=Podatki7) OR (ActiveControl=Podatki8) OR (ActiveControl=Podatki10) OR
     (ActiveControl=Podatki1) OR (ActiveControl=Edit1) OR (ActiveControl=Edit2) then Exit;

  if eTurizem_prm and eTurizemObvezni_prm AND (Podatki11.Text = '') then begin
    Podatki11.SetFocus;
    Podatki11.SelectAll;
  end
  else
    IdDokumenta := Podatki11.Text;
end;

procedure TdlgPrijave.ZascitiPanelo(Zasciti:Boolean);
var
  i : Integer;
begin
  for I := 0 to ControlCount -1 do
    if (Controls[I]<>pnlButtons) then
      if not (Controls[I] is TLabel) then
        Controls[I].Enabled := not Zasciti;
end;

procedure TdlgPrijave.btnOpombaClick(Sender: TObject);
//var
//  Izvor : TIzvor;
begin
//  with Izvor do begin
//    Cenik := SifraPogodbe;          // = cenik.cenik_id  - opomba posameznega termina in obrata cenika!?
//    Pogodba := dmPrijave.tblPrijavePOGODBA_ID.AsInteger;
//    Rezervac := dmPrijave.tblPrijaveREZERVACIJA_ID.AsInteger;
//    Dolocilo := dmPrijave.tblPrijavePOSTAVKA_ID.AsInteger;
//    Prijava := dmPrijave.tblPrijavePRIJAVA_ID.AsInteger;
//    Gost := dmPrijave.tblPrijaveGOST_ID.AsFloat;
//    Racun := 0;
//  end;
//
//  dmOpombe.OpombaInit := true;
//  dlgOpombe.SetZapisIzvor(Izvor);
//  dlgOpombe.SetIzvor(5);  //prijava
//  dlgOpombe.SetTip(4);    //prijava
//  dlgOpombe.SetID(dmPrijave.tblPrijavePRIJAVA_ID.AsInteger,0);
//  dmOpombe.OpombaInit := false;
//
//  if dlgOpombe.Visible then
//    dlgOpombe.RefreshOpombe();
//  dlgOpombe.Show;
end;

procedure TdlgPrijave.btnAvtoScanClick(Sender: TObject);
begin
  AvtoScan := not AvtoScan;
  if AvtoScan then begin
    btnAvtoScan.Font.Color := clGreen;
    btnAvtoScan.Font.Style := [fsBold];
  end
  else begin
    btnAvtoScan.Font.Color := clWindowText;
    btnAvtoScan.Font.Style := [];
  end;

end;

procedure TdlgPrijave.TimerScanTimer(Sender: TObject);
begin
  if AvtoScan and (dmGosti.ScanAi=0) then
    btn_ScanListaClick(Self);

end;


procedure TdlgPrijave.btn_ScanListaClick(Sender: TObject);
var
  D_Tip : string;
  D_Drava : string;
  D_Ime : string;
  D_Priim : string;
  D_Naziv : string;
  D_Naslov : string;
  D_Kraj : string;
  D_Spol : string;
  D_RojDat : TDateTime;
  D_RojKraj : string;
  D_IdDok : string;
  D_emso : string;
  D_DatIzd : TDateTime;
  D_DatVelj : TDateTime;
  jezik,valuta:integer;
  Scan_ai : LongInt;

var NazivG,PriimekG,ImeG,NaslovG,KrajG,RojenG,OpombaG,spo,DokumG,TipDok,IdDok,tel,mail:string;
    drz_id,JS:integer;
    DatRoj:TDateTime;
var st_gosta : double;

  OK : boolean;
  Nivo:string;
  Stanje:double;


//  procedure PreveriScanGosta;
//  var
//    ScanTekst : string;
//  begin
//    if (ScanDokument_prm OR MobilScanDokument_prm) AND dmgosti.JeScan then begin
//
//      with dmGosti do begin
//
//        if ((ScanIme<>'') AND (ScanIme <> tblGostiIME.AsString)) OR
//           ((ScanPriim<>'') AND (ScanPriim <> tblGostiPRIIMEK.AsString)) OR
//           ((ScanNaziv<>'') AND (ScanNaziv <> tblGostiNAZIV.AsString)) OR
//           ((ScanNasUlica<>'') AND (ScanNasUlica <> tblGostiNAS_ULICA.AsString)) OR
//           ((ScanNasKraj<>'') AND (ScanNasKraj <> tblGostiNAS_KRAJ.AsString)) OR
//           ((ScanNasPosta<>'') AND (ScanNasPosta <> tblGostiNAS_POSTA.AsString)) OR
//           ((ScanDrava<>0) AND (ScanDrava <> tblGostiDrzava_id.AsInteger)) OR
//           ((ScanDatRoj<>0) AND (ScanDatRoj <> tblGostiDAT_ROJSTVA.AsDateTime)) OR
//           ((ScanKrajRoj<>'') AND (ScanKrajRoj <> tblGostiKraj_rojstva.AsString)) OR
//           ((ScanSpol<>'') AND (ScanSpol <> tblGostiSPOL.AsString)) OR
//           ((ScanTipDok<>'') AND (ScanTipDok <> tblGostiTip_os_dok.AsString)) OR
//           ((ScanIdDok<>'') AND (ScanIdDok <> tblGostiID_OS_DOK.AsString)) OR
//           ((ScanEmso<>'') AND (ScanEmso <> tblGostiEMSO.AsString)) OR
//           ((ScanDatDok<>0) AND (ScanDatDok <> tblGostiDAT_VELJ_OS_DOK.AsDateTime)) then begin
//
//          ScanTekst := 'Podatki s skeniranega dokumenta se razlikujejo s podatki gostove kartoteke. '+#13#10+#13#10;
//
//            if (ScanPriim<>'') AND (ScanPriim <> tblGostiPRIIMEK.AsString) then begin
//              ScanTekst := ScanTekst + 'Priimek - kartoteka:           ' + tblGostiPRIIMEK.AsString  +#13#10;
//              ScanTekst := ScanTekst + 'Priimek - skeniranje:          ' + ScanPriim +#13#10+#13#10;
//            end;
//            if (ScanIme<>'') AND (ScanIme <> tblGostiIME.AsString) then begin
//              ScanTekst := ScanTekst + 'Ime - kartoteka:                  ' + tblGostiIME.AsString +#13#10;
//              ScanTekst := ScanTekst + 'Ime - skeniranje:                 ' + ScanIme +#13#10+#13#10;
//            end;
//
//            if (ScanNasUlica<>'') AND (ScanNasUlica <> tblGostiNAS_ULICA.AsString) then begin
//              ScanTekst := ScanTekst + 'Naslov - kartoteka:            ' + tblGostiNAS_ULICA.AsString +#13#10;
//              ScanTekst := ScanTekst + 'Naslove - skeniranje:          ' + ScanNasUlica +#13#10+#13#10;
//            end;
//
//            if (ScanNasKraj<>'') AND (ScanNasKraj <> tblGostiNAS_KRAJ.AsString) then begin
//              ScanTekst := ScanTekst + 'Kraj - kartoteka:                 ' + tblGostiNAS_KRAJ.AsString +#13#10;
//              ScanTekst := ScanTekst + 'Kraj - skeniranje:                ' + ScanNasKraj +#13#10+#13#10;
//            end;
//
//            if (ScanNasPosta<>'') AND (ScanNasPosta <> tblGostiNAS_POSTA.AsString) then begin
//              ScanTekst := ScanTekst + 'Pošta - kartoteka:               ' + tblGostiNAS_POSTA.AsString +#13#10;
//              ScanTekst := ScanTekst + 'Pošta - skeniranje:              ' + ScanNasPosta +#13#10+#13#10;
//            end;
//
//            if (ScanDrava<>0) AND (ScanDrava <> tblGostiDrzava_id.AsInteger) then begin
//              ScanTekst := ScanTekst + 'Država - kartoteka:              ' + IntToStr(tblGostiDrzava_id.AsInteger) +#13#10;
//              ScanTekst := ScanTekst + 'Država - skeniranje:             ' + IntToStr(ScanDrava) +#13#10+#13#10;
//            end;
//
//            if (ScanDatRoj<>0) AND (ScanDatRoj <> tblGostiDAT_ROJSTVA.AsDateTime) then begin
//              ScanTekst := ScanTekst + 'Datum - kartoteka:               ' + FormatDateTime('dd.mm.yyyy',Int(tblGostiDAT_ROJSTVA.AsDateTime)) +#13#10;
//              ScanTekst := ScanTekst + 'Datum - skeniranje:              ' + FormatDateTime('dd.mm.yyyy',Int(ScanDatRoj)) +#13#10+#13#10;
//            end;
//
//            if (ScanKrajRoj<>'') AND (ScanKrajRoj <> tblGostiKraj_rojstva.AsString) then begin
//              ScanTekst := ScanTekst + 'Rojen - kartoteka:               ' + tblGostiKraj_rojstva.AsString +#13#10;
//              ScanTekst := ScanTekst + 'Rojen - skeniranje:              ' + ScanKrajRoj +#13#10+#13#10;
//            end;
//
//            if (ScanSpol<>'') AND (ScanSpol <> tblGostiSPOL.AsString) then begin
//              ScanTekst := ScanTekst + 'Spol - kartoteka:                 ' + tblGostiSPOL.AsString +#13#10;
//              ScanTekst := ScanTekst + 'Spol - skeniranje:                ' + ScanSpol +#13#10+#13#10;
//            end;
//
//            if (ScanTipDok<>'') AND (ScanTipDok <> tblGostiTip_os_dok.AsString) then begin
//              ScanTekst := ScanTekst + 'Dokument - kartoteka:        ' + tblGostiTip_os_dok.AsString +#13#10;
//              ScanTekst := ScanTekst + 'Dokument - skeniranje:       ' + ScanTipDok +#13#10+#13#10;
//            end;
//
//            if (ScanIdDok<>'') AND (ScanIdDok <> tblGostiID_OS_DOK.AsString) then begin
//              ScanTekst := ScanTekst + 'Številka - kartoteka:          ' + tblGostiID_OS_DOK.AsString +#13#10;
//              ScanTekst := ScanTekst + 'Številka - skeniranje:         ' + ScanIdDok +#13#10+#13#10;
//            end;
//
//            if (ScanEmso<>'') AND (ScanEmso <> tblGostiEMSO.AsString) then begin
//              ScanTekst := ScanTekst + 'EMSO - kartoteka:              ' + tblGostiEMSO.AsString +#13#10;
//              ScanTekst := ScanTekst + 'EMSO - skeniranje:             ' + ScanEmso +#13#10+#13#10;
//            end;
//
//
//          ScanTekst := ScanTekst +#13#10+#13#10+ 'Potrdi prepis podatkov s skeniranega dokumenta?';
//
//  //        format strings
//          if Application.MessageBox(PChar(ScanTekst),
//                              PChar(PrevedenTekst('Opozorilo')),
//                              MB_ICONINFORMATION+MB_YESNO) = IDYES then begin
//
//  //        if MessageDlg('Podatki s skeniranega dokumenta se razlikujejo s podatki gostove kartoteke. '+#13#10+#13#10+
//  //                      'Potrdi prepis podatkov s skeniranega dokumenta?',mtConfirmation,[mbYes,mbNo],0)=mrYes then begin
//
//            if (ScanIme<>'') AND (ScanIme <> tblGostiIME.AsString) then
//              tblGostiIME.AsString := ScanIme;
//            if (ScanPriim<>'') AND (ScanPriim <> tblGostiPRIIMEK.AsString) then
//              tblGostiPRIIMEK.AsString := ScanPriim;
//            if (ScanNaziv<>'') AND (ScanNaziv <> tblGostiNAZIV.AsString) then
//              tblGostiNAZIV.AsString := ScanNaziv;
//            if (ScanNasUlica<>'') AND (ScanNasUlica <> tblGostiNAS_ULICA.AsString) then
//              tblGostiNAS_ULICA.AsString := ScanNasUlica;
//            if (ScanNasKraj<>'') AND (ScanNasKraj <> tblGostiNAS_KRAJ.AsString) then
//              tblGostiNAS_KRAJ.AsString := ScanNasKraj;
//            if (ScanNasPosta<>'') AND (ScanNasPosta <> tblGostiNAS_POSTA.AsString) then
//              tblGostiNAS_POSTA.AsString := ScanNasPosta;
//            if (ScanDrava<>0) AND (ScanDrava <> tblGostiDrzava_id.AsInteger) then
//              tblGostiDrzava_id.AsInteger := ScanDrava;
//            if (ScanDatRoj<>0) AND (ScanDatRoj <> tblGostiDAT_ROJSTVA.AsDateTime) then
//              tblGostiDAT_ROJSTVA.AsDateTime := ScanDatRoj;
//            if (ScanKrajRoj<>'') AND (ScanKrajRoj <> tblGostiKraj_rojstva.AsString) then
//              tblGostiKraj_rojstva.AsString := ScanKrajRoj;
//            if (ScanSpol<>'') AND (ScanSpol <> tblGostiSPOL.AsString) then
//              tblGostiSPOL.AsString := ScanSpol;
//            if (ScanTipDok<>'') AND (ScanTipDok <> tblGostiTip_os_dok.AsString) then
//              tblGostiTip_os_dok.AsString := ScanTipDok;
//            if (ScanIdDok<>'') AND (ScanIdDok <> tblGostiID_OS_DOK.AsString) then
//              tblGostiID_OS_DOK.AsString := ScanIdDok;
//            if (ScanEmso<>'') AND (ScanEmso <> tblGostiEMSO.AsString) then
//              tblGostiEMSO.AsString := ScanEmso;
//            if (ScanDatDok<>0) AND (ScanDatDok <> tblGostiDAT_VELJ_OS_DOK.AsDateTime) then
//              tblGostiDAT_VELJ_OS_DOK.AsDateTime := ScanDatDok;
//          end;
//
//        end;
//
//      end;
//
//    end;
//  end;



begin
  TimerScan.Enabled := false;

  with dmGosti do begin

    JeScan := false;

    if Lista_ScanDokumentov(Globals.TekociObrat,
                            D_Tip, D_Drava, D_Ime, D_Priim, D_Naziv, D_Naslov,D_Kraj, D_Spol, D_RojKraj, D_IdDok, D_emso,
                            D_RojDat, D_DatIzd, D_DatVelj,
                            Scan_ai) then begin
        dmGosti.ScanAi := Scan_ai;


        ScanIme := dmGosti.PocistiTekst(D_Ime);
        ScanPriim := dmGosti.PocistiTekst(D_Priim);
        ScanNaziv := dmGosti.PocistiTekst(D_Naziv);

        ScanNasUlica := D_Naslov;
        if ((D_Tip = 'PASSPORT') OR (D_Tip = 'P')) AND (D_Kraj='') AND (D_RojKraj<>'') then
          ScanNasKraj := D_RojKraj
        else
          ScanNasKraj := D_Kraj;
        ScanNasPosta := StevilkaPoste(ScanNasKraj);


        if IsNumeric(Trim(D_Drava)) then
          ScanDrava := StrToInt(D_Drava)
        else if Length(D_Drava) = 3 then
          ScanDrava := SifraDrzaveNarod(D_Drava)
        else
          ScanDrava := SifraDrzave(D_Drava);
  //      if (tblGostiDrzava_id.AsInteger=DrzavaDomaci_prm) OR
  //         ((not Prevedi_prm) AND (not PrevediAll_prm) AND (tblGostiDrzava_id.AsInteger=705)) then
  //        tblGostiTip_gost.AsString := 'D'
  //      else
  //        tblGostiTip_gost.AsString := 'T';

        ScanDatRoj := D_RojDat;
        ScanKrajRoj := D_RojKraj;

        if D_Spol = 'M' then
          ScanSpol := 'M'
        else
          ScanSpol := 'Z';


        if PotGostiETURIST_prm <> '' then begin
  //        if (D_Tip = 'PASSPORT') OR (D_Tip = 'P') then
  //          ScanTipDok := '2'
  //        else if tblGostiTip_gost.AsString = 'T' then
  //          ScanTipDok := '27'
  //        else
  //          ScanTipDok := '51';
        end
        else begin
          if (D_Tip = 'PASSPORT') OR (D_Tip = 'P') then begin
            if eTurizem_prm then
              ScanTipDok := 'P'
            else
              ScanTipDok := 'PL';
          end
          else if (D_Tip = 'D') then begin
            if eTurizem_prm then
              ScanTipDok := 'V'
            else
              ScanTipDok := 'VD';
          end
          else begin
            if eTurizem_prm then
              ScanTipDok := 'I'
            else
              ScanTipDok := 'OI';
          end;
        end;

        ScanIdDok := D_IdDok;
        ScanEmso := D_emso;
        ScanDatDok := D_DatVelj;


        podatki1.text:=dmGosti.ScanNaziv;
        Edit1.Text:=dmGosti.ScanPriim;
        Edit2.Text:=dmGosti.ScanIme;
  //                if Recepcija_prm='HIT' then begin
  //                  Podatki2.text:=Naslov + ' - ' +Kraj;
  //                  Podatki3.text:=Dokum;
  //                  Podatki4.text:=Rojen;
  //                end
  //                else begin
        Podatki2.text:=ScanNasUlica;
        Podatki3.text:=ScanNasKraj;
        Podatki4.text:=ScanKrajRoj;
  //                end;
  //                Podatki5.text:=opomba;

  //                Podatki6.ItemIndex := IndexOfSpol(D_Spol);
        Podatki6.ItemIndex := IndexOfSpol(ScanSpol);

        DatRojen := ScanDatRoj;
        Podatki7.text:=FormatDateTime('dd.mm.yyyy',Int(ScanDatRoj));
        Edit3.text:=dmGosti.StarostOsebe(ScanDatRoj);

        Podatki8.text:=IntToStr(ScanDrava);
        Podatki9.text:=Naziv_Drzave(ScanDrava);

        if Podatki9.text='' then
          Podatki8.text := Podatki9.text;

        Podatki10.ItemIndex := IndexOfObjectText(ScanTipDok);
        Podatki11.text:=Trim(ScanIdDok);


  //                PodatkiEnabled(false);

        DrzavaId:=ScanDrava;
        JezikSKId:=0;
        TekociSpol:=ScanSpol;
        TipDokumenta := ScanTipDok;
        IdDokumenta := ScanIdDok;
        NasUlica := ScanNasUlica;
        NasKraj := ScanNasKraj;

        JeScan := true;

        st_gosta := 0;
        OK := false;

        dmsql.query('select GOST_ID from GOST '+
                    ' where NAZIV like '''+Trim(Trim(ScanPriim) + ' ' + Trim(ScanIme))+''''+
                      ' and TIP_OS_DOK = '''+ScanTipDok+''''+
                      ' and ID_OS_DOK = '''+ScanIdDok+'''','DBRECEPC');

        if (not dmsql.Prazno) AND (dmSQL.SQL.RecordCount=1) then begin
//          AND (dmsql.sql.fieldbyname('PRIJAVLJEN').AsString = 'D')
          st_gosta := dmsql.sql.fieldbyname('GOST_ID').AsFloat;
          OK := true;
        end

        else if ListaGostov_regexp_like(Trim(Trim(ScanPriim) + ' ' + Trim(ScanIme)),
                                   st_gosta,NazivG,NaslovG,KrajG,RojenG,OpombaG,drz_id,spo) then
          OK := true;


//        if ListaGostov_regexp_like(Trim(Trim(ScanPriim) + ' ' + Trim(ScanIme)),
//                                   st_gosta,NazivG,NaslovG,KrajG,RojenG,OpombaG,drz_id,spo) then

        if OK then begin
          if PodatkiGosta2(st_gosta,NazivG,PriimekG,ImeG,NaslovG,KrajG,RojenG,OpombaG,drz_id,JS,spo,DokumG,TipDok,IdDok,tel,mail,DatRoj) then begin

            dmPrijave.tblPrijaveGost_id.Value:=st_gosta;

            if SAVA_Tocka_prm AND JeCRM_Gost(st_gosta, Nivo,Stanje) then begin
              dmGosti.ScanNaziv:=NazivG;
              dmGosti.ScanPriim:=PriimekG;
              dmGosti.ScanIme:=ImeG;
            end;

            podatki1.text:=dmGosti.ScanNaziv;
            Edit1.Text:=dmGosti.ScanPriim;
            Edit2.Text:=dmGosti.ScanIme;
      //                if Recepcija_prm='HIT' then begin
      //                  Podatki2.text:=Naslov + ' - ' +Kraj;
      //                  Podatki3.text:=Dokum;
      //                  Podatki4.text:=Rojen;
      //                end
      //                else begin
            Podatki2.text:=ScanNasUlica;
            Podatki3.text:=ScanNasKraj;
            Podatki4.text:=ScanKrajRoj;
      //                end;
      //                Podatki5.text:=opomba;

      //                Podatki6.ItemIndex := IndexOfSpol(D_Spol);
            Podatki6.ItemIndex := IndexOfSpol(ScanSpol);

            DatRojen := ScanDatRoj;
            Podatki7.text:=FormatDateTime('dd.mm.yyyy',Int(ScanDatRoj));
            Edit3.text:=dmGosti.StarostOsebe(ScanDatRoj);

            Podatki8.text:=IntToStr(ScanDrava);
            Podatki9.text:=Naziv_Drzave(ScanDrava);

            if Podatki9.text='' then
              Podatki8.text := Podatki9.text;

            Podatki10.ItemIndex := IndexOfObjectText(ScanTipDok);
            Podatki11.text:=Trim(ScanIdDok);

            DrzavaId:=ScanDrava;
            JezikSKId:=JS;
            TekociSpol:=ScanSpol;
            TipDokumenta := ScanTipDok;
            IdDokumenta := ScanIdDok;


                if AliJeGostPrijavljen then gost:='---'
                else begin
                  gost:=Podatki1.text;
//                  REZERVACIJA_ID.SetFocus;
//                  KontrolirajGostovePodateInRezervacije;

                  PodatkiEnabled(true);
                  if EditScanGosta_prm then
                    DatRojen := 0;

                  if (Recepcija_prm<>'HIT') AND (dmprijave.tblPrijaveGOST_ID.AsFloat<>0) then begin
                    if (not PodatkiGosta_OK) then begin
                      PodatkiEnabled(true);
                      PodatkiG_OK;
                    end
                    else begin
//                      PodatkiEnabled(false);
                      pnlHitriGostExit(self);
                    end;
                  end;

//                  REZERVACIJA_ID.SetFocus;
//                  KontrolirajGostovePodateInRezervacije;
                end;


//            Naziv  :=NazivG;
//            Priimek:=PriimekG;
//            Ime    :=ImeG;
//            drzava_id:=Drz_id;
//            naslov :=NaslovG;
//            kraj   :=KrajG;
//            rojen  :=RojenG;
//            Opomba :=OpombaG;
//            Spol   :=spo;
//            Dokum  :=DokumG;
//            tip_dok:=TipDok;
//            id_dok :=IdDok;
//            Dat_roj:=DatRoj;
//            result:=true;
          end
          else begin
            PodatkiEnabled(true);
            PodatkiG_OK;
          end;
        end
        else begin
          PodatkiEnabled(true);
          DatRojen := 0;
          PodatkiG_OK;
        end;


    end
    else
      TimerScan.Enabled := true;

  end;
end;

procedure TdlgPrijave.LoadOpombe;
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
      STRM_TekociObrat := Globals.TekociObrat;

      if dmPrijave.tblPrijavePRIJAVA_ID.AsInteger > 0 then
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
    if Assigned(frmOpombePrijava) // Definirano v private od forme
      then doRefresh := True
      else doRefresh := False;

    // Naredimo novo instanco forme
    if doRefresh = False then frmOpombePrijava := TfrmROpombe.Create(pnlOpombePrijava);

    // Pripravimo parametre za podatke
    // Ker gre za iz veè razliènih virov uporabimo frmOpombeRezervacije.TOpombeInputIDsList objekt
    frmOpombePrijava.TOpombeInputIDsListClear;


    id := -1;
    if (SifraPogodbe > 0) and (dmPrijave.tblPrijavePRIJAVA_ID.AsInteger > 0)
      then id := SifraPogodbe
      else id := -1;
    if id > 0 then frmOpombePrijava.TOpombeInputIDsListAdd(1, id, 0);  // Parametri za cenik

    id := -1;
    if (dmPrijave.tblPrijaveREZERVACIJA_ID.AsInteger > 0)
      then id := dmPrijave.tblPrijaveREZERVACIJA_ID.AsInteger
      else id := -1;
    if id > 0 then frmOpombePrijava.TOpombeInputIDsListAdd(3, id, 0);  // Parametri za rezervacijo

    id1 := -1;
    if (dmPrijave.tblPrijavePOSTAVKA_ID.AsInteger > 0)
      then id1 := dmPrijave.tblPrijavePOSTAVKA_ID.AsInteger
      else id1 := -1;
    if (id > 0) AND (id1 > 0) then frmOpombePrijava.TOpombeInputIDsListAdd(4, id, id1);  // Parametri za doloèilo

    id := -1;
    if (dmPrijave.tblPrijavePOGODBA_ID.AsInteger > 0)
      then id := dmPrijave.tblPrijavePOGODBA_ID.AsInteger
      else id := -1;
    if id > 0 then frmOpombePrijava.TOpombeInputIDsListAdd(2, id, 0);  // Parametri za pogodbo

    id := -1;
    if (dmPrijave.tblPrijavePRIJAVA_ID.AsInteger >= 0)
      then id := dmPrijave.tblPrijavePRIJAVA_ID.AsInteger
      else id := -1;
    if id >= 0 then frmOpombePrijava.TOpombeInputIDsListAdd(5, id, 0);  // Parametri za prijavo


    id := -1;
    if (dmPrijave.tblPrijaveGOST_ID.AsFloat > 0)
      then id := Trunc(dmPrijave.tblPrijaveGOST_ID.AsFloat)
      else id := -1;
    if id > 0 then frmOpombePrijava.TOpombeInputIDsListAdd(6, id, 0);  // Parametri za gosta


    // Glede na to ali forma že obstaja naredimo refresh ali novi load
    if doRefresh then begin
      OpombeParams.Pogled_ZgoscenPogledPrivzeto := frmOpombePrijava.sbCondensedView.Down;
      frmOpombePrijava.OsveziOpombe(OpombeParams);       // Parametri opomb
    end
    else
      frmOpombePrijava.NaloziOpombe(OpombeParams,       // Parametri opomb
                                             pnlOpombePrijava);  // Panela v katero se bo naložila opomba
//    DebugMsg('NALAGANJE OPOMB');
  end;
end;

procedure TdlgPrijave.PosredujWebCheckInPodatke(pRezervGostAi, pKartAi: Integer;
                                                pIme, pPriimek, pSpol, pTipOsDok, pIdOsDok: string;
                                                pDrzavaId: Integer;
                                                pDatRojstva: TDateTime);
begin
  isPrijavaIzRoomingListe := True;
  rmRezervGostAi := pRezervGostAi;
  rmIme := pIme;
  rmPriimek := pPriimek;
  rmSpol := pSpol;
  rmTipOsDok := pTipOsDok;
  rmIdOsDok := pIdOsDok;
  rmDrzavaId := pDrzavaId;
  rmDatRojstva := pDatRojstva;
  IzbranKart_ai := pKartAi;
end;

end.


