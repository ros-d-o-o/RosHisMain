unit DialogPlahta_kred;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  StdCtrls, Mask, Buttons, ExtCtrls, ComCtrls, Db, Grids, Wwquery, Menus, 
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  { element premika }
  TElPremik = class
    Rezervacija  : Integer;
    Dolocilo     : Integer;
    TipSobe1     : Integer;
    Soba1        : Integer;
    TipSobe2     : Integer;
    Soba2        : Integer;
    constructor Create(R,D,T1,S1,T2,S2:Integer);
  end;

  TElPrebukiran = class
    Datum   : TDateTime;
    TipSobe : Integer;
    Kol     : Integer;
    constructor Create(D:TDateTime;T,K:Integer);
  end;


  TPodatkiCelice = class
    Naziv       : string[50];
    Status      : LongInt;
    Barva       : LongInt;
    Prijava     : LongInt;
    Rezervacija : LongInt;
    Dolocilo    : LongInt;
    Spol        : string[1];
    Zaseda      : string[1];
    xZac, xKon, yZac, yKon : LongInt;
    constructor Create(Naz:string;Stat,B,P,R,D:Integer;S,Z:string;X1,X2,Y1,Y2:Integer);
    procedure Update(Naz:string;Stat,B,P,R,D:Integer;S,Z:string;X1,X2,Y1,Y2:Integer);
  end;
{
Status: 1  - prijava
        2  - potrjena rezervacija - fizièna
        16 - pogodbena rezervacija - fizièna - A
        18 - opcija - rezervacija - fizièna - O
        3  - nepotrjena rezervacija - fizièna
        12 - ponudbena rezervacija - fizièna - U
        13 - informativna rezervacija - fizièna - I
        20 - fiksirana soba
        4  - potrjena rezervacija
        17 - pogodbena rezervacija - A
        19 - opcija rezervacija - O
        5  - nepotrjena rezervacija
        14 - ponudbena rezervacija - U
        15 - informativna rezervacija - I
        6  - blokirana soba
        7  - zakup sobe
        8  - zakup
        99 - neuporabna
----------------------------
Status: 1  - prijava
        2  - potrjena rezervacija - fizièna
        4  - potrjena rezervacija
        6  - blokirana soba
        7  - zakup sobe
        8  - zakup
        99 - neuporabna

Barva:  1  - prijava
        2  - potrjena rezervacija - fizièna
        16 - pogodbena rezervacija - fizièna - A
        18 - opcija - rezervacija - fizièna - O
        3  - nepotrjena rezervacija - fizièna
        12 - ponudbena rezervacija - fizièna - U
        13 - informativna rezervacija - fizièna - I
        4  - potrjena rezervacija
        17 - pogodbena rezervacija - A
        19 - opcija rezervacija - O
        5  - nepotrjena rezervacija
        14 - ponudbena rezervacija - U
        15 - informativna rezervacija - I
        6  - blokirana soba
        7  - zakup sobe
        8  - zakup
        99 - neuporabna

Barva:  1  - prijava
        2  - potrjena rezervacija - fizièna
        3  - nepotrjena rezervacija - fizièna
        4  - potrjena rezervacija
        5  - nepotrjena rezervacija
        6  - blokirana soba
        7  - zakup sobe
        8  - zakup
        14 - ponudbena rezervacija - U
        15 - informativna rezervacija - I
        12 - ponudbena rezervacija - fizièna - U
        13 - informativna rezervacija - fizièna - I
        16 - pogodbena rezervacija - fizièna - A
        18 - opcija - rezervacija - fizièna - O
        17 - pogodbena rezervacija - A
        19 - opcija rezervacija - O
        20 - fiksirana soba
        99 - neuporabna


}
const MaxSteviloObjektov=1;//to je za drag

type
  TdlgPlahta_kred = class(TForm)
    StatusBar: TStatusBar;
    pnlGlava: TPanel;
    Panel1: TPanel;
    pnlKategorija: TPanel;
    Label1: TLabel;
    cbKategorija: TComboBox;
    Mreza: TStringGrid;
    sqlsobe: TFDQuery;
    sqlsobeTIP_PROSTOR_ID: TFloatField;
    sqlsobePROSTOR_ID: TFloatField;
    sqlsobeSTATUS_PROSTOR: TFloatField;
    sqlPrijave: TFDQuery;
    sqlPrijavePRIJAVA_ID: TFloatField;
    sqlPrijaveIMEGOSTA: TStringField;
    sqlPrijavePROSTOR_ID: TFloatField;
    sqlPrijaveDAT_PRI: TDateTimeField;
    sqlPrijaveDAT_ODH: TDateTimeField;
    sqlPrijavePRIJAVLJEN: TStringField;
    sqlPrijaveTIP_PROSTOR_ID: TFloatField;
    sqlFizicRezerv: TFDQuery;
    sqlFizicRezervREZERVACIJA_ID: TFloatField;
    sqlFizicRezervDOLOCILO_ID: TFloatField;
    sqlFizicRezervSTATUS: TStringField;
    sqlFizicRezervNAZIV_OSEBA: TStringField;
    sqlFizicRezervNAZIV_OSEBA_1: TStringField;
    sqlFizicRezervDATUM_ZAC: TDateTimeField;
    sqlFizicRezervDATUM_KON: TDateTimeField;
    sqlFizicRezervTIP_PROSTORA: TFloatField;
    sqlFizicRezervPROSTOR_ID: TFloatField;
    sqlFizicRezervKOLIKO_OSEB: TFloatField;
    sqlFizicRezervKORISTI_OSEB: TFloatField;
    sqlRezervacije: TFDQuery;
    sqlRezervacijeREZERVACIJA_ID: TFloatField;
    sqlRezervacijeDOLOCILO_ID: TFloatField;
    sqlRezervacijeSTATUS: TStringField;
    sqlRezervacijeNAZIV_OSEBA: TStringField;
    sqlRezervacijeDATUM_ZAC: TDateTimeField;
    sqlRezervacijeDATUM_KON: TDateTimeField;
    sqlRezervacijeTIP_PROSTORA: TFloatField;
    sqlRezervacijeKOLIKO: TFloatField;
    pnlButtons: TPanel;
    BitBtn1: TBitBtn;
    Panel4: TPanel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Panel5: TPanel;
    Label10: TLabel;
    edSearch: TEdit;
    Panel3: TPanel;
    btnNovi: TSpeedButton;
    btnPremesti: TSpeedButton;
    btnDodatne: TSpeedButton;
    btnObroki: TSpeedButton;
    btnPrij_rez: TSpeedButton;
    Panel8: TPanel;
    btnOdjava: TSpeedButton;
    btnOdjavaModul: TSpeedButton;
    Panel9: TPanel;
    btnZasedenost: TSpeedButton;
    btnProsteSobe: TSpeedButton;
    btnSeznamG: TSpeedButton;
    btnOdhodSaldo: TSpeedButton;
    btnPrispeli: TSpeedButton;
    btnSeznamRez: TSpeedButton;
    Panel10: TPanel;
    Panel11: TPanel;
    btnStatuSobe: TSpeedButton;
    btnNovaRez: TSpeedButton;
    btnNovaHitra: TSpeedButton;
    btnListaRez: TSpeedButton;
    MainMenu1: TMainMenu;
    Prijava1: TMenuItem;
    Prijavanovegagosta1: TMenuItem;
    Ohranitevprijave1: TMenuItem;
    Prijavaprekorezervacije1: TMenuItem;
    Ponovnaprijavagosta1: TMenuItem;
    N1: TMenuItem;
    Premestitevgosta1: TMenuItem;
    Dodatnestoritve1: TMenuItem;
    Obroki1: TMenuItem;
    Selitevmedobrati1: TMenuItem;
    Odjava1: TMenuItem;
    Odjavagostovsobe1: TMenuItem;
    Modulodjava1: TMenuItem;
    Liste1: TMenuItem;
    Zasedenostpotipihprostorov1: TMenuItem;
    Listaprostihsob1: TMenuItem;
    N2: TMenuItem;
    Seznamgostov1: TMenuItem;
    Saldogostovvodhodu1: TMenuItem;
    Prispeligostje1: TMenuItem;
    Listaprihodov1: TMenuItem;
    Rezervacije1: TMenuItem;
    Novarezervacije1: TMenuItem;
    Seznamrezervacij1: TMenuItem;
    Hitrarezervacija1: TMenuItem;
    sqlPrijaveREZERVACIJA_ID: TFloatField;
    sqlPrijavePOSTAVKA_ID: TFloatField;
    btnProsti: TSpeedButton;
    Prostiraunposobi1: TMenuItem;
    Panel6: TPanel;
    Posameznestoritveposobi1: TMenuItem;
    sqlRez_MsSQL: TFDQuery;
    FloatField1: TFloatField;
    FloatField2: TFloatField;
    StringField1: TStringField;
    StringField2: TStringField;
    DateTimeField1: TDateTimeField;
    DateTimeField2: TDateTimeField;
    FloatField3: TFloatField;
    FloatField4: TFloatField;
    Deljeniraunposobi1: TMenuItem;
    btnGibanje: TSpeedButton;
    Gibanjezasedenosti1: TMenuItem;
    Panel12: TPanel;
    Label3: TLabel;
    Panel7: TPanel;
    rgSort: TRadioGroup;
    sqlsobeNADSTROPJE: TFloatField;
    sqlBlokirane: TFDQuery;
    sqlBlokiranePROSTOR_ID: TFloatField;
    sqlBlokiraneDATUM_ZAC: TDateTimeField;
    sqlBlokiraneDATUM_KON: TDateTimeField;
    sqlBlokiraneNAZIV_OSEBA: TStringField;
    sqlBlokiraneBLOKIRANA_AI: TFloatField;
    Label11: TLabel;
    btnBlok: TSpeedButton;
    sqlPrijaveALI_ZASEDA_LEZ: TStringField;
    sqlFizicRezervALI_ZASEDA_LEZ: TStringField;
    sqlZakupSobe: TFDQuery;
    sqlZakupSobePOGODBA_ID: TFloatField;
    sqlZakupSobePARTNER_ID: TFloatField;
    sqlZakupSobeNAZIV: TStringField;
    sqlZakupSobeTIP_PROSTOR_ID: TFloatField;
    sqlZakupSobePROSTOR_ID: TFloatField;
    sqlZakupSobeDATUM_OD: TDateTimeField;
    sqlZakupSobeDATUM_DO: TDateTimeField;
    Label12: TLabel;
    sqlZakupSobeOPCIJA: TFloatField;
    sqlZakupSobeDatumOpcije: TDateTimeField;
    sqlRezervacijeALI_ZASEDA_LEZ: TStringField;
    sqlRezervacijeSPOL: TStringField;
    btnTiskaj: TBitBtn;
    sqlPrijaveSPOL: TStringField;
    sqlFizicRezervSPOL: TStringField;
    sqlZakup: TFDQuery;
    sqlZakupDATUM: TDateTimeField;
    sqlZakupPARTNER_ID: TFloatField;
    sqlZakupTIP_PROSTOR_ID: TFloatField;
    sqlZakupKOLIKO_S: TFloatField;
    sqlZakupNAZIV: TStringField;
    sqlZak_MsSQL: TFDQuery;
    Panel14: TPanel;
    btnZasedenostSobe: TSpeedButton;
    Timer1: TTimer;
    sqlNeuporab: TFDQuery;
    sqlNeuporabPROSTOR_ID: TFloatField;
    sqlNeuporabDATUM_ZAC: TDateTimeField;
    sqlNeuporabDATUM_KON: TDateTimeField;
    sqlNeuporabNAZIV_OSEBA: TStringField;
    Statusgostov1: TMenuItem;
    sqlTipi: TFDQuery;
    sqlTipiTIP_PROSTOR_ID: TFloatField;
    sqlTipiNAZIV: TStringField;
    sqlsobeOZNAKA: TStringField;
    sqlFizicRezervFIKSIRANA: TFloatField;
    sqlFizicRezervBARVA: TFloatField;
    sqlRezervacijeBARVA: TFloatField;
    btnRefresh: TSpeedButton;
    cbLezisca: TCheckBox;
    cbZakup: TCheckBox;
    cbOdmakniZ: TCheckBox;
    Panel15: TPanel;
    Label2: TLabel;
    edDatumOd: TMaskEdit;
    Label4: TLabel;
    edDatumDo: TMaskEdit;
    Panel2: TPanel;
    Label13: TLabel;
    cbObrat: TComboBox;
    Panel16: TPanel;
    Panel17: TPanel;
    sbU1: TSpeedButton;
    sbU: TSpeedButton;
    sbD: TSpeedButton;
    sbD1: TSpeedButton;
    sqlRezervacijeKATEGORIJA_ID: TFloatField;
    sqlPrijaveKATEGORIJA_ID: TFloatField;
    sqlFizicRezervKATEGORIJA_ID: TFloatField;
    sqlZakupSobeKATEGORIJA_ID: TFloatField;
    sqlZakupKATEGORIJA_ID: TFloatField;
    Panel19: TPanel;
    tabMeseci: TTabControl;
    Panel20: TPanel;
    sbL1: TSpeedButton;
    sbL: TSpeedButton;
    sbR: TSpeedButton;
    sbR1: TSpeedButton;
    sqlsobeKATEGORIJA_ID: TFloatField;
    sqlsobeNAZIV: TStringField;
    Panel18: TPanel;
    btn_DP: TSpeedButton;
    sqlFizicRezervPOGODBA_ID: TFloatField;
    sqlPrijave_nazaj: TFDQuery;
    FloatField5: TFloatField;
    StringField3: TStringField;
    FloatField6: TFloatField;
    FloatField7: TFloatField;
    DateTimeField3: TDateTimeField;
    DateTimeField4: TDateTimeField;
    StringField4: TStringField;
    FloatField8: TFloatField;
    FloatField9: TFloatField;
    StringField5: TStringField;
    StringField6: TStringField;
    FloatField10: TFloatField;
    sqlPrijave_naprej: TFDQuery;
    FloatField11: TFloatField;
    StringField7: TStringField;
    FloatField12: TFloatField;
    FloatField13: TFloatField;
    DateTimeField5: TDateTimeField;
    DateTimeField6: TDateTimeField;
    StringField8: TStringField;
    FloatField14: TFloatField;
    FloatField15: TFloatField;
    StringField9: TStringField;
    StringField10: TStringField;
    FloatField16: TFloatField;
    sqlOpomnik: TFDQuery;
    sqlOpomnikDATUM: TDateTimeField;
    sqlOpomnikOPIS: TStringField;
    btnPrihodiSkupin: TSpeedButton;
    sqlsobeSORT_ID: TFloatField;
    btnRez_prod: TSpeedButton;
    sqlNeociscen: TFDQuery;
    sqlNeociscenPROSTOR_ID: TFloatField;
    sqlNeociscenDATUM_ZAC: TDateTimeField;
    sqlNeociscenDATUM_KON: TDateTimeField;
    sqlNeociscenNAZIV_OSEBA: TStringField;
    sqlRezervacije_kred: TFDQuery;
    sqlRezervacije_kredOBRAT_ID: TFloatField;
    sqlRezervacije_kredNAZIVOBRAT: TStringField;
    sqlRezervacije_kredPARTNER_ID: TFloatField;
    sqlRezervacije_kredNAZIVPARTNER: TStringField;
    sqlRezervacije_kredTIP_GOST_ID: TFloatField;
    sqlRezervacije_kredNAZIV: TStringField;
    sqlRezervacije_kredDATUM: TDateTimeField;
    sqlRezervacije_kredKOLIKO_S: TFloatField;
    procedure FormShow(Sender: TObject);
    procedure PostaviInitTipProstora;
    procedure cbKategorijaChange(Sender: TObject);
    procedure edDatumOdExit(Sender: TObject);
    procedure edDatumDoExit(Sender: TObject);
    procedure MrezaDrawCell(Sender: TObject; Col, Row: Integer;
      RectT: TRect; State: TGridDrawState);
    procedure btnRefreshClick(Sender: TObject);
    procedure MrezaKeyPress(Sender: TObject; var Key: Char);
    procedure MrezaKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure MrezaDblClick(Sender: TObject);
    procedure MrezaMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure Prijavanovegagosta1Click(Sender: TObject);
    procedure Ohranitevprijave1Click(Sender: TObject);
    procedure Prijavaprekorezervacije1Click(Sender: TObject);
    procedure Premestitevgosta1Click(Sender: TObject);
    procedure Dodatnestoritve1Click(Sender: TObject);
    procedure Obroki1Click(Sender: TObject);
    procedure Novarezervacije1Click(Sender: TObject);
    procedure Hitrarezervacija1Click(Sender: TObject);
    procedure Seznamrezervacij1Click(Sender: TObject);
    procedure Odjavagostovsobe1Click(Sender: TObject);
    procedure Modulodjava1Click(Sender: TObject);
    procedure Zasedenostpotipihprostorov1Click(Sender: TObject);
    procedure Listaprostihsob1Click(Sender: TObject);
    procedure Seznamgostov1Click(Sender: TObject);
    procedure Saldogostovvodhodu1Click(Sender: TObject);
    procedure Prispeligostje1Click(Sender: TObject);
    procedure Listaprihodov1Click(Sender: TObject);
    procedure btnStatuSobeClick(Sender: TObject);
    procedure MrezaSelectCell(Sender: TObject; Col, Row: Integer;
      var CanSelect: Boolean);
    procedure Selitevmedobrati1Click(Sender: TObject);
    procedure Ponovnaprijavagosta1Click(Sender: TObject);
    procedure btnProstiClick(Sender: TObject);
    procedure Posameznestoritveposobi1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Deljeniraunposobi1Click(Sender: TObject);
    procedure Gibanjezasedenosti1Click(Sender: TObject);
    procedure rgSortClick(Sender: TObject);
    procedure btnBlokClick(Sender: TObject);
    procedure cbLeziscaClick(Sender: TObject);
    procedure sqlZakupSobeCalcFields(DataSet: TDataSet);
    procedure btnTiskajClick(Sender: TObject);
    procedure btnRazporediClick(Sender: TObject);
    procedure btnZasedenostSobeClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure Timer1Timer(Sender: TObject);
    procedure MrezaMouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure Statusgostov1Click(Sender: TObject);
    procedure MrezaTopLeftChanged(Sender: TObject);
    procedure MrezaClick(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure MrezaMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure cbObratChange(Sender: TObject);
    procedure Speedutton1Click(Sender: TObject);
    procedure sbLClick(Sender: TObject);
    procedure sbL1Click(Sender: TObject);
    procedure sbR1Click(Sender: TObject);
    procedure sbU1Click(Sender: TObject);
    procedure sbUClick(Sender: TObject);
    procedure sbDClick(Sender: TObject);
    procedure sbD1Click(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure tabMeseciChange(Sender: TObject);
    procedure btn_DPClick(Sender: TObject);
    procedure cbZakupClick(Sender: TObject);
    procedure btnPrihodiSkupinClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure FormDeactivate(Sender: TObject);
    procedure btnRez_prodClick(Sender: TObject);
  private
    { Private declarations }

    IzbranaKat : Integer;

    ColPrev, RowPrev : Integer;
    InitFrm : boolean;
    TipProstora : Integer;
    Premik : boolean;
    PremikNaziv : string[50];
    PremikRezervacija,PremikDolocilo,PremikTipSobe,PremikSoba,PremikStatus : LongInt;
    PremikX1,PremikX2,PremikY1,PremikY2 : Integer;

    (*Andrej Dragging,Hint*)
    ti_SteviloObjektov:integer;
    tPoint_DragPoint:Tpoint;
    tPodatki_Drag:TPodatkiCelice;
    tb_dblClick,
    tb_Dragging,
    tb_DraggingON,
    tb_DraggingPaused:Boolean;


    HintON:boolean;
    HintEditBox:TRichEdit;
    HintTimer:TTimer;
    HintLabel:TLabel;



    Procedure MrezaCustomDragOver( X, Y: Integer );
    Procedure MrezaCustomDragStart( X, Y: Integer );
    Procedure MrezaCustomDragEnd( pbPoslji:boolean );


    procedure fwDraggingOn(pb: boolean);

    Procedure HintPrikazi(const pParent: TWincontrol;  const pRect: Trect; const psHint:string);
    procedure HintSkrij;

    Procedure tebHintChange(sender:TObject);
    Procedure tTimerHintOnTimer(sender:TObject);
    Procedure tebHintMouseOver(Sender: TObject; Shift: TShiftState; X, Y: Integer);

    (*Andrej Dragging,Hint end*)


    procedure PostaviTabMeseci;
    procedure PodariTabMeseci(X : integer);

    procedure PobrisiMrezo;
    procedure VrniPodatkeCelice(X,Y : integer; var Dat : TDateTime;
                                               var Tip,Soba,StatusS,
                                                   Prij,Rez,Dol : Integer;
                                               var Naz : string);
    procedure VrniPodatkeInDimenzCelice(X,Y : integer; var Dat : TDateTime;
                                               var Tip,Soba,StatusS,
                                                   Prij,Rez,Dol : Integer;
                                               var Naz : string;
                                               var x1,x2,y1,y2 : integer);
    procedure PrikazZakupPartner(X,Y, Obrat,Tip,Partner:integer;Datum:TDateTime);
    procedure NovaPrijava(soba : Integer);
    procedure NovaPrijavaRezerv(soba,rezerv,doloc : Integer; naziv : string);
    procedure NovaDirektRezerv(tip : Integer; Dat : TDateTime);
    procedure NovaDirektHitraRezerv(tip : Integer; Dat : TDateTime);
    procedure NovaPocasnaRezerv;
    procedure NovaHitraRezerv;
    procedure VsebinaRezervac(R_id : LongInt);
    procedure VsebinaDolocila(R_id,D_id : LongInt);
    procedure Premestitev(soba : Integer);
    procedure SelitevMedObrati(soba : Integer);
    procedure PonovnaPrijave(soba : Integer);
    procedure DodatneStoritve(soba : Integer);
    procedure Obroki(soba : Integer);
    procedure PovdariOznaceneKoordinate(Col, Row: Integer);
    procedure PostaviStProsto;
    procedure PobarvajLegendo;
  public
    { Public declarations }
    PoKategorijah : integer;
    ShowPrijave,ShowRezerv,ShowRezervF,ShowZakup,ShowBlok,ShowNeupor, ShowOnlySkup, ShowBarve : boolean;

    SeznamPrebukiran : TList;

    FixRow : Integer;
    Oblika_rec_rez, Oblika_kred : byte;
    Datum_Od,Datum_Do : TDateTime;

    (*Andrej Dragging*)
        //todo: ni dinamiènih arrayev zato velikost tega najmanj število vrstic v Gridu
         DragObjekti:array[0..MaxSteviloObjektov,0..3] of integer; //x0,x1,y,y0
//         DragObjekt:TPodatkiCelice;

//         DragObjektiV:Variant;
         Property Dragging:Boolean read tb_Dragging write tb_Dragging;
         Property DragPodatki:TPodatkiCelice read tPodatki_Drag write tPodatki_Drag;


         Property DragPoint:Tpoint read tpoint_DragPoint write tpoint_DragPoint;
         {STIKALA}
//         Property HintON:boolean read tb_HintON write fwHintON;
         Property DraggingON:boolean read tb_DraggingON write fwDraggingON;
         Property DraggingPaused:boolean read tb_DraggingPaused write tb_DraggingPaused;
    (*Andrej Dragging end*)

    procedure PostaviX_koordinato;
    procedure PostaviMrezo;
    procedure OsveziPlahto(pozor : boolean);
    procedure PostaviPlahto(pozor : boolean);
    procedure OsveziObrat;
  end;

var
  dlgPlahta_kred: TdlgPlahta_kred;

implementation

uses
  Globals, UnitListeREC, Global_params, DataSQL, AppGlob, StrFunc, DataProstori, 
  DataPrijava, DialogPrijave, DialogDodatneStoritve, DialogDodajStoritev, 
  DialogObroki, FormSeznamRez, DialogSelitevObrata, DataOdjava, FormOdjava, 
  DataListe, FormZasedTipi, FormGibanjeZased, FormProsteSobe, FormGostiABC, 
  FormOdhodiSaldo, FormListaPrispeli, FormListaRezerv, UnitKonvertSQL, 
  Rezervacije, DialogStatSobe, FormSaldoSobe, FormBlokirane, FormDodajBlokirano, 
  FormIzpisPlahta, FormZasedenostSobe, FormStatusiGostov, DialogBarve, 
  DialogPlahta_DP, DataKronologija, UnitPrevod, FormRezerv_kreditor, RecpGlob, 
  DataRezervacije;


{$R *.DFM}

function PozicijaObrata(Obrat:Integer):Integer;
var
  I : integer;
begin
  Result := -1;
  for I:=0 to SeznamObratov.Count-1 do
    if Integer(SeznamObratov.Objects[I])=Obrat then
      begin
        Result := I;
        Exit;
      end;
end;

function SifraObrataIzPozicije(Pozicija:Integer):Integer;
begin
  if (Pozicija<0) or (Pozicija>=SeznamObratov.Count) then
    Pozicija := 0;
  if SeznamObratov.Count=0 then
    Result := 0
  else
    Result := Integer(SeznamObratov.Objects[Pozicija]);
end;

procedure TdlgPlahta_kred.PostaviInitTipProstora;
begin
  TipProstora := 1;
  try
    dmSQL.Query('select Min(TIP_PROSTOR_ID) as Tip from inverti '+
                'where inverti.prostor_id=0 '+
                 ' and inverti.OBRAT_ID = '+IntToStr(TekociObrat)+
                 ' and inverti.datum >= '+FormatSQLDate(Datum_Od)+
                 ' and inverti.datum <= '+FormatSQLDate(Datum_Do), 'dbRecepc');
    if not dmSQL.Prazno then
      TipProstora := dmSQL.SQL.FieldByName('TIP').AsInteger;
  except
  end;
end;

procedure TdlgPlahta_kred.PostaviTabMeseci;
var
  Year, Month, Day, i : word;
  D1, D2, D : TDateTime;
begin
  DecodeDate(Datum_Od, Year, Month, Day);
  D1 := EncodeDate(Year,Month,1);
  DecodeDate(Datum_Do, Year, Month, Day);
  D2 := EncodeDate(Year,Month,1);

  tabMeseci.Tabs.Clear;
  D := D1;  i := 0;
  repeat
    tabMeseci.Tabs.Add(FormatDateTime('mmmm',D));
//    tabMeseci.Tabs.Add(FormatDateTime('mmm.yy',D));
    D := IncMonth(D, 1);
    Inc(i);
  until D > D2;

  if i < 11 then begin
    Panel19.Width := 574 - ((12-i)*45);
    tabMeseci.Width := 571 - ((12-i)*45);
  end
  else begin
    Panel19.Width := 574;
    tabMeseci.Width := 571;
  end;
end;

procedure TdlgPlahta_kred.FormShow(Sender: TObject);
begin
  (*andrej*)
  HintON:=true;
  DraggingON:=true;
//  DraggingON:=false;
  Dragging:=false;
  DraggingPaused:=true;
  DragPodatki:=NIL;
  tb_dblClick:=False;
  (*andrej end*)
  InitFrm := true;
  case Oblika_rec_rez of
    1 : begin
          Panel6.Visible := true;
          Panel8.Visible := true;
          Prijava1.Visible := true;
          Odjava1.Visible := true;
        end;
    2 : begin
          Panel6.Visible := false;
          Panel8.Visible := false;
          Prijava1.Visible := false;
          Odjava1.Visible := false;
        end;
  end;

  with cbObrat do begin
    Items.Assign(SeznamObratov);
    cbObrat.ItemIndex := PozicijaObrata(TekociObrat);
    TekociNazivObrata := dmsql.lookup('SELECT NAZIV FROM STR_MESTO WHERE STR_MESTO_ID='+IntToStr(TekociObrat),'DBRECEPC');

    if Panel8.Visible then
      dmOdjava.TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
    dmListe.TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
    RecpGlob.TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
    Globals.TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
  end;

  IzbranaKat := 0;
  pnlKategorija.Visible := VecKategorij_prm AND CheckKategorija_prm;

  if pnlKategorija.Visible then
    with dmListe do begin
      KreirajSeznamKategorij(0);
      with cbKategorija do begin
        Items.Assign(SeznamKategorij);
        cbKategorija.ItemIndex := 0;
      end;
    end;


  TekocaOseba:=AppGlob.Uporabnik;
  TekociNazivOsebe:=AppGlob.UporabnikovNaziv;//  dmsql.lookup('SELECT NAZIV FROM OSEBJE WHERE OSEBA_ID='+IntToStr(TekocaOseba),'DBRECEPC');

  StatusBar.Panels[0].text:='Obrat: '+TekociNazivObrata;
  StatusBar.Panels[1].text:='Receptor: '+TekociNazivOsebe;

  Datum_Od := Date-1;
  Datum_Do := Date+ (31*PlahtaMesecev_prm);

  PostaviInitTipProstora;

  if CheckPrebukiran_prm then
    SeznamPrebukiran := TList.Create;

  edDatumOd.Text := DateToStr(Datum_Od);
  edDatumDo.Text := DateToStr(Datum_Do);

  Mreza.DefaultColWidth := Mreza.DefaultColWidth;
  if PlahtaOznakaTip_prm > 0 then
    Mreza.ColWidths[0] := 95
  else
    Mreza.ColWidths[0] := 64;

  FixRow := 3;

  Mreza.FixedCols := 1;
  Mreza.FixedRows := FixRow;
  mreza.row:=FixRow;
  mreza.col:=1;

  if CrnaPlahta_prm then
    Mreza.Color := clBlack
  else
    Mreza.Color := clGray;


  if DefaultZaseda_prm = '' then begin
    cbLezisca.Visible := false;
    cbLezisca.Checked := false;
  end
  else begin
    cbLezisca.Visible := true;
    if DefaultZaseda_prm = 'N' then
      cbLezisca.Checked := false
    else
      cbLezisca.Checked := true;
  end;

  if ObdelajZakup_prm then begin
    Label12.Visible := true;
    cbZakup.Visible := true;
    cbZakup.Checked := ShowZakup;
  end
  else begin
    Label12.Visible := false;
    cbZakup.Visible := false;
  end;

  if TP_najem_prm<>0 then begin
    cbOdmakniZ.Visible := true;
    cbOdmakniZ.Checked := Recepcija_prm='OLIMJE';
  end
  else begin
    cbOdmakniZ.Visible := false;
    cbOdmakniZ.Checked := false;
  end;

  PostaviTabMeseci;
  FormResize(Self);

  if (Recepcija_prm='PALACE') OR (PlahtaSort_prm=0) then begin
    if rgSort.ItemIndex = 0 then
      PostaviPlahto(true)
    else
      rgSort.ItemIndex := 0;
  end
  else begin
    if rgSort.ItemIndex = PlahtaSort_prm then
      PostaviPlahto(true)
    else
      rgSort.ItemIndex := PlahtaSort_prm;
  end;

  {PostaviPlahto;}
  PobarvajLegendo;

  InitFrm := false;
end;

procedure TdlgPlahta_kred.cbObratChange(Sender: TObject);
begin
  try
    Globals.TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
    if Panel8.Visible then
      dmOdjava.TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
    dmListe.TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
    RecpGlob.TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
    TekociNazivObrata := dmsql.lookup('SELECT NAZIV FROM STR_MESTO WHERE STR_MESTO_ID='+IntToStr(TekociObrat),'DBRECEPC');

    StatusBar.Panels[0].text:='Obrat: '+TekociNazivObrata;

    PostaviInitTipProstora;

    Mreza.DefaultColWidth := Mreza.DefaultColWidth;
    if PlahtaOznakaTip_prm > 0 then
      Mreza.ColWidths[0] := 95
    else
      Mreza.ColWidths[0] := 64;
    Mreza.FixedCols := 1;
    Mreza.FixedRows := FixRow;
    mreza.row:=FixRow;
    mreza.col:=1;

    IzbranaKat := 0;
    if pnlKategorija.Visible then
      with dmListe do begin
        KreirajSeznamKategorij(0);
        with cbKategorija do begin
          Items.Assign(SeznamKategorij);
          cbKategorija.ItemIndex := 0;
        end;
      end;


    PostaviPlahto(true);
  except
  end;
end;

procedure TdlgPlahta_kred.OsveziObrat;
begin
  try
    cbObrat.ItemIndex := PozicijaObrata(TekociObrat);
    if Panel8.Visible then
      dmOdjava.TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
    dmListe.TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
    RecpGlob.TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
    Globals.TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);

    PostaviInitTipProstora;

    IzbranaKat := 0;
    if pnlKategorija.Visible then
      with dmListe do begin
        KreirajSeznamKategorij(0);
        with cbKategorija do begin
          Items.Assign(SeznamKategorij);
          cbKategorija.ItemIndex := 0;
        end;
      end;

  except
  end;
end;

procedure TdlgPlahta_kred.cbKategorijaChange(Sender: TObject);
begin
  with dmListe do
    IzbranaKat := dmListe.SifraKategorijeIzPozicije(cbKategorija.ItemIndex);

  PostaviPlahto(true);
end;

procedure TdlgPlahta_kred.edDatumOdExit(Sender: TObject);
begin
  Datum_Od := Int(StrToDate(edDatumOd.Text));

  PostaviTabMeseci;
  FormResize(Self);

{  if edDatumOd.Modified AND (Datum_Do < Datum_Od+31) then begin
    Datum_Do := Datum_Od+31;
    edDatumDo.Text := DateToStr(Datum_Do);
    ActiveControl := Mreza;
    PostaviPlahto(true);
  end; }
end;

procedure TdlgPlahta_kred.edDatumDoExit(Sender: TObject);
begin
  Datum_Do := Int(StrToDate(edDatumDo.Text));

  PostaviTabMeseci;
  FormResize(Self);

{  if edDatumDo.Modified then begin
    ActiveControl := Mreza;
    PostaviPlahto(true);
  end; }
end;

constructor TElPremik.Create(R,D,T1,S1,T2,S2:Integer);
begin
  Rezervacija := R;
  Dolocilo := D;
  TipSobe1 := T1;
  Soba1 := S1;
  TipSobe2 := T2;
  Soba2 := S2;
end;

constructor TElPrebukiran.Create(D:TDateTime;T,K:Integer);
begin
  Datum   := D;
  TipSobe := T;
  Kol     := K;
end;

constructor TPodatkiCelice.Create(Naz:string;Stat,B,P,R,D:Integer;S,Z:string;X1,X2,Y1,Y2:Integer);
begin
  Naziv := Naz;
  Status := Stat;
  Barva := B;
  Prijava :=  P;
  Rezervacija := R;
  Dolocilo := D;
  Spol := S;
  Zaseda := Z;
  xZac := X1;
  xKon := X2;
  yZac := Y1;
  yKon := Y2;
end;

procedure TPodatkiCelice.Update(Naz:string;Stat,B,P,R,D:Integer;S,Z:string;X1,X2,Y1,Y2:Integer);
begin
  if self <> nil then begin
    Naziv := Naz;
    Status := Stat;
    Barva := B;
    Prijava :=  P;
    Rezervacija := R;
    Dolocilo := D;
    Spol := S;
    Zaseda := Z;
    xZac := X1;
    xKon := X2;
    yZac := Y1;
    yKon := Y2;
  end
  else
    self:=TPodatkiCelice.Create(Naz,Stat,B,P,R,D,S,Z,X1,X2,Y1,Y2);
end;

procedure TdlgPlahta_kred.PobrisiMrezo;
var x,y : integer;
begin
{  if cbLezisca.Checked then
    mreza.DefaultRowHeight := 16
  else
    mreza.DefaultRowHeight := 17;  }

  if (false {PlahtaMreza_prm}) then begin
    Mreza.RowHeights[0]:=38;
//     Mreza.RowHeights[0]:=29;
    Mreza.RowHeights[1]:=17;
    Mreza.RowHeights[2]:=17;

    Mreza.DefaultColWidth := Mreza.DefaultColWidth;
    if PlahtaOznakaTip_prm > 0 then
      Mreza.ColWidths[0] := 95
    else
      Mreza.ColWidths[0] := 64;
  end;

  for x:=0 to mreza.colcount-1 do
    for y:=0 to mreza.rowcount-1 do begin
      mreza.cells[x,y]:='';
      if (x=0) OR (y<FixRow) then
        mreza.objects[x,y]:=TObject(0)
      else begin
        {mreza.objects[x,y]:=TObject(TPodatkiCelice.Update('',0,0,0,0));}
        if assigned(mreza.objects[x,y]) then begin
          TPodatkiCelice(mreza.objects[x,y]).Free;
          mreza.objects[x,y]:=NIL;
        end;
      end;
    end;
end;

procedure TdlgPlahta_kred.PostaviStProsto;
var x,y : integer;
    Kapac,Zas,Prost : integer;
begin
  for x:=1 to mreza.colcount-1 do begin

    Kapac := 0; Zas := 0; Prost := 0;

    for y:=FixRow to mreza.rowcount-1 do begin

      if (TPodatkiCelice(mreza.Objects[x,y]).status <> 99) AND (mreza.objects[0,y]<>TObject(0)) then begin

        if ( not ((mreza.cells[0,y]='') AND (Integer(mreza.Objects[0,y]) mod 100000 = 999)) ) then
          Inc(Kapac);

        if (TPodatkiCelice(mreza.Objects[x,y]).status <> 0) AND (TPodatkiCelice(mreza.Objects[x,y]).status <> 98) then
          Inc(Zas);

      end;

    end;

    if Integer(mreza.Objects[x,1]) <> 0 then
      mreza.cells[x,1] := IntToStr(-Integer(mreza.Objects[x,1]));

    mreza.cells[x,2]:=IntToStr( (Kapac-Zas) -Integer(mreza.Objects[x,1]) );
    mreza.objects[x,2]:=TObject(Integer(Kapac-Zas) -Integer(mreza.Objects[x,1]));
  end;
end;


procedure TdlgPlahta_kred.PostaviX_koordinato;
var
  X,MaxDni : Integer;
  Dan : TDateTime;

  procedure PostaviNedelje;
  var
    I : Integer;
  begin
    for I:=FixRow to mreza.rowcount do begin
    //  if Integer(mreza.objects[0,I])<> 0 then
        mreza.cells[X,I] := '    |';
    end;
  end;

begin
  MaxDni := Trunc(Datum_Do) - Trunc(Datum_Od) + 1;
  Dan := Datum_Od;

  for X:=1 to MaxDni do begin
    mreza.cells[X,0] := FormatDateTime('dd.mm.',Dan);
    mreza.objects[X,0]:=TObject(Integer(Trunc(Dan)));

    if (*(not (false {PlahtaMreza_prm})) AND*) (DayOfWeek(Dan) = 1) then
      PostaviNedelje;

    Dan := Dan + 1;
  end;
  mreza.colcount:=MaxDni+1;
end;

procedure TdlgPlahta_kred.PostaviMrezo;

  procedure PostaviY_koordinato;
  var
    Y,TekocaKat,TekociTip,TekoceNadstropje: Integer;
    Stavek,Tip,Soba : string;
  begin
    sqlSobe.Close;


(*
          sqlSobe.SQL.Text := 'select TIP_PROSTOR_ID,PROSTOR_ID,STATUS_PROSTOR,NADSTROPJE,OZNAKA '+
                              'from PROSTOR '+
                              'where OBRAT_ID=:Obrat '+
                               ' and VRSTA_PROSTORA=0 '+
                               {' and ( (STATUS_PROSTOR<>3) OR '+
                                     ' ( (STATUS_PROSTOR=3) AND (DAT_NEUPORAB_DO<'+FormatSQLDate(Datum_Od)+')) )'+}
                              'order by PROSTOR_ID'
*)

    if cbOdmakniZ.Checked then begin
      Stavek := 'select P.*, TIP_PROSTOR.KATEGORIJA_ID, TIP_PROSTOR.NAZIV, TIP_PROSTOR.SORT_ID '+
                'from ( '+
                'select TIP_PROSTOR_ID,PROSTOR_ID,STATUS_PROSTOR,NADSTROPJE,OZNAKA '+
                'from PROSTOR '+
                'where OBRAT_ID=:Obrat '+
                '  and VRSTA_PROSTORA=0 '+
                {'  and ( (STATUS_PROSTOR<>3) OR '+
                       ' ( (STATUS_PROSTOR=3) AND (DAT_NEUPORAB_DO<'+FormatSQLDate(Datum_Od)+')) )'+}
                ') P, '+
                '( '+
                'select TIP_PROSTOR_ID, PROSTOR_ID, 1 as OK '+
                'from ZAKUP '+
                'where STEVILO = 1 '+
                '  and nvl(PROSTOR_ID,0) <> 0 '+
                '  and DATUM_DO > '+FormatSQLDate(Datum_Od)+
                '  and DATUM_OD <= '+FormatSQLDate(Datum_Od)+
                '  and OBRAT_ID = :Obrat '+
                ') Z,TIP_PROSTOR '+
                'where P.TIP_PROSTOR_ID=Z.TIP_PROSTOR_ID(+) '+
                '  and P.PROSTOR_ID=Z.PROSTOR_ID(+) '+
                '  and (TIP_PROSTOR.KATEGORIJA_ID = :Kat OR 0 = :Kat) '+
                '  and TIP_PROSTOR.VRSTA_PROSTORA = 0 '+
                '  and P.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID ';

      if rgSort.ItemIndex = 0 then
        Stavek := Stavek + ' order by nvl(Z.OK,0),P.PROSTOR_ID'
      else
        Stavek := Stavek + ' order by nvl(Z.OK,0),P.TIP_PROSTOR_ID,P.PROSTOR_ID';

      sqlSobe.SQL.Text := Stavek;
    end
    else begin
      Stavek := 'select PROSTOR.TIP_PROSTOR_ID,PROSTOR.PROSTOR_ID,PROSTOR.STATUS_PROSTOR,'+
                       'PROSTOR.NADSTROPJE,PROSTOR.OZNAKA, TIP_PROSTOR.KATEGORIJA_ID, TIP_PROSTOR.NAZIV, TIP_PROSTOR.SORT_ID '+
                  'from PROSTOR,TIP_PROSTOR '+
                 'where (TIP_PROSTOR.KATEGORIJA_ID = :Kat OR 0 = :Kat) '+
                  ' and PROSTOR.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA '+
                  ' and PROSTOR.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID '+
                  ' and PROSTOR.OBRAT_ID = :Obrat '+
                  ' and PROSTOR.VRSTA_PROSTORA=0 ';

      if PoKategorijah>0 then begin
        if rgSort.ItemIndex = 0 then
          Stavek := Stavek + 'order by TIP_PROSTOR.KATEGORIJA_ID, PROSTOR.PROSTOR_ID'
        else if rgSort.ItemIndex = 2 then begin
          if Tip_prostor_sort_prm then
            Stavek := Stavek + 'order by by TIP_PROSTOR.KATEGORIJA_ID,TIP_PROSTOR.SORT_ID,PROSTOR.RAJON,PROSTOR.PROSTOR_ID'
          else
            Stavek := Stavek + 'order by by TIP_PROSTOR.KATEGORIJA_ID,PROSTOR.TIP_PROSTOR_ID,PROSTOR.RAJON,PROSTOR.PROSTOR_ID';
        end
        else begin
          if Tip_prostor_sort_prm then
            Stavek := Stavek + 'order by TIP_PROSTOR.KATEGORIJA_ID,TIP_PROSTOR.SORT_ID,PROSTOR.PROSTOR_ID'
          else
            Stavek := Stavek + 'order by TIP_PROSTOR.KATEGORIJA_ID,PROSTOR.TIP_PROSTOR_ID,PROSTOR.PROSTOR_ID';
        end;

      end
      else begin
        if rgSort.ItemIndex = 0 then
          Stavek := Stavek + 'order by PROSTOR.PROSTOR_ID'
        else if rgSort.ItemIndex = 2 then begin
          if Tip_prostor_sort_prm then
            Stavek := Stavek + 'order by TIP_PROSTOR.SORT_ID,PROSTOR.RAJON,PROSTOR.PROSTOR_ID'
          else
            Stavek := Stavek + 'order by PROSTOR.TIP_PROSTOR_ID,PROSTOR.RAJON,PROSTOR.PROSTOR_ID';
        end
        else begin
          if Tip_prostor_sort_prm then
            Stavek := Stavek + 'order by TIP_PROSTOR.SORT_ID,PROSTOR.PROSTOR_ID'
          else
            Stavek := Stavek + 'order by PROSTOR.TIP_PROSTOR_ID,PROSTOR.PROSTOR_ID';
        end;
      end;

      sqlSobe.SQL.Text := Stavek;

    end;

    sqlSobe.ParamByName('Kat').asinteger:=IzbranaKat;
    sqlSobe.ParamByName('Obrat').asinteger:=TekociObrat;
    sqlSobe.Open;


    Y := FixRow;

    TekocaKat := sqlSobeKATEGORIJA_ID.AsInteger;
    TekociTip := sqlSobeTIP_PROSTOR_ID.AsInteger;
    TekoceNadstropje := sqlSobeNADSTROPJE.AsInteger;

    while not(sqlSobe.EOF) do begin

      if PoKategorijah=2 then begin
        if TekocaKat <> sqlSobeKATEGORIJA_ID.AsInteger then begin
          Y := Y + 1;
          TekocaKat := sqlSobeKATEGORIJA_ID.AsInteger;
        end;
      end
      else if PoKategorijah=0 then begin
        if rgSort.ItemIndex = 0 then begin
          if TekoceNadstropje <> sqlSobeNADSTROPJE.AsInteger then begin
            Y := Y + 1;
            TekoceNadstropje := sqlSobeNADSTROPJE.AsInteger;
          end;
        end
        else begin
          if TekociTip <> sqlSobeTIP_PROSTOR_ID.AsInteger then begin
            Y := Y + 1;
            TekociTip := sqlSobeTIP_PROSTOR_ID.AsInteger;
          end;
        end;
      end;

      Tip := '';
      if PlahtaOznakaTip_prm > 0 then begin
        if PlahtaOznakaTip_prm = 1 then
          Tip := sqlsobeNAZIV.AsString
        else
          Tip := copy(sqlsobeNAZIV.AsString,1,PlahtaOznakaTip_prm);
        Tip := Tip + '/';
      end;

      if PrnOznakaSobe_prm AND (sqlSobeOZNAKA.AsString <> '') then
        Soba := sqlSobeOZNAKA.AsString
      else
        Soba := IntToStr(sqlSobe['PROSTOR_ID']);

{!ZIP!}      if mreza.DefaultRowHeight >= 10 then
        mreza.cells[0,Y] := IntToZeroStr(sqlSobe['TIP_PROSTOR_ID'],2)+'/'+Tip+
                            LeftPadChr(Soba,5,' ')
      else
        mreza.cells[0,Y] := '';

      mreza.objects[0,Y]:=TObject(Integer(sqlSobe['KATEGORIJA_ID'] * 100000 + sqlSobe['PROSTOR_ID']));
//      mreza.objects[0,Y]:=TObject(Integer(sqlSobe['PROSTOR_ID']));

      Y := Y + 1;

      sqlSobe.next;
    end;

    mreza.rowcount:=Y;

    sqlsobe.Close;
  end;


  procedure PostaviY_koordinato_Lezi;
  var
    I,Y,TekociTip,TekoceNadstropje: Integer;
    Stavek,Tip,Soba : string;
  begin
    sqlSobe.Close;

    if cbOdmakniZ.Checked then begin
      Stavek := 'select P.* '+
                'from ( '+
                'select PROSTOR.TIP_PROSTOR_ID,PROSTOR.PROSTOR_ID,'+
                       'TIP_PROSTOR.ST_LEZISC as STATUS_PROSTOR,PROSTOR.NADSTROPJE,OZNAKA,'+
                       'TIP_PROSTOR.KATEGORIJA_ID, TIP_PROSTOR.NAZIV, TIP_PROSTOR.SORT_ID '+
                  'from PROSTOR,TIP_PROSTOR '+
                 'where (TIP_PROSTOR.KATEGORIJA_ID = :Kat OR 0 = :Kat) '+
                  ' and PROSTOR.TIP_PROSTOR_ID=TIP_PROSTOR.TIP_PROSTOR_ID '+
                  ' and PROSTOR.VRSTA_PROSTORA=TIP_PROSTOR.VRSTA_PROSTORA '+
                  ' and PROSTOR.OBRAT_ID=:Obrat '+
                  ' and PROSTOR.VRSTA_PROSTORA=0 '+
                  {' and ( (PROSTOR.STATUS_PROSTOR<>3) OR '+
                        ' ( (PROSTOR.STATUS_PROSTOR=3) AND (PROSTOR.DAT_NEUPORAB_DO<'+FormatSQLDate(Datum_Od)+')) )'+}
                ') P, '+
                '( '+
                'select TIP_PROSTOR_ID, PROSTOR_ID, 1 as OK '+
                'from ZAKUP '+
                'where STEVILO = 1 '+
                '  and nvl(PROSTOR_ID,0) <> 0 '+
                '  and DATUM_DO > '+FormatSQLDate(Datum_Od)+
                '  and DATUM_OD <= '+FormatSQLDate(Datum_Od)+
                '  and OBRAT_ID = :Obrat '+
                ') Z '+
                'where P.TIP_PROSTOR_ID=Z.TIP_PROSTOR_ID(+) '+
                '  and P.PROSTOR_ID=Z.PROSTOR_ID(+) ';

      if rgSort.ItemIndex = 0 then
        Stavek := Stavek + ' order by nvl(Z.OK,0),P.PROSTOR_ID'
      else
        Stavek := Stavek + ' order by nvl(Z.OK,0),P.TIP_PROSTOR_ID,P.PROSTOR_ID';

      sqlSobe.SQL.Text := Stavek;
    end
    else begin
      Stavek := 'select PROSTOR.TIP_PROSTOR_ID,PROSTOR.PROSTOR_ID,TIP_PROSTOR.ST_LEZISC as STATUS_PROSTOR,'+
                       'PROSTOR.NADSTROPJE,PROSTOR.OZNAKA, TIP_PROSTOR.KATEGORIJA_ID, TIP_PROSTOR.NAZIV, TIP_PROSTOR.SORT_ID '+
                  'from PROSTOR,TIP_PROSTOR '+
                 'where (TIP_PROSTOR.KATEGORIJA_ID = :Kat OR 0 = :Kat) '+
                  ' and PROSTOR.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA '+
                  ' and PROSTOR.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID '+
                  ' and PROSTOR.OBRAT_ID = :Obrat '+
                  ' and PROSTOR.VRSTA_PROSTORA=0 ';
      if rgSort.ItemIndex = 0 then
        Stavek := Stavek + 'order by PROSTOR.PROSTOR_ID'
      else if rgSort.ItemIndex = 2 then
        Stavek := Stavek + 'order by PROSTOR.TIP_PROSTOR_ID,PROSTOR.RAJON,PROSTOR.PROSTOR_ID'
      else
        Stavek := Stavek + 'order by PROSTOR.TIP_PROSTOR_ID,PROSTOR.PROSTOR_ID';

      sqlSobe.SQL.Text := Stavek;

    end;

    sqlSobe.ParamByName('Kat').asinteger:=IzbranaKat;
    sqlSobe.ParamByName('Obrat').asinteger:=TekociObrat;
    sqlSobe.Open;


    Y := FixRow;

    TekociTip := sqlSobeTIP_PROSTOR_ID.AsInteger;
    TekoceNadstropje := sqlSobeNADSTROPJE.AsInteger;

    while not(sqlSobe.EOF) do begin

      if rgSort.ItemIndex = 0 then begin
        if TekoceNadstropje <> sqlSobeNADSTROPJE.AsInteger then begin
          Y := Y + 1;
          TekoceNadstropje := sqlSobeNADSTROPJE.AsInteger;
        end;
      end
      else begin
        if TekociTip <> sqlSobeTIP_PROSTOR_ID.AsInteger then begin
          Y := Y + 1;
          TekociTip := sqlSobeTIP_PROSTOR_ID.AsInteger;
        end;
      end;

      for I:=1 to sqlSobeSTATUS_PROSTOR.AsInteger do begin

        Tip := '';
        if PlahtaOznakaTip_prm > 0 then begin
          if PlahtaOznakaTip_prm = 1 then
            Tip := sqlsobeNAZIV.AsString
          else
            Tip := copy(sqlsobeNAZIV.AsString,1,PlahtaOznakaTip_prm);
          Tip := Tip + '/';
        end;

        if PrnOznakaSobe_prm AND (sqlSobeOZNAKA.AsString <> '') then
          Soba := sqlSobeOZNAKA.AsString
        else
          Soba := IntToStr(sqlSobe['PROSTOR_ID']);

        if I=1 then
          mreza.cells[0,Y] := IntToZeroStr(sqlSobe['TIP_PROSTOR_ID'],2)+'/'+Tip+
                              LeftPadChr(Soba,5,' ')
        else
          mreza.cells[0,Y] := IntToZeroStr(sqlSobe['TIP_PROSTOR_ID'],2)+'/'+Tip+
                              LeftPadChr(Soba,5,' ')+Chr(Ord('a')-2+I);
        mreza.objects[0,Y]:=TObject(Integer(sqlSobe['KATEGORIJA_ID'] * 100000 + sqlSobe['PROSTOR_ID']));
//        mreza.objects[0,Y]:=TObject(Integer(sqlSobe['PROSTOR_ID']));
        Y := Y + 1;
      end;

      sqlSobe.next;
    end;

    mreza.rowcount:=Y;

    sqlsobe.Close;
  end;

  procedure PostaviOpomnik;
  begin
    sqlOpomnik.Close;
    sqlOpomnik.paramByName('Datum').AsDateTime := Datum_Od;
    sqlOpomnik.paramByName('DatumDo').AsDateTime := Datum_Do;
    sqlOpomnik.Open;
  end;

begin { PostaviMrezo }
  PobrisiMrezo;

  mreza.cells[0,1] := PrevedenTekst('Nerazporejeno');
  mreza.cells[0,2] := PrevedenTekst('Prosto');

  if Oblika_kred <> 2 then begin
    if cbLezisca.Checked then
      PostaviY_koordinato_Lezi
    else
      PostaviY_koordinato;
  end;
  PostaviX_koordinato;
  PostaviOpomnik;
end;

procedure TdlgPlahta_kred.PostaviPlahto(pozor : boolean);
begin { PostaviPlahto }
  PostaviMrezo;
  OsveziPlahto(pozor);
end;

procedure TdlgPlahta_kred.OsveziPlahto(pozor : boolean);
var
  Stat,Barva : Integer;

(*  ----
  for x:=0 to mreza.colcount-1 do
    for y:=0 to mreza.rowcount-1 do begin
      mreza.cells[x,y]:='';
      if (x=0) OR (y<FixRow) then
        mreza.objects[x,y]:=TObject(0)
      else begin
        {mreza.objects[x,y]:=TObject(TPodatkiCelice.Update('',0,0,0,0));}
        if assigned(mreza.objects[x,y]) then
          TPodatkiCelice(mreza.objects[x,y]).Free;
        mreza.objects[x,y]:=NIL;
      end;
    end;

  ----*)

  procedure PobrisiPodatke;
  var x,y,I : integer;
  begin
    for x:=1 to mreza.colcount-1 do
      for y:=1 to FixRow-1 do begin
        mreza.cells[x,y]:='';
        mreza.objects[x,y]:=TObject(0);
      end;

    for x:=1 to mreza.colcount-1 do
      for y:=FixRow to mreza.rowcount-1 do begin
        mreza.cells[x,y]:='';
        if assigned(mreza.objects[x,y]) then begin
          mreza.objects[x,y].free;
          mreza.objects[x,y]:=NIL;
        end;

        mreza.objects[x,y]:=TObject(TPodatkiCelice.Create('',0,0,0,0,0,'','',0,0,0,0));
         //TPodatkiCelice(mreza.objects[x,y]).Update('',0,0,0,0,0,'','',0,0,0,0);
      end;

    if assigned(SeznamPrebukiran) then begin
      SeznamPrebukiran.Clear;
    end;

    (*if (not (false {PlahtaMreza_prm})) then*)
      PostaviX_koordinato;
  end;

  procedure PoisciKoordinate(Dat : TDateTime; Soba : Integer; var X,Y : integer);
  var
    I : Integer;
  begin
    X:=0; Y:=0;
    for I:=1 to mreza.colcount-1 do begin
      if Integer(mreza.Objects[I,0]) = Trunc(Dat) then begin
        X := I;
        Break;
      end;
    end;

    for I:=FixRow to mreza.rowcount-1 do begin
      if Integer(mreza.Objects[0,I]) mod 100000 = Soba then begin
     // if Integer(mreza.Objects[0,I]) = Soba then begin
        Y := I;
        Break;
      end;
    end;
  end;

  function KontrolaPoLez_OK(Col,Row : integer; Spol : string) : boolean;
  var
    RRow : Integer;
  begin
    Result := true;

    if (TPodatkiCelice(mreza.Objects[Col,Row]).status <> 0) then
      Result := false

    else begin
      RRow := 0;

      if (Row > FixRow) AND
         (Integer(mreza.Objects[0,Row]) = Integer(mreza.Objects[0,Row-1])) then
        RRow := Row-1

      else if (Row < mreza.rowcount-1) AND
              (Integer(mreza.Objects[0,Row]) = Integer(mreza.Objects[0,Row+1])) then
        RRow := Row+1;


      if RRow<>0 then begin
        if (Spol = '') then
          Result := TPodatkiCelice(mreza.Objects[Col,RRow]).status = 0
        else
          Result := (TPodatkiCelice(mreza.Objects[Col,RRow]).status = 0) OR
                    (TPodatkiCelice(mreza.Objects[Col,RRow]).spol = Spol);
      end;
    end;
  end;

  function JeUstrezniTip(R, T : Integer) : boolean;
  begin
    if PoKategorijah=1 then
      Result := Integer(mreza.Objects[0,R]) div 100000 > 0
    else if PoKategorijah=2 then
      Result := Integer(mreza.Objects[0,R]) div 100000 = T
    else
      Result := (copy(mreza.cells[0,R],1,2) = IntToZeroStr(T,2));
  end;

  procedure PoisciProstoKoordinato(Dat : TDateTime; Tip : Integer; Spol : string; var X,Y : integer);
  var
    I : Integer;
  begin
    X:=0; Y:=0;
    for I:=1 to mreza.colcount-1 do begin
      if Integer(mreza.Objects[I,0]) = Trunc(Dat) then begin
        X := I;
        Break;
      end;
    end;

    for I:=FixRow to mreza.rowcount-1 do begin
     { if (copy(mreza.cells[0,I],1,2) = IntToZeroStr(Tip,2)) AND
         (TPodatkiCelice(mreza.Objects[X,I]).status = 0) then begin
        Y := I; Exit;
      end; }

      if JeUstrezniTip(I, Tip) {(copy(mreza.cells[0,I],1,2) = IntToZeroStr(Tip,2))} then begin
        if cbLezisca.Checked then begin
          if KontrolaPoLez_OK(X,I, Spol) then begin
            Y := I; Exit;
          end;
        end
        else begin
          if TPodatkiCelice(mreza.Objects[X,I]).status = 0 then begin
            Y := I; Exit;
          end;
        end;
      end;

    end;
  end;

  function PoisciProstiBlok(Dat : TDateTime; Dni,Sob,Tip : Integer; Spol : string; var X,Y, N : integer) : boolean;
  var
    J,I,V : Integer;
    OK : boolean;
  begin
    Result := false;
    X:=0; Y:=0;
    for I:=1 to mreza.colcount-1 do begin
      if Integer(mreza.Objects[I,0]) = Trunc(Dat) then begin
        X := I;
        Break;
      end;
    end;

    for V:=FixRow to mreza.rowcount-1 do begin
      if JeUstrezniTip(V, Tip) then begin

        OK := true;
        for I:=0 to Dni do begin
          if cbLezisca.Checked then begin
            if not KontrolaPoLez_OK(X+I,V, Spol) then
              OK := false;
          end
          else begin
            if TPodatkiCelice(mreza.Objects[X+I,V]).status <> 0 then
              OK := false;
          end;
        end;

        if OK then begin
          Y := V;
          N := 1;


          for J:=2 to Sob do begin
            for I:=0 to Dni do begin
              if cbLezisca.Checked then begin
                if not KontrolaPoLez_OK(X+I,V+J-1, Spol) then
                  OK := false;
              end
              else begin
                if (not JeUstrezniTip(V+J-1, Tip)) { (copy(mreza.cells[0,V+J-1],1,2) <> IntToZeroStr(Tip,2))} OR (TPodatkiCelice(mreza.Objects[X+I,V+J-1]).status <> 0) then
                  OK := false;
              end;
            end;

            if OK then
              Inc(N)
            else
              Break;
          end;

          Result := true;
          Exit;
        end;

      end;
    end;
  end;


  function PoisciProstoVrsto(Dat : TDateTime; Dni,Tip : Integer; Spol : string; var X,Y : integer) : boolean;
  var
    I,V : Integer;
    OK : boolean;
  begin
    Result := false;
    X:=0; Y:=0;
    for I:=1 to mreza.colcount-1 do begin
      if Integer(mreza.Objects[I,0]) = Trunc(Dat) then begin
        X := I;
        Break;
      end;
    end;

    for V:=FixRow to mreza.rowcount-1 do begin
      if JeUstrezniTip(V, Tip) then begin

        OK := true;
        for I:=0 to Dni do begin
          if cbLezisca.Checked then begin
            if not KontrolaPoLez_OK(X+I,V, Spol) then
              OK := false;
          end
          else begin
            if TPodatkiCelice(mreza.Objects[X+I,V]).status <> 0 then
              OK := false;
          end;
        end;

        if OK then begin
          Y := V;
          Result := true;
          Exit;
        end;

      end;
    end;

  end;

  function PoisciVstaviProstoVrsto(Dat : TDateTime; Dni,Tip : Integer; var X,Y : integer) : boolean;
  var
    I,V : Integer;
    OK : boolean;
  begin
    Result := false;
    X:=0; Y:=0;
    for I:=1 to mreza.colcount-1 do begin
      if Integer(mreza.Objects[I,0]) = Trunc(Dat) then begin
        X := I;
        Break;
      end;
    end;

    for V:=FixRow to mreza.rowcount-1 do begin
      if (Integer(mreza.Objects[0,V]) = 0) OR (Integer(mreza.Objects[0,V]) = Tip) then begin

        OK := true;
        for I:=0 to Dni do begin
          if TPodatkiCelice(mreza.Objects[X+I,V]).status <> 0 then
            OK := false;
        end;

        if OK then begin
          Y := V;
          Result := true;

          if (Integer(mreza.Objects[0,Y]) = 0) then begin
            mreza.cells[0,Y]:=IntToZeroStr(Tip,2)+' Tip';
            mreza.objects[0,Y]:=TObject(Integer(Tip));
          end;

          Exit;
        end;

      end;
    end;

    if Y=0 then begin
      mreza.rowcount:=mreza.rowcount + 1;
      Y := mreza.rowcount-1;

      for I:=0 to mreza.colcount-1 do begin
        mreza.cells[I,Y]:='';
        if (I=0) then begin
          mreza.objects[I,Y]:=TObject(Integer(Tip));
          mreza.cells[I,Y]:=IntToZeroStr(Tip,2)+' Tip';
        end
        else begin
          if assigned(mreza.objects[I,Y]) then begin
            TPodatkiCelice(mreza.objects[I,Y]).Free;
            mreza.objects[I,Y]:=NIL;
          end;
          mreza.objects[I,y]:=TObject(TPodatkiCelice.Create('',0,0,0,0,0,'','',0,0,0,0));
        end;
      end;
    end;

  end;

  procedure PostaviPrijave;

    procedure PostaviPodatkeSobe;
    var
      D_od,D_do : TDateTime;
      Dni,X,Y,I : Integer;
      Niz : string;
    begin
      if Datum_Od > sqlPrijaveDAT_PRI.AsDateTime then
        D_od := Datum_Od
      else
        D_od := sqlPrijaveDAT_PRI.AsDateTime;

      if Datum_Do < sqlPrijaveDAT_ODH.AsDateTime then
        D_do := Datum_Do+1
      else
        D_do := sqlPrijaveDAT_ODH.AsDateTime;

      Dni := Trunc(D_do) - Trunc(D_od);

      PoisciKoordinate(D_od,sqlPrijavePROSTOR_ID.AsInteger, X,Y);

      for I:=0 to Dni-1 do begin

          if (TPodatkiCelice(mreza.Objects[X+I,Y]).status in [0,7]) then begin
            Niz := copy(sqlPrijaveIMEGOSTA.AsString,(I*5)+1,5);
            Niz := RPadS(Niz,5,'.');

            mreza.cells[X+I,Y] := Niz;
            if assigned(mreza.objects[X+I,Y]) then begin
              mreza.objects[X+I,Y].free;
              mreza.objects[X+I,Y]:=NIL;
            end;
            mreza.objects[X+I,Y]:=TObject(TPodatkiCelice.Create(sqlPrijaveIMEGOSTA.AsString, 1,1,
                                                                sqlPrijavePRIJAVA_ID.AsInteger,
                                                                sqlPrijaveREZERVACIJA_ID.AsInteger,
                                                                sqlPrijavePOSTAVKA_ID.AsInteger,
                                                                sqlPrijaveSPOL.AsString,
                                                                sqlPrijaveALI_ZASEDA_LEZ.AsString,
                                                                X, X+Dni-1, Y, Y));
          end;
        {end;}
      end;
    end;

    procedure PostaviPodatkeSobe_Lezi;
    var
      D_od,D_do : TDateTime;
      Dni,X,Y,I, Yy,Iy : Integer;
      Niz : string;
      OK,PrviVpis,Vpis : boolean;

      function LizisceNiProsto : boolean;
      var
        I : Integer;
      begin
        Result := false;
        for I:=0 to Dni-1 do
          if {(TPodatkiCelice(mreza.Objects[X+I,Y]).status<>0) OR}
             (mreza.cells[X+I,Y] <> '') AND (mreza.cells[X+I,Y] <> '    |') then begin
            Result := true;
            Exit;
          end;
      end;

    begin
      if Datum_Od > sqlPrijaveDAT_PRI.AsDateTime then
        D_od := Datum_Od
      else
        D_od := sqlPrijaveDAT_PRI.AsDateTime;

      if Datum_Do < sqlPrijaveDAT_ODH.AsDateTime then
        D_do := Datum_Do+1
      else
        D_do := sqlPrijaveDAT_ODH.AsDateTime;

      Dni := Trunc(D_do) - Trunc(D_od);

      PoisciKoordinate(D_od,sqlPrijavePROSTOR_ID.AsInteger, X,Y);

      OK := false;
      PrviVpis := true;
      Vpis := false;

      while LizisceNiProsto AND
            (Integer(mreza.Objects[0,Y]) mod 100000 = sqlPrijavePROSTOR_ID.AsInteger) do
        Inc(Y);

      if (Integer(mreza.Objects[0,Y]) mod 100000 <> sqlPrijavePROSTOR_ID.AsInteger) then
        Dec(Y);

      OK := false;
      PrviVpis := true;
      Vpis := false;

      Yy := Y;  Iy := 0;
      while (sqlPrijaveALI_ZASEDA_LEZ.AsString<>'D') AND
            (Integer(mreza.Objects[0,Y+Iy+1]) = Integer(mreza.Objects[0,Y])) do
        Inc(Iy);

      repeat
        for I:=0 to Dni-1 do begin

          {if I=Dni then begin
            Niz:=')';
            mreza.cells[X+I,Y] := Niz;
          end
          else begin}
            if (TPodatkiCelice(mreza.Objects[X+I,Y]).status in [0,7])  then begin
              if PrviVpis then begin
                Niz := copy(sqlPrijaveIMEGOSTA.AsString,(I*5)+1,5);
                Niz := RPadS(Niz,5,'.');

                mreza.cells[X+I,Y] := Niz;
              end
              else
                mreza.cells[X+I,Y] := '';

              if assigned(mreza.objects[X+I,Y]) then begin
                mreza.objects[X+I,Y].free;
                mreza.objects[X+I,Y]:=NIL;
              end;
              mreza.objects[X+I,Y]:=TObject(TPodatkiCelice.Create(sqlPrijaveIMEGOSTA.AsString, 1,1,
                                                                  sqlPrijavePRIJAVA_ID.AsInteger,
                                                                  sqlPrijaveREZERVACIJA_ID.AsInteger,
                                                                  sqlPrijavePOSTAVKA_ID.AsInteger,
                                                                  sqlPrijaveSPOL.AsString,
                                                                  sqlPrijaveALI_ZASEDA_LEZ.AsString,
                                                                  X, X+Dni-1, Yy, Yy+Iy));
              Vpis := true;
            end
            else begin
              if mreza.cells[X+I,Y] = '' then begin
                if PrviVpis then begin
                  Niz := copy(sqlPrijaveIMEGOSTA.AsString,(I*5)+1,5);
                  Niz := RPadS(Niz,5,'.');

                  mreza.cells[X+I,Y] := Niz;
                end;

                if assigned(mreza.objects[X+I,Y]) then begin
                  mreza.objects[X+I,Y].free;
                  mreza.objects[X+I,Y]:=NIL;
                end;
                mreza.objects[X+I,Y]:=TObject(TPodatkiCelice.Create(sqlPrijaveIMEGOSTA.AsString, 1,1,
                                                                    sqlPrijavePRIJAVA_ID.AsInteger,
                                                                    sqlPrijaveREZERVACIJA_ID.AsInteger,
                                                                    sqlPrijavePOSTAVKA_ID.AsInteger,
                                                                    sqlPrijaveSPOL.AsString,
                                                                    sqlPrijaveALI_ZASEDA_LEZ.AsString,
                                                                    X, X+Dni-1, Yy, Yy+Iy));
                Vpis := true;
              end;
            end;
          {end;}
        end;

        PrviVpis := not Vpis;

        if (sqlPrijaveALI_ZASEDA_LEZ.AsString='D') AND  Vpis then
          OK := true
        else begin
          Inc(Y);
          OK := Integer(mreza.Objects[0,Y]) mod 100000 <> sqlPrijavePROSTOR_ID.AsInteger;
        end;
      until OK
    end;

  begin
    if Datum_Od < Date-1 then begin
      sqlPrijave.Close;
      sqlPrijave.SQL.Text := sqlPrijave_nazaj.SQL.Text;
      sqlPrijave.ParamByName('Obrat').asinteger:=TekociObrat;
      sqlPrijave.ParamByName('Kat').asinteger:=IzbranaKat;
      sqlPrijave.paramByName('Datum').AsDateTime := Datum_Od;
      sqlPrijave.paramByName('DatumDo').AsDateTime := Datum_Do;
      sqlPrijave.Open;
    end
    else begin
      sqlPrijave.Close;
      sqlPrijave.SQL.Text := sqlPrijave_naprej.SQL.Text;
      sqlPrijave.ParamByName('Obrat').asinteger:=TekociObrat;
      sqlPrijave.ParamByName('Kat').asinteger:=IzbranaKat;
      sqlPrijave.Open;
    end;

    while not(sqlPrijave.EOF) do begin

      if cbLezisca.Checked then
        PostaviPodatkeSobe_Lezi
      else
        PostaviPodatkeSobe;

      sqlPrijave.next;
    end;

    sqlPrijave.Close;
  end;

  procedure PostaviZakupeSob;

    function DolzinaZakupa(X1,X2, Y : integer) : integer;
    var
      I : Integer;
    begin
      Result := X2;

      for I:=X1 to X2 do begin
        if (TPodatkiCelice(mreza.Objects[I,Y]).Prijava=sqlZakupSobePOGODBA_ID.AsInteger) then
          Break;

      end;
      Result := I-1;
    end;

    procedure PostaviPodatkeSobe;
    var
      D_od,D_do : TDateTime;
      Dni,X,Y,I,J, X1,X2 : Integer;
      Niz,Naziv : string;
    begin
      if Datum_Od > sqlZakupSobeDatumOpcije.AsDateTime then
        D_od := Datum_Od
      else
        D_od := sqlZakupSobeDatumOpcije.AsDateTime;

      if Datum_Do < sqlZakupSobeDATUM_DO.AsDateTime then
        D_do := Datum_Do+1
      else
        D_do := sqlZakupSobeDATUM_DO.AsDateTime;

      Dni := Trunc(D_do) - Trunc(D_od);

      PoisciKoordinate(D_od,sqlZakupSobePROSTOR_ID.AsInteger, X,Y);

      if Y=0 then begin
        if Pozor then
          MessageDlg(PrevedenTekst('Soba ')+IntToStr(sqlZakupSobePROSTOR_ID.AsInteger)+PrevedenTekst(' ne obstaja v seznamu!'),mtError,[mbOk],0);
        Exit;
      end;

      Naziv := sqlZakupSobeNAZIV.AsString;
      J := -1;
      X1 := X;
      X2 := X+Dni-1;

      for I:=0 to Dni-1 do begin
        if TPodatkiCelice(mreza.Objects[X+I,Y]).status=0 then begin
          if J=-1 then begin
            J := 0;
            X1 := X+I;
            X2 := DolzinaZakupa(X1,X+Dni-1, Y);
          end
          else
            Inc(J);

          Niz := copy(Naziv,(J*6)+1,6);
          Niz := RPadS(Niz,6,'.');
          {if Niz='' then
            Niz:='......';}

          mreza.cells[X+I,Y] := {mreza.cells[X+I,Y] +} Niz{sqlPrijaveIMEGOSTA.AsString};

          if assigned(mreza.objects[X+I,Y]) then begin
            mreza.objects[X+I,Y].free;
            mreza.objects[X+I,Y]:=NIL;
          end;
          mreza.objects[X+I,Y]:=TObject(TPodatkiCelice.Create(Naziv,7,7,
                                                              sqlZakupSobePOGODBA_ID.AsInteger,
                                                              0,0,'','',
                                                              X1, X2, {X, X+Dni-1,} Y, Y))
        end
        else begin
          J := -1;
          if (TPodatkiCelice(mreza.Objects[X+I,Y]).status<>1) AND
             (TPodatkiCelice(mreza.Objects[X+I,Y]).Prijava<>sqlZakupSobePOGODBA_ID.AsInteger) then
            mreza.cells[X+I,Y] := 'NAPAKA';

        end;
      end;
    end;

    procedure PostaviPodatkeSobe_Lezi;
    var
      D_od,D_do : TDateTime;
      Dni,X,Y,I,J, X1,X2, Yy,Iy : Integer;
      Niz,Naziv : string;
      OK,PrviVpis : boolean;
    begin
      if Datum_Od > sqlZakupSobeDatumOpcije.AsDateTime then
        D_od := Datum_Od
      else
        D_od := sqlZakupSobeDatumOpcije.AsDateTime;

      if Datum_Do < sqlZakupSobeDATUM_DO.AsDateTime then
        D_do := Datum_Do+1
      else
        D_do := sqlZakupSobeDATUM_DO.AsDateTime;

      Dni := Trunc(D_do) - Trunc(D_od);

      PoisciKoordinate(D_od,sqlZakupSobePROSTOR_ID.AsInteger, X,Y);

      if Y=0 then begin
        if Pozor then
          MessageDlg(PrevedenTekst('Soba ')+IntToStr(sqlZakupSobePROSTOR_ID.AsInteger)+PrevedenTekst(' ne obstaja v seznamu!'),mtError,[mbOk],0);
        Exit;
      end;

      Naziv := sqlZakupSobeNAZIV.AsString;

      PrviVpis := true;
      OK := false;
      J := -1;
      X1 := X;
      X2 := X+Dni-1;

      Yy := Y;  Iy := 0;
      while (Integer(mreza.Objects[0,Y+Iy+1]) = Integer(mreza.Objects[0,Y])) do
        Inc(Iy);


      repeat
        for I:=0 to Dni-1 do begin
          if TPodatkiCelice(mreza.Objects[X+I,Y]).status=0 then begin

            if PrviVpis then begin
              if J=-1 then begin
                J := 0;
                X1 := X+I;
                X2 := DolzinaZakupa(X1,X+Dni-1, Y);
              end
              else
                Inc(J);

              Niz := copy(Naziv,(J*6)+1,6);
              Niz := RPadS(Niz,6,'.');

              mreza.cells[X+I,Y] := {mreza.cells[X+I,Y] +} Niz{sqlPrijaveIMEGOSTA.AsString};
            end
            else
              mreza.cells[X+I,Y] := '';

            if assigned(mreza.objects[X+I,Y]) then begin
              mreza.objects[X+I,Y].free;
              mreza.objects[X+I,Y]:=NIL;
            end;
            mreza.objects[X+I,Y]:=TObject(TPodatkiCelice.Create(Naziv,7,7,
                                                                sqlZakupSobePOGODBA_ID.AsInteger,
                                                                0,0,'','',
                                                                X1, X2, {X, X+Dni-1,} Yy, Yy+Iy));
          end
          else begin
            J := -1;
            if (TPodatkiCelice(mreza.Objects[X+I,Y]).status<>1) AND
               (TPodatkiCelice(mreza.Objects[X+I,Y]).Prijava<>sqlZakupSobePOGODBA_ID.AsInteger) then
              mreza.cells[X+I,Y] := 'NAPAKA';
            end;
        end;

        PrviVpis := false;
        Inc(Y);
        OK := Integer(mreza.Objects[0,Y]) mod 100000 <> sqlZakupSobePROSTOR_ID.AsInteger;
      until OK
    end;

  begin
    sqlZakupSobe.Close;
    sqlZakupSobe.paramByName('Obrat').AsInteger := TekociObrat;
    sqlZakupSobe.ParamByName('Kat').asinteger:=IzbranaKat;
    sqlZakupSobe.paramByName('Datum').AsDateTime := Date;
    sqlZakupSobe.paramByName('DatumDo').AsDateTime := Datum_Do;
    sqlZakupSobe.Open;

    while not(sqlZakupSobe.EOF) do begin

      if cbLezisca.Checked then
        PostaviPodatkeSobe_Lezi
      else
        PostaviPodatkeSobe;

      sqlZakupSobe.next;
    end;

    sqlZakupSobe.Close;
  end;

  procedure PostaviNeuporabne;

    procedure PostaviPodatkeSobe;
    var
      D_od,D_do : TDateTime;
      Dni,X,Y,I : Integer;
      Niz,Naziv : string;
    begin
      if Datum_Od > Date{sqlNeuporabDATUM_ZAC.AsDateTime} then
        D_od := Datum_Od
      else
        D_od := Date{sqlNeuporabDATUM_ZAC.AsDateTime};

      if Datum_Do < sqlNeuporabDATUM_KON.AsDateTime then
        D_do := Datum_Do+1
      else
        D_do := sqlNeuporabDATUM_KON.AsDateTime;

      Dni := Trunc(D_do) - Trunc(D_od);

      PoisciKoordinate(D_od,sqlNeuporabPROSTOR_ID.AsInteger, X,Y);

      if Y=0 then begin
        if Pozor then
          MessageDlg(PrevedenTekst('Soba ')+IntToStr(sqlNeuporabPROSTOR_ID.AsInteger)+PrevedenTekst(' ne obstaja v seznamu!'),mtError,[mbOk],0);
        Exit;
      end;

      Naziv := PrevedenTekst(sqlNeuporabNAZIV_OSEBA.AsString);

      for I:=0 to Dni-1 do begin
        if TPodatkiCelice(mreza.Objects[X+I,Y]).status=0 then begin
          Niz := copy(Naziv,(I*6)+1,6);
          Niz := RPadS(Niz,6,'.');
          {if Niz='' then
            Niz:='......';}

          mreza.cells[X+I,Y] := {mreza.cells[X+I,Y] +} Niz{sqlPrijaveIMEGOSTA.AsString};

          if assigned(mreza.objects[X+I,Y]) then begin
            mreza.objects[X+I,Y].free;
            mreza.objects[X+I,Y]:=NIL;
          end;
          mreza.objects[X+I,Y]:=TObject(TPodatkiCelice.Create(Naziv,99,99, 0,0,0,'','', X, X+Dni-1, Y, Y))
        end
        else begin
          {mreza.cells[X+I,Y] := 'NAPAKA';}
        end;
      end;
    end;

    procedure PostaviPodatkeSobe_Lezi;
    var
      D_od,D_do : TDateTime;
      Dni,X,Y,I, Yy,Iy : Integer;
      Niz,Naziv : string;
      OK,PrviVpis : boolean;
    begin
      if Datum_Od > Date{sqlNeuporabDATUM_ZAC.AsDateTime} then
        D_od := Datum_Od
      else
        D_od := Date{sqlNeuporabDATUM_ZAC.AsDateTime};

      if Datum_Do < sqlNeuporabDATUM_KON.AsDateTime then
        D_do := Datum_Do+1
      else
        D_do := sqlNeuporabDATUM_KON.AsDateTime;

      Dni := Trunc(D_do) - Trunc(D_od);

      PoisciKoordinate(D_od,sqlNeuporabPROSTOR_ID.AsInteger, X,Y);

      if Y=0 then begin
        if Pozor then
          MessageDlg(PrevedenTekst('Soba ')+IntToStr(sqlNeuporabPROSTOR_ID.AsInteger)+PrevedenTekst(' ne obstaja v seznamu!'),mtError,[mbOk],0);
        Exit;
      end;

      Naziv := PrevedenTekst(sqlNeuporabNAZIV_OSEBA.AsString);

      PrviVpis := true;
      OK := false;

      Yy := Y;  Iy := 0;
      while (Integer(mreza.Objects[0,Y+Iy+1]) = Integer(mreza.Objects[0,Y])) do
        Inc(Iy);

      repeat
        for I:=0 to Dni-1 do begin
          if TPodatkiCelice(mreza.Objects[X+I,Y]).status=0 then begin

            if PrviVpis then begin
              Niz := copy(Naziv,(I*6)+1,6);
              Niz := RPadS(Niz,6,'.');

              mreza.cells[X+I,Y] := {mreza.cells[X+I,Y] +} Niz{sqlPrijaveIMEGOSTA.AsString};
            end
            else
              mreza.cells[X+I,Y] := '';

            if assigned(mreza.objects[X+I,Y]) then begin
              mreza.objects[X+I,Y].free;
              mreza.objects[X+I,Y]:=NIL;
            end;
            mreza.objects[X+I,Y]:=TObject(TPodatkiCelice.Create(Naziv,99,99, 0,0,0,'','', X, X+Dni-1, Yy, Yy+Iy));
          end
          else begin
            {mreza.cells[X+I,Y] := 'NAPAKA';}
          end;
        end;

        PrviVpis := false;
        Inc(Y);
        OK := Integer(mreza.Objects[0,Y]) mod 100000 <> sqlNeuporabPROSTOR_ID.AsInteger;
      until OK
    end;

  begin
    sqlNeuporab.Close;
    sqlNeuporab.paramByName('Obrat').AsInteger := TekociObrat;
    sqlNeuporab.ParamByName('Kat').asinteger:=IzbranaKat;
    sqlNeuporab.paramByName('Datum').AsDateTime := Date;
    sqlNeuporab.Open;

    while not(sqlNeuporab.EOF) do begin

      if cbLezisca.Checked then
        PostaviPodatkeSobe_Lezi
      else
        PostaviPodatkeSobe;

      sqlNeuporab.next;
    end;

    sqlNeuporab.Close;
  end;

  procedure PostaviNeociscene;

    procedure PostaviPodatkeSobe;
    var
      D_od,D_do : TDateTime;
      Dni,X,Y,I : Integer;
      Niz,Naziv : string;
    begin
      if Datum_Od > Date{sqlNeuporabDATUM_ZAC.AsDateTime} then
        D_od := Datum_Od
      else
        D_od := Date{sqlNeuporabDATUM_ZAC.AsDateTime};

      if Datum_Do < sqlNeociscenDATUM_KON.AsDateTime then
        D_do := Datum_Do+1
      else
        D_do := sqlNeociscenDATUM_KON.AsDateTime;

      Dni := Trunc(D_do) - Trunc(D_od);

      PoisciKoordinate(D_od,sqlNeociscenPROSTOR_ID.AsInteger, X,Y);

      if Y=0 then begin
        if Pozor then
          MessageDlg(PrevedenTekst('Soba ')+IntToStr(sqlNeociscenPROSTOR_ID.AsInteger)+PrevedenTekst(' ne obstaja v seznamu!'),mtError,[mbOk],0);
        Exit;
      end;

      Naziv := PrevedenTekst(sqlNeociscenNAZIV_OSEBA.AsString);

      for I:=0 to Dni-1 do begin
        if TPodatkiCelice(mreza.Objects[X+I,Y]).status=0 then begin
          Niz := copy(Naziv,(I*6)+1,6);
          Niz := RPadS(Niz,6,'.');
          {if Niz='' then
            Niz:='......';}

          mreza.cells[X+I,Y] := {mreza.cells[X+I,Y] +} Niz{sqlPrijaveIMEGOSTA.AsString};

          if assigned(mreza.objects[X+I,Y]) then begin
            mreza.objects[X+I,Y].free;
            mreza.objects[X+I,Y]:=NIL;
          end;
          mreza.objects[X+I,Y]:=TObject(TPodatkiCelice.Create(Naziv,98,98, 0,0,0,'','', X, X+Dni-1, Y, Y))
        end
        else begin
          {mreza.cells[X+I,Y] := 'NAPAKA';}
        end;
      end;
    end;

    procedure PostaviPodatkeSobe_Lezi;
    var
      D_od,D_do : TDateTime;
      Dni,X,Y,I, Yy,Iy : Integer;
      Niz,Naziv : string;
      OK,PrviVpis : boolean;
    begin
      if Datum_Od > Date{sqlNeociscenDATUM_ZAC.AsDateTime} then
        D_od := Datum_Od
      else
        D_od := Date{sqlNeociscenDATUM_ZAC.AsDateTime};

      if Datum_Do < sqlNeociscenDATUM_KON.AsDateTime then
        D_do := Datum_Do+1
      else
        D_do := sqlNeociscenDATUM_KON.AsDateTime;

      Dni := Trunc(D_do) - Trunc(D_od);

      PoisciKoordinate(D_od,sqlNeociscenPROSTOR_ID.AsInteger, X,Y);

      if Y=0 then begin
        if Pozor then
          MessageDlg(PrevedenTekst('Soba ')+IntToStr(sqlNeociscenPROSTOR_ID.AsInteger)+PrevedenTekst(' ne obstaja v seznamu!'),mtError,[mbOk],0);
        Exit;
      end;

      Naziv := PrevedenTekst(sqlNeociscenNAZIV_OSEBA.AsString);

      PrviVpis := true;
      OK := false;

      Yy := Y;  Iy := 0;
      while (Integer(mreza.Objects[0,Y+Iy+1]) = Integer(mreza.Objects[0,Y])) do
        Inc(Iy);

      repeat
        for I:=0 to Dni-1 do begin
          if TPodatkiCelice(mreza.Objects[X+I,Y]).status=0 then begin

            if PrviVpis then begin
              Niz := copy(Naziv,(I*6)+1,6);
              Niz := RPadS(Niz,6,'.');

              mreza.cells[X+I,Y] := {mreza.cells[X+I,Y] +} Niz{sqlPrijaveIMEGOSTA.AsString};
            end
            else
              mreza.cells[X+I,Y] := '';

            if assigned(mreza.objects[X+I,Y]) then begin
              mreza.objects[X+I,Y].free;
              mreza.objects[X+I,Y]:=NIL;
            end;
            mreza.objects[X+I,Y]:=TObject(TPodatkiCelice.Create(Naziv,98,98, 0,0,0,'','', X, X+Dni-1, Yy, Yy+Iy));
          end
          else begin
            {mreza.cells[X+I,Y] := 'NAPAKA';}
          end;
        end;

        PrviVpis := false;
        Inc(Y);
        OK := Integer(mreza.Objects[0,Y]) mod 100000 <> sqlNeociscenPROSTOR_ID.AsInteger;
      until OK
    end;

  begin
    sqlNeociscen.Close;
    sqlNeociscen.paramByName('Obrat').AsInteger := TekociObrat;
    sqlNeociscen.ParamByName('Kat').asinteger:=IzbranaKat;
    sqlNeociscen.paramByName('Datum').AsDateTime := Date;
    sqlNeociscen.Open;

    while not(sqlNeociscen.EOF) do begin

      if cbLezisca.Checked then
        PostaviPodatkeSobe_Lezi
      else
        PostaviPodatkeSobe;

      sqlNeociscen.next;
    end;

    sqlNeociscen.Close;
  end;

  procedure PostaviBlokirane;

    procedure PostaviPodatkeSobe;
    var
      D_od,D_do : TDateTime;
      Dni,X,Y,I : Integer;
      Niz,Naziv : string;
    begin
      if Datum_Od > sqlBlokiraneDATUM_ZAC.AsDateTime then
        D_od := Datum_Od
      else
        D_od := sqlBlokiraneDATUM_ZAC.AsDateTime;

      if Datum_Do < sqlBlokiraneDATUM_KON.AsDateTime then
        D_do := Datum_Do+1
      else
        D_do := sqlBlokiraneDATUM_KON.AsDateTime;

      Dni := Trunc(D_do) - Trunc(D_od);

      PoisciKoordinate(D_od,sqlBlokiranePROSTOR_ID.AsInteger, X,Y);

      if Y=0 then begin
        if Pozor then
          MessageDlg(PrevedenTekst('Soba ')+IntToStr(sqlBlokiranePROSTOR_ID.AsInteger)+PrevedenTekst(' ne obstaja v seznamu!'),mtError,[mbOk],0);
        Exit;
      end;

      Naziv := sqlBlokiraneNAZIV_OSEBA.AsString;

      for I:=0 to Dni-1 do begin
        if TPodatkiCelice(mreza.Objects[X+I,Y]).status=0 then begin
          Niz := copy(Naziv,(I*6)+1,6);
          Niz := RPadS(Niz,6,'.');
          {if Niz='' then
            Niz:='......';}

          mreza.cells[X+I,Y] := {mreza.cells[X+I,Y] +} Niz{sqlPrijaveIMEGOSTA.AsString};

          if assigned(mreza.objects[X+I,Y]) then begin
            mreza.objects[X+I,Y].free;
            mreza.objects[X+I,Y]:=NIL;
          end;
          mreza.objects[X+I,Y]:=TObject(TPodatkiCelice.Create(Naziv,6,6,
                                                              sqlBlokiraneBLOKIRANA_AI.AsInteger,
                                                              0,0,'','',
                                                              X, X+Dni-1, Y, Y))
        end
        else begin
          mreza.cells[X+I,Y] := 'NAPAKA';
        end;
      end;
    end;

    procedure PostaviPodatkeSobe_Lezi;
    var
      D_od,D_do : TDateTime;
      Dni,X,Y,I, Yy,Iy : Integer;
      Niz,Naziv : string;
      OK,PrviVpis : boolean;
    begin
      if Datum_Od > sqlBlokiraneDATUM_ZAC.AsDateTime then
        D_od := Datum_Od
      else
        D_od := sqlBlokiraneDATUM_ZAC.AsDateTime;

      if Datum_Do < sqlBlokiraneDATUM_KON.AsDateTime then
        D_do := Datum_Do+1
      else
        D_do := sqlBlokiraneDATUM_KON.AsDateTime;

      Dni := Trunc(D_do) - Trunc(D_od);

      PoisciKoordinate(D_od,sqlBlokiranePROSTOR_ID.AsInteger, X,Y);

      if Y=0 then begin
        if Pozor then
          MessageDlg(PrevedenTekst('Soba ')+IntToStr(sqlBlokiranePROSTOR_ID.AsInteger)+PrevedenTekst(' ne obstaja v seznamu!'),mtError,[mbOk],0);
        Exit;
      end;

      Naziv := sqlBlokiraneNAZIV_OSEBA.AsString;

      PrviVpis := true;
      OK := false;

      Yy := Y;  Iy := 0;
      while (Integer(mreza.Objects[0,Y+Iy+1]) = Integer(mreza.Objects[0,Y])) do
        Inc(Iy);

      repeat
        for I:=0 to Dni-1 do begin
          if TPodatkiCelice(mreza.Objects[X+I,Y]).status=0 then begin

            if PrviVpis then begin
              Niz := copy(Naziv,(I*6)+1,6);
              Niz := RPadS(Niz,6,'.');

              mreza.cells[X+I,Y] := {mreza.cells[X+I,Y] +} Niz{sqlPrijaveIMEGOSTA.AsString};
            end
            else
              mreza.cells[X+I,Y] := '';

            if assigned(mreza.objects[X+I,Y]) then begin
              mreza.objects[X+I,Y].free;
              mreza.objects[X+I,Y]:=NIL;
            end;
            mreza.objects[X+I,Y]:=TObject(TPodatkiCelice.Create(Naziv,6,6,
                                                                sqlBlokiraneBLOKIRANA_AI.AsInteger,
                                                                0,0,'','',
                                                                X, X+Dni-1, Yy, Yy+Iy));
          end
          else begin
            mreza.cells[X+I,Y] := 'NAPAKA';
          end;
        end;

        PrviVpis := false;
        Inc(Y);
        OK := Integer(mreza.Objects[0,Y]) mod 100000 <> sqlBlokiranePROSTOR_ID.AsInteger;
      until OK
    end;

  begin
    sqlBlokirane.Close;
    sqlBlokirane.paramByName('Obrat').AsInteger := TekociObrat;
    sqlBlokirane.ParamByName('Kat').asinteger:=IzbranaKat;
    sqlBlokirane.paramByName('Datum').AsDateTime := Date;
    sqlBlokirane.paramByName('DatumDo').AsDateTime := Datum_do;
    sqlBlokirane.Open;

    while not(sqlBlokirane.EOF) do begin

      if cbLezisca.Checked then
        PostaviPodatkeSobe_Lezi
      else
        PostaviPodatkeSobe;

      sqlBlokirane.next;
    end;

    sqlBlokirane.Close;
  end;

  procedure PostaviFizicRezerv;

    procedure PostaviPodatkeSobe;
    var
      D_od,D_do : TDateTime;
      Dni,X,Y,I : Integer;
      Niz,Naziv : string;
    begin
      if Datum_Od > sqlFizicRezervDATUM_ZAC.AsDateTime then
        D_od := Datum_Od
      else
        D_od := sqlFizicRezervDATUM_ZAC.AsDateTime;

      if Datum_Do < sqlFizicRezervDATUM_KON.AsDateTime then
        D_do := Datum_Do+1
      else
        D_do := sqlFizicRezervDATUM_KON.AsDateTime;

      Dni := Trunc(D_do) - Trunc(D_od);

      PoisciKoordinate(D_od,sqlFizicRezervPROSTOR_ID.AsInteger, X,Y);

      if Y=0 then begin
        if Pozor then
          MessageDlg(PrevedenTekst('Soba ')+IntToStr(sqlFizicRezervPROSTOR_ID.AsInteger)+PrevedenTekst(' ne obstaja v seznamu!'),mtError,[mbOk],0);
        Exit;
      end;

      if sqlFizicRezervNAZIV_OSEBA_1.AsString <> '' then
        Naziv := sqlFizicRezervNAZIV_OSEBA_1.AsString
      else
        Naziv := sqlFizicRezervNAZIV_OSEBA.AsString;

      for I:=0 to Dni-1 do begin
        if TPodatkiCelice(mreza.Objects[X+I,Y]).status=0 then begin
          Niz := copy(Naziv,(I*6)+1,6);
          Niz := RPadS(Niz,6,'.');

          mreza.cells[X+I,Y] := Niz;

          if (sqlFizicRezervFIKSIRANA.AsInteger = 1) then begin
            Stat := 20;
            Barva := 20;
          end
          else if (sqlFizicRezervSTATUS.AsString = 'N') then begin
            Stat := 2;
            Barva := 2;
          end
          else if (sqlFizicRezervSTATUS.AsString = 'U') then begin
            Stat := 12;
            Barva := 12;
          end
          else if (sqlFizicRezervSTATUS.AsString = 'I') then begin
            Stat := 13;
            Barva := 13;
          end
          else if (sqlFizicRezervSTATUS.AsString = 'A') then begin
            Stat := 16;
            Barva := 16;
          end
          else if (sqlFizicRezervSTATUS.AsString = 'O') then begin
            Stat := 18;
            Barva := 18;
          end
          else if (sqlFizicRezervSTATUS.AsString = 'V') then begin
            Stat := 22;
            Barva := 22;
          end
          else if (sqlFizicRezervSTATUS.AsString = 'T') then begin
            Stat := 24;
            Barva := 24;
          end
          else if (sqlFizicRezervSTATUS.AsString = 'Z') then begin
            Stat := 26;
            Barva := 26;
          end
          else begin
            Stat := 3;
            Barva := 3;
          end;

          if ShowBarve AND (sqlFizicRezervBARVA.AsInteger <> 0) then
            Barva := sqlFizicRezervBARVA.AsInteger;


          if assigned(mreza.objects[X+I,Y]) then begin
            mreza.objects[X+I,Y].free;
            mreza.objects[X+I,Y]:=NIL;
          end;
          mreza.objects[X+I,Y]:=TObject(TPodatkiCelice.Create(Naziv,Stat,Barva, sqlFizicRezervPOGODBA_ID.AsInteger,
                                                              sqlFizicRezervREZERVACIJA_ID.AsInteger,
                                                              sqlFizicRezervDOLOCILO_ID.AsInteger,
                                                              sqlFizicRezervSPOL.AsString,
                                                              sqlFizicRezervALI_ZASEDA_LEZ.AsString,
                                                              X, X+Dni-1, Y, Y));


        end
        else if TPodatkiCelice(mreza.Objects[X+I,Y]).status=1 then begin
          if ( ((TPodatkiCelice(mreza.Objects[X+I,Y]).Zaseda<>'D') OR
                (sqlFizicRezervALI_ZASEDA_LEZ.AsString<>'D')) AND
               ((TPodatkiCelice(mreza.Objects[X+I,Y]).Rezervacija<>sqlFizicRezervREZERVACIJA_ID.AsInteger) OR
                (TPodatkiCelice(mreza.Objects[X+I,Y]).Dolocilo<>sqlFizicRezervDOLOCILO_ID.AsInteger)) )
             {OR
             ((TPodatkiCelice(mreza.Objects[X+I,Y]).Zaseda<>'D') OR (sqlFizicRezervALI_ZASEDA_LEZ.AsString<>'D'))} then
            mreza.cells[X+I,Y] := 'NAPAKA';
        end
        else begin
          if (TPodatkiCelice(mreza.Objects[X+I,Y]).Zaseda<>'D') OR (sqlFizicRezervALI_ZASEDA_LEZ.AsString<>'D') then
            mreza.cells[X+I,Y] := 'NAPAKA';
        end;
      end;
    end;

    procedure PostaviPodatkeSobe_Lezi;
    var
      D_od,D_do : TDateTime;
      Dni,X,Y,I, Yy,Iy : Integer;
      Niz,Naziv : string;
      OK,PrviVpis,Vpis : boolean;

      function LizisceNiProsto : boolean;
      var
        I : Integer;
      begin
        Result := false;
        for I:=0 to Dni-1 do
          if (TPodatkiCelice(mreza.Objects[X+I,Y]).status<>0) then begin
            Result := true;
            Exit;
          end;
      end;

    begin
      if Datum_Od > sqlFizicRezervDATUM_ZAC.AsDateTime then
        D_od := Datum_Od
      else
        D_od := sqlFizicRezervDATUM_ZAC.AsDateTime;

      if Datum_Do < sqlFizicRezervDATUM_KON.AsDateTime then
        D_do := Datum_Do+1
      else
        D_do := sqlFizicRezervDATUM_KON.AsDateTime;

      Dni := Trunc(D_do) - Trunc(D_od);

      PoisciKoordinate(D_od,sqlFizicRezervPROSTOR_ID.AsInteger, X,Y);

      if Y=0 then begin
        if Pozor then
          MessageDlg(PrevedenTekst('Soba ')+IntToStr(sqlFizicRezervPROSTOR_ID.AsInteger)+PrevedenTekst(' ne obstaja v seznamu!'),mtError,[mbOk],0);
        Exit;
      end;

      if sqlFizicRezervNAZIV_OSEBA_1.AsString <> '' then
        Naziv := sqlFizicRezervNAZIV_OSEBA_1.AsString
      else
        Naziv := sqlFizicRezervNAZIV_OSEBA.AsString;


      if (sqlFizicRezervFIKSIRANA.AsInteger = 1) then begin
        Stat := 20;
        Barva := 20;
      end
      else if (sqlFizicRezervSTATUS.AsString = 'N') then begin
        Stat := 2;
        Barva := 2;
      end
      else if (sqlFizicRezervSTATUS.AsString = 'U') then begin
        Stat := 12;
        Barva := 12;
      end
      else if (sqlFizicRezervSTATUS.AsString = 'I') then begin
        Stat := 13;
        Barva := 13;
      end
      else if (sqlFizicRezervSTATUS.AsString = 'A') then begin
        Stat := 16;
        Barva := 16;
      end
      else if (sqlFizicRezervSTATUS.AsString = 'O') then begin
        Stat := 18;
        Barva := 18;
      end
      else if (sqlFizicRezervSTATUS.AsString = 'V') then begin
        Stat := 22;
        Barva := 22;
      end
      else if (sqlFizicRezervSTATUS.AsString = 'T') then begin
        Stat := 24;
        Barva := 24;
      end
      else if (sqlFizicRezervSTATUS.AsString = 'Z') then begin
        Stat := 26;
        Barva := 26;
      end
      else begin
        Stat := 3;
        Barva := 3;
      end;

      if ShowBarve AND (sqlFizicRezervBARVA.AsInteger <> 0) then
        Barva := sqlFizicRezervBARVA.AsInteger;

      OK := false;
      PrviVpis := true;
      Vpis := false;

      if sqlFizicRezervALI_ZASEDA_LEZ.AsString<>'D' then begin

        Yy := Y;  Iy := 0;
        while (Integer(mreza.Objects[0,Y+Iy+1]) = Integer(mreza.Objects[0,Y])) do
          Inc(Iy);

        repeat
          for I:=0 to Dni-1 do begin
            if TPodatkiCelice(mreza.Objects[X+I,Y]).status=0 then begin
              if PrviVpis then begin
                Niz := copy(Naziv,(I*6)+1,6);
                Niz := RPadS(Niz,6,'.');
                {if Niz='' then
                  Niz:='......';}

                mreza.cells[X+I,Y] := {mreza.cells[X+I,Y] +} Niz{sqlPrijaveIMEGOSTA.AsString};
              end
              else
                mreza.cells[X+I,Y] := '';

              if assigned(mreza.objects[X+I,Y]) then begin
                mreza.objects[X+I,Y].free;
                mreza.objects[X+I,Y]:=NIL;
              end;
              mreza.objects[X+I,Y]:=TObject(TPodatkiCelice.Create(Naziv,Stat,Barva, sqlFizicRezervPOGODBA_ID.AsInteger,
                                                                  sqlFizicRezervREZERVACIJA_ID.AsInteger,
                                                                  sqlFizicRezervDOLOCILO_ID.AsInteger,
                                                                  sqlFizicRezervSPOL.AsString,
                                                                  sqlFizicRezervALI_ZASEDA_LEZ.AsString,
                                                                  X, X+Dni-1, Yy, Yy+Iy));

              Vpis := true;
            end
            else begin
              if TPodatkiCelice(mreza.Objects[X+I,Y]).status=1 then begin
                if (TPodatkiCelice(mreza.Objects[X+I,Y]).Rezervacija<>sqlFizicRezervREZERVACIJA_ID.AsInteger) OR
                   (TPodatkiCelice(mreza.Objects[X+I,Y]).Dolocilo<>sqlFizicRezervDOLOCILO_ID.AsInteger) then
                  mreza.cells[X+I,Y] := 'NAPAKA';
              end
              else begin
                mreza.cells[X+I,Y] := 'NAPAKA';
              end;
            end;
          end;

          PrviVpis := not Vpis;

          Inc(Y);
          OK := Integer(mreza.Objects[0,Y]) mod 100000 <> sqlFizicRezervPROSTOR_ID.AsInteger;
        until OK
      end
      else begin
        while LizisceNiProsto AND
              (Integer(mreza.Objects[0,Y]) mod 100000 = sqlFizicRezervPROSTOR_ID.AsInteger) do
          Inc(Y);

        if (Integer(mreza.Objects[0,Y]) mod 100000 <> sqlFizicRezervPROSTOR_ID.AsInteger) then
          Dec(Y);


        for I:=0 to Dni-1 do begin
          if TPodatkiCelice(mreza.Objects[X+I,Y]).status=0 then begin
            Niz := copy(Naziv,(I*6)+1,6);
            Niz := RPadS(Niz,6,'.');
            {if Niz='' then
              Niz:='......';}

            mreza.cells[X+I,Y] := {mreza.cells[X+I,Y] +} Niz{sqlPrijaveIMEGOSTA.AsString};

            if assigned(mreza.objects[X+I,Y]) then begin
              mreza.objects[X+I,Y].free;
              mreza.objects[X+I,Y]:=NIL;
            end;
            mreza.objects[X+I,Y]:=TObject(TPodatkiCelice.Create(Naziv,Stat,Barva, sqlFizicRezervPOGODBA_ID.AsInteger,
                                                                sqlFizicRezervREZERVACIJA_ID.AsInteger,
                                                                sqlFizicRezervDOLOCILO_ID.AsInteger,
                                                                sqlFizicRezervSPOL.AsString,
                                                                sqlFizicRezervALI_ZASEDA_LEZ.AsString,
                                                                X, X+Dni-1, Y, Y));

          end
          else begin
            if TPodatkiCelice(mreza.Objects[X+I,Y]).status=1 then begin
              if (TPodatkiCelice(mreza.Objects[X+I,Y]).Rezervacija<>sqlFizicRezervREZERVACIJA_ID.AsInteger) OR
                 (TPodatkiCelice(mreza.Objects[X+I,Y]).Dolocilo<>sqlFizicRezervDOLOCILO_ID.AsInteger) then
                mreza.cells[X+I,Y] := 'NAPAKA';
            end
            else begin
              mreza.cells[X+I,Y] := 'NAPAKA';
            end;
          end;
        end;
      end;
    end;

  begin
{order by REZERV_DOLOCILA.TIP_PROSTORA,
         REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_ID,
         REZERV_PROSTORI.PROSTOR_ID
}
    sqlFizicRezerv.Close;
    sqlFizicRezerv.ParamByName('Obrat').asInteger:=TekociObrat;
    sqlFizicRezerv.ParamByName('Kat').asinteger:=IzbranaKat;
    sqlFizicRezerv.ParamByName('Datum').asDateTime:=Date;
    sqlFizicRezerv.ParamByName('DatumDo').asDateTime:=Datum_do;
    sqlFizicRezerv.Open;

    while not(sqlFizicRezerv.EOF) do begin

      if (Pos(sqlFizicRezervSTATUS.AsString,CrkeStatusa) = 0) OR
         dlgPlahta_DP.cbStatusiRez.Checked[Pos(sqlFizicRezervSTATUS.AsString,CrkeStatusa)-1] then begin
        if cbLezisca.Checked then
          PostaviPodatkeSobe_Lezi
        else
          PostaviPodatkeSobe;
      end;

      sqlFizicRezerv.next;
    end;

    sqlFizicRezerv.Close;
  end;

  procedure PostaviElementPrebukiran(Dan : TDateTime; Tip, K : Integer);
  var
    I : integer;
    Obstaja : boolean;
  begin
    if not CheckPrebukiran_prm then Exit;

    Obstaja := false;
    for I:=0 to SeznamPrebukiran.Count-1 do
      with TElPrebukiran(SeznamPrebukiran.Items[I]) do begin
        if (Datum = Dan) AND (TipSobe = Tip) then begin
          Kol := Kol + K;
          Obstaja := true;
          Break;
        end;
      end;

    if not Obstaja then
      SeznamPrebukiran.Add(Pointer(TElPrebukiran.Create(Dan,Tip,K)));
  end;


  procedure RaztegniPlahto(St,Tip : integer);
  var
    OK : boolean;
    X,Y, Y_tip : Integer;

    N_tmp : string[50];
    S_tmp : LongInt;
    B_tmp : LongInt;
    P_tmp : LongInt;
    R_tmp : LongInt;
    D_tmp : LongInt;
    Sp_tmp : string[1];
    Z_tpm  : string[1];
    x1_tmp, x2_tmp, y1_tmp, y2_tpm : LongInt;

  begin
    Y_tip := FixRow;
    for Y:=mreza.rowcount-1 downto FixRow do
      if JeUstrezniTip(Y, Tip) then begin
        Y_tip := Y;
        Break;
      end;

    mreza.rowcount:=mreza.rowcount+St;
    Y := mreza.rowcount-1;

    while Y-St > Y_tip do begin

      for X:=0 to mreza.colcount-1 do begin
        mreza.cells[X,Y] := mreza.cells[X,Y-St];

        if X=0 then begin
          if assigned(mreza.objects[0,Y-St]) then
            mreza.objects[0,Y]:= mreza.Objects[0,Y-St]
          else
            mreza.objects[0,Y]:=NIL;
        end
        else
          if assigned(mreza.objects[X,Y-St]) then begin
            with TPodatkiCelice(mreza.Objects[X,Y-St]) do begin
              N_tmp := Naziv;
              S_tmp := Status;
              B_tmp := Barva;
              P_tmp := Prijava;
              R_tmp := Rezervacija;
              D_tmp := Dolocilo;
              Sp_tmp := Spol;
              Z_tpm  := Zaseda;
              x1_tmp := xZac;
              x2_tmp := xKon;
              if yZac<>0 then
                y1_tmp := yZac+St
              else
                y1_tmp := yZac;

              if yKon<>0 then
                y2_tpm := yKon+St
              else
                y2_tpm := yKon;
            end;

            if assigned(mreza.objects[X,Y]) then begin
              TPodatkiCelice(mreza.objects[X,Y]).Free;
              mreza.objects[X,Y]:=NIL;
            end;
            mreza.objects[X,Y]:=TObject(TPodatkiCelice.Create(N_tmp,S_tmp,B_tmp, P_tmp, R_tmp, D_tmp,
                                                              Sp_tmp, Z_tpm, x1_tmp, x2_tmp, y1_tmp, y2_tpm));
          end;
      end;

  {    for X:=0 to mreza.colcount-1 do begin
        mreza.cells[X,Y-St]:='';
        if (x=0) then
          mreza.objects[X,Y-St]:=TObject(0)
        else begin
          if assigned(mreza.objects[X,Y-St]) then
            TPodatkiCelice(mreza.objects[X,Y-St]).Free;
          mreza.objects[X,Y-St]:=NIL;
          mreza.objects[X,Y-St]:=TObject(TPodatkiCelice.Create('',0,0,0,0,0,'','',0,0,0,0));
        end;
      end;  }

      Dec(Y);
    end;

    for Y:= Y_tip+1 to Y_tip+St do
      for X:=0 to mreza.colcount-1 do begin
        mreza.cells[X,Y]:='';
        if (x=0) then
          mreza.objects[X,Y]:=TObject(Integer(Tip * 100000 + 999))
        else begin
          if assigned(mreza.objects[X,Y]) then begin
            TPodatkiCelice(mreza.objects[X,Y]).Free;
            mreza.objects[X,Y]:=NIL;
          end;
          mreza.objects[x,y]:=TObject(TPodatkiCelice.Create('',0,0,0,0,0,'','',0,0,0,0));
        end;
      end;
  end;

  procedure PostaviRezervacije;

    procedure PostaviPodatkeSobe;
    var
      D_od,D_do : TDateTime;
      Tip_Kat_id,
      StSob,N,
      Dni,X,Y,I,J,K : Integer;
      Niz : string;
      OK : boolean;
    begin
      if Datum_Od > sqlRezervacijeDATUM_ZAC.AsDateTime then
        D_od := Datum_Od
      else
        D_od := sqlRezervacijeDATUM_ZAC.AsDateTime;

      if Datum_Do < sqlRezervacijeDATUM_KON.AsDateTime then
        D_do := Datum_Do+1
      else
        D_do := sqlRezervacijeDATUM_KON.AsDateTime;

      Dni := Trunc(D_do) - Trunc(D_od);

      if (sqlRezervacijeSTATUS.AsString = 'N') then begin
        Stat := 4;
        Barva := 4;
      end
      else if (sqlRezervacijeSTATUS.AsString = 'U') then begin
        Stat := 14;
        Barva := 14;
      end
      else if (sqlRezervacijeSTATUS.AsString = 'I') then begin
        Stat := 15;
        Barva := 15;
      end
      else if (sqlRezervacijeSTATUS.AsString = 'A') then begin
        Stat := 17;
        Barva := 17;
      end
      else if (sqlRezervacijeSTATUS.AsString = 'O') then begin
        Stat := 19;
        Barva := 19;
      end
      else if (sqlRezervacijeSTATUS.AsString = 'V') then begin
        Stat := 21;
        Barva := 21;
      end
      else if (sqlRezervacijeSTATUS.AsString = 'T') then begin
        Stat := 23;
        Barva := 23;
      end
      else if (sqlRezervacijeSTATUS.AsString = 'Z') then begin
        Stat := 25;
        Barva := 25;
      end
      else begin
        Stat := 5;
        Barva := 5;
      end;

      if ShowBarve AND (sqlRezervacijeBARVA.AsInteger <> 0) then
        Barva := sqlRezervacijeBARVA.AsInteger;


      StSob := sqlRezervacijeKOLIKO.AsInteger;

      if PoKategorijah>0 then
        Tip_Kat_id := sqlRezervacijeKATEGORIJA_ID.AsInteger
      else
        Tip_Kat_id := sqlRezervacijeTIP_PROSTORA.AsInteger;

      if (false {PlahtaMreza_prm}) then begin

        OK := false;
        repeat
          repeat
            if PoisciProstiBlok(D_od,Dni-1,StSob,Tip_Kat_id,'', X,Y, N) then begin
              for J:=0 to N-1 do begin
                for I:=0 to Dni-1 do begin
                  Niz := copy(sqlRezervacijeNAZIV_OSEBA.AsString,(I*6)+1,6);
                  Niz := RPadS(Niz,6,'.');

                  mreza.cells[X+I,Y+J] := Niz;

                  if assigned(mreza.objects[X+I,Y+J]) then begin
                    mreza.objects[X+I,Y+J].free;
                    mreza.objects[X+I,Y+J]:=NIL;
                  end;
                  mreza.objects[X+I,Y+J]:=TObject(TPodatkiCelice.Create(sqlRezervacijeNAZIV_OSEBA.AsString,Stat,Barva, 0,
                                                                      sqlRezervacijeREZERVACIJA_ID.AsInteger,
                                                                      sqlRezervacijeDOLOCILO_ID.AsInteger,
                                                                      sqlRezervacijeSPOL.AsString,
                                                                      sqlRezervacijeALI_ZASEDA_LEZ.AsString,
                                                                      X, X+Dni-1, Y, Y+N-1));
                end;
              end;

              StSob := StSob - N;
              OK := StSob <= 0;
            end
            else
              OK := true;

          until OK;

          if (StSob>0) AND (PoKategorijah>0) then begin
            OK := false;
{!ZIP!}
            RaztegniPlahto(StSob,Tip_Kat_id);
{!ZIP!}

          end;
        until OK;

      end;


      for K:=1 to StSob do begin
        if PoisciProstoVrsto(D_od,Dni-1,Tip_Kat_id,'', X,Y) then begin
          for I:=0 to Dni-1 do begin
            Niz := copy(sqlRezervacijeNAZIV_OSEBA.AsString,(I*6)+1,6);
            Niz := RPadS(Niz,6,'.');

            mreza.cells[X+I,Y] := Niz;

            if assigned(mreza.objects[X+I,Y]) then begin
              mreza.objects[X+I,Y].free;
              mreza.objects[X+I,Y]:=NIL;
            end;
            mreza.objects[X+I,Y]:=TObject(TPodatkiCelice.Create(sqlRezervacijeNAZIV_OSEBA.AsString,Stat,Barva, 0,
                                                                sqlRezervacijeREZERVACIJA_ID.AsInteger,
                                                                sqlRezervacijeDOLOCILO_ID.AsInteger,
                                                                sqlRezervacijeSPOL.AsString,
                                                                sqlRezervacijeALI_ZASEDA_LEZ.AsString,
                                                                X, X+Dni-1, Y, Y));
          end;
        end
        else begin
          for I:=0 to Dni-1 do begin
            {Niz := copy(sqlRezervacijeNAZIV_OSEBA.AsString,(I*6)+1,6);
            Niz := RPadS(Niz,6,'.');}
            Niz := AnsiLowerCase(copy(sqlRezervacijeNAZIV_OSEBA.AsString,1,5));

            PoisciProstoKoordinato(D_od+I,Tip_Kat_id,'', X,Y);

            if (X<>0) and (Y<>0) then begin
              mreza.cells[X,Y] := Niz;

              if assigned(mreza.objects[X,Y]) then begin
                mreza.objects[X,Y].free;
                mreza.objects[X,Y]:=NIL;
              end;
              mreza.objects[X,Y]:=TObject(TPodatkiCelice.Create(sqlRezervacijeNAZIV_OSEBA.AsString,Stat,Barva, 0,
                                                                sqlRezervacijeREZERVACIJA_ID.AsInteger,
                                                                sqlRezervacijeDOLOCILO_ID.AsInteger,
                                                                sqlRezervacijeSPOL.AsString,
                                                                sqlRezervacijeALI_ZASEDA_LEZ.AsString,
                                                                X,X, Y, Y));

            end;

            if (X<>0) and (NerazporejenoVseDni_prm or (Y=0)) then begin  { ni prostora }
//            if (X<>0) then begin  { ni prostora }
              mreza.objects[X,1]:=TObject(Integer(mreza.Objects[X,1]) + 1);
              PostaviElementPrebukiran(D_od+I,sqlRezervacijeTIP_PROSTORA.AsInteger,1);
            end;

          end;
        end;
      end;
    end;

    procedure PostaviPodatkeSobe_Lezi;
    var
      D_od,D_do : TDateTime;
      Dni,X,Y,I,K, Yy,Iy : Integer;
      Niz : string;
      Soba : Integer;
      OK,PrviVpis,Vpis : boolean;
    begin
      if Datum_Od > sqlRezervacijeDATUM_ZAC.AsDateTime then
        D_od := Datum_Od
      else
        D_od := sqlRezervacijeDATUM_ZAC.AsDateTime;

      if Datum_Do < sqlRezervacijeDATUM_KON.AsDateTime then
        D_do := Datum_Do+1
      else
        D_do := sqlRezervacijeDATUM_KON.AsDateTime;

      Dni := Trunc(D_do) - Trunc(D_od);

      if (sqlRezervacijeSTATUS.AsString = 'N') then begin
        Stat := 4;
        Barva := 4;
      end
      else if (sqlRezervacijeSTATUS.AsString = 'U') then begin
        Stat := 14;
        Barva := 14;
      end
      else if (sqlRezervacijeSTATUS.AsString = 'I') then begin
        Stat := 15;
        Barva := 15;
      end
      else if (sqlRezervacijeSTATUS.AsString = 'A') then begin
        Stat := 17;
        Barva := 17;
      end
      else if (sqlRezervacijeSTATUS.AsString = 'O') then begin
        Stat := 19;
        Barva := 19;
      end
      else if (sqlRezervacijeSTATUS.AsString = 'V') then begin
        Stat := 21;
        Barva := 21;
      end
      else if (sqlRezervacijeSTATUS.AsString = 'T') then begin
        Stat := 23;
        Barva := 23;
      end
      else if (sqlRezervacijeSTATUS.AsString = 'Z') then begin
        Stat := 25;
        Barva := 25;
      end
      else begin
        Stat := 5;
        Barva := 5;
      end;

      if ShowBarve AND (sqlRezervacijeBARVA.AsInteger <> 0) then
        Barva := sqlRezervacijeBARVA.AsInteger;


      OK := false;
      PrviVpis := true;
      Vpis := false;

      if sqlRezervacijeALI_ZASEDA_LEZ.AsString<>'D' then begin

        for K:=1 to sqlRezervacijeKOLIKO.AsInteger do begin
          if PoisciProstoVrsto(D_od,Dni-1,sqlRezervacijeTIP_PROSTORA.AsInteger,'', X,Y) then begin
            Soba := Integer(mreza.Objects[0,Y]) mod 100000;
            OK := false;
            PrviVpis := true;
            Vpis := false;

            Yy := Y;  Iy := 0;
            while (Integer(mreza.Objects[0,Y+Iy+1]) = Integer(mreza.Objects[0,Y])) do
              Inc(Iy);

            repeat
              for I:=0 to Dni-1 do begin
                if PrviVpis then begin
                  Niz := copy(sqlRezervacijeNAZIV_OSEBA.AsString,(I*6)+1,6);
                  Niz := RPadS(Niz,6,'.');
                end
                else
                  Niz := '';

                mreza.cells[X+I,Y] := Niz;


                if assigned(mreza.objects[X+I,Y]) then begin
                  mreza.objects[X+I,Y].free;
                  mreza.objects[X+I,Y]:=NIL;
                end;
                mreza.objects[X+I,Y]:=TObject(TPodatkiCelice.Create(sqlRezervacijeNAZIV_OSEBA.AsString,Stat,Barva, 0,
                                                                    sqlRezervacijeREZERVACIJA_ID.AsInteger,
                                                                    sqlRezervacijeDOLOCILO_ID.AsInteger,
                                                                    sqlRezervacijeSPOL.AsString,
                                                                    sqlRezervacijeALI_ZASEDA_LEZ.AsString,
                                                                    X, X+Dni-1, Yy, Yy+Iy));
                Vpis := true;
              end;

              PrviVpis := not Vpis;

              Inc(Y);
              OK := Integer(mreza.Objects[0,Y]) mod 100000 <> Soba;
            until OK

          end
          else begin
            for I:=0 to Dni-1 do begin
              {Niz := copy(sqlRezervacijeNAZIV_OSEBA.AsString,(I*6)+1,6);
              Niz := RPadS(Niz,6,'.');}
              Niz := AnsiLowerCase(copy(sqlRezervacijeNAZIV_OSEBA.AsString,1,5));

              PoisciProstoKoordinato(D_od+I,sqlRezervacijeTIP_PROSTORA.AsInteger,'', X,Y);

              if (X<>0) and (Y<>0) then begin

                OK := false;
                PrviVpis := true;
                Vpis := false;

                Yy := Y;  Iy := 0;
                while (Integer(mreza.Objects[0,Y+Iy+1]) = Integer(mreza.Objects[0,Y])) do
                  Inc(Iy);

                repeat
                  Soba := Integer(mreza.Objects[0,Y]) mod 100000;

                  if PrviVpis then
                    mreza.cells[X,Y] := Niz
                  else
                    mreza.cells[X+I,Y] := '';

                  if assigned(mreza.objects[X,Y]) then begin
                    mreza.objects[X,Y].free;
                    mreza.objects[X,Y]:=NIL;
                  end;
                  mreza.objects[X,Y]:=TObject(TPodatkiCelice.Create(sqlRezervacijeNAZIV_OSEBA.AsString,Stat,Barva, 0,
                                                                    sqlRezervacijeREZERVACIJA_ID.AsInteger,
                                                                    sqlRezervacijeDOLOCILO_ID.AsInteger,
                                                                    sqlRezervacijeSPOL.AsString,
                                                                    sqlRezervacijeALI_ZASEDA_LEZ.AsString,
                                                                    X,X, Yy, Yy+Iy));
                  Vpis := true;

                  PrviVpis := not Vpis;

                  Inc(Y);
                  OK := Integer(mreza.Objects[0,Y]) mod 100000 <> Soba;
                until OK

              end;

              if (X<>0) then begin  { ni prostora }
                mreza.objects[X,1]:=TObject(Integer(mreza.Objects[X,1]) + 1);  {!!!!! koliko ležišè }
                PostaviElementPrebukiran(D_od+I,sqlRezervacijeTIP_PROSTORA.AsInteger,1);
              end;

            end;
          end;
        end;

      end
      else begin

        for K:=1 to sqlRezervacijeKOLIKO.AsInteger do begin
          if PoisciProstoVrsto(D_od,Dni-1,sqlRezervacijeTIP_PROSTORA.AsInteger,sqlRezervacijeSPOL.AsString, X,Y) then begin
            for I:=0 to Dni-1 do begin
              Niz := copy(sqlRezervacijeNAZIV_OSEBA.AsString,(I*6)+1,6);
              Niz := RPadS(Niz,6,'.');

              mreza.cells[X+I,Y] := Niz;

              if assigned(mreza.objects[X+I,Y]) then begin
                mreza.objects[X+I,Y].free;
                mreza.objects[X+I,Y]:=NIL;
              end;
              mreza.objects[X+I,Y]:=TObject(TPodatkiCelice.Create(sqlRezervacijeNAZIV_OSEBA.AsString,Stat,Barva, 0,
                                                                  sqlRezervacijeREZERVACIJA_ID.AsInteger,
                                                                  sqlRezervacijeDOLOCILO_ID.AsInteger,
                                                                  sqlRezervacijeSPOL.AsString,
                                                                  sqlRezervacijeALI_ZASEDA_LEZ.AsString,
                                                                  X, X+Dni-1, Y, Y));

            end;
          end
          else begin
            for I:=0 to Dni-1 do begin
              {Niz := copy(sqlRezervacijeNAZIV_OSEBA.AsString,(I*6)+1,6);
              Niz := RPadS(Niz,6,'.');}
              Niz := AnsiLowerCase(copy(sqlRezervacijeNAZIV_OSEBA.AsString,1,5));

              PoisciProstoKoordinato(D_od+I,sqlRezervacijeTIP_PROSTORA.AsInteger,sqlRezervacijeSPOL.AsString, X,Y);

              if (X<>0) and (Y<>0) then begin
                mreza.cells[X,Y] := Niz;

                if assigned(mreza.objects[X,Y]) then begin
                  mreza.objects[X,Y].free;
                  mreza.objects[X,Y]:=NIL;
                end;
                mreza.objects[X,Y]:=TObject(TPodatkiCelice.Create(sqlRezervacijeNAZIV_OSEBA.AsString,Stat,Barva, 0,
                                                                  sqlRezervacijeREZERVACIJA_ID.AsInteger,
                                                                  sqlRezervacijeDOLOCILO_ID.AsInteger,
                                                                  sqlRezervacijeSPOL.AsString,
                                                                  sqlRezervacijeALI_ZASEDA_LEZ.AsString,
                                                                  X,X, Y, Y));
              end
              else if (X<>0) then begin  { ni prostora }
                mreza.objects[X,1]:=TObject(Integer(mreza.Objects[X,1]) + 1);
                PostaviElementPrebukiran(D_od+I,sqlRezervacijeTIP_PROSTORA.AsInteger,1);
              end;

            end;
          end;
        end;
      end;

    end;

  begin
{
select * from (
select REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_ID,
       REZERVACIJA.STATUS,REZERV_DOLOCILA.NAZIV_OSEBA,
       REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.DATUM_KON,
       REZERV_DOLOCILA.TIP_PROSTORA,
	   trunc((REZERV_DOLOCILA.KOLIKO_OSEB -
   	         (REZERV_DOLOCILA.KORISTI_OSEB+
	          nvl(sum(REZERV_PROSTORI.KOLIKO_OSEB-REZERV_PROSTORI.KORISTI_OSEB),0))) /
			 trunc(REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB)
	   	   ) as Koliko
from REZERV_DOLOCILA,REZERV_PROSTORI,REZERVACIJA
where REZERV_DOLOCILA.REZERVACIJA_ID=REZERV_PROSTORI.REZERVACIJA_ID(+) and
      REZERV_DOLOCILA.DOLOCILO_ID=REZERV_PROSTORI.DOLOCILO_ID(+) and
      REZERV_DOLOCILA.REZERVACIJA_ID=REZERVACIJA.REZERVACIJA_ID(+) and
      nvl(REZERV_DOLOCILA.STATUS,' ')<>'S' and
      REZERV_DOLOCILA.OBRAT_ID=:Obrat and
      REZERV_DOLOCILA.DATUM_ZAC>=:Datum
group by REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_ID,
         REZERVACIJA.STATUS,REZERV_DOLOCILA.NAZIV_OSEBA,
         REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.DATUM_KON,
         REZERV_DOLOCILA.TIP_PROSTORA, REZERV_DOLOCILA.KOLIKO_SOB,
		 REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB
		 ) Tabela
where KOLIKO > 0
order by TIP_PROSTORA,STATUS desc,DATUM_ZAC,REZERVACIJA_ID,DOLOCILO_ID

------
select * from (

select REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_ID,
       REZERVACIJA.STATUS,REZERV_DOLOCILA.NAZIV_OSEBA,
       REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.DATUM_KON,
       REZERV_DOLOCILA.TIP_PROSTORA,REZERV_DOLOCILA.KOLIKO_SOB,
	   trunc(REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB) as Kapaciteta,
	   REZERV_DOLOCILA.KOLIKO_OSEB,
	   (REZERV_DOLOCILA.KORISTI_OSEB+
	    nvl(sum(REZERV_PROSTORI.KOLIKO_OSEB-REZERV_PROSTORI.KORISTI_OSEB),0)) as KoristiOseb,
	   (REZERV_DOLOCILA.KOLIKO_OSEB -
   	    (REZERV_DOLOCILA.KORISTI_OSEB+
	     nvl(sum(REZERV_PROSTORI.KOLIKO_OSEB-REZERV_PROSTORI.KORISTI_OSEB),0))) as ZaOseb,
	   trunc((REZERV_DOLOCILA.KOLIKO_OSEB -
   	         (REZERV_DOLOCILA.KORISTI_OSEB+
	          nvl(sum(REZERV_PROSTORI.KOLIKO_OSEB-REZERV_PROSTORI.KORISTI_OSEB),0))) /
			 trunc(REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB)
	   	   ) as Koliko,
       count(REZERV_PROSTORI.PROSTOR_ID) as FIZ_SOB,
       (REZERV_DOLOCILA.KOLIKO_SOB-count(REZERV_PROSTORI.PROSTOR_ID)) as KKoliko
from REZERV_DOLOCILA,REZERV_PROSTORI,REZERVACIJA
where REZERV_DOLOCILA.REZERVACIJA_ID=REZERV_PROSTORI.REZERVACIJA_ID(+) and
      REZERV_DOLOCILA.DOLOCILO_ID=REZERV_PROSTORI.DOLOCILO_ID(+) and
      REZERV_DOLOCILA.REZERVACIJA_ID=REZERVACIJA.REZERVACIJA_ID(+) and
      nvl(REZERV_DOLOCILA.STATUS,' ')<>'S' and
      REZERV_DOLOCILA.OBRAT_ID=2101011 and
      REZERV_DOLOCILA.DATUM_ZAC>=Trunc(sysdate)
group by REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_ID,
         REZERVACIJA.STATUS,REZERV_DOLOCILA.NAZIV_OSEBA,
         REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.DATUM_KON,
         REZERV_DOLOCILA.TIP_PROSTORA, REZERV_DOLOCILA.KOLIKO_SOB,
		 REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB

		 )
where KOLIKO > 0
order by TIP_PROSTORA,STATUS desc,DATUM_ZAC,REZERVACIJA_ID,DOLOCILO_ID

}


    sqlRezervacije.Close;

    if not ShowRezervF then begin
      if ShowOnlySkup then
        sqlRezervacije.SQL.Text :=
          'select * from ( '+
          'select REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_ID, '+
                 'REZERVACIJA.STATUS,REZERV_DOLOCILA.NAZIV_OSEBA, '+
                 'REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.DATUM_KON,TIP_PROSTOR.KATEGORIJA_ID, '+
                 'REZERV_DOLOCILA.TIP_PROSTORA,REZERV_DOLOCILA.ALI_ZASEDA_LEZ,REZERV_DOLOCILA.SPOL, '+
                 'trunc( (REZERV_DOLOCILA.KOLIKO_OSEB - REZERV_DOLOCILA.KORISTI_OSEB '+
                 '        ) '+
                 '        * REZERV_DOLOCILA.KOLIKO_SOB '+
                 '        / REZERV_DOLOCILA.KOLIKO_OSEB '+
                 '      ) as Koliko, '+
                 'REZERVACIJA.BARVA '+
          'from REZERV_DOLOCILA,TIP_PROSTOR,REZERVACIJA '+
          'where REZERV_DOLOCILA.REZERVACIJA_ID=REZERVACIJA.REZERVACIJA_ID(+) and '+
                '(TIP_PROSTOR.KATEGORIJA_ID = :Kat OR 0 = :Kat) AND '+
                'TIP_PROSTOR.VRSTA_PROSTORA = 0 AND '+
                'REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID AND '+
                'nvl(REZERV_DOLOCILA.STATUS,'' '')<>''S'' and '+
                'REZERV_DOLOCILA.OBRAT_ID=:Obrat and '+
                'REZERV_DOLOCILA.DATUM_ZAC>=:Datum and '+
                'REZERV_DOLOCILA.DATUM_ZAC<=:DatumDo and '+
                'REZERV_DOLOCILA.TIP_GOST_ID in (' + TG_Skupina_prm + ') ' +
                {'nvl(REZERV_DOLOCILA.PARTNER_ID,0) <> 0 '+}
          'group by REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_ID, '+
                   'REZERVACIJA.STATUS,REZERV_DOLOCILA.NAZIV_OSEBA, '+
                   'REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.DATUM_KON,TIP_PROSTOR.KATEGORIJA_ID, '+
                   'REZERV_DOLOCILA.TIP_PROSTORA,REZERV_DOLOCILA.ALI_ZASEDA_LEZ,REZERV_DOLOCILA.SPOL, '+
                   'REZERV_DOLOCILA.KOLIKO_SOB,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB, '+
                   'REZERVACIJA.BARVA '+
          ') Tabela '+
          'where KOLIKO > 0 '
      else
        sqlRezervacije.SQL.Text :=
          'select * from ( '+
          'select REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_ID, '+
                 'REZERVACIJA.STATUS,REZERV_DOLOCILA.NAZIV_OSEBA, '+
                 'REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.DATUM_KON,TIP_PROSTOR.KATEGORIJA_ID, '+
                 'REZERV_DOLOCILA.TIP_PROSTORA,REZERV_DOLOCILA.ALI_ZASEDA_LEZ,REZERV_DOLOCILA.SPOL, '+
                 'trunc( (REZERV_DOLOCILA.KOLIKO_OSEB - REZERV_DOLOCILA.KORISTI_OSEB '+
                 '        ) '+
                 '        * REZERV_DOLOCILA.KOLIKO_SOB '+
                 '        / REZERV_DOLOCILA.KOLIKO_OSEB '+
                 '      ) as Koliko, '+
                 'REZERVACIJA.BARVA '+
          'from REZERV_DOLOCILA,TIP_PROSTOR,REZERVACIJA '+
          'where REZERV_DOLOCILA.REZERVACIJA_ID=REZERVACIJA.REZERVACIJA_ID(+) and '+
                '(TIP_PROSTOR.KATEGORIJA_ID = :Kat OR 0 = :Kat) AND '+
                'TIP_PROSTOR.VRSTA_PROSTORA = 0 AND '+
                'REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID AND '+
                'nvl(REZERV_DOLOCILA.STATUS,'' '')<>''S'' and '+
                'REZERV_DOLOCILA.OBRAT_ID=:Obrat and '+
                'REZERV_DOLOCILA.DATUM_ZAC>=:Datum and '+
                'REZERV_DOLOCILA.DATUM_ZAC<=:DatumDo '+
          'group by REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_ID, '+
                   'REZERVACIJA.STATUS,REZERV_DOLOCILA.NAZIV_OSEBA, '+
                   'REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.DATUM_KON,TIP_PROSTOR.KATEGORIJA_ID, '+
                   'REZERV_DOLOCILA.TIP_PROSTORA,REZERV_DOLOCILA.ALI_ZASEDA_LEZ,REZERV_DOLOCILA.SPOL, '+
                   'REZERV_DOLOCILA.KOLIKO_SOB,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB, '+
                   'REZERVACIJA.BARVA '+
          ') Tabela '+
          'where KOLIKO > 0 ';

      if PoKategorijah=1 then
        sqlRezervacije.SQL.Text := 'SELECT REZERVACIJA_ID, 0.0 as DOLOCILO_ID, '+
                                          'STATUS, NAZIV_OSEBA, DATUM_ZAC, DATUM_KON, '+
	                                  '1.0 as KATEGORIJA_ID, '+
	                                  '0.0 as TIP_PROSTORA, ''N'' as ALI_ZASEDA_LEZ, ''M'' as SPOL, '+
	                                  'sum(KOLIKO) as KOLIKO, '+
	                                  'BARVA '+
                                    ' FROM ( '+ sqlRezervacije.SQL.Text + ') '+
                                    ' group by REZERVACIJA_ID, STATUS, NAZIV_OSEBA, DATUM_ZAC, DATUM_KON, BARVA '
      else if PoKategorijah=2 then
        sqlRezervacije.SQL.Text := 'SELECT REZERVACIJA_ID, 0.0 as DOLOCILO_ID, '+
                                          'STATUS, NAZIV_OSEBA, DATUM_ZAC, DATUM_KON, '+
	                                  'KATEGORIJA_ID, '+
	                                  '0.0 as TIP_PROSTORA, ''N'' as ALI_ZASEDA_LEZ, ''M'' as SPOL, '+
	                                  'sum(KOLIKO) as KOLIKO, '+
	                                  'BARVA '+
                                    ' FROM ( '+ sqlRezervacije.SQL.Text + ') '+
                                    ' group by REZERVACIJA_ID, STATUS, NAZIV_OSEBA, DATUM_ZAC, DATUM_KON, KATEGORIJA_ID, BARVA ';

    end
    else
      sqlRezervacije.SQL.Text :=
        'select * from ( '+
        'select REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_ID, '+
               'REZERVACIJA.STATUS,REZERV_DOLOCILA.NAZIV_OSEBA, '+
               'REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.DATUM_KON,TIP_PROSTOR.KATEGORIJA_ID, '+
               'REZERV_DOLOCILA.TIP_PROSTORA,REZERV_DOLOCILA.ALI_ZASEDA_LEZ,REZERV_DOLOCILA.SPOL, '+
                 '( REZERV_DOLOCILA.KOLIKO_SOB - count(REZERV_PROSTORI.PROSTOR_ID) ) '+
//                 'round( (REZERV_DOLOCILA.KOLIKO_OSEB - sum(nvl(REZERV_PROSTORI.KOLIKO_OSEB,0)) ) '+
//                 '       * REZERV_DOLOCILA.KOLIKO_SOB '+
//                 '       / REZERV_DOLOCILA.KOLIKO_OSEB ) '+
                 ' - '+
	         'ceil( (REZERV_DOLOCILA.KORISTI_OSEB-sum(nvl(REZERV_PROSTORI.KORISTI_OSEB,0))) '+
                 '      / (REZERV_DOLOCILA.KOLIKO_OSEB / REZERV_DOLOCILA.KOLIKO_SOB) ) as Koliko, '+
               'REZERVACIJA.BARVA '+
        'from REZERV_DOLOCILA,TIP_PROSTOR,REZERV_PROSTORI,REZERVACIJA '+
        'where REZERV_DOLOCILA.REZERVACIJA_ID=REZERV_PROSTORI.REZERVACIJA_ID(+) and '+
              'REZERV_DOLOCILA.DOLOCILO_ID=REZERV_PROSTORI.DOLOCILO_ID(+) and '+
              'REZERV_DOLOCILA.REZERVACIJA_ID=REZERVACIJA.REZERVACIJA_ID(+) and '+
              '(TIP_PROSTOR.KATEGORIJA_ID = :Kat OR 0 = :Kat) AND '+
              'TIP_PROSTOR.VRSTA_PROSTORA = 0 AND '+
              'REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID AND '+
              'nvl(REZERV_DOLOCILA.STATUS,'' '')<>''S'' and '+
              'REZERV_DOLOCILA.OBRAT_ID=:Obrat and '+
              'REZERV_DOLOCILA.DATUM_ZAC>=:Datum and '+
              'REZERV_DOLOCILA.DATUM_ZAC<=:DatumDo '+
        'group by REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_ID, '+
                 'REZERVACIJA.STATUS,REZERV_DOLOCILA.NAZIV_OSEBA, '+
                 'REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.DATUM_KON,TIP_PROSTOR.KATEGORIJA_ID, '+
                 'REZERV_DOLOCILA.TIP_PROSTORA,REZERV_DOLOCILA.ALI_ZASEDA_LEZ,REZERV_DOLOCILA.SPOL, '+
                 'REZERV_DOLOCILA.KOLIKO_SOB,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB, '+
                 'REZERVACIJA.BARVA '+
        ') Tabela '+
        'where KOLIKO > 0 ';


    if MsSQL then begin
      if PoKategorijah>0 then
        sqlRezervacije.SQL.Text := sqlRez_MsSQL.SQL.Text +
          'order by C.ALI_ZASEDA_LEZ desc,C.KATEGORIJA_ID,C.STATUS desc,C.SPOL,C.DATUM_ZAC,C.REZERVACIJA_ID,C.DOLOCILO_ID'
      else
        sqlRezervacije.SQL.Text := sqlRez_MsSQL.SQL.Text +
          'order by C.ALI_ZASEDA_LEZ desc,C.TIP_PROSTORA,C.STATUS desc,C.SPOL,C.DATUM_ZAC,C.REZERVACIJA_ID,C.DOLOCILO_ID';
    end

    else if Recepcija_prm='BLED_GHT' then begin
      if cbLezisca.Checked then begin
        if PoKategorijah>0 then
          sqlRezervacije.SQL.Text := KonvertSQL.Prevedi_SQL(sqlRezervacije.SQL.Text +
            'order by ALI_ZASEDA_LEZ desc,KATEGORIJA_ID,decode(STATUS,''P'',1,''N'',2,''T'',3,''I'',4,''U'',5,6), SPOL,DATUM_ZAC,REZERVACIJA_ID,DOLOCILO_ID')
        else
          sqlRezervacije.SQL.Text := KonvertSQL.Prevedi_SQL(sqlRezervacije.SQL.Text +
            'order by ALI_ZASEDA_LEZ desc,TIP_PROSTORA,decode(STATUS,''P'',1,''N'',2,''T'',3,''I'',4,''U'',5,6), SPOL,DATUM_ZAC,REZERVACIJA_ID,DOLOCILO_ID');
      end
      else begin
        if PoKategorijah>0 then
          sqlRezervacije.SQL.Text := KonvertSQL.Prevedi_SQL(sqlRezervacije.SQL.Text +
            'order by ALI_ZASEDA_LEZ desc,KATEGORIJA_ID,decode(STATUS,''P'',1,''N'',2,''T'',3,''I'',4,''U'',5,6), DATUM_ZAC,DATUM_KON,REZERVACIJA_ID,DOLOCILO_ID')
        else
          sqlRezervacije.SQL.Text := KonvertSQL.Prevedi_SQL(sqlRezervacije.SQL.Text +
            'order by ALI_ZASEDA_LEZ desc,TIP_PROSTORA,decode(STATUS,''P'',1,''N'',2,''T'',3,''I'',4,''U'',5,6), DATUM_ZAC,DATUM_KON,REZERVACIJA_ID,DOLOCILO_ID');
      end;
    end

    else begin
      if cbLezisca.Checked then begin
        if PoKategorijah>0 then
          sqlRezervacije.SQL.Text := KonvertSQL.Prevedi_SQL(sqlRezervacije.SQL.Text +
            'order by ALI_ZASEDA_LEZ desc,KATEGORIJA_ID,STATUS desc,SPOL,DATUM_ZAC,REZERVACIJA_ID,DOLOCILO_ID')
        else
          sqlRezervacije.SQL.Text := KonvertSQL.Prevedi_SQL(sqlRezervacije.SQL.Text +
            'order by ALI_ZASEDA_LEZ desc,TIP_PROSTORA,STATUS desc,SPOL,DATUM_ZAC,REZERVACIJA_ID,DOLOCILO_ID');
      end
      else begin
        if PoKategorijah>0 then
          sqlRezervacije.SQL.Text := KonvertSQL.Prevedi_SQL(sqlRezervacije.SQL.Text +
            'order by ALI_ZASEDA_LEZ desc,KATEGORIJA_ID,STATUS desc,DATUM_ZAC,DATUM_KON,REZERVACIJA_ID,DOLOCILO_ID')
        else
          sqlRezervacije.SQL.Text := KonvertSQL.Prevedi_SQL(sqlRezervacije.SQL.Text +
            'order by ALI_ZASEDA_LEZ desc,TIP_PROSTORA,STATUS desc,DATUM_ZAC,DATUM_KON,REZERVACIJA_ID,DOLOCILO_ID');
      end;
    end;




//    sqlRezervacije.Close;
    sqlRezervacije.ParamByName('Obrat').asInteger:=TekociObrat;
    sqlRezervacije.ParamByName('Kat').asinteger:=IzbranaKat;
    sqlRezervacije.ParamByName('Datum').asDateTime:=Date;
    sqlRezervacije.ParamByName('DatumDo').asDateTime:=Datum_do;
    sqlRezervacije.Open;

    while not(sqlRezervacije.EOF) do begin

      if (Pos(sqlRezervacijeSTATUS.AsString,CrkeStatusa) = 0) OR 
         dlgPlahta_DP.cbStatusiRez.Checked[Pos(sqlRezervacijeSTATUS.AsString,CrkeStatusa)-1] then begin
        if cbLezisca.Checked then
          PostaviPodatkeSobe_Lezi
        else
          PostaviPodatkeSobe;
      end;

      sqlRezervacije.next;
    end;

    sqlRezervacije.Close;
  end;

  procedure PostaviZakupe;

    procedure PostaviPodatkeV_VrstiSobe;
    var
      Cur_Tip,Cur_Part,Cur_Kol : integer;
      D_od,D_do : TDateTime;
      Dni,X,Y,I,K : Integer;
      Niz,Naziv : string;
    begin
      D_od := sqlZakupDATUM.AsDateTime;
      D_do := sqlZakupDATUM.AsDateTime-1;

      Cur_Tip := sqlZakupTIP_PROSTOR_ID.AsInteger;
      Cur_Part:= sqlZakupPARTNER_ID.AsInteger;
      Cur_Kol := sqlZakupKOLIKO_S.AsInteger;
      Naziv := sqlZakupNAZIV.AsString;

      while (not sqlZakup.EOF) AND
            (Cur_Tip = sqlZakupTIP_PROSTOR_ID.AsInteger) AND
            (Cur_Part= sqlZakupPARTNER_ID.AsInteger) AND
            (Cur_Kol = sqlZakupKOLIKO_S.AsInteger) AND
            (D_do = sqlZakupDATUM.AsDateTime-1) do begin

        D_do := sqlZakupDATUM.AsDateTime;
        sqlZakup.next;
      end;

      if not sqlZakup.EOF then
        sqlZakup.Prior;

      if Datum_Od > D_od then
        D_od := Datum_Od;

      if Datum_Do < D_do then
        D_do := Datum_Do;

      Dni := Trunc(D_do) - Trunc(D_od) + 1;

      for K:=1 to Cur_Kol do begin
        if PoisciProstoVrsto(D_od,Dni-1,Cur_Tip,'', X,Y) then begin
          for I:=0 to Dni-1 do begin
            Niz := copy(Naziv,(I*6)+1,6);
            Niz := RPadS(Niz,6,'.');

            mreza.cells[X+I,Y] := Niz;
            if assigned(mreza.objects[X+I,Y]) then begin
              mreza.objects[X+I,Y].free;
              mreza.objects[X+I,Y]:=NIL;
            end;
            mreza.objects[X+I,Y]:=TObject(TPodatkiCelice.Create(Naziv,8,8,
                                                                Cur_Part, {sqlZakupPOGODBA_ID.AsInteger}
                                                                0,0,'','',
                                                                X, X+Dni-1, Y, Y));
          end;
        end
        else begin
          for I:=0 to Dni-1 do begin
            {Niz := copy(sqlRezervacijeNAZIV_OSEBA.AsString,(I*6)+1,6);
            Niz := RPadS(Niz,6,'.');}
            Niz := AnsiLowerCase(copy(Naziv,1,5));

            PoisciProstoKoordinato(D_od+I,Cur_Tip,'', X,Y);

            if (X<>0) and (Y<>0) then begin
              mreza.cells[X,Y] := Niz;
              if assigned(mreza.objects[X,Y]) then begin
                mreza.objects[X,Y].free;
                mreza.objects[X,Y]:=NIL;
              end;
              mreza.objects[X,Y]:=TObject(TPodatkiCelice.Create(Naziv,8,8,
                                                                Cur_Part, {sqlZakupPOGODBA_ID.AsInteger}
                                                                0,0,'','',
                                                                X,X, Y, Y));
            end;

            if (X<>0) and (NerazporejenoVseDni_prm or (Y=0)) then begin  { ni prostora }
//            if (X<>0) then begin  { ni prostora }
              mreza.objects[X,1]:=TObject(Integer(mreza.Objects[X,1]) + 1);
              PostaviElementPrebukiran(D_od+I,sqlZakupTIP_PROSTOR_ID.AsInteger,1);
            end;

          end;
        end;

      end;
    end;

    procedure PostaviPodatkeSobe;
    var
      D_od,D_do : TDateTime;
      Dni,X,Y,I,K : Integer;
      Niz : string;
    begin
      if (sqlZakupDATUM.AsDateTime < Datum_Od) OR
         (sqlZakupDATUM.AsDateTime > Datum_Do) then
        Exit;

      D_od := sqlZakupDATUM.AsDateTime;
      D_do := sqlZakupDATUM.AsDateTime;

      Dni := 1;

      for K:=1 to sqlZakupKOLIKO_S.AsInteger do begin
        for I:=0 to Dni-1 do begin
          {Niz := copy(sqlRezervacijeNAZIV_OSEBA.AsString,(I*6)+1,6);
          Niz := RPadS(Niz,6,'.');}
          Niz := AnsiLowerCase(copy(sqlZakupNAZIV.AsString,1,5));

          PoisciProstoKoordinato(D_od+I,sqlZakupTIP_PROSTOR_ID.AsInteger,'', X,Y);

          if (X<>0) and (Y<>0) then begin
            mreza.cells[X,Y] := Niz;
            if assigned(mreza.objects[X+I,Y]) then begin
              mreza.objects[X,Y].free;
              mreza.objects[X,Y]:=NIL;
            end;
            mreza.objects[X,Y]:=TObject(TPodatkiCelice.Create(sqlZakupNAZIV.AsString,8,8,
                                                              sqlZakupPARTNER_ID.AsInteger, {sqlZakupPOGODBA_ID.AsInteger}
                                                              0,0,'','',
                                                              X,X, Y, Y));
          end;
        end;
      end;
    end;

    procedure PostaviPodatkeSobe_Lezi;
    var
      D_od,D_do : TDateTime;
      Dni,X,Y,I,K, Yy,Iy : Integer;
      Niz : string;
      Soba : Integer;
      OK,PrviVpis,Vpis : boolean;
    begin
      if (sqlZakupDATUM.AsDateTime < Datum_Od) OR
         (sqlZakupDATUM.AsDateTime > Datum_Do) then
        Exit;

      D_od := sqlZakupDATUM.AsDateTime;
      D_do := sqlZakupDATUM.AsDateTime;

      Dni := 1;

      OK := false;
      PrviVpis := true;
      Vpis := false;

      for K:=1 to sqlZakupKOLIKO_S.AsInteger do begin
        for I:=0 to Dni-1 do begin
          {Niz := copy(sqlRezervacijeNAZIV_OSEBA.AsString,(I*6)+1,6);
          Niz := RPadS(Niz,6,'.');}
          Niz := AnsiLowerCase(copy(sqlZakupNAZIV.AsString,1,5));

          PoisciProstoKoordinato(D_od+I,sqlZakupTIP_PROSTOR_ID.AsInteger,'', X,Y);

          if (X<>0) and (Y<>0) then begin
            mreza.cells[X,Y] := Niz;
            if assigned(mreza.objects[X,Y]) then begin
              mreza.objects[X,Y].free;
              mreza.objects[X,Y]:=NIL;
            end;
            mreza.objects[X,Y]:=TObject(TPodatkiCelice.Create(sqlZakupNAZIV.AsString,8,8,
                                                              sqlZakupPARTNER_ID.AsInteger, {sqlZakupPOGODBA_ID.AsInteger}
                                                              0,0,'','', X,X, Y, Y));
            OK := false;
            PrviVpis := true;
            Vpis := false;

            Yy := Y;  Iy := 0;
            while (Integer(mreza.Objects[0,Y+Iy+1]) = Integer(mreza.Objects[0,Y])) do
              Inc(Iy);

            repeat
              Soba := Integer(mreza.Objects[0,Y]) mod 100000;

              if PrviVpis then
                mreza.cells[X,Y] := Niz
              else
                mreza.cells[X+I,Y] := '';

              if assigned(mreza.objects[X+I,Y]) then begin
                mreza.objects[X+I,Y].free;
                mreza.objects[X+I,Y]:=NIL;
              end;
              mreza.objects[X+I,Y]:=TObject(TPodatkiCelice.Create(sqlZakupNAZIV.AsString,8,8,
                                                                  sqlZakupPARTNER_ID.AsInteger, {sqlZakupPOGODBA_ID.AsInteger}
                                                                  0,0,'','',
                                                                  X,X, Yy, Yy+Iy));
              Vpis := true;

              PrviVpis := not Vpis;

              Inc(Y);
              OK := Integer(mreza.Objects[0,Y]) mod 100000 <> Soba;
            until OK
          end;
        end;
      end;
    end;

  begin
{  zakup OLD
---------------
select ZAK.*,PARTNER.NAZIV from (
select DATUM, PARTNER_ID, TIP_PROSTOR_ID, KATEGORIJA_ID, sum(KOLIKO_S) KOLIKO_S from (
select * from (
select INVERTI.DATUM, ZAKUP.PARTNER_ID, ZAKUP.TIP_PROSTOR_ID, TIP_PROSTOR.KATEGORIJA_ID,
       sum(Decode(Sign(INVERTI.DATUM - Trunc(SysDate) - ZAKUP.OPCIJA + 1),1,ZAKUP.STEVILO,0)) AS KOLIKO_S
from ZAKUP,TIP_PROSTOR,INVERTI
where inverti.prostor_id=0 and inverti.TIP_PROSTOR_ID=:TipP and inverti.OBRAT_ID = ZAKUP.OBRAT_ID AND
      inverti.datum >= :Datum AND
      inverti.datum <= :DatumDo AND
      INVERTI.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO-1 AND
      (TIP_PROSTOR.KATEGORIJA_ID = :Kat OR 0 = :Kat) AND
      TIP_PROSTOR.VRSTA_PROSTORA = 0 AND
      ZAKUP.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND
      nvl(ZAKUP.PROSTOR_ID,0) = 0 and
      ZAKUP.DATUM_DO >= :Datum AND
      ZAKUP.DATUM_OD <= :DatumDo AND
      ZAKUP.OBRAT_ID = :Obrat
group by ZAKUP.PARTNER_ID,ZAKUP.TIP_PROSTOR_ID,TIP_PROSTOR.KATEGORIJA_ID,INVERTI.DATUM
) where KOLIKO_S>0
union all
select INVERTI.DATUM, REZERV_DOLOCILA.PARTNER_ID, REZERV_DOLOCILA.TIP_PROSTORA, TIP_PROSTOR.KATEGORIJA_ID,
       -sum(REZERV_DOLOCILA.KOLIKO_SOB) as KOLIKO_S
from REZERV_DOLOCILA,TIP_PROSTOR,REZERVACIJA,INVERTI
where inverti.prostor_id=0 and inverti.TIP_PROSTOR_ID=:TipP and inverti.OBRAT_ID = REZERV_DOLOCILA.OBRAT_ID AND
      inverti.datum >= :Datum AND
      inverti.datum <= :DatumDo AND
      INVERTI.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV_DOLOCILA.DATUM_KON-1 AND
      REZERVACIJA.POGODBA_ID = (select distinct ZAKUP.POGODBA_ID from zakup where ZAKUP.POGODBA_ID=REZERVACIJA.POGODBA_ID AND inverti.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO) and
      REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID and
      (TIP_PROSTOR.KATEGORIJA_ID = :Kat OR 0 = :Kat) AND
      nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = TIP_PROSTOR.VRSTA_PROSTORA AND
      REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID AND
      REZERV_DOLOCILA.DATUM_KON >= :Datum AND
      REZERV_DOLOCILA.DATUM_ZAC <= :DatumDo AND
      REZERV_DOLOCILA.OBRAT_ID = :Obrat AND
      nvl(REZERV_DOLOCILA.STATUS,' ') <> 'S'
group by REZERV_DOLOCILA.PARTNER_ID,REZERV_DOLOCILA.TIP_PROSTORA,TIP_PROSTOR.KATEGORIJA_ID,INVERTI.DATUM
)
group by DATUM, PARTNER_ID, TIP_PROSTOR_ID, KATEGORIJA_ID) ZAK,PARTNER
where ZAK.KOLIKO_S>0
  and ZAK.PARTNER_ID = PARTNER.PARTNER_ID
order by ZAK.TIP_PROSTOR_ID,ZAK.PARTNER_ID,ZAK.DATUM
---------------
}


{  ZAMENJAJ
       -sum(REZERV_DOLOCILA.KOLIKO_SOB) as KOLIKO_S

   Z

       -sum(trunc( (REZERV_DOLOCILA.KOLIKO_OSEB - REZERV_DOLOCILA.KORISTI_OSEB) *
                   REZERV_DOLOCILA.KOLIKO_SOB / REZERV_DOLOCILA.KOLIKO_OSEB
                  )
            ) as KOLIKO_S
}

    sqlZakup.Close;
    sqlZakup.paramByName('Obrat').AsInteger := TekociObrat;
    sqlZakup.ParamByName('Kat').asinteger:=IzbranaKat;
//    sqlZakup.ParamByName('TipP').AsInteger := TipProstora;
    sqlZakup.paramByName('Datum').AsDateTime := Datum_Od;
    sqlZakup.paramByName('DatumDo').AsDateTime := Datum_Do;
    sqlZakup.paramByName('Danes').AsDateTime := Date;
    sqlZakup.Open;

    while not(sqlZakup.EOF) do begin

      if cbLezisca.Checked then
        PostaviPodatkeSobe_Lezi
      else
        PostaviPodatkeV_VrstiSobe;
        {PostaviPodatkeSobe;}

      sqlZakup.next;
    end;

    sqlZakup.Close;
  end;

  procedure PostaviRezervacije_kred;

    procedure PostaviPodatkeSobe;
    var
      D_od,D_do : TDateTime;
      Tip_Kat_id,
      StSob,N,
      Dni,X,Y,I,J,K : Integer;
      Niz : string;
      OK : boolean;
      CurrTip, CurrPart : LongInt;
      Bookmark_1 : TBookmarkStr;
    begin
      repeat
        CurrTip := sqlRezervacije_kredTIP_GOST_ID.AsInteger;
        CurrPart := sqlRezervacije_kredPARTNER_ID.AsInteger;
        Bookmark_1 := sqlRezervacije_kred.Bookmark;

        D_od := sqlRezervacije_kredDATUM.AsDateTime;

        repeat
          D_do := sqlRezervacije_kredDATUM.AsDateTime;
          sqlRezervacije_kred.next;
        until sqlRezervacije_kred.EOF or (CurrTip <> sqlRezervacije_kredTIP_GOST_ID.AsInteger) OR
                                         (CurrPart <> sqlRezervacije_kredPARTNER_ID.AsInteger) OR
                                         (D_do+1 <> sqlRezervacije_kredDATUM.AsDateTime);

        Dni := Trunc(D_do) - Trunc(D_od);

        sqlRezervacije_kred.Bookmark := Bookmark_1;
   {     sqlRezervacije_kred.Locate('PARTNER_ID;TIP_GOST_ID;DATUM',
                              VarArrayOf([CurrPart,CurrTip,D_od]),[]); }


        PoisciVstaviProstoVrsto(D_od,Dni-1,CurrTip, X,Y);

        I := 0;
        repeat

          mreza.cells[X+I,Y] := IntToStr(sqlRezervacije_kredKOLIKO_S.AsInteger);

          if assigned(mreza.objects[X+I,Y]) then begin
            mreza.objects[X+I,Y].free;
            mreza.objects[X+I,Y]:=NIL;
          end;
          mreza.objects[X+I,Y]:=TObject(TPodatkiCelice.Create(sqlRezervacije_kredNazivPartner.AsString,
                                                              sqlRezervacije_kredTIP_GOST_ID.AsInteger,0,
                                                              sqlRezervacije_kredTIP_GOST_ID.AsInteger,
                                                              0, 0,
                                                              '',
                                                              '',
                                                              X, X+Dni-1, Y, Y));


          sqlRezervacije_kred.next;
          Inc(I);

        until sqlRezervacije_kred.EOF or (CurrTip <> sqlRezervacije_kredTIP_GOST_ID.AsInteger) OR
                                         (CurrPart <> sqlRezervacije_kredPARTNER_ID.AsInteger) OR
                                         (D_do < sqlRezervacije_kredDATUM.AsDateTime);

      until sqlRezervacije_kred.EOF;
    end;

  begin

    sqlRezervacije_kred.Close;
    sqlRezervacije_kred.ParamByName('OdObr').asInteger:=TekociObrat;
    sqlRezervacije_kred.ParamByName('DoObr').asInteger:=TekociObrat;
    sqlRezervacije_kred.ParamByName('DOd').asDateTime:=Date;
    sqlRezervacije_kred.ParamByName('DDo').asDateTime:=Datum_do;
    sqlRezervacije_kred.Open;

    if not(sqlRezervacije_kred.EOF) then begin

      PostaviPodatkeSobe;

    end;

    sqlRezervacije_kred.Close;
  end;

var
  x,y : integer;

begin  { OsveziPlahto }

  PobrisiPodatke;

  if Oblika_kred <> 2 then begin
    if ShowPrijave then
      PostaviPrijave;
    if ShowRezervF then
      PostaviFizicRezerv;
    if ShowBlok then
      PostaviBlokirane;
    if ShowNeupor then
      PostaviNeuporabne;
    if ShowZakup then
      PostaviZakupeSob;
    if ShowRezerv then
      PostaviRezervacije;
    if ShowZakup then
      PostaviZakupe;

    if PlahtaShowNeociscena_prm then
      PostaviNeociscene;
  end
  else begin
    PostaviRezervacije_kred;
  end;

  edSearch.Text := '';
  ActiveControl := Mreza;
  PovdariOznaceneKoordinate(mreza.Col, mreza.Row);

  try
    if frmZasedenostSobe.Visible then begin
      frmZasedenostSobe.PostaviPregled;
      frmZasedenostSobe.Refresh;
    end;
  except
  end;

  PostaviStProsto;

  if (false {PlahtaMreza_prm}) then begin
    for x:=mreza.FixedCols to mreza.colcount-1 do
      for y:=mreza.FixedRows to mreza.rowcount-1 do begin
        if mreza.cells[x,y] <> 'NAPAKA' then
          mreza.cells[x,y]:='';
      end;
  end;

  Timer1.Enabled := true;
end;

procedure TdlgPlahta_kred.MrezaDrawCell(Sender: TObject; Col, Row: Integer;
  RectT: TRect; State: TGridDrawState);
const penwidth=1;
var
  Barva : TColor;
  statussobe:integer;
  S,Niz : string;
  L_rob,D_rob : boolean;
  lixZac, liXKon,
  liYZac,liYKon : integer;
//  lObjekt:Tobject;
  lPodatki:TPodatkiCelice;
  liGridXKon,liGridXZac,
  liGridYZac,liGridYKon:Integer;



  procedure PovdariNedelje;
  begin
    S := (Sender as TStringGrid).Cells[Col, Row];

    with Sender as TStringGrid do
      with Canvas do begin
        Brush.Color := clWhite;
        FillRect(RectT);
        ExtTextOut(Canvas.Handle, RectT.Left + 1, RectT.Top + 1, ETO_CLIPPED or
          ETO_OPAQUE, @RectT, PChar(S), Length(S), nil);
      end;
  end;

  procedure ObarvajNerazporejeno;
  begin
    S := (Sender as TStringGrid).Cells[Col, Row];

    with Sender as TStringGrid do
      with Canvas do begin
        Canvas.Font.Color := clRed;
        Canvas.Font.Style := [fsBold];

        FillRect(RectT);
        ExtTextOut(Canvas.Handle, RectT.Left + 1, RectT.Top + 1, ETO_CLIPPED or
          ETO_OPAQUE, @RectT, PChar(S), Length(S), nil);
      end;
  end;

(*procedure ObdelajOkvir;
  var
    N : string[50];
    St,P,R,D : LongInt;
    L_rob,D_rob : boolean;
  begin
    with TPodatkiCelice((Sender as TStringGrid).Objects[Col,Row]) do begin
      N := Naziv;
      St := Status;
      P := Prijava;
      R := Rezervacija;
      D := Dolocilo;
    end;

    if (S = AnsiLowerCase(copy(N,1,5))) OR
       (S = 'NAPAKA') then
      Exit;


    L_rob := false;
    D_rob := false;
    if Col=1 then
      L_rob := true
    else
      with TPodatkiCelice((Sender as TStringGrid).Objects[Col-1,Row]) do begin
        L_rob := not ((N = Naziv) AND (St = Status) AND (P = Prijava) AND (R = Rezervacija) AND (D = Dolocilo));
      end;

    if Col=mreza.colcount-1 then
      D_rob := true
    else
      with TPodatkiCelice((Sender as TStringGrid).Objects[Col+1,Row]) do begin
        D_rob := not ((N = Naziv) AND (St = Status) AND (P = Prijava) AND (R = Rezervacija) AND (D = Dolocilo));
      end;

    with Sender as TStringGrid do
      with Canvas do begin
        Brush.Style := bsClear;
        canvas.Pen.Color := clBlack;
        canvas.Pen.Width := 1;
        with RectT do
          if L_rob and D_rob then
            canvas.RoundRect(Left,Top,Right,Bottom,5,5)
          else if L_rob then
            canvas.RoundRect(Left,Top,Right+5,Bottom,5,5)
          else if D_rob then
            canvas.RoundRect(Left-5,Top,Right,Bottom,5,5)
          else begin
            canvas.Polygon([Point(Left,Top), Point(Right, Top)]);
            canvas.Polygon([Point(Left,Bottom-1), Point(Right, Bottom-1)]);
          end;
      end;
  end; *)

  procedure PrikaziNapako;
  begin
    with Sender as TStringGrid do
      with Canvas do begin
        FillRect(RectT);
        TextRect(RectT,RectT.Left+1 ,RectT.Top+1, S);

        Brush.Style := bsClear;
        canvas.Pen.Color := clBlack;
        canvas.Pen.Width := 1;
        with RectT do
          canvas.RoundRect(Left,Top,Right,Bottom,15,15);
      end;
  end;

  procedure PreveriRobove;
  var
    N : string[50];
    i:integer;
    St,P,R,D : LongInt;
  begin
    if not (false {PlahtaMreza_prm}) then begin
      with TPodatkiCelice((Sender as TStringGrid).Objects[Col,Row]) do begin
        N := Naziv;
        St := Status;
        P := Prijava;
        R := Rezervacija;
        D := Dolocilo;
      end;

      if S = 'NAPAKA' then begin
        L_rob := false;
        D_rob := false;
        if not (false {PlahtaMreza_prm}) then
          Exit;
      end;

      {if ((S = AnsiLowerCase(copy(N,1,5))) AND (statussobe<>8)) OR
         (S = 'NAPAKA') then begin
        L_rob := true;
        D_rob := true;
        Exit;
      end;}

      L_rob := false;
      D_rob := false;

      if (Col=1) OR (statussobe=8) then
        L_rob := false
      else
        with TPodatkiCelice((Sender as TStringGrid).Objects[Col-1,Row]) do begin
          L_rob := not ((N = Naziv) AND (St = Status) AND (P = Prijava) AND (R = Rezervacija) AND (D = Dolocilo));
        end;

      if (Col=mreza.colcount-1) OR (statussobe=8) then
        D_rob := true
      else
        with TPodatkiCelice((Sender as TStringGrid).Objects[Col+1,Row]) do begin
          D_rob := not ((N = Naziv) AND (St = Status) AND (P = Prijava) AND (R = Rezervacija) AND (D = Dolocilo));
        end;

    end
    else begin

      if (TPodatkiCelice(Mreza.Objects[Col,Row]).xZac <> 0) AND (TPodatkiCelice(Mreza.Objects[Col,Row]).xKon <> 0) then begin
        lixzac := TPodatkiCelice(Mreza.Objects[Col,Row]).xZac;
        lixKon := TPodatkiCelice(Mreza.Objects[Col,Row]).xKon;
      end
      else begin
        i:=1;
        try
          while( (TPodatkiCelice(Mreza.Objects[Col-i,Row]).Naziv = TPodatkiCelice(Mreza.Objects[Col,Row]).Naziv) AND
               (TPodatkiCelice(Mreza.Objects[Col-i,Row]).Prijava = TPodatkiCelice(Mreza.Objects[Col,Row]).Prijava) AND
               (TPodatkiCelice(Mreza.Objects[Col-i,Row]).Rezervacija = TPodatkiCelice(Mreza.Objects[Col,Row]).Rezervacija) AND
               (S <> 'NAPAKA') ) do
            inc(i);
        except
        end;
        lixZac:=col-i+1;

        i:=1;
        try
          while( (TPodatkiCelice(Mreza.Objects[Col+i,Row]).Naziv = TPodatkiCelice(Mreza.Objects[Col,Row]).Naziv) AND
               (TPodatkiCelice(Mreza.Objects[Col+i,Row]).Prijava = TPodatkiCelice(Mreza.Objects[Col,Row]).Prijava) AND
               (TPodatkiCelice(Mreza.Objects[Col+i,Row]).Rezervacija = TPodatkiCelice(Mreza.Objects[Col,Row]).Rezervacija) AND
               (S <> 'NAPAKA') ) do
           inc(i);
        except
        end;
        lixKon:=col+i-1;
      end;
    end;
  end;


  function PremikCenterV(pRect:Trect):Integer;
  var
    liVisinaCelica,liVisinaText:Integer;
  Begin
    result:=0;
    liVisinaText:=self.Canvas.TextHeight('H');
    liVisinaCelica:=abs(pRect.Top-pRect.Bottom);
    if (liVisinaCelica > liVisinaText) then
      result:=trunc((liVisinaCelica-liVisinaText)/2);
  End;

  function PremikCenterH(pRect:Trect;pText:string):Integer;
  var
    liVisinaCelica,liVisinaText:Integer;
  Begin
    result:=0;

    liVisinaText:=self.Canvas.TextWidth(ptext);
    liVisinaCelica:=abs(pRect.left-pRect.right);
    if (liVisinaCelica > liVisinaText) then
      result:=trunc((liVisinaCelica-liVisinaText)/2);
  End;

  function JeOpomnik(Dat : TDateTime) : boolean;
  begin
    Result := false;

    if sqlOpomnik.Active then
      Result := sqlOpomnik.Locate('DATUM',Dat,[]);
  end;


  procedure ObdelajPoNovem;    // DELAJ PO NOVEM
  var
    lrect:Trect;
    ltmpFont:TFont;
    i,j,k:integer;
    opomnik, lbIstaSoba:boolean;
    lPodatki1:TPodatkiCelice;
    liSobaZac:Integer;
    lsSoba,lsSoba1:String;
  begin
    lbIstaSoba:=false;

//nedelje, prazniki
try
  opomnik := false;
  if row=0 then
    opomnik := JeOpomnik(Integer(mreza.Objects[Col,0]));

  if (DayOfWeek(Integer(mreza.Objects[Col,0])) = 1) OR opomnik then
  with  (Sender as TStringGrid).Canvas do
  begin
    ltmpFont:=Font;
//    Font.style:=Font.style+[fsBold];
    if (row=0{>=Mreza.FixedRows}) and (col>=mreza.FixedCols)
    then begin
      if opomnik then
        Brush.Color := $0080FFFF
      else
        Brush.Color := clWhite;
//      font.style:=font.style+[fsBold];
      fillrect(rectT);
      TextOut(RectT.Left+1,RectT.Top+PremikCenterV(rectT), Mreza.cells[col,row] );
//      TextOut(RectT.Left+PremikCenterH(RectT,'|'),RectT.Top+PremikCenterV(rectT), '|' )
    end
    else begin
 {     font.style:=font.style+[fsBold];
      fillrect(rectT);
      TextOut(RectT.Left+1,RectT.Top+PremikCenterV(rectT), Mreza.cells[col,row] )}
    end;
    Font:=ltmpFont;
  end;
except
end;


//izris fixedRows, kjer je kurzor
try
   if (row<Mreza.FixedRows) and (col>=mreza.FixedCols)  then
    begin
    //prva vrstica in izpis datuma
      //if col=Mreza.col then
      with  (Sender as TStringGrid).Canvas do
      begin
        ltmpFont:=Font;
        if col=Mreza.col then
          Font.style:=Font.style+[fsBold];


         FillRect(rectt);
        //i:=trunc(strtodate(lsSoba));//datum
        if row=0 then
        begin//izris datuma in meseca
         i:=integer(mreza.Objects[col,row]);
         lsSoba:=formatdatetime('ddd',i);

         TextOut(RectT.Left+PremikCenterH(RectT,lsSoba),RectT.Top-1,  lsSoba);
         lsSoba:=formatdatetime('DD',i)+'.';
         TextOut(RectT.Left+PremikCenterH(RectT,lsSoba),RectT.Top+12, lsSoba);
         lsSoba:=formatdatetime('mmm',i);
         TextOut(RectT.Left+PremikCenterH(rectt,lsSoba),RectT.Top+23, lsSoba);

(*       TextOut(RectT.Left+PremikCenterH(RectT,lsSoba),RectT.Top{+PremikCenterV(rectT)}, lsSoba );//mreza.Cells[col,row]
         lsSoba:=formatdatetime('DD',i)+'.';
         TextOut(RectT.Left+PremikCenterH(RectT,lsSoba),RectT.Top+trunc((RectT.Bottom-RectT.top)/3) {PremikCenterV(rectT)}, lsSoba);
         lsSoba:=formatdatetime('mmm',i);
         TextOut(RectT.Left+PremikCenterH(rectt,lsSoba),RectT.Top+trunc((RectT.Bottom-RectT.top)/3*2) {PremikCenterV(rectT)}, lsSoba);

         lsSoba:=formatdatetime('mmm',i);
         TextOut(RectT.Left+PremikCenterH(rectt,lsSoba),RectT.Top+trunc((RectT.Bottom-RectT.top)/2) {PremikCenterV(rectT)}, lsSoba);
*)
        end
        else//ostale fixedrows
         TextOut(RectT.Left+PremikCenterH(rectt,mreza.Cells[col,row]),RectT.Top{+PremikCenterV(rectT)}, mreza.Cells[col,row]);//


        Font:=ltmpFont;
      end;//if with
exit;
    end;
except
end;

//izris fixedCols, kjer je kurzor
try
   if (col<Mreza.Fixedcols) and (row>=mreza.FixedRows)  then
    begin
      lPodatki:=TPodatkiCelice(Mreza.Objects[Mreza.col,Mreza.row]);
    //prva vrstica in izpis datuma
      if (row=Mreza.row)  then
      with  (Sender as TStringGrid).Canvas do
      begin
        ltmpFont:=Font;
        Font.style:=Font.style+[fsBold];
        TextOut(RectT.Left+1,RectT.Top+PremikCenterV(rectT), mreza.Cells[col,row] );
        Font:=ltmpFont;
      end;//if with
exit;
    end;
except
end;


    with Mreza do//ugotovi vidni del Mreže
    begin
      liGridxKon:=LeftCol+VisibleColCount;
      liGridxZac:=LeftCol;
      liGridYKon:=TopRow+VisibleRowCount-1;
      liGridYZac:=TopRow;
    end;

        if (col>Mreza.FixedCols-1) and (row>Mreza.FixedRows-1) then
        begin

          try
            if Dragging then  //okvir preko vsega
            if DragPodatki<>NIL then
            with DragPodatki do
            begin

              for k:=0 to ti_SteviloObjektov -1 do
              begin
                lbIstaSoba:=true;
                j:=0;
(*//za preskakovanje po tistih celicah, ki predstavljajo isto sobo, spodaj v if pogoj lbIstaSoba
                for j:= yZac to yKon do
                //for i:=DragObjekti[i][2] to DragObjekti[i][3]-1 do     //poglej za celotno dolžino
                begin
                  lbIstaSoba:=lbIstaSoba and  (pos(mreza.cells[0,DragPoint.y],mreza.cells[0,DragPoint.y+j-yZac])>0);
                end;
*)
                if (row>=DragObjekti[k][2]) and
                   (row<=DragObjekti[k][3]) and
                   ((col>=DragObjekti[k][0]) and
                    (col<=DragObjekti[k][1]) )
                  and  lbIstaSoba
                then begin

                 mreza.Canvas.Pen.Color:=VseBarve.Barve[0].RectangleC;
                 mreza.Canvas.Brush.Color:=VseBarve.Barve[0].RectangleC;//VseBarve.Barve[0].FillRectC;
                 mreza.Canvas.FillRect(rectT);
exit;
                end;
              end;//for k
            end;//if dragging

          except
          end;

          try
            if cbLezisca.Checked and (row>=mreza.FixedCols) then
            begin
              lPodatki:=TPodatkiCelice(Mreza.Objects[col,row]);

              //todo: ko bo yzac,kon pravi se lahko to odstrani! in spodaj if false
              (*
              if  abs(lPodatki.yZac-lPodatki.yKon)>0 then
              if  (pos(mreza.Cells[0,row-1],mreza.Cells[0,row])>0) then
                lPodatki:=TPodatkiCelice(Mreza.Objects[col,row-1]);
              *)

              if (lPodatki.yZac>0) then //tukaj izbere najbolj zgorni objekt za pravilni izris
              if (Row>lPodatki.yZac) then
              try
                lPodatki:=TPodatkiCelice(Mreza.Objects[col,lPodatki.yZac]);
              except
exit;
              end;
  (*testno
              with (sender as TDrawgrid).Canvas  do
              begin
                Brush.Color:=clred;
                FillRect(rectT);
              end;
  *)
            end
            else
              lPodatki:=TPodatkiCelice(Mreza.Objects[col,row]);

          except
            lPodatki:=NIL;
exit;
          end;


          if (Assigned(lPodatki)) then
          if (lPodatki.yZac>=Mreza.FixedRows) then  //todo: pogoj za izris je lahko prijava?
          try
            if assigned(DragPodatki) and Dragging //and cbLezisca.Checked
            then
              lbIstaSoba:=(  //najde tisti objekt, ki ga prenaša...uporabljena spremenljivka od zgoraj
                              (lPodatki.YZac=DragPodatki.yZac) and (lPodatki.YKon=DragPodatki.yKon)
                              and
                              (lPodatki.XZac=DragPodatki.XZac) and (lPodatki.XKon=DragPodatki.XKon)

                           )
            else
              lbIstaSoba:=False;

            with (sender as TDrawgrid).Canvas do
            if ((lPodatki.xZac<=Mreza.col) and (lPodatki.xKon>=Mreza.col))
               and
               ((lPodatki.yZac<=Mreza.row) and (lPodatki.yKon>=Mreza.row))
               and
               (not Dragging)
               or               lbIstaSoba

            then  //gre za objekt na katerega je bil klik
            with VseBarve do
            begin //aktivna
              Pen.Color:=Barve[0].RectangleC;
              Brush.Color:=Barve[0].FillRectC;
              Font:=Barve[0].Font;
              Pen.Width:=penwidth+1;
            end
            ELSE begin
              Pen.Width:=penwidth;

              //barve notranjosti celice
              with VseBarve do  //nastavitve barv glede na status celice!
              case lPodatki.Status of
                1: begin Brush.Color:=Barve[1].FillRectC;  Pen.Color:=Barve[1].RectangleC; Font:=Barve[1].Font end;
                2: begin Brush.Color:=Barve[2].FillRectC;  Pen.Color:=Barve[2].RectangleC; Font:=Barve[2].Font end;
                3: begin Brush.Color:=Barve[5].FillRectC;  Pen.Color:=Barve[5].RectangleC; Font:=Barve[5].Font end;
                4: begin Brush.Color:=Barve[8].FillRectC;  Pen.Color:=Barve[8].RectangleC; Font:=Barve[8].Font end;
                5: begin Brush.Color:=Barve[11].FillRectC;  Pen.Color:=Barve[11].RectangleC; Font:=Barve[11].Font end;
                6: begin Brush.Color:=Barve[14].FillRectC;  Pen.Color:=Barve[14].RectangleC; Font:=Barve[14].Font end;
                7: begin Brush.Color:=Barve[15].FillRectC;  Pen.Color:=Barve[15].RectangleC; Font:=Barve[15].Font end;
                8: begin Brush.Color:=Barve[16].FillRectC;  Pen.Color:=Barve[16].RectangleC; Font:=Barve[16].Font end;

                12: begin Brush.Color:=Barve[6].FillRectC;  Pen.Color:=Barve[6].RectangleC; Font:=Barve[6].Font end;
                13: begin Brush.Color:=Barve[7].FillRectC;  Pen.Color:=Barve[7].RectangleC; Font:=Barve[7].Font end;
                14: begin Brush.Color:=Barve[12].FillRectC;  Pen.Color:=Barve[12].RectangleC; Font:=Barve[12].Font end;
                15: begin Brush.Color:=Barve[13].FillRectC;  Pen.Color:=Barve[13].RectangleC; Font:=Barve[13].Font end;
                16: begin Brush.Color:=Barve[3].FillRectC;  Pen.Color:=Barve[3].RectangleC; Font:=Barve[3].Font end;
                17: begin Brush.Color:=Barve[9].FillRectC;  Pen.Color:=Barve[9].RectangleC; Font:=Barve[9].Font end;
                18: begin Brush.Color:=Barve[4].FillRectC;  Pen.Color:=Barve[4].RectangleC; Font:=Barve[4].Font end;
                19: begin Brush.Color:=Barve[10].FillRectC;  Pen.Color:=Barve[10].RectangleC; Font:=Barve[10].Font end;
                20: begin Brush.Color:=Barve[17].FillRectC;  Pen.Color:=Barve[17].RectangleC; Font:=Barve[17].Font end;

                21: begin Brush.Color:=Barve[19].FillRectC;  Pen.Color:=Barve[19].RectangleC; Font:=Barve[19].Font end;
                22: begin Brush.Color:=Barve[20].FillRectC;  Pen.Color:=Barve[20].RectangleC; Font:=Barve[20].Font end;
                23: begin Brush.Color:=Barve[21].FillRectC;  Pen.Color:=Barve[21].RectangleC; Font:=Barve[21].Font end;
                24: begin Brush.Color:=Barve[22].FillRectC;  Pen.Color:=Barve[22].RectangleC; Font:=Barve[22].Font end;
                25: begin Brush.Color:=Barve[23].FillRectC;  Pen.Color:=Barve[23].RectangleC; Font:=Barve[23].Font end;
                26: begin Brush.Color:=Barve[24].FillRectC;  Pen.Color:=Barve[24].RectangleC; Font:=Barve[24].Font end;

                98: begin Brush.Color:=Barve[18].FillRectC;  Pen.Color:=Barve[18].RectangleC; Font:=Barve[18].Font end;
                99: begin Brush.Color:=Barve[18].FillRectC;  Pen.Color:=Barve[18].RectangleC; Font:=Barve[18].Font end;

                else begin//izriše oznaèeno celico kjer ni termina
                  Brush.Style:=bsClear;
                  Pen.Color:=clBlack;
                  Font.Color:=clwhite;
                end;
              end;//with case

              if (btnRez_prod.Down) and (lPodatki.yZac=lPodatki.yKon) then begin
                Font.Name := 'Smal font';
                Font.Size := 5;
              end;

              if (lPodatki.Barva > 100) AND (lPodatki.Status <> 20) then
                Brush.Color:=lPodatki.Barva;

            end;//else if

            //èe gre za skupino eventov bo spremenilo barvo notranjosti kot aktivno vsem podobnim!
            //podobnost sedaj gleda glede na Rezervacija
                                       //kliknjena celica
//            if lPodatki.Rezervacija=TPodatkiCelice(Mreza.Objects[mreza.col,mreza.row]).rezervacija then  Brush.Color:=VseBarve.Barve[0].FillRectC;

            //koordinate za izris
            liXZac:=lPodatki.xZac;
            liXKon:=lPodatki.xKon;
            liYZac:=lPodatki.yZac;
            liYKon:=lPodatki.yKon;

            Niz:=lPodatki.Naziv;

//x koordinate
            If ((liGridxZac>lixzac) and(liGridxZac<lixKon)) then
            begin//v tem primeru pa ni izpisano celotno besedilo, ker so celice skrite
              lixzac:=liGridxZac;
            end;

            If (liGridxZac>lixzac)then
            begin//celice segajo levo pod zaèetkom
              lixzac:=liGridxZac;
            end;

            if (liGridxKon <= lixKon ) and (liGridxKon>=lixZac) then
            begin
              lixKon :=liGridxKon;
            end;
// y koordinate
            If ((liGridyZac>liyzac) and(liGridyZac<liyKon)) then
            begin//v tem primeru pa ni izpisano celotno besedilo, ker so celice skrite
              liyzac:=liGridyZac;
            end;

            If (liGridyZac>liyzac)then
            begin//celice segajo levo pod zaèetkom
              liyzac:=liGridyZac;
            end;

            if (liGridyKon <= liyKon ) and (liGridyKon>=liyZac) then
            begin
              liyKon :=liGridyKon;
            end;

//odpravljanje napak za x in y
            if (liyKon>liGridYKon) then
            begin
              liyKon:=liGridYKon
            end;
            if (liXKon>liGridXKon) then
            begin
              liXKon:=liGridXKon
            end;


            with (sender as TDrawGrid).Canvas do
            begin
              lrect.TopLeft :=Mreza.CellRect(lixZac,liyzac).TopLeft;
              lrect.BottomRight:=Mreza.CellRect(lixKon,liykon).BottomRight;
              //zoži rectagnle za debelino obrobe
              lrect.top:=lrect.top+trunc(pen.width/2)+1;
              lrect.Bottom:=lrect.Bottom-trunc(pen.width);
              lrect.Left:=lrect.Left+Pen.Width;
              lrect.Right:=lrect.Right-Pen.Width;

             //izpiši text

              fillrect (lrect);
              TextRect(lrect,lRect.Left+PremikCenterH(lRect,Niz) ,lrect.Top+PremikCenterV(lRect) ,Niz);
           //   TextRect(lrect,lRect.Left{+PremikCenterH(lRect,Naziv)} ,lrect.Top+PremikCenterV(lRect) ,Niz);
              for i:=lixKon downto lixZac do    //izpisši vsebino celice v kolikor obstaja!
              for j:=liyzac to liykon do
              if mreza.cells[i,j]<>'' then
              begin
                lrect:=mreza.CellRect(i,row);
                lrect.top:=lrect.top+trunc(pen.width/2)+1;
                lrect.Bottom:=lrect.Bottom-trunc(pen.width);
                lrect.Left:=lrect.Left+Pen.Width;
                lrect.Right:=lrect.Right-Pen.Width;
                ltmpFont:= font;
                Font.color:=clred;
                TextRect(lrect,lRect.Left{+PremikCenterH(lRect,Naziv)} ,lrect.Top+PremikCenterV(lRect) ,mreza.cells[i,j]);
                Font:=ltmpFont;
                //niz:='('+mreza.cells[i,liyZac]+')'+Niz;
              end;

            end;//with

            with (sender as TDrawGrid).Canvas do
            begin
              if (col= lixzac) then//èrta navpièno spredaj
              begin
                //with (sender as TDrawGrid).Canvas do
                begin
                  Polyline([Point(RectT.Left+trunc(Pen.Width/2) ,RectT.Top),
                                   Point(RectT.Left,RectT.Bottom)])
                end;
              end;

              if (lixKon =col) then//èrta navpièno zadaj
  //            with (sender as TDrawGrid).Canvas do
              begin
                Polyline([Point(RectT.Right-trunc(Pen.Width/2),RectT.Top),
                          Point(RectT.Right-trunc(Pen.Width/2),RectT.Bottom)]);
              end;

              if (col>=lixzac) and ((lixKon=-1) or (col<=lixKon)) then//èrta zgoraj in èrta spodaj
              //with (sender as TDrawGrid).Canvas do
              begin

                if (lPodatki.yZac = row) then
                  Polyline([Point(RectT.Left ,RectT.Top+trunc(Pen.Width/2)),             //èrta zgoraj
                            Point(RectT.Right,RectT.Top+trunc(Pen.Width/2))]);

                if (lPodatki.yKon = row) then
                  Polyline([Point(RectT.Left ,RectT.Bottom-trunc(Pen.Width/2)),            //èrta spodaj
                          Point(RectT.Right,RectT.Bottom-trunc(Pen.Width/2))] );

              end;
            end;//with
          except
            on e:exception do  //èe pride do napake jo oznaèi na grid!
            if GExceptionShow then
            with (sender as TDrawGrid).Canvas do
            begin
              Brush.Color:=clRed;
              font.color:=clWhite;
              FillRect(rectT);
              Textrect(rectT,rectT.Left,rectt.Top,e.message);
            end;

          end// if if with try
          else begin//          if lPodatki.yZac>=Mreza.FixedRows then  //todo: pogoj za izris je lahko prijava?
           //barvanje nezasedenih in risanje obrob
             with (sender as TDrawGrid).Canvas do
             try

               if (mreza.cells[0,row]='') AND (mreza.objects[0,row]=TObject(0))
               then
                 Brush.color:=Mreza.FixedColor
// ZIP
               else if (mreza.cells[0,row]='') AND (Integer(mreza.Objects[0,row]) mod 100000 = 999)
               then
                 Brush.color:=$00768EC9 //   $0043BCB6
// ZIP
               else
                 Brush.Style:=bsClear;

               if (mreza.col=col) and (mreza.row=row) then //kliknjena celica
               begin
                 Pen.Width:=penwidth+1;
                 if CrnaPlahta_prm then
                   pen.Color:=VseBarve.barve[0].RectangleC
                 else
                   pen.Color:=clblack;
               end
               else begin //riše prazne celice
                 if CrnaPlahta_prm then
                   pen.color:= clGray
                 else
                   pen.color:= Mreza.FixedColor;

                 pen.Width:=1;
               end;

               FillRect(rectT);

{------ original
               if not ((mreza.col=col) and (mreza.row+1=row)) then //kliknjena celica
                 Polyline([Point(RectT.Left,RectT.Top), Point(RectT.Right,RectT.Top)]);//zgoraj
}
    //ZIP
               if not ((mreza.col=col) and (mreza.row+1=row)) then begin//kliknjena celica
                 if (mreza.DefaultRowHeight >= 10) OR
                    ((mreza.col=col) AND (mreza.row=row)) OR
                    (((row-FixRow) mod 10) = 0) then
                   Polyline([Point(RectT.Left,RectT.Top), Point(RectT.Right,RectT.Top)]);//zgoraj
               end;
    //ZIP

               if not ((mreza.col+1=col) and (mreza.row=row)) then
                 Polyline([Point(RectT.Left,RectT.Top), Point(RectT.left,RectT.Bottom)]);//levo V


               if (mreza.col=col) and (mreza.row=row) then //kliknjena celica
               begin
                 Polyline([Point(RectT.Left,RectT.Bottom-trunc(pen.Width/2)), Point(RectT.Right,RectT.Bottom-trunc(pen.Width/2))]);//spodaj
                 Polyline([Point(RectT.Right-trunc(pen.Width/2),RectT.Top), Point(RectT.Right-trunc(pen.Width/2),RectT.Bottom-trunc(pen.Width/2))]);//desno V
               end;


             except
             end;

          end;
exit;
        end;//if (col>Mreza.FixedCols-1) and (row>Mreza.FixedRows-1) then





  end;






var
  lRect:TRect;
begin

  if (false {PlahtaMreza_prm}) then begin

    // DELAJ PO NOVEM

      ObdelajPoNovem;



  end
  else begin

  if (Row=0) AND (DayOfWeek(Integer(mreza.Objects[Col,0])) = 1) then
    PovdariNedelje;

  if (Col>0) AND (Row=1) then
    ObarvajNerazporejeno;

  if (Col>0) AND (Row>=FixRow) then
    begin
      S := (Sender as TStringGrid).Cells[Col, Row];

      with TPodatkiCelice((Sender as TStringGrid).Objects[Col,Row]) do begin
        statussobe:=status;
        Niz := Naziv;
      end;

      if (statussobe=0) AND
         ((Integer((Sender as TStringGrid).Objects[Col,0])<Trunc(Date)) OR
          (Integer((Sender as TStringGrid).Objects[0,Row])=0)) then begin
        with Sender as TStringGrid do
          with Canvas do begin
            Brush.Color := clSilver;
            FillRect(RectT);
            ExtTextOut(Canvas.Handle, RectT.Left + 1, RectT.Top + 1, ETO_CLIPPED or
              ETO_OPAQUE, @RectT, PChar(S), Length(S), nil);
          end;
      end;

      if (statussobe in [1,2,3,4,5,6,7,8,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,98,99]) then begin
        with Sender as TStringGrid do
          with Canvas do begin
            Brush.Color := clBlack;
            FillRect(RectT);
          end;
      end;

      if statussobe=1 then begin
        Barva := clRed;

        with Sender as TStringGrid do
          with Canvas do begin

            Brush.Color := Barva;
            Canvas.Font.Name := 'Fixedsys';

            PreveriRobove;

            if (false {PlahtaMreza_prm}) then begin
            {
              lrect:=VrniTerminRect(false);
              FillRect (lrect);  //ozadje
              lrect:=VrniTerminRect(true);
              TextRect(lrect,lRect.Left+1+PremikCenterH(lRect,niz), lrect.Top+1+PremikCenterV(lRect), Niz);
            }
            end
            else begin

              if L_rob and D_rob then
                FillRect(Rect(RectT.Left+1, RectT.Top, RectT.Right, RectT.Bottom))
              else if L_rob then
                FillRect(Rect(RectT.Left+1, RectT.Top, RectT.Right, RectT.Bottom))
              else if D_rob then
                FillRect(Rect(RectT.Left, RectT.Top, RectT.Right, RectT.Bottom))
              else
                FillRect(RectT);

              ExtTextOut(Canvas.Handle, RectT.Left + 1, RectT.Top + 1, ETO_CLIPPED {or
                ETO_OPAQUE}, @RectT, PChar(S), Length(S), nil);

            end;
          end;
      end
      else if (statussobe in [2,3,4,5,6,7,8,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,98,99]) then begin
        if statussobe=2 then
          Barva := clLime{clGreen}
        else if (statussobe=3) OR (statussobe=26) then
          Barva := clWhite
        else if statussobe=4 then
          Barva := clGreen
        else if statussobe=6 then
          Barva := clOlive
        else if statussobe=7 then
          Barva := clBlue
        else if statussobe=8 then
          Barva := clBlue
        else if (statussobe=12) OR (statussobe=14) OR (statussobe=21) OR (statussobe=22) then
          Barva := clSilver
        else if (statussobe=13) OR (statussobe=15) then
          Barva := $000080FF
        else if (statussobe=98) then
          Barva := clSilver{clGray}
        else if (statussobe=99) then
          Barva := clSilver{clGray}
        else if (statussobe=18) OR (statussobe=19) then
          Barva := $008000FF
        else if (statussobe=20) then
          Barva := $009B0EE7  {-$000DA2F2}
        else if (statussobe=16) OR (statussobe=17) OR (statussobe=23) OR (statussobe=24) then begin
          if Recepcija_prm='LARIX' then
            Barva := $00FF8080
          else begin
            if statussobe=16 then
              Barva := clWhite
            else
              Barva := clYellow;
          end;
        end
        else
          Barva := clYellow;

(*      try
        with VseBarve do  //nastavitve barv glede na status celice!
        with (Sender as TStringGrid).Canvas do
        case statussobe of
          1: begin Brush.Color:=Barve[1].FillRectC;  Pen.Color:=Barve[1].RectangleC; Font:=Barve[1].Font end;
          2: begin Brush.Color:=Barve[2].FillRectC;  Pen.Color:=Barve[2].RectangleC; Font:=Barve[2].Font end;
          16: begin Brush.Color:=Barve[3].FillRectC;  Pen.Color:=Barve[3].RectangleC; Font:=Barve[3].Font end;
         18: begin Brush.Color:=Barve[4].FillRectC;  Pen.Color:=Barve[4].RectangleC; Font:=Barve[4].Font end;
          3: begin Brush.Color:=Barve[5].FillRectC;  Pen.Color:=Barve[5].RectangleC; Font:=Barve[5].Font end;
          12: begin Brush.Color:=Barve[6].FillRectC;  Pen.Color:=Barve[6].RectangleC; Font:=Barve[6].Font end;
          13: begin Brush.Color:=Barve[7].FillRectC;  Pen.Color:=Barve[7].RectangleC; Font:=Barve[7].Font end;
          4: begin Brush.Color:=Barve[8].FillRectC;  Pen.Color:=Barve[8].RectangleC; Font:=Barve[8].Font end;
          17: begin Brush.Color:=Barve[9].FillRectC;  Pen.Color:=Barve[9].RectangleC; Font:=Barve[9].Font end;
          19: begin Brush.Color:=Barve[10].FillRectC;  Pen.Color:=Barve[10].RectangleC; Font:=Barve[10].Font end;
          5: begin Brush.Color:=Barve[11].FillRectC;  Pen.Color:=Barve[11].RectangleC; Font:=Barve[11].Font end;
          14: begin Brush.Color:=Barve[12].FillRectC;  Pen.Color:=Barve[12].RectangleC; Font:=Barve[12].Font end;
          15: begin Brush.Color:=Barve[13].FillRectC;  Pen.Color:=Barve[13].RectangleC; Font:=Barve[13].Font end;
          6: begin Brush.Color:=Barve[14].FillRectC;  Pen.Color:=Barve[14].RectangleC; Font:=Barve[14].Font end;
          7: begin Brush.Color:=Barve[15].FillRectC;  Pen.Color:=Barve[15].RectangleC; Font:=Barve[15].Font end;
          8: begin Brush.Color:=Barve[16].FillRectC;  Pen.Color:=Barve[16].RectangleC; Font:=Barve[16].Font end;
          20: begin Brush.Color:=Barve[17].FillRectC;  Pen.Color:=Barve[17].RectangleC; Font:=Barve[17].Font end;
          99: begin Brush.Color:=Barve[18].FillRectC;  Pen.Color:=Barve[18].RectangleC; Font:=Barve[18].Font end;

          else begin//izriše oznaèeno celico kjer ni termina
            Brush.Style:=bsClear;
            Pen.Color:=clBlack;
            Font.Color:=clwhite;
          end;
        end;//with case
        Barva:=Brush.Color;
      except
      end;  *)

        with Sender as TStringGrid do
          with Canvas do begin
            Brush.Color := Barva;

            Canvas.Font.Name := 'Courier New';
            {Canvas.Font.Style := [fsItalic];
            Canvas.Font.Size := 6;}
            if statussobe=8 then
              Canvas.Font.Color := clWhite
            else
              Canvas.Font.Color := clBlack;

            PreveriRobove;

            if (false {PlahtaMreza_prm}) then begin
            (*
              lrect:=VrniTerminRect(false);
              FillRect (lrect);  //ozadje
              lrect:=VrniTerminRect(true);
              TextRect(lrect,lRect.Left+1+PremikCenterH(lRect,niz), lrect.Top+1+PremikCenterV(lRect), Niz);
            *)
          //    ExtTextOut(Canvas.Handle, lRect.Left+PremikCenterH(lRect,niz), lrect.Top+PremikCenterV(lRect), ETO_CLIPPED{ or
          //    ETO_OPAQUE}, @lRect, PChar(Niz), Length(Niz), nil);
          //  RisiOkvir;
            end
            else begin
              if L_rob and D_rob then
                FillRect(Rect(RectT.Left+1, RectT.Top, RectT.Right, RectT.Bottom))
              else if L_rob then
                FillRect(Rect(RectT.Left+1, RectT.Top, RectT.Right, RectT.Bottom))
              else if D_rob then
                FillRect(Rect(RectT.Left, RectT.Top, RectT.Right, RectT.Bottom))
              else
                FillRect(RectT);
              {Canvas.Ellipse(Rect.Left, Rect.Top, Rect.Right, Rect.Bottom);}

              ExtTextOut(Canvas.Handle, RectT.Left + 1, RectT.Top + 1, ETO_CLIPPED{ or
              ETO_OPAQUE}, @RectT, PChar(S), Length(S), nil);
            end;
          end;

      end;

      if S = 'NAPAKA' then
        PrikaziNapako;

      if gdFocused in State then
      with Sender as TStringGrid do
        with Canvas do begin
          Brush.Style := bsClear;
          canvas.Pen.Color := clBlack;
          canvas.Pen.Width := 2;
          with RectT do
            canvas.Rectangle(Left+1,Top+1,Right,Bottom);
        end;
    end;

  end;  // po starem
end;

procedure TdlgPlahta_kred.btnRefreshClick(Sender: TObject);
begin
  ActiveControl := Mreza;
  PostaviPlahto(true);
end;

procedure TdlgPlahta_kred.MrezaKeyPress(Sender: TObject; var Key: Char);

  function Search_OK(niz : string) : boolean;
  var
    X,Y : integer;
  begin
    Result := false;

    if IsNumber(niz) then begin
      for Y:= FixRow to mreza.rowcount-1 do
        if Integer(mreza.Objects[0,Y]) mod 100000 = StrToInt(niz) then begin
          mreza.row:=Y;
          Result := true;
          exit;
        end;
    end
    else begin
      for Y:= FixRow to mreza.rowcount-1 do
        for X:= 1 to mreza.colcount-1 do
          if copy(AnsiUpperCase(TPodatkiCelice(mreza.Objects[X,Y]).naziv),1,Length(niz)) =
                  AnsiUpperCase(niz) then begin
            mreza.row:=Y;
            mreza.col:=X;
            Result := true;
            exit;
          end;
    end;
  end;

begin
  if Key in [' '..#126,'Š','š','Ž','ž','È','è','Æ','æ','Ð','ð','ä','Ä','ö','Ö','ü','Ü'] then begin
    edSearch.Text := edSearch.Text+Key;
    edSearch.SelStart := Length(edSearch.Text)+1;

    if not Search_OK(edSearch.Text) then begin
      {edSearch.Text := '';}
    end;
    Key := #0;
  end
  else if Key = #8 then begin { Backspace }
    if edSearch.Text<>'' then
      edSearch.Text := '';
    Key := #0;
  end;
end;

{--------------------------------------------}
procedure TdlgPlahta_kred.VrniPodatkeCelice(X,Y : integer; var Dat : TDateTime;
                                                      var Tip,Soba,StatusS,
                                                          Prij,Rez,Dol : Integer;
                                                      var Naz : string);
begin
  Dat := Integer(mreza.Objects[X,0]);
  if copy(mreza.cells[0,Y],1,2) <> '' then
    Tip := StrToInt(copy(mreza.cells[0,Y],1,2))
  else
    Tip := 0;
  Soba := Integer(mreza.Objects[0,Y]) mod 100000;
  with TPodatkiCelice(mreza.Objects[X,Y]) do begin
    StatusS := status;
    Prij := Prijava;
    Rez  := Rezervacija;
    Dol  := Dolocilo;
    Naz  := Naziv;
  end;
end;

procedure TdlgPlahta_kred.VrniPodatkeInDimenzCelice(X,Y : integer; var Dat : TDateTime;
                                               var Tip,Soba,StatusS,
                                                   Prij,Rez,Dol : Integer;
                                               var Naz : string;
                                               var x1,x2,y1,y2 : integer);
begin
  Dat := Integer(mreza.Objects[X,0]);
  if copy(mreza.cells[0,Y],1,2) <> '' then
    Tip := StrToInt(copy(mreza.cells[0,Y],1,2))
  else
    Tip := 0;
  Soba := Integer(mreza.Objects[0,Y]) mod 100000;
  with TPodatkiCelice(mreza.Objects[X,Y]) do begin
    StatusS := status;
    Prij := Prijava;
    Rez  := Rezervacija;
    Dol  := Dolocilo;
    Naz  := Naziv;
    x1   := xZac;
    x2   := xKon;
    y1   := yZac;
    y2   := yKon;
  end;
end;



procedure TdlgPlahta_kred.PrikazZakupPartner(X,Y, Obrat,Tip,Partner:integer;Datum:TDateTime);
var
  I, St_zakup : integer;
begin
  St_zakup := 0;

  for I:=FixRow to mreza.rowcount-1 do
    if (copy(mreza.cells[0,I],1,2) = IntToZeroStr(Tip,2)) AND
       (TPodatkiCelice(mreza.Objects[X,I]).status = 8) AND
       (TPodatkiCelice(mreza.Objects[X,I]).Prijava = Partner) then begin

      Inc(St_zakup);
    end;


  ListaZakupPartner(Obrat,Tip,Partner,Datum, St_zakup);
end;

procedure TdlgPlahta_kred.MrezaKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var TipSobe,Soba,StatusSobe,P_id,R_id,D_id : integer;
    Datum : TDateTime;
    st_gosta : double;
    PrijavaId:integer;
    naziv,naslov,kraj,rojen,opomba:string;
begin
try
  Timer1.Enabled := false;
  VrniPodatkeCelice(mreza.col,mreza.row , Datum,TipSobe,Soba,StatusSobe,P_id,R_id,D_id,naziv);

  if key=13 then//sprememba barv
    if (ssShift	 in Shift) and (ssAlt in Shift) then
    begin
      if ShowBarve OR (Recepcija_prm<>'BLED_GHT') then
        DlgBarveTabela.SkupinaTabela:=1
      else
        DlgBarveTabela.SkupinaTabela:=11;

      DlgBarveTabela.showModal;
      Mreza.Repaint;
      PobarvajLegendo;
      exit;
    end;


  if Key=VK_RETURN then begin
    Key:=0;
    if Soba=0 then Exit;

    if (Datum = Date) AND (Oblika_rec_rez=1) then begin
      if StatusSobe <= 1 then
        NovaPrijava(Soba)
      else if StatusSobe <> 99 then
        NovaPrijavaRezerv(Soba,R_id,D_id,naziv);
    end
    else if Datum >= Date then begin
      if StatusSobe = 0 then
        NovaDirektRezerv(TipSobe,Datum)
      else if StatusSobe in [2,3,4,5,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26] then
        VsebinaRezervac(R_id);
    end;
  end
  else if Key=VK_F2 then begin
    key:=0;

    IzbranaSoba:=Soba;
    if StatusSobe in [2,3,12,13,16,18,20,22,24,26] then
      ListaFizicneRezerviracijeSobe(Tekociobrat,Soba,Datum)
    else if StatusSobe in [4,5,14,15,17,19,21,23,25] then
      ListaRezerviracije(R_id,D_id)
    else if statussobe = 6 then
      ListaBlokiraneSobe(Tekociobrat,Soba,Datum)
    else if statussobe = 7 then
      ListaZakupSobe(Tekociobrat,Soba,Datum)
    else if statussobe = 8 then
      PrikazZakupPartner(mreza.col,mreza.row, Tekociobrat,TipSobe,P_id,Datum)
    else if StatusSobe = 1 then begin
      if (Oblika_rec_rez = 2) OR (Datum<Date-1) then
        ListaGostovSobeNaDan(Tekociobrat,Soba,Datum, st_gosta,PrijavaId,naziv)
      else
        frmPodatkiSobe.PrikaziPodatkeSobe(Tekociobrat,soba);
      OsveziPlahto(false);
    end;
    activecontrol:=mreza;
  end
  else if Key=VK_F3 then begin
    key:=0;

    if StatusSobe <> 0 then begin
      IzbranaSoba:=soba;
      ListaFizicneRezerviracijeSobe(Tekociobrat,Soba,Datum);
    end;

    activecontrol:=mreza;
  end
  else if key=VK_DELETE then begin
    key:=0;
    {OdjavaGostaIzSobe;}
  end;
  Timer1.Enabled := true;
except
  on e:exception do if GExceptionShow then Application.ShowException(e);
end;
//Igor  mreza.repaint;
end;

procedure TdlgPlahta_kred.MrezaDblClick(Sender: TObject);
var TipSobe,Soba,StatusSobe,P_id,R_id,D_id : integer;
    Datum : TDateTime;
    st_gosta : double;
    PrijavaId:integer;
    naziv,naslov,kraj,rojen,opomba:string;
begin
  Timer1.Enabled := false;
  VrniPodatkeCelice(mreza.col,mreza.row , Datum,TipSobe,Soba,StatusSobe,P_id,R_id,D_id,naziv);

  if Soba=0 then Exit;

  if (Datum = Date) AND (Oblika_rec_rez=1) then begin
    if StatusSobe <= 1 then
      NovaPrijava(Soba)
    else if StatusSobe <> 99 then
      NovaPrijavaRezerv(Soba,R_id,D_id,naziv);
  end
  else if Datum >= Date then begin
    if StatusSobe = 0 then
      NovaDirektRezerv(TipSobe,Datum)
    else if StatusSobe in [2,3,4,5,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26] then
      VsebinaDolocila(R_id,D_id);
  end;
  Timer1.Enabled := true;

  tb_dblClick:=True;
//  MrezaCustomDragEnd(false);


end;

procedure TdlgPlahta_kred.MrezaMouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
var
  ACol, ARow : Longint;
  TipSobe,Soba,StatusSobe,P_id,R_id,D_id : integer;
  Datum : TDateTime;
  st_gosta : double;
  PrijavaId:integer;
  naziv,naslov,kraj,rojen,opomba:string;
  i, X1,X2,Y1,Y2 : integer;

  procedure PrikaziOpomnik;
  var OK : boolean;
      Message: TMessage;
  begin
    try
      OK := false;
      if sqlOpomnik.Active then
        OK := sqlOpomnik.Locate('DATUM',Integer(mreza.Objects[ACol,ARow]),[]);

      if OK then begin
        mreza.Hint := sqlOpomnikOPIS.AsString;
        mreza.ShowHint := true;
        Application.HintMouseMessage(mreza,Message);
      end
      else
        mreza.ShowHint := false;

    except
    end;
  end;

begin
  Timer1.Enabled := false;
try

  Premik := false;
  mreza.ShowHint := false;

  Mreza.MouseToCell(X,Y, ACol, ARow);

  if (ACol>0) AND (ARow=0) then begin
    PrikaziOpomnik;
  end;

  if Button = mbRight then begin
    if (ACol>0) AND (ARow>=FixRow) then begin
      Mreza.row:=ARow;
      Mreza.col:=ACol;
      VrniPodatkeCelice(ACol,ARow, Datum,TipSobe,Soba,StatusSobe,P_id,R_id,D_id,naziv);

      IzbranaSoba:=Soba;
      if StatusSobe in [2,3,12,13,16,18,20,22,24,26] then
        ListaFizicneRezerviracijeSobe(Tekociobrat,Soba,Datum)
      else if StatusSobe in [4,5,14,15,17,19,21,23,25] then
        ListaRezerviracije(R_id,D_id)
      else if statussobe = 6 then
        ListaBlokiraneSobe(Tekociobrat,Soba,Datum)
      else if statussobe = 7 then
        ListaZakupSobe(Tekociobrat,Soba,Datum)
      else if statussobe = 8 then
        PrikazZakupPartner(ACol,ARow, Tekociobrat,TipSobe,P_id,Datum)
      else if StatusSobe = 1 then begin
        if (Oblika_rec_rez = 2) OR (Datum<Date-1) then
          ListaGostovSobeNaDan(Tekociobrat,Soba,Datum, st_gosta,PrijavaId,naziv)
        else
          frmPodatkiSobe.PrikaziPodatkeSobe(Tekociobrat,soba);
        OsveziPlahto(false);
      end;
    end
    else if (ACol>0) AND (ARow=1) then begin
      Datum := Integer(mreza.Objects[ACol,0]);
      if ListaNerazporejenihRezervacij(Tekociobrat,Datum,R_id,D_id) then
        VsebinaDolocila(R_id,D_id);
    end;
    activecontrol:=mreza;
  end

  else if Button = mbLeft then begin

    if {((Shift = [ssLeft]) OR (Shift = [ssDouble])) AND} (ACol>0) AND (ARow<FixRow) then begin
      Datum := Integer(mreza.Objects[ACol,0]);
      if (Datum = Date) OR (Datum = Date-1) then begin
        Mreza.col:=ACol;
        if Mreza.ColWidths[mreza.col] > Mreza.DefaultColWidth then
          Mreza.ColWidths[mreza.col] := Mreza.DefaultColWidth
        else
          Mreza.ColWidths[mreza.col] := 150;
      end;
    end

    else if (ACol>0) AND (ARow>=FixRow) AND AppGlob.PrivilegijGlob_S_OK then begin
      Mreza.row:=ARow;
      Mreza.col:=ACol;
      VrniPodatkeInDimenzCelice(ACol,ARow , Datum,TipSobe,Soba,StatusSobe,P_id,R_id,D_id,naziv, X1,X2,Y1,Y2);

      if StatusSobe in [2,3,12,13,16,18,20,22,24,26] then begin
        Premik := true;
        PremikNaziv := naziv;
        PremikRezervacija := R_id;
        PremikDolocilo := D_id;
        PremikTipSobe := TipSobe;
        PremikSoba := Soba;
        PremikStatus := StatusSobe;
        PremikX1 := X1;
        PremikX2 := X2;
        PremikY1 := Y1;
        PremikY2 := Y2;
      end;

      if (false {PlahtaMreza_prm}) then begin
        if DraggingON AND Premik AND (NOT tb_dblClick) then
        begin
//          DraggingPaused:=false;
          for i:=0 to MaxSteviloObjektov-1 do
            DragObjekti[i,0]:=-1;

          MrezaCustomDragStart(x,y);
        end
        else
          if tb_dblClick then tb_dblClick:=False;
      end;

    end;


  end;
  Timer1.Enabled := true;
except
  on e:exception do if GExceptionShow then Application.ShowException(e);
end;

end;

procedure TdlgPlahta_kred.MrezaMouseUp(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
var
  ACol, ARow : Longint;
  TipSobe,Soba,StatusSobe,P_id,R_id,D_id : integer;
  Datum : TDateTime;
  Naziv,Tekst:string;
  SeznamPremik : TList;
  VseOK, pozor : boolean;

  procedure PremakniSoboDolocila;
  var
    NovoDolocilo : Integer;
    Napaka, Prosto_L, M_Z, Obrat, TipGosta, TipProgram, Drzava, KolikoSob,KolikoOseb, K_oseb,
    KolikoR_S,KolikoP_S,KolikoR_O,KolikoP_O, S_id, S_ai : Integer;
    Dat_zac, Dat_kon : TDateTime;
    ImeGosta : string;
    OK : boolean;

    function KontrolaGosta : string;
    begin
      Result := '';
      if ImeGosta <> '' then
        Result := ' and REZERV_DOLOCILA.NAZIV_OSEBA = '''+ImeGosta+'''';
    end;


    function ObstajaDolocilo : boolean;
    var  dmSQL1:TdmSql;
    begin
      dmSQL1:=TdmSql.Create(self);
      Result := false;
      NovoDolocilo := PremikDolocilo + 1;

      if S_id <> 0 then
        dmSQL1.Query(KonvertSQL.Prevedi_SQL(
                    'select REZERV_DOLOCILA.DOLOCILO_ID from REZERV_DOLOCILA, REZERV_STORITVE '+
                    ' where REZERV_STORITVE.STORITEV_ID = '+IntToStr(S_id)+
                      ' and REZERV_STORITVE.CENIK_AI = '+IntToStr(S_ai)+
                      ' and nvl(REZERV_STORITVE.VRSTA_STORITVE,3) = 3 '+
                      ' and REZERV_DOLOCILA.REZERVACIJA_ID = REZERV_STORITVE.REZERVACIJA_ID '+
                      ' and REZERV_DOLOCILA.DOLOCILO_ID = REZERV_STORITVE.DOLOCILO_ID '+
                      ' and REZERV_DOLOCILA.TIP_PROSTORA = '+IntToStr(TipSobe)+
                      ' and REZERV_DOLOCILA.OBRAT_ID = '+IntToStr(Obrat)+
                      KontrolaGosta+
                      ' and REZERV_DOLOCILA.DATUM_ZAC = '+FormatSQLDate(Dat_zac)+
                      ' and REZERV_DOLOCILA.DATUM_KON = '+FormatSQLDate(Dat_kon)+
                      ' and REZERV_DOLOCILA.TIP_GOST_ID = '+IntToStr(TipGosta)+
                      ' and REZERV_DOLOCILA.TIP_PROGRAM_ID = '+IntToStr(TipProgram)+
                      ' and REZERV_DOLOCILA.DRZAVA_ID = '+IntToStr(Drzava)+
                      ' and nvl(REZERV_DOLOCILA.STATUS,'''+' '+''')<>'''+'S'+''''+
                      ' and REZERV_DOLOCILA.REZERVACIJA_ID = '+IntToStr(PremikRezervacija)), 'dbRecepc')
      else
        dmSQL1.Query('select DOLOCILO_ID from REZERV_DOLOCILA '+
                    ' where TIP_PROSTORA = '+IntToStr(TipSobe)+
                      ' and OBRAT_ID = '+IntToStr(Obrat)+
                      KontrolaGosta+
                      ' and DATUM_ZAC = '+FormatSQLDate(Dat_zac)+
                      ' and DATUM_KON = '+FormatSQLDate(Dat_kon)+
                      ' and TIP_GOST_ID = '+IntToStr(TipGosta)+
                      ' and TIP_PROGRAM_ID = '+IntToStr(TipProgram)+
                      ' and DRZAVA_ID = '+IntToStr(Drzava)+
                      ' and nvl(REZERV_DOLOCILA.STATUS,'''+' '+''')<>'''+'S'+''''+
                      ' and REZERVACIJA_ID = '+IntToStr(PremikRezervacija), 'dbRecepc');

      if (not dmSQL1.Prazno) AND (dmSQL1.SQL.FieldByName('DOLOCILO_ID').AsInteger<>0) then begin

        Result := true;

        repeat
          NovoDolocilo := dmSQL1.SQL.FieldByName('DOLOCILO_ID').AsInteger;

          dmSQL.Query(KonvertSQL.Prevedi_SQL(
                      'select count(1) CNT from ( '+
                      'select VRSTA_STORITVE, STORITEV_ID, CENIK_AI, OBLIKA_STORITVE, KOLICINA '+
                      'from REZERV_STORITVE '+
                      ' where REZERVACIJA_ID = '+IntToStr(PremikRezervacija)+
                      '   and DOLOCILO_ID = '+IntToStr(PremikDolocilo)+
                      ' union all '+
                      'select VRSTA_STORITVE, STORITEV_ID, CENIK_AI, OBLIKA_STORITVE, KOLICINA '+
                      'from REZERV_STORITVE '+
                      ' where REZERVACIJA_ID = '+IntToStr(PremikRezervacija)+
                      '   and DOLOCILO_ID = '+IntToStr(NovoDolocilo)+
                      ') a '+
                      'group by VRSTA_STORITVE, STORITEV_ID, CENIK_AI, OBLIKA_STORITVE, KOLICINA '+
                      'having count(1) = 1'), 'dbRecepc');

          if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('CNT').AsInteger=1) then
            Result := false
          else
            Result := true;

          if not Result then
            dmSQL1.SQL.Next;

        until dmSQL1.SQL.EOF or Result;

      end;

      if not Result then begin

        dmSQL.Query('select Max(DOLOCILO_ID) as DOLOCILO_ID from REZERV_DOLOCILA '+
                    ' where REZERVACIJA_ID = '+IntToStr(PremikRezervacija), 'dbRecepc');
        if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('DOLOCILO_ID').AsInteger<>0) then
          NovoDolocilo := dmSQL.SQL.FieldByName('DOLOCILO_ID').AsInteger + 1
        else
          NovoDolocilo := PremikDolocilo + 1;
      end;

      dmSQL1.Free;
      dmSQL1:=Nil;
    end;

    procedure PopraviDolocilo;
    begin
      dmsql.exec('update REZERV_DOLOCILA set KOLIKO_SOB = KOLIKO_SOB + '+IntToStr(1)+
                                          ', KOLIKO_OSEB = KOLIKO_OSEB + '+IntToStr(KolikoOseb)+
                 ' where REZERV_DOLOCILA.DOLOCILO_ID = '+IntToStr(NovoDolocilo)+
                   ' and REZERV_DOLOCILA.REZERVACIJA_ID = '+IntToStr(PremikRezervacija), 'dbRecepc');

     dmsql.Exec(KonvertSQL.Prevedi_SQL(
                'update PRIJAVA_OBROKI set PRIJAVA_ID=PRIJAVA_ID+'+IntToStr(KolikoOseb)+
                                        ', KOLICINA_Z=decode(KOLICINA_Z,0,0,decode(sign(KOLICINA_Z+'+IntToStr(KolikoOseb)+'),1,KOLICINA_Z+'+IntToStr(KolikoOseb)+',0))'+
                                        ', KOLICINA_K=decode(KOLICINA_K,0,0,decode(sign(KOLICINA_K+'+IntToStr(KolikoOseb)+'),1,KOLICINA_K+'+IntToStr(KolikoOseb)+',0))'+
                                        ', KOLICINA_V=decode(KOLICINA_V,0,0,decode(sign(KOLICINA_V+'+IntToStr(KolikoOseb)+'),1,KOLICINA_V+'+IntToStr(KolikoOseb)+',0))'+
                ' where REZERVACIJA_ID='+IntToStr(PremikRezervacija)+
                  ' and DOLOCILO_ID='+IntToStr(NovoDolocilo)), 'dbRecepc');
    end;

    procedure VstaviDolocilo;
    begin
      dmsql.exec('INSERT INTO REZERV_DOLOCILA '+
                    '( REZERVACIJA_ID, DOLOCILO_ID, OBRAT_ID, DATUM_ZAC, DATUM_KON, '+
                    '  PARTNER_ID, POGODBA_ID, GOST_ID, NAZIV_OSEBA, ALI_ZASEDA_LEZ, VRSTA_PROSTORA, TIP_PROSTORA, '+
                    '  KOLIKO_SOB, KOLIKO_OSEB, KORISTI_OSEB, TIP_OBROK_P, TIP_OBROK_O, TIP_GOST_ID, POPUST_ID, '+
                    '  POPUST_PROC, POPUST_ZNES, POP_VALUTA_ID, AKONTACIJA, AKONT_VALUTA_ID, DATUM_AKONT, TIP_PLACILO_ID, '+
                    '  OSEBA_ID, OPOMBA, STATUS, SPOL, DATUM_UPDATE, TIP_PROGRAM_ID, DRZAVA_ID, OBROKI, OPOMBA_G, OPOMBA_Z, '+
                    '  URA_PRIHODA, DIETA, FLAMBE, KOLIKO_OTROK, TIP_PK_ID, OPOMBA2, NAC_OBR_TT, '+
                    '  STATUS_GOSTA ) '+
                    '( select REZERVACIJA_ID, '+IntToStr(NovoDolocilo)+', OBRAT_ID, DATUM_ZAC, DATUM_KON, '+
                    '         PARTNER_ID, POGODBA_ID, GOST_ID, NAZIV_OSEBA, ALI_ZASEDA_LEZ, VRSTA_PROSTORA, '+IntToStr(TipSobe)+', '+
                    '         '+IntToStr(1)+', '+IntToStr(KolikoOseb)+', '+IntToStr(0)+', TIP_OBROK_P, TIP_OBROK_O, TIP_GOST_ID, POPUST_ID, '+
                    '         POPUST_PROC, POPUST_ZNES, POP_VALUTA_ID, AKONTACIJA, AKONT_VALUTA_ID, DATUM_AKONT, TIP_PLACILO_ID, '+
                    '         OSEBA_ID, OPOMBA, STATUS, SPOL, DATUM_UPDATE, TIP_PROGRAM_ID, DRZAVA_ID, OBROKI, OPOMBA_G, OPOMBA_Z, '+
                    '         URA_PRIHODA, DIETA, FLAMBE, KOLIKO_OTROK, TIP_PK_ID, OPOMBA2, NAC_OBR_TT, STATUS_GOSTA '+
                    '  from REZERV_DOLOCILA '+
                    '  where REZERVACIJA_ID = '+IntToStr(PremikRezervacija)+
                    '    and DOLOCILO_ID = '+IntToStr(PremikDolocilo)+ ')', 'dbRecepc');

      dmsql.exec('INSERT INTO REZERV_STORITVE '+
                    '( REZERVACIJA_ID, DOLOCILO_ID, VRSTA_STORITVE, STORITEV_ID, '+
                    '  DATUM_UPDATE, POGODBA_ID, VALUTA_ID, AG_POPUST_ID, AG_POPUST_ODS, CENA, CENIK_AI, OBLIKA_STORITVE, '+
                    '  KOLICINA, PLACNIK, OBRAT_ID ) '+
                    '( SELECT REZERVACIJA_ID, '+IntToStr(NovoDolocilo)+', VRSTA_STORITVE, STORITEV_ID, '+
                    '         DATUM_UPDATE, POGODBA_ID, VALUTA_ID, AG_POPUST_ID, AG_POPUST_ODS, CENA, CENIK_AI, OBLIKA_STORITVE, '+
                    '         KOLICINA, PLACNIK, OBRAT_ID '+
                    '  FROM REZERV_STORITVE '+
                    '  where REZERVACIJA_ID = '+IntToStr(PremikRezervacija)+
                    '    and DOLOCILO_ID = '+IntToStr(PremikDolocilo)+ ')', 'dbRecepc');


     dmsql.Exec(KonvertSQL.Prevedi_SQL(
                'INSERT INTO PRIJAVA_OBROKI '+
                     '(OBRAT_ID, DATUM, PRIJAVA_ID, PROSTOR_ID, '+
                     ' KOLICINA_Z, KOLICINA_K, KOLICINA_V, '+
                     ' STORITEV_ID_Z, STORITEV_ID_K, STORITEV_ID_V, '+
                     ' DIETA, FLAMBE, DIETA_ID, REZERVACIJA_ID, DOLOCILO_ID) '+
                     '( select OBRAT_ID, DATUM, '+IntToStr(KolikoOseb)+', PROSTOR_ID, '+
                     ' decode(KOLICINA_Z,0,0,'+IntToStr(KolikoOseb)+'), '+
                     ' decode(KOLICINA_K,0,0,'+IntToStr(KolikoOseb)+'), '+
                     ' decode(KOLICINA_V,0,0,'+IntToStr(KolikoOseb)+'), '+
                     ' STORITEV_ID_Z, STORITEV_ID_K, STORITEV_ID_V, '+
                     ' DIETA, FLAMBE, DIETA_ID, REZERVACIJA_ID, '+IntToStr(NovoDolocilo)+
                    '  FROM PRIJAVA_OBROKI '+
                    '  where REZERVACIJA_ID = '+IntToStr(PremikRezervacija)+
                    '    and DOLOCILO_ID = '+IntToStr(PremikDolocilo)+ ')'), 'dbRecepc');
    end;

    procedure ZapisiKronologijo;
    begin
        dmKronologija.VpisiKronologijo(TekociObrat,AppGlob.Uporabnik,Now,
                         'PREMIK SOBE REZERVACIJE - REZ:'+
                         IntToStr(PremikRezervacija)+'/'+IntToStr(PremikDolocilo)+
                         ' - '  + ImeGosta +
                         ' iz sobe:'+ IntToStr(PremikSoba)+
                         ' v sobo:'+ IntToStr(Soba));
    end;

  begin
    try
      dmSQL.Query(KonvertSQL.Prevedi_SQL(
                  'select REZERV_DOLOCILA.OBRAT_ID,REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.DATUM_KON,'+
                         'REZERV_DOLOCILA.ALI_ZASEDA_LEZ,REZERV_DOLOCILA.SPOL,'+
                         'REZERV_DOLOCILA.TIP_GOST_ID,REZERV_DOLOCILA.TIP_PROGRAM_ID, REZERV_DOLOCILA.DRZAVA_ID,'+
                         'REZERV_DOLOCILA.KOLIKO_SOB,REZERV_DOLOCILA.KOLIKO_OSEB OSEB, '+
                         'REZERV_PROSTORI.KOLIKO_OSEB,REZERVACIJA.STATUS, REZERV_PROSTORI.NAZIV_OSEBA, '+
                         'REZERV_STORITVE.STORITEV_ID,REZERV_STORITVE.CENIK_AI '+
                  'from REZERV_DOLOCILA,REZERV_PROSTORI,REZERVACIJA, REZERV_STORITVE '+
                  'where REZERVACIJA.REZERVACIJA_ID = REZERV_PROSTORI.REZERVACIJA_ID '+
                   ' and nvl(REZERV_STORITVE.VRSTA_STORITVE,3) = 3 '+
                   ' and REZERV_DOLOCILA.REZERVACIJA_ID = REZERV_STORITVE.REZERVACIJA_ID(+) '+
                   ' and REZERV_DOLOCILA.DOLOCILO_ID = REZERV_STORITVE.DOLOCILO_ID(+) '+
                   ' and REZERV_DOLOCILA.REZERVACIJA_ID = REZERV_PROSTORI.REZERVACIJA_ID '+
                   ' and REZERV_DOLOCILA.DOLOCILO_ID = REZERV_PROSTORI.DOLOCILO_ID '+
                   ' and REZERV_PROSTORI.PROSTOR_ID = '+IntToStr(PremikSoba)+
                   ' and REZERV_PROSTORI.DOLOCILO_ID = '+IntToStr(PremikDolocilo)+
                   ' and REZERV_PROSTORI.REZERVACIJA_ID = '+IntToStr(PremikRezervacija)), 'dbRecepc');
      if not dmSQL.Prazno then begin
        Obrat := dmSQL.SQL.FieldByName('OBRAT_ID').AsInteger;
        Dat_zac := dmSQL.SQL.FieldByName('DATUM_ZAC').AsDateTime;
        Dat_kon := dmSQL.SQL.FieldByName('DATUM_KON').AsDateTime;
        TipGosta := dmSQL.SQL.FieldByName('TIP_GOST_ID').AsInteger;
        TipProgram := dmSQL.SQL.FieldByName('TIP_PROGRAM_ID').AsInteger;
        Drzava := dmSQL.SQL.FieldByName('DRZAVA_ID').AsInteger;
        S_id := dmSQL.SQL.FieldByName('STORITEV_ID').AsInteger;
        S_ai := dmSQL.SQL.FieldByName('CENIK_AI').AsInteger;
        ImeGosta := dmSQL.SQL.FieldByName('NAZIV_OSEBA').AsString;

        if dmSQL.SQL.FieldByName('ALI_ZASEDA_LEZ').AsString<>'D' then
          M_Z := $FF
        else if dmSQL.SQL.FieldByName('SPOL').AsString = 'M' then
          M_Z := 0
        else
          M_Z := 1;

        KolikoSob := dmSQL.SQL.FieldByName('KOLIKO_SOB').AsInteger;
        KolikoOseb := dmSQL.SQL.FieldByName('KOLIKO_OSEB').AsInteger;

        if (dmSQL.SQL.FieldByName('STATUS').AsString = 'P') OR (dmSQL.SQL.FieldByName('STATUS').AsString = 'A') then begin
          KolikoR_S := 0;
          KolikoP_S := 1;
          KolikoR_O := 0;
          KolikoP_O := dmSQL.SQL.FieldByName('KOLIKO_OSEB').AsInteger;
        end
        else begin
          KolikoR_S := 1;
          KolikoP_S := 0;
          KolikoR_O := dmSQL.SQL.FieldByName('KOLIKO_OSEB').AsInteger;
          KolikoP_O := 0;
        end;

        if pozor then
          OK := Invert_Prosto(TekociObrat,0,TipSobe,Soba, Dat_zac, Dat_kon,
                              1, { operacija zasedanja }
                              1, { koliko oseb - probamo samo za eno }
                              M_Z, Napaka, Prosto_L)
        else
          OK := true;

        if OK then begin

//----------------------

          if (PremikTipSobe <> TipSobe) then begin

            if (KolikoSob > 1) then begin

              if (dmSQL.SQL.FieldByName('OSEB').AsInteger - dmSQL.SQL.FieldByName('KOLIKO_OSEB').AsInteger) <
                 (dmSQL.SQL.FieldByName('KOLIKO_SOB').AsInteger-1) then
                K_oseb := dmSQL.SQL.FieldByName('KOLIKO_SOB').AsInteger-1
              else
                K_oseb := dmSQL.SQL.FieldByName('OSEB').AsInteger - KolikoOseb;

              dmsql.exec('update REZERV_DOLOCILA set KOLIKO_SOB = KOLIKO_SOB - '+IntToStr(1)+
                                                  ', KOLIKO_OSEB = '+IntToStr(K_oseb)+
                         ' where REZERV_DOLOCILA.DOLOCILO_ID = '+IntToStr(PremikDolocilo)+
                           ' and REZERV_DOLOCILA.REZERVACIJA_ID = '+IntToStr(PremikRezervacija), 'dbRecepc');

              dmsql.Exec(KonvertSQL.Prevedi_SQL(
                         'update PRIJAVA_OBROKI set PRIJAVA_ID=PRIJAVA_ID+'+IntToStr(-KolikoOseb)+
                                                 ', KOLICINA_Z=decode(KOLICINA_Z,0,0,decode(sign(KOLICINA_Z+'+IntToStr(-KolikoOseb)+'),1,KOLICINA_Z+'+IntToStr(-KolikoOseb)+',0))'+
                                                 ', KOLICINA_K=decode(KOLICINA_K,0,0,decode(sign(KOLICINA_K+'+IntToStr(-KolikoOseb)+'),1,KOLICINA_K+'+IntToStr(-KolikoOseb)+',0))'+
                                                 ', KOLICINA_V=decode(KOLICINA_V,0,0,decode(sign(KOLICINA_V+'+IntToStr(-KolikoOseb)+'),1,KOLICINA_V+'+IntToStr(-KolikoOseb)+',0))'+
                         ' where REZERVACIJA_ID='+IntToStr(PremikRezervacija)+
                           ' and DOLOCILO_ID='+IntToStr(PremikDolocilo)), 'dbRecepc');

              if ObstajaDolocilo then
                PopraviDolocilo
              else
                VstaviDolocilo;

              dmsql.exec('update REZERV_PROSTORI set TIP_PROSTOR_ID = '+IntToStr(TipSobe)+
                                                   ',PROSTOR_ID = '+IntToStr(Soba)+
                                                   ',DOLOCILO_ID = '+IntToStr(NovoDolocilo)+
                         'where REZERV_PROSTORI.PROSTOR_ID = '+IntToStr(PremikSoba)+
                         ' and REZERV_PROSTORI.DOLOCILO_ID = '+IntToStr(PremikDolocilo)+
                         ' and REZERV_PROSTORI.REZERVACIJA_ID = '+IntToStr(PremikRezervacija), 'dbRecepc');
            end
            else begin

              if ObstajaDolocilo then begin
                PopraviDolocilo;

                dmsql.exec('delete REZERV_DOLOCILA '+
                           ' where REZERV_DOLOCILA.DOLOCILO_ID = '+IntToStr(PremikDolocilo)+
                             ' and REZERV_DOLOCILA.REZERVACIJA_ID = '+IntToStr(PremikRezervacija), 'dbRecepc');

                dmsql.exec('delete REZERV_STORITVE '+
                           ' where REZERV_STORITVE.DOLOCILO_ID = '+IntToStr(PremikDolocilo)+
                             ' and REZERV_STORITVE.REZERVACIJA_ID = '+IntToStr(PremikRezervacija), 'dbRecepc');

                dmsql.Exec('delete PRIJAVA_OBROKI '+
                           ' where REZERVACIJA_ID='+IntToStr(PremikRezervacija)+
                             ' and DOLOCILO_ID='+IntToStr(PremikDolocilo), 'dbRecepc');

                dmsql.exec('update REZERV_PROSTORI set TIP_PROSTOR_ID = '+IntToStr(TipSobe)+
                                                     ',PROSTOR_ID = '+IntToStr(Soba)+
                                                     ',DOLOCILO_ID = '+IntToStr(NovoDolocilo)+
                           'where REZERV_PROSTORI.PROSTOR_ID = '+IntToStr(PremikSoba)+
                           ' and REZERV_PROSTORI.DOLOCILO_ID = '+IntToStr(PremikDolocilo)+
                           ' and REZERV_PROSTORI.REZERVACIJA_ID = '+IntToStr(PremikRezervacija), 'dbRecepc');
              end
              else begin
                dmsql.exec('update REZERV_PROSTORI set TIP_PROSTOR_ID = '+IntToStr(TipSobe)+
                                                     ',PROSTOR_ID = '+IntToStr(Soba)+
                           'where REZERV_PROSTORI.PROSTOR_ID = '+IntToStr(PremikSoba)+
                           ' and REZERV_PROSTORI.DOLOCILO_ID = '+IntToStr(PremikDolocilo)+
                           ' and REZERV_PROSTORI.REZERVACIJA_ID = '+IntToStr(PremikRezervacija), 'dbRecepc');

                dmsql.exec('update REZERV_DOLOCILA set TIP_PROSTORA = '+IntToStr(TipSobe)+
                           'where REZERV_DOLOCILA.DOLOCILO_ID = '+IntToStr(PremikDolocilo)+
                           ' and REZERV_DOLOCILA.REZERVACIJA_ID = '+IntToStr(PremikRezervacija), 'dbRecepc');
              end;
            end;


            Invert_Zasedi(TekociObrat,0,PremikTipSobe,PremikSoba, Dat_zac, Dat_kon,
                          0, { operacija od odzasedanja }
                          KolikoR_O,KolikoP_O,
                          M_Z);
            Invert_Zasedi(TekociObrat,0,PremikTipSobe,0, Dat_zac, Dat_kon,
                          0, { operacija od odzasedanja }
                          KolikoR_S,KolikoP_S,
                          M_Z);
            Invert_Zasedi(TekociObrat,0,TipSobe,0, Dat_zac, Dat_kon,
                          1, { operacija zasedanja }
                          KolikoR_S,KolikoP_S,
                          M_Z);
            Invert_Zasedi(TekociObrat,0,TipSobe,Soba, Dat_zac, Dat_kon,
                          1, { operacija zasedanja }
                          KolikoR_O,KolikoP_O,
                          M_Z);
            ZapisiKronologijo;
          end

//----------------------

(*          if (PremikTipSobe <> TipSobe) AND (KolikoSob > 1) then begin

            if (dmSQL.SQL.FieldByName('OSEB').AsInteger - dmSQL.SQL.FieldByName('KOLIKO_OSEB').AsInteger) <
               (dmSQL.SQL.FieldByName('KOLIKO_SOB').AsInteger-1) then
              K_oseb := dmSQL.SQL.FieldByName('KOLIKO_SOB').AsInteger-1
            else
              K_oseb := dmSQL.SQL.FieldByName('OSEB').AsInteger - KolikoOseb;

            dmsql.exec('update REZERV_DOLOCILA set KOLIKO_SOB = KOLIKO_SOB - '+IntToStr(1)+
                                                ', KOLIKO_OSEB = '+IntToStr(K_oseb)+
                       ' where REZERV_DOLOCILA.DOLOCILO_ID = '+IntToStr(PremikDolocilo)+
                         ' and REZERV_DOLOCILA.REZERVACIJA_ID = '+IntToStr(PremikRezervacija), 'dbRecepc');

            if S_id <> 0 then
              dmSQL.Query(KonvertSQL.Prevedi_SQL(
                          'select REZERV_DOLOCILA.DOLOCILO_ID from REZERV_DOLOCILA, REZERV_STORITVE '+
                          ' where REZERV_STORITVE.STORITEV_ID = '+IntToStr(S_id)+
                            ' and REZERV_STORITVE.CENIK_AI = '+IntToStr(S_ai)+
                            ' and nvl(REZERV_STORITVE.VRSTA_STORITVE,3) = 3 '+
                            ' and REZERV_DOLOCILA.REZERVACIJA_ID = REZERV_STORITVE.REZERVACIJA_ID '+
                            ' and REZERV_DOLOCILA.DOLOCILO_ID = REZERV_STORITVE.DOLOCILO_ID '+
                            ' and REZERV_DOLOCILA.TIP_PROSTORA = '+IntToStr(TipSobe)+
                            ' and REZERV_DOLOCILA.OBRAT_ID = '+IntToStr(Obrat)+
                            ' and REZERV_DOLOCILA.DATUM_ZAC = '+FormatSQLDate(Dat_zac)+
                            ' and REZERV_DOLOCILA.DATUM_KON = '+FormatSQLDate(Dat_kon)+
                            ' and REZERV_DOLOCILA.TIP_GOST_ID = '+IntToStr(TipGosta)+
                            ' and nvl(REZERV_DOLOCILA.STATUS,'''+' '+''')<>'''+'S'+''''+
                            ' and REZERV_DOLOCILA.REZERVACIJA_ID = '+IntToStr(PremikRezervacija)), 'dbRecepc')
            else
              dmSQL.Query('select DOLOCILO_ID from REZERV_DOLOCILA '+
                          ' where TIP_PROSTORA = '+IntToStr(TipSobe)+
                            ' and OBRAT_ID = '+IntToStr(Obrat)+
                            ' and DATUM_ZAC = '+FormatSQLDate(Dat_zac)+
                            ' and DATUM_KON = '+FormatSQLDate(Dat_kon)+
                            ' and TIP_GOST_ID = '+IntToStr(TipGosta)+
                            ' and nvl(REZERV_DOLOCILA.STATUS,'''+' '+''')<>'''+'S'+''''+
                            ' and REZERVACIJA_ID = '+IntToStr(PremikRezervacija), 'dbRecepc');

            if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('DOLOCILO_ID').AsInteger<>0) then begin

              NovoDolocilo := dmSQL.SQL.FieldByName('DOLOCILO_ID').AsInteger;

              dmsql.exec('update REZERV_DOLOCILA set KOLIKO_SOB = KOLIKO_SOB + '+IntToStr(1)+
                                                  ', KOLIKO_OSEB = KOLIKO_OSEB + '+IntToStr(KolikoOseb)+
                         ' where REZERV_DOLOCILA.DOLOCILO_ID = '+IntToStr(NovoDolocilo)+
                           ' and REZERV_DOLOCILA.REZERVACIJA_ID = '+IntToStr(PremikRezervacija), 'dbRecepc');
            end
            else begin
              dmSQL.Query('select Max(DOLOCILO_ID) as DOLOCILO_ID from REZERV_DOLOCILA '+
                          ' where REZERVACIJA_ID = '+IntToStr(PremikRezervacija), 'dbRecepc');
              if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('DOLOCILO_ID').AsInteger<>0) then
                NovoDolocilo := dmSQL.SQL.FieldByName('DOLOCILO_ID').AsInteger + 1
              else
                NovoDolocilo := PremikDolocilo + 1;


              dmsql.exec('INSERT INTO REZERV_DOLOCILA '+
                            '( REZERVACIJA_ID, DOLOCILO_ID, OBRAT_ID, DATUM_ZAC, DATUM_KON, '+
                            '  PARTNER_ID, POGODBA_ID, GOST_ID, NAZIV_OSEBA, ALI_ZASEDA_LEZ, VRSTA_PROSTORA, TIP_PROSTORA, '+
                            '  KOLIKO_SOB, KOLIKO_OSEB, KORISTI_OSEB, TIP_OBROK_P, TIP_OBROK_O, TIP_GOST_ID, POPUST_ID, '+
                            '  POPUST_PROC, POPUST_ZNES, POP_VALUTA_ID, AKONTACIJA, AKONT_VALUTA_ID, DATUM_AKONT, TIP_PLACILO_ID, '+
                            '  OSEBA_ID, OPOMBA, STATUS, SPOL, DATUM_UPDATE, TIP_PROGRAM_ID, DRZAVA_ID, OBROKI, OPOMBA_G, OPOMBA_Z, '+
                            '  URA_PRIHODA, DIETA, FLAMBE, KOLIKO_OTROK, TIP_PK_ID, OPOMBA2, NAC_OBR_TT, '+
                            '  STATUS_GOSTA ) '+
                            '( select REZERVACIJA_ID, '+IntToStr(NovoDolocilo)+', OBRAT_ID, DATUM_ZAC, DATUM_KON, '+
                            '         PARTNER_ID, POGODBA_ID, GOST_ID, NAZIV_OSEBA, ALI_ZASEDA_LEZ, VRSTA_PROSTORA, '+IntToStr(TipSobe)+', '+
                            '         '+IntToStr(1)+', '+IntToStr(KolikoOseb)+', '+IntToStr(0)+', TIP_OBROK_P, TIP_OBROK_O, TIP_GOST_ID, POPUST_ID, '+
                            '         POPUST_PROC, POPUST_ZNES, POP_VALUTA_ID, AKONTACIJA, AKONT_VALUTA_ID, DATUM_AKONT, TIP_PLACILO_ID, '+
                            '         OSEBA_ID, OPOMBA, STATUS, SPOL, DATUM_UPDATE, TIP_PROGRAM_ID, DRZAVA_ID, OBROKI, OPOMBA_G, OPOMBA_Z, '+
                            '         URA_PRIHODA, DIETA, FLAMBE, KOLIKO_OTROK, TIP_PK_ID, OPOMBA2, NAC_OBR_TT, STATUS_GOSTA '+
                            '  from REZERV_DOLOCILA '+
                            '  where REZERVACIJA_ID = '+IntToStr(PremikRezervacija)+
                            '    and DOLOCILO_ID = '+IntToStr(PremikDolocilo)+ ')', 'dbRecepc');

              dmsql.exec('INSERT INTO REZERV_STORITVE '+
                            '( REZERVACIJA_ID, DOLOCILO_ID, VRSTA_STORITVE, STORITEV_ID, '+
                            '  DATUM_UPDATE, POGODBA_ID, VALUTA_ID, AG_POPUST_ID, AG_POPUST_ODS, CENA, CENIK_AI, OBLIKA_STORITVE, '+
                            '  KOLICINA, PLACNIK, OBRAT_ID ) '+
                            '( SELECT REZERVACIJA_ID, '+IntToStr(NovoDolocilo)+', VRSTA_STORITVE, STORITEV_ID, '+
                            '         DATUM_UPDATE, POGODBA_ID, VALUTA_ID, AG_POPUST_ID, AG_POPUST_ODS, CENA, CENIK_AI, OBLIKA_STORITVE, '+
                            '         KOLICINA, PLACNIK, OBRAT_ID '+
                            '  FROM REZERV_STORITVE '+
                            '  where REZERVACIJA_ID = '+IntToStr(PremikRezervacija)+
                            '    and DOLOCILO_ID = '+IntToStr(PremikDolocilo)+ ')', 'dbRecepc');

            end;

            dmsql.exec('update REZERV_PROSTORI set TIP_PROSTOR_ID = '+IntToStr(TipSobe)+
                                                 ',PROSTOR_ID = '+IntToStr(Soba)+
                                                 ',DOLOCILO_ID = '+IntToStr(NovoDolocilo)+
                       'where REZERV_PROSTORI.PROSTOR_ID = '+IntToStr(PremikSoba)+
                       ' and REZERV_PROSTORI.DOLOCILO_ID = '+IntToStr(PremikDolocilo)+
                       ' and REZERV_PROSTORI.REZERVACIJA_ID = '+IntToStr(PremikRezervacija), 'dbRecepc');

            Invert_Zasedi(TekociObrat,0,PremikTipSobe,PremikSoba, Dat_zac, Dat_kon,
                          0, { operacija od odzasedanja }
                          KolikoR_O,KolikoP_O,
                          M_Z);
            Invert_Zasedi(TekociObrat,0,PremikTipSobe,0, Dat_zac, Dat_kon,
                          0, { operacija od odzasedanja }
                          KolikoR_S,KolikoP_S,
                          M_Z);
            Invert_Zasedi(TekociObrat,0,TipSobe,0, Dat_zac, Dat_kon,
                          1, { operacija zasedanja }
                          KolikoR_S,KolikoP_S,
                          M_Z);
            Invert_Zasedi(TekociObrat,0,TipSobe,Soba, Dat_zac, Dat_kon,
                          1, { operacija zasedanja }
                          KolikoR_O,KolikoP_O,
                          M_Z);

          end
          else if PremikTipSobe <> TipSobe then begin
            dmsql.exec('update REZERV_PROSTORI set TIP_PROSTOR_ID = '+IntToStr(TipSobe)+
                                                 ',PROSTOR_ID = '+IntToStr(Soba)+
                       'where REZERV_PROSTORI.PROSTOR_ID = '+IntToStr(PremikSoba)+
                       ' and REZERV_PROSTORI.DOLOCILO_ID = '+IntToStr(PremikDolocilo)+
                       ' and REZERV_PROSTORI.REZERVACIJA_ID = '+IntToStr(PremikRezervacija), 'dbRecepc');

            dmsql.exec('update REZERV_DOLOCILA set TIP_PROSTORA = '+IntToStr(TipSobe)+
                       'where REZERV_DOLOCILA.DOLOCILO_ID = '+IntToStr(PremikDolocilo)+
                       ' and REZERV_DOLOCILA.REZERVACIJA_ID = '+IntToStr(PremikRezervacija), 'dbRecepc');

            Invert_Zasedi(TekociObrat,0,PremikTipSobe,PremikSoba, Dat_zac, Dat_kon,
                          0, { operacija od odzasedanja }
                          KolikoR_O,KolikoP_O,
                          M_Z);
            Invert_Zasedi(TekociObrat,0,PremikTipSobe,0, Dat_zac, Dat_kon,
                          0, { operacija od odzasedanja }
                          KolikoR_S,KolikoP_S,
                          M_Z);
            Invert_Zasedi(TekociObrat,0,TipSobe,0, Dat_zac, Dat_kon,
                          1, { operacija zasedanja }
                          KolikoR_S,KolikoP_S,
                          M_Z);
            Invert_Zasedi(TekociObrat,0,TipSobe,Soba, Dat_zac, Dat_kon,
                          1, { operacija zasedanja }
                          KolikoR_O,KolikoP_O,
                          M_Z);
          end  *)
          else begin
            dmsql.exec('update REZERV_PROSTORI set TIP_PROSTOR_ID = '+IntToStr(TipSobe)+
                                                 ',PROSTOR_ID = '+IntToStr(Soba)+
                       'where REZERV_PROSTORI.PROSTOR_ID = '+IntToStr(PremikSoba)+
                       ' and REZERV_PROSTORI.DOLOCILO_ID = '+IntToStr(PremikDolocilo)+
                       ' and REZERV_PROSTORI.REZERVACIJA_ID = '+IntToStr(PremikRezervacija), 'dbRecepc');

            Invert_Zasedi(TekociObrat,0,PremikTipSobe,PremikSoba, Dat_zac, Dat_kon,
                          0, { operacija od odzasedanja }
                          KolikoR_O,KolikoP_O,
                          M_Z);
            Invert_Zasedi(TekociObrat,0,TipSobe,Soba, Dat_zac, Dat_kon,
                          1, { operacija zasedanja }
                          KolikoR_O,KolikoP_O,
                          M_Z);
            ZapisiKronologijo;
          end;
        end
        else begin
          if Prevedi_prm then
            Tekst := PrevedenTekst('Sobe ')+IntToStr(Soba)+PrevedenTekst(' nije moguèe rezervisati !')
          else
            Tekst := PrevedenTekst('Sobe ')+IntToStr(Soba)+PrevedenTekst(' ni možno rezervirati !');
          MessageDlg(Tekst,mtError,[mbOk],0);
        end;



      end
      else
        MessageDlg(PrevedenTekst('Napaka v postopku'),mtError,[mbOk],0);

    except
      MessageDlg(PrevedenTekst('Napaka v postopku'),mtError,[mbOk],0);
    end;
  end;

  function PreveriInZapisiPremik(Rez,Dol,
                                  TS1,S1, TS2,S2,
                                  X1,X2, Y1,Y2, Ynew : integer) : boolean;
  var
    I : integer;
    TipSobe,Soba,StatusSobe,P_id,R_id,D_id : integer;
    Datum : TDateTime;
    naziv:string;
    Xr1,Xr2,Yr1,Yr2 : integer;
    OK : boolean;
  begin
    I := X1;

    SeznamPremik.Add(Pointer(TElPremik.Create(Rez,Dol, TS1,S1, TS2,S2)));

    OK := false;
    repeat
      while (I <= X2) AND (TPodatkiCelice(mreza.Objects[I,Ynew]).status in [0,4,5,14,15,17,19,8,21,23,25]) do
        Inc(I);

      if (I <= X2) AND (not (TPodatkiCelice(mreza.Objects[I,Ynew]).status in [2,3,12,13,16,18,22,24,26])) then begin
        Result := false;
        Exit;
      end;


      if (I <= X2) AND (TPodatkiCelice(mreza.Objects[I,Ynew]).status <> 0 {fizièna}) then begin

        VrniPodatkeInDimenzCelice(I,Ynew , Datum,TipSobe,Soba,StatusSobe,P_id,R_id,D_id,naziv, Xr1,Xr2,Yr1,Yr2);

        if (Xr1 <= X2) AND (Xr2 <= X2) then begin
          SeznamPremik.Add(Pointer(TElPremik.Create(R_id,D_id, TipSobe,Soba, TS1,S1)));
          I := Xr2+1;
        end
        else begin
          Result := PreveriInZapisiPremik(R_id,D_id, TipSobe,Soba, TS1,S1,
                                          X2+1,Xr2,Yr1,Yr2, Y1);
          Exit;
        end;

      end
      else
        OK := true;

    until OK OR (I > X2);

    Result := true;
  end;

  procedure PripraviSeznam;
  var
    Ynew : integer;
  begin
    SeznamPremik := TList.Create;

    Ynew := ARow;

    VseOK := PreveriInZapisiPremik(PremikRezervacija,PremikDolocilo,
                                   PremikTipSobe,PremikSoba,
                                   TipSobe,Soba,
                                   PremikX1,PremikX2, PremikY1,PremikY2, ARow);

  end;

  procedure PremakniIzSeznama;
  var
    I : Integer;
  begin
    pozor := false;

    for I:=SeznamPremik.Count-1 downto 0 do
      with TElPremik(SeznamPremik.Items[I]) do begin
        PremikRezervacija := Rezervacija;
        PremikDolocilo := Dolocilo;
        PremikTipSobe := TipSobe1;
        PremikSoba := Soba1;

        TipSobe := TipSobe2;
        Soba := Soba2;

        PremakniSoboDolocila;
      end;

    pozor := true;
    OsveziPlahto(false);
  end;

  procedure PobrisiSeznam;
  var
    I : Integer;
  begin
    if assigned(SeznamPremik) then //andrej
    begin
      for I:=0 to SeznamPremik.Count-1 do
        TElPremik(SeznamPremik.Items[I]).Free;
      SeznamPremik.Free;
      SeznamPremik:=NIL;
    end;
  end;


var
  Dat : TDateTime;
  T,S,StatS,P,R,D,
  Xr1,Xr2,Yr1,Yr2 : integer;
  N : string;
begin
  //èe je nov naèin, in sender ni NIL, pomeni da je funkcijo sprožila miška,
  //zato se funkcija ne izvede, da se ne bi izvedla dvakrat
  if (false {PlahtaMreza_prm}) then
  if DraggingON then
  begin
    screen.Cursor:=crArrow;
    MrezaCustomDragEnd(false);//mora bit false v tej funkciji!
  end;

  Timer1.Enabled := false;
  if Button = mbLeft then begin
    Mreza.MouseToCell(X,Y, ACol, ARow);
    if (ACol>0) AND (ARow>=FixRow) then begin

      Mreza.row:=ARow;
      Mreza.col:=ACol;


      VrniPodatkeCelice(ACol,ARow , Datum,TipSobe,Soba,StatusSobe,P_id,R_id,D_id,Naziv);

      if Premik AND (PremikSoba <> Soba) then begin

        if (PremikSoba <> Soba) AND (PremikStatus = 20) then begin
          if Prevedi_prm then
            Tekst := PrevedenTekst('Soba ')+IntToStr(PremikSoba)+PrevedenTekst(' je fiksirana. Pomera nije dozvoljena !')
          else
            Tekst := PrevedenTekst('Soba ')+IntToStr(PremikSoba)+PrevedenTekst(' je fiksirana.  Premik ni dovoljen !');
          MessageDlg(Tekst,mtError,[mbOk],0);
          Exit;
        end;


        pozor := true;

        VrniPodatkeInDimenzCelice(PremikX1,ARow , Dat,T,S,StatS,P,R,D,N, Xr1,Xr2,Yr1,Yr2);

        VseOK := (false {PlahtaMreza_prm}) AND
                 ((StatS in [0, 4,5,14,15,17,19,8,21,23,25]) OR
                  ( (StatS in [2,3,12,13,16,18,20,22,24,26]) AND (Xr1 >= PremikX1) ) );

        if VseOK then
          PripraviSeznam;

        if VseOK then begin
          if PremikTipSobe <> TipSobe then begin
            if Prevedi_prm then
              Tekst := PrevedenTekst('Potvrdi promjeno rezervirane sobe!')+#13#13+
                       PrevedenTekst('Tip ')+IntToStr(PremikTipSobe)+' / '+NazivTipaSobe(PremikTipSobe)+' ==> '+
                                             IntToStr(TipSobe)+      ' / '+NazivTipaSobe(TipSobe)
            else
              Tekst := PrevedenTekst('Potrdi premik rezervirane sobe!')+#13#13+
                       PrevedenTekst('Tip ')+IntToStr(PremikTipSobe)+' / '+NazivTipaSobe(PremikTipSobe)+' ==> '+
                                             IntToStr(TipSobe)+      ' / '+NazivTipaSobe(TipSobe);
          end
          else begin
            if Prevedi_prm then
              Tekst := PrevedenTekst('Potvrdi promjeno rezervirane sobe!')
            else
              Tekst := PrevedenTekst('Potrdi premik rezervirane sobe!');
          end;

          if MessageDlg(Tekst,mtConfirmation,[mbYes,mbNo],0)=mrYes then
            PremakniIzSeznama;
        end

        else begin
          if PremikTipSobe <> TipSobe then begin
       //   dmSQL.Query('select count(1) as cnt from REZERV_PROSTORI '+
        {    dmSQL.Query('select KOLIKO_SOB as CNT from REZERV_DOLOCILA '+
                        'where DOLOCILO_ID = '+IntToStr(PremikDolocilo)+
                         ' and REZERVACIJA_ID = '+IntToStr(PremikRezervacija), 'dbRecepc');
            if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('CNT').AsInteger >= 1) then begin }

              if (false {PlahtaMreza_prm}) then begin
                if Prevedi_prm then
                  Tekst := PrevedenTekst('SOBA NIJE SLOBODNA') +#13#13#13+
                           PrevedenTekst('Pomera rezervacije ')+IntToStr(PremikRezervacija)+' / '+IntToStr(PremikDolocilo)+
                           '  - ' + Trim(PremikNaziv)+#13#13+
                           PrevedenTekst('Tip ')+IntToStr(PremikTipSobe)+' / '+NazivTipaSobe(PremikTipSobe)+' ==> '+
                                  IntToStr(TipSobe)+      ' / '+NazivTipaSobe(TipSobe)+#13#13+
                           PrevedenTekst('Soba ')+IntToStr(PremikSoba)+' ==> '+IntToStr(Soba)+#13#13#13+
                           PrevedenTekst('Potvrdi promjeno rezervacije!')
                else
                  Tekst := PrevedenTekst('SOBA NI PROSTA') +#13#13#13+
                           PrevedenTekst('Premik rezervacije ')+IntToStr(PremikRezervacija)+' / '+IntToStr(PremikDolocilo)+
                           '  - ' + Trim(PremikNaziv)+#13#13+
                           PrevedenTekst('Tip ')+IntToStr(PremikTipSobe)+' / '+NazivTipaSobe(PremikTipSobe)+' ==> '+
                                  IntToStr(TipSobe)+      ' / '+NazivTipaSobe(TipSobe)+#13#13+
                           PrevedenTekst('Soba ')+IntToStr(PremikSoba)+' ==> '+IntToStr(Soba)+#13#13#13+
                           PrevedenTekst('Potrdi spremembo rezervacije!');
              end
              else begin
                if Prevedi_prm then
                  Tekst := PrevedenTekst('Pomera rezervacije ')+IntToStr(PremikRezervacija)+' / '+IntToStr(PremikDolocilo)+
                           '  - ' + Trim(PremikNaziv)+#13#13+
                           PrevedenTekst('Tip ')+IntToStr(PremikTipSobe)+' / '+NazivTipaSobe(PremikTipSobe)+' ==> '+
                                  IntToStr(TipSobe)+      ' / '+NazivTipaSobe(TipSobe)+#13#13+
                           PrevedenTekst('Soba ')+IntToStr(PremikSoba)+' ==> '+IntToStr(Soba)+#13#13#13+
                           PrevedenTekst('Potvrdi promjeno rezervacije!')
                else
                  Tekst := PrevedenTekst('Premik rezervacije ')+IntToStr(PremikRezervacija)+' / '+IntToStr(PremikDolocilo)+
                           '  - ' + Trim(PremikNaziv)+#13#13+
                           PrevedenTekst('Tip ')+IntToStr(PremikTipSobe)+' / '+NazivTipaSobe(PremikTipSobe)+' ==> '+
                                  IntToStr(TipSobe)+      ' / '+NazivTipaSobe(TipSobe)+#13#13+
                           PrevedenTekst('Soba ')+IntToStr(PremikSoba)+' ==> '+IntToStr(Soba)+#13#13#13+
                           PrevedenTekst('Potrdi spremembo rezervacije!');
              end;

              if MessageDlg(Tekst,mtConfirmation,[mbYes,mbNo],0)=mrYes then begin
                PremakniSoboDolocila;
                OsveziPlahto(false);
              end;

         {   end
            else begin
              if Prevedi_prm then
                Tekst := 'Pomera rezervacije nije moguèa!'#13#13+ //, jer se menja tip prostora!'#13#13+
                         'Promjeno pravimo preko sadržaja rezervacije.'
              else
                Tekst := 'Premik rezervacije ni možen!'#13#13+  //zaradi spremembe tipa prostora!'#13#13+
                         'Spremembo naredimo preko vsebine rezervacije.';

              MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
            end;  }
          end
          else if PremikSoba <> Soba then begin
            if (false {PlahtaMreza_prm}) then begin
              if Prevedi_prm then
                Tekst := PrevedenTekst('SOBA NIJE SLOBODNA') +#13#13#13+
                         PrevedenTekst('Pomera rezervacije ')+IntToStr(PremikRezervacija)+' / '+IntToStr(PremikDolocilo)+
                         '  - ' + Trim(PremikNaziv)+#13#13+
                         PrevedenTekst('Soba ')+IntToStr(PremikSoba)+' ==> '+IntToStr(Soba)+#13#13#13+
                         PrevedenTekst('Potvrdi promjeno rezervacije!')
              else
                Tekst := PrevedenTekst('SOBA NI PROSTA') +#13#13#13+
                         PrevedenTekst('Premik rezervacije ')+IntToStr(PremikRezervacija)+' / '+IntToStr(PremikDolocilo)+
                         '  - ' + Trim(PremikNaziv)+#13#13+
                         PrevedenTekst('Soba ')+IntToStr(PremikSoba)+' ==> '+IntToStr(Soba)+#13#13#13+
                         PrevedenTekst('Potrdi spremembo rezervacije!');
            end
            else begin
              if Prevedi_prm then
                Tekst := PrevedenTekst('Pomera rezervacije ')+IntToStr(PremikRezervacija)+' / '+IntToStr(PremikDolocilo)+
                         '  - ' + Trim(PremikNaziv)+#13#13+
                         PrevedenTekst('Soba ')+IntToStr(PremikSoba)+' ==> '+IntToStr(Soba)+#13#13#13+
                         PrevedenTekst('Potvrdi promjeno rezervacije!')
              else
                Tekst := PrevedenTekst('Premik rezervacije ')+IntToStr(PremikRezervacija)+' / '+IntToStr(PremikDolocilo)+
                         '  - ' + Trim(PremikNaziv)+#13#13+
                         PrevedenTekst('Soba ')+IntToStr(PremikSoba)+' ==> '+IntToStr(Soba)+#13#13#13+
                         PrevedenTekst('Potrdi spremembo rezervacije!');
            end;

            if MessageDlg(Tekst,mtConfirmation,[mbYes,mbNo],0)=mrYes then begin
              PremakniSoboDolocila;
              OsveziPlahto(false);
            end;
          end;
        end;


        if (false {PlahtaMreza_prm}) then
          PobrisiSeznam;

      end
      else
        Premik := false;
    end;
  end;
  Timer1.Enabled := true;

  if (false {PlahtaMreza_prm}) then
  if DraggingON AND Premik then
  begin
    dragging:=False;
//    mreza.refresh;
  end;

//Mreza.refresh
end;

{----------------------------------------------------------------------}
procedure TdlgPlahta_kred.NovaPrijava(soba : Integer);
begin
  if Panel6.Visible then begin
    Timer1.Enabled := false;
    IzbranaSoba:=soba;
    IzbranaRez:=0;
    IzbranKart_ai:=0;
    IzbranGost_id:=0;
    dlgPrijave.NovaPrijava:=True;
    if DanasnjiObracunOK(TekociObrat) then
      DlgPrijave.dodajanje;

    OsveziPlahto(false);
  end;

  activecontrol:=mreza;
end;

procedure TdlgPlahta_kred.NovaPrijavaRezerv(soba,rezerv,doloc : Integer; naziv : string);
begin
  if Panel6.Visible then begin
    Timer1.Enabled := false;
    IzbranaSoba := soba;
    IzbranaRez := rezerv;
    IzbranaRez_dol := doloc;
    IzbranKart_ai:=0;
    IzbranGost_id:=0;
    IzbraniNazivGosta := naziv;

    dlgPrijave.NovaPrijava:=True;
    if DanasnjiObracunOK(TekociObrat) then
      DlgPrijave.dodajanje;

    OsveziPlahto(false);
  end;
  activecontrol:=mreza;
end;

procedure TdlgPlahta_kred.NovaDirektRezerv(tip : Integer; Dat : TDateTime);
begin
  Timer1.Enabled := false;

  if PlahtaDirektRez_prm then
    Rezervacije.DirektnaRezervacija(TekociObrat,tip,Dat,Dat+1)
  else
    Rezervacije.PocasnaRezervacija(TekociObrat);

  OsveziPlahto(false);
  activecontrol:=mreza;
end;

procedure TdlgPlahta_kred.NovaDirektHitraRezerv(tip : Integer; Dat : TDateTime);
begin
  Timer1.Enabled := false;

  if PlahtaDirektRez_prm then
    Rezervacije.DirektnaRezervacijaHitra(TekociObrat,tip,Dat,Dat+1)
  else
    Rezervacije.HitraRezervacija(TekociObrat);

  OsveziPlahto(false);
  activecontrol:=mreza;
end;

procedure TdlgPlahta_kred.NovaPocasnaRezerv;
begin
  Timer1.Enabled := false;
  Rezervacije.PocasnaRezervacija(TekociObrat);

  OsveziPlahto(false);
  activecontrol:=mreza;
end;

procedure TdlgPlahta_kred.NovaHitraRezerv;
begin
  Timer1.Enabled := false;
  Rezervacije.HitraRezervacija(TekociObrat);

  OsveziPlahto(false);
  activecontrol:=mreza;
end;

procedure TdlgPlahta_kred.VsebinaRezervac(R_id : LongInt);
begin
  Timer1.Enabled := false;
  Rezervacije.VsebinaRezervacije(R_id);

  OsveziPlahto(false);
  activecontrol:=mreza;
end;

procedure TdlgPlahta_kred.VsebinaDolocila(R_id,D_id : LongInt);
begin
  Timer1.Enabled := false;
  if D_id<>0 then
    Rezervacije.VsebinaRez_Dolocila(R_id,D_id)
  else
    Rezervacije.VsebinaRezervacije(R_id);

  OsveziPlahto(false);
  activecontrol:=mreza;
end;

procedure TdlgPlahta_kred.Premestitev(soba : Integer);
var
  st_gosta : double;
  PrijavaId:integer;
  naziv,naslov,kraj,rojen,opomba:string;
begin
  IzbranaSoba:=soba;
  if ListaGostovSobe(TekociObrat,Soba,st_gosta,naziv,naslov,kraj,rojen,opomba,TekocaPrijava) then begin
    Timer1.Enabled := false;
    dlgPrijave.NovaPrijava:=False;
    if DanasnjiObracunOK(TekociObrat) then
      DlgPrijave.Spreminjanje;

    OsveziPlahto(false);
  end;

  activecontrol:=mreza;
end;

procedure TdlgPlahta_kred.SelitevMedObrati(soba : Integer);
var
  st_gosta : double;
  PrijavaId:integer;
  naziv,naslov,kraj,rojen,opomba:string;
begin
  IzbranaSoba:=soba;
  if ListaGostovSobe(TekociObrat,Soba,st_gosta,naziv,naslov,kraj,rojen,opomba,TekocaPrijava) then begin
    Timer1.Enabled := false;

    dmPrijave.tblPrijave.Close;
    dmPrijave.tblPrijave.Open;

    dlgSelitevObrata.ShowModal;

    OsveziPlahto(false);
  end;

  activecontrol:=mreza;
end;

procedure TdlgPlahta_kred.PonovnaPrijave(soba : Integer);
var
  st_gosta : double;
  PrijavaId:integer;
  naziv,naslov,kraj,rojen,opomba:string;
begin
  IzbranaSoba:=soba;
  if ListaGostovSobePonovnaP(TekociObrat,soba,st_gosta,naziv,naslov,kraj,rojen,opomba,TekocaPrijava) then begin
    Timer1.Enabled := false;

    dlgPrijave.NovaPrijava:=False;
    IzbranaSoba:=-9;
    IzbranaRez:=0;
    IzbranKart_ai:=0;
    IzbranGost_id:=0;

    if DanasnjiObracunOK(TekociObrat) then
      DlgPrijave.Spreminjanje;

    OsveziPlahto(false);
  end;

  activecontrol:=mreza;
end;

procedure TdlgPlahta_kred.DodatneStoritve(soba : Integer);
var
  st_gosta : double;
  PrijavaId:integer;
  naziv,naslov,kraj,rojen,opomba:string;
begin
  if ListaGostovSobe(TekociObrat,Soba,st_gosta,naziv,naslov,kraj,rojen,opomba,TekocaPrijava) then begin
    Timer1.Enabled := false;
    TekocaValuta:=VodilnaValuta_prm;
    DatumCenika := DatumAktualnegaCenika(TekociObrat);
    dlgPrijave.NovaPrijava:=False;

    try
      if DlgDodatneStoritve = nil then begin
         DlgDodatneStoritve:=TDlgDodatneStoritve.create(self);
         Prevedi_formo(11, DlgDodatneStoritve);
      end;
      if DlgDodajStoritev = nil then begin
         DlgDodajStoritev:=TDlgDodajStoritev.create(self);
         Prevedi_formo(11, DlgDodajStoritev);
      end;

      DlgDodatneStoritve.IzpisDodatnih:=True;
      DlgDodatneStoritve.Showmodal;
    finally
      DlgDodatneStoritve.Free;
      DlgDodatneStoritve:=Nil;
      DlgDodajStoritev.Free;
      DlgDodajStoritev:=Nil;
    end;
    Timer1.Enabled := true;
  end;
end;

procedure TdlgPlahta_kred.Obroki(soba : Integer);
var
  st_gosta : double;
  PrijavaId:integer;
  naziv,naslov,kraj,rojen,opomba:string;
begin
  if ListaGostovSobe(TekociObrat,Soba,st_gosta,naziv,naslov,kraj,rojen,opomba,TekocaPrijava) then begin
    Timer1.Enabled := false;

    dmPrijave.tblPrijave.Close;
    dmPrijave.tblPrijave.Open;
    TekocaValuta:=VodilnaValuta_prm;
    DatumCenika  := DatumAktualnegaCenika(TekociObrat);

    try
      if DlgObroki = nil then begin
         DlgObroki:=TDlgObroki.create(self);
         Prevedi_formo(11, DlgObroki);
      end;

      DlgObroki.Showmodal;
    finally
      DlgObroki.Free;
      DlgObroki:=Nil;
    end;
    Timer1.Enabled := true;
  end;
end;



procedure TdlgPlahta_kred.Prijavanovegagosta1Click(Sender: TObject);
var TipSobe,Soba,StatusSobe,P_id,R_id,D_id : integer;
    Datum : TDateTime;
    naziv:string;
begin
  VrniPodatkeCelice(mreza.col,mreza.row , Datum,TipSobe,Soba,StatusSobe,P_id,R_id,D_id,naziv);

  if StatusSobe <> 99 then begin
    if (Datum = Date) AND (StatusSobe > 1) then
      NovaPrijavaRezerv(Soba,R_id,D_id,naziv)
    else
      NovaPrijava(Soba);
  end;
end;

procedure TdlgPlahta_kred.Ohranitevprijave1Click(Sender: TObject);
begin
  NovaPrijava(-99999);
end;

procedure TdlgPlahta_kred.Prijavaprekorezervacije1Click(Sender: TObject);
begin
  Timer1.Enabled := false;
  try
    if frmSeznamRez = nil then begin
      frmSeznamRez:=TfrmSeznamRez.create(self);
      Prevedi_formo(11, frmSeznamRez);
    end;

    frmSeznamRez.ObdelajSeznamRezervacij;

  finally
    frmSeznamRez.Free;
    frmSeznamRez:=Nil;
  end;

  OsveziPlahto(false);
  activecontrol:=mreza;
end;

procedure TdlgPlahta_kred.Premestitevgosta1Click(Sender: TObject);
var TipSobe,Soba,StatusSobe,P_id,R_id,D_id : integer;
    Datum : TDateTime;
    naziv:string;
begin
  VrniPodatkeCelice(mreza.col,mreza.row , Datum,TipSobe,Soba,StatusSobe,P_id,R_id,D_id,naziv);

  if (Soba<>0) AND (StatusSobe=1) then
    Premestitev(Soba);
end;

procedure TdlgPlahta_kred.Dodatnestoritve1Click(Sender: TObject);
var TipSobe,Soba,StatusSobe,P_id,R_id,D_id : integer;
    Datum : TDateTime;
    naziv:string;
begin
  VrniPodatkeCelice(mreza.col,mreza.row , Datum,TipSobe,Soba,StatusSobe,P_id,R_id,D_id,naziv);

  if (Soba<>0) AND (StatusSobe=1) then
    DodatneStoritve(Soba);
end;

procedure TdlgPlahta_kred.Obroki1Click(Sender: TObject);
var TipSobe,Soba,StatusSobe,P_id,R_id,D_id : integer;
    Datum : TDateTime;
    naziv:string;
begin
  VrniPodatkeCelice(mreza.col,mreza.row , Datum,TipSobe,Soba,StatusSobe,P_id,R_id,D_id,naziv);

  if (Soba<>0) AND (StatusSobe=1) then
    Obroki(Soba);
end;

procedure TdlgPlahta_kred.Novarezervacije1Click(Sender: TObject);
var TipSobe,Soba,StatusSobe,P_id,R_id,D_id : integer;
    Datum : TDateTime;
    naziv:string;
begin
  VrniPodatkeCelice(mreza.col,mreza.row , Datum,TipSobe,Soba,StatusSobe,P_id,R_id,D_id,naziv);

  if (Datum >= Date) AND (Soba>0) AND ((StatusSobe=0) OR (StatusSobe=98)) then
    NovaDirektRezerv(TipSobe,Datum)
  else
    NovaPocasnaRezerv;
end;

procedure TdlgPlahta_kred.Hitrarezervacija1Click(Sender: TObject);
var TipSobe,Soba,StatusSobe,P_id,R_id,D_id : integer;
    Datum : TDateTime;
    naziv:string;
begin
  VrniPodatkeCelice(mreza.col,mreza.row , Datum,TipSobe,Soba,StatusSobe,P_id,R_id,D_id,naziv);

  if (Datum >= Date) AND (Soba>0) AND ((StatusSobe=0) OR (StatusSobe=98)) then
    NovaDirektHitraRezerv(TipSobe,Datum)
  else
    NovaHitraRezerv;
end;

procedure TdlgPlahta_kred.Seznamrezervacij1Click(Sender: TObject);
begin
  Timer1.Enabled := false;
  Rezervacije.SeznamRezervacij(TekociObrat);

  OsveziPlahto(false);
  activecontrol:=mreza;
end;

procedure TdlgPlahta_kred.btnPrihodiSkupinClick(Sender: TObject);
begin
  Timer1.Enabled := false;
  try
    if frmRezerv_kreditor = nil then begin
      frmRezerv_kreditor:=TfrmRezerv_kreditor.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmRezerv_kreditor');
      Prevedi_formo(19, frmRezerv_kreditor);
    end;

    frmRezerv_kreditor.ObdelajRezervacijeKreditorjev;
  finally
    frmRezerv_kreditor.Free;
    frmRezerv_kreditor:=Nil;
  end;

  Screen.Cursor := crArrow;
  activecontrol:=mreza;
  Timer1.Enabled := true;
end;

procedure TdlgPlahta_kred.Odjavagostovsobe1Click(Sender: TObject);
var TipSobe,Soba,StatusSobe,P_id,R_id,D_id : integer;
    Datum : TDateTime;
    naziv:string;
begin
  VrniPodatkeCelice(mreza.col,mreza.row , Datum,TipSobe,Soba,StatusSobe,P_id,R_id,D_id,naziv);

  if (Soba<>0) AND (StatusSobe=1) then begin
    Timer1.Enabled := false;
    frmOdjava.DirektnaOdjavaSobe(soba,0);

    OsveziPlahto(false);
    activecontrol:=mreza;
  end;
end;

procedure TdlgPlahta_kred.btnProstiClick(Sender: TObject);
var TipSobe,Soba,StatusSobe,P_id,R_id,D_id : integer;
    Datum : TDateTime;
    naziv:string;
begin
  VrniPodatkeCelice(mreza.col,mreza.row , Datum,TipSobe,Soba,StatusSobe,P_id,R_id,D_id,naziv);

  if (Soba<>0) {AND (StatusSobe=1)} then begin
    Timer1.Enabled := false;
    frmOdjava.DirektniProstiSobe(soba,0);

    OsveziPlahto(false);
    activecontrol:=mreza;
  end;
end;

procedure TdlgPlahta_kred.Posameznestoritveposobi1Click(Sender: TObject);
var TipSobe,Soba,StatusSobe,P_id,R_id,D_id : integer;
    Datum : TDateTime;
    naziv:string;
begin
  VrniPodatkeCelice(mreza.col,mreza.row , Datum,TipSobe,Soba,StatusSobe,P_id,R_id,D_id,naziv);

  if (Soba<>0) AND (StatusSobe=1) then begin
    Timer1.Enabled := false;
    frmOdjava.DirektnoPosameznaStorSobe(soba,0);

    OsveziPlahto(false);
    activecontrol:=mreza;
  end;
end;

procedure TdlgPlahta_kred.Deljeniraunposobi1Click(Sender: TObject);
var TipSobe,Soba,StatusSobe,P_id,R_id,D_id : integer;
    Datum : TDateTime;
    naziv:string;
begin
  VrniPodatkeCelice(mreza.col,mreza.row , Datum,TipSobe,Soba,StatusSobe,P_id,R_id,D_id,naziv);

  if (Soba<>0) AND (StatusSobe=1) then begin
    Timer1.Enabled := false;
    frmOdjava.DirektnoDeljeniSobe(soba,0);

    OsveziPlahto(false);
    activecontrol:=mreza;
  end;
end;

procedure TdlgPlahta_kred.Modulodjava1Click(Sender: TObject);
begin
  Timer1.Enabled := false;
  frmOdjava.ShowModal;
  OsveziPlahto(false);
  activecontrol:=mreza;
end;

procedure TdlgPlahta_kred.Zasedenostpotipihprostorov1Click(Sender: TObject);
var TipSobe,Soba,StatusSobe,P_id,R_id,D_id : integer;
    Datum : TDateTime;
    naziv:string;
begin
  Timer1.Enabled := false;
  VrniPodatkeCelice(mreza.col,mreza.row , Datum,TipSobe,Soba,StatusSobe,P_id,R_id,D_id,naziv);
  try
    if frmZasedTipi = nil then begin
      frmZasedTipi:=TfrmZasedTipi.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmZasedTipi');
      Prevedi_formo(16, frmZasedTipi);
    end;

    frmZasedTipi.ObdelajZasedenostTipov(Datum);
  finally
    frmZasedTipi.Free;
    frmZasedTipi:=Nil;
  end;

  Screen.Cursor := crArrow;
  activecontrol:=mreza;
  Timer1.Enabled := true;
end;

procedure TdlgPlahta_kred.Gibanjezasedenosti1Click(Sender: TObject);
begin
  Timer1.Enabled := false;
  try
    if frmGibanjeZased = nil then begin
      frmGibanjeZased:=TfrmGibanjeZased.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmGibanjeZased');
      Prevedi_formo(16, frmGibanjeZased);
    end;

    frmGibanjeZased.ObdelajGibanjeZasedenosti;
  finally
    frmGibanjeZased.Free;
    frmGibanjeZased:=Nil;
  end;

  Screen.Cursor := crArrow;
  activecontrol:=mreza;
  Timer1.Enabled := true;
end;

procedure TdlgPlahta_kred.Listaprostihsob1Click(Sender: TObject);
begin
  Timer1.Enabled := false;
  try
    if frmProsteSobe = nil then begin
      frmProsteSobe:=TfrmProsteSobe.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmProsteSobe');
      Prevedi_formo(16, frmProsteSobe);
    end;

    frmProsteSobe.ObdelajListoProstihSob;
  finally
    frmProsteSobe.Free;
    frmProsteSobe:=Nil;
  end;

  Screen.Cursor := crArrow;
  activecontrol:=mreza;
  Timer1.Enabled := true;
end;

procedure TdlgPlahta_kred.Seznamgostov1Click(Sender: TObject);
begin
  Timer1.Enabled := false;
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

  Screen.Cursor := crArrow;
  activecontrol:=mreza;
  Timer1.Enabled := true;
end;

procedure TdlgPlahta_kred.Saldogostovvodhodu1Click(Sender: TObject);
begin
  Timer1.Enabled := false;
  try
    if frmOdhodiSaldo = nil then begin
      frmOdhodiSaldo:=TfrmOdhodiSaldo.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmOdhodiSaldo');
      Prevedi_formo(16, frmOdhodiSaldo);
    end;

    frmOdhodiSaldo.ObdelajOdhodeInSaldo;
  finally
    frmOdhodiSaldo.Free;
    frmOdhodiSaldo:=Nil;
  end;

  Screen.Cursor := crArrow;
  activecontrol:=mreza;
  Timer1.Enabled := true;
end;

procedure TdlgPlahta_kred.Prispeligostje1Click(Sender: TObject);
begin
  Timer1.Enabled := false;
  try
    if frmListaPrispeli = nil then begin
      frmListaPrispeli:=TfrmListaPrispeli.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmListaPrispeli');
      Prevedi_formo(16, frmListaPrispeli);
    end;

    frmListaPrispeli.ObdelajListoPrispelih;
  finally
    frmListaPrispeli.Free;
    frmListaPrispeli:=Nil;
  end;

  Screen.Cursor := crArrow;
  activecontrol:=mreza;
  Timer1.Enabled := true;
end;

procedure TdlgPlahta_kred.Listaprihodov1Click(Sender: TObject);
begin
  Timer1.Enabled := false;
  try
    if frmListaRezerv = nil then begin
      frmListaRezerv:=TfrmListaRezerv.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmListaRezerv');
      Prevedi_formo(16, frmListaRezerv);
    end;

    frmListaRezerv.ObdelajListoRezervacij;
  finally
    frmListaRezerv.Free;
    frmListaRezerv:=Nil;
  end;

  Screen.Cursor := crArrow;
  activecontrol:=mreza;
  Timer1.Enabled := true;
end;

procedure TdlgPlahta_kred.Statusgostov1Click(Sender: TObject);
begin
  Timer1.Enabled := false;
  try
    if frmStatusiGostov = nil then begin
      frmStatusiGostov:=TfrmStatusiGostov.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmStatusiGostov');
      Prevedi_formo(16, frmStatusiGostov);
    end;

    frmStatusiGostov.ObdelajStatuseGostov;
  finally
    frmStatusiGostov.Free;
    frmStatusiGostov:=Nil;
  end;

  Screen.Cursor := crArrow;
  activecontrol:=mreza;
  Timer1.Enabled := true;
end;

procedure TdlgPlahta_kred.btnStatuSobeClick(Sender: TObject);
var TipSobe,Soba,StatusSobe,P_id,R_id,D_id : integer;
    Datum : TDateTime;
    naziv:string;
begin
  Timer1.Enabled := false;
  VrniPodatkeCelice(mreza.col,mreza.row , Datum,TipSobe,Soba,StatusSobe,P_id,R_id,D_id,naziv);

  if (Soba<>0) then begin

    try
      if dlgStatSobe = nil then begin
        dlgStatSobe:=TdlgStatSobe.create(self);
        Prevedi_formo(18, dlgStatSobe);
      end;

      if dlgStatSobe.ObdelajStatusSobe(TekociObrat,Soba) then
        PostaviPlahto(true);
    finally
      dlgStatSobe.Free;
      dlgStatSobe:=Nil;
    end;
  end;

  activecontrol:=mreza;
  Timer1.Enabled := true;
end;


procedure TdlgPlahta_kred.PovdariOznaceneKoordinate(Col, Row: Integer);

  procedure OznaciSelKoordinato(C, R : Integer; Povdari : boolean);
  var S : string;
      RectK: TRect;
  begin
    S := mreza.Cells[C, R];

    with mreza do
      with Canvas do begin

        if (R=0) AND (DayOfWeek(Integer(mreza.Objects[C,0])) = 1) then
          Brush.Color := clWhite {clGreen}
        else
          Brush.Color := clBtnFace; {clSilver;}
        Canvas.Font.Name := 'MS Sans Serif';

        Canvas.Font.Color := clBlack;
        if Povdari then
          Canvas.Font.Style := [fsBold]
        else
          Canvas.Font.Style := [];

        RectK := CellRect(C, R);
        FillRect(Rect(RectK.Left+2, RectK.Top+2, RectK.Right-2, RectK.Bottom-2));
        ExtTextOut(Canvas.Handle, RectK.Left + 2, RectK.Top + 2, ETO_CLIPPED{ or
          ETO_OPAQUE}, @RectK, PChar(S), Length(S), nil);
      end;
  end;

begin
  if (ColPrev>0) OR (RowPrev>=FixRow) then begin
    OznaciSelKoordinato(ColPrev,0,false);
    OznaciSelKoordinato(0,RowPrev,false);
  end;

  OznaciSelKoordinato(Col,0,true);
  OznaciSelKoordinato(0,Row,true);

  ColPrev := Col;
  RowPrev := Row;
end;

procedure TdlgPlahta_kred.MrezaSelectCell(Sender: TObject; Col, Row: Integer;
  var CanSelect: Boolean);

 { procedure OznaciSelKoordinato(C, R : Integer; Povdari : boolean);
  var S : string;
      RectK: TRect;
  begin
    S := (Sender as TStringGrid).Cells[C, R];

    with Sender as TStringGrid do
      with Canvas do begin
        Brush.Color := clSilver;
        Canvas.Font.Name := 'MS Sans Serif';

        if Povdari then
          Canvas.Font.Style := [fsBold]
        else
          Canvas.Font.Style := [];

        RectK := CellRect(C, R);
        FillRect(Rect(RectK.Left+2, RectK.Top+2, RectK.Right-2, RectK.Bottom-2));
        ExtTextOut(Canvas.Handle, RectK.Left + 2, RectK.Top + 2, ETO_CLIPPED,
                   @RectK, PChar(S), Length(S), nil);
      end;
  end; }

begin
  if not (false {PlahtaMreza_prm}) then
    PovdariOznaceneKoordinate(Col, Row);


  PodariTabMeseci(Col);

 { if (ColPrev<>0) OR (RowPrev<>0) then begin
    OznaciSelKoordinato(ColPrev,0,false);
    OznaciSelKoordinato(0,RowPrev,false);
  end;

  OznaciSelKoordinato(Col,0,true);
  OznaciSelKoordinato(0,Row,true);

  ColPrev := Col;
  RowPrev := Row; }
end;

procedure TdlgPlahta_kred.Selitevmedobrati1Click(Sender: TObject);
var TipSobe,Soba,StatusSobe,P_id,R_id,D_id : integer;
    Datum : TDateTime;
    naziv:string;
begin
  VrniPodatkeCelice(mreza.col,mreza.row , Datum,TipSobe,Soba,StatusSobe,P_id,R_id,D_id,naziv);

  if (Soba<>0) AND (StatusSobe=1) then
    SelitevMedObrati(Soba);
end;

procedure TdlgPlahta_kred.Ponovnaprijavagosta1Click(Sender: TObject);
var TipSobe,Soba,StatusSobe,P_id,R_id,D_id : integer;
    Datum : TDateTime;
    naziv:string;
begin
  VrniPodatkeCelice(mreza.col,mreza.row , Datum,TipSobe,Soba,StatusSobe,P_id,R_id,D_id,naziv);

  if (Soba<>0) then
    PonovnaPrijave(Soba);
end;

procedure TdlgPlahta_kred.FormCreate(Sender: TObject);
begin

  if (false {PlahtaMreza_prm}) then
  begin
    HintEditBox:=TRichEdit.Create(Mreza);
    HintEditBox.OnMouseMove:=tebHintMouseOver;
    HintEditBox.OnChange:=tebHintChange;
    HintTimer:=TTimer.Create(Application);
    HintTimer.OnTimer:=tTimerHintOnTimer;

    HintLabel:=TLabel.Create(Mreza);
    HintLabel.font:=HintEditBox.font;
    HintLabel.font.style:=HintLabel.font.style-[fsBold];
    HintTimer.Enabled:=false;
    HintTimer.Interval:=700;//koliko èasa preden se prikaže
  end;


  Panel16.Visible := PlahtaNavig_prm;
  Panel17.Visible := PlahtaNavig_prm;



  if MsSQL then begin
    sqlRezervacije.SQL.Text := sqlRez_MsSQL.SQL.Text;
    sqlZakup.SQL.Text := sqlZak_MsSQL.SQL.Text;
  end;

 { if (Recepcija_prm='PALACE') then
    rgSort.ItemIndex := 0
  else
    rgSort.ItemIndex := 1; }

  Timer1.Enabled := false;
  Timer1.Interval := TimerP_prm;

  if (false {PlahtaMreza_prm}) then begin
    Mreza.Options := [goFixedVertLine,goFixedHorzLine,goHorzLine,goVertLine];
//    Mreza.GridLineWidth := 1;
    Mreza.DefaultColWidth := 32;
  end;

  btnRez_prod.Visible := (false {PlahtaMreza_prm});

  PoKategorijah := 0;

  ShowPrijave := true;
  ShowRezerv := true;
  ShowRezervF := true;
  ShowZakup := ObdelajZakup_prm AND ZakupChecked_prm;
  ShowBlok := true;
  ShowNeupor := true;
  ShowOnlySkup := false;
  ShowBarve := true;

  if (Copy(Application.Title,1,11) = 'Rezervacije') AND PlahtaProdaja_prm then begin
    btnRez_prod.Down := true;

    PoKategorijah := 1;
    if PlahtaRowHeight<>0 then
      mreza.DefaultRowHeight := PlahtaRowHeight;
    if PlahtaColWidth<>0 then
      mreza.DefaultColWidth := PlahtaColWidth;
    ShowPrijave := true;
    ShowRezerv := true;
    ShowRezervF := false;
    ShowZakup := ObdelajZakup_prm AND ZakupChecked_prm;
    ShowBlok := false;
    ShowNeupor := false;
    ShowOnlySkup := false;
    ShowBarve := false;

    if Recepcija_prm='BLED_GHT' then begin
      if ShowBarve then
        DlgBarveTabela.SkupinaTabela:=1
      else
        DlgBarveTabela.SkupinaTabela:=11;
      DlgBarveTabela.RefreshBarve;
    end;

  end;
end;

procedure TdlgPlahta_kred.rgSortClick(Sender: TObject);
begin
  PostaviPlahto(true);
end;

procedure TdlgPlahta_kred.btnBlokClick(Sender: TObject);
begin
  Timer1.Enabled := false;
  try
    if frmBlokirane = nil then begin
      frmBlokirane:=TfrmBlokirane.create(self);
      Prevedi_formo(16, frmBlokirane);
    end;
    if frmDodajBlokirano = nil then begin
      frmDodajBlokirano:=TfrmDodajBlokirano.create(self);
      Prevedi_formo(16, frmDodajBlokirano);
    end;

    frmBlokirane.Prikaz;
  finally
    frmBlokirane.Free;
    frmBlokirane:=Nil;
    frmDodajBlokirano.Free;
    frmDodajBlokirano:=Nil;
  end;

  OsveziPlahto(false);
  activecontrol:=mreza;
  Timer1.Enabled := true;
end;

procedure TdlgPlahta_kred.cbLeziscaClick(Sender: TObject);
begin
  if not InitFrm then
    PostaviPlahto(true);
end;

procedure TdlgPlahta_kred.cbZakupClick(Sender: TObject);
begin
  if not InitFrm then begin
    ShowZakup := cbZakup.Checked;
    PostaviPlahto(true);
  end;
end;

procedure TdlgPlahta_kred.sqlZakupSobeCalcFields(DataSet: TDataSet);
var
  DatOpcije : TDateTime;
begin
  DatOpcije := Date + sqlZakupSobeOPCIJA.AsInteger;
  if sqlZakupSobeDATUM_OD.AsDateTime > DatOpcije then
    sqlZakupSobe['DatumOpcije'] := sqlZakupSobeDATUM_OD.AsDateTime
  else
    sqlZakupSobe['DatumOpcije'] := DatOpcije;
end;

procedure TdlgPlahta_kred.btnTiskajClick(Sender: TObject);
begin
  Timer1.Enabled := false;
  try
    if FrmIzpisPlahta = nil then begin
      FrmIzpisPlahta:=TFrmIzpisPlahta.create(self);
    end;

    FrmIzpisPlahta.IzpisiPlahto;
  finally
    FrmIzpisPlahta.Free;
    FrmIzpisPlahta:=Nil;
  end;
  Timer1.Enabled := true;
end;

procedure TdlgPlahta_kred.btnRazporediClick(Sender: TObject);
(*var
  TipSobe,Soba,StatusSobe,P_id,R_id,D_id : integer;
  Datum : TDateTime;
  naziv:string;
  X,Y : integer;

  procedure PostaviFizicnoSoboRezervaciji(Rez,Dol,Stat,Soba : integer);
  var
    KolikoR,KolikoP : LongInt;
    Zac,Kon:TDateTime;
    Koliko,M_Z:Integer;
  begin
            sqlSobeRezervacije.Insert;
            sqlSobeRezervacije.FieldByName('REZERVACIJA_ID').AsFloat := tblDolocilaREZERVACIJA_ID.AsFloat;
            sqlSobeRezervacije['DOLOCILO_ID'] := tblDolocilaDOLOCILO_ID.AsInteger;
            sqlSobeRezervacije['PROSTOR_ID']   := Prostor;
            if tblDolocilaKOLIKO_SOB.AsInteger = 1 then
              sqlSobeRezervacije['KOLIKO_OSEB']  := tblDolocilaKOLIKO_OSEB.AsInteger
            else
              sqlSobeRezervacije['KOLIKO_OSEB']  := dmTipiProstorov.KapacitetaSobe(tblDolocilaVRSTA_PROSTORA.AsInteger,tblDolocilaTIP_PROSTORA.AsInteger);
            sqlSobeRezervacije['VRSTA_PROSTORA']  := tblDolocilaVRSTA_PROSTORA.AsInteger;
            sqlSobeRezervacije['TIP_PROSTOR_ID']  := tblDolocilaTIP_PROSTORA.AsInteger;
            sqlSobeRezervacije['KORISTI_OSEB'] := 0;

            if (tblDolocilaPARTNER_ID.asinteger=0) OR
               ((tblDolocilaPARTNER_ID.asinteger<>0) AND
                (tblDolocilaNAZIV_OSEBA.AsString<>edNazivPartnerja.Text)) then begin
              sqlSobeRezervacije['NAZIV_OSEBA'] := tblDolocilaNAZIV_OSEBA.AsString;

              if tblDolocilaGOST_ID.AsInteger <> 0 then
                sqlSobeRezervacije['GOST_ID'] := tblDolocilaGOST_ID.AsInteger;
            end;

      dmGlaveRezervacij.DolociKoliko(Koliko,KolikoR,KolikoP);
      Invert_Zasedi(tblDolocilaOBRAT_ID.AsInteger,
                    sqlSobeRezervacijeVRSTA_PROSTORA.AsInteger,
                    sqlSobeRezervacijeTIP_PROSTOR_ID.AsInteger,
                    sqlSobeRezervacijePROSTOR_ID.AsInteger, { stevilka sobe }
                    Zac,
                    Kon,
                    1, { operacija zasedanja }
                    KolikoR,KolikoP,
                    M_Z);

  end; *)

begin
(*  Datum := Date;
  VrniPodatkeCelice(mreza.col,mreza.row , Datum,TipSobe,Soba,StatusSobe,P_id,R_id,D_id,naziv);

      for Y:= 1 to mreza.rowcount-1 do
        for X:= 2 to 2 do begin

          if StatusSobe in [4,5] then
            PostaviFizicnoSoboRezervaciji(R_id,D_id,StatusSobe,Soba);

        end;
  *)
end;

procedure TdlgPlahta_kred.btnZasedenostSobeClick(Sender: TObject);
begin
  frmZasedenostSobe.Show;
end;

procedure TdlgPlahta_kred.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
var
  I : integer;
begin
  try
    if frmZasedenostSobe.Visible then
      frmZasedenostSobe.Close;
  except
  end;
  Timer1.Enabled := false;

  try
    if assigned(SeznamPrebukiran) then begin
      SeznamPrebukiran.Clear;
      SeznamPrebukiran.Free;
      SeznamPrebukiran:=NIL;
    end;
  except
  end;
end;

procedure TdlgPlahta_kred.Timer1Timer(Sender: TObject);
begin
  OsveziPlahto(false);
end;

procedure TdlgPlahta_kred.MrezaTopLeftChanged(Sender: TObject);
begin
//Igor  if (false {PlahtaMreza_prm}) then
  if (false {PlahtaMreza_prm}) AND MrezaRepaint_prm then
    mreza.Repaint;
end;

procedure TdlgPlahta_kred.MrezaClick(Sender: TObject);
var
  lPodatki:TPodatkiCelice;
  C,R,liCode,I,J,liZapis:integer;

begin
try
  if not (false {PlahtaMreza_prm}) then Exit;

  DraggingPaused:=true;
  Dragging:=False;
  ti_SteviloObjektov:=0;
  C:=Mreza.Col;
  R:=Mreza.Row;

//  DragObjektiV:=VarArrayCreate([0, 1], varVariant);  //andrej..dragging

  if (c>=Mreza.FixedCols) and (r>=Mreza.FixedRows) then
    if DraggingON AND NOT DraggingPaused then begin  //zapomni si vse objekte z grida za isti event
      try
        DragPodatki:=TPodatkiCelice(Mreza.Objects[c,r]);
        if DragPodatki.yZac=0 then
        begin
          Dragging:=False;
          DraggingPaused:=true;
          exit;
        end;

        ti_SteviloObjektov:=MaxSteviloObjektov;
        lPodatki:=DragPodatki;

        for liZapis:=0 to MaxSteviloObjektov-1 do
        begin
          DragObjekti[lizapis][0]:=-1;
          DragObjekti[lizapis][1]:=-1;
          DragObjekti[lizapis][2]:=-1;
          DragObjekti[lizapis][2]:=-1;
        end;

        lizapis:=0;//ker gre samo za en objekt
        DragObjekti[lizapis][0]:=lPodatki.xZac;
        DragObjekti[lizapis][1]:=lPodatki.xKon;
        DragObjekti[lizapis][2]:=lPodatki.yZac;
        DragObjekti[lizapis][3]:=lPodatki.yKon;
      finally
        DragPoint:=point(c,r);
      end;


     //malo zamudna funkcija..gre preko celega grida in poišèe objekte ki ustrezajo pogoju
(*
     liZapis:=-1;
     ti_SteviloObjektov:=0;
//     VarArrayRedim(DragObjektiV,ti_SteviloObjektov);

           DragObjekti[lizapis][0]:=lPodatki.xZac;
           DragObjekti[lizapis][1]:=lPodatki.xKon;
           DragObjekti[lizapis][2]:=lPodatki.yZac;
           DragObjekti[lizapis][3]:=lPodatki.yKon;
*)
(*
     for i:=Mreza.FixedCols to Mreza.ColCount-1 do
     for j:=Mreza.FixedRows to Mreza.Rowcount-1 do
     begin
       lPodatki:=TPodatkiCelice(Mreza.Objects[i,j]);
       if lPodatki<>NIL then
       try
         if lPodatki.Rezervacija=DragPodatki.Rezervacija then
         begin
           inc(liZapis);
           inc(ti_SteviloObjektov);
//           VarArrayRedim(DragObjektiV,ti_SteviloObjektov+1);
//           DragObjektiV[liZapis]:=VarArrayOf([lPodatki.xZac,lPodatki.xKon,lPodatki.yZac,lPodatki.yKon]);
           //setlength(DragObjekti,length(DragObjekti)+1);
           DragObjekti[lizapis][0]:=lPodatki.xZac;
           DragObjekti[lizapis][1]:=lPodatki.xKon;
           DragObjekti[lizapis][2]:=lPodatki.yZac;
           DragObjekti[lizapis][3]:=lPodatki.yKon;
         end;
         //DragPointOLD:=point(c,r);
         DragPoint:=point(c,r);
       except
         on e:exception do
           Application.ShowException(E);
       end;
     end;//for i,j
*)
    end
    else begin
      DragPodatki:=NIL;
      DragPoint:=point(-1,-1);
    end;


    Mreza.refresh;
except
  on e:exception do if GExceptionShow then Application.ShowException(e);
end;
end;


procedure TdlgPlahta_kred.fwDraggingOn(pb: boolean);//andrej
begin
  if not (false {PlahtaMreza_prm}) then Exit;

  if not tb_DraggingON then
  begin
    Mreza.EndDrag(false);
    DragPodatki:=NIL;
  end;
  tb_DraggingON:=pb;
end;

Procedure TdlgPlahta_kred.MrezaCustomDragEnd( pbPoslji:boolean );
var
  x,y:Integer;
Begin
  if not (false {PlahtaMreza_prm}) then Exit;

  x:=DragPoint.x;
  y:=DragPoint.y;

  try

    if (not Dragging) or (not DraggingON) OR (DraggingPaused) then exit;

    if pbPoslji then
      MrezaMouseUp(NIL, mbLeft,[],x,y); //treba je poslati nil

    screen.Cursor:=crArrow;
    Dragging:=False;
    DraggingPaused:=true;
    DragPodatki:=NIL;
    DragPoint:=point(-1,-1);
  except
    on e:exception do if GExceptionShow then Application.ShowException(e);
  end;


End;


Procedure TdlgPlahta_kred.MrezaCustomDragStart( X, Y: Integer );
var
  lPodatki:TPodatkiCelice;
  C,R,liCode,I,J,liZapis:integer;

begin
 try
   if not (false {PlahtaMreza_prm}) then Exit;

  DraggingPaused:=false;
  ti_SteviloObjektov:=0;
  C:=Mreza.Col;
  R:=Mreza.Row;



    if (c>=Mreza.FixedCols) and (r>=Mreza.FixedRows) then
    if DraggingON {AND NOT DraggingPaused} then
    begin  //zapomni si vse objekte z grida za isti event
      try
        DragPodatki:=TPodatkiCelice(Mreza.Objects[c,r]);
        if (DragPodatki.yZac<r) and (DragPodatki.yZac>0) then
        try
          DragPodatki:=TPodatkiCelice(Mreza.Objects[c,DragPodatki.yZac]);
          r:=DragPodatki.yZac;
        except

        end;

        if (DragPodatki.yZac=0) then
        begin
          Dragging:=false;
          DraggingPaused:=True;
          exit;
        end;

        ti_SteviloObjektov:=MaxSteviloObjektov;
        lPodatki:=DragPodatki;

        for liZapis:=0 to MaxSteviloObjektov-1 do
        begin
          DragObjekti[lizapis][0]:=-1;
          DragObjekti[lizapis][1]:=-1;
          DragObjekti[lizapis][2]:=-1;
          DragObjekti[lizapis][2]:=-1;
        end;

        lizapis:=0;//ker gre samo za en objekt
        DragObjekti[lizapis][0]:=lPodatki.xZac;
        DragObjekti[lizapis][1]:=lPodatki.xKon;
        DragObjekti[lizapis][2]:=lPodatki.yZac;
        DragObjekti[lizapis][3]:=lPodatki.yKon;
      finally
        DragPoint:=point(c,r);
      end;

    end
    else begin
      DragPodatki:=NIL;
      DragPoint:=point(-1,-1);
    end;


//    Mreza.refresh;
 except
   on e:exception do if GExceptionShow then Application.ShowException(e);
 end;

End;


Procedure TdlgPlahta_kred.MrezaCustomDragOver( X, Y: Integer );
var c,r:integer;
  deltaX,deltaY,i:Integer;
  DragPointOLD:TPoint;
  e,f,g,h:Integer;
begin
  try
    if not (false {PlahtaMreza_prm}) then Exit;

    if tb_DraggingON then
      HintSkrij;

    mreza.MouseToCell(x,y,c,r);
(*
    if r>=mreza.TopRow+mreza.VisibleRowCount-1 then
    begin
      mreza.TopRow:=mreza.TopRow+1;


    end;

    if (r<=mreza.TopRow) and (mreza.TopRow>mreza.FixedRows) then
    begin
      mreza.TopRow:=mreza.TopRow-1;


    end;
*)

    DragPointOLD:=DragPoint;
    DragPoint:=Point(c,r);

    try
      if DraggingON AND NOT DraggingPaused then
      begin
        Dragging:=True;
        if //(DragPointOld.X<>DragPoint.X) or
           (DragPointOLD.Y<>DragPoint.Y) then
        begin
          deltaX:=0;//DragPoint.X-DragPointOLD.X;
          deltaY:=DragPoint.y-DragPointOLD.y;

          if (deltaY<>0) then screen.Cursor:=crDrag;

          for i:=0 to MaxSteviloObjektov-1 do
          begin
            if DragObjekti[i,0]=-1 then continue;
            DragObjekti[i,0]:=DragObjekti[i,0]+deltaX;
            DragObjekti[i,1]:=DragObjekti[i,1]+deltaX;
            DragObjekti[i,2]:=DragObjekti[i,2]+deltay;
            DragObjekti[i,3]:=DragObjekti[i,3]+deltay;
          end;
          mreza.Repaint;
        end;
      end;
    except
      on e:exception do if GExceptionShow then Application.ShowException(e);
    end;
  except
    on e:exception do if GExceptionShow then Application.ShowException(e);
  end;

End;

(*
procedure TdlgPlahta.MrezaDragOver(Sender, Source: TObject; X, Y: Integer;
  State: TDragState; var Accept: Boolean);
var c,r:integer;
//  pointOLD:Tpoint;
  deltaX,deltaY,i:Integer;
  DragPointOLD:TPoint;
  e,f,g,h:Integer;
begin
  try
    if not (false {PlahtaMreza_prm}) then Exit;

    if tb_DraggingON then
      HintSkrij;

    mreza.MouseToCell(x,y,c,r);

    if r>=mreza.TopRow+mreza.VisibleRowCount-1 then
    begin
      mreza.TopRow:=mreza.TopRow+1;


    end;

    if (r<=mreza.TopRow) and (mreza.TopRow>mreza.FixedRows) then
    begin
      mreza.TopRow:=mreza.TopRow-1;


    end;


    DragPointOLD:=DragPoint;
    DragPoint:=Point(c,r);

    try
      if DraggingON AND NOT DraggingPaused then
      begin
        Dragging:=True;
        if //(DragPointOld.X<>DragPoint.X) or
           (DragPointOLD.Y<>DragPoint.Y) then
        begin
          deltaX:=0;//DragPoint.X-DragPointOLD.X;
          deltaY:=DragPoint.y-DragPointOLD.y;

          for i:=0 to MaxSteviloObjektov-1 do
          begin
            if DragObjekti[i,0]=-1 then continue;
            DragObjekti[i,0]:=DragObjekti[i,0]+deltaX;
            DragObjekti[i,1]:=DragObjekti[i,1]+deltaX;
            DragObjekti[i,2]:=DragObjekti[i,2]+deltay;
            DragObjekti[i,3]:=DragObjekti[i,3]+deltay;
          end;
          mreza.Repaint;
        end;
      end;
    except
      on e:exception do if GExceptionShow then Application.ShowException(e);
    end;
  except
    on e:exception do if GExceptionShow then Application.ShowException(e);
  end;
end;
*)
procedure TdlgPlahta_kred.HintPrikazi(const pParent: TWincontrol;  const pRect: Trect; const psHint:string);
const
  VisinaScrollBar=20;
  PremikCrta=2;
var
  lbZgoraj:boolean;
begin
  if not (false {PlahtaMreza_prm}) then exit;

  HintTimer.Enabled:=False;
  if not HintON then exit;

  if not HintEditBox.Visible or (psHint<>HintEditBox.Text) then
  with HintEditBox do
  begin

    Parent:=pParent;
    Text:= psHint;

    //èe je zgoraj veè prostora kot spodaj
    if (abs(pParent.top-prect.Top)>abs((pParent.top+pParent.Height) -prect.Bottom))
    then begin
      HintEditBox.Top:=prect.Top- HintEditBox.Height -PremikCrta;
      lbZgoraj:=true;

      if HintEditBox.Top<0+VisinaScrollBar   //scroll bar
      then begin
        HintEditBox.Top:=VisinaScrollBar;
        HintEditBox.Height:=(pParent.Height-VisinaScrollBar)-prect.TOP;
        HintEditBox.ScrollBars:=ssVertical;
        HintEditBox.Width:=HintEditBox.Width+VisinaScrollBar;
      end
      else begin
        HintEditBox.ScrollBars:=ssNone;
      end;

    end
    else begin
      HintEditBox.Top:=prect.Bottom+ PremikCrta;
      lbZgoraj:=False;

      if prect.Bottom+HintEditBox.Height+PremikCrta>pParent.Height  //scroll bar
      then begin
        HintEditBox.Height:=(pParent.Height-VisinaScrollBar)-prect.Bottom;
        HintEditBox.ScrollBars:=ssVertical;
        HintEditBox.Width:=HintEditBox.Width+VisinaScrollBar;
      end
      else begin
        HintEditBox.ScrollBars:=ssNone;
      end;


    end;

    if prect.left +HintEditBox.Width >pParent.Width-20
    then HintEditBox.Left:=pParent.Width-HintEditBox.width-20
    else HintEditBox.Left:=prect.left + pParent.Left ;

    HintTimer.Enabled:=true;
  end;

end;


procedure TdlgPlahta_kred.FormDestroy(Sender: TObject);
begin
  if (false {PlahtaMreza_prm}) then
  begin
    if assigned(HintEditBox) then    try HintEditBox.free; except end;
//    if assigned(HintTimer)   then    try HintTimer.free; except end;
    if assigned(HintLabel)   then    try HintLabel.free except end;
  end;

end;

procedure TdlgPlahta_kred.MrezaMouseMove(Sender: TObject; Shift: TShiftState; X,
  Y: Integer);

var
  c,r:integer;
  lPodatki:TPodatkiCelice;
  lsHint:string;
begin
try
  if not (false {PlahtaMreza_prm}) then exit;


  if DraggingON then
  if not DraggingPaused or not (DragPodatki=NIL) then
  begin
//    Dragging:=True;
    MrezaCustomDragOver(x,y);
  end;


  if HintON then
  begin
    if HintEditBox.Visible then
      if (ssShift in Shift) then exit;

    if not (ssShift in Shift) then exit;
    mreza.MouseToCell(x,y,c,r);
    if (c>=mreza.FixedCols) and (r>=mreza.FixedRows) then
    begin
      lPodatki:=TPodatkiCelice(Mreza.objects[c,r]);
      if lPodatki<>NIL then
      begin
        if lPodatki.yZac>0 then
        with lPodatki do
        begin
 (*
     Naziv : string[50];
     Status : LongInt;
     Barva : LongInt;
     Prijava : LongInt;
     Rezervacija : LongInt;
     Dolocilo : LongInt;
     Spol : string[1];
     Zaseda : string[1];

 *)
          lsHint:='Naziv: '+Naziv+#13#10+
                  'Status: ' + inttostr(Status)+#13#10+
                  'Prijava: '+ inttostr(Prijava)+#13#10+
                  'Prostor: '+Mreza.cells[0,r]+#13#10+
                  'x='+inttostr(xZac)+' y='+inttostr(yZac)+' yKon='+inttostr(ykon);
          HintPrikazi(Mreza,Mreza.CellRect(c,r),lsHint);
        end
        else HintSkrij;

      end
      else HintSkrij;
    end;
  end;






except
  on e:exception do if GExceptionShow then Application.ShowException(e);
end;

end;

procedure TdlgPlahta_kred.HintSkrij;
begin
  try
    if not (false {PlahtaMreza_prm}) then exit;
    if HintEditBox.visible then
    begin
      HintEditBox.Hide;
      Application.HandleMessage;
    end;
    HintTimer.Enabled:=false;
    HintEditBox.Text:='';
    HintLabel.Caption:='';
  except
    on e:exception do if GExceptionShow then Application.ShowException(e);
  end;
end;

Procedure TdlgPlahta_kred.tebHintChange(sender:TObject);
var     i:integer;

  Procedure Pobarvaj(pNapis:string;pStyle: TFontStyles;pColor:TColor);
  Begin
    i:=0;
      //todo: ne dela!!
      i:=HintEditBox.FindText(pNapis,i,Length(HintEditBox.Text)-i,[]);
      if i>0 then begin
        HintEditBox.SelStart :=i;
        HintEditBox.SelLength:=length(pNapis);
        HintEditBox.SelAttributes.Style := pStyle;
        HintEditBox.SelAttributes.Color:=pColor;

      end;

  end;

var ls:string;

begin

  if not (false {PlahtaMreza_prm}) then exit;
  IF length(HintEditBox.Text)=0 THEN EXIT;
(*
  HintEditBox.SelStart :=1;
  HintEditBox.SelLength:=length(HintEditBox.Text);
  HintEditBox.SelAttributes.Style := [];

  //pobarvaj prvo besedo: na ta naèin ker je težava èe je pobarvana prva èrka
  HintEditBox.SelStart :=1;
  HintEditBox.SelLength:=5;
  HintEditBox.SelAttributes.Style := [fsBold];
*)
  Pobarvaj('aziv:',[fsBold],clBlack);
  Pobarvaj('Status:',[fsBold],clBlue);
  Pobarvaj('Prijava:',[fsBold],clBlack);
  Pobarvaj('Prostor:',[fsBold],clBlue);




  HintLabel.Caption:=HintEditBox.Text;
  HintEditBox.Width:=HintLabel.Width+50;
  HintEditBox.Height :=HintLabel.Height+25;
  try
    if HintEditBox.Color<> $00C6FFFF
    then
      HintEditBox.Color:=$00C6FFFF;
  except
  end;

end;
Procedure TdlgPlahta_kred.tTimerHintOnTimer(sender:TObject);
begin
  if not (false {PlahtaMreza_prm}) then exit;
  if not HintEditBox.Visible then
   if HintEditBox.Enabled
   then
     HintEditBox.Visible:=true
   else
     HintEditBox.Visible:=false;

end;

Procedure TdlgPlahta_kred.tebHintMouseOver(Sender: TObject; Shift: TShiftState; X, Y: Integer);
begin
  if not (false {PlahtaMreza_prm}) then exit;
  if (ssShift in Shift) then exit;
  HintSkrij;

end;


procedure TdlgPlahta_kred.Speedutton1Click(Sender: TObject);
begin
  if mreza.col+20 > mreza.colcount-1  then
    mreza.col := mreza.colcount-1
  else
    mreza.col := mreza.col+20;
end;

procedure TdlgPlahta_kred.sbLClick(Sender: TObject);
begin
  if mreza.col-20 < 1 then
    mreza.col := 1
  else
    mreza.col := mreza.col-20;
end;

procedure TdlgPlahta_kred.sbL1Click(Sender: TObject);
begin
  mreza.col := 1;
end;

procedure TdlgPlahta_kred.sbR1Click(Sender: TObject);
begin
  mreza.col := mreza.colcount-1;
end;

procedure TdlgPlahta_kred.sbU1Click(Sender: TObject);
begin
  mreza.row := FixRow;
end;

procedure TdlgPlahta_kred.sbUClick(Sender: TObject);
begin
  if mreza.row-20 < FixRow then
    mreza.row := FixRow
  else
    mreza.row := mreza.row-20;
end;

procedure TdlgPlahta_kred.sbDClick(Sender: TObject);
begin
  if mreza.row+20 > mreza.rowcount-1  then
    mreza.row := mreza.rowcount-1
  else
    mreza.row := mreza.row+20;
end;

procedure TdlgPlahta_kred.sbD1Click(Sender: TObject);
begin
  mreza.row := mreza.rowcount-1;
end;

procedure TdlgPlahta_kred.FormResize(Sender: TObject);
begin
  sbL1.Left := Trunc((Panel20.Width / 2) - (sbL1.Width * 2))- 10;
  sbL.Left  := Trunc((Panel20.Width / 2) - sbL1.Width) -10;
  sbR.Left  := Trunc((Panel20.Width / 2) + 10);
  sbR1.Left := Trunc((Panel20.Width / 2) + sbL1.Width + 10);

  sbU1.Top := Trunc((Panel17.Height / 2) - (sbU1.Height * 2)- 10);
  sbU.Top  := Trunc((Panel17.Height / 2) - sbU1.Height - 10);
  sbD.Top  := Trunc((Panel17.Height / 2) + 10);
  sbD1.Top := Trunc((Panel17.Height / 2) + sbU1.Height + 10);
end;

procedure TdlgPlahta_kred.tabMeseciChange(Sender: TObject);
var
  Year, Month, Day : word;
  D : TDateTime;
  S : string;
  X, I : integer;
begin
  DecodeDate(Datum_Od, Year, Month, Day);
  S := tabMeseci.Tabs[tabMeseci.TabIndex];

  if S = FormatDateTime('mmmm',EncodeDate(Year,1,1)) then
    D := EncodeDate(Year,1,28)
  else if S = FormatDateTime('mmmm',EncodeDate(Year,2,1)) then
    D := EncodeDate(Year,2,28)
  else if S = FormatDateTime('mmmm',EncodeDate(Year,3,1)) then
    D := EncodeDate(Year,3,28)
  else if S = FormatDateTime('mmmm',EncodeDate(Year,4,1)) then
    D := EncodeDate(Year,4,28)
  else if S = FormatDateTime('mmmm',EncodeDate(Year,5,1)) then
    D := EncodeDate(Year,5,28)
  else if S = FormatDateTime('mmmm',EncodeDate(Year,6,1)) then
    D := EncodeDate(Year,6,28)
  else if S = FormatDateTime('mmmm',EncodeDate(Year,7,1)) then
    D := EncodeDate(Year,7,28)
  else if S = FormatDateTime('mmmm',EncodeDate(Year,8,1)) then
    D := EncodeDate(Year,8,28)
  else if S = FormatDateTime('mmmm',EncodeDate(Year,9,1)) then
    D := EncodeDate(Year,9,28)
  else if S = FormatDateTime('mmmm',EncodeDate(Year,10,1)) then
    D := EncodeDate(Year,10,28)
  else if S = FormatDateTime('mmmm',EncodeDate(Year,11,1)) then
    D := EncodeDate(Year,11,28)
  else
    D := EncodeDate(Year,12,28);

  if D-27 < Datum_Od then
    mreza.col := 1

  else if D >= Datum_Do then
    mreza.col := mreza.colcount-1

  else begin
    X:=0;

    for I:=1 to mreza.colcount-1 do begin
      if Integer(mreza.Objects[I,0]) = Trunc(D) then begin
        X := I;
        Break;
      end;
    end;

    if X <> 0 then begin
      mreza.col := X;
      mreza.col := X-27;
    end;
  end;
end;

procedure TdlgPlahta_kred.PodariTabMeseci(X : integer);
var
  D : TDateTime;
  S : string;
begin
  D := Integer(mreza.Objects[X,0]);
  S := FormatDateTime('mmmm',D);

  tabMeseci.TabIndex := tabMeseci.Tabs.IndexOf(S);

end;


procedure TdlgPlahta_kred.btn_DPClick(Sender: TObject);
begin
  if dlgPlahta_DP.ShowModal = mrOk then begin

    if Recepcija_prm='BLED_GHT' then begin
      if ShowBarve then
        DlgBarveTabela.SkupinaTabela:=1
      else
        DlgBarveTabela.SkupinaTabela:=11;
      DlgBarveTabela.RefreshBarve;
      PobarvajLegendo;
    end;

    PostaviPlahto(true);
  end;
end;

procedure TdlgPlahta_kred.PobarvajLegendo;
begin
  if (false {PlahtaMreza_prm}) then begin
    with VseBarve do begin //nastavitve barv glede na status celice!
      Label5.Color := Barve[1].FillRectC;
      Label5.Font.Color := Barve[1].Font.Color;

      Label7.Color := Barve[11].FillRectC;
      Label7.Font.Color := Barve[11].Font.Color;

      Label8.Color := Barve[5].FillRectC;
      Label8.Font.Color := Barve[5].Font.Color;

      Label9.Color := Barve[8].FillRectC;
      Label9.Font.Color := Barve[8].Font.Color;

      Label6.Color := Barve[2].FillRectC;
      Label6.Font.Color := Barve[2].Font.Color;

      Label11.Color := Barve[14].FillRectC;
      Label11.Font.Color := Barve[14].Font.Color;

      Label12.Color := Barve[16].FillRectC;
      Label12.Font.Color := Barve[16].Font.Color;
    end;
  end;
end;

procedure TdlgPlahta_kred.FormActivate(Sender: TObject);
begin
  Timer1.Enabled := true;
  PostaviPlahto(false);
end;

procedure TdlgPlahta_kred.FormDeactivate(Sender: TObject);
begin
  Timer1.Enabled := false;
end;

procedure TdlgPlahta_kred.btnRez_prodClick(Sender: TObject);
begin
  if not btnRez_prod.Down then begin
    PoKategorijah := 0;
    mreza.DefaultRowHeight := 17;

    ShowPrijave := true;
    ShowRezerv := true;
    ShowRezervF := true;
    ShowZakup := ObdelajZakup_prm AND ZakupChecked_prm;
    ShowBlok := true;
    ShowNeupor := true;
    ShowOnlySkup := false;
//    ShowBarve := true;
  end
  else begin
    PoKategorijah := 1;
    if PlahtaRowHeight<>0 then
      mreza.DefaultRowHeight := PlahtaRowHeight
    else
      mreza.DefaultRowHeight := 9;

    ShowPrijave := true;
    ShowRezerv := true;
    ShowRezervF := false;
    ShowZakup := ObdelajZakup_prm AND ZakupChecked_prm;
    ShowBlok := false;
    ShowNeupor := false;
    ShowOnlySkup := false;
//    ShowBarve := false;
  end;

  PostaviPlahto(true);
end;

end.

