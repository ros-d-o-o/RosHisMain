unit FormStat_gosti;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms,
  Dialogs, Db, StdCtrls, DBCtrls, MipsComp, Mask, ExtCtrls, Grids, DBGrids,
  Buttons, ComCtrls, Wwdatsrc, Wwdbspin, wwdbedit, Wwdotdot, Wwdbcomb,
  wwdblook, wwdbdatetimepicker, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, cxGraphics, cxLookAndFeels, cxLookAndFeelPainters,
  Vcl.Menus, cxControls, cxContainer, cxEdit, cxTextEdit, cxMemo, cxButtons,
  FloatingWindow;

type
  TfrmStat_gosti = class(TForm)
    StatusBar1: TStatusBar;
    pnlGumbi: TPanel;
    btnCancel: TBitBtn;
    btnTiskaj: TBitBtn;
    grdGosti: TDBGrid;
    pnlGlava: TPanel;
    Label3: TLabel;
    rgVrsta: TRadioGroup;
    pnlSkupaj: TPanel;
    Label7: TLabel;
    SteviloGostov: TMaskEdit;
    Label2: TLabel;
    rgStatus: TRadioGroup;
    sqlGosti: TFDQuery;
    dsGosti: TDataSource;
    sqlGostiNAZIV: TStringField;
    sqlGostiNAS_ULICA: TStringField;
    sqlGostiNAS_POSTA: TStringField;
    sqlGostiNAS_KRAJ: TStringField;
    sqlGostiSPOL: TStringField;
    sqlGostiDAT_ROJSTVA: TDateTimeField;
    sqlGostiSPOROCILA: TStringField;
    sqlGostiOZNAKA: TStringField;
    sqlGostiGOST_ID: TFloatField;
    sqlGostiBIVANJA: TFloatField;
    sqlGostiDATUM_PRI: TDateTimeField;
    sqlGostiDATUM_ODH: TDateTimeField;
    sqlGostiNAZIV_D: TStringField;
    sqlGostiPriimek_G: TStringField;
    sqlGostiIme_G: TStringField;
    sqlGostiNAZIV_S: TStringField;
    sqlGostiZNESEK: TFloatField;
    sqlGostiPOPUST: TFloatField;
    sqlGostiNOCITVE: TFloatField;
    sqlGostiPROMET_H: TFloatField;
    sqlGostiPROMET_D: TFloatField;
    sqlGostiPROMET_Z: TFloatField;
    Panel1: TPanel;
    Label14: TLabel;
    edtSearch: TEdit;
    BitBtn1: TBitBtn;
    cmbDrzava: TwwDBLookupCombo;
    sqlDrzava: TFDQuery;
    sqlDrzavaNAZIV: TStringField;
    sqlDrzavaOZNAKA: TStringField;
    sqlDrzavaDRZAVA_ID: TFloatField;
    sqlDrzavaPRIVZET_JEZIK_SK: TFloatField;
    sqlDrzavaVALUTA_ID: TFloatField;
    sqlDrzavaDRZAVA_ID_SURS: TFloatField;
    sqlDrzavaNAZIV_SURS: TStringField;
    sqlDrzavaTITULA_M: TStringField;
    sqlDrzavaTITULA_Z: TStringField;
    sqlDrzavaNAGOVOR_M: TStringField;
    sqlDrzavaNAGOVOR_Z: TStringField;
    sqlDrzavaNARODNOST: TStringField;
    cbDrzava: TCheckBox;
    Label16: TLabel;
    rgTip_gosta: TRadioGroup;
    Label19: TLabel;
    rgTip_program: TRadioGroup;
    Label27: TLabel;
    rgTip_prostora: TRadioGroup;
    Label28: TLabel;
    cmbTip_prostora: TwwDBLookupCombo;
    sqlTip_prostora: TFDQuery;
    sqlTip_prostoraTIP_PROSTOR_ID: TFloatField;
    sqlTip_prostoraNAZIV: TStringField;
    cbStoritve: TCheckBox;
    lblStoritve: TLabel;
    sqlGostiTEL: TStringField;
    sqlGostiEMAIL: TStringField;
    sqlGostiPROM_0: TFloatField;
    sqlGostiPROM_1: TFloatField;
    sqlGostiPROM_2: TFloatField;
    sqlGostiPROM_3: TFloatField;
    sqlGostiPROM_4: TFloatField;
    sqlGostiPROM_5: TFloatField;
    pnlCenik: TPanel;
    Label29: TLabel;
    rgCenik: TRadioGroup;
    sqlGostiPRIPADNOST: TStringField;
    pnlPartner: TPanel;
    Label30: TLabel;
    rgKredit: TRadioGroup;
    Label31: TLabel;
    edOdKred: TEdit;
    NazivOdKred: TEdit;
    Label33: TLabel;
    Label34: TLabel;
    edSifCeniki: TEdit;
    Label36: TLabel;
    rgProdKanal: TRadioGroup;
    sqlGostiSporocPrek: TStringField;
    pnlPonudbe: TPanel;
    Label39: TLabel;
    rgPonudbe: TRadioGroup;
    edPonudbe: TEdit;
    Label32: TLabel;
    Label38: TLabel;
    pnlPromet: TPanel;
    Label4: TLabel;
    rgRojstniDan: TRadioGroup;
    Label10: TLabel;
    EditDatumOd: TMaskEdit;
    Label6: TLabel;
    EditDatumDo: TMaskEdit;
    Label8: TLabel;
    rgZadnjeBivanje: TRadioGroup;
    Label11: TLabel;
    edLeta: TEdit;
    Edit1: TEdit;
    cbDatum: TCheckBox;
    EditDatumBivaOd: TMaskEdit;
    Label18: TLabel;
    EditDatumBivaDo: TMaskEdit;
    edDatumBivaOd: TwwDBDateTimePicker;
    Label15: TLabel;
    edDatumBivaDo: TwwDBDateTimePicker;
    cbSamoNovi: TCheckBox;
    Label9: TLabel;
    rgBivanja: TRadioGroup;
    Label12: TLabel;
    edBivaOd: TEdit;
    Label13: TLabel;
    edBivaDo: TEdit;
    Label21: TLabel;
    rgPromet: TRadioGroup;
    Label23: TLabel;
    edNocOd: TEdit;
    Label24: TLabel;
    edNocDo: TEdit;
    Label25: TLabel;
    edPromOd: TEdit;
    Label26: TLabel;
    edPromDo: TEdit;
    cbPromLetno: TCheckBox;
    Label40: TLabel;
    rgVia: TRadioGroup;
    sqlGostiST_NOCI: TFloatField;
    Label41: TLabel;
    edStNocOd: TEdit;
    Label42: TLabel;
    edStNocDo: TEdit;
    btnVsebinaGosta: TSpeedButton;
    btnPodatGosta: TSpeedButton;
    Label43: TLabel;
    rgIzloci: TRadioGroup;
    edDatumIzlociOd: TwwDBDateTimePicker;
    Label44: TLabel;
    edDatumIzlociDo: TwwDBDateTimePicker;
    Label45: TLabel;
    Label46: TLabel;
    rgSpremembe: TRadioGroup;
    Label47: TLabel;
    edDatumSpremembe: TwwDBDateTimePicker;
    edTipiG: TEdit;
    Label48: TLabel;
    edStatG: TEdit;
    Label1: TLabel;
    edTipiP: TEdit;
    Label17: TLabel;
    edTipiPK: TEdit;
    Label20: TLabel;
    pnlCRM: TPanel;
    Label37: TLabel;
    Label50: TLabel;
    rgCRM: TRadioGroup;
    rgObrazec: TRadioGroup;
    sqlGostiSPREJET_OBRAZEC: TStringField;
    sqlGostiCRM: TFloatField;
    sqlGostiSTANJE: TFloatField;
    sqlGostiNIVO_CLANSTVA: TFloatField;
    sqlGostiCRM_STATUS: TStringField;
    sqlGostiPONUDBE: TStringField;
    sqlGostiPRIIMEK: TStringField;
    sqlGostiIME: TStringField;
    sqlGostiDATUM_SPREMEMBE: TDateTimeField;
    sqlGostiOSEBA_SPREMEMBE: TStringField;
    pnlObrat: TPanel;
    Label22: TLabel;
    Label49: TLabel;
    cbDestinac: TComboBox;
    cbObrat: TComboBox;
    Label5: TLabel;
    rgSporocila: TRadioGroup;
    Label35: TLabel;
    rgEmail: TRadioGroup;
    Panel2: TPanel;
    Panel3: TPanel;
    Panel4: TPanel;
    rgDest: TRadioGroup;
    rgObrat: TRadioGroup;
    sqlGostiSPOROCILA_PREK: TStringField;
    cbClan: TCheckBox;
    edDatumClan: TwwDBDateTimePicker;
    cbPromRacuni: TCheckBox;
    sqlGostiTEL_GSM: TStringField;
    Label51: TLabel;
    rgStarost: TRadioGroup;
    Label52: TLabel;
    Label53: TLabel;
    edStarostOd: TEdit;
    edStarostDo: TEdit;
    pnlKategorij: TPanel;
    Label54: TLabel;
    Label55: TLabel;
    rgKategorija: TRadioGroup;
    edKategorij: TEdit;
    Label56: TLabel;
    rgDodStor: TRadioGroup;
    edDodStor: TEdit;
    Label57: TLabel;
    cbJeBilPrijavljen: TCheckBox;
    BitBtn2: TBitBtn;
    pnl_SMS: TROS_L_okno;
    Panel5: TPanel;
    Panel8: TPanel;
    Label59: TLabel;
    cxMemo1: TcxMemo;
    BtnOK: TBitBtn;
    BitBtn3: TBitBtn;
    procedure grdGostiEnter(Sender: TObject);
    procedure sqlGostiFilterRecord(DataSet: TDataSet; var Accept: Boolean);
    procedure EditDatumOdExit(Sender: TObject);
    procedure EditDatumDoExit(Sender: TObject);
    procedure edLetaChange(Sender: TObject);
    procedure edBivaOdChange(Sender: TObject);
    procedure edBivaDoChange(Sender: TObject);
    procedure grdGostiKeyPress(Sender: TObject; var Key: Char);
    procedure btnTiskajClick(Sender: TObject);
    procedure grdGostiTitleClick(Column: TColumn);
    procedure EditDatumBivaOdExit(Sender: TObject);
    procedure EditDatumBivaDoExit(Sender: TObject);
    procedure cbDatumClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure cmbDrzavaChange(Sender: TObject);
    procedure rgStatusClick(Sender: TObject);
    procedure rgVrstaClick(Sender: TObject);
    procedure cbDrzavaClick(Sender: TObject);
    procedure rgTip_gostaClick(Sender: TObject);
    procedure rgRojstniDanClick(Sender: TObject);
    procedure rgZadnjeBivanjeClick(Sender: TObject);
    procedure rgBivanjaClick(Sender: TObject);
    procedure sqlGostiCalcFields(DataSet: TDataSet);
    procedure edDatumBivaOdChange(Sender: TObject);
    procedure rgTip_programClick(Sender: TObject);
    procedure edNocOdChange(Sender: TObject);
    procedure edNocDoChange(Sender: TObject);
    procedure rgPrometClick(Sender: TObject);
    procedure edPromOdChange(Sender: TObject);
    procedure edPromOdExit(Sender: TObject);
    procedure edPromOdEnter(Sender: TObject);
    procedure edPromDoChange(Sender: TObject);
    procedure edPromDoEnter(Sender: TObject);
    procedure edPromDoExit(Sender: TObject);
    procedure cmbTip_prostoraChange(Sender: TObject);
    procedure rgTip_prostoraClick(Sender: TObject);
    procedure cmbTip_prostoraExit(Sender: TObject);
    procedure cbStoritveClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure edOdKredKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure rgKreditClick(Sender: TObject);
    procedure rgCenikClick(Sender: TObject);
    procedure edSifCenikiExit(Sender: TObject);
    procedure edSifCenikiKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure rgProdKanalClick(Sender: TObject);
    procedure edPonudbeKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure rgPonudbeClick(Sender: TObject);
    procedure edStNocOdChange(Sender: TObject);
    procedure edStNocDoChange(Sender: TObject);
    procedure btnVsebinaGostaClick(Sender: TObject);
    procedure btnPodatGostaClick(Sender: TObject);
    procedure rgIzlociClick(Sender: TObject);
    procedure rgSpremembeClick(Sender: TObject);
    procedure edTipiGKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edStatGKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edTipiPKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edTipiPKKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure grdGostiDrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure cbObratChange(Sender: TObject);
    procedure cbDestinacChange(Sender: TObject);
    procedure rgSporocilaClick(Sender: TObject);
    procedure rgEmailClick(Sender: TObject);
    procedure rgViaClick(Sender: TObject);
    procedure rgObrazecClick(Sender: TObject);
    procedure rgCRMClick(Sender: TObject);
    procedure rgDestClick(Sender: TObject);
    procedure rgObratClick(Sender: TObject);
    procedure cbClanClick(Sender: TObject);
    procedure rgStarostClick(Sender: TObject);
    procedure edStarostOdChange(Sender: TObject);
    procedure edStarostDoChange(Sender: TObject);
    procedure rgKategorijaClick(Sender: TObject);
    procedure edKategorijKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure rgDodStorClick(Sender: TObject);
    procedure edDodStorKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure BitBtn2Click(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
    procedure BtnOKClick(Sender: TObject);
  private
    { Private declarations }
    SeznamDestinac, SeznamObratov_plahta : TStringList;
    IzbranaDestinac,IzbraniObrat : Integer;
    OdObrata,DoObrata : LongInt;
    NizTP_Kategorije : string;

    Stavek : string;
    DatumOd,DatumDo : TDateTime;
    DatumBivaOd,DatumBivaDo : TDateTime;
    NizStatusGosta, NizTipiG, NizTipiP, NizTipiPK, NizPonudb, NizDodStor : String;
    StevGostov,
    StarostOd, StarostDo,
    Drzava,Tip_prostora,OmejitevLeta,BivaOd,BivaDo, StNocOd,StNocDo,
    NociOd,NociDo : LongInt;
    OdKreditor,DoKreditor : LongInt;
    PrometOd,PrometDo : Double;
    OpisStor,SifreStor, SifCeniki : string;
    Letos : Integer;
    procedure PostaviPregled;
    function RojstniDanOK : boolean;
    function StarostOK : boolean;
    {function ZadnjeBivanjeOK : boolean;}
    {function ObdobjeBivanjaOK : boolean;}
    function SteviloBivanjOK : boolean;
    function SteviloNocitevOK : boolean;
    function PrometOK : boolean;
    procedure PostaviStavek(ID : Integer);
    procedure NapolniGrid;
    procedure KreirajSeznamDestinac;
    procedure KreirajSeznamObratov_plahta;
  public
    { Public declarations }
    procedure ObdelajStatistiko_gostov;
  end;

var
  frmStat_gosti: TfrmStat_gosti;

implementation

uses
  DataSQL, FormQR_Stat_Gosti, UnitKonvertSQL, AppGlob, FormDelamPozor,
  AsciiStandard, Global_params, OdjavaGlob, DataObracun, StrFunc, UnitListeREC,
  UnitPrevod, DialogDodatneStoritve, DataGosti, DialogGosti, Globals, RecpGlob,
  DataKronologija, FormZgodovinaGosta, FormStylesRcp;

{$R *.DFM}

function PozicijaObrata(Obrat:Integer):Integer;
var
  I : integer;
begin
  Result := -1;
  for I:=0 to frmStat_gosti.SeznamObratov_plahta.Count-1 do
    if Integer(frmStat_gosti.SeznamObratov_plahta.Objects[I])=Obrat then
      begin
        Result := I;
        Exit;
      end;
end;

function SifraObrataIzPozicije(Pozicija:Integer):Integer;
begin
  if (Pozicija<0) or (Pozicija>=frmStat_gosti.SeznamObratov_plahta.Count) then
    Pozicija := 0;
  if frmStat_gosti.SeznamObratov_plahta.Count=0 then
    Result := 0
  else
    Result := Integer(frmStat_gosti.SeznamObratov_plahta.Objects[Pozicija]);
end;

function SifraDestinacIzPozicije(Pozicija:Integer):Integer;
begin
  if (Pozicija<0) or (Pozicija>=frmStat_gosti.SeznamDestinac.Count) then
    Pozicija := 0;
  if frmStat_gosti.SeznamDestinac.Count=0 then
    Result := 0
  else
    Result := Integer(frmStat_gosti.SeznamDestinac.Objects[Pozicija]);
end;

procedure TfrmStat_gosti.KreirajSeznamDestinac;
var
  Stavek : string;
begin
  if Assigned(SeznamDestinac) then
    SeznamDestinac.free;

  SeznamDestinac := TStringList.Create;
  SeznamDestinac.Clear;

{  if Prevedi_prm then
    SeznamDestinac.AddObject('Sve destinacije', Pointer(0))
  else
    SeznamDestinac.AddObject('Vse destinacije', Pointer(0));
}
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


procedure TfrmStat_gosti.KreirajSeznamObratov_plahta;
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

procedure TfrmStat_gosti.ObdelajStatistiko_gostov;
var
  Year, Month, Day: Word;
begin
  edtSearch.Text := '';
  pnl_SMS.visible := false;

  with dmObracun do

    IzbranaDestinac := 0;
    rgDest.Visible := RecpGlob.KontrolaPogOce_prm AND (Destinacija_prm=0);
    Label22.Visible := rgDest.Visible;
//    cbDestinac.Visible := rgDest.Visible;
    if rgDest.Visible then begin
      KreirajSeznamDestinac;
      with cbDestinac do begin
        Items.Assign(SeznamDestinac);
        ItemIndex := 0;
      end;
    end;

    with cbObrat do begin
      if rgDest.Visible then begin
        KreirajSeznamObratov_plahta;
        DropDownCount := 45;
      end
      else begin
        SeznamObratov_plahta := SeznamObratov;

        Label49.Top := Label22.Top;
        rgObrat.Top := rgDest.Top;
        cbObrat.Top := cbDestinac.Top;
        pnlObrat.Height := 28;
      end;

      Items.Assign(SeznamObratov_plahta);
      cbObrat.ItemIndex := PozicijaObrata(TekociObrat);
      IzbraniObrat := TekociObrat;
    end;

    if VecObratov_prm then begin
      pnlObrat.Visible := true;
      if (Recepcija_prm = 'PALACE') OR (Recepcija_prm = 'HIT') then
        rgObrat.ItemIndex := 1
      else
        rgObrat.ItemIndex := 0;
      rgObratClick(self);
    end
    else begin
      pnlObrat.Visible := false;
      rgObrat.ItemIndex := 1;
    end;


  rgSporocila.ItemIndex := 1;
  rgSporocila.Enabled := (Recepcija_prm='DELFIN') OR StatGosti_sporocila_prm;  // naj bo vezano na prioriteto

  Drzava := 0;
  OdKreditor := 0;

  cbClan.Checked := false;
  edDatumClan.Enabled := cbClan.Checked;
  edDatumClan.date := Date - 30;

  rgZadnjeBivanje.ItemIndex := 1;
  OmejitevLeta := 3;
  edLeta.Text := IntToStr(OmejitevLeta);

  DecodeDate(Date, Year, Month, Day);
  edDatumBivaOd.date := EncodeDate(Year-OmejitevLeta, 1, 1);
  edDatumBivaDo.date := Date;
  Letos := Year;

  {rgDatum.ItemIndex := 0;}
  DatumBivaOd := Date;
  DatumBivaDo := Date;
  EditDatumBivaOd.Text := DateToStr(DatumBivaOd);
  EditDatumBivaDo.Text := DateToStr(DatumBivaDo);

  rgIzloci.ItemIndex := 0;
  edDatumIzlociOd.date := Date;
  edDatumIzlociDo.date := Date;

  rgSpremembe.ItemIndex := 0;
  edDatumSpremembe.date := Date - 30;

  StarostOd := 0; StarostDo := 0;
  edStarostOd.Text := IntToStr(StarostOd);
  edStarostDo.Text := IntToStr(StarostDo);

  BivaOd := 0; BivaDo := 0;
  edBivaOd.Text := IntToStr(BivaOd);
  edBivaDo.Text := IntToStr(BivaDo);

  StNocOd := 0; StNocDo := 0;
  edStNocOd.Text := IntToStr(StNocOd);
  edStNocDo.Text := IntToStr(StNocDo);

  NociOd := 0; NociDo := 0;
  edNocOd.Text := IntToStr(NociOd);
  edNocDo.Text := IntToStr(NociDo);

  cbJeBilPrijavljen.Checked := Recepcija_prm='DELFIN';

  PrometOd := 0; PrometDo := 0;
  edPromOd.Text := FormatFloat('###,###,##0.00',PrometOd);
  edPromDo.Text := FormatFloat('###,###,##0.00',PrometDo);

  DatumOd := Date;
  DatumDo := Date;
  EditDatumOd.Text := DateToStr(DatumOd);
  EditDatumDo.Text := DateToStr(DatumDo);

  lblStoritve.Caption := '';

  pnlPonudbe.Visible := GostPonudba_prm;
  edPonudbe.Text := '';
  NizPonudb := '';

  BitBtn2.Visible := GostSMS_posiljanja_prm;

  pnlCRM.Visible := SAVA_Tocka_prm;

  pnlPartner.Visible := (Recepcija_prm = 'CATEZ') OR (Recepcija_prm = 'BLED_GHT') OR (Recepcija_prm = 'KRKA_ZDR');
  pnlCenik.Visible := (Recepcija_prm = 'PALACE') OR (Recepcija_prm = 'CATEZ') OR (Recepcija_prm = 'BLED_GHT') OR (Recepcija_prm = 'KRKA_ZDR');
  rgCenik.ItemIndex := 0;

  if Recepcija_prm = 'PALACE' then begin
    SifCeniki := '(999999,999995,999994,999993)';
  end
  else begin
    if Prevedi_prm then
      rgCenik.Items.Text := 'SVI'+#13+'IZABRANI'
    else
      rgCenik.Items.Text := 'VSI'+#13+'IZBRANI';
    Label29.Caption := 'Izbira pogodbe';

    SifCeniki := '';
  end;


  edOdKred.Text := '';
  NazivOdKred.Text := '';


  ActiveControl := rgVrsta;

  sqlDrzava.Open;
  sqlTip_prostora.Open;

  ShowModal;

  sqlDrzava.Close;
  sqlTip_prostora.Close;
  sqlGosti.Close;
end;

procedure TfrmStat_gosti.edStarostDoChange(Sender: TObject);
begin
  try
    StarostDo := StrToInt(edStarostDo.Text);
  except
    ActiveControl := edStarostDo;
  end;
end;

procedure TfrmStat_gosti.edStarostOdChange(Sender: TObject);
begin
  try
    StarostOd := StrToInt(edStarostOd.Text);
  except
    ActiveControl := edStarostOd;
  end;
end;

procedure TfrmStat_gosti.edStatGKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  Sif,
  Naz,NizSif,NizNaz : string;
begin
  case Key of
    VK_F2     : if ListaStatusGostaMulti(Sif,Naz,NizSif,NizNaz) then begin
                  NizStatusGosta := NizSif;
                  edStatG.Text := NizNaz;
                end;
    VK_BACK   : begin
                  NizStatusGosta := '';
                  edStatG.Text := '';
                end;
  end;
end;


procedure TfrmStat_gosti.rgStarostClick(Sender: TObject);
begin
  if rgStarost.ItemIndex = 0 then begin
    edStarostOd.Visible := false;
    edStarostDo.Visible := false;
    Label52.Visible := false;
    Label53.Visible := false;
  end
  else begin
    edStarostOd.Visible := true;
    edStarostDo.Visible := true;
    Label52.Visible := true;
    Label53.Visible := true;
  end;

  if rgStarost.ItemIndex <> 0 then
    rgStarost.Color := $0080FFFF
  else
    rgStarost.Color := clBtnFace;
end;

procedure TfrmStat_gosti.rgStatusClick(Sender: TObject);
begin
  if rgStatus.ItemIndex = 0 then begin
    edStatG.Visible := false;
    Label1.Visible := false;
    cbClan.Visible := false;
    edDatumClan.Visible := false;
  end
  else begin
    edStatG.Visible := true;
    Label1.Visible := true;
    cbClan.Visible := Recepcija_prm = 'KRKA_ZDR';
    edDatumClan.Visible := Recepcija_prm = 'KRKA_ZDR';
  end;

  if rgStatus.ItemIndex <> 0 then
    rgStatus.Color := $0080FFFF
  else
    rgStatus.Color := clBtnFace;
end;

procedure TfrmStat_gosti.rgZadnjeBivanjeClick(Sender: TObject);
begin
  if rgZadnjeBivanje.ItemIndex = 0 then begin
    edLeta.Visible := false;
    Edit1.Visible := false;
    Label11.Visible := false;

    cbDatum.Visible := false;
    edDatumBivaOd.Visible := false;
    edDatumBivaDo.Visible := false;
    Label15.Visible := false;
    cbSamoNovi.Visible := false;
  end
  else begin
    edLeta.Visible := true;
    Edit1.Visible := true;
    Label11.Visible := true;

    cbDatum.Visible := true;
    edDatumBivaOd.Visible := true;
    edDatumBivaDo.Visible := true;
    Label15.Visible := true;
    cbSamoNovi.Visible := true;
  end;

  if rgZadnjeBivanje.ItemIndex = 0 then begin
    rgIzloci.ItemIndex := 0;
    rgBivanja.ItemIndex := 0;
    rgPromet.ItemIndex := 0;
    rgKredit.ItemIndex := 0;
    rgCenik.ItemIndex := 0;
  end;

  if rgZadnjeBivanje.ItemIndex <> 1 then
    rgZadnjeBivanje.Color := $0080FFFF
  else
    rgZadnjeBivanje.Color := clBtnFace;
end;

procedure TfrmStat_gosti.rgIzlociClick(Sender: TObject);
begin
  if rgIzloci.ItemIndex = 0 then begin
    Label45.Visible := false;
    edDatumIzlociOd.Visible := false;
    edDatumIzlociDo.Visible := false;
    Label44.Visible := false;
  end
  else begin
    Label45.Visible := true;
    edDatumIzlociOd.Visible := true;
    edDatumIzlociDo.Visible := true;
    Label44.Visible := true;
  end;

  if rgIzloci.ItemIndex = 1 then
    rgZadnjeBivanje.ItemIndex := 1;

  if rgIzloci.ItemIndex <> 0 then
    rgIzloci.Color := $0080FFFF
  else
    rgIzloci.Color := clBtnFace;
end;

procedure TfrmStat_gosti.rgSpremembeClick(Sender: TObject);
begin
  if rgSpremembe.ItemIndex = 0 then begin
    Label47.Visible := false;
    edDatumSpremembe.Visible := false;
  end
  else begin
    Label47.Visible := true;
    edDatumSpremembe.Visible := true;
  end;

  if rgSpremembe.ItemIndex <> 0 then
    rgSpremembe.Color := $0080FFFF
  else
    rgSpremembe.Color := clBtnFace;
end;

procedure TfrmStat_gosti.rgRojstniDanClick(Sender: TObject);
begin
  if rgRojstniDan.ItemIndex = 0 then begin
    EditDatumOd.Visible := false;
    EditDatumDo.Visible := false;
    Label10.Visible := false;
    Label6.Visible := false;
    cbJeBilPrijavljen.Visible := false;
  end
  else begin
    EditDatumOd.Visible := true;
    EditDatumDo.Visible := true;
    Label10.Visible := true;
    Label6.Visible := true;
    cbJeBilPrijavljen.Visible := true;
  end;

  if rgRojstniDan.ItemIndex <> 0 then
    rgRojstniDan.Color := $0080FFFF
  else
    rgRojstniDan.Color := clBtnFace;
end;

procedure TfrmStat_gosti.rgBivanjaClick(Sender: TObject);
begin
  if rgBivanja.ItemIndex = 0 then begin
    edBivaOd.Visible := false;
    edBivaDo.Visible := false;
    Label12.Visible := false;
    Label13.Visible := false;

    edStNocOd.Visible := false;
    edStNocDo.Visible := false;
    Label41.Visible := false;
    Label42.Visible := false;
  end
  else begin
    edBivaOd.Visible := true;
    edBivaDo.Visible := true;
    Label12.Visible := true;
    Label13.Visible := true;

    edStNocOd.Visible := true;
    edStNocDo.Visible := true;
    Label41.Visible := true;
    Label42.Visible := true;
  end;

  if rgBivanja.ItemIndex = 1 then
    rgZadnjeBivanje.ItemIndex := 1;

  if rgBivanja.ItemIndex <> 0 then
    rgBivanja.Color := $0080FFFF
  else
    rgBivanja.Color := clBtnFace;
end;

procedure TfrmStat_gosti.rgPrometClick(Sender: TObject);
begin
  edNocOd.Visible := rgPromet.ItemIndex = 1;
  edNocDo.Visible := rgPromet.ItemIndex = 1;
  Label23.Visible := rgPromet.ItemIndex = 1;
  Label24.Visible := rgPromet.ItemIndex = 1;

  edPromOd.Visible := rgPromet.ItemIndex = 1;
  edPromDo.Visible := rgPromet.ItemIndex = 1;
  Label25.Visible := rgPromet.ItemIndex = 1;
  Label26.Visible := rgPromet.ItemIndex = 1;

  cbPromRacuni.Visible := rgPromet.ItemIndex = 1;
  cbPromLetno.Visible := rgPromet.ItemIndex = 1;

  if rgPromet.ItemIndex = 1 then
    rgZadnjeBivanje.ItemIndex := 1;

  if rgPromet.ItemIndex <> 0 then
    rgPromet.Color := $0080FFFF
  else
    rgPromet.Color := clBtnFace;
end;

function TfrmStat_gosti.RojstniDanOK : boolean;
var
  D,M,Y,
  D1,M1,Y1,
  D2,M2,Y2 : word;

  function JeBilPrijavljen : boolean;
  var
    B_od,B_do : TDateTime;
    Leto, MD,DD : word;
    I,PlusLeto : integer;
    StavekRD : string;
  begin
    Result := true;
    DecodeDate(Date, Leto,MD,DD);
    if (DatumBivaOd>DatumBivaDo) OR (Y1<Y2) then
      PlusLeto := 1
    else
      PlusLeto := 0;

    StavekRD := 'select DAT_PRI,DAT_ODH from PRIJAVA '+
                ' where GOST_ID='+FloatToStr(sqlGostiGOST_ID.Value) +
                  ' and (';

    for I:=0 to OmejitevLeta do begin
      B_od := EncodeDate(Leto,M1,D1);
      B_do := EncodeDate(Leto+PlusLeto,M2,D2);

      if I>0 then
        StavekRD := StavekRD + ' OR ';

      StavekRD := StavekRD + '( DAT_ODH>='+FormatSQLDate(B_od)+
	                        ' and trunc(DAT_PRI)<='+FormatSQLDate(B_do) +
                          ' and '+FormatSQLDate(EncodeDate(Leto, M, D))+' between trunc(DAT_PRI) and DAT_ODH '+
                             ')';

      Dec(Leto);
    end;

    StavekRD := StavekRD + ')';

    dmSQL.Query(KonvertSQL.Prevedi_SQL(StavekRD), 'dbRecepc');
    Result := (not dmSQL.Prazno);

  end;

begin
  Result := true;
  if rgRojstniDan.ItemIndex = 1 then begin

    try
      DecodeDate(sqlGostiDAT_ROJSTVA.AsDateTime, Y,M,D);
      DecodeDate(DatumOd, Y1,M1,D1);
      DecodeDate(DatumDo, Y2,M2,D2);

      if (M1=M2) AND (M1=M) then
        Result := (D >= D1) AND (D <= D2)

      else if (M >= M1) AND (M <= M2) then begin
        if M = M1 then
          Result := D >= D1
        else if M = M2 then
          Result := D <= D2
        else
          Result := true;
      end
      else
        Result := false;

      if Result and cbJeBilPrijavljen.Checked then
        Result := JeBilPrijavljen;

    except
    end;

  end;
end;

function TfrmStat_gosti.StarostOK : boolean;
var
  D,M,Y,
  Dd,Md,Yd : word;
begin
  Result := true;
  if rgStarost.ItemIndex = 1 then begin

    try
      DecodeDate(sqlGostiDAT_ROJSTVA.AsDateTime, Y,M,D);
      DecodeDate(Date, Yd,Md,Dd);

      Result := (Yd-Y >= StarostOd) AND (Yd-Y <= StarostDo);

    except
    end;

  end;
end;

{function TfrmStat_gosti.ObdobjeBivanjaOK : boolean;
var
  DB1,MB1,YB1,
  DB2,MB2,YB2,
  D1,M1,Y1,
  D2,M2,Y2 : word;

  function PrihodOK : boolean;
  begin
    Result := (MB1 < M2) OR
              ((MB1 = M2) AND (DB1 <= D2));
  end;

  function OdhodOK : boolean;
  begin
    Result := (MB2 > M1) OR
              ((MB2 = M1) AND (DB2 >= D1));
  end;

  function KontrolaDatumov(Datum_1,Datum_2 : TDateTime) : boolean;
  begin
    Result := true;
    try
      DecodeDate(Datum_1, YB1,MB1,DB1);
      DecodeDate(Datum_2, YB2,MB2,DB2);
      DecodeDate(DatumBivaOd, Y1,M1,D1);
      DecodeDate(DatumBivaDo, Y2,M2,D2);

      Result := PrihodOK AND OdhodOK;

    except
    end;
  end;

begin
  Result := true;

  if rgDatum.ItemIndex = 1 then begin
    Result := false;

    if sqlGostiBIVANJA.AsInteger = 1 then

      Result := KontrolaDatumov(sqlGostiDATUM_PRI.AsDateTime,
                                sqlGostiDATUM_ODH.AsDateTime)

    else begin
      dmSQL.Query('select trunc(DAT_PRI) as DATUM_PRI, DAT_ODH as DATUM_ODH from PRIJAVA ' +
                  'where DAT_ODH >='+FormatSQLDate(Date - (OmejitevLeta*365))+
                   ' and GOST_ID='+IntToStr(sqlGostiGOST_ID.AsInteger), 'dbRecepc');

      while (not dmSQL.SQL.EOF) AND (not Result) do begin

        Result := KontrolaDatumov(dmSQL.SQL.FieldByName('DATUM_PRI').AsDateTime,
                                  dmSQL.SQL.FieldByName('DATUM_ODH').AsDateTime);

        dmSQL.SQL.Next;
      end;

    end;
  end;
end;}

(*function TfrmStat_gosti.ZadnjeBivanjeOK : boolean;
begin
  Result := true;
  if rgZadnjeBivanje.ItemIndex = 1 then begin

    try
      if sqlGosti['DATUM_ODH'] <> Null then begin
        {Result := sqlGostiDATUM_ODH.AsDateTime >= (Date - (OmejitevLeta*365));}
        if sqlGostiDATUM_ODH.AsDateTime >= OmejitveniDatum then
          Result := true
        else
          Result := false;

        {if Result AND cbDatum.Checked then
          Result := ObdobjeBivanjaOK;}
      end
      else
        Result := false;

    except
    end;

  end;
end;*)

function TfrmStat_gosti.SteviloBivanjOK : boolean;
begin
  Result := true;
  if (rgBivanja.ItemIndex = 1) AND ((BivaOd <> 0) OR (BivaDo <> 0)) then begin

    try
      if (BivaOd <> 0) AND (BivaDo <> 0) then
        Result := (sqlGostiBIVANJA.AsInteger >= BivaOd) AND
                  (sqlGostiBIVANJA.AsInteger <= BivaDo)
      else if (BivaOd = 0) then
        Result := (sqlGostiBIVANJA.AsInteger <= BivaDo)
      else
        Result := (sqlGostiBIVANJA.AsInteger >= BivaOd);
    except
    end;

  end;

  if Result AND (rgBivanja.ItemIndex = 1) AND ((StNocOd <> 0) OR (StNocDo <> 0)) then begin

    try
      if (StNocOd <> 0) AND (StNocDo <> 0) then
        Result := (sqlGostiST_NOCI.AsInteger >= StNocOd) AND
                  (sqlGostiST_NOCI.AsInteger <= StNocDo)
      else if (StNocOd = 0) then
        Result := (sqlGostiST_NOCI.AsInteger <= StNocDo)
      else
        Result := (sqlGostiST_NOCI.AsInteger >= StNocOd);
    except
    end;

  end;
end;

function TfrmStat_gosti.SteviloNocitevOK : boolean;
begin
  Result := true;
  if (rgPromet.ItemIndex = 1) AND ((NociOd <> 0) OR (NociDo <> 0)) then begin

    try
      if (NociOd <> 0) AND (NociDo <> 0) then
        Result := (sqlGostiNOCITVE.AsInteger >= NociOd) AND
                  (sqlGostiNOCITVE.AsInteger <= NociDo)
      else if (NociOd = 0) then
        Result := (sqlGostiNOCITVE.AsInteger <= NociDo)
      else
        Result := (sqlGostiNOCITVE.AsInteger >= NociOd);
    except
    end;

  end;
end;

function TfrmStat_gosti.PrometOK : boolean;
begin
  Result := true;
  if (rgPromet.ItemIndex = 1) AND ((PrometOd <> 0) OR (PrometDo <> 0)) then begin

    try
      if cbPromLetno.Checked then begin

        if (PrometOd <> 0) AND (PrometDo <> 0) then begin
          case OmejitevLeta of
            0 : Result := (sqlGostiPROM_0.AsFloat >= PrometOd) AND
                          (sqlGostiPROM_0.AsFloat <= PrometDo);

            1 : Result := (sqlGostiPROM_0.AsFloat >= PrometOd) AND
                          (sqlGostiPROM_1.AsFloat >= PrometOd) AND
                          (sqlGostiPROM_0.AsFloat <= PrometDo) AND
                          (sqlGostiPROM_1.AsFloat <= PrometDo);

            2 : Result := (sqlGostiPROM_0.AsFloat >= PrometOd) AND
                          (sqlGostiPROM_1.AsFloat >= PrometOd) AND
                          (sqlGostiPROM_2.AsFloat >= PrometOd) AND
                          (sqlGostiPROM_0.AsFloat <= PrometDo) AND
                          (sqlGostiPROM_1.AsFloat <= PrometDo) AND
                          (sqlGostiPROM_2.AsFloat <= PrometDo);

            3 : Result := (sqlGostiPROM_0.AsFloat >= PrometOd) AND
                          (sqlGostiPROM_1.AsFloat >= PrometOd) AND
                          (sqlGostiPROM_2.AsFloat >= PrometOd) AND
                          (sqlGostiPROM_3.AsFloat >= PrometOd) AND
                          (sqlGostiPROM_0.AsFloat <= PrometDo) AND
                          (sqlGostiPROM_1.AsFloat <= PrometDo) AND
                          (sqlGostiPROM_2.AsFloat <= PrometDo) AND
                          (sqlGostiPROM_3.AsFloat <= PrometDo);

            4 : Result := (sqlGostiPROM_0.AsFloat >= PrometOd) AND
                          (sqlGostiPROM_1.AsFloat >= PrometOd) AND
                          (sqlGostiPROM_2.AsFloat >= PrometOd) AND
                          (sqlGostiPROM_3.AsFloat >= PrometOd) AND
                          (sqlGostiPROM_4.AsFloat >= PrometOd) AND
                          (sqlGostiPROM_0.AsFloat <= PrometDo) AND
                          (sqlGostiPROM_1.AsFloat <= PrometDo) AND
                          (sqlGostiPROM_2.AsFloat <= PrometDo) AND
                          (sqlGostiPROM_3.AsFloat <= PrometDo) AND
                          (sqlGostiPROM_4.AsFloat <= PrometDo);

            5 : Result := (sqlGostiPROM_0.AsFloat >= PrometOd) AND
                          (sqlGostiPROM_1.AsFloat >= PrometOd) AND
                          (sqlGostiPROM_2.AsFloat >= PrometOd) AND
                          (sqlGostiPROM_3.AsFloat >= PrometOd) AND
                          (sqlGostiPROM_4.AsFloat >= PrometOd) AND
                          (sqlGostiPROM_5.AsFloat >= PrometOd) AND
                          (sqlGostiPROM_0.AsFloat <= PrometDo) AND
                          (sqlGostiPROM_1.AsFloat <= PrometDo) AND
                          (sqlGostiPROM_2.AsFloat <= PrometDo) AND
                          (sqlGostiPROM_3.AsFloat <= PrometDo) AND
                          (sqlGostiPROM_4.AsFloat <= PrometDo) AND
                          (sqlGostiPROM_5.AsFloat <= PrometDo);
          end;
        end
        else if (PrometOd = 0) then begin
          case OmejitevLeta of
            0 : Result := (sqlGostiPROM_0.AsFloat <= PrometDo);

            1 : Result := (sqlGostiPROM_0.AsFloat <= PrometDo) AND
                          (sqlGostiPROM_1.AsFloat <= PrometDo);

            2 : Result := (sqlGostiPROM_0.AsFloat <= PrometDo) AND
                          (sqlGostiPROM_1.AsFloat <= PrometDo) AND
                          (sqlGostiPROM_2.AsFloat <= PrometDo);

            3 : Result := (sqlGostiPROM_0.AsFloat <= PrometDo) AND
                          (sqlGostiPROM_1.AsFloat <= PrometDo) AND
                          (sqlGostiPROM_2.AsFloat <= PrometDo) AND
                          (sqlGostiPROM_3.AsFloat <= PrometDo);

            4 : Result := (sqlGostiPROM_0.AsFloat <= PrometDo) AND
                          (sqlGostiPROM_1.AsFloat <= PrometDo) AND
                          (sqlGostiPROM_2.AsFloat <= PrometDo) AND
                          (sqlGostiPROM_3.AsFloat <= PrometDo) AND
                          (sqlGostiPROM_4.AsFloat <= PrometDo);

            5 : Result := (sqlGostiPROM_0.AsFloat <= PrometDo) AND
                          (sqlGostiPROM_1.AsFloat <= PrometDo) AND
                          (sqlGostiPROM_2.AsFloat <= PrometDo) AND
                          (sqlGostiPROM_3.AsFloat <= PrometDo) AND
                          (sqlGostiPROM_4.AsFloat <= PrometDo) AND
                          (sqlGostiPROM_5.AsFloat <= PrometDo);
          end;
        end
        else begin
          case OmejitevLeta of
            0 : Result := (sqlGostiPROM_0.AsFloat >= PrometOd);

            1 : Result := (sqlGostiPROM_0.AsFloat >= PrometOd) AND
                          (sqlGostiPROM_1.AsFloat >= PrometOd);

            2 : Result := (sqlGostiPROM_0.AsFloat >= PrometOd) AND
                          (sqlGostiPROM_1.AsFloat >= PrometOd) AND
                          (sqlGostiPROM_2.AsFloat >= PrometOd);

            3 : Result := (sqlGostiPROM_0.AsFloat >= PrometOd) AND
                          (sqlGostiPROM_1.AsFloat >= PrometOd) AND
                          (sqlGostiPROM_2.AsFloat >= PrometOd) AND
                          (sqlGostiPROM_3.AsFloat >= PrometOd);

            4 : Result := (sqlGostiPROM_0.AsFloat >= PrometOd) AND
                          (sqlGostiPROM_1.AsFloat >= PrometOd) AND
                          (sqlGostiPROM_2.AsFloat >= PrometOd) AND
                          (sqlGostiPROM_3.AsFloat >= PrometOd) AND
                          (sqlGostiPROM_4.AsFloat >= PrometOd);

            5 : Result := (sqlGostiPROM_0.AsFloat >= PrometOd) AND
                          (sqlGostiPROM_1.AsFloat >= PrometOd) AND
                          (sqlGostiPROM_2.AsFloat >= PrometOd) AND
                          (sqlGostiPROM_3.AsFloat >= PrometOd) AND
                          (sqlGostiPROM_4.AsFloat >= PrometOd) AND
                          (sqlGostiPROM_5.AsFloat >= PrometOd);
          end;
        end;
      end
      else begin
        if (PrometOd <> 0) AND (PrometDo <> 0) then
          Result := (sqlGostiZNESEK.AsFloat >= PrometOd) AND
                    (sqlGostiZNESEK.AsFloat <= PrometDo)
        else if (PrometOd = 0) then
          Result := (sqlGostiZNESEK.AsFloat <= PrometDo)
        else
          Result := (sqlGostiZNESEK.AsFloat >= PrometOd);
      end;
    except
    end;

  end;
end;

procedure TfrmStat_gosti.sqlGostiFilterRecord(DataSet: TDataSet;
  var Accept: Boolean);
begin
  Accept := RojstniDanOK AND StarostOK AND {ZadnjeBivanjeOK AND ObdobjeBivanjaOK AND} SteviloBivanjOK AND SteviloNocitevOK AND PrometOK;
end;

procedure TfrmStat_gosti.PostaviStavek(ID : Integer);

  procedure SestaviOmejitevObdobja;
  var
    B_od,B_do : TDateTime;
    D,M,Leto,
    D1,M1,Y1,
    D2,M2,Y2 : word;
    I,PlusLeto : integer;
  begin
    DecodeDate(Date, Leto,M,D);
    DecodeDate(DatumBivaOd, Y1,M1,D1);
    DecodeDate(DatumBivaDo, Y2,M2,D2);

    if (DatumBivaOd>DatumBivaDo) OR (Y1<Y2) then
      PlusLeto := 1
    else
      PlusLeto := 0;

    Stavek := Stavek + ' and (';

    for I:=0 to OmejitevLeta do begin
      B_od := EncodeDate(Leto,M1,D1);
      B_do := EncodeDate(Leto+PlusLeto,M2,D2);

      if I>0 then
        Stavek := Stavek + ' OR ';

      Stavek := Stavek + '(PRIJAVA.DAT_ODH>'+FormatSQLDate(B_od)+
	                 ' and trunc(PRIJAVA.DAT_PRI)<='+FormatSQLDate(B_do) + ')';

      Dec(Leto);
    end;

    Stavek := Stavek + ')';
  end;

  function PrometGostaPrijave(ID : byte) : string;
  begin
    if ID=1 then
      Result := 'select GOST_ID, '
    else
      Result := 'select GOST_ID,PRIJAVA_ID, ';

    Result := Result +
              '       Sum(ZNESEK_RACUNA) as Znesek, Sum(Popust) as Popust, '+
              '       Sum(NOCITVE) as Nocitve, Sum(PROMET_H) as Promet_H, '+
              '       Sum(PROMET_D) as Promet_D, '+
              '       Sum(PROMET_Z) as Promet_Z, '+
              '       Sum(decode(to_number(to_char(DATUM_RACUNA,''yyyy''))-'+IntToStr(Letos)+',0,ZNESEK_RACUNA,0)) as Prom_0, '+
              '       Sum(decode(to_number(to_char(DATUM_RACUNA,''yyyy''))-'+IntToStr(Letos-1)+',0,ZNESEK_RACUNA,0)) as Prom_1, '+
              '       Sum(decode(to_number(to_char(DATUM_RACUNA,''yyyy''))-'+IntToStr(Letos-2)+',0,ZNESEK_RACUNA,0)) as Prom_2, '+
              '       Sum(decode(to_number(to_char(DATUM_RACUNA,''yyyy''))-'+IntToStr(Letos-3)+',0,ZNESEK_RACUNA,0)) as Prom_3, '+
              '       Sum(decode(to_number(to_char(DATUM_RACUNA,''yyyy''))-'+IntToStr(Letos-4)+',0,ZNESEK_RACUNA,0)) as Prom_4, '+
              '       Sum(decode(sign(to_number(to_char(DATUM_RACUNA,''yyyy''))-'+IntToStr(Letos-4)+'),-1,ZNESEK_RACUNA,0)) as Prom_5 '+
              'from ( '+
              'select RACUNI.GOST_ID,RACUNI.DATUM_RACUNA,RACUNI.PRIJAVA_ID, '+
              {'select RACUNI.GOST_ID,RACUNI.OBRAT_ID, '+}
              '       RACUNI.ZNESEK_RACUNA-RACUNI.DOLG_RACUNA as ZNESEK_RACUNA, '+
              '       (nvl(RACUNI.VR_PROC_POPUST_1,0)+nvl(RACUNI.VR_PROC_POPUST_2,0)+ '+
              '        nvl(RACUNI.VR_PROC_POPUST_3,0)+nvl(RACUNI.VR_PROC_POPUST_4,0)+ '+
              '        nvl(RACUNI.ZNESEK_POPUST_1,0)+nvl(RACUNI.ZNESEK_POPUST_2,0)+ '+
              '        nvl(RACUNI.ZNESEK_POPUST_3,0)+nvl(RACUNI.ZNESEK_POPUST_4,0)) as Popust, '+
              '       nvl(S.NOCITVE,0) as NOCITVE, nvl(S.PROMET_H,0) as PROMET_H, '+
              '       nvl(S.PROMET_D,0)+nvl(S.PROMET_G,0) as PROMET_D, '+
              '       nvl(S.PROMET_ZS,0)+nvl(S.PROMET_Z,0) as PROMET_Z '+
              'from RACUNI, '+
              '  (select RACUN_STORITVE.RACUN_ID,RACUN_STORITVE.RACUN_ZAP, '+
              '          sum(decode(RACUN_STORITVE.VRSTA_STORITVE,3,RACUN_STORITVE.KOLICINA,0)) as Nocitve, '+
              '          sum(decode(RACUN_STORITVE.VRSTA_STORITVE,3,RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT,0)) as Promet_H, '+
              '          sum(decode(RACUN_STORITVE.VRSTA_STORITVE,5,RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT,0)) as Promet_D, '+
              '          sum(decode(RACUN_STORITVE.VRSTA_STORITVE,6,RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT,0)) as Promet_ZS, '+
              '          sum(decode(RACUN_STORITVE.VRSTA_STORITVE,7,RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT,0)) as Promet_Z, '+
//          			 sum(case RACUN_STORITVE.VRSTA_STORITVE when 6 then RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT
//                                                                        when 11 then RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT else 0 end) as Promet_ZS,
//          			 sum(case RACUN_STORITVE.VRSTA_STORITVE when 7 then RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT
//                                                                        when 12 then RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT else 0 end) as Promet_Z,
              '          sum(decode(RACUN_STORITVE.VRSTA_STORITVE,8,RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT,0)) as Promet_G '+
              '   from RACUN_STORITVE '+
              '   where RACUN_STORITVE.STATUS <> 3 '+
              '   group by RACUN_STORITVE.RACUN_ID,RACUN_STORITVE.RACUN_ZAP) S '+
              'where RACUNI.RACUN_ID = S.RACUN_ID '+
              '  and RACUNI.RACUN_ZAP = S.RACUN_ZAP '+
//              'where RACUNI.RACUN_ID = S.RACUN_ID(+) '+
//              '  and RACUNI.RACUN_ZAP = S.RACUN_ZAP(+) '+
              '  and RACUNI.STATUS <> 3 ';

    if cbPromRacuni.Checked then
      Result := Result + ' and RACUNI.TIP_PLACILO_ID = 0 ';

    if rgObrat.ItemIndex = 1 then begin
      if Recepcija_prm='PALACE' then begin
        if IzbraniObrat = 1001011 then
          Result := Result + ' and RACUNI.OBRAT_ID = '+IntToStr(1001011)
        else
          Result := Result + ' and RACUNI.OBRAT_ID > '+IntToStr(1001011);
      end
      else
        Result := Result + ' and RACUNI.OBRAT_ID = '+IntToStr(IzbraniObrat);
    end
    else if (IzbranaDestinac > 0) then begin
      Result := Result + ' and RACUNI.OBRAT_ID between '+IntToStr(OdObrata)+' and '+IntToStr(DoObrata);
    end;

    if (rgZadnjeBivanje.ItemIndex = 1) then
      Result := Result +
              '  and RACUNI.DATUM_RACUNA >= '+FormatSQLDate(edDatumBivaOd.date)+
              '  and RACUNI.DATUM_RACUNA <= '+FormatSQLDate(edDatumBivaDo.date);

    if ID=1 then
      Result := Result +
            ') Rac ' +
            'group by GOST_ID '
    else
      Result := Result +
            ') Rac ' +
            'group by GOST_ID,PRIJAVA_ID ';
  end;

  function StavekIzloci : string;
  var
    StavekP, StavekR : string;
  begin
    Result := '';

    StavekP := 'select PRIJAVA.GOST_ID '+
                ' from PRIJAVA '+
               ' where PRIJAVA.PRIJAVLJEN <> '+#39+'S'+#39;

    if rgObrat.ItemIndex = 1 then begin
      if Recepcija_prm='PALACE' then begin
        if IzbraniObrat = 1001011 then
          StavekP := StavekP + ' and PRIJAVA.OBRAT_ID = '+IntToStr(1001011)
        else
          StavekP := StavekP + ' and PRIJAVA.OBRAT_ID > '+IntToStr(1001011);
      end
      else
        StavekP := StavekP + ' and PRIJAVA.OBRAT_ID = '+IntToStr(IzbraniObrat);
    end
    else if (IzbranaDestinac > 0) then begin
      StavekP := StavekP + ' and PRIJAVA.OBRAT_ID between '+IntToStr(OdObrata)+' and '+IntToStr(DoObrata);
    end;

    if (rgZadnjeBivanje.ItemIndex = 1) then
      if (not cbSamoNovi.Checked) then
        StavekP := StavekP + ' and PRIJAVA.DAT_ODH>'+FormatSQLDate(edDatumBivaOd.date)+
                             ' and PRIJAVA.DAT_PRI<='+FormatSQLDate(edDatumBivaDo.date)
      else
        StavekP := StavekP + ' and PRIJAVA.DAT_PRI<='+FormatSQLDate(edDatumBivaDo.date);


    StavekR := 'select GOST_ID '+
                ' from REZERV_DOLOCILA '+
               ' where nvl(REZERV_DOLOCILA.STATUS,'+#39+' '+#39+') <> '+#39+'S'+#39+
                 ' and nvl(REZERV_DOLOCILA.GOST_ID,0) <> 0';
    if rgObrat.ItemIndex = 1 then begin
      if Recepcija_prm='PALACE' then begin
        if IzbraniObrat = 1001011 then
          StavekR := StavekR + ' and REZERV_DOLOCILA.OBRAT_ID = '+IntToStr(1001011)
        else
          StavekR := StavekR + ' and REZERV_DOLOCILA.OBRAT_ID > '+IntToStr(1001011);
      end
      else
        StavekR := StavekR + ' and REZERV_DOLOCILA.OBRAT_ID = '+IntToStr(IzbraniObrat);
    end
    else if (IzbranaDestinac > 0) then begin
      StavekR := StavekR + ' and REZERV_DOLOCILA.OBRAT_ID between '+IntToStr(OdObrata)+' and '+IntToStr(DoObrata);
    end;

    Result := StavekP +
              ' minus ' +
              StavekP +
              ' and PRIJAVA.DAT_ODH > '+FormatSQLDate(edDatumIzlociOd.date)+
              ' and PRIJAVA.DAT_PRI <= '+FormatSQLDate(edDatumIzlociDo.date)+
              ' minus ' +
              StavekR +
              ' and REZERV_DOLOCILA.DATUM_KON > '+FormatSQLDate(edDatumIzlociOd.date)+
              ' and REZERV_DOLOCILA.DATUM_ZAC <= '+FormatSQLDate(edDatumIzlociDo.date);

  end;

  function StavekPonudbe : string;
  begin
    if GostPonudba_prm and (not MsSql) then
      Result := ', '+
       'rpad( '+
       'rtrim((select p.naziv||'', '' from gost_ponudbe gp, ponudbe p where gp.PONUDBA_ID = p.PONUDBA_ID and gp.gost_id=g.gost_id and p.PONUDBA_ID=1)|| '+
       '      (select p.naziv||'', '' from gost_ponudbe gp, ponudbe p where gp.PONUDBA_ID = p.PONUDBA_ID and gp.gost_id=g.gost_id and p.PONUDBA_ID=2)|| '+
       '      (select p.naziv||'', '' from gost_ponudbe gp, ponudbe p where gp.PONUDBA_ID = p.PONUDBA_ID and gp.gost_id=g.gost_id and p.PONUDBA_ID=3)|| '+
       '      (select p.naziv||'', '' from gost_ponudbe gp, ponudbe p where gp.PONUDBA_ID = p.PONUDBA_ID and gp.gost_id=g.gost_id and p.PONUDBA_ID=4)|| '+
       '      (select p.naziv||'', '' from gost_ponudbe gp, ponudbe p where gp.PONUDBA_ID = p.PONUDBA_ID and gp.gost_id=g.gost_id and p.PONUDBA_ID=5)|| '+
       '      (select p.naziv||'', '' from gost_ponudbe gp, ponudbe p where gp.PONUDBA_ID = p.PONUDBA_ID and gp.gost_id=g.gost_id and p.PONUDBA_ID=6)|| '+
       '      (select p.naziv||'', '' from gost_ponudbe gp, ponudbe p where gp.PONUDBA_ID = p.PONUDBA_ID and gp.gost_id=g.gost_id and p.PONUDBA_ID=7)|| '+
       '      (select p.naziv||'', '' from gost_ponudbe gp, ponudbe p where gp.PONUDBA_ID = p.PONUDBA_ID and gp.gost_id=g.gost_id and p.PONUDBA_ID=8)|| '+
       '      (select p.naziv||'', '' from gost_ponudbe gp, ponudbe p where gp.PONUDBA_ID = p.PONUDBA_ID and gp.gost_id=g.gost_id and p.PONUDBA_ID=9)|| '+
       '      (select p.naziv||'', '' from gost_ponudbe gp, ponudbe p where gp.PONUDBA_ID = p.PONUDBA_ID and gp.gost_id=g.gost_id and p.PONUDBA_ID=10)  '+
       '        ,'', ''),250) as PONUDBE '
    else if MsSql then
      Result := ', CONVERT(VARCHAR(250),'''') as PONUDBE '
    else
      Result := ', rpad('' '', 250) as PONUDBE ';
  end;


begin
  if rgObrat.ItemIndex = 0 then begin
    OdObrata := Integer(SeznamObratov_plahta.Objects[0]);
    DoObrata := Integer(SeznamObratov_plahta.Objects[SeznamObratov_plahta.Count-1]);
  end
  else begin
    OdObrata := IzbraniObrat;
    DoObrata := IzbraniObrat;
  end;

  if (rgObrat.ItemIndex = 1) OR
     {(Recepcija_prm = 'HIT') OR}
     (rgTip_gosta.ItemIndex = 1) OR
     (rgTip_program.ItemIndex = 1) OR
     (rgProdKanal.ItemIndex = 1) OR
     (rgKategorija.ItemIndex = 1) OR
     (rgTip_prostora.ItemIndex = 1) OR
     (rgCenik.ItemIndex = 1) OR
     (rgKredit.ItemIndex = 1) OR
     (rgZadnjeBivanje.ItemIndex = 1) OR
     (rgBivanja.ItemIndex = 1) OR
     (rgDodStor.ItemIndex = 1) OR
     (cbDatum.Checked) {(rgDatum.ItemIndex = 1)} then begin

    Stavek := 'select GOST.GOST_ID, GOST.NAZIV, GOST.PRIIMEK, GOST.IME, GOST.NAS_ULICA, GOST.NAS_POSTA, GOST.NAS_KRAJ, ' +
                     'GOST.SPOL, GOST.DAT_ROJSTVA, GOST.SPOROCILA, GOST.SPOROCILA_PREK, GOST.PRIPADNOST, GOST.TEL, GOST.TEL_GSM, GOST.EMAIL, ' +
                     'GOST.SPREJET_OBRAZEC, GOST.CRM, GOST.STANJE, GOST.NIVO_CLANSTVA, '+
                     'GOST.DATUM_SPREMEMBE, OSEBJE.NAZIV as OSEBA_SPREMEMBE, '+
                     'DRZAVA.OZNAKA, DRZAVA.NAZIV as NAZIV_D, STATUS_GOSTA.NAZIV as NAZIV_S, ' +
                     'PRIJAVA.PRIJAVA_ID,PRIJAVA.DAT_PRI,PRIJAVA.DAT_ODH, ';

    if MsSql then
      Stavek := Stavek + 'CAST(PRIJAVA.DAT_ODH as FLOAT)-ROUND(CAST(PRIJAVA.DAT_PRI AS FLOAT),0,1) as ST_NOCI '
    else
      Stavek := Stavek + 'PRIJAVA.DAT_ODH-trunc(PRIJAVA.DAT_PRI) as ST_NOCI ';


// Igor 11.10.2013>>
    if (rgKategorija.ItemIndex = 1) OR (rgTip_prostora.ItemIndex = 1) OR (rgCenik.ItemIndex = 1) then
      Stavek := Stavek +
              'from GOST left outer join DRZAVA on GOST.DRZAVA_ID=DRZAVA.DRZAVA_ID '+
                       ' left outer join STATUS_GOSTA on GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID '+
                       ' left outer join OSEBJE on GOST.OSEBA_ID_SPREMEMBE=OSEBJE.OSEBA_ID '+
                    ',PRIJAVA,PREMESTITEV,TIP_PROSTOR ' +
              'where nvl(STATUS_GOSTA.STATUS,'+#39+' '+#39+') <> '+#39+'X'+#39 + ' and ' +
                    'GOST.GOST_ID = PRIJAVA.GOST_ID and ' +
                    'PRIJAVA.PRIJAVLJEN <> '+#39+'S'+#39 + ' and ' +
                    'PRIJAVA.PRIJAVA_ID=PREMESTITEV.PRIJAVA_ID and '+
                    'PREMESTITEV.VRSTA_STORITVE = 3 and '+
                    'PREMESTITEV.STATUS = '+#39+'A'+#39 + ' and ' +
                    'PREMESTITEV.VRSTA_PROSTORA=TIP_PROSTOR.VRSTA_PROSTORA and '+
                    'PREMESTITEV.TIP_PROSTOR_ID=TIP_PROSTOR.TIP_PROSTOR_ID '
    else
      Stavek := Stavek +
              'from GOST left outer join DRZAVA on GOST.DRZAVA_ID=DRZAVA.DRZAVA_ID '+
                       ' left outer join STATUS_GOSTA on GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID '+
                       ' left outer join OSEBJE on GOST.OSEBA_ID_SPREMEMBE=OSEBJE.OSEBA_ID '+
                    ',PRIJAVA ' +
              'where nvl(STATUS_GOSTA.STATUS,'+#39+' '+#39+') <> '+#39+'X'+#39 + ' and ' +
                    'GOST.GOST_ID = PRIJAVA.GOST_ID and ' +
                    'PRIJAVA.PRIJAVLJEN <> '+#39+'S'+#39;
// Igor 11.10.2013<<

    if MsSql then
      Stavek := KonvertSQL.Prevedi_SQL(Stavek);


    if rgObrat.ItemIndex = 1 then begin
      if Recepcija_prm='PALACE' then begin
        if IzbraniObrat = 1001011 then
          Stavek := Stavek + ' and PRIJAVA.OBRAT_ID = '+IntToStr(1001011)
        else
          Stavek := Stavek + ' and PRIJAVA.OBRAT_ID > '+IntToStr(1001011);
      end
      else
        Stavek := Stavek + ' and PRIJAVA.OBRAT_ID = '+IntToStr(IzbraniObrat);
    end
    else if (IzbranaDestinac > 0) then begin
        Stavek := Stavek + ' and PRIJAVA.OBRAT_ID between '+IntToStr(OdObrata)+' and '+IntToStr(DoObrata);
    end;

    if (rgTip_gosta.ItemIndex = 1) AND (NizTipiG <> '') then
      Stavek := Stavek + ' and PRIJAVA.TIP_GOST_ID in ('+NizTipiG+')';

    if (rgTip_program.ItemIndex = 1) AND (NizTipiP <> '') then
      Stavek := Stavek + ' and PRIJAVA.TIP_PROGRAM_ID in ('+NizTipiP+')';

    if (rgProdKanal.ItemIndex = 1) AND (NizTipiPK <> '') then
      Stavek := Stavek + ' and PRIJAVA.TIP_PK_ID in ('+NizTipiPK+')';

    if (rgKredit.ItemIndex = 1) AND (OdKreditor<>0) then
      Stavek := Stavek + ' and PRIJAVA.SKUPINA_ID = '+IntToStr(OdKreditor);

    if (rgKategorija.ItemIndex = 1) AND (NizTP_Kategorije <> '') then
      Stavek := Stavek + ' and PREMESTITEV.TIP_PROSTOR_ID in ('+NizTP_Kategorije+')';

    if rgTip_prostora.ItemIndex = 1 then
      Stavek := Stavek + ' and PREMESTITEV.TIP_PROSTOR_ID = '+IntToStr(Tip_prostora);

    if cbStoritve.Checked then
      Stavek := Stavek + ' and PREMESTITEV.STORITEV_ID in '+SifreStor;

    if rgCenik.ItemIndex = 1 then
      Stavek := Stavek + ' and PREMESTITEV.POGODBA_ID in '+SifCeniki;

    if (rgDodStor.ItemIndex = 1) AND (NizDodStor <> '') then
      Stavek := Stavek + ' and exists (select * from PREMESTITEV P where P.VRSTA_STORITVE in ('+NizDodStor+') and P.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID)';


    {if (rgZadnjeBivanje.ItemIndex = 1) AND (not cbSamoNovi.Checked) then
      Stavek := Stavek + ' and PRIJAVA.DAT_ODH>'+FormatSQLDate(edDatumBivaOd.date)+
                         ' and PRIJAVA.DAT_PRI<='+FormatSQLDate(edDatumBivaDo.date);}
    if (rgZadnjeBivanje.ItemIndex = 1) then
      if (not cbSamoNovi.Checked) then
        Stavek := Stavek + ' and PRIJAVA.DAT_ODH>'+FormatSQLDate(edDatumBivaOd.date)+
                           ' and PRIJAVA.DAT_PRI<='+FormatSQLDate(edDatumBivaDo.date)
      else
        Stavek := Stavek + ' and PRIJAVA.DAT_PRI<='+FormatSQLDate(edDatumBivaDo.date);

    if cbDatum.Checked {rgDatum.ItemIndex = 1} then
      SestaviOmejitevObdobja;

    if rgVrsta.ItemIndex = 1 then
      Stavek := Stavek + ' and GOST.TIP_GOST = '+#39+'D'+#39
    else if rgVrsta.ItemIndex = 2 then begin
      Stavek := Stavek + ' and GOST.TIP_GOST = '+#39+'T'+#39;

      if cbDrzava.Checked then
        Stavek := Stavek + ' and GOST.DRZAVA_ID = '+IntToStr(Drzava);
    end;

    if (rgStatus.ItemIndex = 1) AND (NizStatusGosta <> '') then
      Stavek := Stavek + ' and GOST.STALNOST in ('+NizStatusGosta+')';
//      Stavek := Stavek + ' and GOST.STALNOST = ' +#39+ StatusGosta +#39;

    if cbClan.Checked then
      Stavek := Stavek + ' and GOST.DATUM_OBRAZEC >= '+FormatSQLDate(edDatumClan.date);

    if rgSpremembe.ItemIndex = 1 then
      Stavek := Stavek + ' and GOST.DATUM_SPREMEMBE >= '+FormatSQLDate(edDatumSpremembe.date);

    if rgSporocila.ItemIndex = 1 then
      Stavek := Stavek + ' and GOST.SPOROCILA = '+#39+'D'+#39
    else if rgSporocila.ItemIndex = 2 then
      Stavek := Stavek + ' and nvl(GOST.SPOROCILA,''D'') = '+#39+'D'+#39
    else if rgSporocila.ItemIndex = 3 then
      Stavek := Stavek + ' and GOST.SPOROCILA = '+#39+'N'+#39;

    if rgObrazec.ItemIndex = 1 then
      Stavek := Stavek + ' and GOST.SPREJET_OBRAZEC = '+#39+'D'+#39;

    if rgCRM.ItemIndex = 1 then
      Stavek := Stavek + ' and GOST.CRM = 1'
    else if rgCRM.ItemIndex = 2 then
      Stavek := Stavek + ' and nvl(GOST.CRM,0) = 0';

    if rgVia.ItemIndex = 1 then
      Stavek := Stavek + ' and substr(GOST.SPOROCILA_PREK,1,1) =''1'''
    else if rgVia.ItemIndex = 2 then
      Stavek := Stavek + ' and substr(GOST.SPOROCILA_PREK,2,1) =''1'''
    else if rgVia.ItemIndex = 3 then
      Stavek := Stavek + ' and substr(GOST.SPOROCILA_PREK,3,1) =''1''';

    if rgEmail.ItemIndex = 1 then
      Stavek := Stavek + ' and nvl(GOST.EMAIL,'' '') <> '+#39+' '+#39;

    if (rgPonudbe.ItemIndex = 1) AND (NizPonudb <> '') then
      Stavek := Stavek + ' and GOST.GOST_ID = (select distinct GP.GOST_ID '+
                                               ' from GOST_PONUDBE GP '+
                                              ' where GP.PONUDBA_ID in ('+NizPonudb+') '+
					        ' and GP.GOST_ID = GOST.GOST_ID) ';

    if rgIzloci.ItemIndex = 1 then
      Stavek := Stavek + ' and GOST.GOST_ID in ( '+ StavekIzloci +')';


    if rgPromet.ItemIndex = 1 then
      Stavek := 'select G.GOST_ID,G.NAZIV,G.PRIIMEK,G.IME,G.NAS_ULICA,G.NAS_POSTA,G.NAS_KRAJ,G.SPOL,G.DAT_ROJSTVA,'+
                       'G.SPOROCILA,G.SPOROCILA_PREK,G.PRIPADNOST,G.TEL,G.TEL_GSM,G.EMAIL,G.OZNAKA,G.NAZIV_D,G.NAZIV_S,'+
                       'G.SPREJET_OBRAZEC, G.CRM, G.STANJE, G.NIVO_CLANSTVA, '+
                       'G.DATUM_SPREMEMBE, G.OSEBA_SPREMEMBE, '+
                       'MIN(G.DAT_PRI) as PRVI_PRI, MIN(G.DAT_ODH) as PRVI_ODH,'+
                       'MAX(G.DAT_PRI) as DATUM_PRI,MAX(G.DAT_ODH) as DATUM_ODH, COUNT(G.PRIJAVA_ID) as BIVANJA, '+
                       'SUM(G.ST_NOCI) as ST_NOCI, '+
                       'SUM(P.Znesek) as Znesek,SUM(P.Popust) as Popust,SUM(P.Nocitve) as Nocitve,'+
                       'SUM(P.Promet_H) as Promet_H,SUM(P.Promet_D) as Promet_D,SUM(P.Promet_Z) as Promet_Z,'+
                       'SUM(P.Prom_0) as Prom_0,SUM(P.Prom_1) as Prom_1,SUM(P.Prom_2) as Prom_2,'+
                       'SUM(P.Prom_3) as Prom_3,SUM(P.Prom_4) as Prom_4,SUM(P.Prom_5) as Prom_5  '+StavekPonudbe+
                'from ( '+ Stavek + ') G, '+
                     '( '+ PrometGostaPrijave(2) +') P '+
              'where G.GOST_ID=P.GOST_ID(+) AND G.PRIJAVA_ID=P.PRIJAVA_ID(+)'
    else
      Stavek := 'select G.GOST_ID,G.NAZIV,G.PRIIMEK,G.IME,G.NAS_ULICA,G.NAS_POSTA,G.NAS_KRAJ,G.SPOL,G.DAT_ROJSTVA,'+
                       'G.SPOROCILA,G.SPOROCILA_PREK,G.PRIPADNOST,G.TEL,G.TEL_GSM,G.EMAIL,G.OZNAKA,G.NAZIV_D,G.NAZIV_S,'+
                       'G.SPREJET_OBRAZEC, G.CRM, G.STANJE, G.NIVO_CLANSTVA, '+
                       'G.DATUM_SPREMEMBE, G.OSEBA_SPREMEMBE, '+
                       'MIN(G.DAT_PRI) as PRVI_PRI, MIN(G.DAT_ODH) as PRVI_ODH,'+
                       'MAX(G.DAT_PRI) as DATUM_PRI,MAX(G.DAT_ODH) as DATUM_ODH, COUNT(G.PRIJAVA_ID) as BIVANJA, '+
                       'SUM(G.ST_NOCI) as ST_NOCI, '+
                       '0.0 as Znesek,0.0 as Popust,0.0 as Nocitve,0.0 as Promet_H,0.0 as Promet_D,0.0 as Promet_Z,'+
                       '0.0 as Prom_0,0.0 as Prom_1,0.0 as Prom_2,0.0 as Prom_3,0.0 as Prom_4,0.0 as Prom_5 '+StavekPonudbe+
                'from ( '+ Stavek + ') G ';

    Stavek := Stavek + ' group by G.GOST_ID,G.NAZIV,G.PRIIMEK,G.IME,G.NAS_ULICA,G.NAS_POSTA,G.NAS_KRAJ,G.SPOL,G.DAT_ROJSTVA,'+
                                 'G.SPOROCILA,G.SPOROCILA_PREK,G.PRIPADNOST,G.TEL,G.TEL_GSM,G.EMAIL,'+
                                 'G.SPREJET_OBRAZEC, G.CRM, G.STANJE, G.NIVO_CLANSTVA,'+
                                 'G.DATUM_SPREMEMBE, G.OSEBA_SPREMEMBE,'+
                                 'G.OZNAKA,G.NAZIV_D,G.NAZIV_S ';


    if (rgZadnjeBivanje.ItemIndex = 1) AND cbSamoNovi.Checked then begin
      Stavek := 'select * from ( '+ Stavek +
                ') GOST '+
                'where PRVI_PRI>='+FormatSQLDate(edDatumBivaOd.date) +
                 ' and PRVI_PRI<='+FormatSQLDate(edDatumBivaDo.date) +
                 ' and DATUM_ODH>'+FormatSQLDate(edDatumBivaOd.date) +
                 ' and DATUM_PRI<='+FormatSQLDate(edDatumBivaDo.date);

    end;

  end
  else begin

// Igor 11.10.2013>>
    Stavek := 'select GOST.GOST_ID, GOST.NAZIV, GOST.PRIIMEK, GOST.IME, GOST.NAS_ULICA, GOST.NAS_POSTA, GOST.NAS_KRAJ, ' +
                     'GOST.SPOL, GOST.DAT_ROJSTVA, GOST.SPOROCILA, GOST.SPOROCILA_PREK, GOST.PRIPADNOST, GOST.TEL, GOST.TEL_GSM, GOST.EMAIL, ' +
                     'GOST.SPREJET_OBRAZEC, GOST.CRM, GOST.STANJE, GOST.NIVO_CLANSTVA, '+
                     'GOST.DATUM_SPREMEMBE, OSEBJE.NAZIV as OSEBA_SPREMEMBE, '+
                     'DRZAVA.OZNAKA, DRZAVA.NAZIV as NAZIV_D, STATUS_GOSTA.NAZIV as NAZIV_S, ' +
                     'GOST.DAT_ROJSTVA as DATUM_PRI, GOST.DAT_ROJSTVA as DATUM_ODH, 0.0 as BIVANJA, 0.0 as St_Noci ' +
              'from GOST left outer join DRZAVA on GOST.DRZAVA_ID=DRZAVA.DRZAVA_ID '+
                       ' left outer join STATUS_GOSTA on GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID '+
                       ' left outer join OSEBJE on GOST.OSEBA_ID_SPREMEMBE=OSEBJE.OSEBA_ID '+
              'where nvl(STATUS_GOSTA.STATUS,'+#39+' '+#39+') <> '+#39+'X'+#39;
// Igor 11.10.2013<<

    if rgVrsta.ItemIndex = 1 then
      Stavek := Stavek + ' and GOST.TIP_GOST = '+#39+'D'+#39
    else if rgVrsta.ItemIndex = 2 then begin
      Stavek := Stavek + ' and GOST.TIP_GOST = '+#39+'T'+#39;

      if cbDrzava.Checked then
        Stavek := Stavek + ' and GOST.DRZAVA_ID = '+IntToStr(Drzava);
    end;

    if (rgStatus.ItemIndex = 1) AND (NizStatusGosta <> '') then
      Stavek := Stavek + ' and GOST.STALNOST in ('+NizStatusGosta+')';

    if cbClan.Checked then
      Stavek := Stavek + ' and GOST.DATUM_OBRAZEC >= '+FormatSQLDate(edDatumClan.date);

    if rgSpremembe.ItemIndex = 1 then
      Stavek := Stavek + ' and GOST.DATUM_SPREMEMBE >= '+FormatSQLDate(edDatumSpremembe.date);

    if rgSporocila.ItemIndex = 1 then
      Stavek := Stavek + ' and GOST.SPOROCILA = '+#39+'D'+#39
    else if rgSporocila.ItemIndex = 2 then
      Stavek := Stavek + ' and nvl(GOST.SPOROCILA,''D'') = '+#39+'D'+#39;

    if rgObrazec.ItemIndex = 1 then
      Stavek := Stavek + ' and GOST.SPREJET_OBRAZEC = '+#39+'D'+#39;

    if rgCRM.ItemIndex = 1 then
      Stavek := Stavek + ' and GOST.CRM = 1'
    else if rgCRM.ItemIndex = 2 then
      Stavek := Stavek + ' and nvl(GOST.CRM,0) = 0';

    if rgVia.ItemIndex = 1 then
      Stavek := Stavek + ' and substr(GOST.SPOROCILA_PREK,1,1) =''1'''
    else if rgVia.ItemIndex = 2 then
      Stavek := Stavek + ' and substr(GOST.SPOROCILA_PREK,2,1) =''1'''
    else if rgVia.ItemIndex = 3 then
      Stavek := Stavek + ' and substr(GOST.SPOROCILA_PREK,3,1) =''1''';

    if rgEmail.ItemIndex = 1 then
      Stavek := Stavek + ' and nvl(GOST.EMAIL,'' '') <> '+#39+' '+#39;

    if (rgPonudbe.ItemIndex = 1) AND (NizPonudb <> '') then
      Stavek := Stavek + ' and GOST.GOST_ID = (select distinct GP.GOST_ID '+
                                               ' from GOST_PONUDBE GP '+
                                              ' where GP.PONUDBA_ID in ('+NizPonudb+') '+
					        ' and GP.GOST_ID = GOST.GOST_ID) ';

    if rgIzloci.ItemIndex = 1 then
      Stavek := Stavek + ' and GOST.GOST_ID in ( '+ StavekIzloci +')';

    if rgPromet.ItemIndex = 1 then
      Stavek := 'select G.*,P.Znesek,P.Popust,P.Nocitve,P.Promet_H,P.Promet_D,P.Promet_Z,'+
                           'P.Prom_0,P.Prom_1,P.Prom_2,P.Prom_3,P.Prom_4,P.Prom_5 '+StavekPonudbe+
                'from ( '+ Stavek + ') G, '+
                     '( '+ PrometGostaPrijave(1) +') P '+
              'where G.GOST_ID=P.GOST_ID(+)'
    else
      Stavek := 'select G.*,0.0 as Znesek,0.0 as Popust,0.0 as Nocitve,0.0 as Promet_H,0.0 as Promet_D,0.0 as Promet_Z,'+
                           '0.0 as Prom_0,0.0 as Prom_1,0.0 as Prom_2,0.0 as Prom_3,0.0 as Prom_4,0.0 as Prom_5 '+StavekPonudbe+
                'from ( '+ Stavek + ') G ';

  end;

(*  if rgPromet.ItemIndex = 1 then begin
    Stavek := 'select G.*,P.Znesek,P.Popust,P.Nocitve,P.Promet_H,P.Promet_D,P.Promet_Z,'+
                         'P.Prom_0,P.Prom_1,P.Prom_2,P.Prom_3,P.Prom_4,P.Prom_5 from ( '+ Stavek +
              ') G, ( '+
              'select GOST_ID, '+
              {'select GOST_ID,OBRAT_ID, '+}
              '       Sum(ZNESEK_RACUNA) as Znesek, Sum(Popust) as Popust, '+
              '       Sum(NOCITVE) as Nocitve, Sum(PROMET_H) as Promet_H, '+
              '       Sum(PROMET_D) as Promet_D, '+
              '       Sum(PROMET_Z) as Promet_Z, '+
              '       Sum(decode(to_number(to_char(DATUM_RACUNA,''yyyy''))-'+IntToStr(Letos)+',0,ZNESEK_RACUNA,0)) as Prom_0, '+
              '       Sum(decode(to_number(to_char(DATUM_RACUNA,''yyyy''))-'+IntToStr(Letos-1)+',0,ZNESEK_RACUNA,0)) as Prom_1, '+
              '       Sum(decode(to_number(to_char(DATUM_RACUNA,''yyyy''))-'+IntToStr(Letos-2)+',0,ZNESEK_RACUNA,0)) as Prom_2, '+
              '       Sum(decode(to_number(to_char(DATUM_RACUNA,''yyyy''))-'+IntToStr(Letos-3)+',0,ZNESEK_RACUNA,0)) as Prom_3, '+
              '       Sum(decode(to_number(to_char(DATUM_RACUNA,''yyyy''))-'+IntToStr(Letos-4)+',0,ZNESEK_RACUNA,0)) as Prom_4, '+
              '       Sum(decode(sign(to_number(to_char(DATUM_RACUNA,''yyyy''))-'+IntToStr(Letos-4)+'),-1,ZNESEK_RACUNA,0)) as Prom_5 '+
              'from ( '+
              'select RACUNI.GOST_ID,RACUNI.DATUM_RACUNA, '+
              {'select RACUNI.GOST_ID,RACUNI.OBRAT_ID, '+}
              '       RACUNI.ZNESEK_RACUNA-RACUNI.DOLG_RACUNA as ZNESEK_RACUNA, '+
              '       (nvl(RACUNI.VR_PROC_POPUST_1,0)+nvl(RACUNI.VR_PROC_POPUST_2,0)+ '+
              '        nvl(RACUNI.VR_PROC_POPUST_3,0)+nvl(RACUNI.VR_PROC_POPUST_4,0)+ '+
              '        nvl(RACUNI.ZNESEK_POPUST_1,0)+nvl(RACUNI.ZNESEK_POPUST_2,0)+ '+
              '        nvl(RACUNI.ZNESEK_POPUST_3,0)+nvl(RACUNI.ZNESEK_POPUST_4,0)) as Popust, '+
              '       nvl(S.NOCITVE,0) as NOCITVE, nvl(S.PROMET_H,0) as PROMET_H, '+
              '       nvl(S.PROMET_D,0)+nvl(S.PROMET_G,0) as PROMET_D, '+
              '       nvl(S.PROMET_ZS,0)+nvl(S.PROMET_Z,0) as PROMET_Z '+
              'from RACUNI, '+
              '  (select RACUN_STORITVE.RACUN_ID,RACUN_STORITVE.RACUN_ZAP, '+
              '          sum(decode(RACUN_STORITVE.VRSTA_STORITVE,3,RACUN_STORITVE.KOLICINA,0)) as Nocitve, '+
              '          sum(decode(RACUN_STORITVE.VRSTA_STORITVE,3,RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT,0)) as Promet_H, '+
              '          sum(decode(RACUN_STORITVE.VRSTA_STORITVE,5,RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT,0)) as Promet_D, '+
              '          sum(decode(RACUN_STORITVE.VRSTA_STORITVE,6,RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT,0)) as Promet_ZS, '+
              '          sum(decode(RACUN_STORITVE.VRSTA_STORITVE,7,RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT,0)) as Promet_Z, '+
              '          sum(decode(RACUN_STORITVE.VRSTA_STORITVE,8,RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT,0)) as Promet_G '+
              '   from RACUN_STORITVE '+
              '   where RACUN_STORITVE.STATUS <> 3 '+
              '   group by RACUN_STORITVE.RACUN_ID,RACUN_STORITVE.RACUN_ZAP) S '+
              'where RACUNI.RACUN_ID = S.RACUN_ID(+) '+
              '  and RACUNI.RACUN_ZAP = S.RACUN_ZAP(+) '+
              '  and RACUNI.STATUS <> 3 ';

    if {(Recepcija_prm = 'HIT') OR} (not cbVsiObrati.Checked) then begin
      if Recepcija_prm='PALACE' then begin
        if dmObracun.TekociObrat = 1001011 then
          Stavek := Stavek + ' and RACUNI.OBRAT_ID = '+IntToStr(1001011)
        else
          Stavek := Stavek + ' and RACUNI.OBRAT_ID > '+IntToStr(1001011);
      end
      else
        Stavek := Stavek + ' and RACUNI.OBRAT_ID = '+IntToStr(dmObracun.TekociObrat);
    end;

    Stavek := Stavek +
              '  and RACUNI.DATUM_RACUNA >= '+FormatSQLDate(edDatumBivaOd.date)+
              '  and RACUNI.DATUM_RACUNA <= '+FormatSQLDate(edDatumBivaDo.date)+
              ') Rac '+
              'group by GOST_ID '+
              {'group by GOST_ID,OBRAT_ID '+}
              ') P '+
              'where G.GOST_ID=P.GOST_ID(+)';
  end
  else begin
    Stavek := 'select G.*,0.0 as Znesek,0.0 as Popust,0.0 as Nocitve,0.0 as Promet_H,0.0 as Promet_D,0.0 as Promet_Z,'+
                         '0.0 as Prom_0,0.0 as Prom_1,0.0 as Prom_2,0.0 as Prom_3,0.0 as Prom_4,0.0 as Prom_5 from ( '+
              Stavek + ') G ';
  end; *)


  case ID of
    1 : Stavek := Stavek + ' order by NAS_POSTA,NAZIV';
    2 : Stavek := Stavek + ' order by NAS_KRAJ,NAZIV';
    3 : Stavek := Stavek + ' order by OZNAKA,NAZIV';
    4 : Stavek := Stavek + ' order by DAT_ROJSTVA';
    5 : Stavek := Stavek + ' order by nvl(BIVANJA,0) desc';
    14: Stavek := Stavek + ' order by nvl(ST_NOCI,0) desc';
    6 : Stavek := Stavek + ' order by nvl(NOCITVE,0) desc';
    7 : Stavek := Stavek + ' order by nvl(ZNESEK,0) desc';
    8 : Stavek := Stavek + ' order by nvl(POPUST,0) desc';
    9 : Stavek := Stavek + ' order by nvl(PROMET_H,0) desc';
    10: Stavek := Stavek + ' order by nvl(PROMET_D,0) desc';
    11: Stavek := Stavek + ' order by nvl(PROMET_Z,0) desc';
    12: Stavek := Stavek + ' order by PRIPADNOST';
    13: Stavek := Stavek + ' order by NVL(SPOROCILA_PREK,''000'')';
    15: Stavek := Stavek + ' order by SPOROCILA';
    16: Stavek := Stavek + ' order by GOST_ID';
    17: Stavek := Stavek + ' order by IME,NAZIV';
    18: Stavek := Stavek + ' order by NAS_ULICA,NAZIV';
    19: Stavek := Stavek + ' order by NAZIV_S,NAZIV';
    20: Stavek := Stavek + ' order by NAZIV_D,NAZIV';
    21: Stavek := Stavek + ' order by SPOL,NAZIV';
    22: Stavek := Stavek + ' order by DATUM_SPREMEMBE,NAZIV';
    23: Stavek := Stavek + ' order by OSEBA_SPREMEMBE,NAZIV';
    24: Stavek := Stavek + ' order by EMAIL,NAZIV';
  else  Stavek := Stavek + ' order by NAZIV';
  end;

  Stavek := KonvertSQL.Prevedi_SQL(Stavek);

  if MsSql then
    Stavek := KonvertSQL.Prevedi_SQL(Stavek)
  else begin
    delete(Stavek,1,6);
    Stavek := 'SELECT /*+ cursor_sharing_exact */ '+Stavek;
  end;


end;

procedure TfrmStat_gosti.NapolniGrid;
var
  I,K : integer;
begin
  K := 0;
  grdGosti.Columns.Clear;
  for I:=0 to sqlGosti.FieldCount-1 do
    if sqlGosti.Fields[I].Visible then begin
      grdGosti.Columns.Add;
      grdGosti.Columns.Items[K].FieldName := sqlGosti.Fields[I].FieldName;
      Inc(K);
    end;
end;


procedure TfrmStat_gosti.PostaviPregled;
var
  I,K : integer;

  procedure DolociStevGostov;
  begin
    StevGostov:= 0;
    sqlGosti.DisableControls;
    sqlGosti.First;
    while not sqlGosti.Eof do begin

      Inc(StevGostov);

      sqlGosti.Next;
    end;
    sqlGosti.First;
    sqlGosti.EnableControls;

    SteviloGostov.Text := IntToStr(StevGostov);
  end;

begin
  frmDelamPozor.PrikazDelam('  Pripravljam podatke   ');

  sqlGostiSPREJET_OBRAZEC.Visible := SAVA_Tocka_prm;
  sqlGostiCRM_STATUS.Visible := SAVA_Tocka_prm;
  sqlGostiSTANJE.Visible := SAVA_Tocka_prm;
  sqlGostiPONUDBE.Visible := GostPonudba_prm and (not MsSql);

  sqlGostiBIVANJA.Visible := (rgZadnjeBivanje.ItemIndex = 1) AND (rgBivanja.ItemIndex = 1);
  sqlGostiST_NOCI.Visible := (rgZadnjeBivanje.ItemIndex = 1) AND (rgBivanja.ItemIndex = 1);

  sqlGostiZNESEK.Visible := rgPromet.ItemIndex = 1;
  sqlGostiPOPUST.Visible := rgPromet.ItemIndex = 1;
  sqlGostiNOCITVE.Visible := rgPromet.ItemIndex = 1;
  sqlGostiPROMET_H.Visible := rgPromet.ItemIndex = 1;
  sqlGostiPROMET_D.Visible := rgPromet.ItemIndex = 1;
  sqlGostiPROMET_Z.Visible := rgPromet.ItemIndex = 1;


 (* K := 10;
  for I:=0 to grdGosti.Columns.Count-1 do
    if grdGosti.Columns.Items[I].FieldName = 'BIVANJA' then
      K := I;

  if (rgZadnjeBivanje.ItemIndex = 1) OR
     (rgBivanja.ItemIndex = 1) then begin
    if rgBivanja.ItemIndex = 1 then
      grdGosti.Columns.Items[K].Width := 68
      {grdGosti.Columns[9].Width := 68}
    else
      grdGosti.Columns.Items[K].Width := 0;

  end
  else begin
    grdGosti.Columns.Items[K].Width := 0;
  end; *)


  if (rgRojstniDan.ItemIndex = 1) OR
     ((rgStarost.ItemIndex = 1) AND ((StarostOd <> 0) OR (StarostDo <> 0))) OR
     {(rgZadnjeBivanje.ItemIndex = 1) OR}
     {(rgDatum.ItemIndex = 1) OR}
     ((rgBivanja.ItemIndex = 1) AND ((BivaOd <> 0) OR (BivaDo <> 0))) OR
     ((rgBivanja.ItemIndex = 1) AND ((StNocOd <> 0) OR (StNocDo <> 0))) OR
     ((rgPromet.ItemIndex = 1)  AND ((NociOd <> 0) OR (NociDo <> 0))) OR
     ((rgPromet.ItemIndex = 1)  AND ((PrometOd <> 0) OR (PrometDo <> 0))) then
    sqlGosti.Filtered := true
  else
    sqlGosti.Filtered := false;

  PostaviStavek(0);

  sqlGosti.Close;
  sqlGosti.SQL.Clear;
  sqlGosti.SQL.Add(Stavek);
  sqlGosti.Open;

  NapolniGrid;
  grdGosti.Columns.Items[1].Title.Color := $0080FFFF; // clHighlightText;
  
  DolociStevGostov;

  frmDelamPozor.Close;
end;

procedure TfrmStat_gosti.grdGostiEnter(Sender: TObject);
begin
  PostaviPregled;
end;

procedure TfrmStat_gosti.EditDatumOdExit(Sender: TObject);
begin
  DatumOd := Int(StrToDate(EditDatumOd.Text+'2000'));
end;

procedure TfrmStat_gosti.EditDatumDoExit(Sender: TObject);
begin
  DatumDo := Int(StrToDate(EditDatumDo.Text+'2000'));
end;

procedure TfrmStat_gosti.EditDatumBivaOdExit(Sender: TObject);
begin
  DatumBivaOd := Int(StrToDate(EditDatumBivaOd.Text+'2000'));
end;

procedure TfrmStat_gosti.EditDatumBivaDoExit(Sender: TObject);
begin
  DatumBivaDo := Int(StrToDate(EditDatumBivaDo.Text+'2000'));
end;

procedure TfrmStat_gosti.edKategorijKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  Sif : Integer;
  Naz,NizSif,NizNaz : string;
begin
  case Key of
    VK_F2     : begin
                  if rgObrat.ItemIndex = 0 then begin
                    OdObrata := Integer(SeznamObratov_plahta.Objects[0]);
                    DoObrata := Integer(SeznamObratov_plahta.Objects[SeznamObratov_plahta.Count-1]);
                  end
                  else begin
                    OdObrata := IzbraniObrat;
                    DoObrata := IzbraniObrat;
                  end;

                  if ListaKategorijMulti(OdObrata,DoObrata, Sif,Naz,NizSif,NizNaz) then begin
                    NizTP_Kategorije := NizSif;
                    edKategorij.Text := NizNaz;
                  end;

                end;
    VK_BACK   : begin
                  NizTP_Kategorije := '';
                  edKategorij.Text := '';
                end;
  end;
end;

procedure TfrmStat_gosti.edLetaChange(Sender: TObject);
var
  Year, Month, Day: Word;
begin
  try
    OmejitevLeta := StrToInt(edLeta.Text);
    DecodeDate(Date, Year, Month, Day);
    edDatumBivaOd.date := EncodeDate(Year-OmejitevLeta, 1, 1);
  except
    ActiveControl := edLeta;
  end;
end;

procedure TfrmStat_gosti.edDatumBivaOdChange(Sender: TObject);
var
  Y1,Y2, Month, Day: Word;
begin
  try
    DecodeDate(Date, Y1, Month, Day);
    DecodeDate(edDatumBivaOd.date, Y2, Month, Day);
    OmejitevLeta := Y1-Y2;
    edLeta.Text := IntToStr(OmejitevLeta);
  except
  end;
end;

procedure TfrmStat_gosti.edDodStorKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  Sif : Integer;
  Naz,NizSif,NizNaz : string;
begin
  case Key of
    VK_F2     : if ListaVrstStoritevMulti(Sif,Naz,NizSif,NizNaz) then begin
                  NizDodStor := NizSif;
                  edDodStor.Text := NizNaz;
                end;
    VK_BACK   : begin
                  NizDodStor := '';
                  edDodStor.Text := '';
                end;
  end;
end;

procedure TfrmStat_gosti.edBivaOdChange(Sender: TObject);
begin
  try
    BivaOd := StrToInt(edBivaOd.Text);
  except
    ActiveControl := edBivaOd;
  end;
end;

procedure TfrmStat_gosti.edBivaDoChange(Sender: TObject);
begin
  try
    BivaDo := StrToInt(edBivaDo.Text);
  except
    ActiveControl := edBivaDo;
  end;
end;

procedure TfrmStat_gosti.edStNocOdChange(Sender: TObject);
begin
  try
    StNocOd := StrToInt(edStNocOd.Text);
  except
    ActiveControl := edStNocOd;
  end;
end;

procedure TfrmStat_gosti.edStNocDoChange(Sender: TObject);
begin
  try
    StNocDo := StrToInt(edStNocDo.Text);
  except
    ActiveControl := edStNocDo;
  end;
end;

procedure TfrmStat_gosti.edNocOdChange(Sender: TObject);
begin
  try
    NociOd := StrToInt(edNocOd.Text);
  except
    ActiveControl := edNocOd;
  end;
end;

procedure TfrmStat_gosti.edNocDoChange(Sender: TObject);
begin
  try
    NociDo := StrToInt(edNocDo.Text);
  except
    ActiveControl := edNocDo;
  end;
end;

procedure TfrmStat_gosti.edPromOdChange(Sender: TObject);
begin
  try
    PrometOd := Str2Float(edPromOd.Text);
  except
    ActiveControl := edPromOd;
  end;
end;

procedure TfrmStat_gosti.edPromOdEnter(Sender: TObject);
begin
  edPromOd.Text := FormatFloat('########0.00',PrometOd);
end;

procedure TfrmStat_gosti.edPromOdExit(Sender: TObject);
begin
  edPromOd.Text := FormatFloat('###,###,##0.00',PrometOd);
end;

procedure TfrmStat_gosti.edPromDoChange(Sender: TObject);
begin
  try
    PrometDo := Str2Float(edPromDo.Text);
  except
    ActiveControl := edPromDo;
  end;
end;

procedure TfrmStat_gosti.edPromDoEnter(Sender: TObject);
begin
  edPromDo.Text := FormatFloat('########0.00',PrometDo);
end;

procedure TfrmStat_gosti.edPromDoExit(Sender: TObject);
begin
  edPromDo.Text := FormatFloat('###,###,##0.00',PrometDo);
end;

procedure TfrmStat_gosti.grdGostiKeyPress(Sender: TObject; var Key: Char);

  function SearchSQL(Niz:string):Boolean;
  begin
    Result := True;
    if Niz='' then Exit;

    Result := sqlGosti.Locate('NAZIV',Niz,[loPartialKey]);

  end;

begin
//  if Key in [' '..#126,'Š','š','Ž','ž','È','è','Æ','æ','Ð','ð','ä','Ä','ö','Ö','ü','Ü'] then begin
  if Key <> #8 then begin
    edtSearch.Text := edtSearch.Text+Key;
    edtSearch.SelStart := Length(edtSearch.Text)+1;
    if not SearchSQL(edtSearch.Text) then
      edtSearch.Text := '';
    Key := #0;
  end
  else if Key = #8 then begin { Backspace }
    if edtSearch.Text<>'' then begin
      edtSearch.Text := '';
      Key := #0;
    end;
  end;
end;

procedure TfrmStat_gosti.btnTiskajClick(Sender: TObject);
begin
  try
    if QR_Stat_gosti = nil then begin
      QR_Stat_gosti:=TQR_Stat_gosti.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_Stat_gosti');
      Prevedi_formo(19, QR_Stat_gosti);
    end;

    TiskajStatistikoGostov;

    dmKronologija.VpisiKronologijo(IzbraniObrat,AppGlob.Uporabnik,Now, 'STATISTIKA GOSTOV - TISKANJE');

  finally
    QR_Stat_gosti.Free;
    QR_Stat_gosti:=Nil;
  end;
end;

procedure TfrmStat_gosti.grdGostiTitleClick(Column: TColumn);
var
  I,Sort : integer;
begin
  if (Column.FieldName = 'Priimek_G') OR
     (Column.FieldName = 'NAZIV') then
    Sort := 0
  else if Column.FieldName = 'NAS_POSTA' then
    Sort := 1
  else if Column.FieldName = 'NAS_KRAJ' then
    Sort := 2
  else if Column.FieldName = 'OZNAKA' then
    Sort := 3
  else if Column.FieldName = 'DAT_ROJSTVA' then
    Sort := 4
  else if Column.FieldName = 'BIVANJA' then
    Sort := 5
  else if Column.FieldName = 'ST_NOCI' then
    Sort := 14
  else if Column.FieldName = 'NOCITVE' then
    Sort := 6
  else if Column.FieldName = 'ZNESEK' then
    Sort := 7
  else if Column.FieldName = 'POPUST' then
    Sort := 8
  else if Column.FieldName = 'PROMET_H' then
    Sort := 9
  else if Column.FieldName = 'PROMET_D' then
    Sort := 10
  else if Column.FieldName = 'PROMET_Z' then
    Sort := 11
  else if Column.FieldName = 'PRIPADNOST' then
    Sort := 12
  else if Column.FieldName = 'SporocPrek' then
    Sort := 13
  else if Column.FieldName = 'SPOROCILA' then
    Sort := 15
  else if Column.FieldName = 'GOST_ID' then
    Sort := 16
  else if Column.FieldName = 'Ime_G' then
    Sort := 17
  else if Column.FieldName = 'NAS_ULICA' then
    Sort := 18
  else if Column.FieldName = 'NAZIV_S' then
    Sort := 19
  else if Column.FieldName = 'NAZIV_D' then
    Sort := 20
  else if Column.FieldName = 'SPOL' then
    Sort := 21
  else if Column.FieldName = 'DATUM_SPREMEMBE' then
    Sort := 22
  else if Column.FieldName = 'OSEBA_SPREMEMBE' then
    Sort := 23
  else if Column.FieldName = 'EMAIL' then
    Sort := 24
  else
    Exit;



  for I:=0 to grdGosti.Columns.Count-1 do
    grdGosti.Columns.Items[I].Title.Color := clBtnFace;

  Column.Title.Color := $0080FFFF; // clHighlightText;

  PostaviStavek(Sort);

  sqlGosti.Close;
  sqlGosti.SQL.Clear;
  sqlGosti.SQL.Add(Stavek);
  sqlGosti.Open;

end;

procedure TfrmStat_gosti.cbClanClick(Sender: TObject);
begin
  edDatumClan.Enabled := cbClan.Checked;
end;

procedure TfrmStat_gosti.cbDatumClick(Sender: TObject);
begin
  if cbDatum.Checked then begin
    EditDatumBivaOd.Visible := true;
    EditDatumBivaDo.Visible := true;
    Label18.Visible := true;
    ActiveControl := EditDatumBivaOd;
  end
  else begin
    EditDatumBivaOd.Visible := false;
    EditDatumBivaDo.Visible := false;
    Label18.Visible := false;
  end
end;

procedure TfrmStat_gosti.BitBtn1Click(Sender: TObject);
var
  ImeDat : string;
begin
  if RazbijP_I_prm then begin
    sqlGostiNAZIV.Visible := false;
    sqlGostiPriimek_G.Visible := true;
    sqlGostiIme_G.Visible := true;
  end
  else begin
    sqlGostiNAZIV.Visible := true;
    sqlGostiPriimek_G.Visible := false;
    sqlGostiIme_G.Visible := false;
  end;


  {sqlGostiSPOL.Visible := false;}
  {sqlGostiDAT_ROJSTVA.Visible := false;}
  sqlGostiSPOROCILA.Visible := false;
  sqlGostiPRIPADNOST.Visible := Pripadnost_prm;
  sqlGostiOZNAKA.Visible := false;
  sqlGostiNAZIV_S.Visible := false;

  try

    if IzbiraPoti_prm then begin
      if dmObracun.PodajImeExcel(PotGosti_prm, 'GOSTI', ImeDat) then begin
        SaveToAscii(sqlGosti,ImeDat,true,true);
        SplosnoSporocilo('Postopek je zakljuèen');
      end;
    end
    else begin
      SaveToAscii(sqlGosti ,PotGosti_prm+'GOSTI.CSV',true,false);
      SplosnoSporocilo('Postopek je zakljuèen');
    end;

    dmKronologija.VpisiKronologijo(IzbraniObrat,AppGlob.Uporabnik,Now, 'STATISTIKA GOSTOV - EXCEL');

  except
  end;

  {sqlGostiSPOL.Visible := true;}
  {sqlGostiDAT_ROJSTVA.Visible := true;}
  sqlGostiSPOROCILA.Visible := true;
  sqlGostiOZNAKA.Visible := true;
  sqlGostiNAZIV_S.Visible := true;
end;

procedure TfrmStat_gosti.rgDestClick(Sender: TObject);
begin
  if rgDest.ItemIndex = 0 then begin
    cbDestinac.Visible := false;
  end
  else begin
    cbDestinac.Visible := true;
  end;
  cbDestinacChange(Self);


  if rgDest.ItemIndex <> 0 then
    rgDest.Color := $0080FFFF
  else
    rgDest.Color := clBtnFace;
end;

procedure TfrmStat_gosti.rgDodStorClick(Sender: TObject);
begin
  if rgDodStor.ItemIndex = 0 then begin
    edDodStor.Visible := false;
    Label57.Visible := false;
  end
  else begin
    edDodStor.Visible := true;
    Label57.Visible := true;
  end;

  if rgDodStor.ItemIndex <> 0 then
    rgDodStor.Color := $0080FFFF
  else
    rgDodStor.Color := clBtnFace;
end;

procedure TfrmStat_gosti.rgObratClick(Sender: TObject);
begin
  if rgObrat.ItemIndex = 0 then begin
    cbObrat.Visible := false;
  end
  else begin
    cbObrat.Visible := true;
  end;

  if ( ((Recepcija_prm = 'PALACE') OR (Recepcija_prm = 'HIT')) AND (rgObrat.ItemIndex = 0)) OR
     ( (not((Recepcija_prm = 'PALACE') OR (Recepcija_prm = 'HIT'))) AND (rgObrat.ItemIndex <> 0)) then
    rgObrat.Color := $0080FFFF
  else
    rgObrat.Color := clBtnFace;
end;

procedure TfrmStat_gosti.cmbDrzavaChange(Sender: TObject);
begin
  Drzava := sqlDrzavaDRZAVA_ID.AsInteger;
end;

procedure TfrmStat_gosti.rgVrstaClick(Sender: TObject);
begin
  if rgVrsta.ItemIndex = 2 then begin
    cbDrzava.Visible := true;
    if cbDrzava.Checked then
      cmbDrzava.Visible := true
    else
      cmbDrzava.Visible := false;
  end
  else begin
    cbDrzava.Visible := false;
    cmbDrzava.Visible := false;
  end;

  if rgVrsta.ItemIndex <> 0 then
    rgVrsta.Color := $0080FFFF
  else
    rgVrsta.Color := clBtnFace;
end;

procedure TfrmStat_gosti.cbDrzavaClick(Sender: TObject);
begin
  if cbDrzava.Checked then begin
    cmbDrzava.Visible := true;
    ActiveControl := cmbDrzava;
  end
  else begin
    cmbDrzava.Visible := false;
  end;
end;

procedure TfrmStat_gosti.rgTip_gostaClick(Sender: TObject);
begin
  if rgTip_gosta.ItemIndex = 0 then begin
    edTipiG.Visible := false;
    Label48.Visible := false;
  end
  else begin
    edTipiG.Visible := true;
    Label48.Visible := true;
  end;

  if rgTip_gosta.ItemIndex <> 0 then
    rgTip_gosta.Color := $0080FFFF
  else
    rgTip_gosta.Color := clBtnFace;
end;

procedure TfrmStat_gosti.rgTip_programClick(Sender: TObject);
begin
  if rgTip_program.ItemIndex = 0 then begin
    edTipiP.Visible := false;
    Label17.Visible := false;
  end
  else begin
    edTipiP.Visible := true;
    Label17.Visible := true;
  end;

  if rgTip_program.ItemIndex <> 0 then
    rgTip_program.Color := $0080FFFF
  else
    rgTip_program.Color := clBtnFace;
end;

procedure TfrmStat_gosti.rgProdKanalClick(Sender: TObject);
begin
  if rgProdKanal.ItemIndex = 0 then begin
    edTipiPK.Visible := false;
    Label20.Visible := false;
  end
  else begin
    edTipiPK.Visible := true;
    Label20.Visible := true;
  end;

  if rgProdKanal.ItemIndex <> 0 then
    rgProdKanal.Color := $0080FFFF
  else
    rgProdKanal.Color := clBtnFace;
end;

procedure TfrmStat_gosti.edTipiGKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  Sif : Integer;
  Naz,NizSif,NizNaz : string;
begin
  case Key of
    VK_F2     : if ListaTipovGostaMulti(Sif,Naz,NizSif,NizNaz) then begin
                  NizTipiG := NizSif;
                  edTipiG.Text := NizNaz;
                end;
    VK_BACK   : begin
                  NizTipiG := '';
                  edTipiG.Text := '';
                end;
  end;
end;

procedure TfrmStat_gosti.edTipiPKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  Sif : Integer;
  Naz,NizSif,NizNaz : string;
begin
  case Key of
    VK_F2     : if ListaTipovProgramovMulti(0,Sif,Naz,NizSif,NizNaz) then begin
                  NizTipiP := NizSif;
                  edTipiP.Text := NizNaz;
                end;
    VK_BACK   : begin
                  NizTipiP := '';
                  edTipiP.Text := '';
                end;
  end;
end;

procedure TfrmStat_gosti.edTipiPKKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  Sif : Integer;
  Naz,NizSif,NizNaz : string;
begin
  case Key of
    VK_F2     : if ListaProdKanalovMulti(0,Sif,Naz,NizSif,NizNaz) then begin
                  NizTipiPK := NizSif;
                  edTipiPK.Text := NizNaz;
                end;
    VK_BACK   : begin
                  NizTipiPK := '';
                  edTipiPK.Text := '';
                end;
  end;
end;


procedure TfrmStat_gosti.sqlGostiCalcFields(DataSet: TDataSet);
var
  N,N1 : LongInt;
  P_I_gosta, SubIme : string;
begin
  P_I_gosta := Trim(sqlGosti['NAZIV']);
  N := Pos(' ',P_I_gosta);
  if N > 0 then begin
    if N <= 4 then begin
      SubIme := Copy(P_I_gosta,N+1,Length(P_I_gosta)-N+1);
      N1 := Pos(' ',SubIme);
      if N1 > 0 then
        N := N + N1;
    end;
    sqlGosti['Priimek_G'] := Copy(P_I_gosta,1,N-1);
    sqlGosti['Ime_G'] := Copy(P_I_gosta,N+1,Length(P_I_gosta)-N+1);
  end
  else  begin
    sqlGosti['Priimek_G'] := P_I_gosta;
    sqlGosti['Ime_G'] := '';
  end;

  sqlGostiSporocPrek.AsString := '';
  if copy(sqlGostiSPOROCILA_PREK.AsString,1,1) = '1' then
    sqlGostiSporocPrek.AsString := sqlGostiSporocPrek.AsString + PrevedenTekst('Pošta')+';';
  if copy(sqlGostiSPOROCILA_PREK.AsString,2,1) = '1' then
    sqlGostiSporocPrek.AsString := sqlGostiSporocPrek.AsString + PrevedenTekst('E-mail')+';';
  if copy(sqlGostiSPOROCILA_PREK.AsString,3,1) = '1' then
    sqlGostiSporocPrek.AsString := sqlGostiSporocPrek.AsString + PrevedenTekst('Telefon')+';';


  if SAVA_Tocka_prm and  (sqlGostiCRM.AsInteger=1) then
    sqlGostiCRM_STATUS.AsString := NazivCRM_razreda(sqlGostiNIVO_CLANSTVA.AsInteger);

end;

procedure TfrmStat_gosti.cmbTip_prostoraChange(Sender: TObject);
begin
  Tip_prostora := sqlTip_prostoraTIP_PROSTOR_ID.AsInteger;
  cmbTip_prostoraExit(Sender);
end;

procedure TfrmStat_gosti.rgTip_prostoraClick(Sender: TObject);
begin
  if rgTip_prostora.ItemIndex = 0 then begin
    cmbTip_prostora.Visible := false;
    Label28.Visible := false;

    cbStoritve.Visible := false;
    lblStoritve.Visible := false;
  end
  else begin
    cmbTip_prostora.Visible := true;
    Label28.Visible := true;

    cbStoritve.Visible := true;
    lblStoritve.Visible := true;
  end;

  if rgTip_prostora.ItemIndex <> 0 then
    rgTip_prostora.Color := $0080FFFF
  else
    rgTip_prostora.Color := clBtnFace;
end;

procedure TfrmStat_gosti.cmbTip_prostoraExit(Sender: TObject);
var
  Prvi : boolean;
begin
  OpisStor := '';
  SifreStor := '(';

  try
    dmSQL.Query('select STORITEV.NAZIV, TIP_PROSTOR_STORITEV.STORITEV_ID '+
                 ' from TIP_PROSTOR_STORITEV,STORITEV '+
                ' where TIP_PROSTOR_STORITEV.STORITEV_ID = STORITEV.STORITEV_ID '+
                  ' and STORITEV.VRSTA_STORITVE = 3 '+
                  ' and TIP_PROSTOR_STORITEV.TIP_PROSTOR_ID = '+IntToStr(Tip_prostora), 'dbRecepc');

    Prvi := true;
    while (not dmSQL.SQL.EOF) do begin

      if Prvi then begin
        OpisStor := OpisStor + Trim(dmSQL.SQL.FieldByName('NAZIV').AsString);
        SifreStor := SifreStor + IntToStr(dmSQL.SQL.FieldByName('STORITEV_ID').AsInteger);
        Prvi := false;
      end
      else begin
        OpisStor := OpisStor + ', ' + Trim(dmSQL.SQL.FieldByName('NAZIV').AsString);
        SifreStor := SifreStor + ',' + IntToStr(dmSQL.SQL.FieldByName('STORITEV_ID').AsInteger);
      end;

      dmSQL.SQL.Next;
    end;
  except
  end;

  lblStoritve.Caption := OpisStor;
  SifreStor := SifreStor + ')';
end;

procedure TfrmStat_gosti.cbStoritveClick(Sender: TObject);
begin
  if cbStoritve.Checked then
    lblStoritve.Font.Style := [fsBold]
  else
    lblStoritve.Font.Style := [];
end;

procedure TfrmStat_gosti.FormCreate(Sender: TObject);
begin
  if Prevedi_prm then begin
    rgVrsta.Items.Text := 'SVI'+#13+'DOMAÈI'+#13+'STRANI';
    rgStatus.Items.Text := 'SVI'+#13+'IZABRANI';
    rgTip_gosta.Items.Text := 'SVI'+#13+'IZABRANI';
    rgTip_program.Items.Text := 'SVI'+#13+'IZABRANI';
    rgProdKanal.Items.Text := 'SVI'+#13+'IZABRANI';
    rgKategorija.Items.Text := 'SVI'+#13+'IZABRANI';
    rgTip_prostora.Items.Text := 'SVI'+#13+'IZABRANI';
    rgSporocila.Items.Text := 'SVI'+#13+'DA';
    rgRojstniDan.Items.Text := 'SVI'+#13+'IZABRANI';
    rgStarost.Items.Text := 'SVI'+#13+'IZABRANI';
    rgZadnjeBivanje.Items.Text := 'SVI'+#13+'OMEJITEV';
  end;
end;

procedure TfrmStat_gosti.edOdKredKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  SifK : LongInt;
  NazK : string;
begin
  case Key of
    VK_F2     : if ListaPartnerjev(SifK,NazK) then begin
                  OdKreditor := SifK;
                  edOdKred.Text := IntToStr(SifK);
                  NazivOdKred.Text := NazK;
                end;
    VK_BACK   : begin
                  OdKreditor := 0;
                  edOdKred.Text := '';
                  NazivOdKred.Text := '';
                end;
  end;
end;

procedure TfrmStat_gosti.rgKategorijaClick(Sender: TObject);
begin
  if rgKategorija.ItemIndex = 0 then begin
    edKategorij.Visible := false;
    Label55.Visible := false;
  end
  else begin
    edKategorij.Visible := true;
    Label55.Visible := true;
  end;

  if rgKategorija.ItemIndex <> 0 then
    rgKategorija.Color := $0080FFFF
  else
    rgKategorija.Color := clBtnFace;
end;

procedure TfrmStat_gosti.rgKreditClick(Sender: TObject);
begin
  if rgKredit.ItemIndex = 0 then begin
    Label31.Visible := false;
    edOdKred.Visible := false;
    NazivOdKred.Visible := false;
    Label32.Visible := false;
  end
  else begin
    Label31.Visible := true;
    edOdKred.Visible := true;
    NazivOdKred.Visible := true;
    Label32.Visible := true;
  end;

  if rgKredit.ItemIndex = 1 then
    rgZadnjeBivanje.ItemIndex := 1;

  if rgKredit.ItemIndex <> 0 then
    rgKredit.Color := $0080FFFF
  else
    rgKredit.Color := clBtnFace;
end;

procedure TfrmStat_gosti.rgCenikClick(Sender: TObject);
begin
  if (rgCenik.ItemIndex = 0) OR (Recepcija_prm='PALACE') then begin
    Label33.Visible := false;
    edSifCeniki.Visible := false;
    Label34.Visible := false;
  end
  else begin
    Label33.Visible := true;
    edSifCeniki.Visible := true;
    Label34.Visible := true;
  end;

  if rgCenik.ItemIndex = 1 then
    rgZadnjeBivanje.ItemIndex := 1;

  if rgCenik.ItemIndex <> 0 then
    rgCenik.Color := $0080FFFF
  else
    rgCenik.Color := clBtnFace;
end;

procedure TfrmStat_gosti.edSifCenikiExit(Sender: TObject);
begin
  try
    if edSifCeniki.Text <> '' then
      SifCeniki := '('+ edSifCeniki.Text +')'
    else if ActiveControl = grdGosti then
      ActiveControl := edSifCeniki
    else
      rgCenik.ItemIndex := 0;
  except
    ActiveControl := edSifCeniki;
  end;
end;

procedure TfrmStat_gosti.edSifCenikiKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  Pogodba,Partner : LongInt;
  Naziv : string;
begin
  case Key of
    VK_F2     : if ListaPogodb(OdKreditor, Pogodba,Partner,Naziv) then begin
                  if Trim(edSifCeniki.Text) = '' then
                    edSifCeniki.Text := IntToStr(Pogodba)
                  else
                    edSifCeniki.Text := edSifCeniki.Text + ', ' + IntToStr(Pogodba);
                end;
  end;
end;

procedure TfrmStat_gosti.edPonudbeKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  Sif : Integer;
  Naz,NizSif,NizNaz : string;
begin
  case Key of
    VK_F2     : if ListaPonudbMulti(Sif,Naz,NizSif,NizNaz) then begin
                  NizPonudb := NizSif;
                  edPonudbe.Text := NizNaz;
                end;
    VK_BACK   : begin
                  NizPonudb := '';
                  edPonudbe.Text := '';
                end;
  end;
end;

procedure TfrmStat_gosti.rgPonudbeClick(Sender: TObject);
begin
  if rgPonudbe.ItemIndex = 0 then begin
    edPonudbe.Visible := false;
    Label38.Visible := false;
  end
  else begin
    edPonudbe.Visible := true;
    Label38.Visible := true;
  end;

  if rgPonudbe.ItemIndex <> 0 then
    rgPonudbe.Color := $0080FFFF
  else
    rgPonudbe.Color := clBtnFace;
end;

procedure TfrmStat_gosti.btnVsebinaGostaClick(Sender: TObject);
var Obrat_save,Obrat : integer;
    st_gosta : double;
begin
  Obrat_save := dmObracun.TekociObrat;
  if Recepcija_prm='HIT' then
    Obrat := IzbraniObrat
  else
    Obrat := 0;
  Globals.TekociObrat := Obrat;
  st_gosta := sqlGostiGOST_ID.Value;

  try
    if frmZgodovinaGosta = nil then begin
      frmZgodovinaGosta:=TfrmZgodovinaGosta.create(self);
      Prevedi_formo(18, frmZgodovinaGosta);
    end;

    frmZgodovinaGosta.ObdelajZgodovinoGosta(st_gosta);

  finally
    frmZgodovinaGosta.Free;
    frmZgodovinaGosta:=Nil;
  end;

  dmObracun.TekociObrat := Obrat_save;
  Globals.TekociObrat := Obrat_save;
end;

procedure TfrmStat_gosti.BitBtn2Click(Sender: TObject);
begin
  pnl_SMS.Show;
end;

procedure TfrmStat_gosti.BtnOKClick(Sender: TObject);
var
  st_gosta : double;
  telefon : double;

  function PosljiSMS : boolean;
  var
    g:Tguid;
    koda:string;
  begin
    Result := false;

    g := Tguid.Empty;
    koda:=g.NewGuid.ToString;
    Koda:=koda.Replace('-','');
    Koda:=koda.Replace('{','');
    Koda:=koda.Replace('}','');

    dmsql.exec('insert into SMS (SMS_GUID, DATURA_VPISANO, TELEFONSKA, SMS_VSEBINA,'+
                                'IZVOR_1, IZVOR_2, IZVOR_3)'+
               ' values ('+#39+Koda+#39+','+
                         FormatSQLDateTime(Now)+','+
                         FloatToStr(telefon)+','+
                         #39+cxMemo1.Text+#39+','+
                         #39+'RCP'+#39+','+
                         #39+'STATISTIKA_GOSTOV'+#39+','+
                         FloatToStr(st_gosta) + ')','DBRECEPC');

    Result := dmSQL.SQL.RowsAffected > 0;
  end;

  function JeTelefonOK(tel : string) : boolean;
  begin
    Result := tel <> '';

    if Result then begin

      tel := LTrimS(tel,'+');
      tel := LTrim0(tel);
      tel := Replace(tel,' ','',false);
      tel := Replace(tel,'-','',false);
      tel := Replace(tel,'/','',false);
      tel := Replace(tel,'\','',false);

      if IsNumeric(tel) then begin
        if Length(tel) < 9 then
          tel := '386'+tel;

        telefon := StrToFloat(tel);
      end
      else
        Result := false;
    end;

  end;

var
  Tel_gosta : string;
begin
  if (cxMemo1.Text <> '') AND
     (MessageDlg(PrevedenTekst('Potrdi pošiljanja SMS sporoèil?'),mtConfirmation,[mbYes,mbNo],0)=mrYes) then begin

    pnl_SMS.Hide;

    sqlGosti.DisableControls;
    sqlGosti.First;
    while not sqlGosti.Eof do begin

      if Trim(sqlGostiTEL_GSM.AsString) <> '' then
        Tel_gosta := Trim(sqlGostiTEL_GSM.AsString)
      else if Trim(sqlGostiTEL.AsString) <> '' then
        Tel_gosta := Trim(sqlGostiTEL.AsString)
      else
        Tel_gosta := '';

      if (Tel_gosta <> '') and JeTelefonOK(Tel_gosta) then begin
        st_gosta := sqlGostiGOST_ID.Value;
        PosljiSMS;
      end;

      sqlGosti.Next;
    end;

    sqlGosti.First;
    sqlGosti.EnableControls;

    SplosnoSporocilo('Postopek je zakljuèen');

  end;
end;

procedure TfrmStat_gosti. BitBtn3Click(Sender: TObject);
begin
  pnl_SMS.Hide;
end;

procedure TfrmStat_gosti.btnPodatGostaClick(Sender: TObject);
var
  OK : boolean;
  st_gosta : double;
begin
  st_gosta := sqlGostiGOST_ID.Value;
  dmGosti.aktivengost:=sqlGostiGOST_ID.Value;
  dmGosti.tblgosti.Close;
  dmGosti.tblgosti.Open;

  dlgGosti.IzPrijave := false;
  OK := dlgGosti.spreminjanje;
  if OK OR HIT_GOST_prm then begin
    sqlGosti.Close;
    sqlGosti.Open;
    sqlGosti.Locate('GOST_ID',st_gosta,[]);
  end;
end;

procedure TfrmStat_gosti.grdGostiDrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
begin
  if SAVA_Tocka_prm AND (sqlGostiCRM.AsInteger=1) then

    with Sender as TDBGrid do begin
      if (State <> [gdSelected]) AND (State <> [gdSelected,gdFocused]) then
        Canvas.Font.Color:= clGreen;
      Canvas.Font.Style := [fsBold];
      DefaultDrawColumnCell(Rect,DataCol,Column,State);
    end;

end;

procedure TfrmStat_gosti.cbObratChange(Sender: TObject);
begin
  IzbraniObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
end;

procedure TfrmStat_gosti.cbDestinacChange(Sender: TObject);
begin
  if rgDest.ItemIndex = 0 then
    IzbranaDestinac := 0
  else
    IzbranaDestinac := SifraDestinacIzPozicije(cbDestinac.ItemIndex);

  KreirajSeznamObratov_plahta;
  cbObrat.Items.Assign(SeznamObratov_plahta);

  cbObrat.ItemIndex := 0;
  cbObratChange(Self);

  if IzbranaDestinac <> 0 then
    rgZadnjeBivanje.ItemIndex := 1;
end;

procedure TfrmStat_gosti.rgSporocilaClick(Sender: TObject);
begin
  if rgSporocila.ItemIndex <> 1 then
    rgSporocila.Color := $0080FFFF
  else
    rgSporocila.Color := clBtnFace;
end;

procedure TfrmStat_gosti.rgEmailClick(Sender: TObject);
begin
  if rgEmail.ItemIndex <> 0 then
    rgEmail.Color := $0080FFFF
  else
    rgEmail.Color := clBtnFace;
end;

procedure TfrmStat_gosti.rgViaClick(Sender: TObject);
begin
  if rgVia.ItemIndex <> 0 then
    rgVia.Color := $0080FFFF
  else
    rgVia.Color := clBtnFace;
end;

procedure TfrmStat_gosti.rgObrazecClick(Sender: TObject);
begin
  if rgObrazec.ItemIndex <> 0 then
    rgObrazec.Color := $0080FFFF
  else
    rgObrazec.Color := clBtnFace;
end;

procedure TfrmStat_gosti.rgCRMClick(Sender: TObject);
begin
  if rgCRM.ItemIndex <> 0 then
    rgCRM.Color := $0080FFFF
  else
    rgCRM.Color := clBtnFace;
end;

end.
