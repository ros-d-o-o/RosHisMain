unit DialogPlahta;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, System.Generics.Collections, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Mask, Buttons, ExtCtrls, ComCtrls, Db, Grids,
  Menus, DateUtils, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  vcl.Wwdbdatetimepicker, cxCustomPivotGrid, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxClasses, cxCustomData, cxStyles,
  cxEdit, cxContainer, dxCore, cxDateUtils, cxButtons, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, cxCalendar, cxDBPivotGrid, FloatingWindow, dxSkinsCore, dxSkinOffice2010Blue, dxSkinOffice2010Silver, cxFilter, cxData,
  cxDataStorage, cxNavigator, dxDateRanges, cxDBData, cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridCustomView, cxGrid,
  cxGridBandedTableView, cxGridDBBandedTableView, cxFilterControl,
  dxBarBuiltInMenu, dxScrollbarAnnotations;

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
    Spol        : string[30];
    Zaseda      : string[30];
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
        29 - avans rezervacija - R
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
        29 - avans rezervacija - R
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
        29 - avans rezervacija - R
        20 - fiksirana soba
        99 - neuporabna


}
const MaxSteviloObjektov=1;//to je za drag

type
  TdlgPlahta = class(TForm)
    StatusBar: TStatusBar;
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
    Prostiraunposobi1: TMenuItem;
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
    Gibanjezasedenosti1: TMenuItem;
    sqlsobeNADSTROPJE: TFloatField;
    sqlBlokirane: TFDQuery;
    sqlBlokiranePROSTOR_ID: TFloatField;
    sqlBlokiraneDATUM_ZAC: TDateTimeField;
    sqlBlokiraneDATUM_KON: TDateTimeField;
    sqlBlokiraneNAZIV_OSEBA: TStringField;
    sqlBlokiraneBLOKIRANA_AI: TFloatField;
    Label11: TLabel;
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
    sqlsobeSORT_ID: TFloatField;
    sqlNeociscen: TFDQuery;
    sqlNeociscenPROSTOR_ID: TFloatField;
    sqlNeociscenDATUM_ZAC: TDateTimeField;
    sqlNeociscenDATUM_KON: TDateTimeField;
    sqlNeociscenNAZIV_OSEBA: TStringField;
    sqlRezervacije_kred_xx: TFDQuery;
    sqlKapaciteta: TFDQuery;
    sqlKapacitetaDATUM: TDateTimeField;
    sqlKapacitetaKAPACITETA: TFloatField;
    sqlRez_kred_MsSQL: TFDQuery;
    N3: TMenuItem;
    Zgodovinagosta1: TMenuItem;
    sqlZakup_AllTP: TFDQuery;
    sqlRezervacije_kred_SAVE: TFDQuery;
    sqlKapaciteta_kat: TFDQuery;
    sqlKapaciteta_obr: TFDQuery;
    sqlRezervacije_kred_OLD: TFDQuery;
    sqlRezervacije_kred_osn: TFDQuery;
    sqlRezervacije_kred_osn1: TFDQuery;
    sqlRez_kred_MsSQL_OLD: TFDQuery;
    sqlKapacitetaOBRAT_ID: TFloatField;
    sqlKapacitetaPROSTO: TFloatField;
    sqlObratiKap: TFDQuery;
    sqlObratiKapSTR_MESTO_ID: TFloatField;
    sqlObratiKapNAZIV: TStringField;
    GostispodanoKK1: TMenuItem;
    sqlRezervacijeKOLIKO_O: TFloatField;
    sqlOpomnikBARVA: TFloatField;
    sqlZakup_old: TFDQuery;
    sqlRezervacije_kred: TFDQuery;
    sqlRezervacije_kredOBRAT_ID: TFloatField;
    sqlRezervacije_kredPARTNER_ID: TFloatField;
    sqlRezervacije_kredNAZIVPARTNER: TStringField;
    sqlRezervacije_kredPOGODBA_ID: TFloatField;
    sqlRezervacije_kredREZERVACIJA_ID: TFloatField;
    sqlRezervacije_kredSTATUS: TStringField;
    sqlRezervacije_kredPOGODBA_OPIS: TStringField;
    sqlRezervacije_kredTIP_GOST_ID: TFloatField;
    sqlRezervacije_kredNAZIV: TStringField;
    sqlRezervacije_kredDATUM: TDateTimeField;
    sqlRezervacije_kredKOLIKO_S: TFloatField;
    sqlRezervacije_kredKOLIKO_Z: TFloatField;
    sqlRezervacije_kredKOLIKO: TFloatField;
    sqlsobeVRSTA_PROSTORA: TFloatField;
    sqlKapacitetaBLOK: TFloatField;
    sqlKapaciteta_obrMS: TFDQuery;
    sqlKapaciteta_katMS: TFDQuery;
    pnlMain: TPanel;
    gpMain: TGridPanel;
    Label14: TLabel;
    cbDestinac: TComboBox;
    Label13: TLabel;
    cbObrat: TComboBox;
    Label1: TLabel;
    cbKategorija: TComboBox;
    Label2: TLabel;
    DatumOd: TwwDBDateTimePicker;
    DatumDo: TwwDBDateTimePicker;
    Label3: TLabel;
    rgSort: TRadioGroup;
    btnRefresh: TSpeedButton;
    cbLezisca: TCheckBox;
    cbZakup: TCheckBox;
    btnNovi: TSpeedButton;
    btnPrij_rez: TSpeedButton;
    btnPremesti: TSpeedButton;
    btnDodatne: TSpeedButton;
    btnObroki: TSpeedButton;
    btnOdjava: TSpeedButton;
    btnProsti: TSpeedButton;
    btnOdjavaModul: TSpeedButton;
    btnZasedenost: TSpeedButton;
    btnGibanje: TSpeedButton;
    btnProsteSobe: TSpeedButton;
    btnSeznamG: TSpeedButton;
    btnOdhodSaldo: TSpeedButton;
    btnPrispeli: TSpeedButton;
    btnSeznamRez: TSpeedButton;
    SpeedButton4: TSpeedButton;
    btnLista_KK: TSpeedButton;
    btnNovaRez: TSpeedButton;
    btnNovaHitra: TSpeedButton;
    btnListaRez: TSpeedButton;
    btnPrihodiSkupin: TSpeedButton;
    btnBlok: TSpeedButton;
    btnStatuSobe: TSpeedButton;
    btnZasedenostSobe: TSpeedButton;
    btnRez_prod: TSpeedButton;
    btn_DP: TSpeedButton;
    SpeedButton1: TSpeedButton;
    cbPosebni: TCheckBox;
    cbOdmakniZ: TCheckBox;
    sqlZakupInd: TFDQuery;
    SpeedButton2: TSpeedButton;
    sqlObratiKapOLD: TFDQuery;
    sqlObratiKapSM_OD: TFloatField;
    sqlObratiKapSM_DO: TFloatField;
    sqlObratiKap_osn: TFDQuery;
    sqlKapacitetaPONUDBE: TFloatField;
    sqlsobeOZNAKA_PLAHTA: TStringField;
    pnl_zasedenost: TROS_L_okno;
    cxDBPivotGrid1: TcxDBPivotGrid;
    cxDBPivotGrid1NAZIV_HOT: TcxDBPivotGridField;
    cxDBPivotGrid1NAZIV_KAT: TcxDBPivotGridField;
    cxDBPivotGrid1NAZIV_TIP: TcxDBPivotGridField;
    cxDBPivotGrid1DATUM: TcxDBPivotGridField;
    cxDBPivotGrid1PROSTO: TcxDBPivotGridField;
    Panel10: TPanel;
    Label4: TLabel;
    Label15: TLabel;
    SpeedButton3: TSpeedButton;
    cxDateEdit1: TcxDateEdit;
    cxDateEdit2: TcxDateEdit;
    cxButton8: TcxButton;
    sqlKapacitetaS_OPCIJE: TFloatField;
    btnSortRez: TSpeedButton;
    Zasedenost1: TMenuItem;
    pnlHint: TPanel;
    grdHint: TcxGrid;
    sqlHint: TFDQuery;
    sqlHintNAZIV_KAT: TStringField;
    sqlHintTIP_PROSTOR_ID: TFloatField;
    sqlHintNAZIV_TIP: TStringField;
    sqlHintKAPACITETA: TFloatField;
    sqlHintPROSTO: TFloatField;
    sqlHintNERAZPOREJENO: TFloatField;
    dsHint: TDataSource;
    grdHint_lv1: TcxGridLevel;
    grdHint_tv1: TcxGridDBBandedTableView;
    grdHint_tv1NAZIV_KAT: TcxGridDBBandedColumn;
    grdHint_tv1TIP_PROSTOR_ID: TcxGridDBBandedColumn;
    grdHint_tv1NAZIV_TIP: TcxGridDBBandedColumn;
    grdHint_tv1KAPACITETA: TcxGridDBBandedColumn;
    grdHint_tv1PROSTO: TcxGridDBBandedColumn;
    grdHint_tv1NERAZPOREJENO: TcxGridDBBandedColumn;
    sqlsobeOPIS_LEGE: TStringField;
    sqlsobeOPREMA: TStringField;
    sqlHint_mssql: TFDQuery;
    StringField11: TStringField;
    FloatField17: TFloatField;
    StringField12: TStringField;
    FloatField18: TFloatField;
    FloatField19: TFloatField;
    FloatField20: TFloatField;
    sqlNeuporab_multi: TFDQuery;
    FloatField21: TFloatField;
    DateTimeField7: TDateTimeField;
    DateTimeField8: TDateTimeField;
    StringField13: TStringField;
    procedure FormShow(Sender: TObject);
    procedure PostaviInitTipProstora;
    procedure cbKategorijaChange(Sender: TObject);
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
    procedure Zgodovinagosta1Click(Sender: TObject);
    procedure SpeedButton4Click(Sender: TObject);
    procedure cbDestinacChange(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
    procedure btnLista_KKClick(Sender: TObject);
    procedure cxButton8Click(Sender: TObject);
    procedure DatumDoExit(Sender: TObject);
    procedure DatumOdExit(Sender: TObject);
    procedure GostispodanoKK1Click(Sender: TObject);
    procedure SpeedButton2Click(Sender: TObject);
    procedure cxDateEdit1PropertiesEditValueChanged(Sender: TObject);
    procedure cxDBPivotGrid1CustomDrawCell(Sender: TcxCustomPivotGrid; ACanvas:
        TcxCanvas; AViewInfo: TcxPivotGridDataCellViewInfo; var ADone: Boolean);
    procedure SpeedButton3Click(Sender: TObject);
    procedure btnSortRezClick(Sender: TObject);
    procedure BubbleSort;
    procedure Zasedenost1Click(Sender: TObject);
    procedure Panel4Click(Sender: TObject);
  private
    { Private declarations }

    Cifre_TP : integer;
    IzbranaDestinac,IzbranaKat : Integer;
    KapaciteObrat_od,KapaciteObrat_do : integer;
    ObracunskiDanes : TDateTime;

    GorDol : boolean;
    ColPrev, RowPrev : Integer;
    Prvic, InitFrm : boolean;
    TipProstora : Integer;
    Sumiraj_kred : Integer;
    OdObr_pp,DoObr_pp : Integer;
    Premik, PremikPrepovedan : boolean;
    PremikNaziv : string[50];
    PremikRezervacija,PremikDolocilo,PremikTipSobe,PremikSoba,PremikStatus : LongInt;
    PremikX1,PremikX2,PremikY1,PremikY2,PremikStartCol,PremikStartRow : Integer;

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
//    PanelHintTimer: TTimer;

    C_save, R_save : integer;

    SeznamDestinac, SeznamObratov_plahta : TStringList;


    Procedure MrezaCustomDragOver( X, Y: Integer );
    Procedure MrezaCustomDragStart( X, Y: Integer );
    Procedure MrezaCustomDragEnd( pbPoslji:boolean );


    procedure fwDraggingOn(pb: boolean);

    Procedure tebHintMouseOver(Sender: TObject; Shift: TShiftState; X, Y: Integer);
    Procedure tebHintChange(sender:TObject);
    Procedure tTimerHintOnTimer(sender:TObject);
    Procedure tTimerPanelHintOnTimer(sender:TObject);
    procedure HintSkrij;
    Procedure HintPrikazi(const pParent: TWincontrol;  const pRect: Trect; const psHint:string);
    var lastHintDate: Integer;
    procedure HintPanelPrikazi(const pParent: TWincontrol; const pRect: Trect; c: Integer; r: Integer; soba: Integer );

    (*Andrej Dragging,Hint end*)


    procedure PostaviTabMeseci;
    procedure PodariTabMeseci(X : integer);

    procedure PobrisiMrezo;
    procedure PosodobiNavigacijskeGumbe(ACol, ARow: Integer);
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
    procedure ListaRezerviracij_kred(Obr_id,TG_id,Par_id,Pog_id,Rez_id : integer; Dat : TDateTime);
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

    procedure VsebinaGostov;
    procedure KreirajSeznamDestinac;
    procedure KreirajSeznamObratov_plahta;

    procedure PostaviInPrikaziZasedenost;

  private
    FCellData: array of array of TPodatkiCelice;
    FEmptyCelica: TPodatkiCelice;
    FRowPosebni: array of Boolean;
    FOldOblikaKred: Integer;
    procedure EnsureCellDataSize;
    function IsRowPosebni(Row: Integer): Boolean; inline;
    function GetPodatkiCelice(Col, Row: Integer): TPodatkiCelice; inline;
    procedure SetPodatkiCelice(Col, Row: Integer; const Naz: string; Stat, B, P, R, D: Integer; const S, Z: string; X1, X2, Y1, Y2: Integer);
  public
    { Public declarations }
    PoKategorijah : integer;
    ShowPrijave,ShowRezerv,ShowRezervF,ShowZakup,ShowBlok,ShowNeupor, ShowOnlySkup, ShowBarve : boolean;

    SeznamPrebukiran : TList;

    FixRow, Col_0_Width : Integer;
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
  dlgPlahta: TdlgPlahta;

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
  DataRezervacije, FormListaGostov, FormPonudbe, UnitPrivilegiji, FormGosti_KK,
  DataCheckPTT, FormZasedenost, BazeROS, DialogPlahtaKreditor, DataZasedenost,
  FormDelamPozor, FormStylesRcp;


{$R *.DFM}

function PozicijaObrata(Obrat:Integer):Integer;
var
  I : integer;
begin
  Result := -1;
  for I:=0 to dlgPlahta.SeznamObratov_plahta.Count-1 do
    if Integer(dlgPlahta.SeznamObratov_plahta.Objects[I])=Obrat then
      begin
        Result := I;
        Exit;
      end;
end;

function SifraObrataIzPozicije(Pozicija:Integer):Integer;
begin
  if (Pozicija<0) or (Pozicija>=dlgPlahta.SeznamObratov_plahta.Count) then
    Pozicija := 0;
  if dlgPlahta.SeznamObratov_plahta.Count=0 then
    Result := 0
  else
    Result := Integer(dlgPlahta.SeznamObratov_plahta.Objects[Pozicija]);
end;

function SifraDestinacIzPozicije(Pozicija:Integer):Integer;
begin
  if (Pozicija<0) or (Pozicija>=dlgPlahta.SeznamDestinac.Count) then
    Pozicija := 0;
  if dlgPlahta.SeznamDestinac.Count=0 then
    Result := 0
  else
    Result := Integer(dlgPlahta.SeznamDestinac.Objects[Pozicija]);
end;

procedure TdlgPlahta.PostaviInitTipProstora;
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

// Igor 29.01.2013 >>   OK
  OdObr_pp := TekociObrat;
  DoObr_pp := TekociObrat;
  try
    if PlahtaPosebProstori_prm AND (Oblika_kred = 2) AND PlahtaPosebP_VsiObrati_prm then begin
      dmSQL.Query('select min(SM.STR_MESTO_ID) Od_SM, max(SM.STR_MESTO_ID) Do_SM '+
                   ' from DESTINACIJE D, STR_MESTO SM '+
                  ' where SM.STR_MESTO_ID between D.STRM_ID_OD and D.STRM_ID_DO '+
                    ' and SM.TIP_STR_MESTO = 14 '+
                    ' and '+IntToStr(TekociObrat)+' between D.STRM_ID_OD and D.STRM_ID_DO', 'dbRecepc');
      if not dmSQL.Prazno then begin
        OdObr_pp := dmSQL.SQL.FieldByName('Od_SM').AsInteger;
        DoObr_pp := dmSQL.SQL.FieldByName('Do_SM').AsInteger;
      end;
    end;
  except
  end;
// Igor 29.01.2013 <<
end;

procedure TdlgPlahta.PostaviTabMeseci;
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

procedure TdlgPlahta.KreirajSeznamDestinac;
var
  Stavek : string;
begin
  if Assigned(SeznamDestinac) then
    SeznamDestinac.free;

  SeznamDestinac := TStringList.Create;
  SeznamDestinac.Clear;

  if Prevedi_prm then
    SeznamDestinac.AddObject('Sve destinacije', Pointer(0))
  else
    SeznamDestinac.AddObject('Vse destinacije', Pointer(0));

  Stavek := 'select DESTINACIJA_ID, NAZIV from DESTINACIJE ';
  if NaborDestinacija_prm<>'' then
    Stavek := Stavek + ' where DESTINACIJA_ID in ('+NaborDestinacija_prm+')';
  Stavek := Stavek + ' order by DESTINACIJA_ID';
  dmSQL.Query(Stavek, 'dbRecepc');

  while not dmSQL.SQL.EOF do
    begin
      SeznamDestinac.AddObject(dmSQL.SQL.FieldByName('NAZIV').AsString,
                              Pointer(dmSQL.SQL.FieldByName('DESTINACIJA_ID').AsInteger));
      dmSQL.SQL.Next;
    end;
end;


procedure TdlgPlahta.KreirajSeznamObratov_plahta;
var
  Stavek : string;
begin
  if Assigned(SeznamObratov_plahta) then
    SeznamObratov_plahta.free;

  SeznamObratov_plahta := TStringList.Create;
  SeznamObratov_plahta.Clear;

  Stavek := 'select SM.STR_MESTO_ID, SM.NAZIV '+
               ' from DESTINACIJE D, STR_MESTO SM '+
              ' where SM.STR_MESTO_ID between D.STRM_ID_OD and D.STRM_ID_DO '+
                ' and SM.TIP_STR_MESTO = 14 '+
                ' and (D.DESTINACIJA_ID = '+IntToStr(IzbranaDestinac)+
                     ' or 0 = '+IntToStr(IzbranaDestinac)+')';
  if NaborDestinacija_prm<>'' then
    Stavek := Stavek + ' and D.DESTINACIJA_ID in ('+NaborDestinacija_prm+')';

  if Recepcija_prm = 'KRKA_ZDR' then
    Stavek := Stavek + ' order by SM.STR_MESTO_ID'
  else
    Stavek := Stavek + ' order by D.DESTINACIJA_ID,SM.STR_MESTO_ID';

  dmSQL.Query(Stavek, 'dbRecepc');

  while not dmSQL.SQL.EOF do
    begin
      SeznamObratov_plahta.AddObject(dmSQL.SQL.FieldByName('NAZIV').AsString,
                                     Pointer(dmSQL.SQL.FieldByName('STR_MESTO_ID').AsInteger));
      dmSQL.SQL.Next;
    end;
end;


procedure TdlgPlahta.FormShow(Sender: TObject);
begin

  btnPremesti.Enabled := Glob_PremestitevGosta;
  Premestitevgosta1.Enabled := Glob_PremestitevGosta;

  pnl_Zasedenost.Visible := false;

  (*andrej*)
  HintON:=true;
  HintEditBox.Visible:=Oblika_kred=2;

  DraggingON:=true;
//  DraggingON:=false;
  Dragging:=false;
  DraggingPaused:=true;
  DragPodatki:=NIL;
  tb_dblClick:=False;
  (*andrej end*)
  InitFrm := true;
// marjan 22.09.2018  gumbe iz   pnlPrijava in  pnlRezProd je potrebno roèno upravljat
  case Oblika_rec_rez of
    1 : begin
          btnNovi.Visible := true;
          btnPrij_rez.Visible := true;
          btnPremesti.Visible := true;
          btnDodatne.Visible := true;
          btnObroki.Visible := not Kuhinja_NOVO_prm;
          btnOdjava.Visible := true;
          btnProsti.Visible := true;
          btnOdjavaModul.Visible := true;
          Prijava1.Visible := true;
          Odjava1.Visible := true;
        end;
    2 : begin
          btnNovi.Visible := false;
          btnPrij_rez.Visible := false;
          btnPremesti.Visible := false;
          btnDodatne.Visible := false;
          btnObroki.Visible := false;
          btnOdjava.Visible := false;
          btnProsti.Visible := false;
          btnOdjavaModul.Visible := false;
          Prijava1.Visible := false;
          Odjava1.Visible := false;
        end;
  end;

  IzbranaDestinac := 0;
  cbDestinac.Visible := RecpGlob.KontrolaPogOce_prm AND (Destinacija_prm=0);
  Label14.Visible := cbDestinac.Visible;
  if cbDestinac.Visible then begin
    KreirajSeznamDestinac;
    with cbDestinac do begin
      Items.Assign(SeznamDestinac);
      ItemIndex := 0;
    end;
  end;

  with cbObrat do begin
    if cbDestinac.Visible then begin
      KreirajSeznamObratov_plahta;
      DropDownCount := 45;
    end
    else
      SeznamObratov_plahta := SeznamObratov;

    Items.Assign(SeznamObratov_plahta);
    cbObrat.ItemIndex := PozicijaObrata(TekociObrat);
    TekociNazivObrata := dmsql.lookup('SELECT NAZIV FROM STR_MESTO WHERE STR_MESTO_ID='+IntToStr(TekociObrat),'DBRECEPC');

    if (btnRez_prod.Visible) and (dmOdjava<>nil) then
      dmOdjava.TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
    dmListe.TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
    RecpGlob.TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
    Globals.TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
  end;

  IzbranaKat := 0;
  cbKategorija.Visible := VecKategorij_prm AND CheckKategorija_prm;
  Label1.Visible := cbKategorija.Visible;
  if cbKategorija.Visible then
    with dmListe do begin
      KreirajSeznamKategorij(0, dmListe.TekociObrat,dmListe.TekociObrat);
      with cbKategorija do begin
        Items.Assign(SeznamKategorij);
        cbKategorija.ItemIndex := 0;
      end;
    end;


  TekocaOseba:=AppGlob.Uporabnik;
  TekociNazivOsebe:=AppGlob.UporabnikovNaziv;//  dmsql.lookup('SELECT NAZIV FROM OSEBJE WHERE OSEBA_ID='+IntToStr(TekocaOseba),'DBRECEPC');

  StatusBar.Panels[0].text:='Obrat: '+TekociNazivObrata;
  StatusBar.Panels[1].text:='Receptor: '+TekociNazivOsebe;

  if (Recepcija_prm='PALACE') and (Time > 0.5) then
    Datum_Od := Date
  else
    Datum_Od := Date-1;

  Datum_Do := Date+ (31*PlahtaMesecev_prm);

  PostaviInitTipProstora;

  if CheckPrebukiran_prm then
    SeznamPrebukiran := TList.Create;

  Datumod.Date:=Datum_Od;
  DatumDo.Date:=Datum_Do;

  if PlahtaMreza_prm AND (Oblika_kred<>2) then begin
    Mreza.Options := [goFixedVertLine,goFixedHorzLine,goHorzLine,goVertLine];
    Mreza.DefaultDrawing := False;
    Mreza.DefaultColWidth := 32;
  end
  else if Oblika_kred=2 then begin
    Mreza.DefaultDrawing := True;
    Mreza.Options := [goFixedVertLine,goFixedHorzLine];
// 12.12.2013 >>
    if MsSql then
      Mreza.DefaultColWidth := 32
    else
      Mreza.DefaultColWidth := 48{32};
// 12.12.2013 <<
  end
  else begin
    Mreza.DefaultDrawing := True;
    Mreza.Options := [goFixedVertLine,goFixedHorzLine];
    Mreza.DefaultColWidth := 42;
  end;


  Mreza.DefaultColWidth := Mreza.DefaultColWidth;
  Mreza.ColWidths[0] := PlahtaCol_0_Width;

  if Col_0_Width=0 then
    Col_0_Width := PlahtaCol_0_Width;
  Mreza.ColWidths[0] := Col_0_Width;

  {if PlahtaOznakaTip_prm > 0 then
    Mreza.ColWidths[0] := 95
  else
    Mreza.ColWidths[0] := 64;}

  FixRow := 3;

//  btnSortRez.Down := false;
//  GorDol := true;
  GorDol := not btnSortRez.Down;



  Mreza.FixedCols := 1;
  Mreza.FixedRows := FixRow;
  mreza.row:=FixRow;
  mreza.col:=1;

  if CrnaPlahta_prm AND (Oblika_kred<>2) then
    Mreza.Color := $002C2C2C  //clBlack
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

  cbPosebni.Visible := PlahtaPosebProstori_prm;// and (Oblika_kred <> 2);

  if TP_najem_prm<>0 then begin
    cbOdmakniZ.Visible := true;
    cbOdmakniZ.Checked := Recepcija_prm='OLIMJE';
  end
  else begin
    cbOdmakniZ.Visible := false;
    cbOdmakniZ.Checked := false;
  end;


  if (Copy(UpperCase(Application.Title),1,11) = 'REZERVACIJE') AND PlahtaProdaja_prm then begin
    btnRez_prod.Down := (Oblika_kred <> 2);
    btnRez_prodClick(Self);
  end
  else if Oblika_kred = 2 then begin
    btnRez_prod.Down := false;
    btnRez_prodClick(Self);
  end;

  Sumiraj_kred := 0;

  btnStatuSobe.Visible := Oblika_kred <> 2;
  btnZasedenostSobe.Visible := Oblika_kred <> 2;
  btnZasedenostSobe.Visible := true;
  Label3.Visible := Oblika_kred <> 2;
  rgSort.Visible := Oblika_kred <> 2;
  btnSortRez.Visible := Oblika_kred <> 2;
  cbLezisca.Visible := (DefaultZaseda_prm <> '') and (Oblika_kred <> 2);
  cbZakup.Visible := ObdelajZakup_prm and (Oblika_kred <> 2);
  cbOdmakniZ.Visible := (TP_najem_prm<>0) and (Oblika_kred <> 2);
  btnRez_prod.Visible := not (MsSql AND (Oblika_kred = 2));

  if Oblika_kred = 2 then
    ShowBlok := true;


  SpeedButton1.Enabled := SpeedButton1.Visible AND Glob_ponudbe;

  PostaviTabMeseci;
  FormResize(Self);

  PostaviPlahto(true);
//  if (Recepcija_prm='PALACE') OR (PlahtaSort_prm=0) then begin
//    if rgSort.ItemIndex = 0 then
//      PostaviPlahto(true)
//    else
//      rgSort.ItemIndex := 0;
//  end
//  else begin
//    if rgSort.ItemIndex = PlahtaSort_prm then
//      PostaviPlahto(true)
//    else
//      rgSort.ItemIndex := PlahtaSort_prm;
//  end;

  {PostaviPlahto;}
  PobarvajLegendo;

//  InitFrm := false;


  if Prvic then begin
    Prvic := false;

    pnl_zasedenost.Left := 150;
    pnl_zasedenost.Height := 300;
    pnl_zasedenost.Width := dlgPlahta.Width - pnl_zasedenost.Left - 80;
    pnl_zasedenost.Top := dlgPlahta.Height - pnl_zasedenost.Height - 150;
  end;

end;

procedure TdlgPlahta.cbDestinacChange(Sender: TObject);
begin
  IzbranaDestinac := SifraDestinacIzPozicije(cbDestinac.ItemIndex);
  KreirajSeznamObratov_plahta;
  cbObrat.Items.Assign(SeznamObratov_plahta);

  cbObrat.ItemIndex := 0;
  cbObratChange(Self);
end;

procedure TdlgPlahta.cbObratChange(Sender: TObject);
begin
  try
    Globals.TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
    if btnNovi.Visible and (dmOdjava <> nil) then
      dmOdjava.TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
    dmListe.TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
    RecpGlob.TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
    TekociNazivObrata := dmsql.lookup('SELECT NAZIV FROM STR_MESTO WHERE STR_MESTO_ID='+IntToStr(TekociObrat),'DBRECEPC');

    StatusBar.Panels[0].text:='Obrat: '+TekociNazivObrata;

    PostaviInitTipProstora;

    Mreza.DefaultColWidth := Mreza.DefaultColWidth;
    Mreza.ColWidths[0] := Col_0_Width;
    {if PlahtaOznakaTip_prm > 0 then
      Mreza.ColWidths[0] := 95
    else
      Mreza.ColWidths[0] := 64;}
    Mreza.FixedCols := 1;
    if mreza.rowcount <= FixRow then
      mreza.rowcount:=FixRow+1;
    Mreza.FixedRows := FixRow;
    mreza.row:=FixRow;
    mreza.col:=1;

    IzbranaKat := 0;
    if cbKategorija.Visible then
      with dmListe do begin
        KreirajSeznamKategorij(0, dmListe.TekociObrat,dmListe.TekociObrat);
        with cbKategorija do begin
          Items.Assign(SeznamKategorij);
          cbKategorija.ItemIndex := 0;
        end;
      end;


    PostaviPlahto(true);
  except
    on E: Exception do
      MessageDlg(E.Message, mtError, [mbOk], 0);
  end;
end;

procedure TdlgPlahta.OsveziObrat;
begin
  try
    cbObrat.ItemIndex := PozicijaObrata(TekociObrat);
    if btnRez_prod.Visible then
      dmOdjava.TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
    dmListe.TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
    RecpGlob.TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
    Globals.TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);

    PostaviInitTipProstora;

    IzbranaKat := 0;
    if cbKategorija.Visible then
      with dmListe do begin
        KreirajSeznamKategorij(0, dmListe.TekociObrat,dmListe.TekociObrat);
        with cbKategorija do begin
          Items.Assign(SeznamKategorij);
          cbKategorija.ItemIndex := 0;
        end;
      end;

  except
  end;
end;

procedure TdlgPlahta.cbKategorijaChange(Sender: TObject);
begin
  with dmListe do
    IzbranaKat := dmListe.SifraKategorijeIzPozicije(cbKategorija.ItemIndex);

  PostaviPlahto(true);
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

procedure TdlgPlahta.EnsureCellDataSize;
var
  OldCols, OldRows, C: Integer;
begin
  OldCols := Length(FCellData);
  if OldCols < mreza.ColCount then
  begin
    SetLength(FCellData, mreza.ColCount);
    for C := OldCols to mreza.ColCount - 1 do
      SetLength(FCellData[C], mreza.RowCount);
  end;
  for C := 0 to mreza.ColCount - 1 do
  begin
    OldRows := Length(FCellData[C]);
    if OldRows < mreza.RowCount then
      SetLength(FCellData[C], mreza.RowCount);
  end;
end;

function TdlgPlahta.IsRowPosebni(Row: Integer): Boolean;
begin
  Result := (Row >= 0) and (Row < Length(FRowPosebni)) and FRowPosebni[Row];
end;

function TdlgPlahta.GetPodatkiCelice(Col, Row: Integer): TPodatkiCelice;
begin
  if (Col >= 0) and (Col < Length(FCellData)) and
     (Row >= 0) and (Row < Length(FCellData[Col])) and
     (FCellData[Col, Row] <> nil) then
    Result := FCellData[Col, Row]
  else
    Result := FEmptyCelica;
end;

procedure TdlgPlahta.SetPodatkiCelice(Col, Row: Integer; const Naz: string; Stat, B, P, R, D: Integer; const S, Z: string; X1, X2, Y1, Y2: Integer);
begin
  if (Col < 0) or (Row < 0) then Exit;
  if (Col >= Length(FCellData)) or (Row >= Length(FCellData[Col])) then
    EnsureCellDataSize;
  if (Col >= Length(FCellData)) or (Row >= Length(FCellData[Col])) then Exit;

  if (Stat = 0) and (Naz = '') and (B = 0) and (P = 0) and (R = 0) and (D = 0) then
  begin
    if FCellData[Col, Row] <> nil then
      FCellData[Col, Row].Update('', 0, 0, 0, 0, 0, '', '', 0, 0, 0, 0);
  end
  else
  begin
    if FCellData[Col, Row] <> nil then
      FCellData[Col, Row].Update(Naz, Stat, B, P, R, D, S, Z, X1, X2, Y1, Y2)
    else
      FCellData[Col, Row] := TPodatkiCelice.Create(Naz, Stat, B, P, R, D, S, Z, X1, X2, Y1, Y2);
  end;
end;

procedure TdlgPlahta.PobrisiMrezo;
var x,y, OldRows, OldCols, OldFixedRows, OldFixedCols : integer;
begin
{  if cbLezisca.Checked then
    mreza.DefaultRowHeight := 16
  else
    mreza.DefaultRowHeight := 17;  }

  DragPodatki := nil;
  Dragging := False;

  for x := 0 to High(FCellData) do
    for y := 0 to High(FCellData[x]) do
      if FCellData[x, y] <> nil then
      begin
        FCellData[x, y].Free;
        FCellData[x, y] := nil;
      end;
  SetLength(FCellData, 0);
  SetLength(FRowPosebni, 0);

  OldRows := mreza.RowCount;
  OldCols := mreza.ColCount;
  OldFixedRows := mreza.FixedRows;
  OldFixedCols := mreza.FixedCols;
  mreza.RowCount := 1;
  mreza.ColCount := 1;
  mreza.Cells[0, 0] := '';
  mreza.Objects[0, 0] := nil;
  if OldRows > 1 then
    mreza.RowCount := OldRows;
  if OldCols > 1 then
    mreza.ColCount := OldCols;
  if (OldFixedRows > 0) and (OldFixedRows < mreza.RowCount) then
    mreza.FixedRows := OldFixedRows;
  if (OldFixedCols > 0) and (OldFixedCols < mreza.ColCount) then
    mreza.FixedCols := OldFixedCols;

  for y := 0 to mreza.RowCount - 1 do begin
    if mreza.Cells[0, y] <> '' then
      mreza.Cells[0, y] := '';
    if mreza.Objects[0, y] <> nil then
      mreza.Objects[0, y] := nil;
  end;
  for x := 1 to mreza.ColCount - 1 do
    for y := 0 to mreza.RowCount - 1 do begin
      if mreza.Cells[x, y] <> '' then
        mreza.Cells[x, y] := '';
      if (y < FixRow) and (mreza.Objects[x, y] <> nil) then
        mreza.Objects[x, y] := nil;
    end;

  if PlahtaMreza_prm OR (Oblika_kred=2) then begin
    if mreza.RowCount > 0 then
      Mreza.RowHeights[0]:=38;
    if mreza.RowCount > 1 then
      Mreza.RowHeights[1]:=17;
    if mreza.RowCount > 2 then
      Mreza.RowHeights[2]:=17;

    Mreza.DefaultColWidth := Mreza.DefaultColWidth;
    Mreza.ColWidths[0] := Col_0_Width;
  end;
end;

procedure TdlgPlahta.PosodobiNavigacijskeGumbe(ACol, ARow: Integer);
var
  CanLeft, CanRight, CanUp, CanDown: Boolean;
begin
  CanLeft := (Mreza.ColCount > Mreza.FixedCols) and (ACol > Mreza.FixedCols);
  CanRight := (Mreza.ColCount > Mreza.FixedCols) and (ACol < Mreza.ColCount - 1);
  CanUp := (Mreza.RowCount > FixRow) and (ARow > FixRow);
  CanDown := (Mreza.RowCount > FixRow) and (ARow < Mreza.RowCount - 1);

  sbL1.Enabled := CanLeft;
  sbL.Enabled := CanLeft;
  sbR.Enabled := CanRight;
  sbR1.Enabled := CanRight;

  sbU1.Enabled := CanUp;
  sbU.Enabled := CanUp;
  sbD.Enabled := CanDown;
  sbD1.Enabled := CanDown;
end;

procedure TdlgPlahta.PostaviStProsto;
type
  TKapacitetaInfo = record
    Kapaciteta, Prosto, Blok, Ponudbe, S_Opcije: Integer;
  end;
var x,y, Y_obr, lStat, lNerazp : integer;
    Kapac,Zas,Prost,Blok,Ponud,S_Opci,IndKvota : integer;
    CurrPog, CurrZas,CurrZak, R,Z : integer;
    RowValid, RowCountKapac : array of Boolean;
    KapacMap : TDictionary<Int64, TKapacitetaInfo>;
    KInfo : TKapacitetaInfo;
    KKey : Int64;

  function KapacKey(ObratId, DatumInt: Integer): Int64; inline;
  begin
    Result := (Int64(ObratId) shl 32) or Cardinal(DatumInt);
  end;

  procedure Doloci_Y_obrata;
  var
    y : integer;
  begin
    Y_obr := 1;
    for y:=1 to FixRow do begin
      if Integer(mreza.Objects[0,y])= sqlObratiKapSTR_MESTO_ID.AsInteger then
        Y_obr := y;
    end;
  end;

  procedure ObdelajKapaciteteIzInvertov;
  var
    x : integer;
  begin
    for x:=1 to mreza.colcount-1 do begin

      Kapac := 0; Zas := 0; Prost := 0; Blok := 0; Ponud := 0; S_Opci := 0;
      if (KapacMap <> nil) and KapacMap.TryGetValue(KapacKey(sqlObratiKapSTR_MESTO_ID.AsInteger, Integer(mreza.Objects[x,0])), KInfo) then begin
        Kapac := KInfo.Kapaciteta;
        Prost := KInfo.Prosto;
        Blok  := KInfo.Blok;
        Ponud := KInfo.Ponudbe;
        S_Opci := KInfo.S_Opcije;
      end;

      if ShowBlok then
        Prost := Prost-Blok;

      if (Pos('U',CrkeStatusa)>0) and (dlgPlahta_DP.cbStatusiRez.Checked[Pos('U',CrkeStatusa)-1]) then
        Prost := Prost-Ponud;

      if (Pos('V',CrkeStatusa)>0) and (dlgPlahta_DP.cbStatusiRez.Checked[Pos('V',CrkeStatusa)-1]) then
        Prost := Prost-S_Opci;

//      if ZasedTP_Blok_prm then begin
//        mreza.cells[x,Y_obr]:=IntToStr(Prost-Blok);
//        mreza.objects[x,Y_obr]:=TObject(Integer(Prost-Blok));
//      end
//      else begin
        mreza.cells[x,Y_obr]:=IntToStr(Prost);
        mreza.objects[x,Y_obr]:=TObject(Integer(Prost));
//      end;
    end;
  end;

//  procedure ObdelajKapaciteteIzPlahte;
//  var
//    x,y : integer;
//  begin
//    if (Oblika_kred=2) then begin
//
//      for x:=1 to mreza.colcount-1 do begin
//
//        Kapac := 0; Zas := 0; Prost := 0; Blok := 0;
//        if sqlKapaciteta.Locate('OBRAT_ID;DATUM',VarArrayOf([sqlObratiKapSTR_MESTO_ID.AsInteger, Integer(mreza.Objects[x,0])]),[]) then begin
//          Kapac := sqlKapacitetaKAPACITETA.AsInteger;
//          Blok  := sqlKapacitetaBLOK.AsInteger;
//        end;
//
//        CurrPog := -1;
//        CurrZas := 0;
//        CurrZak:= 0;
//
//        for y:=FixRow to mreza.rowcount-1 do begin
//
//          if (GetPodatkiCelice(x,y).status <> 99) AND (mreza.objects[0,y]<>TObject(0))
//                                                               AND (Integer(mreza.Objects[0,y])<=100) then begin
//
//            if (GetPodatkiCelice(x,y).status <> 0) AND
//               (GetPodatkiCelice(x,y).status <> 98) AND
//               (GetPodatkiCelice(x,y).zaseda <> 'X') then begin
//
//              if Sumiraj_kred = 1 then begin
//
//                if Pos('/',mreza.cells[x,y]) <> 0 then begin
//                  R := StrToInt(Copy(mreza.cells[x,y], 1, Pos('/',mreza.cells[x,y])-1));
//                  Z := StrToInt(Copy(mreza.cells[x,y], Pos('/',mreza.cells[x,y])+1, Length(mreza.cells[x,y])-Pos('/',mreza.cells[x,y])));
//                  if Z > R then Zas := Zas + Z
//                           else Zas := Zas + R;
//                end
//                else
//                  if StrToInt(mreza.cells[x,y]) > 0 then
//                    Zas := Zas + StrToInt(mreza.cells[x,y]);
//
//
//              end
//              else begin
//                if Pos('/',mreza.cells[x,y]) <> 0 then begin
//                  R := StrToInt(Copy(mreza.cells[x,y], 1, Pos('/',mreza.cells[x,y])-1));
//                  Z := StrToInt(Copy(mreza.cells[x,y], Pos('/',mreza.cells[x,y])+1, Length(mreza.cells[x,y])-Pos('/',mreza.cells[x,y])));
//                  Zas := Zas + R;
//                end
//                else
//                  Zas := Zas + StrToInt(mreza.cells[x,y]);
//              end;
//            end;
//          end;
//
//        end;
//
//  //      if Integer(mreza.Objects[x,1]) <> 0 then
//  //        mreza.cells[x,1] := IntToStr(Zas);
//
//        if ZasedTP_Blok_prm then begin
//          mreza.cells[x,Y_obr]:=IntToStr(Kapac-Zas-Blok);
//          mreza.objects[x,Y_obr]:=TObject(Integer(Kapac-Zas-Blok));
//        end
//        else begin
//          mreza.cells[x,Y_obr]:=IntToStr(Kapac-Zas);
//          mreza.objects[x,Y_obr]:=TObject(Integer(Kapac-Zas));
//        end;
//      end;
//    end
//    else begin
//      for x:=1 to mreza.colcount-1 do begin
//
//        Kapac := 0; Zas := 0; Prost := 0;
//
//        for y:=FixRow to mreza.rowcount-1 do begin
//
//          if (GetPodatkiCelice(x,y).status <> 99) AND (mreza.objects[0,y]<>TObject(0)) AND
//             ( (not cbPosebni.Checked) OR
//               (cbPosebni.Checked AND (Pos('/',mreza.cells[0,y])<=Cifre_TP+1))
//              ) then begin
//
//
//            if ( not ((mreza.cells[0,y]='') AND (Integer(mreza.Objects[0,y]) mod 100000 = 999)) ) then
//              Inc(Kapac);
//
//            if (GetPodatkiCelice(x,y).status <> 0) AND (GetPodatkiCelice(x,y).status <> 98) then
//              Inc(Zas);
//
//          end;
//
//        end;
//
//        {if Integer(mreza.Objects[x,1]) <> 0 then
//          mreza.cells[x,1] := IntToStr(-Integer(mreza.Objects[x,1]));}
//
//        mreza.cells[x,Y_obr]:=IntToStr( (Kapac-Zas) -Integer(mreza.Objects[x,1]) );
//        mreza.objects[x,Y_obr]:=TObject(Integer(Kapac-Zas) -Integer(mreza.Objects[x,1]));
//      end;
//
//    end;
//  end;

begin
  KapacMap := nil;
  if sqlKapaciteta.Active and ((Oblika_kred = 2) or (PlahtaKapacitaVsehObr_prm and Plahta1KapacitaVsehObr_prm)) then begin
    KapacMap := TDictionary<Int64, TKapacitetaInfo>.Create;
    sqlKapaciteta.DisableControls;
    try
      sqlKapaciteta.First;
      while not sqlKapaciteta.Eof do begin
        KKey := KapacKey(sqlKapacitetaOBRAT_ID.AsInteger, Trunc(sqlKapacitetaDATUM.AsDateTime));
        if not KapacMap.ContainsKey(KKey) then begin
          KInfo.Kapaciteta := sqlKapacitetaKAPACITETA.AsInteger;
          KInfo.Prosto     := sqlKapacitetaPROSTO.AsInteger;
          KInfo.Blok       := sqlKapacitetaBLOK.AsInteger;
          KInfo.Ponudbe    := sqlKapacitetaPONUDBE.AsInteger;
          KInfo.S_Opcije   := sqlKapacitetaS_OPCIJE.AsInteger;
          KapacMap.Add(KKey, KInfo);
        end;
        sqlKapaciteta.Next;
      end;
    finally
      sqlKapaciteta.EnableControls;
    end;
  end;

  try
  if PlahtaKapacitaVsehObr_prm AND ((Oblika_kred=2) OR Plahta1KapacitaVsehObr_prm) then begin
    sqlObratiKap.First;
    while not sqlObratiKap.EOF do begin

       Doloci_Y_obrata;

       if (sqlObratiKapSTR_MESTO_ID.AsInteger <> TekociObrat) then
         ObdelajKapaciteteIzInvertov;

//       if (sqlObratiKapSTR_MESTO_ID.AsInteger = TekociObrat) then
//         ObdelajKapaciteteIzPlahte
//       else
//         ObdelajKapaciteteIzInvertov;


      sqlObratiKap.Next;
    end;
  end;

{  else if (Oblika_kred=2) AND ZasedTP_Blok_prm then begin
      !!!!!!

  end  }

  if Oblika_kred=2 then begin
    for x:=1 to mreza.colcount-1 do begin

      Kapac := 0; Zas := 0; Prost := 0;  Blok := 0; Ponud := 0; S_Opci := 0; IndKvota := 0;
      if (KapacMap <> nil) and KapacMap.TryGetValue(KapacKey(TekociObrat, Integer(mreza.Objects[x,0])), KInfo) then begin
        Kapac := KInfo.Kapaciteta;
        Blok  := KInfo.Blok;
        Ponud := KInfo.Ponudbe;
//        S_Opci := KInfo.S_Opcije;
      end;

      CurrPog := -1;
      CurrZas := 0;
      CurrZak:= 0;

      for y:=FixRow to mreza.rowcount-1 do begin

// Igor 05.02.2013 >> OK
        if (GetPodatkiCelice(x,y).status <> 99) AND (mreza.objects[0,y]<>TObject(0))
                                                             AND (Integer(mreza.Objects[0,y])<=100) then begin
// Igor 05.02.2013 <<

          if (GetPodatkiCelice(x,y).status <> 0) AND
             (GetPodatkiCelice(x,y).status <> 98) AND
             (GetPodatkiCelice(x,y).zaseda <> 'X') then begin

// Igor 11.12.2013 >>
            if Sumiraj_kred = 1 then begin

              if Pos('/',mreza.cells[x,y]) <> 0 then begin
                R := StrToInt(Copy(mreza.cells[x,y], 1, Pos('/',mreza.cells[x,y])-1));
                Z := StrToInt(Copy(mreza.cells[x,y], Pos('/',mreza.cells[x,y])+1, Length(mreza.cells[x,y])-Pos('/',mreza.cells[x,y])));
//                if Z > R then Zas := Zas + Z
//                         else Zas := Zas + R;
                if (GetPodatkiCelice(x,y).status = 4) AND (GetPodatkiCelice(x,y).dolocilo = 0) then begin //individualni:   druga cifra je koliko mora biti še prosto, da bi napolnili z individualnimi rezervacijami do kvote
                  Zas := Zas + R;
                  if Z > R then
                    IndKvota := Z - R;
                end
                else begin
                  Zas := Zas + R;
//                  if Z > R then Zas := Zas + Z
//                           else Zas := Zas + R;
                end;
              end
              else
                if StrToInt(mreza.cells[x,y]) > 0 then
                  Zas := Zas + StrToInt(mreza.cells[x,y]);


            {  if CurrPog <> GetPodatkiCelice(x,y).Dolocilo then begin

                if CurrPog <> -1 then begin
                  if CurrZak > CurrZas then
                    Zas := Zas + CurrZak
                  else
                    Zas := Zas + CurrZas;
                end;

                CurrPog := GetPodatkiCelice(x,y).Dolocilo;
                CurrZas := 0;
                CurrZak := 0;
              end;

              if Pos('/',mreza.cells[x,y]) <> 0 then begin
                R := StrToInt(Copy(mreza.cells[x,y], 1, Pos('/',mreza.cells[x,y])-1));
                Z := StrToInt(Copy(mreza.cells[x,y], Pos('/',mreza.cells[x,y])+1, Length(mreza.cells[x,y])-Pos('/',mreza.cells[x,y])));
                CurrZak := CurrZak + Z;
                CurrZas := CurrZas + R;
              end
              else if GetPodatkiCelice(x,y).Zaseda='Z' then
                CurrZak := CurrZak + StrToInt(mreza.cells[x,y])
              else
                CurrZas := CurrZas + StrToInt(mreza.cells[x,y]);  }


            end
            else begin

              if not MsSql then begin

                Zas := Zas + StrToInt(GetPodatkiCelice(x,y).zaseda);

                if (Pos('/',mreza.cells[x,y]) <> 0) AND (GetPodatkiCelice(x,y).status = 4)
                                                    AND (GetPodatkiCelice(x,y).dolocilo = 0) then begin
                  //individualni:   druga cifra je koliko mora biti še prosto, da bi napolnili z individualnimi rezervacijami do kvote
                  R := StrToInt(Copy(mreza.cells[x,y], 1, Pos('/',mreza.cells[x,y])-1));
                  Z := StrToInt(Copy(mreza.cells[x,y], Pos('/',mreza.cells[x,y])+1, Length(mreza.cells[x,y])-Pos('/',mreza.cells[x,y])));
                  if Z > R then
                    IndKvota := Z - R;
                end;

              end
              else begin

                if Pos('/',mreza.cells[x,y]) <> 0 then begin
                  R := StrToInt(Copy(mreza.cells[x,y], 1, Pos('/',mreza.cells[x,y])-1));
                  Z := StrToInt(Copy(mreza.cells[x,y], Pos('/',mreza.cells[x,y])+1, Length(mreza.cells[x,y])-Pos('/',mreza.cells[x,y])));
                  {if Z > R then Zas := Zas + Z
                  else Zas := Zas + R;}
                  Zas := Zas + R;
                end
                else
                  Zas := Zas + StrToInt(mreza.cells[x,y]);

              end;

//              if Pos('/',mreza.cells[x,y]) <> 0 then begin
//                R := StrToInt(Copy(mreza.cells[x,y], 1, Pos('/',mreza.cells[x,y])-1));
//                Z := StrToInt(Copy(mreza.cells[x,y], Pos('/',mreza.cells[x,y])+1, Length(mreza.cells[x,y])-Pos('/',mreza.cells[x,y])));
//
//                if GetPodatkiCelice(x,y).status in [1,2] {mice,grups} then
//                  Zas := Zas + Z
//                else
//                  Zas := Zas + R;
////                Zas := Zas + R;
//
//                if GetPodatkiCelice(x,y).status = 4 then begin //individualni:   druga cifra je koliko mora biti še prosto, da bi napolnili z individualnimi rezervacijami do kvote
//                  if Z > R then
//                    IndKvota := Z - R;
//                end;
//              end
//              else
//                Zas := Zas + StrToInt(mreza.cells[x,y]);

            end;
// Igor 11.12.2013 <<
          end;
        end;

      end;

// Igor 11.12.2013 >>
  {    if Sumiraj_kred = 1 then begin
        if CurrZak > CurrZas then
          Zas := Zas + CurrZak
        else
          Zas := Zas + CurrZas;
      end;  }
// Igor 11.12.2013 >>


//      if Integer(mreza.Objects[x,1]) <> 0 then
        mreza.cells[x,FixRow-2{1}] := IntToStr(Zas);


      Prost := Kapac-Zas;
      if ShowBlok then
        Prost := Prost-Blok;

// 11.06.2020 -osnovi sql spremenjen in dinamièno prikazuje rezervacije glede dna izbrane statuse
//      if not dlgPlahta_DP.cbStatusiRez.Checked[Pos('U',CrkeStatusa)-1] then
//        Prost := Prost + Ponud;

      if (Pos('V',CrkeStatusa)>0) and (dlgPlahta_DP.cbStatusiRez.Checked[Pos('V',CrkeStatusa)-1]) then
        Prost := Prost-S_Opci;

      mreza.cells[x,FixRow-1{2}]:=IntToStr(Prost);
      mreza.objects[x,FixRow-1{2}]:=TObject(Integer(Prost));
      if IndKvota<>0 then
        mreza.cells[x,FixRow-1{2}] := mreza.cells[x,FixRow-1{2}] + '/' + IntToStr(Prost-IndKvota);


//      if ZasedTP_Blok_prm then begin
//        mreza.cells[x,FixRow-1{2}]:=IntToStr(Kapac-Zas-Blok);
//        mreza.objects[x,FixRow-1{2}]:=TObject(Integer(Kapac-Zas-Blok));
//        if IndKvota<>0 then
//          mreza.cells[x,FixRow-1{2}] := mreza.cells[x,FixRow-1{2}] + '/' + IntToStr(Kapac-Zas-Blok-IndKvota);
//      end
//      else begin
//        mreza.cells[x,FixRow-1{2}]:=IntToStr(Kapac-Zas);
//        mreza.objects[x,FixRow-1{2}]:=TObject(Integer(Kapac-Zas));
//        if IndKvota<>0 then
//          mreza.cells[x,FixRow-1{2}] := mreza.cells[x,FixRow-1{2}] + '/' + IntToStr(Kapac-Zas-IndKvota);
//      end;
    end;
  end
  else begin
    SetLength(RowValid, mreza.rowcount);
    SetLength(RowCountKapac, mreza.rowcount);
    for y := FixRow to mreza.rowcount - 1 do begin
      RowValid[y] := (mreza.objects[0, y] <> TObject(0)) and
                     ((not cbPosebni.Checked) or
                      (cbPosebni.Checked and (not IsRowPosebni(y))));
      RowCountKapac[y] := RowValid[y] and
                          (not ((mreza.cells[0, y] = '') and (Integer(mreza.Objects[0, y]) mod 100000 = 999)));
    end;

    for x:=1 to mreza.colcount-1 do begin

      Kapac := 0; Zas := 0; Prost := 0;

      for y:=FixRow to mreza.rowcount-1 do begin
        if RowValid[y] then begin
          lStat := GetPodatkiCelice(x, y).status;
          if lStat <> 99 then begin
            if RowCountKapac[y] then
              Inc(Kapac);
            if (lStat <> 0) and (lStat <> 98) then
              Inc(Zas);
          end;
        end;
      end;

      lNerazp := Integer(mreza.Objects[x,FixRow-2{1}]);
      if lNerazp <> 0 then
        mreza.cells[x,FixRow-2{1}] := IntToStr(-lNerazp);

      mreza.cells[x,FixRow-1{2}]:=IntToStr((Kapac - Zas) - lNerazp);
      mreza.objects[x,FixRow-1{2}]:=TObject(Integer(Kapac - Zas) - lNerazp);
    end;
  end;
  finally
    KapacMap.Free;
  end;
end;


procedure TdlgPlahta.PostaviX_koordinato;
var
  X,MaxDni : Integer;
  Dan : TDateTime;

  procedure PostaviNedelje;
  var
    I : Integer;
  begin
    for I:=FixRow to mreza.rowcount do begin
      if (Integer(mreza.objects[0,I])<>0) OR (Oblika_kred=2) then
        mreza.cells[X,I] := '    |';
    end;
  end;

begin
  MaxDni := Trunc(Datum_Do) - Trunc(Datum_Od) + 1;
  Dan := Datum_Od;

  for X:=1 to MaxDni do begin
    mreza.cells[X,0] := FormatDateTime('dd.mm.',Dan);
    mreza.objects[X,0]:=TObject(Integer(Trunc(Dan)));

    if ((not PlahtaMreza_prm) OR (Oblika_kred=2)) AND (DayOfWeek(Dan) = 1) then
      PostaviNedelje;

    Dan := Dan + 1;
  end;
  mreza.colcount:=MaxDni+1;
end;

procedure TdlgPlahta.PostaviMrezo;

  procedure PostaviY_koordinato;
  var
    Y,TekocaKat,TekociTip,TekoceNadstropje: Integer;
    Stavek,Tip,Soba,TekociRajon,lRajon : string;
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
      Stavek := 'select P.*, TIP_PROSTOR.KATEGORIJA_ID, TIP_PROSTOR.NAZIV, TIP_PROSTOR.SORT_ID, TIP_PROSTOR.VRSTA_PROSTORA '+
                'from ( '+
                'select TIP_PROSTOR_ID,PROSTOR_ID,STATUS_PROSTOR,NADSTROPJE,OZNAKA,OZNAKA_PLAHTA,OPIS_LEGE,OPREMA '+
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
{
select PROSTOR.TIP_PROSTOR_ID,
                       PROSTOR.PROSTOR_ID,PROSTOR.STATUS_PROSTOR,
                       PROSTOR.NADSTROPJE,PROSTOR.OZNAKA,PROSTOR.OZNAKA_PLAHTA,
       TIP_PROSTOR.KATEGORIJA_ID, TIP_PROSTOR.NAZIV, --TIP_PROSTOR_SORT.SORT_ID,TIP_PROSTOR.SORT_ID,
       coalesce(TIP_PROSTOR_SORT.SORT_ID,TIP_PROSTOR.SORT_ID) as SORT_ID,
       TIP_PROSTOR.VRSTA_PROSTORA
                  from PROSTOR
                       inner join TIP_PROSTOR on TIP_PROSTOR.VRSTA_PROSTORA = PROSTOR.VRSTA_PROSTORA
                                             and TIP_PROSTOR.TIP_PROSTOR_ID = PROSTOR.TIP_PROSTOR_ID
                                             and (TIP_PROSTOR.KATEGORIJA_ID = :Kat OR 0 = :Kat)
                       left outer join TIP_PROSTOR_SORT on TIP_PROSTOR_SORT.OBRAT_ID = PROSTOR.OBRAT_ID
                                                       and TIP_PROSTOR_SORT.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID
                 where PROSTOR.OBRAT_ID = :Obrat
order by coalesce(TIP_PROSTOR_SORT.SORT_ID,TIP_PROSTOR.SORT_ID)--,PROSTOR.RAJON,PROSTOR.PROSTOR_ID                    }

      Stavek := 'select PROSTOR.TIP_PROSTOR_ID,PROSTOR.PROSTOR_ID,PROSTOR.STATUS_PROSTOR,'+
                       'PROSTOR.NADSTROPJE,PROSTOR.OZNAKA,PROSTOR.OZNAKA_PLAHTA,PROSTOR.OPIS_LEGE,PROSTOR.OPREMA,PROSTOR.RAJON, TIP_PROSTOR.KATEGORIJA_ID, TIP_PROSTOR.NAZIV, '+
                       'coalesce(TIP_PROSTOR_SORT.SORT_ID,TIP_PROSTOR.SORT_ID) as SORT_ID, TIP_PROSTOR.VRSTA_PROSTORA '+
                  'from PROSTOR '+
                       'inner join TIP_PROSTOR on TIP_PROSTOR.VRSTA_PROSTORA = PROSTOR.VRSTA_PROSTORA '+
                                          '  and TIP_PROSTOR.TIP_PROSTOR_ID = PROSTOR.TIP_PROSTOR_ID '+
                                          '  and (TIP_PROSTOR.KATEGORIJA_ID = :Kat OR 0 = :Kat) '+
                       'left outer join TIP_PROSTOR_SORT on TIP_PROSTOR_SORT.OBRAT_ID = PROSTOR.OBRAT_ID '+
                                                      ' and TIP_PROSTOR_SORT.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID '+
                 'where PROSTOR.OBRAT_ID = :Obrat ';

      if not (PlahtaPosebProstori_prm AND cbPosebni.Checked) then
        Stavek := Stavek + ' and PROSTOR.VRSTA_PROSTORA=0 ';

      if PoKategorijah>0 then begin
        if rgSort.ItemIndex = 0 then
          Stavek := Stavek + 'order by TIP_PROSTOR.KATEGORIJA_ID, PROSTOR.PROSTOR_ID'
        else if rgSort.ItemIndex = 3 then     // prosto
          Stavek := Stavek + 'order by PROSTOR.PROSTOR_ID'
        else if rgSort.ItemIndex = 2 then begin
          if Tip_prostor_sort_prm then
            Stavek := Stavek + 'order by TIP_PROSTOR.KATEGORIJA_ID,coalesce(TIP_PROSTOR_SORT.SORT_ID,TIP_PROSTOR.SORT_ID),PROSTOR.RAJON,PROSTOR.PROSTOR_ID'
          else
            Stavek := Stavek + 'order by TIP_PROSTOR.KATEGORIJA_ID,PROSTOR.TIP_PROSTOR_ID,PROSTOR.RAJON,PROSTOR.PROSTOR_ID';
        end
        else begin
          if Tip_prostor_sort_prm then
            Stavek := Stavek + 'order by TIP_PROSTOR.KATEGORIJA_ID,coalesce(TIP_PROSTOR_SORT.SORT_ID,TIP_PROSTOR.SORT_ID),PROSTOR.PROSTOR_ID'
          else
            Stavek := Stavek + 'order by TIP_PROSTOR.KATEGORIJA_ID,PROSTOR.TIP_PROSTOR_ID,PROSTOR.PROSTOR_ID';
        end;

      end
      else begin
        if rgSort.ItemIndex = 0 then
          Stavek := Stavek + 'order by PROSTOR.PROSTOR_ID'
        else if rgSort.ItemIndex = 3 then     // prosto
          Stavek := Stavek + 'order by PROSTOR.PROSTOR_ID'
        else if rgSort.ItemIndex = 2 then begin
          if Tip_prostor_sort_prm then
            Stavek := Stavek + 'order by coalesce(TIP_PROSTOR_SORT.SORT_ID,TIP_PROSTOR.SORT_ID),PROSTOR.RAJON,PROSTOR.PROSTOR_ID'
          else
            Stavek := Stavek + 'order by PROSTOR.TIP_PROSTOR_ID,PROSTOR.RAJON,PROSTOR.PROSTOR_ID';
        end
        else begin
          if Tip_prostor_sort_prm then
            Stavek := Stavek + 'order by coalesce(TIP_PROSTOR_SORT.SORT_ID,TIP_PROSTOR.SORT_ID),PROSTOR.PROSTOR_ID'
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
    TekociRajon := '';
    if sqlSobe.FindField('RAJON') <> nil then
      TekociRajon := sqlSobe.FieldByName('RAJON').AsString;

    while not(sqlSobe.EOF) do begin

      if PoKategorijah=2 then begin
        if TekocaKat <> sqlSobeKATEGORIJA_ID.AsInteger then begin
          Y := Y + 1;
          TekocaKat := sqlSobeKATEGORIJA_ID.AsInteger;
        end;
      end
      else if PoKategorijah in [0, 1] then begin
        if rgSort.ItemIndex = 0 then begin
          if TekoceNadstropje <> sqlSobeNADSTROPJE.AsInteger then begin
            Y := Y + 1;
            TekoceNadstropje := sqlSobeNADSTROPJE.AsInteger;
          end;
        end
        else if rgSort.ItemIndex = 2 then begin
          lRajon := '';
          if sqlSobe.FindField('RAJON') <> nil then
            lRajon := sqlSobe.FieldByName('RAJON').AsString;
          if (TekociTip <> sqlSobeTIP_PROSTOR_ID.AsInteger) or (TekociRajon <> lRajon) then begin
            Y := Y + 1;
            TekociTip := sqlSobeTIP_PROSTOR_ID.AsInteger;
            TekociRajon := lRajon;
          end;
        end
        else if rgSort.ItemIndex <> 3 then begin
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

      if (PrnOznakaSobe_prm OR (sqlSobeVRSTA_PROSTORA.AsInteger<>0)) AND (sqlSobeOZNAKA.AsString <> '') then
        Soba := sqlSobeOZNAKA.AsString
      else
        Soba := IntToStr(sqlSobe['PROSTOR_ID']);

      if mreza.DefaultRowHeight >= 10 then begin
        if sqlSobeOZNAKA_PLAHTA.AsString <> '' then
          mreza.cells[0,Y] := sqlSobeOZNAKA_PLAHTA.AsString
        else
          mreza.cells[0,Y] := IntToZeroStr(sqlSobe['TIP_PROSTOR_ID'],Cifre_TP)+'/'+Tip+
                              LeftPadChr(Soba,5,' ');

        if Recepcija_prm='KRKA_ZDR' then
          mreza.cells[0,Y] := PadChr(mreza.cells[0,Y], Cifre_TP+PlahtaOznakaTip_prm+5+10 , ' ') +
                              sqlsobeOPIS_LEGE.AsString + ' ' + sqlsobeOPREMA.AsString;


      end
      else
        mreza.cells[0,Y] := '';

      mreza.objects[0,Y]:=TObject(Integer(sqlSobe['KATEGORIJA_ID'] * 100000 + sqlSobe['PROSTOR_ID']));
      mreza.objects[0,Y]:=TObject(Integer(sqlSobe['TIP_PROSTOR_ID'] * 100000 + sqlSobe['PROSTOR_ID']));
//      mreza.objects[0,Y]:=TObject(Integer(sqlSobe['PROSTOR_ID']));

      if Y >= Length(FRowPosebni) then
        SetLength(FRowPosebni, Y + 64);
      FRowPosebni[Y] := sqlSobeVRSTA_PROSTORA.AsInteger <> 0;

      Y := Y + 1;

      sqlSobe.next;
    end;

    if Y <= FixRow then
      Y := FixRow + 1;
    SetLength(FRowPosebni, Y);
    mreza.rowcount:=Y;

    sqlsobe.Close;
  end;


  function Stevilo_Lezisc_str : string;
  begin
    if PlahtaKapacSobePomLez_prm then
      Result := 'TIP_PROSTOR.ST_LEZISC + TIP_PROSTOR.ST_POM_LEZISC '
    else
      Result := 'TIP_PROSTOR.ST_LEZISC ';
  end;

  procedure PostaviY_koordinato_Lezi;
  var
    I,Y,TekocaKat,TekociTip,TekoceNadstropje: Integer;
    Stavek,Tip,Soba,TekociRajon,lRajon : string;
  begin
    sqlSobe.Close;

    if cbOdmakniZ.Checked then begin
      Stavek := 'select P.* '+
                'from ( '+
                'select PROSTOR.TIP_PROSTOR_ID,PROSTOR.PROSTOR_ID,'+
                       Stevilo_Lezisc_str+' as STATUS_PROSTOR,PROSTOR.OPIS_LEGE,PROSTOR.OPREMA,'+
                       'PROSTOR.NADSTROPJE,PROSTOR.OZNAKA,PROSTOR.OZNAKA_PLAHTA,PROSTOR.RAJON, TIP_PROSTOR.KATEGORIJA_ID, TIP_PROSTOR.NAZIV, TIP_PROSTOR.SORT_ID, TIP_PROSTOR.VRSTA_PROSTORA '+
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
      Stavek := 'select PROSTOR.TIP_PROSTOR_ID,PROSTOR.PROSTOR_ID,'+
                       Stevilo_Lezisc_str+' as STATUS_PROSTOR,PROSTOR.OPIS_LEGE,PROSTOR.OPREMA,'+
                       'PROSTOR.NADSTROPJE,PROSTOR.OZNAKA,PROSTOR.OZNAKA_PLAHTA,PROSTOR.RAJON, TIP_PROSTOR.KATEGORIJA_ID, TIP_PROSTOR.NAZIV,'+
                       'coalesce(TIP_PROSTOR_SORT.SORT_ID,TIP_PROSTOR.SORT_ID) as SORT_ID, TIP_PROSTOR.VRSTA_PROSTORA '+
                  'from PROSTOR '+
                       'inner join TIP_PROSTOR on TIP_PROSTOR.VRSTA_PROSTORA = PROSTOR.VRSTA_PROSTORA '+
                                          '  and TIP_PROSTOR.TIP_PROSTOR_ID = PROSTOR.TIP_PROSTOR_ID '+
                                          '  and (TIP_PROSTOR.KATEGORIJA_ID = :Kat OR 0 = :Kat) '+
                       'left outer join TIP_PROSTOR_SORT on TIP_PROSTOR_SORT.OBRAT_ID = PROSTOR.OBRAT_ID '+
                                                      ' and TIP_PROSTOR_SORT.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID '+
                 'where PROSTOR.OBRAT_ID = :Obrat '+
                  ' and PROSTOR.VRSTA_PROSTORA=0 ';
      if rgSort.ItemIndex = 0 then
        Stavek := Stavek + 'order by PROSTOR.PROSTOR_ID'
      else if rgSort.ItemIndex = 2 then begin
        if Tip_prostor_sort_prm then
          Stavek := Stavek + 'order by coalesce(TIP_PROSTOR_SORT.SORT_ID,TIP_PROSTOR.SORT_ID),PROSTOR.RAJON,PROSTOR.PROSTOR_ID'
        else
          Stavek := Stavek + 'order by PROSTOR.TIP_PROSTOR_ID,PROSTOR.RAJON,PROSTOR.PROSTOR_ID';
      end
      else begin
        if Tip_prostor_sort_prm then
          Stavek := Stavek + 'order by coalesce(TIP_PROSTOR_SORT.SORT_ID,TIP_PROSTOR.SORT_ID),PROSTOR.PROSTOR_ID'
        else
          Stavek := Stavek + 'order by PROSTOR.TIP_PROSTOR_ID,PROSTOR.PROSTOR_ID';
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
    TekociRajon := '';
    if sqlSobe.FindField('RAJON') <> nil then
      TekociRajon := sqlSobe.FieldByName('RAJON').AsString;

    while not(sqlSobe.EOF) do begin

      if PoKategorijah=2 then begin
        if TekocaKat <> sqlSobeKATEGORIJA_ID.AsInteger then begin
          Y := Y + 1;
          TekocaKat := sqlSobeKATEGORIJA_ID.AsInteger;
        end;
      end
      else if PoKategorijah in [0, 1] then begin
        if rgSort.ItemIndex = 0 then begin
          if TekoceNadstropje <> sqlSobeNADSTROPJE.AsInteger then begin
            Y := Y + 1;
            TekoceNadstropje := sqlSobeNADSTROPJE.AsInteger;
          end;
        end
        else if rgSort.ItemIndex = 2 then begin
          lRajon := '';
          if sqlSobe.FindField('RAJON') <> nil then
            lRajon := sqlSobe.FieldByName('RAJON').AsString;
          if (TekociTip <> sqlSobeTIP_PROSTOR_ID.AsInteger) or (TekociRajon <> lRajon) then begin
            Y := Y + 1;
            TekociTip := sqlSobeTIP_PROSTOR_ID.AsInteger;
            TekociRajon := lRajon;
          end;
        end
        else if rgSort.ItemIndex <> 3 then begin
          if TekociTip <> sqlSobeTIP_PROSTOR_ID.AsInteger then begin
            Y := Y + 1;
            TekociTip := sqlSobeTIP_PROSTOR_ID.AsInteger;
          end;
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

        if (PrnOznakaSobe_prm OR (sqlSobeVRSTA_PROSTORA.AsInteger<>0)) AND (sqlSobeOZNAKA.AsString <> '') then
          Soba := sqlSobeOZNAKA.AsString
        else
          Soba := IntToStr(sqlSobe['PROSTOR_ID']);

        if sqlSobeOZNAKA_PLAHTA.AsString <> '' then
          mreza.cells[0,Y] := sqlSobeOZNAKA_PLAHTA.AsString
        else
          mreza.cells[0,Y] := IntToZeroStr(sqlSobe['TIP_PROSTOR_ID'],Cifre_TP)+'/'+Tip+
                              LeftPadChr(Soba,5,' ');

        if I<>1 then
          mreza.cells[0,Y] := mreza.cells[0,Y]+Chr(Ord('a')-2+I);

//        if I=1 then
//          mreza.cells[0,Y] := IntToZeroStr(sqlSobe['TIP_PROSTOR_ID'],Cifre_TP)+'/'+Tip+
//                              LeftPadChr(Soba,5,' ')
//        else
//          mreza.cells[0,Y] := IntToZeroStr(sqlSobe['TIP_PROSTOR_ID'],Cifre_TP)+'/'+Tip+
//                              LeftPadChr(Soba,5,' ')+Chr(Ord('a')-2+I);

        if (Recepcija_prm='KRKA_ZDR') AND (I=1) then   begin


        if I=1 then
          mreza.cells[0,Y] := IntToZeroStr(sqlSobe['TIP_PROSTOR_ID'],Cifre_TP)+'/'+Tip+
                              LeftPadChr(Soba,5,' ')
        else
          mreza.cells[0,Y] := IntToZeroStr(sqlSobe['TIP_PROSTOR_ID'],Cifre_TP)+'/'+Tip+
                              LeftPadChr(Soba,5,' ')+Chr(Ord('a')-2+I);


          mreza.cells[0,Y] := PadChr(mreza.cells[0,Y], Cifre_TP+PlahtaOznakaTip_prm+5+10 , ' ') +
                              sqlsobeOPIS_LEGE.AsString + ' ' + sqlsobeOPREMA.AsString;



        end;



        mreza.objects[0,Y]:=TObject(Integer(sqlSobe['KATEGORIJA_ID'] * 100000 + sqlSobe['PROSTOR_ID']));
        mreza.objects[0,Y]:=TObject(Integer(sqlSobe['TIP_PROSTOR_ID'] * 100000 + sqlSobe['PROSTOR_ID']));
//        mreza.objects[0,Y]:=TObject(Integer(sqlSobe['PROSTOR_ID']));
        Y := Y + 1;
      end;

      sqlSobe.next;
    end;

    if Y <= FixRow then
      Y := FixRow + 1;
    mreza.rowcount:=Y;

    sqlsobe.Close;
  end;

  procedure PostaviOpomnik;
  begin
    sqlOpomnik.Close;
    sqlOpomnik.paramByName('Datum').AsDateTime := Datum_Od;
    sqlOpomnik.paramByName('DatumDo').AsDateTime := Datum_Do;
    sqlOpomnik.paramByName('Obrat').asInteger := TekociObrat;
    sqlOpomnik.Open;
  end;

  procedure PostaviSeznamObratovKapacitet;
  var
    Ita : integer;
    Stavek,IzlociStrm_str : string;
  begin
    if PlahtaKapacitaVsehObr_prm AND ((Oblika_kred = 2) OR Plahta1KapacitaVsehObr_prm) then begin
      sqlObratiKap.Close;

      Stavek := sqlObratiKap_osn.SQL.Text;
      if PlahtaVsehObr_OmejiStrM_prm = '' then
        IzlociStrm_str := ''
      else
        IzlociStrm_str :=
          ' and ((InStr('''+PlahtaVsehObr_OmejiStrM_prm+''',:Obrat)>0 and SM.STR_MESTO_ID=:Obrat) OR '+
               ' (InStr('''+PlahtaVsehObr_OmejiStrM_prm+''',:Obrat)=0 and SM.STR_MESTO_ID not in ('+PlahtaVsehObr_OmejiStrM_prm+')) ) ';

      sqlObratiKap.SQL.Text := Replace(Stavek, ':IzlociStrm', IzlociStrm_str, false);

      sqlObratiKap.paramByName('Obrat').asInteger := TekociObrat;
      sqlObratiKap.Open;


      if not sqlObratiKap.Eof then begin
//        sqlObratiKap.First;
//        KapaciteObrat_od := sqlObratiKapSTR_MESTO_ID.AsInteger;
//
//        sqlObratiKap.Last;
//        KapaciteObrat_do := sqlObratiKapSTR_MESTO_ID.AsInteger;
//
//        sqlObratiKap.First;

        KapaciteObrat_od := sqlObratiKapSM_OD.AsInteger;
        KapaciteObrat_do := sqlObratiKapSM_DO.AsInteger;

        Ita := 0;
        while not sqlObratiKap.EOF do begin

          if (sqlObratiKapSTR_MESTO_ID.AsInteger=TekociObrat) then begin
            Inc(Ita);
            mreza.cells[0,Ita]:=sqlObratiKapNAZIV.AsString;
            Inc(Ita);  // zasedeno
            Inc(Ita);  // Prosto
            mreza.objects[0,Ita]:=TObject(Integer(sqlObratiKapSTR_MESTO_ID.AsInteger));
          end
          else begin
            Inc(Ita);
            mreza.cells[0,Ita]:=sqlObratiKapNAZIV.AsString;
            mreza.objects[0,Ita]:=TObject(Integer(sqlObratiKapSTR_MESTO_ID.AsInteger));
          end;

          sqlObratiKap.Next;
        end;
        FixRow := Ita + 1;
        if mreza.rowcount <= FixRow then
            mreza.rowcount:=FixRow+1;
        Mreza.FixedRows := FixRow;
        mreza.row:=FixRow;

      end
      else begin
        KapaciteObrat_od := TekociObrat;
        KapaciteObrat_do := TekociObrat;
        FixRow := 3;
        if mreza.rowcount <= FixRow then
          mreza.rowcount := FixRow + 1;
        Mreza.FixedRows := FixRow;
        if mreza.row < FixRow then
          mreza.row := FixRow;
      end;
    end
    else begin
      KapaciteObrat_od := TekociObrat;
      KapaciteObrat_do := TekociObrat;
      FixRow := 3;
      if mreza.rowcount <= FixRow then
        mreza.rowcount := FixRow + 1;
      Mreza.FixedRows := FixRow;
      if mreza.row < FixRow then
        mreza.row := FixRow;
    end;
  end;

  procedure PostaviKapacitete;
  begin
    if MsSql then begin
      sqlKapaciteta.Close;

      if IzbranaKat <> 0 then begin
        sqlKapaciteta.SQL.Text := sqlKapaciteta_katMS.SQL.Text;
        sqlKapaciteta.ParamByName('Kat').asinteger:=IzbranaKat;
      end
      else
        sqlKapaciteta.SQL.Text := sqlKapaciteta_obrMS.SQL.Text;

      sqlKapaciteta.ParamByName('OdObr').asInteger:=KapaciteObrat_od;
      sqlKapaciteta.ParamByName('DoObr').asInteger:=KapaciteObrat_do;
      sqlKapaciteta.ParamByName('DOd').asDateTime:=Datum_od;
      sqlKapaciteta.ParamByName('DDo').asDateTime:=Datum_do;
      sqlKapaciteta.Open;
    end
    else begin
      sqlKapaciteta.Close;

      if IzbranaKat <> 0 then begin
        sqlKapaciteta.SQL.Text := sqlKapaciteta_kat.SQL.Text;
        sqlKapaciteta.ParamByName('Kat').asinteger:=IzbranaKat;
      end
      else
        sqlKapaciteta.SQL.Text := sqlKapaciteta_obr.SQL.Text;

      sqlKapaciteta.ParamByName('OdObr').asInteger:=KapaciteObrat_od;
      sqlKapaciteta.ParamByName('DoObr').asInteger:=KapaciteObrat_do;
      sqlKapaciteta.ParamByName('DOd').asDateTime:=Datum_od;
      sqlKapaciteta.ParamByName('DDo').asDateTime:=Datum_do;
      sqlKapaciteta.Open;
    end;
  end;

begin { PostaviMrezo }
  PobrisiMrezo;

  PostaviSeznamObratovKapacitet;

  if Oblika_kred = 2 then begin
    if Recepcija_prm='KRKA_ZDR' then
      mreza.cells[0,0] := PrevedenTekst('Št. sob');

//    if not PlahtaKapacitaVsehObr_prm then begin
      mreza.cells[0,FixRow-2{1}] := PrevedenTekst('Zasedeno');
      mreza.cells[0,FixRow-1{2}] := PrevedenTekst('Prosto');
//    end;

    PostaviX_koordinato;
    mreza.rowcount:=FixRow+1;
//    mreza.rowcount:=5;
  end
  else begin
    if Recepcija_prm='KRKA_ZDR' then begin
      if cbLezisca.Checked then
        mreza.cells[0,0] := PrevedenTekst('Št. ležišè')
      else
        mreza.cells[0,0] := PrevedenTekst('Št. sob');
    end;
//    if not (PlahtaKapacitaVsehObr_prm AND Plahta1KapacitaVsehObr_prm) then begin
      mreza.cells[0,FixRow-2{1}] := PrevedenTekst('Nerazporejeno');
      mreza.cells[0,FixRow-1{2}] := PrevedenTekst('Prosto');
//    end;

    if cbLezisca.Checked then
      PostaviY_koordinato_Lezi
    else
      PostaviY_koordinato;

    PostaviX_koordinato;
  end;
  PostaviOpomnik;
  if (Oblika_kred = 2) OR Plahta1KapacitaVsehObr_prm then
    PostaviKapacitete;
end;

procedure TdlgPlahta.PostaviPlahto(pozor : boolean);
var
  OldCursor : TCursor;
  OldCol, OldRow, OldLeftCol, OldTopRow : Integer;
  NewCol, NewRow, OldDateVal, lIdx, lRelRow : Integer;
  OldRowObj : TObject;
  OldRowText : string;
  PreserveSel : Boolean;
begin { PostaviPlahto }
  OldCursor := Screen.Cursor;
  PreserveSel := (FOldOblikaKred = Oblika_kred);
  OldCol := Mreza.Col;
  OldRow := Mreza.Row;
  OldLeftCol := Mreza.LeftCol;
  OldTopRow := Mreza.TopRow;
  OldRowObj := nil;
  OldRowText := '';
  OldDateVal := 0;
  if PreserveSel then begin
    if (OldRow >= FixRow) and (OldRow < Mreza.RowCount) then begin
      OldRowObj := Mreza.Objects[0, OldRow];
      OldRowText := Mreza.Cells[0, OldRow];
    end;
    if (OldCol >= Mreza.FixedCols) and (OldCol < Mreza.ColCount) then
      OldDateVal := Integer(Mreza.Objects[OldCol, 0]);
  end;
  Screen.Cursor := crHourGlass;
  try
    if StatusBar.Panels.Count > 2 then begin
      StatusBar.Panels[2].Text := 'Pripravljam plahto...';
      StatusBar.Update;
    end;

    if PlahtaMreza_prm AND (Oblika_kred<>2) then begin
      Mreza.Options := [goFixedVertLine,goFixedHorzLine,goHorzLine,goVertLine];
      Mreza.DefaultDrawing := False;
      if (PoKategorijah <> 1) or (PlahtaColWidth = 0) then
        Mreza.DefaultColWidth := 32;
    end
    else if Oblika_kred=2 then begin
      Mreza.DefaultDrawing := True;
      Mreza.Options := [goFixedVertLine,goFixedHorzLine];
      if MsSql then
        Mreza.DefaultColWidth := 32
      else
        Mreza.DefaultColWidth := 48;
    end
    else begin
      Mreza.DefaultDrawing := True;
      Mreza.Options := [goFixedVertLine,goFixedHorzLine];
      Mreza.DefaultColWidth := 42;
    end;

    if CrnaPlahta_prm AND (Oblika_kred<>2) then
      Mreza.Color := $002C2C2C
    else
      Mreza.Color := clGray;

    HintEditBox.Visible := Oblika_kred = 2;
    btnStatuSobe.Visible := Oblika_kred <> 2;
    btnZasedenostSobe.Visible := True;
    Label3.Visible := Oblika_kred <> 2;
    rgSort.Visible := Oblika_kred <> 2;
    btnSortRez.Visible := Oblika_kred <> 2;
    cbLezisca.Visible := (DefaultZaseda_prm <> '') and (Oblika_kred <> 2);
    cbZakup.Visible := ObdelajZakup_prm and (Oblika_kred <> 2);
    cbOdmakniZ.Visible := (TP_najem_prm <> 0) and (Oblika_kred <> 2);
    btnRez_prod.Visible := not (MsSql and (Oblika_kred = 2));

    if not btnSortRez.Enabled then begin
      btnSortRez.Down := false;
      GorDol := true;
    end;
    btnSortRez.Enabled := true;
    if (Oblika_kred <> 2) AND (rgSort.ItemIndex = 3) AND (not cbLezisca.Checked) then begin
      btnSortRez.Down := true;
      GorDol := false;
      btnSortRez.Enabled := false;
    end;

    PostaviMrezo;
    OsveziPlahto(pozor);

    if (Oblika_kred <> 2) AND (rgSort.ItemIndex = 3) AND (not cbLezisca.Checked) then begin
      BubbleSort;
      OsveziPlahto(false);
    end;
    if PreserveSel then begin
      NewCol := OldCol;
      if NewCol < Mreza.FixedCols then NewCol := Mreza.FixedCols;
      if NewCol >= Mreza.ColCount then NewCol := Mreza.ColCount - 1;
      if OldDateVal <> 0 then begin
        if not ((NewCol >= Mreza.FixedCols) and (NewCol < Mreza.ColCount) and (Integer(Mreza.Objects[NewCol, 0]) = OldDateVal)) then
          for lIdx := Mreza.FixedCols to Mreza.ColCount - 1 do
            if Integer(Mreza.Objects[lIdx, 0]) = OldDateVal then begin
              NewCol := lIdx;
              Break;
            end;
      end;

      NewRow := OldRow;
      if NewRow < FixRow then NewRow := FixRow;
      if NewRow >= Mreza.RowCount then NewRow := Mreza.RowCount - 1;
      if OldRowObj <> nil then begin
        for lIdx := FixRow to Mreza.RowCount - 1 do
          if (Mreza.Objects[0, lIdx] = OldRowObj) and (Mreza.Cells[0, lIdx] = OldRowText) then begin
            NewRow := lIdx;
            Break;
          end;
        if not ((Mreza.Objects[0, NewRow] = OldRowObj) and (Mreza.Cells[0, NewRow] = OldRowText)) then
          for lIdx := FixRow to Mreza.RowCount - 1 do
            if Mreza.Objects[0, lIdx] = OldRowObj then begin
              NewRow := lIdx;
              Break;
            end;
      end;

      if OldLeftCol < Mreza.FixedCols then OldLeftCol := Mreza.FixedCols;
      if OldLeftCol >= Mreza.ColCount then OldLeftCol := Mreza.ColCount - 1;
      if (OldLeftCol >= Mreza.FixedCols) and (OldLeftCol < Mreza.ColCount) then
        Mreza.LeftCol := OldLeftCol;

      lRelRow := OldRow - OldTopRow;
      if lRelRow < 0 then lRelRow := 0;
      OldTopRow := NewRow - lRelRow;
      if OldTopRow < FixRow then OldTopRow := FixRow;
      if OldTopRow >= Mreza.RowCount then OldTopRow := Mreza.RowCount - 1;
      if (OldTopRow >= FixRow) and (OldTopRow < Mreza.RowCount) then
        Mreza.TopRow := OldTopRow;

      if (NewCol >= Mreza.FixedCols) and (NewCol < Mreza.ColCount) then
        Mreza.Col := NewCol;
      if (NewRow >= FixRow) and (NewRow < Mreza.RowCount) then
        Mreza.Row := NewRow;
    end
    else begin
      if (Mreza.ColCount > Mreza.FixedCols) and (Mreza.RowCount > FixRow) then begin
        Mreza.Col := Mreza.FixedCols;
        Mreza.Row := FixRow;
      end;
      FOldOblikaKred := Oblika_kred;
    end;
    PobarvajLegendo;
    PosodobiNavigacijskeGumbe(Mreza.Col, Mreza.Row);
  finally
    Screen.Cursor := OldCursor;
  end;
end;

procedure TdlgPlahta.OsveziPlahto(pozor : boolean);
var
  Stat,Barva : Integer;
  SobaToRow : TDictionary<Integer, Integer>;

(*  ----
  for x:=0 to mreza.colcount-1 do
    for y:=0 to mreza.rowcount-1 do begin
      mreza.cells[x,y]:='';
      if (x=0) OR (y<FixRow) then
        mreza.objects[x,y]:=TObject(0)
      else begin
        {mreza.objects[x,y]:=TObject(TPodatkiCelice.Update('',0,0,0,0));}
        if assigned(mreza.objects[x,y]) then
          GetPodatkiCelice(x,y).Free;
        mreza.objects[x,y]:=NIL;
      end;
    end;

  ----*)

  procedure PobrisiPodatke;
  var x,y,I : integer;
  begin
    EnsureCellDataSize;

    for x:=1 to mreza.colcount-1 do
      for y:=1 to FixRow-1 do begin
        if mreza.cells[x,y] <> '' then
          mreza.cells[x,y]:='';
        if mreza.objects[x,y] <> TObject(0) then
          mreza.objects[x,y]:=TObject(0);
      end;

    for x:=1 to mreza.colcount-1 do
      for y:=FixRow to mreza.rowcount-1 do begin
        if (FCellData[x, y] <> nil) and (FCellData[x, y].Status <> 0) then begin
          FCellData[x, y].Update('', 0, 0, 0, 0, 0, '', '', 0, 0, 0, 0);
          if mreza.cells[x, y] <> '' then
            mreza.cells[x, y] := '';
        end
        else if ((not PlahtaMreza_prm) or (Oblika_kred = 2)) and (mreza.cells[x, y] <> '') then
          mreza.cells[x, y] := '';
      end;

    if assigned(SeznamPrebukiran) then begin
      SeznamPrebukiran.Clear;
    end;

    if (not PlahtaMreza_prm) OR (Oblika_kred=2) then
      PostaviX_koordinato;
  end;

  procedure PoisciKoordinate(Dat : TDateTime; Soba : Integer; var X,Y : integer);
  var
    I : Integer;
  begin
    X := 0;
    Y := 0;

    I := Trunc(Dat) - Trunc(Datum_Od) + 1;
    if (I >= 1) and (I < mreza.colcount) and (Integer(mreza.Objects[I, 0]) = Trunc(Dat)) then
      X := I;

    if not SobaToRow.TryGetValue(Soba, Y) then
      Y := 0;
  end;

  function KontrolaPoLez_OK(Col,Row : integer; Spol : string) : boolean;
  var
    RRow : Integer;
  begin
    Result := true;

    if (GetPodatkiCelice(Col,Row).status <> 0) then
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
          Result := GetPodatkiCelice(Col,RRow).status = 0
        else
          Result := (GetPodatkiCelice(Col,RRow).status = 0) OR
                    (GetPodatkiCelice(Col,RRow).spol = Spol);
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
//      Result := (copy(mreza.cells[0,R],1,Pos('/',mreza.cells[0,R])-1) = IntToZeroStr(T,Cifre_TP));
      Result := (Integer(mreza.Objects[0,R]) mod 100000000) div 100000  = T;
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

    if GorDol then begin
      for I:=FixRow to mreza.rowcount-1 do begin
       { if (copy(mreza.cells[0,I],1,Cifre_TP) = IntToZeroStr(Tip,Cifre_TP)) AND
           (GetPodatkiCelice(X,I).status = 0) then begin
          Y := I; Exit;
        end; }

        if JeUstrezniTip(I, Tip) {(copy(mreza.cells[0,I],1,Cifre_TP) = IntToZeroStr(Tip,Cifre_TP))} then begin
          if cbLezisca.Checked then begin
            if KontrolaPoLez_OK(X,I, Spol) then begin
              Y := I; Exit;
            end;
          end
          else begin
            if GetPodatkiCelice(X,I).status = 0 then begin
              Y := I; Exit;
            end;
          end;
        end;

      end;
    end
    else begin
      for I:=mreza.rowcount-1 downto FixRow do begin
       { if (copy(mreza.cells[0,I],1,Cifre_TP) = IntToZeroStr(Tip,Cifre_TP)) AND
           (GetPodatkiCelice(X,I).status = 0) then begin
          Y := I; Exit;
        end; }

        if JeUstrezniTip(I, Tip) {(copy(mreza.cells[0,I],1,Cifre_TP) = IntToZeroStr(Tip,Cifre_TP))} then begin
          if cbLezisca.Checked then begin
            if KontrolaPoLez_OK(X,I, Spol) then begin
              Y := I; Exit;
            end;
          end
          else begin
            if GetPodatkiCelice(X,I).status = 0 then begin
              Y := I; Exit;
            end;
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

    if GorDol then begin
      for V:=FixRow to mreza.rowcount-1 do begin
        if JeUstrezniTip(V, Tip) then begin

          OK := true;
          for I:=0 to Dni do begin
            if cbLezisca.Checked then begin
              if not KontrolaPoLez_OK(X+I,V, Spol) then
                OK := false;
            end
            else begin
              if GetPodatkiCelice(X+I,V).status <> 0 then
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
                  if (not JeUstrezniTip(V+J-1, Tip)) OR (GetPodatkiCelice(X+I,V+J-1).status <> 0) then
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
    end
    else begin { not GorDol }
      for V:=mreza.rowcount-1 downto FixRow do begin
        if JeUstrezniTip(V, Tip) then begin

          OK := true;
          for I:=0 to Dni do begin
            if cbLezisca.Checked then begin
              if not KontrolaPoLez_OK(X+I,V, Spol) then
                OK := false;
            end
            else begin
              if GetPodatkiCelice(X+I,V).status <> 0 then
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
                  if (not JeUstrezniTip(V+J-1, Tip)) OR (GetPodatkiCelice(X+I,V+J-1).status <> 0) then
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

    if GorDol then begin
      for V:=FixRow to mreza.rowcount-1 do begin
        if JeUstrezniTip(V, Tip) then begin

          OK := true;
          for I:=0 to Dni do begin
            if cbLezisca.Checked then begin
              if not KontrolaPoLez_OK(X+I,V, Spol) then
                OK := false;
            end
            else begin
              if GetPodatkiCelice(X+I,V).status <> 0 then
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
    end
    else begin
      for V:=mreza.rowcount-1 downto FixRow do begin
        if JeUstrezniTip(V, Tip) then begin

          OK := true;
          for I:=0 to Dni do begin
            if cbLezisca.Checked then begin
              if not KontrolaPoLez_OK(X+I,V, Spol) then
                OK := false;
            end
            else begin
              if GetPodatkiCelice(X+I,V).status <> 0 then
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

  end;

  function PoisciVstaviProstoVrsto(Dat : TDateTime; Dni,Tip : Integer; TipNaz : string; var X,Y : integer) : boolean;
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
                                           //OR (mreza.cells[0,V] = IntToZeroStr(Tip,Cifre_TP)+' '+TipNaz) then begin

        OK := true;
        for I:=0 to Dni do begin
          if GetPodatkiCelice(X+I,V).status <> 0 then
            OK := false;
        end;

        if OK then begin
          Y := V;
          Result := true;

          if (Integer(mreza.Objects[0,Y]) = 0) then begin
            mreza.objects[0,Y]:=TObject(Integer(Tip));
            if Integer(mreza.objects[0,Y-1])<>Tip then
            //if (mreza.cells[0,Y-1] <> IntToZeroStr(Tip,Cifre_TP)+' '+TipNaz) then
              mreza.cells[0,Y]:=IntToZeroStr(Tip,Cifre_TP)+' '+TipNaz;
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
          if Integer(mreza.objects[0,Y-1])<>Tip then
            mreza.cells[I,Y]:=IntToZeroStr(Tip,Cifre_TP)+' '+TipNaz;
        end
        else begin
          SetPodatkiCelice(I,y, '',0,0,0,0,0,'','',0,0,0,0);
        end;
      end;
    end;

  end;

  procedure PostaviPrijave;

    procedure PostaviPodatkeSobeD;
    var
      Cur_Ime, Cur_spol, Cur_zaseda : string;
      Cur_Prijava, Cur_Rez, Cur_dol, Cur_prostor : integer;
      Cur_dat_pri, Cur_dat_odh : TDateTime;

      D_od,D_do : TDateTime;
      Dni,X,Y,I : Integer;
      Niz : string;
    begin
      Cur_Ime := sqlPrijaveIMEGOSTA.AsString;
      Cur_Prijava := sqlPrijavePRIJAVA_ID.AsInteger;
      Cur_Rez := sqlPrijaveREZERVACIJA_ID.AsInteger;
      Cur_dol := sqlPrijavePOSTAVKA_ID.AsInteger;
      Cur_prostor := sqlPrijavePROSTOR_ID.AsInteger;
      Cur_dat_pri := sqlPrijaveDAT_PRI.AsDateTime;
      Cur_dat_odh := sqlPrijaveDAT_ODH.AsDateTime;
      Cur_spol := sqlPrijaveSPOL.AsString;
      Cur_zaseda := sqlPrijaveALI_ZASEDA_LEZ.AsString;

      repeat
        Cur_dat_odh := sqlPrijaveDAT_ODH.AsDateTime;
        sqlPrijave.next;
      until sqlPrijave.EOF OR (Cur_Ime <> sqlPrijaveIMEGOSTA.AsString) OR
                              (Cur_Prijava <> sqlPrijavePRIJAVA_ID.AsInteger) OR
                              (Cur_Rez <> sqlPrijaveREZERVACIJA_ID.AsInteger) OR
                              (Cur_dol <> sqlPrijavePOSTAVKA_ID.AsInteger) OR
                              (Cur_prostor <> sqlPrijavePROSTOR_ID.AsInteger) OR
                              (Cur_spol <> sqlPrijaveSPOL.AsString) OR
                              (Cur_zaseda <> sqlPrijaveALI_ZASEDA_LEZ.AsString);

      if Datum_Od > Cur_dat_pri then
        D_od := Datum_Od
      else
        D_od := Cur_dat_pri;

      if Datum_Do < Cur_dat_odh then
        D_do := Datum_Do+1
      else
        D_do := Cur_dat_odh;

      Dni := Trunc(D_do) - Trunc(D_od);

      PoisciKoordinate(D_od,Cur_prostor, X,Y);

      if (X>0) AND (Y>0) then
        for I:=0 to Dni-1 do begin

            if (GetPodatkiCelice(X+I,Y).status in [0,7]) then begin
              Niz := copy(Cur_Ime,(I*5)+1,5);
              Niz := RPadS(Niz,5,'.');

              mreza.cells[X+I,Y] := Niz;
              SetPodatkiCelice(X+I,Y, Cur_Ime, 1,1,
                                                                  Cur_Prijava,
                                                                  Cur_Rez,
                                                                  Cur_dol,
                                                                  Cur_spol,
                                                                  Cur_zaseda,
                                                                  X, X+Dni-1, Y, Y);
            end;
          {end;}
        end;
    end;

    procedure PostaviPodatkeSobeD_Lezi;
    var
      Cur_Ime, Cur_spol, Cur_zaseda : string;
      Cur_Prijava, Cur_Rez, Cur_dol, Cur_prostor : integer;
      Cur_dat_pri, Cur_dat_odh : TDateTime;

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
          if {(GetPodatkiCelice(X+I,Y).status<>0) OR}
             (mreza.cells[X+I,Y] <> '') AND (mreza.cells[X+I,Y] <> '    |') AND ((Cur_zaseda='D')) {!!!} then begin
            Result := true;
            Exit;
          end;
      end;

    begin
      Cur_Ime := sqlPrijaveIMEGOSTA.AsString;
      Cur_Prijava := sqlPrijavePRIJAVA_ID.AsInteger;
      Cur_Rez := sqlPrijaveREZERVACIJA_ID.AsInteger;
      Cur_dol := sqlPrijavePOSTAVKA_ID.AsInteger;
      Cur_prostor := sqlPrijavePROSTOR_ID.AsInteger;
      Cur_dat_pri := sqlPrijaveDAT_PRI.AsDateTime;
      Cur_dat_odh := sqlPrijaveDAT_ODH.AsDateTime;
      Cur_spol := sqlPrijaveSPOL.AsString;
      Cur_zaseda := sqlPrijaveALI_ZASEDA_LEZ.AsString;

      repeat
        Cur_dat_odh := sqlPrijaveDAT_ODH.AsDateTime;
        sqlPrijave.next;
      until sqlPrijave.EOF OR (Cur_Ime <> sqlPrijaveIMEGOSTA.AsString) OR
                              (Cur_Prijava <> sqlPrijavePRIJAVA_ID.AsInteger) OR
                              (Cur_Rez <> sqlPrijaveREZERVACIJA_ID.AsInteger) OR
                              (Cur_dol <> sqlPrijavePOSTAVKA_ID.AsInteger) OR
                              (Cur_prostor <> sqlPrijavePROSTOR_ID.AsInteger) OR
                              (Cur_spol <> sqlPrijaveSPOL.AsString) OR
                              (Cur_zaseda <> sqlPrijaveALI_ZASEDA_LEZ.AsString);

      if Datum_Od > Cur_dat_pri then
        D_od := Datum_Od
      else
        D_od := Cur_dat_pri;

      if Datum_Do < Cur_dat_odh then
        D_do := Datum_Do+1
      else
        D_do := Cur_dat_odh;

      Dni := Trunc(D_do) - Trunc(D_od);

      PoisciKoordinate(D_od,Cur_prostor, X,Y);
      if (X <= 0) or (Y <= 0) then Exit;

      OK := false;
      PrviVpis := true;
      Vpis := false;

      while (Y < mreza.rowcount) AND LizisceNiProsto AND
            (Integer(mreza.Objects[0,Y]) mod 100000 = Cur_prostor) do
        Inc(Y);

      if (Y >= mreza.rowcount) OR (Integer(mreza.Objects[0,Y]) mod 100000 <> Cur_prostor) then
        Dec(Y);

      OK := false;
      PrviVpis := true;
      Vpis := false;

      Yy := Y;  Iy := 0;
      while (Cur_zaseda<>'D') AND
            (Y+Iy+1 < mreza.rowcount) AND
            (Integer(mreza.Objects[0,Y+Iy+1]) = Integer(mreza.Objects[0,Y])) do
        Inc(Iy);

      repeat
        for I:=0 to Dni-1 do begin

          {if I=Dni then begin
            Niz:=')';
            mreza.cells[X+I,Y] := Niz;
          end
          else begin}
            if (GetPodatkiCelice(X+I,Y).status in [0,7])  then begin
              if PrviVpis then begin
                Niz := copy(Cur_Ime,(I*5)+1,5);
                Niz := RPadS(Niz,5,'.');

                mreza.cells[X+I,Y] := Niz;
              end
              else
                mreza.cells[X+I,Y] := '';

              SetPodatkiCelice(X+I,Y, Cur_Ime, 1,1,
                                                                  Cur_Prijava,
                                                                  Cur_Rez,
                                                                  Cur_dol,
                                                                  Cur_spol,
                                                                  Cur_zaseda,
                                                                  X, X+Dni-1, Yy, Yy+Iy);
              Vpis := true;
            end
            else begin
              if (mreza.cells[X+I,Y] = '') and
                 ( (Cur_zaseda='D') or (GetPodatkiCelice(X+I,Y).zaseda<>Cur_zaseda) ) then begin
//              if mreza.cells[X+I,Y] = '' then begin
                if PrviVpis then begin
                  Niz := copy(Cur_Ime,(I*5)+1,5);
                  Niz := RPadS(Niz,5,'.');

                  mreza.cells[X+I,Y] := Niz;
                end;

                SetPodatkiCelice(X+I,Y, Cur_Ime, 1,1,
                                                                    Cur_Prijava,
                                                                    Cur_Rez,
                                                                    Cur_dol,
                                                                    Cur_spol,
                                                                    Cur_zaseda,
                                                                    X, X+Dni-1, Yy, Yy+Iy);
                Vpis := true;
              end;
            end;
          {end;}
        end;

        PrviVpis := not Vpis;

        if (Cur_zaseda='D') AND  Vpis then
          OK := true
        else begin
          Inc(Y);
          OK := Integer(mreza.Objects[0,Y]) mod 100000 <> Cur_prostor;
        end;
      until OK
    end;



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

      if (X>0) AND (Y>0) then
        for I:=0 to Dni-1 do begin

            if (GetPodatkiCelice(X+I,Y).status in [0,7]) then begin
              Niz := copy(sqlPrijaveIMEGOSTA.AsString,(I*5)+1,5);
              Niz := RPadS(Niz,5,'.');

              mreza.cells[X+I,Y] := Niz;
              SetPodatkiCelice(X+I,Y, sqlPrijaveIMEGOSTA.AsString, 1,1,
                                                                  sqlPrijavePRIJAVA_ID.AsInteger,
                                                                  sqlPrijaveREZERVACIJA_ID.AsInteger,
                                                                  sqlPrijavePOSTAVKA_ID.AsInteger,
                                                                  sqlPrijaveSPOL.AsString,
                                                                  sqlPrijaveALI_ZASEDA_LEZ.AsString,
                                                                  X, X+Dni-1, Y, Y);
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
          if {(GetPodatkiCelice(X+I,Y).status<>0) OR}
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
      if (X <= 0) or (Y <= 0) then Exit;

      OK := false;
      PrviVpis := true;
      Vpis := false;

      while (Y < mreza.rowcount) AND LizisceNiProsto AND
            (Integer(mreza.Objects[0,Y]) mod 100000 = sqlPrijavePROSTOR_ID.AsInteger) do
        Inc(Y);

      if (Y >= mreza.rowcount) OR (Integer(mreza.Objects[0,Y]) mod 100000 <> sqlPrijavePROSTOR_ID.AsInteger) then
        Dec(Y);

      OK := false;
      PrviVpis := true;
      Vpis := false;

      Yy := Y;  Iy := 0;
      while (sqlPrijaveALI_ZASEDA_LEZ.AsString<>'D') AND
            (Y+Iy+1 < mreza.rowcount) AND
            (Integer(mreza.Objects[0,Y+Iy+1]) = Integer(mreza.Objects[0,Y])) do
        Inc(Iy);

      repeat
        for I:=0 to Dni-1 do begin

          {if I=Dni then begin
            Niz:=')';
            mreza.cells[X+I,Y] := Niz;
          end
          else begin}
            if (GetPodatkiCelice(X+I,Y).status in [0,7])  then begin
              if PrviVpis then begin
                Niz := copy(sqlPrijaveIMEGOSTA.AsString,(I*5)+1,5);
                Niz := RPadS(Niz,5,'.');

                mreza.cells[X+I,Y] := Niz;
              end
              else
                mreza.cells[X+I,Y] := '';

              SetPodatkiCelice(X+I,Y, sqlPrijaveIMEGOSTA.AsString, 1,1,
                                                                  sqlPrijavePRIJAVA_ID.AsInteger,
                                                                  sqlPrijaveREZERVACIJA_ID.AsInteger,
                                                                  sqlPrijavePOSTAVKA_ID.AsInteger,
                                                                  sqlPrijaveSPOL.AsString,
                                                                  sqlPrijaveALI_ZASEDA_LEZ.AsString,
                                                                  X, X+Dni-1, Yy, Yy+Iy);
              Vpis := true;
            end
            else begin
              if mreza.cells[X+I,Y] = '' then begin
                if PrviVpis then begin
                  Niz := copy(sqlPrijaveIMEGOSTA.AsString,(I*5)+1,5);
                  Niz := RPadS(Niz,5,'.');

                  mreza.cells[X+I,Y] := Niz;
                end;

                SetPodatkiCelice(X+I,Y, sqlPrijaveIMEGOSTA.AsString, 1,1,
                                                                    sqlPrijavePRIJAVA_ID.AsInteger,
                                                                    sqlPrijaveREZERVACIJA_ID.AsInteger,
                                                                    sqlPrijavePOSTAVKA_ID.AsInteger,
                                                                    sqlPrijaveSPOL.AsString,
                                                                    sqlPrijaveALI_ZASEDA_LEZ.AsString,
                                                                    X, X+Dni-1, Yy, Yy+Iy);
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
      if PlahtaPosebProstori_prm AND cbPosebni.Checked then
        sqlPrijave.ParamByName('VP').asinteger:=1
      else
        sqlPrijave.ParamByName('VP').asinteger:=0;
      sqlPrijave.paramByName('Datum').AsDateTime := Datum_Od;
      sqlPrijave.paramByName('DatumDo').AsDateTime := Datum_Do;
      sqlPrijave.Open;
    end
    else begin
      sqlPrijave.Close;
      sqlPrijave.SQL.Text := sqlPrijave_naprej.SQL.Text;
      sqlPrijave.ParamByName('Obrat').asinteger:=TekociObrat;
      sqlPrijave.ParamByName('Kat').asinteger:=IzbranaKat;
      if PlahtaPosebProstori_prm AND cbPosebni.Checked then
        sqlPrijave.ParamByName('VP').asinteger:=1
      else
        sqlPrijave.ParamByName('VP').asinteger:=0;
      sqlPrijave.paramByName('Datum').AsDateTime := Datum_Od;
      sqlPrijave.paramByName('DatumDo').AsDateTime := Datum_Do;
      sqlPrijave.Open;
    end;


    repeat
      if cbLezisca.Checked then
        PostaviPodatkeSobeD_Lezi
      else
        PostaviPodatkeSobeD;
    until sqlPrijave.EOF;


//    if not cbLezisca.Checked then begin
//
//      repeat
//        PostaviPodatkeSobeD;
//      until sqlPrijave.EOF;
//
//    end
//    else begin
//      while not(sqlPrijave.EOF) do begin
//
//        if cbLezisca.Checked then
//          PostaviPodatkeSobe_Lezi
//        else
//          PostaviPodatkeSobe;
//
//        sqlPrijave.next;
//      end;
//    end;

    sqlPrijave.Close;
  end;

  procedure PostaviZakupeSob;

    function DolzinaZakupa(X1,X2, Y : integer) : integer;
    var
      I : Integer;
    begin
      Result := X2;

      for I:=X1 to X2 do begin
        if (GetPodatkiCelice(I,Y).Prijava=sqlZakupSobePOGODBA_ID.AsInteger) then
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
          MessageDlg('Zakup pogodbe: '+IntToStr(sqlZakupSobePOGODBA_ID.AsInteger)+PrevedenTekst(' - soba ')+IntToStr(sqlZakupSobePROSTOR_ID.AsInteger)+PrevedenTekst(' ne obstaja v seznamu!'),mtError,[mbOk],0);
        Exit;
      end;

      Naziv := sqlZakupSobeNAZIV.AsString;
      J := -1;
      X1 := X;
      X2 := X+Dni-1;

      for I:=0 to Dni-1 do begin
        if GetPodatkiCelice(X+I,Y).status=0 then begin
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

          SetPodatkiCelice(X+I,Y, Naziv,7,7,
                                                              sqlZakupSobePOGODBA_ID.AsInteger,
                                                              0,0,'','',
                                                              X1, X2, {X, X+Dni-1,} Y, Y);end
        else begin
          J := -1;
          if (GetPodatkiCelice(X+I,Y).status<>1) AND
             (GetPodatkiCelice(X+I,Y).Prijava<>sqlZakupSobePOGODBA_ID.AsInteger) then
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
          MessageDlg('Zakup pogodbe: '+IntToStr(sqlZakupSobePOGODBA_ID.AsInteger)+PrevedenTekst(' - soba ')+IntToStr(sqlZakupSobePROSTOR_ID.AsInteger)+PrevedenTekst(' ne obstaja v seznamu!'),mtError,[mbOk],0);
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
          if GetPodatkiCelice(X+I,Y).status=0 then begin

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

            SetPodatkiCelice(X+I,Y, Naziv,7,7,
                                                                sqlZakupSobePOGODBA_ID.AsInteger,
                                                                0,0,'','',
                                                                X1, X2, {X, X+Dni-1,} Yy, Yy+Iy);
          end
          else begin
            J := -1;
            if (GetPodatkiCelice(X+I,Y).status<>1) AND
               (GetPodatkiCelice(X+I,Y).Prijava<>sqlZakupSobePOGODBA_ID.AsInteger) then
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
      if Datum_Od > sqlNeuporabDATUM_ZAC.AsDateTime then
        D_od := Datum_Od
      else
        D_od := sqlNeuporabDATUM_ZAC.AsDateTime;

      if Datum_Do < sqlNeuporabDATUM_KON.AsDateTime then
        D_do := Datum_Do+1
      else
        D_do := sqlNeuporabDATUM_KON.AsDateTime;

      Dni := Trunc(D_do) - Trunc(D_od);

      PoisciKoordinate(D_od,sqlNeuporabPROSTOR_ID.AsInteger, X,Y);

      if Y=0 then begin
        if Pozor then
          MessageDlg(PrevedenTekst('Neuporabna soba ')+IntToStr(sqlNeuporabPROSTOR_ID.AsInteger)+PrevedenTekst(' ne obstaja v seznamu!'),mtError,[mbOk],0);
        Exit;
      end;

      Naziv := PrevedenTekst(sqlNeuporabNAZIV_OSEBA.AsString);

      for I:=0 to Dni-1 do begin
        if GetPodatkiCelice(X+I,Y).status=0 then begin
          Niz := copy(Naziv,(I*6)+1,6);
          Niz := RPadS(Niz,6,'.');
          {if Niz='' then
            Niz:='......';}

          mreza.cells[X+I,Y] := {mreza.cells[X+I,Y] +} Niz{sqlPrijaveIMEGOSTA.AsString};

          SetPodatkiCelice(X+I,Y, Naziv,99,99, 0,0,0,'','', X, X+Dni-1, Y, Y);end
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
      if Datum_Od > sqlNeuporabDATUM_ZAC.AsDateTime then
        D_od := Datum_Od
      else
        D_od := sqlNeuporabDATUM_ZAC.AsDateTime;

      if Datum_Do < sqlNeuporabDATUM_KON.AsDateTime then
        D_do := Datum_Do+1
      else
        D_do := sqlNeuporabDATUM_KON.AsDateTime;

      Dni := Trunc(D_do) - Trunc(D_od);

      PoisciKoordinate(D_od,sqlNeuporabPROSTOR_ID.AsInteger, X,Y);

      if Y=0 then begin
        if Pozor then
          MessageDlg(PrevedenTekst('Neuporabna soba ')+IntToStr(sqlNeuporabPROSTOR_ID.AsInteger)+PrevedenTekst(' ne obstaja v seznamu!'),mtError,[mbOk],0);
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
          if GetPodatkiCelice(X+I,Y).status=0 then begin

            if PrviVpis then begin
              Niz := copy(Naziv,(I*6)+1,6);
              Niz := RPadS(Niz,6,'.');

              mreza.cells[X+I,Y] := {mreza.cells[X+I,Y] +} Niz{sqlPrijaveIMEGOSTA.AsString};
            end
            else
              mreza.cells[X+I,Y] := '';

            SetPodatkiCelice(X+I,Y, Naziv,99,99, 0,0,0,'','', X, X+Dni-1, Yy, Yy+Iy);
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
          MessageDlg(PrevedenTekst('Neoèišèena soba ')+IntToStr(sqlNeociscenPROSTOR_ID.AsInteger)+PrevedenTekst(' ne obstaja v seznamu!'),mtError,[mbOk],0);
        Exit;
      end;

      Naziv := PrevedenTekst(sqlNeociscenNAZIV_OSEBA.AsString);

      for I:=0 to Dni-1 do begin
        if GetPodatkiCelice(X+I,Y).status=0 then begin
          Niz := copy(Naziv,(I*6)+1,6);
          Niz := RPadS(Niz,6,'.');
          {if Niz='' then
            Niz:='......';}

          mreza.cells[X+I,Y] := {mreza.cells[X+I,Y] +} Niz{sqlPrijaveIMEGOSTA.AsString};

          SetPodatkiCelice(X+I,Y, Naziv,98,98, 0,0,0,'','', X, X+Dni-1, Y, Y);end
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
          MessageDlg(PrevedenTekst('Neoèišèena soba ')+IntToStr(sqlNeociscenPROSTOR_ID.AsInteger)+PrevedenTekst(' ne obstaja v seznamu!'),mtError,[mbOk],0);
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
          if GetPodatkiCelice(X+I,Y).status=0 then begin

            if PrviVpis then begin
              Niz := copy(Naziv,(I*6)+1,6);
              Niz := RPadS(Niz,6,'.');

              mreza.cells[X+I,Y] := {mreza.cells[X+I,Y] +} Niz{sqlPrijaveIMEGOSTA.AsString};
            end
            else
              mreza.cells[X+I,Y] := '';

            SetPodatkiCelice(X+I,Y, Naziv,98,98, 0,0,0,'','', X, X+Dni-1, Yy, Yy+Iy);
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
          MessageDlg(PrevedenTekst('Blokirana soba ')+IntToStr(sqlBlokiranePROSTOR_ID.AsInteger)+PrevedenTekst(' ne obstaja v seznamu!'),mtError,[mbOk],0);
        Exit;
      end;

      Naziv := sqlBlokiraneNAZIV_OSEBA.AsString;

      for I:=0 to Dni-1 do begin
        if GetPodatkiCelice(X+I,Y).status=0 then begin
          Niz := copy(Naziv,(I*6)+1,6);
          Niz := RPadS(Niz,6,'.');
          {if Niz='' then
            Niz:='......';}

          mreza.cells[X+I,Y] := {mreza.cells[X+I,Y] +} Niz{sqlPrijaveIMEGOSTA.AsString};

          SetPodatkiCelice(X+I,Y, Naziv,6,6,
                                                              sqlBlokiraneBLOKIRANA_AI.AsInteger,
                                                              0,0,'','',
                                                              X, X+Dni-1, Y, Y);end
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
          MessageDlg(PrevedenTekst('Blokirana soba ')+IntToStr(sqlBlokiranePROSTOR_ID.AsInteger)+PrevedenTekst(' ne obstaja v seznamu!'),mtError,[mbOk],0);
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
          if GetPodatkiCelice(X+I,Y).status=0 then begin

            if PrviVpis then begin
              Niz := copy(Naziv,(I*6)+1,6);
              Niz := RPadS(Niz,6,'.');

              mreza.cells[X+I,Y] := {mreza.cells[X+I,Y] +} Niz{sqlPrijaveIMEGOSTA.AsString};
            end
            else
              mreza.cells[X+I,Y] := '';

            SetPodatkiCelice(X+I,Y, Naziv,6,6,
                                                                sqlBlokiraneBLOKIRANA_AI.AsInteger,
                                                                0,0,'','',
                                                                X, X+Dni-1, Yy, Yy+Iy);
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
          MessageDlg('Rezervacija: '+IntToStr(sqlFizicRezervREZERVACIJA_ID.AsInteger)+PrevedenTekst(' - soba ')+IntToStr(sqlFizicRezervPROSTOR_ID.AsInteger)+PrevedenTekst(' ne obstaja v seznamu!'),mtError,[mbOk],0);
        Exit;
      end;

      if sqlFizicRezervNAZIV_OSEBA_1.AsString <> '' then
        Naziv := sqlFizicRezervNAZIV_OSEBA_1.AsString
      else
        Naziv := sqlFizicRezervNAZIV_OSEBA.AsString;

      for I:=0 to Dni-1 do begin
        if GetPodatkiCelice(X+I,Y).status=0 then begin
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
          else if (sqlFizicRezervSTATUS.AsString = 'U') OR (sqlFizicRezervSTATUS.AsString = 'W') OR (sqlFizicRezervSTATUS.AsString = 'X') OR (sqlFizicRezervSTATUS.AsString = 'L') OR (sqlFizicRezervSTATUS.AsString = 'Y') then begin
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
          else if (sqlFizicRezervSTATUS.AsString = 'R') then begin
            Stat := 28;
            Barva := 28;
          end
          else if (sqlFizicRezervSTATUS.AsString = 'M') then begin
            Stat := 31;
            Barva := 31;
          end
          else if (sqlFizicRezervSTATUS.AsString = 'S') then begin
            Stat := 33;
            Barva := 33;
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


          SetPodatkiCelice(X+I,Y, Naziv,Stat,Barva, sqlFizicRezervPOGODBA_ID.AsInteger,
                                                              sqlFizicRezervREZERVACIJA_ID.AsInteger,
                                                              sqlFizicRezervDOLOCILO_ID.AsInteger,
                                                              sqlFizicRezervSPOL.AsString,
                                                              sqlFizicRezervALI_ZASEDA_LEZ.AsString,
                                                              X, X+Dni-1, Y, Y);


        end
        else if GetPodatkiCelice(X+I,Y).status=1 then begin
          if ( ((GetPodatkiCelice(X+I,Y).Zaseda<>'D') OR
                (sqlFizicRezervALI_ZASEDA_LEZ.AsString<>'D')) AND
               ((GetPodatkiCelice(X+I,Y).Rezervacija<>sqlFizicRezervREZERVACIJA_ID.AsInteger) OR
                (GetPodatkiCelice(X+I,Y).Dolocilo<>sqlFizicRezervDOLOCILO_ID.AsInteger)) )
             {OR
             ((GetPodatkiCelice(X+I,Y).Zaseda<>'D') OR (sqlFizicRezervALI_ZASEDA_LEZ.AsString<>'D'))} then
            mreza.cells[X+I,Y] := 'NAPAKA';
        end
        else begin
          if (GetPodatkiCelice(X+I,Y).Zaseda<>'D') OR (sqlFizicRezervALI_ZASEDA_LEZ.AsString<>'D') then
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
          if (GetPodatkiCelice(X+I,Y).status<>0) then begin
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
          MessageDlg('Rezervacija: '+IntToStr(sqlFizicRezervREZERVACIJA_ID.AsInteger)+PrevedenTekst('Soba ')+IntToStr(sqlFizicRezervPROSTOR_ID.AsInteger)+PrevedenTekst(' ne obstaja v seznamu!'),mtError,[mbOk],0);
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
      else if (sqlFizicRezervSTATUS.AsString = 'U') OR (sqlFizicRezervSTATUS.AsString = 'W') OR (sqlFizicRezervSTATUS.AsString = 'X') OR (sqlFizicRezervSTATUS.AsString = 'L') OR (sqlFizicRezervSTATUS.AsString = 'Y')  then begin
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
      else if (sqlFizicRezervSTATUS.AsString = 'R') then begin
        Stat := 28;
        Barva := 28;
      end
      else if (sqlFizicRezervSTATUS.AsString = 'M') then begin
        Stat := 31;
        Barva := 31;
      end
      else if (sqlFizicRezervSTATUS.AsString = 'S') then begin
        Stat := 33;
        Barva := 33;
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
            if GetPodatkiCelice(X+I,Y).status=0 then begin
              if PrviVpis then begin
                Niz := copy(Naziv,(I*6)+1,6);
                Niz := RPadS(Niz,6,'.');
                {if Niz='' then
                  Niz:='......';}

                mreza.cells[X+I,Y] := {mreza.cells[X+I,Y] +} Niz{sqlPrijaveIMEGOSTA.AsString};
              end
              else
                mreza.cells[X+I,Y] := '';

              SetPodatkiCelice(X+I,Y, Naziv,Stat,Barva, sqlFizicRezervPOGODBA_ID.AsInteger,
                                                                  sqlFizicRezervREZERVACIJA_ID.AsInteger,
                                                                  sqlFizicRezervDOLOCILO_ID.AsInteger,
                                                                  sqlFizicRezervSPOL.AsString,
                                                                  sqlFizicRezervALI_ZASEDA_LEZ.AsString,
                                                                  X, X+Dni-1, Yy, Yy+Iy);

              Vpis := true;
            end
            else begin
              if GetPodatkiCelice(X+I,Y).status=1 then begin
                if (GetPodatkiCelice(X+I,Y).Rezervacija<>sqlFizicRezervREZERVACIJA_ID.AsInteger) OR
                   (GetPodatkiCelice(X+I,Y).Dolocilo<>sqlFizicRezervDOLOCILO_ID.AsInteger) then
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
        while (Integer(mreza.Objects[0,Y]) mod 100000 = sqlFizicRezervPROSTOR_ID.AsInteger) AND LizisceNiProsto do
              //(Integer(mreza.Objects[0,Y]) mod 100000 = sqlFizicRezervPROSTOR_ID.AsInteger) do
          Inc(Y);

        if (Integer(mreza.Objects[0,Y]) mod 100000 <> sqlFizicRezervPROSTOR_ID.AsInteger) then
          Dec(Y);

        Yy := Y;  Iy := 0;
        while (Integer(mreza.Objects[0,Y+Iy+1]) = Integer(mreza.Objects[0,Y])) AND (sqlFizicRezervKOLIKO_OSEB.AsInteger-Iy-1 > 0) do
          Inc(Iy);

        repeat
          for I:=0 to Dni-1 do begin
            if GetPodatkiCelice(X+I,Y).status=0 then begin
              if PrviVpis then begin
                Niz := copy(Naziv,(I*6)+1,6);
                Niz := RPadS(Niz,6,'.');
                {if Niz='' then
                  Niz:='......';}

                mreza.cells[X+I,Y] := {mreza.cells[X+I,Y] +} Niz{sqlPrijaveIMEGOSTA.AsString};
              end
              else
                mreza.cells[X+I,Y] := '';

              SetPodatkiCelice(X+I,Y, Naziv,Stat,Barva, sqlFizicRezervPOGODBA_ID.AsInteger,
                                                                  sqlFizicRezervREZERVACIJA_ID.AsInteger,
                                                                  sqlFizicRezervDOLOCILO_ID.AsInteger,
                                                                  sqlFizicRezervSPOL.AsString,
                                                                  sqlFizicRezervALI_ZASEDA_LEZ.AsString,
                                                                  X, X+Dni-1, Yy, Yy+Iy);

              Vpis := true;
            end
            else begin
              if GetPodatkiCelice(X+I,Y).status=1 then begin
                if (GetPodatkiCelice(X+I,Y).Rezervacija<>sqlFizicRezervREZERVACIJA_ID.AsInteger) OR
                   (GetPodatkiCelice(X+I,Y).Dolocilo<>sqlFizicRezervDOLOCILO_ID.AsInteger) then
                  mreza.cells[X+I,Y] := 'NAPAKA';
              end
              else begin
                mreza.cells[X+I,Y] := 'NAPAKA';
              end;
            end;
          end;

          PrviVpis := not Vpis;

          Inc(Y);
          OK := (Integer(mreza.Objects[0,Y]) mod 100000 <> sqlFizicRezervPROSTOR_ID.AsInteger) OR (Y > Yy+Iy);
        until OK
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
    if PlahtaPosebProstori_prm AND cbPosebni.Checked then
      sqlFizicRezerv.ParamByName('VP').asinteger:=1
    else
      sqlFizicRezerv.ParamByName('VP').asinteger:=0;
    //sqlFizicRezerv.ParamByName('Datum').asDateTime:=Date;
    sqlFizicRezerv.ParamByName('Datum').asDateTime:=ObracunskiDanes;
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
          begin
            with GetPodatkiCelice(X,Y-St) do begin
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

            SetPodatkiCelice(X,Y, N_tmp,S_tmp,B_tmp, P_tmp, R_tmp, D_tmp,
                                                              Sp_tmp, Z_tpm, x1_tmp, x2_tmp, y1_tmp, y2_tpm);
          end;
      end;

  {    for X:=0 to mreza.colcount-1 do begin
        mreza.cells[X,Y-St]:='';
        if (x=0) then
          mreza.objects[X,Y-St]:=TObject(0)
        else begin
          if assigned(mreza.objects[X,Y-St]) then
            GetPodatkiCelice(X,Y-St).Free;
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
          SetPodatkiCelice(x,y, '',0,0,0,0,0,'','',0,0,0,0);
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
      else if (sqlRezervacijeSTATUS.AsString = 'U') OR (sqlRezervacijeSTATUS.AsString = 'W') OR (sqlRezervacijeSTATUS.AsString = 'X') OR (sqlRezervacijeSTATUS.AsString = 'L') OR (sqlRezervacijeSTATUS.AsString = 'Y') then begin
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
      else if (sqlRezervacijeSTATUS.AsString = 'R') then begin
        Stat := 29;
        Barva := 29;
      end
      else if (sqlRezervacijeSTATUS.AsString = 'M') then begin
        Stat := 30;
        Barva := 30;
      end
      else if (sqlRezervacijeSTATUS.AsString = 'S') then begin
        Stat := 32;
        Barva := 32;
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

      if PlahtaMreza_prm then begin

        OK := false;
        repeat
          repeat
            if PoisciProstiBlok(D_od,Dni-1,StSob,Tip_Kat_id,'', X,Y, N) then begin
              for J:=0 to N-1 do begin
                for I:=0 to Dni-1 do begin
                  Niz := copy(sqlRezervacijeNAZIV_OSEBA.AsString,(I*6)+1,6);
                  Niz := RPadS(Niz,6,'.');

                  mreza.cells[X+I,Y+J] := Niz;

                  SetPodatkiCelice(X+I,Y+J, sqlRezervacijeNAZIV_OSEBA.AsString,Stat,Barva, 0,
                                                                      sqlRezervacijeREZERVACIJA_ID.AsInteger,
                                                                      sqlRezervacijeDOLOCILO_ID.AsInteger,
                                                                      sqlRezervacijeSPOL.AsString,
                                                                      sqlRezervacijeALI_ZASEDA_LEZ.AsString,
                                                                      X, X+Dni-1, Y, Y+N-1);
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

            SetPodatkiCelice(X+I,Y, sqlRezervacijeNAZIV_OSEBA.AsString,Stat,Barva, 0,
                                                                sqlRezervacijeREZERVACIJA_ID.AsInteger,
                                                                sqlRezervacijeDOLOCILO_ID.AsInteger,
                                                                sqlRezervacijeSPOL.AsString,
                                                                sqlRezervacijeALI_ZASEDA_LEZ.AsString,
                                                                X, X+Dni-1, Y, Y);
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

              Niz := Copy(sqlRezervacijeNAZIV_OSEBA.AsString,1,1) +
                          AnsiLowerCase(Copy(sqlRezervacijeNAZIV_OSEBA.AsString,2,Length(sqlRezervacijeNAZIV_OSEBA.AsString)-1));

              SetPodatkiCelice(X,Y, Niz, Stat,Barva, 0,
                                                                sqlRezervacijeREZERVACIJA_ID.AsInteger,
                                                                sqlRezervacijeDOLOCILO_ID.AsInteger,
                                                                sqlRezervacijeSPOL.AsString,
                                                                sqlRezervacijeALI_ZASEDA_LEZ.AsString,
                                                                X,X, Y, Y);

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
      else if (sqlRezervacijeSTATUS.AsString = 'U') OR (sqlRezervacijeSTATUS.AsString = 'W') OR (sqlRezervacijeSTATUS.AsString = 'X') OR (sqlRezervacijeSTATUS.AsString = 'L') OR (sqlRezervacijeSTATUS.AsString = 'Y') then begin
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
      else if (sqlRezervacijeSTATUS.AsString = 'R') then begin
        Stat := 29;
        Barva := 29;
      end
      else if (sqlRezervacijeSTATUS.AsString = 'M') then begin
        Stat := 30;
        Barva := 30;
      end
      else if (sqlRezervacijeSTATUS.AsString = 'S') then begin
        Stat := 32;
        Barva := 32;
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


                SetPodatkiCelice(X+I,Y, sqlRezervacijeNAZIV_OSEBA.AsString,Stat,Barva, 0,
                                                                    sqlRezervacijeREZERVACIJA_ID.AsInteger,
                                                                    sqlRezervacijeDOLOCILO_ID.AsInteger,
                                                                    sqlRezervacijeSPOL.AsString,
                                                                    sqlRezervacijeALI_ZASEDA_LEZ.AsString,
                                                                    X, X+Dni-1, Yy, Yy+Iy);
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

                  SetPodatkiCelice(X,Y, sqlRezervacijeNAZIV_OSEBA.AsString,Stat,Barva, 0,
                                                                    sqlRezervacijeREZERVACIJA_ID.AsInteger,
                                                                    sqlRezervacijeDOLOCILO_ID.AsInteger,
                                                                    sqlRezervacijeSPOL.AsString,
                                                                    sqlRezervacijeALI_ZASEDA_LEZ.AsString,
                                                                    X,X, Yy, Yy+Iy);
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

            Soba := Integer(mreza.Objects[0,Y]) mod 100000;
            OK := false;
            PrviVpis := true;
            Vpis := false;

            Yy := Y;  Iy := 0;
            while (Integer(mreza.Objects[0,Y+Iy+1]) = Integer(mreza.Objects[0,Y])) AND (sqlRezervacijeKOLIKO_O.AsInteger-Iy-1 > 0) do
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

                SetPodatkiCelice(X+I,Y, sqlRezervacijeNAZIV_OSEBA.AsString,Stat,Barva, 0,
                                                                    sqlRezervacijeREZERVACIJA_ID.AsInteger,
                                                                    sqlRezervacijeDOLOCILO_ID.AsInteger,
                                                                    sqlRezervacijeSPOL.AsString,
                                                                    sqlRezervacijeALI_ZASEDA_LEZ.AsString,
                                                                    X, X+Dni-1, Yy, Yy+Iy);
                Vpis := true;
              end;

              PrviVpis := not Vpis;

              Inc(Y);
              OK := (Integer(mreza.Objects[0,Y]) mod 100000 <> Soba) OR (Y > Yy+Iy);
            until OK;
          end
          else begin
            for I:=0 to Dni-1 do begin
              {Niz := copy(sqlRezervacijeNAZIV_OSEBA.AsString,(I*6)+1,6);
              Niz := RPadS(Niz,6,'.');}
              Niz := AnsiLowerCase(copy(sqlRezervacijeNAZIV_OSEBA.AsString,1,5));

              PoisciProstoKoordinato(D_od+I,sqlRezervacijeTIP_PROSTORA.AsInteger,sqlRezervacijeSPOL.AsString, X,Y);

              if (X<>0) and (Y<>0) then begin

                OK := false;
                PrviVpis := true;
                Vpis := false;

                Yy := Y;  Iy := 0;
                while (Integer(mreza.Objects[0,Y+Iy+1]) = Integer(mreza.Objects[0,Y])) AND (sqlRezervacijeKOLIKO_O.AsInteger-Iy-1 > 0) do
                  Inc(Iy);

                repeat
                  Soba := Integer(mreza.Objects[0,Y]) mod 100000;

                  if PrviVpis then
                    mreza.cells[X,Y] := Niz
                  else
                    mreza.cells[X+I,Y] := '';

                  SetPodatkiCelice(X,Y, sqlRezervacijeNAZIV_OSEBA.AsString,Stat,Barva, 0,
                                                                    sqlRezervacijeREZERVACIJA_ID.AsInteger,
                                                                    sqlRezervacijeDOLOCILO_ID.AsInteger,
                                                                    sqlRezervacijeSPOL.AsString,
                                                                    sqlRezervacijeALI_ZASEDA_LEZ.AsString,
                                                                    X,X, Yy, Yy+Iy);
                  Vpis := true;

                  PrviVpis := not Vpis;

                  Inc(Y);
                  OK := (Integer(mreza.Objects[0,Y]) mod 100000 <> Soba) OR (Y > Yy+Iy);
                until OK;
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


    procedure PostaviPodatkeSobe_Lezi_old{????};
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
      else if (sqlRezervacijeSTATUS.AsString = 'U') OR (sqlRezervacijeSTATUS.AsString = 'W') OR (sqlRezervacijeSTATUS.AsString = 'X') OR (sqlRezervacijeSTATUS.AsString = 'L') OR (sqlRezervacijeSTATUS.AsString = 'Y') then begin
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
      else if (sqlRezervacijeSTATUS.AsString = 'R') then begin
        Stat := 29;
        Barva := 29;
      end
      else if (sqlRezervacijeSTATUS.AsString = 'M') then begin
        Stat := 30;
        Barva := 30;
      end
      else if (sqlRezervacijeSTATUS.AsString = 'S') then begin
        Stat := 32;
        Barva := 32;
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


                SetPodatkiCelice(X+I,Y, sqlRezervacijeNAZIV_OSEBA.AsString,Stat,Barva, 0,
                                                                    sqlRezervacijeREZERVACIJA_ID.AsInteger,
                                                                    sqlRezervacijeDOLOCILO_ID.AsInteger,
                                                                    sqlRezervacijeSPOL.AsString,
                                                                    sqlRezervacijeALI_ZASEDA_LEZ.AsString,
                                                                    X, X+Dni-1, Yy, Yy+Iy);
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

                  SetPodatkiCelice(X,Y, sqlRezervacijeNAZIV_OSEBA.AsString,Stat,Barva, 0,
                                                                    sqlRezervacijeREZERVACIJA_ID.AsInteger,
                                                                    sqlRezervacijeDOLOCILO_ID.AsInteger,
                                                                    sqlRezervacijeSPOL.AsString,
                                                                    sqlRezervacijeALI_ZASEDA_LEZ.AsString,
                                                                    X,X, Yy, Yy+Iy);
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

            Soba := Integer(mreza.Objects[0,Y]) mod 100000;
            OK := false;
            PrviVpis := true;
            Vpis := false;

            Yy := Y;  Iy := 0;
            while (Integer(mreza.Objects[0,Y+Iy+1]) = Integer(mreza.Objects[0,Y])) AND (sqlRezervacijeKOLIKO_O.AsInteger-Iy-1 > 0) do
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

                SetPodatkiCelice(X+I,Y, sqlRezervacijeNAZIV_OSEBA.AsString,Stat,Barva, 0,
                                                                    sqlRezervacijeREZERVACIJA_ID.AsInteger,
                                                                    sqlRezervacijeDOLOCILO_ID.AsInteger,
                                                                    sqlRezervacijeSPOL.AsString,
                                                                    sqlRezervacijeALI_ZASEDA_LEZ.AsString,
                                                                    X, X+Dni-1, Yy, Yy+Iy);
                Vpis := true;
              end;

              PrviVpis := not Vpis;

              Inc(Y);
              OK := (Integer(mreza.Objects[0,Y]) mod 100000 <> Soba) OR (Y > Yy+Iy);
            until OK;
          end
          else begin
            for I:=0 to Dni-1 do begin
              {Niz := copy(sqlRezervacijeNAZIV_OSEBA.AsString,(I*6)+1,6);
              Niz := RPadS(Niz,6,'.');}
              Niz := AnsiLowerCase(copy(sqlRezervacijeNAZIV_OSEBA.AsString,1,5));

              PoisciProstoKoordinato(D_od+I,sqlRezervacijeTIP_PROSTORA.AsInteger,sqlRezervacijeSPOL.AsString, X,Y);

              if (X<>0) and (Y<>0) then begin

                OK := false;
                PrviVpis := true;
                Vpis := false;

                Yy := Y;  Iy := 0;
                while (Integer(mreza.Objects[0,Y+Iy+1]) = Integer(mreza.Objects[0,Y])) AND (sqlRezervacijeKOLIKO_O.AsInteger-Iy-1 > 0) do
                  Inc(Iy);

                repeat
                  Soba := Integer(mreza.Objects[0,Y]) mod 100000;

                  if PrviVpis then
                    mreza.cells[X,Y] := Niz
                  else
                    mreza.cells[X+I,Y] := '';

                  SetPodatkiCelice(X,Y, sqlRezervacijeNAZIV_OSEBA.AsString,Stat,Barva, 0,
                                                                    sqlRezervacijeREZERVACIJA_ID.AsInteger,
                                                                    sqlRezervacijeDOLOCILO_ID.AsInteger,
                                                                    sqlRezervacijeSPOL.AsString,
                                                                    sqlRezervacijeALI_ZASEDA_LEZ.AsString,
                                                                    X,X, Yy, Yy+Iy);
                  Vpis := true;

                  PrviVpis := not Vpis;

                  Inc(Y);
                  OK := (Integer(mreza.Objects[0,Y]) mod 100000 <> Soba) OR (Y > Yy+Iy);
                until OK;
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


    function VrstaProstora_stavek : string;
    begin
      if not (PlahtaPosebProstori_prm AND cbPosebni.Checked) then
        Result := ' TIP_PROSTOR.VRSTA_PROSTORA = 0 AND '
      else
        Result := '';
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
          'select REZERVACIJA_ID,DOLOCILO_ID,STATUS,NAZIV_OSEBA,DATUM_ZAC,DATUM_KON,'+
                 'KATEGORIJA_ID,TIP_PROSTORA,ALI_ZASEDA_LEZ,SPOL,KOLIKO,round(KOLIKO_O/KOLIKO) as KOLIKO_O,BARVA '+
          'from ( '+
          'select REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_ID, '+
                 'REZERVACIJA.STATUS,REZERV_DOLOCILA.NAZIV_OSEBA, '+
                 'REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.DATUM_KON,TIP_PROSTOR.KATEGORIJA_ID, '+
                 'REZERV_DOLOCILA.TIP_PROSTORA,REZERV_DOLOCILA.ALI_ZASEDA_LEZ,REZERV_DOLOCILA.SPOL, '+
                 'trunc( (REZERV_DOLOCILA.KOLIKO_OSEB - REZERV_DOLOCILA.KORISTI_OSEB '+
                 '        ) '+
                 '        * REZERV_DOLOCILA.KOLIKO_SOB '+
                 '        / case when REZERV_DOLOCILA.KOLIKO_OSEB=0 then 1 else REZERV_DOLOCILA.KOLIKO_OSEB end '+
                 '      ) as Koliko, '+
                 'trunc( REZERV_DOLOCILA.KOLIKO_OSEB - REZERV_DOLOCILA.KORISTI_OSEB ) as Koliko_O, '+
                 'REZERVACIJA.BARVA '+
          'from REZERV_DOLOCILA,TIP_PROSTOR,REZERVACIJA '+
          'where REZERV_DOLOCILA.REZERVACIJA_ID=REZERVACIJA.REZERVACIJA_ID(+) and '+
                '(TIP_PROSTOR.KATEGORIJA_ID = :Kat OR 0 = :Kat) AND '+
                VrstaProstora_stavek +
                'nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = TIP_PROSTOR.VRSTA_PROSTORA AND '+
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
          'select REZERVACIJA_ID,DOLOCILO_ID,STATUS,NAZIV_OSEBA,DATUM_ZAC,DATUM_KON,'+
                 'KATEGORIJA_ID,TIP_PROSTORA,ALI_ZASEDA_LEZ,SPOL,KOLIKO,round(KOLIKO_O/KOLIKO) as KOLIKO_O,BARVA '+
          'from ( '+
          'select REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_ID, '+
                 'REZERVACIJA.STATUS,REZERV_DOLOCILA.NAZIV_OSEBA, '+
                 'REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.DATUM_KON,TIP_PROSTOR.KATEGORIJA_ID, '+
                 'REZERV_DOLOCILA.TIP_PROSTORA,REZERV_DOLOCILA.ALI_ZASEDA_LEZ,REZERV_DOLOCILA.SPOL, '+
                 'trunc( (REZERV_DOLOCILA.KOLIKO_OSEB - REZERV_DOLOCILA.KORISTI_OSEB '+
                 '        ) '+
                 '        * REZERV_DOLOCILA.KOLIKO_SOB '+
                 '        / case when REZERV_DOLOCILA.KOLIKO_OSEB=0 then 1 else REZERV_DOLOCILA.KOLIKO_OSEB end '+
                 '      ) as Koliko, '+
                 'trunc( REZERV_DOLOCILA.KOLIKO_OSEB - REZERV_DOLOCILA.KORISTI_OSEB ) as Koliko_O, '+
                 'REZERVACIJA.BARVA '+
          'from REZERV_DOLOCILA,TIP_PROSTOR,REZERVACIJA '+
          'where REZERV_DOLOCILA.REZERVACIJA_ID=REZERVACIJA.REZERVACIJA_ID(+) and '+
                '(TIP_PROSTOR.KATEGORIJA_ID = :Kat OR 0 = :Kat) AND '+
                VrstaProstora_stavek +
                'nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = TIP_PROSTOR.VRSTA_PROSTORA AND '+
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
	                                  'sum(KOLIKO_O) as KOLIKO_O, '+
	                                  'BARVA '+
                                    ' FROM ( '+ sqlRezervacije.SQL.Text + ') '+
                                    ' group by REZERVACIJA_ID, STATUS, NAZIV_OSEBA, DATUM_ZAC, DATUM_KON, BARVA '
      else if PoKategorijah=2 then
        sqlRezervacije.SQL.Text := 'SELECT REZERVACIJA_ID, 0.0 as DOLOCILO_ID, '+
                                          'STATUS, NAZIV_OSEBA, DATUM_ZAC, DATUM_KON, '+
	                                  'KATEGORIJA_ID, '+
	                                  '0.0 as TIP_PROSTORA, ''N'' as ALI_ZASEDA_LEZ, ''M'' as SPOL, '+
	                                  'sum(KOLIKO) as KOLIKO, '+
	                                  'sum(KOLIKO_O) as KOLIKO_O, '+
	                                  'BARVA '+
                                    ' FROM ( '+ sqlRezervacije.SQL.Text + ') '+
                                    ' group by REZERVACIJA_ID, STATUS, NAZIV_OSEBA, DATUM_ZAC, DATUM_KON, KATEGORIJA_ID, BARVA ';

    end
    else
      sqlRezervacije.SQL.Text :=
        'select REZERVACIJA_ID,DOLOCILO_ID,STATUS,NAZIV_OSEBA,DATUM_ZAC,DATUM_KON,'+
               'KATEGORIJA_ID,TIP_PROSTORA,ALI_ZASEDA_LEZ,SPOL,KOLIKO,round(KOLIKO_O/KOLIKO) as KOLIKO_O,BARVA '+
        'from ( '+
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
           'round( REZERV_DOLOCILA.KOLIKO_OSEB - '+
           '         (REZERV_DOLOCILA.KORISTI_OSEB + sum(nvl(REZERV_PROSTORI.KOLIKO_OSEB,0)-nvl(REZERV_PROSTORI.KORISTI_OSEB,0))) '+
           '      ) as Koliko_O, '+
               'REZERVACIJA.BARVA '+
        'from REZERV_DOLOCILA,TIP_PROSTOR,REZERV_PROSTORI,REZERVACIJA '+
        'where REZERV_DOLOCILA.REZERVACIJA_ID=REZERV_PROSTORI.REZERVACIJA_ID(+) and '+
              'REZERV_DOLOCILA.DOLOCILO_ID=REZERV_PROSTORI.DOLOCILO_ID(+) and '+
              'REZERV_DOLOCILA.REZERVACIJA_ID=REZERVACIJA.REZERVACIJA_ID(+) and '+
              '(TIP_PROSTOR.KATEGORIJA_ID = :Kat OR 0 = :Kat) AND '+
              VrstaProstora_stavek +
              'nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = TIP_PROSTOR.VRSTA_PROSTORA AND '+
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
    //sqlRezervacije.ParamByName('Datum').asDateTime:=Date;
    sqlRezervacije.ParamByName('Datum').asDateTime:=ObracunskiDanes;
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
  var
    SavePoKategorijah : integer;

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
            SetPodatkiCelice(X+I,Y, Naziv,8,8,
                                                                Cur_Part, {sqlZakupPOGODBA_ID.AsInteger}
                                                                0,0,'','',
                                                                X, X+Dni-1, Y, Y);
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
              SetPodatkiCelice(X,Y, Naziv,8,8,
                                                                Cur_Part, {sqlZakupPOGODBA_ID.AsInteger}
                                                                0,0,'','',
                                                                X,X, Y, Y);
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
            SetPodatkiCelice(X, Y, sqlZakupNAZIV.AsString,8,8,
                                   sqlZakupPARTNER_ID.AsInteger, {sqlZakupPOGODBA_ID.AsInteger}
                                   0,0,'','',
                                   X,X, Y, Y);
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
            SetPodatkiCelice(X,Y, sqlZakupNAZIV.AsString,8,8,
                                                              sqlZakupPARTNER_ID.AsInteger, {sqlZakupPOGODBA_ID.AsInteger}
                                                              0,0,'','', X,X, Y, Y);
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

              SetPodatkiCelice(X+I,Y, sqlZakupNAZIV.AsString,8,8,
                                                                  sqlZakupPARTNER_ID.AsInteger, {sqlZakupPOGODBA_ID.AsInteger}
                                                                  0,0,'','',
                                                                  X,X, Yy, Yy+Iy);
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
    if ObdelajZakupBrezChechTP_prm then begin
      SavePoKategorijah := PoKategorijah;
      PoKategorijah := 1;
    end;

    sqlZakup.Close;
    sqlZakup.paramByName('Obrat').AsInteger := TekociObrat;
    sqlZakup.ParamByName('Kat').asinteger:=IzbranaKat;
    sqlZakup.paramByName('Datum').AsDateTime := Datum_Od;
    sqlZakup.paramByName('DatumDo').AsDateTime := Datum_Do;
    if not MsSql then
      sqlZakup.paramByName('Danes').AsDateTime := Date
    else
      sqlZakup.ParamByName('TipP').AsInteger := TipProstora;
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

    if ObdelajZakupBrezChechTP_prm then begin
      PoKategorijah := SavePoKategorijah;
    end;
  end;


  procedure PostaviRezervacije_kred;

    procedure PostaviPodatkeSobe;
    var
      D_od,D_do : TDateTime;
      Tip_Kat_id,
      StSob,N,
      Dni,X,Y,I,J,K : Integer;
      Niz,CurrTipNaziv : string;
      OK : boolean;
      CurrTip, CurrPart, CurrPog, CurrRez : LongInt;
      //Bookmark_1 : TBookmarkStr;
      Bookmark_1 : TBookmark;
    begin
      repeat
        CurrTip := sqlRezervacije_kredTIP_GOST_ID.AsInteger;
        CurrTipNaziv := sqlRezervacije_kredNAZIV.AsString;
        CurrPart := sqlRezervacije_kredPARTNER_ID.AsInteger;
        CurrPog := sqlRezervacije_kredPOGODBA_ID.AsInteger;
        CurrRez := sqlRezervacije_kredREZERVACIJA_ID.AsInteger;
        Bookmark_1 := sqlRezervacije_kred.Bookmark;

        D_od := sqlRezervacije_kredDATUM.AsDateTime;

        repeat
          D_do := sqlRezervacije_kredDATUM.AsDateTime;
          sqlRezervacije_kred.next;
        until sqlRezervacije_kred.EOF or (CurrTip <> sqlRezervacije_kredTIP_GOST_ID.AsInteger) OR
                                         (CurrPart <> sqlRezervacije_kredPARTNER_ID.AsInteger) OR
                                         (CurrPog <> sqlRezervacije_kredPOGODBA_ID.AsInteger) OR
                                         (CurrRez <> sqlRezervacije_kredREZERVACIJA_ID.AsInteger) OR
                                         (D_do+1 <> sqlRezervacije_kredDATUM.AsDateTime);

        Dni := Trunc(D_do) - Trunc(D_od) + 1;

        sqlRezervacije_kred.Bookmark := Bookmark_1;

        PoisciVstaviProstoVrsto(D_od,Dni-1,CurrTip,CurrTipNaziv, X,Y);

        I := 0;
        repeat

//          mreza.cells[X+I,Y] := IntToStr(sqlRezervacije_kredKOLIKO_S.AsInteger);
          if sqlRezervacije_kredKOLIKO_Z.AsInteger <> 0 then begin
            if (Sumiraj_kred = 1) AND (sqlRezervacije_kredSTATUS.AsString = 'Z') then
//              mreza.cells[X+I,Y] := IntToStr(sqlRezervacije_kredKOLIKO_Z.AsInteger)
              mreza.cells[X+I,Y] := IntToStr(sqlRezervacije_kredKOLIKO_S.AsInteger)
            else
              mreza.cells[X+I,Y] := IntToStr(sqlRezervacije_kredKOLIKO_S.AsInteger)+'/'+
                                    IntToStr(sqlRezervacije_kredKOLIKO_Z.AsInteger);
          end
          else
            mreza.cells[X+I,Y] := IntToStr(sqlRezervacije_kredKOLIKO_S.AsInteger);


          if (sqlRezervacije_kredSTATUS.AsString = 'N') then
            Barva := 4
          else if (sqlRezervacije_kredSTATUS.AsString = 'P') then
            Barva := 5
          else if (sqlRezervacije_kredSTATUS.AsString = 'U') OR (sqlRezervacije_kredSTATUS.AsString = 'W') OR (sqlRezervacije_kredSTATUS.AsString = 'X') OR (sqlRezervacije_kredSTATUS.AsString = 'L') OR (sqlRezervacije_kredSTATUS.AsString = 'Y') then
            Barva := 14
          else if (sqlRezervacije_kredSTATUS.AsString = 'I') then
            Barva := 15
          else if (sqlRezervacije_kredSTATUS.AsString = 'A') then
            Barva := 17
          else if (sqlRezervacije_kredSTATUS.AsString = 'O') then
            Barva := 19
          else if (sqlRezervacije_kredSTATUS.AsString = 'R') then
            Barva := 29
          else if (sqlRezervacije_kredSTATUS.AsString = 'M') then
            Barva := 30
          else if (sqlRezervacije_kredSTATUS.AsString = 'S') then
            Barva := 32
          else if (sqlRezervacije_kredSTATUS.AsString = 'V') then
            Barva := 21
          else if (sqlRezervacije_kredSTATUS.AsString = 'T') then
            Barva := 23
          else if (sqlRezervacije_kredSTATUS.AsString = 'Z') then
            Barva := 8 {25}
          else begin
            Barva := sqlRezervacije_kredTIP_GOST_ID.AsInteger;

            case sqlRezervacije_kredTIP_GOST_ID.AsInteger of
              1 :  Barva := 1;
              3 :  if sqlRezervacije_kredSTATUS.AsString = 'X' then Barva := $00C08000 else Barva := 8;
              4 :  Barva := 2;
              else Barva := sqlRezervacije_kredTIP_GOST_ID.AsInteger;
            end;
          end;

         { if ShowBarve AND (sqlRezervacijeBARVA.AsInteger <> 0) then
            Barva := sqlRezervacijeBARVA.AsInteger;  }



{
    Naziv       : string[50];
    Status      : LongInt;
    Barva       : LongInt;
    Prijava     : LongInt;
    Rezervacija : LongInt;
    Dolocilo    : LongInt;
    Spol        : string[30];
    Zaseda      : string[30];
}
          SetPodatkiCelice(X+I, Y, sqlRezervacije_kredNazivPartner.AsString,
                                   sqlRezervacije_kredTIP_GOST_ID.AsInteger,
                                   Barva,
                                   sqlRezervacije_kredREZERVACIJA_ID.AsInteger,
                                   sqlRezervacije_kredPARTNER_ID.AsInteger,
                                   sqlRezervacije_kredPOGODBA_ID.AsInteger,
                                   sqlRezervacije_kredPOGODBA_OPIS.AsString,
                                   sqlRezervacije_kredKOLIKO.AsString,
//                                   sqlRezervacije_kredSTATUS.AsString {sqlRezervacije_kredNAZIV.AsString},
                                   X, X+Dni-1, Y, Y);


          sqlRezervacije_kred.next;
          Inc(I);

        until sqlRezervacije_kred.EOF or (CurrTip <> sqlRezervacije_kredTIP_GOST_ID.AsInteger) OR
                                         (CurrPart <> sqlRezervacije_kredPARTNER_ID.AsInteger) OR
                                         (CurrPog <> sqlRezervacije_kredPOGODBA_ID.AsInteger) OR
                                         (CurrRez <> sqlRezervacije_kredREZERVACIJA_ID.AsInteger) OR
                                         (D_do < sqlRezervacije_kredDATUM.AsDateTime);

      until sqlRezervacije_kred.EOF;
    end;

  var
    Sumiraj_str, Stavek, Status_rez : string;
    StartTime, StopTime, KonecTime: TDateTime;
begin
{ save 21.02.2011 - v aktualnem sql dodan razbit prikaz alotma: poleg zakup+rezervacije dodana vrstica samo rezervacije

select A.OBRAT_ID,
       A.PARTNER_ID,
       SUBSTR(nvl(PARTNER.NAZIV,A.NAZIV_OSEBA),1,40) as NazivPartner,
       A.POGODBA_ID,
       A.REZERVACIJA_ID,
       A.STATUS,
       POGODBA.KON_OSEBA as POGODBA_OPIS,
       A.TIP_GOST_ID, A.NAZIV,
       A.DATUM,
       SUM(A.KOLIKO_S) as KOLIKO_S
from (
  SELECT DATUM, OBRAT_ID, PARTNER_ID, POGODBA_ID, REZERVACIJA_ID, NAZIV_OSEBA, STATUS, TIP_GOST_ID, NAZIV, MAX(KOLIKO_S) KOLIKO_S
  FROM (
    select DATUM.DATUM, ZAKUP.OBRAT_ID,
           decode(TIP_GOST.SUMIRAJ,1,0,nvl(ZAKUP.PARTNER_ID,0)) as PARTNER_ID,
           decode(TIP_GOST.SUMIRAJ,1,0,nvl(ZAKUP.POGODBA_ID,0)) as POGODBA_ID,
           0.0 as REZERVACIJA_ID, '' as NAZIV_OSEBA, '' as STATUS,
           nvl(TIP_GOST.SORT_ID,TIP_GOST.TIP_GOST_ID) as TIP_GOST_ID,
           decode(TIP_GOST.SORT_ID,null,TIP_GOST.NAZIV,TIP_GOST.OPIS) as NAZIV,
           sum(Decode(Sign(DATUM.DATUM - Trunc(SysDate) - ZAKUP.OPCIJA + 1),1,ZAKUP.STEVILO,0)) AS KOLIKO_S
    from ZAKUP,POGODBA,DATUM,TIP_GOST
    where POGODBA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+) and
--          nvl(POGODBA.STATUS,'P') = 'P' and
          ZAKUP.POGODBA_ID = POGODBA.POGODBA_ID and
          ZAKUP.OBRAT_ID between :OdObr AND :DoObr and
          DATUM.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO-1 and
          ZAKUP.DATUM_DO >= :DOd and
          ZAKUP.DATUM_OD <= :DDo and
          DATUM.datum >= :DOd and
          DATUM.datum <= :DDo
    group by DATUM.DATUM, ZAKUP.OBRAT_ID,
             decode(TIP_GOST.SUMIRAJ,1,0,nvl(ZAKUP.PARTNER_ID,0)),
             decode(TIP_GOST.SUMIRAJ,1,0,nvl(ZAKUP.POGODBA_ID,0)),
             nvl(TIP_GOST.SORT_ID,TIP_GOST.TIP_GOST_ID),
             decode(TIP_GOST.SORT_ID,null,TIP_GOST.NAZIV,TIP_GOST.OPIS)
  union all
    SELECT DATUM, OBRAT_ID, PARTNER_ID, POGODBA_ID, REZERVACIJA_ID, NAZIV_OSEBA, STATUS, TIP_GOST_ID, NAZIV, SUM(KOLIKO_S) KOLIKO_S
    FROM (
      select DATUM.DATUM, REZERV_DOLOCILA.OBRAT_ID,
             decode(TIP_GOST.SUMIRAJ,1,0,nvl(REZERV_DOLOCILA.PARTNER_ID,0)) as PARTNER_ID,
             decode(TIP_GOST.SUMIRAJ,1,0,nvl(REZERVACIJA.POGODBA_ID,0)) as POGODBA_ID,
             decode(TIP_GOST.SUMIRAJ,1,0,decode(TIP_GOST.SORT_ID,2,REZERV_DOLOCILA.REZERVACIJA_ID,0)) as REZERVACIJA_ID,
             decode(TIP_GOST.SUMIRAJ,1,'',decode(TIP_GOST.SORT_ID,2,REZERVACIJA.NAZIV_OSEBA,'' )) as NAZIV_OSEBA,
             decode(TIP_GOST.SUMIRAJ,1,'',decode(TIP_GOST.SORT_ID,2,REZERVACIJA.STATUS,'' )) as STATUS,
             nvl(TIP_GOST.SORT_ID,TIP_GOST.TIP_GOST_ID) as TIP_GOST_ID,
             decode(TIP_GOST.SORT_ID,null,TIP_GOST.NAZIV,TIP_GOST.OPIS) as NAZIV,
             sum(REZERV_DOLOCILA.KOLIKO_SOB - round (decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB - REZERV_DOLOCILA.KORISTI_OSEB ),
                                                                 -1, REZERV_DOLOCILA.KOLIKO_OSEB, REZERV_DOLOCILA.KORISTI_OSEB )
                                                      / (REZERV_DOLOCILA.KOLIKO_OSEB / REZERV_DOLOCILA.KOLIKO_SOB) ) ) KOLIKO_S
      from REZERV_DOLOCILA,REZERVACIJA,DATUM,TIP_GOST
      where REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+) and
            REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID and
            REZERV_DOLOCILA.OBRAT_ID between :OdObr AND :DoObr and
            nvl(REZERV_DOLOCILA.STATUS,' ') <> 'S' and
            DATUM.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV_DOLOCILA.DATUM_KON-1 and
            REZERV_DOLOCILA.DATUM_KON >= :DOd and
            REZERV_DOLOCILA.DATUM_ZAC <= :DDo and
            REZERV_DOLOCILA.DATUM_ZAC >= TRUNC(SYSDATE) and
            DATUM.datum >= :DOd and
            DATUM.datum <= :DDo
      group by DATUM.DATUM, REZERV_DOLOCILA.OBRAT_ID,
             decode(TIP_GOST.SUMIRAJ,1,0,nvl(REZERV_DOLOCILA.PARTNER_ID,0)),
             decode(TIP_GOST.SUMIRAJ,1,0,nvl(REZERVACIJA.POGODBA_ID,0)),
             decode(TIP_GOST.SUMIRAJ,1,0,decode(TIP_GOST.SORT_ID,2,REZERV_DOLOCILA.REZERVACIJA_ID,0)),
             decode(TIP_GOST.SUMIRAJ,1,'',decode(TIP_GOST.SORT_ID,2,REZERVACIJA.NAZIV_OSEBA,'' )),
             decode(TIP_GOST.SUMIRAJ,1,'',decode(TIP_GOST.SORT_ID,2,REZERVACIJA.STATUS,'' )),
             nvl(TIP_GOST.SORT_ID,TIP_GOST.TIP_GOST_ID),
             decode(TIP_GOST.SORT_ID,null,TIP_GOST.NAZIV,TIP_GOST.OPIS)
    union all
      select DATUM.DATUM, PREMESTITEV.OBRAT_ID,
             decode(TIP_GOST.SUMIRAJ,1,0,nvl(PRIJAVA.SKUPINA_ID,0)) as PARTNER_ID,
             decode(TIP_GOST.SUMIRAJ,1,0,nvl(REZERVACIJA.POGODBA_ID,0)) as POGODBA_ID,
             decode(TIP_GOST.SUMIRAJ,1,0,decode(TIP_GOST.SORT_ID,2,PRIJAVA.REZERVACIJA_ID,0)) as REZERVACIJA_ID,
             decode(TIP_GOST.SUMIRAJ,1,'',decode(TIP_GOST.SORT_ID,2,REZERVACIJA.NAZIV_OSEBA,'' )) as NAZIV_OSEBA,
             decode(TIP_GOST.SUMIRAJ,1,'',decode(TIP_GOST.SORT_ID,2,nvl(REZERVACIJA.STATUS,'P'),'' )) as STATUS,
             nvl(TIP_GOST.SORT_ID,TIP_GOST.TIP_GOST_ID) as TIP_GOST_ID,
             decode(TIP_GOST.SORT_ID,null,TIP_GOST.NAZIV,TIP_GOST.OPIS) as NAZIV,
             count(distinct decode(DATUM.DATUM - PRIJAVA.DAT_ODH, 0, NULL, PREMESTITEV.PROSTOR_ID )) as KOLIKO_S
        from DATUM,PREMESTITEV,PRIJAVA,REZERVACIJA,TIP_GOST
       where PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+)
         and PRIJAVA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID(+)
         and PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID
         and (   (    PREMESTITEV.STATUS = 'N'
                  and (DATUM.DATUM between TRUNC (PREMESTITEV.DAT_ZAC)
                              and PREMESTITEV.DAT_KON - 1  )  )
              or (    PREMESTITEV.STATUS = 'B'
                  and (DATUM.DATUM between   TRUNC (PREMESTITEV.DAT_ZAC) + 1
                              and PREMESTITEV.DAT_KON  )  )
              or (    PREMESTITEV.STATUS = 'A'
                  and (DATUM.DATUM between TRUNC (PREMESTITEV.DAT_ZAC)
                              and PREMESTITEV.DAT_KON  )  )  )
         and PREMESTITEV.DAT_KON >= :DOd
         and TRUNC (PREMESTITEV.DAT_ZAC) <= :DDo
         and PREMESTITEV.PRIJAVLJEN IN ('N', 'D')
         and PREMESTITEV.VRSTA_PROSTORA = 0
         and PREMESTITEV.VRSTA_STORITVE = 3
         and PREMESTITEV.OBRAT_ID between :OdObr AND :DoObr
         and DATUM.DATUM >= :DOd
         and DATUM.DATUM <= :DDo
      group by DATUM.DATUM, PREMESTITEV.OBRAT_ID,
             decode(TIP_GOST.SUMIRAJ,1,0,nvl(PRIJAVA.SKUPINA_ID,0)),
             decode(TIP_GOST.SUMIRAJ,1,0,nvl(REZERVACIJA.POGODBA_ID,0)),
             decode(TIP_GOST.SUMIRAJ,1,0,decode(TIP_GOST.SORT_ID,2,PRIJAVA.REZERVACIJA_ID,0)),
             decode(TIP_GOST.SUMIRAJ,1,'',decode(TIP_GOST.SORT_ID,2,REZERVACIJA.NAZIV_OSEBA,'' )),
             decode(TIP_GOST.SUMIRAJ,1,'',decode(TIP_GOST.SORT_ID,2,nvl(REZERVACIJA.STATUS,'P'),'' )),
             nvl(TIP_GOST.SORT_ID,TIP_GOST.TIP_GOST_ID),
             decode(TIP_GOST.SORT_ID,null,TIP_GOST.NAZIV,TIP_GOST.OPIS)
    )
    GROUP BY DATUM, OBRAT_ID, PARTNER_ID, POGODBA_ID, REZERVACIJA_ID, NAZIV_OSEBA, STATUS, TIP_GOST_ID, NAZIV
  )
  GROUP BY DATUM, OBRAT_ID, PARTNER_ID, POGODBA_ID, REZERVACIJA_ID, NAZIV_OSEBA, STATUS, TIP_GOST_ID, NAZIV
) A, PARTNER, POGODBA
where
  A.PARTNER_ID = PARTNER.PARTNER_ID(+) and
  A.POGODBA_ID = POGODBA.POGODBA_ID(+)
group by A.OBRAT_ID,
       A.PARTNER_ID,
       SUBSTR(nvl(PARTNER.NAZIV,A.NAZIV_OSEBA),1,40),
       A.POGODBA_ID,
       A.REZERVACIJA_ID,
       A.STATUS,
       POGODBA.KON_OSEBA,
       A.TIP_GOST_ID, A.NAZIV,
       A.DATUM
having SUM(A.KOLIKO_S) <> 0
order by A.OBRAT_ID,
         TIP_GOST_ID, PARTNER_ID, POGODBA_ID, REZERVACIJA_ID,
         A.DATUM

}

{  save
select A.OBRAT_ID,
       A.PARTNER_ID,
       SUBSTR(PARTNER.NAZIV,1,40) as NazivPartner,
       A.POGODBA_ID,
       A.REZERVACIJA_ID,
       A.STATUS,
       POGODBA.KON_OSEBA as POGODBA_OPIS,
       A.TIP_GOST_ID, A.NAZIV,
       A.DATUM,
       SUM(A.KOLIKO_S) as KOLIKO_S
from (
  SELECT DATUM, OBRAT_ID, PARTNER_ID, POGODBA_ID, REZERVACIJA_ID, STATUS, TIP_GOST_ID, NAZIV, MAX(KOLIKO_S) KOLIKO_S
  FROM (
    select DATUM.DATUM, ZAKUP.OBRAT_ID,
           decode(TIP_GOST.SUMIRAJ,1,0,nvl(ZAKUP.PARTNER_ID,0)) as PARTNER_ID,
  		   decode(TIP_GOST.SUMIRAJ,1,0,nvl(ZAKUP.POGODBA_ID,0)) as POGODBA_ID,
		   0.0 as REZERVACIJA_ID, '' as STATUS,
           nvl(TIP_GOST.SORT_ID,TIP_GOST.TIP_GOST_ID) as TIP_GOST_ID,
  		   decode(TIP_GOST.SORT_ID,null,TIP_GOST.NAZIV,TIP_GOST.OPIS) as NAZIV,
           sum(Decode(Sign(DATUM.DATUM - Trunc(SysDate) - ZAKUP.OPCIJA + 1),1,ZAKUP.STEVILO,0)) AS KOLIKO_S
    from ZAKUP,POGODBA,DATUM,TIP_GOST
    where POGODBA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+) and
          ZAKUP.POGODBA_ID = POGODBA.POGODBA_ID and
          ZAKUP.OBRAT_ID between :OdObr AND :DoObr and
          DATUM.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO-1 and
          ZAKUP.DATUM_DO >= :DOd and
          ZAKUP.DATUM_OD <= :DDo and
          DATUM.datum >= :DOd and
          DATUM.datum <= :DDo
    group by DATUM.DATUM, ZAKUP.OBRAT_ID,
             decode(TIP_GOST.SUMIRAJ,1,0,nvl(ZAKUP.PARTNER_ID,0)),
  		     decode(TIP_GOST.SUMIRAJ,1,0,nvl(ZAKUP.POGODBA_ID,0)),
             nvl(TIP_GOST.SORT_ID,TIP_GOST.TIP_GOST_ID),
  		     decode(TIP_GOST.SORT_ID,null,TIP_GOST.NAZIV,TIP_GOST.OPIS)
  union all
    select DATUM.DATUM, REZERV_DOLOCILA.OBRAT_ID,
           decode(TIP_GOST.SUMIRAJ,1,0,nvl(REZERV_DOLOCILA.PARTNER_ID,0)) as PARTNER_ID,
  		   decode(TIP_GOST.SUMIRAJ,1,0,nvl(REZERVACIJA.POGODBA_ID,0)) as POGODBA_ID,
  		   decode(TIP_GOST.SUMIRAJ,1,0,decode(TIP_GOST.SORT_ID,2,REZERV_DOLOCILA.REZERVACIJA_ID,0)) as REZERVACIJA_ID,
  		   decode(TIP_GOST.SUMIRAJ,1,'',decode(TIP_GOST.SORT_ID,2,REZERVACIJA.STATUS,'' )) as STATUS,
           nvl(TIP_GOST.SORT_ID,TIP_GOST.TIP_GOST_ID) as TIP_GOST_ID,
  		   decode(TIP_GOST.SORT_ID,null,TIP_GOST.NAZIV,TIP_GOST.OPIS) as NAZIV,
  		   sum(REZERV_DOLOCILA.KOLIKO_SOB - round (decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB - REZERV_DOLOCILA.KORISTI_OSEB ),
                                                               -1, REZERV_DOLOCILA.KOLIKO_OSEB, REZERV_DOLOCILA.KORISTI_OSEB )
                                                    / (REZERV_DOLOCILA.KOLIKO_OSEB / REZERV_DOLOCILA.KOLIKO_SOB) ) ) KOLIKO_S
    from REZERV_DOLOCILA,REZERVACIJA,DATUM,TIP_GOST
    where REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+) and
          REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID and
          REZERV_DOLOCILA.OBRAT_ID between :OdObr AND :DoObr and
          nvl(REZERV_DOLOCILA.STATUS,' ') <> 'S' and
          DATUM.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV_DOLOCILA.DATUM_KON-1 and
          REZERV_DOLOCILA.DATUM_KON >= :DOd and
          REZERV_DOLOCILA.DATUM_ZAC <= :DDo and
          REZERV_DOLOCILA.DATUM_ZAC >= TRUNC(SYSDATE) and
          DATUM.datum >= :DOd and
          DATUM.datum <= :DDo
    group by DATUM.DATUM, REZERV_DOLOCILA.OBRAT_ID,
           decode(TIP_GOST.SUMIRAJ,1,0,nvl(REZERV_DOLOCILA.PARTNER_ID,0)),
           decode(TIP_GOST.SUMIRAJ,1,0,nvl(REZERVACIJA.POGODBA_ID,0)),
  		   decode(TIP_GOST.SUMIRAJ,1,0,decode(TIP_GOST.SORT_ID,2,REZERV_DOLOCILA.REZERVACIJA_ID,0)),
		   decode(TIP_GOST.SUMIRAJ,1,'',decode(TIP_GOST.SORT_ID,2,REZERVACIJA.STATUS,'' )),
           nvl(TIP_GOST.SORT_ID,TIP_GOST.TIP_GOST_ID),
  		   decode(TIP_GOST.SORT_ID,null,TIP_GOST.NAZIV,TIP_GOST.OPIS)
  )
  GROUP BY DATUM, OBRAT_ID, PARTNER_ID, POGODBA_ID, REZERVACIJA_ID, STATUS, TIP_GOST_ID, NAZIV
union all
  select DATUM.DATUM, PREMESTITEV.OBRAT_ID,
         decode(TIP_GOST.SUMIRAJ,1,0,nvl(PRIJAVA.SKUPINA_ID,0)) as PARTNER_ID,
         decode(TIP_GOST.SUMIRAJ,1,0,nvl(REZERVACIJA.POGODBA_ID,0)) as POGODBA_ID,
         decode(TIP_GOST.SUMIRAJ,1,0,decode(TIP_GOST.SORT_ID,2,PRIJAVA.REZERVACIJA_ID,0)) as REZERVACIJA_ID,
         decode(TIP_GOST.SUMIRAJ,1,'',decode(TIP_GOST.SORT_ID,2,nvl(REZERVACIJA.STATUS,'P'),'' )) as STATUS,
         nvl(TIP_GOST.SORT_ID,TIP_GOST.TIP_GOST_ID) as TIP_GOST_ID,
  		 decode(TIP_GOST.SORT_ID,null,TIP_GOST.NAZIV,TIP_GOST.OPIS) as NAZIV,
         count(distinct decode(DATUM.DATUM - PRIJAVA.DAT_ODH, 0, NULL, PREMESTITEV.PROSTOR_ID )) as KOLIKO_S
    from DATUM,PREMESTITEV,PRIJAVA,REZERVACIJA,TIP_GOST
   where PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+)
     and PRIJAVA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID(+)
     and PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID
     and (   (    PREMESTITEV.STATUS = 'N'
              and (DATUM.DATUM between TRUNC (PREMESTITEV.DAT_ZAC)
                          and PREMESTITEV.DAT_KON - 1  )  )
          or (    PREMESTITEV.STATUS = 'B'
              and (DATUM.DATUM between   TRUNC (PREMESTITEV.DAT_ZAC) + 1
                          and PREMESTITEV.DAT_KON  )  )
          or (    PREMESTITEV.STATUS = 'A'
              and (DATUM.DATUM between TRUNC (PREMESTITEV.DAT_ZAC)
                          and PREMESTITEV.DAT_KON  )  )  )
     and PREMESTITEV.DAT_KON >= :DOd
     and TRUNC (PREMESTITEV.DAT_ZAC) <= :DDo
     and PREMESTITEV.PRIJAVLJEN IN ('N', 'D')
     and PREMESTITEV.VRSTA_PROSTORA = 0
     and PREMESTITEV.VRSTA_STORITVE = 3
     and PREMESTITEV.OBRAT_ID between :OdObr AND :DoObr
     and DATUM.DATUM >= :DOd
     and DATUM.DATUM <= :DDo
  group by DATUM.DATUM, PREMESTITEV.OBRAT_ID,
         decode(TIP_GOST.SUMIRAJ,1,0,nvl(PRIJAVA.SKUPINA_ID,0)),
         decode(TIP_GOST.SUMIRAJ,1,0,nvl(REZERVACIJA.POGODBA_ID,0)),
         decode(TIP_GOST.SUMIRAJ,1,0,decode(TIP_GOST.SORT_ID,2,PRIJAVA.REZERVACIJA_ID,0)),
         decode(TIP_GOST.SUMIRAJ,1,'',decode(TIP_GOST.SORT_ID,2,nvl(REZERVACIJA.STATUS,'P'),'' )),
         nvl(TIP_GOST.SORT_ID,TIP_GOST.TIP_GOST_ID),
  		 decode(TIP_GOST.SORT_ID,null,TIP_GOST.NAZIV,TIP_GOST.OPIS)
) A, PARTNER, POGODBA
where
  A.PARTNER_ID = PARTNER.PARTNER_ID(+) and
  A.POGODBA_ID = POGODBA.POGODBA_ID(+)
group by A.OBRAT_ID,
       A.PARTNER_ID,
       SUBSTR(PARTNER.NAZIV,1,40),
       A.POGODBA_ID,
       A.REZERVACIJA_ID,
       A.STATUS,
       POGODBA.KON_OSEBA,
       A.TIP_GOST_ID, A.NAZIV,
       A.DATUM
having SUM(A.KOLIKO_S) <> 0
order by A.OBRAT_ID,
         TIP_GOST_ID, PARTNER_ID, POGODBA_ID, REZERVACIJA_ID,
         A.DATUM

}

//  dmBazeROS.PreveriPripravljenostConnectaZaZahtevneSQL;


    StartTime := Now;
    sqlRezervacije_kred.Close;

    Sumiraj_str := IntToStr(Sumiraj_kred);
    if not MsSql then begin
//      if Sumiraj_kred = 1 then
//        sqlRezervacije_kred.SQL.Text := sqlRezervacije_kred_osn1.SQL.Text
//      else
//        sqlRezervacije_kred.SQL.Text := sqlRezervacije_kred_osn.SQL.Text;

      if Sumiraj_kred = 1 then
        Stavek := sqlRezervacije_kred_osn1.SQL.Text
      else
        Stavek := sqlRezervacije_kred_osn.SQL.Text;

      if dlgPlahta_DP.cbStatusiRez.Checked[Pos('U',CrkeStatusa)-1] then
        Status_rez:='(''W'',''L'',''X'')'
      else
        Status_rez:='(''W'',''L'',''X'',''U'')';

      sqlRezervacije_kred.SQL.Text := Replace(Stavek, ':Status_rez', Status_rez, false);
    end;

    sqlRezervacije_kred.ParamByName('OdObr').asInteger:=TekociObrat;
    sqlRezervacije_kred.ParamByName('DoObr').asInteger:=TekociObrat;
    if MsSql then
      sqlRezervacije_kred.ParamByName('Kat').asinteger:=IzbranaKat
    else begin
      if PlahtaPosebProstori_prm AND cbPosebni.Checked then begin
        sqlRezervacije_kred.ParamByName('VP').asinteger:=1;
        sqlRezervacije_kred.ParamByName('OdObrPP').asInteger:=OdObr_pp;
        sqlRezervacije_kred.ParamByName('DoObrPP').asInteger:=DoObr_pp;
      end
      else begin
        sqlRezervacije_kred.ParamByName('VP').asinteger:=0;
        sqlRezervacije_kred.ParamByName('OdObrPP').asInteger:=TekociObrat;
        sqlRezervacije_kred.ParamByName('DoObrPP').asInteger:=TekociObrat;
      end;
      sqlRezervacije_kred.ParamByName('TG_Individual').asinteger:=TG_Individual_prm;
      if Recepcija_prm = 'BLED_GHT' then
        sqlRezervacije_kred.ParamByName('CheckOpcija').asinteger:=0
      else
        sqlRezervacije_kred.ParamByName('CheckOpcija').asinteger:=1;
    end;
// Igor 22.01.2013 <<

    sqlRezervacije_kred.ParamByName('DOd').asDateTime:=Datum_od;
    sqlRezervacije_kred.ParamByName('DDo').asDateTime:=Datum_do;
    StopTime := Now;
    sqlRezervacije_kred.Open;
    KonecTime := Now;

    if not(sqlRezervacije_kred.EOF) then begin

      PostaviPodatkeSobe;

    end;

    sqlRezervacije_kred.Close;

//    dmKronologija.VpisiKronologijo(0, AppGlob.Uporabnik, Now,
//      'Plahta 1 - Start: ' + FormatDateTime('dd.mm.yyyy hh:nn:ss:zz', StartTime) +
//                 ' Stop: ' + FormatDateTime('hh:nn:ss:zz', StopTime) +
//                ' Konec: ' + FormatDateTime('hh:nn:ss:zz', KonecTime));

  end;

var
  x,y : integer;
  OldCursor : TCursor;
  lStepName : string;

begin  { OsveziPlahto }
  OldCursor := Screen.Cursor;
  Screen.Cursor := crHourGlass;
  if StatusBar.Panels.Count > 2 then begin
    StatusBar.Panels[2].Text := 'Osvežujem plahto...';
    StatusBar.Update;
  end;

  SobaToRow := TDictionary<Integer, Integer>.Create;
  if Mreza.HandleAllocated then
    SendMessage(Mreza.Handle, WM_SETREDRAW, 0, 0);
  try
    try
      lStepName := 'PobrisiPodatke';
      PobrisiPodatke;
    for x := FixRow to mreza.rowcount - 1 do begin
      if mreza.Objects[0, x] <> nil then begin
        y := Integer(mreza.Objects[0, x]) mod 100000;
        if (y <> 0) and (not SobaToRow.ContainsKey(y)) then
          SobaToRow.Add(y, x);
      end;
    end;

  if Plahta_ObracunskiDanes_prm then
    ObracunskiDanes := Trunc(DatumZadnjegaObracuna(Tekociobrat))
  else
    ObracunskiDanes := Date;


  if Oblika_kred <> 2 then begin
    if ShowPrijave then begin lStepName := 'PostaviPrijave'; PostaviPrijave; end;
    if ShowRezervF then begin lStepName := 'PostaviFizicRezerv'; PostaviFizicRezerv; end;
    if ShowBlok then begin lStepName := 'PostaviBlokirane'; PostaviBlokirane; end;
    if ShowNeupor then begin lStepName := 'PostaviNeuporabne'; PostaviNeuporabne; end;
    if ShowZakup then begin lStepName := 'PostaviZakupeSob'; PostaviZakupeSob; end;
    if ShowRezerv then begin lStepName := 'PostaviRezervacije'; PostaviRezervacije; end;
    if ShowZakup then begin lStepName := 'PostaviZakupe'; PostaviZakupe; end;
    if PlahtaShowNeociscena_prm then begin lStepName := 'PostaviNeociscene'; PostaviNeociscene; end;
  end
  else begin
    lStepName := 'PostaviRezervacije_kred';
    PostaviRezervacije_kred;
  end;
  lStepName := 'PovdariOznaceneKoordinate';

  edSearch.Text := ''; //{$IFNDEF PROGRAM_PRODAJA}
  {$IFNDEF PROGRAM_PRODAJA}
  ActiveControl := Mreza;
  {$ENDIF}

  PovdariOznaceneKoordinate(mreza.Col, mreza.Row);

  try
    if Assigned(frmZasedenostSobe) and frmZasedenostSobe.Visible then begin
      frmZasedenostSobe.PostaviPregled;
      frmZasedenostSobe.Refresh;
    end;
  except
  end;

      lStepName := 'PostaviStProsto';
      PostaviStProsto;
    except
      on E: Exception do begin
        E.Message := '[' + lStepName + '] ' + E.Message;
        raise;
      end;
    end;

  if PlahtaMreza_prm AND (Oblika_kred<>2) then begin
    for x:=mreza.FixedCols to mreza.colcount-1 do
      for y:=mreza.FixedRows to mreza.rowcount-1 do begin
        if (mreza.cells[x,y] <> '') and (mreza.cells[x,y] <> 'NAPAKA') then
          mreza.cells[x,y]:='';
      end;
  end;

  Timer1.Enabled := true;
  finally
    SobaToRow.Free;
    if Mreza.HandleAllocated then begin
      SendMessage(Mreza.Handle, WM_SETREDRAW, 1, 0);
      RedrawWindow(Mreza.Handle, nil, 0, RDW_ERASE or RDW_FRAME or RDW_INVALIDATE or RDW_ALLCHILDREN);
    end;
    if StatusBar.Panels.Count > 2 then
      StatusBar.Panels[2].Text := '';
    Screen.Cursor := OldCursor;
  end;
end;

function PotemniBarvo(ABarva: TColor; AOdstotek: Integer = 15): TColor;
var
  lRGB: COLORREF;
  lR, lG, lB: Integer;
begin
  lRGB := ColorToRGB(ABarva);
  lR := (GetRValue(lRGB) * (100 - AOdstotek)) div 100;
  lG := (GetGValue(lRGB) * (100 - AOdstotek)) div 100;
  lB := (GetBValue(lRGB) * (100 - AOdstotek)) div 100;
  if lR < 0 then lR := 0;
  if lG < 0 then lG := 0;
  if lB < 0 then lB := 0;
  Result := TColor(RGB(lR, lG, lB));
end;

procedure TdlgPlahta.MrezaDrawCell(Sender: TObject; Col, Row: Integer;
  RectT: TRect; State: TGridDrawState);
const penwidth=1;
var
  Barva : TColor;
  statussobe,barva_celice:integer;
  S,Niz : string;
  opomnik, L_rob,D_rob : boolean;
  lixZac, liXKon,
  liYZac,liYKon : integer;
//  lObjekt:Tobject;
  lPodatki:TPodatkiCelice;
  liGridXKon,liGridXZac,
  liGridYZac,liGridYKon:Integer;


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


  procedure PovdariNedelje;
  begin
    S := (Sender as TStringGrid).Cells[Col, Row];

    with Sender as TStringGrid do
      with Canvas do begin

        if opomnik then begin
          try
            if //sqlOpomnik['BARVA'] <> null then
              sqlOpomnik.FieldByName('BARVA').AsInteger <> 0 then
              Brush.Color := sqlOpomnik.FieldByName('BARVA').AsInteger
            else
              Brush.Color := $0080FFFF;
          except
            Brush.Color := $0080FFFF
          end;
        end
        else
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
        if Oblika_kred=2 then
          ExtTextOut(Canvas.Handle, RectT.Left + PremikCenterH(RectT,S), RectT.Top + 1, ETO_CLIPPED or
            ETO_OPAQUE, @RectT, PChar(S), Length(S), nil)
        else
          ExtTextOut(Canvas.Handle, RectT.Left + 1, RectT.Top + 1, ETO_CLIPPED or
            ETO_OPAQUE, @RectT, PChar(S), Length(S), nil);
      end;
  end;

  procedure ObarvajProstoVsehObr;
  begin
    S := (Sender as TStringGrid).Cells[Col, Row];

    with Sender as TStringGrid do
      with Canvas do begin
        Canvas.Font.Color := clGreen;
//        Canvas.Font.Style := [fsBold];

        FillRect(RectT);
        if Oblika_kred=2 then
          ExtTextOut(Canvas.Handle, RectT.Left + PremikCenterH(RectT,S)-2, RectT.Top + 1, ETO_CLIPPED or
            ETO_OPAQUE, @RectT, PChar(S), Length(S), nil)
        else
          ExtTextOut(Canvas.Handle, RectT.Left + 1, RectT.Top + 1, ETO_CLIPPED or
            ETO_OPAQUE, @RectT, PChar(S), Length(S), nil);
      end;
  end;

  procedure ObarvajProsto;
  begin
    S := (Sender as TStringGrid).Cells[Col, Row];

    with Sender as TStringGrid do
      with Canvas do begin
        Canvas.Font.Color := clGreen;
        Canvas.Font.Style := [fsBold];

        FillRect(RectT);
        if Oblika_kred=2 then
          ExtTextOut(Canvas.Handle, RectT.Left + PremikCenterH(RectT,S)-2, RectT.Top + 1, ETO_CLIPPED or
            ETO_OPAQUE, @RectT, PChar(S), Length(S), nil)
        else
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
    with GetPodatkiCelice(Col,Row) do begin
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
      with GetPodatkiCelice(Col-1,Row) do begin
        L_rob := not ((N = Naziv) AND (St = Status) AND (P = Prijava) AND (R = Rezervacija) AND (D = Dolocilo));
      end;

    if Col=mreza.colcount-1 then
      D_rob := true
    else
      with GetPodatkiCelice(Col+1,Row) do begin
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
    if (not PlahtaMreza_prm) OR (Oblika_kred=2) then begin
      with GetPodatkiCelice(Col,Row) do begin
        N := Naziv;
        St := Status;
        P := Prijava;
        R := Rezervacija;
        D := Dolocilo;
      end;

      if S = 'NAPAKA' then begin
        L_rob := false;
        D_rob := false;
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
        with GetPodatkiCelice(Col-1,Row) do begin
          L_rob := not ((N = Naziv) AND (St = Status) AND (P = Prijava) AND (R = Rezervacija) AND (D = Dolocilo));
        end;

      if (Col=mreza.colcount-1) OR (statussobe=8) then
        D_rob := true
      else
        with GetPodatkiCelice(Col+1,Row) do begin
          D_rob := not ((N = Naziv) AND (St = Status) AND (P = Prijava) AND (R = Rezervacija) AND (D = Dolocilo));
        end;

    end
    else begin

      if (GetPodatkiCelice(Col,Row).xZac <> 0) AND (GetPodatkiCelice(Col,Row).xKon <> 0) then begin
        lixzac := GetPodatkiCelice(Col,Row).xZac;
        lixKon := GetPodatkiCelice(Col,Row).xKon;
      end
      else begin
        i:=1;
        try
          while( (GetPodatkiCelice(Col-i,Row).Naziv = GetPodatkiCelice(Col,Row).Naziv) AND
               (GetPodatkiCelice(Col-i,Row).Prijava = GetPodatkiCelice(Col,Row).Prijava) AND
               (GetPodatkiCelice(Col-i,Row).Rezervacija = GetPodatkiCelice(Col,Row).Rezervacija) AND
               (S <> 'NAPAKA') ) do
            inc(i);
        except
        end;
        lixZac:=col-i+1;

        i:=1;
        try
          while( (GetPodatkiCelice(Col+i,Row).Naziv = GetPodatkiCelice(Col,Row).Naziv) AND
               (GetPodatkiCelice(Col+i,Row).Prijava = GetPodatkiCelice(Col,Row).Prijava) AND
               (GetPodatkiCelice(Col+i,Row).Rezervacija = GetPodatkiCelice(Col,Row).Rezervacija) AND
               (S <> 'NAPAKA') ) do
           inc(i);
        except
        end;
        lixKon:=col+i-1;
      end;
    end;
  end;

  function JeOpomnik(Dat : TDateTime) : boolean;
  begin
    Result := false;

    if sqlOpomnik.Active then
      Result := sqlOpomnik.Locate('DATUM',Dat,[]);
  end;


  procedure ObdelajPoNovem;    // DELAJ PO NOVEM
  var
    lrect, lFrameRect:Trect;
    ltmpFont:TFont;
    i,j,k:integer;
    lbIstaSoba:boolean;
    lPodatki1:TPodatkiCelice;
    liSobaZac:Integer;
    lsSoba,lsSoba1:String;
    tempRect : TRect;
  begin
    lbIstaSoba:=false;
    (Sender as TStringGrid).Canvas.Font.Assign(Mreza.Font);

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
      if opomnik then begin
        try
          if sqlOpomnik.FieldByName('BARVA').AsInteger <> 0 then
            Brush.Color := sqlOpomnik.FieldByName('BARVA').AsInteger
          else
            Brush.Color := $0080FFFF
        except
          Brush.Color := $0080FFFF
        end;
      end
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


//izris zgornjega levega kota (fixedCols x fixedRows)
try
   if (col < Mreza.FixedCols) and (row < Mreza.FixedRows) then
   begin
     with (Sender as TStringGrid).Canvas do
     begin
       Brush.Color := Mreza.FixedColor;
       Brush.Style := bsSolid;
       FillRect(RectT);
       if Mreza.Cells[col, row] <> '' then
         TextOut(RectT.Left + 2, RectT.Top + PremikCenterV(RectT), Mreza.Cells[col, row]);
     end;
     exit;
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
          Font.style:=Font.style+[fsBold]
        else
          Font.style:=Font.style-[fsBold];

        if not ((row = 0) and ((DayOfWeek(Integer(mreza.Objects[Col,0])) = 1) or opomnik)) then
        begin
          Brush.Color := Mreza.FixedColor;
          Brush.Style := bsSolid;
        end;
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
      lPodatki:=GetPodatkiCelice(Mreza.col,Mreza.row);
      with  (Sender as TStringGrid).Canvas do
      begin
        if cbPosebni.Checked and IsRowPosebni(row) then
          Brush.Color := $00E6E6E6
        else
          Brush.Color := Mreza.FixedColor;
        Brush.Style := bsSolid;
        FillRect(RectT);
        ltmpFont:=Font;
        if (row=Mreza.row) then
          Font.style:=Font.style+[fsBold]
        else
          Font.style:=Font.style-[fsBold];
        TextOut(RectT.Left+2,RectT.Top+PremikCenterV(rectT), mreza.Cells[col,row] );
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
              lPodatki:=GetPodatkiCelice(col,row);

              //todo: ko bo yzac,kon pravi se lahko to odstrani! in spodaj if false
              (*
              if  abs(lPodatki.yZac-lPodatki.yKon)>0 then
              if  (pos(mreza.Cells[0,row-1],mreza.Cells[0,row])>0) then
                lPodatki:=GetPodatkiCelice(col,row-1);
              *)

              if (lPodatki.yZac>0) then //tukaj izbere najbolj zgorni objekt za pravilni izris
              if (Row>lPodatki.yZac) then
              try
                lPodatki:=GetPodatkiCelice(col,lPodatki.yZac);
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
              lPodatki:=GetPodatkiCelice(col,row);

          except
            lPodatki:=NIL;
exit;
          end;


          if Assigned(lPodatki) then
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
            begin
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

                28: begin Brush.Color:=Barve[27].FillRectC;  Pen.Color:=Barve[27].RectangleC; Font:=Barve[27].Font end;
                29: begin Brush.Color:=Barve[28].FillRectC;  Pen.Color:=Barve[28].RectangleC; Font:=Barve[28].Font end;

                30: begin Brush.Color:=Barve[29].FillRectC;  Pen.Color:=Barve[29].RectangleC; Font:=Barve[29].Font end;
                31: begin Brush.Color:=Barve[30].FillRectC;  Pen.Color:=Barve[30].RectangleC; Font:=Barve[30].Font end;

                32: begin Brush.Color:=Barve[31].FillRectC;  Pen.Color:=Barve[31].RectangleC; Font:=Barve[31].Font end;
                33: begin Brush.Color:=Barve[32].FillRectC;  Pen.Color:=Barve[32].RectangleC; Font:=Barve[32].Font end;

                98: begin Brush.Color:=Barve[18].FillRectC;  Pen.Color:=Barve[18].RectangleC; Font:=Barve[18].Font end;
                99: begin Brush.Color:=Barve[18].FillRectC;  Pen.Color:=Barve[18].RectangleC; Font:=Barve[18].Font end;

                else begin//izriše oznaèeno celico kjer ni termina
//                  Brush.Style:=bsDiagCross;  //bsClear;
                  Brush.Style:=bsClear;
                  Pen.Color:=clBlack;
                  Font.Color:=clwhite;
                end;
              end;//with case

              if (((lPodatki.xZac<=Mreza.col) and (lPodatki.xKon>=Mreza.col)) and
                  ((lPodatki.yZac<=Mreza.row) and (lPodatki.yKon>=Mreza.row)) and
                  (not Dragging)) or lbIstaSoba then
              begin
                if VseBarve.Barve[0].FillRectC = clNone then
                begin
                  if Brush.Style <> bsClear then
                    Brush.Color := PotemniBarvo(Brush.Color, 15);
                end
                else
                begin
                  Brush.Color := VseBarve.Barve[0].FillRectC;
                  Brush.Style := bsSolid;
                end;
              end;

              if (btnRez_prod.Down) and (lPodatki.yZac=lPodatki.yKon) then begin
                Font.Name := 'Smal font';
                Font.Size := 5;
              end;

              if (not cbLezisca.Checked) and (lPodatki.Zaseda='D') then begin
                Font.style:=Font.style+[fsItalic];
                Font.style:=Font.style+[fsUnderline];
//                Brush.Style:=bsDiagCross;
              end;


              if (lPodatki.Barva > 100) AND (lPodatki.Status <> 20) then
                Brush.Color:=lPodatki.Barva;

            end;//else if

            //èe gre za skupino eventov bo spremenilo barvo notranjosti kot aktivno vsem podobnim!
            //podobnost sedaj gleda glede na Rezervacija
                                       //kliknjena celica
//            if lPodatki.Rezervacija=GetPodatkiCelice(mreza.col,mreza.row).rezervacija then  Brush.Color:=VseBarve.Barve[0].FillRectC;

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
              //lrect.top:=lrect.top+trunc(pen.width/2)+1;
              lrect.top:=lrect.top;
              //lrect.Bottom:=lrect.Bottom-trunc(pen.width);
              lrect.Bottom:=lrect.Bottom;
              //lrect.Left:=lrect.Left+Pen.Width;
              lrect.Left:=lrect.Left;
              //lrect.Right:=lrect.Right-Pen.Width;
              lrect.Right:=lrect.Right;

              if PlahtaNeuporabneManjsaVisina_prm and (lPodatki.Status = 99) then begin
                lrect.top:=lrect.top + 1;
                lrect.Bottom:=lrect.Bottom - 2;
                lrect.Left:=lrect.Left + 1;
                lrect.Right:=lrect.Right - 1;
              end;


             //izpiši text
              lFrameRect := lrect;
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

              if ((lPodatki.xZac <= Mreza.Col) and (lPodatki.xKon >= Mreza.Col) and
                  (lPodatki.yZac <= Mreza.Row) and (lPodatki.yKon >= Mreza.Row) and
                  (not Dragging)) or lbIstaSoba then
              begin
                Brush.Color := VseBarve.Barve[0].RectangleC;
                Brush.Style := bsSolid;
                TempRect := Rect(lFrameRect.Left - 1, lFrameRect.Top - 1, lFrameRect.Right + 1, lFrameRect.Bottom + 1);
                FrameRect(TempRect);
                FrameRect(lFrameRect);
              end;

            end;//with

            with (sender as TDrawGrid).Canvas do
            begin
              if (col= lixzac) then//èrta navpièno spredaj
              begin
                //with (sender as TDrawGrid).Canvas do
                begin
                  //Polyline([Point(RectT.Left+trunc(Pen.Width/2) ,RectT.Top),Point(RectT.Left,RectT.Bottom)])
                end;
              end;

              if (lixKon =col) then//èrta navpièno zadaj
  //            with (sender as TDrawGrid).Canvas do
              begin
                //Polyline([Point(RectT.Right-trunc(Pen.Width/2),RectT.Top),Point(RectT.Right-trunc(Pen.Width/2),RectT.Bottom)]);
              end;

              if (col>=lixzac) and ((lixKon=-1) or (col<=lixKon)) then//èrta zgoraj in èrta spodaj
              //with (sender as TDrawGrid).Canvas do
              begin

                if (lPodatki.yZac = row) then
                  //Polyline([Point(RectT.Left ,RectT.Top+trunc(Pen.Width/2)),Point(RectT.Right,RectT.Top+trunc(Pen.Width/2))]);    //èrta zgoraj
                if (lPodatki.yKon = row) then
                  //Polyline([Point(RectT.Left ,RectT.Bottom-trunc(Pen.Width/2)),Point(RectT.Right,RectT.Bottom-trunc(Pen.Width/2))] ); //èrta spodaj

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
               then begin
                 Brush.color:=Mreza.FixedColor;
                 Brush.Style := bsSolid;
               end
// ZIP
               else if (mreza.cells[0,row]='') AND (Integer(mreza.Objects[0,row]) mod 100000 = 999)
               then    // obarvanje prebukiranja
                 Brush.color:=$00768EC9 //   $0043BCB6
// ZIP
               else if cbPosebni.Checked and IsRowPosebni(row)
               then begin   // obarvanje posebnih prostorov (en odtenek svetlejše od navadnih celic)
                 if CrnaPlahta_prm AND (Oblika_kred<>2) then
                   Brush.Color := $00424242
                 else
                   Brush.Color := $009A9A9A;
                 Brush.Style := bsSolid;
               end

               else begin
                 Brush.Color := Mreza.Color;
                 Brush.Style := bsSolid;
               end;

               if (mreza.col=col) and (mreza.row=row) then //kliknjena celica
               begin
                 Pen.Width:=penwidth+1;
                 if CrnaPlahta_prm AND (Oblika_kred<>2) then
                   pen.Color:=VseBarve.barve[0].RectangleC
                 else
                   pen.Color:=clblack;
               end
               else begin //riše prazne celice
                 if CrnaPlahta_prm AND (Oblika_kred<>2) then
                   pen.color:= clGray
                 else
                   pen.color:= Mreza.FixedColor;

                 pen.Width:=1;
               end;

               if (mreza.col=col) and (mreza.row=row) then
               begin
                 if VseBarve.Barve[0].FillRectC = clNone then
                 begin
                   if Brush.Style <> bsClear then
                     Brush.Color := PotemniBarvo(Brush.Color, 15);
                 end
                 else
                 begin
                   Brush.Color := VseBarve.Barve[0].FillRectC;
                   Brush.Style := bsSolid;
                 end;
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
                   //Polyline([Point(RectT.Left,RectT.Top), Point(RectT.Right,RectT.Top)]);//zgoraj
               end;
    //ZIP

               if not ((mreza.col+1=col) and (mreza.row=row)) then
                 //Polyline([Point(RectT.Left,RectT.Top), Point(RectT.left,RectT.Bottom)]);//levo V



             except
             end;

          end;

          if (Mreza.Col = Col) and (Mreza.Row = Row) and ((not Assigned(lPodatki)) or (lPodatki.yZac < Mreza.FixedRows)) then
          begin
            with (Sender as TStringGrid).Canvas do
            begin
              Brush.Color := VseBarve.Barve[0].RectangleC;
              Brush.Style := bsSolid;
              TempRect := Rect(RectT.Left - 1, RectT.Top - 1, RectT.Right + 1, RectT.Bottom + 1);
              FrameRect(TempRect);
              FrameRect(RectT);
            end;
          end;
exit;
        end;//if (col>Mreza.FixedCols-1) and (row>Mreza.FixedRows-1) then

  end;




  procedure ZapisiDatume;
  var
    i : integer;
    S : string;
  begin
    with  (Sender as TStringGrid).Canvas do
    begin
       FillRect(RectT);
       i:=integer(mreza.Objects[col,row]);
       S:=formatdatetime('ddd',i);
//       TextOut(RectT.Left+4,RectT.Top+1,  S);
       TextOut(RectT.Left+PremikCenterH(RectT,S),RectT.Top-1, S);
       S:=formatdatetime('DD',i)+'.';
       TextOut(RectT.Left+PremikCenterH(RectT,S),RectT.Top+12, S);
       S:=formatdatetime('mmm',i);
       TextOut(RectT.Left+PremikCenterH(RectT,S),RectT.Top+23, S);

//     +PremikCenterV(rectT)

    end;
  end;



var
  lRect:TRect;

begin
////----- samo test !!!!!
//  if (Col>0) AND (Row>=FixRow) then begin
//    (Sender as TStringGrid).Canvas.Pen.Color := clRed;//clDkGray;
//    // "Set the Style property to bsClear to eliminate flicker when the object
//    // repaints" (I don't know if this helps).
//    (Sender as TStringGrid).Canvas.Brush.Style := bsClear;
//    // Draw a line from the cell's top-right to its bottom-right:
//    (Sender as TStringGrid).Canvas.MoveTo(RectT.Right, RectT.Top);
//    (Sender as TStringGrid).Canvas.LineTo(RectT.Right, RectT.Bottom);
//    // Make the horizontal line.
//    (Sender as TStringGrid).Canvas.LineTo(RectT.Left, RectT.Bottom);
//    // The other vertical line.
//    (Sender as TStringGrid).Canvas.LineTo(RectT.Left, RectT.Top);
//
////// druga varianta
////    with (Sender as TStringGrid).Canvas do
////    begin
////      Brush.Color:= clRed;
////      FrameRect(lRect);
////    end;
//
//  end;
////-----

  if PlahtaMreza_prm AND (Oblika_kred<>2) then begin

    // DELAJ PO NOVEM
      ObdelajPoNovem;

  end
  else begin
    opomnik := false;
    if row=0 then
      opomnik := JeOpomnik(Integer(mreza.Objects[Col,0]));

    if (Row=0) AND ((DayOfWeek(Integer(mreza.Objects[Col,0])) = 1) OR opomnik) then
      PovdariNedelje;

    if (Col>0) AND (Row=0) AND (Oblika_kred=2) then
      ZapisiDatume;

    if PlahtaKapacitaVsehObr_prm AND ((Oblika_kred=2) OR Plahta1KapacitaVsehObr_prm) then begin
      if (Col>0) AND (Row>=1) AND (Row<FixRow-3) then
        ObarvajProstoVsehObr;
    end;
//    else begin
      if (Col>0) AND (Row=FixRow-2{1}) then
        ObarvajNerazporejeno;

      if (Col>0) AND (Row=FixRow-1{2}) {AND (Oblika_kred=2)} then
        ObarvajProsto;
//    end;

    if (Col>0) AND (Row>=FixRow) then begin
      S := (Sender as TStringGrid).Cells[Col, Row];

      with GetPodatkiCelice(Col,Row) do begin
        statussobe:=status;
        barva_celice:=Barva;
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
      end
// Igor 22.01.2013 >>  OK
      else if (Oblika_kred = 2) AND (cbPosebni.Checked) AND (Integer(mreza.Objects[0,row])>100) then begin
//               then    // obarvanje posebnih prostorov
        with Sender as TStringGrid do
          with Canvas do begin
            Brush.color:=$00768EC9; //   $0043BCB6
            FillRect(RectT);
            ExtTextOut(Canvas.Handle, RectT.Left + 1, RectT.Top + 1, ETO_CLIPPED or
              ETO_OPAQUE, @RectT, PChar(S), Length(S), nil);
          end;
      end;
// Igor 22.01.2013 <<



      if (statussobe in [1,2,3,4,5,6,7,8,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,28,29,30,31,32,33,98,99]) then begin
        with Sender as TStringGrid do
          with Canvas do begin
            Brush.Color := clBlack;
            FillRect(RectT);
          end;
      end;

      if Oblika_kred <> 2 then begin

        if statussobe=1 then begin
          Barva := clRed;

          with Sender as TStringGrid do
            with Canvas do begin

              Brush.Color := Barva;
              Canvas.Font.Name := 'Fixedsys';

              PreveriRobove;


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
        end
        else if (statussobe in [2,3,4,5,6,7,8,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,28,29,30,31,32,33,98,99]) then begin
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
          else if (statussobe=18) OR (statussobe=19) then    // opcija
            Barva := $00016CFE  //$008000FF
          else if (statussobe=28) OR (statussobe=29) then    // avans
            Barva := $00C080FF
          else if (statussobe=30) OR (statussobe=31) then    // pot. neplaèana
            Barva := $0089BCF5
          else if (statussobe=32) OR (statussobe=33) then    // seminar
            Barva := $00FF8080
          else if (statussobe=20) then
            Barva := $009B0EE7  {-$000DA2F2}
          else if (statussobe=23) OR (statussobe=24) then
            Barva := $00FF80FF {clGreen}
          else if (statussobe=16) OR (statussobe=17) {OR (statussobe=23) OR (statussobe=24)} then begin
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
      end

      else begin   { Oblika_kred = 2 -- upoštevaj barvo celice }

// Igor 22.01.2013 >>  OK
        if (statussobe in [1,2,3,4,5,6,7,8,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,28,29,30,31,32,33,98,99]) OR
           (statussobe > 100) then begin
// Igor 22.01.2013 <<

          if statussobe=1 then
            Barva := clRed
          else if statussobe=3 then begin
            if barva_celice<>8 then
              Barva := barva_celice
            else
              Barva := clBlue;
          end
          else if statussobe=4 then
            Barva := clLime

          else begin
            if barva_celice=1 then
              Barva := clRed
            else if barva_celice=2 then
              Barva := clLime{clGreen}
            else if (barva_celice=3) OR (barva_celice=26) then
              Barva := clWhite
            else if barva_celice=4 then
              Barva := clGreen
            else if barva_celice=6 then
              Barva := clOlive
            else if barva_celice=7 then
              Barva := clBlue
            else if barva_celice=8 then
              Barva := clBlue
            else if (barva_celice=12) OR (barva_celice=14) OR (barva_celice=21) OR (barva_celice=22) then
              Barva := clSilver
            else if (barva_celice=13) OR (barva_celice=15) then
              Barva := $000080FF
            else if (barva_celice=98) then
              Barva := clSilver{clGray}
            else if (barva_celice=99) then
              Barva := clSilver{clGray}
            else if (barva_celice=18) OR (barva_celice=19) then
              Barva := $008000FF
            else if (barva_celice=28) OR (barva_celice=29) then
              Barva := $00C080FF
            else if (barva_celice=30) OR (barva_celice=31) then    // pot. neplaèana
              Barva := $0089BCF5
            else if (barva_celice=32) OR (barva_celice=33) then    // seminar
              Barva := $00FF8080
            else if (barva_celice=20) then
              Barva := $009B0EE7  {-$000DA2F2}
            else if (barva_celice=23) OR (barva_celice=24) then
              Barva := clGreen
            else if (barva_celice=16) OR (barva_celice=17) {OR (barva_celice=23) OR (barva_celice=24)} then begin
              if Recepcija_prm='LARIX' then
                Barva := $00FF8080
              else begin
                if barva_celice=16 then
                  Barva := clWhite
                else
                  Barva := clYellow;
              end;
            end
            else
              Barva := clYellow;
          end;

          with VseBarve do  //nastavitve barv glede na status celice!
          case barva_celice of
            1: begin Barva:=Barve[1].FillRectC;  end;
            2: begin Barva:=Barve[2].FillRectC;  end;
            3: begin Barva:=Barve[5].FillRectC;  end;
            4: begin Barva:=Barve[8].FillRectC;  end;
            5: begin Barva:=Barve[11].FillRectC;  end;
            6: begin Barva:=Barve[14].FillRectC;  end;
            7: begin Barva:=Barve[15].FillRectC;  end;
            8: begin Barva:=Barve[16].FillRectC;  end;

            12: begin Barva:=Barve[6].FillRectC;  end;
            13: begin Barva:=Barve[7].FillRectC;  end;
            14: begin Barva:=Barve[12].FillRectC;  end;
            15: begin Barva:=Barve[13].FillRectC;  end;
            16: begin Barva:=Barve[3].FillRectC;  end;
            17: begin Barva:=Barve[9].FillRectC;  end;
            18: begin Barva:=Barve[4].FillRectC;  end;
            19: begin Barva:=Barve[10].FillRectC;  end;
            20: begin Barva:=Barve[17].FillRectC;  end;

            21: begin Barva:=Barve[19].FillRectC;  end;
            22: begin Barva:=Barve[20].FillRectC;  end;
            23: begin Barva:=Barve[21].FillRectC;  end;
            24: begin Barva:=Barve[22].FillRectC;  end;
            25: begin Barva:=Barve[23].FillRectC;  end;
            26: begin Barva:=Barve[24].FillRectC;  end;

            28: begin Barva:=Barve[27].FillRectC;  end;
            29: begin Barva:=Barve[28].FillRectC;  end;

            30: begin Barva:=Barve[29].FillRectC;  end;
            31: begin Barva:=Barve[30].FillRectC;  end;

            32: begin Barva:=Barve[31].FillRectC;  end;
            33: begin Barva:=Barve[32].FillRectC;  end;

            98: begin Barva:=Barve[18].FillRectC;  end;
            99: begin Barva:=Barve[18].FillRectC;  end;
          end;//with case


          with Sender as TStringGrid do
            with Canvas do begin
              Brush.Color := Barva;

              Canvas.Font.Name := 'Courier New';
              {Canvas.Font.Style := [fsItalic];
              Canvas.Font.Size := 6;}
              {if statussobe in [1,3,8] then
                Canvas.Font.Color := clWhite
              else}
                Canvas.Font.Color := clBlack;

              PreveriRobove;

              if L_rob and D_rob then
                FillRect(Rect(RectT.Left+1, RectT.Top, RectT.Right, RectT.Bottom))
              else if L_rob then
                FillRect(Rect(RectT.Left+1, RectT.Top, RectT.Right, RectT.Bottom))
              else if D_rob then
                FillRect(Rect(RectT.Left, RectT.Top, RectT.Right, RectT.Bottom))
              else
                FillRect(RectT);
              {Canvas.Ellipse(Rect.Left, Rect.Top, Rect.Right, Rect.Bottom);}

//              ExtTextOut(Canvas.Handle, RectT.Left + 1, RectT.Top + 1, ETO_CLIPPED{ or
//              ETO_OPAQUE}, @RectT, PChar(S), Length(S), nil);
              ExtTextOut(Canvas.Handle, RectT.Left + PremikCenterH(RectT,S), RectT.Top + 1, ETO_CLIPPED{ or
              ETO_OPAQUE}, @RectT, PChar(S), Length(S), nil);
            end;

        end;


      end;


      if S = 'NAPAKA' then
        PrikaziNapako;

      if gdFocused in State then
      with Sender as TStringGrid do
        with Canvas do begin
          Brush.Color := VseBarve.Barve[0].RectangleC;
          Brush.Style := bsSolid;
          FrameRect(RectT);
          FrameRect(Rect(RectT.Left + 1, RectT.Top + 1, RectT.Right - 1, RectT.Bottom - 1));
        end;
    end;

  end;  // po starem
end;

procedure TdlgPlahta.btnRefreshClick(Sender: TObject);
begin
  {$IFNDEF PROGRAM_PRODAJA}
  ActiveControl := Mreza;
  {$ENDIF}
  PostaviPlahto(true);
end;

procedure TdlgPlahta.MrezaKeyPress(Sender: TObject; var Key: Char);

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
          if copy(AnsiUpperCase(GetPodatkiCelice(X,Y).naziv),1,Length(niz)) =
                  AnsiUpperCase(niz) then begin
            mreza.row:=Y;
            mreza.col:=X;
            Result := true;
            exit;
          end;
    end;
  end;

begin
//  if Key in [' '..#126,'Š','š','Ž','ž','È','è','Æ','æ','Ð','ð','ä','Ä','ö','Ö','ü','Ü'] then begin
  if Key <> #8 then begin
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
procedure TdlgPlahta.VrniPodatkeCelice(X,Y : integer; var Dat : TDateTime;
                                                      var Tip,Soba,StatusS,
                                                          Prij,Rez,Dol : Integer;
                                                      var Naz : string);
begin
  try
    Dat := Integer(mreza.Objects[X,0]);
  //  if copy(mreza.cells[0,Y],1,Cifre_TP) <> '' then
  //    Tip := StrToInt(copy(mreza.cells[0,Y],1,Cifre_TP))
    if copy(mreza.cells[0,Y],1,Pos('/',mreza.cells[0,Y])-1) <> '' then
      Tip := StrToInt(Trim(copy(mreza.cells[0,Y],1,Pos('/',mreza.cells[0,Y])-1)))
    else
      Tip := 0;
    Tip := (Integer(mreza.Objects[0,Y]) mod 100000000) div 100000;
    Soba := Integer(mreza.Objects[0,Y]) mod 100000;
    with GetPodatkiCelice(X,Y) do begin
      StatusS := status;
      Prij := Prijava;
      Rez  := Rezervacija;
      Dol  := Dolocilo;
      Naz  := Naziv;
    end;
  except
  end;
end;

procedure TdlgPlahta.VrniPodatkeInDimenzCelice(X,Y : integer; var Dat : TDateTime;
                                               var Tip,Soba,StatusS,
                                                   Prij,Rez,Dol : Integer;
                                               var Naz : string;
                                               var x1,x2,y1,y2 : integer);
begin
  Dat := Integer(mreza.Objects[X,0]);
//  if copy(mreza.cells[0,Y],1,Cifre_TP) <> '' then
//    Tip := StrToInt(copy(mreza.cells[0,Y],1,Cifre_TP))
  if copy(mreza.cells[0,Y],1,Pos('/',mreza.cells[0,Y])-1) <> '' then
    Tip := StrToInt(Trim(copy(mreza.cells[0,Y],1,Pos('/',mreza.cells[0,Y])-1)))
  else
    Tip := 0;
  Tip := (Integer(mreza.Objects[0,Y]) mod 100000000) div 100000;
  Soba := Integer(mreza.Objects[0,Y]) mod 100000;
  with GetPodatkiCelice(X,Y) do begin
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



procedure TdlgPlahta.PrikazZakupPartner(X,Y, Obrat,Tip,Partner:integer;Datum:TDateTime);
var
  I, St_zakup : integer;
begin
  St_zakup := 0;

  for I:=FixRow to mreza.rowcount-1 do
    if (copy(mreza.cells[0,I],1,Cifre_TP) = IntToZeroStr(Tip,Cifre_TP)) AND
       (GetPodatkiCelice(X,I).status = 8) AND
       (GetPodatkiCelice(X,I).Prijava = Partner) then begin

      Inc(St_zakup);
    end;


  ListaZakupPartner(Obrat,Tip,Partner,Datum, St_zakup);
end;

procedure TdlgPlahta.ListaRezerviracij_kred(Obr_id,TG_id,Par_id,Pog_id,Rez_id: integer; Dat : TDateTime);
var
  Rezervac_id, Doloc_id : Integer;
begin
  if (TG_id=3) and (Rez_id=1) then Rez_id:=0;

  if ListaRezervacij_group(Obr_id,TG_id,Par_id,Pog_id,Rez_id,Dat, Rezervac_id,Doloc_id) then
    VsebinaRezervac(Rezervac_id);
end;

procedure TdlgPlahta.MrezaKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var TipSobe,Soba,StatusSobe,P_id,R_id,D_id,BlokID : integer;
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
    if (Soba=0) OR (Oblika_kred=2) then Exit;

    if (Datum = Date) AND (Oblika_rec_rez=1) then begin
      if StatusSobe <= 1 then
        NovaPrijava(Soba)
      else if StatusSobe <> 99 then
        NovaPrijavaRezerv(Soba,R_id,D_id,naziv);
    end
    else if Datum >= Date then begin
      if StatusSobe = 0 then
        NovaDirektRezerv(TipSobe,Datum)
      else if StatusSobe in [2,3,4,5,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,28,29,30,31,32,33] then
        VsebinaRezervac(R_id);
    end;
  end
  else if Key=VK_F2 then begin
    key:=0;

    IzbranaSoba:=Soba;
    if Oblika_kred=2 then
      ListaRezerviracij_kred(Tekociobrat,StatusSobe,R_id,D_id,P_id,Datum)

    else if StatusSobe in [2,3,12,13,16,18,20,22,24,26,28,31,33] then begin
      if ListaFizicneRezerviracijeSobe(Tekociobrat,Soba,Datum, R_id,D_id) then
        VsebinaRezervac(R_id);
        //VsebinaDolocila(R_id,D_id);
    end
    else if StatusSobe in [4,5,14,15,17,19,21,23,25,29,30,32] then begin
      if ListaRezerviracije(R_id,D_id) then
        VsebinaRezervac(R_id);
        //VsebinaDolocila(R_id,D_id);
    end
    else if statussobe = 6 then
      ListaBlokiraneSobe(Tekociobrat,Soba,Datum,BlokID)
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
    {$IFNDEF PROGRAM_PRODAJA}
    ActiveControl := Mreza;
    {$ENDIF}
  end
  else if Key=VK_F3 then begin
    key:=0;

    if StatusSobe <> 0 then begin
      IzbranaSoba:=soba;
      if ListaFizicneRezerviracijeSobe(Tekociobrat,Soba,Datum, R_id,D_id) then
        VsebinaRezervac(R_id);
        //VsebinaDolocila(R_id,D_id);
    end;

    {$IFNDEF PROGRAM_PRODAJA}
    ActiveControl := Mreza;
    {$ENDIF}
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

procedure TdlgPlahta.MrezaDblClick(Sender: TObject);
var TipSobe,Soba,StatusSobe,P_id,R_id,D_id : integer;
    Datum : TDateTime;
    st_gosta : double;
    PrijavaId:integer;
    naziv,naslov,kraj,rojen,opomba:string;
begin
  Timer1.Enabled := false;
  VrniPodatkeCelice(mreza.col,mreza.row , Datum,TipSobe,Soba,StatusSobe,P_id,R_id,D_id,naziv);

  if (Soba=0) OR (Oblika_kred=2) then Exit;

  if (Datum = Date) AND (Oblika_rec_rez=1) then begin
    if StatusSobe <= 1 then
      NovaPrijava(Soba)
    else if StatusSobe <> 99 then
      NovaPrijavaRezerv(Soba,R_id,D_id,naziv);
  end
  else if Datum >= Date then begin
    if StatusSobe = 0 then
      NovaDirektRezerv(TipSobe,Datum)
    else if StatusSobe in [2,3,4,5,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,28,29,30,31,32,33] then
      VsebinaDolocila(R_id,D_id);
  end;
  Timer1.Enabled := true;

  tb_dblClick:=True;
//  MrezaCustomDragEnd(false);


end;

procedure TdlgPlahta.MrezaMouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
var
  ACol, ARow : Longint;
  TipSobe,Soba,StatusSobe,P_id,R_id,D_id,BlokID, T_P : integer;
  Datum : TDateTime;
  st_gosta : double;
  PrijavaId:integer;
  naziv,naslov,kraj,rojen,opomba:string;
  i, X1,X2,Y1,Y2 : integer;

  procedure PrikaziOpomnik;
  var OK : boolean;
  begin
    try
      OK := false;
      if sqlOpomnik.Active then
        OK := sqlOpomnik.Locate('DATUM',Integer(mreza.Objects[ACol,ARow]),[]);

      if OK and (Trim(sqlOpomnikOPIS.AsString) <> '') then
        HintPrikazi(Mreza, Mreza.CellRect(ACol, ARow), Trim(sqlOpomnikOPIS.AsString))
      else
        HintSkrij;
    except
    end;
  end;

begin
  Timer1.Enabled := false;
try

  Premik := false;
  PremikPrepovedan := false;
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
      if Oblika_kred=2 then
        ListaRezerviracij_kred(Tekociobrat,StatusSobe,R_id,D_id,P_id,Datum)

      else if StatusSobe in [2,3,12,13,16,18,20,22,24,26,28,31,33] then begin
        if ListaFizicneRezerviracijeSobe(Tekociobrat,Soba,Datum, R_id,D_id) then
          VsebinaRezervac(R_id);
        //VsebinaDolocila(R_id,D_id);
      end
      else if StatusSobe in [4,5,14,15,17,19,21,23,25,29,30,32] then begin
        if ListaRezerviracije(R_id,D_id) then
          VsebinaRezervac(R_id);
        //VsebinaDolocila(R_id,D_id);
      end
      else if statussobe = 6 then
        ListaBlokiraneSobe(Tekociobrat,Soba,Datum,BlokID)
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
    {$IFNDEF PROGRAM_PRODAJA}
    ActiveControl := Mreza;
    {$ENDIF}
  end

  else if Button = mbLeft then begin

    if (ACol=0) AND (ARow<FixRow) AND (PlahtaCol_0_Width > 300) then begin
      if Col_0_Width = PlahtaCol_0_Width then begin
        Col_0_Width := Col_0_Width - 250;
        Mreza.ColWidths[0] := Col_0_Width;
      end
      else begin
        Col_0_Width := PlahtaCol_0_Width;
        Mreza.ColWidths[0] := Col_0_Width;
      end;
    end

    else if {((Shift = [ssLeft]) OR (Shift = [ssDouble])) AND} (ACol>0) AND (ARow<FixRow) AND (ARow<>1) then begin
      Datum := Integer(mreza.Objects[ACol,0]);
      if (Datum = Date) OR (Datum = Date-1) then begin
        Mreza.col:=ACol;
        if Mreza.ColWidths[mreza.col] > Mreza.DefaultColWidth then
          Mreza.ColWidths[mreza.col] := Mreza.DefaultColWidth
        else
          Mreza.ColWidths[mreza.col] := 150;
      end;
    end

    else if (ACol>0) AND (ARow=1) then begin
//      Datum := Integer(mreza.Objects[ACol,0]);
//      ListaNerazporejenihRezervacij_sumarno(Tekociobrat,Datum,
//                                            Ord(ShowBlok),
//                                            Ord(dlgPlahta_DP.cbStatusiRez.Checked[Pos('U',CrkeStatusa)-1]),      {je ponudba}
//                                            Ord(dlgPlahta_DP.cbStatusiRez.Checked[Pos('V',CrkeStatusa)-1]),      {je S_Opcija}
//                                            T_P);
//      if ListaNerazporejenihRezervacij_sumarno(Tekociobrat,Datum,R_id,D_id) then
//        VsebinaDolocila(R_id,D_id);
    end

    else if (ACol>0) AND (ARow>=FixRow) AND AppGlob.PrivilegijGlob_S_OK then begin
      Mreza.row:=ARow;
      Mreza.col:=ACol;
      VrniPodatkeInDimenzCelice(ACol,ARow , Datum,TipSobe,Soba,StatusSobe,P_id,R_id,D_id,naziv, X1,X2,Y1,Y2);

      if StatusSobe in [2,3,12,13,16,18,20,22,24,26,28,31,33] then begin
        Premik := true;
        PremikPrepovedan := (StatusSobe = 20);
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
      end
      else if StatusSobe <> 0 then begin
        PremikPrepovedan := true;
        PremikStartCol := ACol;
        PremikStartRow := ARow;
      end;

      if PlahtaMreza_prm AND (Oblika_kred<>2) then begin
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

    if (ACol > 0) and (ARow = 1) then
    begin
      Soba := Integer(mreza.Objects[ACol,ARow]) mod 100000;
      HintPanelPrikazi(Mreza, Mreza.CellRect(ACol,ARow), ACol, ARow, soba);
    end
  end;
  Timer1.Enabled := true;
except
  on e:exception do if GExceptionShow then Application.ShowException(e);
end;

end;

procedure TdlgPlahta.MrezaMouseUp(Sender: TObject; Button: TMouseButton;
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
    Napaka, Prosto_L, M_Z, Obrat, TipGosta, TipProgram, Drzava, KolikoSob,KolikoOseb, KolikoOtrok, K_oseb,
    KolikoR_S,KolikoP_S,KolikoR_O,KolikoP_O, S_id, Placnik, PogodbaId, VrstaProstora : Integer;
    S_ai : Double;
    Dat_zac, Dat_kon : TDateTime;
    ImeGosta, AliZasedaLez, SpolDol : string;
    OK, LokTransakcija : boolean;

    function KontrolaGosta : string;
    begin
      Result := '';
      if ImeGosta <> '' then
        Result := ' and REZERV_DOLOCILA.NAZIV_OSEBA = '+QuotedStr(ImeGosta);
    end;

    function KontrolaOtrok : string;
    begin
      Result := '';

      if RezOtrokPopust_prm then
        Result := ' and nvl(REZERV_DOLOCILA.KOLIKO_OTROK,0) = 0 '+
                  ' and nvl(REZERV_DOLOCILA.KOLIKO_OTROK_1,0) = 0 '+
                  ' and nvl(REZERV_DOLOCILA.KOLIKO_OTROK_2,0) = 0 '

      else if RezOtrok_prm  then
        Result := ' and nvl(REZERV_DOLOCILA.KOLIKO_OTROK,0) = 0 ';
    end;

    function ObstajaDolocilo : boolean;
    var dmSQL1:TdmSql;
        S_ai_Str : string;
    begin
      Result := false;

      dmSQL1:=TdmSql.Create(self);
      NovoDolocilo := PremikDolocilo + 1;

      if KolikoOtrok = 0 then begin        // ko je podan otrok, ne združuje doloèil
        if S_id <> 0 then begin
          str(S_ai:16:2,S_ai_Str);

          dmSQL1.Query(KonvertSQL.Prevedi_SQL(
                      'select REZERV_DOLOCILA.DOLOCILO_ID '+
                      ' from REZERV_DOLOCILA '+
                           ' inner join (select REZERVACIJA_ID, DOLOCILO_ID, min(STORITEV_ID) STORITEV_ID, round(AVG (CENIK_AI * CENA),2) CENIK_AI '+
                                         ' from REZERV_STORITVE_DNEVNI '+
                                         ' group by REZERVACIJA_ID, DOLOCILO_ID) RS on RS.REZERVACIJA_ID = REZERV_DOLOCILA.REZERVACIJA_ID '+
                                                                                 ' and RS.DOLOCILO_ID = REZERV_DOLOCILA.DOLOCILO_ID '+
                                                                                 ' and RS.STORITEV_ID = '+IntToStr(S_id)+
                                                                                 ' and RS.CENIK_AI = '+S_ai_Str+  //FloatToStr(S_ai)+
                      ' where REZERV_DOLOCILA.TIP_PROSTORA = '+IntToStr(TipSobe)+
                        ' and REZERV_DOLOCILA.OBRAT_ID = '+IntToStr(Obrat)+
                        KontrolaGosta+
                        KontrolaOtrok+
                        ' and REZERV_DOLOCILA.DATUM_ZAC = '+FormatSQLDate(Dat_zac)+
                        ' and REZERV_DOLOCILA.DATUM_KON = '+FormatSQLDate(Dat_kon)+
                        ' and REZERV_DOLOCILA.TIP_GOST_ID = '+IntToStr(TipGosta)+
                        ' and REZERV_DOLOCILA.TIP_PROGRAM_ID = '+IntToStr(TipProgram)+
                        ' and REZERV_DOLOCILA.DRZAVA_ID = '+IntToStr(Drzava)+
                        ' and nvl(REZERV_DOLOCILA.STATUS,'''+' '+''')<>'''+'S'+''''+
                        ' and nvl(REZERV_DOLOCILA.NAR_PARTNER_ID,0) = '+IntToStr(Placnik)+
                        ' and nvl(REZERV_DOLOCILA.POGODBA_ID,0) = '+IntToStr(PogodbaId)+
                        ' and nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = '+IntToStr(VrstaProstora)+
                        ' and nvl(REZERV_DOLOCILA.ALI_ZASEDA_LEZ,'''+' '+''') = '+QuotedStr(AliZasedaLez)+
                        ' and nvl(REZERV_DOLOCILA.SPOL,'''+' '+''') = '+QuotedStr(SpolDol)+
                        ' and REZERV_DOLOCILA.DOLOCILO_ID <> '+IntToStr(PremikDolocilo)+
                        ' and REZERV_DOLOCILA.REZERVACIJA_ID = '+IntToStr(PremikRezervacija)), 'dbRecepc');
        end
        else
          dmSQL1.Query(KonvertSQL.Prevedi_SQL(
                      'select DOLOCILO_ID from REZERV_DOLOCILA '+
                      ' where TIP_PROSTORA = '+IntToStr(TipSobe)+
                        ' and OBRAT_ID = '+IntToStr(Obrat)+
                        KontrolaGosta+
                        KontrolaOtrok+
                        ' and DATUM_ZAC = '+FormatSQLDate(Dat_zac)+
                        ' and DATUM_KON = '+FormatSQLDate(Dat_kon)+
                        ' and TIP_GOST_ID = '+IntToStr(TipGosta)+
                        ' and TIP_PROGRAM_ID = '+IntToStr(TipProgram)+
                        ' and DRZAVA_ID = '+IntToStr(Drzava)+
                        ' and nvl(REZERV_DOLOCILA.STATUS,'''+' '+''')<>'''+'S'+''''+
                        ' and nvl(REZERV_DOLOCILA.NAR_PARTNER_ID,0) = '+IntToStr(Placnik)+
                        ' and nvl(REZERV_DOLOCILA.POGODBA_ID,0) = '+IntToStr(PogodbaId)+
                        ' and nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = '+IntToStr(VrstaProstora)+
                        ' and nvl(REZERV_DOLOCILA.ALI_ZASEDA_LEZ,'''+' '+''') = '+QuotedStr(AliZasedaLez)+
                        ' and nvl(REZERV_DOLOCILA.SPOL,'''+' '+''') = '+QuotedStr(SpolDol)+
                        ' and DOLOCILO_ID <> '+IntToStr(PremikDolocilo)+
                        ' and REZERVACIJA_ID = '+IntToStr(PremikRezervacija)), 'dbRecepc');

        if (not dmSQL1.Prazno) AND (dmSQL1.SQL.FieldByName('DOLOCILO_ID').AsInteger<>0) then begin

          Result := true;
          NovoDolocilo := dmSQL1.SQL.FieldByName('DOLOCILO_ID').AsInteger;

//          repeat
//            NovoDolocilo := dmSQL1.SQL.FieldByName('DOLOCILO_ID').AsInteger;
//
//            dmSQL.Query(KonvertSQL.Prevedi_SQL(
//                        'select count(1) CNT from ( '+
//                        'select VRSTA_STORITVE, STORITEV_ID, CENIK_AI, OBLIKA_STORITVE, KOLICINA '+
//                        'from REZERV_STORITVE '+
//                        ' where REZERVACIJA_ID = '+IntToStr(PremikRezervacija)+
//                        '   and DOLOCILO_ID = '+IntToStr(PremikDolocilo)+
//                        ' union all '+
//                        'select VRSTA_STORITVE, STORITEV_ID, CENIK_AI, OBLIKA_STORITVE, KOLICINA '+
//                        'from REZERV_STORITVE '+
//                        ' where REZERVACIJA_ID = '+IntToStr(PremikRezervacija)+
//                        '   and DOLOCILO_ID = '+IntToStr(NovoDolocilo)+
//                        ') a '+
//                        'group by VRSTA_STORITVE, STORITEV_ID, CENIK_AI, OBLIKA_STORITVE, KOLICINA '+
//                        'having count(1) = 1'), 'dbRecepc');
//
//            if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('CNT').AsInteger=1) then
//              Result := false
//            else
//              Result := true;
//
//            if not Result then
//              dmSQL1.SQL.Next;
//
//          until dmSQL1.SQL.EOF or Result;

        end;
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

      if Result and (NovoDolocilo = PremikDolocilo) then
        Result := false;
    end;

    function PopraviDolocilo : boolean;
    begin
      result := false;

      dmsql.exec('update REZERV_DOLOCILA set KOLIKO_SOB = KOLIKO_SOB + '+IntToStr(1)+
                                          ', KOLIKO_OSEB = KOLIKO_OSEB + '+IntToStr(KolikoOseb)+
                 ' where REZERV_DOLOCILA.DOLOCILO_ID = '+IntToStr(NovoDolocilo)+
                   ' and REZERV_DOLOCILA.REZERVACIJA_ID = '+IntToStr(PremikRezervacija), 'dbRecepc');

      if dmSQL.SQL.RowsAffected > 0 then begin
        result := true;

        dmsql.Exec(KonvertSQL.Prevedi_SQL(
                   'update REZERV_STORITVE_DNEVNI set KOLICINA = KOLICINA + '+IntToStr(KolikoOseb)+
                                                   ', KOLIKO_Z = KOLIKO_Z + case when substr(OBROKI,1,1)<>''0'' then '+IntToStr(KolikoOseb)+' else 0 end '+
                                                   ', KOLIKO_K = KOLIKO_K + case when substr(OBROKI,2,1)<>''0'' then '+IntToStr(KolikoOseb)+' else 0 end '+
                                                   ', KOLIKO_V = KOLIKO_V + case when substr(OBROKI,3,1)<>''0'' then '+IntToStr(KolikoOseb)+' else 0 end '+
                    ' where VRSTA_STORITVE in (3) '+
                      ' and REZERVACIJA_ID = '+IntToStr(PremikRezervacija)+
                      ' and DOLOCILO_ID = '+IntToStr(NovoDolocilo)), 'dbRecepc');

        dmsql.Exec(KonvertSQL.Prevedi_SQL(
                  'update PRIJAVA_OBROKI set PRIJAVA_ID=PRIJAVA_ID+'+IntToStr(KolikoOseb)+
                                          ', KOLICINA_Z=decode(KOLICINA_Z,0,0,decode(sign(KOLICINA_Z+'+IntToStr(KolikoOseb)+'),1,KOLICINA_Z+'+IntToStr(KolikoOseb)+',0))'+
                                          ', KOLICINA_K=decode(KOLICINA_K,0,0,decode(sign(KOLICINA_K+'+IntToStr(KolikoOseb)+'),1,KOLICINA_K+'+IntToStr(KolikoOseb)+',0))'+
                                          ', KOLICINA_V=decode(KOLICINA_V,0,0,decode(sign(KOLICINA_V+'+IntToStr(KolikoOseb)+'),1,KOLICINA_V+'+IntToStr(KolikoOseb)+',0))'+
                  ' where REZERVACIJA_ID='+IntToStr(PremikRezervacija)+
                    ' and DOLOCILO_ID='+IntToStr(NovoDolocilo)), 'dbRecepc');
      end;
    end;

    procedure VstaviDolocilo;
    begin
      dmsql.exec('INSERT INTO REZERV_DOLOCILA '+
                    '( REZERVACIJA_ID, DOLOCILO_ID, OBRAT_ID, DATUM_ZAC, DATUM_KON, '+
                    '  PARTNER_ID, POGODBA_ID, GOST_ID, NAZIV_OSEBA, ALI_ZASEDA_LEZ, VRSTA_PROSTORA, TIP_PROSTORA, '+
                    '  KOLIKO_SOB, KOLIKO_OSEB, KORISTI_OSEB, TIP_OBROK_P, TIP_OBROK_O, TIP_GOST_ID, '+
                    '  POPUST_ZNES, POP_VALUTA_ID, AKONTACIJA, AKONT_VALUTA_ID, DATUM_AKONT, TIP_PLACILO_ID, '+
                    '  OSEBA_ID, OPOMBA, STATUS, SPOL, DATUM_UPDATE, TIP_PROGRAM_ID, DRZAVA_ID, OBROKI, OPOMBA_G, OPOMBA_Z, '+
                    '  URA_PRIHODA, DIETA, FLAMBE, '+
                    '  KOLIKO_OTROK,KOLIKO_OTROK_1,KOLIKO_OTROK_2,POPUST_ID,POPUST_PROC,POPUST_ID_1,POPUST_PROC_1,POPUST_ID_2,POPUST_PROC_2, '+
                    '  TIP_PK_ID, OPOMBA2, OPOMBA_Z2, NAC_OBR_TT, NAC_OBR_PRIJAVNINA, STATUS_GOSTA, POPUST_ZNES_1, POPUST_ZNES_2, NAR_PARTNER_ID, DATUM_CREATE ) '+
                    '( select REZERVACIJA_ID, '+IntToStr(NovoDolocilo)+', OBRAT_ID, DATUM_ZAC, DATUM_KON, '+
                    '         PARTNER_ID, POGODBA_ID, GOST_ID, NAZIV_OSEBA, ALI_ZASEDA_LEZ, VRSTA_PROSTORA, '+IntToStr(TipSobe)+', '+
                    '         '+IntToStr(1)+', '+IntToStr(KolikoOseb)+', '+IntToStr(0)+', TIP_OBROK_P, TIP_OBROK_O, TIP_GOST_ID, '+
                    '         POPUST_ZNES, POP_VALUTA_ID, AKONTACIJA, AKONT_VALUTA_ID, DATUM_AKONT, TIP_PLACILO_ID, '+
                    '         OSEBA_ID, OPOMBA, STATUS, SPOL, DATUM_UPDATE, TIP_PROGRAM_ID, DRZAVA_ID, OBROKI, OPOMBA_G, OPOMBA_Z, '+
                    '         URA_PRIHODA, DIETA, FLAMBE, '+
                    '         KOLIKO_OTROK,KOLIKO_OTROK_1,KOLIKO_OTROK_2,POPUST_ID,POPUST_PROC,POPUST_ID_1,POPUST_PROC_1,POPUST_ID_2,POPUST_PROC_2, '+
                    '         TIP_PK_ID, OPOMBA2, OPOMBA_Z2, NAC_OBR_TT, NAC_OBR_PRIJAVNINA, STATUS_GOSTA, POPUST_ZNES_1, POPUST_ZNES_2, NAR_PARTNER_ID, DATUM_CREATE '+
                    '  from REZERV_DOLOCILA '+
                    '  where REZERVACIJA_ID = '+IntToStr(PremikRezervacija)+
                    '    and DOLOCILO_ID = '+IntToStr(PremikDolocilo)+ ')', 'dbRecepc');

      dmsql.exec('INSERT INTO REZERV_STORITVE '+
                    '( REZERVACIJA_ID, DOLOCILO_ID, VRSTA_STORITVE, STORITEV_ID, '+
                    '  DATUM_UPDATE, POGODBA_ID, VALUTA_ID, AG_POPUST_ID, AG_POPUST_ODS, CENA, CENIK_AI, OBLIKA_STORITVE, '+
                    '  KOLICINA, NAC_OBR_STORITEV, FIKSNA_CENA, PLACNIK, OBRAT_ID ) '+
                    '( SELECT REZERVACIJA_ID, '+IntToStr(NovoDolocilo)+', VRSTA_STORITVE, STORITEV_ID, '+
                    '         DATUM_UPDATE, POGODBA_ID, VALUTA_ID, AG_POPUST_ID, AG_POPUST_ODS, CENA, CENIK_AI, OBLIKA_STORITVE, '+
                    '         KOLICINA, NAC_OBR_STORITEV, FIKSNA_CENA, PLACNIK, OBRAT_ID '+
                    '  FROM REZERV_STORITVE '+
                    '  where REZERVACIJA_ID = '+IntToStr(PremikRezervacija)+
                    '    and DOLOCILO_ID = '+IntToStr(PremikDolocilo)+ ')', 'dbRecepc');

      try
        dmsql.exec(KonvertSQL.Prevedi_SQL(
                   'INSERT INTO REZERV_STORITVE_DNEVNI '+
                      '( REZERVACIJA_ID, DOLOCILO_ID, VRSTA_STORITVE, STORITEV_ID, '+
                      '  POGODBA_ID, VALUTA_ID, AG_POPUST_ODS, CENA, CENIK_AI, OBLIKA_STORITVE, '+
                      '  KOLICINA, FIKSNA_CENA, PLACNIK, OBRAT_ID, '+
                      '  ID_PROFIL, OPIS_PROFIL, DATUM, NAC_OBR_STORITEV, OBROKI, KUHINJA_ID,KUHINJA_ID_K,KUHINJA_ID_V, KOLIKO_Z,KOLIKO_K,KOLIKO_V) '+
                      '( SELECT REZERVACIJA_ID, '+IntToStr(NovoDolocilo)+', VRSTA_STORITVE, STORITEV_ID, '+
                      '         POGODBA_ID, VALUTA_ID, AG_POPUST_ODS, CENA, CENIK_AI, OBLIKA_STORITVE, '+
                                IntToStr(KolikoOseb)+', FIKSNA_CENA, PLACNIK, OBRAT_ID, '+
                      '         ID_PROFIL, OPIS_PROFIL, DATUM, NAC_OBR_STORITEV, OBROKI, KUHINJA_ID,KUHINJA_ID_K,KUHINJA_ID_V, '+
                      '         case when substr(OBROKI,1,1)<>''0'' then '+IntToStr(KolikoOseb)+' else 0 end, '+
                      '         case when substr(OBROKI,2,1)<>''0'' then '+IntToStr(KolikoOseb)+' else 0 end, '+
                      '         case when substr(OBROKI,3,1)<>''0'' then '+IntToStr(KolikoOseb)+' else 0 end '+
                      '  FROM REZERV_STORITVE_DNEVNI '+
                      '  where REZERVACIJA_ID = '+IntToStr(PremikRezervacija)+
                      '    and DOLOCILO_ID = '+IntToStr(PremikDolocilo)+ ')'), 'dbRecepc');
      except
        on E:exception do begin
          dmKronologija.VpisiKronologijo(0,AppGlob.Uporabnik,Now,
                       'NAPAKA SPREMEMBA (PLAHTA) REZERV_STORITVE_DNEVNI - REZ:'+
                       IntToStr(PremikRezervacija)+'/'+
                       IntToStr(PremikDolocilo)+'-->'+
                       IntToStr(NovoDolocilo)+ ' - ' + E.message);
        end;
      end;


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

    function SobaJeNeuporabne : boolean;
    var  dmSQL1:TdmSql;
    begin
      Result := false;
      dmSQL1:=TdmSql.Create(self);

      try
        dmSQL1.Query('select PROSTOR_ID from PROSTOR ' +
                     'where PROSTOR_ID = '+IntToStr(Soba) +
                      ' and OBRAT_ID = '+IntToStr(Obrat) +
                      ' and STATUS_N = 3 '+
                      ' and DAT_NEUPORAB_OD < '+FormatSQLDate(Dat_kon) +
                      ' and DAT_NEUPORAB_DO > '+FormatSQLDate(Dat_zac) +
                    ' union '+
                    'select PROSTOR_ID from PROSTOR_STANJE ' +
                     'where PROSTOR_ID = '+IntToStr(Soba) +
                      ' and OBRAT_ID = '+IntToStr(Obrat) +
                      ' and STATUS = 3 '+
                      ' and DATUM_OD < '+FormatSQLDate(Dat_kon) +
                      ' and DATUM_DO > '+FormatSQLDate(Dat_zac), 'dbRecepc');


        Result := (not dmSQL1.Prazno) AND
                  (dmSQL1.SQL.FieldByName('PROSTOR_ID').AsInteger = Soba);

      except
      end;
      dmSQL1.Free;
      dmSQL1:=Nil;
    end;

    function PreveriOtroskePopuste : boolean;
    begin
      Result := true;

      if (PremikTipSobe <> TipSobe) and (KolikoSob > 1) and (KolikoOtrok <> 0) then begin
        Result := MessageDlg('Doloèilo ima podane otroške popuste. '+#13#13+
                             'Rezervacijo je potrebno rezdelite med doloèili in roèno uskladiti popuste.'+#13#13#13#13+
                             'Ali nadalujem s postopkom?' ,mtConfirmation,[mbYes,mbNo],0)=mrYes;
      end;
    end;

  begin
    try
//      dmSQL.Query(KonvertSQL.Prevedi_SQL(
//                  'select REZERV_DOLOCILA.OBRAT_ID,REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.DATUM_KON,'+
//                         'REZERV_DOLOCILA.ALI_ZASEDA_LEZ,REZERV_DOLOCILA.SPOL,'+
//                         'REZERV_DOLOCILA.TIP_GOST_ID,REZERV_DOLOCILA.TIP_PROGRAM_ID, REZERV_DOLOCILA.DRZAVA_ID,'+
//                         'REZERV_DOLOCILA.KOLIKO_SOB,REZERV_DOLOCILA.KOLIKO_OSEB OSEB, '+
//                         'nvl(REZERV_DOLOCILA.KOLIKO_OTROK,0)+nvl(REZERV_DOLOCILA.KOLIKO_OTROK_1,0)+nvl(REZERV_DOLOCILA.KOLIKO_OTROK_2,0) KOLIKO_OTROK, '+
//                         'REZERV_PROSTORI.KOLIKO_OSEB,REZERVACIJA.STATUS, REZERV_PROSTORI.NAZIV_OSEBA, '+
//                         'REZERV_STORITVE.STORITEV_ID,REZERV_STORITVE.CENIK_AI '+
//                  'from REZERV_DOLOCILA,REZERV_PROSTORI,REZERVACIJA, REZERV_STORITVE '+
//                  'where REZERVACIJA.REZERVACIJA_ID = REZERV_PROSTORI.REZERVACIJA_ID '+
//                   ' and nvl(REZERV_STORITVE.VRSTA_STORITVE,3) = 3 '+
//                   ' and REZERV_DOLOCILA.REZERVACIJA_ID = REZERV_STORITVE.REZERVACIJA_ID(+) '+
//                   ' and REZERV_DOLOCILA.DOLOCILO_ID = REZERV_STORITVE.DOLOCILO_ID(+) '+
//                   ' and REZERV_DOLOCILA.REZERVACIJA_ID = REZERV_PROSTORI.REZERVACIJA_ID '+
//                   ' and REZERV_DOLOCILA.DOLOCILO_ID = REZERV_PROSTORI.DOLOCILO_ID '+
//                   ' and REZERV_PROSTORI.PROSTOR_ID = '+IntToStr(PremikSoba)+
//                   ' and REZERV_PROSTORI.DOLOCILO_ID = '+IntToStr(PremikDolocilo)+
//                   ' and REZERV_PROSTORI.REZERVACIJA_ID = '+IntToStr(PremikRezervacija)), 'dbRecepc');
      dmSQL.Query(KonvertSQL.Prevedi_SQL(
                  'select REZERV_DOLOCILA.OBRAT_ID,REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.DATUM_KON,'+
                         'REZERV_DOLOCILA.ALI_ZASEDA_LEZ,REZERV_DOLOCILA.SPOL,'+
                         'REZERV_DOLOCILA.TIP_GOST_ID,REZERV_DOLOCILA.TIP_PROGRAM_ID, REZERV_DOLOCILA.DRZAVA_ID,'+
                         'REZERV_DOLOCILA.KOLIKO_SOB,REZERV_DOLOCILA.KOLIKO_OSEB OSEB, '+
                         'nvl(REZERV_DOLOCILA.KOLIKO_OTROK,0)+nvl(REZERV_DOLOCILA.KOLIKO_OTROK_1,0)+nvl(REZERV_DOLOCILA.KOLIKO_OTROK_2,0) KOLIKO_OTROK, '+
                         'REZERV_PROSTORI.KOLIKO_OSEB,REZERVACIJA.STATUS, REZERV_PROSTORI.NAZIV_OSEBA, '+
                         'RS.STORITEV_ID, RS.CENIK_AI, REZERV_DOLOCILA.NAR_PARTNER_ID, '+
                         'REZERV_DOLOCILA.POGODBA_ID, REZERV_DOLOCILA.VRSTA_PROSTORA '+
                  ' FROM REZERV_PROSTORI '+
                       ' inner join REZERV_DOLOCILA on REZERV_DOLOCILA.REZERVACIJA_ID = REZERV_PROSTORI.REZERVACIJA_ID '+
                                                 ' and REZERV_DOLOCILA.DOLOCILO_ID = REZERV_PROSTORI.DOLOCILO_ID '+
                       ' inner join REZERVACIJA on REZERVACIJA.REZERVACIJA_ID = REZERV_PROSTORI.REZERVACIJA_ID '+
                       ' left outer join (select REZERVACIJA_ID, DOLOCILO_ID, min(STORITEV_ID) STORITEV_ID, round(AVG (CENIK_AI * CENA),2) CENIK_AI '+
                                          ' from REZERV_STORITVE_DNEVNI '+
                                          ' group by REZERVACIJA_ID, DOLOCILO_ID) RS on RS.REZERVACIJA_ID = REZERV_DOLOCILA.REZERVACIJA_ID '+
                                                                            ' and RS.DOLOCILO_ID = REZERV_DOLOCILA.DOLOCILO_ID '+
                 ' WHERE REZERV_PROSTORI.PROSTOR_ID = '+IntToStr(PremikSoba)+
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
        S_ai := dmSQL.SQL.FieldByName('CENIK_AI').AsFloat;
        ImeGosta := dmSQL.SQL.FieldByName('NAZIV_OSEBA').AsString;
        Placnik := dmSQL.SQL.FieldByName('NAR_PARTNER_ID').AsInteger;
        PogodbaId := dmSQL.SQL.FieldByName('POGODBA_ID').AsInteger;
        VrstaProstora := dmSQL.SQL.FieldByName('VRSTA_PROSTORA').AsInteger;
        AliZasedaLez := Trim(dmSQL.SQL.FieldByName('ALI_ZASEDA_LEZ').AsString);
        if AliZasedaLez = '' then AliZasedaLez := ' ';
        SpolDol := Trim(dmSQL.SQL.FieldByName('SPOL').AsString);
        if SpolDol = '' then SpolDol := ' ';

        if dmSQL.SQL.FieldByName('ALI_ZASEDA_LEZ').AsString<>'D' then
          M_Z := $FF
        else if dmSQL.SQL.FieldByName('SPOL').AsString = 'M' then
          M_Z := 0
        else
          M_Z := 1;

        KolikoSob := dmSQL.SQL.FieldByName('KOLIKO_SOB').AsInteger;
        KolikoOseb := dmSQL.SQL.FieldByName('KOLIKO_OSEB').AsInteger;
        KolikoOtrok := dmSQL.SQL.FieldByName('KOLIKO_OTROK').AsInteger;

        if (dmSQL.SQL.FieldByName('STATUS').AsString = 'P') OR (dmSQL.SQL.FieldByName('STATUS').AsString = 'A') OR (dmSQL.SQL.FieldByName('STATUS').AsString = 'G') OR
           (dmSQL.SQL.FieldByName('STATUS').AsString = 'R') OR (dmSQL.SQL.FieldByName('STATUS').AsString = 'M') OR (dmSQL.SQL.FieldByName('STATUS').AsString = 'S') then begin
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

        if SobaJeNeuporabne then
          OK := false

        else begin
          if pozor then
            OK := Invert_Prosto(TekociObrat,0,TipSobe,Soba, 0, Dat_zac, Dat_kon,
                                1, { operacija zasedanja }
                                1, { koliko oseb - probamo samo za eno }
                                M_Z, Napaka, Prosto_L)
          else
            OK := true;
        end;

        if OK then
          OK := PreveriOtroskePopuste;

        if OK then begin
          LokTransakcija := not dmBazeROS.dbRecepcija.InTransaction;
          if LokTransakcija then
            dmBazeROS.dbRecepcija.StartTransaction;
          try

//----------------------

          if (PremikTipSobe <> TipSobe) then begin

            if Facility then begin
              dmCheckPTT.ZapisiFacility(4, PremikRezervacija,PremikDolocilo, PremikSoba,PremikSoba);
//              dmCheckPTT.ZapisiFacility(4, PremikRezervacija,PremikDolocilo, PremikSoba,Soba);
//              dmCheckPTT.ZapisiFacility(3, PremikRezervacija,NovoDolocilo, Soba, Soba);
            end;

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
                         'update REZERV_STORITVE_DNEVNI set KOLICINA = '+IntToStr(K_oseb)+
                                                         ', KOLIKO_Z = case when substr(OBROKI,1,1)<>''0'' then '+IntToStr(K_oseb)+' else 0 end '+
                                                         ', KOLIKO_K = case when substr(OBROKI,2,1)<>''0'' then '+IntToStr(K_oseb)+' else 0 end '+
                                                         ', KOLIKO_V = case when substr(OBROKI,3,1)<>''0'' then '+IntToStr(K_oseb)+' else 0 end '+
                          ' where VRSTA_STORITVE in (3) '+
                            ' and REZERVACIJA_ID = '+IntToStr(PremikRezervacija)+
                            ' and DOLOCILO_ID = '+IntToStr(PremikDolocilo)), 'dbRecepc');

              dmsql.Exec(KonvertSQL.Prevedi_SQL(
                         'update PRIJAVA_OBROKI set PRIJAVA_ID=PRIJAVA_ID+'+IntToStr(-KolikoOseb)+
                                                 ', KOLICINA_Z=decode(KOLICINA_Z,0,0,decode(sign(KOLICINA_Z+'+IntToStr(-KolikoOseb)+'),1,KOLICINA_Z+'+IntToStr(-KolikoOseb)+',0))'+
                                                 ', KOLICINA_K=decode(KOLICINA_K,0,0,decode(sign(KOLICINA_K+'+IntToStr(-KolikoOseb)+'),1,KOLICINA_K+'+IntToStr(-KolikoOseb)+',0))'+
                                                 ', KOLICINA_V=decode(KOLICINA_V,0,0,decode(sign(KOLICINA_V+'+IntToStr(-KolikoOseb)+'),1,KOLICINA_V+'+IntToStr(-KolikoOseb)+',0))'+
                         ' where REZERVACIJA_ID='+IntToStr(PremikRezervacija)+
                           ' and DOLOCILO_ID='+IntToStr(PremikDolocilo)), 'dbRecepc');

              if ObstajaDolocilo then begin
                if not PopraviDolocilo then
                  raise Exception.Create('Napaka pri posodobitvi ciljnega doloèila ('+IntToStr(NovoDolocilo)+')');
              end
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
                if PopraviDolocilo then begin

                  dmsql.exec('delete REZERV_DOLOCILA '+
                             ' where DOLOCILO_ID = '+IntToStr(PremikDolocilo)+
                               ' and REZERVACIJA_ID = '+IntToStr(PremikRezervacija), 'dbRecepc');

                  dmsql.exec('delete REZERV_STORITVE '+
                             ' where DOLOCILO_ID = '+IntToStr(PremikDolocilo)+
                               ' and REZERVACIJA_ID = '+IntToStr(PremikRezervacija), 'dbRecepc');

                  dmsql.exec('delete REZERV_STORITVE_DNEVNI '+
                             ' where DOLOCILO_ID = '+IntToStr(PremikDolocilo)+
                               ' and REZERVACIJA_ID = '+IntToStr(PremikRezervacija), 'dbRecepc');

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
                else
                  raise Exception.Create('Napaka pri posodobitvi ciljnega doloèila ('+IntToStr(NovoDolocilo)+')');

              end
              else begin
                NovoDolocilo := PremikDolocilo;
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

            if Facility then begin
//              dmCheckPTT.ZapisiFacility(4, PremikRezervacija,PremikDolocilo, PremikSoba,Soba);
              dmCheckPTT.ZapisiFacility(3, PremikRezervacija,NovoDolocilo, Soba, Soba);
            end;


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
                            '  URA_PRIHODA, DIETA, FLAMBE, KOLIKO_OTROK, TIP_PK_ID, OPOMBA2, NAC_OBR_TT, NAC_OBR_PRIJAVNINA, '+
                            '  STATUS_GOSTA ) '+
                            '( select REZERVACIJA_ID, '+IntToStr(NovoDolocilo)+', OBRAT_ID, DATUM_ZAC, DATUM_KON, '+
                            '         PARTNER_ID, POGODBA_ID, GOST_ID, NAZIV_OSEBA, ALI_ZASEDA_LEZ, VRSTA_PROSTORA, '+IntToStr(TipSobe)+', '+
                            '         '+IntToStr(1)+', '+IntToStr(KolikoOseb)+', '+IntToStr(0)+', TIP_OBROK_P, TIP_OBROK_O, TIP_GOST_ID, POPUST_ID, '+
                            '         POPUST_PROC, POPUST_ZNES, POP_VALUTA_ID, AKONTACIJA, AKONT_VALUTA_ID, DATUM_AKONT, TIP_PLACILO_ID, '+
                            '         OSEBA_ID, OPOMBA, STATUS, SPOL, DATUM_UPDATE, TIP_PROGRAM_ID, DRZAVA_ID, OBROKI, OPOMBA_G, OPOMBA_Z, '+
                            '         URA_PRIHODA, DIETA, FLAMBE, KOLIKO_OTROK, TIP_PK_ID, OPOMBA2, NAC_OBR_TT, NAC_OBR_PRIJAVNINA, STATUS_GOSTA '+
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

            if Facility then begin
              dmCheckPTT.ZapisiFacility(4, PremikRezervacija,PremikDolocilo, PremikSoba,Soba);
              dmCheckPTT.ZapisiFacility(3, PremikRezervacija,PremikDolocilo, Soba,Soba);
            end;

          end;

          if LokTransakcija and dmBazeROS.dbRecepcija.InTransaction then
            dmBazeROS.dbRecepcija.Commit;
          except
            if LokTransakcija and dmBazeROS.dbRecepcija.InTransaction then
              dmBazeROS.dbRecepcija.Rollback;
            raise;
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
      on E: Exception do begin
        if dmBazeROS.dbRecepcija.InTransaction then
          dmBazeROS.dbRecepcija.Rollback;
        dmKronologija.VpisiKronologijo(TekociObrat, AppGlob.Uporabnik, Now,
          'NAPAKA PREMIK SOBE - REZ:' + IntToStr(PremikRezervacija) + '/' +
          IntToStr(PremikDolocilo) + ' - ' + E.Message);
        MessageDlg(PrevedenTekst('Napaka v postopku'),mtError,[mbOk],0);
      end;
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
      while (I <= X2) AND (GetPodatkiCelice(I,Ynew).status in [0,4,5,14,15,17,19,8,21,23,25,29,30,32]) do
        Inc(I);

      if (I <= X2) AND (not (GetPodatkiCelice(I,Ynew).status in [2,3,12,13,16,18,22,24,26,28,31,33])) then begin
        Result := false;
        Exit;
      end;


      if (I <= X2) AND (GetPodatkiCelice(I,Ynew).status <> 0 {fizièna}) then begin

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
  if PlahtaMreza_prm AND (Oblika_kred<>2) then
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

      if Premik AND (PremikSoba <> Soba) AND (PremikSoba <> 0) AND (Soba <> 0) AND
         (not (cbPosebni.Checked AND ((PremikTipSobe>=100) OR (TipSobe>=100)))) then begin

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

        VseOK := PlahtaMreza_prm AND (Oblika_kred<>2) AND
                 ((StatS in [0, 4,5,14,15,17,19,8,21,23,25,29,30,32]) OR
                  ( (StatS in [2,3,12,13,16,18,20,22,24,26,28,31,33]) AND (Xr1 >= PremikX1) ) );

        if VseOK then begin
          if PremikTipSobe <> TipSobe then
            VseOK := false
          else
            PripraviSeznam;
        end;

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

              if PlahtaMreza_prm AND (Oblika_kred<>2) then begin
                if Prevedi_prm then
                  Tekst := //PrevedenTekst('SOBA NIJE SLOBODNA') +#13#13#13+
                           PrevedenTekst('Pomera rezervacije ')+IntToStr(PremikRezervacija)+' / '+IntToStr(PremikDolocilo)+
                           '  - ' + Trim(PremikNaziv)+#13#13+
                           PrevedenTekst('Tip ')+IntToStr(PremikTipSobe)+' / '+NazivTipaSobe(PremikTipSobe)+' ==> '+
                                  IntToStr(TipSobe)+      ' / '+NazivTipaSobe(TipSobe)+#13#13+
                           PrevedenTekst('Soba ')+IntToStr(PremikSoba)+' ==> '+IntToStr(Soba)+#13#13#13+
                           PrevedenTekst('Potvrdi promjeno rezervacije!')
                else
                  Tekst := //PrevedenTekst('SOBA NI PROSTA') +#13#13#13+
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
            if PlahtaMreza_prm AND (Oblika_kred<>2) then begin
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


        if PlahtaMreza_prm AND (Oblika_kred<>2) then
          PobrisiSeznam;

      end
      else
        Premik := false;
    end;
  end;
  Timer1.Enabled := true;

  PremikPrepovedan := false;
  if (Screen.Cursor = crNo) or (Screen.Cursor = crDrag) then
    Screen.Cursor := crArrow;

  if PlahtaMreza_prm AND (Oblika_kred<>2) then
    if DraggingON AND Premik then
    begin
      dragging:=False;
      Mreza.Invalidate;
    end;

//Mreza.refresh
end;

{----------------------------------------------------------------------}
procedure TdlgPlahta.NovaPrijava(soba : Integer);
begin
  if btnNovi.Visible then begin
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

  {$IFNDEF PROGRAM_PRODAJA}
  ActiveControl := Mreza;
  {$ENDIF}
end;

procedure TdlgPlahta.NovaPrijavaRezerv(soba,rezerv,doloc : Integer; naziv : string);
begin
  if btnNovi.Visible then begin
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
  {$IFNDEF PROGRAM_PRODAJA}
  ActiveControl := Mreza;
  {$ENDIF}
end;

procedure TdlgPlahta.NovaDirektRezerv(tip : Integer; Dat : TDateTime);
begin
  Timer1.Enabled := false;

  JeIzPlahte := true;
  if PlahtaDirektRez_prm then
    Rezervacije.DirektnaRezervacija(TekociObrat,tip,Dat,Dat+1)
  else
    Rezervacije.PocasnaRezervacija(TekociObrat);

  OsveziPlahto(false);
  {$IFNDEF PROGRAM_PRODAJA}
  ActiveControl := Mreza;
  {$ENDIF}
end;

procedure TdlgPlahta.NovaDirektHitraRezerv(tip : Integer; Dat : TDateTime);
begin
  Timer1.Enabled := false;

  JeIzPlahte := true;
  if PlahtaDirektRez_prm then
    Rezervacije.DirektnaRezervacijaHitra(TekociObrat,tip,Dat,Dat+1)
  else
    Rezervacije.HitraRezervacija(TekociObrat);

  OsveziPlahto(false);
  {$IFNDEF PROGRAM_PRODAJA}
  ActiveControl := Mreza;
  {$ENDIF}
end;

procedure TdlgPlahta.NovaPocasnaRezerv;
begin
  Timer1.Enabled := false;
  JeIzPlahte := true;
  Rezervacije.PocasnaRezervacija(TekociObrat);

  OsveziPlahto(false);
  {$IFNDEF PROGRAM_PRODAJA}
  ActiveControl := Mreza;
  {$ENDIF}
end;

procedure TdlgPlahta.NovaHitraRezerv;
begin
  Timer1.Enabled := false;

  JeIzPlahte := true;
  Rezervacije.HitraRezervacija(TekociObrat);

  OsveziPlahto(false);
  {$IFNDEF PROGRAM_PRODAJA}
  ActiveControl := Mreza;
  {$ENDIF}
end;

procedure TdlgPlahta.VsebinaRezervac(R_id : LongInt);
begin
  Timer1.Enabled := false;
  JeIzPlahte := false;
  Rezervacije.VsebinaRezervacije(R_id);

  OsveziPlahto(false);
  {$IFNDEF PROGRAM_PRODAJA}
  ActiveControl := Mreza;
  {$ENDIF}
end;

procedure TdlgPlahta.VsebinaDolocila(R_id,D_id : LongInt);
begin
  Timer1.Enabled := false;
  if D_id<>0 then
    Rezervacije.VsebinaRez_Dolocila(R_id,D_id)
  else
    Rezervacije.VsebinaRezervacije(R_id);

  OsveziPlahto(false);
  {$IFNDEF PROGRAM_PRODAJA}
  ActiveControl := Mreza;
  {$ENDIF}
end;

procedure TdlgPlahta.Premestitev(soba : Integer);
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

  {$IFNDEF PROGRAM_PRODAJA}
  ActiveControl := Mreza;
  {$ENDIF}
end;

procedure TdlgPlahta.SelitevMedObrati(soba : Integer);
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

  {$IFNDEF PROGRAM_PRODAJA}
  ActiveControl := Mreza;
  {$ENDIF}
end;

procedure TdlgPlahta.PonovnaPrijave(soba : Integer);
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

  {$IFNDEF PROGRAM_PRODAJA}
  ActiveControl := Mreza;
  {$ENDIF}
end;

procedure TdlgPlahta.DodatneStoritve(soba : Integer);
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

procedure TdlgPlahta.Obroki(soba : Integer);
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

procedure TdlgPlahta.VsebinaGostov;
begin
  Timer1.Enabled := false;

  ObdelajVsebinaGostov;

  Screen.Cursor := crArrow;
  Timer1.Enabled := true;
end;



procedure TdlgPlahta.Prijavanovegagosta1Click(Sender: TObject);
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

procedure TdlgPlahta.Ohranitevprijave1Click(Sender: TObject);
begin
  NovaPrijava(-99999);
end;

procedure TdlgPlahta.Prijavaprekorezervacije1Click(Sender: TObject);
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
  {$IFNDEF PROGRAM_PRODAJA}
  ActiveControl := Mreza;
  {$ENDIF}
end;

procedure TdlgPlahta.Premestitevgosta1Click(Sender: TObject);
var TipSobe,Soba,StatusSobe,P_id,R_id,D_id : integer;
    Datum : TDateTime;
    naziv:string;
begin
  VrniPodatkeCelice(mreza.col,mreza.row , Datum,TipSobe,Soba,StatusSobe,P_id,R_id,D_id,naziv);

  if (Soba<>0) AND (StatusSobe=1) then
    Premestitev(Soba);
end;

procedure TdlgPlahta.Dodatnestoritve1Click(Sender: TObject);
var TipSobe,Soba,StatusSobe,P_id,R_id,D_id : integer;
    Datum : TDateTime;
    naziv:string;
begin
  VrniPodatkeCelice(mreza.col,mreza.row , Datum,TipSobe,Soba,StatusSobe,P_id,R_id,D_id,naziv);

  if (Soba<>0) AND (StatusSobe=1) then
    DodatneStoritve(Soba);
end;

procedure TdlgPlahta.Obroki1Click(Sender: TObject);
var TipSobe,Soba,StatusSobe,P_id,R_id,D_id : integer;
    Datum : TDateTime;
    naziv:string;
begin
  VrniPodatkeCelice(mreza.col,mreza.row , Datum,TipSobe,Soba,StatusSobe,P_id,R_id,D_id,naziv);

  if (Soba<>0) AND (StatusSobe=1) then
    Obroki(Soba);
end;

procedure TdlgPlahta.Novarezervacije1Click(Sender: TObject);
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

procedure TdlgPlahta.Hitrarezervacija1Click(Sender: TObject);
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

procedure TdlgPlahta.Seznamrezervacij1Click(Sender: TObject);
begin
  Timer1.Enabled := false;
  Rezervacije.SeznamRezervacij(TekociObrat);

  OsveziPlahto(false);
  {$IFNDEF PROGRAM_PRODAJA}
  ActiveControl := Mreza;
  {$ENDIF}
end;

procedure TdlgPlahta.btnPrihodiSkupinClick(Sender: TObject);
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
  {$IFNDEF PROGRAM_PRODAJA}
  ActiveControl := Mreza;
  {$ENDIF}
  Timer1.Enabled := true;
end;

procedure TdlgPlahta.Odjavagostovsobe1Click(Sender: TObject);
var TipSobe,Soba,StatusSobe,P_id,R_id,D_id : integer;
    Datum : TDateTime;
    naziv:string;
begin
  VrniPodatkeCelice(mreza.col,mreza.row , Datum,TipSobe,Soba,StatusSobe,P_id,R_id,D_id,naziv);

  if (Soba<>0) AND (StatusSobe=1) then begin
    Timer1.Enabled := false;
    frmOdjava.DirektnaOdjavaSobe(soba,0);

    OsveziPlahto(false);
    {$IFNDEF PROGRAM_PRODAJA}
    ActiveControl := Mreza;
    {$ENDIF}
  end;
end;

procedure TdlgPlahta.btnProstiClick(Sender: TObject);
var TipSobe,Soba,StatusSobe,P_id,R_id,D_id : integer;
    Datum : TDateTime;
    naziv:string;
begin
  VrniPodatkeCelice(mreza.col,mreza.row , Datum,TipSobe,Soba,StatusSobe,P_id,R_id,D_id,naziv);

  if (Soba<>0) {AND (StatusSobe=1)} then begin
    Timer1.Enabled := false;
    frmOdjava.DirektniProstiSobe(soba,0);

    OsveziPlahto(false);
    {$IFNDEF PROGRAM_PRODAJA}
    ActiveControl := Mreza;
    {$ENDIF}
  end;
end;

procedure TdlgPlahta.Posameznestoritveposobi1Click(Sender: TObject);
var TipSobe,Soba,StatusSobe,P_id,R_id,D_id : integer;
    Datum : TDateTime;
    naziv:string;
begin
  VrniPodatkeCelice(mreza.col,mreza.row , Datum,TipSobe,Soba,StatusSobe,P_id,R_id,D_id,naziv);

  if (Soba<>0) AND (StatusSobe=1) then begin
    Timer1.Enabled := false;
    frmOdjava.DirektnoPosameznaStorSobe(soba,0);

    OsveziPlahto(false);
    {$IFNDEF PROGRAM_PRODAJA}
    ActiveControl := Mreza;
    {$ENDIF}
  end;
end;

procedure TdlgPlahta.Deljeniraunposobi1Click(Sender: TObject);
var TipSobe,Soba,StatusSobe,P_id,R_id,D_id : integer;
    Datum : TDateTime;
    naziv:string;
begin
  VrniPodatkeCelice(mreza.col,mreza.row , Datum,TipSobe,Soba,StatusSobe,P_id,R_id,D_id,naziv);

  if (Soba<>0) AND (StatusSobe=1) then begin
    Timer1.Enabled := false;
    frmOdjava.DirektnoDeljeniSobe(soba,0);

    OsveziPlahto(false);
    {$IFNDEF PROGRAM_PRODAJA}
    ActiveControl := Mreza;
    {$ENDIF}
  end;
end;

procedure TdlgPlahta.Modulodjava1Click(Sender: TObject);
begin
  Timer1.Enabled := false;
  frmOdjava.ShowModal;
  OsveziPlahto(false);
  {$IFNDEF PROGRAM_PRODAJA}
  ActiveControl := Mreza;
  {$ENDIF}
end;

procedure TdlgPlahta.Zasedenost1Click(Sender: TObject);
var TipSobe,Soba,StatusSobe,P_id,R_id,D_id : integer;
    Datum : TDateTime;
    naziv:string;
begin
  Timer1.Enabled := false;
  VrniPodatkeCelice(mreza.col,mreza.row , Datum,TipSobe,Soba,StatusSobe,P_id,R_id,D_id,naziv);
  try
    if frmZasedenost = nil then begin
      frmZasedenost:=TfrmZasedenost.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmZasedenost');
      Prevedi_formo(16, frmZasedenost);
    end;

    frmZasedenost.ObdelajZasedenost;

  finally
    frmZasedenost.Free;
    frmZasedenost:=Nil;
  end;

  Screen.Cursor := crArrow;
  {$IFNDEF PROGRAM_PRODAJA}
  ActiveControl := Mreza;
  {$ENDIF}
  Timer1.Enabled := true;
end;

procedure TdlgPlahta.Zasedenostpotipihprostorov1Click(Sender: TObject);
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
  {$IFNDEF PROGRAM_PRODAJA}
  ActiveControl := Mreza;
  {$ENDIF}
  Timer1.Enabled := true;
end;

procedure TdlgPlahta.Gibanjezasedenosti1Click(Sender: TObject);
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
  {$IFNDEF PROGRAM_PRODAJA}
  ActiveControl := Mreza;
  {$ENDIF}
  Timer1.Enabled := true;
end;

procedure TdlgPlahta.GostispodanoKK1Click(Sender: TObject);
begin
  btnLista_KKClick(Self);
end;

procedure TdlgPlahta.Listaprostihsob1Click(Sender: TObject);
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
  {$IFNDEF PROGRAM_PRODAJA}
  ActiveControl := Mreza;
  {$ENDIF}
  Timer1.Enabled := true;
end;

procedure TdlgPlahta.Seznamgostov1Click(Sender: TObject);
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
  {$IFNDEF PROGRAM_PRODAJA}
  ActiveControl := Mreza;
  {$ENDIF}
  Timer1.Enabled := true;
end;

procedure TdlgPlahta.Saldogostovvodhodu1Click(Sender: TObject);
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
  {$IFNDEF PROGRAM_PRODAJA}
  ActiveControl := Mreza;
  {$ENDIF}
  Timer1.Enabled := true;
end;

procedure TdlgPlahta.Prispeligostje1Click(Sender: TObject);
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
  {$IFNDEF PROGRAM_PRODAJA}
  ActiveControl := Mreza;
  {$ENDIF}
  Timer1.Enabled := true;
end;

procedure TdlgPlahta.Listaprihodov1Click(Sender: TObject);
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
  {$IFNDEF PROGRAM_PRODAJA}
  ActiveControl := Mreza;
  {$ENDIF}
  Timer1.Enabled := true;
end;

procedure TdlgPlahta.Statusgostov1Click(Sender: TObject);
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
  {$IFNDEF PROGRAM_PRODAJA}
  ActiveControl := Mreza;
  {$ENDIF}
  Timer1.Enabled := true;
end;

procedure TdlgPlahta.btnStatuSobeClick(Sender: TObject);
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

  {$IFNDEF PROGRAM_PRODAJA}
  ActiveControl := Mreza;
  {$ENDIF}
  Timer1.Enabled := true;
end;


procedure TdlgPlahta.PovdariOznaceneKoordinate(Col, Row: Integer);

  function JeOpomnik(Dat : TDateTime) : boolean;
  begin
    Result := false;

    if sqlOpomnik.Active then
      Result := sqlOpomnik.Locate('DATUM',Dat,[]);
  end;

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

  procedure OznaciSelKoordinato(C, R : Integer; Povdari : boolean);
  var S : string;
      i : integer;
      RectK: TRect;
  begin
    S := mreza.Cells[C, R];

    with mreza do
      with Canvas do begin

        if (R=0) AND JeOpomnik(Integer(mreza.Objects[C,0])) then begin
          if sqlOpomnik.FieldByName('BARVA').AsInteger <> 0 then
            Brush.Color := sqlOpomnik.FieldByName('BARVA').AsInteger
          else
            Brush.Color := $0080FFFF;
        end
        else if (R=0) AND (DayOfWeek(Integer(mreza.Objects[C,0])) = 1) then
          Brush.Color := clWhite {clGreen}
        else
          Brush.Color := $00D6D6D6; // clBtnFace; {clSilver;}
        Canvas.Font.Name := 'MS Sans Serif';

        Canvas.Font.Color := clBlack;
        if Povdari then
          Canvas.Font.Style := [fsBold]
        else
          Canvas.Font.Style := [];


        RectK := CellRect(C, R);
        if (R=0) AND (C<>0) AND (Oblika_kred=2) then begin
          FillRect(Rect(RectK.Left+2, RectK.Top+1, RectK.Right-1, RectK.Bottom-1));
          i:=integer(mreza.Objects[C,R]);
          S:=formatdatetime('ddd',i);
          ExtTextOut(Canvas.Handle, RectK.Left + {4}PremikCenterH(RectK,S), RectK.Top + 0, ETO_CLIPPED, @RectK, PChar(S), Length(S), nil);
//          TextOut(RectK.Left+4,RectK.Top+1,  S);
          S:=formatdatetime('DD',i)+'.';
          ExtTextOut(Canvas.Handle, RectK.Left + {4}PremikCenterH(RectK,S), RectK.Top + 13, ETO_CLIPPED, @RectK, PChar(S), Length(S), nil);
//          TextOut(RectK.Left+4,RectK.Top+13, S);
          S:=formatdatetime('mmm',i);
          ExtTextOut(Canvas.Handle, RectK.Left + {4}PremikCenterH(RectK,S), RectK.Top + 24, ETO_CLIPPED, @RectK, PChar(S), Length(S), nil);
//          TextOut(RectK.Left+4,RectK.Top+24, S);
        end
        else begin
          FillRect(Rect(RectK.Left+2, RectK.Top+2, RectK.Right-2, RectK.Bottom-2));
          ExtTextOut(Canvas.Handle, RectK.Left + 2, RectK.Top + 2, ETO_CLIPPED{ or
                     ETO_OPAQUE}, @RectK, PChar(S), Length(S), nil);
        end;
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

procedure TdlgPlahta.MrezaSelectCell(Sender: TObject; Col, Row: Integer;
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

  procedure Pozicioniraj;
  var
    i : integer;
  begin
    for i:= 0 to cxDBPivotGrid1.ViewData.ColumnCount-1 do
      if cxDBPivotGrid1.ViewData.Columns[i].Value = FormatDateTime('d. mm. yyyy',Integer(mreza.Objects[Col,0])) then
        cxDBPivotGrid1.ViewData.ColumnIndex := i;
  end;

  var
    HdrRect: TRect;

  procedure InvalidatePodatkiRect(C, R: Integer);
  var
    P: TPodatkiCelice;
    Rct: TRect;
    X1, X2, Y1, Y2: Integer;
  begin
    P := GetPodatkiCelice(C, R);
    if (P <> nil) and (P.yZac >= Mreza.FixedRows) and (P.xZac > 0) and (P.xKon >= P.xZac) then
    begin
      X1 := P.xZac; if X1 < Mreza.LeftCol then X1 := Mreza.LeftCol;
      X2 := P.xKon; if X2 > Mreza.LeftCol + Mreza.VisibleColCount then X2 := Mreza.LeftCol + Mreza.VisibleColCount;
      Y1 := P.yZac; if Y1 < Mreza.TopRow then Y1 := Mreza.TopRow;
      Y2 := P.yKon; if Y2 > Mreza.TopRow + Mreza.VisibleRowCount - 1 then Y2 := Mreza.TopRow + Mreza.VisibleRowCount - 1;
      if (X1 <= X2) and (Y1 <= Y2) then
      begin
        Rct.TopLeft := Mreza.CellRect(X1, Y1).TopLeft;
        Rct.BottomRight := Mreza.CellRect(X2, Y2).BottomRight;
      end
      else
        Rct := Mreza.CellRect(C, R);
    end
    else
      Rct := Mreza.CellRect(C, R);

    InflateRect(Rct, 1, 1);
    InvalidateRect(Mreza.Handle, @Rct, False);
  end;

begin
  if (not PlahtaMreza_prm) OR (Oblika_kred=2) then
    PovdariOznaceneKoordinate(Col, Row)
  else begin
    InvalidatePodatkiRect(Mreza.Col, Mreza.Row);
    InvalidatePodatkiRect(Col, Row);
    if Mreza.HandleAllocated then
    begin
      HdrRect := Mreza.CellRect(Mreza.Col, 0);
      InvalidateRect(Mreza.Handle, @HdrRect, False);
      HdrRect := Mreza.CellRect(Col, 0);
      InvalidateRect(Mreza.Handle, @HdrRect, False);
      HdrRect := Mreza.CellRect(0, Mreza.Row);
      InvalidateRect(Mreza.Handle, @HdrRect, False);
      HdrRect := Mreza.CellRect(0, Row);
      InvalidateRect(Mreza.Handle, @HdrRect, False);
    end;
  end;

  if CanSelect then
    PosodobiNavigacijskeGumbe(Col, Row);

  PodariTabMeseci(Col);

  if pnl_zasedenost.Visible then
    Pozicioniraj;

 { if (ColPrev<>0) OR (RowPrev<>0) then begin
    OznaciSelKoordinato(ColPrev,0,false);
    OznaciSelKoordinato(0,RowPrev,false);
  end;

  OznaciSelKoordinato(Col,0,true);
  OznaciSelKoordinato(0,Row,true);

  ColPrev := Col;
  RowPrev := Row; }
end;

procedure TdlgPlahta.Selitevmedobrati1Click(Sender: TObject);
var TipSobe,Soba,StatusSobe,P_id,R_id,D_id : integer;
    Datum : TDateTime;
    naziv:string;
begin
  VrniPodatkeCelice(mreza.col,mreza.row , Datum,TipSobe,Soba,StatusSobe,P_id,R_id,D_id,naziv);

  if (Soba<>0) AND (StatusSobe=1) then
    SelitevMedObrati(Soba);
end;

procedure TdlgPlahta.Ponovnaprijavagosta1Click(Sender: TObject);
var TipSobe,Soba,StatusSobe,P_id,R_id,D_id : integer;
    Datum : TDateTime;
    naziv:string;
begin
  VrniPodatkeCelice(mreza.col,mreza.row , Datum,TipSobe,Soba,StatusSobe,P_id,R_id,D_id,naziv);

  if (Soba<>0) then
    PonovnaPrijave(Soba);
end;

procedure TdlgPlahta.FormCreate(Sender: TObject);
  procedure NastaviFDQuery(Q: TFDQuery; AUnidirectional: Boolean);
  begin
    Q.FetchOptions.Unidirectional := AUnidirectional;
    Q.FetchOptions.RowsetSize := 500;
  end;
begin
  FEmptyCelica := TPodatkiCelice.Create('', 0, 0, 0, 0, 0, '', '', 0, 0, 0, 0);

  if WinMinimize_prm then begin
    Self.BorderIcons := [biSystemMenu,biMaximize];
  end;

  if TP_TRI_Invert_prm then
    Cifre_TP := 3
  else
    Cifre_TP := 2;


  HintEditBox:=TRichEdit.Create(Mreza);
  HintEditBox.OnMouseMove:=tebHintMouseOver;
  HintEditBox.OnChange:=tebHintChange;
  HintEditBox.BorderStyle := bsNone;

  HintTimer:=TTimer.Create(Application);
  HintTimer.OnTimer:=tTimerHintOnTimer;

  HintLabel:=TLabel.Create(Mreza);
  HintLabel.font:=HintEditBox.font;
  HintLabel.font.style:=HintLabel.font.style-[fsBold];
  HintTimer.Enabled:=false;
  HintTimer.Interval:=700;//koliko èasa preden se prikaže

//  PanelHintTimer:=TTimer.Create(Application);
//  PanelHintTimer.OnTimer := tTimerPanelHintOnTimer;
//  PanelHintTimer.Enabled := False;
//  PanelHintTimer.Interval := 1000;
  pnlHint.Visible := False;

  Panel16.Visible := PlahtaNavig_prm;
  Panel17.Visible := PlahtaNavig_prm;

  if MsSQL then begin
    sqlRezervacije.SQL.Text := sqlRez_MsSQL.SQL.Text;
    sqlZakup.SQL.Text := sqlZak_MsSQL.SQL.Text;
    sqlRezervacije_kred.SQL.Text := sqlRez_kred_MsSQL.SQL.Text;
    sqlHint.SQL.Text := sqlHint_mssql.SQL.Text;
  end
  else if ObdelajZakupBrezChechTP_prm then
    sqlZakup.SQL.Text := sqlZakup_AllTP.SQL.Text
  else if ObdelajZakupTipGosta_prm then
    sqlZakup.SQL.Text := sqlZakupInd.SQL.Text;

  if Vnos_stanja_sob_prm then
    sqlNeuporab.SQL.Text := sqlNeuporab_multi.SQL.Text;


 { if (Recepcija_prm='PALACE') then
    rgSort.ItemIndex := 0
  else
    rgSort.ItemIndex := 1; }

  FOldOblikaKred := -1;
  Timer1.Enabled := false;
  Timer1.Interval := TimerP_prm;

  NastaviFDQuery(sqlPrijave, True);
  NastaviFDQuery(sqlFizicRezerv, True);
  NastaviFDQuery(sqlRezervacije, True);
  NastaviFDQuery(sqlBlokirane, True);
  NastaviFDQuery(sqlZakupSobe, True);
  NastaviFDQuery(sqlNeuporab, True);
  NastaviFDQuery(sqlNeociscen, True);
  NastaviFDQuery(sqlRezervacije_kred, False);
  NastaviFDQuery(sqlZakup, False);
  NastaviFDQuery(sqlKapaciteta, False);


  SpeedButton1.Visible := PonudbeInRezerv_prm;

  btnObroki.Visible := not Kuhinja_NOVO_prm;
  Obroki1.Visible := not Kuhinja_NOVO_prm;

  btnLista_KK.Visible := false;//Rez_KredKard_prm;
  GostispodanoKK1.Visible := false;//Rez_KredKard_prm;

  if PlahtaMreza_prm then begin
    Mreza.Options := [goFixedVertLine,goFixedHorzLine,goHorzLine,goVertLine];
{!!!}
    Mreza.GridLineWidth := 1;
    Mreza.Ctl3D := false;
    Mreza.DefaultColWidth := 32;
  end;

  btnRez_prod.Visible := PlahtaMreza_prm;

  PoKategorijah := 0;

  ShowPrijave := true;
  ShowRezerv := true;
  ShowRezervF := true;
  ShowZakup := ObdelajZakup_prm AND ZakupChecked_prm;
  ShowBlok := true;
  ShowNeupor := true;
  ShowOnlySkup := false;
  ShowBarve := true;

  if (Copy(UpperCase(Application.Title),1,11) = 'REZERVACIJE') AND PlahtaProdaja_prm then begin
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

  InitFrm := true;
  rgSort.ItemIndex := PlahtaSort_prm;

  btnSortRez.Down := false;
  GorDol := true;

  InitFrm := false;

//  BitBtn1.Images := frmStylesRcp.IkoneRcp;
//  BitBtn1.ImageIndex := 4;
  BitBtn1.Caption := 'Zapri';

  Prvic := true;
end;

procedure TdlgPlahta.rgSortClick(Sender: TObject);
begin
  if not InitFrm then
    PostaviPlahto(true);
end;

procedure TdlgPlahta.btnBlokClick(Sender: TObject);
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
  {$IFNDEF PROGRAM_PRODAJA}
  ActiveControl := Mreza;
  {$ENDIF}
  Timer1.Enabled := true;
end;

procedure TdlgPlahta.cbLeziscaClick(Sender: TObject);
begin
  if not InitFrm then
    PostaviPlahto(true);
end;

procedure TdlgPlahta.cbZakupClick(Sender: TObject);
begin
  if not InitFrm then begin
    ShowZakup := cbZakup.Checked;
    PostaviPlahto(true);
  end;
end;

procedure TdlgPlahta.sqlZakupSobeCalcFields(DataSet: TDataSet);
var
  DatOpcije : TDateTime;
begin
  DatOpcije := Date + sqlZakupSobeOPCIJA.AsInteger;
  if sqlZakupSobeDATUM_OD.AsDateTime > DatOpcije then
    sqlZakupSobe['DatumOpcije'] := sqlZakupSobeDATUM_OD.AsDateTime
  else
    sqlZakupSobe['DatumOpcije'] := DatOpcije;
end;

procedure TdlgPlahta.btnTiskajClick(Sender: TObject);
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

procedure TdlgPlahta.btnRazporediClick(Sender: TObject);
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

procedure TdlgPlahta.btnZasedenostSobeClick(Sender: TObject);
begin
  cxDateEdit1.EditValue := Datumod.Date;
  cxDateEdit2.EditValue := DatumDo.Date;

  PostaviInPrikaziZasedenost;

  pnl_zasedenost.Show;


// zasedenost sobe -- zaèasno out
//  frmZasedenostSobe.Show;



// zasedenost po tipih NOVO
//  frmZasedenost.ObdelajZasedenost;


{
  try
    if frmZasedenost = nil then begin
      frmZasedenost:=TfrmZasedenost.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmZasedenost');
      Prevedi_formo(15, frmZasedenost);
    end;

    frmZasedenost.ObdelajZasedenost;
  finally
    frmZasedenost.Free;
    frmZasedenost:=Nil;
  end;
}


end;

procedure TdlgPlahta.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
var
  I : integer;
begin
  try
    if Assigned(frmZasedenostSobe) and frmZasedenostSobe.Visible then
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
  PobrisiMrezo;
end;

procedure TdlgPlahta.Timer1Timer(Sender: TObject);
begin
  if (not Visible) or (WindowState = wsMinimized) or Dragging or (Screen.ActiveForm <> Self) then
    Exit;

  Timer1.Enabled := False;
  try
    OsveziPlahto(false);
  finally
    Timer1.Enabled := True;
  end;
end;

procedure TdlgPlahta.MrezaTopLeftChanged(Sender: TObject);
begin
  if PlahtaMreza_prm AND (Oblika_kred<>2) then
  begin
    if MrezaRepaint_prm then
      Mreza.Repaint
    else
      Mreza.Invalidate;
  end;
end;

procedure TdlgPlahta.MrezaClick(Sender: TObject);
var
  lPodatki:TPodatkiCelice;
  C,R,liCode,I,J,liZapis:integer;

begin
try
  if (not PlahtaMreza_prm) OR (Oblika_kred=2) then Exit;

  DraggingPaused:=true;
  Dragging:=False;
  ti_SteviloObjektov:=0;
  C:=Mreza.Col;
  R:=Mreza.Row;

//  DragObjektiV:=VarArrayCreate([0, 1], varVariant);  //andrej..dragging

  if (c>=Mreza.FixedCols) and (r>=Mreza.FixedRows) then
    if DraggingON AND NOT DraggingPaused then begin  //zapomni si vse objekte z grida za isti event
      try
        DragPodatki:=GetPodatkiCelice(c,r);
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
       lPodatki:=GetPodatkiCelice(i,j);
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
except
  on e:exception do if GExceptionShow then Application.ShowException(e);
end;
end;


procedure TdlgPlahta.fwDraggingOn(pb: boolean);//andrej
begin
  if (not PlahtaMreza_prm) OR (Oblika_kred=2) then Exit;

  if not tb_DraggingON then
  begin
    Mreza.EndDrag(false);
    DragPodatki:=NIL;
  end;
  tb_DraggingON:=pb;
end;

Procedure TdlgPlahta.MrezaCustomDragEnd( pbPoslji:boolean );
var
  x,y:Integer;
Begin
  if (not PlahtaMreza_prm) OR (Oblika_kred=2) then Exit;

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
    Mreza.Invalidate;
  except
    on e:exception do if GExceptionShow then Application.ShowException(e);
  end;


End;


Procedure TdlgPlahta.MrezaCustomDragStart( X, Y: Integer );
var
  lPodatki:TPodatkiCelice;
  C,R,liCode,I,J,liZapis:integer;

begin
 try
   if (not PlahtaMreza_prm) OR (Oblika_kred=2) then Exit;

  DraggingPaused:=false;
  ti_SteviloObjektov:=0;
  C:=Mreza.Col;
  R:=Mreza.Row;



    if (c>=Mreza.FixedCols) and (r>=Mreza.FixedRows) then
    if DraggingON {AND NOT DraggingPaused} then
    begin  //zapomni si vse objekte z grida za isti event
      try
        DragPodatki:=GetPodatkiCelice(c,r);
        if (DragPodatki.yZac<r) and (DragPodatki.yZac>0) then
        try
          DragPodatki:=GetPodatkiCelice(c,DragPodatki.yZac);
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


Procedure TdlgPlahta.MrezaCustomDragOver( X, Y: Integer );
var c,r:integer;
  deltaX,deltaY,i:Integer;
  DragPointOLD:TPoint;
  e,f,g,h:Integer;
begin
  try
    if (not PlahtaMreza_prm) OR (Oblika_kred=2) then Exit;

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
        if //(DragPointOld.X<>DragPoint.X) or
           (DragPointOLD.Y<>DragPoint.Y) then
        begin
          Dragging:=True;
          deltaX:=0;//DragPoint.X-DragPointOLD.X;
          deltaY:=DragPoint.y-DragPointOLD.y;

          if (deltaY<>0) then begin
            if PremikPrepovedan then
              screen.Cursor := crNo
            else
              screen.Cursor := crDrag;
          end;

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
    if not PlahtaMreza_prm then Exit;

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
        if //(DragPointOld.X<>DragPoint.X) or
           (DragPointOLD.Y<>DragPoint.Y) then
        begin
          Dragging:=True;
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
procedure TdlgPlahta.HintPrikazi(const pParent: TWincontrol;  const pRect: Trect; const psHint:string);
const
  VisinaScrollBar=20;
  PremikCrta=2;
var
  lbZgoraj:boolean;
begin
//  if (not PlahtaMreza_prm) AND (Oblika_kred<>2) then Exit;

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

procedure TdlgPlahta.HintPanelPrikazi(const pParent: TWincontrol; const pRect: Trect; c: Integer; r: Integer; soba: Integer );
const
  VisinaScrollBar=20;
  PremikCrta=2;
begin
//  PanelHintTimer.Enabled:=False;
  if not HintON then exit;

  pnlHint.Top:= pParent.Top + pRect.Bottom + PremikCrta;

  if  pRect.Width + pRect.left + pnlHint.Width > pParent.Width - 5
  then pnlHint.Left := pRect.Left - pnlHint.Width - 5 // - 20
  else pnlHint.Left := pRect.left + pParent.Left + 5 ;

  if lastHintDate <> Integer(mreza.Objects[c,0]) then
  begin

    grdHint_tv1.Bands[0].Caption := 'Nerazporejene sobe na dan: ' + FormatDateTime('dd.mm.yyyy', Integer(mreza.Objects[c,0]));

    sqlHint.Close;
    sqlHint.ParamByName('ObrOd').AsInteger := TekociObrat;
    sqlHint.ParamByName('ObrDo').AsInteger := TekociObrat;
    sqlHint.ParamByName('DatOd').AsDateTime := Integer(mreza.Objects[c,0]);
    sqlHint.ParamByName('DatDO').AsDateTime := Integer(mreza.Objects[c,0]);
    sqlHint.ParamByName('CheckBlok').AsShortInt := Ord(ShowBlok);
    if Pos('U',CrkeStatusa)>0 then
      sqlHint.ParamByName('CheckPonud').AsShortInt := Ord(dlgPlahta_DP.cbStatusiRez.Checked[Pos('U',CrkeStatusa)-1])
    else
      sqlHint.ParamByName('CheckPonud').AsShortInt := 0;

    if Pos('V',CrkeStatusa)>0 then
      sqlHint.ParamByName('CheckS_opcija').AsShortInt := Ord(dlgPlahta_DP.cbStatusiRez.Checked[Pos('V',CrkeStatusa)-1])
    else
      sqlHint.ParamByName('CheckS_opcija').AsShortInt := 0;

    sqlHint.Active := True;
    // Zapišemo zadnji datum, da ne nalaga skos na novo razen èe se datum spremeni
    lastHintDate := Integer(mreza.Objects[c,0]);
  end;

//  PanelHintTimer.Enabled:=true;

  // Naloži naj timer  ZL - 11.2.2022
  pnlHint.Visible := True;
end;


procedure TdlgPlahta.FormDestroy(Sender: TObject);
begin
    PobrisiMrezo;
    FreeAndNil(FEmptyCelica);
    if assigned(HintEditBox) then    try HintEditBox.free; except end;
//    if assigned(HintTimer)   then    try HintTimer.free; except end;
    if assigned(HintLabel)   then    try HintLabel.free except end;
end;

procedure TdlgPlahta.MrezaMouseMove(Sender: TObject; Shift: TShiftState; X,
  Y: Integer);
var
  c,r, Soba, lixZac, lixKon, lAvailWidth:integer;
  lPodatki:TPodatkiCelice;
  lsHint:string;
  lCellRect:TRect;

  function OblikujTekstSobe : string;
  var
    S_Satus : integer;
    S_DatDo : TDateTime;
    S_opomba : string;
  begin
    Result := PrevedenTekst('Soba: ')+IntToStr(Soba);

    dmSQL.Query('select PROSTOR.PROSTOR_ID, PROSTOR.TIP_PROSTOR_ID, TIP_PROSTOR.NAZIV, '+
                   'PROSTOR.OPIS_LEGE, PROSTOR.OPREMA, '+
                       'PROSTOR.STATUS_PROSTOR, PROSTOR.STATUS_Z, PROSTOR.DAT_NEUPORAB_DO, PROSTOR.OPOMBA '+
                 ' from PROSTOR, TIP_PROSTOR '+
                ' where PROSTOR.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID '+
                  ' and PROSTOR.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA '+
                  ' and OBRAT_ID='+IntToStr(TekociObrat) +
                  ' and PROSTOR_ID='+IntToStr(Soba), 'dbRecepc');
    if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('PROSTOR_ID').AsInteger=Soba) then begin
      Result := Result + PrevedenTekst('   Tip: ')+IntToStr(dmSQL.SQL.FieldByName('TIP_PROSTOR_ID').AsInteger)+
                                               '-'+dmSQL.SQL.FieldByName('NAZIV').AsString+#13#10;
      Result := Result + '          '+{PrevedenTekst('Lega: ')+}dmSQL.SQL.FieldByName('OPIS_LEGE').AsString+#13#10;
      Result := Result + '          '+{PrevedenTekst('Oprema: ')+}dmSQL.SQL.FieldByName('OPREMA').AsString+#13#10;

      S_Satus := dmSQL.SQL.FieldByName('STATUS_PROSTOR').AsInteger;
      S_DatDo := dmSQL.SQL.FieldByName('DAT_NEUPORAB_DO').AsDateTime;
      S_opomba := dmSQL.SQL.FieldByName('OPOMBA').AsString;
    end;

    case S_Satus of
      0 : begin
            if Prosta_StatusSobe_prm AND (dmSQL.SQL.FieldByName('STATUS_Z').AsInteger<>0) then
              Result := Result + PrevedenTekst('Prosta - brezhibna')
            else
              Result := Result + PrevedenTekst('Prosta');
          end;
      1 : begin
            if Zasedena_StatusSobe_prm AND (dmSQL.SQL.FieldByName('STATUS_Z').AsInteger<>1) then
              Result := Result + PrevedenTekst('Zasedena - neoèišèena')
            else
              Result := Result + PrevedenTekst('Zasedena');
          end;
      2 : Result := Result + PrevedenTekst('Neoèišèena');
      4 : Result := Result + PrevedenTekst('Urgentno èišèenje');
      3 : begin
            Result := Result + PrevedenTekst('Neuporabna');
            if S_DatDo=0 then
              Result := Result + '  ' +PrevedenTekst('DATUM NEDEFINIRAN') + '   '+S_opomba
            else
              Result := Result + '  ' +PrevedenTekst('do:  ')+FormatDateTime('dd.mm.yyyy',S_DatDo) + ' - '+S_opomba;
          end;
    end;
  end;

begin
try
//  if (not PlahtaMreza_prm) AND (Oblika_kred<>2) then exit;


  if DraggingON then
  if not DraggingPaused or not (DragPodatki=NIL) then
  begin
//    Dragging:=True;
    MrezaCustomDragOver(x,y);
  end;

  mreza.MouseToCell(x,y,c,r);
  if (ssLeft in Shift) and PremikPrepovedan and ((c <> PremikStartCol) or (r <> PremikStartRow)) then
    Screen.Cursor := crNo;

  if (c <> C_save) or (r <> R_save) then begin
    C_save := c;
    R_save := r;
  end
  else
    exit;


  if HintON AND (Oblika_kred=2) then
  begin
    if HintEditBox.Visible then
      if (ssShift in Shift) then exit;

 //   if not (ssShift in Shift) then exit;
    mreza.MouseToCell(x,y,c,r);

    if (c>=mreza.FixedCols) and (r>=mreza.FixedRows) then
    begin
      lPodatki:=GetPodatkiCelice(c,r);
      if lPodatki<>NIL then
      begin
        if (lPodatki.yZac>0) AND
           ((lPodatki.Status in [1,2,11]) OR
            ((lPodatki.Status in [4]) AND (lPodatki.Dolocilo<>0)) OR
            ((lPodatki.Status in [3]) AND (Sumiraj_kred = 1)) OR
            (lPodatki.Status > 100))then
        with lPodatki do
        begin
          if (pnlHint.Visible) then
            HintSkrij;


 (*
    Naziv       : string[50];
    Status      : LongInt;
    Barva       : LongInt;
    Prijava     : LongInt;
    Rezervacija : LongInt;
    Dolocilo    : LongInt;
    Spol        : string[30];
    Zaseda      : string[30];

 *)

{          lsHint:='Partner:    ' + Naziv+#13#10+
                  'Pogodba: ' + inttostr(Dolocilo)+' '+Spol+#13#10+
                  'Tip:           '+ Zaseda;}
                  {'x='+inttostr(xZac)+' y='+inttostr(yZac)+' yKon='+inttostr(ykon);}

          lsHint:='Partner    : ' + Naziv+#13#10+
                  'Pogodba  : ' + inttostr(Dolocilo)+' '+Spol{+#13#10};
          if Prijava<>0 then begin
            lsHint:=lsHint+#13#10+'Rezervac.: ' + inttostr(Prijava); //+ '  - ' + dmRecpGlob.OpisStatusRezervacije(2,Zaseda);{+#13#10}
            dmSQL.Query('select R.STATUS, R.DAT_OPCIJA, R.DAT_REZERVACIJA, R.NOSILEC_ID, O.NAZIV '+
                         ' from REZERVACIJA R '+
                              ' left outer join OSEBJE O on R.NOSILEC_ID = O.OSEBA_ID '+
                        ' where REZERVACIJA_ID='+IntToStr(Prijava), 'dbRecepc');
            if (not dmSQL.Prazno) then begin
              lsHint:=lsHint+ '  - ' + dmRecpGlob.OpisStatusRezervacije(2,dmSQL.SQL.FieldByName('STATUS').AsString);
              if dmRecpGlob.sqlStatusRez['OPCIJA'] <> null then
                lsHint:=lsHint+' - opcija: '+FormatDateTime('dd.mm.yyyy',dmSQL.SQL.FieldByName('DAT_OPCIJA').AsDateTime) +
                     #13#10+'Nosilec     : '+dmSQL.SQL.FieldByName('NAZIV').AsString +
                     #13#10+'Vnos         : '+FormatDateTime('dd.mm.yyyy',dmSQL.SQL.FieldByName('DAT_REZERVACIJA').AsDateTime);
            end;

//            if dmRecpGlob.sqlStatusRez['OPCIJA'] <> null then begin
//              dmSQL.Query('select R.STATUS, R.DAT_OPCIJA, R.NOSILEC_ID, O.NAZIV '+
//                           ' from REZERVACIJA R '+
//                                ' left outer join OSEBJE O on R.NOSILEC_ID = O.OSEBA_ID '+
//                          ' where REZERVACIJA_ID='+IntToStr(Prijava), 'dbRecepc');
//              if (not dmSQL.Prazno) then
//                lsHint:=lsHint+' - opcija: '+FormatDateTime('dd.mm.yyyy',dmSQL.SQL.FieldByName('DAT_OPCIJA').AsDateTime) +
//                     #13#10+'Nosilec     : '+dmSQL.SQL.FieldByName('NAZIV').AsString;
//            end;
          end
          else if Dolocilo<>0 then begin
            dmSQL.Query('select R.REZERVACIJA_ID, R.STATUS, R.DAT_OPCIJA, R.DAT_REZERVACIJA, R.NOSILEC_ID, coalesce(OP.NAZIV,O.NAZIV) NAZIV '+
                         ' from REZERVACIJA R '+
                              ' inner join REZERV_DOLOCILA RD on RD.REZERVACIJA_ID = R.REZERVACIJA_ID '+
                                                           ' and RD.DATUM_ZAC <= '+FormatSQLDate(Integer(mreza.Objects[c,0]))+' and RD.DATUM_KON>'+FormatSQLDate(Integer(mreza.Objects[c,0]))+
                                                           ' and RD.OBRAT_ID = '+IntToStr(TekociObrat) +
                                                           ' and coalesce(RD.STATUS,'' '')<>''S'''+
                              ' left outer join POGODBA P on P.POGODBA_ID = R.POGODBA_ID '+
                              ' left outer join OSEBJE OP on P.OSEBA_ID = OP.OSEBA_ID '+
                              ' left outer join OSEBJE O on R.NOSILEC_ID = O.OSEBA_ID '+
                        ' where R.POGODBA_ID='+IntToStr(Dolocilo)+
                        ' order by R.REZERVACIJA_ID', 'dbRecepc');
            if (not dmSQL.Prazno) then begin
              lsHint:=lsHint+#13#10+'Rezervac.: ' + inttostr(dmSQL.SQL.FieldByName('REZERVACIJA_ID').AsInteger);
              lsHint:=lsHint+ '  - ' + dmRecpGlob.OpisStatusRezervacije(2,dmSQL.SQL.FieldByName('STATUS').AsString);
              if dmRecpGlob.sqlStatusRez['OPCIJA'] <> null then
                lsHint:=lsHint+' - opcija: '+FormatDateTime('dd.mm.yyyy',dmSQL.SQL.FieldByName('DAT_OPCIJA').AsDateTime) +
                     #13#10+'Nosilec     : '+dmSQL.SQL.FieldByName('NAZIV').AsString +
                     #13#10+'Vnos         : '+FormatDateTime('dd.mm.yyyy',dmSQL.SQL.FieldByName('DAT_REZERVACIJA').AsDateTime);
            end;
          end;
//          else if Zaseda='Z' then
//            lsHint:=lsHint+#13#10+'Zakup ';


//          lsHint:=lsHint+'Tip           : ' + Zaseda;

//          lsHint:=lsHint+#13#10+'x='+inttostr(xZac)+' xKon='+inttostr(xkon)+' y='+inttostr(yZac)+' yKon='+inttostr(ykon);

          lsHint:=lsHint+#13#10;
          HintPrikazi(Mreza,Mreza.CellRect(c,r),lsHint);
        end
        else HintSkrij;

      end
      else HintSkrij;
    end
    else if (c > 0) and (r = 0) then
      begin
        if sqlOpomnik.Active and sqlOpomnik.Locate('DATUM', Integer(Mreza.Objects[c, 0]), []) and
           (Trim(sqlOpomnikOPIS.AsString) <> '') then
          HintPrikazi(Mreza, Mreza.CellRect(c, r), Trim(sqlOpomnikOPIS.AsString))
        else
          HintSkrij;
      end
    else if (c > 0) and (r = mreza.FixedRows-2) then
      begin
        Soba := 0;
        HintPanelPrikazi(Mreza, Mreza.CellRect(c,r), c, r, soba);
      end
    else HintSkrij;
  end
  else if HintON then begin
    if HintEditBox.Visible then
      if (ssShift in Shift) then exit;

 //   if not (ssShift in Shift) then exit;
    Soba := 0;
    mreza.MouseToCell(x,y,c,r);
    if (c=0) and (r>=mreza.FixedRows) then begin
      Soba := Integer(mreza.Objects[0,r]) mod 100000;
      if Soba <> 0 then begin
        //lsHint:=IntToStr(Soba)+#13#10;
        lsHint:=OblikujTekstSobe;
        HintPrikazi(Mreza,Mreza.CellRect(c,r),lsHint);
      end
      else begin
        lsHint := Trim(Mreza.Cells[0, r]);
        lCellRect := Mreza.CellRect(0, r);
        lAvailWidth := lCellRect.Right - lCellRect.Left - 4;
        Mreza.Canvas.Font.Assign(Mreza.Font);
        if (lsHint <> '') and (Mreza.Canvas.TextWidth(lsHint) > lAvailWidth) then
          HintPrikazi(Mreza, lCellRect, lsHint)
        else
          HintSkrij;
      end;
    end
    else if (c > 0) and (r = 0) then
    begin
      if sqlOpomnik.Active and sqlOpomnik.Locate('DATUM', Integer(Mreza.Objects[c, 0]), []) and
         (Trim(sqlOpomnikOPIS.AsString) <> '') then
        HintPrikazi(Mreza, Mreza.CellRect(c, r), Trim(sqlOpomnikOPIS.AsString))
      else
        HintSkrij;
    end
    else if pnlHint.Visible and (c > 0) and (r = 1) then
    begin
      Soba := Integer(mreza.Objects[c,r]) mod 100000;
      HintPanelPrikazi(Mreza, Mreza.CellRect(c,r), c, r, soba);
    end
    else if (c >= Mreza.FixedCols) and (r >= Mreza.FixedRows) then
    begin
      lsHint := '';
      lAvailWidth := 0;
      lPodatki := GetPodatkiCelice(c, r);
      if cbLezisca.Checked and (lPodatki <> nil) and (lPodatki.yZac > 0) and (r > lPodatki.yZac) then
        lPodatki := GetPodatkiCelice(c, lPodatki.yZac);

      if (lPodatki <> nil) and (lPodatki.yZac >= Mreza.FixedRows) and (Trim(string(lPodatki.Naziv)) <> '') then
      begin
        lsHint := Trim(string(lPodatki.Naziv));
        lixZac := lPodatki.xZac;
        if lixZac < Mreza.LeftCol then
          lixZac := Mreza.LeftCol;
        lixKon := lPodatki.xKon;
        if lixKon > Mreza.LeftCol + Mreza.VisibleColCount then
          lixKon := Mreza.LeftCol + Mreza.VisibleColCount;
        if (lixZac > 0) and (lixKon >= lixZac) then
          lAvailWidth := Mreza.CellRect(lixKon, r).Right - Mreza.CellRect(lixZac, r).Left - 4
        else begin
          lCellRect := Mreza.CellRect(c, r);
          lAvailWidth := lCellRect.Right - lCellRect.Left - 4;
        end;
      end
      else if Trim(Mreza.Cells[c, r]) <> '' then
      begin
        lsHint := Trim(Mreza.Cells[c, r]);
        lCellRect := Mreza.CellRect(c, r);
        lAvailWidth := lCellRect.Right - lCellRect.Left - 4;
      end;

      Mreza.Canvas.Font.Assign(Mreza.Font);
      if (lsHint <> '') and (Mreza.Canvas.TextWidth(lsHint) > lAvailWidth) then
        HintPrikazi(Mreza, Mreza.CellRect(c, r), lsHint)
      else
        HintSkrij;
    end
    else HintSkrij;
  end;

except
  on e:exception do if GExceptionShow then Application.ShowException(e);
end;

end;

procedure TdlgPlahta.HintSkrij;
begin
  try
    if not assigned(HintEditBox) then exit;

    if HintEditBox.visible then
    begin
      HintEditBox.Hide;
      Application.HandleMessage;
    end;
    if (pnlHint.Visible) then pnlHint.Visible := False;

    HintTimer.Enabled:=false;
//    PanelHintTimer.Enabled := False;

    HintEditBox.Text:='';
    HintLabel.Caption:='';
  except
    on e:exception do if GExceptionShow then Application.ShowException(e);
  end;
end;

Procedure TdlgPlahta.tebHintChange(sender:TObject);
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
{  Pobarvaj('aziv:',[fsBold],clBlack);
  Pobarvaj('Status:',[fsBold],clBlue);
  Pobarvaj('Prijava:',[fsBold],clBlack);
  Pobarvaj('Prostor:',[fsBold],clBlue);     }




  HintLabel.Caption:=HintEditBox.Text;
  HintEditBox.Width:=HintLabel.Width+80;
  HintEditBox.Height :=HintLabel.Height+25;
  try
    if HintEditBox.Color<> $00C6FFFF
    then
      HintEditBox.Color:=$00C6FFFF;
  except
  end;

end;

Procedure TdlgPlahta.tTimerHintOnTimer(sender:TObject);
begin
  if not HintEditBox.Visible then
   if HintEditBox.Enabled
   then
     HintEditBox.Visible:=true
   else
     HintEditBox.Visible:=false;

end;

Procedure TdlgPlahta.tTimerPanelHintOnTimer(sender:TObject);
begin
  if not pnlHint.Visible then
   if pnlHint.Enabled then
     pnlHint.Visible:=true
   else
     pnlHint.Visible:=false;
end;

Procedure TdlgPlahta.tebHintMouseOver(Sender: TObject; Shift: TShiftState; X, Y: Integer);
begin
//  if (not PlahtaMreza_prm) AND (Oblika_kred<>2) then Exit;

  if (ssShift in Shift) then exit;
  HintSkrij;

end;


procedure TdlgPlahta.Speedutton1Click(Sender: TObject);
begin
  if mreza.col+20 > mreza.colcount-1  then
    mreza.col := mreza.colcount-1
  else
    mreza.col := mreza.col+20;
  PosodobiNavigacijskeGumbe(mreza.col, mreza.row);
end;

procedure TdlgPlahta.sbLClick(Sender: TObject);
begin
  if mreza.col-20 < 1 then
    mreza.col := 1
  else
    mreza.col := mreza.col-20;
  PosodobiNavigacijskeGumbe(mreza.col, mreza.row);
end;

procedure TdlgPlahta.sbL1Click(Sender: TObject);
begin
  mreza.col := 1;
  PosodobiNavigacijskeGumbe(mreza.col, mreza.row);
end;

procedure TdlgPlahta.sbR1Click(Sender: TObject);
begin
  mreza.col := mreza.colcount-1;
  PosodobiNavigacijskeGumbe(mreza.col, mreza.row);
end;

procedure TdlgPlahta.sbU1Click(Sender: TObject);
begin
  mreza.row := FixRow;
  PosodobiNavigacijskeGumbe(mreza.col, mreza.row);
end;

procedure TdlgPlahta.sbUClick(Sender: TObject);
begin
  if mreza.row-20 < FixRow then
    mreza.row := FixRow
  else
    mreza.row := mreza.row-20;
  PosodobiNavigacijskeGumbe(mreza.col, mreza.row);
end;

procedure TdlgPlahta.sbDClick(Sender: TObject);
begin
  if mreza.row+20 > mreza.rowcount-1  then
    mreza.row := mreza.rowcount-1
  else
    mreza.row := mreza.row+20;
  PosodobiNavigacijskeGumbe(mreza.col, mreza.row);
end;

procedure TdlgPlahta.sbD1Click(Sender: TObject);
begin
  mreza.row := mreza.rowcount-1;
  PosodobiNavigacijskeGumbe(mreza.col, mreza.row);
end;

procedure TdlgPlahta.FormResize(Sender: TObject);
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

procedure TdlgPlahta.tabMeseciChange(Sender: TObject);
var
  Year, Month, Day : word;
  D : TDateTime;
  S : string;
  M, X, I : integer;
begin
  DecodeDate(Datum_Od, Year, Month, Day);
  S := tabMeseci.Tabs[tabMeseci.TabIndex];

  M := MonthsBetween(Datum_Do,Datum_Od);

  for I:=0 to M do begin
    if S = FormatDateTime('mmmm',EncodeDate(Year,Month,1)) then begin
      D := EncodeDate(Year,Month,28);
      Break;
    end
    else begin
      Inc(Month);
      if Month>12 then begin
        Inc(Year);
        Month:=1;
      end;
    end;
  end;


{  if S = FormatDateTime('mmmm',EncodeDate(Year,1,1)) then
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
    D := EncodeDate(Year,12,28);}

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

procedure TdlgPlahta.PodariTabMeseci(X : integer);
var
  D : TDateTime;
  S : string;
begin
  D := Integer(mreza.Objects[X,0]);
  S := FormatDateTime('mmmm',D);

  tabMeseci.TabIndex := tabMeseci.Tabs.IndexOf(S);

end;


procedure TdlgPlahta.btn_DPClick(Sender: TObject);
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

procedure TdlgPlahta.Panel4Click(Sender: TObject);
begin
  if (Recepcija_prm='KRKA_ZDR') AND
     (MessageDlg('Odpiranje barvne tabele',mtConfirmation,[mbYes,mbNo],0)=mrYes) then begin

      if ShowBarve OR (Recepcija_prm<>'BLED_GHT') then
        DlgBarveTabela.SkupinaTabela:=1
      else
        DlgBarveTabela.SkupinaTabela:=11;

      DlgBarveTabela.PopupMenu1.Items[0].Enabled := false;
      DlgBarveTabela.PopupMenu1.Items[1].Enabled := false;
      DlgBarveTabela.PopupMenu1.Items[2].Enabled := false;
      DlgBarveTabela.pnlGumbi.Visible := false;
      DlgBarveTabela.showModal;
      Mreza.Repaint;
      PobarvajLegendo;
      exit;

  end;
end;

procedure TdlgPlahta.PobarvajLegendo;
begin
  Panel4.Visible := (Oblika_kred <> 2);
  if Oblika_kred = 2 then
    Exit;

  Label5.Visible := true;
  Label7.Visible := true;
  Label8.Visible := true;
  Label9.Visible := true;
  Label6.Visible := true;
  Label11.Visible := true;
  Label12.Visible := true;

  if PlahtaMreza_prm then begin
    Label5.Caption  := PrevedenTekst('Zasedena soba');
    Label7.Caption  := PrevedenTekst('Potrjena rezerv.');
    Label8.Caption  := PrevedenTekst('Potrjena fiksna');
    Label9.Caption  := PrevedenTekst('Nepotrjena rezerv.');
    Label6.Caption  := PrevedenTekst('Nepotrjena fiksna');
    Label11.Caption := PrevedenTekst('Blokirana soba');
    Label12.Caption := PrevedenTekst('Zakupljena soba');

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

procedure TdlgPlahta.FormActivate(Sender: TObject);
begin
  if WinMinimizePlahta_prm then
    Self.BorderIcons := Self.BorderIcons - [biMinimize]
  else
    Self.BorderIcons := Self.BorderIcons + [biMinimize];

  Timer1.Enabled := true;
  if not InitFrm then
    PostaviPlahto(false);
  InitFrm := false;
end;

procedure TdlgPlahta.FormDeactivate(Sender: TObject);
begin
  Timer1.Enabled := false;
  Dragging := False;
  DraggingPaused := True;
  DragPodatki := nil;
  Screen.Cursor := crArrow;
end;

procedure TdlgPlahta.btnRez_prodClick(Sender: TObject);
begin
// Igor 10.12.2013 >>
  if Oblika_kred <> 2 then begin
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
  end
  else
    Sumiraj_kred := Ord(btnRez_prod.Down);

// Igor 10.12.2013 >>

  if not InitFrm then
    PostaviPlahto(true);
end;

procedure TdlgPlahta.Zgodovinagosta1Click(Sender: TObject);
begin
  VsebinaGostov;
end;

procedure TdlgPlahta.SpeedButton4Click(Sender: TObject);
begin
  VsebinaGostov;
end;


(*    with Control as TComboBox do begin
   //   Canvas.Brush.Color:= clRed;
      Canvas.Font.Color:= clGreen;
  //    Canvas.Font.Color:= clBlue;
      Canvas.Font.Style := [fsBold];
      DefaultDrawColumnCell(Rect,DataCol,Column,State);
    end;
  *)

procedure TdlgPlahta.SpeedButton1Click(Sender: TObject);
var TipSobe,Soba,StatusSobe,P_id,R_id,D_id : integer;
    Datum : TDateTime;
    naziv:string;
begin
  VrniPodatkeCelice(mreza.col,mreza.row , Datum,TipSobe,Soba,StatusSobe,P_id,R_id,D_id,naziv);

  try
    if frmPonudbe = nil then begin
      frmPonudbe:=TfrmPonudbe.create(self);
    end;

    if (Datum >= Date) then
      frmPonudbe.Def_Datum := Datum
    else
      frmPonudbe.Def_Datum := 0;


    frmPonudbe.Def_Destinac := 0;
    if (Destinacija_prm = 0) AND (IzbranaDestinac = 0) then begin
       try
         dmSQL.Query('select DESTINACIJA_ID from DESTINACIJE '+
                     ' where '+IntToStr(TekociObrat)+' between STRM_ID_OD and STRM_ID_DO', 'dbRecepc');
         if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('DESTINACIJA_ID').AsInteger <> 0) then
           frmPonudbe.Def_Destinac := dmSQL.SQL.FieldByName('DESTINACIJA_ID').AsInteger;
       except
       end;
    end
    else if IzbranaDestinac <> 0 then
      frmPonudbe.Def_Destinac := IzbranaDestinac
    else if Destinacija_prm <> 0 then
      frmPonudbe.Def_Destinac := Destinacija_prm;

    frmPonudbe.Def_Obrat := TekociObrat;

    if frmPonudbe.Visible then
      frmPonudbe.Show
    else
      frmPonudbe.PrikaziPonudbe;
  except
  end;

{
  Timer1.Enabled := false;

  try
    if frmPonudbe = nil then begin
      frmPonudbe:=TfrmPonudbe.create(self);
    end;

    frmPonudbe.PrikaziPonudbe;
  finally
    frmPonudbe.Free;
    frmPonudbe:=Nil;
  end;

  Screen.Cursor := crArrow;
  activecontrol:=mreza;
  Timer1.Enabled := true;  }
end;

procedure TdlgPlahta.btnLista_KKClick(Sender: TObject);
begin
  Timer1.Enabled := false;
  try
    if frmGosti_KK = nil then begin
      frmGosti_KK:=TfrmGosti_KK.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmGosti_KK');
      Prevedi_formo(16, frmGosti_KK);
    end;

    frmGosti_KK.ObdelajListoGostov_KK(0);
  finally
    frmGosti_KK.Free;
    frmGosti_KK:=Nil;
  end;

  Screen.Cursor := crArrow;
  {$IFNDEF PROGRAM_PRODAJA}
  ActiveControl := Mreza;
  {$ENDIF}
  Timer1.Enabled := true;
end;

procedure TdlgPlahta.cxButton8Click(Sender: TObject);
begin
  pnl_zasedenost.Hide;
end;

procedure TdlgPlahta.cxDateEdit1PropertiesEditValueChanged(Sender: TObject);
begin
  if cxDateEdit2.EditValue <= cxDateEdit1.EditValue then
    cxDateEdit2.EditValue := cxDateEdit1.EditValue + 1;

  PostaviInPrikaziZasedenost;
end;

procedure TdlgPlahta.cxDBPivotGrid1CustomDrawCell(Sender: TcxCustomPivotGrid;
    ACanvas: TcxCanvas; AViewInfo: TcxPivotGridDataCellViewInfo; var ADone:
    Boolean);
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

procedure TdlgPlahta.DatumDoExit(Sender: TObject);
begin
  if Datum_Do = DatumDo.Date then
    Exit;

  Datum_Do := DatumDo.Date;

  if Datum_Do < Datum_Od then begin
    Datum_Od := Datum_Do;
    Datumod.Date:=Datum_Od;
    DatumDo.Date:=Datum_Do;
  end;

  PostaviTabMeseci;
  FormResize(Self);

  btnRefreshClick(Self);

  if pnl_zasedenost.Visible then
    btnZasedenostSobeClick(self);

{  if edDatumDo.Modified then begin
    ActiveControl := Mreza;
    PostaviPlahto(true);
  end; }
end;

procedure TdlgPlahta.DatumOdExit(Sender: TObject);
begin
  if Datum_Od = DatumOd.Date then
    Exit;

  Datum_Od := DatumOd.Date;

  if Datum_Do < Datum_Od then begin
    Datum_Do := Datum_Od + 90;
    Datumod.Date:=Datum_Od;
    DatumDo.Date:=Datum_Do;
  end;

  PostaviTabMeseci;
  FormResize(Self);

  btnRefreshClick(Self);
  sbL1Click(Self);

//  if (ActiveControl=DatumDo) then Exit;

  if pnl_zasedenost.Visible then
    btnZasedenostSobeClick(self);

{  if edDatumOd.Modified AND (Datum_Do < Datum_Od+31) then begin
    Datum_Do := Datum_Od+31;
    edDatumDo.Text := DateToStr(Datum_Do);
    ActiveControl := Mreza;
    PostaviPlahto(true);
  end; }
end;

procedure TdlgPlahta.SpeedButton2Click(Sender: TObject);
begin
  frmPlahtaKreditor.Show;
end;

procedure TdlgPlahta.SpeedButton3Click(Sender: TObject);
begin
  PostaviInPrikaziZasedenost;
end;

procedure TdlgPlahta.PostaviInPrikaziZasedenost;
var
  i : integer;
  OdObr, DoObr : integer;
  JePon,JeS_opc : integer;
//  f:TcxFilterCriteriaItemList;
begin
  OdObr := 1;
  DoObr := 999999;

  dmSQL.Query('select MIN(SM.STR_MESTO_ID) as OD_OBRATA, MAX(SM.STR_MESTO_ID) as DO_OBRATA '+
               ' from STR_MESTO SM, STR_MESTO T_SM '+
              ' where T_SM.STR_MESTO_ID = '+IntToStr(TekociObrat) +
                ' and T_SM.FIRMA = SM.FIRMA '+
                ' and T_SM.TIP_STR_MESTO = SM.TIP_STR_MESTO ', 'dbRecepc');
  if not dmSQL.Prazno then begin
    OdObr := dmSQL.SQL.FieldByName('OD_OBRATA').AsInteger;
    DoObr := dmSQL.SQL.FieldByName('DO_OBRATA').AsInteger;
  end;


//  if Hoteli_str <> '' then begin
//    dmSQL.Query('select MIN(STR_MESTO_ID) as OD_OBRATA, MAX(STR_MESTO_ID) as DO_OBRATA from HOTEL_STRM_KAT where HOTEL_ID in ('+Hoteli_str+')', 'dbRecepc');
//    if not dmSQL.Prazno then begin
//      OdObr := dmSQL.SQL.FieldByName('OD_OBRATA').AsInteger;
//      DoObr := dmSQL.SQL.FieldByName('DO_OBRATA').AsInteger;
//    end;
//  end;

  if (Pos('U',CrkeStatusa)>0) then
    JePon := Ord(dlgPlahta_DP.cbStatusiRez.Checked[Pos('U',CrkeStatusa)-1])
  else
    JePon := 0;

  if (Pos('V',CrkeStatusa)>0) then
    JeS_opc := Ord(dlgPlahta_DP.cbStatusiRez.Checked[Pos('V',CrkeStatusa)-1])
  else
    JeS_opc := 0;

  dmZasedenost.PrikaziZasedenost(IntToStr(IzbranaDestinac), OdObr,DoObr, cxDateEdit1.EditValue, cxDateEdit2.EditValue,
                                 Ord(ShowBlok),
                                 JePon,      {je ponudba}
                                 JeS_opc);     {je S_Opcija}

  //if Prvic then begin
    for i := 0 to cxDBPivotGrid1.FieldCount - 1 do
      if cxDBPivotGrid1.Fields[i].Area in [faColumn, farow] then
        cxDBPivotGrid1.Fields[i].ExpandAll;

//        cxDBPivotGrid1.ViewData.Columns[i].Value;
//    cxDBPivotGrid1DATUM.Values
//    cxDBPivotGrid1.Fields.   //.Fields[i].ca .Area in [faColumn, farow]
//    Prvic := false;
  {  for i := 0 to pivot.FieldCount - 1 do
      if pivot.Fields[i].Area in [faColumn, farow] then
        pivot.Fields[i].CollapseAll;
    pivotexpanded := False; }
  //end;


//  cxDBPivotGrid1.DataController.Filter.FilterText:='NAZIV_HOT=''STR - HOTEL STRUNJAN (REC)''';
//  cxDBPivotGrid1.DataController.Filter.Active:=TRue;


end;

procedure TdlgPlahta.BubbleSort;
type
  TSortRow = record
    Key: Integer;
    OrigRow: Integer;
  end;
var
  N, I, X, Y : integer;
  SortArr : array of TSortRow;
  OldCells0 : array of string;
  OldObj0 : array of TObject;
  OldPosebni : array of Boolean;
  OldColData : array of TPodatkiCelice;

  function Element(V : integer) : integer;
  var
    ColI, RunLen, Prvi, Iti : integer;
  begin
    RunLen := 1;
    if GetPodatkiCelice(1, V).status = 0 then
      Prvi := 0
    else
      Prvi := 1;

    for ColI := 2 to mreza.colcount - 1 do begin
      if GetPodatkiCelice(ColI, V).status = 0 then
        Iti := 0
      else
        Iti := 1;

      if Prvi = Iti then
        Inc(RunLen)
      else
        Break;
    end;

    if Prvi = 0 then
      Result := -RunLen
    else
      Result := RunLen;
  end;

  procedure QuickSortRows(L, R: Integer);
  var
    Lo, Hi: Integer;
    Pivot, Tmp: TSortRow;
  begin
    Lo := L;
    Hi := R;
    Pivot := SortArr[(L + R) div 2];
    repeat
      while (SortArr[Lo].Key < Pivot.Key) or
            ((SortArr[Lo].Key = Pivot.Key) and (SortArr[Lo].OrigRow < Pivot.OrigRow)) do
        Inc(Lo);
      while (SortArr[Hi].Key > Pivot.Key) or
            ((SortArr[Hi].Key = Pivot.Key) and (SortArr[Hi].OrigRow > Pivot.OrigRow)) do
        Dec(Hi);
      if Lo <= Hi then begin
        Tmp := SortArr[Lo];
        SortArr[Lo] := SortArr[Hi];
        SortArr[Hi] := Tmp;
        Inc(Lo);
        Dec(Hi);
      end;
    until Lo > Hi;
    if L < Hi then QuickSortRows(L, Hi);
    if Lo < R then QuickSortRows(Lo, R);
  end;

begin
  N := mreza.rowcount - FixRow;
  if N <= 1 then Exit;
  SetLength(SortArr, N);
  SetLength(OldCells0, N);
  SetLength(OldObj0, N);
  SetLength(OldPosebni, N);

  for I := 0 to N - 1 do begin
    Y := FixRow + I;
    SortArr[I].Key := Element(Y);
    SortArr[I].OrigRow := Y;
    OldCells0[I] := mreza.cells[0, Y];
    OldObj0[I] := mreza.objects[0, Y];
    OldPosebni[I] := IsRowPosebni(Y);
  end;

  QuickSortRows(0, N - 1);

  if Mreza.HandleAllocated then
    SendMessage(Mreza.Handle, WM_SETREDRAW, 0, 0);
  try
    for I := 0 to N - 1 do begin
      Y := FixRow + I;
      if SortArr[I].OrigRow <> Y then begin
        mreza.cells[0, Y] := OldCells0[SortArr[I].OrigRow - FixRow];
        mreza.objects[0, Y] := OldObj0[SortArr[I].OrigRow - FixRow];
        if Y < Length(FRowPosebni) then
          FRowPosebni[Y] := OldPosebni[SortArr[I].OrigRow - FixRow];
      end;
    end;

    EnsureCellDataSize;
    SetLength(OldColData, N);
    for X := 1 to mreza.colcount - 1 do begin
      for I := 0 to N - 1 do
        OldColData[I] := FCellData[X, FixRow + I];
      for I := 0 to N - 1 do
        FCellData[X, FixRow + I] := OldColData[SortArr[I].OrigRow - FixRow];
    end;
  finally
    if Mreza.HandleAllocated then begin
      SendMessage(Mreza.Handle, WM_SETREDRAW, 1, 0);
      RedrawWindow(Mreza.Handle, nil, 0, RDW_ERASE or RDW_FRAME or RDW_INVALIDATE or RDW_ALLCHILDREN);
    end;
  end;
end;


procedure TdlgPlahta.btnSortRezClick(Sender: TObject);
begin
  GorDol := not btnSortRez.Down;

//  btnRefreshClick(self);
  OsveziPlahto(true);

//  BubbleSort;
//  OsveziPlahto(true);

end;

end.



