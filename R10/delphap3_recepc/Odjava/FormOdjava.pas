unit FormOdjava;

interface

uses
  SysUtils, Windows, Variants, Messages, Classes, Graphics, Controls, StdCtrls,
  Forms, DBCtrls, DB, DBGrids, Grids, Mask, ExtCtrls, ComCtrls, Menus, Buttons,
  Wwdatsrc, wwdblook, Dialogs, cxGraphics, cxLookAndFeels,
  cxLookAndFeelPainters, cxControls, cxContainer, cxEdit, cxDBEdit, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, cxCalendar, cxButtons, FloatingWindow,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  cxDBData, cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, KasaTiskalnik, System.Actions,
  Vcl.ActnList, Vcl.CategoryButtons, Vcl.WinXCtrls,
  FormROpombe, DataROpomba, cxLabel, cxCheckBox;

//{$DEFINE HIT_GOST}

type
  TfrmOdjava = class(TForm)
    StatusBar1: TStatusBar;
    pnlGlava: TPanel;
    DBEditRACUN_ID: TDBEdit;
    Label2: TLabel;
    DBEditPRIJAVA_ID: TDBEdit;
    Label3: TLabel;
    DBEditDATUM_OD: TDBEdit;
    Label4: TLabel;
    DBEditDATUM_DO: TDBEdit;
    ScrolVsebina: TScrollBox;
    pnlStoritve: TPanel;
    MenuRacuni: TMainMenu;
    SestavaRacuna: TMenuItem;
    StornoRacuna: TMenuItem;
    Posobi1: TMenuItem;
    ObdelavaRacuna: TMenuItem;
    Poimenugosta1: TMenuItem;
    pnlGumbi: TPanel;
    Label13: TLabel;
    Label19: TLabel;
    Label21: TLabel;
    Label22: TLabel;
    DBEditImeGosta: TDBEdit;
    DBEditSoba: TDBEdit;
    DBEditBivaOd: TDBEdit;
    DBEditBivaDo: TDBEdit;
    EditZapored: TEdit;
    EditSoba: TEdit;
    Predpl_PoSobi: TMenuItem;
    Predpl_PoGostu: TMenuItem;
    N1: TMenuItem;
    N2: TMenuItem;
    ProstiHotel_soba: TMenuItem;
    ProstiZunanji: TMenuItem;
    ProstiHotel_gost: TMenuItem;
    N3: TMenuItem;
    Deljeni_poSobi: TMenuItem;
    Deljeni_poGostu: TMenuItem;
    Potevilkirauna1: TMenuItem;
    Poimenugosta2: TMenuItem;
    N4: TMenuItem;
    Osveitevraunov1: TMenuItem;
    Odjavagosta1: TMenuItem;
    N5: TMenuItem;
    OpisR_D: TDBEdit;
    Raunivmirovanju1: TMenuItem;
    N6: TMenuItem;
    Raunivmirovanju2: TMenuItem;
    DBTextOpisGosta: TDBText;
    Automatskaodjava1: TMenuItem;
    Dananjirauni1: TMenuItem;
    DBTextSkupina: TDBText;
    DBTextOpombaGosta: TDBText;
    Samodejnaodjavaagencij1: TMenuItem;
    N7: TMenuItem;
    Plailoposameznestoritve1: TMenuItem;
    Posameznestoritvepogostu1: TMenuItem;
    Predplailadeljeniposobi1: TMenuItem;
    Predplailadeljenipogostu1: TMenuItem;
    N8: TMenuItem;
    Odjavagostainprenos1: TMenuItem;
    DBEdit2: TDBEdit;
    Stornijanjerauna1: TMenuItem;
    Spremembaplaila1: TMenuItem;
    N9: TMenuItem;
    Prostiraunpogostu1: TMenuItem;
    PrenosraunovRETA1: TMenuItem;
    N10: TMenuItem;
    Storniranjezakljuenegarauna1: TMenuItem;
    Saodejnasestavapavalov1: TMenuItem;
    N11: TMenuItem;
    Paval1: TMenuItem;
    Samodejnasestavastacionarjev1: TMenuItem;
    tocke: TFDStoredProc;
    pnlPZ: TPanel;
    lbl_R: TLabel;
    lbl_R_vr: TLabel;
    lbl_K: TLabel;
    lbl_K_vr: TLabel;
    tocke_kor: TFDStoredProc;
    N12: TMenuItem;
    GostispodanoKK1: TMenuItem;
    lblBallyStat: TLabel;
    pnl_VKR: TROS_L_okno;
    Panel1: TPanel;
    btn_zapripaketinfo: TcxButton;
    Panel8: TPanel;
    Label27: TLabel;
    cxDBDateEdit1: TcxDBDateEdit;
    Label28: TLabel;
    cxDBTextEdit1: TcxDBTextEdit;
    Label29: TLabel;
    cxDBTextEdit2: TcxDBTextEdit;
    Label30: TLabel;
    cxDBTextEdit3: TcxDBTextEdit;
    SV: TSplitView;
    catMenuItems: TCategoryButtons;
    ActionList1: TActionList;
    actPosobi: TAction;
    actPoimenugosta: TAction;
    actClose: TAction;
    actPredpl_PoSobi: TAction;
    actPredpl_PoGostu: TAction;
    actDeljeni_poSobi: TAction;
    actDeljeni_poGostu: TAction;
    actPredplaciladeljeniposobi: TAction;
    actPredplailadeljenipogostu: TAction;
    actOdjavagostainprenos: TAction;
    actOdjavagosta: TAction;
    actAutomatskaodjava: TAction;
    actSamodejnaodjavaagencij: TAction;
    actPlaciloposameznestoritve: TAction;
    actPosameznestoritvepogostu: TAction;
    actProstiHotel_soba: TAction;
    actProstiHotel_gost: TAction;
    actProstiZunanji: TAction;
    actSamodejnasestavapavsalov: TAction;
    actSamodejnasestavastacionarjev: TAction;
    actPavsal: TAction;
    actProstiracunpogostu: TAction;
    actStornijanjeracuna: TAction;
    actSpremembaplacila: TAction;
    actStorniranjezakljucenegaracuna: TAction;
    actOPostevilkiracuna: TAction;
    actOPoimenugosta: TAction;
    actODanasnjiracuni: TAction;
    actORacunivmirovanju1: TAction;
    actORacunivmirovanju2: TAction;
    actOOsvezitevracunov: TAction;
    actOPrenosraunovRETA1: TAction;
    actOGostispodanoKK: TAction;
    pnlMain: TPanel;
    pnlGridHeader: TPanel;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    lblDatum: TLabel;
    GPGumbi: TGridPanel;
    btnEscape: TSpeedButton;
    btnDevizF: TSpeedButton;
    btnPTT: TSpeedButton;
    btnPrijave: TSpeedButton;
    btnZapored: TSpeedButton;
    btnPlacila: TSpeedButton;
    btnIzpis: TSpeedButton;
    btnDelitev: TSpeedButton;
    btnNosilec: TSpeedButton;
    btnPreracun: TSpeedButton;
    btnInfo: TSpeedButton;
    btnUpd_SG: TSpeedButton;
    cbObrat: TComboBox;
    btnLyoness: TSpeedButton;
    btnOpomba: TSpeedButton;
    btnMirovanje: TSpeedButton;
    btnRacuniSobe: TBitBtn;
    SpeedButton3: TSpeedButton;
    SpeedButton5: TSpeedButton;
    btnRazdeliRac: TSpeedButton;
    btn_Opomba: TSpeedButton;
    btnVKR: TSpeedButton;
    btnInfo1: TSpeedButton;
    btnUpd_TG: TSpeedButton;
    GPStoritve: TGridPanel;
    pnlPreklop: TPanel;
    btnRacun_1: TSpeedButton;
    btnRacun_2: TSpeedButton;
    pnlKor_CRM: TPanel;
    btnKoristiPZ: TSpeedButton;
    btnZmanjsajPZ: TSpeedButton;
    pnlPopusti: TPanel;
    Label5: TLabel;
    Label6: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label7: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label20: TLabel;
    DBEditPOPUST_ID_1: TDBEdit;
    DBEditPROC_POP_1: TDBEdit;
    DBEditZNES_POP_1: TDBEdit;
    DBEditPOPUST_ID_2: TDBEdit;
    DBEditPROC_POP_2: TDBEdit;
    DBEditZNES_POP_2: TDBEdit;
    DBEditPOPUST_ID_3: TDBEdit;
    DBEditPROC_POP_3: TDBEdit;
    DBEditZNES_POP_3: TDBEdit;
    DBEditPOPUST_ID_4: TDBEdit;
    DBEditPROC_POP_4: TDBEdit;
    DBEditZNES_POP_4: TDBEdit;
    DBEditVmesZn_Pop_1: TDBEdit;
    DBEditVmesZn_Pop_2: TDBEdit;
    DBEditVmesZn_Pop_3: TDBEdit;
    DBEditVmesZn_Pop_4: TDBEdit;
    DBLookupComboBox1: TwwDBLookupCombo;
    DBLookupComboBox2: TwwDBLookupCombo;
    DBLookupComboBox3: TwwDBLookupCombo;
    DBLookupComboBox4: TwwDBLookupCombo;
    DBEditSkupajStoritve: TDBEdit;
    grdStoritev: TDBGrid;
    pnlRekapitulacija: TPanel;
    Label1: TLabel;
    Label12: TLabel;
    Label14: TLabel;
    dbDolg: TDBEdit;
    DBEditSTARI_DOLG: TDBEdit;
    DBEditZNES_RAC: TDBEdit;
    DeviznaVrednost: TEdit;
    pnlOpomba: TPanel;
    Label23: TLabel;
    edOpomba: TDBMemo;
    Splitter1: TSplitter;
    pnlOpombeRacun: TPanel;
    Label24: TLabel;
    edVR_BB: TEdit;
    Label25: TLabel;
    edN_VR_BB: TEdit;
    sqlVR_BB: TFDQuery;
    sqlVR_BBVR: TFloatField;
    sqlVR_BBN_VR: TFloatField;
    pnl_avans: TROS_L_okno;
    Label26: TLabel;
    Panel2: TPanel;
    BtnOK: TBitBtn;
    BtnCancel: TBitBtn;
    edAvans: TcxTextEdit;
    TekstAvans: TcxLabel;
    btnAvansi: TSpeedButton;
    DBEdit1: TDBEdit;
    cbMultiCRM: TcxDBCheckBox;
    cbZmenjajCRM: TcxCheckBox;
    procedure actAutomatskaodjavaExecute(Sender: TObject);
    procedure actCloseExecute(Sender: TObject);
    procedure actDeljeni_poGostuExecute(Sender: TObject);
    procedure actDeljeni_poSobiExecute(Sender: TObject);
    procedure actODanasnjiracuniExecute(Sender: TObject);
    procedure actOdjavagostaExecute(Sender: TObject);
    procedure actOdjavagostainprenosExecute(Sender: TObject);
    procedure actOGostispodanoKKExecute(Sender: TObject);
    procedure actOPoimenugostaExecute(Sender: TObject);
    procedure actOPostevilkiracunaExecute(Sender: TObject);
    procedure actOPrenosraunovRETA1Execute(Sender: TObject);
    procedure actORacunivmirovanju1Execute(Sender: TObject);
    procedure actORacunivmirovanju2Execute(Sender: TObject);
    procedure actPavsalExecute(Sender: TObject);
    procedure actPlaciloposameznestoritveExecute(Sender: TObject);
    procedure actPoimenugostaExecute(Sender: TObject);
    procedure actPosameznestoritvepogostuExecute(Sender: TObject);
    procedure actPosobiExecute(Sender: TObject);
    procedure actPredplaciladeljeniposobiExecute(Sender: TObject);
    procedure actPredplailadeljenipogostuExecute(Sender: TObject);
    procedure actPredpl_PoGostuExecute(Sender: TObject);
    procedure actPredpl_PoSobiExecute(Sender: TObject);
    procedure actProstiHotel_gostExecute(Sender: TObject);
    procedure actProstiHotel_sobaExecute(Sender: TObject);
    procedure actProstiracunpogostuExecute(Sender: TObject);
    procedure actProstiZunanjiExecute(Sender: TObject);
    procedure actSamodejnaodjavaagencijExecute(Sender: TObject);
    procedure actSamodejnasestavapavsalovExecute(Sender: TObject);
    procedure actSamodejnasestavastacionarjevExecute(Sender: TObject);
    procedure actSpremembaplacilaExecute(Sender: TObject);
    procedure actStornijanjeracunaExecute(Sender: TObject);
    procedure actStorniranjezakljucenegaracunaExecute(Sender: TObject);
    procedure IzpisiInZakljuciRacun(Sender: TObject; ID_oper : byte; pozor : boolean);
    procedure pnlRacunKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormActivate(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure cbObratChange(Sender: TObject);
    procedure btnIzpisClick(Sender: TObject);
    procedure DBEditDATUM_DOExit(Sender: TObject);
    procedure DBEditPRIJAVA_IDExit(Sender: TObject);
    procedure DBEditDATUM_DOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnPlacilaClick(Sender: TObject);
    procedure grdStoritevEnter(Sender: TObject);
    procedure KontrolaPopusta_1(Sender: TObject);
    procedure KontrolaPopusta_2(Sender: TObject);
    procedure KontrolaPopusta_3(Sender: TObject);
    procedure KontrolaPopusta_4(Sender: TObject);
    procedure KontrolaProcenta_1(Sender: TObject);
    procedure KontrolaProcenta_2(Sender: TObject);
    procedure KontrolaProcenta_3(Sender: TObject);
    procedure KontrolaProcenta_4(Sender: TObject);
    procedure KontrolaZnesekPop_1(Sender: TObject);
    procedure KontrolaZnesekPop_2(Sender: TObject);
    procedure KontrolaZnesekPop_3(Sender: TObject);
    procedure KontrolaZnesekPop_4(Sender: TObject);
    procedure btnZaporedClick(Sender: TObject);
    procedure PostaviZaporednostRacuna(Sender: TObject);
    procedure PrikaziZaporednostRacuna(Sender: TObject);
    procedure OsveziZaporednostRacuna(Sender: TObject);
    procedure EditSobaExit(Sender: TObject);
    procedure StornoRacunaClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure btnRacun_1Click(Sender: TObject);
    procedure btnRacun_2Click(Sender: TObject);
    procedure grdStoritevDblClick(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure btnNosilecClick(Sender: TObject);
    procedure btnDelitevClick(Sender: TObject);
    procedure btnPrijaveClick(Sender: TObject);
    procedure btnPreracunClick(Sender: TObject);
    procedure btnPTTClick(Sender: TObject);
    procedure DBEditPOPUST_ID_1Enter(Sender: TObject);
    procedure DBEditPOPUST_ID_2Enter(Sender: TObject);
    procedure DBEditPOPUST_ID_3Enter(Sender: TObject);
    procedure DBEditPOPUST_ID_4Enter(Sender: TObject);
    procedure btnMirovanjeClick(Sender: TObject);
    procedure btnInfoClick(Sender: TObject);
    procedure btnCloseClick(Sender: TObject);
    procedure btnInfo1Click(Sender: TObject);
    procedure dbDolgChange(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnUpd_TGClick(Sender: TObject);
    procedure btnUpd_SGClick(Sender: TObject);
    procedure btnOpombaClick(Sender: TObject);
    procedure edOpombaExit(Sender: TObject);
    procedure btnRazdeliRacClick(Sender: TObject);
    procedure btnDevizFClick(Sender: TObject);
    procedure btnEscapeClick(Sender: TObject);
    procedure btnRacuniSobeClick(Sender: TObject);
    procedure SpeedButton5Click(Sender: TObject);
    procedure btnKoristiPZClick(Sender: TObject);
    procedure grdStoritevDrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure btnZmanjsajPZClick(Sender: TObject);
    procedure btnLyonessClick(Sender: TObject);
    procedure SpeedButton3Click(Sender: TObject);
    procedure btn_zapripaketinfoClick(Sender: TObject);
    procedure btnVKRClick(Sender: TObject);
    procedure pnl_VKRShow(Sender: TObject);
    procedure btn_OpombaClick(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure pnl_avansShow(Sender: TObject);
    procedure BtnOKClick(Sender: TObject);
    procedure BtnCancelClick(Sender: TObject);
    procedure edAvansExit(Sender: TObject);
    procedure btnAvansiClick(Sender: TObject);
    procedure cbMultiCRMPropertiesChange(Sender: TObject);
    procedure cbZmenjajCRMPropertiesChange(Sender: TObject);
  private
    { private declarations }
    PopustOld : LongInt;
    SobaDirekt : Integer;
    GostDirekt : double;
    OperacDirekt : Integer;
    IzhodDirekt : boolean;
    V_mirovanje : boolean;
    DolgJeOdprt : boolean;
    StGostovOdhod : Integer;
    ListaGostovOdhod: TStringList;

    StRezervAvans : Integer;

    ZnesPop1_OK,ZnesPop2_OK,ZnesPop3_OK,ZnesPop4_OK,ZnesPopCRM_OK : boolean;

    function VrednostPopustaStoritve(filterInt,Obracun : boolean) : double;
    function PrekinitevObdelave:Boolean;
    procedure PostaviBurgerMenu;
    procedure ObdelavaRacunivmirovanjuPostevilki;
    procedure ObdelavaRacunivmirovanjuPoimenu;
    procedure ObdelavaRacunaDanasnjiracuni;
    procedure ObdelavaRacunuPoimenugosta;
    procedure ObdelavaRacunaPoStevilki;
    procedure Storniranjezakljucenegaracuna;
    procedure Spremembaplacila;
    procedure StorniranjeRacuna;
    procedure ProstiZunanjiRacun;
    procedure Samodejnaodjavaagencij;
    procedure Automatskaodjava;
    procedure Odjavagostainprenos;
    function ListaPrazna : boolean;
    procedure PostaviSkupneVrednosti;
    function ZneskovniPopustOK(Vrsta : Integer; Pozor : boolean) : boolean;
    procedure Postavi_I_ti_Popust(I,P_id : integer;P_proc,P_znes : Double; pristej : boolean);
    procedure Pocisti_I_ti_Popust(I : integer);
    procedure KontrolirajPopustTipaGosta;
    procedure ObdelajVsebinoRacuna(Pozor, Auto : boolean);
    procedure SproziMirovanje;
    procedure OdpriOpombo;
    function OpombaRacuna_OK : boolean;
    procedure OdjaviPrijavo(Prijava : LongInt; Datum_do : TDateTime; Odjavi : boolean);
    function MaxProcentOK(Status : integer) : boolean;
    procedure KontrolirajChipKart;
    procedure KontrolirajKopalniPlasc;
    procedure KontrolaZneskovnihPopustov;
    function KoncnaKontrolaZneskovnihPopustov : boolean;
    procedure PreveriDevizniRacun;
    procedure PomocZneskovniPopust(Iti : byte);
    function OpombaStornoJeOK : boolean;
    procedure DnevniStorno_ProtiKnjizba(Rac_id, Rac_zap, Rac_NewZap : LongInt);
    procedure Storno_ProtiKnjizba(Rac_id, Rac_zap : LongInt);

    function SpremeniGostaTipKartPrijOK(Prijava : LongInt;
                                        Tip_K : string) : boolean;
    function SpremeniSeznamGostovTipKartPrijOK(Prijava,Racun,TipGost : LongInt; Datum_do : TDateTime) : boolean;
    function StornoGostaTipKartPrijOK(Prijava : LongInt; TipGost : Integer) : boolean;

    function ObstajaInObdelajRacunToReta : boolean;
    procedure SamodejnaSestavaRac_pogodba(PogStatus : string);
    procedure PreveriKoristi_CRM(init : boolean);
    procedure ObdelajKoristiCRM(Gor_dol : integer);

    procedure PoisciBallyGosta(Operac : byte);


    function PodatkiVKR_OK(Fokus:boolean) : boolean;

    var frmOpombeRacun: TfrmROpombe;
    procedure LoadOpombe;

    procedure RocniVpisAvansa;

  public
    { public declarations }
    ListaRacAktiv : boolean;
    procedure DirektnaOdjavaSobe(Soba : Integer; Gost : double);
    procedure DirektniProstiSobe(Soba : Integer; Gost : double);
    procedure DirektnoPosameznaStorSobe(Soba : Integer; Gost : double);
    procedure DirektnoDeljeniSobe(Soba : Integer; Gost : double);
    procedure DirektnoInfoRacunSobe(Soba : Integer; Gost : double; Individ : boolean);
    procedure ObdelajPlacilo_Popust(PlacPopust_id : LongInt; Vrednost : Double);
    procedure PobrisiPlacilo_Popust(PlacPopust_id : LongInt);
    procedure SpremeniPlacilo_Popust(PlacPopust_id : LongInt; Vrednost : Double);
    procedure OdpriVsebinoRacuna(Racun,Zapored  : LongInt);
    function OdpriVsebino_Napitnina(Racun,Zapored  : LongInt) : boolean;
    procedure PostaviPodatkeRacuna;
    procedure PostaviDostopPopustov;
    procedure KopirajZapis(Query : TFDQuery);
  end;

var
  frmOdjava: TfrmOdjava;
  Tiskalnik : TTiskalnik;


implementation

{$R *.DFM}

uses
  IniFiles, {$IFDEF HIT_GOST}
  HITosebe_API, {$ENDIF}
  UnitListeREC, FormIzbiraStoritev, UnitKonvertSQL, DataReta, FormZnekPopust, 
  FormRacunToReta, RecpWord, DataKartPrij, DialogPrijave, UnitPrivilegiji,
  FormListaGostov, UnitPrevod, FormListaRacunov, FormQR_Potrdilo, 
  FormOpombeCrmGost, RecpGlob, FormOpomba, FormBallyGost, FormBallyPriloga, 
  DataWIFI, DataAIOsnovaSeqRCP, StrFunc, FormOpraviTiskanje, {DataOpombe, DialogOpombe,}
  DataKronologija, DataOdjava, FormNosilec, FormPlacila, Appglob,global_params,
  DataSQL, DataStor_Cenik, DataAI_Rac, FormIzpisRac_U, DataCheckPTT, BazeROS,
  FormDelitev, FormIzbiraBox, FormDodajStoritev, DataTecaji, FormImpulzi,
  DataPartner, FormIzbiraRacuna,OdjavaGlob,FormIzpisRac_IT,FormIzpisDeliRac_U,
  DataProstori,FormPovezave,FormGostjeVSobi, FormNeplacaneDS, UmBills,
  DataGosti, DialogPalisada, FormSQL, FormStylesRcp, FormNapitnina,
  ICE5500EcrMain, FormRacunWS;

{----------------------------------------------------------}

function JeStoritevBon(VS, S_id : integer) : boolean;
begin
  Result := DarilniBonDLL_prm AND {BonDLL_aktiv AND}
            (VS = dodatne) AND ((S_id=StorId_BonDZ_prm) OR (S_id=StorId_BonDNZ_prm) OR (S_id=StorId_BonWEB_prm));
end;

function JeStoritevWlan(VS, S_id, WL_id : integer) : boolean;
begin
  Result := false;

  if IzpisWLAN_Potr_prm AND WLAN_DLL_prm AND (WL_id<>0) then begin
    Result := true;

        {
  dmsql.query('SELECT CAS_NORM FROM STORITEV WHERE VRSTA_STORITVE='+inttostr(Vrsta)+
              ' AND STORITEV_ID='+inttostr(Storitev),'dbRecepc');
  if not dmsql.Prazno then
    Result:=dmSQL.sql.fieldbyname('CAS_NORM').AsInteger > 1;
        }



  end;
end;

procedure BrisiBon(bon_id : string; Znesek : double; ID : byte);
begin
  try
    if not DarilniBonBrezDLL_prm then begin

      if not BonDLL_aktiv then
        BonDLL_aktiv := InitBonDLL;

      Fstornobon(StrToInt(bon_id));
    end
    else begin
      BonStorno(StrToInt(bon_id));
    end;

    with frmOdjava,dmOdjava do
      if ID=0 then
        dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                         'BRISANJE DARILNI BON - R:'+
                         IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                         IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                         ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                         ' - '  +ImeGosta_1+
                         ' - BON:'+bon_id+'  '+
                         FormatFloat('###,###,##0.00',Znesek))
      else
        dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                         'STORNO DARILNI BON - R:'+
                         IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                         IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                         ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                         ' - '  +ImeGosta_1+
                         ' - BON:'+bon_id+'  '+
                         FormatFloat('###,###,##0.00',Znesek));
  except
  end;
end;

procedure PostaviVidnostPZ;
var Nivo : string;
    Stanje : double;
begin
  with frmOdjava do begin
    SpeedButton5.Visible := SAVA_Tocka_prm AND (dmOdjava.tblRacuni['JeCRM'] = 1) AND (dmOdjava.tblRacuniGOST_ID.AsFloat<>0);
    pnlPZ.Visible := SpeedButton5.Visible;
    if pnlPZ.Visible then begin
      JeCRM_Gost(dmOdjava.tblRacuniGOST_ID.AsFloat, Nivo, Stanje);
      lbl_R_vr.Caption := Nivo;
      lbl_K_vr.Caption := FormatFloat('##,###,##0.00', Stanje);
    end;
  end;
end;


procedure PostaviGumbe(dostop : boolean);
begin
  with frmOdjava do begin
    btnEscape.Enabled := dostop;
    btnDevizF.Enabled := dostop AND ((not ReadOnly) OR StornoPlacila OR (dmOdjava.tblRacuniSTATUS.AsInteger=4)) AND
                                    dmOdjava.DeviznaCena AND (dmOdjava.tblRacuniTIP_PLACILO_ID.AsInteger=1);
    if DobavnicaJeFakt_prm AND (dmOdjava.tblRacuni['TIP_PLACILO_ID']=1) then begin
      if dmOdjava.tblRacuni['VRSTA_PROMETA_ID']=1 then
        OpisR_D.Font.Color := clBlue
      else
        OpisR_D.Font.Color := clGreen;
    end
    else
      OpisR_D.Font.Color := clWindowText;

    btnPTT.Enabled := dostop;
    btnPrijave.Enabled := dostop;

    if Bally_prm AND dostop AND (dmOdjava.tblRacuniSTATUS.AsInteger = 0) then begin
      if (not btnZapored.Enabled) AND (dmOdjava.BallyGost_id<>0) then
        btnZapored.Enabled := false
      else
        btnZapored.Enabled := true;
    end
    else
      btnZapored.Enabled := dostop AND (dmOdjava.tblRacuniSTATUS.AsInteger = 0);

    if btnZapored.Enabled then begin
      if (dmOdjava.Hotelski_prosti = 1) {AND (dmOdjava.TipRacuna = 1)} then
        btnZapored.Enabled := false;

      if dmOdjava.PosameznaStoritev then
        btnZapored.Enabled := false;

      if dmOdjava.BlokadaNPL then
        btnZapored.Enabled := false;

      if (dmOdjava.tblRacuni['DATUM_DO']<Date) AND (dmOdjava.tblRacuni['DATUM_DO'] < Trunc(DatumZadnjegaObracuna(dmOdjava.TekociObrat))) then
        btnZapored.Enabled := false;
    end;

    if btnZapored.Enabled AND dmOdjava.Deljeni AND ((not btnRacun_1.Enabled) OR (not btnRacun_2.Enabled)) then
      btnZapored.Enabled := false;


    btnPlacila.Enabled := dostop;
    btnIzpis.Enabled := dostop AND ((not ReadOnly) OR StornoPlacila OR (dmOdjava.tblRacuniSTATUS.AsInteger=4) OR PonovniIzpisOK_prm);
    btnDelitev.Enabled := false;
//    btnDelitev.Enabled := dostop AND (DelitevRacuna_prm OR (Recepcija_prm='GARNI')OR(Recepcija_prm='GOLF')OR(Recepcija_prm='BLED_GHT')OR(Recepcija_prm='HIT')OR(Recepcija_prm='LARIX'));
    btnNosilec.Enabled := dostop;
    btnPreracun.Enabled := dostop;
//    btnInfo.Enabled := dostop AND btnInfo.Visible AND
//                                  ((dmOdjava.tblRacuniSTATUS.AsInteger = 0) OR
//                                   (dmOdjava.tblRacuniSTATUS.AsInteger = 4));
    btnInfo.Enabled := dostop AND btnInfo.Visible AND
                                  (dmOdjava.tblRacuniHOTEL_PROST.AsInteger<>2) AND
                                  ((dmOdjava.tblRacuniSTATUS.AsInteger = 0) OR
                                   (dmOdjava.tblRacuniSTATUS.AsInteger = 4));
    btnInfo1.Enabled := dostop AND btnInfo1.Visible AND
                                   (dmOdjava.tblRacuniHOTEL_PROST.AsInteger<>2) AND
                                   ((dmOdjava.tblRacuniSTATUS.AsInteger = 0) OR
                                    (dmOdjava.tblRacuniSTATUS.AsInteger = 4));
    btnUpd_TG.Enabled := dostop AND btnUpd_TG.Visible;
    btnUpd_SG.Enabled := dostop AND btnUpd_SG.Visible;
    btnLyoness.Enabled := dostop AND btnLyoness.Visible;
    btnVKR.Enabled := dostop AND Glob_VKR;
    btnAvansi.Enabled := dostop AND Glob_RocniAvans;
    btnOpomba.Enabled := dostop AND btnOpomba.Visible;
    btn_Opomba.Enabled := dostop AND btn_Opomba.Visible;
    btnRacuniSobe.Enabled := dostop AND btnRacuniSobe.Visible;
    btnMirovanje.Enabled := dostop AND (dmOdjava.tblRacuniSTATUS.AsInteger = 0) AND Mirovanje_prm {btnMirovanje.Visible};
    SpeedButton3.Enabled := dostop AND SpeedButton3.Visible;

    if Mirovanje_prm then begin
      btnMirovanje.Visible := dmOdjava.tblRacuniSTATUS.AsInteger <> 4;
      btnRazdeliRac.Visible := dmOdjava.tblRacuniSTATUS.AsInteger = 4;
      btnRazdeliRac.Enabled := btnRazdeliRac.Visible AND (not dmOdjava.Deljeni);
    end
    else begin
      btnMirovanje.Visible := false;
      btnRazdeliRac.Visible := false;
    end;

    PostaviVidnostPZ;
  end;
end;

procedure AktivirajMenu;
begin
{  if BonDLL_aktiv then begin
    try
      fdeinit;
      freelibrary(nit);
    except
    end;
  end;
  BonDLL_aktiv := false;}

  frmOdjava.pnl_VKR.visible := false;
  frmOdjava.pnl_avans.Visible := false;

  PrazenRacun := false;


  IzvediPreracun(false);
  {if Oracle AND dmBazeROS.dbRecepcija.InTransaction then
    dmBazeROS.dbRecepcija.Commit;}

  if (dmOdjava.tblRacuni.State = dsEdit) OR (dmOdjava.tblRacuni.State = dsInsert) then
    dmOdjava.tblRacuni.Cancel;
  dmOdjava.tblRacuni.Insert;
  dmOdjava.tblRacuniPOPUST_ID_1.ReadOnly := false;
  dmOdjava.tblRacuniPOPUST_ID_2.ReadOnly := false;
  dmOdjava.tblRacuniPOPUST_ID_3.ReadOnly := false;
  dmOdjava.tblRacuniPOPUST_ID_4.ReadOnly := false;
  dmOdjava.tblRacuniPROC_POPUST_1.ReadOnly := false;
  dmOdjava.tblRacuniPROC_POPUST_2.ReadOnly := false;
  dmOdjava.tblRacuniPROC_POPUST_3.ReadOnly := false;
  dmOdjava.tblRacuniPROC_POPUST_4.ReadOnly := false;
  dmOdjava.tblRacuniZNESEK_POPUST_1.ReadOnly := false;
  dmOdjava.tblRacuniZNESEK_POPUST_2.ReadOnly := false;
  dmOdjava.tblRacuniZNESEK_POPUST_3.ReadOnly := false;
  dmOdjava.tblRacuniZNESEK_POPUST_4.ReadOnly := false;

  {dmOdjava.tblRacuni.Append;}
  dmOdjava.tblRacuni_stor.Close;

  if Auto_TT_prm AND CheckVkljucenaTT_R_prm then
    dmOdjava.sqlTaksa.Close;

  IzvediPreracun(true);
  with frmOdjava,dmOdjava do begin
    PrviRacun := false;
    PrvicDeljeni := false;
    ZaporedniRacun := 0;
    TipRacuna := -1;
    PrikaziZaporednostRacuna(frmOdjava);
// marjan - igor menu zaklenemo
    SestavaRacuna.Enabled := true;
    StornoRacuna.Enabled := true;
    ObdelavaRacuna.Enabled := true;
    cbObrat.Enabled := true;

    pnlGlava.Enabled := false;
    ScrolVsebina.Enabled := false;

    PostaviGumbe(false);

    EditSoba.Visible := false;
    EditSoba.Text := '0';
    Sostanovalci := false;
    Sostanovalci_odj := false;
    StSkupine := 0;
    StPlacnik := 0;
    StPogodbe := 0;
    StRezerv := 0;
    StDolocila := 0;
    Nosilec := 0;
    DelovniNalogPog := 0;
    ProvizijaPog := -1;
    Provizija_BN_Pog := 0;
    Dni_gostov := 0;
    AutoOdjava := false;
    V_mirovanje := false;
    PopustOld := 0;

    AutoInfoRacun := false;
    PosameznaStoritev := false;
    BlokadaNPL := false;
    Predplacilo := false;
    Hotelski_prosti := 0;
    Deljeni := false;
    Pavsal := false;
    OdjaviGosta := false;
    OdjavaInPrenos := false;
    ReadOnly := false;
    StornoPlacila := false;
    VpogledRacuna := false;

    dmOdjava.ImeGosta_1 := '';
    dmOdjava.ImeGosta_2 := '';
    frmNosilec.edtImeGosta_1.Text := '';
    frmNosilec.edtImeGosta_2.Text := '';
    frmNosilec.edtPlacnik_1.Text := '';
    frmNosilec.edtPlacnik_2.Text := '';
    frmNosilec.edtPlacnik_3.Text := '';
    frmNosilec.edtPlacnik_4.Text := '';

    dmOdjava.SkupajStoritve := 0;
    dmOdjava.SkupajPlacila := 0;
    dmOdjava.ZnesekBonus := 0;
    dmOdjava.PlacBrezPop := false;

    DeviznaVrednost.Visible := false;
    DeviznaCena := false;
    PrikazDeviznaCena := false;
    Valuta_id := 0;
    Valuta_id_osn := 0;
    OznakaValute := '';
    Tecaj := 1;

    if PrenosEuro_prm then
      with TIniFile.Create(IniFileName) do begin
        VodilnaValuta_prm    := ReadInteger('PARAMETRI','VODILNA VALUTA', 978);
        TekocaValuta         := VodilnaValuta_prm;
        SIT_str              := ReadString('PARAMETRI','OZNAKA VALUTE','EUR');
        EuroAktiven_prm      := ReadBool('PARAMETRI','EuroAktiven',true);
      end;

    {CurrZavezanec := 99;}

    KolikoPTT := 0;
    VredPTT := 0;

    StGostovOdhod := 0;

    JeReprezentanca := false;

    pnlPreklop.Visible := false;
    grdStoritev.Options := grdStoritev.Options - [dgMultiSelect] {+ [dgRowSelect]};

    pnlKor_CRM.Visible := false;
    btnKoristiPZ.Visible := false;
    btnZmanjsajPZ.Visible := false;
    cbMultiCRM.Visible := false;
    cbZmenjajCRM.Visible := false;
    cbZmenjajCRM.Checked := false;
    SetLength(CrmGosti, 0);
    KoristiCRM := false;
    CRM_Stanje := 0;
    CRM_Vred_obr := 0;
    CRM_VrKoristi_all := 0;
    CRM_VrPopust_all := 0;

    dmOdjava.BallyGost_id := 0;
    dmOdjava.BallyGost_id_Old := 0;
    lblBallyStat.Caption := '';
    dmOdjava.sqlSlikaGosta.Close;
    if Bally_prm then begin
      frmPlacila.btnKlubK.Enabled := true;
      frmPlacila.btnBonUgod.Enabled := true;
    end;

//Igor TB
    dmOdjava.tblgostiTB1.Active:=false;
    dmOdjava.tblgostiTB2.Active:=false;


    LoadOpombe;

    if ListaRacAktiv then
       frmListaRacunov.Show;

    if IzhodDirekt then
      frmOdjava.Close;
  end;
end;

procedure AktivirajGlavoRacuna;
begin
  if (Fiskal_prm OR FiskalDLL_prm) AND FiskalShowLista_prm AND (not frmOdjava.IzhodDirekt) then
    frmOdjava.ObstajaInObdelajRacunToReta;

  if (dmOdjava.Hotelski_prosti > 0) OR (Recepcija_prm='KAMP') OR
     ((dmOdjava.Hotelski_prosti = 0) AND PozorDanasnjiObracunOK(dmOdjava.TekociObrat)) then begin
  end;

  with frmOdjava do begin

    SestavaRacuna.Enabled := false;
    StornoRacuna.Enabled := false;
    ObdelavaRacuna.Enabled := false;
    cbObrat.Enabled := false;

    pnlGlava.Enabled := true;

    ScrolVsebina.Enabled := false;

    PostaviGumbe(false);
    btnEscape.Enabled := true;
  end;

  IzvediPreracun(false);
  dmOdjava.tblRacuni.Insert;
  {dmOdjava.tblRacuni.Append;}
  IzvediPreracun(true);

  with frmOdjava,dmOdjava do begin
    if Auto_TT_prm AND CheckVkljucenaTT_R_prm then begin
      sqlTaksa.Close;
      sqlTaksa.paramByName('Valuta').AsInteger:=VodilnaValuta_prm;
      sqlTaksa.paramByName('Obr').AsInteger:=dmOdjava.TekociObrat;
      sqlTaksa.paramByName('Pog').AsInteger:=IND_CENIK;
      sqlTaksa.paramByName('Vrsta').AsInteger:=Dajatve;
      sqlTaksa.Open;
    end;
  end;
end;

procedure AktivirajTeloRacuna;
begin
  with frmOdjava,dmOdjava do begin
    if Recepcija_prm='KRKA_ZDR' then begin
      wtblPopusti.Close;
      wtblPopusti.SQL.Text := tblP_tip.SQL.Text;
      wtblPopusti.paramByName('TipG').AsInteger:=tblRacuniTipGosta.AsInteger;
      wtblPopusti.paramByName('Obrat').AsInteger:=tblRacuniOBRAT_ID.AsInteger;
      wtblPopusti.Open;
    end
    else if PopustObrat_prm then begin
      wtblPopusti.Close;
      wtblPopusti.SQL.Text := tblP_obr.SQL.Text;
      wtblPopusti.paramByName('Obrat').AsInteger:=tblRacuniOBRAT_ID.AsInteger;
      wtblPopusti.paramByName('Pog').AsInteger:=dmOdjava.StPogodbe;
      wtblPopusti.Open;
    end;

    SestavaRacuna.Enabled := false;
    StornoRacuna.Enabled := false;
    ObdelavaRacuna.Enabled := false;
    cbObrat.Enabled := false;

    pnlGlava.Enabled := false;

    ScrolVsebina.Enabled := true;
    PostaviGumbe(true);

    if Deljeni OR (tblRacuniSTATUS.AsInteger = 4) then
      tblRacuni_stor.SQL.Text := tblRS_org.SQL.Text
    else
      tblRacuni_stor.SQL.Text := tblRS_sint.SQL.Text;

    OdpriRacunStoritve;
//    ActiveControl := grdStoritev; //marjan setfocus !?=
    if grdStoritev.CanFocus then
       grdStoritev.SetFocus;

    if Deljeni then begin
      pnlPreklop.Visible := true;
      grdStoritev.Options := grdStoritev.Options + [dgMultiSelect] {- [dgRowSelect]};
      btnRacun_1.Enabled := true;
      btnRacun_2.Enabled := true;
      btnRacun_1.Down := true;
    end;

  end;
end;

function PrivilegijOK : boolean;
begin
  Result := true;

  if Prioriteta_prm then begin
    Result := false;

    if AppGlob.Privilegiji <> '' then
      Result := AppGlob.Privilegiji[1] = 'X';
  end;
end;

function PrivilegijXX_OK : boolean;
begin
  //Result := true;

  if Prioriteta_prm then begin
    Result := false;

    if AppGlob.Privilegiji <> '' then
      Result := (AppGlob.Privilegiji[1] = 'X') AND (AppGlob.Privilegiji[2] = 'X');
  end;
end;

procedure TfrmOdjava.FormShow(Sender: TObject);
begin
  with dmOdjava do
    cbObrat.ItemIndex := PozicijaObrata(dmOdjava.TekociObrat);

  IzhodDirekt := false;
  dmOdjava.TekocaOseba := AppGlob.Uporabnik;
  dmOdjava.ImeTekoceOsebe := AppGlob.UporabnikovNaziv;

  Odjavagostainprenos1.Visible := {PrivilegijOK AND} (not Rekreacija_prm);

  DBEditPOPUST_ID_1.Enabled := PrivilegijOK;
  DBLookupComboBox1.Enabled := PrivilegijOK;
  DBEditPROC_POP_1.Enabled := PrivilegijOK;
  DBEditZNES_POP_1.Enabled := PrivilegijOK;

  DBEditPOPUST_ID_2.Enabled := PrivilegijOK;
  DBLookupComboBox2.Enabled := PrivilegijOK;
  DBEditPROC_POP_2.Enabled := PrivilegijOK;
  DBEditZNES_POP_2.Enabled := PrivilegijOK;

  DBEditPOPUST_ID_3.Enabled := PrivilegijOK;
  DBLookupComboBox3.Enabled := PrivilegijOK;
  DBEditPROC_POP_3.Enabled := PrivilegijOK;
  DBEditZNES_POP_3.Enabled := PrivilegijOK;

  DBEditPOPUST_ID_4.Enabled := PrivilegijOK;
  DBLookupComboBox4.Enabled := PrivilegijOK;
  DBEditPROC_POP_4.Enabled := PrivilegijOK;
  DBEditZNES_POP_4.Enabled := PrivilegijOK;

  if Prioriteta_prm then begin
    N10.Visible := PrivilegijXX_OK;
    Storniranjezakljuenegarauna1.Visible := PrivilegijXX_OK;
  end;


  AktivirajMenu;
  IzvediPreracun(true);


  {dmOdjava.TekocaOseba := AppGlob.tblPrijava['OSEBA_ID'];}
  {dmOdjava.ImeTekoceOsebe := AppGlob.tblPrijava['NAZIV'];}

// Igor 12.04.2013 >> ok
  if PrioriteteDaNe then begin
    if (UpperCase(Application.Title) = 'RECPREKREACIJA') then
      UnitPrivilegiji.Privilegiji.Nastavi_Menije(true,MenuRacuni,AppGlob.Uporabnik,70)
    else
      UnitPrivilegiji.Privilegiji.Nastavi_Menije(true,MenuRacuni,AppGlob.Uporabnik,61);
  end;
// Igor 12.04.2013 <<

  if (FiskalDatum_prm <> 0) AND (not FiskalDLL_prm) AND (Date>=FiskalDatum_prm) then begin
    FiskalDLL_prm := true;
    {SkrijPaketInDavek_prm := true;}
    PrenosraunovRETA1.Visible := true;
    Spremembaplaila1.Visible := false;
  end;

  GostispodanoKK1.Visible := Glob_KK_Gost;
  N12.Visible := Glob_KK_Gost;

  if (Fiskal_prm OR FiskalDLL_prm) AND FiskalShowLista_prm then
    frmOdjava.ObstajaInObdelajRacunToReta;
end;


procedure TfrmOdjava.FormActivate(Sender: TObject);
begin
  if SobaDirekt <> 0 then begin
    IzhodDirekt := true;
    EditSoba.Text := IntToStr(SobaDirekt);
    SobaDirekt := 0;

    if GostDirekt=0 then begin
      case OperacDirekt of
        1 : ActPoSobi.Execute;
        2 : actProstiHotel_soba.Execute;
        3 : actPlaciloposameznestoritve.Execute;
        4 : actDeljeni_PoSobi.Execute;
        5 : begin
              dmOdjava.AutoInfoRacun := true;
              actPoSobi.Execute;
            end;
        6 : begin
              dmOdjava.AutoInfoRacun := true;
              actProstiHotel_soba.Execute;
            end;

        else actPoSobi.Execute;
      end;

      EditSobaExit(self);
    end
    else begin
      case OperacDirekt of
        1 : actPoimenugosta.Execute;
        2 : actProstiHotel_gost.execute;
        3 : actPosameznestoritvepogostu.Execute;
        4 : actDeljeni_poGostu.Execute;

        else ActPoimenugosta.Execute;
      end;

      GostDirekt := 0;
    end;
  end;
end;

procedure TfrmOdjava.DirektnaOdjavaSobe(Soba : Integer; Gost : double);
begin
  SobaDirekt := Soba;
  GostDirekt := Gost;
  IzhodDirekt := false;
  OperacDirekt := 1;
  ShowModal;
end;

procedure TfrmOdjava.DirektniProstiSobe(Soba : Integer; Gost : double);
begin
  SobaDirekt := Soba;
  GostDirekt := Gost;
  IzhodDirekt := false;
  OperacDirekt := 2;
  ShowModal;
end;

procedure TfrmOdjava.DirektnoPosameznaStorSobe(Soba : Integer; Gost : double);
begin
  SobaDirekt := Soba;
  GostDirekt := Gost;
  IzhodDirekt := false;
  OperacDirekt := 3;
  ShowModal;
end;

procedure TfrmOdjava.DirektnoDeljeniSobe(Soba : Integer; Gost : double);
begin
  SobaDirekt := Soba;
  GostDirekt := Gost;
  IzhodDirekt := false;
  OperacDirekt := 4;
  ShowModal;
end;

procedure TfrmOdjava.DirektnoInfoRacunSobe(Soba : Integer; Gost : double; Individ : boolean);
begin
  SobaDirekt := Soba;
  GostDirekt := Gost;
  IzhodDirekt := false;
  if Individ then
    OperacDirekt := 5
  else
    OperacDirekt := 6;
  dmOdjava.AutoInfoRacun := true;
  ShowModal;
end;


procedure TfrmOdjava.FormCreate(Sender: TObject);

  procedure InitPrinter;
  begin
    Tiskalnik := TTiskalnik.Create;

    Tiskalnik.Inicializacija(  Beseda_v_Stevila(Beseda(EscLR,1)),
                               Beseda_v_Stevila(Beseda(EscLR,2)),
                               Beseda_v_Stevila(Beseda(EscLR,3)),
                               Beseda_v_Stevila(Beseda(EscLR,4)),
                               Beseda_v_Stevila(Beseda(EscLR,5)),
                               Beseda_v_Stevila(Beseda(EscLR,6)),
                               Beseda_v_Stevila(Beseda(EscLR,7)),
                               Beseda_v_Stevila(Beseda(EscLR,8)),
                               Tiskalnik_Za_LR,CPTiskalnik_Za_LR);
  end;

  procedure PrecitajKartica_dat;
  var
    Kartica_dat : file of byte;
    znak : byte;
  begin
    AssignFile(Kartica_dat,'Kartica.dat');
    Reset(Kartica_dat);
    dmOdjava.Kartica_str := '';

    while not Eof(Kartica_dat) do begin
      Read(Kartica_dat, znak);
      dmOdjava.Kartica_str := dmOdjava.Kartica_str + chr(znak);
    end;
    CloseFile(Kartica_dat);
  end;

begin
//  WindowState:=wsMaximized;
  InicializirajGlobalneParametre;

  if WinMinimize_prm then begin
    Self.BorderIcons := [biSystemMenu,biMaximize];
  end;


  if (PlaciloCek_prm<>0) AND (Tiskalnik_Za_LR<>''){IzpisKart_prm} then begin
    InitPrinter;

    {PrecitajKartica_dat;}
  end;

  with cbObrat,dmOdjava do
    begin
      Items.Assign(SeznamObratov);
      cbObrat.ItemIndex := PozicijaObrata(dmOdjava.TekociObrat);
    end;

  SobaDirekt := 0;
  GostDirekt := 0;
  OperacDirekt := 0;
  IzhodDirekt := false;

  btnDevizF.Visible := DobavnicaJeFakt_prm;
  if DobavnicaJeFakt_prm then begin
    DBEdit2.Left := DBEdit2.Left + 60;
    DBEditRACUN_ID.Left := DBEditRACUN_ID.Left + 60;
    EditZapored.Left := EditZapored.Left + 60;
  end;

  btnMirovanje.Visible := Mirovanje_prm;
  Raunivmirovanju1.Visible := Mirovanje_prm;
  Raunivmirovanju2.Visible := Mirovanje_prm;
  N6.Visible := Mirovanje_prm;

  Spremembaplaila1.Visible := SpremembaPlacila_prm;

  if Auto_Agenc_prm then
    Samodejnaodjavaagencij1.Visible := true
  else
    Samodejnaodjavaagencij1.Visible := false;

  Saodejnasestavapavalov1.Visible := Pavsal_prm;
  Paval1.Visible := Pavsal_prm;
  N11.Visible := Pavsal_prm;
  Samodejnasestavastacionarjev1.Visible := Stacionar_prm;
  if Stacionar_prm then
    Paval1.Caption := 'Pavšal / Stojnina';

  if Rekreacija_prm then begin
    Posobi1.Visible := false;
    Poimenugosta1.Visible := false;
    N1.Visible := false;
    Predpl_PoSobi.Visible := false;
    Predpl_PoGostu.Visible := false;
    N3.Visible := false;
    Deljeni_poSobi.Visible := false;
    Deljeni_poGostu.Visible := false;
    N2.Visible := false;
    Odjavagostainprenos1.Visible := false;
    Odjavagosta1.Visible := false;
    N5.Visible := false;
    ProstiHotel_soba.Visible := false;
    ProstiHotel_gost.Visible := false;
    Automatskaodjava1.Visible := false;
    Predplailadeljeniposobi1.Visible := false;
    Predplailadeljenipogostu1.Visible := false;
    Samodejnaodjavaagencij1.Visible := false;
    Plailoposameznestoritve1.Visible := false;
    Posameznestoritvepogostu1.Visible := false;
    N7.Visible := false;
    N8.Visible := false;
    N9.Visible := true;
    Prostiraunpogostu1.Visible := true;
  end
  else begin
    N9.Visible := false;
    Prostiraunpogostu1.Visible := false;
  end;

  if AnalitRacun_prm then begin
    pnlStoritve.Width := 656;
    grdStoritev.Width := 614;
    pnlPopusti.Width := 656;
    pnlPreklop.Left := 677;
    lblDatum.Visible := true;
    grdStoritev.Columns[4].Visible := true;
    grdStoritev.Columns[5].Visible := false;
    grdStoritev.Columns[6].Visible := false;
    grdStoritev.Columns[7].Visible := false;
  end
  else begin
    pnlStoritve.Width := 597;
    grdStoritev.Width := 544;
    pnlPopusti.Width := 597;
    pnlPreklop.Left := 640;
    lblDatum.Visible := false;
    grdStoritev.Columns[4].Visible := false;

    if Recepcija_prm='KRKA_ZDR' then begin
      pnlStoritve.Width := 730;
      grdStoritev.Width := 680;
      pnlPopusti.Width := 730;
      pnlPreklop.Left := 751;
      grdStoritev.Columns[5].Visible := true;
      grdStoritev.Columns[6].Visible := false;
      grdStoritev.Columns[7].Visible := false;
    end
    else if SAVA_Tocka_prm then begin
      pnlStoritve.Width := 656;
      grdStoritev.Width := 614;
      pnlPopusti.Width := 656;
      pnlPreklop.Left := 677;
      grdStoritev.Columns[5].Visible := false;
      grdStoritev.Columns[6].Visible := true;
      grdStoritev.Columns[7].Visible := true;
    end
    else begin
      grdStoritev.Columns[5].Visible := false;
      grdStoritev.Columns[6].Visible := false;
      grdStoritev.Columns[7].Visible := false;
    end;
  end;



  {if F10_F11_prm then begin
    btnInfo.Hint := 'Izpis raèuna';
  end
  else begin
    btnInfo1.Enabled := false;
    btnInfo1.Visible := false;
  end;}

  if (Recepcija_prm='KRKA_ZDR') OR (Recepcija_prm='HIT') OR (Recepcija_prm='LARIX') OR
     (Recepcija_prm='OLIMJE') OR (Recepcija_prm='CATEZ') OR (Recepcija_prm='DELFIN') OR (Recepcija_prm='ADRIA')then begin
    btnUpd_TG.Enabled := true;
    btnUpd_TG.Visible := true;
    btnUpd_SG.Enabled := true;
    btnUpd_SG.Visible := true;

    if TG_TP_popust_prm=1 then
      btnUpd_TG.Hint := 'Sprememba tipa programa';
  end
  else begin
    btnUpd_TG.Enabled := false;
    btnUpd_TG.Visible := false;
    btnUpd_SG.Enabled := false;
    btnUpd_SG.Visible := false;
  end;

// Igor 30.09.2013 >>
  btnLyoness.Visible := Lyoness_prm;
  btnLyoness.Enabled := Lyoness_prm;
// Igor 30.09.2013 <<

  btnRacuniSobe.Visible := CheckRacuniSobe_prm;
  if btnRacuniSobe.Visible then begin
    btnRacuniSobe.Left := cbObrat.Left;
    cbObrat.Left := btnRacuniSobe.Left + btnRacuniSobe.Width + 5;
  end;

  {if Recepcija_prm='HIT' then begin}
  if Dokument_id_prm then begin
    DBEdit2.Visible := true;
  end
  else begin
    DBEdit2.Visible := false;
  end;

  PrenosraunovRETA1.Visible := Fiskal_prm OR FiskalDLL_prm;
  btnVKR.Visible := FiskalDLL_prm AND FiskalSI_prm;
  btnAvansi.Visible := AvansJeRacun_prm;

  if FiskalDLL_prm AND FiskalSI_prm then
    PrenosraunovRETA1.Caption := 'Prenos raèunov --> FURS';


  if (SifraHIT_Tocke_prm<>0) OR SAVA_Tocka_prm then begin
    DeviznaVrednost.Width := 177;
//    DeviznaVrednost.Width := 267;
    DeviznaVrednost.Font.Color := clBlue;
    DeviznaVrednost.Enabled := true;
  end;

  SpeedButton3.Visible := Bally_prm;
  if Bally_prm then begin
    lblBallyStat.Visible := true;
    lblBallyStat.Caption := '';
    lblBallyStat.Left := 280;
    DBTextSkupina.Left := 348;
  end
  else begin
    lblBallyStat.Visible := false;
    lblBallyStat.Caption := '';
    DBTextSkupina.Left := 280;
  end;

  btn_Opomba.Visible := false; //g_ModulOpombe;

  if DarilniBonDLL_prm and (not DarilniBonBrezDLL_prm) then begin
    if not BonDLL_aktiv then
      BonDLL_aktiv := InitBonDLL;
  end;

  frmOdjava.PostaviBurgerMenu;

  if g_ModulOpombe then
  begin
    Splitter1.Visible := true;
    pnlOpombeRacun.Width := 350;
    pnlOpombeRacun.Visible := True;
    frmOdjava.Width := 1300 - SV.Width + 350;
  end else
  begin
    Splitter1.Visible := false;
    pnlOpombeRacun.Visible := False;
  end;


end;

procedure TfrmOdjava.FormDestroy(Sender: TObject);
begin
  if (not DarilniBonBrezDLL_prm) and BonDLL_aktiv then begin
    try
      fdeinit;
      freelibrary(NitBonDLL);
    except
    end;
  end;
  BonDLL_aktiv := false;
end;

procedure TfrmOdjava.cbObratChange(Sender: TObject);
begin
  try
    with dmOdjava do
      dmOdjava.TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
  except
  end;
end;


{----------- postavitev statusa in zaporednosti racuna ---------}

procedure PopraviZap_Status_stor(Racun,Zapored, NewZap,Status : Integer);
begin
  dmSQL.Exec('update RACUN_STORITVE set RACUN_ZAP='+IntToStr(NewZap)+
                                     ', STATUS='+IntToStr(Status)+
             ' where RACUN_ID='+IntToStr(Racun)+
               ' and RACUN_ZAP='+IntToStr(Zapored), 'dbRecepc');
end;


function TfrmOdjava.VrednostPopustaStoritve(filterInt,Obracun : boolean) : double;
var
  ZnesPop, Znesek, Z_P1,Z_P2,Z_P3,Z_P4 : Double;

  function FilterInterniOK(StatPop : integer) : boolean;
  begin
    Result := (not filterInt) OR
              (filterInt AND (not (StatPop in [98,99])));
  end;

  function ZnPopustOK(StatusPopusta : Integer; INTERNI_POPUST_L : String; ID_BU : integer) : boolean;
  begin
    Result := true;
    if Bally_prm then
      Result := (ID_BU <> PopustBonU_prm) AND
                ((not (StatusPopusta in [98,99])) OR
                 ((StatusPopusta in [98,99]) AND (INTERNI_POPUST_L = 'D')))

    else if SAVA_Tocka_prm then
      Result := (ID_BU <> PopustCRM_id_prm);

  end;

  function VrOsnovnegaPopusta : double;
  begin
    Result := 0;
    with dmOdjava do begin
      if tblRacuniStatusPopusta_1.AsInteger < 98 then
        Result := Result + tblRacuniVR_PROC_POPUST_1.AsFloat + tblRacuniZNESEK_POPUST_1.AsFloat;
      if tblRacuniStatusPopusta_2.AsInteger < 98 then
        Result := Result + tblRacuniVR_PROC_POPUST_2.AsFloat + tblRacuniZNESEK_POPUST_2.AsFloat;
      if tblRacuniStatusPopusta_3.AsInteger < 98 then
        Result := Result + tblRacuniVR_PROC_POPUST_3.AsFloat + tblRacuniZNESEK_POPUST_3.AsFloat;
      if tblRacuniStatusPopusta_4.AsInteger < 98 then
        Result := Result + tblRacuniVR_PROC_POPUST_4.AsFloat + tblRacuniZNESEK_POPUST_4.AsFloat;
    end;
  end;

  procedure ObdelajProcentualnoPrej;
  var
    ZnesekCeli : Double;
  begin
    with dmOdjava do begin
      {if (sqlStorRacunaVRSTA_STORITVE.AsInteger <> Dajatve) AND
         (sqlStorRacunaNI_POPUST.AsInteger <> 1) then begin}
        if sqlStorRacunaVRSTA_STORITVE.AsInteger = Bivanje then
          Znesek := (sqlStorRacunaCENA_SIT.AsFloat - sqlStorRacunaCENA_TAKSE.AsFloat) *
                    sqlStorRacunaKOLICINA.AsFloat
        else
          Znesek := sqlStorRacunaCENA_SIT.AsFloat * sqlStorRacunaKOLICINA.AsFloat;

        ZnesekCeli := Znesek;

        if StatusPopustaOK(sqlStorRacunaPOPUST_VRSTA.AsInteger,
                           sqlStorRacunaNI_POPUST.AsInteger,
                           tblRacuniStatusPopusta_1.AsInteger) AND
           FilterInterniOK(tblRacuniStatusPopusta_1.AsInteger) then begin
          Z_P1 := Znesek / 100 * tblRacuniPROC_POPUST_1.AsFloat;
          if (tblRacuniZNESEK_POPUST_1.AsFloat<>0) AND (not ZnesPop1_OK) AND
             ZnPopustOK(tblRacuniStatusPopusta_1.AsInteger,sqlStorRacunaINTERNI_POPUST_L.AsString, tblRacuniPopust_ID_1.AsInteger) then begin
            ZnesPop1_OK := (not ZnesPopustProcent_prm);// OR (sqlStorRacunaVREDNOST.AsFloat=0);
            ZnesPop := ZnesPop + tblRacuniZNESEK_POPUST_1.AsFloat;

            if ((Bally_prm and filterInt) OR (not Bally_prm)) AND
               (ZnesekCeli=0) AND (sqlStorRacunaVREDNOST.AsFloat=0) then
              ZnesPop1_OK := true;

          end;
        end;

        Znesek := Znesek - Z_P1;
        if StatusPopustaOK(sqlStorRacunaPOPUST_VRSTA.AsInteger,
                           sqlStorRacunaNI_POPUST.AsInteger,
                           tblRacuniStatusPopusta_2.AsInteger) AND
           FilterInterniOK(tblRacuniStatusPopusta_2.AsInteger) then begin
          Z_P2 := Znesek / 100 * tblRacuniPROC_POPUST_2.AsFloat;
          if (tblRacuniZNESEK_POPUST_2.AsFloat<>0) AND (not ZnesPop2_OK) AND
             ZnPopustOK(tblRacuniStatusPopusta_2.AsInteger,sqlStorRacunaINTERNI_POPUST_L.AsString, tblRacuniPopust_ID_2.AsInteger) then begin
            ZnesPop2_OK := (not ZnesPopustProcent_prm);// OR (sqlStorRacunaVREDNOST.AsFloat=0);
            ZnesPop := ZnesPop + tblRacuniZNESEK_POPUST_2.AsFloat;

            if ((Bally_prm and filterInt) OR (not Bally_prm)) AND
               (ZnesekCeli=0) AND (sqlStorRacunaVREDNOST.AsFloat=0) then
              ZnesPop2_OK := true;

          end;
        end;

        Znesek := Znesek - Z_P2;
        if StatusPopustaOK(sqlStorRacunaPOPUST_VRSTA.AsInteger,
                           sqlStorRacunaNI_POPUST.AsInteger,
                           tblRacuniStatusPopusta_3.AsInteger) AND
           FilterInterniOK(tblRacuniStatusPopusta_3.AsInteger) then begin
          Z_P3 := Znesek / 100 * tblRacuniPROC_POPUST_3.AsFloat;
          if (tblRacuniZNESEK_POPUST_3.AsFloat<>0) AND (not ZnesPop3_OK) AND
             ZnPopustOK(tblRacuniStatusPopusta_3.AsInteger,sqlStorRacunaINTERNI_POPUST_L.AsString, tblRacuniPopust_ID_3.AsInteger) then begin
            ZnesPop3_OK := (not ZnesPopustProcent_prm);// OR (sqlStorRacunaVREDNOST.AsFloat=0);
            ZnesPop := ZnesPop + tblRacuniZNESEK_POPUST_3.AsFloat;

            if ((Bally_prm and filterInt) OR (not Bally_prm)) AND
               (ZnesekCeli=0) AND (sqlStorRacunaVREDNOST.AsFloat=0) then
              ZnesPop3_OK := true;

          end;
        end;

        Znesek := Znesek - Z_P3;
        if StatusPopustaOK(sqlStorRacunaPOPUST_VRSTA.AsInteger,
                           sqlStorRacunaNI_POPUST.AsInteger,
                           tblRacuniStatusPopusta_4.AsInteger) AND
           FilterInterniOK(tblRacuniStatusPopusta_4.AsInteger) then begin
          Z_P4 := Znesek / 100 * tblRacuniPROC_POPUST_4.AsFloat;
          if (tblRacuniZNESEK_POPUST_4.AsFloat<>0) AND (not ZnesPop4_OK) AND
             ZnPopustOK(tblRacuniStatusPopusta_4.AsInteger,sqlStorRacunaINTERNI_POPUST_L.AsString, tblRacuniPopust_ID_4.AsInteger) then begin
            ZnesPop4_OK := (not ZnesPopustProcent_prm);// OR (sqlStorRacunaVREDNOST.AsFloat=0);
            ZnesPop := ZnesPop + tblRacuniZNESEK_POPUST_4.AsFloat;

            if ((Bally_prm and filterInt) OR (not Bally_prm)) AND
               (ZnesekCeli=0) AND (sqlStorRacunaVREDNOST.AsFloat=0) then
              ZnesPop4_OK := true;

          end;
        end;

        if SAVA_Tocka_prm AND (PopustCRM_id_prm<>0) then begin

          if ZnesPopustProcent_prm then begin
            if ((tblRacuniStatusPopusta_1.AsInteger = 98) AND (tblRacuniZNESEK_POPUST_1.AsFloat <> 0) AND (tblRacuniPopust_ID_1.AsInteger <> PopustCRM_id_prm)) OR
               ((tblRacuniStatusPopusta_2.AsInteger = 98) AND (tblRacuniZNESEK_POPUST_2.AsFloat <> 0) AND (tblRacuniPopust_ID_2.AsInteger <> PopustCRM_id_prm)) OR
               ((tblRacuniStatusPopusta_3.AsInteger = 98) AND (tblRacuniZNESEK_POPUST_3.AsFloat <> 0) AND (tblRacuniPopust_ID_3.AsInteger <> PopustCRM_id_prm)) OR
               ((tblRacuniStatusPopusta_4.AsInteger = 98) AND (tblRacuniZNESEK_POPUST_4.AsFloat <> 0) AND (tblRacuniPopust_ID_4.AsInteger <> PopustCRM_id_prm)) then begin
              if sqlStorRacunaVREDNOSTALL.AsFloat <> 0 then
                ZnesPop   := ZnesekCeli * ZnesPop   / sqlStorRacunaVREDNOSTALL.AsFloat
              else
                ZnesPop := 0;
            end
            else begin
              if sqlStorRacunaVREDNOST.AsFloat <> 0 then
                ZnesPop   := ZnesekCeli * ZnesPop   / sqlStorRacunaVREDNOST.AsFloat;
            end;
          end;

          if ((tblRacuniPopust_ID_1.AsInteger = PopustCRM_id_prm) OR
              (tblRacuniPopust_ID_2.AsInteger = PopustCRM_id_prm) OR
              (tblRacuniPopust_ID_3.AsInteger = PopustCRM_id_prm) OR
              (tblRacuniPopust_ID_4.AsInteger = PopustCRM_id_prm)) AND
             (sqlStorRacunaPop_BU.AsFloat <> 0)  then begin
            ZnesPop := ZnesPop + sqlStorRacunaPop_BU.AsFloat;
          end;

        end

        else if ZnesPopustProcent_prm {AND (sqlStorRacunaVREDNOST.AsFloat<>0)} then begin
          if Bally_prm AND (tblRacuniStatusPopusta_1.AsInteger = 99) OR
                           (tblRacuniStatusPopusta_2.AsInteger = 99) OR
                           (tblRacuniStatusPopusta_3.AsInteger = 99) OR
                           (tblRacuniStatusPopusta_4.AsInteger = 99)
                       AND (FilterInterniOK(tblRacuniStatusPopusta_1.AsInteger) OR
                            FilterInterniOK(tblRacuniStatusPopusta_2.AsInteger) OR
                            FilterInterniOK(tblRacuniStatusPopusta_3.AsInteger) OR
                            FilterInterniOK(tblRacuniStatusPopusta_4.AsInteger) ) then begin
            if (sqlStorRacunaVREDNOSTSM5.AsFloat - sqlStorRacunaPlacBU_All.AsFloat - VrOsnovnegaPopusta) <> 0 then begin
              if (sqlStorRacunaPlacBU.AsFloat = 0) OR (filterInt) then
                ZnesPop := (ZnesekCeli - (Z_P1+Z_P2+Z_P3+Z_P4))  * ZnesPop  / (sqlStorRacunaVREDNOSTSM5.AsFloat - sqlStorRacunaPlacBU_All.AsFloat - VrOsnovnegaPopusta)
//                ZnesPop   := (ZnesekCeli - (Z_P1+Z_P2+Z_P3+Z_P4)) * (ZnesPop + (Z_P1+Z_P2+Z_P3+Z_P4))  / sqlStorRacunaVREDNOSTSM5.AsFloat
              else
                ZnesPop := sqlStorRacunaPop_BU.AsFloat + ((ZnesekCeli - sqlStorRacunaPop_BU.AsFloat - (Z_P1+Z_P2+Z_P3+Z_P4))  * ZnesPop / (sqlStorRacunaVREDNOSTSM5.AsFloat - sqlStorRacunaPlacBU_All.AsFloat - VrOsnovnegaPopusta));
            end
            else if (sqlStorRacunaVREDNOSTSM5.AsFloat = sqlStorRacunaPlacBU_All.AsFloat) AND
                    (sqlStorRacunaPlacBU.AsFloat <> 0) AND (sqlStorRacunaPop_BU.AsFloat <> 0) AND (not filterInt) then
              ZnesPop := sqlStorRacunaPop_BU.AsFloat
            else
              ZnesPop := 0;
          end
          else if (tblRacuniStatusPopusta_1.AsInteger = 98) OR
                  (tblRacuniStatusPopusta_2.AsInteger = 98) OR
                  (tblRacuniStatusPopusta_3.AsInteger = 98) OR
                  (tblRacuniStatusPopusta_4.AsInteger = 98) then begin
            if sqlStorRacunaVREDNOSTALL.AsFloat <> 0 then
              ZnesPop   := ZnesekCeli * ZnesPop   / sqlStorRacunaVREDNOSTALL.AsFloat
            else
              ZnesPop := 0;
          end
          else begin
            if sqlStorRacunaVREDNOST.AsFloat <> 0 then
              ZnesPop   := ZnesekCeli * ZnesPop   / sqlStorRacunaVREDNOST.AsFloat
            {else
              ZnesPop := 0};
          end;
        end;


      {end;}

      {if sqlStorRacunaVRSTA_STORITVE.AsInteger >= Dodatne then begin
        if (tblRacuniZNESEK_POPUST_1.AsFloat<>0) AND (not ZnesPop1_OK) then begin
          ZnesPop1_OK := true;
          ZnesPop := ZnesPop + tblRacuniZNESEK_POPUST_1.AsFloat;
        end;

        if (tblRacuniZNESEK_POPUST_2.AsFloat<>0) AND (not ZnesPop2_OK) then begin
          ZnesPop2_OK := true;
          ZnesPop := ZnesPop + tblRacuniZNESEK_POPUST_2.AsFloat;
        end;

        if (tblRacuniZNESEK_POPUST_3.AsFloat<>0) AND (not ZnesPop3_OK) then begin
          ZnesPop3_OK := true;
          ZnesPop := ZnesPop + tblRacuniZNESEK_POPUST_3.AsFloat;
        end;

        if (tblRacuniZNESEK_POPUST_4.AsFloat<>0) AND (not ZnesPop4_OK) then begin
          ZnesPop4_OK := true;
          ZnesPop := ZnesPop + tblRacuniZNESEK_POPUST_4.AsFloat;
        end;
      end;}
    end;
  end;

  procedure ObdelajZneskovnoPrej;
  begin
    with dmOdjava do begin
      {if (sqlStorRacunaVRSTA_STORITVE.AsInteger <> Dajatve) AND
         (sqlStorRacunaNI_POPUST.AsInteger <> 1) then begin}
        if sqlStorRacunaVRSTA_STORITVE.AsInteger = Bivanje then
          Znesek := (sqlStorRacunaCENA_SIT.AsFloat - sqlStorRacunaCENA_TAKSE.AsFloat) *
                    sqlStorRacunaKOLICINA.AsFloat
        else
          Znesek := sqlStorRacunaCENA_SIT.AsFloat * sqlStorRacunaKOLICINA.AsFloat;


      { obdelaj zneskovni popust }
        if (tblRacuniZNESEK_POPUST_1.AsFloat<>0) AND (not ZnesPop1_OK) AND
           StatusPopustaOK(sqlStorRacunaPOPUST_VRSTA.AsInteger,
                           sqlStorRacunaNI_POPUST.AsInteger,
                           tblRacuniStatusPopusta_1.AsInteger) AND
           ZnPopustOK(tblRacuniStatusPopusta_1.AsInteger,'', tblRacuniPopust_ID_1.AsInteger) AND
           FilterInterniOK(tblRacuniStatusPopusta_1.AsInteger) then begin
          ZnesPop1_OK := (not ZnesPopustProcent_prm) OR (sqlStorRacunaVREDNOST.AsFloat=0);
          ZnesPop := ZnesPop + tblRacuniZNESEK_POPUST_1.AsFloat;
        end;

        if (tblRacuniZNESEK_POPUST_2.AsFloat<>0) AND (not ZnesPop2_OK) AND
           StatusPopustaOK(sqlStorRacunaPOPUST_VRSTA.AsInteger,
                           sqlStorRacunaNI_POPUST.AsInteger,
                           tblRacuniStatusPopusta_2.AsInteger) AND
           ZnPopustOK(tblRacuniStatusPopusta_2.AsInteger,'', tblRacuniPopust_ID_2.AsInteger) AND
           FilterInterniOK(tblRacuniStatusPopusta_2.AsInteger) then begin
          ZnesPop2_OK := (not ZnesPopustProcent_prm) OR (sqlStorRacunaVREDNOST.AsFloat=0);
          ZnesPop := ZnesPop + tblRacuniZNESEK_POPUST_2.AsFloat;
        end;

        if (tblRacuniZNESEK_POPUST_3.AsFloat<>0) AND (not ZnesPop3_OK) AND
           StatusPopustaOK(sqlStorRacunaPOPUST_VRSTA.AsInteger,
                           sqlStorRacunaNI_POPUST.AsInteger,
                           tblRacuniStatusPopusta_3.AsInteger) AND
           ZnPopustOK(tblRacuniStatusPopusta_3.AsInteger,'', tblRacuniPopust_ID_3.AsInteger) AND
           FilterInterniOK(tblRacuniStatusPopusta_3.AsInteger) then begin
          ZnesPop3_OK := (not ZnesPopustProcent_prm) OR (sqlStorRacunaVREDNOST.AsFloat=0);
          ZnesPop := ZnesPop + tblRacuniZNESEK_POPUST_3.AsFloat;
        end;

        if (tblRacuniZNESEK_POPUST_4.AsFloat<>0) AND (not ZnesPop4_OK) AND
           StatusPopustaOK(sqlStorRacunaPOPUST_VRSTA.AsInteger,
                           sqlStorRacunaNI_POPUST.AsInteger,
                           tblRacuniStatusPopusta_4.AsInteger) AND
           ZnPopustOK(tblRacuniStatusPopusta_4.AsInteger,'', tblRacuniPopust_ID_4.AsInteger) AND
           FilterInterniOK(tblRacuniStatusPopusta_4.AsInteger) then begin
          ZnesPop4_OK := (not ZnesPopustProcent_prm) OR (sqlStorRacunaVREDNOST.AsFloat=0);
          ZnesPop := ZnesPop + tblRacuniZNESEK_POPUST_4.AsFloat;
        end;


//            if ZnesPopustProcent_prm AND (sqlStorRacunaVREDNOST.AsFloat<>0) then
//              ZnesPop := Znesek * ZnesPop / sqlStorRacunaVREDNOST.AsFloat;

        if ZnesPopustProcent_prm then begin
          if (sqlStorRacunaVREDNOSTALL.AsFloat <> 0) AND ((tblRacuniStatusPopusta_1.AsInteger = 98) OR
                                                          (tblRacuniStatusPopusta_2.AsInteger = 98) OR
                                                          (tblRacuniStatusPopusta_3.AsInteger = 98) OR
                                                          (tblRacuniStatusPopusta_4.AsInteger = 98)) then
            ZnesPop := Znesek * ZnesPop / sqlStorRacunaVREDNOSTALL.AsFloat

          else if (sqlStorRacunaVREDNOST.AsFloat<>0) then
            ZnesPop := Znesek * ZnesPop / sqlStorRacunaVREDNOST.AsFloat;
        end;

        Znesek := Znesek - ZnesPop;


      { obdelaj procentni popust }

        if StatusPopustaOK(sqlStorRacunaPOPUST_VRSTA.AsInteger,
                           sqlStorRacunaNI_POPUST.AsInteger,
                           tblRacuniStatusPopusta_1.AsInteger) AND
//               ZnPopustOK(tblRacuniStatusPopusta_1.AsInteger,'', tblRacuniPopust_ID_1.AsInteger) AND
           FilterInterniOK(tblRacuniStatusPopusta_1.AsInteger) then begin
          Z_P1 := Znesek / 100 * tblRacuniPROC_POPUST_1.AsFloat;
        end;

        Znesek := Znesek - Z_P1;
        if StatusPopustaOK(sqlStorRacunaPOPUST_VRSTA.AsInteger,
                           sqlStorRacunaNI_POPUST.AsInteger,
                           tblRacuniStatusPopusta_2.AsInteger) AND
//               ZnPopustOK(tblRacuniStatusPopusta_2.AsInteger,'', tblRacuniPopust_ID_2.AsInteger) AND
           FilterInterniOK(tblRacuniStatusPopusta_2.AsInteger) then begin
          Z_P2 := Znesek / 100 * tblRacuniPROC_POPUST_2.AsFloat;
        end;

        Znesek := Znesek - Z_P2;
        if StatusPopustaOK(sqlStorRacunaPOPUST_VRSTA.AsInteger,
                           sqlStorRacunaNI_POPUST.AsInteger,
                           tblRacuniStatusPopusta_3.AsInteger) AND
//               ZnPopustOK(tblRacuniStatusPopusta_3.AsInteger,'', tblRacuniPopust_ID_3.AsInteger) AND
           FilterInterniOK(tblRacuniStatusPopusta_3.AsInteger) then begin
          Z_P3 := Znesek / 100 * tblRacuniPROC_POPUST_3.AsFloat;
        end;

        Znesek := Znesek - Z_P3;
        if StatusPopustaOK(sqlStorRacunaPOPUST_VRSTA.AsInteger,
                           sqlStorRacunaNI_POPUST.AsInteger,
                           tblRacuniStatusPopusta_4.AsInteger) AND
//               ZnPopustOK(tblRacuniStatusPopusta_4.AsInteger,'', tblRacuniPopust_ID_4.AsInteger) AND
           FilterInterniOK(tblRacuniStatusPopusta_4.AsInteger) then begin
          Z_P4 := Znesek / 100 * tblRacuniPROC_POPUST_4.AsFloat;
        end;
      {end;}

      {if sqlStorRacunaVRSTA_STORITVE.AsInteger >= Dodatne then begin
        if (tblRacuniZNESEK_POPUST_1.AsFloat<>0) AND (not ZnesPop1_OK) then begin
          ZnesPop1_OK := true;
          ZnesPop := ZnesPop + tblRacuniZNESEK_POPUST_1.AsFloat;
        end;

        if (tblRacuniZNESEK_POPUST_2.AsFloat<>0) AND (not ZnesPop2_OK) then begin
          ZnesPop2_OK := true;
          ZnesPop := ZnesPop + tblRacuniZNESEK_POPUST_2.AsFloat;
        end;

        if (tblRacuniZNESEK_POPUST_3.AsFloat<>0) AND (not ZnesPop3_OK) then begin
          ZnesPop3_OK := true;
          ZnesPop := ZnesPop + tblRacuniZNESEK_POPUST_3.AsFloat;
        end;

        if (tblRacuniZNESEK_POPUST_4.AsFloat<>0) AND (not ZnesPop4_OK) then begin
          ZnesPop4_OK := true;
          ZnesPop := ZnesPop + tblRacuniZNESEK_POPUST_4.AsFloat;
        end;
      end;}

        if SAVA_Tocka_prm AND (PopustCRM_id_prm<>0) and Obracun and (not ZnesPopCRM_OK) then begin
          if ((tblRacuniPopust_ID_1.AsInteger = PopustCRM_id_prm) OR
              (tblRacuniPopust_ID_2.AsInteger = PopustCRM_id_prm) OR
              (tblRacuniPopust_ID_3.AsInteger = PopustCRM_id_prm) OR
              (tblRacuniPopust_ID_4.AsInteger = PopustCRM_id_prm)) AND
             (sqlStorRacunaPop_BU.AsFloat <> 0)  then begin

//                ZnesPop := ZnesPop + sqlStorRacunaPop_BU.AsFloat;

            if (tblRacuniPopust_ID_1.AsInteger = PopustCRM_id_prm) and (tblRacuniZNESEK_POPUST_1.AsFloat<>0) then
              ZnesPop := ZnesPop + tblRacuniZNESEK_POPUST_1.AsFloat
            else if (tblRacuniPopust_ID_2.AsInteger = PopustCRM_id_prm) and (tblRacuniZNESEK_POPUST_2.AsFloat<>0) then
              ZnesPop := ZnesPop + tblRacuniZNESEK_POPUST_2.AsFloat
            else if (tblRacuniPopust_ID_3.AsInteger = PopustCRM_id_prm) and (tblRacuniZNESEK_POPUST_3.AsFloat<>0) then
              ZnesPop := ZnesPop + tblRacuniZNESEK_POPUST_3.AsFloat
            else if (tblRacuniPopust_ID_4.AsInteger = PopustCRM_id_prm) and (tblRacuniZNESEK_POPUST_4.AsFloat<>0) then
              ZnesPop := ZnesPop + tblRacuniZNESEK_POPUST_4.AsFloat;

            ZnesPopCRM_OK:=true;

          end;
        end;


    end;
  end;

begin
  //Result := 0;
  ZnesPop   := 0;
  Znesek := 0;
  Z_P1 := 0;
  Z_P2 := 0;
  Z_P3 := 0;
  Z_P4 := 0;

  if ZnesPopustPrej_prm then
    ObdelajZneskovnoPrej
  else
    ObdelajProcentualnoPrej;

  Result := ZaokroziSIT(Z_P1) +
            ZaokroziSIT(Z_P2) +
            ZaokroziSIT(Z_P3) +
            ZaokroziSIT(Z_P4) +
            ZnesPop;
end;


procedure PopraviZap_Status_Proc_stor(Racun,Zapored, NewZap,Status : Integer);
var
  VrednostPopusta,VrednostPopusta1 : Double;
  PopustStr,PopustStr1 : string;
  Zavezanec : Integer;
//  ZnesPop1_OK,ZnesPop2_OK,ZnesPop3_OK,ZnesPop4_OK : boolean;


// Igor 03.07.2013 DDV >>
    procedure VpisiPreknjizbo;
    var
      Pozic : Integer;
      Znesek : Double;
      ZnesekStr,proc_str : string;
      Tarifa : integer;
      Procent : Double;
    begin
      with dmOdjava,dmStor_Cenik do begin
        PodajTarifoInProcentStoritve(5, SifraIzravnavaDDV_prm, Tarifa, Procent);

        Znesek := sqlAkontacija['ZNESEK'];
//        if sqlAkontacija['VALUTA_ID'] <> VodilnaValuta_prm then
//          Znesek := Tolarska_Cena(Znesek,sqlAkontacija['VALUTA_ID']);

        str(Znesek:16:5,ZnesekStr);
        str(Procent:13:2,proc_str);

        Pozic := NovaPozicija(tblRacuniRACUN_ID.AsInteger,tblRacuniRACUN_ZAP.AsInteger);

        dmSQL.Exec('insert into RACUN_STORITVE '+
                   '(RACUN_ID,RACUN_ZAP,POZICIJA,VEZA_ID,VRSTA_STORITVE,STORITEV_ID,CENA_SIT,CENA_VLT,KOLICINA,VALUTA_ID,OBRAT_ID,STR_MESTO_ID,STATUS,TARIFA_ID,DAVEK_PROC,'+
                    'DRZAVA_ID,TIP_GOST_ID,TIP_PROGRAM_ID,TIP_PK_ID,OBLIKA_STORITVE,IZPIS_DANE,PRIJAVA_ID) '+
                   'values ('+IntToStr(tblRacuniRACUN_ID.AsInteger)+','+
                              IntToStr(tblRacuniRACUN_ZAP.AsInteger)+','+
                              IntToStr(Pozic)+','+
                              IntToStr(0)+','+
                              IntToStr(5)+','+
                              IntToStr(SifraIzravnavaDDV_prm)+','+
                              ZnesekStr+','+'0'+','+
                              '1'+','+
                              IntToStr(VodilnaValuta_prm)+','+
                              IntToStr(tblRacuniOBRAT_ID.AsInteger)+','+
                              IntToStr(tblRacuniOBRAT_ID.AsInteger)+','+
                              '99'+','+
                              IntToStr(Tarifa)+','+
                              proc_str+','+
                              IntToStr(tblRacuniDrzava.AsInteger)+','+
                              IntToStr(tblRacuniTipGosta.AsInteger)+','+
                              IntToStr(tblRacuniTipPrograma.AsInteger)+','+
                              IntToStr(tblRacuniProdajniKanal.AsInteger)+','+
                              IntToStr(0)+','+
                              IntToStr(0)+','+
                              IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+')', 'dbRecepc');

     //   VpisiStoritevPrijavi(5, SifraIzravnavaDDV_prm,0, 1, Znesek, 0,0, tblRacuniOBRAT_ID.AsInteger);

        Znesek := -sqlAkontacija['ZNESEK'];
//        if sqlAkontacija['VALUTA_ID'] <> VodilnaValuta_prm then
//          Znesek := Tolarska_Cena(Znesek,sqlAkontacija['VALUTA_ID']);

        Procent := sqlAkontacija['DAVEK_PROC'];

        str(Znesek:16:5,ZnesekStr);
        str(Procent:13:2,proc_str);

        Pozic := NovaPozicija(tblRacuniRACUN_ID.AsInteger,tblRacuniRACUN_ZAP.AsInteger);

        dmSQL.Exec('insert into RACUN_STORITVE '+
                   '(RACUN_ID,RACUN_ZAP,POZICIJA,VEZA_ID,VRSTA_STORITVE,STORITEV_ID,CENA_SIT,CENA_VLT,KOLICINA,VALUTA_ID,OBRAT_ID,STR_MESTO_ID,STATUS,TARIFA_ID,DAVEK_PROC,'+
                    'DRZAVA_ID,TIP_GOST_ID,TIP_PROGRAM_ID,TIP_PK_ID,OBLIKA_STORITVE,IZPIS_DANE,PRIJAVA_ID) '+
                   'values ('+IntToStr(tblRacuniRACUN_ID.AsInteger)+','+
                              IntToStr(tblRacuniRACUN_ZAP.AsInteger)+','+
                              IntToStr(Pozic)+','+
                              IntToStr(0)+','+
                              IntToStr(5)+','+
                              IntToStr(SifraIzravnavaDDV_prm)+','+
                              ZnesekStr+','+'0'+','+
                              '1'+','+
                              IntToStr(VodilnaValuta_prm)+','+
                              IntToStr(tblRacuniOBRAT_ID.AsInteger)+','+
                              IntToStr(tblRacuniOBRAT_ID.AsInteger)+','+
                              '99'+','+
                              IntToStr(Tarifa)+','+
                              proc_str+','+
                              IntToStr(tblRacuniDrzava.AsInteger)+','+
                              IntToStr(tblRacuniTipGosta.AsInteger)+','+
                              IntToStr(tblRacuniTipPrograma.AsInteger)+','+
                              IntToStr(tblRacuniProdajniKanal.AsInteger)+','+
                              IntToStr(0)+','+
                              IntToStr(0)+','+
                              IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+')', 'dbRecepc');

       // VpisiStoritevPrijavi(5, SifraIzravnavaDDV_prm,0, 1, Znesek, 0,0, tblRacuniOBRAT_ID.AsInteger);

      end;
    end;

    procedure ObdelajIzravnavoDDV;
    begin
      with dmOdjava do
        try
          dmSQL.Exec('delete RACUN_STORITVE '+
                      'where VRSTA_STORITVE = 5 '+
                       ' and STORITEV_ID = '+IntToStr(SifraIzravnavaDDV_prm)+
                       ' and RACUN_ID = '+IntToStr(tblRacuniRACUN_ID.AsInteger)+
                       ' and RACUN_ZAP = '+IntToStr(tblRacuniRACUN_ZAP.AsInteger), 'dbRecepc');

          sqlAkontacija.Close;
          sqlAkontacija.SQL.Clear;
          sqlAkontacija.SQL.Add('select DAVEK_PROC, sum(KOLICINA*CENA_SIT) as ZNESEK '+
                                 ' from RACUN_STORITVE '+
                                ' where VRSTA_STORITVE=9 and STORITEV_ID=2 '+
                                  ' and DAVEK_PROC <> 9.5 '+
                                  ' and RACUN_ID = '+IntToStr(tblRacuniRACUN_ID.AsInteger)+
                                  ' and RACUN_ZAP = '+IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                                ' group by DAVEK_PROC');
          sqlAkontacija.Open;

          while not sqlAkontacija.EOF do begin

            if sqlAkontacija['ZNESEK'] <> 0 then
              VpisiPreknjizbo;

            sqlAkontacija.Next;
          end;
          sqlAkontacija.Close;

        except
        end;
    end;
// Igor 03.07.2013 DDV <<


begin
  frmOdjava.ZnesPop1_OK:=false;
  frmOdjava.ZnesPop2_OK:=false;
  frmOdjava.ZnesPop3_OK:=false;
  frmOdjava.ZnesPop4_OK:=false;
  frmOdjava.ZnesPopCRM_OK:=false;

  with dmOdjava do begin
    {if CurrZavezanec = 99 then
       Zavezanec := 0
     else
       Zavezanec := CurrZavezanec;}

// Igor 04.07.2013 >>
    if AvansJeRacun_prm and (SifraIzravnavaDDV_prm<>0) then
      ObdelajIzravnavoDDV;
// Igor 04.07.2013 <<


    if tblRacuni['TIP_PLACILO_ID'] <> Null then
      Zavezanec := tblRacuni['TIP_PLACILO_ID']
    else
      Zavezanec := 0;


    sqlStorRacuna.Close;
    if SAVA_Tocka_prm then begin
      sqlStorRacuna.paramByName('Rac').AsInteger:=Racun;
      sqlStorRacuna.paramByName('Zap').AsInteger:=Zapored;
      sqlStorRacuna.paramByName('CRM_biv').AsFloat :=CRM_Vred_obr;
      sqlStorRacuna.paramByName('CRM_val').AsInteger:=KoristiCRM_id_prm;
    end
    else begin
      sqlStorRacuna.paramByName('Rac').AsInteger:=Racun;
      sqlStorRacuna.paramByName('Zap').AsInteger:=Zapored;
    end;
    sqlStorRacuna.Open;

    while not sqlStorRacuna.Eof do begin

      VrednostPopusta := frmOdjava.VrednostPopustaStoritve(false,true);
      if Bally_prm then
        VrednostPopusta1 := frmOdjava.VrednostPopustaStoritve(true,true)
      else
        VrednostPopusta1 := 0;

      str(VrednostPopusta:16:5,PopustStr);
      str(VrednostPopusta1:16:5,PopustStr1);
//      str(VrednostPopusta:15:5,PopustStr);

      if Status = 0 then begin    { informativni raèun }
        if NewZap = 99 then   { odjava }
          dmSQL.Exec('update RACUN_STORITVE set VREDNOST_POPUSTA='+PopustStr+
                                             ', VREDNOST_POPUSTA_1='+PopustStr1+
                                             ', TIP_PLACILO_ID='+IntToStr(Zavezanec)+
                     ' where RACUN_ID='+IntToStr(Racun)+
                       ' and RACUN_ZAP='+IntToStr(Zapored)+
                       ' and POZICIJA='+IntToStr(sqlStorRacunaPOZICIJA.AsInteger), 'dbRecepc')
        else                  { odjava in novi zaporedni }
          dmSQL.Exec('update RACUN_STORITVE set RACUN_ZAP='+IntToStr(NewZap)+
                                             ', VREDNOST_POPUSTA='+PopustStr+
                                             ', VREDNOST_POPUSTA_1='+PopustStr1+
                                             ', TIP_PLACILO_ID='+IntToStr(Zavezanec)+
                     ' where RACUN_ID='+IntToStr(Racun)+
                       ' and RACUN_ZAP='+IntToStr(Zapored)+
                       ' and POZICIJA='+IntToStr(sqlStorRacunaPOZICIJA.AsInteger), 'dbRecepc');
      end
      else begin
        if NewZap = 99 then   { odjava }
          dmSQL.Exec('update RACUN_STORITVE set STATUS='+IntToStr(Status)+
                                             ', VREDNOST_POPUSTA='+PopustStr+
                                             ', VREDNOST_POPUSTA_1='+PopustStr1+
                                             ', TIP_PLACILO_ID='+IntToStr(Zavezanec)+
                     ' where RACUN_ID='+IntToStr(Racun)+
                       ' and RACUN_ZAP='+IntToStr(Zapored)+
                       ' and POZICIJA='+IntToStr(sqlStorRacunaPOZICIJA.AsInteger), 'dbRecepc')
        else                  { odjava in novi zaporedni }
          dmSQL.Exec('update RACUN_STORITVE set RACUN_ZAP='+IntToStr(NewZap)+
                                             ', STATUS='+IntToStr(Status)+
                                             ', VREDNOST_POPUSTA='+PopustStr+
                                             ', VREDNOST_POPUSTA_1='+PopustStr1+
                                             ', TIP_PLACILO_ID='+IntToStr(Zavezanec)+
                     ' where RACUN_ID='+IntToStr(Racun)+
                       ' and RACUN_ZAP='+IntToStr(Zapored)+
                       ' and POZICIJA='+IntToStr(sqlStorRacunaPOZICIJA.AsInteger), 'dbRecepc');
      end;

      sqlStorRacuna.Next;
    end;
    sqlStorRacuna.Close;
  end;
end;

procedure PrikaziOpozorijo(Pozor : boolean);
begin
  if Pozor then
    MessageDlg(PrevedenTekst('S stornacijo tega raèuna bo prišlo tudi do stornacije plaèila vrednostnega bona, '+#13#10+
                             'kar pomeni, da se znesek na raèunu vrednostnega bona povrne na prejšnje stanje !'),mtWarning,[mbOk],0);
end;

procedure PopraviZap_Status_plac(Racun,Zapored, NewZap,Status : Integer);
var
  Pozor : boolean;
begin
  Pozor := false;
  if (Status = 3) AND ((not AvansJeRacun_prm) OR AvansJePlacilo_prm) then begin { storno akontacije }
    with dmOdjava do begin
      sqlAkontacija.Close;
      sqlAkontacija.SQL.Clear;
      sqlAkontacija.SQL.Add('select * from RACUNI_PLACILA '+
                            'where RACUN_ID='+IntToStr(Racun)+
                             ' and RACUN_ZAP='+IntToStr(Zapored)+
                             ' and DATUM_UPDATE is not NULL '+
                             ' and (REZERVACIJA_ID>0 OR POGODBA_ID>0)');          //samo rezevacije in ne -PRIJAVA
      sqlAkontacija.Open;

      while not sqlAkontacija.EOF do begin
        if (sqlAkontacija.FieldByName('PREJEMEK').AsInteger = 1) OR AvansDnevnaBlokada_prm OR
           (sqlAkontacija.FieldByName('RCP_PLACILO_ID').Value <> null) then
          dmSQL.Exec('update RACUNI_PLACILA set RACUN_ID=0,RACUN_ZAP=0'+
                           ',ZNESEK=DEVIZNI_ZNESEK,NETO_ZNESEK=DEVIZNI_NETO_ZNESEK'+
                           ',DATUM_PLAC='+FormatSQLDate(0)+
                           ',POZICIJA='+IntToStr(NovaPozicija_plac(0,0))+
                   ' where RACUN_ID='+IntToStr(Racun)+
                     ' and RACUN_ZAP='+IntToStr(Zapored)+
                     ' and POZICIJA='+IntToStr(sqlAkontacija['POZICIJA']), 'dbRecepc')
        else
          dmSQL.Exec('update RACUNI_PLACILA set RACUN_ID=0,RACUN_ZAP=0,STATUS=0'+
                           ',ZNESEK=DEVIZNI_ZNESEK,NETO_ZNESEK=DEVIZNI_NETO_ZNESEK'+
                           ',DATUM_PLAC='+FormatSQLDate(0)+
                           ',POZICIJA='+IntToStr(NovaPozicija_plac(0,0))+
                   ' where RACUN_ID='+IntToStr(Racun)+
                     ' and RACUN_ZAP='+IntToStr(Zapored)+
                     ' and POZICIJA='+IntToStr(sqlAkontacija['POZICIJA']), 'dbRecepc');

        sqlAkontacija.Next;
      end;

      sqlAkontacija.Close;
    end;

{!!    dmSQL.Exec('update RACUNI_PLACILA set RACUN_ID=0,RACUN_ZAP=0,STATUS=0,'+
                      'DATUM_PLAC='+FormatSQLDate(0)+
               ' where RACUN_ID='+IntToStr(Racun)+
                 ' and RACUN_ZAP='+IntToStr(Zapored)+
                 ' and REZERVACIJA_ID<>0', 'dbRecepc');}
  end;

//Igor TB
  if (Status = 3) AND TB_prm then begin    { storno TB }
    with dmOdjava do begin
      sqlAkontacija.Close;
      sqlAkontacija.SQL.Clear;
      sqlAkontacija.SQL.Add('select RACUNI_PLACILA.TIP_PLACILO_ID, RACUNI_PLACILA.CMP_GOST_ID, RACUNI_PLACILA.STR_MESTO, RACUNI_PLACILA.STEVILKA, RACUNI_PLACILA.ZNESEK '+
                             ' from RACUNI_PLACILA '+
                            ' where RACUNI_PLACILA.TIP_PLACILO_ID in ('+IntToStr(PlaciloTB_prm)+','+IntToStr(PlaciloTB21_prm)+')'+
                              ' and RACUN_ID='+IntToStr(Racun)+
                              ' and RACUN_ZAP='+IntToStr(Zapored));
      sqlAkontacija.Open;

      while not sqlAkontacija.EOF do begin
        if (sqlAkontacija.FieldByName('STEVILKA').AsString <> '') then begin

          frmPlacila.StornoTBon(sqlAkontacija.FieldByName('CMP_GOST_ID').AsInteger,
                                sqlAkontacija.FieldByName('STR_MESTO').AsInteger,
                                sqlAkontacija.FieldByName('TIP_PLACILO_ID').AsInteger,
                                sqlAkontacija.FieldByName('STEVILKA').AsString);

          dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                         'STORNO TB PLAÈILO RAÈUNA - R:'+
                         IntToStr(Racun)+'/'+
                         IntToStr(Zapored)+
                         ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                         ' - '  +ImeGosta_1 + ' - ' +
                         ' TB:'+ sqlAkontacija.FieldByName('STEVILKA').AsString +'  '+
                         FormatFloat('###,###,##0.00',sqlAkontacija.FieldByName('ZNESEK').Value));
        end;

        sqlAkontacija.Next;
      end;
      sqlAkontacija.Close;
    end;
  end;

  if (Status = 3) AND DarilniBonDLL_prm then begin    { storno darilni bon }
    with dmOdjava do begin
      sqlAkontacija.Close;
      sqlAkontacija.SQL.Clear;
      sqlAkontacija.SQL.Add('select RACUNI_PLACILA.STEVILKA, RACUNI_PLACILA.ZNESEK '+
                             ' from RACUNI_PLACILA, PLACILO '+
                            ' where RACUNI_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID '+
                              ' and PLACILO.METODA = 5 '+
                              ' and RACUN_ID='+IntToStr(Racun)+
                              ' and RACUN_ZAP='+IntToStr(Zapored));
      sqlAkontacija.Open;

      while not sqlAkontacija.EOF do begin
        if (sqlAkontacija.FieldByName('STEVILKA').AsString <> '') then begin

          PrikaziOpozorijo(Pozor);
          Pozor := false;

          if not DarilniBonBrezDLL_prm then begin

            if not BonDLL_aktiv then
              BonDLL_aktiv := InitBonDLL;

            Fstorno_korisceno(StrToInt(sqlAkontacija.FieldByName('STEVILKA').AsString), sqlAkontacija.FieldByName('ZNESEK').Value);
          end
          else begin
            BonStorno_korisceno(StrToInt(sqlAkontacija.FieldByName('STEVILKA').AsString), sqlAkontacija.FieldByName('ZNESEK').Value);
          end;

          dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                         'STORNO BON PLAÈILO RAÈUNA - R:'+
                         IntToStr(Racun)+'/'+
                         IntToStr(Zapored)+
                         ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                         ' - '  +ImeGosta_1 + ' - ' +
                         ' BON:'+ sqlAkontacija.FieldByName('STEVILKA').AsString +'  '+
                         FormatFloat('###,###,##0.00',sqlAkontacija.FieldByName('ZNESEK').Value));
        end;

        sqlAkontacija.Next;
      end;
      sqlAkontacija.Close;
    end;
  end;

  if (Status = 3) AND Kuponi_prm then begin    { storno kupon }
    with dmOdjava do begin
      sqlAkontacija.Close;
      sqlAkontacija.SQL.Clear;
      sqlAkontacija.SQL.Add('select RACUNI_PLACILA.VRSTA_REKLAME, RACUNI_PLACILA.STEVILKA, RACUNI_PLACILA.ZNESEK '+
                             ' from RACUNI_PLACILA, PLACILO '+
                            ' where RACUNI_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID '+
                              ' and PLACILO.METODA = 10 '+
                              ' and RACUN_ID='+IntToStr(Racun)+
                              ' and RACUN_ZAP='+IntToStr(Zapored));
      sqlAkontacija.Open;

      while not sqlAkontacija.EOF do begin
        if (sqlAkontacija.FieldByName('STEVILKA').AsString <> '') then begin

          Storno_KoristiKupon(sqlAkontacija.FieldByName('VRSTA_REKLAME').AsInteger,sqlAkontacija.FieldByName('STEVILKA').AsString, sqlAkontacija.FieldByName('ZNESEK').Value);
          dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                         'STORNO KUPON PLAÈILO RAÈUNA - R:'+
                         IntToStr(Racun)+'/'+
                         IntToStr(Zapored)+
                         ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                         ' - '  +ImeGosta_1 + ' - ' +
                         ' KUPON:'+ sqlAkontacija.FieldByName('STEVILKA').AsString +'  '+
                         FormatFloat('###,###,##0.00',sqlAkontacija.FieldByName('ZNESEK').Value));
        end;

        sqlAkontacija.Next;
      end;
      sqlAkontacija.Close;
    end;
  end;

  if (Status = 3) AND Bon_kartica_prm then begin    { storno kupon }
    with dmOdjava do begin
      sqlAkontacija.Close;
      sqlAkontacija.SQL.Clear;
      sqlAkontacija.SQL.Add('select RACUNI_PLACILA.VRSTA_REKLAME, RACUNI_PLACILA.STEVILKA, RACUNI_PLACILA.ZNESEK '+
                             ' from RACUNI_PLACILA, PLACILO '+
                            ' where RACUNI_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID '+
                              ' and PLACILO.METODA = 14 '+
                              ' and RACUN_ID='+IntToStr(Racun)+
                              ' and RACUN_ZAP='+IntToStr(Zapored));
      sqlAkontacija.Open;

      while not sqlAkontacija.EOF do begin
        if (sqlAkontacija.FieldByName('STEVILKA').AsString <> '') then begin

          Storno_KoristiBon_kartica(sqlAkontacija.FieldByName('STEVILKA').AsString, sqlAkontacija.FieldByName('ZNESEK').Value);
          dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                         'STORNO BON PLAÈILO RAÈUNA - R:'+
                         IntToStr(Racun)+'/'+
                         IntToStr(Zapored)+
                         ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                         ' - '  +ImeGosta_1 + ' - ' +
                         ' BON:'+ sqlAkontacija.FieldByName('STEVILKA').AsString +'  '+
                         FormatFloat('###,###,##0.00',sqlAkontacija.FieldByName('ZNESEK').Value));
        end;

        sqlAkontacija.Next;
      end;
      sqlAkontacija.Close;
    end;
  end;

  if (Status = 3) AND Dobroimetje_prm then begin    { storno kupon }
    with dmOdjava do begin
      sqlAkontacija.Close;
      sqlAkontacija.SQL.Clear;
      sqlAkontacija.SQL.Add('select RACUNI_PLACILA.VRSTA_REKLAME, RACUNI_PLACILA.STEVILKA, RACUNI_PLACILA.M_REF, RACUNI_PLACILA.ZNESEK '+
                             ' from RACUNI_PLACILA, PLACILO '+
                            ' where RACUNI_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID '+
                              ' and PLACILO.METODA = 15 '+
                              ' and RACUN_ID='+IntToStr(Racun)+
                              ' and RACUN_ZAP='+IntToStr(Zapored));
      sqlAkontacija.Open;

      while not sqlAkontacija.EOF do begin
        if (sqlAkontacija.FieldByName('STEVILKA').AsString <> '') AND (sqlAkontacija.FieldByName('M_REF').AsString <> '') then begin

          Storno_KoristiDobroimetje(sqlAkontacija.FieldByName('M_REF').AsString, sqlAkontacija.FieldByName('ZNESEK').Value);
          dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                         'STORNO DOBROIMETJE RAÈUNA - R:'+
                         IntToStr(Racun)+'/'+
                         IntToStr(Zapored)+
                         ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                         ' - '  +ImeGosta_1 + ' - ' +
                         ' DOBROIMETJE:'+ sqlAkontacija.FieldByName('STEVILKA').AsString +'  '+
                         FormatFloat('###,###,##0.00',sqlAkontacija.FieldByName('ZNESEK').Value));
        end;

        sqlAkontacija.Next;
      end;
      sqlAkontacija.Close;
    end;
  end;

  if (Status = 3) AND mBillsAktiven_prm then begin    { storno mBills }
    with dmOdjava do begin
      sqlAkontacija.Close;
      sqlAkontacija.SQL.Clear;
      sqlAkontacija.SQL.Add('select RACUNI_PLACILA.VRSTA_REKLAME, RACUNI_PLACILA.STEVILKA, RACUNI_PLACILA.M_REF, RACUNI_PLACILA.ZNESEK '+
                             ' from RACUNI_PLACILA, PLACILO '+
                            ' where RACUNI_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID '+
                              ' and PLACILO.METODA = 16 '+
                              ' and RACUN_ID='+IntToStr(Racun)+
                              ' and RACUN_ZAP='+IntToStr(Zapored));
      sqlAkontacija.Open;

      while not sqlAkontacija.EOF do begin
        if (sqlAkontacija.FieldByName('STEVILKA').AsString <> '') {AND (sqlAkontacija.FieldByName('M_REF').AsString <> '')} then begin

          mBillsStorno(Racun*100+Zapored,
                       sqlAkontacija.FieldByName('ZNESEK').AsCurrency,
                       sqlAkontacija.FieldByName('STEVILKA').AsString, 'H');
          dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                         'STORNO MBILLS RAÈUNA - R:'+
                         IntToStr(Racun)+'/'+
                         IntToStr(Zapored)+
                         ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                         ' - '  +ImeGosta_1 + ' - ' +
                         ' MBILLS:'+ sqlAkontacija.FieldByName('STEVILKA').AsString +'  '+
                         FormatFloat('###,###,##0.00',sqlAkontacija.FieldByName('ZNESEK').Value));
        end;

        sqlAkontacija.Next;
      end;
      sqlAkontacija.Close;
    end;
  end;

  if Status=0 then
    dmSQL.Exec('update RACUNI_PLACILA set RACUN_ZAP='+IntToStr(NewZap)+
               ' where RACUN_ID='+IntToStr(Racun)+
                 ' and RACUN_ZAP='+IntToStr(Zapored), 'dbRecepc')
  else if UpdateAvansOseba_prm then
    dmSQL.Exec('update RACUNI_PLACILA set RACUN_ZAP='+IntToStr(NewZap)+
                                       ', STATUS='+IntToStr(Status)+
                                       ', OSEBA_ID='+IntToStr(dmOdjava.TekocaOseba)+
               ' where RACUN_ID='+IntToStr(Racun)+
                 ' and RACUN_ZAP='+IntToStr(Zapored), 'dbRecepc')
  else
    dmSQL.Exec('update RACUNI_PLACILA set RACUN_ZAP='+IntToStr(NewZap)+
                                       ', STATUS='+IntToStr(Status)+
               ' where RACUN_ID='+IntToStr(Racun)+
                 ' and RACUN_ZAP='+IntToStr(Zapored), 'dbRecepc');

  {if Obdelaj_EMA_prm then begin
    try
      dmSQL.Exec('update SLIP_EMA set STEVILKA_RACUNA='+IntToStr((Racun*100)+NewZap)+
                 ' where PROJEKT_ID = 2 '+
                   ' and STEVILKA_RACUNA='+IntToStr((Racun*100)+Zapored), 'dbRecepc');
    except
    end;
  end;}
end;

procedure PopraviStatus_stor(Racun,Zapored ,Status : Integer);
begin
  dmSQL.Exec('update RACUN_STORITVE set STATUS='+IntToStr(Status)+
             ' where RACUN_ID='+IntToStr(Racun)+
               ' and RACUN_ZAP='+IntToStr(Zapored), 'dbRecepc');
end;

{procedure PopraviTipPlac_stor(Racun,Zapored ,Zavezanec : Integer);
begin
  dmSQL.Exec('update RACUN_STORITVE set TIP_PLACILO_ID='+IntToStr(Zavezanec)+
             ' where RACUN_ID='+IntToStr(Racun)+
               ' and RACUN_ZAP='+IntToStr(Zapored), 'dbRecepc');
end;}

procedure PopraviStatus_plac(Racun,Zapored ,Status : Integer);
var
  Pozor : boolean;
begin
  Pozor := false;
  if (Status = 3) AND ((not AvansJeRacun_prm) OR AvansJePlacilo_prm) then begin { storno akontacije }
    with dmOdjava do begin
      sqlAkontacija.Close;
      sqlAkontacija.SQL.Clear;
      sqlAkontacija.SQL.Add('select * from RACUNI_PLACILA '+
                            'where RACUN_ID='+IntToStr(Racun)+
                             ' and RACUN_ZAP='+IntToStr(Zapored)+
                             ' and DATUM_UPDATE is not NULL '+
                             ' and (REZERVACIJA_ID>0 OR POGODBA_ID>0)');        //samo rezevacije in ne -PRIJAVA
      sqlAkontacija.Open;

      while not sqlAkontacija.EOF do begin
        if (sqlAkontacija.FieldByName('PREJEMEK').AsInteger = 1) OR AvansDnevnaBlokada_prm OR
           (sqlAkontacija.FieldByName('RCP_PLACILO_ID').Value <> null) then
          dmSQL.Exec('update RACUNI_PLACILA set RACUN_ID=0,RACUN_ZAP=0'+
                           ',ZNESEK=DEVIZNI_ZNESEK,NETO_ZNESEK=DEVIZNI_NETO_ZNESEK'+
                           ',DATUM_PLAC='+FormatSQLDate(0)+
                           ',POZICIJA='+IntToStr(NovaPozicija_plac(0,0))+
                   ' where RACUN_ID='+IntToStr(Racun)+
                     ' and RACUN_ZAP='+IntToStr(Zapored)+
                     ' and POZICIJA='+IntToStr(sqlAkontacija['POZICIJA']), 'dbRecepc')
        else
          dmSQL.Exec('update RACUNI_PLACILA set RACUN_ID=0,RACUN_ZAP=0,STATUS=0'+
                           ',ZNESEK=DEVIZNI_ZNESEK,NETO_ZNESEK=DEVIZNI_NETO_ZNESEK'+
                           ',DATUM_PLAC='+FormatSQLDate(0)+
                           ',POZICIJA='+IntToStr(NovaPozicija_plac(0,0))+
                   ' where RACUN_ID='+IntToStr(Racun)+
                     ' and RACUN_ZAP='+IntToStr(Zapored)+
                     ' and POZICIJA='+IntToStr(sqlAkontacija['POZICIJA']), 'dbRecepc');

        sqlAkontacija.Next;
      end;
      sqlAkontacija.Close;
    end;
{!!    dmSQL.Exec('update RACUNI_PLACILA set RACUN_ID=0,RACUN_ZAP=0,STATUS=0,'+
                      'DATUM_PLAC='+FormatSQLDate(0)+
               ' where RACUN_ID='+IntToStr(Racun)+
                 ' and RACUN_ZAP='+IntToStr(Zapored)+
                 ' and REZERVACIJA_ID<>0', 'dbRecepc');}
  end;

//Igor TB
  if (Status = 3) AND TB_prm then begin    { storno TB }
    with dmOdjava do begin
      sqlAkontacija.Close;
      sqlAkontacija.SQL.Clear;
      sqlAkontacija.SQL.Add('select RACUNI_PLACILA.TIP_PLACILO_ID, RACUNI_PLACILA.CMP_GOST_ID, RACUNI_PLACILA.STR_MESTO, RACUNI_PLACILA.STEVILKA, RACUNI_PLACILA.ZNESEK '+
                             ' from RACUNI_PLACILA '+
                            ' where RACUNI_PLACILA.TIP_PLACILO_ID in ('+IntToStr(PlaciloTB_prm)+','+IntToStr(PlaciloTB21_prm)+')'+
                              ' and RACUN_ID='+IntToStr(Racun)+
                              ' and RACUN_ZAP='+IntToStr(Zapored));
      sqlAkontacija.Open;

      while not sqlAkontacija.EOF do begin
        if (sqlAkontacija.FieldByName('STEVILKA').AsString <> '') then begin

          frmPlacila.StornoTBon(sqlAkontacija.FieldByName('CMP_GOST_ID').AsInteger,
                                sqlAkontacija.FieldByName('STR_MESTO').AsInteger,
                                sqlAkontacija.FieldByName('TIP_PLACILO_ID').AsInteger,
                                sqlAkontacija.FieldByName('STEVILKA').AsString);

          dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                         'STORNO TB PLAÈILO RAÈUNA - R:'+
                         IntToStr(Racun)+'/'+
                         IntToStr(Zapored)+
                         ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                         ' - '  +ImeGosta_1 + ' - ' +
                         ' TB:'+ sqlAkontacija.FieldByName('STEVILKA').AsString +'  '+
                         FormatFloat('###,###,##0.00',sqlAkontacija.FieldByName('ZNESEK').Value));
        end;

        sqlAkontacija.Next;
      end;
      sqlAkontacija.Close;
    end;
  end;


  if (Status = 3) AND DarilniBonDLL_prm then begin    { storno darilni bon }
    with dmOdjava do begin
      sqlAkontacija.Close;
      sqlAkontacija.SQL.Clear;
      sqlAkontacija.SQL.Add('select RACUNI_PLACILA.STEVILKA, RACUNI_PLACILA.ZNESEK '+
                             ' from RACUNI_PLACILA, PLACILO '+
                            ' where RACUNI_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID '+
                              ' and PLACILO.METODA = 5 '+
                              ' and RACUN_ID='+IntToStr(Racun)+
                              ' and RACUN_ZAP='+IntToStr(Zapored));
      sqlAkontacija.Open;

      while not sqlAkontacija.EOF do begin
        if (sqlAkontacija.FieldByName('STEVILKA').AsString <> '') then begin

          PrikaziOpozorijo(Pozor);
          Pozor := false;

          if not DarilniBonBrezDLL_prm then begin

            if not BonDLL_aktiv then
              BonDLL_aktiv := InitBonDLL;

            Fstorno_korisceno(StrToInt(sqlAkontacija.FieldByName('STEVILKA').AsString), sqlAkontacija.FieldByName('ZNESEK').Value);
          end
          else begin
            BonStorno_korisceno(StrToInt(sqlAkontacija.FieldByName('STEVILKA').AsString), sqlAkontacija.FieldByName('ZNESEK').Value);
          end;

          dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                         'STORNO BON PLAÈILO RAÈUNA - R:'+
                         IntToStr(Racun)+'/'+
                         IntToStr(Zapored)+
                         ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                         ' - '  +ImeGosta_1 + ' - ' +
                         ' BON:'+ sqlAkontacija.FieldByName('STEVILKA').AsString +'  '+
                         FormatFloat('###,###,##0.00',sqlAkontacija.FieldByName('ZNESEK').Value));
        end;

        sqlAkontacija.Next;
      end;
      sqlAkontacija.Close;
    end;
  end;

  if (Status = 3) AND Kuponi_prm then begin    { storno kupon }
    with dmOdjava do begin
      sqlAkontacija.Close;
      sqlAkontacija.SQL.Clear;
      sqlAkontacija.SQL.Add('select RACUNI_PLACILA.VRSTA_REKLAME, RACUNI_PLACILA.STEVILKA, RACUNI_PLACILA.ZNESEK '+
                             ' from RACUNI_PLACILA, PLACILO '+
                            ' where RACUNI_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID '+
                              ' and PLACILO.METODA = 10 '+
                              ' and RACUN_ID='+IntToStr(Racun)+
                              ' and RACUN_ZAP='+IntToStr(Zapored));
      sqlAkontacija.Open;

      while not sqlAkontacija.EOF do begin
        if (sqlAkontacija.FieldByName('STEVILKA').AsString <> '') then begin

          Storno_KoristiKupon(sqlAkontacija.FieldByName('VRSTA_REKLAME').AsInteger,sqlAkontacija.FieldByName('STEVILKA').AsString, sqlAkontacija.FieldByName('ZNESEK').Value);
          dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                         'STORNO KUPON PLAÈILO RAÈUNA - R:'+
                         IntToStr(Racun)+'/'+
                         IntToStr(Zapored)+
                         ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                         ' - '  +ImeGosta_1 + ' - ' +
                         ' KUPON:'+ sqlAkontacija.FieldByName('STEVILKA').AsString +'  '+
                         FormatFloat('###,###,##0.00',sqlAkontacija.FieldByName('ZNESEK').Value));
        end;

        sqlAkontacija.Next;
      end;
      sqlAkontacija.Close;
    end;
  end;

  if (Status = 3) AND Bon_kartica_prm then begin    { storno kupon }
    with dmOdjava do begin
      sqlAkontacija.Close;
      sqlAkontacija.SQL.Clear;
      sqlAkontacija.SQL.Add('select RACUNI_PLACILA.VRSTA_REKLAME, RACUNI_PLACILA.STEVILKA, RACUNI_PLACILA.ZNESEK '+
                             ' from RACUNI_PLACILA, PLACILO '+
                            ' where RACUNI_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID '+
                              ' and PLACILO.METODA = 14 '+
                              ' and RACUN_ID='+IntToStr(Racun)+
                              ' and RACUN_ZAP='+IntToStr(Zapored));
      sqlAkontacija.Open;

      while not sqlAkontacija.EOF do begin
        if (sqlAkontacija.FieldByName('STEVILKA').AsString <> '') then begin

          Storno_KoristiBon_kartica(sqlAkontacija.FieldByName('STEVILKA').AsString, sqlAkontacija.FieldByName('ZNESEK').Value);
          dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                         'STORNO BON PLAÈILO RAÈUNA - R:'+
                         IntToStr(Racun)+'/'+
                         IntToStr(Zapored)+
                         ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                         ' - '  +ImeGosta_1 + ' - ' +
                         ' BON:'+ sqlAkontacija.FieldByName('STEVILKA').AsString +'  '+
                         FormatFloat('###,###,##0.00',sqlAkontacija.FieldByName('ZNESEK').Value));
        end;

        sqlAkontacija.Next;
      end;
      sqlAkontacija.Close;
    end;
  end;

  if (Status = 3) AND Dobroimetje_prm then begin    { storno kupon }
    with dmOdjava do begin
      sqlAkontacija.Close;
      sqlAkontacija.SQL.Clear;
      sqlAkontacija.SQL.Add('select RACUNI_PLACILA.VRSTA_REKLAME, RACUNI_PLACILA.STEVILKA, RACUNI_PLACILA.M_REF, RACUNI_PLACILA.ZNESEK '+
                             ' from RACUNI_PLACILA, PLACILO '+
                            ' where RACUNI_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID '+
                              ' and PLACILO.METODA = 15 '+
                              ' and RACUN_ID='+IntToStr(Racun)+
                              ' and RACUN_ZAP='+IntToStr(Zapored));
      sqlAkontacija.Open;

      while not sqlAkontacija.EOF do begin
        if (sqlAkontacija.FieldByName('STEVILKA').AsString <> '') AND (sqlAkontacija.FieldByName('M_REF').AsString <> '') then begin

          Storno_KoristiDobroimetje(sqlAkontacija.FieldByName('M_REF').AsString, sqlAkontacija.FieldByName('ZNESEK').Value);
          dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                         'STORNO DOBROIMETJE RAÈUNA - R:'+
                         IntToStr(Racun)+'/'+
                         IntToStr(Zapored)+
                         ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                         ' - '  +ImeGosta_1 + ' - ' +
                         ' DOBROIMETJE:'+ sqlAkontacija.FieldByName('STEVILKA').AsString +'  '+
                         FormatFloat('###,###,##0.00',sqlAkontacija.FieldByName('ZNESEK').Value));
        end;

        sqlAkontacija.Next;
      end;
      sqlAkontacija.Close;
    end;
  end;

  if (Status = 3) AND mBillsAktiven_prm then begin    { storno mBills }
    with dmOdjava do begin
      sqlAkontacija.Close;
      sqlAkontacija.SQL.Clear;
      sqlAkontacija.SQL.Add('select RACUNI_PLACILA.VRSTA_REKLAME, RACUNI_PLACILA.STEVILKA, RACUNI_PLACILA.M_REF, RACUNI_PLACILA.ZNESEK '+
                             ' from RACUNI_PLACILA, PLACILO '+
                            ' where RACUNI_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID '+
                              ' and PLACILO.METODA = 16 '+
                              ' and RACUN_ID='+IntToStr(Racun)+
                              ' and RACUN_ZAP='+IntToStr(Zapored));
      sqlAkontacija.Open;

      while not sqlAkontacija.EOF do begin
        if (sqlAkontacija.FieldByName('STEVILKA').AsString <> '') {AND (sqlAkontacija.FieldByName('M_REF').AsString <> '')} then begin

          mBillsStorno(Racun*100+Zapored,
                       sqlAkontacija.FieldByName('ZNESEK').AsCurrency,
                       sqlAkontacija.FieldByName('STEVILKA').AsString, 'H');
          dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                         'STORNO MBILLS RAÈUNA - R:'+
                         IntToStr(Racun)+'/'+
                         IntToStr(Zapored)+
                         ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                         ' - '  +ImeGosta_1 + ' - ' +
                         ' MBILLS:'+ sqlAkontacija.FieldByName('STEVILKA').AsString +'  '+
                         FormatFloat('###,###,##0.00',sqlAkontacija.FieldByName('ZNESEK').Value));
        end;

        sqlAkontacija.Next;
      end;
      sqlAkontacija.Close;
    end;
  end;

  if Status<>0 then begin
    if UpdateAvansOseba_prm then
      dmSQL.Exec('update RACUNI_PLACILA set STATUS='+IntToStr(Status)+
                                         ', OSEBA_ID='+IntToStr(dmOdjava.TekocaOseba)+
                 ' where RACUN_ID='+IntToStr(Racun)+
                   ' and RACUN_ZAP='+IntToStr(Zapored), 'dbRecepc')
    else
      dmSQL.Exec('update RACUNI_PLACILA set STATUS='+IntToStr(Status)+
                 ' where RACUN_ID='+IntToStr(Racun)+
                   ' and RACUN_ZAP='+IntToStr(Zapored), 'dbRecepc');
  end;
end;

procedure PopraviStatus_prij(Racun,Zapored ,Status : Integer);
begin
  with dmOdjava do
    if Status = 1 then begin { odjava }
      if OdjaviGosta AND (Zapored<>0) AND (Prijava_id_odjavi<>0) then
          { odjava in ni koncni racun ---- postavi STATUS=2 }
        dmSQL.Exec('update RACUN_PRIJAVE set PRISTOP_ZAP='+IntToStr(Zapored)+
                                          ', STATUS=2'+
                   ' where RACUN_ID='+IntToStr(Racun)+
                     ' and PRIJAVA_ID='+IntToStr(Prijava_id_odjavi)+
                     ' and PRISTOP_ZAP='+IntToStr(99), 'dbRecepc');

      if Hotelski_prosti = 0 then begin
            { zapri zapis odjavljenih gostov ---- postavi STATUS=Zaporedni }
        dmSQL.Exec('update PRIJAVA_ODJAVA set STATUS='+IntToStr(Zapored)+
                   ' where PRIJAVA_ID_ODJ in (select PRIJAVA_ID from RACUN_PRIJAVE '+
                                             ' where RACUN_ID='+IntToStr(Racun)+
                                               ' and STATUS=99)', 'dbRecepc');

            { za odjavljene goste ---- postavi STATUS=5 }
        dmSQL.Exec(KonvertSQL.Prevedi_SQL(
                   'update RACUN_PRIJAVE set PRISTOP_ZAP=decode(PRISTOP_ZAP,99,'+IntToStr(Zapored)+',PRISTOP_ZAP)'+
                                          ', STATUS=5'+
                   ' where RACUN_ID='+IntToStr(Racun)+
                     ' and STATUS='+IntToStr(99)), 'dbRecepc');
      end;


      dmSQL.Exec('update RACUN_PRIJAVE set PRISTOP_ZAP='+IntToStr(Zapored)+
                                        ', STATUS='+IntToStr(Status)+
                 ' where RACUN_ID='+IntToStr(Racun)+
                   ' and PRISTOP_ZAP='+IntToStr(99), 'dbRecepc');
    end
    else begin               { storno }
          { odpri zapis odjavljenih gostov ---- postavi STATUS=NULL }
    {  dmSQL.Exec('update PRIJAVA_ODJAVA set STATUS=NULL'+
                 ' where STATUS='+IntToStr(Zapored)+
                   ' and PRIJAVA_ID_ODJ in (select PRIJAVA_ID from RACUN_PRIJAVE '+
                                           ' where RACUN_ID='+IntToStr(Racun)+
                                             ' and STATUS=5)', 'dbRecepc');


      dmSQL.Exec('update RACUN_PRIJAVE set STATUS='+IntToStr(Status)+
                 ' where RACUN_ID='+IntToStr(Racun)+
                   ' and PRISTOP_ZAP='+IntToStr(Zapored), 'dbRecepc'); }
    end;
end;

  function JeCRM_racun : boolean;
  begin
    with dmOdjava do
      if (dmOdjava.tblRacuni['STATUS']=0) OR
//         (dmOdjava.tblRacuni['STATUS']=4) OR
         ((dmOdjava.tblRacuni['STATUS']=4) AND (dmOdjava.tblRacuni.State = dsEdit)) OR
         (StornoPlacila AND (dmOdjava.tblRacuni.State = dsEdit) { (dmOdjava.OrgCRM_placilo <> PlaciloRacuna_CRM(tblRacuniRACUN_ID.AsInteger, tblRacuniRACUN_ZAP.AsInteger)}) then begin

        Result := (tblRacuni['JeCRM'] = 1) AND
                  ( (PlaciloRacuna_CRM(tblRacuniRACUN_ID.AsInteger, tblRacuniRACUN_ZAP.AsInteger) = 1) OR
                   {!!!} (CRM_VrKoristi_all <> 0)
                  );

        if Result then
          tblRacuniCRM_ID.AsFloat := tblRacuniGOST_ID.AsFloat
        else
          tblRacuni['CRM_ID'] := null;
      end
      else
//        Result := tblRacuniCRM_ID.AsFloat > 0;
        Result := tblRacuni['CRM_ID'] > 0;
  end;

procedure TfrmOdjava.PostaviSkupneVrednosti;
var
  VR : double;

  procedure ObdelajVR_BB;
  var
    Stavek : string;
  begin
    sqlVR_BB.Close;
    sqlVR_BB.paramByName('Rac').AsInteger:=dmOdjava.tblRacuniRACUN_ID.AsInteger;
    sqlVR_BB.paramByName('Zap').AsInteger:=dmOdjava.tblRacuniRACUN_ZAP.AsInteger;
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
  with dmOdjava do begin
    DolociZnesekSkupajRacuna;

    if PrikazDeviznaCena OR UpostevajVLT_CPT_prm OR (SifraHIT_Tocke_prm<>0) OR SAVA_Tocka_prm then begin

      if SAVA_Tocka_prm then begin
        if JeCRM_racun then begin
          if (tblRacuni['STATUS']=0) OR (tblRacuni['STATUS']=4) OR
             (StornoPlacila AND (OrgCRM_placilo <> PlaciloRacuna_CRM(tblRacuniRACUN_ID.AsInteger, tblRacuniRACUN_ZAP.AsInteger)))then begin
            PopraviZap_Status_Proc_stor(tblRacuni['RACUN_ID'],
                                        tblRacuni['RACUN_ZAP'], 99, 0);
        //  dmOdjava.OdpriRacunStoritve;
          end;

          VR := dmOdjava.VrednostTock(tblRacuniSTATUS.AsInteger);
          DeviznaVrednost.Text := 'Kapljic: ' +
            FormatFloat('##,###,##0.00', VR);// + ' EUR ';
          frmOdjava.DeviznaVrednost.Visible := true;
        end
        else
          frmOdjava.DeviznaVrednost.Visible := false;
      end

      else if (SifraHIT_Tocke_prm<>0) and (Valuta_id = SifraHIT_Tocke_prm) then begin

        VR := dmOdjava.DiskontVrednost;
        DeviznaVrednost.Text := 'CMP ' +
          FormatFloat('##,###,##0.00', VR);// + ' EUR ';
{        DeviznaVrednost.Text := 'CMP ' +
          FormatFloat('##,###,##0.00', VR) + ' EUR   /   ' + FormatFloat('##,###,##0', Int(VR * Tecaj)) + ' ' + OznakaValute; }

      {  DeviznaVrednost.Text := '  ' +
          FormatFloat('##,###,##0', Int(tblRacuni['SkupajStoritve'] * Tecaj)) + ' ' +OznakaValute; }
      end
      else if EuroAktiven_prm then   { euro - teèajnica }
        DeviznaVrednost.Text := '  ' +
          FormatFloat('##,###,##0.00', tblRacuni['ZNESEK_RACUNA'] * Tecaj) + ' ' +OznakaValute
      else
        DeviznaVrednost.Text := '  ' +
          FormatFloat('##,###,##0.00', tblRacuni['ZNESEK_RACUNA'] / Tecaj) + ' ' +OznakaValute;
    end;

//    ObdelajVR_BB;
  end;
end;


function PogojiOK(var StopBiv : boolean) : boolean;
var
  Stavek : string;
begin
  Result := true;
  StopBiv := false;

// Igor 07.06.2017 >>
  if dmOdjava.BlokadaPetSob then
    Result := false;
// Igor 07.06.2017 <<

  if Lyoness_prm AND (dmOdjava.tblRacuniLYONESS_ID.AsString<>'') then
    Result := false;

  if (dmOdjava.tblRacuniNAZIV_PARTNER.AsString <> '') OR
     ( (dmOdjava.ImeGosta_1 <> '') AND (dmOdjava.ImeGosta_1 <> dmOdjava.tblRacuniImeGosta.AsString) ) OR
     (dmOdjava.ImeGosta_2 <> '') then
    Result := false;

  if Result then begin

    if OmejiTabetaTG_TP_PK_prm then begin

      Stavek := 'select distinct NI_CRM '+
                  'from ('+StavekTabetaTG_TP_PK+') T '+
                 'where TIP_GOST_ID='+IntToStr(dmOdjava.tblRacuniTipGosta.AsInteger)+
                  ' and TIP_PROGRAM_ID='+inttostr(dmOdjava.tblRacuniTipPrograma.AsInteger)+
                  ' and TIP_PK_ID='+inttostr(dmOdjava.tblRacuniProdajniKanal.AsInteger)+
                  ' and coalesce(NI_CRM,0) <> 0 ';
      Stavek := StrFunc.Replace(Stavek, ':Obrat', IntToStr(dmOdjava.tblRacuniOBRAT_ID.AsInteger), False);

      dmsql.query(KonvertSQL.Prevedi_SQL(Stavek),'dbRecepc');
      if (not dmSQL.Prazno) AND
         (dmSQL.SQL.FieldByName('NI_CRM').AsInteger = 1) then

        StopBiv := true;


    end
    else begin

      dmsql.Query('SELECT TIP_PK_ID,NI_CRM FROM TIP_PRODKANAL WHERE TIP_PK_ID='+inttostr(dmOdjava.tblRacuniProdajniKanal.AsInteger),'dbRecepc');
      if (not dmSQL.Prazno) AND
         (dmSQL.SQL.FieldByName('TIP_PK_ID').AsInteger = dmOdjava.tblRacuniProdajniKanal.AsInteger) AND
         (dmSQL.SQL.FieldByName('NI_CRM').AsInteger = 1) then

        StopBiv := true;
      //Result := false;
    end;
  end;
end;


procedure ObdelajTocke(Racun,Zapored, Prijava : Integer; Gost : Double; Gor_dol : Integer);
var
  StopBivanje : boolean;
  vr_tock_racuna,vr_kor_racuna,vr_stanje_gosta : double;
//  I: TdmOdjava;
  Iti : integer;
begin
  if SAVA_Tocka_prm AND (dmOdjava.tblRacuni['CRM_ID'] > 0) {JeCRM_gost} {AND PogojiOK(StopBivanje)} then begin
    with dmOdjava do begin
      if Gor_dol = 1 then begin
        try
          if PogojiOK(StopBivanje) then begin  { Nove toèke }

            dmSQL.Query('select R.GOST_ID, (RS.KOLICINA*RS.CENA_SIT)-nvl(RS.VREDNOST_POPUSTA,0) as ZNESEK, '+
                               'R.OBRAT_ID, R.RACUN_ID, R.RACUN_ZAP, R.DATUM_RACUNA, RS.STORITEV_ID, RS.VRSTA_STORITVE, RS.IZPIS_DANE, '+
                               'CRM_TOCKE(R.GOST_ID,(RS.KOLICINA*RS.CENA_SIT)-nvl(RS.VREDNOST_POPUSTA,0),R.OBRAT_ID,1,R.RACUN_ID,R.DATUM_RACUNA,RS.STORITEV_ID,RS.VRSTA_STORITVE,R.RACUN_ZAP,1) CRM_TOCKE '+
                         ' from RACUNI R, RACUN_STORITVE RS, STORITEV S '+
                        ' where nvl(S.NI_CRM,0) <> 1 '+
                          ' and RS.VRSTA_STORITVE = S.VRSTA_STORITVE '+
                          ' and RS.STORITEV_ID = S.STORITEV_ID '+
                          ' and R.RACUN_ID = RS.RACUN_ID '+
                          ' and R.RACUN_ZAP = RS.RACUN_ZAP '+
                          ' and R.RACUN_ID = '+IntToStr(Racun)+
                          ' and R.RACUN_ZAP = '+IntToStr(Zapored), 'dbRecepc');

            if (Length(CrmGosti)>1) and (tblRacuniCRM_DELITEV_TOCK.AsFloat = 1) then begin

              for Iti := 1 to Length(CrmGosti) do begin

                dmSQL.SQL.First;
                while not dmSQL.SQL.EOF do begin

                  if not (StopBivanje AND ((dmSQL.SQL.FieldByName('VRSTA_STORITVE').AsInteger=3) OR (dmSQL.SQL.FieldByName('IZPIS_DANE').AsInteger=1))) then begin
//                    frmodjava.tocke.Prepare;
                    frmOdjava.tocke.ParamByName('CRMID').Value := CrmGosti[Iti-1];
                    frmOdjava.tocke.ParamByName('ZNESEK').AsFloat := dmSQL.SQL.FieldByName('ZNESEK').AsFloat / Length(CrmGosti);
                    frmOdjava.tocke.ParamByName('STR_MESTO_ID').Value := dmSQL.SQL.FieldByName('OBRAT_ID').AsInteger;
                    frmOdjava.tocke.ParamByName('PODROCJE').Value := 1;
                    frmOdjava.tocke.ParamByName('RACUN_ID').Value := dmSQL.SQL.FieldByName('RACUN_ID').AsInteger;
                    frmOdjava.tocke.ParamByName('DATUM_RACUNA').AsDatetime := dmSQL.SQL.FieldByName('DATUM_RACUNA').AsDateTime;
                    frmOdjava.tocke.ParamByName('STORITEV_ID').Value := dmSQL.SQL.FieldByName('STORITEV_ID').AsInteger;
                    frmOdjava.tocke.ParamByName('VRSTA_STORITVE').Value := dmSQL.SQL.FieldByName('VRSTA_STORITVE').AsInteger;
                    frmOdjava.tocke.ParamByName('RACUN_ZAP').Value := dmSQL.SQL.FieldByName('RACUN_ZAP').AsInteger;
                    frmOdjava.tocke.ParamByName('SIMULACIJA').Value:=0;
                    frmodjava.tocke.ExecProc;
                  end;

                  dmSQL.SQL.Next;
                end;


              end;

            end
            else begin

              while not dmSQL.SQL.EOF do begin

                if not (StopBivanje AND ((dmSQL.SQL.FieldByName('VRSTA_STORITVE').AsInteger=3) OR (dmSQL.SQL.FieldByName('IZPIS_DANE').AsInteger=1))) then begin
//                  frmodjava.tocke.Prepare;
                  frmOdjava.tocke.ParamByName('CRMID').Value := dmSQL.SQL.FieldByName('GOST_ID').AsInteger;
                  frmOdjava.tocke.ParamByName('ZNESEK').AsFloat := dmSQL.SQL.FieldByName('ZNESEK').AsFloat;
                  frmOdjava.tocke.ParamByName('STR_MESTO_ID').Value := dmSQL.SQL.FieldByName('OBRAT_ID').AsInteger;
                  frmOdjava.tocke.ParamByName('PODROCJE').Value := 1;
                  frmOdjava.tocke.ParamByName('RACUN_ID').Value := dmSQL.SQL.FieldByName('RACUN_ID').AsInteger;
                  frmOdjava.tocke.ParamByName('DATUM_RACUNA').AsDatetime := dmSQL.SQL.FieldByName('DATUM_RACUNA').AsDateTime;
                  frmOdjava.tocke.ParamByName('STORITEV_ID').Value := dmSQL.SQL.FieldByName('STORITEV_ID').AsInteger;
                  frmOdjava.tocke.ParamByName('VRSTA_STORITVE').Value := dmSQL.SQL.FieldByName('VRSTA_STORITVE').AsInteger;
                  frmOdjava.tocke.ParamByName('RACUN_ZAP').Value := dmSQL.SQL.FieldByName('RACUN_ZAP').AsInteger;
                  frmOdjava.tocke.ParamByName('SIMULACIJA').Value:=0;
                  frmodjava.tocke.ExecProc;
                end;

                dmSQL.SQL.Next;
              end;
            end;
          end;

          { Korišèenje }
          dmSQL.Query('select R.GOST_ID, -RS.KORISTI_CRM as ZNESEK, '+
                             'R.OBRAT_ID, R.RACUN_ID, R.RACUN_ZAP, R.DATUM_RACUNA, RS.STORITEV_ID, RS.VRSTA_STORITVE '+
                       ' from RACUNI R, RACUN_STORITVE RS '+
                      ' where nvl(RS.KORISTI_CRM,0) <> 0 '+
                        ' and R.RACUN_ID = RS.RACUN_ID '+
                        ' and R.RACUN_ZAP = RS.RACUN_ZAP '+
                        ' and R.RACUN_ID = '+IntToStr(Racun)+
                        ' and R.RACUN_ZAP = '+IntToStr(Zapored), 'dbRecepc');
          while not dmSQL.SQL.EOF do begin

//            frmodjava.tocke_kor.Prepare;
            frmOdjava.tocke_kor.ParamByName('CRMID').Value := dmSQL.SQL.FieldByName('GOST_ID').AsInteger;
            frmOdjava.tocke_kor.ParamByName('ZNESEK').AsFloat := dmSQL.SQL.FieldByName('ZNESEK').AsFloat;
            frmOdjava.tocke_kor.ParamByName('STR_MESTO_ID').Value := dmSQL.SQL.FieldByName('OBRAT_ID').AsInteger;
            frmOdjava.tocke_kor.ParamByName('PODROCJE').Value := 1;
            frmOdjava.tocke_kor.ParamByName('RACUN_ID').Value := dmSQL.SQL.FieldByName('RACUN_ID').AsInteger;
            frmOdjava.tocke_kor.ParamByName('DATUM_RACUNA').AsDatetime := dmSQL.SQL.FieldByName('DATUM_RACUNA').AsDateTime;
            frmOdjava.tocke_kor.ParamByName('STORITEV_ID').Value := dmSQL.SQL.FieldByName('STORITEV_ID').AsInteger;
            frmOdjava.tocke_kor.ParamByName('VRSTA_STORITVE').Value := dmSQL.SQL.FieldByName('VRSTA_STORITVE').AsInteger;
            frmOdjava.tocke_kor.ParamByName('RACUN_ZAP').Value := dmSQL.SQL.FieldByName('RACUN_ZAP').AsInteger;
            frmOdjava.tocke_kor.ParamByName('SIMULACIJA').Value:=0;
            frmodjava.tocke_kor.ExecProc;

            dmSQL.SQL.Next;
          end;

          if not MsSql then begin

            if (Length(CrmGosti)>1) and (tblRacuniCRM_DELITEV_TOCK.AsFloat = 1) then begin
              for Iti := 1 to Length(CrmGosti) do begin
                dmSQL.Exec('update GOST set CRM_DATUM_BRISANJE = LAST_DAY(ADD_MONTHS(Trunc(SysDate),18)), OSEBA_ID_SPREMEMBE = '+IntToStr(dmOdjava.TekocaOseba) +
                           ' where GOST_ID='+FloatToStr(CrmGosti[Iti-1]), 'dbRecepc')
              end;
            end
            else
              dmSQL.Exec('update GOST set CRM_DATUM_BRISANJE = LAST_DAY(ADD_MONTHS(Trunc(SysDate),18)), OSEBA_ID_SPREMEMBE = '+IntToStr(dmOdjava.TekocaOseba) +
                         ' where GOST_ID='+FloatToStr(Gost), 'dbRecepc')
          end;


        {  dmSQL.Query('select R.GOST_ID, (RS.KOLICINA*RS.CENA_SIT)-nvl(RS.VREDNOST_POPUSTA,0) as ZNESEK, '+
                             'R.OBRAT_ID, R.RACUN_ID, R.RACUN_ZAP, R.DATUM_RACUNA, RS.STORITEV_ID, RS.VRSTA_STORITVE, '+
                             'CRM_TOCKE(R.GOST_ID,(RS.KOLICINA*RS.CENA_SIT)-nvl(RS.VREDNOST_POPUSTA,0),R.OBRAT_ID,1,R.RACUN_ID,R.DATUM_RACUNA,RS.STORITEV_ID,RS.VRSTA_STORITVE,R.RACUN_ZAP,0) CRM_TOCKE '+
                       ' from RACUNI R, RACUN_STORITVE RS '+
                      ' where R.RACUN_ID = RS.RACUN_ID '+
                        ' and R.RACUN_ZAP = RS.RACUN_ZAP '+
                        ' and R.RACUN_ID = '+IntToStr(Racun)+
                        ' and R.RACUN_ZAP = '+IntToStr(Zapored), 'dbRecepc');

          }
        except
          on E:exception do
            Showmessage('NAPAKA CRM:' + E.message);
        end;
      end
      else begin
        try
          dmSQL.Query('select CRM_STORNO_RACUN(1,'+IntToStr(tblRacuniOBRAT_ID.AsInteger)+','+
                                                   IntToStr(Racun)+','+
                                                   IntToStr(Zapored)+') from dual', 'dbRecepc');
        except
          on E:exception do
            Showmessage('NAPAKA CRM:' + E.message);
        end;
      end;

//  zapis CRM vrednost raèuna

          vr_tock_racuna := 0;
          dmSQL.Query('select GET_STTOCK_RACUN(1,'+IntToStr(tblRacuniOBRAT_ID.AsInteger)+','+
                                                   IntToStr(Racun)+','+
                                                   IntToStr(Zapored)+') CRM_TOCKE from dual', 'dbRecepc');
          if not dmSQL.Prazno then
            vr_tock_racuna := dmSQL.SQL.FieldByName('CRM_TOCKE').AsFloat;

          vr_kor_racuna := 0;
          dmSQL.Query('select get_KORISCENO_RACUN(1,'+IntToStr(tblRacuniOBRAT_ID.AsInteger)+','+
                                                      IntToStr(Racun)+','+
                                                      IntToStr(Zapored)+') CRM_TOCKE from dual', 'dbRecepc');
          if not dmSQL.Prazno then
            vr_kor_racuna := -dmSQL.SQL.FieldByName('CRM_TOCKE').AsFloat;

          vr_stanje_gosta := 0;
          dmSQL.Query('select CRM_STANJE('+FloatToStr(tblRacuniCRM_ID.AsFloat)+') CRM_TOCKE from dual', 'dbRecepc');
          if not dmSQL.Prazno then
            vr_stanje_gosta := dmSQL.SQL.FieldByName('CRM_TOCKE').AsFloat;

        tblRacuni.Edit;

        tblRacuniCRM_TOCKE.AsFloat := vr_tock_racuna;
        tblRacuniCRM_KORISTI.AsFloat := vr_kor_racuna;
        tblRacuniCRM_STANJE.AsFloat := vr_stanje_gosta;
//        if (Length(CrmGosti)>1) and (tblRacuniCRM_DELITEV_TOCK.AsFloat = 1) then
//          tblRacuniCRM_DELITEV_TOCK.AsFloat := 1;

        tblRacuni.Post;


    end;
  end;
end;


procedure SpremeniTocke;
var
  StopBivanje : boolean;
  Iti : integer;
begin
  if SAVA_Tocka_prm AND (dmOdjava.tblRacuni['JeCRM'] = 1) AND PogojiOK(StopBivanje) then begin
   //  ((not Lyoness_prm) OR (Lyoness_prm AND (dmOdjava.tblRacuniLYONESS_ID.AsString=''))) then begin
    with dmOdjava do
//      if tblRacuniTIP_PLACILO_ID.AsInteger = 0 then begin
      if tblRacuni['CRM_ID'] > 0 then begin
        try
          dmSQL.Query('select R.GOST_ID, (RS.KOLICINA*RS.CENA_SIT)-nvl(RS.VREDNOST_POPUSTA,0) as ZNESEK, '+
                             'R.OBRAT_ID, R.RACUN_ID, R.RACUN_ZAP, R.DATUM_RACUNA, RS.STORITEV_ID, RS.VRSTA_STORITVE, '+
                             'CRM_TOCKE(R.GOST_ID,(RS.KOLICINA*RS.CENA_SIT)-nvl(RS.VREDNOST_POPUSTA,0),R.OBRAT_ID,1,R.RACUN_ID,R.DATUM_RACUNA,RS.STORITEV_ID,RS.VRSTA_STORITVE,R.RACUN_ZAP,1) CRM_TOCKE '+
                       ' from RACUNI R, RACUN_STORITVE RS, STORITEV S '+
                      ' where nvl(S.NI_CRM,0) <> 1 '+
                        ' and RS.VRSTA_STORITVE = S.VRSTA_STORITVE '+
                        ' and RS.STORITEV_ID = S.STORITEV_ID '+
                        ' and R.RACUN_ID = RS.RACUN_ID '+
                        ' and R.RACUN_ZAP = RS.RACUN_ZAP '+
                        ' and R.RACUN_ID = '+IntToStr(tblRacuniRACUN_ID.AsInteger)+
                        ' and R.RACUN_ZAP = '+IntToStr(tblRacuniRACUN_ZAP.AsInteger), 'dbRecepc');

          if (Length(CrmGosti)>1) and (tblRacuniCRM_DELITEV_TOCK.AsFloat = 1) then begin

            for Iti := 1 to Length(CrmGosti) do begin

              dmSQL.SQL.First;
              while not dmSQL.SQL.EOF do begin

                if not (StopBivanje AND (dmSQL.SQL.FieldByName('VRSTA_STORITVE').AsInteger=3)) then begin
                  frmOdjava.tocke.ParamByName('CRMID').Value := CrmGosti[Iti-1];
                  frmOdjava.tocke.ParamByName('ZNESEK').AsFloat := dmSQL.SQL.FieldByName('ZNESEK').AsFloat / Length(CrmGosti);
                  frmOdjava.tocke.ParamByName('STR_MESTO_ID').Value := dmSQL.SQL.FieldByName('OBRAT_ID').AsInteger;
                  frmOdjava.tocke.ParamByName('PODROCJE').Value := 1;
                  frmOdjava.tocke.ParamByName('RACUN_ID').Value := dmSQL.SQL.FieldByName('RACUN_ID').AsInteger;
                  frmOdjava.tocke.ParamByName('DATUM_RACUNA').Value := dmSQL.SQL.FieldByName('DATUM_RACUNA').AsDateTime;
                  frmOdjava.tocke.ParamByName('STORITEV_ID').Value := dmSQL.SQL.FieldByName('STORITEV_ID').AsInteger;
                  frmOdjava.tocke.ParamByName('VRSTA_STORITVE').Value := dmSQL.SQL.FieldByName('VRSTA_STORITVE').AsInteger;
                  frmOdjava.tocke.ParamByName('RACUN_ZAP').Value := dmSQL.SQL.FieldByName('RACUN_ZAP').AsInteger;
                  frmOdjava.tocke.ParamByName('SIMULACIJA').Value:=0;
                  frmodjava.tocke.ExecProc;
                end;

                dmSQL.SQL.Next;
              end;
            end;

          end
          else begin

            while not dmSQL.SQL.EOF do begin

              if not (StopBivanje AND (dmSQL.SQL.FieldByName('VRSTA_STORITVE').AsInteger=3)) then begin
                frmOdjava.tocke.ParamByName('CRMID').Value := dmSQL.SQL.FieldByName('GOST_ID').AsInteger;
                frmOdjava.tocke.ParamByName('ZNESEK').AsFloat := dmSQL.SQL.FieldByName('ZNESEK').AsFloat;
                frmOdjava.tocke.ParamByName('STR_MESTO_ID').Value := dmSQL.SQL.FieldByName('OBRAT_ID').AsInteger;
                frmOdjava.tocke.ParamByName('PODROCJE').Value := 1;
                frmOdjava.tocke.ParamByName('RACUN_ID').Value := dmSQL.SQL.FieldByName('RACUN_ID').AsInteger;
                frmOdjava.tocke.ParamByName('DATUM_RACUNA').Value := dmSQL.SQL.FieldByName('DATUM_RACUNA').AsDateTime;
                frmOdjava.tocke.ParamByName('STORITEV_ID').Value := dmSQL.SQL.FieldByName('STORITEV_ID').AsInteger;
                frmOdjava.tocke.ParamByName('VRSTA_STORITVE').Value := dmSQL.SQL.FieldByName('VRSTA_STORITVE').AsInteger;
                frmOdjava.tocke.ParamByName('RACUN_ZAP').Value := dmSQL.SQL.FieldByName('RACUN_ZAP').AsInteger;
                frmOdjava.tocke.ParamByName('SIMULACIJA').Value:=0;
                frmodjava.tocke.ExecProc;
              end;

              dmSQL.SQL.Next;
            end;

          end;
        except
          on E:exception do
            Showmessage('NAPAKA CRM:' + E.message);
        end;
      end
      else begin
        try
          dmSQL.Query('select CRM_STORNO_RACUN(1,'+IntToStr(tblRacuniOBRAT_ID.AsInteger)+','+
                                                   IntToStr(tblRacuniRACUN_ID.AsInteger)+','+
                                                   IntToStr(tblRacuniRACUN_ZAP.AsInteger)+') from dual', 'dbRecepc');
        except
          on E:exception do
            Showmessage('NAPAKA CRM:' + E.message);
        end;
      end;
  end;
end;

procedure ObdelajBonus(Racun,Zapored, Prijava : Integer; Gost : Double; Gor_dol : Integer);
var
  Gost_id_posrednik : double;
  Procent_str,Popust_str : string;

  procedure IzracunajInVpisiBonusZaPorednika;
  begin
    dmSQL.Query('select PRIJAVA_POSREDNIK.GOST_ID, GOST.NAZIV '+
                 ' from PRIJAVA_POSREDNIK, GOST '+
                ' where PRIJAVA_POSREDNIK.GOST_ID = GOST.GOST_ID '+
                  ' and PRIJAVA_POSREDNIK.PRIJAVA_ID = '+IntToStr(Prijava), 'dbRecepc');

    if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('GOST_ID').Value<>0) then begin
      Gost_id_posrednik := dmSQL.SQL.FieldByName('GOST_ID').Value;
      str(BonusProcent_prm:13:2,Procent_str);

      dmSQL.Query('select sum(((CENA_SIT-CENA_TAKSE)*KOLICINA) * '+Procent_str+' / 100) as Popust from RACUN_STORITVE '+
                  ' where VRSTA_STORITVE = 3 '+
                    ' and RACUN_ID='+IntToStr(Racun)+
                    ' and RACUN_ZAP='+IntToStr(Zapored), 'dbRecepc');

      if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('POPUST').AsFloat>0) then begin
        str(dmSQL.SQL.FieldByName('POPUST').AsFloat:13:2,Popust_str);

        if Gor_dol=1 then
          dmSQL.Exec('update GOST set BONUS = nvl(BONUS,0) + '+Popust_str+
                     ' where GOST_ID='+FloatToStr(Gost_id_posrednik), 'dbRecepc')
        else
          dmSQL.Exec('update GOST set BONUS = nvl(BONUS,0) - '+Popust_str+
                     ' where GOST_ID='+FloatToStr(Gost_id_posrednik), 'dbRecepc');
      end;
    end;
  end;

  procedure ObdelajBonusPosrednika;
  var
    PodanZnesekBonus : Double;
  begin
    PodanZnesekBonus := 0;

    with dmOdjava do begin
      if (tblRacuniPOPUST_ID_1.AsInteger=BonusPopust_prm) AND (tblRacuniZNESEK_POPUST_1.AsFloat<>0) then
        PodanZnesekBonus := PodanZnesekBonus + tblRacuniZNESEK_POPUST_1.AsFloat;

      if (tblRacuniPOPUST_ID_2.AsInteger=BonusPopust_prm) AND (tblRacuniZNESEK_POPUST_2.AsFloat<>0) then
        PodanZnesekBonus := PodanZnesekBonus + tblRacuniZNESEK_POPUST_2.AsFloat;

      if (tblRacuniPOPUST_ID_3.AsInteger=BonusPopust_prm) AND (tblRacuniZNESEK_POPUST_3.AsFloat<>0) then
        PodanZnesekBonus := PodanZnesekBonus + tblRacuniZNESEK_POPUST_3.AsFloat;

      if (tblRacuniPOPUST_ID_4.AsInteger=BonusPopust_prm) AND (tblRacuniZNESEK_POPUST_4.AsFloat<>0) then
        PodanZnesekBonus := PodanZnesekBonus + tblRacuniZNESEK_POPUST_4.AsFloat;

      if (PodanZnesekBonus <> 0) AND (Gost <> 0) then begin
        str(PodanZnesekBonus:13:2,Popust_str);

        if Gor_dol=1 then
          dmSQL.Exec('update GOST set BONUS = nvl(BONUS,0) - '+Popust_str+
                     ' where GOST_ID='+FloatToStr(Gost), 'dbRecepc')
        else
          dmSQL.Exec('update GOST set BONUS = nvl(BONUS,0) + '+Popust_str+
                     ' where GOST_ID='+FloatToStr(Gost), 'dbRecepc');
      end;
    end;
  end;

begin
  if BonusSistem_prm AND (Prijava<>0) then begin

    IzracunajInVpisiBonusZaPorednika;

    ObdelajBonusPosrednika;

  end;
end;

procedure ObdelajRacun_Avansi(Gor_dol : Integer);
var
  dmSQL1:TdmSql;
  Znesek_str,Saldo_str, DavekProc_str,Davek_str, ImeG : string;
  AvansID,Pozicija, Rezervacija_id, PlaciloID : LongInt;

  procedure ObdelajRezervacijo;
  var
    KolikoR_S,KolikoP_S, KolikoR_O, KolikoP_O : LongInt;
    M_Z : integer;
    Curr_Dolocilo : Integer;
  begin
    dmSQL.Query('select STATUS from REZERVACIJA '+
                 ' where REZERVACIJA_ID='+IntToStr(Rezervacija_id), 'dbRecepc');
    if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('STATUS').AsString <> '') then begin

      if (dmSQL.SQL.FieldByName('STATUS').AsString<>StatusRezAvans_prm) AND (dmSQL.SQL.FieldByName('STATUS').AsString<>'Z') then begin

        dmSQL.Exec('update REZERVACIJA set STATUS=' +#39+StatusRezAvans_prm+#39 +
                                        ', DAT_OPCIJA=null '+
                                        ', DATUM_UPDATE=' + FormatSQLDateTime(Now) +
                   ' where REZERVACIJA_ID='+IntToStr(Rezervacija_id), 'dbRecepc');



        Curr_Dolocilo := 0;
        dmSQL.Query('select RD.DOLOCILO_ID, RD.OBRAT_ID, RD.DATUM_ZAC, RD.DATUM_KON, RD.VRSTA_PROSTORA, RD.TIP_PROSTORA, '+
                           'RD.KOLIKO_SOB, RD.ALI_ZASEDA_LEZ, RD.SPOL, RP.PROSTOR_ID, RP.KOLIKO_OSEB '+
                    ' from REZERV_DOLOCILA RD '+
                         ' left outer join REZERV_PROSTORI RP on RP.REZERVACIJA_ID = RD.REZERVACIJA_ID '+
                                                           ' and RP.DOLOCILO_ID = RD.DOLOCILO_ID '+
                                                           ' and RP.VRSTA_PROSTORA = RD.VRSTA_PROSTORA '+
                                                           ' and RP.TIP_PROSTOR_ID = RD.TIP_PROSTORA '+
                    ' where coalesce(RD.STATUS,'' '')<>''S'' and RD.VRSTA_PROSTORA=0 '+
                      ' and RD.REZERVACIJA_ID='+IntToStr(Rezervacija_id) +
                    ' order by RD.DOLOCILO_ID', 'dbRecepc');

        while not dmSQL.SQL.Eof do begin

          KolikoR_S := -dmSQL.SQL.FieldByName('KOLIKO_SOB').AsInteger;
          KolikoP_S := dmSQL.SQL.FieldByName('KOLIKO_SOB').AsInteger;

          KolikoR_O := -dmSQL.SQL.FieldByName('KOLIKO_OSEB').AsInteger;
          KolikoP_O := dmSQL.SQL.FieldByName('KOLIKO_OSEB').AsInteger;


          if dmSQL.SQL.FieldByName('ALI_ZASEDA_LEZ').AsString<>'D' then
            M_Z := $FF
          else if dmSQL.SQL.FieldByName('SPOL').AsString = 'M' then
            M_Z := 0
          else
            M_Z := 1;


          if Curr_Dolocilo <> dmSQL.SQL.FieldByName('DOLOCILO_ID').AsInteger then begin

            Curr_Dolocilo := dmSQL.SQL.FieldByName('DOLOCILO_ID').AsInteger;

            Invert_Zasedi(dmSQL.SQL.FieldByName('OBRAT_ID').AsInteger,
                          dmSQL.SQL.FieldByName('VRSTA_PROSTORA').AsInteger,
                          dmSQL.SQL.FieldByName('TIP_PROSTORA').AsInteger,
                          0, { stevilka sobe ni podana }
                          dmSQL.SQL.FieldByName('DATUM_ZAC').AsDateTime,
                          dmSQL.SQL.FieldByName('DATUM_KON').AsDateTime,
                          1, { operacija zasedanja }
                          KolikoR_S,KolikoP_S,
                          M_Z);
          end;


          if dmSQL.SQL.FieldByName('PROSTOR_ID').AsInteger <> 0 then
            Invert_Zasedi(dmSQL.SQL.FieldByName('OBRAT_ID').AsInteger,
                          dmSQL.SQL.FieldByName('VRSTA_PROSTORA').AsInteger,
                          dmSQL.SQL.FieldByName('TIP_PROSTORA').AsInteger,
                          dmSQL.SQL.FieldByName('PROSTOR_ID').AsInteger, { stevilka sobe }
                          dmSQL.SQL.FieldByName('DATUM_ZAC').AsDateTime,
                          dmSQL.SQL.FieldByName('DATUM_KON').AsDateTime,
                          1, { operacija zasedanja }
                          KolikoR_O,KolikoP_O,
                          M_Z);

          dmSQL.SQL.Next;
        end;

      end;
    end;
  end;

begin
  with dmOdjava do
    if Racun_Avansi_prm AND (StorId_Akontac_prm <> 0) then begin

      if Gor_dol = 1 then begin

        dmSQL1:=TdmSql.Create(nil);
        try
          dmSQL1.Query('select /*+ cursor_sharing_exact */ RS.STORITEV_ID, RS.VRSTA_STORITVE, nvl(S.VEZNASIFRA_ID,1) NAMEN, '+
                              'Replace(RS.BON_ID,''rez:'','''') as REZERVACIJA_ID, RP.TIP_PLACILO_ID, RP.PARTNER_ID, RP.VALUTA_ID, '+
                              '(RS.KOLICINA * RS.CENA_SIT) - NVL (RS.VREDNOST_POPUSTA, 0) AS ZNESEK_S, '+
                              'RS.TARIFA_ID, RS.DAVEK_PROC, '+
                              '((RS.KOLICINA * RS.CENA_SIT) - NVL (RS.VREDNOST_POPUSTA, 0)) * RS.DAVEK_PROC / (100+RS.DAVEK_PROC) as DAVEK '+
                       ' from RACUN_STORITVE RS, (select distinct RACUN_ID,RACUN_ZAP,TIP_PLACILO_ID,PARTNER_ID,VALUTA_ID from RACUNI_PLACILA) RP, STORITEV S '+
                      ' where RS.VRSTA_STORITVE = S.VRSTA_STORITVE(+) '+
                        ' and RS.STORITEV_ID = S.STORITEV_ID(+) '+
                        ' and RS.RACUN_ID = RP.RACUN_ID(+) '+
                        ' and RS.RACUN_ZAP = RP.RACUN_ZAP(+) '+
                        ' and RS.VRSTA_STORITVE = 5 '+
                        ' and RS.STORITEV_ID in ('+IntToStr(StorId_Akontac_prm)+','+IntToStr(StorId_AkontacG_prm)+','+IntToStr(StorId_AkontacW_prm)+')'+
                        ' and RS.RACUN_ID = '+IntToStr(tblRacuniRACUN_ID.AsInteger)+
                        ' and RS.RACUN_ZAP = '+IntToStr(tblRacuniRACUN_ZAP.AsInteger), 'dbRecepc');
          while not dmSQL1.SQL.EOF do begin

            if dmSQL1.SQL.FieldByName('ZNESEK_S').AsFloat <> 0 then begin

              AvansID := dmAIOsnovaSeqRCP.NovaSifra('RACUN_AVANSI_ID');

              str(dmSQL1.SQL.FieldByName('ZNESEK_S').AsFloat:13:2,Znesek_str);

              if IsNumeric(dmSQL1.SQL.FieldByName('REZERVACIJA_ID').AsString) then
                Rezervacija_id := dmSQL1.SQL.FieldByName('REZERVACIJA_ID').AsInteger
              else
                Rezervacija_id := 0;

              if Rezervacija_id <> 0 then
                Saldo_str := '0.0'
              else
                Saldo_str := Znesek_str;

              str(dmSQL1.SQL.FieldByName('DAVEK_PROC').AsFloat:13:2,DavekProc_str);
              str(dmSQL1.SQL.FieldByName('DAVEK').AsFloat:13:2,Davek_str);

              ImeG := tblRacuniImeGosta.AsString;
              ImeG := Replace(ImeG,'''',' ', False);

              dmSQL.Exec('insert into RACUN_AVANSIGL '+
                           '(RACUN_AVANSI_ID, '+
                            'DATUM, IZVOR, NAMEN, '+
                            'RACUN_ID, RACUN_ZAP, REZERVACIJA_ID, '+
                            'TIP_PLACILO_ID, NAZIV_GOST, PARTNER_ID, OBRAT_ID, '+
                            'VALUTA_ID, SKLICNASTEVILKO, VEZA_ERP, '+
                            'ZNESEK_RACUNA, SALDO) '+
                           'values ('+IntToStr(AvansID)+','+
                                      FormatSQLDateTime(tblRacuniDATUM_RACUNA.AsDateTime)+','+
                                      IntToStr(1)+','+
                                      IntToStr(dmSQL1.SQL.FieldByName('NAMEN').AsInteger)+','+
                                      IntToStr(tblRacuniRACUN_ID.AsInteger)+','+
                                      IntToStr(tblRacuniRACUN_ZAP.AsInteger)+','+
                                      IntToStr(Rezervacija_id)+','+
                                      IntToStr(dmSQL1.SQL.FieldByName('TIP_PLACILO_ID').AsInteger)+','+
                                      #39+ImeG+#39+','+
                                      IntToStr(dmSQL1.SQL.FieldByName('PARTNER_ID').AsInteger)+','+
                                      IntToStr(tblRacuniOBRAT_ID.AsInteger)+','+
                                      IntToStr(dmSQL1.SQL.FieldByName('VALUTA_ID').AsInteger)+','+
                                      'null'+','+'null'+','+
                                      Znesek_str+','+
                                      Saldo_str+')', 'DBRECEPC');

              dmSQL.Exec('insert into RACUN_AVANSIVR '+
                           '(RACUN_AVANSI_ID, '+
                            'TARIFA_ID, DAVEK_PROC, DAVEK) '+
                           'values ('+IntToStr(AvansID)+','+
                                      IntToStr(dmSQL1.SQL.FieldByName('TARIFA_ID').AsInteger)+','+
                                      DavekProc_str+','+
                                      Davek_str+')', 'DBRECEPC');

              if Rezervacija_id <> 0 then begin

                Pozicija := NovaPozicija_plac(0,0);

                dmSQL.Exec('INSERT INTO RACUNI_PLACILA '+
                           '( RACUN_ID, RACUN_ZAP, POZICIJA, '+
                             'TIP_PLACILO_ID, PARTNER_ID, '+
                             'ZNESEK, NETO_ZNESEK, PROVIZIJA, '+
                             'STATUS, DATUM_PLAC, DATUM_UPDATE, REZERVACIJA_ID, STEVILKA, RACUN_AVANSI_ID, '+
                             'OBRAT_ID, OSEBA_ID, '+
                             'DEVIZNI_ZNESEK, DEVIZNI_NETO_ZNESEK, VALUTA_ID, TECAJ) '+
                           'VALUES ('+IntToStr(0)+','+
                                      IntToStr(0)+','+
                                      IntToStr(Pozicija)+','+
                                      IntToStr(AvansREC_prm)+','+
                                      IntToStr(0)+','+    {StSkupine}
                                      Znesek_str+','+
                                      Znesek_str+','+
                                      IntToStr(0)+','+
                                      IntToStr(1)+','+
                                      FormatSQLDateTime(0)+','+
                                      FormatSQLDateTime(tblRacuniDATUM_RACUNA.AsDateTime)+','+
                                      IntToStr(Rezervacija_id)+','+
                                      #39+IntToStr(Rezervacija_id)+' R:'+IntToStr(tblRacuniRACUN_ID.AsInteger)+#39+','+
                                      IntToStr(AvansID)+','+
                                      IntToStr(tblRacuni['OBRAT_ID'])+','+
                                      IntToStr(TekocaOseba)+','+
                                      Znesek_str+','+
                                      Znesek_str+','+
                                      IntToStr(VodilnaValuta_prm)+','+
                                      IntToStr(1)+')', 'DBRECEPC');

                ObdelajRezervacijo;
              end;
            end;

            dmSQL1.SQL.Next;
          end;
        except
          on E:exception do begin
            dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                             'NAPAKA AVANSNEGA RAÈUNA - R:'+
                             IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                             IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                             ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                             ' - '  +ImeGosta_1+
                             ' - AVANS_ID:'+IntToStr(AvansID)+ ' - ' + E.message);
          end;
        end;

        dmSQL1.Free;
        //dmSQL1:=Nil;
      end
      else begin
        dmSQL1:=TdmSql.Create(nil);
        try
          dmSQL1.Query('select RACUN_AVANSI_ID, REZERVACIJA_ID from RACUN_AVANSIGL '+
                       ' where RACUN_ID = '+IntToStr(tblRacuniRACUN_ID.AsInteger)+
                         ' and RACUN_ZAP = '+IntToStr(tblRacuniRACUN_ZAP.AsInteger), 'dbRecepc');
          while not dmSQL1.SQL.EOF do begin
            AvansID := dmSQL1.SQL.FieldByName('RACUN_AVANSI_ID').AsInteger;

            if dmSQL1.SQL.FieldByName('REZERVACIJA_ID').AsInteger <> 0 then begin
              dmSQL.Exec('delete RACUNI_PLACILA where RACUN_ID=0 and RACUN_AVANSI_ID = '+IntToStr(AvansID), 'DBRECEPC');
              if dmSQL.SQL.RowsAffected > 0 then begin
                dmSQL.Exec('delete RACUN_AVANSIGL where RACUN_AVANSI_ID = '+IntToStr(AvansID), 'DBRECEPC');
                dmSQL.Exec('delete RACUN_AVANSIVR where RACUN_AVANSI_ID = '+IntToStr(AvansID), 'DBRECEPC');
              end;
            end
            else begin
              dmSQL.Exec('delete RACUN_AVANSIGL where RACUN_AVANSI_ID = '+IntToStr(AvansID), 'DBRECEPC');
              dmSQL.Exec('delete RACUN_AVANSIVR where RACUN_AVANSI_ID = '+IntToStr(AvansID), 'DBRECEPC');
            end;

            dmSQL1.SQL.Next;
          end;

        except
          on E:exception do begin
            dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                             'NAPAKA AVANSNEGA RAÈUNA - R:'+
                             IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                             IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                             ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                             ' - '  +ImeGosta_1+
                             ' - AVANS_ID:'+IntToStr(AvansID)+ ' - ' + E.message);
          end;
        end;

        dmSQL1.Free;
        //dmSQL1:=Nil;
      end;
    end

// Zapis plaèila v rezervacijo brez avansnega raèuna
    else if (StorId_Akontac_prm <> 0) then begin

      dmSQL1:=TdmSql.Create(nil);
      try
        dmSQL1.Query('select /*+ cursor_sharing_exact */ RS.STORITEV_ID, RS.VRSTA_STORITVE, '+//coalesce(S.VEZNASIFRA_ID,1) NAMEN, '+
                            'Replace(RS.BON_ID,''rez:'','''') as REZERVACIJA_ID, RS.TIP_PLACILO_ID,  '+
                            '(RS.KOLICINA * RS.CENA_SIT) - coalesce(RS.VREDNOST_POPUSTA, 0) AS ZNESEK_S, '+
                            'RS.TARIFA_ID, RS.DAVEK_PROC, '+
                            '((RS.KOLICINA * RS.CENA_SIT) - coalesce(RS.VREDNOST_POPUSTA, 0)) * RS.DAVEK_PROC / (100+RS.DAVEK_PROC) as DAVEK '+
                     ' from RACUN_STORITVE RS '+
                          ' join STORITEV S on S.VRSTA_STORITVE = RS.VRSTA_STORITVE '+
                                         ' and S.STORITEV_ID = RS.STORITEV_ID '+
                    ' where RS.VRSTA_STORITVE = 5 '+
                      ' and RS.STORITEV_ID in ('+IntToStr(StorId_Akontac_prm)+','+IntToStr(StorId_AkontacG_prm)+','+IntToStr(StorId_AkontacW_prm)+')'+
                      ' and RS.RACUN_ID = '+IntToStr(tblRacuniRACUN_ID.AsInteger)+
                      ' and RS.RACUN_ZAP = '+IntToStr(tblRacuniRACUN_ZAP.AsInteger), 'dbRecepc');
        while not dmSQL1.SQL.EOF do begin

          if dmSQL1.SQL.FieldByName('ZNESEK_S').AsFloat <> 0 then begin

            str(dmSQL1.SQL.FieldByName('ZNESEK_S').AsFloat:13:2,Znesek_str);

            if IsNumeric(dmSQL1.SQL.FieldByName('REZERVACIJA_ID').AsString) then
              Rezervacija_id := dmSQL1.SQL.FieldByName('REZERVACIJA_ID').AsInteger
            else
              Rezervacija_id := 0;

            ImeG := tblRacuniImeGosta.AsString;
            ImeG := Replace(ImeG,'''',' ', False);

            if dmSQL1.SQL.FieldByName('TIP_PLACILO_ID').AsInteger=1 then
              PlaciloID := AvansREC_DZ_prm //AvansDZ_prm
            else
              PlaciloID := AvansREC_prm;


            if Rezervacija_id <> 0 then begin

              if Gor_dol = 1 then begin

                Pozicija := NovaPozicija_plac(0,0);

                dmSQL.Exec('INSERT INTO RACUNI_PLACILA '+
                           '( RACUN_ID, RACUN_ZAP, POZICIJA, '+
                             'TIP_PLACILO_ID, PARTNER_ID, '+
                             'ZNESEK, NETO_ZNESEK, PROVIZIJA, '+
                             'STATUS, DATUM_PLAC, DATUM_UPDATE, REZERVACIJA_ID, STEVILKA, '+
                             'OBRAT_ID, OSEBA_ID, '+
                             'DEVIZNI_ZNESEK, DEVIZNI_NETO_ZNESEK, VALUTA_ID, TECAJ) '+
                           'VALUES ('+IntToStr(0)+','+
                                      IntToStr(0)+','+
                                      IntToStr(Pozicija)+','+
                                      IntToStr(PlaciloID)+','+
                                      IntToStr(0)+','+    {StSkupine}
                                      Znesek_str+','+
                                      Znesek_str+','+
                                      IntToStr(0)+','+
                                      IntToStr(1)+','+
                                      FormatSQLDateTime(0)+','+
                                      FormatSQLDateTime(tblRacuniDATUM_RACUNA.AsDateTime)+','+
                                      IntToStr(Rezervacija_id)+','+
                                      #39+IntToStr(Rezervacija_id)+' R:'+IntToStr(tblRacuniRACUN_ID.AsInteger)+#39+','+
                                      IntToStr(tblRacuni['OBRAT_ID'])+','+
                                      IntToStr(TekocaOseba)+','+
                                      Znesek_str+','+
                                      Znesek_str+','+
                                      IntToStr(VodilnaValuta_prm)+','+
                                      IntToStr(1)+')', 'DBRECEPC');

                ObdelajRezervacijo;

                dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                       'VPIS PLAÈILA REZERVACIJE  - REZ:'+
                       IntToStr(Rezervacija_id)+
                       ' - '  +ImeG+' - ' +
                       IntToStr(PlaciloID)+' '+
                       FormatFloat('###,###,##0.00',dmSQL1.SQL.FieldByName('ZNESEK_S').AsFloat));
              end

              else begin
                dmSQL.Exec('delete RACUNI_PLACILA where RACUN_ID=0 '+
                                                  ' and REZERVACIJA_ID = '+IntToStr(Rezervacija_id) +
                                                  ' and TIP_PLACILO_ID = '+IntToStr(PlaciloID) +
                                                  ' and ZNESEK = '+Znesek_str, 'DBRECEPC');
                if dmSQL.SQL.RowsAffected > 0 then
                  dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                         'BRISANJE PLAÈILA REZERVACIJE  - REZ:'+
                         IntToStr(Rezervacija_id)+
                         ' - '  +ImeG+' - ' +
                         IntToStr(PlaciloID)+' '+
                         FormatFloat('###,###,##0.00',dmSQL1.SQL.FieldByName('ZNESEK_S').AsFloat));
              end;

            end;
          end;

          dmSQL1.SQL.Next;
        end;

      except
        on E:exception do begin
          dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                           'NAPAKA AKONTACIJE RAÈ. - R:'+
                           IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                           IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                           ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                           ' - '  +ImeGosta_1+
                           ' - REZ:'+IntToStr(Rezervacija_id)+ ' - ' + E.message);
        end;
      end;

      dmSQL1.Free;
        //dmSQL1:=Nil;
    end;



end;

procedure ObdelajBallyNoveTocke;
var
  rezultat: Tstatus;
  Znesek, StRac, StTock1,StTock2 : double;
  OK : boolean;

  function K_nivoPodan : boolean;
  begin
    Result := (dmOdjava.BallyGost_Klub <> '') AND (dmOdjava.BallyGost_Klub <> '0');
  end;

begin
  with dmOdjava do
    if Bally_prm AND Bally_NT_ok_prm AND (dmOdjava.tblRacuniTIP_PLACILO_ID.AsInteger = 0) then begin

      OK := false;
      Znesek := 0;
      dmSQL.Query('select sum(RP.ZNESEK) as ZNESEK from RACUNI_PLACILA RP, PLACILO P '+
                  ' where RP.TIP_PLACILO_ID = P.TIP_PLACILO_ID '+
                    ' and P.METODA not in (8,11,12) '+
                    ' and RP.RACUN_ID = '+IntToStr(tblRacuniRACUN_ID.AsInteger) +
                    ' and RP.RACUN_ZAP= '+IntToStr(tblRacuniRACUN_ZAP.AsInteger), 'dbRecepc');

      if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('ZNESEK').AsFloat > 0) then
        Znesek := dmSQL.SQL.FieldByName('ZNESEK').AsFloat;

      if Znesek >= 1{0} then begin

        if dmOdjava.tblRacuniNAZIV_PARTNER.AsString <> '' then begin
          OK := false;
          {if BallyGost_id<>0 then
            MessageDlg(PrevedenTekst('Na raèunu za pravne osebe je nabiranje toèk onemogoèeno!'),mtWarning,[mbOk],0);}
        end
//----
        else if (dmOdjava.tblRacuni['CRM_ID'] <> null) AND (BallyGost_id<>0) AND K_nivoPodan then begin
               {MessageDlg(PrevedenTekst('Gost je èlan Privilege kluba in je upravièen do nabiranja novih toèk.'),mtWarning,[mbOk],0);}
          OK := MessageDlg(PrevedenTekst('Gost je èlan Privilege kluba in je upravièen do nabiranja novih toèk.'+#13+#13+
                           '                          '+PrevedenTekst('Nabiranja novih toèk?')), mtWarning,[mbYes,mbNo],0)=mrYes;
        end

        else if (BallyGost_id<>0) AND K_nivoPodan then begin
          frmBallyGost.Panel1.Caption := 'Izbira gosta za pridobivanje novih toèk';
          frmBallyGost.Operac_PPop := false;
          frmBallyGost.Operac_StopEsc := true;      { !!!!  ni možna prekinitev ????? }
          //frmBallyGost.ShowModal;
          OK := (frmBallyGost.ShowModal = mrOK) AND (BallyGost_id <> 0);
          frmBallyGost.Operac_StopEsc := false;
          //OK := BallyGost_id <> 0;
        end

        else if not Bally_PP_ok_prm then begin
          if MessageDlg(PrevedenTekst('Èe gost ima Privilege kartico, je upravièen do nabiranja novih toèk'),
                      mtWarning,[mbYes,mbNo],0)=mrYes then begin
            frmBallyGost.Panel1.Caption := 'Izbira gosta za pridobivanje novih toèk';
            frmBallyGost.Operac_PPop := false;
            frmBallyGost.ShowModal;
            OK := BallyGost_id <> 0;
          end;
        end;

//----
    (*    if (not Bally_KK_ok_prm) AND (not Bally_BU_ok_prm) and (not Bally_PP_ok_prm) then begin
           //(not Bally_PP_ok_prm) AND dmOdjava.tblRacuni['CRM_ID'] = null then begin
          if MessageDlg(PrevedenTekst('Èe gost ima Privilege kartico, je upravièen do nabiranja novih toèk'),
                      mtWarning,[mbYes,mbNo],0)=mrYes then begin
            frmBallyGost.Panel1.Caption := 'Izbira gosta za pridobivanje novih toèk';
            frmBallyGost.Operac_PPop := false;
            frmBallyGost.ShowModal;
          end;
        end
        else if BallyGost_id<>0 then
          MessageDlg(PrevedenTekst('Gost je èlani Privilege kluba in je upravièen do nabiranja novih toèk.'),mtWarning,[mbOk],0);
      *)


        if OK {(BallyGost_id<>0)} then begin

          rezultat := Tstatus.Create;

          try

            StRac := dmOdjava.tblRacuniRACUN_ID.AsInteger*100+dmOdjava.tblRacuniRACUN_ZAP.AsInteger; {Zaporedni}
            dmOdjava.BallyGostOK(dmOdjava.BallyGost_id, false, false, false);
            StTock1 := dmOdjava.BallyGost_Stanje;

{$IFDEF HIT_GOST}
            rezultat := InsertPOSRating(dmOdjava.BallyGost_id, Znesek, BallyGameCode_prm, BallyUporabniskoIme, BallyLokacija_prm, StRac);
            dmOdjava.BallyLog(rezultat.zahteva,rezultat.odgovor,rezultat.cas_z,rezultat.cas_o,rezultat.koda_napake,rezultat.napaka_opis,'InsertPOSRating');
{$ENDIF}

            if not rezultat.Napaka then begin

              dmOdjava.BallyGostOK(dmOdjava.BallyGost_id, false, false, false);
              StTock2 := dmOdjava.BallyGost_Stanje;

              dmOdjava.tblRacuni['CRM_ID'] := dmOdjava.BallyGost_id;
              dmOdjava.tblRacuni['CMP_TOCKE'] := StTock2 - StTock1;

              with dmOdjava do
                dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                                 'BALLY - R:'+
                                 IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                                 IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                                 ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                                 ' - '  +ImeGosta_1+
                                 ' - NOVE TOÈKE '+ FloatToStr(dmOdjava.BallyGost_id) +
                                                   ' ' + FormatFloat('###,###,##0.00',Znesek));
            end
            else begin
              MessageDlg(PrevedenTekst('NAPAKA: ')+rezultat.koda_napake+' '+dmOdjava.get_bally_napaka(rezultat.koda_napake),mtError,[mbOk],0);
              //MessageDlg(PrevedenTekst('NAPAKA: ')+rezultat.Napaka_opis,mtError,[mbOk],0);
              with dmOdjava do
                dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                                 'BALLY - R:'+
                                 IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                                 IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                                 ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                                 ' - '  +ImeGosta_1+
                                 ' - NOVE TOÈKE NAPAKA: '+rezultat.Napaka_opis);
            end;
          except
            MessageDlg(PrevedenTekst('NAPAKA: '),mtError,[mbOk],0);
            with dmOdjava do
              dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                               'BALLY - R:'+
                               IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                               IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                               ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                               ' - '  +ImeGosta_1+
                               ' - NOVE TOÈKE NAPAKA: '+rezultat.Napaka_opis);
          end;

          rezultat.Free;

        end;
      end;
    end;

end;

procedure ObdelajBallyPrivilegePopust;
var
  Params : array[0..2] of Variant;
  dmSQL1:TdmSql;
  rezultat:TAwardi;
  I:Integer;
  K_Nivo,PrizeID : string;
  PrizeQty, StRac : double;

  function ImaPrivilegePopust : boolean;
  begin
    Result := ((dmOdjava.tblRacuniPOPUST_ID_1.AsInteger <> 0) AND dmOdjava.JePrivilegePopust(dmOdjava.tblRacuniPOPUST_ID_1.AsInteger,K_Nivo)) OR
              ((dmOdjava.tblRacuniPOPUST_ID_2.AsInteger <> 0) AND dmOdjava.JePrivilegePopust(dmOdjava.tblRacuniPOPUST_ID_2.AsInteger,K_Nivo)) OR
              ((dmOdjava.tblRacuniPOPUST_ID_3.AsInteger <> 0) AND dmOdjava.JePrivilegePopust(dmOdjava.tblRacuniPOPUST_ID_3.AsInteger,K_Nivo)) OR
              ((dmOdjava.tblRacuniPOPUST_ID_4.AsInteger <> 0) AND dmOdjava.JePrivilegePopust(dmOdjava.tblRacuniPOPUST_ID_4.AsInteger,K_Nivo));

  end;

begin
  if Bally_prm AND Bally_PP_ok_prm AND (dmOdjava.tblRacuni['CRM_ID'] > 0) AND ImaPrivilegePopust then begin

    dmSQL1:=TdmSql.Create(nil);

    rezultat:=TAwardi.Create;

    Params[0] := K_Nivo;
    Params[1] := dmOdjava.tblRacuniRACUN_ID.AsInteger;
    Params[2] := dmOdjava.tblRacuniRACUN_ZAP.AsInteger;
    dmSQL1.QueryPrm('select SM5.PRIZE_ID, SM5.PRIZE_NAZIV, PP.IZDAJ_PRIZE_ID, sum(RACUN_STORITVE.VREDNOST_POPUSTA_1) ZN_popusta '+
                     ' from RACUN_STORITVE, STORITEV, STORITEV_KRITERIJ SK, SM5, PRIVILEGE_POPUSTI PP '+
                    ' where Trim(Upper(PP.KLUBSKI_NIVO)) = :Nivo and '+
                          ' Trim(Upper(PP.DAN_V_TEDNU)) = ''TEDEN'' and '+
                          ' SM5.ID = PP.SM5_ID(+) and '+
                          ' NVL(SK.SM5_ID,0) = SM5.ID(+) and '+
                          ' NVL(SK.SKUPINA_ID,1) = 1 and '+
                          ' (NVL(SK.OBRAT_ID,0)=0 OR SK.OBRAT_ID=RACUN_STORITVE.OBRAT_ID) and '+
                          ' STORITEV.KRITERIJ_ID_1 = SK.KRITERIJ_ID(+) and '+
                          ' RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE and '+
                          ' RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID and '+
                          ' nvl(RACUN_STORITVE.VREDNOST_POPUSTA_1,0) <> 0 and '+
                          ' RACUN_STORITVE.RACUN_ID=:Rac and '+
                          ' RACUN_STORITVE.RACUN_ZAP=:Zap '+
                   ' group by SM5.PRIZE_ID, SM5.PRIZE_NAZIV, PP.IZDAJ_PRIZE_ID', 'dbRecepc', Params);

    if not dmSQL1.SQL.EOF then begin

      while not dmSQL1.SQL.EOF do begin

          //PrizeID := dmSQL1.SQL.FieldByName('PRIZE_ID').AsString;
          PrizeID := dmSQL1.SQL.FieldByName('IZDAJ_PRIZE_ID').AsString;
          PrizeQty:= dmSQL1.SQL.FieldByName('ZN_popusta').AsFloat;
  //        PrizeQty:= Int(dmSQL1.SQL.FieldByName('ZN_popusta').AsFloat * 100) / 100;
  //        PrizeQty:= Int(dmSQL1.SQL.FieldByName('ZN_popusta').AsFloat);

          if PrizeQty > 0 then
{$IFDEF HIT_GOST}
            DodajPrize(PrizeID, FloatToStr(PrizeQty), true);
{$ENDIF}

        dmSQL1.SQL.Next;
      end;

      try

        StRac := dmOdjava.tblRacuniRACUN_ID.AsInteger*100+dmOdjava.tblRacuniRACUN_ZAP.AsInteger; {Zaporedni}

{$IFDEF HIT_GOST}
        rezultat:= IssueAwards(dmOdjava.BallyGost_id,dmOdjava.BallyUporabniskoIme,BallyLokacija_prm, StRac);
        dmOdjava.BallyLog(rezultat.zahteva,rezultat.odgovor,rezultat.cas_z,rezultat.cas_o,rezultat.koda_napake,rezultat.napaka_opis,'IssueAwards');
{$ENDIF}


        if not rezultat.Napaka then begin
          with dmOdjava do
            dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                             'BALLY - R:'+
                             IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                             IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                             ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                             ' - '  +ImeGosta_1+
                             ' - PRIVILEGE POPUST '+ FloatToStr(dmOdjava.BallyGost_id) +
                                               ' ' + PrizeID +
                                               ' ' + FormatFloat('###,###,##0.00',PrizeQty));
        end
        else begin
          MessageDlg(PrevedenTekst('NAPAKA: ')+rezultat.koda_napake+' '+dmOdjava.get_bally_napaka(rezultat.koda_napake),mtError,[mbOk],0);
          //MessageDlg(PrevedenTekst('NAPAKA: ')+rezultat.Napaka_opis,mtError,[mbOk],0);
          with dmOdjava do
            dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                             'BALLY - R:'+
                             IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                             IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                             ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                             ' - '  +ImeGosta_1+
                             ' - PRIVILEGE POPUST NAPAKA: '+rezultat.Napaka_opis);
        end;
      except
        MessageDlg(PrevedenTekst('NAPAKA: '),mtError,[mbOk],0);
        with dmOdjava do
          dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                           'BALLY - R:'+
                           IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                           IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                           ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                           ' - '  +ImeGosta_1+
                           ' - PRIVILEGE POPUST NAPAKA: '+rezultat.Napaka_opis);
      end;
    end;

    rezultat.Free;

    dmSQL1.Free;
    //dmSQL1:=Nil;

  end;
end;

procedure UskladiPlacilo_TipProgram(Racun,Zapored, Prijava : Integer);

  function TipUstrezen(Tip : LongInt) : boolean;
  begin
    Result := true;

    if Tip <> 0 then begin
      if TG_TP_popust_prm=1 then
        Result := dmOdjava.tblRacuniTipPrograma.AsInteger = Tip
      else
        Result := dmOdjava.tblRacuniTipGosta.AsInteger = Tip;
    end;
  end;

begin
  if dmOdjava.JePlaciloRacuna(Racun,Zapored, PlaciloIntV_prm) AND (not TipUstrezen(TipG_IntV_prm)) then begin

    with dmOdjava do begin
      { spremeni nosilca }
      SpremeniTG_prijave(tblRacuniPRIJAVA_ID.AsInteger,TipG_IntV_prm,TipG_IntV_prm);

      { spremeni povezane prijave }
      sqlPovezane_prij.Close;
      sqlPovezane_prij.SQL.Clear;
      sqlPovezane_prij.SQL.Add('select RACUN_ID, PRIJAVA_ID, PRISTOP_ZAP, STATUS ' +
                               'from RACUN_PRIJAVE ' +
                               'where RACUN_ID = ' + IntToStr(StRacuna_1) +
                                ' AND STATUS<>3');
      sqlPovezane_prij.Open;

      while not sqlPovezane_prij.EOF do begin

        SpremeniTG_prijave(sqlPovezane_prij['PRIJAVA_ID'],TipG_IntV_prm,TipG_IntV_prm);

        sqlPovezane_prij.Next;
      end;
      sqlPovezane_prij.Close;
    end;
  end;
end;

procedure PreveriInZapisiDolgGosta(ID: byte; Rac_id,Zap_id : LongInt; G_id : Double);
var
  Tekst, NazObrat : string;
begin
  with dmOdjava do
    if ID=0 then begin   { plaèilo dolg }
      if ZapisiDolznika_prm AND JePlaciloRacuna(Rac_id,Zap_id, PlaciloDolg_prm) then begin

        Tekst := PrevedenTekst('Dolžnik - PLAÈILO DOLG')+PrevedenTekst(' raè. ') + IntToStr(Rac_id) + '; ';

        if MessageDlg(PrevedenTekst('Potrdi vpisi podatka o dolžniku v opombo gosta!') +#13+#13+ Tekst,
                      mtWarning,[mbYes,mbNo],0)=mrYes then begin

          if StatusDolznik<>0 then
            dmSQL.Exec(KonvertSQL.Prevedi_SQL(
                       'update GOST set STALNOST = '+IntToStr(StatusDolznik) +
                                       ',OPOMBA = '+#39+Tekst+#39+' || OPOMBA'+
                       ' where GOST_ID='+FloatToStr(G_id)), 'dbRecepc')
          else
            dmSQL.Exec(KonvertSQL.Prevedi_SQL(
                       'update GOST set OPOMBA = '+#39+Tekst+#39+' || OPOMBA'+
                       ' where GOST_ID='+FloatToStr(G_id)), 'dbRecepc');
        end;
      end;
    end
    else if ID=1 then begin  { zalkuèek raèuna v mirovanju s protiknjižbami }
      if ZapisiDolznika_prm AND (ABS(tblRacuniZNESEK_RACUNA.AsFloat) < 0.01) AND (G_id <> 0) then begin

        NazObrat := NazivObrata(tblRacuniOBRAT_ID.AsInteger);

        dmSQL.Query('select sum((KOLICINA*CENA_SIT)-VREDNOST_POPUSTA) as ZNES '+
                     ' from RACUN_STORITVE '+
                    ' where (KOLICINA*CENA_SIT)-VREDNOST_POPUSTA < 0 '+
                      ' and RACUN_ID='+IntToStr(Rac_id)+
                      ' and RACUN_ZAP='+IntToStr(Zap_id), 'dbRecepc');

        if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('ZNES').AsFloat<0) then begin

          Tekst := PrevedenTekst(' Dolžnik - ') + FormatDateTime('mmmm, yyyy', Int(tblRacuni['DATUM_RACUNA'])) +
                   ' ' + NazObrat +
                   PrevedenTekst(' raè. ') + IntToStr(Rac_id) + '/' + IntToStr(Zap_id) + '   ' +
                   FormatFloat('##,###,##0.00', ABS(dmSQL.SQL.FieldByName('ZNES').AsFloat)) + ' ' + 'EUR';

          if MessageDlg(PrevedenTekst('Potrdi vpisi podatka o dolžniku v opombo gosta!') +#13+#13+ Tekst,
                        mtWarning,[mbYes,mbNo],0)=mrYes then begin

            if StatusDolznik<>0 then
              dmSQL.Exec(KonvertSQL.Prevedi_SQL(
                         'update GOST set STALNOST = '+IntToStr(StatusDolznik) +
                                         ',OPOMBA = OPOMBA || '+#39+Tekst+#39+
                         ' where GOST_ID='+FloatToStr(G_id)), 'dbRecepc')
            else
              dmSQL.Exec(KonvertSQL.Prevedi_SQL(
                         'update GOST set OPOMBA = OPOMBA || '+#39+Tekst+#39+
                         ' where GOST_ID='+FloatToStr(G_id)), 'dbRecepc');

          end;
        end;
      end;
    end;
end;

procedure PobrisiDolgGosta(Rac_id,Zap_id : LongInt; G_id : Double);
var
  Tekst : string;
begin
  with dmOdjava do { plaèilo dolg }
    if ZapisiDolznika_prm AND JePlaciloRacuna(Rac_id,Zap_id, PlaciloDolg_prm) then begin

      Tekst := PrevedenTekst('Dolžnik - PLAÈILO DOLG')+PrevedenTekst(' raè. ') + IntToStr(Rac_id) + '; ';

      try
        dmSQL.Exec(KonvertSQL.Prevedi_SQL(
                         'update GOST set OPOMBA = replace(OPOMBA,'+#39+Tekst+#39+','''')'+
                         ' where GOST_ID='+FloatToStr(G_id)), 'dbRecepc');
      except
      end;
    end;
end;

function PlaciloFiskalOK(var ImaPlac : boolean) : boolean;
begin
  Result := true;
  ImaPlac := true;
  with frmOdjava,dmOdjava do begin
    try
      dmSQL.Query('select COUNT(1) as CNT_PLAC, '+
                         'SUM(case when coalesce(PLACILO.F_PLACILO,''T'') <> ''T'' then 1 else 0 end) as CNT_FISK '+
                   ' from RACUNI_PLACILA,PLACILO '+
                  ' where RACUNI_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID '+
                    ' and RACUNI_PLACILA.RACUN_ID = '+IntToStr(tblRacuniRACUN_ID.AsInteger)+
                    ' and RACUNI_PLACILA.RACUN_ZAP = '+IntToStr(tblRacuniRACUN_ZAP.AsInteger), 'dbRecepc');
      {dmSQL.Query('select COUNT(1) as CNT from RACUNI_PLACILA,PLACILO '+
                  ' where RACUNI_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID '+
                    ' and coalesce(PLACILO.F_PLACILO,''T'') <> ''T'''+
                    ' and RACUNI_PLACILA.RACUN_ID = '+IntToStr(tblRacuniRACUN_ID.AsInteger)+
                    ' and RACUNI_PLACILA.RACUN_ZAP = '+IntToStr(tblRacuniRACUN_ZAP.AsInteger), 'dbRecepc');}
      if not dmSQL.Prazno then begin
        {Result := dmSQL.SQL.FieldByName('CNT').AsInteger > 0;}
        Result := dmSQL.SQL.FieldByName('CNT_FISK').AsInteger > 0;
        ImaPlac:= dmSQL.SQL.FieldByName('CNT_PLAC').AsInteger > 0;
      end;
    except
    end;
  end;
end;

procedure PostaviStatusInZaporedRacuna(ID_oper : byte);
var
  Status,StatusP : integer;
  Dokum_id : integer;
  IzMirovanja, UpdateStatus : boolean;
  PlaciloJeFiskalno, ImaPlacila : boolean;
begin
  if ID_oper=3 then begin    {zakljucek deljenega brez izpisa}
    Status := 1;
    ID_oper:= 1;
  end
  else if ID_oper in [4,5] then     {mirovanje}
    Status := 1
  else if ID_oper=2 then begin    {delitev racuna}
    Status := 1;
    ID_oper:= 1;
  end
  else
    Status := ID_oper;

  StatusP := Status;
  if ID_oper = 4 then {mirovanje}
    StatusP := 0;

  IzMirovanja := ID_oper = 5;
  UpdateStatus := false;


  with dmOdjava do begin
    if (tblRacuni['RACUN_ZAP'] = 0) AND (TipRacuna <> 0) then begin
      PopraviZap_Status_Proc_stor(tblRacuni['RACUN_ID'],
                                  tblRacuni['RACUN_ZAP'], ZaporedniRacun, Status);
      PopraviZap_Status_plac(tblRacuni['RACUN_ID'],
                             tblRacuni['RACUN_ZAP'], ZaporedniRacun, Status);

      tblRacuni['RACUN_ZAP'] := ZaporedniRacun; {1} { prvi vmesni }

      if ID_oper<>0 then
        tblRacuni['STATUS'] := ID_oper;
    end
    else if (tblRacuni['RACUN_ZAP'] <> 0) AND (TipRacuna = 0) then begin
      PopraviZap_Status_Proc_stor(tblRacuni['RACUN_ID'],
                                  tblRacuni['RACUN_ZAP'], 0, Status);
      PopraviZap_Status_plac(tblRacuni['RACUN_ID'],
                             tblRacuni['RACUN_ZAP'], 0, Status);

      tblRacuni['RACUN_ZAP'] := 0;  { koncni racun }

      if ID_oper<>0 then
        tblRacuni['STATUS'] := ID_oper;
    end
    else begin
      PopraviZap_Status_Proc_stor(tblRacuni['RACUN_ID'],
                                  tblRacuni['RACUN_ZAP'], 99, Status);
      PopraviStatus_plac(tblRacuni['RACUN_ID'],tblRacuni['RACUN_ZAP'], Status);

      if ID_oper<>0 then
        tblRacuni['STATUS'] := ID_oper;
    end;

    if ID_oper<>0 then
      PopraviStatus_prij(tblRacuni['RACUN_ID'],tblRacuni['RACUN_ZAP'], Status);

    if IzMirovanja then begin
      if (tblRacuni['DATUM_RACUNA'] >= DatumUraObracuna) AND
         (Int(tblRacuni['DATUM_DO']) >= Int(tblRacuni['DATUM_RACUNA'])) AND
         (tblRacuni['DOKUMENT_ID'] = NULL) then
        tblRacuni['STATUS'] := 1
      else begin
        tblRacuni['STATUS'] := 2;
        UpdateStatus := true;
      end;
      tblRacuni['DATUM_RACUNA'] := Now;
      tblRacuni['DATUM_DDV'] := tblRacuni['DATUM_RACUNA'];
      tblRacuni['OSEBA_ID'] := TekocaOseba;
    end;

    if (ID_oper <> 0) AND (ID_oper <> 4) then begin
      try

{ 25.01.2017 !!!
        if DobavnicaJeFakt_prm AND (tblRacuniTIP_PLACILO_ID.AsInteger = 1) then begin
          Dokum_id := dmAI_Rac.NovaSifra_Obrat(dmOdjava.TekociObrat,2,'RACUN_DOKUM_ID');
          tblRacuniDOKUMENT_ID.AsString := 'F'+IntToStr(Dokum_id);
        end
        else begin
          Dokum_id := dmAI_Rac.NovaSifra_Obrat(dmOdjava.TekociObrat,tblRacuniVRSTA.AsInteger,'RACUN_DOKUM_ID');
          tblRacuniDOKUMENT_ID.AsString := IntToStr(Dokum_id);
        end;
 25.01.2017 !!!}

        if FiskalDLL_prm then begin
          tblRacuni['DATUM_RACUNA'] := Now;
          tblRacuni['DATUM_DDV'] := tblRacuni['DATUM_RACUNA'];

          if FiskalSI_prm then begin
//
            PlaciloJeFiskalno := PlaciloFiskalOK(ImaPlacila);

            if Fiskal_StevilcenjeDOB_prm then begin

//              if ((tblRacuniTIP_PLACILO_ID.AsInteger = 0) AND ImaPlacila) OR   -- 07.03.2019
//                 PlaciloJeFiskalno then begin
              if PlaciloJeFiskalno then begin
                Dokum_id := dmAI_Rac.NovaSifra_Obrat(dmOdjava.TekociObrat,0,'RACUN_DOKUM_ID');
                tblRacuniVRSTA.AsInteger := 0;
                tblRacuniDOKUMENT_ID.AsString := IntToStr(Dokum_id);
              end
              else if DobavnicaJeFakt_prm AND (tblRacuniTIP_PLACILO_ID.AsInteger = 1) then begin
                Dokum_id := dmAI_Rac.NovaSifra_Obrat(dmOdjava.TekociObrat,2,'RACUN_DOKUM_ID');
                tblRacuniVRSTA.AsInteger := 2;
                tblRacuniDOKUMENT_ID.AsString := 'F'+IntToStr(Dokum_id);
              end
              else begin
                Dokum_id := dmAI_Rac.NovaSifra_Obrat(dmOdjava.TekociObrat,3,'RACUN_DOKUM_ID');
                tblRacuniVRSTA.AsInteger := 3;
                tblRacuniDOKUMENT_ID.AsString := 'D'+IntToStr(Dokum_id);
              end;
            end
            else begin
              if DobavnicaJeFakt_prm AND (tblRacuniTIP_PLACILO_ID.AsInteger = 1) then begin
                Dokum_id := dmAI_Rac.NovaSifra_Obrat(dmOdjava.TekociObrat,2,'RACUN_DOKUM_ID');
                tblRacuniVRSTA.AsInteger := 2;
                tblRacuniDOKUMENT_ID.AsString := 'F'+IntToStr(Dokum_id);
              end
              else begin
                Dokum_id := dmAI_Rac.NovaSifra_Obrat(dmOdjava.TekociObrat,tblRacuniVRSTA.AsInteger,'RACUN_DOKUM_ID');
                tblRacuniDOKUMENT_ID.AsString := IntToStr(Dokum_id);
              end;
            end;


            if PlaciloJeFiskalno then begin
              tblRacuni['FISKALIZACIJA'] := 1;
              tblRacuni['F_STEVILKA_RACUNA'] := Dokum_id;
            end
            else
              tblRacuni['FISKALIZACIJA'] := 0;

            tblRacuni['F_POS_ID'] := FiskalPOS_ID_prm;
            tblRacuni['F_POSLOVNI_PROSTOR_ID'] := Fiskal_PoslP_ID;

//
{ 25.01.2017 !!!
            if PlaciloFiskalOK then
              tblRacuni['FISKALIZACIJA'] := 1
            else
              tblRacuni['FISKALIZACIJA'] := 0;

            tblRacuni['F_STEVILKA_RACUNA'] := Dokum_id;
            tblRacuni['F_POS_ID'] := FiskalPOS_ID_prm;
            tblRacuni['F_POSLOVNI_PROSTOR_ID'] := Fiskal_PoslP_ID;
 25.01.2017 !!!}
          end
          else begin

            if DobavnicaJeFakt_prm AND (tblRacuniTIP_PLACILO_ID.AsInteger = 1) then begin
              Dokum_id := dmAI_Rac.NovaSifra_Obrat(dmOdjava.TekociObrat,2,'RACUN_DOKUM_ID');
              tblRacuniVRSTA.AsInteger := 2;
              tblRacuniDOKUMENT_ID.AsString := 'F'+IntToStr(Dokum_id);
            end
            else begin
              Dokum_id := dmAI_Rac.NovaSifra_Obrat(dmOdjava.TekociObrat,tblRacuniVRSTA.AsInteger,'RACUN_DOKUM_ID');
              tblRacuniDOKUMENT_ID.AsString := IntToStr(Dokum_id);
            end;

            if PlaciloFiskalOK(ImaPlacila) then begin
              tblRacuni['FISKALIZACIJA'] := 1;
              tblRacuni['F_STEVILKA_RACUNA'] := Dokum_id;
              tblRacuni['F_POS_ID'] := FiskalPOS_ID_prm;
              tblRacuni['F_POSLOVNI_PROSTOR_ID'] := Fiskal_PoslP_ID;
            end
            else
              tblRacuni['FISKALIZACIJA'] := 0;
          end;
        end
        else begin
          if DobavnicaJeFakt_prm AND (tblRacuniTIP_PLACILO_ID.AsInteger = 1) then begin
            Dokum_id := dmAI_Rac.NovaSifra_Obrat(dmOdjava.TekociObrat,2,'RACUN_DOKUM_ID');
            tblRacuniVRSTA.AsInteger := 2;
            tblRacuniDOKUMENT_ID.AsString := 'F'+IntToStr(Dokum_id);
          end
          else begin
            Dokum_id := dmAI_Rac.NovaSifra_Obrat(dmOdjava.TekociObrat,tblRacuniVRSTA.AsInteger,'RACUN_DOKUM_ID');
            tblRacuniDOKUMENT_ID.AsString := IntToStr(Dokum_id);
          end;
        end;

      except
      end;

      ObdelajBallyNoveTocke;

      IzvediPreracun(true);

      tblRacuni.Post;             {!!!!!! SQL : INERT, DELETE  !!!!!!!}

      if E_Racun_prm AND UpdateStatus then begin
        dmSQL.Exec('update RACUNI set STATUS=1 '+
                   ' where RACUN_ID='+IntToStr(tblRacuniRACUN_ID.AsInteger)+
                     ' and RACUN_ZAP='+IntToStr(tblRacuniRACUN_ZAP.AsInteger), 'dbRecepc');
        dmSQL.Exec('update RACUNI set STATUS=2 '+
                   ' where RACUN_ID='+IntToStr(tblRacuniRACUN_ID.AsInteger)+
                     ' and RACUN_ZAP='+IntToStr(tblRacuniRACUN_ZAP.AsInteger), 'dbRecepc');
      end;

      ObdelajTocke(tblRacuniRACUN_ID.AsInteger,tblRacuniRACUN_ZAP.AsInteger,tblRacuniPRIJAVA_ID.AsInteger,tblRacuniGOST_ID.Value,1);

      ObdelajBonus(tblRacuniRACUN_ID.AsInteger,tblRacuniRACUN_ZAP.AsInteger,tblRacuniPRIJAVA_ID.AsInteger,tblRacuniGOST_ID.Value,1);

      ObdelajRacun_Avansi(1);

      ObdelajBallyPrivilegePopust;

      UskladiPlacilo_TipProgram(tblRacuniRACUN_ID.AsInteger,tblRacuniRACUN_ZAP.AsInteger,tblRacuniPRIJAVA_ID.AsInteger);
      if PlaciloDolg_prm <> 0 then
        PreveriInZapisiDolgGosta(0, tblRacuniRACUN_ID.AsInteger,tblRacuniRACUN_ZAP.AsInteger,tblRacuniGOST_ID.Value);

    end
    else begin
      IzvediPreracun(true);
      tblRacuni.Post;             {!!!!!! SQL : INERT, DELETE  !!!!!!!}
    end;
//  if tblRacuniRACUN_ID.AsInteger=0 then  OdpriRacun(StRacuna_1,StRacuna_2,StRacuna_zap);

    if IzMirovanja then
      PreveriInZapisiDolgGosta(1, tblRacuniRACUN_ID.AsInteger,tblRacuniRACUN_ZAP.AsInteger,tblRacuniGOST_ID.Value);
  end;
end;

{----------------------------------------------------------}

procedure PobrisiOznakePTT(Racun,Zapored : Integer);
begin
  dmSQL.Exec('update IMPULZI set RACUN_ID=0'+
                              ', RACUN_ZAP=0'+
                              ', STATUS=0'+
             ' where (PRIJAVA_ID=0 OR PRIJAVA_ID is NULL)'+
               ' and RACUN_ID='+IntToStr(Racun)+
               ' and RACUN_ZAP='+IntToStr(Zapored), 'dbRecepc');
end;


function TfrmOdjava.SpremeniGostaTipKartPrijOK(Prijava : LongInt;
                                               Tip_K : string) : boolean;
var
  dmSQL1:TdmSql;
begin
  Result := false;

  try
    dmSQL1:=TdmSql.Create(self);

    try
      if Tip_K='X' then
        dmSQL1.Exec('update KARTPRIJ set TIP_KART='+#39+Tip_K+#39+
                    ' where TIP_KART<>'+#39+'X'+#39+
                    '   and PRIJAVA_ID='+IntToStr(Prijava),'DBRECEPC')
      else
        dmSQL1.Exec('update KARTPRIJ set TIP_KART=coalesce(TIP_KART_STOP,'+#39+Tip_K+#39+')'+
                    ' where TIP_KART<>'+#39+'X'+#39+
                    '   and PRIJAVA_ID='+IntToStr(Prijava),'DBRECEPC');

      Result := true;
    except
    end;

  finally
    dmSQL1.Free;
    //dmSQL1:=Nil;
  end;

  {try
    dmSQL.Exec('update KARTPRIJ set TIP_KART='+#39+Tip_K+#39+
               ' where TIP_KART<>'+#39+'X'+#39+
               '   and PRIJAVA_ID='+IntToStr(Prijava),'DBRECEPC');

    Result := true;
  except
  end;}

  if (PisiDataPan_prm OR {PisiProTrade_prm OR  29.06.2021 ni CheckOut} PisiOnity_prm) AND (Tip_K='X') then begin
// odjava
    OdjavaKartice(Prijava);
  end;
end;

function GarancijaPrijave(P_id : integer) : integer;
begin
  Result := 1;
  try
    with dmOdjava do begin
      dmSQL.Query('select PLACILO_ID,PRIJAVA_ID from PRIJAVA where OBRAT_ID='+IntToStr(dmOdjava.TekociObrat)+
                    ' and PRIJAVA_ID='+IntToStr(P_id), 'dbRecepc');
      if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('PRIJAVA_ID').AsInteger=P_id) then
        Result := dmSQL.SQL.FieldByName('PLACILO_ID').AsInteger;
    end;
  except
  end;
end;

function TfrmOdjava.SpremeniSeznamGostovTipKartPrijOK(Prijava,Racun,TipGost : LongInt; Datum_do : TDateTime) : boolean;
var
  Tip_K : string;
  dmSQL1:TdmSql;
begin
  Result := false;
  try
    dmSQL1:=TdmSql.Create(self);

    try
      Tip_K := 'R';
      if (Recepcija_prm='HIT') then begin
        if Prij_Dokument_prm AND (GarancijaPrijave(Prijava)=0) then
          Tip_K := 'Y'
        else if (TipGost=TipGostBlokada_prm) OR                         { blokiran tip gosta }
                ((TipGostBlokada_prm<>0) AND (Datum_do>Date)) then      { raèun v naprej }
          Tip_K := 'Q';
      end;


     { dmSQL.Exec('update KARTPRIJ set TIP_KART='+#39+Tip_K+#39+
                 ' where TIP_KART<>'+#39+'X'+#39+
                 '  and (PRIJAVA_ID='+IntToStr(Prijava)+
                 '    or PRIJAVA_ID in '+
                 '(select prijava_id from racun_prijave '+
                  'where racun_id='+IntToStr(Racun)+'))','DBRECEPC'); }

      dmSQL.Exec('update KARTPRIJ set TIP_KART=coalesce(TIP_KART_STOP,'+#39+Tip_K+#39+')'+
                 ' where TIP_KART<>'+#39+'X'+#39+
                 '  and PRIJAVA_ID in '+
                      '(select prijava_id from racun_prijave where racun_id='+IntToStr(Racun)+
                       ' union '+
                       'select distinct prijava_id from racuni where racun_id='+IntToStr(Racun)+')','DBRECEPC');


      Result := true;
    except
    end;

  finally
    dmSQL1.Free;
    //dmSQL1:=Nil;
  end;
end;

function TfrmOdjava.StornoGostaTipKartPrijOK(Prijava : LongInt; TipGost : Integer) : boolean;
var
  Tip_K : string;
  dmSQL1:TdmSql;
begin
  Result := false;
  try
    dmSQL1:=TdmSql.Create(self);

    try
      Tip_K := 'R';
      if (Recepcija_prm='HIT') then begin
        if Prij_Dokument_prm AND (GarancijaPrijave(Prijava)=0) then
          Tip_K := 'Y'
        else if (TipGost=TipGostBlokada_prm) then
          Tip_K := 'Q';
      end;

      dmSQL.Exec('update KARTPRIJ set TIP_KART=coalesce(TIP_KART_STOP,'+#39+Tip_K+#39+')'+
                 ' where PRIJAVA_ID='+IntToStr(Prijava),'DBRECEPC');

      Result := true;
    except
    end;

  finally
    dmSQL1.Free;
    //dmSQL1:=Nil;
  end;

  if PisiDataPan_prm then begin
// storno odjave --> ponovna prijava
  end;
end;

{----------------------------------------------------------}

function BrezPlacil : boolean;
begin
  Result := false;
  with frmOdjava,dmOdjava do begin
    try
      dmSQL.Query('select Count(RACUN_ID) as CNT from RACUNI_PLACILA where RACUN_ID='+
                   IntToStr(dmOdjava.tblRacuniRACUN_ID.AsInteger)+' and RACUN_ZAP='+
                   IntToStr(dmOdjava.tblRacuniRACUN_ZAP.AsInteger), 'dbRecepc');
      Result := not ((not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('CNT').AsInteger > 0));
    except
    end;
  end;
end;

//function BrezStoritev : boolean;
//begin
//  Result := false;
//  with frmOdjava,dmOdjava do begin
//    try
//      dmSQL.Query('select Count(RACUN_ID) as CNT from RACUN_STORITVE where RACUN_ID='+
//                   IntToStr(dmOdjava.tblRacuniRACUN_ID.AsInteger)+' and RACUN_ZAP='+
//                   IntToStr(dmOdjava.tblRacuniRACUN_ZAP.AsInteger), 'dbRecepc');
//      Result := not ((not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('CNT').AsInteger > 0));
//    except
//    end;
//  end;
//end;

function GremoNaIzpis_OK : boolean;
var
  Tekst : string;
begin
  with frmOdjava,dmOdjava do begin

    Result := true;

    if dmOdjava.AutoOdjava OR
       (KoncniRezime_prm AND (tblRacuni['RACUN_ZAP'] = 0)) then
      Exit;  { vedno izpis }

    if (tblRacuniSkupajStoritve.AsFloat = 0) AND
       (tblRacuniSTARI_DOLG.AsFloat = 0) AND
       (tblRacuniDOLG_RACUNA.AsFloat = 0) AND
       (tblRacuniZNESEK_RACUNA.AsFloat = 0) AND
       (tblRacuniPlacano.AsFloat = 0) AND BrezPlacil then begin //(BrezPlacil or BrezStoritev) then begin

      PrazenRacun := true;

      if IzpisiPrazenRac_prm then
        Result := true

      else begin
        Result := false;

        if ReadOnly then begin
          if Prevedi_prm then
            Tekst := 'Raèun je prazan! Obrada raèuna bez štampanja?'
          else
            Tekst := 'Raèun je prazen! Ali obdelam raèun BREZ IZPISA?';

          Result := not SporociloPotrdi(Tekst);
        end;
      end;
    end;
  {  else if (Recepcija_prm='KRKA_ZDR') AND (tblRacuni['TIP_PLACILO_ID']=1) then begin
      Tekst := 'Dobavnica je zakljuèena! Ali želite izpisati dobavnico na tiskalnik?';

      Result := SporociloPotrdi(Tekst);
    end;  }
  end;
end;

procedure VpisProtiknjizbe;
var
  Koliko,Cena,Vrednost : Double;

  procedure VpisiV_premestitev;
  var
    Pozic : Integer;
    Cena_str,Kolic_str : string;
    Sedaj : TDateTime;
  begin
    with dmOdjava do begin
      Pozic := NovaPozicija_gib(tblRacuni['PRIJAVA_ID']);
      Sedaj := Now;
      Cena := - Vrednost/Koliko;
//      Koliko := -Koliko;
      str(Cena:16:5,Cena_str);
      str(Koliko:13:2,Kolic_str);

      dmSQL.Exec('insert into PREMESTITEV '+
                   '(PRIJAVA_ID,PREMESTITEV_ID,OBRAT_ID,STATUS,PRIJAVLJEN,IZPIS_DANE,NAC_OBR_STORITEV,'+
                    'DAT_ZAC,DAT_KON,VRSTA_PROSTORA,VRSTA_STORITVE,STORITEV_ID,CENIK_AI,'+
                    'KOLICINA,VALUTA_ID,CENA_SIT,CENA_VLT,OSEBA_ID,RECEPTOR_ID) '+
                   'values ('+IntToStr(tblRacuni['PRIJAVA_ID'])+','+
                              IntToStr(Pozic)+','+
                              IntToStr(tblRacuni['OBRAT_ID'])+','+
                              #39+'N'+#39+',' + #39+'D'+#39+',' + '0' +','+
                              IntToStr(Hotelski_prosti)+','+
                              FormatSQLDateTime(Sedaj+1)+','+
                              FormatSQLDateTime(Sedaj+1)+','+
                             '0' +','+
                              IntToStr(5)+','+
                              IntToStr(SifraPrenosEuro_prm)+','+
                              IntToStr(0)+','+
                              Kolic_str+','+
                              IntToStr(VodilnaValuta_prm)+','+
                              Cena_str+','+
                             '0' +','+
                              IntToStr(tblRacuniOBRAT_ID.AsInteger)+','+
                              IntToStr(TekocaOseba)+')', 'DBRECEPC');
    end;
  end;



begin
  with frmOdjava,dmOdjava do begin
    try
      dmSQL.Query('select sum(KOLICINA) KOL, sum(KOLICINA*CENA_SIT) VRED '+
                  'from RACUN_STORITVE '+
                  'where RACUN_ID='+IntToStr(tblRacuniRACUN_ID.AsInteger) +
                   ' and RACUN_ZAP='+IntToStr(tblRacuniRACUN_ZAP.AsInteger) +
                   ' and VRSTA_STORITVE=5 '+
                   ' and STORITEV_ID='+IntToStr(SifraPrenosEuro_prm), 'dbRecepc');
      if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('KOL').AsInteger <> 0) AND
                                (dmSQL.SQL.FieldByName('VRED').AsFloat <> 0) then begin
        Koliko := dmSQL.SQL.FieldByName('KOL').AsInteger;
        Vrednost := dmSQL.SQL.FieldByName('VRED').AsFloat;

        VpisiV_premestitev;
      end;

    except
    end;
  end;
end;

procedure IzpisCekov;
var
  Koliko,Iti : Integer;
  Operac : word;

  procedure ObdelajIzpisCekov;
  var
    Znes : double;
    Naziv, znesek, datum, znesek_z_besedo : String;

    procedure TiskajCek;
    begin
      Tiskalnik.ZacetekDokumenta(' ');
      Tiskalnik.Resetiraj;
      Tiskalnik.Tisk_W(' ');
      Tiskalnik.Blank(3);
      Tiskalnik.RawPrint('                                        ' + Znesek);
      Tiskalnik.Blank(1);
      Tiskalnik.Tisk_B(' ');
      Tiskalnik.RawPrint('        ' + znesek_z_besedo);
      Tiskalnik.Blank(0);
      Tiskalnik.Tisk_B(' ');
      Tiskalnik.RawPrint('        ' + Naziv);
      Tiskalnik.Blank(1);
      Tiskalnik.Tisk_B(' ');
      Tiskalnik.RawPrint('                                       ' + 'Izola  ' + Datum);
      Tiskalnik.Blank(1);
      Tiskalnik.Tisk_B(' ');

      Tiskalnik.Odrezi;
      Tiskalnik.KonecDokumenta;
    end;

  begin
    with frmOdjava,dmOdjava do begin
      dmSQL.Query('SELECT PARTNER.NAZIV, RACUNI_PLACILA.ZNESEK, RACUNI_PLACILA.DATUM_UPDATE '+
                  ' FROM RACUNI_PLACILA,PARTNER '+
                  'WHERE RACUNI_PLACILA.PARTNER_ID = PARTNER.PARTNER_ID '+
                  '  AND RACUNI_PLACILA.TIP_PLACILO_ID = '+IntToStr(PlaciloCek_prm)+
                  '  AND RACUNI_PLACILA.RACUN_ID=' + IntToStr(tblRacuniRACUN_ID.AsInteger) +
                  '  AND RACUNI_PLACILA.RACUN_ZAP='+IntToStr(tblRacuniRACUN_ZAP.AsInteger) +
                  ' ORDER BY RACUNI_PLACILA.DATUM_UPDATE', 'dbRecepc');

      Iti := 1;
      Operac := 0;

      while not dmSQL.SQL.Eof do begin
        Naziv := 'DELFIN HOTEL ZDUS d.o.o. IZOLA';  //dmSQL.SQL.FieldByName('NAZIV').AsString;

        if PrenosEuro_prm AND (VodilnaValuta_prm=SifraTolar) AND (Trunc(dmSQL.SQL.FieldByName('DATUM_UPDATE').AsDateTime) >= EuroDatum_prm) then
          Znes := dmSQL.SQL.FieldByName('ZNESEK').AsFloat/239.64
        else
          Znes := dmSQL.SQL.FieldByName('ZNESEK').AsFloat;

        Znesek := FormatFloat('##,###,##0.00', Znes);
        znesek_z_besedo := ZnesekZBesedo(Znes);
        Datum := dmSQL.SQL.FieldByName('DATUM_UPDATE').AsString;

        if Operac <> mrAll then
          Operac := MessageDlg(PrevedenTekst('        POTRDI IZPIS ÈEKA  -  ')+IntToStr(Iti)+' / '+IntToStr(Koliko),mtWarning,[mbYes,mbAll,mbNo,mbAbort],0);
        if Operac = mrAbort then Exit;

        if Operac in [mrYes,mrAll] then
          TiskajCek;

        Inc(Iti);
        dmSQL.SQL.Next;

      end;
    end;
  end;

  procedure ObdelajIzpisPogodbe;
  var
    D,M,Year : word;
    Pogodba_id : Integer;

    procedure IzpisiPogodboWord;
    var
      Template,DokumentKoren,Dokument : string;

      function DolocitevVzorca : boolean;
      begin
        Result := false;

        Template      := FPotZaWord+'VZORCI\'+'POG Pogodba_obroki s ceki.'+TipDokumenta_prm;
        DokumentKoren := FPotZaWord+'DOKUMENT\'+'POGODBA';

        Result := true;
      end;

      function Odstrani0A(const Niz:string):string;
      var
        I : Integer;
      begin
        Result := Niz;
        repeat
          I := Pos(#$0A,Result);
          if I>0 then
            System.Delete(Result,I,1);
        until I=0;
      end;

      procedure DolociPoljaInPosljiWord;
      type
        CekType = record
                    stev : string;
                    dat  : string;
                    znes : string;
                  end;
      var
        Ceki : array[1..12] of CekType;
        I : integer;
        Gost : string;
      begin
        with dmOdjava do begin
          dmSQL.Query('SELECT RACUNI_PLACILA.STEVILKA, RACUNI_PLACILA.DATUM_UPDATE, RACUNI_PLACILA.ZNESEK '+
                      ' FROM RACUNI_PLACILA '+
                      'WHERE RACUNI_PLACILA.TIP_PLACILO_ID = '+IntToStr(PlaciloCek_prm)+
                      '  AND RACUNI_PLACILA.RACUN_ID=' + IntToStr(tblRacuniRACUN_ID.AsInteger) +
                      '  AND RACUNI_PLACILA.RACUN_ZAP='+IntToStr(tblRacuniRACUN_ZAP.AsInteger) +
                      ' ORDER BY RACUNI_PLACILA.DATUM_UPDATE', 'dbRecepc');

          I := 1;
          {FillChar(Ceki, SizeOf(Ceki), ' ');}

          while not dmSQL.SQL.Eof do begin
            Ceki[I].stev := IntToStr(dmSQL.SQL.FieldByName('STEVILKA').AsInteger);
            Ceki[I].dat  := dmSQL.SQL.FieldByName('DATUM_UPDATE').AsString;

            if PrenosEuro_prm AND (VodilnaValuta_prm=SifraTolar) AND (Trunc(dmSQL.SQL.FieldByName('DATUM_UPDATE').AsDateTime) >= EuroDatum_prm) then
              Ceki[I].znes := FormatFloat('##,###,##0.00', dmSQL.SQL.FieldByName('ZNESEK').AsFloat/239.64)+ ' EUR'
            else
              Ceki[I].znes := FormatFloat('##,###,##0.00', dmSQL.SQL.FieldByName('ZNESEK').AsFloat)+ ' ' + SIT_str;

            Inc(I);
            dmSQL.SQL.Next;
          end;

          Gost := tblRacuniImeGosta.AsString;

          dmSQL.Query('select NAZIV, NAS_ULICA, NAS_POSTA, NAS_KRAJ '+
                      'from GOST where GOST_ID='+FloatToStr(tblRacuniGOST_ID.Value), 'dbRecepc');
          if (not dmSQL.Prazno) then
            Gost := Gost + ', ' +
                    dmSQL.SQL.FieldByName('NAS_ULICA').AsString + ', ' +
                    dmSQL.SQL.FieldByName('NAS_POSTA').AsString + ' ' +
                    dmSQL.SQL.FieldByName('NAS_KRAJ').AsString;



          {RecpWord.PrintajDokument(Template,Dokument,}
          RecpWord.PokliciDokument(Template,Dokument,false,
               VarArrayOf([Gost,
                           IntToStr(Pogodba_id)+'/'+IntToStr(Year),
                           FormatDateTime('dd.mm.yyyy',tblRacuniDATUM_OD.AsDateTime),
                           FormatDateTime('dd.mm.yyyy',tblRacuniDATUM_DO.AsDateTime),
                           IntToStr(tblRacuniPROSTOR_ID.AsInteger),
                           tblRacuniDOKUMENT_ID.AsString,
                           FormatDateTime('dd.mm.yyyy',tblRacuniDATUM_RACUNA.AsDateTime),
                           FormatFloat('##,###,##0.00',tblRacuniZNESEK_RACUNA.AsFloat),
                           Ceki[1].stev,Ceki[1].dat,Ceki[1].znes,
                           Ceki[2].stev,Ceki[2].dat,Ceki[2].znes,
                           Ceki[3].stev,Ceki[3].dat,Ceki[3].znes,
                           Ceki[4].stev,Ceki[4].dat,Ceki[4].znes,
                           Ceki[5].stev,Ceki[5].dat,Ceki[5].znes,
                           Ceki[6].stev,Ceki[6].dat,Ceki[6].znes,
                           FormatDateTime('dd.mm.yyyy',tblRacuniDATUM_RACUNA.AsDateTime),
                           NazivOsebja(tblRacuniOSEBA_ID.AsInteger),
                           tblRacuniImeGosta.AsString,
                           Ceki[7].stev,Ceki[7].dat,Ceki[7].znes,
                           Ceki[8].stev,Ceki[8].dat,Ceki[8].znes,
                           Ceki[9].stev,Ceki[9].dat,Ceki[9].znes,
                           Ceki[10].stev,Ceki[10].dat,Ceki[10].znes,
                           Ceki[11].stev,Ceki[11].dat,Ceki[11].znes,
                           Ceki[12].stev,Ceki[12].dat,Ceki[12].znes
                           ]){, 3});
        end;
      end;

    begin
      if not DolocitevVzorca then
        Exit;

      Dokument := DokumentKoren + IntToStr(Pogodba_id);  {dmOdjava.tblRacuniDOKUMENT_ID.AsString;}

      DolociPoljaInPosljiWord;
    end;


  begin
    with frmOdjava,dmOdjava do begin

      Pogodba_id := 1;
      DecodeDate(Date, Year,M,D);

      if not ReadOnly then begin

        try
          dmSQL.Query(KonvertSQL.Prevedi_SQL(
                       'select nvl(max(RACUN_POGODBA.POGODBA_ID),0) P_ID '+
                       ' from RACUN_POGODBA, RACUNI '+
                       'where RACUNI.RACUN_ID = RACUN_POGODBA.RACUN_ID '+
                        {' and RACUNI.STATUS <> 3 '+}
                        ' and RACUNI.DATUM_RACUNA >='+FormatSQLDate(EncodeDate(Year,1,1))), 'dbRecepc');
          if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('P_ID').AsInteger > 0) then
            Pogodba_id := dmSQL.SQL.FieldByName('P_ID').AsInteger + 1;


          dmSQL.Exec('insert into RACUN_POGODBA '+
                     '(RACUN_ID,POGODBA_ID) '+
                     'values ('+IntToStr(tblRacuniRACUN_ID.AsInteger)+','+
                                IntToStr(Pogodba_id)+')', 'dbRecepc');

        except
        end;
      end
      else begin
        dmSQL.Query('select RACUN_POGODBA.POGODBA_ID P_ID '+
                     ' from RACUN_POGODBA '+
                     'where RACUN_POGODBA.RACUN_ID = '+IntToStr(tblRacuniRACUN_ID.AsInteger), 'dbRecepc');
        if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('P_ID').AsInteger > 0) then
          Pogodba_id := dmSQL.SQL.FieldByName('P_ID').AsInteger
        else
          Pogodba_id := 0;
      end;


      if Pogodba_id <> 0 then
        IzpisiPogodboWord;
    end;
  end;

begin
  with frmOdjava,dmOdjava do begin
    try
      dmSQL.Query('select COUNT(1) as CNT from RACUNI_PLACILA '+
                  'where RACUN_ID='+IntToStr(tblRacuniRACUN_ID.AsInteger)+
                   ' and RACUN_ZAP='+IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                   ' and TIP_PLACILO_ID='+IntToStr(PlaciloCek_prm), 'dbRecepc');
      if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('CNT').AsInteger > 0) then begin
        Koliko := dmSQL.SQL.FieldByName('CNT').AsInteger;

        if MessageDlg(PrevedenTekst('Izpis pogodbe o plaèilu na obroke?'),mtConfirmation,[mbYes,mbNo],0)=mrYes then
        //if SporociloPotrdi('Izpis pogodbe o plaèilu na obroke?') then
          ObdelajIzpisPogodbe;

        ObdelajIzpisCekov;
      end;

    except
    end;
  end;
end;

procedure IzpisBonov;
var
  OK : boolean;
begin
  with frmOdjava,dmOdjava do begin

    if DarilniBonBrezDLL_prm then {!!! ????}
      Exit;


    try
      if DBonVarnostnaKoda_prm AND (DBonVarnostnaKodaModel_prm=0) then
        dmSQL.Query('select RACUN_STORITVE.BON_ID, BONI.STATUS from RACUN_STORITVE, BONI '+
                    'where BONI.STATUS = ''C'''+
                     ' and RACUN_STORITVE.BON_ID = BONI.BON_ID '+
                     ' and RACUN_STORITVE.VRSTA_STORITVE='+IntToStr(dodatne)+
                     ' and RACUN_STORITVE.STORITEV_ID in ('+IntToStr(StorId_BonDZ_prm)+','+IntToStr(StorId_BonDNZ_prm)+','+IntToStr(StorId_BonWEB_prm)+')'+
                     ' and RACUN_STORITVE.RACUN_ID='+IntToStr(tblRacuniRACUN_ID.AsInteger)+
                     ' and RACUN_STORITVE.RACUN_ZAP='+IntToStr(tblRacuniRACUN_ZAP.AsInteger), 'dbRecepc')
      else
        dmSQL.Query('select RACUN_STORITVE.BON_ID, BONI.STATUS from RACUN_STORITVE, BONI '+
                    'where BONI.STATUS <> ''S'''+
                     ' and RACUN_STORITVE.BON_ID = BONI.BON_ID '+
                     ' and RACUN_STORITVE.VRSTA_STORITVE='+IntToStr(dodatne)+
                     ' and RACUN_STORITVE.STORITEV_ID in ('+IntToStr(StorId_BonDZ_prm)+','+IntToStr(StorId_BonDNZ_prm)+','+IntToStr(StorId_BonWEB_prm)+')'+
                     ' and RACUN_STORITVE.RACUN_ID='+IntToStr(tblRacuniRACUN_ID.AsInteger)+
                     ' and RACUN_STORITVE.RACUN_ZAP='+IntToStr(tblRacuniRACUN_ZAP.AsInteger), 'dbRecepc');

      if (not dmSQL.Prazno) then begin
        OK := true;
        Application.ProcessMessages;
        if ReadOnly then
          if DBonVarnostnaKoda_prm AND (DBonVarnostnaKodaModel_prm=0) then begin
            SplosnaNapaka('Na raèunu je zabeležena prodaja darilnega bona. Ponovni izpis bona ni dovoljen! ');
            OK := false;
          end
          else begin
            if DBonPonovniIzpis_prm then
              OK := MessageDlg(PrevedenTekst('Potrdi ponovni izpis darilnih bonov?'),mtConfirmation,[mbYes,mbNo],0)=mrYes
            else
              OK := false;
          end;
            //OK := SporociloPotrdi('Potrdi izpis darilnih bonov?');
        {else
          SplosnoSporocilo('Potrdi izpis darilnih bonov!');}

        if OK then begin
          if not BonDLL_aktiv then
            BonDLL_aktiv := InitBonDLL;

          SplosnoSporocilo('Vstavi papir z bonom!   ');

          while not dmSQL.SQL.Eof do begin

            if (dmSQL.SQL.FieldByName('BON_ID').AsString <> '') then begin

//              SplosnoSporocilo('Vstavi papir z bonom!   ');
              try
//                Fpregledbona(StrToInt(dmSQL.SQL.FieldByName('BON_ID').AsString));
                Ftiskanjebona(StrToInt(dmSQL.SQL.FieldByName('BON_ID').AsString));
              except
              end;
            end;
            dmSQL.SQL.Next;
          end;
        end;
      end;
    except
    end;
  end;
end;

procedure IzpisiWLAN_HotSpot_Potrdilo;
var
  dmSQL1:TdmSql;
  Wlan_id : integer;
begin
  dmSQL1:=TdmSql.Create(nil);

  with frmOdjava,dmOdjava do begin
    dmSQL1.Query('SELECT RACUN_ID, RACUN_ZAP, POZICIJA, WLAN_ID '+
                  ' from RACUN_STORITVE '+
                 ' where nvl(RACUN_STORITVE.WLAN_ID,0) <> 0 '+
                   ' and RACUN_STORITVE.VRSTA_STORITVE = 5 '+
                   ' and RACUN_STORITVE.RACUN_ID = '+IntToStr(tblRacuniRACUN_ID.AsInteger)+
                   ' and RACUN_STORITVE.RACUN_ZAP = '+IntToStr(tblRacuniRACUN_ZAP.AsInteger), 'dbRecepc');

    if (not dmSQL1.Prazno) then begin

      while not dmSQL1.SQL.Eof do begin

        Wlan_id := dmSQL1.SQL.FieldByName('WLAN_ID').AsInteger;
        dmWIFI.Izpisi_WIFI_HotSpot(Wlan_id, tblRacuniImeGosta.AsString);

        dmSQL1.SQL.Next;
      end;

    end;
  end;

  dmSQL1.Free;
//  dmSQL1:=Nil;
end;

procedure IzpisiWLAN_Potrdilo;
var
  dmSQL1:TdmSql;
  Wlan_id : integer;
begin
  dmSQL1:=TdmSql.Create(nil);
// Igor 30.05.2017 >>
  with frmOdjava,dmOdjava do begin
    dmSQL1.Query('SELECT RACUN_STORITVE.RACUN_ID, RACUN_STORITVE.RACUN_ZAP, RACUN_STORITVE.POZICIJA, '+
                        'RACUN_STORITVE.VRSTA_STORITVE, RACUN_STORITVE.STORITEV_ID, STORITEV.NAZIV, '+
                        'RACUN_STORITVE.KOLICINA, RACUN_STORITVE.CENA_SIT, '+
                        'RACUN_STORITVE.KOLICINA * RACUN_STORITVE.CENA_SIT as ZNESEK, VALUTA.OZNAKA, '+
                        'PREMESTITEV.PRIJAVA_ID, PREMESTITEV.PREMESTITEV_ID '+
                  ' from RACUN_STORITVE, RACUNI, STORITEV, VALUTA, PREMESTITEV '+
                 ' where RACUN_STORITVE.VALUTA_ID = VALUTA.VALUTA_ID '+
                   ' and RACUN_STORITVE.CENA_SIT = PREMESTITEV.CENA_SIT '+
                   ' and RACUN_STORITVE.KOLICINA = PREMESTITEV.KOLICINA '+
                   ' and RACUN_STORITVE.VRSTA_STORITVE = PREMESTITEV.VRSTA_STORITVE '+
                   ' and RACUN_STORITVE.STORITEV_ID = PREMESTITEV.STORITEV_ID '+
		               ' and RACUNI.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID '+
                   ' and RACUN_STORITVE.RACUN_ID = PREMESTITEV.RACUN_ID_PLACILO '+
                   ' and RACUN_STORITVE.RACUN_ZAP = PREMESTITEV.RACUN_ZAP_PLACILO '+
                   ' and RACUN_STORITVE.RACUN_ID = RACUNI.RACUN_ID '+
                   ' and RACUN_STORITVE.RACUN_ZAP = RACUNI.RACUN_ZAP '+
                   ' and STORITEV.CAS_NORM > 1 '+
                   ' and coalesce(PREMESTITEV.WLAN_ID, 0) = 0 '+
                   ' and RACUN_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE '+
                   ' and RACUN_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID '+
                   ' and coalesce(RACUN_STORITVE.IZPIS_DANE,0) = 0 '+
                   ' and RACUN_STORITVE.VRSTA_STORITVE = 5 '+
                   ' and RACUN_STORITVE.RACUN_ID = '+IntToStr(tblRacuniRACUN_ID.AsInteger)+
                   ' and RACUN_STORITVE.RACUN_ZAP = '+IntToStr(tblRacuniRACUN_ZAP.AsInteger), 'dbRecepc');

    if (not dmSQL1.Prazno) AND
       SporociloPotrdi(PrevedenTekst('Izpis potrdila za "')+dmSQL1.SQL.FieldByName('NAZIV').AsString+PrevedenTekst('" na tiskalnik')) then begin

      try
        if QR_Potrdilo = nil then begin
          QR_Potrdilo:=TQR_Potrdilo.create(nil);
          Prevedi_formo(12, QR_Potrdilo);
        end;

        while not dmSQL1.SQL.Eof do begin

          Wlan_id := 0;
          TiskajKarticoPotrdilo(1, dmOdjava.TekociObrat, tblRacuniPRIJAVA_ID.AsInteger,tblRacuniRACUN_ID.AsInteger,
                                   dmSQL1.SQL.FieldByName('STORITEV_ID').AsInteger,
                                   tblRacuniImeGosta.AsString,
                                   tblRacuniPROSTOR_ID.AsString,
                                   dmSQL1.SQL.FieldByName('NAZIV').AsString,
                                   dmSQL1.SQL.FieldByName('KOLICINA').AsString,
                                   dmSQL1.SQL.FieldByName('CENA_SIT').AsString,
                                   dmSQL1.SQL.FieldByName('ZNESEK').AsString,
                                   dmSQL1.SQL.FieldByName('OZNAKA').AsString,
                                   '',
                                   '',
                                   tblRacuniDATUM_DO.AsDateTime,
                                   Wlan_id);
// Igor 30.05.2017 <<

          if Wlan_id<>0 then begin
            dmSQL.Exec('update RACUN_STORITVE set WLAN_ID='+IntToStr(Wlan_id)+
                       ' where RACUN_ID='+IntToStr(tblRacuniRACUN_ID.AsInteger)+
                         ' and RACUN_ZAP='+IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                         ' and POZICIJA='+IntToStr(dmSQL1.SQL.FieldByName('POZICIJA').AsInteger), 'dbRecepc');

            dmSQL.Exec('update PREMESTITEV set WLAN_ID='+IntToStr(Wlan_id)+
                       ' where PRIJAVA_ID='+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                         ' and PREMESTITEV_ID='+IntToStr(dmSQL1.SQL.FieldByName('PREMESTITEV_ID').AsInteger), 'dbRecepc');
          end;

          dmSQL1.SQL.Next;
        end;
      finally
        QR_Potrdilo.Free;
        QR_Potrdilo:=Nil;
      end;
    end;
  end;

  dmSQL1.Free;
//  dmSQL1:=Nil;
end;

procedure IzpisBallyPrilogo;
begin
  if dmOdjava.JeBallyPlacilo(dmOdjava.tblRacuniRACUN_ID.AsInteger,dmOdjava.tblRacuniRACUN_ZAP.AsInteger) then
    try
      if frmQR_BallyPriloga = nil then begin
        frmQR_BallyPriloga:=TfrmQR_BallyPriloga.create(nil);
        Prevedi_formo(12, frmQR_BallyPriloga);
      end;

      frmQR_BallyPriloga.TiskajBallyPrilogo(dmOdjava.tblRacuniRACUN_ID.AsInteger,dmOdjava.tblRacuniRACUN_ZAP.AsInteger);

    finally
      frmQR_BallyPriloga.Free;
      frmQR_BallyPriloga:=Nil;
    end;
end;

procedure IzpisMetraKartice;
var
  StorId : Integer;
  NazivStor : string;
  Access,Koliko,Iti : Integer;
  Operac : word;
  A_UraDo : TDateTime;
begin
  with frmOdjava,dmOdjava do begin
    try
      if MetraAccess_IzListe_prm then
        dmSQL.Query(KonvertSQL.Prevedi_SQL(
                    'select STORITEV.STORITEV_ID, STORITEV.NAZIV ,STORITEV.M_ACCESS, STORITEV.M_ACCESS_VELJA_DO, RACUN_STORITVE.KOLICINA '+
                     ' from RACUN_STORITVE,STORITEV '+
                    ' where nvl(STORITEV.M_ACCESS_OK,0) = 1 '+
//                      ' and nvl(STORITEV.M_ACCESS,0) <> 0 '+
                      ' and RACUN_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE '+
                      ' and RACUN_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID '+
                      ' and RACUN_STORITVE.VRSTA_STORITVE >= 5 '+
                      ' and RACUN_STORITVE.RACUN_ID='+IntToStr(tblRacuniRACUN_ID.AsInteger)+
                      ' and RACUN_STORITVE.RACUN_ZAP='+IntToStr(tblRacuniRACUN_ZAP.AsInteger)), 'dbRecepc')
      else
        dmSQL.Query(KonvertSQL.Prevedi_SQL(
                    'select STORITEV.STORITEV_ID, STORITEV.NAZIV ,STORITEV.M_ACCESS, STORITEV.M_ACCESS_VELJA_DO, RACUN_STORITVE.KOLICINA '+
                     ' from RACUN_STORITVE,STORITEV '+
                    ' where nvl(STORITEV.M_ACCESS_OK,0) = 1 '+
                      ' and nvl(STORITEV.M_ACCESS,0) <> 0 '+
                      ' and RACUN_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE '+
                      ' and RACUN_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID '+
                      ' and RACUN_STORITVE.VRSTA_STORITVE >= 5 '+
                      ' and RACUN_STORITVE.RACUN_ID='+IntToStr(tblRacuniRACUN_ID.AsInteger)+
                      ' and RACUN_STORITVE.RACUN_ZAP='+IntToStr(tblRacuniRACUN_ZAP.AsInteger)), 'dbRecepc');
      if (not dmSQL.Prazno) then begin

        while not dmSQL.SQL.Eof do begin

          StorId := dmSQL.SQL.FieldByName('STORITEV_ID').AsInteger;
          NazivStor := dmSQL.SQL.FieldByName('NAZIV').AsString;
          Access := dmSQL.SQL.FieldByName('M_ACCESS').AsInteger;
          Koliko := dmSQL.SQL.FieldByName('KOLICINA').AsInteger;
          if dmSQL.SQL.FieldByName('M_ACCESS_VELJA_DO').Value = Null then
            A_UraDo := 0
          else
            A_UraDo := dmSQL.SQL.FieldByName('M_ACCESS_VELJA_DO').AsInteger;

          for Iti:=1 to Koliko do
            if SporociloPotrdi_1(PrevedenTekst('Potrditev programiranja kartice "')+NazivStor+
                                 '"  ( '+IntToStr(Iti) + '/' + IntToStr(Koliko)+' ) ') then
              ProgramirajDnevnoKartoMetra(dmOdjava.TekociObrat,0, Access,
                                          Date,Date,
                                          false,true, A_UraDo);
          dmSQL.SQL.Next;
        end;
      end;

    except
    end;
  end;
end;

procedure StornirajMetraKartice;
var
  I, N, P, StKart : integer;
  Operac : word;
  Tekst : string;
begin
  with frmOdjava do
    if StGostovOdhod > 0 then begin
      Operac := 0;
      N := 0;

      case StGostovOdhod of
        1 :  Tekst := PrevedenTekst('V predèasnem odhodu je ') +IntToStr(1)+PrevedenTekst(' gost.');
        2 :  Tekst := PrevedenTekst('V predèasnem odhodu sta ')+IntToStr(2)+PrevedenTekst(' gosta.');
        3 :  Tekst := PrevedenTekst('V predèasnem odhodu so ') +IntToStr(3)+PrevedenTekst(' gosti.');
        4 :  Tekst := PrevedenTekst('V predèasnem odhodu so ') +IntToStr(4)+PrevedenTekst(' gosti.');
        else Tekst := PrevedenTekst('V predèasnem odhodu je ') +IntToStr(StGostovOdhod)+PrevedenTekst(' gostov.');
      end;

      for I := 1 to StGostovOdhod do begin

        if Operac <> mrAll then
          Operac := MessageDlg(Tekst + PrevedenTekst(' POTRDI STORNIRANJE KARTICE  -  ')+
                               IntToStr(I)+' / '+IntToStr(StGostovOdhod),mtWarning,[mbYes,mbAll,mbNo,mbAbort],0);
        if Operac = mrAbort then Break;

        if Operac in [mrYes,mrAll] then begin
          Inc(N);
          StornoMETRA_kartice;
        end;

      end;

      if N < StGostovOdhod then
        try
          for I := 0 to ListaGostovOdhod.Count-1 do begin
            P := StrToInt(ListaGostovOdhod.Strings[I]);

            dmSQL.Query('select KART_AI, ST_KARTICE from KARTPRIJ where PRIJAVA_ID = '+IntToStr(P), 'dbRecepc');
            if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('ST_KARTICE').AsString<>'') then begin
              StKart := dmSQL.SQL.FieldByName('ST_KARTICE').AsInteger;

              if dmSQL.SQL.FieldByName('KART_AI').AsInteger <> StKart then
                CrnaListaMETRA_kartice(StKart,dmOdjava.TekociObrat);

            end;
          end;
        except
        end;
    end;
end;

function IzpisRetaRacun_OK : boolean;
var
  OK : boolean;
begin
  with frmOdjava,dmOdjava do begin
    if PrazenRacun then begin
      dmSQL.Exec('update RACUNI set STATUS=2 '+
                 ' where DOKUMENT_ID='+#39+IntToStr(tblRacuniDOKUMENT_ID.AsInteger)+#39+
                   ' and OBRAT_ID='+IntToStr(dmOdjava.TekociObrat), 'dbRecepc');
      Result := true;
    end
    else begin
      OK := false;
      repeat
        try
          OK := dmReta.Natisni_Racun(tblRacuniDOKUMENT_ID.AsInteger,dmOdjava.TekociObrat,false);
          if OK then begin
            dmSQL.Exec('update RACUNI set STATUS=2 '+
                       ' where DOKUMENT_ID='+#39+IntToStr(tblRacuniDOKUMENT_ID.AsInteger)+#39+
                         ' and OBRAT_ID='+IntToStr(dmOdjava.TekociObrat), 'dbRecepc');
            dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                   'IZPIS RETA RAÈUNA       - R:'+
                   IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                   IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                   ' - DOKUMENT:'+IntToStr(tblRacuniDOKUMENT_ID.AsInteger));
            Result := true;
            if MessageDlg(PrevedenTekst('AKO SI UZEO RAÈUN IZ FISKALNOK ŠTAMPAÈA -> POTVRDI (nastavi)'),mtConfirmation,[mbYes,mbNo],0)=mrYes then
              dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                     'POTRDITEV RETA RAÈUNA       - R:'+
                     IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                     IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                     ' - DOKUMENT:'+IntToStr(tblRacuniDOKUMENT_ID.AsInteger));
          end
          else begin
            dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                   'NEUSPEŠEN IZPIS RETA RAÈUNA       - R:'+
                   IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                   IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                   ' - DOKUMENT:'+IntToStr(tblRacuniDOKUMENT_ID.AsInteger));
            Result := false;
            if ErrorHalt_prm then
              OK := true;
          end;
        except
        end;
        if not OK then begin
//            OK := MessageDlg(PrevedenTekst('Reta štampaè nije završio štampanja! Pripremi štampaè i ponovi radnju!'),mtWarning,[mbYes,mbNo],0)=mrNo;
          MessageDlg(PrevedenTekst('RETA ŠTAMPAÈ NIJE ZAVRŠIO ŠTAMPANJA! PRIPREMI ŠTAMPAÈ!'),mtWarning,[mbOk],0);
          OK := MessageDlg(PrevedenTekst('Ponovi radnju?'),mtConfirmation,[mbYes,mbNo],0)=mrNo;
        end;
      until OK;
    end;
  end;
end;

function IzpisFiskalDLL_Racun_OK : boolean;
var
  OK : boolean;
  JIR_s, ZKI_s : string;
  Opis, Tekst1,Tekst2 : string;
  Rid,Rzap : Integer;
begin
  with frmOdjava,dmOdjava do begin
    if PrazenRacun then begin
      tblRacuni.Edit;
      tblRacuniFISKALIZACIJA.AsInteger := 0;
      tblRacuni.Post;

      {dmSQL.Exec('update RACUNI set FISKALIZACIJA = 0 '+
                 ' where DOKUMENT_ID='+#39+IntToStr(tblRacuniDOKUMENT_ID.AsInteger)+#39+
                   ' and RACUN_ID='+IntToStr(tblRacuniRACUN_ID.AsInteger)+
                   ' and OBRAT_ID='+IntToStr(dmOdjava.TekociObrat), 'dbRecepc');}
      Result := true;
    end
    else begin
      OK := false;
      repeat
        try
          OK := Get_JIR(IntToStr(tblRacuniF_POS_ID.AsInteger),
                        IntToStr(tblRacuniF_POSLOVNI_PROSTOR_ID.AsInteger),
                        IntToStr(tblRacuniRACUN_ID.AsInteger),
                        IntToStr(tblRacuniRACUN_ZAP.AsInteger),
                        IntToStr(tblRacuniF_STEVILKA_RACUNA.AsInteger),
                        FormatDateTime('dd.mm.yyyy',tblRacuniDATUM_RACUNA.AsDateTime),
                        FormatDateTime('hh:nn:ss',tblRacuniDATUM_RACUNA.AsDateTime),
                        FormatFloat('##,###,##0.00',tblRacuniZNESEK_RACUNA.AsFloat),
                        JIR_s, ZKI_s);
          if OK then begin
            tblRacuni.Edit;
            if JIR_s<>'' then
              tblRacuni.FieldByName('F_OZNAKA_DU').AsString := JIR_s;
            if ZKI_s<>'' then
              tblRacuni.FieldByName('F_PODPIS').AsString := ZKI_s;
            tblRacuni.Post;

            dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                   'FISKALIZACIJA RAÈUNA       - R:'+
                   IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                   IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                   ' - DOKUMENT:'+IntToStr(tblRacuniDOKUMENT_ID.AsInteger));
            Result := true;

            if mBillsAktiven_prm then
              PreveriInPosljiNaFurs(tblRacuniRACUN_ID.AsInteger,tblRacuniRACUN_ZAP.AsInteger);

          end
          else begin
            dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                   'NEUSPEŠNA FISKALIZACIJA RAÈUNA       - R:'+
                   IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                   IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                   ' - DOKUMENT:'+IntToStr(tblRacuniDOKUMENT_ID.AsInteger));
            Result := false;
            if ErrorHalt_prm then
              OK := true;
          end;
        except
          on e:exception do begin
            if ZKI_s = '' then
              Opis := 'ZOI=x, '
            else
              Opis := 'ZOI=ok, ';

            if JIR_s = '' then
              Opis := Opis+'EOR=x, '
            else
              Opis := Opis+'EOR=ok ';

            if (ZKI_s <> '') AND (JIR_s <> '') then begin
              Rid := tblRacuniRACUN_ID.AsInteger;
              Rzap := tblRacuniRACUN_ZAP.AsInteger;
              OdpriRacun(StRacuna_1,StRacuna_2,Rzap);
              //OdpriRacun(Rid,0,Rzap);
              if tblRacuni.Locate('RACUN_ID;RACUN_ZAP',
                          VarArrayOf([Rid,Rzap]),[]) then begin
                tblRacuni.Edit;
                if JIR_s<>'' then
                  tblRacuni.FieldByName('F_OZNAKA_DU').AsString := JIR_s;
                if ZKI_s<>'' then
                  tblRacuni.FieldByName('F_PODPIS').AsString := ZKI_s;
                try
                  tblRacuni.Post;

                  dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                         'FISKALIZACIJA RAÈUNA       - R:'+
                         IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                         IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                         ' - DOKUMENT:'+IntToStr(tblRacuniDOKUMENT_ID.AsInteger));
                  Result := true;
                except
                  on e:exception do begin
                    Opis := Opis + e.message;

                    dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,dmOdjava.TekocaOseba,Now,
                                 'FISKALIZACIJA NAPAKA   - R:'+
                                 IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                                 IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                                 ' - DOKUMENT:'+IntToStr(tblRacuniDOKUMENT_ID.AsInteger) + ' '+ Opis);
                  end;

                end;

              end;
            end
            else begin

              Opis := Opis + e.message;

              dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,dmOdjava.TekocaOseba,Now,
                           'FISKALIZACIJA NAPAKA   - R:'+
                           IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                           IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                           ' - DOKUMENT:'+IntToStr(tblRacuniDOKUMENT_ID.AsInteger) + ' '+ Opis);
            end;
          end;
        end;

        if not OK then begin
          if FiskalSI_prm then begin
            Tekst1 := 'FISKALIZACIJA RAÈUNA NI USPELA!';
            Tekst2 := 'Ponovi postopek?';
          end
          else begin
            Tekst1 := 'FISKALIZACIJA RAÈUNA NIJE USPJELA!';
            Tekst2 := 'Ponovi radnju?'
          end;
//            OK := MessageDlg(PrevedenTekst('Reta štampaè nije završio štampanja! Pripremi štampaè i ponovi radnju!'),mtWarning,[mbYes,mbNo],0)=mrNo;
          MessageDlg(PrevedenTekst(Tekst1),mtWarning,[mbOk],0);
          OK := MessageDlg(PrevedenTekst(Tekst2),mtConfirmation,[mbYes,mbNo],0)=mrNo;
        end;

      until OK;
    end;

    {tblRacuni.Cancel;
    tblRacuni.Refresh;
    tblRacuni.Locate('RACUN_ID;RACUN_ZAP',VarArrayOf([tblRacuniRACUN_ID.AsInteger,tblRacuniRACUN_ZAP.AsInteger]),[]);}

  end;
end;

procedure KreirajInObdelajIzpisRacuna(StR_1,StR_2, ID : LongInt);
var
  ok : boolean;
begin
  if (Racun_preko_webservisa_prm) and (dmOdjava.InfoRacun = False) and (PrazenRacun = False)  then
  begin
    if not Assigned(frmRacunWS) then Application.CreateForm(TfrmRacunWS, frmRacunWS);
    frmRacunWS.RacunID := dmOdjava.tblRacuniRACUN_ID.AsInteger;
    frmRacunWS.RacunZap := dmOdjava.tblRacuniRACUN_ZAP.AsInteger;
    frmRacunWS.WindowState := wsMaximized;
    frmRacunWS.ShowModal;
  end else
  begin
    //  ObdelajIzpisRacuna(StR_1,StR_2);
    try
      if QRListForm = nil then begin
        QRListForm:=TQRListForm.create(frmOdjava);
        KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRListForm');
        Prevedi_formo(18, QRListForm);
      end;

      if JezikovnaSkupina_prm and (JS_Slo_prm<>0) and (dmOdjava.tblRacuniTIP_PLACILO_ID.AsInteger=0) then begin

        if ID = 0 then
          ObdelajIzpisRacuna(StR_1,StR_2, dmOdjava.tblRacuniJEZIK_SK.AsInteger)
        else if ID = 3 then
          ObdelajIzpisRacuna(StR_1,StR_2, JS_Slo_prm)

        else begin

          ok := false;
          if (JS_Slo_prm <> dmOdjava.tblRacuniJEZIK_SK.AsInteger) and (ID = 1) then begin
            ok := (MessageDlg(PrevedenTekst('Ali želite natisniti raèun še v tujem jeziku?'),mtConfirmation,[mbYes,mbNo],0) = mrYes);
          end;

          ObdelajIzpisRacuna(StR_1,StR_2, JS_Slo_prm);

    //      if (JS_Slo_prm <> dmOdjava.tblRacuniJEZIK_SK.AsInteger) and (ID = 1) then begin
    //
    //        ok := false;
    //        ok := (MessageDlg(PrevedenTekst('Potrdi izpis raèuna v tuji jezikovni skupini?'),mtConfirmation,[mbYes,mbNo],0) = mrYes);

            if ok then
              ObdelajIzpisRacuna(StR_1,StR_2, dmOdjava.tblRacuniJEZIK_SK.AsInteger);

        end;

      end
      else
        ObdelajIzpisRacuna(StR_1,StR_2, dmOdjava.tblRacuniJEZIK_SK.AsInteger);

    finally
      QRListForm.Free;
      QRListForm:=Nil;
    end;
  end;
end;


procedure Kronologija_PopustiRacuna;
begin
  with frmOdjava,dmOdjava do begin
//  Popust 1
    dmSQL.Query(KonvertSQL.Prevedi_SQL(
        'select case when RP.POG_REZ_ID is not null then ''Popust z rezervacija - ''' +
                   ' when G.POPUST_ID is not null then ''Popust na gostu - ''' +
                   ' when P_P.POPUST_ID is not null then ''Popust na gostu - ''' +
                   ' else ''Popust na raèunu - '' end || '+
              ' PP.NAZIV || '': '' || '+
              ' LTrim(RTrim(case when R.PROC_POPUST_1<>0 then ''Procent: ''||RTrim(cast(R.PROC_POPUST_1 as varchar(10)))||''% vred: ''||RTrim(cast(R.VR_PROC_POPUST_1 as varchar(10))) else '''' end || ''  '' || '+
                    ' case when coalesce(R.ZNESEK_POPUST_1,0)<>0 then ''Zneskovno: ''||RTrim(cast(R.ZNESEK_POPUST_1 as varchar(10))) else '''' end)) OpisPopusta '+
        'from RACUNI R '+
             'join POPUST PP on PP.POPUST_ID = R.POPUST_ID_1 '+
             'left outer join GOST G on G.GOST_ID = R.GOST_ID '+
                                   'and G.POPUST_ID = PP.POPUST_ID '+
             'left outer join PARTNER_POPUST P_P on P_P.POPUST_ID = PP.POPUST_ID '+
                                               'and P_P.PARTNER_ID = R.GOST_ID '+
                                               'and P_P.PART_GOST = 1 '+
                                               'and (P_P.OBRAT_ID is null OR P_P.OBRAT_ID = R.OBRAT_ID) '+
             'left outer join PRIJAVA P on P.PRIJAVA_ID = R.PRIJAVA_ID '+
             'left outer join REZERV_POPUSTI RP on RP.POG_REZ_ID = P.REZERVACIJA_ID '+
                                              'and RP.POPUST_ID = pp.POPUST_ID '+
        'where R.RACUN_ID = '+IntToStr(tblRacuniRACUN_ID.AsInteger) +
         ' and R.RACUN_ZAP = '+IntToStr(tblRacuniRACUN_ZAP.AsInteger)
                  ), 'dbRecepc');
    if (not dmSQL.Prazno) then
      dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                       'POPUSTI RAÈUNA          - R:'+
                       IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                       IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                       ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                       ' - ' +ImeGosta_1 +
                       '  '  +dmSQL.SQL.FieldByName('OpisPopusta').AsString);

//  Popust 2
    dmSQL.Query(KonvertSQL.Prevedi_SQL(
        'select case when RP.POG_REZ_ID is not null then ''Popust z rezervacija - ''' +
                   ' when G.POPUST_ID is not null then ''Popust na gostu - ''' +
                   ' when P_P.POPUST_ID is not null then ''Popust na gostu - ''' +
                   ' else ''Popust na raèunu - '' end || '+
              ' PP.NAZIV || '': '' || '+
              ' LTrim(RTrim(case when R.PROC_POPUST_2<>0 then ''Procent: ''||RTrim(cast(R.PROC_POPUST_2 as varchar(10)))||''% vred: ''||RTrim(cast(R.VR_PROC_POPUST_2 as varchar(10))) else '''' end || ''  '' || '+
                    ' case when coalesce(R.ZNESEK_POPUST_2,0)<>0 then ''Zneskovno: ''||RTrim(cast(R.ZNESEK_POPUST_2 as varchar(10))) else '''' end)) OpisPopusta '+
        'from RACUNI R '+
             'join POPUST PP on PP.POPUST_ID = R.POPUST_ID_2 '+
             'left outer join GOST G on G.GOST_ID = R.GOST_ID '+
                                   'and G.POPUST_ID = PP.POPUST_ID '+
             'left outer join PARTNER_POPUST P_P on P_P.POPUST_ID = PP.POPUST_ID '+
                                               'and P_P.PARTNER_ID = R.GOST_ID '+
                                               'and P_P.PART_GOST = 1 '+
                                               'and (P_P.OBRAT_ID is null OR P_P.OBRAT_ID = R.OBRAT_ID) '+
             'left outer join PRIJAVA P on P.PRIJAVA_ID = R.PRIJAVA_ID '+
             'left outer join REZERV_POPUSTI RP on RP.POG_REZ_ID = P.REZERVACIJA_ID '+
                                              'and RP.POPUST_ID = pp.POPUST_ID '+
        'where R.RACUN_ID = '+IntToStr(tblRacuniRACUN_ID.AsInteger) +
         ' and R.RACUN_ZAP = '+IntToStr(tblRacuniRACUN_ZAP.AsInteger)
                  ), 'dbRecepc');
    if (not dmSQL.Prazno) then
      dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                       'POPUSTI RAÈUNA          - R:'+
                       IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                       IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                       ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                       ' - ' +ImeGosta_1 +
                       '  '  +dmSQL.SQL.FieldByName('OpisPopusta').AsString);

//  Popust 3
    dmSQL.Query(KonvertSQL.Prevedi_SQL(
        'select case when RP.POG_REZ_ID is not null then ''Popust z rezervacija - ''' +
                   ' when G.POPUST_ID is not null then ''Popust na gostu - ''' +
                   ' when P_P.POPUST_ID is not null then ''Popust na gostu - ''' +
                   ' else ''Popust na raèunu - '' end || '+
              ' PP.NAZIV || '': '' || '+
              ' LTrim(RTrim(case when R.PROC_POPUST_3<>0 then ''Procent: ''||RTrim(cast(R.PROC_POPUST_3 as varchar(10)))||''% vred: ''||RTrim(cast(R.VR_PROC_POPUST_3 as varchar(10))) else '''' end || ''  '' || '+
                    ' case when coalesce(R.ZNESEK_POPUST_3,0)<>0 then ''Zneskovno: ''||RTrim(cast(R.ZNESEK_POPUST_3 as varchar(10))) else '''' end)) OpisPopusta '+
        'from RACUNI R '+
             'join POPUST PP on PP.POPUST_ID = R.POPUST_ID_3 '+
             'left outer join GOST G on G.GOST_ID = R.GOST_ID '+
                                   'and G.POPUST_ID = PP.POPUST_ID '+
             'left outer join PARTNER_POPUST P_P on P_P.POPUST_ID = PP.POPUST_ID '+
                                               'and P_P.PARTNER_ID = R.GOST_ID '+
                                               'and P_P.PART_GOST = 1 '+
                                               'and (P_P.OBRAT_ID is null OR P_P.OBRAT_ID = R.OBRAT_ID) '+
             'left outer join PRIJAVA P on P.PRIJAVA_ID = R.PRIJAVA_ID '+
             'left outer join REZERV_POPUSTI RP on RP.POG_REZ_ID = P.REZERVACIJA_ID '+
                                              'and RP.POPUST_ID = pp.POPUST_ID '+
        'where R.RACUN_ID = '+IntToStr(tblRacuniRACUN_ID.AsInteger) +
         ' and R.RACUN_ZAP = '+IntToStr(tblRacuniRACUN_ZAP.AsInteger)
                  ), 'dbRecepc');
    if (not dmSQL.Prazno) then
      dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                       'POPUSTI RAÈUNA          - R:'+
                       IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                       IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                       ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                       ' - ' +ImeGosta_1 +
                       '  '  +dmSQL.SQL.FieldByName('OpisPopusta').AsString);

//  Popust 4
    dmSQL.Query(KonvertSQL.Prevedi_SQL(
        'select case when RP.POG_REZ_ID is not null then ''Popust z rezervacija - ''' +
                   ' when G.POPUST_ID is not null then ''Popust na gostu - ''' +
                   ' when P_P.POPUST_ID is not null then ''Popust na gostu - ''' +
                   ' else ''Popust na raèunu - '' end || '+
              ' PP.NAZIV || '': '' || '+
              ' LTrim(RTrim(case when R.PROC_POPUST_4<>0 then ''Procent: ''||RTrim(cast(R.PROC_POPUST_4 as varchar(10)))||''% vred: ''||RTrim(cast(R.VR_PROC_POPUST_4 as varchar(10))) else '''' end || ''  '' || '+
                    ' case when coalesce(R.ZNESEK_POPUST_4,0)<>0 then ''Zneskovno: ''||RTrim(cast(R.ZNESEK_POPUST_4 as varchar(10))) else '''' end)) OpisPopusta '+
        'from RACUNI R '+
             'join POPUST PP on PP.POPUST_ID = R.POPUST_ID_4 '+
             'left outer join GOST G on G.GOST_ID = R.GOST_ID '+
                                   'and G.POPUST_ID = PP.POPUST_ID '+
             'left outer join PARTNER_POPUST P_P on P_P.POPUST_ID = PP.POPUST_ID '+
                                               'and P_P.PARTNER_ID = R.GOST_ID '+
                                               'and P_P.PART_GOST = 1 '+
                                               'and (P_P.OBRAT_ID is null OR P_P.OBRAT_ID = R.OBRAT_ID) '+
             'left outer join PRIJAVA P on P.PRIJAVA_ID = R.PRIJAVA_ID '+
             'left outer join REZERV_POPUSTI RP on RP.POG_REZ_ID = P.REZERVACIJA_ID '+
                                              'and RP.POPUST_ID = pp.POPUST_ID '+
        'where R.RACUN_ID = '+IntToStr(tblRacuniRACUN_ID.AsInteger) +
         ' and R.RACUN_ZAP = '+IntToStr(tblRacuniRACUN_ZAP.AsInteger)
                  ), 'dbRecepc');
    if (not dmSQL.Prazno) then
      dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                       'POPUSTI RAÈUNA          - R:'+
                       IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                       IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                       ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                       ' - ' +ImeGosta_1 +
                       '  '  +dmSQL.SQL.FieldByName('OpisPopusta').AsString);

  end;
end;

procedure IzpisiRacun;
var
  Tekst : string;
  GremoNaIzpis,IzpisOK, ErrorHalt : boolean;

 { procedure StevilcenjeIzpisaRacuna(R_ID,R_ZAP : Integer);
  begin
    try
      dmSQL.Exec('update RACUNI set STKOPIJ = coalesce(STKOPIJ,-1)+1 '+
                   ' where RACUN_ID='+IntToStr(R_ID)+
                     ' and RACUN_ZAP='+IntToStr(R_ZAP), 'dbRecepc');
    except
    end;
  end; }

begin
  with frmOdjava,dmOdjava do begin
    PrazenRacun := false;
    ErrorHalt := false;

    if tblRacuniGOST_ID.AsFloat<>0 then
      dmKronologija.gdpr_gost(TekocaOseba, tblRacuniGOST_ID.AsFloat, 1, 'HIS', c_gdrp_racun_izpis+' '+
                              IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+IntToStr(tblRacuniRACUN_ZAP.AsInteger))
    else
      dmKronologija.gdpr_racun(TekocaOseba, tblRacuniRACUN_ID.AsInteger, 1, 'HIS', c_gdrp_racun_izpis);

    if (not ReadOnly) then
      Kronologija_PopustiRacuna;

    dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                     'IZPIS RAÈUNA            - R:'+
                     IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                     IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                     ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                     ' - '  +ImeGosta_1 +
                     ' znesek: '  +FormatFloat('###,###,##0.00',tblRacuniZNESEK_RACUNA.AsFloat));

    if (Recepcija_prm<>'PALACE') OR ReadOnly OR DobavnicaJeFakt_prm OR (StKopijDob_prm<>0) OR
       ((Recepcija_prm='PALACE') AND (tblRacuni['TIP_PLACILO_ID']<>1)) then begin

      GremoNaIzpis := GremoNaIzpis_OK;
      IzpisOK := true;

      if Fiskal_prm {AND Fiskal_OnLine_prm} AND //(not ReadOnly) then begin
         ( (not ReadOnly) OR (StornoPlacila AND (tblRacuni['STATUS'] = 1)) ) then begin
        IzpisOK := IzpisRetaRacun_OK;
        ErrorHalt := ErrorHalt_prm AND (not IzpisOK);
      end;

      if FiskalDLL_prm AND (not ReadOnly) AND (tblRacuniFISKALIZACIJA.AsInteger=1) then begin
//         ( (not ReadOnly) OR (StornoPlacila AND (tblRacuni['STATUS'] = 1)) ) then begin
        IzpisOK := IzpisFiskalDLL_Racun_OK;
        ErrorHalt := ErrorHalt_prm AND (not IzpisOK);

// Igor TB
        if IzpisOK AND TB_prm then
          frmPlacila.DepositTB_InPosljiNaFurs(tblRacuniRACUN_ID.AsInteger,tblRacuniRACUN_ZAP.AsInteger);

      end;


      if GremoNaIzpis then begin

        if IzpisOK then begin

         { if FiskalDLL_prm AND FiskalSI_prm then
            StevilcenjeIzpisaRacuna(tblRacuniRACUN_ID.AsInteger,tblRacuniRACUN_ZAP.AsInteger);  }

          dmOdjava.tblRacuni_stor.DisableControls;
          if Racun_IT_prm then
            ObdelajIzpisRacuna_IT(StRacuna_1,StRacuna_2)
          else if Racun_Ozek_prm AND (tblRacuni['HOTEL_PROST']=2) then begin
            frmOpraviTiskanje.TiskajOzekTiskalnik(tblRacuniRACUN_ID.AsInteger,tblRacuniRACUN_ZAP.AsInteger);
            KreirajInObdelajIzpisRacuna(StRacuna_1,StRacuna_2, 1);
          end
          else
            KreirajInObdelajIzpisRacuna(StRacuna_1,StRacuna_2, 1);
          dmOdjava.tblRacuni_stor.EnableControls;
        end
        else if FiskalDLL_prm AND FiskalSI_prm then begin
          dmOdjava.tblRacuni_stor.DisableControls;
          KreirajInObdelajIzpisRacuna(StRacuna_1,StRacuna_2, 1);  // ne velja kot raèun
          dmOdjava.tblRacuni_stor.EnableControls;
        end;


        if (PlaciloCek_prm<>0) AND (tblRacuniSTATUS.AsInteger<>3) {AND (not ReadOnly)} then
          IzpisCekov;

        if Bally_prm AND BallyIzpisPriloge_prm then
          IzpisBallyPrilogo;

        if DarilniBonDLL_prm AND (tblRacuniSTATUS.AsInteger<>3) {AND (not ReadOnly)} then
          IzpisBonov;

        if WLAN_HotSpot_prm AND (tblRacuniSTATUS.AsInteger<>3) AND (not ReadOnly) then
          IzpisiWLAN_HotSpot_Potrdilo;

        if IzpisWLAN_Potr_prm AND (tblRacuniSTATUS.AsInteger<>3) AND (not ReadOnly) then
          IzpisiWLAN_Potrdilo;

        if (PisiMetra_prm OR MetraDnevna_prm OR PisiSALTO_prm OR PisiKonica_prm OR PisiGantner_prm) AND (not ReadOnly) then
          IzpisMetraKartice;

      end;
    end;

    if PrenosEuro_prm AND (SifraPrenosEuro_prm<>0) AND (tblRacuniRACUN_ZAP.AsInteger<>0) AND (not ReadOnly) then
      VpisProtiknjizbe;

    if PisiMetra_prm AND StornoMetraKart_prm AND (not ReadOnly) then
      StornirajMetraKartice;

(*  if Fiskal_prm {AND Fiskal_OnLine_prm} AND (not ReadOnly) then begin
      if PrazenRacun then begin
        dmSQL.Exec('update RACUNI set STATUS=2 '+
                   ' where DOKUMENT_ID='+#39+IntToStr(tblRacuniDOKUMENT_ID.AsInteger)+#39+
                     ' and OBRAT_ID='+IntToStr(dmOdjava.TekociObrat), 'dbRecepc');
      end
      else begin
        OK := false;
        repeat
          try
            OK := dmReta.Natisni_Racun(tblRacuniDOKUMENT_ID.AsInteger,dmOdjava.TekociObrat,false);
            if OK then begin
              dmSQL.Exec('update RACUNI set STATUS=2 '+
                         ' where DOKUMENT_ID='+#39+IntToStr(tblRacuniDOKUMENT_ID.AsInteger)+#39+
                           ' and OBRAT_ID='+IntToStr(dmOdjava.TekociObrat), 'dbRecepc');
              dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                     'IZPIS RETA RAÈUNA       - R:'+
                     IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                     IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                     ' - DOKUMENT:'+IntToStr(tblRacuniDOKUMENT_ID.AsInteger));
            end
            else
              dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                     'NEUSPEŠEN IZPIS RETA RAÈUNA       - R:'+
                     IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                     IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                     ' - DOKUMENT:'+IntToStr(tblRacuniDOKUMENT_ID.AsInteger));
          except
          end;
          if not OK then begin
//            OK := MessageDlg(PrevedenTekst('Reta štampaè nije završio štampanja! Pripremi štampaè i ponovi radnju!'),mtWarning,[mbYes,mbNo],0)=mrNo;
            MessageDlg(PrevedenTekst('RETA ŠTAMPAÈ NIJE ZAVRŠIO ŠTAMPANJA! PRIPREMI ŠTAMPAÈ!'),mtWarning,[mbOk],0);
            OK := MessageDlg(PrevedenTekst('Ponovi radnju?'),mtConfirmation,[mbYes,mbNo],0)=mrNo;
          end;
        until OK;
      end;
    end;   *)

    if Fiskal_prm AND ErrorHalt then begin
      MessageDlg(PrevedenTekst('RETA ŠTAMPAÈ NIJE ZAVRŠIO ŠTAMPANJA! '+#13#10+#13#10+'!!!  PROGRAM ÆE BITI ZAUSTAVLJEN - RESTART PROGRAMA  !!! '),mtWarning,[mbOk],0);
      dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
             'ZAUSTAVITEV PROGRAMA - NAPAKA IZPIS RETA RAÈUNA       - R:'+
             IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
             IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
             ' - DOKUMENT:'+IntToStr(tblRacuniDOKUMENT_ID.AsInteger));

      Halt;
    end;
  end;
end;

procedure PostavitevMirovanje;
begin
  with frmOdjava,dmOdjava do begin

    dmOdjava.InfoRacun := true;
    dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                     'POSTAVITEV V MIROVANJE  - R:'+
                     IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                     IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                     ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                     ' - '  +ImeGosta_1);

    if IzpisMirovanje_prm then begin
      dmOdjava.tblRacuni_stor.DisableControls;
      if Racun_IT_prm then
        ObdelajIzpisRacuna_IT(StRacuna_1,StRacuna_2)
      else if Racun_Ozek_prm AND (tblRacuni['HOTEL_PROST']=2) then begin
        frmOpraviTiskanje.TiskajOzekTiskalnik(tblRacuniRACUN_ID.AsInteger,tblRacuniRACUN_ZAP.AsInteger);
        KreirajInObdelajIzpisRacuna(StRacuna_1,StRacuna_2, 4);
      end
      else
        KreirajInObdelajIzpisRacuna(StRacuna_1,StRacuna_2, 4);
      dmOdjava.tblRacuni_stor.EnableControls;
    end;
    dmOdjava.InfoRacun := false;
  end;
end;

procedure IzpisiDelitevRacuna(ID : byte);
begin
  with dmOdjava do
    dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                     'IZPIS DELITVE RAÈUNA    - R:'+
                     IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                     IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                     ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                     ' - '  +ImeGosta_1);

  if ID = 1 then
    with dmOdjava do
      if Racun_IT_prm then
        ObdelajIzpisRacuna_IT(StRacuna_1,StRacuna_2)
      else if Racun_Ozek_prm AND (tblRacuni['HOTEL_PROST']=2) then begin
        frmOpraviTiskanje.TiskajOzekTiskalnik(tblRacuniRACUN_ID.AsInteger,tblRacuniRACUN_ZAP.AsInteger);
        KreirajInObdelajIzpisRacuna(StRacuna_1,StRacuna_2, 1);
      end
      else
        KreirajInObdelajIzpisRacuna(StRacuna_1,StRacuna_2, 1);

  ObdelajIzpisDeliRacuna;
end;

{--------------- odjava gostov ----------------------------}
procedure TfrmOdjava.OdjaviPrijavo(Prijava : LongInt; Datum_do : TDateTime; Odjavi : boolean);
var
  Datum_prij_do : TDateTime;
  Delete : boolean;
  Tip_K : string;

  procedure PostaviInverte;
  begin
    with dmOdjava do
     { if Datum_prij_do > Int(tblPrijave_gib['DAT_KON']) then  { predcasna odjava }
      if Datum_prij_do > Date then begin { predcasna odjava }
        Invert_Zasedi_ST(dmOdjava.TekociObrat,
                         tblPrijave_gib['VRSTA_PROSTORA'],
                         tblPrijave_gib['TIP_PROSTOR_ID'],
                         tblPrijave_gib['PROSTOR_ID'],
                         Date, Datum_prij_do,       { ----- spraznimo od danes naprej  }
                         {tblPrijave_gib['DAT_KON'], Datum_prij_do,}
                         0, 1, $FF);
        Inc(StGostovOdhod);

        if PisiMetra_prm AND StornoMetraKart_prm AND (not ReadOnly) then
          ListaGostovOdhod.Add(IntToStr(Prijava));
      end
      else if Datum_prij_do < Int(tblPrijave_gib['DAT_KON']) then  { podaljsanje }
        Invert_Zasedi_ST(dmOdjava.TekociObrat,
                         tblPrijave_gib['VRSTA_PROSTORA'],
                         tblPrijave_gib['TIP_PROSTOR_ID'],
                         tblPrijave_gib['PROSTOR_ID'],
                         Datum_prij_do, tblPrijave_gib['DAT_KON'],
                         1, 1, $FF);
  end;

  procedure SprostiSobo(Vrsta,Soba : LongInt; PredcasnaOdjava : boolean);
  begin
    with dmOdjava do begin
    {
    select PRIJAVA_ID
from PREMESTITEV
where OBRAT_ID = :Obrat AND
      VRSTA_STORITVE = 3 AND
      NAC_OBR_STORITEV = 0 AND
      PRIJAVLJEN = 'D' AND
      STATUS = 'A' AND
      PROSTOR_ID = :Soba

    }
      sqlPrijave_v_sobi_ZaOdjavo.Close;
      sqlPrijave_v_sobi_ZaOdjavo.paramByName('Obrat').AsInteger:=dmOdjava.TekociObrat;
      sqlPrijave_v_sobi_ZaOdjavo.paramByName('Soba').AsInteger:=Soba;
      sqlPrijave_v_sobi_ZaOdjavo.Open;

      if sqlPrijave_v_sobi_ZaOdjavo.EOF AND sqlPrijave_v_sobi_ZaOdjavo.BOF then begin   { soba je prazna }
        PostaviStatusSobe(dmOdjava.TekociObrat,Vrsta,Soba, StatusSobeOdjava_prm, not PredcasnaOdjava);  { postavitev soba = prosta/neociscena }
                                                                                     { odjava=true, ko je dnevna odjava in false, ko gre za predèasno odjavo!!!}
//        PostaviStatusSobe(dmOdjava.TekociObrat,Vrsta,Soba, StatusSobeOdjava_prm, true);  { postavitev soba = prosta/neociscena }
        dmCheckPTT.ZakleniTelefon(Soba,dmOdjava.TekociObrat,Prijava, true);
      end
      else if PyTV_ChOutVsiGosti_prm then
        dmCheckPTT.ZakleniTelefon(Soba,dmOdjava.TekociObrat,Prijava, false);

      sqlPrijave_v_sobi_ZaOdjavo.Close;

      if Facility  AND (Vrsta=0) then
        dmCheckPTT.ZapisiFacility(2, Prijava,0, Soba,Soba);

    end;
  end;

  procedure PobrisiObroke;
  var
    Zajtrk,Kosilo,Vecerja,
    Z,K,V : LongInt;
  begin
    with dmOdjava do begin
      PobrisiPorociloKuhinji(dmOdjava.TekociObrat, Date+1 {Int(tblPrijave['DAT_ODH'])+1}, tblPrijavePRIJAVA_ID.asinteger);
         { kaj èe je odjava naprej: DAT_ODH > Date}

      Zajtrk := 0;  Kosilo := 0;  Vecerja := 0;
      Z := 0; K := 0; V := 0;

      try
        Z := StrToInt(copy(tblPrijave_gibOBROKI.AsString,1,1));
        K := StrToInt(copy(tblPrijave_gibOBROKI.AsString,2,1));
        V := StrToInt(copy(tblPrijave_gibOBROKI.AsString,3,1));
      except
      end;

      if tblPrijave['TIP_OBROK_O'] ='Z' then begin
        Inc(Zajtrk, Z);
      end
      else if tblPrijave['TIP_OBROK_O'] ='K' then begin
        Inc(Zajtrk, Z);
        Inc(Kosilo, K);
      end
      else if tblPrijave['TIP_OBROK_O'] ='V' then begin
        Inc(Zajtrk, Z);
        Inc(Kosilo, K);
        Inc(Vecerja, V);
      end;

      dmsql.Exec('update PRIJAVA_OBROKI set KOLICINA_Z='+IntToStr(Zajtrk)+
                                         ', KOLICINA_K='+IntToStr(Kosilo)+
                                         ', KOLICINA_V='+IntToStr(Vecerja)+
                 ' where OBRAT_ID='+IntToStr(dmOdjava.TekociObrat)+
                   ' and DATUM='+FormatSQLDate(Date{Int(tblPrijaveDAT_ODH.value)})+
                   ' and PRIJAVA_ID='+IntToStr(tblPrijavePRIJAVA_ID.asinteger),'dbRecepc');
    end;
  end;

  procedure OdjaviHotelskeStoritve;
  var
    A_obrat, A_tipP, A_soba : integer;
    Status : string;
  begin
    with dmOdjava do
      {  !!!! 10.04.2019 ni dinamiènega spreminjanja DAT_KON - zapisi mora biti pravilni že ob sestavi raèuna!!!!  }
      if DnevneCene_prm {!!!! NEPOPOLNO !!!!!  } then begin
//
        if tblPrijave_gib['PRIJAVLJEN'] = 'D' then begin

//          if (tblPrijave_gibSTATUS.AsString = 'A') AND (tblPrijave_gibVRSTA_STORITVE.AsInteger = 3) then begin
//            A_obrat := tblPrijave_gibOBRAT_ID.AsInteger;
//            A_tipP  := tblPrijave_gibTIP_PROSTOR_ID.AsInteger;
//            A_soba  := tblPrijave_gibPROSTOR_ID.AsInteger;
//          end;

          if (tblPrijave_gib['VRSTA_STORITVE'] = Bivanje) AND (tblPrijave_gib['STATUS'] = 'A') then begin  { aktivna }
            if Odjavi then begin    { koncni racun }
              if tblPrijave_gibVRSTA_PROSTORA.AsInteger=0 then
                PostaviInverte;
              SprostiSobo(tblPrijave_gibVRSTA_PROSTORA.AsInteger,tblPrijave_gibPROSTOR_ID.AsInteger, Datum_prij_do > Date);

              if Datum_prij_do > Date then  { predcasna odjava }
                PobrisiObroke;

            end
            else begin   { vnesni racun }
              if Datum_prij_do > Int(tblPrijave_gib['DAT_KON']) then
                PobrisiObroke;
            end;
          end;


          if (Trunc(tblPrijave_gibDAT_ZAC.AsDateTime) < tblPrijave['DAT_ODH']{TekociOdhod}) then begin

//            if (Trunc(tblPrijave_gibDAT_ZAC.AsDateTime) <= Trunc(DatumUraObracuna)) then
//              Status := 'A'
//            else
//              Status := 'B';

            tblPrijave_gib.Edit;

//    za konèni hotelski raèun idjavi vse storitve, tudi storitve na prostem raèunu  08.06.2022
//            if not ((Hotelski_prosti = 0) AND
//                    (tblPrijave_gib['NAC_OBR_STORITEV'] <> Hotelski_prosti)) then
              if Odjavi AND ((tblPrijave_gib['RACUN_ZAP_PLACILO'] <> Null) OR OdjavaInPrenos) then     { koncni racun }
                tblPrijave_gib['PRIJAVLJEN'] := 'N';    { stor. je odjavljena }


//            if (Status='A') AND (tblPrijave_gibSTATUS.AsString <> 'A') AND (tblPrijave_gibVRSTA_STORITVE.AsInteger = 3) AND
//               (A_obrat<>0) AND (A_tipP<>0) AND (A_soba<>0) AND
//               ( (A_obrat <> tblPrijave_gibOBRAT_ID.AsInteger) OR
//                 (A_tipP  <> tblPrijave_gibTIP_PROSTOR_ID.AsInteger) OR
//                 (A_soba  <> tblPrijave_gibPROSTOR_ID.AsInteger) ) then begin
//
//              tblPrijave_gibTIP_PROSTOR_ID.AsInteger := A_tipP;
//              tblPrijave_gibPROSTOR_ID.AsInteger := A_soba;
//              tblPrijave_gibDAT_KON.AsDateTime := tblPrijave['DAT_ODH']{TekociOdhod};
//              tblPrijave_gibSTATUS.AsString := Status;
//              tblPrijave_gibOSEBA_ID.AsInteger := A_obrat;
//            end
//            else begin
//              tblPrijave_gibDAT_KON.AsDateTime := tblPrijave['DAT_ODH']{TekociOdhod};
//              tblPrijave_gibSTATUS.AsString := Status;
//            end;


            if tblPrijave_gib['STATUS'] = 'A' then begin  { aktivna }

              if (tblPrijave_gib['VRSTA_STORITVE'] > Dajatve) AND   { trajajoèa dodatna storitev}
                 (tblPrijave_gibOBLIKA_STORITVE.AsInteger = 1) then begin
                if (Hotelski_prosti = 0) AND
                   (tblPrijave_gib['NAC_OBR_STORITEV'] <> Hotelski_prosti) then
                  tblPrijave_gib['DAT_KON'] := Date
                else
                  tblPrijave_gib['DAT_KON'] := tblPrijave['DAT_ODH'];
              end;

              tblPrijave_gib.Post;

            end
            else
              tblPrijave_gib.Post;


          end
          else begin
            tblPrijave_gib.Delete;
            Delete := true;
          end;
        end;
//
      end


      else begin

        if (tblPrijave_gib['STATUS'] = 'B') AND (not DnevneCene_prm) then begin    { še ni aktivna }
          tblPrijave_gib.Delete;
          Delete := true;
        end

        else if tblPrijave_gib['PRIJAVLJEN'] = 'D' then begin
          tblPrijave_gib.Edit;

          if not ({(tblPrijave_gib['VRSTA_STORITVE'] > Dajatve) AND     !!!!!!!!!!!!
                  (tblPrijave_gibOBLIKA_STORITVE.AsInteger = 1) AND}
                  (Hotelski_prosti = 0) AND
                  (tblPrijave_gib['NAC_OBR_STORITEV'] <> Hotelski_prosti)) then
            if Odjavi then     { koncni racun }          {!!!!POZOR!!!!}
              tblPrijave_gib['PRIJAVLJEN'] := 'N';    { stor. je odjavljena }

          if tblPrijave_gib['STATUS'] = 'A' then begin  { aktivna }
           { tblPrijave_gib['STATUS'] := 'N';    }      { postavi neaktivno }

            if (not DnevneCene_prm)  then begin
              if ({(tblPrijave_gib['VRSTA_STORITVE'] > Dajatve) AND
                  (tblPrijave_gibOBLIKA_STORITVE.AsInteger = 1) AND}
                  (Hotelski_prosti = 0) AND
                  (tblPrijave_gib['NAC_OBR_STORITEV'] <> Hotelski_prosti)) then
                tblPrijave_gib['DAT_KON'] := Date
              else
                tblPrijave_gib['DAT_KON'] := tblPrijave['DAT_ODH'];
            end;

            tblPrijave_gib.Post;

            if tblPrijave_gib['VRSTA_STORITVE'] = Bivanje then begin
              if Odjavi then begin    { koncni racun }
                if tblPrijave_gibVRSTA_PROSTORA.AsInteger=0 then
                  PostaviInverte;
                SprostiSobo(tblPrijave_gibVRSTA_PROSTORA.AsInteger,tblPrijave_gibPROSTOR_ID.AsInteger, Datum_prij_do > Date);

                if Datum_prij_do > Date then  { predcasna odjava }
                  PobrisiObroke;

              end
              else begin   { vnesni racun }
                if Datum_prij_do > Int(tblPrijave_gib['DAT_KON']) then
                  PobrisiObroke;
              end;
            end;
          end
          else
            tblPrijave_gib.Post;
        end;
      end;
  end;

  procedure OdjaviDodatneStoritve;
  begin
    with dmOdjava do
//    za konèni hotelski raèun idjavi vse storitve, tudi storitve na prostem raèunu  08.06.2022
//      if tblPrijave_gib['NAC_OBR_STORITEV'] = Hotelski_prosti then begin

        if (Int(tblPrijave_gib['DAT_ZAC']) > tblPrijave['DAT_ODH']) AND
           (tblPrijave_gib['RACUN_ZAP_PLACILO'] = Null) then begin
          tblPrijave_gib.Delete;
          Delete := true;
        end
        else begin
          tblPrijave_gib.Edit;

          if Odjavi AND ((tblPrijave_gib['RACUN_ZAP_PLACILO'] <> Null) OR OdjavaInPrenos) then     { koncni racun }
            tblPrijave_gib['PRIJAVLJEN'] := 'N';    { stor. je odjavljena }

          if Int(tblPrijave_gib['DAT_ZAC']) > tblPrijave['DAT_ODH'] then begin

            if tblPrijave_gib['RACUN_ZAP_PLACILO'] = Null then
              tblPrijave_gib['PRIJAVLJEN'] := 'S'    { storno }
            else
              tblPrijave_gib['DAT_ZAC'] := Now {tblPrijave['DAT_ODH']};
          end;

          tblPrijave_gib.Post;
        end;
//      end;
  end;

  procedure OdjaviStoritvePrijave;
  begin
    with dmOdjava do begin
      tblPrijave_gib.Close;
      tblPrijave_gib.paramByName('Prij').AsInteger:=Prijava;
      tblPrijave_gib.Open;

      while not tblPrijave_gib.EOF do begin

        Delete := false;

        if (tblPrijave_gib['VRSTA_STORITVE'] = Bivanje) OR
           (tblPrijave_gib['VRSTA_STORITVE'] = Dajatve) then begin
          {if Hotelski_prosti = 0 then}
          {if (tblPrijave_gib['NAC_OBR_STORITEV'] = Hotelski_prosti) then}
            OdjaviHotelskeStoritve;
        end
        else begin
          if tblPrijave_gibOBLIKA_STORITVE.AsInteger = 1 then begin
            {if (tblPrijave_gib['NAC_OBR_STORITEV'] = Hotelski_prosti) then}
              OdjaviHotelskeStoritve;
          end
          else
            OdjaviDodatneStoritve;
        end;

        if not Delete then
          tblPrijave_gib.Next;
      end;

      tblPrijave_gib.Close;


      // predèasna odjava -  današnji odhod
      if (Datum_do <> Datum_prij_do) AND (tblPrijave['DAT_ODH'] = Trunc(DatumUraObracuna)) then
        dmsql.exec('UPDATE PREMESTITEV SET STATUS = '+#39+'A'+#39+
                   ' WHERE DAT_KON='+FormatSQLDate(Datum_do) +
                     ' AND VRSTA_STORITVE in (3,4) ' +
                     ' AND PRIJAVA_ID='+IntToStr(Prijava),'DBRECEPC');

    end;
  end;

begin    { OdjaviPrijavo }
  with dmOdjava do begin
    tblPrijave.Close;
    tblPrijave.paramByName('Obrat').AsInteger:=dmOdjava.TekociObrat;
    tblPrijave.paramByName('Prij').AsInteger:=Prijava;
    tblPrijave.Open;

    if Hotelski_prosti = 0 then begin     { hotelski racun }
      if (not tblPrijave.EOF) AND (tblPrijave['PRIJAVLJEN'] = 'D') then begin
        tblPrijave.Edit;
        Datum_prij_do := Int(tblPrijave['DAT_ODH']);
        tblPrijave['DAT_ODH'] := Datum_do;
        if (Datum_do <> Datum_prij_do) {OR (Datum_do <> Date)}
           OR
           (Odjavi AND (Datum_do <> Date)) then begin
          tblPrijaveDATUM_SPREMEMBE.Value := Now;
          tblPrijave['DATUM_ODHODA'] := tblprijaveDAT_ODH.value + StrToTime('11:00:00');
        end;
        if Odjavi then begin   { koncni racun }
          tblPrijave['DATUM_ODHODA'] := Now; {Date;}
          tblPrijave['PRIJAVLJEN'] := 'N';    { gost je odjavljen }
        end;
        tblPrijave.Post;

{$IFDEF HIT_GOST}
        if HIT_GOST_prm then
          try
            if Datum_do < Datum_prij_do then
              Sprejemna_Tabela(2,dmOdjava.TekociObrat,
                               AppGlob.UporabniskoIme,
                               tblPrijaveGOST_ID.Value,
                               tblPrijaveDAT_PRI.value,
                               tblPrijaveDAT_ODH.value);

          except
          end;
{$ENDIF}

        if eTurizem_prm then
          dmGosti.Obdelaj_eTurizem_podatke(2, Prijava, tblPrijaveGOST_ID.Value, 0);



        OdjaviStoritvePrijave;

        if Odjavi then     { koncni racun }
          SpremeniGostaTipKartPrijOK(Prijava,'X');
      end;
    end
    else begin                            { prosti racun }
      if (not tblPrijave.EOF) then begin
        Datum_prij_do := Int(tblPrijave['DAT_ODH']);
        OdjaviStoritvePrijave;

        Tip_K := 'R';
        if (Recepcija_prm='HIT') then begin
          if Prij_Dokument_prm AND (tblPrijavePLACILO_ID.AsInteger=0) then
            Tip_K := 'Y'
          else if (tblPrijaveTIP_GOST_ID.asInteger=TipGostBlokada_prm) then
            Tip_K := 'Q';
        end;

        SpremeniGostaTipKartPrijOK(Prijava,Tip_K{'R'});
      end;
    end;

    tblPrijave.Close;
  end;
end;



procedure TfrmOdjava.IzpisiInZakljuciRacun(Sender: TObject; ID_oper : byte; pozor : boolean);
var
  OK, PlaciloJeOK : boolean;

  procedure DokoncajRacunInGoste;

    {----------- postavitev SIT cen in statusa storitev  -------------}
    procedure PostaviStoritvePrijave(Prijava : LongInt; Prvi_vpis : boolean; StatPrij : Integer);
    var
      Celoten,Odjavljen,Negativ : boolean;
      Datum_odhoda,DatumR_Od,DatumR_Do : TDateTime;

      procedure TestNegativ;
      var
        NoviDatumOd : TDateTime;
      begin
        with dmOdjava do
          if Odjavljen AND JeNosilecRacuna(Prijava, NoviDatumOd) then begin
            Celoten := false;
            if NoviDatumOd > tblRacuni['DATUM_DO'] then begin
              Negativ := true;
              DatumR_Od := tblRacuni['DATUM_DO'];
               DatumR_Do := NoviDatumOd;
            end
            else begin
              Negativ := false;
              DatumR_Od := NoviDatumOd;
              DatumR_Do := tblRacuni['DATUM_DO'];
            end
          end
          else begin
            if tblRacuni['DATUM_OD'] > tblRacuni['DATUM_DO'] then begin
              Negativ := true;
              DatumR_Od := tblRacuni['DATUM_DO'];
              DatumR_Do := tblRacuni['DATUM_OD'];
            end
            else begin
              Negativ := false;
              DatumR_Od := tblRacuni['DATUM_OD'];
              DatumR_Do := tblRacuni['DATUM_DO'];
            end
          end;
      end;

      function KolicinaStoritve : LongInt;
      var
        DatumPrijOd,DatumPrijDo, DatumOd,DatumDo : TDateTime;
        Celo : boolean;
      begin
        with dmOdjava do begin
          Celo := Celoten;
          Celo := true;

          if ( (BivanjeProstiRac_prm AND (tblPrijave_gib['VRSTA_STORITVE'] >= Bivanje)) OR
               ((not BivanjeProstiRac_prm) AND (tblPrijave_gib['VRSTA_STORITVE'] >= Dajatve)) ) AND
             ( (PosameznaStoritev AND (tblPrijave_gibRACUN_ZAP_PLACILO.AsInteger = 999)) OR
               ((not PosameznaStoritev) AND (tblPrijave_gib['RACUN_ZAP_PLACILO'] = Null)) ) then
            Celo := true;

          DatumPrijOd := Int(tblPrijave_gib['DAT_ZAC']);
          DatumPrijDo := Int(tblPrijave_gib['DAT_KON']);

          if DatumPrijOd < DatumR_Od then begin
            if Celo then
              DatumOd := DatumPrijOd
            else
              DatumOd := DatumR_Od;
          end
          else begin
            if Celo AND Negativ then
              DatumOd := DatumR_Od
            else begin
              if DatumPrijOd > DatumR_Do then
                DatumOd := DatumR_Do
              else
                DatumOd := DatumPrijOd;
            end;
          end;


          if ((tblPrijave_gib['STATUS'] = 'A') OR
              (tblPrijave_gib['STATUS'] = 'B')) AND
              (tblPrijave_gib['PRIJAVLJEN'] = 'D') AND
             (DatumPrijDo >= Datum_odhoda) then begin
            if Celo AND Negativ then
              DatumDo := DatumR_Od
            else
              DatumDo := DatumR_Do;
          end
          else begin
            if DatumPrijDo < DatumR_Od then begin
              if Celo then
                DatumDo := DatumPrijDo
              else
                DatumDo := DatumR_Od;
            end
            else begin
              if Celo AND Negativ then
                DatumDo := DatumR_Od
              else begin
                if DatumPrijDo > DatumR_Do then
                  DatumDo := DatumR_Do
                else
                  DatumDo := DatumPrijDo;
              end;
            end;
          end;

          Result := Trunc(DatumDo - DatumOd);

          if Negativ AND (not Celo) then
            Result := -Result;
        end;
      end;

      procedure DolociTolarskoCeno;
      begin
        with dmOdjava do
          if (tblPrijave_gibCENA_SIT.AsFloat = 0) AND
             (tblPrijave_gibCENA_VLT.AsFloat <> 0) AND
             (tblPrijave_gibVALUTA_ID.AsInteger <> 0) then
            tblPrijave_gib['CENA_SIT'] := Tolarska_Cena(tblPrijave_gibCENA_VLT.AsFloat,
                                                        tblPrijave_gibVALUTA_ID.AsInteger);
      end;

      procedure ObdelajHotelskeStoritve;
      var
        Koliko : Double;
      begin
        Koliko := KolicinaStoritve;
        with dmOdjava do
          if {( (PosameznaStoritev AND (Koliko<>0)) OR
               (not PosameznaStoritev) ) AND}
             ((Koliko<>0) OR
              ((Koliko=0) AND (Int(tblPrijave_gib['DAT_ZAC'])=Int(tblPrijave_gib['DAT_KON'])))
              ) AND
             (tblPrijave_gib['RACUN_ZAP_PLACILO'] = Null) then begin

            tblPrijave_gib.Edit;
            tblPrijave_gib['RACUN_ID_PLACILO'] := tblRacuni['RACUN_ID'];
            tblPrijave_gib['RACUN_ZAP_PLACILO'] := tblRacuni['RACUN_ZAP'];
            tblPrijave_gib['DAT_PLACILO'] := DatumOd_DT(tblRacuni['DATUM_RACUNA'], DatumUraObracuna);
            DolociTolarskoCeno;

            tblPrijave_gib.Post;
          end;
      end;

      procedure ObdelajDodatneStoritve;
      var
        DatumStor : TDateTime;
      begin
        with dmOdjava do begin
          DatumStor := Int(tblPrijave_gib['DAT_ZAC']);

       (*
          if (tblPrijave_gib['NAC_OBR_STORITEV'] = Hotelski_prosti) AND
             (tblPrijave_gib['RACUN_ZAP_PLACILO'] = Null) AND { ni placano }
             (((Negativ)     AND (DatumStor <= DatumR_Od)) OR              { PREVERI }
              ((not Negativ) AND (DatumStor <= DatumR_Do))) then begin

            tblPrijave_gib.Edit;
            tblPrijave_gib['RACUN_ID_PLACILO'] := tblRacuni['RACUN_ID'];
            tblPrijave_gib['RACUN_ZAP_PLACILO'] := tblRacuni['RACUN_ZAP'];
            tblPrijave_gib['DAT_PLACILO'] := DatumOd_DT(tblRacuni['DATUM_RACUNA']);
            DolociTolarskoCeno;

            tblPrijave_gib.Post;
          end;
        *)

          if (tblPrijave_gib['NAC_OBR_STORITEV'] = Hotelski_prosti) then begin

            if (PosameznaStoritev AND (tblPrijave_gibRACUN_ZAP_PLACILO.AsInteger = 999)) OR
               ((not PosameznaStoritev) AND
                (tblPrijave_gib['RACUN_ZAP_PLACILO'] = Null) AND { ni placano }
                (((Negativ)     AND (DatumStor <= DatumR_Od)) OR     { !!! PREVERI !!!}
                 ((not Negativ) AND (DatumStor <= DatumR_Do))) )   then begin

              tblPrijave_gib.Edit;
              tblPrijave_gib['RACUN_ID_PLACILO'] := tblRacuni['RACUN_ID'];
              tblPrijave_gib['RACUN_ZAP_PLACILO'] := tblRacuni['RACUN_ZAP'];
              tblPrijave_gib['DAT_PLACILO'] := DatumOd_DT(tblRacuni['DATUM_RACUNA'], DatumUraObracuna);
              DolociTolarskoCeno;
              tblPrijave_gib.Post;

            end
            else if (tblPrijave_gib['RACUN_ZAP_PLACILO'] <> Null) AND { placano }
                    (Negativ) AND
                    (DatumStor > DatumR_Od) AND (DatumStor <= DatumR_Do) then begin

              tblPrijave_gib.Edit;
              tblPrijave_gib['RACUN_ID_PLACILO'] := Null;
              tblPrijave_gib['RACUN_ZAP_PLACILO'] := Null;
              tblPrijave_gib['DAT_PLACILO'] := Null;
              tblPrijave_gib.Post;

            end;
          end;

        end;
      end;

    begin      { PostaviStoritvePrijave }
      with dmOdjava do begin
        Celoten := PrviRacun OR Prvi_vpis;
        Odjavljen := StatPrij = 5;

        TestNegativ;

        with dmOdjava do begin
          dmSQL.Query('select DAT_ODH from PRIJAVA where OBRAT_ID='+IntToStr(dmOdjava.TekociObrat)+
                      ' and PRIJAVA_ID='+IntToStr(Prijava), 'dbRecepc');
          if (not dmSQL.Prazno) then
            Datum_odhoda := Int(dmSQL.SQL.FieldByName('DAT_ODH').AsDateTime)
          else
            Datum_odhoda := DatumR_Do;

          tblPrijave_gib.Close;
          tblPrijave_gib.paramByName('Prij').AsInteger:=Prijava;
          tblPrijave_gib.Open;

          if (not tblPrijave_gib.EOF) AND
             ((tblPrijave_gib['PRIJAVLJEN'] = 'D') OR                { gost je prijavljen }
              ((tblPrijave_gib['PRIJAVLJEN']<>'D') AND Celoten) OR   { odjava in prenos salda }
              ((tblPrijave_gib['PRIJAVLJEN']<>'D') AND Odjavljen) OR  { odjavljen in že povezan }
              (Hotelski_prosti = 1))                            then

            while not tblPrijave_gib.EOF do begin

              if (tblPrijave_gib['VRSTA_STORITVE'] = Bivanje) OR
                 (tblPrijave_gib['VRSTA_STORITVE'] = Dajatve) then begin
                {if Hotelski_prosti = 0 then}
                if (tblPrijave_gib['NAC_OBR_STORITEV'] = Hotelski_prosti) then
                  ObdelajHotelskeStoritve
              end
              else begin
                if tblPrijave_gibOBLIKA_STORITVE.AsInteger = 1 then begin
                  if (tblPrijave_gib['NAC_OBR_STORITEV'] = Hotelski_prosti) then
                    ObdelajHotelskeStoritve;
                end
                else
                  ObdelajDodatneStoritve;
              end;

              tblPrijave_gib.Next;
            end;

          tblPrijave_gib.Close;
        end;
      end;
    end;

    procedure PostaviStatuseStoritev;
    var
      PrviVpis : boolean;
    begin
      with dmOdjava do begin
        if tblRacuni['PRIJAVA_ID'] = 0 then Exit;   { prosti racun - zunanji }
        PrviVpis := false;

        { postavitev storitev nosilca }
        PostaviStoritvePrijave(tblRacuni['PRIJAVA_ID'],PrviVpis, 0);

        { postavitev storitev povezanih prijav }
        sqlPovezane_prij.Close;
        sqlPovezane_prij.SQL.Clear;
        sqlPovezane_prij.SQL.Add('select RACUN_ID, PRIJAVA_ID, PRISTOP_ZAP, STATUS ' +
                                 'from RACUN_PRIJAVE ' +
                                 'where RACUN_ID = ' + IntToStr(StRacuna_1) +
                                  ' AND STATUS<>3');
        sqlPovezane_prij.Open;

        while not sqlPovezane_prij.EOF do begin
          PrviVpis := sqlPovezane_prij['PRISTOP_ZAP'] = 99;

          PostaviStoritvePrijave(sqlPovezane_prij['PRIJAVA_ID'],PrviVpis, sqlPovezane_prij['STATUS']);

          sqlPovezane_prij.Next;
        end;
        sqlPovezane_prij.Close;
      end;
    end;

    procedure OdjaviGoste;
    var
      Odjavi : boolean;
    begin
      with dmOdjava do begin
        { odjavi nosilca }

        Odjavi := TipRacuna = 0;    { koncni racun }

        OdjaviPrijavo(tblRacuni['PRIJAVA_ID'],tblRacuni['DATUM_DO'], Odjavi);

        { odjavi povezane prijave }
        sqlPovezane_prij.Close;
        sqlPovezane_prij.SQL.Clear;
        sqlPovezane_prij.SQL.Add('select RACUN_PRIJAVE.RACUN_ID, RACUN_PRIJAVE.PRIJAVA_ID, RACUN_PRIJAVE.PRISTOP_ZAP, '+
                                        'RACUN_PRIJAVE.STATUS, PRIJAVA.PRIJAVLJEN ' +
                                 'from RACUN_PRIJAVE,PRIJAVA ' +
                                 'where RACUN_PRIJAVE.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID ' +
                                  ' AND RACUN_PRIJAVE.RACUN_ID = ' + IntToStr(StRacuna_1) +
                                  ' AND RACUN_PRIJAVE.STATUS<>3');
        {sqlPovezane_prij.SQL.Add('select RACUN_ID, PRIJAVA_ID, PRISTOP_ZAP, STATUS ' +
                                 'from RACUN_PRIJAVE ' +
                                 'where RACUN_ID = ' + IntToStr(StRacuna_1) +
                                  ' AND STATUS<>3');}
        sqlPovezane_prij.Open;

        while not sqlPovezane_prij.EOF do begin

          Odjavi := (TipRacuna = 0) AND ((Hotelski_prosti = 0) OR
                                         (Hotelski_prosti <> 0) AND (sqlPovezane_prij['PRIJAVLJEN'] = 'N'));    { koncni racun }

          OdjaviPrijavo(sqlPovezane_prij['PRIJAVA_ID'],tblRacuni['DATUM_DO'], Odjavi);

          sqlPovezane_prij.Next;
        end;
        sqlPovezane_prij.Close;
      end;
    end;

    {---------- statusi ali odjava gostov ----------------------------}
    procedure Preveri_KampStopnico;
    var
      TipPr, Soba : Integer;
    begin
      with dmOdjava do begin
        Soba := tblRacuniPROSTOR_ID.AsInteger;

        dmsql.Query('select PREMESTITEV.PRIJAVA_ID, PREMESTITEV.TIP_PROSTOR_ID, PREMESTITEV.PROSTOR_ID '+
                     ' from PREMESTITEV, STORITEV '+
                     'where PREMESTITEV.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE'+
                      ' and PREMESTITEV.STORITEV_ID = STORITEV.STORITEV_ID'+
                      ' and PREMESTITEV.OBRAT_ID = '+IntToStr(dmOdjava.TekociObrat) +
                      ' and PREMESTITEV.VRSTA_STORITVE = 3 '+
                      ' and PREMESTITEV.PRIJAVLJEN = '+#39+'D'+#39+
                      ' and PREMESTITEV.STATUS = '+#39+'A'+#39+
                      ' and PREMESTITEV.PROSTOR_ID = '+IntToStr(Soba) +
                      ' and STORITEV.CENA_NA_SOBO = 1 ', 'DBRECEPC');


        if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('PROSTOR_ID').AsInteger = Soba) then begin
          TipPr:= dmSQL.SQL.FieldByName('TIP_PROSTOR_ID').AsInteger;

          dlgPrijave.Obdelaj_KampStopnico(TipPr,Soba, false, Date);

        end;
      end;
    end;

    procedure PostaviStatusStoritev_OdjaviGoste;
    begin
      with dmOdjava do begin
        if (TipRacuna = 0) AND (Hotelski_prosti = 0) {04.04.2019} then begin    { koncni racun }
          PostaviStatuseStoritev;
          OdjaviGoste;

          if (Recepcija_prm='CATEZ') AND (KampStopnica_prm<>0) AND (Hotelski_prosti = 0) then
            Preveri_KampStopnico;
        end
        else begin
          PostaviStatuseStoritev;
          if tblRacuniPRIJAVA_ID.AsInteger<>0 then
            SpremeniSeznamGostovTipKartPrijOK(tblRacuniPRIJAVA_ID.AsInteger,
                                              tblRacuniRACUN_ID.AsInteger,
                                              tblRacuniTipGosta.AsInteger,
                                              tblRacuni['DATUM_DO']);
          if OdjaviGosta AND (Prijava_id_odjavi<>0) then begin
            OdjaviPrijavo(Prijava_id_odjavi,tblRacuni['DATUM_DO'], true);
          end;

          if SinhroOdhod_prm then
            OdjaviGoste;
        end;
      end;
    end;

    procedure ObdelajDeljeniRacun;
    var
      Tekst : string;
    begin
      with dmOdjava do
        if btnRacun_1.Enabled AND btnRacun_2.Enabled then begin
                                     { izpis prvega od raèunov }
          if btnRacun_1.Down then begin
            btnRacun_2.Down := true;
            btnRacun_1.Enabled := false;
          end
          else if btnRacun_2.Down then begin
            btnRacun_1.Down := true;
            btnRacun_2.Enabled := false;
          end;

          IzvediPreracun(false);

          try
            if dmOdjava.tblRacuniSTATUS.AsInteger = 4 then   {iz mirovanja}
              PostaviStatusInZaporedRacuna(5)
            else
              PostaviStatusInZaporedRacuna(ID_oper);

            IzvediPreracun(true);
            if Oracle AND Transaction_prm then
              dmBazeROS.dbRecepcija.Commit;
            if ID_oper = 1 then
              IzpisiRacun
            else if ID_oper = 4 then
              PostavitevMirovanje
            else if ID_oper = 2 then
              IzpisiDelitevRacuna(1);

            if btnRacun_1.Enabled then begin
//              tblRacuni.Bookmark := Bookmark_1;
              LocateRacun(StRacuna_1);
            end
            else begin
//              tblRacuni.Bookmark := Bookmark_2;
              LocateRacun(StRacuna_2);
            end;

            PostaviGumbe(true);
            btnZapored.Enabled := false;
            {btnEscape.Enabled := false;}
            {btnInfo.Enabled := tblRacuniSTATUS.AsInteger = 0;}

            tblRacuni.Edit;
            btnInfo.Enabled := btnInfo.Visible AND
                               (dmOdjava.tblRacuniHOTEL_PROST.AsInteger<>2) AND
                               ((tblRacuniSTATUS.AsInteger = 0) OR
                                (tblRacuniSTATUS.AsInteger = 4));
            btnInfo1.Enabled := btnInfo1.Visible AND
                               (dmOdjava.tblRacuniHOTEL_PROST.AsInteger<>2) AND
                               ((tblRacuniSTATUS.AsInteger = 0) OR
                                (tblRacuniSTATUS.AsInteger = 4));

            OdpriRacunStoritve;
            PreveriKoristi_CRM(false);
            IzracunajSkupajStoritve;
            IzracunajSkupajPlacila;
            PostaviSkupneVrednosti;
            PostaviDostopPopustov;

          except
            on E:exception do begin
              Tekst := 'NAPAKA: ' + E.message;

              if Oracle AND Transaction_prm then
                dmBazeROS.dbRecepcija.Rollback;

              dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                               'NAPAKA RAÈUNA - R:'+
                               IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                               IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                               ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                               ' - '  +ImeGosta_1+
                               ' - ' + Tekst);

              if Prevedi_prm then
                Tekst := 'Greška kot obrade raèuna i odjave!' + #13#10+#13#10 + Tekst
              else
                Tekst := 'Napaka pri zapisovanju raèuna in odjavi!' + #13#10+#13#10 + Tekst;
              SplosnaNapaka(Tekst);

              IzvediPreracun(true);
              PostaviGumbe(true);
              btnRacun_1.Enabled := true;
              btnRacun_2.Enabled := true;
              if btnRacun_1.Down then
                btnRacun_2.Down := true
              else if btnRacun_2.Down then
                btnRacun_1.Down := true;
            end;
          end; {try}

        end
        else begin
          IzvediPreracun(false);

          try
            if dmOdjava.tblRacuniSTATUS.AsInteger = 4 then   {iz mirovanja}
              PostaviStatusInZaporedRacuna(5)
            else begin
              PostaviStatusInZaporedRacuna(ID_oper);
              PostaviStatusStoritev_OdjaviGoste;
            end;
            IzvediPreracun(true);
            if Oracle AND Transaction_prm then
              dmBazeROS.dbRecepcija.Commit;
            if ID_oper = 1 then
              IzpisiRacun
            else if ID_oper = 4 then
              PostavitevMirovanje
            else if ID_oper = 2 then
              IzpisiDelitevRacuna(1);

            btnRacun_1.Enabled := true;
            btnRacun_2.Enabled := true;
            AktivirajMenu;
          except
            on E:exception do begin
              Tekst := 'NAPAKA: ' + E.message;

              if Oracle AND Transaction_prm then
                dmBazeROS.dbRecepcija.Rollback;

              dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                               'NAPAKA RAÈUNA - R:'+
                               IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                               IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                               ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                               ' - '  +ImeGosta_1+
                               ' - ' + Tekst);

              if Prevedi_prm then
                Tekst := 'Greška kot obrade raèuna i odjave!' + #13#10+#13#10 + Tekst
              else
                Tekst := 'Napaka pri zapisovanju raèuna in odjavi!' + #13#10+#13#10 + Tekst;
              SplosnaNapaka(Tekst);

              IzvediPreracun(true);
              PostaviGumbe(true);
              btnZapored.Enabled := false;
            end;
          end; {try}

        end;
    end;

    function VrednostiRacunaNotOK : boolean;
    begin
      Result := false;

      {with dmOdjava do begin
        PostaviStatusInZaporedRacuna(0);

        if Deljeni then begin
          if btnRacun_1.Down then
            Bookmark_1 := tblRacuni.Bookmark
          else
            Bookmark_2 := tblRacuni.Bookmark;
        end
        else begin
          Bookmark_1 := tblRacuni.Bookmark;
          Bookmark_2 := tblRacuni.Bookmark;
        end;

        tblRacuni.Edit;
      end;

      Result := false;
      dmSQL.Query('select sum(((KOLICINA*CENA_SIT)-VREDNOST_POPUSTA) * DAVEK_PROC / (100 + DAVEK_PROC)) as DDV '+
                   ' from RACUN_STORITVE '+
                  ' where VRSTA_STORITVE <> 3 '+
                    ' and RACUN_ID='+IntToStr(dmOdjava.tblRacuniRACUN_ID.AsInteger)+
                    ' and RACUN_ZAP='+IntToStr(dmOdjava.tblRacuniRACUN_ZAP.AsInteger), 'dbRecepc');

      if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('DDV').AsFloat < 0) then
        Result := true;    { vrednost davka je negativna - raèun je neveljaven }
    end;

  var
    Tekst : string;
  begin  { DokoncajRacunInGoste }
    try
      if Oracle AND Transaction_prm then begin
        dmSQL.Exec('COMMIT', 'dbRecepc');
        dmBazeROS.dbRecepcija.Commit;

        if dmBazeROS.dbRecepcija.InTransaction then begin
          dmBazeROS.dbRecepcija.Commit;
          SplosnaNapaka('Zakjuèek odjave gosta zaseda drugi uporabnik! POSKUSI PONOVNO.');
          Exit;
        end;
      end;
    except
    end;

    if Fiskal_prm AND (not ReadOnly) AND VrednostiRacunaNotOK then begin
      SplosnaNapaka('Iznos raèuna prema poreznim stopama je negativan.'+#13+
                    'Prenos takvog raèuna na reta štampaè nije dozvoljen!');
      Exit;
    end;

    if PisiMetra_prm AND StornoMetraKart_prm AND (not ReadOnly) then begin
      ListaGostovOdhod := TStringList.Create;
      ListaGostovOdhod.Clear;
    end;

    if Oracle AND Transaction_prm then
      dmBazeROS.dbRecepcija.StartTransaction;

    PostaviGumbe(false);
    if dmOdjava.Deljeni then
      ObdelajDeljeniRacun

    else begin
      IzvediPreracun(false);    {prišel z napaèno vrednostjo}

      try
        if dmOdjava.tblRacuniSTATUS.AsInteger = 4 then   {iz mirovanja}
          PostaviStatusInZaporedRacuna(5)
        else begin
          PostaviStatusInZaporedRacuna(ID_oper);
          PostaviStatusStoritev_OdjaviGoste;
        end;

        IzvediPreracun(true);
        if Oracle AND Transaction_prm then
          dmBazeROS.dbRecepcija.Commit;
        if ID_oper = 1 then
          IzpisiRacun
        else if ID_oper = 4 then
          PostavitevMirovanje
        else if ID_oper = 2 then
          IzpisiDelitevRacuna(1);

        AktivirajMenu;

      except
        on E:exception do begin
          Tekst := 'NAPAKA: ' + E.message;

          if Oracle AND Transaction_prm then
            dmBazeROS.dbRecepcija.Rollback;

          with dmOdjava do
            dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                             'NAPAKA RAÈUNA - R:'+
                             IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                             IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                             ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                             ' - '  +ImeGosta_1+
                             ' - ' + Tekst);

          if Prevedi_prm then
            Tekst := 'Greška kot obrade raèuna i odjave!' + #13#10+#13#10 + Tekst
          else
            Tekst := 'Napaka pri zapisovanju raèuna in odjavi!' + #13#10+#13#10 + Tekst;
          SplosnaNapaka(Tekst);

          IzvediPreracun(true);
          PostaviGumbe(true);
        end;
      end; {try}

      {AktivirajMenu;}
    end;

    if PisiMetra_prm AND StornoMetraKart_prm AND (not ReadOnly) then
      ListaGostovOdhod.Free;
  end;

  procedure KontrolaDelitveRacuna;
  begin
    frmDelitev.NapolniOpise;

    if frmDelitev.edtOpisRacuna_1.Text <> '' then
      ID_oper:=2;
  end;

  procedure DokoncajRacun;
  begin
    if ID_oper in [1,3,4] then begin

      if (Recepcija_prm='GOLF') AND (ID_oper=1) then
        KontrolaDelitveRacuna;

      DokoncajRacunInGoste;

    end
    else begin
      if frmDelitev.DolociDelitevRacuna then
        DokoncajRacunInGoste;
    end;
  end;

  procedure AktivirajVnosPlacila;
  begin
    if PlaciloJeOK then exit;

    KontrolirajChipKart;
    KontrolirajKopalniPlasc;
    frmPlacila.AktivirajPlacilo;
    if SAVA_Tocka_prm then
      PostaviSkupneVrednosti
    else if Bally_prm then begin
      if dmOdjava.tblRacuniSTATUS.AsInteger in [0,4] then
        PostaviPodatkeRacuna;
      PostaviSkupneVrednosti;
    end;

    PostaviGumbe(true);
  end;

  procedure AktivirajNosilecRacuna;
  begin
    frmNosilec.DolociNazivNosilca;
  end;

  function OblikaPlacilaOK : boolean;
  var
    Izbira : Integer;

    function BrezStoritev : boolean;
    begin
      dmSQL.Query('select Count(RACUN_ID) as CNT from RACUN_STORITVE where RACUN_ID='+
                   IntToStr(dmOdjava.tblRacuniRACUN_ID.AsInteger)+' and RACUN_ZAP='+
                   IntToStr(dmOdjava.tblRacuniRACUN_ZAP.AsInteger), 'dbRecepc');
      Result := not ((not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('CNT').AsInteger > 0));
    end;

    function BrezPlacil : boolean;
    begin
      dmSQL.Query('select Count(RACUN_ID) as CNT, sum(ZNESEK) as ZNESEK from RACUNI_PLACILA where RACUN_ID='+
                   IntToStr(dmOdjava.tblRacuniRACUN_ID.AsInteger)+' and RACUN_ZAP='+
                   IntToStr(dmOdjava.tblRacuniRACUN_ZAP.AsInteger), 'dbRecepc');

      if (not dmSQL.Prazno) AND
         (dmSQL.SQL.FieldByName('CNT').AsInteger = 1) and (dmSQL.SQL.FieldByName('ZNESEK').AsInteger = 0) and BrezStoritev then begin
        Result := true;
        dmSQL.Exec('delete RACUNI_PLACILA where RACUN_ID='+IntToStr(dmOdjava.tblRacuniRACUN_ID.AsInteger)+
                            ' and RACUN_ZAP='+IntToStr(dmOdjava.tblRacuniRACUN_ZAP.AsInteger), 'dbRecepc');

      end
      else
        Result := not ((not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('CNT').AsInteger > 0));
    end;

  begin
    Result := false;
    PlaciloJeOK := false;

    if (dmOdjava.tblRacuni['TIP_PLACILO_ID'] <> Null) AND (dmOdjava.AutoOdjava) then
      Result := true

    else if (dmOdjava.tblRacuni['TIP_PLACILO_ID'] <> Null) AND (not BrezPlacil) then begin
      Result := true;

      if BrezStoritev then begin
        Result := false;
        PlaciloJeOK := true;
        MessageDlg(PrevedenTekst('Na raèunu dodaj storitev!'),mtWarning,[mbOk],0);
      end;
    end

    else begin
      if BrezStoritev then begin
        if DDV_prm then
          Izbira := 1 //frmIzbiraBox.Racun_Dobavnica_Izbira
        else
          Izbira := 1;
      end
      else
        Izbira := 0;

      if Izbira in [1,2] then begin
        dmOdjava.tblRacuni['TIP_PLACILO_ID'] := Izbira - 1;
        if dmOdjava.tblRacuniTIP_PLACILO_ID.AsInteger = 0 then begin
          dmOdjava.tblRacuni['PARTNER_ID'] := 0;
          dmOdjava.tblRacuni['ROK_PLACILA'] := null;
        end;
        Result := true;
      end;
    end;
  end;

  function PlacnikOK : boolean;
  begin
    if (Recepcija_prm = 'TERME_MB') then begin
      if (ID_oper<>3) AND
         (dmOdjava.tblRacuniTIP_PLACILO_ID.AsInteger=1) AND
         (dmOdjava.tblRacuniPARTNER_ID.AsInteger=0) AND
         (dmOdjava.tblRacuniDAVCNAST.AsString='') AND
         (dmOdjava.tblRacuniNAZIV_PARTNER.AsString='') then
        Result := false
      else
        Result := true;
    end
    else begin
      if (ID_oper<>3) AND
         (frmNosilec.edtImeGosta_2.Text = '') AND
         (ABS(dmOdjava.tblRacuniZNESEK_RACUNA.AsFloat) > 0.01) AND
         (dmOdjava.tblRacuniTIP_PLACILO_ID.AsInteger=1) AND
         (dmOdjava.tblRacuniPARTNER_ID.AsInteger=0) AND
         (dmOdjava.tblRacuniDAVCNAST.AsString='') AND
         (dmOdjava.tblRacuniNAZIV_PARTNER.AsString='') then
        Result := false
      else
        Result := true;
    end;


    {if (dmOdjava.tblRacuniTIP_PLACILO_ID.AsInteger=1) AND
       (dmOdjava.tblRacuniPARTNER_ID.AsInteger=0) AND
       (dmOdjava.tblRacuniDAVCNASTEVILKA.AsInteger=0) AND
       (dmOdjava.tblRacuniNAZIV_PARTNER.AsString='') then
      Result := false
    else
      Result := true;}
  end;

  function KontrolaZneskaRacuna_OK : boolean;
  var
    ImaPlacila : boolean;
  begin
    if (Round(dmOdjava.tblRacuniZNESEK_RACUNA.AsFloat * 100) / 100 < -0.001) AND (dmOdjava.tblRacuniDATUM_OD.AsDateTime > dmOdjava.tblRacuniDATUM_DO.AsDateTime) then begin {predèasna odjava s predplaèilom}
      dmSQL.Query('select RACUN_ID, max(RACUN_ZAP) max_zap, max(case when FISKALIZACIJA = 1 then RACUN_ZAP end) maxF_zap from RACUNI '+
                  ' where RACUN_ID='+IntToStr(dmOdjava.tblRacuniRACUN_ID.AsInteger) +
                    ' and RACUN_ZAP<>'+IntToStr(dmOdjava.tblRacuniRACUN_ZAP.AsInteger) +
                  ' group by RACUN_ID', 'dbRecepc');
      if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('RACUN_ID').AsInteger = dmOdjava.tblRacuniRACUN_ID.AsInteger) then begin
        if dmSQL.SQL.FieldByName('maxF_zap').Value <> null then
          dmOdjava.tblRacuniSTORNO_RACUN_ZAP.AsInteger := dmSQL.SQL.FieldByName('maxF_zap').AsInteger
        else
          dmOdjava.tblRacuniSTORNO_RACUN_ZAP.AsInteger := dmSQL.SQL.FieldByName('max_zap').AsInteger;
        dmOdjava.tblRacuniSTORNO_RACUN_ID.AsInteger := dmOdjava.tblRacuniRACUN_ID.AsInteger;
      end;
      Result := true;
    end
    else begin

      Result := (not BlokadaMinusVrRac_prm) OR (Round(dmOdjava.tblRacuniZNESEK_RACUNA.AsFloat * 100) / 100 >= -0.001) OR (not PlaciloFiskalOK(ImaPlacila));

      if not Result then
        MessageDlg(PrevedenTekst('Izpis raèuna z negativno vrednostjo ni dovoljen!'),mtError,[mbOk],0);

    end;
  end;

  function KontrolaGlaveRacuna_OK : boolean;
  begin
    Result := true;
    dmSQL.Query('select RACUN_ID, RACUN_ZAP from RACUNI '+
                ' where RACUN_ID='+IntToStr(dmOdjava.tblRacuniRACUN_ID.AsInteger) +
                  ' and RACUN_ZAP='+IntToStr(dmOdjava.tblRacuniRACUN_ZAP.AsInteger), 'dbRecepc');
    if (dmSQL.Prazno) OR (dmSQL.SQL.FieldByName('RACUN_ID').AsInteger <> dmOdjava.tblRacuniRACUN_ID.AsInteger) then
      Result := false;

    if not Result then
      MessageDlg(PrevedenTekst('NAPAKA RAÈUNA! Zapustite raèun in postopek ponovite!'),mtError,[mbOk],0);
  end;

// Igor 07.06.2017 >>
  function KontrolPetSob_OK : boolean;
  begin
    Result := true;
    dmOdjava.BlokadaPetSob := false;

    if BlokadaPetSob_prm then begin

      if dmOdjava.StevSobRacuna > 5 then begin
        Result := MessageDlg('Raèun je sestavljen za '+IntToStr(dmOdjava.StevOsebRacuna)+' oseb in '+
                                                       IntToStr(dmOdjava.StevSobRacuna)+' sob.'  +#13+#13+
                                           'Gostu lahko pripišemo kapljice za najveè 5 sob.'+#13+#13+
                                           'OB ZAKLJUÈKU RAÈUNA SE KAPLICE NE BODO PRIPISALE!'+#13+#13+#13+#13+
                             '                    '+PrevedenTekst('Ali prekinemo raèun?'), mtWarning,[mbYes,mbNo],0)=mrNo;
        dmOdjava.BlokadaPetSob := true;
      end;

{      dmSQL.Query(KonvertSQL.Prevedi_SQL(
                  'select count(distinct PROSTOR_ID) SOB, count(PRIJAVA_ID) OSEB from ('+
                  'select PREMESTITEV.PROSTOR_ID, RACUN_PRIJAVE.PRIJAVA_ID '+
                  'from RACUN_PRIJAVE,PREMESTITEV '+
                  'where RACUN_PRIJAVE.PRIJAVA_ID=PREMESTITEV.PRIJAVA_ID and '+
                        'PREMESTITEV.STATUS='+#39+'A'+#39+' and '+
                        'PREMESTITEV.VRSTA_STORITVE=3 and '+
                        'RACUN_PRIJAVE.RACUN_ID='+IntToStr(dmOdjava.tblRacuniRACUN_ID.AsInteger)+' and '+
                        'RACUN_PRIJAVE.STATUS<>3 '+
                  'union '+
                  'select RACUNI.PROSTOR_ID, RACUNI.PRIJAVA_ID '+
                  'from RACUNI '+
                  'where RACUNI.RACUN_ID='+IntToStr(dmOdjava.tblRacuniRACUN_ID.AsInteger)+
                  ') Tabela'), 'dbRecepc');

      if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('SOB').AsInteger > 5) then begin
        Result := MessageDlg('Raèun je sestavljen za '+IntToStr(dmSQL.SQL.FieldByName('OSEB').AsInteger)+' oseb in '+
                                                                     IntToStr(dmSQL.SQL.FieldByName('SOB').AsInteger)+' sob.'  +#13+#13+
                                           'Gostu lahko pripišemo kapljice za najveè 5 sob.'+#13+#13+
                                           'OB ZAKLJUÈKU RAÈUNA SE KAPLICE NE BODO PRIPISALE!'+#13+#13+#13+#13+
                             '                    '+PrevedenTekst('Ali prekinemo raèun?'), mtWarning,[mbYes,mbNo],0)=mrNo;
        dmOdjava.BlokadaPetSob := true;
      end;   }
    end;
  end;
// Igor 07.06.2017 <<

  function Kontrola_TB_OK : boolean;
  begin
    Result := true;

    if not frmPlacila.Validate_TB_OK then begin
      Result := false;
      MessageDlg('NAPAKA PRI ZAKLJUÈEVANJA TURISTIÈNEGA BONA.'+#13+#13+
                           'PREVERITE ALI JE UPORABNIK PRAVILNO VPISAN V SISTEM.', mtError,[mbOk],0);
//      Result := MessageDlg('NAPAKA PRI ZAKLJUÈEVANJA TURISTIÈNEGA BONA.'+#13+#13+
//                           'Preverite ali je uporabnik pravilno vpisan v sistem.'+#13+#13+#13+#13+
//                           'POTRDI PREKINITEV ZAKLJUÈEK RAÈUNA!', mtError,[mbYes,mbNo],0) =  mrYes;
    end;

  end;

  function KontrolaRacuna_OK : boolean;
  begin
    Result := true;

    if Racun_Avansi_prm then begin
      with dmOdjava do begin

        dmSQL.Query('SELECT count(distinct RS.STORITEV_ID) CNT_S, RP.CNT_P '+
                     ' FROM RACUN_STORITVE RS, '+
                          '(select RACUN_ID,RACUN_ZAP, count(distinct TIP_PLACILO_ID||''/''||PARTNER_ID||''/''||VALUTA_ID) CNT_P from RACUNI_PLACILA '+
                          ' group by RACUN_ID,RACUN_ZAP) RP '+
                    ' WHERE RS.RACUN_ID = RP.RACUN_ID(+) '+
                      ' AND RS.RACUN_ZAP = RP.RACUN_ZAP(+) '+
                      ' AND RS.VRSTA_STORITVE = 5 '+
                      ' AND RS.STORITEV_ID in ('+IntToStr(StorId_Akontac_prm)+','+IntToStr(StorId_AkontacG_prm)+','+IntToStr(StorId_AkontacW_prm)+')'+
                      ' AND RS.RACUN_ID = '+IntToStr(tblRacuniRACUN_ID.AsInteger) +
                      ' AND RS.RACUN_ZAP = '+IntToStr(tblRacuniRACUN_ZAP.AsInteger) +
                    ' group by RP.CNT_P', 'dbRecepc');
         if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('CNT_S').AsInteger > 0) AND (dmSQL.SQL.FieldByName('CNT_P').AsInteger > 1) then begin
           MessageDlg(PrevedenTekst('Raèun s storitvijo PREDLAÈILO je lahko zakljuèen samo z eno vrsto plaèila!'),mtError,[mbOk],0);
           Result := false;
         end;
      end;
    end;

    if Result then
      Result := KontrolaGlaveRacuna_OK;

    if Result then
      Result := KontrolaFisk(dmOdjava.TekociObrat);

    if Result AND FiskalDLL_prm AND FiskalSI_prm then
      Result := KontrolaZneskaRacuna_OK;

    if Result AND FiskalDLL_prm AND FiskalSI_prm then
      Result := PodatkiVKR_OK(false);

    if Result AND SAVA_Tocka_prm AND (dmOdjava.tblRacuni['CRM_ID'] > 0) then
      Result := KontrolPetSob_OK;

    if Result AND TB_prm then
      Result := Kontrola_TB_OK;

    if Result then
      Result := KoncnaKontrolaZneskovnihPopustov;

  end;

var
  Tekst : string;
begin    { IzpisiInZakljuciRacun }
  with dmOdjava do begin

    if (tblRacuni.State = dsEdit) AND (not ReadOnly) then begin

      if not KontrolaRacuna_OK then
        Exit;


      if (TipRacuna <> 0) AND pozor then begin
        if Prevedi_prm then
          OK := SporociloPotrdi('Raèun je meðuraèun. Dali nastavim?')
        else
          OK := SporociloPotrdi('Raèun je vmesni. Nadaljujem?');
      end
      else if (TipRacuna = 0) AND (Hotelski_prosti = 0) AND
              ((Recepcija_prm='PALACE')OR(Recepcija_prm='CATEZ')OR(Recepcija_prm='HIT')OR
               (Recepcija_prm='LARIX')OR(Recepcija_prm='OLIMJE')OR(Recepcija_prm='DELFIN')OR
               (Recepcija_prm='BLED_GHT')OR(Recepcija_prm='ADRIA')) AND pozor then begin
        if Prevedi_prm then
          OK := SporociloPotrdi('Raèun je KONAÈNI in gost èe biti ODJAVLJEN. Dali nastavim?')
        else
          OK := SporociloPotrdi('Raèun je KONÈNI in gost bo ODJAVLJEN. Nadaljujem?');
      end
      else
        OK := true;

      if OK then begin
        if ID_oper=4 then
          DokoncajRacun

        else if tblRacuniDOLG_RACUNA.AsFloat = 0  then begin
          if OblikaPlacilaOK then begin
            if PlacnikOK then
              DokoncajRacun
            else begin
              AktivirajNosilecRacuna;
              if PlacnikOK then
                DokoncajRacun;
            end;
          end
          else
            AktivirajVnosPlacila;
        end

        else begin
          if (TipRacuna = 0) OR BlokadaNPL_Vmesni_prm OR
             ((Recepcija_prm<>'PALACE')AND(Hotelski_prosti <> 0)) OR (Recepcija_prm='HIT')OR(Recepcija_prm='LARIX')OR(Recepcija_prm='CATEZ')OR(Recepcija_prm='DELFIN') then begin
            {SplosnaNapaka('Plaèilo ni zakljuèeno!');}
            AktivirajVnosPlacila;
            if tblRacuniDOLG_RACUNA.AsFloat = 0  then
              IzpisiInZakljuciRacun(Self,ID_oper,false);
          end
          else begin
            if Prevedi_prm then
              Tekst := 'Plaèanje nije zakljuèeno. Dali nastavim?'
            else
              Tekst := 'Plaèilo ni zakljuèeno. Nadaljujem?';
            if SporociloPotrdi(Tekst) then begin
              if OblikaPlacilaOK then begin
                if PlacnikOK then
                  DokoncajRacun
                else begin
                  AktivirajNosilecRacuna;
                  if PlacnikOK then
                    DokoncajRacun;
                end;
              end
              else
                AktivirajVnosPlacila;
            end
            else begin
              AktivirajVnosPlacila;
              if tblRacuniDOLG_RACUNA.AsFloat = 0  then
                IzpisiInZakljuciRacun(Self,ID_oper,false);
            end;
          end;
        end;
      end;
    end
    else begin
      if StornoPlacila AND (tblRacuniSTATUS.AsInteger in [1,2]) then begin  {zakljucek spreminjanje plaèila}
        if tblRacuniDOLG_RACUNA.AsFloat = 0  then begin
          tblRacuni.Post;
          PopraviZap_Status_Proc_stor(tblRacuni['RACUN_ID'],
                                      tblRacuni['RACUN_ZAP'], 99, 0);
          //PopraviTipPlac_stor(tblRacuni['RACUN_ID'],tblRacuni['RACUN_ZAP'], tblRacuniTIP_PLACILO_ID.AsInteger);
          PopraviStatus_plac(tblRacuni['RACUN_ID'],tblRacuni['RACUN_ZAP'], 1);

          if SAVA_Tocka_prm AND (tblRacuni['JeCRM'] = 1) AND (OrgCRM_placilo <> PlaciloRacuna_CRM(tblRacuniRACUN_ID.AsInteger, tblRacuniRACUN_ZAP.AsInteger){tblRacuniTIP_PLACILO_ID.AsInteger}) then
            SpremeniTocke;
        end
        else begin
          SplosnaNapaka('Plaèilo ni zakljuèeno!');
          Exit;
        end;
      end;

      if ID_oper = 1 then begin
        PostaviGumbe(false);
        IzpisiRacun;
        AktivirajMenu;
      end
      else if ID_oper = 2 then begin
        if frmDelitev.DolociDelitevRacuna then begin
          PostaviGumbe(false);
          IzpisiDelitevRacuna(2);
          AktivirajMenu;
        end;
      end;
    end;
  end;
end;

{----------------------------------------------------------------}

function KontrolaKarticnegaPlacila(R1_id,R2_id, Zap : LongInt; storno : boolean) : boolean;
var
  Tekst : string;
  OK, storno_slip : boolean;

  St_Slipa_int : integer;
  TipKartice,St_Slipa,pRRNreferenca,pRRNreferenca_input: String;
  Napitnina : Currency;
begin
  Result := true;
  try
    with dmOdjava do begin
      dmSQL.Query('select RACUN_ID, RACUN_ZAP, STEVILKA_RACUNA_EMA, M_REF, POZICIJA, OSEBA_ID, ZNESEK, NAPITNINA from RACUNI_PLACILA '+
                  ' where coalesce(STEVILKA_RACUNA_EMA,0) <> 0 '+
                    ' and RACUN_ID <> 0 '+
                    ' and REZERVACIJA_ID is null '+
                    ' and RACUN_ID in ('+IntToStr(R1_id)+','+IntToStr(R2_id)+')'+
                    ' and RACUN_ZAP='+IntToStr(Zap), 'dbRecepc');

      if (not dmSQL.Prazno) then begin
        if StornoSlip_prm or (EcrPay_prm and EcrPay_Storno_prm) then begin
          if storno and AliStornoSlip_prm then begin
            if Prevedi_prm then
              Tekst := 'Raèun je zakljuèen s KARTIÈNIM PLAÈILOM. Ali s storniranjem raèuna storniramo tudi slip?'+#13+#13+
                       'Potrdi storniranje slipa!'
            else
              Tekst := 'Raèun je zakljuèen s KARTIÈNIM PLAÈILOM. Ali s storniranjem raèuna storniramo tudi slip?'+#13+#13+
                       'Potrdi storniranje slipa!';
            storno_slip := NapakaPotrdi(PrevedenTekst(Tekst));
            OK := true;
          end
          else begin
            if Prevedi_prm then
              Tekst := 'Raèun je zakljuèen s KARTIÈNIM PLAÈILOM. S storniranjem se stornira tudi slip.'+#13+#13+
                       'Potrdi storniranje raèuna!'
            else
              Tekst := 'Raèun je zakljuèen s KARTIÈNIM PLAÈILOM. S storniranjem se stornira tudi slip.'+#13+#13+
                       'Potrdi storniranje raèuna!';
            storno_slip := NapakaPotrdi(PrevedenTekst(Tekst));
            OK := storno_slip;
          end;
        end
        else begin
          if Prevedi_prm then
            Tekst := 'Raèun je zakljuèen s KARTIÈNIM PLAÈILOM. SLIP JE POTREBNO ROÈNO STORNIRATI NA POS-u!'+#13+#13+
                     'POTRDI PREKINITEV STORNIRANJE RAÈUNA!'
          else
            Tekst := 'Raèun je zakljuèen s KARTIÈNIM PLAÈILOM. SLIP JE POTREBNO ROÈNO STORNIRATI NA POS-u!'+#13+#13+
                     'POTRDI PREKINITEV STORNIRANJE RAÈUNA!';
          storno_slip := false;
          OK := not NapakaPotrdi(PrevedenTekst(Tekst));
        end;

        if storno_slip then begin
          frmOdjava.Enabled := false;
          while (not dmSQL.SQL.Eof) AND OK do begin

            if Obdelaj_SixPay_prm then
              OK := ObdelajStorno_SixPay(dmSQL.SQL.FieldByName('RACUN_ID').AsInteger,
                                         dmSQL.SQL.FieldByName('STEVILKA_RACUNA_EMA').AsInteger,
                                         dmSQL.SQL.FieldByName('ZNESEK').AsFloat+dmSQL.SQL.FieldByName('NAPITNINA').AsFloat, VodilnaValuta_prm,
                                         dmSQL.SQL.FieldByName('OSEBA_ID').AsInteger)

            else if EcrPay_prm then begin
              St_Slipa_int := (dmSQL.SQL.FieldByName('RACUN_ID').AsInteger*100)+dmSQL.SQL.FieldByName('RACUN_ZAP').AsInteger+dmSQL.SQL.FieldByName('POZICIJA').AsInteger;
              pRRNreferenca_input:=dmSQL.SQL.FieldByName('M_REF').AsString;
              OK := ECRtransakcija('10',dmSQL.SQL.FieldByName('ZNESEK').AsFloat+dmSQL.SQL.FieldByName('NAPITNINA').AsFloat,dmSQL.SQL.FieldByName('RACUN_ID').AsInteger,St_Slipa_int,pRRNreferenca_input , 0{;pNapitnina:Currency=0},
                                   TipKartice, St_Slipa,pRRNreferenca, Napitnina);
            end


            else if Obdelaj_ICE_prm then
              OK := ObdelajStorno_ICE(IniDat_ICE_prm, IntToStr(dmSQL.SQL.FieldByName('OBRAT_ID').AsInteger)+' RAC:'+IntToStr(dmSQL.SQL.FieldByName('RACUN_ID').AsInteger),
                                      dmSQL.SQL.FieldByName('STEVILKA_RACUNA_EMA').AsString,
                                      dmSQL.SQL.FieldByName('RACUN_ID').AsInteger,
                                      dmSQL.SQL.FieldByName('ZNESEK').AsFloat, VodilnaValuta_prm,
                                      St_POS_prm, dmSQL.SQL.FieldByName('OSEBA_ID').AsInteger)

            else if Obdelaj_EMA_prm then
              OK := ObdelajStorno_EMA(dmSQL.SQL.FieldByName('STEVILKA_RACUNA_EMA').AsInteger,
                                      dmSQL.SQL.FieldByName('POZICIJA').AsInteger,
                                      dmSQL.SQL.FieldByName('OSEBA_ID').AsInteger,
                                      dmSQL.SQL.FieldByName('ZNESEK').AsFloat);

            dmSQL.SQL.Next;
          end;
          frmOdjava.Enabled := true;
        end;
        Result := OK;
      end;
    end;
  except
  end;
end;

function KontrolaBallyPlacila(R1_id,R2_id, Zap : LongInt) : boolean;
var
  rezultat: Tstatus;
  PrviJe : boolean;

  function JeBallyPlacilo(R,Z : LongInt) : boolean;
  begin
    dmSQL.Query('select Count(RACUN_ID) as CNT from RACUNI_PLACILA '+
                ' where nvl(CMP_GOST_ID,0) <> 0 '+
                  ' and RACUN_ID = '+IntToStr(R) +
                  ' and RACUN_ZAP= '+IntToStr(Z), 'dbRecepc');
    Result := (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('CNT').AsInteger > 0);
  end;

  function JeBallyPopust(R,Z : LongInt) : boolean;
  begin
    dmSQL.Query('select Count(RACUN_ID) as CNT from RACUNI '+
                ' where nvl(CRM_ID,0) <> 0 '+
                  ' and RACUN_ID = '+IntToStr(R) +
                  ' and RACUN_ZAP= '+IntToStr(Z), 'dbRecepc');
    Result := (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('CNT').AsInteger > 0);
  end;

begin
  Result := true;
  PrviJe := false;
//  rezultat := Tstatus.Create;

  if JeBallyPlacilo(R1_id,Zap) OR JeBallyPopust(R1_id,Zap) then begin
    PrviJe := true;
{$IFDEF HIT_GOST}
    rezultat := CancelPOSBill(dmOdjava.BallyUporabniskoIme, BallyLokacija_prm, R1_id*100+Zap);
    dmOdjava.BallyLog(rezultat.zahteva,rezultat.odgovor,rezultat.cas_z,rezultat.cas_o,rezultat.koda_napake,rezultat.napaka_opis,'CancelPOSBill');
{$ENDIF}

    if not rezultat.Napaka then begin
      with dmOdjava do
        dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                         'BALLY - R:'+
                         IntToStr(R1_id)+'/'+
                         IntToStr(Zap)+
                         ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                         ' - '  +ImeGosta_1+
                         ' - CancelPOSBill '+IntToStr(R1_id*100+Zap));
    end
    else begin
      MessageDlg(PrevedenTekst('NAPAKA: ')+rezultat.koda_napake+' '+dmOdjava.get_bally_napaka(rezultat.koda_napake),mtError,[mbOk],0);
      //MessageDlg(PrevedenTekst('NAPAKA: ')+rezultat.Napaka_opis,mtError,[mbOk],0);
      Result := false;

      with dmOdjava do
        dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                         'BALLY - R:'+
                         IntToStr(R1_id)+'/'+
                         IntToStr(Zap)+
                         ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                         ' - '  +ImeGosta_1+
                         ' - CancelPOSBill NAPAKA: '+rezultat.Napaka_opis);
    end;

  end;

  if Result AND (R2_id<>0) AND (JeBallyPlacilo(R2_id,Zap) OR JeBallyPopust(R2_id,Zap)) then begin
{$IFDEF HIT_GOST}
    rezultat := CancelPOSBill(dmOdjava.BallyUporabniskoIme, BallyLokacija_prm, R2_id*100+Zap);
    dmOdjava.BallyLog(rezultat.zahteva,rezultat.odgovor,rezultat.cas_z,rezultat.cas_o,rezultat.koda_napake,rezultat.napaka_opis,'CancelPOSBill');
{$ENDIF}
    if not rezultat.Napaka then begin
      with dmOdjava do
        dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                         'BALLY - R:'+
                         IntToStr(R2_id)+'/'+
                         IntToStr(Zap)+
                         ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                         ' - '  +ImeGosta_1+
                         ' - CancelPOSBill '+IntToStr(R2_id*100+Zap));
    end
    else begin
      if not PrviJe then begin
        MessageDlg(PrevedenTekst('NAPAKA: ')+rezultat.koda_napake+' '+dmOdjava.get_bally_napaka(rezultat.koda_napake),mtError,[mbOk],0);
        //MessageDlg(PrevedenTekst('NAPAKA: ')+rezultat.Napaka_opis,mtError,[mbOk],0);
        Result := false;
      end;

      with dmOdjava do
        dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                         'BALLY - R:'+
                         IntToStr(R2_id)+'/'+
                         IntToStr(Zap)+
                         ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                         ' - '  +ImeGosta_1+
                         ' - CancelPOSBill NAPAKA: '+rezultat.Napaka_opis);
    end;
  end;

//  rezultat.Free;

end;


function PobrisiTekociRacun(Del_gib : boolean) : boolean;
var
  Racun,Zapored,Prijava,Status : Integer;
  PodanBrisi,Brisi : boolean;

  procedure PobrisiStoritevPrijave;
  begin
    with dmOdjava do begin
      BrisiStoritevPrijave(Prijava,
                           sqlStorVRacunuVRSTA_STORITVE.AsInteger,
                           sqlStorVRacunuSTORITEV_ID.AsInteger,
                           sqlStorVRacunuKOLICINA.AsFloat,
                           sqlStorVRacunuCENA_SIT.AsFloat);

      if JeStoritevBon(sqlStorVRacunuVRSTA_STORITVE.AsInteger,sqlStorVRacunuSTORITEV_ID.AsInteger) AND
         (sqlStorVRacunuBON_ID.AsString <> '') then
        BrisiBon(sqlStorVRacunuBON_ID.AsString, sqlStorVRacunuCENA_SIT.AsFloat, 0);

      if Rampe_prm AND (sqlStorVRacunuVRSTA_STORITVE.AsInteger=5) AND JeRampeStoritev(sqlStorVRacunuSTORITEV_ID.AsInteger) AND (sqlStorVRacunuWLAN_ID.AsInteger<>0) then
        dlgPalisada.PobrisiRampe(sqlStorVRacunuWLAN_ID.AsInteger, dmOdjava.TekociObrat,sqlStorVRacunuSTORITEV_ID.AsInteger);

      if WLAN_HotSpot_prm AND (sqlStorVRacunuVRSTA_STORITVE.AsInteger=5) AND (sqlStorVRacunuWLAN_ID.AsInteger<>0) then
          dmWIFI.Sprosti_WIFI_HotSpot(sqlStorVRacunuWLAN_ID.AsInteger);

    end;
  end;


  function BrisiDS : boolean;
  var
    Tekst : string;
  begin
    if not PodanBrisi then begin
      if Prevedi_prm then
        Tekst := 'Dali ostavim u raèunu upisane dodatne usluge?'
      else
        Tekst := 'Ali obdržim v raèunu vpisane storitve?';
      if (dmOdjava.Hotelski_prosti = 2) AND (dmOdjava.tblRacuniSTATUS.AsInteger<>4) then
        Brisi := true
      else
        Brisi := not SporociloPotrdi(Tekst);

      PodanBrisi := true;
    end;

    Result := Brisi;
  end;

  procedure PobrisiStoritveRacuna;
  begin
    if AvansJeRacun_prm then
      with dmOdjava do begin
        sqlStorVRacunu.Close;
        sqlStorVRacunu.paramByName('Rac').AsInteger:=Racun;
        sqlStorVRacunu.paramByName('Zap').AsInteger:=Zapored;
        sqlStorVRacunu.paramByName('VrsOd').AsInteger:=VrstaStor_avans_prm;
        sqlStorVRacunu.paramByName('VrsDo').AsInteger:=VrstaStor_avans_prm;
        sqlStorVRacunu.paramByName('Stat').AsInteger:=99;
        sqlStorVRacunu.Open;

        while not sqlStorVRacunu.Eof do begin

          PobrisiStoritevPrijave;

          sqlStorVRacunu.Next;
        end;
        sqlStorVRacunu.Close;
      end;


    if Del_gib then                  { brisanje storitev iz gibanja }
      with dmOdjava do begin
        sqlStorVRacunu.Close;
        sqlStorVRacunu.paramByName('Rac').AsInteger:=Racun;
        sqlStorVRacunu.paramByName('Zap').AsInteger:=Zapored;
        sqlStorVRacunu.paramByName('VrsOd').AsInteger:=Dodatne;
        sqlStorVRacunu.paramByName('VrsDo').AsInteger:=Gastro;
        sqlStorVRacunu.paramByName('Stat').AsInteger:=99;
        sqlStorVRacunu.Open;

        while not sqlStorVRacunu.Eof do begin

          if (JeStoritevBon(sqlStorVRacunuVRSTA_STORITVE.AsInteger,sqlStorVRacunuSTORITEV_ID.AsInteger) AND (sqlStorVRacunuBON_ID.AsString <> '')) OR
             (WLAN_HotSpot_prm AND (sqlStorVRacunuVRSTA_STORITVE.AsInteger=5) AND (sqlStorVRacunuWLAN_ID.AsInteger<>0)) then
            PobrisiStoritevPrijave

          else if BrisiDS then
            PobrisiStoritevPrijave;

          sqlStorVRacunu.Next;
        end;
        sqlStorVRacunu.Close;
      end;


    dmSQL.Exec('delete RACUN_STORITVE where RACUN_ID='+IntToStr(Racun)+
                                      ' and RACUN_ZAP='+IntToStr(Zapored), 'dbRecepc');

   { dmSQL.Exec('update PREMESTITEV set RACUN_ZAP_PLACILO = null'+
               ' where RACUN_ZAP_PLACILO=99'+
               '  and (PRIJAVA_ID='+IntToStr(Prijava)+
               '    or PRIJAVA_ID in '+
               '(select prijava_id from racun_prijave '+
                'where racun_id='+IntToStr(Racun)+'))','DBRECEPC'); }

    dmSQL.Exec('update PREMESTITEV set RACUN_ZAP_PLACILO = null'+
               ' where RACUN_ZAP_PLACILO=999'+
                 '  and PRIJAVA_ID in '+
                      '(select prijava_id from racun_prijave where racun_id='+IntToStr(Racun)+
                       ' union '+
                       'select distinct prijava_id from racuni where racun_id='+IntToStr(Racun)+')','DBRECEPC');

  end;

  procedure PobrisiPlacilaRacuna;
  begin
    if (not AvansJeRacun_prm) OR AvansJePlacilo_prm then begin    { akontacija }
      with dmOdjava do begin
        sqlAkontacija.Close;
        sqlAkontacija.SQL.Clear;
        sqlAkontacija.SQL.Add('select * from RACUNI_PLACILA '+
                              'where RACUN_ID='+IntToStr(Racun)+
                               ' and RACUN_ZAP='+IntToStr(Zapored)+
                               ' and DATUM_UPDATE is not NULL '+
                               ' and (REZERVACIJA_ID<>0 OR POGODBA_ID<>0)');
        sqlAkontacija.Open;

        while not sqlAkontacija.EOF do begin
          if (sqlAkontacija.FieldByName('PREJEMEK').AsInteger = 1) OR AvansDnevnaBlokada_prm OR
             (sqlAkontacija.FieldByName('RCP_PLACILO_ID').Value <> null) then
            dmSQL.Exec('update RACUNI_PLACILA set RACUN_ID=0,RACUN_ZAP=0'+
                             ',ZNESEK=DEVIZNI_ZNESEK,NETO_ZNESEK=DEVIZNI_NETO_ZNESEK'+
                             ',DATUM_PLAC='+FormatSQLDate(0)+
                             ',POZICIJA='+IntToStr(NovaPozicija_plac(0,0))+
                     ' where RACUN_ID='+IntToStr(Racun)+
                       ' and RACUN_ZAP='+IntToStr(Zapored)+
                       ' and POZICIJA='+IntToStr(sqlAkontacija['POZICIJA']), 'dbRecepc')
          else
            dmSQL.Exec('update RACUNI_PLACILA set RACUN_ID=0,RACUN_ZAP=0,STATUS=0'+
                             ',ZNESEK=DEVIZNI_ZNESEK,NETO_ZNESEK=DEVIZNI_NETO_ZNESEK'+
                             ',DATUM_PLAC='+FormatSQLDate(0)+
                             ',POZICIJA='+IntToStr(NovaPozicija_plac(0,0))+
                     ' where RACUN_ID='+IntToStr(Racun)+
                       ' and RACUN_ZAP='+IntToStr(Zapored)+
                       ' and POZICIJA='+IntToStr(sqlAkontacija['POZICIJA']), 'dbRecepc');

          sqlAkontacija.Next;
        end;
        sqlAkontacija.Close;
      end;
    end;

//Igor TB
    if TB_prm then begin    { storno TB }
      with dmOdjava do begin
        sqlAkontacija.Close;
        sqlAkontacija.SQL.Clear;
        sqlAkontacija.SQL.Add('select RACUNI_PLACILA.TIP_PLACILO_ID, RACUNI_PLACILA.CMP_GOST_ID, RACUNI_PLACILA.STR_MESTO, RACUNI_PLACILA.STEVILKA, RACUNI_PLACILA.ZNESEK '+
                               ' from RACUNI_PLACILA '+
                              ' where RACUNI_PLACILA.TIP_PLACILO_ID in ('+IntToStr(PlaciloTB_prm)+','+IntToStr(PlaciloTB21_prm)+')'+
                                ' and RACUN_ID='+IntToStr(Racun)+
                                ' and RACUN_ZAP='+IntToStr(Zapored));
        sqlAkontacija.Open;

        while not sqlAkontacija.EOF do begin
          if (sqlAkontacija.FieldByName('STEVILKA').AsString <> '') then begin

            frmPlacila.StornoTBon(sqlAkontacija.FieldByName('CMP_GOST_ID').AsInteger,
                                  sqlAkontacija.FieldByName('STR_MESTO').AsInteger,
                                  sqlAkontacija.FieldByName('TIP_PLACILO_ID').AsInteger,
                                  sqlAkontacija.FieldByName('STEVILKA').AsString);

            dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                           'STORNO TB PLAÈILO RAÈUNA - R:'+
                           IntToStr(Racun)+'/'+
                           IntToStr(Zapored)+
                           ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                           ' - '  +ImeGosta_1 + ' - ' +
                           ' TB:'+ sqlAkontacija.FieldByName('STEVILKA').AsString +'  '+
                           FormatFloat('###,###,##0.00',sqlAkontacija.FieldByName('ZNESEK').Value));
          end;

          sqlAkontacija.Next;
        end;
        sqlAkontacija.Close;
      end;
    end;

    if DarilniBonDLL_prm then begin    { darilni bon }
      with dmOdjava do begin
        sqlAkontacija.Close;
        sqlAkontacija.SQL.Clear;
        sqlAkontacija.SQL.Add('select RACUNI_PLACILA.STEVILKA, RACUNI_PLACILA.ZNESEK '+
                               ' from RACUNI_PLACILA, PLACILO '+
                              ' where RACUNI_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID '+
                                ' and PLACILO.METODA = 5 '+
                                ' and RACUN_ID='+IntToStr(Racun)+
                                ' and RACUN_ZAP='+IntToStr(Zapored));
        sqlAkontacija.Open;

        while not sqlAkontacija.EOF do begin
          if (sqlAkontacija.FieldByName('STEVILKA').AsString <> '') then begin

            if not DarilniBonBrezDLL_prm then begin

              if not BonDLL_aktiv then
                BonDLL_aktiv := InitBonDLL;

              Fstorno_korisceno(StrToInt(sqlAkontacija.FieldByName('STEVILKA').AsString), sqlAkontacija.FieldByName('ZNESEK').Value);
            end
            else begin
              BonStorno_korisceno(StrToInt(sqlAkontacija.FieldByName('STEVILKA').AsString), sqlAkontacija.FieldByName('ZNESEK').Value);
            end;

            dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                           'STORNO BON PLAÈILO RAÈUNA - R:'+
                           IntToStr(Racun)+'/'+
                           IntToStr(Zapored)+
                           ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                           ' - '  +ImeGosta_1 + ' - ' +
                           ' BON:'+ sqlAkontacija.FieldByName('STEVILKA').AsString +'  '+
                           FormatFloat('###,###,##0.00',sqlAkontacija.FieldByName('ZNESEK').Value));
          end;

          sqlAkontacija.Next;
        end;
        sqlAkontacija.Close;
      end;
    end;

    if Kuponi_prm then begin    { kupon }
      with dmOdjava do begin
        sqlAkontacija.Close;
        sqlAkontacija.SQL.Clear;
        sqlAkontacija.SQL.Add('select RACUNI_PLACILA.VRSTA_REKLAME, RACUNI_PLACILA.STEVILKA, RACUNI_PLACILA.ZNESEK '+
                               ' from RACUNI_PLACILA, PLACILO '+
                              ' where RACUNI_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID '+
                                ' and PLACILO.METODA = 10 '+
                                ' and RACUN_ID='+IntToStr(Racun)+
                                ' and RACUN_ZAP='+IntToStr(Zapored));
        sqlAkontacija.Open;

        while not sqlAkontacija.EOF do begin
          if (sqlAkontacija.FieldByName('STEVILKA').AsString <> '') then begin

            Storno_KoristiKupon(sqlAkontacija.FieldByName('VRSTA_REKLAME').AsInteger,sqlAkontacija.FieldByName('STEVILKA').AsString, sqlAkontacija.FieldByName('ZNESEK').Value);
            dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                           'STORNO KUPON PLAÈILO RAÈUNA - R:'+
                           IntToStr(Racun)+'/'+
                           IntToStr(Zapored)+
                           ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                           ' - '  +ImeGosta_1 + ' - ' +
                           ' KUPON:'+ sqlAkontacija.FieldByName('STEVILKA').AsString +'  '+
                           FormatFloat('###,###,##0.00',sqlAkontacija.FieldByName('ZNESEK').Value));
          end;

          sqlAkontacija.Next;
        end;
        sqlAkontacija.Close;
      end;
    end;

    if Bon_kartica_prm then begin    { kupon }
      with dmOdjava do begin
        sqlAkontacija.Close;
        sqlAkontacija.SQL.Clear;
        sqlAkontacija.SQL.Add('select RACUNI_PLACILA.VRSTA_REKLAME, RACUNI_PLACILA.STEVILKA, RACUNI_PLACILA.ZNESEK '+
                               ' from RACUNI_PLACILA, PLACILO '+
                              ' where RACUNI_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID '+
                                ' and PLACILO.METODA = 14 '+
                                ' and RACUN_ID='+IntToStr(Racun)+
                                ' and RACUN_ZAP='+IntToStr(Zapored));
        sqlAkontacija.Open;

        while not sqlAkontacija.EOF do begin
          if (sqlAkontacija.FieldByName('STEVILKA').AsString <> '') then begin

            Storno_KoristiBon_kartica(sqlAkontacija.FieldByName('STEVILKA').AsString, sqlAkontacija.FieldByName('ZNESEK').Value);
            dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                           'STORNO BON PLAÈILO RAÈUNA - R:'+
                           IntToStr(Racun)+'/'+
                           IntToStr(Zapored)+
                           ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                           ' - '  +ImeGosta_1 + ' - ' +
                           ' BON:'+ sqlAkontacija.FieldByName('STEVILKA').AsString +'  '+
                           FormatFloat('###,###,##0.00',sqlAkontacija.FieldByName('ZNESEK').Value));
          end;

          sqlAkontacija.Next;
        end;
        sqlAkontacija.Close;
      end;
    end;

    if Dobroimetje_prm then begin    { kupon }
      with dmOdjava do begin
        sqlAkontacija.Close;
        sqlAkontacija.SQL.Clear;
        sqlAkontacija.SQL.Add('select RACUNI_PLACILA.VRSTA_REKLAME, RACUNI_PLACILA.STEVILKA, RACUNI_PLACILA.M_REF, RACUNI_PLACILA.ZNESEK '+
                               ' from RACUNI_PLACILA, PLACILO '+
                              ' where RACUNI_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID '+
                                ' and PLACILO.METODA = 15 '+
                                ' and RACUN_ID='+IntToStr(Racun)+
                                ' and RACUN_ZAP='+IntToStr(Zapored));
        sqlAkontacija.Open;

        while not sqlAkontacija.EOF do begin
          if (sqlAkontacija.FieldByName('STEVILKA').AsString <> '') AND (sqlAkontacija.FieldByName('M_REF').AsString <> '') then begin

            Storno_KoristiDobroimetje(sqlAkontacija.FieldByName('M_REF').AsString, sqlAkontacija.FieldByName('ZNESEK').Value);
            dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                           'STORNO DOBROIMETJE RAÈUNA - R:'+
                           IntToStr(Racun)+'/'+
                           IntToStr(Zapored)+
                           ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                           ' - '  +ImeGosta_1 + ' - ' +
                           ' DOBROIMETJE:'+ sqlAkontacija.FieldByName('STEVILKA').AsString +'  '+
                           FormatFloat('###,###,##0.00',sqlAkontacija.FieldByName('ZNESEK').Value));
          end;

          sqlAkontacija.Next;
        end;
        sqlAkontacija.Close;
      end;
    end;

    if mBillsAktiven_prm then begin    { mBills }
      with dmOdjava do begin
        sqlAkontacija.Close;
        sqlAkontacija.SQL.Clear;
        sqlAkontacija.SQL.Add('select RACUNI_PLACILA.VRSTA_REKLAME, RACUNI_PLACILA.STEVILKA, RACUNI_PLACILA.M_REF, RACUNI_PLACILA.ZNESEK '+
                               ' from RACUNI_PLACILA, PLACILO '+
                              ' where RACUNI_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID '+
                                ' and PLACILO.METODA = 16 '+
                                ' and RACUN_ID='+IntToStr(Racun)+
                                ' and RACUN_ZAP='+IntToStr(Zapored));
        sqlAkontacija.Open;

        while not sqlAkontacija.EOF do begin
          if (sqlAkontacija.FieldByName('STEVILKA').AsString <> '') {AND (sqlAkontacija.FieldByName('M_REF').AsString <> '')} then begin

            mBillsStorno(Racun*100+Zapored,
                         sqlAkontacija.FieldByName('ZNESEK').AsCurrency,
                         sqlAkontacija.FieldByName('STEVILKA').AsString, 'H');
            dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                           'STORNO MBILLS RAÈUNA - R:'+
                           IntToStr(Racun)+'/'+
                           IntToStr(Zapored)+
                           ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                           ' - '  +ImeGosta_1 + ' - ' +
                           ' MBILLS:'+ sqlAkontacija.FieldByName('STEVILKA').AsString +'  '+
                           FormatFloat('###,###,##0.00',sqlAkontacija.FieldByName('ZNESEK').Value));
          end;

          sqlAkontacija.Next;
        end;
        sqlAkontacija.Close;
      end;
    end;


{!!    dmSQL.Exec('update RACUNI_PLACILA set RACUN_ID=0,RACUN_ZAP=0,STATUS=0,'+
                      'DATUM_PLAC='+FormatSQLDate(0)+
               ' where RACUN_ID='+IntToStr(Racun)+
                 ' and RACUN_ZAP='+IntToStr(Zapored)+
                 ' and REZERVACIJA_ID<>0', 'dbRecepc');}

    dmSQL.Exec('delete RACUNI_PLACILA where RACUN_ID<>0 '+
                                      ' and RACUN_ID='+IntToStr(Racun)+
                                      ' and RACUN_ZAP='+IntToStr(Zapored), 'dbRecepc');
  end;

  procedure PobrisiPovezanePrijave;
  begin
    dmSQL.Exec('delete RACUN_PRIJAVE where RACUN_ID='+IntToStr(Racun)+
                                     ' and PRISTOP_ZAP='+IntToStr(99), 'dbRecepc');
    {!! èe je STATUS=99 -- postavi na 1 !!}
  end;

  procedure PreveriRacunInPobrisiVsePovezanePrijave;
  begin
    dmSQL.Exec('delete RACUN_PRIJAVE where RACUN_ID='+IntToStr(Racun)+
               ' and not exists (select null from RACUNI where RACUN_ID='+IntToStr(Racun)+')', 'dbRecepc');

  end;

  procedure PobrisiCelotniRacun;
  begin
    with dmOdjava do begin
      if PrviRacun{Zapored = 0} OR
         (PrvicDeljeni AND (tblRacuni['RACUN_ID']=StRacuna_2))then
        VrniSifro('RACUN_ID', Racun);

      if Del_gib then
        dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                         'PREKINITEV RAÈUNA       - R:'+
                         IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                         IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                         ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                         ' - '  +ImeGosta_1)
      else
        dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                         'BRISANJE ODPRTI RAÈUN   - R:'+
                         IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                         IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                         ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                         ' - '  +ImeGosta_1);

      if tblRacuniPRIJAVA_ID.AsInteger<>0 then
        frmOdjava.SpremeniSeznamGostovTipKartPrijOK(tblRacuniPRIJAVA_ID.AsInteger,
                                                    tblRacuniRACUN_ID.AsInteger,
                                                    tblRacuniTipGosta.AsInteger,
                                                    Date);
      PobrisiStoritveRacuna;
      PobrisiPlacilaRacuna;
      PobrisiPovezanePrijave;

      if Brisi then
        PobrisiOznakePTT(Racun,Zapored);

      if (tblRacuni.State = dsEdit) OR (tblRacuni.State = dsInsert) then
        tblRacuni.Cancel;
      //tblRacuni.Delete;         {!!!!!!!!}
      DeleteRacun(Racun,Zapored);

      PreveriRacunInPobrisiVsePovezanePrijave;
    end;
  end;

  procedure PreveriInPobrisiDS_99(Racun,Zapored : Integer);
  begin
    with dmOdjava,frmOdjava do begin
      sqlStorVRacunu.Close;
      sqlStorVRacunu.paramByName('Rac').AsInteger:=Racun;
      sqlStorVRacunu.paramByName('Zap').AsInteger:=Zapored;
      sqlStorVRacunu.paramByName('VrsOd').AsInteger:=Dodatne;
      sqlStorVRacunu.paramByName('VrsDo').AsInteger:=Gastro;
      sqlStorVRacunu.paramByName('Stat').AsInteger:=99;
      sqlStorVRacunu.Open;

      while not sqlStorVRacunu.Eof do begin

        if {(JeStoritevBon(sqlStorVRacunuVRSTA_STORITVE.AsInteger,sqlStorVRacunuSTORITEV_ID.AsInteger) AND (sqlStorVRacunuBON_ID.AsString <> '')) OR}
           (WLAN_HotSpot_prm AND (sqlStorVRacunuVRSTA_STORITVE.AsInteger=5) AND (sqlStorVRacunuWLAN_ID.AsInteger<>0)) then begin
          PobrisiStoritevPrijave;
          Brisi := true;
          PodanBrisi := true;
        end
        else if BrisiDS then
          PobrisiStoritevPrijave;

        sqlStorVRacunu.Next;
      end;
      sqlStorVRacunu.Close;


      if AvansJeRacun_prm then
        dmSQL.Exec('delete RACUN_STORITVE where RACUN_ID='+IntToStr(Racun)+
                                          ' and RACUN_ZAP='+IntToStr(Zapored)+
                                          ' and VRSTA_STORITVE = 5 '+
                                          ' and STORITEV_ID = '+IntToStr(SifraIzravnavaDDV_prm)+
                                          ' and STATUS=99', 'dbRecepc');

      if Brisi then begin
        dmSQL.Exec('delete RACUN_STORITVE where RACUN_ID='+IntToStr(Racun)+
                                          ' and RACUN_ZAP='+IntToStr(Zapored)+
                                          ' and STATUS=99', 'dbRecepc');

        tblRacuni.Edit;
        IzracunajSkupajStoritve;
        IzracunajSkupajPlacila;
        PostaviSkupneVrednosti;
        tblRacuni.Post;
      end;
    end;
  end;

  function RacunJePrazen(Racun,Zapored : Integer) : boolean;

    function BrezStoritev : boolean;
    begin
      dmSQL.Query('select Count(RACUN_ID) as CNT from RACUN_STORITVE where RACUN_ID='+
                   IntToStr(Racun)+' and RACUN_ZAP='+
                   IntToStr(Zapored), 'dbRecepc');
      Result := not ((not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('CNT').AsInteger > 0));
    end;

    function BrezPlacil : boolean;
    begin
      dmSQL.Query('select Count(RACUN_ID) as CNT from RACUNI_PLACILA where RACUN_ID='+
                   IntToStr(Racun)+' and RACUN_ZAP='+
                   IntToStr(Zapored), 'dbRecepc');
      Result := not ((not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('CNT').AsInteger > 0));
    end;

  begin
    Result := false;

    with dmOdjava do begin
      Result := (tblRacuniZNESEK_RACUNA.AsFloat = 0) AND
                (tblRacuniDOLG_RACUNA.AsFloat = 0) AND
                BrezStoritev AND
                BrezPlacil;
    end;
  end;

var
  Tekst : string;
  JeSpremenjen : boolean;
begin            { PobrisiTekociRacun }
  Result := true;
  with dmOdjava,frmOdjava do begin
    Status := StatusRacuna(tblRacuniRACUN_ID.AsInteger,tblRacuniRACUN_ZAP.AsInteger);
    if (Status = -1) OR   { racun ne obstaja }
       (tblRacuniSTATUS.AsInteger = 0) AND (Status = 0) then begin

      PodanBrisi := false;
      Brisi := false;

      if (Obdelaj_EMA_prm OR Obdelaj_ICE_prm OR Obdelaj_SixPay_prm OR EcrPay_prm) AND (not KontrolaKarticnegaPlacila(StRacuna_1,StRacuna_2,tblRacuni['RACUN_ZAP'],false)) then begin
        Result := false;
        Exit;
      end;

      if Bally_prm AND (not KontrolaBallyPlacila(StRacuna_1,StRacuna_2,tblRacuni['RACUN_ZAP'])) then begin
      { !!!!
        Result := false;
        Exit;}
      end;


      try
        if Deljeni then begin
          if tblRacuni.State = dsEdit then
            tblRacuni.Post;

          { pobrisemo drugi racun }
//          tblRacuni.Bookmark := Bookmark_2;
          LocateRacun(StRacuna_2);
          Racun := tblRacuni['RACUN_ID'];
          Zapored := tblRacuni['RACUN_ZAP'];
          Prijava := tblRacuni['PRIJAVA_ID'];

          PobrisiCelotniRacun;

          { pobrisemo prvi racun }
//          tblRacuni.Bookmark := Bookmark_1;
          LocateRacun(StRacuna_1);
          Racun := tblRacuni['RACUN_ID'];
          Zapored := tblRacuni['RACUN_ZAP'];
          Prijava := tblRacuni['PRIJAVA_ID'];

          PobrisiCelotniRacun;

        end
        else begin
          Racun := tblRacuni['RACUN_ID'];
          Zapored := tblRacuni['RACUN_ZAP'];
          Prijava := tblRacuni['PRIJAVA_ID'];

          PobrisiCelotniRacun;
        end;
      except
        if Prevedi_prm then
          Tekst := 'Greška kot brisanja raèuna.!'
        else
          Tekst := 'Napaka pri brisanju raèuna.!';

        SplosnaNapaka(Tekst);
      end;
    end
    else begin
      if tblRacuniSTATUS.AsInteger = 4 then begin  {prekinitev mirovanja}
        try
          if Deljeni then begin
            JeSpremenjen := tblRacuni.Modified;
            if tblRacuni.State = dsEdit then
              tblRacuni.Post;

            if btnRacun_1.Enabled then begin
//              tblRacuni.Bookmark := Bookmark_1;
              LocateRacun(StRacuna_1);
              Racun := tblRacuni['RACUN_ID'];
              Zapored := tblRacuni['RACUN_ZAP'];
              Prijava := tblRacuni['PRIJAVA_ID'];

              if RacunJePrazen(tblRacuni['RACUN_ID'],tblRacuni['RACUN_ZAP']) then begin
                VrniSifro('RACUN_ID', Racun);
//                tblRacuni.Delete;
                DeleteRacun(Racun,Zapored);
                dmSQL.Exec('delete RACUN_PRIJAVE where RACUN_ID='+IntToStr(Racun), 'dbRecepc');
              end
              else begin
                PreveriInPobrisiDS_99(tblRacuni['RACUN_ID'],tblRacuni['RACUN_ZAP']);
                PopraviStatus_stor(tblRacuni['RACUN_ID'],tblRacuni['RACUN_ZAP'], 1);
                PopraviStatus_plac(tblRacuni['RACUN_ID'],tblRacuni['RACUN_ZAP'], 1);
                if JeSpremenjen AND IzpisMirovanje_prm AND (SporociloPotrdi('Izpis raèuna v mirovanju?')) then
                  PostavitevMirovanje;
              end;
            end;

            if btnRacun_2.Enabled then begin
//              tblRacuni.Bookmark := Bookmark_2;
              LocateRacun(StRacuna_2);
              Racun := tblRacuni['RACUN_ID'];
              Zapored := tblRacuni['RACUN_ZAP'];
              Prijava := tblRacuni['PRIJAVA_ID'];

              if RacunJePrazen(tblRacuni['RACUN_ID'],tblRacuni['RACUN_ZAP']) then begin
                VrniSifro('RACUN_ID', Racun);
//                tblRacuni.Delete;
                DeleteRacun(Racun,Zapored);
                dmSQL.Exec('delete RACUN_PRIJAVE where RACUN_ID='+IntToStr(Racun), 'dbRecepc');
              end
              else begin
                PreveriInPobrisiDS_99(tblRacuni['RACUN_ID'],tblRacuni['RACUN_ZAP']);
                PopraviStatus_stor(tblRacuni['RACUN_ID'],tblRacuni['RACUN_ZAP'], 1);
                PopraviStatus_plac(tblRacuni['RACUN_ID'],tblRacuni['RACUN_ZAP'], 1);
                if JeSpremenjen AND IzpisMirovanje_prm AND (SporociloPotrdi('Izpis raèuna v mirovanju?')) then
                  PostavitevMirovanje;
              end;
            end;

          end
          else begin
            JeSpremenjen := tblRacuni.Modified;
            tblRacuni.Post;
            Racun := tblRacuni['RACUN_ID'];
            Zapored := tblRacuni['RACUN_ZAP'];
            Prijava := tblRacuni['PRIJAVA_ID'];
            PreveriInPobrisiDS_99(tblRacuni['RACUN_ID'],tblRacuni['RACUN_ZAP']);
            PopraviStatus_stor(tblRacuni['RACUN_ID'],tblRacuni['RACUN_ZAP'], 1);
            PopraviStatus_plac(tblRacuni['RACUN_ID'],tblRacuni['RACUN_ZAP'], 1);

            if JeSpremenjen AND IzpisMirovanje_prm AND (SporociloPotrdi('Izpis raèuna v mirovanju?')) then
              PostavitevMirovanje;
          end;
        except
          if Prevedi_prm then
            Tekst := 'Greška kot prekida raèuna.!'
          else
            Tekst := 'Napaka pri prekinitvi raèuna.!';

          SplosnaNapaka(Tekst);
        end;
      end
      else if StornoPlacila AND (tblRacuniSTATUS.AsInteger in [1,2]) then begin  {prekinitev spreminjanje plaèila}
        if tblRacuniDOLG_RACUNA.AsFloat = 0  then begin
          tblRacuni.Post;
          PopraviZap_Status_Proc_stor(tblRacuni['RACUN_ID'],
                                      tblRacuni['RACUN_ZAP'], 99, 0);
          //PopraviTipPlac_stor(tblRacuni['RACUN_ID'],tblRacuni['RACUN_ZAP'], tblRacuniTIP_PLACILO_ID.AsInteger);
          PopraviStatus_plac(tblRacuni['RACUN_ID'],tblRacuni['RACUN_ZAP'], 1);

          if SAVA_Tocka_prm AND (tblRacuni['JeCRM'] = 1) AND (OrgCRM_placilo <> PlaciloRacuna_CRM(tblRacuniRACUN_ID.AsInteger, tblRacuniRACUN_ZAP.AsInteger){tblRacuniTIP_PLACILO_ID.AsInteger}) then
            SpremeniTocke;
        end
        else begin
          SplosnaNapaka('Plaèilo ni zakljuèeno!');
          Result := false;
        end;
      end
      else begin
        tblRacuni.Cancel;
        if Prevedi_prm then
          Tekst := 'RAÈUN NEMA STATUSA "ODPRT". BRISANJE NIJE MOGUÈE!'
        else
          Tekst := 'RAÈUN NI ODPRT. BRISANJE NI MOŽNO!';
        SplosnaNapaka(Tekst);
      end;
    end;
  end;
end;

procedure PrekiniObdelavoRacuna;
begin
  if (dmOdjava.tblRacuni.State = dsEdit) AND
     ((not ReadOnly) OR StornoPlacila) then begin
    if PobrisiTekociRacun(true) then
      AktivirajMenu;
  end
  else
    AktivirajMenu;
end;

{----------------------------------------------------------}

function JeDovoljenPopust(Popust : LongInt) : boolean;
var
  PopustDni,ObdobjeDni : integer;
begin
  Result := true;

  if (CRM_prm AND (Popust in [CRM_PopId_H_prm,CRM_PopId_Z_prm,CRM_PopId_G_prm])) OR
     (SAVA_Tocka_prm AND (Popust in [PopustCRM_id_prm])) then
    Result := false;

  if Result then begin
    try
      dmSQL.Query(KonvertSQL.Prevedi_SQL(
                  'select LETO_OD,STATUS from POPUST where POPUST_ID='+IntToStr(Popust)), 'dbRecepc');
      if (not dmSQL.Prazno) then begin

        Result := dmSQL.SQL.FieldByName('STATUS').AsInteger <> 99;

        if Result AND
         (dmSQL.SQL.FieldByName('LETO_OD').AsInteger<>0) then begin

          PopustDni := dmSQL.SQL.FieldByName('LETO_OD').AsInteger;
          ObdobjeDni := Trunc(dmOdjava.tblRacuniDATUM_DO.AsDateTime) - Trunc(dmOdjava.tblRacuniDATUM_OD.AsDateTime);

          Result := ObdobjeDni >= PopustDni;
        end;
      end;
    except
    end;
  end;
end;

function Popust_OK(Popust : LongInt; var Procent : Double) : boolean;
var
  Stavek : string;
begin
  Result := false;
  Procent := 0;

  try
    if Recepcija_prm='KRKA_ZDR' then
//      Stavek := KonvertSQL.Prevedi_SQL(
//                'select POPUST.POPUST_ID, '+
//                       'case nvl(TIP_GOST_POPUST.ODSTOTEK,0) when 0 then POPUST.ODSTOTEK else TIP_GOST_POPUST.ODSTOTEK end as ODSTOTEK '+
//                 ' from POPUST,TIP_GOST_POPUST '+
//                ' where POPUST.POPUST_ID=TIP_GOST_POPUST.POPUST_ID '+
//                  ' and TIP_GOST_POPUST.TIP_GOST_ID = '+IntToStr(dmOdjava.tblRacuniTipGosta.AsInteger) +
//                  ' and (nvl(TIP_GOST_POPUST.OBRAT_ID,0) = 0 OR '+
//                       ' TIP_GOST_POPUST.OBRAT_ID ='+IntToStr(dmOdjava.TekociObrat) + ')' +
//                  ' and (coalesce(POPUST.PRIV_POP_ID,'''') = '''' OR '+
//                       ' POPUST.PRIV_POP_ID = '''+dmOdjava.tblRacuniStatusGosta.AsString+''') '+
//                  ' and POPUST.POPUST_ID='+IntToStr(Popust))
      Stavek := KonvertSQL.Prevedi_SQL(
                'select POPUST.POPUST_ID, '+
                       'case nvl(TIP_GOST_POPUST.ODSTOTEK,0) when 0 then POPUST.ODSTOTEK else TIP_GOST_POPUST.ODSTOTEK end as ODSTOTEK '+
                 ' from POPUST,TIP_GOST_POPUST '+
                ' where POPUST.POPUST_ID=TIP_GOST_POPUST.POPUST_ID '+
                  ' and (nvl(TIP_GOST_POPUST.OBRAT_ID,0) = 0 OR '+
                       ' TIP_GOST_POPUST.OBRAT_ID ='+IntToStr(dmOdjava.TekociObrat) + ')' +
                  ' and POPUST.POPUST_ID='+IntToStr(Popust))

    else if PopustObrat_prm then
      Stavek := KonvertSQL.Prevedi_SQL(
                'select POPUST_ID, ODSTOTEK from ( '+
                'select 1 ID, POPUST.POPUST_ID,decode(nvl(POPUST_OBRAT.ODSTOTEK,0),0,POPUST.ODSTOTEK,POPUST_OBRAT.ODSTOTEK) ODSTOTEK '+
                 ' from POPUST,POPUST_OBRAT '+
                ' where POPUST.POPUST_ID=POPUST_OBRAT.POPUST_ID '+
                  ' and POPUST_OBRAT.OBRAT_ID='+IntToStr(dmOdjava.TekociObrat) +
                  ' and POPUST.POPUST_ID='+IntToStr(Popust) +
                ' union '+
                'select 0 ID, POPUST.POPUST_ID, POGODBA_POPUSTI.ODSTOTEK '+
                'from POGODBA_POPUSTI,POPUST '+
                'where POGODBA_POPUSTI.POPUST_ID = POPUST.POPUST_ID '+
                 ' and POPUST.VRSTA = ''R'''+
                 ' and POGODBA_POPUSTI.POG_REZ_ID = '+IntToStr(dmOdjava.StPogodbe) +
                 ' and POPUST.POPUST_ID='+IntToStr(Popust) +
                 ' and not exists (select null from POPUST_OBRAT where OBRAT_ID='+IntToStr(dmOdjava.TekociObrat) +
                                                                 ' and POPUST_ID='+IntToStr(Popust) +')' +
                ') '+
                'order by ID ')

//      Stavek := KonvertSQL.Prevedi_SQL(
//                'select POPUST.POPUST_ID,decode(nvl(POPUST_OBRAT.ODSTOTEK,0),0,POPUST.ODSTOTEK,POPUST_OBRAT.ODSTOTEK) ODSTOTEK '+
//                 ' from POPUST,POPUST_OBRAT '+
//                ' where POPUST.POPUST_ID=POPUST_OBRAT.POPUST_ID '+
//                  ' and POPUST_OBRAT.OBRAT_ID='+IntToStr(dmOdjava.TekociObrat) +
//                  ' and POPUST.POPUST_ID='+IntToStr(Popust))

    else
      Stavek := 'select POPUST_ID,ODSTOTEK from POPUST where POPUST_ID='+IntToStr(Popust);

    dmSQL.Query(Stavek, 'dbRecepc');
    Result := (not dmSQL.Prazno) AND
              (dmSQL.SQL.FieldByName('POPUST_ID').AsInteger=Popust);

    if Result then
      Procent := dmSQL.SQL.FieldByName('ODSTOTEK').AsFloat
    else
      Procent := 0;

  except
  end;
end;

procedure TfrmOdjava.DBEditPOPUST_ID_1Enter(Sender: TObject);
begin
  PopustOld := dmOdjava.tblRacuniPOPUST_ID_1.AsInteger;
end;

procedure TfrmOdjava.DBEditPOPUST_ID_2Enter(Sender: TObject);
begin
  PopustOld := dmOdjava.tblRacuniPOPUST_ID_2.AsInteger;
end;

procedure TfrmOdjava.DBEditPOPUST_ID_3Enter(Sender: TObject);
begin
  PopustOld := dmOdjava.tblRacuniPOPUST_ID_3.AsInteger;
end;

procedure TfrmOdjava.DBEditPOPUST_ID_4Enter(Sender: TObject);
begin
  PopustOld := dmOdjava.tblRacuniPOPUST_ID_4.AsInteger;
end;

function NiIzbran(ID, Popust_ID : integer) : boolean;
var
  Tekst : string;
begin
  Result := true;
  with dmOdjava do
    if Popust_ID <> 0 then
      case ID of
        1 : Result := (Popust_ID <> tblRacuniPOPUST_ID_2.AsInteger) AND
                      (Popust_ID <> tblRacuniPOPUST_ID_3.AsInteger) AND
                      (Popust_ID <> tblRacuniPOPUST_ID_4.AsInteger);
        2 : Result := (Popust_ID <> tblRacuniPOPUST_ID_1.AsInteger) AND
                      (Popust_ID <> tblRacuniPOPUST_ID_3.AsInteger) AND
                      (Popust_ID <> tblRacuniPOPUST_ID_4.AsInteger);
        3 : Result := (Popust_ID <> tblRacuniPOPUST_ID_1.AsInteger) AND
                      (Popust_ID <> tblRacuniPOPUST_ID_2.AsInteger) AND
                      (Popust_ID <> tblRacuniPOPUST_ID_4.AsInteger);
        4 : Result := (Popust_ID <> tblRacuniPOPUST_ID_1.AsInteger) AND
                      (Popust_ID <> tblRacuniPOPUST_ID_2.AsInteger) AND
                      (Popust_ID <> tblRacuniPOPUST_ID_3.AsInteger);
      end;

  if not Result then begin
    if BonusSistem_prm AND (Popust_ID=BonusPopust_prm) then begin
      if Prevedi_prm then
        Tekst := 'Popust veš je odabran!'
      else
        Tekst := 'Bonus je že izbran!';
      SplosnaNapaka(Tekst);
    end
    else begin
      if Prevedi_prm then
        Tekst := 'Popust veš je odabran!  Nastavim?'
      else
        Tekst := 'Popust je že izbran!  Nadaljujem?';
      Result := NapakaPotrdi(PrevedenTekst(Tekst));
    end;
  end;
end;

procedure TfrmOdjava.KontrolaPopusta_1(Sender: TObject);
var
  Procent : Double;
begin
  with dmOdjava do
    if (tblRacuni.State = dsEdit) AND (not tblRacuniPOPUST_ID_1.ReadOnly) then begin
      IzvediPreracun(true);
      if tblRacuni['POPUST_ID_1'] <> Null then begin
        if JeDovoljenPopust(tblRacuni['POPUST_ID_1']) AND Popust_OK(tblRacuni['POPUST_ID_1'], Procent) AND NiIzbran(1,tblRacuni['POPUST_ID_1']) then begin

//          if (Procent<>0) OR (PopustOld<>tblRacuniPOPUST_ID_1.AsInteger) then
          if (PopustOld<>tblRacuniPOPUST_ID_1.AsInteger) OR
             ((Procent<>0) and (tblRacuniPROC_POPUST_1.AsFloat<>0)) then
            tblRacuniPROC_POPUST_1.AsFloat := Procent;


          if BonusSistem_prm AND (tblRacuniPOPUST_ID_1.AsInteger=BonusPopust_prm) AND (PopustOld<>tblRacuniPOPUST_ID_1.AsInteger) then
            tblRacuniZNESEK_POPUST_1.AsFloat := ZnesekBonus;

          if ActiveControl <> DBEditPOPUST_ID_1 then
            ActiveControl := DBEditPROC_POP_1;
        end
        else begin
          tblRacuni['POPUST_ID_1'] := Null;
          tblRacuni['PROC_POPUST_1'] := Null;
          tblRacuni['ZNESEK_POPUST_1'] := Null;
//          tblRacuniPROC_POPUST_1.AsFloat := 0;
//          tblRacuniZNESEK_POPUST_1.AsFloat := 0;
          ActiveControl := DBLookupComboBox1;
          DBLookupComboBox1.DropDown;
        end;
      end
      else begin
        tblRacuni['PROC_POPUST_1'] := Null;
        tblRacuni['ZNESEK_POPUST_1'] := Null;
      end;
      IzvediPreracun(true);

      PostaviSkupneVrednosti;
    end;
end;

procedure TfrmOdjava.KontrolaPopusta_2(Sender: TObject);
var
  Procent : Double;
begin
  with dmOdjava do
    if (tblRacuni.State = dsEdit) AND (not tblRacuniPOPUST_ID_2.ReadOnly) then begin
      IzvediPreracun(false);
      if tblRacuni['POPUST_ID_2'] <> Null then begin
        if JeDovoljenPopust(tblRacuni['POPUST_ID_2']) AND Popust_OK(tblRacuni['POPUST_ID_2'], Procent) AND NiIzbran(2,tblRacuni['POPUST_ID_2']) then begin

//          if (Procent<>0) OR (PopustOld<>tblRacuniPOPUST_ID_2.AsInteger) then
          if (PopustOld<>tblRacuniPOPUST_ID_2.AsInteger) OR
             ((Procent<>0) and (tblRacuniPROC_POPUST_2.AsFloat<>0)) then
            tblRacuniPROC_POPUST_2.AsFloat := Procent;

          if BonusSistem_prm AND (tblRacuniPOPUST_ID_2.AsInteger=BonusPopust_prm) AND (PopustOld<>tblRacuniPOPUST_ID_2.AsInteger) then
            tblRacuniZNESEK_POPUST_2.AsFloat := ZnesekBonus;

          if ActiveControl <> DBEditPOPUST_ID_2 then
            ActiveControl := DBEditPROC_POP_2;
        end
        else begin
          tblRacuni['POPUST_ID_2'] := Null;
          tblRacuni['PROC_POPUST_2'] := Null;
          tblRacuni['ZNESEK_POPUST_2'] := Null;
//          tblRacuniPROC_POPUST_2.AsFloat := 0;
//          tblRacuniZNESEK_POPUST_2.AsFloat := 0;
          ActiveControl := DBLookupComboBox2;
          DBLookupComboBox2.DropDown;
        end;
      end
      else begin
        tblRacuni['PROC_POPUST_2'] := Null;
        tblRacuni['ZNESEK_POPUST_2'] := Null;
      end;
      IzvediPreracun(true);

      PostaviSkupneVrednosti;
    end;
end;

procedure TfrmOdjava.KontrolaPopusta_3(Sender: TObject);
var
  Procent : Double;
begin
  with dmOdjava do
    if (tblRacuni.State = dsEdit) AND (not tblRacuniPOPUST_ID_3.ReadOnly) then begin
      IzvediPreracun(false);
      if tblRacuni['POPUST_ID_3'] <> Null then begin
        if JeDovoljenPopust(tblRacuni['POPUST_ID_3']) AND Popust_OK(tblRacuni['POPUST_ID_3'], Procent) AND NiIzbran(3,tblRacuni['POPUST_ID_3']) then begin

//          if (Procent<>0) OR (PopustOld<>tblRacuniPOPUST_ID_3.AsInteger) then
          if (PopustOld<>tblRacuniPOPUST_ID_3.AsInteger) OR
             ((Procent<>0) and (tblRacuniPROC_POPUST_3.AsFloat<>0)) then
            tblRacuniPROC_POPUST_3.AsFloat := Procent;

          if BonusSistem_prm AND (tblRacuniPOPUST_ID_3.AsInteger=BonusPopust_prm) AND (PopustOld<>tblRacuniPOPUST_ID_3.AsInteger) then
            tblRacuniZNESEK_POPUST_3.AsFloat := ZnesekBonus;

          if ActiveControl <> DBEditPOPUST_ID_3 then
            ActiveControl := DBEditPROC_POP_3;
        end
        else begin
          tblRacuni['POPUST_ID_3'] := Null;
          tblRacuni['PROC_POPUST_3'] := Null;
          tblRacuni['ZNESEK_POPUST_3'] := Null;
//          tblRacuniPROC_POPUST_3.AsFloat := 0;
//          tblRacuniZNESEK_POPUST_3.AsFloat := 0;
          ActiveControl := DBLookupComboBox3;
          DBLookupComboBox3.DropDown;
        end;
      end
      else begin
        tblRacuni['PROC_POPUST_3'] := Null;
        tblRacuni['ZNESEK_POPUST_3'] := Null;
      end;
      IzvediPreracun(true);

      PostaviSkupneVrednosti;
    end;
end;

procedure TfrmOdjava.KontrolaPopusta_4(Sender: TObject);
var
  Procent : Double;
begin
  with dmOdjava do
    if (tblRacuni.State = dsEdit) AND (not tblRacuniPOPUST_ID_4.ReadOnly) then begin
      IzvediPreracun(false);
      if tblRacuni['POPUST_ID_4'] <> Null then begin
        if JeDovoljenPopust(tblRacuni['POPUST_ID_4']) AND Popust_OK(tblRacuni['POPUST_ID_4'], Procent) AND NiIzbran(4,tblRacuni['POPUST_ID_4']) then begin

//          if (Procent<>0) OR (PopustOld<>tblRacuniPOPUST_ID_4.AsInteger) then
          if (PopustOld<>tblRacuniPOPUST_ID_4.AsInteger) OR
             ((Procent<>0) and (tblRacuniPROC_POPUST_4.AsFloat<>0)) then
            tblRacuniPROC_POPUST_4.AsFloat := Procent;

          if BonusSistem_prm AND (tblRacuniPOPUST_ID_4.AsInteger=BonusPopust_prm) AND (PopustOld<>tblRacuniPOPUST_ID_4.AsInteger) then
            tblRacuniZNESEK_POPUST_4.AsFloat := ZnesekBonus;

          if ActiveControl <> DBEditPOPUST_ID_4 then
            ActiveControl := DBEditPROC_POP_4;
        end
        else begin
          tblRacuni['POPUST_ID_4'] := Null;
          tblRacuni['PROC_POPUST_4'] := Null;
          tblRacuni['ZNESEK_POPUST_4'] := Null;
//          tblRacuniPROC_POPUST_4.AsFloat := 0;
//          tblRacuniZNESEK_POPUST_4.AsFloat := 0;
          ActiveControl := DBLookupComboBox4;
          DBLookupComboBox4.DropDown;
        end;
      end
      else begin
        tblRacuni['PROC_POPUST_4'] := Null;
        tblRacuni['ZNESEK_POPUST_4'] := Null;
      end;
      IzvediPreracun(true);

      PostaviSkupneVrednosti;
    end;
end;

function TfrmOdjava.MaxProcentOK(Status : integer) : boolean;
var
  SumProc,MaxPop : Double;
  Tekst : string;
begin
  Result := true;

  with dmOdjava do
    if Recepcija_prm='KRKA_ZDR' then begin
      SumProc := 0;
      MaxPop := 0;

      dmSQL.Query('select MAXPOP_H, MAXPOP_D, MAXPOP_Z '+
                  'from TIP_GOST '+
                  'where TIP_GOST_ID='+IntToStr(tblRacuniTipGosta.AsInteger), 'dbRecepc');
      if (not dmSQL.Prazno) then begin
        case Status of
          3           : MaxPop := dmSQL.SQL.FieldByName('MAXPOP_H').AsFloat;
          5,8,9,11,12 : MaxPop := dmSQL.SQL.FieldByName('MAXPOP_D').AsFloat;
          6           : MaxPop := dmSQL.SQL.FieldByName('MAXPOP_Z').AsFloat;
          else          MaxPop := 100;
        end;
      end;

      if (tblRacuni['POPUST_ID_1'] <> Null) AND (tblRacuniStatusPopusta_1.AsInteger = Status) then
        SumProc := SumProc + tblRacuniPROC_POPUST_1.AsFloat;

      if (tblRacuni['POPUST_ID_2'] <> Null) AND (tblRacuniStatusPopusta_2.AsInteger = Status) then
        SumProc := SumProc + tblRacuniPROC_POPUST_2.AsFloat;

      if (tblRacuni['POPUST_ID_3'] <> Null) AND (tblRacuniStatusPopusta_3.AsInteger = Status) then
        SumProc := SumProc + tblRacuniPROC_POPUST_3.AsFloat;

      if (tblRacuni['POPUST_ID_4'] <> Null) AND (tblRacuniStatusPopusta_4.AsInteger = Status) then
        SumProc := SumProc + tblRacuniPROC_POPUST_4.AsFloat;

      Result := SumProc <= MaxPop;

      if not Result then begin
        case Status of
          3           : Tekst := 'Presegli ste popust na hotelske storitve!  (Maksimalni popust je '+FormatFloat('##,###,##0.00',MaxPop)+' %)';
          5,8,9,11,12 : Tekst := 'Presegli ste popust na dodatne storitve!  (Maksimalni popust je '+FormatFloat('##,###,##0.00',MaxPop)+' %)';
          6           : Tekst := 'Presegli ste popust na zdravstvene storitve!  (Maksimalni popust je '+FormatFloat('##,###,##0.00',MaxPop)+' %)';
          else          Tekst := 'Presegli ste maksimalni popust!  (Maksimalni popust je '+FormatFloat('##,###,##0.00',MaxPop)+' %)';
        end;

        SplosnaNapaka(Tekst);
      end;
    end;
end;

procedure TfrmOdjava.KontrolaProcenta_1(Sender: TObject);
var
  Procent : Double;
begin
  with dmOdjava do
    if (tblRacuni.State = dsEdit) AND (not tblRacuniPOPUST_ID_1.ReadOnly) then begin
      IzvediPreracun(false);
      if tblRacuni['POPUST_ID_1'] <> Null then begin
        if Popust_OK(tblRacuni['POPUST_ID_1'], Procent) then begin

          if (Procent<>0) AND
             (tblRacuniPROC_POPUST_1.Value <> 0) AND
             (tblRacuniPROC_POPUST_1.Value <> Procent) then
            tblRacuniPROC_POPUST_1.AsFloat := Procent;

          if BonusSistem_prm AND (tblRacuniPOPUST_ID_1.AsInteger=BonusPopust_prm) then
            tblRacuniPROC_POPUST_1.AsFloat := 0;

          if not MaxProcentOK(tblRacuniStatusPopusta_1.AsInteger) then begin
            tblRacuniPROC_POPUST_1.AsFloat := 0;
            ActiveControl := DBEditPROC_POP_1;
          end
          else if OmejitevPopustProc_Znesek_prm and (tblRacuniPROC_POPUST_1.AsFloat<>0) and (tblRacuniZNESEK_POPUST_1.AsFloat<>0) then begin
            tblRacuniPROC_POPUST_1.AsFloat := 0;
            ActiveControl := DBEditPROC_POP_1;
          end;

        end
        else begin
          ActiveControl := DBLookupComboBox1;
          DBLookupComboBox1.DropDown;
        end;
      end
      else begin
        tblRacuni['PROC_POPUST_1'] := Null;
        tblRacuni['ZNESEK_POPUST_1'] := Null;
      end;
      IzvediPreracun(true);

      PostaviSkupneVrednosti;
    end;
end;

procedure TfrmOdjava.KontrolaProcenta_2(Sender: TObject);
var
  Procent : Double;
begin
  with dmOdjava do
    if (tblRacuni.State = dsEdit) AND (not tblRacuniPOPUST_ID_2.ReadOnly) then begin
      IzvediPreracun(false);
      if tblRacuni['POPUST_ID_2'] <> Null then begin
        if Popust_OK(tblRacuni['POPUST_ID_2'], Procent) then begin

          if (Procent<>0) AND
             (tblRacuniPROC_POPUST_2.Value <> 0) AND
             (tblRacuniPROC_POPUST_2.Value <> Procent) then
            tblRacuniPROC_POPUST_2.AsFloat := Procent;

          if BonusSistem_prm AND (tblRacuniPOPUST_ID_2.AsInteger=BonusPopust_prm) then
            tblRacuniPROC_POPUST_2.AsFloat := 0;

          if not MaxProcentOK(tblRacuniStatusPopusta_2.AsInteger) then begin
            tblRacuniPROC_POPUST_2.AsFloat := 0;
            ActiveControl := DBEditPROC_POP_2;
          end
          else if OmejitevPopustProc_Znesek_prm and (tblRacuniPROC_POPUST_2.AsFloat<>0) and (tblRacuniZNESEK_POPUST_2.AsFloat<>0) then begin
            tblRacuniPROC_POPUST_2.AsFloat := 0;
            ActiveControl := DBEditPROC_POP_2;
          end;

        end
        else begin
          ActiveControl := DBLookupComboBox2;
          DBLookupComboBox2.DropDown;
        end;
      end
      else begin
        tblRacuni['PROC_POPUST_2'] := Null;
        tblRacuni['ZNESEK_POPUST_2'] := Null;
      end;
      IzvediPreracun(true);

      PostaviSkupneVrednosti;
    end;
end;

procedure TfrmOdjava.KontrolaProcenta_3(Sender: TObject);
var
  Procent : Double;
begin
  with dmOdjava do
    if (tblRacuni.State = dsEdit) AND (not tblRacuniPOPUST_ID_3.ReadOnly) then begin
      IzvediPreracun(false);
      if tblRacuni['POPUST_ID_3'] <> Null then begin
        if Popust_OK(tblRacuni['POPUST_ID_3'], Procent) then begin

          if (Procent<>0) AND
             (tblRacuniPROC_POPUST_3.Value <> 0) AND
             (tblRacuniPROC_POPUST_3.Value <> Procent) then
            tblRacuniPROC_POPUST_3.AsFloat := Procent;

          if BonusSistem_prm AND (tblRacuniPOPUST_ID_3.AsInteger=BonusPopust_prm) then
            tblRacuniPROC_POPUST_3.AsFloat := 0;

          if not MaxProcentOK(tblRacuniStatusPopusta_3.AsInteger) then begin
            tblRacuniPROC_POPUST_3.AsFloat := 0;
            ActiveControl := DBEditPROC_POP_3;
          end
          else if OmejitevPopustProc_Znesek_prm and (tblRacuniPROC_POPUST_3.AsFloat<>0) and (tblRacuniZNESEK_POPUST_3.AsFloat<>0) then begin
            tblRacuniPROC_POPUST_3.AsFloat := 0;
            ActiveControl := DBEditPROC_POP_3;
          end;

        end
        else begin
          ActiveControl := DBLookupComboBox3;
          DBLookupComboBox3.DropDown;
        end;
      end
      else begin
        tblRacuni['PROC_POPUST_3'] := Null;
        tblRacuni['ZNESEK_POPUST_3'] := Null;
      end;
      IzvediPreracun(true);

      PostaviSkupneVrednosti;
    end;
end;

procedure TfrmOdjava.KontrolaProcenta_4(Sender: TObject);
var
  Procent : Double;
begin
  with dmOdjava do
    if (tblRacuni.State = dsEdit) AND (not tblRacuniPOPUST_ID_4.ReadOnly) then begin
      IzvediPreracun(false);
      if tblRacuni['POPUST_ID_4'] <> Null then begin
        if Popust_OK(tblRacuni['POPUST_ID_4'], Procent) then begin

          if (Procent<>0) AND
             (tblRacuniPROC_POPUST_4.Value <> 0) AND
             (tblRacuniPROC_POPUST_4.Value <> Procent) then
            tblRacuniPROC_POPUST_4.AsFloat := Procent;

          if BonusSistem_prm AND (tblRacuniPOPUST_ID_4.AsInteger=BonusPopust_prm) then
            tblRacuniPROC_POPUST_4.AsFloat := 0;

          if not MaxProcentOK(tblRacuniStatusPopusta_4.AsInteger) then begin
            tblRacuniPROC_POPUST_4.AsFloat := 0;
            ActiveControl := DBEditPROC_POP_4;
          end
          else if OmejitevPopustProc_Znesek_prm and (tblRacuniPROC_POPUST_4.AsFloat<>0) and (tblRacuniZNESEK_POPUST_4.AsFloat<>0) then begin
            tblRacuniPROC_POPUST_4.AsFloat := 0;
            ActiveControl := DBEditPROC_POP_4;
          end;

        end
        else begin
          ActiveControl := DBLookupComboBox4;
          DBLookupComboBox4.DropDown;
        end;
      end
      else begin
        tblRacuni['PROC_POPUST_4'] := Null;
        tblRacuni['ZNESEK_POPUST_4'] := Null;
      end;
      IzvediPreracun(true);

      PostaviSkupneVrednosti;
    end;
end;

function TfrmOdjava.ZneskovniPopustOK(Vrsta : Integer; Pozor : boolean) : boolean;
var VrstaStr,Tekst : string;
begin
  Result := false;
  with dmOdjava do begin
    if Vrsta = Zdr_stor then
      VrstaStr := '(6,7)'
//      VrstaStr := '(6,7,11,12)'
//    else if Vrsta in [11,12] then
//      VrstaStr := '(11,12)'
    else if Vrsta = 98 then
      VrstaStr := '(3,5,6,7,8)'
    else
      VrstaStr := '('+IntToStr(Vrsta)+')';

    dmSQL.Query(KonvertSQL.Prevedi_SQL(
                'select nvl(STORITEV.POPUST_VRSTA,STORITEV.VRSTA_STORITVE) POPUST_VRSTA '+
                 ' from RACUN_STORITVE,STORITEV '+
                 'where nvl(STORITEV.NI_POPUST,0) <> 1 '+
                  ' and RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE '+
                  ' and RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID '+
                  ' and RACUN_STORITVE.RACUN_ID='+IntToStr(tblRacuniRACUN_ID.AsInteger)+
                  ' and RACUN_STORITVE.RACUN_ZAP='+IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                  ' and nvl(STORITEV.POPUST_VRSTA,STORITEV.VRSTA_STORITVE) in '+VrstaStr), 'dbRecepc');

    Result := (not dmSQL.Prazno);{ AND
              (dmSQL.SQL.FieldByName('POPUST_VRSTA').AsInteger=Vrsta);}
  end;

  if (not Result) AND Pozor then begin
    if Prevedi_prm then
      Tekst := 'Na raèunu nema pravih usluga (noèenja...)!'
    else
      Tekst := 'Na raèunu ni ustreznih storitev!';

    SplosnaNapaka(Tekst);
  end;
end;

procedure TfrmOdjava.KontrolaZnesekPop_1(Sender: TObject);
begin
  with dmOdjava do
    if (tblRacuni.State = dsEdit) AND (not tblRacuniPOPUST_ID_1.ReadOnly) then begin
      IzvediPreracun(false);
      if (tblRacuni['POPUST_ID_1'] = Null) OR
         ((tblRacuni['ZNESEK_POPUST_1'] <> Null) AND (not ZneskovniPopustOK(tblRacuniStatusPopusta_1.AsInteger,true))) then
        tblRacuni['ZNESEK_POPUST_1'] := Null;

      if BonusSistem_prm AND (tblRacuniZNESEK_POPUST_1.AsFloat<>0) AND (tblRacuniPOPUST_ID_1.AsInteger=BonusPopust_prm) AND (tblRacuniZNESEK_POPUST_1.AsFloat>ZnesekBonus) then begin
        SplosnaNapaka('Presegli ste vrednost bonusa!');
        tblRacuniZNESEK_POPUST_1.AsFloat := ZnesekBonus;
        ActiveControl := DBEditZNES_POP_1;
      end
      else if OmejitevPopustProc_Znesek_prm and (tblRacuniPROC_POPUST_1.AsFloat<>0) and (tblRacuniZNESEK_POPUST_1.AsFloat<>0) then begin
        tblRacuni['ZNESEK_POPUST_1'] := Null;
        ActiveControl := DBEditZNES_POP_1;
      end;

      IzvediPreracun(true);

      PostaviSkupneVrednosti;
    end;
end;

procedure TfrmOdjava.KontrolaZnesekPop_2(Sender: TObject);
begin
  with dmOdjava do
    if (tblRacuni.State = dsEdit) AND (not tblRacuniPOPUST_ID_2.ReadOnly) then begin
      IzvediPreracun(false);
      if (tblRacuni['POPUST_ID_2'] = Null) OR
         ((tblRacuni['ZNESEK_POPUST_2'] <> Null) AND (not ZneskovniPopustOK(tblRacuniStatusPopusta_2.AsInteger,true))) then
        tblRacuni['ZNESEK_POPUST_2'] := Null;

      if BonusSistem_prm AND (tblRacuniZNESEK_POPUST_2.AsFloat<>0) AND (tblRacuniPOPUST_ID_2.AsInteger=BonusPopust_prm) AND (tblRacuniZNESEK_POPUST_2.AsFloat>ZnesekBonus) then begin
        SplosnaNapaka('Presegli ste vrednost bonusa!');
        tblRacuniZNESEK_POPUST_2.AsFloat := ZnesekBonus;
        ActiveControl := DBEditZNES_POP_2;
      end
      else if OmejitevPopustProc_Znesek_prm and (tblRacuniPROC_POPUST_2.AsFloat<>0) and (tblRacuniZNESEK_POPUST_2.AsFloat<>0) then begin
        tblRacuni['ZNESEK_POPUST_2'] := Null;
        ActiveControl := DBEditZNES_POP_2;
      end;

      IzvediPreracun(true);

      PostaviSkupneVrednosti;
    end;
end;

procedure TfrmOdjava.KontrolaZnesekPop_3(Sender: TObject);
begin
  with dmOdjava do
    if (tblRacuni.State = dsEdit) AND (not tblRacuniPOPUST_ID_3.ReadOnly) then begin
      IzvediPreracun(false);
      if (tblRacuni['POPUST_ID_3'] = Null) OR
         ((tblRacuni['ZNESEK_POPUST_3'] <> Null) AND (not ZneskovniPopustOK(tblRacuniStatusPopusta_3.AsInteger,true))) then
        tblRacuni['ZNESEK_POPUST_3'] := Null;

      if BonusSistem_prm AND (tblRacuniZNESEK_POPUST_3.AsFloat<>0) AND (tblRacuniPOPUST_ID_3.AsInteger=BonusPopust_prm) AND (tblRacuniZNESEK_POPUST_3.AsFloat>ZnesekBonus) then begin
        SplosnaNapaka('Presegli ste vrednost bonusa!');
        tblRacuniZNESEK_POPUST_3.AsFloat := ZnesekBonus;
        ActiveControl := DBEditZNES_POP_3;
      end
      else if OmejitevPopustProc_Znesek_prm and (tblRacuniPROC_POPUST_3.AsFloat<>0) and (tblRacuniZNESEK_POPUST_3.AsFloat<>0) then begin
        tblRacuni['ZNESEK_POPUST_3'] := Null;
        ActiveControl := DBEditZNES_POP_3;
      end;

      IzvediPreracun(true);

      PostaviSkupneVrednosti;
    end;
end;

procedure TfrmOdjava.KontrolaZnesekPop_4(Sender: TObject);
begin
  with dmOdjava do
    if (tblRacuni.State = dsEdit) AND (not tblRacuniPOPUST_ID_4.ReadOnly) then begin
      IzvediPreracun(false);
      if (tblRacuni['POPUST_ID_4'] = Null) OR
         ((tblRacuni['ZNESEK_POPUST_4'] <> Null) AND (not ZneskovniPopustOK(tblRacuniStatusPopusta_4.AsInteger,true))) then
        tblRacuni['ZNESEK_POPUST_4'] := Null;

      if BonusSistem_prm AND (tblRacuniZNESEK_POPUST_4.AsFloat<>0) AND (tblRacuniPOPUST_ID_4.AsInteger=BonusPopust_prm) AND (tblRacuniZNESEK_POPUST_4.AsFloat>ZnesekBonus) then begin
        SplosnaNapaka('Presegli ste vrednost bonusa!');
        tblRacuniZNESEK_POPUST_4.AsFloat := ZnesekBonus;
        ActiveControl := DBEditZNES_POP_4;
      end
      else if OmejitevPopustProc_Znesek_prm and (tblRacuniPROC_POPUST_4.AsFloat<>0) and (tblRacuniZNESEK_POPUST_4.AsFloat<>0) then begin
        tblRacuni['ZNESEK_POPUST_4'] := Null;
        ActiveControl := DBEditZNES_POP_4;
      end;

      IzvediPreracun(true);

      PostaviSkupneVrednosti;
    end;
end;

procedure TfrmOdjava.KontrolaZneskovnihPopustov;
begin
  with dmOdjava do begin
    IzvediPreracun(false);
    if (tblRacuni['ZNESEK_POPUST_1'] <> Null) AND (not tblRacuniPOPUST_ID_1.ReadOnly) AND
       (not ZneskovniPopustOK(tblRacuniStatusPopusta_1.AsInteger,false)) then
        tblRacuni['ZNESEK_POPUST_1'] := Null;

    if (tblRacuni['ZNESEK_POPUST_2'] <> Null) AND (not tblRacuniPOPUST_ID_2.ReadOnly) AND
       (not ZneskovniPopustOK(tblRacuniStatusPopusta_2.AsInteger,false)) then
      tblRacuni['ZNESEK_POPUST_2'] := Null;

    if (tblRacuni['ZNESEK_POPUST_3'] <> Null) AND (not tblRacuniPOPUST_ID_3.ReadOnly) AND
       (not ZneskovniPopustOK(tblRacuniStatusPopusta_3.AsInteger,false)) then
      tblRacuni['ZNESEK_POPUST_3'] := Null;

    if (tblRacuni['ZNESEK_POPUST_4'] <> Null) AND (not tblRacuniPOPUST_ID_4.ReadOnly) AND
       (not ZneskovniPopustOK(tblRacuniStatusPopusta_4.AsInteger,false)) then
      tblRacuni['ZNESEK_POPUST_4'] := Null;

    IzvediPreracun(true);
  end;
end;

function TfrmOdjava.KoncnaKontrolaZneskovnihPopustov : boolean;
begin
  with dmOdjava do begin
    Result := true;
    IzvediPreracun(false);
    if (tblRacuni['ZNESEK_POPUST_1'] <> Null) AND
       (not ZneskovniPopustOK(tblRacuniStatusPopusta_1.AsInteger,false)) then
      Result := false;

    if Result and
       (tblRacuni['ZNESEK_POPUST_2'] <> Null) AND
       (not ZneskovniPopustOK(tblRacuniStatusPopusta_2.AsInteger,false)) then
      Result := false;

    if Result and
       (tblRacuni['ZNESEK_POPUST_3'] <> Null) AND (not tblRacuniPOPUST_ID_3.ReadOnly) AND
       (not ZneskovniPopustOK(tblRacuniStatusPopusta_3.AsInteger,false)) then
      Result := false;

    if Result and
       (tblRacuni['ZNESEK_POPUST_4'] <> Null) AND (not tblRacuniPOPUST_ID_4.ReadOnly) AND
       (not ZneskovniPopustOK(tblRacuniStatusPopusta_4.AsInteger,false)) then
      Result := false;

    IzvediPreracun(true);
    if not Result then begin
      Result := (MessageDlg(PrevedenTekst('Za izbrani popust na raèunu ni ustreznih storitev! Popravi vsebino raèuna! '),mtConfirmation,[mbYes,mbNo],0) = mrNo);
    end;
  end;
end;

{----------------------------------------------------------}

procedure SpreminjanjeStoritve;
var
  Pozicija, S_id_old, ValutaStor_id : integer;
  Osn_cena : Double;
  Cena_old,Kolicina_old : Double;
  Cena_new,Kolicina_new : Double;
  JeNova : boolean;

  procedure ObdelajRazbitje;
  var
    Pozic,PremestitevId : integer;
    kol,cen, kol_new,cen_new, kol_ost,cen_ost : string;
  begin
    with dmOdjava do begin

      str(Kolicina_old:13:2,kol);
      str(Cena_old:16:5,cen);

      str(Kolicina_new:13:2,kol_new);
      str(Cena_new:16:5,cen_new);

      str(-Kolicina_new:13:2,kol_ost);
      str(Cena_old-Cena_new:16:5,cen_ost);

      dmSQL.Query('select Max(PREMESTITEV_ID) as PREM_ID from PREMESTITEV '+
                   'where KOLICINA='+kol+
                    ' and CENA_SIT='+cen+
                    ' and VRSTA_STORITVE='+IntToStr(tblRacuni_stor['VRSTA_STORITVE'])+
                    ' and STORITEV_ID='+IntToStr(tblRacuni_stor['STORITEV_ID'])+
                    ' and PRIJAVA_ID='+IntToStr(tblRacuni['PRIJAVA_ID']), 'dbRecepc');
      if (not dmSQL.Prazno) then begin
        PremestitevId := dmSQL.SQL.FieldByName('PREM_ID').AsInteger;

        Pozic := NovaPozicija_gib(0);

        dmSQL.Exec('insert into PREMESTITEV '+
                     '(PRIJAVA_ID,PREMESTITEV_ID,OBRAT_ID,STATUS,PRIJAVLJEN,IZPIS_DANE,NAC_OBR_STORITEV,'+
                      'DAT_ZAC,DAT_KON,VRSTA_PROSTORA,VRSTA_STORITVE,STORITEV_ID,CENIK_AI,'+
                      'KOLICINA,VALUTA_ID,CENA_SIT,CENA_VLT,OSEBA_ID,RECEPTOR_ID) '+
                     '(select '+IntToStr(0)+','+IntToStr(Pozic)+',OBRAT_ID,STATUS,PRIJAVLJEN,IZPIS_DANE,NAC_OBR_STORITEV,'+
                      'DAT_ZAC,'+FormatSQLDateTime(Now)+',VRSTA_PROSTORA,VRSTA_STORITVE,STORITEV_ID,CENIK_AI,'+
                      kol_ost+',VALUTA_ID,'+cen_ost+',CENA_VLT,OSEBA_ID,RECEPTOR_ID '+
                      ' from PREMESTITEV '+
                      ' where PRIJAVA_ID='+IntToStr(tblRacuni['PRIJAVA_ID'])+
                        ' and PREMESTITEV_ID='+IntToStr(PremestitevId)+')', 'dbRecepc');

        dmSQL.Exec('update PREMESTITEV set KOLICINA = '+ kol_new +
                                        ', CENA_SIT = '+ cen_new +
                                     ' where PRIJAVA_ID='+IntToStr(tblRacuni['PRIJAVA_ID'])+
                                       ' and PREMESTITEV_ID='+IntToStr(PremestitevId), 'dbRecepc');
      end;
    end;
  end;

  procedure ObdelajStoritevV_morovanju;
  var
    dmSQL1:TdmSql;

    procedure VstaviNoviZapis;
    var
      Pozic,Cen_AI : Integer;
      c_sit,c_vlt,kol,proc : string;
      SM,SM_id, Tarifa : integer;
      Cena_SIT,Cena_VLT,Procent,Koliko : Double;
    begin
      with dmOdjava,frmOdjava do begin
        PodajTarifoInProcentStoritve(dmSQL1.SQL.FieldByName('VRSTA_STORITVE').AsInteger,
                                     dmSQL1.SQL.FieldByName('STORITEV_ID').AsInteger,
                                     Tarifa, Procent);

        PostaviStrMestoStoritve(tblRacuniOBRAT_ID.AsInteger,
                                dmSQL1.SQL.FieldByName('VRSTA_STORITVE').AsInteger,
                                dmSQL1.SQL.FieldByName('STORITEV_ID').AsInteger, SM);
        if SM<>0 then
          SM_id := SM
        else
          SM_id := tblRacuniOBRAT_ID.AsInteger;


        if ValutaStor_id<>VodilnaValuta_prm then begin
          Cena_VLT := dmSQL1.SQL.FieldByName('CENA').AsFloat;
          Cena_SIT := Tolarska_Cena(Cena_VLT,ValutaStor_id);
        end
        else begin
          Cena_SIT := dmSQL1.SQL.FieldByName('CENA').AsFloat;
          Cena_VLT := 0;
        end;

        if DeviznaCena AND (Cena_SIT <> 0) AND (Valuta_id_osn <> 0) then begin
          Cena_VLT := Devizna_Cena(Cena_SIT, Valuta_id_osn);
        end;


        Koliko := Trunc(tblRacuni_storKOLICINA.AsFloat / dmSQL1.SQL.FieldByName('KOL_P').AsFloat) * dmSQL1.SQL.FieldByName('KOLICINA').AsFloat;

        if dmSQL1.SQL.FieldByName('IZPIS_DANE').AsInteger = 1 then
          Cen_AI := tblRacuni_storPOZICIJA.AsInteger
        else
          Cen_AI := 0;

        str(Cena_SIT:16:5,c_sit);
        str(Cena_VLT:16:5,c_vlt);
        str(Koliko:13:2,kol);
        str(Procent:13:2,proc);

        Pozic := NovaPozicija(tblRacuniRACUN_ID.AsInteger,tblRacuniRACUN_ZAP.AsInteger);

        dmSQL.Exec('insert into RACUN_STORITVE '+
                   '(RACUN_ID,RACUN_ZAP,POZICIJA,VRSTA_STORITVE,STORITEV_ID,'+
                    'CENA_SIT,CENA_VLT,CENA_TAKSE,KOLICINA,VALUTA_ID,OBRAT_ID,STR_MESTO_ID,'+
                    'STATUS,TARIFA_ID,DAVEK_PROC,CENIK_AI,DATUM,VEZA_ID,DRZAVA_ID,TIP_GOST_ID,TIP_PROGRAM_ID,TIP_PK_ID,OBLIKA_STORITVE,PRIJAVA_ID,IZPIS_DANE) '+
                   'values ('+IntToStr(tblRacuniRACUN_ID.AsInteger)+','+
                              IntToStr(tblRacuniRACUN_ZAP.AsInteger)+','+
                              IntToStr(Pozic)+','+
                              IntToStr(dmSQL1.SQL.FieldByName('VRSTA_STORITVE').AsInteger)+','+
                              IntToStr(dmSQL1.SQL.FieldByName('STORITEV_ID').AsInteger)+','+
                              c_sit+','+
                              c_vlt+','+
                              '0'+','+
                              kol+','+
                              IntToStr(tblRacuni_storVALUTA_ID.AsInteger)+','+
                              IntToStr(tblRacuniOBRAT_ID.AsInteger)+','+
                              IntToStr(SM_id)+','+
                              IntToStr(99)+','+
                              IntToStr(Tarifa)+','+
                              proc+','+
                              IntToStr(Cen_AI)+','+
                              FormatSQLDate(Date)+','+
                              IntToStr(0)+','+
                              IntToStr(tblRacuniDrzava.AsInteger)+','+
                              IntToStr(tblRacuniTipGosta.AsInteger)+','+
                              IntToStr(tblRacuniTipPrograma.AsInteger)+','+
                              IntToStr(tblRacuniProdajniKanal.AsInteger)+','+
                              IntToStr(0)+','+
                              IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+','+
                              IntToStr(dmSQL1.SQL.FieldByName('IZPIS_DANE').AsInteger)+')', 'DBRECEPC');
      end;
    end;

  begin
    with dmOdjava,frmOdjava do begin
      if (tblRacuni_storVRSTA_STORITVE.AsInteger=bivanje) AND (S_id_old <> tblRacuni_storSTORITEV_ID.AsInteger) then begin


        try
          dmSQL1:=TdmSql.Create(nil);
{!!! MsSQL !!!}
          dmSQL1.Query(KonvertSQL.Prevedi_SQL(
             'select CENIK_SEST.CENIK_AI, CENIK_SEST.VRSTA_STORITVE, CENIK_SEST.STORITEV_ID, '+
                    'CENIK_SEST.KOLICINA, CENIK_SEST.IZPIS_DANE, '+
                    'CENIK_SESTAV_VR.CENA, STORITEV.TARIFA_ID, nvl(P.KOLICINA,1) KOL_P '+
             'from CENIK_SEST, CENIK_SESTAV_VR, STORITEV, CENIK_SEST P  '+
             'where (CENIK_SEST.IZPIS_DANE = 0 OR STORITEV.TARIFA_ID <> '+IntToStr(tblRacuni_storTARIFA_ID.AsInteger) +') '+
              ' and CENIK_SEST.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE '+
              ' and CENIK_SEST.STORITEV_ID = STORITEV.STORITEV_ID '+
              ' and CENIK_SESTAV_VR.VALUTA_ID = ' + IntToStr(ValutaStor_id) +
              ' and CENIK_SEST.SES_CENIK_AI = CENIK_SESTAV_VR.SES_CENIK_AI '+
              ' and 1 = P.VRSTA_STORITVE(+) '+
              ' and CENIK_SEST.CENIK_AI = P.CENIK_AI(+) '+
              ' and CENIK_SEST.CENIK_AI = ' + IntToStr(tblRacuni_storCENIK_AI.AsInteger) +
              ' and CENIK_SEST.VRSTA_STORITVE >= 5 '+
              ' and CENIK_SEST.VRSTA_STORITVE <= 999 '), 'dbRecepc');

          while not dmSQL1.SQL.EOF do begin

            VstaviNoviZapis;

            dmSQL1.SQL.Next;
          end;

        finally
          dmSQL1.Free;
//          dmSQL1:=Nil;
        end;

      end;
    end;
  end;

begin
  with dmOdjava,frmOdjava,dmStor_Cenik do begin

    JeNova := tblRacuni_stor.State = dsInsert;

    if JeNova then begin
      Cena_old := 0;
      Kolicina_old := 0;
      S_id_old := 0;
      Osn_cena := CenaStoritve(tblRacuni_storCENIK_AI.AsInteger,VodilnaValuta_prm);
    end
    else begin
      Cena_old := tblRacuni_storCENA_SIT.AsFloat;
      Kolicina_old := tblRacuni_storKOLICINA.AsFloat;
      S_id_old := tblRacuni_storSTORITEV_ID.AsInteger;

      Osn_cena := CenaStoritve(tblRacuni_storCENIK_AI.AsInteger,VodilnaValuta_prm);

      tblRacuni_stor.Edit;
    end;

    Osn_cena := 0;
    frmDodajStor.DBEditCENA.Enabled := true;
    frmDodajStor.DodajanjeDS := 2;


    if frmDodajStor.ShowModal = mrOK then begin

      ValutaStor_id := tblRacuni_stor['VALUTA_ID'];

      if tblRacuni_stor['VALUTA_ID']<>VodilnaValuta_prm then begin
        tblRacuni_stor['CENA_VLT'] := tblRacuni_stor['CENA_SIT'];
        tblRacuni_stor['CENA_SIT'] := Tolarska_Cena(tblRacuni_storCENA_VLT.AsFloat,tblRacuni_stor['VALUTA_ID']);
        DeviznaCena := true;
      end
      else if tblRacuni_stor['CENA_VLT'] <> 0 then
        tblRacuni_stor['CENA_VLT'] := tblRacuni_stor['CENA_SIT'];

      if tblRacuni_storVRSTA_STORITVE.AsInteger=bivanje then
        tblRacuni_stor['CENA_ORG'] := tblRacuni_stor['CENA_SIT'];

      if DeviznaCena AND (tblRacuni_storCENA_SIT.AsFloat <> 0) AND (Valuta_id_osn <> 0) then begin
        tblRacuni_stor['CENA_VLT'] := Devizna_Cena(tblRacuni_storCENA_SIT.AsFloat, Valuta_id_osn);
        tblRacuni_stor['VALUTA_ID'] := Valuta_id_osn;
      end;

      Cena_new := tblRacuni_storCENA_SIT.AsFloat;
      Kolicina_new := tblRacuni_storKOLICINA.AsFloat;

      tblRacuni_stor.Post;

      if (Kolicina_old <> Kolicina_new) OR
         (Cena_old <> Cena_new) then begin

        if AvansJeRacun_prm AND (tblRacuni_storVRSTA_STORITVE.AsInteger=Akontac) AND (tblRacuniSTATUS.AsInteger=4) AND (tblRacuni_storDATUM.AsDateTime<Date) then begin
          ObdelajRazbitje;
        end
        else if AvansJeRacun_prm AND (tblRacuni_storVRSTA_STORITVE.AsInteger=Akontac) then begin
          BrisiStoritevPrijave(tblRacuni['PRIJAVA_ID'],
                               tblRacuni_stor['VRSTA_STORITVE'],
                               tblRacuni_stor['STORITEV_ID'],
                               Kolicina_old,
                               Cena_old);

          VpisiStoritevPrijavi(tblRacuni_stor['VRSTA_STORITVE'],
                               tblRacuni_stor['STORITEV_ID'],
                               tblRacuni_storCENIK_AI.AsInteger,
                               Kolicina_new,
                               Cena_new,
                               0,0, tblRacuni_storSTR_MESTO_ID.AsInteger);
        end
        else if (tblRacuniSTATUS.AsInteger=4) then
          ObdelajStoritevV_morovanju;

      end;

      if JeNova then
        dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                           'VPIS STORITVE V RAÈUN - R:'+
                           IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                           IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                           ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                           ' - '  +ImeGosta_1 + ' - ' + tblRacuni_storNazivStoritve.Value+
                           ' ( '+Trim(FormatFloat('',Kolicina_new))+' x '+Trim(FormatFloat('##,###,##0.00', Cena_new))+' )')
      else
        dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                           'SPREMEMBA DS V RAÈUNU - R:'+
                           IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                           IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                           ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                           ' - '  +ImeGosta_1 + ' - ' + tblRacuni_storNazivStoritve.Value+
                           ' ( '+Trim(FormatFloat('',Kolicina_new))+' x '+Trim(FormatFloat('##,###,##0.00', Cena_new))+' )');

      Pozicija := tblRacuni_storPOZICIJA.AsInteger;
      OdpriRacunStoritve;
      tblRacuni_stor.Locate('RACUN_ID;RACUN_ZAP;POZICIJA',
                            VarArrayOf([tblRacuni['RACUN_ID'],tblRacuni['RACUN_ZAP'],Pozicija]),[]);
      IzracunajSkupajStoritve;
      KontrolaZneskovnihPopustov;
      PostaviSkupneVrednosti;
    end
    else
      tblRacuni_stor.Cancel;

  end;
end;

procedure VstaviNovoStoritev(VS : byte);
var
  Vrsta,Stor_ID,Cen_AI,Valuta,Val_out : LongInt;
  Cena_SIT,Cena : Double;
  Pozic,VrstaStor,Tarifa, SM,SM_id : integer;
  Procent : Double;
  R_id,R_zap : LongInt;
  Hour, Min, Sec, MSec: Word;
  Obdelava_SestavljeneStoritve : boolean;
  Kolicina_SestavljeneStoritve : Double;


  procedure ObdelajDarilniBon;
  var
    StBonov,  tbonid: Integer;

    Znesek, cena : Double;
    ZnesekStr,proc_str, Bon_str, VKoda, opomba : string;
    N,I, koliko : integer;
  begin
    with dmOdjava,dmStor_Cenik do begin
      PodajTarifoInProcentStoritve(Vrsta,Stor_ID, Tarifa, Procent);

      PostaviStrMestoStoritve(tblRacuniOBRAT_ID.AsInteger,Vrsta,Stor_ID, SM);

      if SM<>0 then
        SM_id := SM
      else
        SM_id := tblRacuniOBRAT_ID.AsInteger;

      Znesek := 0;
      StBonov := 0;

      if DarilniBonBrezDLL_prm then begin

          koliko := tblRacuni_stor['KOLICINA'];
          cena := tblRacuni_storCENA_SIT.asFloat;
          opomba := dmOdjava.tblRacuni_stor['BON_ID'];
          tblRacuni_stor.Cancel;


          for I:=1 to koliko do begin

            if Stor_ID = StorId_BonWEB_prm then
              Bon_str := BonCreate(frmDodajStor.StBona, Date+BonVelja_prm, cena, opomba, 1, VKoda)
            else
              Bon_str := BonCreate(0, Date+BonVelja_prm, cena, opomba, 1, VKoda);

            if Bon_str<>'' then begin

              Znesek := 1 * cena;

              str(Znesek:16:5,ZnesekStr);
              str(Procent:13:2,proc_str);

              Pozic := NovaPozicija(tblRacuniRACUN_ID.AsInteger,tblRacuniRACUN_ZAP.AsInteger);

              dmSQL.Exec('insert into RACUN_STORITVE '+
                         '(RACUN_ID,RACUN_ZAP,POZICIJA,VRSTA_STORITVE,STORITEV_ID,CENA_SIT,CENA_VLT,KOLICINA,VALUTA_ID,'+
                          'OBRAT_ID,STR_MESTO_ID,STATUS,TARIFA_ID,DAVEK_PROC,CENIK_AI,BON_ID,WLAN_ID,DATUM,VEZA_ID,DRZAVA_ID,TIP_GOST_ID,TIP_PROGRAM_ID,TIP_PK_ID,OBLIKA_STORITVE,IZPIS_DANE,PRIJAVA_ID) '+
                         'values ('+IntToStr(tblRacuniRACUN_ID.AsInteger)+','+
                                    IntToStr(tblRacuniRACUN_ZAP.AsInteger)+','+
                                    IntToStr(Pozic)+','+
                                    IntToStr(Vrsta)+','+
                                    IntToStr(Stor_ID)+','+
                                    ZnesekStr+','+'0'+','+
                                    '1'+','+
                                    IntToStr(VodilnaValuta_prm)+','+
                                    IntToStr(tblRacuniOBRAT_ID.AsInteger)+','+
                                    IntToStr(SM_id)+','+
                                    '99'+','+
                                    IntToStr(Tarifa)+','+
                                    proc_str+','+
                                    IntToStr(Cen_AI)+','+
                                    #39+Bon_str+#39+','+
                                    VKoda+','+
                                    FormatSQLDate(Date)+','+
                                    IntToStr(0)+','+
                                    IntToStr(tblRacuniDrzava.AsInteger)+','+
                                    IntToStr(tblRacuniTipGosta.AsInteger)+','+
                                    IntToStr(tblRacuniTipPrograma.AsInteger)+','+
                                    IntToStr(tblRacuniProdajniKanal.AsInteger)+','+
                                    IntToStr(0)+','+
                                    IntToStr(0)+','+
                                    IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+')', 'dbRecepc');


              VpisiStoritevPrijavi(Vrsta,Stor_ID,Cen_AI, 1, Znesek, 0,0, SM_id);

              dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                               'VPIS DARILNI BON - R:'+
                               IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                               IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                               ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                               ' - '  +ImeGosta_1+
                               ' - BON:'+Bon_str+'  '+
                               FormatFloat('###,###,##0.00',Znesek));
            end;
          end;


      end
      else begin

        if not BonDLL_aktiv then
          BonDLL_aktiv := InitBonDLL;

        if BonDLL_aktiv then begin
          StBonov := fkreirajbon(1, tblRacuniOBRAT_ID.AsInteger, TekocaOseba, 'HIS', Date+BonVelja_prm);

          for I:=0 to StBonov-1 do begin
            Znesek := Fgetznesek(I);
            Bon_str := IntToStr(Fgetbonid(I));

            str(Znesek:16:5,ZnesekStr);
            str(Procent:13:2,proc_str);

            Pozic := NovaPozicija(tblRacuniRACUN_ID.AsInteger,tblRacuniRACUN_ZAP.AsInteger);

            dmSQL.Exec('insert into RACUN_STORITVE '+
                       '(RACUN_ID,RACUN_ZAP,POZICIJA,VRSTA_STORITVE,STORITEV_ID,CENA_SIT,CENA_VLT,KOLICINA,VALUTA_ID,'+
                        'OBRAT_ID,STR_MESTO_ID,STATUS,TARIFA_ID,DAVEK_PROC,CENIK_AI,BON_ID,DATUM,VEZA_ID,DRZAVA_ID,TIP_GOST_ID,TIP_PROGRAM_ID,TIP_PK_ID,OBLIKA_STORITVE,IZPIS_DANE,PRIJAVA_ID) '+
                       'values ('+IntToStr(tblRacuniRACUN_ID.AsInteger)+','+
                                  IntToStr(tblRacuniRACUN_ZAP.AsInteger)+','+
                                  IntToStr(Pozic)+','+
                                  IntToStr(Vrsta)+','+
                                  IntToStr(Stor_ID)+','+
                                  ZnesekStr+','+'0'+','+
                                  '1'+','+
                                  IntToStr(VodilnaValuta_prm)+','+
                                  IntToStr(tblRacuniOBRAT_ID.AsInteger)+','+
                                  IntToStr(SM_id)+','+
                                  '99'+','+
                                  IntToStr(Tarifa)+','+
                                  proc_str+','+
                                  IntToStr(Cen_AI)+','+
                                  #39+Bon_str+#39+','+
                                  FormatSQLDate(Date)+','+
                                  IntToStr(0)+','+
                                  IntToStr(tblRacuniDrzava.AsInteger)+','+
                                  IntToStr(tblRacuniTipGosta.AsInteger)+','+
                                  IntToStr(tblRacuniTipPrograma.AsInteger)+','+
                                  IntToStr(tblRacuniProdajniKanal.AsInteger)+','+
                                  IntToStr(0)+','+
                                  IntToStr(0)+','+
                                  IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+')', 'dbRecepc');


            VpisiStoritevPrijavi(Vrsta,Stor_ID,Cen_AI, 1, Znesek, 0,0, SM_id);

            dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                             'VPIS DARILNI BON - R:'+
                             IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                             IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                             ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                             ' - '  +ImeGosta_1+
                             ' - BON:'+Bon_str+'  '+
                             FormatFloat('###,###,##0.00',Znesek));
          end;

        end;
      end;

      OdpriRacunStoritve;
      tblRacuni_stor.Locate('RACUN_ID;RACUN_ZAP;POZICIJA',
                            VarArrayOf([tblRacuni['RACUN_ID'],tblRacuni['RACUN_ZAP'],Pozic]),[]);

      IzracunajSkupajStoritve;
      frmOdjava.PostaviSkupneVrednosti;
    end;
  end;

  procedure ObdelajSestavljenoStoritev;

    procedure VstaviNoviZapis;
    var
      ZnesekStr,proc_str, kol : string;
    begin
      with dmOdjava,dmStor_Cenik do begin
          str(Cena_SIT:16:5,ZnesekStr);
          str(Kolicina_SestavljeneStoritve:13:2,kol);
          str(Procent:13:2,proc_str);

          Pozic := NovaPozicija(tblRacuniRACUN_ID.AsInteger,tblRacuniRACUN_ZAP.AsInteger);

          dmSQL.Exec('insert into RACUN_STORITVE '+
                     '(RACUN_ID,RACUN_ZAP,POZICIJA,VRSTA_STORITVE,STORITEV_ID,CENA_SIT,CENA_VLT,KOLICINA,VALUTA_ID,'+
                      'OBRAT_ID,STR_MESTO_ID,STATUS,TARIFA_ID,DAVEK_PROC,CENIK_AI,DATUM,VEZA_ID,DRZAVA_ID,TIP_GOST_ID,TIP_PROGRAM_ID,TIP_PK_ID,OBLIKA_STORITVE,IZPIS_DANE,PRIJAVA_ID) '+
                     'values ('+IntToStr(tblRacuniRACUN_ID.AsInteger)+','+
                                IntToStr(tblRacuniRACUN_ZAP.AsInteger)+','+
                                IntToStr(Pozic)+','+
                                IntToStr(Vrsta)+','+
                                IntToStr(Stor_ID)+','+
                                ZnesekStr+','+'0'+','+
                                kol+','+
                                IntToStr(VodilnaValuta_prm)+','+
                                IntToStr(tblRacuniOBRAT_ID.AsInteger)+','+
                                IntToStr(SM_id)+','+
                                '99'+','+
                                IntToStr(Tarifa)+','+
                                proc_str+','+
                                IntToStr(Cen_AI)+','+
                                FormatSQLDate(Date)+','+
                                IntToStr(0)+','+
                                IntToStr(tblRacuniDrzava.AsInteger)+','+
                                IntToStr(tblRacuniTipGosta.AsInteger)+','+
                                IntToStr(tblRacuniTipPrograma.AsInteger)+','+
                                IntToStr(tblRacuniProdajniKanal.AsInteger)+','+
                                IntToStr(0)+','+
                                IntToStr(0)+','+
                                IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+')', 'dbRecepc');


          VpisiStoritevPrijavi(Vrsta,Stor_ID,Cen_AI, Kolicina_SestavljeneStoritve, Cena_SIT, 0,0, SM_id);

          dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                           'VPIS DOD.STOR. V RAÈUN  - R:'+
                           IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                           IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                           ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                           ' - ' +ImeGosta_1 +
                           ' - ' +IntToStr(Vrsta)+'/'+IntToStr(Stor_ID)+
//                           ' ( '+Trim(FormatFloat('##,###,##0.00', Cena_SIT))+' )');
                           ' ( '+Trim(FormatFloat('',Kolicina_SestavljeneStoritve))+' x '+Trim(FormatFloat('##,###,##0.00', Cena_SIT))+' )');

      end;
    end;

  begin
    with dmOdjava,dmStor_Cenik do begin

      sqlZdrPaket.First;
      while not sqlZdrPaket.EOF do begin

        Cena_SIT := sqlZdrPaketCENA.AsFloat;
        Tarifa := sqlZdrPaketTARIFA_ID.AsInteger;
        Procent := sqlZdrPaketDAVEK_PROC.AsFloat;

        Vrsta   := sqlZdrPaketVRSTA_STORITVE.AsInteger;
        Stor_ID := sqlZdrPaketSTORITEV_ID.AsInteger;

        VstaviNoviZapis;

        sqlZdrPaket.Next;

      end;
      sqlZdrPaket.Close;

      OdpriRacunStoritve;
      tblRacuni_stor.Locate('RACUN_ID;RACUN_ZAP;POZICIJA',
                             VarArrayOf([tblRacuni['RACUN_ID'],tblRacuni['RACUN_ZAP'],Pozic]),[]);

      IzracunajSkupajStoritve;
      frmOdjava.PostaviSkupneVrednosti;
    end;
  end;

  function Preveri_SestavljenoStoritev : boolean;
  var
    C_ai : integer;
    OK : boolean;
    OblikaSt : integer;
  begin
    Result := false;
    with dmOdjava,dmStor_Cenik do begin
      try
        C_ai := 0;
        if (SM <> 0) AND (SM <> tblRacuniOBRAT_ID.AsInteger) then
          C_ai := AI_StoritveNaDan(IND_CENIK,SM,Vrsta,Stor_ID,tblRacuniDATUM_RACUNA.AsDateTime);
        if C_ai = 0 then
          C_ai := Cen_AI;

        OblikaSt := -1;

        if DS_SestavaCene_prm then begin
          sqlZdrPaket.SQL.Text := sqlD_P_osn.SQL.Text;
          sqlZdrPaket.Close;
          sqlZdrPaket.paramByName('C_Ai').AsInteger:=C_ai;
          sqlZdrPaket.paramByName('Val_id').AsInteger:=Valuta;
          sqlZdrPaket.paramByName('VrPaket').AsFloat:=Cena;
          sqlZdrPaket.paramByName('Oblika').AsInteger:=OblikaSt;
          sqlZdrPaket.Open;
          OK := not sqlZdrPaket.EOF;
        end;

        if (not OK) then begin
          sqlZdrPaket.SQL.Text := sqlZ_P_osn.SQL.Text;
          sqlZdrPaket.Close;
          sqlZdrPaket.paramByName('C_Ai').AsInteger:=C_ai;
          sqlZdrPaket.paramByName('Val_id').AsInteger:=Valuta;
          sqlZdrPaket.paramByName('VrPaket').AsFloat:=Cena;
          sqlZdrPaket.paramByName('Oblika').AsInteger:=OblikaSt;
          sqlZdrPaket.Open;
        end;

        Result := dmOdjava.sqlZdrPaket.RecordCount > 1;

        if not Result then
          sqlZdrPaket.Close;

      except
      end;
    end;
  end;

var
  OK : boolean;
begin
  with dmOdjava,dmStor_Cenik do begin
    Vrsta := 0;
    Stor_ID := 0;
    if (Valuta_id <> 0) AND (Valuta_id <> VodilnaValuta_prm) AND
       (Rekreacija_prm) then
      Valuta := Valuta_id
    else
      Valuta := VodilnaValuta_prm;

    if VS = 3 then
      VrstaStor := bivanje

    else if VS = 4 then
      VrstaStor := dajatve

    else begin
      if Recepc_Zdrav_prm = 'Z' then
        VrstaStor := Zdravstvo
      else
        VrstaStor := Dodatne;
    end;

    if IzberiStoritevCenika(VrstaStor,IND_CENIK,dmOdjava.TekociObrat,Valuta,0,Date,false,
                            Vrsta,Stor_ID,Val_out,Cen_AI,Cena) then begin

      OK := false;
      Obdelava_SestavljeneStoritve := false;

      if DarilniBonDLL_prm AND (not DarilniBonBrezDLL_prm) AND (Vrsta = dodatne) AND
//      ((Stor_ID=StorId_BonDZ_prm) OR (Stor_ID=StorId_BonDNZ_prm)) then begin
        ((Stor_ID=StorId_BonDZ_prm) OR (Stor_ID=StorId_BonDNZ_prm) OR (Stor_ID=StorId_BonWEB_prm) OR StoritevJeOznacenaD_BON(Vrsta,Stor_ID)) then begin

        ObdelajDarilniBon;
        OK := true;
      end

      else if RazbijZDR_Paket_prm AND JeSestavljenaStoritev(Vrsta,Stor_ID, SM) then
        Obdelava_SestavljeneStoritve := Preveri_SestavljenoStoritev;



      if not OK then begin
        PodajTarifoInProcentStoritve(Vrsta,Stor_ID, Tarifa, Procent);

        if Valuta<>Val_out then
          Valuta:=Val_out;

        if Valuta<>VodilnaValuta_prm then
          Cena_SIT := Tolarska_Cena(Cena,Valuta)
        else
          Cena_SIT := Cena;

        IzvediPreracun(false);
        tblRacuni_stor.Insert;
        tblRacuni_stor['RACUN_ID'] := tblRacuni['RACUN_ID'];
        tblRacuni_stor['RACUN_ZAP'] := tblRacuni['RACUN_ZAP'];
        tblRacuni_stor['POZICIJA'] := NovaPozicija(tblRacuni['RACUN_ID'],
                                                    tblRacuni['RACUN_ZAP']);
        tblRacuni_stor['OBRAT_ID'] := tblRacuni['OBRAT_ID'];
        tblRacuni_stor['STATUS'] := 99 {tblRacuni['STATUS']};

        tblRacuni_stor['VRSTA_STORITVE'] := Vrsta;
        tblRacuni_stor['STORITEV_ID'] := Stor_ID;
        tblRacuni_stor['CENA_SIT'] := Cena_SIT;
        tblRacuni_stor['CENA_VLT'] := Cena;
        tblRacuni_stor['VALUTA_ID'] := Valuta;

        tblRacuni_stor['CENIK_AI'] := Cen_AI;
        tblRacuni_stor['TARIFA_ID']  := Tarifa;
        tblRacuni_stor['DAVEK_PROC'] := Procent;
        tblRacuni_stor['DATUM'] := Date;
        tblRacuni_stor['VEZA_ID'] := 0;
        tblRacuni_stor['DRZAVA_ID'] := tblRacuniDrzava.AsInteger;
        tblRacuni_stor['TIP_GOST_ID'] := tblRacuniTipGosta.AsInteger;
        tblRacuni_stor['TIP_PROGRAM_ID'] := tblRacuniTipPrograma.AsInteger;
        tblRacuni_stor['TIP_PK_ID'] := tblRacuniProdajniKanal.AsInteger;
        tblRacuni_stor['PRIJAVA_ID'] := tblRacuniPRIJAVA_ID.AsInteger;

        if (Recepcija_prm = 'GOLF') AND (tblRacuni_storVRSTA_STORITVE.AsInteger=5) then begin
          DecodeTime(Time, Hour, Min, Sec, MSec);
          Min := ((Min div 10) * 10) + 10;
          if Min=60 then begin
            Min := 0;
            Hour := Hour + 1;
          end;
          tblRacuni_stor['DATUM'] := Date + EncodeTime(Hour, Min,0,0);
        end;

        tblRacuni_stor['STR_MESTO_ID'] := tblRacuni['OBRAT_ID'];

        PostaviStrMestoStoritve(tblRacuniOBRAT_ID.AsInteger,Vrsta,Stor_ID, SM);
        if SM<>0 then
          tblRacuni_stor['STR_MESTO_ID'] := SM
        else if (Recepcija_prm = 'KRKA_ZDR') OR PrikaziSM_stor_prm then
          tblRacuni_stor['STR_MESTO_ID'] := 0;

        IzvediPreracun(true);
        tblRacuni_stor['KOLICINA'] := 1;
        if tblRacuni_stor['CENA_SIT'] <> 0 then
          frmDodajStor.DBEditCENA.Enabled := false
        else
          frmDodajStor.DBEditCENA.Enabled := true;

        if VS = 3 then begin     // Obdelava BIVANJA

          SpreminjanjeStoritve;

          Exit;
        end;

        if (tblRacuni_storVRSTA_STORITVE.AsInteger = 5) AND
           (tblRacuni_storSTORITEV_ID.AsInteger = SifraPrenosEuro_prm) then begin
          tblRacuni_stor['CENA_SIT'] := -tblRacuni['DOLG_RACUNA'];
          tblRacuni_stor['CENA_VLT'] := -tblRacuni['DOLG_RACUNA'];
          tblRacuni_stor['VALUTA_ID'] := VodilnaValuta_prm;
        end;

        frmDodajStor.DodajanjeDS := 0;
        if frmDodajStor.ShowModal = mrOK then begin


          if DarilniBonDLL_prm AND DarilniBonBrezDLL_prm AND (Vrsta = dodatne) AND
             ((Stor_ID=StorId_BonDZ_prm) OR (Stor_ID=StorId_BonDNZ_prm) OR (Stor_ID=StorId_BonWEB_prm) OR StoritevJeOznacenaD_BON(Vrsta,Stor_ID)) then begin

            tblRacuni_stor['CENA_SIT'] := tblRacuni_storCENA_VLT.AsFloat;
            ObdelajDarilniBon;
            OK := true;
          end

          else if Obdelava_SestavljeneStoritve then begin
            Kolicina_SestavljeneStoritve := tblRacuni_stor['KOLICINA'];
            tblRacuni_stor.Cancel;
            ObdelajSestavljenoStoritev;
          end
          else begin

            if Valuta<>VodilnaValuta_prm then begin
              tblRacuni_stor['CENA_SIT'] := Tolarska_Cena(tblRacuni_storCENA_VLT.AsFloat,Valuta);
              DeviznaCena := true;
            end
            else
              tblRacuni_stor['CENA_SIT'] := tblRacuni_storCENA_VLT.AsFloat;

            if tblRacuni_storVRSTA_STORITVE.AsInteger=bivanje then
              tblRacuni_stor['CENA_ORG'] := tblRacuni_stor['CENA_SIT'];

            if DeviznaCena AND (tblRacuni_storCENA_SIT.AsFloat <> 0) AND (Valuta_id_osn <> 0) then begin
              tblRacuni_stor['CENA_VLT'] := Devizna_Cena(tblRacuni_storCENA_SIT.AsFloat, Valuta_id_osn);
              tblRacuni_stor['VALUTA_ID'] := Valuta_id_osn;
            end;

            tblRacuni_stor.Post;
            Pozic := tblRacuni_storPOZICIJA.AsInteger;

            if (tblRacuniSTATUS.AsInteger = 4) OR (Hotelski_prosti = 2) then begin  {mirovanja}
              R_id  := tblRacuni['RACUN_ID'];
              R_zap := tblRacuni['RACUN_ZAP'];
            end
            else begin
              R_id  := 0;
              R_zap := 0;
            end;

            VpisiStoritevPrijavi(Vrsta,Stor_ID,Cen_AI,
                                 tblRacuni_stor['KOLICINA'],tblRacuni_stor['CENA_SIT'],
                                 R_id,R_zap, tblRacuni_storSTR_MESTO_ID.AsInteger);

            dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                             'VPIS DOD.STOR. V RAÈUN  - R:'+
                             IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                             IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                             ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                             ' - '  +ImeGosta_1 + ' - ' + tblRacuni_storNazivStoritve.Value+
                             ' ( '+Trim(FormatFloat('',tblRacuni_stor['KOLICINA']))+' x '+Trim(FormatFloat('##,###,##0.00', tblRacuni_stor['CENA_SIT']))+' )');


            OdpriRacunStoritve;
            tblRacuni_stor.Locate('RACUN_ID;RACUN_ZAP;POZICIJA',
                                  VarArrayOf([tblRacuni['RACUN_ID'],tblRacuni['RACUN_ZAP'],Pozic]),[]);

            IzracunajSkupajStoritve;
            frmOdjava.PostaviSkupneVrednosti;
          end;

        end
        else
          tblRacuni_stor.Cancel;
      end;
    end;

    IzvediPreracun(true);
  end;
end;

procedure TfrmOdjava.KopirajZapis(Query : TFDQuery);
Var
  Data : array of variant;
  i : integer;
  max : integer;
begin
    max := Query.fields.count -1;
    SetLength(data,max+1);

    for i := 0 to max do
      Data[i] := Query.fields[i].value;

    Query.Insert;
    for i := 0 to max do
      Query.fields[i].value:=Data[i];
end;

procedure ZapisiProtiknjizbo;
var
  //CurRec : array[0..2000] of Char;
//  CurRec : TRecBuf;
//  TempBuffer : TRecBuf;
  Pozic, R_id,R_zap : LongInt;
begin
  with dmOdjava,frmOdjava,dmStor_Cenik do begin
    IzvediPreracun(false);
    KopirajZapis(tblRacuni_stor);
    tblRacuni_stor['POZICIJA'] := NovaPozicija(tblRacuni['RACUN_ID'],
                                               tblRacuni['RACUN_ZAP']);
    tblRacuni_stor['STATUS'] := 99;
    tblRacuni_stor['DATUM'] := Date;

    IzvediPreracun(true);
    tblRacuni_stor['KOLICINA'] := -tblRacuni_stor['KOLICINA'];


    frmDodajStor.DBEditCENA.Enabled := true;

    frmDodajStor.DodajanjeDS := 3;
    if frmDodajStor.ShowModal = mrOK then begin

      tblRacuni_stor.Post;
      Pozic := tblRacuni_storPOZICIJA.AsInteger;

      if (tblRacuniSTATUS.AsInteger = 4) OR (Hotelski_prosti = 2) then begin  {mirovanja}
        R_id  := tblRacuni['RACUN_ID'];
        R_zap := tblRacuni['RACUN_ZAP'];
      end
      else begin
        R_id  := 0;
        R_zap := 0;
      end;

      VpisiStoritevPrijavi(tblRacuni_stor['VRSTA_STORITVE'],tblRacuni_stor['STORITEV_ID'],tblRacuni_stor['CENIK_AI'],
                           tblRacuni_stor['KOLICINA'],tblRacuni_stor['CENA_SIT'],
                           R_id,R_zap, tblRacuni_storSTR_MESTO_ID.AsInteger);

      if JeStoritevBon(tblRacuni_storVRSTA_STORITVE.AsInteger,tblRacuni_storSTORITEV_ID.AsInteger) then
        BrisiBon(dmOdjava.tblRacuni_storBON_ID.AsString, tblRacuni_storCENA_SIT.AsFloat, 0);

      dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                       'PROTIVPIS DOD.STOR. V RAÈUN  - R:'+
                       IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                       IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                       ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                       ' - '  +ImeGosta_1 + ' - ' + tblRacuni_storNazivStoritve.Value+
                       ' ( '+Trim(FormatFloat('',tblRacuni_stor['KOLICINA']))+' x '+Trim(FormatFloat('##,###,##0.00', tblRacuni_stor['CENA_SIT']))+' )');


      OdpriRacunStoritve;
      tblRacuni_stor.Locate('RACUN_ID;RACUN_ZAP;POZICIJA',
                            VarArrayOf([tblRacuni['RACUN_ID'],tblRacuni['RACUN_ZAP'],Pozic]),[]);

      IzracunajSkupajStoritve;
      frmOdjava.PostaviSkupneVrednosti;

    end
    else
      tblRacuni_stor.Cancel;


    IzvediPreracun(true);
  end;
end;


procedure PobrisiZapisStoritve;
var
  Spor,Tekst : string;

  procedure PobrisiStoritevPrijave;
  begin
    with dmOdjava do
      BrisiStoritevPrijave(tblRacuni['PRIJAVA_ID'],
                           tblRacuni_stor['VRSTA_STORITVE'],
                           tblRacuni_stor['STORITEV_ID'],
                           tblRacuni_storKOLICINA.Value,
                           tblRacuni_storCENA_SIT.Value);
  end;

  procedure PobrisiAkontacijoPrijave;
  var
    Pozic : integer;
    kol,cen : string;
  begin
    with dmOdjava do begin
      Pozic := NovaPozicija_gib(0);

      str(tblRacuni_storKOLICINA.Value:13:2,kol);
      str(tblRacuni_storCENA_SIT.Value:16:5,cen);

      dmSQL.Exec('update PREMESTITEV set PRIJAVA_ID = 0 '+
                                      ', PREMESTITEV_ID = '+IntToStr(Pozic) +
                                      ', DAT_KON = '+FormatSQLDateTime(Now) +
                                      ', KOLICINA = -KOLICINA ' +
                                   ' where KOLICINA='+kol+
                                     ' and CENA_SIT='+cen+
                                     ' and VRSTA_STORITVE='+IntToStr(tblRacuni_stor['VRSTA_STORITVE'])+
                                     ' and STORITEV_ID='+IntToStr(tblRacuni_stor['STORITEV_ID'])+
                                     ' and PRIJAVA_ID='+IntToStr(tblRacuni['PRIJAVA_ID'])+
                                     ' and PREMESTITEV_ID='+
                                        '(select Max(PREMESTITEV_ID) from PREMESTITEV '+
                                          'where KOLICINA='+kol+
                                           ' and CENA_SIT='+cen+
                                           ' and VRSTA_STORITVE='+IntToStr(tblRacuni_stor['VRSTA_STORITVE'])+
                                           ' and STORITEV_ID='+IntToStr(tblRacuni_stor['STORITEV_ID'])+
                                           ' and PRIJAVA_ID='+IntToStr(tblRacuni['PRIJAVA_ID'])+')', 'dbRecepc');
    end;
  end;

  function StornoHotelKredit : boolean;
  begin
    Result := StornoHotelKredit_prm AND (Glob_StornoHotelKredit OR PrivilegijXX_OK);
  end;

begin
  with dmOdjava do
    if (tblRacuni_stor['VRSTA_STORITVE'] >= Dodatne) AND
       ( (tblRacuni_stor['STATUS'] = 99) OR
         ((tblRacuniSTATUS.AsInteger=4) AND (tblRacuni_storDATUM.AsDateTime=Date) AND (tblRacuni_stor['TIP_PLACILO_ID']=null)) ) then begin
      if Prevedi_prm then
        Spor := 'Potvrdi brisanje usluge'
      else
        Spor := 'Potrdi brisanje storitve';
     { if SporociloPotrdi('Potrdi brisanje storitve', 'Brisanje') then  }
      if Application.MessageBox(PChar(PrevedenTekst(Spor)), PChar(PrevedenTekst('Brisanje')),
                                MB_ICONINFORMATION+MB_YESNO) = IDYES then begin

        PobrisiStoritevPrijave;

        if JeStoritevBon(tblRacuni_storVRSTA_STORITVE.AsInteger,tblRacuni_storSTORITEV_ID.AsInteger) then
          BrisiBon(dmOdjava.tblRacuni_storBON_ID.AsString, tblRacuni_storCENA_SIT.AsFloat, 0)
        else
          dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                           'BRISANJE DOD.STOR-RAÈUN - R:'+
                           IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                           IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                           ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                           ' - '  +ImeGosta_1 + ' - ' + tblRacuni_storNazivStoritve.Value+
                           ' ( '+Trim(FormatFloat('',tblRacuni_stor['KOLICINA']))+' x '+Trim(FormatFloat('##,###,##0.00', tblRacuni_stor['CENA_SIT']))+' )');

        if Rampe_prm AND (tblRacuni_storVRSTA_STORITVE.AsInteger=5) AND JeRampeStoritev(tblRacuni_storSTORITEV_ID.AsInteger) AND (tblRacuni_storWLAN_ID.AsInteger<>0) then
          dlgPalisada.PobrisiRampe(tblRacuni_storWLAN_ID.AsInteger, dmOdjava.TekociObrat,tblRacuni_storSTORITEV_ID.AsInteger);

        if WLAN_HotSpot_prm AND (tblRacuni_storVRSTA_STORITVE.AsInteger=5) AND (tblRacuni_storWLAN_ID.AsInteger<>0) then
          dmWIFI.Sprosti_WIFI_HotSpot(tblRacuni_storWLAN_ID.AsInteger);


        tblRacuni_stor.Delete;

        IzracunajSkupajStoritve;
        frmOdjava.KontrolaZneskovnihPopustov;
        frmOdjava.PostaviSkupneVrednosti;
      end;
    end
    else if AvansJeRacun_prm AND (tblRacuni_storVRSTA_STORITVE.AsInteger=Akontac) AND
            (tblRacuniSTATUS.AsInteger=4) AND (tblRacuni_storDATUM.AsDateTime<Date) then begin
      if Prevedi_prm then
        Spor := 'Potvrdi brisanje akontacije'
      else
        Spor := 'Potrdi brisanje akontacije';
     { if SporociloPotrdi('Potrdi brisanje storitve', 'Brisanje') then  }
      if Application.MessageBox(PChar(PrevedenTekst(Spor)), PChar(PrevedenTekst('Brisanje')),
                                MB_ICONINFORMATION+MB_YESNO) = IDYES then begin

        dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                         'BRISANJE DOD.STOR-RAÈUN - R:'+
                         IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                         IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                         ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                         ' - '  +ImeGosta_1 + ' - ' + tblRacuni_storNazivStoritve.Value+
                         ' ( '+Trim(FormatFloat('',tblRacuni_stor['KOLICINA']))+' x '+Trim(FormatFloat('##,###,##0.00', tblRacuni_stor['CENA_SIT']))+' )');


        PobrisiAkontacijoPrijave;
        tblRacuni_stor.Delete;

        IzracunajSkupajStoritve;
        frmOdjava.KontrolaZneskovnihPopustov;
        frmOdjava.PostaviSkupneVrednosti;
      end;
    end
    else if Glob_SpremembaBivRac AND (tblRacuniSTATUS.AsInteger = 4) AND (tblRacuni_storVRSTA_STORITVE.AsInteger<>8) then begin
      if Prevedi_prm then
        Spor := 'Potvrdi brisanje usluge'
      else
        Spor := 'Potrdi brisanje storitve';
      if Application.MessageBox(PChar(PrevedenTekst(Spor)), PChar(PrevedenTekst('Brisanje')),
                                MB_ICONINFORMATION+MB_YESNO) = IDYES then begin

        if tblRacuni_storVRSTA_STORITVE.AsInteger >= 5 then
          VpisiStoritevPrijavi(tblRacuni_stor['VRSTA_STORITVE'],tblRacuni_stor['STORITEV_ID'],tblRacuni_stor['CENIK_AI'],
                               -tblRacuni_stor['KOLICINA'],tblRacuni_stor['CENA_SIT'],
                               tblRacuniRACUN_ID.AsInteger,tblRacuniRACUN_ZAP.AsInteger, tblRacuni_storSTR_MESTO_ID.AsInteger);

        dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                         'BRISANJE STORITVE-RAÈUN - R:'+
                         IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                         IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                         ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                         ' - '  +ImeGosta_1 + ' - ' + tblRacuni_storNazivStoritve.Value+
                         ' ( '+Trim(FormatFloat('',tblRacuni_stor['KOLICINA']))+' x '+Trim(FormatFloat('##,###,##0.00', tblRacuni_stor['CENA_SIT']))+' )');

        if JeStoritevBon(tblRacuni_storVRSTA_STORITVE.AsInteger,tblRacuni_storSTORITEV_ID.AsInteger) then
          BrisiBon(dmOdjava.tblRacuni_storBON_ID.AsString, tblRacuni_storCENA_SIT.AsFloat, 0);

        tblRacuni_stor.Delete;

        IzracunajSkupajStoritve;
        frmOdjava.KontrolaZneskovnihPopustov;
        frmOdjava.PostaviSkupneVrednosti;
      end;
    end
    else if (tblRacuni_storVRSTA_STORITVE.AsInteger in [5,6]) OR
            ((tblRacuni_storVRSTA_STORITVE.AsInteger > 6) AND StornoHotelKredit) then begin
      if Prevedi_prm then
        Spor := 'Brisanje usluge nije dozvoljeno!'+#13+#13+
                'Dali želite upis STORNO?'+#13
      else
        Spor := 'Storitve ni dovoljeno brisati!'+#13+#13+
                'Ali želite zapisati protiknjižbo izbani storitvi?'+#13;
      if Application.MessageBox(PChar(PrevedenTekst(Spor)), PChar(PrevedenTekst('Storno')),
                                MB_ICONINFORMATION+MB_YESNO) = IDYES then begin

        ZapisiProtiknjizbo;

      end;
    end

    {else if (tblRacuni_stor['VRSTA_STORITVE'] >= Dodatne) AND
            (Hotelski_prosti = 1) AND (TipRacuna = 1) then begin
      Spor := 'Potrdi odstranitev storitve';
      if Application.MessageBox(PChar(Spor), 'Odsranitev',
                                MB_ICONINFORMATION+MB_YESNO) = IDYES then begin

        dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                         'ODSTRANITEV DOD.STOR-RAÈUN - R:'+
                         IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                         IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                         ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                         ' - '  +ImeGosta_1 + ' - ' + tblRacuni_storNazivStoritve.Value);

        {PobrisiStoritevPrijave;}
        {tblRacuni_stor.Delete;

        IzracunajSkupajStoritve;
        frmOdjava.PostaviSkupneVrednosti;
      end;
    end}
    else begin
      if Prevedi_prm then
        Tekst := 'Usluge nije moguèe brisati!'
      else
        Tekst := 'Storitve ni možno brisati!';

      SplosnaNapaka(Tekst);
    end;
end;

function TfrmOdjava.ListaPrazna : boolean;
begin
  with dmOdjava do
    Result := tblRacuni_stor.BOF AND tblRacuni_stor.EOF;
end;

procedure TfrmOdjava.grdStoritevEnter(Sender: TObject);
begin
  with dmOdjava do begin
   { tblRacuni_stor.IndexFieldNames := 'RACUN_ID;RACUN_ZAP;VRSTA_STORITVE;STORITEV_ID;CENA_SIT';
    tblRacuni_stor.SetRange([tblRacuni['RACUN_ID'],tblRacuni['RACUN_ZAP']],
                            [tblRacuni['RACUN_ID'],tblRacuni['RACUN_ZAP']]);
    tblRacuni_stor.Refresh; }

    {OdpriRacunStoritve;}
  end;
end;

{----------------------------------------------------------}

procedure TfrmOdjava.PrikaziZaporednostRacuna(Sender: TObject);
begin
  with dmOdjava do
    if TipRacuna = 0 then begin
      EditZapored.Text := AnsiUpperCase(Koncni_str);
      EditZapored.Font.Color := clRed;
      DBEditRACUN_ID.Font.Color := clRed;
    end
    else if TipRacuna = 1 then begin
      EditZapored.Text := IntToStr(ZaporedniRacun) + AnsiUpperCase(Vmesni_str);
      EditZapored.Font.Color := clGreen;
      DBEditRACUN_ID.Font.Color := clGreen;
    end
    else begin
      EditZapored.Text := '';
      EditZapored.Font.Color := clBlack;
      DBEditRACUN_ID.Font.Color := clBlack;
    end;
end;

procedure TfrmOdjava.PostaviZaporednostRacuna(Sender: TObject);
begin
  with dmOdjava do
    if TipRacuna = 0 then
      TipRacuna := 1
    else
      TipRacuna := 0;

  PrikaziZaporednostRacuna(Self);
end;

procedure TfrmOdjava.OsveziZaporednostRacuna(Sender: TObject);
begin
  with dmOdjava do begin
    ZaporedniRacun := tblRacuni['RACUN_ZAP'];
    if ZaporedniRacun = 0 then
      TipRacuna := 0
    else
      TipRacuna := 1;
  end;
  PrikaziZaporednostRacuna(Self);
end;


procedure DelniPrenosStoritveDrugemuRacunu;
var
  //CurRec : array[0..2000] of Char;
//  CurRec : TRecBuf;
  Osn_cena : Double;
  Cena_old,Kolicina_old : Double;
  Cena_new,Kolicina_new : Double;
//  TempBuffer : TRecBuf;
  I : Integer;
begin
  with dmOdjava,frmOdjava,dmStor_Cenik do begin
//    tblRacuni_stor.GetCurrentRecord(CurRec);

    Cena_old := tblRacuni_storCENA_SIT.AsFloat;
    Kolicina_old := tblRacuni_storKOLICINA.AsFloat;

    Osn_cena := CenaStoritve(tblRacuni_storCENIK_AI.AsInteger,VodilnaValuta_prm);

    if (Recepcija_prm = 'HIT') OR (Recepcija_prm = 'OLIMJE') OR (Recepcija_prm='LARIX') OR (Recepcija_prm='CATEZ')OR(Recepcija_prm='DELFIN')OR(Recepcija_prm='ADRIA')OR ProcentDelitev_prm then begin
      Osn_cena := 0;
      frmDodajStor.DBEditCENA.Enabled := true;

      if Prioriteta_prm then begin
        if (tblRacuni_storVRSTA_STORITVE.AsInteger <= Dajatve) OR
           ((tblRacuni_storVRSTA_STORITVE.AsInteger > Dajatve) AND
            (Osn_cena <> 0)) then begin
          frmDodajStor.DBEditCENA.Enabled := PrivilegijOK;
          frmDodajStor.edProcent.Enabled := PrivilegijOK;
        end
        else begin
          frmDodajStor.DBEditCENA.Enabled := true;
          frmDodajStor.edProcent.Enabled := true;
        end;
      end;
    end
    else begin
      if (tblRacuni_storVRSTA_STORITVE.AsInteger <= Dajatve) OR
         ((tblRacuni_storVRSTA_STORITVE.AsInteger > Dajatve) AND
          (Osn_cena <> 0)) then
        frmDodajStor.DBEditCENA.Enabled := false
      else
        frmDodajStor.DBEditCENA.Enabled := true;
    end;

    tblRacuni_stor.Edit;

    frmDodajStor.DodajanjeDS := 1;
    if frmDodajStor.ShowModal = mrOK then begin

      if grdStoritev.SelectedRows.Count > 1 then begin

        Cena_new := tblRacuni_storCENA_SIT.AsFloat;
        Kolicina_new := tblRacuni_storKOLICINA.AsFloat;
        tblRacuni_stor.Cancel;

        with grdStoritev, grdStoritev.datasource.dataset do begin

          for I:= 0 to SelectedRows.Count-1 do begin
            GotoBookmark(TBookmark(SelectedRows.items[i]));

            Cena_old := tblRacuni_storCENA_SIT.AsFloat;
            Kolicina_old := tblRacuni_storKOLICINA.AsFloat;

            tblRacuni_stor.Edit;

            tblRacuni_storCENA_SIT.AsFloat := Cena_new;
            tblRacuni_storKOLICINA.AsFloat := Kolicina_new;

            if Kolicina_new <> 0 then
              tblRacuni_storCENA_TAKSE.AsFloat := ( (Cena_new * Kolicina_new) *                          { nova vrednost storitve }
                                                    (tblRacuni_storCENA_TAKSE.AsFloat * Kolicina_old) /  { stara vrednost takse }
                                                    (Cena_old * Kolicina_old)                            { stara vrednost storitve }
                                                   ) / Kolicina_new
            else
              tblRacuni_storCENA_TAKSE.AsFloat := 0;

            tblRacuni_stor.Post;

            if (Kolicina_old <> Kolicina_new) OR
               (Cena_old <> Cena_new) then begin

              IzvediPreracun(false);
              KopirajZapis(tblRacuni_stor);

              if btnRacun_1.Down then
                tblRacuni_stor['RACUN_ID'] := StRacuna_2
              else
                tblRacuni_stor['RACUN_ID'] := StRacuna_1;
              tblRacuni_stor['POZICIJA'] := NovaPozicija(tblRacuni_stor['RACUN_ID'],
                                                         tblRacuni_stor['RACUN_ZAP']);

              IzvediPreracun(true);
              if Osn_cena <> 0 then begin
                tblRacuni_stor['KOLICINA'] := Kolicina_old - Kolicina_new;
              end
              else begin
                if Kolicina_old <> Kolicina_new then
                  tblRacuni_stor['KOLICINA'] := Kolicina_old - Kolicina_new;

                tblRacuni_stor['CENA_SIT'] := ((Cena_old*Kolicina_old) - (Cena_new*Kolicina_new))/
                                              tblRacuni_storKOLICINA.AsInteger;

               if DeviznaCena AND (tblRacuni_storCENA_SIT.AsFloat <> 0) AND (Valuta_id_osn <> 0) then
                 tblRacuni_stor['CENA_VLT'] := Devizna_Cena(tblRacuni_storCENA_SIT.AsFloat, Valuta_id_osn)
               else if tblRacuni_stor['CENA_VLT'] <> 0 then
                 tblRacuni_stor['CENA_VLT'] := tblRacuni_stor['CENA_SIT'];

              end;

              if tblRacuni_stor['KOLICINA'] <> 0 then
                tblRacuni_storCENA_TAKSE.AsFloat := ( (tblRacuni_stor['CENA_SIT'] * tblRacuni_stor['KOLICINA']) *
                                                      (tblRacuni_storCENA_TAKSE.AsFloat * Kolicina_old) /
                                                      (Cena_old * Kolicina_old)
                                                     ) / tblRacuni_stor['KOLICINA']
              else
                tblRacuni_storCENA_TAKSE.AsFloat := 0;

              {tblRacuni_stor['CENA_VLT'] := 0;}

              tblRacuni_stor.Post;
            end;

          end;
        end;

      end
      else begin

        if tblRacuni_stor['VALUTA_ID']<>VodilnaValuta_prm then begin
          tblRacuni_stor['CENA_VLT'] := tblRacuni_stor['CENA_SIT'];
          tblRacuni_stor['CENA_SIT'] := Tolarska_Cena(tblRacuni_storCENA_VLT.AsFloat,tblRacuni_stor['VALUTA_ID']);
          DeviznaCena := true;
        end
        else if tblRacuni_stor['CENA_VLT'] <> 0 then
          tblRacuni_stor['CENA_VLT'] := tblRacuni_stor['CENA_SIT'];

        if DeviznaCena AND (tblRacuni_storCENA_SIT.AsFloat <> 0) AND (Valuta_id_osn <> 0) then begin
          tblRacuni_stor['CENA_VLT'] := Devizna_Cena(tblRacuni_storCENA_SIT.AsFloat, Valuta_id_osn);
          tblRacuni_stor['VALUTA_ID'] := Valuta_id_osn;
        end;


        Cena_new := tblRacuni_storCENA_SIT.AsFloat;
        Kolicina_new := tblRacuni_storKOLICINA.AsFloat;

  //      if Cena_new <> Cena_old then
        if Kolicina_new <> 0 then
          tblRacuni_storCENA_TAKSE.AsFloat := ( (Cena_new * Kolicina_new) *                          { nova vrednost storitve }
                                                (tblRacuni_storCENA_TAKSE.AsFloat * Kolicina_old) /  { stara vrednost takse }
                                                (Cena_old * Kolicina_old)                            { stara vrednost storitve }
                                               ) / Kolicina_new
        else
          tblRacuni_storCENA_TAKSE.AsFloat := 0;

        tblRacuni_stor.Post;

        if (Kolicina_old <> Kolicina_new) OR
           (Cena_old <> Cena_new) then begin

          IzvediPreracun(false);
          //tblRacuni_stor.Insert;
          //TempBuffer := tblRacuni_stor.ActiveBuffer;
          //Move(CurRec,TempBuffer,tblRacuni_stor.RecordSize);
          KopirajZapis(tblRacuni_stor);

          if btnRacun_1.Down then
            tblRacuni_stor['RACUN_ID'] := StRacuna_2
          else
            tblRacuni_stor['RACUN_ID'] := StRacuna_1;
          tblRacuni_stor['POZICIJA'] := NovaPozicija(tblRacuni_stor['RACUN_ID'],
                                                     tblRacuni_stor['RACUN_ZAP']);

          IzvediPreracun(true);
          if Osn_cena <> 0 then begin
            tblRacuni_stor['KOLICINA'] := Kolicina_old - Kolicina_new;
          end
          else begin
            if Kolicina_old <> Kolicina_new then
              tblRacuni_stor['KOLICINA'] := Kolicina_old - Kolicina_new;

            tblRacuni_stor['CENA_SIT'] := ((Cena_old*Kolicina_old) - (Cena_new*Kolicina_new))/
                                          tblRacuni_storKOLICINA.AsInteger;

           if DeviznaCena AND (tblRacuni_storCENA_SIT.AsFloat <> 0) AND (Valuta_id_osn <> 0) then
             tblRacuni_stor['CENA_VLT'] := Devizna_Cena(tblRacuni_storCENA_SIT.AsFloat, Valuta_id_osn)
           else if tblRacuni_stor['CENA_VLT'] <> 0 then
             tblRacuni_stor['CENA_VLT'] := tblRacuni_stor['CENA_SIT'];

          end;

          if tblRacuni_stor['KOLICINA'] <> 0 then
            tblRacuni_storCENA_TAKSE.AsFloat := ( (tblRacuni_stor['CENA_SIT'] * tblRacuni_stor['KOLICINA']) *
                                                  (tblRacuni_storCENA_TAKSE.AsFloat * Kolicina_old) /
                                                  (Cena_old * Kolicina_old)
                                                 ) / tblRacuni_stor['KOLICINA']
          else
            tblRacuni_storCENA_TAKSE.AsFloat := 0;

          {tblRacuni_stor['CENA_VLT'] := 0;}

          tblRacuni_stor.Post;
        end;
      end;

      {dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                         'VPIS DOD.STOR. V RAÈUN  - R:'+
                         IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                         IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                         ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                         ' - '  +ImeGosta_1 + ' - ' + tblRacuni_storNazivStoritve.Value);}

    end
    else
      tblRacuni_stor.Cancel;
  end;
end;

procedure PrenesiStoritevDrugemuRacunu;
var
  Izbira, I : Integer;
  PozicijaPaketa, R_id_1 : integer;

  procedure PrenesiPaketne(Poz_Pak, Nova_Poz, R1_id, R2_id, R_zap : integer);
  var
    dmSQL1:TdmSql;
  begin
    try
      dmSQL1:=TdmSql.Create(nil);

      dmSQL1.Query('select POZICIJA from RACUN_STORITVE '+
                   ' where coalesce(IZPIS_DANE,0) = 1 '+
                     ' and VRSTA_STORITVE <> 3 '+
                     ' and RACUN_ID = '+IntToStr(R1_id) +
                     ' and RACUN_ZAP='+IntToStr(R_zap)+
                     ' and CENIK_AI = '+IntToStr(Poz_Pak), 'dbRecepc');

      while not dmSQL1.SQL.EOF do begin

        dmSQL.Exec('update RACUN_STORITVE set RACUN_ID='+IntToStr(R2_id)+
                                           ', POZICIJA='+IntToStr(dmOdjava.NovaPozicija(R2_id,R_zap)) +
                                           ', CENIK_AI='+IntToStr(Nova_Poz)+
                   ' where RACUN_ID='+IntToStr(R1_id)+
                     ' and RACUN_ZAP='+IntToStr(R_zap)+
                     ' and POZICIJA='+IntToStr(dmSQL1.SQL.FieldByName('POZICIJA').AsInteger), 'dbRecepc');

        dmSQL1.SQL.Next;
      end;

    finally
      dmSQL1.Free;
    end;

  end;

begin
  with dmOdjava,frmOdjava do
    if btnRacun_1.Enabled AND btnRacun_2.Enabled then begin

      if Bally_prm AND (tblRacuni_storVREDNOST_POPUSTA.AsFloat<>0) then begin
        MessageDlg(PrevedenTekst('Prenos izbrane storitve v drugi deljeni raèun ni dovoljeno!'),mtError,[mbOk],0);
        Exit;
      end;

      {if SporociloPotrdi('Prenos storitve v drugi deljeni raèun?') then begin}

      Izbira := frmIzbiraBox.Prenos_Izbira;

      if Izbira in [1,2] then begin
        case Izbira of
          1 : begin
                 with grdStoritev, grdStoritev.datasource.dataset do begin
                   if SelectedRows.Count > 1 then begin

                     for I:= 0 to SelectedRows.Count-1 do begin
                       GotoBookmark(TBookmark(SelectedRows.items[i]));

                       if tblRacuni_storIZPIS_DANE.AsInteger<>1 then begin

                         if tblRacuni_storVRSTA_STORITVE.AsInteger=3 then
                           PozicijaPaketa := tblRacuni_storPOZICIJA.AsInteger
                         else
                           PozicijaPaketa := 0;
                         R_id_1 := tblRacuni_storRACUN_ID.AsInteger;

                         tblRacuni_stor.Edit;
                         if btnRacun_1.Down then
                           tblRacuni_stor['RACUN_ID'] := StRacuna_2
                         else
                           tblRacuni_stor['RACUN_ID'] := StRacuna_1;
                         tblRacuni_stor['POZICIJA'] := NovaPozicija(tblRacuni_stor['RACUN_ID'],
                                                                    tblRacuni_stor['RACUN_ZAP']);
                         tblRacuni_stor.Post;

                         if PozicijaPaketa<>0 then
                           PrenesiPaketne(PozicijaPaketa, tblRacuni_storPOZICIJA.AsInteger,
                                          R_id_1, tblRacuni_storRACUN_ID.AsInteger, tblRacuni_storRACUN_ZAP.AsInteger);

                       end;
                     end;
                   end
                   else begin
                     if tblRacuni_storIZPIS_DANE.AsInteger<>1 then begin

                       if tblRacuni_storVRSTA_STORITVE.AsInteger=3 then
                         PozicijaPaketa := tblRacuni_storPOZICIJA.AsInteger
                       else
                         PozicijaPaketa := 0;
                       R_id_1 := tblRacuni_storRACUN_ID.AsInteger;

                       tblRacuni_stor.Edit;
                       if btnRacun_1.Down then
                         tblRacuni_stor['RACUN_ID'] := StRacuna_2
                       else
                         tblRacuni_stor['RACUN_ID'] := StRacuna_1;
                       tblRacuni_stor['POZICIJA'] := NovaPozicija(tblRacuni_stor['RACUN_ID'],
                                                                  tblRacuni_stor['RACUN_ZAP']);
                       tblRacuni_stor.Post;

                       if PozicijaPaketa<>0 then
                         PrenesiPaketne(PozicijaPaketa, tblRacuni_storPOZICIJA.AsInteger,
                                        R_id_1, tblRacuni_storRACUN_ID.AsInteger, tblRacuni_storRACUN_ZAP.AsInteger);
                     end;
                   end;
                 end;




              end;
          2 : DelniPrenosStoritveDrugemuRacunu;
        end;

        OdpriRacunStoritve;
        IzracunajSkupajStoritve;
        KontrolaZneskovnihPopustov;
        PostaviSkupneVrednosti;
      end;
    end;
end;

procedure IzberiVrstoInVstaviNovoStoritev;
var
  Izbira : Integer;
begin
  with dmOdjava,frmOdjava do begin

    Izbira := frmIzbiraBox.VrstaSroritve_Izbira;

    case Izbira of
      1 : VstaviNovoStoritev(3);//SpreminjanjeStoritve;
      2 : VstaviNovoStoritev(4);
      3 : VstaviNovoStoritev(5);
    end;
  end;
end;

procedure OsveziStoritveInZneske;
begin
  with dmOdjava,frmOdjava do begin
    {tblRacuni_stor.IndexFieldNames := 'RACUN_ID;RACUN_ZAP;VRSTA_STORITVE;STORITEV_ID;CENA_SIT';
    tblRacuni_stor.SetRange([tblRacuni['RACUN_ID'],tblRacuni['RACUN_ZAP']],
                            [tblRacuni['RACUN_ID'],tblRacuni['RACUN_ZAP']]);
    tblRacuni_stor.Refresh;}

    OdpriRacunStoritve;
    ActiveControl := grdStoritev;

    IzracunajSkupajStoritve;
    KontrolaZneskovnihPopustov;
    PostaviSkupneVrednosti;
  end;
end;

procedure IzbiraValuteInPreracun;
var
  Valuta_id_save,ID_tip : integer;
  OznakaValute_save : string;
  Tecaj_save : Double;
  Tekst : string;
begin
  with dmOdjava do begin
    if PrikazDeviznaCena then begin
      Valuta_id_save := Valuta_id;
      OznakaValute_save := OznakaValute;
      Tecaj_save := Tecaj;
    end;

    if DeviznaCena then
      ID_tip := 1
    else
      ID_tip := 2;

    if dmTecaji.IsciTec(Date,ID_tip,true, Tecaj,Valuta_id,OznakaValute) then begin
      PrikazDeviznaCena := true;
      frmOdjava.DeviznaVrednost.Visible := true;

      if EuroAktiven_prm then   { euro - teèajnica }
        frmOdjava.DeviznaVrednost.Text := '  ' +
          FormatFloat('##,###,##0.00', tblRacuniZNESEK_RACUNA.AsFloat * Tecaj) + ' ' +OznakaValute
      else
        frmOdjava.DeviznaVrednost.Text := '  ' +
          FormatFloat('##,###,##0.00', tblRacuniZNESEK_RACUNA.AsFloat / Tecaj) + ' ' +OznakaValute;
    end
    else if PrikazDeviznaCena then begin
      if DeviznaCena then begin
        Valuta_id := Valuta_id_osn;
        Tecaj := dmTecaji.VrniTec(Date,1, Valuta_id);
        OznakaValute := dmTecaji.VrniOznakoValute(Valuta_id);

        if EuroAktiven_prm then
          frmOdjava.DeviznaVrednost.Text := '  ' +
            FormatFloat('##,###,##0.00', tblRacuniZNESEK_RACUNA.AsFloat * Tecaj) + ' ' +OznakaValute
        else
          frmOdjava.DeviznaVrednost.Text := '  ' +
            FormatFloat('##,###,##0.00', tblRacuniZNESEK_RACUNA.AsFloat / Tecaj) + ' ' +OznakaValute;
      end
      else begin
        if Prevedi_prm then
          Tekst := 'Dali ostavim preraèun u drugi valuto?'
        else
          Tekst := 'Ali obdržim preraèun v tujo valuto?';
        if SporociloPotrdi(Tekst) then begin
          Valuta_id := Valuta_id_save;
          OznakaValute := OznakaValute_save;
          Tecaj := Tecaj_save;
        end
        else begin
          frmOdjava.DeviznaVrednost.Visible := false;
          PrikazDeviznaCena := false;
          Valuta_id := 0;
          OznakaValute := '';
          Tecaj := 1;
        end;
      end;
    end;
  end;
end;

procedure IzpisInformativnegaRacuna(ID : byte);
var
  OK, SaveAutoInfo : boolean;
  Tekst : string;
begin
  if not frmOdjava.KoncnaKontrolaZneskovnihPopustov then
    Exit;


  if Recepcija_prm = 'PALACE' then begin
    SaveAutoInfo := dmOdjava.AutoInfoRacun;
    dmOdjava.AutoInfoRacun := true;
  end;

  if (ID=0) AND F10_F11_prm then begin
    OK := true;
    dmOdjava.InfoRacun := false;
  end
  else begin
    if Prevedi_prm then
      Tekst := 'Izpis informativnog raèuna?'
    else
      Tekst := 'Izpis informativnega raèuna?';

    OK := SporociloPotrdi(Tekst);
    dmOdjava.InfoRacun := true;
  end;

  if OK then
    with frmOdjava,dmOdjava do begin
      if tblRacuniSTATUS.AsInteger = 4 then begin
        tblRacuni.Post;
        PopraviStatus_stor(tblRacuni['RACUN_ID'],tblRacuni['RACUN_ZAP'], 1);
        PopraviStatus_plac(tblRacuni['RACUN_ID'],tblRacuni['RACUN_ZAP'], 1);
      end
      else
        PostaviStatusInZaporedRacuna(0);

      if Deljeni then begin
        if btnRacun_1.Down then
          Bookmark_1 := tblRacuni.Bookmark
        else
          Bookmark_2 := tblRacuni.Bookmark;
      end
      else begin
        Bookmark_1 := tblRacuni.Bookmark;
        Bookmark_2 := tblRacuni.Bookmark;
      end;

      tblRacuni.Edit;

      Kronologija_PopustiRacuna;

      if dmOdjava.InfoRacun then
        dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                         'IZPIS INFO RAÈUNA       - R:'+
                         IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                         IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                         ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                         ' - ' +ImeGosta_1 +
                         ' znesek: '  +FormatFloat('###,###,##0.00',tblRacuniZNESEK_RACUNA.AsFloat))
      else
        dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                         'IZPIS RAÈUNA (F10)      - R:'+
                         IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                         IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                         ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                         ' - ' +ImeGosta_1 +
                         ' znesek: '  +FormatFloat('###,###,##0.00',tblRacuniZNESEK_RACUNA.AsFloat));

      dmOdjava.tblRacuni_stor.DisableControls;
      if Racun_IT_prm then
        ObdelajIzpisRacuna_IT(StRacuna_1,StRacuna_2)
      else if Racun_Ozek_prm AND (tblRacuni['HOTEL_PROST']=2) then begin
        frmOpraviTiskanje.TiskajOzekTiskalnik(tblRacuniRACUN_ID.AsInteger,tblRacuniRACUN_ZAP.AsInteger);
        KreirajInObdelajIzpisRacuna(StRacuna_1,StRacuna_2, 0);
      end
      else
        KreirajInObdelajIzpisRacuna(StRacuna_1,StRacuna_2, 0);
      dmOdjava.tblRacuni_stor.EnableControls;
      dmOdjava.OdpriRacunStoritve;
    end;

  dmOdjava.InfoRacun := false;

  if Recepcija_prm = 'PALACE' then begin
    dmOdjava.AutoInfoRacun := SaveAutoInfo;
  end;
end;

procedure TfrmOdjava.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_Escape : if SestavaRacuna.Enabled then
                  Close;
  end;
end;

procedure TfrmOdjava.DBEditDATUM_DOKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  Tekst : string;
begin
  if Prevedi_prm then
    Tekst := 'Prekid obrade raèuna'
  else
    Tekst := 'Prekinitev sestave raèuna';

  case Key of
    VK_Escape : if SporociloPotrdi(Tekst) then begin
                  Key := 0;
                  if dmOdjava.tblRacuni.State = dsEdit then begin
                    dmOdjava.tblRacuni.Cancel;
                    VrniSifro('RACUN_ID', dmOdjava.tblRacuni['RACUN_ID']);
                    dmOdjava.tblRacuni.Delete;
                  //  DeleteRacun(Racun,Zapored);
                  end
                  else
                    dmOdjava.tblRacuni.Cancel;
                  AktivirajMenu;
                end;
    VK_F2     : if ActiveControl = EditSoba then
                  with dmOdjava do begin
                    wstblProstori.Close;
                    wstblProstori.paramByName('Obr').AsInteger:=dmOdjava.TekociObrat;
                    wstblProstori.Open;
                    if ListaZasedenihSob.Execute AND (wstblProstoriPROSTOR_ID.Value <> 0) then
                      EditSoba.Text := IntToStr(wstblProstori['PROSTOR_ID']);
                    wstblProstori.Close;
                  end;
  end;
end;

procedure TfrmOdjava.pnlRacunKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  Tekst : string;

  function DovoljenInsert : boolean;
  begin
    Result := true;

    if (Recepcija_prm = 'BLED_GHT') then begin
      if (dmOdjava.Hotelski_prosti < 2) AND (dmOdjava.tblRacuniSTATUS.AsInteger <> 4) then
        Result := Glob_InsertDSRac;
    end;

  end;

begin
  with dmOdjava do
    case Key of
      VK_F3     : if btnPrijave.Enabled then begin
                    ActiveControl := grdStoritev;
                    Key := 0;
                    PrikaziPovezanePrijava(StRacuna_1);
                    IzracunajSkupajPlacila;
                    OsveziStoritveInZneske;
                  end;
      VK_F1     : if btnDevizF.Enabled then begin
                    Key := 0;
                    btnDevizFClick(Self);
                  end;
      VK_F4     : if btnZapored.Enabled AND
                     (not ReadOnly) AND (Hotelski_prosti < 2) then begin
                    Key := 0;
                    PostaviZaporednostRacuna(Self);
                  end;
      VK_F5     : if btnPlacila.Enabled then begin
                    ActiveControl := grdStoritev;
                    Key := 0;
                    KontrolirajChipKart;
                    KontrolirajKopalniPlasc;
                    frmPlacila.AktivirajPlacilo;
                    if SAVA_Tocka_prm then
                      PostaviSkupneVrednosti
                    else if Bally_prm then begin
                      if dmOdjava.tblRacuniSTATUS.AsInteger in [0,4] then
                        PostaviPodatkeRacuna;
                      PostaviSkupneVrednosti;
                    end;
                    PostaviGumbe(true);
                  end;
      VK_F6     : if btnIzpis.Enabled then begin
                    ActiveControl := grdStoritev;
                    Key := 0;

                    if OpombaRacuna_OK then
                      IzpisiInZakljuciRacun(Self, 1, true)
                    else begin
//                      Label23.Caption := PrevedenTekst('Opomba raèuna ob predèasnem odhodu');
                      OdpriOpombo;
                    end;
                  end;
      VK_F7     : if btnDelitev.Enabled then begin
                    ActiveControl := grdStoritev;
                    Key := 0;
                    IzpisiInZakljuciRacun(Self, 2, true);
                  end;
      VK_F8     : if btnNosilec.Enabled then begin
                    ActiveControl := grdStoritev;
                    Key := 0;
                    frmNosilec.DolociNazivNosilca;
                    if SAVA_Tocka_prm then begin
                      PostaviSkupneVrednosti;
                      PostaviVidnostPZ;
                    end
                    else if Bally_prm then begin
                      PoisciBallyGosta(2);
                    end;

                  end;
      VK_F9     : if btnPreracun.Enabled then begin
                    ActiveControl := grdStoritev;
                    Key := 0;
                    IzbiraValuteInPreracun;
                  end;
      VK_F10    : if btnInfo.Enabled then begin
                    ActiveControl := grdStoritev;
                    Key := 0;
                    IzpisInformativnegaRacuna(0);
                  end;
      {VK_F11    : if btnInfo1.Enabled then begin
                    ActiveControl := grdStoritev;
                    Key := 0;
                    IzpisInformativnegaRacuna(1);
                  end;}
      VK_F11    : if btnUpd_TG.Enabled then begin
                    ActiveControl := grdStoritev;
                    Key := 0;
                    btnUpd_TGClick(Sender);
                  end;
      VK_F12    : if btnUpd_SG.Enabled then begin
                    ActiveControl := grdStoritev;
                    Key := 0;
                    btnUpd_SGClick(Sender);
                  end;
      VK_F2     : if (not ReadOnly) then begin
                    if (ActiveControl = DBEditPOPUST_ID_1) OR (ActiveControl = DBLookupComboBox1) then begin
                      Key := 0;
                      ActiveControl := DBLookupComboBox1;
                      DBLookupComboBox1.DropDown;
                    end
                    else if (ActiveControl =  DBEditPOPUST_ID_2) OR (ActiveControl = DBLookupComboBox2) then begin
                      Key := 0;
                      ActiveControl := DBLookupComboBox2;
                      DBLookupComboBox2.DropDown;
                    end
                    else if (ActiveControl =  DBEditPOPUST_ID_3) OR (ActiveControl = DBLookupComboBox3) then begin
                      Key := 0;
                      ActiveControl := DBLookupComboBox3;
                      DBLookupComboBox3.DropDown;
                    end
                    else if (ActiveControl =  DBEditPOPUST_ID_4) OR (ActiveControl = DBLookupComboBox4) then begin
                      Key := 0;
                      ActiveControl := DBLookupComboBox4;
                      DBLookupComboBox4.DropDown;
                    end
                    else if (ActiveControl =  DBEditZNES_POP_1) then begin
                      Key := 0;
                      PomocZneskovniPopust(1);
                    end
                    else if (ActiveControl =  DBEditZNES_POP_2) then begin
                      Key := 0;
                      PomocZneskovniPopust(2);
                    end
                    else if (ActiveControl =  DBEditZNES_POP_3) then begin
                      Key := 0;
                      PomocZneskovniPopust(3);
                    end
                    else if (ActiveControl =  DBEditZNES_POP_4) then begin
                      Key := 0;
                      PomocZneskovniPopust(4);
                    end
                    else begin
                      ActiveControl := grdStoritev;
                      if btnPTT.Enabled then begin
                        Key := 0;
                        btnPTTClick(Self);
                      end;
                    end;
                  end;
      VK_Escape : if btnEscape.Enabled AND
                     {not (((ActiveControl = DBLookupComboBox1) AND (DBLookupComboBox1.ListVisible)) OR
                           ((ActiveControl = DBLookupComboBox2) AND (DBLookupComboBox2.ListVisible)) OR
                           ((ActiveControl = DBLookupComboBox3) AND (DBLookupComboBox3.ListVisible)) OR
                           ((ActiveControl = DBLookupComboBox4) AND (DBLookupComboBox4.ListVisible)))) then}
                     (ActiveControl <> DBLookupComboBox1) AND
                     (ActiveControl <> DBLookupComboBox2) AND
                     (ActiveControl <> DBLookupComboBox3) AND
                     (ActiveControl <> DBLookupComboBox4) then begin

                    ActiveControl := grdStoritev;
                    if dmOdjava.Deljeni AND (dmOdjava.tblRacuniSTATUS.AsInteger <> 4) AND
                       ((not btnRacun_1.Enabled) OR (not btnRacun_2.Enabled)) then begin
                      if Prevedi_prm then
                        Tekst := 'Prekid obrade deobe raèuna ni dozvoljeno'
                      else
                        Tekst := 'Prekinitev obdelave deljenega raèuna ni dovoljeno';

                      SplosnaNapaka(Tekst);
                      //if SporociloPotrdi(Tekst) then begin
                        ActiveControl := grdStoritev;
                        Key := 0;
                        IzpisiInZakljuciRacun(Self, 1, true);
                        //IzpisiInZakljuciRacun(Self, 3, true);
                      //end;
                    end
                    else begin
                      if Prevedi_prm then
                        Tekst := 'Prekid obrade raèuna'
                      else
                        Tekst := 'Prekinitev sestave raèuna';

                      if SporociloPotrdi(Tekst) then begin
                        Key := 0;
                        PrekiniObdelavoRacuna;
                      end;
                    end;
                  end;
      VK_Delete : if (ActiveControl=grdStoritev) AND (not ListaPrazna) AND
                     (not ReadOnly) AND (btnPlacila.Enabled) then begin
                    Key := 0;
                    PobrisiZapisStoritve;
                  end;
      VK_Insert : if (not ReadOnly) AND (btnPlacila.Enabled) then begin
                    ActiveControl := grdStoritev;
                    Key := 0;
                    if Glob_SpremembaBivRac AND (tblRacuniSTATUS.AsInteger = 4) then
                      IzberiVrstoInVstaviNovoStoritev
                    else if DovoljenInsert then
                      VstaviNovoStoritev(5);
                    ActiveControl := grdStoritev;
                  end;
      VK_RETURN : if (ActiveControl=grdStoritev) AND (not ListaPrazna) AND
                     (not ReadOnly) AND (btnPlacila.Enabled) then begin
                    Key := 0;
                    if ((AvansJeRacun_prm AND (tblRacuni_storVRSTA_STORITVE.AsInteger=Akontac)) OR
                        (Glob_SpremembaBivRac AND (tblRacuniSTATUS.AsInteger = 4) AND (tblRacuni_storVRSTA_STORITVE.AsInteger<>8))) AND
                       (grdStoritev.SelectedRows.Count<=1) then begin
                      SpreminjanjeStoritve;
                      ActiveControl := grdStoritev;
                    end
                    else if Deljeni then begin
                      PrenesiStoritevDrugemuRacunu;
                      ActiveControl := grdStoritev;
                    end;
                  end;
    end;

  if (ssCtrl in Shift) and (Key=VK_Delete) then
    Key := 0;
end;

procedure TfrmOdjava.pnl_VKRShow(Sender: TObject);
begin
  if ReadOnly then begin
    Panel8.Enabled := false;
    btn_zapripaketinfo.SetFocus;
  end
  else begin
    Panel8.Enabled := true;
    cxDBDateEdit1.SetFocus;
  end;
end;

procedure TfrmOdjava.FormKeyPress(Sender: TObject; var Key: Char);
begin
 {if ((ActiveControl = DBLookupComboBox1) AND (DBLookupComboBox1.ListVisible)) OR
     ((ActiveControl = DBLookupComboBox2) AND (DBLookupComboBox2.ListVisible)) OR
     ((ActiveControl = DBLookupComboBox3) AND (DBLookupComboBox3.ListVisible)) OR
     ((ActiveControl = DBLookupComboBox4) AND (DBLookupComboBox4.ListVisible)) then
    Exit;}

  if Key = #13 then begin                        { if it's an enter key }
    Key := #0;                                   { eat enter key }
    Perform(WM_NEXTDLGCTL, 0, 0);                { move to next control }
  end;
end;

procedure TfrmOdjava.grdStoritevDblClick(Sender: TObject);
begin
  if (not ListaPrazna) AND (not ReadOnly) AND dmOdjava.Deljeni then
    PrenesiStoritevDrugemuRacunu;
end;

procedure TfrmOdjava.btnIzpisClick(Sender: TObject);
begin
  ActiveControl := grdStoritev;

  if OpombaRacuna_OK then
    IzpisiInZakljuciRacun(Self, 1, true)
  else begin
//    Label23.Caption := PrevedenTekst('Opomba raèuna ob predèasnem odhodu');
    OdpriOpombo;
  end;
end;

procedure TfrmOdjava.btnDelitevClick(Sender: TObject);
begin
  ActiveControl := grdStoritev;
  IzpisiInZakljuciRacun(Self, 2, true);
end;

procedure TfrmOdjava.PoisciBallyGosta(Operac : byte);
var
  G_id : Double;
  id_gosta : string;
begin
  if BallyGost_id_Check_prm then begin

    id_gosta := FloatToStr(dmOdjava.tblRacuniGOST_ID.AsFloat);

    G_id := 0;
    try
      G_id := StrToFloat(FloatToStr(StrToFloat(copy(id_gosta , 3, 14))) + copy(id_gosta ,1,2));
    except
    end;
      //acct = to_char(to_number(substr(id_gosta , 3, 14))) || substr(id_gosta ,1,2)

    if (G_id <> 0) AND
       ( ((Operac=2) AND (dmOdjava.Hotelski_prosti = 2)) OR
         ((Operac<>2) AND (dmOdjava.Hotelski_prosti <> 2)) ) then begin
      if dmOdjava.BallyGostOK(G_id, false, true, true) then begin
        dmOdjava.BallyGost_id_Old := dmOdjava.BallyGost_id;
        lblBallyStat.Caption := dmOdjava.BallyGost_Klub;

        if Operac=1 then
          btnZapored.Enabled := true;

      end
      else
        lblBallyStat.Caption := '';
    end;
  end;
end;

procedure TfrmOdjava.btnNosilecClick(Sender: TObject);
begin
  frmNosilec.DolociNazivNosilca;
  if SAVA_Tocka_prm then begin
    PostaviSkupneVrednosti;
    PostaviVidnostPZ;
  end
  else if Bally_prm then begin
    PoisciBallyGosta(2);
  end;

end;

procedure TfrmOdjava.btnLyonessClick(Sender: TObject);
begin
  frmNosilec.DolociLyoness;
end;

procedure TfrmOdjava.btnVKRClick(Sender: TObject);
begin
  pnl_VKR.Show;
end;

procedure TfrmOdjava.btnPreracunClick(Sender: TObject);
begin
  ActiveControl := grdStoritev;
  IzbiraValuteInPreracun;
end;

procedure TfrmOdjava.SproziMirovanje;
var
  Tekst : string;
begin
  V_mirovanje := false;

  if (Recepcija_prm = 'KRKA_ZDR') AND (dmOdjava.tblRacuniOPOMBA.AsString = '') then
     Exit;

  if Prevedi_prm then
    Tekst := 'Potvrdi upis raèuna u mirovanje'
  else
    Tekst := 'Potrdi postavitev raèuna v mirovanje';

  if SporociloPotrdi(Tekst) then begin
    IzpisiInZakljuciRacun(Self, 4, true);
  end;
end;

procedure TfrmOdjava.btnMirovanjeClick(Sender: TObject);
var
  Tekst : string;
begin
  ActiveControl := grdStoritev;
  with dmOdjava do
    if (TipRacuna = 0) AND
       ((Recepcija_prm<>'HIT') OR ((Recepcija_prm='HIT') AND (tblRacuniPlacano.AsFloat=0))) then begin
       {((Hotelski_prosti = 0) OR (Hotelski_prosti = 2)) then begin}

      if V_mirovanje AND
        ((Recepcija_prm<>'KRKA_ZDR') OR ((Recepcija_prm='KRKA_ZDR') AND (dmOdjava.tblRacuniOPOMBA.AsString<>''))) then
        SproziMirovanje

      else begin
        V_mirovanje := true;
        if (Recepcija_prm='KRKA_ZDR') OR (tblRacuniOPOMBA.AsString = '') then begin
          if Prevedi_prm then
            Label23.Caption := PrevedenTekst('Opomena raèuna za upis raèuna u mirovanje')
          else
            Label23.Caption := PrevedenTekst('Opomba raèuna ob postavitvi v mirovanje');
          OdpriOpombo;
        end
        else
          SproziMirovanje;
      end;

    end
    else begin
      if TipRacuna <> 0 then begin
        if Prevedi_prm then
          Tekst := 'Mirovanje moguèe je samo za konaèni raèun!'
        else
          Tekst := 'Mirovanje je dovoljeno samo za konèni raèun!';
      end
      else begin
        if Prevedi_prm then
          Tekst := 'Raèun veè ima naplatu. Mirovanje nije moguèe!'
        else
          Tekst := 'Raèun je že plaèan. Mirovanje ni dovoljeno!';
      end;

      SplosnaNapaka(Tekst);
    end;
      {SplosnaNapaka('Mirovanje je dovoljeno samo za konèni hotelski raèun!');}
end;

procedure TfrmOdjava.btnRazdeliRacClick(Sender: TObject);
var
  Tekst : string;
begin
  if Prevedi_prm then
    Tekst := 'Potrdi razdelitev raèuna v mirovanju!'
  else
    Tekst := 'Potrdi razdelitev raèuna v mirovanju!';

  if SporociloPotrdi(Tekst) then begin
    dmOdjava.Deljeni := true;
    PostaviGumbe(true);

    dmOdjava.RazdeliRacun;
  end;
end;

procedure TfrmOdjava.btnInfoClick(Sender: TObject);
begin
  ActiveControl := grdStoritev;
  IzpisInformativnegaRacuna(0);
end;

procedure TfrmOdjava.btnInfo1Click(Sender: TObject);
begin
  ActiveControl := grdStoritev;
  IzpisInformativnegaRacuna(1);
end;


function TfrmOdjava.PrekinitevObdelave:Boolean;
  { prekinitev obdelave raèuna }
var
  Tekst : string;
begin
//  if (ActiveControl = DBLookupComboBox1) or (ActiveControl = DBEditPOPUST_ID_1) then
//    KontrolaPopusta_1(Self)
//  else if (ActiveControl = DBLookupComboBox2) or (ActiveControl = DBEditPOPUST_ID_2) then
//    KontrolaPopusta_2(Self)
//  else if (ActiveControl = DBLookupComboBox3) or (ActiveControl = DBEditPOPUST_ID_3) then
//    KontrolaPopusta_3(Self)
//  else if (ActiveControl = DBLookupComboBox4) or (ActiveControl = DBEditPOPUST_ID_4) then
//    KontrolaPopusta_4(Self);

  if (ActiveControl = DBLookupComboBox1) or (ActiveControl = DBEditPOPUST_ID_1) or
     (ActiveControl = DBLookupComboBox2) or (ActiveControl = DBEditPOPUST_ID_2) or
     (ActiveControl = DBLookupComboBox3) or (ActiveControl = DBEditPOPUST_ID_3) or
     (ActiveControl = DBLookupComboBox4) or (ActiveControl = DBEditPOPUST_ID_4) then
    ActiveControl := grdStoritev;


  if Prevedi_prm then
    Tekst := 'Prekid obrade raèuna'
  else
    Tekst := 'Prekinitev sestave raèuna';

  if pnlGlava.Enabled then begin
    if SporociloPotrdi(Tekst) then begin
      if dmOdjava.tblRacuni.State = dsEdit then begin
        dmOdjava.tblRacuni.Cancel;
        VrniSifro('RACUN_ID', dmOdjava.tblRacuni['RACUN_ID']);
        dmOdjava.tblRacuni.Delete;
       // DeleteRacun(Racun,Zapored);
      end
      else
        dmOdjava.tblRacuni.Cancel;
      AktivirajMenu;
    end;
  end
  else if dmOdjava.Deljeni AND (dmOdjava.tblRacuniSTATUS.AsInteger <> 4) AND
          ((not btnRacun_1.Enabled) OR (not btnRacun_2.Enabled)) then begin
    if Prevedi_prm then
      Tekst := 'Prekid obrade deobe raèuna ni dozvoljeno'
    else
      Tekst := 'Prekinitev obdelave deljenega raèuna ni dovoljeno';

    SplosnaNapaka(Tekst);
    //if SporociloPotrdi(Tekst) then begin
      IzpisiInZakljuciRacun(Self, 1, true);
      //IzpisiInZakljuciRacun(Self, 3, true);
    //end;
  end
  else if SporociloPotrdi(Tekst) then begin
    result:=True;
    PrekiniObdelavoRacuna;
  end;
end;

procedure TfrmOdjava.btnPlacilaClick(Sender: TObject);
begin
  ActiveControl := grdStoritev;
  KontrolirajChipKart;
  KontrolirajKopalniPlasc;
  frmPlacila.AktivirajPlacilo;
  if SAVA_Tocka_prm then
    PostaviSkupneVrednosti
  else if Bally_prm then begin
    if dmOdjava.tblRacuniSTATUS.AsInteger in [0,4] then
      PostaviPodatkeRacuna;
    PostaviSkupneVrednosti;
  end;

  PostaviGumbe(true);
end;

procedure TfrmOdjava.btnDevizFClick(Sender: TObject);
begin
  if btnDevizF.Enabled then begin
    if dmOdjava.tblRacuni['VRSTA_PROMETA_ID']=1 then
      dmOdjava.tblRacuni['VRSTA_PROMETA_ID']:=0
    else
      dmOdjava.tblRacuni['VRSTA_PROMETA_ID']:=1;
    PostaviGumbe(true);
  end;
end;

procedure TfrmOdjava.btnZaporedClick(Sender: TObject);
begin
  if (not ReadOnly) AND (dmOdjava.Hotelski_prosti < 2) then
    PostaviZaporednostRacuna(Self);
end;

function TfrmOdjava.PodatkiVKR_OK(Fokus:boolean) : boolean;
begin
  with dmOdjava do
    if (tblRacuni['F_DATUMIZDAJE_VKR'] = null) AND
       (tblRacuni['F_STEVILKA_VKR'] = null) AND
       (tblRacuni['F_SET_VKR'] = null) AND
       (tblRacuni['F_SERIAL_VKR'] = null) then
      Result := true

    else if (tblRacuni['F_DATUMIZDAJE_VKR'] = null) then begin
      Result := false;
      if Fokus then
        cxDBDateEdit1.SetFocus;
    end

    else if (tblRacuni['F_STEVILKA_VKR'] = null) OR (Length(tblRacuniF_STEVILKA_VKR.AsString)<1)then begin
      Result := false;
      if Fokus then
        cxDBTextEdit1.SetFocus;
    end

    else if (tblRacuni['F_SET_VKR'] = null) OR (Length(tblRacuniF_SET_VKR.AsString)<>2)then begin
      Result := false;
      if Fokus then
        cxDBTextEdit2.SetFocus;
    end

    else if (tblRacuni['F_SERIAL_VKR'] = null) OR (Length(tblRacuniF_SERIAL_VKR.AsString)<>12)then begin
      Result := false;
      if Fokus then
        cxDBTextEdit3.SetFocus;
    end

    else
      Result := true;

  if (not Result) AND (not Fokus) then
    MessageDlg(PrevedenTekst('Izpis raèuna ni dovoljen! Nepopolni podatki vezane knjige raèunov.'),mtError,[mbOk],0);

end;

procedure TfrmOdjava.btn_OpombaClick(Sender: TObject);
//var
//  Izvor : TIzvor;
begin
//  LoadOpombe;

//  with Izvor do begin
//    Cenik := 0; //sqlGostiCENIK_ID.AsInteger;
//    Pogodba := dmOdjava.StPogodbe;
//    Rezervac := dmOdjava.StRezerv;
//    Dolocilo := dmOdjava.StDolocila;
//    Prijava := dmOdjava.tblRacuniPRIJAVA_ID.AsInteger;
//    Gost := dmOdjava.tblRacuniGOST_ID.AsFloat;
//    Racun := dmOdjava.tblRacuniRACUN_ID.AsInteger;
//  end;
//
//  dmOpombe.OpombaInit := true;
//  dlgOpombe.SetZapisIzvor(Izvor);
//  dlgOpombe.SetIzvor(7);  //raèun
//  dlgOpombe.SetTip(5);    //odjava
//  dlgOpombe.SetID(dmOdjava.tblRacuniRACUN_ID.AsInteger,0);
//  dmOpombe.OpombaInit := false;
//
//  if dlgOpombe.Visible then
//    dlgOpombe.RefreshOpombe();
//  dlgOpombe.Show;
end;

procedure TfrmOdjava.btn_zapripaketinfoClick(Sender: TObject);
begin
  if PodatkiVKR_OK(true) then
    pnl_VKR.Hide;
end;

procedure TfrmOdjava.btnPrijaveClick(Sender: TObject);
begin
  PrikaziPovezanePrijava(dmOdjava.StRacuna_1);
  dmOdjava.IzracunajSkupajPlacila;
  OsveziStoritveInZneske;
end;

procedure TfrmOdjava.btnPTTClick(Sender: TObject);
begin
  with dmOdjava do

    try
      if frmImpulzi = nil then begin
        frmImpulzi:=TfrmImpulzi.create(self);
        KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmImpulzi');
        Prevedi_formo(12, frmImpulzi);
      end;

      frmImpulzi.ObdelajImpulze(StrToInt(EditSoba.Text),
                                tblRacuniPRIJAVA_ID.AsInteger,
                                tblRacuniRACUN_ID.AsInteger,
                                tblRacuniRACUN_ZAP.AsInteger);
    finally
      frmImpulzi.Free;
      frmImpulzi:=Nil;
    end;


  OsveziStoritveInZneske;
end;

{----------------------------------------------------------}

function PlacnikIzPogodeOK(RezId,DolId,PogId : LongInt; var Pog,Pl,RP,O_id,DN : LongInt; var Prov : Double) : boolean;
begin
  Result := false;
  try
    with dmOdjava do begin

      if DolociloRez_Placnik_prm and (RezId<>0) then
        dmSQL.Query(KonvertSQL.Prevedi_SQL(
                    'select REZERVACIJA.POGODBA_ID, REZERVACIJA.NOSILEC_ID as R_O_ID, POGODBA.OSEBA_ID as P_O_ID, '+
                           'REZERVACIJA.NAR_PARTNER_ID as R_PLAC_ID, POGODBA.NAR_PARTNER_ID as P_PLAC_ID, REZERV_DOLOCILA.NAR_PARTNER_ID as RD_PLAC_ID, '+
                           'POGODBA.ROK_PLACILA,POGODBA.ZNE_PROVIZIJA1,POGODBA.NAC_OBRAC_PRO, POGODBA.DN_AI '+
                    'from REZERVACIJA '+
                        ' left outer join REZERV_DOLOCILA on REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID '+
                                                       ' and REZERV_DOLOCILA.DOLOCILO_ID = '+IntToStr(DolId) +
                        ' left outer join POGODBA on POGODBA.POGODBA_ID = REZERVACIJA.POGODBA_ID '+
                    'where REZERVACIJA.REZERVACIJA_ID='+IntToStr(RezId)), 'dbRecepc')
      else if RezId<>0 then
        dmSQL.Query(KonvertSQL.Prevedi_SQL(
                    'select REZERVACIJA.POGODBA_ID, REZERVACIJA.NOSILEC_ID as R_O_ID, POGODBA.OSEBA_ID as P_O_ID, '+
                           'REZERVACIJA.NAR_PARTNER_ID as R_PLAC_ID, POGODBA.NAR_PARTNER_ID as P_PLAC_ID, 0.0 as RD_PLAC_ID, '+
                           'POGODBA.ROK_PLACILA,POGODBA.ZNE_PROVIZIJA1,POGODBA.NAC_OBRAC_PRO, POGODBA.DN_AI '+
                    'from REZERVACIJA '+
                        ' left outer join POGODBA on POGODBA.POGODBA_ID = REZERVACIJA.POGODBA_ID '+
                    'where REZERVACIJA.REZERVACIJA_ID='+IntToStr(RezId)), 'dbRecepc')
      else
        dmSQL.Query(KonvertSQL.Prevedi_SQL(
                    'select POGODBA.POGODBA_ID, 0.0 as R_O_ID, POGODBA.OSEBA_ID as P_O_ID, '+
                           '0.0 as R_PLAC_ID, POGODBA.NAR_PARTNER_ID as P_PLAC_ID, 0.0 as RD_PLAC_ID, '+
                           'POGODBA.ROK_PLACILA,POGODBA.ZNE_PROVIZIJA1,POGODBA.NAC_OBRAC_PRO, POGODBA.DN_AI '+
                    'from POGODBA '+
                    'where POGODBA.POGODBA_ID='+IntToStr(PogId)), 'dbRecepc');


      if (not dmSQL.Prazno) then begin
        Pog := dmSQL.SQL.FieldByName('POGODBA_ID').AsInteger;

        if dmSQL.SQL.FieldByName('RD_PLAC_ID').AsInteger <> 0 then
          Pl := dmSQL.SQL.FieldByName('RD_PLAC_ID').AsInteger
        else if dmSQL.SQL.FieldByName('R_PLAC_ID').AsInteger <> 0 then
          Pl := dmSQL.SQL.FieldByName('R_PLAC_ID').AsInteger
        else
          Pl := dmSQL.SQL.FieldByName('P_PLAC_ID').AsInteger;

        RP := dmSQL.SQL.FieldByName('ROK_PLACILA').AsInteger;
        DN := dmSQL.SQL.FieldByName('DN_AI').AsInteger;

        if (dmSQL.SQL.FieldByName('P_O_ID').Value <> Null) AND PrometNosilec_pog_prm then
           {(PrometNosilec_pog_prm OR (dmSQL.SQL.FieldByName('R_O_ID').AsInteger=0)) then}
          O_id := dmSQL.SQL.FieldByName('P_O_ID').AsInteger
        else
          O_id := dmSQL.SQL.FieldByName('R_O_ID').AsInteger;

        if dmSQL.SQL.FieldByName('ZNE_PROVIZIJA1').Value <> Null then begin
          Prov := dmSQL.SQL.FieldByName('ZNE_PROVIZIJA1').AsFloat;
          if dmSQL.SQL.FieldByName('NAC_OBRAC_PRO').Value <> Null then
            Provizija_BN_Pog := dmSQL.SQL.FieldByName('NAC_OBRAC_PRO').AsInteger;
        end
        else
          Prov := -1;

        Result := true;
      end;
    end;
  except
  end;
end;

procedure KontrolaGosta(Prijava : LongInt; var Prijavljen : boolean;
                        var Gost : double;
                        var Skup,Rez,Dol,Pogodb,Plac,RPlac,Nosil, DN_AI : LongInt;
                        var Proviz : double);
var
  Pog,Pl,Nos,RP,DN : LongInt;
  Prov : Double;
begin
  with dmOdjava do begin
    dmSQL.Query('select GOST_ID,SKUPINA_ID,REZERVACIJA_ID,POSTAVKA_ID,PRIJAVLJEN,OSEBA_ID,NOSILEC_ID,POGODBA_ID from PRIJAVA '+
                'where OBRAT_ID='+IntToStr(dmOdjava.TekociObrat)+
                  ' and PRIJAVA_ID='+IntToStr(Prijava), 'dbRecepc');
    if (not dmSQL.Prazno) then begin
      Gost := dmSQL.SQL.FieldByName('GOST_ID').Value;
      Skup := dmSQL.SQL.FieldByName('SKUPINA_ID').AsInteger;
      Rez  := dmSQL.SQL.FieldByName('REZERVACIJA_ID').AsInteger;
      Dol  := dmSQL.SQL.FieldByName('POSTAVKA_ID').AsInteger;
      Pogodb := dmSQL.SQL.FieldByName('POGODBA_ID').AsInteger;;
      DN_AI  := 0;
      Prijavljen := dmSQL.SQL.FieldByName('PRIJAVLJEN').AsString = 'D';
      Nosil := dmSQL.SQL.FieldByName('NOSILEC_ID').AsInteger;
      Proviz := -1;
      Plac := Skup;
      RPlac:= 0;

      if ((Rez <> 0) OR (Pogodb<>0)) AND PlacnikIzPogodeOK(Rez,Dol,Pogodb, Pog,Pl,RP,Nos,DN,Prov) then begin
        Pogodb := Pog;
        if (Pl<>0) AND (Plac<>Pl) then
          Plac := Pl;

        if (Nos<>0) then
          Nosil  := Nos;

        RPlac:= RP;
        DN_AI:= DN;
        Proviz := Prov;
      end;

    end
    else begin
      Gost := 0;
      Skup := 0;
      Rez  := 0;
      Dol  := 0;
      Pogodb := 0;
      Plac := 0;
      RPlac:= 0;
      Nosil:= 0;
      DN_AI:= 0;
      Proviz := -1;
      Prijavljen := false;
    end;
  end;
end;

{----------------------------------------------------------}
function IzbranGostaIzListeOK(Prijavljen,VsiObrati : boolean) : boolean;
var
  Gost_id : double;

  function PrijavaOK : boolean;
  begin
    Result := false;
    with dmOdjava do begin
      if dmSQL.SQL.FieldByName('OBRAT_ID').AsInteger <> dmOdjava.TekociObrat then begin
        if VsiObrati then begin
          if SporociloPotrdi('Gost je prijavljen v drugem obratu! Potrdi izbiro gosta drugega obrata ') then begin
            tblRacuni['PRIJAVA_ID'] := dmSQL.SQL.FieldByName('PRIJAVA_ID').AsInteger;
            Result := true;
          end;
        end
        else
          SplosnaNapaka('Gost je prijavljen v drugem obratu!')
      end
      else begin
        tblRacuni['PRIJAVA_ID'] := dmSQL.SQL.FieldByName('PRIJAVA_ID').AsInteger;
        Result := true;
      end;
    end;
  end;

  function PrijavaObstaja : boolean;
  var
    Tekst : string;
  begin
    Result := false;
    if Prevedi_prm then
      Tekst := 'Prijava odabranog gosta ne postoji!'
    else
      Tekst := 'Prijava izbranega gosta ne obstaja!';

    with dmOdjava do begin
      dmSQL.Query('select PRIJAVA_ID,OBRAT_ID from PRIJAVA '+
                  'where PRIJAVLJEN='+#39+'D'+#39+
                   ' and GOST_ID='+FloatToStr(Gost_id), 'dbRecepc');
      dmSQL.SQL.Last;
      if (not dmSQL.Prazno) then begin          { prijava obstaja }
        Result := PrijavaOK;
      end

      else if not Prijavljen then begin         { poisci neprijavljenega gosta }
        dmSQL.Query('select PRIJAVA_ID,OBRAT_ID from PRIJAVA '+
                    'where PRIJAVLJEN='+#39+'N'+#39+
                     ' and GOST_ID='+FloatToStr(Gost_id)+
                     ' and OBRAT_ID='+IntToStr(dmOdjava.TekociObrat)+
                    ' order by PRIJAVA_ID' , 'dbRecepc');
        dmSQL.SQL.Last;
        if (not dmSQL.Prazno) then begin          { prijava obstaja }
          Result := PrijavaOK;
        end
        else                                      { neprijavljen gost ne obstaja }
          SplosnaNapaka(Tekst);
      end

      else                                        { prijavljen gost ne obstaja }
        SplosnaNapaka(Tekst);
    end;
  end;

  function Gost_OK : boolean;
  begin
    Result := true;
    with dmOdjava do begin
      if Prijavljen then
        Gost_id := wsqlGostiGOST_ID.Value
      else
        Gost_id := 0; //wstblGostiGOST_ID.Value;   IAN_FD_FIX

      Result := Gost_id <> 0;
    end;
  end;

  procedure IzberiGostaHIT;
  var
    st_gosta : double;
    drzava:integer;
    naziv,naslov,kraj,rojen,opomba,spol:string;
  begin
    Result := false;
    if ListaVsehGostov(st_gosta,naziv,naslov,kraj,rojen,opomba,drzava,spol) then begin
      Gost_id := st_gosta;
      Result := PrijavaObstaja;
    end;
  end;

begin
  Result := false;

  with dmOdjava do begin
    IzvediPreracun(false);

    if frmOdjava.GostDirekt=0 then begin

      {if ((Recepcija_prm = 'HIT') OR (Recepcija_prm = 'CATEZ') OR (Recepcija_prm = 'DELFIN') OR (Recepcija_prm = 'LARIX') OR (Recepcija_prm = 'TERME_MB') OR (Recepcija_prm = 'ADRIA') OR
          (Recepcija_prm = 'PALACE') OR (Recepcija_prm = 'BLED_GHT') OR (Recepcija_prm = 'OLIMJE') OR (Recepcija_prm = 'UNIOR')) AND (not Prijavljen) then begin}
      if not Prijavljen then begin

        IzberiGostaHIT
      end

      else begin
        if Prijavljen then begin
          wsqlGosti.Close;
          if VsiObrati AND (Recepcija_prm='PALACE') then begin
            wsqlGosti.paramByName('OdObr').AsInteger:=0;
            wsqlGosti.paramByName('DoObr').AsInteger:=99999999;
          end
          else if (Recepcija_prm='PALACE')OR(Recepcija_prm='HIT')OR(Recepcija_prm='OLIMJE')OR(Recepcija_prm='LARIX')OR(Recepcija_prm='BLED_GHT')OR
                  (Recepcija_prm='CATEZ')OR(Recepcija_prm='DELFIN')OR(Recepcija_prm='ADRIA')OR(Recepcija_prm='KRKA_ZDR')OR(not VecObratov_prm)  then begin
            wsqlGosti.paramByName('OdObr').AsInteger:=dmOdjava.TekociObrat;
            wsqlGosti.paramByName('DoObr').AsInteger:=dmOdjava.TekociObrat;
          end
          else begin
            wsqlGosti.paramByName('OdObr').AsInteger:=0;
            wsqlGosti.paramByName('DoObr').AsInteger:=99999999;
          end;
          wsqlGosti.Open;
          ListaGostov.LookupTable := wsqlGosti;
        end
        else begin

          //wstblGosti.Refresh; IAN_FD_FIX
          //ListaGostov.LookupTable := wstblGosti; IAN_FD_FIX
        end;

        if ListaGostov.Execute AND Gost_OK then begin
          Result := PrijavaObstaja;
        end;
        wsqlGosti.Close;

      end;
    end
    else begin
      Gost_id := frmOdjava.GostDirekt;
      frmOdjava.GostDirekt := 0;
      Result := PrijavaObstaja;
    end;

    IzvediPreracun(true);
  end;
end;


{-------------------- dolocitev racuna nosilca -----------------------------}
function PopustNiDovoljenZaPrenos(Pop_ID : Integer) : boolean;
var
  K_Nivo : string;
  Stat : integer;
begin
  Result := false;

  if PopustCRM_id_prm <> 0 then
    Result := Pop_ID = PopustCRM_id_prm;

  if (not Result) AND Bally_prm then
    Result := dmOdjava.JePrivilegePopust(Pop_ID,K_Nivo);

  if (not Result) then begin
    Stat := 0;
    dmSQL.Query('select NAZIV,STATUS from POPUST where POPUST_ID='+IntToStr(Pop_ID), 'dbRecepc');
    if not dmSQL.Prazno then
      Stat :=   dmSQL.SQL.FieldByName('STATUS').AsInteger;
    Result := Stat in [98,99];
  end;

end;

procedure DolociRacunNosilca(Prijava : LongInt; Auto : boolean);
var
  Odprt_napaka : boolean;
  StGost : double;
  Prijavljen : boolean;
  DolgDeljenega : Double;
  DolgZaporedni : Integer;

  function ObstajaDelniRacun(Prijava : LongInt; var Odprt  : boolean) : boolean;
  var
    RokPlac : LongInt;

    procedure PostaviNoviRacun;
    begin
      with dmOdjava do begin
        KontrolaGosta(tblRacuni['PRIJAVA_ID'], Prijavljen,StGost,
                                               StSkupine,StRezerv,StDolocila,StPogodbe,StPlacnik,RokPlac,
                                               Nosilec,DelovniNalogPog, ProvizijaPog);

        PrviRacun := true;
        ZaporedniRacun := 1;
        if (Predplacilo) OR (OdjaviGosta) OR (PosameznaStoritev) OR
           (ProstiRac_Vmesni_prm AND (Hotelski_prosti = 1) AND Prijavljen)  {04.04.2019 - 03.11.2025} then
//           {((Hotelski_prosti = 1) AND Prijavljen)  04.04.2019} then
          TipRacuna := 1
        else
          TipRacuna := 0;

        IzvediPreracun(true);
        tblRacuni['GOST_ID'] := StGost;
        IzvediPreracun(false);

        tblRacuni['PROSTOR_ID'] := tblRacuniSobaGosta.AsInteger;
        tblRacuni['JEZIK_SK'] := tblRacuniJezikovnaSkupina.AsInteger;


        if Hotelski_prosti = 2 then
          tblRacuni['DATUM_OD'] := Date
        else
          tblRacuni['DATUM_OD'] := Int(tblRacuni['BivaOd']);  {dodan Int - 5.1.2000}

        if Predplacilo AND (tblRacuni['BivaDo']>Date) then
          tblRacuni['DATUM_DO'] := tblRacuni['BivaDo']
        else
          tblRacuni['DATUM_DO'] := Date;
        if PosameznaStoritev then
          tblRacuni['DATUM_DO'] := tblRacuni['DATUM_OD'];

        tblRacuni['DATUM_RACUNA'] := Now;
        tblRacuni['DATUM_DDV'] := tblRacuni['DATUM_RACUNA'];
        tblRacuni['STARI_DOLG'] := 0;
        tblRacuni['STATUS'] := 0;
        tblRacuni['HOTEL_PROST'] := Hotelski_prosti;
        tblRacuni['PARTNER_ID'] := StPlacnik;
        if StPlacnik<>0 then begin
          if RokPlac=0 then
            tblRacuni['ROK_PLACILA'] := RokPlacilaPartnerja(StPlacnik)
          else
            tblRacuni['ROK_PLACILA'] := RokPlac;
        end;

        tblRacuni['SKUPINA_ID'] := StSkupine;
        tblRacuni['NOSILEC_ID'] := Nosilec;
        tblRacuni['OBRAT_ID'] := dmOdjava.TekociObrat;
        tblRacuni['OSEBA_ID'] := TekocaOseba;
        IzvediPreracun(true);

        ImeGosta_1 := tblRacuniImeGosta.Value;

        Odprt_napaka := false;
        Result := false;
      end;
    end;

    procedure PostaviNoviVmesniRacun;
    begin
      with dmOdjava do begin
        KontrolaGosta(tblRacuni['PRIJAVA_ID'], Prijavljen,StGost,
                                               StSkupine,StRezerv,StDolocila,StPogodbe,StPlacnik,RokPlac,
                                               Nosilec,DelovniNalogPog, ProvizijaPog);

        PrviRacun := false;
        ZaporedniRacun := tblRacuni['RACUN_ZAP'];
//        if (Hotelski_prosti = 1) {AND (not Prijavljen) 04.04.2019} then
        if (Hotelski_prosti = 1) AND ((not ProstiRac_Vmesni_prm) OR (ProstiRac_Vmesni_prm and (not Prijavljen))) {04.04.2019} then
          TipRacuna := 0
        else
          TipRacuna := 1;

        IzvediPreracun(true);
        tblRacuni['GOST_ID'] := tblRacuni_pom['GOST_ID'];
        IzvediPreracun(false);

        tblRacuni['PROSTOR_ID'] := tblRacuniSobaGosta.AsInteger;
        tblRacuni['JEZIK_SK'] := tblRacuniJezikovnaSkupina.AsInteger;

        tblRacuni['OBRAT_ID'] := dmOdjava.TekociObrat;
        {tblRacuni['OBRAT_ID'] := tblRacuni_pom['OBRAT_ID'];}
        tblRacuni['OSEBA_ID'] := TekocaOseba;
        tblRacuni['DATUM_OD'] := tblRacuni_pom['DATUM_DO'];
        if Predplacilo AND (tblRacuni['BivaDo']>Date) then
          tblRacuni['DATUM_DO'] := tblRacuni['BivaDo']
        else
          tblRacuni['DATUM_DO'] := Date;
        if PosameznaStoritev then
          tblRacuni['DATUM_DO'] := tblRacuni['DATUM_OD'];
        tblRacuni['DATUM_RACUNA'] := Now;
        tblRacuni['DATUM_DDV'] := tblRacuni['DATUM_RACUNA'];

        if KoncniRezime_prm OR PrivzetiDNZ_DZ_prm OR Auto then
          tblRacuni['TIP_PLACILO_ID'] := tblRacuni_pom['TIP_PLACILO_ID'];

        {if DolgZaporedni < ZaporedniRacun-1 then
          DolgDeljenega := 0;}

        tblRacuni['STARI_DOLG'] := tblRacuni_pom['DOLG_RACUNA'] + DolgDeljenega;
        tblRacuni['STATUS'] := 0;
        tblRacuni['HOTEL_PROST'] := tblRacuni_pom['HOTEL_PROST'];
        tblRacuni['PARTNER_ID']  := tblRacuni_pomPARTNER_ID.AsInteger;
        tblRacuni['ROK_PLACILA'] := tblRacuni_pom['ROK_PLACILA'];
        tblRacuni['SKUPINA_ID']  := tblRacuni_pomSKUPINA_ID.AsInteger;
        tblRacuni['NOSILEC_ID']  := tblRacuni_pomNOSILEC_ID.AsInteger;
        tblRacuni['OPOMBA'] := tblRacuni_pom['OPOMBA'];
        tblRacuni['POPUST_ID_1'] := tblRacuni_pom['POPUST_ID_1'];
        tblRacuni['POPUST_ID_2'] := tblRacuni_pom['POPUST_ID_2'];
        tblRacuni['POPUST_ID_3'] := tblRacuni_pom['POPUST_ID_3'];
        tblRacuni['POPUST_ID_4'] := tblRacuni_pom['POPUST_ID_4'];

        tblRacuni['PROC_POPUST_1'] := tblRacuni_pom['PROC_POPUST_1'];
        tblRacuni['PROC_POPUST_2'] := tblRacuni_pom['PROC_POPUST_2'];
        tblRacuni['PROC_POPUST_3'] := tblRacuni_pom['PROC_POPUST_3'];
        IzvediPreracun(true);
        tblRacuni['PROC_POPUST_4'] := tblRacuni_pom['PROC_POPUST_4'];

        if (tblRacuniPOPUST_ID_1.Value <> 0) AND PopustNiDovoljenZaPrenos(tblRacuniPOPUST_ID_1.AsInteger) then begin
          tblRacuni['POPUST_ID_1'] := Null;
          tblRacuni['PROC_POPUST_1'] := Null;
        end;
        if (tblRacuniPOPUST_ID_2.Value <> 0) AND PopustNiDovoljenZaPrenos(tblRacuniPOPUST_ID_2.AsInteger) then begin
          tblRacuni['POPUST_ID_2'] := Null;
          tblRacuni['PROC_POPUST_2'] := Null;
        end;
        if (tblRacuniPOPUST_ID_3.Value <> 0) AND PopustNiDovoljenZaPrenos(tblRacuniPOPUST_ID_3.AsInteger) then begin
          tblRacuni['POPUST_ID_3'] := Null;
          tblRacuni['PROC_POPUST_3'] := Null;
        end;
        if (tblRacuniPOPUST_ID_4.Value <> 0) AND PopustNiDovoljenZaPrenos(tblRacuniPOPUST_ID_4.AsInteger) then begin
          tblRacuni['POPUST_ID_4'] := Null;
          tblRacuni['PROC_POPUST_4'] := Null;
        end;


        ImeGosta_1 := tblRacuniImeGosta.Value;

        Odprt_napaka := false;
        Result := true;
      end;
    end;

{    function StevilkaDrugegaRac : LongInt;

    begin
      while not Bt.Eof AND (vRacuniD.rPrijava=Prijava)
                       AND (vRacuniD.rSifra=StRac1) do
        BtStat:=Bt.BtGetNext(blNolock);

      if not Bt.Eof AND (vRacuniD.rPrijava=Prijava)
                    AND (vRacuniD.rSifra<>StRac1)
                    AND (vRacuniD.rStatus<>3) then

        StevilkaDrugegaRac:=vRacuniD.rSifra
      else
        StevilkaDrugegaRac:=0;
    end;

    function StevilkaDrugegaRacInDolg(var D_2 : extended) : LongInt;

    var St : LongInt;

    begin
      StevilkaDrugegaRacInDolg:=0;
      D_2:=0;

      while not Bt.Eof AND (vRacuniD.rPrijava=Prijava)
                       AND (vRacuniD.rSifra=StRac1) do
        BtStat:=Bt.BtGetNext(blNolock);

      if not Bt.Eof AND (vRacuniD.rPrijava=Prijava)
                    AND (vRacuniD.rSifra<>StRac1) then begin

        St:=vRacuniD.rSifra;
        with vRacuniK do begin
          rPrijava:=Prijava;
          rSifra1 :=St;
          rStZap1 :=$FF;
        end;
        BtStat:=Bt.BtGetLessEq(blNolock,NIL);
        if not Bt.Eof AND (vRacuniD.rPrijava=Prijava)
                      AND (vRacuniD.rSifra=St) then begin

          with vRacuniD do begin
            if rStatus=3 then
              repeat
                BtStat:=Bt.BtGetPrevious(blNolock);
              until Bt.Eof OR (rPrijava<>Prijava)
                           OR (rSifra<>St)
                           OR (rStatus<>3);

            if not Bt.Eof AND (rPrijava=Prijava)
                          AND (rSifra=St) then begin
              StevilkaDrugegaRacInDolg:=St;
              D_2:=rDolg;
            end;
          end;
        end;
      end;
    end;    }

    procedure KontrolaDeljenegaRacuna;
    var
      Dolg : Double;
      Tekst : string;
      MaxID : integer;
    begin
      with dmOdjava,frmOdjava do begin
        MaxID := tblRacuni_pomRACUN_ZAP.AsInteger;
        while (not tblRacuni_pom.EOF) AND ((tblRacuni_pom['RACUN_ID'] = StRacuna_1) OR
                                           (tblRacuni_pom['STATUS'] = 3)) do begin
          tblRacuni_pom.Next;

          if (not tblRacuni_pom.EOF) AND (tblRacuni_pom['RACUN_ID'] = StRacuna_1) AND
                                         (tblRacuni_pom['STATUS'] <> 3) then
            MaxID := tblRacuni_pomRACUN_ZAP.AsInteger;
        end;

        if not tblRacuni_pom.EOF AND (tblRacuni_pom['RACUN_ID'] <> StRacuna_1) AND
                                     (tblRacuni_pom['STATUS'] <> 3) then begin

          if dmOdjava.Deljeni then begin
            StRacuna_2 := tblRacuni_pom['RACUN_ID'];
            Deljeni := true;

            repeat
              Dolg := tblRacuni_pomDOLG_RACUNA.AsFloat;
              DolgZaporedni := tblRacuni_pomRACUN_ZAP.AsInteger;
              tblRacuni_pom.Next;
            until tblRacuni_pom.EOF OR (tblRacuni_pom['RACUN_ID'] <> StRacuna_2) OR
                                       (tblRacuni_pom['STATUS'] = 3);
            if Dolg <> 0 then
              DolgJeOdprt := MaxID = DolgZaporedni;
          end
          else begin
            StRacuna_2 := tblRacuni_pom['RACUN_ID'];
            Deljeni := true;

            repeat
              Dolg := tblRacuni_pomDOLG_RACUNA.AsFloat;
              DolgZaporedni := tblRacuni_pomRACUN_ZAP.AsInteger;
              tblRacuni_pom.Next;
            until tblRacuni_pom.EOF OR (tblRacuni_pom['RACUN_ID'] <> StRacuna_2) OR
                                       (tblRacuni_pom['STATUS'] = 3);
            {tblRacuni_pom.Last;}

            if Dolg = 0 then begin
              Deljeni := false;
              StRacuna_2 := 0;
            end
            else begin
              Deljeni := false;
              StRacuna_2 := 0;
              if MaxID = DolgZaporedni then
                DolgDeljenega := Dolg;

              {if Prevedi_prm then
                Tekst := 'Obstaja neplaèan deljeni raèun! Ali združim stroške?'
              else
                Tekst := 'Obstaja neplaèan deljeni raèun! Ali združim stroške?';
              if NapakaPotrdi(Tekst) then begin
                Deljeni := false;
                StRacuna_2 := 0;
                DolgDeljenega := Dolg;
              end;}
            end;
          end;
        end
        else begin
          {Deljeni := false;}
          StRacuna_2 := 0;
        end;
      end;
    end;

  begin     { ObstajaDelniRacun }
    Odprt_napaka := false;
    Result := false;
    with dmOdjava,frmOdjava do begin

      tblRacuni_pom.SQL.Text :=
          'select RACUN_ID, RACUN_ZAP, HOTEL_PROST, STATUS, PRIJAVA_ID, GOST_ID, OBRAT_ID,'+
                 'OSEBA_ID, DATUM_OD, DATUM_DO, DATUM_RACUNA,'+
                 'POPUST_ID_1, PROC_POPUST_1, VR_PROC_POPUST_1, ZNESEK_POPUST_1,'+
                 'POPUST_ID_2, PROC_POPUST_2, VR_PROC_POPUST_2, ZNESEK_POPUST_2,'+
                 'POPUST_ID_3, PROC_POPUST_3, VR_PROC_POPUST_3, ZNESEK_POPUST_3,'+
                 'POPUST_ID_4, PROC_POPUST_4, VR_PROC_POPUST_4, ZNESEK_POPUST_4,'+
                 'VRED_DAJATEV, STARI_DOLG, DOLG_RACUNA, ZNESEK_RACUNA, TIP_PLACILO_ID,'+
                 'PARTNER_ID, SKUPINA_ID, OPOMBA, DOKUMENT_ID, NOSILEC_ID, ROK_PLACILA'+
           ' from RACUNI '+
          ' where HOTEL_PROST = ' + IntToStr(Hotelski_prosti) +
            ' AND PRIJAVA_ID = ' + IntToStr(Prijava) +
          ' order by HOTEL_PROST,PRIJAVA_ID,STATUS,RACUN_ID,RACUN_ZAP';
      tblRacuni_pom.Open;
      tblRacuni_pom.First;

      //tblRacuni_pom.IndexFieldNames := 'HOTEL_PROST;PRIJAVA_ID;STATUS;RACUN_ID;RACUN_ZAP';
      //tblRacuni_pom.Refresh;
      {tblRacuni_pom.CancelRange;}
      //tblRacuni_pom.SetRange([Hotelski_prosti,Prijava],
      //                       [Hotelski_prosti,Prijava]);
      //tblRacuni_pom.First;

      if (not tblRacuni_pom.EOF) AND (tblRacuni_pom['STATUS']<>3) {AND
                                     (tblRacuni_pom['RACUN_ZAP']<>0)} then begin
                                       { raèun prijave je najden }

        if tblRacuni_pom['STATUS'] = 0 then begin
          tblRacuni['RACUN_ID'] := tblRacuni_pom['RACUN_ID'];
          tblRacuni['RACUN_ZAP'] := tblRacuni_pom['RACUN_ZAP'];
          StRacuna_1 := tblRacuni['RACUN_ID'];
          StRacuna_zap := tblRacuni['RACUN_ZAP'];

          if (Hotelski_prosti = 0) then begin
            Deljeni := true;             { za pravilno testiranje }
            KontrolaDeljenegaRacuna;
          end
          else begin
            StRacuna_2 := 0;
            Deljeni := false;
          end;

          Odprt_napaka := true;        { obstaja odprti raèun - gremo ven }
          Result := true;
        end

        else if (Hotelski_prosti = 1) AND
                (tblRacuni_pom['RACUN_ZAP'] = 0) then begin
          PostaviNoviRacun;            { konèni prosti raèun - tvori novega }
        end

        else begin                     { poišèemo zaporednost raèuna }
          tblRacuni['RACUN_ID'] := tblRacuni_pom['RACUN_ID'];
          StRacuna_1 := tblRacuni_pom['RACUN_ID'];

          KontrolaDeljenegaRacuna;

          tblRacuni_pom.SQL.Text :=
              'select RACUN_ID, RACUN_ZAP, HOTEL_PROST, STATUS, PRIJAVA_ID, GOST_ID, OBRAT_ID,'+
                     'OSEBA_ID, DATUM_OD, DATUM_DO, DATUM_RACUNA,'+
                     'POPUST_ID_1, PROC_POPUST_1, VR_PROC_POPUST_1, ZNESEK_POPUST_1,'+
                     'POPUST_ID_2, PROC_POPUST_2, VR_PROC_POPUST_2, ZNESEK_POPUST_2,'+
                     'POPUST_ID_3, PROC_POPUST_3, VR_PROC_POPUST_3, ZNESEK_POPUST_3,'+
                     'POPUST_ID_4, PROC_POPUST_4, VR_PROC_POPUST_4, ZNESEK_POPUST_4,'+
                     'VRED_DAJATEV, STARI_DOLG, DOLG_RACUNA, ZNESEK_RACUNA, TIP_PLACILO_ID,'+
                     'PARTNER_ID, SKUPINA_ID, OPOMBA, DOKUMENT_ID, NOSILEC_ID, ROK_PLACILA'+
               ' from RACUNI '+
              ' where RACUN_ID = ' + IntToStr(tblRacuni['RACUN_ID']) +
              ' order by RACUN_ID,RACUN_ZAP';
          tblRacuni_pom.Open;
          tblRacuni_pom.Last;

          //tblRacuni_pom.IndexFieldNames := 'RACUN_ID;RACUN_ZAP';
          //tblRacuni_pom.CancelRange;
          //tblRacuni_pom.SetRange([tblRacuni['RACUN_ID']],[tblRacuni['RACUN_ID']]);
          //tblRacuni_pom.Last;

          if tblRacuni_pom.BOF then begin
            Odprt_napaka := true;             { èudna situacija }
            Result := false;
          end
          else begin
            tblRacuni['RACUN_ZAP'] := tblRacuni_pom['RACUN_ZAP'] + 1;
            StRacuna_zap := tblRacuni['RACUN_ZAP'];

            if tblRacuni_pom['STATUS'] = 3 then begin
              repeat
                tblRacuni_pom.Prior;
              until tblRacuni_pom.BOF OR (tblRacuni_pom['STATUS'] <> 3);
            end;

            if tblRacuni_pom.BOF then begin
              Odprt_napaka := true;             { èudna situacija }
              Result := false;
            end

            else                    { postavitev vrednosti iz vmesnega }
              PostaviNoviVmesniRacun;
          end;
        end;
      end
      else                { prijava nima raèuna }
        PostaviNoviRacun;
    end;
  end;

  procedure PobrisiOdprtiRacun;
  var
    Zapored : LongInt;
    Tekst : string;
  begin
    with dmOdjava,frmOdjava do begin
      Zapored := tblRacuni['RACUN_ZAP'];
      tblRacuni.Cancel;
      OdpriRacun(StRacuna_1,StRacuna_2,Zapored);
      if tblRacuni.Locate('RACUN_ID;RACUN_ZAP',
                          VarArrayOf([StRacuna_1,Zapored]),[]) then begin
        try
          if Oracle AND Transaction_prm then begin
            dmSQL.Exec('COMMIT', 'dbRecepc');
            dmBazeROS.dbRecepcija.Commit;

            if dmBazeROS.dbRecepcija.InTransaction then begin
              dmBazeROS.dbRecepcija.Commit;
              SplosnaNapaka('Zakjuèek odjave gosta zaseda drugi uporabnik! POSKUSI PONOVNO.');
              Exit;
            end;
          end;
        except
        end;

        if Oracle AND Transaction_prm then
          dmBazeROS.dbRecepcija.StartTransaction;
        Bookmark_1 := tblRacuni.Bookmark;

        try
          if Deljeni then begin
            if (StRacuna_2<>0) AND (tblRacuni.Locate('RACUN_ID;RACUN_ZAP',
                                   VarArrayOf([StRacuna_2,Zapored]),[])) then begin
              Bookmark_2 := tblRacuni.Bookmark;
              PobrisiTekociRacun(false);
            end
            else begin
              Deljeni := false;
              PobrisiTekociRacun(false);
            end;
          end

          else
            PobrisiTekociRacun(false);

          if Oracle AND Transaction_prm then
            dmBazeROS.dbRecepcija.Commit;

        except
          if Oracle AND Transaction_prm then
            dmBazeROS.dbRecepcija.Rollback;
          if Prevedi_prm then
            Tekst := 'Greška kot brisanja raèuna!'
          else
            Tekst := 'Napaka pri brisanju raèuna!';

          SplosnaNapaka(Tekst);
        end; {try}

      end;

      AktivirajMenu;
    end;
  end;

var
  Tekst : string;
begin      { DolociRacunNosilca }
  IzvediPreracun(false);
  DolgDeljenega := 0;
  DolgZaporedni := 0;
  frmOdjava.DolgJeOdprt := true;

  if not ObstajaDelniRacun(Prijava, Odprt_napaka) then begin

    if Odprt_napaka then begin
      with dmOdjava do begin
        if Prevedi_prm then
          Tekst := 'Greška kot sastava raèuna!'
        else
          Tekst := 'Napaka pri sestavi raèuna!';

        SplosnaNapaka(Tekst);
        tblRacuni.Cancel;
        AktivirajMenu;
      end;
    end
    else if dmOdjava.PrijavaJePovezana(Prijava) then begin
      with dmOdjava do begin
        if Prevedi_prm then
          Tekst := NazivGosta_prijava(Prijava)+PrevedenTekst(' (br. prijave ')+IntToStr(Prijava)+
                                               PrevedenTekst(') je veè vezan u raèunu br. ')+
                   IntToStr(sqlPovezane_prij['RACUN_ID'])+PrevedenTekst(' - nosilac ')+NazivGosta_IzRacuna(sqlPovezane_prij['RACUN_ID'])+'!'
        else
          Tekst := NazivGosta_prijava(Prijava)+PrevedenTekst(' (št. prijave ')+IntToStr(Prijava)+
                                               PrevedenTekst(') je že povezan v raèunu št. ')+
                   IntToStr(sqlPovezane_prij['RACUN_ID'])+PrevedenTekst(' - nosilec ')+NazivGosta_IzRacuna(sqlPovezane_prij['RACUN_ID'])+'!';

        Application.MessageBox(PChar(Tekst),
                               PChar(PrevedenTekst('Napaka')),
                               MB_ICONHAND+MB_OK);
        tblRacuni.Cancel;
        AktivirajMenu;
      end;
    end
    else
      with frmOdjava do begin
        PrikaziZaporednostRacuna(frmOdjava);
        if not Auto then begin
          if ((dmOdjava.Hotelski_prosti = 1) AND (not Prijavljen)) OR dmOdjava.PosameznaStoritev then begin
            ObdelajVsebinoRacuna(false,false);
          end
          else
            ObdelajVsebinoRacuna(true,false);
            {ActiveControl := DBEditDATUM_DO;}
        end;
      end;
  end
  else begin
    if Odprt_napaka then begin
      if Prevedi_prm then
        Tekst := 'RAÈUN ZA GOSTA JE VEÈ U OBRADI! '+#13+
                 'PROVERI, DALI JE TA RAÈUN U OBRADIN NA DRUGOM RADNOM MESTU! '+#13+#13+
                 'DALI NAPUŠTAM OBRADU RAÈUNA? '
      else
        Tekst := 'OBSTAJA ODPRTI RAÈUN! '+#13+
                 'PREVERI, ALI JE TA RAÈUN V OBDELAVI NA DRUGI DELOVNI POSTAJI! '+#13+#13+
                 'ALI ZAPUSTIM RAÈUN? ';

      if SporociloPotrdi(Tekst) then begin
        dmOdjava.tblRacuni.Cancel;
        AktivirajMenu;
      end
      else begin
        if Prevedi_prm then
          Tekst := 'RAÈUN BIÈE BRISAN! PONOVI SESTAV RAÈUN.'
        else
          Tekst := 'RAÈUN BO POBRISAN! PONOVNO SESTAVI RAÈUN.';

        SplosnaNapaka(Tekst);
        PobrisiOdprtiRacun;
      end;
    end
    else
      with frmOdjava do begin
        PrikaziZaporednostRacuna(frmOdjava);
        if not Auto then begin
          if ((dmOdjava.Hotelski_prosti = 1) AND (not Prijavljen)) OR dmOdjava.PosameznaStoritev then begin
            ObdelajVsebinoRacuna(false,false);
          end
          else
            ObdelajVsebinoRacuna(true,false);
            {ActiveControl := DBEditDATUM_DO;}
        end;
      end;
  end;
  IzvediPreracun(true);
end;

{----------------------------------------------------------}

procedure ZapisiDrugiRacun;
//var
  //CurRec : array[0..2000] of Char;
//  CurRec : TRecBuf;
//  TempBuffer : TRecBuf;

  procedure PostaviNoviVmesniRacun;
  begin
    with dmOdjava do begin
      tblRacuni['OBRAT_ID'] := dmOdjava.TekociObrat;
      tblRacuni['DATUM_OD'] := tblRacuni_pom['DATUM_DO'];

      if KoncniRezime_prm OR PrivzetiDNZ_DZ_prm then
        tblRacuni['TIP_PLACILO_ID'] := tblRacuni_pom['TIP_PLACILO_ID'];

      if frmOdjava.DolgJeOdprt then
        tblRacuni['STARI_DOLG'] := tblRacuni_pom['DOLG_RACUNA']
      else
        tblRacuni['STARI_DOLG'] := 0;
      tblRacuni['PARTNER_ID']  := tblRacuni_pomPARTNER_ID.AsInteger;
      tblRacuni['ROK_PLACILA'] := tblRacuni_pom['ROK_PLACILA'];
      tblRacuni['SKUPINA_ID']  := tblRacuni_pomSKUPINA_ID.AsInteger;
      tblRacuni['NOSILEC_ID']  := tblRacuni_pomNOSILEC_ID.AsInteger;
      tblRacuni['OPOMBA'] := tblRacuni_pom['OPOMBA'];
      tblRacuni['POPUST_ID_1'] := tblRacuni_pom['POPUST_ID_1'];
      tblRacuni['POPUST_ID_2'] := tblRacuni_pom['POPUST_ID_2'];
      tblRacuni['POPUST_ID_3'] := tblRacuni_pom['POPUST_ID_3'];
      tblRacuni['POPUST_ID_4'] := tblRacuni_pom['POPUST_ID_4'];

      tblRacuni['PROC_POPUST_1'] := tblRacuni_pom['PROC_POPUST_1'];
      tblRacuni['PROC_POPUST_2'] := tblRacuni_pom['PROC_POPUST_2'];
      tblRacuni['PROC_POPUST_3'] := tblRacuni_pom['PROC_POPUST_3'];
      tblRacuni['PROC_POPUST_4'] := tblRacuni_pom['PROC_POPUST_4'];

      if (tblRacuniPOPUST_ID_1.Value <> 0) AND PopustNiDovoljenZaPrenos(tblRacuniPOPUST_ID_1.AsInteger) then begin
        tblRacuni['POPUST_ID_1'] := Null;
        tblRacuni['PROC_POPUST_1'] := Null;
      end;
      if (tblRacuniPOPUST_ID_2.Value <> 0) AND PopustNiDovoljenZaPrenos(tblRacuniPOPUST_ID_2.AsInteger) then begin
        tblRacuni['POPUST_ID_2'] := Null;
        tblRacuni['PROC_POPUST_2'] := Null;
      end;
      if (tblRacuniPOPUST_ID_3.Value <> 0) AND PopustNiDovoljenZaPrenos(tblRacuniPOPUST_ID_3.AsInteger) then begin
        tblRacuni['POPUST_ID_3'] := Null;
        tblRacuni['PROC_POPUST_3'] := Null;
      end;
      if (tblRacuniPOPUST_ID_4.Value <> 0) AND PopustNiDovoljenZaPrenos(tblRacuniPOPUST_ID_4.AsInteger) then begin
        tblRacuni['POPUST_ID_4'] := Null;
        tblRacuni['PROC_POPUST_4'] := Null;
      end;


    end;
  end;

  procedure PostaviDeljeniVmesniRacun;
  begin
    with dmOdjava do begin
      tblRacuni_pom.SQL.Text :=
          'select RACUN_ID, RACUN_ZAP, HOTEL_PROST, STATUS, PRIJAVA_ID, GOST_ID, OBRAT_ID,'+
                 'OSEBA_ID, DATUM_OD, DATUM_DO, DATUM_RACUNA,'+
                 'POPUST_ID_1, PROC_POPUST_1, VR_PROC_POPUST_1, ZNESEK_POPUST_1,'+
                 'POPUST_ID_2, PROC_POPUST_2, VR_PROC_POPUST_2, ZNESEK_POPUST_2,'+
                 'POPUST_ID_3, PROC_POPUST_3, VR_PROC_POPUST_3, ZNESEK_POPUST_3,'+
                 'POPUST_ID_4, PROC_POPUST_4, VR_PROC_POPUST_4, ZNESEK_POPUST_4,'+
                 'VRED_DAJATEV, STARI_DOLG, DOLG_RACUNA, ZNESEK_RACUNA, TIP_PLACILO_ID,'+
                 'PARTNER_ID, SKUPINA_ID, OPOMBA, DOKUMENT_ID, NOSILEC_ID, ROK_PLACILA'+
           ' from RACUNI '+
          ' where RACUN_ID = ' + IntToStr(StRacuna_2) +
          ' order by RACUN_ID,RACUN_ZAP';
      tblRacuni_pom.Open;
      tblRacuni_pom.Last;

      //tblRacuni_pom.IndexFieldNames := 'RACUN_ID;RACUN_ZAP';
      //tblRacuni_pom.CancelRange;
      //tblRacuni_pom.SetRange([StRacuna_2],[StRacuna_2]);
      //tblRacuni_pom.Last;

      if not tblRacuni_pom.BOF then begin
        {tblRacuni['RACUN_ZAP'] := tblRacuni_pom['RACUN_ZAP'] + 1;}
        tblRacuni['RACUN_ZAP'] := ZaporedniRacun;

        if tblRacuni_pom['STATUS'] = 3 then begin
          repeat
            tblRacuni_pom.Prior;
          until tblRacuni_pom.BOF OR (tblRacuni_pom['STATUS'] <> 3);
        end;

        if not tblRacuni_pom.BOF then
          PostaviNoviVmesniRacun;   { postavitev vrednosti iz vmesnega }
      end;
    end;
  end;

begin
  with dmOdjava do begin
    //tblRacuni.GetRecord(CurRec,gmCurrent,true);
    //tblRacuni.GetCurrentRecord(CurRec);
    //tblRacuni.Insert;
    {tblRacuni.Append;}
    //TempBuffer := tblRacuni.ActiveBuffer;
    //Move(CurRec,TempBuffer,tblRacuni.RecordSize);

    frmOdjava.KopirajZapis(tblRacuni);

    if (tblRacuniRACUN_ZAP.Value = 0) OR (StRacuna_2=0) then begin

      PrvicDeljeni := (tblRacuniRACUN_ZAP.Value<>0) AND (StRacuna_2=0);

      tblRacuni['RACUN_ID'] := NovaSifra('RACUN_ID');
      tblRacuni['OBRAT_ID'] := dmOdjava.TekociObrat;
      tblRacuni['TIP_PLACILO_ID'] := Null;
      tblRacuni['STARI_DOLG'] := 0;
      tblRacuni['OPOMBA'] := Null;
      tblRacuni['POPUST_ID_1'] := Null;
      tblRacuni['POPUST_ID_2'] := Null;
      tblRacuni['POPUST_ID_3'] := Null;
      tblRacuni['POPUST_ID_4'] := Null;

      tblRacuni['PROC_POPUST_1'] := Null;
      tblRacuni['PROC_POPUST_2'] := Null;
      tblRacuni['PROC_POPUST_3'] := Null;
      tblRacuni['PROC_POPUST_4'] := Null;

      tblRacuni['VR_PROC_POPUST_1'] := 0;
      tblRacuni['VR_PROC_POPUST_2'] := 0;
      tblRacuni['VR_PROC_POPUST_3'] := 0;
      tblRacuni['VR_PROC_POPUST_4'] := 0;

      tblRacuni['ZNESEK_POPUST_1'] := Null;
      tblRacuni['ZNESEK_POPUST_2'] := Null;
      tblRacuni['ZNESEK_POPUST_3'] := Null;
      tblRacuni['ZNESEK_POPUST_4'] := Null;

      StRacuna_2 := tblRacuni['RACUN_ID'];
    end
    else begin
      tblRacuni['RACUN_ID'] := StRacuna_2;

      PostaviDeljeniVmesniRacun;
    end;

    tblRacuni.Post;
    Bookmark_2 := tblRacuni.Bookmark;
    dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                     'SESTAVA DELJENI RAÈUN   - R:'+
                     IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                     IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                     ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                     ' - '  +ImeGosta_1);
    if tblRacuniGOST_ID.AsFloat<>0 then
      dmKronologija.gdpr_gost(TekocaOseba, tblRacuniGOST_ID.AsFloat, 1, 'HIS', c_gdrp_racun_sestava+' '+
                              IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+IntToStr(tblRacuniRACUN_ZAP.AsInteger));


    OdpriRacun(StRacuna_1,StRacuna_2,StRacuna_zap);
  end;
end;

function PostaviInVpisiRacunOK : boolean;
begin
  Result := true;

  {!!!!   PONOVNO PREVERI ALI IMA PRIJAVA ŽE RAÈUN  !!!!!}
  {      Tekst := 'OBSTAJA ODPRTI RAÈUN! '+#13+          }



  with dmOdjava do begin
    DatumUraObracuna := DatumZadnjegaObracuna(dmOdjava.TekociObrat);
    if tblRacuniRACUN_ZAP.Value = 0 then begin
      tblRacuni.FieldByName('RACUN_ID').AsInteger := NovaSifra('RACUN_ID');
      tblRacuni.FieldByName('RACUN_ZAP').AsInteger := 0;
      StRacuna_1 := tblRacuni.FieldByName('RACUN_ID').AsInteger;
      StRacuna_2 := 0;
      StRacuna_zap := tblRacuni.FieldByName('RACUN_ZAP').AsInteger;
    end;

    {dmBazeROS.dbRecepcija.StartTransaction;}
    try
      tblRacuni.Post;
      OdpriRacun(StRacuna_1,StRacuna_2,StRacuna_zap);

      Bookmark_1 := tblRacuni.Bookmark;
      Bookmark_2 := tblRacuni.Bookmark;

      if Deljeni then begin
        dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                         'SESTAVA DELJENI RAÈUN   - R:'+
                         IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                         IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                         ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                         ' - '  +ImeGosta_1);
        if tblRacuniGOST_ID.AsFloat<>0 then
          dmKronologija.gdpr_gost(TekocaOseba, tblRacuniGOST_ID.AsFloat, 1, 'HIS', c_gdrp_racun_sestava+' '+
                                  IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+IntToStr(tblRacuniRACUN_ZAP.AsInteger));
        ZapisiDrugiRacun;

//        tblRacuni.Bookmark := Bookmark_1;
        LocateRacun(StRacuna_1);
        Preracunaj := true;
        {dmBazeROS.dbRecepcija.StartTransaction;}
        tblRacuni.Edit;
      end
      else begin
        if OdjaviGosta then
          dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                           'SESTAVA RAÈUNA (ODJAVA G)-R:'+
                           IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                           IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                           ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                           ' - '  +ImeGosta_1)
        else
          dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                           'SESTAVA RAÈUNA          - R:'+
                           IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                           IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                           ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                           ' - '  +ImeGosta_1);
        if tblRacuniGOST_ID.AsFloat<>0 then
          dmKronologija.gdpr_gost(TekocaOseba, tblRacuniGOST_ID.AsFloat, 1, 'HIS', c_gdrp_racun_sestava+' '+
                                  IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+IntToStr(tblRacuniRACUN_ZAP.AsInteger));
        Preracunaj := true;
        {dmBazeROS.dbRecepcija.StartTransaction;}
        tblRacuni.Edit;
      end;

      if (tblRacuniPOPUST_ID_1.Value <> 0) AND (tblRacuniStatusPopusta_1.AsInteger = 99) then begin
        tblRacuni['POPUST_ID_1'] := Null;
        tblRacuni['PROC_POPUST_1'] := Null;
      end;
      if (tblRacuniPOPUST_ID_2.Value <> 0) AND (tblRacuniStatusPopusta_2.AsInteger = 99) then begin
        tblRacuni['POPUST_ID_2'] := Null;
        tblRacuni['PROC_POPUST_2'] := Null;
      end;
      if (tblRacuniPOPUST_ID_3.Value <> 0) AND (tblRacuniStatusPopusta_3.AsInteger = 99) then begin
        tblRacuni['POPUST_ID_3'] := Null;
        tblRacuni['PROC_POPUST_3'] := Null;
      end;
      if (tblRacuniPOPUST_ID_4.Value <> 0) AND (tblRacuniStatusPopusta_4.AsInteger = 99) then begin
        tblRacuni['POPUST_ID_4'] := Null;
        tblRacuni['PROC_POPUST_4'] := Null;
      end;


      ImeGosta_1 := tblRacuniImeGosta.Value;
    except
      Result := false;
    end;
  end;
end;


{----------------------------------------------------------}

procedure PostaviPodatkeNosilcaPlacila;
begin
  with dmOdjava,dmPartner do begin
    {if wstblPartner.wwFindKey([StSkupine]) then}

    try
      frmNosilec.PostaviImeGosta_12_Partner(tblRacuniPARTNER_ID.AsInteger{StSkupine});
    except
    end;
  end;
end;

procedure ObnoviPodatkeNosilcaPlacila;
var
  StGost : double;
  Prijavljen : boolean;
  RokPlac : LongInt;
begin
  with dmOdjava do begin

    KontrolaGosta(tblRacuni['PRIJAVA_ID'], Prijavljen,StGost,
                                           StSkupine,StRezerv,StDolocila,StPogodbe,StPlacnik,RokPlac,
                                           Nosilec,DelovniNalogPog,ProvizijaPog);

    {if tblRacuniGOST_ID.Value = 0 then}
      frmNosilec.ObnoviGosta;

    if (NosilecKreditor_prm OR RacunDZ_prm) AND (tblRacuniPARTNER_ID.AsInteger{StSkupine}=0) then
      frmNosilec.ObnoviPartnerja;

    if (NosilecKreditor_prm OR RacunDZ_prm) AND (tblRacuniPARTNER_ID.AsInteger{StSkupine}<>0) {AND (Hotelski_prosti=0)} then
      try
        frmNosilec.PostaviImeGosta_12_Partner(tblRacuniPARTNER_ID.AsInteger{StSkupine});
      except
      end;
  end;
end;



procedure TfrmOdjava.DBEditDATUM_DOExit(Sender: TObject);
begin
  ObdelajVsebinoRacuna(true,false);
end;

// Igor 06.01.2014 >>
procedure TfrmOdjava.Postavi_I_ti_Popust(I,P_id : integer;P_proc,P_znes : Double; pristej : boolean);
begin
  with dmOdjava do
    case I of
      1 : begin
            dmOdjava.tblRacuniPOPUST_ID_1.ReadOnly := false;
            dmOdjava.tblRacuniPROC_POPUST_1.ReadOnly := false;
            dmOdjava.tblRacuniZNESEK_POPUST_1.ReadOnly := false;
            tblRacuni['POPUST_ID_1'] := P_id;
            tblRacuniPROC_POPUST_1.AsFloat := P_proc;
            IzvediPreracun(true);
            if pristej then begin
              if tblRacuniZNESEK_POPUST_1.AsFloat + P_znes<>0 then
                tblRacuniZNESEK_POPUST_1.AsFloat := tblRacuniZNESEK_POPUST_1.AsFloat + P_znes
              else
                tblRacuni['ZNESEK_POPUST_1'] := null;
            end
            else begin
              if P_znes<>0 then
                tblRacuni['ZNESEK_POPUST_1'] := P_znes
              else
                tblRacuni['ZNESEK_POPUST_1'] := null;
            end;

            if (CRM_prm AND (P_id in [CRM_PopId_H_prm,CRM_PopId_Z_prm,CRM_PopId_G_prm])) OR
               (SAVA_Tocka_prm AND (P_id in [PopustCRM_id_prm])) OR
               (tblRacuniStatusPopusta_1.AsInteger in [98,99]) then begin
              dmOdjava.tblRacuniPOPUST_ID_1.ReadOnly := true;
              dmOdjava.tblRacuniPROC_POPUST_1.ReadOnly := true;
              dmOdjava.tblRacuniZNESEK_POPUST_1.ReadOnly := true;
            end;
          end;
      2 : begin
            dmOdjava.tblRacuniPOPUST_ID_2.ReadOnly := false;
            dmOdjava.tblRacuniPROC_POPUST_2.ReadOnly := false;
            dmOdjava.tblRacuniZNESEK_POPUST_2.ReadOnly := false;
            tblRacuni['POPUST_ID_2'] := P_id;
            tblRacuniPROC_POPUST_2.AsFloat := P_proc;
            IzvediPreracun(true);
            if pristej then begin
              if tblRacuniZNESEK_POPUST_2.AsFloat + P_znes<>0 then
                tblRacuniZNESEK_POPUST_2.AsFloat := tblRacuniZNESEK_POPUST_2.AsFloat + P_znes
              else
                tblRacuni['ZNESEK_POPUST_2'] := null;
            end
            else begin
              if P_znes<>0 then
                tblRacuni['ZNESEK_POPUST_2'] := P_znes
              else
                tblRacuni['ZNESEK_POPUST_2'] := null;
            end;

            if (CRM_prm AND (P_id in [CRM_PopId_H_prm,CRM_PopId_Z_prm,CRM_PopId_G_prm])) OR
               (SAVA_Tocka_prm AND (P_id in [PopustCRM_id_prm])) OR
               (tblRacuniStatusPopusta_2.AsInteger in [98,99]) then begin
              dmOdjava.tblRacuniPOPUST_ID_2.ReadOnly := true;
              dmOdjava.tblRacuniPROC_POPUST_2.ReadOnly := true;
              dmOdjava.tblRacuniZNESEK_POPUST_2.ReadOnly := true;
            end;
          end;
      3 : begin
            dmOdjava.tblRacuniPOPUST_ID_3.ReadOnly := false;
            dmOdjava.tblRacuniPROC_POPUST_3.ReadOnly := false;
            dmOdjava.tblRacuniZNESEK_POPUST_3.ReadOnly := false;
            tblRacuni['POPUST_ID_3'] := P_id;
            tblRacuniPROC_POPUST_3.AsFloat := P_proc;
            IzvediPreracun(true);
            if pristej then begin
              if tblRacuniZNESEK_POPUST_3.AsFloat + P_znes<>0 then
                tblRacuniZNESEK_POPUST_3.AsFloat := tblRacuniZNESEK_POPUST_3.AsFloat + P_znes
              else
                tblRacuni['ZNESEK_POPUST_3'] := null;
            end
            else begin
              if P_znes<>0 then
                tblRacuni['ZNESEK_POPUST_3'] := P_znes
              else
                tblRacuni['ZNESEK_POPUST_3'] := null;
            end;

            if (CRM_prm AND (P_id in [CRM_PopId_H_prm,CRM_PopId_Z_prm,CRM_PopId_G_prm])) OR
               (SAVA_Tocka_prm AND (P_id in [PopustCRM_id_prm])) OR
               (tblRacuniStatusPopusta_3.AsInteger in [98,99]) then begin
              dmOdjava.tblRacuniPOPUST_ID_3.ReadOnly := true;
              dmOdjava.tblRacuniPROC_POPUST_3.ReadOnly := true;
              dmOdjava.tblRacuniZNESEK_POPUST_3.ReadOnly := true;
            end;
          end;
      4 : begin
            dmOdjava.tblRacuniPOPUST_ID_4.ReadOnly := false;
            dmOdjava.tblRacuniPROC_POPUST_4.ReadOnly := false;
            dmOdjava.tblRacuniZNESEK_POPUST_4.ReadOnly := false;
            tblRacuni['POPUST_ID_4'] := P_id;
            tblRacuniPROC_POPUST_4.AsFloat := P_proc;
            IzvediPreracun(true);
            if pristej then begin
              if tblRacuniZNESEK_POPUST_4.AsFloat + P_znes<>0 then
                tblRacuniZNESEK_POPUST_4.AsFloat := tblRacuniZNESEK_POPUST_4.AsFloat + P_znes
              else
                tblRacuni['ZNESEK_POPUST_4'] := null;
            end
            else begin
              if P_znes<>0 then
                tblRacuni['ZNESEK_POPUST_4'] := P_znes
              else
                tblRacuni['ZNESEK_POPUST_4'] := null;
            end;

            if (CRM_prm AND (P_id in [CRM_PopId_H_prm,CRM_PopId_Z_prm,CRM_PopId_G_prm])) OR
               (SAVA_Tocka_prm AND (P_id in [PopustCRM_id_prm])) OR
               (tblRacuniStatusPopusta_1.AsInteger in [98,99]) then begin
              dmOdjava.tblRacuniPOPUST_ID_4.ReadOnly := true;
              dmOdjava.tblRacuniPROC_POPUST_4.ReadOnly := true;
              dmOdjava.tblRacuniZNESEK_POPUST_4.ReadOnly := true;
            end;
          end;
    end;
end;
// Igor 06.01.2014 <<

procedure TfrmOdjava.Pocisti_I_ti_Popust(I : integer);
begin
  with dmOdjava do
    case I of
      1 : begin
            tblRacuniPOPUST_ID_1.ReadOnly := false;
            tblRacuniPROC_POPUST_1.ReadOnly := false;
            tblRacuniZNESEK_POPUST_1.ReadOnly := false;
            tblRacuni['POPUST_ID_1'] := Null;
            tblRacuni['PROC_POPUST_1'] := Null;
            IzvediPreracun(true);
            tblRacuni['ZNESEK_POPUST_1'] := Null;
          end;
      2 : begin
            tblRacuniPOPUST_ID_2.ReadOnly := false;
            tblRacuniPROC_POPUST_2.ReadOnly := false;
            tblRacuniZNESEK_POPUST_2.ReadOnly := false;
            tblRacuni['POPUST_ID_2'] := Null;
            tblRacuni['PROC_POPUST_2'] := Null;
            IzvediPreracun(true);
            tblRacuni['ZNESEK_POPUST_2'] := Null;
          end;
      3 : begin
            tblRacuniPOPUST_ID_3.ReadOnly := false;
            tblRacuniPROC_POPUST_3.ReadOnly := false;
            tblRacuniZNESEK_POPUST_3.ReadOnly := false;
            tblRacuni['POPUST_ID_3'] := Null;
            tblRacuni['PROC_POPUST_3'] := Null;
            IzvediPreracun(true);
            tblRacuni['ZNESEK_POPUST_3'] := Null;
          end;
      4 : begin
            tblRacuniPOPUST_ID_4.ReadOnly := false;
            tblRacuniPROC_POPUST_4.ReadOnly := false;
            tblRacuniZNESEK_POPUST_4.ReadOnly := false;
            tblRacuni['POPUST_ID_4'] := Null;
            tblRacuni['PROC_POPUST_4'] := Null;
            IzvediPreracun(true);
            tblRacuni['ZNESEK_POPUST_4'] := Null;
          end;
    end;
end;


procedure TfrmOdjava.PobrisiPlacilo_Popust(PlacPopust_id : LongInt);
begin
  with dmOdjava do begin

    if tblRacuniPOPUST_ID_1.AsInteger = PlacPopust_id then begin
      tblRacuniPOPUST_ID_1.ReadOnly := false;
      tblRacuniPROC_POPUST_1.ReadOnly := false;
      tblRacuniZNESEK_POPUST_1.ReadOnly := false;
      tblRacuni['POPUST_ID_1'] := Null;
      tblRacuni['PROC_POPUST_1'] := Null;
      tblRacuni['ZNESEK_POPUST_1'] := Null;
      DolociZnesekSkupajRacuna;
    end
    else if tblRacuniPOPUST_ID_2.AsInteger = PlacPopust_id then begin
      tblRacuniPOPUST_ID_2.ReadOnly := false;
      tblRacuniPROC_POPUST_2.ReadOnly := false;
      tblRacuniZNESEK_POPUST_2.ReadOnly := false;
      tblRacuni['POPUST_ID_2'] := Null;
      tblRacuni['PROC_POPUST_2'] := Null;
      tblRacuni['ZNESEK_POPUST_2'] := Null;
      DolociZnesekSkupajRacuna;
    end
    else if tblRacuniPOPUST_ID_3.AsInteger = PlacPopust_id then begin
      tblRacuniPOPUST_ID_3.ReadOnly := false;
      tblRacuniPROC_POPUST_3.ReadOnly := false;
      tblRacuniZNESEK_POPUST_3.ReadOnly := false;
      tblRacuni['POPUST_ID_3'] := Null;
      tblRacuni['PROC_POPUST_3'] := Null;
      tblRacuni['ZNESEK_POPUST_3'] := Null;
      DolociZnesekSkupajRacuna;
    end
    else if tblRacuniPOPUST_ID_4.AsInteger = PlacPopust_id then begin
      tblRacuniPOPUST_ID_4.ReadOnly := false;
      tblRacuniPROC_POPUST_4.ReadOnly := false;
      tblRacuniZNESEK_POPUST_4.ReadOnly := false;
      tblRacuni['POPUST_ID_4'] := Null;
      tblRacuni['PROC_POPUST_4'] := Null;
      tblRacuni['ZNESEK_POPUST_4'] := Null;
      DolociZnesekSkupajRacuna;
    end;
  end;
end;

// Igor 06.01.2014 >>
procedure TfrmOdjava.SpremeniPlacilo_Popust(PlacPopust_id : LongInt; Vrednost : Double);
begin
  with dmOdjava do begin

    if tblRacuniPOPUST_ID_1.AsInteger = PlacPopust_id then begin

      if ABS(tblRacuniZNESEK_POPUST_1.AsFloat + Vrednost)>0.0001 then begin
        tblRacuniZNESEK_POPUST_1.ReadOnly := false;
        tblRacuniZNESEK_POPUST_1.AsFloat := tblRacuniZNESEK_POPUST_1.AsFloat + Vrednost;
        tblRacuniZNESEK_POPUST_1.ReadOnly := true;
      end
      else begin
        tblRacuniPOPUST_ID_1.ReadOnly := false;
        tblRacuniPROC_POPUST_1.ReadOnly := false;
        tblRacuniZNESEK_POPUST_1.ReadOnly := false;
        tblRacuni['POPUST_ID_1'] := Null;
        tblRacuni['PROC_POPUST_1'] := Null;
        tblRacuni['ZNESEK_POPUST_1'] := Null;
      end;
      DolociZnesekSkupajRacuna;
    end
    else if tblRacuniPOPUST_ID_2.AsInteger = PlacPopust_id then begin

      if ABS(tblRacuniZNESEK_POPUST_2.AsFloat + Vrednost)>0.0001 then begin
        tblRacuniZNESEK_POPUST_2.ReadOnly := false;
        tblRacuniZNESEK_POPUST_2.AsFloat := tblRacuniZNESEK_POPUST_2.AsFloat + Vrednost;
        tblRacuniZNESEK_POPUST_2.ReadOnly := true;
      end
      else begin
        tblRacuniPOPUST_ID_2.ReadOnly := false;
        tblRacuniPROC_POPUST_2.ReadOnly := false;
        tblRacuniZNESEK_POPUST_2.ReadOnly := false;
        tblRacuni['POPUST_ID_2'] := Null;
        tblRacuni['PROC_POPUST_2'] := Null;
        tblRacuni['ZNESEK_POPUST_2'] := Null;
      end;
      DolociZnesekSkupajRacuna;
    end
    else if tblRacuniPOPUST_ID_3.AsInteger = PlacPopust_id then begin

      if ABS(tblRacuniZNESEK_POPUST_3.AsFloat + Vrednost)>0.0001 then begin
        tblRacuniZNESEK_POPUST_3.ReadOnly := false;
        tblRacuniZNESEK_POPUST_3.AsFloat := tblRacuniZNESEK_POPUST_3.AsFloat + Vrednost;
        tblRacuniZNESEK_POPUST_3.ReadOnly := true;
      end
      else begin
        tblRacuniPOPUST_ID_3.ReadOnly := false;
        tblRacuniPROC_POPUST_3.ReadOnly := false;
        tblRacuniZNESEK_POPUST_3.ReadOnly := false;
        tblRacuni['POPUST_ID_3'] := Null;
        tblRacuni['PROC_POPUST_3'] := Null;
        tblRacuni['ZNESEK_POPUST_3'] := Null;
      end;
      DolociZnesekSkupajRacuna;
    end
    else if tblRacuniPOPUST_ID_4.AsInteger = PlacPopust_id then begin

      if ABS(tblRacuniZNESEK_POPUST_4.AsFloat + Vrednost)>0.0001 then begin
        tblRacuniZNESEK_POPUST_4.ReadOnly := false;
        tblRacuniZNESEK_POPUST_4.AsFloat := tblRacuniZNESEK_POPUST_4.AsFloat + Vrednost;
        tblRacuniZNESEK_POPUST_4.ReadOnly := true;
      end
      else begin
        tblRacuniPOPUST_ID_4.ReadOnly := false;
        tblRacuniPROC_POPUST_4.ReadOnly := false;
        tblRacuniZNESEK_POPUST_4.ReadOnly := false;
        tblRacuni['POPUST_ID_4'] := Null;
        tblRacuni['PROC_POPUST_4'] := Null;
        tblRacuni['ZNESEK_POPUST_4'] := Null;
      end;
      DolociZnesekSkupajRacuna;
    end;
  end;
end;
// Igor 06.01.2014 <<

procedure TfrmOdjava.ObdelajPlacilo_Popust(PlacPopust_id : LongInt; Vrednost : Double);
var
  Procent,Popust_proc : Double;
  Popust_id : LongInt;
  I_ti,TG__TP : Integer;
  Tekst : string;
  OK : boolean;
begin
  with dmOdjava do begin
    try
      OK := false;

// Igor 03.01.2014 >>
      if Vrednost = 0 then begin

        dmSQL.Query('select POPUST_ID,ODSTOTEK,DODATNO_L from POPUST '+
                     'where VRSTA='+#39+'R'+#39+' and POPUST_ID ='+IntToStr(PlacPopust_id), 'dbRecepc');

        if (not dmSQL.Prazno) then begin

          if dmSQL.SQL.FieldByName('DODATNO_L').AsString = 'D' then begin
            if TG_TP_popust_prm=1 then
              TG__TP := tblRacuniTipPrograma.AsInteger
            else
              TG__TP := tblRacuniTipGosta.AsInteger;

            dmSQL.Query('select TIP_GOST_POPUST.POPUST_ID,TIP_GOST_POPUST.ODSTOTEK as ODST_TGP,POPUST.ODSTOTEK as ODST_OSN '+
                        'from TIP_GOST_POPUST,POPUST '+
                        'where TIP_GOST_POPUST.POPUST_ID = POPUST.POPUST_ID '+
                         ' and TIP_GOST_POPUST.TIP_GOST_ID='+IntToStr(TG__TP)+
                         ' and (TIP_GOST_POPUST.OBRAT_ID is null OR '+
                               'TIP_GOST_POPUST.OBRAT_ID = '+IntToStr(dmOdjava.TekociObrat)+')', 'dbRecepc');
            if (not dmSQL.Prazno) AND
               (dmSQL.SQL.FieldByName('POPUST_ID').AsInteger<>0) AND
               (dmSQL.SQL.FieldByName('POPUST_ID').AsInteger = PlacPopust_id) AND
               ((dmSQL.SQL.FieldByName('ODST_TGP').AsFloat<>0) OR
                (dmSQL.SQL.FieldByName('ODST_OSN').AsFloat<>0)) then begin

              Popust_id   := dmSQL.SQL.FieldByName('POPUST_ID').AsInteger;
              if dmSQL.SQL.FieldByName('ODST_TGP').AsFloat<>0 then
                Popust_proc := dmSQL.SQL.FieldByName('ODST_TGP').AsFloat
              else
                Popust_proc := dmSQL.SQL.FieldByName('ODST_OSN').AsFloat;
              OK := true;
            end;
          end
          else begin
            if (dmSQL.SQL.FieldByName('POPUST_ID').AsInteger<>0) AND
               (dmSQL.SQL.FieldByName('ODSTOTEK').AsFloat<>0) then begin

              Popust_id   := dmSQL.SQL.FieldByName('POPUST_ID').AsInteger;
              Popust_proc := dmSQL.SQL.FieldByName('ODSTOTEK').AsFloat;
              OK := true;
            end;
          end;
        end;

        if OK then begin
          if (Popust_id <> 0) AND Popust_OK(Popust_id, Procent) then begin
            if (Popust_proc=0) AND (Procent<>0) then
              Popust_proc := Procent;


            if (tblRacuniPOPUST_ID_1.AsInteger = Popust_id) OR
               (tblRacuniPOPUST_ID_2.AsInteger = Popust_id) OR
               (tblRacuniPOPUST_ID_3.AsInteger = Popust_id) OR
               (tblRacuniPOPUST_ID_4.AsInteger = Popust_id) then
              Exit;

            I_ti := 0;

            if OmejiNaMaxPopust_prm then begin
              if (tblRacuniPOPUST_ID_1.AsInteger = 0) OR (tblRacuniPROC_POPUST_1.Value < Popust_proc) then
                I_ti := 1;
            end
            else begin
              if (tblRacuniPOPUST_ID_1.AsInteger = 0) AND (not tblRacuniPOPUST_ID_1.ReadOnly) then
                I_ti := 1
              else if (tblRacuniPOPUST_ID_2.AsInteger = 0) AND (not tblRacuniPOPUST_ID_2.ReadOnly) then
                I_ti := 2
              else if (tblRacuniPOPUST_ID_3.AsInteger = 0) AND (not tblRacuniPOPUST_ID_3.ReadOnly) then
                I_ti := 3
              else if (tblRacuniPOPUST_ID_4.AsInteger = 0) AND (not tblRacuniPOPUST_ID_4.ReadOnly) then
                I_ti := 4;
            end;

            if I_ti > 0 then begin
              Postavi_I_ti_Popust(I_ti,Popust_id,Popust_proc,0,false);
              DolociZnesekSkupajRacuna;
              if tblRacuni_plac.State = dsInsert then begin
                tblRacuni_plac['ZNESEK'] := tblRacuni['DOLG_RACUNA'];
                tblRacuni_plac['DEVIZNI_ZNESEK'] := tblRacuni['DOLG_RACUNA'];
              end;
            end;

          end;
        end;
      end

      else if Bally_prm then begin

        dmSQL.Query('select POPUST_ID from POPUST '+
                     'where VRSTA='+#39+'R'+#39+' and POPUST_ID ='+IntToStr(PlacPopust_id), 'dbRecepc');

        if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('POPUST_ID').AsInteger=PlacPopust_id) then begin
          Popust_id   := dmSQL.SQL.FieldByName('POPUST_ID').AsInteger;
          OK := true;
        end;

        if OK AND (Popust_id <> 0) then begin

          I_ti := 0;

          if (tblRacuniPOPUST_ID_1.AsInteger = Popust_id) {AND (not tblRacuniPOPUST_ID_1.ReadOnly)} then
            I_ti := 1
          else if (tblRacuniPOPUST_ID_2.AsInteger = Popust_id) {AND (not tblRacuniPOPUST_ID_2.ReadOnly)} then
            I_ti := 2
          else if (tblRacuniPOPUST_ID_3.AsInteger = Popust_id) {AND (not tblRacuniPOPUST_ID_3.ReadOnly)} then
            I_ti := 3
          else if (tblRacuniPOPUST_ID_4.AsInteger = Popust_id) {AND (not tblRacuniPOPUST_ID_4.ReadOnly)} then
            I_ti := 4;

          if I_ti = 0 then begin
            if (tblRacuniPOPUST_ID_1.AsInteger = 0) {AND (not tblRacuniPOPUST_ID_1.ReadOnly)} then
              I_ti := 1
            else if (tblRacuniPOPUST_ID_2.AsInteger = 0) {AND (not tblRacuniPOPUST_ID_2.ReadOnly)} then
              I_ti := 2
            else if (tblRacuniPOPUST_ID_3.AsInteger = 0) {AND (not tblRacuniPOPUST_ID_3.ReadOnly)} then
              I_ti := 3
            else if (tblRacuniPOPUST_ID_4.AsInteger = 0) {AND (not tblRacuniPOPUST_ID_4.ReadOnly)} then
              I_ti := 4;
          end;

          if I_ti > 0 then begin
            Postavi_I_ti_Popust(I_ti,Popust_id,0,Vrednost, true);
            DolociZnesekSkupajRacuna;

            dmOdjava.tblRacuniPOPUST_ID_1.ReadOnly := true;
            dmOdjava.tblRacuniPROC_POPUST_1.ReadOnly := true;
            dmOdjava.tblRacuniZNESEK_POPUST_1.ReadOnly := true;
            dmOdjava.tblRacuniPOPUST_ID_2.ReadOnly := true;
            dmOdjava.tblRacuniPROC_POPUST_2.ReadOnly := true;
            dmOdjava.tblRacuniZNESEK_POPUST_2.ReadOnly := true;
            dmOdjava.tblRacuniPOPUST_ID_3.ReadOnly := true;
            dmOdjava.tblRacuniPROC_POPUST_3.ReadOnly := true;
            dmOdjava.tblRacuniZNESEK_POPUST_3.ReadOnly := true;
            dmOdjava.tblRacuniPOPUST_ID_4.ReadOnly := true;
            dmOdjava.tblRacuniPROC_POPUST_4.ReadOnly := true;
            dmOdjava.tblRacuniZNESEK_POPUST_4.ReadOnly := true;

           { if tblRacuni_plac.State = dsInsert then begin
              tblRacuni_plac['ZNESEK'] := tblRacuni['DOLG_RACUNA'];
              tblRacuni_plac['DEVIZNI_ZNESEK'] := tblRacuni['DOLG_RACUNA'];
            end;  }
          end;
        end;

      end;

    except
      if Prevedi_prm then
        Tekst := 'Greška kot kontrole popusta gosta!'
      else
        Tekst := 'Napaka pri kontroli popusta gosta!';

      SplosnaNapaka(Tekst);
    end;
  end;
end;

procedure TfrmOdjava.KontrolirajPopustTipaGosta;
var
  Procent,Popust_proc : Double;
  Popust_id : LongInt;
  I_ti,TG__TP : Integer;
  Tekst : string;
begin
  with dmOdjava do begin
    try
      if TG_TP_popust_prm=1 then
        TG__TP := tblRacuniTipPrograma.AsInteger
      else
        TG__TP := tblRacuniTipGosta.AsInteger;

      dmSQL.Query('select TIP_GOST_POPUST.POPUST_ID,TIP_GOST_POPUST.ODSTOTEK as ODST_TGP,POPUST.ODSTOTEK as ODST_OSN '+
                  'from TIP_GOST_POPUST,POPUST '+
                  'where TIP_GOST_POPUST.POPUST_ID = POPUST.POPUST_ID '+
                   ' and TIP_GOST_POPUST.TIP_GOST_ID='+IntToStr(TG__TP)+
                   ' and (TIP_GOST_POPUST.OBRAT_ID is null OR '+
                         'TIP_GOST_POPUST.OBRAT_ID = '+IntToStr(dmOdjava.TekociObrat)+')', 'dbRecepc');
      if (not dmSQL.Prazno) AND
         (dmSQL.SQL.FieldByName('POPUST_ID').AsInteger<>0) AND
         ((dmSQL.SQL.FieldByName('ODST_TGP').AsFloat<>0) OR
          (dmSQL.SQL.FieldByName('ODST_OSN').AsFloat<>0)) then begin

        Popust_id   := dmSQL.SQL.FieldByName('POPUST_ID').AsInteger;
        if dmSQL.SQL.FieldByName('ODST_TGP').AsFloat<>0 then
          Popust_proc := dmSQL.SQL.FieldByName('ODST_TGP').AsFloat
        else
          Popust_proc := dmSQL.SQL.FieldByName('ODST_OSN').AsFloat;

        if (Popust_id <> 0) AND Popust_OK(Popust_id, Procent) then begin
          if (Popust_proc=0) AND (Procent<>0) then
            Popust_proc := Procent;

          I_ti := 0;

          if OmejiNaMaxPopust_prm then begin
            if (tblRacuniPOPUST_ID_1.AsInteger = 0) OR (tblRacuniPROC_POPUST_1.Value < Popust_proc) then
              I_ti := 1;
          end
          else begin
            if tblRacuniPOPUST_ID_1.AsInteger = 0 then
              I_ti := 1
            else if tblRacuniPOPUST_ID_2.AsInteger = 0 then
              I_ti := 2
            else if tblRacuniPOPUST_ID_3.AsInteger = 0 then
              I_ti := 3
            else if tblRacuniPOPUST_ID_4.AsInteger = 0 then
              I_ti := 4;
          end;

          if I_ti > 0 then
            Postavi_I_ti_Popust(I_ti,Popust_id,Popust_proc,0,false);

        end;
      end;
    except
      if Prevedi_prm then
        Tekst := 'Greška kot kontrole popusta gosta!'
      else
        Tekst := 'Napaka pri kontroli popusta gosta!';

      SplosnaNapaka(Tekst);
    end;
  end;
end;

procedure TfrmOdjava.ObdelajVsebinoRacuna(Pozor, Auto : boolean);
var
  AkontacijaOK, RazlicniPlacniki : boolean;

  procedure PostaviStoritveRacuna;
  var
    PrviVpis : boolean;
    ID_tip : integer;
  begin
    with dmOdjava do begin
      if tblRacuni['PRIJAVA_ID'] = 0 then Exit;   { prosti racun - zunanji }
      PrviVpis := false;

      { postavitev storitev nosilca }
      SpremeniGostaTipKartPrijOK(tblRacuni['PRIJAVA_ID'],'O');
      PostaviStoritvePrijaveVRacun(tblRacuni['PRIJAVA_ID'],PrviVpis,true, 0);

      { postavitev storitev povezanih prijav }
      sqlPovezane_prij.Close;
      sqlPovezane_prij.SQL.Clear;
      sqlPovezane_prij.SQL.Add('select RACUN_ID, PRIJAVA_ID, PRISTOP_ZAP, STATUS ' +
                               'from RACUN_PRIJAVE ' +
                               'where RACUN_ID = ' + IntToStr(StRacuna_1) +
                                ' AND STATUS<>3');
      sqlPovezane_prij.Open;

      while not sqlPovezane_prij.EOF do begin
        PrviVpis := sqlPovezane_prij['PRISTOP_ZAP'] = 99;

        SpremeniGostaTipKartPrijOK(sqlPovezane_prij['PRIJAVA_ID'],'O');
        PostaviStoritvePrijaveVRacun(sqlPovezane_prij['PRIJAVA_ID'],PrviVpis,true, sqlPovezane_prij['STATUS']);

        sqlPovezane_prij.Next;
      end;
      sqlPovezane_prij.Close;

      if (AutoEuroPrikaz_prm OR UpostevajVLT_CPT_prm OR (SifraHIT_Tocke_prm<>0)) and (not PrikazDeviznaCena) then begin
        PrikazDeviznaCena := AutoEuroPrikaz_prm;
        frmOdjava.DeviznaVrednost.Visible := true;

        if SifraHIT_Tocke_prm<>0 then
          Valuta_id := SifraHIT_Tocke_prm
        else
          Valuta_id := SifraEuro;

        if DeviznaCena then
          ID_tip := 1
        else
          ID_tip := 2;

        if SifraHIT_Tocke_prm<>0 then begin
          Tecaj := dmTecaji.VrniTec(Date,ID_tip, SifraHIT_Tocke_prm);
          OznakaValute := dmTecaji.VrniOznakoValute(SifraHIT_Tocke_prm);
        end
        else if EuroAktiven_prm then begin  { euro - teèajnica }
          Tecaj := dmTecaji.VrniTec(Date,ID_tip, SifraTolar);
          OznakaValute := dmTecaji.VrniOznakoValute(SifraTolar);
        end
        else begin
          Tecaj := dmTecaji.VrniTec(Date,ID_tip, SifraEuro);
          OznakaValute := dmTecaji.VrniOznakoValute(SifraEuro);
        end;
      end;
    end;
  end;

  function KontrolaDatumaOK : boolean;
  var
    Danes : TDateTime;

    procedure PostaviInPrikaziZaporednost;
    begin
      with dmOdjava do begin
        {if (Hotelski_prosti >= 1 ) prosti in zunanji --> TipRacuna - ostane nespremenjen}

        if (Hotelski_prosti = 0) then begin

          if (Predplacilo) OR (OdjaviGosta) OR (PosameznaStoritev) OR
             (tblRacuni['DATUM_DO'] <> Danes) OR (tblRacuni['DATUM_DO']<tblRacuni['BivaOd']) then
            TipRacuna := 1
          else
            TipRacuna := 0;

          PrikaziZaporednostRacuna(frmOdjava);

          {konèni
          if (Predplacilo) OR (OdjaviGosta) OR (PosameznaStoritev) OR
             ((Hotelski_prosti = 1) AND Prijavljen) then
            TipRacuna := 1
          else
            TipRacuna := 0;

          vmesni
          if (Hotelski_prosti = 1) AND (not Prijavljen) then
            TipRacuna := 0
          else
            TipRacuna := 1;}
        end;
      end;
    end;

  begin
    Danes := Date;
    with dmOdjava do begin
      {if (Hotelski_prosti=1) AND (tblRacuni['DATUM_DO']>Danes) then
        tblRacuni['DATUM_DO'] := Danes;   !!!!}

      PostaviInPrikaziZaporednost;

      if ((dmOdjava.Hotelski_prosti = 1) AND (not Pozor)) OR dmOdjava.PosameznaStoritev then
        Result := true

      else if (tblRacuni['DATUM_DO']>tblRacuni['BivaDo']) then begin
        if Prevedi_prm then
          SplosnaNapaka('Pogrešan datum odjave!')
        else
          SplosnaNapaka('Napaèni datum odjave! Gostovo bivanje je potrebno podaljšati.');
        Result := false;
      end

      else if ((tblRacuniRACUN_ZAP.Value=0) AND    { koncni racun - }
               (tblRacuni['DATUM_DO']>=Danes) AND (tblRacuni['DATUM_DO']>tblRacuni['BivaOd']) AND (tblRacuni['DATUM_DO']>=tblRacuni['BivaDo'])) OR

              ((tblRacuniRACUN_ZAP.Value<>0) AND    { vmesni racun - odjava >= zadnj racun }
               (tblRacuni['DATUM_DO']>=Danes) AND (tblRacuni['DATUM_DO']>=tblRacuni['DATUM_OD'])) OR

              ((Hotelski_prosti=1) AND    { vmesni racun - odjava >= zadnj racun }
               (tblRacuni['DATUM_DO']>=Danes) AND (tblRacuni['DATUM_DO']>=tblRacuni['DATUM_OD'])) then begin

        if Pozor then begin
          if Prevedi_prm then
            Result := SporociloPotrdi('Dali odgovara DATUM ODLASKA gosta?')
          else
            Result := SporociloPotrdi('Podatki o gostu in datumu odhoda ustrezajo?');
        end
        else
          Result := true;
      end

      else if ((tblRacuniRACUN_ZAP.Value<>0) AND    { vmesni racun - predcasna odjava }
               (tblRacuni['DATUM_DO']>=Danes) AND (tblRacuni['DATUM_DO']<tblRacuni['DATUM_OD'])) OR
              ((tblRacuniRACUN_ZAP.Value=0) AND    { koncni racun - predcasna odjava }
               (tblRacuni['DATUM_DO']>=Danes) AND (tblRacuni['DATUM_DO']>tblRacuni['BivaOd']) AND (tblRacuni['DATUM_DO']<tblRacuni['BivaDo'])) then begin
        if Prevedi_prm then
          Result := SporociloPotrdi('     PRIJEVREMENA ODJAVA GOSTA?      ')
        else
          Result := SporociloPotrdi('     PREDÈASNA ODJAVA GOSTA?      ');
      end

      else if    { koncni ali vmesni racun - raèun nazaj }
               ((tblRacuni['DATUM_DO']<Danes) AND (tblRacuni['DATUM_DO']>tblRacuni['BivaOd']) {AND (tblRacuni['DATUM_DO']<tblRacuni['BivaDo'])}) then begin
        if Prevedi_prm then
          Result := SporociloPotrdi('     SASTAV RAÈUNA ZA VEÈ PROŠLI DATUM?      ')
        else
          Result := SporociloPotrdi('     SESTAVA RAÈUNA Z DATUMOM NAZAJ?      ');
      end

      else begin
        if Prevedi_prm then
          SplosnaNapaka('Pogrešan datum odjave!')
        else
          SplosnaNapaka('Napaèni datum odjave!');
        Result := false;
      end;

    end;
  end;

  procedure PoveziSostanovalce;
  var
    ObdelamVse,Obdelan : boolean;

    function DatumiUsklajeni : boolean;
    var
      Tekst : string;
    begin
      Result := true;

      with dmOdjava do
        if (Int(tblRacuniDATUM_DO.AsDateTime) = Date) AND (not PosameznaStoritev) then begin

          dmSQL.Query('select DAT_PRI,DAT_ODH from PRIJAVA where OBRAT_ID='+IntToStr(dmOdjava.TekociObrat)+
                      ' and PRIJAVA_ID='+IntToStr(sqlPrijave_v_sobiPRIJAVA_ID.AsInteger), 'dbRecepc');

          if Int(dmSQL.SQL.FieldByName('DAT_PRI').AsDateTime) = Date then
            Result := false;

          if Result then begin
            if {(Int(tblRacuniDATUM_DO.AsDateTime) <> Int(dmSQL.SQL.FieldByName('DAT_ODH').AsDateTime)) AND}
               (Int(tblRacuniBivaDo.AsDateTime) <> Int(dmSQL.SQL.FieldByName('DAT_ODH').AsDateTime)) then begin

              if Prevedi_prm then
                Tekst := PrevedenTekst('Gost ') +
                         NazivGosta_prijava(sqlPrijave_v_sobiPRIJAVA_ID.AsInteger) +
                         PrevedenTekst('ima razlièit datum odlazka. Dali sastavim raèun i za ovog gosta?')
              else
                Tekst := PrevedenTekst('Gost ') +
                         NazivGosta_prijava(sqlPrijave_v_sobiPRIJAVA_ID.AsInteger) +
                         PrevedenTekst(' ima razlièen datum odhoda. Ali sestavim raèun tudi za tega gosta?');
              Result := NapakaPotrdi(Tekst);
            end;
          end;

        end;
    end;

    function OpozoriloOK : boolean;
    begin
      Result := true;

      if (Recepcija_prm = 'OLIMJE') then begin
        if not Obdelan then begin
          Result := SporociloPotrdi('Program bo sestavil raèun za vse goste v sobi. Potrdi!');
          ObdelamVse := Result;
          Obdelan := true;
        end;
      end;
    end;

  begin
    with dmOdjava do begin
      {sqlPrijave_v_sobi.Close;
      sqlPrijave_v_sobi.paramByName('Obrat').AsInteger:=dmOdjava.TekociObrat;
      sqlPrijave_v_sobi.paramByName('Soba').AsInteger:=StrToInt(EditSoba.Text);
      sqlPrijave_v_sobi.Open;}

      sqlPrijave_v_sobi.First;

      ObdelamVse := true;
      Obdelan := false;

      while not sqlPrijave_v_sobi.EOF AND ObdelamVse do begin

        if tblRacuni['PRIJAVA_ID'] <> sqlPrijave_v_sobiPRIJAVA_ID.Value then begin

          if (not PrijavaJeNosilec(sqlPrijave_v_sobiPRIJAVA_ID.AsInteger)) AND
             (not PrijavaJePovezana(sqlPrijave_v_sobiPRIJAVA_ID.AsInteger)) {AND DatumiUsklajeni} then begin

            if OpozoriloOK AND DatumiUsklajeni AND DodatnaKontrolaPovezave(sqlPrijave_v_sobiPRIJAVA_ID.AsInteger) then begin
              VpisiPovezavo(tblRacuniRACUN_ID.AsInteger,sqlPrijave_v_sobiPRIJAVA_ID.AsInteger);
              VpisiPovezavoPrijava_odjava(tblRacuniRACUN_ID.AsInteger,sqlPrijave_v_sobiPRIJAVA_ID.AsInteger, false);
            end;
          end;

        end;

        sqlPrijave_v_sobi.Next;
      end;
    end;
  end;

  procedure PoveziOdjavljeneSostanovalce;
  begin
    with dmOdjava do begin

      sqlNePrijave_v_sobi.First;

      while not sqlNePrijave_v_sobi.EOF do begin

        if tblRacuni['PRIJAVA_ID'] <> sqlNePrijave_v_sobiPRIJAVA_ID.Value then begin

          if (not PrijavaJeNosilec(sqlNePrijave_v_sobiPRIJAVA_ID.AsInteger)) AND
             (not PrijavaJePovezana(sqlNePrijave_v_sobiPRIJAVA_ID.AsInteger)) then
            VpisiPovezavo(tblRacuniRACUN_ID.AsInteger,sqlNePrijave_v_sobiPRIJAVA_ID.AsInteger);

        end;

        sqlNePrijave_v_sobi.Next;
      end;
    end;
  end;

  function JeSkupinski(Prijava : LongInt) : boolean;
  begin
    Result := true;

    if KontrolaTG_prm then begin
      Result := NacObracZaPrijavo(Prijava) = 1;
    end;

  end;

  function ObdelajSkupino_OK : boolean;
  var
    Params : array[0..2] of Variant;
  begin
    Result := true;
    Params[0] := dmOdjava.TekociObrat;
    Params[1] := dmOdjava.StSkupine;
    Params[2] := dmOdjava.StRezerv;

    dmSQL.QueryPrm('select count(distinct PR.PROSTOR_ID) SOB, max(TG.NAC_OBR_STORITEV) NAC_OBR, count(distinct(coalesce(RD.NAR_PARTNER_ID,0))) PLACNIK '+
                    'from PRIJAVA P '+
                        ' inner join PREMESTITEV PR on PR.PRIJAVA_ID = P.PRIJAVA_ID '+
                                                 ' and PR.VRSTA_STORITVE = 3 '+
                                                 ' and PR.STATUS = ''A'''+
                        ' inner join TIP_GOST TG on TG.TIP_GOST_ID = P.TIP_GOST_ID '+
                        ' left outer join REZERV_DOLOCILA RD on RD.REZERVACIJA_ID = P.REZERVACIJA_ID '+
                                                          ' and RD.DOLOCILO_ID = P.POSTAVKA_ID '+
                    'where P.OBRAT_ID=:Obrat and '+
                         ' P.SKUPINA_ID=:Skup and '+
                         ' P.REZERVACIJA_ID=:Rez and '+
                         ' P.PRIJAVLJEN <> ''S'' and '+
                         ' P.GOST_ID <> 0 ', 'dbRecepc', Params);

    Result := dmSQL.sql.fieldbyname('SOB').AsInteger > 1;

    if Result and KontrolaTG_prm then
      Result := dmSQL.sql.fieldbyname('NAC_OBR').AsInteger = 1;

    if Result and DolociloRez_Placnik_prm then
      RazlicniPlacniki := dmSQL.sql.fieldbyname('PLACNIK').AsInteger > 1
    else
      RazlicniPlacniki := false;

  end;

  procedure ObdelajSkupino;
  var
    OK : boolean;
    placnik : integer;
  begin
    if Auto then
      OK := true
    else begin
      if Prevedi_prm then
        OK := SporociloPotrdi('Gost je èlan grupe! Sastavim raèun za èitavo grupu?')
      else
        OK := SporociloPotrdi('Gost je èlan skupine! Obdelava cele skupine?');
    end;

    if OK then begin
      AkontacijaOK := true;
      with dmOdjava do begin

        if DolociloRez_Placnik_prm and RazlicniPlacniki then begin
          if SporociloPotrdi('V skupini so gosti z razliènimi plaèniki. Ali obdelam samo za goste plaènika '+NazivParterja(dmOdjava.StPlacnik)+'?') then
            placnik := dmOdjava.StPlacnik
          else
            placnik := 0;
        end
        else
          placnik := 0;

        sqlPrijave_v_skupini.Close;
        sqlPrijave_v_skupini.paramByName('Obrat').AsInteger:=dmOdjava.TekociObrat;
        sqlPrijave_v_skupini.paramByName('Skup').AsInteger:=StSkupine;
        sqlPrijave_v_skupini.paramByName('Rez').AsInteger:=StRezerv;
        sqlPrijave_v_skupini.paramByName('Placnik').AsInteger:=placnik;

        sqlPrijave_v_skupini.Open;

        while not sqlPrijave_v_skupini.EOF do begin

          if (tblRacuniPRIJAVA_ID.AsInteger <> sqlPrijave_v_skupiniPRIJAVA_ID.AsInteger) AND
             ((dmOdjava.Hotelski_prosti = 1) OR
              (Int(tblRacuniDATUM_DO.AsDateTime) = Int(sqlPrijave_v_skupiniDAT_ODH.AsDateTime)))
             {((not Auto) OR
              (Auto AND (Int(tblRacuniDATUM_DO.AsDateTime) = Int(sqlPrijave_v_skupiniDAT_ODH.AsDateTime))
              )
             )}
             then begin

            if (not PrijavaJeNosilec(sqlPrijave_v_skupiniPRIJAVA_ID.AsInteger)) AND
               (not PrijavaJePovezana(sqlPrijave_v_skupiniPRIJAVA_ID.AsInteger)) AND
               (JeSkupinski(sqlPrijave_v_skupiniPRIJAVA_ID.AsInteger)) then begin
              VpisiPovezavo(tblRacuniRACUN_ID.AsInteger,sqlPrijave_v_skupiniPRIJAVA_ID.AsInteger);
              VpisiPovezavoPrijava_odjava(tblRacuniRACUN_ID.AsInteger,sqlPrijave_v_skupiniPRIJAVA_ID.AsInteger, false);
            end;

          end;

          sqlPrijave_v_skupini.Next;
        end;
        sqlPrijave_v_skupini.Close;

        if NosilecKreditor_prm AND (Recepcija_prm<>'KRKA_ZDR') then
          PostaviPodatkeNosilcaPlacila;
      end;
    end
    else
      AkontacijaOK := false;
  end;

  procedure Kontrola_PTT;
  var
    Telefon : integer;
    Stavek : string;
  begin
    with dmOdjava do
      if (Hotelski_prosti <> 2) AND (not Auto) then begin
        Telefon := dmCheckPTT.TelefonVSobi(tblRacuniPROSTOR_ID.AsInteger,dmOdjava.TekociObrat);

        if Telefon <> 0 then begin

          Stavek := 'select count(1) CNT  from IMPULZI '+
                      'where IMPULZI>0 and CENA>0 and STATUS=0 '+
                       ' and DATUM_KLICA >= '+FormatSQLDate(tblRacuniBivaOd.AsDateTime) +
                       ' and TELEFON_ID = '+IntToStr(Telefon);
          if RecpGlob.KontrolaFirma_prm then
            Stavek := Stavek + ' and nvl(FIRMA,'+IntToStr(RecpGlob.FirmaObrat)+') = '+ IntToStr(RecpGlob.FirmaObrat);

          dmsql.query(KonvertSQL.Prevedi_SQL(Stavek),'DBRECEPC');

          if (not dmsql.Prazno) AND (dmsql.sql.fieldbyname('CNT').AsInteger > 0) then begin
            MessageDlg(PrevedenTekst('Na interni telefonski številki sobe ')+IntToStr(tblRacuniPROSTOR_ID.AsInteger)+
                       PrevedenTekst(' so nerazpojeni telefonski pogovori !'),mtWarning,[mbOk],0);
          end;
        end;
      end;
  end;

  procedure KontrolaMirovanja;
  var
    Gost : double;

    procedure KontrolaGosta;
    var
      Tekst : string;
    begin
      Tekst := '';

      dmsql.query('select RACUNI.RACUN_ID, GOST.NAZIV as ImeGosta, STR_MESTO.NAZIV as Obrat, RACUNI.DATUM_RACUNA '+
                    'from RACUNI, GOST, STR_MESTO '+
                   'where RACUNI.STATUS = 4 '+
                    ' and RACUNI.GOST_ID = GOST.GOST_ID '+
                    ' and RACUNI.OBRAT_ID = STR_MESTO.STR_MESTO_ID '+
                    ' and RACUNI.GOST_ID = '+FloatToStr(Gost),'DBRECEPC');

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
                      ' and RACUNI.GOST_ID = '+FloatToStr(Gost)),'DBRECEPC');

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
        MessageDlg(Tekst ,mtWarning,[mbOk],0);
    end;

  begin
    with dmOdjava do
      if (Hotelski_prosti = 0) AND (not Auto) then begin

        { kontrola nosilca }
        Gost := tblRacuni['GOST_ID'];
        KontrolaGosta;

        { kontrola povezanih prijav }
        sqlPovezane_prij.Close;
        sqlPovezane_prij.SQL.Clear;
        sqlPovezane_prij.SQL.Add('select PRIJAVA.GOST_ID ' +
                                 'from RACUN_PRIJAVE, PRIJAVA ' +
                                 'where RACUN_PRIJAVE.RACUN_ID = ' + IntToStr(StRacuna_1) +
                                  ' AND RACUN_PRIJAVE.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID '+
                                  ' AND RACUN_PRIJAVE.STATUS<>3');
        sqlPovezane_prij.Open;

        while (not sqlPovezane_prij.EOF) do begin

          Gost := sqlPovezane_prij['GOST_ID'];
          KontrolaGosta;

          sqlPovezane_prij.Next
        end;
        sqlPovezane_prij.Close;
      end;
  end;

  procedure PrikaziClanKluba;
  var
    Gost : double;

    procedure KontrolaGosta;
    var
      NivoKluba, Tekst : string;
    begin
      if (Recepcija_prm='HIT') AND CheckClanKluba_prm AND (Gost <> 0) then begin
        if JeClakKluba(Gost, NivoKluba) then begin

          Tekst :=   PrevedenTekst('Gost  ')+NazivGostaIzSifranta(Gost)+
                     PrevedenTekst(' je imetnik kartice  -  ')+ NivoKluba + '    ';

          MessageDlg(Tekst ,mtWarning,[mbOk],0);
        end;
      end;
    end;

  begin
    with dmOdjava do
      if (Hotelski_prosti in [0,1]) AND (not Auto) then begin

        { kontrola nosilca }
        Gost := tblRacuni['GOST_ID'];
        KontrolaGosta;

        { kontrola povezanih prijav }
        sqlPovezane_prij.Close;
        sqlPovezane_prij.SQL.Clear;
        sqlPovezane_prij.SQL.Add('select PRIJAVA.GOST_ID ' +
                                 'from RACUN_PRIJAVE, PRIJAVA ' +
                                 'where RACUN_PRIJAVE.RACUN_ID = ' + IntToStr(StRacuna_1) +
                                  ' AND RACUN_PRIJAVE.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID '+
                                  ' AND RACUN_PRIJAVE.STATUS<>3');
        sqlPovezane_prij.Open;

        while (not sqlPovezane_prij.EOF) do begin

          Gost := sqlPovezane_prij['GOST_ID'];
          KontrolaGosta;

          sqlPovezane_prij.Next
        end;
        sqlPovezane_prij.Close;
      end;
  end;

  procedure CheckRacuniSobe;
  var
    Prijave,Stavek : string;
  begin
    with dmOdjava do
      if CheckRacuniSobe_prm then begin

        Prijave := IntToStr(tblRacuni['PRIJAVA_ID']);

        sqlPovezane_prij.Close;
        sqlPovezane_prij.SQL.Clear;
        sqlPovezane_prij.SQL.Add('select RACUN_ID, PRIJAVA_ID, PRISTOP_ZAP, STATUS ' +
                                 'from RACUN_PRIJAVE ' +
                                 'where RACUN_ID = ' + IntToStr(StRacuna_1) +
                                  ' AND STATUS<>3');
        sqlPovezane_prij.Open;

        while not sqlPovezane_prij.EOF do begin

          Prijave := Prijave + ',' + IntToStr(sqlPovezane_prij['PRIJAVA_ID']);


          sqlPovezane_prij.Next;
        end;
        sqlPovezane_prij.Close;

        try

          {dmSQL.Query('select RACUNI.RACUN_ID from RACUNI '+
                      ' where RACUNI.PRIJAVA_ID in ('+Prijave+')', 'dbRecepc');}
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
            if (not IzhodDirekt) then
              MessageDlg(PrevedenTekst('Pozor, obstaja gastro raèun s paketnimi storitvami!'),mtWarning,[mbOk],0);
          end;
          dmSQL.SQL.Close;
        except
        end;
      end;
  end;

  function KontrolaPosamicnihStoriteOK : boolean;
  var
    OK : boolean;
    Prijava : LongInt;

(*  function KontrolaStoritevPrijave(Prijava : LongInt) : boolean;
    var
      Params : array[0..0] of Variant;
    begin
      Result := true;

      Params[0] := Prijava;
      dmSQL.QueryPrm(KonvertSQL.Prevedi_SQL(
                  'select PREMESTITEV_ID from PREMESTITEV'+
                  ' where PRIJAVA_ID=:P_id'+
                    {' and VRSTA_STORITVE>='+IntToStr(Dodatne)+}
                    ' and NAC_OBR_STORITEV=1'+
                    ' and ( ((VRSTA_STORITVE in (3,4) OR OBLIKA_STORITVE=1) AND (CENA_SIT<>0 or CENA_VLT<>0) AND Trunc(DAT_ZAC)<>Trunc(DAT_KON) ) OR '+
                    '       (VRSTA_STORITVE>4 AND (KOLICINA*CENA_SIT<>0 or KOLICINA*CENA_VLT<>0) ) ) '+
                    ' and IZPIS_DANE = 0'+
                    ' and RACUN_ZAP_PLACILO is Null'), 'dbRecepc', Params);

      if (not dmSQL.Prazno) AND
         (dmSQL.SQL.FieldByName('PREMESTITEV_ID').AsInteger<>0) then
        Result := false;    {!!!!!}

    end;      *)

    function KontrolaNeplacStoritev : boolean;
    begin
      Result := true;
      dmOdjava.sqlNeplacDS.Close;
      dmOdjava.sqlNeplacDS.paramByName('R_ID').AsInteger:=dmOdjava.StRacuna_1;
      dmOdjava.sqlNeplacDS.Open;

      if not (dmOdjava.sqlNeplacDS.Bof AND dmOdjava.sqlNeplacDS.Eof) then begin
        Result := frmNeplacDS.ShowModal=mrOK;
        dmOdjava.BlokadaNPL := Result and PrekiniNPL_Prosti_prm;
      end;
      dmOdjava.sqlNeplacDS.Close;
    end;

  var
    Tekst : string;
    Je_ZDR : boolean;
    ZDR_id : integer;
  begin
    with dmOdjava do
      if (Hotelski_prosti in [0,1]) AND (not Auto) then begin

        BlokadaNPL := false;
        OK := true;
        Je_ZDR := false;
        ZDR_id := 0;
        { kontrola nosilca }
        Prijava := tblRacuni['PRIJAVA_ID'];

        if (Hotelski_prosti = 1) then
          OK := true
        else
          OK := KontrolaNeplacStoritev;

        if OK AND (not BlokadaNPL) AND KontrolaStor_ZDR_prm then begin
          OK := KontrolaStoritev_ZDR_Prijave(dmOdjava.TekociObrat,tblRacuni['PRIJAVA_ID'], ZDR_id);

          if OK then begin
            { kontrola povezanih prijav }
            sqlPovezane_prij.Close;
            sqlPovezane_prij.SQL.Clear;
            sqlPovezane_prij.SQL.Add('select RACUN_ID, PRIJAVA_ID, PRISTOP_ZAP, STATUS ' +
                                     'from RACUN_PRIJAVE ' +
                                     'where RACUN_ID = ' + IntToStr(StRacuna_1) +
                                      ' AND STATUS<>3');
            sqlPovezane_prij.Open;

            while (not sqlPovezane_prij.EOF) AND OK do begin

              if OK then begin
                OK := KontrolaStoritev_ZDR_Prijave(dmOdjava.TekociObrat,sqlPovezane_prij['PRIJAVA_ID'], ZDR_id);
              end;

              if OK then
                sqlPovezane_prij.Next
              else
                Prijava := sqlPovezane_prij['PRIJAVA_ID'];
            end;
            sqlPovezane_prij.Close;
          end;

          if not OK then begin
            if Prevedi_prm then
              Tekst := NazivGosta_prijava(Prijava)+PrevedenTekst(' nije platio usluge ZDRAVSTVO. Prekid obrade raèuna')
            else begin
              case ZDR_id of
                1 :  Tekst := NazivGosta_prijava(Prijava)+PrevedenTekst(' ima nezakljuèene WELLNESS-1 storitve. Prekinitev');
                2 :  Tekst := NazivGosta_prijava(Prijava)+PrevedenTekst(' ima nezakljuèene WELLNESS-2 storitve. Prekinitev');
                else Tekst := NazivGosta_prijava(Prijava)+PrevedenTekst(' ima nezakljuèene ZDRAVSTVENE storitve. Prekinitev');
              end;
            end;

            if PrekiniNPL_Prosti_prm AND (dmOdjava.TipRacuna=0) then begin
              Application.MessageBox(PChar(Tekst+'!'),
                                     PChar(PrevedenTekst('Napaka')),
                                     MB_ICONHAND+MB_OK);

              Result := false;
              IzhodDirekt := false;
            end
            else begin
              if (OperacDirekt<>0) AND (Recepcija_prm='HIT') then
                Result := true
              else if Application.MessageBox(PChar(Tekst+'?'),
                                        PChar(PrevedenTekst('Napaka')),MB_ICONHAND+MB_YESNO) = IDYES then begin
                Result := false;
                IzhodDirekt := false;
              end
              else
                Result := true;
            end;
          end
          else
            Result := OK;

        end
        else
          Result := OK;

        if OK AND BlokadaNPL then begin
          TipRacuna := 1;
          PrikaziZaporednostRacuna(frmOdjava);
        end;


(*
        if (Hotelski_prosti = 1) then
          OK := true
        else
          OK := KontrolaStoritevPrijave(tblRacuni['PRIJAVA_ID']);

        if OK then begin
          OK := KontrolaStoritev_ZDR_Prijave(dmOdjava.TekociObrat,tblRacuni['PRIJAVA_ID'], ZDR_id);
          Je_ZDR := not OK;
        end;

        if OK then begin
          { kontrola povezanih prijav }
          sqlPovezane_prij.Close;
          sqlPovezane_prij.SQL.Clear;
          sqlPovezane_prij.SQL.Add('select RACUN_ID, PRIJAVA_ID, PRISTOP_ZAP, STATUS ' +
                                   'from RACUN_PRIJAVE ' +
                                   'where RACUN_ID = ' + IntToStr(StRacuna_1) +
                                    ' AND STATUS<>3');
          sqlPovezane_prij.Open;

          while (not sqlPovezane_prij.EOF) AND OK do begin

            if (Hotelski_prosti = 1) then
              OK := true
            else
              OK := KontrolaStoritevPrijave(sqlPovezane_prij['PRIJAVA_ID']);

            if OK then begin
              OK := KontrolaStoritev_ZDR_Prijave(dmOdjava.TekociObrat,sqlPovezane_prij['PRIJAVA_ID'], ZDR_id);
              Je_ZDR := not OK;
            end;

            if OK then
              sqlPovezane_prij.Next
            else
              Prijava := sqlPovezane_prij['PRIJAVA_ID'];
          end;
          sqlPovezane_prij.Close;
        end;

        if not OK then begin
          if Je_ZDR then begin
            if Prevedi_prm then
              Tekst := NazivGosta_prijava(Prijava)+PrevedenTekst(' nije platio usluge ZDRAVSTVO. Prekid obrade raèuna')
            else begin
              case ZDR_id of
                1 :  Tekst := NazivGosta_prijava(Prijava)+PrevedenTekst(' ima nezakljuèene WELLNESS-1 storitve. Prekinitev');
                2 :  Tekst := NazivGosta_prijava(Prijava)+PrevedenTekst(' ima nezakljuèene WELLNESS-2 storitve. Prekinitev');
                else Tekst := NazivGosta_prijava(Prijava)+PrevedenTekst(' ima nezakljuèene ZDRAVSTVENE storitve. Prekinitev');
              end;
            end;
          end
          else begin
            if Prevedi_prm then
              Tekst := NazivGosta_prijava(Prijava)+PrevedenTekst(' nije platio odvojene dodatne usluge. Prekid obrade raèuna')
            else
              Tekst := NazivGosta_prijava(Prijava)+PrevedenTekst(' ima neplaèane posamiène storitve. Prekinitev');
          end;

          if PrekiniNPL_Prosti_prm AND (dmOdjava.TipRacuna=0) then begin
            Application.MessageBox(PChar(Tekst+'!'),
                                   PChar(PrevedenTekst('Napaka')),
                                   MB_ICONHAND+MB_OK);

            Result := false;
            IzhodDirekt := false;
          end
          else begin
            if (OperacDirekt<>0) AND (Recepcija_prm='HIT') then
              Result := true
            else if Application.MessageBox(PChar(Tekst+'?'),
                                      PChar(PrevedenTekst('Napaka')),MB_ICONHAND+MB_YESNO) = IDYES then begin
              Result := false;
              IzhodDirekt := false;
            end
            else
              Result := true;
          end;
        end
        else
          Result := true;  *)
      end
      else
        Result := true;
  end;

  procedure KontrolirajPopustRezervacije;
  var
    Procent,Popust_proc,Popust_znes : Double;
    Rezervacija,Dolocilo,Popust_id : LongInt;
    I_ti : Integer;
    Tekst : string;
  begin
    with dmOdjava do begin
      try
        dmSQL.Query('select REZERVACIJA_ID,POSTAVKA_ID from PRIJAVA '+
                    'where OBRAT_ID='+IntToStr(dmOdjava.TekociObrat)+
                     ' and PRIJAVA_ID='+IntToStr(tblRacuniPRIJAVA_ID.AsInteger), 'dbRecepc');
        if (not dmSQL.Prazno) AND
           (dmSQL.SQL.FieldByName('REZERVACIJA_ID').AsInteger<>0) AND
           (dmSQL.SQL.FieldByName('POSTAVKA_ID').AsInteger<>0) then begin

          Rezervacija := dmSQL.SQL.FieldByName('REZERVACIJA_ID').AsInteger;
          Dolocilo    := dmSQL.SQL.FieldByName('POSTAVKA_ID').AsInteger;

        { ---- popust iz dolocila rezervacije -----

          dmSQL.Query('select POPUST_ID,POPUST_PROC,POPUST_ZNES from REZERV_DOLOCILA '+
                      'where REZERVACIJA_ID='+IntToStr(Rezervacija)+
                       ' and DOLOCILO_ID='+IntToStr(Dolocilo), 'dbRecepc');
          if (not dmSQL.Prazno) then begin
            Popust_id   := dmSQL.SQL.FieldByName('POPUST_ID').AsInteger;
            Popust_proc := dmSQL.SQL.FieldByName('POPUST_PROC').AsFloat;
            Popust_znes := dmSQL.SQL.FieldByName('POPUST_ZNES').AsFloat;

            if Popust_id <> 0 then begin
              tblRacuni['POPUST_ID_1'] := Popust_id;
              if Popust_OK(tblRacuni['POPUST_ID_1'], Procent) then
                tblRacuniPROC_POPUST_1.AsFloat := Procent;
              if (Procent=0) AND (Procent<>Popust_proc) then
                tblRacuniPROC_POPUST_1.AsFloat := Popust_proc;
              IzvediPreracun(true);
              tblRacuni['ZNESEK_POPUST_1'] := (Popust_znes * Dni_gostov);
            end;
          end;  }

          {--------- popust preko REZERV_POPUSTI ---------------}

          sqlRezerv_popusti.SQL.Clear;
          sqlRezerv_popusti.SQL.Add(KonvertSQL.Prevedi_SQL(
                                    'select REZERV_POPUSTI.POPUST_ID, REZERV_POPUSTI.ODSTOTEK, '+
                                           'REZERV_POPUSTI.ZNESEK, REZERV_POPUSTI.VALUTA_ID '+
                                     ' from REZERV_POPUSTI,POPUST '+
                                     'where REZERV_POPUSTI.POPUST_ID = POPUST.POPUST_ID '+
                                      ' and POPUST.VRSTA = '''+'R'''+
                                      ' and (nvl(REZERV_POPUSTI.DOLOCILO_ID,0)=0 or REZERV_POPUSTI.DOLOCILO_ID='+IntToStr(Dolocilo)+')'+
                                      ' and REZERV_POPUSTI.POG_REZ_ID = '+IntToStr(Rezervacija)+
                                     ' order by REZERV_POPUSTI.POZICIJA'));
          sqlRezerv_popusti.Open;

          I_ti := 0;

          while not sqlRezerv_popusti.EOF do begin

            IzvediPreracun(false);

            Popust_id   := sqlRezerv_popusti.FieldByName('POPUST_ID').AsInteger;
            Popust_proc := sqlRezerv_popusti.FieldByName('ODSTOTEK').AsFloat;

            if sqlRezerv_popusti.FieldByName('ZNESEK').AsFloat<>0 then begin
              if sqlRezerv_popusti.FieldByName('VALUTA_ID').AsInteger =  VodilnaValuta_prm  then
                Popust_znes := sqlRezerv_popusti.FieldByName('ZNESEK').AsFloat
              else begin
                if EuroAktiven_prm then   { euro - teèajnica }
                  Popust_znes := ZaokroziSIT(sqlRezerv_popusti.FieldByName('ZNESEK').AsFloat /
                                             dmTecaji.VrniTec(Date,1, sqlRezerv_popusti.FieldByName('VALUTA_ID').AsInteger))
                else
                  Popust_znes := ZaokroziSIT(sqlRezerv_popusti.FieldByName('ZNESEK').AsFloat *
                                             dmTecaji.VrniTec(Date,1, sqlRezerv_popusti.FieldByName('VALUTA_ID').AsInteger));
              end;

              if ZnPop_Dni_gost_prm then
                Popust_znes := Popust_znes * Dni_gostov;
            end
            else
              Popust_znes := 0;

            if (Popust_id <> 0) AND Popust_OK(Popust_id, Procent) then begin
              if (Popust_proc=0) and (Popust_znes=0) and (Procent<>0) then
                Popust_proc := Procent;

              Inc(I_ti);

              Postavi_I_ti_Popust(I_ti,Popust_id,Popust_proc,Popust_znes,false);
            end;


            sqlRezerv_popusti.Next;
          end;
          sqlRezerv_popusti.Close;

        end;
      except
        if Prevedi_prm then
          Tekst := 'Greška kot kontrole popusta prema rezervaciji!'
        else
          Tekst := 'Napaka pri kontroli popusta iz rezervacije!';

        SplosnaNapaka(Tekst);
      end;
    end;
  end;

  procedure KontrolirajPopustPogodbe;
  var
    Procent,Popust_proc,Popust_znes : Double;
    Popust_id : LongInt;
    I_ti : Integer;
    Tekst : string;
  begin
    with dmOdjava do begin
      try
        sqlRezerv_popusti.SQL.Clear;
        sqlRezerv_popusti.SQL.Add(KonvertSQL.Prevedi_SQL(
                                  'select POGODBA_POPUSTI.POPUST_ID, POGODBA_POPUSTI.ODSTOTEK, '+
                                         'POGODBA_POPUSTI.ZNESEK, POGODBA_POPUSTI.VALUTA_ID '+
                                   ' from POGODBA_POPUSTI,POPUST '+
                                   'where POGODBA_POPUSTI.POPUST_ID = POPUST.POPUST_ID '+
                                    ' and POPUST.VRSTA = '''+'R'''+
                                    ' and POGODBA_POPUSTI.POG_REZ_ID = '+IntToStr(dmOdjava.StPogodbe)+
                                   ' order by POGODBA_POPUSTI.POZICIJA'));
        sqlRezerv_popusti.Open;

        I_ti := 0;

        while not sqlRezerv_popusti.EOF do begin

          IzvediPreracun(false);

          Popust_id   := sqlRezerv_popusti.FieldByName('POPUST_ID').AsInteger;
          Popust_proc := sqlRezerv_popusti.FieldByName('ODSTOTEK').AsFloat;

          if sqlRezerv_popusti.FieldByName('ZNESEK').AsFloat<>0 then begin
            if sqlRezerv_popusti.FieldByName('VALUTA_ID').AsInteger =  VodilnaValuta_prm  then
              Popust_znes := sqlRezerv_popusti.FieldByName('ZNESEK').AsFloat
            else begin
              if EuroAktiven_prm then   { euro - teèajnica }
                Popust_znes := ZaokroziSIT(sqlRezerv_popusti.FieldByName('ZNESEK').AsFloat /
                                           dmTecaji.VrniTec(Date,1, sqlRezerv_popusti.FieldByName('VALUTA_ID').AsInteger))
              else
                Popust_znes := ZaokroziSIT(sqlRezerv_popusti.FieldByName('ZNESEK').AsFloat *
                                           dmTecaji.VrniTec(Date,1, sqlRezerv_popusti.FieldByName('VALUTA_ID').AsInteger));
            end;

            if ZnPop_Dni_gost_prm then
              Popust_znes := Popust_znes * Dni_gostov;
          end
          else
            Popust_znes := 0;

          if (Popust_id <> 0) AND Popust_OK(Popust_id, Procent) then begin
            if Procent<>0 then
              Popust_proc := Procent;

            Inc(I_ti);

            Postavi_I_ti_Popust(I_ti,Popust_id,Popust_proc,Popust_znes,false);
          end;


          sqlRezerv_popusti.Next;
        end;
        sqlRezerv_popusti.Close;

      except
        if Prevedi_prm then
          Tekst := 'Greška kot kontrole popusta prema rezervaciji!'
        else
          Tekst := 'Napaka pri kontroli popusta iz rezervacije!';

        SplosnaNapaka(Tekst);
      end;
    end;
  end;

  procedure KontrolirajCRM_Popust;
  var
    dmSQL1:TdmSql;
    Procent,Popust_proc : Double;
    Popust_id : LongInt;
    I_ti : Integer;
    Tekst : string;
    OK : boolean;

    function PotrdiCRM : boolean;
    var
      Tekst : string;
    begin
      if Prevedi_prm then
        Tekst := 'Gostu pripada CRM popust! Potrdi uporabo CRM popusta.'
      else
        Tekst := 'Gostu pripada CRM popust! Potrdi uporabo CRM popusta.';

      Result := SporociloPotrdi(Tekst);
    end;

  begin
    with dmOdjava do begin
      if CRM_prm AND (tblRacuniGOST_ID.Value <> 0) then

        try
          dmSQL1:=TdmSql.Create(self);

          try
            if CRM_HIS_prm then
              dmSQL1.Query(KonvertSQL.Prevedi_SQL(
                           'select CRMGOST.CRM_ID, CRMGOST.CRM_RAZRED, CRMPOPUSTI.POPUST_PROC, '+
                                ' CRMPOPUSTI.PODROCJE '+
                           ' from CRMGOST, CRMPOPUSTI '+
                          ' where nvl(CRMPOPUSTI.PODROCJE,'+#39+'HIS'+#39+') = '+#39+'HIS'+#39+
                            ' and CRMGOST.CRM_RAZRED = CRMPOPUSTI.CRM_RAZRED(+) '+
                            ' and CRMGOST.GOST_ID='+FloatToStr(tblRacuniGOST_ID.Value)), 'dbRecepc')
            else
              dmSQL1.Query(KonvertSQL.Prevedi_SQL(
                           'select CRMGOST.CRM_ID, CRMGOST.CRM_RAZRED, CRMPOPUSTI.POPUST_PROC, '+
                                ' CRMPOPUSTI.PODROCJE '+
                           ' from CRMGOST, CRMPOPUSTI '+
                          ' where CRMGOST.CRM_RAZRED = CRMPOPUSTI.CRM_RAZRED(+) '+
                            ' and CRMGOST.GOST_ID='+FloatToStr(tblRacuniGOST_ID.Value)), 'dbRecepc');

            OK := true;
            if dmSQL1.SQL.EOF OR (not PotrdiCRM) then
              OK := false;

            if OK then
              while not dmSQL1.SQL.EOF do begin

                Popust_id := 0;

                if (dmSQL1.SQL.FieldByName('POPUST_PROC').AsFloat<>0) AND
                   (dmSQL1.SQL.FieldByName('PODROCJE').AsString = 'GIS') then begin
                  Popust_id   := CRM_PopId_G_prm;
                  Popust_proc := dmSQL1.SQL.FieldByName('POPUST_PROC').AsFloat;
                end
                else if (dmSQL1.SQL.FieldByName('POPUST_PROC').AsFloat<>0) AND
                        ((dmSQL1.SQL.FieldByName('PODROCJE').AsString = 'ZIS') OR
                         (dmSQL1.SQL.FieldByName('PODROCJE').AsString = 'WELLNESS')) then begin
                  Popust_id   := CRM_PopId_Z_prm;
                  Popust_proc := dmSQL1.SQL.FieldByName('POPUST_PROC').AsFloat;
                end
                else if (dmSQL1.SQL.FieldByName('POPUST_PROC').AsFloat<>0) then begin
                  Popust_id   := CRM_PopId_H_prm;
                  Popust_proc := dmSQL1.SQL.FieldByName('POPUST_PROC').AsFloat;
                end;


                if (Popust_id <> 0) AND Popust_OK(Popust_id, Procent) then begin

                  I_ti := 0;

                  if (tblRacuniPOPUST_ID_1.AsInteger = 0) OR (tblRacuniPOPUST_ID_1.AsInteger = Popust_id) then
                    I_ti := 1
                  else if (tblRacuniPOPUST_ID_2.AsInteger = 0) OR (tblRacuniPOPUST_ID_2.AsInteger = Popust_id) then
                    I_ti := 2
                  else if (tblRacuniPOPUST_ID_3.AsInteger = 0) OR (tblRacuniPOPUST_ID_3.AsInteger = Popust_id) then
                    I_ti := 3
                  else if (tblRacuniPOPUST_ID_4.AsInteger = 0) OR (tblRacuniPOPUST_ID_4.AsInteger = Popust_id) then
                    I_ti := 4;

                  if I_ti > 0 then begin
                    Postavi_I_ti_Popust(I_ti,Popust_id,Popust_proc,0,false);
                  end;
                end;

                tblRacuniCRM_ID.AsString := dmSQL1.SQL.FieldByName('CRM_ID').AsString;

                dmSQL1.SQL.Next;
              end;

          except
            if Prevedi_prm then
              Tekst := 'Greška kot kontrole CRM popusta gosta!'
            else
              Tekst := 'Napaka pri kontroli CRM popusta gosta!';

            SplosnaNapaka(Tekst);
          end;

        finally
          dmSQL1.Free;
//          dmSQL1:=Nil;
        end;

    end;
  end;

  procedure KontrolirajPopustGosta;
  var
    Procent,Popust_proc,Popust_znes,VrBonus : Double;
    Popust_id : LongInt;
    I_ti : Integer;
    Tekst : string;
  begin
    with dmOdjava do begin
      try
        dmSQL.Query('select POPUST_ID,ODSTOTEK,BONUS from GOST '+
                    'where GOST_ID='+FloatToStr(tblRacuniGOST_ID.Value), 'dbRecepc');
        if (not dmSQL.Prazno) then begin

          VrBonus := dmSQL.SQL.FieldByName('BONUS').AsFloat;

          if PopustGosta_racun_prm AND
             (dmSQL.SQL.FieldByName('POPUST_ID').AsInteger<>0) AND
             (dmSQL.SQL.FieldByName('ODSTOTEK').AsFloat<>0) then begin

            Popust_id   := dmSQL.SQL.FieldByName('POPUST_ID').AsInteger;
            Popust_proc := dmSQL.SQL.FieldByName('ODSTOTEK').AsFloat;

            if (Popust_id <> 0) AND Popust_OK(Popust_id, Procent) then begin
              if Procent<>0 then
                Popust_proc := Procent;

              if (tblRacuniPOPUST_ID_1.AsInteger = Popust_id) OR
                 (tblRacuniPOPUST_ID_2.AsInteger = Popust_id) OR
                 (tblRacuniPOPUST_ID_3.AsInteger = Popust_id) OR
                 (tblRacuniPOPUST_ID_4.AsInteger = Popust_id) then
                Exit;

              I_ti := 0;

              if OmejiNaMaxPopust_prm then begin
                if (tblRacuniPOPUST_ID_1.AsInteger = 0) OR (tblRacuniPROC_POPUST_1.Value < Popust_proc) then
                  I_ti := 1;
              end
              else begin
                if tblRacuniPOPUST_ID_1.AsInteger = 0 then
                  I_ti := 1
                else if tblRacuniPOPUST_ID_2.AsInteger = 0 then
                  I_ti := 2
                else if tblRacuniPOPUST_ID_3.AsInteger = 0 then
                  I_ti := 3
                else if tblRacuniPOPUST_ID_4.AsInteger = 0 then
                  I_ti := 4;
              end;

              if I_ti > 0 then
                Postavi_I_ti_Popust(I_ti,Popust_id,Popust_proc,0,false);
            end;
          end;

          if (VrBonus<>0)  then begin

            Popust_id   := BonusPopust_prm;
            Popust_znes := VrBonus;
            ZnesekBonus := VrBonus;

            if (Popust_id <> 0) AND Popust_OK(Popust_id, Procent) then begin

              I_ti := 0;

              if tblRacuniPOPUST_ID_1.AsInteger = 0 then
                I_ti := 1
              else if tblRacuniPOPUST_ID_2.AsInteger = 0 then
                I_ti := 2
              else if tblRacuniPOPUST_ID_3.AsInteger = 0 then
                I_ti := 3
              else if tblRacuniPOPUST_ID_4.AsInteger = 0 then
                I_ti := 4;

              if I_ti > 0 then
                Postavi_I_ti_Popust(I_ti,Popust_id,0,Popust_znes,false);
            end;
          end;
        end;
      except
        if Prevedi_prm then
          Tekst := 'Greška kot kontrole popusta gosta!'
        else
          Tekst := 'Napaka pri kontroli popusta gosta!';

        SplosnaNapaka(Tekst);
      end;
    end;
  end;

  procedure KontrolirajPopustGostaObrat;
  var
    Procent,Popust_proc : Double;
    Popust_id : LongInt;
    I_ti : Integer;
    Tekst : string;
  begin
    with dmOdjava do begin
      try
        dmSQL.Query('select PARTNER_POPUST.POPUST_ID,PARTNER_POPUST.ODSTOTEK as ODST_PP,POPUST.ODSTOTEK as ODST_OSN '+
                    'from PARTNER_POPUST,POPUST '+
                    'where PARTNER_POPUST.POPUST_ID = POPUST.POPUST_ID '+
                     ' and PARTNER_POPUST.PART_GOST = 1 '+
                     ' and PARTNER_POPUST.PARTNER_ID='+FloatToStr(tblRacuniGOST_ID.Value)+
                     ' and (PARTNER_POPUST.OBRAT_ID is null OR '+
                           'PARTNER_POPUST.OBRAT_ID = '+IntToStr(dmOdjava.TekociObrat)+')', 'dbRecepc');
        if (not dmSQL.Prazno) AND
           (dmSQL.SQL.FieldByName('POPUST_ID').AsInteger<>0) AND
           ((dmSQL.SQL.FieldByName('ODST_PP').AsFloat<>0) OR
            (dmSQL.SQL.FieldByName('ODST_OSN').AsFloat<>0)) then begin

          Popust_id   := dmSQL.SQL.FieldByName('POPUST_ID').AsInteger;
          if dmSQL.SQL.FieldByName('ODST_PP').AsFloat<>0 then
            Popust_proc := dmSQL.SQL.FieldByName('ODST_PP').AsFloat
          else
            Popust_proc := dmSQL.SQL.FieldByName('ODST_OSN').AsFloat;

          if (Popust_id <> 0) AND Popust_OK(Popust_id, Procent) then begin
            if (Popust_proc=0) AND (Procent<>0) then
              Popust_proc := Procent;

            if (tblRacuniPOPUST_ID_1.AsInteger = Popust_id) OR
               (tblRacuniPOPUST_ID_2.AsInteger = Popust_id) OR
               (tblRacuniPOPUST_ID_3.AsInteger = Popust_id) OR
               (tblRacuniPOPUST_ID_4.AsInteger = Popust_id) then
              Exit;

            I_ti := 0;

            if OmejiNaMaxPopust_prm then begin
              if (tblRacuniPOPUST_ID_1.AsInteger = 0) OR (tblRacuniPROC_POPUST_1.Value < Popust_proc) then
                I_ti := 1;
            end
            else begin
              if tblRacuniPOPUST_ID_1.AsInteger = 0 then
                I_ti := 1
              else if tblRacuniPOPUST_ID_2.AsInteger = 0 then
                I_ti := 2
              else if tblRacuniPOPUST_ID_3.AsInteger = 0 then
                I_ti := 3
              else if tblRacuniPOPUST_ID_4.AsInteger = 0 then
                I_ti := 4;
            end;

            if I_ti > 0 then
              Postavi_I_ti_Popust(I_ti,Popust_id,Popust_proc,0,false);

          end;
        end;
      except
        if Prevedi_prm then
          Tekst := 'Greška kot kontrole popusta gosta!'
        else
          Tekst := 'Napaka pri kontroli popusta gosta!';

        SplosnaNapaka(Tekst);
      end;
    end;
  end;

  procedure KontrolirajPopustNaObdobje;
  var
    Procent,Popust_proc : Double;
    Popust_id : LongInt;
    I_ti,ObdobjeDni : Integer;
    Tekst : string;
  begin
    with dmOdjava do begin
      try
        {ObdobjeDni := Trunc(tblRacuniBivaDo.AsDateTime) - Trunc(tblRacuniBivaDo.AsDateTime);}
        ObdobjeDni := Trunc(tblRacuniDATUM_DO.AsDateTime) - Trunc(tblRacuniDATUM_OD.AsDateTime);

        dmSQL.Query('select POPUST_ID,ODSTOTEK from POPUST '+
                     'where VRSTA='+#39+'R'+#39+' and LETO_OD <='+IntToStr(ObdobjeDni), 'dbRecepc');
        if (not dmSQL.Prazno) AND
           (dmSQL.SQL.FieldByName('POPUST_ID').AsInteger<>0) AND
           (dmSQL.SQL.FieldByName('ODSTOTEK').AsFloat<>0) then begin

          Popust_id   := dmSQL.SQL.FieldByName('POPUST_ID').AsInteger;
          Popust_proc := dmSQL.SQL.FieldByName('ODSTOTEK').AsFloat;

          if (Popust_id <> 0) AND Popust_OK(Popust_id, Procent) then begin
            if (Popust_proc=0) AND (Procent<>0) then
              Popust_proc := Procent;

            I_ti := 0;

            if OmejiNaMaxPopust_prm then begin
              if (tblRacuniPOPUST_ID_1.AsInteger = 0) OR (tblRacuniPROC_POPUST_1.Value < Popust_proc) then
                I_ti := 1;
            end
            else begin
              if tblRacuniPOPUST_ID_1.AsInteger = 0 then
                I_ti := 1
              else if tblRacuniPOPUST_ID_2.AsInteger = 0 then
                I_ti := 2
              else if tblRacuniPOPUST_ID_3.AsInteger = 0 then
                I_ti := 3
              else if tblRacuniPOPUST_ID_4.AsInteger = 0 then
                I_ti := 4;
            end;

            if I_ti > 0 then
              Postavi_I_ti_Popust(I_ti,Popust_id,Popust_proc,0,false);

          end;
        end;
      except
        if Prevedi_prm then
          Tekst := 'Greška kot kontrole popusta gosta!'
        else
          Tekst := 'Napaka pri kontroli popusta gosta!';

        SplosnaNapaka(Tekst);
      end;
    end;
  end;

  procedure KontrolirajPopustPartner;
  var
    Procent,Popust_proc : Double;
    Popust_id : LongInt;
    I_ti : Integer;
    Tekst : string;
    dmSQL1:TdmSql;
  begin
    with dmOdjava do begin
      if {(Recepcija_prm='CATEZ') and} (ProvizijaPog<>-1) then Exit;   {popust že obdelan preko rezervacije}

      dmSQL1:=TdmSql.Create(self);
      try
        dmSQL1.Query('select PARTNER_POPUST.POPUST_ID,PARTNER_POPUST.ODSTOTEK as ODST_PP,POPUST.ODSTOTEK as ODST_OSN '+
                    'from PARTNER_POPUST,POPUST '+
                    'where PARTNER_POPUST.POPUST_ID = POPUST.POPUST_ID '+
                     ' and PARTNER_POPUST.PART_GOST = 0 '+
                     ' and PARTNER_POPUST.PARTNER_ID='+IntToStr(tblRacuniPARTNER_ID.AsInteger)+
                     ' and (PARTNER_POPUST.OBRAT_ID is null OR '+
                           'PARTNER_POPUST.OBRAT_ID = '+IntToStr(dmOdjava.TekociObrat)+')', 'dbRecepc');
        while not dmSQL1.SQL.EOF do begin
          if (dmSQL1.SQL.FieldByName('POPUST_ID').AsInteger<>0) AND
             ( (Recepcija_prm = 'HIT') OR
               ( (Recepcija_prm <> 'HIT') AND ((dmSQL1.SQL.FieldByName('ODST_PP').AsFloat<>0) OR
                                               (dmSQL1.SQL.FieldByName('ODST_OSN').AsFloat<>0))
                )
              ) then begin

            if Recepcija_prm = 'HIT' then begin
              Popust_id   := dmSQL1.SQL.FieldByName('POPUST_ID').AsInteger;
              Popust_proc := dmSQL1.SQL.FieldByName('ODST_PP').AsFloat;

              if Popust_proc=0 then begin
                if Prevedi_prm then
                  Tekst := 'Gost iz grupe Popust HIT Partner. Stavi pravi popust ! '
                else
                  Tekst := 'Gost iz skupine Popust HIT Partner. Potrebno je doloèiti popusta ! ';

                SplosnoSporocilo(Tekst);
              end;
            end
            else begin
              Popust_id   := dmSQL1.SQL.FieldByName('POPUST_ID').AsInteger;
              if dmSQL1.SQL.FieldByName('ODST_PP').AsFloat<>0 then
                Popust_proc := dmSQL1.SQL.FieldByName('ODST_PP').AsFloat
              else
                Popust_proc := dmSQL1.SQL.FieldByName('ODST_OSN').AsFloat;
            end;

            if (Popust_id <> 0) AND Popust_OK(Popust_id, Procent) then begin
              {if (Popust_proc=0) AND (Procent<>0) then
                Popust_proc := Procent;}

              if (tblRacuniPOPUST_ID_1.AsInteger = Popust_id) OR
                 (tblRacuniPOPUST_ID_2.AsInteger = Popust_id) OR
                 (tblRacuniPOPUST_ID_3.AsInteger = Popust_id) OR
                 (tblRacuniPOPUST_ID_4.AsInteger = Popust_id) then
                Exit;

              I_ti := 0;

              if OmejiNaMaxPopust_prm then begin
                if (tblRacuniPOPUST_ID_1.AsInteger = 0) OR (tblRacuniPROC_POPUST_1.Value < Popust_proc) then
                  I_ti := 1;
              end
              else begin
                if tblRacuniPOPUST_ID_1.AsInteger = 0 then
                  I_ti := 1
                else if tblRacuniPOPUST_ID_2.AsInteger = 0 then
                  I_ti := 2
                else if tblRacuniPOPUST_ID_3.AsInteger = 0 then
                  I_ti := 3
                else if tblRacuniPOPUST_ID_4.AsInteger = 0 then
                  I_ti := 4;
              end;

              if I_ti > 0 then
                Postavi_I_ti_Popust(I_ti,Popust_id,Popust_proc,0,false);

            end;
          end;
          dmSQL1.SQL.Next;
        end;
      except
        if Prevedi_prm then
          Tekst := 'Greška kot kontrole popusta gosta!'
        else
          Tekst := 'Napaka pri kontroli popusta gosta!';

        SplosnaNapaka(Tekst);
      end;

      dmSQL1.Free;
//      dmSQL1:=Nil;
    end;
  end;


  procedure KontrolirajAkontacijo_plac(ID : integer);
  var
    Znesek,NetoZnesek,TecajAkont : Double;
    Zavezanec, Placnik_id : integer;
    PozorDvojiPlacnik : boolean;
    ZnesekStr,NetoZnesekStr,TecajStr,Tekst : string;

    function TipPlacilaOK : boolean;
    begin
      Result := true;

      with dmOdjava do
        if (Zavezanec <> -1) then begin
          if Zavezanec <> Placilo_Zavezanec(sqlAkontacija['TIP_PLACILO_ID']) then begin
            Result := false;
            if Prevedi_prm then
              SplosnaNapaka('AKONTACIJU NIJE MOGUÈE PODJELITE MEÐU RAÈUNOM I DOSTAVNICU!')
            else
              SplosnaNapaka('AKONTACIJE NI MOŽNO DELITI MED DAVÈNIM ZAVEZANCEM IN NEZAVEZANCEM!'+#13#10+#13#10+
                            'Raèun je potrebno sestaviti kot deljeni raèun in roèno dodati preostali del akontacije!');
          end;
        end
        else
          Zavezanec := Placilo_Zavezanec(sqlAkontacija['TIP_PLACILO_ID']);
    end;

  begin
    with dmOdjava do begin
      {DateTimeToString(NowStr, 'dd.mm.yyyy hh:nn:ss' , Now);}
      if (tblRacuni['TIP_PLACILO_ID'] <> Null) then
        Zavezanec := tblRacuni['TIP_PLACILO_ID']
      else
        Zavezanec := -1;
      Placnik_id := 0;
      PozorDvojiPlacnik := false;

      try
        sqlAkontacija.Close;
        sqlAkontacija.SQL.Clear;
        if ID = 0 then
          sqlAkontacija.SQL.Add('select * from RACUNI_PLACILA '+
                                'where RACUN_ID=0 and RACUN_ZAP=0 and STATUS<>3 and '+
                                      '( (REZERVACIJA_ID='+IntToStr(StRezerv)+' and DATUM_UPDATE is not NULL) or '+
                                      '  (POGODBA_ID='+IntToStr(StPogodbe)+' and DATUM_UPDATE is not NULL) or '+
                                      '  REZERVACIJA_ID='+IntToStr(-tblRacuniPRIJAVA_ID.AsInteger) + ')' +
                                ' union '+
                                'select * from RACUNI_PLACILA '+
                                'where RACUN_ID=0 and RACUN_ZAP=0 and STATUS<>3 and DATUM_UPDATE is not NULL '+
                                 ' and REZERVACIJA_ID in '+
                                      '(select -PRIJAVA_ID '+
                                        ' from RACUN_PRIJAVE '+
                                      ' where RACUN_PRIJAVE.RACUN_ID = '+IntToStr(tblRacuni['RACUN_ID'])+' AND STATUS<>3)' +
                                ' union '+
                                'select * from RACUNI_PLACILA '+
                                'where RACUN_ID=0 and RACUN_ZAP=0 and STATUS<>3 and DATUM_UPDATE is not NULL '+
                                 ' and REZERVACIJA_ID in '+
                                      '(select distinct(REZERVACIJA_ID) REZERVACIJA_ID '+
                                        ' from RACUN_PRIJAVE, PRIJAVA '+
                                      ' where RACUN_PRIJAVE.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID '+
                                       '  and RACUN_PRIJAVE.RACUN_ID = '+IntToStr(tblRacuni['RACUN_ID'])+' AND STATUS<>3)')
        else
          sqlAkontacija.SQL.Add('select * from RACUNI_PLACILA '+
                                'where RACUN_ID=0 and RACUN_ZAP=0 and STATUS<>3 and '+
                                      '  REZERVACIJA_ID='+IntToStr(-tblRacuniPRIJAVA_ID.AsInteger) +
                                ' union '+
                                'select * from RACUNI_PLACILA '+
                                'where RACUN_ID=0 and RACUN_ZAP=0 and STATUS<>3 and DATUM_UPDATE is not NULL '+
                                 ' and REZERVACIJA_ID in '+
                                      '(select -PRIJAVA_ID '+
                                        ' from RACUN_PRIJAVE '+
                                      ' where RACUN_PRIJAVE.RACUN_ID = '+IntToStr(tblRacuni['RACUN_ID'])+' AND STATUS<>3)');

      {  sqlAkontacija.SQL.Add('select * from RACUNI_PLACILA '+
                              'where RACUN_ID=0 and RACUN_ZAP=0 and STATUS<>3 and '+
                                    '( (REZERVACIJA_ID='+IntToStr(StRezerv)+' and DATUM_UPDATE is not NULL) or '+
                                    '  (POGODBA_ID='+IntToStr(StPogodbe)+' and DATUM_UPDATE is not NULL) or '+
                                    '  REZERVACIJA_ID='+IntToStr(-tblRacuniPRIJAVA_ID.AsInteger) + ')');   }
        sqlAkontacija.Open;

        while not sqlAkontacija.EOF do begin

          if TipPlacilaOK then begin
            if sqlAkontacija['VALUTA_ID'] = VodilnaValuta_prm then begin
              TecajAkont := 1;
              Znesek := sqlAkontacija['DEVIZNI_ZNESEK'];
              NetoZnesek := sqlAkontacija['DEVIZNI_NETO_ZNESEK'];
            end
            else begin
              TecajAkont := dmTecaji.VrniTec(Date,1, sqlAkontacija['VALUTA_ID']);
              if EuroAktiven_prm then begin  { euro - teèajnica }
                Znesek := ZaokroziSIT(sqlAkontacija['DEVIZNI_ZNESEK'] / TecajAkont);
                NetoZnesek := ZaokroziSIT(sqlAkontacija['DEVIZNI_NETO_ZNESEK'] / TecajAkont);
              end
              else begin
                Znesek := ZaokroziSIT(sqlAkontacija['DEVIZNI_ZNESEK'] * TecajAkont);
                NetoZnesek := ZaokroziSIT(sqlAkontacija['DEVIZNI_NETO_ZNESEK'] * TecajAkont);
              end;
            end;


            str(Znesek:13:2,ZnesekStr);
            str(NetoZnesek:13:2,NetoZnesekStr);
            str(TecajAkont:15:5,TecajStr);

            if DelovniNalogVsaPlacila_prm AND (dmOdjava.DelovniNalogPog<>0) then
              dmSQL.Exec('update RACUNI_PLACILA set RACUN_ID='+IntToStr(tblRacuni['RACUN_ID'])+
                                                 ', RACUN_ZAP='+IntToStr(tblRacuni['RACUN_ZAP'])+
                                                 ', OBRAT_ID='+IntToStr(tblRacuni['OBRAT_ID'])+
                                                 ', DATUM_PLAC='+FormatSQLDateTime(Now) +
                                                 ', POZICIJA='+IntToStr(NovaPozicija_plac(tblRacuni['RACUN_ID'],tblRacuni['RACUN_ZAP'])) +
                                                 ', ZNESEK='+ZnesekStr +
                                                 ', NETO_ZNESEK='+NetoZnesekStr +
                                                 ', TECAJ='+TecajStr +
                                                 ', STAT_NALOG='+IntToStr(DelovniNalogPog) +
                         ' where RACUN_ID=0 and RACUN_ZAP=0 and '+
                                'POZICIJA='+IntToStr(sqlAkontacija['POZICIJA']), 'dbRecepc')
            else
              dmSQL.Exec('update RACUNI_PLACILA set RACUN_ID='+IntToStr(tblRacuni['RACUN_ID'])+
                                                 ', RACUN_ZAP='+IntToStr(tblRacuni['RACUN_ZAP'])+
                                                 ', OBRAT_ID='+IntToStr(tblRacuni['OBRAT_ID'])+
                                                 ', DATUM_PLAC='+FormatSQLDateTime(Now) +
                                                 ', POZICIJA='+IntToStr(NovaPozicija_plac(tblRacuni['RACUN_ID'],tblRacuni['RACUN_ZAP'])) +
                                                 ', ZNESEK='+ZnesekStr +
                                                 ', NETO_ZNESEK='+NetoZnesekStr +
                                                 ', TECAJ='+TecajStr +
                         ' where RACUN_ID=0 and RACUN_ZAP=0 and '+
                                'POZICIJA='+IntToStr(sqlAkontacija['POZICIJA']), 'dbRecepc');
          end;

          if (Placnik_id=0) and (sqlAkontacija.FieldByName('PARTNER_ID').AsInteger<>0) then
            Placnik_id := sqlAkontacija['PARTNER_ID'];

          if (Placnik_id<>0) and (Placnik_id <> sqlAkontacija.FieldByName('PARTNER_ID').AsInteger) then
            PozorDvojiPlacnik := true;



          sqlAkontacija.Next;
        end;
        sqlAkontacija.Close;

        dmSQL.Query('select PLACILO.ZAVEZANEC from RACUNI_PLACILA,PLACILO '+
                     'where RACUNI_PLACILA.TIP_PLACILO_ID=PLACILO.TIP_PLACILO_ID '+
                      ' and RACUNI_PLACILA.RACUN_ID='+IntToStr(tblRacuni['RACUN_ID'])+
                      ' and RACUNI_PLACILA.RACUN_ZAP='+IntToStr(tblRacuni['RACUN_ZAP']), 'dbRecepc');

        if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('ZAVEZANEC').Value <> Null) then
          tblRacuni['TIP_PLACILO_ID'] := dmSQL.SQL.FieldByName('ZAVEZANEC').AsInteger;

        if PozorDvojiPlacnik then
          MessageDlg(PrevedenTekst('Na raèunu je zabeleženo veè razliènih plaènikov !'),mtWarning,[mbOk],0);

        if (Placnik_id<>0) and (Placnik_id <> tblRacuni['PARTNER_ID']) then
          tblRacuni['PARTNER_ID'] := Placnik_id;


      except
        if Prevedi_prm then
          Tekst := 'Greška kot kontrole akontacije!'
        else
          Tekst := 'Napaka pri kontroli akontacije!';

        SplosnaNapaka(Tekst);
      end;

    end;
  end;

  procedure KontrolirajAkontacijo_stor;
  var
    Tekst : string;

    procedure VpisiStoritev;
    var
      Pozic : Integer;
      Znesek : Double;
      ZnesekStr,proc_str : string;
      Tarifa : integer;
      Procent : Double;
    begin
      with dmOdjava,dmStor_Cenik do begin
        PodajTarifoInProcentStoritve(VrstaStor_avans_prm,StorId_Kavans_prm, Tarifa, Procent);

        Znesek := -sqlAkontacija['ZNESEK'];
        if sqlAkontacija['VALUTA_ID'] <> VodilnaValuta_prm then
          Znesek := Tolarska_Cena(Znesek,sqlAkontacija['VALUTA_ID']);

// Igor 03.07.2013 DDV >>
        if (sqlAkontacija['DAVEK_PROC'] <> null) and (Procent <> sqlAkontacija['DAVEK_PROC']) then
          Procent := sqlAkontacija['DAVEK_PROC'];
// Igor 03.07.2013 DDV <<

        str(Znesek:16:5,ZnesekStr);
        str(Procent:13:2,proc_str);

        Pozic := NovaPozicija(tblRacuniRACUN_ID.AsInteger,tblRacuniRACUN_ZAP.AsInteger);

        dmSQL.Exec('insert into RACUN_STORITVE '+
                   '(RACUN_ID,RACUN_ZAP,POZICIJA,VEZA_ID,VRSTA_STORITVE,STORITEV_ID,CENA_SIT,CENA_VLT,KOLICINA,VALUTA_ID,OBRAT_ID,STR_MESTO_ID,STATUS,TARIFA_ID,DAVEK_PROC,'+
                    'DRZAVA_ID,TIP_GOST_ID,TIP_PROGRAM_ID,TIP_PK_ID,OBLIKA_STORITVE,IZPIS_DANE,PRIJAVA_ID) '+
                   'values ('+IntToStr(tblRacuniRACUN_ID.AsInteger)+','+
                              IntToStr(tblRacuniRACUN_ZAP.AsInteger)+','+
                              IntToStr(Pozic)+','+
                              IntToStr(sqlAkontacija['VEZA_ID'])+','+
                              IntToStr(VrstaStor_avans_prm)+','+
                              IntToStr(StorId_Kavans_prm)+','+
                              ZnesekStr+','+'0'+','+
                              '1'+','+
                              IntToStr(VodilnaValuta_prm)+','+
                              IntToStr(tblRacuniOBRAT_ID.AsInteger)+','+
                              IntToStr(tblRacuniOBRAT_ID.AsInteger)+','+
                              '99'+','+
                              IntToStr(Tarifa)+','+
                              proc_str+','+
                              IntToStr(tblRacuniDrzava.AsInteger)+','+
                              IntToStr(tblRacuniTipGosta.AsInteger)+','+
                              IntToStr(tblRacuniTipPrograma.AsInteger)+','+
                              IntToStr(tblRacuniProdajniKanal.AsInteger)+','+
                              IntToStr(0)+','+
                              IntToStr(0)+','+
                              IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+')', 'dbRecepc');

        VpisiStoritevPrijavi(VrstaStor_avans_prm,StorId_Kavans_prm,0, 1, Znesek, 0,0, tblRacuniOBRAT_ID.AsInteger);

        dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                         'VPIS KORIŠÈENEGA AVANSA    - R:'+
                         IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                         IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                         ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                         ' - '  +ImeGosta_1);

      end;
    end;

  begin
    with dmOdjava do begin
      {DateTimeToString(NowStr, 'dd.mm.yyyy hh:nn:ss' , Now);}

      try
        sqlAkontacija.Close;
        sqlAkontacija.SQL.Clear;
        sqlAkontacija.SQL.Add('select RACUN_STORITVE.VEZA_ID, RACUN_STORITVE.VALUTA_ID, AV_DDV.DAVEK_PROC, '+
                                     'sum (RACUN_STORITVE.KOLICINA * RACUN_STORITVE.CENA_SIT) as ZNESEK '+
                               ' from RACUN_STORITVE, '+
                                    '(select VEZA_ID, DAVEK_PROC from RACUN_STORITVE '+
                                     ' where VRSTA_STORITVE='+IntToStr(VrstaStor_avans_prm)+' and STORITEV_ID='+IntToStr(StorId_avans_prm)+') AV_DDV '+
                              ' where RACUN_STORITVE.VEZA_ID = AV_DDV.VEZA_ID(+) '+
                                ' and RACUN_STORITVE.VEZA_ID in (select RACUNI_PLACILA.RACUN_ID '+
                                                                 ' from RACUNI_PLACILA, RACUNI '+
                                                                ' where RACUNI.DAVCNASTEVILKA is null '+
                                                                  ' and RACUNI.RACUN_ID <> 0 '+
                                                                  ' and RACUNI_PLACILA.RACUN_ID = RACUNI.RACUN_ID '+
                                                                  ' and RACUNI_PLACILA.RACUN_ZAP = RACUNI.RACUN_ZAP '+
                                                                  ' and RACUNI_PLACILA.STATUS <> 3 '+
                                                                  ' and RACUNI_PLACILA.REZERVACIJA_ID='+IntToStr(StRezerv)+')'+
                              ' and RACUN_STORITVE.STATUS<>3 '+
                              ' group by RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.VALUTA_ID,AV_DDV.DAVEK_PROC');
        sqlAkontacija.Open;

        while not sqlAkontacija.EOF do begin

          if sqlAkontacija['ZNESEK'] <> 0 then
            VpisiStoritev;

          sqlAkontacija.Next;
        end;
        sqlAkontacija.Close;

      except
        if Prevedi_prm then
          Tekst := 'Greška kot kontrole akontacije!'
        else
          Tekst := 'Napaka pri kontroli akontacije!';

        SplosnaNapaka(Tekst);
      end;

    end;
  end;

  procedure PopustInAkontacijaRezervacij;
  begin
    with dmOdjava do begin

      if (Hotelski_prosti = 0) AND (tblRacuni['RACUN_ZAP'] = 0) then
        KontrolirajPopustRezervacije;

      KontrolirajCRM_Popust;

      if (Hotelski_prosti = 0) AND (tblRacuni['RACUN_ZAP'] = 0) then begin

        KontrolirajPopustGosta;
        if PopustGosta_racun_prm then
          KontrolirajPopustGostaObrat;

        if (Recepcija_prm='CATEZ') AND ((dmOdjava.TekociObrat = 1111) OR (dmOdjava.TekociObrat = 1911)) then
          KontrolirajPopustNaObdobje;
        if tblRacuniPARTNER_ID.AsInteger<>0 then
          KontrolirajPopustPartner;
        if (Recepcija_prm='HIT') {OR (Recepcija_prm='CATEZ')} then
          KontrolirajPopustTipaGosta;
      end;

      if (Hotelski_prosti = 0) AND (not PosameznaStoritev) then begin
        if AkontacijaOK OR (Recepcija_prm='CATEZ') OR (Recepcija_prm='OLIMJE') OR (Recepcija_prm='BLED_GHT') OR
                           (Recepcija_prm='DELFIN') OR (Recepcija_prm='ADRIA') OR (Recepcija_prm='DOBRNA') OR
                           (Recepcija_prm='UNIOR') OR (Recepcija_prm='KRKA_ZDR') then begin
          if AvansJeRacun_prm and AvansJePlacilo_prm then begin  // Garden village
            KontrolirajAkontacijo_stor;
            KontrolirajAkontacijo_plac(0);
          end
          else if AvansJeRacun_prm then
            KontrolirajAkontacijo_stor
          else
            KontrolirajAkontacijo_plac(0);
        end;
      end
      else if (Hotelski_prosti = 1) AND Obdelaj_SixPay_prm AND Rezerviraj_SixPay_prm then
        KontrolirajAkontacijo_plac(1);

    end;
  end;

  function PrenesiStoritveIzPogodbeOK : boolean;
  var
    dmSQL1:TdmSql;
    Faktor : Double;

    procedure VpisiStoritev;
    var
      Pozic : Integer;
      Znesek : Double;
      ZnesekStr,proc_str : string;
      SM,SM_id, Tarifa : integer;
      Procent : Double;
    begin
      with dmOdjava,dmStor_Cenik do begin
        PodajTarifoInProcentStoritve(dmSQL1.SQL.FieldByName('VRSTA_STORITVE').AsInteger,
                                     dmSQL1.SQL.FieldByName('STORITEV_ID').AsInteger,
                                     Tarifa, Procent);

        PostaviStrMestoStoritve(tblRacuniOBRAT_ID.AsInteger,
                                dmSQL1.SQL.FieldByName('VRSTA_STORITVE').AsInteger,
                                dmSQL1.SQL.FieldByName('STORITEV_ID').AsInteger, SM);
        if SM<>0 then
          SM_id := SM
        else
          SM_id := tblRacuniOBRAT_ID.AsInteger;

        Znesek := dmSQL1.SQL.FieldByName('CENA').AsFloat * Faktor;

        str(Znesek:16:5,ZnesekStr);
        str(Procent:13:2,proc_str);

        Pozic := NovaPozicija(tblRacuniRACUN_ID.AsInteger,tblRacuniRACUN_ZAP.AsInteger);

        dmSQL.Exec('insert into RACUN_STORITVE '+
                   '(RACUN_ID,RACUN_ZAP,POZICIJA,VRSTA_STORITVE,STORITEV_ID,CENA_SIT,CENA_VLT,KOLICINA,VALUTA_ID,'+
                    'OBRAT_ID,STR_MESTO_ID,STATUS,TARIFA_ID,DAVEK_PROC,CENIK_AI,DATUM,VEZA_ID,DRZAVA_ID,TIP_GOST_ID,TIP_PROGRAM_ID,TIP_PK_ID,OBLIKA_STORITVE,IZPIS_DANE,PRIJAVA_ID) '+
                   'values ('+IntToStr(tblRacuniRACUN_ID.AsInteger)+','+
                              IntToStr(tblRacuniRACUN_ZAP.AsInteger)+','+
                              IntToStr(Pozic)+','+
                              IntToStr(dmSQL1.SQL.FieldByName('VRSTA_STORITVE').AsInteger)+','+
                              IntToStr(dmSQL1.SQL.FieldByName('STORITEV_ID').AsInteger)+','+
                              ZnesekStr+','+'0'+','+
                              '1'+','+
                              IntToStr(VodilnaValuta_prm)+','+
                              IntToStr(tblRacuniOBRAT_ID.AsInteger)+','+
                              IntToStr(SM_id)+','+
                              '99'+','+
                              IntToStr(Tarifa)+','+
                              proc_str+','+
                              IntToStr(dmSQL1.SQL.FieldByName('CENIK_AI').AsInteger)+','+
                              FormatSQLDate(Date)+','+
                              IntToStr(0)+','+
                              IntToStr(tblRacuniDrzava.AsInteger)+','+
                              IntToStr(tblRacuniTipGosta.AsInteger)+','+
                              IntToStr(tblRacuniTipPrograma.AsInteger)+','+
                              IntToStr(tblRacuniProdajniKanal.AsInteger)+','+
                              IntToStr(0)+','+
                              IntToStr(0)+','+
                              IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+')', 'dbRecepc');


        VpisiStoritevPrijavi(dmSQL1.SQL.FieldByName('VRSTA_STORITVE').AsInteger,
                                     dmSQL1.SQL.FieldByName('STORITEV_ID').AsInteger,
                                     0, 1, Znesek, 0,0, tblRacuniOBRAT_ID.AsInteger);

        dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                         'VPIS STORITVE PAVŠAL - R:'+
                         IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                         IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                         ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                         ' - '  +ImeGosta_1);

      end;
    end;

    function DolociFaktorOK : boolean;
    var
      ZnesekPavsala : Double;
      Y1,M1,D1,
      Y2,M2,D2 : word;
      K_mesecev : integer;
    begin
     { dmSQL.Query('select ZNESEK from POGODBA where POGODBA_ID = '+IntToStr(dmOdjava.StPogodbe),'DBRECEPC');

      ZnesekPavsala := dmSQL.SQL.FieldByName('ZNESEK').AsFloat; }


      DecodeDate(dmOdjava.tblRacuniDATUM_OD.AsDateTime, Y1,M1,D1);
      DecodeDate(dmOdjava.tblRacuniDATUM_DO.AsDateTime, Y2,M2,D2);

      if Y1=Y2 then
        K_mesecev := M2-M1
      else begin
        K_mesecev := (M2+((Y2-Y1)*12)) - M1;
      end;

      if K_mesecev<0 then begin
        K_mesecev := 1;
        Result := false;
      end
      else begin
        Inc(K_mesecev);
        Result := true;
      end;

      Faktor := K_mesecev/12;
    end;

  begin
    Result := true;
    if DolociFaktorOK then begin

      dmSQL1:=TdmSql.Create(self);

      dmSQL1.Query('select CENIK.VRSTA_STORITVE, CENIK.STORITEV_ID, CENIK.NAZIV, '+
                          'CENIK_VR.CENA, CENIK.CENIK_AI '+
                    ' from CENIK,CENIK_VR '+
                   ' where CENIK.CENIK_AI = CENIK_VR.SES_CENIK_AI '+
                     ' and CENIK_VR.VALUTA_ID = '+IntToStr(VodilnaValuta_prm) +
                     ' and CENIK.VRSTA_STORITVE >= 5 '+
                     ' and CENIK.DAT_VELJ_OD <= '+FormatSQLDate(Date) +
                     ' and CENIK.DAT_VELJ_DO > '+FormatSQLDate(Date) +
                     ' and CENIK.OBRAT_ID = '+IntToStr(dmOdjava.TekociObrat) +
                     ' and CENIK.POGODBA_ID = '+IntToStr(dmOdjava.StPogodbe),'DBRECEPC');

      while not dmSQL1.SQL.Eof do begin

        VpisiStoritev;

        dmSQL1.SQL.Next;
      end;

      dmSQL1.Free;
//      dmSQL1:=Nil;

      KontrolirajPopustPogodbe;

      with dmOdjava do begin
        IzracunajSkupajStoritve;
        IzracunajSkupajPlacila;
        PostaviSkupneVrednosti;
      end;
      Result := true;
    end
    else begin
      if Prevedi_prm then
        SplosnaNapaka('Pogrešno datumsko razdoblje!')
      else
        SplosnaNapaka('Napaèno datumsko obdobje!');
      Result := false;
    end;
  end;


  procedure ObdelajOperacijoSestaveRacuna;
  var
    OK : boolean;
  begin
    with dmOdjava do begin
      tblRacuni_stor.DisableControls;
      IzvediPreracun(false);

      VpisiPovezavoPrijava_odjava(tblRacuniRACUN_ID.AsInteger,tblRacuniPRIJAVA_ID.AsInteger, false);

      if Sostanovalci then
        PoveziSostanovalce;

      if Sostanovalci_odj then
        PoveziOdjavljeneSostanovalce;

      if (StSkupine <> 0) AND ObdelajSkupino_OK then   //JeSkupinski(tblRacuniPRIJAVA_ID.AsInteger) then
        ObdelajSkupino;

      if (Recepcija_prm='KRKA_ZDR') OR (Recepcija_prm='HIT') then
        KontrolaEnakihTipovGostov;

      OK := true;
      if PosameznaStoritev then
        OK := frmIzbiraStoritev.IzberiStoritve;

      if OK then
        OK := KontrolaPosamicnihStoriteOK;

      if OK then begin
        KontrolaMirovanja;
        PrikaziClanKluba;
      end;

      if OK then
        Kontrola_PTT;

      if OK then
        CheckRacuniSobe;

      if OK then begin
//        obstaja PZK --> show gumbi
        PreveriKoristi_CRM(true);

        if Bally_prm then
          PoisciBallyGosta(1);

        PostaviStoritveRacuna;

        PopustInAkontacijaRezervacij;

        IzvediPreracun(true);

        AktivirajTeloRacuna;
        IzracunajSkupajStoritve;
        IzracunajSkupajPlacila;
        PostaviSkupneVrednosti;

        if (Hotelski_prosti = 1) AND (TipRacuna = 1) then
          btnZapored.Enabled := false;

        if PosameznaStoritev then begin
          btnZapored.Enabled := false;
          {btnPrijave.Enabled := false;}
        end;

        if (tblRacuni['DATUM_DO']<Date) AND (tblRacuni['DATUM_DO'] < Trunc(DatumZadnjegaObracuna(dmOdjava.TekociObrat))) then
          btnZapored.Enabled := false;



        if AutoCRM_opombe_prm then begin
          tblRacuni_stor.EnableControls;
          SpeedButton5Click(Self);
        end;

        LoadOpombe;
//        if g_ModulOpombe and g_Opombe_Rezervacije then
//        begin
//          Splitter1.Visible := true;
//          pnlOpombeRacun.Width := 350;
//          pnlOpombeRacun.Visible := True;
//          LoadOpombe;
//        end else
//        begin
//          Splitter1.Visible := false;
//          pnlOpombeRacun.Visible := False;
//        end;



        if AutoInfoRacun then begin
          tblRacuni_stor.EnableControls;
          btnInfoClick(Self);
          btnEscapeClick(Self);
        end;
      end
      else
        PrekiniObdelavoRacuna;

      tblRacuni_stor.EnableControls;
    end;
  end;

  procedure ObdelajOperacijoOdjaveGosta;
  var
    DatumOdjave : TDateTime;
    Tekst : string;
  begin
    with dmOdjava do begin
      IzvediPreracun(false);

      Prijava_id_odjavi := tblRacuniPRIJAVA_ID.AsInteger;
      DatumOdjave  := tblRacuniDATUM_DO.AsDateTime;

      if KontrolaPosamicnihStoriteOK then begin
        PostaviStoritveRacuna;

        PopustInAkontacijaRezervacij;

        IzvediPreracun(true);

        dmOdjava.IzracunajSkupajStoritve;
        dmOdjava.IzracunajSkupajPlacila;
        PostaviSkupneVrednosti;

        OdpriRacunStoritve;
        {tblRacuni_stor.IndexFieldNames := 'RACUN_ID;RACUN_ZAP;VRSTA_STORITVE;STORITEV_ID;CENA_SIT';
        tblRacuni_stor.SetRange([tblRacuni['RACUN_ID'],tblRacuni['RACUN_ZAP']],
                                [tblRacuni['RACUN_ID'],tblRacuni['RACUN_ZAP']]);
        tblRacuni_stor.Refresh;}

        if tblRacuni['RACUN_ZAP'] = 0 then begin
          if Prevedi_prm then
            Tekst := 'Potvrdi odjavu gosta i dodaj troškove drugom gostu!'
          else
            Tekst := 'Potrdi odjavo gosta in prenos stroškov drugemu gostu!';
          if SporociloPotrdi(Tekst) then begin

            PobrisiTekociRacun(true);
            {if dmBazeROS.dbRecepcija.InTransaction then
              dmBazeROS.dbRecepcija.Commit;}
            tblRacuni.Insert;

            if IzbranGostaIzListeOK(true,false) then begin    { izbira prijavljenega gosta }
              if Prijava_id_odjavi <> tblRacuni['PRIJAVA_ID'] then begin
                DolociRacunNosilca(tblRacuni['PRIJAVA_ID'],true);

                AkontacijaOK := true;

                IzvediPreracun(false);
                tblRacuni['DATUM_DO'] := DatumOdjave;

                if PostaviInVpisiRacunOK then begin
                  if (not PrijavaJeNosilec(Prijava_id_odjavi)) AND
                     (not PrijavaJePovezana(Prijava_id_odjavi)) then
                    VpisiPovezavo(tblRacuniRACUN_ID.AsInteger,Prijava_id_odjavi);

                  ObdelajOperacijoSestaveRacuna;
                end
                else begin
                  if Prevedi_prm then
                    Tekst := 'Greška kot zapisivanja raèuna!'
                  else
                    Tekst := 'Napaka pri zapisovanju raèuna!';
                  SplosnaNapaka(Tekst);
                  AktivirajMenu;
                end;
              end
              else begin
                if Prevedi_prm then
                  Tekst := 'Biranje veè biranog gosta. Operacija nije dozvoljena!'
                else
                  Tekst := 'Izbira istega gosta. Operacija ni izvedljiva!';
                SplosnaNapaka(Tekst);
                tblRacuni.Cancel;
                AktivirajMenu;
              end;
            end
            else
              AktivirajMenu;

          end
          else
            PrekiniObdelavoRacuna;
        end
        else begin
          if Prevedi_prm then
            Tekst := 'Gost veè ima svoj raèun. Prenos troškova drugome gostu nije moguè!'
          else
            Tekst := 'Gost že ima svoj raèun. Prenos stroškov drugemu gostu ni mogoè!';
          SplosnaNapaka(Tekst);
          AktivirajTeloRacuna;
          OdjaviGosta := false;
        end;
      end
      else
        PrekiniObdelavoRacuna;
    end;
  end;

var
  Tekst : string;
begin  { ObdelajVsebinoRacuna }
  if pnlGlava.Enabled OR Auto then begin
    if dmOdjava.Hotelski_prosti=2 then begin

      if dmOdjava.Pavsal then begin
        if PrenesiStoritveIzPogodbeOK then begin

          AktivirajTeloRacuna;

          frmNosilec.PodajNazivNosilca;
        end
        else
          ActiveControl := DBEditDATUM_DO;

      end
      else begin
        AktivirajTeloRacuna;

        frmNosilec.DolociNazivNosilca;
      end;
    end

    else begin
      if KontrolaDatumaOK then begin

        AkontacijaOK := true;
        RazlicniPlacniki := false;

        IzvediPreracun(false);
        if PostaviInVpisiRacunOK then begin

          if dmOdjava.OdjaviGosta then
            ObdelajOperacijoOdjaveGosta
          else
            ObdelajOperacijoSestaveRacuna;

        end
        else begin
          if Prevedi_prm then
            Tekst := 'Greška kot obrade raèuna!'
          else
            Tekst := 'Napaka pri zapisovanju raèuna!';

          SplosnaNapaka(Tekst);
          AktivirajMenu;
        end;
      end
      else
        with frmOdjava do
          ActiveControl := DBEditDATUM_DO;
    end;
  end;

end;

{-------------- pregled racunov ------------------------}

procedure TfrmOdjava.PreveriDevizniRacun;

  function IzracunaniTecajOK : boolean;
  begin
    Result := false;

    try
      if EuroAktiven_prm then   { euro - teèajnica }
        dmSQL.Query('select decode(CENA_VLT,0,1,CENA_VLT/CENA_SIT) as Tecaj '+
                     ' from RACUN_STORITVE '+
                    ' where RACUN_ID = '+IntToStr(dmOdjava.tblRacuniRACUN_ID.AsInteger) +
                      ' and RACUN_ZAP = '+IntToStr(dmOdjava.tblRacuniRACUN_ZAP.AsInteger) +
                      ' and VALUTA_ID = '+IntToStr(dmOdjava.Valuta_id) +
                    ' order by VRSTA_STORITVE ', 'dbRecepc')
      else
        dmSQL.Query('select decode(CENA_VLT,0,1,CENA_SIT/CENA_VLT) as Tecaj '+
                     ' from RACUN_STORITVE '+
                    ' where RACUN_ID = '+IntToStr(dmOdjava.tblRacuniRACUN_ID.AsInteger) +
                      ' and RACUN_ZAP = '+IntToStr(dmOdjava.tblRacuniRACUN_ZAP.AsInteger) +
                      ' and VALUTA_ID = '+IntToStr(dmOdjava.Valuta_id) +
                    ' order by VRSTA_STORITVE ', 'dbRecepc');

      if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('TECAJ').AsFloat<>0)
                            AND (dmSQL.SQL.FieldByName('TECAJ').AsFloat<>1) then begin
        dmOdjava.Tecaj := dmSQL.SQL.FieldByName('TECAJ').AsFloat;
        Result := true;
      end;
    except
    end;
  end;

  function ImaDevizneCene : boolean;
  begin
    Result := false;

    try
      dmSQL.Query('select distinct VALUTA_ID '+
                   ' from RACUN_STORITVE '+
                  ' where RACUN_ID = '+IntToStr(dmOdjava.tblRacuniRACUN_ID.AsInteger) +
                    ' and RACUN_ZAP = '+IntToStr(dmOdjava.tblRacuniRACUN_ZAP.AsInteger) +
                    ' and VALUTA_ID <> '+IntToStr(VodilnaValuta_prm) +
                  ' order by VALUTA_ID ', 'dbRecepc');

      if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('VALUTA_ID').AsInteger<>0) AND
                                (dmSQL.SQL.FieldByName('VALUTA_ID').AsInteger<>VodilnaValuta_prm) then begin
        Result := true;
      end;
    except
    end;
  end;

  function JeDevizniRacun : boolean;
  begin
    Result := false;

    with dmOdjava do begin
      if ((tblRacuniHotel_prost.AsInteger=0) AND (tblRacuniValutaObracuna.AsInteger<>0) AND
                                                 (tblRacuniValutaObracuna.AsInteger<>VodilnaValuta_prm)) then begin
        Result := true;
        Valuta_id := tblRacuniValutaObracuna.AsInteger;
      end
      else if ((tblRacuniHotel_prost.AsInteger<>0) AND ImaDevizneCene) then begin
        Result := true;
        Valuta_id := dmSQL.SQL.FieldByName('VALUTA_ID').AsInteger;
      end
    end;
  end;

begin
  with dmOdjava do begin
//    if PrenosEuro_prm AND (VodilnaValuta_prm=SifraEuro) AND
//       (not Je_v_EvroObdobju(tblRacuniOBRAT_ID.AsInteger,tblRacuniDATUM_RACUNA.Value)) then begin
//    {if PrenosEuro_prm AND (VodilnaValuta_prm=SifraEuro) AND (tblRacuniDATUM_RACUNA.AsDateTime < EuroDatum_prm) then begin}
//      VodilnaValuta_prm := SifraTolar;
//      TekocaValuta      := VodilnaValuta_prm;
//      SIT_str           := 'SIT';
//      EuroAktiven_prm   := false;
//    end;


    if JeDevizniRacun then begin
      DeviznaCena := true;
      PrikazDeviznaCena := true;
      frmOdjava.DeviznaVrednost.Visible := true;
      Valuta_id_osn := Valuta_id;

      if not IzracunaniTecajOK then
        Tecaj := dmTecaji.VrniTec(Int(tblRacuniDATUM_RACUNA.AsDateTime),1, Valuta_id);

      OznakaValute := dmTecaji.VrniOznakoValute(Valuta_id);

      if EuroAktiven_prm then   { euro - teèajnica }
        DeviznaVrednost.Text := '  ' +
          FormatFloat('##,###,##0.00', tblRacuni['ZNESEK_RACUNA'] * Tecaj) + ' ' +OznakaValute
      else
        DeviznaVrednost.Text := '  ' +
          FormatFloat('##,###,##0.00', tblRacuni['ZNESEK_RACUNA'] / Tecaj) + ' ' +OznakaValute;
    end
    else if SifraHIT_Tocke_prm<>0 then begin

      frmOdjava.DeviznaVrednost.Visible := true;
      Valuta_id := SifraHIT_Tocke_prm;
      Tecaj := dmTecaji.VrniTec(Date,2, Valuta_id);
      OznakaValute := dmTecaji.VrniOznakoValute(Valuta_id);
      PostaviSkupneVrednosti;

    end
    else if SAVA_Tocka_prm then begin
      PostaviSkupneVrednosti;
    end;
  end;
end;

function TfrmOdjava.OdpriVsebino_Napitnina(Racun,Zapored  : LongInt) : boolean;
begin
  with dmOdjava do begin
    OdpriRacun(Racun,0,Zapored);
    if tblRacuni.Locate('RACUN_ID;RACUN_ZAP',
                        VarArrayOf([Racun,Zapored]),[]) then begin


      Result := frmNapitnina.ObdelajNapitnino;

    end;
  end;
end;

procedure TfrmOdjava.OdpriVsebinoRacuna(Racun,Zapored  : LongInt);
begin
  with dmOdjava do begin
    DatumUraObracuna := DatumZadnjegaObracuna(dmOdjava.TekociObrat);
    OdpriRacun(Racun,0,Zapored);
    if tblRacuni.Locate('RACUN_ID;RACUN_ZAP',
                        VarArrayOf([Racun,Zapored]),[]) then begin

      if tblRacuniSTATUS.AsInteger = 4 then
        PreveriKoristi_CRM(true);

      {tblRacuni.Refresh;}
      IzracunajSkupajStoritve;
      IzracunajSkupajPlacila;
      tblRacuni.Locate('RACUN_ID;RACUN_ZAP',VarArrayOf([Racun,Zapored]),[]);
      ReadOnly := true;
      Hotelski_prosti := tblRacuniHOTEL_PROST.AsInteger;
      ImeGosta_1 := tblRacuniImeGosta.Value;

      PreveriDevizniRacun;

      {StSkupine := tblRacuniPARTNER_ID.AsInteger;}
      ObnoviPodatkeNosilcaPlacila;
      {if NosilecKreditor_prm AND (StSkupine<>0) then
        PostaviPodatkeNosilcaPlacila;}

      StRacuna_1 := tblRacuni['RACUN_ID'];
      StRacuna_2 := 0;
      StRacuna_zap := tblRacuni['RACUN_ZAP'];
      Bookmark_1 := tblRacuni.Bookmark;
      Bookmark_2 := tblRacuni.Bookmark;

      AktivirajTeloRacuna;
      OsveziZaporednostRacuna(Self);

      if tblRacuniSTATUS.AsInteger = 4 then begin  {iz mirovanja}
        ReadOnly := false;
        dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                         'PONOVNA OBDEL. RAÈ-MIR  - R:'+
                         IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                         IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                         ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                         ' - '  +ImeGosta_1);

        tblRacuni.Edit;
      end
      else begin
        ReadOnly := true;
        dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                         'PONOVNA OBDELAVA RAÈUNA - R:'+
                         IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                         IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                         ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                         ' - '  +ImeGosta_1);
      end;
      if tblRacuniGOST_ID.AsFloat<>0 then
        dmKronologija.gdpr_gost(TekocaOseba, tblRacuniGOST_ID.AsFloat, 1, 'HIS', c_gdrp_racun_obdelava+' '+
                                IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+IntToStr(tblRacuniRACUN_ZAP.AsInteger))
      else
        dmKronologija.gdpr_racun(TekocaOseba, tblRacuniRACUN_ID.AsInteger, 1, 'HIS', c_gdrp_racun_obdelava);

      VpogledRacuna := ReadOnly;

    end;
  end;
end;

procedure TfrmOdjava.ObdelavaRacunaPoStevilki;
var
  Racun,Zapored : LongInt;
  DatumUra : TDateTime;
begin
//************
  if Dokument_id_prm then begin
    with dmOdjava do begin
      DatumUra := Date+EncodeTime(5,0,0,0);
      try
        DatumUra := DatumZadnjegaObracuna(dmOdjava.TekociObrat);
      except
      end;


      if frmListaRacunov.ListaRacunovPrikaz(dmOdjava.TekociObrat,2,1,true,DatumUra, Racun,Zapored,Hotelski_prosti) then begin
      end;
    end;
  end
//************

  else begin
    with dmOdjava do begin
      if IzberiRacun(2, Racun,Zapored,Hotelski_prosti) then begin
        DatumUraObracuna := DatumZadnjegaObracuna(dmOdjava.TekociObrat);
        OdpriRacun(Racun,0,Zapored);
        if tblRacuni.Locate('RACUN_ID;RACUN_ZAP',
                            VarArrayOf([Racun,Zapored]),[]) then begin

          {tblRacuni.Refresh;}
          IzracunajSkupajStoritve;
          IzracunajSkupajPlacila;
          tblRacuni.Locate('RACUN_ID;RACUN_ZAP',VarArrayOf([Racun,Zapored]),[]);
          ReadOnly := true;
          ImeGosta_1 := tblRacuniImeGosta.Value;
          PreveriDevizniRacun;

          {StSkupine := tblRacuniPARTNER_ID.AsInteger;}
          ObnoviPodatkeNosilcaPlacila;
          {if NosilecKreditor_prm AND (StSkupine<>0) then
            PostaviPodatkeNosilcaPlacila;}

          StRacuna_1 := tblRacuni['RACUN_ID'];
          StRacuna_2 := 0;
          StRacuna_zap := tblRacuni['RACUN_ZAP'];
          Bookmark_1 := tblRacuni.Bookmark;
          Bookmark_2 := tblRacuni.Bookmark;

          AktivirajTeloRacuna;
          OsveziZaporednostRacuna(Self);

          if tblRacuniSTATUS.AsInteger = 4 then begin  {iz mirovanja}
            ReadOnly := false;
            dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                             'PONOVNA OBDEL. RAÈ-MIR  - R:'+
                             IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                             IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                             ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                             ' - '  +ImeGosta_1);

            tblRacuni.Edit;
          end
          else begin
            ReadOnly := true;
            dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                             'PONOVNA OBDELAVA RAÈUNA - R:'+
                             IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                             IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                             ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                             ' - '  +ImeGosta_1);
          end;
          if tblRacuniGOST_ID.AsFloat<>0 then
            dmKronologija.gdpr_gost(TekocaOseba, tblRacuniGOST_ID.AsFloat, 1, 'HIS', c_gdrp_racun_obdelava+' '+
                                    IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+IntToStr(tblRacuniRACUN_ZAP.AsInteger))
          else
            dmKronologija.gdpr_racun(TekocaOseba, tblRacuniRACUN_ID.AsInteger, 1, 'HIS', c_gdrp_racun_obdelava);


          VpogledRacuna := ReadOnly;

        end;
      end;
    end;
  end;
end;

procedure TfrmOdjava.ObdelavaRacunaDanasnjiracuni;
var
  Racun,Zapored : LongInt;
  DatumUra : TDateTime;
begin
//************
  if Dokument_id_prm then begin
    with dmOdjava do begin
      DatumUra := Date+EncodeTime(5,0,0,0);
      try
        DatumUra := DatumZadnjegaObracuna(dmOdjava.TekociObrat);
      except
      end;


      if frmListaRacunov.ListaRacunovPrikaz(dmOdjava.TekociObrat,1,1,true,DatumUra, Racun,Zapored,Hotelski_prosti) then begin
      end;
    end;
  end
//************

  else begin
    with dmOdjava do
      if IzberiRacun(1, Racun,Zapored,Hotelski_prosti) then begin
        OdpriRacun(Racun,0,Zapored);
        if tblRacuni.Locate('RACUN_ID;RACUN_ZAP',
                            VarArrayOf([Racun,Zapored]),[]) then begin

          {tblRacuni.Refresh;}
          IzracunajSkupajStoritve;
          IzracunajSkupajPlacila;
          tblRacuni.Locate('RACUN_ID;RACUN_ZAP',VarArrayOf([Racun,Zapored]),[]);
          ReadOnly := true;
          ImeGosta_1 := tblRacuniImeGosta.Value;
          PreveriDevizniRacun;

          {StSkupine := tblRacuniPARTNER_ID.AsInteger;}
          ObnoviPodatkeNosilcaPlacila;
          {if NosilecKreditor_prm AND (StSkupine<>0) then
            PostaviPodatkeNosilcaPlacila;}

          StRacuna_1 := tblRacuni['RACUN_ID'];
          StRacuna_2 := 0;
          StRacuna_zap := tblRacuni['RACUN_ZAP'];
          Bookmark_1 := tblRacuni.Bookmark;
          Bookmark_2 := tblRacuni.Bookmark;

          AktivirajTeloRacuna;
          OsveziZaporednostRacuna(Self);

          if tblRacuniSTATUS.AsInteger = 4 then begin  {iz mirovanja}
            ReadOnly := false;
            dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                             'PONOVNA OBDEL. RAÈ-MIR  - R:'+
                             IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                             IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                             ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                             ' - '  +ImeGosta_1);

            tblRacuni.Edit;
          end
          else begin
            ReadOnly := true;
            dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                             'PONOVNA OBDELAVA RAÈUNA - R:'+
                             IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                             IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                             ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                             ' - '  +ImeGosta_1);
          end;
          if tblRacuniGOST_ID.AsFloat<>0 then
            dmKronologija.gdpr_gost(TekocaOseba, tblRacuniGOST_ID.AsFloat, 1, 'HIS', c_gdrp_racun_obdelava+' '+
                                    IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+IntToStr(tblRacuniRACUN_ZAP.AsInteger))
          else
            dmKronologija.gdpr_racun(TekocaOseba, tblRacuniRACUN_ID.AsInteger, 1, 'HIS', c_gdrp_racun_obdelava);


          VpogledRacuna := ReadOnly;

        end;
      end;
  end;
end;

procedure TfrmOdjava.ObdelavaRacunivmirovanjuPostevilki;
var
  Racun,Zapored : LongInt;
  DatumUra : TDateTime;
begin
//************
  if Dokument_id_prm then begin
    with dmOdjava do begin
      DatumUra := Date+EncodeTime(5,0,0,0);
      try
        DatumUra := DatumZadnjegaObracuna(dmOdjava.TekociObrat);
      except
      end;


      if frmListaRacunov.ListaRacunovPrikaz(dmOdjava.TekociObrat,4,1,true,DatumUra, Racun,Zapored,Hotelski_prosti) then begin
      end;
    end;
  end
//************
  else begin
    with dmOdjava do
      if IzberiRacun(4, Racun,Zapored,Hotelski_prosti) then begin
        //tblRacuni.Refresh;
        DatumUraObracuna := DatumZadnjegaObracuna(dmOdjava.TekociObrat);
        OdpriRacun(Racun,0,Zapored);
        if tblRacuni.Locate('RACUN_ID;RACUN_ZAP',
                            VarArrayOf([Racun,Zapored]),[]) then begin

          IzracunajSkupajStoritve;
          IzracunajSkupajPlacila;
          tblRacuni.Locate('RACUN_ID;RACUN_ZAP',VarArrayOf([Racun,Zapored]),[]);
          ReadOnly := true;
          ImeGosta_1 := tblRacuniImeGosta.Value;
          PreveriDevizniRacun;

          {StSkupine := tblRacuniPARTNER_ID.AsInteger;}
          ObnoviPodatkeNosilcaPlacila;
          {if NosilecKreditor_prm AND (StSkupine<>0) then
            PostaviPodatkeNosilcaPlacila;}

          StRacuna_1 := tblRacuni['RACUN_ID'];
          StRacuna_2 := 0;
          StRacuna_zap := tblRacuni['RACUN_ZAP'];
          Bookmark_1 := tblRacuni.Bookmark;
          Bookmark_2 := tblRacuni.Bookmark;

          AktivirajTeloRacuna;
          OsveziZaporednostRacuna(Self);

          if tblRacuniSTATUS.AsInteger = 4 then begin  {iz mirovanja}
            ReadOnly := false;
            dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                             'PONOVNA OBDEL. RAÈ-MIR  - R:'+
                             IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                             IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                             ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                             ' - '  +ImeGosta_1);

            tblRacuni.Edit;
          end
          else begin
            ReadOnly := true;
            dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                             'PONOVNA OBDELAVA RAÈUNA - R:'+
                             IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                             IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                             ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                             ' - '  +ImeGosta_1);
          end;
          if tblRacuniGOST_ID.AsFloat<>0 then
            dmKronologija.gdpr_gost(TekocaOseba, tblRacuniGOST_ID.AsFloat, 1, 'HIS', c_gdrp_racun_obdelava+' '+
                                    IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+IntToStr(tblRacuniRACUN_ZAP.AsInteger))
          else
            dmKronologija.gdpr_racun(TekocaOseba, tblRacuniRACUN_ID.AsInteger, 1, 'HIS', c_gdrp_racun_obdelava);


          VpogledRacuna := ReadOnly;

        end;
      end;
  end;
end;

procedure TfrmOdjava.ObdelavaRacunuPoimenugosta;
var
  Racun,Zapored : LongInt;
  DatumUra : TDateTime;
begin
//************
  if Dokument_id_prm then begin
    with dmOdjava do begin
      DatumUra := Date+EncodeTime(5,0,0,0);
      try
        DatumUra := DatumZadnjegaObracuna(dmOdjava.TekociObrat);
      except
      end;


      if frmListaRacunov.ListaRacunovPrikaz(dmOdjava.TekociObrat,2,2,true,DatumUra, Racun,Zapored,Hotelski_prosti) then begin
      end;
    end;
  end
//************

  else begin
    with dmOdjava do
      if frmRacuni.IzberiRacunPoImenu(1, Racun,Zapored) then begin
        OdpriRacun(Racun,0,Zapored);
        if tblRacuni.Locate('RACUN_ID;RACUN_ZAP',
                            VarArrayOf([Racun,Zapored]),[]) then begin

          if tblRacuniSTATUS.AsInteger = 4 then
            PreveriKoristi_CRM(true);

          {tblRacuni.Refresh;}
          IzracunajSkupajStoritve;
          IzracunajSkupajPlacila;
          tblRacuni.Locate('RACUN_ID;RACUN_ZAP',VarArrayOf([Racun,Zapored]),[]);
          ReadOnly := true;
          ImeGosta_1 := tblRacuniImeGosta.Value;
          PreveriDevizniRacun;

          {StSkupine := tblRacuniPARTNER_ID.AsInteger;}
          ObnoviPodatkeNosilcaPlacila;
          {if NosilecKreditor_prm AND (StSkupine<>0) then
            PostaviPodatkeNosilcaPlacila;}

          StRacuna_1 := tblRacuni['RACUN_ID'];
          StRacuna_2 := 0;
          StRacuna_zap := tblRacuni['RACUN_ZAP'];
          Bookmark_1 := tblRacuni.Bookmark;
          Bookmark_2 := tblRacuni.Bookmark;

          AktivirajTeloRacuna;
          OsveziZaporednostRacuna(Self);

          if tblRacuniSTATUS.AsInteger = 4 then begin  {iz mirovanja}
            ReadOnly := false;
            dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                             'PONOVNA OBDEL. RAÈ-MIR  - R:'+
                             IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                             IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                             ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                             ' - '  +ImeGosta_1);

            tblRacuni.Edit;
          end
          else begin
            ReadOnly := true;
            dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                             'PONOVNA OBDELAVA RAÈUNA - R:'+
                             IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                             IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                             ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                             ' - '  +ImeGosta_1);
          end;
          if tblRacuniGOST_ID.AsFloat<>0 then
            dmKronologija.gdpr_gost(TekocaOseba, tblRacuniGOST_ID.AsFloat, 1, 'HIS', c_gdrp_racun_obdelava+' '+
                                    IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+IntToStr(tblRacuniRACUN_ZAP.AsInteger))
           else
             dmKronologija.gdpr_racun(TekocaOseba, tblRacuniRACUN_ID.AsInteger, 1, 'HIS', c_gdrp_racun_obdelava);


          VpogledRacuna := ReadOnly;

        end;
      end;
  end;
end;

procedure TfrmOdjava.ObdelavaRacunivmirovanjuPoImenu;
var
  Racun,Zapored : LongInt;
begin
  with dmOdjava do
    if frmRacuni.IzberiRacunPoImenu(4, Racun,Zapored) then begin
//      tblRacuni.Refresh;
      DatumUraObracuna := DatumZadnjegaObracuna(dmOdjava.TekociObrat);
      OdpriRacun(Racun,0,Zapored);
      if tblRacuni.Locate('RACUN_ID;RACUN_ZAP',
                          VarArrayOf([Racun,Zapored]),[]) then begin

        if tblRacuniSTATUS.AsInteger = 4 then
          PreveriKoristi_CRM(true);

        IzracunajSkupajStoritve;
        IzracunajSkupajPlacila;
        tblRacuni.Locate('RACUN_ID;RACUN_ZAP',VarArrayOf([Racun,Zapored]),[]);
        ReadOnly := true;
        ImeGosta_1 := tblRacuniImeGosta.Value;
        PreveriDevizniRacun;

        {StSkupine := tblRacuniPARTNER_ID.AsInteger;}
        ObnoviPodatkeNosilcaPlacila;
        {if NosilecKreditor_prm AND (StSkupine<>0) then
          PostaviPodatkeNosilcaPlacila;}

        StRacuna_1 := tblRacuni['RACUN_ID'];
        StRacuna_2 := 0;
        StRacuna_zap := tblRacuni['RACUN_ZAP'];
        Bookmark_1 := tblRacuni.Bookmark;
        Bookmark_2 := tblRacuni.Bookmark;

        AktivirajTeloRacuna;
        OsveziZaporednostRacuna(Self);

        if tblRacuniSTATUS.AsInteger = 4 then begin  {iz mirovanja}
          ReadOnly := false;
          dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                           'PONOVNA OBDEL. RAÈ-MIR  - R:'+
                           IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                           IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                           ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                           ' - '  +ImeGosta_1);

          tblRacuni.Edit;
        end
        else begin
          ReadOnly := true;
          dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                           'PONOVNA OBDELAVA RAÈUNA - R:'+
                           IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                           IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                           ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                           ' - '  +ImeGosta_1);
        end;
        if tblRacuniGOST_ID.AsFloat<>0 then
          dmKronologija.gdpr_gost(TekocaOseba, tblRacuniGOST_ID.AsFloat, 1, 'HIS', c_gdrp_racun_obdelava+' '+
                                  IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+IntToStr(tblRacuniRACUN_ZAP.AsInteger))
        else
          dmKronologija.gdpr_racun(TekocaOseba, tblRacuniRACUN_ID.AsInteger, 1, 'HIS', c_gdrp_racun_obdelava);


        VpogledRacuna := ReadOnly;

      end;
    end;
end;

procedure TfrmOdjava.StornoRacunaClick(Sender: TObject);
begin
end;

{-------------- storniranje racuna ------------------------}
procedure TfrmOdjava.StorniranjeRacuna;
var
  Racun,Zapored,NoviZapored : LongInt;
  RacunStatus_1,RacunStatus_2 : LongInt;

  {--------------- storno odjave gostov ------------------}
  procedure StornoOdjavePrijave(Prijava : LongInt; Prijavi : boolean);
  var
    Datum_prij_do : TDateTime;

    procedure ZasediSobo(Vrsta,Soba : LongInt);
    begin
      with dmOdjava do begin
        PostaviStatusSobe(dmOdjava.TekociObrat,Vrsta,Soba, 1, false);
        dmCheckPTT.SprostiTelefon(Soba,dmOdjava.TekociObrat,Prijava);

        if Facility  AND (Vrsta=0) then
          dmCheckPTT.ZapisiFacility(1, Prijava,0, Soba,Soba);

      end;
    end;

    procedure PostaviInverte;
    begin
      with dmOdjava do
        if Datum_prij_do > Date then  { bila je predcasna odjava --> podaljsanje }
          Invert_Zasedi_ST(dmOdjava.TekociObrat,
                           tblPrijave_gib['VRSTA_PROSTORA'],
                           tblPrijave_gib['TIP_PROSTOR_ID'],
                           tblPrijave_gib['PROSTOR_ID'],
                           Date, Datum_prij_do,       { ----- podaljsamo od danes naprej  }
                           1, 1, $FF);

//        if Datum_prij_do > Int(tblPrijave_gib['DAT_KON']) then  { skrajsanje }
//          Invert_Zasedi_ST(dmOdjava.TekociObrat,
//                           tblPrijave_gib['VRSTA_PROSTORA'],
//                           tblPrijave_gib['TIP_PROSTOR_ID'],
//                           tblPrijave_gib['PROSTOR_ID'],
//                           tblPrijave_gib['DAT_KON'], Datum_prij_do,
//                           0, 1, $FF)
//        else if Datum_prij_do < Int(tblPrijave_gib['DAT_KON']) then  { podaljsanje }
//          Invert_Zasedi_ST(dmOdjava.TekociObrat,
//                           tblPrijave_gib['VRSTA_PROSTORA'],
//                           tblPrijave_gib['TIP_PROSTOR_ID'],
//                           tblPrijave_gib['PROSTOR_ID'],
//                           Datum_prij_do, tblPrijave_gib['DAT_KON'],
//                           1, 1, $FF);
    end;

    procedure KontrolirajDeviznoCeno;
    begin
      with dmOdjava do
        if (tblPrijave_gibCENA_VLT.AsFloat <> 0) AND
           (tblPrijave_gibVALUTA_ID.AsInteger <> 0) then
          tblPrijave_gib['CENA_SIT'] := 0;
    end;

    procedure StornoOdjaveHotelskeStoritve;
    var
      SpremeniPrijavljen : boolean;
    begin
      with dmOdjava do begin
        tblPrijave_gib.Edit;
        SpremeniPrijavljen := tblPrijave_gib['PRIJAVLJEN'] = 'N';    // sprememba iz N --> D

        if (tblPrijave_gib['PRIJAVLJEN'] = 'N') {AND (tblPrijave_gib['NAC_OBR_STORITEV'] = Hotelski_prosti)} AND Prijavi AND (tblPrijave['PRIJAVLJEN'] = 'D') then
          tblPrijave_gib['PRIJAVLJEN'] := 'D';    { stor. je prijavljena }

        if (tblPrijave_gib['NAC_OBR_STORITEV'] = Hotelski_prosti) AND
           ( (tblPrijave_gib['RACUN_ID_PLACILO'] = StRacuna_1) OR
             ((StRacuna_2<>0) AND (tblPrijave_gib['RACUN_ID_PLACILO'] = StRacuna_2)) )  AND
           (tblPrijave_gib['RACUN_ZAP_PLACILO'] = Zapored) then begin     // POZOR kontrola še tblPrijave_gib['RACUN_ID_PLACILO'] = ?   !!!!
          tblPrijave_gib['RACUN_ID_PLACILO'] := Null;
          tblPrijave_gib['RACUN_ZAP_PLACILO'] := Null;
          tblPrijave_gib['DAT_PLACILO'] := Null;
          KontrolirajDeviznoCeno;
        end;

        if tblPrijave_gib['PRIJAVLJEN'] = 'D' then begin

          if tblPrijave_gib['STATUS'] = 'A' then begin  { aktivna }

            //tblPrijave_gib['DAT_KON'] := tblPrijave['DAT_ODH'];
            tblPrijave_gib.Post;

            if (tblPrijave_gib['VRSTA_STORITVE'] = Bivanje) AND (Hotelski_prosti = 0) AND SpremeniPrijavljen then begin
              if tblPrijave_gibVRSTA_PROSTORA.AsInteger=0 then
                PostaviInverte;
              ZasediSobo(tblPrijave_gibVRSTA_PROSTORA.AsInteger,tblPrijave_gibPROSTOR_ID.AsInteger);
            end;
          end
          else
            tblPrijave_gib.Post;

        end
        else
          tblPrijave_gib.Post;

      end;
    end;

    procedure StornoOdjaveDodatneStoritve;
    begin
      with dmOdjava do begin
//        if tblPrijave_gib['NAC_OBR_STORITEV'] = Hotelski_prosti then begin

          tblPrijave_gib.Edit;

          if ((tblPrijave_gib['PRIJAVLJEN'] = 'N') OR
              (tblPrijave_gib['PRIJAVLJEN'] = 'S')) AND Prijavi AND (tblPrijave['PRIJAVLJEN'] = 'D') then
            tblPrijave_gib['PRIJAVLJEN'] := 'D';    { stor. je prijavljena }


          if //(tblPrijave_gib['PRIJAVLJEN'] = 'D') AND
             ( (tblPrijave_gib['RACUN_ID_PLACILO'] = StRacuna_1) OR
               ((StRacuna_2<>0) AND (tblPrijave_gib['RACUN_ID_PLACILO'] = StRacuna_2)) )  AND
             (tblPrijave_gib['RACUN_ZAP_PLACILO'] = Zapored) then begin   // POZOR kontrola še tblPrijave_gib['RACUN_ID_PLACILO'] = ?   !!!!
            tblPrijave_gib['RACUN_ID_PLACILO'] := Null;
            tblPrijave_gib['RACUN_ZAP_PLACILO'] := Null;
            tblPrijave_gib['DAT_PLACILO'] := Null;
            KontrolirajDeviznoCeno;
          end;

          tblPrijave_gib.Post;
      end;
    end;

    procedure StornoOdjaveStoritevPrijave;
    begin
      with dmOdjava do begin
        tblPrijave_gib.Close;
        tblPrijave_gib.paramByName('Prij').AsInteger:=Prijava;
        tblPrijave_gib.Open;

        while not tblPrijave_gib.EOF do begin

          if (tblPrijave_gib['VRSTA_STORITVE'] = Bivanje) OR
             (tblPrijave_gib['VRSTA_STORITVE'] = Dajatve) then begin
            {if Hotelski_prosti = 0 then}
            //if (tblPrijave_gib['NAC_OBR_STORITEV'] = Hotelski_prosti) then
              StornoOdjaveHotelskeStoritve;
          end
          else begin
            if tblPrijave_gibOBLIKA_STORITVE.AsInteger = 1 then begin
              if (tblPrijave_gib['NAC_OBR_STORITEV'] = Hotelski_prosti) then
                StornoOdjaveHotelskeStoritve;
            end
            else
              StornoOdjaveDodatneStoritve;
          end;

          tblPrijave_gib.Next;
        end;
        tblPrijave_gib.Close;

      end;
    end;

  begin    { StornoOdjavePrijave }
    with dmOdjava do begin
      tblPrijave.Close;
      tblPrijave.paramByName('Obrat').AsInteger:=dmOdjava.TekociObrat;
      tblPrijave.paramByName('Prij').AsInteger:=Prijava;
      tblPrijave.Open;
      if (not tblPrijave.EOF) then begin

        if Hotelski_prosti = 0 then begin     { hotelski racun }
          Datum_prij_do := Int(tblPrijave['DAT_ODH']);
          if (tblPrijave['PRIJAVLJEN'] = 'N') AND Prijavi then begin
                      { gost je odjavljen in zaheva po prijavi }
            tblPrijave.Edit;
            {tblPrijave['DAT_ODH'] := Date + 1;}
            tblPrijave['PRIJAVLJEN'] := 'D';    { gost je prijavljen }

            if Int(tblPrijave['DAT_ODH']) <> Int(tblPrijave['DATUM_ODHODA']) then begin
              tblPrijaveDATUM_SPREMEMBE.Value := Now;
              tblPrijave['DATUM_ODHODA'] := tblprijaveDAT_ODH.value + StrToTime('11:00:00');
            end;

            tblPrijave.Post;
          end;

          if tblPrijave['PRIJAVLJEN'] = 'D' then begin
            StornoOdjaveStoritevPrijave;
            StornoGostaTipKartPrijOK(Prijava, tblPrijaveTIP_GOST_ID.asInteger);
          end;
        end
        else begin
          StornoOdjaveStoritevPrijave;
        end;
      end;
      tblPrijave.Close;

    end;
  end;

  procedure OdznaciOdjavePrijave(Prijava : LongInt; Prijavi : boolean);
  var
    Datum_prij_do : TDateTime;

    procedure KontrolirajDeviznoCeno;
    begin
      with dmOdjava do
        if (tblPrijave_gibCENA_VLT.AsFloat <> 0) AND
           (tblPrijave_gibVALUTA_ID.AsInteger <> 0) then
          tblPrijave_gib['CENA_SIT'] := 0;
    end;

    procedure StornoOdjaveHotelskeStoritve;
    begin
      with dmOdjava do begin
        tblPrijave_gib.Edit;

        if ( (tblPrijave_gib['RACUN_ID_PLACILO'] = StRacuna_1) OR
             ((StRacuna_2<>0) AND (tblPrijave_gib['RACUN_ID_PLACILO'] = StRacuna_2)) )  AND
           (tblPrijave_gib['RACUN_ZAP_PLACILO'] = Zapored) then begin
          tblPrijave_gib['RACUN_ID_PLACILO'] := Null;
          tblPrijave_gib['RACUN_ZAP_PLACILO'] := Null;
          tblPrijave_gib['DAT_PLACILO'] := Null;
          KontrolirajDeviznoCeno;
        end;

        tblPrijave_gib.Post;
      end;
    end;

    procedure StornoOdjaveDodatneStoritve;
    begin
      with dmOdjava do
        if tblPrijave_gib['NAC_OBR_STORITEV'] = Hotelski_prosti then begin

          tblPrijave_gib.Edit;

          if ( (tblPrijave_gib['RACUN_ID_PLACILO'] = StRacuna_1) OR
               ((StRacuna_2<>0) AND (tblPrijave_gib['RACUN_ID_PLACILO'] = StRacuna_2)) )  AND
             (tblPrijave_gib['RACUN_ZAP_PLACILO'] = Zapored) then begin
            tblPrijave_gib['RACUN_ID_PLACILO'] := Null;
            tblPrijave_gib['RACUN_ZAP_PLACILO'] := Null;
            tblPrijave_gib['DAT_PLACILO'] := Null;
            KontrolirajDeviznoCeno;
          end;

          tblPrijave_gib.Post;
        end;
    end;

    procedure StornoOdjaveStoritevPrijave;
    begin
      with dmOdjava do begin
        tblPrijave_gib.Close;
        tblPrijave_gib.paramByName('Prij').AsInteger:=Prijava;
        tblPrijave_gib.Open;

        while not tblPrijave_gib.EOF do begin

          if (tblPrijave_gib['VRSTA_STORITVE'] = Bivanje) OR
             (tblPrijave_gib['VRSTA_STORITVE'] = Dajatve) then begin
            {if Hotelski_prosti = 0 then}
            if (tblPrijave_gib['NAC_OBR_STORITEV'] = Hotelski_prosti) then
              StornoOdjaveHotelskeStoritve;
          end
          else begin
            if tblPrijave_gibOBLIKA_STORITVE.AsInteger = 1 then begin
              if (tblPrijave_gib['NAC_OBR_STORITEV'] = Hotelski_prosti) then
                StornoOdjaveHotelskeStoritve;
            end
            else
              StornoOdjaveDodatneStoritve;
          end;

          tblPrijave_gib.Next;
        end;
        tblPrijave_gib.Close;

      end;
    end;

  begin    { OdznaciOdjavePrijave }
    with dmOdjava do begin
      tblPrijave.Close;
      tblPrijave.paramByName('Obrat').AsInteger:=dmOdjava.TekociObrat;
      tblPrijave.paramByName('Prij').AsInteger:=Prijava;
      tblPrijave.Open;
      if (not tblPrijave.EOF) then begin

        if Hotelski_prosti = 0 then begin     { hotelski racun }
          Datum_prij_do := Int(tblPrijave['DAT_ODH']);

          StornoOdjaveStoritevPrijave;
        end
        else begin
          StornoOdjaveStoritevPrijave;
        end;
      end;
      tblPrijave.Close;

    end;
  end;

  procedure Preveri_KampStopnico;
  var
    TipPr, Soba : Integer;
  begin
    with dmOdjava do begin
      Soba := tblRacuniPROSTOR_ID.AsInteger;

      dmsql.Query('select PREMESTITEV.PRIJAVA_ID, PREMESTITEV.TIP_PROSTOR_ID, PREMESTITEV.PROSTOR_ID '+
                   ' from PREMESTITEV, STORITEV '+
                   'where PREMESTITEV.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE'+
                    ' and PREMESTITEV.STORITEV_ID = STORITEV.STORITEV_ID'+
                    ' and PREMESTITEV.OBRAT_ID = '+IntToStr(dmOdjava.TekociObrat) +
                    ' and PREMESTITEV.VRSTA_STORITVE = 3 '+
                    ' and PREMESTITEV.PRIJAVLJEN = '+#39+'D'+#39+
                    ' and PREMESTITEV.STATUS = '+#39+'A'+#39+
                    ' and PREMESTITEV.PROSTOR_ID = '+IntToStr(Soba) +
                    ' and STORITEV.CENA_NA_SOBO = 1 ', 'DBRECEPC');


      if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('PROSTOR_ID').AsInteger = Soba) then begin
        TipPr:= dmSQL.SQL.FieldByName('TIP_PROSTOR_ID').AsInteger;

        dlgPrijave.Obdelaj_KampStopnico(TipPr,Soba, true, Date);

      end;
    end;
  end;

  procedure StornoOdjaveGostov;
  var
    Prijavi : boolean;
  begin
    with dmOdjava do begin
      if tblRacuni['PRIJAVA_ID'] = 0 then Exit;   { prosti racun - zunanji }

      { storni odjave nosilca }
      Prijavi := true;
      StornoOdjavePrijave(tblRacuni['PRIJAVA_ID'], Prijavi);

      { storno odjave povezane prijave }
     {sqlPovezane_prij.Close;
      sqlPovezane_prij.SQL.Clear;
      sqlPovezane_prij.SQL.Add('select RACUN_ID, PRIJAVA_ID, PRISTOP_ZAP, STATUS ' +
                               'from RACUN_PRIJAVE ' +
                               'where RACUN_ID = ' + IntToStr(tblRacuni['RACUN_ID']));}

      sqlPovezane_prij.Close;
      sqlPovezane_prij.SQL.Clear;
      sqlPovezane_prij.SQL.Add(KonvertSQL.Prevedi_SQL(
                               'select RACUN_PRIJAVE.RACUN_ID, RACUN_PRIJAVE.PRIJAVA_ID,'+
                                      'RACUN_PRIJAVE.PRISTOP_ZAP, RACUN_PRIJAVE.STATUS, PRIJAVA_ODJAVA.STATUS as OBRACUN_ZAP '+
                               'from RACUN_PRIJAVE, PRIJAVA_ODJAVA '+
                               'where RACUN_PRIJAVE.PRIJAVA_ID=PRIJAVA_ODJAVA.PRIJAVA_ID_ODJ(+) '+
                                ' and RACUN_PRIJAVE.RACUN_ID = ' + IntToStr(dmOdjava.StRacuna_1{tblRacuni['RACUN_ID']})));

      sqlPovezane_prij.Open;

      while not sqlPovezane_prij.EOF do begin

        if (sqlPovezane_prij['STATUS'] = 5) AND
           (sqlPovezane_prij.FieldByName('OBRACUN_ZAP').AsInteger = Zapored) then begin

          OdznaciOdjavePrijave(sqlPovezane_prij['PRIJAVA_ID'], Prijavi)

        end
        else begin
          Prijavi := ((Zapored <> 0) AND
                      (sqlPovezane_prij['PRISTOP_ZAP'] = Zapored)) OR
                     ((Zapored = 0) AND
                      (sqlPovezane_prij['STATUS'] <> 2) AND
                      (sqlPovezane_prij['STATUS'] <> 5));   { storno koncnega racuna in ne že prej odjavljenega gosta }

         (* Prijavi := ((sqlPovezane_prij['PRISTOP_ZAP'] = Zapored) AND
                      (sqlPovezane_prij['STATUS'] = 3)) OR  { pristop v tem zaporednem racunu }
                     ((Zapored = 0) AND
                      (sqlPovezane_prij['STATUS'] <> 3) AND
                      (sqlPovezane_prij['STATUS'] <> 2));   { storno koncnega racuna in ne že prej odjavljenega gosta }*)

          StornoOdjavePrijave(sqlPovezane_prij['PRIJAVA_ID'], Prijavi);
        end;

        sqlPovezane_prij.Next;
      end;
      sqlPovezane_prij.Close;

      if (Recepcija_prm='CATEZ') AND (KampStopnica_prm<>0) AND (Hotelski_prosti = 0) then
        Preveri_KampStopnico;

    end;
  end;

  {----------- storno racuna -------------}
  function StorniranjeJeMozno : boolean;

    function StatusRacunaOK : boolean;
    begin
      with dmOdjava do begin
        Result := tblRacuniSTATUS.AsInteger in [1,4];

        if (not Result) AND deljeni AND ( ((RacunStatus_1=0) and (RacunStatus_2=1)) or
                                          ((RacunStatus_1=1) and (RacunStatus_2=0)) ) then
          Result := true;

        if (not Result) AND Fiskal_prm AND (tblRacuni['STATUS'] = 2) then
          Result := true;

        if not Result then begin
          if tblRacuni['STATUS'] = 0 then
            SplosnaNapaka('Raèun je odprt! Storniranje ni možno!')
          else if tblRacuni['STATUS'] = 2 then
            SplosnaNapaka('Raèun je zakljuèen! Storniranje ni možno!')
          else if tblRacuni['STATUS'] = 3 then
            SplosnaNapaka('Raèun je storniran! Storniranje ni možno!')
          else
            SplosnaNapaka('Storniranje ni možno!');
        end;
      end;
    end;

    function PreveriOblikoInVsebinoRacuna(Racun,Zapored : integer) : boolean;
    begin
      Result := false;
      if dmOdjava.tblRacuniHOTEL_PROST.AsInteger=1 then begin
        dmSQL.Query('select COUNT(1) CNT from RACUN_STORITVE '+
                    ' where VRSTA_STORITVE in (3,4) '+
                      ' and RACUN_ID = '+IntToStr(Racun)+
                      ' and RACUN_ZAP = '+IntToStr(Zapored), 'dbRecepc');

        if (dmSQL.Prazno) OR (dmSQL.SQL.FieldByName('CNT').AsInteger = 0) then
          Result := true;

      end;
    end;

    function ZaporednostRacunaOK : boolean;
    var
      Tekst : string;
    begin
      with dmOdjava do begin
        tblRacuni_pom.SQL.Text :=
            'select RACUN_ID, RACUN_ZAP, HOTEL_PROST, STATUS, PRIJAVA_ID, GOST_ID, OBRAT_ID,'+
                   'OSEBA_ID, DATUM_OD, DATUM_DO, DATUM_RACUNA,'+
                   'POPUST_ID_1, PROC_POPUST_1, VR_PROC_POPUST_1, ZNESEK_POPUST_1,'+
                   'POPUST_ID_2, PROC_POPUST_2, VR_PROC_POPUST_2, ZNESEK_POPUST_2,'+
                   'POPUST_ID_3, PROC_POPUST_3, VR_PROC_POPUST_3, ZNESEK_POPUST_3,'+
                   'POPUST_ID_4, PROC_POPUST_4, VR_PROC_POPUST_4, ZNESEK_POPUST_4,'+
                   'VRED_DAJATEV, STARI_DOLG, DOLG_RACUNA, ZNESEK_RACUNA, TIP_PLACILO_ID,'+
                   'PARTNER_ID, SKUPINA_ID, OPOMBA, DOKUMENT_ID, NOSILEC_ID, ROK_PLACILA'+
             ' from RACUNI '+
            ' where RACUN_ID = ' + IntToStr(Racun) +
            ' order by RACUN_ID,RACUN_ZAP';
        tblRacuni_pom.Open;

        //tblRacuni_pom.IndexFieldNames := 'RACUN_ID;RACUN_ZAP';
        //tblRacuni_pom.SetRange([Racun],[Racun]);

        if Zapored <> 0 then begin            { vmesni racun }
          tblRacuni_pom.First;                { poišèemo konènega }

          if tblRacuni_pom.EOF then begin     { ne najdemo niè - èudno }
            Result := false;
            if Prevedi_prm then
              Tekst := 'Storniranje nije moguèe!'
            else
              Tekst := 'Storniranje ni možno!';
            SplosnaNapaka(Tekst);
            Exit;
          end
          else if tblRacuni_pom['RACUN_ZAP'] = 0 then begin
            Result := false;                   { najdemo konènega }
            if Prevedi_prm then
              Tekst := 'Umesni raèunu veè ima konaèni raèun. Storniranje nije moguèe!'
            else
              Tekst := 'Delnemu raèunu sledi konèni. Storniranje ni možno!';
            SplosnaNapaka(Tekst);
            Exit;
          end
          else begin                           { ni konènega }
            tblRacuni_pom.Last;                { poišèimo zadnjega vmesnega }

            while (not tblRacuni_pom.BOF) AND
                  (tblRacuni_pom['STATUS'] = 3) do
              tblRacuni_pom.Prior;

            if tblRacuni_pom.BOF then begin    { ne najdemo niè - èudno }
              Result := false;
              if Prevedi_prm then
                Tekst := 'Storniranje nije moguèe!'
              else
                Tekst := 'Storniranje ni možno!';

              SplosnaNapaka(Tekst);
              Exit;
            end
            else if tblRacuni_pom['RACUN_ZAP'] <> Zapored then begin

              if PreveriOblikoInVsebinoRacuna(Racun,Zapored) then begin

                if Prevedi_prm then
                  Tekst := 'Raèun veè ima sledeèi meðuraèun. Ali res želite stornirati želeni raèun?'
                else
                  Tekst := 'Raèunu sledi naslednji vmesni raèun. Ali res želite stornirati želeni raèun?';

                Result := NapakaPotrdi(PrevedenTekst(Tekst));

              end
              else begin
                Result := false;                 { ni pravi vmesni }
                if Prevedi_prm then
                  Tekst := 'Raèun veè ima sledeèi meðuraèun. Storniranje nije moguèe!'
                else
                  Tekst := 'Raèunu sledi naslednji vmesni raèun. Storniranje ni možno!';

                SplosnaNapaka(Tekst);
                Exit;
              end;
            end
            else
              Result := true;                  { OK }
          end;
        end

        else begin                             { konèi raèun }
          tblRacuni_pom.Last;                  { poišèimo zadnjega vmesnega }
          NoviZapored := tblRacuni_pom['RACUN_ZAP'] + 1;

          while (not tblRacuni_pom.BOF) AND
                (tblRacuni_pom['STATUS'] = 3) do
            tblRacuni_pom.Prior;

          if tblRacuni_pom.BOF then begin    { ne najdemo niè - èudno }
            Result := false;
            NoviZapored := 0;
            if Prevedi_prm then
              Tekst := 'Storniranje nije moguèe!'
            else
              Tekst := 'Storniranje ni možno!';
            SplosnaNapaka(Tekst);
            Exit;
          end
          else begin
            if tblRacuni_pom['RACUN_ZAP'] = Zapored then
              NoviZapored := 0;

            Result := true;
          end;
        end;
      end;
    end;

    function KontrolaWLAN(R1_id,R2_id, Zap : LongInt) : boolean;
    var
      OK : boolean;
      Tekst : string;

      function JeWlanZeUporabljen : boolean;
      begin
        Result := false;

        try
          if QR_Potrdilo = nil then begin
            QR_Potrdilo:=TQR_Potrdilo.create(nil);
            Prevedi_formo(12, QR_Potrdilo);
          end;

          Result := KoriscenWlan(dmSQL.SQL.FieldByName('WLAN_ID').AsInteger, dmSQL.SQL.FieldByName('CAS_NORM').AsInteger);
        finally
          QR_Potrdilo.Free;
          QR_Potrdilo:=Nil;
        end;
      end;

    begin
      Result := true;
      OK := false;
      try
        with dmOdjava do begin
          dmSQL.Query('select RACUN_STORITVE.VRSTA_STORITVE, RACUN_STORITVE.STORITEV_ID, '+
                             'RACUN_STORITVE.WLAN_ID, STORITEV.CAS_NORM, STORITEV.NAZIV '+
                       ' from RACUN_STORITVE, STORITEV '+
                      ' where STORITEV.CAS_NORM > 1 '+
                        ' and RACUN_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE '+
                        ' and RACUN_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID '+
                        ' and coalesce(RACUN_STORITVE.IZPIS_DANE,0) = 0 '+
                        ' and RACUN_STORITVE.WLAN_ID <> 0 '+
                        ' and RACUN_STORITVE.VRSTA_STORITVE = 5 '+
                        ' and RACUN_STORITVE.RACUN_ID in ('+IntToStr(R1_id)+','+IntToStr(R2_id)+')'+
                        ' and RACUN_STORITVE.RACUN_ZAP = '+IntToStr(Zap), 'dbRecepc');

          if (not dmSQL.Prazno) then begin

            repeat
              OK := JeWlanZeUporabljen;
              if not OK then
                dmSQL.SQL.Next;
            until OK or dmSQL.SQL.Eof;

            if OK then begin
              if Prevedi_prm then
                Tekst := 'Kupon "'+dmSQL.SQL.FieldByName('NAZIV').AsString+'" je že korišèen. '+#13+#13+
                         'Potrdi prekinitev operacije!'
              else
                Tekst := 'Kupon "'+dmSQL.SQL.FieldByName('NAZIV').AsString+'" je že korišèen. '+#13+#13+
                         'Potrdi prekinitev operacije!';
              result := not NapakaPotrdi(PrevedenTekst(Tekst));
            end;
          end;
        end;
      except
      end;
    end;

    function KontrolaKoriscenjaBonov(R1_id,R2_id, Zap : LongInt) : boolean;
    var
      OK : boolean;
      Tekst : string;
    begin
      Result := true;
      OK := false;
      try
        with dmOdjava do begin
          dmSQL.Query('select RACUN_STORITVE.RACUN_ID, RACUN_STORITVE.BON_ID '+
                       ' from RACUN_STORITVE, BONI '+
                      ' where BONI.STATUS <> ''S'''+
                        ' and BONI.ZNESEK_KORISCEN <> 0 '+
                        ' and RACUN_STORITVE.BON_ID = BONI.BON_ID '+
                        ' and coalesce(RACUN_STORITVE.IZPIS_DANE,0) = 0 '+
                        ' and RACUN_STORITVE.BON_ID is not null '+
                        ' and RACUN_STORITVE.STORITEV_ID in ('+IntToStr(StorId_BonDZ_prm)+','+IntToStr(StorId_BonDNZ_prm)+','+IntToStr(StorId_BonWEB_prm)+')'+
                        ' and RACUN_STORITVE.VRSTA_STORITVE = 5 '+
                        ' and RACUN_STORITVE.RACUN_ID in ('+IntToStr(R1_id)+','+IntToStr(R2_id)+')'+
                        ' and RACUN_STORITVE.RACUN_ZAP = '+IntToStr(Zap), 'dbRecepc');

          if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('BON_ID').AsInteger <> 0) then begin

            {Tekst := 'Bon je že bil korišèen. Storniranje raèuna povzroèi napako! '+#13+#13+
                     'Potrdi prekinitev operacije storniranje raèuna!';
            result := not NapakaPotrdi(PrevedenTekst(Tekst));}

            Tekst := 'Bon "'+dmSQL.SQL.FieldByName('BON_ID').AsString+'" je že bil korišèen. Storniranje raèuna ni možno! ';
            SplosnaNapaka(PrevedenTekst(Tekst));
            result := false;

          end;

          if result then begin
            dmSQL.Query('select RACUN_STORITVE.RACUN_ID, RACUN_STORITVE.BON_ID '+
                         ' from RACUN_STORITVE, BONI '+
                        ' where BONI.STATUS <> ''S'''+
                     //     ' and BONI.ZNESEK_KORISCEN <> 0 '+
                          ' and RACUN_STORITVE.BON_ID = BONI.BON_ID '+
                          ' and coalesce(RACUN_STORITVE.IZPIS_DANE,0) = 0 '+
                          ' and RACUN_STORITVE.BON_ID is not null '+
                          ' and RACUN_STORITVE.STORITEV_ID in ('+IntToStr(StorId_BonDZ_prm)+','+IntToStr(StorId_BonDNZ_prm)+','+IntToStr(StorId_BonWEB_prm)+')'+
                          ' and RACUN_STORITVE.VRSTA_STORITVE = 5 '+
                          ' and RACUN_STORITVE.RACUN_ID in ('+IntToStr(R1_id)+','+IntToStr(R2_id)+')'+
                          ' and RACUN_STORITVE.RACUN_ZAP = '+IntToStr(Zap), 'dbRecepc');

            if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('BON_ID').AsInteger <> 0) then begin

              result := MessageDlg(PrevedenTekst('S stornacijo tega raèuna bo prišlo tudi do stornacije vrednostnega bona ! '+#13#10+
                                                 'Nadaljujem stornacijo ? '),mtWarning,[mbYes,mbNo],0) = mrYes;




            end;
          end;

          if result then begin

            dmSQL.Query('select RACUNI_PLACILA.STEVILKA, RACUNI_PLACILA.ZNESEK '+
                          ' from RACUNI_PLACILA, PLACILO '+
                         ' where RACUNI_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID '+
                           ' and PLACILO.METODA = 5 '+
                           ' and coalesce(RACUNI_PLACILA.STEVILKA,'' '') <> '' '''+
                           ' and RACUNI_PLACILA.RACUN_ID in ('+IntToStr(R1_id)+','+IntToStr(R2_id)+')'+
                           ' and RACUNI_PLACILA.RACUN_ZAP = '+IntToStr(Zap), 'dbRecepc');


            if (not dmSQL.Prazno) then begin

              result := MessageDlg(PrevedenTekst('S stornacijo tega raèuna bo prišlo tudi do stornacije plaèila vrednostnega bona, '+#13#10+
                                                 'kar pomeni, da se znesek na raèunu vrednostnega bona povrne na prejšnje stanje !'+#13#10+
                                                 'Nadaljujem stornacijo ? '),mtWarning,[mbYes,mbNo],0) = mrYes;
            end;

          end;


        end;
      except
      end;
    end;

    function KontrolaKoriscenjaAvansa(Racun : integer) : boolean;
    begin
      Result := false;

      dmSQL.Query('select COUNT(1) CNT from RACUN_STORITVE '+
                  ' where VRSTA_STORITVE = '+IntToStr(VrstaStor_avans_prm)+
                    ' and STORITEV_ID = '+IntToStr(StorId_Kavans_prm)+
                    ' and STATUS <> 3 '+
                    ' and VEZA_ID = '+IntToStr(Racun), 'dbRecepc');

      if (dmSQL.Prazno) OR (dmSQL.SQL.FieldByName('CNT').AsInteger = 0) then
        Result := true;

      if not Result then
        SplosnaNapaka('Akontacija je že korišèena v recepcijskem raèunu! Storniranje ni možno!');

    end;

    function KontrolaRacun_Avansi(Racun : integer) : boolean;
    begin
      Result := false;

      dmSQL.Query('select COUNT(1) CNT '+
                   ' from RACUN_AVANSIGL av '+
                        ' join RACUNI_PLACILA rp on rp.REZERVACIJA_ID = av.REZERVACIJA_ID '+
                                              ' and rp.RACUN_AVANSI_ID = av.RACUN_AVANSI_ID '+
                                              ' and rp.STATUS<>3 and rp.RACUN_ID<>0 '+
                  ' where av.RACUN_ID = '+IntToStr(Racun), 'dbRecepc');

      if (dmSQL.Prazno) OR (dmSQL.SQL.FieldByName('CNT').AsInteger = 0) then
        Result := true;

      if not Result then
        SplosnaNapaka('Akontacija je že korišèena v recepcijskem raèunu! Storniranje ni možno!');

    end;

  begin
    NoviZapored := 0;

    Result := StatusRacunaOK AND ZaporednostRacunaOK;

// Igor 19.06.>>
    if Result AND
       ((FiskalDLL_prm AND FiskalSI_prm) OR Furs_Fiskal) AND
       ((dmOdjava.tblRacuniFISKALIZACIJA.AsInteger = 1) AND (dmOdjava.tblRacuniF_PODPIS.AsString<>'')) then
      Result := KontrolaFisk(dmOdjava.TekociObrat);
// Igor 19.06.<<

    if Result AND (Obdelaj_EMA_prm OR Obdelaj_ICE_prm OR Obdelaj_SixPay_prm OR EcrPay_prm) then
      Result := KontrolaKarticnegaPlacila(dmOdjava.StRacuna_1,dmOdjava.StRacuna_2,Zapored, true);

    if Result AND (dmOdjava.tblRacuni['HOTEL_PROST'] = 2) AND IzpisWLAN_Potr_prm AND WLAN_DLL_prm then
      Result := KontrolaWLAN(dmOdjava.StRacuna_1,dmOdjava.StRacuna_2,Zapored);

    if Result AND DarilniBonDLL_prm then
      Result := KontrolaKoriscenjaBonov(dmOdjava.StRacuna_1,dmOdjava.StRacuna_2,Zapored);

    if Result AND Bally_prm then
      Result := KontrolaBallyPlacila(dmOdjava.StRacuna_1,dmOdjava.StRacuna_2,Zapored);

    if Result AND AvansJeRacun_prm AND (dmOdjava.tblRacuni['HOTEL_PROST'] = 2) AND (dmOdjava.tblRacuniVRSTA.AsInteger = 1) then
      Result := KontrolaKoriscenjaAvansa(dmOdjava.StRacuna_1);

    if Result AND Racun_Avansi_prm AND (dmOdjava.tblRacuni['HOTEL_PROST'] = 2) then
      Result := KontrolaRacun_Avansi(dmOdjava.StRacuna_1);

  end;

  procedure PobrisiStoritevPrijaveNic_ZunanjiRacun;
  begin
    with dmOdjava do begin
      sqlStorVRacunu.Close;
      sqlStorVRacunu.paramByName('Rac').AsInteger:=tblRacuni['RACUN_ID'];
      sqlStorVRacunu.paramByName('Zap').AsInteger:=Zapored;
      sqlStorVRacunu.paramByName('VrsOd').AsInteger:=Dodatne;
      sqlStorVRacunu.paramByName('VrsDo').AsInteger:=Gastro;
      sqlStorVRacunu.paramByName('Stat').AsInteger:=1;
      sqlStorVRacunu.Open;

      while not sqlStorVRacunu.Eof do begin

        BrisiStoritevPrijaveNic(tblRacuni['RACUN_ID'], Zapored,
                                sqlStorVRacunuVRSTA_STORITVE.AsInteger,
                                sqlStorVRacunuSTORITEV_ID.AsInteger,
                                sqlStorVRacunuKOLICINA.AsFloat,
                                sqlStorVRacunuCENA_SIT.AsFloat);

        if JeStoritevBon(sqlStorVRacunuVRSTA_STORITVE.AsInteger,sqlStorVRacunuSTORITEV_ID.AsInteger) AND ((sqlStorVRacunuBON_ID.AsString <> '')) then
          BrisiBon(sqlStorVRacunuBON_ID.AsString, sqlStorVRacunuCENA_SIT.AsFloat, 1);

        if JeStoritevWlan(sqlStorVRacunuVRSTA_STORITVE.AsInteger,sqlStorVRacunuSTORITEV_ID.AsInteger,sqlStorVRacunuWLAN_ID.AsInteger) then begin
          try
            if QR_Potrdilo = nil then begin
              QR_Potrdilo:=TQR_Potrdilo.create(nil);
              Prevedi_formo(12, QR_Potrdilo);
            end;

            BrisiWlan(sqlStorVRacunuWLAN_ID.AsInteger);
          finally
            QR_Potrdilo.Free;
            QR_Potrdilo:=Nil;
          end;
        end;

        sqlStorVRacunu.Next;
      end;
      sqlStorVRacunu.Close;
    end;
  end;

  procedure PobrisiStoritevBon_HotelRacun;
  begin
    with dmOdjava do begin
      sqlStorVRacunu.Close;
      sqlStorVRacunu.paramByName('Rac').AsInteger:=tblRacuni['RACUN_ID'];
      sqlStorVRacunu.paramByName('Zap').AsInteger:=Zapored;
      sqlStorVRacunu.paramByName('VrsOd').AsInteger:=Dodatne;
      sqlStorVRacunu.paramByName('VrsDo').AsInteger:=Dodatne;
      sqlStorVRacunu.paramByName('Stat').AsInteger:=1;
      sqlStorVRacunu.Open;

      while not sqlStorVRacunu.Eof do begin

        if JeStoritevBon(sqlStorVRacunuVRSTA_STORITVE.AsInteger,sqlStorVRacunuSTORITEV_ID.AsInteger) AND
           (sqlStorVRacunuBON_ID.AsString <> '') then begin
          BrisiStoritevPrijave(tblRacuniPRIJAVA_ID.AsInteger,
                               sqlStorVRacunuVRSTA_STORITVE.AsInteger,
                               sqlStorVRacunuSTORITEV_ID.AsInteger,
                               sqlStorVRacunuKOLICINA.AsFloat,
                               sqlStorVRacunuCENA_SIT.AsFloat);
          BrisiBon(sqlStorVRacunuBON_ID.AsString, sqlStorVRacunuCENA_SIT.AsFloat, 1);
        end;

        sqlStorVRacunu.Next;
      end;
      sqlStorVRacunu.Close;
    end;
  end;

  procedure PobrisiStoritevAvansPrijavi;
  begin
    with dmOdjava do begin
      sqlStorVRacunu.Close;
      sqlStorVRacunu.paramByName('Rac').AsInteger:=tblRacuni['RACUN_ID'];
      sqlStorVRacunu.paramByName('Zap').AsInteger:=Zapored;
      sqlStorVRacunu.paramByName('VrsOd').AsInteger:=VrstaStor_avans_prm;
      sqlStorVRacunu.paramByName('VrsDo').AsInteger:=VrstaStor_avans_prm;
      sqlStorVRacunu.paramByName('Stat').AsInteger:=1;
      sqlStorVRacunu.Open;

      while not sqlStorVRacunu.Eof do begin

        BrisiStoritevPrijave(tblRacuniPRIJAVA_ID.AsInteger,
                             sqlStorVRacunuVRSTA_STORITVE.AsInteger,
                             sqlStorVRacunuSTORITEV_ID.AsInteger,
                             sqlStorVRacunuKOLICINA.AsFloat,
                             sqlStorVRacunuCENA_SIT.AsFloat);

        sqlStorVRacunu.Next;
      end;
      sqlStorVRacunu.Close;
    end;
  end;

  procedure StornirajPosamezniRacun;
  var
    StariZapored : LongInt;
  begin
    with dmOdjava do begin
      StariZapored := tblRacuniRACUN_ZAP.AsInteger;

      if (FiskalDLL_prm AND (tblRacuniFISKALIZACIJA.AsInteger=1)) OR
         (DnevniStorno_prm AND (tblRacuniTIP_PLACILO_ID.AsInteger=0) AND (dmOdjava.tblRacuniSTATUS.AsInteger in [1,2])) then begin
        if NoviZapored <> 0 then
          DnevniStorno_ProtiKnjizba(tblRacuniRACUN_ID.AsInteger, tblRacuniRACUN_ZAP.AsInteger, NoviZapored)
        else
          DnevniStorno_ProtiKnjizba(tblRacuniRACUN_ID.AsInteger, tblRacuniRACUN_ZAP.AsInteger, tblRacuniRACUN_ZAP.AsInteger);
      end;

      dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                       'STORNIRANJE RAÈUNA      - R:'+
                       IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                       IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                       ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                       ' - '  +ImeGosta_1);
      if tblRacuniGOST_ID.AsFloat<>0 then
        dmKronologija.gdpr_gost(TekocaOseba, tblRacuniGOST_ID.AsFloat, 1, 'HIS', c_gdrp_racun_storno+' '+
                                IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+IntToStr(tblRacuniRACUN_ZAP.AsInteger))
      else
        dmKronologija.gdpr_racun(TekocaOseba, tblRacuniRACUN_ID.AsInteger, 1, 'HIS', c_gdrp_racun_storno);



      tblRacuni.Edit;

      if tblRacuni['HOTEL_PROST'] = 2 then
        PobrisiStoritevPrijaveNic_ZunanjiRacun
      else if DarilniBonDLL_prm then
        PobrisiStoritevBon_HotelRacun;

      if AvansJeRacun_prm then
        PobrisiStoritevAvansPrijavi;

      if NoviZapored <> 0 then begin
        PopraviZap_Status_stor(tblRacuni['RACUN_ID'],
                               tblRacuni['RACUN_ZAP'], NoviZapored, 3);
        PopraviZap_Status_plac(tblRacuni['RACUN_ID'],
                               tblRacuni['RACUN_ZAP'], NoviZapored, 3);

        tblRacuni['RACUN_ZAP'] := NoviZapored;  { konèni --> vmesni }
        tblRacuni['STATUS'] := 3;
        //tblRacuni['OSEBA_ID'] := TekocaOseba;
      end
      else begin
        PopraviStatus_stor(tblRacuni['RACUN_ID'],tblRacuni['RACUN_ZAP'], 3);
        PopraviStatus_plac(tblRacuni['RACUN_ID'],tblRacuni['RACUN_ZAP'], 3);

        tblRacuni['STATUS'] := 3;
        //tblRacuni['OSEBA_ID'] := TekocaOseba;
      end;

      PopraviStatus_prij(tblRacuni['RACUN_ID'],Zapored, 3);
      if tblRacuni['HOTEL_PROST'] = 2 then
        PobrisiOznakePTT(tblRacuni['RACUN_ID'],Zapored);

      if OpombaStorno <> '' then
        tblRacuniOPOMBA.AsString := tblRacuniOPOMBA.AsString + OpombaStorno;

      tblRacuni.Post;

      ObdelajTocke(tblRacuniRACUN_ID.AsInteger,StariZapored{tblRacuniRACUN_ZAP.AsInteger},tblRacuniPRIJAVA_ID.AsInteger,tblRacuniGOST_ID.Value,0);

      ObdelajBonus(tblRacuniRACUN_ID.AsInteger,tblRacuniRACUN_ZAP.AsInteger,tblRacuniPRIJAVA_ID.AsInteger,tblRacuniGOST_ID.Value,0);

      ObdelajRacun_Avansi(0);

      if PlaciloDolg_prm <> 0 then
        PobrisiDolgGosta(tblRacuniRACUN_ID.AsInteger,tblRacuniRACUN_ZAP.AsInteger,tblRacuniGOST_ID.Value);

    end;
  end;

  procedure KontrolaDeljenegaRacuna;
  begin
    with dmOdjava,frmOdjava do begin

      dmSQL.Query(KonvertSQL.Prevedi_SQL(
                  'select RACUN_ID, STATUS from RACUNI '+
                  'where HOTEL_PROST='+IntToStr(Hotelski_prosti)+
                   ' and PRIJAVA_ID='+IntToStr(tblRacuni['PRIJAVA_ID'])+
                   ' and RACUN_ID<>'+IntToStr(Racun)+
                   ' and RACUN_ZAP='+IntToStr(Zapored)+
                   ' and STATUS<>3'+
                   {' and STATUS='+IntToStr(tblRacuni['STATUS'])+}
                   ' and trunc(DATUM_RACUNA)='+FormatSQLDate(tblRacuni['DATUM_RACUNA'])+
                   ' and DATUM_RACUNA>=(SELECT MAX(DATUM_URA_DO) FROM OBRACUN WHERE OBRAT_ID='+IntToStr(tblRacuniOBRAT_ID.AsInteger)+')'), 'dbRecepc');

      if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('RACUN_ID').AsInteger<>0) then begin

        StRacuna_2 := dmSQL.SQL.FieldByName('RACUN_ID').AsInteger;
        RacunStatus_2 := dmSQL.SQL.FieldByName('STATUS').AsInteger;
        Deljeni := true;

        if StRacuna_1 > StRacuna_2 then begin
          Racun := StRacuna_2;
          StRacuna_2 := StRacuna_1;
          StRacuna_1 := Racun;
        end;
        OdpriRacun(StRacuna_1,StRacuna_2,Zapored);

      end
      else begin
        Deljeni := false;
        StRacuna_2 := 0;
        RacunStatus_2 := 0;
      end;
    end;
  end;

  procedure StornirajRacun;
  var
    Zap : LongInt;
  begin
    with dmOdjava,frmOdjava do begin
      {StRacuna_1 := Racun;
       StRacuna_2 := 0;
       Deljeni := false;

       if Hotelski_prosti = 0 then
         KontrolaDeljenegaRacuna;}

      if tblRacuni.Locate('RACUN_ID;RACUN_ZAP',
                          VarArrayOf([Racun,Zapored]),[]) then
        StornirajPosamezniRacun;

      if Deljeni then begin
        if tblRacuni.Locate('RACUN_ID;RACUN_ZAP',
                            VarArrayOf([StRacuna_2,Zapored]),[]) then
          StornirajPosamezniRacun;

        { postavitev prvega-hotelskega raèuna }
        if NoviZapored <> 0 then
          Zap := NoviZapored
        else
          Zap := Zapored;

        if StRacuna_1 < StRacuna_2 then
          tblRacuni.Locate('RACUN_ID;RACUN_ZAP',
                           VarArrayOf([StRacuna_1,Zap]),[])
        else
          tblRacuni.Locate('RACUN_ID;RACUN_ZAP',
                           VarArrayOf([StRacuna_2,Zap]),[]);
      end;
    end;
  end;

  procedure BrisanjePovezanePrijave;
  begin
    with dmOdjava,frmOdjava do begin
      dmSQL.Exec('update PRIJAVA_ODJAVA set STATUS=NULL'+
                 ' where STATUS='+IntToStr(Zapored)+
                   ' and PRIJAVA_ID_ODJ in (select PRIJAVA_ID from RACUN_PRIJAVE '+
                                           ' where RACUN_ID='+IntToStr(Racun)+
                                             ' and STATUS=5)', 'dbRecepc');


      {dmSQL.Exec('update RACUN_PRIJAVE set STATUS=3'+
                 ' where RACUN_ID='+IntToStr(Racun)+
                   ' and PRISTOP_ZAP='+IntToStr(Zapored), 'dbRecepc');


      dmSQL.Exec('delete RACUN_PRIJAVE where RACUN_ID='+IntToStr(StRacuna_1)+
                                       ' and STATUS=3', 'dbRecepc');
      if Deljeni then
        dmSQL.Exec('delete RACUN_PRIJAVE where RACUN_ID='+IntToStr(StRacuna_2)+
                                         ' and STATUS=3', 'dbRecepc');}

      dmSQL.Exec('delete RACUN_PRIJAVE where RACUN_ID='+IntToStr(StRacuna_1)+
                                       ' and PRISTOP_ZAP in ('+IntToStr(Zapored)+','+IntToStr(99)+')', 'dbRecepc');
//                                       ' and PRISTOP_ZAP='+IntToStr(Zapored), 'dbRecepc');
      if Deljeni then
        dmSQL.Exec('delete RACUN_PRIJAVE where RACUN_ID='+IntToStr(StRacuna_2)+
                                         ' and PRISTOP_ZAP in ('+IntToStr(Zapored)+','+IntToStr(99)+')', 'dbRecepc');
//                                         ' and PRISTOP_ZAP='+IntToStr(Zapored), 'dbRecepc');

    end;
  end;

  function DanasnjiRacunIzMirovanja : boolean;
  var
    DatUraObracuna : TDateTime;
  begin
    Result := false;

    try
      with dmOdjava do begin
        DatUraObracuna := DatumZadnjegaObracuna(dmOdjava.TekociObrat);

//        Result := (tblRacuniSTATUS.AsInteger in [1,2]) AND
        Result := (tblRacuniSTATUS.AsInteger = 2) AND
                  (tblRacuniDATUM_RACUNA.AsDateTime >= DatUraObracuna) AND
                  ( (not Fiskal_prm) OR
                    (not Fiskal_prm) AND (tblRacuniDATUM_DO.AsDateTime < Int(DatUraObracuna)) );
      end;
    except
    end;
  end;

  procedure PostaviNazajVMirovanje;
  var
    Znes : Double;
    ZnesStr,Tekst : string;
  begin
    try
      with dmOdjava do begin
// Igor 07.06.2013 >> ok
        if (FiskalDLL_prm AND (tblRacuniFISKALIZACIJA.AsInteger=1)) OR
           (DnevniStorno_prm AND (tblRacuniTIP_PLACILO_ID.AsInteger=0)) then
// Igor 07.06.2013 <<
          DnevniStorno_ProtiKnjizba(Racun, Zapored, Zapored);

        dmSQL.Query('select sum(ZNESEK) as ZNESEK from RACUNI_PLACILA '+
                    'where RACUN_ID='+IntToStr(Racun)+
                     ' and RACUN_ZAP='+IntToStr(Zapored)+
                     ' and DATUM_PLAC>=(SELECT MAX(DATUM_URA_DO) FROM OBRACUN WHERE OBRAT_ID='+IntToStr(tblRacuniOBRAT_ID.AsInteger)+')', 'dbRecepc');
        if (not dmSQL.Prazno) then
          Znes := dmSQL.SQL.FieldByName('ZNESEK').AsFloat
        else
          Znes := 0;

        str(Znes:13:2,ZnesStr);

        dmSQL.Exec('update RACUNI set DOLG_RACUNA=DOLG_RACUNA+'+ZnesStr+
                                   ', STATUS = 4 where RACUN_ID='+IntToStr(Racun)+
                                                 ' and RACUN_ZAP='+IntToStr(Zapored), 'dbRecepc');

        dmSQL.Exec('delete RACUNI_PLACILA where RACUN_ID<>0 '+
                                          ' and RACUN_ID='+IntToStr(Racun)+
                                          ' and RACUN_ZAP='+IntToStr(Zapored)+
                                          ' and DATUM_PLAC>=(SELECT MAX(DATUM_URA_DO) FROM OBRACUN WHERE OBRAT_ID='+IntToStr(tblRacuniOBRAT_ID.AsInteger)+')', 'dbRecepc');

        if PlaciloDolg_prm <> 0 then
          PobrisiDolgGosta(Racun,Zapored,tblRacuniGOST_ID.Value);

        dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                         'STORNIRANJE IN POSTAVITEV V MIROVANJE - R:'+
                         IntToStr(Racun)+'/'+
                         IntToStr(Zapored)+
                         ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                         ' - '  +ImeGosta_1);
        if tblRacuniGOST_ID.AsFloat<>0 then
          dmKronologija.gdpr_gost(TekocaOseba, tblRacuniGOST_ID.AsFloat, 1, 'HIS', c_gdrp_racun_storno+' '+
                                  IntToStr(Racun)+'/'+IntToStr(Zapored))
        else
          dmKronologija.gdpr_racun(TekocaOseba, tblRacuniRACUN_ID.AsInteger, 1, 'HIS', c_gdrp_racun_storno);



        if Prevedi_prm then
          Tekst := 'Raèun je postavljen v mirovanje!'
        else
          Tekst := 'Raèun je postavljen v mirovanje!';

        SplosnoSporocilo(Tekst);
      end;
    except
    end;
  end;

  procedure PostaviRacunInStorniraj;
  var
    Tekst : string;
    Zap : LongInt;
  begin
    with dmOdjava do begin

      DatumUraObracuna := DatumZadnjegaObracuna(dmOdjava.TekociObrat);
      OdpriRacun(Racun,0,Zapored);
      if tblRacuni.Locate('RACUN_ID;RACUN_ZAP',
                          VarArrayOf([Racun,Zapored]),[]) then begin
        IzracunajSkupajStoritve;
        IzracunajSkupajPlacila;
        tblRacuni.Locate('RACUN_ID;RACUN_ZAP',VarArrayOf([Racun,Zapored]),[]);
        ReadOnly := true;
        ImeGosta_1 := tblRacuniImeGosta.Value;
        PreveriDevizniRacun;

        {StSkupine := tblRacuniPARTNER_ID.AsInteger;}
        ObnoviPodatkeNosilcaPlacila;
        {if NosilecKreditor_prm AND (StSkupine<>0) then
          PostaviPodatkeNosilcaPlacila;}


        OsveziZaporednostRacuna(Self);

        if Prevedi_prm then
          Tekst := 'Storniranje raèuna!'
        else
          Tekst := 'Potrdi storniranje raèuna!';
        if SporociloPotrdi(Tekst) then begin

          StRacuna_1 := Racun;
          StRacuna_2 := 0;
          StRacuna_zap := Zapored;
          Deljeni := false;
          RacunStatus_1 := tblRacuniSTATUS.AsInteger;

          if DanasnjiRacunIzMirovanja then
            PostaviNazajVMirovanje

          else begin

            if Hotelski_prosti = 0 then
              KontrolaDeljenegaRacuna;

            if StorniranjeJeMozno AND OpombaStornoJeOK then begin

              try
                if Oracle AND Transaction_prm then begin
                  dmSQL.Exec('COMMIT', 'dbRecepc');
                  dmBazeROS.dbRecepcija.Commit;

                  if dmBazeROS.dbRecepcija.InTransaction then begin
                    dmBazeROS.dbRecepcija.Commit;
                    SplosnaNapaka('Zakjuèek odjave gosta zaseda drugi uporabnik! POSKUSI PONOVNO.');
                    Exit;
                  end;
                end;
              except
              end;

              if Oracle AND Transaction_prm then
                dmBazeROS.dbRecepcija.StartTransaction;
              try
                StornirajRacun;
                StornoOdjaveGostov;
                BrisanjePovezanePrijave;
                if Oracle AND Transaction_prm then
                  dmBazeROS.dbRecepcija.Commit;

                IzpisiRacun;

                if Deljeni then begin
                  if NoviZapored <> 0 then
                    Zap := NoviZapored
                  else
                    Zap := Zapored;

                  if StRacuna_1 < StRacuna_2 then
                    tblRacuni.Locate('RACUN_ID;RACUN_ZAP',
                                     VarArrayOf([StRacuna_2,Zap]),[])
                  else
                    tblRacuni.Locate('RACUN_ID;RACUN_ZAP',
                                     VarArrayOf([StRacuna_1,Zap]),[]);
                  IzpisiRacun;
                end;

              except
                if Oracle AND Transaction_prm then
                  dmBazeROS.dbRecepcija.Rollback;
                SplosnaNapaka('Napaka pri storniranju raèuna!');
              end; {try}
            end;
          end;
        end;
      end;

      AktivirajMenu;
    end;
  end;

begin
  {frmRacuni.ShowModal;}
  {if wfrmRacuni.IzberiRacun(1, Racun,Zapored,Hotelski_prosti) then begin}
  with dmOdjava do
    if IzberiRacun(3, Racun,Zapored,Hotelski_prosti) then begin

      if (Hotelski_prosti=2) AND (not PrivilegijOK) then begin
        SplosnaNapaka('Za storniranje nimate dovoljenja!');
        Exit;
      end;

      PostaviRacunInStorniraj;
    end;
end;

{----------------------------------------------------------}

procedure TfrmOdjava.DBEditPRIJAVA_IDExit(Sender: TObject);

  function PrijavaOK : boolean;
  var Prijavljen : boolean;
      StGost : double;
      StSkup,StRez,StDol,StPog,RokPlac,Nosil,DN : LongInt;
      ProvPog : Double;
  begin
    with dmOdjava do
      if tblRacuniPRIJAVA_ID.AsFloat <> 0 then begin
        KontrolaGosta(tblRacuni['PRIJAVA_ID'], Prijavljen,
                                               StGost,StSkup,StRez,StDol,StPog,StSkup,RokPlac,Nosil,DN,ProvPog);
        if StGost <> 0 then begin
          if (Hotelski_prosti = 0) AND (not Prijavljen) then begin
            SplosnaNapaka('Gost je odjavljen!');
            Result := false;
          end
          else
            Result := true;
        end
        else begin
          SplosnaNapaka('Gost ne obstaja!');
          Result := false;
        end;
      end
      else
        Result := false;
  end;

begin
{  if pnlGlava.Enabled then
    if PrijavaOK then
      with dmOdjava do begin
        DolociRacunNosilca(tblRacuni['PRIJAVA_ID']);
      end
    else
      ActiveControl := DBEditPRIJAVA_ID;  }
end;

procedure TfrmOdjava.EditSobaExit(Sender: TObject);

  function ObstajaGostVSobi(Soba : LongInt) : boolean;

    function ObstajajoDanasnjiOdjavljeniGosti : boolean;

      procedure KontrolaSamostojnegaSostanovalca_odj;
      var
        NiSam : boolean;
        Tekst : string;
      begin
        with dmOdjava do begin
          sqlNePrijave_v_sobi.First;
          NiSam := true;

          while (not sqlNePrijave_v_sobi.EOF) AND NiSam do begin

            if tblRacuni['PRIJAVA_ID'] <> sqlNePrijave_v_sobiPRIJAVA_ID.Value then
              if (not PrijavaJePovezana(sqlNePrijave_v_sobiPRIJAVA_ID.AsInteger)) then begin

                if PrijavaJeNosilec(sqlNePrijave_v_sobiPRIJAVA_ID.AsInteger) then begin
                  if Prevedi_prm then
                    Tekst := PrevedenTekst('U sobi je gost ') +
                             NazivGosta_prijava(sqlNePrijave_v_sobiPRIJAVA_ID.AsInteger) +
                             PrevedenTekst(', koji nije vezan na ovaj raèun. ')+#13+
                             PrevedenTekst('Ovaj gost neèe biti odjavljen - (odvojena odjava)!')
                  else
                    Tekst := PrevedenTekst('V sobi je samostojni gost ') +
                             NazivGosta_prijava(sqlNePrijave_v_sobiPRIJAVA_ID.AsInteger) +
                             PrevedenTekst('. Loèena odjava!');

                  Application.MessageBox(PChar(Tekst), PChar(PrevedenTekst('Opozorilo')),MB_ICONHAND+MB_OK);
                end
                else begin
                  if Prevedi_prm then
                    Tekst := PrevedenTekst('U sobi je gost ') +
                             NazivGosta_prijava(sqlNePrijave_v_sobiPRIJAVA_ID.AsInteger) +
                             PrevedenTekst(', koji nije vezan na ovaj raèun. ')+#13+
                             PrevedenTekst('Dali sastavim raèun za sve goste u sobi?')
                  else
                    Tekst := PrevedenTekst('V sobi je samostojni gost ') +
                             NazivGosta_prijava(sqlNePrijave_v_sobiPRIJAVA_ID.AsInteger) +
                             PrevedenTekst('. Ali sestavim raèun za vse goste v sobi?');

                  if SporociloPotrdi_1(Tekst) then
                    Sostanovalci_odj := true;
                end;

                NiSam := false;
              end;

            if NiSam then
              sqlNePrijave_v_sobi.Next;
          end;
        end;
      end;

      procedure SkoziNePrijaveVSobi;
      var
        st_gosta : double;
        PrijavaId:integer;
        naziv,naslov,kraj,rojen,opomba:string;
        NiNosilca : boolean;
      begin
        with dmOdjava do begin
          sqlNePrijave_v_sobi.First;
          NiNosilca := true;

          while (not sqlNePrijave_v_sobi.EOF) AND NiNosilca do begin

            if PrijavaJeNosilec(sqlNePrijave_v_sobiPRIJAVA_ID.AsInteger) then begin
              NiNosilca := false;
              tblRacuni['PRIJAVA_ID'] := sqlNePrijave_v_sobiPRIJAVA_ID.Value;
              Result := true;
            end
            else
              sqlNePrijave_v_sobi.Next;
          end;

          if NiNosilca then begin
            if ListaGostovSobePonovnaP(dmOdjava.TekociObrat,Soba, st_gosta,naziv,naslov,kraj,rojen,opomba,PrijavaId) then begin
              tblRacuni['PRIJAVA_ID'] := PrijavaId;
              Result := true;
              Sostanovalci_odj := true;
            end
            else
              Result := false;
          end
          else
            KontrolaSamostojnegaSostanovalca_odj;
        end;
      end;

    var
      Tekst : string;
    begin
      with dmOdjava do begin
        sqlNePrijave_v_sobi.Close;
        sqlNePrijave_v_sobi.paramByName('Obrat').AsInteger:=dmOdjava.TekociObrat;
        sqlNePrijave_v_sobi.paramByName('Soba').AsInteger:=Soba;
        sqlNePrijave_v_sobi.paramByName('Danes').AsDateTime:=Date;
        sqlNePrijave_v_sobi.Open;

        if not sqlNePrijave_v_sobi.EOF then begin
          tblRacuni['PRIJAVA_ID'] := sqlNePrijave_v_sobiPRIJAVA_ID.Value;

          while (not sqlNePrijave_v_sobi.EOF) AND
                (tblRacuni['PRIJAVA_ID'] = sqlNePrijave_v_sobiPRIJAVA_ID.Value) do
            sqlNePrijave_v_sobi.Next;

          if (not sqlNePrijave_v_sobi.EOF) AND
             (tblRacuni['PRIJAVA_ID'] <> sqlNePrijave_v_sobiPRIJAVA_ID.Value) then
            SkoziNePrijaveVSobi   { vec gostov v sobi }
          else
            Result := true;       { en gost v sobi }
        end
        else begin
          if Prevedi_prm then
            Tekst := 'Za biranu sobo ni podataka o gostu!'
          else
            Tekst := 'Za izbrano sobo ni podatkov o gostih!';

          SplosnaNapaka(Tekst);
          Result := false;
        end;
      end;
    end;

    procedure KontrolaSamostojnegaSostanovalca;
    var
      NiSam : boolean;
      Tekst : string;
    begin
      with dmOdjava do begin
        sqlPrijave_v_sobi.First;
        NiSam := true;

        while (not sqlPrijave_v_sobi.EOF) AND NiSam do begin

          if tblRacuni['PRIJAVA_ID'] <> sqlPrijave_v_sobiPRIJAVA_ID.Value then
            if (not PrijavaJePovezana(sqlPrijave_v_sobiPRIJAVA_ID.AsInteger)) then begin

              if PrijavaJeNosilec(sqlPrijave_v_sobiPRIJAVA_ID.AsInteger) then begin
                if Prevedi_prm then
                  Tekst := PrevedenTekst('U sobi je gost ') +
                           NazivGosta_prijava(sqlPrijave_v_sobiPRIJAVA_ID.AsInteger) +
                           PrevedenTekst(', koji nije vezan na ovaj raèun. ')+#13+
                           PrevedenTekst('Ovaj gost neèe biti odjavljen - (odvojena odjava)!')
                else
                  Tekst := PrevedenTekst('V sobi je samostojni gost ') +
                           NazivGosta_prijava(sqlPrijave_v_sobiPRIJAVA_ID.AsInteger) +
                           PrevedenTekst('. Loèena odjava!');

                Application.MessageBox(PChar(Tekst),
                                       PChar(PrevedenTekst('Opozorilo')),MB_ICONHAND+MB_OK);

              end
              else begin
                if Prevedi_prm then
                  Tekst := PrevedenTekst('U sobi je gost ') +
                           NazivGosta_prijava(sqlPrijave_v_sobiPRIJAVA_ID.AsInteger) +
                           PrevedenTekst(', koji nije vezan na ovaj raèun. ')+#13+
                           PrevedenTekst('Dali sastavim raèun za sve goste u sobi?')
                else
                  Tekst := PrevedenTekst('V sobi je samostojni gost ') +
                           NazivGosta_prijava(sqlPrijave_v_sobiPRIJAVA_ID.AsInteger) +
                           PrevedenTekst('. Ali sestavim raèun za vse goste v sobi?');

                if SporociloPotrdi_1(Tekst) then
                  Sostanovalci := true;
              end;

              NiSam := false;
            end;

          if NiSam then
            sqlPrijave_v_sobi.Next;
        end;
      end;
    end;

    procedure SkoziPrijaveVSobi;
    var
      Esc,NiNosilca : boolean;
      Prijava : LongInt;
    begin
      with dmOdjava do begin
        sqlPrijave_v_sobi.First;
        NiNosilca := true;

        while (not sqlPrijave_v_sobi.EOF) AND NiNosilca do begin

          if dmOdjava.PosameznaStoritev then
            Hotelski_prosti := NacObracZaPrijavo(sqlPrijave_v_sobiPRIJAVA_ID.AsInteger);

          if PrijavaJeNosilec(sqlPrijave_v_sobiPRIJAVA_ID.AsInteger) then begin
            NiNosilca := false;
            tblRacuni['PRIJAVA_ID'] := sqlPrijave_v_sobiPRIJAVA_ID.Value;
            Result := true;
          end
          else
            sqlPrijave_v_sobi.Next;
        end;

        if NiNosilca then begin
          IzberiGostaIzListaPrijavVSobi(dmOdjava.TekociObrat,Soba, Prijava, Esc);
          if Esc then
            Result := false
          else begin
            tblRacuni['PRIJAVA_ID'] := Prijava;
            if dmOdjava.PosameznaStoritev then
              Hotelski_prosti := NacObracZaPrijavo(Prijava);
            Result := true;
            Sostanovalci := true;
          end;
        end
        else
          KontrolaSamostojnegaSostanovalca;
      end;
    end;

  var
    Tekst : string;
  begin
    with dmOdjava do begin
      IzvediPreracun(false);

      sqlPrijave_v_sobi.Close;
      sqlPrijave_v_sobi.paramByName('Obrat').AsInteger:=dmOdjava.TekociObrat;
      sqlPrijave_v_sobi.paramByName('Soba').AsInteger:=Soba;
      sqlPrijave_v_sobi.Open;

      if not sqlPrijave_v_sobi.EOF then begin
        tblRacuni['PRIJAVA_ID'] := sqlPrijave_v_sobiPRIJAVA_ID.AsInteger;
        if dmOdjava.PosameznaStoritev then
          Hotelski_prosti := NacObracZaPrijavo(sqlPrijave_v_sobiPRIJAVA_ID.AsInteger);

        while (not sqlPrijave_v_sobi.EOF) AND
              (tblRacuni['PRIJAVA_ID'] = sqlPrijave_v_sobiPRIJAVA_ID.Value) do
          sqlPrijave_v_sobi.Next;

        if (not sqlPrijave_v_sobi.EOF) AND
           (tblRacuni['PRIJAVA_ID'] <> sqlPrijave_v_sobiPRIJAVA_ID.Value) then
          SkoziPrijaveVSobi   { vec gostov v sobi }
        else
          Result := true;     { en gost v sobi }
      end
      else if Hotelski_prosti = 1 then begin
        Result := ObstajajoDanasnjiOdjavljeniGosti
      end
      else begin
        if Prevedi_prm then
          Tekst := 'Soba je slobodna ili ne postoji!'
        else
          Tekst := 'Soba je prazna ali ne obstaja!';

        SplosnaNapaka(Tekst);
        Result := false;      { soba prazna ali ne obstaja }
      end;

      IzvediPreracun(true);
    end;
  end;

begin
  if (pnlGlava.Enabled) AND (EditSoba.Visible) then

    if ObstajaGostVSobi(StrToInt(EditSoba.Text)) then
      with dmOdjava do begin
        EditSoba.Visible := false;
        DolociRacunNosilca(tblRacuni['PRIJAVA_ID'],false);
      end
    else begin
      if (dmOdjava.Hotelski_prosti = 1) AND IzhodDirekt then
        AktivirajMenu
      else  Begin
        if EditSoba.CanFocus then
           EditSoba.SetFocus;
//        ActiveControl := EditSoba;
      end;
    end;
end;

{----------------------------------------------------------}

procedure TfrmOdjava.ProstiZunanjiRacun;

  function PostaviProstiRacunOK : boolean;
  begin
    Result := true;
    with dmOdjava do begin
      IzvediPreracun(false);
      tblRacuni['PRIJAVA_ID'] := 0;
      StSkupine := 0;
      StPlacnik := 0;
      StRezerv := 0;
      StDolocila := 0;
      StPogodbe := 0;
      Nosilec := 0;
      DelovniNalogPog := 0;
      ProvizijaPog := -1;
      Provizija_BN_Pog := 0;
      PrviRacun := true;
      ZaporedniRacun := 1;
      TipRacuna := 0;

      DatumUraObracuna := DatumZadnjegaObracuna(dmOdjava.TekociObrat);
      {tblRacuni(['RACUN_ID'];['RACUN_ZAP']) :=([NovaSifra('RACUN_ID'),0]);}
      tblRacuni['RACUN_ID'] := NovaSifra('RACUN_ID');
      tblRacuni['RACUN_ZAP'] := 0;
      tblRacuni['GOST_ID'] := 0;

      tblRacuni['PROSTOR_ID'] := 0;
      tblRacuni['JEZIK_SK'] := 2; //tblRacuniJezikovnaSkupina.AsInteger;

      tblRacuni['DATUM_OD'] := Date;
      tblRacuni['DATUM_DO'] := Date;
      tblRacuni['DATUM_RACUNA'] := Now;
      tblRacuni['DATUM_DDV'] := tblRacuni['DATUM_RACUNA'];
      tblRacuni['STARI_DOLG'] := 0;
      tblRacuni['STATUS'] := 0;
      tblRacuni['HOTEL_PROST'] := Hotelski_prosti;

      tblRacuni['OBRAT_ID'] := dmOdjava.TekociObrat;
      IzvediPreracun(true);
      tblRacuni['OSEBA_ID'] := dmOdjava.TekocaOseba;
// Igor 16.10.2013 >>
      if ObvezenProdajnik_prm OR PrikazInspektor_prm then
// Igor 16.10.2013 <<
        tblRacuni['NOSILEC_ID'] := 0
      else
        tblRacuni['NOSILEC_ID'] := TekocaOseba;

      StRacuna_1 := tblRacuni['RACUN_ID'];
      StRacuna_2 := 0;
      StRacuna_zap := tblRacuni['RACUN_ZAP'];

      {dmBazeROS.dbRecepcija.StartTransaction;}
      try
        tblRacuni.Post;
        OdpriRacun(StRacuna_1,StRacuna_2,StRacuna_zap);

        dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                         'SESTAVA PROSTEGA RAÈUNA - R:'+
                         IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                         IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                         ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                         ' - '  +ImeGosta_1);
        tblRacuni.Edit;

        Bookmark_1 := tblRacuni.Bookmark;
        Bookmark_2 := tblRacuni.Bookmark;
      except
        Result := false;
      end;
    end;
  end;

var
  Tekst : string;
begin
  dmOdjava.Hotelski_prosti := 2;
  AktivirajGlavoRacuna;

  if PostaviProstiRacunOK then begin
    PrikaziZaporednostRacuna(frmOdjava);

    with dmOdjava do
      if (AutoEuroPrikaz_prm OR UpostevajVLT_CPT_prm OR (SifraHIT_Tocke_prm<>0)) then begin
        PrikazDeviznaCena := AutoEuroPrikaz_prm;
        frmOdjava.DeviznaVrednost.Visible := true;

        if SifraHIT_Tocke_prm<>0 then
          Valuta_id := SifraHIT_Tocke_prm
        else if EuroAktiven_prm then  { euro - teèajnica }
          Valuta_id := SifraTolar
        else
          Valuta_id := SifraEuro;

        Tecaj := dmTecaji.VrniTec(Date,2, Valuta_id);
        OznakaValute := dmTecaji.VrniOznakoValute(Valuta_id);
        PostaviSkupneVrednosti;
      end
      else
        PostaviSkupneVrednosti;

    if Rekreacija_prm then
      ActiveControl := DBEditDATUM_DO
    else begin
      AktivirajTeloRacuna;
      if (Recepcija_prm='DOBRNA') OR ObvezenProdajnik_prm OR (Recepcija_prm='BLED_GHT') then
        frmNosilec.DolociNazivNosilca;
    end;
  end
  else begin
    if Prevedi_prm then
      Tekst := 'Greška kot obrade raèuna!'
    else
      Tekst := 'Napaka pri zapisovanju raèuna!';

    SplosnaNapaka(Tekst);
    AktivirajMenu;
  end;
end;


function PostaviPavsalRacunOK(Soba:integer; Status:string; PogDatOd,PogDatDo:TDateTime; Interval : integer; auto : boolean) : boolean;
var
  D_od, D_do : TDateTime;
  Y,M,D : word;
  Tekst : string;

  function IntervalOK : boolean;
  begin
    Result := true;

    if Status='L' then begin
      if Interval = 1 then begin
        Result := (M = Intervl_Kvartal1_prm) or
                  (M = Intervl_Kvartal2_prm) or
                  (M = Intervl_Kvartal3_prm) or
                  (M = Intervl_Kvartal4_prm);
        if M <= Intervl_Kvartal1_prm then
          D_do := EncodeDate(Y,Intervl_Kvartal1_prm+1,1) - 1
        else if M <= Intervl_Kvartal2_prm then
          D_do := EncodeDate(Y,Intervl_Kvartal2_prm+1,1) - 1
        else if M <= Intervl_Kvartal3_prm then
          D_do := EncodeDate(Y,Intervl_Kvartal3_prm+1,1) - 1
        else
          D_do := EncodeDate(Y+1,1,1) - 1;  // do konec leta
      end
      else if Interval = 3 then begin
        Result := (M = Intervl_Polletni1_prm) or
                  (M = Intervl_Polletni2_prm);
        if M <= Intervl_Polletni1_prm then
          D_do := EncodeDate(Y,6+1,1) - 1   // do junija leta
        else
          D_do := EncodeDate(Y+1,1,1) - 1;  // do konec leta
      end
      else if Interval = 2 then begin
        Result := M = Intervl_Letni_prm;
        D_do := EncodeDate(Y+1,1,1) - 1;  // do konec leta
      end;
    end

    else begin
      if Interval = 1 then begin
        Result := (M = IntervlS_Kvartal1_prm) or
                  (M = IntervlS_Kvartal2_prm) or
                  (M = IntervlS_Kvartal3_prm) or
                  (M = IntervlS_Kvartal4_prm);
        if M = 1 {IntervlS_Kvartal4_prm} then
          D_do := EncodeDate(Y,1,1) - 1     // za prejšnje leto
        else if M <= IntervlS_Kvartal1_prm then
          D_do := EncodeDate(Y,IntervlS_Kvartal1_prm,1) - 1
        else if M <= IntervlS_Kvartal2_prm then
          D_do := EncodeDate(Y,IntervlS_Kvartal2_prm,1) - 1
        else if M <= IntervlS_Kvartal3_prm then
          D_do := EncodeDate(Y,IntervlS_Kvartal3_prm,1) - 1
        else
          D_do := EncodeDate(Y+1,1,1) - 1;  // do konec leta
      end
      else if Interval = 3 then begin
        Result := (M = IntervlS_Polletni1_prm) or
                  (M = IntervlS_Polletni2_prm);
        if M = 1 {IntervlS_Polletni2_prm} then
          D_do := EncodeDate(Y,1,1) - 1      // za prejšnje leto
        else if M <= IntervlS_Polletni1_prm then
          D_do := EncodeDate(Y,6+1,1) - 1   // do junija
        else
          D_do := EncodeDate(Y+1,1,1) - 1;  // do konec leta
      end
      else if Interval = 2 then begin
        Result := M = IntervlS_Letni_prm;
        D_do := EncodeDate(Y+1,1,1) - 1;  // do konec leta
      end;
    end;
  end;

begin
  Result := true;
  with dmOdjava do begin

    dmSQL.Query('select max(RACUNI.DATUM_DO) DATUM_DO '+
                 ' from RACUNI, RACUNI_PLACILA '+
                ' where RACUNI.RACUN_ID = RACUNI_PLACILA.RACUN_ID '+
                  ' and RACUNI.RACUN_ZAP = RACUNI_PLACILA.RACUN_ZAP '+
                  ' and RACUNI.STATUS <> 3 '+
                  ' and RACUNI_PLACILA.POGODBA_ID = '+IntToStr(dmOdjava.StPogodbe), 'dbRecepc');

    if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('DATUM_DO').AsDateTime<>0) then begin
      D_od := dmSQL.SQL.FieldByName('DATUM_DO').AsDateTime;
      DecodeDate(D_od, Y,M,D);
      if M=12 then
        D_od := EncodeDate(Y+1,1,1)
      else
        D_od := EncodeDate(Y,M+1,1);
    end
    else
      D_od := PogDatOd;

    DecodeDate(Date, Y,M,D);
    if Status='L' then begin
      if M=12 then
        D_do := EncodeDate(Y+1,1,1) - 1
      else
        D_do := EncodeDate(Y,M+1,1) - 1;
    end
    else begin
      if M=1 then
        D_do := EncodeDate(Y,1,1) - 1
      else
        D_do := EncodeDate(Y,M,1) - 1;
    end;

    if auto and (D_do<D_od) then begin
      Result:=false;
      Exit;
    end;

    if not IntervalOK then begin
      if auto then begin
        Result:=false;
        Exit;
      end;
    end;

 {   if auto and (not IntervalOK) then begin
      Result:=false;
      Exit;
    end; }

    IzvediPreracun(false);
    tblRacuni['PRIJAVA_ID'] := 0;
    tblRacuni['PARTNER_ID'] := StSkupine;
    StPlacnik := StSkupine;
    StRezerv := 0;
    StDolocila := 0;
    Nosilec := 0;
    DelovniNalogPog := 0;
    ProvizijaPog := -1;
    Provizija_BN_Pog := 0;
    PrviRacun := true;
    ZaporedniRacun := 1;
    TipRacuna := 0;

    DatumUraObracuna := DatumZadnjegaObracuna(dmOdjava.TekociObrat);
    {tblRacuni(['RACUN_ID'];['RACUN_ZAP']) :=([NovaSifra('RACUN_ID'),0]);}
    tblRacuni['RACUN_ID'] := NovaSifra('RACUN_ID');
    tblRacuni['RACUN_ZAP'] := 0;
    tblRacuni['GOST_ID'] := 0;

    tblRacuni['PROSTOR_ID'] := Soba;
    tblRacuni['JEZIK_SK'] := 2; //tblRacuniJezikovnaSkupina.AsInteger;

    tblRacuni['DATUM_OD'] := D_Od;
    tblRacuni['DATUM_DO'] := D_Do;
//      tblRacuni['DATUM_OD'] := Date;
//      tblRacuni['DATUM_DO'] := Date;
    tblRacuni['DATUM_RACUNA'] := Now;
    tblRacuni['DATUM_DDV'] := tblRacuni['DATUM_RACUNA'];
    tblRacuni['STARI_DOLG'] := 0;
    tblRacuni['STATUS'] := 0;
    tblRacuni['HOTEL_PROST'] := Hotelski_prosti;

    tblRacuni['OBRAT_ID'] := dmOdjava.TekociObrat;
    tblRacuni['VRSTA_PROMETA_ID'] := 2;
    IzvediPreracun(true);
    tblRacuni['OSEBA_ID'] := TekocaOseba;
    tblRacuni['NOSILEC_ID'] := TekocaOseba;

    StRacuna_1 := tblRacuni['RACUN_ID'];
    StRacuna_2 := 0;
    StRacuna_zap := tblRacuni['RACUN_ZAP'];

    {dmBazeROS.dbRecepcija.StartTransaction;}
    try
      tblRacuni.Post;
      OdpriRacun(StRacuna_1,StRacuna_2,StRacuna_zap);
      dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                       'SESTAVA PAVŠALA RAÈUNA - R:'+
                       IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                       IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                       ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                       ' - '  +ImeGosta_1);
      tblRacuni.Edit;

    except
      if Prevedi_prm then
        Tekst := 'Greška kot obrade raèuna!'
      else
        Tekst := 'Napaka pri zapisovanju raèuna!';

      SplosnaNapaka(Tekst);
      Result := false;
    end;
  end;
end;

procedure TfrmOdjava.actAutomatskaodjavaExecute(Sender: TObject);
begin
frmOdjava.Automatskaodjava;
end;

procedure TfrmOdjava.actCloseExecute(Sender: TObject);
begin
if frmOdjava.PrekinitevObdelave then
   Self.Close;
end;

procedure TfrmOdjava.actDeljeni_poGostuExecute(Sender: TObject);
begin
  dmOdjava.Deljeni := true;
  AktivirajGlavoRacuna;
  if IzbranGostaIzListeOK(true,false) then begin    { izbira prijavljenega gosta }
    DolociRacunNosilca(dmOdjava.tblRacuni['PRIJAVA_ID'],false);
    {ActiveControl := DBEditPRIJAVA_ID;}
  end
  else begin
    dmOdjava.tblRacuni.Cancel;
    AktivirajMenu;
  end;
end;

procedure TfrmOdjava.actDeljeni_poSobiExecute(Sender: TObject);
begin
  dmOdjava.Deljeni := true;
  AktivirajGlavoRacuna;
  EditSoba.Visible := true;
  ActiveControl := EditSoba;
end;

procedure TfrmOdjava.actODanasnjiracuniExecute(Sender: TObject);
begin
  frmOdjava.ObdelavaRacunaDanasnjiracuni;
end;

procedure TfrmOdjava.actOdjavagostaExecute(Sender: TObject);
  procedure OdjavaZRacunom;
  begin
    dmOdjava.OdjaviGosta := true;
    AktivirajGlavoRacuna;
    if IzbranGostaIzListeOK(true,false) then begin    { izbira prijavljenega gosta }
      DolociRacunNosilca(dmOdjava.tblRacuni['PRIJAVA_ID'],false);
      {ActiveControl := DBEditPRIJAVA_ID;}
    end
    else begin
      dmOdjava.tblRacuni.Cancel;
      AktivirajMenu;
    end;
  end;

begin
  OdjavaZRacunom;
end;

procedure TfrmOdjava.actOdjavagostainprenosExecute(Sender: TObject);
begin
  frmOdjava.Odjavagostainprenos;
end;

procedure TfrmOdjava.actOGostispodanoKKExecute(Sender: TObject);
begin
  ObdelajVsebinaGostov;
end;

procedure TfrmOdjava.actOPoimenugostaExecute(Sender: TObject);
begin
  frmOdjava.ObdelavaRacunuPoimenugosta;
end;

procedure TfrmOdjava.actOPostevilkiracunaExecute(Sender: TObject);
begin
  frmOdjava.ObdelavaRacunaPoStevilki;
end;

procedure TfrmOdjava.actOPrenosraunovRETA1Execute(Sender: TObject);
begin
  if Fiskal_prm OR FiskalDLL_prm then begin
    try
      if frmRacunToReta = nil then begin
        frmRacunToReta:=TfrmRacunToReta.create(self);
        KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmRacunToReta');
        Prevedi_formo(16, frmRacunToReta);
      end;

      frmRacunToReta.ShowModal;

    finally
      frmRacunToReta.Free;
      frmRacunToReta:=Nil;
    end;
  end;
end;

procedure TfrmOdjava.actORacunivmirovanju1Execute(Sender: TObject);
begin
  frmOdjava.ObdelavaRacunivmirovanjuPostevilki;
end;

procedure TfrmOdjava.actORacunivmirovanju2Execute(Sender: TObject);
begin
  frmOdjava.ObdelavaRacunivmirovanjuPoImenu;
end;

procedure TfrmOdjava.actPavsalExecute(Sender: TObject);
var
  Soba, Interval : integer;
  Stat, PogStatus : string;
  PogDatOd, PogDatDo : TDateTime;
  Tekst : string;
begin
  if Stacionar_prm then
    Stat := 'LC'
  else
    Stat := 'L';

  if ListaPogodbStatus(0, Stat, dmOdjava.TekociObrat, Date,
                       dmOdjava.StPogodbe, dmOdjava.StSkupine, Soba, dmOdjava.ImeGosta_1, PogStatus, PogDatOd, PogDatDo, Interval) then begin

    dmOdjava.Hotelski_prosti := 2;
    AktivirajGlavoRacuna;

    if PostaviPavsalRacunOK(Soba, PogStatus, PogDatOd, PogDatDo, Interval, false) then begin
      PrikaziZaporednostRacuna(frmOdjava);
      dmOdjava.Pavsal := true;

      with dmOdjava do
        if (AutoEuroPrikaz_prm OR UpostevajVLT_CPT_prm OR (SifraHIT_Tocke_prm<>0)) then begin
          PrikazDeviznaCena := AutoEuroPrikaz_prm;
          frmOdjava.DeviznaVrednost.Visible := true;

          if SifraHIT_Tocke_prm<>0 then
            Valuta_id := SifraHIT_Tocke_prm
          else if EuroAktiven_prm then  { euro - teèajnica }
            Valuta_id := SifraTolar
          else
            Valuta_id := SifraEuro;

          Tecaj := dmTecaji.VrniTec(Date,2, Valuta_id);
          OznakaValute := dmTecaji.VrniOznakoValute(Valuta_id);
          PostaviSkupneVrednosti;
        end;

      if true then
        ActiveControl := DBEditDATUM_DO
      else begin
        AktivirajTeloRacuna;
        if Recepcija_prm='DOBRNA' then
          frmNosilec.DolociNazivNosilca;
      end;

    end
    else begin
      AktivirajMenu;
    end;
  end;

end;

procedure TfrmOdjava.actPlaciloposameznestoritveExecute(Sender: TObject);
begin
  dmOdjava.PosameznaStoritev := true;
  AktivirajGlavoRacuna;
  EditSoba.Visible := true;
  ActiveControl := EditSoba;
end;

procedure TfrmOdjava.actPoimenugostaExecute(Sender: TObject);
begin
  AktivirajGlavoRacuna;
  if IzbranGostaIzListeOK(true,false) then begin    { izbira prijavljenega gosta }
    DolociRacunNosilca(dmOdjava.tblRacuni['PRIJAVA_ID'],false);
    {ActiveControl := DBEditPRIJAVA_ID;}
  end
  else begin
    dmOdjava.tblRacuni.Cancel;
    AktivirajMenu;
  end;
end;

procedure TfrmOdjava.actPosameznestoritvepogostuExecute(Sender: TObject);
begin
  dmOdjava.PosameznaStoritev := true;
  AktivirajGlavoRacuna;
  if IzbranGostaIzListeOK(true,false) then begin    { izbira prijavljenega gosta }
    dmOdjava.Hotelski_prosti := NacObracZaPrijavo(dmOdjava.tblRacuniPRIJAVA_ID.AsInteger);
    DolociRacunNosilca(dmOdjava.tblRacuni['PRIJAVA_ID'],false);
    {ActiveControl := DBEditPRIJAVA_ID;}
  end
  else begin
    dmOdjava.tblRacuni.Cancel;
    AktivirajMenu;
  end;
end;

procedure TfrmOdjava.actPosobiExecute(Sender: TObject);
begin
  AktivirajGlavoRacuna;
  EditSoba.Visible := true;
  if EditSoba.canfocus then
     EditSoba.setfocus;
//  ActiveControl := EditSoba;

end;

procedure TfrmOdjava.actPredplaciladeljeniposobiExecute(Sender: TObject);
begin
  dmOdjava.Predplacilo := true;
  dmOdjava.Deljeni := true;
  AktivirajGlavoRacuna;
  EditSoba.Visible := true;
  ActiveControl := EditSoba;
end;

procedure TfrmOdjava.actPredplailadeljenipogostuExecute(Sender: TObject);
begin
  dmOdjava.Predplacilo := true;
  dmOdjava.Deljeni := true;
  AktivirajGlavoRacuna;
  if IzbranGostaIzListeOK(true,false) then begin    { izbira prijavljenega gosta }
    DolociRacunNosilca(dmOdjava.tblRacuni['PRIJAVA_ID'],false);
    {ActiveControl := DBEditPRIJAVA_ID;}
  end
  else begin
    dmOdjava.tblRacuni.Cancel;
    AktivirajMenu;
  end;
end;

procedure TfrmOdjava.actPredpl_PoGostuExecute(Sender: TObject);
begin
  dmOdjava.Predplacilo := true;
  AktivirajGlavoRacuna;
  if IzbranGostaIzListeOK(true,false) then begin    { izbira prijavljenega gosta }
    DolociRacunNosilca(dmOdjava.tblRacuni['PRIJAVA_ID'],false);
    {ActiveControl := DBEditPRIJAVA_ID;}
  end
  else begin
    dmOdjava.tblRacuni.Cancel;
    AktivirajMenu;
  end;
end;

procedure TfrmOdjava.actPredpl_PoSobiExecute(Sender: TObject);
begin
  dmOdjava.Predplacilo := true;
  AktivirajGlavoRacuna;
  EditSoba.Visible := true;
  ActiveControl := EditSoba;
end;

procedure TfrmOdjava.actProstiHotel_gostExecute(Sender: TObject);
begin
  dmOdjava.Hotelski_prosti := 1;
  AktivirajGlavoRacuna;
  if IzbranGostaIzListeOK(false,false) then begin    { izbira poljubnega gosta }
    DolociRacunNosilca(dmOdjava.tblRacuni['PRIJAVA_ID'],false);
    {ActiveControl := DBEditPRIJAVA_ID;}
  end
  else begin
    dmOdjava.tblRacuni.Cancel;
    AktivirajMenu;
  end;
end;

procedure TfrmOdjava.actProstiHotel_sobaExecute(Sender: TObject);
begin
  dmOdjava.Hotelski_prosti := 1;
  AktivirajGlavoRacuna;
  EditSoba.Visible := true;
  ActiveControl := EditSoba;
end;

procedure TfrmOdjava.actProstiracunpogostuExecute(Sender: TObject);
begin
  AktivirajGlavoRacuna;
  if IzbranGostaIzListeOK(true,false) then begin    { izbira prijavljenega gosta }
    DolociRacunNosilca(dmOdjava.tblRacuni['PRIJAVA_ID'],false);
    {ActiveControl := DBEditPRIJAVA_ID;}
  end
  else begin
    dmOdjava.tblRacuni.Cancel;
    AktivirajMenu;
  end;
end;

procedure TfrmOdjava.actProstiZunanjiExecute(Sender: TObject);
begin
  frmOdjava.ProstiZunanjiRacun;
end;

procedure TfrmOdjava.actSamodejnaodjavaagencijExecute(Sender: TObject);
begin
  frmOdjava.Samodejnaodjavaagencij;
end;

procedure TfrmOdjava.actSamodejnasestavapavsalovExecute(Sender: TObject);
begin
  SamodejnaSestavaRac_pogodba('L');
end;

procedure TfrmOdjava.actSamodejnasestavastacionarjevExecute(Sender: TObject);
begin
  SamodejnaSestavaRac_pogodba('C');
end;

procedure TfrmOdjava.actSpremembaplacilaExecute(Sender: TObject);
begin
  frmOdjava.Spremembaplacila;
end;

procedure TfrmOdjava.actStornijanjeracunaExecute(Sender: TObject);
begin
  frmOdjava.StorniranjeRacuna;
end;

procedure TfrmOdjava.actStorniranjezakljucenegaracunaExecute(Sender: TObject);
begin
  frmOdjava.Storniranjezakljucenegaracuna;
end;

procedure TfrmOdjava.SamodejnaSestavaRac_pogodba(PogStatus : string);
var
  Soba : integer;
  Datum, PogDatOd, PogDatDo : TDateTime;
  Interval, ID_izpis : integer;
  Tekst,OpisStat : string;
  Y,M,D : word;

  procedure PostaviPlacilo;
  var
    TipPalacila,Pozicija : Integer;
    Provizija : Double;
    Stavek,
    Znes_str,Prov_str : string;
  begin
    with dmOdjava do begin
      try
        TipPalacila := Placilo_Pavsal_prm;
        Provizija := 0;

        Pozicija := NovaPozicija_plac(tblRacuni['RACUN_ID'],tblRacuni['RACUN_ZAP']);
        str(tblRacuniDOLG_RACUNA.AsFloat:13:2,Znes_str);
        str(Provizija:13:2,Prov_str);

        Stavek :=  'INSERT INTO RACUNI_PLACILA '+
                   '( RACUN_ID, RACUN_ZAP, POZICIJA, '+
                     'TIP_PLACILO_ID, PARTNER_ID, '+
                     'ZNESEK, NETO_ZNESEK, PROVIZIJA, '+
                     'STATUS, DATUM_PLAC, OBRAT_ID, OSEBA_ID, '+
                     'DEVIZNI_ZNESEK, DEVIZNI_NETO_ZNESEK, VALUTA_ID, TECAJ, POGODBA_ID ) '+
                   'VALUES ('+IntToStr(tblRacuni['RACUN_ID'])+','+
                              IntToStr(tblRacuni['RACUN_ZAP'])+','+
                              IntToStr(Pozicija)+','+
                              IntToStr(TipPalacila)+','+
                              IntToStr(tblRacuniPARTNER_ID.AsInteger)+','+    {StSkupine}
                              Znes_str+','+
                              Znes_str+','+
                              Prov_str+','+
                              IntToStr(0)+','+
                              FormatSQLDateTime(Now)+','+
                              IntToStr(tblRacuni['OBRAT_ID'])+','+
                              IntToStr(TekocaOseba)+','+
                              Znes_str+','+
                              Znes_str+','+
                              IntToStr(VodilnaValuta_prm)+','+
                              IntToStr(1)+','+
                              IntToStr(StPogodbe)+')';

        dmSQL.Exec(Stavek, 'dbRecepc');

        tblRacuni['TIP_PLACILO_ID'] := Placilo_Zavezanec(TipPalacila);

      except
        ID_izpis := 9;
      end;
    end;
  end;

  procedure ObdelajAutoPavsal;
  begin
    with dmOdjava do begin

      StPogodbe := sqlAutoPavsalPOGODBA_ID.AsInteger;
      StSkupine := sqlAutoPavsalPARTNER_ID.AsInteger;
      Soba      := sqlAutoPavsalPROSTOR_ID.AsInteger;
      ImeGosta_1:= sqlAutoPavsalNAZIV.AsString;
      PogDatOd  := sqlAutoPavsalDAT_VELJ_OD.AsDateTime;
      PogDatDo  := sqlAutoPavsalDAT_VELJ_DO.AsDateTime;
      Interval  := sqlAutoPavsalINTERVAL_OBR.AsInteger;

      dmOdjava.Hotelski_prosti := 2;
      AktivirajGlavoRacuna;

      if PostaviPavsalRacunOK(Soba, PogStatus, PogDatOd, PogDatDo, Interval, true) then begin
        PrikaziZaporednostRacuna(frmOdjava);
        dmOdjava.Pavsal := true;
        ID_izpis := 1;

        with dmOdjava do
          if (AutoEuroPrikaz_prm OR UpostevajVLT_CPT_prm OR (SifraHIT_Tocke_prm<>0)) then begin
            PrikazDeviznaCena := AutoEuroPrikaz_prm;
            frmOdjava.DeviznaVrednost.Visible := true;

            if SifraHIT_Tocke_prm<>0 then
              Valuta_id := SifraHIT_Tocke_prm
            else if EuroAktiven_prm then  { euro - teèajnica }
              Valuta_id := SifraTolar
            else
              Valuta_id := SifraEuro;

            Tecaj := dmTecaji.VrniTec(Date,2, Valuta_id);
            OznakaValute := dmTecaji.VrniOznakoValute(Valuta_id);
            PostaviSkupneVrednosti;
          end;

        ObdelajVsebinoRacuna(false, true);

        PostaviPlacilo;

        IzracunajSkupajStoritve;
        IzracunajSkupajPlacila;
        PostaviSkupneVrednosti;
        AktivirajTeloRacuna;

        IzpisiInZakljuciRacun(Self, ID_izpis, false);

      end
      else begin
        AktivirajMenu;
      end;
    end;
  end;

begin
  if PogStatus='L' then
    OpisStat := 'pavšale'
  else
    OpisStat := 'stojnine';

  if Prevedi_prm then
    Tekst := 'Potrdi samodejno sestavo raèunov za '+OpisStat+'?'
  else
    Tekst := 'Potrdi samodejno sestavo raèunov za '+OpisStat+'?';

  if SporociloPotrdi(Tekst) then begin
    with dmOdjava do begin

      ID_izpis := 0;
      Datum := Date;
      if PogStatus='C' then begin
        DecodeDate(Datum, Y,M,D);
        if M=1 then
          Datum := EncodeDate(Y,1,1) - 1;
      end;

      sqlAutoPavsal.Close;
      sqlAutoPavsal.paramByName('Obrat').AsInteger:=dmOdjava.TekociObrat;
      sqlAutoPavsal.paramByName('Datum').AsDateTime:=Datum;
      sqlAutoPavsal.paramByName('Stat').AsString:=PogStatus;
      sqlAutoPavsal.Open;

      while not sqlAutoPavsal.EOF do begin

        ObdelajAutoPavsal;

        sqlAutoPavsal.Next;
      end;

      sqlAutoPavsal.Close;
    end;

    if ID_izpis=0 then begin
      if Prevedi_prm then
        Tekst := 'Spisek pogodb za samodejno sestavo raèunov za '+OpisStat+' je prazen!'
      else
        Tekst := 'Spisek pogodb za samodejno sestavo raèunov za '+OpisStat+' je prazen!';

      SplosnaNapaka(Tekst);
    end
    else begin
      if Prevedi_prm then
        Tekst := 'Postopek samodejne sestave raèunov za '+OpisStat+' je zakljuèen!'
      else
        Tekst := 'Postopek samodejne sestave raèunov za '+OpisStat+' je zakljuèen!';

      SplosnoSporocilo(Tekst);
    end;
  end;
end;

procedure TfrmOdjava.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  SobaDirekt := 0;
  GostDirekt := 0;
  OperacDirekt := 0;
  if SestavaRacuna.Enabled then
    CanClose := true
  else
    CanClose := false;
end;

procedure TfrmOdjava.Odjavagostainprenos;
var
  Racun_id1_presif,Racun_id2_presif : LongInt;
  Gost_id_presif : double;
  DatumOdjave : TDateTime;

  procedure Preveri_KampStopnico(Prijava : LongInt);
  var
    TipPr, Soba : Integer;
  begin
    with dmOdjava do begin
      dmsql.Query('select PRIJAVA_ID, TIP_PROSTOR_ID, PROSTOR_ID, CENA_SIT, CENA_VLT '+
                   ' from PREMESTITEV '+
                  ' where VRSTA_STORITVE = 3 '+
                    ' and STATUS = '+#39+'A'+#39+
                    ' and PRIJAVA_ID = '+IntToStr(Prijava), 'DBRECEPC');

      if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('PRIJAVA_ID').AsInteger = Prijava) AND
                                (dmSQL.SQL.FieldByName('CENA_SIT').AsFloat = 0) AND
                                (dmSQL.SQL.FieldByName('CENA_VLT').AsFloat = 0) then begin
        TipPr:= dmSQL.SQL.FieldByName('TIP_PROSTOR_ID').AsInteger;
        Soba := dmSQL.SQL.FieldByName('PROSTOR_ID').AsInteger;

        dlgPrijave.Obdelaj_KampStopnico(TipPr,Soba, false, Date);

      end;
    end;
  end;

  function ObdelajOdjavoInPrenos : boolean;
  var
    Tekst : string;
  begin
    Result := false;
    with dmOdjava do begin
      tblRacuni.Cancel;
      tblRacuni.Insert;

      if DatumOdjave > Date then begin
        if Prevedi_prm then
          Tekst := PrevedenTekst('Gost je prijavljen do datuma ')+FormatDateTime('dd.mm.yyyy',Int(DatumOdjave))+
                   PrevedenTekst('. DALI SKRATIMO DATUM ODLASKA NA DANAŠNJI DAN?')
        else
          Tekst := PrevedenTekst('Gost je prijavljen do datuma ')+FormatDateTime('dd.mm.yyyy',Int(DatumOdjave))+
                   PrevedenTekst('. ALI SKRAJŠAMO DATUM ODHODA NA DANAŠNJI DAN?');

        if SporociloPotrdi_1(Tekst) then
          DatumOdjave := Date;
      end;

      if Prevedi_prm then
        Tekst := PrevedenTekst('Program èe odjavit gosta: ')+NazivGosta_prijava(Prijava_id_odjavi)+PrevedenTekst(' (br. prijave ')+IntToStr(Prijava_id_odjavi)+') '+#13#10+
                 PrevedenTekst('sa datumom odlaska: ')+FormatDateTime('dd.mm.yyyy',Int(DatumOdjave))+#13#10#13#10+
                 PrevedenTekst('i dodati troškove gostu: ')+NazivGosta_prijava(Prijava_id_nosilec)+PrevedenTekst(' (br. prijave ')+IntToStr(Prijava_id_nosilec)+'). '
      else
        Tekst := PrevedenTekst('Program bo odjavil gosta: ')+NazivGosta_prijava(Prijava_id_odjavi)+PrevedenTekst(' (št. prijave ')+IntToStr(Prijava_id_odjavi)+') '+#13#10+
                 PrevedenTekst('z datumom odhoda: ')+FormatDateTime('dd.mm.yyyy',Int(DatumOdjave))+#13#10#13#10+
                 PrevedenTekst('in prenesel stroške gostu: ')+NazivGosta_prijava(Prijava_id_nosilec)+PrevedenTekst(' (št. prijave ')+IntToStr(Prijava_id_nosilec)+'). ';

      if SporociloPotrdi_1(Tekst) then begin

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

        try
          dmSQL.Exec('insert into PRIJAVA_ODJAVA '+
                     '(PRIJAVA_ID,PRIJAVA_ID_ODJ,STATUS) '+
                     'values ('+IntToStr(Prijava_id_nosilec)+','+
                                IntToStr(Prijava_id_odjavi)+',null)', 'dbRecepc');

          dmSQL.Exec('update PRIJAVA_ODJAVA set PRIJAVA_ID = '+IntToStr(Prijava_id_nosilec)+
                     ' where PRIJAVA_ID = '+IntToStr(Prijava_id_odjavi)+
                       ' and STATUS is null ', 'dbRecepc');


          if (Racun_id1_presif <> 0) OR (Racun_id2_presif <> 0) then begin
            dmSQL.Exec('update RACUNI set PRIJAVA_ID='+IntToStr(Prijava_id_nosilec)+
                                       ', GOST_ID='+FloatToStr(Gost_id_presif)+
                       ' where RACUN_ID in ('+IntToStr(Racun_id1_presif)+','+IntToStr(Racun_id2_presif)+')', 'dbRecepc');

            dmSQL.Exec('update RACUN_PRIJAVE set PRIJAVA_ID='+IntToStr(Prijava_id_odjavi)+
                       ' where RACUN_ID in ('+IntToStr(Racun_id1_presif)+','+IntToStr(Racun_id2_presif)+')'+
                         ' and PRIJAVA_ID='+IntToStr(Prijava_id_nosilec), 'dbRecepc');
          end;

          OdjaviPrijavo(Prijava_id_odjavi,DatumOdjave, true);
          {PrenesiPosamicneNosilcu(Prijava_id_odjavi,Prijava_id_nosilec);}

          dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                           'ODJAVA GOSTA IN PRENOS  '+
                           ' - P:'+IntToStr(Prijava_id_odjavi)+
                           ' - '  +NazivGosta_prijava(Prijava_id_odjavi)+
                           ' ;  nosilec - P:'+IntToStr(Prijava_id_nosilec)+
                           ' - '  +NazivGosta_prijava(Prijava_id_nosilec));

          if (Recepcija_prm='CATEZ') AND (KampStopnica_prm<>0) then
            Preveri_KampStopnico(Prijava_id_odjavi);

          if Oracle AND Transaction_prm then
            dmBazeRos.DBRECEPCIJA.Commit;


          Result := true;
        except
          if Oracle AND Transaction_prm then
            dmBazeRos.DBRECEPCIJA.RollBack;

          if Prevedi_prm then
            Tekst := 'Greška kot odjave gosta!'
          else
            Tekst := 'Napaka pri odjavi gosta!';

          SplosnaNapaka(Tekst);
        end;

      end;

//      AktivirajMenu;
    end;
  end;

  function PoisciNosilca : boolean;
  var
    Tekst : string;
  begin
    Result := false;
    with dmOdjava do begin
      tblRacuni.Cancel;
      tblRacuni.Insert;

      if Prevedi_prm then
        Tekst := 'Potvrdi odjavu gosta i dodaj troškove drugom gostu!'
      else
        Tekst := 'Potrdi odjavo gosta in prenos stroškov drugemu gostu!';

      if SporociloPotrdi(Tekst) then begin
        if IzbranGostaIzListeOK(true,true) then begin    { izbira prijavljenega gosta }
          if Prijava_id_odjavi <> tblRacuni['PRIJAVA_ID'] then begin
            Prijava_id_nosilec := tblRacuni['PRIJAVA_ID'];
            Result := ObdelajOdjavoInPrenos;
          end
          else begin
            if Prevedi_prm then
              Tekst := 'Biranje veè biranog gosta. Operacija nije dozvoljena!'
            else
              Tekst := 'Izbira istega gosta. Operacija ni izvedljiva!';
            SplosnaNapaka(Tekst);
            tblRacuni.Cancel;
            AktivirajMenu;
          end;
        end
        else
          AktivirajMenu;
      end
      else
        AktivirajMenu;
    end;
  end;

  function PoisciNosilcaNedPovezanimi : boolean;
  var
    P_id : LongInt;
    G_id : double;
    Tekst : string;

    function PrijavaObstaja : boolean;
    begin
      Result := false;

      with dmOdjava do begin
        dmSQL.Query('select PRIJAVA_ID,OBRAT_ID from PRIJAVA '+
                    'where PRIJAVLJEN='+#39+'D'+#39+
                     ' and PRIJAVA_ID='+IntToStr(P_id), 'dbRecepc');
        if (not dmSQL.Prazno) AND
           (dmSQL.SQL.FieldByName('PRIJAVA_ID').AsInteger = P_id) AND
           (dmSQL.SQL.FieldByName('OBRAT_ID').AsInteger = dmOdjava.TekociObrat) then
          Result := true;
      end;
    end;

  begin
    Result := false;
    with dmOdjava do begin
      tblRacuni.Cancel;
      tblRacuni.Insert;

      if Prevedi_prm then
        Tekst := 'Potvrdi odjavu gosta i dodaj troškove drugom gostu!'
      else
        Tekst := 'Potrdi odjavo gosta in prenos stroškov drugemu gostu!';

      if SporociloPotrdi(Tekst) then begin

        if ListaPovezanihGostov(Racun_id1_presif,Racun_id2_presif, P_id,G_id) then begin
          if (Prijava_id_odjavi <> P_id) AND PrijavaObstaja then begin
            Prijava_id_nosilec := P_id;
            Gost_id_presif := G_id;
            Result := ObdelajOdjavoInPrenos;
          end
          else begin
            if Prevedi_prm then
              Tekst := 'Biranje pograšnog gosta. Operacija nije dozvoljena!'
            else
              Tekst := 'Izbira napaènega gosta. Operacija ni izvedljiva!';

            SplosnaNapaka(Tekst);
            tblRacuni.Cancel;
            AktivirajMenu;
          end;
        end
        else
          AktivirajMenu;
      end
      else
        AktivirajMenu;
    end;
  end;

  function KontrolaStoritevPrijave(Prijava : LongInt) : boolean;
  var
    Params : array[0..0] of Variant;
  begin
    Result := true;

    Params[0] := Prijava;
    dmSQL.QueryPrm('select PREMESTITEV_ID from PREMESTITEV'+
                   ' where PRIJAVA_ID=:P_id'+
                     ' and VRSTA_STORITVE>=5'+
                     ' and NAC_OBR_STORITEV=1'+
                     ' and IZPIS_DANE = 0'+
                     ' and RACUN_ZAP_PLACILO is Null', 'dbRecepc', Params);

    if (not dmSQL.Prazno) AND
       (dmSQL.SQL.FieldByName('PREMESTITEV_ID').AsInteger<>0) then
      Result := false;    {!!!!!}

  end;

  function ImaPovezaneGoste(var P_id : LongInt; var G_id : double; var Stevilo : LongInt) : boolean;
  begin
    Result := false;
    P_id := 0;
    G_id := 0;
    Stevilo := 0;

    with dmOdjava do begin
      sqlPovezane_prij.Close;
      sqlPovezane_prij.SQL.Clear;
      sqlPovezane_prij.SQL.Add('select RACUN_PRIJAVE.PRIJAVA_ID, PRIJAVA.GOST_ID '+
                                 'from RACUN_PRIJAVE,PRIJAVA '+
                                'where RACUN_PRIJAVE.PRIJAVA_ID=PRIJAVA.PRIJAVA_ID '+
                                 ' AND PRIJAVA.PRIJAVLJEN='+#39+'D'+#39+
                                 ' AND RACUN_PRIJAVE.RACUN_ID in ('+IntToStr(Racun_id1_presif)+','+IntToStr(Racun_id2_presif)+')' +
                                 ' AND RACUN_PRIJAVE.STATUS<>3');
      sqlPovezane_prij.Open;

      if not sqlPovezane_prij.EOF then begin
        Result := true;
        Stevilo := 1;
        P_id := sqlPovezane_prij['PRIJAVA_ID'];
        G_id := sqlPovezane_prij['GOST_ID'];

        sqlPovezane_prij.Next;
        if not sqlPovezane_prij.EOF then
          Stevilo := 2;
      end;
      sqlPovezane_prij.Close;
    end;
  end;

  function IzbiraVecGostovIzListeOK : boolean;
  begin
    Result := false;
    with dmOdjava do begin
      if frmListaGostov.ListaGostovIzbira(dmOdjava.TekociObrat, Prijava_id_odjavi) then begin
        Result := true;
      end;
    end;
  end;

  function KontrolaGostaOK : boolean;
  var
    OK : boolean;
    Tekst : string;
    ZDR_id : integer;
  begin
    Result := false;
    with dmOdjava do begin

      dmSQL.Query('select PRIJAVA_ID,DAT_ODH from PRIJAVA '+
                  'where PRIJAVA_ID='+FloatToStr(Prijava_id_odjavi), 'dbRecepc');
      if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('PRIJAVA_ID').AsInteger = Prijava_id_odjavi) then
        DatumOdjave := dmSQL.SQL.FieldByName('DAT_ODH').AsDateTime
      else
        DatumOdjave := Date;

      OK := KontrolaStoritevPrijave(Prijava_id_odjavi);
      if not OK then begin
        if Prevedi_prm then
          Tekst := NazivGosta_prijava(Prijava_id_odjavi)+PrevedenTekst(' nije platio odvojene dodatne usluge. Prekid obrade raèuna?')
        else
          Tekst := NazivGosta_prijava(Prijava_id_odjavi)+PrevedenTekst(' ima neplaèane posamiène storitve. Prekinitev?');

        if SporociloPotrdi_1(Tekst) then
          OK := false
        else
          OK := true;
      end;

      if OK then begin
        OK := KontrolaStoritev_ZDR_Prijave(dmOdjava.TekociObrat,Prijava_id_odjavi, ZDR_id);
        if not OK then begin
          if Prevedi_prm then
            Tekst := NazivGosta_prijava(Prijava_id_odjavi)+PrevedenTekst(' nije platio usluge ZDRAVSTVO. Prekid obrade raèuna?')
          else begin
            case ZDR_id of
              1 :  Tekst := NazivGosta_prijava(Prijava_id_odjavi)+PrevedenTekst(' ima nezakljuèene WELLNESS storitve. Prekinitev?');
              2 :  Tekst := NazivGosta_prijava(Prijava_id_odjavi)+PrevedenTekst(' ima nezakljuèene WELLNESS storitve. Prekinitev?');
              else Tekst := NazivGosta_prijava(Prijava_id_odjavi)+PrevedenTekst(' ima nezakljuèene ZDRAVSTVENE storitve. Prekinitev?');
            end;
          end;

          if SporociloPotrdi_1(Tekst) then
            OK := false
          else
            OK := true;
        end;
      end;

      Result := OK;

    end;
  end;

  function PodatkiOK : boolean;
  var
    I : integer;
    OK : boolean;
    Tekst, Prijave : string;
  begin
    Result := true;
    OK := true;
    Prijave := '';

    with dmOdjava do begin
      for I:=0 to SezPrijave.Count-1 do
        with TElPrijave(SezPrijave.Items[I]) do begin

          OK := Prijava_id_nosilec <> P_ID;

          if OK then begin
            if I>0 then
              Prijave := Prijave + ',';
            Prijave := Prijave + IntToStr(P_ID);
          end
          else
            Break;
        end;

      if not OK then begin
        if Prevedi_prm then
          Tekst := 'Biranje veè biranog gosta. Operacija nije dozvoljena!'
        else
          Tekst := 'Izbira istega gosta. Operacija ni izvedljiva!';
        SplosnaNapaka(Tekst);
      end
      else begin
        dmSQL.Query(KonvertSQL.Prevedi_SQL(
          'select PRIJAVA_ID from ( '+
          ' ( '+
          ' select distinct PRIJAVA_ID '+
          ' from RACUNI '+
          ' where HOTEL_PROST=0 '+
          '   and PRIJAVA_ID in ('+Prijave+') '+
          '   and STATUS<>3 '+
          ' union '+
          ' select distinct RACUN_PRIJAVE.PRIJAVA_ID '+
          ' from RACUNI,RACUN_PRIJAVE '+
          ' where RACUNI.RACUN_ID = RACUN_PRIJAVE.RACUN_ID(+) '+
          '   and RACUNI.HOTEL_PROST=0 '+
          '   and RACUNI.PRIJAVA_ID in ('+Prijave+') '+
          '   and RACUNI.STATUS<>3 '+
          ' union '+
          ' select distinct RACUN_PRIJAVE.PRIJAVA_ID '+
          ' from RACUNI,RACUN_PRIJAVE '+
          ' where RACUNI.RACUN_ID = RACUN_PRIJAVE.RACUN_ID(+) '+
          '   and RACUNI.HOTEL_PROST=0 '+
          '   and RACUN_PRIJAVE.PRIJAVA_ID in ('+Prijave+') '+
          '   and RACUNI.STATUS<>3 '+
          ' ) '+
          ' minus '+
          ' ( '+
          ' select PRIJAVA_ID from PRIJAVA where PRIJAVA_ID in ('+Prijave+') '+
          ' )) '), 'dbRecepc');

        OK := dmSQL.Prazno;

        if not OK then begin
          if Prevedi_prm then
            Tekst := 'Lista gostiju se ne slaže (provjeri nosioce raèuna in vezane goste). Operacija nije dozvoljena!'
          else
            Tekst := 'Nabor gostov ni ustrezen (preveri nosilce raèunov in povezane goste). Operacija ni izvedljiva!';
          SplosnaNapaka(Tekst);
        end;

      end;
    end;

    Result := OK;
  end;

  procedure OdjavaBrezRacuna;
  var
    OK : boolean;
    P_id,Stevilo : LongInt;
    G_id : double;
    Tekst : string;
    I,K : integer;
  begin
    Racun_id1_presif := 0;
    Racun_id2_presif := 0;
    Gost_id_presif := 0;

    dmOdjava.DatumUraObracuna := DatumZadnjegaObracuna(dmOdjava.TekociObrat);

    dmOdjava.OdjaviGosta := true;
    dmOdjava.OdjavaInPrenos := true;
    AktivirajGlavoRacuna;
    K := 0;
    OK := false;

    if IzbiraVecGostovIzListeOK then begin    { izbira veè prijavljenega gosta }

      with dmOdjava do begin

        if PisiMetra_prm AND StornoMetraKart_prm AND (not ReadOnly) then begin
          ListaGostovOdhod := TStringList.Create;
          ListaGostovOdhod.Clear;
        end;

        if assigned(SezPrijave) then begin  { veè gostov }

          if IzbranGostaIzListeOK(true,true) then begin    { izbira prijavljenega gosta }

            Prijava_id_nosilec := tblRacuni['PRIJAVA_ID'];

            if PodatkiOK then begin

              for I:=0 to SezPrijave.Count-1 do
                with TElPrijave(SezPrijave.Items[I]) do begin

                  Prijava_id_odjavi := P_ID;

                  if KontrolaGostaOK then
                    if ObdelajOdjavoInPrenos then
                      Inc(K);

                end;

              if Prevedi_prm then
                Tekst := PrevedenTekst('Odjava gosta i prenos troškova je završena! ')+#13#10#13#10+
                         PrevedenTekst('Broj odjavljenih gostiju: ')+IntToStr(K)+'  '
              else
                Tekst := PrevedenTekst('Postopek odjave gosta je zakljuèen! ')+#13#10#13#10+
                         PrevedenTekst('Število odjavljenih gostov: ')+IntToStr(K)+'  ';

              MessageDlg(Tekst,mtWarning,[mbOk],0);
            end;
          end;
        end

        else begin

          if KontrolaGostaOK then begin
            if PrijavaJeNosilec(Prijava_id_odjavi) then begin
              dmSQL.Query('select DISTINCT RACUN_ID from RACUNI where '+
                                 'HOTEL_PROST='+IntToStr(dmOdjava.Hotelski_prosti)+' and '+
                                 'PRIJAVA_ID='+IntToStr(Prijava_id_odjavi)+' and '+
                                 'STATUS<>3', 'dbRecepc');

              if not dmSQL.Prazno then begin
                Racun_id1_presif := dmSQL.SQL.FieldByName('RACUN_ID').AsInteger;

                dmSQL.SQL.Next;
                if (not dmSQL.Prazno) then
                  Racun_id2_presif := dmSQL.SQL.FieldByName('RACUN_ID').AsInteger
                else
                  Racun_id2_presif := Racun_id1_presif;

                if ImaPovezaneGoste(P_id,G_id, Stevilo) then begin
                  if Stevilo = 1 then begin
                    Prijava_id_nosilec := P_id;
                    Gost_id_presif := G_id;
                    OK := ObdelajOdjavoInPrenos;
                  end
                  else
                    OK := PoisciNosilcaNedPovezanimi;
                end
                else begin
                  Racun_id1_presif := 0;
                  Racun_id2_presif := 0;
                  Gost_id_presif := 0;
                  OK := PoisciNosilca;
                end;
              end
              else
                OK := PoisciNosilca;
            end

            else begin
              if PrijavaJePovezana(Prijava_id_odjavi) then begin
                dmSQL.Query('select PRIJAVA_ID from RACUNI where RACUN_ID='+IntToStr(sqlPovezane_prij['RACUN_ID']), 'dbRecepc');
                if not dmSQL.Prazno then begin
                  Prijava_id_nosilec := dmSQL.SQL.FieldByName('PRIJAVA_ID').AsInteger;
                  OK := ObdelajOdjavoInPrenos;
                end
                else
                  OK := PoisciNosilca;
              end
              else
                OK := PoisciNosilca;
            end;

            if OK then
              Inc(K);

            if Prevedi_prm then
              Tekst := PrevedenTekst('Odjava gosta i prenos troškova je završena! ')+#13#10#13#10+
                       PrevedenTekst('Broj odjavljenih gostiju: ')+IntToStr(K)+'  '
            else
              Tekst := PrevedenTekst('Postopek odjave gosta je zakljuèen! ')+#13#10#13#10+
                       PrevedenTekst('Število odjavljenih gostov: ')+IntToStr(K)+'  ';

            MessageDlg(Tekst,mtWarning,[mbOk],0);
          end;
        end;

        if PisiMetra_prm AND StornoMetraKart_prm AND (not ReadOnly) then
          ListaGostovOdhod.Free;

      end;
    end;

    dmOdjava.tblRacuni.Cancel;
    AktivirajMenu;
  end;

begin
  try
    if frmListaGostov = nil then begin
       frmListaGostov:=TfrmListaGostov.create(self);
       Prevedi_formo(11, frmListaGostov);
    end;

    OdjavaBrezRacuna;

  finally
    frmListaGostov.Free;
    frmListaGostov:=Nil;
  end;

  try
    if assigned(SezPrijave) then begin
      SezPrijave.Clear;
      SezPrijave.Free;
      SezPrijave:=NIL;
    end;
  except
  end;
end;

procedure TfrmOdjava.PostaviDostopPopustov;
begin
  if Bally_prm then begin
    dmSQL.Query('select Count(RACUN_ID) as CNT from RACUNI_PLACILA '+
                ' where nvl(CMP_GOST_ID,0) <> 0 '+
                  ' and RACUN_ID = '+IntToStr(dmOdjava.tblRacuniRACUN_ID.AsInteger) +
                  ' and RACUN_ZAP= '+IntToStr(dmOdjava.tblRacuniRACUN_ZAP.AsInteger), 'dbRecepc');
    if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('CNT').AsInteger > 0) then begin
      dmOdjava.tblRacuniPOPUST_ID_1.ReadOnly := true;
      dmOdjava.tblRacuniPROC_POPUST_1.ReadOnly := true;
      dmOdjava.tblRacuniZNESEK_POPUST_1.ReadOnly := true;
      dmOdjava.tblRacuniPOPUST_ID_2.ReadOnly := true;
      dmOdjava.tblRacuniPROC_POPUST_2.ReadOnly := true;
      dmOdjava.tblRacuniZNESEK_POPUST_2.ReadOnly := true;
      dmOdjava.tblRacuniPOPUST_ID_3.ReadOnly := true;
      dmOdjava.tblRacuniPROC_POPUST_3.ReadOnly := true;
      dmOdjava.tblRacuniZNESEK_POPUST_3.ReadOnly := true;
      dmOdjava.tblRacuniPOPUST_ID_4.ReadOnly := true;
      dmOdjava.tblRacuniPROC_POPUST_4.ReadOnly := true;
      dmOdjava.tblRacuniZNESEK_POPUST_4.ReadOnly := true;
    end
    else begin
      dmOdjava.tblRacuniPOPUST_ID_1.ReadOnly := false;
      dmOdjava.tblRacuniPROC_POPUST_1.ReadOnly := false;
      dmOdjava.tblRacuniZNESEK_POPUST_1.ReadOnly := false;
      dmOdjava.tblRacuniPOPUST_ID_2.ReadOnly := false;
      dmOdjava.tblRacuniPROC_POPUST_2.ReadOnly := false;
      dmOdjava.tblRacuniZNESEK_POPUST_2.ReadOnly := false;
      dmOdjava.tblRacuniPOPUST_ID_3.ReadOnly := false;
      dmOdjava.tblRacuniPROC_POPUST_3.ReadOnly := false;
      dmOdjava.tblRacuniZNESEK_POPUST_3.ReadOnly := false;
      dmOdjava.tblRacuniPOPUST_ID_4.ReadOnly := false;
      dmOdjava.tblRacuniPROC_POPUST_4.ReadOnly := false;
      dmOdjava.tblRacuniZNESEK_POPUST_4.ReadOnly := false;
    end;
  end
  else if SAVA_Tocka_prm then begin
    if ((dmOdjava.tblRacuniPopust_ID_1.AsInteger = PopustCRM_id_prm) OR
        (dmOdjava.tblRacuniPopust_ID_2.AsInteger = PopustCRM_id_prm) OR
        (dmOdjava.tblRacuniPopust_ID_3.AsInteger = PopustCRM_id_prm) OR
        (dmOdjava.tblRacuniPopust_ID_4.AsInteger = PopustCRM_id_prm)) then begin
      dmOdjava.tblRacuniPOPUST_ID_1.ReadOnly := true;
      dmOdjava.tblRacuniPROC_POPUST_1.ReadOnly := true;
      dmOdjava.tblRacuniZNESEK_POPUST_1.ReadOnly := true;
      dmOdjava.tblRacuniPOPUST_ID_2.ReadOnly := true;
      dmOdjava.tblRacuniPROC_POPUST_2.ReadOnly := true;
      dmOdjava.tblRacuniZNESEK_POPUST_2.ReadOnly := true;
      dmOdjava.tblRacuniPOPUST_ID_3.ReadOnly := true;
      dmOdjava.tblRacuniPROC_POPUST_3.ReadOnly := true;
      dmOdjava.tblRacuniZNESEK_POPUST_3.ReadOnly := true;
      dmOdjava.tblRacuniPOPUST_ID_4.ReadOnly := true;
      dmOdjava.tblRacuniPROC_POPUST_4.ReadOnly := true;
      dmOdjava.tblRacuniZNESEK_POPUST_4.ReadOnly := true;
    end
    else begin
      dmOdjava.tblRacuniPOPUST_ID_1.ReadOnly := false;
      dmOdjava.tblRacuniPROC_POPUST_1.ReadOnly := false;
      dmOdjava.tblRacuniZNESEK_POPUST_1.ReadOnly := false;
      dmOdjava.tblRacuniPOPUST_ID_2.ReadOnly := false;
      dmOdjava.tblRacuniPROC_POPUST_2.ReadOnly := false;
      dmOdjava.tblRacuniZNESEK_POPUST_2.ReadOnly := false;
      dmOdjava.tblRacuniPOPUST_ID_3.ReadOnly := false;
      dmOdjava.tblRacuniPROC_POPUST_3.ReadOnly := false;
      dmOdjava.tblRacuniZNESEK_POPUST_3.ReadOnly := false;
      dmOdjava.tblRacuniPOPUST_ID_4.ReadOnly := false;
      dmOdjava.tblRacuniPROC_POPUST_4.ReadOnly := false;
      dmOdjava.tblRacuniZNESEK_POPUST_4.ReadOnly := false;
    end;

  end;
end;

procedure TfrmOdjava.btnRacun_1Click(Sender: TObject);
begin
 { btnRacun_1.Caption := AnsiUpperCase(btnRacun_1.Caption);
  btnRacun_2.Caption := AnsiLowerCase(btnRacun_2.Caption); }

  if btnRacun_1.Down AND (dmOdjava.tblRacuniRACUN_ID.AsInteger=dmOdjava.StRacuna_1) then exit;


  with dmOdjava do begin
    if (dmOdjava.tblRacuniSTATUS.AsInteger = 0) AND
       (((tblRacuni['RACUN_ZAP'] = 0) AND (TipRacuna <> 0)) OR
        ((tblRacuni['RACUN_ZAP'] <> 0) AND (TipRacuna = 0))) then begin
      PostaviStatusInZaporedRacuna(0);
      Bookmark_2 := tblRacuni.Bookmark;
    end
    else
      tblRacuni.Post;

    btnRacun_1.Font.Style := [fsBold];
    btnRacun_2.Font.Style := [];
//    tblRacuni.Bookmark := Bookmark_1;
    LocateRacun(StRacuna_1);
    tblRacuni.Edit;

    if (dmOdjava.tblRacuniSTATUS.AsInteger = 0) AND
       (((tblRacuni['RACUN_ZAP'] = 0) AND (TipRacuna <> 0)) OR
        ((tblRacuni['RACUN_ZAP'] <> 0) AND (TipRacuna = 0))) then
      PostaviPodatkeRacuna
    else
      OdpriRacunStoritve;

    PreveriKoristi_CRM(false);
    IzracunajSkupajStoritve;
    IzracunajSkupajPlacila;
    PostaviSkupneVrednosti;
    PostaviDostopPopustov;
  end;
end;

procedure TfrmOdjava.btnRacun_2Click(Sender: TObject);
begin
 { btnRacun_1.Caption := AnsiLowerCase(btnRacun_1.Caption);
  btnRacun_2.Caption := AnsiUpperCase(btnRacun_2.Caption);  }

  if btnRacun_2.Down AND (dmOdjava.tblRacuniRACUN_ID.AsInteger=dmOdjava.StRacuna_2) then exit;

  with dmOdjava do begin
    if (dmOdjava.tblRacuniSTATUS.AsInteger = 0) AND
       (((tblRacuni['RACUN_ZAP'] = 0) AND (TipRacuna <> 0)) OR
        ((tblRacuni['RACUN_ZAP'] <> 0) AND (TipRacuna = 0))) then begin
      PostaviStatusInZaporedRacuna(0);
      Bookmark_1 := tblRacuni.Bookmark;
    end
    else
      tblRacuni.Post;

    btnRacun_1.Font.Style := [];
    btnRacun_2.Font.Style := [fsBold];
//    tblRacuni.Bookmark := Bookmark_2;
    LocateRacun(StRacuna_2);
    tblRacuni.Edit;

    if (dmOdjava.tblRacuniSTATUS.AsInteger = 0) AND
       (((tblRacuni['RACUN_ZAP'] = 0) AND (TipRacuna <> 0)) OR
        ((tblRacuni['RACUN_ZAP'] <> 0) AND (TipRacuna = 0))) then
      PostaviPodatkeRacuna
    else
      OdpriRacunStoritve;

    PreveriKoristi_CRM(false);
    IzracunajSkupajStoritve;
    IzracunajSkupajPlacila;
    PostaviSkupneVrednosti;
    PostaviDostopPopustov;
  end;
end;

procedure TfrmOdjava.Automatskaodjava;
var
  Prij,Rac : LongInt;
  Dolg : Double;
  Dvojni : boolean;
  ID_izpis : Integer;

  procedure DolociIzbiroIzpisa;
  var
    Tekst : string;
  begin
    if Prevedi_prm then
      Tekst := 'Izpis raèuna automatske odjave na štampaè?'
    else
      Tekst := 'Izpis raèunov samodejne odjave na tiskalnik?';

    if SporociloPotrdi(Tekst) then
      ID_izpis := 1
    else
      ID_izpis := 3;
  end;

  procedure ObdelajAutoOdjavoGosta;
  begin
    with dmOdjava do begin
      AutoOdjava := true;
      IzvediPreracun(false);
      tblRacuni.Insert;
      IzvediPreracun(true);
      tblRacuni['PRIJAVA_ID'] := Prij;
      DolociRacunNosilca(Prij, true);

      if TipRacuna = -1 then Exit;

      TipRacuna := 0;

      PostaviInVpisiRacunOK;

      IzracunajSkupajStoritve;
      IzracunajSkupajPlacila;
      PostaviSkupneVrednosti;
      AktivirajTeloRacuna;

      IzpisiInZakljuciRacun(Self, ID_izpis, false);
      if Deljeni then
        IzpisiInZakljuciRacun(Self, ID_izpis, false);
    end;
  end;

var
  Tekst : string;
begin
  if Prevedi_prm then
    Tekst := 'Potvrdi automatsko odjavo gostiju, koji su platili unapred?'
  else
    Tekst := 'Potrdi samodejno odjavo gostov, ki imajo predplaèila?';

  if SporociloPotrdi(Tekst) then begin
    with dmOdjava do begin
      sqlAutoOdjava.Close;
      sqlAutoOdjava.paramByName('Obrat').AsInteger:=dmOdjava.TekociObrat;
      sqlAutoOdjava.paramByName('Datum').AsDateTime:=Date;
      sqlAutoOdjava.Open;

      AutoOdjava := true;
      ID_izpis := 0;

      while not sqlAutoOdjava.EOF do begin

        Prij := sqlAutoOdjavaPRIJAVA_ID.AsInteger;
        Rac  := sqlAutoOdjavaRACUN_ID.AsInteger;
        Dolg := sqlAutoOdjavaDolg.AsFloat;
        Dvojni := false;

        sqlAutoOdjava.Next;
        if (not sqlAutoOdjava.EOF) AND
           (Prij=sqlAutoOdjavaPRIJAVA_ID.AsInteger) AND
           (Rac<>sqlAutoOdjavaRACUN_ID.AsInteger) then
          Dvojni := true
        else if not sqlAutoOdjava.EOF then
          sqlAutoOdjava.Prior;

        if ABS(Dolg)<0.01 {Dolg=0} then begin
          if ID_izpis=0 then
            DolociIzbiroIzpisa;

          ObdelajAutoOdjavoGosta;
        end;

        sqlAutoOdjava.Next;
      end;
      sqlAutoOdjava.Close;
    end;

    if ID_izpis=0 then begin
      if Prevedi_prm then
        Tekst := 'Lista gostiju za automatsku odjavu je prazan!'
      else
        Tekst := 'Spisek gostov za samodejno odjavo je prazen!';

      SplosnaNapaka(Tekst);
    end
    else begin
      if Prevedi_prm then
        Tekst := 'Automatska odjava gostov je završena!'
      else
        Tekst := 'Postopek samodejne odjave gostov je zakljuèen!';

      SplosnoSporocilo(Tekst);
    end;
  end;
end;

procedure TfrmOdjava.btnCloseClick(Sender: TObject);
begin
  if SestavaRacuna.Enabled then
    Close;
end;

procedure TfrmOdjava.btnEscapeClick(Sender: TObject);
begin
PrekinitevObdelave;
end;

procedure TfrmOdjava.Samodejnaodjavaagencij;
var
  Prij,Rac : LongInt;
  Dolg : Double;
  OK : boolean;
  ID_izpis : Integer;

  procedure DolociIzbiroIzpisa;
  var
    Tekst : string;
  begin
    if Prevedi_prm then
      Tekst := 'Izpis raèuna automatske odjave grupa na štampaè?'
    else
      Tekst := 'Izpis raèunov samodejne odjave agencij na tiskalnik?';

    if SporociloPotrdi(Tekst) then
      ID_izpis := 1
    else
      ID_izpis := 3;
  end;

  procedure PostaviPlacilo;
  var
    TipPalacila,Pozicija : Integer;
    Provizija : Double;
    Stavek,
    Znes_str,Prov_str : string;
  begin
    with dmOdjava do begin
      try
        {TipPalacila := Placilo_Voucher_prm;}
        TipPalacila := sqlAutoOdjAgencPLACILO_ID.AsInteger;
        Provizija := 0;

        Pozicija := NovaPozicija_plac(tblRacuni['RACUN_ID'],tblRacuni['RACUN_ZAP']);
        str(tblRacuniDOLG_RACUNA.AsFloat:13:2,Znes_str);
        str(Provizija:13:2,Prov_str);

        Stavek :=  'INSERT INTO RACUNI_PLACILA '+
                   '( RACUN_ID, RACUN_ZAP, POZICIJA, '+
                     'TIP_PLACILO_ID, PARTNER_ID, STEVILKA, '+
                     'ZNESEK, NETO_ZNESEK, PROVIZIJA, '+
                     'STATUS, DATUM_PLAC, OBRAT_ID, OSEBA_ID, '+
                     'DEVIZNI_ZNESEK, DEVIZNI_NETO_ZNESEK, VALUTA_ID, TECAJ ) '+
                   'VALUES ('+IntToStr(tblRacuni['RACUN_ID'])+','+
                              IntToStr(tblRacuni['RACUN_ZAP'])+','+
                              IntToStr(Pozicija)+','+
                              IntToStr(TipPalacila)+','+
                              IntToStr(tblRacuniPARTNER_ID.AsInteger)+','+    {StSkupine}
                              #39+sqlAutoOdjAgencDOKUMENT.AsString+#39+','+
                              Znes_str+','+
                              Znes_str+','+
                              Prov_str+','+
                              IntToStr(0)+','+
                              FormatSQLDateTime(Now)+','+
                              IntToStr(tblRacuni['OBRAT_ID'])+','+
                              IntToStr(TekocaOseba)+','+
                              Znes_str+','+
                              Znes_str+','+
                              IntToStr(VodilnaValuta_prm)+','+
                              IntToStr(1)+')';

        dmSQL.Exec(Stavek, 'dbRecepc');

        tblRacuni['TIP_PLACILO_ID'] := Placilo_Zavezanec(TipPalacila);

      except
        OK := true;
        ID_izpis := 9;
      end;
    end;
  end;

  procedure ObdelajAutoOdjavoAgencije;
  begin
    with dmOdjava do begin
      IzvediPreracun(false);
      tblRacuni.Insert;
      IzvediPreracun(true);
      tblRacuni['PRIJAVA_ID'] := Prij;
      DolociRacunNosilca(Prij, true);

      if TipRacuna = -1 then begin
        OK := true;
        ID_izpis := 9;
        Exit;
      end;

      TipRacuna := 0;

      ObdelajVsebinoRacuna(false, true);

      PostaviPlacilo;

      IzracunajSkupajStoritve;
      IzracunajSkupajPlacila;
      PostaviSkupneVrednosti;
      AktivirajTeloRacuna;

      IzpisiInZakljuciRacun(Self, ID_izpis, false);
      if Deljeni then
        IzpisiInZakljuciRacun(Self, ID_izpis, false);
    end;
  end;

var
  Tekst : string;
begin
  if Prevedi_prm then
    Tekst := 'Potvrdi automatsko odjavo agencijskih gostiju?'
  else
    Tekst := 'Potrdi samodejno odjavo agencijskih gostov?';

  if SporociloPotrdi(Tekst) then begin
    with dmOdjava do begin

      ID_izpis := 0;
      OK := false;

      repeat

        sqlAutoOdjAgenc.Close;
        sqlAutoOdjAgenc.paramByName('Obrat').AsInteger:=dmOdjava.TekociObrat;
        sqlAutoOdjAgenc.paramByName('Datum').AsDateTime:=Date;
        sqlAutoOdjAgenc.Open;

        if not sqlAutoOdjAgenc.EOF then begin

          Prij := sqlAutoOdjAgencPRIJAVA_ID.AsInteger;
          Rac  := sqlAutoOdjAgencRACUN_ID.AsInteger;

          if ID_izpis=0 then
            DolociIzbiroIzpisa;

          ObdelajAutoOdjavoAgencije;
        end
        else
          OK := true;

      until OK;

      sqlAutoOdjAgenc.Close;
    end;

    if ID_izpis=0 then begin
      if Prevedi_prm then
        Tekst := 'Spisek agencijskih gostov za samodejno odjavo je prazen!'
      else
        Tekst := 'Spisek agencijskih gostov za samodejno odjavo je prazen!';

      SplosnaNapaka(Tekst);
    end
    else if ID_izpis=9 then begin
      if Prevedi_prm then
        Tekst := 'Postopek samodejne odjave agencijskih gostov NI popolno zakljuèen!'
      else
        Tekst := 'Postopek samodejne odjave agencijskih gostov NI popolno zakljuèen!';

      SplosnaNapaka(Tekst);
    end
    else begin
      if Prevedi_prm then
        Tekst := 'Automatska odjava agencijskih gosti je završena!'
      else
        Tekst := 'Postopek samodejne odjave agencijskih gostov je zakljuèen!';

      SplosnoSporocilo(Tekst);
    end;
  end;
end;


procedure TfrmOdjava.dbDolgChange(Sender: TObject);
begin
  if dmOdjava.tblRacuniDOLG_RACUNA.AsFloat = 0 then
    DBdolg.Font.Color := clGreen
  else
    DBdolg.Font.Color := clRed;
end;

procedure TfrmOdjava.btnUpd_TGClick(Sender: TObject);
var
  sifra:integer;
  naziv:string;

  procedure PobrisiPopuste;
  begin
    with dmOdjava do begin
      if (tblRacuni['POPUST_ID_1'] <> Null) OR
         (tblRacuni['POPUST_ID_2'] <> Null) OR
         (tblRacuni['POPUST_ID_3'] <> Null) OR
         (tblRacuni['POPUST_ID_4'] <> Null) then begin

        tblRacuni['POPUST_ID_1'] := Null;
        tblRacuni['POPUST_ID_2'] := Null;
        tblRacuni['POPUST_ID_3'] := Null;
        tblRacuni['POPUST_ID_4'] := Null;

        tblRacuni['PROC_POPUST_1'] := Null;
        tblRacuni['PROC_POPUST_2'] := Null;
        tblRacuni['PROC_POPUST_3'] := Null;
        tblRacuni['PROC_POPUST_4'] := Null;
      end;

      if (Recepcija_prm='HIT') {OR (Recepcija_prm='CATEZ')} then begin
        tblRacuni['POPUST_ID_1'] := Null;
        KontrolirajPopustTipaGosta;
      end;
    end;
  end;

var
  Tekst : string;
  OK : boolean;
begin
  { sprememba tipa gosta }
  if (btnUpd_TG.Enabled) AND (dmOdjava.Hotelski_prosti <> 2) then
    with dmOdjava do begin
      if TG_TP_popust_prm=1 then
        OK := ListaTipovProgramov(0,0, sifra, naziv)
      else
        OK := ListaTipovGosta(tblRacuniOBRAT_ID.AsInteger,0, sifra, naziv);

      if OK then begin
        if Prevedi_prm then
          Tekst := 'Potvrdi promjenu tipa gosta?'
        else
          Tekst := 'Potrdi spremembo tipa gosta?';

        if TG_TP_popust_prm=1 then
          Tekst := 'Potrdi spremembo tipa programa?';

        if SporociloPotrdi(Tekst) then begin

          { spremeni nosilca }
          SpremeniTG_prijave(tblRacuniPRIJAVA_ID.AsInteger,Sifra,Sifra);

          { spremeni povezane prijave }
          sqlPovezane_prij.Close;
          sqlPovezane_prij.SQL.Clear;
          sqlPovezane_prij.SQL.Add('select RACUN_ID, PRIJAVA_ID, PRISTOP_ZAP, STATUS ' +
                                   'from RACUN_PRIJAVE ' +
                                   'where RACUN_ID = ' + IntToStr(StRacuna_1) +
                                    ' AND STATUS<>3');
          sqlPovezane_prij.Open;

          while not sqlPovezane_prij.EOF do begin

            SpremeniTG_prijave(sqlPovezane_prij['PRIJAVA_ID'],Sifra,Sifra);

            sqlPovezane_prij.Next;
          end;
          sqlPovezane_prij.Close;

          PobrisiPopuste;
          DolociZnesekSkupajRacuna;

          if Recepcija_prm='KRKA_ZDR' then begin
            wtblPopusti.Close;
            wtblPopusti.SQL.Text := tblP_tip.SQL.Text;
            wtblPopusti.paramByName('TipG').AsInteger:=tblRacuniTipGosta.AsInteger;
            wtblPopusti.paramByName('Obrat').AsInteger:=tblRacuniOBRAT_ID.AsInteger;
            wtblPopusti.Open;
          end;

        end;
      end;
    end;
end;

procedure TfrmOdjava.btnUpd_SGClick(Sender: TObject);
var
  sifra,naziv:string;
  Tekst : string;
begin
  { sprememba statusa gosta }
  if (btnUpd_SG.Enabled) AND (dmOdjava.Hotelski_prosti <> 2) then
    with dmOdjava do
      if ListaStatusGosta(sifra, naziv) then begin
        if Prevedi_prm then
          Tekst := 'Potrdi promjenu statusa gosta?'
        else
          Tekst := 'Potrdi spremembo statusa gosta?';

        if SporociloPotrdi(Tekst) then begin
          dmSQL.Exec('update GOST set STALNOST='+#39+Sifra+#39+
                     ' where GOST_ID='+FloatToStr(tblRacuniGOST_ID.Value), 'dbRecepc');
          DolociZnesekSkupajRacuna;
        end;
      end;
end;

function TfrmOdjava.OpombaRacuna_OK : boolean;

  function DatumRezervacije : TDateTime;
  begin
    Result := Date;
    with dmOdjava do begin
      try
        dmSQL.Query('select REZERV_DOLOCILA.DATUM_KON '+
                    'from REZERV_DOLOCILA,PRIJAVA '+
                    'where REZERV_DOLOCILA.REZERVACIJA_ID = PRIJAVA.REZERVACIJA_ID '+
                     ' and REZERV_DOLOCILA.DOLOCILO_ID = PRIJAVA.POSTAVKA_ID '+
                     ' and PRIJAVA.PRIJAVA_ID = '+IntToStr(tblRacuniPRIJAVA_ID.AsInteger) +
                     ' and PRIJAVA.OBRAT_ID = '+IntToStr(tblRacuniOBRAT_ID.AsInteger), 'dbRecepc');
        if not dmSQL.Prazno then
          Result := dmSQL.SQL.FieldByName('DATUM_KON').AsDateTime;
      except
      end;
    end;
  end;

  function PredcasniOdhod : boolean;
  begin
    Result := false;

    if (dmOdjava.TipRacuna = 0) AND (dmOdjava.Hotelski_prosti = 0) AND
       ( (Int(dmOdjava.tblRacuniDATUM_RACUNA.AsDateTime) < Int(dmOdjava.tblRacuniDATUM_DO.AsDateTime)) OR
         (Int(dmOdjava.tblRacuniDATUM_RACUNA.AsDateTime) < DatumRezervacije) ) then
      Result := true;
  end;

begin
  Result := true;

  if (Recepcija_prm = 'PALACE') AND (not ReadOnly) AND
     (dmOdjava.tblRacuniOPOMBA.AsString = '') AND PredcasniOdhod then begin
    Result := false;
    Label23.Caption := PrevedenTekst('Opomba raèuna ob predèasnem odhodu');
  end;

  if (Recepcija_prm = 'BLED_GHT') AND (not ReadOnly) AND
     (dmOdjava.tblRacuniOPOMBA.AsString = '') AND dmOdjava.JeReprezentanca then begin
    Result := false;
    Label23.Caption := PrevedenTekst('Opomba raèuna - opis reprezentance');
  end;

end;

procedure TfrmOdjava.OdpriOpombo;
begin
  if PrenosOpombeRac_prm AND (dmOdjava.tblRacuniOPOMBA.AsString = '') AND (not ReadOnly) then begin

    if (dmOdjava.tblRacuniOpombaGosta.AsString <> '') then
      dmOdjava.tblRacuniOPOMBA.AsString := dmOdjava.tblRacuniOpombaGosta.AsString

    else if ((not PrenosOpombeRez_prm) AND (dmOdjava.StRezerv<>0)) then begin
      dmSQL.Query('select OPOMBA from REZERV_DOLOCILA '+
                  ' where REZERVACIJA_ID='+IntToStr(dmOdjava.StRezerv)+
                    ' and DOLOCILO_ID='+IntToStr(dmOdjava.StDolocila), 'dbRecepc');
      if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('OPOMBA').AsString<>'') then
        dmOdjava.tblRacuniOPOMBA.AsString := dmSQL.SQL.FieldByName('OPOMBA').AsString;

    end;
  end;

  pnlOpomba.Top := GPGumbi.Height + pnlGlava.Height + 5;  //  160;
  pnlOpomba.Left := OpisR_D.Left + 20;
  pnlOpomba.Visible := true;
  ActiveControl := edOpomba;
end;

procedure TfrmOdjava.btnOpombaClick(Sender: TObject);
begin
  V_mirovanje := false;
  if Prevedi_prm then
    Label23.Caption := PrevedenTekst('Napomena raèuna')
  else
    Label23.Caption := PrevedenTekst('Opomba raèuna');
  OdpriOpombo;
end;

procedure TfrmOdjava.edOpombaExit(Sender: TObject);
begin
  pnlOpomba.Visible := false;
  ActiveControl := grdStoritev;

  {if V_mirovanje then
    SproziMirovanje;}
end;

procedure TfrmOdjava.Spremembaplacila;
var
  Racun,Zapored : LongInt;
begin
  {if wfrmRacuni.IzberiRacun(2, Racun,Zapored,Hotelski_prosti) then begin}
  with dmOdjava do begin

    if IzberiRacun(5, Racun,Zapored,Hotelski_prosti) then begin

      if (Hotelski_prosti=2) AND (not PrivilegijOK) then begin
        SplosnaNapaka('Za spremembo plaèila nimate dovoljenja!');
        Exit;
      end;

//      tblRacuni.Refresh;
      OdpriRacun(Racun,0,Zapored);

      if tblRacuni.Locate('RACUN_ID;RACUN_ZAP',
                          VarArrayOf([Racun,Zapored]),[]) then begin

        StornoPlacila := true;

        PreveriKoristi_CRM(true);

        {tblRacuni.Refresh;}
        IzracunajSkupajStoritve;
        IzracunajSkupajPlacila;
        tblRacuni.Locate('RACUN_ID;RACUN_ZAP',VarArrayOf([Racun,Zapored]),[]);

        OrgZavezanec := tblRacuniTIP_PLACILO_ID.AsInteger;
        OrgCRM_placilo := PlaciloRacuna_CRM(tblRacuniRACUN_ID.AsInteger, tblRacuniRACUN_ZAP.AsInteger);
        OrgStatus := tblRacuniSTATUS.AsInteger;
        ReadOnly := true;
        ImeGosta_1 := tblRacuniImeGosta.Value;
        PreveriDevizniRacun;

        {StSkupine := tblRacuniPARTNER_ID.AsInteger;}
        ObnoviPodatkeNosilcaPlacila;
        {if NosilecKreditor_prm AND (StSkupine<>0) then
          PostaviPodatkeNosilcaPlacila;}

        StRacuna_1 := tblRacuni['RACUN_ID'];
        StRacuna_2 := 0;
        StRacuna_zap := tblRacuni['RACUN_ZAP'];
        Bookmark_1 := tblRacuni.Bookmark;
        Bookmark_2 := tblRacuni.Bookmark;

        AktivirajTeloRacuna;
        OsveziZaporednostRacuna(Self);

        if tblRacuniSTATUS.AsInteger = 4 then begin  {iz mirovanja}
          ReadOnly := false;
          dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                           'PONOVNA OBDEL. RAÈ-MIR  - R:'+
                           IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                           IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                           ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                           ' - '  +ImeGosta_1);

          tblRacuni.Edit;
        end
        else begin
          ReadOnly := true;
          dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                           'SPREMEMBA OBDELANEGA RAÈUNA - R:'+
                           IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                           IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                           ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                           ' - '  +ImeGosta_1);
          tblRacuni.Edit;

          if Fiskal_prm OR FiskalDLL_prm then begin
            dmOdjava.tblRacuniPOPUST_ID_1.ReadOnly := true;
            dmOdjava.tblRacuniPOPUST_ID_2.ReadOnly := true;
            dmOdjava.tblRacuniPOPUST_ID_3.ReadOnly := true;
            dmOdjava.tblRacuniPOPUST_ID_4.ReadOnly := true;
            dmOdjava.tblRacuniPROC_POPUST_1.ReadOnly := true;
            dmOdjava.tblRacuniPROC_POPUST_2.ReadOnly := true;
            dmOdjava.tblRacuniPROC_POPUST_3.ReadOnly := true;
            dmOdjava.tblRacuniPROC_POPUST_4.ReadOnly := true;
            dmOdjava.tblRacuniZNESEK_POPUST_1.ReadOnly := true;
            dmOdjava.tblRacuniZNESEK_POPUST_2.ReadOnly := true;
            dmOdjava.tblRacuniZNESEK_POPUST_3.ReadOnly := true;
            dmOdjava.tblRacuniZNESEK_POPUST_4.ReadOnly := true;
          end;
        end;
        if tblRacuniGOST_ID.AsFloat<>0 then
          dmKronologija.gdpr_gost(TekocaOseba, tblRacuniGOST_ID.AsFloat, 1, 'HIS', c_gdrp_racun_obdelava+' '+
                                  IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+IntToStr(tblRacuniRACUN_ZAP.AsInteger))
        else
          dmKronologija.gdpr_racun(TekocaOseba, tblRacuniRACUN_ID.AsInteger, 1, 'HIS', c_gdrp_racun_obdelava);


      end;
    end;
  end;
end;

procedure TfrmOdjava.KontrolirajChipKart;
var
  Tekst, NazivStor : string;
  Kol,Cena,Vred : Double;
  Params : array[0..0] of Variant;
  Cen_AI : Integer;

  procedure VpisiStoritev(Sifra : integer);
  var
    Pozic : Integer;
    cena_str,cenaVLT_str, kol_str,proc_str : string;
    Tarifa, Valuta : integer;
    Procent, Cena_VLT : Double;
    R_id,R_zap : LongInt;
  begin
    with dmOdjava,dmStor_Cenik do begin
      PodajTarifoInProcentStoritve(Dodatne,Sifra, Tarifa, Procent);

      { postavitev ustrezne devizne cene }
      if DeviznaCena AND (Cena <> 0) AND (Valuta_id_osn <> 0) then begin
        Cena_VLT := Devizna_Cena(Cena,Valuta_id_osn);
        Valuta := Valuta_id_osn;
      end
      else begin
        Cena_VLT := 0;
        Valuta := VodilnaValuta_prm;
      end;

      Cen_AI := 0;

      str(Cena:16:5,cena_str);
      str(Cena_VLT:16:5,cenaVLT_str);
      str(Kol:13:2,kol_str);
      str(Procent:13:2,proc_str);

      Pozic := NovaPozicija(tblRacuniRACUN_ID.AsInteger,tblRacuniRACUN_ZAP.AsInteger);

      dmSQL.Exec('insert into RACUN_STORITVE '+
                 '(RACUN_ID,RACUN_ZAP,POZICIJA,VRSTA_STORITVE,STORITEV_ID,CENA_SIT,CENA_VLT,KOLICINA,VALUTA_ID,OBRAT_ID,STR_MESTO_ID,STATUS,TARIFA_ID,DAVEK_PROC,'+
                  'CENIK_AI,VEZA_ID,DRZAVA_ID,TIP_GOST_ID,TIP_PROGRAM_ID,TIP_PK_ID,OBLIKA_STORITVE,IZPIS_DANE,PRIJAVA_ID) '+
                 'values ('+IntToStr(tblRacuniRACUN_ID.AsInteger)+','+
                            IntToStr(tblRacuniRACUN_ZAP.AsInteger)+','+
                            IntToStr(Pozic)+','+
                            IntToStr(Dodatne)+','+
                            IntToStr(Sifra)+','+
                            cena_str+','+cenaVLT_str+','+
                            kol_str+','+
                            IntToStr(Valuta)+','+
                            IntToStr(tblRacuniOBRAT_ID.AsInteger)+','+
                            IntToStr(tblRacuniOBRAT_ID.AsInteger)+','+
                            '99'+','+
                            IntToStr(Tarifa)+','+
                            proc_str+','+
                            IntToStr(Cen_AI)+','+
                            IntToStr(0)+','+
                            IntToStr(tblRacuniDrzava.AsInteger)+','+
                            IntToStr(tblRacuniTipGosta.AsInteger)+','+
                            IntToStr(tblRacuniTipPrograma.AsInteger)+','+
                            IntToStr(tblRacuniProdajniKanal.AsInteger)+','+
                            IntToStr(0)+','+
                            IntToStr(0)+','+
                            IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+')', 'dbRecepc');
                            {IntToStr(tblRacuniSTATUS.AsInteger)+')', 'dbRecepc');}

      if tblRacuniSTATUS.AsInteger = 4 then begin  {mirovanja}
        R_id  := tblRacuniRACUN_ID.AsInteger;
        R_zap := tblRacuniRACUN_ZAP.AsInteger;
      end
      else begin
        R_id  := 0;
        R_zap := 0;
      end;

      VpisiStoritevPrijavi(Dodatne,Sifra,0, Kol, Cena, R_id,R_zap, tblRacuniOBRAT_ID.AsInteger);

      dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                       'VPIS ' + NazivStor + ' V RAÈUN    - R:'+
                       IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                       IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                       ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                       ' - '  +ImeGosta_1);

      OsveziStoritveInZneske;
    end;
  end;

  procedure PreveriStoritev(Sifra : integer);
  var
    dmSQL1:TdmSql;
  begin
    dmSQL1:=TdmSql.Create(nil);
    with dmOdjava do
      try
        if Recepcija_prm='CATEZ' then
          dmSQL1.Query('select sum(KOLICINA) KOL, sum(KOLICINA*CENA_SIT) VRED '+
                      'from RACUN_STORITVE '+
                      'where RACUN_ID='+IntToStr(tblRacuniRACUN_ID.AsInteger) +
                       {' and RACUN_ZAP='+IntToStr(tblRacuniRACUN_ZAP.AsInteger) +}
                       ' and VRSTA_STORITVE=5 '+
                       ' and STORITEV_ID='+IntToStr(Sifra), 'dbRecepc')
        else begin
          Params[0] := tblRacuniRACUN_ID.AsInteger;
          dmSQL1.QueryPrm('select sum(KOLICINA) KOL, sum(KOLICINA*CENA_SIT) VRED '+
                      'from PREMESTITEV '+
                      'where VRSTA_STORITVE=5 '+
                       ' and STORITEV_ID='+IntToStr(Sifra) +
                       {' and NAC_OBR_STORITEV='+IntToStr(Hotelski_prosti) +}
                      '  and PRIJAVA_ID in '+
                           '(select prijava_id from racun_prijave where racun_id=:RacId'+
                            ' union '+
                            'select distinct prijava_id from racuni where racun_id=:RacId)','DBRECEPC',Params);
//                           '(select prijava_id from racun_prijave where racun_id='+IntToStr(tblRacuniRACUN_ID.AsInteger)+
//                            ' union '+
//                            'select distinct prijava_id from racuni where racun_id='+IntToStr(tblRacuniRACUN_ID.AsInteger)+')','DBRECEPC',Params);
        end;

        if (not dmSQL1.Prazno) AND
           ((dmSQL1.SQL.FieldByName('KOL').AsFloat<>0) OR (dmSQL1.SQL.FieldByName('VRED').AsFloat<>0)) then begin

          NazivStor := NazivStoritve(5,Sifra);

          if (dmSQL1.SQL.FieldByName('KOL').AsFloat>0) AND (dmSQL1.SQL.FieldByName('VRED').AsFloat>0) then begin
            if Prevedi_prm then
              Tekst := 'Gost ima kniženo "' + NazivStor + '". Jeli kartica vraèena?'
            else
              Tekst := 'Gost ima poknjiženo "' + NazivStor + '". Je kartica vrnjena?';

            if SporociloPotrdi(Tekst) then begin

              Kol := - dmSQL1.SQL.FieldByName('KOL').AsFloat;
              Vred := - dmSQL1.SQL.FieldByName('VRED').AsFloat;
              Cena := Vred / Kol;

              if Prevedi_prm then
                Tekst := PrevedenTekst('Program èe zapisat protiknižbo. ( ')+
                         FloatToStr(Kol)+' * '+FloatToStr(Cena)+' = '+FloatToStr(Vred)+
                         PrevedenTekst(' )  POTVRDI! ')
              else
                Tekst := PrevedenTekst('Program bo zapisal protiknjižbo. ( ')+
                         FloatToStr(Kol)+' * '+FloatToStr(Cena)+' = '+FloatToStr(Vred)+
                         PrevedenTekst(' )  POTRDI! ');

              if SporociloPotrdi_1(Tekst) then
                VpisiStoritev(Sifra);
            end;
          end
          else begin
            if Prevedi_prm then
              Tekst := '  Pozor "' + NazivStor + '" ! '
            else
              Tekst := '  Pozor "' + NazivStor + '" !  ';

            SplosnaNapaka(Tekst);
          end;
        end;
      except
      end;
    dmSQL1.Free;
//    dmSQL1:=Nil;
  end;

begin
  with dmOdjava do begin

    if (SifChipKart_prm<>0) AND (Hotelski_prosti < 2) AND (tblRacuniSTATUS.AsInteger = 0) {AND (TipRacuna = 0)} then
      PreveriStoritev(SifChipKart_prm);

    if (SifChipKart2_prm<>0) AND (Hotelski_prosti < 2) AND (tblRacuniSTATUS.AsInteger = 0) {AND (TipRacuna = 0)} then
      PreveriStoritev(SifChipKart2_prm);

    if (SifKavcija1_prm<>0) AND (Hotelski_prosti < 2) AND (tblRacuniSTATUS.AsInteger = 0) {AND (TipRacuna = 0)} then
      PreveriStoritev(SifKavcija1_prm);

    if (SifKavcija2_prm<>0) AND (Hotelski_prosti < 2) AND (tblRacuniSTATUS.AsInteger = 0) {AND (TipRacuna = 0)} then
      PreveriStoritev(SifKavcija2_prm);

  end;
end;

// Igor 26.11.2013 >>
procedure TfrmOdjava.KontrolirajKopalniPlasc;
var
  Tekst : string;
  Kol,Cena,Vred : Double;
  Params : array[0..0] of Variant;
  Cen_AI : Integer;

  procedure VpisiStoritev;
  var
    Pozic : Integer;
    cena_str,cenaVLT_str, kol_str,proc_str : string;
    Tarifa, Valuta : integer;
    Procent, Cena_VLT : Double;
    R_id,R_zap : LongInt;
  begin
    with dmOdjava,dmStor_Cenik do begin
      PodajTarifoInProcentStoritve(Dodatne,SifKopalniPlasc_prm, Tarifa, Procent);

      { postavitev ustrezne devizne cene }
      if DeviznaCena AND (Cena <> 0) AND (Valuta_id_osn <> 0) then begin
        Cena_VLT := Devizna_Cena(Cena,Valuta_id_osn);
        Valuta := Valuta_id_osn;
      end
      else begin
        Cena_VLT := 0;
        Valuta := VodilnaValuta_prm;
      end;

      Cen_AI := 0;

      str(Cena:16:5,cena_str);
      str(Cena_VLT:16:5,cenaVLT_str);
      str(Kol:13:2,kol_str);
      str(Procent:13:2,proc_str);

      Pozic := NovaPozicija(tblRacuniRACUN_ID.AsInteger,tblRacuniRACUN_ZAP.AsInteger);

      dmSQL.Exec('insert into RACUN_STORITVE '+
                 '(RACUN_ID,RACUN_ZAP,POZICIJA,VRSTA_STORITVE,STORITEV_ID,CENA_SIT,CENA_VLT,KOLICINA,VALUTA_ID,OBRAT_ID,STR_MESTO_ID,STATUS,TARIFA_ID,DAVEK_PROC,'+
                  'CENIK_AI,VEZA_ID,DRZAVA_ID,TIP_GOST_ID,TIP_PROGRAM_ID,TIP_PK_ID,OBLIKA_STORITVE,IZPIS_DANE,PRIJAVA_ID) '+
                 'values ('+IntToStr(tblRacuniRACUN_ID.AsInteger)+','+
                            IntToStr(tblRacuniRACUN_ZAP.AsInteger)+','+
                            IntToStr(Pozic)+','+
                            IntToStr(Dodatne)+','+
                            IntToStr(SifKopalniPlasc_prm)+','+
                            cena_str+','+cenaVLT_str+','+
                            kol_str+','+
                            IntToStr(Valuta)+','+
                            IntToStr(tblRacuniOBRAT_ID.AsInteger)+','+
                            IntToStr(tblRacuniOBRAT_ID.AsInteger)+','+
                            '99'+','+
                            IntToStr(Tarifa)+','+
                            proc_str+','+
                            IntToStr(Cen_AI)+','+
                            IntToStr(0)+','+
                            IntToStr(tblRacuniDrzava.AsInteger)+','+
                            IntToStr(tblRacuniTipGosta.AsInteger)+','+
                            IntToStr(tblRacuniTipPrograma.AsInteger)+','+
                            IntToStr(tblRacuniProdajniKanal.AsInteger)+','+
                            IntToStr(0)+','+
                            IntToStr(0)+','+
                            IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+')', 'dbRecepc');
                            {IntToStr(tblRacuniSTATUS.AsInteger)+')', 'dbRecepc');}

      if tblRacuniSTATUS.AsInteger = 4 then begin  {mirovanja}
        R_id  := tblRacuniRACUN_ID.AsInteger;
        R_zap := tblRacuniRACUN_ZAP.AsInteger;
      end
      else begin
        R_id  := 0;
        R_zap := 0;
      end;

      VpisiStoritevPrijavi(Dodatne,SifKopalniPlasc_prm,0, Kol, Cena, R_id,R_zap, tblRacuniOBRAT_ID.AsInteger);

      dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                       'VPIS KOPALNI PLAŠÈ V RAÈUN    - R:'+
                       IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                       IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                       ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                       ' - '  +ImeGosta_1);

      OsveziStoritveInZneske;
    end;
  end;

begin
  with dmOdjava do
    if (SifKopalniPlasc_prm<>0) AND (Hotelski_prosti < 2) AND (tblRacuniSTATUS.AsInteger = 0) {AND (TipRacuna = 0)} then begin
      try
        if Recepcija_prm='CATEZ' then
          dmSQL.Query('select sum(KOLICINA) KOL, sum(KOLICINA*CENA_SIT) VRED '+
                      'from RACUN_STORITVE '+
                      'where RACUN_ID='+IntToStr(tblRacuniRACUN_ID.AsInteger) +
                       {' and RACUN_ZAP='+IntToStr(tblRacuniRACUN_ZAP.AsInteger) +}
                       ' and VRSTA_STORITVE=5 '+
                       ' and STORITEV_ID='+IntToStr(SifKopalniPlasc_prm) , 'dbRecepc')
        else begin
          Params[0] := tblRacuniRACUN_ID.AsInteger;
          dmSQL.QueryPrm('select sum(KOLICINA) KOL, sum(KOLICINA*CENA_SIT) VRED '+
                      'from PREMESTITEV '+
                      'where VRSTA_STORITVE=5 '+
                       ' and STORITEV_ID='+IntToStr(SifKopalniPlasc_prm) +
                       {' and NAC_OBR_STORITEV='+IntToStr(Hotelski_prosti) +}
                      '  and PRIJAVA_ID in '+
                           '(select prijava_id from racun_prijave where racun_id=:RacId'+
                            ' union '+
                            'select distinct prijava_id from racuni where racun_id=:RacId)','DBRECEPC',Params);
//                           '(select prijava_id from racun_prijave where racun_id='+IntToStr(tblRacuniRACUN_ID.AsInteger)+
//                            ' union '+
//                            'select distinct prijava_id from racuni where racun_id='+IntToStr(tblRacuniRACUN_ID.AsInteger)+')','DBRECEPC',Params);
        end;

        if (not dmSQL.Prazno) AND
           ((dmSQL.SQL.FieldByName('KOL').AsFloat<>0) OR (dmSQL.SQL.FieldByName('VRED').AsFloat<>0)) then begin
          if (dmSQL.SQL.FieldByName('KOL').AsFloat>0) AND (dmSQL.SQL.FieldByName('VRED').AsFloat>0) then begin
            if Prevedi_prm then
              Tekst := 'Gost ima kniženo KOPALNI PLAŠÈ. Jeli vraèen?'
            else
              Tekst := 'Gost ima poknjižen KOPALNI PLAŠÈ. Ali je vrnjen?';

            if SporociloPotrdi(Tekst) then begin

              Kol := - dmSQL.SQL.FieldByName('KOL').AsFloat;
              Vred := - dmSQL.SQL.FieldByName('VRED').AsFloat;
              Cena := Vred / Kol;

              if Prevedi_prm then
                Tekst := PrevedenTekst('Program èe zapiste protiknižbo. ( ')+
                         FloatToStr(Kol)+' * '+FloatToStr(Cena)+' = '+FloatToStr(Vred)+
                         PrevedenTekst(' )  POTVRDI! ')
              else
                Tekst := PrevedenTekst('Program bo zapisal protiknjižbo. ( ')+
                         FloatToStr(Kol)+' * '+FloatToStr(Cena)+' = '+FloatToStr(Vred)+
                         PrevedenTekst(' )  POTRDI! ');

              if SporociloPotrdi_1(Tekst) then
                VpisiStoritev;
            end;
          end
          else begin
            if Prevedi_prm then
              Tekst := '  Pozor KOPALNI PLAŠÈ !  '
            else
              Tekst := '  Pozor KOPALNI PLAŠÈ !  ';

            SplosnaNapaka(Tekst);
          end;
        end;
      except
      end;
    end;
end;
// Igor 26.11.2013 <<

function TfrmOdjava.ObstajaInObdelajRacunToReta : boolean;
var
  Tekst : string;
begin
  Result := false;

  if FiskalDLL_prm AND FiskalSI_prm then
    dmSQL.Query('select DOKUMENT_ID, RACUN_ID from RACUNI '+
                ' where STATUS in (1,2) '+
                  ' and DATUM_RACUNA>='+FormatSQLDate(Date-3)+
                  ' and FISKALIZACIJA = 1 '+
                  ' and F_PODPIS is null '+
                  ' and OBRAT_ID = '+IntToStr(dmOdjava.TekociObrat), 'dbRecepc')
  else if FiskalDLL_prm then
    dmSQL.Query('select DOKUMENT_ID, RACUN_ID from RACUNI '+
                ' where STATUS=1 '+
                  ' and FISKALIZACIJA = 1 '+
                  ' and F_OZNAKA_DU is null '+
                  ' and OBRAT_ID = '+IntToStr(dmOdjava.TekociObrat), 'dbRecepc')
  else
    dmSQL.Query('select DOKUMENT_ID, RACUN_ID from RACUNI '+
                ' where STATUS=1 '+
                  ' and OBRAT_ID = '+IntToStr(dmOdjava.TekociObrat), 'dbRecepc');

  if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('RACUN_ID').AsInteger<>0) then begin
   if FiskalSI_prm then
     Tekst := 'Obstaja seznam raèunov, ki nimajo oznake za fiskalizacijo! Prikaži?'
   else
     Tekst := 'Postoji liska raèuna, koji nimaju oznake, da su izštampani na Reta štampaèu! Prikaz?';


    if MessageDlg(PrevedenTekst(Tekst),mtWarning,[mbYes,mbNo],0)=mrYes then begin
      actOPrenosraunovRETA1.Execute;
      Result := true;
    end;
  end;
end;

procedure TfrmOdjava.PomocZneskovniPopust(Iti : byte);
var
  P_id : Integer;
  Proc, Znesek : Double;
begin
  with dmOdjava do begin
    case Iti of
      1 : if tblRacuni['POPUST_ID_1'] = Null then exit;
      2 : if tblRacuni['POPUST_ID_2'] = Null then exit;
      3 : if tblRacuni['POPUST_ID_3'] = Null then exit;
      4 : if tblRacuni['POPUST_ID_4'] = Null then exit;
    end;

    case Iti of
      1 : begin
            P_id := tblRacuniPOPUST_ID_1.AsInteger;
            Proc := tblRacuniPROC_POPUST_1.AsFloat;
          end;
      2 : begin
            P_id := tblRacuniPOPUST_ID_2.AsInteger;
            Proc := tblRacuniPROC_POPUST_2.AsFloat;
          end;
      3 : begin
            P_id := tblRacuniPOPUST_ID_3.AsInteger;
            Proc := tblRacuniPROC_POPUST_3.AsFloat;
          end;
      4 : begin
            P_id := tblRacuniPOPUST_ID_4.AsInteger;
            Proc := tblRacuniPROC_POPUST_4.AsFloat;
          end;
    end;

    try
      if frmZnekPopust = nil then begin
        frmZnekPopust:=TfrmZnekPopust.create(self);
        Prevedi_formo(18, frmZnekPopust);
      end;

      if frmZnekPopust.IzracunajZneskovniPopust(P_id, Proc, Znesek) then begin
        case Iti of
          1 : tblRacuniZNESEK_POPUST_1.AsFloat := Znesek;
          2 : tblRacuniZNESEK_POPUST_2.AsFloat := Znesek;
          3 : tblRacuniZNESEK_POPUST_3.AsFloat := Znesek;
          4 : tblRacuniZNESEK_POPUST_4.AsFloat := Znesek;
        end;

      end;
    finally
      frmZnekPopust.Free;
      frmZnekPopust:=Nil;
    end;

  end;
end;

// Igor 22.08.2013 >>
function TfrmOdjava.OpombaStornoJeOK : boolean;
begin
  dmOdjava.OpombaStorno := '';

  if DnevniStornoOpomba_prm then
    Result := frmOpomba.ShowModal = mrOK
  else
    Result := true;
end;
// Igor 22.08.2013 <<

procedure TfrmOdjava.DnevniStorno_ProtiKnjizba(Rac_id, Rac_zap, Rac_NewZap : LongInt);
var
  R_id_save, R1_id_save, R2_id_save, R_zap_save : integer;
  R_S_id : LongInt;
  Dokum_id, F_STEVILKA_RACUNA, VRSTA : integer;
  Fiskalizacija : boolean;
  D_S_id : String;
  Sedaj : TDateTime;
  Tekst : string;
begin
// Igor 07.06.2013 >> ok
//  if FiskalDLL_prm then
    with dmOdjava do begin

      R_id_save := Rac_id;
      R_zap_save := Rac_zap;
      R1_id_save := StRacuna_1;
      R2_id_save := StRacuna_2;


      R_S_id := NovaSifra('RACUN_ID');

      F_STEVILKA_RACUNA := 0;
      if tblRacuniVRSTA.AsInteger=1 then
        VRSTA := 0
      else
        VRSTA := tblRacuniVRSTA.AsInteger;


      if Fiskal_StevilcenjeDOB_prm then begin
        Dokum_id := dmAI_Rac.NovaSifra_Obrat(dmOdjava.TekociObrat,VRSTA,'RACUN_DOKUM_ID');
        if (VRSTA=3) then
          D_S_id := 'D'+IntToStr(Dokum_id)
        else if (VRSTA=2) then
          D_S_id := 'F'+IntToStr(Dokum_id)
        else
          D_S_id := IntToStr(Dokum_id);
      end
      else begin
        if DobavnicaJeFakt_prm AND (tblRacuniTIP_PLACILO_ID.AsInteger = 1) then
          D_S_id := 'F'+IntToStr(dmAI_Rac.NovaSifra_Obrat(dmOdjava.TekociObrat,2,'RACUN_DOKUM_ID'))
        else begin
          Dokum_id := dmAI_Rac.NovaSifra_Obrat(dmOdjava.TekociObrat,VRSTA,'RACUN_DOKUM_ID');
          D_S_id := IntToStr(Dokum_id);
        end;
      end;

//      if DobavnicaJeFakt_prm AND (tblRacuniTIP_PLACILO_ID.AsInteger = 1) then
//        D_S_id := 'F'+IntToStr(dmAI_Rac.NovaSifra_Obrat(dmOdjava.TekociObrat,2,'RACUN_DOKUM_ID'))
//      else begin
//        Dokum_id := dmAI_Rac.NovaSifra_Obrat(dmOdjava.TekociObrat,VRSTA,'RACUN_DOKUM_ID');
//        if Fiskal_StevilcenjeDOB_prm AND (VRSTA=3) then
//          D_S_id := 'D'+IntToStr(Dokum_id)
//        else
//          D_S_id := IntToStr(Dokum_id);
//      end;

      if FiskalDLL_prm then begin
        if (tblRacuniF_STEVILKA_RACUNA.AsInteger<>0) then
          F_STEVILKA_RACUNA := Dokum_id;

        Fiskalizacija := (tblRacuniFISKALIZACIJA.AsInteger = 1) AND (dmOdjava.tblRacuniF_PODPIS.AsString<>'');

      end;

      Sedaj := Now;

      if MSSql then
        dmSQL.Exec('insert into RACUNI (RACUN_ID, RACUN_ZAP, HOTEL_PROST, STATUS, PRIJAVA_ID, GOST_ID, OBRAT_ID, OSEBA_ID, '+
                                       'DATUM_OD, DATUM_DO, DATUM_OD_IZP, DATUM_DO_IZP, DATUM_RACUNA, DATUM_DDV, '+
                                       'POPUST_ID_1, PROC_POPUST_1, VR_PROC_POPUST_1, ZNESEK_POPUST_1, '+
                                       'POPUST_ID_2, PROC_POPUST_2, VR_PROC_POPUST_2, ZNESEK_POPUST_2, '+
                                       'POPUST_ID_3, PROC_POPUST_3, VR_PROC_POPUST_3, ZNESEK_POPUST_3, '+
                                       'POPUST_ID_4, PROC_POPUST_4, VR_PROC_POPUST_4, ZNESEK_POPUST_4, '+
                                       'VRED_DAJATEV, STARI_DOLG, DOLG_RACUNA, ZNESEK_RACUNA, '+
                                       'TIP_PLACILO_ID, PARTNER_ID, NAZIV_GOST, DAVCNASTEVILKA, '+
                                       'NAZIV_PARTNER, NASLOV_PARTNER, KRAJ_PARTNER, F_STATUS, F_VEZA, SKUPINA_ID, TUJA_SIFRA, '+
                                       'OPOMBA, DOKUMENT_ID, DAVCNAST, NOSILEC_ID, VRSTA, ROK_PLACILA, PROSTOR_ID, JEZIK_SK, VRSTA_PROMETA_ID, CRM_ID, CMP_TOCKE, '+
                                       'F_POS_ID, F_POSLOVNI_PROSTOR_ID, F_STEVILKA_RACUNA, FISKALIZACIJA, STORNO_RACUN_ID, STORNO_RACUN_ZAP ) '+
                                       '(select '+IntToStr(R_S_id)+', RACUN_ZAP, HOTEL_PROST, 3, '+
                                              'PRIJAVA_ID, GOST_ID, OBRAT_ID, '+IntToStr(dmOdjava.TekocaOseba)+', '+
                                              'DATUM_OD, DATUM_DO, DATUM_OD_IZP, DATUM_DO_IZP, '+FormatSQLDateTime(Sedaj)+', '+FormatSQLDateTime(Sedaj)+', '+
                                              'POPUST_ID_1, PROC_POPUST_1, -VR_PROC_POPUST_1, -ZNESEK_POPUST_1, '+
                                              'POPUST_ID_2, PROC_POPUST_2, -VR_PROC_POPUST_2, -ZNESEK_POPUST_2, '+
                                              'POPUST_ID_3, PROC_POPUST_3, -VR_PROC_POPUST_3, -ZNESEK_POPUST_3, '+
                                              'POPUST_ID_4, PROC_POPUST_4, -VR_PROC_POPUST_4, -ZNESEK_POPUST_4, '+
                                              '-VRED_DAJATEV, STARI_DOLG, DOLG_RACUNA, -ZNESEK_RACUNA, '+
                                              'TIP_PLACILO_ID, PARTNER_ID, NAZIV_GOST, DAVCNASTEVILKA, '+
                                              'NAZIV_PARTNER, NASLOV_PARTNER, KRAJ_PARTNER, F_STATUS, F_VEZA, SKUPINA_ID, TUJA_SIFRA, '+
                                              #39+Copy('Storno raèun po raèunu: '+IntToStr(Rac_id)+'/'+IntToStr(Rac_zap)+OpombaStorno,1,150)+#39+', '+
                                              #39+D_S_id+#39+', DAVCNAST, NOSILEC_ID, VRSTA, '+
                                              'ROK_PLACILA, PROSTOR_ID, JEZIK_SK, VRSTA_PROMETA_ID, CRM_ID, -CMP_TOCKE, '+
                                              'F_POS_ID, F_POSLOVNI_PROSTOR_ID, '+IntToStr(F_STEVILKA_RACUNA)+', FISKALIZACIJA, '+IntToStr(Rac_id)+', '+IntToStr(Rac_NewZap{Rac_zap})+
                                       ' from RACUNI where RACUN_ID='+IntToStr(Rac_id)+
                                                     ' and RACUN_ZAP='+IntToStr(Rac_zap)+')', 'dbRecepc')
      else
        dmSQL.Exec('insert into RACUNI (RACUN_ID, RACUN_ZAP, HOTEL_PROST, STATUS, PRIJAVA_ID, GOST_ID, OBRAT_ID, OSEBA_ID, '+
                                       'DATUM_OD, DATUM_DO, DATUM_OD_IZP, DATUM_DO_IZP, DATUM_RACUNA, DATUM_DDV, '+
                                       'POPUST_ID_1, PROC_POPUST_1, VR_PROC_POPUST_1, ZNESEK_POPUST_1, '+
                                       'POPUST_ID_2, PROC_POPUST_2, VR_PROC_POPUST_2, ZNESEK_POPUST_2, '+
                                       'POPUST_ID_3, PROC_POPUST_3, VR_PROC_POPUST_3, ZNESEK_POPUST_3, '+
                                       'POPUST_ID_4, PROC_POPUST_4, VR_PROC_POPUST_4, ZNESEK_POPUST_4, '+
                                       'VRED_DAJATEV, STARI_DOLG, DOLG_RACUNA, ZNESEK_RACUNA, '+
                                       'TIP_PLACILO_ID, PARTNER_ID, NAZIV_GOST, DAVCNASTEVILKA, '+
                                       'NAZIV_PARTNER, NASLOV_PARTNER, KRAJ_PARTNER, F_STATUS, F_VEZA, SKUPINA_ID, TUJA_SIFRA, '+
                                       'OPOMBA, DOKUMENT_ID, DAVCNAST, NOSILEC_ID, VRSTA, ROK_PLACILA, PROSTOR_ID, JEZIK_SK, VRSTA_PROMETA_ID, CRM_ID, CMP_TOCKE, '+
                                       'F_POS_ID, F_POSLOVNI_PROSTOR_ID, F_STEVILKA_RACUNA, FISKALIZACIJA, STORNO_RACUN_ID, STORNO_RACUN_ZAP, '+
                                       'N_ZNESEK, N_PLACILO, N_DATUMURA) '+
                                       '(select '+IntToStr(R_S_id)+', RACUN_ZAP, HOTEL_PROST, 3, '+
                                              'PRIJAVA_ID, GOST_ID, OBRAT_ID, '+IntToStr(dmOdjava.TekocaOseba)+', '+
                                              'DATUM_OD, DATUM_DO, DATUM_OD_IZP, DATUM_DO_IZP, '+FormatSQLDateTime(Sedaj)+', '+FormatSQLDateTime(Sedaj)+', '+
                                              'POPUST_ID_1, PROC_POPUST_1, -VR_PROC_POPUST_1, -ZNESEK_POPUST_1, '+
                                              'POPUST_ID_2, PROC_POPUST_2, -VR_PROC_POPUST_2, -ZNESEK_POPUST_2, '+
                                              'POPUST_ID_3, PROC_POPUST_3, -VR_PROC_POPUST_3, -ZNESEK_POPUST_3, '+
                                              'POPUST_ID_4, PROC_POPUST_4, -VR_PROC_POPUST_4, -ZNESEK_POPUST_4, '+
                                              '-VRED_DAJATEV, STARI_DOLG, DOLG_RACUNA, -ZNESEK_RACUNA, '+
                                              'TIP_PLACILO_ID, PARTNER_ID, NAZIV_GOST, DAVCNASTEVILKA, '+
                                              'NAZIV_PARTNER, NASLOV_PARTNER, KRAJ_PARTNER, F_STATUS, F_VEZA, SKUPINA_ID, TUJA_SIFRA, '+
                                              #39+Copy('Storno raèun po raèunu: '+IntToStr(Rac_id)+'/'+IntToStr(Rac_zap)+OpombaStorno,1,150)+#39+', '+
                                              #39+D_S_id+#39+', DAVCNAST, NOSILEC_ID, VRSTA, '+
                                              'ROK_PLACILA, PROSTOR_ID, JEZIK_SK, VRSTA_PROMETA_ID, CRM_ID, -CMP_TOCKE, '+
                                              'F_POS_ID, F_POSLOVNI_PROSTOR_ID, '+IntToStr(F_STEVILKA_RACUNA)+', FISKALIZACIJA, '+IntToStr(Rac_id)+', '+IntToStr(Rac_NewZap{Rac_zap})+', '+
                                              '-N_ZNESEK, N_PLACILO, '+FormatSQLDateTime(Sedaj)+
                                       ' from RACUNI where RACUN_ID='+IntToStr(Rac_id)+
                                                     ' and RACUN_ZAP='+IntToStr(Rac_zap)+')', 'dbRecepc');




      dmSQL.Exec('insert into RACUNI_PLACILA ( RACUN_ID, RACUN_ZAP, POZICIJA, TIP_PLACILO_ID, '+
                                              'PARTNER_ID, STEVILKA, ZNESEK, NETO_ZNESEK, PROVIZIJA, '+
                                              'STATUS, DATUM_PLAC, OBRAT_ID, OSEBA_ID, REZERVACIJA_ID, POGODBA_ID, '+
                                              'DEVIZNI_ZNESEK, VALUTA_ID, DATUM_UPDATE, STEVILKA_RACUNA_EMA, '+
                                              'F_STATUS, F_VEZA, DEVIZNI_NETO_ZNESEK, PREJEMEK, RCP_PLACILO_ID, TECAJ, VRSTA_REKLAME, STR_MESTO, LIKVIDATOR, STAT_NALOG, '+
                                              'ZNESEK_1, CMP_GOST_ID, CMP_GOST_NAZIV, CMP_VR_AWARD, CMP_TOCKE, RACUN_AVANSI_ID, PRIZE_ID, '+
                                              'TB_1, TB_2, TB_3, TB_DN_R, TB_DN_D, TB_D1, TB_D2, TB_UNOVCITEV) '+
                                            '(select '+IntToStr(R_S_id)+', RACUN_ZAP, POZICIJA, TIP_PLACILO_ID, '+
                                                    'PARTNER_ID, STEVILKA,-ZNESEK, -NETO_ZNESEK, PROVIZIJA, '+
                                                    '3, '+FormatSQLDateTime(Sedaj)+', OBRAT_ID, '+IntToStr(dmOdjava.TekocaOseba)+', REZERVACIJA_ID, POGODBA_ID, '+
                                                    '-DEVIZNI_ZNESEK, VALUTA_ID, DATUM_UPDATE, STEVILKA_RACUNA_EMA, '+
                                                    'F_STATUS, F_VEZA, -DEVIZNI_NETO_ZNESEK, PREJEMEK, RCP_PLACILO_ID, TECAJ, VRSTA_REKLAME, STR_MESTO, LIKVIDATOR, STAT_NALOG, '+
                                                    '-ZNESEK_1, CMP_GOST_ID, CMP_GOST_NAZIV, -CMP_VR_AWARD, -CMP_TOCKE, RACUN_AVANSI_ID, PRIZE_ID, '+
                                                    'TB_1, TB_2, TB_3, TB_DN_R, TB_DN_D, TB_D1, TB_D2, TB_UNOVCITEV '+
                                             ' from RACUNI_PLACILA where RACUN_ID='+IntToStr(Rac_id)+
                                                                   ' and RACUN_ZAP='+IntToStr(Rac_zap)+')', 'dbRecepc');


      dmSQL.Exec('insert into RACUN_STORITVE ( RACUN_ID, RACUN_ZAP, POZICIJA, VRSTA_STORITVE, STORITEV_ID, '+
                                              'CENA_SIT, CENA_VLT, CENA_ORG, KOLICINA, VALUTA_ID, CENA_TAKSE, OBRAT_ID, '+
                                              'STATUS, TIP_PLACILO_ID, TARIFA_ID, DAVEK_PROC, VREDNOST_POPUSTA, KORISTI_CRM, HK_RACUN_ID, OBLIKA_STORITVE, '+
                                              'CENIK_AI, DATUM, IZPIS_DANE, VEZA_ID,DRZAVA_ID,TIP_GOST_ID,TIP_PROGRAM_ID,TIP_PK_ID,PRIJAVA_ID, STR_MESTO_ID, BON_ID ) '+
                                            '(select '+IntToStr(R_S_id)+', RACUN_ZAP, POZICIJA, VRSTA_STORITVE, STORITEV_ID, '+
                                                    'CENA_SIT, CENA_VLT, CENA_ORG, -KOLICINA, VALUTA_ID, CENA_TAKSE, OBRAT_ID, '+
                                                    '3, TIP_PLACILO_ID, TARIFA_ID, DAVEK_PROC, -VREDNOST_POPUSTA, -KORISTI_CRM, HK_RACUN_ID, OBLIKA_STORITVE, '+
                                                    'CENIK_AI, DATUM, IZPIS_DANE, VEZA_ID,DRZAVA_ID,TIP_GOST_ID,TIP_PROGRAM_ID,TIP_PK_ID,PRIJAVA_ID, STR_MESTO_ID, BON_ID '+
                                             ' from RACUN_STORITVE where RACUN_ID='+IntToStr(Rac_id)+
                                                                   ' and RACUN_ZAP='+IntToStr(Rac_zap)+')', 'dbRecepc');



      dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                       'DNEVNI STORNO RAÈUNA - R:'+
                       IntToStr(Rac_id)+'/'+
                       IntToStr(Rac_zap)+
                       ' PROTIKNJIŽBA - R:'+IntToStr(R_S_id)+
                       ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                       ' - '  +ImeGosta_1);

      tblRacuni.Cancel;
      OdpriRacun(R_S_id,0,Rac_zap);
      if tblRacuni.Locate('RACUN_ID;RACUN_ZAP',
                          VarArrayOf([R_S_id,Rac_zap]),[]) then begin

        StRacuna_1 := tblRacuni['RACUN_ID'];
        StRacuna_2 := 0;
        StRacuna_zap := tblRacuni['RACUN_ZAP'];

        // FISKALIZACIJA
        if FiskalDLL_prm AND Fiskalizacija then begin

          if IzpisFiskalDLL_Racun_OK then begin
            dmOdjava.tblRacuni_stor.DisableControls;
            if Racun_Ozek_prm AND (tblRacuni['HOTEL_PROST']=2) then
              frmOpraviTiskanje.TiskajOzekTiskalnik(tblRacuniRACUN_ID.AsInteger,tblRacuniRACUN_ZAP.AsInteger);
            KreirajInObdelajIzpisRacuna(StRacuna_1,StRacuna_2, 3);
            dmOdjava.tblRacuni_stor.EnableControls;
          end;
        end
        else if DnevniStornoIzpis_prm then begin

          dmOdjava.tblRacuni_stor.DisableControls;
          if Racun_IT_prm then
            ObdelajIzpisRacuna_IT(StRacuna_1,StRacuna_2)
          else if Racun_Ozek_prm AND (tblRacuni['HOTEL_PROST']=2) then begin
            frmOpraviTiskanje.TiskajOzekTiskalnik(tblRacuniRACUN_ID.AsInteger,tblRacuniRACUN_ZAP.AsInteger);
            KreirajInObdelajIzpisRacuna(StRacuna_1,StRacuna_2, 3);
          end
          else
            KreirajInObdelajIzpisRacuna(StRacuna_1,StRacuna_2, 3);
          dmOdjava.tblRacuni_stor.EnableControls;
        end;
      end;

      if E_Racun_prm then begin
        dmSQL.Exec('update RACUNI set STATUS=1 '+
                   ' where RACUN_ID='+IntToStr(R_S_id)+
                     ' and RACUN_ZAP='+IntToStr(Rac_zap), 'dbRecepc');
        dmSQL.Exec('update RACUNI set STATUS=3 '+
                   ' where RACUN_ID='+IntToStr(R_S_id)+
                     ' and RACUN_ZAP='+IntToStr(Rac_zap), 'dbRecepc');
      end;


      tblRacuni.Cancel;
      OdpriRacun(R1_id_save,R2_id_save,R_zap_save);
      tblRacuni.Locate('RACUN_ID;RACUN_ZAP',VarArrayOf([R_id_save,R_zap_save]),[]);

      StRacuna_1 := R1_id_save;
      StRacuna_2 := R2_id_save;
      StRacuna_zap := R_zap_save;

    end;
end;

procedure TfrmOdjava.Storno_ProtiKnjizba(Rac_id, Rac_zap : LongInt);
var
  R_S_id, R_M_id : LongInt;
  D_S_id, D_M_id : String;
  Dokum_id, F_STEVILKA_RACUNA, VRSTA : integer;
  Fiskalizacija : boolean;
  VrAvans_str,Faktor_str : string;
  VrAvans,Faktor : Double;
  Sedaj : TDateTime;
  F_STATUS, F_VEZA : string;
  Tekst : string;

  function Stavek_Pogoji_PrenosPlacil : string;
  begin
    Result := ' (DATUM_UPDATE is not NULL and (REZERVACIJA_ID is not NULL OR POGODBA_ID is not NULL)) ';
//    Result := ' (REZERVACIJA_ID is not NULL OR POGODBA_ID is not NULL) ';

    if TB_prm OR
       (DarilniBonDLL_prm AND DBonVarnostnaKoda_prm AND (DBonVarnostnaKodaModel_prm=0)) then begin

      Result := ' ( ' + Result;

      if TB_prm then
        Result := Result +
                  ' OR ( COALESCE(STEVILKA,'''') <> '''' AND REZERVACIJA_ID is not NULL AND TIP_PLACILO_ID in ('+IntToStr(PlaciloTB_prm)+','+IntToStr(PlaciloTB21_prm)+')) ';

      if DarilniBonDLL_prm AND DBonVarnostnaKoda_prm AND (DBonVarnostnaKodaModel_prm=0) then
        Result := Result +
                  ' OR ( COALESCE(STEVILKA,'''') <> '''' AND TIP_PLACILO_ID in (select TIP_PLACILO_ID from PLACILO where METODA=5) ) ';


       Result := Result + ' ) ';
    end;

  end;

begin
  with dmOdjava do begin


// Igor 19.06. >>
    if ((FiskalDLL_prm AND FiskalSI_prm) OR Furs_Fiskal) AND
       ((tblRacuniFISKALIZACIJA.AsInteger = 1) AND (dmOdjava.tblRacuniF_PODPIS.AsString<>'')) then begin
      if not KontrolaFisk(dmOdjava.TekociObrat) then begin
        SplosnaNapaka(PrevedenTekst('Operacija je prekinjena'));
        Exit;
      end;
    end;
// Igor 19.06. <<

// Kontrola, ali je raèun že zajet v fakturi
    F_STATUS := '';
    F_VEZA := '';
    try
      dmSQL.Query('select F_STATUS, F_VEZA from RACUNI where RACUN_ID='+IntToStr(Rac_id)+
                                                       ' and RACUN_ZAP='+IntToStr(Rac_zap), 'dbRecepc');

      if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('F_STATUS').AsString='') then begin
        F_STATUS := 'P';
        F_VEZA := 'STORNO';

        dmSQL.Exec('update RACUNI set F_STATUS = '+ #39+F_STATUS+#39 +
                                   ', F_VEZA = '+ #39+F_VEZA+#39 +
                                   ', DAVCNASTEVILKA = 99 '+
                   ' where RACUN_ID='+IntToStr(Rac_id)+
                     ' and RACUN_ZAP='+IntToStr(Rac_zap), 'dbRecepc');
      end
      else begin
        if StornoZakljuceneFakture_prm then begin
          Tekst := PrevedenTekst('Raèun ') + IntToStr(Rac_id) + ' je že zajet v fakturo št.: '+ dmSQL.SQL.FieldByName('F_VEZA').AsString +'    '+#13+#13+
                   PrevedenTekst('Storniranje zakljuèenga raèun ni dovoljeno?');

          MessageDlg(Tekst, mtWarning,[mbOk],0);
          Exit;
        end
        else begin

          Tekst := PrevedenTekst('Raèun ') + IntToStr(Rac_id) + ' je že zajet v fakturo št.: '+ dmSQL.SQL.FieldByName('F_VEZA').AsString +'    '+#13+#13+
                   PrevedenTekst('Ali resnièno storniram zakljuèen raèun ?');

          if MessageDlg(Tekst, mtWarning, [mbYes,mbNo],0) <> mrYes then begin
            SplosnaNapaka(PrevedenTekst('Operacije je prekinjena'));
            Exit;
          end;

          dmSQL.Exec('update RACUNI set DAVCNASTEVILKA = 99 '+
                     ' where RACUN_ID='+IntToStr(Rac_id)+
                       ' and RACUN_ZAP='+IntToStr(Rac_zap), 'dbRecepc');

        end;
      end;

    except
    end;
//

    R_S_id := NovaSifra('RACUN_ID');
    R_M_id := NovaSifra('RACUN_ID');


    F_STEVILKA_RACUNA := 0;
    if tblRacuniVRSTA.AsInteger=1 then
      VRSTA := 0
    else
      VRSTA := tblRacuniVRSTA.AsInteger;

    if Fiskal_StevilcenjeDOB_prm then begin
      Dokum_id := dmAI_Rac.NovaSifra_Obrat(dmOdjava.TekociObrat,VRSTA,'RACUN_DOKUM_ID');
      if (VRSTA=3) then
        D_S_id := 'D'+IntToStr(Dokum_id)
      else if (VRSTA=2) then
        D_S_id := 'F'+IntToStr(Dokum_id)
      else
        D_S_id := IntToStr(Dokum_id);
    end
    else begin
      if DobavnicaJeFakt_prm AND (tblRacuniTIP_PLACILO_ID.AsInteger = 1) then
        D_S_id := 'F'+IntToStr(dmAI_Rac.NovaSifra_Obrat(dmOdjava.TekociObrat,2,'RACUN_DOKUM_ID'))
      else begin
        Dokum_id := dmAI_Rac.NovaSifra_Obrat(dmOdjava.TekociObrat,VRSTA,'RACUN_DOKUM_ID');
        D_S_id := IntToStr(Dokum_id);
      end;
    end;


// Igor 19.06. >>
//    if DobavnicaJeFakt_prm AND (tblRacuniTIP_PLACILO_ID.AsInteger = 1) then
//      D_S_id := 'F'+IntToStr(dmAI_Rac.NovaSifra_Obrat(dmOdjava.TekociObrat,2,'RACUN_DOKUM_ID'))
//    else begin
//      Dokum_id := dmAI_Rac.NovaSifra_Obrat(dmOdjava.TekociObrat,VRSTA,'RACUN_DOKUM_ID');
//      if Fiskal_StevilcenjeDOB_prm AND (VRSTA=3) then
//        D_S_id := 'D'+IntToStr(Dokum_id)
//      else
//        D_S_id := IntToStr(Dokum_id);
//    end;

    if FiskalDLL_prm OR ((tblRacuniFISKALIZACIJA.AsInteger = 1) AND (dmOdjava.tblRacuniF_PODPIS.AsString<>'')) then begin
      if (tblRacuniF_STEVILKA_RACUNA.AsInteger<>0) then
        F_STEVILKA_RACUNA := Dokum_id;

      Fiskalizacija := (tblRacuniFISKALIZACIJA.AsInteger = 1) AND (dmOdjava.tblRacuniF_PODPIS.AsString<>'');

    end;
// Igor 19.06. <<

    Sedaj := Now;

    VrAvans := 0;
    try
      dmSQL.Query('select sum(ZNESEK) as VR '+
                  ' from RACUNI_PLACILA where RACUN_ID='+IntToStr(Rac_id)+
                                        ' and RACUN_ZAP='+IntToStr(Rac_zap)+
                                    //    ' and DATUM_UPDATE is not NULL '+
                                        ' and ' + Stavek_Pogoji_PrenosPlacil , 'dbRecepc');
                                    //    ' and (REZERVACIJA_ID is not NULL OR POGODBA_ID is not NULL)', 'dbRecepc');

      if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('VR').AsFloat<>0) then begin
        VrAvans := dmSQL.SQL.FieldByName('VR').AsFloat;

        if PrenosEuro_prm AND (VodilnaValuta_prm=SifraEuro) AND
           (not Je_v_EvroObdobju(tblRacuniOBRAT_ID.AsInteger,tblRacuniDATUM_RACUNA.Value)) then
          VrAvans := VrAvans / 239.64;

      end;
    except
    end;

    str(VrAvans:13:2,VrAvans_str);

    Faktor := 1;
    if PrenosEuro_prm AND (VodilnaValuta_prm=SifraEuro) AND
       (not Je_v_EvroObdobju(tblRacuniOBRAT_ID.AsInteger,tblRacuniDATUM_RACUNA.Value)) then begin

  //-----------------------  SIT --> EUR  --------------------------------

      Faktor := 239.64;
      str(Faktor:13:2,Faktor_str);


      if MSSql then
        dmSQL.Exec('insert into RACUNI (RACUN_ID, RACUN_ZAP, HOTEL_PROST, STATUS, PRIJAVA_ID, GOST_ID, OBRAT_ID, OSEBA_ID, '+
                                       'DATUM_OD, DATUM_DO, DATUM_OD_IZP, DATUM_DO_IZP, DATUM_RACUNA, DATUM_DDV, '+
                                       'POPUST_ID_1, PROC_POPUST_1, VR_PROC_POPUST_1, ZNESEK_POPUST_1, '+
                                       'POPUST_ID_2, PROC_POPUST_2, VR_PROC_POPUST_2, ZNESEK_POPUST_2, '+
                                       'POPUST_ID_3, PROC_POPUST_3, VR_PROC_POPUST_3, ZNESEK_POPUST_3, '+
                                       'POPUST_ID_4, PROC_POPUST_4, VR_PROC_POPUST_4, ZNESEK_POPUST_4, '+
                                       'VRED_DAJATEV, STARI_DOLG, DOLG_RACUNA, ZNESEK_RACUNA, '+
                                       'TIP_PLACILO_ID, PARTNER_ID, NAZIV_GOST, DAVCNASTEVILKA, '+
                                       'NAZIV_PARTNER, NASLOV_PARTNER, KRAJ_PARTNER, F_STATUS, F_VEZA, SKUPINA_ID, TUJA_SIFRA, '+
                                       'OPOMBA, DOKUMENT_ID, DAVCNAST, NOSILEC_ID, VRSTA, ROK_PLACILA, PROSTOR_ID, JEZIK_SK, VRSTA_PROMETA_ID, CRM_ID, CMP_TOCKE, CRM_DELITEV_TOCK, '+
                                       'F_POS_ID, F_POSLOVNI_PROSTOR_ID, F_STEVILKA_RACUNA, FISKALIZACIJA, STORNO_RACUN_ID, STORNO_RACUN_ZAP ) '+
                                       '(select '+IntToStr(R_S_id)+', RACUN_ZAP, HOTEL_PROST, 2, '+
                                              'PRIJAVA_ID, GOST_ID, OBRAT_ID, '+IntToStr(dmOdjava.TekocaOseba)+', '+
                                              'DATUM_OD, DATUM_DO, DATUM_OD_IZP, DATUM_DO_IZP, '+FormatSQLDateTime(Sedaj)+', '+FormatSQLDateTime(Sedaj)+', '+
                                              'POPUST_ID_1, PROC_POPUST_1, -VR_PROC_POPUST_1/'+Faktor_str+', -ZNESEK_POPUST_1/'+Faktor_str+', '+
                                              'POPUST_ID_2, PROC_POPUST_2, -VR_PROC_POPUST_2/'+Faktor_str+', -ZNESEK_POPUST_2/'+Faktor_str+', '+
                                              'POPUST_ID_3, PROC_POPUST_3, -VR_PROC_POPUST_3/'+Faktor_str+', -ZNESEK_POPUST_3/'+Faktor_str+', '+
                                              'POPUST_ID_4, PROC_POPUST_4, -VR_PROC_POPUST_4/'+Faktor_str+', -ZNESEK_POPUST_4/'+Faktor_str+', '+
                                              '-VRED_DAJATEV/'+Faktor_str+', STARI_DOLG/'+Faktor_str+', DOLG_RACUNA/'+Faktor_str+', -ZNESEK_RACUNA/'+Faktor_str+', '+
                                              'TIP_PLACILO_ID, PARTNER_ID, NAZIV_GOST, DAVCNASTEVILKA, '+
                                              'NAZIV_PARTNER, NASLOV_PARTNER, KRAJ_PARTNER, '+#39+F_STATUS+#39+', '+#39+F_VEZA+#39+', SKUPINA_ID, TUJA_SIFRA, '+
                                              #39+Copy('Storno raèun po raèunu: '+IntToStr(Rac_id)+'/'+IntToStr(Rac_zap)+OpombaStorno,1,150)+#39+', '+
                                              #39+D_S_id+#39+', DAVCNAST, NOSILEC_ID, VRSTA, '+
                                              'ROK_PLACILA, PROSTOR_ID, JEZIK_SK, VRSTA_PROMETA_ID, CRM_ID, -CMP_TOCKE, CRM_DELITEV_TOCK, '+
                                              'F_POS_ID, F_POSLOVNI_PROSTOR_ID, '+IntToStr(F_STEVILKA_RACUNA)+', FISKALIZACIJA, '+IntToStr(Rac_id)+', '+IntToStr(Rac_zap)+
                                       ' from RACUNI where RACUN_ID='+IntToStr(Rac_id)+
                                                     ' and RACUN_ZAP='+IntToStr(Rac_zap)+')', 'dbRecepc')
      else
        dmSQL.Exec('insert into RACUNI (RACUN_ID, RACUN_ZAP, HOTEL_PROST, STATUS, PRIJAVA_ID, GOST_ID, OBRAT_ID, OSEBA_ID, '+
                                       'DATUM_OD, DATUM_DO, DATUM_OD_IZP, DATUM_DO_IZP, DATUM_RACUNA, DATUM_DDV, '+
                                       'POPUST_ID_1, PROC_POPUST_1, VR_PROC_POPUST_1, ZNESEK_POPUST_1, '+
                                       'POPUST_ID_2, PROC_POPUST_2, VR_PROC_POPUST_2, ZNESEK_POPUST_2, '+
                                       'POPUST_ID_3, PROC_POPUST_3, VR_PROC_POPUST_3, ZNESEK_POPUST_3, '+
                                       'POPUST_ID_4, PROC_POPUST_4, VR_PROC_POPUST_4, ZNESEK_POPUST_4, '+
                                       'VRED_DAJATEV, STARI_DOLG, DOLG_RACUNA, ZNESEK_RACUNA, '+
                                       'TIP_PLACILO_ID, PARTNER_ID, NAZIV_GOST, DAVCNASTEVILKA, '+
                                       'NAZIV_PARTNER, NASLOV_PARTNER, KRAJ_PARTNER, F_STATUS, F_VEZA, SKUPINA_ID, TUJA_SIFRA, '+
                                       'OPOMBA, DOKUMENT_ID, DAVCNAST, NOSILEC_ID, VRSTA, ROK_PLACILA, PROSTOR_ID, JEZIK_SK, VRSTA_PROMETA_ID, CRM_ID, CMP_TOCKE, CRM_DELITEV_TOCK, '+
                                       'F_POS_ID, F_POSLOVNI_PROSTOR_ID, F_STEVILKA_RACUNA, FISKALIZACIJA, STORNO_RACUN_ID, STORNO_RACUN_ZAP ) '+
                                       '(select '+IntToStr(R_S_id)+', RACUN_ZAP, HOTEL_PROST, 2, '+
                                              'PRIJAVA_ID, GOST_ID, OBRAT_ID, '+IntToStr(dmOdjava.TekocaOseba)+', '+
                                              'DATUM_OD, DATUM_DO, DATUM_OD_IZP, DATUM_DO_IZP, '+FormatSQLDateTime(Sedaj)+', '+FormatSQLDateTime(Sedaj)+', '+
                                              'POPUST_ID_1, PROC_POPUST_1, -VR_PROC_POPUST_1/'+Faktor_str+', -ZNESEK_POPUST_1/'+Faktor_str+', '+
                                              'POPUST_ID_2, PROC_POPUST_2, -VR_PROC_POPUST_2/'+Faktor_str+', -ZNESEK_POPUST_2/'+Faktor_str+', '+
                                              'POPUST_ID_3, PROC_POPUST_3, -VR_PROC_POPUST_3/'+Faktor_str+', -ZNESEK_POPUST_3/'+Faktor_str+', '+
                                              'POPUST_ID_4, PROC_POPUST_4, -VR_PROC_POPUST_4/'+Faktor_str+', -ZNESEK_POPUST_4/'+Faktor_str+', '+
                                              '-VRED_DAJATEV/'+Faktor_str+', STARI_DOLG/'+Faktor_str+', DOLG_RACUNA/'+Faktor_str+', -ZNESEK_RACUNA/'+Faktor_str+', '+
                                              'TIP_PLACILO_ID, PARTNER_ID, NAZIV_GOST, DAVCNASTEVILKA, '+
                                              'NAZIV_PARTNER, NASLOV_PARTNER, KRAJ_PARTNER, '+#39+F_STATUS+#39+', '+#39+F_VEZA+#39+', SKUPINA_ID, TUJA_SIFRA, '+
                                              #39+Copy('Storno raèun po raèunu: '+IntToStr(Rac_id)+'/'+IntToStr(Rac_zap)+OpombaStorno,1,150)+#39+', '+
                                              #39+D_S_id+#39+', DAVCNAST, NOSILEC_ID, VRSTA, '+
                                              'ROK_PLACILA, PROSTOR_ID, JEZIK_SK, VRSTA_PROMETA_ID, CRM_ID, -CMP_TOCKE, CRM_DELITEV_TOCK, '+
                                              'F_POS_ID, F_POSLOVNI_PROSTOR_ID, '+IntToStr(F_STEVILKA_RACUNA)+', FISKALIZACIJA, '+IntToStr(Rac_id)+', '+IntToStr(Rac_zap)+
                                       ' from RACUNI where RACUN_ID='+IntToStr(Rac_id)+
                                                     ' and RACUN_ZAP='+IntToStr(Rac_zap)+')', 'dbRecepc');

      dmSQL.Exec('insert into RACUNI (RACUN_ID, RACUN_ZAP, HOTEL_PROST, STATUS, PRIJAVA_ID, GOST_ID, OBRAT_ID, OSEBA_ID, '+
                                     'DATUM_OD, DATUM_DO, DATUM_OD_IZP, DATUM_DO_IZP, DATUM_RACUNA, DATUM_DDV, '+
                                     'POPUST_ID_1, PROC_POPUST_1, VR_PROC_POPUST_1, ZNESEK_POPUST_1, '+
                                     'POPUST_ID_2, PROC_POPUST_2, VR_PROC_POPUST_2, ZNESEK_POPUST_2, '+
                                     'POPUST_ID_3, PROC_POPUST_3, VR_PROC_POPUST_3, ZNESEK_POPUST_3, '+
                                     'POPUST_ID_4, PROC_POPUST_4, VR_PROC_POPUST_4, ZNESEK_POPUST_4, '+
                                     'VRED_DAJATEV, STARI_DOLG, DOLG_RACUNA, ZNESEK_RACUNA, '+
                                     'TIP_PLACILO_ID, PARTNER_ID, NAZIV_GOST, DAVCNASTEVILKA, '+
                                     'NAZIV_PARTNER, NASLOV_PARTNER, KRAJ_PARTNER, F_STATUS, F_VEZA, SKUPINA_ID, TUJA_SIFRA, '+
                                     'OPOMBA, DOKUMENT_ID, DAVCNAST, NOSILEC_ID, VRSTA, ROK_PLACILA, PROSTOR_ID, JEZIK_SK, VRSTA_PROMETA_ID, CRM_ID, CRM_DELITEV_TOCK, '+
                                     'F_POS_ID, F_POSLOVNI_PROSTOR_ID, F_STEVILKA_RACUNA, FISKALIZACIJA ) '+
                                     '(select '+IntToStr(R_M_id)+', RACUN_ZAP, HOTEL_PROST, 4, '+
                                            'PRIJAVA_ID, GOST_ID, OBRAT_ID, '+IntToStr(dmOdjava.TekocaOseba)+', '+
                                            'DATUM_OD, DATUM_DO, DATUM_OD_IZP, DATUM_DO_IZP, '+FormatSQLDateTime(Sedaj)+', '+FormatSQLDateTime(Sedaj)+', '+
                                            'POPUST_ID_1, PROC_POPUST_1, VR_PROC_POPUST_1/'+Faktor_str+', ZNESEK_POPUST_1/'+Faktor_str+', '+
                                            'POPUST_ID_2, PROC_POPUST_2, VR_PROC_POPUST_2/'+Faktor_str+', ZNESEK_POPUST_2/'+Faktor_str+', '+
                                            'POPUST_ID_3, PROC_POPUST_3, VR_PROC_POPUST_3/'+Faktor_str+', ZNESEK_POPUST_3/'+Faktor_str+', '+
                                            'POPUST_ID_4, PROC_POPUST_4, VR_PROC_POPUST_4/'+Faktor_str+', ZNESEK_POPUST_4/'+Faktor_str+', '+
                                            'VRED_DAJATEV/'+Faktor_str+', STARI_DOLG/'+Faktor_str+', (ZNESEK_RACUNA-'+VrAvans_str+')/'+Faktor_str+', ZNESEK_RACUNA/'+Faktor_str+', '+
                                            'TIP_PLACILO_ID, PARTNER_ID, NAZIV_GOST, NULL, '+
                                            'NAZIV_PARTNER, NASLOV_PARTNER, KRAJ_PARTNER, NULL, NULL, '+
                                            'SKUPINA_ID, TUJA_SIFRA, OPOMBA, '#39+'0'+#39+', DAVCNAST, NOSILEC_ID, VRSTA, '+
                                            'ROK_PLACILA, PROSTOR_ID, JEZIK_SK, VRSTA_PROMETA_ID, CRM_ID, CRM_DELITEV_TOCK, '+
                                              'F_POS_ID, F_POSLOVNI_PROSTOR_ID, '+IntToStr(0)+ ', NULL ' +
                                     ' from RACUNI where RACUN_ID='+IntToStr(Rac_id)+
                                                   ' and RACUN_ZAP='+IntToStr(Rac_zap)+')', 'dbRecepc');



      if MSSql then begin
        dmSQL.Exec('insert into RACUNI_PLACILA ( RACUN_ID, RACUN_ZAP, POZICIJA, TIP_PLACILO_ID, '+
                                                'PARTNER_ID, STEVILKA, ZNESEK, NETO_ZNESEK, PROVIZIJA, '+
                                                'STATUS, DATUM_PLAC, OBRAT_ID, OSEBA_ID, REZERVACIJA_ID, POGODBA_ID, '+
                                                'DEVIZNI_ZNESEK, VALUTA_ID, DATUM_UPDATE, STEVILKA_RACUNA_EMA, '+
                                                'TB_1, TB_2, TB_3, TB_DN_R, TB_DN_D, TB_D1, TB_D2, TB_UNOVCITEV, '+
                                                'F_STATUS, F_VEZA, DEVIZNI_NETO_ZNESEK, PREJEMEK, RCP_PLACILO_ID, TECAJ, VRSTA_REKLAME, STR_MESTO, LIKVIDATOR, STAT_NALOG, '+
                                                'ZNESEK_1, CMP_GOST_ID, CMP_GOST_NAZIV, CMP_VR_AWARD, CMP_TOCKE, RACUN_AVANSI_ID, TRAN_ID, PRIZE_ID ) '+
                                              '(select '+IntToStr(R_S_id)+', RACUN_ZAP, POZICIJA, TIP_PLACILO_ID, '+
                                                      'PARTNER_ID, STEVILKA,-ZNESEK/'+Faktor_str+', -NETO_ZNESEK/'+Faktor_str+', PROVIZIJA, '+
                                                      'STATUS, '+FormatSQLDateTime(Sedaj)+', OBRAT_ID, '+IntToStr(dmOdjava.TekocaOseba)+', REZERVACIJA_ID, POGODBA_ID, '+
                                                      'CASE VALUTA_ID WHEN 705 THEN -ZNESEK/'+Faktor_str+' WHEN 978 THEN -ZNESEK/'+Faktor_str+' ELSE -DEVIZNI_ZNESEK END, '+
                                                      'CASE VALUTA_ID WHEN 705 THEN 978 ELSE VALUTA_ID END, '+
                                                      'DATUM_UPDATE, STEVILKA_RACUNA_EMA, '+
                                                      'TB_1, TB_2, TB_3, TB_DN_R, TB_DN_D, TB_D1, TB_D2, TB_UNOVCITEV, '+
                                                      'F_STATUS, F_VEZA, '+
                                                      'CASE VALUTA_ID WHEN 705 THEN -NETO_ZNESEK/'+Faktor_str+' WHEN 978 THEN -NETO_ZNESEK/'+Faktor_str+' ELSE -DEVIZNI_NETO_ZNESEK END, '+
                                                      'PREJEMEK, RCP_PLACILO_ID, 1, VRSTA_REKLAME, STR_MESTO, LIKVIDATOR, STAT_NALOG, '+
                                                      '-ZNESEK_1/'+Faktor_str+', CMP_GOST_ID, CMP_GOST_NAZIV, -CMP_VR_AWARD, -CMP_TOCKE, RACUN_AVANSI_ID, TRAN_ID, PRIZE_ID '+
                                               ' from RACUNI_PLACILA where RACUN_ID='+IntToStr(Rac_id)+
                                                                     ' and RACUN_ZAP='+IntToStr(Rac_zap)+')', 'dbRecepc');

        dmSQL.Exec('insert into RACUNI_PLACILA ( RACUN_ID, RACUN_ZAP, POZICIJA, TIP_PLACILO_ID, '+
                                                'PARTNER_ID, STEVILKA, ZNESEK, NETO_ZNESEK, PROVIZIJA, '+
                                                'STATUS, DATUM_PLAC, OBRAT_ID, OSEBA_ID, REZERVACIJA_ID, POGODBA_ID, '+
                                                'DEVIZNI_ZNESEK, VALUTA_ID, DATUM_UPDATE, STEVILKA_RACUNA_EMA, '+
                                                'TB_1, TB_2, TB_3, TB_DN_R, TB_DN_D, TB_D1, TB_D2, TB_UNOVCITEV, '+
                                                'F_STATUS, F_VEZA, DEVIZNI_NETO_ZNESEK, PREJEMEK, RCP_PLACILO_ID, TECAJ, VRSTA_REKLAME, STR_MESTO, LIKVIDATOR, STAT_NALOG, '+
                                                'ZNESEK_1, CMP_GOST_ID, CMP_GOST_NAZIV, CMP_VR_AWARD, CMP_TOCKE, RACUN_AVANSI_ID, TRAN_ID, PRIZE_ID ) '+
                                              '(select '+IntToStr(R_M_id)+', RACUN_ZAP, POZICIJA, TIP_PLACILO_ID, '+
                                                      'PARTNER_ID, STEVILKA, ZNESEK/'+Faktor_str+', NETO_ZNESEK/'+Faktor_str+', PROVIZIJA, '+
                                                      '0, '+FormatSQLDateTime(Sedaj)+', OBRAT_ID, '+IntToStr(dmOdjava.TekocaOseba)+', REZERVACIJA_ID, POGODBA_ID, '+
                                                      'CASE VALUTA_ID WHEN 705 THEN ZNESEK/'+Faktor_str+' WHEN 978 THEN ZNESEK/'+Faktor_str+' ELSE DEVIZNI_ZNESEK END, '+
                                                      'CASE VALUTA_ID WHEN 705 THEN 978 ELSE VALUTA_ID END, '+
                                                      'DATUM_UPDATE, STEVILKA_RACUNA_EMA, '+
                                                      'TB_1, TB_2, TB_3, TB_DN_R, TB_DN_D, TB_D1, TB_D2, TB_UNOVCITEV, '+
                                                      'F_STATUS, F_VEZA, '+
                                                      'CASE VALUTA_ID WHEN 705 THEN NETO_ZNESEK/'+Faktor_str+' WHEN 978 THEN NETO_ZNESEK/'+Faktor_str+' ELSE DEVIZNI_NETO_ZNESEK END, '+
                                                      'PREJEMEK, RCP_PLACILO_ID, 1, VRSTA_REKLAME, STR_MESTO, LIKVIDATOR, STAT_NALOG, '+
                                                      'ZNESEK_1/'+Faktor_str+', CMP_GOST_ID, CMP_GOST_NAZIV, CMP_VR_AWARD, CMP_TOCKE, RACUN_AVANSI_ID, TRAN_ID, PRIZE_ID '+
                                               ' from RACUNI_PLACILA where RACUN_ID='+IntToStr(Rac_id)+
                                                                     ' and RACUN_ZAP='+IntToStr(Rac_zap)+
                                                                     ' and ' + Stavek_Pogoji_PrenosPlacil + ')', 'dbRecepc');
                                                               //      ' and (REZERVACIJA_ID is not NULL OR POGODBA_ID is not NULL))', 'dbRecepc');
      end
      else begin
        dmSQL.Exec('insert into RACUNI_PLACILA ( RACUN_ID, RACUN_ZAP, POZICIJA, TIP_PLACILO_ID, '+
                                                'PARTNER_ID, STEVILKA, ZNESEK, NETO_ZNESEK, PROVIZIJA, '+
                                                'STATUS, DATUM_PLAC, OBRAT_ID, OSEBA_ID, REZERVACIJA_ID, POGODBA_ID, '+
                                                'DEVIZNI_ZNESEK, VALUTA_ID, DATUM_UPDATE, STEVILKA_RACUNA_EMA, '+
                                                'TB_1, TB_2, TB_3, TB_DN_R, TB_DN_D, TB_D1, TB_D2, TB_UNOVCITEV, '+
                                                'F_STATUS, F_VEZA, DEVIZNI_NETO_ZNESEK, PREJEMEK, RCP_PLACILO_ID, TECAJ, VRSTA_REKLAME, STR_MESTO, LIKVIDATOR, STAT_NALOG, '+
                                                'ZNESEK_1, CMP_GOST_ID, CMP_GOST_NAZIV, CMP_VR_AWARD, CMP_TOCKE, RACUN_AVANSI_ID, TRAN_ID, PRIZE_ID ) '+
                                              '(select '+IntToStr(R_S_id)+', RACUN_ZAP, POZICIJA, TIP_PLACILO_ID, '+
                                                      'PARTNER_ID, STEVILKA,-ZNESEK/'+Faktor_str+', -NETO_ZNESEK/'+Faktor_str+', PROVIZIJA, '+
                                                      'STATUS, '+FormatSQLDateTime(Sedaj)+', OBRAT_ID, '+IntToStr(dmOdjava.TekocaOseba)+', REZERVACIJA_ID, POGODBA_ID, '+
                                                      'decode(VALUTA_ID,705,-ZNESEK/'+Faktor_str+',978,-ZNESEK/'+Faktor_str+',-DEVIZNI_ZNESEK), '+
                                                      'decode(VALUTA_ID,705,978,VALUTA_ID), DATUM_UPDATE, STEVILKA_RACUNA_EMA, '+
                                                      'TB_1, TB_2, TB_3, TB_DN_R, TB_DN_D, TB_D1, TB_D2, TB_UNOVCITEV, '+
                                                      'F_STATUS, F_VEZA, '+
                                                      'decode(VALUTA_ID,705,-NETO_ZNESEK/'+Faktor_str+',978,-NETO_ZNESEK/'+Faktor_str+',-DEVIZNI_NETO_ZNESEK), '+
                                                      'PREJEMEK, RCP_PLACILO_ID, 1, VRSTA_REKLAME, STR_MESTO, LIKVIDATOR, STAT_NALOG, '+
                                                      '-ZNESEK_1/'+Faktor_str+', CMP_GOST_ID, CMP_GOST_NAZIV, -CMP_VR_AWARD, -CMP_TOCKE, RACUN_AVANSI_ID, TRAN_ID, PRIZE_ID '+
                                               ' from RACUNI_PLACILA where RACUN_ID='+IntToStr(Rac_id)+
                                                                     ' and RACUN_ZAP='+IntToStr(Rac_zap)+')', 'dbRecepc');

        dmSQL.Exec('insert into RACUNI_PLACILA ( RACUN_ID, RACUN_ZAP, POZICIJA, TIP_PLACILO_ID, '+
                                                'PARTNER_ID, STEVILKA, ZNESEK, NETO_ZNESEK, PROVIZIJA, '+
                                                'STATUS, DATUM_PLAC, OBRAT_ID, OSEBA_ID, REZERVACIJA_ID, POGODBA_ID, '+
                                                'DEVIZNI_ZNESEK, VALUTA_ID, DATUM_UPDATE, STEVILKA_RACUNA_EMA, '+
                                                'TB_1, TB_2, TB_3, TB_DN_R, TB_DN_D, TB_D1, TB_D2, TB_UNOVCITEV, '+
                                                'F_STATUS, F_VEZA, DEVIZNI_NETO_ZNESEK, PREJEMEK, RCP_PLACILO_ID, TECAJ, VRSTA_REKLAME, STR_MESTO, LIKVIDATOR, STAT_NALOG, '+
                                                'ZNESEK_1, CMP_GOST_ID, CMP_GOST_NAZIV, CMP_VR_AWARD, CMP_TOCKE, RACUN_AVANSI_ID, TRAN_ID, PRIZE_ID ) '+
                                              '(select '+IntToStr(R_M_id)+', RACUN_ZAP, POZICIJA, TIP_PLACILO_ID, '+
                                                      'PARTNER_ID, STEVILKA, ZNESEK/'+Faktor_str+', NETO_ZNESEK/'+Faktor_str+', PROVIZIJA, '+
                                                      '0, '+FormatSQLDateTime(Sedaj)+', OBRAT_ID, '+IntToStr(dmOdjava.TekocaOseba)+', REZERVACIJA_ID, POGODBA_ID, '+
                                                      'decode(VALUTA_ID,705,ZNESEK/'+Faktor_str+',978,ZNESEK/'+Faktor_str+',DEVIZNI_ZNESEK), '+
                                                      'decode(VALUTA_ID,705,978,VALUTA_ID), DATUM_UPDATE, STEVILKA_RACUNA_EMA, '+
                                                      'TB_1, TB_2, TB_3, TB_DN_R, TB_DN_D, TB_D1, TB_D2, TB_UNOVCITEV, '+
                                                      'F_STATUS, F_VEZA, '+
                                                      'decode(VALUTA_ID,705,NETO_ZNESEK/'+Faktor_str+',978,NETO_ZNESEK/'+Faktor_str+',DEVIZNI_NETO_ZNESEK), '+
                                                      'PREJEMEK, RCP_PLACILO_ID, 1, VRSTA_REKLAME, STR_MESTO, LIKVIDATOR, STAT_NALOG, '+
                                                      'ZNESEK_1/'+Faktor_str+', CMP_GOST_ID, CMP_GOST_NAZIV, CMP_VR_AWARD, CMP_TOCKE, RACUN_AVANSI_ID, TRAN_ID, PRIZE_ID '+
                                               ' from RACUNI_PLACILA where RACUN_ID='+IntToStr(Rac_id)+
                                                                     ' and RACUN_ZAP='+IntToStr(Rac_zap)+
                                                                     ' and ' + Stavek_Pogoji_PrenosPlacil + ')', 'dbRecepc');
                                                               //      ' and (REZERVACIJA_ID is not NULL OR POGODBA_ID is not NULL))', 'dbRecepc');
      end;

      dmSQL.Exec('insert into RACUN_STORITVE ( RACUN_ID, RACUN_ZAP, POZICIJA, VRSTA_STORITVE, STORITEV_ID, '+
                                              'CENA_SIT, CENA_VLT, CENA_ORG, KOLICINA, VALUTA_ID, CENA_TAKSE, OBRAT_ID, '+
                                              'STATUS, TIP_PLACILO_ID, TARIFA_ID, DAVEK_PROC, VREDNOST_POPUSTA, KORISTI_CRM, HK_RACUN_ID, OBLIKA_STORITVE, VREDNOST_POPUSTA_1, '+
                                              'CENIK_AI, DATUM, IZPIS_DANE, VEZA_ID,DRZAVA_ID,TIP_GOST_ID,TIP_PROGRAM_ID,TIP_PK_ID,PRIJAVA_ID, STR_MESTO_ID, BON_ID ) '+
                                            '(select '+IntToStr(R_S_id)+', RACUN_ZAP, POZICIJA, VRSTA_STORITVE, STORITEV_ID, '+
                                                    'CENA_SIT/'+Faktor_str+', 0, CENA_SIT/'+Faktor_str+', -KOLICINA, 978, CENA_TAKSE/'+Faktor_str+', OBRAT_ID, '+
                                                    'STATUS, TIP_PLACILO_ID, TARIFA_ID, DAVEK_PROC, -VREDNOST_POPUSTA/'+Faktor_str+', -KORISTI_CRM, HK_RACUN_ID, OBLIKA_STORITVE, -VREDNOST_POPUSTA_1/'+Faktor_str+', '+
                                                    'CENIK_AI, DATUM, IZPIS_DANE, VEZA_ID,DRZAVA_ID,TIP_GOST_ID,TIP_PROGRAM_ID,TIP_PK_ID,PRIJAVA_ID, STR_MESTO_ID, BON_ID '+
                                             ' from RACUN_STORITVE where RACUN_ID='+IntToStr(Rac_id)+
                                                                   ' and RACUN_ZAP='+IntToStr(Rac_zap)+')', 'dbRecepc');

      dmSQL.Exec('insert into RACUN_STORITVE ( RACUN_ID, RACUN_ZAP, POZICIJA, VRSTA_STORITVE, STORITEV_ID, '+
                                              'CENA_SIT, CENA_VLT, CENA_ORG, KOLICINA, VALUTA_ID, CENA_TAKSE, OBRAT_ID, '+
                                              'STATUS, TIP_PLACILO_ID, TARIFA_ID, DAVEK_PROC, VREDNOST_POPUSTA, KORISTI_CRM, HK_RACUN_ID, OBLIKA_STORITVE, VREDNOST_POPUSTA_1, '+
                                              'CENIK_AI, DATUM, IZPIS_DANE, VEZA_ID,DRZAVA_ID,TIP_GOST_ID,TIP_PROGRAM_ID,TIP_PK_ID,PRIJAVA_ID, STR_MESTO_ID, BON_ID ) '+
                                            '(select '+IntToStr(R_M_id)+', RACUN_ZAP, POZICIJA, VRSTA_STORITVE, STORITEV_ID, '+
                                                    'CENA_SIT/'+Faktor_str+', 0, CENA_SIT/'+Faktor_str+', KOLICINA, 978, CENA_TAKSE/'+Faktor_str+', OBRAT_ID, '+
                                                    'STATUS, TIP_PLACILO_ID, TARIFA_ID, DAVEK_PROC, VREDNOST_POPUSTA/'+Faktor_str+', KORISTI_CRM, HK_RACUN_ID, OBLIKA_STORITVE, VREDNOST_POPUSTA_1/'+Faktor_str+', '+
                                                    'CENIK_AI, DATUM, IZPIS_DANE, VEZA_ID,DRZAVA_ID,TIP_GOST_ID,TIP_PROGRAM_ID,TIP_PK_ID,PRIJAVA_ID, STR_MESTO_ID, BON_ID '+
                                             ' from RACUN_STORITVE where RACUN_ID='+IntToStr(Rac_id)+
                                                                   ' and RACUN_ZAP='+IntToStr(Rac_zap)+')', 'dbRecepc');
  //-----------------------  SIT --> EUR  --------------------------------
    end
    else begin
  //----------------------------------------------------------------------
      if MSSql then
        dmSQL.Exec('insert into RACUNI (RACUN_ID, RACUN_ZAP, HOTEL_PROST, STATUS, PRIJAVA_ID, GOST_ID, OBRAT_ID, OSEBA_ID, '+
                                       'DATUM_OD, DATUM_DO, DATUM_OD_IZP, DATUM_DO_IZP, DATUM_RACUNA, DATUM_DDV, '+
                                       'POPUST_ID_1, PROC_POPUST_1, VR_PROC_POPUST_1, ZNESEK_POPUST_1, '+
                                       'POPUST_ID_2, PROC_POPUST_2, VR_PROC_POPUST_2, ZNESEK_POPUST_2, '+
                                       'POPUST_ID_3, PROC_POPUST_3, VR_PROC_POPUST_3, ZNESEK_POPUST_3, '+
                                       'POPUST_ID_4, PROC_POPUST_4, VR_PROC_POPUST_4, ZNESEK_POPUST_4, '+
                                       'VRED_DAJATEV, STARI_DOLG, DOLG_RACUNA, ZNESEK_RACUNA, '+
                                       'TIP_PLACILO_ID, PARTNER_ID, NAZIV_GOST, DAVCNASTEVILKA, '+
                                       'NAZIV_PARTNER, NASLOV_PARTNER, KRAJ_PARTNER, F_STATUS, F_VEZA, SKUPINA_ID, TUJA_SIFRA, '+
                                       'OPOMBA, DOKUMENT_ID, DAVCNAST, NOSILEC_ID, VRSTA, ROK_PLACILA, PROSTOR_ID, JEZIK_SK, VRSTA_PROMETA_ID, CRM_ID, CMP_TOCKE, CRM_DELITEV_TOCK, '+
                                       'F_POS_ID, F_POSLOVNI_PROSTOR_ID, F_STEVILKA_RACUNA, FISKALIZACIJA, STORNO_RACUN_ID, STORNO_RACUN_ZAP ) '+
                                       '(select '+IntToStr(R_S_id)+', RACUN_ZAP, HOTEL_PROST, 2, '+
                                              'PRIJAVA_ID, GOST_ID, OBRAT_ID, '+IntToStr(dmOdjava.TekocaOseba)+', '+
                                              'DATUM_OD, DATUM_DO, DATUM_OD_IZP, DATUM_DO_IZP, '+FormatSQLDateTime(Sedaj)+', '+FormatSQLDateTime(Sedaj)+', '+
                                              'POPUST_ID_1, PROC_POPUST_1, -VR_PROC_POPUST_1, -ZNESEK_POPUST_1, '+
                                              'POPUST_ID_2, PROC_POPUST_2, -VR_PROC_POPUST_2, -ZNESEK_POPUST_2, '+
                                              'POPUST_ID_3, PROC_POPUST_3, -VR_PROC_POPUST_3, -ZNESEK_POPUST_3, '+
                                              'POPUST_ID_4, PROC_POPUST_4, -VR_PROC_POPUST_4, -ZNESEK_POPUST_4, '+
                                              '-VRED_DAJATEV, STARI_DOLG, DOLG_RACUNA, -ZNESEK_RACUNA, '+
                                              'TIP_PLACILO_ID, PARTNER_ID, NAZIV_GOST, DAVCNASTEVILKA, '+
                                              'NAZIV_PARTNER, NASLOV_PARTNER, KRAJ_PARTNER, '+#39+F_STATUS+#39+', '+#39+F_VEZA+#39+', SKUPINA_ID, TUJA_SIFRA, '+
                                              #39+Copy('Storno raèun po raèunu: '+IntToStr(Rac_id)+'/'+IntToStr(Rac_zap)+OpombaStorno,1,150)+#39+', '+
                                              #39+D_S_id+#39+', DAVCNAST, NOSILEC_ID, VRSTA, '+
                                              'ROK_PLACILA, PROSTOR_ID, JEZIK_SK, VRSTA_PROMETA_ID, CRM_ID, -CMP_TOCKE, CRM_DELITEV_TOCK, '+
                                              'F_POS_ID, F_POSLOVNI_PROSTOR_ID, '+IntToStr(F_STEVILKA_RACUNA)+', FISKALIZACIJA, '+IntToStr(Rac_id)+', '+IntToStr(Rac_zap)+
                                       ' from RACUNI where RACUN_ID='+IntToStr(Rac_id)+
                                                     ' and RACUN_ZAP='+IntToStr(Rac_zap)+')', 'dbRecepc')
      else
        dmSQL.Exec('insert into RACUNI (RACUN_ID, RACUN_ZAP, HOTEL_PROST, STATUS, PRIJAVA_ID, GOST_ID, OBRAT_ID, OSEBA_ID, '+
                                       'DATUM_OD, DATUM_DO, DATUM_OD_IZP, DATUM_DO_IZP, DATUM_RACUNA, DATUM_DDV, '+
                                       'POPUST_ID_1, PROC_POPUST_1, VR_PROC_POPUST_1, ZNESEK_POPUST_1, '+
                                       'POPUST_ID_2, PROC_POPUST_2, VR_PROC_POPUST_2, ZNESEK_POPUST_2, '+
                                       'POPUST_ID_3, PROC_POPUST_3, VR_PROC_POPUST_3, ZNESEK_POPUST_3, '+
                                       'POPUST_ID_4, PROC_POPUST_4, VR_PROC_POPUST_4, ZNESEK_POPUST_4, '+
                                       'VRED_DAJATEV, STARI_DOLG, DOLG_RACUNA, ZNESEK_RACUNA, '+
                                       'TIP_PLACILO_ID, PARTNER_ID, NAZIV_GOST, DAVCNASTEVILKA, '+
                                       'NAZIV_PARTNER, NASLOV_PARTNER, KRAJ_PARTNER, F_STATUS, F_VEZA, SKUPINA_ID, TUJA_SIFRA, '+
                                       'OPOMBA, DOKUMENT_ID, DAVCNAST, NOSILEC_ID, VRSTA, ROK_PLACILA, PROSTOR_ID, JEZIK_SK, VRSTA_PROMETA_ID, CRM_ID, CMP_TOCKE, CRM_DELITEV_TOCK, '+
                                       'F_POS_ID, F_POSLOVNI_PROSTOR_ID, F_STEVILKA_RACUNA, FISKALIZACIJA, STORNO_RACUN_ID, STORNO_RACUN_ZAP ) '+
                                       '(select '+IntToStr(R_S_id)+', RACUN_ZAP, HOTEL_PROST, 2, '+
                                              'PRIJAVA_ID, GOST_ID, OBRAT_ID, '+IntToStr(dmOdjava.TekocaOseba)+', '+
                                              'DATUM_OD, DATUM_DO, DATUM_OD_IZP, DATUM_DO_IZP, '+FormatSQLDateTime(Sedaj)+', '+FormatSQLDateTime(Sedaj)+', '+
                                              'POPUST_ID_1, PROC_POPUST_1, -VR_PROC_POPUST_1, -ZNESEK_POPUST_1, '+
                                              'POPUST_ID_2, PROC_POPUST_2, -VR_PROC_POPUST_2, -ZNESEK_POPUST_2, '+
                                              'POPUST_ID_3, PROC_POPUST_3, -VR_PROC_POPUST_3, -ZNESEK_POPUST_3, '+
                                              'POPUST_ID_4, PROC_POPUST_4, -VR_PROC_POPUST_4, -ZNESEK_POPUST_4, '+
                                              '-VRED_DAJATEV, STARI_DOLG, DOLG_RACUNA, -ZNESEK_RACUNA, '+
                                              'TIP_PLACILO_ID, PARTNER_ID, NAZIV_GOST, DAVCNASTEVILKA, '+
                                              'NAZIV_PARTNER, NASLOV_PARTNER, KRAJ_PARTNER, '+#39+F_STATUS+#39+', '+#39+F_VEZA+#39+', SKUPINA_ID, TUJA_SIFRA, '+
                                              #39+Copy('Storno raèun po raèunu: '+IntToStr(Rac_id)+'/'+IntToStr(Rac_zap)+OpombaStorno,1,150)+#39+', '+
                                              #39+D_S_id+#39+', DAVCNAST, NOSILEC_ID, VRSTA, '+
                                              'ROK_PLACILA, PROSTOR_ID, JEZIK_SK, VRSTA_PROMETA_ID, CRM_ID, -CMP_TOCKE, CRM_DELITEV_TOCK, '+
                                              'F_POS_ID, F_POSLOVNI_PROSTOR_ID, '+IntToStr(F_STEVILKA_RACUNA)+', FISKALIZACIJA, '+IntToStr(Rac_id)+', '+IntToStr(Rac_zap)+
                                       ' from RACUNI where RACUN_ID='+IntToStr(Rac_id)+
                                                     ' and RACUN_ZAP='+IntToStr(Rac_zap)+')', 'dbRecepc');

      dmSQL.Exec('insert into RACUNI (RACUN_ID, RACUN_ZAP, HOTEL_PROST, STATUS, PRIJAVA_ID, GOST_ID, OBRAT_ID, OSEBA_ID, '+
                                     'DATUM_OD, DATUM_DO, DATUM_OD_IZP, DATUM_DO_IZP, DATUM_RACUNA, DATUM_DDV, '+
                                     'POPUST_ID_1, PROC_POPUST_1, VR_PROC_POPUST_1, ZNESEK_POPUST_1, '+
                                     'POPUST_ID_2, PROC_POPUST_2, VR_PROC_POPUST_2, ZNESEK_POPUST_2, '+
                                     'POPUST_ID_3, PROC_POPUST_3, VR_PROC_POPUST_3, ZNESEK_POPUST_3, '+
                                     'POPUST_ID_4, PROC_POPUST_4, VR_PROC_POPUST_4, ZNESEK_POPUST_4, '+
                                     'VRED_DAJATEV, STARI_DOLG, DOLG_RACUNA, ZNESEK_RACUNA, '+
                                     'TIP_PLACILO_ID, PARTNER_ID, NAZIV_GOST, DAVCNASTEVILKA, '+
                                     'NAZIV_PARTNER, NASLOV_PARTNER, KRAJ_PARTNER, F_STATUS, F_VEZA, SKUPINA_ID, TUJA_SIFRA, '+
                                     'OPOMBA, DOKUMENT_ID, DAVCNAST, NOSILEC_ID, VRSTA, ROK_PLACILA, PROSTOR_ID, JEZIK_SK, VRSTA_PROMETA_ID, CRM_ID, CRM_DELITEV_TOCK, '+
                                       'F_POS_ID, F_POSLOVNI_PROSTOR_ID, F_STEVILKA_RACUNA, FISKALIZACIJA ) '+
                                     '(select '+IntToStr(R_M_id)+', RACUN_ZAP, HOTEL_PROST, 4, '+
                                            'PRIJAVA_ID, GOST_ID, OBRAT_ID, '+IntToStr(dmOdjava.TekocaOseba)+', '+
                                            'DATUM_OD, DATUM_DO, DATUM_OD_IZP, DATUM_DO_IZP, '+FormatSQLDateTime(Sedaj)+', '+FormatSQLDateTime(Sedaj)+', '+
                                            'POPUST_ID_1, PROC_POPUST_1, VR_PROC_POPUST_1, ZNESEK_POPUST_1, '+
                                            'POPUST_ID_2, PROC_POPUST_2, VR_PROC_POPUST_2, ZNESEK_POPUST_2, '+
                                            'POPUST_ID_3, PROC_POPUST_3, VR_PROC_POPUST_3, ZNESEK_POPUST_3, '+
                                            'POPUST_ID_4, PROC_POPUST_4, VR_PROC_POPUST_4, ZNESEK_POPUST_4, '+
                                            'VRED_DAJATEV, STARI_DOLG, ZNESEK_RACUNA-'+VrAvans_str+', ZNESEK_RACUNA, '+
                                            'TIP_PLACILO_ID, PARTNER_ID, NAZIV_GOST, NULL, '+
                                            'NAZIV_PARTNER, NASLOV_PARTNER, KRAJ_PARTNER, NULL, NULL, '+
                                            'SKUPINA_ID, TUJA_SIFRA, OPOMBA, '#39+'0'+#39+', DAVCNAST, NOSILEC_ID, VRSTA, '+
                                            'ROK_PLACILA, PROSTOR_ID, JEZIK_SK, VRSTA_PROMETA_ID, CRM_ID, CRM_DELITEV_TOCK, '+
                                              'F_POS_ID, F_POSLOVNI_PROSTOR_ID, '+IntToStr(0)+ ', NULL '+
                                     ' from RACUNI where RACUN_ID='+IntToStr(Rac_id)+
                                                   ' and RACUN_ZAP='+IntToStr(Rac_zap)+')', 'dbRecepc');



      dmSQL.Exec('insert into RACUNI_PLACILA ( RACUN_ID, RACUN_ZAP, POZICIJA, TIP_PLACILO_ID, '+
                                              'PARTNER_ID, STEVILKA, ZNESEK, NETO_ZNESEK, PROVIZIJA, '+
                                              'STATUS, DATUM_PLAC, OBRAT_ID, OSEBA_ID, REZERVACIJA_ID, POGODBA_ID, '+
                                              'DEVIZNI_ZNESEK, VALUTA_ID, DATUM_UPDATE, STEVILKA_RACUNA_EMA, '+
                                              'TB_1, TB_2, TB_3, TB_DN_R, TB_DN_D, TB_D1, TB_D2, TB_UNOVCITEV, '+
                                              'F_STATUS, F_VEZA, DEVIZNI_NETO_ZNESEK, PREJEMEK, RCP_PLACILO_ID, TECAJ, VRSTA_REKLAME, STR_MESTO, LIKVIDATOR, STAT_NALOG, '+
                                              'ZNESEK_1, CMP_GOST_ID, CMP_GOST_NAZIV, CMP_VR_AWARD, CMP_TOCKE, RACUN_AVANSI_ID, TRAN_ID, PRIZE_ID ) '+
                                            '(select '+IntToStr(R_S_id)+', RACUN_ZAP, POZICIJA, TIP_PLACILO_ID, '+
                                                    'PARTNER_ID, STEVILKA,-ZNESEK, -NETO_ZNESEK, PROVIZIJA, '+
                                                    'STATUS, '+FormatSQLDateTime(Sedaj)+', OBRAT_ID, '+IntToStr(dmOdjava.TekocaOseba)+', REZERVACIJA_ID, POGODBA_ID, '+
                                                    '-DEVIZNI_ZNESEK, VALUTA_ID, DATUM_UPDATE, STEVILKA_RACUNA_EMA, '+
                                                    'TB_1, TB_2, TB_3, TB_DN_R, TB_DN_D, TB_D1, TB_D2, TB_UNOVCITEV, '+
                                                    'F_STATUS, F_VEZA, -DEVIZNI_NETO_ZNESEK, PREJEMEK, RCP_PLACILO_ID, TECAJ, VRSTA_REKLAME, STR_MESTO, LIKVIDATOR, STAT_NALOG, '+
                                                    '-ZNESEK_1, CMP_GOST_ID, CMP_GOST_NAZIV, -CMP_VR_AWARD, -CMP_TOCKE, RACUN_AVANSI_ID, TRAN_ID, PRIZE_ID '+
                                             ' from RACUNI_PLACILA where RACUN_ID='+IntToStr(Rac_id)+
                                                                   ' and RACUN_ZAP='+IntToStr(Rac_zap)+')', 'dbRecepc');

      dmSQL.Exec('insert into RACUNI_PLACILA ( RACUN_ID, RACUN_ZAP, POZICIJA, TIP_PLACILO_ID, '+
                                              'PARTNER_ID, STEVILKA, ZNESEK, NETO_ZNESEK, PROVIZIJA, '+
                                              'STATUS, DATUM_PLAC, OBRAT_ID, OSEBA_ID, REZERVACIJA_ID, POGODBA_ID, '+
                                              'DEVIZNI_ZNESEK, VALUTA_ID, DATUM_UPDATE, STEVILKA_RACUNA_EMA, '+
                                              'TB_1, TB_2, TB_3, TB_DN_R, TB_DN_D, TB_D1, TB_D2, TB_UNOVCITEV, '+
                                              'F_STATUS, F_VEZA, DEVIZNI_NETO_ZNESEK, PREJEMEK, RCP_PLACILO_ID, TECAJ, VRSTA_REKLAME, STR_MESTO, LIKVIDATOR, STAT_NALOG, '+
                                              'ZNESEK_1, CMP_GOST_ID, CMP_GOST_NAZIV, CMP_VR_AWARD, CMP_TOCKE, RACUN_AVANSI_ID, TRAN_ID, PRIZE_ID ) '+
                                            '(select '+IntToStr(R_M_id)+', RACUN_ZAP, POZICIJA, TIP_PLACILO_ID, '+
                                                    'PARTNER_ID, STEVILKA, ZNESEK, NETO_ZNESEK, PROVIZIJA, '+
                                                    '0, '+FormatSQLDateTime(Sedaj)+', OBRAT_ID, '+IntToStr(dmOdjava.TekocaOseba)+', REZERVACIJA_ID, POGODBA_ID, '+
                                                    'DEVIZNI_ZNESEK, VALUTA_ID, DATUM_UPDATE, STEVILKA_RACUNA_EMA, '+
                                                    'TB_1, TB_2, TB_3, TB_DN_R, TB_DN_D, TB_D1, TB_D2, TB_UNOVCITEV, '+
                                                    'F_STATUS, F_VEZA, DEVIZNI_NETO_ZNESEK, PREJEMEK, RCP_PLACILO_ID, TECAJ, VRSTA_REKLAME, STR_MESTO, LIKVIDATOR, STAT_NALOG, '+
                                                    'ZNESEK_1, CMP_GOST_ID, CMP_GOST_NAZIV, CMP_VR_AWARD, CMP_TOCKE, RACUN_AVANSI_ID, TRAN_ID, PRIZE_ID '+
                                             ' from RACUNI_PLACILA where RACUN_ID='+IntToStr(Rac_id)+
                                                                   ' and RACUN_ZAP='+IntToStr(Rac_zap)+
                                                                   ' and ' + Stavek_Pogoji_PrenosPlacil + ')', 'dbRecepc');
                                                             //      ' and (REZERVACIJA_ID is not NULL OR POGODBA_ID is not NULL))', 'dbRecepc');

      dmSQL.Exec('insert into RACUN_STORITVE ( RACUN_ID, RACUN_ZAP, POZICIJA, VRSTA_STORITVE, STORITEV_ID, '+
                                              'CENA_SIT, CENA_VLT, CENA_ORG, KOLICINA, VALUTA_ID, CENA_TAKSE, OBRAT_ID, '+
                                              'STATUS, TIP_PLACILO_ID, TARIFA_ID, DAVEK_PROC, VREDNOST_POPUSTA, KORISTI_CRM, HK_RACUN_ID, OBLIKA_STORITVE, VREDNOST_POPUSTA_1, '+
                                              'CENIK_AI, DATUM, IZPIS_DANE, VEZA_ID,DRZAVA_ID,TIP_GOST_ID,TIP_PROGRAM_ID,TIP_PK_ID,PRIJAVA_ID, STR_MESTO_ID, BON_ID ) '+
                                            '(select '+IntToStr(R_S_id)+', RACUN_ZAP, POZICIJA, VRSTA_STORITVE, STORITEV_ID, '+
                                                    'CENA_SIT, CENA_VLT, CENA_ORG, -KOLICINA, VALUTA_ID, CENA_TAKSE, OBRAT_ID, '+
                                                    'STATUS, TIP_PLACILO_ID, TARIFA_ID, DAVEK_PROC, -VREDNOST_POPUSTA, -KORISTI_CRM, HK_RACUN_ID, OBLIKA_STORITVE, -VREDNOST_POPUSTA_1, '+
                                                    'CENIK_AI, DATUM, IZPIS_DANE, VEZA_ID,DRZAVA_ID,TIP_GOST_ID,TIP_PROGRAM_ID,TIP_PK_ID,PRIJAVA_ID, STR_MESTO_ID, BON_ID '+
                                             ' from RACUN_STORITVE where RACUN_ID='+IntToStr(Rac_id)+
                                                                   ' and RACUN_ZAP='+IntToStr(Rac_zap)+')', 'dbRecepc');

      dmSQL.Exec('insert into RACUN_STORITVE ( RACUN_ID, RACUN_ZAP, POZICIJA, VRSTA_STORITVE, STORITEV_ID, '+
                                              'CENA_SIT, CENA_VLT, CENA_ORG, KOLICINA, VALUTA_ID, CENA_TAKSE, OBRAT_ID, '+
                                              'STATUS, TIP_PLACILO_ID, TARIFA_ID, DAVEK_PROC, VREDNOST_POPUSTA, KORISTI_CRM, HK_RACUN_ID, OBLIKA_STORITVE, VREDNOST_POPUSTA_1, '+
                                              'CENIK_AI, DATUM, IZPIS_DANE, VEZA_ID,DRZAVA_ID,TIP_GOST_ID,TIP_PROGRAM_ID,TIP_PK_ID,PRIJAVA_ID, STR_MESTO_ID, BON_ID ) '+
                                            '(select '+IntToStr(R_M_id)+', RACUN_ZAP, POZICIJA, VRSTA_STORITVE, STORITEV_ID, '+
                                                    'CENA_SIT, CENA_VLT, CENA_ORG, KOLICINA, VALUTA_ID, CENA_TAKSE, OBRAT_ID, '+
                                                    'STATUS, TIP_PLACILO_ID, TARIFA_ID, DAVEK_PROC, VREDNOST_POPUSTA, KORISTI_CRM, HK_RACUN_ID, OBLIKA_STORITVE, VREDNOST_POPUSTA_1, '+
                                                    'CENIK_AI, DATUM, IZPIS_DANE, VEZA_ID,DRZAVA_ID,TIP_GOST_ID,TIP_PROGRAM_ID,TIP_PK_ID,PRIJAVA_ID, STR_MESTO_ID, BON_ID '+
                                             ' from RACUN_STORITVE where RACUN_ID='+IntToStr(Rac_id)+
                                                                   ' and RACUN_ZAP='+IntToStr(Rac_zap)+')', 'dbRecepc');
  //----------------------------------------------------------------------
    end;


    dmSQL.Exec('insert into RACUN_PRIJAVE ( RACUN_ID, PRIJAVA_ID, PRISTOP_ZAP, STATUS ) '+
                                          '(select '+IntToStr(R_S_id)+', PRIJAVA_ID, PRISTOP_ZAP, STATUS '+
                                           ' from RACUN_PRIJAVE where RACUN_ID='+IntToStr(Rac_id)+')', 'dbRecepc');

    dmSQL.Exec('insert into RACUN_PRIJAVE ( RACUN_ID, PRIJAVA_ID, PRISTOP_ZAP, STATUS ) '+
                                          '(select '+IntToStr(R_M_id)+', PRIJAVA_ID, PRISTOP_ZAP, STATUS '+
                                           ' from RACUN_PRIJAVE where RACUN_ID='+IntToStr(Rac_id)+')', 'dbRecepc');


    if PlaciloDolg_prm <> 0 then
      PobrisiDolgGosta(Rac_id, Rac_zap, tblRacuniGOST_ID.Value);

    dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                     'STORNO ZAKLJUÈENEGA RAÈUNA - R:'+
                     IntToStr(Rac_id)+'/'+
                     IntToStr(Rac_zap)+
                     ' PROTIKNJIŽBA - R:'+IntToStr(R_S_id)+
                     ' MIROVAJE - R:'    +IntToStr(R_M_id)+
                     ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                     ' - '  +ImeGosta_1);
    if tblRacuniGOST_ID.AsFloat<>0 then
      dmKronologija.gdpr_gost(TekocaOseba, tblRacuniGOST_ID.AsFloat, 1, 'HIS', c_gdrp_racun_obdelava+' '+
                              IntToStr(Rac_id)+'/'+IntToStr(Rac_zap))
    else
      dmKronologija.gdpr_racun(TekocaOseba, tblRacuniRACUN_ID.AsInteger, 1, 'HIS', c_gdrp_racun_obdelava);

////Igor TB
//    if TB_prm then begin    { storno TB }
//      with dmOdjava do begin
//        sqlAkontacija.Close;
//        sqlAkontacija.SQL.Clear;
//        sqlAkontacija.SQL.Add('select RACUNI_PLACILA.TIP_PLACILO_ID, RACUNI_PLACILA.CMP_GOST_ID, RACUNI_PLACILA.STR_MESTO, RACUNI_PLACILA.STEVILKA, RACUNI_PLACILA.ZNESEK '+
//                               ' from RACUNI_PLACILA '+
//                              ' where RACUNI_PLACILA.TIP_PLACILO_ID in ('+IntToStr(PlaciloTB_prm)+','+IntToStr(PlaciloTB21_prm)+')'+
//                                ' and RACUN_ID='+IntToStr(Rac_id)+
//                                ' and RACUN_ZAP='+IntToStr(Rac_zap));
//        sqlAkontacija.Open;
//
//        while not sqlAkontacija.EOF do begin
//          if (sqlAkontacija.FieldByName('STEVILKA').AsString <> '') then begin
//
//            frmPlacila.StornoTBon(sqlAkontacija.FieldByName('CMP_GOST_ID').AsInteger,
//                                  sqlAkontacija.FieldByName('STR_MESTO').AsInteger,
//                                  sqlAkontacija.FieldByName('TIP_PLACILO_ID').AsInteger,
//                                  sqlAkontacija.FieldByName('STEVILKA').AsString);
//
//            dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
//                           'STORNO TB PLAÈILO RAÈUNA - R:'+
//                           IntToStr(Rac_id)+'/'+
//                           IntToStr(Rac_zap)+
//                           ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
//                           ' - '  +ImeGosta_1 + ' - ' +
//                           ' TB:'+ sqlAkontacija.FieldByName('STEVILKA').AsString +'  '+
//                           FormatFloat('###,###,##0.00',sqlAkontacija.FieldByName('ZNESEK').Value));
//          end;
//
//          sqlAkontacija.Next;
//        end;
//        sqlAkontacija.Close;
//      end;
//    end;


    if DarilniBonDLL_prm  AND (not (DBonVarnostnaKoda_prm AND (DBonVarnostnaKodaModel_prm=0))) then begin    { storno darilni bon }
      sqlAkontacija.Close;
      sqlAkontacija.SQL.Clear;
      sqlAkontacija.SQL.Add('select RACUNI_PLACILA.STEVILKA, RACUNI_PLACILA.ZNESEK '+
                             ' from RACUNI_PLACILA, PLACILO '+
                            ' where RACUNI_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID '+
                              ' and PLACILO.METODA = 5 '+
                              ' and RACUN_ID='+IntToStr(Rac_id)+
                              ' and RACUN_ZAP='+IntToStr(Rac_zap));
      sqlAkontacija.Open;

      while not sqlAkontacija.EOF do begin
        if (sqlAkontacija.FieldByName('STEVILKA').AsString <> '') then begin

          if not DarilniBonBrezDLL_prm then begin

            if not BonDLL_aktiv then
              BonDLL_aktiv := InitBonDLL;

            Fstorno_korisceno(StrToInt(sqlAkontacija.FieldByName('STEVILKA').AsString), sqlAkontacija.FieldByName('ZNESEK').Value);
          end
          else begin
            BonStorno_korisceno(StrToInt(sqlAkontacija.FieldByName('STEVILKA').AsString), sqlAkontacija.FieldByName('ZNESEK').Value);
          end;

          dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                         'STORNO BON PLAÈILO RAÈUNA - R:'+
                         IntToStr(Rac_id)+'/'+
                         IntToStr(Rac_zap)+
                         ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                         ' - '  +ImeGosta_1 + ' - ' +
                         ' BON:'+ sqlAkontacija.FieldByName('STEVILKA').AsString +'  '+
                         FormatFloat('###,###,##0.00',sqlAkontacija.FieldByName('ZNESEK').Value));
        end;

        sqlAkontacija.Next;
      end;
      sqlAkontacija.Close;
    end;

    if Kuponi_prm then begin    { storno kupon }
      with dmOdjava do begin
        sqlAkontacija.Close;
        sqlAkontacija.SQL.Clear;
        sqlAkontacija.SQL.Add('select RACUNI_PLACILA.VRSTA_REKLAME, RACUNI_PLACILA.STEVILKA, RACUNI_PLACILA.ZNESEK '+
                               ' from RACUNI_PLACILA, PLACILO '+
                              ' where RACUNI_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID '+
                                ' and PLACILO.METODA = 10 '+
                                ' and RACUN_ID='+IntToStr(Rac_id)+
                                ' and RACUN_ZAP='+IntToStr(Rac_zap));
        sqlAkontacija.Open;

        while not sqlAkontacija.EOF do begin
          if (sqlAkontacija.FieldByName('STEVILKA').AsString <> '') then begin

            Storno_KoristiKupon(sqlAkontacija.FieldByName('VRSTA_REKLAME').AsInteger,sqlAkontacija.FieldByName('STEVILKA').AsString, sqlAkontacija.FieldByName('ZNESEK').Value);
            dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                           'STORNO KUPON PLAÈILO RAÈUNA - R:'+
                           IntToStr(Rac_id)+'/'+
                           IntToStr(Rac_zap)+
                           ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                           ' - '  +ImeGosta_1 + ' - ' +
                           ' KUPON:'+ sqlAkontacija.FieldByName('STEVILKA').AsString +'  '+
                           FormatFloat('###,###,##0.00',sqlAkontacija.FieldByName('ZNESEK').Value));
          end;

          sqlAkontacija.Next;
        end;
        sqlAkontacija.Close;
      end;
    end;

    if Bon_kartica_prm then begin    { storno kupon }
      with dmOdjava do begin
        sqlAkontacija.Close;
        sqlAkontacija.SQL.Clear;
        sqlAkontacija.SQL.Add('select RACUNI_PLACILA.VRSTA_REKLAME, RACUNI_PLACILA.STEVILKA, RACUNI_PLACILA.ZNESEK '+
                               ' from RACUNI_PLACILA, PLACILO '+
                              ' where RACUNI_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID '+
                                ' and PLACILO.METODA = 14 '+
                                ' and RACUN_ID='+IntToStr(Rac_id)+
                                ' and RACUN_ZAP='+IntToStr(Rac_zap));
        sqlAkontacija.Open;

        while not sqlAkontacija.EOF do begin
          if (sqlAkontacija.FieldByName('STEVILKA').AsString <> '') then begin

            Storno_KoristiBon_kartica(sqlAkontacija.FieldByName('STEVILKA').AsString, sqlAkontacija.FieldByName('ZNESEK').Value);
            dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                           'STORNO BON PLAÈILO RAÈUNA - R:'+
                           IntToStr(Rac_id)+'/'+
                           IntToStr(Rac_zap)+
                           ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                           ' - '  +ImeGosta_1 + ' - ' +
                           ' BON:'+ sqlAkontacija.FieldByName('STEVILKA').AsString +'  '+
                           FormatFloat('###,###,##0.00',sqlAkontacija.FieldByName('ZNESEK').Value));
          end;

          sqlAkontacija.Next;
        end;
        sqlAkontacija.Close;
      end;
    end;

    if Dobroimetje_prm then begin    { storno kupon }
      with dmOdjava do begin
        sqlAkontacija.Close;
        sqlAkontacija.SQL.Clear;
        sqlAkontacija.SQL.Add('select RACUNI_PLACILA.VRSTA_REKLAME, RACUNI_PLACILA.STEVILKA, RACUNI_PLACILA.M_REF, RACUNI_PLACILA.ZNESEK '+
                               ' from RACUNI_PLACILA, PLACILO '+
                              ' where RACUNI_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID '+
                                ' and PLACILO.METODA = 15 '+
                                ' and RACUN_ID='+IntToStr(Rac_id)+
                                ' and RACUN_ZAP='+IntToStr(Rac_zap));
        sqlAkontacija.Open;

        while not sqlAkontacija.EOF do begin
          if (sqlAkontacija.FieldByName('STEVILKA').AsString <> '') AND (sqlAkontacija.FieldByName('M_REF').AsString <> '')then begin

            Storno_KoristiDobroimetje(sqlAkontacija.FieldByName('M_REF').AsString, sqlAkontacija.FieldByName('ZNESEK').Value);
            dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                           'STORNO DOBROIMETJE RAÈUNA - R:'+
                           IntToStr(Rac_id)+'/'+
                           IntToStr(Rac_zap)+
                           ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                           ' - '  +ImeGosta_1 + ' - ' +
                           ' DOBROIMETJE:'+ sqlAkontacija.FieldByName('STEVILKA').AsString +'  '+
                           FormatFloat('###,###,##0.00',sqlAkontacija.FieldByName('ZNESEK').Value));
          end;

          sqlAkontacija.Next;
        end;
        sqlAkontacija.Close;
      end;
    end;

    if mBillsAktiven_prm then begin    { storno mBills }
      with dmOdjava do begin
        sqlAkontacija.Close;
        sqlAkontacija.SQL.Clear;
        sqlAkontacija.SQL.Add('select RACUNI_PLACILA.VRSTA_REKLAME, RACUNI_PLACILA.STEVILKA, RACUNI_PLACILA.M_REF, RACUNI_PLACILA.ZNESEK '+
                               ' from RACUNI_PLACILA, PLACILO '+
                              ' where RACUNI_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID '+
                                ' and PLACILO.METODA = 16 '+
                                ' and RACUN_ID='+IntToStr(Rac_id)+
                                ' and RACUN_ZAP='+IntToStr(Rac_zap));
        sqlAkontacija.Open;

        while not sqlAkontacija.EOF do begin
          if (sqlAkontacija.FieldByName('STEVILKA').AsString <> '') {AND (sqlAkontacija.FieldByName('M_REF').AsString <> '')} then begin

            mBillsStorno(Rac_id*100+Rac_zap,
                         sqlAkontacija.FieldByName('ZNESEK').AsCurrency,
                         sqlAkontacija.FieldByName('STEVILKA').AsString, 'H');
            dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                           'STORNO MBILLS RAÈUNA - R:'+
                           IntToStr(Rac_id)+'/'+
                           IntToStr(Rac_zap)+
                           ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                           ' - '  +ImeGosta_1 + ' - ' +
                           ' MBILLS:'+ sqlAkontacija.FieldByName('STEVILKA').AsString +'  '+
                           FormatFloat('###,###,##0.00',sqlAkontacija.FieldByName('ZNESEK').Value));
          end;

          sqlAkontacija.Next;
        end;
        sqlAkontacija.Close;
      end;
    end;

    if SAVA_Tocka_prm then begin
      tblRacuni.Cancel;
      OdpriRacun(R_S_id,0,Rac_zap);
      if tblRacuni.Locate('RACUN_ID;RACUN_ZAP',
                          VarArrayOf([R_S_id,Rac_zap]),[]) then begin

        StRacuna_1 := tblRacuni['RACUN_ID'];
        StRacuna_2 := 0;
        StRacuna_zap := tblRacuni['RACUN_ZAP'];
        SetLength(CrmGosti, 0);

        dmSQL.Query('select G.GOST_ID as CRM '+
                     ' from RACUN_PRIJAVE RP '+
                          ' inner join PRIJAVA P on P.PRIJAVA_ID = RP.PRIJAVA_ID '+
                          ' inner join GOST G on G.GOST_ID = P.GOST_ID and G.CRM = 1 '+
                    ' where RP.RACUN_ID='+IntToStr(tblRacuniRACUN_ID.AsInteger), 'dbRecepc');
        if (not dmSQL.Prazno) AND (dmSQL.SQL.RowsAffected > 0) then begin
          SetLength(CrmGosti, Length(CrmGosti)+1);
          CrmGosti[High(CrmGosti)] := dmOdjava.tblRacuniGOST_ID.AsFloat;
          while not dmSQL.SQL.EOF do begin
            SetLength(CrmGosti, Length(CrmGosti)+1);
            CrmGosti[High(CrmGosti)] := dmSQL.SQL.FieldByName('CRM').AsFloat;
            dmSQL.SQL.Next;
          end;
        end;

        ObdelajTocke(tblRacuniRACUN_ID.AsInteger,tblRacuniRACUN_ZAP.AsInteger,tblRacuniPRIJAVA_ID.AsInteger,tblRacuniGOST_ID.Value,1);

      end;
    end;

    if {Racun_Avansi_prm AND} (StorId_Akontac_prm <> 0) then begin
      tblRacuni.Cancel;
      OdpriRacun(R_S_id,0,Rac_zap);
      if tblRacuni.Locate('RACUN_ID;RACUN_ZAP',
                          VarArrayOf([R_S_id,Rac_zap]),[]) then begin

        StRacuna_1 := tblRacuni['RACUN_ID'];
        StRacuna_2 := 0;
        StRacuna_zap := tblRacuni['RACUN_ZAP'];

        ObdelajRacun_Avansi(1);
      end;
    end;


    if Bally_prm then begin
      tblRacuni.Cancel;
      OdpriRacun(Rac_id,0,Rac_zap);
      if tblRacuni.Locate('RACUN_ID;RACUN_ZAP',
                          VarArrayOf([Rac_id,Rac_zap]),[]) then begin

        StRacuna_1 := tblRacuni['RACUN_ID'];
        StRacuna_2 := 0;
        StRacuna_zap := tblRacuni['RACUN_ZAP'];

        KontrolaBallyPlacila(StRacuna_1,StRacuna_2,StRacuna_zap);
      end;
    end;


    // FISKALIZACIJA
    if FiskalDLL_prm AND Fiskalizacija then begin
      tblRacuni.Cancel;
      OdpriRacun(R_S_id,0,Rac_zap);
      if tblRacuni.Locate('RACUN_ID;RACUN_ZAP',
                          VarArrayOf([R_S_id,Rac_zap]),[]) then begin

        StRacuna_1 := tblRacuni['RACUN_ID'];
        StRacuna_2 := 0;
        StRacuna_zap := tblRacuni['RACUN_ZAP'];

        if IzpisFiskalDLL_Racun_OK then begin
          dmOdjava.tblRacuni_stor.DisableControls;
          if Racun_Ozek_prm AND (tblRacuni['HOTEL_PROST']=2) then
              frmOpraviTiskanje.TiskajOzekTiskalnik(tblRacuniRACUN_ID.AsInteger,tblRacuniRACUN_ZAP.AsInteger);
          KreirajInObdelajIzpisRacuna(StRacuna_1,StRacuna_2, 3);
          dmOdjava.tblRacuni_stor.EnableControls;
        end;
      end;
    end
    else if IzpisMirovanje_prm OR DnevniStornoIzpis_prm then begin
      tblRacuni.Cancel;
      OdpriRacun(R_S_id,0,Rac_zap);
      if tblRacuni.Locate('RACUN_ID;RACUN_ZAP',
                          VarArrayOf([R_S_id,Rac_zap]),[]) then begin

        StRacuna_1 := tblRacuni['RACUN_ID'];
        StRacuna_2 := 0;
        StRacuna_zap := tblRacuni['RACUN_ZAP'];

        dmOdjava.tblRacuni_stor.DisableControls;
        if Racun_IT_prm then
          ObdelajIzpisRacuna_IT(StRacuna_1,StRacuna_2)
        else if Racun_Ozek_prm AND (tblRacuni['HOTEL_PROST']=2) then begin
          frmOpraviTiskanje.TiskajOzekTiskalnik(tblRacuniRACUN_ID.AsInteger,tblRacuniRACUN_ZAP.AsInteger);
          KreirajInObdelajIzpisRacuna(StRacuna_1,StRacuna_2, 3);
        end
        else
          KreirajInObdelajIzpisRacuna(StRacuna_1,StRacuna_2, 3);
        dmOdjava.tblRacuni_stor.EnableControls;
      end;
    end;

    if E_Racun_prm then begin
      dmSQL.Exec('update RACUNI set STATUS=1 '+
                 ' where RACUN_ID='+IntToStr(R_S_id)+
                   ' and RACUN_ZAP='+IntToStr(Rac_zap), 'dbRecepc');
      dmSQL.Exec('update RACUNI set STATUS=2 '+
                 ' where RACUN_ID='+IntToStr(R_S_id)+
                   ' and RACUN_ZAP='+IntToStr(Rac_zap), 'dbRecepc');
    end;


  end;
end;

procedure TfrmOdjava.Storniranjezakljucenegaracuna;
var
  Racun,Zapored : LongInt;
  Tekst : string;

  function KontrolaKoriscenjaBonov(R1_id,R2_id, Zap : LongInt) : boolean;
  var
    Tekst : string;
  begin
    Result := true;
    try
      with dmOdjava do begin
        dmSQL.Query('select RACUN_STORITVE.RACUN_ID, RACUN_STORITVE.BON_ID '+
                     ' from RACUN_STORITVE, BONI '+
                    ' where BONI.STATUS <> ''S'''+
                      ' and BONI.ZNESEK_KORISCEN <> 0 '+
                      ' and RACUN_STORITVE.BON_ID = BONI.BON_ID '+
                      ' and coalesce(RACUN_STORITVE.IZPIS_DANE,0) = 0 '+
                      ' and RACUN_STORITVE.BON_ID is not null '+
                      ' and RACUN_STORITVE.STORITEV_ID in ('+IntToStr(StorId_BonDZ_prm)+','+IntToStr(StorId_BonDNZ_prm)+','+IntToStr(StorId_BonWEB_prm)+')'+
                      ' and RACUN_STORITVE.VRSTA_STORITVE = 5 '+
                      ' and RACUN_STORITVE.RACUN_ID in ('+IntToStr(R1_id)+','+IntToStr(R2_id)+')'+
                      ' and RACUN_STORITVE.RACUN_ZAP = '+IntToStr(Zap), 'dbRecepc');

        if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('BON_ID').AsInteger <> 0) then begin

          Tekst := 'Bon "'+dmSQL.SQL.FieldByName('BON_ID').AsString+'" je že bil korišèen. Storniranje raèuna ni možno! ';
          SplosnaNapaka(PrevedenTekst(Tekst));
          result := false;

        end;

       { if result then begin

          dmSQL.Query('select RACUNI_PLACILA.STEVILKA, RACUNI_PLACILA.ZNESEK '+
                        ' from RACUNI_PLACILA, PLACILO '+
                       ' where RACUNI_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID '+
                         ' and PLACILO.METODA = 5 '+
                         ' and coalesce(RACUNI_PLACILA.STEVILKA,'' '') <> '' '''+
                         ' and RACUNI_PLACILA.RACUN_ID in ('+IntToStr(R1_id)+','+IntToStr(R2_id)+')'+
                         ' and RACUNI_PLACILA.RACUN_ZAP = '+IntToStr(Zap), 'dbRecepc');


          if (not dmSQL.Prazno) then begin

            Tekst := 'Bon "'+dmSQL.SQL.FieldByName('STEVILKA').AsString+'" je že bil korišèen. Storniranje raèuna ni možno! ';
            SplosnaNapaka(PrevedenTekst(Tekst));
            result := false;
          end;

        end;  }

      end;
    except
    end;
  end;

  function DodatniPogojiOK : boolean;
  begin
    Result := true;
    if Result AND DarilniBonDLL_prm then
      Result := KontrolaKoriscenjaBonov(Racun,0,Zapored);

  end;


begin
  with dmOdjava do
    if frmListaRacunov.ListaRacunovPrikaz(dmOdjava.TekociObrat,2,1,false,Date, Racun,Zapored,Hotelski_prosti) then begin
    //if IzberiRacun(2, Racun,Zapored,Hotelski_prosti) then begin
      OdpriRacun(Racun,0,Zapored);
      if tblRacuni.Locate('RACUN_ID;RACUN_ZAP',
                          VarArrayOf([Racun,Zapored]),[]) then begin

        ImeGosta_1 := tblRacuniImeGosta.Value;

        if (tblRacuniSTATUS.AsInteger = 2) AND (tblRacuniDAVCNASTEVILKA.AsInteger = 0) {AND (tblRacuniRACUN_ZAP.AsInteger = 0) {!!??} then begin

          if DodatniPogojiOK then begin
            if Prevedi_prm then
              Tekst := 'Potvrdi storno zakljuèenog raèuna. Novi raèun èe program stavit u mirovanje.'
            else
              Tekst := 'Potrdi storniranje zakljuèenega raèuna. Novi raèun bo program postavil v mirovanje.';

            if SporociloPotrdi(Tekst) then begin
              if Prevedi_prm then
                Tekst := 'Potvrdi storno zakljuèenog raèuna !'
              else
                Tekst := 'Ali resnièno storniram zakljuèen raèun ?';
              if SporociloPotrdi(Tekst) AND OpombaStornoJeOK then
                Storno_ProtiKnjizba(Racun,Zapored);
            end;
          end;
        end
        else begin
          if Prevedi_prm then
            Tekst := 'Pogrešan status raèuna. Storno nije dozvoljen!'
          else
            Tekst := 'Napaèen status raèuna. Storniranje ni dovoljeno!';

          SplosnaNapaka(Tekst);
        end;
      end;
      AktivirajMenu;
    end;
end;

procedure TfrmOdjava.btnRacuniSobeClick(Sender: TObject);
var
  Prijave,HK_racuni : string;
begin
  with dmOdjava do begin

    Prijave := IntToStr(tblRacuni['PRIJAVA_ID']);

    sqlPovezane_prij.Close;
    sqlPovezane_prij.SQL.Clear;
    sqlPovezane_prij.SQL.Add('select RACUN_ID, PRIJAVA_ID, PRISTOP_ZAP, STATUS ' +
                             'from RACUN_PRIJAVE ' +
                             'where RACUN_ID = ' + IntToStr(StRacuna_1) +
                              ' AND STATUS<>3');
    sqlPovezane_prij.Open;

    while not sqlPovezane_prij.EOF do begin

      Prijave := Prijave + ',' + IntToStr(sqlPovezane_prij['PRIJAVA_ID']);


      sqlPovezane_prij.Next;
    end;
    sqlPovezane_prij.Close;

  end;

  HK_racuni := '';

  Lista_RacunovSobe_Gast(Prijave,HK_racuni,0);
//  Lista_RacunovSobe_Gast(Prijave,HK_racuni,1);

end;

procedure TfrmOdjava.SpeedButton5Click(Sender: TObject);
begin
  if SAVA_Tocka_prm AND (dmOdjava.tblRacuni['JeCRM'] = 1) AND (dmOdjava.tblRacuniGOST_ID.AsFloat<>0) then
    try
      if frmOpombeCRMGost = nil then begin
         frmOpombeCRMGost:=TfrmOpombeCRMGost.create(self);
         Prevedi_formo(11, frmOpombeCRMGost);
      end;

      frmOpombeCRMGost.PrikaziOpombeCRMGosta(dmOdjava.tblRacuniGOST_ID.AsFloat, 3);
    finally
      frmOpombeCRMGost.Free;
      frmOpombeCRMGost:=Nil;
    end;

end;


procedure TfrmOdjava.cbZmenjajCRMPropertiesChange(Sender: TObject);
var
  G_ID : Double;
  G_Naziv : string;

  function IzberiCrmGosta : boolean;
  var Rezultat:Variant;
      Iti : integer;
      Stavek,Gosti : string;
  begin
    Result := false;

    Gosti := '';
    for Iti := 2 to Length(dmOdjava.CrmGosti) do begin
      if Gosti<>'' then
        Gosti := Gosti + ',';
      Gosti := Gosti + FloatToStr(dmOdjava.CrmGosti[Iti-1]);
    end;

    Stavek := 'select GOST_ID, NAZIV from GOST where GOST_ID in ('+Gosti+')';

    if izbira('Gost','GOST_ID;NAZIV','dbRecepc',
             ['Gost='+Stavek+';ORDER BY NAZIV;AND UPPER(NAZIV) LIKE ''$%'' ORDER BY NAZIV'],
              Rezultat) then begin
      G_ID:=Rezultat[0];
      G_Naziv:=Rezultat[1];
      Result := true;
    end
    else begin
      G_ID:=0;
      Result:=False;
    end;
  end;

begin
  if not cbZmenjajCRM.Visible then begin
    cbZmenjajCRM.Style.Color := $00D6D6D6;
    cbZmenjajCRM.Style.Font.Style := [];
    Exit;
  end;


  if cbZmenjajCRM.Checked then begin
    cbZmenjajCRM.Style.Color := $00A6D78E;
    cbZmenjajCRM.Style.Font.Style := [fsBold];

    if (Length(dmOdjava.CrmGosti)>2) then begin
      if IzberiCrmGosta then begin
        dmOdjava.tblRacuniGOST_ID.AsFloat := G_ID;
        dmOdjava.tblRacuniCRM_ID.AsFloat := G_ID;
        PreveriKoristi_CRM(false);
      end
      else
        cbZmenjajCRM.Checked := false;
    end
    else begin
      dmOdjava.tblRacuniGOST_ID.AsFloat := dmOdjava.CrmGosti[1];
      dmOdjava.tblRacuniCRM_ID.AsFloat := dmOdjava.CrmGosti[1];
      PreveriKoristi_CRM(false);
    end;

  end
  else begin
    cbZmenjajCRM.Style.Color := $00D6D6D6;
    cbZmenjajCRM.Style.Font.Style := [];

    dmOdjava.tblRacuniGOST_ID.AsFloat := dmOdjava.CrmGosti[0];
    dmOdjava.tblRacuniCRM_ID.AsFloat := dmOdjava.CrmGosti[0];
    PreveriKoristi_CRM(false);
  end;
end;

procedure TfrmOdjava.cbMultiCRMPropertiesChange(Sender: TObject);
begin
  if cbMultiCRM.Checked then begin
    cbMultiCRM.Style.Color := $00A6D78E;
    cbMultiCRM.Style.Font.Style := [fsBold];
  end
  else begin
    cbMultiCRM.Style.Color := $00D6D6D6;
    cbMultiCRM.Style.Font.Style := [];
  end;
end;


procedure TfrmOdjava.PreveriKoristi_CRM(init : boolean);
var Nivo : string;
    Stanje,Vred_obr : double;
    Sob,Oseb : integer;
begin
  pnlKor_CRM.Visible := false;
  btnKoristiPZ.Visible := false;
  btnZmanjsajPZ.Visible := false;

  dmOdjava.KoristiCRM := false;
  dmOdjava.CRM_Stanje := 0;
  dmOdjava.CRM_Vred_obr := 0;
  dmOdjava.CRM_VrKoristi_all := 0;
  dmOdjava.CRM_VrPopust_all := 0;

  dmOdjava.StevOsebRacuna := 0;
  dmOdjava.StevSobRacuna := 0;

  if SAVA_Tocka_prm AND (dmOdjava.tblRacuni['JeCRM'] = 1) AND (dmOdjava.tblRacuniGOST_ID.AsFloat<>0) then begin

    with dmOdjava do begin
{        sql_Kor_CRM.Close;
      sql_Kor_CRM.paramByName('R_id').AsInteger:=tblRacuniRACUN_ID.AsInteger;
      sql_Kor_CRM.paramByName('R_zap').AsInteger:=tblRacuniRACUN_ZAP.AsInteger;
      sql_Kor_CRM.paramByName('Valuta').AsInteger:=KoristiCRM_id_prm;
      sql_Kor_CRM.Open;

      if not sql_Kor_CRM.EOF then begin
        pnlKor_CRM.Visible := true;
      end;
      sql_Kor_CRM.Close; }

      JeCRM_Gost(tblRacuniGOST_ID.AsFloat, Nivo, Stanje);
      lbl_R_vr.Caption := Nivo;
      lbl_K_vr.Caption := FormatFloat('##,###,##0.00', Stanje);

      Vred_obr := VrednostCRM_Obrat_Soba(tblRacuniOBRAT_ID.AsInteger,tblRacuniPROSTOR_ID.AsInteger,
                                    tblRacuniCrmRazred.AsInteger,Int(tblRacuniDATUM_RACUNA.AsDateTime));

      if Stanje > 0   {12.02.2018 Stanje >= Vred_obr} then begin
        KoristiCRM := true;
        pnlKor_CRM.Visible := true;
        btnKoristiPZ.Visible := true;
        btnZmanjsajPZ.Visible := true;
        CRM_Stanje := Stanje;
        CRM_Vred_obr := Vred_obr;

        if (tblRacuniPOPUST_ID_1.AsInteger = PopustCRM_id_prm) then
          CRM_VrPopust_all := tblRacuniZNESEK_POPUST_1.AsFloat
        else if (tblRacuniPOPUST_ID_2.AsInteger = PopustCRM_id_prm) then
          CRM_VrPopust_all := tblRacuniZNESEK_POPUST_2.AsFloat
        else if (tblRacuniPOPUST_ID_3.AsInteger = PopustCRM_id_prm) then
          CRM_VrPopust_all := tblRacuniZNESEK_POPUST_3.AsFloat
        else if (tblRacuniPOPUST_ID_4.AsInteger = PopustCRM_id_prm) then
          CRM_VrPopust_all := tblRacuniZNESEK_POPUST_4.AsFloat;

        try
          dmSQL.Query('select sum(KORISTI_CRM) KORISTI_CRM '+
                      ' from RACUN_STORITVE where RACUN_ID='+IntToStr(tblRacuniRACUN_ID.AsInteger)+
                                            ' and RACUN_ZAP='+IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                                            ' and VRSTA_STORITVE = 3 '+
                                            ' and nvl(KORISTI_CRM,0) <> 0', 'dbRecepc');

          if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('KORISTI_CRM').AsFloat<>0) then begin
            CRM_VrKoristi_all := dmSQL.SQL.FieldByName('KORISTI_CRM').AsFloat;
          end;
        except
        end;

      end;


      if init then begin
        SetLength(dmOdjava.CrmGosti, 0);
        cbMultiCRM.Visible := false;
        cbZmenjajCRM.Visible := false;
      //  cbMultiCRM.Checked := false;
        cbMultiCRMPropertiesChange(self);


        dmSQL.Query('select G.GOST_ID as CRM '+
                     ' from RACUN_PRIJAVE RP '+
                          ' inner join PRIJAVA P on P.PRIJAVA_ID = RP.PRIJAVA_ID '+
                          ' inner join GOST G on G.GOST_ID = P.GOST_ID and G.CRM = 1 '+
                    ' where RP.RACUN_ID='+IntToStr(tblRacuniRACUN_ID.AsInteger), 'dbRecepc');
        if (not dmSQL.Prazno) AND (dmSQL.SQL.RowsAffected > 0) then begin

          SetLength(CrmGosti, Length(CrmGosti)+1);
          CrmGosti[High(CrmGosti)] := dmOdjava.tblRacuniGOST_ID.AsFloat;

          while not dmSQL.SQL.EOF do begin

            SetLength(CrmGosti, Length(CrmGosti)+1);
            CrmGosti[High(CrmGosti)] := dmSQL.SQL.FieldByName('CRM').AsFloat;

            dmSQL.SQL.Next;
          end;

          pnlKor_CRM.Visible := true;
          cbMultiCRM.Visible := true;
          cbMultiCRM.Properties.ReadOnly := StornoPlacila;

        end;
      end;

      pnlKor_CRM.Visible := (Stanje>0) OR (Length(CrmGosti)>1);
      cbZmenjajCRM.Visible := pnlPreklop.Visible and (Length(CrmGosti)>1) and btnRacun_2.Enabled and btnRacun_2.Down;

      if (not init) and (Length(CrmGosti)>1) then begin
        dmOdjava.ImeGosta_1 := dmOdjava.tblRacuniImeGosta.Value;
      end;




      if Podaj_SobOseb_racuna(tblRacuniRACUN_ID.AsInteger, Sob,Oseb) then begin
        dmOdjava.StevOsebRacuna := Oseb;
        dmOdjava.StevSobRacuna := Sob;
      end;

    end;
  end;
end;

procedure TfrmOdjava.ObdelajKoristiCRM(Gor_dol : integer);
var
  Procent,Popust_proc,Popust_znes : Double;
  VrKoristi, K, CRM_Vrednost, CRM_Popust : double;
  VrKoristiStr : string;
  Popust_id, Soba_id, StOseb_PerRoom : LongInt;
  I_ti : Integer;
  Pozicija : Integer;
  Tekst : string;
  Nivo : string;
  Stanje : double;

// Igor 06.06.2017 >>
  function VseNocitveKoriscene : boolean;
  begin
//    Result := true;
    Result := false;     // kontrolira se le v primeru, ko so na raèunu bivanja

//    dmsql.query('select sum(KOLICINA) KOL, sum(KORISTI_CRM) KORISTI_CRM '+
//                 ' from RACUN_STORITVE '+
//                ' where VRSTA_STORITVE = 3 '+
//                  ' and RACUN_ID='+IntToStr(dmOdjava.tblRacuniRACUN_ID.AsInteger)+
//                  ' and RACUN_ZAP='+IntToStr(dmOdjava.tblRacuniRACUN_ZAP.AsInteger), 'dbRecepc');
//    if (not dmsql.Prazno) AND (dmSQL.sql.fieldbyname('KOL').AsInteger <> 0) then
//      //Result := dmSQL.sql.fieldbyname('KOL').AsInteger * dmOdjava.CRM_Vred_obr <=  dmSQL.sql.fieldbyname('KORISTI_CRM').AsFloat;
//      Result := dmSQL.sql.fieldbyname('KOL').AsInteger * dmOdjava.CRM_Vred_obr - dmSQL.sql.fieldbyname('KORISTI_CRM').AsFloat <
//                 dmOdjava.StevOsebRacuna * dmOdjava.CRM_Vred_obr;

  end;
// Igor 06.06.2017 <<

  function SteviloGostovRacuna : Integer;
  begin
    Result := 1;
    dmsql.query('SELECT count(distinct RS.PRIJAVA_ID) CNT '+
                 ' FROM RACUN_STORITVE RS '+
                      ' inner join storitev S on S.VRSTA_STORITVE = RS.VRSTA_STORITVE '+
                                           ' and S.STORITEV_ID = RS.STORITEV_ID '+
                                           ' and S.CENA_NA_SOBO = 1 '+
                      ' inner join prijava p on p.PRIJAVA_ID = RS.PRIJAVA_ID '+
                      ' inner join PREMESTITEV PR ON PR.PRIJAVA_ID = P.PRIJAVA_ID '+
                                               ' AND PR.VRSTA_STORITVE = 3 '+
                                               ' AND PR.STATUS = ''A'''+
                                               ' AND PR.PROSTOR_ID = '+IntToStr(Soba_id)+
                      ' inner join gost g on g.GOST_ID = p.GOST_ID '+
                                       ' and g.DAT_ROJSTVA <= Trunc(SysDate)-365*15 '+
                ' where RS.VRSTA_STORITVE = 3 '+
                  ' and RS.RACUN_ID='+IntToStr(dmOdjava.tblRacuniRACUN_ID.AsInteger)+
                  ' and RS.RACUN_ZAP='+IntToStr(dmOdjava.tblRacuniRACUN_ZAP.AsInteger), 'dbRecepc');
    if (not dmsql.Prazno) AND (dmSQL.sql.fieldbyname('CNT').AsInteger >= 1) then begin

      Result := dmSQL.sql.fieldbyname('CNT').AsInteger;

    end;
  end;


  function VrniVrednosPopusta(Vr : double) : double;
  var
    VrednostPopusta : Double;
  begin
    Result := Vr;

        // znižanje osnovne cene za vrednost popusa
    with dmOdjava do
      if true {ZePodaniPopusti} then begin

        VrednostPopusta := 0;

        sqlStorRacuna.Close;
        sqlStorRacuna.paramByName('Rac').AsInteger:=dmOdjava.tblRacuni_storRACUN_ID.AsInteger;
        sqlStorRacuna.paramByName('Zap').AsInteger:=dmOdjava.tblRacuni_storRACUN_ZAP.AsInteger;
        sqlStorRacuna.paramByName('CRM_biv').AsFloat :=CRM_Vred_obr;
        sqlStorRacuna.paramByName('CRM_val').AsInteger:=KoristiCRM_id_prm;
        sqlStorRacuna.Open;

        sqlStorRacuna.Locate('POZICIJA',dmOdjava.tblRacuni_storPOZICIJA.AsInteger,[]);
        VrednostPopusta := VrednostPopustaStoritve(false,false);

        sqlStorRacuna.Close;

        if VrednostPopusta>0 then
          Result := Result - VrednostPopusta;

      end;


        // Kontrola ali je storitev cena na sobo
    StOseb_PerRoom := 1;

    dmsql.query('SELECT CENA_NA_SOBO FROM STORITEV '+
                ' WHERE VRSTA_STORITVE='+IntToStr(dmOdjava.tblRacuni_storVRSTA_STORITVE.AsInteger) +
                  ' AND STORITEV_ID='+inttostr(dmOdjava.tblRacuni_storSTORITEV_ID.AsInteger),'dbRecepc');
    if (not dmsql.Prazno) AND (dmSQL.sql.fieldbyname('CENA_NA_SOBO').AsInteger = 1) then begin

      Soba_id := StevilkaSobeGosta(dmOdjava.tblRacuni_storPRIJAVA_ID.AsInteger);

      StOseb_PerRoom := SteviloGostovRacuna;

      Result := Result / StOseb_PerRoom;

    end;

  end;

  function PogojiOK : boolean;
  var
    Stavek : string;
  begin
    Result := true;

    if OmejiTabetaTG_TP_PK_prm then begin

      Stavek := 'select distinct NI_CRM '+
                  'from ('+StavekTabetaTG_TP_PK+') T '+
                 'where TIP_GOST_ID='+IntToStr(dmOdjava.tblRacuniTipGosta.AsInteger)+
                  ' and TIP_PROGRAM_ID='+inttostr(dmOdjava.tblRacuniTipPrograma.AsInteger)+
                  ' and TIP_PK_ID='+inttostr(dmOdjava.tblRacuniProdajniKanal.AsInteger)+
                  ' and coalesce(NI_CRM,0) <> 0 ';
      Stavek := StrFunc.Replace(Stavek, ':Obrat', IntToStr(dmOdjava.tblRacuniOBRAT_ID.AsInteger), False);

      dmsql.query(KonvertSQL.Prevedi_SQL(Stavek),'dbRecepc');
      if (not dmSQL.Prazno) AND
         (dmSQL.SQL.FieldByName('NI_CRM').AsInteger = 1) then begin

        SplosnaNapaka(' Prodajni kanal ni veljaven za korišèenje kapljic !!! ');
        Result := false;
      end;

    end
    else begin
      dmsql.Query('SELECT TIP_PK_ID,NI_CRM FROM TIP_PRODKANAL WHERE TIP_PK_ID='+inttostr(dmOdjava.tblRacuniProdajniKanal.AsInteger),'dbRecepc');
      if (not dmSQL.Prazno) AND
         (dmSQL.SQL.FieldByName('TIP_PK_ID').AsInteger = dmOdjava.tblRacuniProdajniKanal.AsInteger) AND
         (dmSQL.SQL.FieldByName('NI_CRM').AsInteger = 1) then begin

         SplosnaNapaka(' Prodajni kanal ni veljaven za korišèenje kapljic !!! ');
         Result := false;
      end;
    end;

    if Result and BlokadaHB_prm then begin

      Stavek := 'select * from ( '+
                'select CENIK_AI, '+
                '       sum(cast(substr(OBROKI,1,1) as float)) Z, '+
                '       sum(cast(substr(OBROKI,2,1) as float)) K, '+
                '       sum(cast(substr(OBROKI,3,1) as float)) V, '+
                '       sum(substr(OBROKI,1,1))||sum(substr(OBROKI,2,1))||sum(substr(OBROKI,3,1)) OBR '+
                'from ( '+
                'select distinct RS.CENIK_AI, S.OBROKI, S.TIP_OBROK '+
                'from RACUN_STORITVE RS '+
                '     join CENIK_SEST CS on CS.CENIK_AI = RS.CENIK_AI and CS.VRSTA_STORITVE=2 '+
                '     join STORITEV S on S.VRSTA_STORITVE = CS.VRSTA_STORITVE and S.STORITEV_ID = CS.STORITEV_ID '+
                'where RS.RACUN_ID = '+inttostr(dmOdjava.tblRacuni_storRACUN_ID.AsInteger) +
                '  and RS.RACUN_ZAP = '+inttostr(dmOdjava.tblRacuni_storRACUN_ZAP.AsInteger) +
                '  and RS.VRSTA_STORITVE = 3 '+
                ') '+
                'group by CENIK_AI '+
                ') '+
                'where (K=0 and V=0) or (K=1 and V=1) ';

      dmsql.Query(Stavek,'dbRecepc');
      if (not dmSQL.Prazno) then begin

         SplosnaNapaka(' Korišèenje kapljic je dovoljeno samo pod pogojem, da imajo celoten termin bivanja storitev HB !!! ');
         Result := false;
      end;
    end;

  end;

  function KolicinaNocitev : integer;
  begin
    Result := Trunc(dmOdjava.tblRacuni_storKOLICINA.AsFloat);

    dmsql.query('select sum(KOLICINA) KOL '+
                 ' from RACUN_STORITVE '+
                ' where VRSTA_STORITVE = 3 '+
                  ' and RACUN_ID='+IntToStr(dmOdjava.tblRacuniRACUN_ID.AsInteger)+
                  ' and RACUN_ZAP='+IntToStr(dmOdjava.tblRacuniRACUN_ZAP.AsInteger), 'dbRecepc');
    if (not dmsql.Prazno) AND (dmSQL.sql.fieldbyname('KOL').AsInteger <> 0) then
      Result := dmSQL.sql.fieldbyname('KOL').AsInteger;

  end;

  function Kolicina_OK : boolean;
  begin
    Result := false;

    if dmOdjava.tblRacuni_storVRSTA_STORITVE.AsInteger = 3 then
      Result := (K < KolicinaNocitev) and
                (
                  ((Gor_dol>0) and
                   (dmOdjava.tblRacuni_storKOLICINA.AsFloat * StOseb_PerRoom * dmOdjava.CRM_Vred_obr >
                    dmOdjava.tblRacuni_storKORISTI_CRM.AsFloat)
                  ) OR
                  ((Gor_dol<0) and
                  (dmOdjava.tblRacuni_storKORISTI_CRM.AsFloat > 0)
                  )
                )
//      Result := K <{=!!!} ({dmOdjava.tblRacuni_storKOLICINA.AsFloat} KolicinaNocitev * StOseb_PerRoom)
    else
      Result := K <=  dmOdjava.tblRacuni_storKOLICINA.AsFloat;
  end;

begin
  with dmOdjava do begin
    try
      if (tblRacuni_storVRED_CRM.AsFloat <> 0) AND (tblRacuni_storCENA_CRM.AsFloat <> 0) AND PogojiOK then begin

        I_ti := 0;
        Popust_id   := PopustCRM_id_prm;
        Popust_proc := 0;
        Popust_znes := 0;
        VrKoristi := 0;


        if (tblRacuniPOPUST_ID_1.AsInteger = Popust_id) then
          I_ti := 1
        else if (tblRacuniPOPUST_ID_2.AsInteger = Popust_id) then
          I_ti := 2
        else if (tblRacuniPOPUST_ID_3.AsInteger = Popust_id) then
          I_ti := 3
        else if (tblRacuniPOPUST_ID_4.AsInteger = Popust_id) then
          I_ti := 4;

        if I_ti = 0 then begin
          if (tblRacuniPOPUST_ID_1.AsInteger = 0) OR (tblRacuniPOPUST_ID_1.AsInteger = Popust_id) then
            I_ti := 1
          else if (tblRacuniPOPUST_ID_2.AsInteger = 0) OR (tblRacuniPOPUST_ID_2.AsInteger = Popust_id) then
            I_ti := 2
          else if (tblRacuniPOPUST_ID_3.AsInteger = 0) OR (tblRacuniPOPUST_ID_3.AsInteger = Popust_id) then
            I_ti := 3
          else if (tblRacuniPOPUST_ID_4.AsInteger = 0) OR (tblRacuniPOPUST_ID_4.AsInteger = Popust_id) then
            I_ti := 4;
        end;

        if tblRacuni_storVRSTA_STORITVE.AsInteger = 3 then
          CRM_Vrednost := CRM_Vred_obr
        else
          CRM_Vrednost := CenaStoritve(tblRacuni_storCENIK_AI.AsInteger,KoristiCRM_id_prm);

        if CRM_Vrednost=0 then begin
          SplosnaNapaka(' Obraèunska vrednost kapljic ni definirana! ');
          Exit;
        end;


        // Kontrola ali je storitev cena na sobo
        CRM_Popust := VrniVrednosPopusta(tblRacuni_storCENA_CRM.AsFloat);

        if tblRacuni_storKORISTI_CRM.AsFloat <> 0 then begin
          K := (tblRacuni_storKORISTI_CRM.AsFloat / CRM_Vrednost) + Gor_dol;
          VrKoristi   := CRM_Vrednost * K;
          Popust_znes := CRM_Popust * K;
        end
        else begin
          K := Gor_dol;
          VrKoristi   := CRM_Vrednost * K;
          Popust_znes := CRM_Popust * K;
        end;

        if (I_ti > 0) AND (Popust_id <> 0) AND Popust_OK(Popust_id, Procent) AND
           (K >= 0) AND Kolicina_OK AND
//           (K >= 0) AND (K <{=!!!} (tblRacuni_storKOLICINA.AsFloat * StOseb_PerRoom)) AND
           ((Gor_dol<0) OR ( (CRM_VrKoristi_all + (CRM_Vrednost * Gor_dol)) <= CRM_Stanje)) then begin

          IzvediPreracun(false);

          CRM_VrKoristi_all := CRM_VrKoristi_all + (CRM_Vrednost * Gor_dol);
          CRM_VrPopust_all  := CRM_VrPopust_all  + (CRM_Popust * Gor_dol);

          if CRM_VrPopust_all > 0 then
            Postavi_I_ti_Popust(I_ti,Popust_id,Popust_proc,CRM_VrPopust_all,false)
          else
            Pocisti_I_ti_Popust(I_ti);

//          tblRacuni_stor.Edit;
//          tblRacuni_storKORISTI_CRM.AsFloat := VrKoristi;
//          tblRacuni_stor.Post;
          str(VrKoristi:16:5,VrKoristiStr);
          dmSQL.Exec('update RACUN_STORITVE set KORISTI_CRM='+VrKoristiStr+
                     ' where RACUN_ID='+IntToStr(dmOdjava.tblRacuni_storRACUN_ID.AsInteger)+
                       ' and RACUN_ZAP='+IntToStr(dmOdjava.tblRacuni_storRACUN_ZAP.AsInteger)+
                       ' and POZICIJA='+IntToStr(dmOdjava.tblRacuni_storPOZICIJA.AsInteger), 'dbRecepc');
          Pozicija := dmOdjava.tblRacuni_storPOZICIJA.AsInteger;
          dmOdjava.OdpriRacunStoritve;
          dmOdjava.tblRacuni_stor.Locate('RACUN_ID;RACUN_ZAP;POZICIJA',
                                         VarArrayOf([dmOdjava.tblRacuni['RACUN_ID'],dmOdjava.tblRacuni['RACUN_ZAP'],Pozicija]),[]);


//          PostaviSkupneVrednosti;
          DolociZnesekSkupajRacuna;

// Igor 06.06.2017 >>
          if (Gor_dol=1) AND BlokadaEnaNocitev_prm AND VseNocitveKoriscene then begin
            SplosnaNapaka(' Na raèunu mora ostati ena plaèljiva noèitev posameznega gosta !!! ');
            //SplosnaNapaka(' Na raèunu mora ostati ena plaèljiva noèitev !!! ');
            ObdelajKoristiCRM(-1);
          end
          else if tblRacuniZNESEK_RACUNA.Value <= 0 then begin
            SplosnaNapaka(' Znesek raèuna mora biti veèji od 0 !!! ');
            ObdelajKoristiCRM(-1);
          end;
// Igor 06.06.2017 <<

        end;

        PostaviDostopPopustov;

      end;

    except
      if Prevedi_prm then
        Tekst := 'Napaka pri zapisu PZ popusta!'
      else
        Tekst := 'Napaka pri zapisu PZ popusta!';

      SplosnaNapaka(Tekst);
    end;
  end;
end;

procedure TfrmOdjava.btnKoristiPZClick(Sender: TObject);
var
  Pozicija : Integer;
begin
// Igor 30.12.2013 >>
  Pozicija := dmOdjava.tblRacuni_storPOZICIJA.AsInteger;
  dmOdjava.OdpriRacunStoritve;
  dmOdjava.tblRacuni_stor.Locate('RACUN_ID;RACUN_ZAP;POZICIJA',
                                 VarArrayOf([dmOdjava.tblRacuni['RACUN_ID'],dmOdjava.tblRacuni['RACUN_ZAP'],Pozicija]),[]);
// Igor 30.12.2013 <<

  ObdelajKoristiCRM(1);
end;

procedure TfrmOdjava.btnZmanjsajPZClick(Sender: TObject);
var
  Pozicija : Integer;
begin
  Pozicija := dmOdjava.tblRacuni_storPOZICIJA.AsInteger;
  dmOdjava.OdpriRacunStoritve;
  dmOdjava.tblRacuni_stor.Locate('RACUN_ID;RACUN_ZAP;POZICIJA',
                                 VarArrayOf([dmOdjava.tblRacuni['RACUN_ID'],dmOdjava.tblRacuni['RACUN_ZAP'],Pozicija]),[]);

  ObdelajKoristiCRM(-1);
end;

procedure TfrmOdjava.SpeedButton3Click(Sender: TObject);
begin
  frmBallyGost.Panel1.Caption := 'Izbira gosta - plaènik';
  frmBallyGost.Operac_PPop := false;
  frmBallyGost.ShowModal;
end;

procedure TfrmOdjava.grdStoritevDrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
begin
  if SAVA_Tocka_prm AND (dmOdjava.tblRacuni['JeCRM'] = 1) AND (dmOdjava.tblRacuniGOST_ID.AsFloat<>0) AND
     (dmOdjava.tblRacuni_storVRED_CRM.AsFloat <> 0) then

    with Sender as TDBGrid do begin
      if (State <> [gdSelected]) AND (State <> [gdSelected,gdFocused]) then
        Canvas.Font.Color:= clGreen;
      if (Column.FieldName <> 'KORISTI_CRM') AND (Column.FieldName <> 'VRED_CRM') then
       Canvas.Font.Style := [fsBold];
      DefaultDrawColumnCell(Rect,DataCol,Column,State);
    end;

end;

procedure TfrmOdjava.PostaviPodatkeRacuna;
begin
  with dmOdjava do begin
    PostaviStatusInZaporedRacuna(0);
    if Deljeni then begin
      if btnRacun_1.Down then
        Bookmark_1 := tblRacuni.Bookmark
      else
        Bookmark_2 := tblRacuni.Bookmark;
    end
    else begin
      Bookmark_1 := tblRacuni.Bookmark;
      Bookmark_2 := tblRacuni.Bookmark;
    end;
    dmOdjava.tblRacuni.Edit;
    dmOdjava.OdpriRacunStoritve;
  end;
end;

procedure TfrmOdjava.PostaviBurgerMenu;
var i : Integer;
begin
(*
*)
 catMenuItems.Categories[0].items.Clear;
 i:=0;
 catMenuItems.Categories[0].Items.Add;
 catMenuItems.Categories[0].Items[i].Action:=actClose;
 if not Rekreacija_prm then begin
 inc(i);
 catMenuItems.Categories[0].Items.Add;
 catMenuItems.Categories[0].Items[i].Action:=actPosobi;
 inc(i);
 catMenuItems.Categories[0].Items.Add;
 catMenuItems.Categories[0].Items[i].Action:=actPoimenugosta;
 inc(i);
 catMenuItems.Categories[0].Items.Add;
 catMenuItems.Categories[0].Items[i].Action:=actPredpl_PoSobi;
 inc(i);
 catMenuItems.Categories[0].Items.Add;
 catMenuItems.Categories[0].Items[i].Action:=actPredpl_PoGostu;
 inc(i);
 catMenuItems.Categories[0].Items.Add;
 catMenuItems.Categories[0].Items[i].Action:=actDeljeni_poSobi;
 inc(i);
 catMenuItems.Categories[0].Items.Add;
 catMenuItems.Categories[0].Items[i].Action:=actDeljeni_poGostu;
 inc(i);
 catMenuItems.Categories[0].Items.Add;
 catMenuItems.Categories[0].Items[i].Action:=actPredplaciladeljeniposobi;
 inc(i);
 catMenuItems.Categories[0].Items.Add;
 catMenuItems.Categories[0].Items[i].Action:=actPredplailadeljenipogostu;
 inc(i);
 catMenuItems.Categories[0].Items.Add;
 catMenuItems.Categories[0].Items[i].Action:=actOdjavagostainprenos;
 inc(i);
 catMenuItems.Categories[0].Items.Add;
 catMenuItems.Categories[0].Items[i].Action:=actOdjavagosta;
 inc(i);
 catMenuItems.Categories[0].Items.Add;
 catMenuItems.Categories[0].Items[i].Action:=actAutomatskaodjava;
 if Auto_Agenc_prm then Begin
   inc(i);
   catMenuItems.Categories[0].Items.Add;
   catMenuItems.Categories[0].Items[i].Action:=actSamodejnaodjavaagencij;
 End;
 inc(i);
 catMenuItems.Categories[0].Items.Add;
 catMenuItems.Categories[0].Items[i].Action:=actPlaciloposameznestoritve;
 inc(i);
 catMenuItems.Categories[0].Items.Add;
 catMenuItems.Categories[0].Items[i].Action:=actPosameznestoritvepogostu;
 inc(i);
 catMenuItems.Categories[0].Items.Add;
 catMenuItems.Categories[0].Items[i].Action:=actProstiHotel_soba;
 inc(i);
 catMenuItems.Categories[0].Items.Add;
 catMenuItems.Categories[0].Items[i].Action:=actProstiHotel_gost;
 end;
 inc(i);
 catMenuItems.Categories[0].Items.Add;
 catMenuItems.Categories[0].Items[i].Action:=actProstiZunanji;
 if Pavsal_prm then Begin
   inc(i);
   catMenuItems.Categories[0].Items.Add;
   catMenuItems.Categories[0].Items[i].Action:=actSamodejnasestavapavsalov;
 End;
 if Stacionar_prm then begin
   inc(i);
   catMenuItems.Categories[0].Items.Add;
   catMenuItems.Categories[0].Items[i].Action:=actSamodejnasestavastacionarjev;
 end;
 inc(i);
 catMenuItems.Categories[0].Items.Add;
 catMenuItems.Categories[0].Items[i].Action:=actPavsal;
 if Rekreacija_prm then begin
   inc(i);
   catMenuItems.Categories[0].Items.Add;
   catMenuItems.Categories[0].Items[i].Action:=actProstiracunpogostu;
 end;

 i:=0;
 catMenuItems.Categories[1].items.Clear;
 catMenuItems.Categories[1].Items.Add;
 catMenuItems.Categories[1].Items[i].Action:=actStornijanjeracuna;
 if SpremembaPlacila_prm then  Begin
   inc(i);
   catMenuItems.Categories[1].Items.Add;
   catMenuItems.Categories[1].Items[i].Action:=actSpremembaplacila;
 End;
 inc(i);
 catMenuItems.Categories[1].Items.Add;
 catMenuItems.Categories[1].Items[i].Action:=actStorniranjezakljucenegaracuna;

 i:=0;
 catMenuItems.Categories[2].items.Clear;
 catMenuItems.Categories[2].Items.Add;
 catMenuItems.Categories[2].Items[i].Action:=actOPostevilkiracuna;
 inc(i);
 catMenuItems.Categories[2].Items.Add;
 catMenuItems.Categories[2].Items[i].Action:=actOPoimenugosta;
 inc(i);
 catMenuItems.Categories[2].Items.Add;
 catMenuItems.Categories[2].Items[i].Action:=actODanasnjiracuni;
 if Mirovanje_prm then Begin
   inc(i);
   catMenuItems.Categories[2].Items.Add;
   catMenuItems.Categories[2].Items[i].Action:=actORacunivmirovanju1;
   inc(i);
   catMenuItems.Categories[2].Items.Add;
   catMenuItems.Categories[2].Items[i].Action:=actORacunivmirovanju2;
 End;
 inc(i);
 catMenuItems.Categories[2].Items.Add;
 catMenuItems.Categories[2].Items[i].Action:=actOOsvezitevracunov;
 if Fiskal_prm OR FiskalDLL_prm then Begin
   inc(i);
   catMenuItems.Categories[2].Items.Add;
   catMenuItems.Categories[2].Items[i].Action:=actOPrenosraunovRETA1;
   if FiskalDLL_prm AND FiskalSI_prm then
      actOPrenosraunovRETA1.Caption:= 'Prenos raèunov --> FURS';
 End;
 inc(i);
 catMenuItems.Categories[2].Items.Add;
 catMenuItems.Categories[2].Items[i].Action:=actOGostispodanoKK;

end;

procedure TfrmOdjava.LoadOpombe;
var
  OpombeParams: TOpombeParameters;
  doRefresh: Boolean;
  id,id1, CenikId : Integer;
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

      Dovoljenje_TekocaOseba := dmOdjava.TekocaOseba;
      Pogled_FilterPoTipu := True;
      Pogled_FilterPoIzvoru := True;
      Pogled_OmogociZgoscenPogled := false;
      Pogled_ZgoscenPogledPrivzeto := true;
      Pogled_DatumVnosaDanesMinusDni := false;
//      Pogled_DatumVnosaDanesMinusDniStevilo := 730;  // To je za omejitev za danes minus število dni od vnosa opombe.
      STRM_SamoDoloceneDestinacije := NaborDestinacija_prm; //UrejanjeSamoDolocenihDestinacijSeznam_prm;
      STRM_RecepZdravParameter := Recepc_Zdrav_prm;
      STRM_TekociObrat := TekociObrat;

      if dmOdjava.tblRacuniRACUN_ID.AsInteger > 0 then
        PrivzetiIzvorZaDodajanje  := 7;
      DovoliDodajanjeZaRazlicneIzvore := False;
//      Pogled_FilterPoTipuPrivzeto := 3;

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
    if Assigned(frmOpombeRacun) // Definirano v private od forme
      then doRefresh := True
      else doRefresh := False;

    // Naredimo novo instanco forme
    if doRefresh = False then frmOpombeRacun := TfrmROpombe.Create(pnlOpombeRacun);

    // Pripravimo parametre za podatke
    // Ker gre za iz veè razliènih virov uporabimo frmOpombeRezervacije.TOpombeInputIDsList objekt
    frmOpombeRacun.TOpombeInputIDsListClear;


    if dmOdjava.tblRacuniRACUN_ID.AsInteger > 0 then begin
      dmsql.query('SELECT CENIK.POGODBA_ID '+
                   ' FROM RACUN_STORITVE '+
                        ' inner join CENIK on CENIK.CENIK_AI = RACUN_STORITVE.CENIK_AI '+
                   'WHERE RACUN_STORITVE.RACUN_ID='+IntToStr(dmOdjava.tblRacuniRACUN_ID.AsInteger)+
                   ' AND RACUN_STORITVE.RACUN_ZAP='+IntToStr(dmOdjava.tblRacuniRACUN_ZAP.AsInteger)+
                   ' AND RACUN_STORITVE.VRSTA_STORITVE=3 ', 'dbRecepc');
      CenikId := dmSQL.SQL.FieldByName('POGODBA_ID').AsInteger;
    end
    else
      CenikId := 0;

    id := -1;
    if (CenikId > 0)
      then id := CenikId
      else id := -1;
    if id > 0 then frmOpombeRacun.TOpombeInputIDsListAdd(1, id, 0);  // Parametri za cenik

    id := -1;
    if (dmOdjava.StRezerv > 0)
      then id := dmOdjava.StRezerv
      else id := -1;
    if id > 0 then frmOpombeRacun.TOpombeInputIDsListAdd(3, id, 0);  // Parametri za rezervacijo

    id1 := -1;
    if (dmOdjava.StDolocila > 0)
      then id1 := dmOdjava.StDolocila
      else id1 := -1;
    if (id > 0) AND (id1 > 0) then frmOpombeRacun.TOpombeInputIDsListAdd(4, id, id1);  // Parametri za doloèilo

    id := -1;
    if (dmOdjava.StPogodbe > 0)
      then id := dmOdjava.StPogodbe
      else id := -1;
    if id > 0 then frmOpombeRacun.TOpombeInputIDsListAdd(2, id, 0);  // Parametri za pogodbo

    id := -1;
    if (dmOdjava.tblRacuniPRIJAVA_ID.AsInteger > 0)
      then id := dmOdjava.tblRacuniPRIJAVA_ID.AsInteger
      else id := -1;
    if id > 0 then frmOpombeRacun.TOpombeInputIDsListAdd(5, id, 0);  // Parametri za prijavo

    id := -1;
    if (dmOdjava.tblRacuniGOST_ID.AsFloat > 0)
      then id := Trunc(dmOdjava.tblRacuniGOST_ID.AsFloat)
      else id := -1;
    if id > 0 then frmOpombeRacun.TOpombeInputIDsListAdd(6, id, 0);  // Parametri za gosta

    id := -1;
    if (dmOdjava.tblRacuniRACUN_ID.AsInteger >= 0)
      then id := dmOdjava.tblRacuniRACUN_ID.AsInteger
      else id := -1;
    if id >= 0 then frmOpombeRacun.TOpombeInputIDsListAdd(7, id, 0);  // Parametri za gosta


    // Glede na to ali forma že obstaja naredimo refresh ali novi load
    if doRefresh then begin
      OpombeParams.Pogled_ZgoscenPogledPrivzeto := frmOpombeRacun.sbCondensedView.Down;
      frmOpombeRacun.OsveziOpombe(OpombeParams);       // Parametri opomb
    end
    else
      frmOpombeRacun.NaloziOpombe(OpombeParams,       // Parametri opomb
                                             pnlOpombeRacun);  // Panela v katero se bo naložila opomba
//    DebugMsg('NALAGANJE OPOMB');
  end;
end;

procedure TfrmOdjava.RocniVpisAvansa;

  procedure KontrolirajAkontacijo_stor;
  var
    Tekst : string;

    procedure VpisiStoritev;
    var
      Pozic : Integer;
      Znesek : Double;
      ZnesekStr,proc_str : string;
      Tarifa : integer;
      Procent : Double;
    begin
      with dmOdjava,dmStor_Cenik do begin
        PodajTarifoInProcentStoritve(VrstaStor_avans_prm,StorId_Kavans_prm, Tarifa, Procent);

        Znesek := -sqlAkontacija['ZNESEK'];
        if sqlAkontacija['VALUTA_ID'] <> VodilnaValuta_prm then
          Znesek := Tolarska_Cena(Znesek,sqlAkontacija['VALUTA_ID']);

// Igor 03.07.2013 DDV >>
        if (sqlAkontacija['DAVEK_PROC'] <> null) and (Procent <> sqlAkontacija['DAVEK_PROC']) then
          Procent := sqlAkontacija['DAVEK_PROC'];
// Igor 03.07.2013 DDV <<

        str(Znesek:16:5,ZnesekStr);
        str(Procent:13:2,proc_str);

        Pozic := NovaPozicija(tblRacuniRACUN_ID.AsInteger,tblRacuniRACUN_ZAP.AsInteger);

        dmSQL.Exec('insert into RACUN_STORITVE '+
                   '(RACUN_ID,RACUN_ZAP,POZICIJA,VEZA_ID,VRSTA_STORITVE,STORITEV_ID,CENA_SIT,CENA_VLT,KOLICINA,VALUTA_ID,OBRAT_ID,STR_MESTO_ID,STATUS,TARIFA_ID,DAVEK_PROC,'+
                    'DRZAVA_ID,TIP_GOST_ID,TIP_PROGRAM_ID,TIP_PK_ID,OBLIKA_STORITVE,IZPIS_DANE,PRIJAVA_ID) '+
                   'values ('+IntToStr(tblRacuniRACUN_ID.AsInteger)+','+
                              IntToStr(tblRacuniRACUN_ZAP.AsInteger)+','+
                              IntToStr(Pozic)+','+
                              IntToStr(sqlAkontacija['VEZA_ID'])+','+
                              IntToStr(VrstaStor_avans_prm)+','+
                              IntToStr(StorId_Kavans_prm)+','+
                              ZnesekStr+','+'0'+','+
                              '1'+','+
                              IntToStr(VodilnaValuta_prm)+','+
                              IntToStr(tblRacuniOBRAT_ID.AsInteger)+','+
                              IntToStr(tblRacuniOBRAT_ID.AsInteger)+','+
                              '99'+','+
                              IntToStr(Tarifa)+','+
                              proc_str+','+
                              IntToStr(tblRacuniDrzava.AsInteger)+','+
                              IntToStr(tblRacuniTipGosta.AsInteger)+','+
                              IntToStr(tblRacuniTipPrograma.AsInteger)+','+
                              IntToStr(tblRacuniProdajniKanal.AsInteger)+','+
                              IntToStr(0)+','+
                              IntToStr(0)+','+
                              IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+')', 'dbRecepc');

        VpisiStoritevPrijavi(VrstaStor_avans_prm,StorId_Kavans_prm,0, 1, Znesek, 0,0, tblRacuniOBRAT_ID.AsInteger);

        dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                         'VPIS KORIŠÈENEGA AVANSA    - R:'+
                         IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                         IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                         ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                         ' - '  +ImeGosta_1);

      end;
    end;

    procedure PodajPodatkeGosta;
    begin
      if dmOdjava.tblRacuniHOTEL_PROST.AsInteger=2 then begin

        dmSQL.Query('select NAZIV_OSEBA from REZERVACIJA '+
                     ' where REZERVACIJA_ID='+IntToStr(StRezervAvans), 'dbRecepc');
        if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('NAZIV_OSEBA').AsString <> '') then begin
          dmOdjava.tblRacuniNAZIV_GOST.AsString := dmSQL.SQL.FieldByName('NAZIV_OSEBA').AsString + ' Rez:' +IntToStr(StRezervAvans);
          dmOdjava.ImeGosta_1 := dmOdjava.tblRacuniNAZIV_GOST.AsString;

        end;
      end;
    end;

  begin
    with dmOdjava do begin
      {DateTimeToString(NowStr, 'dd.mm.yyyy hh:nn:ss' , Now);}

      try
        sqlAkontacija.Close;
        sqlAkontacija.SQL.Clear;
        sqlAkontacija.SQL.Add('select RACUN_STORITVE.VEZA_ID, RACUN_STORITVE.VALUTA_ID, AV_DDV.DAVEK_PROC, '+
                                     'sum (RACUN_STORITVE.KOLICINA * RACUN_STORITVE.CENA_SIT) as ZNESEK '+
                               ' from RACUN_STORITVE, '+
                                    '(select VEZA_ID, DAVEK_PROC from RACUN_STORITVE '+
                                     ' where VRSTA_STORITVE='+IntToStr(VrstaStor_avans_prm)+' and STORITEV_ID='+IntToStr(StorId_avans_prm)+') AV_DDV '+
                              ' where RACUN_STORITVE.VEZA_ID = AV_DDV.VEZA_ID(+) '+
                                ' and RACUN_STORITVE.VEZA_ID in (select RACUNI_PLACILA.RACUN_ID '+
                                                                 ' from RACUNI_PLACILA, RACUNI '+
                                                                ' where RACUNI.DAVCNASTEVILKA is null '+
                                                                  ' and RACUNI.RACUN_ID <> 0 '+
                                                                  ' and RACUNI_PLACILA.RACUN_ID = RACUNI.RACUN_ID '+
                                                                  ' and RACUNI_PLACILA.RACUN_ZAP = RACUNI.RACUN_ZAP '+
                                                                  ' and RACUNI_PLACILA.STATUS <> 3 '+
                                                                  ' and RACUNI_PLACILA.REZERVACIJA_ID='+IntToStr(StRezervAvans)+')'+
                              ' and RACUN_STORITVE.STATUS<>3 '+
                              ' group by RACUN_STORITVE.VEZA_ID,RACUN_STORITVE.VALUTA_ID,AV_DDV.DAVEK_PROC');
        sqlAkontacija.Open;

        while not sqlAkontacija.EOF do begin

          if sqlAkontacija['ZNESEK'] <> 0 then
            VpisiStoritev;

          sqlAkontacija.Next;
        end;
        sqlAkontacija.Close;

        PodajPodatkeGosta;


      except
        if Prevedi_prm then
          Tekst := 'Greška kot kontrole akontacije!'
        else
          Tekst := 'Napaka pri kontroli akontacije!';

        SplosnaNapaka(Tekst);
      end;

      OdpriRacunStoritve;
//          tblRacuni_stor.Locate('RACUN_ID;RACUN_ZAP;POZICIJA',
//                                VarArrayOf([tblRacuni['RACUN_ID'],tblRacuni['RACUN_ZAP'],Pozic]),[]);

      IzracunajSkupajStoritve;
      frmOdjava.PostaviSkupneVrednosti;


    end;
  end;

begin
//    ----  roèni zapis avansa
  if MessageDlg(PrevedenTekst('Potrdi korišèenje avansnega raèuna'),
                      mtWarning,[mbYes,mbNo],0)=mrYes then
    KontrolirajAkontacijo_stor;

end;


procedure TfrmOdjava.edAvansExit(Sender: TObject);
var
  OK : boolean;
begin
  if (ActiveControl=nil) OR (ActiveControl=btnCancel) then Exit;

  with dmOdjava do begin
    try
      StRezervAvans := StrToInt(edAvans.Text);
      TekstAvans.Caption := '';

      OK := false;

      sqlAkontacija.Close;
      sqlAkontacija.SQL.Clear;
      sqlAkontacija.SQL.Add('select R.DOKUMENT_ID, RACUN_STORITVE.VEZA_ID, R.NAZIV_GOST, '+
                                   'sum (RACUN_STORITVE.KOLICINA * RACUN_STORITVE.CENA_SIT) as ZNESEK '+
                             ' from RACUN_STORITVE '+
                                  ' left outer join (select VEZA_ID, DAVEK_PROC from RACUN_STORITVE '+
                                                    ' where VRSTA_STORITVE='+IntToStr(VrstaStor_avans_prm)+' and STORITEV_ID='+IntToStr(StorId_avans_prm)+') AV_DDV on AV_DDV.VEZA_ID = RACUN_STORITVE.VEZA_ID '+
                                  ' left outer join RACUNI R on R.RACUN_ID = RACUN_STORITVE.VEZA_ID '+
                            ' where RACUN_STORITVE.VEZA_ID in (select RACUNI_PLACILA.RACUN_ID '+
                                                               ' from RACUNI_PLACILA, RACUNI '+
                                                              ' where RACUNI.DAVCNASTEVILKA is null '+
                                                                ' and RACUNI.RACUN_ID <> 0 '+
                                                                ' and RACUNI_PLACILA.RACUN_ID = RACUNI.RACUN_ID '+
                                                                ' and RACUNI_PLACILA.RACUN_ZAP = RACUNI.RACUN_ZAP '+
                                                                ' and RACUNI_PLACILA.STATUS <> 3 '+
                                                                ' and RACUNI_PLACILA.REZERVACIJA_ID='+IntToStr(StRezervAvans)+')'+
                            ' and RACUN_STORITVE.STATUS<>3 '+
                            ' group by R.DOKUMENT_ID, R.NAZIV_GOST, RACUN_STORITVE.VEZA_ID');
      sqlAkontacija.Open;


      while not sqlAkontacija.EOF do begin

        if sqlAkontacija['ZNESEK'] <> 0 then begin
          OK := true;
          TekstAvans.Caption := TekstAvans.Caption +
                                'Avansni raèun: ' + sqlAkontacija.FieldByName('DOKUMENT_ID').AsString +
                                '  Ime gosta: '     + sqlAkontacija.FieldByName('NAZIV_GOST').AsString +
                                '  Znesek: '        + FormatFloat('###,###,##0.00',sqlAkontacija['ZNESEK'])+#13#10;
        end;

        sqlAkontacija.Next;
      end;
      sqlAkontacija.Close;

      BtnOK.Enabled := OK;
      if OK then
        BtnOK.SetFocus
      else begin
        TekstAvans.Caption := 'Ni podatka';
        BtnCancel.SetFocus;
      end;


    except
      ActiveControl := edAvans;
    end;
  end;
end;

procedure TfrmOdjava.pnl_avansShow(Sender: TObject);
begin
  if ReadOnly then begin
    pnl_avans.Hide;
  end
  else begin
    if dmOdjava.StRezerv<>0 then begin
      StRezervAvans := dmOdjava.StRezerv;
      edAvans.Text := IntToStr(StRezervAvans);
    end
    else begin
      StRezervAvans := 0;
      edAvans.Text := '';
    end;
    edAvans.SetFocus;
    TekstAvans.Caption := '';
    BtnOK.Enabled := true;
  end;
end;

procedure TfrmOdjava.BtnOKClick(Sender: TObject);
begin
  RocniVpisAvansa;
  pnl_avans.Hide;
end;

procedure TfrmOdjava.btnAvansiClick(Sender: TObject);
begin
  pnl_avans.Show;
end;

procedure TfrmOdjava.BtnCancelClick(Sender: TObject);
begin
  pnl_avans.Hide;
end;



end.


