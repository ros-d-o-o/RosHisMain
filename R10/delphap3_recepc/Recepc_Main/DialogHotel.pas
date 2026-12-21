 unit DialogHotel;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, ExtCtrls, ComCtrls, Grids,
  Db, Menus, DialogBarve, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TPodatkiCelice = class
    Soba : string[10];
    Status : LongInt;
    Private
      ti_Spol,
      ti_Gostov,
      ti_StatusSobe :Integer;
      ts_Opomba,
      ts_Naziv : String; //todo: potrebno je vpisati naziv gosta....v create je default


    public
  constructor Create(S:string;Stat:Integer);
    Protected
      property StatusSobe:Integer read ti_StatusSobe;
      Property Gostov:Integer read ti_Gostov;
      Property Spol:Integer read ti_Spol;
      Property ImeGosta:string read ts_Naziv;
      Property Opomba:String read ts_Opomba;
    public
      ImaSaldo: Boolean;
      NeuporabnaDatumOK: Boolean;
      ZasedStatus: Boolean;
      ProstStatus: Boolean;
      ImaCNS: Boolean;
      ImaKljuce: Boolean;
      JeZakupljena: Boolean;
      Pripadnost: string;
      NeMoti: string;


  end;

type
  TdlgHotel = class(Tform)
    ScrollBox1: TScrollBox;
    mreza: TStringGrid;
    sqlsobe: TFDQuery;
    sqlsobeNADSTROPJE: TFloatField;
    sqlsobePROSTOR_ID: TFloatField;
    sqlsobeSTATUS_PROSTOR: TFloatField;
    sqlsobeTIP_PROSTOR_ID: TFloatField;
    MainMenu1: TMainMenu;
    Prijava1: TMenuItem;
    Odjava1: TMenuItem;
    Liste1: TMenuItem;
    Odjavagostovsobe1: TMenuItem;
    Modulodjava1: TMenuItem;
    Prijavanovegagosta1: TMenuItem;
    Premestitevgosta1: TMenuItem;
    Dodatnestoritve1: TMenuItem;
    Obroki1: TMenuItem;
    Panel4: TPanel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Panel5: TPanel;
    cbOdhod: TCheckBox;
    Label1: TLabel;
    oknosobe: TEdit;
    Ohranitevprijave1: TMenuItem;
    N1: TMenuItem;
    Zasedenostpotipihprostorov1: TMenuItem;
    Listaprostihsob1: TMenuItem;
    N2: TMenuItem;
    Seznamgostov1: TMenuItem;
    Saldogostovvodhodu1: TMenuItem;
    Prispeligostje1: TMenuItem;
    Listaprihodov1: TMenuItem;
    sqlZasedene: TFDQuery;
    sqlZasedenePROSTOR_ID: TFloatField;
    sqlZasedeneZASEDENO: TFloatField;
    Prijavaprekorezervacije1: TMenuItem;
    Rezervacije1: TMenuItem;
    Novarezervacije1: TMenuItem;
    Seznamrezervacij1: TMenuItem;
    sqlZasedeneZASEDENO_M: TFloatField;
    sqlZasedeneZASEDENO_Z: TFloatField;
    sqlZasedenePOTRJENO: TFloatField;
    sqlZasedeneREZERVIRANO: TFloatField;
    Label5: TLabel;
    Label7: TLabel;
    Ponovnaprijavagosta1: TMenuItem;
    Selitevmedobrati1: TMenuItem;
    Prostiraunposobi1: TMenuItem;
    Hitrarezervacija1: TMenuItem;
    Posameznestoritveposobi1: TMenuItem;
    Label8: TLabel;
    Deljeniraunposobi1: TMenuItem;
    Label9: TLabel;
    Label10: TLabel;
    Gibanjezasedenosti1: TMenuItem;
    Predpripravakljuev1: TMenuItem;
    sqlBlokirane: TFDQuery;
    sqlBlokiranePROSTOR_ID: TFloatField;
    sqlBlokiraneDATUM_ZAC: TDateTimeField;
    sqlBlokiraneDATUM_KON: TDateTimeField;
    sqlBlokiraneNAZIV_OSEBA: TStringField;
    sqlBlokiraneBLOKIRANA_AI: TFloatField;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    sqlCNS: TFDQuery;
    sqlCNSSOBA_ID: TFloatField;
    Timer1: TTimer;
    Statusgostov1: TMenuItem;
    sqlsobeOZNAKA: TStringField;
    sqlSaldo: TFDQuery;
    sqlSaldoPROSTOR_ID: TFloatField;
    sqlSaldoSALDO: TFloatField;
    Snemanjeosebnihdokumenta1: TMenuItem;
    cbHint: TCheckBox;
    sqlZakupSobe: TFDQuery;
    sqlZakupSobePROSTOR_ID: TFloatField;
    sqlZakupSobeDATUM_OD: TDateTimeField;
    sqlZakupSobeDATUM_DO: TDateTimeField;
    Label22: TLabel;
    Label23: TLabel;
    sqlNeuporab: TFDQuery;
    sqlNeuporabPROSTOR_ID: TFloatField;
    sqlNeuporabDAT_NEUPORAB_DO: TDateTimeField;
    sqlZasedStatus: TFDQuery;
    sqlZasedStatusPROSTOR_ID: TFloatField;
    sqlPripadnost: TFDQuery;
    sqlPripadnostPROSTOR_ID: TFloatField;
    sqlPripadnostPRIPADNOST: TStringField;
    sqlProstStatus: TFDQuery;
    sqlProstStatusPROSTOR_ID: TFloatField;
    N3: TMenuItem;
    Zgodovinagosta1: TMenuItem;
    GostispodanoKK1: TMenuItem;
    N4: TMenuItem;
    Kasnejiprihod1: TMenuItem;
    N5: TMenuItem;
    Stornoprijave1: TMenuItem;
    sqlBlokiraneOBLIKA: TStringField;
    sqlKljuci: TFDQuery;
    sqlKljuciPROSTOR_ID: TFloatField;
    StatusBar:Tstatusbar;
    sqlNeMoti: TFDQuery;
    sqlNeMotiPROSTOR_ID: TFloatField;
    sqlNeMotiOPOMBA_RK: TStringField;
    BitBtn1: TBitBtn;
    btnOk: TBitBtn;
    btnCancel: TBitBtn;
    pnlMain: TPanel;
    gpmain: TGridPanel;
    cbObrat: TComboBox;
    Label21: TLabel;
    cbKategorija: TComboBox;
    btnRefresh: TSpeedButton;
    cbPosebni: TCheckBox;
    cbOznaka: TCheckBox;
    btnStatuSobe: TSpeedButton;
    btnCistiSobe: TSpeedButton;
    btnSobeRajoni: TSpeedButton;
    btnMetra: TSpeedButton;
    btnKonica: TSpeedButton;
    btnBon: TSpeedButton;
    BtnFacility: TSpeedButton;
    BtnFacilityAll: TSpeedButton;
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
    btnVsebinaGosta: TSpeedButton;
    btnLista_KK: TSpeedButton;
    btnNovaRez: TSpeedButton;
    btnNovaHitra: TSpeedButton;
    btnListaRez: TSpeedButton;
    btnBlok: TSpeedButton;
    btnBlokSeznam: TSpeedButton;
    btnSoba_Tel: TSpeedButton;
    btnMailPayTv: TSpeedButton;
    btnRefreshPayTV: TSpeedButton;
    btnCNS: TSpeedButton;
    btnBujenje: TSpeedButton;
    lblprikazprostori: TLabel;
    lblprikazSob: TLabel;
    btnAjpes: TSpeedButton;
    Zasedenost1: TMenuItem;
    btnTB: TSpeedButton;
    sqlSaldo_mssql: TFDQuery;
    procedure btnAjpesClick(Sender: TObject);
    procedure mrezaKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormActivate(Sender: TObject);
    procedure mrezaDrawCell(Sender: TObject; Col, Row: Integer;
      Rect: TRect; State: TGridDrawState);
    procedure mrezaDblClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure mrezaKeyPress(Sender: TObject; var Key: Char);
    procedure cbOdhodClick(Sender: TObject);
    procedure cbObratChange(Sender: TObject);
    procedure btnNoviClick(Sender: TObject);
    procedure Prijavanovegagosta1Click(Sender: TObject);
    procedure btnPremestiClick(Sender: TObject);
    procedure Premestitevgosta1Click(Sender: TObject);
    procedure btnOdjavaClick(Sender: TObject);
    procedure Modulodjava1Click(Sender: TObject);
    procedure btnDodatneClick(Sender: TObject);
    procedure Dodatnestoritve1Click(Sender: TObject);
    procedure btnOdjavaModulClick(Sender: TObject);
    procedure Odjavagostovsobe1Click(Sender: TObject);
    procedure btnObrokiClick(Sender: TObject);
    procedure Obroki1Click(Sender: TObject);
    procedure Ohranitevprijave1Click(Sender: TObject);
    procedure Zasedenostpotipihprostorov1Click(Sender: TObject);
    procedure Listaprostihsob1Click(Sender: TObject);
    procedure Seznamgostov1Click(Sender: TObject);
    procedure Saldogostovvodhodu1Click(Sender: TObject);
    procedure Prispeligostje1Click(Sender: TObject);
    procedure Listaprihodov1Click(Sender: TObject);
    procedure btnZasedenostClick(Sender: TObject);
    procedure btnProsteSobeClick(Sender: TObject);
    procedure btnSeznamGClick(Sender: TObject);
    procedure btnOdhodSaldoClick(Sender: TObject);
    procedure btnPrispeliClick(Sender: TObject);
    procedure btnSeznamRezClick(Sender: TObject);
    procedure btnNovaRezClick(Sender: TObject);
    procedure btnListaRezClick(Sender: TObject);
    procedure btnPrij_rezClick(Sender: TObject);
    procedure Prijavaprekorezervacije1Click(Sender: TObject);
    procedure Novarezervacije1Click(Sender: TObject);
    procedure Seznamrezervacij1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnStatuSobeClick(Sender: TObject);
    procedure Ponovnaprijavagosta1Click(Sender: TObject);
    procedure Selitevmedobrati1Click(Sender: TObject);
    procedure mrezaMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure btnProstiClick(Sender: TObject);
    procedure Prostiraunposobi1Click(Sender: TObject);
    procedure btnNovaHitraClick(Sender: TObject);
    procedure Hitrarezervacija1Click(Sender: TObject);
    procedure btnRefreshClick(Sender: TObject);
    procedure Posameznestoritveposobi1Click(Sender: TObject);
    procedure Deljeniraunposobi1Click(Sender: TObject);
    procedure btnGibanjeClick(Sender: TObject);
    procedure Gibanjezasedenosti1Click(Sender: TObject);
    procedure Predpripravakljuev1Click(Sender: TObject);
    procedure btnBlokClick(Sender: TObject);
    procedure btnCistiSobeClick(Sender: TObject);
    procedure btnSoba_TelClick(Sender: TObject);
    procedure cbPosebniClick(Sender: TObject);
    procedure btnRefreshPayTVClick(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure btnMailPayTvClick(Sender: TObject);
    procedure mrezaSelectCell(Sender: TObject; Col, Row: Integer;
      var CanSelect: Boolean);
    procedure btnMetraClick(Sender: TObject);
    procedure Statusgostov1Click(Sender: TObject);
    procedure mrezaClick(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure mrezaMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure cbKategorijaChange(Sender: TObject);
    procedure btnCNSClick(Sender: TObject);
    procedure Snemanjeosebnihdokumenta1Click(Sender: TObject);
    procedure cbHintClick(Sender: TObject);
    procedure btnVsebinaGostaClick(Sender: TObject);
    procedure Zgodovinagosta1Click(Sender: TObject);
    procedure btnBonClick(Sender: TObject);
    procedure btnLista_KKClick(Sender: TObject);
    procedure GostispodanoKK1Click(Sender: TObject);
    procedure Kasnejiprihod1Click(Sender: TObject);
    procedure Stornoprijave1Click(Sender: TObject);
    procedure btnBlokSeznamClick(Sender: TObject);
    procedure btnSobeRajoniClick(Sender: TObject);
    procedure btnBujenjeClick(Sender: TObject);
    procedure BtnFacilityClick(Sender: TObject);
    procedure btnKonicaClick(Sender: TObject);
    procedure BtnFacilityAllClick(Sender: TObject);
    procedure Zasedenost1Click(Sender: TObject);
    procedure btnTBClick(Sender: TObject);
  private
    { Private declarations }
    barvardeca:Integer;
    barvazasedenoFuschia :Integer;
    IzbranaKat : Integer;
    InitFrm : boolean;
    MaxCol : Integer;
    St_Zased, St_Odhod,
    St_OdhRez, St_Rez,
    St_Prost, St_Brezhib, St_Umaz,
    St_Blok,St_Zakup, St_Out : Integer;

    HintON:boolean;
    HintEditBox:TRichEdit;
    HintTimer:TTimer;
    HintLabel:TLabel;
    fHintLastCol: Integer;
    fHintLastRow: Integer;
    Procedure tebHintMouseOver(Sender: TObject; Shift: TShiftState; X, Y: Integer);
    Procedure tebHintChange(sender:TObject);
    Procedure tTimerHintOnTimer(sender:TObject);
    procedure HintSkrij;
    Procedure HintPrikazi(const pParent: TWincontrol;  const pRect: Trect; const psHint:string);

    procedure PostaviSobe;
    procedure NovaPrijava;
    procedure KasnejsaPrijava;
    procedure PrijavaPrekoRezervacije;
    procedure OhranitevPrijave;
    procedure PonovnaPrijave;
    procedure SelitevMedObrati;
    procedure Premestitev;
    procedure DodatneStoritve;
    procedure Obroki;
    procedure OdjavaGostaIzSobe;
    procedure OdjavaPosamStorPoSobi;
    procedure OdjavaDeljeniPoSobi;
    procedure OdjavaProstiPoSobi;
    procedure OdjavaGosta;
    procedure ZasedenostPoTipih;
    procedure GibanjeZasedenosti;
    procedure ListaProstihSob;
    procedure SeznamGostov;
    procedure SaldoGostovVOdhodu;
    procedure PrispeliGostje;
    procedure ListaPrihodov;
    procedure StatusGostov;
    procedure PostaviStatusSobe;

    procedure VsebinaGostov;
    Procedure gpmainsobarice(const vo:integer);
    procedure SinhronizirajLegendo;
  public
    { Public declarations }
    Oblika_rec_sob : byte;
    procedure Prikaz;
  end;

var
  dlgHotel: TdlgHotel;

implementation

uses
  System.Generics.Collections, Globals, UnitListeREC, Global_params, DataSQL, AppGlob, DataPrijava,
  DialogPrijave, DialogDodatneStoritve, DialogDodajStoritev, DialogObroki,
  FormSeznamRez, DialogSelitevObrata, DataOdjava, FormOdjava, DataListe,
  FormZasedTipi, FormGibanjeZased, FormProsteSobe, FormGostiABC,
  FormOdhodiSaldo, FormListaPrispeli, FormListaRezerv, UnitKonvertSQL,
  Rezervacije, DialogStatSobe, FormSaldoSobe, FormPripravaKartPrij,
  FormDodajPripravaKartPrij, FormBlokirane, FormDodajBlokirano, FormStatSobe,
  FormMailToPayTV, FormProstor_telefon, FormDodajProstor_telefon,
  DialogPrijavaDogodka, lcc_enc_test_d3_main, FormStatusiGostov, DataCheckPTT,
  UnitPrevod, FormScanDokumenti, RecpGlob, FormListaGostov, FormInfoBon,
  FormGosti_KK, FormSobeRajoni, FormBujenje, FormDodajBujenje, DataBelezke,
  FormIskanjeGostov, DataKartPrij, FormStopBooking, FormNapaka,
  FormRecpMainHotel, FormZasedenost, FormT_BON, FormStylesRcp, DialogPalisada;


{$R *.DFM}

{--------------------------------------------}

procedure TdlgHotel.Prikaz;
var
  tabindex: integer;
begin
  tabindex := -1;
  Self.DragMode := dmManual;
  Self.DragKind := dkDock;
  Self.BorderStyle := bsNone;
  if not Self.Visible then
  begin
    self.ManualDock(frmRecpMain.fp);
  end;

  if tabindex = -1 then
    tabindex := frmRecpMain.getTabIndex(self);

  frmRecpMain.fp.Pages[tabindex].BringToFront;
  if not Self.Visible then
  begin
    frmRecpMain.fp.ActivePage := frmRecpMain.fp.Pages[tabindex];
    Show
  end
  else if frmRecpMain.fp.PageCount > 0 then
  begin
    frmRecpMain.fp.ActivePage := frmRecpMain.fp.Pages[tabindex];
    frmRecpMain.fp.ActivePage.BringToFront;
  end;
end;

Procedure TdlgHotel.gpmainsobarice(const vo:integer);
var i : integer;
begin
  if vo=1 then begin
    for i := 0 to gpmain.ControlCollection.Count-1 do
     if (gpmain.ControlCollection[i].Control=btnStatuSobe) or
        (gpmain.ControlCollection[i].Control=btnCistiSobe) or
        (gpmain.ControlCollection[i].Control=cbObrat) or
        (gpmain.ControlCollection[i].Control=cbKategorija) or
        (gpmain.ControlCollection[i].Control=btnSobeRajoni) then begin
       gpmain.ControlCollection[i].Control.Visible:=True
     end
     else
       gpmain.ControlCollection[i].Control.Visible:=false;
  end;

//  if vo=2 then begin
//    for i := 0 to gpmain.ControlCollection.Count-1 do
//        gpmain.ControlCollection[i].Control.Visible:=True;
//  end;
end;

procedure TdlgHotel.NovaPrijava;
var
  soba,statussobe,err:integer;

  procedure PrijavaDogodka;
  begin
    try
      if dlgPrijavaDogodka = nil then begin
         dlgPrijavaDogodka:=TdlgPrijavaDogodka.create(self);
         Prevedi_formo(11, dlgPrijavaDogodka);
      end;

      dlgPrijavaDogodka.NovaPrijava:=True;
//      IzbranaSoba:=-10000;
      IzbranaRez:=0;
      IzbranKart_ai:=0;
      IzbranGost_id:=0;
      if DanasnjiObracunOK(TekociObrat) then
        dlgPrijavaDogodka.ShowModal;

    finally
      dlgPrijavaDogodka.Free;
      dlgPrijavaDogodka:=Nil;
    end;
  end;

begin
  statussobe := TPodatkiCelice(mreza.Objects[mreza.Col,mreza.Row]).Status div 100;
  {statussobe:=Integer(mreza.Objects[mreza.Col,mreza.Row]) div 100;}
  {val(mreza.Cells[mreza.col,mreza.row],soba,err);}
  val(TPodatkiCelice(mreza.Objects[mreza.Col,mreza.Row]).Soba,soba,err);
  if (err=0) AND (statussobe<>3) then begin
    Timer1.Enabled := false;
    IzbranaSoba:=soba;

    if VrstaProstora(TekociObrat,IzbranaSoba) = 0 then begin
      if (statussobe in [1,5]) then begin

        dmSQL.Query('SELECT RD.REZERVACIJA_ID, RD.DOLOCILO_ID, '+
                           'RD.NAZIV_OSEBA, '+
                           'RD.PARTNER_ID, P.NAZIV '+
                     ' FROM REZERV_DOLOCILA RD '+
                          ' inner join REZERV_PROSTORI RP on RP.REZERVACIJA_ID = RD.REZERVACIJA_ID '+
                                                       ' and RP.DOLOCILO_ID = RD.DOLOCILO_ID '+
                          ' left outer join PARTNER P on P.PARTNER_ID = RD.PARTNER_ID '+
                     ' WHERE RD.OBRAT_ID = '+IntToStr(TekociObrat) +
                       ' AND coalesce(RD.STATUS,'' '') <> ''S''' +
                       ' AND RD.DATUM_ZAC >= '+FormatSQLDate(Date) +
                       ' AND RD.DATUM_ZAC <= '+FormatSQLDate(Date) +
                       ' AND RD.DATUM_KON > '+FormatSQLDate(Date) +
                       ' AND RP.PROSTOR_ID = '+IntToStr(IzbranaSoba), 'dbRecepc');

        if not dmSQL.Prazno then begin
          IzbranaRez     := dmSQL.SQL.FieldByName('REZERVACIJA_ID').AsInteger;
          IzbranaRez_dol := dmSQL.SQL.FieldByName('DOLOCILO_ID').AsInteger;
          if (dmSQL.SQL.FieldByName('PARTNER_ID').AsInteger = 0) OR
             ((dmSQL.SQL.FieldByName('PARTNER_ID').AsInteger <> 0) AND
              (dmSQL.SQL.FieldByName('NAZIV_OSEBA').AsString <> dmSQL.SQL.FieldByName('NAZIV').AsString)) then
            IzbraniNazivGosta := dmSQL.SQL.FieldByName('NAZIV_OSEBA').AsString
          else
            IzbraniNazivGosta := '';
        end
        else
          IzbranaRez:=0;

      end
      else
        IzbranaRez:=0;

      IzbranKart_ai:=0;
      IzbranGost_id:=0;
      dlgPrijave.NovaPrijava:=True;
      if DanasnjiObracunOK(TekociObrat) then
        DlgPrijave.dodajanje;
    end
    else
      PrijavaDogodka;

    PostaviSobe;

    activecontrol:=mreza;
  end;
end;

procedure TdlgHotel.KasnejsaPrijava;
var
  soba,statussobe,err:integer;
begin
  statussobe := TPodatkiCelice(mreza.Objects[mreza.Col,mreza.Row]).Status div 100;
  {statussobe:=Integer(mreza.Objects[mreza.Col,mreza.Row]) div 100;}
  {val(mreza.Cells[mreza.col,mreza.row],soba,err);}
  val(TPodatkiCelice(mreza.Objects[mreza.Col,mreza.Row]).Soba,soba,err);
  if (err=0) AND (statussobe<>3) then begin
    Timer1.Enabled := false;
    IzbranaSoba:=soba;

    if VrstaProstora(TekociObrat,IzbranaSoba) = 0 then begin
      IzbranaRez:=0;
      IzbranKart_ai:=0;
      IzbranGost_id:=0;
      dlgPrijave.NovaPrijava:=True;
      if DanasnjiObracunOK(TekociObrat) then begin
        dlgPrijave.KasnejsiPrihod:=True;
        DlgPrijave.dodajanje;
        dlgPrijave.KasnejsiPrihod:=false;
      end;
    end;

    PostaviSobe;

    activecontrol:=mreza;
  end;
end;

procedure TdlgHotel.PonovnaPrijave;
var
  soba,err:integer;
  st_gosta : double;
  PrijavaId:integer;
  naziv,naslov,kraj,rojen,opomba:string;
begin
  val(TPodatkiCelice(mreza.Objects[mreza.Col,mreza.Row]).Soba,soba,err);
  if err=0 then begin
    if ListaGostovSobePonovnaP(TekociObrat,soba,st_gosta,naziv,naslov,kraj,rojen,opomba,TekocaPrijava) then begin

      Timer1.Enabled := false;
      dlgPrijave.NovaPrijava:=False;
      IzbranaSoba:=-9;
      IzbranaRez:=0;
      IzbranKart_ai:=0;
      IzbranGost_id:=0;

      if DanasnjiObracunOK(TekociObrat) then
        DlgPrijave.Spreminjanje;

      PostaviSobe;
    end;

    activecontrol:=mreza;
  end;
end;

procedure TdlgHotel.SelitevMedObrati;
var
  soba,err:integer;
  st_gosta : double;
  PrijavaId:integer;
  naziv,naslov,kraj,rojen,opomba:string;
begin
  val(TPodatkiCelice(mreza.Objects[mreza.Col,mreza.Row]).Soba,soba,err);
  if err=0 then begin
    if ListaGostovSobe(TekociObrat,Soba,st_gosta,naziv,naslov,kraj,rojen,opomba,TekocaPrijava) then begin

      Timer1.Enabled := false;
      dmPrijave.tblPrijave.Close;
      dmPrijave.tblPrijave.Open;

      dlgSelitevObrata.ShowModal;

      PostaviSobe;
    end;

    activecontrol:=mreza;
  end;
end;

procedure TdlgHotel.PrijavaPrekoRezervacije;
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

  PostaviSobe;
  activecontrol:=mreza;
end;

procedure TdlgHotel.OhranitevPrijave;
var
  soba,err:integer;
begin
  val(TPodatkiCelice(mreza.Objects[mreza.Col,mreza.Row]).Soba,soba,err);
  if err=0 then begin
    Timer1.Enabled := false;
    IzbranaSoba:=-99999;
    IzbranaRez:=0;
    IzbranKart_ai:=0;
    IzbranGost_id:=0;
    dlgPrijave.NovaPrijava:=True;
    if DanasnjiObracunOK(TekociObrat) then
      DlgPrijave.dodajanje;
    PostaviSobe;
    activecontrol:=mreza;
  end;
end;

procedure TdlgHotel.Premestitev;
var
  soba,err:integer;
  st_gosta : double;
  PrijavaId:integer;
  naziv,naslov,kraj,rojen,opomba:string;

  procedure SpremembaDogodka;
  begin
    try
      if dlgPrijavaDogodka = nil then begin
         dlgPrijavaDogodka:=TdlgPrijavaDogodka.create(self);
         Prevedi_formo(11, dlgPrijavaDogodka);
      end;

      dlgPrijavaDogodka.NovaPrijava:=False;
      IzbranaSoba:=0;
      dmPrijave.tblPrijave.Close;
      dmPrijave.tblPrijave.Open;
      if DanasnjiObracunOK(TekociObrat) then
        dlgPrijavaDogodka.ShowModal;

    finally
      dlgPrijavaDogodka.Free;
      dlgPrijavaDogodka:=Nil;
    end;
  end;


begin
  val(TPodatkiCelice(mreza.Objects[mreza.Col,mreza.Row]).Soba,soba,err);
  if err=0 then begin
    IzbranaSoba:=soba;

    if ListaGostovSobe(TekociObrat,Soba,st_gosta,naziv,naslov,kraj,rojen,opomba,TekocaPrijava) then begin
      Timer1.Enabled := false;

      if VrstaProstora(TekociObrat,IzbranaSoba) = 0 then begin
        dlgPrijave.NovaPrijava:=False;
        if DanasnjiObracunOK(TekociObrat) then
          DlgPrijave.Spreminjanje;
      end
      else
        SpremembaDogodka;

      PostaviSobe;
    end;

    activecontrol:=mreza;
  end;
end;

procedure TdlgHotel.DodatneStoritve;
var
  soba,err:integer;
  st_gosta : double;
  PrijavaId:integer;
  naziv,naslov,kraj,rojen,opomba:string;
begin
  val(TPodatkiCelice(mreza.Objects[mreza.Col,mreza.Row]).Soba,soba,err);
  if err=0 then begin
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
end;

procedure TdlgHotel.Obroki;
var
  soba,err:integer;
  st_gosta : double;
  PrijavaId:integer;
  naziv,naslov,kraj,rojen,opomba:string;
begin
  val(TPodatkiCelice(mreza.Objects[mreza.Col,mreza.Row]).Soba,soba,err);
  if err=0 then begin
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
end;

{--------------------------------------------}
procedure TdlgHotel.OdjavaGostaIzSobe;
var
  soba,err:integer;
begin
  val(TPodatkiCelice(mreza.Objects[mreza.Col,mreza.Row]).Soba,soba,err);
  if err=0 then begin
    Timer1.Enabled := false;
    frmOdjava.DirektnaOdjavaSobe(soba,0);
    PostaviSobe;
    activecontrol:=mreza;
  end;
end;

procedure TdlgHotel.OdjavaPosamStorPoSobi;
var
  soba,err:integer;
begin
  val(TPodatkiCelice(mreza.Objects[mreza.Col,mreza.Row]).Soba,soba,err);
  if err=0 then begin
    Timer1.Enabled := false;
    frmOdjava.DirektnoPosameznaStorSobe(soba,0);
    PostaviSobe;
    activecontrol:=mreza;
  end;
end;

procedure TdlgHotel.OdjavaDeljeniPoSobi;
var
  soba,err:integer;
begin
  val(TPodatkiCelice(mreza.Objects[mreza.Col,mreza.Row]).Soba,soba,err);
  if err=0 then begin
    Timer1.Enabled := false;
    frmOdjava.DirektnoDeljeniSobe(soba,0);
    PostaviSobe;
    activecontrol:=mreza;
  end;
end;

procedure TdlgHotel.OdjavaProstiPoSobi;
var
  soba,err:integer;
begin
  val(TPodatkiCelice(mreza.Objects[mreza.Col,mreza.Row]).Soba,soba,err);
  if err=0 then begin
    Timer1.Enabled := false;
    frmOdjava.DirektniProstiSobe(soba,0);
    PostaviSobe;
    activecontrol:=mreza;
  end;
end;

procedure TdlgHotel.OdjavaGosta;
var
  soba,err:integer;
begin
  val(TPodatkiCelice(mreza.Objects[mreza.Col,mreza.Row]).Soba,soba,err);
  if err=0 then begin
    Timer1.Enabled := false;
    frmOdjava.ShowModal;
    PostaviSobe;
    activecontrol:=mreza;
  end;
end;

{--------------------------------------------}

procedure TdlgHotel.Zasedenost1Click(Sender: TObject);
begin
  Timer1.Enabled := false;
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
  activecontrol:=mreza;
  Timer1.Enabled := true;
end;

procedure TdlgHotel.ZasedenostPoTipih;
begin
  Timer1.Enabled := false;
  try
    if frmZasedTipi = nil then begin
      frmZasedTipi:=TfrmZasedTipi.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmZasedTipi');
       Prevedi_formo(16, frmZasedTipi);
    end;

    frmZasedTipi.ObdelajZasedenostTipov(Date);
  finally
    frmZasedTipi.Free;
    frmZasedTipi:=Nil;
  end;

  Screen.Cursor := crArrow;
  Timer1.Enabled := true;
end;

procedure TdlgHotel.GibanjeZasedenosti;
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
  Timer1.Enabled := true;
end;

procedure TdlgHotel.ListaProstihSob;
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
  Timer1.Enabled := true;
end;

procedure TdlgHotel.SeznamGostov;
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
  Timer1.Enabled := true;
end;

procedure TdlgHotel.SaldoGostovVOdhodu;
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
  Timer1.Enabled := true;
end;

procedure TdlgHotel.PrispeliGostje;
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
  Timer1.Enabled := true;
end;

procedure TdlgHotel.ListaPrihodov;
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
  Timer1.Enabled := true;
end;

procedure TdlgHotel.StatusGostov;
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
  Timer1.Enabled := true;
end;

procedure TdlgHotel.VsebinaGostov;
begin
  Timer1.Enabled := false;

  ObdelajVsebinaGostov;

  Screen.Cursor := crArrow;
  Timer1.Enabled := true;
end;


{--------------------------------------------}

procedure TdlgHotel.PostaviStatusSobe;
var
  soba,err:integer;
begin
  Timer1.Enabled := false;
  val(TPodatkiCelice(mreza.Objects[mreza.Col,mreza.Row]).Soba,soba,err);
  if err=0 then begin

    try
      if dlgStatSobe = nil then begin
        dlgStatSobe:=TdlgStatSobe.create(self);
        Prevedi_formo(18, dlgStatSobe);
      end;

      if dlgStatSobe.ObdelajStatusSobe(TekociObrat,Soba) then
        PostaviSobe;
    finally
      dlgStatSobe.Free;
      dlgStatSobe:=Nil;
    end;
  end;

  activecontrol:=mreza;
  Timer1.Enabled := true;
end;

{--------------------------------------------}

procedure TdlgHotel.mrezaKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var soba,statussobe,err,BlokID:integer;
    st_gosta : double;
    PrijavaId, R_id,D_id : integer;
    naziv,naslov,kraj,rojen,opomba:string;
begin
  Timer1.Enabled := false;

  if key=13 then//sprememba barv
    if (ssShift in Shift) and (ssAlt in Shift) then
    begin
      Key := 0;
      DlgBarveTabela.SkupinaTabela:=2;
      DlgBarveTabela.showModal;
      Mreza.Repaint;
      SinhronizirajLegendo;
      Timer1.Enabled := true;
      exit;
    end;


  if Key=VK_RETURN then begin
    Key:=0;
    NovaPrijava;
  end
  else if Key=VK_F2 then begin
    Key:=0;
    statussobe := TPodatkiCelice(mreza.Objects[mreza.Col,mreza.Row]).Status div 100;
    {statussobe:=Integer(mreza.Objects[mreza.Col,mreza.Row]) div 100;}
    val(TPodatkiCelice(mreza.Objects[mreza.Col,mreza.Row]).Soba,soba,err);
    if err=0 then begin
      IzbranaSoba:=soba;
//      if statussobe = 5 then
//        ListaFizicneRezerviracijeSobe(Tekociobrat,soba,Date)
//      else if statussobe = 6 then
//        ListaBlokiraneSobe(Tekociobrat,soba,Date)
//      else begin
//        {ListaGostovVSobi(Tekociobrat,soba,st_gosta,naziv,naslov,kraj,rojen,opomba,PrijavaId);}
        frmPodatkiSobe.PrikaziPodatkeSobe(Tekociobrat,soba);
        PostaviSobe;
//      end;
      activecontrol:=mreza;
    end;
  end
  else if Key=VK_F3 then begin
    Key:=0;
    statussobe := TPodatkiCelice(mreza.Objects[mreza.Col,mreza.Row]).Status div 100;
    {statussobe:=Integer(mreza.Objects[mreza.Col,mreza.Row]) div 100;}
    val(TPodatkiCelice(mreza.Objects[mreza.Col,mreza.Row]).Soba,soba,err);
    if err=0 then begin
      IzbranaSoba:=soba;
      if statussobe in [6,7] then
        ListaBlokiraneSobe(Tekociobrat,soba,Date, BlokID)
      else if statussobe = 9 then
        ListaZakupSobe(Tekociobrat,soba,Date)
      else begin
        if ListaFizicneRezerviracijeSobe(Tekociobrat,soba,Date, R_id,D_id) then begin
          Rezervacije.VsebinaRezervacije(R_id);
          //Rezervacije.VsebinaRez_Dolocila(R_id,D_id);
          PostaviSobe;
        end;
      end;
      activecontrol:=mreza;
    end;
  end
  else if (key=VK_BACK) OR (key=VK_ESCAPE) then begin
    key:=0;
    oknosobe.text:='';
    {oknosobe.text:=copy(oknosobe.text,1,length(oknosobe.text)-1);}
  end
  {else if key=VK_DELETE then begin
    key:=0;
    oknosobe.text:='';
  end}
  else if key=VK_DELETE then begin
    key:=0;
    OdjavaGostaIzSobe;
  end;
  Timer1.Enabled := true;
  inherited;
end;

procedure TdlgHotel.mrezaMouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
var
  ACol, ARow : Longint;
  soba,statussobe,err,BlokID:integer;
  st_gosta : double;
  PrijavaId, R_id,D_id : integer;
  naziv,naslov,kraj,rojen,opomba:string;
begin
  if Button = mbRight then begin
    Timer1.Enabled := false;
    Mreza.MouseToCell(X,Y, ACol, ARow);
    mreza.row:=ARow;
    mreza.col:=ACol;
    statussobe := TPodatkiCelice(mreza.Objects[ACol,ARow]).Status div 100;
    {statussobe:=Integer(mreza.Objects[ACol,ARow]) div 100;}
    val(TPodatkiCelice(mreza.Objects[ACol,ARow]).Soba,soba,err);
    if err=0 then begin
      IzbranaSoba:=soba;
      if statussobe = 5 then begin
        if ListaFizicneRezerviracijeSobe(Tekociobrat,soba,Date, R_id,D_id) then begin
          Rezervacije.VsebinaRezervacije(R_id);
          //Rezervacije.VsebinaRez_Dolocila(R_id,D_id);
          PostaviSobe;
        end;
      end
      else if statussobe in [6,7] then
        ListaBlokiraneSobe(Tekociobrat,soba,Date,BlokID)
      else if statussobe = 9 then
        ListaZakupSobe(Tekociobrat,soba,Date)
      else begin
        {ListaGostovVSobi(Tekociobrat,soba,st_gosta,naziv,naslov,kraj,rojen,opomba,PrijavaId);}
        frmPodatkiSobe.PrikaziPodatkeSobe(Tekociobrat,soba);
        PostaviSobe;
      end;
      activecontrol:=mreza;
    end;

    activecontrol:=mreza;
    Timer1.Enabled := true;
  end;
end;


constructor TPodatkiCelice.Create(S:string;Stat:Integer);
begin
  Soba := S;
  Status := Stat;

  ti_StatusSobe:=(Status div 100);
  ti_Gostov:= (Status div 10) mod 10;
  ti_Spol:=(Status mod 10);

  randomize;
  ts_Naziv:='Status:'+inttostr(StatusSobe);
  ts_Opomba:='Soba:'+(Soba);
end;


procedure TdlgHotel.PostaviSobe;
var
  Soba,Stavek : string;
  StatSobe : Integer;
  nadstropje,xkoor,ykoor,xmax:integer;
  gostov,spol : integer;
  lProstorId: Integer;
  lCelica: TPodatkiCelice;
  dictSaldo, dictNeuporab, dictZasedStatus, dictProstStatus,
  dictCNS, dictKljuci, dictZakup: TDictionary<Integer, Boolean>;
  dictPripadnost, dictNeMoti: TDictionary<Integer, string>;
  dictBlokirane: TDictionary<Integer, Integer>;
  dictZasedene: TDictionary<Integer, TPair<Integer, Integer>>;
  lZased: TPair<Integer, Integer>;
  lBlokOblika: Integer;

  procedure NapolniSlovarBool(pQuery: TFDQuery; const pField: string; pDict: TDictionary<Integer, Boolean>);
  begin
    pQuery.First;
    while not pQuery.EOF do
    begin
      pDict.AddOrSetValue(pQuery.FieldByName(pField).AsInteger, True);
      pQuery.Next;
    end;
  end;

  procedure PobrisiMrezo;
  var x,y : integer;
  begin
    for x:=0 to mreza.colcount-1 do
      for y:=0 to mreza.rowcount-1 do begin
        mreza.cells[x,y]:='';
        TPodatkiCelice(mreza.objects[x,y]).Free;
        mreza.objects[x,y]:=nil;
      end;
  end;

  procedure PobrisiPodatke;
  var x,y : integer;
  begin
    for x:=1 to mreza.colcount-1 do
      for y:=1 to mreza.rowcount-1 do begin
        {mreza.cells[x,y]:='';}
        mreza.objects[x,y]:=TObject(TPodatkiCelice.Create('0',0));
      end;
  end;

  procedure KontrolaOdhoda;
  begin
    {dmSQL.Query('select ZASEDENO from INVERTI ' +
                ' where OBRAT_ID='+IntToStr(TekociObrat) +
                  ' AND PROSTOR_ID='+IntToStr(sqlSobePROSTOR_ID.AsInteger) +
                  ' AND DATUM='+FormatSQLDate(Date), 'dbRecepc');

    if not dmSQL.Prazno then
      gostov := dmSQL.SQL.FieldByName('ZASEDENO').AsInteger;}

//!!!! test    spol := -1;

    if dictZasedene.TryGetValue(sqlSobePROSTOR_ID.AsInteger, lZased) then begin
      gostov := lZased.Key;
      spol := lZased.Value;

     { if gostov = 0 then begin
        spol := sqlZasedenePOTRJENO.AsInteger + sqlZasedeneREZERVIRANO.AsInteger;

      end
      else (DefaultZaseda_prm<>'D') AND
           ((sqlZasedenePOTRJENO.AsInteger + sqlZasedeneREZERVIRANO.AsInteger) <> 0) then
        spol := sqlZasedenePOTRJENO.AsInteger + sqlZasedeneREZERVIRANO.AsInteger

      else begin
        spol := 0;

        if (sqlZasedeneZASEDENO_M.AsInteger<>999) AND
           (sqlZasedeneZASEDENO_Z.AsInteger=0) then
          spol := 1
        else if (sqlZasedeneZASEDENO_Z.AsInteger<>999) AND
                (sqlZasedeneZASEDENO_M.AsInteger=0)  then
          spol := 2;
      end; }
    end;
  end;

  function Je_Blokirana(var pOblika: Integer) : boolean;
  begin
    Result := dictBlokirane.TryGetValue(sqlSobePROSTOR_ID.AsInteger, pOblika);
  end;

  function Je_Zakupljen : boolean;
  begin
    Result := (Pavsal_prm OR ObdelajZakupHotel_prm) and dictZakup.ContainsKey(sqlSobePROSTOR_ID.AsInteger);
  end;

begin
  dictSaldo := TDictionary<Integer, Boolean>.Create;
  dictNeuporab := TDictionary<Integer, Boolean>.Create;
  dictZasedStatus := TDictionary<Integer, Boolean>.Create;
  dictProstStatus := TDictionary<Integer, Boolean>.Create;
  dictCNS := TDictionary<Integer, Boolean>.Create;
  dictKljuci := TDictionary<Integer, Boolean>.Create;
  dictZakup := TDictionary<Integer, Boolean>.Create;
  dictPripadnost := TDictionary<Integer, string>.Create;
  dictNeMoti := TDictionary<Integer, string>.Create;
  dictBlokirane := TDictionary<Integer, Integer>.Create;
  dictZasedene := TDictionary<Integer, TPair<Integer, Integer>>.Create;
  try
  St_Zased := 0;  St_Odhod:= 0;
  St_OdhRez:= 0;  St_Rez  := 0;
  St_Prost := 0;  St_Umaz := 0;
  St_Blok  := 0;  St_Out  := 0;
  St_Zakup := 0;  St_Brezhib := 0;

  if mreza.HandleAllocated then
    SendMessage(mreza.Handle, WM_SETREDRAW, 0, 0);
  fHintLastCol := -1;
  fHintLastRow := -1;
  PobrisiMrezo;
  {PobrisiPodatke;}

  if CheckCNS_prm=1 then begin
    sqlCNS.Close;
    sqlCNS.paramByName('Obrat').AsInteger := TekociObrat;
    sqlCNS.Open;
    NapolniSlovarBool(sqlCNS, 'SOBA_ID', dictCNS);
  end;

  if Predpripravakljuev1.Visible then begin
    sqlKljuci.Close;
    sqlKljuci.paramByName('Obrat').AsInteger := TekociObrat;
    sqlKljuci.paramByName('Datum').AsDateTime := Date;
    sqlKljuci.Open;
    NapolniSlovarBool(sqlKljuci, 'PROSTOR_ID', dictKljuci);
  end;

  if ShowPripadnost_prm then begin
    sqlPripadnost.Close;
    sqlPripadnost.paramByName('Obrat').AsInteger := TekociObrat;
    sqlPripadnost.Open;
    sqlPripadnost.First;
    while not sqlPripadnost.EOF do begin
      dictPripadnost.AddOrSetValue(sqlPripadnostPROSTOR_ID.AsInteger, sqlPripadnostPRIPADNOST.AsString);
      sqlPripadnost.Next;
    end;
  end;

  if ShowNeMoti_prm then begin
    sqlNeMoti.Close;
    sqlNeMoti.paramByName('Obrat').AsInteger := TekociObrat;
    sqlNeMoti.Open;
    sqlNeMoti.First;
    while not sqlNeMoti.EOF do begin
      dictNeMoti.AddOrSetValue(sqlNeMotiPROSTOR_ID.AsInteger, sqlNeMotiOPOMBA_RK.AsString);
      sqlNeMoti.Next;
    end;
  end;

  sqlBlokirane.Close;
  sqlBlokirane.paramByName('Obrat').AsInteger := TekociObrat;
  sqlBlokirane.paramByName('Datum').AsDateTime := Date;
  sqlBlokirane.Open;
  sqlBlokirane.First;
  while not sqlBlokirane.EOF do begin
    if not dictBlokirane.ContainsKey(sqlBlokiranePROSTOR_ID.AsInteger) then
      dictBlokirane.Add(sqlBlokiranePROSTOR_ID.AsInteger, sqlBlokiraneOBLIKA.AsInteger);
    sqlBlokirane.Next;
  end;

  if Pavsal_prm OR ObdelajZakupHotel_prm then begin
    sqlZakupSobe.Close;
{    if ObdelajZakupHotel_prm then
      sqlZakupSobe.paramByName('Status').AsString := 'P'
    else
      sqlZakupSobe.paramByName('Status').AsString := 'L'; }

    if ObdelajZakupHotel_prm then
      Stavek := 'select ZAKUP.PROSTOR_ID, '+
                       'ZAKUP.DATUM_OD,ZAKUP.DATUM_DO '+
                  'from ZAKUP, POGODBA '+
                 'where nvl(POGODBA.STATUS,''P'') = ''P'' and '+
                       'ZAKUP.POGODBA_ID = POGODBA.POGODBA_ID and '+
                       'ZAKUP.STEVILO = 1 and '+
                       'nvl(ZAKUP.PROSTOR_ID,0) <> 0 and '+
                       'ZAKUP.DATUM_DO > :Datum and '+
                       'ZAKUP.DATUM_OD <= :Datum and '+
                       'ZAKUP.OBRAT_ID = :Obrat '+
                'order by ZAKUP.PROSTOR_ID'
    else
      Stavek := 'select ZAKUP.PROSTOR_ID, '+
                       'ZAKUP.DATUM_OD,ZAKUP.DATUM_DO '+
                  'from ZAKUP, POGODBA '+
                 'where nvl(POGODBA.STATUS,''P'') in (''L'',''C'') and '+
                       'ZAKUP.POGODBA_ID = POGODBA.POGODBA_ID and '+
                       'ZAKUP.STEVILO = 1 and '+
                       'nvl(ZAKUP.PROSTOR_ID,0) <> 0 and '+
                       'ZAKUP.DATUM_DO > :Datum and '+
                       'ZAKUP.DATUM_OD <= :Datum and '+
                       'ZAKUP.OBRAT_ID = :Obrat '+
                'order by ZAKUP.PROSTOR_ID';

    sqlZakupSobe.SQL.Text := Stavek;
    sqlZakupSobe.paramByName('Obrat').AsInteger := TekociObrat;
    sqlZakupSobe.paramByName('Datum').AsDateTime := Date;
    sqlZakupSobe.Open;
    NapolniSlovarBool(sqlZakupSobe, 'PROSTOR_ID', dictZakup);
  end;


  sqlZasedene.Close;
  sqlZasedene.ParamByName('Obrat').asinteger:=TekociObrat;
  sqlZasedene.ParamByName('Datum').AsDateTime:=Date;
  sqlZasedene.Open;
  sqlZasedene.First;
  while not sqlZasedene.EOF do begin
    if not dictZasedene.ContainsKey(sqlZasedenePROSTOR_ID.AsInteger) then begin
      gostov := sqlZasedeneZASEDENO.AsInteger;
      if gostov > 9 then
        gostov := 9;

      if sqlZasedenePOTRJENO.AsInteger + sqlZasedeneREZERVIRANO.AsInteger > 0 then
        spol := 9
      else
        spol := 0;

      if spol = 0 then begin
        if (sqlZasedeneZASEDENO_M.AsInteger<>999) AND
           (sqlZasedeneZASEDENO_Z.AsInteger=0) then
          spol := 1
        else if (sqlZasedeneZASEDENO_Z.AsInteger<>999) AND
                (sqlZasedeneZASEDENO_M.AsInteger=0) then
          spol := 2;
      end;

      dictZasedene.Add(sqlZasedenePROSTOR_ID.AsInteger, TPair<Integer, Integer>.Create(gostov, spol));
    end;
    sqlZasedene.Next;
  end;

  sqlNeuporab.Close;
  sqlNeuporab.ParamByName('Obrat').asinteger:=TekociObrat;
  sqlNeuporab.Open;
  sqlNeuporab.First;
  while not sqlNeuporab.EOF do begin
    if (sqlNeuporabDAT_NEUPORAB_DO.AsString<>'') AND (sqlNeuporabDAT_NEUPORAB_DO.AsString<>'30.12.1899') then
      dictNeuporab.AddOrSetValue(sqlNeuporabPROSTOR_ID.AsInteger, True);
    sqlNeuporab.Next;
  end;

  if Zasedena_StatusSobe_prm then begin
    sqlZasedStatus.Close;
    sqlZasedStatus.ParamByName('Obrat').asinteger:=TekociObrat;
    sqlZasedStatus.Open;
    NapolniSlovarBool(sqlZasedStatus, 'PROSTOR_ID', dictZasedStatus);
  end;

  if Prosta_StatusSobe_prm then begin
    sqlProstStatus.Close;
    sqlProstStatus.ParamByName('Obrat').asinteger:=TekociObrat;
    sqlProstStatus.Open;

    while not sqlProstStatus.EOF do begin
      Inc(St_Brezhib);
      dictProstStatus.AddOrSetValue(sqlProstStatusPROSTOR_ID.AsInteger, True);
      sqlProstStatus.Next
    end;
  end;

  if ChechSaldoHotel_prm then begin
    sqlSaldo.Close;
    sqlSaldo.paramByName('Obrat').AsInteger:=TekociObrat;
    sqlSaldo.ParamByName('VValuta').AsInteger := VodilnaValuta_prm;
    sqlSaldo.paramByName('Datum').AsDateTime:=Date;
    sqlSaldo.Open;
    NapolniSlovarBool(sqlSaldo, 'PROSTOR_ID', dictSaldo);
  end;


  sqlsobe.Close;

  if IzbranaKat <> 0 then begin   { izbira kategorije }
    Stavek := 'select PROSTOR.NADSTROPJE, PROSTOR.PROSTOR_ID, PROSTOR.STATUS_PROSTOR, '+
                     'PROSTOR.TIP_PROSTOR_ID, PROSTOR.OZNAKA '+
                'from PROSTOR,TIP_PROSTOR '+
               'where TIP_PROSTOR.KATEGORIJA_ID = :Kateg '+
                ' and PROSTOR.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA '+
                ' and PROSTOR.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID '+
                ' and PROSTOR.OBRAT_ID = :Obrat '+
                ' and PROSTOR.VRSTA_PROSTORA<=:VRSTA '+
              ' order by PROSTOR.NADSTROPJE, PROSTOR.PROSTOR_ID';

    sqlSobe.SQL.Text := Stavek;
    sqlSobe.ParamByName('Kateg').asinteger:=IzbranaKat;
    sqlSobe.ParamByName('Obrat').asinteger:=TekociObrat;
    if cbPosebni.Checked then
      sqlSobe.ParamByName('Vrsta').asinteger:=1
    else
      sqlSobe.ParamByName('Vrsta').asinteger:=0;
    sqlSobe.Open;
  end
  else begin
    Stavek := 'select NADSTROPJE, PROSTOR_ID, STATUS_PROSTOR, TIP_PROSTOR_ID, OZNAKA '+
               ' from PROSTOR '+
              ' where OBRAT_ID=:OBRAT '+
                ' and VRSTA_PROSTORA<=:VRSTA '+
              ' order by NADSTROPJE, PROSTOR_ID';

    sqlSobe.SQL.Text := Stavek;
    sqlSobe.ParamByName('Obrat').asinteger:=TekociObrat;
    if cbPosebni.Checked then
      sqlSobe.ParamByName('Vrsta').asinteger:=1
    else
      sqlSobe.ParamByName('Vrsta').asinteger:=0;
    sqlsobe.Open;
  end;


  xkoor:=0;ykoor:=0;xmax:=1;
  while not(sqlSobe.EOF) do begin
    Nadstropje:=sqlSobeNADSTROPJE.asinteger;
    mreza.cells[xkoor,ykoor]:='N: '+inttostr(nadstropje);
    StatSobe := 0;
    while (nadstropje=sqlSobeNadstropje.asinteger)and(not(sqlsobe.EOF)) do begin
      xkoor:=xkoor+1;
      if xkoor mod (MaxCol+1) = 0 then begin
        ykoor:=ykoor+1;xkoor:=1;xmax:=MaxCol;
        mreza.cells[0,ykoor]:='';
        StatSobe := 0;
      end;

      if PrnOznakaSobe_prm AND cbOznaka.Checked AND (sqlSobeOZNAKA.AsString <> '') then
        Soba := sqlSobeOZNAKA.AsString
      else
        Soba := IntToStr(sqlSobe['PROSTOR_ID']);

      mreza.cells[xkoor,ykoor]:= Soba; // sqlSobePROSTOR_ID.asstring;
      gostov := 0;
      spol := 0;

      if cbOdhod.Checked then
        KontrolaOdhoda;

      if (sqlSobeSTATUS_PROSTOR.AsInteger<>1) AND ((gostov<>0)OR(spol<>0)) then begin  { rezervirava }
        StatSobe := (5*100)+ (gostov*10)+spol;
        {mreza.objects[xkoor,ykoor]:=TObject(Integer((5*100)+
                                                    (gostov*10)+spol));}
        Inc(St_Rez);
      end
      else if cbOdhod.Checked AND (sqlSobeSTATUS_PROSTOR.AsInteger<>1) AND (gostov=0) AND (spol=0) then begin
        if Je_Blokirana(lBlokOblika) then begin                                        { blokirana }
          if lBlokOblika=0 then
            StatSobe := (7*100)+ (gostov*10)+spol
          else
            StatSobe := (6*100)+ (gostov*10)+spol;
          {mreza.objects[xkoor,ykoor]:=TObject(Integer((6*100)+
                                                      (gostov*10)+spol));}
          Inc(St_Blok);
        end
        else if Je_Zakupljen then begin
          StatSobe := (9*100)+ (gostov*10)+spol;
          Inc(St_Zakup);
        end
        else begin                                                                     { prikaz statusa }
          StatSobe := (sqlSobeSTATUS_PROSTOR.AsInteger*100)+ (gostov*10)+spol;
          {mreza.objects[xkoor,ykoor]:=TObject(Integer((sqlSobeSTATUS_PROSTOR.AsInteger*100)+
                                                      (gostov*10)+spol));}
          case sqlSobeSTATUS_PROSTOR.AsInteger of
            0 :  Inc(St_Prost);
            1 :  begin
                   if cbOdhod.Checked AND (gostov=0) then begin
                     if spol=9 then
                       Inc(St_OdhRez)
                     else
                       Inc(St_Odhod);
                   end
                   else
                     Inc(St_Zased);
                 end;
            2,4: Inc(St_Umaz);
            else Inc(St_Out);
          end;
        end;
      end
      else begin                                                                       { prikaz statusa }
        StatSobe := (sqlSobeSTATUS_PROSTOR.AsInteger*100)+ (gostov*10)+spol;
        {mreza.objects[xkoor,ykoor]:=TObject(Integer((sqlSobeSTATUS_PROSTOR.AsInteger*100)+
                                                    (gostov*10)+spol));}
        case sqlSobeSTATUS_PROSTOR.AsInteger of
          0 :  Inc(St_Prost);
          1 :  begin
                 if cbOdhod.Checked AND (gostov=0) then begin
                   if spol=9 then
                     Inc(St_OdhRez)
                   else
                     Inc(St_Odhod);
                 end
                 else
                   Inc(St_Zased);
               end;
          2,4: Inc(St_Umaz);
          else Inc(St_Out);
        end;
      end;


      TPodatkiCelice(mreza.objects[xkoor,ykoor]).Free;
      lProstorId := sqlSobePROSTOR_ID.AsInteger;
      lCelica := TPodatkiCelice.Create(IntToStr(lProstorId), StatSobe);
      lCelica.ImaSaldo := dictSaldo.ContainsKey(lProstorId);
      lCelica.NeuporabnaDatumOK := dictNeuporab.ContainsKey(lProstorId);
      lCelica.ZasedStatus := dictZasedStatus.ContainsKey(lProstorId);
      lCelica.ProstStatus := dictProstStatus.ContainsKey(lProstorId);
      lCelica.ImaCNS := dictCNS.ContainsKey(lProstorId);
      lCelica.ImaKljuce := dictKljuci.ContainsKey(lProstorId);
      lCelica.JeZakupljena := dictZakup.ContainsKey(lProstorId);
      dictPripadnost.TryGetValue(lProstorId, lCelica.Pripadnost);
      dictNeMoti.TryGetValue(lProstorId, lCelica.NeMoti);
      mreza.objects[xkoor,ykoor]:=TObject(lCelica);


    {  if (sqlSobeSTATUS_PROSTOR.AsInteger=1) AND cbOdhod.Checked then
        KontrolaOdhoda;
      mreza.objects[xkoor,ykoor]:=TObject(Integer((sqlSobeSTATUS_PROSTOR.AsInteger*100)+
                                                  (gostov*10)+spol));  }
      sqlSobe.next;
    end;
    if xkoor>xmax then xmax:=xkoor;
    ykoor:=ykoor+1;
    xkoor:=0;
  end;
  xmax:=xmax+1;
  mreza.colcount:=xmax;
  mreza.rowcount:=ykoor;
  for xkoor := 0 to mreza.colcount - 1 do
    for ykoor := 0 to mreza.rowcount - 1 do
      if mreza.objects[xkoor, ykoor] = nil then
        mreza.objects[xkoor, ykoor] := TObject(TPodatkiCelice.Create('0', 0));

  sqlsobe.close;
  sqlZasedene.close;
  sqlBlokirane.Close;
  sqlZakupSobe.Close;
  sqlCNS.Close;
  sqlKljuci.Close;
  sqlPripadnost.Close;
  sqlNeMoti.Close;
  sqlNeuporab.Close;
  sqlZasedStatus.Close;
  sqlProstStatus.Close;
  sqlSaldo.Close;

  oknosobe.text:='';
  activecontrol:=mreza;

  Label12.Caption := IntToStr(St_Zased);
  Label13.Caption := IntToStr(St_Prost);
  Label14.Caption := IntToStr(St_Umaz);
  Label15.Caption := IntToStr(St_OdhRez);
  Label16.Caption := IntToStr(St_Rez);
  Label17.Caption := IntToStr(St_Blok);

  if Pavsal_prm then
    Label23.Caption := IntToStr(St_Zakup)
  else if Prosta_StatusSobe_prm then begin
    Label13.Caption := IntToStr(St_Prost-St_Brezhib);
    Label23.Caption := IntToStr(St_Brezhib);
  end;

  Label18.Caption := IntToStr(St_Out);
  Label20.Caption := IntToStr(St_Odhod);

  Timer1.Enabled := true;
  finally
    dictSaldo.Free;
    dictNeuporab.Free;
    dictZasedStatus.Free;
    dictProstStatus.Free;
    dictCNS.Free;
    dictKljuci.Free;
    dictZakup.Free;
    dictPripadnost.Free;
    dictNeMoti.Free;
    dictBlokirane.Free;
    dictZasedene.Free;
    if mreza.HandleAllocated then
    begin
      SendMessage(mreza.Handle, WM_SETREDRAW, 1, 0);
      mreza.Invalidate;
    end;
  end;
end;

procedure TdlgHotel.FormActivate(Sender: TObject);
begin
//  inherited;
  if WinMinimizePlahta_prm then
    Self.BorderIcons := Self.BorderIcons - [biMinimize]
  else
    Self.BorderIcons := Self.BorderIcons + [biMinimize];


  PostaviSobe;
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

procedure TdlgHotel.mrezaDrawCell(Sender: TObject; Col, Row: Integer;
  Rect: TRect; State: TGridDrawState);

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


  procedure ObdelajPoNovem;    // DELAJ PO NOVEM
  var
    lPodatki:TPodatkiCelice;
    odhod:boolean;

            procedure DrawCellTextNew;
            var
              S: string;
            begin

              S := (Sender as TStringGrid).Cells[Col, Row];
              with Sender as TStringGrid do
                begin
//                  Canvas.Font.Color := clBlack;

                  if (S<>'') AND cbOdhod.Checked AND (lPodatki.statussobe=1) AND (not odhod) AND (lPodatki.spol<>9) then begin
                    if (DefaultZaseda_prm='D') OR (lPodatki.spol in [1,2]) then begin
                      S := S + ' /'+IntToStr(lPodatki.gostov);

                      case lPodatki.Spol of
                        1 : S := S + 'm';
                        2 : S := S + 'ž';
                      end;
                    end;
                  end;
              {    if (DefaultZaseda_prm='D') AND
                     (S<>'') AND cbOdhod.Checked AND (statussobe=1) AND (not odhod) AND
                     (spol in [1,2]) then begin
                    S := S + ' /'+IntToStr(gostov);
                    case Spol of
                      1 : S := S + 'm';
                      2 : S := S + 'ž';
                    end;
                  end;   }

                  Canvas.Font.Size := 8;
                  if (not odhod) and (lPodatki.spol=9) then begin
                    Canvas.Font.Style := [fsBold,{fsItalic,}fsStrikeOut];
                    Canvas.Font.Size := 10;
                    S := ' '+S+' ! ';
                  end
// test                 else if odhod and (lPodatki.spol<>0) then begin
//                    Canvas.Font.Style := [fsBold,fsItalic];
//                    {Canvas.Font.Size := 10;}
//                  end
                  else if odhod then begin
                    Canvas.Font.Style := [fsBold,fsItalic,fsUnderline];
                    {Canvas.Font.Size := 10;}
                  end
                  else begin
                    Canvas.Font.Style := [fsBold];
                    {Canvas.Font.Size := 10;}
                  end;
//                  ExtTextOut(Canvas.Handle, Rect.Left + 4, Rect.Top + 8, ETO_CLIPPED or                    ETO_OPAQUE, @Rect, PChar(S), Length(S), nil);
                end;
            end;

            function KontroPrisotnostiNew(const pPrivzetaBarva: TColor): TColor;
            begin
              Result := pPrivzetaBarva;
              {dmSQL.Query('select PRISOTNOST from ROS_CNSHR ' +
                          ' where SOBA_ID='+(Sender as TStringGrid).Cells[Col, Row], 'dbRecepc');
                            ' and REZIM>1 '
              if not dmSQL.Prazno then
                if dmSQL.SQL.FieldByName('PRISOTNOST').AsInteger = 0 then}

              try
                if lPodatki.ImaCNS then
                {if sqlCNS.Locate('SOBA_ID',(Sender as TStringGrid).Cells[Col, Row],[]) then}
                  {if statussobe=1
                    Barva := $00948AE6{ $008080FF}

                  case lPodatki.statussobe of
                    1   : result := $00948AE6;
                    0,2,4 : result := $00D7FFD7;    { prosta } { neoèišèena }
                    3   : result := $00AEAEAE;    { neuporabna }
                    5   : result := $00E8E800;    { rezervirana }
                    6,7 : result := $00E8E800;    { blokirana }
                    9   : result := $00FF8000;       { zakupljena }
                  end;
              except
              end;
            end;


  var
    liVisina,liSirina: Integer; //sprotno racunanje velikosti kvadrata
    lRectInside,
    lrect:Trect;
    ltmpFont:TFont;
    i,j,k:integer;
    lbIstaSoba:boolean;
    lPodatki1:TPodatkiCelice;
    liSobaZac:Integer;
    lsSoba,lsSoba1:String;
    rectT:Trect;


      liGridxKon,
      liGridxZac,
      liGridYKon,
      liGridYZac:Integer;

    liXZac,
    liXKon,
    liYZac,
    liYKon:Integer;
    Niz:String;

    lsLevoZg,               //izpisi podatakov v celici
    lsDesnoZg,
    lsSredina,
    lsSpodaj    :string;

  begin
    rectT:=Rect;
    lbIstaSoba:=false;



    with Mreza do//ugotovi vidni del Mreže
    begin
      liGridxKon:=LeftCol+VisibleColCount;
      liGridxZac:=LeftCol;
      liGridYKon:=TopRow+VisibleRowCount-1;
      liGridYZac:=TopRow;
    end;
        lPodatki:=TPodatkiCelice(Mreza.Objects[col,row]);

        if (col>Mreza.FixedCols-1) and (row>Mreza.FixedRows-1) then
        begin
          if (Assigned(lPodatki)) then// and (lPodatki.yZac>=Mreza.FixedRows) then  //todo: pogoj za izris je lahko prijava?

              //barve notranjosti celice
          with TDrawGrid(sender).canvas do
          try

              with VseBarve do  //nastavitve barv glede na status celice!
              case lPodatki.StatusSobe of
                0: begin
                     if ( (Sender as TStringGrid).Cells[Col, Row]='' )then
                     begin
                       Brush.Color:=BarveHotel[1].FillRectC;
                       Pen.Color:=BarveHotel[1].RectangleC;
                       Font:=BarveHotel[1].Font;
                     end
                     else begin
                       Brush.Color:=BarveHotel[2].FillRectC;
                       Pen.Color:=BarveHotel[2].RectangleC;
                       Font:=BarveHotel[2].Font;
                     end;
                   end;
                1: begin
                     if cbOdhod.Checked then
                     begin
                       odhod:=lPodatki.Gostov=0;
                       if odhod and (lPodatki.spol=9) then
                       begin                      { odhodi in rezervacija }
                         Brush.Color:=BarveHotel[9].FillRectC;
                         Pen.Color:=BarveHotel[9].RectangleC;
                         Font:=BarveHotel[9].Font;
                       end
                       else if odhod then
                       begin                      { V odhodu }
                         Brush.Color:=BarveHotel[8].FillRectC;
                         Pen.Color:=BarveHotel[8].RectangleC;
                         Font:=BarveHotel[8].Font;
                       end
                       else if (not odhod) and (lPodatki.spol=9) then
                       begin                    { konflikt - zasedena in rezervacija }
                         Brush.Color:=BarveHotel[10].FillRectC;
                         Pen.Color:=BarveHotel[10].RectangleC;
                         Font:=BarveHotel[10].Font;
                       end
                       else begin
                         Brush.Color:=BarveHotel[3].FillRectC;
                         Pen.Color:=BarveHotel[3].RectangleC;
                         Font:=BarveHotel[3].Font;
                       end;
                     end
                     else begin
                       Brush.Color:=BarveHotel[3].FillRectC;
                       Pen.Color:=BarveHotel[3].RectangleC;
                       Font:=BarveHotel[3].Font;
                     end;

                     if (CheckCNS_prm=1) AND BarvajPrisotnost_prm then
                        Brush.Color:=KontroPrisotnostiNew(Brush.Color);
                   end;

                2,4: begin Brush.Color:=BarveHotel[4].FillRectC;  Pen.Color:=BarveHotel[4].RectangleC; Font:=BarveHotel[4].Font end;//neoèišèeno
                3,8: begin Brush.Color:=BarveHotel[7].FillRectC;  Pen.Color:=BarveHotel[7].RectangleC; Font:=BarveHotel[7].Font end;//neuporabna
                5:   begin Brush.Color:=BarveHotel[5].FillRectC;  Pen.Color:=BarveHotel[5].RectangleC; Font:=BarveHotel[5].Font end;//rezervirana
                6,7: begin Brush.Color:=BarveHotel[6].FillRectC;  Pen.Color:=BarveHotel[6].RectangleC; Font:=BarveHotel[6].Font end;//blokirana
                9:   begin Brush.Color:=BarveHotel[11].FillRectC; Pen.Color:=BarveHotel[11].RectangleC; Font:=BarveHotel[11].Font end;//zakupljena

                else begin
                  Brush.Color:=BarveHotel[1].FillRectC;
                  Pen.Color:=BarveHotel[1].RectangleC;
                  Font:=BarveHotel[1].Font;
                end;
              end;//with case

             if (lpodatki.statussobe in [0,2,3,4,5,6,7,9]) AND (CheckCNS_prm=1) AND BarvajPrisotnost_prm then
               Brush.Color:=KontroPrisotnostiNew(Brush.Color);


//             DrawCellTextNew;
                with (sender as TDrawGrid).Canvas do
                if (not odhod) and (lPodatki.spol=9) then begin
                  Font.Style := Font.Style + [fsStrikeOut];
                  Font.Size := 10;
                end
                else if odhod then begin
                  Font.Style := Font.Style + [fsItalic, fsUnderline];
                end;



             Pen.Width:=penwidth;

            //koordinate za izris
            liXZac:=rect.Left;
            liXKon:=rect.Right;
            liYZac:=rect.Top;
            liYKon:=rect.Bottom;

             if (mreza.col=col) and (mreza.row=row) then //kliknjena celica: samo obroba iz nastavitev
             with VseBarve do
             begin
               Pen.Width:=penwidth+1;
               Pen.Color:=BarveHotel[0].RectangleC;
               Rectangle(liXZac+1,liYZac+1,liXKon-1,liYKon-1);
             end
             else
               Rectangle(liXZac,liYZac,liXKon,liYKon);//okvir po nastavitvah

       //popravki .. da je lep okvir, sicer naslednje in spodnja celica prerišeta
            if (col-1=mreza.col) and (row=mreza.row) then
            with VseBarve do
            begin
              pen.color:=BarveHotel[0].RectangleC;
              Polyline([Point(RectT.Left,RectT.Top),
                        Point(RectT.Left,RectT.Bottom)])

            end;

            if (col=mreza.col) and (row-1=mreza.row) then  //nariši èrto zgoraj ker jo cicer prekrije
            with VseBarve do
            begin
              pen.color:=BarveHotel[0].RectangleC;
              Polyline([Point(RectT.Left,RectT.Top),
                        Point(RectT.right,RectT.top)])

            end;


            Niz:=lPodatki.Soba;

            lsLevoZg:=lPodatki.Soba;
            lsDesnoZg:=inttostr(lPodatki.Gostov);
            lsSredina:=lPodatki.ImeGosta;
            lsSpodaj:=lPodatki.Opomba;


            with (sender as TDrawGrid).Canvas do
            begin
              lrect.TopLeft :=Mreza.CellRect(lixZac,liyzac).TopLeft;
              lrect.BottomRight:=Mreza.CellRect(lixKon,liykon).BottomRight;
              lrect:=Rect;
              //zoži rectagnle za debelino obrobe
              lrect.top:=lrect.top+trunc(pen.width);
              lrect.Bottom:=lrect.Bottom-trunc(pen.width)-1;
              lrect.Left:=lrect.Left+Pen.Width;
              lrect.Right:=lrect.Right-Pen.Width-1;


              if not ( (Sender as TStringGrid).Cells[Col, Row]='' )then
              with (sender as TDrawGrid).Canvas do
              begin


                //Rectangle(lrect.Left,lrect.Top,lrect.Right,lrect.Bottom);

                fillrect (lrect);

                //tukaj pa delitev kvadrata na veè polj
                lRectInside.Bottom:=trunc(lRectInside.Bottom);

                liVisina:=abs(trunc((lrect.top-lrect.bottom)/3));
                liSirina:=abs(trunc(lrect.left-lrect.right));

   //levo zgoraj
                lRectInside.left:=lrect.left;
                lRectInside.top:=lrect.top;
                lRectInside.bottom:=lRectInside.top+liVisina;
                lRectInside.Right:=lRectInside.Left+trunc(liSirina*(2/3));

                TextRect(lRectInside,lRectInside.Left+PremikCenterH(lRectInside,lsLevoZg) ,lRectInside.Top+PremikCenterV(lRectInside) ,lsLevoZg);


  //desno zgoraj
                lRectInside.left:=lRectInside.right;
  //              lRectInside.top:=lrect.top;
  //              lRectInside.bottom:=lRectInside.top+liVisina;
                lRectInside.Right:=lRect.right;

                TextRect(lRectInside,lRectInside.Left+PremikCenterH(lRectInside,lsDesnoZg) ,lRectInside.Top+PremikCenterV(lRectInside) ,lsDesnoZg);

  //sredina
                lRectInside.left:=lrect.left;
                lRectInside.top:=lRectInside.bottom;
                lRectInside.bottom:=lRectInside.top+liVisina;
                lRectInside.Right:=lrect.Right;

                TextRect(lRectInside,lRectInside.Left+PremikCenterH(lRectInside,lsSredina) ,lRectInside.Top+PremikCenterV(lRectInside) ,lsSredina);


 //spodaj
                lRectInside.left:=lrect.left;
                lRectInside.top:=lRectInside.bottom;
                lRectInside.bottom:=lRect.bottom;
  //              lRectInside.Right:=lrect.Right;

                TextRect(lRectInside,lRectInside.Left+PremikCenterH(lRectInside,lsSpodaj) ,lRectInside.Top+PremikCenterV(lRectInside) ,lsSpodaj);

              end;//with
            end;//with

          except
            on e:exception do  //èe pride do napake jo oznaèi na grid!
            if GExceptionShow then
            with (sender as TDrawGrid).Canvas do
            begin
              Brush.Color:=barvardeca;
              font.color:=clWhite;
              FillRect(rectT);
              Textrect(rectT,rectT.Left,rectt.Top,e.message);
            end;

          end;// if if with try
exit;
        end//if (col>Mreza.FixedCols-1) and (row>Mreza.FixedRows-1) then
        else with (sender as TDrawGrid).Canvas do
        begin
          Brush.Color := clWhite;
//          Brush.Color := clgray;
          FillRect(Rect);
          Pen.color:=clBlack;
          rectangle(rect.left,rect.top,rect.right,rect.bottom);
          Textrect(Rect,Rect.left,Rect.top,(sender as TStringGrid).cells[0,row]);
        end;
  end;//odelajponovem


var
  Barva : TColor;
  statussobe:integer;
  odhod : boolean;
  pripadnost, NeMoti : string;
  gostov,spol : integer;
  TekstBarva : TColor;
  TekstStyle : TFontStyles;
  TekstSize : Integer;
  TekstName : TFontName;


  function ObstajaSaldo : boolean;
  begin
    Result := false;
    if TPodatkiCelice(mreza.Objects[Col,Row])<>nil then
      Result := TPodatkiCelice(mreza.Objects[Col,Row]).ImaSaldo;
  end;

  function NeuporabnaOK : boolean;
  begin
    Result := (TPodatkiCelice(mreza.Objects[Col,Row])<>nil) AND TPodatkiCelice(mreza.Objects[Col,Row]).NeuporabnaDatumOK;
  end;

  function ZasedStatusOK : boolean;
  begin
    Result := false;
    if Zasedena_StatusSobe_prm and (TPodatkiCelice(mreza.Objects[Col,Row])<>nil) then
      Result := TPodatkiCelice(mreza.Objects[Col,Row]).ZasedStatus;
  end;

  function ProstStatusOK : boolean;
  begin
    Result := false;
    if Prosta_StatusSobe_prm and (TPodatkiCelice(mreza.Objects[Col,Row])<>nil) then
      Result := TPodatkiCelice(mreza.Objects[Col,Row]).ProstStatus;
  end;


  procedure DrawCellText;
  var
    S: string;
    I : integer;
  begin
    S := (Sender as TStringGrid).Cells[Col, Row];
    with Sender as TStringGrid do
      begin

        Canvas.Font.Color := TekstBarva;

        if (S<>'') AND cbOdhod.Checked AND (statussobe=1) AND (not odhod) AND (spol<>9) then begin
          if (DefaultZaseda_prm='D') OR (spol in [1,2]) then begin
            S := S + ' /'+IntToStr(gostov);

            case Spol of
              1 : S := S + 'm';
              2 : S := S + 'ž';
            end;
          end;
        end;
    {    if (DefaultZaseda_prm='D') AND
           (S<>'') AND cbOdhod.Checked AND (statussobe=1) AND (not odhod) AND
           (spol in [1,2]) then begin
          S := S + ' /'+IntToStr(gostov);
          case Spol of
            1 : S := S + 'm';
            2 : S := S + 'ž';
          end;
        end;   }

        Canvas.Font.Name := TekstName;
        Canvas.Font.Size := TekstSize;
        Canvas.Font.Style := TekstStyle;
        if (not odhod) and (spol=9) then begin
          Canvas.Font.Style := Canvas.Font.Style + [fsStrikeOut];
          Canvas.Font.Size := 10;
          S := ' '+S+' ! ';
        end
        else if odhod then begin
          Canvas.Font.Style := Canvas.Font.Style + [fsItalic, fsUnderline];
        end;

        if ObstajaSaldo then begin
          Canvas.Font.Style := Canvas.Font.Style + [fsItalic, fsUnderline];
          S := S+' ! ';
        end;

        ExtTextOut(Canvas.Handle, Rect.Left + 4, Rect.Top + 8, ETO_CLIPPED or
          ETO_OPAQUE, @Rect, PChar(S), Length(S), nil);

        if (statussobe=1) and (pripadnost<>'') then begin
          Canvas.Font.Size := CelM_FontSize_prm;
          Canvas.Font.Style := [];

          for I := 0 to 2 do begin
            S := copy(AnsiLowerCase(pripadnost),I*3+1,3);
            ExtTextOut(Canvas.Handle, Rect.right - 20{Rect.Left + 32}, Rect.Top + I*11, ETO_CLIPPED or
              ETO_OPAQUE, nil, PChar(S), Length(S), nil);
          end;

  {        S := pripadnost;
          ExtTextOut(Canvas.Handle, Rect.Left + 34, Rect.Top + 0, ETO_CLIPPED or
            ETO_OPAQUE, nil, PChar(S), Length(S), nil);
         { ExtTextOut(Canvas.Handle, Rect.Left + 34, Rect.Top + 11, ETO_CLIPPED or
            ETO_OPAQUE, nil, PChar(S), Length(S), nil);
          ExtTextOut(Canvas.Handle, Rect.Left + 34, Rect.Top + 22, ETO_CLIPPED or
            ETO_OPAQUE, nil, PChar(S), Length(S), nil);  }
        end;

        if (statussobe in [0,1,2,3,4,5,6,7,9]) and (NeMoti<>'') then begin
          Canvas.Font.Size := CelM_FontSize_prm;
          Canvas.Font.Style := [];

          S := NeMoti;
          ExtTextOut(Canvas.Handle, Rect.Left + 4, Rect.Bottom - 14, ETO_CLIPPED or
            ETO_OPAQUE, nil, PChar(S), Length(S), nil);
        end;

      end;
  end;

(* test
  procedure NapolniSliko;
  var
    Bitmap: TBitmap;
  begin
    with Sender as TStringGrid do
      with Canvas do begin
        Bitmap := TBitmap.Create;
        try
          Bitmap.LoadFromFile(ExeFilePath + AppIcon_prm);

          Brush.Bitmap := Bitmap;
        finally
//          Brush.Bitmap := nil;
          Bitmap.Free;
        end;
      end;
  end;
*)

  procedure KontrolaOdhoda;
  begin
    {dmSQL.Query('select ZASEDENO from INVERTI ' +
                ' where OBRAT_ID='+IntToStr(TekociObrat) +
                  ' AND PROSTOR_ID='+(Sender as TStringGrid).Cells[Col, Row] +
                  ' AND DATUM='+FormatSQLDate(Date), 'dbRecepc');

    if not dmSQL.Prazno then
      if dmSQL.SQL.FieldByName('ZASEDENO').AsInteger = 0 then
        odhod := true
      else
        gostov := dmSQL.SQL.FieldByName('ZASEDENO').AsInteger;}

    gostov := (TPodatkiCelice(mreza.Objects[Col,Row]).Status div 10) mod 10;
    if gostov > 0 then
    begin
      gostov:=gostov;
    end;
    spol := TPodatkiCelice(mreza.Objects[Col,Row]).Status mod 10;
    {gostov := (Integer((Sender as TStringGrid).Objects[Col,Row]) div 10) mod 10;
    spol := Integer((Sender as TStringGrid).Objects[Col,Row]) mod 10;}
    odhod := gostov = 0;

    if odhod and (spol=9) then
    begin
      Barva := VseBarve.BarveHotel[9].FillRectC;
      if VseBarve.BarveHotel[9].Font <> nil then
        TekstBarva := VseBarve.BarveHotel[9].Font.Color;
        TekstStyle := VseBarve.BarveHotel[9].Font.Style;
        if (VseBarve.BarveHotel[9].Font.Size > 0) and (VseBarve.BarveHotel[9].Font.Size <> 8) then TekstSize := VseBarve.BarveHotel[9].Font.Size else TekstSize := Cel_FontSize_prm;
        TekstName := VseBarve.BarveHotel[9].Font.Name;
    end
    else if odhod then
    begin
      Barva := VseBarve.BarveHotel[8].FillRectC;
      if VseBarve.BarveHotel[8].Font <> nil then
        TekstBarva := VseBarve.BarveHotel[8].Font.Color;
        TekstStyle := VseBarve.BarveHotel[8].Font.Style;
        if (VseBarve.BarveHotel[8].Font.Size > 0) and (VseBarve.BarveHotel[8].Font.Size <> 8) then TekstSize := VseBarve.BarveHotel[8].Font.Size else TekstSize := Cel_FontSize_prm;
        TekstName := VseBarve.BarveHotel[8].Font.Name;
    end
    else if (not odhod) and (spol=9) then
    begin
      Barva := VseBarve.BarveHotel[10].FillRectC;
      if VseBarve.BarveHotel[10].Font <> nil then
        TekstBarva := VseBarve.BarveHotel[10].Font.Color;
        TekstStyle := VseBarve.BarveHotel[10].Font.Style;
        if (VseBarve.BarveHotel[10].Font.Size > 0) and (VseBarve.BarveHotel[10].Font.Size <> 8) then TekstSize := VseBarve.BarveHotel[10].Font.Size else TekstSize := Cel_FontSize_prm;
        TekstName := VseBarve.BarveHotel[10].Font.Name;
    end;
  end;

  procedure KontroPrisotnosti;
  begin
    {dmSQL.Query('select PRISOTNOST from ROS_CNSHR ' +
                ' where SOBA_ID='+(Sender as TStringGrid).Cells[Col, Row], 'dbRecepc');
                  ' and REZIM>1 '
    if not dmSQL.Prazno then
      if dmSQL.SQL.FieldByName('PRISOTNOST').AsInteger = 0 then}

    try
      if (TPodatkiCelice(mreza.Objects[Col,Row])<>nil) and TPodatkiCelice(mreza.Objects[Col,Row]).ImaCNS then
      {if sqlCNS.Locate('SOBA_ID',(Sender as TStringGrid).Cells[Col, Row],[]) then}
        {if statussobe=1
          Barva := $00948AE6{ $008080FF}

        case statussobe of
          1   : Barva := $00948AE6;
          0,2,4 : Barva := $00D7FFD7;    { prosta } { neoèišèena }
          3   : Barva := $00AEAEAE;    { neuporabna }
          5   : Barva := $00E8E800;    { rezervirana }
          6,7 : Barva := $00E8E800;    { blokirana }
          9   : Barva := $00FF8080;       { zakupljena }
        end;
    except
    end;
  end;

  procedure KontrolaKljuci;
  begin
    try
      if (TPodatkiCelice(mreza.Objects[Col,Row])<>nil) and TPodatkiCelice(mreza.Objects[Col,Row]).ImaKljuce then
        case statussobe of
          1   : Barva := $00948AE6;
          0,2,4 : Barva := $00D7FFD7;    { prosta } { neoèišèena }
          3   : Barva := $00AEAEAE;    { neuporabna }
          5   : Barva := $00E8E800;    { rezervirana }
          6,7 : Barva := $00E8E800;    { blokirana }
          9   : Barva := $00FF8080;       { zakupljena }
        end;
    except
    end;
  end;

  procedure KontrolaPripadnosti;
  begin
    pripadnost := '';
    try
      if TPodatkiCelice(mreza.Objects[Col,Row])<>nil then
        pripadnost := TPodatkiCelice(mreza.Objects[Col,Row]).Pripadnost;
    except
    end;
  end;

  procedure KontrolaNeMoti;
  begin
    NeMoti := '';
    try
      if TPodatkiCelice(mreza.Objects[Col,Row])<>nil then
        NeMoti := TPodatkiCelice(mreza.Objects[Col,Row]).NeMoti;
    except
    end;
  end;

  procedure KontrolaPavsal;
  begin
    try
      if (TPodatkiCelice(mreza.Objects[Col,Row])<>nil) and TPodatkiCelice(mreza.Objects[Col,Row]).JeZakupljena then
        Barva := $00FF008C;  //$00948AE6;
    except
    end;
  end;


begin

  if HotelMreza_prm then
  begin
    ObdelajPoNovem;
    exit;
  end;

  odhod := false;
  gostov := 0;
  spol := 0;
  TekstBarva := clBlack;
  TekstStyle := [fsBold];
  TekstSize := Cel_FontSize_prm;
  TekstName := (Sender as TStringGrid).Font.Name;
  if Col>0 then
    begin
      try
        if(TPodatkiCelice(mreza.Objects[Col,Row])<>nil) then
        begin
          statussobe := TPodatkiCelice(mreza.Objects[Col,Row]).Status div 100;
        end
        else
        begin
          statussobe := 0;
          Barva := clSilver;
        end;
      except
        statussobe := 0;
        Barva := clSilver;
      end;
      {statussobe:=Integer((Sender as TStringGrid).Objects[Col,Row]) div 100;}

      if statussobe=0 then
        if (Sender as TStringGrid).Cells[Col, Row]='' then
        begin
          Barva := VseBarve.BarveHotel[1].FillRectC;
          if VseBarve.BarveHotel[1].Font <> nil then
            TekstBarva := VseBarve.BarveHotel[1].Font.Color;
            TekstStyle := VseBarve.BarveHotel[1].Font.Style;
            if (VseBarve.BarveHotel[1].Font.Size > 0) and (VseBarve.BarveHotel[1].Font.Size <> 8) then TekstSize := VseBarve.BarveHotel[1].Font.Size else TekstSize := Cel_FontSize_prm;
            TekstName := VseBarve.BarveHotel[1].Font.Name;
        end
        else begin
          Barva := VseBarve.BarveHotel[2].FillRectC;
          if VseBarve.BarveHotel[2].Font <> nil then
            TekstBarva := VseBarve.BarveHotel[2].Font.Color;
            TekstStyle := VseBarve.BarveHotel[2].Font.Style;
            if (VseBarve.BarveHotel[2].Font.Size > 0) and (VseBarve.BarveHotel[2].Font.Size <> 8) then TekstSize := VseBarve.BarveHotel[2].Font.Size else TekstSize := Cel_FontSize_prm;
            TekstName := VseBarve.BarveHotel[2].Font.Name;

          if Prosta_StatusSobe_prm AND ProstStatusOK then
            Barva := $00009B00; { prosta - Brezhibna }
        end
      else if statussobe=1 then begin
                                  Barva := VseBarve.BarveHotel[3].FillRectC;
                                  if VseBarve.BarveHotel[3].Font <> nil then
                                    TekstBarva := VseBarve.BarveHotel[3].Font.Color;
                                    TekstStyle := VseBarve.BarveHotel[3].Font.Style;
                                    if (VseBarve.BarveHotel[3].Font.Size > 0) and (VseBarve.BarveHotel[3].Font.Size <> 8) then TekstSize := VseBarve.BarveHotel[3].Font.Size else TekstSize := Cel_FontSize_prm;
                                    TekstName := VseBarve.BarveHotel[3].Font.Name;
                                  if cbOdhod.Checked then
                                    KontrolaOdhoda;

                                  if (CheckCNS_prm=1) AND BarvajPrisotnost_prm then
                                    KontroPrisotnosti;

                                  if Pavsal_prm then
                                    KontrolaPavsal;

                                  if Zasedena_StatusSobe_prm AND ZasedStatusOK then
                                  begin
                                    Barva := $001585FF;
                                    TekstBarva := clWhite;
                                  end;

                                  if ShowPripadnost_prm then
                                    KontrolaPripadnosti;

                                end
      else if statussobe=2 then begin
                                  Barva := VseBarve.BarveHotel[4].FillRectC;
                                  if VseBarve.BarveHotel[4].Font <> nil then
                                    TekstBarva := VseBarve.BarveHotel[4].Font.Color;
                                    TekstStyle := VseBarve.BarveHotel[4].Font.Style;
                                    if (VseBarve.BarveHotel[4].Font.Size > 0) and (VseBarve.BarveHotel[4].Font.Size <> 8) then TekstSize := VseBarve.BarveHotel[4].Font.Size else TekstSize := Cel_FontSize_prm;
                                    TekstName := VseBarve.BarveHotel[4].Font.Name;
                                end
      else if statussobe=4 then begin
                                  Barva := $00168CF8;          { urgentno èišèenje }
                                  if VseBarve.BarveHotel[4].Font <> nil then
                                    TekstBarva := VseBarve.BarveHotel[4].Font.Color;
                                    TekstStyle := VseBarve.BarveHotel[4].Font.Style;
                                    if (VseBarve.BarveHotel[4].Font.Size > 0) and (VseBarve.BarveHotel[4].Font.Size <> 8) then TekstSize := VseBarve.BarveHotel[4].Font.Size else TekstSize := Cel_FontSize_prm;
                                    TekstName := VseBarve.BarveHotel[4].Font.Name;
                                end
      else if statussobe=5 then begin
                                  Barva := VseBarve.BarveHotel[5].FillRectC;
                                  if VseBarve.BarveHotel[5].Font <> nil then
                                    TekstBarva := VseBarve.BarveHotel[5].Font.Color;
                                    TekstStyle := VseBarve.BarveHotel[5].Font.Style;
                                    if (VseBarve.BarveHotel[5].Font.Size > 0) and (VseBarve.BarveHotel[5].Font.Size <> 8) then TekstSize := VseBarve.BarveHotel[5].Font.Size else TekstSize := Cel_FontSize_prm;
                                    TekstName := VseBarve.BarveHotel[5].Font.Name;
                                end
      else if statussobe=6 then begin
                                  Barva := VseBarve.BarveHotel[6].FillRectC;
                                  if VseBarve.BarveHotel[6].Font <> nil then
                                    TekstBarva := VseBarve.BarveHotel[6].Font.Color;
                                    TekstStyle := VseBarve.BarveHotel[6].Font.Style;
                                    if (VseBarve.BarveHotel[6].Font.Size > 0) and (VseBarve.BarveHotel[6].Font.Size <> 8) then TekstSize := VseBarve.BarveHotel[6].Font.Size else TekstSize := Cel_FontSize_prm;
                                    TekstName := VseBarve.BarveHotel[6].Font.Name;
                                end
      else if statussobe=7 then begin
                                  Barva := VseBarve.BarveHotel[6].FillRectC;
                                  if VseBarve.BarveHotel[6].Font <> nil then
                                    TekstBarva := VseBarve.BarveHotel[6].Font.Color;
                                    TekstStyle := VseBarve.BarveHotel[6].Font.Style;
                                    if (VseBarve.BarveHotel[6].Font.Size > 0) and (VseBarve.BarveHotel[6].Font.Size <> 8) then TekstSize := VseBarve.BarveHotel[6].Font.Size else TekstSize := Cel_FontSize_prm;
                                    TekstName := VseBarve.BarveHotel[6].Font.Name;
                                end
      else if statussobe=9 then begin
                                  Barva := VseBarve.BarveHotel[11].FillRectC;
                                  if VseBarve.BarveHotel[11].Font <> nil then
                                    TekstBarva := VseBarve.BarveHotel[11].Font.Color;
                                    TekstStyle := VseBarve.BarveHotel[11].Font.Style;
                                    if (VseBarve.BarveHotel[11].Font.Size > 0) and (VseBarve.BarveHotel[11].Font.Size <> 8) then TekstSize := VseBarve.BarveHotel[11].Font.Size else TekstSize := Cel_FontSize_prm;
                                    TekstName := VseBarve.BarveHotel[11].Font.Name;
                                end
      else if statussobe=3 then begin
                                  if NeuporabnaOK then
                                  begin
                                    Barva := VseBarve.BarveHotel[7].FillRectC;
                                    if VseBarve.BarveHotel[7].Font <> nil then
                                      TekstBarva := VseBarve.BarveHotel[7].Font.Color;
                                      TekstStyle := VseBarve.BarveHotel[7].Font.Style;
                                      if (VseBarve.BarveHotel[7].Font.Size > 0) and (VseBarve.BarveHotel[7].Font.Size <> 8) then TekstSize := VseBarve.BarveHotel[7].Font.Size else TekstSize := Cel_FontSize_prm;
                                      TekstName := VseBarve.BarveHotel[7].Font.Name;
                                  end
                                  else begin
                                    Barva := $004D4D4D;  { neuporabna brez datumske oznake}
                                    TekstBarva := clWhite;
                                  end;
                                end
      else begin
        Barva := VseBarve.BarveHotel[7].FillRectC;
        if VseBarve.BarveHotel[7].Font <> nil then
          TekstBarva := VseBarve.BarveHotel[7].Font.Color;
          TekstStyle := VseBarve.BarveHotel[7].Font.Style;
          if (VseBarve.BarveHotel[7].Font.Size > 0) and (VseBarve.BarveHotel[7].Font.Size <> 8) then TekstSize := VseBarve.BarveHotel[7].Font.Size else TekstSize := Cel_FontSize_prm;
          TekstName := VseBarve.BarveHotel[7].Font.Name;
      end;

      if (TPodatkiCelice(mreza.Objects[Col,Row])<>nil) AND (statussobe in [0,2,3,4,5,6,7,9]) AND (CheckCNS_prm=1) AND BarvajPrisotnost_prm then
        KontroPrisotnosti;

      if (TPodatkiCelice(mreza.Objects[Col,Row])<>nil) AND (statussobe in [0,1,2,3,4,5,6,7,9]) AND (Predpripravakljuev1.Visible) AND BarvajKljuci_prm then
        KontrolaKljuci;

      if (TPodatkiCelice(mreza.Objects[Col,Row])<>nil) AND (statussobe in [0,1,2,3,4,5,6,7,9]) AND ShowNeMoti_prm then
        KontrolaNeMoti;

      if gdFocused in State then
      begin
        if VseBarve.BarveHotel[0].FillRectC <> clNone then
          Barva := VseBarve.BarveHotel[0].FillRectC
        else
          Barva := PotemniBarvo(Barva, 15);
      end;

      with Sender as TStringGrid do
        with Canvas do
          begin
            Brush.Style := bsSolid;
            Brush.Color := Barva;
            FillRect(Rect);
          end;
      DrawCellText;
      if gdFocused in State then
      with Sender as TStringGrid do
        with Canvas do
        begin
          Brush.Style := bsClear;
          Pen.Color := VseBarve.BarveHotel[0].RectangleC;
          Pen.Width := 3;
          with Rect do
            Rectangle(Left+1,Top+1,Right-1,Bottom-1);
          Brush.Style := bsSolid;
        end;
    end
  else with Sender as TStringGrid do
    with Canvas do begin
      Brush.Color := $00D6D6D6;
//      Brush.Color := clgray;
//      Brush.Color := clWhite;
      FillRect(Rect);
      DrawCellText;
    end;
end;

procedure TdlgHotel.mrezaDblClick(Sender: TObject);
var soba,err:integer;
begin
  inherited;
  if Prijava_BlokiranaSoba_prm then
    btnBlokClick(Self)
  else
    NovaPrijava;
end;

procedure TdlgHotel.mrezaKeyPress(Sender: TObject; var Key: Char);
var tip,status,nadstropje,i,j : integer;
    Lega : string;
begin
  inherited;
(*  if key in ['0'..'9'] then begin
    oknosobe.text:=oknosobe.text+key;
    if SobaObstaja(TekociObrat,9,strtoint(OknoSobe.text),tip,status,nadstropje,Lega) then begin
      for i:= 0 to mreza.colcount do
        for j:= 0 to mreza.rowcount do begin
          if TPodatkiCelice(mreza.Objects[i,j]).Soba = oknosobe.text then begin
          {if mreza.cells[i,j]=oknosobe.text then begin}
                                                   mreza.row:=j;
                                                   mreza.col:=i;
                                                   exit;
                                                 end;
      end;
    end;
  end
  else *)
//  if Key in [' '..#126,'Š','š','Ž','ž','È','è','Æ','æ','Ð','ð','ä','Ä','ö','Ö','ü','Ü'] then begin
  if (Key <> #8) AND (Key <> Chr(27)) then begin
    oknosobe.text:=oknosobe.text+key;

    if IsNumber(oknosobe.text) then begin
      for i:= 1 to mreza.colcount-1 do
        for j:= 0 to mreza.rowcount-1 do begin
          if (TPodatkiCelice(mreza.Objects[i,j])<>nil) AND
             (TPodatkiCelice(mreza.Objects[i,j]).Soba = oknosobe.text) then begin
                                                   mreza.row:=j;
                                                   mreza.col:=i;
                                                   exit;
                                                 end;
      end;
    end
    else begin
      for i:= 1 to mreza.colcount-1 do
        for j:= 0 to mreza.rowcount-1 do begin
          if mreza.cells[i,j]=AnsiUpperCase(oknosobe.text) then begin
                                                   mreza.row:=j;
                                                   mreza.col:=i;
                                                   exit;
                                                 end;
        end;
    end;
  end;
end;

procedure TdlgHotel.cbOdhodClick(Sender: TObject);
begin
  inherited;
  if not InitFrm then
    PostaviSobe;
end;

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

procedure TdlgHotel.btnAjpesClick(Sender: TObject);
begin
  if eTurizem_prm AND eTurizemShowErr_prm then begin
    frmNapaka.Open_sqlNapaka;
    frmRecpMain.TimerAjpes.Enabled := false;

    frmNapaka.ShowModal;

    frmRecpMain.TimerAjpes.Enabled := true;

    frmNapaka.sqlNapaka.Close;
  end;
end;

procedure TdlgHotel.cbObratChange(Sender: TObject);
begin
  try
    Globals.TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
    if Oblika_rec_sob<>2 then
      dmOdjava.TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
    dmListe.TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
    RecpGlob.TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
    TekociNazivObrata := dmsql.lookup('SELECT NAZIV FROM STR_MESTO WHERE STR_MESTO_ID='+IntToStr(TekociObrat),'DBRECEPC');

    IzbranaKat := 0;
    if cbKategorija.Visible then
      with dmListe do begin
        KreirajSeznamKategorij(1, dmListe.TekociObrat,dmListe.TekociObrat);
        with cbKategorija do begin
          Items.Assign(SeznamKategorij);
          cbKategorija.ItemIndex := 0;
        end;
      end;

    StatusBar.Panels[0].text:='Obrat: '+TekociNazivObrata;
    PostaviSobe;
  except
  end;
end;

procedure TdlgHotel.cbKategorijaChange(Sender: TObject);
begin
  with dmListe do
    IzbranaKat := dmListe.SifraKategorijeIzPozicije(cbKategorija.ItemIndex);

  PostaviSobe;
end;

procedure TdlgHotel.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  CanClose := True;
end;



procedure TdlgHotel.SinhronizirajLegendo;

  procedure NastaviLabelo(pLabel: TLabel; pIdx: Integer);
  begin
    pLabel.Color := VseBarve.BarveHotel[pIdx].FillRectC;
    if VseBarve.BarveHotel[pIdx].Font <> nil then
    begin
      pLabel.Font.Color := VseBarve.BarveHotel[pIdx].Font.Color;
      pLabel.Font.Style := VseBarve.BarveHotel[pIdx].Font.Style - [fsBold];
      pLabel.Font.Size := 8;
      pLabel.Font.Quality := fqAntialiased;
    end;
  end;

begin
  NastaviLabelo(Label2, 3);   // Zasedena soba
  NastaviLabelo(Label3, 2);   // Prosta soba
  NastaviLabelo(Label4, 4);   // Neoèišèena soba
  NastaviLabelo(Label5, 5);   // Rezervirana soba
  NastaviLabelo(Label7, 9);   // Odhodi + rezervacija
  NastaviLabelo(Label8, 6);   // Blokirana soba
  NastaviLabelo(Label11, 7);  // Neuporabna
  NastaviLabelo(Label19, 8);  // V odhodu
  if Pavsal_prm then
    NastaviLabelo(Label22, 11); // Zakupljena soba
end;

procedure TdlgHotel.FormShow(Sender: TObject);
begin
//  inherited;

  btnPremesti.Enabled := Glob_PremestitevGosta;
  Premestitevgosta1.Enabled := Glob_PremestitevGosta;
// marjan 22.09.2018 panel8 = sobarice
  case Oblika_rec_sob of
    2 : begin
        Prijava1.Visible := false;
        Odjava1.Visible := false;
        Liste1.Visible := false;
        Rezervacije1.Visible := false;
        dlgHotel.gpmainsobarice(1);
//          Panel2.Visible := false;
//          Panel3.Visible := false;
//          Panel6.Visible := false;
//          Panel7.Visible := false;
//          Panel11.Visible := false;
//          Panel13.Visible := false;
//          Panel16.Visible := false;
//          Panel18.Visible := false;
        end;
//   else
//      dlgHotel.gpmainsobarice(2); // vklopimo vse gumbe ..morali bi še upoštevat create parametre

  end;

(*
SELECT DISTINCT KATEGORIJA.KATEGORIJA_ID,KATEGORIJA.NAZIV FROM KATEGORIJA,TIP_PROSTOR
WHERE KATEGORIJA.KATEGORIJA_ID = TIP_PROSTOR.KATEGORIJA_ID
  AND TIP_PROSTOR.VRSTA_PROSTORA*1000+TIP_PROSTOR.TIP_PROSTOR_ID IN (
      SELECT DISTINCT VRSTA_PROSTORA*1000+TIP_PROSTOR_ID FROM PROSTOR WHERE OBRAT_ID=1001011)
*)

  with cbObrat do begin
    Items.Assign(SeznamObratov);
    cbObrat.ItemIndex := PozicijaObrata(TekociObrat);
    TekociNazivObrata := dmsql.lookup('SELECT NAZIV FROM STR_MESTO WHERE STR_MESTO_ID='+IntToStr(TekociObrat),'DBRECEPC');

    if Oblika_rec_sob<>2 then
      dmOdjava.TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
    dmListe.TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
    RecpGlob.TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
    Globals.TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
  end;


  IzbranaKat := 0;
  cbKategorija.Visible := VecKategorij_prm AND CheckKategorija_prm;
  Label21.Visible := cbKategorija.Visible;

  if cbKategorija.Visible then
    with dmListe do begin
      KreirajSeznamKategorij(1, dmListe.TekociObrat,dmListe.TekociObrat);
      with cbKategorija do begin
        Items.Assign(SeznamKategorij);
        cbKategorija.ItemIndex := 0;
      end;
    end;


  TekocaOseba:=AppGlob.Uporabnik;
  TekociNazivOsebe:=AppGlob.UporabnikovNaziv;//  dmsql.lookup('SELECT NAZIV FROM OSEBJE WHERE OSEBA_ID='+IntToStr(TekocaOseba),'DBRECEPC');

  StatusBar.Panels[0].text:=PrevedenTekst('Obrat: ')+TekociNazivObrata;
  StatusBar.Panels[1].text:=PrevedenTekst('Receptor: ')+TekociNazivOsebe;

  btnObroki.Visible := not Kuhinja_NOVO_prm;
  // Novi naèin obdelave obrokov iz okna SaldoSobe - ZL - 02.08.1975
//  btnObroki.Visible := False;
  Obroki1.Visible := not Kuhinja_NOVO_prm;

  btnMetra.Visible := PisiMetra_prm AND Metra_ocx_prm; { AND (not MetraXML_prm);}
  {UpperCase(AppGlob.UporabniskoIme) = 'ROS';}

  btnKonica.Visible := PisiKonica_prm OR PisiSALTO_prm OR PisiRFID_prm;

  btnBon.Visible := DarilniBonDLL_prm AND DBonVarnostnaKoda_prm AND (DBonVarnostnaKodaModel_prm=0);
  btnAjpes.Visible := eTurizem_prm AND eTurizemShowErr_prm;
//  btnTB.Visible := TB_prm;
  btnTB.Visible := Rampe_prm and Rampe_ProstiVstop_prm;
  btnTB.Caption := RampeCaption_prm;



  btnLista_KK.Visible := false;//Rez_KredKard_prm;
  GostispodanoKK1.Visible := false;//Rez_KredKard_prm;

  BtnFacility.Visible := Facility AND Glob_Facility;
  BtnFacilityAll.Visible := Facility AND Glob_Facility;

  Mreza.Color := $00D6D6D6; // marjan
  SinhronizirajLegendo;

  Label22.Visible := false;
  Label23.Visible := false;

  if Pavsal_prm then begin
    Label22.Visible := true;
    Label23.Visible := true;
  end
  else if Prosta_StatusSobe_prm then begin
    Label22.Visible := true;
    Label23.Visible := true;
    Label22.Color := $00009B00;
    Label22.Caption := 'Brezhibna';
  end;
end;

procedure TdlgHotel.FormClose(Sender: TObject; var Action: TCloseAction);
var i,j:integer;
begin
  inherited;
  for i:= 0 to mreza.colcount do
    for j:= 0 to mreza.rowcount do begin
      mreza.cells[i,j]:='';
      {TPodatkiCelice(mreza.objects[i,j]).Free;}
  end;

  Timer1.Enabled := false;
end;

procedure TdlgHotel.btnNoviClick(Sender: TObject);
begin
  inherited;
  NovaPrijava;
end;

procedure TdlgHotel.btnPrij_rezClick(Sender: TObject);
begin
  inherited;
  PrijavaPrekoRezervacije;
end;

procedure TdlgHotel.Prijavanovegagosta1Click(Sender: TObject);
begin
  inherited;
  NovaPrijava;
end;

procedure TdlgHotel.btnPremestiClick(Sender: TObject);
begin
  inherited;
  Premestitev;
end;

procedure TdlgHotel.Premestitevgosta1Click(Sender: TObject);
begin
  inherited;
  Premestitev;
end;

procedure TdlgHotel.btnOdjavaClick(Sender: TObject);
begin
  inherited;
  OdjavaGostaIzSobe;
end;

procedure TdlgHotel.Odjavagostovsobe1Click(Sender: TObject);
begin
  inherited;
  OdjavaGostaIzSobe;
end;

procedure TdlgHotel.btnProstiClick(Sender: TObject);
begin
  inherited;
  OdjavaProstiPoSobi;
end;

procedure TdlgHotel.Prostiraunposobi1Click(Sender: TObject);
begin
  inherited;
  OdjavaProstiPoSobi;
end;

procedure TdlgHotel.Posameznestoritveposobi1Click(Sender: TObject);
begin
  inherited;
  OdjavaPosamStorPoSobi;
end;

procedure TdlgHotel.Deljeniraunposobi1Click(Sender: TObject);
begin
  inherited;
  OdjavaDeljeniPoSobi;
end;

procedure TdlgHotel.btnOdjavaModulClick(Sender: TObject);
begin
  inherited;
  OdjavaGosta;
end;

procedure TdlgHotel.Modulodjava1Click(Sender: TObject);
begin
  inherited;
  OdjavaGosta;
end;

procedure TdlgHotel.btnDodatneClick(Sender: TObject);
begin
  inherited;
  DodatneStoritve;
end;

// Igor 25.05.2017 >>
procedure TdlgHotel.BtnFacilityAllClick(Sender: TObject);
var
  I : integer;
begin
  if MessageDlg(PrevedenTekst('Ponovna postavitev stanja zasedenih sob za vse hotela v Facility sistem. POTRDI!'),mtConfirmation,[mbYes,mbNo],0)=mrYes then begin

    for I:=0 to SeznamObratov.Count-1 do begin
      dmCheckPTT.SinhronizacijaFacility(Integer(SeznamObratov.Objects[I]));
    end;

    MessageDlg(PrevedenTekst('Postopek je zakljuèen'),mtInformation,[mbOk],0);
  end;
end;

procedure TdlgHotel.BtnFacilityClick(Sender: TObject);
begin
  if MessageDlg(PrevedenTekst('Ponovna postavitev stanja zasedenih sob izbranega hotela v Facility sistem. POTRDI!'),mtConfirmation,[mbYes,mbNo],0)=mrYes then begin

    dmCheckPTT.SinhronizacijaFacility(TekociObrat);

    MessageDlg(PrevedenTekst('Postopek je zakljuèen'),mtInformation,[mbOk],0);
  end;
end;
// Igor 25.05.2017 <<

procedure TdlgHotel.Dodatnestoritve1Click(Sender: TObject);
begin
  inherited;
  DodatneStoritve;
end;

procedure TdlgHotel.btnObrokiClick(Sender: TObject);
begin
  inherited;
  Obroki;
end;

procedure TdlgHotel.Obroki1Click(Sender: TObject);
begin
  inherited;
  Obroki;
end;

procedure TdlgHotel.Ohranitevprijave1Click(Sender: TObject);
begin
  inherited;
  OhranitevPrijave;
end;

procedure TdlgHotel.btnZasedenostClick(Sender: TObject);
begin
  inherited;
  ZasedenostPoTipih;
end;

procedure TdlgHotel.btnGibanjeClick(Sender: TObject);
begin
  inherited;
  GibanjeZasedenosti;
end;

procedure TdlgHotel.Zasedenostpotipihprostorov1Click(Sender: TObject);
begin
  inherited;
  ZasedenostPoTipih;
end;

procedure TdlgHotel.Gibanjezasedenosti1Click(Sender: TObject);
begin
  inherited;
  GibanjeZasedenosti;
end;

procedure TdlgHotel.GostispodanoKK1Click(Sender: TObject);
begin
  inherited;
  btnLista_KKClick(Self);
end;

procedure TdlgHotel.btnProsteSobeClick(Sender: TObject);
begin
  inherited;
  ListaProstihSob;
end;

procedure TdlgHotel.Listaprostihsob1Click(Sender: TObject);
begin
  inherited;
  ListaProstihSob;
end;

procedure TdlgHotel.btnSeznamGClick(Sender: TObject);
begin
  inherited;
  SeznamGostov;
end;

procedure TdlgHotel.Seznamgostov1Click(Sender: TObject);
begin
  inherited;
  SeznamGostov;
end;

procedure TdlgHotel.btnOdhodSaldoClick(Sender: TObject);
begin
  inherited;
  SaldoGostovVOdhodu;
end;

procedure TdlgHotel.Saldogostovvodhodu1Click(Sender: TObject);
begin
  inherited;
  SaldoGostovVOdhodu;
end;

procedure TdlgHotel.btnPrispeliClick(Sender: TObject);
begin
  inherited;
  PrispeliGostje;
end;

procedure TdlgHotel.Prispeligostje1Click(Sender: TObject);
begin
  inherited;
  PrispeliGostje;
end;

procedure TdlgHotel.Listaprihodov1Click(Sender: TObject);
begin
  inherited;
  ListaPrihodov;
end;

procedure TdlgHotel.Statusgostov1Click(Sender: TObject);
begin
  inherited;
  StatusGostov;
end;

procedure TdlgHotel.Stornoprijave1Click(Sender: TObject);
var st_gosta : double;
    naziv,naslov,kraj,rojen,opomba:string;
begin
  if ListaPrijavljenihGostov(TekociObrat,st_gosta,naziv,naslov,kraj,rojen,opomba,TekocaPrijava) then begin
    Timer1.Enabled := false;

    dlgPrijave.NovaPrijava:=False;
    DlgPrijave.Vpogled;

    PostaviSobe;
    activecontrol:=mreza;
  end;
end;

procedure TdlgHotel.btnSeznamRezClick(Sender: TObject);
begin
  inherited;
  ListaPrihodov;
end;

procedure TdlgHotel.btnNovaRezClick(Sender: TObject);
begin
  inherited;
//  frmStopBooking.PripraviSql(TekociObrat,1);
  Timer1.Enabled := false;
  JeIzPlahte := true;
  Rezervacije.PocasnaRezervacija(TekociObrat);
  PostaviSobe;
  activecontrol:=mreza;
end;

procedure TdlgHotel.btnNovaHitraClick(Sender: TObject);
begin
  inherited;
  Timer1.Enabled := false;
  JeIzPlahte := true;
  Rezervacije.HitraRezervacija(TekociObrat);

  PostaviSobe;
  activecontrol:=mreza;
end;

procedure TdlgHotel.btnListaRezClick(Sender: TObject);
begin
  inherited;
  Timer1.Enabled := false;
  Rezervacije.SeznamRezervacij(TekociObrat);

  PostaviSobe;
  activecontrol:=mreza;
end;

procedure TdlgHotel.btnLista_KKClick(Sender: TObject);
begin
  inherited;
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

  PostaviSobe;
  activecontrol:=mreza;
end;

procedure TdlgHotel.Prijavaprekorezervacije1Click(Sender: TObject);
begin
  inherited;
  PrijavaPrekoRezervacije;
end;

procedure TdlgHotel.Novarezervacije1Click(Sender: TObject);
begin
  inherited;
  Timer1.Enabled := false;
  JeIzPlahte := true;
  Rezervacije.PocasnaRezervacija(TekociObrat);

  PostaviSobe;
  activecontrol:=mreza;
end;

procedure TdlgHotel.Hitrarezervacija1Click(Sender: TObject);
begin
  inherited;
  Timer1.Enabled := false;
  JeIzPlahte := true;
  Rezervacije.HitraRezervacija(TekociObrat);

  PostaviSobe;
  activecontrol:=mreza;
end;

procedure TdlgHotel.Kasnejiprihod1Click(Sender: TObject);
begin
  inherited;
  KasnejsaPrijava;
end;

procedure TdlgHotel.Seznamrezervacij1Click(Sender: TObject);
begin
  inherited;
  Timer1.Enabled := false;
  Rezervacije.SeznamRezervacij(TekociObrat);

  PostaviSobe;
  activecontrol:=mreza;
end;

procedure TdlgHotel.FormCreate(Sender: TObject);
begin
  if WinMinimize_prm then begin
    Self.BorderIcons := [biSystemMenu,biMaximize];
  end;

  barvardeca:=$002D27F3;
  barvazasedenoFuschia:=$00BA75FF;  //$009933FF;

  InitFrm := true;
  dlgHotel.Height := Frm_H_prm;
  if Frm_W_prm>1125 then
    dlgHotel.Width := Frm_W_prm
  else
    dlgHotel.Width :=1125;
  dlgHotel.Left := Frm_L_prm;
  dlgHotel.Top := Frm_T_prm;
  mreza.DefaultRowHeight := Cel_H_prm;
  mreza.DefaultColWidth := Cel_W_prm;
  mreza.DoubleBuffered := True;

  //todo: spremeni!!!
//  mreza.DefaultRowHeight := 56;
//  mreza.DefaultColWidth := 56;


  if HotelMreza_prm then
    mreza.GridLineWidth:=0;

  dlgHotel.MaxCol := Cel_Max_prm;


  if MsSQL then begin
    sqlSaldo.SQL.Text := sqlSaldo_MsSQL.SQL.Text;
  end;



  if (DefaultZaseda_prm='D') OR (Recepcija_prm='BLED_GHT') OR (Recepcija_prm='KRKA_ZDR') OR (Recepcija_prm='CATEZ') OR (Recepcija_prm='DOBRNA')
                             OR (Recepcija_prm='DELFIN') OR (Recepcija_prm = 'ADRIA') OR (Recepcija_prm='HIT') OR (Recepcija_prm='UNIOR')
                             OR (Recepcija_prm='LARIX') OR (Recepcija_prm='PALACE') OR (Recepcija_prm='TERME_MB') then
    cbOdhod.Checked := true;

  if (Recepcija_prm = 'ADRIA') then
    cbHint.Checked := true;

  if cbPosebni.Visible and (DefaultPrikaziPosebni_prm) then
    cbPosebni.Checked := true;



  if PisiMetra_prm OR PisiVCVision_prm OR PisiSALTO_prm OR PisiRFID_prm OR PisiInhova_prm OR PisiDataPan_prm OR PisiProTrade_prm OR PisiOrbitaLock_prm OR
     PisiOnity_prm OR PisiGantner_prm OR PisiKonica_prm then
    Predpripravakljuev1.Visible := true
  else
    Predpripravakljuev1.Visible := false;

  Snemanjeosebnihdokumenta1.Visible := ScanDokument_prm OR MobilScanDokument_prm;

  btnSoba_Tel.Visible := Hotel_PTT_prm OR (Recepcija_prm='BLED_GHT');
  btnMailPayTv.Visible := CheckPYTV_prm=1;
  btnRefreshPayTV.Visible := CheckPYTV_prm=1;

  btnCNS.Visible := CheckCNS_prm=1;
  btnBujenje.Visible := (CheckPTT_prm=1) OR (CheckPTT_prm=2) OR (CheckPYTV_prm=1);


 { if (not Panel11.Visible) AND Panel13.Visible then begin
    Panel13.Left := Panel11.Left;
    Panel16.Left := Panel13.Left + Panel13.Width + 1;
  end;  }

  cbKategorija.Visible := VecKategorij_prm AND CheckKategorija_prm;
  Label21.Visible := cbKategorija.Visible;

  cbPosebni.Visible := Event_prm;
  cbOznaka.Visible := PrnOznakaSobe_prm;
  Timer1.Enabled := false;
  Timer1.Interval := TimerH_prm;
  InitFrm := false;

  hintON:=True;
  fHintLastCol := -1;
  fHintLastRow := -1;
 { if cbHint.Checked OR HotelMreza_prm  then
  begin }
    HintEditBox:=TRichEdit.Create(Mreza);
    HintEditBox.OnMouseMove:=tebHintMouseOver;
    HintEditBox.OnChange:=tebHintChange;
    HintTimer:=TTimer.Create(Application);
    HintTimer.OnTimer:=tTimerHintOnTimer;

    HintLabel:=TLabel.Create(Mreza);
    HintLabel.font:=HintEditBox.font;
    HintLabel.font.style:=HintLabel.font.style+[fsBold];
    HintTimer.Enabled:=false;
    HintTimer.Interval:=700;//koliko èasa preden se prikaže
    HintEditBox.Visible:=False;
 { end; }


  BitBtn1.Caption := 'Zapri';

  if Vnos_stanja_sob_prm
    then btnSobeRajoni.Hint := 'Razvrstitev sob med rajone in vnos stanj sob'
    else btnSobeRajoni.Hint := 'Razvrstitev sob med rajone';

end;

procedure TdlgHotel.btnStatuSobeClick(Sender: TObject);
begin
  inherited;
  PostaviStatusSobe;
end;

procedure TdlgHotel.btnCistiSobeClick(Sender: TObject);
var
  Vrsta : integer;
begin
  inherited;

  if (not Glob_StatusSobe) OR Facility then Exit;

  Timer1.Enabled := false;

  if cbPosebni.Checked then
    Vrsta:=1
  else
    Vrsta:=0;

  try
    if frmStatSobe = nil then begin
      frmStatSobe:=TfrmStatSobe.create(self);
      Prevedi_formo(18, frmStatSobe);
    end;

    frmStatSobe.OcistiVseSobe(TekociObrat,Vrsta);
    {dlgStatSobe.OcistiVseSobe(TekociObrat);}
  finally
    frmStatSobe.Free;
    frmStatSobe:=Nil;
  end;


  PostaviSobe;
end;

procedure TdlgHotel.btnSobeRajoniClick(Sender: TObject);
var
  Vrsta : integer;
begin
  inherited;

  Timer1.Enabled := false;

  try
    if frmSobeRajoni = nil then begin
      frmSobeRajoni:=TfrmSobeRajoni.create(self);
      Prevedi_formo(18, frmSobeRajoni);
    end;

    frmSobeRajoni.ObdelajSobeRajoni(TekociObrat);
  finally
    frmSobeRajoni.Free;
    frmSobeRajoni:=Nil;
  end;

  PostaviSobe;
end;


procedure TdlgHotel.Ponovnaprijavagosta1Click(Sender: TObject);
begin
  inherited;
  PonovnaPrijave;
end;

procedure TdlgHotel.Selitevmedobrati1Click(Sender: TObject);
begin
  inherited;
  SelitevMedObrati;
end;

procedure TdlgHotel.btnRefreshClick(Sender: TObject);
begin
  inherited;
  PostaviSobe;
end;

procedure TdlgHotel.Predpripravakljuev1Click(Sender: TObject);
begin
  inherited;
  Timer1.Enabled := false;

    try
      if frmPripravaKartPrij = nil then begin
         frmPripravaKartPrij:=TfrmPripravaKartPrij.create(self);
         Prevedi_formo(11, frmPripravaKartPrij);
      end;
      if frmDodajPripravo = nil then begin
         frmDodajPripravo:=TfrmDodajPripravo.create(self);
         Prevedi_formo(11, frmDodajPripravo);
      end;

      frmPripravaKartPrij.ObdelajPredpripravoPrijave('',0,0,0,0,0, 0,0);

    finally
      frmPripravaKartPrij.Free;
      frmPripravaKartPrij:=Nil;
      frmDodajPripravo.Free;
      frmDodajPripravo:=Nil;
    end;

  Timer1.Enabled := true;
end;

procedure TdlgHotel.btnBlokClick(Sender: TObject);
var
  statussobe,soba,err:integer;
begin
  inherited;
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

    statussobe := TPodatkiCelice(mreza.Objects[mreza.Col,mreza.Row]).Status div 100;
    val(TPodatkiCelice(mreza.Objects[mreza.Col,mreza.Row]).Soba,soba,err);
    if (err=0) AND (soba<>0) AND (statussobe<>3) then
      frmBlokirane.Blokada_NovaSoba(soba)
    else
      frmBlokirane.Prikaz;

  finally
    frmBlokirane.Free;
    frmBlokirane:=Nil;
    frmDodajBlokirano.Free;
    frmDodajBlokirano:=Nil;
  end;

  PostaviSobe;
  activecontrol:=mreza;
end;

procedure TdlgHotel.btnBlokSeznamClick(Sender: TObject);
begin
  inherited;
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

  PostaviSobe;
  activecontrol:=mreza;

end;

procedure TdlgHotel.btnBujenjeClick(Sender: TObject);
begin
  try
    if frmBujenje = nil then
       frmBujenje:=TfrmBujenje.create(self);
    if frmDodajBujenje = nil then
       frmDodajBujenje:=TfrmDodajBujenje.create(self);
    Prevedi_formo(18, frmBujenje);
    Prevedi_formo(18, frmDodajBujenje);

    dmBelezke.TekociObrat := TekociObrat;
    frmBujenje.ObdelajBujenje(0);
  finally
    frmBujenje.Free;
    frmBujenje:=Nil;
    frmDodajBujenje.Free;
    frmDodajBujenje:=Nil;
  end;
end;

procedure TdlgHotel.btnSoba_TelClick(Sender: TObject);
var
  soba,err:integer;
begin
  Timer1.Enabled := false;
  val(TPodatkiCelice(mreza.Objects[mreza.Col,mreza.Row]).Soba,soba,err);
  if err=0 then begin

    try
      if frmProstor_telefon = nil then begin
        frmProstor_telefon:=TfrmProstor_telefon.create(self);
        Prevedi_formo(18, frmProstor_telefon);
      end;
      if frmDodajSoba_tel = nil then begin
        frmDodajSoba_tel:=TfrmDodajSoba_tel.create(self);
        Prevedi_formo(18, frmDodajSoba_tel);
      end;

      frmProstor_telefon.Prikaz(TekociObrat,soba);
    finally
      frmProstor_telefon.Free;
      frmProstor_telefon:=Nil;
      frmDodajSoba_tel.Free;
      frmDodajSoba_tel:=Nil;
    end;
  end;

  activecontrol:=mreza;
  Timer1.Enabled := true;
end;

procedure TdlgHotel.cbPosebniClick(Sender: TObject);
begin
  inherited;
  PostaviSobe;
end;

procedure TdlgHotel.btnRefreshPayTVClick(Sender: TObject);
begin
  Timer1.Enabled := false;
  inherited;
  try
    if frmMailToPayTV = nil then begin
      frmMailToPayTV:=TfrmMailToPayTV.create(self);
      Prevedi_formo(18, frmMailToPayTV);
    end;

    frmMailToPayTV.RefreshPayTV(TekociObrat);
  finally
    frmMailToPayTV.Free;
    frmMailToPayTV:=Nil;
  end;
  Timer1.Enabled := true;
end;

procedure TdlgHotel.Timer1Timer(Sender: TObject);
begin
  inherited;
  PostaviSobe;
end;

procedure TdlgHotel.btnMailPayTvClick(Sender: TObject);
begin
  Timer1.Enabled := false;
  inherited;
  try
    if frmMailToPayTV = nil then begin
      frmMailToPayTV:=TfrmMailToPayTV.create(self);
      Prevedi_formo(18, frmMailToPayTV);
    end;

    frmMailToPayTV.SporociloToAllPayTV(TekociObrat);
  finally
    frmMailToPayTV.Free;
    frmMailToPayTV:=Nil;
  end;
  Timer1.Enabled := true;
end;

procedure TdlgHotel.mrezaSelectCell(Sender: TObject; Col, Row: Integer;
  var CanSelect: Boolean);
var
  Message: TMessage;
  soba,err:integer;
  tip,status,nadstropje : integer;
  Lega : string;
begin
  inherited;
  try
    val(TPodatkiCelice(mreza.Objects[Col,Row]).Soba,soba,err);
    if cbPosebni.Checked AND (err=0) AND (VrstaProstora(TekociObrat,soba) = 1) then begin
      if SobaObstaja(TekociObrat,1,soba,tip,status,nadstropje,Lega) then begin
        mreza.Hint := Lega;
        mreza.ShowHint := true;
        Application.HintMouseMessage(mreza,Message);
      end;
    end
    else
      mreza.ShowHint := false;
  except
  end;
end;

procedure TdlgHotel.btnMetraClick(Sender: TObject);
begin
  Form_Main.PowerUser := UpperCase(AppGlob.UporabniskoIme) = 'ROS';
  Form_Main.show;
end;


procedure TdlgHotel.mrezaClick(Sender: TObject);
begin
  inherited;
  mreza.Repaint;
end;


Procedure TdlgHotel.tebHintMouseOver(Sender: TObject; Shift: TShiftState; X, Y: Integer);
begin
  if not (cbHint.Checked OR HotelMreza_prm) then exit;
  if (ssShift in Shift) then exit;
  HintSkrij;

end;

Procedure TdlgHotel.tebHintChange(sender:TObject);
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
  if not (cbHint.Checked OR HotelMreza_prm) then exit;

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
{  Pobarvaj('Naziv:',[fsBold],clBlack);
  Pobarvaj('Status:',[fsBold],clBlue);
  Pobarvaj('Prijava:',[fsBold],clBlack);
  Pobarvaj('Soba:',[fsBold],clBlue);
 }

  HintLabel.Caption:=HintEditBox.Text;
  if Recepcija_prm='HIT' then
    HintEditBox.Width:=HintLabel.Width+90{80}    // poveèava
  else
    HintEditBox.Width:=HintLabel.Width+90{50};    // poveèava
  HintEditBox.Height :=HintLabel.Height+22;
  try
    if HintEditBox.Color<> $00C6FFFF
    then
      HintEditBox.Color:=$00C6FFFF;
  except
  end;

end;

Procedure TdlgHotel.tTimerHintOnTimer(sender:TObject);
begin
  if not (cbHint.Checked OR HotelMreza_prm) then exit;

  if not HintEditBox.Visible then
   if HintEditBox.Enabled
   then
     HintEditBox.Visible:=true
   else
     HintEditBox.Visible:=false;

end;

procedure TdlgHotel.HintSkrij;
begin
  fHintLastCol := -1;
  fHintLastRow := -1;
  try
    if not assigned(HintEditBox) then exit;
//    if not (cbHint.Checked OR HotelMreza_prm) then exit;

    if HintEditBox.visible then begin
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

procedure TdlgHotel.FormDestroy(Sender: TObject);
var
  x, y: Integer;
begin
  inherited;
  for x := 0 to mreza.ColCount - 1 do
    for y := 0 to mreza.RowCount - 1 do
    begin
      TPodatkiCelice(mreza.Objects[x, y]).Free;
      mreza.Objects[x, y] := nil;
    end;
//  if HotelMreza_prm then
//  begin
    if assigned(HintEditBox) then    try HintEditBox.free; except end;
//    if assigned(HintTimer)   then    try HintTimer.free; except end;
    if assigned(HintLabel)   then    try HintLabel.free except end;
//  end;

end;

procedure TdlgHotel.mrezaMouseMove(Sender: TObject; Shift: TShiftState; X,
  Y: Integer);

var
  c,r:integer;
  lPodatki:TPodatkiCelice;
  lsHint:string;

  function TekstOpozirila(S_str:string; Stat:LongInt) : string;
  var
    Soba,err, StatusSobe:integer;
    S_Satus : integer;
    S_DatDo : TDateTime;
    S_opomba : string;
  begin
    S_Satus := 0;
    S_DatDo := Date;
    S_opomba := '';

    StatusSobe := Stat div 100;

    Result := PrevedenTekst('Soba: ')+S_str{+#13#10};  //PrevedenTekst('Status: ');

    val(S_str,Soba,err);
    if (err=0) then begin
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
    end;

    case StatusSobe of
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
      3 : Result := Result + PrevedenTekst('Neuporabna');
//      5 : Result := Result + PrevedenTekst('Rezervirana');
      6,7 : Result := Result + PrevedenTekst('Blokirana');
      9 : Result := Result + PrevedenTekst('Zakupljena');
    end;

    if (err=0) then begin
      case StatusSobe of
        1 : begin
              dmSQL.Query('select max(DAT_KON) as DAT_DO from PREMESTITEV ' +
                          ' where OBRAT_ID='+IntToStr(TekociObrat) +
                            ' and VRSTA_STORITVE=3 '+
                            ' and STATUS in (''A'',''B'') '+
                            ' and PRIJAVLJEN=''D'''+
                            ' and PROSTOR_ID='+IntToStr(Soba), 'dbRecepc');
              if not dmSQL.Prazno then begin
                Result := Result + '  '+PrevedenTekst('do:  ')+FormatDateTime('dd.mm.yyyy',dmSQL.SQL.FieldByName('DAT_DO').AsDateTime);
              end;
            end;
        3 : begin
              if S_DatDo=0 then
                Result := Result + '  ' +PrevedenTekst('DATUM NEDEFINIRAN') + '   '+S_opomba
              else
                Result := Result + '  ' +PrevedenTekst('do:  ')+FormatDateTime('dd.mm.yyyy',S_DatDo) + ' - '+S_opomba;
              {dmSQL.Query('select DAT_NEUPORAB_DO as DAT_DO, OPOMBA from PROSTOR ' +
                          ' where OBRAT_ID='+IntToStr(TekociObrat) +
                            ' and PROSTOR_ID='+IntToStr(Soba), 'dbRecepc');
              if not dmSQL.Prazno then begin
                Result := Result + '  ' +PrevedenTekst('do:  ')+FormatDateTime('dd.mm.yyyy',dmSQL.SQL.FieldByName('DAT_DO').AsDateTime) +
                                   ' - '+dmSQL.SQL.FieldByName('OPOMBA').AsString;
              end;}
            end;
        5 : begin
              case S_Satus of
                0 : Result := Result + PrevedenTekst('Prosta');
                2 : Result := Result + PrevedenTekst('Neoèišèena');
                4 : Result := Result + PrevedenTekst('Urgentno èišèenje');
                else Result := Result + PrevedenTekst('Rezervirana');
              end;
              {dmSQL.Query('select STATUS_PROSTOR from PROSTOR ' +
                          ' where OBRAT_ID='+IntToStr(TekociObrat) +
                            ' and PROSTOR_ID='+IntToStr(Soba), 'dbRecepc');
              if not dmSQL.Prazno then begin
                case dmSQL.SQL.FieldByName('STATUS_PROSTOR').AsInteger of
                  0 : Result := Result + PrevedenTekst('Prosta');
                  2 : Result := Result + PrevedenTekst('Neoèišèena');
                  else Result := Result + PrevedenTekst('Rezervirana');
                end;
              end
              else
                Result := Result + PrevedenTekst('Rezervirana');}
            end;
        6,7 : begin
              dmSQL.Query('select DATUM_KON as DAT_DO, NAZIV_OSEBA from BLOKIRANE_SOBE ' +
                          ' where OBRAT_ID='+IntToStr(TekociObrat) +
                            ' and ( (OBLIKA=0 AND DATUM_ZAC = '+FormatSQLDate(Date)+') OR '+
                                  ' (OBLIKA=1 AND DATUM_ZAC <='+FormatSQLDate(Date)+' AND DATUM_KON > '+FormatSQLDate(Date)+') ) '+
                            ' and PROSTOR_ID='+IntToStr(Soba), 'dbRecepc');
              if not dmSQL.Prazno then begin
                Result := Result + '  ' +PrevedenTekst('do:  ')+FormatDateTime('dd.mm.yyyy',dmSQL.SQL.FieldByName('DAT_DO').AsDateTime) +
                                   ' - '+dmSQL.SQL.FieldByName('NAZIV_OSEBA').AsString;
              end;
            end;
        9 : begin
              dmSQL.Query('select ZAKUP.DATUM_DO as DAT_DO, PARTNER.NAZIV as NAZIV_OSEBA, POGODBA.KON_OSEBA as OPIS_POGODBE '+
                           ' from ZAKUP, POGODBA, PARTNER ' +
                          ' where ZAKUP.PARTNER_ID=PARTNER.PARTNER_ID '+
                            ' and ZAKUP.POGODBA_ID = POGODBA.POGODBA_ID '+
                            ' and ZAKUP.OBRAT_ID='+IntToStr(TekociObrat) +
                            ' and ZAKUP.DATUM_DO > '+FormatSQLDate(Date)+
                            ' and ZAKUP.DATUM_OD <= '+FormatSQLDate(Date)+
                            ' and ZAKUP.PROSTOR_ID='+IntToStr(Soba), 'dbRecepc');
              if not dmSQL.Prazno then begin
                Result := Result + '  ' +PrevedenTekst('do:  ')+FormatDateTime('dd.mm.yyyy',dmSQL.SQL.FieldByName('DAT_DO').AsDateTime) +
                                   ' - '+dmSQL.SQL.FieldByName('NAZIV_OSEBA').AsString +
                                   '   '+dmSQL.SQL.FieldByName('OPIS_POGODBE').AsString;
              end;
            end;
      end;

      dmSQL.Query(KonvertSQL.Prevedi_SQL(
                  'select min(REZERV_DOLOCILA.DATUM_ZAC) as DAT_OD from REZERV_PROSTORI,REZERV_DOLOCILA '+
                  ' where REZERV_PROSTORI.REZERVACIJA_ID = REZERV_DOLOCILA.REZERVACIJA_ID '+
                    ' and REZERV_PROSTORI.DOLOCILO_ID = REZERV_DOLOCILA.DOLOCILO_ID '+
                    ' and nvl(REZERV_DOLOCILA.STATUS,'' '') <> ''S'''+
                    ' and REZERV_PROSTORI.KOLIKO_OSEB > REZERV_PROSTORI.KORISTI_OSEB '+
                    ' and REZERV_DOLOCILA.DATUM_ZAC >= '+ FormatSQLDate(Date) +
                    ' and REZERV_DOLOCILA.OBRAT_ID = '+ IntToStr(TekociObrat) +
                    ' and REZERV_PROSTORI.PROSTOR_ID = '+ IntToStr(Soba)), 'dbRecepc');
      if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('DAT_OD').AsDateTime<>0) then begin
        Result := Result + #13#10 +PrevedenTekst('Rezervirana')+
                             '  ' +PrevedenTekst('od:  ')+FormatDateTime('dd.mm.yyyy',dmSQL.SQL.FieldByName('DAT_OD').AsDateTime);
      end;
    end;
  end;

begin
  inherited;

  if cbHint.Checked OR HotelMreza_prm then

    if HintON then begin
      if HintEditBox.Visible then
        if (ssShift in Shift) then exit;

  //    if not (ssCtrl in Shift) then exit;
      mreza.MouseToCell(x,y,c,r);
      if (c = fHintLastCol) and (r = fHintLastRow) then
        Exit;
      if (c>=mreza.FixedCols) and (r>=mreza.FixedRows) then begin
        lPodatki:=TPodatkiCelice(Mreza.objects[c,r]);
        if (lPodatki<>NIL) AND (lPodatki.Soba<>'0') then begin
          fHintLastCol := c;
          fHintLastRow := r;
          with lPodatki do begin
          //  lsHint:='Opomba: '+Opomba;
            lsHint:=TekstOpozirila(Soba,Status);
            HintPrikazi(Mreza,Mreza.CellRect(c,r),lsHint);
          end;


        end
        else
          HintSkrij;
      end
      else
        HintSkrij;

    end;
end;

procedure TdlgHotel.HintPrikazi(const pParent: TWincontrol;  const pRect: Trect; const psHint:string);
const
  VisinaScrollBar=20;
  PremikCrta=2;
var
  lbZgoraj:boolean;
begin
  if not (cbHint.Checked OR HotelMreza_prm) then exit;

// TEST
  HintTimer.Enabled:=true; // False;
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

    if pRect.left +HintEditBox.Width >pParent.Width-20
    then HintEditBox.Left:=pParent.Width-HintEditBox.width-20
    else HintEditBox.Left:=prect.left + pParent.Left ;

    HintTimer.Enabled:=true;
  end;

end;


procedure TdlgHotel.btnCNSClick(Sender: TObject);
begin
  Timer1.Enabled := false;
  inherited;

  dmCheckPTT.RefreshCNS(TekociObrat);

  Timer1.Enabled := true;
end;

procedure TdlgHotel.Snemanjeosebnihdokumenta1Click(Sender: TObject);
begin
  inherited;
  Timer1.Enabled := false;
  try
    if frmScanDokumenti = nil then begin
      frmScanDokumenti:=TfrmScanDokumenti.create(self);
      Prevedi_formo(16, frmScanDokumenti);
    end;

    frmScanDokumenti.ObdelajScanDokumenti;
  finally
    frmScanDokumenti.Free;
    frmScanDokumenti:=Nil;
  end;

  PostaviSobe;
  activecontrol:=mreza;
end;

procedure TdlgHotel.cbHintClick(Sender: TObject);
begin
  inherited;
  HintSkrij;
end;

procedure TdlgHotel.btnVsebinaGostaClick(Sender: TObject);
begin
  inherited;
  VsebinaGostov;
end;

procedure TdlgHotel.btnBonClick(Sender: TObject);
begin
  inherited;
  try
    if frmInfoBon = nil then begin
      frmInfoBon:=TfrmInfoBon.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmInfoBon');
      Prevedi_formo(16, frmInfoBon);
    end;

    frmInfoBon.PrikaziInfoBON(dlgHotel.Top);
  finally
    frmInfoBon.Free;
    frmInfoBon:=Nil;
  end;

end;

procedure TdlgHotel.btnKonicaClick(Sender: TObject);
begin
  inherited;
  CitajInPrikaziKartico;
end;

procedure TdlgHotel.Zgodovinagosta1Click(Sender: TObject);
begin
  inherited;
  VsebinaGostov;
end;

procedure TdlgHotel.btnTBClick(Sender: TObject);
begin
  dlgPalisada.Rampa_Novi := true;
  dlgPalisada.RampaAi := 0;
  dlgPalisada.ObratId := TekociObrat;
  dlgPalisada.RezervacijaId := 0;
  dlgPalisada.RacunId := 0;
  dlgPalisada.PrijavaId := 0;
  dlgPalisada.daturaod := Now;
  dlgPalisada.daturado := Now + (1/24)/60 * Rampe_OmejitevProstiVstop_prm;   //StrToTime('00:59:00');
  dlgPalisada.RegTablice := '';
  dlgPalisada.StoritevId := 0;
  dlgPalisada.TipProstorId := 0;
  dlgPalisada.ProstorId := 0;

  dlgPalisada.ShowModal;


//  try
//    if frmT_BON = nil then begin
//      frmT_BON:=TfrmT_BON.create(self);
//      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmT_BON');
//      Prevedi_formo(19, frmT_BON);
//    end;
//
//    frmT_BON.ObdelajT_BON;
//  finally
//    frmT_BON.Free;
//    frmT_BON:=Nil;
//  end;
end;



end.

