unit FormSaldoSobe;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Db, Wwdatsrc, Wwquery, Grids, Wwdbigrd, Wwdbgrid, StdCtrls, ExtCtrls, 
  ComCtrls, Mask, DBCtrls, Buttons, checklst, wwdbedit, Wwdotdot, Wwdbcomb, 
  DBClient, wwclient, Menus, FireDAC.Stan.Intf, FireDAC.Stan.Option, 
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

type
  TfrmPodatkiSobe = class(TForm)
    pnlGlava: TPanel;
    Label1: TLabel;
    sqlGosti: TFDQuery;
    dsGosti: TwwDataSource;
    Panel1: TPanel;
    grdGosti: TwwDBGrid;
    Panel2: TPanel;
    btnPayTV: TSpeedButton;
    btnPodatGosta: TSpeedButton;
    Label2: TLabel;
    Panel5: TPanel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    prihodOd: TLabel;
    REZERVACIJA_ID: TDBEdit;
    POSTAVKA_ID: TDBEdit;
    SKUPINA_ID: TDBEdit;
    TIP_GOST_ID: TDBEdit;
    DAT_PRI: TDBEdit;
    DAT_ODH: TDBEdit;
    StatusBar1: TStatusBar;
    Panel3: TPanel;
    Panel4: TPanel;
    Panel6: TPanel;
    grdStoritve: TwwDBGrid;
    Panel7: TPanel;
    btnNovaStor: TSpeedButton;
    btnSpremStor: TSpeedButton;
    btnBrisanjeStor: TSpeedButton;
    SumSob: TLabel;
    Panel8: TPanel;
    Label3: TLabel;
    cbHotel: TCheckBox;
    cbDodatne: TCheckBox;
    Panel9: TPanel;
    Panel10: TPanel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    sqlGostiIMEGOSTA: TStringField;
    sqlGostiDRZAVA: TStringField;
    sqlGostiSKUPINA_ID: TFloatField;
    sqlGostiSKUPINA: TStringField;
    sqlGostiPRIHOD: TDateTimeField;
    sqlGostiODHOD: TDateTimeField;
    sqlGostiREZERVACIJA_ID: TFloatField;
    sqlGostiPOSTAVKA_ID: TFloatField;
    sqlGostiTIP_GOST_ID: TFloatField;
    sqlGostiNASLOV: TStringField;
    sqlGostiKRAJ: TStringField;
    sqlGostiROJEN: TStringField;
    sqlGostiOPOMBAPRIJ: TStringField;
    sqlGostiOPOMBAGOSTA: TStringField;
    sqlGostiPRIJAVA: TFloatField;
    sqlGostiGOST: TFloatField;
    DBEdit1: TDBEdit;
    DBEdit3: TDBEdit;
    sqlNeGosti: TFDQuery;
    sqlGostiSOBA: TFloatField;
    sqlGostiTIPGOSTA: TStringField;
    sqlGostiCNT: TFloatField;
    sqlGostiPRIJAVLJEN: TStringField;
    DBText1: TDBText;
    DBEdit4: TDBEdit;
    DBText2: TDBText;
    sqlDodStor: TFDQuery;
    sqlDodStorSTORITEV: TFloatField;
    sqlDodStorNAZIV: TStringField;
    sqlDodStorDATUM: TDateTimeField;
    sqlDodStorDatumDo: TStringField;
    sqlDodStorKolicina: TFloatField;
    sqlDodStorCena: TFloatField;
    sqlDodStorZnesek: TFloatField;
    sqlDodStorOZNAKA: TStringField;
    sqlDodStorOBRACUN: TStringField;
    sqlDodStorOblika_stor: TStringField;
    sqlDodStorAktivna: TStringField;
    sqlDodStorVRSTA: TStringField;
    sqlDodStorGastRac: TFloatField;
    sqlDodStorPlacilo: TStringField;
    sqlDodStorOBLIKA: TStringField;
    sqlDodStorKONEC: TDateTimeField;
    sqlDodStorNAC_OBR: TFloatField;
    sqlDodStorPREMESTITEV_ID: TFloatField;
    sqlDodStorOSEBA_ID: TFloatField;
    sqlDodStorPOGODBA_ID: TFloatField;
    sqlDodStorDAT_PLACILO: TDateTimeField;
    sqlDodStorRACUN_ZAP_PLACILO: TFloatField;
    sqlDodStorRACUN_ID_PLACILO: TFloatField;
    sqlDodStorVRSTA_STORITVE: TFloatField;
    sqlDodStorPRIJAVLJEN: TStringField;
    sqlDodStorCENA_SIT: TFloatField;
    sqlDodStorCENA_VLT: TFloatField;
    sqlDodStorVALUTA_ID: TFloatField;
    sqlDodStorKOLIKO: TFloatField;
    sqlDodStorSTATUS: TStringField;
    sqlDodStorOBLIKA_STORITVE: TFloatField;
    dsDodstor: TwwDataSource;
    BitBtn1: TBitBtn;
    sqlDodStorPRIJAVA_ID: TFloatField;
    cbVsiGosti: TCheckBox;
    Label7: TLabel;
    cbHotRac: TCheckBox;
    cbProstRac: TCheckBox;
    sqlDodStorImeGosta: TStringField;
    Label12: TLabel;
    cbImeGosta: TCheckBox;
    btnOdjava: TBitBtn;
    btnProsti: TBitBtn;
    btnPosamStor: TBitBtn;
    btnOdjavaModul: TBitBtn;
    sqlJaGosti: TFDQuery;
    sqlNeG_MsSQL: TFDQuery;
    btnDeljeni: TBitBtn;
    sqlGostiPlacilo: TStringField;
    Label13: TLabel;
    DBEdit5: TDBEdit;
    sqlGostiAvans: TStringField;
    Label14: TLabel;
    DBEdit6: TDBEdit;
    sqlGostiALI_ZASEDA_LEZ: TStringField;
    Label20: TLabel;
    ALI_ZASEDA_LEZ: TwwDBComboBox;
    sqlRacun: TFDQuery;
    sqlRacunRACUN_ID: TFloatField;
    sqlRacunDATUM_RACUNA: TDateTimeField;
    sqlRacunZNESEK_RACUNA: TFloatField;
    sqlRacunDOLG_RACUNA: TFloatField;
    sqlRacunVR_PROC_POPUST_1: TFloatField;
    sqlRacunVR_PROC_POPUST_2: TFloatField;
    sqlRacunVR_PROC_POPUST_3: TFloatField;
    sqlRacunVR_PROC_POPUST_4: TFloatField;
    sqlRacunZNESEK_POPUST_1: TFloatField;
    sqlRacunZNESEK_POPUST_2: TFloatField;
    sqlRacunZNESEK_POPUST_3: TFloatField;
    sqlRacunZNESEK_POPUST_4: TFloatField;
    sqlRacunHOTEL_PROST: TFloatField;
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
    Panel_H: TPanel;
    Label18: TLabel;
    Label15: TLabel;
    edKoristi_H: TEdit;
    Label16: TLabel;
    edPlaca_H: TEdit;
    Label17: TLabel;
    edDolg_H: TEdit;
    Panel_P: TPanel;
    Label19: TLabel;
    edKoristi_P: TEdit;
    edPlaca_P: TEdit;
    edDolg_P: TEdit;
    Label21: TLabel;
    Label22: TLabel;
    Label23: TLabel;
    sqlGostiVeza: TStringField;
    DBText3: TDBText;
    sqlJaG_MsSQL: TFDQuery;
    cdsStor_prikaz: TwwClientDataSet;
    sqlDodStorCENIK_AI: TFloatField;
    sqlLomljenCenik: TFDQuery;
    sqlLomljenCenikCENA: TFloatField;
    sqlLomljenCenikCENIK_AI: TFloatField;
    sqlLomljenCenikDAT_VELJ_OD: TDateTimeField;
    sqlLomljenCenikDAT_VELJ_DO: TDateTimeField;
    cdsStor_osnova: TwwClientDataSet;
    sqlDodStorPOPUST_ODS: TFloatField;
    btnVsebinaGosta: TSpeedButton;
    btnTelefon: TSpeedButton;
    btnPrenos: TSpeedButton;
    btnCNS: TSpeedButton;
    pnlBonus: TPanel;
    Label24: TLabel;
    edPosrednik: TEdit;
    Label25: TLabel;
    pnlDokument: TPanel;
    Label26: TLabel;
    edDokument: TEdit;
    cbPaketne: TCheckBox;
    sqlDodStorIZPIS_DANE: TFloatField;
    sqlDodStorOBRAT: TStringField;
    sqlDodStorNAZIV_OSEBJE: TStringField;
    cdsStor_prikazSTORITEV: TFloatField;
    cdsStor_prikazNAZIV: TStringField;
    cdsStor_prikazDATUM: TDateTimeField;
    cdsStor_prikazDatumDo: TStringField;
    cdsStor_prikazKolicina: TFloatField;
    cdsStor_prikazCena: TFloatField;
    cdsStor_prikazZnesek: TFloatField;
    cdsStor_prikazOZNAKA: TStringField;
    cdsStor_prikazOBRACUN: TStringField;
    cdsStor_prikazImeGosta: TStringField;
    cdsStor_prikazOblika_stor: TStringField;
    cdsStor_prikazAktivna: TStringField;
    cdsStor_prikazVRSTA: TStringField;
    cdsStor_prikazOBRAT: TStringField;
    cdsStor_prikazGastRac: TFloatField;
    cdsStor_prikazPlacilo: TStringField;
    cdsStor_prikazNAZIV_OSEBJE: TStringField;
    cdsStor_prikazOBLIKA: TStringField;
    cdsStor_prikazKONEC: TDateTimeField;
    cdsStor_prikazNAC_OBR: TFloatField;
    cdsStor_prikazPREMESTITEV_ID: TFloatField;
    cdsStor_prikazOSEBA_ID: TFloatField;
    cdsStor_prikazPOGODBA_ID: TFloatField;
    cdsStor_prikazDAT_PLACILO: TDateTimeField;
    cdsStor_prikazRACUN_ZAP_PLACILO: TFloatField;
    cdsStor_prikazRACUN_ID_PLACILO: TFloatField;
    cdsStor_prikazVRSTA_STORITVE: TFloatField;
    cdsStor_prikazPRIJAVLJEN: TStringField;
    cdsStor_prikazCENA_SIT: TFloatField;
    cdsStor_prikazCENA_VLT: TFloatField;
    cdsStor_prikazVALUTA_ID: TFloatField;
    cdsStor_prikazKOLIKO: TFloatField;
    cdsStor_prikazSTATUS: TStringField;
    cdsStor_prikazOBLIKA_STORITVE: TFloatField;
    cdsStor_prikazPRIJAVA_ID: TFloatField;
    cdsStor_prikazCENIK_AI: TFloatField;
    cdsStor_prikazPOPUST_ODS: TFloatField;
    cdsStor_prikazIZPIS_DANE: TFloatField;
    cdsStor_osnovaSTORITEV: TFloatField;
    cdsStor_osnovaNAZIV: TStringField;
    cdsStor_osnovaDATUM: TDateTimeField;
    cdsStor_osnovaDatumDo: TStringField;
    cdsStor_osnovaKolicina: TFloatField;
    cdsStor_osnovaCena: TFloatField;
    cdsStor_osnovaZnesek: TFloatField;
    cdsStor_osnovaOZNAKA: TStringField;
    cdsStor_osnovaOBRACUN: TStringField;
    cdsStor_osnovaImeGosta: TStringField;
    cdsStor_osnovaOblika_stor: TStringField;
    cdsStor_osnovaAktivna: TStringField;
    cdsStor_osnovaVRSTA: TStringField;
    cdsStor_osnovaOBRAT: TStringField;
    cdsStor_osnovaGastRac: TFloatField;
    cdsStor_osnovaPlacilo: TStringField;
    cdsStor_osnovaNAZIV_OSEBJE: TStringField;
    cdsStor_osnovaOBLIKA: TStringField;
    cdsStor_osnovaKONEC: TDateTimeField;
    cdsStor_osnovaNAC_OBR: TFloatField;
    cdsStor_osnovaPREMESTITEV_ID: TFloatField;
    cdsStor_osnovaOSEBA_ID: TFloatField;
    cdsStor_osnovaPOGODBA_ID: TFloatField;
    cdsStor_osnovaDAT_PLACILO: TDateTimeField;
    cdsStor_osnovaRACUN_ZAP_PLACILO: TFloatField;
    cdsStor_osnovaRACUN_ID_PLACILO: TFloatField;
    cdsStor_osnovaVRSTA_STORITVE: TFloatField;
    cdsStor_osnovaPRIJAVLJEN: TStringField;
    cdsStor_osnovaCENA_SIT: TFloatField;
    cdsStor_osnovaCENA_VLT: TFloatField;
    cdsStor_osnovaVALUTA_ID: TFloatField;
    cdsStor_osnovaKOLIKO: TFloatField;
    cdsStor_osnovaSTATUS: TStringField;
    cdsStor_osnovaOBLIKA_STORITVE: TFloatField;
    cdsStor_osnovaPRIJAVA_ID: TFloatField;
    cdsStor_osnovaCENIK_AI: TFloatField;
    cdsStor_osnovaPOPUST_ODS: TFloatField;
    cdsStor_osnovaIZPIS_DANE: TFloatField;
    SpeedButton1: TSpeedButton;
    sqlGostiFIKSNA_CENA: TStringField;
    sqlGostiTIP_PROGRAM_ID: TFloatField;
    sqlGostiTIPPROGRAMA: TStringField;
    Label27: TLabel;
    TIP_PROGRAM_ID: TDBEdit;
    DBEdit8: TDBEdit;
    sqlGostiPRIJ_ODJ: TStringField;
    Panel11: TPanel;
    edOpomba: TEdit;
    sqlDodStorCenik: TStringField;
    cdsStor_osnovaCenik: TStringField;
    cdsStor_prikazCenik: TStringField;
    sqlRacunOBRAT_ID: TFloatField;
    sqlDodStorRECEPTOR_ID: TFloatField;
    cdsStor_prikazRECEPTOR_ID: TFloatField;
    cdsStor_osnovaRECEPTOR_ID: TFloatField;
    Panel12: TPanel;
    btnTiskaj: TBitBtn;
    btnTiskajGosti: TBitBtn;
    btnRacuniSobe: TBitBtn;
    popRacuni: TPopupMenu;
    Recepcija1: TMenuItem;
    Gastronomija1: TMenuItem;
    GASTRONOMIJAPAKETI1: TMenuItem;
    SpeedButton2: TSpeedButton;
    Label36: TLabel;
    DBLookupComboBox1: TDBLookupComboBox;
    sqlGostiPLACILO_ID: TFloatField;
    DBText4: TDBText;
    sqlGostiNAZIV: TStringField;
    pnlOpomba: TPanel;
    Memo1: TMemo;
    Panel13: TPanel;
    SpeedButton3: TSpeedButton;
    sqlGostiCRM: TStringField;
    sqlGostiSTATUS: TStringField;
    sqlJaGostiCRM: TFDQuery;
    sqlNeGostiCRM: TFDQuery;
    pnlPZ: TPanel;
    lbl_R: TLabel;
    lbl_R_vr: TLabel;
    lbl_K: TLabel;
    lbl_K_vr: TLabel;
    Panel14: TPanel;
    SpeedButton5: TSpeedButton;
    SpeedButton4: TSpeedButton;
    Button1: TSpeedButton;
    btnZamenjajGosat: TSpeedButton;
    btnInfo: TBitBtn;
    sqlJaGosti_S: TFDQuery;
    sqlNeGosti_S: TFDQuery;
    sqlGostiTIP_OBROK_P: TStringField;
    sqlGostiTIP_OBROK_O: TStringField;
    TIP_OBROK_O: TwwDBComboBox;
    TIP_OBROK_P: TwwDBComboBox;
    pnlRez: TPanel;
    Panel15: TPanel;
    Label28: TLabel;
    lblRezOdDo: TLabel;
    Label29: TLabel;
    lblRezTP: TLabel;
    Label30: TLabel;
    lblRezSob: TLabel;
    Label31: TLabel;
    lblRezStor: TLabel;
    btnSpreminjanjeR: TSpeedButton;
    btnSpreminjanjeDolocila: TSpeedButton;
    Label32: TLabel;
    lblRezOseb: TLabel;
    sqlDodStorFIKSNA_CENA: TStringField;
    cdsStor_prikazFIKSNA_CENA: TStringField;
    cdsStor_osnovaFIKSNA_CENA: TStringField;
    procedure grdStoritveCalcCellColors(Sender: TObject; Field: TField;
      State: TGridDrawState; Highlight: Boolean; AFont: TFont;
      ABrush: TBrush);
    procedure sqlDodStorCalcFields(DataSet: TDataSet);
    procedure grdStoritveKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cbVsiGostiClick(Sender: TObject);
    procedure grdGostiRowChanged(Sender: TObject);
    procedure cbHotelClick(Sender: TObject);
    procedure cbDodatneClick(Sender: TObject);
    procedure cbHotRacClick(Sender: TObject);
    procedure cbProstRacClick(Sender: TObject);
    procedure cbImeGostaClick(Sender: TObject);
    procedure btnSpremStorClick(Sender: TObject);
    procedure btnOdjavaModulClick(Sender: TObject);
    procedure btnOdjavaClick(Sender: TObject);
    procedure btnPosamStorClick(Sender: TObject);
    procedure btnProstiClick(Sender: TObject);
    procedure grdGostiCalcCellColors(Sender: TObject; Field: TField;
      State: TGridDrawState; Highlight: Boolean; AFont: TFont;
      ABrush: TBrush);
    procedure FormCreate(Sender: TObject);
    procedure btnDeljeniClick(Sender: TObject);
    procedure sqlGostiCalcFields(DataSet: TDataSet);
    procedure cdsStor_prikazCalcFields(DataSet: TDataSet);
    procedure btnTiskajClick(Sender: TObject);
    procedure btnPodatGostaClick(Sender: TObject);
    procedure btnVsebinaGostaClick(Sender: TObject);
    procedure btnNovaStorClick(Sender: TObject);
    procedure btnBrisanjeStorClick(Sender: TObject);
    procedure btnTelefonClick(Sender: TObject);
    procedure btnPayTVClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure btnPrenosClick(Sender: TObject);
    procedure btnCNSClick(Sender: TObject);
    procedure edPosrednikKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edDokumentKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cbPaketneClick(Sender: TObject);
    procedure btnTiskajGostiClick(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
    procedure edOpombaExit(Sender: TObject);
    procedure btnRacuniSobeClick(Sender: TObject);
    procedure Recepcija1Click(Sender: TObject);
    procedure Gastronomija1Click(Sender: TObject);
    procedure GASTRONOMIJAPAKETI1Click(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure SpeedButton2Click(Sender: TObject);
    procedure dsGostiDataChange(Sender: TObject; Field: TField);
    procedure grdStoritveRowChanged(Sender: TObject);
    procedure btnZamenjajGosatClick(Sender: TObject);
    procedure SpeedButton3Click(Sender: TObject);
    procedure Memo1Enter(Sender: TObject);
    procedure Memo1Exit(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure SpeedButton4Click(Sender: TObject);
    procedure SpeedButton5Click(Sender: TObject);
    procedure btnInfoClick(Sender: TObject);
    procedure btnSpreminjanjeRClick(Sender: TObject);
    procedure btnSpreminjanjeDolocilaClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    JeIndividualni : boolean;
    Inicializacija,JeShow, AutoCalc,AutoCalcG : boolean;
    ObratId,SobaId : LongInt;
    RezID,DolID : integer;
    function PostaviGosteOK : boolean;
    procedure PrikaziBonusPosrednika;
    procedure PrikaziDokumentPlacila;
    procedure PostaviStoritve;
    procedure PostaviPrikazStoritve;
    procedure PostaviSaldo;
    function StatusObdelaveGostaOK(Prijava : LongInt) : boolean;
    procedure PrenosStoritve;
    procedure OznaciPayTV;
    procedure CheckRacuniSobe;
    procedure PrikaziRacuneSobe(ID : integer);
    procedure StornoOdjaveInPrenos;
    procedure SpremeniNacinObracunaDajatvam(P_Id : integer; D_od,D_do : TDateTime; novzapis:string);
  public
    { Public declarations }
    procedure PrikaziPodatkeSobe(Obrat,Soba : integer);
  end;

var
  frmPodatkiSobe: TfrmPodatkiSobe;

implementation

uses
  AppGlob, UnitKonvertSQL, Global_params, UnitListeREC, DataSQL, Globals, 
  DataTecaji, DataStor_Cenik, DialogGosti, DataGosti, DataPrijava, 
  DataPremestitve, DialogDodatneStoritve, DialogDodajStoritev, DataOdjava, 
  FormOdjava, FormQR_SaldoSobe, FormImpulziDS, FormPrenosNPL, DataKronologija, 
  FormMailToPayTV, FormCNS, DataPlacilaRez, FormPlacilaRez, 
  FormQR_StoritveGostov, FormSprememba, UnitPrevod, DataCheckPTT, StrFunc, 
  FormQR_Obrazec_Sava, FormQR_Obrazec_Morje, FormOpombeCrmGost, Rezervacije, 
  RecpGlob, DataRezervacije, FormZgodovinaGosta, DialogOpombe, DataOpombe;

{$R *.DFM}

function PrivilegijOK : boolean;
begin
  Result := true;

  if Prioriteta_prm then begin
    Result := false;

    if AppGlob.Privilegiji <> '' then
      Result := AppGlob.Privilegiji[1] = 'X'
  end;
end;

function PrivilegijXX_OK : boolean;
begin
  Result := true;

  if Prioriteta_prm then begin
    Result := false;

    if AppGlob.Privilegiji <> '' then
      Result := (AppGlob.Privilegiji[1] = 'X') AND (AppGlob.Privilegiji[2] = 'X');
  end;
end;

procedure TfrmPodatkiSobe.PrikaziPodatkeSobe(Obrat,Soba : integer);
begin
  ObratId := Obrat;
  SobaId := Soba;

  RezID := 0;
  DolID := 0;
  Inicializacija := true;
  JeShow := true;
  pnlOpomba.Visible := false;

  if btnPayTV.Visible AND CheckPyTVsoba_prm then
    btnPayTV.Enabled := dmCheckPTT.SobaPyTV_OK(SobaId,ObratId);

  pnlBonus.Visible := BonusSistem_prm;
  edPosrednik.Text := '';

  pnlDokument.Visible := false;
  edDokument.Text := '';

  SumSob.Caption := IntToStr(0);
  cbHotel.Checked := true;
  cbDodatne.Checked := true;
  cbHotRac.Checked := true;
  cbProstRac.Checked := true;
  cbVsiGosti.Checked := true;
  cbPaketne.Checked := Recepcija_prm <> 'CATEZ';
  cbPaketne.Enabled := PrivilegijOK;
  btnZamenjajGosat.Visible := Glob_ZamenjajGosta;

  Label25.Caption := '';
  grdGosti.Font.Color := clWindowText;

  cbImeGosta.Checked := false;
  cdsStor_prikazImeGosta.Visible := false;
  AutoCalcG := false;

  if PostaviGosteOK then begin
   { PostaviStoritve;
    Inicializacija := false;
    OznaciPayTV;
    PrikaziDokumentPlacila;

    CheckRacuniSobe; }

    ShowModal;
  end;
end;

procedure TfrmPodatkiSobe.FormShow(Sender: TObject);
begin
  PostaviStoritve;
  Inicializacija := false;
  OznaciPayTV;
  PrikaziDokumentPlacila;

  CheckRacuniSobe;
end;

procedure TfrmPodatkiSobe.PrikaziBonusPosrednika;
begin
  if BonusSistem_prm then begin
    TekocaPrijava:=sqlGostiPRIJAVA.AsInteger;

    dmSQL.Query('select PRIJAVA_POSREDNIK.GOST_ID, GOST.NAZIV '+
                 ' from PRIJAVA_POSREDNIK, GOST '+
                ' where PRIJAVA_POSREDNIK.GOST_ID = GOST.GOST_ID '+
                  ' and PRIJAVA_POSREDNIK.PRIJAVA_ID = '+IntToStr(TekocaPrijava), 'dbRecepc');

    if (not dmSQL.Prazno) then
      edPosrednik.Text := dmSQL.SQL.FieldByName('NAZIV').AsString;
  end;
end;

procedure TfrmPodatkiSobe.PrikaziDokumentPlacila;
var
  PlacS,PartS,ZnesS : string;
begin
  if not BonusSistem_prm then
    Exit;

  TekocaPrijava:=sqlGostiPRIJAVA.AsInteger;

  dmSQL.Query(KonvertSQL.Prevedi_SQL(
              'select PLACILO.TIP_PLACILO, RACUNI_PLACILA.PARTNER_ID, sum(RACUNI_PLACILA.DEVIZNI_ZNESEK) as ZNESEK, VALUTA.OZNAKA '+
              'from RACUNI_PLACILA,PLACILO,VALUTA '+
              'where RACUNI_PLACILA.TIP_PLACILO_ID=PLACILO.TIP_PLACILO_ID '+
               ' and RACUNI_PLACILA.VALUTA_ID=VALUTA.VALUTA_ID '+
               ' and RACUNI_PLACILA.RACUN_ID=0 '+
               ' and RACUNI_PLACILA.REZERVACIJA_ID='+IntToStr(-TekocaPrijava)+
              ' group by PLACILO.TIP_PLACILO,RACUNI_PLACILA.PARTNER_ID,VALUTA.OZNAKA'), 'dbRecepc');

  if not dmSQL.Prazno then begin
    PlacS := Trim(dmSQL.SQL.FieldByName('TIP_PLACILO').AsString);
    ZnesS := FormatFloat('###,###,##0.00',dmSQL.SQL.FieldByName('ZNESEK').AsFloat)+ ' ' +
             Trim(dmSQL.SQL.FieldByName('OZNAKA').AsString);

    if dmSQL.SQL.FieldByName('PARTNER_ID').AsInteger <> 0 then
      PartS := NazivPartnerja(dmSQL.SQL.FieldByName('PARTNER_ID').AsInteger);

    edDokument.Text := PlacS  + '  ' + PartS + '   ' + ZnesS;
  end;

  if BonusSistem_prm AND
     ( ((edDokument.Text <> '') AND (Trim(sqlGostiAvans.AsString)<>'')) OR
       (Trim(sqlGostiAvans.AsString)='') ) then
    pnlDokument.Visible := true;
end;

function TfrmPodatkiSobe.PostaviGosteOK : boolean;
var
  Gostov : Integer;
  OdjavljeniGosti : boolean;

  procedure SestejGoste;
  begin
    Gostov := 0;
    JeIndividualni := false;

    sqlGosti.DisableControls;
    sqlGosti.First;
    while not sqlGosti.EOF do begin

      Inc(Gostov);
      if not JeIndividualni then
        JeIndividualni := NacObracZaPrijavo(sqlGostiPRIJAVA.AsInteger) <> 1;

      if not OdjavljeniGosti then
        OdjavljeniGosti := sqlGostiPRIJ_ODJ.AsString='N';

      sqlGosti.Next;
    end;

    sqlGosti.First;
    sqlGosti.EnableControls;
    SumSob.Caption := IntToStr(Gostov);

    if ((Recepcija_prm='PALACE') OR SkrijHR_skup_prm) AND (not JeIndividualni) then
      cbHotRac.Checked := false
    else
      cbHotRac.Checked := true;

    PrikaziBonusPosrednika;
  end;

begin
  Result := true;
  AutoCalcG := false;
  OdjavljeniGosti := false;

  sqlGosti.Close;
  if SAVA_Tocka_prm then
    sqlGosti.SQL.Text := sqlJaGostiCRM.SQL.Text
  else if Soba_Gost_status_prm then
    sqlGosti.SQL.Text := sqlJaGosti_S.SQL.Text
  else
    sqlGosti.SQL.Text := sqlJaGosti.SQL.Text;
  sqlGosti.paramByName('Obrat').AsInteger:=ObratId;
  sqlGosti.paramByName('Soba').AsInteger:=SobaId;
  sqlGosti.Open;
  sqlGostiCRM.Visible := SAVA_Tocka_prm;
  sqlGostiSTATUS.Visible := SAVA_Tocka_prm OR Soba_Gost_status_prm;

  if not (sqlGosti.EOF AND sqlGosti.BOF) then begin

    SestejGoste;

  end
  else begin

    sqlGosti.Close;
    if SAVA_Tocka_prm then
      sqlGosti.SQL.Text := sqlNeGostiCRM.SQL.Text
    else if Soba_Gost_status_prm then
      sqlGosti.SQL.Text := sqlNeGosti_S.SQL.Text
    else
      sqlGosti.SQL.Text := sqlNeGosti.SQL.Text;
    sqlGosti.paramByName('Obrat').AsInteger:=ObratId;
    sqlGosti.paramByName('Soba').AsInteger:=SobaId;
    sqlGosti.paramByName('Danes').AsDateTime:=Date;
    sqlGosti.Open;
    if not (sqlGosti.EOF AND sqlGosti.BOF) then begin

      SestejGoste;

    end
    else
      Result := false;
  end;

  SpeedButton2.Visible := OdjavljeniGosti;
end;

procedure TfrmPodatkiSobe.PostaviStoritve;
var
  P_Id,i : LongInt;
  Stavek,StavekOsn,StavekTmp : string;
  NiPrvi : boolean;

  function CenikJeLomljen : boolean;
  var
    Pogodba,Obrat,Vrsta,Storitev : LongInt;
    OK : boolean;
    StavekC : string;
  begin
    Result := false;

//    if (sqlDodStorVRSTA_STORITVE.AsInteger in [3,4]) or
//       ((sqlDodStorVRSTA_STORITVE.AsInteger > 4) and
//        (sqlDodStorVRSTA_STORITVE.AsInteger <> Paketi) and
//        (sqlDodStorOBLIKA_STORITVE.asInteger=1)) then begin
//                                     !!! NAPAKA - Sestavljene DS, ki vsebujejo obroke --> napaèna cena;
//                                                  ostale trajajoèe dodatne storitve sploh ne najde, ker nimajo sestave

    if (sqlDodStorVRSTA_STORITVE.AsInteger = 3) then begin
// !!!!   if (sqlDodStorVRSTA_STORITVE.AsInteger in [3,4]) then begin

      dmSQL.Query('select POGODBA_ID,OBRAT_ID,VRSTA_STORITVE,STORITEV_ID from CENIK'+
                    ' where CENIK_AI='+IntToStr(sqlDodStorCENIK_AI.AsInteger), 'dbRecepc');

      if (not dmSQL.Prazno) AND
         (dmSQL.SQL.FieldByName('STORITEV_ID').AsInteger<>0) then begin

        Pogodba := dmSQL.SQL.FieldByName('POGODBA_ID').AsInteger;
        Obrat := dmSQL.SQL.FieldByName('OBRAT_ID').AsInteger;
        Vrsta := dmSQL.SQL.FieldByName('VRSTA_STORITVE').AsInteger;
        Storitev := dmSQL.SQL.FieldByName('STORITEV_ID').AsInteger;

        if MsSQL then
          StavekC :=
           'SELECT PRVA.CENA as CENA, PRVA.CENIK_AI, PRVA.DAT_VELJ_OD as DAT_VELJ_OD, '+
                  'MIN(ISNULL(DRUGA.DAT_VELJ_OD,'+FormatSQLDate(sqlDodStorDATUMDO.AsDateTime)+')) as DAT_VELJ_DO '+
           'FROM ( '+
           'select CENIK.CENIK_AI,'+FormatSQLDate(sqlDodStorDATUM.AsDateTime)+' as dat_velj_od,SUM(CENIK_SESTAV_VR.CENA) as CENA '+
           'from CENIK,CENIK_SEST,CENIK_SESTAV_VR '+
           'where CENIK_SEST.SES_CENIK_AI = CENIK_SESTAV_VR.SES_CENIK_AI '+
            ' and CENIK_SESTAV_VR.VALUTA_ID = '+IntToStr(sqlDodStorVALUTA_ID.AsInteger)+
            ' and CENIK_SEST.VRSTA_STORITVE < 5 '+
            ' and CENIK_SEST.CENIK_AI = CENIK.CENIK_AI '+
            ' and CENIK.POGODBA_ID = '+IntToStr(Pogodba)+
            ' and CENIK.OBRAT_ID = '+IntToStr(Obrat)+
            ' and CENIK.VRSTA_STORITVE = '+IntToStr(Vrsta)+
            ' and CENIK.STORITEV_ID = '+IntToStr(Storitev)+
            ' and CENIK.DAT_VELJ_OD = (select MAX(DAT_VELJ_OD) from CENIK '+
            '                          where DAT_VELJ_OD <= '+FormatSQLDate(sqlDodStorDATUM.AsDateTime)+
            '                          and OBRAT_ID = '+IntToStr(Obrat)+
            '                          and POGODBA_ID = '+IntToStr(Pogodba)+') '+
            ' group by CENIK.CENIK_AI '+
           'union '+
           'select CENIK.CENIK_AI,CENIK.DAT_VELJ_OD,SUM(CENIK_SESTAV_VR.CENA) as CENA '+
           'from CENIK,CENIK_SEST,CENIK_SESTAV_VR '+
           'where CENIK_SEST.SES_CENIK_AI = CENIK_SESTAV_VR.SES_CENIK_AI '+
            ' and CENIK_SESTAV_VR.VALUTA_ID = '+IntToStr(sqlDodStorVALUTA_ID.AsInteger)+
            ' and CENIK_SEST.VRSTA_STORITVE < 5 '+
            ' and CENIK_SEST.CENIK_AI = CENIK.CENIK_AI '+
            ' and CENIK.POGODBA_ID = '+IntToStr(Pogodba)+
            ' and CENIK.OBRAT_ID = '+IntToStr(Obrat)+
            ' and CENIK.VRSTA_STORITVE = '+IntToStr(Vrsta)+
            ' and CENIK.STORITEV_ID = '+IntToStr(Storitev)+
            ' and CENIK.DAT_VELJ_OD >= '+FormatSQLDate(sqlDodStorDATUM.AsDateTime)+
            ' and CENIK.DAT_VELJ_OD <  '+FormatSQLDate(sqlDodStorDATUMDO.AsDateTime)+
            ' group by CENIK.CENIK_AI,CENIK.DAT_VELJ_OD '+
           ') PRVA left outer join '+
           '( '+
           'select CENIK.CENIK_AI,CENIK.DAT_VELJ_OD,SUM(CENIK_SESTAV_VR.CENA) as CENA '+
           'from CENIK,CENIK_SEST,CENIK_SESTAV_VR '+
           'where CENIK_SEST.SES_CENIK_AI = CENIK_SESTAV_VR.SES_CENIK_AI '+
            ' and CENIK_SESTAV_VR.VALUTA_ID = '+IntToStr(sqlDodStorVALUTA_ID.AsInteger)+
            ' and CENIK_SEST.VRSTA_STORITVE < 5 '+
            ' and CENIK_SEST.CENIK_AI = CENIK.CENIK_AI '+
            ' and CENIK.POGODBA_ID = '+IntToStr(Pogodba)+
            ' and CENIK.OBRAT_ID = '+IntToStr(Obrat)+
            ' and CENIK.VRSTA_STORITVE = '+IntToStr(Vrsta)+
            ' and CENIK.STORITEV_ID = '+IntToStr(Storitev)+
            ' and CENIK.DAT_VELJ_OD >= '+FormatSQLDate(sqlDodStorDATUM.AsDateTime)+
            ' and CENIK.DAT_VELJ_OD <  '+FormatSQLDate(sqlDodStorDATUMDO.AsDateTime)+
            ' group by CENIK.CENIK_AI,CENIK.DAT_VELJ_OD '+
           ') DRUGA on DRUGA.DAT_VELJ_OD > PRVA.DAT_VELJ_OD '+
           'GROUP BY PRVA.DAT_VELJ_OD, PRVA.CENA, PRVA.CENIK_AI '+
           'ORDER BY PRVA.DAT_VELJ_OD '
        else
          StavekC :=
           'SELECT PRVA.CENA as CENA, PRVA.CENIK_AI, PRVA.DAT_VELJ_OD as DAT_VELJ_OD, '+
                  'MIN(NVL(DRUGA.DAT_VELJ_OD,'+FormatSQLDate(sqlDodStorDATUMDO.AsDateTime)+')) as DAT_VELJ_DO '+
           'FROM ( '+
           'select CENIK.CENIK_AI,'+FormatSQLDate(sqlDodStorDATUM.AsDateTime)+' as dat_velj_od,SUM(CENIK_SESTAV_VR.CENA) as CENA '+
           'from CENIK,CENIK_SEST,CENIK_SESTAV_VR '+
           'where CENIK_SEST.SES_CENIK_AI = CENIK_SESTAV_VR.SES_CENIK_AI '+
            ' and CENIK_SESTAV_VR.VALUTA_ID = '+IntToStr(sqlDodStorVALUTA_ID.AsInteger)+
            ' and CENIK_SEST.VRSTA_STORITVE < 5 '+
            ' and CENIK_SEST.CENIK_AI = CENIK.CENIK_AI '+
            ' and CENIK.POGODBA_ID = '+IntToStr(Pogodba)+
            ' and CENIK.OBRAT_ID = '+IntToStr(Obrat)+
            ' and CENIK.VRSTA_STORITVE = '+IntToStr(Vrsta)+
            ' and CENIK.STORITEV_ID = '+IntToStr(Storitev)+
            ' and CENIK.DAT_VELJ_OD = (select MAX(DAT_VELJ_OD) from CENIK '+
            '                          where DAT_VELJ_OD <= '+FormatSQLDate(sqlDodStorDATUM.AsDateTime)+
            '                          and OBRAT_ID = '+IntToStr(Obrat)+
            '                          and POGODBA_ID = '+IntToStr(Pogodba)+') '+
            ' group by CENIK.CENIK_AI '+
           'union '+
           'select CENIK.CENIK_AI,CENIK.DAT_VELJ_OD,SUM(CENIK_SESTAV_VR.CENA) as CENA '+
           'from CENIK,CENIK_SEST,CENIK_SESTAV_VR '+
           'where CENIK_SEST.SES_CENIK_AI = CENIK_SESTAV_VR.SES_CENIK_AI '+
            ' and CENIK_SESTAV_VR.VALUTA_ID = '+IntToStr(sqlDodStorVALUTA_ID.AsInteger)+
            ' and CENIK_SEST.VRSTA_STORITVE < 5 '+
            ' and CENIK_SEST.CENIK_AI = CENIK.CENIK_AI '+
            ' and CENIK.POGODBA_ID = '+IntToStr(Pogodba)+
            ' and CENIK.OBRAT_ID = '+IntToStr(Obrat)+
            ' and CENIK.VRSTA_STORITVE = '+IntToStr(Vrsta)+
            ' and CENIK.STORITEV_ID = '+IntToStr(Storitev)+
            ' and CENIK.DAT_VELJ_OD >= '+FormatSQLDate(sqlDodStorDATUM.AsDateTime)+
            ' and CENIK.DAT_VELJ_OD <  '+FormatSQLDate(sqlDodStorDATUMDO.AsDateTime)+
            ' group by CENIK.CENIK_AI,CENIK.DAT_VELJ_OD '+
           ') PRVA, '+
           '( '+
           'select CENIK.CENIK_AI,CENIK.DAT_VELJ_OD,SUM(CENIK_SESTAV_VR.CENA) as CENA '+
           'from CENIK,CENIK_SEST,CENIK_SESTAV_VR '+
           'where CENIK_SEST.SES_CENIK_AI = CENIK_SESTAV_VR.SES_CENIK_AI '+
            ' and CENIK_SESTAV_VR.VALUTA_ID = '+IntToStr(sqlDodStorVALUTA_ID.AsInteger)+
            ' and CENIK_SEST.VRSTA_STORITVE < 5 '+
            ' and CENIK_SEST.CENIK_AI = CENIK.CENIK_AI '+
            ' and CENIK.POGODBA_ID = '+IntToStr(Pogodba)+
            ' and CENIK.OBRAT_ID = '+IntToStr(Obrat)+
            ' and CENIK.VRSTA_STORITVE = '+IntToStr(Vrsta)+
            ' and CENIK.STORITEV_ID = '+IntToStr(Storitev)+
            ' and CENIK.DAT_VELJ_OD >= '+FormatSQLDate(sqlDodStorDATUM.AsDateTime)+
            ' and CENIK.DAT_VELJ_OD <  '+FormatSQLDate(sqlDodStorDATUMDO.AsDateTime)+
            ' group by CENIK.CENIK_AI,CENIK.DAT_VELJ_OD '+
           ') DRUGA '+
           'WHERE DRUGA.DAT_VELJ_OD(+) > PRVA.DAT_VELJ_OD '+
           'GROUP BY PRVA.DAT_VELJ_OD, PRVA.CENA, PRVA.CENIK_AI '+
           'ORDER BY PRVA.DAT_VELJ_OD ';

        sqlLomljenCenik.Close;
        sqlLomljenCenik.SQL.Clear;
        sqlLomljenCenik.SQL.add(StavekC); {KonvertSQL.Prevedi_SQL(StavekC));}
         {sqlLomljenCenik.paramByName('Pog').AsInteger:=Pogodba;
          sqlLomljenCenik.paramByName('Obrat').AsInteger:=Obrat;
          sqlLomljenCenik.paramByName('Vrsta').AsInteger:=Vrsta;
          sqlLomljenCenik.paramByName('Stor').AsInteger:=Storitev;
          sqlLomljenCenik.paramByName('Val').AsInteger:=sqlDodStorVALUTA_ID.AsInteger;
          sqlLomljenCenik.paramByName('Dat_Od').AsDateTime:=sqlDodStorDATUM.AsDateTime;
          sqlLomljenCenik.paramByName('Dat_Do').AsDateTime:=sqlDodStorDatumDo.AsDateTime;}
        sqlLomljenCenik.Open;

        OK := false;
        while (not sqlLomljenCenik.Eof) AND (not OK) do begin

          OK := (sqlLomljenCenikCENIK_AI.AsInteger <> sqlDodStorCENIK_AI.AsInteger) AND
                (sqlLomljenCenikCENA.AsFloat <> sqlDodStorCena.AsFloat) AND
                (sqlLomljenCenikCENA.AsFloat <> 0);

          if not OK then
            sqlLomljenCenik.Next;
        end;

        Result := OK;
      end;
    end;
  end;

  procedure ObdelajStoritevLomljenegaCenika;
  var
    i : integer;
    Cena,Cena_Daj : Double;
  begin
    sqlLomljenCenik.First;

    while not sqlLomljenCenik.Eof do begin

      cdsStor_osnova.insert;
      for i:=0 to cdsStor_osnova.fieldcount-1 do
        cdsStor_osnova.fields[i] := sqlDodStor.fields[i];

      cdsStor_osnovaCENIK_AI.AsInteger := sqlLomljenCenikCENIK_AI.AsInteger;

      if (cdsStor_osnovaVRSTA_STORITVE.AsInteger = Bivanje) AND
         (cdsStor_osnovaPOPUST_ODS.AsFloat <> 0)  then begin
        Cena_Daj := OsnovnaCenaDajatevIzBivanja(cdsStor_osnovaCENIK_AI.AsInteger,cdsStor_osnovaVALUTA_ID.AsInteger);

        Cena := sqlLomljenCenikCENA.AsFloat -((sqlLomljenCenikCENA.AsFloat-Cena_Daj)*cdsStor_osnovaPOPUST_ODS.AsFloat/100);

        if cdsStor_osnovaVALUTA_ID.AsInteger = VodilnaValuta_prm then
          cdsStor_osnovaCENA_SIT.AsFloat := Cena
        else
          cdsStor_osnovaCENA_VLT.AsFloat := Cena;
      end
      else begin
        if cdsStor_osnovaVALUTA_ID.AsInteger = VodilnaValuta_prm then
          cdsStor_osnovaCENA_SIT.AsFloat := sqlLomljenCenikCENA.AsFloat
        else
          cdsStor_osnovaCENA_VLT.AsFloat := sqlLomljenCenikCENA.AsFloat;
      end;

      cdsStor_osnovaDATUM.AsDateTime := sqlLomljenCenikDAT_VELJ_OD.AsDateTime;
      cdsStor_osnovaKONEC.AsDateTime := sqlLomljenCenikDAT_VELJ_DO.AsDateTime;

      cdsStor_osnova.post;

      sqlLomljenCenik.Next;
    end;
  end;

begin
  if MsSQL then
    StavekOsn :=
      'select P.VRSTA_STORITVE, P.STORITEV, P.NAZIV,'+#13+
      '       P.PRIJAVLJEN, P.KOLIKO,'+#13+
      '       P.CENA_SIT,P.CENA_VLT,P.VALUTA_ID,P.OZNAKA,'+#13+
      '       P.DATUM, P.VRSTA,'+#13+
      '       P.OBRACUN,'+#13+
      '       P.OBLIKA,'+#13+
      '       P.NAC_OBR,P.OBLIKA_STORITVE,P.KONEC,'+#13+
      '       P.PREMESTITEV_ID, P.PRIJAVA_ID, P.CENIK_AI, P.POPUST_ODS,'+#13+
      '       P.OSEBA_ID,P.RECEPTOR_ID,P.POGODBA_ID,P.STATUS , P.IZPIS_DANE,'+#13+
      '       P.DAT_PLACILO,P.RACUN_ID_PLACILO,P.RACUN_ZAP_PLACILO,'+#13+
      '       P.OBRAT, P.NAZIV_OSEBJE, P_FIX_C as FIKSNA_CENA '+#13+
      ' from ('+#13+
              'select PREMESTITEV.VRSTA_STORITVE, PREMESTITEV.STORITEV_ID STORITEV, STORITEV.NAZIV NAZIV,'+#13+
                     'PREMESTITEV.PRIJAVLJEN, PREMESTITEV.KOLICINA KOLIKO, '+#13+
                     'PREMESTITEV.CENA_SIT,PREMESTITEV.CENA_VLT,PREMESTITEV.VALUTA_ID,VALUTA.OZNAKA,'+#13+
                     'PREMESTITEV.DAT_ZAC DATUM, VRSTA_STORITVE.NAZIV VRSTA,'+#13+
                     'CASE PREMESTITEV.NAC_OBR_STORITEV WHEN ''0'' THEN '''+Hotelski_rac_str+''' WHEN ''1'' THEN '''+Prosti_rac_str+''' ELSE ''---'' END OBRACUN, '+#13+
                     'CASE ISNULL(PREMESTITEV.OBLIKA_STORITVE,0) WHEN 0 THEN '''+Stor_kolic_str+''' WHEN 1 THEN '''+Stor_traja_str+''' ELSE ''---'' END OBLIKA, '+#13+
                     'PREMESTITEV.NAC_OBR_STORITEV NAC_OBR,PREMESTITEV.OBLIKA_STORITVE,PREMESTITEV.DAT_KON KONEC, '+#13+
                     'PREMESTITEV.PREMESTITEV_ID, PREMESTITEV.PRIJAVA_ID, PREMESTITEV.CENIK_AI, PREMESTITEV.POPUST_ODS, '+#13+
                     'PREMESTITEV.OSEBA_ID,PREMESTITEV.RECEPTOR_ID,PREMESTITEV.POGODBA_ID,PREMESTITEV.STATUS, PREMESTITEV.IZPIS_DANE,'+#13+
                     'PREMESTITEV.DAT_PLACILO,PREMESTITEV.RACUN_ID_PLACILO,PREMESTITEV.RACUN_ZAP_PLACILO, '+#13+
                     'STR_MESTO.NAZIV OBRAT, OSEBJE.NAZIV NAZIV_OSEBJE '+#13+
              'from VALUTA, PREMESTITEV '+#13+
                            'LEFT OUTER JOIN VRSTA_STORITVE ON PREMESTITEV.VRSTA_STORITVE=VRSTA_STORITVE.VRSTA_STORITVE '+#13+
                            'LEFT OUTER JOIN STORITEV ON (PREMESTITEV.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE AND PREMESTITEV.STORITEV_ID=STORITEV.STORITEV_ID) '+#13+
                            'LEFT OUTER JOIN STR_MESTO ON PREMESTITEV.OSEBA_ID=STR_MESTO.STR_MESTO_ID '+#13+
                            'LEFT OUTER JOIN OSEBJE ON PREMESTITEV.RECEPTOR_ID=OSEBJE.OSEBA_ID '+#13+
              'where PREMESTITEV.VALUTA_ID = VALUTA.VALUTA_ID'+#13+
             ' ) P'+#13
  else
    StavekOsn :=
      'select P.VRSTA_STORITVE, P.STORITEV, P.NAZIV,'+#13+
      '       P.PRIJAVLJEN, P.KOLIKO,'+#13+
      '       P.CENA_SIT,P.CENA_VLT,P.VALUTA_ID,P.OZNAKA,'+#13+
      '       P.DATUM, P.VRSTA,'+#13+
      '       cast(P.OBRACUN as varchar(14)) as OBRACUN,'+#13+
      '       cast(P.OBLIKA as varchar(10)) as OBLIKA,'+#13+
//      '       P.OBRACUN,'+#13+
//      '       P.OBLIKA,'+#13+
      '       P.NAC_OBR,P.OBLIKA_STORITVE,P.KONEC,'+#13+
      '       P.PREMESTITEV_ID, P.PRIJAVA_ID, P.CENIK_AI, P.POPUST_ODS,'+#13+
      '       P.OSEBA_ID,P.RECEPTOR_ID,P.POGODBA_ID,P.STATUS , P.IZPIS_DANE,'+#13+
      '       P.DAT_PLACILO,P.RACUN_ID_PLACILO,P.RACUN_ZAP_PLACILO,'+#13+
      '       P.OBRAT, P.NAZIV_OSEBJE, P_FIX_C as FIKSNA_CENA '+#13+
      ' from ('+#13+
              'select PREMESTITEV.VRSTA_STORITVE, PREMESTITEV.STORITEV_ID STORITEV, STORITEV.NAZIV NAZIV,'+#13+
              'PREMESTITEV.PRIJAVLJEN, PREMESTITEV.KOLICINA KOLIKO, '+#13+
              'PREMESTITEV.CENA_SIT,PREMESTITEV.CENA_VLT,PREMESTITEV.VALUTA_ID,VALUTA.OZNAKA,'+#13+
              'PREMESTITEV.DAT_ZAC DATUM, VRSTA_STORITVE.NAZIV VRSTA,'+#13+
              'decode(PREMESTITEV.NAC_OBR_STORITEV,''0'','''+Hotelski_rac_str+''',''1'','''+Prosti_rac_str+''',''---'') OBRACUN, '+#13+
              'decode(nvl(PREMESTITEV.OBLIKA_STORITVE,0),0,'''+Stor_kolic_str+''',1,'''+Stor_traja_str+''',''---'') OBLIKA, '+#13+
              'PREMESTITEV.NAC_OBR_STORITEV NAC_OBR,PREMESTITEV.OBLIKA_STORITVE,PREMESTITEV.DAT_KON KONEC, '+#13+
              'PREMESTITEV.PREMESTITEV_ID, PREMESTITEV.PRIJAVA_ID, PREMESTITEV.CENIK_AI, PREMESTITEV.POPUST_ODS, '+#13+
              'PREMESTITEV.OSEBA_ID,PREMESTITEV.RECEPTOR_ID,PREMESTITEV.POGODBA_ID,PREMESTITEV.STATUS, PREMESTITEV.IZPIS_DANE,'+#13+
              'PREMESTITEV.DAT_PLACILO,PREMESTITEV.RACUN_ID_PLACILO,PREMESTITEV.RACUN_ZAP_PLACILO, '+#13+
              'STR_MESTO.NAZIV OBRAT, OSEBJE.NAZIV NAZIV_OSEBJE '+#13+
              'from PREMESTITEV, VALUTA, VRSTA_STORITVE, STORITEV, STR_MESTO, OSEBJE '+#13+
              'where PREMESTITEV.VALUTA_ID = VALUTA.VALUTA_ID'+#13+
              ' and PREMESTITEV.VRSTA_STORITVE=VRSTA_STORITVE.VRSTA_STORITVE(+)'+#13+
              ' and PREMESTITEV.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE(+)'+#13+
              ' and PREMESTITEV.STORITEV_ID=STORITEV.STORITEV_ID(+)'+#13+
              ' and PREMESTITEV.OSEBA_ID=STR_MESTO.STR_MESTO_ID(+)'+#13+
              ' and PREMESTITEV.RECEPTOR_ID=OSEBJE.OSEBA_ID(+)'+#13+
              ' and PREMESTITEV.IZPIS_DANE<>1'+#13+
            ' union '+#13+
              'select PREMESTITEV.VRSTA_STORITVE, PREMESTITEV.STORITEV_ID STORITEV, STORITEV.NAZIV NAZIV,'+#13+
              'PREMESTITEV.PRIJAVLJEN, sum(PREMESTITEV.KOLICINA) KOLIKO, '+#13+
              'PREMESTITEV.CENA_SIT,PREMESTITEV.CENA_VLT,PREMESTITEV.VALUTA_ID,VALUTA.OZNAKA,'+#13+
              'min(PREMESTITEV.DAT_ZAC) DATUM, VRSTA_STORITVE.NAZIV VRSTA,'+#13+
              'decode(PREMESTITEV.NAC_OBR_STORITEV,''0'','''+Hotelski_rac_str+''',''1'','''+Prosti_rac_str+''',''---'') OBRACUN, '+#13+
              'decode(nvl(PREMESTITEV.OBLIKA_STORITVE,0),0,'''+Stor_kolic_str+''',1,'''+Stor_traja_str+''',''---'') OBLIKA, '+#13+
              'PREMESTITEV.NAC_OBR_STORITEV NAC_OBR,PREMESTITEV.OBLIKA_STORITVE,max(PREMESTITEV.DAT_ZAC) KONEC, '+#13+
              'min(PREMESTITEV.PREMESTITEV_ID) PREMESTITEV_ID, PREMESTITEV.PRIJAVA_ID, PREMESTITEV.CENIK_AI, PREMESTITEV.POPUST_ODS, '+#13+
              'PREMESTITEV.OSEBA_ID,PREMESTITEV.RECEPTOR_ID,PREMESTITEV.POGODBA_ID,PREMESTITEV.STATUS, PREMESTITEV.IZPIS_DANE,'+#13+
              'PREMESTITEV.DAT_PLACILO,PREMESTITEV.RACUN_ID_PLACILO,PREMESTITEV.RACUN_ZAP_PLACILO, '+#13+
              'STR_MESTO.NAZIV OBRAT, OSEBJE.NAZIV NAZIV_OSEBJE '+#13+
              'from PREMESTITEV, VALUTA, VRSTA_STORITVE, STORITEV, STR_MESTO, OSEBJE '+#13+
              'where PREMESTITEV.VALUTA_ID = VALUTA.VALUTA_ID'+#13+
              ' and PREMESTITEV.VRSTA_STORITVE=VRSTA_STORITVE.VRSTA_STORITVE(+)'+#13+
              ' and PREMESTITEV.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE(+)'+#13+
              ' and PREMESTITEV.STORITEV_ID=STORITEV.STORITEV_ID(+)'+#13+
              ' and PREMESTITEV.OSEBA_ID=STR_MESTO.STR_MESTO_ID(+)'+#13+
              ' and PREMESTITEV.RECEPTOR_ID=OSEBJE.OSEBA_ID(+)'+#13+
              ' and PREMESTITEV.IZPIS_DANE=1'+#13+
              ' group by PREMESTITEV.VRSTA_STORITVE, PREMESTITEV.STORITEV_ID, STORITEV.NAZIV,'+#13+
              '       PREMESTITEV.PRIJAVLJEN,'+#13+
              '       PREMESTITEV.CENA_SIT,PREMESTITEV.CENA_VLT,PREMESTITEV.VALUTA_ID,VALUTA.OZNAKA,'+#13+
              '       VRSTA_STORITVE.NAZIV,'+#13+
              '       decode(PREMESTITEV.NAC_OBR_STORITEV,''0'','''+Hotelski_rac_str+''',''1'','''+Prosti_rac_str+''',''---''), '+#13+
              '       decode(nvl(PREMESTITEV.OBLIKA_STORITVE,0),0,'''+Stor_kolic_str+''',1,'''+Stor_traja_str+''',''---''), '+#13+
              '       PREMESTITEV.NAC_OBR_STORITEV,PREMESTITEV.OBLIKA_STORITVE,'+#13+
              '       PREMESTITEV.PRIJAVA_ID, PREMESTITEV.CENIK_AI, PREMESTITEV.POPUST_ODS,'+#13+
              '       PREMESTITEV.OSEBA_ID,PREMESTITEV.RECEPTOR_ID,PREMESTITEV.POGODBA_ID,PREMESTITEV.STATUS , PREMESTITEV.IZPIS_DANE,'+#13+
              '       PREMESTITEV.DAT_PLACILO,PREMESTITEV.RACUN_ID_PLACILO,PREMESTITEV.RACUN_ZAP_PLACILO,'+#13+
              '      STR_MESTO.NAZIV, OSEBJE.NAZIV'+#13+
             ' ) P'+#13;


  Stavek := '';

  P_Id := sqlGostiPRIJAVA.AsInteger;
  sqlGosti.DisableControls;

  sqlGosti.First;
  NiPrvi := false;
  while not sqlGosti.EOF do begin

    if NiPrvi then
      Stavek := Stavek + ' union all '
    else
      NiPrvi := true;

    StavekTmp := StavekOsn;
    StavekTmp := Replace(StavekTmp, 'P_FIX_C', ''''+sqlGostiFIKSNA_CENA.AsString+'''', False);

    Stavek := Stavek  + StavekTmp + ' where P.PRIJAVA_ID = ' + IntToStr(sqlGostiPRIJAVA.AsInteger);

    if (sqlGostiPRIJ_ODJ.AsString='N') then
      Stavek := Stavek  +  ' and not((P.VRSTA_STORITVE>=4) and (P.RACUN_ID_PLACILO is not null))';


    sqlGosti.Next;
  end;

  sqlGosti.Locate('PRIJAVA',P_Id,[]);
  sqlGosti.EnableControls;

  if MsSQL then
    Stavek := 'select * from ('+ Stavek + ') A order by VRSTA_STORITVE,STORITEV,PREMESTITEV_ID'
  else if Recepcija_prm='HIT' then
    Stavek := Stavek + ' order by VRSTA_STORITVE,STORITEV,DAT_PLACILO,DATUM,PRIJAVA_ID,PREMESTITEV_ID'
  else
    Stavek := Stavek + ' order by VRSTA_STORITVE,DATUM,STORITEV,PRIJAVA_ID,PREMESTITEV_ID';




(*
            'select PREMESTITEV.VRSTA_STORITVE, PREMESTITEV.STORITEV_ID STORITEV, STORITEV.NAZIV NAZIV,'+#13+
            'PREMESTITEV.PRIJAVLJEN, PREMESTITEV.KOLICINA KOLIKO, '+#13+
            'PREMESTITEV.CENA_SIT,PREMESTITEV.CENA_VLT,PREMESTITEV.VALUTA_ID,VALUTA.OZNAKA,'+#13+
            'PREMESTITEV.DAT_ZAC DATUM, VRSTA_STORITVE.NAZIV VRSTA,'+#13+
            'decode(PREMESTITEV.NAC_OBR_STORITEV,''0'',''Hotelski raèun'',''1'','''+Prosti_rac_str+''',''---'') OBRACUN, '+#13+
            'decode(nvl(PREMESTITEV.OBLIKA_STORITVE,0),0,'''+Stor_kolic_str+''',1,'''+Stor_traja_str+''',''---'') OBLIKA, '+#13+
            'PREMESTITEV.NAC_OBR_STORITEV NAC_OBR,PREMESTITEV.OBLIKA_STORITVE,PREMESTITEV.DAT_KON KONEC, '+#13+
            'PREMESTITEV.PREMESTITEV_ID, PREMESTITEV.PRIJAVA_ID, PREMESTITEV.CENIK_AI, PREMESTITEV.POPUST_ODS, '+#13+
            'PREMESTITEV.OSEBA_ID,PREMESTITEV.POGODBA_ID,PREMESTITEV.STATUS, PREMESTITEV.IZPIS_DANE,'+#13+
            'PREMESTITEV.DAT_PLACILO,PREMESTITEV.RACUN_ID_PLACILO,PREMESTITEV.RACUN_ZAP_PLACILO, '+#13+
            'STR_MESTO.NAZIV OBRAT, OSEBJE.NAZIV NAZIV_OSEBJE '+#13+
            'from PREMESTITEV, VALUTA, VRSTA_STORITVE, STORITEV, STR_MESTO, OSEBJE '+#13+
            'where PREMESTITEV.VALUTA_ID = VALUTA.VALUTA_ID'+#13+
            ' and PREMESTITEV.VRSTA_STORITVE=VRSTA_STORITVE.VRSTA_STORITVE(+)'+#13+
            ' and PREMESTITEV.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE(+)'+#13+
            ' and PREMESTITEV.STORITEV_ID=STORITEV.STORITEV_ID(+)'+#13+
            ' and PREMESTITEV.OSEBA_ID=STR_MESTO.STR_MESTO_ID(+)'+#13+
            ' and PREMESTITEV.RECEPTOR_ID=OSEBJE.OSEBA_ID(+)'+#13;


  Stavek := '';

  P_Id := sqlGostiPRIJAVA.AsInteger;
  sqlGosti.DisableControls;

  sqlGosti.First;
  NiPrvi := false;
  while not sqlGosti.EOF do begin

    if NiPrvi then
      Stavek := Stavek + ' union all '
    else
      NiPrvi := true;

    Stavek := Stavek  + StavekOsn + ' and PREMESTITEV.PRIJAVA_ID = ' + IntToStr(sqlGostiPRIJAVA.AsInteger);

    if (sqlGostiPRIJ_ODJ.AsString='N') then
      Stavek := Stavek  +  ' and not((PREMESTITEV.VRSTA_STORITVE>=4) and (PREMESTITEV.RACUN_ID_PLACILO is not null))';


    sqlGosti.Next;
  end;

  sqlGosti.EnableControls;
  sqlGosti.Locate('PRIJAVA',P_Id,[]);

  if MsSQL then
    Stavek := 'select * from ('+ Stavek + ') A order by VRSTA_STORITVE,STORITEV,PREMESTITEV_ID'
  else
    Stavek := Stavek + ' order by VRSTA_STORITVE,DATUM,STORITEV,PRIJAVA_ID,PREMESTITEV_ID';

*)

(*{  if cbHotel.Checked AND (not cbDodatne.Checked) then
    Stavek := Stavek + ' and PREMESTITEV.VRSTA_STORITVE<=4'+#13
  else if (not cbHotel.Checked) AND cbDodatne.Checked then
    Stavek := Stavek + ' and PREMESTITEV.VRSTA_STORITVE>4'+#13;

  if cbHotRac.Checked AND (not cbProstRac.Checked) then
    Stavek := Stavek + ' and PREMESTITEV.NAC_OBR_STORITEV=0'+#13
  else if (not cbHotRac.Checked) AND cbProstRac.Checked then
    Stavek := Stavek + ' and PREMESTITEV.NAC_OBR_STORITEV=1'+#13;  }


  Stavek := Stavek + ' and PREMESTITEV.PRIJAVA_ID in (';
 { if cbVsiGosti.Checked then begin}

    P_Id := sqlGostiPRIJAVA.AsInteger;
    sqlGosti.DisableControls;

    sqlGosti.First;
    NiPrvi := false;
    while not sqlGosti.EOF do begin

      if NiPrvi then
        Stavek := Stavek + ','
      else
        NiPrvi := true;

      Stavek := Stavek + IntToStr(sqlGostiPRIJAVA.AsInteger);

      sqlGosti.Next;
    end;

    sqlGosti.EnableControls;
    sqlGosti.Locate('PRIJAVA',P_Id,[]);
 { end

  else begin
    Stavek := Stavek + IntToStr(sqlGostiPRIJAVA.AsInteger);
  end;  }

  Stavek := Stavek + ') order by PREMESTITEV.VRSTA_STORITVE,PREMESTITEV.STORITEV_ID,PREMESTITEV.PREMESTITEV_ID';
  *)

  sqldodstor.SQL.Clear;
  sqldodstor.SQL.add(KonvertSQL.Prevedi_SQL(Stavek));
  sqldodstor.open;

  cdsStor_osnova.Close;
  {cdsStor_osnova.FieldDefs:=sqlDodStor.FieldDefs;}
  cdsStor_osnova.CreateDataSet;

  sqlDodStor.First;
  try
    AutoCalc := false;
    if not sqlDodStor.EOF then begin
      while not sqlDodStor.EOF do begin
        if (sqlDodStorKOLICINA.AsInteger <> 0) OR (sqlDodStorSTATUS.AsString = 'A') then begin

          if LomiCenik_prm AND (sqlDodStorFIKSNA_CENA.AsString<>'D') AND CenikJeLomljen then
            ObdelajStoritevLomljenegaCenika

          else begin
            cdsStor_osnova.insert;
            for i:=0 to cdsStor_osnova.fieldcount-1 do
              cdsStor_osnova.fields[i] := sqlDodStor.fields[i];

            cdsStor_osnova.post;
          end;
        end;

        sqlDodStor.Next;
      end;

      AutoCalc := true;
      {cdsStor_osnova.Edit;
      cdsStor_osnova.post;}
    end
    else
      AutoCalc := true;
  except
  end;

  PostaviPrikazStoritve;

  PostaviSaldo;
end;

procedure TfrmPodatkiSobe.PostaviPrikazStoritve;
var
  i : LongInt;
  Vpis,OK : boolean;
begin
  cdsStor_prikaz.Close;
  {cdsStor_prikaz.FieldDefs:=cdsStor_osnova.FieldDefs;}
  cdsStor_prikaz.CreateDataSet;

  cdsStor_osnova.First;
  try
    AutoCalc := false;
    Vpis := false;

    while not cdsStor_osnova.EOF do begin

      OK := true;

      if cbHotel.Checked AND (not cbDodatne.Checked) then
        OK := cdsStor_osnovaVRSTA_STORITVE.AsInteger <= 4
      else if (not cbHotel.Checked) AND cbDodatne.Checked then
        OK := cdsStor_osnovaVRSTA_STORITVE.AsInteger > 4;

      if OK then begin
        if cbHotRac.Checked AND (not cbProstRac.Checked) then
          OK := cdsStor_osnovaNAC_OBR.AsInteger = 0
        else if (not cbHotRac.Checked) AND cbProstRac.Checked then
          OK := cdsStor_osnovaNAC_OBR.AsInteger = 1;
      end;

      if OK then begin
        if not cbPaketne.Checked then
          OK := cdsStor_osnovaIZPIS_DANE.AsInteger = 0;
      end;

      if OK then begin
        if not cbVsiGosti.Checked then
          OK := cdsStor_osnovaPRIJAVA_ID.AsInteger = sqlGostiPRIJAVA.AsInteger;
      end;

      if OK then begin
        Vpis := true;
        cdsStor_prikaz.insert;
        for i:=0 to cdsStor_prikaz.fieldcount-1 do
          cdsStor_prikaz.fields[i] := cdsStor_osnova.fields[i];

        cdsStor_prikaz.post;
      end;

      cdsStor_osnova.Next;
    end;

    if Vpis then begin
      AutoCalc := true;
      cdsStor_prikaz.Edit;
      cdsStor_prikaz.post;
    end
    else
      AutoCalc := true;

  except
  end;
end;

procedure TfrmPodatkiSobe.PostaviSaldo;
var
  P_Id : LongInt;
  Koristi_H,Koristi_P,KoristiAll_H,KoristiAll_P,
  Placa_H,Placa_P : Double;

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

  function PrijavaJeNosilec(Prijava : LongInt) : boolean;
  begin
    sqlRacun.Close;
    sqlRacun.paramByName('Prijava').AsInteger:=Prijava;
    sqlRacun.Open;

    Result := not (sqlRacun.Eof AND sqlRacun.Bof);
  end;

  (*procedure DolociKoriscenoVrednost(Prijava : LongInt);

    function KolicinaStoritve : Double;
    var
      DatumPrijOd,DatumPrijDo,
      DatStorOd,DatStorDo : TDateTime;
    begin
      DatumPrijOd := Int(sqlPrijava['DAT_ZAC']);
      DatumPrijDo := Int(sqlPrijava['DAT_KON']);

      if DatumPrijOd < Date then
        DatStorOd := DatumPrijOd
      else
        DatStorOd := Date;

      if (sqlPrijava['STATUS'] = 'A') AND (sqlPrijava['PRIJAVLJEN'] = 'D') then
        DatStorDo := Date
      else begin
        if DatumPrijDo < Date then
          DatStorDo := DatumPrijDo
        else
          DatStorDo := Date;
      end;

      Result := DatStorDo - DatStorOd;
    end;

    function KolicinaStoritveAll : Double;
    var
      DatumPrijOd,DatumPrijDo,
      DatStorOd,DatStorDo : TDateTime;
    begin
      DatumPrijOd := Int(sqlPrijava['DAT_ZAC']);
      DatumPrijDo := Int(sqlPrijava['DAT_KON']);

      Result := DatumPrijDo - DatumPrijOd;
    end;

    procedure ObdelajHotelskeStoritve;
    var
      Koliko,KolikoAll,Cena : Double;
    begin
      Koliko := KolicinaStoritve;
      KolikoAll := KolicinaStoritveAll;

      Cena := Tolarska_Cena(sqlPrijavaCENA_SIT.AsFloat,
                            sqlPrijavaCENA_VLT.AsFloat,
                            sqlPrijavaVALUTA_ID.AsInteger,
                            Date);

      if Koliko<>0 then begin
        if sqlPrijavaNAC_OBR_STORITEV.AsInteger = 1 then
          Koristi_P := Koristi_P + (Koliko * Cena)
        else
          Koristi_H := Koristi_H + (Koliko * Cena);
      end;

      if KolikoAll<>0 then begin
        if sqlPrijavaNAC_OBR_STORITEV.AsInteger = 1 then
          KoristiAll_P := KoristiAll_P + (KolikoAll * Cena)
        else
          KoristiAll_H := KoristiAll_H + (KolikoAll * Cena);
      end;
    end;

    procedure ObdelajDodatneStoritve;
    var
      Cena : Double;
    begin
      if (sqlPrijavaCENA_SIT.AsFloat = 0) AND (sqlPrijavaCENA_VLT.AsFloat <> 0) then
        Cena := Tolarska_Cena(sqlPrijavaCENA_SIT.AsFloat,
                              sqlPrijavaCENA_VLT.AsFloat,
                              sqlPrijavaVALUTA_ID.AsInteger,
                              Date)
      else
        Cena := sqlPrijavaCENA_SIT.AsFloat;

      if (sqlPrijava['DAT_ZAC'] <= Now) then begin
        if sqlPrijavaNAC_OBR_STORITEV.AsInteger = 1 then
          Koristi_P := Koristi_P + (sqlPrijavaKOLICINA.value * Cena)
        else
          Koristi_H := Koristi_H + (sqlPrijavaKOLICINA.value * Cena);
      end;

      if sqlPrijavaNAC_OBR_STORITEV.AsInteger = 1 then
        KoristiAll_P := KoristiAll_P + (sqlPrijavaKOLICINA.value * Cena)
      else
        KoristiAll_H := KoristiAll_H + (sqlPrijavaKOLICINA.value * Cena);
    end;

  begin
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
  end;*)

  procedure DolociPlacanoVrednost(Prijava : LongInt);
  var
    PlacaVred,PopustVred : Double;
  begin
    sqlRacun.First;

    while not sqlRacun.EOF do begin

      {if (tblRacuni['DATUM_RACUNA'] < DatumDo) then begin}

        PlacaVred := (sqlRacunZNESEK_RACUNA.AsFloat -
                      sqlRacunDOLG_RACUNA.AsFloat);
        if PrenosEuro_prm AND (VodilnaValuta_prm=SifraEuro) AND
           (not Je_v_EvroObdobju(sqlRacunOBRAT_ID.AsInteger,sqlRacunDATUM_RACUNA.Value)) then
          PlacaVred := PlacaVred / 239.64;

        PopustVred := (sqlRacunVR_PROC_POPUST_1.AsFloat +
                       sqlRacunZNESEK_POPUST_1.AsFloat +
                       sqlRacunVR_PROC_POPUST_2.AsFloat +
                       sqlRacunZNESEK_POPUST_2.AsFloat +
                       sqlRacunVR_PROC_POPUST_3.AsFloat +
                       sqlRacunZNESEK_POPUST_3.AsFloat +
                       sqlRacunVR_PROC_POPUST_4.AsFloat +
                       sqlRacunZNESEK_POPUST_4.AsFloat);
        if PrenosEuro_prm AND (VodilnaValuta_prm=SifraEuro) AND
           (not Je_v_EvroObdobju(sqlRacunOBRAT_ID.AsInteger,sqlRacunDATUM_RACUNA.Value)) then
          PopustVred := PopustVred / 239.64;

        if sqlRacunHOTEL_PROST.AsInteger = 1 then
          Placa_P := Placa_P + PlacaVred + PopustVred
        else
          Placa_H := Placa_H + PlacaVred + PopustVred;

      {end;}

      sqlRacun.Next;
    end;
    sqlRacun.Close;
  end;

  procedure ObdelajSaldo(Prijava : LongInt);
  begin
    {DolociKoriscenoVrednost(Prijava);}

    if PrijavaJeNosilec(Prijava) then begin
      DolociPlacanoVrednost(Prijava);
    end
  end;

  procedure DolociKoriscenoVrednostStoritev;

    function KolicinaStoritve : Double;
    var
      DatumPrijOd,DatumPrijDo,
      DatStorOd,DatStorDo : TDateTime;
    begin
      DatumPrijOd := Int(cdsStor_osnovaDATUM.AsDateTime);
      DatumPrijDo := Int(cdsStor_osnovaKONEC.AsDateTime);

      if DatumPrijOd < Date then
        DatStorOd := DatumPrijOd
      else
        DatStorOd := Date;

      if (cdsStor_osnovaSTATUS.AsString = 'A') AND (cdsStor_osnovaPRIJAVLJEN.AsString = 'D') then
        DatStorDo := Date
      else begin
        if DatumPrijDo < Date then
          DatStorDo := DatumPrijDo
        else
          DatStorDo := Date;
      end;

      Result := DatStorDo - DatStorOd;
    end;

    function KolicinaStoritveAll : Double;
    var
      DatumPrijOd,DatumPrijDo,
      DatStorOd,DatStorDo : TDateTime;
    begin
      DatumPrijOd := Int(cdsStor_osnovaDATUM.AsDateTime);
      DatumPrijDo := Int(cdsStor_osnovaKONEC.AsDateTime);

      Result := DatumPrijDo - DatumPrijOd;
    end;

    procedure ObdelajHotelskeStoritve;
    var
      Koliko,KolikoAll,Cena : Double;
    begin
      Koliko := KolicinaStoritve;
      KolikoAll := KolicinaStoritveAll;

      Cena := Tolarska_Cena(cdsStor_osnovaCENA_SIT.AsFloat,
                            cdsStor_osnovaCENA_VLT.AsFloat,
                            cdsStor_osnovaVALUTA_ID.AsInteger,
                            Date);

      if Koliko<>0 then begin
        if cdsStor_osnovaNAC_OBR.AsInteger = 1 then
          Koristi_P := Koristi_P + (Koliko * Cena)
        else
          Koristi_H := Koristi_H + (Koliko * Cena);
      end;

      if KolikoAll<>0 then begin
        if cdsStor_osnovaNAC_OBR.AsInteger = 1 then
          KoristiAll_P := KoristiAll_P + (KolikoAll * Cena)
        else
          KoristiAll_H := KoristiAll_H + (KolikoAll * Cena);
      end;
    end;

    procedure ObdelajDodatneStoritve;
    var
      Cena : Double;
    begin
      if (cdsStor_osnovaCENA_SIT.AsFloat = 0) AND (cdsStor_osnovaCENA_VLT.AsFloat <> 0) then
        Cena := Tolarska_Cena(cdsStor_osnovaCENA_SIT.AsFloat,
                              cdsStor_osnovaCENA_VLT.AsFloat,
                              cdsStor_osnovaVALUTA_ID.AsInteger,
                              Date)
      else
        Cena := cdsStor_osnovaCENA_SIT.AsFloat;

      if (cdsStor_osnovaDATUM.AsDateTime <= Now) then begin
        if cdsStor_osnovaNAC_OBR.AsInteger = 1 then
          Koristi_P := Koristi_P + (cdsStor_osnovaKOLIKO.Value * Cena)
        else
          Koristi_H := Koristi_H + (cdsStor_osnovaKOLIKO.Value * Cena);
      end;

      if cdsStor_osnovaNAC_OBR.AsInteger = 1 then
        KoristiAll_P := KoristiAll_P + (cdsStor_osnovaKOLIKO.Value * Cena)
      else
        KoristiAll_H := KoristiAll_H + (cdsStor_osnovaKOLIKO.Value * Cena);
    end;

  begin
    cdsStor_osnova.First;
    while not cdsStor_osnova.EOF do begin

      if cbVsiGosti.Checked OR
         (cdsStor_osnovaPRIJAVA_ID.AsInteger = sqlGostiPRIJAVA.AsInteger) then begin

        if (cdsStor_osnovaVRSTA_STORITVE.AsInteger = Bivanje) OR
           (cdsStor_osnovaVRSTA_STORITVE.AsInteger = Dajatve) then
          ObdelajHotelskeStoritve
        else begin
          if cdsStor_osnovaOBLIKA_STORITVE.AsInteger = 1 then
            ObdelajHotelskeStoritve
          else
            ObdelajDodatneStoritve;
        end;
      end;

      cdsStor_osnova.Next;
    end;
  end;

begin
  Koristi_H := 0;
  Koristi_P := 0;
  KoristiAll_H := 0;
  KoristiAll_P := 0;
  Placa_H := 0;
  Placa_P := 0;
  AutoCalcG := false;

  DolociKoriscenoVrednostStoritev;

  if cbVsiGosti.Checked then begin

    P_Id := sqlGostiPRIJAVA.AsInteger;
    sqlGosti.DisableControls;

    sqlGosti.First;
    while not sqlGosti.EOF do begin

      if (sqlGostiPRIJ_ODJ.AsString='D') then
        ObdelajSaldo(sqlGostiPRIJAVA.AsInteger);

      sqlGosti.Next;
    end;

    Inicializacija := false;
    AutoCalcG := true;

    sqlGosti.Locate('PRIJAVA',P_Id,[]);
    sqlGosti.EnableControls;
  end

  else begin
    if (sqlGostiPRIJ_ODJ.AsString='D') then
      ObdelajSaldo(sqlGostiPRIJAVA.AsInteger);
  end;

  edKoristi_H.Text := FormatFloat('###,###,##0.00',Koristi_H);
  edPlaca_H.Text := FormatFloat('###,###,##0.00',Placa_H);

  edKoristi_P.Text := FormatFloat('###,###,##0.00',Koristi_P);
  edPlaca_P.Text := FormatFloat('###,###,##0.00',Placa_P);

  if (Recepcija_prm='PALACE') OR (Recepcija_prm='BLED_GHT') OR (Recepcija_prm='HIT') then begin
    edDolg_H.Text := FormatFloat('###,###,##0.00',KoristiAll_H-Placa_H);
    edDolg_P.Text := FormatFloat('###,###,##0.00',KoristiAll_P-Placa_P);
  end
  else begin
    edDolg_H.Text := FormatFloat('###,###,##0.00',Koristi_H-Placa_H);
    edDolg_P.Text := FormatFloat('###,###,##0.00',Koristi_P-Placa_P);
  end;



  if ((Recepcija_prm='PALACE') OR SkrijHR_skup_prm) AND (not cbHotRac.Checked) AND (not JeIndividualni) then begin
    {Panel_H.Visible := false;}
    Label18.Visible := false;
    Label15.Visible := false;
    Label16.Visible := false;
    Label17.Visible := false;
    edKoristi_H.Visible := false;
    edPlaca_H.Visible := false;
    edDolg_H.Visible := false;
  end
  else begin
    {Panel_H.Visible := true;}
    Label18.Visible := true;
    Label15.Visible := true;
    Label16.Visible := true;
    Label17.Visible := true;
    edKoristi_H.Visible := true;
    edPlaca_H.Visible := true;
    edDolg_H.Visible := true;
  end;

  if (Koristi_P=0) AND (Placa_P=0) AND (edKoristi_H.Visible) then begin
    Label19.Visible := false;
    Label21.Visible := false;
    Label22.Visible := false;
    Label23.Visible := false;
    edKoristi_P.Visible := false;
    edPlaca_P.Visible := false;
    edDolg_P.Visible := false;
  end
  else begin
    Label19.Visible := true;
    Label21.Visible := true;
    Label22.Visible := true;
    Label23.Visible := true;
    edKoristi_P.Visible := true;
    edPlaca_P.Visible := true;
    edDolg_P.Visible := true;
  end;
end;


procedure TfrmPodatkiSobe.grdStoritveCalcCellColors(Sender: TObject;
  Field: TField; State: TGridDrawState; Highlight: Boolean; AFont: TFont;
  ABrush: TBrush);
begin
  if (cdsStor_prikazRACUN_ID_PLACILO.AsInteger<>0) or (cdsStor_prikazRACUN_ZAP_PLACILO.AsInteger<>0)then
    AFont.Color := clRed;
end;

procedure TfrmPodatkiSobe.grdGostiCalcCellColors(Sender: TObject;
  Field: TField; State: TGridDrawState; Highlight: Boolean; AFont: TFont;
  ABrush: TBrush);
begin
  if SAVA_Tocka_prm then begin
    if sqlGostiCRM.AsString <> '' then begin
      AFont.Style := [fsBold];
      if sqlGostiPRIJAVLJEN.AsString='N' then
        AFont.Color := clRed
      else
        AFont.Color := clGreen;
    end
    else if sqlGostiPRIJAVLJEN.AsString='N' then
      AFont.Color := clRed;
  end
  else if sqlGostiPRIJAVLJEN.AsString='N' then
    AFont.Color := clRed;
end;

function NazivObrata(Sifra : LongInt) : string;
begin
  Result := '';
  try
    dmSQL.Query('select NAZIV from STR_MESTO where STR_MESTO_ID='+IntToStr(Sifra), 'dbRecepc');
    if not dmSQL.Prazno then
      Result := dmSQL.SQL.FieldByName('NAZIV').AsString;
  except
  end;
end;

function NazivOsebja(Sifra : LongInt) : string;
begin
  Result := '';
  try
    dmSQL.Query('select NAZIV from OSEBJE where OSEBA_ID='+IntToStr(Sifra), 'dbRecepc');
    if not dmSQL.Prazno then
      Result := dmSQL.SQL.FieldByName('NAZIV').AsString;
  except
  end;
end;

function NazivGosta_prijava(Prijava : LongInt) : string;
begin
  Result := '';
  try
    dmSQL.Query('select GOST.NAZIV from PRIJAVA,GOST where PRIJAVA.GOST_ID=GOST.GOST_ID and PRIJAVA.OBRAT_ID='+
                 IntToStr(frmPodatkiSobe.ObratId)+' and PRIJAVA.PRIJAVA_ID='+IntToStr(Prijava), 'dbRecepc');
    if not dmSQL.Prazno then
      Result := dmSQL.SQL.FieldByName('NAZIV').AsString;
  except
  end;
end;

procedure TfrmPodatkiSobe.sqlDodStorCalcFields(DataSet: TDataSet);
var
  Kol : Double;
begin
(*  if sqlDodStorVRSTA_STORITVE.AsInteger in [7,8] then begin
    sqlDodStor['NazivStrMesto'] := NazivObrata(sqlDodStorOSEBA_ID.AsInteger);
    sqlDodStor['GastRac'] := sqlDodStorPOGODBA_ID.AsInteger;
  end
  else begin
    sqlDodStor['NazivStrMesto'] := NazivOsebja(sqlDodStorOSEBA_ID.AsInteger);
  end;

  {if sqldodstor.fieldbyname('RACUN_ID_PLACILO').asinteger=0 then begin}
  if sqlDodStorRACUN_ID_PLACILO.AsInteger<>0 then begin
    sqlDodStor['Placilo'] := IntToStr(sqlDodStorRACUN_ID_PLACILO.AsInteger) + '/' +
                             IntToStr(sqlDodStorRACUN_ZAP_PLACILO.AsInteger) + '   ' +
                             DateToStr(sqlDodStorDAT_PLACILO.AsDateTime);
  end; *)

  if sqlDodStorVALUTA_ID.AsInteger = VodilnaValuta_prm then
    sqlDodStor['Cena'] := sqlDodStorCENA_SIT.AsFloat
  else
    sqlDodStor['Cena'] := sqlDodStorCENA_VLT.AsFloat;

  if (sqlDodStorVRSTA_STORITVE.AsInteger<5) OR (sqlDodStorOBLIKA_STORITVE.AsInteger=1) then begin
    sqlDodStorKolicina.AsFloat := Int(sqlDodStorKONEC.AsDateTime) - Int(sqlDodStorDATUM.AsDateTime);
    sqlDodStor['DatumDo'] := DateToStr(sqlDodStorKONEC.AsDateTime);
    sqlDodStor['Aktivna'] := sqlDodStorSTATUS.AsString;
  end
  else begin
    sqlDodStorKolicina.AsFloat := sqlDodStorKOLIKO.AsFloat;
    sqlDodStor['DatumDo'] := '';
    sqlDodStor['Aktivna'] := '';
  end;

(*  if (sqlDodStorVRSTA_STORITVE.AsInteger in [5,6]) then
    sqlDodStor['Oblika_stor'] := sqlDodStorOBLIKA.AsString
  else
    sqlDodStor['Oblika_stor'] := '';

  sqlDodStorZnesek.AsFloat := sqlDodStorKolicina.AsFloat * sqlDodStorCena.AsFloat;

  if cbImeGosta.Checked then
    sqlDodStorImeGosta.AsString := NazivGosta_prijava(sqlDodStorPRIJAVA_ID.AsInteger)
  else
    sqlDodStorImeGosta.AsString := '';  *)
end;

procedure TfrmPodatkiSobe.cdsStor_prikazCalcFields(DataSet: TDataSet);
var
  Pog : Integer;
  Kol : Double;
begin
  if not AutoCalc then exit;

  if cdsStor_PrikazVRSTA_STORITVE.AsInteger in [7,8,10,12] then begin
    {cdsStor_Prikaz['NazivStrMesto'] := NazivObrata(cdsStor_PrikazOSEBA_ID.AsInteger);}
    cdsStor_Prikaz['GastRac'] := cdsStor_PrikazPOGODBA_ID.Value;
  end;
 { else begin
    cdsStor_Prikaz['NazivStrMesto'] := NazivOsebja(cdsStor_PrikazOSEBA_ID.AsInteger);
  end; }

  {if cdsStor_Prikaz.fieldbyname('RACUN_ID_PLACILO').asinteger=0 then begin}
  if cdsStor_PrikazRACUN_ID_PLACILO.AsInteger<>0 then begin
    cdsStor_Prikaz['Placilo'] := IntToStr(cdsStor_PrikazRACUN_ID_PLACILO.AsInteger) + '/' +
                             IntToStr(cdsStor_PrikazRACUN_ZAP_PLACILO.AsInteger) + '   ' +
                             DateToStr(cdsStor_PrikazDAT_PLACILO.AsDateTime);
  end
  else if cdsStor_PrikazRACUN_ZAP_PLACILO.AsInteger<>0 then begin
    cdsStor_Prikaz['Placilo'] := IntToStr(Abs(cdsStor_PrikazRACUN_ZAP_PLACILO.AsInteger)) + '   ' +
                                 DateTimeToStr(cdsStor_PrikazDAT_PLACILO.AsDateTime);
  end;


  if cdsStor_PrikazVALUTA_ID.AsInteger = VodilnaValuta_prm then
    cdsStor_Prikaz['Cena'] := cdsStor_PrikazCENA_SIT.AsFloat
  else
    cdsStor_Prikaz['Cena'] := cdsStor_PrikazCENA_VLT.AsFloat;

  if (cdsStor_PrikazPOGODBA_ID.Value=0) OR (cdsStor_PrikazPOGODBA_ID.Value>IND_CENIK) OR (cdsStor_PrikazVRSTA_STORITVE.AsInteger in [7,8,10,12]) then
    Pog := IND_CENIK
  else
    Pog := cdsStor_PrikazPOGODBA_ID.AsInteger;
  cdsStor_Prikaz['Cenik'] := NazivCenika(Pog);

  if (cdsStor_PrikazVRSTA_STORITVE.AsInteger<5) OR (cdsStor_PrikazOBLIKA_STORITVE.AsInteger=1) then begin
    cdsStor_PrikazKolicina.AsFloat := Int(cdsStor_PrikazKONEC.AsDateTime) - Int(cdsStor_PrikazDATUM.AsDateTime);
    cdsStor_Prikaz['DatumDo'] := DateToStr(cdsStor_PrikazKONEC.AsDateTime);
    cdsStor_Prikaz['Aktivna'] := cdsStor_PrikazSTATUS.AsString;
  end
  else if (cdsStor_prikazIZPIS_DANE.AsInteger=1) then begin
    cdsStor_PrikazKolicina.AsFloat := cdsStor_PrikazKOLIKO.AsFloat;
    cdsStor_Prikaz['DatumDo'] := DateToStr(cdsStor_PrikazKONEC.AsDateTime);
    cdsStor_Prikaz['Aktivna'] := '';
  end
  else begin
    cdsStor_PrikazKolicina.AsFloat := cdsStor_PrikazKOLIKO.AsFloat;
    cdsStor_Prikaz['DatumDo'] := '';
    cdsStor_Prikaz['Aktivna'] := '';
  end;

  if (cdsStor_PrikazVRSTA_STORITVE.AsInteger in [5,6,Paketi]) then
    cdsStor_Prikaz['Oblika_stor'] := cdsStor_PrikazOBLIKA.AsString
  else
    cdsStor_Prikaz['Oblika_stor'] := '';

  cdsStor_PrikazZnesek.AsFloat := cdsStor_PrikazKolicina.AsFloat * cdsStor_PrikazCena.AsFloat;

  if cbImeGosta.Checked then
    cdsStor_PrikazImeGosta.AsString := NazivGosta_prijava(cdsStor_PrikazPRIJAVA_ID.AsInteger)
  else
    cdsStor_PrikazImeGosta.AsString := '';
end;

function TfrmPodatkiSobe.StatusObdelaveGostaOK(Prijava : LongInt) : boolean;
var
  Tekst : string;
begin
  dmSQL.Query('select TIP_KART from KARTPRIJ where PRIJAVA_ID='+IntToStr(Prijava), 'dbRecepc');
  if not dmSQL.Prazno then
    Result := dmSQL.SQL.FieldByName('TIP_KART').AsString <> 'O'
  else
    Result := true;

  if not Result then begin
    if Prevedi_prm then
      Tekst := 'Podac toga gosta se ovog momenta obraðuju u raèuna!'
    else
      Tekst := 'Podatki tega gosta se trenutno obdelujejo v raèuna!';
    MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
  end;
end;

procedure TfrmPodatkiSobe.grdStoritveKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  case key of
    VK_INSERT : begin
                  key:=0;
                  btnNovaStorClick(Sender);
                end;
    VK_RETURN : begin
                  key:=0;
                  btnSpremStorClick(Sender);
                end;
    VK_DELETE : begin
                  key:=0;
                  btnBrisanjeStorClick(Sender);
                end;
  end;
end;

procedure TfrmPodatkiSobe.PrenosStoritve;
var st_gosta : double;
    naziv,naslov,kraj,rojen,opomba:string;
    Soba,Tip:integer;
    OK : boolean;
    Pozicija,ObracStor : LongInt;
    Tekst : string;

  procedure PrenesiStoritev;
  begin
    with dmPremestitve do begin

      ObracStor := NacObracZaPrijavo(PrijavaPrenos);
      Pozicija := SteviloPremestitev(PrijavaPrenos)+1;

      if cdsStor_prikazOBLIKA_STORITVE.AsInteger = 1 then begin
        dmSQL.Query('select DAT_PRI, DAT_ODH from PRIJAVA where PRIJAVA_ID='+IntToStr(PrijavaPrenos), 'dbRecepc');
        if (not dmSQL.Prazno) AND
           (dmSQL.SQL.FieldByName('DAT_ODH').AsDateTime >= Date) AND
           (cdsStor_prikazSTATUS.AsString = 'A') then begin

          dmsql.exec('UPDATE PREMESTITEV SET PRIJAVA_ID='+IntToStr(PrijavaPrenos)+
                                          ', PREMESTITEV_ID='+IntToStr(Pozicija)+
                                          ', NAC_OBR_STORITEV='+IntToStr(ObracStor)+
                                          ', DAT_KON='+FormatSQLDate(dmSQL.SQL.FieldByName('DAT_ODH').AsDateTime)+
                                          ', STATUS='+#39+'A'+#39+
                      ' WHERE PRIJAVA_ID='+IntToStr(TekocaPrijava)+
                        ' AND PREMESTITEV_ID='+IntToStr(cdsStor_prikaz.fieldbyname('PREMESTITEV_ID').asinteger),'DBRECEPC');
        end
        else begin

          dmsql.exec('UPDATE PREMESTITEV SET PRIJAVA_ID='+IntToStr(PrijavaPrenos)+
                                          ', PREMESTITEV_ID='+IntToStr(Pozicija)+
                                          ', NAC_OBR_STORITEV='+IntToStr(ObracStor)+
                                          ', STATUS='+#39+'N'+#39+
                      ' WHERE PRIJAVA_ID='+IntToStr(TekocaPrijava)+
                        ' AND PREMESTITEV_ID='+IntToStr(cdsStor_prikaz.fieldbyname('PREMESTITEV_ID').asinteger),'DBRECEPC');
        end;
      end
      else begin

        dmsql.exec('UPDATE PREMESTITEV SET PRIJAVA_ID='+IntToStr(PrijavaPrenos)+
                                        ', PREMESTITEV_ID='+IntToStr(Pozicija)+
                                        ', NAC_OBR_STORITEV='+IntToStr(ObracStor)+
                    ' WHERE PRIJAVA_ID='+IntToStr(TekocaPrijava)+
                      ' AND PREMESTITEV_ID='+IntToStr(cdsStor_prikaz.fieldbyname('PREMESTITEV_ID').asinteger),'DBRECEPC');
      end;

      dmKronologija.VpisiKronologijo(Tekociobrat,Tekocaoseba,now,
           'PRENOS STORITVE MED GOSTI, -P:'+IntToStr(TekocaPrijava)+
           ' v -P:'+IntToStr(PrijavaPrenos)+' -'+sqlGostiIMEGOSTA.AsString+' -S:'+
           cdsStor_prikaz.fieldbyname('NAZIV').asString);
    end;
  end;

  procedure PrikaziGostaInPrenos;
  var
    Izbira : Integer;
  begin
    with dmPremestitve do begin

      frmPrenos.PripraviPrikaz_DS;
      frmPrenos.Label2.Caption := cdsStor_prikazNAZIV.AsString;

      Izbira := frmPrenos.PotrdiPrenos_Izbira;

      if Izbira in [1,2] then begin

        frmPrenos.Top := frmPodatkiSobe.Top + frmPodatkiSobe.Height -
                         frmPrenos.Height - 19;
        frmPrenos.Left := frmPodatkiSobe.Left + frmPodatkiSobe.Width -
                         frmPrenos.Width;
        frmPrenos.Show;
        frmPrenos.Refresh;

        {if Izbira = 2 then begin
          dlgDodajStoritev.showmodal;
        end;}

        PrenesiStoritev;

        frmPrenos.PripraviPrikaz_DS;
        sqlPrenosDS.Locate('PREMESTITEV_ID',Pozicija,[]);


        frmPrenos.btnOk.Visible := false;
        frmPrenos.btnOk.Enabled := false;
        frmPrenos.btnCancel.Visible := false;
        frmPrenos.btnCancel.Enabled := false;

        frmPrenos.btnNovi_g.Visible := true;
        frmPrenos.btnNovi_s.Visible := true;
        frmPrenos.btnClose.Visible := true;
        frmPrenos.btnNovi_g.Enabled := true;
        frmPrenos.btnNovi_s.Enabled := true;
        frmPrenos.btnClose.Enabled := true;


        frmPrenos.btnAll.Visible := false;
        frmPrenos.btnDeli.Visible := false;
        frmPrenos.btnAll.Enabled := false;
        frmPrenos.btnDeli.Enabled := false;
        frmPrenos.Label2.Visible := false;

        frmPrenos.Refresh;
        frmPrenos.FormStyle := fsStayOnTop;
        frmPrenos.ActiveControl := frmPrenos.grdPrenos;

      {  windows.Sleep(3000);
        frmPrenos.Close;  }
      end;

      {sqlPrenosDS.Close;}
    end;
  end;

begin
  if cdsStor_prikaz.fieldbyname('VRSTA_STORITVE').asinteger<=4 then Exit;

  TekocaPrijava:=cdsStor_prikaz.fieldbyname('PRIJAVA_ID').asinteger;

  if not StatusObdelaveGostaOK(cdsStor_prikaz.fieldbyname('PRIJAVA_ID').asinteger) then
    Exit;

  if (cdsStor_prikaz.fieldbyname('RACUN_ID_PLACILO').asinteger<>0) OR
     (cdsStor_prikaz.fieldbyname('PRIJAVLJEN').asstring<>'D') then begin
    if Prevedi_prm then
      Tekst := 'Uslugu veè obuhaèa raèunu, promjena nije dozvoljena!'
    else
      Tekst := 'Storitev je že zajeta v raèunu, ni je možno spreminjati!';
    MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
    Exit;
  end;

  OK := false;

  if Prevedi_prm then
    Tekst := 'Prenos izabrane usluge drugome gostu?'
  else
    Tekst := 'Prenos izbrane storitve drugemu gostu?';


  if frmPrenos.Visible then
    OK := true

  else if MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrYes then begin
    if ListaZasedenihSob(TekociObrat,9,Soba,Tip) AND
       ListaGostovSobe(TekociObrat,Soba,st_gosta,naziv,naslov,kraj,rojen,opomba,dmPremestitve.PrijavaPrenos) then
      OK := true;
  end;

  if OK then begin
    PrikaziGostaInPrenos;
    frmPodatkiSobe.Activate;

    PostaviStoritve;
  end;
end;


procedure TfrmPodatkiSobe.cbVsiGostiClick(Sender: TObject);
begin
  if Inicializacija then Exit;

  if cbVsiGosti.Checked then
    grdGosti.Font.Color := clWindowText
  else
    grdGosti.Font.Color := clSilver;

  if cbVsiGosti.Checked then
    Label25.Caption := ''
  else
    Label25.Caption := 'Po gostu';

  PostaviPrikazStoritve;
  PostaviSaldo;
end;

procedure TfrmPodatkiSobe.grdGostiRowChanged(Sender: TObject);
var Nivo : string;
    Stanje : double;

  procedure PrikaziPodatkeRez;
  begin
    pnlRez.Visible := sqlGostiREZERVACIJA_ID.AsInteger <> 0;

    if pnlRez.Visible then begin
//Igor 21.02.2013 >> ok
{      if pnlPZ.Visible then
        pnlRez.Left := pnlPZ.Left + pnlPZ.Width
      else
        pnlRez.Left := pnlPZ.Left;}

      if pnlPZ.Visible then begin
        pnlPZ.Left := 846;
        pnlRez.Left := 846 + pnlPZ.Width
      end
      else
        pnlRez.Left := 846;
//Igor 21.02.2013 <<

    end;

    if (sqlGostiREZERVACIJA_ID.AsInteger <> 0) AND
       ((RezID <> sqlGostiREZERVACIJA_ID.AsInteger) OR
        (DolID <> sqlGostiPOSTAVKA_ID.AsInteger)) then begin
      RezID := sqlGostiREZERVACIJA_ID.AsInteger;
      DolID := sqlGostiPOSTAVKA_ID.AsInteger;

      try
//Igor 20.02.2013 >> ok
        dmSQL.Query(KonvertSQL.Prevedi_SQL(
            'select REZERV_DOLOCILA.DATUM_ZAC, REZERV_DOLOCILA.DATUM_KON, '+
                   'TIP_PROSTOR.NAZIV as Tip_prostora, '+
                   'REZERV_DOLOCILA.KOLIKO_SOB as Sob, '+
                   'REZERV_DOLOCILA.KOLIKO_OSEB as OSEB, '+
//                   'REZERV_DOLOCILA.KOLIKO_OSEB - '+
//                   '(nvl(REZERV_DOLOCILA.KOLIKO_OTROK,0) + nvl(REZERV_DOLOCILA.KOLIKO_OTROK_1,0) + nvl(REZERV_DOLOCILA.KOLIKO_OTROK_2,0)) as OSEB, '+
                   'nvl(REZERV_DOLOCILA.KOLIKO_OTROK,0) + nvl(REZERV_DOLOCILA.KOLIKO_OTROK_1,0) + nvl(REZERV_DOLOCILA.KOLIKO_OTROK_2,0) as OTROK, '+
                   'STORITEV.NAZIV as Storitev '+
            'from REZERV_DOLOCILA, REZERV_STORITVE, TIP_PROSTOR, STORITEV '+
            'where REZERV_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) '+
             ' and REZERV_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID(+) '+
             ' and nvl(REZERV_STORITVE.VRSTA_STORITVE,3) = 3 '+
             ' and REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID '+
             ' and REZERV_DOLOCILA.REZERVACIJA_ID = REZERV_STORITVE.REZERVACIJA_ID(+) '+
             ' and REZERV_DOLOCILA.DOLOCILO_ID = REZERV_STORITVE.DOLOCILO_ID(+) '+
             ' and REZERV_DOLOCILA.REZERVACIJA_ID = '+IntToStr(sqlGostiREZERVACIJA_ID.AsInteger)+
             ' and REZERV_DOLOCILA.DOLOCILO_ID = '+IntToStr(sqlGostiPOSTAVKA_ID.AsInteger)), 'dbRecepc');
//Igor 20.02.2013 <<

        if not dmSQL.Prazno then begin
          lblRezOdDo.Caption := dmSQL.SQL.FieldByName('DATUM_ZAC').AsString + ' - ' +
                                dmSQL.SQL.FieldByName('DATUM_KON').AsString;
          lblRezTP.Caption := dmSQL.SQL.FieldByName('Tip_prostora').AsString;
          lblRezSob.Caption := dmSQL.SQL.FieldByName('Sob').AsString;
          lblRezOseb.Caption := dmSQL.SQL.FieldByName('Oseb').AsString;
          if dmSQL.SQL.FieldByName('Otrok').AsInteger <> 0 then
            lblRezOseb.Caption := lblRezOseb.Caption + ' (' +dmSQL.SQL.FieldByName('Otrok').AsString+')';
          lblRezStor.Caption := dmSQL.SQL.FieldByName('Storitev').AsString;
        end;
      except
      end;
    end;
  end;

begin
  edOpomba.Text := sqlGostiOPOMBAPRIJ.AsString;

  pnlPZ.Visible := SAVA_Tocka_prm AND (sqlGostiCRM.AsString <> '') AND (sqlGostiGOST.Value <> 0);

  if pnlPZ.Visible then begin
    JeCRM_Gost(sqlGostiGOST.Value, Nivo, Stanje);
    lbl_R_vr.Caption := Nivo;
    lbl_K_vr.Caption := FormatFloat('##,###,##0.00', Stanje);
//Igor 21.02.2013 >> ok
    pnlPZ.Left := 928;
//Igor 21.02.2013 <<
  end;

  PrikaziPodatkeRez;

  if Inicializacija then Exit;

  if not cbVsiGosti.Checked then begin
    PostaviPrikazStoritve;
    PostaviSaldo;
  end;
end;

procedure TfrmPodatkiSobe.cbHotelClick(Sender: TObject);
begin
  if Inicializacija then Exit;

  if (not cbHotel.Checked) AND (not cbDodatne.Checked) then
    cbDodatne.Checked := true
  else
    PostaviPrikazStoritve;
    {PostaviStoritve;}
end;

procedure TfrmPodatkiSobe.cbDodatneClick(Sender: TObject);
begin
  if Inicializacija then Exit;

  if (not cbDodatne.Checked) AND (not cbHotel.Checked) then
    cbHotel.Checked := true
  else
    PostaviPrikazStoritve;
    {PostaviStoritve;}
end;

procedure TfrmPodatkiSobe.cbPaketneClick(Sender: TObject);
begin
  if Inicializacija then Exit;

  PostaviPrikazStoritve;
end;

procedure TfrmPodatkiSobe.cbHotRacClick(Sender: TObject);
begin
  if Inicializacija then Exit;

  if (not cbHotRac.Checked) AND (not cbProstRac.Checked) then
    cbProstRac.Checked := true
  else begin
    PostaviPrikazStoritve;
    {PostaviStoritve;}
    PostaviSaldo;
  end;
end;

procedure TfrmPodatkiSobe.cbProstRacClick(Sender: TObject);
begin
  if Inicializacija then Exit;

  if (not cbProstRac.Checked) AND (not cbHotRac.Checked) then
    cbHotRac.Checked := true
  else begin
    PostaviPrikazStoritve;
    {PostaviStoritve;}
    PostaviSaldo;
  end;
end;

procedure TfrmPodatkiSobe.cbImeGostaClick(Sender: TObject);
begin
  if Inicializacija then Exit;

  if cbImeGosta.Checked then begin
    cdsStor_prikazImeGosta.Visible := true;
    PostaviPrikazStoritve;
    {PostaviStoritve;}
  end
  else
    cdsStor_prikazImeGosta.Visible := false;
end;

procedure TfrmPodatkiSobe.btnNovaStorClick(Sender: TObject);
var SifraPogodbe, VrstaS,VrstaStor,Stor,Ceni_ai,PremestitevId,Valuta:integer;
    Cena:double;
begin
  VrstaStor := 0;
  Stor := 0;
  try
    if DlgDodatneStoritve = nil then begin
       DlgDodatneStoritve:=TDlgDodatneStoritve.create(self);
       Prevedi_formo(11, DlgDodatneStoritve);
    end;
    if DlgDodajStoritev = nil then begin
       DlgDodajStoritev:=TDlgDodajStoritev.create(self);
       Prevedi_formo(11, DlgDodajStoritev);
    end;

    if cbVsiGosti.Checked then
      sqlGosti.First;

    if cbVsiGosti.Checked AND (sqlGostiPRIJAVLJEN.AsString='N') then begin
      repeat
        sqlGosti.Next;
      until sqlGosti.EOF OR (sqlGostiPRIJAVLJEN.AsString<>'N');

      if sqlGosti.EOF then
        sqlGosti.First;
    end;


    TekocaPrijava:=sqlGostiPRIJAVA.AsInteger;

    if StatusObdelaveGostaOK(TekocaPrijava) then begin
      SifraPogodbe:=999999;
      TekocaValuta := VodilnaValuta_prm;
      DatumCenika := DatumAktualnegaCenika(TekociObrat);

      if Recepc_Zdrav_prm = 'Z' then
        VrstaS := Zdravstvo
      else
        VrstaS := Dodatne;

      if IzberiStoritevCenika(VrstaS,SifraPogodbe,TekociObrat,TekocaValuta,0,DatumCenika,false,
                              VrstaStor,Stor,Valuta,Ceni_ai,Cena) then begin
        if TekocaValuta<>Valuta then begin
          TekocaValuta:=Valuta;
        end;
        DlgDodatneStoritve.DatBiva_do:=sqlGostiODHOD.AsDateTime;
        DlgDodatneStoritve.podatki1.Text:=sqlGostiIMEGOSTA.AsString;
        DlgDodatneStoritve.stsobe.Text:=sqlGostiSOBA.AsString;
        dlgDodajStoritev.VrstaStoritve:=VrstaStor;
        dlgDodajStoritev.StoritevId:=Stor;
        dlgDodajStoritev.CenikAi:=Ceni_ai;
        dlgDodajStoritev.cenaZaVnos:=Cena;
        dlgDodajStoritev.NazivGost:=sqlGostiIMEGOSTA.AsString;
        dlgDodajStoritev.StrMesto := TekociObrat;
        dlgDodajStoritev.NoviVpis := true;
        dlgDodajStoritev.Zapisi := true;
        dlgDodajStoritev.Prijavljen := sqlGostiPRIJAVLJEN.AsString;
        dlgDodajStoritev.JeFiktivna := false; //VrstaProstora(ObratId,SobaId) <> 0;
        dlgDodajStoritev.JeAuto := false; 
        dlgDodajStoritev.showmodal;
        //dlgDodajStoritev.JeFiktivna := false;
        PostaviStoritve;
      end;
    end;
  finally
    DlgDodatneStoritve.Free;
    DlgDodatneStoritve:=Nil;
    DlgDodajStoritev.Free;
    DlgDodajStoritev:=Nil;
  end;
end;

procedure TfrmPodatkiSobe.SpremeniNacinObracunaDajatvam(P_Id : integer; D_od,D_do : TDateTime; novzapis:string);
var
  dmSQL1:TdmSql;
  ZapisiOK : boolean;
  TT_ZAV_str : string;

  procedure RazbijStritve;
  var
    Stavek : string;
    Pozicija : integer;
  begin
    Pozicija := SteviloPremestitev(P_Id);
    Stavek :=
      'insert into PREMESTITEV '+
      '       (PRIJAVA_ID, '+
      '       PREMESTITEV_ID, '+
      '       OBRAT_ID, '+
      '       VRSTA_PROSTORA, '+
      '       TIP_PROSTOR_ID, '+
      '       PROSTOR_ID, '+
      '       STATUS, '+
      '       DAT_ZAC, '+
      '       DAT_KON, '+
      '       VRSTA_STORITVE, '+
      '       STORITEV_ID, '+
      '       CENIK_AI, '+
      '       CENA_SIT, '+
      '       CENA_VLT, '+
      '       JEZIKOVNA_SKUPINA, '+
      '       VALUTA_ID, '+
      '       POPUST_ID, '+
      '       POPUST_ODS, '+
      '       AG_POPUST_ID, '+
      '       AG_POPUST_ODS, '+
      '       DAT_PLACILO, '+
      '       PRIJAVLJEN, '+
      '       KOLICINA, '+
      '       IZPIS_DANE, '+
      '       NAC_OBR_STORITEV, '+
      '       RACUN_ID_PLACILO, '+
      '       RACUN_ZAP_PLACILO, '+
      '       POGODBA_ID, '+
      '       OSEBA_ID, '+
      '       OBLIKA_STORITVE, '+
      '       RECEPTOR_ID) '+
      '( '+
      'SELECT PR.PRIJAVA_ID, '+
      '       rownum + '+IntToStr(Pozicija)+' PREMESTITEV_ID, '+
      '       PR.OBRAT_ID, '+
      '       PR.VRSTA_PROSTORA, '+
      '       PR.TIP_PROSTOR_ID, '+
      '       PR.PROSTOR_ID, '+
      '       case when case when DATUM.D2>trunc(PR.DAT_KON) then trunc(PR.DAT_KON) else DATUM.D2 end < trunc(sysdate) then ''N'' '+
      '            when case when DATUM.D1<trunc(PR.DAT_ZAC) then trunc(PR.DAT_ZAC) else DATUM.D1 end > trunc(sysdate) then ''B''  '+
      '            else ''A'' end STATUS, '+
      '       case when DATUM.D1<trunc(PR.DAT_ZAC) then trunc(PR.DAT_ZAC) else DATUM.D1 end DAT_ZAC, '+
      '       case when DATUM.D2>trunc(PR.DAT_KON) then trunc(PR.DAT_KON) else DATUM.D2 end DAT_KON, '+
      '       PR.VRSTA_STORITVE, '+
      '       PR.STORITEV_ID, '+
      '       PR.CENIK_AI, '+
      '       PR.CENA_SIT, '+
      '       PR.CENA_VLT, '+
      '       PR.JEZIKOVNA_SKUPINA, '+
      '       PR.VALUTA_ID, '+
      '       PR.POPUST_ID, '+
      '       PR.POPUST_ODS, '+
      '       PR.AG_POPUST_ID, '+
      '       PR.AG_POPUST_ODS, '+
      '       PR.DAT_PLACILO, '+
      '       PR.PRIJAVLJEN, '+
      '       PR.KOLICINA, '+
      '       PR.IZPIS_DANE, '+
      '       PR.NAC_OBR_STORITEV, '+
      '       PR.RACUN_ID_PLACILO, '+
      '       PR.RACUN_ZAP_PLACILO, '+
      '       PR.POGODBA_ID, '+
      '       PR.OSEBA_ID, '+
      '       PR.OBLIKA_STORITVE, '+
      '       PR.RECEPTOR_ID '+
      '  FROM PREMESTITEV PR, STORITEV S,  '+
      '       (select PRIJAVA_ID, trunc(DAT_ZAC) D1, trunc(DAT_KON) D2 from PREMESTITEV  '+
      '        where VRSTA_STORITVE = 3) DATUM '+
      ' WHERE DATUM.PRIJAVA_ID = PR.PRIJAVA_ID '+
      '       AND DATUM.D1 < trunc(PR.DAT_KON)-1 AND DATUM.D2 > trunc(PR.DAT_ZAC) '+
      '       AND S.KRITERIJ_ID_1 '+TT_ZAV_str+' ('+Kriterij_TT_prm+') '+
      '       AND PR.VRSTA_STORITVE = S.VRSTA_STORITVE '+
      '       AND PR.STORITEV_ID = S.STORITEV_ID '+
      '       AND PR.VRSTA_STORITVE = 4 '+
      '       AND PR.PRIJAVA_ID = '+IntToStr(P_id) +
      ') ';


    dmsql.exec(Stavek,'dbrecepc');


    Stavek :=
      'delete from PREMESTITEV '+
      'where PRIJAVA_ID = '+IntToStr(P_id) +
      '  AND PREMESTITEV_ID in ( '+
        'select PREMESTITEV_ID from PREMESTITEV PR, STORITEV S '+
        'where  S.KRITERIJ_ID_1 '+TT_ZAV_str+' ('+Kriterij_TT_prm+') '+
        '       AND PR.VRSTA_STORITVE = S.VRSTA_STORITVE '+
        '       AND PR.STORITEV_ID = S.STORITEV_ID '+
        '       AND PR.PREMESTITEV_ID <= '+IntToStr(Pozicija) +
        '       AND PR.VRSTA_STORITVE = 4 '+
        '       AND PR.PRIJAVA_ID = '+IntToStr(P_id) +')';

    dmsql.exec(Stavek,'dbrecepc');

  end;

  procedure ObdelajDajatve;
  begin
    dmSQL1.Query('select distinct PR.STORITEV_ID '+
                 ' from PREMESTITEV PR, STORITEV S '+
                ' where S.KRITERIJ_ID_1 '+TT_ZAV_str+' ('+Kriterij_TT_prm+') '+
                  ' AND PR.VRSTA_STORITVE = S.VRSTA_STORITVE '+
                  ' AND PR.STORITEV_ID = S.STORITEV_ID '+
                  ' AND PR.VRSTA_STORITVE = 4 '+
                  ' AND PR.PRIJAVA_ID = '+IntToStr(P_id)+
                  ' AND trunc(PR.DAT_KON) > '+FormatSQLDate(D_od) +
                  ' AND trunc(PR.DAT_ZAC) < '+FormatSQLDate(D_do), 'dbRecepc');

    ZapisiOK := true;
    while not dmSQL1.SQL.EOF do begin

      dmSQL.Query('select PR.PREMESTITEV_ID, PR.STORITEV_ID,trunc(PR.DAT_ZAC) DAT_ZAC, trunc(PR.DAT_KON) DAT_KON '+
                 ' from PREMESTITEV PR '+
                ' where PR.STORITEV_ID = '+IntToStr(dmSQL1.SQL.FieldByName('STORITEV_ID').AsInteger)+
                  ' AND PR.VRSTA_STORITVE = 4 '+
                  ' AND PR.PRIJAVA_ID = '+IntToStr(P_id)+
                  ' AND ((trunc(PR.DAT_ZAC) = '+FormatSQLDate(D_od) + ' AND trunc(PR.DAT_KON) <= '+FormatSQLDate(D_do)+')'+
                  '   OR (trunc(PR.DAT_ZAC) >= '+FormatSQLDate(D_od)+ ' AND trunc(PR.DAT_KON) = '+FormatSQLDate(D_do) +'))', 'dbRecepc');
      if dmSQL.Prazno OR (dmSQL.SQL.FieldByName('STORITEV_ID').AsInteger<>dmSQL1.SQL.FieldByName('STORITEV_ID').AsInteger) then
        ZapisiOK := false;

      dmSQL1.SQL.Next;
    end;

    if not ZapisiOK then
      RazbijStritve;

    dmSQL1.SQL.First;
    while not dmSQL1.SQL.EOF do begin

      dmSQL.Query('select PR.PREMESTITEV_ID, PR.STORITEV_ID,trunc(PR.DAT_ZAC) DAT_ZAC, trunc(PR.DAT_KON) DAT_KON, PR.RACUN_ID_PLACILO '+
                 ' from PREMESTITEV PR '+
                ' where PR.STORITEV_ID = '+IntToStr(dmSQL1.SQL.FieldByName('STORITEV_ID').AsInteger)+
                  ' AND PR.VRSTA_STORITVE = 4 '+
                  ' AND PR.PRIJAVA_ID = '+IntToStr(P_id)+
                  ' AND ((trunc(PR.DAT_ZAC) = '+FormatSQLDate(D_od) + ' AND trunc(PR.DAT_KON) <= '+FormatSQLDate(D_do)+')'+
                  '   OR (trunc(PR.DAT_ZAC) >= '+FormatSQLDate(D_od)+ ' AND trunc(PR.DAT_KON) = '+FormatSQLDate(D_do) +'))', 'dbRecepc');

      if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('STORITEV_ID').AsInteger=dmSQL1.SQL.FieldByName('STORITEV_ID').AsInteger) AND
         (dmSQL.SQL.FieldByName('RACUN_ID_PLACILO').AsInteger=0) then
        SpremeniNacinObracunaStoritvi(P_id,dmSQL.SQL.FieldByName('PREMESTITEV_ID').AsInteger,novzapis);

      dmSQL1.SQL.Next;
    end;

  end;

begin
  dmSQL1:=TdmSql.Create(self);

  TT_ZAV_str := ' IN ';
  ObdelajDajatve;

  TT_ZAV_str := ' NOT IN ';
  ObdelajDajatve;

  dmSQL1.Free;
  dmSQL1:=Nil;

end;


procedure TfrmPodatkiSobe.btnSpremStorClick(Sender: TObject);
var sifraPogodbe,vrstastor,stor,ceni_ai,PremestitevId,PrijavaId,Valuta:integer;
    cena:double;
    datum:TdateTime;
    Tekst, novzapis:string;
begin
  if (not btnSpremStor.Enabled) OR
//     (cdsStor_prikaz.fieldbyname('VRSTA_STORITVE').asinteger<4) OR
     (sqlGostiPRIJAVLJEN.AsString<>'D') OR
     (cdsStor_prikazIZPIS_DANE.AsInteger = 1) then Exit;

  PrijavaId:=cdsStor_prikaz.fieldbyname('PRIJAVA_ID').asinteger;
  PremestitevId:=cdsStor_prikaz.fieldbyname('PREMESTITEV_ID').asinteger;

  if StatusObdelaveGostaOK(PrijavaId) then begin
    {sprememba nacina obracuna}
    if cdsStor_prikaz.fieldbyname('RACUN_ID_PLACILO').asinteger=0 then begin

      if (cdsStor_prikaz.fieldbyname('OBLIKA_STORITVE').asinteger=1) AND
         (cdsStor_prikaz.fieldbyname('DatumDo').AsDateTime>=Date) then begin

        try
          if DlgDodatneStoritve = nil then begin
             DlgDodatneStoritve:=TDlgDodatneStoritve.create(self);
             Prevedi_formo(11, DlgDodatneStoritve);
          end;
          if DlgDodajStoritev = nil then begin
             DlgDodajStoritev:=TDlgDodajStoritev.create(self);
             Prevedi_formo(11, DlgDodajStoritev);
          end;

          {!!!}
          DlgDodatneStoritve.DatBiva_do:=sqlGostiODHOD.AsDateTime;
          dlgDodajStoritev.VrstaStoritve:=cdsStor_prikaz.fieldbyname('VRSTA_STORITVE').asinteger;
          dlgDodajStoritev.StoritevId:=cdsStor_prikaz.fieldbyname('STORITEV').asinteger;
          dlgDodajStoritev.cenaZaVnos:=cdsStor_prikaz.fieldbyname('CENA').asinteger;
          TekocaValuta:=cdsStor_prikaz.fieldbyname('VALUTA_ID').asinteger;
          dlgDodajStoritev.kolicina.text:=cdsStor_prikaz.fieldbyname('KOLICINA').AsString;
          dlgDodajStoritev.obracun.ItemIndex:=cdsStor_prikaz.fieldbyname('NAC_OBR').asinteger;
          dlgDodajStoritev.edDatumOd.Text := DateToStr(Int(cdsStor_prikaz.fieldbyname('Datum').AsDateTime));
          dlgDodajStoritev.edDatumDo.Text := cdsStor_prikaz.fieldbyname('DatumDo').AsString;
          dlgDodajStoritev.StrMesto:=sqldodstor.fieldbyname('OSEBA_ID').asinteger;
          dlgDodajStoritev.Prijavljen := sqlGostiPRIJAVLJEN.AsString;

          TekocaPrijava := PrijavaId;
          TekocaPremestitev := PremestitevId;

          dlgDodajStoritev.Zapisi := true;
          dlgDodajStoritev.NoviVpis := false;
          dlgDodajStoritev.JeFiktivna := false; //VrstaProstora(ObratId,SobaId) <> 0;
          dlgDodajStoritev.JeAuto := false;

          if dlgDodajStoritev.showmodal = mrOK then begin
            dmKronologija.VpisiKronologijo(Tekociobrat,Tekocaoseba,now,
                 'SPREMEMBA DODATNE STORITVE, -P:'+IntToStr(PrijavaId)+
                 ' -'+sqlGostiIMEGOSTA.AsString+' -S:'+cdsStor_prikaz.fieldbyname('NAZIV').asString);
            PostaviStoritve;
            cdsStor_prikaz.Locate('PRIJAVA_ID;PREMESTITEV_ID',VarArrayOf([PrijavaId,PremestitevId]),[]);
          end;

        finally
          DlgDodatneStoritve.Free;
          DlgDodatneStoritve:=Nil;
          DlgDodajStoritev.Free;
          DlgDodajStoritev:=Nil;
        end;

      end

      else if (cdsStor_prikaz.fieldbyname('VRSTA_STORITVE').asinteger = 3) AND
              (Int(cdsStor_prikaz.fieldbyname('Datum').AsDateTime)+1 <> cdsStor_prikaz.fieldbyname('DatumDo').AsDateTime) then begin

        try
          if DlgDodatneStoritve = nil then begin
             DlgDodatneStoritve:=TDlgDodatneStoritve.create(self);
             Prevedi_formo(11, DlgDodatneStoritve);
          end;
          if DlgDodajStoritev = nil then begin
             DlgDodajStoritev:=TDlgDodajStoritev.create(self);
             Prevedi_formo(11, DlgDodajStoritev);
          end;

          {!!!}
          DlgDodatneStoritve.DatBiva_od:=Int(cdsStor_prikaz.fieldbyname('Datum').AsDateTime);
          DlgDodatneStoritve.DatBiva_do:=cdsStor_prikaz.fieldbyname('DatumDo').AsDateTime;
          dlgDodajStoritev.VrstaStoritve:=cdsStor_prikaz.fieldbyname('VRSTA_STORITVE').asinteger;
          dlgDodajStoritev.StoritevId:=cdsStor_prikaz.fieldbyname('STORITEV').asinteger;
          dlgDodajStoritev.cenaZaVnos:=cdsStor_prikaz.fieldbyname('CENA').asinteger;
          TekocaValuta:=cdsStor_prikaz.fieldbyname('VALUTA_ID').asinteger;
          dlgDodajStoritev.kolicina.text:=cdsStor_prikaz.fieldbyname('KOLICINA').AsString;
          dlgDodajStoritev.obracun.ItemIndex:=cdsStor_prikaz.fieldbyname('NAC_OBR').asinteger;
          dlgDodajStoritev.edDatumOd.Text := DateToStr(Int(cdsStor_prikaz.fieldbyname('Datum').AsDateTime));
          dlgDodajStoritev.edDatumDo.Text := cdsStor_prikaz.fieldbyname('DatumDo').AsString;
          dlgDodajStoritev.StrMesto:=sqldodstor.fieldbyname('OSEBA_ID').asinteger;
          dlgDodajStoritev.Prijavljen := sqlGostiPRIJAVLJEN.AsString;

          TekocaPrijava := PrijavaId;
          TekocaPremestitev := PremestitevId;

          dlgDodajStoritev.Zapisi := true;
          dlgDodajStoritev.NoviVpis := false;
          dlgDodajStoritev.JeFiktivna := false; //VrstaProstora(ObratId,SobaId) <> 0;
          dlgDodajStoritev.JeAuto := false;

          if dlgDodajStoritev.showmodal = mrOK then begin
            if dlgDodajStoritev.obracun.ItemIndex<>cdsStor_prikaz.fieldbyname('NAC_OBR').asinteger then begin
              if cdsStor_prikaz.fieldbyname('NAC_OBR').asinteger=0 then novzapis:='1'
                                                               else novzapis:='0';
              if cdsStor_prikaz.fieldbyname('VRSTA_STORITVE').asinteger = 3 then begin
                SpremeniNacinObracunaPaketnimStoritvam(PrijavaId,
                                                       cdsStor_prikaz.fieldbyname('CENIK_AI').asinteger,
                                                       dlgDodajStoritev.Dat1, dlgDodajStoritev.Dat2,
                                                       dlgDodajStoritev.NacObr);
                                                       {Int(cdsStor_prikaz.fieldbyname('Datum').AsDateTime),
                                                       cdsStor_prikaz.fieldbyname('DatumDo').AsDateTime,
                                                       novzapis);}

                if BivanjeTTProstiRac_prm then
                  SpremeniNacinObracunaDajatvam(PrijavaId,
                                                dlgDodajStoritev.Dat1, dlgDodajStoritev.Dat2,
                                                dlgDodajStoritev.NacObr);
                                                {Int(cdsStor_prikaz.fieldbyname('Datum').AsDateTime),
                                                cdsStor_prikaz.fieldbyname('DatumDo').AsDateTime,
                                                dlgDodajStoritev.NacObr);}
              end;

              dmKronologija.VpisiKronologijo(Tekociobrat,Tekocaoseba,now,
                   'SPREMEMBA NAC_OBR NA '+novzapis+', -P:'+IntToStr(PrijavaId)+
                   ' -'+sqlGostiIMEGOSTA.AsString+' -S:'+cdsStor_prikaz.fieldbyname('NAZIV').asString);
              PostaviStoritve;
              cdsStor_prikaz.Locate('PRIJAVA_ID;PREMESTITEV_ID',VarArrayOf([PrijavaId,PremestitevId]),[]);
            end;
          end;

        finally
          DlgDodatneStoritve.Free;
          DlgDodatneStoritve:=Nil;
          DlgDodajStoritev.Free;
          DlgDodajStoritev:=Nil;
        end;

      end

      else begin

        if Prevedi_prm then
          Tekst := 'PROMJENITI NAÈIN OBRAÈUNAVANJA USLUGE?'
        else
          Tekst := 'SPREMENIM NAÈIN OBRAÈUNA STORITVE?';

        if MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrYes then begin
          if cdsStor_prikaz.fieldbyname('NAC_OBR').asinteger=0 then novzapis:='1'
                                                           else novzapis:='0';

          SpremeniNacinObracunaStoritvi(PrijavaId,PremestitevId,novzapis);
          if cdsStor_prikaz.fieldbyname('VRSTA_STORITVE').asinteger = 3 then begin
            SpremeniNacinObracunaPaketnimStoritvam(PrijavaId,
                                                   cdsStor_prikaz.fieldbyname('CENIK_AI').asinteger,
                                                   Int(cdsStor_prikaz.fieldbyname('Datum').AsDateTime),
                                                   cdsStor_prikaz.fieldbyname('DatumDo').AsDateTime,
                                                   novzapis);

            if BivanjeTTProstiRac_prm then
              SpremeniNacinObracunaDajatvam(PrijavaId,
                                            Int(cdsStor_prikaz.fieldbyname('Datum').AsDateTime),
                                            cdsStor_prikaz.fieldbyname('DatumDo').AsDateTime,
                                            novzapis);
          end;

          dmKronologija.VpisiKronologijo(Tekociobrat,Tekocaoseba,now,
               'SPREMEMBA NAC_OBR NA '+novzapis+', -P:'+IntToStr(PrijavaId)+
               ' -'+sqlGostiIMEGOSTA.AsString+' -S:'+cdsStor_prikaz.fieldbyname('NAZIV').asString);
          PostaviStoritve;
          cdsStor_prikaz.Locate('PRIJAVA_ID;PREMESTITEV_ID',VarArrayOf([PrijavaId,PremestitevId]),[]);
        end;
      end;
    end
    else begin
      if Prevedi_prm then
        Tekst := 'Uslugu veè obuhvaèa raèun, promjena nije dozvoljena!'
      else
        Tekst := 'Storitev je že zajeta v raèunu, ni je možno spreminjati!';
      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
    end;
  end;

end;

function StornoHotelKredit : boolean;
begin
  Result := StornoHotelKredit_prm AND PrivilegijXX_OK;
end;

procedure TfrmPodatkiSobe.btnBrisanjeStorClick(Sender: TObject);
var
  PremestitevId,PrijavaId, VrstaStor,Stor : Integer;
  Tekst : string;
  OK : boolean;

  procedure ZapisiProtiknjizbo;
  var
    SifraPogodbe, ID : integer;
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

      TekocaPrijava := PrijavaId;
      SifraPogodbe:=cdsStor_prikaz.fieldbyname('POGODBA_ID').asinteger;

      DlgDodatneStoritve.DatBiva_do:=sqlGostiODHOD.AsDateTime;
      DlgDodatneStoritve.podatki1.Text:=sqlGostiIMEGOSTA.AsString;
      DlgDodatneStoritve.stsobe.Text:=sqlGostiSOBA.AsString;
      dlgDodajStoritev.VrstaStoritve:=VrstaStor;
      dlgDodajStoritev.StoritevId:=Stor;
      dlgDodajStoritev.CenikAi:=cdsStor_prikaz.fieldbyname('CENIK_AI').asinteger;
      dlgDodajStoritev.CenaZaVnos:=cdsStor_prikaz.fieldbyname('CENA_SIT').AsFloat ;
      dlgDodajStoritev.KolicinaS := -cdsStor_prikaz.fieldbyname('KOLICINA').asinteger;
      TekocaValuta := cdsStor_prikaz.fieldbyname('VALUTA_ID').asinteger;
      dlgDodajStoritev.NazivGost:=sqlGostiIMEGOSTA.AsString;
      dlgDodajStoritev.StrMesto := cdsStor_prikaz.fieldbyname('OSEBA_ID').asinteger;
      dlgDodajStoritev.NoviVpis := true;
      dlgDodajStoritev.Zapisi := true;
      dlgDodajStoritev.Prijavljen := sqlGostiPRIJAVLJEN.AsString;
      dlgDodajStoritev.JeFiktivna := false; //VrstaProstora(ObratId,SobaId) <> 0;
      dlgDodajStoritev.JeAuto := true;
      TekocaPremestitev := 0;
      dlgDodajStoritev.showmodal;
      //dlgDodajStoritev.JeFiktivna := false;

      if (PremestitevId <> TekocaPremestitev) AND (TekocaPremestitev<>0) AND
         (  ((cdsStor_prikazOBLIKA_STORITVE.asinteger=0) AND
             (dlgDodajStoritev.KolicinaS=-cdsStor_prikaz.fieldbyname('KOLICINA').asinteger)) OR
            ((cdsStor_prikazOBLIKA_STORITVE.asinteger=1) AND (cdsStor_prikazSTATUS.AsString='N') AND
             (dlgDodajStoritev.KolicinaS=-cdsStor_prikaz.fieldbyname('KOLICINA').asinteger))
         )   then begin

        ID :=SteviloProtiknjizb(PrijavaId)-1;
//      DAT_PLACILO RACUN_ID_PLACILO RACUN_ZAP_PLACILO
        dmsql.exec('UPDATE PREMESTITEV SET RACUN_ZAP_PLACILO='+IntToStr(ID)+
                                          ', DAT_PLACILO='+FormatSQLDateTime(Now)+
                      ' WHERE PRIJAVA_ID='+IntToStr(PrijavaId)+
                        ' AND PREMESTITEV_ID in ('+IntToStr(PremestitevId)+','+IntToStr(TekocaPremestitev)+')','DBRECEPC');

      end;

      PostaviStoritve;
      cdsStor_prikaz.Locate('PRIJAVA_ID;PREMESTITEV_ID',VarArrayOf([PrijavaId,PremestitevId]),[]);

    finally
      DlgDodatneStoritve.Free;
      DlgDodatneStoritve:=Nil;
      DlgDodajStoritev.Free;
      DlgDodajStoritev:=Nil;
    end;
  end;

begin
  if (not btnBrisanjeStor.Enabled) OR
     (cdsStor_prikaz.fieldbyname('VRSTA_STORITVE').asinteger<=4) OR
     ((cdsStor_prikaz.fieldbyname('VRSTA_STORITVE').asinteger in [8,10]) and (not Ticketing_prm) and (not StornoHotelKredit)) OR
     ((cdsStor_prikaz.fieldbyname('VRSTA_STORITVE').asinteger in [7]) and (cdsStor_prikazRECEPTOR_ID.AsInteger=0) and (not StornoHotelKredit)) OR
     (cdsStor_prikaz.fieldbyname('RACUN_ZAP_PLACILO').asinteger < 0)  then
     Exit;

  PrijavaId:=cdsStor_prikaz.fieldbyname('PRIJAVA_ID').asinteger;
  PremestitevId:=cdsStor_prikaz.fieldbyname('PREMESTITEV_ID').asinteger;
  DatumObracuna := DatumZadnjegaObracuna(TekociObrat);

  if StatusObdelaveGostaOK(PrijavaId) then begin

//-----------

    PremestitevId:=cdsStor_prikaz.fieldbyname('PREMESTITEV_ID').asinteger;
    Stor:=cdsStor_prikaz.fieldbyname('STORITEV').asinteger;
    VrstaStor:=cdsStor_prikaz.fieldbyname('VRSTA_STORITVE').asinteger;

    if (cdsStor_prikaz.fieldbyname('DATUM').value>DatumObracuna) AND
       (cdsStor_prikaz.fieldbyname('RACUN_ID_PLACILO').asinteger=0) then begin

      if ( (cdsStor_prikazRECEPTOR_ID.AsInteger<>0) OR
           ((cdsStor_prikazRECEPTOR_ID.AsInteger=0) AND BrisiAvtoDS_prm)
          )  AND
         ( cdsStor_prikazIZPIS_DANE.AsInteger = 0
          ) AND
         ( {( ((VrstaStor=5)or(VrstaStor=6)) and (Recepc_Zdrav_prm<>'Z')
            ) OR
           ( (VrstaStor=7) and (Recepc_Zdrav_prm='Z')
            ) OR}
           ( VrstaStor in [5,6,7,Paketi,11,12]
            ) OR
           ( (VrstaStor=8) and (Ticketing_prm)
            )
          ) then begin

        if Prevedi_prm then
          Tekst := 'Potvrdi brisanje usluge'
        else
          Tekst := 'Odstranim izbrano storitev?';

        if MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrYes then begin

          OK := true;
          if VrstaStor=5 then
            OK := DlgDodajStoritev.PobrisiWlan_Stor(PrijavaId,PremestitevId);

          if OK then begin
            BrisiDolocenoStoritev(PrijavaId,PremestitevId);
            dmKronologija.VpisiKronologijo (Tekociobrat,Tekocaoseba,now,
                'BRISANJE DODATNE STORITVE  -P:'+IntToStr(PrijavaId)+
                 ' -'+sqlGostiIMEGOSTA.AsString+' -S:'+cdsStor_prikaz.fieldbyname('NAZIV').asString);
            PostaviStoritve;
          end;
        end;

      end
      else begin
        if Prevedi_prm then
          Tekst := 'Usluga je automatsko poknjižena! Brisanje nije dozvoljeno!'+#13+#13+
                   'Dali želite upis STORNO?'+#13
        else
          Tekst := 'Storitev ni dodatna-enostavna, ni je moè zbrisati!'+#13+#13+
                   'Ali želite zapisati protiknjižbo izbani storitvi?'+#13;

        if MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0) = mrYes then
          ZapisiProtiknjizbo;
      end;
    end
    else if (cdsStor_prikaz.fieldbyname('RACUN_ID_PLACILO').asinteger<>0) OR
            (cdsStor_prikaz.fieldbyname('CENA_SIT').AsFloat * cdsStor_prikaz.fieldbyname('KOLICINA').asinteger < 0) then begin
      Tekst := 'Brisanje storitve ni dovoljeno!';
      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
    end
    else begin
      if Prevedi_prm then
        Tekst := 'Napravljen je veè dnevni obraèun! Brisanje nije dozvoljeno!'+#13+#13+
                 'Dali želite upis STORNO?'+#13
      else
        Tekst := 'Storitev je že obraèunana,  brisanje ni dovoljeno!'+#13+#13+
                 'Ali želite zapisati protiknjižbo izbani storitvi?'+#13;

      if MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0) = mrYes then
        ZapisiProtiknjizbo;
    end;



//-----------

(*
    if Prevedi_prm then
      Tekst := 'Potvrdi brisanje usluge'
    else
      Tekst := 'Odstranim izbrano storitev?';

    if MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrYes then
      if (cdsStor_prikaz.fieldbyname('DATUM').value>DatumObracuna) AND
         (cdsStor_prikaz.fieldbyname('RACUN_ID_PLACILO').asinteger=0) then begin

        PremestitevId:=cdsStor_prikaz.fieldbyname('PREMESTITEV_ID').asinteger;
        Stor:=cdsStor_prikaz.fieldbyname('STORITEV').asinteger;
        VrstaStor:=cdsStor_prikaz.fieldbyname('VRSTA_STORITVE').asinteger;

        if ( (cdsStor_prikazRECEPTOR_ID.AsInteger<>0) OR
             ((cdsStor_prikazRECEPTOR_ID.AsInteger=0) AND BrisiAvtoDS_prm)
            )  AND
           ( cdsStor_prikazIZPIS_DANE.AsInteger = 0
            ) AND
           ( {( ((VrstaStor=5)or(VrstaStor=6)) and (Recepc_Zdrav_prm<>'Z')
              ) OR
             ( (VrstaStor=7) and (Recepc_Zdrav_prm='Z')
              ) OR}
             ( VrstaStor in [5,6,7]
              ) OR
             ( (VrstaStor=8) and (Ticketing_prm)
              )
            ) then begin
          BrisiDolocenoStoritev(PrijavaId,PremestitevId);
          dmKronologija.VpisiKronologijo (Tekociobrat,Tekocaoseba,now,
              'BRISANJE DODATNE STORITVE  -P:'+IntToStr(PrijavaId)+
               ' -'+sqlGostiIMEGOSTA.AsString+' -S:'+cdsStor_prikaz.fieldbyname('NAZIV').asString);
          PostaviStoritve;

        end
        else begin
          if Prevedi_prm then
            Tekst := 'Usluga je automatsko poknjižena! Brisanje nije dozvoljeno!'
          else
            Tekst := 'Storitev ni dodatna-enostavna, ni je moè zbrisati!';

          MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
        end;
      end
      else begin
        if Prevedi_prm then
          Tekst := 'Napravljen je veè dnevni obraèun! Brisanje nije dozvoljeno!'
        else
          Tekst := 'Storitev je že obraèunana, ni je moè zbrisati!';

        MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
      end;  *)
  end;
end;

procedure TfrmPodatkiSobe.btnTelefonClick(Sender: TObject);
begin
  try
    if frmImpulziDS = nil then begin
      frmImpulziDS:=TfrmImpulziDS.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmImpulziDS');
      Prevedi_formo(12, frmImpulziDS);
    end;

    if cbVsiGosti.Checked then
      sqlGosti.First;
    TekocaPrijava:=sqlGostiPRIJAVA.AsInteger;

    frmImpulziDS.Prijavljen := sqlGostiPRIJAVLJEN.AsString;
    frmImpulziDS.ObdelajImpulze_Prijava(sqlGostiSOBA.AsInteger,TekocaPrijava,sqlGostiIMEGOSTA.AsString);
    PostaviStoritve;
  finally
    frmImpulziDS.Free;
    frmImpulziDS:=Nil;
  end;
end;


procedure TfrmPodatkiSobe.btnOdjavaModulClick(Sender: TObject);
begin
  frmOdjava.ShowModal;

  if PostaviGosteOK then
    PostaviStoritve
  else
    Close;
end;

procedure TfrmPodatkiSobe.btnOdjavaClick(Sender: TObject);
var
  GostId : double;
begin
  if cbVsiGosti.Checked then
    GostId := 0
  else
    GostId := sqlGostiGOST.Value;

  frmOdjava.DirektnaOdjavaSobe(SobaId,GostId);

  if PostaviGosteOK then
    PostaviStoritve
  else
    Close;
end;

procedure TfrmPodatkiSobe.btnDeljeniClick(Sender: TObject);
var
  GostId : double;
begin
  if cbVsiGosti.Checked then
    GostId := 0
  else
    GostId := sqlGostiGOST.Value;

  frmOdjava.DirektnoDeljeniSobe(SobaId,GostId);

  if PostaviGosteOK then
    PostaviStoritve
  else
    Close;
end;

procedure TfrmPodatkiSobe.btnPosamStorClick(Sender: TObject);
var
  GostId : double;
begin
  if cbVsiGosti.Checked then
    GostId := 0
  else
    GostId := sqlGostiGOST.Value;

  frmOdjava.DirektnoPosameznaStorSobe(SobaId,GostId);
  PostaviStoritve;
end;

procedure TfrmPodatkiSobe.btnProstiClick(Sender: TObject);
var
  GostId : double;
begin
  if cbVsiGosti.Checked then
    GostId := 0
  else
    GostId := sqlGostiGOST.Value;

  frmOdjava.DirektniProstiSobe(SobaId,GostId);
  PostaviStoritve;
end;

procedure TfrmPodatkiSobe.btnInfoClick(Sender: TObject);
var
  GostId : double;
begin
  if cbVsiGosti.Checked then
    GostId := 0
  else
    GostId := sqlGostiGOST.Value;

  frmOdjava.DirektnoInfoRacunSobe(SobaId,GostId,JeIndividualni);

  if PostaviGosteOK then
    PostaviStoritve
  else
    Close;
end;


procedure TfrmPodatkiSobe.FormCreate(Sender: TObject);
begin
  if DefaultZaseda_prm = '' then begin
    Label20.Visible := false;
    ALI_ZASEDA_LEZ.Visible := false;
  end;

  btnPayTV.Visible := CheckPYTV_prm=1;
  btnCNS.Visible := CheckCNS_prm=1;

  if (CheckCNS_prm=1) AND (CheckPYTV_prm=1) then begin
    Label2.Top := 2;
    SumSob.Top := 2;
    btnPodatGosta.Top := 17;
    btnVsebinaGosta.Top := 42;
    btnPayTV.Top := 67;
    btnCNS.Top := 92;
  end
  else begin
    Label2.Top := 8;
    SumSob.Top := 8;
    btnPodatGosta.Top := 29;
    btnVsebinaGosta.Top := 57;
    if CheckPYTV_prm=1 then
      btnPayTV.Top := 85;
    if CheckCNS_prm=1 then
      btnCNS.Top := 85;
  end;

  if MsSQL then begin
    sqlJaGosti.SQL.Text := sqlJaG_MsSQL.SQL.Text;
    sqlNeGosti.SQL.Text := sqlNeG_MsSQL.SQL.Text;
    sqlJaGosti_S.SQL.Text := sqlJaG_MsSQL.SQL.Text;
    sqlNeGosti_S.SQL.Text := sqlNeG_MsSQL.SQL.Text;
  end;

  SpeedButton1.Visible := FormSpremembe_prm;

  Button1.Visible := PrintObrazec_prm;
  SpeedButton4.Visible := SAVA_Tocka_prm;
  SpeedButton5.Visible := SAVA_Tocka_prm;

  if Recepcija_prm='HIT' then
    edOpomba.MaxLength := 150;

  if Prij_Dokument_prm then begin
    Panel5.Height := 162;
    Label36.Visible := true;
    DBLookupComboBox1.Visible := true;
    DBText4.Visible := true;
  end
  else begin
    Panel5.Height := 141;
    Label36.Visible := false;
    DBLookupComboBox1.Visible := false;
    DBText4.Visible := false;
  end;
end;

procedure TfrmPodatkiSobe.sqlGostiCalcFields(DataSet: TDataSet);
var
  Prva,VecSob : boolean;
  PogId : Integer;
begin
  if (not AutoCalcG) OR Inicializacija then exit;

  PogId := 0;

  if sqlGostiREZERVACIJA_ID.AsInteger <> 0 then begin
    try
      dmSQL.Query(KonvertSQL.Prevedi_SQL(
                  'select REZERVACIJA.POGODBA_ID, REZERVACIJA.NAR_PARTNER_ID, PARTNER.NAZIV, PLACILO.TIP_PLACILO,REZERVACIJA.DOKUMENT '+
                  'from REZERVACIJA,PLACILO,PARTNER '+
                  'where REZERVACIJA.NAR_PARTNER_ID=PARTNER.PARTNER_ID(+) '+
                   ' and REZERVACIJA.PLACILO_ID=PLACILO.TIP_PLACILO_ID(+) '+
                   ' and REZERVACIJA.REZERVACIJA_ID='+IntToStr(sqlGostiREZERVACIJA_ID.AsInteger)), 'dbRecepc');

      if not dmSQL.Prazno AND ((Trim(dmSQL.SQL.FieldByName('NAZIV').AsString)<>'')OR
                               (Trim(dmSQL.SQL.FieldByName('TIP_PLACILO').AsString)<>'')OR
                               (Trim(dmSQL.SQL.FieldByName('DOKUMENT').AsString)<>''))  then begin
        sqlGosti['Placilo'] := Trim(dmSQL.SQL.FieldByName('NAZIV').AsString) + ' ' +
                               Trim(dmSQL.SQL.FieldByName('TIP_PLACILO').AsString) + ' ' +
                               Trim(dmSQL.SQL.FieldByName('DOKUMENT').AsString);
        PogId := dmSQL.SQL.FieldByName('POGODBA_ID').AsInteger;
      end;


      if AvansJeRacun_prm then
        dmSQL.Query(KonvertSQL.Prevedi_SQL(
                              'select sum(KOLICINA*CENA_SIT) as ZNESEK from RACUN_STORITVE '+
                              ' where VEZA_ID in (select RACUN_ID from RACUNI_PLACILA where STATUS<>3 '+
                                                 ' and REZERVACIJA_ID='+IntToStr(sqlGostiREZERVACIJA_ID.AsInteger)+')'+
                              ' and STATUS<>3'), 'dbRecepc')
      else begin
        if PogId <> 0 then
          dmSQL.Query(KonvertSQL.Prevedi_SQL(
                      'select PLACILO.TIP_PLACILO, sum(RACUNI_PLACILA.DEVIZNI_ZNESEK) as ZNESEK, VALUTA.OZNAKA '+
                      'from RACUNI_PLACILA,PLACILO,VALUTA '+
                      'where RACUNI_PLACILA.TIP_PLACILO_ID=PLACILO.TIP_PLACILO_ID '+
                       ' and RACUNI_PLACILA.VALUTA_ID=VALUTA.VALUTA_ID '+
                       ' and RACUNI_PLACILA.RACUN_ID=0 '+
                       ' and RACUNI_PLACILA.STATUS<>3 '+
                       ' and (RACUNI_PLACILA.REZERVACIJA_ID='+IntToStr(sqlGostiREZERVACIJA_ID.AsInteger)+
                       '   or RACUNI_PLACILA.POGODBA_ID='+IntToStr(PogId)+')'+
                      ' group by PLACILO.TIP_PLACILO,VALUTA.OZNAKA'), 'dbRecepc')
        else
          dmSQL.Query(KonvertSQL.Prevedi_SQL(
                      'select PLACILO.TIP_PLACILO, sum(RACUNI_PLACILA.DEVIZNI_ZNESEK) as ZNESEK, VALUTA.OZNAKA '+
                      'from RACUNI_PLACILA,PLACILO,VALUTA '+
                      'where RACUNI_PLACILA.TIP_PLACILO_ID=PLACILO.TIP_PLACILO_ID '+
                       ' and RACUNI_PLACILA.VALUTA_ID=VALUTA.VALUTA_ID '+
                       ' and RACUNI_PLACILA.RACUN_ID=0 '+
                       ' and RACUNI_PLACILA.STATUS<>3 '+
                       ' and RACUNI_PLACILA.REZERVACIJA_ID='+IntToStr(sqlGostiREZERVACIJA_ID.AsInteger)+
                      ' group by PLACILO.TIP_PLACILO,VALUTA.OZNAKA'), 'dbRecepc');
      end;

      if not dmSQL.Prazno then begin   { PAZI NA VEC VRSTIC }
        if AvansJeRacun_prm then
          sqlGosti['Avans'] := FormatFloat('###,###,##0.00',dmSQL.SQL.FieldByName('ZNESEK').AsFloat)
        else
          sqlGosti['Avans'] := Trim(dmSQL.SQL.FieldByName('TIP_PLACILO').AsString) + '   ' +
                               FormatFloat('###,###,##0.00',dmSQL.SQL.FieldByName('ZNESEK').AsFloat)+ ' ' +
                               Trim(dmSQL.SQL.FieldByName('OZNAKA').AsString);
      end;

      if Trim(sqlGostiAvans.AsString) <> '' then begin
        dmSQL.Query(KonvertSQL.Prevedi_SQL(
                    'select DISTINCT PREMESTITEV.PROSTOR_ID '+
                    'from PRIJAVA,PREMESTITEV '+
                    'where PRIJAVA.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID '+
                     ' and PREMESTITEV.VRSTA_STORITVE=3 '+
                     ' and PREMESTITEV.STATUS='+#39+'A'+#39+
                     ' and PRIJAVA.PRIJAVLJEN='+#39+'D'+#39+
                     ' and PRIJAVA.REZERVACIJA_ID='+IntToStr(sqlGostiREZERVACIJA_ID.AsInteger)+
                    ' order by PREMESTITEV.PROSTOR_ID'), 'dbRecepc');

        VecSob := false;
        if (not dmSQL.Prazno) then begin
          sqlGosti['Veza'] :=  'Avans je vezan na veè sob: ';
          {sqlGosti['Veza'] :=  'Rezervacija je vezana na veè sob: ';}
          Prva := true;

          while not dmSQL.SQL.EOF do begin

            if (sqlGostiSOBA.AsInteger <> dmSQL.SQL.FieldByName('PROSTOR_ID').AsInteger) then
              VecSob := true;

            if Prva then
              sqlGosti['Veza'] := sqlGosti['Veza'] + IntToStr(dmSQL.SQL.FieldByName('PROSTOR_ID').AsInteger)
            else
              sqlGosti['Veza'] := sqlGosti['Veza'] + ', '+ IntToStr(dmSQL.SQL.FieldByName('PROSTOR_ID').AsInteger);

            Prva := false;

            dmSQL.SQL.Next
          end;

        end;
        if not VecSob then
          sqlGosti['Veza'] := '';

      end;
    except
    end;
  end;
end;

procedure TfrmPodatkiSobe.btnTiskajClick(Sender: TObject);
begin
  try
    if QRSaldoSobe = nil then begin
      QRSaldoSobe:=TQRSaldoSobe.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRSaldoSobe');
      Prevedi_formo(18, QRSaldoSobe);
    end;

    TiskajSaldoSobe;
  finally
    QRSaldoSobe.Free;
    QRSaldoSobe:=Nil;
  end;
end;

procedure TfrmPodatkiSobe.btnPodatGostaClick(Sender: TObject);
var
  OK : boolean;
begin
  dmGosti.aktivengost:=sqlGostiGOST.Value;
  dmGosti.tblgosti.Close;
  dmGosti.tblgosti.Open;

  dlgGosti.IzPrijave := true;
  OK := dlgGosti.spreminjanje;
  if OK OR HIT_GOST_prm then begin
    sqlGosti.Close;
    sqlGosti.Open;
  end;
end;

procedure TfrmPodatkiSobe.btnVsebinaGostaClick(Sender: TObject);
var Obrat_save,Obrat : integer;
    st_gosta : double;
begin
  try
    if frmZgodovinaGosta = nil then begin
      frmZgodovinaGosta:=TfrmZgodovinaGosta.create(self);
      Prevedi_formo(18, frmZgodovinaGosta);
    end;

    st_gosta := sqlGostiGOST.Value;
    frmZgodovinaGosta.ObdelajZgodovinoGosta(st_gosta);

  finally
    frmZgodovinaGosta.Free;
    frmZgodovinaGosta:=Nil;
  end;

{  try
    if DlgDodatneStoritve = nil then begin
       DlgDodatneStoritve:=TDlgDodatneStoritve.create(self);
       Prevedi_formo(11, DlgDodatneStoritve);
    end;

    Obrat_save := TekociObrat;
    if Recepcija_prm='HIT' then
      Obrat := TekociObrat
    else
      Obrat := 0;
    st_gosta := sqlGostiGOST.Value;
    if ListaPrijavGosta(Obrat,st_gosta,Tekocaprijava,TekociObrat) then begin
      TekocaValuta:=VodilnaValuta_prm;
      DatumCenika  := DatumAktualnegaCenika(TekociObrat);
      DlgDodatneStoritve.IzpisDodatnih:=False;
      DlgDodatneStoritve.Showmodal;
    end;
    TekociObrat := Obrat_save;

  finally
    DlgDodatneStoritve.Free;
    DlgDodatneStoritve:=Nil;
  end;  }
end;

procedure TfrmPodatkiSobe.btnPayTVClick(Sender: TObject);
begin
  if btnPayTV.Visible and btnPayTV.Enabled then begin

    if cbVsiGosti.Checked then
      sqlGosti.First;
    TekocaPrijava:=sqlGostiPRIJAVA.AsInteger;

    try
      if frmMailToPayTV = nil then begin
        frmMailToPayTV:=TfrmMailToPayTV.create(self);
        Prevedi_formo(18, frmMailToPayTV);
      end;

      frmMailToPayTV.SporociloToPayTV(SobaId,ObratId,TekocaPrijava, sqlGostiSKUPINA_ID.AsInteger,sqlGostiREZERVACIJA_ID.AsInteger);

    finally
      frmMailToPayTV.Free;
      frmMailToPayTV:=Nil;
    end;

    OznaciPayTV;
  end;
end;

procedure TfrmPodatkiSobe.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  try
    if frmPrenos.Visible then
      frmPrenos.Close;

    if g_ModulOpombe AND dlgOpombe.Visible then
      dlgOpombe.Close;

  except
  end;
end;

procedure TfrmPodatkiSobe.btnPrenosClick(Sender: TObject);
begin
  PrenosStoritve;
end;


procedure TfrmPodatkiSobe.OznaciPayTV;

  function SporociloOddano : boolean;
  begin
    Result := false;

    dmSQL.Query('select PRIJAVLJEN from TELPRIJ'+
                  ' where (PRIJAVLJEN = '+#39+'A'+#39+' or PRIJAVLJEN = '+#39+'X'+#39+')'+
                    ' and OBRAT_ID='+IntToStr(ObratId)+
                    ' and PROSTOR_ID='+IntToStr(SobaID), 'dbRecepc');

    Result := (not dmSQL.Prazno) AND
              ((dmSQL.SQL.FieldByName('PRIJAVLJEN').AsString = 'A') OR
               (dmSQL.SQL.FieldByName('PRIJAVLJEN').AsString = 'X'));
  end;

begin
  if btnPayTV.Visible then begin
    if SporociloOddano then begin
      btnPayTV.Caption := 'Pay TV     ';
      btnPayTV.Font.Color := clRed;
      btnPayTV.Font.Style := [fsBold];
    end
    else begin
      btnPayTV.Caption := 'Pay TV         ';
      btnPayTV.Font.Color := clWindowText;
      btnPayTV.Font.Style := [];
    end;
  end;
end;

procedure TfrmPodatkiSobe.btnCNSClick(Sender: TObject);
begin
  try
    if frmCNS = nil then begin
      frmCNS:=TfrmCNS.create(self);
      Prevedi_formo(18, frmCNS);
    end;

    frmCNS.PrikaziVrednostiCNS(SobaId,TekociObrat);
  finally
    frmCNS.Free;
    frmCNS:=Nil;
  end;
end;

procedure TfrmPodatkiSobe.edPosrednikKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var st_gosta : double;
    drzava : integer;
    naziv,naslov,kraj,rojen,opomba,spol,Tekst : string;
    Novi : boolean;

  procedure NoviPosrednik;
  begin
    dmsql.exec('insert into PRIJAVA_POSREDNIK (PRIJAVA_ID,REZERVACIJA_ID,GOST_ID)'+
               ' values ('+ IntToStr(TekocaPrijava) +','+
                            IntToStr(0) +','+
                            FloatToStr(st_gosta) + ')','DBRECEPC');
  end;

  procedure UpdatePosrednik;
  begin
    dmsql.exec('update PRIJAVA_POSREDNIK set GOST_ID='+FloatToStr(st_gosta)+
                ' where PRIJAVA_ID='+IntToStr(TekocaPrijava),'DBRECEPC');
  end;

  procedure DeletePosrednik;
  begin
    dmsql.exec('delete from PRIJAVA_POSREDNIK where PRIJAVA_ID='+IntToStr(TekocaPrijava),'DBRECEPC');
  end;

  procedure PodatkiPosrednika;
  begin
    dmSQL.Query('select PRIJAVA_POSREDNIK.GOST_ID, GOST.NAZIV '+
                 ' from PRIJAVA_POSREDNIK, GOST '+
                ' where PRIJAVA_POSREDNIK.GOST_ID = GOST.GOST_ID '+
                  ' and PRIJAVA_POSREDNIK.PRIJAVA_ID = '+IntToStr(TekocaPrijava), 'dbRecepc');

    if (not dmSQL.Prazno) then begin
      dmGosti.aktivengost:=dmSQL.SQL.FieldByName('GOST_ID').Value;
      dmGosti.tblgosti.Close;
      dmGosti.tblgosti.Open;
      dlgGosti.IzPrijave := true;
      DlgGosti.Spreminjanje;
    end;
  end;

begin
  if cbVsiGosti.Checked then
    sqlGosti.First;
  TekocaPrijava:=sqlGostiPRIJAVA.AsInteger;

  case key of
    VK_F4     : if edPosrednik.Text <> '' then
                  PodatkiPosrednika;

    VK_F2     : begin
                  key:=0;
                  Novi := edPosrednik.Text = '';
                  if ListaVsehGostov(st_gosta,naziv, naslov,kraj,rojen,opomba,drzava,spol) then begin
                    if Novi then begin
                      edPosrednik.Text := naziv;
                      NoviPosrednik;
                    end
                    else begin
                      if Prevedi_prm then
                        Tekst := 'Potvrdi promjeno posrednika!'
                      else
                        Tekst := 'Potrdi zamenjavo posrednika!';

                      if MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrYes then begin
                        edPosrednik.Text := naziv;
                        UpdatePosrednik;
                      end;
                    end;
                  end;
                end;
    VK_DELETE : begin
                  key:=0;
                  if edPosrednik.Text <> '' then begin
                    if Prevedi_prm then
                      Tekst := 'Potvrdi brisanje posrednika!'
                    else
                      Tekst := 'Potrdi brisanje posrednika!';

                    if MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrYes then begin
                      edPosrednik.Text := '';
                      DeletePosrednik;
                    end;
                  end;
                end;
  end;
end;

procedure TfrmPodatkiSobe.edDokumentKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  Novi : boolean;
  Tekst : string;

  procedure ObdelajPlacilo;
  begin
    with dmPlacilaRez do begin
      sqlPlacila.Close;
      sqlPlacila.paramByName('Rez').AsInteger:=-TekocaPrijava;
      sqlPlacila.Open;

      if Novi then begin
        sqlPlacila.Insert;
        sqlPlacila['REZERVACIJA_ID'] := -TekocaPrijava;

        frmPlacilaRez.DodajanjePlacila;
      end
      else
        frmPlacilaRez.SpreminjanjePlacila;

      sqlPlacila.Close;
      sqlPlacila.Open;

      if not (sqlPlacila.EOF AND sqlPlacila.BOF) then
        edDokument.Text := Trim(sqlPlacilaNaziv_placila.AsString) + '  ' +
                           Trim(sqlPlacilaPartner.AsString) + '   ' +
                           FormatFloat('###,###,##0.00',sqlPlacilaZNESEK.AsFloat)+ ' ' +
                           Trim(sqlPlacilaValuta.AsString)
      else
        edDokument.Text := '';
    end;
  end;

  procedure DeletePlacila;
  begin
    dmsql.exec('delete from RACUNI_PLACILA where REZERVACIJA_ID='+IntToStr(-TekocaPrijava),'DBRECEPC');
  end;

begin
  if cbVsiGosti.Checked then
    sqlGosti.First;
  TekocaPrijava:=sqlGostiPRIJAVA.AsInteger;

  case key of
    VK_F2     : begin
                  key:=0;
                  Novi := edDokument.Text = '';

                  ObdelajPlacilo;
                end;
    VK_DELETE : begin
                  key:=0;
                  if edDokument.Text <> '' then begin
                    if Prevedi_prm then
                      Tekst := 'Potvrdi brisanje uplate!'
                    else
                      Tekst := 'Potrdi brisanje plaèila!';

                    if MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrYes then begin
                      edDokument.Text := '';
                      DeletePlacila;
                    end;
                  end;
                end;
  end;
end;

procedure TfrmPodatkiSobe.btnTiskajGostiClick(Sender: TObject);
var
  Save_ch : boolean;
begin
  try
    if QRStoritveGostov = nil then begin
      QRStoritveGostov:=TQRStoritveGostov.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRStoritveGostov');
      Prevedi_formo(18, QRStoritveGostov);
    end;

    Save_ch := cbVsiGosti.Checked;
    cbVsiGosti.Checked := false;

    TiskajStoritveGostovSobe;

    cbVsiGosti.Checked := Save_ch;
  finally
    QRStoritveGostov.Free;
    QRStoritveGostov:=Nil;
  end;
end;

procedure TfrmPodatkiSobe.SpeedButton1Click(Sender: TObject);
var
  P_Id : LongInt;
begin
  try
    if frmSprememba = nil then begin
      frmSprememba:=TfrmSprememba.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmSprememba');
      Prevedi_formo(18, frmSprememba);
    end;

    if cbVsiGosti.Checked AND (sqlGostiPRIJAVLJEN.AsString='N') then begin
      repeat
        sqlGosti.Next;
      until sqlGosti.EOF OR (sqlGostiPRIJAVLJEN.AsString<>'N');
    end;


    if cdsStor_prikazVRSTA_STORITVE.AsInteger in [3,4] then begin
      if (cdsStor_prikazPRIJAVA_ID.AsInteger<>sqlGostiPRIJAVA.AsInteger) OR (cdsStor_prikazAktivna.AsString<>'A') then begin
        cdsStor_prikaz.Locate('PRIJAVA_ID;VRSTA_STORITVE;STATUS',
                   VarArrayOf([sqlGostiPRIJAVA.AsInteger,cdsStor_prikazVRSTA_STORITVE.AsInteger,'A']),[]);
      end;
    end
    else
      cdsStor_prikaz.Locate('PRIJAVA_ID;VRSTA_STORITVE;STATUS',
                   VarArrayOf([sqlGostiPRIJAVA.AsInteger,3,'A']),[]);

    P_Id := sqlGostiPRIJAVA.AsInteger;

    if (cdsStor_prikazVRSTA_STORITVE.AsInteger in [3,4]) AND
       ( (sqlGostiPRIJAVLJEN.AsString = 'D') OR
         ((sqlGostiPRIJAVLJEN.AsString = 'N') AND (cdsStor_prikazRACUN_ID_PLACILO.AsInteger=0))
       ) then begin

      if frmSprememba.ShowModal = mrOK then begin
        if frmSprememba.Selitev_v_sobo<>0 then begin
          sqlGosti.Close;
          sqlGosti.paramByName('Obrat').AsInteger:=ObratId;
          sqlGosti.paramByName('Soba').AsInteger:=frmSprememba.Selitev_v_sobo;
          sqlGosti.Open;
          sqlGosti.Locate('PRIJAVA',P_Id,[]);
          PostaviStoritve;
        end
        else begin
          sqlGosti.Close;
          sqlGosti.Open;
          sqlGosti.Locate('PRIJAVA',P_Id,[]);
          PostaviStoritve;
        end;
      end;
    end;

  finally
    frmSprememba.Free;
    frmSprememba:=Nil;
  end;
end;

procedure TfrmPodatkiSobe.edOpombaExit(Sender: TObject);
var
  Tekst : string;
  P_Id : LongInt;
begin
  if Prevedi_prm then
    Tekst := 'Potvrdi upis napomene!'
  else
    Tekst := 'Potrdi vpis opombe!';

  if edOpomba.Modified AND (MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrYes) then begin
    dmsql.exec('update PRIJAVA set OPOMBA='+#39+edOpomba.Text+#39+
                ' where PRIJAVA_ID='+IntToStr(sqlGostiPRIJAVA.AsInteger),'DBRECEPC');
    P_Id := sqlGostiPRIJAVA.AsInteger;
    sqlGosti.Close;
    sqlGosti.Open;
    sqlGosti.Locate('PRIJAVA',P_Id,[]);
  end
  else
    edOpomba.Text := sqlGostiOPOMBAPRIJ.AsString;
end;


procedure TfrmPodatkiSobe.PrikaziRacuneSobe(ID : integer);
var
  P_Id : LongInt;
  Prijave : string;
begin
  if cbVsiGosti.Checked then begin

    P_Id := sqlGostiPRIJAVA.AsInteger;
    sqlGosti.DisableControls;

    Prijave := '';

    sqlGosti.First;
    while not sqlGosti.EOF do begin

      if Prijave<>'' then
        Prijave := Prijave + ',';
      Prijave := Prijave + IntToStr(sqlGostiPRIJAVA.AsInteger);

      sqlGosti.Next;
    end;

    sqlGosti.Locate('PRIJAVA',P_Id,[]);
    sqlGosti.EnableControls;

    Inicializacija := false;
    AutoCalcG := true;

  end
  else
    Prijave := IntToStr(sqlGostiPRIJAVA.AsInteger);

  case ID of
    1  : Lista_RacunovSobe_Gast(Prijave,0);
    2  : Lista_RacunovSobe_Gast(Prijave,1);
    else Lista_RacunovSobe_Rec(Prijave);
  end;
end;

procedure TfrmPodatkiSobe.btnRacuniSobeClick(Sender: TObject);
begin
  if ShowRacuniSobe_prm OR CheckRacuniSobe_prm then begin
    with Sender as TBitBtn do
      popRacuni.Popup(frmPodatkiSobe.Left+Panel12.Left+Left+10,frmPodatkiSobe.Top+Panel3.Top-24);
  end
  else
    PrikaziRacuneSobe(0);
end;

procedure TfrmPodatkiSobe.CheckRacuniSobe;
var
  P_Id : LongInt;
  Prijave,Stavek : string;
begin
  btnRacuniSobe.Font.Color := clWindowText;
  btnRacuniSobe.Font.Style := [];

  if CheckRacuniSobe_prm then begin

    if cbVsiGosti.Checked then begin

      P_Id := sqlGostiPRIJAVA.AsInteger;
      sqlGosti.DisableControls;

      Prijave := '';

      sqlGosti.First;
      while not sqlGosti.EOF do begin

        if Prijave<>'' then
          Prijave := Prijave + ',';
        Prijave := Prijave + IntToStr(sqlGostiPRIJAVA.AsInteger);

        sqlGosti.Next;
      end;

      sqlGosti.Locate('PRIJAVA',P_Id,[]);
      sqlGosti.EnableControls;

      Inicializacija := false;
      AutoCalcG := true;

    end
    else
      Prijave := IntToStr(sqlGostiPRIJAVA.AsInteger);

    try
      {dmSQL.Query('select RACUNI.RACUN_ID from RACUNI '+
                  ' where RACUNI.PRIJAVA_ID in ('+Prijave+')', 'dbRecepc');}
      {dmSQL.Query('select RP.RACUN_ID from RACPLACI RP '+
                  ' where RP.PLACILO_ID = ' + IntToStr(GastPlacId_prm) +
                    ' and RP.GOST_PRIJAVA_ID in ('+Prijave+')', 'dbRecepc');}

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
      end;
      dmSQL.SQL.Close;
    except
    end;
  end;
end;

procedure TfrmPodatkiSobe.Recepcija1Click(Sender: TObject);
begin
  PrikaziRacuneSobe(0);
end;

procedure TfrmPodatkiSobe.Gastronomija1Click(Sender: TObject);
begin
  PrikaziRacuneSobe(1);
end;

procedure TfrmPodatkiSobe.GASTRONOMIJAPAKETI1Click(Sender: TObject);
begin
  PrikaziRacuneSobe(2);
end;

procedure TfrmPodatkiSobe.FormActivate(Sender: TObject);
var
  Izvor : TIzvor;
begin
  if JeShow then begin
    if btnRacuniSobe.Font.Color = clRed then
      MessageDlg(PrevedenTekst('Pozor, obstaja gastro raèun s paketnimi storitvami!'),mtWarning,[mbOk],0);

    if g_ModulOpombe then begin
      with Izvor do begin
        Cenik := 0;
        Pogodba := 0;
        Rezervac := sqlGostiREZERVACIJA_ID.AsInteger;
        Dolocilo := sqlGostiPOSTAVKA_ID.AsInteger;
        Prijava := sqlGostiPRIJAVA.AsInteger;
        Gost := sqlGostiGOST.AsFloat ;
        racun := 0;
      end;

      dlgOpombe.SetIzvor(Izvor);
      dlgOpombe.SetTip(6);
      dlgOpombe.SetID(sqlGostiPRIJAVA.AsInteger);
      dlgOpombe.Show;
    end;


    JeShow := false;
  end;
end;

procedure TfrmPodatkiSobe.StornoOdjaveInPrenos;
var
  Tekst : string;
  Soba,Obrat : LongInt;
begin
  if (sqlGostiPRIJ_ODJ.AsString<>'N') then Exit;


  if Prevedi_prm then
    Tekst := 'Potvrdi storno operacije ''Odjava gosta in prenos troškova'''
  else
    Tekst := 'Potrdi storniranje operacije ''Odjava gosta in prenos stroškov''';

  if MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrYes then begin

    TekocaPrijava := sqlGostiPRIJAVA.AsInteger;


    dmSQL.Query('select OBRAT_ID,PROSTOR_ID from PREMESTITEV '+
                ' where VRSTA_STORITVE=3 '+
                  ' and STATUS='+#39+'A'+#39+
                  ' and PRIJAVA_ID='+IntToStr(TekocaPrijava), 'dbRecepc');

    if (not dmSQL.Prazno) then begin
      Obrat := dmSQL.SQL.FieldByName('OBRAT_ID').Value;
      Soba := dmSQL.SQL.FieldByName('PROSTOR_ID').Value;


      dmsql.exec('update PRIJAVA set PRIJAVLJEN='+#39+'D'+#39+' where PRIJAVA_ID='+IntToStr(TekocaPrijava),'DBRECEPC');

      dmsql.exec('update PREMESTITEV set PRIJAVLJEN='+#39+'D'+#39+' where PRIJAVA_ID='+IntToStr(TekocaPrijava),'DBRECEPC');

      dmsql.exec('update KARTPRIJ set TIP_KART='+#39+'R'+#39+' where PRIJAVA_ID='+IntToStr(TekocaPrijava),'DBRECEPC');

      dmsql.exec('update PROSTOR set STATUS_PROSTOR=1 where PROSTOR_ID='+IntToStr(Soba)+
                                                      ' and OBRAT_ID='+IntToStr(Obrat),'DBRECEPC');

      dmsql.exec('delete from PRIJAVA_ODJAVA where PRIJAVA_ID_ODJ='+IntToStr(TekocaPrijava),'DBRECEPC');


      if Prevedi_prm then
        Tekst := 'Radnja je završena!'
      else
        Tekst := 'Postopek je zakljuèen!';

      MessageDlg(PrevedenTekst(Tekst),mtWarning,[mbOk],0);
    end
    else begin
      if Prevedi_prm then
        Tekst := 'Greška u radnji!'
      else
        Tekst := 'Napaka v postopku!';
      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
    end;

    if PostaviGosteOK then
      PostaviStoritve
    else
      Close;

  end;
end;

procedure TfrmPodatkiSobe.SpeedButton2Click(Sender: TObject);
begin
  StornoOdjaveInPrenos;
end;

procedure TfrmPodatkiSobe.dsGostiDataChange(Sender: TObject;
  Field: TField);
begin
  SpeedButton2.Enabled := (sqlGostiPRIJ_ODJ.AsString='N') AND (sqlGostiODHOD.AsDateTime>=Date);
end;

procedure TfrmPodatkiSobe.grdStoritveRowChanged(Sender: TObject);
begin
  btnSpremStor.Enabled := ( (BivanjeProstiRac_prm AND (cdsStor_prikaz.fieldbyname('VRSTA_STORITVE').asinteger >= Bivanje)) OR
                            ((not BivanjeProstiRac_prm) AND (cdsStor_prikaz.fieldbyname('VRSTA_STORITVE').asinteger >= Dajatve)) ) AND
                          {(cdsStor_prikaz.fieldbyname('VRSTA_STORITVE').asinteger>=4) AND}
                          (sqlGostiPRIJAVLJEN.AsString='D') AND
                          (cdsStor_prikazIZPIS_DANE.AsInteger <> 1);
  btnBrisanjeStor.Enabled := ( (cdsStor_prikaz.fieldbyname('VRSTA_STORITVE').asinteger in [5,6,7,Paketi,11,12]) OR
                               ((cdsStor_prikaz.fieldbyname('VRSTA_STORITVE').asinteger in [8,10]) and (Ticketing_prm or StornoHotelKredit)) ) AND
                             (sqlGostiPRIJAVLJEN.AsString='D') AND
                             (cdsStor_prikazIZPIS_DANE.AsInteger <> 1);
end;

procedure TfrmPodatkiSobe.btnZamenjajGosatClick(Sender: TObject);
var Naziv,naslov,kraj,rojen,opomba,spo:string;
    st_gosta : double;
    drz_id:integer;
    Tekst : string;
begin
  if ListaVsehGostov(st_gosta,Naziv,naslov,kraj,rojen,opomba,drz_id,spo) then begin
    dmsql.query('SELECT PRIJAVLJEN FROM PRIJAVA WHERE GOST_ID='+FloatToStr(st_gosta)+' AND PRIJAVLJEN=''D''','DBRECEPC');
    if (not dmsql.Prazno) AND
       (dmsql.sql.fieldbyname('PRIJAVLJEN').AsString = 'D') then begin
      if Prevedi_prm then
        Tekst := 'Birani gost je veè prijavljen!'
      else
        Tekst := 'Izbrani gost je že prijavljen!';

      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
    end
    else begin
      TekocaPrijava:=sqlGostiPRIJAVA.AsInteger;
      if Prevedi_prm then
        Tekst := 'Potvrdi promjeno gost!'+#13+#13+
                  sqlGostiIMEGOSTA.AsString + '  br.: '+FloatToStr(sqlGostiGOST.value)+'          '+#13+
                  'u ' +#13+
                  Naziv  + '  br.: '+  FloatToStr(st_gosta)+'          '+#13
      else
        Tekst := 'Potrdi zamenjavo gosta!'+#13+#13+
                  sqlGostiIMEGOSTA.AsString + '  št.: '+FloatToStr(sqlGostiGOST.value)+'          '+#13+
                  'v ' +#13+
                  Naziv  + '  št.: '+  FloatToStr(st_gosta)+'          '+#13;

      if MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrYes then begin
        try
          dmsql.exec('update PRIJAVA SET GOST_ID='+FloatToStr(st_gosta)+
                     ' where PRIJAVA_ID='+IntToStr(TekocaPrijava),'DBRECEPC');
          dmsql.exec('update KARTPRIJ SET IMEGOSTA='+#39+Naziv+#39+
                     ' where PRIJAVA_ID='+IntToStr(TekocaPrijava),'DBRECEPC');

          sqlGosti.Close;
          sqlGosti.Open;
        except
        end;
      end;
    end;
  end;
end;

procedure TfrmPodatkiSobe.SpeedButton3Click(Sender: TObject);
begin
  if not pnlOpomba.Visible then begin
    pnlOpomba.Visible := true;
    pnlOpomba.Top := Panel11.Top + Panel11.Height;
    pnlOpomba.Left := Panel11.Left;
    pnlOpomba.Width := Panel11.Width;
    pnlOpomba.Height := 400;
    ActiveControl := Memo1;
  end
  else
    pnlOpomba.Visible := false;
end;

procedure TfrmPodatkiSobe.Memo1Enter(Sender: TObject);
begin
  Memo1.Text := '';

  try
    dmSQL.Query(KonvertSQL.Prevedi_SQL(
                'select REZERV_DOLOCILA.OPOMBA || REZERV_DOLOCILA.OPOMBA2 as OPOMBA_REC, '+
                       'REZERV_DOLOCILA.OPOMBA_G, REZERV_DOLOCILA.OPOMBA_Z || REZERV_DOLOCILA.OPOMBA_Z2 as OPOMBA_Z, '+
                       'REZERVACIJA.OPOMBA as OPOMBA_REZ, '+
                       'POGODBA.OPOMBE || POGODBA.OPOMBA2 as OPOMBA_POG '+
                 ' from REZERVACIJA,REZERV_DOLOCILA,POGODBA '+
                ' where REZERVACIJA.POGODBA_ID = POGODBA.POGODBA_ID(+) '+
                  ' and REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID(+) '+
                  ' and REZERV_DOLOCILA.REZERVACIJA_ID='+IntToStr(sqlGostiREZERVACIJA_ID.AsInteger) +
                  ' and REZERV_DOLOCILA.DOLOCILO_ID='+IntToStr(sqlGostiPOSTAVKA_ID.AsInteger)), 'dbRecepc');

    if (not dmSQL.Prazno) then begin

      if TrimS(dmSQL.SQL.FieldByName('OPOMBA_REC').AsString,#13#10) <> '' then
        Memo1.Text := PrevedenTekst('•  OPOMBA - RECEPCIJA:') + #13#10#13#10 +
                      TrimS(dmSQL.SQL.FieldByName('OPOMBA_REC').AsString,#13#10) +
                      #13#10+#13#10+#13#10;

      if TrimS(dmSQL.SQL.FieldByName('OPOMBA_G').AsString,#13#10) <> '' then
        Memo1.Text := Memo1.Text +
                      PrevedenTekst('•  OPOMBA - GOSPODINJSTVO:') + #13#10#13#10 +
                      TrimS(dmSQL.SQL.FieldByName('OPOMBA_G').AsString,#13#10) +
                      #13#10+#13#10+#13#10;

      if TrimS(dmSQL.SQL.FieldByName('OPOMBA_Z').AsString,#13#10) <> '' then
        Memo1.Text := Memo1.Text +
                      PrevedenTekst('•  OPOMBA - WELLNESS:') + #13#10#13#10 +
                      TrimS(dmSQL.SQL.FieldByName('OPOMBA_Z').AsString,#13#10) +
                      #13#10+#13#10+#13#10;

      if TrimS(dmSQL.SQL.FieldByName('OPOMBA_REZ').AsString,#13#10) <> '' then
        Memo1.Text := Memo1.Text +
                      PrevedenTekst('•  OPOMBA - REZERVACIJE:') + #13#10#13#10 +
                      TrimS(dmSQL.SQL.FieldByName('OPOMBA_REZ').AsString,#13#10) +
                      #13#10+#13#10+#13#10;

      if TrimS(dmSQL.SQL.FieldByName('OPOMBA_POG').AsString,#13#10) <> '' then
        Memo1.Text := Memo1.Text +
                      PrevedenTekst('•  OPOMBA - POGODBE:') + #13#10#13#10 +
                      TrimS(dmSQL.SQL.FieldByName('OPOMBA_POG').AsString,#13#10) +
                      #13#10+#13#10+#13#10;
    end;
  except
  end;
end;

procedure TfrmPodatkiSobe.Memo1Exit(Sender: TObject);
begin
  pnlOpomba.Visible := false;
end;

procedure TfrmPodatkiSobe.Button1Click(Sender: TObject);
begin
  if PrintObrazec_prm then begin
    if MessageDlg('Potrdi izpis obrazca - anketa gosta',mtConfirmation,[mbYes,mbNo],0)<>mrYes then
      Exit;


    if Recepcija_prm = 'BLED_GHT' then begin
      try
        if QR_Obrazec_Sava = nil then begin
          QR_Obrazec_Sava:=TQR_Obrazec_Sava.create(self);
          KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_Obrazec_Sava');
          Prevedi_formo(18, QR_Obrazec_Sava);
        end;

        TiskajObrazec_Sava(sqlGostiGOST.Value, 0, TekociObrat, sqlGostiSOBA.AsInteger, DateToStr(sqlGostiPRIHOD.AsDateTime), DateToStr(sqlGostiODHOD.AsDateTime),
                            '','','','','','','','',IntToStr(sqlGostiSOBA.AsInteger));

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

        TiskajObrazec_Morje(sqlGostiGOST.Value,0, DateToStr(sqlGostiPRIHOD.AsDateTime), DateToStr(sqlGostiODHOD.AsDateTime),
                            '','','','','','','','',IntToStr(sqlGostiSOBA.AsInteger));

      finally
        QR_Obrazec_Morje.Free;
        QR_Obrazec_Morje:=Nil;
      end;
    end;

  end;
end;

procedure TfrmPodatkiSobe.SpeedButton4Click(Sender: TObject);
begin
  Odpri_PZ_prijavnico(sqlGostiGOST.Value);
end;

procedure TfrmPodatkiSobe.SpeedButton5Click(Sender: TObject);
begin
  if SAVA_Tocka_prm AND (sqlGostiCRM.AsString <> '') AND (sqlGostiGOST.Value <> 0) then
    try
      if frmOpombeCRMGost = nil then begin
         frmOpombeCRMGost:=TfrmOpombeCRMGost.create(self);
         Prevedi_formo(11, frmOpombeCRMGost);
      end;

      frmOpombeCRMGost.PrikaziOpombeCRMGosta(sqlGostiGOST.Value, 1);
    finally
      frmOpombeCRMGost.Free;
      frmOpombeCRMGost:=Nil;
    end;
end;

procedure TfrmPodatkiSobe.btnSpreminjanjeRClick(Sender: TObject);
begin
  JeIzPlahte := false;
  Rezervacije.VsebinaRezervacije(sqlGostiREZERVACIJA_ID.AsInteger);
end;

procedure TfrmPodatkiSobe.btnSpreminjanjeDolocilaClick(Sender: TObject);
begin
  JeIzPlahte := false;
  Rezervacije.VsebinaRez_Dolocila(sqlGostiREZERVACIJA_ID.AsInteger,sqlGostiPOSTAVKA_ID.AsInteger);
end;

end.
