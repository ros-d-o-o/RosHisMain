unit DialogGosti;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms,
  Dialogs, wwdblook, StdCtrls, wwdbedit, Wwdotdot, Wwdbcomb, Mask, DBCtrls,
  Buttons, ExtCtrls, ComCtrls, Db, Wwdatsrc, Grids, DBGrids,
  wwdbdatetimepicker, checklst, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxCheckListBox, cxDBCheckListBox,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxTextEdit, cxDBEdit, dxSkinsCore, dxSkinOffice2010Blue, cxCustomListBox, dxSkinOffice2010Silver,
  FormROpombe, DataROpomba, System.UITypes, cxScrollBox;

//{$DEFINE HIT_GOST}

type Tkodiraj=function(str:ShortString):ShortString;
type TDEkodiraj=function(str:ShortString):ShortString;
type
  TPonudba = class
    Id: Integer;
    Barva: TColor;
  end;
type
  TdlgGosti = class(TForm)
    Panel1: TPanel;
    StatusBar1: TStatusBar;
    pnlButtons: TPanel;
    btnOk: TButton;
    btnCancel: TButton;
    btnPrijavnica: TButton;
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    TabSheet2: TTabSheet;
    ScrollBox1: TScrollBox;
    pnlOpom: TPanel;
    Label25: TLabel;
    Label27: TLabel;
    DBEdit8: TDBEdit;
    VrstaVize: TwwDBComboBox;
    StVize: TDBEdit;
    Veljavnost: TwwDBDateTimePicker;
    DBEdit10: TDBEdit;
    pnlKK: TPanel;
    Label30: TLabel;
    SpeedButton1: TButton;
    DBEdit11: TcxDBTextEdit;
    pnlOpomba: TPanel;
    Memo1: TMemo;
    Panel4: TPanel;
    ScrollBox2: TScrollBox;
    Panel5: TPanel;
    Label39: TLabel;
    Label40: TLabel;
    DBEdit12: TDBEdit;
    DBEdit13: TDBEdit;
    Panel6: TPanel;
    Label41: TLabel;
    edPriimekIme: TDBEdit;
    Panel7: TPanel;
    GroupBox1: TGroupBox;
    GroupBox2: TGroupBox;
    GroupBox3: TGroupBox;
    GroupBox4: TGroupBox;
    Label42: TLabel;
    wwDBComboBox2: TwwDBComboBox;
    Label43: TLabel;
    DBEdit14: TDBEdit;
    Label44: TLabel;
    DBEdit15: TDBEdit;
    Label45: TLabel;
    DBEdit16: TDBEdit;
    Edit2: TEdit;
    Label46: TLabel;
    DBEdit17: TDBEdit;
    Label47: TLabel;
    DBEdit18: TDBEdit;
    DBEdit19: TDBEdit;
    Label48: TLabel;
    DBEdit20: TDBEdit;
    Edit3: TEdit;
    Label49: TLabel;
    DBEdit21: TDBEdit;
    Label50: TLabel;
    DBEdit22: TDBEdit;
    Label51: TLabel;
    DBEdit23: TDBEdit;
    Label52: TLabel;
    DBEdit24: TDBEdit;
    Label54: TLabel;
    DBEdit26: TcxDBTextEdit;
    SpeedButton4: TButton;
    Label55: TLabel;
    DBEdit27: TDBEdit;
    Edit4: TEdit;
    DBEdit28: TDBEdit;
    Label56: TLabel;
    Label57: TLabel;
    wwDBLookupCombo2: TwwDBLookupCombo;
    clbTipi: TCheckListBox;
    sqlPonudbe: TFDQuery;
    sqlPonudbePONUDBA_ID: TFloatField;
    sqlPonudbeNAZIV: TStringField;
    sqlPonudbeOPIS: TStringField;
    Memo2: TMemo;
    Label61: TLabel;
    Label59: TLabel;
    wwDBLookupCombo3: TwwDBLookupCombo;
    Label62: TLabel;
    DBEdit29: TDBEdit;
    gb_PZ: TGroupBox;
    Label63: TLabel;
    Label64: TLabel;
    DBEdit31: TDBEdit;
    Edit5: TEdit;
    SpeedButton5: TButton;
    pnlSprememba: TPanel;
    Label67: TLabel;
    edOsebaSprem: TEdit;
    DBEdit33: TDBEdit;
    pnlPartner: TPanel;
    PartnerID: TDBEdit;
    PartnerNaziv: TEdit;
    Label69: TLabel;
    pnlWRM: TPanel;
    Label70: TLabel;
    wwDBComboBox5: TwwDBComboBox;
    Label73: TLabel;
    DBEdit35: TDBEdit;
    wwDBLookupCombo4: TwwDBLookupCombo;
    Panel10: TPanel;
    wwDBLookupCombo5: TwwDBLookupCombo;
    Label74: TLabel;
    Label75: TLabel;
    GroupBox5: TGroupBox;
    Label76: TLabel;
    wwDBLookupCombo6: TwwDBLookupCombo;
    btnOpomba: TButton;
    DBEdit36: TDBEdit;
    Panel2: TPanel;
    Label23: TLabel;
    Label24: TLabel;
    DBEdit6: TDBEdit;
    DBEdit7: TDBEdit;
    Panel11: TPanel;
    Label4: TLabel;
    NAZIV: TDBEdit;
    DBEdit3: TDBEdit;
    GroupBox6: TGroupBox;
    Label5: TLabel;
    SPOL: TwwDBComboBox;
    Label2: TLabel;
    TIP_GOST: TwwDBComboBox;
    Label6: TLabel;
    DAT_ROJSTVA: TDBEdit;
    Label8: TLabel;
    KRAJ_ROJSTVA: TDBEdit;
    Label29: TLabel;
    DBEdit9: TDBEdit;
    Edit1: TEdit;
    GroupBox7: TGroupBox;
    Label9: TLabel;
    NAS_ULICA: TDBEdit;
    Label10: TLabel;
    NAS_POSTA: TDBEdit;
    NAS_KRAJ: TDBEdit;
    Label13: TLabel;
    DRZAVA_ID: TDBEdit;
    DRZAVA: TEdit;
    Label17: TLabel;
    TITULA: TDBEdit;
    Label18: TLabel;
    DBEdit4: TDBEdit;
    Label72: TLabel;
    DBEdit34: TDBEdit;
    Label65: TLabel;
    DBEdit30: TDBEdit;
    Label22: TLabel;
    DBEdit5: TDBEdit;
    Label19: TLabel;
    TIP_OS_DOK: TwwDBComboBox;
    ID_OS_DOK: TDBEdit;
    GroupBox8: TGroupBox;
    SPOROCILA1: TwwDBComboBox;
    Label34: TLabel;
    cbSporocila_prek1: TcxDBCheckListBox;
    DBCheckBox2: TDBCheckBox;
    wwDBDateTimePicker3: TwwDBDateTimePicker;
    Label7: TLabel;
    wwDBComboBox6: TwwDBComboBox;
    SpeedButton6: TButton;
    GroupBox9: TGroupBox;
    Label3: TLabel;
    wwDBLookupCombo1: TwwDBLookupCombo;
    Label71: TLabel;
    wwDBDateTimePicker2: TwwDBDateTimePicker;
    Label38: TLabel;
    Oseba_id: TDBEdit;
    OsebaNaziv: TEdit;
    Label28: TLabel;
    Popust_id: TDBEdit;
    POPUST: TEdit;
    Odstotek: TDBEdit;
    Label21: TLabel;
    Label26: TLabel;
    OPOMBA: TDBEdit;
    SpeedButton3: TButton;
    Label15: TLabel;
    DBEdit1: TDBEdit;
    Label16: TLabel;
    DBEdit2: TDBEdit;
    edPromet: TEdit;
    Label35: TLabel;
    SpeedButton2: TButton;
    Label11: TLabel;
    wwDBDateTimePicker4: TwwDBDateTimePicker;
    CheckBox1: TCheckBox;
    gpGostGlava: TGridPanel;
    Label1: TLabel;
    GOST_ID: TDBEdit;
    Label12: TLabel;
    DBEdit32: TDBEdit;
    btnSFgost: TButton;
    btn_ScanLista: TSpeedButton;
    btn_IR: TSpeedButton;
    btnCRM_P: TButton;
    btnCRM_R: TButton;
    Label53: TLabel;
    wwDBComboBox3: TwwDBComboBox;
    DBEdit25: TDBEdit;
    GroupBox10: TGroupBox;
    DBCheckBox3: TDBCheckBox;
    wwDBDateTimePicker5: TwwDBDateTimePicker;
    DBEdit37: TDBEdit;
    btnDeaktivacija: TButton;
    Label58: TLabel;
    DBCheckBox1: TDBCheckBox;
    wwDBDateTimePicker1: TwwDBDateTimePicker;
    wwDBComboBox4: TwwDBComboBox;
    Splitter1: TSplitter;
    pnlOpombeGost: TPanel;
    Label14: TLabel;
    DBEdit38: TDBEdit;
    Label20: TLabel;
    DBEdit39: TDBEdit;
    sqlPonudbeBARVA: TStringField;
    wwDBLookupCombo7: TwwDBLookupCombo;
    Label31: TLabel;
    DBText1: TDBText;
    Label32: TLabel;
    wwDBLookupCombo8: TwwDBLookupCombo;
    procedure TIP_GOSTExit(Sender: TObject);
    procedure DRZAVA_IDChange(Sender: TObject);
    procedure DRZAVA_IDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DRZAVA_IDExit(Sender: TObject);
    procedure NAS_POSTAExit(Sender: TObject);
    procedure NAS_POSTAKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure NAZIVExit(Sender: TObject);
    procedure btnOkClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DAT_ROJSTVAExit(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure SPOLExit(Sender: TObject);
    procedure SPOLEnter(Sender: TObject);
    procedure DRZAVA_IDEnter(Sender: TObject);
    procedure Popust_idChange(Sender: TObject);
    procedure Popust_idKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure Popust_idExit(Sender: TObject);
    procedure DBEdit6Exit(Sender: TObject);
    procedure Panel2Exit(Sender: TObject);
    procedure DBEdit7Exit(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure wwDBDateTimePicker1Exit(Sender: TObject);
    procedure KRAJ_ROJSTVAExit(Sender: TObject);
    procedure NAS_ULICAExit(Sender: TObject);
    procedure ID_OS_DOKExit(Sender: TObject);
    procedure NAS_KRAJExit(Sender: TObject);
    procedure VeljavnostExit(Sender: TObject);
    procedure btn_IRClick(Sender: TObject);
    procedure DBEdit9Change(Sender: TObject);
    procedure DBEdit9Exit(Sender: TObject);
    procedure DBEdit9KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnPrijavnicaClick(Sender: TObject);
    procedure DBEdit10Change(Sender: TObject);
    procedure DBEdit10Exit(Sender: TObject);
    procedure DBEdit10KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBEdit11Enter(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
    procedure DBEdit11Exit(Sender: TObject);
    procedure btnCRM_PClick(Sender: TObject);
    procedure btnCRM_RClick(Sender: TObject);
    procedure btn_ScanListaClick(Sender: TObject);
    procedure NAZIVEnter(Sender: TObject);
    procedure SpeedButton2Click(Sender: TObject);
    procedure SPOROCILA1Exit(Sender: TObject);
    procedure TIP_GOSTEnter(Sender: TObject);
    procedure SpeedButton3Click(Sender: TObject);
    procedure Memo1Exit(Sender: TObject);
    procedure Memo1Enter(Sender: TObject);
    procedure Oseba_idChange(Sender: TObject);
    procedure Oseba_idKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure Oseba_idExit(Sender: TObject);
    procedure edPriimekImeExit(Sender: TObject);
    procedure DBEdit15Exit(Sender: TObject);
    procedure DBEdit16Exit(Sender: TObject);
    procedure DBEdit17Exit(Sender: TObject);
    procedure DBEdit20Exit(Sender: TObject);
    procedure DBEdit25Exit(Sender: TObject);
    procedure DBEdit26Enter(Sender: TObject);
    procedure DBEdit26Exit(Sender: TObject);
    procedure SpeedButton4Click(Sender: TObject);
    procedure wwDBComboBox4Exit(Sender: TObject);
    procedure DBEdit27Exit(Sender: TObject);
    procedure DBCheckBox1Exit(Sender: TObject);
    procedure Memo2Exit(Sender: TObject);
    procedure SpeedButton5Click(Sender: TObject);
    procedure DBEdit5Exit(Sender: TObject);
    procedure DBEdit17KeyPress(Sender: TObject; var Key: Char);
    procedure edPriimekImeKeyPress(Sender: TObject; var Key: Char);
    procedure DBEdit12KeyPress(Sender: TObject; var Key: Char);
    procedure DBEdit13KeyPress(Sender: TObject; var Key: Char);
    procedure wwDBComboBox2KeyPress(Sender: TObject; var Key: Char);
    procedure DBEdit14KeyPress(Sender: TObject; var Key: Char);
    procedure DBEdit18KeyPress(Sender: TObject; var Key: Char);
    procedure DBEdit19KeyPress(Sender: TObject; var Key: Char);
    procedure NAZIVKeyPress(Sender: TObject; var Key: Char);
    procedure DBEdit6KeyPress(Sender: TObject; var Key: Char);
    procedure DBEdit7KeyPress(Sender: TObject; var Key: Char);
    procedure SPOLKeyPress(Sender: TObject; var Key: Char);
    procedure DAT_ROJSTVAKeyPress(Sender: TObject; var Key: Char);
    procedure NAS_ULICAKeyPress(Sender: TObject; var Key: Char);
    procedure NAS_POSTAKeyPress(Sender: TObject; var Key: Char);
    procedure NAS_KRAJKeyPress(Sender: TObject; var Key: Char);
    procedure PartnerIDChange(Sender: TObject);
    procedure PartnerIDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure PartnerIDExit(Sender: TObject);
    procedure cbSporocila_prek1Exit(Sender: TObject);
    procedure clbTipiExit(Sender: TObject);
    procedure wwDBLookupCombo1Exit(Sender: TObject);
    procedure btnOpombaClick(Sender: TObject);
    procedure KRAJ_ROJSTVAKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure wwDBComboBox5Change(Sender: TObject);
    procedure DBEdit12Exit(Sender: TObject);
    procedure DBEdit13Exit(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure btnSFgostClick(Sender: TObject);
    procedure SpeedButton6Click(Sender: TObject);
    procedure CheckBox1Exit(Sender: TObject);
    procedure DBCheckBox3Click(Sender: TObject);
    procedure DBEdit16KeyPress(Sender: TObject; var Key: Char);
    procedure DBEdit4Exit(Sender: TObject);
    procedure DBEdit34Exit(Sender: TObject);
    procedure DBEdit30Exit(Sender: TObject);
    procedure DBEdit22Exit(Sender: TObject);
    procedure DBEdit24Exit(Sender: TObject);
    procedure DBEdit35Exit(Sender: TObject);
    procedure DBEdit23Exit(Sender: TObject);
    procedure DBEdit25KeyPress(Sender: TObject; var Key: Char);
    procedure DBEdit9KeyPress(Sender: TObject; var Key: Char);
    procedure ID_OS_DOKKeyPress(Sender: TObject; var Key: Char);
    procedure btnDeaktivacijaClick(Sender: TObject);
    procedure TIP_OS_DOKKeyPress(Sender: TObject; var Key: Char);
    procedure wwDBComboBox3KeyPress(Sender: TObject; var Key: Char);
    procedure clbTipiDrawItem(Control: TWinControl; Index: Integer; Rect: TRect; State: TOwnerDrawState);
    procedure clbTipiClickCheck(Sender: TObject);
  private
    { Private declarations }
    visinadialoga, visinaseznama:Integer;
    S_save,T_save : string;
    D_save : Integer;
    NoviVnosKK,Odkodiran : boolean;


    procedure PodajTitulo;
    function OznakaDrzaveIzPoste(posta : string; var Ozn : string) : boolean;
    procedure Odkodiraj_KK;
    procedure Zakodiraj_KK;
    procedure PreberiDokument;
    procedure NapolniSeznam;
    procedure ZapisiGostPonudbe;
    function PodatkiOK : boolean;
    procedure PozorAjpes;
    procedure PozorZZZS;
    procedure PreveriScanGosta;
//    var frmOpombeGost: TfrmROpombe;
    procedure LoadOpombe;
  public
    { Public declarations }
    PriimekInImegosta,PriimekGosta,ImeGosta:string;
    OhraniGosta_id : Double;
    IzPrijave : boolean;

    function Dodajanje:Boolean;
    function Spreminjanje:Boolean;
  end;

var
  dlgGosti: TdlgGosti;

implementation

uses
  DataGosti, {$IFDEF HIT_GOST}
  HITosebe_API, {$ENDIF}
  FormPosta, FormQR_Obrazec_Morje, UnitKonvertSQL, AppGlob, StrFunc, UnitPrevod,
  FormGostPonudbe, FormQR_Obrazec_Sava, FormOpombeCrmGost, {DataOpombe, DialogOpombe,}
  global_params,UnitListeREC,DataSQL,Globals, FormGostObvescanja,ShellAPI,
  RecpGlob, FormStylesRcp, DataKronologija, FormOpombaKK;

{$R *.DFM}

procedure TdlgGosti.TIP_GOSTExit(Sender: TObject);
begin
  if GostDrzavljansvo_prm then Exit;
  if Recepcija_prm='GOLF' then Exit;

  If DmGosti.TblGostiTip_gost.asstring='T' then begin
    drzava_id.enabled:=true;
    if ((Recepcija_prm='HIT')OR(Recepcija_prm='CATEZ')) AND (dmGosti.tblGosti.State=dsInsert) AND
       (DmGosti.TblGostidrzava_id.asinteger=1) then begin
      DmGosti.TblGostidrzava_id.asinteger:=0;
      drzava.text:='';
    end;

    {if Prevedi_prm AND (SIT_str='KN') then
      DmGosti.TblGostiIZD_OS_DOK.AsString := 'Nepoznato'; }
  end
  else begin
    Drzava_id.enabled:=false;
    DmGosti.TblGostidrzava_id.asinteger:=DrzavaDomaci_prm;
    Drzava.text:=OpisDrzava_str;
  end;

  if (T_save <> dmGosti.TblGostiTip_gost.AsString) OR (TITULA.Text = '') then
    PodajTitulo;
end;

procedure TdlgGosti.TIP_GOSTEnter(Sender: TObject);
begin
  T_save := dmGosti.TblGostiTip_gost.AsString;
end;

procedure TdlgGosti.DRZAVA_IDChange(Sender: TObject);
begin
  drzava.text:='';
  Edit3.text:='';
end;

procedure TdlgGosti.DRZAVA_IDKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var sifra:integer;
    naziv:string;
begin
  case key of
    VK_F2 : if not HIT_GOST_prm then begin
              Key:=0;
              if (not dmGosti.tblGostiDRZAVA_ID.ReadOnly) AND ListaDrzav(sifra,naziv) then begin
                dmGosti.tblGostiDRZAVA_ID.Asinteger:=sifra;
                Drzava.text:=naziv;
                Edit3.text:=naziv;
              end;
            end;
  end;
end;

procedure TdlgGosti.DRZAVA_IDExit(Sender: TObject);
var st,err,jezik,valuta:integer;
    Tekst : string;

  procedure PreveriPravilnostPoste;
  var
    Oznaka_P, Oznaka_D, Posta : string;
  begin
    if OznakaDrzaveIzPoste(nas_posta.text, Oznaka_P) then begin
      Oznaka_D := OznakaDrzave(st);
      if (Oznaka_D<>'') AND (Oznaka_P<>Oznaka_D)  then begin
        Posta := dmGosti.tblGostiNAS_POSTA.AsString;
        dmGosti.tblGostiNAS_POSTA.AsString := ReplaceS(Posta,Oznaka_P,Oznaka_D);
        ActiveControl:=NAS_POSTA;
      end;
    end
    else
      ActiveControl:=NAS_POSTA;
  end;

begin
  if (ActiveControl = btnCancel) OR (ActiveControl = spol) OR (ActiveControl = nil) then exit;

  val(Drzava_id.text,st,err);
  if (err=0) then begin
    Drzava.text:=NazivDrzave(st,jezik,valuta);
    if(Drzava.text='')then begin
      if Prevedi_prm then
        Tekst := 'Država ne postoji!'
      else
        Tekst := 'Vnešena številka države ne obstaja!';
      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
      ActiveControl:=Drzava_id;
      Drzava_id.SelectAll;
    end
    else begin
      if (D_save <> dmGosti.tblGostiDRZAVA_ID.AsInteger) OR (TITULA.Text = '') then
        PodajTitulo;

      if (Recepcija_prm='CATEZ') AND (nas_posta.text<>'') then
        PreveriPravilnostPoste;
    end
  end
  else begin
    if Prevedi_prm then
      Tekst := 'Birani znaki nisu brojke!'
    else
      Tekst := 'Vnešeni znaki niso številke!';
    MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
    ActiveControl:=Drzava_id;
    Drzava_id.SelectAll;
  end;
end;

procedure TdlgGosti.DBEdit9Change(Sender: TObject);
begin
  Edit1.text:='';
  Edit2.text:='';
end;

procedure TdlgGosti.DBEdit9Exit(Sender: TObject);
var st,err,jezik,valuta:integer;
    Tekst : string;
begin
  if (ActiveControl = btnCancel) OR (ActiveControl = spol) OR (ActiveControl = nil) then exit;

  val(DBEdit9.text,st,err);
  if (err=0) then begin
    Edit1.text:=NazivDrzave(st,jezik,valuta);
    if(Edit1.text='')then begin
      if Prevedi_prm then
        Tekst := 'Država ne postoji!'
      else
        Tekst := 'Vnešena številka države ne obstaja!';
      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
      ActiveControl:=DBEdit9;
      DBEdit9.SelectAll;
    end
    else if (dmgosti.tblgosti.State=dsInsert) AND (dmGosti.tblGostiDRZAVA_ID.AsInteger=0) then begin
      dmGosti.tblGostiDRZAVA_ID.AsInteger := dmGosti.tblGostiDrzavljan_id.AsInteger;
      DRZAVA.Text := Edit1.text;
      if Drzava_SifrantPost_prm then
        DBEdit19.Enabled := not DrzavaImaSifrantPost(dmgosti.tblGostiDrzava_id.AsInteger);

    end;
  end
  else begin
    if Prevedi_prm then
      Tekst := 'Birani znaki nisu brojke!'
    else
      Tekst := 'Vnešeni znaki niso številke!';
    MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
    ActiveControl:=DBEdit9;
    DBEdit9.SelectAll;
  end;
end;

procedure TdlgGosti.DBEdit9KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var sifra:integer;
    naziv:string;
begin
  case key of
    VK_F2 : begin
              Key:=0;
              if (not dmGosti.tblGostiDRZAVLJAN_ID.ReadOnly) AND ListaDrzav(sifra,naziv) then begin
                dmGosti.tblGostiDRZAVLJAN_ID.Asinteger:=sifra;
                Edit1.text:=naziv;
                Edit2.text:=naziv;
              end;
            end;
  end;
end;

function TdlgGosti.OznakaDrzaveIzPoste(posta : string; var Ozn : string) : boolean;
var
  S : string;
  I : Integer;
  OK : boolean;
begin
  Result := false;
  if Trim(posta) = '' then Exit;

  Ozn := '';
  I := 1;
  OK := false;

  repeat
    S := copy(posta,I,1);
    if (not IsNumber(S)) AND (S<>' ') then
      Ozn := Ozn + S
    else
      OK := true;

    Inc(I);
    if not OK then
      OK := I > Length(posta);
  until OK;

  Result := Ozn <> '';
end;


procedure TdlgGosti.NAS_POSTAExit(Sender: TObject);
var
  Naziv,Oznaka : string;
  jezik,valuta : integer;
  Drz : Integer;
begin
  if not dmGosti.tblGostinas_kraj.ReadOnly then begin

    if Drzava_SifrantPost_prm AND DrzavaImaSifrantPost(dmgosti.tblGostiDrzava_id.AsInteger) then begin
      Naziv := NazivPosteDrzav(dmGosti.tblGostiDRZAVA_ID.AsInteger,nas_posta.text);

      if Naziv<>'' then
        dmGosti.tblGostinas_kraj.asstring:=Naziv
      else if nas_posta.text<>'' then begin
        MessageDlg(PrevedenTekst('Vnešena številka pošte ne obstaja!'),mtError,[mbOk],0);
        if TabSheet1.Enabled then
          ActiveControl:=NAS_POSTA
        else
          ActiveControl:=DBEdit18;
      end;
    end
    else begin
      Naziv := NazivPoste(nas_posta.text);

      if Naziv<>'' then
        dmGosti.tblGostinas_kraj.asstring:=Naziv
      else if (Racun_IT_prm) AND (DmGosti.TblGostiTip_gost.asstring='D') then begin
        MessageDlg(PrevedenTekst('Vnešena številka pošte ne obstaja!'),mtError,[mbOk],0);
        ActiveControl:=NAS_POSTA;
        NAS_POSTA.SelectAll;
      end;

      if (DmGosti.TblGostiTip_gost.asstring='T') AND OznakaDrzaveIzPoste(nas_posta.text, Oznaka) then begin
        Drz := SifraDrzave(Oznaka);
        if Drz <> 0 then begin
          DmGosti.TblGostidrzava_id.asinteger := Drz;

          if TabSheet1.Enabled then begin
            Drzava.text:=NazivDrzave(Drz,jezik,valuta);
          end
          else begin
            Edit3.Text := NazivDrzave(Drz,jezik,valuta);
          end;

        end;
      end;
    end;
  end;
end;

procedure TdlgGosti.NAS_POSTAKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var sifra,naziv:string;
  OK : boolean;
begin

  case key of
    VK_F2 : begin
              Key:=0;
              if Drzava_SifrantPost_prm AND DrzavaImaSifrantPost(dmgosti.tblGostiDrzava_id.AsInteger) then
                OK := ListaPostDrzav(dmGosti.tblGostiDRZAVA_ID.AsInteger, sifra,naziv)
              else
                OK := ListaPost(sifra,naziv);
              if OK then begin
                if not dmGosti.tblGostinas_kraj.ReadOnly then begin
                  dmGosti.tblGostiNAS_POSTA.Asstring:=sifra;
                  dmGosti.tblGostiNAS_KRAJ.asstring:=naziv;
                end;
              end;
            end;
    VK_F4 : begin
              Key:=0;
              try
                if frmPosta = nil then begin
                  frmPosta:=TfrmPosta.create(self);
                  Prevedi_formo(14, frmPosta);
                end;

                if frmPosta.DodajPosto(sifra,naziv) then
                  if not dmGosti.tblGostinas_kraj.ReadOnly then begin
                    dmGosti.tblGostiNAS_POSTA.Asstring:=sifra;
                    dmGosti.tblGostiNAS_KRAJ.asstring:=naziv;
                  end;
              finally
                frmPosta.Free;
                frmPosta:=Nil;
              end;
            end;
  end;
end;


procedure TdlgGosti.FormShow(Sender: TObject);
var
  jezik,valuta : integer;
  odst : double;

  procedure PoisciGostaInPripraviPodatke;
  begin
    with dmgosti do begin
      dmSQL.Query('select * from GOST where GOST_ID='+FloatToStr(OhraniGosta_id), 'DBRECEPC');

      if (not dmSQL.Prazno) AND
         (dmSQL.SQL.FieldByName('GOST_ID').Value=OhraniGosta_id) then begin

        if tblGostiNAZIV.AsString = '' then begin
          tblGostiPRIIMEK.AsString    := dmSQL.SQL.FieldByName('PRIIMEK').AsString;
          tblGostiIME.AsString        := '';
          tblGostiNAZIV.AsString      := tblGostiPRIIMEK.AsString;
          {tblGostiNAZIV.AsString      := dmSQL.SQL.FieldByName('NAZIV').AsString;}
        end;

        tblGostiStalnost.AsString     := dmSQL.SQL.FieldByName('STALNOST').AsString;
        tblGostiTip_gost.AsString     := dmSQL.SQL.FieldByName('TIP_GOST').AsString;
        tblGostiTip_os_dok.AsString   := dmSQL.SQL.FieldByName('TIP_OS_DOK').AsString;

        tblGostiKraj_rojstva.AsString := dmSQL.SQL.FieldByName('KRAJ_ROJSTVA').AsString;
        tblGostiNas_ulica.AsString    := dmSQL.SQL.FieldByName('NAS_ULICA').AsString;
        tblGostiNas_posta.AsString    := dmSQL.SQL.FieldByName('NAS_POSTA').AsString;
        tblGostiNas_kraj.AsString     := dmSQL.SQL.FieldByName('NAS_KRAJ').AsString;
        tblGostiDrzava_id.AsInteger   := dmSQL.SQL.FieldByName('DRZAVA_ID').AsInteger;
        tblGostiDrzavljan_id.AsInteger:= dmSQL.SQL.FieldByName('DRZAVA_ID').AsInteger;
      end;
    end;
  end;

  procedure VpisiPodatkeGostaIzRezervacije;
  var
    Ok : boolean;

    function GostoviPodatkiOK : boolean;
    var  dmSQL1:TdmSql;
    begin
      dmSQL1:=TdmSql.Create(self);
      Result := false;

      try
        dmSQL1.Query('select KON_OSEBA,NAS_ULICA,NAZIVPOSTA from PARTNER '+
                     'where PARTNER_ID='+IntToStr(dmSQL.SQL.FieldByName('PARTNER_ID').AsInteger), 'dbRecepc');

        if (not dmSQL.Prazno) AND
           (dmSQL1.SQL.FieldByName('KON_OSEBA').AsString<>dmGosti.tblGostiNaziv.asstring) AND
           ((dmSQL1.SQL.FieldByName('NAS_ULICA').AsString<>dmSQL.SQL.FieldByName('NAS_ULICA').AsString) OR
            (dmSQL1.SQL.FieldByName('NAZIVPOSTA').AsString<>dmSQL.SQL.FieldByName('NAS_POSTA').AsString)) then
          Result := true;

      except
      end;

      dmSQL1.Free;
      dmSQL1:=Nil;
    end;

  begin
    with dmgosti do begin
      dmSQL.Query('select REZERVACIJA.REZERVACIJA_ID, REZERVACIJA.PARTNER_ID, REZERVACIJA.NAS_ULICA, REZERVACIJA.POSTA_ID, REZERVACIJA.NAS_POSTA, '+
                         'REZERVACIJA.TEL, REZERVACIJA.TEL_GSM, REZERVACIJA.FAX, REZERVACIJA.EMAIL, '+
                         'REZERVACIJA.SPOROCILA, REZERVACIJA.SPOROCILA_PREK, REZERV_DOLOCILA.KORISTI_OSEB, '+
                         'coalesce(REZERV_DOLOCILA.DRZAVA_ID,REZERVACIJA.DRZAVA_ID) DRZAVA_ID, coalesce(REZERV_DOLOCILA.SPOL,REZERVACIJA.SPOL) SPOL, '+
                         'REZERV_DOLOCILA.STATUS_GOSTA, REZERV_DOLOCILA.OSEBA_ID_STAT '+
                   ' from REZERVACIJA left outer join REZERV_DOLOCILA on REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID '+
                                                                   ' and REZERV_DOLOCILA.DOLOCILO_ID='+IntToStr(IzbranaRez_dol) +
                  ' where REZERVACIJA.REZERVACIJA_ID='+IntToStr(IzbranaRez), 'DBRECEPC');

      //dmSQL.Query('select * from REZERVACIJA where REZERVACIJA_ID='+IntToStr(IzbranaRez), 'DBRECEPC');
      Ok := false;

      if (not dmSQL.Prazno) AND
         (dmSQL.SQL.FieldByName('REZERVACIJA_ID').AsInteger=IzbranaRez) then begin

        {if tblGostiNAZIV.AsString = '' then
          tblGostiNAZIV.AsString      := dmSQL.SQL.FieldByName('NAZIV').AsString;}

        if ((Recepcija_prm<>'KRKA_ZDR') OR
            ((Recepcija_prm='KRKA_ZDR') AND (dmSQL.SQL.FieldByName('KORISTI_OSEB').AsInteger=0))) AND
           ((dmSQL.SQL.FieldByName('PARTNER_ID').AsInteger=0) OR GostoviPodatkiOK) then begin

       // if (dmSQL.SQL.FieldByName('PARTNER_ID').AsInteger=0) OR GostoviPodatkiOK then begin
           //((Recepcija_prm<>'TERME_MB') AND (Recepcija_prm<>'CATEZ') AND (Recepcija_prm<>'DELFIN')) OR

          tblGostiNas_ulica.AsString  := dmSQL.SQL.FieldByName('NAS_ULICA').AsString;
          tblGostiNas_posta.AsString  := dmSQL.SQL.FieldByName('POSTA_ID').AsString;
          tblGostiNas_kraj.AsString   := dmSQL.SQL.FieldByName('NAS_POSTA').AsString;

          if (dmSQL.SQL.FieldByName('KORISTI_OSEB').AsInteger=0) then begin
            tblGostiTEL.AsString        := dmSQL.SQL.FieldByName('TEL').AsString;
            tblGostiTEL_GSM.AsString    := dmSQL.SQL.FieldByName('TEL_GSM').AsString;
            tblGostiFAX.AsString        := dmSQL.SQL.FieldByName('FAX').AsString;
            tblGostiEMAIL.AsString      := Check_Filter_EmailGosta_prm(dmSQL.SQL.FieldByName('EMAIL').AsString);

            tblGostiSPOROCILA.AsString      := dmSQL.SQL.FieldByName('SPOROCILA').AsString;
            tblGostiSPOROCILA_PREK.AsString := dmSQL.SQL.FieldByName('SPOROCILA_PREK').AsString;
            tblGostiSPOL.AsString    := dmSQL.SQL.FieldByName('SPOL').AsString;
          end;

          if DrzavaRezervGosta_prm then begin
            tblGostiDrzava_id.AsInteger := dmSQL.SQL.FieldByName('DRZAVA_ID').AsInteger;
            tblGostiDrzavljan_id.AsInteger := dmSQL.SQL.FieldByName('DRZAVA_ID').AsInteger;
            if (tblGostiDrzava_id.AsInteger=DrzavaDomaci_prm) OR
               ((not Prevedi_prm) AND (not PrevediAll_prm) AND (tblGostiDrzava_id.AsInteger=705)) then
              tblGostiTip_gost.AsString := 'D'
            else
              tblGostiTip_gost.AsString := 'T';
          end;


          if ((Recepcija_prm = 'PALACE')OR RezStatusGosta_prm) AND (dmSQL.SQL.FieldByName('STATUS_GOSTA').AsString<>'') then begin
            tblGostiSTALNOST.AsString := dmSQL.SQL.FieldByName('STATUS_GOSTA').AsString;
            if dmSQL.SQL.FieldByName('OSEBA_ID_STAT').asInteger<>0 then
              tblGostiOSEBA_ID_STAT.AsInteger := dmSQL.SQL.FieldByName('OSEBA_ID_STAT').asInteger;
          end;

          Ok := true;
        end;

        if (not Ok) AND (Recepcija_prm<>'KRKA_ZDR')  then begin

          dmSQL.Query('select REZERVACIJA_ID,DOLOCILO_ID,DRZAVA_ID,SPOL,STATUS_GOSTA,OSEBA_ID_STAT from REZERV_DOLOCILA '+
                      'where REZERVACIJA_ID='+IntToStr(IzbranaRez) +
                       ' and DOLOCILO_ID='+IntToStr(IzbranaRez_dol), 'DBRECEPC');
          if (not dmSQL.Prazno) AND
             (dmSQL.SQL.FieldByName('REZERVACIJA_ID').AsInteger=IzbranaRez) AND
             (dmSQL.SQL.FieldByName('DOLOCILO_ID').AsInteger=IzbranaRez_dol) then begin

            if DrzavaRezervGosta_prm then begin
              tblGostiDrzava_id.AsInteger := dmSQL.SQL.FieldByName('DRZAVA_ID').AsInteger;
              tblGostiDrzavljan_id.AsInteger := dmSQL.SQL.FieldByName('DRZAVA_ID').AsInteger;
              if (tblGostiDrzava_id.AsInteger=DrzavaDomaci_prm) OR
                 ((not Prevedi_prm) AND (not PrevediAll_prm) AND (tblGostiDrzava_id.AsInteger=705)) then
                tblGostiTip_gost.AsString := 'D'
              else
                tblGostiTip_gost.AsString := 'T';
            end;

            tblGostiSPOL.AsString    := dmSQL.SQL.FieldByName('SPOL').AsString;
            if ((Recepcija_prm = 'PALACE')OR RezStatusGosta_prm) AND (dmSQL.SQL.FieldByName('STATUS_GOSTA').AsString<>'') then begin
              tblGostiSTALNOST.AsString := dmSQL.SQL.FieldByName('STATUS_GOSTA').AsString;
              if dmSQL.SQL.FieldByName('OSEBA_ID_STAT').asInteger<>0 then
                tblGostiOSEBA_ID_STAT.AsInteger := dmSQL.SQL.FieldByName('OSEBA_ID_STAT').asInteger;
            end;
          end;
        end;


        if TabSheet1.Enabled then begin
          Drzava.text:=NazivDrzave(dmgosti.tblGostiDrzava_id.AsInteger,jezik,valuta);
          if HIT_GOST_prm OR GostDrzavljansvo_prm then
            Edit1.text:=NazivDrzave(dmgosti.tblGostiDrzavljan_id.AsInteger,jezik,valuta);
          if dmgosti.tblGostiOSEBA_ID_STAT.AsInteger <> 0 then
            OsebaNaziv.text:=NazivOsebja(dmgosti.tblGostiOSEBA_ID_STAT.AsInteger);
          //if Recepcija_prm='KRKA_ZDR' then
          edOsebaSprem.text:=NazivOsebja(dmgosti.tblGostiOSEBA_ID_SPREMEMBE.AsInteger);
          if (Recepcija_prm='DELFIN') AND (dmgosti.tblGostiPARTNER_ID.AsInteger <> 0) then
            PartnerNaziv.text:=NazivPartnerja(dmgosti.tblGostiPARTNER_ID.AsInteger);
        end
        else begin
          Edit3.Text := NazivDrzave(dmgosti.tblGostiDrzava_id.AsInteger,jezik,valuta);
          Edit2.text := NazivDrzave(dmgosti.tblGostiDrzavljan_id.AsInteger,jezik,valuta);
          if Drzava_SifrantPost_prm then
            DBEdit19.Enabled := not DrzavaImaSifrantPost(dmgosti.tblGostiDrzava_id.AsInteger);
        end;

      end;
    end;
  end;

  function PrometGosta(G_id : Double) : string;
  var
    Prom : double;
    Stavek : string;
  begin
    Prom := 0;

    Stavek :=
      'select sum (DECODE (SIGN (PREMESTITEV.VRSTA_STORITVE - 4), '+
      '                    1, DECODE (NVL (PREMESTITEV.OBLIKA_STORITVE, 0), '+
      '                               0, PREMESTITEV.KOLICINA '+
      '                                * DECODE (PREMESTITEV.VALUTA_ID, '+
      '                                          978, PREMESTITEV.CENA_SIT, '+
      '                                            PREMESTITEV.CENA_VLT '+
      '                                          / NVL (T.TECAJ, 1) '+
      '                                         ), '+
      '                                 (  TRUNC (PREMESTITEV.DAT_KON) '+
      '                                  - TRUNC (PREMESTITEV.DAT_ZAC) '+
      '                                 ) '+
      '                               * DECODE (PREMESTITEV.VALUTA_ID, '+
      '                                         978, PREMESTITEV.CENA_SIT, '+
      '                                           PREMESTITEV.CENA_VLT '+
      '                                         / NVL (T.TECAJ, 1) '+
      '                                        ) '+
      '                              ), '+
      '                      (  TRUNC (PREMESTITEV.DAT_KON) '+
      '                       - TRUNC (PREMESTITEV.DAT_ZAC) '+
      '                      ) '+
      '                    * DECODE (PREMESTITEV.VALUTA_ID, '+
      '                              978, PREMESTITEV.CENA_SIT, '+
      '                              PREMESTITEV.CENA_VLT / NVL (T.TECAJ, 1) '+
      '                             ) '+
      '                   ) '+
      '           ) as PROM '+
      '  from PREMESTITEV, PRIJAVA, '+
      '       (select TECAJ.VALUTA_ID, '+
      '                 DECODE (3, '+
      '                         1, TECAJ.NAK_TEC_EFE, '+
      '                         2, TECAJ.NAK_TEC_CEK, '+
      '                         3, TECAJ.SRE_TEC, '+
      '                         4, TECAJ.PRO_TEC_EFE, '+
      '                         TECAJ.PRO_TEC_CEK '+
      '                        ) '+
      '               / TECAJ.EM as TECAJ '+
      '          from TECAJ, TECAJNICA '+
      '         where TECAJNICA.TECAJNICA_ID = TECAJ.TECAJNICA_ID '+
      '           and TECAJNICA.TECAJNICA_ID = '+
      '                                       (select max (TECAJNICA_ID) '+
      '                                          from TECAJNICA '+
      '                                         where DAT_VELJ_OD <= TRUNC (SYSDATE))) T '+
      ' where PREMESTITEV.VALUTA_ID = T.VALUTA_ID(+) '+
      '   and PRIJAVA.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID '+
      '   and PRIJAVA.PRIJAVLJEN<>''S'' '+
      '   and PRIJAVA.GOST_ID='+FloatToStr(G_id);

    dmSQL.Query(KonvertSQL.Prevedi_SQL(Stavek), 'DBRECEPC');
    if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('PROM').AsFloat <> 0) then
      Prom := dmSQL.SQL.FieldByName('PROM').AsFloat;

    Result := FormatFloat('##,###,##0.00', Prom) + ' ' + SIT_str;
  end;

  procedure PodatkiDokumentaIzIR;
  begin
    if (Recepcija_prm='HIT') AND eTurizem_prm then begin
      dmSql.query(KonvertSQL.Prevedi_SQL(
                'SELECT KG.TIP_DOKUMENTA_AJPES, KG.STEVILKA_OS_DOK '+
                'FROM IR.V_ROS_KNJIGA_GOSTOV KG WHERE KG.ID_GOSTA='+FloatToStr(dmGosti.tblGostiGost_id.Value)),'DBRECEPC');
      if not dmSql.Prazno then begin
        dmGosti.tblGostiTIP_OS_DOK.AsString := dmSql.sql.fieldbyname('TIP_DOKUMENTA_AJPES').asstring;
        dmGosti.tblGostiID_OS_DOK.AsString := dmSql.sql.fieldbyname('STEVILKA_OS_DOK').asstring;
        //TIP_OS_DOK.ItemIndex := IndexOfObjectText(dmSql.sql.fieldbyname('TIP_DOKUMENTA_AJPES').asstring);
        //ID_OS_DOK.text := dmSql.sql.fieldbyname('STEVILKA_OS_DOK').asstring;
      end;
    end;
  end;


begin
  {inherited;}
  PageControl1.Enabled := true;
  btnOk.Enabled := true;
  btnPrijavnica.Enabled := true;
//  SpeedButton8.Enabled := true;

  dmgosti.ScanAI := 0;
  dmgosti.JeScan := false;
  TIP_GOST.Enabled := true;
  Odkodiran := false;
  NoviVnosKK := dmgosti.tblGostiKREDIT_KARD.AsString = '';
  Memo1.Text := '';

  if ScanDokument_prm OR MobilScanDokument_prm then begin
    btn_IR.Enabled := false;
    btn_ScanLista.Enabled := false;
  end;

  Popust_id.Enabled := Glob_PopustGost;
  Odstotek.Enabled := Glob_PopustGost;

  NapolniSeznam;

  if dmgosti.tblgosti.State=dsedit then begin
//    naziv.Enabled:=false;
    naziv.enabled:=true;

    if TabSheet1.Enabled then begin
      activecontrol:=spol;

      Drzava.text:=NazivDrzave(dmgosti.tblGostiDrzava_id.AsInteger,jezik,valuta);
      if GostDrzavljansvo_prm then
        Edit1.text := NazivDrzave(dmgosti.tblGostiDrzavljan_id.AsInteger,jezik,valuta);

      if HIT_GOST_prm then begin
        Edit1.text:=NazivDrzave(dmgosti.tblGostiDrzavljan_id.AsInteger,jezik,valuta);

        PodatkiDokumentaIzIR;
      end;

      OsebaNaziv.text:=NazivOsebja(dmgosti.tblGostiOSEBA_ID_STAT.AsInteger);
      Popust.Text:=NazivPopusta(0,dmgosti.tblGostiPopust_id.AsInteger, odst);
      //if Recepcija_prm='KRKA_ZDR' then
      edOsebaSprem.text:=NazivOsebja(dmgosti.tblGostiOSEBA_ID_SPREMEMBE.AsInteger);
      if (Recepcija_prm='DELFIN') AND (dmgosti.tblGostiPARTNER_ID.AsInteger <> 0) then
        PartnerNaziv.text:=NazivPartnerja(dmgosti.tblGostiPARTNER_ID.AsInteger);


      if ShowPrometGost_prm then begin
        edPromet.Text := PrometGosta(dmGosti.tblGostiGost_id.Value);
      end;

      if Prevedi_prm AND (Recepcija_prm='PALACE') then begin
        TIP_GOST.Enabled := false;
        drzava_id.enabled:=true;
      end;


    end
    else begin
      activecontrol:=wwDBComboBox2;
      Edit3.Text := NazivDrzave(dmgosti.tblGostiDrzava_id.AsInteger,jezik,valuta);
      if Drzava_SifrantPost_prm then
        DBEdit19.Enabled := not DrzavaImaSifrantPost(dmgosti.tblGostiDrzava_id.AsInteger);

      Edit2.text := NazivDrzave(dmgosti.tblGostiDrzavljan_id.AsInteger,jezik,valuta);
      Edit4.Text := NazivPopusta(0,dmgosti.tblGostiPopust_id.AsInteger, odst);

      wwDBDateTimePicker1.Enabled := dmGosti.tblGostiSPREJET_OBRAZEC.AsString = 'D';
//      wwDBComboBox1.Enabled := dmGosti.tblGostiSPREJET_OBRAZEC.AsString = 'D';

      gb_PZ.Visible := dmGosti.tblGostiCRM.AsInteger = 1;
      DBEdit14.ReadOnly := SAVA_Tocka_prm AND (dmGosti.tblGostiCRM.AsInteger = 1) and (not Glob_UpdateCRM_podatkeGosta);
      DBEdit23.ReadOnly := SAVA_Tocka_prm AND (dmGosti.tblGostiCRM.AsInteger = 1) and (DBEdit23.Text<>'') and (not Glob_UpdateCRM_podatkeGosta);
      if gb_PZ.Visible then
        Edit5.Text := NazivCRM_razreda(dmgosti.tblGostiNIVO_CLANSTVA.AsInteger);
      if gb_PZ.Visible then
        dlgGosti.Height := visinadialoga - Panel6.Height - GroupBox5.Height + visinaseznama
      else
        dlgGosti.Height := visinadialoga - Panel6.Height - GroupBox5.Height + visinaseznama - gb_PZ.Height;

//        if g_ModulOpombe and g_Opombe_Rezervacije then
//        begin
//          dlgGosti.Height := dlgGosti.Height - Memo2.Height;
//        end
//      if gb_PZ.Visible then
//        dlgGosti.Height := 892 {840} - Panel5.Height
//      else
//        dlgGosti.Height := 892 {840} - Panel5.Height - gb_PZ.Height;
    end;


    btnPrijavnica.Visible := PrintObrazec_prm;

    if btnCRM_P.Visible then
      btnCRM_P.Enabled := ObstajaCRM_HOTEL(0, dmGosti.tblGostiGost_id.Value);

    if btnCRM_R.Visible then
      btnCRM_R.Enabled := ObstajaCRM_HOTEL(1, dmGosti.tblGostiGost_id.Value);

    {if SpeedButton3.Visible then
      Memo1.Text := dmGosti.tblGostiOPOMBA.AsString + dmGosti.tblGostiOPOMBA2.AsString;}
  end
  else begin
    OsebaNaziv.text:='';
    PartnerNaziv.text:='';
    edOsebaSprem.text:='';
    Popust.text:='';
    edPromet.Text := '';
    Edit2.text := '';
    Edit3.text := '';
    Edit4.text := '';

    if (IzbranaRez=0) OR OhraniImeGostaIzRezerv_prm then begin
      dmGosti.tblGostiNaziv.asstring:=PriimekInImeGosta;
      dmGosti.tblGostiPriimek.asstring:=PriimekGosta;
      dmGosti.tblGostiIme.asstring:=ImeGosta;
    end;

    dmGosti.tblGostiDrzava_id.AsInteger:=DrzavaId;
    dmGosti.tblGostiDrzavljan_id.AsInteger:=DrzavaId;
    if DrzavaId<>0 then begin
      if TabSheet1.Enabled then begin
        Drzava.text:=NazivDrzave(dmgosti.tblGostiDrzava_id.AsInteger,jezik,valuta);
        if HIT_GOST_prm OR GostDrzavljansvo_prm then
          Edit1.text:=NazivDrzave(dmgosti.tblGostiDrzavljan_id.AsInteger,jezik,valuta);
      end
      else begin
        Edit3.Text := NazivDrzave(dmgosti.tblGostiDrzava_id.AsInteger,jezik,valuta);
        if Drzava_SifrantPost_prm then
          DBEdit19.Enabled := not DrzavaImaSifrantPost(dmgosti.tblGostiDrzava_id.AsInteger);

        Edit2.text := NazivDrzave(dmgosti.tblGostiDrzavljan_id.AsInteger,jezik,valuta);
      end;
    end;

    if dmGosti.tblGostiDrzava_id.AsInteger = 0 then begin
      if (dmGosti.tblGostiDrzava_id.AsInteger=DrzavaDomaci_prm) OR
         ((not Prevedi_prm) AND (not PrevediAll_prm) AND (dmGosti.tblGostiDrzava_id.AsInteger=705)) then
        dmGosti.tblGostiTip_gost.AsString := 'D'
      else
        dmGosti.tblGostiTip_gost.AsString := 'T';
    end;

    if DatRojen=0 then
      dmGosti.tblGostiDat_rojstva.AsString:=''
    else
      dmGosti.tblGostiDat_rojstva.Value:=DatRojen;

    if KrajRojen<>'' then
      dmGosti.tblGostiKraj_rojstva.AsString:=KrajRojen;

    if (TekociSpol<>'') AND (Recepcija_prm<>'HIT') then
      dmGosti.tblGostiSpol.AsString:=TekociSpol;

    if (PriimekInImeGosta<>'') AND (TipDokumenta<>'') then
      dmGosti.tblGostiTIP_OS_DOK.AsString := TipDokumenta;

    if (PriimekInImeGosta<>'') AND (IdDokumenta<>'') then
      dmGosti.tblGostiID_OS_DOK.AsString := IdDokumenta;


    if OhraniGosta_id <> 0 then
      PoisciGostaInPripraviPodatke
    else if (IzbranaRez<>0) AND (IzbraniNazivGosta<>'') AND OhraniRezervGosta_prm then
      VpisiPodatkeGostaIzRezervacije;

    naziv.enabled:=true;

    if ScanDokument_prm OR MobilScanDokument_prm then begin
      btn_IR.Enabled := dmGosti.tblGosti.State = dsinsert;
      btn_ScanLista.Enabled := dmGosti.tblGosti.State = dsinsert;
    end;

    if TabSheet1.Enabled then begin
      if Priimek__Ime_prm then
        activecontrol := DBEdit6
      else
        activecontrol := naziv;
    end
    else begin
      if Priimek__Ime_prm then
        activecontrol := DBEdit12
      else
        activecontrol := edPriimekIme;

      gb_PZ.Visible := false;
      DBEdit14.ReadOnly := false;
      if gb_PZ.Visible then
        dlgGosti.Height := visinadialoga - Panel6.Height - GroupBox5.Height + visinaseznama
      else
        dlgGosti.Height := visinadialoga - Panel6.Height - GroupBox5.Height + visinaseznama - gb_PZ.Height;
//      if gb_PZ.Visible then
//        dlgGosti.Height := 892 {840} - Panel5.Height
//      else
//        dlgGosti.Height := 892 {840} - Panel5.Height - gb_PZ.Height;
    end;

    btnPrijavnica.Visible := false;
    wwDBDateTimePicker1.Enabled := false;
//    wwDBComboBox1.Enabled := false;

    btnCRM_P.Enabled := false;
    btnCRM_R.Enabled := false;

  end;

  Memo2.Text := dmGosti.tblGostiOPOMBA.AsString + dmGosti.tblGostiOPOMBA2.AsString;

  CheckBox1.Checked := (dmGosti.tblGostiDATUM_PREKLIC.AsString <> '30.12.1899') AND
                       (dmGosti.tblGostiDATUM_PREKLIC.AsString <> '');
  wwDBDateTimePicker4.Enabled := CheckBox1.Checked;




  if not AppGlob.PrivilegijGlob_S_krka_OK then begin
    PageControl1.Enabled := false;
    btnOk.Enabled := false;
  end;

  if ShowTujaSifraGost_prm then begin
    if (dmGosti.tblGosti['V_UPORABI']<>null) AND (dmGosti.tblGostiV_UPORABI.AsInteger<>1) then begin
      if (dmGosti.tblGostiDEAKTIVACIJA.AsInteger<>1) then
        dlgGosti.Caption := dlgGosti.Caption + ' - D U P L I K A T';
      Panel1.Color := $007575FF;
    end
    else begin
      Panel1.Color := $00BE6414;//  clBtnFace;
    end;
  end;

  if Deaktivacija_prm then begin
    btnDeaktivacija.Visible := Glob_DeaktivacijaGosta;
    btnDeaktivacija.Enabled := Glob_DeaktivacijaGosta;


    if GroupBox10.Visible then
      dlgGosti.Height := dlgGosti.Height - GroupBox10.Height;

    if (dmGosti.tblGostiDEAKTIVACIJA.AsInteger=1) then begin

      PageControl1.Enabled := false;
      btnOk.Enabled := false;
      btnDeaktivacija.Enabled := false;

      GroupBox10.Visible := true;
      dlgGosti.Height := dlgGosti.Height + GroupBox10.Height;
      GroupBox10.Color := $007575FF;
      activecontrol := btnCancel;
    end
    else begin
      GroupBox10.Visible := false;
      GroupBox10.Color := clBtnFace;
      DBCheckBox3.Enabled := true;
      wwDBDateTimePicker5.Enabled := false;
      DBEdit37.Enabled := false;
    end;

  end;

  if ((dmGosti.tblGosti['V_UPORABI']<>null) AND (dmGosti.tblGostiV_UPORABI.AsInteger<>1)) OR
     ((dmGosti.tblGosti['DEAKTIVACIJA']<>null)AND (dmGosti.tblGostiDEAKTIVACIJA.AsInteger<>0)) then begin
    PageControl1.Enabled := false;
    btnOk.Enabled := false;
    btnDeaktivacija.Enabled := false;
    btnPrijavnica.Enabled := false;
//    SpeedButton8.Enabled := false;
  end;


  if g_ModulOpombe and g_Opombe_Rezervacije then
    begin
      Splitter1.Visible := true;
      dlgGosti.Width := 836 + 350;
      pnlOpombeGost.Width:= 350;
      pnlOpombeGost.Visible := True;
      Label61.Visible := false;
      Memo2.Visible := false;
      LoadOpombe;
    end else
    begin
      Splitter1.Visible := false;
      pnlOpombeGost.Visible := False;
    end;

end;

procedure TdlgGosti.NAZIVEnter(Sender: TObject);
begin
  if ScanDokument_prm OR MobilScanDokument_prm then begin
    btn_IR.Enabled := dmGosti.tblGosti.State = dsinsert;
    btn_ScanLista.Enabled := dmGosti.tblGosti.State = dsinsert;
  end;
end;

procedure TdlgGosti.NAZIVExit(Sender: TObject);
var st_gosta : double;
    drzava,JS:integer;
    NazivG,Priimek,Ime,naslov,kraj,rojen,opomba,spol_g,Dokum,TipDok,IdDok:string;
    DatRoj:TDateTime;
begin

  naziv.text := dmGosti.PocistiTekst(naziv.text);
  dmGosti.tblGostiNAZIV.AsString := naziv.text;

    NazivG:=naziv.text;

    if (ActiveControl=btnCancel) then begin
      btn_IR.Enabled := false;
      btn_ScanLista.Enabled := false;
      Exit;
    end;

    if naziv.Text = '' then begin
      ActiveControl:=naziv;
      naziv.SelectAll;
    end
    else begin
      if (dmGosti.tblGosti.State = dsinsert) AND
         dmGosti.PrikaziGosta(NazivG,Priimek,Ime,st_gosta,drzava,JS,naslov,kraj,rojen,opomba,spol_g,Dokum,TipDok,IdDok,DatRoj) then begin
        dmGosti.tblgosti.Cancel;
        dmGosti.aktivengost:=st_gosta;
        dmGosti.tblgosti.Close;
        dmGosti.tblgosti.Open;
        dmGosti.tblGosti.edit;
        dlgGosti.Caption := 'Spreminjanje';
        PreveriScanGosta;
        activecontrol:=Spol;
        if btnCRM_P.Visible then
          btnCRM_P.Enabled := ObstajaCRM_HOTEL(0, dmGosti.tblGostiGost_id.Value);

        if btnCRM_R.Visible then
          btnCRM_R.Enabled := ObstajaCRM_HOTEL(1, dmGosti.tblGostiGost_id.Value);
        {naziv.enabled:=False;}
      end
      else begin
        with dmGosti do begin
          RazbijPiimekImeGosta(tblGostiNAZIV.AsString, Priimek, Ime);
          tblGosti['PRIIMEK'] := Priimek;
          tblGosti['IME']     := Ime;
        end;
      end;

      btn_IR.Enabled := false;
      btn_ScanLista.Enabled := false;
    end;
end;

procedure TdlgGosti.btnOkClick(Sender: TObject);
var
  Tekst : string;
begin
  if naziv.text='' then begin
    if Prevedi_prm then
      Tekst := 'Gost nije upisan!'
    else
      Tekst := 'Priimek in ime gosta nista vnešena!';

    MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
  //  activecontrol:=naziv;
    modalresult:=mrnone;
  end
  else
    ModalResult := mrOk;
end;

procedure TdlgGosti.btnOpombaClick(Sender: TObject);
//var
//  Izvor : TIzvor;
begin
//  with Izvor do begin
//    Cenik := 0;
//    Pogodba := 0;
//    Rezervac := 0;
//    Dolocilo := 0;
//    Prijava := 0;
//    Gost := dmGosti.tblGostiGOST_ID.AsFloat;
//    Racun := 0;
//  end;
//
//  dmOpombe.OpombaInit := true;
//  dlgOpombe.SetZapisIzvor(Izvor);
//  dlgOpombe.SetIzvor(6);  //prijava
//  dlgOpombe.SetTip(4);    //prijava
//  dlgOpombe.SetID(dmGosti.tblGostiGOST_ID.AsInteger,0);
//  dmOpombe.OpombaInit := false;
//
//  if dlgOpombe.Visible then
//    dlgOpombe.RefreshOpombe();
//  dlgOpombe.Show;
end;

function TdlgGosti.PodatkiOK : boolean;
var
  ok : boolean;
begin
  Result := true;

  if ObvezenRojen_prm AND IzPrijave AND
     ( (dmGosti.tblGostiDAT_ROJSTVA.AsString = '') OR
       (dmGosti.tblGostiDAT_ROJSTVA.AsString = '30.12.1899') OR
       (Int(dmGosti.tblGostiDAT_ROJSTVA.AsDateTime) <= EncodeDate(1900,1,1)) ) then begin
    Result := false;
    if TabSheet1.Enabled then
      ActiveControl:=DAT_ROJSTVA
    else
      ActiveControl:=DBEdit14;
  end
  else if GlokadaKrajRoj_prm AND IzPrijave AND (KRAJ_ROJSTVA.Text = '') then begin
    Result := false;
    if TabSheet1.Enabled then
      ActiveControl:=KRAJ_ROJSTVA
    else
      ActiveControl:=DBEdit15;
  end
  else if GlokadaGosta_prm AND IzPrijave AND
         ( ((PotGostiETURIST_prm <> '') AND (NAS_ULICA.Text = '') AND (DmGosti.TblGostiTip_gost.asstring='D')) OR
           ((PotGostiETURIST_prm = '') AND (NAS_ULICA.Text = '')) ) then begin
    Result := false;
    if TabSheet1.Enabled then
      ActiveControl:=NAS_ULICA
    else
      ActiveControl:=DBEdit17;
  end
  else if (dmGosti.tblGostiDRZAVA_ID.AsInteger = 0) then begin
    Result := false;
    if TabSheet1.Enabled then
      ActiveControl:=DRZAVA_ID
    else
      ActiveControl:=DBEdit20;
  end

  else if (Recepcija_prm='PALACE') AND Prevedi_prm {AND (SIT_str='KN')} then begin
    if (dmGosti.tblGostiTIP_OS_DOK.AsString = '') then begin
      Result := false;
      ActiveControl:= TIP_OS_DOK;
    end
    else if (dmGosti.tblGostiID_OS_DOK.AsString = '') then begin
      Result := false;
      ActiveControl:= ID_OS_DOK;
    end;
    {else if (dmGosti.TblGostiTip_gost.AsString='T') AND (dmGosti.tblGostiDEJAVNOST_ID.AsString = '') then begin
      Result := false;
      ActiveControl:= DBEdit10;
    end;}

  end

  else if ObvezenTelefon_prm then begin
    dmGosti.PocistiTelefon(dmGosti.tblGostiTEL.AsString, ok);
    if not ok then begin
      Result := false;
      if TabSheet1.Enabled then
        ActiveControl:=DBEdit4
      else
        ActiveControl:=DBEdit22;
    end;
    if Result then begin
      dmGosti.PocistiTelefon(dmGosti.tblGostiTEL_GSM.AsString, ok);
      if not ok then begin
        Result := false;
        if TabSheet1.Enabled then
          ActiveControl:=DBEdit34
        else
          ActiveControl:=DBEdit24;
      end;
    end;
    if Result then begin
      dmGosti.PocistiTelefon(dmGosti.tblGostiFAX.AsString, ok);
      if not ok then begin
        Result := false;
        if TabSheet1.Enabled then begin
          if DBEdit30.CanFocus then
            ActiveControl:=DBEdit30;
        end
        else
          if DBEdit35.CanFocus then
            ActiveControl:=DBEdit35;
      end;
    end;
  end

  else if (dmGosti.tblGostiEMAIL.AsString<>'') AND dmGosti.PreveriObstajaEmail(dmGosti.tblGostiGOST_ID.AsFloat, Trim(dmGosti.tblGostiEMAIL.AsString)) then begin
    Result := false;
    if TabSheet1.Enabled then
      ActiveControl:=DBEdit5
    else
      ActiveControl:=DBEdit23;
  end


  else if eTurizem_prm AND IzPrijave AND (not HIT_GOST_prm) then begin
    if Priimek__Ime_prm AND (Length(Trim(dmGosti.tblGostiPRIIMEK.AsString)) < 1) then begin
      Result := false;
      if TabSheet1.Enabled then
        ActiveControl:=DBEdit6
      else
        ActiveControl:=DBEdit12;
    end
    else if Priimek__Ime_prm AND (Length(Trim(dmGosti.tblGostiIME.AsString)) < 1) then begin
      Result := false;
      if TabSheet1.Enabled then
        ActiveControl:=DBEdit7
      else
        ActiveControl:=DBEdit13;
    end
    else if (not Priimek__Ime_prm) AND (Length(Trim(dmGosti.tblGostiNAZIV.AsString)) < 2) then begin
      Result := false;
      if TabSheet1.Enabled then
        ActiveControl:=naziv
      else
        ActiveControl:=edPriimekIme;
    end

    else if (Trim(dmGosti.tblGostiSPOL.AsString) = '') then begin
      Result := false;
      if TabSheet1.Enabled then
        ActiveControl:=SPOL
      else
        ActiveControl:=wwDBComboBox2;
    end
    else if (Trim(dmGosti.tblGostiTIP_OS_DOK.AsString) = '') then begin
      Result := false;
      if TabSheet1.Enabled then
        ActiveControl:=TIP_OS_DOK
      else
        ActiveControl:=wwDBComboBox3;
    end
    else if (Trim(dmGosti.tblGostiID_OS_DOK.AsString) = '') then begin
      Result := false;
      if TabSheet1.Enabled then
        ActiveControl:=ID_OS_DOK
      else
        ActiveControl:=DBEdit25;
    end
    else if dmGosti.PrepovedDrzav(dmGosti.tblGostiDRZAVA_ID.AsString) then begin
      Result := false;
      if TabSheet1.Enabled then
        ActiveControl:=DRZAVA_ID
      else
        ActiveControl:=DBEdit20;
    end
    else if (GostDrzavljansvo_prm OR (not TabSheet1.Enabled)) AND dmGosti.PrepovedDrzav(dmGosti.tblGostiDrzavljan_id.AsString) then begin
      Result := false;
      if TabSheet1.Enabled then
        ActiveControl:=DBEdit9
      else
        ActiveControl:=DBEdit16;
    end;
  end;



  if Result AND Drzava_SifrantPost_prm AND
                ((dmGosti.tblGostiNAS_KRAJ.AsString <> '') OR (dmGosti.tblGostiNAS_POSTA.AsString<>'')) AND
                DrzavaImaSifrantPost(dmgosti.tblGostiDrzava_id.AsInteger) AND
                (NazivPosteDrzav(dmGosti.tblGostiDRZAVA_ID.AsInteger,dmGosti.tblGostiNAS_POSTA.AsString) = '') then begin
    Result := false;
    if TabSheet1.Enabled then
      ActiveControl:=NAS_POSTA
    else
      ActiveControl:=DBEdit18;
  end;

  if Result AND Deaktivacija_prm AND (dmGosti.tblGostiDEAKTIVACIJA.AsInteger=1) AND
                                     (dmGosti.tblGostiOPIS_DEAKTIVACIJE.AsString='') then begin
    Result := false;
    ActiveControl:=DBEdit37;
  end;

end;


procedure TdlgGosti.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
var
  Ok : boolean;
begin
  if ModalResult=mrOk then Begin

    if PodatkiOK then begin
      if dmGosti.tblgosti.state in [dsedit,dsinsert] then begin

        if Deaktivacija_prm AND (dmGosti.tblGostiDEAKTIVACIJA.AsInteger=1) then begin
          Ok := MessageDlg('POTRDI DEAKTIVACIJO GOSTA. '+#13#10+#13#10+
                      'Opozorilo! Pri deaktivaciji gosta gre za enkraten proces in vrnitev podatov ni možno!',mtConfirmation,[mbYes,mbNo],0)=mrYes;

          if Ok then
            dmGosti.tblGostiV_UPORABI.AsInteger := 2;
        end
        else
          Ok := true;

        if Ok then begin
          dmGosti.tblgosti.post;
          dmGosti.tblgosti.Close;
          dmGosti.tblgosti.Open;

          ZapisiGostPonudbe;
        end
        else begin
          CanClose:=False;
          Exit;
        end;


      end;
    end
    else begin
      CanClose:=False;
      Exit;
    end;
  end
  else begin
    if PageControl1.Enabled then begin
      if TabSheet1.Enabled then
        activecontrol:=spol
      else
        activecontrol:=wwDBComboBox2;
    end;
    if dmGosti.tblgosti.state = dsinsert then begin
      try
        dmsql.Exec('delete from GOST_PONUDBE '+
                    'where GOST_ID = '+ FloatToStr(dmGosti.tblGostiGost_id.Value),'dbRecepc');
      except
      end;
    end;

    dmGosti.tblgosti.cancel;
  end;

  if ModalResult=mrNone then
    CanClose:=False
  else begin
    PageControl1.Enabled := true;
    btnOk.Enabled := true;
  end;
end;

procedure TdlgGosti.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (ssCtrl in Shift) and (Key = VK_RETURN) then
  begin
    Key := 0;
    btnOkClick(self);
  end else
  if (Key = VK_ESCAPE) then
  begin
    Key := 0;
    ModalResult := mrCancel;
  end;
end;

procedure TdlgGosti.DAT_ROJSTVAExit(Sender: TObject);
var
  Stat_id : string;

  function JeOtrok : boolean;
  begin
    Result := false;
    try
      Result:= (Date - Int(dmGosti.tblGostiDAT_ROJSTVA.AsDateTime)) <
               ({dmRec_init.tblRec_initOTROK_STAR.value}Status_otrok_prm * 365);
    except
    end;
  end;

begin

  if (ActiveControl=btnCancel)
//     OR (ActiveControl=NAZIV) OR
//     (ActiveControl=DBEdit6) OR (ActiveControl=DBEdit7)
     then Exit;

  if (Int(dmGosti.tblGostiDAT_ROJSTVA.AsDateTime) >= Date) OR
     (dmGosti.tblGostiDAT_ROJSTVA.AsString = '30.12.1899')  then begin
    if Prevedi_prm then
      MessageDlg(PrevedenTekst('Birani datum ne odgovara !'),mtError,[mbOk],0)
    else
      MessageDlg(PrevedenTekst('Vnešeni datum ni ustrezen!'),mtError,[mbOk],0);
    ActiveControl:=DAT_ROJSTVA;
    Exit;
  end;

  DatRojen := Int(dmGosti.tblGostiDAT_ROJSTVA.AsDateTime);
  if JeOtrok then begin
    if VrniStatus_id('OTROK', stat_id) then
      dmGosti.tblGostiStalnost.AsString  := stat_id;
    dmGosti.tblGostiSporocila.AsString := 'N';
  end;
  {else begin
    if (Recepcija_prm='ZDR_DOM') OR
       (Recepcija_prm='DOBRNA') then
      dmGosti.tblGostiSporocila.AsString := 'N';
//      dmGosti.tblGostiSporocila.AsString := 'D';

    if Recepcija_prm='ZDR_DOM' then
      dmGosti.tblGostiStalnost.AsString := '2'
    else
      dmGosti.tblGostiStalnost.AsString := '1';
  end;}
end;

procedure TdlgGosti.FormCreate(Sender: TObject);
var v: Integer;
begin
{  ScrollBox1.Enabled := Recepcija_prm <> 'BLED_GHT';
  ScrollBox2.Enabled := Recepcija_prm = 'BLED_GHT';
  ScrollBox1.Visible := Recepcija_prm <> 'BLED_GHT';
  ScrollBox2.Visible := Recepcija_prm = 'BLED_GHT';  }
 visinadialoga:=dlgGosti.height - GroupBox3.Height + 10;
  if Priimek__Ime_prm then begin
    Panel2.Enabled := true;
    Panel2.Visible := true;
    DBEdit6.Enabled := true;
    DBEdit7.Enabled := true;

    Panel11.Enabled := false;
    Panel11.Visible := false;
    NAZIV.Enabled := false;
    NAZIV.Visible := false;
    DBEdit3.Enabled := false;
    DBEdit3.Visible := false;
    Label4.Visible := false;

    Panel5.Enabled := true;
    Panel5.Visible := true;
    Panel6.Enabled := false;
    Panel6.Visible := false;
  end
  else begin
    Panel2.Enabled := false;
    Panel2.Visible := false;
    DBEdit6.Enabled := false;
    DBEdit7.Enabled := false;

    Panel11.Enabled := true;
    Panel11.Visible := true;
    NAZIV.Enabled := true;
    NAZIV.Visible := true;
    DBEdit3.Enabled := true;
    DBEdit3.Visible := true;
    Label4.Visible := true;

    Panel5.Enabled := false;
    Panel5.Visible := false;
    Panel6.Enabled := true;
    Panel6.Visible := true;
  end;

  Label16.Visible := Recepcija_prm='DOBRNA';
  DBEdit2.Visible := Recepcija_prm='DOBRNA';
  edPromet.Visible := false;
  DBEdit3.Visible := (Recepcija_prm='BLED_GHT') OR (Recepcija_prm='KRKA_ZDR') OR Pripadnost_prm;

  if BonusSistem_prm then begin
    Label16.Visible := true;
    DBEdit2.Visible := true;
    edPromet.Visible := false;
    Label16.Caption := 'Bonus';
    DBEdit2.DataField := 'BONUS';
  end;


  if ShowPrometGost_prm then begin
    Label16.Visible := true;
    DBEdit2.Visible := false;
    edPromet.Visible := true;
    Label16.Caption := 'Promet';
  end;

  if (Recepcija_prm='HIT') AND Prevedi_prm then begin
    Label16.Visible := true;
    DBEdit2.Visible := true;
    edPromet.Visible := false;
    Label16.Caption := 'JMBG';
  end;

// Igor 26.07.2013 >>
  if ShowEMSOGost_prm then begin
    Label16.Visible := true;
    DBEdit2.Visible := true;
    edPromet.Visible := false;
  end;

  Label14.Visible := ShowEMSOGost_prm;
  DBEdit38.Visible := ShowEMSOGost_prm;

  // Igor 26.07.2013 <<

  if Prevedi_prm then begin
    {TIP_GOST.Items.Delete(1);}
    TIP_GOST.Items.Strings[1] := 'Strani'+#9+'T';

    if (OpisDrzava_str = 'Hrvatska') then begin

      DBEdit10.Visible := true;
      TIP_OS_DOK.Items.Clear;

      dmSQL.Query('select NAZIV,DOKUMENT_ID from OSEBNI_DOKUMENTI order by NAZIV', 'DBRECEPC');

      while not dmSQL.SQL.EOF do begin

        TIP_OS_DOK.Items.Add(dmSQL.SQL.FieldByName('NAZIV').AsString + #9 +
                             dmSQL.SQL.FieldByName('DOKUMENT_ID').AsString);

        dmSQL.SQL.Next;
      end;
     { TIP_OS_DOK.Items.Strings[0] := 'Osobna iskaznica'+#9+'OI';
      TIP_OS_DOK.Items.Strings[1] := 'Osobna putovnica'+#9+'PL';
      TIP_OS_DOK.Items.Strings[2] := 'Vozaèka dozvola'+#9+'VD';
      TIP_OS_DOK.Items.Strings[3] := 'Osobna isprava za strance'+#9+'OT';

      TIP_OS_DOK.Items.Strings[4] := 'Obiteljska putovnica'+#9+'OP';
      TIP_OS_DOK.Items.Strings[5] := 'Zajednièka putovnica'+#9+'ZP';
      TIP_OS_DOK.Items.Strings[6] := 'Djeèja putovnica'+#9+'JP';

      TIP_OS_DOK.Items.Add('Diplomatska putovnica'+#9+'DP');
      TIP_OS_DOK.Items.Add('Službena putovnica'+#9+'SP');

      TIP_OS_DOK.Items.Add('Pomorska knjižica'+#9+'PK');
      TIP_OS_DOK.Items.Add('Brodarska knjžica'+#9+'BK');

      TIP_OS_DOK.Items.Add('Putna isprava za izbjeglice'+#9+'IZ');
      TIP_OS_DOK.Items.Add('Putna isprava za osobe bez državljanstva'+#9+'BD');
      TIP_OS_DOK.Items.Add('Travel dokument'+#9+'TD');
      TIP_OS_DOK.Items.Add('Propustnica'+#9+'PR');
      TIP_OS_DOK.Items.Add('Potvrda o oduzimanju putne isprave'+#9+'PO');
      TIP_OS_DOK.Items.Add('Potvrda o gubitku putne isprave'+#9+'PG');

      TIP_OS_DOK.Items.Add('Bez isprave'+#9+'BB');  }

    end
    else begin
    //  DBEdit10.Visible := false;
    //  DBEdit8.Left := 190;
    //  DBEdit8.Width := 369;

      TIP_OS_DOK.Items.Strings[0] := 'Lièna karta'+#9+'OI';
      TIP_OS_DOK.Items.Strings[1] := 'Pasoš'+#9+'PL';
      TIP_OS_DOK.Items.Strings[2] := 'Vozaèka dozvola'+#9+'VD';
      TIP_OS_DOK.Items.Strings[3] := 'Lièna karta za strance'+#9+'OT';
      TIP_OS_DOK.Items.Strings[4] := 'Propustnica'+#9+'PR';
      TIP_OS_DOK.Items.Strings[5] := 'Diplomatski pasoš'+#9+'DP';

      VrstaVize.Items.Strings[0] := 'Nedefinisano'+#9+'1';
      VrstaVize.Items.Strings[1] := 'Turistièka propusnica'+#9+'2';
      VrstaVize.Items.Strings[2] := 'Privremena dozvola'+#9+'3';
      VrstaVize.Items.Strings[3] := 'Stalna dozvola'+#9+'4';
    end;

    Label25.Visible := true;
    DBEdit8.Visible := true;
    Label27.Visible := true;
    Veljavnost.Visible := true;
    VrstaVize.Visible := true;
    StVize.Visible := true;

  end
  else begin
    Label25.Visible := false;
    DBEdit8.Visible := false;
    DBEdit10.Visible := false;
    Label27.Visible := false;
    Veljavnost.Visible := false;
    VrstaVize.Visible := false;
    StVize.Visible := false;
  end;
{$REGION 'eturizem lista'}
  if eTurizem_prm then begin
    TIP_OS_DOK.Items.Clear;
    TIP_OS_DOK.Items.Add('Osebna izkaznica'+#9+'I');
    TIP_OS_DOK.Items.Add('Potni list'+#9+'P');
    TIP_OS_DOK.Items.Add('Vozniško dovoljenje'+#9+'V');
    TIP_OS_DOK.Items.Add('Otroci, državljani RS, brez dokumenta'+#9+'L');
    if Recepcija_prm <> 'KRKA_ZDR' then begin
      TIP_OS_DOK.Items.Add('Obmejna prepustnica'+#9+'F');
      TIP_OS_DOK.Items.Add('Potne listine po mednarodni pogodbi'+#9+'H');
      TIP_OS_DOK.Items.Add('Orožni list'+#9+'O');
      TIP_OS_DOK.Items.Add('Upravne listine'+#9+'U');
    end;

    wwDBComboBox3.Items.Clear;
    wwDBComboBox3.Items.Add('Osebna izkaznica'+#9+'I');
    wwDBComboBox3.Items.Add('Potni list'+#9+'P');
    wwDBComboBox3.Items.Add('Vozniško dovoljenje'+#9+'V');
    wwDBComboBox3.Items.Add('Otroci, državljani RS, brez dokumenta'+#9+'L');
    if Recepcija_prm <> 'KRKA_ZDR' then begin
      wwDBComboBox3.Items.Add('Obmejna prepustnica'+#9+'F');
      wwDBComboBox3.Items.Add('Potne listine po mednarodni pogodbi'+#9+'H');
      wwDBComboBox3.Items.Add('Orožni list'+#9+'O');
      wwDBComboBox3.Items.Add('Upravne listine'+#9+'U');
    end;
  end;
{$ENDREGION}
{$REGION 'eturizem tip oseb dokume check'}
  if OS_Dokumenti_prm then begin
    TIP_OS_DOK.Items.Clear;
    wwDBComboBox3.Items.Clear;
    dmSQL.Query('select NAZIV,DOKUMENT_ID from OSEBNI_DOKUMENTI order by NAZIV', 'DBRECEPC');

    while not dmSQL.SQL.EOF do begin

      TIP_OS_DOK.Items.Add(dmSQL.SQL.FieldByName('NAZIV').AsString + #9 +
                           dmSQL.SQL.FieldByName('DOKUMENT_ID').AsString);
      wwDBComboBox3.Items.Add(dmSQL.SQL.FieldByName('NAZIV').AsString + #9 +
                           dmSQL.SQL.FieldByName('DOKUMENT_ID').AsString);

      dmSQL.SQL.Next;
    end;
  end;
{$ENDREGION}


  btn_IR.Visible := HIT_GOST_prm OR ScanDokument_prm;
  btn_ScanLista.Visible := ScanDokument_prm OR MobilScanDokument_prm;

  btnCRM_P.Visible := Recepcija_prm = 'HIT';
  btnCRM_R.Visible := Recepcija_prm = 'HIT';

  if btn_IR.Visible AND ScanDokument_prm then begin
    btn_IR.Caption := PrevedenTekst('Snemanje dokum.');
    btn_IR.Hint := 'Uvozi kontaktne podatke skeniranega dokumenta';
  end;


  if HIT_GOST_prm then begin
    DBEdit6.ReadOnly := true;
    DBEdit7.ReadOnly := true;
    SPOL.ReadOnly := true;
    DAT_ROJSTVA.ReadOnly := true;
    KRAJ_ROJSTVA.ReadOnly := true;
    DRZAVA_ID.ReadOnly := true;

    TIP_OS_DOK.ReadOnly := true;
    ID_OS_DOK.ReadOnly := true;
    NAS_ULICA.ReadOnly := true;
    NAS_POSTA.ReadOnly := true;
    NAS_KRAJ.ReadOnly := true;

    if Prevedi_prm then begin
      Label18.Visible := false;
      DBEdit4.Visible := false;
      Label72.Visible := false;
      DBEdit34.Visible := false;
      Label22.Visible := false;
      DBEdit5.Visible := false;
    end;

    Label2.Visible := false;
    TIP_GOST.Visible := false;

//    if Prevedi_prm then
//      dlgGosti.Height := 718
//    else
//      dlgGosti.Height := 472;
  end;

  // Skrijemo oba taba - ZL - 28.12.2020
  TabSheet1.TabVisible := false;
  TabSheet2.TabVisible := false;

  if (Recepcija_prm = 'BLED_GHT') {OR (Recepcija_prm = 'KRKA_ZDR')} then begin
    PageControl1.ActivePage := TabSheet2;
    TabSheet1.Enabled := false;
    TabSheet1.TabVisible := false;

    GroupBox4.Visible := true;
    Panel10.Visible := false;

    GroupBox5.Visible := false;
    Label73.Visible := false;
    DBEdit35.Visible := false;
    gb_PZ.Visible := false;
      DBEdit14.ReadOnly := false;
      if gb_PZ.Visible then
        dlgGosti.Height := visinadialoga - Panel6.Height - GroupBox5.Height + visinaseznama
      else
        dlgGosti.Height := visinadialoga - Panel6.Height - GroupBox5.Height + visinaseznama - gb_PZ.Height;
//    if gb_PZ.Visible then
//      dlgGosti.Height := 892 {840} - Panel5.Height
//    else
//      dlgGosti.Height := 892 {840} - Panel5.Height - gb_PZ.Height;

  end
  else begin
    PageControl1.ActivePage := TabSheet1;
    TabSheet2.Enabled := false;
    TabSheet2.TabVisible := false;
    v := 70;

//    if Priimek__Ime_prm then
//      dlgGosti.Height := 132 + Panel2.Height
//    else
//      dlgGosti.Height := 132 + Panel11.Height;

    if (not HIT_GOST_prm) AND (not GostDrzavljansvo_prm) then begin
      Label29.Visible := false;
      DBEdit9.Visible := false;
      Edit1.Visible := false;

      Label19.Top := Label29.Top;
      TIP_OS_DOK.Top := DBEdit9.Top;
      ID_OS_DOK.Top := DBEdit9.Top;

      GroupBox6.Height := GroupBox6.Height - DBEdit9.Height;
    end;

    Label2.Visible := not GostDrzavljansvo_prm;
    TIP_GOST.Visible := not GostDrzavljansvo_prm;


    SpeedButton3.Visible := true; //Recepcija_prm = 'TERME_MB';
    pnlOpom.Visible := false;

//    if ShowTujaSifraGost_prm then
//      dlgGosti.Height := dlgGosti.Height + GroupBox6.Height + GroupBox7.Height + GroupBox9.Height + pnlSprememba.Height
//    else
//      dlgGosti.Height := dlgGosti.Height + GroupBox6.Height + GroupBox7.Height + GroupBox8.Height + GroupBox9.Height + pnlSprememba.Height;

    pnlKK.Visible := GostKredKard_prm;
    if pnlKK.Visible then v := v + pnlKK.Height;
//      dlgGosti.Height := dlgGosti.Height + pnlKK.Height;

    pnlPartner.Visible := Recepcija_prm = 'DELFIN';
    if pnlPartner.Visible then v := v + pnlPartner.Height;
//      dlgGosti.Height := dlgGosti.Height + pnlPartner.Height;

    pnlWRM.Visible := Recepcija_prm = 'LARIX';
    if pnlWRM.Visible then v := v + pnlWRM.Height;
//      dlgGosti.Height := dlgGosti.Height + pnlWRM.Height;
    GroupBox10.Visible := false;

{    pnlSprememba.Visible := Recepcija_prm = 'KRKA_ZDR';
    if pnlSprememba.Visible then
      dlgGosti.Height := dlgGosti.Height + pnlSprememba.Height; }

    Label71.Visible := Recepcija_prm = 'KRKA_ZDR';
    wwDBDateTimePicker2.Visible := Recepcija_prm = 'KRKA_ZDR';

    Label35.Visible := GostPonudba_prm;
    SpeedButton2.Visible := GostPonudba_prm;

    // Ime in priimek
    if Panel2.Visible then v := v + Panel2.Height;
    if Panel11.Visible then v := v + Panel11.Height;
    // Osebni podatki in dokument
    if GroupBox6.Visible then v := v + GroupBox6.Height;
    // Kontaktni podatki
    if GroupBox7.Visible then v := v + GroupBox7.Height;
    // Ostali podatki
    if GroupBox9.Visible then v := v + GroupBox9.Height;
    // Obvešèanja
    if GroupBox8.Visible then v := v + GroupBox8.Height;
    // Opombe
    if pnlOpom.Visible then v := v + pnlOpom.Height;
    // Deaktivacija
    if GroupBox10.Visible then v := v + GroupBox10.Height;
    // Sprememba
    if pnlSprememba.Visible then v := v + pnlSprememba.Height;
    // Gumbi
    if pnlButtons.Visible then v := v + pnlButtons.Height;

    v := v + gpGostGlava.Height;

    dlgGosti.Height := v;
  end;

//  if Recepcija_prm <> 'KRKA_ZDR' then begin
//    cbSporocila_prek.Columns := 4;
//    cbSporocila_prek.Items.Delete(4);
//    cbSporocila_prek1.Columns := 4;
//    cbSporocila_prek1.Items.Delete(4);
//    cbSporocila_prek1.Width := 393;
//  end;

  if SkrijGostKrajRoj_prm then begin
    Label8.Visible := false;
    KRAJ_ROJSTVA.Visible := false;
  end;

  if SkrijGostFax_prm then begin
    Label65.Visible := false;
    DBEdit30.Visible := false;
  end;

  if SkrijGostPopust_prm then begin
    Label28.Visible := false;
    Popust_id.Visible := false;
    POPUST.Visible := false;
    Odstotek.Visible := false;
    Label21.Visible := false;
  end;


  Label12.Visible := ShowTujaSifraGost_prm;         //'KRKA_ZDR'
  DBEdit32.Visible := ShowTujaSifraGost_prm;
  btnSFgost.Visible := ShowTujaSifraGost_prm;

  DBText1.Visible := KontrolaZZZS_prm;

  if ShowTujaSifraGost_prm then begin
    Label38.Visible := false;
    Oseba_id.Visible := false;
    OsebaNaziv.Visible := false;
    TITULA.Enabled := false; //Recepcija_prm <> 'KRKA_ZDR';

    Label15.Visible := false;
    DBEdit1.Visible := false;
    GroupBox8.Visible := false;
  end;

  if Recepcija_prm = 'KRKA_ZDR' then begin
    Label31.Visible := true;
    wwDBLookupCombo7.Visible := true;
    Label31.Left := Label38.Left;
    wwDBLookupCombo7.Left := Oseba_id.Left;
  end
  else begin
    Label31.Visible := false;
    wwDBLookupCombo7.Visible := false;
  end;


//  btnOpomba.Visible := g_ModulOpombe;

end;

procedure TdlgGosti.PodajTitulo;
var Tit,Nag : String;
    JS : integer;
begin
{  Tit := TilulaIzDrzave(dmGosti.tblGostiDRZAVA_ID.AsInteger,dmGosti.tblGostiSPOL.AsString);
  if Tit <> '' then
    dmGosti.tblGostiTITULA.AsString := Tit; }


  if PodajPodatkeIzDrzave(dmGosti.tblGostiDRZAVA_ID.AsInteger,dmGosti.tblGostiSPOL.AsString, JS,Tit,Nag) then begin
    if Tit <> '' then
      dmGosti.tblGostiTITULA.AsString := Tit;
    if JS <> 0 then
      dmGosti.tblGostiJEZIK_SK.AsInteger := JS;
  end;
end;

procedure TdlgGosti.SPOLExit(Sender: TObject);
begin
  if (ActiveControl = btnCancel) OR (ActiveControl = nil) then exit;

  if dmGosti.tblGostiSPOL.AsString = '' then begin
    if TabSheet1.Enabled then
      ActiveControl:=SPOL
    else
      ActiveControl:=wwDBComboBox2;
  end
  else begin
    if (S_save <> dmGosti.tblGostiSPOL.AsString) OR (TITULA.Text = '') then
      PodajTitulo;
  end;
end;

procedure TdlgGosti.SPOLEnter(Sender: TObject);
begin
  S_save := dmGosti.tblGostiSPOL.AsString;
end;

procedure TdlgGosti.DRZAVA_IDEnter(Sender: TObject);
begin
  D_save := dmGosti.tblGostiDRZAVA_ID.AsInteger;
end;

procedure TdlgGosti.Popust_idChange(Sender: TObject);
begin
  Popust.text:='';
  Edit4.text:='';
end;

procedure TdlgGosti.Popust_idKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var sifra:integer;
    naziv:string;
    odst:Double;
begin
  case key of
    VK_F2 : begin
              Key:=0;
              if ListaPopustov(0,'R',sifra,naziv,odst) then begin
                dmGosti.tblGostiPOPUST_ID.Asinteger:=sifra;
                dmGosti.tblGostiODSTOTEK.AsFloat:=odst;
                Popust.text:=naziv;
                Edit4.text:='';
              end;
            end;
  end;
end;

procedure TdlgGosti.Popust_idExit(Sender: TObject);
var st,err:integer;
    odst:double;
    Tekst : string;
begin

  if Popust_id.text = '' then Exit;

  val(Popust_id.text,st,err);
  if (err=0) then begin
    Popust.text:=NazivPopusta(0,st, odst);
    if(Popust.text='')then begin
      if Prevedi_prm then
        Tekst := 'Popust ne postoji!'
      else
        Tekst := 'Vnešena številka popusta ne obstaja!';

      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
      ActiveControl:=Popust_id;
      Popust_id.SelectAll;
    end;
  end
  else begin
    if Prevedi_prm then
      Tekst := 'Birani znaki nisu brojke!'
    else
      Tekst := 'Vnešeni znaki niso številke!';
    MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
    ActiveControl:=Popust_id;
    Popust_id.SelectAll;
  end;
end;

procedure TdlgGosti.DBEdit6Exit(Sender: TObject);
begin
  if (ActiveControl=btnCancel) then Exit;

  DBEdit6.Text := dmGosti.PocistiTekst(DBEdit6.Text);
  dmGosti.tblGostiPRIIMEK.AsString := DBEdit6.Text;

  if DBEdit6.Text = '' then begin
    ActiveControl:=DBEdit6;
    DBEdit6.SelectAll;
  end
  else begin
    with dmGosti do
      tblGostiNAZIV.AsString := Trim(Trim(tblGostiPRIIMEK.AsString) + ' ' + Trim(tblGostiIME.AsString));
  end;
end;

procedure TdlgGosti.DBEdit7Exit(Sender: TObject);
begin
  if (ActiveControl=btnCancel) OR (ActiveControl=DBEdit6) then Exit;

  DBEdit7.Text := dmGosti.PocistiTekst(DBEdit7.Text);
  dmGosti.tblGostiIME.AsString := DBEdit7.Text;

  if DBEdit7.Text = '' then begin
    ActiveControl:=DBEdit7;
    DBEdit7.SelectAll;
  end
  else begin
    with dmGosti do
      tblGostiNAZIV.AsString := Trim(Trim(tblGostiPRIIMEK.AsString) + ' ' + Trim(tblGostiIME.AsString));
  end;
end;

procedure TdlgGosti.DBEdit12Exit(Sender: TObject);
begin
  if (ActiveControl=btnCancel) then Exit;

  DBEdit12.Text := dmGosti.PocistiTekst(DBEdit12.Text);
  dmGosti.tblGostiPRIIMEK.AsString := DBEdit12.Text;

  if DBEdit12.Text = '' then begin
    ActiveControl:=DBEdit12;
    DBEdit12.SelectAll;
  end
  else begin
    with dmGosti do
      tblGostiNAZIV.AsString := Trim(Trim(tblGostiPRIIMEK.AsString) + ' ' + Trim(tblGostiIME.AsString));
  end;
end;

procedure TdlgGosti.DBEdit13Exit(Sender: TObject);
begin
  if (ActiveControl=btnCancel) OR (ActiveControl=DBEdit12) then Exit;

  DBEdit13.Text := dmGosti.PocistiTekst(DBEdit13.Text);
  dmGosti.tblGostiIME.AsString := DBEdit13.Text;

  if DBEdit13.Text = '' then begin
    ActiveControl:=DBEdit13;
    DBEdit13.SelectAll;
  end
  else begin
    with dmGosti do
      tblGostiNAZIV.AsString := Trim(Trim(tblGostiPRIIMEK.AsString) + ' ' + Trim(tblGostiIME.AsString));
  end;
end;

procedure TdlgGosti.Panel2Exit(Sender: TObject);
var st_gosta : double;
    drzava,JS:integer;
    NazivG,Priimek,Ime,naslov,kraj,rojen,opomba,spol_g,Dokum,TipDok,IdDok:string;
    DatRoj:TDateTime;
begin
    NazivG:=naziv.text;
    if not(naziv.text='') then
    if (dmGosti.tblGosti.State = dsinsert) AND
       dmGosti.PrikaziGosta(NazivG,Priimek,Ime,st_gosta,drzava,JS,naslov,kraj,rojen,opomba,spol_g,Dokum,TipDok,IdDok,DatRoj) then begin
      dmGosti.tblgosti.Cancel;
      dmGosti.aktivengost:=st_gosta;
      dmGosti.tblgosti.Close;
      dmGosti.tblgosti.Open;
      dmGosti.tblGosti.edit;
      dlgGosti.Caption := 'Spreminjanje';
      PreveriScanGosta;
      activecontrol:=Spol;
      if btnCRM_P.Visible then
        btnCRM_P.Enabled := ObstajaCRM_HOTEL(0, dmGosti.tblGostiGost_id.Value);

      if btnCRM_R.Visible then
        btnCRM_R.Enabled := ObstajaCRM_HOTEL(1, dmGosti.tblGostiGost_id.Value);
      {naziv.enabled:=False;}
    end;
end;

function TdlgGosti.Dodajanje:Boolean;
begin
  dlgGosti.Caption := 'Dodajanje';
  if not dmGosti.tblGosti.active then
     dmGosti.tblGosti.active:=True;
  dmGosti.tblGosti.Insert;
  Result := ShowModal = mrOk;
end;

function TdlgGosti.Spreminjanje:Boolean;
begin
  dlgGosti.Caption := 'Spreminjanje';
  if not dmGosti.tblGosti.active then
     dmGosti.tblGosti.active:=True;
  dmGosti.tblGosti.Edit;
  Result := ShowModal = mrOk;
end;


procedure TdlgGosti.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #10 then
    begin
      Key := #0;
      exit;
    end
  else if Key <> #13 then
    Exit;                           { if isnt's an enter key }
  with Sender as TForm do
    if (ActiveControl is TDBLookupComboBox) and TDBLookupComboBox(ActiveControl).ListVisible then
      { nic }
//    else if (ActiveControl is TComboBox) and TComboBox(ActiveControl).ListVisible then
//      { nic }
    else if (ActiveControl is TDBMemo) then
      { nic }
    else if (ActiveControl is TMemo) then
      { nic }
    else if (ActiveControl is TDBGrid) then      { if it is a TDBGrid }
      begin
        with TDBGrid(ActiveControl) do
          if selectedindex < (fieldcount -1) then  { increment the field }
            selectedindex := selectedindex +1
          else
            selectedindex := 0;
      end
    else { if not on a TDBGrid or TDBMemo }
      begin
        Key := #0;                                 { eat enter key }
        Perform(WM_NEXTDLGCTL, 0, 0);              { move to next control }
      end;

end;

procedure TdlgGosti.wwDBDateTimePicker1Exit(Sender: TObject);
var
  Stat_id : string;

  function JeOtrok : boolean;
  begin
    Result := false;
    try
      Result:= (Date - Int(dmGosti.tblGostiDAT_ROJSTVA.AsDateTime)) <
               ({dmRec_init.tblRec_initOTROK_STAR.value}Status_otrok_prm * 365);
    except
    end;
  end;

begin

  if (ActiveControl=btnCancel)
//     OR (ActiveControl=NAZIV) OR (ActiveControl=edPriimekIme) OR
//     (ActiveControl=DBEdit6) OR (ActiveControl=wwDBComboBox2)
     then Exit;

  if IzPrijave AND
     (((not ObvezenRojen_prm) AND
      (Int(dmGosti.tblGostiDAT_ROJSTVA.AsDateTime) >= Date)) OR
     ((ObvezenRojen_prm) AND
      ((Int(dmGosti.tblGostiDAT_ROJSTVA.AsDateTime) >= Date) OR
       (Int(dmGosti.tblGostiDAT_ROJSTVA.AsDateTime) <= EncodeDate(1900,1,1) ) OR
       (dmGosti.tblGostiDAT_ROJSTVA.AsString = '') OR
       (dmGosti.tblGostiDAT_ROJSTVA.AsString = '30.12.1899'))))  then begin
    if Prevedi_prm then
      MessageDlg(PrevedenTekst('Birani datum ne odgovara !'),mtError,[mbOk],0)
    else
      MessageDlg(PrevedenTekst('Vnešeni datum ni ustrezen!'),mtError,[mbOk],0);
    if TabSheet1.Enabled then
      ActiveControl:=DAT_ROJSTVA
    else
      ActiveControl:=DBEdit14;
    Exit;
  end;

  DatRojen := Int(dmGosti.tblGostiDAT_ROJSTVA.AsDateTime);
  if JeOtrok then begin
    if VrniStatus_id('OTROK', stat_id) then
      dmGosti.tblGostiStalnost.AsString  := stat_id;
    dmGosti.tblGostiSporocila.AsString := 'N';
  end;
 { else begin
    if (Recepcija_prm='ZDR_DOM') OR
       (Recepcija_prm='DOBRNA') then
      dmGosti.tblGostiSporocila.AsString := 'D';

    if Recepcija_prm='ZDR_DOM' then
      dmGosti.tblGostiStalnost.AsString := '2'
    else
      dmGosti.tblGostiStalnost.AsString := '1';
  end; }
end;

procedure TdlgGosti.wwDBLookupCombo1Exit(Sender: TObject);
begin
  if Recepcija_prm = 'KRKA_ZDR' then begin
    if dmGosti.tblGostiSTALNOST.AsString <> '7' then begin
      dmGosti.tblGosti['DATUM_CLAN'] := 0;
      wwDBDateTimePicker2.Enabled := false;
      if (ActiveControl=nil) or (ActiveControl = wwDBDateTimePicker2) then
        ActiveControl := OPOMBA;
    end
    else begin
      if (dmGosti.tblGostiDATUM_CLAN.AsString = '30.12.1899') OR
         (dmGosti.tblGostiDATUM_CLAN.AsString = '') then
        dmGosti.tblGostiDATUM_CLAN.AsDateTime := Date;
      wwDBDateTimePicker2.Enabled := true;
      wwDBDateTimePicker2.SetFocus;
    end;
  end;
end;

procedure TdlgGosti.KRAJ_ROJSTVAExit(Sender: TObject);
begin
  if (ActiveControl=btnCancel) then Exit;

  if GlokadaKrajRoj_prm AND IzPrijave then
    if KRAJ_ROJSTVA.Text = '' then begin
      ActiveControl:=KRAJ_ROJSTVA;
      KRAJ_ROJSTVA.SelectAll;
    end
    else if (PotGostiETURIST_prm <> '') AND (DmGosti.TblGostiTip_gost.asstring='D') then begin
      if StevilkaPoste(KRAJ_ROJSTVA.Text) = '' then begin
        ActiveControl:=KRAJ_ROJSTVA;
        KRAJ_ROJSTVA.SelectAll;
      end;
    end;

end;

procedure TdlgGosti.KRAJ_ROJSTVAKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var sifra,naziv:string;
begin
  if PotGostiETURIST_prm <> '' then
    case key of
      VK_F2 : begin
                Key:=0;
                if ListaPost(sifra,naziv) then begin
                  if not dmGosti.tblGostinas_kraj.ReadOnly then begin
                    dmGosti.tblGostiKRAJ_ROJSTVA.asstring:=naziv;
                  end;
                end;
              end;
    end;
end;

procedure TdlgGosti.NAS_ULICAExit(Sender: TObject);
begin
  if (ActiveControl=btnCancel) then Exit;

  if GlokadaGosta_prm then
    if ((PotGostiETURIST_prm <> '') AND (NAS_ULICA.Text = '') AND (DmGosti.TblGostiTip_gost.asstring='D')) OR
       ((PotGostiETURIST_prm = '') AND (NAS_ULICA.Text = '')) then begin

      ActiveControl:=NAS_ULICA;
      NAS_ULICA.SelectAll;
    end;
end;

procedure TdlgGosti.ID_OS_DOKExit(Sender: TObject);
begin
  ID_OS_DOK.Text := Trim(ID_OS_DOK.Text);
  if (ActiveControl=btnCancel) then Exit;

  if (GlokadaGosta_prm OR eTurizem_prm) AND IzPrijave then
    if ID_OS_DOK.Text = '' then begin
      ActiveControl:=ID_OS_DOK;
      ID_OS_DOK.SelectAll;
    end;
end;

procedure TdlgGosti.NAS_KRAJExit(Sender: TObject);
begin
  if (ActiveControl=btnCancel) then Exit;

  if PotGostiETURIST_prm <> '' then
    if NAS_KRAJ.Text = '' then begin
      ActiveControl:=NAS_KRAJ;
      NAS_KRAJ.SelectAll;
    end
    else if DmGosti.TblGostiTip_gost.asstring='D' then begin
      if StevilkaPoste(NAS_KRAJ.Text) = '' then begin
        ActiveControl:=NAS_KRAJ;
        NAS_KRAJ.SelectAll;
      end;
    end;

end;

procedure TdlgGosti.VeljavnostExit(Sender: TObject);
begin
  if (ActiveControl=btnCancel) OR (ActiveControl=DBEdit8) then  Exit;

  if (Int(dmGosti.tblGostiDAT_VELJ_OS_DOK.AsDateTime) >= Date) OR
     {(dmGosti.tblGostiDAT_VELJ_OS_DOK.AsString = '') OR}
     (dmGosti.tblGostiDAT_VELJ_OS_DOK.AsString = '30.12.1899')  then begin
    if Prevedi_prm then
      MessageDlg(PrevedenTekst('Birani datum ne odgovara !'),mtError,[mbOk],0)
    else
      MessageDlg(PrevedenTekst('Vnešeni datum ni ustrezen!'),mtError,[mbOk],0);
    ActiveControl:=Veljavnost;
  end;
end;

procedure TdlgGosti.btn_IRClick(Sender: TObject);
var jezik,valuta:integer;
  odst : double;
begin
{$IFDEF HIT_GOST}
  if dmGosti.tblgosti.state in [dsedit,dsinsert] then
    dmGosti.tblgosti.post;

  if HIT_GOST_OK(dmGosti.aktivengost, dmGosti.tblgostiSTALNOST.AsString,dmGosti.tblgostiOSEBA_ID_STAT.AsInteger) then begin
    dmGosti.tblgosti.Close;
    dmGosti.tblgosti.Open;
    Drzava.text:=NazivDrzave(dmgosti.tblGostiDrzava_id.AsInteger,jezik,valuta);
    Edit1.text:=NazivDrzave(dmgosti.tblGostiDrzavljan_id.AsInteger,jezik,valuta);
    OsebaNaziv.text:=NazivOsebja(dmgosti.tblGostiOSEBA_ID_STAT.AsInteger);
    Popust.Text:=NazivPopusta(0,dmgosti.tblGostiPopust_id.AsInteger, odst);
  end;
  dmGosti.tblgosti.Edit;
{$ENDIF}

  if ScanDokument_prm then
    PreberiDokument;
end;

procedure TdlgGosti.btnPrijavnicaClick(Sender: TObject);
begin
  if PodatkiOK then begin
    if dmGosti.tblgosti.state in [dsedit,dsinsert] then begin

      dmGosti.tblgosti.post;
      dmGosti.tblgosti.Close;
      dmGosti.tblgosti.Open;

      ZapisiGostPonudbe;
    end;

    if Recepcija_prm = 'BLED_GHT' then begin
      try
        if QR_Obrazec_Sava = nil then begin
          QR_Obrazec_Sava:=TQR_Obrazec_Sava.create(self);
          KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_Obrazec_Sava');
          Prevedi_formo(18, QR_Obrazec_Sava);
        end;

        TiskajObrazec_Sava(dmGosti.tblGostiGOST_ID.Value,0,0,0, '', '', {DateToStr(DatBiva_od), DateToStr(DatBiva_do),}
                            '','','','','','','','','');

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

        TiskajObrazec_Morje(dmGosti.tblGostiGOST_ID.Value,0, '', '', {DateToStr(DatBiva_od), DateToStr(DatBiva_do),}
                            '','','','','','','','','');

      finally
        QR_Obrazec_Morje.Free;
        QR_Obrazec_Morje:=Nil;
      end;
    end;
  end;
end;

procedure TdlgGosti.cbSporocila_prek1Exit(Sender: TObject);
begin
  cbSporocila_prek1.ItemIndex:=-1;
  if dmGosti.tblGostiSPOROCILA_PREK.AsString = PadChr('0',Length(dmGosti.tblGostiSPOROCILA_PREK.AsString),'0') then
    dmGosti.tblGostiSPOROCILA.AsString := 'N'
  else
    dmGosti.tblGostiSPOROCILA.AsString := 'D';
end;

procedure TdlgGosti.clbTipiClickCheck(Sender: TObject);
begin
  TCheckListBox(Sender).Invalidate;
end;

procedure TdlgGosti.clbTipiDrawItem(Control: TWinControl; Index: Integer; Rect: TRect; State: TOwnerDrawState);
var
  Flags: Longint;
  tipObj:TPonudba;
begin
  with (Control as TCheckListBox) do
  begin
    Canvas.Brush.Color := TPonudba(Items.Objects[Index]).Barva;
    Canvas.FillRect(Rect);
    if Checked[Index] then
    begin
      Canvas.Font.Style := Canvas.Font.Style + [fsBold];
    end;
    Canvas.Font.Color := clWindowText;
    Flags := DrawTextBiDiModeFlags(DT_SINGLELINE or DT_VCENTER or DT_NOPREFIX);
    if not UseRightToLeftAlignment then
      Inc(Rect.Left, 2)
    else
      Dec(Rect.Right, 2);
    DrawText(Canvas.Handle, Items[Index], Length(Items[Index]), Rect, Flags);
  end;
end;

procedure TdlgGosti.clbTipiExit(Sender: TObject);
begin
  clbTipi.ItemIndex:=-1;
end;

procedure TdlgGosti.DBEdit10Change(Sender: TObject);
begin
  if dmGosti.tblgosti.state in [dsedit,dsinsert] then
    dmGosti.tblGostiIZD_OS_DOK.AsString:='';
end;

procedure TdlgGosti.DBEdit10Exit(Sender: TObject);
var st,err,jezik,valuta:integer;
    Tekst : string;
begin
  val(DBEdit10.text,st,err);
  if (err=0) AND (st<>0) then begin
    dmGosti.tblGostiIZD_OS_DOK.AsString:=NazivMejPrehoda(st);
    if(dmGosti.tblGostiIZD_OS_DOK.AsString='')then begin
      if Prevedi_prm then
        Tekst := 'Mjesto ulaska ne postoji!'
      else
        Tekst := 'Vnešena številka vstopnega mesta ne obstaja!';
      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
      ActiveControl:=DBEdit10;
      DBEdit10.SelectAll;
    end;
  end
  else begin
{    if (DmGosti.TblGostiTip_gost.asstring='T') AND (not HIT_GOST_prm) then begin
      if Prevedi_prm then
        Tekst := 'Birani znaki nisu brojke!'
      else
        Tekst := 'Vnešeni znaki niso številke!';
      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
      ActiveControl:=DBEdit10;
      DBEdit10.SelectAll;
    end; }
  end;
end;

procedure TdlgGosti.DBEdit10KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var sifra:integer;
    naziv:string;
begin
  case key of
    VK_F2 : begin
              Key:=0;
              if ListaMejPrehodov(sifra,naziv) then begin
                dmGosti.tblGostiDEJAVNOST_ID.Asinteger:=sifra;
                dmGosti.tblGostiIZD_OS_DOK.AsString:=naziv;
              end;
            end;
  end;
end;

procedure TdlgGosti.SPOROCILA1Exit(Sender: TObject);
begin
{8  if dmGosti.tblGostiSporocila.AsString = 'N' then begin
    dmGosti.tblGosti['DAT_VELJ_OS_DOK'] := 0;
//    DatumSporocila1.Enabled := false;
    if (ActiveControl=nil) then
      ActiveControl := cbSporocila_prek1;
  end
  else begin
    if (dmGosti.tblGostiDAT_VELJ_OS_DOK.AsString = '30.12.1899') OR
       (dmGosti.tblGostiDAT_VELJ_OS_DOK.AsString = '') then
      dmGosti.tblGosti['DAT_VELJ_OS_DOK'] := Date;
//    DatumSporocila1.Enabled := true;
  end; }
end;

procedure TdlgGosti.Odkodiraj_KK;
var nit: Thandle;
  kodiraj: Tkodiraj;
  dekodiraj: TDEkodiraj;
  Niz : string;
begin
  try
    nit := LoadLibrary(PCHAR(extractFilePath(Application.ExeName) + 'crypt.dll'));
    if nit > 0 then begin
      @kodiraj := GetprocAddress(nit, 'kodiraj');
      @dekodiraj := GetProcAddress(nit, 'dekodiraj');
    end;

    Niz:=dekodiraj(dmgosti.tblGostiKREDIT_KARD.AsString);

    if Niz <> '' then
      dmgosti.tblGostiKREDIT_KARD.AsString := Niz;

    freelibrary(nit);

    Odkodiran := true;
  except
    MessageDlg(PrevedenTekst('Napaka pri zapisovanu številke KK'),mtError,[mbOk],0);
  end;
end;

procedure TdlgGosti.Zakodiraj_KK;
var nit: Thandle;
  kodiraj: Tkodiraj;
  dekodiraj: TDEkodiraj;
  Niz : string;
begin
  try
    nit := LoadLibrary(PCHAR(extractFilePath(Application.ExeName) + 'crypt.dll'));
    if nit > 0 then begin
      @kodiraj := GetprocAddress(nit, 'kodiraj');
      @dekodiraj := GetProcAddress(nit, 'dekodiraj');
    end;

    Niz:=kodiraj(dmgosti.tblGostiKREDIT_KARD.AsString);

    if Niz <> '' then
      dmgosti.tblGostiKREDIT_KARD.AsString := Niz;

    freelibrary(nit);
  except
    MessageDlg(PrevedenTekst('Napaka pri zapisovanu številke KK'),mtError,[mbOk],0);
  end;
end;

procedure TdlgGosti.DBEdit11Enter(Sender: TObject);
begin
  SpeedButton1.Visible := Glob_KK_Gost AND (not NoviVnosKK);
  Odkodiran := false;

  if NoviVnosKK then begin
    DBEdit11.Properties.EchoMode := eemNormal;
    DBEdit11.Properties.PasswordChar := #0;
    DBEdit11.Properties.ReadOnly := false;

    Odkodiran := true;
    if dmgosti.tblGostiKREDIT_KARD.AsString <> '' then
      Odkodiraj_KK;
  end
  else begin
    DBEdit11.Properties.EchoMode := eemPassword;
    DBEdit11.Properties.PasswordChar := '*';
    DBEdit11.Properties.ReadOnly := true;
  end;
end;

procedure TdlgGosti.SpeedButton1Click(Sender: TObject);
var
  Opomba : string;
begin
  if not Odkodiran then begin

    if not frmOpombaKK.PodajOpomboKK(Opomba)then
      exit;

    DBEdit11.Properties.EchoMode := eemNormal;
    DBEdit11.Properties.PasswordChar := #0;
    DBEdit11.Properties.ReadOnly := false;
    Odkodiraj_KK;

    dmKronologija.VpisiKronologijo(Globals.TekociObrat,AppGlob.Uporabnik,now,
                                   'VPOGLED V PODATKE KREDITNE KARTICE -G:'+FloatToStr(dmgosti.tblGostiGOST_ID.Value)+' -'+dmgosti.tblGostiNAZIV.AsString+
                                   ' - opomba: '+Opomba);
  end;
end;

procedure TdlgGosti.DBEdit11Exit(Sender: TObject);
begin
  DBEdit11.Properties.EchoMode := eemPassword;
  DBEdit11.Properties.PasswordChar := '*';
  DBEdit11.Properties.ReadOnly := true;
  SpeedButton1.Visible := false;

  if Odkodiran then
    Zakodiraj_KK;
end;



procedure TdlgGosti.PreberiDokument;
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
  D_DatIzd : TDateTime;
  D_DatVelj : TDateTime;
  jezik,valuta:integer;
begin
  dmgosti.JeScan := false;
  if dmGosti.ScanOsebnegaDokumenta(D_Tip, D_Drava, D_Ime, D_Priim, D_Naziv, D_Naslov,D_Kraj, D_Spol, D_RojKraj, D_IdDok,
                                   D_RojDat, D_DatIzd, D_DatVelj) then begin

    with dmGosti do begin
      tblGostiPRIIMEK.AsString    := D_Priim;
      tblGostiIME.AsString        := D_Ime;
      tblGostiNAZIV.AsString      := D_Naziv;

      if ((D_Tip = 'PASSPORT') OR (D_Tip = 'P')) AND (D_Kraj='') AND (D_RojKraj<>'') then
        tblGostiNAS_KRAJ.AsString := D_RojKraj
      else
        tblGostiNAS_KRAJ.AsString := D_Kraj;
      tblGostiNAS_POSTA.AsString := StevilkaPoste(tblGostiNAS_KRAJ.AsString);

      tblGostiNAS_ULICA.AsString := D_Naslov;
//      tblGostiNAS_KRAJ.AsString := D_Kraj;
//      tblGostiNAS_POSTA.AsString := StevilkaPoste(D_Kraj);

      if IsNumeric(Trim(D_Drava)) then
        tblGostiDrzava_id.AsInteger   := StrToInt(D_Drava)
      else if Length(D_Drava) = 3 then
        tblGostiDrzava_id.AsInteger   := SifraDrzaveNarod(D_Drava)
      else
        tblGostiDrzava_id.AsInteger   := SifraDrzave(D_Drava);

      tblGostiDrzavljan_id.AsInteger := tblGostiDrzava_id.AsInteger;
      if (tblGostiDrzava_id.AsInteger=DrzavaDomaci_prm) OR
         ((not Prevedi_prm) AND (not PrevediAll_prm) AND (tblGostiDrzava_id.AsInteger=705)) then
        tblGostiTip_gost.AsString := 'D'
      else
        tblGostiTip_gost.AsString := 'T';

      if TabSheet1.Enabled then begin
        Drzava.text:=NazivDrzave(tblGostiDrzava_id.AsInteger,jezik,valuta);
        if HIT_GOST_prm OR GostDrzavljansvo_prm then
          Edit1.text:=NazivDrzave(tblGostiDrzavljan_id.AsInteger,jezik,valuta);
      end
      else begin
        Edit3.Text := NazivDrzave(tblGostiDrzava_id.AsInteger,jezik,valuta);
        Edit2.text := NazivDrzave(tblGostiDrzavljan_id.AsInteger,jezik,valuta);
        if Drzava_SifrantPost_prm then
          DBEdit19.Enabled := not DrzavaImaSifrantPost(dmgosti.tblGostiDrzava_id.AsInteger);
      end;

      if D_Spol = 'M' then
        tblGostiSPOL.AsString := 'M'
      else
        tblGostiSPOL.AsString := 'Z';
      PodajTitulo;

      tblGostiDAT_ROJSTVA.AsDateTime := D_RojDat;
//20.06.2023      tblGostiKraj_rojstva.AsString := D_RojKraj;

      if PotGostiETURIST_prm <> '' then begin
        if (D_Tip = 'PASSPORT') OR (D_Tip = 'P') then
          tblGostiTip_os_dok.AsString := '2'
        else if tblGostiTip_gost.AsString = 'T' then
          tblGostiTip_os_dok.AsString := '27'
        else
          tblGostiTip_os_dok.AsString := '51';
      end
      else begin
        if (D_Tip = 'PASSPORT') OR (D_Tip = 'P') then begin
          if eTurizem_prm then
            tblGostiTip_os_dok.AsString := 'P'
          else
            tblGostiTip_os_dok.AsString := 'PL';
        end
        else if (D_Tip = 'D') then begin
          if eTurizem_prm then
            tblGostiTip_os_dok.AsString := 'V'
          else
            tblGostiTip_os_dok.AsString := 'VD';
        end
        else begin
          if eTurizem_prm then
            tblGostiTip_os_dok.AsString := 'I'
          else
            tblGostiTip_os_dok.AsString := 'OI';
        end;
      end;

      tblGostiID_OS_DOK.AsString := D_IdDok;
      tblGostiDAT_IZD_OS_DOK.AsDateTime := D_DatIzd;
      tblGostiDAT_VELJ_OS_DOK.AsDateTime := D_DatVelj;


      JeScan := true;
      ScanIme := tblGostiIME.AsString;
      ScanPriim := tblGostiPRIIMEK.AsString;
      ScanNaziv := tblGostiNAZIV.AsString;
      ScanNasUlica := tblGostiNAS_ULICA.AsString;
      ScanNasKraj := tblGostiNAS_KRAJ.AsString;
      ScanNasPosta := tblGostiNAS_POSTA.AsString;
      ScanDrava := tblGostiDrzava_id.AsInteger;
      ScanDatRoj := tblGostiDAT_ROJSTVA.AsDateTime;
//20.06.2023      ScanKrajRoj := tblGostiKraj_rojstva.AsString;
      ScanSpol := tblGostiSPOL.AsString;
      ScanTipDok := tblGostiTip_os_dok.AsString;
      ScanIdDok := tblGostiID_OS_DOK.AsString;
      ScanEmso := '';
      ScanDatDok := tblGostiDAT_VELJ_OS_DOK.AsDateTime;

    end;
  end;
end;

procedure TdlgGosti.btn_ScanListaClick(Sender: TObject);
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
begin
  dmgosti.JeScan := false;
  if Lista_ScanDokumentov(Globals.TekociObrat,
                          D_Tip, D_Drava, D_Ime, D_Priim, D_Naziv, D_Naslov,D_Kraj, D_Spol, D_RojKraj, D_IdDok, D_emso,
                          D_RojDat, D_DatIzd, D_DatVelj,
                          Scan_ai) then begin

    with dmGosti do begin
      ScanAi := Scan_ai;
      tblGostiPRIIMEK.AsString    := D_Priim;
      tblGostiIME.AsString        := D_Ime;
      tblGostiNAZIV.AsString      := D_Naziv;

      if ((D_Tip = 'PASSPORT') OR (D_Tip = 'P')) AND (D_Kraj='') AND (D_RojKraj<>'') then
        tblGostiNAS_KRAJ.AsString := D_RojKraj
      else
        tblGostiNAS_KRAJ.AsString := D_Kraj;
      tblGostiNAS_POSTA.AsString := StevilkaPoste(tblGostiNAS_KRAJ.AsString);

      tblGostiNAS_ULICA.AsString := D_Naslov;
//      tblGostiNAS_KRAJ.AsString := D_Kraj;
//      tblGostiNAS_POSTA.AsString := StevilkaPoste(D_Kraj);

      if IsNumeric(Trim(D_Drava)) then
        tblGostiDrzava_id.AsInteger   := StrToInt(D_Drava)
      else if Length(D_Drava) = 3 then
        tblGostiDrzava_id.AsInteger   := SifraDrzaveNarod(D_Drava)
      else
        tblGostiDrzava_id.AsInteger   := SifraDrzave(D_Drava);

      tblGostiDrzavljan_id.AsInteger := tblGostiDrzava_id.AsInteger;
      if (tblGostiDrzava_id.AsInteger=DrzavaDomaci_prm) OR
         ((not Prevedi_prm) AND (not PrevediAll_prm) AND (tblGostiDrzava_id.AsInteger=705)) then
        tblGostiTip_gost.AsString := 'D'
      else
        tblGostiTip_gost.AsString := 'T';

      if TabSheet1.Enabled then begin
        Drzava.text:=NazivDrzave(tblGostiDrzava_id.AsInteger,jezik,valuta);
        if HIT_GOST_prm or GostDrzavljansvo_prm then
          Edit1.text:=NazivDrzave(tblGostiDrzavljan_id.AsInteger,jezik,valuta);
      end
      else begin
        Edit3.Text := NazivDrzave(tblGostiDrzava_id.AsInteger,jezik,valuta);
        Edit2.text := NazivDrzave(tblGostiDrzavljan_id.AsInteger,jezik,valuta);
        if Drzava_SifrantPost_prm then
          DBEdit19.Enabled := not DrzavaImaSifrantPost(dmgosti.tblGostiDrzava_id.AsInteger);
      end;

      if D_Spol = 'M' then
        tblGostiSPOL.AsString := 'M'
      else
        tblGostiSPOL.AsString := 'Z';
      PodajTitulo;

      DatRojen := D_RojDat;
      tblGostiDAT_ROJSTVA.AsDateTime := D_RojDat;
//20.06.2023      tblGostiKraj_rojstva.AsString := D_RojKraj;

      if PotGostiETURIST_prm <> '' then begin
        if (D_Tip = 'PASSPORT') OR (D_Tip = 'P') then
          tblGostiTip_os_dok.AsString := '2'
        else if tblGostiTip_gost.AsString = 'T' then
          tblGostiTip_os_dok.AsString := '27'
        else
          tblGostiTip_os_dok.AsString := '51';
      end
      else begin
        if (D_Tip = 'PASSPORT') OR (D_Tip = 'P') then begin
          if eTurizem_prm then
            tblGostiTip_os_dok.AsString := 'P'
          else
            tblGostiTip_os_dok.AsString := 'PL';
        end
        else if (D_Tip = 'D') then begin
          if eTurizem_prm then
            tblGostiTip_os_dok.AsString := 'V'
          else
            tblGostiTip_os_dok.AsString := 'VD';
        end
        else begin
          if eTurizem_prm then
            tblGostiTip_os_dok.AsString := 'I'
          else
            tblGostiTip_os_dok.AsString := 'OI';
        end;
      end;

      tblGostiID_OS_DOK.AsString := D_IdDok;
      tblGostiEMSO.AsString := D_emso;
      tblGostiDAT_IZD_OS_DOK.AsDateTime := D_DatIzd;
      tblGostiDAT_VELJ_OS_DOK.AsDateTime := D_DatVelj;

      JeScan := true;
      ScanIme := tblGostiIME.AsString;
      ScanPriim := tblGostiPRIIMEK.AsString;
      ScanNaziv := tblGostiNAZIV.AsString;
      ScanNasUlica := tblGostiNAS_ULICA.AsString;
      ScanNasKraj := tblGostiNAS_KRAJ.AsString;
      ScanNasPosta := tblGostiNAS_POSTA.AsString;
      ScanDrava := tblGostiDrzava_id.AsInteger;
      ScanDatRoj := tblGostiDAT_ROJSTVA.AsDateTime;
//20.06.2023      ScanKrajRoj := tblGostiKraj_rojstva.AsString;
      ScanSpol := tblGostiSPOL.AsString;
      ScanTipDok := tblGostiTip_os_dok.AsString;
      ScanIdDok := tblGostiID_OS_DOK.AsString;
      ScanEmso := tblGostiEMSO.AsString;
      ScanDatDok := tblGostiDAT_VELJ_OS_DOK.AsDateTime;

    end;
  end;
end;

procedure TdlgGosti.PreveriScanGosta;
var
  ScanTekst : string;
  jezik,valuta:integer;
  odst : double;
begin
  if (ScanDokument_prm OR MobilScanDokument_prm) AND dmgosti.JeScan then begin

    with dmGosti do begin

      if ((ScanIme<>'') AND (ScanIme <> tblGostiIME.AsString)) OR
         ((ScanPriim<>'') AND (ScanPriim <> tblGostiPRIIMEK.AsString)) OR
         ((ScanNaziv<>'') AND (ScanNaziv <> tblGostiNAZIV.AsString)) OR
         ((ScanNasUlica<>'') AND (ScanNasUlica <> tblGostiNAS_ULICA.AsString)) OR
         ((ScanNasKraj<>'') AND (ScanNasKraj <> tblGostiNAS_KRAJ.AsString)) OR
         ((ScanNasPosta<>'') AND (ScanNasPosta <> tblGostiNAS_POSTA.AsString)) OR
         ((ScanDrava<>0) AND (ScanDrava <> tblGostiDrzava_id.AsInteger)) OR
         ((ScanDatRoj<>0) AND (ScanDatRoj <> tblGostiDAT_ROJSTVA.AsDateTime)) OR
//20.06.2023         ((ScanKrajRoj<>'') AND (ScanKrajRoj <> tblGostiKraj_rojstva.AsString)) OR
         ((ScanSpol<>'') AND (ScanSpol <> tblGostiSPOL.AsString)) OR
         ((ScanTipDok<>'') AND (ScanTipDok <> tblGostiTip_os_dok.AsString)) OR
         ((ScanIdDok<>'') AND (ScanIdDok <> tblGostiID_OS_DOK.AsString)) OR
         ((ScanEmso<>'') AND (ScanEmso <> tblGostiEMSO.AsString)) OR
         ((ScanDatDok<>0) AND (ScanDatDok <> tblGostiDAT_VELJ_OS_DOK.AsDateTime)) then begin

        ScanTekst := 'Podatki s skeniranega dokumenta se razlikujejo s podatki gostove kartoteke. '+#13#10+#13#10;

          if (ScanPriim<>'') AND (ScanPriim <> tblGostiPRIIMEK.AsString) AND (tblGostiCRM.AsInteger <> 1) then begin
            ScanTekst := ScanTekst + 'Priimek - kartoteka:           ' + tblGostiPRIIMEK.AsString  +#13#10;
            ScanTekst := ScanTekst + 'Priimek - skeniranje:          ' + ScanPriim +#13#10+#13#10;
          end;
          if (ScanIme<>'') AND (ScanIme <> tblGostiIME.AsString) AND (tblGostiCRM.AsInteger <> 1) then begin
            ScanTekst := ScanTekst + 'Ime - kartoteka:                  ' + tblGostiIME.AsString +#13#10;
            ScanTekst := ScanTekst + 'Ime - skeniranje:                 ' + ScanIme +#13#10+#13#10;
          end;

          if (ScanNasUlica<>'') AND (ScanNasUlica <> tblGostiNAS_ULICA.AsString) then begin
            ScanTekst := ScanTekst + 'Naslov - kartoteka:            ' + tblGostiNAS_ULICA.AsString +#13#10;
            ScanTekst := ScanTekst + 'Naslove - skeniranje:          ' + ScanNasUlica +#13#10+#13#10;
          end;

          if (ScanNasKraj<>'') AND (ScanNasKraj <> tblGostiNAS_KRAJ.AsString) then begin
            ScanTekst := ScanTekst + 'Kraj - kartoteka:                 ' + tblGostiNAS_KRAJ.AsString +#13#10;
            ScanTekst := ScanTekst + 'Kraj - skeniranje:                ' + ScanNasKraj +#13#10+#13#10;
          end;

          if (ScanNasPosta<>'') AND (ScanNasPosta <> tblGostiNAS_POSTA.AsString) then begin
            ScanTekst := ScanTekst + 'Pošta - kartoteka:               ' + tblGostiNAS_POSTA.AsString +#13#10;
            ScanTekst := ScanTekst + 'Pošta - skeniranje:              ' + ScanNasPosta +#13#10+#13#10;
          end;

          if (ScanDrava<>0) AND (ScanDrava <> tblGostiDrzava_id.AsInteger) then begin
            ScanTekst := ScanTekst + 'Država - kartoteka:              ' + IntToStr(tblGostiDrzava_id.AsInteger) +#13#10;
            ScanTekst := ScanTekst + 'Država - skeniranje:             ' + IntToStr(ScanDrava) +#13#10+#13#10;
          end;

          if (ScanDatRoj<>0) AND (ScanDatRoj <> tblGostiDAT_ROJSTVA.AsDateTime) then begin
            ScanTekst := ScanTekst + 'Datum - kartoteka:               ' + FormatDateTime('dd.mm.yyyy',Int(tblGostiDAT_ROJSTVA.AsDateTime)) +#13#10;
            ScanTekst := ScanTekst + 'Datum - skeniranje:              ' + FormatDateTime('dd.mm.yyyy',Int(ScanDatRoj)) +#13#10+#13#10;
          end;

//20.06.2023
//          if (ScanKrajRoj<>'') AND (ScanKrajRoj <> tblGostiKraj_rojstva.AsString) then begin
//            ScanTekst := ScanTekst + 'Rojen - kartoteka:               ' + tblGostiKraj_rojstva.AsString +#13#10;
//            ScanTekst := ScanTekst + 'Rojen - skeniranje:              ' + ScanKrajRoj +#13#10+#13#10;
//          end;

          if (ScanSpol<>'') AND (ScanSpol <> tblGostiSPOL.AsString) then begin
            ScanTekst := ScanTekst + 'Spol - kartoteka:                 ' + tblGostiSPOL.AsString +#13#10;
            ScanTekst := ScanTekst + 'Spol - skeniranje:                ' + ScanSpol +#13#10+#13#10;
          end;

          if (ScanTipDok<>'') AND (ScanTipDok <> tblGostiTip_os_dok.AsString) then begin
            ScanTekst := ScanTekst + 'Dokument - kartoteka:        ' + tblGostiTip_os_dok.AsString +#13#10;
            ScanTekst := ScanTekst + 'Dokument - skeniranje:       ' + ScanTipDok +#13#10+#13#10;
          end;

          if (ScanIdDok<>'') AND (ScanIdDok <> tblGostiID_OS_DOK.AsString) then begin
            ScanTekst := ScanTekst + 'Številka - kartoteka:          ' + tblGostiID_OS_DOK.AsString +#13#10;
            ScanTekst := ScanTekst + 'Številka - skeniranje:         ' + ScanIdDok +#13#10+#13#10;
          end;

          if (ScanEmso<>'') AND (ScanEmso <> tblGostiEMSO.AsString) then begin
            ScanTekst := ScanTekst + 'EMSO - kartoteka:              ' + tblGostiEMSO.AsString +#13#10;
            ScanTekst := ScanTekst + 'EMSO - skeniranje:             ' + ScanEmso +#13#10+#13#10;
          end;


        ScanTekst := ScanTekst +#13#10+#13#10+ 'Potrdi prepis podatkov s skeniranega dokumenta?';

//        format strings
        if Application.MessageBox(PChar(ScanTekst),
                            PChar(PrevedenTekst('Opozorilo')),
                            MB_ICONINFORMATION+MB_YESNO) = IDYES then begin

//        if MessageDlg('Podatki s skeniranega dokumenta se razlikujejo s podatki gostove kartoteke. '+#13#10+#13#10+
//                      'Potrdi prepis podatkov s skeniranega dokumenta?',mtConfirmation,[mbYes,mbNo],0)=mrYes then begin

          if (ScanIme<>'') AND (ScanIme <> tblGostiIME.AsString) AND (tblGostiCRM.AsInteger <> 1) then
            tblGostiIME.AsString := ScanIme;
          if (ScanPriim<>'') AND (ScanPriim <> tblGostiPRIIMEK.AsString) AND (tblGostiCRM.AsInteger <> 1) then
            tblGostiPRIIMEK.AsString := ScanPriim;
          if (ScanNaziv<>'') AND (ScanNaziv <> tblGostiNAZIV.AsString) AND (tblGostiCRM.AsInteger <> 1) then
            tblGostiNAZIV.AsString := ScanNaziv;
          if (ScanNasUlica<>'') AND (ScanNasUlica <> tblGostiNAS_ULICA.AsString) then
            tblGostiNAS_ULICA.AsString := ScanNasUlica;
          if (ScanNasKraj<>'') AND (ScanNasKraj <> tblGostiNAS_KRAJ.AsString) then
            tblGostiNAS_KRAJ.AsString := ScanNasKraj;
          if (ScanNasPosta<>'') AND (ScanNasPosta <> tblGostiNAS_POSTA.AsString) then
            tblGostiNAS_POSTA.AsString := ScanNasPosta;
          if (ScanDrava<>0) AND (ScanDrava <> tblGostiDrzava_id.AsInteger) then
            tblGostiDrzava_id.AsInteger := ScanDrava;
          if (ScanDatRoj<>0) AND (ScanDatRoj <> tblGostiDAT_ROJSTVA.AsDateTime) then
            tblGostiDAT_ROJSTVA.AsDateTime := ScanDatRoj;
//20.06.2023
//          if (ScanKrajRoj<>'') AND (ScanKrajRoj <> tblGostiKraj_rojstva.AsString) then
//            tblGostiKraj_rojstva.AsString := ScanKrajRoj;
          if (ScanSpol<>'') AND (ScanSpol <> tblGostiSPOL.AsString) then
            tblGostiSPOL.AsString := ScanSpol;
          if (ScanTipDok<>'') AND (ScanTipDok <> tblGostiTip_os_dok.AsString) then
            tblGostiTip_os_dok.AsString := ScanTipDok;
          if (ScanIdDok<>'') AND (ScanIdDok <> tblGostiID_OS_DOK.AsString) then
            tblGostiID_OS_DOK.AsString := ScanIdDok;
          if (ScanEmso<>'') AND (ScanEmso <> tblGostiEMSO.AsString) then
            tblGostiEMSO.AsString := ScanEmso;
          if (ScanDatDok<>0) AND (ScanDatDok <> tblGostiDAT_VELJ_OS_DOK.AsDateTime) then
            tblGostiDAT_VELJ_OS_DOK.AsDateTime := ScanDatDok;
        end;

      end;
      if GostDrzavljansvo_prm and (tblGostiDrzavljan_id.AsInteger=0) then
        tblGostiDrzavljan_id.AsInteger := tblGostiDrzava_id.AsInteger;

    end;

  end;


// !!!!!!!!!!!!!!!!!!!!!!!!!!!
  if TabSheet1.Enabled then begin
    dlgGosti.Drzava.text:=NazivDrzave(dmgosti.tblGostiDrzava_id.AsInteger,jezik,valuta);
    if HIT_GOST_prm or GostDrzavljansvo_prm then
      Edit1.text:=NazivDrzave(dmgosti.tblGostiDrzavljan_id.AsInteger,jezik,valuta);
    if dmgosti.tblGostiOSEBA_ID_STAT.AsInteger <> 0 then
      OsebaNaziv.text:=NazivOsebja(dmgosti.tblGostiOSEBA_ID_STAT.AsInteger);
    //if Recepcija_prm='KRKA_ZDR' then
    edOsebaSprem.text:=NazivOsebja(dmgosti.tblGostiOSEBA_ID_SPREMEMBE.AsInteger);
    if (Recepcija_prm='DELFIN') AND (dmgosti.tblGostiPARTNER_ID.AsInteger <> 0) then
      PartnerNaziv.text:=NazivPartnerja(dmgosti.tblGostiPARTNER_ID.AsInteger);
  end
  else begin
    Edit3.Text := NazivDrzave(dmgosti.tblGostiDrzava_id.AsInteger,jezik,valuta);
    Edit2.text := NazivDrzave(dmgosti.tblGostiDrzavljan_id.AsInteger,jezik,valuta);
    Edit4.Text := NazivPopusta(0,dmgosti.tblGostiPopust_id.AsInteger, odst);
    if Drzava_SifrantPost_prm then
      DBEdit19.Enabled := not DrzavaImaSifrantPost(dmgosti.tblGostiDrzava_id.AsInteger);
  end;


end;


procedure TdlgGosti.btnCancelClick(Sender: TObject);
begin
  ModalResult := mrCancel;
end;

procedure TdlgGosti.btnCRM_PClick(Sender: TObject);
begin
  ListaCRM_HOTEL(0, dmGosti.tblGostiGOST_ID.Value);
end;

procedure TdlgGosti.btnCRM_RClick(Sender: TObject);
begin
  ListaCRM_HOTEL(1, dmGosti.tblGostiGOST_ID.Value);
end;

procedure TdlgGosti.btnSFgostClick(Sender: TObject);
var
  niz : string;
begin
  if dmGosti.tblGostiTUJA_SIFRA.AsString<>'' then begin
    niz := SalesForcePovezava_prm + dmGosti.tblGostiTUJA_SIFRA.AsString;
    ShellAPI.ShellExecute(Forms.Application.Handle,'open',PChar(niz),nil,nil,windows.SW_SHOWNORMAL);
  end;
end;

procedure TdlgGosti.SpeedButton2Click(Sender: TObject);
begin
  try
    if frmGostPonudbe = nil then begin
      frmGostPonudbe:=TfrmGostPonudbe.create(self);
      Prevedi_formo(14, frmGostPonudbe);
    end;

    frmGostPonudbe.ObdelajGostPonudbe(dmGosti.tblGostiGOST_ID.Value,dmGosti.tblGostiNAZIV.AsString,false);
  finally
    frmGostPonudbe.Free;
    frmGostPonudbe:=Nil;
  end;
end;

procedure TdlgGosti.SpeedButton3Click(Sender: TObject);
begin
  pnlOpomba.Visible := true;
  pnlOpomba.Top := GroupBox9.Top + SpeedButton3.Top;
  pnlOpomba.Left := Label26.Left;
  pnlOpomba.Width := 600;
  pnlOpomba.Height := 170;
  ActiveControl := Memo1;
end;

procedure TdlgGosti.Memo1Enter(Sender: TObject);
begin
  Memo1.Text := dmGosti.tblGostiOPOMBA.AsString + dmGosti.tblGostiOPOMBA2.AsString;
end;

procedure TdlgGosti.Memo1Exit(Sender: TObject);
begin
  pnlOpomba.Visible := false;
  dmGosti.tblGostiOPOMBA.AsString := Copy(Memo1.Text,1,255);
  if Length(Memo1.Text) > 255 then
    dmGosti.tblGostiOPOMBA2.AsString := Copy(Memo1.Text,256,Length(Memo1.Text)-255)
  else
    dmGosti.tblGostiOPOMBA2.AsString := '';
end;

procedure TdlgGosti.Memo2Exit(Sender: TObject);
begin
  dmGosti.tblGostiOPOMBA.AsString := Copy(Memo2.Text,1,255);
  if Length(Memo2.Text) > 255 then
    dmGosti.tblGostiOPOMBA2.AsString := Copy(Memo2.Text,256,Length(Memo2.Text)-255)
  else
    dmGosti.tblGostiOPOMBA2.AsString := '';
end;

procedure TdlgGosti.Oseba_idChange(Sender: TObject);
begin
  OsebaNaziv.text:='';
end;

procedure TdlgGosti.Oseba_idKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var Sif:integer;
    Naz:string;
begin
  case key of
    VK_F2 : begin
              Key:=0;
              if ListaOsebja(ID_Inspektor_prm, Sif,Naz) then begin
                dmGosti.tblGostiOSEBA_ID_STAT.Asinteger:=Sif;
                OsebaNaziv.text:=Naz;
              end;
            end;
  end;
end;

procedure TdlgGosti.Oseba_idExit(Sender: TObject);
var st,err:integer;
    Tekst : string;
begin

  if Oseba_id.text = '' then Exit;

  val(Oseba_id.text,st,err);

  if (err=0) AND (st=0) then Exit;

  if (err=0) then begin
    OsebaNaziv.text:=NazivOsebja(st);
    if(OsebaNaziv.text='')then begin
      if Prevedi_prm then
        Tekst := 'Osoba ne postoji!'
      else
        Tekst := 'Vnešena številka osebe ne obstaja!';

      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
      ActiveControl:=Oseba_id;
      Oseba_id.SelectAll;
    end;
  end
  else begin
    if Prevedi_prm then
      Tekst := 'Birani znaki nisu brojke!'
    else
      Tekst := 'Vnešeni znaki niso številke!';
    MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
    ActiveControl:=Oseba_id;
    Oseba_id.SelectAll;
  end;
end;

//---------- SAVA ---------------------------------



procedure TdlgGosti.edPriimekImeExit(Sender: TObject);
var st_gosta : double;
    drzava,JS:integer;
    jezik,valuta:integer;
    odst : double;
    NazivG,Priimek,Ime,naslov,kraj,rojen,opomba,spol_g,Dokum,TipDok,IdDok:string;
    DatRoj:TDateTime;
begin

  edPriimekIme.text := dmGosti.PocistiTekst(naziv.text);
  dmGosti.tblGostiNAZIV.AsString := edPriimekIme.text;

  NazivG:=edPriimekIme.text;

  if (ActiveControl=btnCancel) then begin
    btn_IR.Enabled := false;
    btn_ScanLista.Enabled := false;
    Exit;
  end;

  if edPriimekIme.Text = '' then begin
    ActiveControl:=edPriimekIme;
    edPriimekIme.SelectAll;
  end
  else begin
    if (dmGosti.tblGosti.State = dsInsert) AND
       dmGosti.PrikaziGosta(NazivG,Priimek,Ime,st_gosta,drzava,JS,naslov,kraj,rojen,opomba,spol_g,Dokum,TipDok,IdDok,DatRoj) then begin
      dmGosti.tblgosti.Cancel;
      dmGosti.aktivengost:=st_gosta;
      dmGosti.tblgosti.Close;
      dmGosti.tblgosti.Open;
      dmGosti.tblGosti.edit;
      dlgGosti.Caption := 'Spreminjanje';
      PreveriScanGosta;
      activecontrol:=wwDBComboBox2;

//      if TabSheet1.Enabled then begin
//        dlgGosti.Drzava.text:=NazivDrzave(dmgosti.tblGostiDrzava_id.AsInteger,jezik,valuta);
//        if HIT_GOST_prm or GostDrzavljansvo_prm then
//          Edit1.text:=NazivDrzave(dmgosti.tblGostiDrzavljan_id.AsInteger,jezik,valuta);
//        if dmgosti.tblGostiOSEBA_ID_STAT.AsInteger <> 0 then
//          OsebaNaziv.text:=NazivOsebja(dmgosti.tblGostiOSEBA_ID_STAT.AsInteger);
//        //if Recepcija_prm='KRKA_ZDR' then
//        edOsebaSprem.text:=NazivOsebja(dmgosti.tblGostiOSEBA_ID_SPREMEMBE.AsInteger);
//        if (Recepcija_prm='DELFIN') AND (dmgosti.tblGostiPARTNER_ID.AsInteger <> 0) then
//          PartnerNaziv.text:=NazivPartnerja(dmgosti.tblGostiPARTNER_ID.AsInteger);
//      end
//      else begin
//        Edit3.Text := NazivDrzave(dmgosti.tblGostiDrzava_id.AsInteger,jezik,valuta);
//        Edit2.text := NazivDrzave(dmgosti.tblGostiDrzavljan_id.AsInteger,jezik,valuta);
//        Edit4.Text := NazivPopusta(0,dmgosti.tblGostiPopust_id.AsInteger, odst);
//        if Drzava_SifrantPost_prm then
//          DBEdit19.Enabled := not DrzavaImaSifrantPost(dmgosti.tblGostiDrzava_id.AsInteger);
//      end;

      wwDBDateTimePicker1.Enabled := dmGosti.tblGostiSPREJET_OBRAZEC.AsString = 'D';
//      wwDBComboBox1.Enabled := dmGosti.tblGostiSPREJET_OBRAZEC.AsString = 'D';

      if btnCRM_P.Visible then
        btnCRM_P.Enabled := ObstajaCRM_HOTEL(0, dmGosti.tblGostiGost_id.Value);

      if btnCRM_R.Visible then
        btnCRM_R.Enabled := ObstajaCRM_HOTEL(1, dmGosti.tblGostiGost_id.Value);
      {naziv.enabled:=False;}


      if not TabSheet1.Enabled then begin
        gb_PZ.Visible := dmGosti.tblGostiCRM.AsInteger = 1;
        DBEdit14.ReadOnly := SAVA_Tocka_prm AND (dmGosti.tblGostiCRM.AsInteger = 1) and (not Glob_UpdateCRM_podatkeGosta);
        DBEdit23.ReadOnly := SAVA_Tocka_prm AND (dmGosti.tblGostiCRM.AsInteger = 1) and (DBEdit23.Text<>'') and (not Glob_UpdateCRM_podatkeGosta);
        if gb_PZ.Visible then
          Edit5.Text := NazivCRM_razreda(dmgosti.tblGostiNIVO_CLANSTVA.AsInteger);
        if gb_PZ.Visible then
          dlgGosti.Height := visinadialoga - Panel6.Height - GroupBox5.Height + visinaseznama
        else
          dlgGosti.Height := visinadialoga - Panel6.Height - GroupBox5.Height + visinaseznama - gb_PZ.Height;
      end;
    end
    else begin
      if not Priimek__Ime_prm then
        with dmGosti do begin
          RazbijPiimekImeGosta(tblGostiNAZIV.AsString, Priimek, Ime);
          tblGosti['PRIIMEK'] := Priimek;
          tblGosti['IME']     := Ime;
        end;
    end;

    btn_IR.Enabled := false;
    btn_ScanLista.Enabled := false;
  end;
end;


procedure TdlgGosti.DBEdit15Exit(Sender: TObject);
begin
  if (ActiveControl=btnCancel) then Exit;

  if GlokadaKrajRoj_prm AND IzPrijave then
    if DBEdit15.Text = '' then begin
      ActiveControl:=DBEdit15;
      DBEdit15.SelectAll;
    end;
end;

procedure TdlgGosti.DBEdit17Exit(Sender: TObject);
begin
  if (ActiveControl=btnCancel) then Exit;

  if GlokadaGosta_prm then
    if DBEdit17.Text = '' then begin
      ActiveControl:=DBEdit17;
      DBEdit17.SelectAll;
    end;
end;

procedure TdlgGosti.DBEdit25Exit(Sender: TObject);
begin
  DBEdit25.Text := Trim(DBEdit25.Text);
  if (ActiveControl=btnCancel) then Exit;

  if (GlokadaGosta_prm OR eTurizem_prm) AND IzPrijave then
    if DBEdit25.Text = '' then begin
      ActiveControl:=DBEdit25;
      DBEdit25.SelectAll;
    end;
end;

procedure TdlgGosti.DBEdit16Exit(Sender: TObject);
var st,err,jezik,valuta:integer;
    Tekst : string;
begin
  if (ActiveControl = btnCancel) OR (ActiveControl = DBEdit15) OR (ActiveControl = nil) then exit;

  val(DBEdit16.text,st,err);
  if (err=0) then begin
    Edit2.text:=NazivDrzave(st,jezik,valuta);
    if(Edit2.text='')then begin
      if Prevedi_prm then
        Tekst := 'Država ne postoji!'
      else
        Tekst := 'Vnešena številka države ne obstaja!';
      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
      ActiveControl:=DBEdit16;
      DBEdit16.SelectAll;
    end;
    if (dmgosti.tblgosti.State=dsInsert) AND (dmGosti.tblGostiDRZAVA_ID.AsInteger=0) then begin
      dmGosti.tblGostiDRZAVA_ID.AsInteger := dmGosti.tblGostiDrzavljan_id.AsInteger;
      Edit3.Text := Edit2.text;
      if Drzava_SifrantPost_prm then
        DBEdit19.Enabled := not DrzavaImaSifrantPost(dmgosti.tblGostiDrzava_id.AsInteger);

    end;
  end
  else begin
    if Prevedi_prm then
      Tekst := 'Birani znaki nisu brojke!'
    else
      Tekst := 'Vnešeni znaki niso številke!';
    MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
    ActiveControl:=DBEdit16;
    DBEdit16.SelectAll;
  end;
end;

procedure TdlgGosti.DBEdit20Exit(Sender: TObject);
var st,err,jezik,valuta:integer;
    Tekst : string;

  procedure PreveriPravilnostPoste;
  var
    Oznaka_P, Oznaka_D, Posta : string;
  begin
    if OznakaDrzaveIzPoste(nas_posta.text, Oznaka_P) then begin
      Oznaka_D := OznakaDrzave(st);
      if (Oznaka_D<>'') AND (Oznaka_P<>Oznaka_D)  then begin
        Posta := dmGosti.tblGostiNAS_POSTA.AsString;
        dmGosti.tblGostiNAS_POSTA.AsString := ReplaceS(Posta,Oznaka_P,Oznaka_D);
        ActiveControl:=NAS_POSTA;
      end;
    end
    else
      ActiveControl:=NAS_POSTA;
  end;

begin
  if (ActiveControl = btnCancel) {OR (ActiveControl = DBEdit18) OR (ActiveControl = DBEdit19)} OR (ActiveControl = nil) then exit;

  val(DBEdit20.text,st,err);
  if (err=0) then begin
    Edit3.text:=NazivDrzave(st,jezik,valuta);
    if(Edit3.text='')then begin
      if Prevedi_prm then
        Tekst := 'Država ne postoji!'
      else
        Tekst := 'Vnešena številka države ne obstaja!';
      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
      ActiveControl:=DBEdit20;
      DBEdit20.SelectAll;
    end
    else begin
      if Drzava_SifrantPost_prm then
        DBEdit19.Enabled := not DrzavaImaSifrantPost(dmgosti.tblGostiDrzava_id.AsInteger);
      if (D_save <> dmGosti.tblGostiDRZAVA_ID.AsInteger) OR (TITULA.Text = '') then
        PodajTitulo;

      if (Recepcija_prm='CATEZ') AND (nas_posta.text<>'') then
        PreveriPravilnostPoste;
    end
  end
  else begin
    if Prevedi_prm then
      Tekst := 'Birani znaki nisu brojke!'
    else
      Tekst := 'Vnešeni znaki niso številke!';
    MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
    ActiveControl:=DBEdit20;
    DBEdit20.SelectAll;
  end;
end;

procedure TdlgGosti.DBEdit22Exit(Sender: TObject);
var
  ok : boolean;
begin
  if (ActiveControl=btnCancel) OR (ModalResult=mrCancel) OR (dmGosti.tblGostiTEL.AsString='') then Exit;

  dmGosti.tblGostiTEL.AsString := dmGosti.PocistiTelefon(dmGosti.tblGostiTEL.AsString, ok);
  if not ok then begin
    ActiveControl:=DBEdit22;
    DBEdit22.SelectAll;
  end;
end;

procedure TdlgGosti.DBEdit23Exit(Sender: TObject);
var
  ok : boolean;
begin
  if (ActiveControl=btnCancel) OR (ModalResult=mrCancel) OR (dmGosti.tblGostiEMAIL.AsString='') then Exit;

  dmGosti.tblGostiEMAIL.AsString := dmGosti.PocistiEmail(dmGosti.tblGostiEMAIL.AsString, ok);
  if not ok then begin
    ActiveControl:=DBEdit23;
    DBEdit23.SelectAll;
  end
  else if dmGosti.PreveriObstajaEmail(dmGosti.tblGostiGOST_ID.AsFloat, Trim(dmGosti.tblGostiEMAIL.AsString)) then Begin
    ActiveControl:=DBEdit23;
    DBEdit23.SelectAll;
  end;

end;

procedure TdlgGosti.DBEdit24Exit(Sender: TObject);
var
  ok : boolean;
begin
  if (ActiveControl=btnCancel) OR (ModalResult=mrCancel) OR (dmGosti.tblGostiTEL_GSM.AsString='') then Exit;

  dmGosti.tblGostiTEL_GSM.AsString := dmGosti.PocistiTelefon(dmGosti.tblGostiTEL_GSM.AsString, ok);
  if not ok then begin
    ActiveControl:=DBEdit24;
    DBEdit24.SelectAll;
  end;
end;

procedure TdlgGosti.DBEdit26Enter(Sender: TObject);
begin
  SpeedButton4.Visible := Glob_KK_Gost AND (not NoviVnosKK);
  Odkodiran := false;

  if NoviVnosKK then begin
    DBEdit26.Properties.EchoMode := eemNormal;
    DBEdit26.Properties.PasswordChar := #0;
    DBEdit26.Properties.ReadOnly := false;

    Odkodiran := true;
    if dmgosti.tblGostiKREDIT_KARD.AsString <> '' then
      Odkodiraj_KK;
  end
  else begin
    DBEdit26.Properties.EchoMode := eemPassword;
    DBEdit26.Properties.PasswordChar := '*';
    DBEdit26.Properties.ReadOnly := true;
  end;
end;

procedure TdlgGosti.DBEdit26Exit(Sender: TObject);
begin
  DBEdit26.Properties.EchoMode := eemPassword;
  DBEdit26.Properties.PasswordChar := '*';
  DBEdit26.Properties.ReadOnly := true;
  SpeedButton4.Visible := false;

  if Odkodiran then
    Zakodiraj_KK;
end;

procedure TdlgGosti.SpeedButton4Click(Sender: TObject);
var
  Opomba : string;
begin
  if not Odkodiran then begin

    if not frmOpombaKK.PodajOpomboKK(Opomba)then
      exit;

    DBEdit26.Properties.EchoMode := eemNormal;
    DBEdit26.Properties.PasswordChar := #0;
    DBEdit26.Properties.ReadOnly := false;
    Odkodiraj_KK;

    dmKronologija.VpisiKronologijo(Globals.TekociObrat,AppGlob.Uporabnik,now,
                                   'VPOGLED V PODATKE KREDITNE KARTICE -G:'+FloatToStr(dmgosti.tblGostiGOST_ID.Value)+' -'+dmgosti.tblGostiNAZIV.AsString+
                                   ' - opomba: '+Opomba);
  end;
end;

procedure TdlgGosti.wwDBComboBox4Exit(Sender: TObject);
begin
//  if dmGosti.tblGostiSporocila.AsString = 'N' then begin
//    dmGosti.tblGosti['DAT_VELJ_OS_DOK'] := 0;
//  end
//  else begin
//    if (dmGosti.tblGostiDAT_VELJ_OS_DOK.AsString = '30.12.1899') OR
//       (dmGosti.tblGostiDAT_VELJ_OS_DOK.AsString = '') then
//      dmGosti.tblGosti['DAT_VELJ_OS_DOK'] := Date;
//  end;
end;

procedure TdlgGosti.wwDBComboBox5Change(Sender: TObject);
begin
  DBEdit36.Enabled := wwDBComboBox5.Value = 'D';
end;

procedure TdlgGosti.DBEdit27Exit(Sender: TObject);
var st,err:integer;
    odst:double;
    Tekst : string;
begin

  if DBEdit27.text = '' then Exit;

  val(DBEdit27.text,st,err);
  if (err=0) then begin
    Edit4.text:=NazivPopusta(0,st, odst);
    if(Edit4.text='')then begin
      if Prevedi_prm then
        Tekst := 'Popust ne postoji!'
      else
        Tekst := 'Vnešena številka popusta ne obstaja!';

      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
      ActiveControl:=DBEdit27;
      DBEdit27.SelectAll;
    end;
  end
  else begin
    if Prevedi_prm then
      Tekst := 'Birani znaki nisu brojke!'
    else
      Tekst := 'Vnešeni znaki niso številke!';
    MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
    ActiveControl:=DBEdit27;
    DBEdit27.SelectAll;
  end;
end;

procedure TdlgGosti.DBEdit30Exit(Sender: TObject);
var
  ok : boolean;
begin
  if (ActiveControl=btnCancel) OR (ModalResult=mrCancel) OR (dmGosti.tblGostiFAX.AsString='') then Exit;

  dmGosti.tblGostiFAX.AsString := dmGosti.PocistiTelefon(dmGosti.tblGostiFAX.AsString, ok);
  if not ok then begin
    ActiveControl:=DBEdit30;
    DBEdit30.SelectAll;
  end;
end;

procedure TdlgGosti.DBEdit34Exit(Sender: TObject);
var
  ok : boolean;
begin
  if (ActiveControl=btnCancel) OR (ModalResult=mrCancel) OR (dmGosti.tblGostiTEL_GSM.AsString='') then Exit;

  dmGosti.tblGostiTEL_GSM.AsString := dmGosti.PocistiTelefon(dmGosti.tblGostiTEL_GSM.AsString, ok);
  if not ok then begin
    ActiveControl:=DBEdit34;
    DBEdit34.SelectAll;
  end;
end;

procedure TdlgGosti.DBEdit35Exit(Sender: TObject);
var
  ok : boolean;
begin
  if (ActiveControl=btnCancel) OR (ModalResult=mrCancel) OR (dmGosti.tblGostiFAX.AsString='') then Exit;

  dmGosti.tblGostiFAX.AsString := dmGosti.PocistiTelefon(dmGosti.tblGostiFAX.AsString, ok);
  if not ok then begin
    ActiveControl:=DBEdit35;
    DBEdit35.SelectAll;
  end;
end;

procedure TdlgGosti.DBEdit4Exit(Sender: TObject);
var
  ok : boolean;
begin
  if (ActiveControl=btnCancel) OR (ModalResult=mrCancel) OR (dmGosti.tblGostiTEL.AsString='') then Exit;

  dmGosti.tblGostiTEL.AsString := dmGosti.PocistiTelefon(dmGosti.tblGostiTEL.AsString, ok);
  if not ok then begin
    ActiveControl:=DBEdit4;
    DBEdit4.SelectAll;
  end;
end;

procedure TdlgGosti.DBCheckBox1Exit(Sender: TObject);
begin
  if dmGosti.tblGostiSPREJET_OBRAZEC.AsString <> 'D' then begin
    dmGosti.tblGostiDATUM_OBRAZEC.AsString := '';
    //dmGosti.tblGosti['DATUM_OBRAZEC'] := 0;
    dmGosti.tblGosti['TIP_OBRAZEC'] := null;
    wwDBDateTimePicker1.Enabled := false;
//    wwDBComboBox1.Enabled := false;
    if (ActiveControl=nil) or (ActiveControl = wwDBDateTimePicker1) then
      ActiveControl := wwDBComboBox4;
  end
  else begin
    if (dmGosti.tblGostiDATUM_OBRAZEC.AsString = '30.12.1899') OR
       (dmGosti.tblGostiDATUM_OBRAZEC.AsString = '') then
      dmGosti.tblGosti['DATUM_OBRAZEC'] := Date;
    if dmGosti.tblGosti['TIP_OBRAZEC'] = null then
      dmGosti.tblGosti['TIP_OBRAZEC'] := 'O';

    wwDBDateTimePicker1.Enabled := true;
//    wwDBComboBox1.Enabled := true;
    if (ActiveControl=nil) or (ActiveControl = wwDBComboBox4) then
      ActiveControl := wwDBDateTimePicker1;
  end;
end;

procedure TdlgGosti.CheckBox1Exit(Sender: TObject);
begin
  if CheckBox1.Checked then begin
    wwDBDateTimePicker4.Enabled := true;
    if (dmGosti.tblGostiDATUM_PREKLIC.AsString = '30.12.1899') OR
       (dmGosti.tblGostiDATUM_PREKLIC.AsString = '') then
      dmGosti.tblGosti['DATUM_PREKLIC'] := Date;
    dmGosti.tblGostiSPOROCILA_PREK.AsString := PadChr('0',Length(dmGosti.tblGostiSPOROCILA_PREK.AsString),'0');
  end
  else begin
    wwDBDateTimePicker4.Enabled := false;
    dmGosti.tblGostiDATUM_PREKLIC.AsString := '';
  end;


end;


procedure TdlgGosti.NapolniSeznam;

  function JeOznacen(P_id : Integer) : boolean;
  begin
    dmsql.query('select PONUDBA_ID '+
                'from GOST_PONUDBE '+
                'where GOST_ID = '+ FloatToStr(dmGosti.tblGostiGost_id.Value) +
                 ' and PONUDBA_ID = '+ IntToStr(P_id),'dbRecepc');

    Result := not dmSQL.Prazno;
  end;

  procedure NapolniInOznaciSeznam;
  var
    I : integer;
    tipObj:TPonudba;

    function ConvertHtmlHexToTColor(Color: String):TColor ;
    var rColor : TColor;
    begin
      if Color[1] = '#' then Color := StringReplace(Color,'#','',[rfReplaceAll]);
      if (length(color) = 6) then
      begin
        {remember that TColor is bgr not rgb: so you need to switch then around}
        color := '$00' + copy(color,5,2) + copy(color,3,2) + copy(color,1,2);
        rColor := StrToInt(color);
      end;
      result := rColor;
    end;


  begin
    I := 0;

    while (not sqlPonudbe.EOF) do begin
      tipObj := TPonudba.Create;
      tipObj.Id := sqlPonudbePONUDBA_ID.AsInteger;
      if sqlPonudbeBARVA.AsString = ''
      then tipObj.Barva := clBtnFace
      else begin
        if LeftStr(sqlPonudbeBARVA.AsString, 1) = '#'  then
        begin
          tipObj.Barva := ConvertHtmlHexToTColor(sqlPonudbeBARVA.AsString);
        end else
        begin
          if IsNumber(sqlPonudbeBARVA.AsString)
            then tipObj.Barva := sqlPonudbeBARVA.AsInteger
            else tipObj.Barva := clBtnFace;
        end;
      end;

      //clbTipi.Items.Add(sqlPonudbeNAZIV.AsString);
      clbTipi.Items.AddObject(sqlPonudbeNAZIV.AsString, TObject(tipObj));

      if JeOznacen(sqlPonudbePONUDBA_ID.AsInteger) then
        clbTipi.Checked[I] := true;

      // Izbira je dvoljena glede na nastavitev v INI
      clbTipi.ItemEnabled[I] := GostZanimaMeUrejanje_prm;

      Inc(I);
      sqlPonudbe.next;
    end;
  end;

begin
  if TabSheet1.Enabled OR (not GroupBox4.Visible) then exit;

  clbTipi.Clear;

  sqlPonudbe.Close;
  if GostZanimaMeVir_prm = 1 then
    sqlPonudbe.SQL.Text := 'select * from CRM_PONUDBE order by PONUDBA_ID'
  else
    sqlPonudbe.SQL.Text := 'select PONUDBE.*, NULL AS BARVA from PONUDBE order by PONUDBA_ID';
    //sqlPonudbe.SQL.Text := 'select * from PONUDBE order by PONUDBA_ID';

  sqlPonudbe.Open;

  NapolniInOznaciSeznam;

//  clbTipi.Height := 20 * clbTipi.Items.Count;
  if TabSheet2.Enabled then
    visinaseznama := 20 * clbTipi.Items.Count;
end;

procedure TdlgGosti.ZapisiGostPonudbe;
var
  I : Integer;

  procedure PobrisiTipeGostov;
  begin
    dmsql.Exec('delete from GOST_PONUDBE '+
                'where GOST_ID = '+ FloatToStr(dmGosti.tblGostiGost_id.Value),'dbRecepc');
  end;

  procedure ZapisiTipGosta(P_id : Integer);
  begin
    dmsql.Exec('insert into GOST_PONUDBE (GOST_ID, PONUDBA_ID) '+
               'values ('+FloatToStr(dmGosti.tblGostiGost_id.Value)+','+
                          IntToStr(P_id)+')', 'dbRecepc');

  end;

begin
  if TabSheet1.Enabled OR (not GroupBox4.Visible) OR (not GostZanimaMeUrejanje_prm) then exit;

  I := 0;

  PobrisiTipeGostov;

  sqlPonudbe.First;
  while (not sqlPonudbe.EOF) do begin

    if clbTipi.Checked[I] then
      ZapisiTipGosta(sqlPonudbePONUDBA_ID.AsInteger);

    Inc(I);
    sqlPonudbe.next;
  end;
end;

procedure TdlgGosti.SpeedButton5Click(Sender: TObject);
begin
  if SAVA_Tocka_prm AND (dmGosti.tblGostiGost_id.Value<>0) then
    try
      if frmOpombeCRMGost = nil then begin
         frmOpombeCRMGost:=TfrmOpombeCRMGost.create(self);
         Prevedi_formo(11, frmOpombeCRMGost);
      end;

      frmOpombeCRMGost.PrikaziOpombeCRMGosta(dmGosti.tblGostiGost_id.Value, 1);
    finally
      frmOpombeCRMGost.Free;
      frmOpombeCRMGost:=Nil;
    end;
end;

procedure TdlgGosti.SpeedButton6Click(Sender: TObject);
begin
  frmGostObvescanja.ShowModal;
end;

// Igor 08.10.2013 >>
procedure TdlgGosti.DBEdit5Exit(Sender: TObject);
var
  ok : boolean;
begin
  if (ActiveControl=btnCancel) OR (ModalResult=mrCancel) OR (dmGosti.tblGostiEMAIL.AsString='') then Exit;

  dmGosti.tblGostiEMAIL.AsString := dmGosti.PocistiEmail(dmGosti.tblGostiEMAIL.AsString, ok);
  if not ok then begin
    ActiveControl:=DBEdit5;
    DBEdit5.SelectAll;
  end
  else if dmGosti.PreveriObstajaEmail(dmGosti.tblGostiGOST_ID.AsFloat, Trim(dmGosti.tblGostiEMAIL.AsString)) then Begin
    ActiveControl:=DBEdit5;
    DBEdit5.SelectAll;
  end;

end;
// Igor 08.10.2013 <<


procedure TdlgGosti.PozorAjpes;
var
  Tekst : string;
begin
  if eTurizem_prm AND eTurizemStopSpremembe_prm AND (dmGosti.tblGostiTIP_OS_DOK.ReadOnly) then begin
    if Glob_UpdateAjpes_podatkeGosta then begin
      Tekst := 'Opozorilo!'+#13#10+
               'Podatko o gostu so že poslani v sistem Ajpes-eTurizem, zato ni pametno te podatke spreminjati!'+#13#10+
               'Prekinem?';

      if MessageDlg(Tekst,mtConfirmation,[mbYes,mbNo],0)=mrNo then begin
        dmGosti.tblGostiNAZIV.ReadOnly := false;
        dmGosti.tblGostiPRIIMEK.ReadOnly := false;
        dmGosti.tblGostiIME.ReadOnly := false;
        dmGosti.tblGostiSPOL.ReadOnly := false;
        dmGosti.tblGostiDAT_ROJSTVA.ReadOnly := false;
//        dmGosti.tblGostiDRZAVA_ID.ReadOnly := false;
        dmGosti.tblGostiDRZAVLJAN_ID.ReadOnly := false;
        dmGosti.tblGostiTIP_OS_DOK.ReadOnly := false;
        dmGosti.tblGostiID_OS_DOK.ReadOnly := false;
      end;
    end
    else begin
      Tekst := 'Podatko o gostu so že poslani v sistem Ajpes-eTurizem!'+#13#10+
               'Spreminjanje podatkov ni dovoljeno !';

      MessageDlg(PrevedenTekst(Tekst),mtWarning,[mbOk],0);

    end;
  end;
end;

procedure TdlgGosti.PozorZZZS;
var
  Tekst : string;
begin
  if KontrolaZZZS_prm AND (dmGosti.tblGostiNAZIV.ReadOnly) AND (Trim(dmGosti.tblGosti.FieldByName('ZZZSSTEV').AsString)<>'') then begin
    if Glob_UpdateZZZS_podatkeGosta then begin

      Tekst := 'Opozorilo!'+#13#10+
               'Gost ime ZZZS številko, podatki se berejo iz ZZZS kartice, zato ni pametno te podatke spreminjati!'+#13#10+
               'Nadaljujem?';
      if MessageDlg(Tekst,mtConfirmation,[mbYes,mbNo],0)=mrYes then begin

        Tekst := 'Opozorilo!'+#13#10+
                 'Ste preprièani, da želite ROÈNO spremeniti podatke tega gosta, ki ima ZZZS številko?'+#13#10+
                 'Prekinem?';

        if MessageDlg(Tekst,mtConfirmation,[mbYes,mbNo],0)=mrNo then begin
          dmGosti.tblGostiNAZIV.ReadOnly := false;
          dmGosti.tblGostiPRIIMEK.ReadOnly := false;
          dmGosti.tblGostiIME.ReadOnly := false;
          dmGosti.tblGostiSPOL.ReadOnly := false;
    //      tblGostiDAT_ROJSTVA.ReadOnly := false;
          dmGosti.tblGostiNAS_ULICA.ReadOnly := false;
          dmGosti.tblGostiNAS_POSTA.ReadOnly := false;
          dmGosti.tblGostiNAS_KRAJ.ReadOnly := false;
        end;
      end;

    end
    else begin
      Tekst := 'Prijava gosta je bila narejena skozi aplikacijo ROS Zdravstvo (branje podatkov iz ZZZS kartice).'+#13#10+
               'Spremembe podatkov se lahko izvaja samo skozi aplikacijo ROS Zdravstvo !';

      MessageDlg(PrevedenTekst(Tekst),mtWarning,[mbOk],0);
    end;
  end;
end;

procedure TdlgGosti.edPriimekImeKeyPress(Sender: TObject; var Key: Char);
begin
  if ModalResult=mrCancel then exit;
  PozorAjpes;
  PozorZZZS;
end;

procedure TdlgGosti.DBEdit12KeyPress(Sender: TObject; var Key: Char);
begin
  if ModalResult=mrCancel then exit;
  PozorAjpes;
  PozorZZZS;
end;

procedure TdlgGosti.DBEdit13KeyPress(Sender: TObject; var Key: Char);
begin
  if ModalResult=mrCancel then exit;
  PozorAjpes;
  PozorZZZS;
end;

procedure TdlgGosti.wwDBComboBox2KeyPress(Sender: TObject; var Key: Char);
begin
  if ModalResult=mrCancel then exit;
  PozorAjpes;
  PozorZZZS;
end;

procedure TdlgGosti.DBEdit14KeyPress(Sender: TObject; var Key: Char);
begin
  if ModalResult=mrCancel then exit;
  PozorAjpes;
  PozorZZZS;
end;

procedure TdlgGosti.DBEdit17KeyPress(Sender: TObject; var Key: Char);
begin
  if ModalResult=mrCancel then exit;
  PozorZZZS;
end;

procedure TdlgGosti.DBEdit18KeyPress(Sender: TObject; var Key: Char);
begin
  if ModalResult=mrCancel then exit;
  PozorZZZS;
end;

procedure TdlgGosti.DBEdit19KeyPress(Sender: TObject; var Key: Char);
begin
  if ModalResult=mrCancel then exit;
  PozorZZZS;
end;

procedure TdlgGosti.NAZIVKeyPress(Sender: TObject; var Key: Char);
begin
  if ModalResult=mrCancel then exit;
  PozorAjpes;
  PozorZZZS;
end;

procedure TdlgGosti.DBEdit6KeyPress(Sender: TObject; var Key: Char);
begin
  if ModalResult=mrCancel then exit;
  PozorAjpes;
  PozorZZZS;
end;

procedure TdlgGosti.DBEdit7KeyPress(Sender: TObject; var Key: Char);
begin
  if ModalResult=mrCancel then exit;
  PozorAjpes;
  PozorZZZS;
end;

procedure TdlgGosti.SPOLKeyPress(Sender: TObject; var Key: Char);
begin
  if ModalResult=mrCancel then exit;
  PozorAjpes;
  PozorZZZS;
end;

procedure TdlgGosti.DAT_ROJSTVAKeyPress(Sender: TObject; var Key: Char);
begin
  if ModalResult=mrCancel then exit;
  PozorAjpes;
  PozorZZZS;
end;

procedure TdlgGosti.DBCheckBox3Click(Sender: TObject);
begin
  if DBCheckBox3.Checked then begin
    if (dmGosti.tblGostiDATUM_DEAKTIVACIJE.AsString = '30.12.1899') OR
       (dmGosti.tblGostiDATUM_DEAKTIVACIJE.AsString = '') then
      dmGosti.tblGosti['DATUM_DEAKTIVACIJE'] := Date;
    wwDBDateTimePicker5.Enabled := true;
    DBEdit37.Enabled := true;
    GroupBox10.Color := $007575FF;
    GroupBox10.Refresh;
  end
  else begin
    dmGosti.tblGostiDATUM_DEAKTIVACIJE.AsString := '';
    dmGosti.tblGostiOPIS_DEAKTIVACIJE.AsString := '';
    wwDBDateTimePicker5.Enabled := false;
    DBEdit37.Enabled := false;
    GroupBox10.Color := clBtnFace;
    GroupBox10.Refresh;
  end;
end;

procedure TdlgGosti.DBEdit16KeyPress(Sender: TObject; var Key: Char);
begin
  if ModalResult=mrCancel then exit;
  PozorAjpes;
end;

procedure TdlgGosti.DBEdit25KeyPress(Sender: TObject; var Key: Char);
begin
  if ModalResult=mrCancel then exit;
  PozorAjpes;
end;

procedure TdlgGosti.DBEdit9KeyPress(Sender: TObject; var Key: Char);
begin
  if ModalResult=mrCancel then exit;
  PozorAjpes;
end;

procedure TdlgGosti.ID_OS_DOKKeyPress(Sender: TObject; var Key: Char);
begin
  if ModalResult=mrCancel then exit;
  PozorAjpes;
end;

procedure TdlgGosti.NAS_ULICAKeyPress(Sender: TObject; var Key: Char);
begin
  if ModalResult=mrCancel then exit;
  PozorZZZS;
end;

procedure TdlgGosti.NAS_POSTAKeyPress(Sender: TObject; var Key: Char);
begin
  if ModalResult=mrCancel then exit;
  PozorZZZS;
end;

procedure TdlgGosti.NAS_KRAJKeyPress(Sender: TObject; var Key: Char);
begin
  if ModalResult=mrCancel then exit;
  PozorZZZS;
end;
// Igor 04.12.2013 <<

procedure TdlgGosti.PartnerIDChange(Sender: TObject);
begin
  PartnerNaziv.text:='';
end;

procedure TdlgGosti.PartnerIDKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var Sif:integer;
    Naz:string;
begin
  case key of
    VK_F2 : begin
              Key:=0;
              if ListaPartnerjev(Sif,Naz) then begin
                dmGosti.tblGostiPARTNER_ID.Asinteger:=Sif;
                PartnerNaziv.text:=Naz;
              end;
            end;
  end;
end;

procedure TdlgGosti.PartnerIDExit(Sender: TObject);
var st,err:integer;
    Tekst : string;
begin

  if PartnerID.text = '' then Exit;

  val(PartnerID.text,st,err);

  if (err=0) AND (st=0) then Exit;

  if (err=0) then begin
    PartnerNaziv.text:=NazivPartnerja(st);
    if(PartnerNaziv.text='')then begin
      if Prevedi_prm then
        Tekst := 'Partner ne postoji!'
      else
        Tekst := 'Vnešena številka partnerja ne obstaja!';

      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
      ActiveControl:=PartnerID;
      PartnerID.SelectAll;
    end;
  end
  else begin
    if Prevedi_prm then
      Tekst := 'Birani znaki nisu brojke!'
    else
      Tekst := 'Vnešeni znaki niso številke!';
    MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
    ActiveControl:=PartnerID;
    PartnerID.SelectAll;
  end;
end;

procedure TdlgGosti.btnDeaktivacijaClick(Sender: TObject);
begin
  if not GroupBox10.Visible then begin
    GroupBox10.Visible := true;
    dlgGosti.Height := dlgGosti.Height + GroupBox10.Height;
  end;
  dmGosti.tblGostiDEAKTIVACIJA.AsInteger := 1;
  DBCheckBox3Click(Self);
  DBEdit37.SetFocus;
end;

procedure TdlgGosti.TIP_OS_DOKKeyPress(Sender: TObject; var Key: Char);
begin
  if ModalResult=mrCancel then exit;
  PozorAjpes;
end;

procedure TdlgGosti.wwDBComboBox3KeyPress(Sender: TObject; var Key: Char);
begin
  if ModalResult=mrCancel then exit;
  PozorAjpes;
end;

procedure TdlgGosti.LoadOpombe;
var
  OpombeParams: TOpombeParameters;
  doRefresh: Boolean;
  id: Integer;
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

      Dovoljenje_TekocaOseba := TekocaOseba;
      Pogled_FilterPoTipu := True;
      Pogled_FilterPoIzvoru := True;
      Pogled_OmogociZgoscenPogled := false;
      Pogled_ZgoscenPogledPrivzeto := true;
      Pogled_DatumVnosaDanesMinusDni := false;
//      Pogled_DatumVnosaDanesMinusDniStevilo := 730;  // To je za omejitev za danes minus število dni od vnosa opombe.
      STRM_SamoDoloceneDestinacije := NaborDestinacija_prm; //UrejanjeSamoDolocenihDestinacijSeznam_prm;
      STRM_RecepZdravParameter := Recepc_Zdrav_prm;
      STRM_TekociObrat := Globals.TekociObrat;

      PrivzetiIzvorZaDodajanje  := 6;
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
    if Assigned(dmGosti.frmOpombeGost) // Definirano v private od forme
      then doRefresh := True
      else doRefresh := False;

    // Naredimo novo instanco forme
    if doRefresh = False then dmGosti.frmOpombeGost := TfrmROpombe.Create(pnlOpombeGost);

    // Pripravimo parametre za podatke
    // Ker gre za iz veè razliènih virov uporabimo frmOpombeRezervacije.TOpombeInputIDsList objekt
    dmGosti.frmOpombeGost.TOpombeInputIDsListClear;


    id := -1;
    if (dmGosti.tblGostiGOST_ID.AsFloat > 0)
      then id := Trunc(dmGosti.tblGostiGOST_ID.AsFloat)
      else id := -1;
    if id > 0 then dmGosti.frmOpombeGost.TOpombeInputIDsListAdd(6, id, 0);  // Parametri za gosta


    // Glede na to ali forma že obstaja naredimo refresh ali novi load
    if doRefresh then begin
      OpombeParams.Pogled_ZgoscenPogledPrivzeto := dmGosti.frmOpombeGost.sbCondensedView.Down;
      dmGosti.frmOpombeGost.OsveziOpombe(OpombeParams);       // Parametri opomb
    end
    else
      dmGosti.frmOpombeGost.NaloziOpombe(OpombeParams,       // Parametri opomb
                                             pnlOpombeGost);  // Panela v katero se bo naložila opomba
//    DebugMsg('NALAGANJE OPOMB');
  end;
end;



end.
