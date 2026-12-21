unit DialogRezervacije;

interface

uses
  Windows, Messages, SysUtils, Classes, wwdblook, Graphics, Controls, Forms, 
  Dialogs, ExtCtrls, ComCtrls, Grids, DBGrids, StdCtrls, DBCtrls, Mask, Buttons, 
  DB, wwdbedit, Wwdotdot, Wwdbcomb, wwdbdatetimepicker, Menus, Wwkeycb, Wwquery, 
  Wwdbdlg, Wwdatsrc, Wwdbigrd, Wwdbgrid, FireDAC.Stan.Intf, FireDAC.Stan.Option, 
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

type Tkodiraj=function(str:ShortString):ShortString;
type TDEkodiraj=function(str:ShortString):ShortString;

type
  TdlgRezervacije = class(TForm)
    StatusBar1: TStatusBar;
    Panel1: TPanel;
    BitBtn1: TBitBtn;
    btnCancel: TBitBtn;
    pnlDolocila: TPanel;
    grdDolocila: TDBGrid;
    Panel2: TPanel;
    btnNovi: TSpeedButton;
    btnSpreminjanje: TSpeedButton;
    fldSearch: TEdit;
    Label8: TLabel;
    btnStorno: TBitBtn;
    btnKopiranje: TSpeedButton;
    btnRazbij: TSpeedButton;
    Panel6: TPanel;
    Label28: TLabel;
    SumSob: TLabel;
    Label29: TLabel;
    SumOseb: TLabel;
    Label30: TLabel;
    SumDol: TLabel;
    Label31: TLabel;
    VredRez: TLabel;
    btnWord: TBitBtn;
    Panel3: TPanel;
    Label34: TLabel;
    Label32: TLabel;
    btnProdajnik: TSpeedButton;
    Label10: TLabel;
    Label11: TLabel;
    Naslov: TLabel;
    Label16: TLabel;
    Label18: TLabel;
    lblPogodba: TLabel;
    Label2: TLabel;
    btnPogodba: TSpeedButton;
    Label3: TLabel;
    lblOpcija: TLabel;
    btnPosta: TSpeedButton;
    Label7: TLabel;
    btnPartner: TSpeedButton;
    btnGost: TSpeedButton;
    Label1: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label24: TLabel;
    btnDrzava: TSpeedButton;
    Label26: TLabel;
    Label35: TLabel;
    Label36: TLabel;
    btnPlacnik: TSpeedButton;
    btnBarva: TSpeedButton;
    pnlProvizija: TPanel;
    Label5: TLabel;
    Label6: TLabel;
    Label12: TLabel;
    lblDrugaProvizija: TLabel;
    lblProcent: TLabel;
    DBRadioGroup1: TDBRadioGroup;
    DBEdit2: TDBEdit;
    fldDrugaProvizija: TDBEdit;
    edOpombe: TDBMemo;
    edNazivProdajnik: TEdit;
    edZnes_avans: TDBEdit;
    edProdajnik: TDBEdit;
    pnlFakt: TPanel;
    Label21: TLabel;
    Panel5: TPanel;
    Label22: TLabel;
    Label23: TLabel;
    cbDF1: TwwDBComboBox;
    cbDF2: TwwDBComboBox;
    cbDF3: TwwDBComboBox;
    cbKF: TwwDBComboBox;
    edSpol: TDBRadioGroup;
    edDatum: TDBEdit;
    edPartner: TDBEdit;
    edPogodba: TDBEdit;
    edOseba: TDBEdit;
    edNaslov: TDBEdit;
    edPosta: TDBEdit;
    cbStatus: TComboBox;
    edOpcija: TDBEdit;
    edPostaID: TDBEdit;
    cbObrat: TComboBox;
    pnlPlacila: TPanel;
    Panel4: TPanel;
    btnDodajanjePlacila: TSpeedButton;
    btnSpreminjanjePlacila: TSpeedButton;
    btnBrisanjePlacila: TSpeedButton;
    Label9: TLabel;
    grdPlacila: TDBGrid;
    edNazivPartnerja: TEdit;
    dbTel: TDBEdit;
    DBEdit1: TDBEdit;
    DBEdit3: TDBEdit;
    edSteviloDni: TDBEdit;
    edDrzava: TDBEdit;
    edNazivDrzava: TEdit;
    DBEdit4: TDBEdit;
    DBLookupComboBox1: TDBLookupComboBox;
    cbProcAvans: TwwDBComboBox;
    edPlacnik: TDBEdit;
    edNazivPlacnika: TEdit;
    pnlBarva: TPanel;
    pnlPopProv: TPanel;
    Panel7: TPanel;
    btnDodajanjePopust: TSpeedButton;
    btnSpreminjanjePopust: TSpeedButton;
    btnBrisanjePopust: TSpeedButton;
    Label25: TLabel;
    grdPopust: TDBGrid;
    grdSubGost: TwwDBGrid;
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
    wwDataSource1: TwwDataSource;
    sqlSubGostOPOMBA: TStringField;
    sqlSubGostSTATUS: TStringField;
    btnMail: TBitBtn;
    Obvestilovsadoloilo1: TMenuItem;
    SpeedButton1: TSpeedButton;
    pnlOpomba: TPanel;
    Memo1: TMemo;
    Panel8: TPanel;
    sqlSubGostCRM: TStringField;
    Panel9: TPanel;
    lbl_R: TLabel;
    lbl_R_vr: TLabel;
    lbl_K: TLabel;
    lbl_K_vr: TLabel;
    SpeedButton5: TSpeedButton;
    pnlNapot: TPanel;
    DBEdit5: TDBEdit;
    cbZZZS_zdrav: TwwDBComboBox;
    cbStatusZdrav: TwwDBComboBox;
    cbParticipac: TwwDBComboBox;
    DatZdravnik: TwwDBDateTimePicker;
    uraZdravnik: TwwDBDateTimePicker;
    edOpisZdrav: TDBEdit;
    Label27: TLabel;
    Label17: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    Label33: TLabel;
    Label4: TLabel;
    DBEdit6: TDBEdit;
    Polonicaakajoi1: TMenuItem;
    edTujaSif: TDBEdit;
    Label37: TLabel;
    pnlDokum: TPanel;
    edDok_1: TDBEdit;
    Label38: TLabel;
    edDok_2: TDBEdit;
    edDok_3: TDBEdit;
    btn_W1: TSpeedButton;
    btnBrowse1: TSpeedButton;
    btnBrowse2: TSpeedButton;
    btnBrowse3: TSpeedButton;
    btn_W2: TSpeedButton;
    btn_W3: TSpeedButton;
    procedure cbStatusChange(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure edDatumExit(Sender: TObject);
    procedure btnNoviClick(Sender: TObject);
    procedure btnSpreminjanjeClick(Sender: TObject);
    procedure btnBrisanjeClick(Sender: TObject);
    procedure pnlDolocilaEnter(Sender: TObject);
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
    procedure pnlPopProvEnter(Sender: TObject);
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
    procedure SpeedButton1Click(Sender: TObject);
    procedure Memo1Enter(Sender: TObject);
    procedure Memo1Exit(Sender: TObject);
    procedure grdSubGostCalcCellColors(Sender: TObject; Field: TField;
      State: TGridDrawState; Highlight: Boolean; AFont: TFont;
      ABrush: TBrush);
    procedure SpeedButton5Click(Sender: TObject);
    procedure Polonicaakajoi1Click(Sender: TObject);
    procedure btn_W1Click(Sender: TObject);
    procedure btnBrowse1Clic(Sender: TObject);
    procedure btnBrowse2Click(Sender: TObject);
    procedure btnBrowse3Click(Sender: TObject);
    procedure btn_W2Click(Sender: TObject);
    procedure btn_W3Click(Sender: TObject);
  private
    { Private declarations }
    Stornirano, E_mail : boolean;
    FPrikaziDveProviziji : Boolean;
    FIzPogodbe, TestGost : Boolean;
    FIzNapotnice : Boolean;
    FStatRez : String;
    PrvaPog : Integer;
    procedure PoazurirajDostopa_Prioriteta;
    procedure PoazurirajGumbeGrida;
    procedure PoazurirajGumbePlacil;
    procedure PoazurirajGumbePopust;
    procedure PoazurirajVidnostOpcije;
    procedure PoazurirajPoljaNapotnice;
    procedure UpostevajPogodbo;
    procedure PoazurirajStatusRezervacije;
    procedure dsDolocilaDataChange(Sender: TObject; Field: TField);
    procedure PrepisiPogodbenePopuste(P_old,Pog : integer);
    procedure PrikaziCRM_HOTEL;
    procedure PodajSkupajDol_Sob_Oseb;
    function Odkodiraj_KK(Niz : string) : string;
    function Zakodiraj_KK(Niz : string) : string;
//    function GostIzSifranta : boolean;
  public
    { Public declarations }
    function Dodajanje:Boolean;
    function Spreminjanje:Boolean;
    function KopirajPogDolocilo:boolean;
    procedure PrepisiGostPopust(G_Id : double; PopId : integer; Proc : double);
  end;

var
  dlgRezervacije: TdlgRezervacije;

implementation

{$DEFINE RECEPCIJA}

uses
  DataRezervacije, {$IFDEF RECEPCIJA}
  DataPogodbe, {$ENDIF}
  DialogOsnova, FrmPartnerOracle, RecpGlob, DataGosti, DataGostiIzbira, 
  FormDodajPartner, Global_params, UnitListeREC, FormPogPopust, DataSQL, 
  DataNapotnice, UnitKonvertSQL, DataPartner, DataPlacilaRez, FormPlacilaRez, 
  FormTerminiZdravnik, FormIzpisAvRacuna, DataKronologija, FormRezervAvans, 
  DialogGosti, Globals, FormProstoriRez, DataSobeRezervacije, AppGlob, 
  UnitPrevod, FormOpombeCrmGost, RecpWord;

{$R *.DFM}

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


function TdlgRezervacije.Dodajanje:Boolean;
var
  jezik,valuta : Integer;
begin
  FIzPogodbe := dmGlaveRezervacij.IzPogodbe;
  FIzNapotnice := dmGlaveRezervacij.IzNapotnice;
  TestGost := false;
  UpostevajPogodbo;
  cbObrat.Enabled := True;
  ActiveControl := cbObrat;
  with dmGlaveRezervacij do
    begin
      tblGlaveRezervacij.Insert;
      if TekociStatus<>'' then
        tblGlaveRezervacij['STATUS'] := TekociStatus;
      {$IFDEF RECEPCIJA}
      if FIzPogodbe then begin{ prenesemo dodatne podatke }
        tblGlaveRezervacij['PARTNER_ID'] := dmPogodbe.tblPogodbe['POG_PARTNER_ID'];
        tblGlaveRezervacij['NAC_OBRAC_PRO'] := dmPogodbe.tblPogodbe['NAC_OBRAC_PRO'];
        tblGlaveRezervacij['ZNE_PROVIZIJA1'] := dmPogodbe.tblPogodbe['ZNE_PROVIZIJA1'];
        tblGlaveRezervacij['ZNE_PROVIZIJA2'] := dmPogodbe.tblPogodbe['ZNE_PROVIZIJA2'];
        if (dmPogodbe.tblPogodbeOSEBA_ID.AsInteger<>0) AND PrometNosilec_pog_prm then
          tblGlaveRezervacij['NOSILEC_ID'] := dmPogodbe.tblPogodbeOSEBA_ID.AsInteger;
        PrepisiPogodbenePopuste(0,tblGlaveRezervacijPOGODBA_ID.AsInteger);
      end;
      {$ENDIF}

      if FIzNapotnice then begin
        tblGlaveRezervacij['PARTNER_ID;NAZIV_OSEBA;NAS_ULICA;POSTA_ID;NAS_POSTA;DRZAVA_ID;SPOL;DAT_REZERVACIJA;DAT_OPCIJA;ZZZS_ZDRAV;STEVILO_DNI;DAT_ZDRAVNIK'] :=
          dmNapotnice.sqlNapot_lista['PARTNER_ID;NAZIV_OSEBA;NAS_ULICA;POSTA_ID;NAS_POSTA;DRZAVA_ID;SPOL;DAT_IZDAJE;DAT_PREJEM;ZZZS_ZDRAV;STEVILO_DNI;DAT_ZDRAVNIK'];
        SifraGosta := dmNapotnice.sqlNapot_listaGOST_ID.Value;
        tblGlaveRezervacijNAS_ZNAK.AsString := IntToStr(dmNapotnice.sqlNapot_listaNAPOTNICA_ID.AsInteger);
        if tblGlaveRezervacij['DRZAVA_ID'] = null then
          tblGlaveRezervacij['DRZAVA_ID'] := DrzavaDomaci_prm;

        edNazivPartnerja.Text := NazivPartnerja(tblGlaveRezervacijPARTNER_ID.AsInteger);
        edNazivDrzava.Text := NazivDrzave(tblGlaveRezervacijDRZAVA_ID.AsInteger,jezik,valuta);
        edNazivPlacnika.Text := NazivPartnerja(tblGlaveRezervacijNAR_PARTNER_ID.AsInteger);

        {tblGlaveRezervacij['PARTNER_ID'] := dmNapotnice.sqlNapotnice['PARTNER_ID'];
        tblGlaveRezervacij['NAZIV_OSEBA'] := dmNapotnice.sqlNapotnice['NAZIV_OSEBA'];
        tblGlaveRezervacij['NAS_ULICA'] := dmNapotnice.sqlNapotnice['NAS_ULICA'];
        tblGlaveRezervacij['POSTA_ID'] := dmNapotnice.sqlNapotnice['POSTA_ID'];
        N+AZIV_OSEBA;NAS_ULICA;POSTA_ID;NAS_POSTA;TEL;FAX;EMAIL;DRZAVA_ID}
      end;

      Caption := PrevedenTekst('Nova rezervacija (')+
                 IntToStr(tblGlaveRezervacij['REZERVACIJA_ID'])+')';
      repeat
        dmDolocila.TekociPrikaz := Null;
        dmDolocila.TekociPrikaz := dmGlaveRezervacij.tblGlaveRezervacij['REZERVACIJA_ID'];

        Result := ShowModal = mrOk;
        if Result then
          begin
            if tblGlaveRezervacij.State<>dsBrowse then
              tblGlaveRezervacij.Post
          end
        else
          begin
            tblGlaveRezervacij.Cancel;
            dmDolocila.TekociPrikaz := Null;
          end;
      until tblGlaveRezervacij.State=dsBrowse;
    end;
end;

function TdlgRezervacije.Spreminjanje:Boolean;
begin
  FIzPogodbe := dmGlaveRezervacij.IzPogodbe;
  TestGost := false;
  UpostevajPogodbo;
//  ActiveControl := cbStatus;
  ActiveControl := edDatum;
  with dmGlaveRezervacij do
    begin
      tblGlaveRezervacij.Edit;
      Caption := PrevedenTekst('Spreminjanje rezervacije (')+
                 IntToStr(tblGlaveRezervacij['REZERVACIJA_ID'])+')';
      repeat
        dmDolocila.TekociPrikaz := Null;
        dmDolocila.TekociPrikaz := dmGlaveRezervacij.tblGlaveRezervacij['REZERVACIJA_ID'];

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

function TdlgRezervacije.KopirajPogDolocilo : boolean;
begin
  Result := true;

  ActiveControl := grdDolocila;

  with dmDolocila do begin
    JeKopija := true;
    JeRazbij := false;
    OpombaJePolna := false;
    tblDolocila.GetCurrentRecord(RecKopija);
    dlgDolocila.Dodajanje;
    JeKopija := false;
    OpombaJePolna := false;
  end;

  if MsSql then
    dmDolocila.tblDolocila.Refresh;

  PodajSkupajDol_Sob_Oseb;
  PoazurirajGumbeGrida;

  with dmGlaveRezervacij do
    begin
      tblGlaveRezervacij.Edit;
      Caption := PrevedenTekst('Spreminjanje rezervacije (')+
                 IntToStr(tblGlaveRezervacij['REZERVACIJA_ID'])+')';
      repeat
        dmDolocila.TekociPrikaz := Null;
        dmDolocila.TekociPrikaz := dmGlaveRezervacij.tblGlaveRezervacij['REZERVACIJA_ID'];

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
  {$IFDEF RECEPCIJA}
  edPogodba.Visible := not FIzPogodbe;
  btnPogodba.Visible := not FIzPogodbe;
  lblPogodba.Visible := not FIzPogodbe;
  {$ELSE}
  edPogodba.Visible := False;
  btnPogodba.Visible := False;
  lblPogodba.Visible := False;
  {$ENDIF}
  btnPogodba.Enabled := not FIzPogodbe;
  edPogodba.Enabled := not FIzPogodbe;
//  btnPosta.Visible := not FIzPogodbe;
  edPartner.Enabled := not FIzPogodbe;
  btnPartner.Enabled := not FIzPogodbe;
//  edNaslov.Enabled := not FIzPogodbe;
//  edPostaID.Enabled := not FIzPogodbe;
//  edPosta.Enabled := not FIzPogodbe;
end;

procedure TdlgRezervacije.cbStatusChange(Sender: TObject);
var
  Z : integer;
begin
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

procedure TdlgRezervacije.PoazurirajStatusRezervacije;
var
  I : Integer;
begin
  with dmGlaveRezervacij,cbStatus do
    if ( (Recepcija_prm='LARIX') AND (tblGlaveRezervacijSTATUS.AsString<>'R') ) OR
       ( (Recepcija_prm<>'LARIX') AND (tblGlaveRezervacijSTATUS.AsString<>'P') AND
                                      (tblGlaveRezervacijSTATUS.AsString<>'Z') ) then
      begin
        if tblGlaveRezervacij.State=dsBrowse then
          tblGlaveRezervacij.Edit;
        if Recepcija_prm='LARIX' then
          tblGlaveRezervacijSTATUS.AsString := 'R'
        else
          tblGlaveRezervacijSTATUS.AsString := 'P';

        tblGlaveRezervacij['DAT_OPCIJA'] := Null;
        TekociStatus := tblGlaveRezervacij['STATUS'];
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
  Nivo : string;
  Stanje : double;
begin
  Panel3.Enabled := true;
  pnlDokum.Enabled := true;
  btnNovi.Enabled := true;


  if ShowTujaSifraRez_prm then
    edTujaSif.ReadOnly := dmGlaveRezervacij.tblGlaveRezervacijOSEBA_ID.AsInteger = 9998;


  with dmGlaveRezervacij,cbStatus do
    begin
      {if tblGlaveRezervacij.state <> dsInsert then
        TekociStatus := tblGlaveRezervacij['STATUS'];}
      JeNapotnica := tblGlaveRezervacij['STATUS'] = 'Z';

      if not FIzNapotnice then
        SifraGosta := 0;

      FStatRez := tblGlaveRezervacij['STATUS'];
      I := Pos(tblGlaveRezervacij['STATUS'],CrkeStatusa);
      if I=0 then I := 1;
      ItemIndex := I-1;
      PoazurirajVidnostOpcije;
      PoazurirajPoljaNapotnice;
      cbStatus.Enabled := not JeNapotnica;
      if not cbStatus.Enabled then
        ActiveControl := edDatum;
    end;
  btnCancel.Enabled := True;
  lblDrugaProvizija.Visible := FPrikaziDveProviziji;
  lblProcent.Visible := FPrikaziDveProviziji;
  fldDrugaProvizija.Visible := FPrikaziDveProviziji;
  cbObrat.Enabled := True;
  Stornirano := false;
  Panel9.Visible := false;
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
  end
  else if not FIzNapotnice then begin
    if dmGlaveRezervacij.tblGlaveRezervacij.State=dsInsert then begin
      edNazivPartnerja.Clear;
      edNazivPlacnika.Clear;
    end
    else begin
      if dmGlaveRezervacij.tblGlaveRezervacijPARTNER_ID.AsInteger<>0 then
        edNazivPartnerja.Text := NazivPartnerja(dmGlaveRezervacij.tblGlaveRezervacijPARTNER_ID.AsInteger)
      else
        edNazivPartnerja.Clear;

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
  if edNazivProdajnik.Visible then
    edNazivProdajnik.Text := NazivOsebja(dmGlaveRezervacij.tblGlaveRezervacijNOSILEC_ID.AsInteger);

  if dmGlaveRezervacij.tblGlaveRezervacijBARVA.AsInteger <> 0 then
    pnlBarva.Color := dmGlaveRezervacij.tblGlaveRezervacijBARVA.AsInteger
  else
    pnlBarva.Color := clBtnFace;

  if SAVA_Tocka_prm AND dmGlaveRezervacij.GostIzSifranta AND (dmGlaveRezervacij.SifraGosta<>0) AND JeCRM_Gost(dmGlaveRezervacij.SifraGosta, Nivo, Stanje) then begin
    Panel9.Visible := true;
    lbl_R_vr.Caption := Nivo;
    lbl_K_vr.Caption := FormatFloat('##,###,##0.00', Stanje);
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
    grdDolocila.Columns.Items[6].Title.Caption := PrevedenTekst('Oseb(otrok)')
  else
    grdDolocila.Columns.Items[6].Title.Caption := PrevedenTekst('Št. oseb');


  PodajSkupajDol_Sob_Oseb;

  PoazurirajGumbeGrida;
  PoazurirajGumbePlacil;
  PoazurirajGumbePopust;

  PoazurirajDostopa_Prioriteta;


  if Recepcija_prm = 'FDRIA' then begin
    cbProcAvans.Items.Clear;
    cbProcAvans.Items.Add('0 %'+#9+'');
    cbProcAvans.Items.Add('15 %'+#9+'15');
    cbProcAvans.Items.Add('30 %'+#9+'30');
  end
  else if Recepcija_prm = 'LARIX' then begin
    cbProcAvans.Items.Clear;
    cbProcAvans.Items.Add('0 %'+#9+'');
    cbProcAvans.Items.Add('30 %'+#9+'30');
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

  if Recepcija_prm = 'BLED_GHT' then begin
    SpeedButton1.Enabled := Glob_KK_Gost;
    SpeedButton1.Visible := dmGlaveRezervacij.tblGlaveRezervacijPODATKI.AsString <> '';
  end;
end;

procedure TdlgRezervacije.PoazurirajPoljaNapotnice;
begin
  if dmGlaveRezervacij.JeNapotnica then begin
  {if dmGlaveRezervacij.tblGlaveRezervacij['STATUS'] ='Z' then begin}
    pnlProvizija.Visible := false;
    pnlPopProv.Visible := false;
    Label32.Visible := false;
    cbProcAvans.Visible := false;
    Label5.Visible := false;
    DBRadioGroup1.Visible := false;
    Label6.Visible := false;
    DBEdit2.Visible := false;
    Label12.Visible := false;
    lblDrugaProvizija.Visible := false;
    fldDrugaProvizija.Visible := false;
    lblProcent.Visible := false;

    lblPogodba.Visible := false;
    edPogodba.Visible := false;
    btnPogodba.Visible := false;

    Label15.Visible := true;
    Label15.Left := 8;
    edSteviloDni.Visible := true;
    edSteviloDni.Left := 76;

    {bStatus.Enabled := false;}
    Label10.Caption := PrevedenTekst('Datum izdaje');
    lblOpcija.Caption := PrevedenTekst('Datum prejema');

    Label27.Visible := true;
    DBEdit5.Visible := true;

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
    DBEdit6.Visible := true;

    pnlPlacila.Visible := false;
    pnlNapot.Visible := true;
    pnlFakt.Visible := true;

    Label34.Visible := (Recepcija_prm = 'KRKA_ZDR') OR PrikazProdajnik_prm;
    edProdajnik.Visible := (Recepcija_prm = 'KRKA_ZDR') OR PrikazProdajnik_prm;
    edNazivProdajnik.Visible := (Recepcija_prm = 'KRKA_ZDR') OR PrikazProdajnik_prm;
    btnProdajnik.Visible := (Recepcija_prm = 'KRKA_ZDR') OR PrikazProdajnik_prm;
  end
  else begin
    pnlProvizija.Visible := false;
    pnlPopProv.Visible := true;
    Label32.Visible := (Recepcija_prm = 'CATEZ') OR (Recepcija_prm = 'FDRIA') OR (Recepcija_prm = 'LARIX') OR (Recepcija_prm = 'DELFIN') OR ZnesekAvansa_prm OR ProcentAvansa_prm ;
    if (Recepcija_prm = 'CATEZ') OR (Recepcija_prm = 'FDRIA') OR (Recepcija_prm = 'LARIX') OR ProcentAvansa_prm then
      Label32.Caption := PrevedenTekst('Procent plaèila')
    else
      Label32.Caption := PrevedenTekst('Znesek plaèila');
    cbProcAvans.Visible := (Recepcija_prm = 'CATEZ') OR (Recepcija_prm = 'FDRIA') OR (Recepcija_prm = 'LARIX') OR ProcentAvansa_prm;
    edZnes_Avans.Visible := (Recepcija_prm = 'DELFIN') OR ZnesekAvansa_prm;

    Label34.Visible := (Recepcija_prm = 'KRKA_ZDR') OR PrikazProdajnik_prm;
    edProdajnik.Visible := (Recepcija_prm = 'KRKA_ZDR') OR PrikazProdajnik_prm;
    edNazivProdajnik.Visible := (Recepcija_prm = 'KRKA_ZDR') OR PrikazProdajnik_prm;
    btnProdajnik.Visible := (Recepcija_prm = 'KRKA_ZDR') OR PrikazProdajnik_prm;

    Label5.Visible := true;
    DBRadioGroup1.Visible := true;
    Label6.Visible := true;
    DBEdit2.Visible := true;
    Label12.Visible := true;
    lblDrugaProvizija.Visible := true;
    fldDrugaProvizija.Visible := true;
    lblProcent.Visible := true;

    lblPogodba.Visible := true;
    edPogodba.Visible := true;
    btnPogodba.Visible := true;

    Label15.Visible := false;
    edSteviloDni.Visible := false;

    {cbStatus.Enabled := true;}
    Label10.Caption := PrevedenTekst('Datum');
    lblOpcija.Caption := PrevedenTekst('Opcija');

    Label27.Visible := false;
    DBEdit5.Visible := false;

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
    DBEdit6.Visible := false;

    pnlNapot.Visible := false;
    pnlFakt.Visible := false;
    pnlPlacila.Visible := true;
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
begin
  with dmGlaveRezervacij do
    begin
      if tblGlaveRezervacij['DAT_OPCIJA']=Null then begin
        if tblGlaveRezervacij.State=dsBrowse then
          tblGlaveRezervacij.Edit;

        if tblGlaveRezervacij['STATUS'] = 'Z' then
          tblGlaveRezervacij['DAT_OPCIJA'] := Date
        else if not RezervacijaPotrjena then
          tblGlaveRezervacij['DAT_OPCIJA'] := tblGlaveRezervacij['DAT_REZERVACIJA']+DefOpcija_prm;
      end
      else if RezervacijaPotrjena  then begin
        if tblGlaveRezervacij.State=dsBrowse then
          tblGlaveRezervacij.Edit;
        tblGlaveRezervacij['DAT_OPCIJA'] := Null;
      end;
    end;
end;

procedure TdlgRezervacije.PodajSkupajDol_Sob_Oseb;
var
  D,S,O, V : integer;
begin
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
  VredRez.Caption := FormatFloat('###,###,##0.00',
                                 dmDolocila.PodajVrednostRezervacije(dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger,0, 0,0,0, V, -1));

end;



procedure TdlgRezervacije.btnNoviClick(Sender: TObject);
begin
  if not btnNovi.Enabled then Exit;

  ActiveControl := grdDolocila;

  if dmGlaveRezervacij.tblGlaveRezervacij.state <> dsBrowse then
    Exit;

  if dlgDolocila.Dodajanje then begin

    if MsSql then
      dmDolocila.tblDolocila.Refresh;

    PodajSkupajDol_Sob_Oseb;

    with dmGlaveRezervacij,dmDolocila do
      if (StrToInt(SumDol.Caption)=1) AND (not RezervacijaPotrjena) AND
         (OpcijaDni_prm <> 0) then begin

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
    PoazurirajGumbeGrida;
  end;
end;

procedure TdlgRezervacije.btnKopiranjeClick(Sender: TObject);
begin
  if not btnNovi.Enabled then Exit;

  ActiveControl := grdDolocila;

  with dmDolocila do begin
    JeKopija := true;
    JeRazbij := false;
    OpombaJePolna := false;
    tblDolocila.GetCurrentRecord(RecKopija);
    dlgDolocila.Dodajanje;
    JeKopija := false;
    OpombaJePolna := false;
  end;

  if MsSql then
    dmDolocila.tblDolocila.Refresh;

  PodajSkupajDol_Sob_Oseb;
  PoazurirajGumbeGrida;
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
        dlgDolocila.Memo1.Text := tblDolocilaOPOMBA.AsString + tblDol_OpombeOPOMBA2.AsString;
        dlgDolocila.Memo2.Text := tblDol_OpombeOPOMBA_G.AsString;
        dlgDolocila.Memo4.Text := tblDolocilaOPOMBA_Z.AsString + tblDol_OpombeOPOMBA_Z2.AsString;
        {dlgDolocila.Memo1.Text := tblDolocilaOPOMBA.AsString + tblDolocilaOPOMBA2.AsString;
        dlgDolocila.Memo2.Text := tblDolocilaOPOMBA_G.AsString;}

        tblDolocila.Post;
      end;
  end;

begin
  if not btnNovi.Enabled then Exit;

  ActiveControl := grdDolocila;

  with dmDolocila do begin
    JeKopija := true;
    JeRazbij := true;
    OpombaJePolna := false;
    Rez := tblDolocilaREZERVACIJA_ID.AsInteger;
    Dol := tblDolocilaDOLOCILO_ID.AsInteger;
    StOsnSob_razbij := tblDolocilaKOLIKO_SOB.AsInteger;
    OsnOseb := tblDolocilaKOLIKO_OSEB.AsInteger;
    tblDolocila.GetCurrentRecord(RecKopija);

    Oper := frmProstoriRez.IzberiProstorRez(Rez,Dol, Prostor);
    if Oper = 1 then begin
      NewDol := dmDolocila.NovaSifraSQL(Rez);
      dmSQL.Exec('update REZERV_PROSTORI set DOLOCILO_ID = '+IntToStr(NewDol)+
                 ' where REZERVACIJA_ID = '+IntToStr(Rez)+
                   ' and DOLOCILO_ID = '+IntToStr(Dol)+
                   ' and PROSTOR_ID = '+IntToStr(Prostor), 'dbRecepc');
    end;

    if dlgDolocila.Dodajanje then begin
      Stev_S := tblDolocilaKOLIKO_SOB.AsInteger;
      Stev_O := tblDolocilaKOLIKO_OSEB.AsInteger;
      if Oper = 1 then begin
        dmSQL.Exec('update REZERV_PROSTORI set NAZIV_OSEBA = ''' + tblDolocilaNAZIV_OSEBA.AsString + '''' +
                   ' where REZERVACIJA_ID = '+IntToStr(Rez)+
                     ' and DOLOCILO_ID = '+IntToStr(NewDol)+
                     ' and PROSTOR_ID = '+IntToStr(Prostor), 'dbRecepc');
      end;

      PopraviOsnovnoRezervacijo;

      if Oper = 2 then begin
        with dmSobeRezervacije do begin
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

procedure TdlgRezervacije.btnSpreminjanjeClick(Sender: TObject);
begin
  if not btnSpreminjanje.Enabled then Exit;

  ActiveControl := grdDolocila;
  dmDolocila.OpombaJePolna := false;

  dmDolocila.tblDolocila.Refresh;
  if dmDolocila.DolociloJeStornirano OR (not AppGlob.PrivilegijGlob_S_krka_OK) then
    dlgDolocila.Vpogled
  else
    dlgDolocila.Spreminjanje;
//  PoazurirajGumbeGrida;

//  if MsSql then
    dmDolocila.tblDolocila.Refresh;


  PodajSkupajDol_Sob_Oseb;
end;

procedure TdlgRezervacije.btnBrisanjeClick(Sender: TObject);
begin
 { if not btnBrisanje.Enabled then Exit;
  SplosnoBrisanje(dmDolocila.tblDolocila,'Brišem tekoèe doloèilo ?');
//  PoazurirajGumbeGrida; }
end;

procedure TdlgRezervacije.pnlDolocilaEnter(Sender: TObject);
begin
  with dmGlaveRezervacij.tblGlaveRezervacij do
    if State<>dsBrowse then begin
      Post;
      btnCancel.Enabled := False;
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

procedure TdlgRezervacije.grdDolocilaDblClick(Sender: TObject);
begin
  with dmDolocila do
    if tblDolocila.EOF and tblDolocila.BOF then
      btnNoviClick(Sender)
    else
      btnSpreminjanjeClick(Sender);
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
  if (Key = VK_INSERT) AND (ActiveControl<>grdPopust) AND (ActiveControl<>grdPlacila) then begin
      btnNoviClick(Sender);
      Key := 0;
  end;
end;

procedure TdlgRezervacije.PoazurirajDostopa_Prioriteta;
begin
  if not AppGlob.PrivilegijGlob_S_krka_OK then begin
    Panel3.Enabled := false;
    pnlDokum.Enabled := false;
//    pnlDolocila.Enabled := false;

    btnNovi.Enabled := false;
//    btnKopiranje.Enabled := false;
//    btnWord.Enabled := not Prazno;
//    btnMail.Enabled := not Prazno;
//    btnStorno.Enabled := false;
//    btnRazbij.Enabled := false;
    ActiveControl := BitBtn1;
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
  btnKopiranje.Enabled := (not Prazno) AND AppGlob.PrivilegijGlob_S_krka_OK;
  btnWord.Enabled := not Prazno;
  btnMail.Enabled := not Prazno;
  btnStorno.Enabled := (not Prazno) and (not dmDolocila.DolociloJeStornirano) and PrivilegijOK and AppGlob.PrivilegijGlob_S_krka_OK;
  btnRazbij.Enabled := (not Prazno) and (dmDolocila.tblDolocilaKOLIKO_SOB.AsInteger > 1) and AppGlob.PrivilegijGlob_S_krka_OK;
  cbObrat.Enabled := {FIzPogodbe and} Prazno;
end;

procedure TdlgRezervacije.PoazurirajGumbePlacil;
var
  Prazno : Boolean;
begin
  with dmPlacilaRez do
    Prazno := sqlPlacila.EOF and sqlPlacila.BOF;

  {btnDodajanjePlacila.Enabled := (Recepcija_prm<>'CATEZ') OR ((Recepcija_prm='CATEZ') and PrivilegijOK);}
  btnSpreminjanjePlacila.Enabled := (not Prazno) and Glob_PlacilaRezerv {and PrivilegijOK};
  btnBrisanjePlacila.Enabled := (not Prazno) and PrivilegijOK and Glob_PlacilaRezerv;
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

procedure TdlgRezervacije.btnPogodbaClick(Sender: TObject);
{$IFDEF RECEPCIJA}
var
  Pogodba : Integer;
{$ENDIF}
begin
  {$IFDEF RECEPCIJA}
  {!!! ListaPogodb(Pogodba); !!!}
  if frmPogodbeniCenik.Izbira(dmGlaveRezervacij.tblGlaveRezervacijOBRAT_ID.AsInteger, Pogodba) then
    begin
      if dmGlaveRezervacij.tblGlaveRezervacij.State=dsBrowse then
        dmGlaveRezervacij.tblGlaveRezervacij.Edit;
      dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger := Pogodba;
      edPogodba.Modified := true;
      edPogodbaExit(Sender);
    end;
  {$ENDIF}
end;

procedure TdlgRezervacije.edPogodbaEnter(Sender: TObject);
begin
  PrvaPog := dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger;
end;

procedure TdlgRezervacije.edPogodbaExit(Sender: TObject);
var
  jezik,valuta : Integer;
begin
  {$IFDEF RECEPCIJA}
  with dmGlaveRezervacij,dmPogodbeOsnova do
    if (tblGlaveRezervacij.State<>dsBrowse) AND (edPogodba.Modified) then begin

      if (tblGlaveRezervacij['POGODBA_ID']<>Null) then begin

        if tblPogodbe.Locate('POGODBA_ID',tblGlaveRezervacijPOGODBA_ID.AsInteger,[]) then begin
          tblGlaveRezervacij['PARTNER_ID'] := tblPogodbe['POG_PARTNER_ID'];
          tblGlaveRezervacij['NAC_OBRAC_PRO'] := tblPogodbe['NAC_OBRAC_PRO'];
          tblGlaveRezervacij['ZNE_PROVIZIJA1'] := tblPogodbe['ZNE_PROVIZIJA1'];
          tblGlaveRezervacij['ZNE_PROVIZIJA2'] := tblPogodbe['ZNE_PROVIZIJA2'];
          if (dmPogodbe.tblPogodbeOSEBA_ID.AsInteger<>0) AND PrometNosilec_pog_prm then begin
            tblGlaveRezervacij['NOSILEC_ID'] := tblPogodbeOSEBA_ID.AsInteger;
            if edNazivProdajnik.Visible then
              edNazivProdajnik.Text := NazivOsebja(tblGlaveRezervacijNOSILEC_ID.AsInteger);
          end;

          edNazivPartnerja.Text := NazivPartnerja(tblGlaveRezervacijPARTNER_ID.AsInteger);
          edNazivDrzava.Text := NazivDrzave(tblGlaveRezervacijDRZAVA_ID.AsInteger,jezik,valuta);

          PrepisiPogodbenePopuste(PrvaPog,tblGlaveRezervacijPOGODBA_ID.AsInteger);
          frmPogPopust.sqlPopust.Close;
          frmPogPopust.sqlPopust.Open;

          edPogodba.Modified := false;
        end
        else begin
          if Prevedi_prm then
            SplosnaNapaka('Pogrešan broj ugovora !')
          else
            SplosnaNapaka('Napaèna številka pogodbe !');
          tblGlaveRezervacijPOGODBA_ID.FocusControl;
        end;

      end
      else if PrvaPog <> 0 then begin
        PrepisiPogodbenePopuste(PrvaPog, 0);
        frmPogPopust.sqlPopust.Close;
        frmPogPopust.sqlPopust.Open;

        edPogodba.Modified := false;
      end;
    end;
  {$ENDIF}
end;

procedure TdlgRezervacije.cbObratChange(Sender: TObject);
begin
  try
    if dmGlaveRezervacij.tblGlaveRezervacij.State=dsBrowse then
      dmGlaveRezervacij.tblGlaveRezervacij.Edit;
    dmGlaveRezervacij.tblGlaveRezervacij['OBRAT_ID'] := SifraObrataIzPozicije(cbObrat.ItemIndex);
  except
  end;
end;

procedure TdlgRezervacije.FormCreate(Sender: TObject);
begin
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
    Label36.Visible := true;
    edPlacnik.Visible := true;
    edNazivPlacnika.Visible := true;
    btnPlacnik.Visible := true;
  end
  else begin
    Label36.Visible := false;
    edPlacnik.Visible := false;
    edNazivPlacnika.Visible := false;
    btnPlacnik.Visible := false;
  end;

  pnlBarva.Visible := PlahtaMreza_prm;
  btnBarva.Visible := PlahtaMreza_prm;

  Label37.Visible := ShowTujaSifraRez_prm;
  edTujaSif.Visible := ShowTujaSifraRez_prm;

  if Auto_Agenc_prm OR PrikazPlacnik_prm OR (Recepcija_prm='BLED_GHT') OR PlahtaMreza_prm OR ShowTujaSifraRez_prm then begin

    if ShowTujaSifraRez_prm and (not (Auto_Agenc_prm OR PrikazPlacnik_prm OR (Recepcija_prm='BLED_GHT'))) then begin
      Label37.Top := Label36.Top;
      edTujaSif.Top := edPlacnik.Top;
      dlgRezervacije.Height := 619;
      Panel3.Height := 357;
    end
    else if ShowTujaSifraRez_prm then begin
      dlgRezervacije.Height := 638;
      Panel3.Height := 377;
    end
    else begin
      dlgRezervacije.Height := 619;
      Panel3.Height := 357;
    end;

  end
  else begin
    dlgRezervacije.Height := 595;
    Panel3.Height := 333;
  end;


  pnlDokum.Visible := DokumentiWord_prm;
  if pnlDokum.Visible then
    dlgRezervacije.Height := dlgRezervacije.Height + pnlDokum.Height;


  if Auto_Agenc_prm OR (Recepcija_prm='CATEZ') OR (Recepcija_prm='BLED_GHT') then begin
    sqlDokument.Open;
    DBLookupComboBox1.Visible := true;
    DBEdit4.Left := 223;
  end
  else begin
    DBLookupComboBox1.Visible := false;
    DBEdit4.Left := 72;
  end;

  if AvansJeRacun_prm then begin
    btnBrisanjePlacila.Caption := PrevedenTekst('Storno');
  end;


  if Recepcija_prm='LARIX' then begin
    cbStatus.Items.Strings[2] := 'Avans';
    cbStatus.Items.Strings[3] := 'Seminar';
    cbStatus.Items.Strings[4] := 'Informativna';
    cbStatus.Items.Strings[5] := 'Ponudba';
    cbStatus.Items.Add('Opcija');
  end
  else if Recepcija_prm='BLED_GHT' then begin
    cbStatus.Items.Strings[2] := 'V teku';
    cbStatus.Items.Strings[5] := 'Potekla opcija';
    cbStatus.Items.Add('Neobvez. ponudba');
    cbStatus.Items.Add('Napotnica');
  end
  else if Recepcija_prm='HIT' then begin
    cbStatus.Items.Strings[4] := 'Skupina';
    cbStatus.Items.Delete(5);
  end
  else if Recepcija_prm='PALACE' then begin
    cbStatus.Items.Strings[5] := 'Sprejeta ponudba';
    if Prevedi_prm then begin
      cbStatus.Items.Strings[0] := 'Nepotvrðena';
      cbStatus.Items.Strings[1] := 'Potvrðena';
      cbStatus.Items.Strings[2] := 'Ugovorena';
      cbStatus.Items.Strings[4] := 'Ponuda';
      cbStatus.Items.Strings[5] := 'Prejeta ponuda';
    end;
  end
  else if Recepcija_prm='TERME_MB' then begin
    cbStatus.Items.Delete(4);
    cbStatus.Items.Delete(4);
  end
  else if Prevedi_prm then begin
    cbStatus.Items.Strings[0] := 'Nepotvrðena';
    cbStatus.Items.Strings[1] := 'Potvrðena';
    cbStatus.Items.Strings[2] := 'Ugovorena';
    cbStatus.Items.Strings[4] := 'Ponuda';
  end;

  Potrdilo1.Visible := ObdelajPrejemek_prm OR PotrdiloVzorec_prm;
  Ponudba1.Visible := PonudbaVzorec_prm;
  N1.Visible := Poloznica_prm;
  Polonica1.Visible := Poloznica_prm;
  Polonicaakajoi1.Visible := Poloznica_prm;

  miObvestilo.Visible  := not PotrdiDolocilo_prm;

  Obvestilorezervacija1.Visible := PotrdiDolocilo_prm;
  Obvestilodoloilo1.Visible := PotrdiDolocilo_prm;
  ObvestiloVsadoloilo1.Visible := PotrdiDolocilo_prm;

  edDatum.ReadOnly := Recepcija_prm='CATEZ';

end;

procedure TdlgRezervacije.edPartnerExit(Sender: TObject);
begin
  edNazivPartnerja.Clear;
  if dmGlaveRezervacij.PreveriPartnerja and
    (dmGlaveRezervacij.tblGlaveRezervacijPARTNER_ID.AsInteger>0) then begin

    if dmGlaveRezervacij.tblGlaveRezervacij.State=dsBrowse then
      dmGlaveRezervacij.tblGlaveRezervacij.Edit;
    edNazivPartnerja.Text := dmPartner.wstblPartnerNAZIV.AsString;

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
  if not btnDodajanjePlacila.Enabled then Exit;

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
                                          dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger, false);

  finally
    frmIzpisAvRacuna.Free;
    frmIzpisAvRacuna:=Nil;
  end;
end;

procedure TdlgRezervacije.btnSpreminjanjePlacilaClick(Sender: TObject);
var
  Tekst : string;
begin
  if not btnSpreminjanjePlacila.Enabled then Exit;

  if (Obdelaj_EMA_prm OR Obdelaj_ICE_prm) AND (dmPlacilaRez.sqlPlacilaSTEVILKA_RACUNA_EMA.AsInteger<>0) then Exit;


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

  if (dmPlacilaRez.sqlPlacilaRACUN_ID.AsInteger <> 0) OR
     ( (dmPlacilaRez.sqlPlacilaSTATUS.AsInteger = 1) AND
       (dmPlacilaRez.sqlPlacilaDATUM_UPDATE.AsDateTime < Date) ) then begin
    if Prevedi_prm then
      SplosnaNapaka('Akontaciju veè obuhvaèa raèun. Promjena nije dozvoljena !')
    else
      SplosnaNapaka('Akontacija je obraèunana. Spreminjanje ni možno !');

    if AvansJeRacun_prm then begin
      if Prevedi_prm then
        Tekst := 'Potvrdi izpis raèuna'
      else
        Tekst := 'Potrdi ponovni izpis raèuna';

      if MessageDlg(PrevedenTekst(Tekst),mtConfirmation, [mbYes, mbNo], 0) = mrYes then
        IzisiRacun;
    end;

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
begin
  if not btnBrisanjePlacila.Enabled then
    Exit;

  if (AvansJeRacun_prm AND StatusRacunaOK(dmPlacilaRez.sqlPlacilaRACUN_ID.AsInteger) AND
       ( (dmPlacilaRez.sqlPlacilaSTATUS.AsInteger = 0) OR
         (dmPlacilaRez.sqlPlacilaSTATUS.AsInteger = 1)
       )
     ) OR
     ((not AvansJeRacun_prm) AND
       (dmPlacilaRez.sqlPlacilaRACUN_ID.AsInteger = 0) AND
       ( (dmPlacilaRez.sqlPlacilaSTATUS.AsInteger = 0) OR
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
        dmPlacilaRez.StornoPlacila;
        IzisiRacun;
        with dmPlacilaRez do begin
          sqlPlacila.Close;
          sqlPlacila.Open;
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
      if (Obdelaj_EMA_prm OR Obdelaj_ICE_prm) AND (dmPlacilaRez.sqlPlacilaSTEVILKA_RACUNA_EMA.AsInteger<>0) then begin
        if Prevedi_prm then
          Tekst := 'Potvrdi stornaciju KARTIÈNE UPLATA'
        else
          Tekst := 'Potrdi storniranje KARTIÈNEGA PLAÈILA';
        OK := Application.MessageBox(PChar(PrevedenTekst(Tekst)), PChar(PrevedenTekst('Storno')),
                                     MB_ICONINFORMATION+MB_YESNO) = IDYES;

        if OK then begin
          dlgRezervacije.Enabled := false;

          if Obdelaj_ICE_prm then
            OK := ObdelajStorno_ICE(IniDat_ICE_prm,
                                    dmPlacilaRez.sqlPlacilaSTEVILKA_RACUNA_EMA.AsString,
                                    dmPlacilaRez.sqlPlacilaDEVIZNI_ZNESEK.AsFloat, VodilnaValuta_prm,
                                    St_POS_prm, dmPlacilaRez.sqlPlacilaOSEBA_ID.AsInteger);

          {else if Obdelaj_EMA_prm then
            OK := ObdelajStorno_EMA(tblRacuni_placSTEVILKA_RACUNA_EMA.AsInteger,
                                    tblRacuni_placPOZICIJA.AsInteger,
                                    tblRacuni_placOSEBA_ID.AsInteger,
                                    tblRacuni_placZNESEK.AsFloat);}

          dlgRezervacije.Enabled := true;

          if OK then
            dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,Now,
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
                  OK := frmDodajPartner.VstaviPartnerja(dmGlaveRezervacij.tblGlaveRezervacijOBRAT_ID.AsInteger,AppGlob.Uporabnik,Partner)
                else
                  OK := frmDodajPartner.VsebinaVstaviPartnerja(dmGlaveRezervacij.tblGlaveRezervacijOBRAT_ID.AsInteger,AppGlob.Uporabnik,Partner);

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
//  if MsSql then
    dmDolocila.tblDolocila.Refresh;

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
                   IntToStr(tblGlaveRezervacij['REZERVACIJA_ID'])+')';

        dmDolocila.TekociPrikaz := Null;
        dmDolocila.TekociPrikaz := dmGlaveRezervacij.tblGlaveRezervacij['REZERVACIJA_ID'];

        dlgRezervacije.FormShow(Self);
      end;
    end;
  end;
end;

procedure TdlgRezervacije.dsDolocilaDataChange(Sender: TObject; Field: TField);
begin
  PoazurirajGumbeGrida;
end;

procedure TdlgRezervacije.FormActivate(Sender: TObject);
begin
  Screen.Cursor := crDefault;
end;

procedure TdlgRezervacije.btnWordClick(Sender: TObject);
begin
  ActiveControl := grdDolocila;
  E_mail := false;

  if Trim(dmGlaveRezervacij.tblGlaveRezervacijNAZIV_OSEBA.AsString)<>'' then begin
    if (Recepcija_prm='CATEZ') OR Poloznica_prm OR PotrdiDolocilo_prm OR PonudbaVzorec_prm OR PotrdiloVzorec_prm then begin
      with Sender as TBitBtn do
        popWord.Popup(dlgRezervacije.Left+Left+3,dlgRezervacije.Top+pnlDolocila.Top+Top+Height+28);
    end
    else
      dmDolocila.IzpisVWord(1,0, false,E_mail);
  end
  else begin
    if Prevedi_prm then
      SplosnaNapaka('Naziv gosta u rezervaciji nije upisan !')
    else
      SplosnaNapaka('Naziv gosta v rezervaciji ni podan !');
  end;
end;

procedure TdlgRezervacije.btnMailClick(Sender: TObject);
begin
  ActiveControl := grdDolocila;
  E_mail := true;

  if Trim(dmGlaveRezervacij.tblGlaveRezervacijNAZIV_OSEBA.AsString)<>'' then begin
    if (Recepcija_prm='CATEZ') OR Poloznica_prm OR PotrdiDolocilo_prm OR PonudbaVzorec_prm OR PotrdiloVzorec_prm then begin
      with Sender as TBitBtn do
        popWord.Popup(dlgRezervacije.Left+Left+3,dlgRezervacije.Top+pnlDolocila.Top+Top+Height+28);
    end
    else
      dmDolocila.IzpisVWord(1,0, false,E_mail);
  end
  else begin
    if Prevedi_prm then
      SplosnaNapaka('Naziv gosta u rezervaciji nije upisan !')
    else
      SplosnaNapaka('Naziv gosta v rezervaciji ni podan !');
  end;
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

procedure TdlgRezervacije.Obvestilovsadoloilo1Click(Sender: TObject);
begin
  dmDolocila.IzpisVWord(1,2, false,E_mail);
end;

procedure TdlgRezervacije.Ponudba1Click(Sender: TObject);
begin
  dmDolocila.IzpisVWord(4,0, false,E_mail);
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
      if edPogodba.Enabled and edPogodba.Visible then
        ActiveControl := edPogodba
      else
        ActiveControl := edOseba;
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
  Tekst : string;
begin
  if Stornirano then begin
    Stornirano := false;
    CanClose := True;
    cbStatus.Enabled := true;
    Panel3.Enabled := true;
    pnlDokum.Enabled := true;
    btnNovi.Enabled := true;
    ModalResult := mrOk;
    Exit;
  end
  else if (ModalResult=mrCancel) AND (not btnCancel.Enabled) then begin
    CanClose := false;
    Exit;
  end;

  CanClose := True;
  cbStatus.Enabled := true;
  Panel3.Enabled := true;
  pnlDokum.Enabled := true;
  btnNovi.Enabled := true;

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
          dmGlaveRezervacij.tblGlaveRezervacij.Delete;
//        else
//          dmGlaveRezervacij.tblGlaveRezervacij.Cancel;
        ModalResult := mrCancel;
      end
      else
        CanClose := False;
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
  ActiveControl := edOseba;
  with dmGlaveRezervacij,dmGostiIzbira {,dmGosti,frmGosti} do
    begin
      if true{(Recepcija_prm = 'HIT') OR (Recepcija_prm = 'CATEZ')} then begin
        if ListaVsehGostov(Gost,Naziv,naslov,kraj,rojen,opomba,drz_id,spo) then begin
          if tblGlaveRezervacij.State=dsBrowse then
            tblGlaveRezervacij.Edit;

          try
            dmSQL1:=TdmSql.Create(self);
            dmsql1.query('SELECT NAZIV, NAS_ULICA, NAS_POSTA, NAS_KRAJ, TEL, FAX, EMAIL, DRZAVA_ID, SPOL, POPUST_ID, ODSTOTEK '+
                        'FROM GOST WHERE GOST_ID='+FloatToStr(Gost),'dbRecepc');
            if not dmsql1.Prazno then begin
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
                tblGlaveRezervacij['FAX'] := dmsql1.sql.fieldbyname('FAX').AsString;
                tblGlaveRezervacij['EMAIL'] := dmsql1.sql.fieldbyname('EMAIL').AsString;
            //  end;

            SifraGosta := Gost;
            PrepisiGostPopust(SifraGosta, Pop_id, Pop_proc);
            edNazivDrzava.Text := NazivDrzave(dmGlaveRezervacij.tblGlaveRezervacijDRZAVA_ID.AsInteger,jezik,valuta);
            PrikaziCRM_HOTEL;
          end;

          finally
            dmSQL1.Free;
            dmSQL1:=Nil;
          end;

        end;
      end
      else begin
        if IzbiraGosta(Gost) then
          begin
            if tblGlaveRezervacij.State=dsBrowse then
              tblGlaveRezervacij.Edit;
            tblGlaveRezervacij['NAZIV_OSEBA'] := tblGostiIzbiraNAZIV.AsString;
            if not FIzPogodbe then begin
              tblGlaveRezervacij['NAS_ULICA'] := tblGostiIzbiraNAS_ULICA.AsString;
              tblGlaveRezervacij['POSTA_ID'] := tblGostiIzbiraNAS_POSTA.AsString;
              tblGlaveRezervacij['NAS_POSTA'] := tblGostiIzbiraNAS_KRAJ.AsString;
              tblGlaveRezervacij['TEL'] := tblGostiIzbiraTEL.AsString;
              tblGlaveRezervacij['FAX'] := tblGostiIzbiraFAX.AsString;
              tblGlaveRezervacij['EMAIL'] := tblGostiIzbiraEMAIL.AsString;
            end;
            tblGlaveRezervacij['SPOL'] := tblGostiIzbiraSPOL.AsString;
            tblGlaveRezervacij['DRZAVA_ID'] := tblGostiIzbiraDRZAVA_ID.AsInteger;
            edNazivDrzava.Text := NazivDrzave(dmGlaveRezervacij.tblGlaveRezervacijDRZAVA_ID.AsInteger,jezik,valuta);
            SifraGosta := tblGostiIzbiraGOST_ID.Value;
  //          PrepisiGostPopust(SifraGosta, tblGostiIzbiraPOPUST_ID.AsInteger, tblGostiIzbiraODSTOTEK.AsFloat);
  //          tblGlaveRezervacij['NAZIV_OSEBA'] := tblGostiNAZIV.AsString;
  //          tblGlaveRezervacij['NAS_ULICA'] := tblGostiNAS_ULICA.AsString;
  //          tblGlaveRezervacij['NAS_POSTA'] := tblGostiNAS_KRAJ.AsString;
  //          tblGlaveRezervacij['POSTA_ID'] := tblGostiNAS_POSTA.AsString;
  //          tblGlaveRezervacij['SPOL'] := tblGostiSPOL.AsString;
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
      ActiveControl := edOseba;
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

            tblGlaveRezervacij['NAZIV_OSEBA'] := dmGosti.tblGostiNAZIV.AsString;
          //  if not FIzPogodbe then begin
              tblGlaveRezervacij['NAS_ULICA'] := dmGosti.tblGostiNAS_ULICA.AsString;
              tblGlaveRezervacij['POSTA_ID'] := dmGosti.tblGostiNAS_POSTA.AsString;
              tblGlaveRezervacij['NAS_POSTA'] := dmGosti.tblGostiNAS_KRAJ.AsString;
              tblGlaveRezervacij['TEL'] := dmGosti.tblGostiTEL.AsString;
              tblGlaveRezervacij['FAX'] := dmGosti.tblGostiFAX.AsString;
              tblGlaveRezervacij['EMAIL'] := dmGosti.tblGostiEMAIL.AsString;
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
          if tblGlaveRezervacij.State=dsInsert then begin
            dlgGosti.PriimekInImeGosta:=Trim(tblGlaveRezervacijNAZIV_OSEBA.AsString);
            {dlgGosti.PriimekGosta:=Trim(Edit1.text);
            dlgGosti.ImeGosta:=Trim(Edit2.text);}
            DrzavaId := tblGlaveRezervacijDRZAVA_ID.AsInteger;
            DatRojen:=0;
            IzbranaRez := 0;
            IzbraniNazivGosta := tblGlaveRezervacijNAZIV_OSEBA.AsString;
          end
          else begin
            dlgGosti.PriimekInImeGosta:=Trim(tblGlaveRezervacijNAZIV_OSEBA.AsString);
            IzbranaRez := tblGlaveRezervacijREZERVACIJA_ID.AsInteger;
            IzbraniNazivGosta := tblGlaveRezervacijNAZIV_OSEBA.AsString;
          end;

          dlgGosti.IzPrijave := false;
          if dlgGosti.dodajanje then begin
            if tblGlaveRezervacij.State=dsBrowse then
              tblGlaveRezervacij.Edit;
            tblGlaveRezervacij['NAZIV_OSEBA'] := dmGosti.tblGostiNAZIV.AsString;
         //   if not FIzPogodbe then begin
              tblGlaveRezervacij['NAS_ULICA'] := dmGosti.tblGostiNAS_ULICA.AsString;
              tblGlaveRezervacij['POSTA_ID'] := dmGosti.tblGostiNAS_POSTA.AsString;
              tblGlaveRezervacij['NAS_POSTA'] := dmGosti.tblGostiNAS_KRAJ.AsString;
              tblGlaveRezervacij['TEL'] := dmGosti.tblGostiTEL.AsString;
              tblGlaveRezervacij['FAX'] := dmGosti.tblGostiFAX.AsString;
              tblGlaveRezervacij['EMAIL'] := dmGosti.tblGostiEMAIL.AsString;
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
      ActiveControl := grdSubGost;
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
      sqlSubGostCRM.Visible := SAVA_Tocka_prm;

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
    ActiveControl := edOpisZdrav;
  end
  else begin
    edOpisZdrav.Visible := false;
    ActiveControl := cbParticipac;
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
        ActiveControl:=edDrzava;
        edDrzava.SelectAll;
      end;
    end
    else begin
      if Prevedi_prm then
        Tekst := 'Birani znaki nisu brojke!'
      else
        Tekst := 'Vnešeni znaki niso številke!';
      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
      ActiveControl:=edDrzava;
      edDrzava.SelectAll;
    end;
  end;
end;

procedure TdlgRezervacije.btnDodajanjePopustClick(Sender: TObject);
begin
  if not btnDodajanjePopust.Enabled then Exit;

  with frmPogPopust do begin
    sqlPopust.Insert;
    sqlPopust['POG_REZ_ID'] := dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger;
    sqlPopust['POZICIJA'] := NovaPozicija_pop_rez(sqlPopustPOG_REZ_ID.AsInteger);

    PopObrat := dmGlaveRezervacij.tblGlaveRezervacijOBRAT_ID.AsInteger;

    DodajanjePopusta;

    sqlPopust.Close;
    sqlPopust.Open;
  end;

  PoazurirajGumbePopust;
end;

procedure TdlgRezervacije.btnSpreminjanjePopustClick(Sender: TObject);
begin
  if not btnSpreminjanjePopust.Enabled then Exit;

  with frmPogPopust do begin
    PopObrat := dmGlaveRezervacij.tblGlaveRezervacijOBRAT_ID.AsInteger;

    SpreminjanjePopusta;

    sqlPopust.Close;
    sqlPopust.Open;
  end;

  PoazurirajGumbePopust;
end;

procedure TdlgRezervacije.btnBrisanjePopustClick(Sender: TObject);
var
  Tekst : string;
begin
  if not btnBrisanjePopust.Enabled then Exit;

  if Prevedi_prm then
    Tekst := 'Potvrdi brisanje popusta'
  else
    Tekst := 'Brišem tekoèi popust ?';

  SplosnoBrisanje(frmPogPopust.sqlPopust,Tekst);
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

procedure TdlgRezervacije.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  frmPogPopust.sqlPopust.Close;
  dmPlacilaRez.sqlPlacila.Close;
  {if Auto_Agenc_prm then
    sqlDokument.Close;}
end;

procedure TdlgRezervacije.pnlPopProvEnter(Sender: TObject);
begin
  with dmGlaveRezervacij.tblGlaveRezervacij do
    if State<>dsBrowse then begin
      Post;
      btnCancel.Enabled := False;
    end;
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
  if ObvezenProdajnik_prm OR (dmGlaveRezervacij.tblGlaveRezervacijNOSILEC_ID.AsInteger>0) then begin
    if ObvezenProdajnik_prm then
      edNazivProdajnik.Text := NazivOsebjaFunkcija(ID_Prodajnik_prm, dmGlaveRezervacij.tblGlaveRezervacijNOSILEC_ID.AsInteger)
    else
      edNazivProdajnik.Text := NazivOsebja(dmGlaveRezervacij.tblGlaveRezervacijNOSILEC_ID.AsInteger);
    if edNazivProdajnik.Text='' then
      ActiveControl := edProdajnik;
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

procedure TdlgRezervacije.edOpcijaChange(Sender: TObject);
begin
  if (dmGlaveRezervacij.tblGlaveRezervacij.State in [dsInsert,dsEdit]) AND
     (edOpcija.Text = '  .  .    ') then
    dmGlaveRezervacij.tblGlaveRezervacij['DAT_OPCIJA'] := null;
end;

procedure TdlgRezervacije.edOpcijaExit(Sender: TObject);
begin
  if (dmGlaveRezervacij.tblGlaveRezervacij.State in [dsInsert,dsEdit]) AND
     (dmGlaveRezervacij.tblGlaveRezervacij['DAT_OPCIJA'] <> null) then
    if (dmGlaveRezervacij.tblGlaveRezervacijDAT_OPCIJA.AsDateTime>Date+730) OR
       (dmGlaveRezervacij.tblGlaveRezervacijDAT_OPCIJA.AsDateTime<=Date) then
      if MessageDlg(PrevedenTekst('JE LETNICA PRAVILNA ???'), mtWarning, [mbYes, mbNo], 0) <> mrYes then
        ActiveControl:=edOpcija;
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
                  OK := frmDodajPartner.VstaviPartnerja(dmGlaveRezervacij.tblGlaveRezervacijOBRAT_ID.AsInteger,AppGlob.Uporabnik,Partner)
                else
                  OK := frmDodajPartner.VsebinaVstaviPartnerja(dmGlaveRezervacij.tblGlaveRezervacijOBRAT_ID.AsInteger,AppGlob.Uporabnik,Partner);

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
var
  jezik,valuta : Integer;
begin
  if Key = VK_Return then
    with dmGlaveRezervacij do begin
      tblGlaveRezervacij['NAZIV_OSEBA'] := sqlSubGostNAZIV.AsString;
      tblGlaveRezervacij['NAS_ULICA'] := sqlSubGostNAS_ULICA.AsString;
      tblGlaveRezervacij['POSTA_ID'] := sqlSubGostNAS_POSTA.AsString;
      tblGlaveRezervacij['NAS_POSTA'] := sqlSubGostNAS_KRAJ.AsString;
      tblGlaveRezervacij['TEL'] := sqlSubGostTEL.AsString;
      tblGlaveRezervacij['FAX'] := sqlSubGostFAX.AsString;
      tblGlaveRezervacij['EMAIL'] := sqlSubGostEMAIL.AsString;
      tblGlaveRezervacij['SPOL'] := sqlSubGostSPOL.AsString;
      tblGlaveRezervacij['DRZAVA_ID'] := sqlSubGostDRZAVA_ID.AsInteger;
      edNazivDrzava.Text := NazivDrzave(dmGlaveRezervacij.tblGlaveRezervacijDRZAVA_ID.AsInteger,jezik,valuta);
      SifraGosta := sqlSubGostGOST_ID.Value;
      PrepisiGostPopust(SifraGosta, sqlSubGostPOPUST_ID.AsInteger, sqlSubGostODSTOTEK.AsFloat);
      PrikaziCRM_HOTEL;
    end;
end;

procedure TdlgRezervacije.edOsebaEnter(Sender: TObject);
begin
  TestGost := true;
end;

procedure TdlgRezervacije.PrikaziCRM_HOTEL;
var Nivo : string;
    Stanje : double;
begin
  Panel9.Visible := false;
  if SAVA_Tocka_prm AND dmGlaveRezervacij.GostIzSifranta AND (dmGlaveRezervacij.SifraGosta<>0) AND JeCRM_Gost(dmGlaveRezervacij.SifraGosta, Nivo, Stanje) then begin
    Panel9.Visible := true;
    lbl_R_vr.Caption := Nivo;
    lbl_K_vr.Caption := FormatFloat('##,###,##0.00', Stanje);

    if AutoCRM_opombe_prm then
      SpeedButton5Click(Self);
  end

  else if (Recepcija_prm='HIT') AND (dmGlaveRezervacij.SifraGosta <> 0) AND ObstajaCRM_HOTEL(1, dmGlaveRezervacij.SifraGosta) then
    ListaCRM_HOTEL(1, dmGlaveRezervacij.SifraGosta);
end;

procedure TdlgRezervacije.cbStatusExit(Sender: TObject);
var
  Tekst : string;
  I : integer;
begin
  with dmGlaveRezervacij,cbStatus do
    if (tblGlaveRezervacij.State <> dsInsert) AND (tblGlaveRezervacij['STATUS'] <> FStatRez) then begin

      if Prevedi_prm then
        Tekst := 'Potvrdi promjenu statusa rezervacije'
      else
        Tekst := 'Potrdi spremembo statusa rezervacije';

      if MessageDlg(PrevedenTekst(Tekst),mtConfirmation, [mbYes, mbNo], 0) <> mrYes then begin
        tblGlaveRezervacij['STATUS'] := FStatRez;
        TekociStatus := tblGlaveRezervacij['STATUS'];
        I := Pos(tblGlaveRezervacij['STATUS'],CrkeStatusa);
        if I=0 then I := 1;
        ItemIndex := I-1;
      end;
    end;
end;

procedure TdlgRezervacije.SpeedButton1Click(Sender: TObject);
begin
  pnlOpomba.Visible := true;
  pnlOpomba.Top := edPosta.Top;
  pnlOpomba.Left := DBLookupComboBox1.Left;
  pnlOpomba.Width := 500;
  pnlOpomba.Height := 150;
  ActiveControl := Memo1;
end;

procedure TdlgRezervacije.Memo1Enter(Sender: TObject);
begin
  Memo1.Text := Odkodiraj_KK(dmGlaveRezervacij.tblGlaveRezervacijPODATKI.AsString);
end;

procedure TdlgRezervacije.Memo1Exit(Sender: TObject);
var
  Niz : string;
begin
  pnlOpomba.Visible := false;
  Niz := Zakodiraj_KK(Copy(Memo1.Text,1,500));
  if dmGlaveRezervacij.tblGlaveRezervacijPODATKI.AsString <> Niz then begin
    if dmGlaveRezervacij.tblGlaveRezervacij.State=dsBrowse then
      dmGlaveRezervacij.tblGlaveRezervacij.Edit;

    dmGlaveRezervacij.tblGlaveRezervacijPODATKI.AsString := Niz;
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

function TdlgRezervacije.Zakodiraj_KK(Niz : string) : string;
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

procedure TdlgRezervacije.grdSubGostCalcCellColors(Sender: TObject;
  Field: TField; State: TGridDrawState; Highlight: Boolean; AFont: TFont;
  ABrush: TBrush);
begin
  if SAVA_Tocka_prm then
    if Trim(sqlSubGostCRM.AsString) <> '' then begin
      AFont.Color := clGreen;
//      Highlight := true;
//      AFont.Style := [fsBold];
    end;
end;

procedure TdlgRezervacije.SpeedButton5Click(Sender: TObject);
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

end.
