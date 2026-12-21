unit FormPlacila;

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, Grids, DBGrids, StdCtrls, Mask, DBCtrls, ExtCtrls, DB, Buttons,
  MipsComp, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, cxImage, cxDBEdit, dxSkinsCore, Math, StrUtils,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxNavigator, dxDateRanges, cxDBData,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid, cxTextEdit, cxCurrencyEdit,
  cxVariants, cxDataUtils, FireDAC.Stan.Async, FireDAC.DApt, cxLabel,
  dxScrollbarAnnotations;

//{$DEFINE HIT_GOST}

type
  TfrmPlacila = class(TForm)
    StatusBar1: TStatusBar;
    grdPlacila: TDBGrid;
    pnlZneski: TPanel;
    Label1: TLabel;
    DBEditZnesek_rac: TDBEdit;
    Label2: TLabel;
    DBEditPlacano: TDBEdit;
    Label3: TLabel;
    DBEditDolg_rac: TDBEdit;
    pnlBally: TPanel;
    pnlBallyGost: TPanel;
    Edit1: TEdit;
    Label4: TLabel;
    Edit2: TEdit;
    Edit3: TEdit;
    Edit4: TEdit;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    pnlBallyPay: TPanel;
    BtnOK: TBitBtn;
    BtnCancel: TBitBtn;
    edPPCA: TEdit;
    Edit9: TEdit;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    btnPlacila: TBitBtn;
    btnKlubK: TBitBtn;
    btnBonUgod: TBitBtn;
    edAward: TEdit;
    pnlBallyBon: TPanel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    Edit8: TEdit;
    Edit10: TEdit;
    Edit11: TEdit;
    Edit12: TEdit;
    Edit13: TEdit;
    Label18: TLabel;
    Label19: TLabel;
    Edit14: TEdit;
    Label20: TLabel;
    SlikaGosta: TcxDBImage;
    Label8: TLabel;
    pnlBallyKK: TPanel;
    Label9: TLabel;
    Label22: TLabel;
    Edit5: TEdit;
    Label21: TLabel;
    Label10: TLabel;
    Edit7: TEdit;
    btnRazdeliRac: TSpeedButton;
    btnTB: TBitBtn;
    pnlTB: TPanel;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1emso: TcxGridDBColumn;
    cxGrid1DBTableView1ime: TcxGridDBColumn;
    cxGrid1DBTableView1priimek: TcxGridDBColumn;
    cxGrid1DBTableView1Vr_TB: TcxGridDBColumn;
    cxGrid1DBTableView1znesek: TcxGridDBColumn;
    cxGrid1DBTableView1docnumber: TcxGridDBColumn;
    cxGrid1DBTableView1IsDonor: TcxGridDBColumn;
    cxGrid1DBTableView1prijava_id: TcxGridDBColumn;
    cxGrid1DBTableView1gost_id: TcxGridDBColumn;
    cxGrid1DBTableView1IdNO: TcxGridDBColumn;
    Panel1: TPanel;
    BtnTBOK: TBitBtn;
    BtnTBCancel: TBitBtn;
    btnDonator_vpisi: TSpeedButton;
    Label23: TLabel;
    btnDonator_brisi: TSpeedButton;
    Label24: TLabel;
    sqlGost: TFDQuery;
    Panel2: TPanel;
    cxLabel2: TcxLabel;
    cxLabel1: TcxLabel;
    cxGrid1DBTableView1Vr_TB21: TcxGridDBColumn;
    cxGrid1DBTableView1znesek21: TcxGridDBColumn;
    cxGrid1DBTableView1docnumber21: TcxGridDBColumn;
    cxStyleTB: TcxStyleRepository;
    cxStyle20: TcxStyle;
    cxStyle21: TcxStyle;
    pnlRez_KK: TPanel;
    pnlGlava: TPanel;
    sqlRez_KK: TFDQuery;
    sqlRez_KKRACUN_ID: TFloatField;
    sqlRez_KKRACUN_ZAP: TFloatField;
    sqlRez_KKPOZICIJA: TFloatField;
    sqlRez_KKREZERVACIJA_ID: TFloatField;
    sqlRez_KKTIP_PLACILO_ID: TFloatField;
    sqlRez_KKNazivPlacila: TStringField;
    sqlRez_KKPARTNER_ID: TFloatField;
    sqlRez_KKNazivPartner: TStringField;
    sqlRez_KKSTEVILKA: TStringField;
    sqlRez_KKZNESEK: TFloatField;
    sqlRez_KKNETO_ZNESEK: TFloatField;
    sqlRez_KKDEVIZNI_ZNESEK: TFloatField;
    sqlRez_KKDEVIZNI_NETO_ZNESEK: TFloatField;
    sqlRez_KKDATUM_UPDATE: TDateTimeField;
    sqlRez_KKDATUM_PLAC: TDateTimeField;
    sqlRez_KKPROVIZIJA: TFloatField;
    sqlRez_KKSTATUS: TFloatField;
    sqlRez_KKOBRAT_ID: TFloatField;
    sqlRez_KKOSEBA_ID: TFloatField;
    sqlRez_KKVALUTA_ID: TFloatField;
    sqlRez_KKTECAJ: TFloatField;
    sqlRez_KKSTEVILKA_RACUNA_EMA: TFloatField;
    sqlRez_KKACQTRANSREF: TStringField;
    dsRez_KK: TDataSource;
    Panel3: TPanel;
    btnAktiviraj: TButton;
    btnBrisanjePlacila: TButton;
    cxGrid2: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGrid1DBTableView1NazivPlacila: TcxGridDBColumn;
    cxGrid1DBTableView1NazivPartner: TcxGridDBColumn;
    cxGridDBColumn1: TcxGridDBColumn;
    cxGrid1DBTableView1STEVILKA: TcxGridDBColumn;
    cxGrid1DBTableView1DATUM_UPDATE: TcxGridDBColumn;
    cxGrid1DBTableView1RACUN_ID: TcxGridDBColumn;
    cxGrid1DBTableView1DATUM_PLAC: TcxGridDBColumn;
    cxGrid1DBTableView1RACUN_ZAP: TcxGridDBColumn;
    cxGrid1DBTableView1POZICIJA: TcxGridDBColumn;
    cxGrid1DBTableView1REZERVACIJA_ID: TcxGridDBColumn;
    cxGrid1DBTableView1TIP_PLACILO_ID: TcxGridDBColumn;
    cxGrid1DBTableView1PARTNER_ID: TcxGridDBColumn;
    cxGrid1DBTableView1NETO_ZNESEK: TcxGridDBColumn;
    cxGrid1DBTableView1DEVIZNI_ZNESEK: TcxGridDBColumn;
    cxGrid1DBTableView1DEVIZNI_NETO_ZNESEK: TcxGridDBColumn;
    cxGrid1DBTableView1PROVIZIJA: TcxGridDBColumn;
    cxGrid1DBTableView1STATUS: TcxGridDBColumn;
    cxGrid1DBTableView1OBRAT_ID: TcxGridDBColumn;
    cxGrid1DBTableView1OSEBA_ID: TcxGridDBColumn;
    cxGrid1DBTableView1VALUTA_ID: TcxGridDBColumn;
    cxGrid1DBTableView1TECAJ: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    Panel4: TPanel;
    sqlRez_KKPRIJAVA_ID: TFloatField;
    sqlRez_KKVRSTA_REZKK: TFloatField;
    sqlRez_KKVrsta_rezKK_opis: TStringField;
    cxGridDBTableView1STEVILKA_RACUNA_EMA: TcxGridDBColumn;
    cxGridDBTableView1ACQTRANSREF: TcxGridDBColumn;
    cxGridDBTableView1PRIJAVA_ID: TcxGridDBColumn;
    cxGridDBTableView1VRSTA_REZKK: TcxGridDBColumn;
    cxGridDBTableView1Vrsta_rezKK_opis: TcxGridDBColumn;
    procedure grdPlacilaKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormActivate(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormCreate(Sender: TObject);
    procedure Edit1Exit(Sender: TObject);
    procedure BtnCancelClick(Sender: TObject);
    procedure Edit1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure grdPlacilaEnter(Sender: TObject);
    procedure BtnOKClick(Sender: TObject);
    procedure edPPCAExit(Sender: TObject);
    procedure btnPlacilaClick(Sender: TObject);
    procedure btnKlubKClick(Sender: TObject);
    procedure btnBonUgodClick(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure edAwardExit(Sender: TObject);
    procedure btnRazdeliRacClick(Sender: TObject);
    procedure btnTBClick(Sender: TObject);
    procedure BtnTBOKClick(Sender: TObject);
    procedure btnDonator_vpisiClick(Sender: TObject);
    procedure cxGrid1DBTableView1FocusedRecordChanged(
      Sender: TcxCustomGridTableView; APrevFocusedRecord,
      AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure cxGrid1DBTableView1EditValueChanged(
      Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem);
//    function GetEditor: TcxCustomEdit;
    function GetEditorWC(AControl: TWinControl): TcxCustomEdit;
    procedure cxGrid1DBTableView1EditChanged(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem);
    procedure btnDonator_brisiClick(Sender: TObject);
    procedure cxGrid1DBTableView1Editing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure cxGrid1DBTableView1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure sqlRez_KKCalcFields(DataSet: TDataSet);
    procedure btnAktivirajClick(Sender: TObject);
    procedure btnBrisanjePlacilaClick(Sender: TObject);
  private
    { Private declarations }
    Aktivna : boolean;
    OperacijaKK,OperacijaOK : boolean;
    ParcialnaVR_R,
    VR_PPCA, VR_IPCA, VR_IOCA, ST_tock,
    VR_racuna, VR_dolg, VR_plac, VR_prize_racuna : Double;
    AW_vrsta_stroska,AW_strm,AW_likvidator,AW_Stat_nalog, AW_Prize_ID : String;

    AW_Autosettled : boolean;
    Iti_T,Zaokrozi_gor : integer;
    editingGridControl: TwinControl; // Variabla, ki drži kontrolo, ki se ureja v gridu

    procedure VstaviNovoPlacilo(VP : integer);
    procedure Storno_BallyPlacilo;
    procedure PrekiniBallyGost;
    procedure ObdelajTocke;
    procedure PobrisiPrivilegePopust;
    function Kontrola_SM5 : boolean;
    procedure PostaviBallyGumbe;
    function PodanIndPopust : boolean;
    procedure PreveriPogojeZaDeljeniRacun;

    function RezervirajBon(ID,P_ID : Integer; var DocNumber : string) : boolean;
    function RezervirajBonDonor(ID,P_ID : Integer; pemso, pime, ppriimek: string; pznesek: currency; var DocNumber : string) : boolean;
    procedure ZapisiPlaciloTB(PrijavaID,
                              P_ID,M_ID, IdNO : integer;
                              emso, ime, priimek : string;
                              Znesek : Double;
                              Dat1,Dat2 : TDateTime;
                              TipPlacila : Integer;
                              DocNum : string);
    procedure PrekiniTB;
//    function StornoTBon(Prijava_id, IdNO : Integer; DocNumber: string): boolean;
  public
    { Public declarations }
    procedure AktivirajPlacilo;
    procedure PostaviDataSet_tblGosti;
//    function DepositBon(var DocNumber : string) : boolean;
//    function DepositBonDonor(pemso, pime, ppriimek: string; pznesek: currency; var DocNumber : string) : boolean;
    function StornoTBon(Prijava_id, IdNO, TipPlacila : Integer; DocNumber: string): boolean;
    procedure DepositTB_InPosljiNaFurs(R_id,R_zap : integer);

    function Validate_TB_OK : boolean;
  end;

var
  frmPlacila: TfrmPlacila;

implementation

uses DataOdjava, OdjavaGlob, DataKronologija, DataSQL,
  DataStor_Cenik, AppGlob, Global_params, UnitListeREC, EmaConst,
  FormOdjava, DataTecaji, UnitPrevod, FormDodaj_Placilo, StrFunc, UmBills, Service1,uServiceProvider,
  U_TB, FormDelamPozor, Globals, ICE5500EcrMain, FormStylesRcp;

{$R *.DFM}

function ListaPrazna : boolean;
begin
  with dmOdjava do
    Result := tblRacuni_plac.BOF AND tblRacuni_plac.EOF;
end;

function NiAkontacija : boolean;
begin
  with dmOdjava do begin
//    Result := (tblRacuni_placREZERVACIJA_ID.value = 0) AND (tblRacuni_plac['DATUM_UPDATE'] = null);
    Result := not (((tblRacuni_placREZERVACIJA_ID.AsInteger <> 0) OR (tblRacuni_placPOGODBA_ID.AsInteger <> 0)) AND
                   (tblRacuni_plac['DATUM_UPDATE'] <> null));

    if (not Result) AND TB_prm AND (tblRacuni_placSTEVILKA.AsString<>'') AND
                                   (tblRacuni_placTIP_PLACILO_ID.AsInteger in [PlaciloTB_prm,PlaciloTB21_prm]) then
      Result := true;
  end;

end;

procedure PobrisiZapisPlacila;
var
  Spor : string;
  OK, KronOK,Del_OK : boolean;

  St_Slipa_int : integer;
  TipKartice,St_Slipa,pRRNreferenca,pRRNreferenca_input: String;
  Napitnina : Currency;
begin
  with dmOdjava do
    if (tblRacuni_placSTATUS.AsInteger = 0) OR
       (Glob_PlacilaRezerv_delete) OR
       ((tblRacuni_placSTATUS.AsInteger = 1) AND (tblRacuni_placPREJEMEK.AsInteger = 1)) OR
       ((tblRacuniSTATUS.AsInteger = 4) {AND (dmOdjava.tblRacuni_placDATUM_PLAC.AsDateTime>=DatumZadnjegaObracuna(TekociObrat))}) OR
       (StornoPlacila AND (dmOdjava.tblRacuni_placDATUM_PLAC.AsDateTime>=DatumZadnjegaObracuna(TekociObrat))) then begin
      if NiAkontacija then begin
        if Prevedi_prm then
          Spor := 'Potvrdi brisanje uplata'
        else
          Spor := 'Potrdi brisanje plaèila';
        if Application.MessageBox(PChar(PrevedenTekst(Spor)), PChar(PrevedenTekst('Brisanje')),
                                  MB_ICONINFORMATION+MB_YESNO) = IDYES then begin

          OK := true;
          KronOK := false;
          Del_OK := false;
          if (Obdelaj_EMA_prm OR Obdelaj_ICE_prm OR Obdelaj_SixPay_prm OR EcrPay_prm) AND (tblRacuni_placSTEVILKA_RACUNA_EMA.AsInteger<>0) then begin
            if Prevedi_prm then
              Spor := 'Potvrdi stornaciju KARTIÈNE UPLATA'
            else
              Spor := 'Potrdi storniranje KARTIÈNEGA PLAÈILA';
            OK := Application.MessageBox(PChar(PrevedenTekst(Spor)), PChar(PrevedenTekst('Storno')),
                                         MB_ICONINFORMATION+MB_YESNO) = IDYES;

            if OK then begin
              frmPlacila.Enabled := false;

              if Obdelaj_SixPay_prm then
                OK := ObdelajStorno_SixPay(tblRacuni_placRACUN_ID.AsInteger,
                                           tblRacuni_placSTEVILKA_RACUNA_EMA.AsInteger,
                                           tblRacuni_placZNESEK.AsFloat+tblRacuni_placNAPITNINA.AsFloat, VodilnaValuta_prm,
                                           tblRacuni_placOSEBA_ID.AsInteger)

              else if EcrPay_prm then begin
                St_Slipa_int := (tblRacuni_placRACUN_ID.AsInteger*100)+tblRacuniRACUN_ZAP.AsInteger+tblRacuni_placPOZICIJA.AsInteger;
                pRRNreferenca_input:=tblRacuni_placM_REF.AsString;
                OK := ECRtransakcija('10',tblRacuni_placZNESEK.AsFloat+tblRacuni_placNAPITNINA.AsFloat,tblRacuni_placRACUN_ID.AsInteger,St_Slipa_int,pRRNreferenca_input , 0{;pNapitnina:Currency=0},
                                     TipKartice, St_Slipa,pRRNreferenca, Napitnina);
              end

              else if Obdelaj_ICE_prm then
                OK := ObdelajStorno_ICE(IniDat_ICE_prm, IntToStr(tblRacuni_placOBRAT_ID.AsInteger)+' RAC:'+IntToStr(tblRacuni_placRACUN_ID.AsInteger),
                                        tblRacuni_placSTEVILKA_RACUNA_EMA.AsString,
                                        tblRacuni_placRACUN_ID.AsInteger,
                                        tblRacuni_placZNESEK.AsFloat, VodilnaValuta_prm,
                                        St_POS_prm, tblRacuni_placOSEBA_ID.AsInteger)

              else if Obdelaj_EMA_prm then
                OK := ObdelajStorno_EMA(tblRacuni_placSTEVILKA_RACUNA_EMA.AsInteger,
                                        tblRacuni_placPOZICIJA.AsInteger,
                                        tblRacuni_placOSEBA_ID.AsInteger,
                                        tblRacuni_placZNESEK.AsFloat);

              frmPlacila.Enabled := true;


              if OK then
                dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,Now,
                                 'STORNIRANJE KARTIÈNEGA PLAÈILA - R:'+
                                 IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                                 IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                                 ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                                 ' - '  +ImeGosta_1 + ' - ' +
                                 tblRacuni_placNazivPlacila.Value+' '+
                                 FormatFloat('###,###,##0.00',tblRacuni_placZNESEK.AsFloat));
            end;
          end
//Igor TB
          else if TB_prm AND (tblRacuni_placSTEVILKA.AsString<>'') AND
                             (tblRacuni_placTIP_PLACILO_ID.AsInteger in [PlaciloTB_prm,PlaciloTB21_prm]) then begin

            if (((tblRacuni_placREZERVACIJA_ID.AsInteger <> 0) OR (tblRacuni_placPOGODBA_ID.AsInteger <> 0)) AND
                 (tblRacuni_plac['DATUM_UPDATE'] <> null)) then begin
               Spor := 'TURISTIÈNI BON JE ŽE REZERVIRAN! '+#13#10+#13#10+
                       'Z BRISANJEM PLAÈILA SE BO STORNIRALA REZERVACIJA TURISTIÈNEGA BONA!'+#13#10+#13#10+
                       'Potrdi storniranje rezervacije turistiènega bona! ';
               OK := Application.MessageBox(PChar(PrevedenTekst(Spor)), PChar(PrevedenTekst('Storno')),
                                         MB_ICONINFORMATION+MB_YESNO) = IDYES;
            end
            else
              OK := true;


            if OK  then
              OK := frmPlacila.StornoTBon(dmOdjava.tblRacuni_placCMP_GOST_ID.AsInteger,
                                          dmOdjava.tblRacuni_placSTR_MESTO.AsInteger,
                                          dmOdjava.tblRacuni_placTIP_PLACILO_ID.AsInteger,
                                          dmOdjava.tblRacuni_placSTEVILKA.AsString);
            if OK then begin
              dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,Now,
                             'BRISANJE PLAÈILA RAÈUNA - R:'+
                             IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                             IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                             ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                             ' - '  +ImeGosta_1 + ' - ' +
                             tblRacuni_placNazivPlacila.Value+' TB:'+ tblRacuni_placSTEVILKA.AsString +'  '+
                             FormatFloat('###,###,##0.00',tblRacuni_placZNESEK.AsFloat));
              KronOK := true;
            end;
          end
          else if DarilniBonDLL_prm AND (tblRacuni_placSTEVILKA.AsString<>'') AND
                                        (MetodaPlacila(tblRacuni_placTIP_PLACILO_ID.AsInteger) = 5) then begin
            if not DarilniBonBrezDLL_prm then begin

              if not BonDLL_aktiv then
                BonDLL_aktiv := InitBonDLL;

              Fstorno_korisceno(StrToInt(dmOdjava.tblRacuni_placSTEVILKA.AsString), tblRacuni_placZNESEK.Value);
            end
            else begin
              BonStorno_korisceno(StrToInt(dmOdjava.tblRacuni_placSTEVILKA.AsString), tblRacuni_placZNESEK.Value);
            end;

            dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,Now,
                           'BRISANJE PLAÈILA RAÈUNA - R:'+
                           IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                           IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                           ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                           ' - '  +ImeGosta_1 + ' - ' +
                           tblRacuni_placNazivPlacila.Value+' BON:'+ tblRacuni_placSTEVILKA.AsString +'  '+
                           FormatFloat('###,###,##0.00',tblRacuni_placZNESEK.AsFloat));
            KronOK := true;
          end
          else if Kuponi_prm AND (tblRacuni_placSTEVILKA.AsString<>'') AND
                                 (MetodaPlacila(tblRacuni_placTIP_PLACILO_ID.AsInteger) = 10) then begin

            Storno_KoristiKupon(dmOdjava.tblRacuni_placVRSTA_REKLAME.AsInteger,dmOdjava.tblRacuni_placSTEVILKA.AsString, tblRacuni_placZNESEK.Value);
            dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,Now,
                           'BRISANJE PLAÈILA RAÈUNA - R:'+
                           IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                           IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                           ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                           ' - '  +ImeGosta_1 + ' - ' +
                           tblRacuni_placNazivPlacila.Value+' KUPON:'+ tblRacuni_placSTEVILKA.AsString +'  '+
                           FormatFloat('###,###,##0.00',tblRacuni_placZNESEK.AsFloat));
            KronOK := true;
          end
          else if Bon_kartica_prm AND (tblRacuni_placSTEVILKA.AsString<>'') AND
                                 (MetodaPlacila(tblRacuni_placTIP_PLACILO_ID.AsInteger) = 14) then begin

            Storno_KoristiBon_kartica(dmOdjava.tblRacuni_placSTEVILKA.AsString, tblRacuni_placZNESEK.Value);
            dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,Now,
                           'BRISANJE PLAÈILA RAÈUNA - R:'+
                           IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                           IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                           ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                           ' - '  +ImeGosta_1 + ' - ' +
                           tblRacuni_placNazivPlacila.Value+' BON:'+ tblRacuni_placSTEVILKA.AsString +'  '+
                           FormatFloat('###,###,##0.00',tblRacuni_placZNESEK.AsFloat));
            KronOK := true;
          end
          else if Dobroimetje_prm AND (tblRacuni_placSTEVILKA.AsString<>'') AND (tblRacuni_placM_REF.AsString<>'') AND
                                 (MetodaPlacila(tblRacuni_placTIP_PLACILO_ID.AsInteger) = 15) then begin

            Storno_KoristiDobroimetje(dmOdjava.tblRacuni_placM_REF.AsString, tblRacuni_placZNESEK.Value);
            dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,Now,
                           'BRISANJE PLAÈILA RAÈUNA - R:'+
                           IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                           IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                           ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                           ' - '  +ImeGosta_1 + ' - ' +
                           tblRacuni_placNazivPlacila.Value+' DOBROIMETJE:'+ tblRacuni_placSTEVILKA.AsString +'  '+
                           FormatFloat('###,###,##0.00',tblRacuni_placZNESEK.AsFloat));
            KronOK := true;
          end
          else if mBillsAktiven_prm AND (tblRacuni_placSTEVILKA.AsString<>'') AND {(tblRacuni_placM_REF.AsString<>'') AND}
                                 (MetodaPlacila(tblRacuni_placTIP_PLACILO_ID.AsInteger) = 16) then begin

            mBillsStorno(dmOdjava.tblRacuniRACUN_ID.AsInteger*100+dmOdjava.tblRacuniRACUN_ZAP.AsInteger,
                         dmOdjava.tblRacuni_placZNESEK.AsCurrency,
                         dmOdjava.tblRacuni_placSTEVILKA.AsString, 'H');
            dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,Now,
                           'BRISANJE PLAÈILA RAÈUNA - R:'+
                           IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                           IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                           ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                           ' - '  +ImeGosta_1 + ' - ' +
                           tblRacuni_placNazivPlacila.Value+' MBILLS:'+ tblRacuni_placSTEVILKA.AsString +'  '+
                           FormatFloat('###,###,##0.00',tblRacuni_placZNESEK.AsFloat));
            KronOK := true;
          end
          else if Bally_prm AND (tblRacuni_placCMP_GOST_ID.AsFloat <> 0) {AND
                                (MetodaPlacila(tblRacuni_placTIP_PLACILO_ID.AsInteger) in [11,12])} then begin

            frmPlacila.Storno_BallyPlacilo;
            KronOK := true;
            Del_OK := true;
          end;


          if OK then begin
            if not KronOK then
              dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,Now,
                               'BRISANJE PLAÈILA RAÈUNA - R:'+
                               IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                               IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                               ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                               ' - '  +ImeGosta_1 + ' - ' +
                               tblRacuni_placNazivPlacila.Value+' '+
                               FormatFloat('###,###,##0.00',tblRacuni_placZNESEK.AsFloat));

            if not Del_OK then
              tblRacuni_plac.Delete;

            tblRacuni_plac.Close;
            tblRacuni_plac.Open;

            IzracunajSkupajPlacila;
            DolociZnesekSkupajRacuna;

            if Bally_prm AND StornoPlacila then
              frmOdjava.PostaviPodatkeRacuna;

          end;
        end;
      end
      else begin
        {SplosnaNapaka('Akontacije ni možno brisati!');}
        if Prevedi_prm then
          Spor := 'Potvrdi brisanje akontacije'
        else
          Spor := 'Potrdi brisanje akontacije';
        if Application.MessageBox(PChar(PrevedenTekst(Spor)), PChar(PrevedenTekst('Brisanje')),
                                  MB_ICONINFORMATION+MB_YESNO) = IDYES then begin

          tblRacuni_plac.Edit;
          tblRacuni_plac['RACUN_ID'] := 0;            { brisanje akontacije }
          tblRacuni_plac['RACUN_ZAP'] := 0;
          tblRacuni_plac['DATUM_PLAC'] := 0;
          tblRacuni_plac['POZICIJA'] := NovaPozicija_plac(0,0);
          tblRacuni_plac.Post;

          dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,Now,
                           'BRISANJE AKONTACIJE RAÈ.- R:'+
                           IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                           IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                           ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                           ' - '  +ImeGosta_1 + ' - ' +
                           tblRacuni_placNazivPlacila.Value+' '+
                           FormatFloat('###,###,##0.00',tblRacuni_placZNESEK.AsFloat)+
                           ' - REZ:'+IntToStr(tblRacuni_placREZERVACIJA_ID.AsInteger));

          tblRacuni_plac.Close;
          tblRacuni_plac.Open;

          IzracunajSkupajPlacila;
          DolociZnesekSkupajRacuna;

          if Bally_prm AND StornoPlacila then
            frmOdjava.PostaviPodatkeRacuna;

        end;
      end;
    end;
end;

{function NovaPozicija_plac(Racun,Zapored:Integer):Integer;
begin
  Result := 1;
  dmSQL.Query('select Max(POZICIJA) as POZICIJA from RACUNI_PLACILA'+
              ' where RACUN_ID='+IntToStr(Racun)+
                ' and RACUN_ZAP='+IntToStr(Zapored), 'dbRecepc');

  if (not dmSQL.Prazno) AND
     (dmSQL.SQL.FieldByName('POZICIJA').AsInteger<>0) then
    Result := dmSQL.SQL.FieldByName('POZICIJA').AsInteger + 1;
end;}

procedure IzracunajNetoZnesek;
var
  B_N : integer;
  Vr_Daj_D : Double;
begin
  with dmOdjava do begin
    B_N := 0;
    if tblRacuni_placPARTNER_ID.AsInteger <> 0 then begin
      dmSQL.Query('select NAC_OBRACUN,TIP_PARTNER from PARTNER where PARTNER_ID='+
                  IntToStr(tblRacuni_placPARTNER_ID.AsInteger), 'dbRecepc');

      {if (not dmSQL.Prazno) AND
         (dmSQL.SQL.FieldByName('NAC_OBRACUN').AsInteger=1) then
        B_N := 1;}

      if (not dmSQL.Prazno) then begin
        if (ProvizijaPog<>-1) AND (dmSQL.SQL.FieldByName('TIP_PARTNER').AsInteger<>TipKreditor_prm) then
          B_N := Provizija_BN_Pog
        else
          B_N := dmSQL.SQL.FieldByName('NAC_OBRACUN').AsInteger;
      end;
    end;

    if B_N<>1 then begin
      tblRacuni_plac['NETO_ZNESEK'] := tblRacuni_placZNESEK.AsFloat -
                                       (tblRacuni_placZNESEK.AsFloat / 100 *
                                        tblRacuni_placPROVIZIJA.AsFloat);
      tblRacuni_plac['DEVIZNI_NETO_ZNESEK'] := tblRacuni_placDEVIZNI_ZNESEK.AsFloat -
                                               (tblRacuni_placDEVIZNI_ZNESEK.AsFloat / 100 *
                                                tblRacuni_placPROVIZIJA.AsFloat);
    end
    else begin
      tblRacuni_plac['NETO_ZNESEK'] := tblRacuni_placZNESEK.AsFloat -
                                       ((tblRacuni_placZNESEK.AsFloat-tblRacuniVRED_DAJATEV.AsFloat) /
                                        100 * tblRacuni_placPROVIZIJA.AsFloat);

      if tblRacuni_placZNESEK.AsFloat<>0 then
        Vr_Daj_D := tblRacuniVRED_DAJATEV.AsFloat * tblRacuni_placDEVIZNI_ZNESEK.AsFloat / tblRacuni_placZNESEK.AsFloat
      else
        Vr_Daj_D := 0;

      tblRacuni_plac['DEVIZNI_NETO_ZNESEK'] := tblRacuni_placDEVIZNI_ZNESEK.AsFloat -
                                            ((tblRacuni_placDEVIZNI_ZNESEK.AsFloat-Vr_Daj_D) /
                                             100 * tblRacuni_placPROVIZIJA.AsFloat);
    end;

    if tblRacuni_placNETO_ZNESEK.AsFloat = tblRacuni_placZNESEK.AsFloat then
      tblRacuni_placPROVIZIJA.AsFloat := 0;
  end;
end;

procedure TfrmPlacila.VstaviNovoPlacilo(VP : integer);
var
  Pozic : LongInt;

  procedure AktivirajAvans(PozicAvans : integer);
  var
    dmSQL1:TdmSql;
    Znesek,NetoZnesek,DevZnesek,DevNetoZnesek,Tecaj : Double;
    ZnesekOld,DevZnesekOld : Double;
    ZnesekStr,NetoZnesekStr,DevZnesekStr,DevNetoZnesekStr,TecajStr, Placilo : string;
    TipPlac : integer;

    function TipPlacilaOK : boolean;
    begin
      Result := true;

      with dmOdjava do
        if (tblRacuni['TIP_PLACILO_ID'] <> Null) then begin
          if tblRacuni['TIP_PLACILO_ID'] <> TipPlac then begin
            Result := false;
            if Prevedi_prm then
              SplosnaNapaka('AKONTACIJU NIJE MOGUÈE PODJELITE MEÐU RAÈUNOM I DOSTAVNICU!')
            else
              SplosnaNapaka('AKONTACIJE NI MOŽNO DELITI MED DAVÈNIM ZAVEZANCEM IN NEZAVEZANCEM!');
          end;
        end;
    end;

  begin
    dmSQL1:=TdmSql.Create(self);
    with dmOdjava do begin
      try
        TipPlac := 0;
        Placilo := '';

        dmSQL1.Query('select PLACILO.TIP_PLACILO, RACUNI_PLACILA.TIP_PLACILO_ID, RACUNI_PLACILA.PARTNER_ID, PLACILO.ZAVEZANEC, RACUNI_PLACILA.VALUTA_ID, RACUNI_PLACILA.STEVILKA, '+
                           'RACUNI_PLACILA.DEVIZNI_ZNESEK, RACUNI_PLACILA.DEVIZNI_NETO_ZNESEK, RACUNI_PLACILA.DATUM_UPDATE '+
                     ' from RACUNI_PLACILA,PLACILO '+
                     'where RACUNI_PLACILA.TIP_PLACILO_ID=PLACILO.TIP_PLACILO_ID '+
                      ' and RACUNI_PLACILA.RACUN_ID=0 and RACUNI_PLACILA.RACUN_ZAP=0 '+
                      ' and RACUNI_PLACILA.POZICIJA='+IntToStr(PozicAvans), 'dbRecepc');
        if (not dmSQL1.Prazno) AND (dmSQL1.SQL.FieldByName('ZAVEZANEC').Value <> Null) then begin
          TipPlac := dmSQL1.SQL.FieldByName('ZAVEZANEC').AsInteger;
          Placilo := dmSQL1.SQL.FieldByName('TIP_PLACILO').AsString;

          if TipPlacilaOK then begin


            if frmDodaj_Placilo.AutoAvansDelni then begin
// Aktiviranje samo delež akontacije
              tblRacuni_placTIP_PLACILO_ID.AsInteger := dmSQL1.SQL.FieldByName('TIP_PLACILO_ID').AsInteger;
              tblRacuni_placPARTNER_ID.AsInteger := dmSQL1.SQL.FieldByName('PARTNER_ID').AsInteger;
              tblRacuni_placDATUM_UPDATE.AsDateTime := dmSQL1.SQL.FieldByName('DATUM_UPDATE').AsDateTime;
              tblRacuni_placSTEVILKA.AsString := dmSQL1.SQL.FieldByName('STEVILKA').AsString;
              IzracunajNetoZnesek;
              IzvediPreracun(true);
              tblRacuni_plac.Post;
              Pozic := tblRacuni_placPOZICIJA.AsInteger;

              ZnesekOld    := tblRacuni_plac['ZNESEK'];
              DevZnesekOld := tblRacuni_plac['DEVIZNI_ZNESEK'];

              Znesek        := dmSQL1.SQL.FieldByName('DEVIZNI_ZNESEK').AsFloat      - ZnesekOld;
              DevZnesek     := dmSQL1.SQL.FieldByName('DEVIZNI_ZNESEK').AsFloat      - DevZnesekOld;
              NetoZnesek    := dmSQL1.SQL.FieldByName('DEVIZNI_NETO_ZNESEK').AsFloat - ZnesekOld;
              DevNetoZnesek := dmSQL1.SQL.FieldByName('DEVIZNI_NETO_ZNESEK').AsFloat - DevZnesekOld;
//              !!! manjka preraèun teèaj in neto !!!!

              str(Znesek:13:2,ZnesekStr);
              str(DevZnesek:13:2,DevZnesekStr);
              str(NetoZnesek:13:2,NetoZnesekStr);
              str(DevNetoZnesek:13:2,DevNetoZnesekStr);

//              Pozic := NovaPozicija_plac(tblRacuni['RACUN_ID'],tblRacuni['RACUN_ZAP']);

              dmSQL.Exec('update RACUNI_PLACILA set ZNESEK='+ZnesekStr +
                                                 ', DEVIZNI_ZNESEK='+DevZnesekStr +
                                                 ', NETO_ZNESEK='+NetoZnesekStr +
                                                 ', DEVIZNI_NETO_ZNESEK='+DevNetoZnesekStr +
                         ' where RACUN_ID=0 and RACUN_ZAP=0 and '+
                                'POZICIJA='+IntToStr(PozicAvans), 'dbRecepc');


              dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,Now,
                               'DELNI PRENOS AKONTAC. V RAÈUN - R:'+
                               IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                               IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                               ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                               ' - '  +ImeGosta_1 + ' - ' +
                               Placilo+' '+
                               FormatFloat('###,###,##0.00',ZnesekOld));


            end
            else begin
// Aktiviranje celotne akontacije
              tblRacuni_plac.Cancel;

              if dmSQL1.SQL.FieldByName('VALUTA_ID').AsInteger = VodilnaValuta_prm then begin
                Tecaj := 1;
                Znesek := dmSQL1.SQL.FieldByName('DEVIZNI_ZNESEK').AsFloat;
                NetoZnesek := dmSQL1.SQL.FieldByName('DEVIZNI_NETO_ZNESEK').AsFloat;
              end
              else begin
                Tecaj := dmTecaji.VrniTec(Date,1, dmSQL1.SQL.FieldByName('VALUTA_ID').AsInteger);
                if EuroAktiven_prm then begin  { euro - teèajnica }
                  Znesek := ZaokroziSIT(dmSQL1.SQL.FieldByName('DEVIZNI_ZNESEK').AsFloat / Tecaj);
                  NetoZnesek := ZaokroziSIT(dmSQL1.SQL.FieldByName('DEVIZNI_NETO_ZNESEK').AsFloat / Tecaj);
                end
                else begin
                  Znesek := ZaokroziSIT(dmSQL1.SQL.FieldByName('DEVIZNI_ZNESEK').AsFloat * Tecaj);
                  NetoZnesek := ZaokroziSIT(dmSQL1.SQL.FieldByName('DEVIZNI_NETO_ZNESEK').AsFloat * Tecaj);
                end;
              end;


              str(Znesek:13:2,ZnesekStr);
              str(NetoZnesek:13:2,NetoZnesekStr);
              str(Tecaj:15:5,TecajStr);

              Pozic := NovaPozicija_plac(tblRacuni['RACUN_ID'],tblRacuni['RACUN_ZAP']);

              dmSQL.Exec('update RACUNI_PLACILA set RACUN_ID='+IntToStr(tblRacuni['RACUN_ID'])+
                                                 ', RACUN_ZAP='+IntToStr(tblRacuni['RACUN_ZAP'])+
                                                 ', OBRAT_ID='+IntToStr(tblRacuni['OBRAT_ID'])+
                                                 ', DATUM_PLAC='+FormatSQLDateTime(Now) +
                                                 ', POZICIJA='+IntToStr(Pozic) +
                                                 ', ZNESEK='+ZnesekStr +
                                                 ', NETO_ZNESEK='+NetoZnesekStr +
                                                 ', TECAJ='+TecajStr +
                         ' where RACUN_ID=0 and RACUN_ZAP=0 and '+
                                'POZICIJA='+IntToStr(PozicAvans), 'dbRecepc');


              dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,Now,
                               'PRENOS AKONTAC. V RAÈUN - R:'+
                               IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                               IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                               ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                               ' - '  +ImeGosta_1 + ' - ' +
                               Placilo+' '+
                               FormatFloat('###,###,##0.00',Znesek));

            end;


            tblRacuni['TIP_PLACILO_ID'] := TipPlac;
            tblRacuni['VRSTA_PROMETA_ID'] := VrstaPromete;
            if (tblRacuni['TIP_PLACILO_ID'] = 1) then begin
              dmSQL1.Query('select PARTNER_ID '+
                           ' from RACUNI_PLACILA '+
                           'where RACUN_ID='+IntToStr(tblRacuniRACUN_ID.AsInteger) +
                            ' and RACUN_ZAP='+IntToStr(tblRacuniRACUN_ZAP.AsInteger) +
                            ' and POZICIJA='+IntToStr(Pozic), 'dbRecepc');
             if (not dmSQL1.Prazno) AND (dmSQL1.SQL.FieldByName('PARTNER_ID').AsInteger <> 0) then
              dmOdjava.tblRacuni['PARTNER_ID'] := dmSQL1.SQL.FieldByName('PARTNER_ID').AsInteger;

            end;

          end;
        end;
      except
      end;
    end;

    dmSQL1.Free;
    dmSQL1:=Nil;
  end;

  procedure ZapisiRacun_Avansi;
  const
    Tar_id : integer = 10;
  var
    Znesek_str : string;
    AvansID : LongInt;
  begin
    if dmOdjava.tblRacuni_plac['TIP_PLACILO_ID'] = AvansREC_prm then begin

      AvansID := dmOdjava.tblRacuni_placRACUN_AVANSI_ID.AsInteger;
      if AvansID<>0 then begin
        str(dmOdjava.tblRacuni_placZNESEK.AsFloat:13:2,Znesek_str);
        dmSQL.Exec('update RACUN_AVANSIGL set SALDO = SALDO - '+Znesek_str+' where RACUN_AVANSI_ID = '+IntToStr(AvansID), 'DBRECEPC');
      end;

    end;
  end;

begin
  with dmOdjava do begin
    IzvediPreracun(false);
    tblRacuni_plac.Insert;
    tblRacuni_plac['RACUN_ID'] := tblRacuni['RACUN_ID'];
    tblRacuni_plac['RACUN_ZAP'] := tblRacuni['RACUN_ZAP'];
    tblRacuni_plac['POZICIJA'] := NovaPozicija_plac(tblRacuni['RACUN_ID'],
                                                    tblRacuni['RACUN_ZAP']);
// Igor 05.09.2013 >>
    if VP <> 0 then
      tblRacuni_plac['TIP_PLACILO_ID'] := VP
    else
      tblRacuni_plac['TIP_PLACILO_ID'] := Defolt_placilo_prm;
// Igor 05.09.2013 <<
    {if MsSql then
      tblRacuni_plac['PARTNER_ID'] := 0;}
    tblRacuni_plac['ZNESEK'] := tblRacuni['DOLG_RACUNA'];
    tblRacuni_plac['DEVIZNI_ZNESEK'] := tblRacuni['DOLG_RACUNA'];
    tblRacuni_plac['VALUTA_ID'] := VodilnaValuta_prm;
    tblRacuni_plac['STATUS'] := 0 {tblRacuni['STATUS']};
    tblRacuni_plac['DATUM_PLAC'] := Now;
    tblRacuni_plac['OBRAT_ID'] := tblRacuni['OBRAT_ID'];
    tblRacuni_plac['PROVIZIJA'] := 0;
    if Pavsal then
      tblRacuni_plac['POGODBA_ID'] := dmOdjava.StPogodbe;

    if DelovniNalogVsaPlacila_prm AND (dmOdjava.DelovniNalogPog<>0) then
      tblRacuni_placSTAT_NALOG.AsInteger := dmOdjava.DelovniNalogPog;

    IzvediPreracun(true);
    tblRacuni_plac['OSEBA_ID'] := TekocaOseba;

    if frmDodaj_Placilo.ShowModal = mrOK then begin
      if frmDodaj_Placilo.AutoCeki then begin
        dmOdjava.PlacBrezPop := (Recepcija_prm='CATEZ') AND (dmOdjava.tblRacuni_placPopust_id.AsInteger = 0);
        dmOdjava.tblRacuni['TIP_PLACILO_ID'] := Placilo_Zavezanec(tblRacuni_placTIP_PLACILO_ID.AsInteger);
        dmOdjava.tblRacuni['VRSTA_PROMETA_ID'] := VrstaPromete;
        dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,Now,
                         'VPIS PLAÈILA V RAÈUN    - R:'+
                         IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                         IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                         ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                         ' - '  +ImeGosta_1 + ' - ' +
                         tblRacuni_placNazivPlacila.Value+' obroki '+
                         FormatFloat('###,###,##0.00',tblRacuni_placZNESEK.AsFloat));
        tblRacuni_plac.Cancel;
      end
      else begin
        IzracunajNetoZnesek;
        IzvediPreracun(true);
        tblRacuni_plac.Post;
        Pozic := tblRacuni_placPOZICIJA.AsInteger;

        if not dmOdjava.PlacBrezPop then
          dmOdjava.PlacBrezPop := (Recepcija_prm='CATEZ') AND
                                  (dmOdjava.tblRacuni_placPopust_id.AsInteger = 0) AND
                                  (not (dmOdjava.tblRacuni_placTIP_PLACILO_ID.AsInteger in [AvansDNZ_prm,AvansDZ_prm,AvansDB_prm]));

        dmOdjava.tblRacuni['TIP_PLACILO_ID'] := Placilo_Zavezanec(tblRacuni_placTIP_PLACILO_ID.AsInteger);
        dmOdjava.tblRacuni['VRSTA_PROMETA_ID'] := VrstaPromete;

        if Bally_prm then begin
          btnKlubK.Enabled := false;
          btnBonUgod.Enabled := false;
        end;

        if Racun_Avansi_prm then
          ZapisiRacun_Avansi;

        if Fiskal_prm AND StornoPlacila AND ReadOnly then begin
          if OrgZavezanec <> dmOdjava.tblRacuni['TIP_PLACILO_ID'] then
            dmOdjava.tblRacuni['STATUS'] := 1
          else if OrgStatus <> dmOdjava.tblRacuni['STATUS'] then
            dmOdjava.tblRacuni['STATUS'] := OrgStatus;
        end;

        {CurrZavezanec := Placilo_Zavezanec(tblRacuni_placTIP_PLACILO_ID.AsInteger);}

        if DarilniBonDLL_prm AND (tblRacuni_placSTEVILKA.AsString<>'') AND
                                 (MetodaPlacila(tblRacuni_placTIP_PLACILO_ID.AsInteger) = 5) then
          dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,Now,
                           'VPIS PLAÈILA V RAÈUN    - R:'+
                           IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                           IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                           ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                           ' - '  +ImeGosta_1 + ' - ' +
                           tblRacuni_placNazivPlacila.Value+' BON:'+ tblRacuni_placSTEVILKA.AsString +'  '+
                           FormatFloat('###,###,##0.00',tblRacuni_placZNESEK.AsFloat))
        else if Kuponi_prm AND (tblRacuni_placSTEVILKA.AsString<>'') AND
                               (MetodaPlacila(tblRacuni_placTIP_PLACILO_ID.AsInteger) = 10) then
          dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,Now,
                           'VPIS PLAÈILA V RAÈUN    - R:'+
                           IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                           IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                           ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                           ' - '  +ImeGosta_1 + ' - ' +
                           tblRacuni_placNazivPlacila.Value+' KUPON:'+ tblRacuni_placSTEVILKA.AsString +'  '+
                           FormatFloat('###,###,##0.00',tblRacuni_placZNESEK.AsFloat))
        else if Bon_kartica_prm AND (tblRacuni_placSTEVILKA.AsString<>'') AND
                               (MetodaPlacila(tblRacuni_placTIP_PLACILO_ID.AsInteger) = 14) then
          dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,Now,
                           'VPIS PLAÈILA V RAÈUN    - R:'+
                           IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                           IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                           ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                           ' - '  +ImeGosta_1 + ' - ' +
                           tblRacuni_placNazivPlacila.Value+' BON:'+ tblRacuni_placSTEVILKA.AsString +'  '+
                           FormatFloat('###,###,##0.00',tblRacuni_placZNESEK.AsFloat))
        else if Dobroimetje_prm AND (tblRacuni_placSTEVILKA.AsString<>'') AND (tblRacuni_placM_REF.AsString<>'') AND
                               (MetodaPlacila(tblRacuni_placTIP_PLACILO_ID.AsInteger) = 15) then
          dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,Now,
                           'VPIS PLAÈILA V RAÈUN    - R:'+
                           IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                           IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                           ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                           ' - '  +ImeGosta_1 + ' - ' +
                           tblRacuni_placNazivPlacila.Value+' DOBROIMETJE:'+ tblRacuni_placSTEVILKA.AsString +'  '+
                           FormatFloat('###,###,##0.00',tblRacuni_placZNESEK.AsFloat))
        else if mBillsAktiven_prm AND (tblRacuni_placSTEVILKA.AsString<>'') AND {(tblRacuni_placM_REF.AsString<>'') AND}
                               (MetodaPlacila(tblRacuni_placTIP_PLACILO_ID.AsInteger) = 16) then
          dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,Now,
                           'VPIS PLAÈILA V RAÈUN    - R:'+
                           IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                           IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                           ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                           ' - '  +ImeGosta_1 + ' - ' +
                           tblRacuni_placNazivPlacila.Value+' MBILLS:'+ tblRacuni_placSTEVILKA.AsString +'  '+
                           FormatFloat('###,###,##0.00',tblRacuni_placZNESEK.AsFloat))
        else if tblRacuni_placPARTNER_ID.AsInteger <> 0 then
          dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,Now,
                           'VPIS PLAÈILA V RAÈUN    - R:'+
                           IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                           IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                           ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                           ' - '  +ImeGosta_1 + ' - ' +
                           tblRacuni_placNazivPlacila.Value+' '+
                           '('+IntToStr(tblRacuni_placPARTNER_ID.AsInteger)+') '+
                           FormatFloat('###,###,##0.00',tblRacuni_placZNESEK.AsFloat))
        else
          dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,Now,
                           'VPIS PLAÈILA V RAÈUN    - R:'+
                           IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                           IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                           ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                           ' - '  +ImeGosta_1 + ' - ' +
                           tblRacuni_placNazivPlacila.Value+' '+
                           FormatFloat('###,###,##0.00',tblRacuni_placZNESEK.AsFloat));
      end;


      IzracunajSkupajPlacila;
      DolociZnesekSkupajRacuna;

      if (tblRacuni['DOLG_RACUNA'] = 0) AND frmPlacila.Aktivna then begin
        frmPlacila.Close;             { racun je placan - izhod }
      end
      else begin
        tblRacuni_plac.Close;
        tblRacuni_plac.Open;
        tblRacuni_plac.Locate('RACUN_ID;RACUN_ZAP;POZICIJA',
                              VarArrayOf([tblRacuni['RACUN_ID'],tblRacuni['RACUN_ZAP'],Pozic]),[]);
        PrekiniBallyGost;
      end;
    end
    else if frmDodaj_Placilo.AutoAvans then begin

//      tblRacuni_plac.Cancel;

      AktivirajAvans(frmDodaj_Placilo.AutoAvansPozic);

      IzracunajSkupajPlacila;
      DolociZnesekSkupajRacuna;

      if (tblRacuni['DOLG_RACUNA'] = 0) AND frmPlacila.Aktivna then begin
        frmPlacila.Close;             { racun je placan - izhod }
      end
      else begin
        tblRacuni_plac.Close;
        tblRacuni_plac.Open;
        tblRacuni_plac.Locate('RACUN_ID;RACUN_ZAP;POZICIJA',
                              VarArrayOf([tblRacuni['RACUN_ID'],tblRacuni['RACUN_ZAP'],Pozic]),[]);
      end;
    end
    else begin
      tblRacuni_plac.Cancel;

      if Bally_prm then begin
        if btnKlubK.Enabled and (dmOdjava.tblRacuni['CRM_ID'] <> 0) then begin
          dmOdjava.tblRacuni['CRM_ID'] := null;
          PobrisiPrivilegePopust;
        end;
      end;

    end;
    IzvediPreracun(true);
  end;
end;

procedure PopraviPlacilo;
var
  Spor : string;
  CurRec : TRecBuf;
  //CurRec : array[0..1000] of Char;
  ZnesekOld,DevZnesekOld : Double;
  Pozic : LongInt;

  procedure PostaviOstanekAkontacije;
  var TempActiveBuffer : TRecBuf;
  begin
    with dmOdjava do begin
      IzvediPreracun(false);
      //tblRacuni_plac.GetCurrentRecord(CurRec);
      //tblRacuni_plac.Insert;
      //TempActiveBuffer := tblRacuni_plac.ActiveBuffer;
      //Move(CurRec,TempActiveBuffer,tblRacuni_plac.RecordSize);
      frmOdjava.KopirajZapis(tblRacuni_plac);

      tblRacuni_plac['ZNESEK'] := ZnesekOld - tblRacuni_plac['ZNESEK'];
      tblRacuni_plac['DEVIZNI_ZNESEK'] := DevZnesekOld - tblRacuni_plac['DEVIZNI_ZNESEK'];
      tblRacuni_plac['RACUN_ID'] := 0;            { brisanje akontacije }
      tblRacuni_plac['RACUN_ZAP'] := 0;
      tblRacuni_plac['DATUM_PLAC'] := 0;
      tblRacuni_plac['POZICIJA'] := NovaPozicija_plac(0,0);
      IzracunajNetoZnesek;
      IzvediPreracun(true);
      tblRacuni_plac.Post;
    end;
  end;

  function NiDovoljenaSprememba : boolean;
  var
    AvansID : LongInt;
  begin
    Result := true;

    AvansID := dmOdjava.tblRacuni_placRACUN_AVANSI_ID.AsInteger;
    if AvansID<>0 then begin

      dmSQL.Query('select RACUN_AVANSI_ID, REZERVACIJA_ID, SALDO from RACUN_AVANSIGL '+
                  ' where RACUN_AVANSI_ID = '+IntToStr(AvansID), 'DBRECEPC');

      if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('RACUN_AVANSI_ID').AsInteger = AvansID) then begin

        Result := dmSQL.SQL.FieldByName('REZERVACIJA_ID').AsInteger = 0;

      end;
    end;
  end;

begin
  with dmOdjava do
    if (tblRacuni_placSTATUS.AsInteger = 0) OR
       ((tblRacuni_placSTATUS.AsInteger = 1) AND AvansDnevnaBlokada_prm) OR
       ((tblRacuni_placSTATUS.AsInteger = 1) AND (tblRacuni_placPREJEMEK.AsInteger = 1)) OR
       ((tblRacuni_placSTATUS.AsInteger = 1) AND (tblRacuni_plac['RCP_PLACILO_ID'] <> null)) OR
       ((tblRacuniSTATUS.AsInteger = 4) {AND (dmOdjava.tblRacuni_placDATUM_PLAC.AsDateTime>=DatumZadnjegaObracuna(TekociObrat))}) OR
       (StornoPlacila AND (dmOdjava.tblRacuni_placDATUM_PLAC.AsDateTime>=DatumZadnjegaObracuna(TekociObrat)))  then begin

      if (Obdelaj_EMA_prm OR Obdelaj_ICE_prm OR Obdelaj_SixPay_prm OR EcrPay_prm) AND (tblRacuni_placSTEVILKA_RACUNA_EMA.AsInteger<>0) then Exit;

      if DarilniBonDLL_prm AND (tblRacuni_placSTEVILKA.AsString<>'') AND
                               (MetodaPlacila(tblRacuni_placTIP_PLACILO_ID.AsInteger) = 5) then
        Exit
      else if Kuponi_prm AND (tblRacuni_placSTEVILKA.AsString<>'') AND
                             (MetodaPlacila(tblRacuni_placTIP_PLACILO_ID.AsInteger) = 10) then
        Exit
      else if Bon_kartica_prm AND (tblRacuni_placSTEVILKA.AsString<>'') AND
                             (MetodaPlacila(tblRacuni_placTIP_PLACILO_ID.AsInteger) = 14) then
        Exit
      else if Dobroimetje_prm AND (tblRacuni_placSTEVILKA.AsString<>'') AND (tblRacuni_placM_REF.AsString<>'') AND
                             (MetodaPlacila(tblRacuni_placTIP_PLACILO_ID.AsInteger) = 15) then
        Exit
      else if mBillsAktiven_prm AND (tblRacuni_placSTEVILKA.AsString<>'') AND {(tblRacuni_placM_REF.AsString<>'') AND}
                             (MetodaPlacila(tblRacuni_placTIP_PLACILO_ID.AsInteger) = 16) then
        Exit
      else if Bally_prm AND (dmOdjava.tblRacuni_placMetoda.AsInteger in [8,11,12]) then
        Exit
// Igor TB
      else if TB_prm AND (dmOdjava.tblRacuni_plac['TIP_PLACILO_ID'] = PlaciloTB_prm) then
        Exit
      else if TB_prm AND (dmOdjava.tblRacuni_plac['TIP_PLACILO_ID'] = PlaciloTB21_prm) then
        Exit
      else if Racun_Avansi_prm AND (dmOdjava.tblRacuni_plac['TIP_PLACILO_ID'] = AvansREC_prm) and NiDovoljenaSprememba then
        Exit;



      if NiAkontacija then begin
        tblRacuni_plac.Edit;

        if frmDodaj_Placilo.ShowModal = mrOK then begin
          IzracunajNetoZnesek;
          IzvediPreracun(true);
          tblRacuni_plac.Post;
          Pozic := tblRacuni_placPOZICIJA.AsInteger;

          dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,Now,
                           'SPREMEMBA PLAÈILA RAÈ.  - R:'+
                           IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                           IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                           ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                           ' - '  +ImeGosta_1 + ' - ' +
                           tblRacuni_placNazivPlacila.Value+' '+
                           FormatFloat('###,###,##0.00',tblRacuni_placZNESEK.AsFloat));

          IzracunajSkupajPlacila;
          DolociZnesekSkupajRacuna;

          if (tblRacuni['DOLG_RACUNA'] = 0) AND frmPlacila.Aktivna then begin
            frmPlacila.Close;             { racun je placan - izhod }
          end
          else begin
            tblRacuni_plac.Close;
            tblRacuni_plac.Open;
            tblRacuni_plac.Locate('RACUN_ID;RACUN_ZAP;POZICIJA',
                                  VarArrayOf([tblRacuni['RACUN_ID'],tblRacuni['RACUN_ZAP'],Pozic]),[]);
          end;
        end
        else
          tblRacuni_plac.Cancel;
      end

      else begin
        {SplosnaNapaka('Akontacije ni možno spreminjati!');}
        Spor := 'Spreminjanje vrednosti akontacije';
        if Application.MessageBox(PChar(PrevedenTekst(Spor)), '',
                                  MB_ICONINFORMATION+MB_YESNO) = IDYES then begin
          ZnesekOld := tblRacuni_plac['ZNESEK'];
          DevZnesekOld := tblRacuni_plac['DEVIZNI_ZNESEK'];
          tblRacuni_plac.Edit;

          if frmDodaj_Placilo.ShowModal = mrOK then begin
            IzracunajNetoZnesek;
            IzvediPreracun(true);
            tblRacuni_plac.Post;
            Pozic := tblRacuni_placPOZICIJA.AsInteger;

            dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,Now,
                             'SPREMEMBA AKONTAC. RAÈ. - R:'+
                             IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                             IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                             ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                             ' - '  +ImeGosta_1 + ' - ' +
                             tblRacuni_placNazivPlacila.Value+' '+
                             FormatFloat('###,###,##0.00',tblRacuni_placZNESEK.AsFloat)+
                             ' - REZ:'+IntToStr(tblRacuni_placREZERVACIJA_ID.AsInteger));

            if ZnesekOld <> tblRacuni_plac['ZNESEK'] then
              PostaviOstanekAkontacije;

            IzracunajSkupajPlacila;
            DolociZnesekSkupajRacuna;


            if (tblRacuni['DOLG_RACUNA'] = 0) AND frmPlacila.Aktivna then begin
              frmPlacila.Close;             { racun je placan - izhod }
            end
            else begin
              tblRacuni_plac.Close;
              tblRacuni_plac.Open;
              tblRacuni_plac.Locate('RACUN_ID;RACUN_ZAP;POZICIJA',
                                    VarArrayOf([tblRacuni['RACUN_ID'],tblRacuni['RACUN_ZAP'],Pozic]),[]);
            end;
          end
          else
            tblRacuni_plac.Cancel;
        end;
      end;
    end;

  IzvediPreracun(true);
end;

procedure TfrmPlacila.PobrisiPrivilegePopust;
var
  K_Nivo : string;
begin
  with dmOdjava do begin
    if ((tblRacuniPOPUST_ID_1.AsInteger <> 0) AND JePrivilegePopust(tblRacuniPOPUST_ID_1.AsInteger,K_Nivo)) then begin
      tblRacuniPOPUST_ID_1.ReadOnly := false;
      tblRacuniPROC_POPUST_1.ReadOnly := false;
      tblRacuniZNESEK_POPUST_1.ReadOnly := false;
      tblRacuni['POPUST_ID_1'] := Null;
      tblRacuni['PROC_POPUST_1'] := Null;
      tblRacuni['ZNESEK_POPUST_1'] := Null;
      DolociZnesekSkupajRacuna;
    end;

    if ((tblRacuniPOPUST_ID_2.AsInteger <> 0) AND JePrivilegePopust(tblRacuniPOPUST_ID_2.AsInteger,K_Nivo)) then begin
      tblRacuniPOPUST_ID_2.ReadOnly := false;
      tblRacuniPROC_POPUST_2.ReadOnly := false;
      tblRacuniZNESEK_POPUST_2.ReadOnly := false;
      tblRacuni['POPUST_ID_2'] := Null;
      tblRacuni['PROC_POPUST_2'] := Null;
      tblRacuni['ZNESEK_POPUST_2'] := Null;
      DolociZnesekSkupajRacuna;
    end;

    if ((tblRacuniPOPUST_ID_3.AsInteger <> 0) AND JePrivilegePopust(tblRacuniPOPUST_ID_3.AsInteger,K_Nivo)) then begin
      tblRacuniPOPUST_ID_3.ReadOnly := false;
      tblRacuniPROC_POPUST_3.ReadOnly := false;
      tblRacuniZNESEK_POPUST_3.ReadOnly := false;
      tblRacuni['POPUST_ID_3'] := Null;
      tblRacuni['PROC_POPUST_3'] := Null;
      tblRacuni['ZNESEK_POPUST_3'] := Null;
      DolociZnesekSkupajRacuna;
    end;

    if ((tblRacuniPOPUST_ID_4.AsInteger <> 0) AND JePrivilegePopust(tblRacuniPOPUST_ID_4.AsInteger,K_Nivo)) then begin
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

procedure TfrmPlacila.grdPlacilaKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);

  function DovoljenoOdznacenje : boolean;
  begin
    Result := false;

    if StornoPlacila then
      Exit;

    if dmOdjava.PrviRacun OR
      (dmOdjava.PrvicDeljeni AND (dmOdjava.tblRacuni['RACUN_ID']=dmOdjava.StRacuna_2)) OR
      ((not KoncniRezime_prm) AND (not PrivzetiDNZ_DZ_prm)) then
      Result := true

    else if {StornoPlacila OR} (dmOdjava.tblRacuniSTATUS.AsInteger = 4) then begin
      dmSQL.Query('select count(RACUN_ID) as CNT from RACUNI '+
                  'where STATUS<>3 '+
                   ' and RACUN_ID = '+IntToStr(dmOdjava.tblRacuniRACUN_ID.AsInteger), 'dbRecepc');

      if (not dmSQL.Prazno) then{AND
         (dmSQL.SQL.FieldByName('CNT').AsInteger=1) then
        Result := true;}
        if (dmSQL.SQL.FieldByName('CNT').AsInteger=1) OR
           ((dmSQL.SQL.FieldByName('CNT').AsInteger>1) AND (not KoncniRezime_prm) AND (not PrivzetiDNZ_DZ_prm))then
          Result := true;
    end;
  end;

begin
  case Key of
    VK_Escape : begin
                  Key := 0;
                  Close;
                end;
    VK_Delete : if (not ReadOnly) OR
                   (StornoPlacila AND (dmOdjava.tblRacuni_placDATUM_PLAC.AsDateTime>=DatumZadnjegaObracuna(dmOdjava.TekociObrat))) then begin
                  Key := 0;
                  if not ListaPrazna then begin
                    PobrisiZapisPlacila;
                    if ListaPrazna then
                      frmOdjava.btnEscape.Enabled := true;

                    if ListaPrazna AND DovoljenoOdznacenje then begin
                      dmOdjava.tblRacuni['TIP_PLACILO_ID'] := Null;
                      if dmOdjava.Pavsal then
                        dmOdjava.tblRacuni['VRSTA_PROMETA_ID'] := 2
                      else
                        dmOdjava.tblRacuni['VRSTA_PROMETA_ID'] := 0;
                      dmOdjava.PlacBrezPop := false;

//                      if TB_prm then
//                        btnTB.Enabled := true;

                      if Bally_prm then begin
                        btnKlubK.Enabled := true;
                        btnBonUgod.Enabled := true;
                        if dmOdjava.tblRacuni['CRM_ID'] <> 0 then begin
                          dmOdjava.tblRacuni['CRM_ID'] := null;
                          PobrisiPrivilegePopust;
                        end;
                      end;

                      {dmOdjava.CurrZavezanec := 99}
                    end
                    else if Bally_prm AND (not ListaPrazna)  then
                      PostaviBallyGumbe;

                  end;
                end;
    VK_Insert : if (not ReadOnly) OR
                   (StornoPlacila AND (dmOdjava.tblRacuniDOLG_RACUNA.AsFloat<>0)) then begin
                  Key := 0;
                  grdPlacila.SetFocus;
                  VstaviNovoPlacilo(0);
                end;
    VK_RETURN : if (not ReadOnly) OR
                   (StornoPlacila AND (dmOdjava.tblRacuni_placDATUM_PLAC.AsDateTime>=DatumZadnjegaObracuna(dmOdjava.TekociObrat))) then begin
                  Key := 0;
                  grdPlacila.SetFocus;
                  if ListaPrazna then
                    VstaviNovoPlacilo(0)
                  else
                    PopraviPlacilo;
                end;
  end;

  if (ssCtrl in Shift) and (Key=VK_Delete) then
    Key := 0;
end;

procedure TfrmPlacila.FormActivate(Sender: TObject);
begin
  with dmOdjava do begin
  {  if tblRacuni_plac.Active then
       tblRacuni_plac.Active:=False;
    tblRacuni_plac.Active:=True;
    tblRacuni_plac.IndexFieldNames := 'RACUN_ID;RACUN_ZAP;TIP_PLACILO_ID;PARTNER_ID';

    {tblRacuni_plac.SetRange([tblRacuni['RACUN_ID'],tblRacuni['RACUN_ZAP']],
                            [tblRacuni['RACUN_ID'],tblRacuni['RACUN_ZAP']]);
    tblRacuni_plac.Refresh;}

    {if ListaPrazna then
      CurrZavezanec := 99
    else
      CurrZavezanec := Placilo_Zavezanec(tblRacuni_placTIP_PLACILO_ID.AsInteger);}
  end;
end;


procedure TfrmPlacila.PostaviBallyGumbe;
begin
  with dmOdjava do begin
    if ListaPrazna then begin
      btnKlubK.Enabled := true;
      btnBonUgod.Enabled := true;
    end
    else if (dmOdjava.tblRacuniTIP_PLACILO_ID.AsInteger = 1) then begin
      btnKlubK.Enabled := false;
      btnBonUgod.Enabled := false;
    end
    else begin
      dmSQL.Query('select sum(RP.ZNESEK) as ZNESEK from RACUNI_PLACILA RP, PLACILO P '+
                ' where RP.TIP_PLACILO_ID = P.TIP_PLACILO_ID '+
                  ' and P.METODA not in (8,11,12) '+
                  ' and RP.RACUN_ID = '+IntToStr(tblRacuniRACUN_ID.AsInteger) +
                  ' and RP.RACUN_ZAP= '+IntToStr(tblRacuniRACUN_ZAP.AsInteger), 'dbRecepc');

      if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('ZNESEK').AsFloat > 0) then begin
        btnKlubK.Enabled := false;
        btnBonUgod.Enabled := false;
      end
      else begin
        dmSQL.Query('select sum(RP.ZNESEK_1) as ZNESEK from RACUNI_PLACILA RP, PLACILO P '+
                  ' where RP.TIP_PLACILO_ID = P.TIP_PLACILO_ID '+
                    ' and P.METODA in (11) '+
                    ' and RP.RACUN_ID = '+IntToStr(tblRacuniRACUN_ID.AsInteger) +
                    ' and RP.RACUN_ZAP= '+IntToStr(tblRacuniRACUN_ZAP.AsInteger), 'dbRecepc');

        if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('ZNESEK').AsFloat > 0) then begin
          btnKlubK.Enabled := true;
          btnBonUgod.Enabled := false;
        end
        else begin
          btnKlubK.Enabled := true;
          btnBonUgod.Enabled := true;
        end;
      end;
    end;
  end;
end;

procedure TfrmPlacila.AktivirajPlacilo;

  function BrezPlacil_Rez_KK : boolean;
  begin
    Result := true;

    if Obdelaj_SixPay_prm and Rezerviraj_SixPay_prm then
      Result := sqlRez_KK.BOF AND sqlRez_KK.EOF;

  end;

begin
  with dmOdjava do begin
    tblRacuni_plac.Close;
    tblRacuni_plac.paramByName('Rac').AsInteger:=tblRacuniRACUN_ID.AsInteger;
    tblRacuni_plac.paramByName('Zap').AsInteger:=tblRacuniRACUN_ZAP.AsInteger;
    tblRacuni_plac.Open;

    if Obdelaj_SixPay_prm and Rezerviraj_SixPay_prm then begin
      sqlRez_KK.Close;
      sqlRez_KK.paramByName('RacId').AsInteger:=tblRacuniRACUN_ID.AsInteger;
      sqlRez_KK.Open;
    end;



    {if tblRacuni_plac.Active then
       tblRacuni_plac.Active:=False;
    tblRacuni_plac.Active:=True;
    tblRacuni_plac.IndexFieldNames := 'RACUN_ID;RACUN_ZAP;TIP_PLACILO_ID;PARTNER
    _ID';}

    if Bally_prm then begin
//      grdPlacila.SetFocus;

      PostaviBallyGumbe;

      btnKlubK.Font.Color := clBlack;
      btnKlubK.Font.Style := [];
      btnBonUgod.Font.Color := clBlack;
      btnBonUgod.Font.Style := [];

      if (dmOdjava.BallyGost_id <> 0) AND (BallyOhraniPlacnika_prm) then begin
        pnlBallyGost.Visible := true;
        pnlBallyGost.Enabled := false;
        pnlBallyBon.Visible := false;
        pnlBallyKK.Visible := false;
        pnlBallyPay.Visible := false;
        frmPlacila.Height := 300 + pnlBallyGost.Height;
        pnlBallyGost.Top := pnlBally.Top + pnlBally.Height;
        StatusBar1.Top := pnlBallyGost.Top + pnlBallyGost.Height;

        Edit1.Text := FloatToStr(dmOdjava.BallyGost_id);
        Edit2.Text := dmOdjava.BallyGost_Ime;
        Edit3.Text := dmOdjava.BallyGost_Klub;
        Edit4.Text := FloatToStr(dmOdjava.BallyGost_Stanje);
        Label20.Visible := false;
        edAward.Visible := false;

//        PodajGosta;
      end
      else begin
        pnlBallyGost.Visible := false;
        pnlBallyBon.Visible := false;
        pnlBallyKK.Visible := false;
        pnlBallyPay.Visible := false;
        frmPlacila.Height := 300;
        Edit1.Text := '';
        Edit2.Text := '';
        Edit3.Text := '';
        Edit4.Text := '';
      end;
    end;

    if (not ReadOnly) AND (not Bally_prm) AND (not TB_prm) AND ListaPrazna AND BrezPlacil_Rez_KK then begin

      frmPlacila.Visible := true;
      Aktivna := false;

      VstaviNovoPlacilo(0);

      frmPlacila.Hide;

      if tblRacuni['DOLG_RACUNA'] <> 0 then begin
        Aktivna := true;
        frmPlacila.ShowModal;
      end;
    end
    else begin
      Aktivna := true;

      if TB_prm then
        PrekiniTB;

      frmPlacila.ShowModal;
    end;
  end
end;

procedure TfrmPlacila.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  if (StornoPlacila AND (dmOdjava.tblRacuniDOLG_RACUNA.AsFloat<>0)) then begin
    if Prevedi_prm then
      SplosnaNapaka('Plaèanje nije zakljuèeno!')
    else
      SplosnaNapaka('Plaèilo ni zakljuèeno!');
    CanClose := false;
  end;
end;

procedure TfrmPlacila.FormCreate(Sender: TObject);
begin
  if not Bally_prm then begin
    pnlBally.Visible := false;
    pnlBallyGost.Visible := false;
    pnlBallyBon.Visible := false;
    pnlBallyKK.Visible := false;
    pnlBallyPay.Visible := false;
    pnlTB.Visible := false;

    frmPlacila.Height := 212;
    frmPlacila.Width := 750;
    btnTB.Visible := false;

    if TB_prm then begin
      pnlBally.Visible := true;
      btnKlubK.Visible := false;
      btnBonUgod.Visible := false;
      frmPlacila.Height := 300;
      frmPlacila.Width := 1130; //820;
      btnTB.Visible := true;
    end;
  end
  else begin
    pnlBally.Visible := true;
    pnlBallyGost.Visible := false;
    pnlBallyBon.Visible := false;
    pnlBallyKK.Visible := false;
    pnlBallyPay.Visible := false;
    pnlTB.Visible := false;
    frmPlacila.Height := 300;
    frmPlacila.Width := 600;
    Label7.Visible := BallyShowStanje_prm;
    Edit4.Visible := BallyShowStanje_prm;

    btnKlubK.Visible := Bally_KK_ok_prm;
    btnBonUgod.Visible := Bally_BU_ok_prm;

    btnTB.Visible := false;

    if TB_prm then begin
      pnlBally.Visible := true;
      frmPlacila.Height := 300;
      frmPlacila.Width := 1130; //820;
      btnTB.Visible := true;
    end;
  end;

  pnlRez_KK.Visible := Obdelaj_SixPay_prm and Rezerviraj_SixPay_prm;
  if pnlRez_KK.Visible then begin
    frmPlacila.Height := frmPlacila.Height + pnlRez_KK.Height;
    frmPlacila.Width := 860;
  end;

  StatusBar1.Top := frmPlacila.Height;
  frmPlacila.Position := poScreenCenter;

end;


procedure TfrmPlacila.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if (ActiveControl is TDBGrid) then
    Exit;

  if Key = #13 then begin                        { if it's an enter key }
    Key := #0;                                   { eat enter key }
    Perform(WM_NEXTDLGCTL, 0, 0);                { move to next control }
  end;
end;

procedure TfrmPlacila.Edit1Exit(Sender: TObject);
var
  G_id : Double;

  function JeRocniVpis(str:string) : boolean;
  begin
    result := not ((length(str)>12) and (copy(str,1,3)='%45'));
  end;

begin
  if (ActiveControl = edPPCA) OR (ActiveControl = BtnOK) then begin

    if Edit1.Text = '' then begin
      Edit1.SetFocus;
      Exit;
    end;

    if (not Glob_BallyRocniVpisG_id) AND JeRocniVpis(Edit1.Text) then begin
      Edit1.Text := '';
      Edit1.SetFocus;
      Showmessage('Roèni vpis številke plaènika ni dovoljeno!');
      Exit;
    end;

    Edit1.Text := dmOdjava.ParsajPlacnika(Edit1.Text);
    Edit1.Repaint;

    if Edit1.Text = '' then begin
      Edit1.SetFocus;
      Exit;
    end;

    try
      G_id := StrToFloat(Edit1.Text);
    except
      on e:exception do begin
        Showmessage('NAPAKA:' + e.message );
        Edit1.SetFocus;
      end;
    end;

    if G_id <> 0 then begin
      if dmOdjava.BallyGostOK(G_id, true, true, false) then begin
        Edit2.Text := dmOdjava.BallyGost_Ime;
        Edit3.Text := dmOdjava.BallyGost_Klub;
        Edit4.Text := FloatToStr(dmOdjava.BallyGost_Stanje);

        VR_racuna := 1;
        VR_PPCA   := 1;
        edPPCA.ReadOnly := false;

        Iti_T := 1;
        Zaokrozi_gor := 1;

        frmOdjava.PostaviPodatkeRacuna;
        ObdelajTocke;
        VR_IPCA := VR_PPCA;

        PreveriPogojeZaDeljeniRacun;

      end
      else
        Edit1.SetFocus;

    end;
  end;
end;

procedure TfrmPlacila.edAwardExit(Sender: TObject);
var
  rezultat: Taward;
  A_id : integer;
  G_id : Double;

  function BonJeIzkoriscen : boolean;
  begin
    Result := false;

    dmSQL.Query('select count(1) cnt from racuni_placila '+
                ' where status <> 3 '+
                  ' and tran_id = '+IntToStr(A_id), 'dbRecepc');
    Result := (dmSQL.SQL.FieldByName('CNT').AsInteger <> 0);

  end;

begin
  if (ActiveControl = edPPCA) OR (ActiveControl = BtnOK) then begin

    try
      A_id := StrToInt(edAward.Text);
    except
      on e:exception do begin
        Showmessage('NAPAKA:' + e.message );
        edAward.SetFocus;
      end;
    end;

    if A_id<>0 then begin
      edPPCA.ReadOnly := false;
      rezultat := Taward.Create;
{$IFDEF HIT_GOST}
      rezultat := GetAwardsData(A_id);
      dmOdjava.BallyLog(rezultat.zahteva,rezultat.odgovor,rezultat.cas_z,rezultat.cas_o,rezultat.koda_napake,rezultat.napaka_opis,'GetAwardsData');
{$ENDIF}

      if not rezultat.Napaka then begin

        if rezultat.prize.naziv = '' then
          Edit8.Text := rezultat.prize.prizeID
        else
          Edit8.Text  := rezultat.prize.naziv;
        Edit10.Text := FloatToStr(rezultat.prize.Prodajna_cena * rezultat.Izdaja_kolicina);
        Edit11.Text := FloatToStr(rezultat.Izdaja_kolicina);
        Edit13.Text := DateToStr(rezultat.Datum_Izdaje);
        Edit12.Text := rezultat.Izdajatelj;
        Edit14.Text := rezultat.OPIS;

        VR_IPCA  := rezultat.prize.Prodajna_cena * rezultat.Izdaja_kolicina;
        VR_IOCA  := rezultat.Izdana_obracunska_cena;

        ST_tock := rezultat.ST_tock;

        AW_vrsta_stroska := rezultat.vrsta_stroska;
        AW_strm          := rezultat.strm;
        AW_likvidator    := rezultat.likvidator;
        AW_Stat_nalog    := rezultat.Stat_nalog;
        AW_Prize_ID      := rezultat.PRIZE_ID;

        frmOdjava.PostaviPodatkeRacuna;

        dmSQL.Query('select sum((RS.CENA_SIT * RS.KOLICINA) - nvl(RS.VREDNOST_POPUSTA,0)) VR_R '+
                     ' from RACUN_STORITVE RS, STORITEV S, STORITEV_KRITERIJ SK, SM5 '+
                     ' where NVL(SK.SM5_ID,0) = SM5.ID(+) '+
                      ' and NVL(SK.SKUPINA_ID,1) = 1 '+
                      ' and (NVL(SK.OBRAT_ID,0)=0 OR SK.OBRAT_ID=RS.OBRAT_ID) '+
                      ' and S.KRITERIJ_ID_1 = SK.KRITERIJ_ID(+) '+
                      ' and RS.VRSTA_STORITVE = S.VRSTA_STORITVE(+) '+
                      ' and RS.STORITEV_ID = S.STORITEV_ID(+) '+
                      ' and SM5.PRIZE_ID = '''+AW_Prize_ID+''''+
                      ' and RS.RACUN_ID = '+IntToStr(dmOdjava.tblRacuniRACUN_ID.AsInteger)+
                      ' and RS.RACUN_ZAP = '+IntToStr(dmOdjava.tblRacuniRACUN_ZAP.AsInteger), 'dbRecepc');

        if (dmSQL.Prazno) OR (dmSQL.SQL.FieldByName('VR_R').AsFloat = 0) then begin
          MessageDlg(PrevedenTekst('Bon ni namenjen plaèevanju storitev/artiklov z raèuna!'),mtError,[mbOk],0);
          edAward.SetFocus;
          rezultat.Free;
          Exit;
        end
        else begin

          ParcialnaVR_R := dmSQL.SQL.FieldByName('VR_R').AsFloat;

          if VR_IPCA > ParcialnaVR_R then begin
            VR_PPCA := ParcialnaVR_R;
          {if VR_IPCA > dmOdjava.tblRacuniDOLG_RACUNA.AsFloat then begin
            VR_PPCA := dmOdjava.tblRacuniDOLG_RACUNA.AsFloat;}
            edPPCA.Text := FormatFloat('###,###,##0.00',VR_PPCA);
            Edit9.Text := IntToStr( Ceil(ST_tock * VR_PPCA / VR_IPCA) );
          end
          else begin
            VR_PPCA := VR_IPCA;
            edPPCA.Text := FormatFloat('###,###,##0.00',VR_PPCA);
            Edit9.Text := FloatToStr(ST_tock);
          end;
        end;

        AW_Autosettled   := false;

        if rezultat.JeStorniran then begin
          MessageDlg(PrevedenTekst('Bon Ugodnosti je storniran! Ni ga možno unovèevati!'),mtError,[mbOk],0);
          edAward.SetFocus;
          rezultat.Free;
          Exit;
        end
        else if rezultat.Izkoriscen then begin
          if rezultat.prize.Autosettled = false then begin
            MessageDlg(PrevedenTekst('Bon Ugodnost je že bil izkorišèen ali je preteèen. Ni ga možno unovèevati!'),mtError,[mbOk],0);
            edAward.SetFocus;
            rezultat.Free;
            Exit;
          end
          else if BonJeIzkoriscen then begin
            MessageDlg(PrevedenTekst('Bon Ugodnost je že bil izkorišèen. Ni ga možno unovèevati!'),mtError,[mbOk],0);
            edAward.SetFocus;
            rezultat.Free;
            Exit;
          end
          else begin
            edPPCA.ReadOnly := true;
            AW_Autosettled := true;
            Edit1.Text := rezultat.CMP_ST_GOSTA;
            rezultat.Free;
          end;
        end
        else begin
          Edit1.Text := rezultat.CMP_ST_GOSTA;
          rezultat.Free;
        end;
      end
      else begin
        MessageDlg(PrevedenTekst('NAPAKA: ')+rezultat.koda_napake+' '+dmOdjava.get_bally_napaka(rezultat.koda_napake),mtError,[mbOk],0);
        edAward.SetFocus;
        rezultat.Free;
        Exit;
      end;


      try
        G_id := StrToFloat(Edit1.Text);
      except
        on e:exception do begin
          Showmessage('NAPAKA:' + e.message );
          edAward.SetFocus;
        end;
      end;

      if G_id <> 0 then begin
        if dmOdjava.BallyGostOK(G_id, true, true, false) then begin
          Edit2.Text := dmOdjava.BallyGost_Ime;
          Edit3.Text := dmOdjava.BallyGost_Klub;
          Edit4.Text := FloatToStr(dmOdjava.BallyGost_Stanje);

         { frmOdjava.PostaviPodatkeRacuna; }

        end
        else
          edAward.SetFocus;

      end;
    end;
  end;
end;


function ZaokroziNa2(Znesek: double): double;
  { Zaokrozitev zneskov }
var
  pomnum: string;
  F: double;
begin
  try
    if Znesek > 0 then
      Znesek := Znesek + 0.0000000001
    else
      Znesek := Znesek - 0.0000000001;
    Result := Int(Znesek * 100) / 100;
//    pomnum := FormatFloat('###############.00', Znesek);
//    Result := StrToFloat(pomnum);
  except
    //     ShowMessage('Napaka pri zaokroževanju');
    Result := Round(Znesek * 100) / 100;
  end;
end;

function StavekTockeRacuna : string;
begin
{ 07.07.2014
  Result :=  'select ID, PRIZE_ID, PRIZE_NAZIV, INTERNI_POPUST_L, '+
                    'VR_R,  Round(PRIZE_REDEEM_POINTS * VR_R)  VR_TOCK_R, '+
                    'VR_PS, Round(PRIZE_REDEEM_POINTS * VR_PS) VR_TOCK_PS, '+
                    'VR_S,  Round(PRIZE_REDEEM_POINTS * VR_S)  VR_TOCK_S '+
            ' from ( '+
            ' select distinct '+
                    'ZADNJI, ID, PRIZE_ID, PRIZE_NAZIV, INTERNI_POPUST_L, PRIZE_REDEEM_POINTS, '+
                    'VR_R_Z + case when zadnji=1 then sum(VR_R) over (partition by 1) - sum(VR_R_Z) over (partition by 1) else 0 end VR_R, '+
                    'VR_PS_Z + case when zadnji=1 then sum(VR_PS) over (partition by 1) - sum(VR_PS_Z) over (partition by 1) else 0 end VR_PS, '+
                    'VR_S_Z + case when zadnji=1 then sum(VR_S) over (partition by 1) - sum(VR_S_Z) over (partition by 1) else 0 end VR_S '+
            ' from ( '+
            ' select case '+
                    'when count(1) over (partition by 1) = count(SM5.ID) over (partition by 1 order by SM5.PRIZE_REDEEM_POINTS desc,SM5.ID) '+
                    'then 1 '+
                    'else 0 '+
                    'end zadnji, '+
                    'SM5.ID, SM5.PRIZE_ID, Upper(SM5.PRIZE_NAZIV) as PRIZE_NAZIV, SM5.PLACEVANJE_S_TOCKAMI_L, SM5.INTERNI_POPUST_L, '+
                    'case when SM5.PLACEVANJE_S_TOCKAMI_L=''D'' then SM5.PRIZE_REDEEM_POINTS else 0 end PRIZE_REDEEM_POINTS, '+
                    'sum((RS.CENA_SIT * RS.KOLICINA) - nvl(RS.VREDNOST_POPUSTA,0)) VR_R, '+
                    'case when trunc(sum((RS.CENA_SIT * RS.KOLICINA) - nvl(RS.VREDNOST_POPUSTA,0)),2) = 0 then '+
                    '           ceil(sum((RS.CENA_SIT * RS.KOLICINA) - nvl(RS.VREDNOST_POPUSTA,0)) *100) / 100 else '+
                    '          trunc(sum((RS.CENA_SIT * RS.KOLICINA) - nvl(RS.VREDNOST_POPUSTA,0)),2) end VR_R_Z, '+
                    'sum((RS.CENA_SIT * RS.KOLICINA) - nvl(RS.VREDNOST_POPUSTA,0)) * :VR_dolg / :VR_racuna VR_PS, '+
                    'case when trunc(sum((RS.CENA_SIT * RS.KOLICINA) - nvl(RS.VREDNOST_POPUSTA,0)) * :VR_dolg / :VR_racuna,2) = 0 then '+
                    '           ceil(sum((RS.CENA_SIT * RS.KOLICINA) - nvl(RS.VREDNOST_POPUSTA,0)) * :VR_dolg / :VR_racuna * 100) / 100 else '+
                    '          trunc(sum((RS.CENA_SIT * RS.KOLICINA) - nvl(RS.VREDNOST_POPUSTA,0)) * :VR_dolg / :VR_racuna,2) end VR_PS_Z, '+
                    'sum((RS.CENA_SIT * RS.KOLICINA) - nvl(RS.VREDNOST_POPUSTA,0)) * :VR_plac / :VR_racuna VR_S, '+
                    'case when trunc(sum((RS.CENA_SIT * RS.KOLICINA) - nvl(RS.VREDNOST_POPUSTA,0)) * :VR_plac / :VR_racuna,2) = 0 then '+
                    '           ceil(sum((RS.CENA_SIT * RS.KOLICINA) - nvl(RS.VREDNOST_POPUSTA,0)) * :VR_plac / :VR_racuna * 100) / 100 else '+
                    '          trunc(sum((RS.CENA_SIT * RS.KOLICINA) - nvl(RS.VREDNOST_POPUSTA,0)) * :VR_plac / :VR_racuna,2) end VR_S_Z '+
            ' from RACUN_STORITVE RS, STORITEV S, STORITEV_KRITERIJ SK, SM5 '+
            ' where NVL(SK.SM5_ID,0) = SM5.ID(+) '+
              ' and NVL(SK.SKUPINA_ID,1) = 1 '+
              ' and (NVL(SK.OBRAT_ID,0)=0 OR SK.OBRAT_ID=RS.OBRAT_ID) '+
              ' and S.KRITERIJ_ID_1 = SK.KRITERIJ_ID(+) '+
              ' and RS.VRSTA_STORITVE = S.VRSTA_STORITVE(+) '+
              ' and RS.STORITEV_ID = S.STORITEV_ID(+) '+
              ' and RS.RACUN_ID = :Rac_id '+
              ' and RS.RACUN_ZAP = :Rac_zap '+
            ' group by SM5.ID, SM5.PRIZE_ID, SM5.PRIZE_NAZIV, SM5.PLACEVANJE_S_TOCKAMI_L, SM5.INTERNI_POPUST_L, SM5.PRIZE_REDEEM_POINTS '+
            ' order by SM5.PRIZE_REDEEM_POINTS desc '+
            ' )) '+
            ' order by ID ';}

(**)
{ Matej 30.6.
select distinct
    ZADNJI, ID, PRIZE_ID, PRIZE_NAZIV, INTERNI_POPUST_L,
    PRIZE_REDEEM_POINTS, VR_R, VR_TOCK_R, VR_S,
    VR_S_T + case when zadnji=1 then sum(VR_S) over (partition by 1) - sum(VR_S_T) over (partition by 1) else 0 end VR_S_T,
    VR_TOCK_S,
    VR_S_C + case when zadnji=1 then sum(VR_S) over (partition by 1) - sum(VR_S_C) over (partition by 1) else 0 end VR_S_C, VR_TOCK_S_C
from (
select
     case
       when count(1) over (partition by 1) = count(SM5.ID) over (partition by 1 order by SM5.PRIZE_REDEEM_POINTS desc,SM5.ID)
       then 1
       else 0
       end zadnji,
     SM5.ID, SM5.PRIZE_ID, Upper(SM5.PRIZE_NAZIV) as PRIZE_NAZIV, SM5.INTERNI_POPUST_L, SM5.PRIZE_REDEEM_POINTS,
     sum((RS.CENA_SIT * RS.KOLICINA) - nvl(RS.VREDNOST_POPUSTA,0)) VR_R,
     Round(case when SM5.PLACEVANJE_S_TOCKAMI_L='D' then  SM5.PRIZE_REDEEM_POINTS * trunc(sum((RS.CENA_SIT * RS.KOLICINA) - nvl(RS.VREDNOST_POPUSTA,0)),2) else 0 end) VR_TOCK_R,
     sum((RS.CENA_SIT * RS.KOLICINA) - nvl(RS.VREDNOST_POPUSTA,0)) * :VR_plac / :VR_racuna VR_S,
     trunc(sum((RS.CENA_SIT * RS.KOLICINA) - nvl(RS.VREDNOST_POPUSTA,0)) * :VR_plac / :VR_racuna,2) VR_S_T,
     Round(case when SM5.PLACEVANJE_S_TOCKAMI_L='D' then  SM5.PRIZE_REDEEM_POINTS * trunc(sum((RS.CENA_SIT * RS.KOLICINA) - nvl(RS.VREDNOST_POPUSTA,0)) * :VR_plac / :VR_racuna,2) else 0 end) VR_TOCK_S,
     ceil( sum((RS.CENA_SIT * RS.KOLICINA) - nvl(RS.VREDNOST_POPUSTA,0)) * :VR_plac / :VR_racuna *100) / 100 VR_S_C,
     Round(case when SM5.PLACEVANJE_S_TOCKAMI_L='D' then  SM5.PRIZE_REDEEM_POINTS * ceil( sum((RS.CENA_SIT * RS.KOLICINA) - nvl(RS.VREDNOST_POPUSTA,0)) * :VR_plac / :VR_racuna *100) / 100 else 0 end)  VR_TOCK_S_C
from RACUN_STORITVE RS, STORITEV S, STORITEV_KRITERIJ SK, SM5
where NVL(SK.SM5_ID,0) = SM5.ID(+)
  and NVL(SK.SKUPINA_ID,1) = 1
  and (NVL(SK.OBRAT_ID,0)=0 OR SK.OBRAT_ID=RS.OBRAT_ID)
  and S.KRITERIJ_ID_1 = SK.KRITERIJ_ID(+)
  and RS.VRSTA_STORITVE = S.VRSTA_STORITVE(+)
  and RS.STORITEV_ID = S.STORITEV_ID(+)
  and RS.RACUN_ID = :Rac_id
  and RS.RACUN_ZAP = :Rac_zap
group by SM5.ID, SM5.PRIZE_ID, SM5.PRIZE_NAZIV, SM5.PLACEVANJE_S_TOCKAMI_L, SM5.INTERNI_POPUST_L, SM5.PRIZE_REDEEM_POINTS
order by SM5.PRIZE_REDEEM_POINTS desc
)
order by PRIZE_REDEEM_POINTS desc, ID
}
  Result :=   'select SM5.ID, SM5.PRIZE_ID, Upper(SM5.PRIZE_NAZIV) as PRIZE_NAZIV, SM5.PLACEVANJE_S_TOCKAMI_L, SM5.INTERNI_POPUST_L, '+
                     'sum((RS.CENA_SIT * RS.KOLICINA) - nvl(RS.VREDNOST_POPUSTA,0)) VR_R, '+
                     'Round(case when SM5.PLACEVANJE_S_TOCKAMI_L=''D'' then SM5.PRIZE_REDEEM_POINTS * trunc(sum((RS.CENA_SIT * RS.KOLICINA) - nvl(RS.VREDNOST_POPUSTA,0)),2) else 0 end) VR_TOCK_R, '+
                     'sum((RS.CENA_SIT * RS.KOLICINA) - nvl(RS.VREDNOST_POPUSTA,0)) * :VR_dolg / :VR_racuna VR_PS, '+
                     'Round(case when SM5.PLACEVANJE_S_TOCKAMI_L=''D'' then SM5.PRIZE_REDEEM_POINTS * trunc(sum((RS.CENA_SIT * RS.KOLICINA) - nvl(RS.VREDNOST_POPUSTA,0)) * :VR_dolg / :VR_racuna, 2) else 0 end) VR_TOCK_PS, '+
                     'sum((RS.CENA_SIT * RS.KOLICINA) - nvl(RS.VREDNOST_POPUSTA,0)) * :VR_plac / :VR_racuna VR_S, '+
                     'Round(case when SM5.PLACEVANJE_S_TOCKAMI_L=''D'' then SM5.PRIZE_REDEEM_POINTS * trunc(sum((RS.CENA_SIT * RS.KOLICINA) - nvl(RS.VREDNOST_POPUSTA,0)) * :VR_plac / :VR_racuna, 2) else 0 end) VR_TOCK_S '+
{// 26.06.2014
  Result :=   'select SM5.ID, SM5.PRIZE_ID, Upper(SM5.PRIZE_NAZIV) as PRIZE_NAZIV, SM5.PLACEVANJE_S_TOCKAMI_L, SM5.INTERNI_POPUST_L, '+
                     'sum((RS.CENA_SIT * RS.KOLICINA) - nvl(RS.VREDNOST_POPUSTA,0)) VR_R, '+
                     'sum(case when SM5.PLACEVANJE_S_TOCKAMI_L=''D'' then ( SM5.PRIZE_REDEEM_POINTS * ( ((RS.CENA_SIT * RS.KOLICINA) - nvl(RS.VREDNOST_POPUSTA,0))) ) else 0 end) VR_TOCK_R, '+
                     'sum((RS.CENA_SIT * RS.KOLICINA) - nvl(RS.VREDNOST_POPUSTA,0)) * :VR_dolg / :VR_racuna VR_PS, '+
                     'sum(case when SM5.PLACEVANJE_S_TOCKAMI_L=''D'' then ( SM5.PRIZE_REDEEM_POINTS * ( ((RS.CENA_SIT * RS.KOLICINA) - nvl(RS.VREDNOST_POPUSTA,0))) ) else 0 end) * :VR_dolg / :VR_racuna VR_TOCK_PS, '+
                     'sum((RS.CENA_SIT * RS.KOLICINA) - nvl(RS.VREDNOST_POPUSTA,0)) * :VR_plac / :VR_racuna VR_S, '+
                     'sum(case when SM5.PLACEVANJE_S_TOCKAMI_L=''D'' then ( SM5.PRIZE_REDEEM_POINTS * ( ((RS.CENA_SIT * RS.KOLICINA) - nvl(RS.VREDNOST_POPUSTA,0))) ) else 0 end) * :VR_plac / :VR_racuna VR_TOCK_S '+
}
{ Ceil --> Trunc 15.05.2014
  Result :=   'select SM5.ID, SM5.PRIZE_ID, Upper(SM5.PRIZE_NAZIV) as PRIZE_NAZIV, SM5.PLACEVANJE_S_TOCKAMI_L, SM5.INTERNI_POPUST_L, '+
                     'trunc( sum((RS.CENA_SIT * RS.KOLICINA) - nvl(RS.VREDNOST_POPUSTA,0)), 2) VR_R, '+
                     'case when SM5.PLACEVANJE_S_TOCKAMI_L=''D'' then Ceil( SM5.PRIZE_REDEEM_POINTS * trunc( sum((RS.CENA_SIT * RS.KOLICINA) - nvl(RS.VREDNOST_POPUSTA,0)), 2) ) else 0 end VR_TOCK_R, '+
                     'trunc( sum((RS.CENA_SIT * RS.KOLICINA) - nvl(RS.VREDNOST_POPUSTA,0)) * :VR_dolg / :VR_racuna, 2) VR_PS, '+
                     'case when SM5.PLACEVANJE_S_TOCKAMI_L=''D'' then Ceil( SM5.PRIZE_REDEEM_POINTS * trunc( sum((RS.CENA_SIT * RS.KOLICINA) - nvl(RS.VREDNOST_POPUSTA,0)) * :VR_dolg / :VR_racuna, 2) ) else 0 end VR_TOCK_PS, '+
                     '( sum((RS.CENA_SIT * RS.KOLICINA) - nvl(RS.VREDNOST_POPUSTA,0)) * :VR_plac / :VR_racuna) VR_S, '+
                     'case when SM5.PLACEVANJE_S_TOCKAMI_L=''D'' then Ceil( SM5.PRIZE_REDEEM_POINTS * trunc( sum((RS.CENA_SIT * RS.KOLICINA) - nvl(RS.VREDNOST_POPUSTA,0)) * :VR_plac / :VR_racuna ,2) ) else 0 end VR_TOCK_S '+}
//
//                     'case when SM5.INTERNI_POPUST_L=''D'' then trunc( sum((RS.CENA_SIT * RS.KOLICINA) - nvl(RS.VREDNOST_POPUSTA,0)), 2) else 0 end VR_R, '+
//                     'case when SM5.INTERNI_POPUST_L=''D'' and SM5.PLACEVANJE_S_TOCKAMI_L=''D'' then Ceil( SM5.PRIZE_REDEEM_POINTS * trunc( sum((RS.CENA_SIT * RS.KOLICINA) - nvl(RS.VREDNOST_POPUSTA,0)), 2) ) else 0 end VR_TOCK_R, '+
//                     'case when SM5.INTERNI_POPUST_L=''D'' then trunc( sum((RS.CENA_SIT * RS.KOLICINA) - nvl(RS.VREDNOST_POPUSTA,0)) * :VR_dolg / :VR_racuna, 2) else 0 end VR_PS, '+
//                     'case when SM5.INTERNI_POPUST_L=''D'' and SM5.PLACEVANJE_S_TOCKAMI_L=''D'' then Ceil( SM5.PRIZE_REDEEM_POINTS * trunc( sum((RS.CENA_SIT * RS.KOLICINA) - nvl(RS.VREDNOST_POPUSTA,0)) * :VR_dolg / :VR_racuna, 2) ) else 0 end VR_TOCK_PS, '+
////                     'case when SM5.INTERNI_POPUST_L=''D'' then trunc( sum((RS.CENA_SIT * RS.KOLICINA) - nvl(RS.VREDNOST_POPUSTA,0)) * :VR_plac / :VR_racuna, 2) else 0 end VR_S, '+
//                     'case when SM5.INTERNI_POPUST_L=''D'' then ( sum((RS.CENA_SIT * RS.KOLICINA) - nvl(RS.VREDNOST_POPUSTA,0)) * :VR_plac / :VR_racuna) else 0 end VR_S, '+
//                     'case when SM5.INTERNI_POPUST_L=''D'' and SM5.PLACEVANJE_S_TOCKAMI_L=''D'' then Ceil( SM5.PRIZE_REDEEM_POINTS * trunc( sum((RS.CENA_SIT * RS.KOLICINA) - nvl(RS.VREDNOST_POPUSTA,0)) * :VR_plac / :VR_racuna ,2) ) else 0 end VR_TOCK_S '+
               ' from RACUN_STORITVE RS, STORITEV S, STORITEV_KRITERIJ SK, SM5 '+
              ' where NVL(SK.SM5_ID,0) = SM5.ID(+) '+
                ' and NVL(SK.SKUPINA_ID,1) = 1 '+
                ' and (NVL(SK.OBRAT_ID,0)=0 OR SK.OBRAT_ID=RS.OBRAT_ID) '+
                ' and S.KRITERIJ_ID_1 = SK.KRITERIJ_ID(+) '+
                ' and RS.VRSTA_STORITVE = S.VRSTA_STORITVE(+) '+
                ' and RS.STORITEV_ID = S.STORITEV_ID(+) '+
                ' and RS.RACUN_ID = :R_id '+
                ' and RACUN_ZAP= :R_zap '+
              ' group by SM5.ID, SM5.PRIZE_ID, SM5.PRIZE_NAZIV, SM5.PLACEVANJE_S_TOCKAMI_L, SM5.INTERNI_POPUST_L, SM5.PRIZE_REDEEM_POINTS ';

{  Result :=   'select SM5.ID, SM5.PRIZE_ID, '+
                    ' trunc( sum((RS.CENA_SIT * RS.KOLICINA) - nvl(RS.VREDNOST_POPUSTA,0)), 2) VR_R, '+
                    ' Ceil( SM5.PRIZE_REDEEM_POINTS * trunc( sum((RS.CENA_SIT * RS.KOLICINA) - nvl(RS.VREDNOST_POPUSTA,0)), 2) ) VR_TOCK_R, '+
                    ' trunc( sum((RS.CENA_SIT * RS.KOLICINA) - nvl(RS.VREDNOST_POPUSTA,0)) * :VR_dolg / :VR_racuna, 2) VR_PS, '+
                    ' Ceil( SM5.PRIZE_REDEEM_POINTS * trunc( sum((RS.CENA_SIT * RS.KOLICINA) - nvl(RS.VREDNOST_POPUSTA,0)) * :VR_dolg / :VR_racuna, 2) ) VR_TOCK_PS, '+
                    ' ( sum((RS.CENA_SIT * RS.KOLICINA) - nvl(RS.VREDNOST_POPUSTA,0)) * :VR_plac / :VR_racuna) VR_S, '+
//                    ' trunc( sum((RS.CENA_SIT * RS.KOLICINA) - nvl(RS.VREDNOST_POPUSTA,0)) * :VR_plac / :VR_racuna, 2) VR_S, '+
                    ' Ceil( SM5.PRIZE_REDEEM_POINTS * trunc( sum((RS.CENA_SIT * RS.KOLICINA) - nvl(RS.VREDNOST_POPUSTA,0)) * :VR_plac / :VR_racuna ,2) ) VR_TOCK_S '+
               ' from RACUN_STORITVE RS, STORITEV S, STORITEV_KRITERIJ SK, SM5 '+
              ' where SM5.PLACEVANJE_S_TOCKAMI_L = ''D'''+
                ' and NVL(SK.SM5_ID,0) = SM5.ID(+) '+
                ' and NVL(SK.SKUPINA_ID,1) = 1 '+
                ' and (NVL(SK.OBRAT_ID,0)=0 OR SK.OBRAT_ID=RS.OBRAT_ID) '+
                ' and S.KRITERIJ_ID_1 = SK.KRITERIJ_ID(+) '+
                ' and RS.VRSTA_STORITVE = S.VRSTA_STORITVE(+) '+
                ' and RS.STORITEV_ID = S.STORITEV_ID(+) '+
                ' and RS.RACUN_ID = :R_id '+
                ' and RACUN_ZAP= :R_zap '+
              ' group by SM5.ID, SM5.PRIZE_ID, SM5.PRIZE_REDEEM_POINTS ';}
(**)
end;


procedure TfrmPlacila.ObdelajTocke;
var
  {Params : array[0..9] of Variant;}
  {Params : array[0..17] of Variant;}
  VR_racuna_str, VR_dolg_str, VR_plac_str : string;
begin
 { VR_racuna := dmOdjava.tblRacuniSkupajStoritve.AsFloat;
  if dmOdjava.tblRacuniStatusPopusta_1.AsInteger < 98 then
    VR_racuna := VR_racuna - dmOdjava.tblRacuniVR_PROC_POPUST_1.AsFloat - dmOdjava.tblRacuniZNESEK_POPUST_1.AsFloat;
  if dmOdjava.tblRacuniStatusPopusta_2.AsInteger < 98 then
    VR_racuna := VR_racuna - dmOdjava.tblRacuniVR_PROC_POPUST_2.AsFloat - dmOdjava.tblRacuniZNESEK_POPUST_2.AsFloat;
  if dmOdjava.tblRacuniStatusPopusta_3.AsInteger < 98 then
    VR_racuna := VR_racuna - dmOdjava.tblRacuniVR_PROC_POPUST_3.AsFloat - dmOdjava.tblRacuniZNESEK_POPUST_3.AsFloat;
  if dmOdjava.tblRacuniStatusPopusta_4.AsInteger < 98 then
    VR_racuna := VR_racuna - dmOdjava.tblRacuniVR_PROC_POPUST_4.AsFloat - dmOdjava.tblRacuniZNESEK_POPUST_4.AsFloat;
  }
  if (VR_racuna=1) AND (VR_PPCA=1) AND (Iti_T =1) then
    VR_dolg := 1
  else
    VR_dolg := dmOdjava.tblRacuniDOLG_RACUNA.AsFloat;

  VR_plac := VR_PPCA;

  {Params[0] := VR_dolg;
  Params[1] := VR_racuna;
  Params[2] := VR_dolg;
  Params[3] := VR_racuna;
  Params[4] := VR_plac;
  Params[5] := VR_racuna;
  Params[6] := VR_plac;
  Params[7] := VR_racuna;
  Params[8] := dmOdjava.tblRacuniRACUN_ID.AsInteger;
  Params[9] := dmOdjava.tblRacuniRACUN_ZAP.AsInteger;}


{  Params[0] := VR_dolg;
  Params[1] := VR_racuna;
  Params[2] := VR_dolg;
  Params[3] := VR_racuna;
  Params[4] := VR_dolg;
  Params[5] := VR_racuna;
  Params[6] := VR_dolg;
  Params[7] := VR_racuna;

  Params[8] := VR_plac;
  Params[9] := VR_racuna;
  Params[10] := VR_plac;
  Params[11] := VR_racuna;
  Params[12] := VR_plac;
  Params[13] := VR_racuna;
  Params[14] := VR_plac;
  Params[15] := VR_racuna;

  Params[16] := dmOdjava.tblRacuniRACUN_ID.AsInteger;
  Params[17] := dmOdjava.tblRacuniRACUN_ZAP.AsInteger; }

  dmOdjava.sqlTockeSM5.Close;
  dmOdjava.sqlTockeSM5.SQL.Text :=
              'select sum(VR_R) as VR_Racuna, '+
                     'sum(VR_TOCK_R) as VR_TOCK_Racuna, '+
                     'sum(VR_TOCK_PS) as VR_TOCK_PlacSaldo, '+
                     'sum(VR_S) as VR_Racuna_Saldo, '+
                     'sum(VR_TOCK_S) as VR_TOCK_Saldo '+
              'from ( '+  dmOdjava.sqlTockeSM5_osn.SQL.Text +
              ')';
  dmOdjava.sqlTockeSM5.paramByName('Zaokrozi_gor').AsInteger := Zaokrozi_gor;
  dmOdjava.sqlTockeSM5.paramByName('VR_racuna').AsFloat := VR_racuna;
  dmOdjava.sqlTockeSM5.paramByName('VR_dolg').AsFloat := VR_dolg;
  dmOdjava.sqlTockeSM5.paramByName('VR_plac').AsFloat := VR_plac;
  dmOdjava.sqlTockeSM5.paramByName('Rac_id').AsInteger := dmOdjava.tblRacuniRACUN_ID.AsInteger;
  dmOdjava.sqlTockeSM5.paramByName('Rac_zap').AsInteger := dmOdjava.tblRacuniRACUN_ZAP.AsInteger;
  dmOdjava.sqlTockeSM5.Open;

  {dmSQL.QueryPrm(
              'select sum(VR_R) as VR_Racuna, '+
                     'sum(VR_TOCK_R) as VR_TOCK_Racuna, '+
                     'sum(VR_TOCK_PS) as VR_TOCK_PlacSaldo, '+
                     'sum(VR_S) as VR_Racuna_Saldo, '+
                     'sum(VR_TOCK_S) as VR_TOCK_Saldo '+
              'from ( '+  StavekTockeRacuna +
              ')', 'dbRecepc', Params);}

  if (not dmOdjava.sqlTockeSM5.Eof ) then begin


    Edit5.Text := FloatToStr(dmOdjava.tblRacuniDOLG_RACUNA.AsFloat);
    if Iti_T=1 then begin
      Edit7.Text := FloatToStr(Int(dmOdjava.sqlTockeSM5.FieldByName('VR_TOCK_Racuna').AsFloat));
      Edit7.Text := FloatToStr(Int(dmOdjava.sqlTockeSM5.FieldByName('VR_TOCK_PlacSaldo').AsFloat));
    end;
    VR_PPCA  := dmOdjava.sqlTockeSM5.FieldByName('VR_Racuna_Saldo').AsFloat;
    edPPCA.Text := FormatFloat('###,###,##0.00',VR_PPCA);

    VR_racuna := dmOdjava.sqlTockeSM5.FieldByName('VR_Racuna').AsFloat;
    VR_dolg := dmOdjava.tblRacuniDOLG_RACUNA.AsFloat;
    VR_plac := VR_PPCA;

    VR_prize_racuna := dmOdjava.sqlTockeSM5.FieldByName('VR_Racuna').AsFloat;

    Edit9.Text := FloatToStr(Int(dmOdjava.sqlTockeSM5.FieldByName('VR_TOCK_Saldo').AsFloat));

    if ((Int(dmOdjava.sqlTockeSM5.FieldByName('VR_TOCK_Saldo').AsFloat) > StrToFloat(Edit4.Text)) OR
        (VR_PPCA > dmOdjava.tblRacuniDOLG_RACUNA.AsFloat) ) AND (Iti_T<2) then begin

      if (Int(dmOdjava.sqlTockeSM5.FieldByName('VR_TOCK_Saldo').AsFloat) > StrToFloat(Edit4.Text)) then begin
        Zaokrozi_gor := 0;
        if Int(dmOdjava.sqlTockeSM5.FieldByName('VR_TOCK_Saldo').AsFloat)=0 then
          VR_PPCA := 0
        else
          VR_PPCA := ZaokroziNa2(VR_PPCA * ( StrToFloat(Edit4.Text) / dmOdjava.sqlTockeSM5.FieldByName('VR_TOCK_Saldo').AsFloat));
//          VR_PPCA := ZaokroziNa2(VR_racuna * ( StrToFloat(Edit4.Text) / dmOdjava.sqlTockeSM5.FieldByName('VR_TOCK_Saldo').AsFloat));
//          VR_PPCA := VR_racuna * ( StrToFloat(Edit4.Text) / dmSQL.SQL.FieldByName('VR_TOCK_Saldo').AsFloat);
//        VR_PPCA := Int(VR_racuna * ( StrToFloat(Edit4.Text) / dmSQL.SQL.FieldByName('VR_TOCK_Saldo').AsFloat) * 100) / 100;

        if VR_PPCA < 0 then
          VR_PPCA := 0;
      end;

      if VR_PPCA > dmOdjava.tblRacuniDOLG_RACUNA.AsFloat then
        VR_PPCA := dmOdjava.tblRacuniDOLG_RACUNA.AsFloat;

      edPPCA.Text := FormatFloat('###,###,##0.00',VR_PPCA);
//      edPPCA.Text := FormatFloat('###,###,##0.00',Int(VR_PPCA*100)/100);

      Inc(Iti_T);
      ObdelajTocke;
    end;

    {if (dmSQL.SQL.FieldByName('VR_TOCK_Saldo').AsFloat > StrToFloat(Edit4.Text)) AND (Iti_T<2) then begin

      if dmSQL.SQL.FieldByName('VR_TOCK_Saldo').AsFloat=0 then
        VR_PPCA := 0
      else
        VR_PPCA := Int(VR_racuna * ( StrToFloat(Edit4.Text) / dmSQL.SQL.FieldByName('VR_TOCK_Saldo').AsFloat) * 100) / 100;

      if VR_PPCA < 0 then
        VR_PPCA := 0;

      edPPCA.Text := FormatFloat('###,###,##0.00',VR_PPCA);

      Inc(Iti_T);
      ObdelajTocke;
    end;}
  end;



{  if (not dmSQL.Prazno) then begin
//    Edit6.Text := FloatToStr(dmSQL.SQL.FieldByName('VR_TOCK').AsFloat);
//    Edit7.Text := FloatToStr( Trunc((dmSQL.SQL.FieldByName('VR_TOCK').AsFloat * VR_dolg / VR_racuna)*100) / 100);

    VR_prize_racuna := dmSQL.SQL.FieldByName('VR_Racuna').AsFloat;

    Edit6.Text := FloatToStr(dmSQL.SQL.FieldByName('VR_TOCK_Racuna').AsFloat);
    Edit7.Text := FloatToStr(dmSQL.SQL.FieldByName('VR_TOCK_PlacSaldo').AsFloat);

//    Edit8.Text := FloatToStr(VR_dolg);
    Edit9.Text := FloatToStr(dmSQL.SQL.FieldByName('VR_TOCK_Saldo').AsFloat);

    if (dmSQL.SQL.FieldByName('VR_TOCK_Saldo').AsFloat > StrToFloat(Edit4.Text)) AND (Iti_T<2) then begin

      VR_PPCA := Int(dmOdjava.tblRacuniDOLG_RACUNA.AsFloat * ( StrToFloat(Edit4.Text) / dmSQL.SQL.FieldByName('VR_TOCK_PlacSaldo').AsFloat) * 100) / 100;
      edPPCA.Text := FormatFloat('###,###,##0.00',VR_PPCA);

      Inc(Iti_T);
      ObdelajTocke;
    end;
  end;}
end;

procedure TfrmPlacila.PrekiniTB;
begin
  if TB_prm then begin
    pnlTB.Visible := false;
    frmPlacila.Height := 300;
  end;
end;

procedure TfrmPlacila.PrekiniBallyGost;
begin
  if Bally_prm then begin
    dmOdjava.OdpriRacunStoritve;

    btnKlubK.Font.Color := clBlack;
    btnKlubK.Font.Style := [];
    btnBonUgod.Font.Color := clBlack;
    btnBonUgod.Font.Style := [];
    grdPlacila.SetFocus;

    if not OperacijaOK then begin
      if dmOdjava.BallyGost_id <> dmOdjava.BallyGost_id_Old then begin
        dmOdjava.BallyGost_id := dmOdjava.BallyGost_id_Old;

        if (dmOdjava.BallyGost_id <> 0) AND (BallyOhraniPlacnika_prm) then begin
          dmOdjava.BallyGostOK(dmOdjava.BallyGost_id, false, true, false);
          Edit1.Text := FloatToStr(dmOdjava.BallyGost_id);
          Edit2.Text := dmOdjava.BallyGost_Ime;
          Edit3.Text := dmOdjava.BallyGost_Klub;
          Edit4.Text := FloatToStr(dmOdjava.BallyGost_Stanje);
        end
        else begin
          dmOdjava.sqlSlikaGosta.Close;
          Edit1.Text := '';
          Edit2.Text := '';
          Edit3.Text := '';
          Edit4.Text := '';
        end;

      end;


      OperacijaOK := false;
    end;

    if (dmOdjava.BallyGost_id <> 0) AND (BallyOhraniPlacnika_prm) then begin
      pnlBallyGost.Visible := true;
      pnlBallyGost.Enabled := false;
      pnlBallyBon.Visible := false;
      pnlBallyKK.Visible := false;
      pnlBallyPay.Visible := false;
      frmPlacila.Height := 300 + pnlBallyGost.Height;
      pnlBallyGost.Top := pnlBally.Top + pnlBally.Height;
      StatusBar1.Top := pnlBallyGost.Top + pnlBallyGost.Height;
      Label20.Visible := false;
      edAward.Visible := false;

      if (Edit1.Text='') OR (Edit1.Text <> FloatToStr(dmOdjava.BallyGost_id)) then begin
        Edit1.Text := FloatToStr(dmOdjava.BallyGost_id);
        Edit2.Text := dmOdjava.BallyGost_Ime;
        Edit3.Text := dmOdjava.BallyGost_Klub;
        Edit4.Text := FloatToStr(dmOdjava.BallyGost_Stanje);
      end;

    end
    else begin
      pnlBallyGost.Visible := false;
      pnlBallyBon.Visible := false;
      pnlBallyKK.Visible := false;
      pnlBallyPay.Visible := false;
      dmOdjava.sqlSlikaGosta.Close;
      frmPlacila.Height := 300;
    end;
  end;
end;

function TfrmPlacila.PodanIndPopust : boolean;
begin
  Result := false;

  Result := ((dmOdjava.tblRacuniPOPUST_ID_1.AsInteger <> 0) AND (dmOdjava.tblRacuniStatusPopusta_1.AsInteger < 98)) OR
            ((dmOdjava.tblRacuniPOPUST_ID_2.AsInteger <> 0) AND (dmOdjava.tblRacuniStatusPopusta_2.AsInteger < 98)) OR
            ((dmOdjava.tblRacuniPOPUST_ID_3.AsInteger <> 0) AND (dmOdjava.tblRacuniStatusPopusta_3.AsInteger < 98)) OR
            ((dmOdjava.tblRacuniPOPUST_ID_4.AsInteger <> 0) AND (dmOdjava.tblRacuniStatusPopusta_4.AsInteger < 98));

  if Result then
    SplosnaNapaka('Na raèunu je že podan popust. TO PLAÈILO NI DOVOLJENO!');

end;

procedure TfrmPlacila.btnAktivirajClick(Sender: TObject);
var
  TipKartice,St_Slipa, AcqTransRef : String;
  St_Slipa_int : integer;
  OK : boolean;
begin

  OK := false;
  if Obdelaj_SixPay_prm  and
     (MessageDlg(PrevedenTekst('Potrdi aktiviranje plaèila rezervacije sredstev kreditne kartice?'), mtWarning,[mbYes,mbNo],0)=mrYes) then begin

    St_Slipa_int := frmPlacila.sqlRez_KKPRIJAVA_ID.AsInteger+frmPlacila.sqlRez_KKPOZICIJA.AsInteger;
//      St_Slipa := IntToStr(St_Slipa_int);

    OK := PurchaseReservation_Kreditno_Kartico_SixPay(
                                               frmPlacila.sqlRez_KKPRIJAVA_ID.AsInteger,
                                               St_Slipa_int,
                                               frmPlacila.sqlRez_KKZNESEK.AsFloat, VodilnaValuta_prm,
                                               frmPlacila.sqlRez_KKOSEBA_ID.AsInteger,
                                               frmPlacila.sqlRez_KKACQTRANSREF.AsString,
                                               TipKartice, St_Slipa, AcqTransRef);
//         OK := true;

    if OK then begin
      frmPlacila.sqlRez_KK.Edit;
      frmPlacila.sqlRez_KKSTEVILKA_RACUNA_EMA.AsInteger := StrToInt(St_Slipa);
      frmPlacila.sqlRez_KKACQTRANSREF.AsString := AcqTransRef;

      frmPlacila.sqlRez_KK['RACUN_ID'] := dmOdjava.tblRacuni['RACUN_ID'];
      frmPlacila.sqlRez_KK['RACUN_ZAP'] := dmOdjava.tblRacuni['RACUN_ZAP'];
      frmPlacila.sqlRez_KK['POZICIJA'] := dmOdjava.NovaPozicija_plac(dmOdjava.tblRacuni['RACUN_ID'],
                                                    dmOdjava.tblRacuni['RACUN_ZAP']);
      frmPlacila.sqlRez_KK['DATUM_PLAC'] := Now;


      frmPlacila.sqlRez_KK.Post;

      dmKronologija.VpisiKronologijo(TekociObrat,AppGlob.Uporabnik,Now,
                     'AKTIVIRANJE REZERVACIJE KARTIÈNEGA PLAÈILA   '+
                     ' - P:'+IntToStr(frmPlacila.sqlRez_KKPRIJAVA_ID.AsInteger)+
                     ' - '  +NazivGostaIzPrijave(frmPlacila.sqlRez_KKPRIJAVA_ID.AsInteger) + ' - ' +
                     FormatFloat('###,###,##0.00',frmPlacila.sqlRez_KKZNESEK.AsFloat)+
                     ' - R:'+IntToStr(dmOdjava.tblRacuniRACUN_ID.AsInteger)+'/'+
                             IntToStr(dmOdjava.tblRacuniRACUN_ZAP.AsInteger));

      dmOdjava.tblRacuni_plac.Close;
      dmOdjava.tblRacuni_plac.Open;

      sqlRez_KK.Close;
      sqlRez_KK.Open;


      dmOdjava.IzracunajSkupajPlacila;
      dmOdjava.DolociZnesekSkupajRacuna;

    end;
  end;

end;

procedure TfrmPlacila.btnBrisanjePlacilaClick(Sender: TObject);
var
  St_Slipa_int : integer;
  OK : boolean;
begin
  OK := false;

  if Obdelaj_SixPay_prm and
     (MessageDlg(PrevedenTekst('Potrdi preklic rezervacije sredstev kreditne kartice?'), mtWarning,[mbYes,mbNo],0)=mrYes) then begin


    St_Slipa_int := frmPlacila.sqlRez_KKPRIJAVA_ID.AsInteger+frmPlacila.sqlRez_KKPOZICIJA.AsInteger;
//    St_Slipa_int := frmRez_KK.sqlRez_KKREZERVACIJA_ID.AsInteger+frmRez_KK.sqlRez_KKPOZICIJA.AsInteger;
//      St_Slipa := IntToStr(St_Slipa_int);
      OK := CancelRez_Kreditno_Kartico_SixPay( frmPlacila.sqlRez_KKPRIJAVA_ID.AsInteger,
//                                               frmRez_KK.sqlRez_KKREZERVACIJA_ID.AsInteger,
                                               St_Slipa_int,
                                               frmPlacila.sqlRez_KKZNESEK.AsFloat, VodilnaValuta_prm,
                                               frmPlacila.sqlRez_KKOSEBA_ID.AsInteger,
                                               frmPlacila.sqlRez_KKACQTRANSREF.AsString);

    if OK then begin
      dmKronologija.VpisiKronologijo(TekociObrat,AppGlob.Uporabnik,Now,
                     'STORNIRANJE REZERVACIJE KARTIÈNEGA PLAÈILA   '+
                     ' - P:'+IntToStr(frmPlacila.sqlRez_KKPRIJAVA_ID.AsInteger)+
                     ' - '  +NazivGostaIzPrijave(frmPlacila.sqlRez_KKPRIJAVA_ID.AsInteger) + ' - ' +
  //                   tblRacuni_placNazivPlacila.Value+' '+
                     FormatFloat('###,###,##0.00',frmPlacila.sqlRez_KKZNESEK.AsFloat));


      frmPlacila.sqlRez_KK.Delete;


      dmOdjava.IzracunajSkupajPlacila;
      dmOdjava.DolociZnesekSkupajRacuna;

    end;
  end;
end;

procedure TfrmPlacila.btnBonUgodClick(Sender: TObject);
begin
  if (not ReadOnly) OR
     (StornoPlacila AND (dmOdjava.tblRacuniDOLG_RACUNA.AsFloat<>0)) then begin

    if not Kontrola_SM5 then begin
      grdPlacila.SetFocus;
      Exit;
    end;

    if PodanIndPopust then begin
      grdPlacila.SetFocus;
      Exit;
    end;


    btnKlubK.Font.Color := clBlack;
    btnKlubK.Font.Style := [];
    btnBonUgod.Font.Color := clRed;
    btnBonUgod.Font.Style := [fsBold];

//    VstaviNovoPlacilo(PlaciloBonU_prm);
    pnlBallyGost.Visible := true;
    pnlBallyGost.Enabled := true;
    pnlBallyBon.Top := 471;
    pnlBallyBon.Visible := true;
    pnlBallyKK.Visible := false;
    pnlBallyPay.Top := 560;
    pnlBallyPay.Visible := true;
    frmPlacila.Height := 300 + pnlBallyGost.Height + pnlBallyBon.Height + pnlBallyPay.Height;
    StatusBar1.Top := frmPlacila.Height;
    frmPlacila.Position := poScreenCenter;

    Label20.Visible := true;
    edAward.Visible := true;
    edAward.Enabled := true;
    Label10.Visible := false;
    Label9.Visible := false;
    Label21.Visible := false;
    Label22.Visible := false;
    Label8.Visible := false;
    Edit5.Visible := false;
    Edit7.Visible := false;
    Edit1.Enabled := false;
    OperacijaKK := false;
    OperacijaOK := false;

    edPPCA.ReadOnly := false;

    edAward.Text := '';

    dmOdjava.sqlSlikaGosta.Close;
    Edit1.Text := '';
    Edit2.Text := '';
    Edit3.Text := '';
    Edit4.Text := '';

    Edit5.Text := '';
    Edit7.Text := '';
    edPPCA.Text := '';
    Edit9.Text := '';
    btnRazdeliRac.Enabled := false;

    Edit8.Text := '';
    Edit10.Text := '';
    Edit11.Text := '';
    Edit12.Text := '';
    Edit13.Text := '';
    Edit14.Text := '';

    edAward.SetFocus;

  end;
end;

procedure TfrmPlacila.BtnCancelClick(Sender: TObject);
begin
  grdPlacila.SetFocus;
end;

function TfrmPlacila.Kontrola_SM5 : boolean;
//var
  {Params : array[0..9] of Variant;}
  {Params : array[0..17] of Variant;}
begin
  Result := true;
(*  Params[0] := 1;
  Params[1] := 1;
  Params[2] := 1;
  Params[3] := 1;
  Params[4] := 1;
  Params[5] := 1;
  Params[6] := 1;
  Params[7] := 1;
  Params[8] := dmOdjava.tblRacuniRACUN_ID.AsInteger;
  Params[9] := dmOdjava.tblRacuniRACUN_ZAP.AsInteger;

{  Params[0] := 1;
  Params[1] := 1;
  Params[2] := 1;
  Params[3] := 1;
  Params[4] := 1;
  Params[5] := 1;
  Params[6] := 1;
  Params[7] := 1;
  Params[8] := 1;
  Params[9] := 1;
  Params[10] := 1;
  Params[11] := 1;
  Params[12] := 1;
  Params[13] := 1;
  Params[14] := 1;
  Params[15] := 1;
  Params[16] := dmOdjava.tblRacuniRACUN_ID.AsInteger;
  Params[17] := dmOdjava.tblRacuniRACUN_ZAP.AsInteger;}
  dmSQL.QueryPrm(
              'select INTERNI_POPUST_L, SUM (VR_R) as VR '+
              'from ( '+  StavekTockeRacuna +
              ') group by INTERNI_POPUST_L having SUM (VR_R) <> 0', 'dbRecepc', Params);

  if (not dmSQL.Prazno) then begin
    dmOdjava.BallyInterniPop := dmSQL.SQL.FieldByName('INTERNI_POPUST_L').AsString;

    dmSQL.SQL.Next;
    if (not dmSQL.SQL.EOF) AND (dmOdjava.BallyInterniPop <> dmSQL.SQL.FieldByName('INTERNI_POPUST_L').AsString) then begin
      MessageDlg(PrevedenTekst('Na raèunu so knjižene storitve z dovoljenim in nedovoljenim internim popustom!'),mtError,[mbOk],0);
      Result := false;
    end;
  end;  *)

  dmOdjava.sqlTockeSM5.Close;
  dmOdjava.sqlTockeSM5.SQL.Text :=
              'select INTERNI_POPUST_L, SUM (VR_R) as VR '+
              'from ( '+  dmOdjava.sqlTockeSM5_osn.SQL.Text +
              ')group by INTERNI_POPUST_L having SUM(VR_R) <> 0';
  dmOdjava.sqlTockeSM5.paramByName('Zaokrozi_gor').AsInteger := 1;
  dmOdjava.sqlTockeSM5.paramByName('VR_racuna').AsFloat := 1;
  dmOdjava.sqlTockeSM5.paramByName('VR_dolg').AsFloat := 1;
  dmOdjava.sqlTockeSM5.paramByName('VR_plac').AsFloat := 1;
  dmOdjava.sqlTockeSM5.paramByName('Rac_id').AsInteger := dmOdjava.tblRacuniRACUN_ID.AsInteger;
  dmOdjava.sqlTockeSM5.paramByName('Rac_zap').AsInteger := dmOdjava.tblRacuniRACUN_ZAP.AsInteger;
  dmOdjava.sqlTockeSM5.Open;

  if (not dmSQL.Prazno) then begin
    dmOdjava.BallyInterniPop := dmOdjava.sqlTockeSM5.FieldByName('INTERNI_POPUST_L').AsString;

    dmOdjava.sqlTockeSM5.Next;
    if (dmOdjava.BallyInterniPop = '') OR (dmOdjava.sqlTockeSM5.FieldByName('INTERNI_POPUST_L').AsString = '') then begin
      MessageDlg(PrevedenTekst('Na raèunu so knjižene storitve, ki nimajo podan SM5! Obvestite skrbnika sistema!'),mtError,[mbOk],0);
      Result := false;
    end
    else if (not dmOdjava.sqlTockeSM5.EOF) AND (dmOdjava.BallyInterniPop <> dmOdjava.sqlTockeSM5.FieldByName('INTERNI_POPUST_L').AsString) then begin
      MessageDlg(PrevedenTekst('Na raèunu so knjižene storitve z dovoljenim in nedovoljenim internim popustom!'),mtError,[mbOk],0);
      Result := false;
    end;
  end;
end;

procedure TfrmPlacila.btnKlubKClick(Sender: TObject);
begin
  if (not ReadOnly) OR
     (StornoPlacila AND (dmOdjava.tblRacuniDOLG_RACUNA.AsFloat<>0)) then begin

    if not Kontrola_SM5 then begin
      grdPlacila.SetFocus;
      Exit;
    end;

    if PodanIndPopust then begin
      grdPlacila.SetFocus;
      Exit;
    end;


    btnKlubK.Font.Color := clRed;
    btnKlubK.Font.Style := [fsBold];
    btnBonUgod.Font.Color := clBlack;
    btnBonUgod.Font.Style := [];

    pnlBallyGost.Top := pnlBally.Top + pnlBally.Height;
    pnlBallyGost.Visible := true;
    pnlBallyGost.Enabled := true;
    pnlBallyBon.Visible := false;
    pnlBallyKK.Top := 471;
    pnlBallyKK.Visible := true;
    pnlBallyPay.Top := 560;
    pnlBallyPay.Visible := true;
    frmPlacila.Height := 300 + pnlBallyGost.Height + pnlBallyKK.Height + pnlBallyPay.Height;
    StatusBar1.Top := frmPlacila.Height;
    frmPlacila.Position := poScreenCenter;

    Label20.Visible := false;
    edAward.Visible := false;
    edAward.Enabled := false;
    Label10.Visible := true;
    Label9.Visible := true;
    Label21.Visible := true;
    Label22.Visible := true;
    Label8.Visible := true;
    Edit5.Visible := true;
    Edit7.Visible := true;

    Edit1.Enabled := true;
    OperacijaKK := true;
    OperacijaOK := false;

    edPPCA.ReadOnly := false;

    dmOdjava.sqlSlikaGosta.Close;
    Edit1.Text := '';
    Edit2.Text := '';
    Edit3.Text := '';
    Edit4.Text := '';

    Edit5.Text := '';
    Edit7.Text := '';
    edPPCA.Text := '';
    Edit9.Text := '';
    btnRazdeliRac.Enabled := false;

    Edit8.Text := '';
    Edit10.Text := '';
    Edit11.Text := '';
    Edit12.Text := '';
    Edit13.Text := '';
    Edit14.Text := '';


    Edit1.SetFocus;
  end;
end;

procedure TfrmPlacila.Edit1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_Escape : begin
                  Key := 0;
                  grdPlacila.SetFocus;
                end;
  end;
end;

procedure TfrmPlacila.grdPlacilaEnter(Sender: TObject);
begin
  PrekiniBallyGost;

  PrekiniTB;
end;

procedure TfrmPlacila.BtnOKClick(Sender: TObject);
var
  {Params : array[0..9] of Variant;}
  {Params : array[0..17] of Variant;}
  {dmSQL1:TdmSql;}
  OK : boolean;

(*  procedure ObdelajPrize{(PlaciloKlubK_prm)};
  var
    Pozicija : integer;
    Znesek : double;
    Stavek, Znes_str : string;
  begin
    with dmOdjava do begin

        Znesek := dmSQL1.SQL.FieldByName('VR_S').AsFloat * VR_racuna / VR_prize_racuna;
//    VR_plac / VR_prize_plac

        frmOdjava.ObdelajPlacilo_Popust(PopustPlacila(PlaciloKlubK_prm), Znesek);

        Pozicija := NovaPozicija_plac(tblRacuni['RACUN_ID'],tblRacuni['RACUN_ZAP']);

        str(Znesek:13:2,Znes_str);
//        str(StrToFloat(Edit8.Text):13:2,Znes_str);

        Stavek :=  'INSERT INTO RACUNI_PLACILA '+
                   '( RACUN_ID, RACUN_ZAP, POZICIJA, '+
                     'TIP_PLACILO_ID, '+
                     'ZNESEK, NETO_ZNESEK, PROVIZIJA, '+
                     'STATUS, DATUM_PLAC, OBRAT_ID, OSEBA_ID, '+
                     'DEVIZNI_ZNESEK, DEVIZNI_NETO_ZNESEK, VALUTA_ID, TECAJ, '+
                     'VRSTA_REKLAME, STR_MESTO, LIKVIDATOR, STAT_NALOG, ZNESEK_1 ) '+
                   'VALUES ('+IntToStr(tblRacuni['RACUN_ID'])+','+
                              IntToStr(tblRacuni['RACUN_ZAP'])+','+
                              IntToStr(Pozicija)+','+
                              IntToStr(PlaciloKlubK_prm)+','+
                              IntToStr(0)+','+
                              IntToStr(0)+','+
                              IntToStr(0)+','+
                              IntToStr(0)+','+
                              FormatSQLDateTime(Now)+','+
                              IntToStr(tblRacuni['OBRAT_ID'])+','+
                              IntToStr(TekocaOseba)+','+
                              IntToStr(0)+','+
                              IntToStr(0)+','+
                              IntToStr(VodilnaValuta_prm)+','+
                              IntToStr(1)+','+
                              IntToStr(1)+','+
                              IntToStr(1)+','+
                              IntToStr(1)+','+
                              IntToStr(1)+','+
                              Znes_str+')';

        dmSQL.Exec(Stavek, 'dbRecepc');

//        tblRacuni['TIP_PLACILO_ID'] := Placilo_Zavezanec(TipPalacila);

    end;
  end;   *)

  procedure ObdelajPlacilo(Plac_ID : integer; IntPop : string;
                           G_id : double;
                           Naziv_P : string;
                           Znesek,
                           VR_obr, Vr_tock : double;
                           vrsta_stroska, str_mesto, likvidator, stat_nalog, Prize_ID : string;
                           Tran_id : string);
  var
    Pozicija : integer;
    Stavek, ZnesPlac_str,Znes_str, VR_obr_str, Vr_tock_str : string;
  begin
    with dmOdjava do begin
      if (vrsta_stroska='') OR (vrsta_stroska='0') OR (not IsNumeric(vrsta_stroska)) then
        vrsta_stroska := '99';
      if (str_mesto='') OR (str_mesto='0') OR (not IsNumeric(str_mesto)) then
        str_mesto := '999';
      if (likvidator='') OR (likvidator='0') OR (not IsNumeric(likvidator)) then
        likvidator := '99';
      if (stat_nalog='') OR (stat_nalog='0') OR (not IsNumeric(stat_nalog)) then
        stat_nalog := '999';

      if (vrsta_stroska <> '0') AND (vrsta_stroska <> '99') then begin
        if NazivVrstaReklame(StrToInt(vrsta_stroska)) = '' then
          vrsta_stroska := '99';
      end;

      if (str_mesto <> '0') AND (str_mesto <> '999') then begin
        if NazivSTR_MEST(StrToInt(str_mesto)) = '' then
          str_mesto := '999';
      end;

      if (likvidator <> '0') AND (likvidator <> '99') then begin
        if NazivOsebja(StrToInt(likvidator)) = '' then
          likvidator := '99';
      end;

      if (stat_nalog <> '0') AND (stat_nalog <> '999') then begin
        if NazivStatisticniNalog(StrToInt(stat_nalog)) = '' then
          stat_nalog := '999';
      end;

      if IntPop='D' then begin
        frmOdjava.ObdelajPlacilo_Popust(PopustPlacila(Plac_ID), Znesek);
        str(0,ZnesPlac_str);
        str(Znesek:13:2,Znes_str);
      end
      else begin
        str(Znesek:13:2,ZnesPlac_str);
        str(Znesek:13:2,Znes_str);
      end;

      str(VR_obr:13:2,VR_obr_str);
      str(Vr_tock:13:2,Vr_tock_str);

      Pozicija := NovaPozicija_plac(tblRacuni['RACUN_ID'],tblRacuni['RACUN_ZAP']);

      Stavek :=  'INSERT INTO RACUNI_PLACILA '+
                 '( RACUN_ID, RACUN_ZAP, POZICIJA, '+
                   'TIP_PLACILO_ID, '+
                   'ZNESEK, NETO_ZNESEK, PROVIZIJA, '+
                   'STATUS, DATUM_PLAC, OBRAT_ID, OSEBA_ID, '+
                   'DEVIZNI_ZNESEK, DEVIZNI_NETO_ZNESEK, VALUTA_ID, TECAJ, '+
                   'VRSTA_REKLAME, STR_MESTO, LIKVIDATOR, STAT_NALOG, ZNESEK_1, '+
                   'CMP_GOST_ID, CMP_GOST_NAZIV, STEVILKA, CMP_VR_AWARD, CMP_TOCKE, TRAN_ID, PRIZE_ID ) '+
                 'VALUES ('+IntToStr(tblRacuni['RACUN_ID'])+','+
                            IntToStr(tblRacuni['RACUN_ZAP'])+','+
                            IntToStr(Pozicija)+','+
                            IntToStr(Plac_ID)+','+
                            ZnesPlac_str+','+
                            ZnesPlac_str+','+
                            IntToStr(0)+','+
                            IntToStr(0)+','+
                            FormatSQLDateTime(Now)+','+
                            IntToStr(tblRacuni['OBRAT_ID'])+','+
                            IntToStr(TekocaOseba)+','+
                            ZnesPlac_str+','+
                            ZnesPlac_str+','+
                            IntToStr(VodilnaValuta_prm)+','+
                            IntToStr(1)+','+
                            vrsta_stroska+','+
                            str_mesto+','+
                            likvidator+','+
                            stat_nalog+','+
                            Znes_str+','+
                            FloatToStr(G_id)+','+
                            #39+DvaApostrofa(Edit2.Text)+#39+','+
                            #39+Naziv_P+#39+','+
                            VR_obr_str+','+
                            Vr_tock_str+','+
                            Tran_id+','+
                            #39+Prize_ID+#39+')';

      dmSQL.Exec(Stavek, 'dbRecepc');

      tblRacuni['TIP_PLACILO_ID'] := 0;

    end;
  end;

  function PosljiPrize : boolean;
  var
    rezultat:TAwardi;
    Placilo,I:Integer;
    PrizeID, Opis_napake : string;
    PrizeQty, StRac : double;
    JeOK : boolean;

    {procedure RocnoPlaclo;
    begin
      dmSQL1.SQL.First;
      while not dmSQL1.SQL.EOF do begin

        if dmSQL1.SQL.FieldByName('INTERNI_POPUST_L').AsString='D' then
          ObdelajPlacilo(PlaciloKlubK_prm, dmOdjava.BallyGost_id,
                                           dmSQL1.SQL.FieldByName('PRIZE_ID').AsString,
                                           Int(dmSQL1.SQL.FieldByName('VR_S').AsFloat * 100) / 100,
                                           0, 0, '1', '1', '1', '1');

        dmSQL1.SQL.Next;
      end;
    end;}

  begin
    Result := false;
    rezultat:=TAwardi.Create;
    JeOK := false;
    Opis_napake := '';

    while not dmOdjava.sqlTockeSM5.EOF do begin

      {if dmSQL1.SQL.FieldByName('INTERNI_POPUST_L').AsString='D' then begin}
        PrizeID := dmOdjava.sqlTockeSM5.FieldByName('PRIZE_ID').AsString;
//        PrizeQty:= dmSQL1.SQL.FieldByName('VR_S').AsFloat;
//        PrizeQty:= Int(dmSQL1.SQL.FieldByName('VR_S').AsFloat * 100000) / 100000;
        PrizeQty:= ZaokroziNa2(dmOdjava.sqlTockeSM5.FieldByName('VR_S').AsFloat);
//        PrizeQty:= Int(dmSQL1.SQL.FieldByName('VR_S').AsFloat);

        if PrizeQty > 0 then begin
{$IFDEF HIT_GOST}
          DodajPrize(PrizeID, FloatToStr(PrizeQty), true);
{$ENDIF}
          JeOK := true;
        end;
      {end;}

      dmOdjava.sqlTockeSM5.Next;
    end;

    try

      StRac := dmOdjava.tblRacuniRACUN_ID.AsInteger*100+dmOdjava.tblRacuniRACUN_ZAP.AsInteger; {Zaporedni}

      if JeOK then begin
{$IFDEF HIT_GOST}
        rezultat:= IssueAwards(dmOdjava.BallyGost_id,dmOdjava.BallyUporabniskoIme,BallyLokacija_prm, StRac);
        dmOdjava.BallyLog(rezultat.zahteva,rezultat.odgovor,rezultat.cas_z,rezultat.cas_o,rezultat.koda_napake,rezultat.napaka_opis,'IssueAwards');
{$ENDIF}
      end
      else begin
        rezultat.Napaka := true;
        rezultat.Napaka_opis := 'Znesek je prenizek za plaèevanje s Kartico!';
        Opis_napake := 'Znesek je prenizek za plaèevanje s Kartico!';
      end;


      if not rezultat.Napaka then begin

        for I:=0 to rezultat.st_awardov-1 do begin

          if dmOdjava.sqlTockeSM5.Locate('PRIZE_NAZIV', UpperCase(rezultat.awardi[i].Naziv), []) then begin

            if dmOdjava.sqlTockeSM5.FieldByName('INTERNI_POPUST_L').AsString='D' then
              Placilo := PlaciloKlubK_prm
            else
              Placilo := PlaciloTrgB_prm;

            ObdelajPlacilo(Placilo, dmOdjava.sqlTockeSM5.FieldByName('INTERNI_POPUST_L').AsString,
                                    dmOdjava.BallyGost_id,
                                    rezultat.awardi[i].Naziv,
                                    dmOdjava.sqlTockeSM5.FieldByName('VR_S').AsFloat,
                                    //Int(dmSQL1.SQL.FieldByName('VR_S').AsFloat * 100) / 100,
                                    rezultat.awardi[i].Porabljena_obracunska_vrednost,
                                    rezultat.awardi[i].stevilo_porabljenih_tock,
                                    rezultat.awardi[i].vrsta_stroska,
                                    '226',
                                    rezultat.awardi[i].likvidator,
                                    rezultat.awardi[i].stat_nalog, '',
                                    IntToStr(rezultat.awardi[i].TranID));
                               //     '0'{rezultat.awardi[i].tran_id});

            with dmOdjava do
              dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,Now,
                               'BALLY - R:'+
                               IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                               IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                               ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                               ' - '  +ImeGosta_1+
                               ' - KLUBSKA KARTICA '+ FloatToStr(dmOdjava.BallyGost_id) +
                                               ' ' + rezultat.awardi[i].Naziv +
                                               ' ' + FormatFloat('###,###,##0.00',ZaokroziNa2(dmOdjava.sqlTockeSM5.FieldByName('VR_S').AsFloat)));

          end
          else
            MessageDlg(PrevedenTekst('NAPAKA: ')+'Napaèen PrizeName - '+rezultat.awardi[i].Naziv,mtError,[mbOk],0);


        end;

        frmOdjava.btnZapored.Enabled := false;
        btnBonUgod.Enabled := false;
        Result := true;

      end
      else begin
        if Opis_napake<>'' then
          MessageDlg(PrevedenTekst('NAPAKA: ')+rezultat.Napaka_opis,mtError,[mbOk],0)
        else
          MessageDlg(PrevedenTekst('NAPAKA: ')+rezultat.koda_napake+' '+dmOdjava.get_bally_napaka(rezultat.koda_napake),mtError,[mbOk],0);
        Result := false;

        with dmOdjava do
          dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,Now,
                           'BALLY - R:'+
                           IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                           IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                           ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                           ' - '  +ImeGosta_1+
                           ' - KLUBSKA KARTICA NAPAKA: '+rezultat.Napaka_opis);

        {RocnoPlaclo; }
      end;
    except
      MessageDlg(PrevedenTekst('NAPAKA: '),mtError,[mbOk],0);
      Result := false;

      with dmOdjava do
        dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,Now,
                         'BALLY - R:'+
                         IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                         IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                         ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                         ' - '  +ImeGosta_1+
                         ' - KLUBSKA KARTICA NAPAKA: '+rezultat.Napaka_opis);
      {RocnoPlaclo; }
    end;

    rezultat.Free;
  end;

  function PosljiAward : boolean;
  var
    Placilo:Integer;
    rezultat: Tsettleaward;
    StRac, VR_POCA, St_tock : double;
  begin
    Result := false;
    rezultat := Tsettleaward.Create;

    try
      StRac := dmOdjava.tblRacuniRACUN_ID.AsInteger*100+dmOdjava.tblRacuniRACUN_ZAP.AsInteger; {Zaporedni}


//      VR_POCA := Int((VR_PPCA * VR_IOCA / VR_IPCA) * 100) / 100;
      VR_POCA := ZaokroziNa2(VR_PPCA * VR_IOCA / VR_IPCA);

      if not AW_Autosettled then begin
{$IFDEF HIT_GOST}
        rezultat := SettleAward(StrToInt(edAward.Text), dmOdjava.BallyUporabniskoIme, BallyLokacija_prm, StRac, VR_POCA);
        dmOdjava.BallyLog(rezultat.zahteva,rezultat.odgovor,rezultat.cas_z,rezultat.cas_o,rezultat.koda_napake,rezultat.napaka_opis,'SettleAwards');
{$ENDIF}
      end
      else
        rezultat.Napaka := false;


      if not rezultat.Napaka then begin

        {dmSQL.Query('select PRIZE_ID, PRIZE_NAZIV, INTERNI_POPUST_L, PLACEVANJE_S_TOCKAMI_L from SM5 '+
                    ' where Upper(PRIZE_NAZIV) like Upper('''+Edit8.Text+''')', 'dbRecepc');
        if (not dmSQL.Prazno) then
          IntPop := dmSQL.SQL.FieldByName('INTERNI_POPUST_L').AsString;}

        if dmOdjava.BallyInterniPop = 'D' then
          Placilo := PlaciloBonU_prm
        else
          Placilo := PlaciloTrgB_prm;

        if not AW_Autosettled then
          St_tock := rezultat.SettlePts
        else
          St_tock := StrToFloat(Edit9.Text);


        ObdelajPlacilo(Placilo, dmOdjava.BallyInterniPop,
                                dmOdjava.BallyGost_id,
                                Edit8.Text,
                                VR_PPCA,
                                VR_POCA,
                                St_tock,   // rezultat.SettlePts,   {StrToFloat(Edit9.Text),}
                                AW_vrsta_stroska,
                                AW_strm,
                                AW_likvidator,
                                AW_Stat_nalog,
                                AW_Prize_ID,
                                edAward.Text);

        with dmOdjava do
          dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,Now,
                           'BALLY - R:'+
                           IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                           IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                           ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                           ' - '  +ImeGosta_1+
                           ' - BON UGODNOSTI '+ edAward.Text + // FloatToStr(dmOdjava.BallyGost_id) +
                                           ' ' + Edit8.Text +
                                           ' ' + FormatFloat('###,###,##0.00',VR_PPCA));

        frmOdjava.btnZapored.Enabled := false;
        Result := true;

      end
      else begin
        MessageDlg(PrevedenTekst('NAPAKA: ')+rezultat.koda_napake+' '+dmOdjava.get_bally_napaka(rezultat.koda_napake),mtError,[mbOk],0);
        //MessageDlg(PrevedenTekst('NAPAKA: ')+rezultat.Napaka_opis,mtError,[mbOk],0);
        Result := false;

        with dmOdjava do
          dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,Now,
                           'BALLY - R:'+
                           IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                           IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                           ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                           ' - '  +ImeGosta_1+
                           ' - BON UGODNOSTI NAPAKA: '+rezultat.Napaka_opis);
      end;
    except
      MessageDlg(PrevedenTekst('NAPAKA: '),mtError,[mbOk],0);
      Result := false;

      with dmOdjava do
        dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,Now,
                         'BALLY - R:'+
                         IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                         IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                         ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                         ' - '  +ImeGosta_1+
                         ' - BON UGODNOSTI NAPAKA: '+rezultat.Napaka_opis);
    end;

    rezultat.Free;
  end;

begin
  OK := true;
  if OperacijaKK then begin
   { dmSQL1:=TdmSql.Create(self);

   { Params[0] := VR_dolg;
    Params[1] := VR_racuna;
    Params[2] := VR_dolg;
    Params[3] := VR_racuna;
    Params[4] := VR_plac;
    Params[5] := VR_racuna;
    Params[6] := VR_plac;
    Params[7] := VR_racuna;
    Params[8] := dmOdjava.tblRacuniRACUN_ID.AsInteger;
    Params[9] := dmOdjava.tblRacuniRACUN_ZAP.AsInteger;

{    Params[0] := VR_dolg;
    Params[1] := VR_racuna;
    Params[2] := VR_dolg;
    Params[3] := VR_racuna;
    Params[4] := VR_dolg;
    Params[5] := VR_racuna;
    Params[6] := VR_dolg;
    Params[7] := VR_racuna;

    Params[8] := VR_plac;
    Params[9] := VR_racuna;
    Params[10] := VR_plac;
    Params[11] := VR_racuna;
    Params[12] := VR_plac;
    Params[13] := VR_racuna;
    Params[14] := VR_plac;
    Params[15] := VR_racuna;

    Params[16] := dmOdjava.tblRacuniRACUN_ID.AsInteger;
    Params[17] := dmOdjava.tblRacuniRACUN_ZAP.AsInteger;}
    {dmSQL1.QueryPrm(StavekTockeRacuna, 'dbRecepc', Params);}

    dmOdjava.sqlTockeSM5.Close;
    dmOdjava.sqlTockeSM5.SQL.Text := dmOdjava.sqlTockeSM5_osn.SQL.Text;
    dmOdjava.sqlTockeSM5.paramByName('Zaokrozi_gor').AsInteger := Zaokrozi_gor;
    dmOdjava.sqlTockeSM5.paramByName('VR_racuna').AsFloat := VR_racuna;
    dmOdjava.sqlTockeSM5.paramByName('VR_dolg').AsFloat := VR_dolg;
    dmOdjava.sqlTockeSM5.paramByName('VR_plac').AsFloat := VR_plac;
    dmOdjava.sqlTockeSM5.paramByName('Rac_id').AsInteger := dmOdjava.tblRacuniRACUN_ID.AsInteger;
    dmOdjava.sqlTockeSM5.paramByName('Rac_zap').AsInteger := dmOdjava.tblRacuniRACUN_ZAP.AsInteger;
    dmOdjava.sqlTockeSM5.Open;


    OK := PosljiPrize;

    {dmSQL1.Free;
    dmSQL1:=Nil;}
  end
  else begin
    OK := PosljiAward;
  end;

  if OK then begin

    OperacijaOK := true;
    dmOdjava.BallyGost_id_Old := dmOdjava.BallyGost_id;
    dmOdjava.BallyGostOK(dmOdjava.BallyGost_id, false, false, false);
    Edit4.Text := FloatToStr(dmOdjava.BallyGost_Stanje);

    with dmOdjava do begin
      tblRacuni_plac.Close;
      tblRacuni_plac.paramByName('Rac').AsInteger:=tblRacuniRACUN_ID.AsInteger;
      tblRacuni_plac.paramByName('Zap').AsInteger:=tblRacuniRACUN_ZAP.AsInteger;
      tblRacuni_plac.Open;

      IzracunajSkupajPlacila;
      DolociZnesekSkupajRacuna;

      grdPlacila.SetFocus;

      if (tblRacuni['DOLG_RACUNA'] = 0) AND frmPlacila.Aktivna then
        frmPlacila.Close;             { racun je placan - izhod }
    end;

  end
  else
    edPPCA.SetFocus;

end;

procedure TfrmPlacila.Storno_BallyPlacilo;
var
  rezultat: Tstatus;
  dmSQL1:TdmSql;
begin
//  rezultat := Tstatus.Create;
{$IFDEF HIT_GOST}
  rezultat := CancelPOSBill(dmOdjava.BallyUporabniskoIme, BallyLokacija_prm, dmOdjava.tblRacuniRACUN_ID.AsInteger*100+dmOdjava.tblRacuniRACUN_ZAP.AsInteger);
  dmOdjava.BallyLog(rezultat.zahteva,rezultat.odgovor,rezultat.cas_z,rezultat.cas_o,rezultat.koda_napake,rezultat.napaka_opis,'CancelPOSBill');
{$ENDIF}

  if not rezultat.Napaka then begin

    with dmOdjava do
      dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,Now,
                       'BALLY - R:'+
                       IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                       IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                       ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                       ' - '  +ImeGosta_1+
                       ' - CancelPOSBill '+IntToStr(dmOdjava.tblRacuniRACUN_ID.AsInteger*100+dmOdjava.tblRacuniRACUN_ZAP.AsInteger));

    dmSQL1:=TdmSql.Create(self);

    with dmOdjava do begin

      dmSQL1.Query('select RACUNI_PLACILA.TIP_PLACILO_ID, RACUNI_PLACILA.ZNESEK_1, PLACILO.POPUST_ID from RACUNI_PLACILA, PLACILO '+
                  ' where RACUNI_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID '+
                    ' and nvl(RACUNI_PLACILA.CMP_GOST_ID,0) <> 0 '+
                    ' and RACUNI_PLACILA.RACUN_ID='+IntToStr(tblRacuniRACUN_ID.AsInteger)+
                    ' and RACUNI_PLACILA.RACUN_ZAP='+IntToStr(tblRacuniRACUN_ZAP.AsInteger), 'dbRecepc');

      while not dmSQL1.SQL.EOF do begin

        if dmSQL1.SQL.FieldByName('TIP_PLACILO_ID').AsInteger in [PlaciloKlubK_prm,PlaciloBonU_prm] then
          frmOdjava.SpremeniPlacilo_Popust(dmSQL1.SQL.FieldByName('POPUST_ID').AsInteger, -dmSQL1.SQL.FieldByName('ZNESEK_1').AsFloat);
//        frmOdjava.ObdelajPlacilo_Popust(dmSQL1.SQL.FieldByName('POPUST_ID').AsInteger, -dmSQL1.SQL.FieldByName('ZNESEK_1').AsFloat);


        dmSQL1.SQL.Next;
      end;

      dmSQL.Exec('delete RACUNI_PLACILA '+
                 ' where nvl(CMP_GOST_ID,0) <> 0 '+
                   ' and RACUN_ID = '+IntToStr(tblRacuniRACUN_ID.AsInteger) +
                   ' and RACUN_ZAP= '+IntToStr(tblRacuniRACUN_ZAP.AsInteger), 'dbRecepc');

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

    dmSQL1.Free;
    dmSQL1:=Nil;

    dmOdjava.BallyGostOK(dmOdjava.BallyGost_id, false, false, false);
    Edit4.Text := FloatToStr(dmOdjava.BallyGost_Stanje);
    frmOdjava.btnZapored.Enabled := true;

  end
  else begin
    MessageDlg(PrevedenTekst('NAPAKA: ')+rezultat.koda_napake+' '+dmOdjava.get_bally_napaka(rezultat.koda_napake),mtError,[mbOk],0);
    //MessageDlg(PrevedenTekst('NAPAKA: ')+rezultat.Napaka_opis,mtError,[mbOk],0);

    with dmOdjava do
      dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,Now,
                       'BALLY - R:'+
                       IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                       IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                       ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                       ' - '  +ImeGosta_1+
                       ' - CancelPOSBill NAPAKA: '+rezultat.Napaka_opis);
  end;
//  rezultat.Free;
end;



procedure TfrmPlacila.btnPlacilaClick(Sender: TObject);
begin
  if (not ReadOnly) OR
     (StornoPlacila AND (dmOdjava.tblRacuniDOLG_RACUNA.AsFloat<>0)) then begin

    grdPlacila.SetFocus;
//    btnPlacila.SetFocus;

    VstaviNovoPlacilo(0);
//    grdPlacila.SetFocus;
  end;
end;

procedure TfrmPlacila.PreveriPogojeZaDeljeniRacun;
begin
  btnRazdeliRac.Enabled := false;
  dmOdjava.sqlStor_prize.Close;
  dmOdjava.sqlStor_prize.SQL.Text :=
              'select count(1) cnt from ( '+
              'select distinct PRIZE_REDEEM_POINTS '+
              'from ( '+  dmOdjava.sqlStor_prize_osn.SQL.Text +
              '))';
  dmOdjava.sqlStor_prize.paramByName('Rac_id').AsInteger := dmOdjava.tblRacuniRACUN_ID.AsInteger;
  dmOdjava.sqlStor_prize.paramByName('Rac_zap').AsInteger := dmOdjava.tblRacuniRACUN_ZAP.AsInteger;
  dmOdjava.sqlStor_prize.Open;

  if (not dmOdjava.sqlStor_prize.Eof ) AND (dmOdjava.sqlStor_prize.FieldByName('CNT').AsInteger>1) then begin

    if (StrToFloat(Edit9.Text) < StrToFloat(Edit7.Text)) then begin

      dmOdjava.sqlStor_prize.Close;
      dmOdjava.sqlStor_prize.SQL.Text :=
                  'select sum(VR_S-VR_P) VR '+
                  'from ( '+  dmOdjava.sqlStor_prize_osn.SQL.Text +
                  ') where VRSTA_STORITVE = 3';
      dmOdjava.sqlStor_prize.paramByName('Rac_id').AsInteger := dmOdjava.tblRacuniRACUN_ID.AsInteger;
      dmOdjava.sqlStor_prize.paramByName('Rac_zap').AsInteger := dmOdjava.tblRacuniRACUN_ZAP.AsInteger;
      dmOdjava.sqlStor_prize.Open;

      if (not dmOdjava.sqlStor_prize.Eof ) AND (dmOdjava.sqlStor_prize.FieldByName('VR').AsFloat<>0) then begin
        MessageDlg(PrevedenTekst('Gost ima premalo toèk. Delno plaèilo bivanja s klubsko kartico ni dovoljeno!'),mtError,[mbOk],0);
        Edit1.SetFocus;
        btnRazdeliRac.Enabled := true;
      end
      else begin
        MessageDlg(PrevedenTekst('Gost ima premalo toèk.'),mtWarning,[mbOk],0);
        btnRazdeliRac.Enabled := true;
      end;
    end
    else begin
    //  MessageDlg(PrevedenTekst('Na raèunu so storitve, ki jim pripadajo SM5 z razliènim podatkom o številu toèk.'),mtWarning,[mbOk],0);
      btnRazdeliRac.Enabled := true;
    end;

  end
  else begin
    dmOdjava.sqlStor_prize.Close;
    dmOdjava.sqlStor_prize.SQL.Text :=
                'select sum(VR_S-VR_P) VR '+
                'from ( '+  dmOdjava.sqlStor_prize_osn.SQL.Text +
                ') where VRSTA_STORITVE = 3';
    dmOdjava.sqlStor_prize.paramByName('Rac_id').AsInteger := dmOdjava.tblRacuniRACUN_ID.AsInteger;
    dmOdjava.sqlStor_prize.paramByName('Rac_zap').AsInteger := dmOdjava.tblRacuniRACUN_ZAP.AsInteger;
    dmOdjava.sqlStor_prize.Open;

    if (not dmOdjava.sqlStor_prize.Eof ) AND (dmOdjava.sqlStor_prize.FieldByName('VR').AsFloat<>0) then begin
      if (StrToFloat(Edit9.Text) < StrToFloat(Edit7.Text)) then begin
        MessageDlg(PrevedenTekst('Gost ima premalo toèk. Delno plaèilo bivanja s klubsko kartico ni dovoljeno!'),mtError,[mbOk],0);
        Edit1.SetFocus;
      end;
    end;
  end;
end;


procedure TfrmPlacila.btnRazdeliRacClick(Sender: TObject);
var
  Tekst : string;
  PrizePoints, Vr_pop : double;
  PrenosOK : boolean;

  procedure PrenesiStoritve;
  var
    Racun,Pozic : LongInt;
  begin
    dmOdjava.sqlStor_prize.Close;
    dmOdjava.sqlStor_prize.SQL.Text :=
                'select * '+
                'from ( '+  dmOdjava.sqlStor_prize_osn.SQL.Text +
                ') where PRIZE_REDEEM_POINTS = ' + FloatToStr(PrizePoints) +
                   ' and VR_P = 0';
    dmOdjava.sqlStor_prize.paramByName('Rac_id').AsInteger := dmOdjava.tblRacuniRACUN_ID.AsInteger;
    dmOdjava.sqlStor_prize.paramByName('Rac_zap').AsInteger := dmOdjava.tblRacuniRACUN_ZAP.AsInteger;
    dmOdjava.sqlStor_prize.Open;

    if frmOdjava.btnRacun_1.Down then
      Racun := dmOdjava.StRacuna_2
    else
      Racun := dmOdjava.StRacuna_1;

    while not dmOdjava.sqlStor_prize.Eof do begin

      Pozic := dmOdjava.NovaPozicija(Racun,dmOdjava.sqlStor_prize.FieldByName('RACUN_ZAP').AsInteger);
      dmSQL.Exec('update RACUN_STORITVE set RACUN_ID='+IntToStr(Racun)+
                                         ', POZICIJA='+IntToStr(Pozic) +
                       ' where RACUN_ID = '+IntToStr(dmOdjava.sqlStor_prize.FieldByName('RACUN_ID').AsInteger) +
                         ' and RACUN_ZAP= '+IntToStr(dmOdjava.sqlStor_prize.FieldByName('RACUN_ZAP').AsInteger) +
                         ' and POZICIJA = '+IntToStr(dmOdjava.sqlStor_prize.FieldByName('POZICIJA').AsInteger), 'dbRecepc');

      dmOdjava.sqlStor_prize.Next;
    end;
  end;

  procedure PrenosStoritevDeljeniRacun;
  begin
    dmOdjava.sqlStor_prize.Close;
    dmOdjava.sqlStor_prize.SQL.Text :=
                'select PRIZE_REDEEM_POINTS, sum(VR_S) VR_S, sum(VR_P) VR_P '+
                'from ( '+  dmOdjava.sqlStor_prize_osn.SQL.Text +
                ') group by PRIZE_REDEEM_POINTS ' +
                '  order by PRIZE_REDEEM_POINTS';
    dmOdjava.sqlStor_prize.paramByName('Rac_id').AsInteger := dmOdjava.tblRacuniRACUN_ID.AsInteger;
    dmOdjava.sqlStor_prize.paramByName('Rac_zap').AsInteger := dmOdjava.tblRacuniRACUN_ZAP.AsInteger;
    dmOdjava.sqlStor_prize.Open;

    PrenosOK := false;
    if (not dmOdjava.sqlStor_prize.Eof ) then begin

      PrizePoints := dmOdjava.sqlStor_prize.FieldByName('PRIZE_REDEEM_POINTS').AsFloat;
      Vr_pop := dmOdjava.sqlStor_prize.FieldByName('VR_P').AsFloat;

      repeat
        dmOdjava.sqlStor_prize.Next;
        if (not dmOdjava.sqlStor_prize.EOF) AND (PrizePoints <> dmOdjava.sqlStor_prize.FieldByName('PRIZE_REDEEM_POINTS').AsFloat) then begin
          PrenosOK := Vr_pop=0;

          if dmOdjava.sqlStor_prize.FieldByName('VR_P').AsFloat = 0 then begin
            PrizePoints := dmOdjava.sqlStor_prize.FieldByName('PRIZE_REDEEM_POINTS').AsFloat;
            Vr_pop := dmOdjava.sqlStor_prize.FieldByName('VR_P').AsFloat;
            PrenosOK := true;
          end;

        end;

      until (dmOdjava.sqlStor_prize.EOF) OR PrenosOK;
    end
    else
      PrenosOK := false;

    if PrenosOK then begin
      PrenesiStoritve;
      MessageDlg(PrevedenTekst('Postopek je zakljuèen.'),mtWarning,[mbOk],0);

      dmOdjava.OdpriRacunStoritve;
      dmOdjava.IzracunajSkupajStoritve;
      dmOdjava.DolociZnesekSkupajRacuna;
      Edit1.SetFocus;
    end
    else
      MessageDlg(PrevedenTekst('Na raèunu ni storitev za prenos na drugi raèun!'),mtError,[mbOk],0);

  end;

begin
  PrenosOK := false;
  if not dmOdjava.Deljeni then begin

    if Prevedi_prm then
      Tekst := 'Potrdi razdelitev raèuna!'
    else
      Tekst := 'Potrdi razdelitev raèuna!';

    if SporociloPotrdi(Tekst) then begin
      dmOdjava.Deljeni := true;
      //PostaviGumbe(true);

      dmOdjava.RazdeliRacun;
      PrenosOK := true;
    end;
  end
  else begin
    if Prevedi_prm then
      Tekst := 'Potrdi razdelitev storitev med raèuna!'
    else
      Tekst := 'Potrdi razdelitev storitev med raèuna!';

    PrenosOK := SporociloPotrdi(Tekst);

  end;

  if PrenosOK then
    PrenosStoritevDeljeniRacun;

end;

function BrisiZnakeIzNiza(Niz : string) : string;
var
  I : integer;
begin
  repeat
    I := Pos('.',Niz);
    if I>0 then
      System.Delete(Niz,I,1);
  until I=0;

  Result := Niz;
end;

procedure TfrmPlacila.edPPCAExit(Sender: TObject);
var
  Znesek, VR_PPCA_old : double;
begin
  if ActiveControl = BtnOK then
    try
      VR_PPCA_old := VR_PPCA;
      Znesek := StrToFloat(BrisiZnakeIzNiza(edPPCA.Text));

      if Znesek <= 0 then begin
        edPPCA.SetFocus;
        SplosnaNapaka('Vnešena vrednost ni pravilna!');
        Exit;
      end;

      if OperacijaKK AND (Znesek > Round(Min(VR_IPCA, dmOdjava.tblRacuniDOLG_RACUNA.AsFloat)*100)/100) then  begin
        SplosnaNapaka('Vpisani znesek je previsok!');
        VR_PPCA := Min(VR_IPCA, dmOdjava.tblRacuniDOLG_RACUNA.AsFloat);
      end
      else if (not OperacijaKK) AND (Znesek > Round(Min(VR_IPCA, ParcialnaVR_R)*100)/100) then  begin
        SplosnaNapaka('Porabljena vrednost ne sme presegati niti Izdane vrednosti bona niti Salda Raèuna!');
        VR_PPCA := Min(VR_IPCA, ParcialnaVR_R);
      end

      (*if {(not OperacijaKK) AND} (Znesek > Round(Min(VR_IPCA, dmOdjava.tblRacuniDOLG_RACUNA.AsFloat)*100)/100) then  begin
        if OperacijaKK then
          SplosnaNapaka('Vpisani znesek je previsok!')
          //SplosnaNapaka('Vpisani znesek plaèila s toèkami presega plaèilno moè gosta!')
        else
          SplosnaNapaka('Porabljena vrednost ne sme presegati niti Izdane vrednosti bona niti Salda Raèuna!');

        VR_PPCA := Min(VR_IPCA, dmOdjava.tblRacuniDOLG_RACUNA.AsFloat);
        //VR_PPCA := VR_IPCA;
      end*)
      else
        VR_PPCA := Znesek;

      edPPCA.Text := FormatFloat('###,###,##0.00',VR_PPCA);
      if VR_PPCA <= 0 then begin
        edPPCA.SetFocus;
        SplosnaNapaka('Vnešena vrednost ni pravilna!');
        Exit;
      end;

      if VR_PPCA_old <> VR_PPCA then begin
        if OperacijaKK then begin
          Iti_T := 1;
          Zaokrozi_gor := 1;
          ObdelajTocke;
        end
        else begin
          Edit9.Text := IntToStr( Ceil(ST_tock * VR_PPCA / VR_IPCA) );   //FloatToStr(StrToFloat(Edit9.Text) * VR_PPCA / VR_IPCA);
        end;
      end
      else begin
        {VR_racuna := 1;
        VR_dolg := 1;
        VR_plac := 1;}
      end;
    except
      edPPCA.Text := FormatFloat('###,###,##0.00',VR_PPCA);
      edPPCA.SetFocus;
      SplosnaNapaka('Vnešeni niz znakov ni pravilna vrednost!');
    end;
end;


//Igor TB ------------- TB -------------------------

procedure TfrmPlacila.PostaviDataSet_tblGosti;
begin
  if dmOdjava.Deljeni then begin
    if frmOdjava.btnRacun_1.Down then begin
      if dmOdjava.dsGostiTB.DataSet <> dmOdjava.tblGostiTB1 then begin
        dmOdjava.dsGostiTB.DataSet := nil;
        dmOdjava.dsGostiTB.DataSet := dmOdjava.tblGostiTB1
      end;
    end
    else begin
      if dmOdjava.dsGostiTB.DataSet <> dmOdjava.tblGostiTB2 then begin
        dmOdjava.dsGostiTB.DataSet := nil;
        dmOdjava.dsGostiTB.DataSet := dmOdjava.tblGostiTB2;
      end;
    end;
  end
  else begin
//      dmOdjava.dsGostiTB.DataSet := nil;
//      dmOdjava.dsGostiTB.DataSet := dmOdjava.tblGostiTB1;
  end;
end;


procedure TfrmPlacila.btnTBClick(Sender: TObject);
var
  dmSQL1:TdmSql;
  odgovorWS: ResponseType;
  AjpesIdNO : integer;

  function tb_Prijave : string;
  begin
    if RacunStor_PrijID_prm then begin
      Result := ' select distinct prijava_id from racun_storitve where racun_id = :RacId '+
                                                                 ' and racun_zap = :RacZap '+
                                                                 ' and vrsta_storitve in (3,5) ';
    end
    else begin
      Result := ' select prijava_id from racuni where racun_id = :RacId '+
                ' union all '+
                ' select prijava_id from racun_prijave where racun_id = :RacId ';
    end;
  end;

  function PodatkiGostaOK : boolean;
  var
    Params1 : array[0..0] of Variant;
    Params2 : array[0..1] of Variant;
    Stavek : string;
  begin
    Result := false;

// ????
//    Stavek := 'select KG.IDNO, KG.ZST, KG.IME, KG.PRI,G.EMSO, '+
//                    ' KG.CASPRIHODA, KG.CASODHODA, KG.OBRAT_ID, KG.KATEGORIJA_ID, KG.PROSTOR_ID, '+
//                    ' case when coalesce(RP.LIKVIDATOR,0)=0 then KG.PRIJAVA_ID else 0 end PRIJAVA_ID, KG.GOST_ID, '+
//                    ' RP.ZNESEK, RP.STEVILKA, RP.STR_MESTO, RP.CMP_GOST_ID, RP.LIKVIDATOR, '+
//                    ' RP.TB_1, RP.TB_2, RP.TB_3, RP.TB_D1, RP.TB_D2, RP.TB_DN_R, RP.TB_DN_D '+
//               ' from KNJIGA_GOSTOV KG inner join GOST G on G.GOST_ID = KG.GOST_ID '+
//                                     ' left outer join RACUNI_PLACILA RP on RP.REZERVACIJA_ID = -KG.PRIJAVA_ID '+
//              ' where KG.PRIJAVA_ID in (';
//    if RacunStor_PrijID_prm then begin
//      Params2[0] := dmOdjava.tblRacuniRACUN_ID.AsInteger;
//      Params2[1] := dmOdjava.tblRacuniRACUN_ZAP.AsInteger;
//
//      Stavek := Stavek + ' select distinct prijava_id from racun_storitve where racun_id = :RacId '+
//                                                                          ' and racun_zap = :RacZap '+
//                                                                          ' and vrsta_storitve = 3 ';
//      Stavek := Stavek + ') order by KG.PRIJAVA_ID, KG.KG_AI desc, case when LIKVIDATOR is null then 0 else LIKVIDATOR end ';
//
//      dmSQL1:=TdmSql.Create(self);
//
//      dmSQL1.QueryPrm(Stavek, 'dbRecepc', Params2);
//    end
//    else begin
//      Params1[0] := dmOdjava.tblRacuniRACUN_ID.AsInteger;
//
//      Stavek := Stavek + ' select prijava_id from racuni where racun_id = :RacId '+
//                         ' union all '+
//                         ' select prijava_id from racun_prijave where racun_id = :RacId ';
//
//      Stavek := Stavek + ') order by KG.PRIJAVA_ID, KG.KG_AI desc, case when LIKVIDATOR is null then 0 else LIKVIDATOR end ';
//
//      dmSQL1:=TdmSql.Create(self);
//
//      dmSQL1.QueryPrm(Stavek, 'dbRecepc', Params1);
//    end;


// OLD
//    Stavek := 'select * from ( '+
//              'select KG.IDNO, KG_AI, KG.ZST, KG.IME, KG.PRI,G.EMSO, '+
//                    ' KG.CASPRIHODA, KG.CASODHODA, KG.OBRAT_ID, KG.KATEGORIJA_ID, KG.PROSTOR_ID, KG.PRIJAVA_ID, KG.GOST_ID, '+
//                    ' RP.ZNESEK, RP.STEVILKA, RP.STR_MESTO, KG.PRIJAVA_ID as PRIJAVA, RP.LIKVIDATOR, '+
//                    ' RP.TB_1, RP.TB_2, RP.TB_3, RP.TB_D1, RP.TB_D2, RP.TB_DN_R, RP.TB_DN_D, '+
//                    ' RP.RACUN_ID, RP.RACUN_ZAP '+
//               ' from KNJIGA_GOSTOV KG inner join GOST G on G.GOST_ID = KG.GOST_ID '+
//                                     ' left outer join RACUNI_PLACILA RP on RP.REZERVACIJA_ID = -KG.PRIJAVA_ID '+
//                                                                      ' and RP.STATUS <> 3 '+
//                                                                      ' and RP.LIKVIDATOR = 0 '+
//                                                                      ' and coalesce(TB_DN_D,'' '') = '' '''+
//              ' where KG.PRIJAVA_ID in ('+tb_Prijave+')' +
//              ' union '+
//              'select KG.IDNO,KG_AI, KG.ZST, RP.TB_2 IME, RP.TB_3 PRI,RP.TB_1 EMSO, '+
//                    ' KG.CASPRIHODA, KG.CASODHODA, KG.OBRAT_ID, KG.KATEGORIJA_ID, KG.PROSTOR_ID, KG.PRIJAVA_ID, KG.GOST_ID, '+
//                    ' RP.ZNESEK, RP.STEVILKA, RP.STR_MESTO, RP.CMP_GOST_ID as PRIJAVA, RP.LIKVIDATOR, '+
//                    ' RP.TB_1, RP.TB_2, RP.TB_3, RP.TB_D1, RP.TB_D2, RP.TB_DN_R, RP.TB_DN_D, '+
//                    ' RP.RACUN_ID, RP.RACUN_ZAP '+
//               ' from KNJIGA_GOSTOV KG inner join GOST G on G.GOST_ID = KG.GOST_ID '+
//                                     ' inner join RACUNI_PLACILA RP on RP.REZERVACIJA_ID = -KG.PRIJAVA_ID '+
//                                                                 ' and RP.STATUS <> 3 '+
//                                                                 ' and RP.LIKVIDATOR <> 0 '+
//                                                                 ' and coalesce(TB_DN_D,'' '') = '' '''+
//              ' where KG.PRIJAVA_ID in ('+tb_Prijave+')' +
//              ' ) R order by PRIJAVA_ID, KG_AI desc, case when LIKVIDATOR is null then 0 else LIKVIDATOR end ';

// OLD 03.08.2021
//    Stavek := 'select * from ( '+
//              'select KG.IDNO, KG_AI, KG.ZST, KG.IME, KG.PRI,G.EMSO, '+
//                    ' KG.CASPRIHODA, KG.CASODHODA, KG.OBRAT_ID, KG.KATEGORIJA_ID, KG.PROSTOR_ID, KG.PRIJAVA_ID, KG.GOST_ID, '+
//                    ' RP.ZNESEK, RP.STEVILKA, RP.STR_MESTO, KG.PRIJAVA_ID as PRIJAVA, RP.LIKVIDATOR, '+
//                    ' RP.TB_1, RP.TB_2, RP.TB_3, RP.TB_D1, RP.TB_D2, RP.TB_DN_R, RP.TB_DN_D, '+
//                    ' RP.RACUN_ID, RP.RACUN_ZAP, '+
//                    ' RP21.ZNESEK ZNESEK21, RP21.STEVILKA STEVILKA21, '+
//                    ' RP21.TB_D1 TB_D121, RP21.TB_D2 TB_D221, RP21.TB_DN_R TB_DN_R21, RP21.TB_DN_D TB_DN_D21, '+
//                    ' RP21.RACUN_ID RACUN_ID21, RP21.RACUN_ZAP RACUN_ZAP21 '+
//               ' from KNJIGA_GOSTOV KG inner join GOST G on G.GOST_ID = KG.GOST_ID '+
//                                     ' left outer join RACUNI_PLACILA RP on RP.REZERVACIJA_ID = -KG.PRIJAVA_ID '+
//                                                                      ' and RP.STATUS <> 3 '+
//                                                                      ' and RP.LIKVIDATOR = 0 '+
//                                                                      ' and coalesce(TB_DN_D,'' '') = '' '''+
//                                                                      ' and RP.TIP_PLACILO_ID = '+IntToStr(PlaciloTB_prm) +
//                                     ' left outer join RACUNI_PLACILA RP21 on RP21.REZERVACIJA_ID = -KG.PRIJAVA_ID '+
//                                                                      ' and RP21.STATUS <> 3 '+
//                                                                      ' and RP21.LIKVIDATOR = 0 '+
//                                                                      ' and coalesce(RP21.TB_DN_D,'' '') = '' '''+
//                                                                      ' and RP21.TIP_PLACILO_ID = '+IntToStr(PlaciloTB21_prm) +
//              ' where KG.PRIJAVA_ID in ('+tb_Prijave+')' +
//              ' union '+
//              'select KG.IDNO,KG_AI, KG.ZST, coalesce(RP.TB_2,RP21.TB_2) IME, coalesce(RP.TB_3,RP21.TB_3) PRI, coalesce(RP.TB_1,RP21.TB_1) EMSO, '+
//                    ' KG.CASPRIHODA, KG.CASODHODA, KG.OBRAT_ID, KG.KATEGORIJA_ID, KG.PROSTOR_ID, KG.PRIJAVA_ID, KG.GOST_ID, '+
//                    ' RP.ZNESEK, RP.STEVILKA, coalesce(RP.STR_MESTO,RP21.STR_MESTO) STR_MESTO, coalesce(RP.CMP_GOST_ID,RP21.CMP_GOST_ID) as PRIJAVA, coalesce(RP.LIKVIDATOR,RP21.LIKVIDATOR) LIKVIDATOR, '+
//                    ' RP.TB_1, RP.TB_2, RP.TB_3, RP.TB_D1, RP.TB_D2, RP.TB_DN_R, RP.TB_DN_D, '+
//                    ' RP.RACUN_ID, RP.RACUN_ZAP, '+
//                    ' RP21.ZNESEK ZNESEK21, RP21.STEVILKA STEVILKA21, '+
//                    ' RP21.TB_D1 TB_D121, RP21.TB_D2 TB_D221, RP21.TB_DN_R TB_DN_R21, RP21.TB_DN_D TB_DN_D21, '+
//                    ' RP21.RACUN_ID RACUN_ID21, RP21.RACUN_ZAP RACUN_ZAP21 '+
//               ' from KNJIGA_GOSTOV KG inner join GOST G on G.GOST_ID = KG.GOST_ID '+
//                                     ' left outer join RACUNI_PLACILA RP on RP.REZERVACIJA_ID = -KG.PRIJAVA_ID '+
//                                                                      ' and RP.STATUS <> 3 '+
//                                                                      ' and RP.LIKVIDATOR <> 0 '+
//                                                                      ' and coalesce(TB_DN_D,'' '') = '' '''+
//                                                                      ' and RP.TIP_PLACILO_ID = '+IntToStr(PlaciloTB_prm) +
//                                     ' left outer join RACUNI_PLACILA RP21 on RP21.REZERVACIJA_ID = -KG.PRIJAVA_ID '+
//                                                                      ' and RP21.STATUS <> 3 '+
//                                                                      ' and RP21.LIKVIDATOR <> 0 '+
//                                                                      ' and coalesce(RP21.TB_DN_D,'' '') = '' '''+
//                                                                      ' and RP21.TIP_PLACILO_ID = '+IntToStr(PlaciloTB21_prm) +
//              ' where KG.PRIJAVA_ID in ('+tb_Prijave+')' +
//               ' and (RP.ZNESEK <> 0 or RP21.ZNESEK <> 0) '+
//              ' ) R order by PRIJAVA_ID, KG_AI desc, case when LIKVIDATOR is null then 0 else LIKVIDATOR end ';

    Stavek := 'select * from ( '+
              'select KG.IDNO, KG_AI, KG.ZST, KG.IME, KG.PRI,G.EMSO, '+
                    ' KG.CASPRIHODA, KG.CASODHODA, KG.OBRAT_ID, KG.KATEGORIJA_ID, KG.PROSTOR_ID, KG.PRIJAVA_ID, KG.GOST_ID, '+
                    ' KG.PRIJAVA_ID as PRIJAVA, RP.LIKVIDATOR, '+
                    ' RP.ZNESEK, RP.STEVILKA, '+
                    ' RP21.ZNESEK ZNESEK21, RP21.STEVILKA STEVILKA21 '+
               ' from KNJIGA_GOSTOV KG inner join GOST G on G.GOST_ID = KG.GOST_ID '+
                                     ' left outer join RACUNI_PLACILA RP on RP.REZERVACIJA_ID = -KG.PRIJAVA_ID '+
                                                                      ' and RP.STATUS <> 3 '+
                                                                      ' and RP.LIKVIDATOR = 0 '+
                                                                      ' and coalesce(TB_DN_D,'' '') = '' '''+
                                                                      ' and RP.TIP_PLACILO_ID = '+IntToStr(PlaciloTB_prm) +
                                     ' left outer join RACUNI_PLACILA RP21 on RP21.REZERVACIJA_ID = -KG.PRIJAVA_ID '+
                                                                      ' and RP21.STATUS <> 3 '+
                                                                      ' and RP21.LIKVIDATOR = 0 '+
                                                                      ' and coalesce(RP21.TB_DN_D,'' '') = '' '''+
                                                                      ' and RP21.TIP_PLACILO_ID = '+IntToStr(PlaciloTB21_prm) +
              ' where KG.PRIJAVA_ID in ('+tb_Prijave+')' +
              ' union '+
              'select KG.IDNO, KG_AI, KG.ZST, RP.TB_2 IME, RP.TB_3 PRI, RP.TB_1 EMSO, '+
                    ' KG.CASPRIHODA, KG.CASODHODA, KG.OBRAT_ID, KG.KATEGORIJA_ID, KG.PROSTOR_ID, KG.PRIJAVA_ID, KG.GOST_ID, '+
                    ' RP.CMP_GOST_ID as PRIJAVA, RP.LIKVIDATOR, '+
                    ' Max(case when RP.TIP_PLACILO_ID='+IntToStr(PlaciloTB_prm)+' then RP.ZNESEK end) ZNESEK, '+
                    ' Max(case when RP.TIP_PLACILO_ID='+IntToStr(PlaciloTB_prm)+' then RP.STEVILKA end) STEVILKA, '+
                    ' Max(case when RP.TIP_PLACILO_ID='+IntToStr(PlaciloTB21_prm)+' then RP.ZNESEK end) ZNESEK21, '+
                    ' Max(case when RP.TIP_PLACILO_ID='+IntToStr(PlaciloTB21_prm)+' then RP.STEVILKA end) STEVILKA21 '+
               ' from RACUNI_PLACILA RP '+
                    ' inner join KNJIGA_GOSTOV KG on RP.REZERVACIJA_ID = -KG.PRIJAVA_ID '+
                    ' inner join GOST G on G.GOST_ID = KG.GOST_ID '+
               ' where RP.STATUS <> 3 '+
                 ' and RP.LIKVIDATOR <> 0 '+
                 ' and coalesce(TB_DN_D,'' '') = '' '''+
                 ' and RP.TIP_PLACILO_ID in ('+IntToStr(PlaciloTB_prm)+','+IntToStr(PlaciloTB21_prm)+')' +
                 ' and KG.PRIJAVA_ID  in ('+tb_Prijave+')' +
               ' group by KG.IDNO,KG_AI, KG.ZST, RP.TB_2, RP.TB_3, RP.TB_1, '+
                        ' KG.CASPRIHODA, KG.CASODHODA, KG.OBRAT_ID, KG.KATEGORIJA_ID, KG.PROSTOR_ID, KG.PRIJAVA_ID, KG.GOST_ID, '+
                        ' RP.CMP_GOST_ID, RP.LIKVIDATOR '+
              ' ) P order by PRIJAVA_ID, KG_AI desc, case when LIKVIDATOR is null then 0 else LIKVIDATOR end ';




    if RacunStor_PrijID_prm then begin
      Params2[0] := dmOdjava.tblRacuniRACUN_ID.AsInteger;
      Params2[1] := dmOdjava.tblRacuniRACUN_ZAP.AsInteger;

      dmSQL1:=TdmSql.Create(self);

      dmSQL1.QueryPrm(Stavek, 'dbRecepc', Params2);
    end
    else begin
      Params1[0] := dmOdjava.tblRacuniRACUN_ID.AsInteger;

      dmSQL1:=TdmSql.Create(self);

      dmSQL1.QueryPrm(Stavek, 'dbRecepc', Params1);
    end;

    Result := not dmSQL1.Prazno;

//    if (not dmSQL.Prazno) then begin
//      AjpesIdNO := dmSQL.SQL.FieldByName('IDNO').AsInteger;
//      GostEmso := dmSQL.SQL.FieldByName('EMSO').AsString;
//      GostIme := dmSQL.SQL.FieldByName('IME').AsString;
//      GostPriimek := dmSQL.SQL.FieldByName('PRI').AsString;
//      Result := (AjpesIdNO<>0) AND (GostEmso<>'') AND (GostIme<>'') AND (GostPriimek<>'');
//    end;
  end;

  function TipPlacilaOK : boolean;
  begin
    Result := true;

    with dmOdjava do
      if (tblRacuni['TIP_PLACILO_ID'] <> Null) then begin
        if tblRacuni['TIP_PLACILO_ID'] <> 0 then begin
          Result := false;
          SplosnaNapaka('Plaèilo s turistiènim bonom ni možno zakljuèiti kot raèun za davènega zavezanca!');
        end;
      end;
  end;

begin
  if ((not ReadOnly) OR
      (StornoPlacila AND (dmOdjava.tblRacuniDOLG_RACUNA.AsFloat<>0))) AND
      TipPlacilaOK then begin

    dmOdjava.Def_IdNO := IdNO_sobe(dmOdjava.tblRacuniPROSTOR_ID.AsInteger,dmOdjava.tblRacuniOBRAT_ID.AsInteger);

    if PodatkiGostaOK then begin

      pnlTB.Top := pnlBally.Top + pnlBally.Height;
      pnlTB.Visible := true;
      frmPlacila.Height := 300 + pnlTB.Height;
      StatusBar1.Top := frmPlacila.Height;
      frmPlacila.Position := poScreenCenter;


      PostaviDataSet_tblGosti;


      if not dmOdjava.dsGostiTB.DataSet.Active then
        dmOdjava.dsGostiTB.DataSet.Active := true;

      dmSQL1.SQL.First;
      while not dmSQL1.SQL.EOF do begin

//        if not dmOdjava.dsGostiTB.DataSet.Locate('prijava_id;master_id;DocNumber',
//                                        VarArrayOf([//dmSQL1.SQL.FieldByName('PRIJAVA_ID').AsInteger,
//                                                    dmSQL1.SQL.FieldByName('PRIJAVA').AsInteger,
//                                                    dmSQL1.SQL.FieldByName('LIKVIDATOR').AsInteger,
//                                                    dmSQL1.SQL.FieldByName('STEVILKA').AsString]), []) then begin
        if not dmOdjava.dsGostiTB.DataSet.Locate('prijava_id;master_id;DocNumber;DocNumber21',
                                        VarArrayOf([//dmSQL1.SQL.FieldByName('PRIJAVA_ID').AsInteger,
                                                    dmSQL1.SQL.FieldByName('PRIJAVA').AsInteger,
                                                    dmSQL1.SQL.FieldByName('LIKVIDATOR').AsInteger,
                                                    dmSQL1.SQL.FieldByName('STEVILKA').AsString,
                                                    dmSQL1.SQL.FieldByName('STEVILKA21').AsString]), []) then begin

          dmOdjava.dsGostiTB.DataSet.Append;
          dmOdjava.dsGostiTB.DataSet.FieldByName('emso').AsString := dmSQL1.SQL.FieldByName('EMSO').AsString;
          dmOdjava.dsGostiTB.DataSet.FieldByName('ime').AsString := dmSQL1.SQL.FieldByName('IME').AsString;
          dmOdjava.dsGostiTB.DataSet.FieldByName('priimek').AsString := dmSQL1.SQL.FieldByName('PRI').AsString;
          dmOdjava.dsGostiTB.DataSet.FieldByName('DatOd').AsDateTime := dmSQL1.SQL.FieldByName('CASPRIHODA').AsDateTime;
          dmOdjava.dsGostiTB.DataSet.FieldByName('DatDo').AsDateTime := dmSQL1.SQL.FieldByName('CASODHODA').AsDateTime;
          dmOdjava.dsGostiTB.DataSet.FieldByName('IsDonor').AsBoolean := false;

  //        dmOdjava.dsGostiTB.DataSet.FieldByName('prijava_id').AsInteger := dmSQL1.SQL.FieldByName('PRIJAVA_ID').AsInteger;
  //        dmOdjava.dsGostiTB.DataSet.FieldByName('gost_id').AsFloat := dmSQL1.SQL.FieldByName('GOST_ID').AsFloat;
  //        dmOdjava.dsGostiTB.DataSet.FieldByName('IdNO').AsInteger := dmSQL1.SQL.FieldByName('IDNO').AsInteger;


          if dmSQL1.SQL.FieldByName('LIKVIDATOR').AsInteger = 0 then
            dmOdjava.dsGostiTB.DataSet.FieldByName('prijava_id').AsInteger := dmSQL1.SQL.FieldByName('PRIJAVA_ID').AsInteger
          else begin
            dmOdjava.dsGostiTB.DataSet.FieldByName('prijava_id').AsInteger := 0;
            dmOdjava.dsGostiTB.DataSet.FieldByName('IsDonor').AsBoolean := true;
//            dmOdjava.dsGostiTB.DataSet.FieldByName('emso').AsString := dmSQL1.SQL.FieldByName('TB_1').AsString;
//            dmOdjava.dsGostiTB.DataSet.FieldByName('ime').AsString := dmSQL1.SQL.FieldByName('TB_2').AsString;
//            dmOdjava.dsGostiTB.DataSet.FieldByName('priimek').AsString := dmSQL1.SQL.FieldByName('TB_3').AsString;
          end;
          dmOdjava.dsGostiTB.DataSet.FieldByName('master_id').AsInteger := dmSQL1.SQL.FieldByName('LIKVIDATOR').AsInteger;
          dmOdjava.dsGostiTB.DataSet.FieldByName('gost_id').AsFloat := dmSQL1.SQL.FieldByName('GOST_ID').AsFloat;
          dmOdjava.dsGostiTB.DataSet.FieldByName('IdNO').AsInteger := dmSQL1.SQL.FieldByName('IDNO').AsInteger;

          if dmSQL1.SQL.FieldByName('STEVILKA').AsString <> '' then begin
            dmOdjava.dsGostiTB.DataSet.FieldByName('Znesek').AsFloat := dmSQL1.SQL.FieldByName('ZNESEK').AsFloat;
  //          dmOdjava.dsGostiTB.DataSet.FieldByName('DocNumber').AsString := dmSQL1.SQL.FieldByName('TB_DN_R').AsString;
          end;
          dmOdjava.dsGostiTB.DataSet.FieldByName('DocNumber').AsString := dmSQL1.SQL.FieldByName('STEVILKA').AsString;

          if dmSQL1.SQL.FieldByName('STEVILKA21').AsString <> '' then begin
            dmOdjava.dsGostiTB.DataSet.FieldByName('Znesek21').AsFloat := dmSQL1.SQL.FieldByName('ZNESEK21').AsFloat;
  //          dmOdjava.dsGostiTB.DataSet.FieldByName('DocNumber').AsString := dmSQL1.SQL.FieldByName('STEVILKA').AsString;
          end;
          dmOdjava.dsGostiTB.DataSet.FieldByName('DocNumber21').AsString := dmSQL1.SQL.FieldByName('STEVILKA21').AsString;



          if dmOdjava.dsGostiTB.DataSet.FieldByName('emso').AsString <>'' then begin
//            odgovorWS:=GetService1Soap.HisTbBalance(dmOdjava.TekocaOseba,
//                                                    IntToStr(dmOdjava.dsGostiTB.DataSet.FieldByName('IdNO').AsInteger),
//                                                    dmOdjava.dsGostiTB.DataSet.FieldByName('emso').AsString,
//                                                    dmOdjava.dsGostiTB.DataSet.FieldByName('ime').AsString,
//                                                    dmOdjava.dsGostiTB.DataSet.FieldByName('priimek').AsString,
//                                                    ''{rosref});
//            if odgovorWS.fault='' then
//              dmOdjava.dsGostiTB.DataSet.FieldByName('Vr_TB').AsCurrency := ToNumber(odgovorWS.data1);

{TB21}
// uServiceProvider.ClientSvc.Service.
//            odgovorWS:=GetService1Soap.HisTb21Balance(dmOdjava.TekocaOseba,
            odgovorWS:=uServiceProvider.ClientSvc.Service.HisTb21Balance(dmOdjava.TekocaOseba,
                                                      IntToStr(dmOdjava.dsGostiTB.DataSet.FieldByName('IdNO').AsInteger),
                                                      dmOdjava.dsGostiTB.DataSet.FieldByName('emso').AsString,
                                                      dmOdjava.dsGostiTB.DataSet.FieldByName('ime').AsString,
                                                      dmOdjava.dsGostiTB.DataSet.FieldByName('priimek').AsString,
                                                      ''{rosref});
            if odgovorWS.fault='' then begin
              dmOdjava.dsGostiTB.DataSet.FieldByName('Vr_TB').AsCurrency := ToNumber(odgovorWS.data1);
              dmOdjava.dsGostiTB.DataSet.FieldByName('Vr_TB21').AsCurrency := ToNumber(odgovorWS.data2);
            end;



  //            if dmOdjava.dsGostiTB.DataSet.FieldByName('emso').AsString <> '' then
  //              dmOdjava.dsGostiTB.DataSet.FieldByName('Vr_TB').AsString:='50';
          end;

          dmOdjava.dsGostiTB.DataSet.Post;

        end;

        dmSQL1.SQL.Next;
      end;

      try
        cxGrid1DBTableView1.Controller.FocusedColumnIndex := 0;
      except
      end;

      dmSQL1.Free;
      dmSQL1:=Nil;


      cxGrid1.SetFocus;
    end;

  end;
end;


//function TfrmPlacila.GetEditor: TcxCustomEdit;
//var
//AControl: TWinControl;
//begin
//  Result := nil;
//  AControl := Screen.ActiveControl;
//
//  if Supports(AControl, IcxInnerEditHelper) or Supports(AControl, IcxContainerInnerControl)
//  then Result := TcxCustomEdit(AControl.Owner)
//  else if AControl is TcxCustomEdit
//  then Result := TcxCustomEdit(AControl);
//end;


function TfrmPlacila.GetEditorWC(AControl: TWinControl): TcxCustomEdit;
//var
// AControl: TWinControl;
begin
  Result := nil;
//  AControl := Screen.ActiveControl;

  if Supports(AControl, IcxInnerEditHelper) or Supports(AControl, IcxContainerInnerControl)
  then Result := TcxCustomEdit(AControl.Owner)
  else if AControl is TcxCustomEdit
  then Result := TcxCustomEdit(AControl);
end;

procedure TfrmPlacila.cxGrid1DBTableView1EditChanged(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem);
begin
// Zapišemo kontrolo, ki jo urejamo
  editingGridControl := Screen.ActiveControl;
end;

procedure TfrmPlacila.cxGrid1DBTableView1Editing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
var
  col: TcxGridDBColumn;
  curRecIndex : integer;

begin
//  col := cxGrid1DBTableView1.Columns[AItem.Index];
//    curRecIndex := cxGrid1DBTableView1.DataController.FocusedRecordIndex;
//
//  if cxGrid1DBTableView1.DataController.Values[curRecIndex, cxGrid1DBTableView1emso.Index]
end;

procedure TfrmPlacila.cxGrid1DBTableView1EditValueChanged(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem);
var
  odgovorWS: ResponseType;

  col: TcxGridDBColumn;
  curRecIndex : integer;
  emso, ime, priimek : string;
  znesek : Currency;
begin
  col := cxGrid1DBTableView1.Columns[AItem.Index];

  if (col.Index = cxGrid1DBTableView1emso.Index) OR
     (col.Index = cxGrid1DBTableView1ime.Index) OR
     (col.Index = cxGrid1DBTableView1priimek.Index) then begin


    curRecIndex := cxGrid1DBTableView1.DataController.FocusedRecordIndex;

    if cxGrid1DBTableView1.DataController.Values[curRecIndex, cxGrid1DBTableView1emso.Index]<>null then
      emso := cxGrid1DBTableView1.DataController.Values[curRecIndex, cxGrid1DBTableView1emso.Index];
    if cxGrid1DBTableView1.DataController.Values[curRecIndex, cxGrid1DBTableView1ime.Index]<>null then
      ime := cxGrid1DBTableView1.DataController.Values[curRecIndex, cxGrid1DBTableView1ime.Index];
    if cxGrid1DBTableView1.DataController.Values[curRecIndex, cxGrid1DBTableView1priimek.Index]<>null then
      priimek := cxGrid1DBTableView1.DataController.Values[curRecIndex, cxGrid1DBTableView1priimek.Index];


    if col.Index = cxGrid1DBTableView1emso.Index then begin
     if TcxTextEdit(GetEditorWC(editingGridControl)).EditValue <> Null
       then emso := TcxTextEdit(GetEditorWC(editingGridControl)).EditValue
       else emso := '';

  //      emso := cxGrid1DBTableView1.DataController.Values[curRecIndex, cxGrid1DBTableView1emso.Index];
  //      emso := TcxTextEdit(GetEditor).EditValue;
    end;

    if col.Index = cxGrid1DBTableView1ime.Index then begin
     if TcxTextEdit(GetEditorWC(editingGridControl)).EditValue <> Null
       then ime := TcxTextEdit(GetEditorWC(editingGridControl)).EditValue
       else ime := '';
    end;

    if col.Index = cxGrid1DBTableView1priimek.Index then begin
     if TcxTextEdit(GetEditorWC(editingGridControl)).EditValue <> Null
       then priimek := TcxTextEdit(GetEditorWC(editingGridControl)).EditValue
       else priimek := '';
    end;


    if (emso<>'') AND (ime<>'') AND (priimek<>'') then begin
{TB21}
//      odgovorWS:=GetService1Soap.HisTb21Balance(dmOdjava.TekocaOseba,
      odgovorWS:=uServiceProvider.ClientSvc.Service.HisTb21Balance(dmOdjava.TekocaOseba,
                                                IntToStr(dmOdjava.dsGostiTB.DataSet.FieldByName('IdNO').AsInteger),
                                                emso,
                                                ime,
                                                priimek,
                                                '');
      if odgovorWS.fault='' then begin
        cxGrid1DBTableView1.DataController.PostEditingData;

        dmOdjava.dsGostiTB.DataSet.FieldByName('Vr_TB').AsCurrency := ToNumber(odgovorWS.data1);
        dmOdjava.dsGostiTB.DataSet.FieldByName('Vr_TB21').AsCurrency := ToNumber(odgovorWS.data2);

        if dmOdjava.dsGostiTB.DataSet.FieldByName('IsDonor').AsBoolean = false then
//          dmSQL.Exec('update GOST set EMSO = '''+emso+''' where GOST_ID = '+FloatToStr(dmOdjava.dsGostiTB.DataSet.FieldByName('gost_id').AsFloat), 'DBRECEPC');
          dmSQL.Exec('update GOST set EMSO = '''+emso+''', OSEBA_ID_SPREMEMBE = '+IntToStr(dmOdjava.TekocaOseba) +
                     ' where GOST_ID = '+FloatToStr(dmOdjava.dsGostiTB.DataSet.FieldByName('gost_id').AsFloat), 'DBRECEPC');
      end;


//{!!!!!}
//      dmOdjava.dsGostiTB.DataSet.FieldByName('Vr_TB').AsString:='50';

    end;
  end
  else if (col.Index = cxGrid1DBTableView1znesek.Index) then begin

    curRecIndex := cxGrid1DBTableView1.DataController.FocusedRecordIndex;

    if cxGrid1DBTableView1.DataController.Values[curRecIndex, cxGrid1DBTableView1znesek.Index]<>null then
      znesek := cxGrid1DBTableView1.DataController.Values[curRecIndex, cxGrid1DBTableView1znesek.Index];

    if col.Index = cxGrid1DBTableView1znesek.Index then begin
     if TcxCurrencyEdit(GetEditorWC(editingGridControl)).EditValue <> Null
       then znesek := TcxCurrencyEdit(GetEditorWC(editingGridControl)).EditValue
       else znesek := 0;
    end;

    if Znesek > dmOdjava.dsGostiTB.DataSet.FieldByName('Vr_TB').AsCurrency then begin
      Znesek := dmOdjava.dsGostiTB.DataSet.FieldByName('Vr_TB').AsCurrency;

      cxGrid1DBTableView1.DataController.SetEditValue(col.Index, Znesek, evsvalue);

      cxGrid1DBTableView1.DataController.PostEditingData;
    end;

  end
{TB21}
  else if (col.Index = cxGrid1DBTableView1znesek21.Index) then begin

    curRecIndex := cxGrid1DBTableView1.DataController.FocusedRecordIndex;

    if cxGrid1DBTableView1.DataController.Values[curRecIndex, cxGrid1DBTableView1znesek21.Index]<>null then
      znesek := cxGrid1DBTableView1.DataController.Values[curRecIndex, cxGrid1DBTableView1znesek21.Index];

    if col.Index = cxGrid1DBTableView1znesek21.Index then begin
     if TcxCurrencyEdit(GetEditorWC(editingGridControl)).EditValue <> Null
       then znesek := TcxCurrencyEdit(GetEditorWC(editingGridControl)).EditValue
       else znesek := 0;
    end;

    if Znesek > dmOdjava.dsGostiTB.DataSet.FieldByName('Vr_TB21').AsCurrency then begin
      Znesek := dmOdjava.dsGostiTB.DataSet.FieldByName('Vr_TB21').AsCurrency;

      cxGrid1DBTableView1.DataController.SetEditValue(col.Index, Znesek, evsvalue);

      cxGrid1DBTableView1.DataController.PostEditingData;
    end;

  end;

end;

procedure TfrmPlacila.cxGrid1DBTableView1FocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
//  if dmOdjava.dsGostiTB.DataSet = nil then begin
//    PostaviDataSet_tblGosti;
//  end;

  if dmOdjava.dsGostiTB.DataSet <> nil then begin

    if dmOdjava.dsGostiTB.DataSet.FieldByName('IsDonor').AsBoolean = false then begin

      cxGrid1DBTableView1emso.Options.Editing := (dmOdjava.dsGostiTB.DataSet.FieldByName('emso').AsString = '') OR
                                                 (dmOdjava.dsGostiTB.DataSet.FieldByName('Vr_TB').AsString = '');
      cxGrid1DBTableView1emso.Options.Focusing := cxGrid1DBTableView1emso.Options.Editing;

      cxGrid1DBTableView1ime.Options.Editing := (dmOdjava.dsGostiTB.DataSet.FieldByName('ime').AsString = '');
      cxGrid1DBTableView1ime.Options.Focusing := cxGrid1DBTableView1ime.Options.Editing;
      cxGrid1DBTableView1priimek.Options.Editing := (dmOdjava.dsGostiTB.DataSet.FieldByName('priimek').AsString = '');
      cxGrid1DBTableView1priimek.Options.Focusing := cxGrid1DBTableView1priimek.Options.Editing;

    end
    else begin
      cxGrid1DBTableView1emso.Options.Editing := (dmOdjava.dsGostiTB.DataSet.FieldByName('emso').AsString = '') OR
                                                 (dmOdjava.dsGostiTB.DataSet.FieldByName('Vr_TB').AsString = '');
      cxGrid1DBTableView1emso.Options.Focusing := cxGrid1DBTableView1emso.Options.Editing;

      cxGrid1DBTableView1ime.Options.Editing := (dmOdjava.dsGostiTB.DataSet.FieldByName('ime').AsString = '') OR
                                                (dmOdjava.dsGostiTB.DataSet.FieldByName('Vr_TB').AsString = '');
      cxGrid1DBTableView1ime.Options.Focusing := cxGrid1DBTableView1ime.Options.Editing;

      cxGrid1DBTableView1priimek.Options.Editing := (dmOdjava.dsGostiTB.DataSet.FieldByName('priimek').AsString = '') OR
                                                    (dmOdjava.dsGostiTB.DataSet.FieldByName('Vr_TB').AsString = '');
      cxGrid1DBTableView1priimek.Options.Focusing := cxGrid1DBTableView1priimek.Options.Editing;
    end;

    cxGrid1DBTableView1znesek.Options.Editing := dmOdjava.dsGostiTB.DataSet.FieldByName('docnumber').AsString = '';
{TB21}
    cxGrid1DBTableView1znesek21.Options.Editing := dmOdjava.dsGostiTB.DataSet.FieldByName('docnumber21').AsString = '';

    btnDonator_vpisi.Enabled := dmOdjava.dsGostiTB.DataSet.FieldByName('IsDonor').AsBoolean = false;
    btnDonator_brisi.Enabled := dmOdjava.dsGostiTB.DataSet.FieldByName('IsDonor').AsBoolean = true;
  end;

end;

procedure TfrmPlacila.cxGrid1DBTableView1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_Escape : if dmOdjava.dsGostiTB.DataSet.State <> dsInsert then begin
                  Key := 0;
                  grdPlacila.SetFocus;
                end;
  end;
end;

procedure TfrmPlacila.ZapisiPlaciloTB(PrijavaID,
                                      P_ID,M_ID, IdNO : integer;
                                      emso, ime, priimek : string;
                                      Znesek : Double;
                                      Dat1,Dat2 : TDateTime;
                                      TipPlacila : Integer;
                                      DocNum : string);
var
  Pozicija : integer;
  Stavek, ZnesPlac_str : string;
begin
  with dmOdjava do begin
    Pozicija := NovaPozicija_plac(tblRacuni['RACUN_ID'],tblRacuni['RACUN_ZAP']);

//    if P_ID=0 then begin
//      P_ID := Pozicija;
//      dmOdjava.dsGostiTB.DataSet.Edit;
//      dmOdjava.dsGostiTB.DataSet.FieldByName('prijava_id').AsInteger := P_ID;
//      dmOdjava.dsGostiTB.DataSet.Post;
//    end;

    str(Znesek:13:2,ZnesPlac_str);

    if M_ID=0 then begin // master
      emso := '';
      ime := '';
      priimek := '';
    end;

    Stavek :=  'INSERT INTO RACUNI_PLACILA '+
               '( RACUN_ID, RACUN_ZAP, POZICIJA, '+
                 'TIP_PLACILO_ID, '+
                 'ZNESEK, NETO_ZNESEK, PROVIZIJA, '+
                 'STATUS, DATUM_PLAC, OBRAT_ID, OSEBA_ID, '+
                 'DEVIZNI_ZNESEK, DEVIZNI_NETO_ZNESEK, VALUTA_ID, TECAJ, '+
                 'REZERVACIJA_ID, '+
                 'STEVILKA, STR_MESTO, CMP_GOST_ID,LIKVIDATOR, '+
                 'TB_1, TB_2, TB_3, TB_D1, TB_D2, TB_DN_R, TB_DN_D ) '+
               'VALUES ('+IntToStr(tblRacuni['RACUN_ID'])+','+
                          IntToStr(tblRacuni['RACUN_ZAP'])+','+
                          IntToStr(Pozicija)+','+
                          IntToStr(TipPlacila)+','+
                          ZnesPlac_str+','+
                          ZnesPlac_str+','+
                          IntToStr(0)+','+
                          IntToStr(0)+','+
                          FormatSQLDateTime(Now)+','+
                          IntToStr(tblRacuni['OBRAT_ID'])+','+
                          IntToStr(TekocaOseba)+','+
                          ZnesPlac_str+','+
                          ZnesPlac_str+','+
                          IntToStr(VodilnaValuta_prm)+','+
                          IntToStr(1)+','+
                          IntToStr(-PrijavaID)+','+
                          #39+DocNum+#39+','+
                          IntToStr(IdNO)+','+
                          IntToStr(P_ID)+','+
                          IntToStr(M_ID)+','+
                          #39+emso+#39+','+
                          #39+ime+#39+','+
                          #39+priimek+#39+','+
                          FormatSQLDateTime(Dat1)+','+
                          FormatSQLDateTime(Dat2)+','+
                          #39+DocNum+#39+','+
                          'null)';

      dmSQL.Exec(Stavek, 'dbRecepc');

      tblRacuni['TIP_PLACILO_ID'] := 0;
  end;
end;

procedure TfrmPlacila.BtnTBOKClick(Sender: TObject);
var
  DocNumber : string;
  OK, obdelan : boolean;
  Bookmark_TB : TBookmark;
  PrijavaID : Integer;

  pemso, pime, ppriimek: string;
  pznesek: currency;
begin
  if MessageDlg(PrevedenTekst('Potrdi plaèila s turistiènimi boni?'), mtWarning,[mbYes,mbNo],0)=mrYes then begin

    OK := true;

    dmOdjava.dsGostiTB.DataSet.First;

    frmDelamPozor.PrikazOpozorilo('  Plaèilo s turistiènimi boni ','Delam...');

    while not dmOdjava.dsGostiTB.DataSet.EOF do begin

// zapis TB2020
      if (dmOdjava.dsGostiTB.DataSet.FieldByName('Znesek').AsFloat <> 0) AND (dmOdjava.dsGostiTB.DataSet.FieldByName('DocNumber').AsString='') then begin

        obdelan := false;
        PrijavaID := dmOdjava.dsGostiTB.DataSet.FieldByName('prijava_id').AsInteger;
        if dmOdjava.dsGostiTB.DataSet.FieldByName('master_id').AsInteger<>0 then begin

          PrijavaID := dmOdjava.dsGostiTB.DataSet.FieldByName('master_id').AsInteger;
          Bookmark_TB := dmOdjava.dsGostiTB.DataSet.Bookmark;
          pemso := dmOdjava.dsGostiTB.DataSet.FieldByName('emso').AsString;
          pime := dmOdjava.dsGostiTB.DataSet.FieldByName('ime').AsString;
          ppriimek := dmOdjava.dsGostiTB.DataSet.FieldByName('priimek').AsString;
          pznesek := dmOdjava.dsGostiTB.DataSet.FieldByName('Znesek').AsFloat;

          if dmOdjava.dsGostiTB.DataSet.Locate('prijava_id', dmOdjava.dsGostiTB.DataSet.FieldByName('master_id').AsInteger, []) then
            obdelan := RezervirajBonDonor(1,0, pemso, pime, ppriimek, pznesek, DocNumber);

          dmOdjava.dsGostiTB.DataSet.Bookmark := Bookmark_TB;
        end
        else
          obdelan := RezervirajBon(1,0, DocNumber);


        if obdelan then begin

          dmOdjava.dsGostiTB.DataSet.Edit;
          dmOdjava.dsGostiTB.DataSet.FieldByName('docnumber').AsString := DocNumber;
          dmOdjava.dsGostiTB.DataSet.Post;


          ZapisiPlaciloTB(PrijavaID,
                          dmOdjava.dsGostiTB.DataSet.FieldByName('prijava_id').AsInteger,
                          dmOdjava.dsGostiTB.DataSet.FieldByName('master_id').AsInteger,
                          dmOdjava.dsGostiTB.DataSet.FieldByName('IdNO').AsInteger,
                          dmOdjava.dsGostiTB.DataSet.FieldByName('emso').AsString,
                          dmOdjava.dsGostiTB.DataSet.FieldByName('ime').AsString,
                          dmOdjava.dsGostiTB.DataSet.FieldByName('priimek').AsString,
                          dmOdjava.dsGostiTB.DataSet.FieldByName('Znesek').AsFloat,
                          dmOdjava.dsGostiTB.DataSet.FieldByName('DatOd').AsDateTime,
                          dmOdjava.dsGostiTB.DataSet.FieldByName('DatDo').AsDateTime,
                          PlaciloTB_prm,
                          DocNumber);

          with dmOdjava do
            dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,Now,
                             'REZERVACIJA TB V RAÈUN    - R:'+
                             IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                             IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                             ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                             ' - '  +ImeGosta_1 +
                             ' - TB:' + DocNumber+'  '+
                             FormatFloat('###,###,##0.00',dmOdjava.dsGostiTB.DataSet.FieldByName('Znesek').AsFloat));

        end
        else
          OK := false;

      end;

// zapis TB2021
      if (dmOdjava.dsGostiTB.DataSet.FieldByName('Znesek21').AsFloat <> 0) AND (dmOdjava.dsGostiTB.DataSet.FieldByName('DocNumber21').AsString='') then begin

        obdelan := false;
        PrijavaID := dmOdjava.dsGostiTB.DataSet.FieldByName('prijava_id').AsInteger;
        if dmOdjava.dsGostiTB.DataSet.FieldByName('master_id').AsInteger<>0 then begin

          PrijavaID := dmOdjava.dsGostiTB.DataSet.FieldByName('master_id').AsInteger;
          Bookmark_TB := dmOdjava.dsGostiTB.DataSet.Bookmark;
          pemso := dmOdjava.dsGostiTB.DataSet.FieldByName('emso').AsString;
          pime := dmOdjava.dsGostiTB.DataSet.FieldByName('ime').AsString;
          ppriimek := dmOdjava.dsGostiTB.DataSet.FieldByName('priimek').AsString;
          pznesek := dmOdjava.dsGostiTB.DataSet.FieldByName('Znesek21').AsFloat;

          if dmOdjava.dsGostiTB.DataSet.Locate('prijava_id', dmOdjava.dsGostiTB.DataSet.FieldByName('master_id').AsInteger, []) then
//            obdelan := RezervirajBonDonor(0,PrijavaID, pemso, pime, ppriimek, pznesek, DocNumber);
            obdelan := tb_Bon21vse(2,1,PrijavaID, pemso, pime, ppriimek, pznesek, '', DocNumber);

          dmOdjava.dsGostiTB.DataSet.Bookmark := Bookmark_TB;
        end
        else
//          obdelan := RezervirajBon(0,PrijavaID, DocNumber);
          obdelan := tb_Bon21vse(2,1,PrijavaID, '', '', '', 0, '', DocNumber);


        if obdelan then begin

          dmOdjava.dsGostiTB.DataSet.Edit;
          dmOdjava.dsGostiTB.DataSet.FieldByName('docnumber21').AsString := DocNumber;
          dmOdjava.dsGostiTB.DataSet.Post;


          ZapisiPlaciloTB(PrijavaID,
                          dmOdjava.dsGostiTB.DataSet.FieldByName('prijava_id').AsInteger,
                          dmOdjava.dsGostiTB.DataSet.FieldByName('master_id').AsInteger,
                          dmOdjava.dsGostiTB.DataSet.FieldByName('IdNO').AsInteger,
                          dmOdjava.dsGostiTB.DataSet.FieldByName('emso').AsString,
                          dmOdjava.dsGostiTB.DataSet.FieldByName('ime').AsString,
                          dmOdjava.dsGostiTB.DataSet.FieldByName('priimek').AsString,
                          dmOdjava.dsGostiTB.DataSet.FieldByName('Znesek21').AsFloat,
                          dmOdjava.dsGostiTB.DataSet.FieldByName('DatOd').AsDateTime,
                          dmOdjava.dsGostiTB.DataSet.FieldByName('DatDo').AsDateTime,
                          PlaciloTB21_prm,
                          DocNumber);

          with dmOdjava do
            dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,Now,
                             'REZERVACIJA TB PRIJAVA    - P:'+
                             IntToStr(PrijavaID)+
                             ' - '+dmOdjava.dsGostiTB.DataSet.FieldByName('ime').AsString +' '+
                                   dmOdjava.dsGostiTB.DataSet.FieldByName('priimek').AsString +' '+
                             ' - TB21:' + DocNumber+'  '+
                             FormatFloat('###,###,##0.00',dmOdjava.dsGostiTB.DataSet.FieldByName('Znesek21').AsFloat));

        end
        else
          OK := false;

      end;


      dmOdjava.dsGostiTB.DataSet.Next;

    end;

    frmDelamPozor.Close;

    with dmOdjava do begin
      tblRacuni_plac.Close;
      tblRacuni_plac.paramByName('Rac').AsInteger:=tblRacuniRACUN_ID.AsInteger;
      tblRacuni_plac.paramByName('Zap').AsInteger:=tblRacuniRACUN_ZAP.AsInteger;
      tblRacuni_plac.Open;

      IzracunajSkupajPlacila;
      DolociZnesekSkupajRacuna;
    end;


    if OK then begin

      grdPlacila.SetFocus;
      dmOdjava.dsGostiTB.DataSet.Active := false;

      if (dmOdjava.tblRacuni['DOLG_RACUNA'] = 0) AND frmPlacila.Aktivna then
        frmPlacila.Close;             { racun je placan - izhod }

    end
    else
      cxGrid1.SetFocus;

  end;
end;


procedure TfrmPlacila.btnDonator_brisiClick(Sender: TObject);
begin
  if (dmOdjava.dsGostiTB.DataSet.FieldByName('IsDonor').AsBoolean = true) AND
     (dmOdjava.dsGostiTB.DataSet.FieldByName('docnumber').AsString = '') AND
     (dmOdjava.dsGostiTB.DataSet.FieldByName('docnumber21').AsString = '') then begin

    if Application.MessageBox(PChar(PrevedenTekst('Potrdi brisanje donatorja')), PChar(PrevedenTekst('Brisanje')),
                              MB_ICONINFORMATION+MB_YESNO) = IDYES then

    dmOdjava.dsGostiTB.DataSet.Delete;
  end;
end;

procedure TfrmPlacila.btnDonator_vpisiClick(Sender: TObject);
var
  Master : integer;
  Datum1,Datum2 : TdateTime;
  IdNO : Integer;
begin
  if dmOdjava.dsGostiTB.DataSet.FieldByName('IsDonor').AsBoolean = false then begin

    Master := dmOdjava.dsGostiTB.DataSet.FieldByName('prijava_id').AsInteger;
    IdNO   := dmOdjava.dsGostiTB.DataSet.FieldByName('IdNO').AsInteger;
    Datum1 := dmOdjava.dsGostiTB.DataSet.FieldByName('DatOd').AsDateTime;
    Datum2 := dmOdjava.dsGostiTB.DataSet.FieldByName('DatDo').AsDateTime;

    dmOdjava.dsGostiTB.DataSet.Append;  // .Insert;
    dmOdjava.dsGostiTB.DataSet.FieldByName('IdNO').AsInteger := IdNO;
    dmOdjava.dsGostiTB.DataSet.FieldByName('IsDonor').AsBoolean := true;
    dmOdjava.dsGostiTB.DataSet.FieldByName('master_id').AsInteger := Master;
    dmOdjava.dsGostiTB.DataSet.FieldByName('DatOd').AsDateTime := Datum1;
    dmOdjava.dsGostiTB.DataSet.FieldByName('DatDo').AsDateTime := Datum2;

    cxGrid1DBTableView1.Controller.FocusedColumnIndex := 0;

  end;
end;


function TfrmPlacila.RezervirajBon(ID,P_ID : Integer; var DocNumber : string) : boolean;
begin
  Result := true;

  Result := tb_RezervirajBon(ID,P_ID, DocNumber);

end;

function TfrmPlacila.RezervirajBonDonor(ID,P_ID : Integer; pemso, pime, ppriimek: string; pznesek: currency; var DocNumber : string) : boolean;
begin
  Result := true;

  PostaviDataSet_tblGosti;

  Result := tb_RezervirajDonorBon(ID,P_ID, pemso, pime, ppriimek, pznesek, DocNumber);

end;

procedure TfrmPlacila.sqlRez_KKCalcFields(DataSet: TDataSet);
begin
  if sqlRez_KK['PARTNER_ID'] <> NULL then
    sqlRez_KK['NazivPartner'] := NazivPartnerja(sqlRez_KK['PARTNER_ID']);


  if sqlRez_KK['TIP_PLACILO_ID'] <> NULL then begin
    dmSQL.Query('select TIP_PLACILO from PLACILO where TIP_PLACILO_ID='+IntToStr(sqlRez_KK['TIP_PLACILO_ID']), 'dbRecepc');
    if not dmSQL.Prazno then
      sqlRez_KK['NazivPlacila'] := dmSQL.SQL.FieldByName('TIP_PLACILO').AsString;
  end;

  if sqlRez_KKVRSTA_REZKK.AsInteger = 1 then
    sqlRez_KKVrsta_rezKK_opis.AsString := 'Dodatna'
  else
    sqlRez_KKVrsta_rezKK_opis.AsString := 'Nastanitev';
end;

//function TfrmPlacila.DepositBon(var DocNumber : string) : boolean;
//begin
//  Result := true;
//  DocNumber := '123456';
//
//  PostaviDataSet_tblGosti;
//
//  Result := tb_DepositBon(DocNumber);
//
//end;
//
//function TfrmPlacila.DepositBonDonor(pemso, pime, ppriimek: string; pznesek: currency; var DocNumber : string) : boolean;
//begin
//  Result := true;
//  DocNumber := '123456';
//
//  Result := tb_DepositDonorBon(pemso, pime, ppriimek, pznesek, DocNumber);
//
//end;

function TfrmPlacila.StornoTBon(Prijava_id, IdNO, TipPlacila : Integer; DocNumber: string): boolean;
var
  odgovorWS: ResponseType;

  function LocateGost : boolean;
  begin
    if TipPlacila = PlaciloTB_prm then
      result := dmOdjava.dsGostiTB.DataSet.Locate('prijava_id;docnumber',
                                                           VarArrayOf([Prijava_id,DocNumber]), [])
    else
      result := dmOdjava.dsGostiTB.DataSet.Locate('prijava_id;docnumber21',
                                                           VarArrayOf([Prijava_id,DocNumber]), []);
  end;

begin
  Result := true;

  PostaviDataSet_tblGosti;

  if TipPlacila = PlaciloTB_prm then
    tb_StornoBon(1,0, IntToStr(IdNO), DocNumber)
  else
    tb_StornoBon21(1,0, IntToStr(IdNO), DocNumber);


  if dmOdjava.dsGostiTB.DataSet.Active AND LocateGost then begin
//                                            dmOdjava.dsGostiTB.DataSet.Locate('prijava_id;docnumber',
//                                                           VarArrayOf([Prijava_id,DocNumber]), []) then begin

    dmOdjava.dsGostiTB.DataSet.Edit;

    odgovorWS:=uServiceProvider.ClientSvc.Service.HisTb21Balance(dmOdjava.TekocaOseba,
                                              IntToStr(dmOdjava.dsGostiTB.DataSet.FieldByName('IdNO').AsInteger),
                                              dmOdjava.dsGostiTB.DataSet.FieldByName('emso').AsString,
                                              dmOdjava.dsGostiTB.DataSet.FieldByName('ime').AsString,
                                              dmOdjava.dsGostiTB.DataSet.FieldByName('priimek').AsString,
                                              ''{rosref});
    if odgovorWS.fault='' then begin
      dmOdjava.dsGostiTB.DataSet.FieldByName('Vr_TB').AsCurrency := ToNumber(odgovorWS.data1);
      dmOdjava.dsGostiTB.DataSet.FieldByName('Vr_TB21').AsCurrency := ToNumber(odgovorWS.data2);
    end;


    if TipPlacila = PlaciloTB_prm then begin
      dmOdjava.dsGostiTB.DataSet.FieldByName('docnumber').AsString := '';
      dmOdjava.dsGostiTB.DataSet.FieldByName('Znesek').AsFloat := 0;
    end
    else begin
      dmOdjava.dsGostiTB.DataSet.FieldByName('docnumber21').AsString := '';
      dmOdjava.dsGostiTB.DataSet.FieldByName('Znesek21').AsFloat := 0;
    end;

    if (dmOdjava.dsGostiTB.DataSet.FieldByName('IsDonor').AsBoolean = true) AND
       (dmOdjava.dsGostiTB.DataSet.FieldByName('docnumber').AsString = '') AND
       (dmOdjava.dsGostiTB.DataSet.FieldByName('docnumber21').AsString = '') then
      dmOdjava.dsGostiTB.DataSet.FieldByName('prijava_id').AsInteger := 0;

    dmOdjava.dsGostiTB.DataSet.Post;
  end;

end;

procedure TfrmPlacila.DepositTB_InPosljiNaFurs(R_id,R_zap : integer);
var
  DocNumber1,DocNumber : string;
  pemso, pime, ppriimek: string;
  pznesek: currency;
  obdelan : boolean;

  function PodatkiGosta(P_id : integer) : boolean;
  begin

    sqlGost.Close;
    sqlGost.SQL.Text := 'select KG.IME, KG.PRI Priimek, G.EMSO '+
                         ' from KNJIGA_GOSTOV KG inner join GOST G on G.GOST_ID = KG.GOST_ID '+
                        ' where KG.PRIJAVA_ID = '+IntToStr(P_id)+
                        ' order by KG.KG_AI desc';
    sqlGost.Open;
    Result := not (sqlGost.Bof and sqlGost.Eof);

  end;


begin
  with dmOdjava do begin
    sqlAkontacija.Close;
    sqlAkontacija.SQL.Clear;
    sqlAkontacija.SQL.Add('select RACUNI_PLACILA.POZICIJA,RACUNI_PLACILA.TIP_PLACILO_ID, '+
                                ' RACUNI_PLACILA.STR_MESTO IdNO, RACUNI_PLACILA.CMP_GOST_ID PRIJAVA_ID, RACUNI_PLACILA.LIKVIDATOR MASTER_ID, '+
                                ' RACUNI_PLACILA.STEVILKA, RACUNI_PLACILA.ZNESEK, RACUNI_PLACILA.TB_1, RACUNI_PLACILA.TB_2, RACUNI_PLACILA.TB_3, '+
                                ' RACUNI_PLACILA.TB_D1 DatOd, RACUNI_PLACILA.TB_D2 DatDo, RACUNI_PLACILA.TB_DN_R '+
                           ' from RACUNI_PLACILA '+
                          ' where RACUNI_PLACILA.TIP_PLACILO_ID in ('+IntToStr(PlaciloTB_prm)+','+IntToStr(PlaciloTB21_prm)+')'+
                            ' and RACUN_ID='+IntToStr(R_id)+
                            ' and RACUN_ZAP='+IntToStr(R_zap));
    sqlAkontacija.Open;

    while not sqlAkontacija.EOF do begin
      if (sqlAkontacija.FieldByName('STEVILKA').AsString <> '') then begin
//        frmPlacila.PostaviDataSet_tblGosti;

        if sqlAkontacija.FieldByName('MASTER_ID').AsInteger<>0 then begin

          pemso := sqlAkontacija.FieldByName('TB_1').AsString;
          pime := sqlAkontacija.FieldByName('TB_2').AsString;
          ppriimek := sqlAkontacija.FieldByName('TB_3').AsString;
          pznesek := sqlAkontacija.FieldByName('ZNESEK').AsFloat;
          DocNumber1 := sqlAkontacija.FieldByName('STEVILKA').AsString;

          if PodatkiGosta(sqlAkontacija.FieldByName('MASTER_ID').AsInteger) then begin
//          if frmPlacila.dmOdjava.dsGostiTB.DataSet.Locate('prijava_id', sqlAkontacija.FieldByName('MASTER_ID').AsInteger, []) then

            if sqlAkontacija.FieldByName('TIP_PLACILO_ID').AsInteger = PlaciloTB_prm then
              obdelan := tb_DepositDonorBon(pemso, pime, ppriimek, pznesek, DocNumber1, DocNumber)
            else
              obdelan := tb_Bon21vse(3,1,sqlAkontacija.FieldByName('PRIJAVA_ID').AsInteger, pemso, pime, ppriimek, pznesek, DocNumber1, DocNumber);
          end;

        end
        else begin
          DocNumber1 := sqlAkontacija.FieldByName('STEVILKA').AsString;
          if PodatkiGosta(sqlAkontacija.FieldByName('PRIJAVA_ID').AsInteger) then begin
//          if frmPlacila.dmOdjava.dsGostiTB.DataSet.Locate('prijava_id', sqlAkontacija.FieldByName('PRIJAVA_ID').AsInteger, []) then

            if sqlAkontacija.FieldByName('TIP_PLACILO_ID').AsInteger = PlaciloTB_prm then
              obdelan := tb_DepositBon(DocNumber1,DocNumber)
            else
              obdelan := tb_Bon21vse(3,1,sqlAkontacija.FieldByName('PRIJAVA_ID').AsInteger, '', '', '', 0, DocNumber1, DocNumber);

//            obdelan := frmPlacila.DepositBon(DocNumber,DocNumber);
          end;
        end;

        if obdelan then begin
          dmSQL.Exec('update RACUNI_PLACILA set STEVILKA = '''+DocNumber+''''+
                                              ',TB_DN_D = '''+DocNumber+''''+
                   ' where RACUN_ID='+IntToStr(R_id)+
                     ' and RACUN_ZAP='+IntToStr(R_Zap)+
                     ' and POZICIJA='+IntToStr(sqlAkontacija['POZICIJA']), 'dbRecepc');

          dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                         'DEPOZIT TB RAÈUNA - R:'+
                         IntToStr(R_id)+'/'+
                         IntToStr(R_zap)+
                         ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                         ' - '  +ImeGosta_1 + ' - ' +
                         ' TB:'+ sqlAkontacija.FieldByName('STEVILKA').AsString +'  '+
                         FormatFloat('###,###,##0.00',sqlAkontacija.FieldByName('ZNESEK').Value));
        end
        else begin
          dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
                         'NAPAKA DEPOZIT TB RAÈUNA - R:'+
                         IntToStr(R_id)+'/'+
                         IntToStr(R_zap)+
                         ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                         ' - '  +ImeGosta_1 + ' - ' +
                         ' TB:'+ sqlAkontacija.FieldByName('STEVILKA').AsString +'  '+
                         FormatFloat('###,###,##0.00',sqlAkontacija.FieldByName('ZNESEK').Value));
        end;
      end;

      sqlAkontacija.Next;
    end;
    sqlAkontacija.Close;
  end;


end;


function TfrmPlacila.Validate_TB_OK : boolean;
var
  odgovorWS: ResponseType;

  function PodatkiGosta(P_id : integer) : boolean;
  begin

    sqlGost.Close;
    sqlGost.SQL.Text := 'select KG.IME, KG.PRI Priimek, G.EMSO '+
                         ' from KNJIGA_GOSTOV KG inner join GOST G on G.GOST_ID = KG.GOST_ID '+
                        ' where KG.PRIJAVA_ID = '+IntToStr(P_id)+
                        ' order by KG.KG_AI desc';
    sqlGost.Open;
    Result := not (sqlGost.Bof and sqlGost.Eof);

  end;

begin
  Result := true;

  dmSQL.Query('select POZICIJA, TIP_PLACILO_ID, STR_MESTO IdNO, CMP_GOST_ID PRIJAVA_ID '+
               ' from RACUNI_PLACILA '+
              ' where TIP_PLACILO_ID in ('+IntToStr(PlaciloTB_prm)+','+IntToStr(PlaciloTB21_prm)+')'+
                ' and coalesce(CMP_GOST_ID,0)<>0 '+
                ' and RACUN_ID='+IntToStr(dmOdjava.tblRacuniRACUN_ID.AsInteger) +
                ' and RACUN_ZAP='+IntToStr(dmOdjava.tblRacuniRACUN_ZAP.AsInteger), 'dbRecepc');
  if (not dmSQL.Prazno) then begin

    if PodatkiGosta(dmSQL.SQL.FieldByName('PRIJAVA_ID').AsInteger) then begin
      odgovorWS:=uServiceProvider.ClientSvc.Service.HisTb21Balance(dmOdjava.TekocaOseba,
                                                IntToStr(dmSQL.SQL.FieldByName('IdNO').AsInteger),
                                                frmPlacila.sqlGost.FieldByName('emso').AsString,
                                                frmPlacila.sqlGost.FieldByName('ime').AsString,
                                                frmPlacila.sqlGost.FieldByName('priimek').AsString,
                                                ''{rosref});
      if odgovorWS.fault<>'' then
        Result := false;
    end;

  end;
end;

end.

