unit FormSprememba;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, StdCtrls, Buttons, ExtCtrls, ComCtrls, wwdblook, wwdbedit, Wwdotdot, 
  Wwdbcomb, Mask, Db, wwdbdatetimepicker, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit,
  cxMaskEdit, cxDropDownEdit;

//{$DEFINE HIT_GOST}

type
  TfrmSprememba = class(TForm)
    ScrollBox1: TScrollBox;
    StatusBar1: TStatusBar;
    pnlGumbi: TPanel;
    BtnOK: TBitBtn;
    BtnCancel: TBitBtn;
    Panel1: TPanel;
    Label9: TLabel;
    Label10: TLabel;
    Panel2: TPanel;
    Panel3: TPanel;
    Label24: TLabel;
    PROSTOR_ID: TEdit;
    Label20: TLabel;
    LegaSobe: TLabel;
    Label22: TLabel;
    VALUTA_ID: TEdit;
    VALUTA: TEdit;
    Label34: TLabel;
    cbPogodbaID: TwwDBLookupCombo;
    Label25: TLabel;
    STORITEV_ID: TEdit;
    STORITEV: TEdit;
    CenaStoritve_B: TEdit;
    ov1: TLabel;
    Panel4: TPanel;
    Label28: TLabel;
    POPUST_ID: TEdit;
    POPUST: TEdit;
    POPUST_ODS: TEdit;
    Label21: TLabel;
    ZnizanaCena_B: TEdit;
    ov4: TLabel;
    Label33: TLabel;
    cbObroki: TComboBox;
    Label18: TLabel;
    Label3: TLabel;
    ComboBox1: TComboBox;
    ComboBox2: TComboBox;
    sqlCeniki: TFDQuery;
    sqlCenikiNAZIV: TStringField;
    sqlCenikiCENIK_ID: TFloatField;
    edDatumOd: TwwDBDateTimePicker;
    edDatumDo: TwwDBDateTimePicker;
    sqlPrijave_v_skupini: TFDQuery;
    sqlPrijave_v_skupiniPRIJAVA_ID: TFloatField;
    sqlPrijave_v_skupiniDAT_PRI: TDateTimeField;
    sqlPrijave_v_skupiniDAT_ODH: TDateTimeField;
    sqlPrijave_v_sobi: TFDQuery;
    sqlPrijave_v_sobiPRIJAVA_ID: TFloatField;
    sqlPrijave_v_sobiDAT_PRI: TDateTimeField;
    sqlPrijave_v_sobiDAT_ODH: TDateTimeField;
    Panel5: TPanel;
    btnOdhod: TSpeedButton;
    btnStoritev: TSpeedButton;
    Label1: TLabel;
    Panel6: TPanel;
    cbSoba: TCheckBox;
    cbSkupina: TCheckBox;
    sqlPrijave_v_skupiniSTORITEV_ID: TFloatField;
    POGODBA_ID: TEdit;
    edAgPopust: TEdit;
    Label2: TLabel;
    Panel7: TPanel;
    Label7: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    ed_Z: TEdit;
    edNazivZ: TEdit;
    ed_K: TEdit;
    edNazivK: TEdit;
    ed_V: TEdit;
    edNazivV: TEdit;
    Label5: TLabel;
    Label6: TLabel;
    cbPrvaStoritev: TComboBox;
    cbZadnjaStoritev: TComboBox;
    sqlCene_stor: TFDQuery;
    sqlCene_storPOGODBA_ID: TFloatField;
    sqlCene_storOBRAT_ID: TFloatField;
    sqlCene_storD_OD: TDateTimeField;
    sqlCene_storD_DO: TDateTimeField;
    sqlCene_storVRSTA_STORITVE: TFloatField;
    sqlCene_storSTORITEV_ID: TFloatField;
    sqlCene_storCENIK_AI: TFloatField;
    sqlCene_storCENA: TFloatField;
    Panel8: TPanel;
    Label13: TLabel;
    edtOpomba: TEdit;
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure FormShow(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure PROSTOR_IDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure VALUTA_IDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure VALUTA_IDExit(Sender: TObject);
    procedure PROSTOR_IDExit(Sender: TObject);
    procedure cbPogodbaIDChange(Sender: TObject);
    procedure cbObrokiEnter(Sender: TObject);
    procedure cbObrokiExit(Sender: TObject);
    procedure STORITEV_IDChange(Sender: TObject);
    procedure STORITEV_IDExit(Sender: TObject);
    procedure edDatumDoExit(Sender: TObject);
    procedure edDatumOdExit(Sender: TObject);
    procedure STORITEV_IDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure VALUTA_IDChange(Sender: TObject);
    procedure POPUST_IDChange(Sender: TObject);
    procedure POPUST_IDExit(Sender: TObject);
    procedure POPUST_IDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure POPUST_ODSChange(Sender: TObject);
    procedure POPUST_ODSExit(Sender: TObject);
    procedure ZnizanaCena_BExit(Sender: TObject);
    procedure BtnOKClick(Sender: TObject);
    procedure btnStoritevClick(Sender: TObject);
    procedure POGODBA_IDExit(Sender: TObject);
    procedure cbPogodbaIDExit(Sender: TObject);
    procedure POGODBA_IDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure CenaStoritve_BChange(Sender: TObject);
    procedure edAgPopustChange(Sender: TObject);
    procedure ed_KExit(Sender: TObject);
    procedure ed_KKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure ed_VExit(Sender: TObject);
    procedure ed_VKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure ed_ZExit(Sender: TObject);
    procedure ed_ZKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure CenaStoritve_BExit(Sender: TObject);
  private
    { Private declarations }
    FTestiraj,FKomnent : Boolean;
    DatOd, DatDo, StoritevDatDo : TDateTime;
    Premestitev_id : Integer;

    ZacetniDatumPaketa, DatOd_1, DatDo_1 : TDateTime;
    Soba_1, TipId_1 : Integer;

    Postrezba_1,Zaseda_1,Fiks_1,Stor_P_1,Stor_O_1,Stor_P,Stor_O : string;
    Prijavljen, PrviObroki : string;

    SifraPogodbe_1,ValutaId_1,VrstaStor_1,StoritevAi_1,StoritevId_1,StoritevId_A, PopustId_1,PopustId_2,AgPopustId_1 : Integer;
    CenaStor_1,CenaStor_2,PopustOds_1,PopustOds_2, AgPopustOds_1,AgPopustOds_2 : Double;

    Soba, TipId, VrstaProstor : Integer;

    SifraPogodbe, ValutaId, VrstaStor,StoritevAi,StoritevId, PopustId,AgPopustId : Integer;
    CenaStor, PopustOds, AgPopustOds : Double;

    OblikaPaketa,OdbitekNaDan : Integer;

    DodatnoLezisce : boolean;
    ObrokiSave : integer;

    SpolGosta,FiksCena : string;
    JeSoba,JeSkupina,ZakleniPTT : boolean;

    GostID : Double;
    GostIme : string;
    TipG_ID, Garanc, SkupID : Integer;

    Koristi_N,Koristi_O,Koristi_T : double;

    Curr_SM_Z_1, Curr_SM_K_1, Curr_SM_V_1,
    Curr_SM_Z, Curr_SM_K, Curr_SM_V : integer;

    function sifraSpola:integer;
    function PrvaSifraSpola:integer;
    procedure Postavi_cbPogodbaID;
    function CenaSPopustom(ZacCena,Procent,AgPop:Double):Double;
    function CenaBivAllPopusti(ZacCena:Double):Double;
    function CenaBivSPopustom(ZacCena:Double):Double;
    procedure PostaviVidnostZnizaneCene;
    function Priselitev(tip,soba:integer):boolean;
    function Storitev_Ni_popust : boolean;
    procedure PostaviOtroskiPopust(brisi : boolean);
    procedure DolociPostrezbo;
    procedure ZapisiSprememboPrijavi(Prijava : LongInt);
    function ObdelajCeloSkupino : boolean;
    function ObdelajCeloSobo : boolean;
    procedure PostaviPorociloZaKuhinjo(Soba1,Soba2 : Integer);
    procedure PreveriCenoIzRez(Pog_ID,S_ID,S_AI : integer; pozor : boolean);
    function PodatkiOK : boolean;
    procedure PodajObroke_SM;
    function PlacanVnaprej : boolean;
  public
    { Public declarations }
    Selitev_v_sobo : integer;
  end;

var
  frmSprememba: TfrmSprememba;

implementation

uses
  FormSaldoSobe, {$IFDEF HIT_GOST}
  HITosebe_API, {$ENDIF}
  DataKartPrij, DataTecaji, UnitPrevod, FormListek, DataPremestitve, Appglob,
  DataSQL, DialogPrijave,global_params,Globals,DataStor_Cenik,UnitListeREC,DataProstori,
  UnitKonvertSQL,StrFunc,DataCheckPtt,DataKronologija, DataGosti,
  DataDolocilaOsnova, DialogPalisada, FormStylesRcp;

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

procedure TfrmSprememba.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin                        { if it's an enter key }
    Key := #0;                                   { eat enter key }
    Perform(WM_NEXTDLGCTL, 0, 0);                { move to next control }
  end;
end;

function TfrmSprememba.sifraSpola:integer;
begin
  if ComboBox1.ItemIndex = 0 {ALI_ZASEDA_LEZ='N'} then
    result:=$FF
  else
    if SpolGosta='M' then result:=0 else result:=1;
end;

function TfrmSprememba.PrvaSifraSpola:integer;
begin
  if Zaseda_1='N' then result:=$FF else
    if SpolGosta='M' then result:=0 else result:=1;
end;


Function TfrmSprememba.CenaSPopustom(ZacCena,Procent,AgPop:Double):Double;
begin
  Result:=ZacCena;

  if Procent<>0 then
    Result := Result - (Result*Procent/100);

  if AgPop<>0 then
    Result := Result - (Result*AgPop/100);
end;

Function TfrmSprememba.CenaBivAllPopusti(ZacCena:Double):Double;
var CenaDajatev:Double;
begin
  Result:=ZacCena;

  if AgPopustOds<>0 then
    Result := Result - (Result * AgPopustOds / 100);

  if PopustOds<>0 then begin
    CenaDajatev:=OsnovnaCenaDajatevIzBivanja(StoritevAi,ValutaId);
    Result := Result - ((Result-CenaDajatev)*PopustOds/100);
  end;
end;

Function TfrmSprememba.CenaBivSPopustom(ZacCena:Double):Double;
var CenaDajatev:Double;
begin
  if PopustOds<>0 then begin
    CenaDajatev:=OsnovnaCenaDajatevIzBivanja(StoritevAi,ValutaId);
    Result:=ZacCena-((ZacCena-CenaDajatev)*PopustOds/100);
  end
  else
    Result:=ZacCena;
end;

procedure TfrmSprememba.PostaviVidnostZnizaneCene;
begin
  ZnizanaCena_B.Visible := PopustId<>0;
  ov4.Visible := PopustId<>0;
  ZnizanaCena_B.Enabled := ZnizanaCena_B.Visible AND (PopustOds=0);
end;

procedure TfrmSprememba.DolociPostrezbo;
var
  Z,K,V,SifraZ,SifraK,SifraV:Integer;
begin
  try
    if ((Recepcija_prm='PALACE')OR(Recepcija_prm='ADRIA')) AND (PopustOds=100) AND ( (Date - Int(DatRojen)) < (Status_otrok_prm * 365) ) then
      cbObroki.ItemIndex := 0
    else begin
      DolociObrokeStoritve(StoritevAi,Z,K,V,SifraZ,SifraK,SifraV);
      cbObroki.ItemIndex := dmPremestitve.IndeksOdObrokov(IntToStr(Z)+
                                                          IntToStr(K)+
                                                          IntToStr(V));
    end;

    ObrokiSave := cbObroki.ItemIndex;
  except
  end
end;

function TfrmSprememba.ObdelajCeloSkupino : boolean;
var
  Tekst : string;
begin
  Result := false;

  if (frmPodatkiSobe.sqlGostiSKUPINA_ID.AsInteger <> 0) then begin
    sqlPrijave_v_skupini.Close;
    sqlPrijave_v_skupini.paramByName('Obrat').AsInteger:=TekociObrat;
    sqlPrijave_v_skupini.paramByName('Skup').AsInteger:=frmPodatkiSobe.sqlGostiSKUPINA_ID.AsInteger;
    sqlPrijave_v_skupini.paramByName('Rez').AsInteger:=frmPodatkiSobe.sqlGostiREZERVACIJA_ID.AsInteger;
    sqlPrijave_v_skupini.paramByName('VrstaStor').AsInteger:=VrstaStor_1;
    sqlPrijave_v_skupini.Open;

    if not sqlPrijave_v_skupini.EOF then begin
      sqlPrijave_v_skupini.Next;
      if not sqlPrijave_v_skupini.EOF then begin

        JeSkupina := true;
        cbSkupina.Enabled := true;
        cbSkupina.Checked := false;

        {if Prevedi_prm then
          Tekst := 'Gost je èlan grupe! Obrada èitave grupe?'
        else
          Tekst := 'Gost je èlan skupine! Obdelava cele skupine?';

        Result := MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrYes;
        if Result then
          sqlPrijave_v_skupini.First;}
      end;
    end;
  end;
end;

function TfrmSprememba.ObdelajCeloSobo : boolean;
var
  Tekst : string;
begin
  Result := false;

  sqlPrijave_v_sobi.Close;
  sqlPrijave_v_sobi.paramByName('Obrat').AsInteger:=TekociObrat;
  sqlPrijave_v_sobi.paramByName('Soba').AsInteger:=Soba_1;
  sqlPrijave_v_sobi.Open;

  if not sqlPrijave_v_sobi.EOF then begin
    sqlPrijave_v_sobi.Next;
    if not sqlPrijave_v_sobi.EOF then begin

      JeSoba := true;
      cbSoba.Enabled := true;
      if Recepcija_prm='DOBRNA' then
        cbSoba.Checked := false
      else
        cbSoba.Checked := frmPodatkiSobe.cbVsiGosti.Checked AND (Storitve_NaSobo(VrstaStor_1,StoritevId_1)=0);

      {if Prevedi_prm then
        Tekst := 'U sobi ime više gostiju! Obrada èitave sobe?'
      else
        Tekst := 'V sobi je veè gostov! Obdelava cele sobe?';

      Result := MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrYes;
      if Result then
        sqlPrijave_v_sobi.First
      else
        if Selitev_v_sobo<>0 then
          Selitev_v_sobo := 0;}
    end;
  end;
end;

procedure TfrmSprememba.PreveriCenoIzRez(Pog_ID,S_ID,S_AI : integer; pozor : boolean);
var
  Rez_Pog_id, Rez_S_ID, Rez_C_AI : integer;
  Rez_Cena, Cenik_Cena, PaketDS : Double;
  Rez_FiksC : string;
  Obstaja_RSD : boolean;
begin
  Obstaja_RSD := false;
  dmsql.query('select POGODBA_ID, STORITEV_ID, CENIK_AI, CENA, FIKSNA_CENA from REZERV_STORITVE_DNEVNI '+
              ' where VRSTA_STORITVE = 3 '+
                ' and REZERVACIJA_ID = ' + IntToStr(frmPodatkiSobe.sqlGostiREZERVACIJA_ID.AsInteger) +
                ' and DOLOCILO_ID = ' + IntToStr(frmPodatkiSobe.sqlGostiPOSTAVKA_ID.AsInteger),'DBRECEPC');
  if not (dmsql.Prazno) then
    Obstaja_RSD := true;

  if not Obstaja_RSD then
    dmsql.query('select POGODBA_ID, STORITEV_ID, CENIK_AI, CENA, FIKSNA_CENA from REZERV_STORITVE '+
                ' where REZERVACIJA_ID = ' + IntToStr(frmPodatkiSobe.sqlGostiREZERVACIJA_ID.AsInteger) +
                  ' and DOLOCILO_ID = ' + IntToStr(frmPodatkiSobe.sqlGostiPOSTAVKA_ID.AsInteger),'DBRECEPC');

  Rez_Pog_id := dmsql.sql.fieldbyname('POGODBA_ID').AsInteger;
  Rez_S_ID := dmsql.sql.fieldbyname('STORITEV_ID').AsInteger;
  Rez_C_AI := dmsql.sql.fieldbyname('CENIK_AI').AsInteger;
  Rez_Cena := dmsql.sql.fieldbyname('CENA').AsFloat;
  if dmsql.sql.fieldbyname('FIKSNA_CENA').AsString <> '' then
    Rez_FiksC := dmsql.sql.fieldbyname('FIKSNA_CENA').AsString
  else
    Rez_FiksC := 'N';

  if {(Rez_FiksC = 'D') AND} (Pog_ID = Rez_Pog_id) AND (S_ID = Rez_S_ID) then begin

    if Obstaja_RSD then begin
      Cenik_Cena := CenaStoritveNaDan_DnevneCene(Pog_ID,TekociObrat,TipId,
                                                 3,S_ID,TekocaValuta,DatumCenika,DatumCenika,S_ai,PaketDS);

      Cenik_Cena := Cenik_Cena + PaketDS;
    end
    else begin
      if S_AI <> 0 then
        Cenik_Cena := CenaStoritve(S_AI,TekocaValuta)
      else
        Cenik_Cena := CenaStoritveNaDan(Pog_ID,TekociObrat,
                                        3,S_ID,TekocaValuta,DatumCenika,S_ai);
    end;

    if (Cenik_Cena <> Rez_cena) AND (Cenik_Cena <> 0) then
      if (Cenik_Cena <> 100) then begin    // ABS(AgPopustOds_1-AgPopustOds)>0.0001

        if (not pozor) or
           (MessageDlg(PrevedenTekst('Ceni v rezervaciji in ceniku sta razlièni! Ali obdržim ceno iz rezervacije?'),mtConfirmation,[mbYes,mbNo],0)=mrYes) then
          AgPopustOds := 100 - (Rez_cena * 100 / Cenik_Cena)
        else
          AgPopustOds := 0;

      end
      else
        AgPopustOds := 100 - (Rez_cena * 100 / Cenik_Cena);

  end
  else
    AgPopustOds := 0;
end;


procedure TfrmSprememba.FormShow(Sender: TObject);
var
  Status,nadstropje : Integer;
  procent,ProcPop,cenaDajatev : Double;
  Lega, Ozn : string;
begin
  with frmPodatkiSobe do begin

    BtnOK.Enabled := true;

    if DefaultZaseda_prm = '' then begin
      Label20.Visible := false;
      ComboBox1.Visible := false;
    end;

    FTestiraj    := false;
    FKomnent     := true;

    DatumCenika  := DatumAktualnegaCenika(TekociObrat);
    DatumObracuna:=Trunc(DatumZadnjegaObracuna(Tekociobrat));
    TekocaPrijava:= cdsStor_prikaz.fieldbyname('PRIJAVA_ID').asinteger;
    Premestitev_id:= cdsStor_prikaz.fieldbyname('PREMESTITEV_ID').asinteger;


    sqlCeniki.Close;
    sqlCeniki.paramByName('MaxPogCen').AsInteger:=MAX_POG_CENIK;
    sqlCeniki.paramByName('Obrat').AsInteger:=Tekociobrat;
    sqlCeniki.paramByName('DatOd').AsDateTime:=sqlGostiPRIHOD.AsDateTime;
    sqlCeniki.paramByName('DatDo').AsDateTime:=sqlGostiODHOD.AsDateTime;
    sqlCeniki.Open;

    Prijavljen := sqlGostiPRIJAVLJEN.AsString;

    DatOd := DatumObracuna;
    DatDo := sqlGostiODHOD.AsDateTime;
    TekociPrihod := DatOd;
    TekociOdhod  := DatDo;
    StoritevDatDo := DatDo;

    edDatumOd.MinDate := 0;
    edDatumOd.MaxDate := 0;
    edDatumDo.MinDate := 0;
    edDatumDo.MaxDate := 0;

    edDatumOd.Date := DatOd;
    edDatumDo.Date := DatDo;

    edDatumOd.MinDate := Int(frmPodatkiSobe.sqlGostiPRIHOD.AsDateTime);
//    edDatumOd.MaxDate := dmDolocila.tblDolocilaDATUM_KON.AsDateTime-1;

    edDatumDo.MinDate := Int(frmPodatkiSobe.sqlGostiPRIHOD.AsDateTime)+1;
//    edDatumDo.MinDate := DatOd;
//    edDatumDo.MaxDate := dmDolocila.tblDolocilaDATUM_KON.AsDateTime;


    DodatnoLezisce := false;
    Soba  := sqlGostiSOBA.AsInteger;

    PROSTOR_ID.Text := IntToStr(Soba);
    VrstaProstor := VrstaProstora(TekociObrat,Soba);

    if SobaObstaja(TekociObrat,VrstaProstor,Soba, TipId,Status,nadstropje,Lega) then
      LegaSobe.Caption := Lega;

    Zaseda_1 := sqlGostiALI_ZASEDA_LEZ.AsString;
    if sqlGostiALI_ZASEDA_LEZ.AsString = 'D' then
      ComboBox1.ItemIndex := 1
    else
      ComboBox1.ItemIndex := 0;

    Fiks_1 := sqlGostiFIKSNA_CENA.AsString;
    if sqlGostiFIKSNA_CENA.AsString = 'D' then
      ComboBox2.ItemIndex := 1
    else
      ComboBox2.ItemIndex := 0;


    dmsql.query('select DAT_ZAC, DAT_KON, VRSTA_STORITVE, STORITEV_ID, CENIK_AI, POGODBA_ID, '+
                       'CENA_SIT, CENA_VLT, VALUTA_ID, OBROKI, KUHINJA_ID, KUHINJA_ID_K, KUHINJA_ID_V, '+
                       'POPUST_ID, POPUST_ODS, AG_POPUST_ID, AG_POPUST_ODS, '+
                       'DAT_PLACILO, RACUN_ID_PLACILO, RACUN_ZAP_PLACILO '+
                 ' from PREMESTITEV '+
                ' where PRIJAVA_ID = '+IntToStr(TekocaPrijava) +
                  ' and PREMESTITEV_ID = '+IntToStr(Premestitev_id),'DBRECEPC');
    if (dmsql.Prazno) then begin
      Close;
      Exit;
    end;

    DatOd := Trunc(dmsql.sql.fieldbyname('DAT_ZAC').AsDateTime);
    DatDo := dmsql.sql.fieldbyname('DAT_KON').AsDateTime;

//  !!!!
//    edDatumOd.Date := DatOd;
//    edDatumDo.Date := DatDo;
//
//    DatumCenika  := edDatumOd.Date;
//    TekociPrihod := DatOd;
//    TekociOdhod  := DatDo;
//    StoritevDatDo := DatDo;

//  !!!!


    VrstaStor := dmsql.sql.fieldbyname('VRSTA_STORITVE').AsInteger;
    StoritevId := dmsql.sql.fieldbyname('STORITEV_ID').AsInteger;
    StoritevAi := dmsql.sql.fieldbyname('CENIK_AI').AsInteger;
    SifraPogodbe := dmsql.sql.fieldbyname('POGODBA_ID').AsInteger;
    ValutaId := dmsql.sql.fieldbyname('VALUTA_ID').AsInteger;
    PopustId := dmsql.sql.fieldbyname('POPUST_ID').AsInteger;
    AgPopustId := dmsql.sql.fieldbyname('AG_POPUST_ID').AsInteger;
    PopustOds := dmsql.sql.fieldbyname('POPUST_ODS').AsFloat;
    ProcPop := PopustOds;
    AgPopustOds := dmsql.sql.fieldbyname('AG_POPUST_ODS').AsFloat;

    if dmsql.sql.FieldByName('VALUTA_ID').asinteger=VodilnaValuta_prm then
      CenaStor := dmsql.sql.FieldByName('CENA_SIT').asFloat
    else
      CenaStor := dmsql.sql.FieldByName('CENA_VLT').asFloat;

    Postrezba_1 := dmsql.sql.fieldbyname('OBROKI').AsString;
    cbObroki.ItemIndex := dmPremestitve.IndeksOdObrokov(Postrezba_1);
    ObrokiSave := cbObroki.ItemIndex;
    PrviObroki := Postrezba_1;

    Curr_SM_Z := dmsql.sql.fieldbyname('KUHINJA_ID').AsInteger;
    Curr_SM_K := dmsql.sql.fieldbyname('KUHINJA_ID_K').AsInteger;
    Curr_SM_V := dmsql.sql.fieldbyname('KUHINJA_ID_V').AsInteger;

    Curr_SM_Z_1 := Curr_SM_Z;
    Curr_SM_K_1 := Curr_SM_K;
    Curr_SM_V_1 := Curr_SM_V;

    if VrstaStor = Bivanje then begin
      ed_Z.Text := IntToStr(Curr_SM_Z);
      edNazivZ.Text := NazivSTR_MEST(Curr_SM_Z);
      ed_K.Text := IntToStr(Curr_SM_K);
      edNazivK.Text := NazivSTR_MEST(Curr_SM_K);
      ed_V.Text := IntToStr(Curr_SM_V);
      edNazivV.Text := NazivSTR_MEST(Curr_SM_V);
    end;


//    if EksaktnaCenaIzRez_prm AND (frmPodatkiSobe.sqlGostiREZERVACIJA_ID.AsInteger <> 0) then begin
//      PreveriCenoIzRez(SifraPogodbe,StoritevId,StoritevAi, false);
//    end;


    dmsql.query('select TIP_OBROK_P,TIP_OBROK_O from PRIJAVA '+
                ' where PRIJAVA_ID='+IntToStr(TekocaPrijava) +
                  ' and OBRAT_ID = '+IntToStr(TekociObrat),'DBRECEPC');
    if not dmsql.Prazno then begin
      Stor_P_1 := dmsql.sql.fieldbyname('TIP_OBROK_P').AsString;
      Stor_O_1 := dmsql.sql.fieldbyname('TIP_OBROK_O').AsString;
    end
    else begin
      Stor_P_1 := 'K';
      Stor_O_1 := 'Z';
    end;
    Stor_P := Stor_P_1;
    Stor_O := Stor_O_1;
    cbPrvaStoritev.ItemIndex := Pos(Stor_P,CrkeStoritve)-1;
    cbZadnjaStoritev.ItemIndex := Pos(Stor_O,CrkeStoritve)-1;

    cbPrvaStoritev.Enabled := (Recepcija_prm='KRKA_ZDR') or (Recepcija_prm='CATEZ') or (Recepcija_prm='DELFIN');


    VALUTA_ID.Text := IntToStr(ValutaId);
    VALUTA.Text := NazivValute(ValutaId, Ozn);
    ov1.Caption := Ozn;
    ov4.Caption := Ozn;

    Postavi_cbPogodbaID;
    POGODBA_ID.Text := IntToStr(SifraPogodbe);
    STORITEV_ID.Text :=IntToStr(StoritevId);
    STORITEV.Text := NazivStoritve_Oblika(VrstaStor,StoritevId,OblikaPaketa,OdbitekNaDan);

    if PopustId=0 then begin
      POPUST_ID.text:=''; POPUST.text:=''; POPUST_ODS.text:='';
    end
    else begin
      POPUST_ID.text:=inttostr(PopustId);
      POPUST.text:= NazivPopusta(TekociObrat,PopustId, procent);
      PopustOds := ProcPop;
      POPUST_ODS.text:=dlgPrijave.FormatFloatPopust(PopustOds);
    end;


    if VrstaStor = bivanje then begin

      cenaDajatev:=OsnovnaCenaDajatevIzBivanja(StoritevAi,ValutaId);
      CenaStor:=CenaStor-CenaDajatev;
      if PopustOds<>100 then
        CenaStor:=(CenaStor*100)/(100-PopustOds)
      else
        CenaStor:=CenaStoritve(StoritevAi,ValutaId);
//        CenaStor:=OsnovnaCenaBivanja(StoritevAi,ValutaId);
      CenaStor:=CenaStor+CenaDajatev;


      CenaStoritve_B.text:=FormatFloat('##,###,##0.00',CenaStor);
      ZnizanaCena_B.text:=FormatFloat('##,###,##0.00',CenaBivSPopustom(CenaStor));

//      if AgPopustOds<>0 then begin
//        if AgPopustOds<>100 then
//          CenaStor:=(CenaStor*100)/(100-AgPopustOds)
//        else
//          CenaStor:=OsnovnaCenaBivanja(StoritevAi,ValutaId);
//      end;

    end
    else begin
      CenaStoritve_B.text:=FormatFloat('##,###,##0.00',CenaStor);
      ZnizanaCena_B.text:=FormatFloat('##,###,##0.00',CenaStor);
    end;

    edAgPopust.text:=FormatFloat('##,###,##0.00',AgPopustOds);

    PostaviVidnostZnizaneCene;

    Soba_1 := Soba;
    TipId_1 := TipId;

    DatOd_1 := DatOd;
//    DatDo_1 := DatDo;
    DatDo_1 := TekociOdhod;

    VrstaStor_1 := VrstaStor;
    StoritevId_1 := StoritevId;
    StoritevId_A := StoritevId;
    CenaStor_1 := CenaStor;
    StoritevAi_1 := StoritevAi;
    SifraPogodbe_1 := SifraPogodbe;
    ValutaId_1 := ValutaId;
    PopustId_1 := PopustId;
    AgPopustId_1 := AgPopustId;
    PopustOds_1 := PopustOds;
    AgPopustOds_1 := AgPopustOds;

    btnStoritevClick(Self);

    cbSoba.Enabled := false;
    cbSkupina.Enabled := false;
    JeSoba := false;
    JeSkupina := false;

    if Prijavljen='D' then begin
      ObdelajCeloSobo;
      ObdelajCeloSkupino;
    end;

    FTestiraj := True;
  end;

  Panel2.Visible := VrstaStor = bivanje;
//  Panel3.Visible := true;
  Label5.Visible := VrstaStor = bivanje;
  Label6.Visible := VrstaStor = bivanje;
  cbPrvaStoritev.Visible := VrstaStor = bivanje;
  cbZadnjaStoritev.Visible := VrstaStor = bivanje;
  Panel4.Visible := VrstaStor = bivanje;
  Panel4.Top := 147;
  Panel7.Visible := (VrstaStor = bivanje) AND DnevneCene_prm;
  Label34.Visible := VrstaStor = bivanje;
  cbPogodbaID.Visible := VrstaStor = bivanje;
  edAgPopust.Visible := (VrstaStor = bivanje) AND ((not SkrijAgPopust_prm) OR Glob_ShowAgPopust);
  edAgPopust.Enabled := (VrstaStor = bivanje) AND ((not SkrijAgPopust_prm) OR Glob_ShowAgPopust);
  Label2.Visible := (VrstaStor = bivanje) AND ((not SkrijAgPopust_prm) OR Glob_ShowAgPopust);
  CenaStoritve_B.Enabled:= (VrstaStor = bivanje) AND ((not SkrijAgPopust_prm) OR Glob_ShowAgPopust);
  edAgPopust.Visible := false;
  Label2.Visible := false;

  PROSTOR_ID.Enabled := Prijavljen='D';
  ComboBox1.Enabled := Prijavljen='D';
  btnOdhod.Enabled := Prijavljen='D';

  if VrstaStor = bivanje then begin
    if DnevneCene_prm then
      frmSprememba.Height := 453
    else
      frmSprememba.Height := 366;
  end
  else begin
    frmSprememba.Height := 300;
    btnOdhod.Enabled := false;
  end;

  if ObveznaOpombaDS_prm then begin
    Panel8.Visible := true;
    Panel8.Enabled := true;
    frmSprememba.Height := frmSprememba.Height + Panel8.Height;
  end;

  edtOpomba.Text := '';

  if (VrstaStor = bivanje) AND ((not SkrijAgPopust_prm) OR Glob_ShowAgPopust) then
    frmSprememba.Width := 830
  else
    frmSprememba.Width := 740;
end;

procedure TfrmSprememba.FormActivate(Sender: TObject);
begin
{  Panel2.Visible := VrstaStor = bivanje;
  Panel4.Visible := VrstaStor = bivanje;
  Label34.Visible := VrstaStor = bivanje;
  cbPogodbaID.Visible := VrstaStor = bivanje;
  edAgPopust.Visible := (VrstaStor = bivanje) AND (not SkrijAgPopust_prm);
  edAgPopust.Enabled := (VrstaStor = bivanje) AND (not SkrijAgPopust_prm);
  Label2.Visible := (VrstaStor = bivanje) AND (not SkrijAgPopust_prm);
  CenaStoritve_B.Enabled:= (VrstaStor = bivanje) AND (not SkrijAgPopust_prm);

  PROSTOR_ID.Enabled := Prijavljen='D';
  ComboBox1.Enabled := Prijavljen='D';
  btnOdhod.Enabled := Prijavljen='D';

  if VrstaStor = bivanje then
    frmSprememba.Height := 340
  else begin
    frmSprememba.Height := 250;
    btnOdhod.Enabled := false;
  end;
  if (VrstaStor = bivanje) AND (not SkrijAgPopust_prm) then
    frmSprememba.Width := 830
  else
    frmSprememba.Width := 740;}
end;

procedure TfrmSprememba.PROSTOR_IDKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var S,err,Tip,status,nadstropje:integer;
    st_gosta : double;
    prijavaId:integer;
    Lega,naziv,naslov,kraj,rojen,opomba:string;
begin
  inherited;
  case key of
    VK_F2 : if ListaVsehSob(tekociobrat,VrstaProstor,Soba,Tip,status) then begin
              PROSTOR_ID.Text := IntToStr(Soba);
              if SobaObstaja(TekociObrat,VrstaProstor,Soba, TipId,Status,nadstropje,Lega) then
                LegaSobe.Caption := Lega;
            end;
    VK_F5 : begin
              Val(Prostor_id.text,S,err);
              if err=0 then begin
                Soba := S;
                ListaGostovVSobi(Tekociobrat,Soba,st_gosta,naziv,naslov,kraj,rojen,opomba,prijavaID);
              end;
            end;
  end;
end;

procedure TfrmSprememba.VALUTA_IDKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var sifra:integer;
    naziv,oznaka:string;
begin
  inherited;
  case key of
    VK_F2 : begin
              Key:=0;
              if ListaValut(sifra,naziv,oznaka) then begin
                Valuta_id.text:=inttostr(sifra);
                Valuta.text:=naziv;
                ov1.caption:=oznaka;
                ov4.caption:=oznaka;
                ValutaId:=sifra;
              end;
            end;
  end;
end;

procedure TfrmSprememba.VALUTA_IDExit(Sender: TObject);
var stevilo,err:integer;
    Tekst,oznaka:string;
begin
  inherited;
  Val(Valuta_id.text,stevilo,err);
  if err=0 then begin
    Valuta.text:=NazivValute(stevilo,oznaka);
    if(Valuta.text='')then begin
      if Prevedi_prm then
        Tekst := 'Birani unos ne postoji!'
      else
        Tekst := 'Vnešena številka valute ne obstaja!';

      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
      ActiveControl:=Valuta_id;
      Valuta_id.SelectAll;
    end else begin
      ValutaId:=stevilo;
      ov1.caption:=oznaka;
      ov4.caption:=oznaka;
    end;
  end
  else begin
    if Prevedi_prm then
      Tekst := 'Birani znaki nisu brojke!'
    else
      Tekst := 'Vnešeni znaki niso številke!';
    MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
    ActiveControl:=Valuta_id;
    Valuta_id.SelectAll;
  end;
end;

procedure TfrmSprememba.VALUTA_IDChange(Sender: TObject);
var stevilo,err:integer;
    oznaka:string;
begin
  Val(Valuta_id.text,stevilo,err);
  if err=0 then begin
    Valuta.text:=NazivValute(stevilo,oznaka);
    if not(Valuta.text='')then begin
      ov1.caption:=oznaka;
      ov4.caption:=oznaka;
      ValutaId:=stevilo;
      STORITEV_IDExit(Self);
    end;
  end
  else
    Valuta.text:='';
end;


function TfrmSprememba.Priselitev(tip,soba:integer):boolean;
var
  Napaka, Prosto_L,KolikoR,KolikoP : LongInt;
  StatusS, M_Z : integer;
  Tekst : string;
  OdDatuma : TDateTime;

  function SobaJeNeuporabne : boolean;
  begin
    Result := false;

    try
      dmSQL.Query('select PROSTOR_ID from PROSTOR ' +
                   'where PROSTOR_ID = '+IntToStr(Soba) +
                    ' and OBRAT_ID = '+IntToStr(TekociObrat) +
                    ' and STATUS_N = 3 '+
                    ' and DAT_NEUPORAB_OD < '+FormatSQLDate(TekociOdhod) +
                    ' and DAT_NEUPORAB_DO > '+FormatSQLDate(TekociPrihod) +
                  ' union '+
                  'select PROSTOR_ID from PROSTOR_STANJE ' +
                   'where PROSTOR_ID = '+IntToStr(Soba) +
                    ' and OBRAT_ID = '+IntToStr(TekociObrat) +
                    ' and STATUS = 3 '+
                    ' and DATUM_OD < '+FormatSQLDate(TekociOdhod) +
                    ' and DATUM_DO > '+FormatSQLDate(TekociPrihod), 'dbRecepc');

      Result := (not dmSQL.Prazno) AND
                (dmSQL.SQL.FieldByName('PROSTOR_ID').AsInteger = Soba);

    except
    end;
  end;

begin
  M_Z:=SifraSpola;
  StatusS := StatusSobe(TekociObrat,VrstaProstor,Soba);

  if StatusS = 1 then begin
    Result:=True;
    if Soba_1<>Soba then begin

      dmsql.query('select GOST.NAZIV from PREMESTITEV,PRIJAVA,GOST '+
                  'where PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID '+
                   ' and PREMESTITEV.OBRAT_ID = PRIJAVA.OBRAT_ID '+
                   ' and PRIJAVA.GOST_ID = GOST.GOST_ID '+
                   ' and PREMESTITEV.OBRAT_ID = '+IntToStr(TekociObrat) +
                   ' and PREMESTITEV.VRSTA_STORITVE = 3 '+
                   ' and PREMESTITEV.PRIJAVLJEN = '+#39+'D'+#39+
                   ' and PREMESTITEV.STATUS = '+#39+'A'+#39+
                   ' and PREMESTITEV.PROSTOR_ID = '+IntToStr(Soba) +
                   ' order by PREMESTITEV.PRIJAVA_ID','DBRECEPC');
      if (not dmsql.Prazno) AND
         (dmsql.sql.fieldbyname('NAZIV').AsString <> '') then begin
        if Prevedi_prm then
          Tekst := PrevedenTekst('U sobi je gost  " ')+dmsql.sql.fieldbyname('NAZIV').AsString+PrevedenTekst(' " !  Dali dodam gosta?')
        else
          Tekst := PrevedenTekst('V sobi je gost  " ')+dmsql.sql.fieldbyname('NAZIV').AsString+PrevedenTekst(' " !  Priselitev?');
      end
      else begin
        if Prevedi_prm then
          Tekst := PrevedenTekst('Soba nije slobodna!  Dali dodam gosta?')
        else
          Tekst := PrevedenTekst('Soba ni prazna!  Priselitev?');
      end;

      if MessageDlg(Tekst,mtConfirmation,[mbYes,mbNo],0)=mrYes then
        Result:=True
      else
        Result:=False;
    end;

    if SobaJeNeuporabne then begin
      if Prevedi_prm then
        Tekst := 'Soba je neupotrebljiva! '
      else
        Tekst := 'Soba je neuporabna! ';

      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
      Result:=False;
    end;

    if Result and (VrstaProstor=0) then begin
{------------------------------------------------------------
select GOST.NAZIV,PRIJAVA.DAT_PRI,PRIJAVA.DAT_ODH from PREMESTITEV,PRIJAVA,GOST
                  where PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID
                    and PREMESTITEV.OBRAT_ID = PRIJAVA.OBRAT_ID
                    and PRIJAVA.GOST_ID = GOST.GOST_ID
                    and PREMESTITEV.OBRAT_ID = 1001011
                    and PREMESTITEV.VRSTA_STORITVE = 3
                    and PREMESTITEV.PRIJAVLJEN ='D'
                    and PREMESTITEV.STATUS = 'A'
                    and PREMESTITEV.PROSTOR_ID = 1120
					and PREMESTITEV.DAT_KON >= to_date('18.02.2003','dd.mm.yyyy')
                   order by PREMESTITEV.PRIJAVA_ID
---------------------------------------------------------------                   }
      dmsql.query('select PREMESTITEV.DAT_KON from PREMESTITEV '+
                  'where PREMESTITEV.OBRAT_ID = '+IntToStr(TekociObrat) +
                   ' and PREMESTITEV.VRSTA_STORITVE = 3 '+
                   ' and PREMESTITEV.PRIJAVLJEN = '+#39+'D'+#39+
                   ' and PREMESTITEV.STATUS in ('+#39+'A'+#39+','+#39+'B'+#39+')'+
                   ' and PREMESTITEV.DAT_KON > '+FormatSQLDate(Date) +
                   ' and PREMESTITEV.PROSTOR_ID = '+IntToStr(Soba) +
                   ' order by PREMESTITEV.DAT_KON DESC','DBRECEPC');
      if (dmsql.Prazno) OR
         (dmsql.sql.fieldbyname('DAT_KON').AsDateTime < TekociOdhod) then begin

        if dmsql.sql.fieldbyname('DAT_KON').AsDateTime > TekociPrihod then
          OdDatuma := dmsql.sql.fieldbyname('DAT_KON').AsDateTime
        else if TekociPrihod < DatumObracuna then
          OdDatuma := DatumObracuna
        else
          OdDatuma := TekociPrihod;

        Result := Invert_Prosto(TekociObrat,0,Tip,Soba, 0,
                                {TekociPrihod}OdDatuma,TekociOdhod,
                                0, { operacija zasedanja }
                                1, { koliko oseb }
                                M_Z,
                                Napaka, Prosto_L);
      end;
    end;

  end

  else if (StatusS = 3) OR SobaJeNeuporabne then begin
    if Prevedi_prm then
      Tekst := 'Soba je neupotrebljiva! '
    else
      Tekst := 'Soba je neuporabna! ';

    MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
    Result:=False;
  end

  else begin
    Result:=True;

    if StatusS = 2 then begin
      if Prevedi_prm then
        Tekst := 'Soba nije oèišèena! Prijava gosta?'
      else
        Tekst := 'Soba ni oèišèena! Prijava gosta?';

      if MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrYes then
        Result:=True
      else
        Result:=False;
    end;

    if Result and (VrstaProstor=0) then   { RezervacijaSobe}
      Result := Invert_Prosto(TekociObrat,0,Tip,Soba, 0,
                              TekociPrihod,TekociOdhod,
                              0, { operacija zasedanja }
                              1, { koliko oseb }
                              M_Z,
                              Napaka, Prosto_L);
  end;
end;


procedure TfrmSprememba.PROSTOR_IDExit(Sender: TObject);
var S,err,status,nadstropje:integer;
    Tekst,Lega : string;

  function Kontrola_Sobe_datum_OK : boolean;
  begin
    Result := true;

    if (Soba_1<>Soba) and (edDatumDo.Date < DatDo_1) then begin

      if Recepcija_prm='KRKA_ZDR' then begin
        Tekst := 'Sprememba sobe za krajše obdobje do '+FormatDateTime('dd.mm.yyyy',Int(edDatumDo.Date))+' ni dovoljeno';
        MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
        Result := false;
      end
      else begin
        Tekst := 'Potrdi spremembo sobe za krajše obdobje do '+FormatDateTime('dd.mm.yyyy',Int(edDatumDo.Date))+' ?';
        Result := MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0) = mrYes;
      end;

    end
    else if (Soba_1<>Soba) and (edDatumDo.Date = DatDo_1) and (edDatumDo.Date = Date) then begin
      Tekst := 'POZOR: Datum odhoda je današnji dan! Prikaz številke sobe v zgodovini gosta bo morda napaèen. Spremeni datum odhoda in ponovi postopek.';
      Result := MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0) = mrNo;
    end;


  end;

begin
  inherited;

  Val(Prostor_id.text,S,err);

  if err=0 then begin
    Soba := S;
    if SobaObstaja(TekociObrat,VrstaProstor,Soba,TipId,status,nadstropje,Lega) then begin

      if Kontrola_Sobe_datum_OK then begin
        LegaSobe.Caption := Lega;
        if not Priselitev(TipId,Soba) then begin
          ActiveControl:=Prostor_id;
          Prostor_id.SelectAll;
        end;
      end
      else begin
        Soba := Soba_1;
        PROSTOR_ID.Text := IntToStr(Soba);
        ActiveControl:=Prostor_id;
        Prostor_id.SelectAll;
      end;

    end
    else begin
      if Prevedi_prm then
        Tekst := 'Broj sobe ne postoji!'
      else
        Tekst := 'Vnešena številka prostora ne obstaja!';

      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
      ActiveControl:=Prostor_id;
      Prostor_id.SelectAll;
    end;
  end
  else begin
    if Prevedi_prm then
      Tekst := 'Birani znaki nisu brojke!'
    else
      Tekst := 'Vnešeni znaki niso številke!';
    MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
    ActiveControl:=Prostor_id;
    Prostor_id.SelectAll;
  end;

  cbSkupina.Enabled := JeSkupina AND (Soba_1=Soba) AND (PopustId_1=PopustId) AND (PopustOds_1=PopustOds);
end;


procedure TfrmSprememba.Postavi_cbPogodbaID;

  function CenikJeIndividualni(sif : LongInt) : boolean;
  begin
    Result := false;
    if (sif<=MAX_POG_CENIK) then
      Result := false
    else begin
      dmsql.query('SELECT * FROM VRSTA_CENIKA WHERE CENIK_ID='+IntToStr(sif),'DBRECEPC');
      if (not dmsql.Prazno) AND
         (dmsql.sql.fieldbyname('CENIK_ID').AsInteger = sif) then
        Result := dmsql.sql.fieldbyname('VRSTA').AsInteger = 0;
    end;
  end;

begin
  if PrikazCenikov_prm OR (Recepcija_prm='PALACE') OR (Recepcija_prm='OLIMJE') then begin
    if false {not CenikJeIndividualni(sifraPogodbe)} then begin
      Label34.Visible := false;
      cbPogodbaID.Visible := false;
    end
    else begin
      Label34.Visible := true;
      cbPogodbaID.Visible := true;
    end;

    if SifraPogodbe <= MAX_POG_CENIK then begin
      sqlCeniki.Locate('CENIK_ID',MAX_POG_CENIK,[]);
      cbPogodbaID.LookupValue :=  sqlCenikiNAZIV.AsString;
    end
    else begin
      sqlCeniki.Locate('CENIK_ID',SifraPogodbe,[]);
      cbPogodbaID.LookupValue :=  sqlCenikiNAZIV.AsString;
    end;
  end;
end;

procedure TfrmSprememba.cbPogodbaIDChange(Sender: TObject);
begin
  {if PrikazCenikov_prm OR (Recepcija_prm='PALACE') OR (Recepcija_prm='OLIMJE') then begin
    SifraPogodbe := sqlCenikiCENIK_ID.AsInteger;}

  if sqlCenikiCENIK_ID.AsInteger <> MAX_POG_CENIK then
    SifraPogodbe := sqlCenikiCENIK_ID.AsInteger;

  POGODBA_ID.Visible := sqlCenikiCENIK_ID.AsInteger = MAX_POG_CENIK;

end;

procedure TfrmSprememba.cbPogodbaIDExit(Sender: TObject);
begin
  if sqlCenikiCENIK_ID.AsInteger = MAX_POG_CENIK then
    ActiveControl:=POGODBA_ID;
end;

procedure TfrmSprememba.POGODBA_IDExit(Sender: TObject);
var stevilo,err:integer;
    Tekst,oznaka:string;
begin
  inherited;
  Val(POGODBA_ID.Text,Stevilo,err);
  if err=0 then begin
    if err<>0 {!!} then begin
      if Prevedi_prm then
        Tekst := 'Birani unos ne postoji!'
      else
        Tekst := 'Vnešena številka pogodbe ne obstaja!';

      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
      ActiveControl:=POGODBA_ID;
      POGODBA_ID.SelectAll;
    end
    else
      SifraPogodbe := Stevilo;

  end
  else begin
    if Prevedi_prm then
      Tekst := 'Birani znaki nisu brojke!'
    else
      Tekst := 'Vnešeni znaki niso številke!';
    MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
    ActiveControl:=POGODBA_ID;
    POGODBA_ID.SelectAll;
  end;
end;

procedure TfrmSprememba.POGODBA_IDKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  Pog_id,P_id : integer;
begin
  case key of
    VK_F2 : begin
              Key:=0;
              if ListaPogodbCenik(TekociPrihod,Pog_id,P_id) then begin
               POGODBA_ID.Text := IntToStr(Pog_id);
               SifraPogodbe := Pog_id;
              end;
            end;
  end;
end;

procedure TfrmSprememba.cbObrokiEnter(Sender: TObject);
begin
//  ObrokiSave := cbObroki.ItemIndex;
end;

procedure TfrmSprememba.cbObrokiExit(Sender: TObject);
begin
  if not PrivilegijOK then begin
    if not ((ObrokiSave in [2,3]) AND
            (cbObroki.ItemIndex in [2,3])) then begin
      MessageDlg(PrevedenTekst('Izbira ni dovoljena!'),mtError,[mbOk],0);
      cbObroki.ItemIndex := ObrokiSave;
    end;
  end
  else begin
    if not ( ((ObrokiSave in [2,3]) AND
              (cbObroki.ItemIndex in [2,3])) OR
             (ObrokiSave >= cbObroki.ItemIndex) ) then begin

      if BlokadaNedolovljenObrok_prm then begin
        MessageDlg(PrevedenTekst('Izbira ni dovoljena!'),mtError,[mbOk],0);
        cbObroki.ItemIndex := ObrokiSave;
      end
      else begin
        if MessageDlg(PrevedenTekst('Postrežba ni pravilna! Ali obdržim izbiro?'),mtConfirmation,[mbYes,mbNo],0)<>mrYes then
          cbObroki.ItemIndex := ObrokiSave;
      end;
    end;
  end;
end;


function TfrmSprememba.Storitev_Ni_popust : boolean;
var
  Vrednost,err:Integer;
begin
  Result := false;

  if (Recepcija_prm='CATEZ') AND (storitev_id.text <> '') then begin
    Val(Storitev_id.text,Vrednost,err);
    if err=0 then begin
      dmsql.query('select NI_POPUST from storitev where VRSTA_STORITVE=3 '+
                    ' and STORITEV_ID='+IntToStr(Vrednost),'DBRECEPC');

      Result := dmsql.sql.fieldbyname('NI_POPUST').AsInteger = 1;
      if Result then
        Popust_id.text:='';

    end;
  end;
end;

procedure TfrmSprememba.PostaviOtroskiPopust(brisi : boolean);
var
  Year : Integer;
  Podan,OK : boolean;
  PopustID : LongInt;
begin
  if Storitev_Ni_popust then Exit;

  if frmPodatkiSobe.sqlGostiGOST.Value<>0 then begin
    DatRojen := Date-20*356;
    dmsql.query('SELECT DAT_ROJSTVA FROM GOST WHERE GOST_ID='+FloatToStr(frmPodatkiSobe.sqlGostiGOST.Value),'DBRECEPC');
    if not dmsql.Prazno then
      DatRojen := dmsql.sql.fieldbyname('DAT_ROJSTVA').AsDateTime;
  end;

  Year := Trunc((Date-DatRojen)/365);

  if brisi then
    Popust_id.text:='';

  Podan := false;
  PopustID := 0;

  if (Recepcija_prm = 'CATEZ') OR PopustObrat_prm then begin
    try
      if DodatnoLezisce then
        dmsql.query(KonvertSQL.Prevedi_SQL(
                    'SELECT POPUST.POPUST_ID,decode(nvl(POPUST_OBRAT.ODSTOTEK,0),0,POPUST.ODSTOTEK,POPUST_OBRAT.ODSTOTEK) ODSTOTEK,'+
                           'POPUST.LETO_OD,POPUST.LETO_DO,POPUST.DODATNO_L '+
                     ' FROM POPUST,POPUST_OBRAT WHERE POPUST.VRSTA='+#39+'P'+#39+
                      ' AND POPUST.POPUST_ID=POPUST_OBRAT.POPUST_ID '+
                      ' AND POPUST_OBRAT.OBRAT_ID='+IntToStr(TekociObrat) +
                    ' order by POPUST.DODATNO_L desc,POPUST.POPUST_ID'),'DBRECEPC')
      else
        dmsql.query(KonvertSQL.Prevedi_SQL(
                    'SELECT POPUST.POPUST_ID,decode(nvl(POPUST_OBRAT.ODSTOTEK,0),0,POPUST.ODSTOTEK,POPUST_OBRAT.ODSTOTEK) ODSTOTEK,'+
                           'POPUST.LETO_OD,POPUST.LETO_DO,POPUST.DODATNO_L '+
                     ' FROM POPUST,POPUST_OBRAT WHERE POPUST.VRSTA='+#39+'P'+#39+
                      ' AND POPUST.POPUST_ID=POPUST_OBRAT.POPUST_ID '+
                      ' AND POPUST_OBRAT.OBRAT_ID='+IntToStr(TekociObrat) +
                      ' AND POPUST.DODATNO_L='+#39+'N'+#39+
                    ' order by POPUST.POPUST_ID'),'DBRECEPC');

      OK := (not dmsql.Prazno);
    except
      OK := false;
    end;
  end
  else
    OK := false;

  if not OK then begin
    if DodatnoLezisce then
      dmsql.query('SELECT POPUST_ID,ODSTOTEK,LETO_OD,LETO_DO,DODATNO_L FROM POPUST WHERE VRSTA='+#39+'P'+#39+
                  ' order by DODATNO_L desc,POPUST_ID','DBRECEPC')
    else
      dmsql.query('SELECT POPUST_ID,ODSTOTEK,LETO_OD,LETO_DO,DODATNO_L FROM POPUST WHERE VRSTA='+#39+'P'+#39+
                  ' AND DODATNO_L='+#39+'N'+#39+
                  ' order by POPUST_ID','DBRECEPC');
  end;

  OK := false;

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

  if Podan then
    Popust_id.text:=inttostr(PopustID);
end;

procedure TfrmSprememba.STORITEV_IDChange(Sender: TObject);
begin
  if not FTestiraj then Exit;

  Storitev.text:='';
  StoritevAi:=0;
  CenaStoritve_B.text:='0,00';
  ZnizanaCena_B.text:='0,00';
end;

procedure TfrmSprememba.PodajObroke_SM;
begin
  if VrstaStor = Bivanje then begin
    dmStor_cenik.sqlObroki_SM.Close;
    dmStor_cenik.sqlObroki_SM.ParamByName('Cenik_ai').AsInteger := StoritevAi;
    dmStor_cenik.sqlObroki_SM.Open;
    if not (dmStor_cenik.sqlObroki_SM.Eof AND dmStor_cenik.sqlObroki_SM.Bof) then begin
//      Curr_obroki := dmStor_cenik.sqlObroki_SMOBROKI.AsString;
      Curr_SM_Z := dmStor_cenik.sqlObroki_SMKUHINJA_ID.AsInteger;
      Curr_SM_K := dmStor_cenik.sqlObroki_SMKUHINJA_ID_K.AsInteger;
      Curr_SM_V := dmStor_cenik.sqlObroki_SMKUHINJA_ID_V.AsInteger;

      ed_Z.Text := IntToStr(Curr_SM_Z);
      edNazivZ.Text := NazivSTR_MEST(Curr_SM_Z);
      ed_K.Text := IntToStr(Curr_SM_K);
      edNazivK.Text := NazivSTR_MEST(Curr_SM_K);
      ed_V.Text := IntToStr(Curr_SM_V);
      edNazivV.Text := NazivSTR_MEST(Curr_SM_V);
    end;
    dmStor_cenik.sqlObroki_SM.Close;
  end;
end;


function TfrmSprememba.PlacanVnaprej : boolean;
begin
  Result := false;
  dmsql.query('select max(RACUNI.DATUM_DO) DATUM_DO '+ //PREMESTITEV.STORITEV_ID,PREMESTITEV.CENIK_AI,RACUNI.DATUM_DO '+
              'from PREMESTITEV, RACUNI '+
              'where PREMESTITEV.RACUN_ID_PLACILO = RACUNI.RACUN_ID '+
               ' and PREMESTITEV.RACUN_ZAP_PLACILO = RACUNI.RACUN_ZAP '+
               ' and PREMESTITEV.VRSTA_STORITVE = 3 '+
//                 ' and PREMESTITEV.STATUS = ''A''' +
               ' and PREMESTITEV.RACUN_ID_PLACILO is not NULL ' +
               ' and PREMESTITEV.PRIJAVA_ID = '+IntToStr(TekocaPrijava),'DBRECEPC');

  if (not dmsql.Prazno) AND
     (dmsql.sql.fieldbyname('DATUM_DO').AsDateTime > TekociPrihod) then
    Result := true;
end;

procedure TfrmSprememba.STORITEV_IDExit(Sender: TObject);
var Vrednost,err : Integer;
    OsnCena,PaketDS : Double;
    Tekst : string;
    Spremenjen : boolean;

  procedure KontrolaPlacaneStoritve;
  begin
    if FKomnent AND (Vrednost <> StoritevId_1) AND PlacanVnaprej then begin

      Tekst := 'Storitev je plaèana vnaprej! Sprememba storitve ni dovoljeno!';
      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
      Vrednost := StoritevId_1;
      Storitev_id.text := IntToStr(StoritevId_1);
      Storitev.text:=NazivStoritve_Oblika(3,StoritevId_1,OblikaPaketa,OdbitekNaDan);
      StoritevAi := StoritevAi_1;

//      if Prevedi_prm then
//        Tekst := 'Usluga je plaèane unapred! Dali održim prvo uslugu?'
//      else
//        Tekst := 'Storitev je plaèana vnaprej! V primeru spremembe bo '+#13+
//                 'prišlo do razhajanja na raèunu. Ali obdržim prvotno storitev?';
//
//      if MessageDlg(PrevedenTekst(Tekst),mtError,[mbYes,mbNo],0)=mrYes then begin
//        Vrednost := StoritevId_1;
//        Storitev_id.text := IntToStr(StoritevId_1);
//        Storitev.text:=NazivStoritve_Oblika(3,StoritevId_1,OblikaPaketa,OdbitekNaDan);
//        StoritevAi := StoritevAi_1;
//      end;
    end;
  end;

  function CenaNicOK : boolean;
  begin
    Result := true;
    if not FKomnent then Exit;

    Result := false;
    if (Recepcija_prm='CATEZ') then begin
      if not PrivilegijOK then begin

        dmsql.Query('select BLOKADA_CENE_0 from TIP_PROSTOR '+
                    'where TIP_PROSTOR_ID = '+IntToStr(TipId), 'DBRECEPC');
        if (not dmsql.Prazno) AND (dmsql.sql.fieldbyname('BLOKADA_CENE_0').AsInteger = 1) then begin
          dmsql.Query('select PRIJAVA_ID from PREMESTITEV '+
                      'where PREMESTITEV.OBRAT_ID = '+IntToStr(TekociObrat) +
                       ' and PREMESTITEV.VRSTA_STORITVE = 3 '+
                       ' and PREMESTITEV.PRIJAVLJEN = '+#39+'D'+#39+
                       ' and PREMESTITEV.STATUS = '+#39+'A'+#39+
                       ' and PREMESTITEV.PROSTOR_ID = '+IntToStr(Soba) +
                       ' and PRIJAVA_ID <> '+IntToStr(TekocaPrijava), 'DBRECEPC');

          if dmSQL.Prazno then begin
            if Prevedi_prm then
              Tekst := 'Usluga s cijeno 0,00 nije dozvoljena!'
            else
              Tekst := 'Storitev s ceno 0,00 ni dovoljena!';

            MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
            Result := false;
          end
          else begin
            if Prevedi_prm then
              Tekst := 'Cijena usluge je 0,00! Dali nastavim?'
            else
              Tekst := 'Osnovna cena bivanja je 0,00! Nadajujem?';

            Result := MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrYes;
          end;
        end
        else begin
          if Prevedi_prm then
            Tekst := 'Cijena usluge je 0,00! Dali nastavim?'
          else
            Tekst := 'Osnovna cena bivanja je 0,00! Nadajujem?';

          Result := MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrYes;
        end;
      end
      else begin
        if Prevedi_prm then
          Tekst := 'Cijena usluge je 0,00! Dali nastavim?'
        else
          Tekst := 'Osnovna cena bivanja je 0,00! Nadajujem?';

        Result := MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrYes;
      end;
    end
    else begin
      if Prevedi_prm then
        Tekst := 'Cijena usluge je 0,00! Dali nastavim?'
      else
        Tekst := 'Osnovna cena bivanja je 0,00! Nadajujem?';

      Result := MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrYes;
    end;
  end;

  function StoritevAiUpgrade(Cai,Obr : integer) : boolean;
  begin
    Result := false;

    dmsql.Query('select OBRAT_ID from CENIK where CENIK_AI='+IntToStr(Cai), 'DBRECEPC');

    if (not dmsql.Prazno) then
      Result := dmsql.sql.fieldbyname('OBRAT_ID').AsInteger <> Obr;
  end;

  function NiZZZS_cenik : boolean;
  begin
    Result := true;
    dmsql.query('select ZZZS from VRSTA_CENIKA '+
                ' where CENIK_ID = '+IntToStr(SifraPogodbe),'DBRECEPC');
    if (not dmsql.Prazno) then
      Result := (dmSQL.SQL.FieldByName('ZZZS').AsInteger <> 1);
  end;


begin
  if not FTestiraj then Exit;

  Val(Storitev_id.text,Vrednost,err);
  if ((ActiveControl=VALUTA_ID) OR (ActiveControl=cbPogodbaID) OR (ActiveControl=POGODBA_ID)) then Exit;

  if (VrstaStor = bivanje) AND (not Storitev_Ni_popust) AND (Recepcija_prm='CATEZ') AND (Popust_id.text='') then
    PostaviOtroskiPopust(true);

  if err=0 then begin

    if VrstaStor = bivanje then
      KontrolaPlacaneStoritve;


    if VrstaStor = bivanje then
      Storitev.text := NazivStoritve_Oblika(VrstaStor,Vrednost,OblikaPaketa,OdbitekNaDan)
    else
      Storitev.text := NazivStoritve(VrstaStor,Vrednost);

    if(Storitev.text='')then begin
      if Prevedi_prm then
        Tekst := 'Usluga ne postoji!'
      else
        Tekst := 'Vnešena številka bivanja ne obstaja!';

      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
      ActiveControl:=Storitev_Id;
      Storitev_Id.SelectAll;
    end
    else begin

      StoritevId := Vrednost;
      Spremenjen := StoritevAi = 0;

      if (StoritevAi <> 0) AND (StoritevAi = StoritevAi_1) AND StoritevAiUpgrade(StoritevAi,TekociObrat) then
        OsnCena := CenaStoritve(StoritevAi,ValutaId)  // Pozor!!! vzemi dnevno ceno
      else begin
        OsnCena := CenaStoritveNaDan_DnevneCene(SifraPogodbe,TekociObrat,TipId,VrstaStor,Vrednost,ValutaId,DatumCenika,DatumCenika,StoritevAi,PaketDS);
        OsnCena := OsnCena + PaketDS;
        if Spremenjen then
          CenaStor := OsnCena;
      end;

    //  OsnCena := CenaStoritveNaDan(SifraPogodbe,TekociObrat,VrstaStor,Vrednost,ValutaId,DatumCenika,StoritevAi);

      if StoritevAi=0 then begin
        if Prevedi_prm then
          Tekst := 'Usluga ne postoji u cijenovniku!'
        else
          Tekst := 'Izbrana storitev ne obstaja v ceniku!';

        MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
        ActiveControl:=Storitev_Id;
        Storitev_Id.SelectAll;
      end
      else begin

        if VrstaStor = bivanje then begin
//          KontrolaPlacaneStoritve;

          if EksaktnaCenaIzRez_prm AND (frmPodatkiSobe.sqlGostiREZERVACIJA_ID.AsInteger <> 0) AND NiZZZS_cenik then begin
            PreveriCenoIzRez(SifraPogodbe,Vrednost,StoritevAi, true);
          end;

          if AgPopustOds<>0 then
            OsnCena := OsnCena * (100-AgPopustOds) / 100;

          CenaStoritve_B.text:=FormatFloat('##,###,##0.00',OsnCena);
          ZnizanaCena_B.text:=FormatFloat('##,###,##0.00',CenaBivSPopustom(OsnCena));
          if SkrijPogodbeneCene(SifraPogodbe) then begin
            CenaStoritve_B.Visible := false;
            ov1.Visible := false;
            ZnizanaCena_B.Visible := false;
            ov4.Visible := false;
          end
          else begin
            CenaStoritve_B.Visible := true;
            ov1.Visible := true;
            PostaviVidnostZnizaneCene;
          end;
          edAgPopust.text:=FormatFloat('##,###,##0.00',AgPopustOds);

          {CenaStor:=OsnovnaCenaBivanja(StoritevAi,ValutaId);}
          {DolocisteviloPaketov;}

          if (CenaStor=0) AND (not CenaNicOK) then
            ActiveControl:=Storitev_Id; Storitev_Id.SelectAll;

          if Storitev_id.Modified then begin
            DolociPostrezbo;
            PodajObroke_SM;
          end;

        end
        else begin
          CenaStor := OsnCena;
          CenaStoritve_B.text:=FormatFloat('##,###,##0.00',CenaStor);

          {KontrolaVeljavnosti;}
        end;
      end;
    end;

  end
  else begin
    if Prevedi_prm then
      Tekst := 'Birani znaki nisu brojke!'
    else
      Tekst := 'Vnešeni znaki niso številke!';
    MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
    ActiveControl:=Storitev_Id;
    Storitev_Id.SelectAll;
  end;
end;

procedure TfrmSprememba.STORITEV_IDKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var Valuta : Integer;
    cena : Double;
begin
  case key of
    VK_F2 : begin
              Key:=0;
              if IzberiStoritevCenika(VrstaStor,SifraPogodbe,TekociObrat,ValutaId,
                                      TipId,DatumCenika,true,
                                      VrstaStor,StoritevId,Valuta,StoritevAi,cena) then begin

                if ValutaId<>Valuta then begin
                  ValutaId := Valuta;
                  Valuta_id.text := IntToStr(ValutaId);
                  VALUTA_IDExit(Self);
                end;
                storitev_id.text:=inttostr(StoritevId);
                if StoritevAi <> StoritevAi_1 then
                  AgPopustOds := 0;


                {Perform(WM_NEXTDLGCTL, 0, 0);}
                FKomnent := false;
                STORITEV_IDExit(Self);
                FKomnent := true;
                DolociPostrezbo;
                PodajObroke_SM;

              end;
            end;
  end;

end;

procedure TfrmSprememba.edDatumDoExit(Sender: TObject);
var
  Tekst : string;
begin
    if btnStoritev.Down then begin

    if (edDatumOd.Date >= edDatumDo.Date) OR
//       ((Prijavljen='D') AND (edDatumDo.Date < DatumObracuna)) OR
       ((Prijavljen='D') AND (edDatumDo.Date <= Int(frmPodatkiSobe.sqlGostiPRIHOD.AsDateTime))) then begin
      if Prevedi_prm then
        Tekst := 'Birani datum ne odgovara!'
      else
        Tekst := 'Vnešen datum ni ustrezen!';

      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
      edDatumDo.Date := StoritevDatDo;
      ActiveControl:=edDatumDo;
    end
    else if (edDatumDo.Date>Date+730) AND (MessageDlg(PrevedenTekst('JE LETNICA PRAVILNA ???'), mtWarning, [mbYes, mbNo], 0) <> mrYes) then begin
      edDatumDo.Date := StoritevDatDo;
      ActiveControl:=edDatumDo;
    end
    else if ((Prijavljen<>'D') AND (edDatumDo.Date > Int(frmPodatkiSobe.sqlGostiODHOD.AsDateTime))) then begin
      if Prevedi_prm then
        Tekst := 'Birani datum ne odgovara!'
      else
        Tekst := 'Vnešen datum ni ustrezen!';

      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
      edDatumDo.Date := StoritevDatDo;
      ActiveControl:=edDatumDo;
    end
    else begin
      if StoritevDatDo <> edDatumDo.Date then begin

        if edDatumDo.Date > DatDo_1 then begin

          if TekociOdhod < edDatumDo.Date then begin
            if Prevedi_prm then
              Tekst := PrevedenTekst('Potvrdi PRODUŽETAK BORAVKA do  ')+FormatDateTime('dd.mm.yyyy',Int(edDatumDo.Date))+'!'
            else
              Tekst := PrevedenTekst('Potrdi PODALJŠANJE BIVANJA do  ')+FormatDateTime('dd.mm.yyyy',Int(edDatumDo.Date))+'!';
          end
          else begin
            if Prevedi_prm then
              Tekst := PrevedenTekst('Potvrdi SKRAÈENJE BORAVKA na  ')+FormatDateTime('dd.mm.yyyy',Int(edDatumDo.Date))+'!'
            else
              Tekst := PrevedenTekst('Potrdi SKRAJŠANJE BIVANJA na  ')+FormatDateTime('dd.mm.yyyy',Int(edDatumDo.Date))+'!';
          end;

          if (MessageDlg(Tekst,mtConfirmation,[mbYes,mbNo],0)=mrYes) then begin

            TekociOdhod := edDatumDo.Date;
            StoritevDatDo := edDatumDo.Date;

          end
          else begin
            edDatumDo.Date := StoritevDatDo;
            ActiveControl:=edDatumDo;
          end;

        end

        else begin

          if Prevedi_prm then
            Tekst := PrevedenTekst('Potvrdi promenu do  ')+FormatDateTime('dd.mm.yyyy',Int(edDatumDo.Date))+' !'//+PrevedenTekst('  UNAPRED!')
          else
            Tekst := PrevedenTekst('Potrdi spremembo do  ')+FormatDateTime('dd.mm.yyyy',Int(edDatumDo.Date))+' !';//+PrevedenTekst('  NAPREJ!');

          if (MessageDlg(Tekst,mtConfirmation,[mbYes,mbNo],0)=mrYes) then begin

            StoritevDatDo := edDatumDo.Date;

          end
          else begin
            edDatumDo.Date := StoritevDatDo;
            ActiveControl:=edDatumDo;
          end;
        end;
      end
      else
        StoritevDatDo := edDatumDo.Date;
    end;


  end
  else begin

    if (edDatumOd.Date > edDatumDo.Date) OR
       ((Prijavljen='D') AND (edDatumDo.Date < DatumObracuna)) OR
       ((Prijavljen='D') AND (edDatumDo.Date <= Int(frmPodatkiSobe.sqlGostiPRIHOD.AsDateTime))) then begin
      if Prevedi_prm then
        Tekst := 'Birani datum ne odgovara!'
      else
        Tekst := 'Vnešen datum ni ustrezen!';

      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
      edDatumDo.Date := TekociOdhod;
      ActiveControl:=edDatumDo;
  //      edDatumDo.SetFocus;
    end
    else if (edDatumDo.Date>Date+730) AND (MessageDlg(PrevedenTekst('JE LETNICA PRAVILNA ???'), mtWarning, [mbYes, mbNo], 0) <> mrYes) then begin
      edDatumDo.Date := TekociOdhod;
      ActiveControl:=edDatumDo;
    end
    else begin
      if TekociOdhod <> edDatumDo.Date then begin
        if TekociOdhod < edDatumDo.Date then begin
          if Prevedi_prm then
            Tekst := PrevedenTekst('Potvrdi produžetak boravka do  ')+FormatDateTime('dd.mm.yyyy',Int(edDatumDo.Date))+'!'
          else
            Tekst := PrevedenTekst('Potrdi podaljšanje bivanja do  ')+FormatDateTime('dd.mm.yyyy',Int(edDatumDo.Date))+'!';
        end
        else begin
          if Prevedi_prm then
            Tekst := PrevedenTekst('Potvrdi skraèenje boravka na  ')+FormatDateTime('dd.mm.yyyy',Int(edDatumDo.Date))+'!'
          else
            Tekst := PrevedenTekst('Potrdi skrajšanje bivanja na  ')+FormatDateTime('dd.mm.yyyy',Int(edDatumDo.Date))+'!';
        end;

        if (MessageDlg(Tekst,mtConfirmation,[mbYes,mbNo],0)=mrYes) then begin

          TekociOdhod := edDatumDo.Date;

        end
        else begin
          edDatumDo.Date := TekociOdhod;
          ActiveControl:=edDatumDo;
        end;
      end
      else
        TekociOdhod := edDatumDo.Date;
    end;
  end;

end;

procedure TfrmSprememba.edDatumOdExit(Sender: TObject);
var
  Tekst : string;
  procent : double;

  function Je_OK : boolean;
  begin
    Result := (Recepcija_prm = 'BLED_GHT') OR (MessageDlg(Tekst,mtConfirmation,[mbYes,mbNo],0)=mrYes);
  end;

begin
  if edDatumOd.Date < DatumObracuna then begin
    if Prevedi_prm then
      Tekst := PrevedenTekst('Potvrdi promenu od  ')+FormatDateTime('dd.mm.yyyy',Int(edDatumOd.Date))+PrevedenTekst('  UNAPRED!')
    else
      Tekst := PrevedenTekst('Potrdi spremembo od  ')+FormatDateTime('dd.mm.yyyy',Int(edDatumOd.Date))+PrevedenTekst('  NAPREJ!');

    if (edDatumOd.Date>=Int(frmPodatkiSobe.sqlGostiPRIHOD.AsDateTime)) AND Glob_SpremembeNazaj then begin
      if Je_OK then begin
        TekociPrihod := edDatumOd.Date;
        DatumCenika  := edDatumOd.Date;
      end
      else
        ActiveControl:=edDatumOd;
    end
    else begin
      if Prevedi_prm then
        Tekst := 'Birani datum ne odgovara!'
      else
        Tekst := 'Vnešen datum ni ustrezen!';
      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
      ActiveControl:=edDatumOd;
    end;
  end
  else if edDatumOd.Date > DatumObracuna then begin
    if Prevedi_prm then
      Tekst := PrevedenTekst('Potvrdi promenu unapred od  ')+FormatDateTime('dd.mm.yyyy',Int(edDatumOd.Date))+' !'
    else
      Tekst := PrevedenTekst('Potrdi spremembo vnaprej od  ')+FormatDateTime('dd.mm.yyyy',Int(edDatumOd.Date))+' !';

    if Je_OK then begin
      TekociPrihod := edDatumOd.Date;
      DatumCenika  := edDatumOd.Date;
    end
    else
      ActiveControl:=edDatumOd;
  end
  else begin
    TekociPrihod := edDatumOd.Date;
    DatumCenika  := edDatumOd.Date;
  end;

  if (ActiveControl<>edDatumOd) {AND (TekociPrihod<>DatOd_1)} then begin

    dmsql.query(KonvertSQL.Prevedi_SQL(
                'select PROSTOR_ID, STORITEV_ID, CENIK_AI, POGODBA_ID, '+
                       'VALUTA_ID, OBROKI, KUHINJA_ID, KUHINJA_ID_K, KUHINJA_ID_V, '+
                       'CENA_SIT, POPUST_ID, POPUST_ODS, AG_POPUST_ID, AG_POPUST_ODS '+
                 ' from PREMESTITEV '+
                ' where PRIJAVA_ID = '+IntToStr(TekocaPrijava) +
                  ' AND VRSTA_STORITVE = '+IntToStr(VrstaStor) +
                  ' AND trunc(DAT_ZAC) <= '+FormatSQLDate(TekociPrihod) +
                  ' AND DAT_KON > '+FormatSQLDate(TekociPrihod)),'DBRECEPC');
    if not dmsql.Prazno then begin

      FTestiraj    := false;
      if VrstaStor = bivanje then
        Soba_1 := dmsql.sql.fieldbyname('PROSTOR_ID').AsInteger;

      StoritevId := dmsql.sql.fieldbyname('STORITEV_ID').AsInteger;
      StoritevAi := dmsql.sql.fieldbyname('CENIK_AI').AsInteger;
      CenaStor := dmsql.sql.fieldbyname('CENA_SIT').AsFloat;
      SifraPogodbe := dmsql.sql.fieldbyname('POGODBA_ID').AsInteger;
      ValutaId := dmsql.sql.fieldbyname('VALUTA_ID').AsInteger;
      PopustId := dmsql.sql.fieldbyname('POPUST_ID').AsInteger;
      AgPopustId := dmsql.sql.fieldbyname('AG_POPUST_ID').AsInteger;
      PopustOds := dmsql.sql.fieldbyname('POPUST_ODS').AsFloat;
      AgPopustOds := dmsql.sql.fieldbyname('AG_POPUST_ODS').AsFloat;

      Curr_SM_Z := dmsql.sql.fieldbyname('KUHINJA_ID').AsInteger;
      Curr_SM_K := dmsql.sql.fieldbyname('KUHINJA_ID_K').AsInteger;
      Curr_SM_V := dmsql.sql.fieldbyname('KUHINJA_ID_V').AsInteger;

      if PopustOds<>100 then
        CenaStor:=(CenaStor*100)/(100-PopustOds)
      else
        CenaStor:=CenaStoritve(StoritevAi,ValutaId);

      if PopustId=0 then begin
        POPUST_ID.text:=''; POPUST.text:=''; POPUST_ODS.text:='';
      end
      else begin
        POPUST_ID.text:=inttostr(PopustId);
        POPUST.text:= NazivPopusta(TekociObrat,PopustId, procent);
        POPUST_ODS.text:=dlgPrijave.FormatFloatPopust(PopustOds);
      end;


      StoritevId_1 := StoritevId;
      StoritevId_A := StoritevId;
      CenaStor_1 := CenaStor;
      StoritevAi_1 := StoritevAi;
      SifraPogodbe_1 := SifraPogodbe;
      ValutaId_1 := ValutaId;
      PopustId_1 := PopustId;
      AgPopustId_1 := AgPopustId;
      PopustOds_1 := PopustOds;
      AgPopustOds_1 := AgPopustOds;


      Curr_SM_Z_1 := Curr_SM_Z;
      Curr_SM_K_1 := Curr_SM_K;
      Curr_SM_V_1 := Curr_SM_V;

      POGODBA_ID.Text := IntToStr(SifraPogodbe);
      STORITEV_ID.Text :=IntToStr(StoritevId);
      STORITEV.Text := NazivStoritve_Oblika(VrstaStor,StoritevId,OblikaPaketa,OdbitekNaDan);
      CenaStoritve_B.text:=FormatFloat('##,###,##0.00',CenaStor);
      ZnizanaCena_B.text:=FormatFloat('##,###,##0.00',CenaBivSPopustom(CenaStor));

      PostaviVidnostZnizaneCene;


      if VrstaStor = Bivanje then begin
        ed_Z.Text := IntToStr(Curr_SM_Z);
        edNazivZ.Text := NazivSTR_MEST(Curr_SM_Z);
        ed_K.Text := IntToStr(Curr_SM_K);
        edNazivK.Text := NazivSTR_MEST(Curr_SM_K);
        ed_V.Text := IntToStr(Curr_SM_V);
        edNazivV.Text := NazivSTR_MEST(Curr_SM_V);

        cbObroki.ItemIndex := dmPremestitve.IndeksOdObrokov(Postrezba_1);
        ObrokiSave := cbObroki.ItemIndex;
      end;

      FTestiraj    := true;
    end;
  end;
end;

procedure TfrmSprememba.POPUST_IDChange(Sender: TObject);
var stevilo,err:integer;
    procent,OsnCena:double;
begin
  Val(Popust_id.text,stevilo,err);
  if (err=0) AND (stevilo<>0) then begin
    PopustId := stevilo;
    Popust.text:=NazivPopusta(TekociObrat,stevilo, procent);
    PopustOds:=procent;
    Popust_ods.text:=dlgPrijave.FormatFloatPopust(procent);
    POPUST_ODS.Enabled := PopustOds = 0;
    if (Recepcija_prm='PALACE') AND (PopustOds=100) AND ( (Date - Int(DatRojen)) < (Status_otrok_prm * 365) ) then begin
      cbObroki.ItemIndex := 0;
      ObrokiSave := cbObroki.ItemIndex;
    end;

    OsnCena := CenaStoritve(StoritevAi,ValutaId);
    if AgPopustOds<>0 then
      OsnCena := OsnCena * (100-AgPopustOds) / 100;
    ZnizanaCena_B.text:=FormatFloat('##,###,##0.00',CenaBivSPopustom(OsnCena));
  end
  else begin
    Popust.text:='';
    PopustId:=0;
    PopustOds:=0;
    Popust_ods.text:='0.00';
    POPUST_ODS.Enabled := false;
  end;
  PostaviVidnostZnizaneCene;
end;

procedure TfrmSprememba.POPUST_IDExit(Sender: TObject);
var stevilo,err:integer;
    procent,OsnCena:double;
    Tekst : string;
begin
  if not FTestiraj then Exit;
  if (Popust_id.text='')or(Popust_id.text='0')then begin
    PopustId:=0;
    PopustOds:=0;
    {Popust_ods.Enabled := false;}
    exit;
  end;

  Val(Popust_id.text,stevilo,err);
  if err=0 then begin
    Popust.text:=NazivPopusta(TekociObrat,stevilo, procent);
    if(Popust.text='')then begin
      if Prevedi_prm then
        Tekst := 'Popust ne postoji!'
      else
        Tekst := 'Vnešena številka popusta ne obstaja!';
      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
      ActiveControl:=Popust_id;
      Popust_id.SelectAll;
    end
    else begin
      PopustId:=stevilo;
      if not ((procent=0) AND (PopustOds<>0)) then begin
        PopustOds:=procent;
        Popust_ods.text:=dlgPrijave.FormatFloatPopust(procent);
      end;

      OsnCena := CenaStoritve(StoritevAi,ValutaId);
      if AgPopustOds<>0 then
        OsnCena := OsnCena * (100-AgPopustOds) / 100;
      ZnizanaCena_B.text:=FormatFloat('##,###,##0.00',CenaBivSPopustom(OsnCena));
      PostaviVidnostZnizaneCene;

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

  cbSoba.Enabled := JeSoba AND (PopustId_1=PopustId) AND (PopustOds_1=PopustOds);
  cbSkupina.Enabled := JeSkupina AND (Soba_1=Soba) AND (PopustId_1=PopustId) AND (PopustOds_1=PopustOds);
end;

procedure TfrmSprememba.POPUST_IDKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var sifra:integer;
    naziv:string;
    odstotek:double;
begin
  case key of
    VK_F2 : if not POPUST_ID.ReadOnly then begin
              Key:=0;
              if ListaPopustov(TekociObrat,'P',sifra,naziv,odstotek) then begin
                PopustId := sifra;
                Popust_id.text:=inttostr(sifra);
                Popust.text:=naziv;
                PopustOds:=odstotek;
                Popust_ods.text:=dlgPrijave.FormatFloatPopust(odstotek);
              end;
            end;
    VK_Delete : begin
                  Popust_id.text:='';
                  {Popust.text:='';
                  PopustOds:=0;
                  Popust_ods.text:='0.00';
                  POPUST_ODS.Enabled := false;}
                end;
  end;
end;

procedure TfrmSprememba.POPUST_ODSChange(Sender: TObject);
begin
  if PopustOds <> 0 then
    POPUST_ODS.Font.Color := clRed
  else
    POPUST_ODS.Font.Color := clWindowText;
end;

procedure TfrmSprememba.POPUST_ODSExit(Sender: TObject);
var err:integer;
    procent,OsnCena:double;
begin
  Val(vvPiko(Popust_ODS.text),procent,err);
  if err=0 then begin
    Popust_ods.text:=dlgPrijave.FormatFloatPopust(procent);
    PopustOds:=procent;
  end else begin
    Popust_ods.text:='0.00';
    PopustOds:=0;
  end;

  OsnCena := CenaStoritve(StoritevAi,ValutaId);
  if AgPopustOds<>0 then
    OsnCena := OsnCena * (100-AgPopustOds) / 100;
  ZnizanaCena_B.text:=FormatFloat('##,###,##0.00',CenaBivSPopustom(OsnCena));
  PostaviVidnostZnizaneCene;

  if PopustOds <> 0 then
    POPUST_ODS.Font.Color := clRed
  else
    POPUST_ODS.Font.Color := clWindowText;

  cbSoba.Enabled := JeSoba AND (PopustId_1=PopustId) AND (PopustOds_1=PopustOds);
  cbSkupina.Enabled := JeSkupina AND (Soba_1=Soba) AND (PopustId_1=PopustId) AND (PopustOds_1=PopustOds);
end;

procedure TfrmSprememba.ZnizanaCena_BExit(Sender: TObject);
var
  err:integer;
  ZnizCena,OsnCena,CenaDajatev:double;
begin
  {Val(vvPiko(ZnizanaCena_B.text),ZnizCena,err);}
  try
    ZnizCena := StrFunc.Str2Float(ZnizanaCena_B.text);

    OsnCena := CenaStoritve(StoritevAi,ValutaId);
    if AgPopustOds<>0 then
      OsnCena := OsnCena * (100-AgPopustOds) / 100;
    CenaDajatev:=OsnovnaCenaDajatevIzBivanja(StoritevAi,ValutaId);

    if (OsnCena-CenaDajatev)<>0 then
      PopustOds := (OsnCena-ZnizCena) * 100 / (OsnCena-CenaDajatev)
    else
      PopustOds := 0;

    Popust_ods.text:=dlgPrijave.FormatFloatPopust(PopustOds);
    POPUST_ODSExit(Sender);
    {ZnizanaCena_B.text:=FormatFloat('##,###,##0.00',ZnizCena);}
  except
    Popust_ods.text:='0.00';
    PopustOds:=0;
  end;
end;

procedure TfrmSprememba.ZapisiSprememboPrijavi(Prijava : LongInt);
var
  dmSQL1 : TdmSql;
  Zaseda,Fiks,opis : string;
  S_gosta, S1, S2 : Integer;

var
  Naziv,Priimek,Ime,naslov,kraj,rojen,opomba,spo,Dokum : string;
  drz_id : integer;
  Kronolog_OK : boolean;


  procedure ZapisiDodatneStoritve(S_ID,S_AI,P_ID, V_ID, PopID : Integer; PopOds, AgPopOds : Double; Dat1, Dat2 : TDateTime);
  var
    Sql1 : TFDQuery;
    CenaDodStor : Double;
    Pop_Id : Integer;
    Procent : Double;
    OblikaPak,OdbiNaDan, StevecKolicine,StevecKolicineAll, NaDan : Integer;
    EnDan : boolean;
    Dnevi,Dni,Dolzina_Paketa,KolikoDni_Paketov,KolikoDni_PaketovAll,OstaneDni, Iti, SM : integer;
  begin
    NazivStoritve_Oblika(3,S_ID,OblikaPak,OdbiNaDan);

  {----------dolzina paketa-------}
//    Dnevi:=Trunc(Dat2)-Trunc(DatOd_1);   //   DatOd_1 ali zaèetek paketa
    Dnevi:=Trunc(Dat2)-Trunc(Dat1);
    dmsql.query('SELECT KOLICINA FROM CENIK_SEST WHERE VRSTA_STORITVE<3 AND CENIK_AI='+
                 IntToStr(S_AI),'DBRECEPC');
    if dmsql.sql.fieldbyname('KOLICINA').Asinteger=0 then
      Dni:=1
    else
      Dni:=dmsql.sql.fieldbyname('KOLICINA').Asinteger;
    Dolzina_Paketa:=Dni;

  {----------koliko paketov-------}


    Sql1:=TFDQuery.create(self);
    Sql1.Sql.clear;
    Sql1.sql.Add('SELECT VRSTA_STORITVE,STORITEV_ID,KOLICINA,IZPIS_DANE,SES_CENIK_AI,DOVOLJEN_POPUST,PER_STAY FROM CENIK_SEST WHERE (CENIK_AI='+
                  IntToStr(S_AI)+') AND (VRSTA_STORITVE>4)');
    sql1.ConnectionName:='DBRECEPC';
    sql1.Open;

    if DnevneCene_prm then begin

      if sql1.fieldbyname('PER_STAY').AsInteger = 1 then begin
        if (((Trunc(Dat2)-Trunc(ZacetniDatumPaketa)) div Dolzina_Paketa)>0) AND
           ( (Trunc(Dat1)= Trunc(ZacetniDatumPaketa)) OR
             (((Trunc(Dat2)-Trunc(ZacetniDatumPaketa)) div Dolzina_Paketa) = ((Trunc(Dat1)-Trunc(ZacetniDatumPaketa)) div Dolzina_Paketa)) ) then
          KolikoDni_Paketov := 1
        else
          KolikoDni_Paketov := 0;
      end
      else if (Dolzina_Paketa>1) then
        // število paketov za celo dolžino paketa
        KolikoDni_Paketov := ((Trunc(Dat2)-Trunc(ZacetniDatumPaketa)) div Dolzina_Paketa) -    // število paketov za celotno obdobje
                             ((Trunc(Dat1)-Trunc(ZacetniDatumPaketa)) div Dolzina_Paketa)      // število paketev za že obdeleno obdobje
      else
        KolikoDni_Paketov := Dnevi div Dolzina_Paketa;

      {--------celotno obdobje paketa ------------}
      if sql1.fieldbyname('PER_STAY').AsInteger = 1 then
        KolikoDni_PaketovAll := KolikoDni_Paketov
      else
        KolikoDni_PaketovAll := (Trunc(Dat2)-Trunc(ZacetniDatumPaketa)) div Dolzina_Paketa;      //    Dnevi:=Trunc(Dat2)-Trunc(DatOd_1);   //   DatOd_1 ali zaèetek paketa

      OstaneDni:=0;

    end
    else begin
      OstaneDni := Dnevi mod Dni;
      if (Dnevi mod Dni)=0 then                               { èe se paket izide veè krat}
        KolikoDni_Paketov := Dnevi div Dni
      else if (((Dnevi mod Dni) / Dni)>0.75){0.5} AND (OblikaPak=0) AND (not Odbitek_prm) then begin
        KolikoDni_Paketov := (Dnevi div Dni)+1;
        OstaneDni:=0;
      end
      else
        KolikoDni_Paketov := Dnevi div Dni;
    end;

  {----------zapisi paket-------}
    TekocaPremestitev:=SteviloPremestitev(TekocaPrijava);

    while not(sql1.EOF) do begin
      CenaDodStor := CenaSestavine(sql1.fieldbyname('SES_CENIK_AI').AsInteger,V_ID);
      StevecKolicineAll := KolikoDni_PaketovAll - ((Trunc(Dat1)-Trunc(ZacetniDatumPaketa)) div Dolzina_Paketa);
      StevecKolicine := 0;

      if (Sql1.fieldbyname('DOVOLJEN_POPUST').AsInteger = 1) then begin     {ni dovoljen popust}
        Pop_Id := 0;
        Procent := 0;
      end
      else begin
        Pop_Id := PopID;
        Procent := PopOds;
      end;

      PostaviStrMestoStoritve(TekociObrat,sql1.fieldbyname('VRSTA_STORITVE').asinteger,sql1.fieldbyname('STORITEV_ID').asinteger, SM);
      if SM=0 then
        SM := TekociObrat;

      EnDan := Odbitek_prm AND ((Trunc(TekociOdhod)-Trunc(DatOd_1))=1) AND (OdbiNaDan<>1);

      while not(StevecKolicine>=KolikoDni_Paketov)do begin

        if not ((KolikoDni_Paketov=KolikoDni_PaketovAll) AND (DatDo_1<>Dat2) AND (StevecKolicine=0)) then

        if (sql1.fieldbyname('KOLICINA').asinteger=1)and (Dni>1) and
           ( (sql1.fieldbyname('VRSTA_STORITVE').asinteger in [6,11]) OR {èe je ena zdravstvena}
             ((sql1.fieldbyname('VRSTA_STORITVE').asinteger=5)AND(CenaDodStor=0)) )
            then begin
              if sql1.fieldbyname('VRSTA_STORITVE').asinteger in [6,11] then
                NaDan := DmPremestitve.NaTretjiDan(Dolzina_Paketa)
              else
                NaDan := Dolzina_Paketa;
              DmPremestitve.ZapisiVPremestitve(NaDan,0,0,0,0,P_ID,
                            sql1.fieldbyname('VRSTA_STORITVE').asinteger,
                            sql1.fieldbyname('STORITEV_ID').asinteger,
                            sql1.fieldbyname('SES_CENIK_AI').AsInteger,
                            CenaSPopustom(CenaDodStor,Procent,AgPopOds),
                            sql1.fieldbyname('KOLICINA').asinteger,
                            sql1.fieldbyname('IZPIS_DANE').AsInteger,'N',
                            Dat1 + ((StevecKolicine)*Dolzina_Paketa),
                            Dat2 - ((KolikoDni_Paketov-StevecKolicine-1)*Dolzina_Paketa),
                            0,0,Pop_Id,Procent,0,AgPopOds,V_ID,'',Prijavljen, S_AI,SM,0,0,0, 0,0,0);
            end
            else begin
              if (Dolzina_Paketa>1) AND (KolikoDni_PaketovAll>1) AND (stevecKolicineAll>0) then begin //paket za veè dni, paket veèkrat --> pri prvem paketu je DS na 1.dan, pri saslednjek na zadnji dan
                if (KolikoDni_Paketov=KolikoDni_PaketovAll) AND (StevecKolicine=0) then
                  NaDan := 0
                else
                  NaDan := Dolzina_Paketa;
              end
              else
                NaDan := 0;
              if not (Odbitek_prm AND (CenaDodStor=0) AND EnDan) then
                DmPremestitve.ZapisiVPremestitve(NaDan,0,0,0,0,P_ID,
                              sql1.fieldbyname('VRSTA_STORITVE').asinteger,
                              sql1.fieldbyname('STORITEV_ID').asinteger,
                              sql1.fieldbyname('SES_CENIK_AI').AsInteger,
                              CenaSPopustom(CenaDodStor,Procent,AgPopOds),
                              sql1.fieldbyname('KOLICINA').asinteger,
                              sql1.fieldbyname('IZPIS_DANE').AsInteger,'N',
                              Dat1 + ((StevecKolicine)*Dolzina_Paketa),
                              Dat2 - ((KolikoDni_Paketov-StevecKolicine-1)*Dolzina_Paketa),
                              0,0,Pop_Id,Procent,0,AgPopOds,V_ID,'',Prijavljen, S_AI,SM,0,0,0, 0,0,0);
            end;
        StevecKolicine:=StevecKolicine+1;
        StevecKolicineAll:=StevecKolicineAll+1;
      end;


      if (OstaneDni>0) AND (sql1.fieldbyname('KOLICINA').asinteger=1) AND (Dni>1) AND (OblikaPaketa=1) AND
         (sql1.fieldbyname('VRSTA_STORITVE').asinteger=5) AND (CenaDodStor=0) then begin
        for Iti:=1 to OstaneDni do
                DmPremestitve.ZapisiVPremestitve(0,0,0,0,0,P_ID,
                              sql1.fieldbyname('VRSTA_STORITVE').asinteger,
                              sql1.fieldbyname('STORITEV_ID').asinteger,
                              sql1.fieldbyname('SES_CENIK_AI').AsInteger,
                              CenaSPopustom(CenaDodStor,Procent,AgPopOds),
                              sql1.fieldbyname('KOLICINA').asinteger,
                              sql1.fieldbyname('IZPIS_DANE').AsInteger,'N',
                              Dat1 + ((StevecKolicine)*Dolzina_Paketa) + (Iti-1),
                              Dat2 - ((KolikoDni_Paketov-StevecKolicine-1)*Dolzina_Paketa) + (Iti-1),
                              0,0,Pop_Id,Procent,0,AgPopOds,V_ID,'',Prijavljen, S_AI,SM,0,0,0, 0,0,0);
      end
      else if (OstaneDni>0) AND (sql1.fieldbyname('KOLICINA').asinteger>=Dni) then begin
                DmPremestitve.ZapisiVPremestitve(0,0,0,0,0,P_ID,
                              sql1.fieldbyname('VRSTA_STORITVE').asinteger,
                              sql1.fieldbyname('STORITEV_ID').asinteger,
                              sql1.fieldbyname('SES_CENIK_AI').AsInteger,
                              CenaSPopustom(CenaDodStor,Procent,AgPopOds),
                              OstaneDni,
                              sql1.fieldbyname('IZPIS_DANE').AsInteger,'N',
                              Dat1 + ((StevecKolicine)*Dolzina_Paketa),
                              Dat2 - ((KolikoDni_Paketov-StevecKolicine-1)*Dolzina_Paketa),
                              0,0,Pop_Id,Procent,0,AgPopOds,V_ID,'',Prijavljen, S_AI,SM,0,0,0, 0,0,0);
      end;

      Sql1.next;
    end;

    Sql1.free;
  end;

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

  procedure IzracunajKoriscenoVrednost(D1,D2 : TdateTime);
  var
    Vr, VrN : double;
    Dni : Integer;
  begin
    Dni := 0;

    if Trunc(D1) < DatumObracuna then begin

      if Trunc(D1) < Trunc(TekociPrihod) then
         D1 := Trunc(TekociPrihod);

      if D2 > DatumObracuna then
        D2 := DatumObracuna;

      Dni := Trunc(D2) - Trunc(D1);

      if Dni > 0 then begin

        if (dmsql1.sql.fieldbyname('VALUTA_ID').AsInteger <> VodilnaValuta_prm) AND
           (dmsql1.sql.fieldbyname('CENA_SIT').AsFloat = 0) then
          Vr := Tolarska_Cena(0, dmsql1.sql.fieldbyname('CENA_VLT').AsFloat,
                                 dmsql1.sql.fieldbyname('VALUTA_ID').AsInteger, Date)
        else
          Vr := dmsql1.sql.fieldbyname('CENA_SIT').AsFloat;

        if dmsql1.sql.fieldbyname('VRSTA_STORITVE').AsInteger = 3 then begin

          VrN := CenaSPopustom(OsnovnaCenaProstoraIzBivanja(dmsql1.sql.fieldbyname('CENIK_AI').AsInteger,
                                                            dmsql1.sql.fieldbyname('VALUTA_ID').AsInteger),
                               dmsql1.sql.fieldbyname('POPUST_ODS').AsFloat,
                               dmsql1.sql.fieldbyname('AG_POPUST_ODS').AsFloat);
          if (dmsql1.sql.fieldbyname('VALUTA_ID').AsInteger <> VodilnaValuta_prm) AND
             (dmsql1.sql.fieldbyname('CENA_SIT').AsFloat = 0) then
            VrN := Tolarska_Cena(0, VrN, dmsql1.sql.fieldbyname('VALUTA_ID').AsInteger, Date);


          Koristi_N := Koristi_N + ( VrN * Dni );
          Koristi_O := Koristi_O + ( (Vr-VrN) * Dni );

        end
        else if dmsql1.sql.fieldbyname('VRSTA_STORITVE').AsInteger = 4 then begin

          Koristi_T := Koristi_T + ( Vr * Dni );

        end;
      end;
    end;
  end;

  function VpisStoritveGostuOK(PrijavaID,ObratID,ObracStor,Vrsta,Storitev,CenikAI : LongInt;
                               Kolicina : LongInt; CenaStor : Double;
                               Racun,Izvor,Receptor : LongInt) : boolean;
  var
    Pozicija : LongInt;
    Sedaj : TDateTime;
    CenaStor_str : string;
  begin
    Result := false;

    try
      Sedaj := Now;
      str(CenaStor:15:5,CenaStor_str);
      Pozicija := SteviloPremestitev(PrijavaID)+1;

      dmSQL.Exec('insert into PREMESTITEV '+
                 '(PRIJAVA_ID,PREMESTITEV_ID,OBRAT_ID,STATUS,PRIJAVLJEN,IZPIS_DANE,NAC_OBR_STORITEV,'+
                  'DAT_ZAC,DAT_KON,VRSTA_PROSTORA,VRSTA_STORITVE,STORITEV_ID,CENIK_AI,'+
                  'KOLICINA,VALUTA_ID,CENA_SIT,CENA_VLT,POGODBA_ID,OSEBA_ID,RECEPTOR_ID) '+
                 'values ('+IntToStr(PrijavaID)+','+
                            IntToStr(Pozicija)+','+
                            IntToStr(ObratID)+','+
                            #39+'N'+#39+',' + #39+Prijavljen+#39+',' + '0' +','+
                            IntToStr(ObracStor)+','+
                            FormatSQLDateTime(Sedaj)+','+
                            FormatSQLDateTime(Sedaj)+','+
                           '0' +','+
                            IntToStr(Vrsta)+','+
                            IntToStr(Storitev)+','+
                            IntToStr(CenikAI)+','+
                            IntToStr(Kolicina)+','+
                            IntToStr(VodilnaValuta_prm)+','+
                            CenaStor_str+','+
                           '0' +','+
                            IntToStr(Racun)+','+
                            IntToStr(Izvor)+','+
                            IntToStr(Receptor)+')', 'DBRECEPC');
      Result := true;
    except
    end;
  end;

  procedure IzracunajInZapisiRazlikoVrednosti;
  var
    NovaVr, NovaVrN, Vr, VrN : double;
    Dni : Integer;
    D2 : TDateTime;
  begin
    Dni := 0;

    if (Trunc(TekociPrihod) < DatumObracuna) then begin

      if StoritevDatDo{TekociOdhod} > DatumObracuna then
        D2 := DatumObracuna
      else
        D2 := StoritevDatDo{TekociOdhod};

      Dni := Trunc(D2) - Trunc(TekociPrihod);
//      Dni := Trunc(DatumObracuna) - Trunc(TekociPrihod);

      if Dni > 0 then begin

        if (ValutaId <> VodilnaValuta_prm) then
          Vr := CenaSPopustom(Tolarska_Cena(0, CenaStor, ValutaId, Date), PopustOds, AgPopustOds)
        else
          Vr := CenaSPopustom(CenaStor, PopustOds, AgPopustOds);

        if dmsql1.sql.fieldbyname('VRSTA_STORITVE').AsInteger = 3 then begin

          VrN := CenaSPopustom(OsnovnaCenaProstoraIzBivanja(StoritevAi, ValutaId), PopustOds, AgPopustOds);
          if (ValutaId <> VodilnaValuta_prm) then
            VrN := Tolarska_Cena(0, VrN, ValutaId, Date);


          NovaVrN := VrN * Dni;
          NovaVr := (Vr-VrN) * Dni;

          if NovaVrN <> Koristi_N then
            VpisStoritveGostuOK(-TekocaPrijava, TekociObrat, 0, Dodatne, SifraPopravek_prm, 0,         { delež na noèitev }
                                1, NovaVrN-Koristi_N, IND_CENIK, TekociObrat,TekocaOseba);

          if NovaVr <> Koristi_O then
            VpisStoritveGostuOK(-TekocaPrijava, TekociObrat, 0, Dodatne, SifraPopravekO_prm, 0,         { delež na obroke }
                                1, NovaVr-Koristi_O, IND_CENIK, TekociObrat,TekocaOseba);
        end

        else if dmsql1.sql.fieldbyname('VRSTA_STORITVE').AsInteger = 4 then begin

          NovaVr := Vr * Dni;

          if NovaVr <> Koristi_T then begin
            if ZahtevaDajatve2_prm AND ((StoritevId in [SifraDajatve2_prm,SifraDajatve22_prm,SifraDajatve23_prm]) OR
                                        (StoritevId_1 in [SifraDajatve2_prm,SifraDajatve22_prm,SifraDajatve23_prm])) then
              VpisStoritveGostuOK(-TekocaPrijava, TekociObrat, 0, Dodatne, SifraPopravekT2_prm, 0,
                                  1, NovaVr-Koristi_T, IND_CENIK, TekociObrat,TekocaOseba)
            else
              VpisStoritveGostuOK(-TekocaPrijava, TekociObrat, 0, Dodatne, SifraPopravekT1_prm, 0,
                                  1, NovaVr-Koristi_T, IND_CENIK, TekociObrat,TekocaOseba);
          end;
        end;
      end;
    end;
  end;

  function PodajZacetniDatumPaketa(VS,S_ID : Integer) : TDateTime;
  var
    dmSQLtmp : TdmSql;
    Dat : TDateTime;
  begin
    if VS=3 then begin
      dmSQLtmp:=TdmSql.Create(nil);

      dmSQLtmp.Query('select VRSTA_STORITVE, STORITEV_ID, DAT_ZAC '+
                     ' from PREMESTITEV '+
                    ' where VRSTA_STORITVE = 3'+
                      ' and STORITEV_ID = '+IntToStr(S_ID) +
//                      ' and DAT_ZAC >= '+FormatSQLDate(TekociPrihod) +
                      ' and PRIJAVA_ID = '+IntToStr(TekocaPrijava) +
                     ' order by DAT_ZAC desc', 'dbRecepc');
      if not dmSQLtmp.SQL.Eof then begin
        Dat := dmSQLtmp.SQL.FieldByName('DAT_ZAC').AsDateTime;
        while (not dmSQLtmp.SQL.Eof) do begin
          dmSQLtmp.SQL.Next;
          if Dat-1 = dmSQLtmp.SQL.FieldByName('DAT_ZAC').AsDateTime then
            Dat := dmSQLtmp.SQL.FieldByName('DAT_ZAC').AsDateTime;
        end;

        Result := Trunc(Dat);
      end
      else
        Result := Trunc(DatOd_1);

      dmSQLtmp.Free;
      dmSQLtmp:=Nil;
    end
    else
      Result := Trunc(DatOd_1);
  end;

  procedure SpremeniSoboInStoritev;
  var
    Prem_id : Integer;
    Stavek,
    Status,Status1, OpisOpombe : string;
    CenaSIT_str,CenaVLT_str,PopustOds_str,AgPopustOds_str,PaketDS_str : string;
    C1,C2,PaketDS : Double;
//    SM_Z,SM_K,SM_V : integer;
    Params3 : array[0..2] of Variant;
    Params4 : array[0..3] of Variant;

    procedure PostaviCene_str;
    begin
      if ValutaId=VodilnaValuta_prm then begin
        C1:=CenaBivAllPopusti(CenaStor);
        C2:=0;
      end
      else begin
        C1:=0;
        C2:=CenaBivAllPopusti(CenaStor);
      end;

      //PaketDS := PaketDS_str *     * ((100-:PopAg_ods) / 100) * ((100-:Pop_ods) / 100)

      str(C1:15:5,CenaSIT_str);
      str(C2:15:5,CenaVLT_str);
      str(PopustOds:13:5,PopustOds_str);
      str(AgPopustOds:13:5,AgPopustOds_str);
      str(PaketDS:13:5,PaketDS_str);
    end;

    function SpremenjenaRocnaCena : boolean;
    begin
      Result := false;

      if (Recepcija_prm = 'BLED_GHT') and
         ( (StoritevId_1 <> StoritevId) or
           (AgPopustOds_1 <> AgPopustOds_2) or
           (dmSQL1.SQL.FieldByName('CENA_SIT').AsFloat <> CenaBivAllPopusti(CenaStor_2)) ) then begin
//         ((AgPopustOds_1 <> AgPopustOds) or (CenaStor_1 <> CenaStor) or
//          ({CenaBivAllPopusti}(CenaStor_1) <> CenaBivAllPopusti(CenaStor))) then begin

        Result := true;

        if (CenaBivAllPopusti(CenaStor) <> CenaStor) and (AgPopustOds <> 100) then begin

          OpisOpombe := 'Spremenjena cena ' +
                        FormatFloat('##,###,##0.00',(CenaStor)) + ' -> ' +
                        FormatFloat('##,###,##0.00',CenaBivAllPopusti(CenaStor));

          OpisOpombe := OpisOpombe + RTrim(' '+edtOpomba.Text);
        end
        else
          OpisOpombe := '';
      end;
    end;

  begin
    Koristi_N := 0;
    Koristi_O := 0;
    Koristi_T := 0;

    PostaviCene_str;

    if (VrstaStor = 4) AND ZahtevaDajatve2_prm AND ( (SifraDajatve22_prm<>0) OR (SifraDajatve23_prm<>0) ) then begin
      if ( (StoritevId_1 in [SifraDajatve2_prm,SifraDajatve22_prm,SifraDajatve23_prm]) AND
           ( not (StoritevId in [SifraDajatve2_prm,SifraDajatve22_prm,SifraDajatve23_prm])) ) OR
         ( ( not (StoritevId_1 in [SifraDajatve2_prm,SifraDajatve22_prm,SifraDajatve23_prm]) ) AND
           (StoritevId in [SifraDajatve2_prm,SifraDajatve22_prm,SifraDajatve23_prm]) ) then
        Exit;
    end;

    dmSQL1:=TdmSql.Create(nil);
//    Params3[0] := Prijava;
//    Params3[1] := VrstaStor;
//    Params3[2] := TekociPrihod;

    if (VrstaStor = 4) AND ZahtevaDajatve2_prm AND ( (SifraDajatve22_prm<>0) OR (SifraDajatve23_prm<>0) ) then begin

      if (StoritevId_1 in [SifraDajatve2_prm,SifraDajatve22_prm,SifraDajatve23_prm]) then begin
        if (TekociPrihod = StoritevDatDo{TekociOdhod}) AND (StoritevDatDo{TekociOdhod} = DatumObracuna) then begin
          Params3[0] := Prijava;
          Params3[1] := VrstaStor;
          Params3[2] := TekociPrihod;
          dmSQL1.QueryPrm('SELECT * FROM PREMESTITEV WHERE PREMESTITEV.PRIJAVA_ID=:P_id '+
                          ' AND PREMESTITEV.VRSTA_STORITVE = :VrStor '+
                          {' AND PREMESTITEV.STORITEV_ID = '+IntToStr(StoritevId_1) +}
                          ' AND PREMESTITEV.STORITEV_ID in ('+IntToStr(SifraDajatve2_prm)+','+
                                                              IntToStr(SifraDajatve22_prm)+','+
                                                              IntToStr(SifraDajatve23_prm)+')'+
                          ' AND PREMESTITEV.STATUS <> '+#39+'N'+#39+
                          ' AND PREMESTITEV.DAT_KON=:DatPrih','DBRECEPC', Params3);
        end
        else begin
          Params4[0] := Prijava;
          Params4[1] := VrstaStor;
          Params4[2] := TekociPrihod;
          Params4[3] := StoritevDatDo{TekociOdhod};
          dmSQL1.QueryPrm('SELECT * FROM PREMESTITEV WHERE PREMESTITEV.PRIJAVA_ID=:P_id '+
                          ' AND PREMESTITEV.VRSTA_STORITVE = :VrStor '+
                          {' AND PREMESTITEV.STORITEV_ID = '+IntToStr(StoritevId_1) +}
                          ' AND PREMESTITEV.STORITEV_ID in ('+IntToStr(SifraDajatve2_prm)+','+
                                                              IntToStr(SifraDajatve22_prm)+','+
                                                              IntToStr(SifraDajatve23_prm)+')'+
                          ' AND PREMESTITEV.DAT_KON>:DatPrih AND PREMESTITEV.DAT_KON<=:DatOdh','DBRECEPC', Params4);
        end;
      end
      else begin
        if (TekociPrihod = StoritevDatDo{TekociOdhod}) AND (StoritevDatDo{TekociOdhod} = DatumObracuna) then begin
          Params3[0] := Prijava;
          Params3[1] := VrstaStor;
          Params3[2] := TekociPrihod;
          dmSQL1.QueryPrm('SELECT * FROM PREMESTITEV WHERE PREMESTITEV.PRIJAVA_ID=:P_id '+
                          ' AND PREMESTITEV.VRSTA_STORITVE = :VrStor '+
                          {' AND PREMESTITEV.STORITEV_ID <> '+IntToStr(StoritevId_1) +}
                          ' AND PREMESTITEV.STORITEV_ID not in ('+IntToStr(SifraDajatve2_prm)+','+
                                                                  IntToStr(SifraDajatve22_prm)+','+
                                                                  IntToStr(SifraDajatve23_prm)+')'+
                          ' AND PREMESTITEV.STATUS <> '+#39+'N'+#39+
                          ' AND PREMESTITEV.DAT_KON=:DatPrih','DBRECEPC', Params3);
        end
        else begin
          Params4[0] := Prijava;
          Params4[1] := VrstaStor;
          Params4[2] := TekociPrihod;
          Params4[3] := StoritevDatDo{TekociOdhod};
          dmSQL1.QueryPrm('SELECT * FROM PREMESTITEV WHERE PREMESTITEV.PRIJAVA_ID=:P_id '+
                          ' AND PREMESTITEV.VRSTA_STORITVE = :VrStor '+
                          {' AND PREMESTITEV.STORITEV_ID <> '+IntToStr(StoritevId_1) +}
                          ' AND PREMESTITEV.STORITEV_ID not in ('+IntToStr(SifraDajatve2_prm)+','+
                                                                  IntToStr(SifraDajatve22_prm)+','+
                                                                  IntToStr(SifraDajatve23_prm)+')'+
                          ' AND PREMESTITEV.DAT_KON>:DatPrih AND PREMESTITEV.DAT_KON<=:DatOdh','DBRECEPC', Params4);
        end;
      end;

    end
    else begin

      if (TekociPrihod = StoritevDatDo{TekociOdhod}) AND (StoritevDatDo{TekociOdhod} = DatumObracuna) then begin
        Params3[0] := Prijava;
        Params3[1] := VrstaStor;
        Params3[2] := TekociPrihod;
        dmSQL1.QueryPrm('SELECT * FROM PREMESTITEV WHERE PREMESTITEV.PRIJAVA_ID=:P_id '+
                        ' AND PREMESTITEV.VRSTA_STORITVE = :VrStor '+
                        ' AND PREMESTITEV.STATUS <> '+#39+'N'+#39+
                        ' AND PREMESTITEV.DAT_KON=:DatPrih','DBRECEPC', Params3);
      end
      else begin
        Params4[0] := Prijava;
        Params4[1] := VrstaStor;
        Params4[2] := TekociPrihod;
        Params4[3] := StoritevDatDo{TekociOdhod};
        dmSQL1.QueryPrm('SELECT * FROM PREMESTITEV WHERE PREMESTITEV.PRIJAVA_ID=:P_id '+
                        ' AND PREMESTITEV.VRSTA_STORITVE = :VrStor '+
                        ' AND PREMESTITEV.DAT_KON>:DatPrih AND PREMESTITEV.DAT_KON<=:DatOdh','DBRECEPC', Params4);
      end;
    end;


    ZacetniDatumPaketa := PodajZacetniDatumPaketa(VrstaStor,StoritevId);

    while not dmSQL1.SQL.EOF do begin

      if (PopustOds_1=PopustOds_2) OR (AgPopustOds_1=AgPopustOds_2) then begin

        if (PopustOds_1=PopustOds_2) then begin
          PopustId := dmSQL1.SQL.FieldByName('POPUST_ID').AsInteger;
          PopustOds := dmSQL1.SQL.FieldByName('POPUST_ODS').AsFloat;
        end;

        if (AgPopustOds_1 = AgPopustOds_2) then
          AgPopustOds := dmSQL1.SQL.FieldByName('AG_POPUST_ODS').AsFloat;

        PostaviCene_str;
      end;

      if Trunc(dmSQL1.SQL.FieldByName('DAT_ZAC').AsDateTime) < TekociPrihod then begin

        if DnevneCene_prm then begin

        // Samo spremeba sobe za današnji odhod!!!  13.04.2019    !!!! NATANÈNO TESTIRAJ   !!!!!
          if (Soba_1 <> Soba) AND (VrstaStor=3) AND (dmSQL1.SQL.FieldByName('STATUS').AsString = 'A') then
            dmsql.exec('UPDATE PREMESTITEV SET TIP_PROSTOR_ID = '+IntToStr(TipId)+
                                            ', PROSTOR_ID = '+IntToStr(Soba)+
                       ' WHERE PREMESTITEV_ID='+IntToStr(dmSQL1.SQL.FieldByName('PREMESTITEV_ID').AsInteger)+
                         ' AND PRIJAVA_ID='+IntToStr(TekocaPrijava),'DBRECEPC');

        end
        else begin

          if (dmSQL1.SQL.FieldByName('STATUS').AsString = 'A') then begin
            if (TekociPrihod <= DatumObracuna) then begin
              Status  := 'N';
              Status1 := 'A';
            end
            else begin
              Status  := 'A';
              Status1 := 'B';
            end;
          end
          else if dmSQL1.SQL.FieldByName('STATUS').AsString = 'B' then begin
            Status  := 'B';
            Status1 := 'B';
          end
          else begin
            Status  := 'N';
            Status1 := 'N';
          end;
          PrviObroki := dmsql1.sql.fieldbyname('OBROKI').AsString;

          dmsql.exec('UPDATE PREMESTITEV SET DAT_KON = '+FormatSQLDate(TekociPrihod)+
                                          ', STATUS = '+#39+Status+#39+
                     ' WHERE PREMESTITEV_ID='+IntToStr(dmSQL1.SQL.FieldByName('PREMESTITEV_ID').AsInteger)+
                       ' AND PRIJAVA_ID='+IntToStr(TekocaPrijava),'DBRECEPC');


          Prem_id:=SteviloPremestitev(TekocaPrijava)+1;

          if (StoritevId_1 = StoritevId) AND (StoritevAi_1 = StoritevAi) AND (SifraPogodbe_1 = SifraPogodbe) AND
             ((VrstaStor=3) AND (Postrezba_1 = dmPremestitve.ObrokiOdIndeksa(cbObroki.ItemIndex)) OR (VrstaStor=4)) AND
             (ValutaId_1 = ValutaId) AND (PopustId_1 = PopustId) AND (PopustOds_1 = PopustOds) AND (AgPopustOds_1 = AgPopustOds) then    { storitev se ni spremenila}
           { spremeni samo sobo }
            dmsql.exec('INSERT INTO PREMESTITEV '+
                       '( PRIJAVA_ID, PREMESTITEV_ID, OBRAT_ID, VRSTA_PROSTORA, TIP_PROSTOR_ID, '+
                       '  PROSTOR_ID, STATUS, DAT_ZAC, DAT_KON, VRSTA_STORITVE, STORITEV_ID, CENIK_AI, CENA_SIT, CENA_VLT, '+
                       '  JEZIKOVNA_SKUPINA, VALUTA_ID, POPUST_ID, POPUST_ODS, AG_POPUST_ID, AG_POPUST_ODS, DAT_PLACILO, '+
                       '  PRIJAVLJEN, KOLICINA, IZPIS_DANE, NAC_OBR_STORITEV, RACUN_ID_PLACILO, RACUN_ZAP_PLACILO, POGODBA_ID, '+
                       '  OSEBA_ID, OBLIKA_STORITVE, OBROKI, RECEPTOR_ID ) '+
                       '( select PRIJAVA_ID, '+IntToStr(Prem_id)+', OBRAT_ID, VRSTA_PROSTORA, '+IntToStr(TipId)+', '+
                       '  '+IntToStr(Soba)+', '+#39+Status1+#39+', '+FormatSQLDate(TekociPrihod)+', '+FormatSQLDate(dmSQL1.SQL.FieldByName('DAT_KON').AsDateTime)+', VRSTA_STORITVE, STORITEV_ID, CENIK_AI, CENA_SIT, CENA_VLT, '+
                       '  JEZIKOVNA_SKUPINA, VALUTA_ID, POPUST_ID, POPUST_ODS, AG_POPUST_ID, AG_POPUST_ODS, DAT_PLACILO, '+
                       '  PRIJAVLJEN, KOLICINA, IZPIS_DANE, NAC_OBR_STORITEV, RACUN_ID_PLACILO, RACUN_ZAP_PLACILO, POGODBA_ID, '+
                       '  OSEBA_ID, OBLIKA_STORITVE, OBROKI, '+IntToStr(Tekocaoseba) +
                       ' from PREMESTITEV '+
                       ' WHERE PREMESTITEV_ID='+IntToStr(dmSQL1.SQL.FieldByName('PREMESTITEV_ID').AsInteger)+
                         ' AND PRIJAVA_ID='+IntToStr(TekocaPrijava) +')','DBRECEPC')

          else if (Soba_1 = Soba) then
           { spremeni samo storitev }
            dmsql.exec('INSERT INTO PREMESTITEV '+
                       '( PRIJAVA_ID, PREMESTITEV_ID, OBRAT_ID, VRSTA_PROSTORA, TIP_PROSTOR_ID, '+
                       '  PROSTOR_ID, STATUS, DAT_ZAC, DAT_KON, VRSTA_STORITVE, STORITEV_ID, CENIK_AI, CENA_SIT, CENA_VLT, '+
                       '  JEZIKOVNA_SKUPINA, VALUTA_ID, POPUST_ID, POPUST_ODS, AG_POPUST_ID, AG_POPUST_ODS, DAT_PLACILO, '+
                       '  PRIJAVLJEN, KOLICINA, IZPIS_DANE, NAC_OBR_STORITEV, RACUN_ID_PLACILO, RACUN_ZAP_PLACILO, POGODBA_ID, '+
                       '  OSEBA_ID, OBLIKA_STORITVE, OBROKI, RECEPTOR_ID ) '+
                       '( select PRIJAVA_ID, '+IntToStr(Prem_id)+', OBRAT_ID, VRSTA_PROSTORA, TIP_PROSTOR_ID, '+
                       '  PROSTOR_ID, '+#39+Status1+#39+', '+FormatSQLDate(TekociPrihod)+', '+FormatSQLDate(dmSQL1.SQL.FieldByName('DAT_KON').AsDateTime)+', VRSTA_STORITVE, '+
                       '  '+IntToStr(StoritevId)+', '+IntToStr(StoritevAi)+', '+CenaSIT_str+', '+CenaVLT_str+', '+
                       '  JEZIKOVNA_SKUPINA, '+IntToStr(ValutaId)+', '+IntToStr(PopustId)+', '+PopustOds_str+', AG_POPUST_ID, '+AgPopustOds_str+', DAT_PLACILO, '+
                       '  PRIJAVLJEN, KOLICINA, IZPIS_DANE, NAC_OBR_STORITEV, RACUN_ID_PLACILO, RACUN_ZAP_PLACILO, '+IntToStr(SifraPogodbe)+', '+
                       '  OSEBA_ID, OBLIKA_STORITVE, '+dmPremestitve.ObrokiOdIndeksa(cbObroki.ItemIndex)+', '+IntToStr(Tekocaoseba) +
                       ' from PREMESTITEV '+
                       ' WHERE PREMESTITEV_ID='+IntToStr(dmSQL1.SQL.FieldByName('PREMESTITEV_ID').AsInteger)+
                         ' AND PRIJAVA_ID='+IntToStr(TekocaPrijava) +')','DBRECEPC')

          else
           { spremeni sobo in storitev }
            dmsql.exec('INSERT INTO PREMESTITEV '+
                       '( PRIJAVA_ID, PREMESTITEV_ID, OBRAT_ID, VRSTA_PROSTORA, TIP_PROSTOR_ID, '+
                       '  PROSTOR_ID, STATUS, DAT_ZAC, DAT_KON, VRSTA_STORITVE, STORITEV_ID, CENIK_AI, CENA_SIT, CENA_VLT, '+
                       '  JEZIKOVNA_SKUPINA, VALUTA_ID, POPUST_ID, POPUST_ODS, AG_POPUST_ID, AG_POPUST_ODS, DAT_PLACILO, '+
                       '  PRIJAVLJEN, KOLICINA, IZPIS_DANE, NAC_OBR_STORITEV, RACUN_ID_PLACILO, RACUN_ZAP_PLACILO, POGODBA_ID, '+
                       '  OSEBA_ID, OBLIKA_STORITVE, OBROKI, RECEPTOR_ID ) '+
                       '( select PRIJAVA_ID, '+IntToStr(Prem_id)+', OBRAT_ID, VRSTA_PROSTORA, '+IntToStr(TipId)+', '+
                       '  '+IntToStr(Soba)+', '+#39+Status1+#39+', '+FormatSQLDate(TekociPrihod)+', '+FormatSQLDate(dmSQL1.SQL.FieldByName('DAT_KON').AsDateTime)+', VRSTA_STORITVE, '+
                       '  '+IntToStr(StoritevId)+', '+IntToStr(StoritevAi)+', '+CenaSIT_str+', '+CenaVLT_str+', '+
                       '  JEZIKOVNA_SKUPINA, '+IntToStr(ValutaId)+', '+IntToStr(PopustId)+', '+PopustOds_str+', AG_POPUST_ID, '+AgPopustOds_str+', DAT_PLACILO, '+
                       '  PRIJAVLJEN, KOLICINA, IZPIS_DANE, NAC_OBR_STORITEV, RACUN_ID_PLACILO, RACUN_ZAP_PLACILO, '+IntToStr(SifraPogodbe)+', '+
                       '  OSEBA_ID, OBLIKA_STORITVE, '+dmPremestitve.ObrokiOdIndeksa(cbObroki.ItemIndex)+', '+IntToStr(Tekocaoseba) +
                       ' from PREMESTITEV '+
                       ' WHERE PREMESTITEV_ID='+IntToStr(dmSQL1.SQL.FieldByName('PREMESTITEV_ID').AsInteger)+
                         ' AND PRIJAVA_ID='+IntToStr(TekocaPrijava) +')','DBRECEPC');


          if (VrstaStor=3) AND
             ((StoritevId_1 <> StoritevId) OR (StoritevAi_1 <> StoritevAi) OR (SifraPogodbe_1 <> SifraPogodbe) OR
              (ValutaId_1 <> ValutaId) OR (PopustId_1 <> PopustId) OR (PopustOds_1 <> PopustOds) OR (AgPopustOds_1 <> AgPopustOds)) then begin

            BrisiDodatneStoritve(TekocaPrijava,dmSQL1.SQL.FieldByName('CENIK_AI').AsInteger,TekociPrihod+1);

            {ZapisiDodatneStoritve(StoritevId,
                                  StoritevAi,
                                  SifraPogodbe,
                                  ValutaId,
                                  PopustId,
                                  PopustOds,
                                  AgPopustOds,
                                  TekociPrihod,dmSQL1.SQL.FieldByName('DAT_KON').AsDateTime);}
          end;

          if (Soba_1 <> Soba) AND (Prijavljen='D') AND (VrstaProstor=0) then begin
            Invert_Zasedi_ST ( TekociObrat,0,dmSQL1.SQL.FieldByName('TIP_PROSTOR_ID').AsInteger,
                                             dmSQL1.SQL.FieldByName('PROSTOR_ID').AsInteger,
                                             TekociPrihod,
                                             dmSQL1.SQL.FieldByName('DAT_KON').AsDateTime, 0,1,PrvaSifraSpola);

            Invert_Zasedi_ST ( TekociObrat,0,TipId,Soba,
                                             TekociPrihod,
                                             dmSQL1.SQL.FieldByName('DAT_KON').AsDateTime,
                                             1,1,SifraSpola);
          end;


          IzracunajKoriscenoVrednost(TekociPrihod,
                                     dmSQL1.SQL.FieldByName('DAT_KON').AsDateTime);
        end;
      end

      else begin
        if TekociPrihod = Trunc(dmSQL1.SQL.FieldByName('DAT_ZAC').AsDateTime) then
          PrviObroki := dmsql1.sql.fieldbyname('OBROKI').AsString;


        Stavek := 'UPDATE PREMESTITEV SET ';
        if (Soba_1 <> Soba) then
          Stavek := Stavek + ' TIP_PROSTOR_ID = '+IntToStr(TipId)+ ',' +
                             ' PROSTOR_ID = '+IntToStr(Soba)+ ',';

        if (Postrezba_1 <> dmPremestitve.ObrokiOdIndeksa(cbObroki.ItemIndex)) OR
           (Curr_SM_Z_1 <> Curr_SM_Z) OR (Curr_SM_K_1 <> Curr_SM_K) OR (Curr_SM_V_1 <> Curr_SM_V) then
          Stavek := Stavek + ' OBROKI = '+#39+dmPremestitve.ObrokiOdIndeksa(cbObroki.ItemIndex)+#39+ ',' +
                             ' KUHINJA_ID = '+IntToStr(Curr_SM_Z)+ ',' +
                             ' KUHINJA_ID_K = '+IntToStr(Curr_SM_K)+ ',' +
                             ' KUHINJA_ID_V = '+IntToStr(Curr_SM_V)+ ',';

        if (StoritevId_1 <> StoritevId) OR (StoritevAi_1 <> StoritevAi) OR (SifraPogodbe_1 <> SifraPogodbe) OR
           (ValutaId_1 <> ValutaId) OR (PopustId_1 <> PopustId) OR (PopustOds_1 <> PopustOds) OR (AgPopustOds_1 <> AgPopustOds) then begin

          if DnevneCene_prm then begin
            CenaStor := CenaStoritveNaDan_DnevneCene(SifraPogodbe,
                                                      dmSQL1.SQL.FieldByName('OBRAT_ID').AsInteger,
                                                      dmSQL1.SQL.FieldByName('TIP_PROSTOR_ID').AsInteger,
                                                      dmSQL1.SQL.FieldByName('VRSTA_STORITVE').AsInteger,
                                                      StoritevId, ValutaId,
                                                      Trunc(dmSQL1.SQL.FieldByName('DAT_ZAC').AsDateTime), TekociPrihod,
                                                      StoritevAi,PaketDS);
            if (VrstaStor=3) then
              CenaStor := CenaStor - Vrednost_TT_V_CENI(TekocaPrijava);

            PostaviCene_str;
          end;

          Stavek := Stavek + ' STORITEV_ID = '+IntToStr(StoritevId)+ ',' +
                             ' CENIK_AI = '+IntToStr(StoritevAi)+ ',' +
                             ' POGODBA_ID = '+IntToStr(SifraPogodbe)+ ',' +
                             ' CENA_SIT = '+CenaSIT_str+ ',' +
                             ' CENA_VLT = '+CenaVLT_str+ ',' +
                             ' VALUTA_ID = '+IntToStr(ValutaId)+ ',' +
                             ' POPUST_ID = '+IntToStr(PopustId)+ ',' +
                             ' POPUST_ODS = '+PopustOds_str+ ',' +
                             ' AG_POPUST_ODS = '+AgPopustOds_str+ ',' +
                             ' PAKET_DS = '+PaketDS_str+ ',';

          if SpremenjenaRocnaCena then
            Stavek := Stavek + ' OPOMBA = ''' + OpisOpombe + ''',';


        end;

        Stavek := RTrimS(Stavek,',');
        Stavek := Stavek + ' WHERE PREMESTITEV_ID='+IntToStr(dmSQL1.SQL.FieldByName('PREMESTITEV_ID').AsInteger)+
                              ' AND PRIJAVA_ID='+IntToStr(TekocaPrijava);
        dmsql.exec(Stavek, 'DBRECEPC');

//++++++++++++
{  kronologija }
        if TekociPrihod < DatumObracuna then
          opis:='VPIS PREMESTITVE NAZAJ  - P:'
        else if TekociPrihod > DatumObracuna then
          opis:='VPIS PREMESTITVE NAPREJ - P:'
        else
          opis:='VPIS PREMESTITVE GOSTA  - P:';

        opis := opis + IntToStr(TekocaPrijava)+'/'+IntToStr(dmSQL1.SQL.FieldByName('PREMESTITEV_ID').AsInteger)+' -'+GostIme;

        if (S1 <> S2) then
          opis := opis + ' -Soba:'+IntToStr(S1)+'->'+IntToStr(S2);

        if (DatDo_1 <> TekociOdhod) then
          opis := opis + ' -Odhod:'+FormatDateTime('dd.mm.yyyy',Int(DatDo_1))+'->'+FormatDateTime('dd.mm.yyyy',Int(TekociOdhod));

        if (StoritevId_1 <> StoritevId) then
          opis := opis + ' -Stor:'+IntToStr(StoritevId_1)+'->'+IntToStr(StoritevId);

        if (PopustId_1 <> PopustId_2) or (PopustOds_1 <> PopustOds_2) then
          opis := opis + ' -Pop:'+IntToStr(PopustId_1)+'/'+FormatFloat('##,###,##0.00',PopustOds_1)+
                             '->'+IntToStr(PopustId)+'/'+FormatFloat('##,###,##0.00',PopustOds);

        if (CenaStor_1 <> CenaStor_2) or (AgPopustOds_1 <> AgPopustOds_2) then
          opis := opis + ' -Cena:'+FormatFloat('##,###,##0.00',dmSQL1.SQL.FieldByName('CENA_SIT').AsFloat)+'->'+FormatFloat('##,###,##0.00',CenaBivAllPopusti(CenaStor));
      //    opis := opis + ' -Cena:'+FormatFloat('##,###,##0.00',{CenaBivAllPopusti}(CenaStor_1))+'->'+FormatFloat('##,###,##0.00',CenaBivAllPopusti(CenaStor));


        Opis := Opis + RTrim(' '+edtOpomba.Text);

        dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,now,Opis);
        Kronolog_OK := true;

//++++++++++++



//-----------------------------------------------------------------------------------
//        if (StoritevId_1 = StoritevId) AND (StoritevAi_1 = StoritevAi) AND (SifraPogodbe_1 = SifraPogodbe) AND
//           (((VrstaStor=3) AND (Postrezba_1 = dmPremestitve.ObrokiOdIndeksa(cbObroki.ItemIndex))
//                           AND (Curr_SM_Z_1 = Curr_SM_Z) AND (Curr_SM_K_1 = Curr_SM_K) AND (Curr_SM_V_1 = Curr_SM_V))
//             OR (VrstaStor=4)) AND
//           (ValutaId_1 = ValutaId) AND (PopustId_1 = PopustId) AND (PopustOds_1 = PopustOds) AND (AgPopustOds_1 = AgPopustOds) then    { storitev se ni spremenila}
//         { spremeni samo sobo }
//          dmsql.exec('UPDATE PREMESTITEV SET TIP_PROSTOR_ID = '+IntToStr(TipId)+
//                                          ', PROSTOR_ID = '+IntToStr(Soba)+
//                     ' WHERE PREMESTITEV_ID='+IntToStr(dmSQL1.SQL.FieldByName('PREMESTITEV_ID').AsInteger)+
//                       ' AND PRIJAVA_ID='+IntToStr(TekocaPrijava),'DBRECEPC')
//
//        else if (Soba_1 = Soba) then begin
//         { spremeni samo storitev }
//          if DnevneCene_prm then begin
//            CenaStor := CenaStoritveNaDan_DnevneCene(SifraPogodbe,
//                                                      dmSQL1.SQL.FieldByName('OBRAT_ID').AsInteger,
//                                                      dmSQL1.SQL.FieldByName('TIP_PROSTOR_ID').AsInteger,
//                                                      dmSQL1.SQL.FieldByName('VRSTA_STORITVE').AsInteger,
//                                                      StoritevId, ValutaId,
//                                                      Trunc(dmSQL1.SQL.FieldByName('DAT_ZAC').AsDateTime), TekociPrihod,
//                                                      StoritevAi,PaketDS);
//            if (VrstaStor=3) then
//              CenaStor := CenaStor - Vrednost_TT_V_CENI(TekocaPrijava);
//
//            PostaviCene_str;
//          end;
////          PodajObroke_SM;
//
////-----------------
////          if SamoObroki then
////            dmsql.exec('UPDATE PREMESTITEV SET OBROKI = '+#39+dmPremestitve.ObrokiOdIndeksa(cbObroki.ItemIndex)+#39+
////                                            ', KUHINJA_ID = '+IntToStr(Curr_SM_Z)+
////                                            ', KUHINJA_ID_K = '+IntToStr(Curr_SM_K)+
////                                            ', KUHINJA_ID_V = '+IntToStr(Curr_SM_V)+
////                       ' WHERE PREMESTITEV_ID='+IntToStr(dmSQL1.SQL.FieldByName('PREMESTITEV_ID').AsInteger)+
////                         ' AND PRIJAVA_ID='+IntToStr(TekocaPrijava),'DBRECEPC')
////
////          else if SamoStoritev then
////            dmsql.exec('UPDATE PREMESTITEV SET STORITEV_ID = '+IntToStr(StoritevId)+
////                                            ', CENIK_AI = '+IntToStr(StoritevAi)+
////                                            ', POGODBA_ID = '+IntToStr(SifraPogodbe)+
////                                            ', CENA_SIT = '+CenaSIT_str+
////                                            ', CENA_VLT = '+CenaVLT_str+
////                                            ', VALUTA_ID = '+IntToStr(ValutaId)+
////                                            ', POPUST_ID = '+IntToStr(PopustId)+
////                                            ', POPUST_ODS = '+PopustOds_str+
////                                            ', AG_POPUST_ODS = '+AgPopustOds_str+
////                                            ', PAKET_DS = '+PaketDS_str+
////                       ' WHERE PREMESTITEV_ID='+IntToStr(dmSQL1.SQL.FieldByName('PREMESTITEV_ID').AsInteger)+
////                         ' AND PRIJAVA_ID='+IntToStr(TekocaPrijava),'DBRECEPC')
////
////          else
////-----------------
//            dmsql.exec('UPDATE PREMESTITEV SET STORITEV_ID = '+IntToStr(StoritevId)+
//                                            ', CENIK_AI = '+IntToStr(StoritevAi)+
//                                            ', POGODBA_ID = '+IntToStr(SifraPogodbe)+
//                                            ', CENA_SIT = '+CenaSIT_str+
//                                            ', CENA_VLT = '+CenaVLT_str+
//                                            ', VALUTA_ID = '+IntToStr(ValutaId)+
//                                            ', POPUST_ID = '+IntToStr(PopustId)+
//                                            ', POPUST_ODS = '+PopustOds_str+
//                                            ', AG_POPUST_ODS = '+AgPopustOds_str+
//                                            ', OBROKI = '+#39+dmPremestitve.ObrokiOdIndeksa(cbObroki.ItemIndex)+#39+
//                                            ', KUHINJA_ID = '+IntToStr(Curr_SM_Z)+
//                                            ', KUHINJA_ID_K = '+IntToStr(Curr_SM_K)+
//                                            ', KUHINJA_ID_V = '+IntToStr(Curr_SM_V)+
//                                            ', PAKET_DS = '+PaketDS_str+
//                       ' WHERE PREMESTITEV_ID='+IntToStr(dmSQL1.SQL.FieldByName('PREMESTITEV_ID').AsInteger)+
//                         ' AND PRIJAVA_ID='+IntToStr(TekocaPrijava),'DBRECEPC');
//        end
//        else begin
//         { spremeni sobo in storitev }
//          if DnevneCene_prm then begin
//            CenaStor := CenaStoritveNaDan_DnevneCene(SifraPogodbe,
//                                                      dmSQL1.SQL.FieldByName('OBRAT_ID').AsInteger,
//                                                      dmSQL1.SQL.FieldByName('TIP_PROSTOR_ID').AsInteger,
//                                                      dmSQL1.SQL.FieldByName('VRSTA_STORITVE').AsInteger,
//                                                      StoritevId, ValutaId,
//                                                      Trunc(dmSQL1.SQL.FieldByName('DAT_ZAC').AsDateTime), TekociPrihod,
//                                                      StoritevAi,PaketDS);
//            if (VrstaStor=3) then
//              CenaStor := CenaStor - Vrednost_TT_V_CENI(TekocaPrijava);
//
//            PostaviCene_str;
//          end;
////          PodajObroke_SM;
//
//          dmsql.exec('UPDATE PREMESTITEV SET TIP_PROSTOR_ID = '+IntToStr(TipId)+
//                                          ', PROSTOR_ID = '+IntToStr(Soba)+
//                                          ', STORITEV_ID = '+IntToStr(StoritevId)+
//                                          ', CENIK_AI = '+IntToStr(StoritevAi)+
//                                          ', POGODBA_ID = '+IntToStr(SifraPogodbe)+
//                                          ', CENA_SIT = '+CenaSIT_str+
//                                          ', CENA_VLT = '+CenaVLT_str+
//                                          ', VALUTA_ID = '+IntToStr(ValutaId)+
//                                          ', POPUST_ID = '+IntToStr(PopustId)+
//                                          ', POPUST_ODS = '+PopustOds_str+
//                                          ', AG_POPUST_ODS = '+AgPopustOds_str+
//                                          ', OBROKI = '+#39+dmPremestitve.ObrokiOdIndeksa(cbObroki.ItemIndex)+#39+
//                                          ', KUHINJA_ID = '+IntToStr(Curr_SM_Z)+
//                                          ', KUHINJA_ID_K = '+IntToStr(Curr_SM_K)+
//                                          ', KUHINJA_ID_V = '+IntToStr(Curr_SM_V)+
//                                          ', PAKET_DS = '+PaketDS_str+
//                     ' WHERE PREMESTITEV_ID='+IntToStr(dmSQL1.SQL.FieldByName('PREMESTITEV_ID').AsInteger)+
//                       ' AND PRIJAVA_ID='+IntToStr(TekocaPrijava),'DBRECEPC');
//        end;
//-----------------------------------------------------------------------------------

        if (VrstaStor=3) AND
           ((StoritevId_1 <> StoritevId) OR (StoritevAi_1 <> StoritevAi) OR (SifraPogodbe_1 <> SifraPogodbe) OR
            (ValutaId_1 <> ValutaId) OR (PopustId_1 <> PopustId) OR (PopustOds_1 <> PopustOds) OR (AgPopustOds_1 <> AgPopustOds)) then begin

          BrisiDodatneStoritve(TekocaPrijava,dmSQL1.SQL.FieldByName('CENIK_AI').AsInteger,dmSQL1.SQL.FieldByName('DAT_ZAC').AsDateTime+1);

          {ZapisiDodatneStoritve(StoritevId,
                                StoritevAi,
                                SifraPogodbe,
                                ValutaId,
                                PopustId,
                                PopustOds,
                                AgPopustOds,
                                dmSQL1.SQL.FieldByName('DAT_ZAC').AsDateTime,dmSQL1.SQL.FieldByName('DAT_KON').AsDateTime);}
        end;

        if (Soba_1 <> Soba) AND (Prijavljen='D') AND (VrstaProstor=0) then begin
          Invert_Zasedi_ST ( TekociObrat,0,dmSQL1.SQL.FieldByName('TIP_PROSTOR_ID').AsInteger,
                                           dmSQL1.SQL.FieldByName('PROSTOR_ID').AsInteger,
                                           dmSQL1.SQL.FieldByName('DAT_ZAC').AsDateTime,
                                           dmSQL1.SQL.FieldByName('DAT_KON').AsDateTime, 0,1,PrvaSifraSpola);

          Invert_Zasedi_ST ( TekociObrat,0,TipId,Soba,
                                           dmSQL1.SQL.FieldByName('DAT_ZAC').AsDateTime,
                                           dmSQL1.SQL.FieldByName('DAT_KON').AsDateTime,
                                           1,1,SifraSpola);
        end;

        IzracunajKoriscenoVrednost(dmSQL1.SQL.FieldByName('DAT_ZAC').AsDateTime,
                                   dmSQL1.SQL.FieldByName('DAT_KON').AsDateTime);
      end;


      dmSQL1.SQL.Next;
    end;

    if (VrstaStor=3) AND {(not DnevneCene_prm) AND}
       ((StoritevId_1 <> StoritevId) OR (StoritevAi_1 <> StoritevAi) OR (SifraPogodbe_1 <> SifraPogodbe) OR
        (ValutaId_1 <> ValutaId) OR (PopustId_1 <> PopustId) OR (PopustOds_1 <> PopustOds) OR (AgPopustOds_1 <> AgPopustOds)) then begin

//      ZacetniDatumPaketa := PodajZacetniDatumPaketa(VrstaStor,StoritevId);
//      ZapisiDodatneStoritve(StoritevId,
//                            StoritevAi,
//                            SifraPogodbe,
//                            ValutaId,
//                            PopustId,
//                            PopustOds,
//                            AgPopustOds,
//                            TekociPrihod,TekociOdhod);
    end;

    IzracunajInZapisiRazlikoVrednosti;

    ZakleniPTT := false;
    if (Soba_1 <> Soba) AND (Prijavljen='D') AND (TekociPrihod <= DatumObracuna) then begin
      if AliJeSobaPrazna(TekociObrat,Soba_1) then begin
        PostaviStatusSobe(TekociObrat,VrstaProstor,Soba_1,StatusSobeOdjava_prm, false);
        ZakleniPTT := true;
      end;
      PostaviStatusSobe(TekociObrat,VrstaProstor,Soba,1, false);
    end;

    if (VrstaStor=4) AND (StoritevId_1 <> StoritevId) then begin
      dmsql.exec('UPDATE PRIJAVA SET DATUM_SPREMEMBE = '+FormatSQLDateTime(Now)+
                 ' WHERE PRIJAVA_ID='+IntToStr(TekocaPrijava),'DBRECEPC');
    end;

    dmSQL1.Free;
    dmSQL1:=Nil;
  end;

(*  procedure SpremeniStoritev;
  var
    Prem_id : Integer;
    Status,Status1 : string;
    CenaSIT_str,CenaVLT_str,PopustOds_str : string;
    C1,C2 : Double;
  begin
    if ValutaId=VodilnaValuta_prm then begin
      C1:=CenaBivSPopustom(CenaStor);
      C2:=0;
    end
    else begin
      C1:=0;
      C2:=CenaBivSPopustom(CenaStor);
    end;

    str(C1:13:2,CenaSIT_str);
    str(C2:13:2,CenaVLT_str);
    str(PopustOds:13:5,PopustOds_str);

    dmSQL1:=TdmSql.Create(nil);
    dmSQL1.Query('SELECT * FROM PREMESTITEV WHERE PREMESTITEV.PRIJAVA_ID='+IntToStr(Prijava)+
                 ' AND PREMESTITEV.VRSTA_STORITVE = 3 '+
                 ' AND PREMESTITEV.DAT_KON>'+FormatSQLDate(TekociPrihod),'DBRECEPC');

    while not dmSQL1.SQL.EOF do begin
      if Trunc(dmSQL1.SQL.FieldByName('DAT_ZAC').AsDateTime) < TekociPrihod then begin

        if (dmSQL1.SQL.FieldByName('STATUS').AsString = 'A') then begin
          if (TekociPrihod <= DatumObracuna) then begin
            Status  := 'N';
            Status1 := 'A';
          end
          else begin
            Status  := 'A';
            Status1 := 'B';
          end;
        end
        else if dmSQL1.SQL.FieldByName('STATUS').AsString = 'B' then begin
          Status  := 'B';
          Status1 := 'B';
        end
        else begin
          Status  := 'N';
          Status1 := 'N';
        end;

        dmsql.exec('UPDATE PREMESTITEV SET DAT_KON = '+FormatSQLDate(TekociPrihod)+
                                        ', STATUS = '+#39+Status+#39+
                   ' WHERE PREMESTITEV_ID='+IntToStr(dmSQL1.SQL.FieldByName('PREMESTITEV_ID').AsInteger)+
                     ' AND PRIJAVA_ID='+IntToStr(TekocaPrijava),'DBRECEPC');


        Prem_id:=SteviloPremestitev(TekocaPrijava)+1;

        dmsql.exec('INSERT INTO PREMESTITEV '+
                   '( PRIJAVA_ID, PREMESTITEV_ID, OBRAT_ID, VRSTA_PROSTORA, TIP_PROSTOR_ID, '+
                   '  PROSTOR_ID, STATUS, DAT_ZAC, DAT_KON, VRSTA_STORITVE, STORITEV_ID, CENIK_AI, CENA_SIT, CENA_VLT, '+
                   '  JEZIKOVNA_SKUPINA, VALUTA_ID, POPUST_ID, POPUST_ODS, AG_POPUST_ID, AG_POPUST_ODS, DAT_PLACILO, '+
                   '  PRIJAVLJEN, KOLICINA, IZPIS_DANE, NAC_OBR_STORITEV, RACUN_ID_PLACILO, RACUN_ZAP_PLACILO, POGODBA_ID, '+
                   '  OSEBA_ID, OBLIKA_STORITVE, OBROKI, RECEPTOR_ID ) '+
                   '( select PRIJAVA_ID, '+IntToStr(Prem_id)+', OBRAT_ID, VRSTA_PROSTORA, TIP_PROSTOR_ID, '+
                   '  PROSTOR_ID, '+#39+Status1+#39+', '+FormatSQLDate(TekociPrihod)+', '+FormatSQLDate(dmSQL1.SQL.FieldByName('DAT_KON').AsDateTime)+', VRSTA_STORITVE, '+
                   '  '+IntToStr(StoritevId)+', '+IntToStr(StoritevAi)+', '+CenaSIT_str+', '+CenaVLT_str+', '+
                   '  JEZIKOVNA_SKUPINA, '+IntToStr(ValutaId)+', '+IntToStr(PopustId)+', '+PopustOds_str+', AG_POPUST_ID, AG_POPUST_ODS, DAT_PLACILO, '+
                   '  PRIJAVLJEN, KOLICINA, IZPIS_DANE, NAC_OBR_STORITEV, RACUN_ID_PLACILO, RACUN_ZAP_PLACILO, '+IntToStr(SifraPogodbe)+', '+
                   '  OSEBA_ID, OBLIKA_STORITVE, '+dmPremestitve.ObrokiOdIndeksa(cbObroki.ItemIndex)+', '+IntToStr(Tekocaoseba) +
                   ' from PREMESTITEV '+
                   ' WHERE PREMESTITEV_ID='+IntToStr(dmSQL1.SQL.FieldByName('PREMESTITEV_ID').AsInteger)+
                     ' AND PRIJAVA_ID='+IntToStr(TekocaPrijava) +')','DBRECEPC');

      end
      else begin
        dmsql.exec('UPDATE PREMESTITEV SET STORITEV_ID = '+IntToStr(StoritevId)+
                                        ', CENIK_AI = '+IntToStr(StoritevAi)+
                                        ', POGODBA_ID = '+IntToStr(SifraPogodbe)+
                                        ', CENA_SIT = '+CenaSIT_str+
                                        ', CENA_VLT = '+CenaVLT_str+
                                        ', VALUTA_ID = '+IntToStr(ValutaId)+
                                        ', POPUST_ID = '+IntToStr(PopustId)+
                                        ', POPUST_ODS = '+PopustOds_str+
                                        ', OBROKI = '+#39+dmPremestitve.ObrokiOdIndeksa(cbObroki.ItemIndex)+#39+
                   ' WHERE PREMESTITEV_ID='+IntToStr(dmSQL1.SQL.FieldByName('PREMESTITEV_ID').AsInteger)+
                     ' AND PRIJAVA_ID='+IntToStr(TekocaPrijava),'DBRECEPC');
      end;

      dmSQL1.SQL.Next;
    end;

    dmSQL1.Free;
    dmSQL1:=Nil;
  end;

  procedure SpremeniSobo;
  var
    Prem_id : Integer;
    Status,Status1 : string;
  begin
    dmSQL1:=TdmSql.Create(nil);
    dmSQL1.Query('SELECT * FROM PREMESTITEV WHERE PREMESTITEV.PRIJAVA_ID='+IntToStr(Prijava)+
                 ' AND PREMESTITEV.VRSTA_STORITVE = 3 '+
                 ' AND PREMESTITEV.DAT_KON>'+FormatSQLDate(TekociPrihod),'DBRECEPC');

    while not dmSQL1.SQL.EOF do begin
      if Trunc(dmSQL1.SQL.FieldByName('DAT_ZAC').AsDateTime) < TekociPrihod then begin

        if (dmSQL1.SQL.FieldByName('STATUS').AsString = 'A') then begin
          if (TekociPrihod <= DatumObracuna) then begin
            Status  := 'N';
            Status1 := 'A';
          end
          else begin
            Status  := 'A';
            Status1 := 'B';
          end;
        end
        else if dmSQL1.SQL.FieldByName('STATUS').AsString = 'B' then begin
          Status  := 'B';
          Status1 := 'B';
        end
        else begin
          Status  := 'N';
          Status1 := 'N';
        end;

        dmsql.exec('UPDATE PREMESTITEV SET DAT_KON = '+FormatSQLDate(TekociPrihod)+
                                        ', STATUS = '+#39+Status+#39+
                   ' WHERE PREMESTITEV_ID='+IntToStr(dmSQL1.SQL.FieldByName('PREMESTITEV_ID').AsInteger)+
                     ' AND PRIJAVA_ID='+IntToStr(TekocaPrijava),'DBRECEPC');


        Prem_id:=SteviloPremestitev(TekocaPrijava)+1;

        dmsql.exec('INSERT INTO PREMESTITEV '+
                   '( PRIJAVA_ID, PREMESTITEV_ID, OBRAT_ID, VRSTA_PROSTORA, TIP_PROSTOR_ID, '+
                   '  PROSTOR_ID, STATUS, DAT_ZAC, DAT_KON, VRSTA_STORITVE, STORITEV_ID, CENIK_AI, CENA_SIT, CENA_VLT, '+
                   '  JEZIKOVNA_SKUPINA, VALUTA_ID, POPUST_ID, POPUST_ODS, AG_POPUST_ID, AG_POPUST_ODS, DAT_PLACILO, '+
                   '  PRIJAVLJEN, KOLICINA, IZPIS_DANE, NAC_OBR_STORITEV, RACUN_ID_PLACILO, RACUN_ZAP_PLACILO, POGODBA_ID, '+
                   '  OSEBA_ID, OBLIKA_STORITVE, OBROKI, RECEPTOR_ID ) '+
                   '( select PRIJAVA_ID, '+IntToStr(Prem_id)+', OBRAT_ID, VRSTA_PROSTORA, '+IntToStr(TipId)+', '+
                   '  '+IntToStr(Soba)+', '+#39+Status1+#39+', '+FormatSQLDate(TekociPrihod)+', '+FormatSQLDate(dmSQL1.SQL.FieldByName('DAT_KON').AsDateTime)+', VRSTA_STORITVE, STORITEV_ID, CENIK_AI, CENA_SIT, CENA_VLT, '+
                   '  JEZIKOVNA_SKUPINA, VALUTA_ID, POPUST_ID, POPUST_ODS, AG_POPUST_ID, AG_POPUST_ODS, DAT_PLACILO, '+
                   '  PRIJAVLJEN, KOLICINA, IZPIS_DANE, NAC_OBR_STORITEV, RACUN_ID_PLACILO, RACUN_ZAP_PLACILO, POGODBA_ID, '+
                   '  OSEBA_ID, OBLIKA_STORITVE, OBROKI, '+IntToStr(Tekocaoseba) +
                   ' from PREMESTITEV '+
                   ' WHERE PREMESTITEV_ID='+IntToStr(dmSQL1.SQL.FieldByName('PREMESTITEV_ID').AsInteger)+
                     ' AND PRIJAVA_ID='+IntToStr(TekocaPrijava) +')','DBRECEPC');


        Invert_Zasedi_ST ( TekociObrat,0,dmSQL1.SQL.FieldByName('TIP_PROSTOR_ID').AsInteger,
                                         dmSQL1.SQL.FieldByName('PROSTOR_ID').AsInteger,
                                         TekociPrihod,
                                         dmSQL1.SQL.FieldByName('DAT_KON').AsDateTime, 0,1,PrvaSifraSpola);

        Invert_Zasedi_ST ( TekociObrat,0,TipId,Soba,
                                         TekociPrihod,
                                         dmSQL1.SQL.FieldByName('DAT_KON').AsDateTime,
                                         1,1,SifraSpola);

      end
      else begin
        dmsql.exec('UPDATE PREMESTITEV SET TIP_PROSTOR_ID = '+IntToStr(TipId)+
                                        ', PROSTOR_ID = '+IntToStr(Soba)+
                   ' WHERE PREMESTITEV_ID='+IntToStr(dmSQL1.SQL.FieldByName('PREMESTITEV_ID').AsInteger)+
                     ' AND PRIJAVA_ID='+IntToStr(TekocaPrijava),'DBRECEPC');

        Invert_Zasedi_ST ( TekociObrat,0,dmSQL1.SQL.FieldByName('TIP_PROSTOR_ID').AsInteger,
                                         dmSQL1.SQL.FieldByName('PROSTOR_ID').AsInteger,
                                         dmSQL1.SQL.FieldByName('DAT_ZAC').AsDateTime,
                                         dmSQL1.SQL.FieldByName('DAT_KON').AsDateTime, 0,1,PrvaSifraSpola);

        Invert_Zasedi_ST ( TekociObrat,0,TipId,Soba,
                                         dmSQL1.SQL.FieldByName('DAT_ZAC').AsDateTime,
                                         dmSQL1.SQL.FieldByName('DAT_KON').AsDateTime,
                                         1,1,SifraSpola);
      end;

      dmSQL1.SQL.Next;
    end;


    if (TekociPrihod <= DatumObracuna) then begin
      if AliJeSobaPrazna(TekociObrat,Soba_1) then begin
        PostaviStatusSobe(TekociObrat,0,Soba_1,StatusSobeOdjava_prm);
      end;
      PostaviStatusSobe(TekociObrat,0,Soba,1);
    end;

    dmSQL1.Free;
    dmSQL1:=Nil;
  end;   *)


  procedure PreveriInObdelajPakete;
  var
    dmSQLtmp : TdmSql;
    Cena,C1,C2, Popust : Double;
    CenaSIT_str,CenaVLT_str : string;
    Cen_AI,Oblika : integer;
  begin
    dmSQLtmp:=TdmSql.Create(nil);

    dmSQLtmp.Query('select PRIJAVA_ID, PREMESTITEV_ID, VRSTA_STORITVE, STORITEV_ID, POGODBA_ID, '+
                          'CENIK_AI, OBLIKA_STORITVE, VALUTA_ID, POPUST_ODS, AG_POPUST_ODS, OBRAT_ID, DAT_ZAC '+
                   ' from PREMESTITEV '+
                  ' where OBLIKA_STORITVE = 1 '+
                    ' and VRSTA_STORITVE ='+IntToStr(Paketi)+
                    ' and STATUS='+#39+'A'+#39+
                    ' and PRIJAVA_ID = '+IntToStr(TekocaPrijava), 'dbRecepc');
    if not dmSQLtmp.SQL.Eof then begin
      while (not dmSQLtmp.SQL.Eof) do begin

        Cena := CenaStoritveNaDan_Paket(dmSQLtmp.SQL.FieldByName('POGODBA_ID').AsInteger,
                                        dmSQLtmp.SQL.FieldByName('OBRAT_ID').AsInteger,
                                        dmSQLtmp.SQL.FieldByName('VRSTA_STORITVE').AsInteger,
                                        dmSQLtmp.SQL.FieldByName('STORITEV_ID').AsInteger,
                                        dmSQLtmp.SQL.FieldByName('VALUTA_ID').AsInteger,
                                        dmSQLtmp.SQL.FieldByName('DAT_ZAC').AsDateTime, TekociOdhod,
                                        Cen_AI, Oblika);

        if dmSQLtmp.SQL.FieldByName('AG_POPUST_ODS').AsFloat <> 0 then
          Cena := Cena * (100-dmSQLtmp.SQL.FieldByName('AG_POPUST_ODS').AsFloat) / 100;
        if dmSQLtmp.SQL.FieldByName('POPUST_ODS').AsFloat <> 0 then
          Cena := Cena * (100-dmSQLtmp.SQL.FieldByName('POPUST_ODS').AsFloat) / 100;

        if dmSQLtmp.SQL.FieldByName('VALUTA_ID').AsInteger=VodilnaValuta_prm then begin
          C1:=Cena;
          C2:=0;
        end
        else begin
          C1:=0;
          C2:=Cena;
        end;

        str(C1:15:5,CenaSIT_str);
        str(C2:15:5,CenaVLT_str);

        dmsql.Exec('update PREMESTITEV set CENA_SIT = '+CenaSIT_str+
                                        ', CENA_VLT = '+CenaVLT_str+
                                        ', CENIK_AI = '+IntToStr(Cen_AI)+
                                        ', DAT_KON = '+FormatSQLDate(TekociOdhod)+
                    ' where OBLIKA_STORITVE = 1 '+
                      ' and VRSTA_STORITVE = '+IntToStr(Paketi)+
                      ' and STORITEV_ID = '+IntToStr(dmSQLtmp.SQL.FieldByName('STORITEV_ID').AsInteger)+
                      ' and PREMESTITEV_ID = '+IntToStr(dmSQLtmp.SQL.FieldByName('PREMESTITEV_ID').AsInteger)+
                      ' and PRIJAVA_ID = '+IntToStr(TekocaPrijava), 'dbRecepc');

        dmSQLtmp.SQL.Next;
      end;
    end;

    dmSQLtmp.Free;
    dmSQLtmp:=Nil;
  end;

  procedure SpremeniOdhod;
  var
    Prem_id : Integer;
    Status : string;
    Params : array[0..1] of Variant;
    A_obrat, A_tipP, A_soba : integer;

    procedure PodaljsajBivanje;
    var
      Korekcija_cene_VR : double;
    begin
//      Prem_id:=SteviloPremestitev(TekocaPrijava)+1;
//
//      dmsql.exec('INSERT INTO PREMESTITEV '+
//                 '( PRIJAVA_ID, PREMESTITEV_ID, OBRAT_ID, VRSTA_PROSTORA, TIP_PROSTOR_ID, '+
//                 '  PROSTOR_ID, STATUS, DAT_ZAC, DAT_KON, VRSTA_STORITVE, STORITEV_ID, CENIK_AI, CENA_SIT, CENA_VLT, '+
//                 '  JEZIKOVNA_SKUPINA, VALUTA_ID, POPUST_ID, POPUST_ODS, AG_POPUST_ID, AG_POPUST_ODS, DAT_PLACILO, '+
//                 '  PRIJAVLJEN, KOLICINA, IZPIS_DANE, NAC_OBR_STORITEV, RACUN_ID_PLACILO, RACUN_ZAP_PLACILO, POGODBA_ID, '+
//                 '  OSEBA_ID, OBLIKA_STORITVE, OBROKI, RECEPTOR_ID ) '+
//                 '( select P.PRIJAVA_ID, rownum + '+IntToStr(Prem_id)+', P.OBRAT_ID, P.VRSTA_PROSTORA, P.TIP_PROSTOR_ID, '+
//                 '  P.PROSTOR_ID, '+
//                 '  case when DATUM < '+FormatSQLDate(Trunc(DatumObracuna))+' then ''N'''+
//                 '       when DATUM > '+FormatSQLDate(Trunc(DatumObracuna))+' then ''B'''+
//                       ' else ''A'' end STATUS, '+
//                 '  C.DATUM, C.DATUM+1, '+
//                 '  P.VRSTA_STORITVE, P.STORITEV_ID, C.CENIK_AI, '+
//                 '  C.CENA_IZHODNA * ((100-P.AG_POPUST_ODS) / 100) * ((100-P.POPUST_ODS) / 100) as CENA_SIT, P.CENA_VLT, '+
//                 '  P.JEZIKOVNA_SKUPINA, P.VALUTA_ID, P.POPUST_ID, P.POPUST_ODS, P.AG_POPUST_ID, P.AG_POPUST_ODS, null, '+
//                 '  P.PRIJAVLJEN, P.KOLICINA, P.IZPIS_DANE, P.NAC_OBR_STORITEV, null, null, P.POGODBA_ID, '+
//                 '  P.OSEBA_ID, P.OBLIKA_STORITVE, P.OBROKI, '+IntToStr(Tekocaoseba) +
//                 ' from PREMESTITEV P '+
//                    ' left outer join CENIK_DNEVNI C on C.POGODBA_ID = P.POGODBA_ID '+
//                                                  ' and C.OBRAT_ID = P.OBRAT_ID '+
//                                                  ' and C.VRSTA_STORITVE = P.VRSTA_STORITVE '+
//                                                  ' and C.STORITEV_ID = P.STORITEV_ID '+
//                                                  ' and C.VALUTA_ID = P.VALUTA_ID '+
//                                                  ' and (C.TIP_PROSTOR_ID=P.TIP_PROSTOR_ID or C.TIP_PROSTOR_ID=0) '+
//                 ' WHERE P.PREMESTITEV_ID='+IntToStr(dmSQL1.SQL.FieldByName('PREMESTITEV_ID').AsInteger)+
//                   ' AND P.PRIJAVA_ID='+IntToStr(TekocaPrijava) +
//                   ' AND C.DATUM between '+FormatSQLDate(DatDo_1)+' and '+FormatSQLDate(TekociOdhod-1)+')','DBRECEPC');

      if (dmSQL1.SQL.FieldByName('VRSTA_STORITVE').AsInteger = 3) then
        Korekcija_cene_VR := Vrednost_TT_V_CENI(TekocaPrijava)
      else
        Korekcija_cene_VR := 0;


      Prem_id:=SteviloPremestitev(TekocaPrijava);

      with dmStor_Cenik do begin
        sqlInsertPodaljsaj.Close;
        sqlInsertPodaljsaj.ParamByName('P_Id').AsInteger := TekocaPrijava;
        sqlInsertPodaljsaj.ParamByName('Pr_Id').AsInteger := dmSQL1.SQL.FieldByName('PREMESTITEV_ID').AsInteger;
        sqlInsertPodaljsaj.ParamByName('Zap_Id').AsInteger := Prem_id;
//        sqlInsertPodaljsaj.ParamByName('DatOd').AsDateTime := ZacetniDatumPaketa;   //Trunc(DatOd_1); //  Trunc(TekociPrihod);     // pišèi zaèetek paketa iz premestive
        sqlInsertPodaljsaj.ParamByName('DatDo').AsDateTime := Trunc(TekociOdhod-1);
        sqlInsertPodaljsaj.ParamByName('DatObr').AsDateTime := Trunc(DatumObracuna);
        sqlInsertPodaljsaj.ParamByName('Oseba_Id').AsInteger := TekocaOseba;
        sqlInsertPodaljsaj.ParamByName('FiksCena').AsString := FiksCena;
        sqlInsertPodaljsaj.ParamByName('Korekcija_cene').AsFloat := Korekcija_cene_VR;

        sqlInsertPodaljsaj.ExecSQL;

        if (sqlInsertPodaljsaj.RowsAffected>0) AND (dmSQL1.SQL.FieldByName('STATUS').AsString = 'A') AND
                                                   (Trunc(dmSQL1.SQL.FieldByName('DAT_KON').AsDateTime) <= DatumObracuna) then
          dmsql.exec('UPDATE PREMESTITEV SET STATUS = '+#39+'N'+#39+
                     ' WHERE PREMESTITEV_ID='+IntToStr(dmSQL1.SQL.FieldByName('PREMESTITEV_ID').AsInteger)+
                       ' AND PRIJAVA_ID='+IntToStr(TekocaPrijava),'DBRECEPC');

{   !!!!!!!!!  ko je podaljšanje do danes (obraèun ni bil sprožen) ni statusa A --> poišèi zadnji zapisa in update STATUS='A'
}


{
        if dmSQL1.SQL.FieldByName('RACUN_ID_PLACILO').AsInteger <> 0 AND PlacanVnaprej then begin
          dmsql.exec('UPDATE PREMESTITEV SET RACUN_ID_PLACILO, RACUN_ZAP_PLACILO, DAT_PLACILO
                     ' WHERE PREMESTITEV_ID='+IntToStr(dmSQL1.SQL.FieldByName('PREMESTITEV_ID').AsInteger)+
                       ' AND PRIJAVA_ID='+IntToStr(TekocaPrijava),'DBRECEPC');

}

      end;
    end;

    function RazlicneCene : boolean;
    begin
      Result := false;

      sqlCene_stor.Close;
      sqlCene_stor.paramByName('PogId').AsInteger:=dmSQL1.SQL.FieldByName('POGODBA_ID').AsInteger;
      sqlCene_stor.paramByName('ObrId').AsInteger:=Tekociobrat;
      sqlCene_stor.ParamByName('VS').AsInteger := dmSQL1.SQL.FieldByName('VRSTA_STORITVE').AsInteger;
      sqlCene_stor.ParamByName('Sid').AsInteger := dmSQL1.SQL.FieldByName('STORITEV_ID').AsInteger;
      sqlCene_stor.ParamByName('ValId').AsInteger := TekocaValuta;
      sqlCene_stor.paramByName('D_od').AsDateTime:=dmSQL1.SQL.FieldByName('DAT_ZAC').AsDateTime;
      sqlCene_stor.paramByName('D_do').AsDateTime:=TekociOdhod;
      sqlCene_stor.Open;

      Result := sqlCene_stor.RowsAffected > 1;

    end;

    procedure Update_TrajajoceStorititve;
    var
      prvi : boolean;
      Aktivna : string;
      CD1, CD2 : TDateTime;
    begin
      if DatDo_1 < TekociOdhod then begin    { podaljsanje bivanja }
        dmSQL1:=TdmSql.Create(nil);
        dmSQL1.query(KonvertSQL.Prevedi_SQL(
                    'select PRIJAVA_ID, PREMESTITEV_ID, STATUS, DAT_ZAC, DAT_KON, VRSTA_STORITVE, STORITEV_ID, CENIK_AI, CENA_SIT, POGODBA_ID, '+
                           'NAC_OBR_STORITEV, OSEBA_ID, OBROKI, KUHINJA_ID, KUHINJA_ID_K, KUHINJA_ID_V, '+
                           'RACUN_ID_PLACILO, RACUN_ZAP_PLACILO '+
                     ' from PREMESTITEV '+
                    ' where PRIJAVA_ID='+IntToStr(TekocaPrijava)+
                      ' and (VRSTA_STORITVE = ' + IntToStr(Dodatne) +
                        ' or VRSTA_STORITVE = ' + IntToStr(Zdr_stor) +
                        ' or VRSTA_STORITVE = ' + IntToStr(Paketi) + ')' +
                       ' and NVL(OBLIKA_STORITVE,0) = 1 ' +
                       ' and STATUS='+#39+'A'+#39),'DBRECEPC');
        while not dmSQL1.SQL.EOF do begin

          if RazlicneCene then begin

            sqlCene_stor.First;
            prvi := true;
            while not sqlCene_stor.Eof do begin

              if prvi then begin
                dmsql.exec(KonvertSQL.Prevedi_SQL(
                           'UPDATE PREMESTITEV SET STATUS=''N'', DAT_KON='+FormatSQLDate(sqlCene_storD_DO.AsDateTime)+
                           ' WHERE PRIJAVA_ID='+IntToStr(TekocaPrijava)+
                             ' AND PREMESTITEV_ID='+IntToStr(dmSQL1.SQL.FieldByName('PREMESTITEV_ID').AsInteger)),'DBRECEPC');
                prvi := false;
              end
              else begin

                CD1 := sqlCene_storD_OD.AsDateTime;

                if sqlCene_storD_DO.AsDateTime > TekociOdhod then
                  CD2 := TekociOdhod
                else
                  CD2 := sqlCene_storD_DO.AsDateTime;

                if (CD2<TekociOdhod) then
                  Aktivna := 'N'
                else
                  Aktivna := 'A';

                TekocaPremestitev:=SteviloPremestitev(TekocaPrijava);
                DmPremestitve.ZapisiVPremestitve(0,0,0,0,0,sqlCene_storPOGODBA_ID.AsInteger,
                                               sqlCene_storVRSTA_STORITVE.AsInteger,sqlCene_storSTORITEV_ID.AsInteger,sqlCene_storCENIK_AI.AsInteger,
                                               sqlCene_storCENA.AsFloat,0,0,
                                               Aktivna,CD1,CD2,
                                               dmSQL1.SQL.FieldByName('NAC_OBR_STORITEV').AsInteger,1,0,0,0,0,TekocaValuta,
                                               dmSQL1.SQL.FieldByName('OBROKI').AsString,'D', 0,dmSQL1.SQL.FieldByName('OSEBA_ID').AsInteger,0,0,0,
                                               dmSQL1.SQL.FieldByName('KUHINJA_ID').AsInteger,
                                               dmSQL1.SQL.FieldByName('KUHINJA_ID_K').AsInteger, dmSQL1.SQL.FieldByName('KUHINJA_ID_V').AsInteger, '');
              end;

              sqlCene_stor.Next;
            end;

          end
          else
            dmsql.exec(KonvertSQL.Prevedi_SQL(
                       'UPDATE PREMESTITEV SET DAT_KON='+FormatSQLDate(TekociOdhod)+
                       ' WHERE PRIJAVA_ID='+IntToStr(TekocaPrijava)+
                         ' AND PREMESTITEV_ID='+IntToStr(dmSQL1.SQL.FieldByName('PREMESTITEV_ID').AsInteger)),'DBRECEPC');

          dmSQL1.SQL.Next;
        end;

        dmSQL1.Free;
        dmSQL1:=Nil;

      end
      else if DatDo_1 > TekociOdhod then begin     { krajsanje bivanja }
        dmsql.exec(KonvertSQL.Prevedi_SQL(
                   'UPDATE PREMESTITEV SET DAT_KON='+FormatSQLDate(TekociOdhod)+
                   ' WHERE PRIJAVA_ID='+IntToStr(TekocaPrijava)+
                   ' AND (VRSTA_STORITVE = ' + IntToStr(Dodatne) +
                     ' OR VRSTA_STORITVE = ' + IntToStr(Zdr_stor) +
                     ' OR VRSTA_STORITVE = ' + IntToStr(Paketi) + ')' +
                   ' and NVL(OBLIKA_STORITVE,0) = 1 ' +
                   ' AND STATUS='+#39+'A'+#39),'DBRECEPC');
      end;
    end;


  begin
    if DatDo_1 < TekociOdhod then begin    { podaljsanje bivanja }

      dmSQL1:=TdmSql.Create(nil);
      Params[0] := Prijava;
      Params[1] := DatDo_1;
      dmSQL1.QueryPrm('SELECT * FROM PREMESTITEV WHERE PREMESTITEV.PRIJAVA_ID=:P_id '+
                      ' AND PREMESTITEV.VRSTA_STORITVE BETWEEN 3 AND 4 '+
                      ' AND PREMESTITEV.STATUS <> '+#39+'N'+#39+
                      ' AND PREMESTITEV.DAT_KON=:Dat','DBRECEPC', Params);


      while not dmSQL1.SQL.EOF do begin

        ZacetniDatumPaketa := PodajZacetniDatumPaketa(dmSQL1.SQL.FieldByName('VRSTA_STORITVE').AsInteger,
                                                      dmsql1.sql.fieldbyname('STORITEV_ID').AsInteger);

        if DnevneCene_prm AND (dmSQL1.SQL.FieldByName('VRSTA_STORITVE').AsInteger in [3,4]) then
          PodaljsajBivanje

        else begin
          if dmSQL1.SQL.FieldByName('RACUN_ID_PLACILO').AsInteger <> 0 then begin
            Prem_id:=SteviloPremestitev(TekocaPrijava)+1;

            if (dmSQL1.SQL.FieldByName('STATUS').AsString = 'B') then
              Status := 'B'
  //
            else if (Trunc(dmSQL1.SQL.FieldByName('DAT_KON').AsDateTime) > DatumObracuna) then
              Status := 'B'
  //
            else begin
              Status := 'A';
              dmsql.exec('UPDATE PREMESTITEV SET STATUS = '+#39+'N'+#39+
                         ' WHERE PREMESTITEV_ID='+IntToStr(dmSQL1.SQL.FieldByName('PREMESTITEV_ID').AsInteger)+
                           ' AND PRIJAVA_ID='+IntToStr(TekocaPrijava),'DBRECEPC');
            end;

            dmsql.exec('INSERT INTO PREMESTITEV '+
                       '( PRIJAVA_ID, PREMESTITEV_ID, OBRAT_ID, VRSTA_PROSTORA, TIP_PROSTOR_ID, '+
                       '  PROSTOR_ID, STATUS, DAT_ZAC, DAT_KON, VRSTA_STORITVE, STORITEV_ID, CENIK_AI, CENA_SIT, CENA_VLT, '+
                       '  JEZIKOVNA_SKUPINA, VALUTA_ID, POPUST_ID, POPUST_ODS, AG_POPUST_ID, AG_POPUST_ODS, DAT_PLACILO, '+
                       '  PRIJAVLJEN, KOLICINA, IZPIS_DANE, NAC_OBR_STORITEV, RACUN_ID_PLACILO, RACUN_ZAP_PLACILO, POGODBA_ID, '+
                       '  OSEBA_ID, OBLIKA_STORITVE, OBROKI, RECEPTOR_ID ) '+
                       '( select PRIJAVA_ID, '+IntToStr(Prem_id)+', OBRAT_ID, VRSTA_PROSTORA, TIP_PROSTOR_ID, '+
                       '  PROSTOR_ID, '+#39+Status+#39+', '+FormatSQLDate(dmSQL1.SQL.FieldByName('DAT_KON').AsDateTime)+', '+FormatSQLDate(TekociOdhod)+', VRSTA_STORITVE, STORITEV_ID, CENIK_AI, CENA_SIT, CENA_VLT, '+
                       '  JEZIKOVNA_SKUPINA, VALUTA_ID, POPUST_ID, POPUST_ODS, AG_POPUST_ID, AG_POPUST_ODS, null, '+
                       '  PRIJAVLJEN, KOLICINA, IZPIS_DANE, NAC_OBR_STORITEV, null, null, POGODBA_ID, '+
                       '  OSEBA_ID, OBLIKA_STORITVE, OBROKI, '+IntToStr(Tekocaoseba) +
                       ' from PREMESTITEV '+
                       ' WHERE PREMESTITEV_ID='+IntToStr(dmSQL1.SQL.FieldByName('PREMESTITEV_ID').AsInteger)+
                         ' AND PRIJAVA_ID='+IntToStr(TekocaPrijava) +')','DBRECEPC');

          end
          else
            dmsql.exec('UPDATE PREMESTITEV SET DAT_KON = '+FormatSQLDate(TekociOdhod)+
                       ' WHERE PREMESTITEV_ID='+IntToStr(dmSQL1.SQL.FieldByName('PREMESTITEV_ID').AsInteger)+
                         ' AND PRIJAVA_ID='+IntToStr(TekocaPrijava),'DBRECEPC');
        end;


        if (dmSQL1.SQL.FieldByName('VRSTA_STORITVE').AsInteger = 3) then begin
//          if (not DnevneCene_prm)  then
//          ZapisiDodatneStoritve(dmsql1.sql.fieldbyname('STORITEV_ID').AsInteger,
//                                dmsql1.sql.fieldbyname('CENIK_AI').AsInteger,
//                                dmsql1.sql.fieldbyname('POGODBA_ID').AsInteger,
//                                dmsql1.sql.fieldbyname('VALUTA_ID').AsInteger,
//                                dmsql1.sql.fieldbyname('POPUST_ID').AsInteger,
//                                dmsql1.sql.fieldbyname('POPUST_ODS').AsFloat,
//                                dmsql1.sql.fieldbyname('AG_POPUST_ODS').AsFloat,
//                                DatDo_1,TekociOdhod);

          if (Prijavljen='D') AND (VrstaProstor=0) then
            Invert_Zasedi_ST ( TekociObrat,0,dmSQL1.SQL.FieldByName('TIP_PROSTOR_ID').AsInteger,
                                             dmSQL1.SQL.FieldByName('PROSTOR_ID').AsInteger,
                                             DatDo_1,TekociOdhod,1,1,SifraSpola);
        end;

        dmSQL1.SQL.Next;
      end;

      dmSQL1.Free;
      dmSQL1:=Nil;

    end
    else if DatDo_1 > TekociOdhod then begin     { krajsanje bivanja }

      if DatOd_1 >= TekociOdhod then // Omejitev za primer DatOd = DatDo - krajšanje na isti datum odhoda kot je prihod
        Exit;


      dmSQL1:=TdmSql.Create(nil);
      Params[0] := Prijava;
      Params[1] := TekociOdhod;
      dmSQL1.QueryPrm('SELECT * FROM PREMESTITEV WHERE PREMESTITEV.PRIJAVA_ID=:P_id '+
                      ' AND PREMESTITEV.VRSTA_STORITVE BETWEEN 3 AND 4 '+
            //          ' AND PREMESTITEV.STATUS <> '+#39+'N'+#39+
                      ' AND PREMESTITEV.DAT_KON>=:Dat'+
                      ' order by STATUS,VRSTA_STORITVE','DBRECEPC', Params);

      while not dmSQL1.SQL.EOF do begin
        if (dmSQL1.SQL.FieldByName('STATUS').AsString = 'A') AND (dmSQL1.SQL.FieldByName('VRSTA_STORITVE').AsInteger = 3) then begin
          A_obrat := dmSQL1.SQL.FieldByName('OBRAT_ID').AsInteger;
          A_tipP  := dmSQL1.SQL.FieldByName('TIP_PROSTOR_ID').AsInteger;
          A_soba  := dmSQL1.SQL.FieldByName('PROSTOR_ID').AsInteger;
        end;

        if (Trunc(dmSQL1.SQL.FieldByName('DAT_ZAC').AsDateTime) < TekociOdhod)
//          OR  ((Trunc(dmSQL1.SQL.FieldByName('DAT_ZAC').AsDateTime) = TekociOdhod) AND
//               (dmSQL1.SQL.FieldByName('STATUS').AsString = 'A'))
               then begin

          if (Trunc(dmSQL1.SQL.FieldByName('DAT_ZAC').AsDateTime) <= DatumObracuna) then
            Status := 'A'
          else
            Status := 'B';

          if (Status='A') AND (dmSQL1.SQL.FieldByName('STATUS').AsString <> 'A') AND
             ( (A_obrat <> dmSQL1.SQL.FieldByName('OBRAT_ID').AsInteger) OR
               (A_tipP  <> dmSQL1.SQL.FieldByName('TIP_PROSTOR_ID').AsInteger) OR
               (A_soba  <> dmSQL1.SQL.FieldByName('PROSTOR_ID').AsInteger) ) then
            dmsql.exec('UPDATE PREMESTITEV SET OBRAT_ID = '+IntToStr(A_obrat)+
                                            ', TIP_PROSTOR_ID = '+IntToStr(A_tipP)+
                                            ', PROSTOR_ID = '+IntToStr(A_soba)+
                                            ', DAT_KON = '+FormatSQLDate(TekociOdhod)+
                                            ', STATUS = '+#39+Status+#39+
                                            ', OSEBA_ID = '+IntToStr(A_obrat)+
                       ' WHERE PREMESTITEV_ID='+IntToStr(dmSQL1.SQL.FieldByName('PREMESTITEV_ID').AsInteger)+
                         ' AND PRIJAVA_ID='+IntToStr(TekocaPrijava),'DBRECEPC')
          else
            dmsql.exec('UPDATE PREMESTITEV SET DAT_KON = '+FormatSQLDate(TekociOdhod)+
                                            ', STATUS = '+#39+Status+#39+
                       ' WHERE PREMESTITEV_ID='+IntToStr(dmSQL1.SQL.FieldByName('PREMESTITEV_ID').AsInteger)+
                         ' AND PRIJAVA_ID='+IntToStr(TekocaPrijava),'DBRECEPC');

          if dmSQL1.SQL.FieldByName('VRSTA_STORITVE').AsInteger = 3 then begin
            BrisiDodatneStoritve(TekocaPrijava,dmSQL1.SQL.FieldByName('CENIK_AI').AsInteger,TekociOdhod+1);

            if (Prijavljen='D') AND (VrstaProstor=0) then
              Invert_Zasedi_ST ( TekociObrat,0,dmSQL1.SQL.FieldByName('TIP_PROSTOR_ID').AsInteger,
                                               dmSQL1.SQL.FieldByName('PROSTOR_ID').AsInteger,
                                               TekociOdhod,
                                               dmSQL1.SQL.FieldByName('DAT_KON').AsDateTime, 0,1,PrvaSifraSpola);
          end;

        end
        else begin
          dmsql.exec('DELETE FROM PREMESTITEV '+
                     ' WHERE PREMESTITEV_ID='+IntToStr(dmSQL1.SQL.FieldByName('PREMESTITEV_ID').AsInteger)+
                       ' AND PRIJAVA_ID='+IntToStr(TekocaPrijava),'DBRECEPC');

          if dmSQL1.SQL.FieldByName('VRSTA_STORITVE').AsInteger = 3 then begin
            BrisiDodatneStoritve(TekocaPrijava,dmSQL1.SQL.FieldByName('CENIK_AI').AsInteger,
                                               Trunc(dmSQL1.SQL.FieldByName('DAT_ZAC').AsDateTime)+1);

            if (Prijavljen='D') AND (VrstaProstor=0) then
              Invert_Zasedi_ST ( TekociObrat,0,dmSQL1.SQL.FieldByName('TIP_PROSTOR_ID').AsInteger,
                                               dmSQL1.SQL.FieldByName('PROSTOR_ID').AsInteger,
                                               dmSQL1.SQL.FieldByName('DAT_ZAC').AsDateTime,
                                               dmSQL1.SQL.FieldByName('DAT_KON').AsDateTime, 0,1,PrvaSifraSpola);
          end;
        end;

        dmSQL1.SQL.Next;
      end;

      dmSQL1.Free;
      dmSQL1:=Nil;

    end;


    dmsql.exec('UPDATE PRIJAVA SET DAT_ODH = '+FormatSQLDate(TekociOdhod)+
                                 ',DATUM_SPREMEMBE = '+FormatSQLDateTime(Now)+
                                 ',DATUM_ODHODA = '+FormatSQLDateTime(TekociOdhod+StrToTime('11:00:00'))+
               ' WHERE PRIJAVA_ID='+IntToStr(TekocaPrijava),'DBRECEPC');


    Update_TrajajoceStorititve;
//    dmsql.exec(KonvertSQL.Prevedi_SQL(
//               'UPDATE PREMESTITEV SET DAT_KON='+FormatSQLDate(TekociOdhod)+
//               ' WHERE PRIJAVA_ID='+IntToStr(TekocaPrijava)+
//               ' AND (VRSTA_STORITVE = ' + IntToStr(Dodatne) +
//                 ' OR VRSTA_STORITVE = ' + IntToStr(Zdr_stor) +
//                 ' OR VRSTA_STORITVE = ' + IntToStr(Paketi) + ')' +
//               ' and NVL(OBLIKA_STORITVE,0) = 1 ' +
//               ' AND STATUS='+#39+'A'+#39),'DBRECEPC');

//    PreveriInObdelajPakete;

  end;

  procedure SpremeniFiks;
  begin
    dmsql.exec('UPDATE PRIJAVA SET FIKSNA_CENA= '+#39+Fiks+#39+
               ' WHERE PRIJAVA_ID='+IntToStr(TekocaPrijava),'DBRECEPC');
  end;

  procedure SpremeniZaseda;
  begin
    dmsql.exec('UPDATE PRIJAVA SET ALI_ZASEDA_LEZ= '+#39+Zaseda+#39+
               ' WHERE PRIJAVA_ID='+IntToStr(TekocaPrijava),'DBRECEPC');

    if (Soba_1 = Soba) AND (Prijavljen='D') AND (VrstaProstor=0) then begin
      Invert_Zasedi_ST ( TekociObrat,0, TipId,Soba, TekociPrihod,TekociOdhod,0,1,PrvaSifraSpola);
      Invert_Zasedi_ST ( TekociObrat,0, TipId,Soba, TekociPrihod,TekociOdhod,1,1,SifraSpola);
    end;
  end;

  procedure Spremeni_Zac_storitev;
  begin
    dmsql.exec('UPDATE PRIJAVA SET TIP_OBROK_P = '+#39+CrkeStoritve[cbPrvaStoritev.ItemIndex+1]+#39+
               ' WHERE PRIJAVA_ID='+IntToStr(TekocaPrijava),'DBRECEPC');
  end;

  procedure Spremeni_Kon_storitev;
  begin
    dmsql.exec('UPDATE PRIJAVA SET TIP_OBROK_O = '+#39+CrkeStoritve[cbZadnjaStoritev.ItemIndex+1]+#39+
               ' WHERE PRIJAVA_ID='+IntToStr(TekocaPrijava),'DBRECEPC');
  end;


  function NacinObracunaStoritve(TG_ID : LongInt) : LongInt;
  begin
    Result := 0;
    dmSQL.Query('select TIP_GOST.NAC_OBR_STORITEV from TIP_GOST'+
                ' where TIP_GOST.TIP_GOST_ID = '+IntToStr(TG_ID), 'DBRECEPC');

    if (not dmSQL.Prazno) then
      Result := dmSQL.SQL.FieldByName('NAC_OBR_STORITEV').AsInteger;
  end;


  procedure PrenesiChipKarticoGostu(Vpisi : boolean; ID, Sifra : integer);
  var
    Cenik_ai, ObracStor, Valuta : LongInt;
    Cena : Double;
    Tekst : string;
  begin
    if PisiVingCard_prm OR PisiMetra_prm OR PisiVCVision_prm OR PisiSALTO_prm OR PisiRFID_prm OR PisiInhova_prm OR PisiDataPan_prm OR PisiProTrade_prm OR PisiOrbitaLock_prm OR
       PisiOnity_prm OR PisiGantner_prm OR PisiKonica_prm then begin

      if not Vpisi then begin
        if ID = 1 then begin
          if Prevedi_prm then
            Tekst := 'Potvrdi upis dodatne usluge "Chip kartica" gostu!'
          else
            Tekst := 'Potrdi vpis dodatne storitve "Chip kartica" gostu?';
        end
        else begin
          if Prevedi_prm then
            Tekst := 'Potvrdi upis dodatne usluge "Chip kartica 2" gostu!'
          else
            Tekst := 'Potrdi vpis dodatne storitve "Chip kartica 2" gostu?';
        end;

        Vpisi := MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrYes;
      end;

      if not Vpisi then Exit;

      Valuta := VodilnaValuta_prm;
      Cena := CenaStoritveNaDan(IND_CENIK,TekociObrat,Dodatne,Sifra,Valuta,DatumCenika, Cenik_ai);

      ObracStor := NacinObracunaStoritve(TipG_ID);

      TekocaPremestitev:=SteviloPremestitev(TekocaPrijava);
      DmPremestitve.ZapisiVPremestitve(-1,0,0,0,0,IND_CENIK,
                                       Dodatne, Sifra, Cenik_ai,
                                       Cena, 1,0,'N',
                                       Now,Now,ObracStor,
                                       0,0,0,0,0,Valuta,'',Prijavljen, 0,TekociObrat,0,0,0, 0,0,0);
    end;
  end;

  procedure SpremeniPodatkeRampe;
  begin
    dmsql.Query('select * from RAMPE '+
                ' where PRIJAVA_ID = '+IntToStr(TekocaPrijava), 'dbRecepc');
    if (not dmSQL.Prazno) then begin

      dlgPalisada.Rampa_Novi := false;
      dlgPalisada.RampaAi := dmSQL.SQL.FieldByName('RAMPE_AI').AsInteger;
      dlgPalisada.ObratId := TekociObrat;
      dlgPalisada.RezervacijaId := 0;
      dlgPalisada.RacunId := 0;
      dlgPalisada.PrijavaId := TekocaPrijava;
      dlgPalisada.daturaod := dmSQL.SQL.FieldByName('DATUMURA_OD').AsDateTime;
      dlgPalisada.daturado := TekociOdhod;
      dlgPalisada.RegTablice := dmSQL.SQL.FieldByName('REGTABLICE').AsString;
      dlgPalisada.StoritevId := dmSQL.SQL.FieldByName('STORITEV_ID').AsInteger;
      dlgPalisada.TipProstorId := TipProstoraSobe(TekociObrat,S2);
      dlgPalisada.ProstorId := S2;

      dlgPalisada.SpremeniRampe;
    end;

  end;

var
  K1, K2 : boolean;
begin    {ZapisiSprememboPrijavi}
  TekocaPrijava := Prijava;
  Kronolog_OK := false;

{  dmSQL.Query('select PRIJAVA.GOST_ID, GOST.NAZIV, PRIJAVA.SKUPINA_ID, PRIJAVA.TIP_GOST_ID, '+
                     'PRIJAVA.ALI_ZASEDA_LEZ, GOST.SPOL '+
               ' from GOST,PRIJAVA '+
              ' where PRIJAVA.GOST_ID=GOST.GOST_ID '+
                ' and PRIJAVA.PRIJAVA_ID='+IntToStr(TekocaPrijava)+
                ' and PRIJAVA.OBRAT_ID='+IntToStr(TekociObrat), 'dbRecepc');}

  dmSQL.Query('select PRIJAVA.GOST_ID, GOST.NAZIV, PRIJAVA.SKUPINA_ID, PRIJAVA.TIP_GOST_ID, '+
                     'PRIJAVA.ALI_ZASEDA_LEZ, GOST.SPOL, PREMESTITEV.PROSTOR_ID, PRIJAVA.PLACILO_ID, PRIJAVA.FIKSNA_CENA, '+
                     'PRIJAVA.TIP_OBROK_P, PRIJAVA.TIP_OBROK_O '+
               ' from GOST,PRIJAVA, PREMESTITEV '+
              ' where PRIJAVA.GOST_ID=GOST.GOST_ID '+
                ' and PRIJAVA.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID '+
                ' and PREMESTITEV.VRSTA_STORITVE = 3 '+
                ' and PREMESTITEV.STATUS = '+#39+'A'+#39+
                ' and PRIJAVA.PRIJAVA_ID='+IntToStr(TekocaPrijava)+
                ' and PRIJAVA.OBRAT_ID='+IntToStr(TekociObrat), 'dbRecepc');

  if not dmSQL.Prazno then begin
    GostID := dmSQL.SQL.FieldByName('GOST_ID').Value;
    GostIme := dmSQL.SQL.FieldByName('NAZIV').AsString;
    SkupID := dmSQL.SQL.FieldByName('SKUPINA_ID').AsInteger;
    TipG_ID := dmSQL.SQL.FieldByName('TIP_GOST_ID').AsInteger;
    Garanc  := dmSQL.SQL.FieldByName('PLACILO_ID').AsInteger;
    Zaseda_1 := dmSQL.SQL.FieldByName('ALI_ZASEDA_LEZ').AsString;
    Stor_P_1 := dmsql.sql.fieldbyname('TIP_OBROK_P').AsString;
    Stor_O_1 := dmsql.sql.fieldbyname('TIP_OBROK_O').AsString;
    SpolGosta := dmSQL.SQL.FieldByName('SPOL').AsString;
    S_gosta := dmSQL.SQL.FieldByName('PROSTOR_ID').AsInteger;
    FiksCena := dmSQL.SQL.FieldByName('FIKSNA_CENA').AsString;
  end
  else begin
    GostID := frmPodatkiSobe.sqlGostiGOST.Value;
    GostIme := frmPodatkiSobe.sqlGostiIMEGOSTA.AsString;
    SkupID := frmPodatkiSobe.sqlGostiGOST.AsInteger;
    TipG_ID := frmPodatkiSobe.sqlGostiTIP_GOST_ID.AsInteger;
    Garanc  := 1;
    Zaseda_1 := 'N';
    SpolGosta := 'M';
    S_gosta := 0;
    FiksCena := 'N'
  end;


  if ComboBox1.ItemIndex = 1 then
    Zaseda := 'D'
  else
    Zaseda := 'N';

  if ComboBox2.ItemIndex = 1 then
    Fiks := 'D'
  else
    Fiks := 'N';

  ZakleniPTT := false;


//  if (StoritevId_1 = StoritevId) AND (StoritevAi_1 = StoritevAi) AND (SifraPogodbe_1 = SifraPogodbe) AND
//     ((VrstaStor=3) AND (Postrezba_1 = dmPremestitve.ObrokiOdIndeksa(cbObroki.ItemIndex)) OR (VrstaStor=4)) AND
//     (ValutaId_1 = ValutaId) AND (PopustId_1 = PopustId) AND (PopustOds_1 = PopustOds)
//     AND (DatOd_1 <> TekociPrihod) then begin   { storitev se ni spremenila, spremeni se datum selitve - sprememba nazaj na trenutno aktivno storitev ali trenutno sobo}
//    StoritevId_1 := 0;   { zaèasna postavitev; na formi po datumu selitve poišèi ustrezno in veljavno storitev; jeOK}
//  end;


//kontrola samo krajšanje odhoda


  if DatDo_1 <> TekociOdhod then
    SpremeniOdhod;


  if (StoritevId_1 <> StoritevId) OR (StoritevAi_1 <> StoritevAi) OR (SifraPogodbe_1 <> SifraPogodbe) OR
     ((VrstaStor=3) AND (Postrezba_1 <> dmPremestitve.ObrokiOdIndeksa(cbObroki.ItemIndex))) OR
     ((VrstaStor=3) AND ( (Curr_SM_Z_1 <> Curr_SM_Z) OR (Curr_SM_K_1 <> Curr_SM_K) OR (Curr_SM_V_1 <> Curr_SM_V) )) OR
     (ValutaId_1 <> ValutaId) OR (PopustId_1 <> PopustId) OR (PopustOds_1 <> PopustOds) OR (ABS(AgPopustOds_1-AgPopustOds)>0.0001){(AgPopustOds_1 <> AgPopustOds)} OR
     (Soba_1 <> Soba) then
    SpremeniSoboInStoritev;

  if (Zaseda_1 <> Zaseda) then
    SpremeniZaseda;

  if Stor_P_1 <> CrkeStoritve[cbPrvaStoritev.ItemIndex+1] then
    Spremeni_Zac_storitev;

  if Stor_O_1 <> CrkeStoritve[cbZadnjaStoritev.ItemIndex+1] then
    Spremeni_Kon_storitev;


//  if DatDo_1 <> TekociOdhod then
//    SpremeniOdhod;

  if Fiks_1 <> Fiks then
    SpremeniFiks;




  if (Soba_1<>Soba) OR (S_gosta=0) then begin
    S1 := Soba_1;
    S2 := Soba;
  end
  else begin
    S1 := S_gosta;
    S2 := S_gosta;
  end;


  if (S1 <> S2) OR (DatOd_1 <> TekociPrihod) OR (DatDo_1 <> TekociOdhod) OR
     ( (VrstaStor=3) AND (Prijavljen='D') AND
       ((StoritevId_1 <> StoritevId) OR (Postrezba_1 <> dmPremestitve.ObrokiOdIndeksa(cbObroki.ItemIndex)))
      ) then
    try
      if VrstaProstor=0 then
        PostaviPorociloZaKuhinjo(S1, S2);
    except
    end;



  if (TekociPrihod=DatumObracuna) AND (VrstaStor=bivanje) AND (Prijavljen='D') then begin
    if SpremeniGostaKartPrijOK(TekociObrat,TekocaPrijava,
                               GostID, SkupID,
                               S1, S2, StoritevAi,
                               GostIme,Storitev.Text,
                               DatOd_1,TekociOdhod,
                               TipG_ID,Garanc, K1, K2) then begin
      if SifChipKart_prm<>0 then
        PrenesiChipKarticoGostu(false, 1, SifChipKart_prm);
      if K2 AND (SifChipKart2_prm<>0) then
        PrenesiChipKarticoGostu(false, 2, SifChipKart2_prm);
    end;

    if Facility {AND ((S1<>S2) OR (DatDo_1 <> TekociOdhod))} then
      dmCheckPTT.ZapisiFacility(1, TekocaPrijava,0, S2,S2);
  end;

  if Rampe_prm AND (VrstaStor=bivanje) AND (Prijavljen='D') then begin
    if (DatDo_1 > TekociOdhod) OR      { krajsanje bivanja }
       (DatDo_1 < TekociOdhod) then      { podaljsanje bivanja }
      SpremeniPodatkeRampe;

  end;

  if TiskajAkcija_prm AND (VrstaStor=bivanje) AND (Prijavljen='D') then begin
    if DatDo_1 > TekociOdhod then      { krajsanje bivanja }
      dmPremestitve.ObdelajAkcija_kuponi(2, TekocaPrijava, TekociPrihod, TekociOdhod, 0)
    else if DatDo_1 < TekociOdhod then      { podaljsanje bivanja }
      dmPremestitve.ObdelajAkcija_kuponi(3, TekocaPrijava, TekociPrihod, TekociOdhod, 0)

    else if (StoritevAi_1 <> StoritevAi) then                    { sprememba storitve }
      dmPremestitve.ObdelajAkcija_kuponi(1, TekocaPrijava, TekociPrihod, TekociOdhod, 0)
  end;

  if CenaStor_1 <> CenaStor then begin
//!!!!!!!
  end;


{  kronologija }
  if TekociPrihod < DatumObracuna then
    opis:='VPIS PREMESTITVE NAZAJ  - P:'+IntToStr(TekocaPrijava)+' -'+GostIme//+' -S:'+STORITEV.text+' -Soba:'+IntToStr(S2)
  else if TekociPrihod > DatumObracuna then
    opis:='VPIS PREMESTITVE NAPREJ - P:'+IntToStr(TekocaPrijava)+' -'+GostIme//+' -S:'+STORITEV.text+' -Soba:'+IntToStr(S2)
  else
    opis:='VPIS PREMESTITVE GOSTA  - P:'+IntToStr(TekocaPrijava)+' -'+GostIme;//+' -S:'+STORITEV.text+' -Soba:'+IntToStr(S2);

  if (S1 <> S2) then
    opis := opis + ' -Soba:'+IntToStr(S1)+'->'+IntToStr(S2);

  if (DatDo_1 <> TekociOdhod) then
    opis := opis + ' -Odhod:'+FormatDateTime('dd.mm.yyyy',Int(DatDo_1))+'->'+FormatDateTime('dd.mm.yyyy',Int(TekociOdhod));

  if (StoritevId_1 <> StoritevId) then
    opis := opis + ' -Stor:'+IntToStr(StoritevId_1)+'->'+IntToStr(StoritevId);

  if (PopustId_1 <> PopustId_2) or (PopustOds_1 <> PopustOds_2) then
    opis := opis + ' -Pop:'+IntToStr(PopustId_1)+'/'+FormatFloat('##,###,##0.00',PopustOds_1)+
                       '->'+IntToStr(PopustId)+'/'+FormatFloat('##,###,##0.00',PopustOds);

  if (CenaStor_1 <> CenaStor_2) or (AgPopustOds_1 <> AgPopustOds_2) then
    opis := opis + ' -Cena:'+FormatFloat('##,###,##0.00',{CenaBivAllPopusti}(CenaStor_1))+'->'+FormatFloat('##,###,##0.00',CenaBivAllPopusti(CenaStor));

  Opis := Opis + RTrim(' '+edtOpomba.Text);

  if not Kronolog_OK then
    dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,now,Opis);

  if (VrstaStor=bivanje) AND (Prijavljen='D') then begin
    if ZakleniPTT then
      dmCheckPTT.ZakleniTelefon(S1,TekociObrat,TekocaPrijava, true)
    else if PyTV_ChOutVsiGosti_prm then
      dmCheckPTT.ZakleniTelefon(S1,TekociObrat,TekocaPrijava, false);

    if S1<>S2 then
      dmCheckPTT.SprostiTelefon(S2,TekociObrat,TekocaPrijava);

    if S1<>S2 then
      dmCheckPTT.SpremeniBujenje(S1,S2,TekociObrat,TekocaPrijava);

  end;


{$IFDEF HIT_GOST}
  if HIT_GOST_prm then
    try
      if DatDo_1 > TekociOdhod then      { krajsanje bivanja }
        Sprejemna_Tabela(2,TekociObrat,
                         AppGlob.UporabniskoIme,
                         GostID, DatOd_1,TekociOdhod);

      if DatDo_1 < TekociOdhod then      { podaljsanje bivanja }
        Sprejemna_Tabela(3,TekociObrat,
                         AppGlob.UporabniskoIme,
                         GostID, DatOd_1,TekociOdhod);

      if (not PisiMetra_prm) AND TiskajNalepko_prm AND (VrstaStor=bivanje) then begin
         {( (DatDo_1 <> TekociOdhod) OR
           (Soba_1 <> Soba) ) then begin}
        if PodatkiGosta(GostID,Naziv,Priimek,Ime,naslov,kraj,rojen,opomba,drz_id,spo,Dokum) then
          Tiskaj_Nalepko(GostID,
                         Stev_OznakaSobe_N(TekociObrat,S2),
                         Priimek,Ime,
                         Storitev.text,
                         DatOd_1, TekociOdhod)
        else
          Tiskaj_Nalepko(GostID,
                         Stev_OznakaSobe_N(TekociObrat,S2),
                         GostIme,'',
                         Storitev.text,
                         DatOd_1, TekociOdhod);
      end;
    except
    end;
{$ENDIF}


  if eTurizem_prm then begin
    if (VrstaStor=bivanje) AND (Prijavljen='D') then
      dmGosti.Obdelaj_eTurizem_podatke(2, TekocaPrijava, GostID, 0)
    else if (VrstaStor=4) AND (StoritevId_1 <> StoritevId) then
      dmGosti.Obdelaj_eTurizem_podatke(4, TekocaPrijava, GostID, TekociPrihod);
  end;



{  if TiskajListke_prm AND (VrstaStor=bivanje) AND
     ( Glob_ListekPremestitev OR
       (DatOd_1 <> TekociPrihod) OR (DatDo_1 <> TekociOdhod) OR
       (StoritevAi_1 <> StoritevAi)
     ) then begin
    try
      if frmListek = nil then begin
        frmListek:=TfrmListek.create(self);
        KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmListek');
        Prevedi_formo(16, frmListek);
      end;

      if trunc(TekociPrihod)<=DatumObracuna then
        frmListek.Tiskaj_Listke(TekocaPrijava, 'A')
      else
        frmListek.Tiskaj_Listke(TekocaPrijava, 'B');
    finally
      frmListek.Free;
      frmListek:=Nil;
    end;
  end;}

//-------------------

{  if (Recepcija_prm='CATEZ') AND (PopustId=0) then
    try
      if PrvaSoba<>ProstorId then
        Obdelaj_SU(PrvaSoba,PrviTipPr,SifraPogodbe,false);

      Obdelaj_SU(ProstorId,TipPr,SifraPogodbe,true);
    except
    end;
}

 { if (Recepcija_prm='KRKA_ZDR') AND SpremembaP_TG then
    frmPrijavaTipi.ZapisiPrijaviTipeGostov(FNovaPrijava);}




 { if KasnejsiPrihod AND (trunc(TekociPrihod)<DatumObracuna) then
    DolociSaldoZaPopravekCene;
 }



 { if (Recepcija_prm='CATEZ') AND (KampStopnica_prm<>0) AND (OsnovaBivanja=0) then begin
    if PrvaSoba<>ProstorId then
      Obdelaj_KampStopnico(PrviTipPr,PrvaSoba, false, TekociPrihod);

    Obdelaj_KampStopnico(TipPr,ProstorId, true, TekociPrihod);
  end;
 }

//-------------------

end;

function TfrmSprememba.PodatkiOK : boolean;

  function TT_ok : boolean;
  var
    Y_g,M_g,D_g,
    Y_d,M_d,D_d : word;
  begin
    Result := true;

    DecodeDate(frmPodatkiSobe.sqlGostiDAT_ROJSTVA.AsDateTime, Y_g,M_g,D_g);
    DecodeDate(Date, Y_d,M_d,D_d);

    dmsql.query('select MINIMALNACENA as LETO_DO from STORITEV '+
                ' where MAX_POPUST=0 and VRSTA_STORITVE=4 and STORITEV_ID='+IntToStr(StoritevId),'DBRECEPC');
    if (not dmsql.Prazno) then
      Result := (Y_g > Y_d - dmsql.sql.fieldbyname('LETO_DO').AsInteger)
                OR
                ((Y_g = Y_d - dmsql.sql.fieldbyname('LETO_DO').AsInteger) AND
                 (M_g > M_d))
                OR
                ((Y_g = Y_d - dmsql.sql.fieldbyname('LETO_DO').AsInteger) AND
                 (M_g = M_d) AND
                 (D_g >= D_d));

  end;

  function StopDolgoBivanje : boolean;
  begin
    Result := false;

    if (TekociOdhod - frmPodatkiSobe.sqlGostiPRIHOD.AsDateTime) > 180 then begin
      dmsql.query('select P.PRIJAVA_ID, S.STORITEV_ID, S.TTOBRACUN '+
                   ' from PREMESTITEV P '+
                        ' inner join STORITEV S on S.VRSTA_STORITVE = P.VRSTA_STORITVE '+
                                             ' and S.STORITEV_ID = P.STORITEV_ID '+
                  ' where P.VRSTA_STORITVE=4 '+
                    ' and P.STATUS=''A'''+
                    ' and P.PRIJAVA_ID='+IntToStr(frmPodatkiSobe.sqlGostiPRIJAVA.asinteger),'DBRECEPC');
      if (not dmsql.Prazno) AND
         (frmPodatkiSobe.sqlGostiPRIJAVA.asinteger = dmsql.sql.fieldbyname('PRIJAVA_ID').AsInteger) AND
         (dmsql.sql.fieldbyname('STORITEV_ID').AsInteger <> 0) AND
         (dmsql.sql.fieldbyname('TTOBRACUN').value = null) then
        Result := false
      else
        Result := true;
    end;
  end;

begin
  Result := true;

  if ObveznaOpombaDS_prm AND
     ((CenaBivAllPopusti(CenaStor) <> CenaStor)  OR (ABS(AgPopustOds_1-AgPopustOds)>0.0001)) AND
     (AgPopustOds <> 100) AND (edtOpomba.Text = '') then begin
    Result := false;
    edtOpomba.SetFocus;
  end;



  if Result and eTurizem_prm AND eTurizemObvezni_prm then begin
    if eTurizemStopDolgoBivanje_prm AND
       (VrstaStor = bivanje) AND (not btnStoritev.Down) AND (DatDo_1 < TekociOdhod) AND StopDolgoBivanje then begin
//       ((TekociOdhod - frmPodatkiSobe.sqlGostiPRIHOD.AsDateTime) > 180) then begin
      Result := false;
      MessageDlg(PrevedenTekst('Gostovo bivanje daljše od 180 dni ni dovoljeno!'),mtError,[mbOk],0);
      edDatumDo.SetFocus;
    end

    else if (VrstaStor = 4) AND (not TT_ok) then begin
      Result := false;
      MessageDlg(PrevedenTekst('Izbrana vrsta turistiène takse ni skladna s podatkom o datumu rojstva gosta!'),mtError,[mbOk],0);
      STORITEV_ID.SetFocus;
    end;
  end;
end;


procedure TfrmSprememba.BtnOKClick(Sender: TObject);
var
  P_save : LongInt;
  Tekst : string;
  OK : boolean;
begin
  if cbSkupina.Checked AND cbSkupina.Enabled then begin
    if Prevedi_prm then
      Tekst := 'Potvrdi upis promene gostima grupe'
    else
      Tekst := 'Potrdi vpis spremembe gostom iz SKUPINE';
  end
  else if cbSoba.Checked  AND cbSoba.Enabled then begin
    if Prevedi_prm then
      Tekst := 'Potvrdi upis promene gostima sobe'
    else
      Tekst := 'Potrdi vpis spremembe gostom v SOBI';
  end
  else begin
    if Prevedi_prm then
      Tekst := 'Potvrdi upis promene odabranemu gostu'
    else
      Tekst := 'Potrdi vpis spremembe izbranemu gostu';
  end;

  if MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0) <> mrYes then begin
    ModalResult := mrNone;
    Exit;
  end;

  if not PodatkiOK then begin
    ModalResult := mrNone;
    Exit;
  end;

  BtnOK.Enabled := false;
  P_save := TekocaPrijava;
  if (Soba_1 <> Soba) AND (TekociPrihod <= DatumObracuna) then
    Selitev_v_sobo := Soba
  else
    Selitev_v_sobo := 0;

  if (Selitev_v_sobo<>0) AND cbSoba.Enabled AND (not cbSoba.Checked) then
    Selitev_v_sobo := 0;


  CenaStor_2 := CenaStor;
  PopustId_2 := PopustId;
  PopustOds_2 := PopustOds;
  AgPopustOds_2 := AgPopustOds;


  if (Soba_1=Soba) AND cbSkupina.Enabled AND cbSkupina.Checked then begin
    sqlPrijave_v_skupini.First;
    while not sqlPrijave_v_skupini.EOF do begin

      OK := (DatDo_1 <> TekociOdhod) OR
            ((DatDo_1 = TekociOdhod) AND (sqlPrijave_v_skupiniSTORITEV_ID.AsInteger = StoritevId_A{StoritevId_1}));

      if OK then begin
        TekocaPrijava := sqlPrijave_v_skupiniPRIJAVA_ID.AsInteger;
        DatOd_1 := Trunc(sqlPrijave_v_skupiniDAT_PRI.AsDateTime);
        DatDo_1 := sqlPrijave_v_skupiniDAT_ODH.AsDateTime;

        ZapisiSprememboPrijavi(TekocaPrijava);
      end;

      sqlPrijave_v_skupini.Next;
    end;
  end

  else if cbSoba.Enabled AND cbSoba.Checked then begin
    sqlPrijave_v_sobi.First;
    while not sqlPrijave_v_sobi.EOF do begin

      TekocaPrijava := sqlPrijave_v_sobiPRIJAVA_ID.AsInteger;
      DatOd_1 := Trunc(sqlPrijave_v_sobiDAT_PRI.AsDateTime);
      DatDo_1 := sqlPrijave_v_sobiDAT_ODH.AsDateTime;

      ZapisiSprememboPrijavi(TekocaPrijava);

      sqlPrijave_v_sobi.Next;
    end;

  end

  else begin
    if sqlPrijave_v_sobi.Active then begin
      sqlPrijave_v_sobi.Locate('PRIJAVA_ID',TekocaPrijava,[]);
      DatOd_1 := Trunc(sqlPrijave_v_sobiDAT_PRI.AsDateTime);
      DatDo_1 := sqlPrijave_v_sobiDAT_ODH.AsDateTime;
    end;
    ZapisiSprememboPrijavi(TekocaPrijava);
  end;

  TekocaPrijava := P_save;
  BtnOK.Enabled := true;
end;

procedure TfrmSprememba.btnStoritevClick(Sender: TObject);
begin
  edDatumOd.Visible := btnStoritev.Down;
  Label10.Visible := btnStoritev.Down;

//!!!!!!  edDatumDo.ReadOnly := btnStoritev.Down;    !!!!!

  PROSTOR_ID.ReadOnly := not btnStoritev.Down;
  ComboBox1.Enabled := btnStoritev.Down;

  Panel3.Visible := btnStoritev.Down;
  Panel4.Visible := (VrstaStor = bivanje) AND btnStoritev.Down;
  Panel4.Top := 147;
  Panel7.Visible := (VrstaStor = bivanje) AND btnStoritev.Down AND DnevneCene_prm;;
  Panel7.Top := 205;

  if btnStoritev.Down then begin
    Label3.Caption := '- od:';
    ActiveControl:=edDatumOd;
  end
  else begin
    Label3.Caption := 'datuma odhoda:';
    ActiveControl:=edDatumDo;
  end;
end;

procedure TfrmSprememba.PostaviPorociloZaKuhinjo(Soba1,Soba2 : Integer);
var
  Z,K,V, Z1,K1,V1, ZZ,KK,VV,
  SifraZ,SifraK,SifraV:Integer;
  Prvi_Z,Prvi_K,Prvi_V:Integer;
  PrviFlambe : integer;
  PrihOK,OdhOK : boolean;
begin
  DolociObrokeStoritve(StoritevAi,Z,K,V,SifraZ,SifraK,SifraV);

  Z1 := StrToInt(copy(PrviObroki,1,1));
  K1 := StrToInt(copy(PrviObroki,2,1));
  V1 := StrToInt(copy(PrviObroki,3,1));

  ZZ := StrToInt(copy(dmPremestitve.ObrokiOdIndeksa(cbObroki.ItemIndex),1,1));
  KK := StrToInt(copy(dmPremestitve.ObrokiOdIndeksa(cbObroki.ItemIndex),2,1));
  VV := StrToInt(copy(dmPremestitve.ObrokiOdIndeksa(cbObroki.ItemIndex),3,1));

  Z := ZZ; K := KK; V := VV;

  PrihOK := false;
  OdhOK  := false;


  dmSql.query('SELECT DIETA,DIETA_ID,FLAMBE,STORITEV_ID_Z,STORITEV_ID_K,STORITEV_ID_V  FROM PRIJAVA_OBROKI '+
              'WHERE OBRAT_ID='+inttostr(Tekociobrat)+
               ' AND DATUM='+FormatSQLDate(TekociPrihod)+
               ' AND PRIJAVA_ID='+IntToStr(TekocaPrijava), 'DBRECEPC');

  if not dmSQL.Prazno then begin
    dmPremestitve.Dieta := dmSQL.SQL.FieldByName('DIETA').AsInteger;
    dmPremestitve.DietaID := dmSQL.SQL.FieldByName('DIETA_ID').AsInteger;
    PrviFlambe := dmSQL.SQL.FieldByName('FLAMBE').AsInteger;
    Prvi_Z := dmSQL.SQL.FieldByName('STORITEV_ID_Z').AsInteger;
    Prvi_K := dmSQL.SQL.FieldByName('STORITEV_ID_K').AsInteger;
    Prvi_V := dmSQL.SQL.FieldByName('STORITEV_ID_V').AsInteger;
  end;

  dmSQL.Query('select MAX(STS_AKT) as STS_AKT from STORITEV where VRSTA_STORITVE=2 '+
                ' and STORITEV_ID in ('+IntToStr(SifraZ)+','+IntToStr(SifraK)+','+IntToStr(SifraV)+')','dbRecepc');
  if not dmSQL.Prazno then
    dmPremestitve.Flambe := dmSQL.SQL.FieldByName('STS_AKT').AsInteger;


  if (DatDo_1 <> TekociOdhod) then begin   { sprememba datuma odhoda }

    if DatDo_1 > TekociOdhod then begin
      PobrisiPorociloKuhinji(Tekociobrat,TekociOdhod+1,TekocaPrijava);
      PrirediDanOdhoda(Stor_O,Z,K,V);
      dmsql.Exec('UPDATE PRIJAVA_OBROKI SET KOLICINA_Z='+IntToStr(Z)+
                                         ', KOLICINA_K='+IntToStr(K)+
                                         ', KOLICINA_V='+IntToStr(V)+
                 ' WHERE OBRAT_ID='+IntToStr(Tekociobrat)+
                   ' AND DATUM='+FormatSQLDate(TekociOdhod)+
                   ' AND PRIJAVA_ID='+IntToStr(TekocaPrijava),'dbRecepc');
      OdhOK := true;
    end
    else if DatDo_1 < TekociOdhod then begin
      dmsql.Exec('UPDATE PRIJAVA_OBROKI SET KOLICINA_Z='+IntToStr(ZZ)+
                                         ', KOLICINA_K='+IntToStr(KK)+
                                         ', KOLICINA_V='+IntToStr(VV)+
                 ' WHERE OBRAT_ID='+IntToStr(Tekociobrat)+
                   ' AND DATUM='+FormatSQLDate(DatDo_1)+
                   ' AND PRIJAVA_ID='+IntToStr(TekocaPrijava),'dbRecepc');

      ZapisiPorociloKuhinji(Tekociobrat, DatDo_1+1, TekociOdhod-1,
                            TekocaPrijava,
                            Soba2,ZZ,KK,VV,SifraZ,SifraK,SifraV,
                            dmPremestitve.Dieta,PrviFlambe,dmPremestitve.DietaID, 0,0);

      PrirediDanOdhoda(Stor_O,Z,K,V);
      ZapisiPorociloKuhinji(Tekociobrat, TekociOdhod, TekociOdhod,
                           TekocaPrijava,
                           Soba2,Z,K,V,SifraZ,SifraK,SifraV,
                           dmPremestitve.Dieta,PrviFlambe,dmPremestitve.DietaID, 0,0);
      OdhOK := true;
    end;
  end

  else begin
    if (Soba1 <> Soba2) AND           { sprememba samo sobe }
       (StoritevId_1 = StoritevId) AND (Postrezba_1 = dmPremestitve.ObrokiOdIndeksa(cbObroki.ItemIndex)) then begin
      dmsql.Exec('UPDATE PRIJAVA_OBROKI SET PROSTOR_ID='+IntToStr(Soba2)+
                 ' WHERE OBRAT_ID='+IntToStr(Tekociobrat)+
                   ' AND DATUM>='+FormatSQLDate(TekociPrihod)+
                   ' AND PRIJAVA_ID='+IntToStr(TekocaPrijava),'dbRecepc');
    end

    else begin                        { sprememba storitve }
      if (TekociPrihod = Int(frmPodatkiSobe.sqlGostiPRIHOD.AsDateTime)) then
        PobrisiPorociloKuhinji(Tekociobrat,TekociPrihod,TekocaPrijava)
      else
        PobrisiPorociloKuhinji(Tekociobrat,TekociPrihod+1,TekocaPrijava);

      if (TekociPrihod = Int(frmPodatkiSobe.sqlGostiPRIHOD.AsDateTime)) then begin
        PrirediDanPrihoda(Stor_P,Z,K,V);
        ZapisiPorociloKuhinji(Tekociobrat, TekociPrihod, TekociPrihod,
                              TekocaPrijava,
                              Soba2,Z,K,V,SifraZ,SifraK,SifraV,
                              dmPremestitve.Dieta,dmPremestitve.Flambe,dmPremestitve.DietaID, 0,0);
      end
      else begin
        PrirediDanSelitve(Stor_P,Z1,K1,V1);
        Z := Z1 OR ZZ;  { if Z1=1 OR ZZ=1 then Z=1 ....}
        K := K1 OR KK;
        V := V1 OR VV;

        dmsql.Exec('UPDATE PRIJAVA_OBROKI SET KOLICINA_Z='+IntToStr(Z)+
                                           ', KOLICINA_K='+IntToStr(K)+
                                           ', KOLICINA_V='+IntToStr(V)+
                   ' WHERE OBRAT_ID='+IntToStr(Tekociobrat)+
                     ' AND DATUM='+FormatSQLDate(TekociPrihod)+
                     ' AND PRIJAVA_ID='+IntToStr(TekocaPrijava),'dbRecepc');
      end;

      if (TekociOdhod - TekociPrihod) > 1 then
        ZapisiPorociloKuhinji(Tekociobrat, TekociPrihod+1, TekociOdhod-1,
                              TekocaPrijava,
                              Soba2,ZZ,KK,VV,SifraZ,SifraK,SifraV,
                              dmPremestitve.Dieta,dmPremestitve.Flambe,dmPremestitve.DietaID, 0,0);


      Z := ZZ; K := KK; V := VV;
      PrirediDanOdhoda(Stor_O,Z,K,V);
      ZapisiPorociloKuhinji(Tekociobrat, TekociOdhod, TekociOdhod,
                            TekocaPrijava,
                            Soba2,Z,K,V,SifraZ,SifraK,SifraV,
                            dmPremestitve.Dieta,dmPremestitve.Flambe,dmPremestitve.DietaID, 0,0);
    end;
  end;
end;

procedure TfrmSprememba.CenaStoritve_BChange(Sender: TObject);
var
  ZnizCena : Double;

  function KontolaCeneNiOK : boolean;
  var Tekst : string;
  begin
    if (CenaStor <> ZnizCena) AND PlacanVnaprej then begin

      Tekst := 'Storitev je plaèana vnaprej! Sprememba storitve ni dovoljeno!';
      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
      CenaStoritve_B.Text := FormatFloat('##,###,##0.00',CenaStor);
    end;
  end;

begin
  if ActiveControl = CenaStoritve_B then
  try
    if Trim(CenaStoritve_B.Text) = '' then
      ZnizCena := 0
    else
      ZnizCena := StrToFloat(CenaStoritve_B.Text);

    if KontolaCeneNiOK then Exit;


    if CenaStor = 0 then
      AgPopustOds := 0
    else
      AgPopustOds := (CenaStor - ZnizCena) * 100 / CenaStor;
    edAgPopust.Text := FloatToStr(AgPopustOds);

    if PopustOds <> 0 then
      ZnizanaCena_B.text:=FormatFloat('##,###,##0.00',CenaBivSPopustom(ZnizCena));
  except
  end;
end;

procedure TfrmSprememba.CenaStoritve_BExit(Sender: TObject);
var
  ZnizCena, Cena, PaketDS : Double;
begin
  try
    if Trim(CenaStoritve_B.Text) = '' then
      ZnizCena := 0
    else
      ZnizCena := StrToFloat(CenaStoritve_B.Text);

    if (CenaStor <> ZnizCena) AND (VrstaStor=3) and DnevneCene_prm then begin

      Cena := CenaStoritveNaDan_DnevneCene(SifraPogodbe,TekociObrat,TipId,VrstaStor,StoritevId,ValutaId,DatumCenika,TekociPrihod,StoritevAi,PaketDS);
//      Cena := Cena + PaketDS;

      if Cena = 0 then
        AgPopustOds := 0
      else
        AgPopustOds := (Cena - ZnizCena) * 100 / Cena;

      edAgPopust.Text := FloatToStr(AgPopustOds);

      if PopustOds <> 0 then
        ZnizanaCena_B.text:=FormatFloat('##,###,##0.00',CenaBivSPopustom(ZnizCena));
    end;

  except
  end;
end;

procedure TfrmSprememba.edAgPopustChange(Sender: TObject);
var
  ZnizCena : Double;
begin
  if ActiveControl = edAgPopust then
  try
    if Trim(edAgPopust.Text) = '' then
      AgPopustOds := 0
    else
      AgPopustOds := StrToFloat(edAgPopust.Text);
    ZnizCena := CenaStor * (100-AgPopustOds) / 100;
    CenaStoritve_B.Text := FormatFloat('###,###,##0.00',ZnizCena);
    if PopustOds <> 0 then
      ZnizanaCena_B.text:=FormatFloat('##,###,##0.00',CenaBivSPopustom(ZnizCena));
  except
  end;
end;

procedure TfrmSprememba.ed_ZExit(Sender: TObject);
var
  Naz : string;
begin
  try
    if (ed_Z.Text='') OR (StrToInt(ed_Z.Text)=0) then
      Exit;

    Naz := NazivSTR_MEST(StrToInt(ed_Z.Text));
    if Naz = '' then
      ActiveControl := ed_Z
    else begin
      edNazivZ.Text := Naz;
      Curr_SM_Z := StrToInt(ed_Z.Text);
    end;
  except
    ActiveControl := ed_Z;
  end;
end;

procedure TfrmSprememba.ed_KExit(Sender: TObject);
var
  Naz : string;
begin
  try
    if (ed_K.Text='') OR (StrToInt(ed_K.Text)=0) then
      Exit;

    Naz := NazivSTR_MEST(StrToInt(ed_K.Text));
    if Naz = '' then
      ActiveControl := ed_K
    else begin
      edNazivK.Text := Naz;
      Curr_SM_K := StrToInt(ed_K.Text);
    end;
  except
    ActiveControl := ed_K;
  end;
end;

procedure TfrmSprememba.ed_VExit(Sender: TObject);
var
  Naz : string;
begin
  try
    if (ed_V.Text='') OR (StrToInt(ed_V.Text)=0) then
      Exit;

    Naz := NazivSTR_MEST(StrToInt(ed_V.Text));
    if Naz = '' then
      ActiveControl := ed_V
    else begin
      edNazivV.Text := Naz;
      Curr_SM_V := StrToInt(ed_V.Text);
    end;
  except
    ActiveControl := ed_V;
  end;
end;

procedure TfrmSprememba.ed_ZKeyDown(Sender: TObject; var Key: Word; Shift:
    TShiftState);
var
  SM_id : Integer;
  Naziv : string;
begin
  case key of
    VK_F2 : begin
              Key:=0;
              if ListaSTR_MEST_omeji(SM_id,Naziv) then begin
                Curr_SM_Z := SM_id;
                ed_Z.Text := IntToStr(Curr_SM_Z);
                edNazivZ.Text := Naziv;
              end;
            end;
  end;
end;

procedure TfrmSprememba.ed_KKeyDown(Sender: TObject; var Key: Word; Shift:
    TShiftState);
var
  SM_id : Integer;
  Naziv : string;
begin
  case key of
    VK_F2 : begin
              Key:=0;
              if ListaSTR_MEST_omeji(SM_id,Naziv) then begin
                Curr_SM_K := SM_id;
                ed_K.Text := IntToStr(Curr_SM_K);
                edNazivK.Text := Naziv;
              end;
            end;
  end;
end;

procedure TfrmSprememba.ed_VKeyDown(Sender: TObject; var Key: Word; Shift:
    TShiftState);
var
  SM_id : Integer;
  Naziv : string;
begin
  case key of
    VK_F2 : begin
              Key:=0;
              if ListaSTR_MEST_omeji(SM_id,Naziv) then begin
                Curr_SM_V := SM_id;
                ed_V.Text := IntToStr(Curr_SM_V);
                edNazivV.Text := Naziv;
              end;
            end;
  end;
end;


end.
