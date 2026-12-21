unit DialogDolocila;

interface

{$INCLUDE DEF_PRM.inc}


uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, DIALOGOSNOVA, StdCtrls, DBCtrls, wwdblook, ExtCtrls, Grids, DBGrids, 
  Buttons, Mask, ComCtrls, Db, Wwdbigrd, Wwdbgrid, Wwquery, Wwdatsrc, 
  wwdbdatetimepicker, cxGraphics, cxControls, cxLookAndFeels, 
  cxLookAndFeelPainters, cxContainer, cxEdit, cxDBEdit, cxTextEdit, cxMaskEdit, 
  cxDropDownEdit, cxCalendar, FireDAC.Stan.Intf, FireDAC.Stan.Option, 
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

const
  ZNESKOVNI_POPUST = 99;
  SESTAVLJENI_POPUST = 88;
  PROSTI_POPUST = 77;
  HitraR : boolean = false;

type
  TdlgDolocila = class(TdlgOsnova)
    sqlStoritve: TFDQuery;
    dsStoritve: TDataSource;
    sqlStoritveNazivvrste: TStringField;
    sqlStoritveNazivstoritve: TStringField;
    sqlStoritveOznaka: TStringField;
    sqlStoritveCenaStor: TFloatField;
    sqlStoritveVRSTA_STORITVE: TFloatField;
    sqlStoritveSTORITEV_ID: TFloatField;
    sqlStoritveCENIK_AI: TFloatField;
    sqlStoritvePOGODBA_ID: TFloatField;
    sqlStoritveOBLIKA_STORITVE: TFloatField;
    sqlStoritveKOLICINA: TFloatField;
    sqlStoritveCENA: TFloatField;
    sqlStoritveVALUTA_ID: TFloatField;
    sqlStoritveOblika: TStringField;
    sqlStoritveKoliko: TFloatField;
    sqlStoritveMark: TStringField;
    sqlStoritvePLACNIK: TStringField;
    sqlStoritvePlacnik_ZDR: TStringField;
    sqlStoritveOBRAT_ID: TFloatField;
    sqlCeniki: TFDQuery;
    sqlCenikiNAZIV: TStringField;
    sqlCenikiCENIK_ID: TFloatField;
    sqlStoritveCenik: TStringField;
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
    grdSubGost: TwwDBGrid;
    pnlOpomba: TPanel;
    Memo3: TMemo;
    Panel13: TPanel;
    Panel4: TPanel;
    gbSobe: TGroupBox;
    btnNovaSoba: TSpeedButton;
    btnBrisanjeSobe: TSpeedButton;
    btnSpreminjanje: TSpeedButton;
    Label19: TLabel;
    Label20: TLabel;
    SumSob: TLabel;
    SumOseb: TLabel;
    Label21: TLabel;
    btnVseSobe: TSpeedButton;
    btnBrisiVse: TSpeedButton;
    DBGrid1: TwwDBGrid;
    gbStoritve: TGroupBox;
    btnNovaStoritev: TSpeedButton;
    btnBrisanjeStoritve: TSpeedButton;
    Label22: TLabel;
    VredRez: TLabel;
    DBGrid2: TDBGrid;
    Panel5: TPanel;
    gbOP: TGroupBox;
    Panel1: TPanel;
    Label17: TLabel;
    Obdobje: TLabel;
    Label18: TLabel;
    Label1: TLabel;
    Label2: TLabel;
    Label4: TLabel;
    btnGost: TSpeedButton;
    btnPartner: TSpeedButton;
    btnVsebGost: TSpeedButton;
    Label24: TLabel;
    btnDrzava: TSpeedButton;
    Label14: TLabel;
    Label27: TLabel;
    Label28: TLabel;
    SpeedButton3: TSpeedButton;
    rgSpol: TDBRadioGroup;
    cbObrat: TComboBox;
    edObdobjeOd: TDBEdit;
    edDni: TEdit;
    edObdobjeDo: TDBEdit;
    edPartner: TDBEdit;
    edNazivPartnerja: TEdit;
    edNazivGosta: TDBEdit;
    edGost: TDBEdit;
    edDrzava: TDBEdit;
    edNazivDrzava: TEdit;
    cbVrstaC: TwwDBLookupCombo;
    wwDBDateTimePicker1: TwwDBDateTimePicker;
    wwDBDateTimePicker2: TwwDBDateTimePicker;
    wwDBDateTimePicker3: TwwDBDateTimePicker;
    Panel2: TPanel;
    Label25: TLabel;
    btnProdKanal: TSpeedButton;
    edProdKanal: TDBEdit;
    edNazivProdKanal: TEdit;
    Panel3: TPanel;
    Label5: TLabel;
    btnTipProst: TSpeedButton;
    Label3: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label23: TLabel;
    edOseb: TDBEdit;
    DBRadioGroup1: TDBRadioGroup;
    edTipProstora: TDBEdit;
    edSteviloSob: TDBEdit;
    editOseb: TEdit;
    edOtrok: TDBEdit;
    pnlOtroci: TPanel;
    Label29: TLabel;
    Label30: TLabel;
    Label31: TLabel;
    Label32: TLabel;
    Label33: TLabel;
    edOtrok_1: TDBEdit;
    edOtrok_2: TDBEdit;
    edPopId_2: TDBEdit;
    edPopP_1: TDBEdit;
    edPopP_2: TDBEdit;
    edOtrok_3: TDBEdit;
    edPopId_3: TDBEdit;
    edPopP_3: TDBEdit;
    gbOpombe: TGroupBox;
    Memo1: TMemo;
    GroupBox2: TGroupBox;
    Memo2: TMemo;
    GroupBox1: TGroupBox;
    edPopId_1: TDBEdit;
    edNazivPop_1: TEdit;
    edNazivPop_2: TEdit;
    edNazivPop_3: TEdit;
    Panel6: TPanel;
    Label8: TLabel;
    cbPrvaStoritev: TComboBox;
    Label9: TLabel;
    cbZadnjaStoritev: TComboBox;
    cbObroki: TComboBox;
    Label26: TLabel;
    cbStatGost: TDBLookupComboBox;
    cbDieta: TCheckBox;
    edOseba: TDBEdit;
    edNazivOseba: TEdit;
    cbFlambe: TCheckBox;
    Label34: TLabel;
    SpeedButton1: TSpeedButton;
    Memo4: TMemo;
    sqlSubGostCRM: TStringField;
    Panel9: TPanel;
    lbl_R: TLabel;
    lbl_R_vr: TLabel;
    lbl_K: TLabel;
    lbl_K_vr: TLabel;
    SpeedButton5: TSpeedButton;
    sqlStoritveNacObrStor: TStringField;
    sqlStoritveNAC_OBR_STORITEV: TFloatField;
    pnlVP: TPanel;
    DBRadioGroup2: TDBRadioGroup;
    Label11: TLabel;
    Panel7: TPanel;
    Label10: TLabel;
    edTipGosta: TDBEdit;
    edNazivTipaGosta: TEdit;
    btnTipG: TSpeedButton;
    Label16: TLabel;
    edTipProgram: TDBEdit;
    edNazivTipaProg: TEdit;
    btnTipP: TSpeedButton;
    pnlTel: TPanel;
    Label12: TLabel;
    dbTel: TDBEdit;
    Label13: TLabel;
    DBEdit1: TDBEdit;
    Label15: TLabel;
    DBEdit3: TDBEdit;
    pnlStatus: TPanel;
    Label35: TLabel;
    cbStatus: TComboBox;
    lblOpcija: TLabel;
    edOpcija: TDBEdit;
    btnSpreminjanjeStoritve: TSpeedButton;
    sqlStoritveAG_POPUST_ODS: TFloatField;
    sqlSubGostPARTNER_ID: TFloatField;
    edNazivTipaProstora: TEdit;
    pnlPromoK: TPanel;
    Label36: TLabel;
    DBEdit2: TDBEdit;
    DBEdit4: TDBEdit;
    DBEdit5: TDBEdit;
    DBEdit6: TDBEdit;
    cxDBDateEdit1: TcxDBDateEdit;
    Label37: TLabel;
    cxDBDateEdit2: TcxDBDateEdit;
    cxDBDateEdit3: TcxDBDateEdit;
    procedure cbPrvaStoritevChange(Sender: TObject);
    procedure cbZadnjaStoritevChange(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure edTipGostaKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edTipProstoraKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edPartnerKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edNazivGostaKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnSpreminjanjeClick(Sender: TObject);
    procedure btnNovaSobaClick(Sender: TObject);
    procedure btnBrisanjeSobeClick(Sender: TObject);
    procedure btnNovaStoritevClick(Sender: TObject);
    procedure btnBrisanjeStoritveClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGrid2KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGrid1ColEnter(Sender: TObject);
    procedure btnGostClick(Sender: TObject);
    procedure edObdobjeDoExit(Sender: TObject);
    procedure edSteviloSobExit(Sender: TObject);
    procedure edNazivGostaExit(Sender: TObject);
    procedure edTipGostaExit(Sender: TObject);
    procedure edTipProstoraExit(Sender: TObject);
    procedure edOsebExit(Sender: TObject);
    procedure edPartnerExit(Sender: TObject);
    procedure btnPartnerClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure edGostExit(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure sqlStoritveCalcFields(DataSet: TDataSet);
    procedure edTipProgramExit(Sender: TObject);
    procedure edTipProgramKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormCreate(Sender: TObject);
    procedure edObdobjeOdExit(Sender: TObject);
    procedure cbObratChange(Sender: TObject);
    procedure edDniChange(Sender: TObject);
    procedure btnDrzavaClick(Sender: TObject);
    procedure edDrzavaExit(Sender: TObject);
    procedure edDrzavaKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cbObrokiChange(Sender: TObject);
    procedure btnTipGClick(Sender: TObject);
    procedure btnTipPClick(Sender: TObject);
    procedure btnTipProstClick(Sender: TObject);
    procedure cbDietaClick(Sender: TObject);
    procedure cbFlambeClick(Sender: TObject);
    procedure btnVsebGostClick(Sender: TObject);
    procedure DBGrid2Enter(Sender: TObject);
    procedure DBGrid1Enter(Sender: TObject);
    procedure edOtrokExit(Sender: TObject);
    procedure editOsebExit(Sender: TObject);
    procedure DBRadioGroup1Exit(Sender: TObject);
    procedure DBRadioGroup1Enter(Sender: TObject);
    procedure edProdKanalExit(Sender: TObject);
    procedure edProdKanalKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnProdKanalClick(Sender: TObject);
    procedure Memo1Change(Sender: TObject);
    function Dodajanje:Boolean;
    function Spreminjanje:Boolean;
    procedure DBGrid1CalcCellColors(Sender: TObject; Field: TField;
      State: TGridDrawState; Highlight: Boolean; AFont: TFont;
      ABrush: TBrush);
    procedure btnVseSobeClick(Sender: TObject);
    procedure cbVrstaCChange(Sender: TObject);
    procedure cbVrstaCExit(Sender: TObject);
    procedure edNazivGostaEnter(Sender: TObject);
    procedure edNazivGostaChange(Sender: TObject);
    procedure grdSubGostExit(Sender: TObject);
    procedure grdSubGostKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure Memo2Change(Sender: TObject);
    procedure Memo1Exit(Sender: TObject);
    procedure Memo1Enter(Sender: TObject);
    procedure PrikaziZasedenostSob;
    procedure cbObratExit(Sender: TObject);
    procedure edDniExit(Sender: TObject);
    procedure btnBrisiVseClick(Sender: TObject);
    procedure edOsebaKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edOsebaExit(Sender: TObject);
    procedure SpeedButton3Click(Sender: TObject);
    procedure Memo3Exit(Sender: TObject);
    procedure Memo3Enter(Sender: TObject);
    procedure edOtrok_1Exit(Sender: TObject);
    procedure edOtrok_2Exit(Sender: TObject);
    procedure edOtrok_3Exit(Sender: TObject);
    procedure edPopId_1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edPopId_2KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edPopId_3KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edPopId_1Exit(Sender: TObject);
    procedure edPopId_2Exit(Sender: TObject);
    procedure edPopId_3Exit(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure Memo4Change(Sender: TObject);
    procedure grdSubGostCalcCellColors(Sender: TObject; Field: TField;
      State: TGridDrawState; Highlight: Boolean; AFont: TFont;
      ABrush: TBrush);
    procedure SpeedButton5Click(Sender: TObject);
    procedure DBRadioGroup2Change(Sender: TObject);
    procedure edOpcijaChange(Sender: TObject);
    procedure edOpcijaExit(Sender: TObject);
    procedure cbStatusChange(Sender: TObject);
    procedure cbStatusExit(Sender: TObject);
    procedure btnSpreminjanjeStoritveClick(Sender: TObject);
    procedure DBEdit3Exit(Sender: TObject);
    procedure DBEdit4Exit(Sender: TObject);
    procedure DBEdit5Exit(Sender: TObject);
    procedure DBEdit6Exit(Sender: TObject);
    procedure cxDBDateEdit1PropertiesEditValueChanged(Sender: TObject);
    procedure cxDBDateEdit2PropertiesEditValueChanged(Sender: TObject);
    procedure cxDBDateEdit3PropertiesEditValueChanged(Sender: TObject);
  private
    { Private declarations }
//    PrvotnoDolocilo : Integer;
    FIzvajamoDropDown, Init : Boolean;
    FPreskociPreverjanjeGosta, TestGost : Boolean;
    FStatRez : String;
    SaveZased : string;
    procedure PoazurirajGumbeSob;
    procedure PoazurirajGrid;
    procedure PoazurirajCancel;
    procedure PoazurirajEnableNazivaGosta;
    procedure ZascitiPanelo(Zasciti:Boolean);override;
    procedure PodajSkupajSob_Oseb(Pozor : boolean);
    procedure PrikaziVrednostRez;
    function KontrolirajSkupajSob_OK(var K_S : integer) : boolean;
    procedure PodajTG_TP_PK;
    procedure KontrolaDvojneRezervacije;
    procedure PrikaziCRM_HOTEL(prikazi:boolean);
    procedure PostaviObrokeInFlambe(CenikAI : Integer);
    procedure PrevetiInPostaviCenik_TG_TP_PK(CenikAI : Integer);
    procedure PodatkiGostaIzSifranta;
    procedure OdbelajZneskovno_1(Proc : double);
    procedure OdbelajZneskovno_2(Proc : double);
    procedure OdbelajZneskovno_3(Proc : double);
    procedure OsveziInPreracunajPopuste(ID : integer);
    { zasciti vnos v vsa polja dialoga }
  public
    { Public declarations }
    procedure PoazurirajGumbeStoritev;
    function HitraRezervacija:Boolean;
    { hitra rezervacija preko dolocil }
  end;

var
  dlgDolocila: TdlgDolocila;

implementation

uses
  DataDolocila, {$IFDEF Rec_plahta}
  FormZasedenostSobe, {$ENDIF}
  UnitListeREC, UnitKonvertSQL, UnitPrevod, StrFunc, DialogRezerv_obroki, 
  DataKronologija, FormOpombeCrmGost, DialogGosti, Globals, DialogRezervacije;

{$R *.DFM}


function TdlgDolocila.Dodajanje:Boolean;
begin
  TestGost := false;
  Result := IzvediOperacijo(voDodajanje);

  if Result AND (dmGlaveRezervacij.JeKongres) AND (not dmDolocila.JeRazbij) then
    dmDolocila.PopraviKontingent;
end;

function TdlgDolocila.Spreminjanje:Boolean;

begin
  TestGost := false;
  dmDolocila.PrvoSteviloSob  := dmDolocila.tblDolocilaKOLIKO_SOB.AsInteger;
  dmDolocila.PrvoSteviloOseb := dmDolocila.tblDolocilaKOLIKO_OSEB.AsInteger;

  Result := IzvediOperacijo(voSpreminjanje);

  if Result AND (dmGlaveRezervacij.JeKongres) AND (not dmDolocila.JeRazbij) then
    dmDolocila.PopraviKontingent;
end;


procedure TdlgDolocila.cbPrvaStoritevChange(Sender: TObject);
begin
  if dmDolocila.tblDolocila.State=dsBrowse then
    dmDolocila.tblDolocila.Edit;

  with dmDolocila,cbPrvaStoritev do begin
    {tblDolocila['TIP_OBROK_P'] := Items[ItemIndex];}
    tblDolocila['TIP_OBROK_P'] := CrkeStoritve[ItemIndex+1];

   tblDolocila['OBROKI'] := DolociObrokeGledeNa(tblDolocilaTIP_OBROK_P.AsString,tblDolocilaTIP_OBROK_O.AsString);
   cbObroki.ItemIndex := IndeksOdObrokov(tblDolocilaOBROKI.AsString);
  end;
end;

procedure TdlgDolocila.cbZadnjaStoritevChange(Sender: TObject);
begin
  if dmDolocila.tblDolocila.State=dsBrowse then
    dmDolocila.tblDolocila.Edit;

  with dmDolocila,cbZadnjaStoritev do begin
    {tblDolocila['TIP_OBROK_O'] := Items[ItemIndex];}
    tblDolocila['TIP_OBROK_O'] := CrkeStoritve[ItemIndex+1];


   tblDolocila['OBROKI'] := DolociObrokeGledeNa(tblDolocilaTIP_OBROK_P.AsString,tblDolocilaTIP_OBROK_O.AsString);
   cbObroki.ItemIndex := IndeksOdObrokov(tblDolocilaOBROKI.AsString);
  end;
end;

procedure TdlgDolocila.cbObrokiChange(Sender: TObject);
begin
  if dmDolocila.tblDolocila.State=dsBrowse then
    dmDolocila.tblDolocila.Edit;

  with dmDolocila,cbZadnjaStoritev do
    tblDolocila['OBROKI'] := ObrokiOdIndeksa(cbObroki.ItemIndex);
end;

procedure TdlgDolocila.FormShow(Sender: TObject);
var
  I,Rez,Dol : Integer;
  StDni,C : Integer;
  StDniStr : String;
  jezik,valuta : Integer;
  NacObrac,vrstacenik:integer;
  procent : double;
begin
  pnlOpomba.Visible := false;
  SpeedButton3.Visible := dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger <> 0;
  Panel9.Visible := false;
  grdSubGost.Visible := false;

  if edOtrok.Visible OR RezOtrokPopust_prm then
    Label7.Caption := PrevedenTekst('Število odraslih');

  if (Recepcija_prm='PALACE') OR (Recepcija_prm='HIT') then
    GroupBox1.Caption := PrevedenTekst(' Opombe - wellness')
  else if (Recepcija_prm='BLED_GHT') then
    GroupBox1.Caption := PrevedenTekst(' Opombe - gostinstvo');

  btnCancel.Enabled := True;
  cbObrat.Enabled := True;{(dmGlaveRezervacij.tblGlaveRezervacij['STATUS'] ='Z') AND   !!!!}
                     {(dmDolocila.tblDolocila.State = dsInsert);}
  cbObrat.ItemIndex := PozicijaObrata(dmDolocila.tblDolocilaOBRAT_ID.AsInteger);

  Rez := dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger;
  Dol := dmDolocila.tblDolocilaDOLOCILO_ID.AsInteger;
// Igor 28.05.2013 >>
  FStatRez := dmDolocila.tblDolocilaSTATUS_D.AsString;
  with dmDolocila,cbStatus do begin
    I := Pos(tblDolocilaSTATUS_D.AsString,CrkeStatusa);
    if I=0 then I := 1;
    ItemIndex := I-1;
  end;
// Igor 28.05.2013 <<

  PoazurirajEnableNazivaGosta;

  PrikaziCRM_HOTEL(false);

  if dmDolocila.tblDolocilaPOGODBA_ID.AsInteger <> 0 then begin
    dmSQL.Query('select STATUS from POGODBA where POGODBA_ID='+IntToStr(dmDolocila.tblDolocilaPOGODBA_ID.AsInteger), 'dbRecepc');
    if not dmSQL.Prazno then
      dmGlaveRezervacij.JeKongres := JePosebnaPogodba(dmSQL.SQL.FieldByName('STATUS').AsString)
    else
      dmGlaveRezervacij.JeKongres := false;
  end
  else
    dmGlaveRezervacij.JeKongres := false;

  cbVrstaC.Visible := false;
  cbVrstaC.Enabled := false;
  Label27.Enabled := false;
  rgSpol.Width := 183;

// Igor 19.12.2013 >>
  if FALSE{CenikTG_TP_PK_prm} then begin
// Igor 19.12.2013 <<
    if (dmDolocila.tblDolocilaPOGODBA_ID.AsInteger = 0) OR
       (dmDolocila.tblDolocilaPOGODBA_ID.AsInteger >= MAX_POG_CENIK) then begin
      cbVrstaC.Visible := true;
      cbVrstaC.Enabled := true;
      Label27.Enabled := true;
      rgSpol.Width := 120;
      Init := true;
      sqlCeniki.Close;
      {sqlCeniki.SQL.Text := KonvertSQL.Prevedi_SQL(
                            'select NAZIV,CENIK_ID from VRSTA_CENIKA '+
                            ' where VRSTA<2 '+
                            '   and REC_ZDR='+IntToStr(1)+
                            ' union '+
                            'select RPad(To_char(POGODBA_ID),30) as NAZIV, POGODBA_ID as CENIK_ID '+
                             ' from REZERV_DOLOCILA '+
                            ' where REZERVACIJA_ID='+IntToStr(dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger)+
                            ' order by NAZIV ');}
      {sqlCeniki.SQL.Text := 'select NAZIV,CENIK_ID from VRSTA_CENIKA '+
                            ' where VRSTA<2 '+
                            '   and REC_ZDR='+IntToStr(1)+
                            ' order by NAZIV ';}
      sqlCeniki.paramByName('MaxPogCen').AsInteger:=MAX_POG_CENIK;
      sqlCeniki.paramByName('Obrat').AsInteger:=dmDolocila.tblDolocilaOBRAT_ID.AsInteger;
      sqlCeniki.paramByName('DatOd').AsDateTime:=dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime;
      sqlCeniki.paramByName('DatDo').AsDateTime:=dmDolocila.tblDolocilaDATUM_KON.AsDateTime;
      sqlCeniki.Open;

      if dmDolocila.tblDolocila.State=dsInsert then
        sqlCeniki.Locate('CENIK_ID',IND_CENIK,[])
      else
        sqlCeniki.Locate('CENIK_ID',dmDolocila.tblDolocilaPOGODBA_ID.AsInteger,[]);
      Init := false;
      cbVrstaC.LookupValue :=  sqlCenikiNAZIV.AsString;
      PodajTG_TP_PK;
    end;
  end;

  { povezemo M-S }
  with dmSobeRezervacije do
    begin
      sqlSobeRezervacije.Params[0].AsInteger := Rez;
      sqlSobeRezervacije.Params[1].AsInteger := Dol;
      sqlSobeRezervacije.Open;
    end;
  sqlStoritve.Params[0].AsInteger := Rez;
  sqlStoritve.Params[1].AsInteger := Dol;
  sqlStoritve.Open;
  PoazurirajGrid;

  edNazivDrzava.Text := NazivDrzave(dmDolocila.tblDolocilaDRZAVA_ID.AsInteger,jezik,valuta);
  edNazivTipaGosta.Text := NazivTipaGosta(dmDolocila.tblDolocilaTIP_GOST_ID.AsInteger, NacObrac,vrstacenik);
  edNazivTipaProg.Text := NazivTipaPrograma(dmDolocila.tblDolocilaTIP_PROGRAM_ID.AsInteger,vrstacenik);
  edNazivProdKanal.Text := NazivProdKanal(dmDolocila.tblDolocilaTIP_PK_ID.AsInteger);
  edNazivTipaProstora.Text := NazivTipaProstora(dmDolocila.tblDolocilaOBRAT_ID.AsInteger,
                                                dmDolocila.tblDolocilaVRSTA_PROSTORA.AsInteger,dmDolocila.tblDolocilaTIP_PROSTORA.AsInteger);
  if edNazivOseba.Visible AND (dmDolocila.tblDolocilaOSEBA_ID_STAT.AsInteger>0) then
    edNazivOseba.Text := NazivOsebja(dmDolocila.tblDolocilaOSEBA_ID_STAT.AsInteger)
  else
    edNazivOseba.Text := '';

  edNazivPop_1.Text := '';
  edNazivPop_2.Text := '';
  edNazivPop_3.Text := '';
  with dmDolocila do
    if RezOtrokPopust_prm then begin
      if tblDolocilaPOPUST_ID.AsInteger <> 0 then
        edNazivPop_1.Text := NazivPopusta(tblDolocilaOBRAT_ID.AsInteger,tblDolocilaPOPUST_ID.AsInteger, procent);
      if tblDolocilaPOPUST_ID_1.AsInteger <> 0 then
        edNazivPop_2.Text := NazivPopusta(tblDolocilaOBRAT_ID.AsInteger,tblDolocilaPOPUST_ID_1.AsInteger, procent);
      if tblDolocilaPOPUST_ID_2.AsInteger <> 0 then
        edNazivPop_3.Text := NazivPopusta(tblDolocilaOBRAT_ID.AsInteger,tblDolocilaPOPUST_ID_2.AsInteger, procent);

      edPopId_1.Enabled := tblDolocilaKOLIKO_OTROK.AsInteger <> 0;
      edPopId_2.Enabled := tblDolocilaKOLIKO_OTROK_1.AsInteger <> 0;
      edPopId_3.Enabled := tblDolocilaKOLIKO_OTROK_2.AsInteger <> 0;

      DBEdit4.Visible := tblDolocilaPOPUST_ZNES.AsFloat <> 0;
      DBEdit4.Enabled := tblDolocilaPOPUST_ZNES.AsFloat <> 0;
      DBEdit5.Visible := tblDolocilaPOPUST_ZNES_1.AsFloat <> 0;
      DBEdit5.Enabled := tblDolocilaPOPUST_ZNES_1.AsFloat <> 0;
      DBEdit6.Visible := tblDolocilaPOPUST_ZNES_2.AsFloat <> 0;
      DBEdit6.Enabled := tblDolocilaPOPUST_ZNES_2.AsFloat <> 0;

    end;


  with dmDolocila,cbPrvaStoritev do
    begin
      Caption := PrevedenTekst('Doloèilo ')+IntToStr(Rez)+'-'+IntToStr(Dol);
      I := Pos(tblDolocilaTIP_OBROK_P.AsString,CrkeStoritve);
      if I=0 then I := 1;
      ItemIndex := I-1;
    end;
  with dmDolocila,cbZadnjaStoritev do
    begin
      I := Pos(tblDolocilaTIP_OBROK_O.AsString,CrkeStoritve);
      if I=0 then I := 1;
      ItemIndex := I-1;
      if VarIsNull(tblDolocila['PARTNER_ID']) then
        edNazivPartnerja.Clear
      else
        edNazivPartnerja.Text := NazivPartnerja(tblDolocilaPARTNER_ID.AsInteger);
    end;

  with dmDolocila do
    cbObroki.ItemIndex := IndeksOdObrokov(tblDolocilaOBROKI.AsString);


  if gbOP.Enabled then
    ActiveControl := edObdobjeOd;

  dmGlaveRezervacij.JeNapotnica := dmGlaveRezervacij.tblGlaveRezervacij['STATUS'] = 'Z';
  if (dmDolocila.tblDolocila.State=dsInsert) AND
     (dmGlaveRezervacij.tblGlaveRezervacij['STATUS'] ='Z') then begin

    StDniStr := Trim(dmGlaveRezervacij.tblGlaveRezervacijSTEVILO_DNI.AsString);

    if Length(StDniStr) > 0 then begin
      I := Pos('+',StDniStr);
      if I>0 then
        StDniStr := Trim(Copy(StDniStr,1,I-1));

      Val(StDniStr,StDni,C);
      if C=0 then
        edDni.Text := IntToStr(StDni);
        {dmDolocila.tblDolocila['DATUM_KON'] := dmDolocila.tblDolocila['DATUM_ZAC'] + StDni;}
    end;
  end
  else begin
    try
      StDni := dmDolocila.tblDolocila['DATUM_KON'] - dmDolocila.tblDolocila['DATUM_ZAC'];
    except
      StDni := 1;
    end;
    edDni.Text := IntToStr(StDni);
  end;

  editOseb.Text := IntToStr(dmDolocila.tblDolocilaKOLIKO_OSEB.AsInteger -
                            dmDolocila.tblDolocilaKOLIKO_OTROK.AsInteger -
                            dmDolocila.tblDolocilaKOLIKO_OTROK_1.AsInteger -
                            dmDolocila.tblDolocilaKOLIKO_OTROK_2.AsInteger);

  cbDieta.Checked := dmDolocila.tblDolocilaDIETA.AsInteger=1;
  cbFlambe.Checked := dmDolocila.tblDolocilaFLAMBE.AsInteger=1;

  if (not dmDolocila.OpombaJePolna) AND
     (not (dmDolocila.JeKopija AND (dmDolocila.tblDolocila.State = dsInsert))) then begin
    Memo1.Text := dmDolocila.tblDolocilaOPOMBA.AsString;
    Memo1.Text := TrimRight(Memo1.Text + dmDolocila.tblDol_OpombeOPOMBA2.AsString);

    Memo2.Text := TrimRight(dmDolocila.tblDol_OpombeOPOMBA_G.AsString);

    Memo4.Text := dmDolocila.tblDolocilaOPOMBA_Z.AsString;
    Memo4.Text := TrimRight(Memo4.Text + dmDolocila.tblDol_OpombeOPOMBA_Z2.AsString);
  end;
  dmDolocila.OpombaJePolna := false;

{  Memo1.Text := dmDolocila.tblDolocilaOPOMBA.AsString;
  Memo1.Text := Memo1.Text + dmDolocila.tblDolocilaOPOMBA2.AsString;

  Memo2.Text := dmDolocila.tblDolocilaOPOMBA_G.AsString;}


  PodajSkupajSob_Oseb(false);
  PrikaziVrednostRez;

  if (dmDolocila.tblDolocila.State<>dsInsert) then
    PrikaziZasedenostSob;

  DBRadioGroup2.ReadOnly := dmDolocila.tblDolocila.State<>dsInsert;
end;

procedure TdlgDolocila.FormActivate(Sender: TObject);
begin
  if (dmDolocila.tblDolocila.State=dsInsert) AND (dmGlaveRezervacij.SifraGosta<>0) then begin
    if SAVA_Tocka_prm then
      PrikaziCRM_HOTEL(false)
    else
      PrikaziCRM_HOTEL(true);
  end;
end;


procedure TdlgDolocila.PodajTG_TP_PK;
var
  NacObrac,vrstacenik:integer;
  t_g,t_p,p_k : integer;
begin
  if (dmDolocila.tblDolocila.State=dsInsert) then begin
    dmSQL.Query('select TIP_GOST_ID, TIP_PROGRAM_ID, TIP_PK_ID '+
                   ' from VRSTA_CENIKA where CENIK_ID='+IntToStr(dmDolocila.tblDolocilaPOGODBA_ID.AsInteger), 'dbRecepc');
    if not dmSQL.Prazno then begin
      t_g:= dmSQL.SQL.FieldByName('TIP_GOST_ID').AsInteger;
      t_p:= dmSQL.SQL.FieldByName('TIP_PROGRAM_ID').AsInteger;
      p_k:= dmSQL.SQL.FieldByName('TIP_PK_ID').AsInteger;

      if t_g <> 0 then begin
        dmDolocila.tblDolocilaTIP_GOST_ID.AsInteger := t_g;
        edNazivTipaGosta.Text := NazivTipaGosta(dmDolocila.tblDolocilaTIP_GOST_ID.AsInteger, NacObrac,vrstacenik);
      end;

      if t_p <> 0 then begin
        dmDolocila.tblDolocilaTIP_PROGRAM_ID.AsInteger := t_p;
        edNazivTipaProg.Text := NazivTipaPrograma(dmDolocila.tblDolocilaTIP_PROGRAM_ID.AsInteger,vrstacenik);
      end;

      if p_k <> 0 then begin
        dmDolocila.tblDolocilaTIP_PK_ID.AsInteger := p_k;
        edNazivProdKanal.Text := NazivProdKanal(dmDolocila.tblDolocilaTIP_PK_ID.AsInteger);
      end;
    end;
  end;
end;


procedure TdlgDolocila.PrikaziZasedenostSob;
begin
{$IFDEF Rec_plahta}
  try
    if frmZasedenostSobe.Visible then begin

      frmZasedenostSobe.OsveziPodatkeInPrikaz(dmDolocila.tblDolocilaOBRAT_ID.AsInteger,
                                              dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime,
                                              dmDolocila.tblDolocilaDATUM_KON.AsDateTime);
      frmZasedenostSobe.Refresh;
    end;
  except
  end;


(*
  try
    if dlgPlahta.Visible {.Active} then begin
      if frmZasedenostSobe.Visible then
        frmZasedenostSobe.Close;

      frmZasedenostSobe.Show;
      frmZasedenostSobe.FormStyle := fsStayOnTop;

      frmZasedenostSobe.edDatumOd.Date := dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime;
      frmZasedenostSobe.edDatumDo.Date := dmDolocila.tblDolocilaDATUM_KON.AsDateTime;
      frmZasedenostSobe.PostaviPodatkeInPregled;

      dlgDolocila.Activate;
    end;
  except
  end;  *)

{$ENDIF}
end;

procedure TdlgDolocila.cbDietaClick(Sender: TObject);
begin
  dmDolocila.tblDolocilaDIETA.AsInteger := Ord(cbDieta.Checked);
end;

procedure TdlgDolocila.cbFlambeClick(Sender: TObject);
begin
  dmDolocila.tblDolocilaFLAMBE.AsInteger := Ord(cbFlambe.Checked);
end;

procedure TdlgDolocila.PrikaziVrednostRez;
var
  V : integer;
begin
  VredRez.Caption := FormatFloat('###,###,##0.00',
                                 dmDolocila.PodajVrednostRezervacije(dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger,
                                                                     dmDolocila.tblDolocilaDOLOCILO_ID.AsInteger, 0,0,0, V, -1));

end;

procedure TdlgDolocila.PodajSkupajSob_Oseb(Pozor : boolean);
var
  S,O : integer;
begin
  S := 0;
  O := 0;

  try
    dmSQL.Query('SELECT COUNT(PROSTOR_ID) as Sob, SUM(KOLIKO_OSEB) as Oseb ' +
                  'FROM REZERV_PROSTORI '+
                 'WHERE REZERVACIJA_ID = '+IntToStr(dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger) +
                  ' and DOLOCILO_ID = '+IntToStr(dmDolocila.tblDolocilaDOLOCILO_ID.AsInteger),'dbRecepc');
    if not dmSQL.Prazno then begin
      S := dmSQL.SQL.FieldByName('Sob').AsInteger;
      O := dmSQL.SQL.FieldByName('Oseb').AsInteger;
    end;
  except
  end;

  SumSob.Caption := IntToStr(S);
  SumOseb.Caption := IntToStr(O);

  if dmDolocila.tblDolocilaKOLIKO_SOB.AsInteger > S then
    SumSob.Color := clLime
  else
    SumSob.Color := clRed;

  if dmDolocila.tblDolocilaKOLIKO_OSEB.AsInteger > O then
    SumOseb.Color := clLime
  else
    SumOseb.Color := clRed;

  if Pozor AND (dmDolocila.tblDolocilaKOLIKO_SOB.AsInteger < S) then begin
    if Prevedi_prm then
      SplosnaNapaka('Sve fiksno rezervisane sobe su stavljene !')
    else
      SplosnaNapaka('Prekoraèeno je število fizièno rezerviranih sob !');
  end;
end;

function TdlgDolocila.KontrolirajSkupajSob_OK(var K_S : integer) : boolean;
var
  S,O : integer;
begin
  S := 0;
  O := 0;

  try
    dmSQL.Query('SELECT COUNT(PROSTOR_ID) as Sob, SUM(KOLIKO_OSEB) as Oseb ' +
                  'FROM REZERV_PROSTORI '+
                 'WHERE REZERVACIJA_ID = '+IntToStr(dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger) +
                  ' and DOLOCILO_ID = '+IntToStr(dmDolocila.tblDolocilaDOLOCILO_ID.AsInteger),'dbRecepc');
    if not dmSQL.Prazno then begin
      S := dmSQL.SQL.FieldByName('Sob').AsInteger;
      O := dmSQL.SQL.FieldByName('Oseb').AsInteger;
    end;
  except
  end;

  K_S := S;
  Result := true;

  if (dmDolocila.tblDolocilaKOLIKO_SOB.AsInteger <= S) then begin
    if (Recepcija_prm='PALACE') OR (Recepcija_prm='HIT') OR (Recepcija_prm='BLED_GHT') then begin
      MessageDlg(PrevedenTekst('Vse fizièno rezervirane sobe so podane! Nadaljevanje ni možno!'),mtError,[mbOk],0);
      Result := false;
    end
    else begin
      if Prevedi_prm then
        Result := MessageDlg(PrevedenTekst('Sve fiksno rezervisane sobe su stavljene! Nastavim ?'),mtConfirmation, [mbYes, mbNo], 0) = mrYes
      else
        Result := MessageDlg(PrevedenTekst('Vse fizièno rezervirane sobe so podane! Nadaljujem ?'),mtConfirmation, [mbYes, mbNo], 0) = mrYes;
    end;
  end;
end;


procedure TdlgDolocila.btnNovaSobaClick(Sender: TObject);
var
  Prostor,KolS, i : Integer;
  Napaka, Prosto_L : LongInt;
  Multi : boolean;
  Tekst : string;

  function SobaJeNeuporabne : boolean;
  begin
    Result := false;

    try
      with dmDolocila do
        dmSQL.Query('select PROSTOR_ID from PROSTOR ' +
                     'where PROSTOR_ID = '+IntToStr(Prostor) +
                      ' and OBRAT_ID = '+IntToStr(tblDolocilaOBRAT_ID.AsInteger) +
                      ' and STATUS_N = 3 '+
                      ' and DAT_NEUPORAB_OD < '+FormatSQLDate(tblDolocilaDATUM_KON.AsDateTime) +
                      ' and DAT_NEUPORAB_DO > '+FormatSQLDate(tblDolocilaDATUM_ZAC.AsDateTime),'dbRecepc');

      Result := (not dmSQL.Prazno) AND
                (dmSQL.SQL.FieldByName('PROSTOR_ID').AsInteger = Prostor);

    except
    end;
  end;

  procedure ZapisiSobo(edit : boolean);
  begin
    with dmSobeRezervacije,dmDolocila,frmIzbiraProstora do begin
      if SobaJeZeIzbrana(tblDolocilaREZERVACIJA_ID.AsInteger,
                         tblDolocilaDOLOCILO_ID.AsInteger,
                         Prostor) then begin
        if Prevedi_prm then
          SplosnaNapaka('Soba je veè odabrana !')
        else
          SplosnaNapaka('Ta soba je že izbrana !');
      end
      else if SobaJeNeuporabne then begin
        if Prevedi_prm then
          Tekst := PrevedenTekst('Soba ')+IntToStr(Prostor)+PrevedenTekst(' je u odabranom razdoblju neupotrebljiva!')
        else
          Tekst := PrevedenTekst('Soba ')+IntToStr(Prostor)+PrevedenTekst(' je v izbranem obdobju neuporabna!');

        Application.MessageBox(PChar(Tekst), PChar(PrevedenTekst('Napaka')),
                                MB_ICONHAND+MB_OK);
      end
      else if (tblDolocilaVRSTA_PROSTORA.AsInteger = 0) AND
              (not Invert_Prosto(tblDolocilaOBRAT_ID.AsInteger,
                                tblDolocilaVRSTA_PROSTORA.AsInteger,
                                tblDolocilaTIP_PROSTORA.AsInteger,
                                Prostor, { stevilka sobe }
                                tblDolocilaDATUM_ZAC.AsDateTime,
                                tblDolocilaDATUM_KON.AsDateTime,
                                1, { operacija zasedanja }
                                1, { koliko oseb - probamo samo za eno }
                                DolociM_Z,
                                Napaka, Prosto_L)) then begin
        if Prevedi_prm then
          Tekst := PrevedenTekst('Sobe ')+IntToStr(Prostor)+PrevedenTekst(' nije moguèe rezervisati !')
        else
          Tekst := PrevedenTekst('Sobe ')+IntToStr(Prostor)+PrevedenTekst(' ni možno rezervirati !');

        Application.MessageBox(PChar(Tekst), PChar(PrevedenTekst('Napaka')),
                                MB_ICONHAND+MB_OK);
      end
      else begin
        PoazurirajCancel;
        sqlSobeRezervacije.Insert;
        sqlSobeRezervacije.FieldByName('REZERVACIJA_ID').AsFloat := tblDolocilaREZERVACIJA_ID.AsFloat;
        sqlSobeRezervacije['DOLOCILO_ID'] := tblDolocilaDOLOCILO_ID.AsInteger;
        sqlSobeRezervacije['PROSTOR_ID']   := Prostor;
        if tblDolocilaKOLIKO_SOB.AsInteger = 1 then
          sqlSobeRezervacije['KOLIKO_OSEB']  := tblDolocilaKOLIKO_OSEB.AsInteger
        else if (tblDolocilaKOLIKO_SOB.AsInteger > 1) AND (Round(tblDolocilaKOLIKO_OSEB.AsInteger/tblDolocilaKOLIKO_SOB.AsInteger)>=1) then
          sqlSobeRezervacije['KOLIKO_OSEB']  := Round(tblDolocilaKOLIKO_OSEB.AsInteger/tblDolocilaKOLIKO_SOB.AsInteger)
        else
          sqlSobeRezervacije['KOLIKO_OSEB']  := dmTipiProstorov.KapacitetaSobe(tblDolocilaVRSTA_PROSTORA.AsInteger,tblDolocilaTIP_PROSTORA.AsInteger);
        sqlSobeRezervacije['VRSTA_PROSTORA']  := tblDolocilaVRSTA_PROSTORA.AsInteger;
        sqlSobeRezervacije['TIP_PROSTOR_ID']  := tblDolocilaTIP_PROSTORA.AsInteger;
        sqlSobeRezervacije['KORISTI_OSEB'] := 0;

        if edit then begin
          if (tblDolocilaPARTNER_ID.asinteger=0) OR
             ((tblDolocilaPARTNER_ID.asinteger<>0) AND
              (tblDolocilaNAZIV_OSEBA.AsString<>edNazivPartnerja.Text)) then begin
            sqlSobeRezervacije['NAZIV_OSEBA'] := tblDolocilaNAZIV_OSEBA.AsString;

            if tblDolocilaGOST_ID.Value <> 0 then
              sqlSobeRezervacije['GOST_ID'] := tblDolocilaGOST_ID.Value;
          end;
        end
        else begin
          sqlSobeRezervacije['NAZIV_OSEBA'] := tblDolocilaNAZIV_OSEBA.AsString;

          if tblDolocilaGOST_ID.Value <> 0 then
            sqlSobeRezervacije['GOST_ID'] := tblDolocilaGOST_ID.Value;
        end;


        if edit then
          dlgSobeRezervacije.Dodajanje
        else
          sqlSobeRezervacije.Post;

      end;
    end;
  end;

begin
  if not btnNovaSoba.Enabled then Exit;

  if not KontrolirajSkupajSob_OK(KolS) then Exit;

  with dmSobeRezervacije,dmDolocila,frmIzbiraProstora do begin
    Multi := (tblDolocilaKOLIKO_SOB.AsInteger - KolS) > 1;
    if IzbiraProstora(Multi,
                      tblDolocilaOBRAT_ID.AsInteger, dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger,
                      tblDolocilaVRSTA_PROSTORA.AsInteger, tblDolocilaTIP_PROSTORA.AsInteger,
                      tblDolocilaDATUM_ZAC.AsDateTime,tblDolocilaDATUM_KON.AsDateTime,
                      tblDolocilaALI_ZASEDA_LEZ.AsString,
                      Prostor) then begin

      with frmIzbiraProstora.DBGrid1, frmIzbiraProstora.DBGrid1.datasource.dataset do begin

        if SelectedList.Count > 0 then begin

          DisableControls;
          for i:= 0 to SelectedList.Count-1 do begin
            if i < (tblDolocilaKOLIKO_SOB.AsInteger - KolS) then begin

              GotoBookmark(SelectedList.items[i]);

              Prostor := frmIzbiraProstora.sqlProstori.FieldByName('PROSTOR_ID').AsInteger;

              ZapisiSobo(false);
            end;
          end;
          SelectedList.clear;
          EnableControls;
          frmIzbiraProstora.sqlProstori.Close;
        end
        else
          ZapisiSobo(true);

        PoazurirajGumbeSob;
        PodajSkupajSob_Oseb(false);

      end;
    end
    else begin
      with frmIzbiraProstora.DBGrid1, frmIzbiraProstora.DBGrid1.datasource.dataset do begin
        if SelectedList.Count > 0 then
          SelectedList.clear;
        frmIzbiraProstora.sqlProstori.Close;
      end;
    end;
  end;
end;

procedure TdlgDolocila.btnVseSobeClick(Sender: TObject);
var
  OK : boolean;
  Iti,KolS : integer;
  Tekst : string;
begin
  if not btnNovaSoba.Enabled then Exit;

  if not KontrolirajSkupajSob_OK(KolS) then Exit;

  if Prevedi_prm then
    Tekst := 'Potvrdi zapis svih soba'
  else
    Tekst := 'Potrdi zapisovanje vseh sob';

 if MessageDlg(PrevedenTekst(Tekst),mtConfirmation, [mbYes, mbNo], 0) = mrYes then
    with dmSobeRezervacije,dmDolocila,frmIzbiraProstora do
      if SeznamProstihSob(tblDolocilaOBRAT_ID.AsInteger,
                          tblDolocilaVRSTA_PROSTORA.AsInteger, tblDolocilaTIP_PROSTORA.AsInteger,
                          tblDolocilaDATUM_ZAC.AsDateTime,tblDolocilaDATUM_KON.AsDateTime) then begin

        PoazurirajCancel;
        OK := false;
        Iti := 1;

        sqlProstori.First;
        while (not sqlProstori.EOF) AND (Iti <= (tblDolocilaKOLIKO_SOB.AsInteger - KolS)) do begin

          sqlSobeRezervacije.Insert;
          sqlSobeRezervacije.FieldByName('REZERVACIJA_ID').AsFloat := tblDolocilaREZERVACIJA_ID.AsFloat;
          sqlSobeRezervacije['DOLOCILO_ID'] := tblDolocilaDOLOCILO_ID.AsInteger;
          sqlSobeRezervacije['PROSTOR_ID']  := frmIzbiraProstora.sqlProstoriPROSTOR_ID.AsInteger;
          if tblDolocilaKOLIKO_SOB.AsInteger = 1 then
            sqlSobeRezervacije['KOLIKO_OSEB']  := tblDolocilaKOLIKO_OSEB.AsInteger
          else if (tblDolocilaKOLIKO_SOB.AsInteger > 1) AND (Round(tblDolocilaKOLIKO_OSEB.AsInteger/tblDolocilaKOLIKO_SOB.AsInteger)>=1) then
            sqlSobeRezervacije['KOLIKO_OSEB']  := Round(tblDolocilaKOLIKO_OSEB.AsInteger/tblDolocilaKOLIKO_SOB.AsInteger)
          else
            sqlSobeRezervacije['KOLIKO_OSEB']  := dmTipiProstorov.KapacitetaSobe(tblDolocilaVRSTA_PROSTORA.AsInteger,tblDolocilaTIP_PROSTORA.AsInteger);
          sqlSobeRezervacije['VRSTA_PROSTORA']  := tblDolocilaVRSTA_PROSTORA.AsInteger;
          sqlSobeRezervacije['TIP_PROSTOR_ID']  := tblDolocilaTIP_PROSTORA.AsInteger;
          sqlSobeRezervacije['KORISTI_OSEB'] := 0;

          sqlSobeRezervacije['NAZIV_OSEBA'] := tblDolocilaNAZIV_OSEBA.AsString;

          if tblDolocilaGOST_ID.Value <> 0 then
            sqlSobeRezervacije['GOST_ID'] := tblDolocilaGOST_ID.Value;

          dmSobeRezervacije.sqlSobeRezervacije.Post;

          Inc(Iti);
          sqlProstori.Next;
        end;

        sqlProstori.Close;

        PoazurirajGumbeSob;
        PodajSkupajSob_Oseb(false);
      end;
end;


procedure TdlgDolocila.btnBrisanjeSobeClick(Sender: TObject);
var
  Tekst : string;
begin
  if not btnBrisanjeSobe.Enabled then Exit;
  with dmSobeRezervacije do
    begin
      PoazurirajCancel;
      if Prevedi_prm then
        Tekst := 'Potvrdi brisanje sobe'
      else
        Tekst := 'Brišem tekoèo sobo ?';
      SplosnoBrisanje(sqlSobeRezervacije,Tekst);
      PoazurirajGumbeSob;
      PodajSkupajSob_Oseb(false);
    end;
end;

procedure TdlgDolocila.btnBrisiVseClick(Sender: TObject);
var
  Tekst : string;
begin
  if not btnBrisanjeSobe.Enabled then Exit;
  with dmSobeRezervacije do
    begin
      PoazurirajCancel;
      if Prevedi_prm then
        Tekst := 'Potvrdi brisanje svih soba'
      else
        Tekst := 'Potrdi brisanje vseh sob';

      if MessageDlg(PrevedenTekst(Tekst),mtConfirmation, [mbYes, mbNo], 0) = mrYes then begin

        sqlSobeRezervacije.First;

        while not sqlSobeRezervacije.EOF do begin

          if sqlSobeRezervacijeFIKSIRANA.AsInteger = 1 then
            sqlSobeRezervacije.Next
          else
            sqlSobeRezervacije.Delete;
        end;

      end;
      PoazurirajGumbeSob;
      PodajSkupajSob_Oseb(false);
    end;
end;

procedure TdlgDolocila.PoazurirajGumbeSob;
begin
  with dmSobeRezervacije do
    begin
      btnBrisanjeSobe.Enabled := not (sqlSobeRezervacije.EOF and sqlSobeRezervacije.BOF);
      btnBrisiVse.Enabled := btnBrisanjeSobe.Enabled;
      btnSpreminjanje.Enabled := btnBrisanjeSobe.Enabled;
    end;
  edTipProstora.Enabled := not btnBrisanjeSobe.Enabled;
  cbObrat.Enabled := not btnBrisanjeSobe.Enabled;

  (*if TipiInvert_prm <> 1 then   { izbira tipa prostora ni iz invertov }
    cbNazivTipaProstora.Enabled := not btnBrisanjeSobe.Enabled; *)

  btnTipProst.Enabled := not btnBrisanjeSobe.Enabled;
  dmSobeRezervacije.sqlSobeRezervacije.Close;
  dmSobeRezervacije.sqlSobeRezervacije.Open;
end;

procedure TdlgDolocila.PostaviObrokeInFlambe(CenikAI : Integer);
var
  Z,K,V,SifraZ,SifraK,SifraV:Integer;
  Indeks : integer;
  Zapri : boolean;

  function OpozoriloOK : boolean;
  var
    Tekst : string;
  begin
    if Prevedi_prm then
      Tekst := 'Usluga i podani obroci nisu složeni!'
    else
      Tekst := 'Storitev in podani obroki niso skladni!';
    MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
    Result := true;
  end;

begin
  with dmDolocila do
    try
      if ObrokiIzVsehStoritev_prm then
        DolociObrokeIzRezervacije(tblDolocilaREZERVACIJA_ID.AsInteger,tblDolocilaDOLOCILO_ID.AsInteger,
                                  Z,K,V,SifraZ,SifraK,SifraV)
      else
        DolociObrokeStoritve(CenikAI,Z,K,V,SifraZ,SifraK,SifraV);

      Zapri := false;
      if dmDolocila.tblDolocila.State=dsBrowse then begin
        dmDolocila.tblDolocila.Edit;
        Zapri := true;
      end;

      Indeks := IndeksOdObrokov(IntToStr(Z)+IntToStr(K)+IntToStr(V));
      if (cbObroki.ItemIndex <> Indeks) AND
         (not ((cbObroki.ItemIndex=2)AND(Indeks=3))) AND
         OpozoriloOK then begin { ne ce je HB-K in HB-V }
        if (Indeks=3) AND (tblDolocilaTIP_OBROK_P.AsString='K') then
          cbObroki.ItemIndex := 2
// Igor 12.07.2013 >>
        else if (Indeks=4) AND
                (((tblDolocilaTIP_OBROK_P.AsString<>'K') AND (tblDolocilaTIP_OBROK_O.AsString='Z')) OR
                 ((tblDolocilaTIP_OBROK_P.AsString='V') AND (tblDolocilaTIP_OBROK_O.AsString<>'Z'))) then begin
          if Recepcija_prm='BLED_GHT' then begin
            tblDolocilaTIP_OBROK_P.AsString:='V';
            tblDolocilaTIP_OBROK_O.AsString:='K';
          end
          else begin
            tblDolocilaTIP_OBROK_P.AsString:='K';
            tblDolocilaTIP_OBROK_O.AsString:='Z';
          end;
          cbPrvaStoritev.ItemIndex := Pos(tblDolocilaTIP_OBROK_P.AsString,CrkeStoritve)-1;
          cbZadnjaStoritev.ItemIndex := Pos(tblDolocilaTIP_OBROK_O.AsString,CrkeStoritve)-1;
// Igor 12.07.2013 <<
          cbObroki.ItemIndex := Indeks;
        end
        else
          cbObroki.ItemIndex := Indeks;
        tblDolocila['OBROKI'] := ObrokiOdIndeksa(cbObroki.ItemIndex);
      end;

      if SifraZ<>0 then begin
        dmSQL.Query('select MAX(STS_AKT) as STS_AKT from STORITEV where VRSTA_STORITVE=2 '+
                      ' and STORITEV_ID in ('+IntToStr(SifraZ)+','+IntToStr(SifraK)+','+IntToStr(SifraV)+')','dbRecepc');

        if not dmSQL.Prazno then
          cbFlambe.Checked := dmSQL.SQL.FieldByName('STS_AKT').AsInteger=1;
      end;

      if Zapri then begin
        dmDolocila.tblDolocila.Post;
      end;

    except
    end
end;

// Igor 16.12.2013 >>
procedure TdlgDolocila.PrevetiInPostaviCenik_TG_TP_PK(CenikAI : Integer);
var
  Pog_id : integer;
  TG,TP,PK : integer;
  TG_p,TP_p,PK_p : integer;
  Zapri : boolean;
  NacObrac,vrstacenik:integer;
begin
  if CenikTG_TP_PK_prm then begin
    TG_p := 0;
    TP_p := 0;
    PK_p := 0;
    if dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger <> 0 then begin
      dmSQL.Query('select TIP_GOST_ID, TIP_PROGRAM_ID, TIP_PK_ID '+
                   ' from POGODBA where POGODBA_ID='+IntToStr(dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger), 'dbRecepc');
      if not dmSQL.Prazno then begin
        TG_p:= dmSQL.SQL.FieldByName('TIP_GOST_ID').AsInteger;
        TP_p:= dmSQL.SQL.FieldByName('TIP_PROGRAM_ID').AsInteger;
        PK_p:= dmSQL.SQL.FieldByName('TIP_PK_ID').AsInteger;
      end;
    end;


    dmSQL.Query('select CENIK.POGODBA_ID, VRSTA_CENIKA.TIP_GOST_ID, VRSTA_CENIKA.TIP_PROGRAM_ID, VRSTA_CENIKA.TIP_PK_ID '+
                 ' from CENIK, VRSTA_CENIKA '+
                ' where CENIK.POGODBA_ID = VRSTA_CENIKA.CENIK_ID '+
                  ' and VRSTA_CENIKA.REC_ZDR = 1 '+
                  ' and CENIK.CENIK_AI= '+ IntToStr(CenikAI),'dbRecepc');

    if not dmSQL.Prazno then begin

      Pog_id := dmSQL.SQL.FieldByName('POGODBA_ID').AsInteger;

      if TG_p<>0 then
        TG := TG_p
      else
        TG := dmSQL.SQL.FieldByName('TIP_GOST_ID').AsInteger;

      if TP_p<>0 then
        TP := TP_p
      else
        TP := dmSQL.SQL.FieldByName('TIP_PROGRAM_ID').AsInteger;

      if PK_p<>0 then
        PK := PK_p
      else
        PK := dmSQL.SQL.FieldByName('TIP_PK_ID').AsInteger;

      Zapri := false;
      if dmDolocila.tblDolocila.State=dsBrowse then begin
        dmDolocila.tblDolocila.Edit;
        Zapri := true;
      end;

      with dmDolocila do begin

        if dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger = 0 then
          tblDolocilaPOGODBA_ID.AsInteger := Pog_id;

        if (TG <> 0) AND (tblDolocilaTIP_GOST_ID.AsInteger <> TG) then begin
          if MessageDlg(PrevedenTekst('Tip gosta v ceniku ni skladen s podatkom v doloèilu rezervacije! Potrdi prepis podatka ?'),mtConfirmation, [mbYes, mbNo], 0) = mrYes then begin
            tblDolocilaTIP_GOST_ID.AsInteger := TG;
            edNazivTipaGosta.Text := NazivTipaGosta(dmDolocila.tblDolocilaTIP_GOST_ID.AsInteger, NacObrac,vrstacenik);
          end
        end;

        if (TP <> 0) AND (tblDolocilaTIP_PROGRAM_ID.AsInteger <> TP) then begin
          if MessageDlg(PrevedenTekst('Tip programa v ceniku ni skladen s podatkom v doloèilu rezervacije! Potrdi prepis podatka ?'),mtConfirmation, [mbYes, mbNo], 0) = mrYes then begin
            tblDolocilaTIP_PROGRAM_ID.AsInteger := TP;
            edNazivTipaProg.Text := NazivTipaPrograma(dmDolocila.tblDolocilaTIP_PROGRAM_ID.AsInteger,vrstacenik);
          end;
        end;

        if (PK <> 0) AND (tblDolocilaTIP_PK_ID.AsInteger <> PK) then begin
          if MessageDlg(PrevedenTekst('Prodajni kanal v ceniku ni skladen s podatkom v doloèilu rezervacije! Potrdi prepis podatka ?'),mtConfirmation, [mbYes, mbNo], 0) = mrYes then begin
            tblDolocilaTIP_PK_ID.AsInteger := PK;
            edNazivProdKanal.Text := NazivProdKanal(dmDolocila.tblDolocilaTIP_PK_ID.AsInteger);
          end;
        end;
      end;

      if Zapri then begin
        dmDolocila.tblDolocila.Post;
      end;

    end;
  end;
end;
// Igor 16.12.2013 <<

procedure TdlgDolocila.btnNovaStoritevClick(Sender: TObject);
var
//  DovoljeneVrsteStoritev : TMnozicaVrstStoritev;
  TekocaVrsta,Vrsta,Sifra,Pogodba,Cenik_ai,Oblika,Kolicina,NacObrStor,Valuta,Placnik,Obrat, Kat : Integer;
  Cena, Popust : Double;
  CenaStor_str,Popust_str : string;
  Glava : string;
begin
//  DovoljeneVrsteStoritev := [3..6];
  with dmStoritveRezervacije,dmDolocila do
    if BivanjeZeIzbrano(tblDolocila['REZERVACIJA_ID'],
                        tblDolocila['DOLOCILO_ID']) then
      begin
        if ZeIzbraniDveDajatvi(tblDolocila['REZERVACIJA_ID'],
                               tblDolocila['DOLOCILO_ID']) then
          begin
            {SplosnaNapaka('Izbrati je možno samo dve dajatvi !');
            Exit;}
//            Exclude(DovoljeneVrsteStoritev,4); { izlocimo bivanje }
            TekocaVrsta := 5;
            Glava := 'Dodatne';
          end
        else
          begin
//            Exclude(DovoljeneVrsteStoritev,3); { izlocimo bivanje }
            TekocaVrsta := 4;
            Glava := 'Dajatev';
          end;
      end
    else
      begin
        TekocaVrsta := 3; { po defoltu bivanje }
        Glava := 'Bivanje';
      end;

  Kat := KategorijaTipaProstora(0,0,dmDolocila.tblDolocilaTIP_PROSTORA.AsInteger);
  Vrsta := TekocaVrsta;
  if frmHitraStoritev.IzbiraStoritve(1, Kat, Vrsta,Glava,
                                     Sifra,Pogodba,Cenik_ai,Valuta,Oblika,Kolicina,
                                     Cena,Popust, NacObrStor,Placnik, Obrat) then
    with dmStoritveRezervacije,dmDolocila do begin
      if StoritevJeZeIzbrana(tblDolocila['REZERVACIJA_ID'],
                           tblDolocila['DOLOCILO_ID'],Vrsta,Sifra) then begin
        if Prevedi_prm then
          SplosnaNapaka('Usluga veè je odabrana !')
        else
          SplosnaNapaka('Ta storitev je že izbrana !')
      end

      else begin
        if (Vrsta=bivanje) AND BivanjeZeIzbrano(tblDolocila['REZERVACIJA_ID'],
                                                tblDolocila['DOLOCILO_ID']) then begin

          if MessageDlg(PrevedenTekst('Osnovna storitev (bivanje) je že podana! Prekinitev ?'),mtConfirmation, [mbYes, mbNo], 0) <> mrNo then
            Exit;

        end;

        PoazurirajCancel;

        str(Cena:15:5,CenaStor_str);
        str(Popust:15:5,Popust_str);

        dmSQL.Exec('INSERT INTO REZERV_STORITVE '+
                          '( REZERVACIJA_ID, DOLOCILO_ID, VRSTA_STORITVE, STORITEV_ID, '+
                            'POGODBA_ID, VALUTA_ID, AG_POPUST_ODS, OBRAT_ID, '+
                            'CENA, CENIK_AI, OBLIKA_STORITVE, KOLICINA, NAC_OBR_STORITEV,PLACNIK ) '+
                   'VALUES ('+IntToStr(tblDolocila['REZERVACIJA_ID'])+','+
                              IntToStr(tblDolocila['DOLOCILO_ID'])+','+
                              IntToStr(Vrsta)+','+
                              IntToStr(Sifra)+','+
                              IntToStr(Pogodba)+','+
                              IntToStr(Valuta)+','+
                              Popust_str+','+
                              IntToStr(Obrat)+','+
                              CenaStor_str+','+
                              IntToStr(Cenik_ai)+','+
                              IntToStr(Oblika)+','+
                              IntToStr(Kolicina)+','+
                              IntToStr(NacObrStor)+','+
                              IntToStr(Placnik)+')', 'DBRECEPC');


        dmKronologija.VpisiKronologijo(tblDolocilaOBRAT_ID.AsInteger,AppGlob.Uporabnik,Now,
                     'VPIS STORITVE REZ. - REZ:'+
                     IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger)+'/'+
                     IntToStr(tblDolocilaDOLOCILO_ID.AsInteger)+
                     ' - S:'  + IntToStr(Vrsta)+'/'+
                                IntToStr(Sifra) +'/'+
                                IntToStr(Pogodba) +' '+
                                NazivStoritve(Vrsta,Sifra) +
                     ' ( '+Trim(FormatFloat('',Kolicina))+' x '+Trim(FormatFloat('##,###,##0.00', Cena))+' )');

            {tblStoritveRezervacije.Insert;
            tblStoritveRezervacije['REZERVACIJA_ID'] := tblDolocila['REZERVACIJA_ID'];
            tblStoritveRezervacije['DOLOCILO_ID'] := tblDolocila['DOLOCILO_ID'];
            tblStoritveRezervacije['VRSTA_STORITVE'] := Vrsta;
            tblStoritveRezervacije['STORITEV_ID'] := Sifra;
            tblStoritveRezervacije['POGODBA_ID'] := Pogodba;
            tblStoritveRezervacije['VALUTA_ID'] := Valuta;
            tblStoritveRezervacije['AG_POPUST_ODS'] := Popust;
            tblStoritveRezervacije['OBRAT_ID'] := Obrat;
            tblStoritveRezervacije['CENA'] := Cena;
            tblStoritveRezervacije['CENIK_AI'] := Cenik_ai;
            tblStoritveRezervacije['OBLIKA_STORITVE'] := Oblika;
            tblStoritveRezervacije['KOLICINA'] := Kolicina;
            tblStoritveRezervacije['PLACNIK'] := IntToStr(Placnik);

            tblStoritveRezervacije.Post;}

        PoazurirajGumbeStoritev;

        if ObrokiIzVsehStoritev_prm then
          PostaviObrokeInFlambe(Cenik_ai)
        else if (Vrsta=bivanje) AND (Cenik_ai<>0) then
          PostaviObrokeInFlambe(Cenik_ai);

        if (Vrsta=bivanje) AND (Cenik_ai<>0) then
          PrevetiInPostaviCenik_TG_TP_PK(Cenik_ai);

        if (Vrsta=bivanje) then
          OsveziInPreracunajPopuste(0);
      end;

      PrikaziVrednostRez;
    end;
end;

procedure TdlgDolocila.btnBrisanjeStoritveClick(Sender: TObject);
var
  Tekst : string;
begin
  if not btnBrisanjeStoritve.Enabled then Exit;
  with dmDolocila,dmStoritveRezervacije do
    begin
      PoazurirajCancel;
      if Prevedi_prm then
        Tekst := 'Potvrdi brisanje usluge'
      else
        Tekst := 'Brišem tekoèo storitev ?';
      {SplosnoBrisanje(sqlStoritve,Tekst);}
      if  MessageDlg(PrevedenTekst(Tekst),mtConfirmation, [mbYes, mbNo], 0) = mrYes then begin
        dmSQL.Exec('DELETE FROM REZERV_STORITVE'#13+
                   'WHERE REZERVACIJA_ID='+IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger)+
                   ' AND DOLOCILO_ID='+IntToStr(tblDolocilaDOLOCILO_ID.AsInteger)+
                   ' AND VRSTA_STORITVE='+IntToStr(sqlStoritveVRSTA_STORITVE.AsInteger)+
                   ' AND STORITEV_ID='+IntToStr(sqlStoritveSTORITEV_ID.AsInteger), 'dbRecepc');

        dmKronologija.VpisiKronologijo(tblDolocilaOBRAT_ID.AsInteger,AppGlob.Uporabnik,Now,
                     'BRISANJE STORITVE REZ. - REZ:'+
                     IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger)+'/'+
                     IntToStr(tblDolocilaDOLOCILO_ID.AsInteger)+
                     ' - S:'  + IntToStr(sqlStoritveVRSTA_STORITVE.AsInteger)+'/'+
                                IntToStr(sqlStoritveSTORITEV_ID.AsInteger) +'/'+
                                IntToStr(sqlStoritvePOGODBA_ID.AsInteger) +' '+
                                sqlStoritveNazivstoritve.AsString +
                     ' ( '+Trim(FormatFloat('',sqlStoritveKOLICINA.AsFloat))+' x '+Trim(FormatFloat('##,###,##0.00', sqlStoritveCENA.AsFloat))+' )');
      end;

      if ObrokiIzVsehStoritev_prm then
        PostaviObrokeInFlambe(sqlStoritveCENIK_AI.AsInteger);

      if (sqlStoritveVRSTA_STORITVE.AsInteger=bivanje) then
        OsveziInPreracunajPopuste(0);

      PoazurirajGumbeStoritev;
      PrikaziVrednostRez;
    end;
end;

// Igor 23.07.2013 >> ok
procedure TdlgDolocila.btnSpreminjanjeStoritveClick(Sender: TObject);
var
  TekocaVrsta,Vrsta,Sifra,Pogodba,Cenik_ai,Oblika,Kolicina,NacObrStor,Valuta,Placnik,Obrat, Kat : Integer;
  Cena, Popust : Double;
  CenaStor_str,Popust_str : string;
  Tekst : string;
  Save_VS,Save_ID : integer;
begin
  with dmStoritveRezervacije do begin
    Save_VS := sqlStoritveVRSTA_STORITVE.AsInteger;
    Save_ID := sqlStoritveSTORITEV_ID.AsInteger;

    Kat := KategorijaTipaProstora(0,0,dmDolocila.tblDolocilaTIP_PROSTORA.AsInteger);
    Vrsta := sqlStoritveVRSTA_STORITVE.AsInteger;
    Sifra := sqlStoritveSTORITEV_ID.AsInteger;
    Pogodba := sqlStoritvePOGODBA_ID.AsInteger;
    Cenik_ai := sqlStoritveCENIK_AI.AsInteger;
    Valuta := sqlStoritveVALUTA_ID.AsInteger;
    Oblika := sqlStoritveOBLIKA_STORITVE.AsInteger;
    Kolicina := sqlStoritveKOLICINA.AsInteger;
    Cena := sqlStoritveCENA.AsFloat;
    Popust := sqlStoritveAG_POPUST_ODS.AsFloat;
    NacObrStor := sqlStoritveNAC_OBR_STORITEV.AsInteger;
    Placnik := sqlStoritvePLACNIK.AsInteger;
    Obrat := sqlStoritveOBRAT_ID.AsInteger;
  end;

  if frmHitraStoritev.IzbiraStoritve(0, Kat, Vrsta,'',
                                     Sifra,Pogodba,Cenik_ai,Valuta,Oblika,Kolicina,
                                     Cena,Popust, NacObrStor,Placnik, Obrat) then
    with dmStoritveRezervacije,dmDolocila do begin

      if ((Save_VS <> Vrsta) OR (Save_ID <> Sifra)) AND
         StoritevJeZeIzbrana(tblDolocila['REZERVACIJA_ID'],
                             tblDolocila['DOLOCILO_ID'],Vrsta,Sifra) then begin
        if Prevedi_prm then
          SplosnaNapaka('Usluga veè je odabrana !')
        else
          SplosnaNapaka('Ta storitev je že izbrana !')
      end

      else begin
        if (Vrsta=bivanje) AND (Save_VS<>Vrsta) AND BivanjeZeIzbrano(tblDolocila['REZERVACIJA_ID'],
                                                                     tblDolocila['DOLOCILO_ID']) then begin

          if MessageDlg(PrevedenTekst('Osnovna storitev (bivanje) je že podana! Prekinitev ?'),mtConfirmation, [mbYes, mbNo], 0) <> mrNo then
            Exit;

        end;

        dmSQL.Exec('DELETE FROM REZERV_STORITVE'#13+
                   'WHERE REZERVACIJA_ID='+IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger)+
                   ' AND DOLOCILO_ID='+IntToStr(tblDolocilaDOLOCILO_ID.AsInteger)+
                   ' AND VRSTA_STORITVE='+IntToStr(Save_VS)+
                   ' AND STORITEV_ID='+IntToStr(Save_ID), 'dbRecepc');

        PoazurirajCancel;

        str(Cena:15:5,CenaStor_str);
        str(Popust:15:5,Popust_str);

        dmSQL.Exec('INSERT INTO REZERV_STORITVE '+
                          '( REZERVACIJA_ID, DOLOCILO_ID, VRSTA_STORITVE, STORITEV_ID, '+
                            'POGODBA_ID, VALUTA_ID, AG_POPUST_ODS, OBRAT_ID, '+
                            'CENA, CENIK_AI, OBLIKA_STORITVE, KOLICINA, NAC_OBR_STORITEV,PLACNIK ) '+
                   'VALUES ('+IntToStr(tblDolocila['REZERVACIJA_ID'])+','+
                              IntToStr(tblDolocila['DOLOCILO_ID'])+','+
                              IntToStr(Vrsta)+','+
                              IntToStr(Sifra)+','+
                              IntToStr(Pogodba)+','+
                              IntToStr(Valuta)+','+
                              Popust_str+','+
                              IntToStr(Obrat)+','+
                              CenaStor_str+','+
                              IntToStr(Cenik_ai)+','+
                              IntToStr(Oblika)+','+
                              IntToStr(Kolicina)+','+
                              IntToStr(NacObrStor)+','+
                              IntToStr(Placnik)+')', 'DBRECEPC');


        dmKronologija.VpisiKronologijo(tblDolocilaOBRAT_ID.AsInteger,AppGlob.Uporabnik,Now,
                     'SPREMEMBA STORITVE REZ. - REZ:'+
                     IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger)+'/'+
                     IntToStr(tblDolocilaDOLOCILO_ID.AsInteger)+
                     ' - S:'  + IntToStr(Vrsta)+'/'+
                                IntToStr(Sifra) +'/'+
                                IntToStr(Pogodba) +' '+
                                NazivStoritve(Vrsta,Sifra) +
                     ' ( '+Trim(FormatFloat('',Kolicina))+' x '+Trim(FormatFloat('##,###,##0.00', Cena))+' )');


        PoazurirajGumbeStoritev;

        if ObrokiIzVsehStoritev_prm then
          PostaviObrokeInFlambe(Cenik_ai)
        else if (Vrsta=bivanje) AND (Cenik_ai<>0) then
          PostaviObrokeInFlambe(Cenik_ai);

        if (Vrsta=bivanje) AND (Cenik_ai<>0) then
          PrevetiInPostaviCenik_TG_TP_PK(Cenik_ai);

        if (Vrsta=bivanje) then
          OsveziInPreracunajPopuste(0);
      end;

      PrikaziVrednostRez;
    end;

end;
// Igor 23.07.2013 <<


procedure TdlgDolocila.PoazurirajGumbeStoritev;
begin
  sqlStoritve.Close;
  sqlStoritve.Open;

// Igor 23.07.2013 >>  ok
  btnSpreminjanjeStoritve.Enabled := not (sqlStoritve.EOF and sqlStoritve.BOF);
// Igor 23.07.2013 <<
  btnBrisanjeStoritve.Enabled := not (sqlStoritve.EOF and sqlStoritve.BOF);
end;

procedure TdlgDolocila.PoazurirajGrid;
begin
  PoazurirajGumbeSob;
  PoazurirajGumbeStoritev;
end;

procedure TdlgDolocila.btnGostClick(Sender: TObject);
var
  Gost : Double;
  jezik,valuta : Integer;
  Naziv,naslov,kraj,rojen,opomba:string;
  drz_id, Part_id:integer;
  spo:string;

  function ImaPartnerja(G_id : Double; var P_id : LongInt) : boolean;
  begin
    result := false;
    P_id := 0;

    dmsql.query('SELECT PARTNER_ID FROM GOST WHERE GOST_ID='+FloatToStr(Gost),'dbRecepc');
    if not dmsql.Prazno AND (dmsql.sql.fieldbyname('PARTNER_ID').AsInteger<>0) then begin
      P_id := dmsql.sql.fieldbyname('PARTNER_ID').AsInteger;
      Result := true;
    end;
  end;

begin
  FPreskociPreverjanjeGosta := True;
  ActiveControl := edGost;
  with dmDolocila,dmGostiIzbira {,dmGosti,frmGosti} do
    begin
      if true{(Recepcija_prm = 'HIT') OR (Recepcija_prm = 'CATEZ')} then begin
        if ListaVsehGostov(Gost,Naziv,naslov,kraj,rojen,opomba,drz_id,spo) then begin

          if tblDolocila.State=dsBrowse then
            tblDolocila.Edit;

          tblDolocila['GOST_ID'] := Gost;
          tblDolocila['NAZIV_OSEBA'] := Naziv;
          tblDolocila['SPOL'] := spo;
          tblDolocila['DRZAVA_ID'] := drz_id;
          edNazivDrzava.Text := NazivDrzave(dmDolocila.tblDolocilaDRZAVA_ID.AsInteger,jezik,valuta);
          tblDolocila['STATUS_GOSTA'] := StatusGosta(tblDolocilaGOST_ID.Value);
          if Trim(Opomba) <> '' then begin
            dmDolocila.tblDolocilaOPOMBA.AsString := Trim(Opomba) + ' ' + dmDolocila.tblDolocilaOPOMBA.AsString;
            Memo1.Text := dmDolocila.tblDolocilaOPOMBA.AsString + dmDolocila.tblDol_OpombeOPOMBA2.AsString;
            {Memo1.Text := dmDolocila.tblDolocilaOPOMBA.AsString + dmDolocila.tblDolocilaOPOMBA2.AsString;}
          end;

          if (Recepcija_prm='DELFIN') and (tblDolocilaPARTNER_ID.AsInteger=0) and ImaPartnerja(tblDolocilaGOST_ID.AsFloat, Part_id) then begin
            tblDolocila['PARTNER_ID'] := Part_id;
            edNazivPartnerja.Text := NazivPartnerja(tblDolocilaPARTNER_ID.AsInteger);
          end;

          PrikaziCRM_HOTEL(true);
        end;
      end
      else begin
        if IzbiraGosta(Gost) then
          begin
            tblDolocila['GOST_ID'] := Gost;
            tblDolocila['NAZIV_OSEBA'] := tblGostiIzbiraNAZIV.AsString;
            tblDolocila['SPOL'] := tblGostiIzbiraSPOL.AsString;
            tblDolocila['DRZAVA_ID'] := tblGostiIzbiraDRZAVA_ID.AsInteger;
            edNazivDrzava.Text := NazivDrzave(dmDolocila.tblDolocilaDRZAVA_ID.AsInteger,jezik,valuta);
            tblDolocila['STATUS_GOSTA'] := StatusGosta(tblDolocilaGOST_ID.Value);
  //          tblDolocila['NAZIV_OSEBA'] := tblGostiNAZIV.AsString;
  //          tblDolocila['SPOL'] := tblGostiSPOL.AsString;
          end;
      end;
    end;
  FPreskociPreverjanjeGosta := False;
end;

procedure TdlgDolocila.PodatkiGostaIzSifranta;
var
  jezik,valuta : Integer;
begin
  with dmDolocila do
    if tblDolocilaGOST_ID.Value <> 0 then begin
      dmGosti.aktivengost:=tblDolocilaGOST_ID.Value;
      dmGosti.tblgosti.Close;
      dmGosti.tblgosti.Open;
      dlgGosti.IzPrijave := false;
      if dlgGosti.spreminjanje then begin

        if tblDolocila.State=dsBrowse then
          tblDolocila.Edit;

        if (Recepcija_prm='DELFIN') and (dmGosti.tblGostiPARTNER_ID.AsInteger<>0) and (tblDolocilaPARTNER_ID.AsInteger=0) then begin
          tblDolocila['PARTNER_ID'] := dmGosti.tblGostiPARTNER_ID.AsInteger;
          edNazivPartnerja.Text := NazivPartnerja(tblDolocilaPARTNER_ID.AsInteger);
        end;
        tblDolocila['GOST_ID'] := dmGosti.tblGostiGOST_ID.Value;
        tblDolocila['NAZIV_OSEBA'] := dmGosti.tblGostiNAZIV.AsString;
        tblDolocila['SPOL'] := dmGosti.tblGostiSPOL.AsString;
        tblDolocila['DRZAVA_ID'] := dmGosti.tblGostiDRZAVA_ID.AsInteger;
        edNazivDrzava.Text := NazivDrzave(dmDolocila.tblDolocilaDRZAVA_ID.AsInteger,jezik,valuta);
        tblDolocila['STATUS_GOSTA'] := StatusGosta(tblDolocilaGOST_ID.Value);
        if Trim(dmGosti.tblGostiOPOMBA.AsString) <> '' then begin
          dmDolocila.tblDolocilaOPOMBA.AsString := Trim(dmGosti.tblGostiOPOMBA.AsString) + ' ' + dmDolocila.tblDolocilaOPOMBA.AsString;
          Memo1.Text := dmDolocila.tblDolocilaOPOMBA.AsString + dmDolocila.tblDol_OpombeOPOMBA2.AsString;
          {Memo1.Text := dmDolocila.tblDolocilaOPOMBA.AsString + dmDolocila.tblDolocilaOPOMBA2.AsString;}
        end;
        PrikaziCRM_HOTEL(true);

      end;
    end
    else if not HIT_GOST_prm then begin
      { novi gost}
      dlgGosti.PriimekInImeGosta:=Trim(tblDolocilaNAZIV_OSEBA.AsString);
      DrzavaId := tblDolocilaDRZAVA_ID.AsInteger;
      DatRojen:=0;
      IzbranaRez := 0;
      IzbraniNazivGosta := tblDolocilaNAZIV_OSEBA.AsString;
      dlgGosti.IzPrijave := false;

      if dlgGosti.dodajanje then begin

        if tblDolocila.State=dsBrowse then
          tblDolocila.Edit;

        if (Recepcija_prm='DELFIN') and (dmGosti.tblGostiPARTNER_ID.AsInteger<>0) and (tblDolocilaPARTNER_ID.AsInteger=0) then begin
          tblDolocila['PARTNER_ID'] := dmGosti.tblGostiPARTNER_ID.AsInteger;
          edNazivPartnerja.Text := NazivPartnerja(tblDolocilaPARTNER_ID.AsInteger);
        end;
        tblDolocila['GOST_ID'] := dmGosti.tblGostiGOST_ID.Value;
        tblDolocila['NAZIV_OSEBA'] := dmGosti.tblGostiNAZIV.AsString;
        tblDolocila['SPOL'] := dmGosti.tblGostiSPOL.AsString;
        tblDolocila['DRZAVA_ID'] := dmGosti.tblGostiDRZAVA_ID.AsInteger;
        edNazivDrzava.Text := NazivDrzave(dmDolocila.tblDolocilaDRZAVA_ID.AsInteger,jezik,valuta);
        tblDolocila['STATUS_GOSTA'] := StatusGosta(tblDolocilaGOST_ID.Value);
        if Trim(dmGosti.tblGostiOPOMBA.AsString) <> '' then begin
          dmDolocila.tblDolocilaOPOMBA.AsString := Trim(dmGosti.tblGostiOPOMBA.AsString) + ' ' + dmDolocila.tblDolocilaOPOMBA.AsString;
          Memo1.Text := dmDolocila.tblDolocilaOPOMBA.AsString + dmDolocila.tblDol_OpombeOPOMBA2.AsString;
          {Memo1.Text := dmDolocila.tblDolocilaOPOMBA.AsString + dmDolocila.tblDolocilaOPOMBA2.AsString;}
        end;
        PrikaziCRM_HOTEL(true);
      end;
    end;
end;

function PotrdiGosta : boolean;
begin
  Result := true;
  if (Recepcija_prm='PALACE') AND (not Prevedi_prm) AND (dmDolocila.tblDolocila.State=dsInsert) then
    Result := MessageDlg('Potrdi gosta!', mtWarning, [mbYes, mbNo], 0) = mrYes;
end;

procedure TdlgDolocila.edGostExit(Sender: TObject);
begin
  FPreskociPreverjanjeGosta := True;
  if (dmDolocila.tblDolocila['GOST_ID']<>Null) and
      dmDolocila.PreveriStevilkoGosta(True) then
    begin
      if dmDolocila.tblDolocila.State=dsBrowse then
        dmDolocila.tblDolocila.Edit;
      dmDolocila.tblDolocila['NAZIV_OSEBA'] := dmGosti.tblGostiNAZIV.AsString;
      dmDolocila.tblDolocila['SPOL'] := dmGosti.tblGostiSPOL.AsString;
      if not PotrdiGosta then
        ActiveControl := edGost;

      KontrolaDvojneRezervacije;
    end
    else
      Panel9.Visible := false;

  PoazurirajEnableNazivaGosta;
  FPreskociPreverjanjeGosta := False;
end;

procedure TdlgDolocila.PoazurirajEnableNazivaGosta;
begin
  edNazivGosta.Enabled := dmDolocila.tblDolocila['GOST_ID']=Null;
  btnVsebGost.Visible := dmDolocila.tblDolocila['GOST_ID']<>Null;
end;

procedure TdlgDolocila.edObdobjeDoExit(Sender: TObject);
var
  StDni : Integer;
begin
  if dmDolocila.tblDolocila['DATUM_KON'] = null then begin
    ActiveControl:=edObdobjeDo;
    Exit;
  end;

  StDni := dmDolocila.tblDolocila['DATUM_KON'] - dmDolocila.tblDolocila['DATUM_ZAC'];
  edDni.Text := IntToStr(StDni);

  if (dmDolocila.tblDolocila.State in [dsInsert,dsEdit]) then
    if (dmDolocila.tblDolocilaDATUM_KON.AsDateTime>Date+730) then begin
      if MessageDlg(PrevedenTekst('JE LETNICA PRAVILNA ???'), mtWarning, [mbYes, mbNo], 0) <> mrYes then
        ActiveControl:=edObdobjeDo
      else
        dmDolocila.PreveriDatumOdDo(True);
    end
    else if (dmDolocila.tblDolocilaDATUM_KON.AsDateTime<dmGlaveRezervacij.tblGlaveRezervacijDAT_OPCIJA.AsDateTime) then begin
      if MessageDlg(PrevedenTekst('Datum odhoda je manjši od datum opcije. Nadaljujem?'), mtWarning, [mbYes, mbNo], 0) <> mrYes then
        ActiveControl:=edObdobjeDo
      else
        dmDolocila.PreveriDatumOdDo(True);
    end

    else
      dmDolocila.PreveriDatumOdDo(True);

  PrikaziZasedenostSob;
end;

procedure TdlgDolocila.DBRadioGroup1Enter(Sender: TObject);
begin
  inherited;
  SaveZased := dmDolocila.tblDolocilaALI_ZASEDA_LEZ.AsString;
end;

procedure TdlgDolocila.DBRadioGroup1Exit(Sender: TObject);
begin
  inherited;
  with dmDolocila do
    if (tblDolocila.State=dsInsert) AND (SaveZased<>tblDolocilaALI_ZASEDA_LEZ.AsString) then begin
      tblDolocila['KOLIKO_OSEB'] := SteviloOseb;
      tblDolocila['KOLIKO_OTROK'] := 0;
      tblDolocila['KOLIKO_OTROK_1'] := 0;
      tblDolocila['KOLIKO_OTROK_2'] := 0;
      tblDolocila['POPUST_ID']:= null;
      tblDolocila['POPUST_ID_1']:= null;
      tblDolocila['POPUST_ID_2']:= null;
      tblDolocila['POPUST_PROC']:= null;
      tblDolocila['POPUST_PROC_1']:= null;
      tblDolocila['POPUST_PROC_2']:= null;
      editOseb.Text := IntToStr(dmDolocila.tblDolocilaKOLIKO_OSEB.AsInteger -
                                dmDolocila.tblDolocilaKOLIKO_OTROK.AsInteger -
                                dmDolocila.tblDolocilaKOLIKO_OTROK_1.AsInteger -
                                dmDolocila.tblDolocilaKOLIKO_OTROK_2.AsInteger);
      PodajSkupajSob_Oseb(true);
    end;
end;

procedure KontrolaZakupa;
var
  Tekst : string;
  Pozor : boolean;

  function StavekZaZakup : string;
  var
    TipProstora : integer;
  begin
    Result := '';

    TipProstora := 1;
    try
      dmSQL.Query('select Min(TIP_PROSTOR_ID) as Tip from inverti '+
                  'where inverti.prostor_id=0 '+
                   ' and inverti.OBRAT_ID = '+IntToStr(dmDolocila.tblDolocilaOBRAT_ID.AsInteger)+
                   ' and inverti.datum >= '+FormatSQLDate(dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime)+
                   ' and inverti.datum <= '+FormatSQLDate(dmDolocila.tblDolocilaDATUM_KON.AsDateTime), 'dbRecepc');
      if not dmSQL.Prazno then
        TipProstora := dmSQL.SQL.FieldByName('TIP').AsInteger;
    except
    end;


    try
      Result :=
         'select min(KOLIKO) as KOLIKO from ( '#13+
         'select DATUM, Decode(Sign(sum(KOLIKO_S)),1,sum(KOLIKO_S),0) KOLIKO from ( '#13+
         'select * from ( '#13+
         'select INVERTI.DATUM, '#13+
         '       sum(Decode(Sign(INVERTI.DATUM-Trunc(SysDate)-ZAKUP.OPCIJA+1),1,ZAKUP.STEVILO,0)) AS KOLIKO_S '#13+
         'from ZAKUP,INVERTI '#13+
         'where inverti.prostor_id=0 and inverti.TIP_PROSTOR_ID='+IntToStr(TipProstora)+' and inverti.OBRAT_ID = ZAKUP.OBRAT_ID AND '#13+
         '      inverti.datum >= '+FormatSQLDate(dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime)+' AND '#13+
         '      inverti.datum < '+FormatSQLDate(dmDolocila.tblDolocilaDATUM_KON.AsDateTime)+' AND '#13+
         '      ZAKUP.DATUM_DO > '+FormatSQLDate(dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime)+' AND '#13+
         '      ZAKUP.DATUM_OD < '+FormatSQLDate(dmDolocila.tblDolocilaDATUM_KON.AsDateTime)+' AND '#13+
         '      ZAKUP.POGODBA_ID = '+IntToStr(dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger)+' AND '#13+
         '      ZAKUP.OBRAT_ID = '+IntToStr(dmDolocila.tblDolocilaOBRAT_ID.AsInteger)+' AND '#13+
         '      INVERTI.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO-1 '#13+
         'group by INVERTI.DATUM '#13+
         ') where KOLIKO_S>0 '#13+
         'union all '#13+
         'select DATUM.DATUM, '#13+
               ' 0.0 AS KOLIKO_S '#13+
         'from DATUM '#13+
         'where DATUM.datum >= '+FormatSQLDate(dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime)+' AND '#13+
               'DATUM.datum < '+FormatSQLDate(dmDolocila.tblDolocilaDATUM_KON.AsDateTime)+#13+
         'union all '#13+
         'select INVERTI.DATUM, '#13+
         '       -sum(REZERV_DOLOCILA.KOLIKO_SOB) as KOLIKO_S '#13+
         'from REZERV_DOLOCILA,REZERVACIJA,INVERTI '#13+
         'where inverti.prostor_id=0 and inverti.TIP_PROSTOR_ID='+IntToStr(TipProstora)+' and inverti.OBRAT_ID = REZERV_DOLOCILA.OBRAT_ID AND '#13+
         '      inverti.datum >= '+FormatSQLDate(dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime)+' AND '#13+
         '      inverti.datum < '+FormatSQLDate(dmDolocila.tblDolocilaDATUM_KON.AsDateTime)+' AND '#13+
         '      REZERVACIJA.POGODBA_ID = '+IntToStr(dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger)+' and '#13+
         '      REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID and '#13+
         '      REZERV_DOLOCILA.DATUM_KON > '+FormatSQLDate(dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime)+' AND '#13+
         '      REZERV_DOLOCILA.DATUM_ZAC < '+FormatSQLDate(dmDolocila.tblDolocilaDATUM_KON.AsDateTime)+' AND '#13+
         '     (REZERV_DOLOCILA.REZERVACIJA_ID<>'+IntToStr(dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger)+
           ' OR REZERV_DOLOCILA.DOLOCILO_ID<>'+IntToStr(dmDolocila.tblDolocilaDOLOCILO_ID.AsInteger)+') AND '#13+
         '      REZERV_DOLOCILA.OBRAT_ID = '+IntToStr(dmDolocila.tblDolocilaOBRAT_ID.AsInteger)+' AND '#13+
         '      nvl(REZERV_DOLOCILA.STATUS,'' '') <> ''S'' AND '#13+
         '      INVERTI.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV_DOLOCILA.DATUM_KON-1 '#13+
         'group by INVERTI.DATUM '#13+
         ') '#13+
         'group by DATUM '#13+
         ') '#13;

    except
    end;
  end;

begin
  with dlgDolocila do
  if (dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger <> 0) then begin

    try   { kontrola ali zakup sploh obstaja za obdobje +- 7 dni ??? }
      dmSQL.Query('select distinct ZAKUP.POGODBA_ID from ZAKUP '+
                  ' where ZAKUP.POGODBA_ID = '+IntToStr(dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger) +
                    ' and ZAKUP.DATUM_DO >= '+FormatSQLDate(dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime-7) +
                    ' and ZAKUP.DATUM_OD <= '+FormatSQLDate(dmDolocila.tblDolocilaDATUM_KON.AsDateTime+7),'dbRecepc');

      if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('POGODBA_ID').AsInteger = dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger) then begin

        dmSQL.Query(KonvertSQL.Prevedi_SQL(StavekZaZakup),'dbRecepc');

        if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('KOLIKO').AsInteger < dmDolocila.tblDolocilaKOLIKO_SOB.AsInteger) then begin

          Pozor := (dmDolocila.tblDolocila.State=dsInsert) OR
                   (dmDolocila.tblDolocilaKOLIKO_SOB.AsInteger > dmDolocila.FPrejsnjeSteviloSob);
// !!!!            (dmDolocila.tblDolocilaTIP_PROSTORA.AsInteger <> dmDolocila.FPrejsnjiTipSobe);
// !!!!            (dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime < dmDolocila.FPrejsnjeObdobjeOd);
// !!!!            (dmDolocila.tblDolocilaDATUM_KON.AsDateTime > dmDolocila.FPrejsnjeObdobjeDo);

          if AppGlob.PrivilegijGlob_S_OK AND ((not StopPrebukiranZakup_prm) OR (not Pozor)) then begin
            if Prevedi_prm then
              Tekst := 'Broj rezerviranih soba više je ob broja zakupa! Nastavim ?'
            else
              Tekst := 'Število rezerviranih sob presega število zakupljenih! Nadaljujem ?';

            if MessageDlg(PrevedenTekst(Tekst),mtConfirmation, [mbYes, mbNo], 0) <> mrYes then
              ActiveControl:=edSteviloSob;
          end
          else begin
            if Prevedi_prm then
              SplosnaNapaka('Broj rezerviranih soba više je ob broja zakupa! PREBUKIRANJE NIJE DOZVOLJENO!')
            else
              SplosnaNapaka('Število rezerviranih sob presega število zakupljenih! PREBUKIRANJE NI DOVOLJENO!');
            ActiveControl:=edSteviloSob;
          end;

        end;
      end;
    except
    end;
  end;
end;

procedure TdlgDolocila.edSteviloSobExit(Sender: TObject);
begin
  with dmDolocila do
    begin
      if (tblDolocila.State=dsBrowse) OR (ModalResult=mrCancel) then Exit;

      if (tblDolocila.State=dsInsert) AND JeRazbij then begin
        if tblDolocilaKOLIKO_SOB.AsInteger >= StOsnSob_razbij then
          tblDolocilaKOLIKO_SOB.AsInteger := StOsnSob_razbij -1;
      end;


      if not PreveriSteviloSob(True) then Exit;
      if (ActiveControl=DBRadioGroup1) OR (ActiveControl=edTipProstora) then Exit;

      if tblDolocilaKOLIKO_OSEB.AsInteger = 0 then begin
        tblDolocila['KOLIKO_OSEB'] := SteviloOseb;
        tblDolocila['KOLIKO_OTROK'] := 0;
        tblDolocila['KOLIKO_OTROK_1'] := 0;
        tblDolocila['KOLIKO_OTROK_2'] := 0;
        tblDolocila['POPUST_ID']:= null;
        tblDolocila['POPUST_ID_1']:= null;
        tblDolocila['POPUST_ID_2']:= null;
        tblDolocila['POPUST_PROC']:= null;
        tblDolocila['POPUST_PROC_1']:= null;
        tblDolocila['POPUST_PROC_2']:= null;
      end;

      editOseb.Text := IntToStr(dmDolocila.tblDolocilaKOLIKO_OSEB.AsInteger -
                                dmDolocila.tblDolocilaKOLIKO_OTROK.AsInteger -
                                dmDolocila.tblDolocilaKOLIKO_OTROK_1.AsInteger -
                                dmDolocila.tblDolocilaKOLIKO_OTROK_2.AsInteger);
      PodajSkupajSob_Oseb(true);

      KontrolaZakupa;
    end;
end;

procedure TdlgDolocila.KontrolaDvojneRezervacije;
var
  Tekst : string;
begin
    if ((dmDolocila.tblDolocila.State = dsInsert) OR dmGlaveRezervacij.JeIzPonudbe) and
     (dmDolocila.tblDolocilaNAZIV_OSEBA.AsString <> '') and
     ( (dmDolocila.tblDolocilaPARTNER_ID.AsInteger = 0) OR
       ((dmDolocila.tblDolocilaPARTNER_ID.AsInteger <> 0) and
        (dmDolocila.tblDolocilaNAZIV_OSEBA.AsString <> NazivPartnerja(dmDolocila.tblDolocilaPARTNER_ID.AsInteger))) ) then begin

    if Recepcija_prm = 'CATEZ' then
      dmSQL.Query(KonvertSQL.Prevedi_SQL(
                  'select REZERVACIJA_ID, DATUM_ZAC, DATUM_KON from REZERV_DOLOCILA '+
                  ' where REZERVACIJA_ID <> '+IntToStr(dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger) +
                    ' and NAZIV_OSEBA = ''' + dmDolocila.tblDolocilaNAZIV_OSEBA.AsString + '''' +
                    ' and nvl(STATUS,'''+' '+''')<>'''+'S''' +
                    ' and DATUM_ZAC > '+FormatSQLDate(Date)) +
                    ' order by DATUM_ZAC desc','dbRecepc')
    else
      dmSQL.Query(KonvertSQL.Prevedi_SQL(
                  'select REZERVACIJA_ID, DATUM_ZAC, DATUM_KON from REZERV_DOLOCILA '+
                  ' where REZERVACIJA_ID <> '+IntToStr(dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger) +
                    ' and NAZIV_OSEBA = ''' + dmDolocila.tblDolocilaNAZIV_OSEBA.AsString + '''' +
                    ' and nvl(STATUS,'''+' '+''')<>'''+'S''' +
                    ' and DATUM_KON > '+FormatSQLDate(dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime) +
                    ' and DATUM_ZAC < '+FormatSQLDate(dmDolocila.tblDolocilaDATUM_KON.AsDateTime)),'dbRecepc');
                   { ' and DATUM_ZAC = '+FormatSQLDate(dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime) +
                    ' and DATUM_KON = '+FormatSQLDate(dmDolocila.tblDolocilaDATUM_KON.AsDateTime)),'dbRecepc');}

    if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('REZERVACIJA_ID').AsInteger <> 0) then begin

      if Prevedi_prm then
        Tekst := PrevedenTekst('Rezervacija za gosta ') + dmDolocila.tblDolocilaNAZIV_OSEBA.AsString +
                 PrevedenTekst(' i za razdoblje od ') + DateToStr(dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime) +
                 PrevedenTekst(' do ') + DateToStr(dmDolocila.tblDolocilaDATUM_KON.AsDateTime) +
                 PrevedenTekst(' veè postoji. ') + #13#10#13#10 +
                 PrevedenTekst(' Br. rezervacije: ')+IntToStr(dmSQL.SQL.FieldByName('REZERVACIJA_ID').AsInteger) +
                 PrevedenTekst(' za razdoblje od ') + DateToStr(dmSQL.SQL.FieldByName('DATUM_ZAC').AsDateTime) +
                 PrevedenTekst(' do ') + DateToStr(dmSQL.SQL.FieldByName('DATUM_KON').AsDateTime)
      else
        Tekst := PrevedenTekst('Rezervacija za gosta ') + dmDolocila.tblDolocilaNAZIV_OSEBA.AsString +
                 PrevedenTekst(' in za obdobje od ') + DateToStr(dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime) +
                 PrevedenTekst(' do ') + DateToStr(dmDolocila.tblDolocilaDATUM_KON.AsDateTime) +
                 PrevedenTekst(' že obstaja. ') + #13#10#13#10 +
                 PrevedenTekst(' Št. rezervacije: ')+IntToStr(dmSQL.SQL.FieldByName('REZERVACIJA_ID').AsInteger) +
                 PrevedenTekst(' za obdobje od ') + DateToStr(dmSQL.SQL.FieldByName('DATUM_ZAC').AsDateTime) +
                 PrevedenTekst(' do ') + DateToStr(dmSQL.SQL.FieldByName('DATUM_KON').AsDateTime);

      MessageDlg(Tekst, mtWarning, [mbOk], 0);
    end
    else if Recepcija_prm = 'HIT' then begin
      dmSQL.Query(KonvertSQL.Prevedi_SQL(

                  'select GOST.NAZIV, PRIJAVA.OBRAT_ID, PRIJAVA.DAT_PRI, PRIJAVA.DAT_ODH, PREMESTITEV.PROSTOR_ID '+
                   ' from PRIJAVA, PREMESTITEV, GOST '+
                  ' where PRIJAVA.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID '+
                    ' and PREMESTITEV.VRSTA_STORITVE = 3 '+
                    ' and PREMESTITEV.STATUS = ''A'''+
                    ' and PRIJAVA.GOST_ID = GOST.GOST_ID '+
                    ' and PRIJAVA.PRIJAVLJEN = ''D'''+
                    ' and GOST.NAZIV like ''' + dmDolocila.tblDolocilaNAZIV_OSEBA.AsString + '''' +
                    ' and DAT_ODH > '+FormatSQLDate(dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime)),'dbRecepc');

      if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('PROSTOR_ID').AsInteger <> 0) then begin

        if Prevedi_prm then
          Tekst := PrevedenTekst('Gost ') + dmDolocila.tblDolocilaNAZIV_OSEBA.AsString + #13#10#13#10 +
                   PrevedenTekst('je veè prijavljen: hotel ') +IntToStr(dmSQL.SQL.FieldByName('OBRAT_ID').AsInteger) +
                                                  ' / soba ' +IntToStr(dmSQL.SQL.FieldByName('PROSTOR_ID').AsInteger) + #13#10#13#10 +
                   PrevedenTekst('za razdoblje od ') + DateToStr(dmSQL.SQL.FieldByName('DAT_PRI').AsDateTime) +
                   PrevedenTekst(' do ') + DateToStr(dmSQL.SQL.FieldByName('DAT_ODH').AsDateTime)
        else
          Tekst := PrevedenTekst('Gost ') + dmDolocila.tblDolocilaNAZIV_OSEBA.AsString + #13#10#13#10 +
                   PrevedenTekst('je že prijavljen: hotel ') +IntToStr(dmSQL.SQL.FieldByName('OBRAT_ID').AsInteger) +
                                                 ' / soba ' +IntToStr(dmSQL.SQL.FieldByName('PROSTOR_ID').AsInteger) + #13#10#13#10 +
                   PrevedenTekst('za obdobje od ') + DateToStr(dmSQL.SQL.FieldByName('DAT_PRI').AsDateTime) +
                   PrevedenTekst(' do ') + DateToStr(dmSQL.SQL.FieldByName('DAT_ODH').AsDateTime);

        MessageDlg(Tekst, mtWarning, [mbOk], 0);
      end;
    end;
  end;
end;

procedure TdlgDolocila.edNazivGostaExit(Sender: TObject);
begin
  if ModalResult<>mrCancel then begin
    TestGost := false;
    if ActiveControl <> grdSubGost then
      grdSubGost.Visible := false;

    if dmDolocila.tblDolocila.State=dsBrowse then
      dmDolocila.tblDolocila.Edit;
    dmDolocila.tblDolocilaNAZIV_OSEBA.AsString := Trim(dmDolocila.tblDolocilaNAZIV_OSEBA.AsString);
    if not FPreskociPreverjanjeGosta then begin
      dmDolocila.PreveriGosta(True);

      if (ActiveControl <> edNazivGosta) AND (ActiveControl <> grdSubGost) then
        if not PotrdiGosta then
          ActiveControl := edNazivGosta;

      if ActiveControl <> edNazivGosta then
        KontrolaDvojneRezervacije;
    end;
  end;
end;

procedure TdlgDolocila.edTipGostaExit(Sender: TObject);
var
  NacObrac,vrstacenik:integer;
begin
  if ModalResult<>mrCancel then
    if not FIzvajamoDropDown then begin
      dmDolocila.PreveriTipGosta(True);
      if ActiveControl <> edTipGosta then
        edNazivTipaGosta.Text := NazivTipaGosta(dmDolocila.tblDolocilaTIP_GOST_ID.AsInteger, NacObrac,vrstacenik);
    end;
  FIzvajamoDropDown := False;
end;

procedure TdlgDolocila.edTipProgramExit(Sender: TObject);
var
  vrstacenik : integer;
begin
  if ModalResult<>mrCancel then
    if not FIzvajamoDropDown then begin
      dmDolocila.PreveriTipPrograma(True);
      if ActiveControl <> edTipProgram then
        edNazivTipaProg.Text := NazivTipaPrograma(dmDolocila.tblDolocilaTIP_PROGRAM_ID.AsInteger,vrstacenik);
    end;
  FIzvajamoDropDown := False;
end;

procedure TdlgDolocila.edTipProstoraExit(Sender: TObject);
begin
  if ModalResult<>mrCancel then
    if not FIzvajamoDropDown  then begin
      dmDolocila.PreveriTipProstora(True);
      if ActiveControl <> edTipProstora then
        edNazivTipaProstora.Text := NazivTipaProstora(dmDolocila.tblDolocilaOBRAT_ID.AsInteger,
                                                dmDolocila.tblDolocilaVRSTA_PROSTORA.AsInteger,dmDolocila.tblDolocilaTIP_PROSTORA.AsInteger);
    end;
  FIzvajamoDropDown := False;

  editOseb.Text := IntToStr(dmDolocila.tblDolocilaKOLIKO_OSEB.AsInteger -
                            dmDolocila.tblDolocilaKOLIKO_OTROK.AsInteger -
                            dmDolocila.tblDolocilaKOLIKO_OTROK_1.AsInteger -
                            dmDolocila.tblDolocilaKOLIKO_OTROK_2.AsInteger);
end;

procedure TdlgDolocila.edOsebExit(Sender: TObject);
begin
  dmDolocila.PreveriSteviloOseb(True,True,0);
  PodajSkupajSob_Oseb(false);
end;

procedure TdlgDolocila.editOsebExit(Sender: TObject);
var
  StOs,C : Integer;
begin
  try
    Val(editOseb.Text,StOs,C);
    if (C=0) AND (StOs>=0) then begin
      if dmDolocila.tblDolocila.State=dsBrowse then
        dmDolocila.tblDolocila.Edit;

      dmDolocila.tblDolocilaKOLIKO_OSEB.AsInteger := StOs + dmDolocila.tblDolocilaKOLIKO_OTROK.AsInteger
                                                          + dmDolocila.tblDolocilaKOLIKO_OTROK_1.AsInteger
                                                          + dmDolocila.tblDolocilaKOLIKO_OTROK_2.AsInteger;
    end
    else
      editOseb.SetFocus;
  except
    editOseb.SetFocus;
  end;

  dmDolocila.PreveriSteviloOseb(True,True,0);
  PodajSkupajSob_Oseb(false);
end;

procedure TdlgDolocila.edOtrokExit(Sender: TObject);
var
  StOs,C : Integer;
begin
  try
    Val(editOseb.Text,StOs,C);
    if C=0 then begin
      if dmDolocila.tblDolocila.State=dsBrowse then
        dmDolocila.tblDolocila.Edit;

      dmDolocila.tblDolocilaKOLIKO_OSEB.AsInteger := StOs + dmDolocila.tblDolocilaKOLIKO_OTROK.AsInteger
                                                          + dmDolocila.tblDolocilaKOLIKO_OTROK_1.AsInteger
                                                          + dmDolocila.tblDolocilaKOLIKO_OTROK_2.AsInteger;
    end
    else
      editOseb.SetFocus;
  except
    editOseb.SetFocus;
  end;

  dmDolocila.PreveriSteviloOseb(True,True,4);
  PodajSkupajSob_Oseb(false);
end;

procedure TdlgDolocila.edTipGostaKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F2 then
    begin
      btnTipGClick(Self);
      Key := 0;
    end


  {if Key = VK_F2 then
    begin
      FIzvajamoDropDown := True;
      ActiveControl := cbNazivTipaGosta;
      cbNazivTipaGosta.DropDown;
      Key := 0;
    end; }
end;

procedure TdlgDolocila.edTipProgramKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F2 then
    begin
      btnTipPClick(Self);
      Key := 0;
    end

 { if Key = VK_F2 then
    begin
      FIzvajamoDropDown := True;
      ActiveControl := cbNazivTipaPrograma;
      cbNazivTipaPrograma.DropDown;
      Key := 0;
    end; }
end;

procedure TdlgDolocila.edTipProstoraKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F2 then
    begin
      btnTipProstClick(Self);
      Key := 0;
    end

 { if Key = VK_F2 then
    begin
      FIzvajamoDropDown := True;
      ActiveControl := cbNazivTipaProstora;
      cbNazivTipaProstora.DropDown;
      Key := 0;
    end; }
end;

procedure TdlgDolocila.edPartnerKeyDown(Sender: TObject; var Key: Word;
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

                Partner := dmDolocila.tblDolocilaPARTNER_ID.AsInteger;
                if Partner = 0 then
                  OK := Glob_Partner_insert AND frmDodajPartner.VstaviPartnerja(dmDolocila.tblDolocilaOBRAT_ID.AsInteger,AppGlob.Uporabnik,Partner)
                else
                  OK := Glob_Partner_update AND frmDodajPartner.VsebinaVstaviPartnerja(dmDolocila.tblDolocilaOBRAT_ID.AsInteger,AppGlob.Uporabnik,Partner);

                if OK then begin
                  dmDolocila.tblDolocila['PARTNER_ID'] := Partner;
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
          dmDolocila.tblDolocila['PARTNER_ID'] := Partner;
          edNazivPartnerja.Text := NazivPartnerja(Partner);
        end;
      finally
        FrmPartnerSQL.Free;
        FrmPartnerSQL:=Nil;
      end;

      Key := 0;
    end;
end;

procedure TdlgDolocila.edNazivGostaKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F2 then
    begin
      grdSubGost.Visible := false;
      {ActiveControl := edGost;}
      btnGostClick(Self);
      Key := 0;
    end
  else if Key = VK_F4 then
    begin
      grdSubGost.Visible := false;
      PodatkiGostaIzSifranta;
      Key := 0;
    end
  else if Key = VK_F5 then
    begin
      grdSubGost.Visible := false;
      btnVsebGostClick(Self);
      Key := 0;
    end
  else if Key = VK_F7 then
    begin
      if (Recepcija_prm='HIT') AND (dmDolocila.tblDolocilaGOST_ID.Value <> 0) then
        ListaCRM_HOTEL(1, dmDolocila.tblDolocilaGOST_ID.Value);
      Key := 0;
    end
  else if (Key = VK_Down) AND (grdSubGost.Visible) then
    begin
      ActiveControl := grdSubGost;
    end;
end;

procedure TdlgDolocila.btnVsebGostClick(Sender: TObject);
begin
  inherited;
  if dmDolocila.tblDolocilaGOST_ID.Value <> 0 then
    dmGostiIzbira.PrikazVsebineGosta(dmDolocila.tblDolocilaGOST_ID.Value);
end;

procedure TdlgDolocila.btnSpreminjanjeClick(Sender: TObject);
begin
  if not btnSpreminjanje.Enabled then Exit;
  PoazurirajCancel;
  dlgSobeRezervacije.Spreminjanje;
  PodajSkupajSob_Oseb(false);
end;

procedure TdlgDolocila.DBGrid1KeyDown(Sender: TObject; var Key: Word;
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
      btnNovaSobaClick(Sender);
      Key := 0;
    end;
  VK_DELETE:
    begin
      btnBrisanjeSobeClick(Sender);
      Key := 0;
    end;
  VK_RETURN:
    begin
      if btnSpreminjanje.Enabled then
        btnSpreminjanjeClick(Sender)
      else
        btnNovaSobaClick(Sender);
      Key := 0;
    end;
  end;
end;

procedure TdlgDolocila.DBGrid2KeyDown(Sender: TObject; var Key: Word;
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
      btnNovaStoritevClick(Sender);
      Key := 0;
    end;
  VK_DELETE:
    begin
      btnBrisanjeStoritveClick(Sender);
      Key := 0;
    end;
  VK_RETURN:
    begin
// Igor 23.07.2013 >>
      btnSpreminjanjeStoritveClick(Sender);
// Igor 23.07.2013 <<
      Key := 0;
    end;
  end;
end;

procedure TdlgDolocila.ZascitiPanelo(Zasciti:Boolean);
begin
  gbOP.Enabled := not Zasciti;
  gbOpombe.Enabled := not Zasciti;
  gbSobe.Enabled := not Zasciti;
  gbStoritve.Enabled := not Zasciti;
  //btnCancel.Visible := not Zasciti;
  btnCancel.Enabled := true;
  btnOk.Visible := not Zasciti;
end;

procedure TdlgDolocila.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  Prostor : Integer;
begin
{  inherited;
  if Key = VK_F5 then
    with dmDolocila do
      begin
        frmIzbiraProstora.SeznamProstihSob(tblDolocilaOBRAT_ID.AsInteger,
                                           tblDolocilaVRSTA_PROSTORA.AsInteger,
                                           Prostor);
        Key := 0;
      end;}
end;

procedure TdlgDolocila.DBGrid1ColEnter(Sender: TObject);
begin
 { if btnCancel.Enabled then
    PoazurirajCancel; }
end;

procedure TdlgDolocila.PoazurirajCancel;
begin
try
  with dmDolocila do
    if tblDolocila.State<>dsBrowse then begin
      tblDolocila.Post;
      DBRadioGroup2.ReadOnly := true;
    end;
  btnCancel.Enabled := False;
except
end;
end;

function TdlgDolocila.HitraRezervacija:Boolean;
begin
  with dmGlaveRezervacij,dmDolocila do
    begin
      HitraR := true;
      { kreiramo novo rezervacijo }
      dmGlaveRezervacij.NovaRezervacija;
      dmDolocila.TekociPrikaz := tblGlaveRezervacij['REZERVACIJA_ID'];
      { poskusamo dodati nov zapis }
      Result := Dodajanje;
      if not Result then { preklic }
        begin
          tblGlaveRezervacij.Delete;
          dmDolocila.TekociPrikaz := -1;
        end
      else
        begin
          tblGlaveRezervacij.Edit;
          tblGlaveRezervacij['PARTNER_ID;NAZIV_OSEBA;SPOL;OSEBA_ID'] :=
            tblDolocila['PARTNER_ID;NAZIV_OSEBA;SPOL;OSEBA_ID'];

          if (tblDolocila['GOST_ID']<>Null) and PreveriStevilkoGosta(false) then begin
            tblGlaveRezervacij['NAS_ULICA'] := dmGosti.tblGostiNAS_ULICA.AsString;
            tblGlaveRezervacij['NAS_POSTA'] := dmGosti.tblGostiNAS_KRAJ.AsString;
            tblGlaveRezervacij['POSTA_ID'] := dmGosti.tblGostiNAS_POSTA.AsString;
            tblGlaveRezervacij['TEL'] := dmGosti.tblGostiTEL.AsString;
            tblGlaveRezervacij['FAX'] := dmGosti.tblGostiFAX.AsString;
            tblGlaveRezervacij['EMAIL'] := dmGosti.tblGostiEMAIL.AsString;
          end;

          if tblGlaveRezervacij['DAT_OPCIJA']=Null then begin
            if tblGlaveRezervacij['STATUS'] = 'Z' then
              tblGlaveRezervacij['DAT_OPCIJA'] := Date
            else if (not RezervacijaPotrjena) then begin
              if (OpcijaDni_prm <> 0) AND (tblDolocilaDATUM_ZAC.AsDateTime-OpcijaDni_prm > tblGlaveRezervacijDAT_REZERVACIJA.AsDateTime+DefOpcija_prm) then
                tblGlaveRezervacij['DAT_OPCIJA'] := tblDolocilaDATUM_ZAC.AsDateTime-OpcijaDni_prm
              else if tblGlaveRezervacijDAT_REZERVACIJA.AsDateTime+DefOpcija_prm > tblDolocilaDATUM_ZAC.AsDateTime then
                tblGlaveRezervacij['DAT_OPCIJA'] := tblDolocilaDATUM_ZAC.AsDateTime
              else
                tblGlaveRezervacij['DAT_OPCIJA'] := tblGlaveRezervacijDAT_REZERVACIJA.AsDateTime+DefOpcija_prm;
            end;
          end
          else if RezervacijaPotrjena then begin
            tblGlaveRezervacij['DAT_OPCIJA'] := Null;
          end;

          tblGlaveRezervacij.Post;
          if (tblDolocila['GOST_ID']<>Null) AND (tblDolocilaGOST_ID.Value = dmGosti.tblGostiGOST_ID.Value) AND
                                                (dmGosti.tblGostiPOPUST_ID.AsInteger <> 0) then
            dlgRezervacije.PrepisiGostPopust(dmGosti.tblGostiGOST_ID.Value,
                                             dmGosti.tblGostiPOPUST_ID.AsInteger, dmGosti.tblGostiODSTOTEK.AsFloat);

        end;
      HitraR := false;
    end;
end;

procedure TdlgDolocila.edPartnerExit(Sender: TObject);
begin
  inherited;
  edNazivPartnerja.Clear;
  if dmDolocila.PreveriPartnerja(True) and
    (dmDolocila.tblDolocilaPARTNER_ID.AsInteger>0) then
      edNazivPartnerja.Text := dmPartner.wstblPartnerNAZIV.AsString;
end;

procedure TdlgDolocila.btnPartnerClick(Sender: TObject);
var
  jezik,valuta : Integer;
  Sif,Drz : LongInt;
  Naz : string;
begin
  if ListaPartnerjev(Sif,Naz) then
    with dmDolocila do begin
      tblDolocilaPARTNER_ID.AsInteger := Sif;
      edNazivPartnerja.Text := Naz;

      Drz := DrzavaPartnerja(Sif);
      if Drz <> 0 then begin
        tblDolocila['DRZAVA_ID'] := Drz;
        edNazivDrzava.Text := NazivDrzave(dmDolocila.tblDolocilaDRZAVA_ID.AsInteger,jezik,valuta);
      end;

      if edNazivGosta.Enabled then
        ActiveControl := edNazivGosta
      else
        ActiveControl := rgSpol;
    end;
end;

procedure TdlgDolocila.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
var
  Tekst : string;

  function JeStatusOK(Status : string) : boolean;
  begin
    Result := Pos(Status, RezObveznaCenaStatusi_prm) > 0;
  end;

  function KontrolaStoritveOK : boolean;
  var
    Ok : boolean;
  begin
    Result := true;

    with dmStoritveRezervacije,dmDolocila do
      if RezObveznaCena_prm and (not BivanjeZeIzbrano(tblDolocila['REZERVACIJA_ID'],tblDolocila['DOLOCILO_ID'])) then begin
        if (Recepcija_prm = 'BLED_GHT') AND
           JeStatusOK(dmGlaveRezervacij.tblGlaveRezervacij['STATUS']) then begin
          { ( RezObveznaCenaStatusi_prm OR
            (dmGlaveRezervacij.tblGlaveRezervacij['STATUS']='P') OR
            (dmGlaveRezervacij.tblGlaveRezervacij['STATUS']='T')) then begin}

          if Prevedi_prm then
            Tekst := 'U rezervaciji nije upisana usluga i cijea. UPIS USLUGE !'
          else
            Tekst := 'V rezervaciji ni podana storitev in cena. VPIS STORITVE !';

          MessageDlg(PrevedenTekst(Tekst),mtWarning, [mbOK], 0);
          Result := false;

        end
        else begin
          if Prevedi_prm then
            Tekst := 'U rezervaciji nije upisana usluga i cijea. UPIS USLUGE ?'
          else
            Tekst := 'V rezervaciji ni podana storitev in cena. VPIS STORITVE ?';

          Result := MessageDlg(PrevedenTekst(Tekst),mtConfirmation, [mbYes, mbNo], 0) = mrNo;
        end;
      end;
  end;

  function KontrolaObrokovOK : boolean;
  var
    Ok : boolean;
  begin
    Result := true;

    dmSQL.Query('select Min(DATUM) OBR_OD, Max(DATUM) OBR_DO from PRIJAVA_OBROKI '+
                ' where REZERVACIJA_ID = '+FloatToStr(dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger) +
                  ' and DOLOCILO_ID = '+FloatToStr(dmDolocila.tblDolocilaDOLOCILO_ID.AsInteger) +
                  ' group by REZERVACIJA_ID', 'dbRecepc');

    if not dmSQL.Prazno then begin
      if (dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime <> dmSQL.SQL.FieldByName('OBR_OD').AsDateTime) OR
         (dmDolocila.tblDolocilaDATUM_KON.AsDateTime <> dmSQL.SQL.FieldByName('OBR_DO').AsDateTime) then begin

        if Prevedi_prm then
          Tekst := 'Termin rezervacije ni skladen s podanimi obroki. POPRAVI OBROKE ?'
        else
          Tekst := 'Termin rezervacije ni skladen s podanimi obroki. POPRAVI OBROKE ?';

        Result := MessageDlg(PrevedenTekst(Tekst),mtConfirmation, [mbYes, mbNo], 0) = mrNo;
      end;
    end;
  end;

begin
  if ModalResult<>mrOk then begin
    if (dmDolocila.tblDolocila['STATUS'] <> 'S') AND
       (((FDataModule.Tabela.State <> dsBrowse) and (FDataModule.Tabela.Modified)) OR
        (HitraR AND (ModalResult=mrCancel) AND (not btnCancel.Enabled))) then begin
      if Prevedi_prm then
        Tekst := 'Prekid promjena ?'
      else
        Tekst := 'Preklièem spremembe  ?';

      if  MessageDlg(PrevedenTekst(Tekst),mtConfirmation, [mbYes, mbNo], 0) <> mrYes then
        begin
          CanClose := False;
          Exit;
        end;
    end;
  {  else if (ModalResult=mrCancel) AND (not btnCancel.Enabled) AND (dmDolocila.tblDolocila['STATUS'] <> 'S') then begin
      CanClose := false;
      Exit;
    end;  }

    if (ModalResult=mrCancel) AND (not btnCancel.Enabled) AND (dmDolocila.tblDolocila['STATUS'] <> 'S') AND (Recepcija_prm = 'BLED_GHT') AND (not KontrolaStoritveOK) then begin
      CanClose := False;
      ActiveControl := DBGrid2;
      btnNovaStoritevClick(Sender);
      Exit;
    end;
  end
  else begin
    if (dmDolocila.tblDolocila['STATUS'] <> 'S') AND (not KontrolaStoritveOK) then begin
      CanClose := False;
      ActiveControl := DBGrid2;
      btnNovaStoritevClick(Sender);
      Exit;
    end;

    if (dmDolocila.tblDolocila['STATUS'] <> 'S') AND (not KontrolaObrokovOK) then begin
      CanClose := False;
      ActiveControl := DBGrid2;
      SpeedButton1Click(Sender);
      Exit;
    end;
  end;

  inherited;
end;

procedure TdlgDolocila.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  { prekinemo povezemo M-S }
  dmSobeRezervacije.sqlSobeRezervacije.Close;
  sqlStoritve.Close;
// Igor 19.12.2013 >>
  if FALSE{CenikTG_TP_PK_prm} then
    sqlCeniki.Close;
// Igor 19.12.2013 <<
end;

procedure TdlgDolocila.sqlStoritveCalcFields(DataSet: TDataSet);
var
  Cenik_ai : integer;
begin
  sqlStoritve['Naziv vrste'] := NazivVrsteStoritve(sqlStoritveVRSTA_STORITVE.AsInteger);
//    dmImena.ImeVrste[sqlStoritveVRSTA_STORITVE.AsInteger];
  sqlStoritve['Naziv storitve'] := NazivStoritve(sqlStoritveVRSTA_STORITVE.AsInteger,
                                                 sqlStoritveSTORITEV_ID.AsInteger);

  sqlStoritve['Oznaka'] := OznakaValute(sqlStoritveVALUTA_ID.AsInteger);

  sqlStoritve['Cenik'] := NazivCenika(sqlStoritvePOGODBA_ID.AsInteger);

  if sqlStoritveVRSTA_STORITVE.AsInteger > Dajatve then begin
    sqlStoritve['Koliko'] := sqlStoritveKOLICINA.AsInteger;
    if sqlStoritveOBLIKA_STORITVE.AsInteger = 1 then
      sqlStoritve['Oblika'] := Stor_traja_str
    else
      sqlStoritve['Oblika'] := Stor_kolic_str;
  end
  else if sqlStoritveVRSTA_STORITVE.AsInteger = Dajatve then begin
    sqlStoritve['Koliko'] := sqlStoritveKOLICINA.AsInteger;
    sqlStoritve['Oblika'] := '';
  end
  else begin
    sqlStoritve['Oblika'] := '';
  end;

  if sqlStoritveVRSTA_STORITVE.AsInteger >= Dajatve then begin
    if sqlStoritveNAC_OBR_STORITEV.AsInteger = 1 then
      sqlStoritve['NacObrStor'] := Prosti_rac_str
    else
      sqlStoritve['NacObrStor'] := Hotelski_rac_str;
  end;

  if sqlStoritveVRSTA_STORITVE.AsInteger >= Zdr_stor then
    sqlStoritve['Placnik_ZDR'] := sqlStoritvePLACNIK.AsString
  else
    sqlStoritve['Placnik_ZDR'] := '';

  if (sqlStoritveCENIK_AI.AsInteger <> 0) AND (sqlStoritveCENA.AsFloat <> 0) then begin
    sqlStoritve['Mark'] := '!';
    sqlStoritve['CenaStor'] := sqlStoritveCENA.AsFloat;
    if (sqlStoritveVRSTA_STORITVE.AsInteger > Dajatve) AND (sqlStoritveOBLIKA_STORITVE.AsInteger = 1) then
      sqlStoritve['CenaStor'] := sqlStoritveCENA.AsFloat * (dmDolocila.tblDolocilaDATUM_KON.AsDateTime-dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime);
  end
  else if (sqlStoritveCENA.AsFloat <> 0) then begin
    sqlStoritve['CenaStor'] := sqlStoritveCENA.AsFloat;
  end
  else
    sqlStoritve['CenaStor'] := CenaStoritveNaDan(sqlStoritvePOGODBA_ID.AsInteger,
                                             sqlStoritveOBRAT_ID.AsInteger,
                                             sqlStoritveVRSTA_STORITVE.AsInteger,
                                             sqlStoritveSTORITEV_ID.AsInteger,
                                             sqlStoritveVALUTA_ID.AsInteger,
                                             dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime,Cenik_ai);
end;

procedure TdlgDolocila.FormCreate(Sender: TObject);
begin
  inherited;

  sqlSubGost.SQL.Text := KonvertSQL.Prevedi_SQL(StavekSqlSubGost);

  if not TipPrograma_prm then begin
    Label16.Visible := false;
    edTipProgram.Visible := false;
    edNazivTipaProg.Visible := false;
    btnTipP.Visible := false;
  end;

  if not TipProdKanal_prm then begin
    Panel2.Height := 8;
    Label25.Visible := false;
    edProdKanal.Visible := false;
    edNazivProdKanal.Visible := false;
    btnProdKanal.Visible := false;
  end;

  if DefaultZaseda_prm = '' then begin
    Label3.Visible := false;
    DBRadioGroup1.Visible := false;
  end;

  pnlPromoK.Visible := PromoKoda_prm;

  pnlVP.Visible := PlahtaPosebProstori_prm;

  pnlTel.Visible := DolociloRez_Tel_prm;

  with cbObrat,dmDolocila do
    begin
      Items.Assign(RecpGlob.SeznamObratov);
      ItemIndex := PozicijaObrata(RecpGlob.TekociObrat);
    end;

  if Recepcija_prm='ZDR_DOM' then
    cbObroki.Items.Add('BOD');

  cbObroki.TabStop := Recepcija_prm <> 'PALACE';


  if (Recepcija_prm='PALACE') OR (Recepcija_prm='KRKA_ZDR') OR
     (Recepcija_prm='DOBRNA') OR (Recepcija_prm='OLIMJE') OR OpombaWellness_prm then
    GroupBox1.Visible := true
  else
    GroupBox1.Visible := false;

  if (Recepcija_prm='PALACE') OR (Recepcija_prm='KRKA_ZDR') OR
     (Recepcija_prm='DOBRNA') OR (Recepcija_prm='OLIMJE') OR (Recepcija_prm='DELFIN') then
    cbDieta.Visible := true
  else
    cbDieta.Visible := false;

// Igor 20.08.2013 >>
  if (Recepcija_prm='DELFIN') AND cbDieta.Visible then
    cbDieta.Caption := 'Obroki potrjeni';

  if (Recepcija_prm='DELFIN') then
    Label2.Caption := 'Partner';
// Igor 20.08.2013 <<


  cbStatGost.Visible := (Recepcija_prm='PALACE') OR RezStatusGosta_prm;
  Label26.Visible := (Recepcija_prm='PALACE') OR RezStatusGosta_prm;

  cbFlambe.Visible := ObdelajFlambeRez_prm AND (Recepcija_prm<>'HIT');
  cbFlambe.Caption := NazivFlambe_prm;

  Label34.Visible := Recepcija_prm='HIT';
  edOseba.Visible := Recepcija_prm='HIT';
  edNazivOseba.Visible := Recepcija_prm='HIT';

  {if (Recepcija_prm='PALACE') then begin
    cbFlambe.Visible := true;
  end
  else begin
    cbFlambe.Visible := false;
  end;}

  Label23.Visible := ((Recepcija_prm = 'CATEZ') OR (Recepcija_prm = 'LARIX') OR RezOtrok_prm) AND (not RezOtrokPopust_prm);
  edOtrok.Visible := ((Recepcija_prm = 'CATEZ') OR (Recepcija_prm = 'LARIX') OR RezOtrok_prm) AND (not RezOtrokPopust_prm);

//  gbOP = 510

  if not pnlPromoK.Visible then begin
    gbOP.Height := gbOP.Height - pnlPromoK.Height;
    Panel5.Height := Panel5.Height  - pnlPromoK.Height;
    dlgDolocila.Height := dlgDolocila.Height - pnlPromoK.Height;
  end;

  if not pnlVP.Visible then begin
    gbOP.Height := gbOP.Height - pnlVP.Height;
    Panel5.Height := Panel5.Height  - pnlVP.Height;
    dlgDolocila.Height := dlgDolocila.Height - pnlVP.Height;
  end;

  if not pnlTel.Visible then begin
    gbOP.Height := gbOP.Height - pnlTel.Height;
    Panel5.Height := Panel5.Height  - pnlTel.Height;
    dlgDolocila.Height := dlgDolocila.Height - pnlTel.Height;
  end;

  if RezOtrokPopust_prm then begin
    pnlOtroci.Visible := true;

    Label37.Visible := Recepcija_prm='BLED_GHT';
    cxDBDateEdit1.Visible := Recepcija_prm='BLED_GHT';
    cxDBDateEdit2.Visible := Recepcija_prm='BLED_GHT';
    cxDBDateEdit3.Visible := Recepcija_prm='BLED_GHT';

  end
  else begin
    pnlOtroci.Visible := false;
    gbOP.Height := gbOP.Height - pnlOtroci.Height;
    Panel5.Height := Panel5.Height  - pnlOtroci.Height;
    dlgDolocila.Height := dlgDolocila.Height - pnlOtroci.Height;
  end;

  if StatusRezervDolocilo_prm then begin
    pnlStatus.Visible := true;
  end
  else begin
    pnlStatus.Visible := false;
    gbOP.Height := gbOP.Height - pnlStatus.Height;
    Panel5.Height := Panel5.Height  - pnlStatus.Height;
    dlgDolocila.Height := dlgDolocila.Height - pnlStatus.Height;
  end;

  SpeedButton1.Visible := RezObroki_prm;


  if Prevedi_prm then begin

    cbPrvaStoritev.Items.Strings[0] := 'Doruèak';
    cbPrvaStoritev.Items.Strings[1] := 'Ruèak';
    cbPrvaStoritev.Items.Strings[2] := 'Veèera';
    cbPrvaStoritev.Items.Strings[3] := 'Noèenje';

    cbZadnjaStoritev.Items.Strings[0] := 'Doruèak';
    cbZadnjaStoritev.Items.Strings[1] := 'Ruèak';
    cbZadnjaStoritev.Items.Strings[2] := 'Veèera';
    cbZadnjaStoritev.Items.Strings[3] := 'Noèenje';

    cbObroki.Items.Strings[2] := 'HB - R';
  end;

  btnBrisiVse.Visible := BrisiVseSobe_prm;

  wwDBDateTimePicker3.Visible := Recepcija_prm='HIT';
  Label28.Visible := Recepcija_prm='HIT';

// Igor 03.06.2013 >>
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
//    cbStatus.Items.Strings[4] := 'Skupina';
    cbStatus.Items.Delete(4);
    cbStatus.Items.Delete(4);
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
// Igor 03.06.2013 <<
end;

procedure TdlgDolocila.edObdobjeOdExit(Sender: TObject);
var
  StDni : Integer;
  StDniStr : String;
  I,C : Integer;
begin
  inherited;
  if dmDolocila.tblDolocila['DATUM_ZAC'] = null then begin
    ActiveControl:=edObdobjeOd;
    Exit;
  end;

  if (dmDolocila.tblDolocila.State=dsInsert) AND
     (dmGlaveRezervacij.tblGlaveRezervacij['STATUS'] ='Z') then begin

    StDniStr := Trim(dmGlaveRezervacij.tblGlaveRezervacijSTEVILO_DNI.AsString);

    if Length(StDniStr) > 0 then begin
      I := Pos('+',StDniStr);
      if I>0 then
        StDniStr := Trim(Copy(StDniStr,1,I-1));

      Val(StDniStr,StDni,C);
      if C=0 then begin
        dmDolocila.tblDolocila['DATUM_KON'] := dmDolocila.tblDolocila['DATUM_ZAC'] + StDni;
        edDni.Text := IntToStr(StDni);
      end;
    end;

  end;

  if (dmDolocila.tblDolocila.State in [dsInsert,dsEdit]) then
    if (dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime>Date+730) then begin
      if MessageDlg(PrevedenTekst('JE LETNICA PRAVILNA ???'), mtWarning, [mbYes, mbNo], 0) <> mrYes then
        ActiveControl:=edObdobjeOd;
    end;


(*  if (dmDolocila.tblDolocila.State in [dsInsert,dsEdit]) AND (OpcijaMinDni_prm <> 0) AND Stat then begin
    if (dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime-OpcijaMinDni_prm < dmGlaveRezervacij.tblGlaveRezervacijDAT_OPCIJA.AsDateTime) then begin
      if dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime-OpcijaMinDni_prm <=  dmGlaveRezervacij.tblGlaveRezervacijDAT_REZERVACIJA.AsDateTime then begin
        MessageDlg(PrevedenTekst('Datum prihoda je manjši od minimalnega možnega datuma opcije. Vpis rezervacije ni dovoljeno!'), mtError,[mbOk],0);
        ActiveControl:=edObdobjeOd;
        Exit;
      end
      else if MessageDlg(PrevedenTekst('Datum prihoda je manjši od minimalnega možnega datuma opcije. Ali popravimo datum opcije?'), mtWarning, [mbYes, mbNo], 0) = mrYes then begin
        dmGlaveRezervacij.tblGlaveRezervacij.Edit;
        dmGlaveRezervacij.tblGlaveRezervacij['DAT_OPCIJA'] := dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime-OpcijaMinDni_prm;
        dmGlaveRezervacij.tblGlaveRezervacij.Post;
      end
      else begin
        ActiveControl:=edObdobjeOd;
        Exit;
      end;
    end;
  end;   *)

  PrikaziZasedenostSob;
end;

procedure TdlgDolocila.cbObratChange(Sender: TObject);
begin
  try
    if dmDolocila.tblDolocila.State=dsBrowse then
      dmDolocila.tblDolocila.Edit;

    dmDolocila.tblDolocila['OBRAT_ID'] := SifraObrataIzPozicije(cbObrat.ItemIndex);
  except
  end;
end;

procedure TdlgDolocila.edDniChange(Sender: TObject);
var
  StDni,C : Integer;
begin
  inherited;

  try
    Val(edDni.Text,StDni,C);
    if C=0 then begin
      if dmDolocila.tblDolocila.State=dsBrowse then
        dmDolocila.tblDolocila.Edit;

      dmDolocila.tblDolocila['DATUM_KON'] := dmDolocila.tblDolocila['DATUM_ZAC'] + StDni;
    end;
  except
  end;
end;

procedure TdlgDolocila.btnDrzavaClick(Sender: TObject);
var sifra:integer;
    naziv:string;
begin
  with dmDolocila do
    if ListaDrzav(sifra,naziv) then begin
      if dmDolocila.tblDolocila.State=dsBrowse then
        dmDolocila.tblDolocila.Edit;
      tblDolocila['DRZAVA_ID']:=sifra;
      edNazivDrzava.text:=naziv;
    end;
end;

procedure TdlgDolocila.edDrzavaExit(Sender: TObject);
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

procedure TdlgDolocila.edDrzavaKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F2 then
    begin
      btnDrzavaClick(Self);
      Key := 0;
    end
end;

procedure TdlgDolocila.btnTipGClick(Sender: TObject);
var sifra:integer;
    naziv:string;
  NacObrac,vrstacenik:integer;
begin
  if ListaTipovGosta(sifra,naziv) then begin
    if dmDolocila.tblDolocila.State=dsBrowse then
      dmDolocila.tblDolocila.Edit;
    dmDolocila.tblDolocila['TIP_GOST_ID']:=sifra;
    edNazivTipaGosta.Text := NazivTipaGosta(dmDolocila.tblDolocilaTIP_GOST_ID.AsInteger, NacObrac,vrstacenik);
  end;
end;

procedure TdlgDolocila.btnTipPClick(Sender: TObject);
var sifra,vrstacenik:integer;
    naziv:string;
begin
  if ListaTipovProgramov(dmDolocila.tblDolocilaTIP_GOST_ID.AsInteger, sifra,naziv) then begin
    if dmDolocila.tblDolocila.State=dsBrowse then
      dmDolocila.tblDolocila.Edit;
    dmDolocila.tblDolocila['TIP_PROGRAM_ID']:=sifra;
    edNazivTipaProg.Text := NazivTipaPrograma(dmDolocila.tblDolocilaTIP_PROGRAM_ID.AsInteger,vrstacenik);
  end;
end;

procedure TdlgDolocila.btnTipProstClick(Sender: TObject);
var sifra:integer;
    naziv:string;
begin
  if ListaTipovSob(dmDolocila.tblDolocilaOBRAT_ID.AsInteger,dmDolocila.tblDolocilaVRSTA_PROSTORA.AsInteger,
                   sifra,naziv) then begin
    if dmDolocila.tblDolocila.State=dsBrowse then
      dmDolocila.tblDolocila.Edit;
    dmDolocila.tblDolocila['TIP_PROSTORA']:=sifra;
    edNazivTipaProstora.Text := NazivTipaProstora(dmDolocila.tblDolocilaOBRAT_ID.AsInteger,
                                                dmDolocila.tblDolocilaVRSTA_PROSTORA.AsInteger,dmDolocila.tblDolocilaTIP_PROSTORA.AsInteger);
  end;
end;

procedure TdlgDolocila.DBGrid2Enter(Sender: TObject);
begin
  inherited;
  if dmDolocila.tblDolocila.State = dsEdit then begin
    dmDolocila.tblDolocila.Post;
    btnCancel.Enabled := False;
    PrikaziVrednostRez;
  end;
end;

procedure TdlgDolocila.DBGrid1Enter(Sender: TObject);
begin
  inherited;
  if dmDolocila.tblDolocila.State = dsEdit then begin
    dmDolocila.tblDolocila.Post;
    btnCancel.Enabled := False;
    PrikaziVrednostRez;
  end;
end;

procedure TdlgDolocila.edProdKanalExit(Sender: TObject);
begin
  if ModalResult<>mrCancel then
    if not FIzvajamoDropDown then begin
      dmDolocila.PreveriTipProdKanala(True);
      if ActiveControl <> edProdKanal then
        edNazivProdKanal.Text := NazivProdKanal(dmDolocila.tblDolocilaTIP_PK_ID.AsInteger);
    end;
  FIzvajamoDropDown := False;
end;

procedure TdlgDolocila.edProdKanalKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F2 then
    begin
      btnProdKanalClick(Self);
      Key := 0;
    end
end;

procedure TdlgDolocila.btnProdKanalClick(Sender: TObject);
var sifra:integer;
    naziv:string;
begin
  if ListaProdKanalov(dmDolocila.tblDolocilaTIP_GOST_ID.AsInteger, sifra,naziv) then begin
    if dmDolocila.tblDolocila.State=dsBrowse then
      dmDolocila.tblDolocila.Edit;
    dmDolocila.tblDolocila['TIP_PK_ID']:=sifra;
    edNazivProdKanal.Text := NazivProdKanal(dmDolocila.tblDolocilaTIP_PK_ID.AsInteger);
  end;
end;

procedure TdlgDolocila.Memo1Change(Sender: TObject);
begin
  inherited;
  if dmDolocila.tblDolocila.State=dsBrowse then
    dmDolocila.tblDolocila.Edit;
end;

procedure TdlgDolocila.Memo2Change(Sender: TObject);
begin
  inherited;
  if dmDolocila.tblDolocila.State=dsBrowse then
    dmDolocila.tblDolocila.Edit;
end;

procedure TdlgDolocila.Memo4Change(Sender: TObject);
begin
  inherited;
  if dmDolocila.tblDolocila.State=dsBrowse then
    dmDolocila.tblDolocila.Edit;
end;

procedure TdlgDolocila.DBGrid1CalcCellColors(Sender: TObject;
  Field: TField; State: TGridDrawState; Highlight: Boolean; AFont: TFont;
  ABrush: TBrush);
begin
  inherited;
  if dmSobeRezervacije.sqlSobeRezervacijeFIKSIRANA.AsInteger = 1 then
    AFont.Color := clRed;
end;

procedure TdlgDolocila.cbVrstaCChange(Sender: TObject);
begin
  if Init then Exit;

  if dmDolocila.tblDolocila.State=dsBrowse then
    dmDolocila.tblDolocila.Edit;
  dmDolocila.tblDolocilaPOGODBA_ID.AsInteger := sqlCenikiCENIK_ID.AsInteger;
end;

procedure TdlgDolocila.cbVrstaCExit(Sender: TObject);
begin
  PodajTG_TP_PK;
end;

procedure TdlgDolocila.edNazivGostaEnter(Sender: TObject);
begin
  inherited;
  TestGost := true;
end;

procedure TdlgDolocila.edNazivGostaChange(Sender: TObject);

  procedure KontrolaObstojaGosta(Tekst : string);
  var
    Len : integer;
  begin
    Len := Length(Tekst);

    if (Len>4) {and (copy(Tekst,Len-1,1) = ' ')} then begin

      sqlSubGost.Close;
      sqlSubGost.paramByName('Naz').AsString:=Tekst + '%';
      sqlSubGost.Open;
      sqlSubGostCRM.Visible := SAVA_Tocka_prm;

      if not sqlSubGost.EOF then begin
        grdSubGost.Top := edNazivGosta.Top + edNazivGosta.Height + 15; { 110;}
        grdSubGost.Left := 100;
        grdSubGost.Visible := true;
      end
      else
        grdSubGost.Visible := false;

    end
    else
      grdSubGost.Visible := false;
  end;

begin
  if TestGost then
    KontrolaObstojaGosta(edNazivGosta.Text);
end;

procedure TdlgDolocila.grdSubGostExit(Sender: TObject);
begin
  if ActiveControl <> edNazivGosta then begin
    grdSubGost.Visible := false;
    ActiveControl := edGost;
  end;
end;

procedure TdlgDolocila.grdSubGostKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  jezik,valuta : Integer;
begin
  if Key = VK_Return then
    with dmDolocila do begin
      if (Recepcija_prm='DELFIN') and (sqlSubGostPARTNER_ID.AsInteger<>0) and (tblDolocilaPARTNER_ID.AsInteger=0) then begin
        tblDolocila['PARTNER_ID'] := sqlSubGostPARTNER_ID.AsInteger;
        edNazivPartnerja.Text := NazivPartnerja(tblDolocilaPARTNER_ID.AsInteger);
      end;
      tblDolocila['GOST_ID'] := sqlSubGostGOST_ID.Value;
      tblDolocila['NAZIV_OSEBA'] := sqlSubGostNAZIV.AsString;
      tblDolocila['SPOL'] := sqlSubGostSPOL.AsString;
      tblDolocila['DRZAVA_ID'] := sqlSubGostDRZAVA_ID.AsInteger;
      edNazivDrzava.Text := NazivDrzave(dmDolocila.tblDolocilaDRZAVA_ID.AsInteger,jezik,valuta);
      //tblDolocila['STATUS_GOSTA'] := StatusGosta(tblDolocilaGOST_ID.Value);
      dmSQL.Query('SELECT STALNOST,OPOMBA '+
                  'FROM GOST WHERE GOST_ID='+FloatToStr(tblDolocilaGOST_ID.Value), 'dbRecepc');
      if not dmSQL.Prazno then begin
        tblDolocila['STATUS_GOSTA'] := dmSQL.SQL.FieldByName('STALNOST').AsInteger;
        if Trim(dmSQL.SQL.FieldByName('OPOMBA').AsString) <> '' then begin
          tblDolocilaOPOMBA.AsString := Trim(dmSQL.SQL.FieldByName('OPOMBA').AsString) + ' ' + dmDolocila.tblDolocilaOPOMBA.AsString;
          Memo1.Text := dmDolocila.tblDolocilaOPOMBA.AsString + dmDolocila.tblDol_OpombeOPOMBA2.AsString;
          {Memo1.Text := dmDolocila.tblDolocilaOPOMBA.AsString + dmDolocila.tblDolocilaOPOMBA2.AsString;}
        end;
      end;
      ActiveControl := edGost;
      PrikaziCRM_HOTEL(true);
    end;
end;

procedure TdlgDolocila.Memo1Exit(Sender: TObject);
begin
  inherited;
  if ((Recepcija_prm='PALACE') OR KopiOpombeRec_G_prm) and Memo1.Modified then
    Memo2.Lines := Memo1.Lines;

  if KopiOpombeRec_Z_prm and Memo1.Modified then
    Memo4.Lines := Memo1.Lines;
end;

procedure TdlgDolocila.Memo1Enter(Sender: TObject);
begin
  inherited;
  Memo1.Modified := false;
end;

procedure TdlgDolocila.cbObratExit(Sender: TObject);
begin
  inherited;
  PrikaziZasedenostSob;
end;

procedure TdlgDolocila.edDniExit(Sender: TObject);
begin
  inherited;
  edDniChange(Sender);
  PrikaziZasedenostSob;
end;

procedure TdlgDolocila.PrikaziCRM_HOTEL(prikazi:boolean);
var Nivo : string;
    Stanje : double;

  procedure PodajPrometGosta;
  var
    Stavek, Tekst : string;
  begin
    if MsSql then
      Stavek := 'select count(PRIJAVA.PRIJAVA_ID) as BIVANJ, '+
                '       sum(DATEDIFF(DAY, CAST(ROUND(CAST(PRIJAVA.DAT_PRI AS FLOAT),0,1) AS DATETIME),'+
                '                         CAST(ROUND(CAST(PRIJAVA.DAT_ODH AS FLOAT),0,1) AS DATETIME))) NOCI '+
                '  from PRIJAVA '+
                ' where PRIJAVA.PRIJAVLJEN<>''S'' '+
                '   and PRIJAVA.GOST_ID='+FloatToStr(dmDolocila.tblDolocilaGOST_ID.Value)
    else
      Stavek := 'select count(PRIJAVA.PRIJAVA_ID) as BIVANJ, '+
                '       sum(TRUNC(PRIJAVA.DAT_ODH)-TRUNC(PRIJAVA.DAT_PRI)) NOCI '+
                '  from PRIJAVA '+
                ' where PRIJAVA.PRIJAVLJEN<>''S'' '+
                '   and PRIJAVA.GOST_ID='+FloatToStr(dmDolocila.tblDolocilaGOST_ID.Value);

    dmSQL.Query(Stavek, 'DBRECEPC');
    if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('BIVANJ').AsInteger <> 0) then begin

      Tekst := 'Obiskov: ' + IntToStr(dmSQL.SQL.FieldByName('BIVANJ').AsInteger) + ', ' +
               'noèitev: ' + IntToStr(dmSQL.SQL.FieldByName('NOCI').AsInteger) + ';';


      if MessageDlg(PrevedenTekst('Gost ')+dmDolocila.tblDolocilaNAZIV_OSEBA.AsString+PrevedenTekst(' je ustvaril: ')+ #13#10#13#10 +
                    PrevedenTekst(Tekst)+#13#10#13#10#13#10+
                    'Potrdi prenos teksta v opombo?',mtConfirmation, [mbYes, mbNo], 0) = mrYes then begin
        dmDolocila.tblDolocilaOPOMBA.AsString := Trim(Tekst) + #13#10 + dmDolocila.tblDolocilaOPOMBA.AsString;
        Memo1.Text := dmDolocila.tblDolocilaOPOMBA.AsString + dmDolocila.tblDol_OpombeOPOMBA2.AsString;
      end;
    end;
  end;

begin
  Panel9.Visible := false;
  if SAVA_Tocka_prm AND (dmDolocila.tblDolocilaGOST_ID.AsFloat<>0) AND JeCRM_Gost(dmDolocila.tblDolocilaGOST_ID.AsFloat, Nivo, Stanje) then begin
    Panel9.Visible := true;
    lbl_R_vr.Caption := Nivo;
    lbl_K_vr.Caption := FormatFloat('##,###,##0.00', Stanje);

    if AutoCRM_opombe_prm AND prikazi then
      SpeedButton5Click(Self);
  end

  else if (Recepcija_prm='HIT') AND prikazi AND (dmDolocila.tblDolocilaGOST_ID.Value <> 0) AND ObstajaCRM_HOTEL(1, dmDolocila.tblDolocilaGOST_ID.Value) then
    ListaCRM_HOTEL(1, dmDolocila.tblDolocilaGOST_ID.Value)

  else if (Recepcija_prm='KRKA_ZDR') AND prikazi AND (dmDolocila.tblDolocilaGOST_ID.Value <> 0) then begin
    PodajPrometGosta;
  end;
end;


procedure TdlgDolocila.edOsebaKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  Sif : LongInt;
  Naz : string;
begin
  if Key = VK_F2 then
    begin
      if ListaOsebja(ID_Inspektor_prm, Sif,Naz) then
        with dmDolocila do begin
          if tblDolocila.State=dsBrowse then
            tblDolocila.Edit;
          tblDolocilaOSEBA_ID_STAT.AsInteger := Sif;
          edNazivOseba.Text := Naz;
        end;
      Key := 0;
    end;
end;

procedure TdlgDolocila.edOsebaExit(Sender: TObject);
begin
  if dmDolocila.tblDolocilaOSEBA_ID_STAT.AsInteger>0 then begin
    edNazivOseba.Text := NazivOsebja(dmDolocila.tblDolocilaOSEBA_ID_STAT.AsInteger);
    if edNazivOseba.Text='' then
      ActiveControl := edOseba;
  end;
end;

procedure TdlgDolocila.SpeedButton3Click(Sender: TObject);
begin
  if not pnlOpomba.Visible then begin
    pnlOpomba.Visible := true;
    pnlOpomba.Top := Panel1.Top + edPartner.Top + edPartner.Height;
    pnlOpomba.Left := edPartner.Left;
    pnlOpomba.Width := Panel1.Width;
    pnlOpomba.Height := 300;
    ActiveControl := Memo3;
  end
  else
    pnlOpomba.Visible := false;
end;

procedure TdlgDolocila.Memo3Exit(Sender: TObject);
begin
  pnlOpomba.Visible := false;
  ActiveControl := edPartner;
end;

procedure TdlgDolocila.Memo3Enter(Sender: TObject);
begin
  Memo3.Text := '';

  try
    dmSQL.Query(KonvertSQL.Prevedi_SQL(
                'select POGODBA.KON_OSEBA as OPIS, POGODBA.OPOMBE || POGODBA.OPOMBA2 as OPOMBA_POG '+
                 ' from POGODBA '+
                ' where POGODBA.POGODBA_ID='+IntToStr(dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger)), 'dbRecepc');

    if (not dmSQL.Prazno) then begin

      Memo3.Text := PrevedenTekst('•  POGODBA: ') + IntToStr(dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger) +
                    '  ' + dmSQL.SQL.FieldByName('OPIS').AsString +
                    #13#10#13#10;

      if TrimS(dmSQL.SQL.FieldByName('OPOMBA_POG').AsString,#13#10) <> '' then
        Memo3.Text := Memo3.Text +
                      TrimS(dmSQL.SQL.FieldByName('OPOMBA_POG').AsString,#13#10) +
                      #13#10;
    end;
  except
  end;
end;

procedure TdlgDolocila.edOtrok_1Exit(Sender: TObject);
var
  StOs,C : Integer;
begin
  if dmDolocila.tblDolocilaKOLIKO_OTROK.AsInteger < 0 then begin
    edOtrok_1.SetFocus;
    Exit;
  end
  else begin
    try
      Val(editOseb.Text,StOs,C);
      if C<>0 then begin
        editOseb.SetFocus;
        Exit;
      end;
    except
      editOseb.SetFocus;
      Exit;
    end;

    if dmDolocila.tblDolocila.State=dsBrowse then
      dmDolocila.tblDolocila.Edit;

    dmDolocila.tblDolocilaKOLIKO_OSEB.AsInteger := StOs + dmDolocila.tblDolocilaKOLIKO_OTROK.AsInteger
                                                        + dmDolocila.tblDolocilaKOLIKO_OTROK_1.AsInteger
                                                        + dmDolocila.tblDolocilaKOLIKO_OTROK_2.AsInteger;


    if dmDolocila.tblDolocilaKOLIKO_OTROK.AsInteger > 0 then begin
      edPopId_1.Enabled := true;
      if dmDolocila.tblDolocilaPOPUST_ID.AsInteger = 0 then
        edPopId_1.SetFocus;
      dmDolocila.PreveriSteviloOseb(True,True,1);
    end
    else begin
      if ActiveControl=edPopId_1 then
        ActiveControl:=cbPrvaStoritev;
      edPopId_1.Enabled := false;
      dmDolocila.tblDolocila['POPUST_ID']:= null;
      dmDolocila.tblDolocila['POPUST_PROC']:= null;
      dmDolocila.tblDolocila['POPUST_ZNES']:= null;
      DBEdit4.Visible := false;
      DBEdit4.Enabled := false;
      edNazivPop_1.Text := '';
    end;

    PodajSkupajSob_Oseb(false);
  end;
end;

procedure TdlgDolocila.edOtrok_2Exit(Sender: TObject);
var
  StOs,C : Integer;
begin
  if dmDolocila.tblDolocilaKOLIKO_OTROK_1.AsInteger < 0 then begin
    edOtrok_2.SetFocus;
    Exit;
  end
  else begin
    try
      Val(editOseb.Text,StOs,C);
      if C<>0 then begin
        editOseb.SetFocus;
        Exit;
      end;
    except
      editOseb.SetFocus;
      Exit;
    end;

    if dmDolocila.tblDolocila.State=dsBrowse then
      dmDolocila.tblDolocila.Edit;

    dmDolocila.tblDolocilaKOLIKO_OSEB.AsInteger := StOs + dmDolocila.tblDolocilaKOLIKO_OTROK.AsInteger
                                                        + dmDolocila.tblDolocilaKOLIKO_OTROK_1.AsInteger
                                                        + dmDolocila.tblDolocilaKOLIKO_OTROK_2.AsInteger;


    if dmDolocila.tblDolocilaKOLIKO_OTROK_1.AsInteger > 0 then begin
      edPopId_2.Enabled := true;
      if dmDolocila.tblDolocilaPOPUST_ID_1.AsInteger = 0 then
        edPopId_2.SetFocus;
      dmDolocila.PreveriSteviloOseb(True,True,2);
    end
    else begin
      if ActiveControl=edPopId_2 then
        ActiveControl:=cbPrvaStoritev;
      edPopId_2.Enabled := false;
      dmDolocila.tblDolocila['POPUST_ID_1']:= null;
      dmDolocila.tblDolocila['POPUST_PROC_1']:= null;
      dmDolocila.tblDolocila['POPUST_ZNES_1']:= null;
      DBEdit5.Visible := false;
      DBEdit5.Enabled := false;
      edNazivPop_2.Text := '';
    end;

    PodajSkupajSob_Oseb(false);
  end;
end;

procedure TdlgDolocila.edOtrok_3Exit(Sender: TObject);
var
  StOs,C : Integer;
begin
  if dmDolocila.tblDolocilaKOLIKO_OTROK_2.AsInteger < 0 then begin
    edOtrok_3.SetFocus;
    Exit;
  end
  else begin
    try
      Val(editOseb.Text,StOs,C);
      if C<>0 then begin
        editOseb.SetFocus;
        Exit;
      end;
    except
      editOseb.SetFocus;
      Exit;
    end;

    if dmDolocila.tblDolocila.State=dsBrowse then
      dmDolocila.tblDolocila.Edit;

    dmDolocila.tblDolocilaKOLIKO_OSEB.AsInteger := StOs + dmDolocila.tblDolocilaKOLIKO_OTROK.AsInteger
                                                        + dmDolocila.tblDolocilaKOLIKO_OTROK_1.AsInteger
                                                        + dmDolocila.tblDolocilaKOLIKO_OTROK_2.AsInteger;


    if dmDolocila.tblDolocilaKOLIKO_OTROK_2.AsInteger > 0 then begin
      edPopId_3.Enabled := true;
      if dmDolocila.tblDolocilaPOPUST_ID_2.AsInteger = 0 then
        edPopId_3.SetFocus;
      dmDolocila.PreveriSteviloOseb(True,True,3);
    end
    else begin
      if ActiveControl=edPopId_3 then
        ActiveControl:=cbPrvaStoritev;
      edPopId_3.Enabled := false;
      dmDolocila.tblDolocila['POPUST_ID_2']:= null;
      dmDolocila.tblDolocila['POPUST_PROC_2']:= null;
      dmDolocila.tblDolocila['POPUST_ZNES_2']:= null;
      DBEdit6.Visible := false;
      DBEdit6.Enabled := false;
      edNazivPop_3.Text := '';
    end;

    PodajSkupajSob_Oseb(false);
  end;
end;

procedure TdlgDolocila.OdbelajZneskovno_1(Proc : double);
begin
  DBEdit4.Visible := Proc = 0;
  DBEdit4.Enabled := Proc = 0;
  if Proc <> 0 then begin
    if dmDolocila.tblDolocila.State=dsBrowse then
      dmDolocila.tblDolocila.Edit;
    dmDolocila.tblDolocilaPOPUST_ZNES.AsFloat := 0;
  end
  else
    OsveziInPreracunajPopuste(1);
end;

procedure TdlgDolocila.OdbelajZneskovno_2(Proc : double);
begin
  DBEdit5.Visible := Proc = 0;
  DBEdit5.Enabled := Proc = 0;
  if Proc <> 0 then begin
    if dmDolocila.tblDolocila.State=dsBrowse then
      dmDolocila.tblDolocila.Edit;
    dmDolocila.tblDolocilaPOPUST_ZNES_1.AsFloat := 0;
  end
  else
    OsveziInPreracunajPopuste(2);
end;

procedure TdlgDolocila.OdbelajZneskovno_3(Proc : double);
begin
  DBEdit6.Visible := Proc = 0;
  DBEdit6.Enabled := Proc = 0;
  if Proc <> 0 then begin
    if dmDolocila.tblDolocila.State=dsBrowse then
      dmDolocila.tblDolocila.Edit;
    dmDolocila.tblDolocilaPOPUST_ZNES_2.AsFloat := 0;
  end
  else
    OsveziInPreracunajPopuste(3);
end;

procedure TdlgDolocila.edPopId_1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var sifra:integer;
    naziv:string;
    odstotek,znesek:double;
    OK : boolean;
begin
  if Key = VK_F2 then begin
    Key := 0;
    if dmDolocila.tblDolocilaPOGODBA_ID.AsInteger <> 0 then
      OK := ListaPopustov_Pog(dmDolocila.tblDolocilaPOGODBA_ID.AsInteger,dmDolocila.tblDolocilaOBRAT_ID.AsInteger,'P',sifra,naziv,odstotek,znesek)
    else
      OK := ListaPopustov(dmDolocila.tblDolocilaOBRAT_ID.AsInteger,'P',sifra,naziv,odstotek);

    if OK then begin
      if dmDolocila.tblDolocila.State=dsBrowse then
        dmDolocila.tblDolocila.Edit;

      dmDolocila.tblDolocilaPOPUST_ID.AsInteger := sifra;
      edNazivPop_1.Text:=naziv;
      dmDolocila.tblDolocilaPOPUST_PROC.AsFloat := odstotek;
      if (odstotek=0) AND (znesek<>0) then
        dmDolocila.tblDolocilaPOPUST_ZNES.AsFloat := znesek;

      OdbelajZneskovno_1(odstotek);

    end;
  end;
end;

procedure TdlgDolocila.edPopId_2KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var sifra:integer;
    naziv:string;
    odstotek,znesek:double;
    OK : boolean;
begin
  if Key = VK_F2 then begin
    Key := 0;
    if dmDolocila.tblDolocilaPOGODBA_ID.AsInteger <> 0 then
      OK := ListaPopustov_Pog(dmDolocila.tblDolocilaPOGODBA_ID.AsInteger,dmDolocila.tblDolocilaOBRAT_ID.AsInteger,'P',sifra,naziv,odstotek,znesek)
    else
      OK := ListaPopustov(dmDolocila.tblDolocilaOBRAT_ID.AsInteger,'P',sifra,naziv,odstotek);

    if OK then begin
      if dmDolocila.tblDolocila.State=dsBrowse then
        dmDolocila.tblDolocila.Edit;

      dmDolocila.tblDolocilaPOPUST_ID_1.AsInteger := sifra;
      edNazivPop_2.Text:=naziv;
      dmDolocila.tblDolocilaPOPUST_PROC_1.AsFloat := odstotek;
      if (odstotek=0) AND (znesek<>0) then
        dmDolocila.tblDolocilaPOPUST_ZNES_1.AsFloat := znesek;

      OdbelajZneskovno_2(odstotek);
    end;
  end;
end;

procedure TdlgDolocila.edPopId_3KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var sifra:integer;
    naziv:string;
    odstotek,znesek:double;
    OK : boolean;
begin
  if Key = VK_F2 then begin
    Key := 0;
    if dmDolocila.tblDolocilaPOGODBA_ID.AsInteger <> 0 then
      OK := ListaPopustov_Pog(dmDolocila.tblDolocilaPOGODBA_ID.AsInteger,dmDolocila.tblDolocilaOBRAT_ID.AsInteger,'P',sifra,naziv,odstotek,znesek)
    else
      OK := ListaPopustov(dmDolocila.tblDolocilaOBRAT_ID.AsInteger,'P',sifra,naziv,odstotek);

    if OK then begin
      if dmDolocila.tblDolocila.State=dsBrowse then
        dmDolocila.tblDolocila.Edit;

      dmDolocila.tblDolocilaPOPUST_ID_2.AsInteger := sifra;
      edNazivPop_3.Text:=naziv;
      dmDolocila.tblDolocilaPOPUST_PROC_2.AsFloat := odstotek;
      if (odstotek=0) AND (znesek<>0) then
        dmDolocila.tblDolocilaPOPUST_ZNES_2.AsFloat := znesek;
        
      OdbelajZneskovno_3(odstotek);
    end;
  end;
end;

procedure TdlgDolocila.edPopId_1Exit(Sender: TObject);
var
  odstotek : double;
begin
  if (ModalResult=mrCancel) OR (ActiveControl=editOseb) OR (ActiveControl=edOtrok_1) then
    Exit;

    with dmDolocila do begin
      if (tblDolocilaKOLIKO_OTROK.AsInteger > 0) AND (tblDolocilaPOPUST_ID.AsInteger=0) then begin
        edPopId_1.SetFocus;
      end
      else begin
        edNazivPop_1.Text := NazivPopustaVrsta_pog(dmDolocila.tblDolocilaPOGODBA_ID.AsInteger,tblDolocilaOBRAT_ID.AsInteger,'P',tblDolocilaPOPUST_ID.AsInteger, odstotek);
        if edNazivPop_1.Text = '' then
          edPopId_1.SetFocus
        else begin
          if dmDolocila.tblDolocila.State=dsBrowse then
            dmDolocila.tblDolocila.Edit;
          tblDolocilaPOPUST_PROC.AsFloat :=odstotek;
          OdbelajZneskovno_1(odstotek);
        end;
      end;
    end;
end;

procedure TdlgDolocila.edPopId_2Exit(Sender: TObject);
var
  odstotek : double;
begin
  if (ModalResult=mrCancel) OR (ActiveControl=editOseb) OR (ActiveControl=edOtrok_2) then
    Exit;

    with dmDolocila do begin
      if (tblDolocilaKOLIKO_OTROK_1.AsInteger > 0) AND (tblDolocilaPOPUST_ID_1.AsInteger=0) then begin
        edPopId_2.SetFocus;
      end
      else begin
        edNazivPop_2.Text := NazivPopustaVrsta_pog(dmDolocila.tblDolocilaPOGODBA_ID.AsInteger,tblDolocilaOBRAT_ID.AsInteger,'P',tblDolocilaPOPUST_ID_1.AsInteger, odstotek);
        if edNazivPop_2.Text = '' then
          edPopId_2.SetFocus
        else begin
          if dmDolocila.tblDolocila.State=dsBrowse then
            dmDolocila.tblDolocila.Edit;
          tblDolocilaPOPUST_PROC_1.AsFloat :=odstotek;
          OdbelajZneskovno_2(odstotek);
        end;
      end;
    end;
end;

procedure TdlgDolocila.edPopId_3Exit(Sender: TObject);
var
  odstotek : double;
begin
  if (ModalResult=mrCancel) OR (ActiveControl=editOseb) OR (ActiveControl=edOtrok_3) then
    Exit;

    with dmDolocila do begin
      if (tblDolocilaKOLIKO_OTROK_2.AsInteger > 0) AND (tblDolocilaPOPUST_ID_2.AsInteger=0) then begin
        edPopId_3.SetFocus;
      end
      else begin
        edNazivPop_3.Text := NazivPopustaVrsta_pog(dmDolocila.tblDolocilaPOGODBA_ID.AsInteger,tblDolocilaOBRAT_ID.AsInteger,'P',tblDolocilaPOPUST_ID_2.AsInteger, odstotek);
        if edNazivPop_3.Text = '' then
          edPopId_3.SetFocus
        else begin
          if dmDolocila.tblDolocila.State=dsBrowse then
            dmDolocila.tblDolocila.Edit;
          tblDolocilaPOPUST_PROC_2.AsFloat :=odstotek;
          OdbelajZneskovno_3(odstotek);
        end;
      end;
    end;
end;


procedure DolociPopust(Year : integer; var PopustID : integer);
var
  Oseb,Sob,Kapaciteta : Integer;
  DodatnoLezisce, OK, Podan : boolean;
  Stavek : string;
begin
  with dmDolocila do begin
      Kapaciteta := tblDolocilaKOLIKO_SOB.AsInteger*
                    dmTipiProstorov.KapacitetaSobe(tblDolocilaVRSTA_PROSTORA.AsInteger,tblDolocilaTIP_PROSTORA.AsInteger);
      DodatnoLezisce := tblDolocilaKOLIKO_OSEB.AsInteger>=Kapaciteta;
  end;

  PopustID := 0;
  OK := false;
  Podan := false;

  if dmDolocila.tblDolocilaPOGODBA_ID.AsInteger <> 0 then begin
    if PopustObrat_prm AND (dmDolocila.tblDolocilaOBRAT_ID.AsInteger<>0) then
      Stavek := 'SELECT P.POPUST_ID,P.ODSTOTEK,P.LETO_OD,P.LETO_DO,P.DODATNO_L '+
                ' FROM POPUST_OBRAT PO, POPUST P '+
                       ' left outer join POGODBA_POPUSTI PG on PG.POPUST_ID = P.POPUST_ID and PG.POG_REZ_ID = '+IntToStr(dmDolocila.tblDolocilaPOGODBA_ID.AsInteger)+
                ' WHERE NVL(P.NEAKTIVNO,0)<>1 AND P.VRSTA='+#39+'P'+#39+
                  ' AND P.POPUST_ID=PO.POPUST_ID AND PO.OBRAT_ID='+IntToStr(dmDolocila.tblDolocilaOBRAT_ID.AsInteger)
    else
      Stavek := 'SELECT P.POPUST_ID,P.ODSTOTEK,P.LETO_OD,P.LETO_DO,P.DODATNO_L '+
                ' FROM POPUST P left outer join POGODBA_POPUSTI PG on PG.POPUST_ID = P.POPUST_ID and PG.POG_REZ_ID = '+IntToStr(dmDolocila.tblDolocilaPOGODBA_ID.AsInteger)+
                ' WHERE NVL(P.NEAKTIVNO,0)<>1 AND P.VRSTA='+#39+'P'+#39;
  end
  else begin
    if PopustObrat_prm AND (dmDolocila.tblDolocilaOBRAT_ID.AsInteger<>0) then
      Stavek := 'SELECT P.POPUST_ID,P.ODSTOTEK,P.LETO_OD,P.LETO_DO,P.DODATNO_L '+
                ' FROM POPUST P,POPUST_OBRAT PO '+
                ' WHERE NVL(P.NEAKTIVNO,0)<>1 AND P.VRSTA='+#39+'P'+#39+
                  ' AND P.POPUST_ID=PO.POPUST_ID AND PO.OBRAT_ID='+IntToStr(dmDolocila.tblDolocilaOBRAT_ID.AsInteger)
    else
      Stavek := 'SELECT P.POPUST_ID,P.ODSTOTEK,P.LETO_OD,P.LETO_DO,P.DODATNO_L FROM POPUST P WHERE NVL(P.NEAKTIVNO,0)<>1 AND P.VRSTA='+#39+'P'+#39;
  end;

  if DodatnoLezisce then
    Stavek := Stavek + ' order by P.DODATNO_L desc,P.POPUST_ID'
  else
    Stavek := Stavek + ' AND P.DODATNO_L='+#39+'N'+#39+
                       ' order by P.POPUST_ID';

   dmsql.query(Stavek,'DBRECEPC');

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


 {
  if PopustObrat_prm AND (Obrat<>0) then
    Stavek := 'SELECT P.POPUST_ID Popust, P.NAZIV Naziv, coalesce(PG.ODSTOTEK, PO.ODSTOTEK, P.ODSTOTEK) Odstotek, PG.ZNESEK '+
               ' FROM POPUST P,POPUST_OBRAT PO, POGODBA_POPUSTI PG '+
              ' WHERE coalesce(P.NEAKTIVNO,''0'')<>''1'' AND P.VRSTA='+#39+Vrsta+#39+' AND P.POPUST_ID=PO.POPUST_ID AND PO.OBRAT_ID='+IntToStr(Obrat) +
                ' AND PG.POPUST_ID=P.POPUST_ID '+
                ' AND PG.POG_REZ_ID='+IntToStr(Pog)
  else
    Stavek := 'SELECT P.POPUST_ID Popust, P.NAZIV Naziv, coalesce(PG.ODSTOTEK, P.ODSTOTEK) Odstotek, PG.ZNESEK '+
               ' FROM POPUST P, POGODBA_POPUSTI PG '+
              ' WHERE coalesce(P.NEAKTIVNO,''0'')<>''1'' AND P.VRSTA='+#39+Vrsta+#39 +
                ' AND PG.POPUST_ID=P.POPUST_ID '+
                ' AND PG.POG_REZ_ID='+IntToStr(Pog);

  dmsql.query(Stavek,'dbRecepc');

  if not dmSQL.Prazno then begin

    if izbira('Popusti','Popust;Naziv;Odstotek;Znesek',Database_ime,
             ['Naziv='+Stavek+';ORDER BY P.NAZIV;AND UPPER(P.NAZIV) LIKE ''$%'' ORDER BY P.NAZIV',
              'Popust='+Stavek+';ORDER BY P.POPUST_ID;AND P.POPUST_ID LIKE ''$%'' ORDER BY P.POPUST_ID',
              'Odstotek='+Stavek+';ORDER BY P.ODSTOTEK;AND P.ODSTOTEK LIKE ''$%'' ORDER BY P.ODSTOTEK'],
              Rezultat) then begin
      sifra:=Rezultat[0];
      naziv:=Rezultat[1];
      odstotek:=Rezultat[2];
      znesek:=Rezultat[3];
      Result:=True;
    end else begin
      sifra:=0;
      naziv:='';
      odstotek:=0;
      znesek:=0;
      Result:=False;
    end;

  end
  else begin

    if PopustObrat_prm AND (Obrat<>0) then
      Stavek := 'SELECT P.POPUST_ID Popust, P.NAZIV Naziv, decode(nvl(PO.ODSTOTEK,0),0,P.ODSTOTEK,PO.ODSTOTEK) Odstotek '+
                ' FROM POPUST P,POPUST_OBRAT PO '+
                ' WHERE NVL(P.NEAKTIVNO,0)<>1 AND P.VRSTA='+#39+Vrsta+#39+' AND P.POPUST_ID=PO.POPUST_ID AND PO.OBRAT_ID='+IntToStr(Obrat)
    else
      Stavek := 'SELECT P.POPUST_ID Popust, P.NAZIV Naziv, P.ODSTOTEK Odstotek FROM POPUST P WHERE NVL(P.NEAKTIVNO,0)<>1 AND P.VRSTA='+#39+Vrsta+#39;


    if izbira('Popusti','Popust;Naziv;Odstotek',Database_ime,
             ['Naziv='+Stavek+';ORDER BY P.NAZIV;AND UPPER(P.NAZIV) LIKE ''$%'' ORDER BY P.NAZIV',
              'Popust='+Stavek+';ORDER BY P.POPUST_ID;AND P.POPUST_ID LIKE ''$%'' ORDER BY P.POPUST_ID',
              'Odstotek='+Stavek+';ORDER BY P.ODSTOTEK;AND P.ODSTOTEK LIKE ''$%'' ORDER BY P.ODSTOTEK'],
              Rezultat) then begin
      sifra:=Rezultat[0];
      naziv:=Rezultat[1];
      odstotek:=Rezultat[2];
      znesek:=0;
      Result:=True;
    end else begin
      sifra:=0;
      naziv:='';
      odstotek:=0;
      znesek:=0;
      Result:=False;
    end;
  end;                   }


end;

procedure TdlgDolocila.cxDBDateEdit1PropertiesEditValueChanged(Sender: TObject);
var
  Year, P_id : Integer;
  odstotek : double;
  StOs,C : Integer;
begin
  inherited;

  if not dlgDolocila.Visible {.Active} then exit;

  StOs := 0;
  try
    Val(editOseb.Text,StOs,C);
  except
  end;

  if cxDBDateEdit1.EditValue=null then begin
    if dmDolocila.tblDolocila.State=dsBrowse then
      dmDolocila.tblDolocila.Edit;
    dmDolocila.tblDolocilaKOLIKO_OTROK.AsInteger := 0;
    edPopId_1.Enabled := false;
    dmDolocila.tblDolocila['POPUST_ID']:= null;
    dmDolocila.tblDolocila['POPUST_PROC']:= null;
    dmDolocila.tblDolocila['POPUST_ZNES']:= null;
    DBEdit4.Visible := false;
    DBEdit4.Enabled := false;
    edNazivPop_1.Text := '';
    dmDolocila.tblDolocilaKOLIKO_OSEB.AsInteger := StOs + dmDolocila.tblDolocilaKOLIKO_OTROK.AsInteger
                                                        + dmDolocila.tblDolocilaKOLIKO_OTROK_1.AsInteger
                                                        + dmDolocila.tblDolocilaKOLIKO_OTROK_2.AsInteger;

    Exit;
  end;

  Year := Trunc((Date-cxDBDateEdit1.EditValue)/365);

  DolociPopust(Year, P_id);
  if P_id<>0 then begin

    if dmDolocila.tblDolocila.State=dsBrowse then
      dmDolocila.tblDolocila.Edit;

    dmDolocila.tblDolocilaPOPUST_ID.AsInteger := P_ID;

    if dmDolocila.tblDolocilaKOLIKO_OTROK.AsInteger = 0 then
      dmDolocila.tblDolocilaKOLIKO_OTROK.AsInteger := 1;

    dmDolocila.tblDolocilaKOLIKO_OSEB.AsInteger := StOs + dmDolocila.tblDolocilaKOLIKO_OTROK.AsInteger
                                                        + dmDolocila.tblDolocilaKOLIKO_OTROK_1.AsInteger
                                                        + dmDolocila.tblDolocilaKOLIKO_OTROK_2.AsInteger;

    edPopId_1.Enabled := true;

    edNazivPop_1.Text := NazivPopustaVrsta_pog(dmDolocila.tblDolocilaPOGODBA_ID.AsInteger,dmDolocila.tblDolocilaOBRAT_ID.AsInteger,'P',dmDolocila.tblDolocilaPOPUST_ID.AsInteger, odstotek);
    if edNazivPop_1.Text = '' then
      edPopId_1.SetFocus
    else begin
      dmDolocila.tblDolocilaPOPUST_PROC.AsFloat :=odstotek;
      OdbelajZneskovno_1(odstotek);
     // edOtrok_1.SetFocus;
    end;
  end;
end;

procedure TdlgDolocila.cxDBDateEdit2PropertiesEditValueChanged(Sender: TObject);
var
  Year, P_id : Integer;
  odstotek : double;
  StOs,C : Integer;
begin
  inherited;

  if not dlgDolocila.Visible then exit;

  StOs := 0;
  try
    Val(editOseb.Text,StOs,C);
  except
  end;

  if cxDBDateEdit2.EditValue=null then begin
    if dmDolocila.tblDolocila.State=dsBrowse then
      dmDolocila.tblDolocila.Edit;
    dmDolocila.tblDolocilaKOLIKO_OTROK_1.AsInteger := 0;
    edPopId_2.Enabled := false;
    dmDolocila.tblDolocila['POPUST_ID_1']:= null;
    dmDolocila.tblDolocila['POPUST_PROC_1']:= null;
    dmDolocila.tblDolocila['POPUST_ZNES_1']:= null;
    DBEdit5.Visible := false;
    DBEdit5.Enabled := false;
    edNazivPop_2.Text := '';
    dmDolocila.tblDolocilaKOLIKO_OSEB.AsInteger := StOs + dmDolocila.tblDolocilaKOLIKO_OTROK.AsInteger
                                                        + dmDolocila.tblDolocilaKOLIKO_OTROK_1.AsInteger
                                                        + dmDolocila.tblDolocilaKOLIKO_OTROK_2.AsInteger;

    Exit;
  end;

  Year := Trunc((Date-cxDBDateEdit2.EditValue)/365);

  DolociPopust(Year, P_id);
  if P_id<>0 then begin

    if dmDolocila.tblDolocila.State=dsBrowse then
      dmDolocila.tblDolocila.Edit;

    dmDolocila.tblDolocilaPOPUST_ID_1.AsInteger := P_ID;

    if dmDolocila.tblDolocilaKOLIKO_OTROK_1.AsInteger = 0 then
      dmDolocila.tblDolocilaKOLIKO_OTROK_1.AsInteger := 1;

    dmDolocila.tblDolocilaKOLIKO_OSEB.AsInteger := StOs + dmDolocila.tblDolocilaKOLIKO_OTROK.AsInteger
                                                        + dmDolocila.tblDolocilaKOLIKO_OTROK_1.AsInteger
                                                        + dmDolocila.tblDolocilaKOLIKO_OTROK_2.AsInteger;

    edPopId_2.Enabled := true;

    edNazivPop_2.Text := NazivPopustaVrsta_pog(dmDolocila.tblDolocilaPOGODBA_ID.AsInteger,dmDolocila.tblDolocilaOBRAT_ID.AsInteger,'P',dmDolocila.tblDolocilaPOPUST_ID_1.AsInteger, odstotek);
    if edNazivPop_2.Text = '' then
      edPopId_2.SetFocus
    else begin
      dmDolocila.tblDolocilaPOPUST_PROC_1.AsFloat :=odstotek;
      OdbelajZneskovno_2(odstotek);
     // edOtrok_2.SetFocus;
    end;
  end;
end;

procedure TdlgDolocila.cxDBDateEdit3PropertiesEditValueChanged(Sender: TObject);
var
  Year, P_id : Integer;
  odstotek : double;
  StOs,C : Integer;
begin
  inherited;

  if not dlgDolocila.Visible then exit;

  StOs := 0;
  try
    Val(editOseb.Text,StOs,C);
  except
  end;

  if cxDBDateEdit3.EditValue=null then begin
    if dmDolocila.tblDolocila.State=dsBrowse then
      dmDolocila.tblDolocila.Edit;
    dmDolocila.tblDolocilaKOLIKO_OTROK_2.AsInteger := 0;
    edPopId_3.Enabled := false;
    dmDolocila.tblDolocila['POPUST_ID_2']:= null;
    dmDolocila.tblDolocila['POPUST_PROC_2']:= null;
    dmDolocila.tblDolocila['POPUST_ZNES_2']:= null;
    DBEdit6.Visible := false;
    DBEdit6.Enabled := false;
    edNazivPop_3.Text := '';
    dmDolocila.tblDolocilaKOLIKO_OSEB.AsInteger := StOs + dmDolocila.tblDolocilaKOLIKO_OTROK.AsInteger
                                                        + dmDolocila.tblDolocilaKOLIKO_OTROK_1.AsInteger
                                                        + dmDolocila.tblDolocilaKOLIKO_OTROK_2.AsInteger;

    Exit;
  end;

  Year := Trunc((Date-cxDBDateEdit3.EditValue)/365);

  DolociPopust(Year, P_id);
  if P_id<>0 then begin

    if dmDolocila.tblDolocila.State=dsBrowse then
      dmDolocila.tblDolocila.Edit;

    dmDolocila.tblDolocilaPOPUST_ID_2.AsInteger := P_ID;

    if dmDolocila.tblDolocilaKOLIKO_OTROK_2.AsInteger = 0 then
      dmDolocila.tblDolocilaKOLIKO_OTROK_2.AsInteger := 1;

    dmDolocila.tblDolocilaKOLIKO_OSEB.AsInteger := StOs + dmDolocila.tblDolocilaKOLIKO_OTROK.AsInteger
                                                        + dmDolocila.tblDolocilaKOLIKO_OTROK_1.AsInteger
                                                        + dmDolocila.tblDolocilaKOLIKO_OTROK_2.AsInteger;

    edPopId_3.Enabled := true;

    edNazivPop_3.Text := NazivPopustaVrsta_pog(dmDolocila.tblDolocilaPOGODBA_ID.AsInteger,dmDolocila.tblDolocilaOBRAT_ID.AsInteger,'P',dmDolocila.tblDolocilaPOPUST_ID_2.AsInteger, odstotek);
    if edNazivPop_3.Text = '' then
      edPopId_3.SetFocus
    else begin
      dmDolocila.tblDolocilaPOPUST_PROC_2.AsFloat :=odstotek;
      OdbelajZneskovno_3(odstotek);
     // edOtrok_3.SetFocus;
    end;
  end;
end;

procedure TdlgDolocila.SpeedButton1Click(Sender: TObject);
begin
  if (dmDolocila.tblDolocila.State = dsEdit) OR (dmDolocila.JeKopija AND RezObroki_prm) then begin
    if dmDolocila.tblDolocila.State = dsEdit then
      dmDolocila.tblDolocila.Post;
    btnCancel.Enabled := False;
    PrikaziVrednostRez;
  end;

  try
    if dlgRezerv_obroki = nil then begin
      dlgRezerv_obroki:=TdlgRezerv_obroki.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('dlgRezerv_obroki');
      Prevedi_formo(18, dlgRezerv_obroki);
    end;

    dlgRezerv_obroki.ShowModal;
  finally
    dlgRezerv_obroki.Free;
    dlgRezerv_obroki:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TdlgDolocila.grdSubGostCalcCellColors(Sender: TObject;
  Field: TField; State: TGridDrawState; Highlight: Boolean; AFont: TFont;
  ABrush: TBrush);
begin
  if SAVA_Tocka_prm then
    if Trim(sqlSubGostCRM.AsString) <> '' then begin
      AFont.Color := clGreen;
    end;
end;

procedure TdlgDolocila.SpeedButton5Click(Sender: TObject);
var Nivo : string;
    Stanje : double;
begin
  if SAVA_Tocka_prm AND (dmDolocila.tblDolocilaGOST_ID.AsFloat<>0) AND JeCRM_Gost(dmDolocila.tblDolocilaGOST_ID.AsFloat, Nivo, Stanje) then
    try
      if frmOpombeCRMGost = nil then begin
         frmOpombeCRMGost:=TfrmOpombeCRMGost.create(self);
         Prevedi_formo(11, frmOpombeCRMGost);
      end;

      frmOpombeCRMGost.PrikaziOpombeCRMGosta(dmDolocila.tblDolocilaGOST_ID.AsFloat, 1);
    finally
      frmOpombeCRMGost.Free;
      frmOpombeCRMGost:=Nil;
    end;
end;

procedure TdlgDolocila.DBRadioGroup2Change(Sender: TObject);
begin
  inherited;
  if dmDolocila.tblDolocila.State=dsInsert then
    dmDolocila.tblDolocilaTIP_PROSTORA.AsInteger := 0;
end;

// Igor 23.05.2013 >>
procedure TdlgDolocila.edOpcijaChange(Sender: TObject);
begin
  if (dmDolocila.tblDolocila.State in [dsInsert,dsEdit]) AND
     (edOpcija.Text = '  .  .    ') then
    dmDolocila.tblDolocila['DAT_OPCIJA'] := null;
end;

procedure TdlgDolocila.edOpcijaExit(Sender: TObject);
begin
  if (dmDolocila.tblDolocila.State in [dsInsert,dsEdit]) AND
     (dmDolocila.tblDolocila['DAT_OPCIJA'] <> null) then
    if (dmDolocila.tblDolocilaDAT_OPCIJA.AsDateTime>Date+730) OR
       (dmDolocila.tblDolocilaDAT_OPCIJA.AsDateTime<=Date) then
      if MessageDlg(PrevedenTekst('JE LETNICA PRAVILNA ???'), mtWarning, [mbYes, mbNo], 0) <> mrYes then
        ActiveControl:=edOpcija;
end;

procedure TdlgDolocila.cbStatusChange(Sender: TObject);
var
  Z : integer;
begin
  with dmDolocila,cbStatus do
    begin
      if tblDolocila.State=dsBrowse then
        tblDolocila.Edit;

      Z := Pos('Z',CrkeStatusa);
      if Z=0 then Z := 1;
      if ItemIndex = Z-1 then
        ItemIndex := 0;

      tblDolocila['STATUS_D'] := CrkeStatusa[ItemIndex+1];
      dmGlaveRezervacij.TekociStatus := tblDolocila['STATUS_D'];
    end;
end;

procedure TdlgDolocila.cbStatusExit(Sender: TObject);
var
  Tekst : string;
  I : integer;
begin
  with dmDolocila,cbStatus do
    if (tblDolocila.State <> dsInsert) AND (tblDolocila['STATUS_D'] <> FStatRez) then begin

      if Prevedi_prm then
        Tekst := 'Potvrdi promjenu statusa rezervacije'
      else
        Tekst := 'Potrdi spremembo statusa rezervacije';

      if MessageDlg(PrevedenTekst(Tekst),mtConfirmation, [mbYes, mbNo], 0) <> mrYes then begin
        tblDolocila['STATUS_D'] := FStatRez;
        dmGlaveRezervacij.TekociStatus := tblDolocila['STATUS_D'];
        I := Pos(tblDolocila['STATUS_D'],CrkeStatusa);
        if I=0 then I := 1;
        ItemIndex := I-1;
      end;
    end;


  with dmDolocila do
    begin
      if tblDolocila['DAT_OPCIJA']=Null then begin
        if tblDolocila.State=dsBrowse then
          tblDolocila.Edit;

        if not dmGlaveRezervacij.RezervacijaPotrjena then
          tblDolocila['DAT_OPCIJA'] := dmGlaveRezervacij.tblGlaveRezervacij['DAT_REZERVACIJA']+DefOpcija_prm;
      end
      else if dmGlaveRezervacij.RezervacijaPotrjena  then begin
        if tblDolocila.State=dsBrowse then
          tblDolocila.Edit;
        tblDolocila['DAT_OPCIJA'] := Null;
      end;
    end;

end;
// Igor 23.05.2013 <<

// Igor 08.10.2013 >>
procedure TdlgDolocila.DBEdit3Exit(Sender: TObject);
var
  ok : boolean;
begin
  if (ActiveControl=btnCancel) OR (dmDolocila.tblDolocilaEMAIL.AsString='') then Exit;

  dmDolocila.tblDolocilaEMAIL.AsString := dmGosti.PocistiEmail(dmDolocila.tblDolocilaEMAIL.AsString, ok);
  if not ok then begin
    ActiveControl:=DBEdit3;
    DBEdit3.SelectAll;
  end;
end;

procedure TdlgDolocila.OsveziInPreracunajPopuste(ID : integer);
var
  Params : array[0..1] of Variant;
  CenaBiv, AgPop : Double;
  OK : boolean;

  function PreracunajPopust(Znesek : double) : double;
  begin
    if CenaBiv<>0 then
      Result := 100 - (Znesek * 100 / CenaBiv)
    else
      Result := 0;
  end;

begin
  case ID of
    0 : OK := (dmDolocila.tblDolocilaPOPUST_ZNES.AsFloat <> 0) OR
              (dmDolocila.tblDolocilaPOPUST_ZNES_1.AsFloat <> 0) OR
              (dmDolocila.tblDolocilaPOPUST_ZNES_2.AsFloat <> 0);
    1 : OK := dmDolocila.tblDolocilaPOPUST_ZNES.AsFloat <> 0;
    2 : OK := dmDolocila.tblDolocilaPOPUST_ZNES_1.AsFloat <> 0;
    3 : OK := dmDolocila.tblDolocilaPOPUST_ZNES_2.AsFloat <> 0;
  end;

  if OK then begin
    Params[0] := dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger;
    Params[1] := dmDolocila.tblDolocilaDOLOCILO_ID.AsInteger;
    dmSQL.QueryPrm('select VRSTA_STORITVE, STORITEV_ID, POGODBA_ID, CENIK_AI, CENA, VALUTA_ID, AG_POPUST_ODS '+
                    ' from REZERV_STORITVE '+
                    'where VRSTA_STORITVE=3 '+
                     ' and REZERVACIJA_ID=:R_id and DOLOCILO_ID=:D_id', 'dbRecepc', Params);
    if not dmSQL.Prazno then begin
      AgPop := dmSQL.SQL.FieldByName('AG_POPUST_ODS').AsFloat;
      CenaBiv := CenaCelegaBivanjaNaDan(dmSQL.SQL.FieldByName('CENIK_AI').AsInteger,dmSQL.SQL.FieldByName('VALUTA_ID').AsInteger,
                                        dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime, dmDolocila.tblDolocilaDATUM_KON.AsDateTime);
      if AgPop<>0 then
        CenaBiv := CenaBiv * (100-AgPop) / 100;
    end
    else
      CenaBiv := 0;

    if dmDolocila.tblDolocila.State=dsBrowse then
      dmDolocila.tblDolocila.Edit;

    case ID of
      0 : begin
            if dmDolocila.tblDolocilaPOPUST_ZNES.AsFloat <> 0 then begin
              dmDolocila.tblDolocilaPOPUST_PROC.AsFloat := PreracunajPopust(dmDolocila.tblDolocilaPOPUST_ZNES.AsFloat);
            end;

            if dmDolocila.tblDolocilaPOPUST_ZNES_1.AsFloat <> 0 then begin
              dmDolocila.tblDolocilaPOPUST_PROC_1.AsFloat := PreracunajPopust(dmDolocila.tblDolocilaPOPUST_ZNES_1.AsFloat);
            end;

            if dmDolocila.tblDolocilaPOPUST_ZNES_2.AsFloat <> 0 then begin
              dmDolocila.tblDolocilaPOPUST_PROC_2.AsFloat := PreracunajPopust(dmDolocila.tblDolocilaPOPUST_ZNES_2.AsFloat);
            end;
          end;

      1 : begin
            dmDolocila.tblDolocilaPOPUST_PROC.AsFloat := PreracunajPopust(dmDolocila.tblDolocilaPOPUST_ZNES.AsFloat);
          end;
      2 : begin
            dmDolocila.tblDolocilaPOPUST_PROC_1.AsFloat := PreracunajPopust(dmDolocila.tblDolocilaPOPUST_ZNES_1.AsFloat);
          end;
      3 : begin
            dmDolocila.tblDolocilaPOPUST_PROC_2.AsFloat := PreracunajPopust(dmDolocila.tblDolocilaPOPUST_ZNES_2.AsFloat);
          end;
    end;
  end
  else begin
    if dmDolocila.tblDolocila.State=dsBrowse then
      dmDolocila.tblDolocila.Edit;
    case ID of
      1 : dmDolocila.tblDolocilaPOPUST_PROC.AsFloat := 0;
      2 : dmDolocila.tblDolocilaPOPUST_PROC_1.AsFloat := 0;
      3 : dmDolocila.tblDolocilaPOPUST_PROC_2.AsFloat := 0;
    end;
  end;
end;

procedure TdlgDolocila.DBEdit4Exit(Sender: TObject);
begin
  OsveziInPreracunajPopuste(1);
end;

procedure TdlgDolocila.DBEdit5Exit(Sender: TObject);
begin
  OsveziInPreracunajPopuste(2);
end;

procedure TdlgDolocila.DBEdit6Exit(Sender: TObject);
begin
  OsveziInPreracunajPopuste(3);
end;

end.
