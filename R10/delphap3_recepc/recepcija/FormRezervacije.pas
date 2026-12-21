unit FormRezervacije;

interface

uses
Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs,
  Grids, DBGrids, ExtCtrls, ComCtrls, StdCtrls, Buttons, DB, Mask, Menus,
  wwidlg, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  cxDBData, cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, cxContainer, cxTextEdit,
  vcl.Wwdbdatetimepicker,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxDateRanges, dxSkinsCore, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  cxCheckBox, cxMaskEdit, cxDropDownEdit, cxCheckComboBox,
  dxScrollbarAnnotations, System.UITypes;

type
  TfrmRezervacije = class(TForm)
    StatusBar1: TStatusBar;
    grd: TcxGrid;
    popWord: TPopupMenu;
    miObvestilo: TMenuItem;
    miOpozorilo: TMenuItem;
    Panel2: TPanel;
    fldSearch: TEdit;
    Label1: TLabel;
    btnTiskaj: TBitBtn;
    btnClose: TBitBtn;
    Potrdilo1: TMenuItem;
    N1: TMenuItem;
    Polonica1: TMenuItem;
    Obvestilorezervacija1: TMenuItem;
    Obvestilodoloilo1: TMenuItem;
    Ponudba1: TMenuItem;
    Obvestilovsadoloila1: TMenuItem;
    btnExcel2: TBitBtn;
    btnPZopomba: TSpeedButton;
    Polonicaakajoi1: TMenuItem;
    Storno1: TMenuItem;
    Obvestilooplailu1: TMenuItem;
    grdLevel1: TcxGridLevel;
    grid: TcxGridDBTableView;
    gridREZERVACIJA_ID: TcxGridDBColumn;
    gridDOLOCILO_ID: TcxGridDBColumn;
    gridStat_Rez: TcxGridDBColumn;
    gridSTATUS: TcxGridDBColumn;
    gridDAT_REZERVACIJA: TcxGridDBColumn;
    gridDAT_OPCIJA: TcxGridDBColumn;
    gridDATUM_ZAC: TcxGridDBColumn;
    gridDATUM_KON: TcxGridDBColumn;
    gridNAZIV_OSEBA: TcxGridDBColumn;
    gridNAZIV: TcxGridDBColumn;
    gridObrat: TcxGridDBColumn;
    gridNAZIVTIPA: TcxGridDBColumn;
    gridKOLIKO_SOB: TcxGridDBColumn;
    gridSteviloOseb: TcxGridDBColumn;
    gridFizicnaSoba: TcxGridDBColumn;
    gridPOGODBA_ID: TcxGridDBColumn;
    gridOpisPogodbe: TcxGridDBColumn;
    gridPlacnik: TcxGridDBColumn;
    gridZadnjasprememba: TcxGridDBColumn;
    gridDATUM_UPDATE: TcxGridDBColumn;
    gridPrviVpis: TcxGridDBColumn;
    gridNosilecPogodbe: TcxGridDBColumn;
    gridNAZIV_TG: TcxGridDBColumn;
    gridTIP_OBROK_P: TcxGridDBColumn;
    gridTIP_OBROK_O: TcxGridDBColumn;
    gridPostrezba: TcxGridDBColumn;
    gridKORISTI_OSEB: TcxGridDBColumn;
    gridNaziv_cenika: TcxGridDBColumn;
    gridCRMstatus: TcxGridDBColumn;
    gridTUJA_SIFRA: TcxGridDBColumn;
    gridOPOMBA: TcxGridDBColumn;
    styleRepoRezervacije: TcxStyleRepository;
    styleCRMRezervacije: TcxStyle;
    styleAkontacijaRezervacije: TcxStyle;
    styleStornoRezervacije: TcxStyle;
    styleStornoRezervacijeDOBRNA: TcxStyle;
    styleStatusWX: TcxStyle;
    gridJeCRM: TcxGridDBColumn;
    gridOSEBA_ID: TcxGridDBColumn;
    gridAKONTACIJA: TcxGridDBColumn;
    gridSTATUS_R: TcxGridDBColumn;
    gridNAZIV_TP: TcxGridDBColumn;
    gridNAZIV_PK: TcxGridDBColumn;
    btnExcel1: TBitBtn;
    cpRezervacije: TCategoryPanelGroup;
    cpIzbor: TCategoryPanel;
    cpDodatenIzbor: TCategoryPanel;
    cpUrejanje: TCategoryPanel;
    GridPanel1: TGridPanel;
    LabelRezervacija: TLabel;
    btnNovi: TSpeedButton;
    btnSpreminjanje: TSpeedButton;
    Label15: TLabel;
    btnWordSeznam: TSpeedButton;
    btnSobe: TSpeedButton;
    btnBrisanje: TSpeedButton;
    LabelDolocila: TLabel;
    btnNovoDolocilo: TSpeedButton;
    btnSpreminjanjeDolocila: TSpeedButton;
    btnStorno: TSpeedButton;
    btnWord: TBitBtn;
    btnMail: TBitBtn;
    cbUpostevajOpcijo: TCheckBox;
    gpIzborPogoji: TGridPanel;
    cbDestinac: TComboBox;
    cbObrat: TComboBox;
    cbStatus: TComboBox;
    cbVsiObrati: TCheckBox;
    cbVsi: TCheckBox;
    cbPogodb: TCheckBox;
    cbStorno: TCheckBox;
    cbSamoStorno: TCheckBox;
    btnF5: TSpeedButton;
    btnF13: TSpeedButton;
    btnF7: TSpeedButton;
    btnF8: TSpeedButton;
    btnF9: TSpeedButton;
    btnF10: TSpeedButton;
    btnF11: TSpeedButton;
    btnF12: TSpeedButton;
    edRezervacijaOd: TMaskEdit;
    edRezervacijaDo: TMaskEdit;
    edNaziv: TEdit;
    edDatumOd: TwwDBDateTimePicker;
    edDatumDo: TwwDBDateTimePicker;
    gpDodatenIzbor: TGridPanel;
    rgTip_Gost: TRadioGroup;
    Label5: TLabel;
    edTipG: TEdit;
    NazivTipG: TEdit;
    Label17: TLabel;
    rgTip_Program: TRadioGroup;
    edTipP: TEdit;
    NazivTipP: TEdit;
    Label7: TLabel;
    rgProdKanal: TRadioGroup;
    edProdKanal: TEdit;
    NazivProdKanal: TEdit;
    Label20: TLabel;
    rgDrzava: TRadioGroup;
    edDrzava: TEdit;
    NazivDrzava: TEdit;
    Label29: TLabel;
    rgRegija: TRadioGroup;
    edRegija: TEdit;
    NazivRegija: TEdit;
    Label19: TLabel;
    rgSkupine: TRadioGroup;
    edKreditor: TEdit;
    NazivKreditor: TEdit;
    Label23: TLabel;
    rgOseba: TRadioGroup;
    edOseba: TEdit;
    NazivOseba: TEdit;
    rgCenik: TRadioGroup;
    edCenik: TEdit;
    NazivCenik: TEdit;
    gridCENA: TcxGridDBColumn;
    btnKopiranje: TSpeedButton;
    btnF4: TSpeedButton;
    gridRCG_ID: TcxGridDBColumn;
    btnRCG: TSpeedButton;
    Label2: TLabel;
    rgNosilec: TRadioGroup;
    edNosilec: TEdit;
    NazivNosilec: TEdit;
    Label25: TLabel;
    Label3: TLabel;
    rgPogodba: TRadioGroup;
    edPogodba: TEdit;
    NazivPogodba: TEdit;
    gridStNoci: TcxGridDBColumn;
    gridStNocitev: TcxGridDBColumn;
    cbDestinacije: TcxCheckComboBox;
    gridZNESEK: TcxGridDBColumn;
    gridZNESEK_O: TcxGridDBColumn;
    gridPOMEMBNOST: TcxGridDBColumn;
    gridNAZIV_STORITVE: TcxGridDBColumn;
    gridPROMO_KODA: TcxGridDBColumn;
    Label4: TLabel;
    rgDStoritev: TRadioGroup;
    edDStoritev: TEdit;
    NazivDStoritev: TEdit;
    procedure FormCreate(Sender: TObject);
    procedure btnNoviClick(Sender: TObject);
    procedure btnSpreminjanjeClick(Sender: TObject);
    procedure PoazurirajGumbe;
    procedure btnBrisanjeClick(Sender: TObject);
    procedure btnCloseClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure FormShow(Sender: TObject);
    procedure gridDblClick(Sender: TObject);
    procedure btnNovoDolociloClick(Sender: TObject);
    procedure btnSpreminjanjeDolocilaClick(Sender: TObject);
    procedure btnStornoClick(Sender: TObject);
    procedure btnWordClick(Sender: TObject);
    procedure btnIzbiraKljucaClick(Sender: TObject);
    procedure cbUpostevajOpcijoClick(Sender: TObject);
    procedure cbStatusChange(Sender: TObject);
    procedure miObvestiloClick(Sender: TObject);
    procedure miOpozoriloClick(Sender: TObject);
    procedure btnStevilkaClick(Sender: TObject);
    procedure btnNazivClick(Sender: TObject);
    procedure btnF9Click(Sender: TObject);
    procedure btnF10Click(Sender: TObject);
    procedure btnWordSeznamClick(Sender: TObject);
    procedure btnF11Click(Sender: TObject);
    procedure btnTiskajClick(Sender: TObject);
    procedure Potrdilo1Click(Sender: TObject);
    procedure Polonica1Click(Sender: TObject);
    procedure Obvestilorezervacija1Click(Sender: TObject);
    procedure Obvestilodoloilo1Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormDestroy(Sender: TObject);
    procedure Ponudba1Click(Sender: TObject);
    procedure btnSobeClick(Sender: TObject);
    procedure btnF12Click(Sender: TObject);
    procedure btnMailClick(Sender: TObject);
    procedure Obvestilovsadoloila1Click(Sender: TObject);
    procedure btnExcel2Click(Sender: TObject);
    procedure btnPZopombaClick(Sender: TObject);
    procedure Polonicaakajoi1Click(Sender: TObject);
    procedure Storno1Click(Sender: TObject);
    procedure Obvestilooplailu1Click(Sender: TObject);
    procedure gridCustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure gridStylesGetContentStyle(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; AItem: TcxCustomGridTableItem;
      var AStyle: TcxStyle);
    procedure btnExcel1Click(Sender: TObject);
    procedure btnF13Click(Sender: TObject);
    procedure btnF4Click(Sender: TObject);
    procedure btnF5Click(Sender: TObject);
    procedure btnF7Click(Sender: TObject);
    procedure btnF8Click(Sender: TObject);
    procedure btnKopiranjeClick(Sender: TObject);
    procedure btnRCGClick(Sender: TObject);
    procedure cbDestinacChange(Sender: TObject);
    procedure cbSamoStornoClick(Sender: TObject);
    procedure cbStornoClick(Sender: TObject);
    procedure cpDodatenIzborCollapse(Sender: TObject);
    procedure cpDodatenIzborExit(Sender: TObject);
    procedure cpDodatenIzborExpand(Sender: TObject);
    procedure cpIzborCollapse(Sender: TObject);
    procedure cpIzborExit(Sender: TObject);
    procedure cpUrejanjeCollapse(Sender: TObject);
    procedure edCenikKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure edDatumDoExit(Sender: TObject);
    procedure edDatumOdExit(Sender: TObject);
    procedure edDrzavaKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure edKreditorKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure edOsebaKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure edProdKanalKeyDown(Sender: TObject; var Key: Word; Shift:
        TShiftState);
    procedure edRegijaKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure edTipGKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure edTipPKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure grdEnter(Sender: TObject);
    procedure rgCenikClick(Sender: TObject);
    procedure rgDrzavaClick(Sender: TObject);
    procedure rgOsebaClick(Sender: TObject);
    procedure rgProdKanalClick(Sender: TObject);
    procedure rgRegijaClick(Sender: TObject);
    procedure rgSkupineClick(Sender: TObject);
    procedure rgTip_GostClick(Sender: TObject);
    procedure rgTip_ProgramClick(Sender: TObject);
    procedure rgNosilecClick(Sender: TObject);
    procedure edNosilecKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure rgPogodbaClick(Sender: TObject);
    procedure edPogodbaKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cbDestinacijePropertiesCloseUp(Sender: TObject);
    procedure cbDestinacijePropertiesEditValueChanged(Sender: TObject);
    procedure edDStoritevKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure rgDStoritevClick(Sender: TObject);
  private
    { Private declarations }
// import dialogkritreij

    InitFocus : boolean;
    IzbranaDestinac : Integer;
    FVrsta : Integer;
    FObrat : Integer;
    FStatus : Integer;
    FVsi   : Boolean;
    FPogodb: boolean;
    FStorno: boolean;
    FSamoStorno: boolean;
    FVsiObrati: boolean;
    FRezOd : Integer;
    FRezDo : Integer;
    FRCGOd : Integer;
    FRCGDo : Integer;
    FRefRezOd : string;
    FRefRezDo : string;
    FDatumOd : TDateTime;
    FDatumDo : TDateTime;
    FNaziv : string;
    TipGosta,TipPrograma,ProdKanal,Drzava,Regija,Pog_id,Kreditor,OsebaId,NosilecId,CenikId, VrstaStorId,DStoritevId : LongInt;

    SeznamDestinac, SeznamObratov_plahta : TStringList;
// import dialogkritreij

    FSort : Integer;
    SpremembaStatusa, Seznam, E_mail : boolean;
    procedure dsDataChange(Sender: TObject; Field: TField);
    procedure PoazurirajOpcijePrikaza;
    procedure ZascitiDatume;
// import dialogkritreij
    procedure UpostevajVrsto;
    procedure KreirajSeznamDestinac;
    procedure KreirajSeznamObratov_plahta;
    procedure KreirajSeznamVsiObratovi;
// import dialogkritreij
    procedure NapraviSQLInterno(PoObratu: Boolean; var Pogoj, Sort: string);
    procedure OdpriWordMeni(Sender: TObject; JeEmail: Boolean);
    procedure IzvoziVExcel(PrikaziOpombo: Boolean);
    procedure IzpisiVWord(Vrsta, Dolocilo: Integer; SamoAktivnoDolocilo: Boolean = False);
    procedure IzpisiPoloznico(Vrsta: Integer);
    procedure OmogociFilterPolja(Omogoceno: Boolean; PoljeId, PoljeNaziv: TEdit);
   function IzbiraPogojev(Vrsta:Integer;SpremembaStatusa:boolean) : Boolean;
   Procedure PripraviBMformo(pforma : Tform);

  public
    { Public declarations }
//    function Izbira(Vrsta:Integer;SpremembaStatusa:boolean) : Boolean;
//    { Vrsta: 0 - po nazivu, 1 - po stevilki, 2 - po datumu }
    procedure NapraviSQL(var Pogoj,Sort:string);
    procedure NapraviSQL_poObratu(var Pogoj,Sort:string);
    { Vrsta: 0 - po nazivu, 1 - po stevilki, 2 - po datumu }
    function Povprasaj(Vrsta:Integer):Boolean;
    { Vrsta: 0 - po nazivu, 1 - po stevilki, 2 - po datumu }
    procedure VnosRezervacij(Obrat:Integer;LahkoSpreminjaObrat,LahkoSpreminjaStatus:Boolean;Vrsta:Integer);
    { Obrat:   Defolt obrat
      LahkoSpreminjaObrat: False=> obrat je zafiksiran }

    property Vrsta : Integer read FVrsta write FVrsta;
    property Naziv : string read FNaziv write FNaziv;
    property Obrat : Integer read FObrat write FObrat;
    property Status : Integer read FStatus write FStatus;
    property Vsi : Boolean read FVsi write FVsi;
    property Pogodb : Boolean read FPogodb write FPogodb;
    property Storno : Boolean read FStorno write FStorno;
    property SamoStorno : Boolean read FSamoStorno write FSamoStorno;
    property VsiObrati : Boolean read FVsiObrati write FVsiObrati;
    property RezOd : Integer read FRezOd write FRezOd;
    property RezDo : Integer read FRezDo write FRezDo;
    property DatumOd : TDateTime read FDatumOd write FDatumOd;
    property DatumDo : TDateTime read FDatumDo write FDatumDo;
  end;

var
  frmRezervacije: TfrmRezervacije;

implementation

uses DataRezervacije, DialogRezervacije, AppGlob, RecpGlob, Global_params,
  DataDolocila, DialogDolocila,
   UnitKonvertSQL,
  FormIzpisRezervacij, DataSQL,
  FormRoomingRez, UnitPrevod, AsciiStandard, FormOpombeCrmGost,
  UnitListeREC, DIALOGOSNOVA, MenuRezvSV, DataAIRezervacije, FormRCG_case,
  DataPartner, DataKronologija, FormStylesRcp, DataStor_Cenik;

{$R *.DFM}

Procedure TfrmRezervacije.PripraviBMformo(pforma : Tform);
Begin
//pforma.WindowState:=wsMaximized;
  pforma.BorderIcons:=pforma.BorderIcons- [biMinimize];

  if Maximized_Rez_prm AND (pforma.WindowState=wsMaximized) then
    Exit;

  pforma.Top:=frmRezervacije.Top; // 10 za border height
  pforma.left:=frmRezervacije.Left;
  pforma.Position:=poDesigned;
  pforma.WindowState:=wsNormal;
End;


function PozicijaObrata(Obrat:Integer):Integer;
var
  I : integer;
begin
  Result := -1;
  for I:=0 to frmRezervacije.SeznamObratov_plahta.Count-1 do
    if Integer(frmRezervacije.SeznamObratov_plahta.Objects[I])=Obrat then
      begin
        Result := I;
        Exit;
      end;
end;

function SifraObrataIzPozicije(Pozicija:Integer):Integer;
begin
  if (Pozicija<0) or (Pozicija>=frmRezervacije.SeznamObratov_plahta.Count) then
    Pozicija := 0;
  if frmRezervacije.SeznamObratov_plahta.Count=0 then
    Result := 0
  else
    Result := Integer(frmRezervacije.SeznamObratov_plahta.Objects[Pozicija]);
end;

function SifraDestinacIzPozicije(Pozicija:Integer):Integer;
begin
  if (Pozicija<0) or (Pozicija>=frmRezervacije.SeznamDestinac.Count) then
    Pozicija := 0;
  if frmRezervacije.SeznamDestinac.Count=0 then
    Result := 0
  else
    Result := Integer(frmRezervacije.SeznamDestinac.Objects[Pozicija]);
end;

procedure TfrmRezervacije.FormCreate(Sender: TObject);
var
  I : integer;

  procedure NastaviStolpec(Idx: Integer; const FieldName, Caption: string;
    Width: Integer = 0; LeftAlignText: Boolean = False);
  var
    Col: TcxGridDBColumn;
  begin
    while Idx >= grid.ColumnCount do
      grid.CreateColumn;
    Col := grid.Columns[Idx];
    if LeftAlignText then begin
      Col.PropertiesClassName := 'TcxTextEditProperties';
      (Col.Properties as TcxTextEditProperties).Alignment.Horz := taLeftJustify;
    end;
    Col.DataBinding.FieldName := FieldName;
    if Caption <> '' then
      Col.Caption := Caption;
    if Width > 0 then
      Col.Width := Width;
  end;

begin

  if Maximized_Rez_prm then
    WindowState:=wsMaximized;


  Potrdilo1.Visible := ObdelajPrejemek_prm OR PotrdiloVzorec_prm;
  Ponudba1.Visible := PonudbaVzorec_prm;

  Obvestilooplailu1.Visible := Recepcija_prm = 'UNIOR';
  Storno1.Visible := StornoVzorec_prm;
  N1.Visible := Poloznica_prm;
  Polonica1.Visible := Poloznica_prm;
  Polonicaakajoi1.Visible := Poloznica_prm and (Recepcija_prm='DELFIN');

  miObvestilo.Visible  := not PotrdiDolocilo_prm;

  Obvestilorezervacija1.Visible := PotrdiDolocilo_prm;
  Obvestilodoloilo1.Visible := PotrdiDolocilo_prm;
  Obvestilovsadoloila1.Visible := PotrdiDolocilo_prm;

  btnPZopomba.Visible := SAVA_Tocka_prm;

  if (Recepcija_prm = 'DELFIN') AND AvansJeRacun_prm then begin
    frmRezervacije.WindowState := wsMaximized;

    NastaviStolpec(0, 'REZERVACIJA_ID', 'Rez', 50, True);
    NastaviStolpec(1, 'DOLOCILO_ID', 'Dol', 22, True);
    NastaviStolpec(2, 'Stat_Rez', 'Status', 40);
    NastaviStolpec(3, 'STATUS', 'S', 12);
    NastaviStolpec(4, 'NAZIV_OSEBA', 'Oseba', 180);
    NastaviStolpec(5, 'NAZIVTIPA', 'Tip prostora', 111);
    NastaviStolpec(6, 'KOLIKO_SOB', 'Št. sob', 45);
    NastaviStolpec(7, 'KOLIKO_OSEB', 'Št. oseb', 45);
    NastaviStolpec(8, 'DATUM_ZAC', 'Prihod', 65);
    NastaviStolpec(9, 'DATUM_KON', 'Odhod', 65);
    NastaviStolpec(10, 'OPOMBA', 'Opomba', 150);
    NastaviStolpec(11, 'DAT_OPCIJA', 'Datum opcije', 65);
    NastaviStolpec(12, 'ZnesekAk', 'Znesek', 70);
    NastaviStolpec(13, 'RacunAk', 'Račun', 50, True);
    NastaviStolpec(14, 'DatumAk', 'Datum rač.', 65);
    NastaviStolpec(15, 'DAT_REZERVACIJA', 'Datum rezerv.', 65);
    NastaviStolpec(16, 'NAZIV', 'Partner', 167);
    NastaviStolpec(17, 'POGODBA_ID', 'Pogodba', 50);
    NastaviStolpec(18, 'NAZIV_TG', 'Tip gosta');
    NastaviStolpec(19, 'Obrat', 'Obrat');
    NastaviStolpec(20, 'FizicnaSoba', 'Soba', 45, True);
    NastaviStolpec(21, 'KORISTI_OSEB', 'Koriščeno', 50);
    NastaviStolpec(22, 'Zadnja sprememba', '', 130);
    NastaviStolpec(23, 'DATUM_UPDATE', 'Datum', 65);
    NastaviStolpec(24, 'PrviVpis', 'Prvi vpis', 130);
    NastaviStolpec(25, 'NosilecPogodbe', 'Nosilec', 130);
    NastaviStolpec(26, 'TIP_OBROK_P', 'Obrok p.', 50);
    NastaviStolpec(27, 'TIP_OBROK_O', 'Obrok o.', 50);
    NastaviStolpec(28, 'Postrezba', 'Postrežba', 52);
  end
  else if (Recepcija_prm='PALACE') AND Prevedi_prm {Auto_Agenc_prm  {OR (Recepcija_prm='BLED_GHT')} then
  begin
    NastaviStolpec(8, 'Placnik', 'Plačnik', 124);
    NastaviStolpec(22, 'Obrat', 'Obrat', 124);
  end;

  if (Recepcija_prm <> 'DELFIN') then begin
    if (RezOtrok_prm OR RezOtrokPopust_prm) then
      gridSteviloOseb.Caption := PrevedenTekst('Oseb(otrok)')
    else
      gridSteviloOseb.Caption := PrevedenTekst('Št. oseb');
  end;

// import dialogkriterij
  FObrat := RecpGlob.TekociObrat;
  FStatus := 6;
  FVsi   := False;
  FPogodb := false;
  FStorno := false;
  FSamoStorno := false;
  FVsiObrati := VecObratov_prm;
  FDatumOd := Date;
  FDatumDo := Date+PlusDni_prm;

  IzbranaDestinac := 0;
  cbDestinac.Enabled := RecpGlob.KontrolaPogOce_prm AND (Destinacija_prm=0);
  if cbDestinac.Enabled then begin
    KreirajSeznamDestinac;
    with cbDestinac do begin
      Items.Assign(SeznamDestinac);
      ItemIndex := 0;
    end;
  end;

  with cbObrat do begin
    if cbDestinac.enabled then begin
      KreirajSeznamObratov_plahta;
      DropDownCount := 45;
    end
    else if SeznamRezVsiObrati_prm then begin
      KreirajSeznamVsiObratovi;
    end
    else begin
      if Assigned(SeznamObratov_plahta) then
        SeznamObratov_plahta.Free;
      SeznamObratov_plahta := TStringList.Create;
      if Assigned(SeznamObratov) then
        SeznamObratov_plahta.Assign(SeznamObratov);
    end;

    // Če ni uspel narediti seznama obratov dodamo enega z ničlo. Ta bo s spodnjim query-jem vrnil vse obrate - ŽL 26.11.25
    if not Assigned(SeznamObratov_plahta) then
      SeznamObratov_plahta := TStringList.Create;
    if SeznamObratov_plahta.Count = 0 then
      SeznamObratov_plahta.AddObject('Vsi obrati', TObject(0));

    Items.Assign(SeznamObratov_plahta);
    cbObrat.ItemIndex := PozicijaObrata(TekociObrat);
  end;

  FRezOd := dmSQL.Lookup('SELECT MIN(REZERVACIJA_ID) MinId FROM REZERV_DOLOCILA'+
                         ' WHERE DATUM_KON>'+FormatSQLDate(Date)+
                           ' AND OBRAT_ID>='+IntToStr(Integer(SeznamObratov_plahta.Objects[0]))+
                           ' AND OBRAT_ID<='+IntToStr(Integer(SeznamObratov_plahta.Objects[SeznamObratov_plahta.Count-1]))+
                           ' AND coalesce(REZERV_DOLOCILA.STATUS,'' '')<>''S''','DBRECEPC');
  FRezDo := 0;

  btnSobe.Enabled := ShowTujaSifraRez_prm;

  TipGosta := 0;
  edTipG.Text := '';
  NazivTipG.Text := '';
  edTipG.Enabled := false;
  NazivTipG.Enabled := false;

  TipPrograma := 0;
  edTipP.Text := '';
  NazivTipP.Text := '';
  edTipP.Enabled := false;
  NazivTipP.Enabled := false;

  ProdKanal := 0;
  edProdKanal.Text := '';
  NazivProdKanal.Text := '';
  edProdKanal.Enabled := false;
  NazivProdKanal.Enabled := false;

  Drzava := 0;
  edDrzava.Text := '';
  NazivDrzava.Text := '';
  edDrzava.Enabled := false;
  NazivDrzava.Enabled := false;

  Regija := 0;
  edRegija.Text := '';
  NazivRegija.Text := '';
  edRegija.Enabled := false;
  NazivRegija.Enabled := false;

  Pog_id := 0;
  edPogodba.Text := '';
  NazivPogodba.Text := '';
  edPogodba.Enabled := false;
  NazivPogodba.Enabled := false;

  Kreditor := 0;
  edKreditor.Text := '';
  NazivKreditor.Text := '';
  edKreditor.Enabled := false;
  NazivKreditor.Enabled := false;

  NosilecId := 0;
  edNosilec.Text := '';
  NazivNosilec.Text := '';
  edNosilec.Enabled := false;
  NazivNosilec.Enabled := false;

  OsebaId := 0;
  edOseba.Text := '';
  NazivOseba.Text := '';
  edOseba.Enabled := false;
  NazivOseba.Enabled := false;

  CenikId := 0;
  edCenik.Text := '';
  NazivCenik.Text := '';
  edCenik.Enabled := false;
  NazivCenik.Enabled := false;

  VrstaStorId := 0;
  DStoritevId := 0;
  edDStoritev.Text := '';
  NazivDStoritev.Text := '';
  edDStoritev.Enabled := false;
  NazivDStoritev.Enabled := false;


  if SatusRezTabela_prm then begin

    cbStatus.Items.Clear;

    for I:=1 to Length(CrkeStatusa) do
      cbStatus.Items.Add(dmRecpGlob.OpisStatusRezervacije(2, copy(CrkeStatusa,I,1)));
    cbStatus.Items.Add('Vse');

  end
  else if Recepcija_prm='LARIX' then begin
    cbStatus.Items.Strings[2] := 'Avans';
    cbStatus.Items.Strings[3] := 'Seminar';
    cbStatus.Items.Strings[4] := 'Informativna';
    cbStatus.Items.Strings[5] := 'Ponudba';
    cbStatus.Items.Strings[6] := 'Opcija';
    cbStatus.Items.Add('Vse');
  end
  else if (Recepcija_prm='PALACE') AND Prevedi_prm then begin
    cbStatus.Items.Strings[5] := 'Sprejeta ponudba';
    if Prevedi_prm then begin
      cbStatus.Items.Strings[0] := 'Nepotvrđena';
      cbStatus.Items.Strings[1] := 'Potvrđena';
      cbStatus.Items.Strings[2] := 'Ugovorena';
      cbStatus.Items.Strings[4] := 'Ponuda';
      cbStatus.Items.Strings[5] := 'Prejeta ponuda';
    end;
  end
  else if (Recepcija_prm='BLED_GHT') OR (Recepcija_prm='KRKA_ZDR') OR (Recepcija_prm='HIT') OR (Recepcija_prm='PALACE') then begin

    cbStatus.Items.Clear;

    for I:=1 to Length(CrkeStatusa) do
      cbStatus.Items.Add(dmRecpGlob.OpisStatusRezervacije(2, copy(CrkeStatusa,I,1)));
    cbStatus.Items.Add('Vse');

  end
  else if Recepcija_prm='TERME_MB' then begin
    cbStatus.Items.Delete(4);
    cbStatus.Items.Delete(4);
  end
  else if Prevedi_prm then begin
    cbStatus.Items.Strings[0] := 'Nepotvrđena';
    cbStatus.Items.Strings[1] := 'Potvrđena';
    cbStatus.Items.Strings[2] := 'Ugovorena';
    cbStatus.Items.Strings[4] := 'Ponuda';
  end;

  FStatus := cbStatus.Items.Count -1;
  cbStatus.ItemIndex := FStatus;

  Vrsta:=2; // marjan za inicializacijo 2 = datum

  btnWord.Visible := Recepcija_prm <> 'BLED_GHT';
  btnMail.Visible := Recepcija_prm <> 'BLED_GHT';

end;

function TfrmRezervacije.IzbiraPogojev(Vrsta:Integer;SpremembaStatusa:boolean) : Boolean;
Begin
  FVrsta := Vrsta;

// marjan novo    marjan 28.06.2018
if dmGlaveRezervacij.TekociStatus='' then Begin
   FStatus := cbStatus.Items.Count;
   cbStatus.ItemIndex := FStatus-1;
End;

  {FStatus := Pos(dmGlaveRezervacij.TekociStatus,CrkeStatusa);}
  cbStatus.Enabled := SpremembaStatusa;

  Result := true;

  if Result then
    begin
      FObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
      dmGlaveRezervacij.TekociObrat := FObrat;
      FStatus := cbStatus.ItemIndex;

      with dmGlaveRezervacij,cbStatus do
        if ItemIndex=Items.Count-1 then { vsi }
          TekociStatus := ''
        else
          TekociStatus := CrkeStatusa[ItemIndex+1];

      FVsi := cbVsi.Checked;
      FPogodb := cbPogodb.Checked;
      FStorno := cbStorno.Checked;
      FSamoStorno := cbSamoStorno.Checked;
      FVsiObrati := cbVsiObrati.Checked;

      if Fvrsta=7 then begin
        FRefRezOd := Trim(edRezervacijaOd.Text);
        FRefRezDo := Trim(edRezervacijaDo.Text);
      end
      else if Fvrsta=8 then begin
        FRCGOd := StrToIntDef(Trim(edRezervacijaOd.Text),0);
        FRCGDo := StrToIntDef(Trim(edRezervacijaDo.Text),0);
      end
      else begin
        FRezOd := StrToIntDef(Trim(edRezervacijaOd.Text),0);
        FRezDo := StrToIntDef(Trim(edRezervacijaDo.Text),0);
        if (FRezDo=0) AND (Recepcija_prm='BLED_GHT') then begin
          FRezDo := FRezOd;
          edRezervacijaDo.Text := IntToStr(FRezDo);
        end
        else if (FRezDo<>0) AND (FRezDo < FRezOd) then begin
          FRezDo := FRezOd;
          edRezervacijaDo.Text := IntToStr(FRezDo);
        end;
      end;
      FNaziv := Trim(edNaziv.Text);

      if (FVrsta=0) AND (FNaziv='') AND FVsi then begin
        cbVsi.Checked := false;
        FVsi := cbVsi.Checked;
      end;

    end;

End;


function TfrmRezervacije.Povprasaj(Vrsta:Integer):Boolean;
{ Vrsta: 0 - po nazivu, 1 - po stevilki, 2 - po datumu }
var
  Stavek, Pogoj,Sort : string;
begin
// marjan - tukaj se nastavijo pogoji za grid/prikaz
  Result := frmRezervacije.IzbiraPogojev(Vrsta,SpremembaStatusa);
  if not Result then Exit;

  frmRezervacije.NapraviSQL(Pogoj,Sort);
  with dmGlaveRezervacij do
    begin
      Stavek := sqlRez_osnova.SQL.Text + ' WHERE ';
      sqlGlaveRezervacij.SQL.Text := KonvertSQL.Prevedi_SQL( Stavek + Pogoj+Sort);
      sqlGlaveRezervacij.Open;
    end;
  PoazurirajOpcijePrikaza;
  dmDolocila.tblDolocila.Filtered := not frmRezervacije.Storno;
end;

procedure TfrmRezervacije.VnosRezervacij(Obrat:Integer;LahkoSpreminjaObrat,LahkoSpreminjaStatus:Boolean;Vrsta:Integer);
{ Obrat:   Defolt obrat
  LahkoSpreminjaObrat: False=> obrat je zafiksiran }
begin
   SpremembaStatusa := LahkoSpreminjaStatus;
   dmGlaveRezervacij.IzPogodbe := false;

   frmRezervacije.Obrat := Obrat;
  //marjan za inicializacijo
   edRezervacijaOd.Text := IntToStr(FRezOd);
   edRezervacijaDo.Text := IntToStr(FRezDo);

   InitFocus := true;
end;

procedure TfrmRezervacije.btnNoviClick(Sender: TObject);
begin
  if not btnNovi.Enabled then Exit;

  with dmGlaveRezervacij do begin
    if TekociStatus <> 'Z' then
      TekociStatus := '';
  end;

  Hide;
  PripraviBMformo(dlgRezervacije);
  if dlgRezervacije.Dodajanje then begin
    Show;
    if not UporabiSQL then
      dmGlaveRezervacij.tblGlaveRezervacij.Refresh
    else
      dmGlaveRezervacij.RefreshSQL;
  end
  else
    Show;

end;

procedure TfrmRezervacije.btnNovoDolociloClick(Sender: TObject);
var
  ok : boolean;
begin
  if not btnNovoDolocilo.Enabled then Exit;

  Hide;
  PripraviBMformo(dlgDolocila);

  if BlokadaHitraRez_prm then
    ok := dlgRezervacije.Dodajanje
  else
    ok := dlgDolocila.HitraRezervacija;

  Show;
  if ok then
    if not UporabiSQL then
      dmGlaveRezervacij.tblGlaveRezervacij.Refresh
    else
      dmGlaveRezervacij.RefreshSQLDol;

end;

procedure TfrmRezervacije.btnSpreminjanjeClick(Sender: TObject);
begin
  dmDolocila.OpombaJePolna := false;
  if not btnSpreminjanje.Enabled then Exit;

  if UporabiSQL and not dmGlaveRezervacij.SinhronizirajTabelo(dmGlaveRezervacij.sqlGlaveRezervacijREZERVACIJA_ID.AsInteger) then Exit;

  PripraviBMformo(dlgRezervacije);

  Hide;
  dlgRezervacije.Spreminjanje;
  Show;
  if not UporabiSQL then
    dmGlaveRezervacij.tblGlaveRezervacij.Refresh
  else
    dmGlaveRezervacij.RefreshSQL;
end;

procedure TfrmRezervacije.btnSpreminjanjeDolocilaClick(Sender: TObject);
begin
  dmDolocila.OpombaJePolna := false;
  if not btnSpreminjanjeDolocila.Enabled then Exit;
  if UporabiSQL and
     not dmDolocila.SinhronizirajTabelo(dmGlaveRezervacij.sqlGlaveRezervacijREZERVACIJA_ID.AsInteger,dmGlaveRezervacij.sqlGlaveRezervacijDOLOCILO_ID.AsInteger) then
        Exit;
  PripraviBMformo(dlgDolocila);
  if dmDolocila.DolociloJeStornirano OR (not AppGlob.PrivilegijGlob_S_OK) OR (not dmGlaveRezervacij.Privilegij_LastnikRez) then
    dlgDolocila.Vpogled
  else begin
    Hide;
    dlgDolocila.Spreminjanje;
    Show;
  end;
  if not UporabiSQL then
    dmGlaveRezervacij.tblGlaveRezervacij.Refresh
  else
    dmGlaveRezervacij.RefreshSQLDol;
end;

procedure TfrmRezervacije.OdpriWordMeni(Sender: TObject; JeEmail: Boolean);
var
  Btn: TBitBtn;
begin
  Btn := Sender as TBitBtn;
  if not Btn.Enabled then Exit;
  if UporabiSQL and
     not dmDolocila.SinhronizirajTabelo(dmGlaveRezervacij.sqlGlaveRezervacijREZERVACIJA_ID.AsInteger, dmGlaveRezervacij.sqlGlaveRezervacijDOLOCILO_ID.AsInteger) then
    Exit;

  Seznam := False;
  E_mail := JeEmail;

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

  if (frmMenuRezvSV <> nil) and frmMenuRezvSV.Visible then
    popWord.Popup(frmMenuRezvSV.Left + frmMenuRezvSV.catMenuItems.Width + frmRezervacije.Left + Btn.Left + 10, frmMenuRezvSV.Top + frmRezervacije.Top + grd.Top + 55)
  else
    popWord.Popup(frmRezervacije.Left + Btn.Left + 10, frmRezervacije.Top + grd.Top + 20);
end;

procedure TfrmRezervacije.btnWordClick(Sender: TObject);
begin
  OdpriWordMeni(Sender, False);
end;

procedure TfrmRezervacije.btnMailClick(Sender: TObject);
begin
  OdpriWordMeni(Sender, True);
end;

procedure TfrmRezervacije.btnSobeClick(Sender: TObject);
var
  UstvarjenTukaj: Boolean;
begin
  if UporabiSQL and
     not dmDolocila.SinhronizirajTabelo(dmGlaveRezervacij.sqlGlaveRezervacijREZERVACIJA_ID.AsInteger,dmGlaveRezervacij.sqlGlaveRezervacijDOLOCILO_ID.AsInteger) then
        Exit;

  UstvarjenTukaj := frmRoomingRez = nil;
  try
    if UstvarjenTukaj then begin
      frmRoomingRez:=TfrmRoomingRez.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmRoomingRez');
      Prevedi_formo(14, frmRoomingRez);
    end;

    if frmRezervacije.Vrsta=2 then
      frmRoomingRez.PostaviRooming(dmDolocila.tblDolocilaOBRAT_ID.AsInteger, frmRezervacije.DatumOd, frmRezervacije.DatumDo)
    else
      frmRoomingRez.PostaviRooming(dmDolocila.tblDolocilaOBRAT_ID.AsInteger, Date, Date+4);

  finally
    if UstvarjenTukaj then begin
      frmRoomingRez.Free;
      frmRoomingRez:=Nil;
    end;
  end;
end;

procedure TfrmRezervacije.btnBrisanjeClick(Sender: TObject);
var
  Tekst : string;

  function AkontacijaRezervacije(Rez : LongInt) : boolean;
  begin
    Result := false;
    try
      dmSQL.Query('select SUM(DEVIZNI_ZNESEK) ZN from RACUNI_PLACILA where REZERVACIJA_ID='+IntToStr(Rez), 'dbRecepc');
      if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('ZN').AsFloat<>0) then
        Result := true;
    except
      on E: Exception do begin
        SplosnaNapaka('Napaka pri preverjanju akontacije: ' + E.Message);
        Abort;
      end;
    end;
  end;


begin
  if not btnBrisanje.Enabled then Exit;
  if UporabiSQL and not dmGlaveRezervacij.SinhronizirajTabelo(dmGlaveRezervacij.sqlGlaveRezervacijREZERVACIJA_ID.AsInteger) then Exit;

  if AkontacijaRezervacije(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger) then begin
    if Prevedi_prm then
      SplosnaNapaka('Rezervacija je potvrđena sa avansom. Storniranje nije dozvoljeno!')
    else
      SplosnaNapaka('Rezervacija je potrjena z avansom. Storniranje ni dovoljeno!');
    Exit;
  end;

  if Prevedi_prm then
    Tekst := 'Potvrdi brisanje čitave rezervacije'
  else
    Tekst := 'Brisanje celotne rezervacije ?';
  if MessageDlg(PrevedenTekst(Tekst), mtConfirmation, [mbYes, mbNo], 0) = mrYes then
  begin

    with dmGlaveRezervacij do begin
      if Prevedi_prm then
        Tekst := 'Potvrdi brisanje čitave rezervacije'
      else
        Tekst := 'Ali resnično brišem celotno rezervacijo ?';
      SplosnoBrisanje(tblGlaveRezervacij,Tekst);
    end;
    if not UporabiSQL then
      dmGlaveRezervacij.tblGlaveRezervacij.Refresh
    else
      dmGlaveRezervacij.RefreshSQL;
  end;
end;

procedure TfrmRezervacije.btnStornoClick(Sender: TObject);
var
  Tekst : string;
  R_id_prehod : integer;
begin
  if not btnStorno.Enabled then Exit;
  if Prevedi_prm then
    Tekst := 'Storno odredbe rezervacije ?'
  else
    Tekst := 'Storniram izbrano določilo ?';
  if MessageDlg(PrevedenTekst(Tekst), mtConfirmation, [mbYes, mbNo], 0) <> mrYes then Exit;
  if UporabiSQL and
     not dmDolocila.SinhronizirajTabelo(dmGlaveRezervacij.sqlGlaveRezervacijREZERVACIJA_ID.AsInteger,dmGlaveRezervacij.sqlGlaveRezervacijDOLOCILO_ID.AsInteger) then
        Exit;

  dmDolocila.StorniranjeDolocila(R_id_prehod);
  if not UporabiSQL then
    dmGlaveRezervacij.tblGlaveRezervacij.Refresh
  else
    dmGlaveRezervacij.RefreshSQLDol;

  if R_id_prehod<>0 then begin
    with dmGlaveRezervacij,dmDolocila do begin

      AktivnaRezerv := R_id_prehod;
      tblGlaveRezervacij.Close;
      tblGlaveRezervacij.Open;

      if tblGlaveRezervacijREZERVACIJA_ID.AsInteger=R_id_prehod then begin
        Hide;
        dlgRezervacije.Spreminjanje;
        Show;
        if not UporabiSQL then
          dmGlaveRezervacij.tblGlaveRezervacij.Refresh
        else
          dmGlaveRezervacij.RefreshSQL;
      end;
    end;
  end;
end;

procedure TfrmRezervacije.PoazurirajGumbe;

  function PrivilegijOK : boolean;
  begin
    Result := not Prioriteta_prm;

    if (not Result) AND (AppGlob.Privilegiji <> '') then
      Result := (AppGlob.Privilegiji[1] = 'X');{ OR
                (AppGlob.Privilegiji[1] = 'L');}
  end;

  function Privilegij_S_OK : boolean;
  begin
    Result := not Prioriteta_prm;

    if (not Result) AND (AppGlob.Privilegiji <> '') then
      Result := (AppGlob.Privilegiji[1] <> 'S');
  end;

  function Privilegij_XX_OK : boolean;
  begin
    Result := false;

    if AppGlob.Privilegiji <> '' then
      Result := copy(AppGlob.Privilegiji,1,2) = 'XX';
  end;

begin
  if (dmGlaveRezervacij.JeNapotnica) AND (Recepcija_prm='DOBRANA') then begin
    btnNovi.Enabled := PrivilegijOK;
    btnNovoDolocilo.Enabled := PrivilegijOK;
    btnSpreminjanje.Enabled := PrivilegijOK;
    btnSpreminjanjeDolocila.Enabled := PrivilegijOK;
    btnBrisanje.Enabled := PrivilegijOK;
    btnStorno.Enabled := PrivilegijOK;
    btnKopiranje.Enabled := PrivilegijOK;
  end
  else begin
    btnNovi.Enabled := Privilegij_S_OK and AppGlob.PrivilegijGlob_S_krka_OK;
    btnNovoDolocilo.Enabled := Privilegij_S_OK and AppGlob.PrivilegijGlob_S_krka_OK;
    btnSpreminjanje.Enabled := Privilegij_S_OK;// and (AppGlob.PrivilegijGlob_S_OK OR (Recepcija_prm='KRKA_ZDR'));
    btnSpreminjanjeDolocila.Enabled := Privilegij_S_OK and AppGlob.PrivilegijGlob_S_OK;
    btnBrisanje.Enabled := Privilegij_XX_OK;
    btnStorno.Enabled := PrivilegijOK and AppGlob.PrivilegijGlob_S_OK;
    btnKopiranje.Enabled := Privilegij_S_OK and AppGlob.PrivilegijGlob_S_krka_OK;
    btnSobe.enabled := AppGlob.PrivilegijGlob_S_OK {AND dmGlaveRezervacij.Privilegij_LastnikRez};

    if btnSpreminjanje.Enabled then begin
      with dmGlaveRezervacij do
        btnSpreminjanje.Enabled := not (sqlGlaveRezervacij.EOF and sqlGlaveRezervacij.BOF);//  (tblGlaveRezervacij.EOF or tblGlaveRezervacij.EOF);
      btnBrisanje.Enabled := btnSpreminjanje.Enabled AND Privilegij_XX_OK;
      btnWord.Enabled := btnSpreminjanje.Enabled;
      btnMail.Enabled := btnSpreminjanje.Enabled;
      btnSpreminjanjeDolocila.Enabled := btnSpreminjanje.Enabled;
      btnStorno.Enabled := btnSpreminjanje.Enabled and
                           (not dmGlaveRezervacij.DolociloJeStorniranoSQL) and PrivilegijOK and AppGlob.PrivilegijGlob_S_OK AND dmGlaveRezervacij.Privilegij_LastnikRezSQL;
      btnKopiranje.Enabled := btnSpreminjanje.Enabled;
    end;
  end;
  btnPZopomba.Enabled := dmGlaveRezervacij.sqlGlaveRezervacijJeCRM.AsInteger=1;
end;

procedure TfrmRezervacije.FormKeyDown(Sender: TObject; var Key: Word;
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
      btnNoviClick(Sender);
      Key := 0;
    end;
  VK_RETURN:
    if grd.IsFocused then begin
      Key := 0;
      if btnSpreminjanje.Enabled then
        btnSpreminjanjeClick(Sender)
      else
        btnNoviClick(Sender);
    end;
  VK_F7 : btnStevilkaClick(Sender);
  VK_F8 : btnNazivClick(Sender);
  VK_F9 : btnF9Click(Sender);
  VK_F10 : btnF10Click(Sender);
  VK_F11 : btnF11Click(Sender);

  83 {S} : if ssAlt in Shift then
             btnWordSeznamClick(Sender);
  87 {W} : if ssAlt in Shift then begin
             ActiveControl:=btnWord;
             btnWordClick(btnWord);
           end;
  end;
end;

procedure TfrmRezervacije.FormKeyPress(Sender: TObject; var Key: Char);
begin
  {Exit;}
  if (not grd.IsFocused) AND frmRezervacije.Visible then begin

    if Key = #13 then begin                        { if it's an enter key }
      Key := #0;                                   { eat enter key }
      Perform(WM_NEXTDLGCTL, 0, 0);                { move to next control }
    end;

  end;

end;

procedure TfrmRezervacije.FormShow(Sender: TObject);

  procedure OsveziDestinacijeObrat;
  var
    i : integer;
  begin
    for i := 0 to cbDestinacije.Properties.Items.Count - 1 do
      cbDestinacije.States[i] := cbsUnchecked;

    cbDestinacijePropertiesEditValueChanged(Self);
    cbObrat.ItemIndex := PozicijaObrata(FObrat);
  end;

begin
  fldSearch.Text := '';
  dmGlaveRezervacij.dsGlaveRezervacijSQL.OnDataChange := dsDataChange;
  PoazurirajOpcijePrikaza;
  PoazurirajGumbe;
  FSort := -1;
  FRezDo := 0;
  btnIzbiraKljucaClick(Self);
  cbObrat.ItemIndex := PozicijaObrata(FObrat);
  if cbObrat.ItemIndex=-1 then OsveziDestinacijeObrat;
  cbStatus.ItemIndex := Fstatus;
  cbVsi.Checked := FVsi;
  cbPogodb.Checked := FPogodb;
  cbStorno.Checked := FStorno;
  cbSamoStorno.Checked := FSamoStorno;
  cbVsiObrati.Checked := FVsiObrati;


  edDatumOd.date := FDatumOd;
  edDatumDo.date := FDatumDo;
  edNaziv.Text := FNaziv;
  UpostevajVrsto;
  if (not InitFocus) AND grd.CanFocus then grd.SetFocus;
  InitFocus := false;

  btnRCG.Enabled := Glob_CallCenter;
end;

procedure TfrmRezervacije.PoazurirajOpcijePrikaza;

  procedure PostaviVidnostObrata;
  var
    I : integer;
    FieldName : string;
  begin
    for I := 0 to grid.ColumnCount - 1 do begin
      FieldName := grid.Columns[I].DataBinding.FieldName;
      if FieldName = 'Obrat' then
        grid.Columns[I].Visible := frmRezervacije.VsiObrati
      else if FieldName = 'CRMstatus' then begin
        if (not SAVA_Tocka_prm) and (Recepcija_prm <> 'DELFIN') then
          grid.Columns[I].Visible := False;
      end
      else if FieldName = 'TUJA_SIFRA' then begin
        if (not ShowTujaSifraRez_prm) and (Recepcija_prm <> 'DELFIN') then
          grid.Columns[I].Visible := False;
      end
      else if FieldName = 'PROMO_KODA' then begin
        if (not PromoKoda_prm) and (Recepcija_prm <> 'DELFIN') then
          grid.Columns[I].Visible := False;
      end
      else if FieldName = 'POMEMBNOST' then begin
        if Recepcija_prm <> 'KRKA_ZDR' then
          grid.Columns[I].Visible := False;
      end
      else if FieldName = 'RCG_ID' then begin
        if (not RCG_prm) and (Recepcija_prm <> 'DELFIN') then
          grid.Columns[I].Visible := False;
      end;
    end;
  end;


begin
  with dmGlaveRezervacij do
    begin
      cbUpostevajOpcijo.Checked := UpostevajOpcijo;
      ZascitiDatume;
      PostaviVidnostObrata;

      if dmGlaveRezervacij.JeNapotnica then
      begin

        btnWordSeznam.Enabled := true;

        if Recepcija_prm <> 'DELFIN' then begin
          gridStat_Rez.Width := 40;
          gridStat_Rez.DataBinding.FieldName := 'NAS_ZNAK';
          gridStat_Rez.Caption := 'Št.nap.';
        end;
      end
      else begin
        btnWordSeznam.Enabled := Recepcija_prm='DELFIN';
        if Recepcija_prm <> 'DELFIN' then begin
          gridStat_Rez.Width := 40;
          gridStat_Rez.DataBinding.FieldName := 'Stat_Rez';
          gridStat_Rez.Caption := PrevedenTekst('Status');
        end;
      end;
    end;
end;

procedure TfrmRezervacije.ZascitiDatume;
begin
  with dmGlaveRezervacij do
    begin
// marjan 20.06.2018
//      edDatumOd.Enabled := UpostevajOpcijo;
//      edDatumDo.Enabled := UpostevajOpcijo;
      if not UpostevajOpcijo then
        begin
// marjan 20.06.2018
//          if ActiveControl = edDatumOd then
//            ActiveControl := grd
//          else if ActiveControl = edDatumDo then
//            ActiveControl := grd;
        end;
    end;
end;

procedure TfrmRezervacije.gridCustomDrawCell(Sender: TcxCustomGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
  var ADone: Boolean);
begin
  if SAVA_Tocka_prm AND (dmGlaveRezervacij.sqlGlaveRezervacijJeCRM.AsInteger=1) then begin
    with Sender as TcxGridDBTableView do
    begin
        Canvas.Font.Color:= clGreen;
      Canvas.Font.Style := [fsBold];
    end;
  end
  else if (Recepcija_prm='HIT') and (dmGlaveRezervacij.sqlGlaveRezervacijOSEBA_ID_R.AsInteger = 9998) and
          (dmGlaveRezervacij.sqlGlaveRezervacijOPOMBA.AsString<>'') and (dmGlaveRezervacij.sqlGlaveRezervacijAKONTACIJA.AsInteger<>1) then begin
    with Sender as TcxGridDBTableView do
    begin
        Canvas.Font.Color:= clGreen;
      Canvas.Font.Style := [fsBold];
    end;
  end
  else if dmGlaveRezervacij.sqlGlaveRezervacijSTATUS.AsString='S' then begin
    with Sender as TcxGridDBTableView do
    begin
      if Recepcija_prm='DOBRNA' then
        Canvas.Font.Color:= clRed
      else
        Canvas.Font.Color:= clSilver;
    end;
  end
  else if (dmGlaveRezervacij.sqlGlaveRezervacijSTATUS_R.AsString='W') OR
          (dmGlaveRezervacij.sqlGlaveRezervacijSTATUS_R.AsString='X') OR
          (dmGlaveRezervacij.sqlGlaveRezervacijSTATUS_R.AsString='L') OR
          (dmGlaveRezervacij.sqlGlaveRezervacijSTATUS_R.AsString='Y') then
  begin
    with Sender as TcxGridDBTableView do
    begin
      Canvas.Font.Color:= clSilver;
      Canvas.Font.Style := [fsBold];
    end;
  end;

end;

procedure TfrmRezervacije.gridDblClick(Sender: TObject);
begin

  with dmGlaveRezervacij do
    if sqlGlaveRezervacij.EOF and sqlGlaveRezervacij.BOF then
      btnNoviClick(Sender)
    else
      btnSpreminjanjeClick(Sender);
end;

procedure TfrmRezervacije.dsDataChange(Sender: TObject; Field: TField);
begin
  PoazurirajGumbe;
end;

procedure TfrmRezervacije.btnIzbiraKljucaClick(Sender: TObject);
begin
  Inc(FSort);
  if FSort=3 then
    FSort := 0;
  dmGlaveRezervacij.TekociSort := FSort;
  fldSearch.Clear;
 { case FSort of
  0 : lblSort.Caption := 'Rezervacija';
  1 : lblSort.Caption := 'Gost';
  2 : lblSort.Caption := 'Datum';
  end; }
end;

procedure TfrmRezervacije.cbUpostevajOpcijoClick(Sender: TObject);
begin
  Exit;
  with dmGlaveRezervacij,cbUpostevajOpcijo do
    UpostevajOpcijo := Checked;
  ZascitiDatume;
  fldSearch.Clear;
end;

procedure TfrmRezervacije.cbStatusChange(Sender: TObject);
begin
  FStatus := cbStatus.ItemIndex;

  with dmGlaveRezervacij,cbStatus do
    if ItemIndex=Items.Count-1 then { vsi }
      TekociStatus := ''
    else
      TekociStatus := CrkeStatusa[ItemIndex+1];

  if dmGlaveRezervacij.JeNapotnica then begin
//    Label9.Caption :=  PrevedenTekst('- Po datumu prejema');
//    Label13.Caption := PrevedenTekst('- Po datumu izdaje');
    cbStorno.Enabled := true;
    cbVsiObrati.Checked := true;
  end
  else begin
//    Label9.Caption :=  PrevedenTekst('- Po datumu opcije');
//    Label13.Caption := PrevedenTekst('- Po datumu vpisa');
    cbStorno.Enabled := true;
  end;

//  Exit;
//  with dmGlaveRezervacij,cbStatus do
//    if ItemIndex=Items.Count-1 then { vsi }
//      TekociStatus := ''
//    else
//      TekociStatus := CrkeStatusa[ItemIndex+1];
//  fldSearch.Clear;

end;

procedure TfrmRezervacije.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TfrmRezervacije.IzpisiVWord(Vrsta, Dolocilo: Integer; SamoAktivnoDolocilo: Boolean);
var
  Tekst: string;
begin
  if Seznam then begin
    if Prevedi_prm then
      Tekst := 'Potvrdi prenos svih podataka iz liste u Word!'
    else
      Tekst := 'Potrdi izpis vseh podatkov iz seznama v Word!';
    if MessageDlg(PrevedenTekst(Tekst), mtConfirmation, [mbYes, mbNo], 0) = mrYes then
      dmDolocila.IzpisVWord(Vrsta, Dolocilo, True, E_mail);
  end
  else if (not SamoAktivnoDolocilo) or (dmDolocila.tblDolocilaSTATUS.AsString <> 'S') then
    dmDolocila.IzpisVWord(Vrsta, Dolocilo, False, E_mail);
end;

procedure TfrmRezervacije.IzpisiPoloznico(Vrsta: Integer);
var
  Tekst: string;
begin
  if Seznam then begin
    if Prevedi_prm then
      Tekst := 'Potvrdi prenos svih podataka iz liste!'
    else
      Tekst := 'Potrdi izpis vseh podatkov iz seznama!';
    if MessageDlg(PrevedenTekst(Tekst), mtConfirmation, [mbYes, mbNo], 0) = mrYes then
      dmDolocila.IzpisPoloznice(Vrsta, True);
  end
  else
    dmDolocila.IzpisPoloznice(Vrsta, False);
end;

procedure TfrmRezervacije.miObvestiloClick(Sender: TObject);
begin
  IzpisiVWord(1, 0);
end;

procedure TfrmRezervacije.Obvestilorezervacija1Click(Sender: TObject);
begin
  IzpisiVWord(1, 0);
end;

procedure TfrmRezervacije.Obvestilodoloilo1Click(Sender: TObject);
begin
  IzpisiVWord(1, 1, True);
end;

procedure TfrmRezervacije.Obvestilooplailu1Click(Sender: TObject);
begin
  dmDolocila.IzpisVWord(6, 0, False, True);
end;

procedure TfrmRezervacije.Obvestilovsadoloila1Click(Sender: TObject);
begin
  IzpisiVWord(1, 2);
end;

procedure TfrmRezervacije.Ponudba1Click(Sender: TObject);
begin
  IzpisiVWord(4, 0);
end;

// Igor 20.09.2013 >>
procedure TfrmRezervacije.Storno1Click(Sender: TObject);
begin
  IzpisiVWord(5, 0);
end;
// Igor 20.09.2013 <<

procedure TfrmRezervacije.miOpozoriloClick(Sender: TObject);
begin
  IzpisiVWord(2, 0);
end;

procedure TfrmRezervacije.Potrdilo1Click(Sender: TObject);
begin
  IzpisiVWord(3, 0);
end;

procedure TfrmRezervacije.btnWordSeznamClick(Sender: TObject);
begin
  if btnWordSeznam.Enabled then begin
    if (Recepcija_prm = 'DELFIN') then begin
      Seznam := True;
      popWord.Popup(frmRezervacije.Left + btnWord.Left + 10, frmRezervacije.Top + grd.Top + 16);
    end
    else begin
      Seznam := True;
      IzpisiVWord(1, 0);
    end;
  end;
end;

procedure TfrmRezervacije.Polonica1Click(Sender: TObject);
begin
  IzpisiPoloznico(1);
end;

procedure TfrmRezervacije.Polonicaakajoi1Click(Sender: TObject);
begin
  IzpisiPoloznico(2);
end;

procedure TfrmRezervacije.btnStevilkaClick(Sender: TObject);
begin
//  Povprasaj(1);
  FVrsta := 1;
  UpostevajVrsto;
end;

procedure TfrmRezervacije.btnNazivClick(Sender: TObject);
begin
//  Povprasaj(0);
  FVrsta := 0;
  UpostevajVrsto;
end;

procedure TfrmRezervacije.btnF9Click(Sender: TObject);
begin
  FVrsta := 2;
  UpostevajVrsto;
end;

procedure TfrmRezervacije.btnF10Click(Sender: TObject);
begin
  FVrsta := 3;
  UpostevajVrsto;
end;

procedure TfrmRezervacije.btnF11Click(Sender: TObject);
begin
  FVrsta := 4;
  UpostevajVrsto;
end;

procedure TfrmRezervacije.btnF12Click(Sender: TObject);
begin
  FVrsta := 5;
  UpostevajVrsto;
end;

procedure TfrmRezervacije.btnTiskajClick(Sender: TObject);
var
  UstvarjenTukaj: Boolean;
begin
  UstvarjenTukaj := frmIzpisRezervacij = nil;
  try
    if UstvarjenTukaj then begin
      frmIzpisRezervacij:=TfrmIzpisRezervacij.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmIzpisRezervacij');
      Prevedi_formo(14, frmIzpisRezervacij);
    end;

    TiskajRezervacije(0);
  finally
    if UstvarjenTukaj then begin
      frmIzpisRezervacij.Free;
      frmIzpisRezervacij:=Nil;
    end;
  end;
end;

procedure TfrmRezervacije.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  dmGlaveRezervacij.sqlGlaveRezervacij.Close;
end;

procedure TfrmRezervacije.FormDestroy(Sender: TObject);
begin
  FreeAndNil(SeznamObratov_plahta);
  FreeAndNil(SeznamDestinac);
end;


procedure TfrmRezervacije.IzvoziVExcel(PrikaziOpombo: Boolean);
var
  ImeDat, Tekst: string;
begin
  dmGlaveRezervacij.RacunajPromet := True;
  dmGlaveRezervacij.sqlGlaveRezervacijOPOMBA.Visible := PrikaziOpombo;
  try
    try
      if Prevedi_prm then
        Tekst := 'Radnja je završena!'
      else
        Tekst := 'Postopek je zaključen!';

      if IzbiraPoti_prm then begin
        if dmGlaveRezervacij.PodajImeExcel(PotGosti_prm, 'SEZNAM_REZERVACIJ', ImeDat) then begin
          SaveToAscii(dmGlaveRezervacij.sqlGlaveRezervacij, ImeDat, True, True);
          MessageDlg(PrevedenTekst(Tekst), mtWarning, [mbOk], 0);
        end;
      end
      else begin
        SaveToAscii(dmGlaveRezervacij.sqlGlaveRezervacij, PotGosti_prm + 'SEZNAM_REZERVACIJ.CSV', True, True);
        MessageDlg(PrevedenTekst(Tekst), mtWarning, [mbOk], 0);
      end;
    except
      on E: Exception do
        SplosnaNapaka(E.Message);
    end;
  finally
    dmGlaveRezervacij.RacunajPromet := False;
  end;
end;

procedure TfrmRezervacije.btnExcel2Click(Sender: TObject);
begin
  IzvoziVExcel(True);
end;

procedure TfrmRezervacije.btnExcel1Click(Sender: TObject);
begin
  IzvoziVExcel(False);
end;

procedure TfrmRezervacije.btnF13Click(Sender: TObject);
begin
  if (ActiveControl<>edKreditor) AND (ActiveControl<>edTipG) AND (ActiveControl<>edTipP) AND
     (ActiveControl<>edProdKanal) AND (ActiveControl<>edDrzava) AND (ActiveControl<>edRegija) AND (ActiveControl<>edOseba) AND (ActiveControl<>edCenik) then begin
    FVrsta := 6;
    UpostevajVrsto;
  end;
end;

procedure TfrmRezervacije.btnF4Click(Sender: TObject);
begin
  FVrsta := 8;
  UpostevajVrsto;
end;

procedure TfrmRezervacije.btnF5Click(Sender: TObject);
begin
  FVrsta := 7;
  UpostevajVrsto;
end;

procedure TfrmRezervacije.btnF7Click(Sender: TObject);
begin
  FVrsta := 1;
  UpostevajVrsto;
end;

procedure TfrmRezervacije.btnF8Click(Sender: TObject);
begin
  FVrsta := 0;
  UpostevajVrsto;
end;

procedure TfrmRezervacije.btnKopiranjeClick(Sender: TObject);

  procedure KopirajGlavoRezervacije;
  var
    g:Tguid;
    koda:string;
    Rez_id_org : integer;
    JeInfo, pozor : boolean;
    Tekst : string;
  begin
    Rez_id_org := dmGlaveRezervacij.tblGlaveRezervacij['REZERVACIJA_ID'];
    dmGlaveRezervacij.AktivnaRezerv := dmAIRezervacije.NovaSifra('REZERVACIJA_ID');
    JeInfo := false;

    g := Tguid.Empty;
    koda:=g.NewGuid.ToString;
    Koda:=koda.Replace('-','');
    Koda:=koda.Replace('{','');
    Koda:=koda.Replace('}','');

    if (Recepcija_prm='BLED_GHT') and (dmGlaveRezervacij.tblGlaveRezervacij['STATUS']='I') then begin
      dmsql.exec('INSERT INTO REZERVACIJA '+
                    '( REZERVACIJA_ID, OBRAT_ID, STATUS, DAT_REZERVACIJA, DAT_OPCIJA, PARTNER_ID, POGODBA_ID, '+
                    '  NAZIV_OSEBA, NAS_ULICA, POSTA_ID, NAS_POSTA, SPOL, OPOMBA, NAC_OBRAC_PRO, '+
                    '  ZNE_PROVIZIJA1, ZNE_PROVIZIJA2, DATUM_UPDATE, TEL, FAX, EMAIL, ZZZS_ZDRAV, STAT_ZDRAV, '+
                    '  OPIS_ZDRAV, PARTICIPAC, STEVILO_DNI, DEL_FAKT_1, DEL_FAKT_2, DEL_FAKT_3, KONC_FAKT, DRZAVA_ID, '+
                    '  DOKUMENT, PLACILO_ID, NAS_ZNAK, PROC_AVANS, DAVCNASTEVILKA, DAT_ZDRAVNIK, '+
                    '  OSEBA_ID, NOSILEC_ID, AGENT_ID, '+
                    '  ZNES_AVANS, NAR_PARTNER_ID, BARVA, PODATKI, AMBULANTA, RGUID ) '+
                    '( select '+IntToStr(dmGlaveRezervacij.AktivnaRezerv)+', OBRAT_ID, '''+DefStatusRez_prm+''', '+FormatSQLDate(Date)+', DAT_OPCIJA, PARTNER_ID, POGODBA_ID, '+
                    '  NAZIV_OSEBA, NAS_ULICA, POSTA_ID, NAS_POSTA, SPOL, OPOMBA, NAC_OBRAC_PRO, '+
                    '  ZNE_PROVIZIJA1, ZNE_PROVIZIJA2, DATUM_UPDATE, TEL, FAX, EMAIL, ZZZS_ZDRAV, STAT_ZDRAV, '+
                    '  OPIS_ZDRAV, PARTICIPAC, STEVILO_DNI, DEL_FAKT_1, DEL_FAKT_2, DEL_FAKT_3, KONC_FAKT, DRZAVA_ID, '+
                    '  DOKUMENT, PLACILO_ID, NAS_ZNAK, PROC_AVANS, DAVCNASTEVILKA, DAT_ZDRAVNIK, '+
                       IntToStr(AppGlob.Uporabnik)+', case when OSEBA_ID=NOSILEC_ID then '+IntToStr(AppGlob.Uporabnik)+' else NOSILEC_ID end, '+IntToStr(AppGlob.Uporabnik)+', '+
                    '  ZNES_AVANS, NAR_PARTNER_ID, BARVA, PODATKI, AMBULANTA '+ ',' + '''' + Koda +  '''' +
                    '  from REZERVACIJA '+
                    '  where REZERVACIJA_ID = '+IntToStr(Rez_id_org)+ ')', 'dbRecepc');
      JeInfo := true;
    end

    else
      dmsql.exec('INSERT INTO REZERVACIJA '+
                    '( REZERVACIJA_ID, OBRAT_ID, STATUS, DAT_REZERVACIJA, DAT_OPCIJA, PARTNER_ID, POGODBA_ID, '+
                    '  NAZIV_OSEBA, NAS_ULICA, POSTA_ID, NAS_POSTA, SPOL, OPOMBA, NAC_OBRAC_PRO, '+
                    '  ZNE_PROVIZIJA1, ZNE_PROVIZIJA2, DATUM_UPDATE, TEL, FAX, EMAIL, ZZZS_ZDRAV, STAT_ZDRAV, '+
                    '  OPIS_ZDRAV, PARTICIPAC, STEVILO_DNI, DEL_FAKT_1, DEL_FAKT_2, DEL_FAKT_3, KONC_FAKT, DRZAVA_ID, '+
                    '  DOKUMENT, PLACILO_ID, NAS_ZNAK, PROC_AVANS, DAVCNASTEVILKA, DAT_ZDRAVNIK, '+
                    '  OSEBA_ID, NOSILEC_ID, AGENT_ID, '+
                    '  ZNES_AVANS, NAR_PARTNER_ID, BARVA, PODATKI, AMBULANTA, RGUID ) '+
                    '( select '+IntToStr(dmGlaveRezervacij.AktivnaRezerv)+', OBRAT_ID, STATUS, '+FormatSQLDate(Date)+', DAT_OPCIJA, PARTNER_ID, POGODBA_ID, '+
                    '  NAZIV_OSEBA, NAS_ULICA, POSTA_ID, NAS_POSTA, SPOL, OPOMBA, NAC_OBRAC_PRO, '+
                    '  ZNE_PROVIZIJA1, ZNE_PROVIZIJA2, DATUM_UPDATE, TEL, FAX, EMAIL, ZZZS_ZDRAV, STAT_ZDRAV, '+
                    '  OPIS_ZDRAV, PARTICIPAC, STEVILO_DNI, DEL_FAKT_1, DEL_FAKT_2, DEL_FAKT_3, KONC_FAKT, DRZAVA_ID, '+
                    '  DOKUMENT, PLACILO_ID, NAS_ZNAK, PROC_AVANS, DAVCNASTEVILKA, DAT_ZDRAVNIK, '+
                       IntToStr(AppGlob.Uporabnik)+', case when OSEBA_ID=NOSILEC_ID then '+IntToStr(AppGlob.Uporabnik)+' else NOSILEC_ID end, '+IntToStr(AppGlob.Uporabnik)+', '+
                    '  ZNES_AVANS, NAR_PARTNER_ID, BARVA, PODATKI, AMBULANTA '+ ',' + '''' + Koda +  '''' +
                    '  from REZERVACIJA '+
                    '  where REZERVACIJA_ID = '+IntToStr(Rez_id_org)+ ')', 'dbRecepc');

    dmSQL.Exec('insert INTO REZERV_POPUSTI (POG_REZ_ID, POPUST_ID, ODSTOTEK, ZNESEK, VALUTA_ID, POZICIJA) '+
                 '(select '+IntToStr(dmGlaveRezervacij.AktivnaRezerv)+', POPUST_ID, ODSTOTEK, ZNESEK, VALUTA_ID, POZICIJA '+
                  ' from REZERV_POPUSTI '+
                 ' where POG_REZ_ID='+IntToStr(Rez_id_org)+')', 'dbRecepc');

    dmGlaveRezervacij.tblGlaveRezervacij.Close;
    dmGlaveRezervacij.tblGlaveRezervacij.Open;

    Tekst := 'KOPIRANJE GLAVE REZERVACIJE - REZ:'+
             IntToStr(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger)+
             ' - '     + dmGlaveRezervacij.tblGlaveRezervacijNAZIV_OSEBA.AsString+
             ' status: '+ dmGlaveRezervacij.tblGlaveRezervacijSTATUS.AsString+
             ' original: '+IntToStr(Rez_id_org);

    dmKronologija.VpisiKronologijo(dmGlaveRezervacij.tblGlaveRezervacijOBRAT_ID.AsInteger,AppGlob.Uporabnik,Now, Tekst);


    if (Recepcija_prm='BLED_GHT') and JeInfo then begin
      if dmPartner.PartnerObstaja(dmGlaveRezervacij.tblGlaveRezervacijPARTNER_ID.AsInteger, pozor) then begin

        dmGlaveRezervacij.tblGlaveRezervacij.Edit;

        dmGlaveRezervacij.tblGlaveRezervacij['NAS_ULICA;POSTA_ID;NAS_POSTA;DRZAVA_ID'] :=
                      dmPartner.wstblPartner['NAS_ULICA;POSTA_ID;NAZIVPOSTA;DRZAVA_ID'];
        if dmGlaveRezervacij.tblGlaveRezervacijTEL.AsString = '' then
          dmGlaveRezervacij.tblGlaveRezervacijTEL.AsString := dmPartner.wstblPartnerTEL.AsString;
        if dmGlaveRezervacij.tblGlaveRezervacijFAX.AsString = '' then
          dmGlaveRezervacij.tblGlaveRezervacijFAX.AsString := dmPartner.wstblPartnerFAX.AsString;
        if dmGlaveRezervacij.tblGlaveRezervacijEMAIL.AsString = '' then
          dmGlaveRezervacij.tblGlaveRezervacijEMAIL.AsString := dmPartner.wstblPartnerEMAIL.AsString;

        dmGlaveRezervacij.tblGlaveRezervacij.Post;
      end;

    end;
  end;

begin
  if not btnKopiranje.Enabled then Exit;
  if UporabiSQL and
     not dmDolocila.SinhronizirajTabelo(dmGlaveRezervacij.sqlGlaveRezervacijREZERVACIJA_ID.AsInteger,dmGlaveRezervacij.sqlGlaveRezervacijDOLOCILO_ID.AsInteger) then
        Exit;

  dmDolocila.ShraniDolociloVBuffer();

  Hide;
  PripraviBMformo(dlgRezervacije);

  KopirajGlavoRezervacije;

  dlgRezervacije.KopirajPogDolocilo;
  Show;

  if not UporabiSQL then
    dmGlaveRezervacij.tblGlaveRezervacij.Refresh
  else
    dmGlaveRezervacij.RefreshSQL;

end;

procedure TfrmRezervacije.cbDestinacChange(Sender: TObject);
begin
  IzbranaDestinac := SifraDestinacIzPozicije(cbDestinac.ItemIndex);
  KreirajSeznamObratov_plahta;
  cbObrat.Items.Assign(SeznamObratov_plahta);

  cbObrat.ItemIndex := 0;
end;

procedure TfrmRezervacije.cbDestinacijePropertiesCloseUp(Sender: TObject);
var
  i: Integer;
  editVal, hint: string;
begin
  hint := '';
  editVal := VarToStr(cbDestinacije.EditValue);
  for i := 0 to Length(editVal) - 1 do
  begin
    if (i < cbDestinacije.Properties.Items.Count) and (editVal.Substring(i, 1) = '1') then
    begin
      if hint <> '' then hint := hint + '; ';
      hint := hint + cbDestinacije.Properties.Items[i].Description;
    end;
  end;
  cbDestinacije.Hint := hint;
end;

procedure TfrmRezervacije.cbDestinacijePropertiesEditValueChanged(
  Sender: TObject);
begin
  KreirajSeznamObratov_plahta;
  cbObrat.Items.Assign(SeznamObratov_plahta);

  cbObrat.ItemIndex := 0;
end;

procedure TfrmRezervacije.cbSamoStornoClick(Sender: TObject);
begin
  if cbSamoStorno.Checked then
    cbStorno.Checked := cbSamoStorno.Checked;
end;

procedure TfrmRezervacije.cbStornoClick(Sender: TObject);
begin
  if not cbStorno.Checked then
    cbSamoStorno.Checked := cbStorno.Checked;
end;

procedure TfrmRezervacije.edCenikKeyDown(Sender: TObject; var Key: Word; Shift:
    TShiftState);
var
  Sif : LongInt;
  Naz : string;
begin
  case Key of
    VK_F2     : if ListaCenikov(Sif,Naz) then begin
                  CenikId := Sif;
                  edCenik.Text := IntToStr(Sif);
                  NazivCenik.Text := Naz;
                end;
    VK_BACK   : begin
                  CenikId := 0;
                  edCenik.Text := '';
                  NazivCenik.Text := '';
                end;
  end;
end;

procedure TfrmRezervacije.edDatumDoExit(Sender: TObject);
var
  Datum : TDateTime;
begin
  try
    Datum := Int(StrToDate(edDatumDo.Text));
    FDatumDo := Datum;
//    PlusDni_prm:=days
  except
    SplosnaNapaka('Napačen datum !');
    ActiveControl := edDatumDo;
  end;
//frmRezervacije.Povprasaj(Fvrsta);
end;

procedure TfrmRezervacije.edDatumOdExit(Sender: TObject);
var
  Datum : TDateTime;
begin
  try
    Datum := edDatumOd.date;
    FDatumOd := Datum;

    if FDatumDo < FDatumOd then begin
      FDatumDo := FDatumOd;
      edDatumDo.date := FDatumDo;
    end;
  except
    SplosnaNapaka('Napačen datum !');
    ActiveControl := edDatumOd;
  end;
// frmRezervacije.Povprasaj(Fvrsta);
end;

procedure TfrmRezervacije.edDrzavaKeyDown(Sender: TObject; var Key: Word;
    Shift: TShiftState);
var
  Sif : LongInt;
  Naz : string;
begin
  case Key of
    VK_F2     : if ListaDrzav(Sif,Naz) then begin
                  Drzava := Sif;
                  edDrzava.Text := IntToStr(Sif);
                  NazivDrzava.Text := Naz;
                end;
    VK_BACK   : begin
                  Drzava := 0;
                  edDrzava.Text := '';
                  NazivDrzava.Text := '';
                end;
  end;

end;

procedure TfrmRezervacije.edDStoritevKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  Vrsta,Stor_ID : LongInt;
  Val_out,Cen_AI : LongInt;
  Cena : Double;
begin
  case Key of
    VK_F2     : if IzberiStoritevCenika(Dodatne,IND_CENIK,FObrat,
                                        VodilnaValuta_prm,0,Date,false,
                                        Vrsta,Stor_ID,Val_out,Cen_AI,Cena) then begin
                  VrstaStorId := Vrsta;
                  DStoritevId := Stor_ID;
                  edDStoritev.Text := IntToStr(Stor_ID);
                  NazivDStoritev.Text := NazivStoritve(Vrsta,Stor_ID);
                end;
    VK_BACK   : begin
                  VrstaStorId := 0;
                  DStoritevId := 0;
                  edDStoritev.Text := '';
                  NazivDStoritev.Text := '';
                end;
  end;
end;

procedure TfrmRezervacije.edKreditorKeyDown(Sender: TObject; var Key: Word;
    Shift: TShiftState);
var
  Sif : LongInt;
  Naz : string;
begin
  case Key of
    VK_F2     : if ListaPartnerjev(Sif,Naz) then begin
                  Kreditor := Sif;
                  edKreditor.Text := IntToStr(Sif);
                  NazivKreditor.Text := Naz;
                end;
    VK_BACK   : begin
                  Kreditor := 0;
                  edKreditor.Text := '';
                  NazivKreditor.Text := '';
                end;
  end;
end;

procedure TfrmRezervacije.edNosilecKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  Sif : LongInt;
  Naz : string;
begin
  case Key of
    VK_F2     : if ListaOsebja(ID_Rezervator_prm{ID_Prodajnik_prm}, Sif,Naz) then begin
                  NosilecId := Sif;
                  edNosilec.Text := IntToStr(Sif);
                  NazivNosilec.Text := Naz;
                end;
    VK_BACK   : begin
                  NosilecId := 0;
                  edNosilec.Text := '';
                  NazivNosilec.Text := '';
                end;
  end;

end;

procedure TfrmRezervacije.edOsebaKeyDown(Sender: TObject; var Key: Word; Shift:
    TShiftState);
var
  Sif : LongInt;
  Naz : string;
begin
  case Key of
    VK_F2     : if ListaOsebja(ID_Rezervator_prm, Sif,Naz) then begin
                  OsebaId := Sif;
                  edOseba.Text := IntToStr(Sif);
                  NazivOseba.Text := Naz;
                end;
    VK_BACK   : begin
                  OsebaId := 0;
                  edOseba.Text := '';
                  NazivOseba.Text := '';
                end;
  end;

end;

procedure TfrmRezervacije.edPogodbaKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  Sif,part  : LongInt;
  Naz : string;
begin
  case Key of
    VK_F2     : if ListaPogodb(0, Sif,part,Naz) then begin
                  Pog_id := Sif;
                  edPogodba.Text := IntToStr(Sif);
                  NazivPogodba.Text := Naz;
                end;
    VK_BACK   : begin
                  Pog_id := 0;
                  edPogodba.Text := '';
                  NazivPogodba.Text := '';
                end;
  end;
end;

procedure TfrmRezervacije.edProdKanalKeyDown(Sender: TObject; var Key: Word;
    Shift: TShiftState);
var
  Sif : LongInt;
  Naz : string;
begin
  case Key of
    VK_F2     : if ListaProdKanalov(0,0,0, Sif,Naz) then begin
                  ProdKanal := Sif;
                  edProdKanal.Text := IntToStr(Sif);
                  NazivProdKanal.Text := Naz;
                end;
    VK_BACK   : begin
                  ProdKanal := 0;
                  edProdKanal.Text := '';
                  NazivProdKanal.Text := '';
                end;
  end;
end;


procedure TfrmRezervacije.edRegijaKeyDown(Sender: TObject; var Key: Word;
    Shift: TShiftState);
var
  Sif : LongInt;
  Naz : string;
begin
  case Key of
    VK_F2     : if ListaRegij(Sif,Naz) then begin
                  Regija := Sif;
                  edRegija.Text := IntToStr(Sif);
                  NazivRegija.Text := Naz;
                end;
    VK_BACK   : begin
                  Regija := 0;
                  edRegija.Text := '';
                  NazivRegija.Text := '';
                end;
  end;
end;

procedure TfrmRezervacije.edTipGKeyDown(Sender: TObject; var Key: Word; Shift:
    TShiftState);
var
  Sif : LongInt;
  Naz : string;
begin
  case Key of
    VK_F2     : if ListaTipovGosta(0,0, Sif,Naz) then begin
                  TipGosta := Sif;
                  edTipG.Text := IntToStr(Sif);
                  NazivTipG.Text := Naz;
                end;
    VK_BACK   : begin
                  TipGosta := 0;
                  edTipG.Text := '';
                  NazivTipG.Text := '';
                end;
  end;
end;

procedure TfrmRezervacije.edTipPKeyDown(Sender: TObject; var Key: Word; Shift:
    TShiftState);
var
  Sif : LongInt;
  Naz : string;
begin
  case Key of
    VK_F2     : if ListaTipovProgramov(0,0, Sif,Naz) then begin
                  TipPrograma := Sif;
                  edTipP.Text := IntToStr(Sif);
                  NazivTipP.Text := Naz;
                end;
    VK_BACK   : begin
                  TipPrograma := 0;
                  edTipP.Text := '';
                  NazivTipP.Text := '';
                end;
  end;
end;

procedure TfrmRezervacije.btnPZopombaClick(Sender: TObject);
var
  UstvarjenTukaj: Boolean;
begin
  if SAVA_Tocka_prm AND (dmGlaveRezervacij.sqlGlaveRezervacijJeCRM.AsInteger=1) then begin
    UstvarjenTukaj := frmOpombeCRMGost = nil;
    try
      if UstvarjenTukaj then begin
         frmOpombeCRMGost:=TfrmOpombeCRMGost.create(self);
         Prevedi_formo(11, frmOpombeCRMGost);
      end;

      frmOpombeCRMGost.PrikaziOpombeCRMGosta(dmGlaveRezervacij.sqlGlaveRezervacijGOST_ID.AsFloat, 1);
    finally
      if UstvarjenTukaj then begin
        frmOpombeCRMGost.Free;
        frmOpombeCRMGost:=Nil;
      end;
    end;
  end;
end;

procedure TfrmRezervacije.btnRCGClick(Sender: TObject);
var
  OK : boolean;
  RCG_id : Integer;
  ROS_id : integer;
  Komunikacija : integer;
  NazivGosta,Telefon,E_mail : string;

  procedure OdpriRezervacijo;
  begin
    RecpGlob.JeIzRCG := true;

    if UporabiSQL and not dmGlaveRezervacij.SinhronizirajTabelo(ROS_id) then Exit;

//    dmDolocila.tblDolocila.Filtered := true;
    if dmDolocila.VsaDolociloSoStornirana(ROS_id) then
      dmDolocila.tblDolocila.Filtered := false;

    PripraviBMformo(dlgRezervacije);

    Hide;
    dlgRezervacije.Spreminjanje;
    Show;
    if not UporabiSQL then
      dmGlaveRezervacij.tblGlaveRezervacij.Refresh
    else
      dmGlaveRezervacij.RefreshSQL;

    RecpGlob.JeIzRCG := false;
  end;

  procedure OdpriSeznam;
  begin
    edRezervacijaOd.Text := IntToStr(RCG_id);
    edRezervacijaDo.Text := IntToStr(0);
    cbVsiObrati.Checked := true;
    btnF4Click(Self);
    grdEnter(Self);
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

    if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('CNT').AsInteger>0) then begin
      Result := true;

      if dmSQL.SQL.FieldByName('STORNO').AsInteger>0 then begin
        cbStorno.Checked := true;
        frmRezervacije.Storno := true;
      end;

      OdpriSeznam;

      if (ROS_id <> 0) AND ObstajaRez_id(ROS_id) then  //AND (dmSQL.SQL.FieldByName('R_ID').AsInteger<>0)
        OdpriRezervacijo;

    end
    else if (ROS_id <> 0) AND ObstajaRez_id(ROS_id) then begin
      Result := true;
      OdpriRezervacijo;
    end
    else
      Result := false;

  end;


begin
  OK := frmRCG_case.ObdelajRCG(RCG_id, ROS_id, Komunikacija, NazivGosta, Telefon, E_mail);

  if OK then begin

    if not ObstajaRez_RCG_id then begin
      RecpGlob.JeIzRCG := true;
      btnNoviClick(Self);
      RecpGlob.JeIzRCG := false;
    end;

  end;
end;

procedure TfrmRezervacije.cpDodatenIzborCollapse(Sender: TObject);
begin
  cpRezervacije.Height := 234;
end;

procedure TfrmRezervacije.cpDodatenIzborExit(Sender: TObject);
begin
//  frmRezervacije.Povprasaj(Fvrsta);
end;

procedure TfrmRezervacije.cpDodatenIzborExpand(Sender: TObject);
begin
  cpRezervacije.Height := 404;
end;

procedure TfrmRezervacije.cpIzborCollapse(Sender: TObject);
begin
  cpIzbor.Expand;
end;

procedure TfrmRezervacije.cpIzborExit(Sender: TObject);
begin
//  frmRezervacije.Povprasaj(Fvrsta);
end;

procedure TfrmRezervacije.cpUrejanjeCollapse(Sender: TObject);
begin
  cpUrejanje.Expand;
end;

procedure TfrmRezervacije.grdEnter(Sender: TObject);
begin
  frmRezervacije.Povprasaj(Fvrsta);
end;

procedure TfrmRezervacije.gridStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  Vrednost,Oseba,Opomba,Akontacija,Status,StatusR : Variant;
begin
  if not Self.Visible then Exit;

  Status := ARecord.Values[gridSTATUS.Index];
  StatusR := ARecord.Values[gridSTATUS_R.Index];

  if(VarIsNull(Status)) then Status := '';
  if(VarIsNull(StatusR)) then StatusR := '';

  if SAVA_Tocka_prm then begin
    Vrednost := ARecord.Values[gridJeCRM.Index];
    if(VarIsNull(Vrednost)) then Vrednost := 0;

    if(Vrednost = 1) then
      AStyle := styleCRMRezervacije;
  end;

  if (Recepcija_prm='HIT') then begin
    Oseba := ARecord.Values[gridOSEBA_ID.Index];
    Opomba := ARecord.Values[gridOPOMBA.Index];
    Akontacija := ARecord.Values[gridAKONTACIJA.Index];

    if(VarIsNull(Oseba) or VarIsNull(Opomba) or VarIsNull(Akontacija)) then begin
      Oseba := 0;
      Opomba := '';
      Akontacija := 1;
    end;

    if(Oseba = 9998) and (Opomba<>'') and (Akontacija<>1) then AStyle := styleAkontacijaRezervacije;
  end;

  if Status='S' then begin
    if Recepcija_prm='DOBRNA' then
      AStyle := styleStornoRezervacijeDOBRNA
    else
      AStyle := styleStornoRezervacije;
  end
  else if (StatusR='W') OR
          (StatusR='X') OR
          (StatusR='L') OR
          (StatusR='Y') then begin
    AStyle := styleStatusWX;
  end;

end;

// import dialogkriterij

procedure TfrmRezervacije.UpostevajVrsto;
begin
  if (FVrsta=3) AND AutoStornoRez_prm then begin
    FDatumOd := Date-PlusDni_prm-1;
    FDatumDo := Date+PlusDni_prm;
    edDatumOd.date := FDatumOd;
    edDatumDo.date := FDatumDo;
  end;

  if (FVrsta=2) AND (FDatumOd < Date) then begin
    FDatumOd := Date;
    edDatumOd.date := FDatumOd;
  end;

  edNaziv.Enabled := FVrsta=0;
  if not edNaziv.Enabled then
     edNaziv.text:='';
  edRezervacijaOd.Enabled := FVrsta in [1,7,8];
  edRezervacijaDo.Enabled := FVrsta in [1,7,8];
  edDatumOd.Enabled := FVrsta in [2,3,4,5,6];
  edDatumDo.Enabled := FVrsta in [2,3,4,5,6];
  Label7.Enabled :=FVrsta in [2,3,4,5,6];

  if FVrsta=0 then edNaziv.Color := clMoneyGreen
              else edNaziv.Color := clWindow;

  if FVrsta in [1,7,8] then edRezervacijaOd.Color := clMoneyGreen
                       else edRezervacijaOd.Color := clWindow;

  if FVrsta in [1,7,8] then edRezervacijaDo.Color := clMoneyGreen
                       else edRezervacijaDo.Color := clWindow;

  if FVrsta in [2,3,4,5,6] then edDatumOd.Color := clMoneyGreen
                           else edDatumOd.Color := clWindow;

  if FVrsta in [2,3,4,5,6] then edDatumDo.Color := clMoneyGreen
                           else edDatumDo.Color := clWindow;


// marjan test begin  F%-F13
  btnF4.Font.Style:=[];
  btnF5.Font.Style:=[];
  btnF7.Font.Style:=[];
  btnF8.Font.Style:=[];
  btnF9.Font.Style:=[];
  btnF10.Font.Style:=[];
  btnF11.Font.Style:=[];
  btnF12.Font.Style:=[];
  btnF13.Font.Style:=[];
  if FVrsta=0 then
     btnF8.Font.Style:=[Tfontstyle.fsBold];
  if FVrsta=1 then
     btnF7.Font.Style:=[Tfontstyle.fsBold];
  if FVrsta=2 then
     btnF9.Font.Style:=[Tfontstyle.fsBold];
  if FVrsta=3 then
     btnF10.Font.Style:=[Tfontstyle.fsBold];
//  if FVrsta=4 then
//     btnF7.Font.Style:=[Tfontstyle.fsBold];
  if FVrsta=5 then
     btnF12.Font.Style:=[Tfontstyle.fsBold];
  if FVrsta=6 then
     btnF13.Font.Style:=[Tfontstyle.fsBold];
  if FVrsta=7 then
     btnF5.Font.Style:=[Tfontstyle.fsBold];
  if FVrsta=8 then
     btnF4.Font.Style:=[Tfontstyle.fsBold];
  if FVrsta=4 then
     btnF11.Font.Style:=[Tfontstyle.fsBold];


// marjan test end

  if FVrsta=0 then
    Caption := PrevedenTekst('Prikaz rezervacij - po nazivu')
  else if FVrsta=1 then
    Caption := PrevedenTekst('Prikaz rezervacij - po številki')
  else if FVrsta=7 then
    Caption := PrevedenTekst('Prikaz rezervacij - po referenčni številki')
  else if FVrsta=8 then
    Caption := PrevedenTekst('Prikaz rezervacij - po RCG številki')
  else if FVrsta=2 then
    Caption := PrevedenTekst('Prikaz rezervacij - po datumu pričetka')
  else if FVrsta=5 then
    Caption := PrevedenTekst('Prikaz rezervacij - po datumu odhoda')
  else if FVrsta=6 then
    Caption := PrevedenTekst('Prikaz rezervacij - po datumskem obdobju')
  else if FVrsta=3 then
    Caption := PrevedenTekst('Prikaz rezervacij - po datumu opciji')
  else
    Caption := PrevedenTekst('Prikaz rezervacij - po datumu vpisa');

  if frmRezervacije.Visible  then begin
    if edNaziv.Enabled AND edNaziv.CanFocus then
       edNaziv.setfocus
    else if edRezervacijaOd.Enabled AND edRezervacijaOd.CanFocus then
      edRezervacijaOd.SetFocus
    else if edDatumOd.CanFocus then
      edDatumOd.SetFocus;
  end;

  if dmGlaveRezervacij.JeNapotnica then begin
//    Label9.Caption :=  PrevedenTekst('- Po datumu prejema');
//    Label13.Caption := PrevedenTekst('- Po datumu izdaje');
    cbStorno.Enabled := true;
    cbVsiObrati.Checked := true;
  end
  else begin
//    Label9.Caption :=  PrevedenTekst('- Po datumu opcije');
//    Label13.Caption := PrevedenTekst('- Po datumu vpisa');
    cbStorno.Enabled := true;
  end;
end;

procedure TfrmRezervacije.KreirajSeznamDestinac;
var
  Stavek : string;
  item: TcxCheckComboBoxItem;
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


  cbDestinacije.Properties.Items.BeginUpdate;
  try
    cbDestinacije.Properties.Items.Clear;
    while not dmSQL.SQL.EOF do
      begin
        SeznamDestinac.AddObject(dmSQL.SQL.FieldByName('NAZIV').AsString,
                                Pointer(dmSQL.SQL.FieldByName('DESTINACIJA_ID').AsInteger));

        item := cbDestinacije.Properties.Items.Add;
        item.Tag := NativeInt(dmSQL.SQL.FieldByName('DESTINACIJA_ID').AsInteger);
        item.Description := dmSQL.SQL.FieldByName('NAZIV').AsString;
        item.ShortDescription := dmSQL.SQL.FieldByName('NAZIV').AsString;

        dmSQL.SQL.Next;
      end;
  finally
    cbDestinacije.Properties.Items.EndUpdate;
  end;

end;


procedure TfrmRezervacije.KreirajSeznamObratov_plahta;
var
  Stavek : string;
  i : integer;
  editVal, izbraniIDji: string;
begin
  if Assigned(SeznamObratov_plahta) then
    SeznamObratov_plahta.free;

  SeznamObratov_plahta := TStringList.Create;
  SeznamObratov_plahta.Clear;

  izbraniIDji := '';
  editVal := VarToStr(cbDestinacije.EditValue);
  for i := 0 to Length(editVal) - 1 do
  begin
    if (i < cbDestinacije.Properties.Items.Count) and (editVal.Substring(i, 1) = '1') then
    begin
      if izbraniIDji <> '' then
        izbraniIDji := izbraniIDji + ',';

      izbraniIDji := izbraniIDji + IntToStr(cbDestinacije.Properties.Items[i].Tag);
    end;
  end;

  Stavek := 'select SM.STR_MESTO_ID, SM.NAZIV '+
               ' from DESTINACIJE D, STR_MESTO SM '+
              ' where SM.STR_MESTO_ID between D.STRM_ID_OD and D.STRM_ID_DO '+
                ' and SM.TIP_STR_MESTO = 14 ';
  if izbraniIDji <> '' then
    Stavek := Stavek + ' and D.DESTINACIJA_ID in ('+izbraniIDji+')';


//  Stavek := 'select SM.STR_MESTO_ID, SM.NAZIV '+
//               ' from DESTINACIJE D, STR_MESTO SM '+
//              ' where SM.STR_MESTO_ID between D.STRM_ID_OD and D.STRM_ID_DO '+
//                ' and SM.TIP_STR_MESTO = 14 '+
//                ' and (D.DESTINACIJA_ID = '+IntToStr(IzbranaDestinac)+
//                     ' or 0 = '+IntToStr(IzbranaDestinac)+')';
//  if NaborDestinacija_prm<>'' then
//    Stavek := Stavek + ' and D.DESTINACIJA_ID in ('+NaborDestinacija_prm+')';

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

  if SeznamObratov_plahta.Count = 0 then
    SeznamObratov_plahta.AddObject('Vsi obrati', TObject(0));

end;

procedure TfrmRezervacije.KreirajSeznamVsiObratovi;
var
  Stavek : string;
  Params : array[0..0] of Variant;
begin
  if Assigned(SeznamObratov_plahta) then
    SeznamObratov_plahta.free;

  SeznamObratov_plahta := TStringList.Create;
  SeznamObratov_plahta.Clear;

  Stavek := 'select SM.STR_MESTO_ID, SM.NAZIV '+
             ' from STR_MESTO SM, STR_MESTO T_SM '+
            ' where T_SM.STR_MESTO_ID = :Obrat '+
              ' and T_SM.TIP_STR_MESTO = SM.TIP_STR_MESTO '+
              ' order by SM.STR_MESTO_ID';

  Params[0] := TekociObrat;
  dmSQL.QueryPrm( Stavek, 'dbRecepc', Params);

  while not dmSQL.SQL.EOF do
    begin
      SeznamObratov_plahta.AddObject(dmSQL.SQL.FieldByName('NAZIV').AsString,
                                     Pointer(dmSQL.SQL.FieldByName('STR_MESTO_ID').AsInteger));
      dmSQL.SQL.Next;
    end;

  if SeznamObratov_plahta.Count = 0 then
    SeznamObratov_plahta.AddObject('Vsi obrati', TObject(0));
end;

procedure TfrmRezervacije.NapraviSQL(var Pogoj,Sort:string);
begin
  NapraviSQLInterno(False, Pogoj, Sort);
end;

procedure TfrmRezervacije.NapraviSQL_poObratu(var Pogoj,Sort:string);
begin
  NapraviSQLInterno(True, Pogoj, Sort);
end;

procedure TfrmRezervacije.NapraviSQLInterno(PoObratu: Boolean; var Pogoj, Sort: string);
var
  OdObr, DoObr, I : Integer;
  SeznamObratov, ObratPrefix : string;
begin
  SeznamObratov := '';
  if SeznamObratov_plahta.Count > 0 then begin
    OdObr := Integer(SeznamObratov_plahta.Objects[0]);
    DoObr := Integer(SeznamObratov_plahta.Objects[SeznamObratov_plahta.Count - 1]);
    for I := 0 to SeznamObratov_plahta.Count - 1 do begin
      if SeznamObratov <> '' then
        SeznamObratov := SeznamObratov + ',';
      SeznamObratov := SeznamObratov + IntToStr(Integer(SeznamObratov_plahta.Objects[I]));
    end;
  end
  else
    SeznamObratov := '0';

  if KontrolaOce_prm AND ((dmGlaveRezervacij.JeNapotnica) OR FVsiObrati) then begin
    OdObr := 1;
    DoObr := 999999999;

    try
      dmSQL.Query('SELECT Min(STR_MESTO_ID) as SM_OD, Max(STR_MESTO_ID) as SM_DO ' +
                    'FROM STR_MESTO '+
                   'WHERE TIP_STR_MESTO = 14 '+
                    ' and OCE_STR_MESTO_ID = '+IntToStr(OceObrat),'dbRecepc');
      if not dmSQL.Prazno then begin
        OdObr := dmSQL.SQL.FieldByName('SM_OD').AsInteger;
        DoObr := dmSQL.SQL.FieldByName('SM_DO').AsInteger;
      end;
    except
      on E: Exception do
        SplosnaNapaka('Napaka pri določanju razpona obratov: ' + E.Message);
    end;

    Pogoj := '(REZERV_DOLOCILA.OBRAT_ID >= '+IntToStr(OdObr)+') AND (REZERV_DOLOCILA.OBRAT_ID <= '+IntToStr(DoObr)+')';
  end
  else if (dmGlaveRezervacij.JeNapotnica) OR FVsiObrati then
    Pogoj := '(REZERV_DOLOCILA.OBRAT_ID in ('+SeznamObratov+'))'
  else
    Pogoj := '(REZERV_DOLOCILA.OBRAT_ID = '+IntToStr(FObrat)+')';

  if PoObratu then
    ObratPrefix := 'REZERV_DOLOCILA.OBRAT_ID,'
  else
    ObratPrefix := '';

  Sort  := '';
  if FVrsta=0 then                      {po nazivu}
    begin
      if FNaziv<>'' then
        Pogoj := Pogoj+' AND (REZERV_DOLOCILA.NAZIV_OSEBA LIKE '+QuotedStr(AnsiUpperCase(FNaziv)+'%')+')';

      if (not PoObratu) or (FNaziv = '') then begin
        if (not PoObratu) and (Recepcija_prm='DELFIN') then
          Sort := #13'ORDER BY REZERV_DOLOCILA.NAZIV_OSEBA,REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_ID'
        else
          Sort := #13'ORDER BY '+ObratPrefix+'REZERV_DOLOCILA.NAZIV_OSEBA,REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_ID';
      end;
    end
  else if Vrsta=1 then                  {po st. rezervacije}
    begin
      if FRezOd<>0 then
        Pogoj := Pogoj+' AND (REZERV_DOLOCILA.REZERVACIJA_ID >= '+IntToStr(FrezOd)+')';
      if FRezDo<>0 then
        Pogoj := Pogoj+' AND (REZERV_DOLOCILA.REZERVACIJA_ID <= '+IntToStr(FrezDo)+')';
      Sort := #13'ORDER BY '+ObratPrefix+'REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_ID';
    end
  else if Vrsta=7 then                  {po ref. st. rezervacije}
    begin
      if (FRefRezOd<>'') AND (FRefRezOd<>'0') AND (not ((FRefRezDo<>'') AND (FRefRezDo<>'0'))) then
        Pogoj := Pogoj+' AND (REZERVACIJA.TUJA_SIFRA LIKE '+QuotedStr(FRefRezOd+'%')+')'
      else begin
        if (FRefRezOd<>'') AND (FRefRezOd<>'0') then
          Pogoj := Pogoj+' AND (REZERVACIJA.TUJA_SIFRA >= '+QuotedStr(FRefRezOd)+')';
        if (FRefRezDo<>'') AND (FRefRezDo<>'0') then
          Pogoj := Pogoj+' AND (REZERVACIJA.TUJA_SIFRA <= '+QuotedStr(FRefRezDo)+')';
      end;
      Sort := #13'ORDER BY REZERVACIJA.TUJA_SIFRA, REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_ID';
    end
  else if Vrsta=8 then                  {po RCG st. rezervacije}
    begin
      if (FRCGOd<>0) AND (not (FRCGDo<>0)) then
        Pogoj := Pogoj+' AND (REZERVACIJA.RCG_ID = '+IntToStr(FRCGOd)+')'
      else begin
        if (FRCGOd<>0) then
          Pogoj := Pogoj+' AND (REZERVACIJA.RCG_ID >= '+IntToStr(FRCGOd)+')';
        if (FRCGDo<>0) then
          Pogoj := Pogoj+' AND (REZERVACIJA.RCG_ID <= '+IntToStr(FRCGDo)+')';
      end;
      Sort := #13'ORDER BY REZERVACIJA.RCG_ID, REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_ID';
    end
  else if Vrsta=2 then                  {po datumu pricetka}
    begin
      Pogoj := Pogoj+' AND (REZERV_DOLOCILA.DATUM_ZAC >= '+FormatSQLDate(FDatumOd)+')';
      if FDatumDo <> 0 then
        Pogoj := Pogoj+' AND (REZERV_DOLOCILA.DATUM_ZAC <= '+FormatSQLDate(FDatumDo)+')';
      if Recepcija_prm='DELFIN' then
        Sort := #13'ORDER BY '+ObratPrefix+'REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_ID'
      else
        Sort := #13'ORDER BY '+ObratPrefix+'REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.NAZIV_OSEBA,REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_ID';
    end
  else if Vrsta=5 then                  {po datumu odhoda}
    begin
      Pogoj := Pogoj+' AND (REZERV_DOLOCILA.DATUM_KON >= '+FormatSQLDate(FDatumOd)+')';
      Pogoj := Pogoj+' AND (REZERV_DOLOCILA.DATUM_KON <= '+FormatSQLDate(FDatumDo)+')';
      if Recepcija_prm='DELFIN' then
        Sort := #13'ORDER BY '+ObratPrefix+'REZERV_DOLOCILA.DATUM_KON,REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_ID'
      else
        Sort := #13'ORDER BY '+ObratPrefix+'REZERV_DOLOCILA.DATUM_KON,REZERV_DOLOCILA.NAZIV_OSEBA,REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_ID';
    end
  else if Vrsta=6 then                  {po datumskem obdobju}
    begin
      Pogoj := Pogoj+' AND (REZERV_DOLOCILA.DATUM_KON >= '+FormatSQLDate(FDatumOd)+')';
      Pogoj := Pogoj+' AND (REZERV_DOLOCILA.DATUM_ZAC <= '+FormatSQLDate(FDatumDo)+')';
      if Recepcija_prm='DELFIN' then
        Sort := #13'ORDER BY '+ObratPrefix+'REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_ID'
      else
        Sort := #13'ORDER BY '+ObratPrefix+'REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.NAZIV_OSEBA,REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_ID';
    end
  else if Vrsta=3 then                   {po datumu opcije}
    begin
      Pogoj := Pogoj+' AND (REZERVACIJA.DAT_OPCIJA >= '+FormatSQLDate(FDatumOd)+')';
      Pogoj := Pogoj+' AND (REZERVACIJA.DAT_OPCIJA <= '+FormatSQLDate(FDatumDo)+')';
      if Recepcija_prm='DELFIN' then
        Sort := #13'ORDER BY '+ObratPrefix+'REZERVACIJA.DAT_OPCIJA,REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_ID'
      else
        Sort := #13'ORDER BY '+ObratPrefix+'REZERVACIJA.DAT_OPCIJA,REZERV_DOLOCILA.NAZIV_OSEBA,REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_ID';
    end
  else
    begin                                {po datumu vpisa}
      Pogoj := Pogoj+' AND (REZERVACIJA.DAT_REZERVACIJA >= '+FormatSQLDate(FDatumOd)+')';
      Pogoj := Pogoj+' AND (REZERVACIJA.DAT_REZERVACIJA <= '+FormatSQLDate(FDatumDo)+')';
      if Recepcija_prm='DELFIN' then
        Sort := #13'ORDER BY '+ObratPrefix+'REZERVACIJA.DAT_REZERVACIJA,REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_ID'
      else
        Sort := #13'ORDER BY '+ObratPrefix+'REZERVACIJA.DAT_REZERVACIJA,REZERV_DOLOCILA.NAZIV_OSEBA,REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_ID';
    end;

  if not FVsi then begin
    if Vrsta=5 then
      Pogoj := Pogoj+' AND (REZERV_DOLOCILA.DATUM_KON >= '+FormatSQLDate(Date)+')'
    else
      Pogoj := Pogoj+' AND (REZERV_DOLOCILA.DATUM_ZAC >= '+FormatSQLDate(Date)+')';
  end;

  if FPogodb then
    Pogoj := Pogoj+' AND (coalesce(REZERVACIJA.POGODBA_ID,0) <> 0)';

  if dmGlaveRezervacij.TekociStatus <> '' then begin
    if (FStatus >= 0) and (FStatus < Length(CrkeStatusa)) then
      Pogoj := Pogoj + ' AND (REZERVACIJA.STATUS=' + QuotedStr(CrkeStatusa[FStatus + 1]) + ')'
    else
      Pogoj := Pogoj + ' AND (REZERVACIJA.STATUS=' + QuotedStr(dmGlaveRezervacij.TekociStatus) + ')';
  end
  else begin
    if Recepcija_prm<>'KRKA_ZDR' then
      Pogoj := Pogoj+' AND (REZERVACIJA.STATUS<>'''+'Z'+''')';
  end;

  if not FStorno then
    Pogoj := Pogoj+' AND (coalesce(REZERV_DOLOCILA.STATUS,'''+' '+''')<>'''+'S'+''')';

  if FSamoStorno then
    Pogoj := Pogoj+' AND (coalesce(REZERV_DOLOCILA.STATUS,'''+' '+''')='''+'S'+''')';

  if (rgTip_Gost.ItemIndex=1) AND (TipGosta<>0) then
    Pogoj := Pogoj+' AND (REZERV_DOLOCILA.TIP_GOST_ID = '+IntToStr(TipGosta)+')';

  if (rgTip_Program.ItemIndex=1) AND (TipPrograma<>0) then
    Pogoj := Pogoj+' AND (REZERV_DOLOCILA.TIP_PROGRAM_ID = '+IntToStr(TipPrograma)+')';

  if (rgProdKanal.ItemIndex=1) AND (ProdKanal<>0) then
    Pogoj := Pogoj+' AND (REZERV_DOLOCILA.TIP_PK_ID = '+IntToStr(ProdKanal)+')';

  if (rgDrzava.ItemIndex=1) AND (Drzava<>0) then
    Pogoj := Pogoj+' AND (REZERV_DOLOCILA.DRZAVA_ID = '+IntToStr(Drzava)+')';

  if (rgRegija.ItemIndex=1) AND (Regija<>0) then
    Pogoj := Pogoj+' AND (REZERV_DOLOCILA.DRZAVA_ID in (select DRZAVA_ID from DRZAVA where REGIJA_ID = '+IntToStr(Regija)+'))';

  if (rgPogodba.ItemIndex=1) then begin
    if (Pog_id<>0) then
      Pogoj := Pogoj+' AND (REZERVACIJA.POGODBA_ID = '+IntToStr(Pog_id)+')'
    else
      Pogoj := Pogoj+' AND (coalesce(REZERVACIJA.POGODBA_ID,0) <> 0)';
  end;

  if (rgSkupine.ItemIndex=1) then begin
    if (Kreditor<>0) then
      Pogoj := Pogoj+' AND (REZERVACIJA.PARTNER_ID = '+IntToStr(Kreditor)+')'
    else
      Pogoj := Pogoj+' AND (coalesce(REZERVACIJA.PARTNER_ID,0) <> 0)';
  end;

  if (rgNosilec.ItemIndex=1) AND (NosilecId<>0) then begin
    if PrometNosilec_pog_prm OR (Recepcija_prm='BLED_GHT') then begin
      if PoObratu then
        Pogoj := Pogoj+' AND (REZERVACIJA.NOSILEC_ID_pog = '+IntToStr(NosilecId)+')'
      else
        Pogoj := Pogoj+' AND (coalesce(POGODBA.OSEBA_ID,REZERVACIJA.NOSILEC_ID) = '+IntToStr(NosilecId)+')';
    end
    else
      Pogoj := Pogoj+' AND (REZERVACIJA.NOSILEC_ID = '+IntToStr(NosilecId)+')';
  end;

  if (rgOseba.ItemIndex=1) AND (OsebaId<>0) then
    Pogoj := Pogoj+' AND (REZERVACIJA.OSEBA_ID = '+IntToStr(OsebaId)+')';

  if (rgCenik.ItemIndex=1) AND (CenikId<>0) then
    Pogoj := Pogoj+' AND (coalesce(REZERV_STOR.POGODBA_ID,REZERV_DOLOCILA.POGODBA_ID) = '+IntToStr(CenikId)+')';

  if (rgDStoritev.ItemIndex=1) AND (VrstaStorId<>0) and (DStoritevId<>0) then
    Pogoj := Pogoj+
             ' and exists (select null from REZERV_STORITVE_DNEVNI '+
                                    ' where REZERV_STORITVE_DNEVNI.REZERVACIJA_ID = REZERV_DOLOCILA.REZERVACIJA_ID '+
                                      ' and REZERV_STORITVE_DNEVNI.DOLOCILO_ID = REZERV_DOLOCILA.DOLOCILO_ID '+
                                      ' and REZERV_STORITVE_DNEVNI.VRSTA_STORITVE = '+IntToStr(VrstaStorId)+
                                      ' and REZERV_STORITVE_DNEVNI.STORITEV_ID = '+IntToStr(DStoritevId)+')';
end;

procedure TfrmRezervacije.OmogociFilterPolja(Omogoceno: Boolean; PoljeId, PoljeNaziv: TEdit);
begin
  PoljeId.Enabled := Omogoceno;
  PoljeNaziv.Enabled := Omogoceno;
end;

procedure TfrmRezervacije.rgCenikClick(Sender: TObject);
begin
  OmogociFilterPolja(rgCenik.ItemIndex <> 0, edCenik, NazivCenik);
end;

procedure TfrmRezervacije.rgDrzavaClick(Sender: TObject);
begin
  OmogociFilterPolja(rgDrzava.ItemIndex <> 0, edDrzava, NazivDrzava);
end;

procedure TfrmRezervacije.rgDStoritevClick(Sender: TObject);
begin
  OmogociFilterPolja(rgDStoritev.ItemIndex <> 0, edDStoritev, NazivDStoritev);
end;

procedure TfrmRezervacije.rgNosilecClick(Sender: TObject);
begin
  OmogociFilterPolja(rgNosilec.ItemIndex <> 0, edNosilec, NazivNosilec);
end;

procedure TfrmRezervacije.rgOsebaClick(Sender: TObject);
begin
  OmogociFilterPolja(rgOseba.ItemIndex <> 0, edOseba, NazivOseba);
end;

procedure TfrmRezervacije.rgPogodbaClick(Sender: TObject);
begin
  OmogociFilterPolja(rgPogodba.ItemIndex <> 0, edPogodba, NazivPogodba);
end;

procedure TfrmRezervacije.rgProdKanalClick(Sender: TObject);
begin
  OmogociFilterPolja(rgProdKanal.ItemIndex <> 0, edProdKanal, NazivProdKanal);
end;

procedure TfrmRezervacije.rgRegijaClick(Sender: TObject);
begin
  OmogociFilterPolja(rgRegija.ItemIndex <> 0, edRegija, NazivRegija);
end;

procedure TfrmRezervacije.rgSkupineClick(Sender: TObject);
begin
  OmogociFilterPolja(rgSkupine.ItemIndex <> 0, edKreditor, NazivKreditor);
end;

procedure TfrmRezervacije.rgTip_GostClick(Sender: TObject);
begin
  OmogociFilterPolja(rgTip_Gost.ItemIndex <> 0, edTipG, NazivTipG);
end;

procedure TfrmRezervacije.rgTip_ProgramClick(Sender: TObject);
begin
  OmogociFilterPolja(rgTip_Program.ItemIndex <> 0, edTipP, NazivTipP);
end;

end.



