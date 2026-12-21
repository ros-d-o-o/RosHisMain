unit DialogKriterijRezervacije;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, StdCtrls, Buttons, ComCtrls, Mask, ExtCtrls, Db, wwdblook;

type
  TdlgKriterijRezervacije = class(TForm)
    StatusBar1: TStatusBar;
    Panel1: TPanel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    Panel2: TPanel;
    lblOd: TLabel;
    edRezervacijaOd: TMaskEdit;
    lblDo: TLabel;
    edRezervacijaDo: TMaskEdit;
    btnF7: TSpeedButton;
    Label2: TLabel;
    lblNaziv: TLabel;
    edNaziv: TEdit;
    btnF8: TSpeedButton;
    Label3: TLabel;
    Label6: TLabel;
    edDatumOd: TMaskEdit;
    btnF9: TSpeedButton;
    Label5: TLabel;
    Label7: TLabel;
    edDatumDo: TMaskEdit;
    btnF10: TSpeedButton;
    Label9: TLabel;
    btnF11: TSpeedButton;
    Label13: TLabel;
    Panel3: TPanel;
    Panel4: TPanel;
    Panel5: TPanel;
    btnF12: TSpeedButton;
    Label8: TLabel;
    btnF13: TSpeedButton;
    Label21: TLabel;
    Panel6: TPanel;
    Label1: TLabel;
    cbObrat: TComboBox;
    cbVsiObrati: TCheckBox;
    Label4: TLabel;
    cbStatus: TComboBox;
    cbStorno: TCheckBox;
    cbSamoStorno: TCheckBox;
    cbVsi: TCheckBox;
    cbPogodb: TCheckBox;
    Label14: TLabel;
    rgTip_Gost: TRadioGroup;
    Label16: TLabel;
    rgTip_Program: TRadioGroup;
    Label10: TLabel;
    rgProdKanal: TRadioGroup;
    Label12: TLabel;
    rgDrzava: TRadioGroup;
    Label18: TLabel;
    rgSkupine: TRadioGroup;
    Label22: TLabel;
    rgOseba: TRadioGroup;
    Label24: TLabel;
    rgCenik: TRadioGroup;
    Label15: TLabel;
    Label17: TLabel;
    Label11: TLabel;
    Label20: TLabel;
    Label19: TLabel;
    Label23: TLabel;
    Label25: TLabel;
    edTipG: TEdit;
    edTipP: TEdit;
    edProdKanal: TEdit;
    edDrzava: TEdit;
    edKreditor: TEdit;
    edOseba: TEdit;
    edCenik: TEdit;
    NazivTipG: TEdit;
    NazivTipP: TEdit;
    NazivProdKanal: TEdit;
    NazivDrzava: TEdit;
    NazivKreditor: TEdit;
    NazivOseba: TEdit;
    NazivCenik: TEdit;
    pnlDestinac: TPanel;
    Label26: TLabel;
    cbDestinac: TComboBox;
    SpeedButton1: TSpeedButton;
    Label27: TLabel;
    Label28: TLabel;
    rgRegija: TRadioGroup;
    Label29: TLabel;
    edRegija: TEdit;
    NazivRegija: TEdit;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnF5Click(Sender: TObject);
    procedure btnF8Click(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edDatumOdExit(Sender: TObject);
    procedure btnF9Click(Sender: TObject);
    procedure edDatumDoExit(Sender: TObject);
    procedure btnF10Click(Sender: TObject);
    procedure cbStatusChange(Sender: TObject);
    procedure btnF11Click(Sender: TObject);
    procedure rgTip_GostClick(Sender: TObject);
    procedure rgTip_ProgramClick(Sender: TObject);
    procedure rgSkupineClick(Sender: TObject);
    procedure edKreditorKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edTipGKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edTipPKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnF12Click(Sender: TObject);
    procedure rgProdKanalClick(Sender: TObject);
    procedure edProdKanalKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure rgDrzavaClick(Sender: TObject);
    procedure edDrzavaKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnF13Click(Sender: TObject);
    procedure cbStornoClick(Sender: TObject);
    procedure cbSamoStornoClick(Sender: TObject);
    procedure rgOsebaClick(Sender: TObject);
    procedure edOsebaKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure rgCenikClick(Sender: TObject);
    procedure edCenikKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cbDestinacChange(Sender: TObject);
    procedure btnF7Click(Sender: TObject);
    procedure rgRegijaClick(Sender: TObject);
    procedure edRegijaKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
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
    FRefRezOd : string;
    FRefRezDo : string;
    FDatumOd : TDateTime;
    FDatumDo : TDateTime;
    FNaziv : string;
    TipGosta,TipPrograma,ProdKanal,Drzava,Regija,Kreditor,OsebaId,CenikId : LongInt;

    SeznamDestinac, SeznamObratov_plahta : TStringList;

    procedure UpostevajVrsto;
    procedure KreirajSeznamDestinac;
    procedure KreirajSeznamObratov_plahta;
    procedure KreirajSeznamVsiObratovi;
  public
    { Public declarations }
    function Izbira(Vrsta:Integer;SpremembaStatusa:boolean) : Boolean;
    { Vrsta: 0 - po nazivu, 1 - po stevilki, 2 - po datumu }
    procedure NapraviSQL(var Pogoj,Sort:string);
    procedure NapraviSQL_poObratu(var Pogoj,Sort:string);
    { Vrsta: 0 - po nazivu, 1 - po stevilki, 2 - po datumu }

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
  dlgKriterijRezervacije: TdlgKriterijRezervacije;

implementation

uses
  RecpGlob, DataSQL, AppGlob, DataRezervacije, Global_params, UnitListeREC, 
  UnitPrevod;

{$R *.DFM}

function PozicijaObrata(Obrat:Integer):Integer;
var
  I : integer;
begin
  Result := -1;
  for I:=0 to dlgKriterijRezervacije.SeznamObratov_plahta.Count-1 do
    if Integer(dlgKriterijRezervacije.SeznamObratov_plahta.Objects[I])=Obrat then
      begin
        Result := I;
        Exit;
      end;
end;

function SifraObrataIzPozicije(Pozicija:Integer):Integer;
begin
  if (Pozicija<0) or (Pozicija>=dlgKriterijRezervacije.SeznamObratov_plahta.Count) then
    Pozicija := 0;
  if dlgKriterijRezervacije.SeznamObratov_plahta.Count=0 then
    Result := 0
  else
    Result := Integer(dlgKriterijRezervacije.SeznamObratov_plahta.Objects[Pozicija]);
end;

function SifraDestinacIzPozicije(Pozicija:Integer):Integer;
begin
  if (Pozicija<0) or (Pozicija>=dlgKriterijRezervacije.SeznamDestinac.Count) then
    Pozicija := 0;
  if dlgKriterijRezervacije.SeznamDestinac.Count=0 then
    Result := 0
  else
    Result := Integer(dlgKriterijRezervacije.SeznamDestinac.Objects[Pozicija]);
end;

procedure TdlgKriterijRezervacije.KreirajSeznamDestinac;
begin
  if Assigned(SeznamDestinac) then
    SeznamDestinac.free;

  SeznamDestinac := TStringList.Create;
  SeznamDestinac.Clear;

  if Prevedi_prm then
    SeznamDestinac.AddObject('Sve destinacije', Pointer(0))
  else
    SeznamDestinac.AddObject('Vse destinacije', Pointer(0));

  dmSQL.Query('select DESTINACIJA_ID, NAZIV from DESTINACIJE '+
              ' order by DESTINACIJA_ID', 'dbRecepc');

  while not dmSQL.SQL.EOF do
    begin
      SeznamDestinac.AddObject(dmSQL.SQL.FieldByName('NAZIV').AsString,
                              Pointer(dmSQL.SQL.FieldByName('DESTINACIJA_ID').AsInteger));
      dmSQL.SQL.Next;
    end;
end;


procedure TdlgKriterijRezervacije.KreirajSeznamObratov_plahta;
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

procedure TdlgKriterijRezervacije.KreirajSeznamVsiObratovi;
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
end;

procedure TdlgKriterijRezervacije.FormCreate(Sender: TObject);
var
  I : integer;
begin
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
  pnlDestinac.Visible := RecpGlob.KontrolaPogOce_prm AND (Destinacija_prm=0);
  if pnlDestinac.Visible then begin
    KreirajSeznamDestinac;
    with cbDestinac do begin
      Items.Assign(SeznamDestinac);
      ItemIndex := 0;
    end;
  end;

  with cbObrat do begin
    if pnlDestinac.Visible then begin
      KreirajSeznamObratov_plahta;
      DropDownCount := 30;
    end
    else if SeznamRezVsiObrati_prm then begin
      KreirajSeznamVsiObratovi;
    end
    else
      SeznamObratov_plahta := SeznamObratov;

    Items.Assign(SeznamObratov_plahta);
    cbObrat.ItemIndex := PozicijaObrata(TekociObrat);
  end;


  FRezOd := dmSQL.Lookup('SELECT MIN(REZERVACIJA_ID) MinId FROM REZERV_DOLOCILA'+
                         ' WHERE DATUM_KON>'+FormatSQLDate(Date)+
                           ' AND OBRAT_ID>='+IntToStr(Integer(SeznamObratov_plahta.Objects[0]))+
                           ' AND OBRAT_ID<='+IntToStr(Integer(SeznamObratov_plahta.Objects[SeznamObratov_plahta.Count-1]))+
                           ' AND coalesce(REZERV_DOLOCILA.STATUS,'' '')<>''S''','DBRECEPC');
  FRezDo := 0;

  if not pnlDestinac.Visible then begin
    Panel4.Height := Panel4.Height - pnlDestinac.Height;
    dlgKriterijRezervacije.Height := dlgKriterijRezervacije.Height - pnlDestinac.Height;
  end;

  SpeedButton1.Visible := ShowTujaSifraRez_prm;
  Label27.Visible := ShowTujaSifraRez_prm;

//  cbObrat.Items.Assign(SeznamObratov);

  TipGosta := 0;
  edTipG.Text := '';
  NazivTipG.Text := '';

  TipPrograma := 0;
  edTipP.Text := '';
  NazivTipP.Text := '';

  ProdKanal := 0;
  edProdKanal.Text := '';
  NazivProdKanal.Text := '';

  Drzava := 0;
  edDrzava.Text := '';
  NazivDrzava.Text := '';

  Regija := 0;
  edRegija.Text := '';
  NazivRegija.Text := '';

  Kreditor := 0;
  edKreditor.Text := '';
  NazivKreditor.Text := '';

  OsebaId := 0;
  edOseba.Text := '';
  NazivOseba.Text := '';

  CenikId := 0;
  edCenik.Text := '';
  NazivCenik.Text := '';

  if Recepcija_prm='LARIX' then begin
    cbStatus.Items.Strings[2] := 'Avans';
    cbStatus.Items.Strings[3] := 'Seminar';
    cbStatus.Items.Strings[4] := 'Informativna';
    cbStatus.Items.Strings[5] := 'Ponudba';
    cbStatus.Items.Strings[6] := 'Opcija';
//    cbStatus.Items.Strings[2] := 'Seminar';
//    cbStatus.Items.Strings[5] := 'Opcija';
//    cbStatus.Items.Strings[6] := 'Napotnica';
    cbStatus.Items.Add('Vse');
  end
  else if (Recepcija_prm='BLED_GHT') OR (Recepcija_prm='KRKA_ZDR') OR (Recepcija_prm='HIT') then begin
// Igor 12.12.2013 >>
    cbStatus.Items.Clear;

    for I:=1 to Length(CrkeStatusa) do
      cbStatus.Items.Add(dmRecpGlob.OpisStatusRezervacije(2, copy(CrkeStatusa,I,1)));
    cbStatus.Items.Add('Vse');

{    cbStatus.Items.Strings[2] := 'V teku';
    cbStatus.Items.Strings[5] := 'Potekla opcija';
    cbStatus.Items.Strings[6] := 'Neobvez. ponudba';
    cbStatus.Items.Add('Napotnica');
    cbStatus.Items.Add('Vse'); }
// Igor 12.12.2013 >>
  end
  {else if Recepcija_prm='HIT' then begin
    cbStatus.Items.Strings[2] := 'Non refundable';
//    cbStatus.Items.Strings[4] := 'Skupina';
    cbStatus.Items.Delete(4);
    cbStatus.Items.Delete(4);
  end}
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
end;

function TdlgKriterijRezervacije.Izbira(Vrsta:Integer;SpremembaStatusa:boolean) : Boolean;
begin
  FVrsta := Vrsta;

  with cbStatus do
    begin
      if dmGlaveRezervacij.TekociStatus='' then
        FStatus := Items.Count
      else
        FStatus := Pos(dmGlaveRezervacij.TekociStatus,CrkeStatusa);
      if FStatus=0 then FStatus := 1;
      ItemIndex := FStatus-1;
    end;

  {FStatus := Pos(dmGlaveRezervacij.TekociStatus,CrkeStatusa);}
  cbStatus.Enabled := SpremembaStatusa;

  Result := ShowModal=mrOk;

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
      else begin
        FRezOd := StrToIntDef(Trim(edRezervacijaOd.Text),0);
        FRezDo := StrToIntDef(Trim(edRezervacijaDo.Text),0);
        if (FRezDo=0) AND (Recepcija_prm='BLED_GHT') then begin
          FRezDo := FRezOd + 100;
          edRezervacijaDo.Text := IntToStr(FRezDo);
        end
        else if (FRezDo<>0) AND (FRezDo < FRezOd) then begin
          FRezDo := FRezOd;
          edRezervacijaDo.Text := IntToStr(FRezDo);
        end;
      end;
      FNaziv := Trim(edNaziv.Text);
    end;
end;

procedure TdlgKriterijRezervacije.UpostevajVrsto;
begin
  if (FVrsta=3) AND AutoStornoRez_prm then begin
    FDatumOd := Date-PlusDni_prm-1;
    FDatumDo := Date+PlusDni_prm;
    edDatumOd.Text := DateToStr(FDatumOd);
    edDatumDo.Text := DateToStr(FDatumDo);
  end;

  if (FVrsta=2) AND (FDatumOd < Date) then begin
    FDatumOd := Date;
    edDatumOd.Text := DateToStr(FDatumOd);
  end;

  edNaziv.Enabled := FVrsta=0;
  edRezervacijaOd.Enabled := FVrsta in [1,7];
  edRezervacijaDo.Enabled := FVrsta in [1,7];
  edDatumOd.Enabled := FVrsta in [2,3,4,5,6];
  edDatumDo.Enabled := FVrsta in [2,3,4,5,6];
  edDatumDo.Visible := FVrsta in [2,3,4,5,6];
  Label7.Visible := FVrsta in [2,3,4,5,6];
  if FVrsta=0 then
    Caption := PrevedenTekst('Prikaz rezervacij - po nazivu')
  else if FVrsta=1 then
    Caption := PrevedenTekst('Prikaz rezervacij - po številki')
  else if FVrsta=7 then
    Caption := PrevedenTekst('Prikaz rezervacij - po referenèni številki')
  else if FVrsta=2 then
    Caption := PrevedenTekst('Prikaz rezervacij - po datumu prièetka')
  else if FVrsta=5 then
    Caption := PrevedenTekst('Prikaz rezervacij - po datumu odhoda')
  else if FVrsta=6 then
    Caption := PrevedenTekst('Prikaz rezervacij - po datumskem obdobju')
  else if FVrsta=3 then
    Caption := PrevedenTekst('Prikaz rezervacij - po datumu opciji')
  else
    Caption := PrevedenTekst('Prikaz rezervacij - po datumu vpisa');

  if edNaziv.Enabled  then
    ActiveControl := edNaziv
  else if edRezervacijaOd.Enabled then
    ActiveControl := edRezervacijaOd
  else
    ActiveControl := edDatumOd;

  if dmGlaveRezervacij.JeNapotnica then begin
    Label9.Caption :=  PrevedenTekst('- Po datumu prejema');
    Label13.Caption := PrevedenTekst('- Po datumu izdaje');
    cbStorno.Visible := true;
    cbVsiObrati.Checked := true;
  end
  else begin
    Label9.Caption :=  PrevedenTekst('- Po datumu opcije');
    Label13.Caption := PrevedenTekst('- Po datumu vpisa');
    cbStorno.Visible := true;
  end;
end;

procedure TdlgKriterijRezervacije.FormShow(Sender: TObject);
begin
  cbObrat.ItemIndex := PozicijaObrata(FObrat);
  {cbStatus.ItemIndex := Fstatus;}
  cbVsi.Checked := FVsi;
  cbPogodb.Checked := FPogodb;
  cbStorno.Checked := FStorno;
  cbSamoStorno.Checked := FSamoStorno;
  cbVsiObrati.Checked := FVsiObrati;

  UpostevajVrsto;

  edDatumOd.Text := DateToStr(FDatumOd);
  edDatumDo.Text := DateToStr(FDatumDo);
  edNaziv.Text := FNaziv;
  edRezervacijaOd.Text := IntToStr(FRezOd);
  edRezervacijaDo.Text := IntToStr(FRezDo);
end;

procedure TdlgKriterijRezervacije.NapraviSQL(var Pogoj,Sort:string);
const
  Statusi = '';
var
  OdObr,DoObr : Integer;
begin
{  OdObr := Integer(SeznamObratov.Objects[0]);
  DoObr := Integer(SeznamObratov.Objects[SeznamObratov.Count-1]); }
  OdObr := Integer(SeznamObratov_plahta.Objects[0]);
  DoObr := Integer(SeznamObratov_plahta.Objects[SeznamObratov_plahta.Count-1]);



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
    end;

    Pogoj := '(REZERV_DOLOCILA.OBRAT_ID >= '+IntToStr(OdObr)+') AND (REZERV_DOLOCILA.OBRAT_ID <= '+IntToStr(DoObr)+')';
  end
  else if (dmGlaveRezervacij.JeNapotnica) OR FVsiObrati then
    Pogoj := '(REZERV_DOLOCILA.OBRAT_ID >= '+IntToStr(OdObr)+') AND (REZERV_DOLOCILA.OBRAT_ID <= '+IntToStr(DoObr)+')'
//    Pogoj := '(REZERV_DOLOCILA.OBRAT_ID >= 1) AND (REZERV_DOLOCILA.OBRAT_ID <= 999999999)'
  else
    Pogoj := '(REZERV_DOLOCILA.OBRAT_ID = '+IntToStr(FObrat)+')';

 {if (dmGlaveRezervacij.JeNapotnica) OR FVsiObrati then
    Pogoj := '(REZERV_DOLOCILA.OBRAT_ID >= 1) AND (REZERV_DOLOCILA.OBRAT_ID <= 999999999)'
  else
    Pogoj := '(REZERV_DOLOCILA.OBRAT_ID = '+IntToStr(FObrat)+')'; }


  Sort  := '';
  if FVrsta=0 then                      {po nazivu}
    begin
      if FNaziv<>'' then
        Pogoj := Pogoj+' AND (REZERV_DOLOCILA.NAZIV_OSEBA LIKE '''+AnsiUpperCase(FNaziv)+'%'')';

      if Recepcija_prm='DELFIN' then
        Sort := #13'ORDER BY REZERV_DOLOCILA.NAZIV_OSEBA,REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_ID'
      else
        Sort := #13'ORDER BY REZERV_DOLOCILA.NAZIV_OSEBA,REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_ID';
        {Sort := #13'ORDER BY REZERV_DOLOCILA.OBRAT_ID,REZERV_DOLOCILA.NAZIV_OSEBA';}
    end
  else if Vrsta=1 then                  {po st. rezervacije}
    begin
      if FRezOd<>0 then
        Pogoj := Pogoj+' AND (REZERV_DOLOCILA.REZERVACIJA_ID >= '+IntToStr(FrezOd)+')';
      if FRezDo<>0 then
        Pogoj := Pogoj+' AND (REZERV_DOLOCILA.REZERVACIJA_ID <= '+IntToStr(FrezDo)+')';
      Sort := #13'ORDER BY REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_ID';
    end
  else if Vrsta=7 then                  {po ref. st. rezervacije}
    begin
      if (FRefRezOd<>'') AND (FRefRezOd<>'0') AND (not ((FRefRezDo<>'') AND (FRefRezDo<>'0'))) then
        Pogoj := Pogoj+' AND (REZERVACIJA.TUJA_SIFRA LIKE '''+FRefRezOd+'%'')'
      else begin
        if (FRefRezOd<>'') AND (FRefRezOd<>'0') then
          Pogoj := Pogoj+' AND (REZERVACIJA.TUJA_SIFRA >= '''+FRefRezOd+''')';
        if (FRefRezDo<>'') AND (FRefRezDo<>'0') then
          Pogoj := Pogoj+' AND (REZERVACIJA.TUJA_SIFRA <=  '''+FRefRezDo+''')';
      end;
      Sort := #13'ORDER BY REZERVACIJA.TUJA_SIFRA, REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_ID';
    end
  else if Vrsta=2 then                  {po datumu pricetka}
    begin
      Pogoj := Pogoj+' AND (REZERV_DOLOCILA.DATUM_ZAC >= '+FormatSQLDate(FDatumOd)+')';
    {!!!}  if FDatumDo  <> null then
        Pogoj := Pogoj+' AND (REZERV_DOLOCILA.DATUM_ZAC <= '+FormatSQLDate(FDatumDo)+')';
      if Recepcija_prm='DELFIN' then
        Sort := #13'ORDER BY REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_ID'
      else
        Sort := #13'ORDER BY REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.NAZIV_OSEBA,REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_ID';
    end
  else if Vrsta=5 then                  {po datumu odhoda}
    begin
      Pogoj := Pogoj+' AND (REZERV_DOLOCILA.DATUM_KON >= '+FormatSQLDate(FDatumOd)+')';
      Pogoj := Pogoj+' AND (REZERV_DOLOCILA.DATUM_KON <= '+FormatSQLDate(FDatumDo)+')';
      if Recepcija_prm='DELFIN' then
        Sort := #13'ORDER BY REZERV_DOLOCILA.DATUM_KON,REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_ID'
      else
        Sort := #13'ORDER BY REZERV_DOLOCILA.DATUM_KON,REZERV_DOLOCILA.NAZIV_OSEBA,REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_ID';
    end
  else if Vrsta=6 then                  {po datumskem obdobju}
    begin
      Pogoj := Pogoj+' AND (REZERV_DOLOCILA.DATUM_KON >= '+FormatSQLDate(FDatumOd)+')';
      Pogoj := Pogoj+' AND (REZERV_DOLOCILA.DATUM_ZAC <= '+FormatSQLDate(FDatumDo)+')';
      if Recepcija_prm='DELFIN' then
        Sort := #13'ORDER BY REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_ID'
      else
        Sort := #13'ORDER BY REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.NAZIV_OSEBA,REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_ID';
    end
  else if Vrsta=3 then                   {po datumu opcije}
    begin
      Pogoj := Pogoj+' AND (REZERVACIJA.DAT_OPCIJA >= '+FormatSQLDate(FDatumOd)+')';
      Pogoj := Pogoj+' AND (REZERVACIJA.DAT_OPCIJA <= '+FormatSQLDate(FDatumDo)+')';
      if Recepcija_prm='DELFIN' then
        Sort := #13'ORDER BY REZERVACIJA.DAT_OPCIJA,REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_ID'
      else
        Sort := #13'ORDER BY REZERVACIJA.DAT_OPCIJA,REZERV_DOLOCILA.NAZIV_OSEBA,REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_ID';
    end
  else
    begin                                {po datumu vpisa}
      Pogoj := Pogoj+' AND (REZERVACIJA.DAT_REZERVACIJA >= '+FormatSQLDate(FDatumOd)+')';
      Pogoj := Pogoj+' AND (REZERVACIJA.DAT_REZERVACIJA <= '+FormatSQLDate(FDatumDo)+')';
      if Recepcija_prm='DELFIN' then
        Sort := #13'ORDER BY REZERVACIJA.DAT_REZERVACIJA,REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_ID'
      else
        Sort := #13'ORDER BY REZERVACIJA.DAT_REZERVACIJA,REZERV_DOLOCILA.NAZIV_OSEBA,REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_ID';
    end;

  if not FVsi then begin
    if Vrsta=5 then
      Pogoj := Pogoj+' AND (REZERV_DOLOCILA.DATUM_KON >= '+FormatSQLDate(Date)+')'
    else
      Pogoj := Pogoj+' AND (REZERV_DOLOCILA.DATUM_ZAC >= '+FormatSQLDate(Date)+')';
  end;

  if FPogodb then
    Pogoj := Pogoj+' AND (nvl(REZERVACIJA.POGODBA_ID,0) <> 0)';

  if dmGlaveRezervacij.TekociStatus<>''  {FStatus<6} then
    Pogoj := Pogoj+' AND (REZERVACIJA.STATUS='''+CrkeStatusa[FStatus+1]+''')'
  else begin
    if (Recepcija_prm<>'KRKA_ZDR') AND (Recepcija_prm<>'KRKA_ZDR') then
      Pogoj := Pogoj+' AND (REZERVACIJA.STATUS<>'''+'Z'+''')';
  end;


  if not FStorno then
    Pogoj := Pogoj+' AND (nvl(REZERV_DOLOCILA.STATUS,'''+' '+''')<>'''+'S'+''')';

  if FSamoStorno then
    Pogoj := Pogoj+' AND (nvl(REZERV_DOLOCILA.STATUS,'''+' '+''')='''+'S'+''')';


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

  if (rgSkupine.ItemIndex=1) then begin
    if (Kreditor<>0) then
      Pogoj := Pogoj+' AND (REZERVACIJA.PARTNER_ID = '+IntToStr(Kreditor)+')'
    else
      Pogoj := Pogoj+' AND (nvl(REZERVACIJA.PARTNER_ID,0) <> 0)';
  end;

  if (rgOseba.ItemIndex=1) AND (OsebaId<>0) then
    Pogoj := Pogoj+' AND (REZERVACIJA.OSEBA_ID = '+IntToStr(OsebaId)+')';

  if (rgCenik.ItemIndex=1) AND (CenikId<>0) then
    Pogoj := Pogoj+' AND (nvl(REZERV_STOR.POGODBA_ID,REZERV_DOLOCILA.POGODBA_ID) = '+IntToStr(CenikId)+')';

end;

procedure TdlgKriterijRezervacije.NapraviSQL_poObratu(var Pogoj,Sort:string);
const
  Statusi = '';
var
  OdObr,DoObr : Integer;
begin
{  OdObr := Integer(SeznamObratov.Objects[0]);
  DoObr := Integer(SeznamObratov.Objects[SeznamObratov.Count-1]); }
  OdObr := Integer(SeznamObratov_plahta.Objects[0]);
  DoObr := Integer(SeznamObratov_plahta.Objects[SeznamObratov_plahta.Count-1]);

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
    end;

    Pogoj := '(REZERV_DOLOCILA.OBRAT_ID >= '+IntToStr(OdObr)+') AND (REZERV_DOLOCILA.OBRAT_ID <= '+IntToStr(DoObr)+')';
  end
  else if (dmGlaveRezervacij.JeNapotnica) OR FVsiObrati then
    Pogoj := '(REZERV_DOLOCILA.OBRAT_ID >= '+IntToStr(OdObr)+') AND (REZERV_DOLOCILA.OBRAT_ID <= '+IntToStr(DoObr)+')'
//    Pogoj := '(REZERV_DOLOCILA.OBRAT_ID >= 1) AND (REZERV_DOLOCILA.OBRAT_ID <= 999999999)'
  else
    Pogoj := '(REZERV_DOLOCILA.OBRAT_ID = '+IntToStr(FObrat)+')';


 { if (dmGlaveRezervacij.JeNapotnica) OR FVsiObrati then
    Pogoj := '(REZERV_DOLOCILA.OBRAT_ID >= 1) AND (REZERV_DOLOCILA.OBRAT_ID <= 999999999)'
  else
    Pogoj := '(REZERV_DOLOCILA.OBRAT_ID = '+IntToStr(FObrat)+')'; }


  Sort  := '';
  if FVrsta=0 then                      {po nazivu}
    begin
      if FNaziv<>'' then
        Pogoj := Pogoj+' AND (REZERV_DOLOCILA.NAZIV_OSEBA LIKE '''+AnsiUpperCase(FNaziv)+'%'')'
      else
        Sort := #13'ORDER BY REZERV_DOLOCILA.OBRAT_ID,REZERV_DOLOCILA.NAZIV_OSEBA,REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_ID';
        {Sort := #13'ORDER BY REZERV_DOLOCILA.OBRAT_ID,REZERV_DOLOCILA.NAZIV_OSEBA';}
    end
  else if Vrsta=1 then                  {po st. rezervacije}
    begin
      if FRezOd<>0 then
        Pogoj := Pogoj+' AND (REZERV_DOLOCILA.REZERVACIJA_ID >= '+IntToStr(FrezOd)+')';
      if FRezDo<>0 then
        Pogoj := Pogoj+' AND (REZERV_DOLOCILA.REZERVACIJA_ID <= '+IntToStr(FrezDo)+')';
      Sort := #13'ORDER BY REZERV_DOLOCILA.OBRAT_ID,REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_ID';
    end
  else if Vrsta=7 then                  {po ref. st. rezervacije}
    begin
      if FRefRezOd<>'' then
        //Pogoj := Pogoj+' AND (REZERVACIJA.TUJA_SIFRA LIKE '''+FRefRezOd+'%'')';
        Pogoj := Pogoj+' AND (REZERVACIJA.TUJA_SIFRA >= '''+FRefRezOd+''')';
      if FRefRezDo<>'' then
        Pogoj := Pogoj+' AND (REZERVACIJA.TUJA_SIFRA <=  '''+FRefRezOd+''')';
      Sort := #13'ORDER BY REZERVACIJA.TUJA_SIFRA, REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_ID';
    end
  else if Vrsta=2 then                  {po datumu pricetka}
    begin
      Pogoj := Pogoj+' AND (REZERV_DOLOCILA.DATUM_ZAC >= '+FormatSQLDate(FDatumOd)+')';
    {!!!}  if FDatumDo  <> null then
        Pogoj := Pogoj+' AND (REZERV_DOLOCILA.DATUM_ZAC <= '+FormatSQLDate(FDatumDo)+')';
      if Recepcija_prm='DELFIN' then
        Sort := #13'ORDER BY REZERV_DOLOCILA.OBRAT_ID,REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_ID'
      else
        Sort := #13'ORDER BY REZERV_DOLOCILA.OBRAT_ID,REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.NAZIV_OSEBA,REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_ID';
    end
  else if Vrsta=5 then                  {po datumu odhoda}
    begin
      Pogoj := Pogoj+' AND (REZERV_DOLOCILA.DATUM_KON >= '+FormatSQLDate(FDatumOd)+')';
      Pogoj := Pogoj+' AND (REZERV_DOLOCILA.DATUM_KON <= '+FormatSQLDate(FDatumDo)+')';
      if Recepcija_prm='DELFIN' then
        Sort := #13'ORDER BY REZERV_DOLOCILA.OBRAT_ID,REZERV_DOLOCILA.DATUM_KON,REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_ID'
      else
        Sort := #13'ORDER BY REZERV_DOLOCILA.OBRAT_ID,REZERV_DOLOCILA.DATUM_KON,REZERV_DOLOCILA.NAZIV_OSEBA,REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_ID';
    end
  else if Vrsta=6 then                  {po datumskem obdobju}
    begin
      Pogoj := Pogoj+' AND (REZERV_DOLOCILA.DATUM_KON >= '+FormatSQLDate(FDatumOd)+')';
      Pogoj := Pogoj+' AND (REZERV_DOLOCILA.DATUM_ZAC <= '+FormatSQLDate(FDatumDo)+')';
      if Recepcija_prm='DELFIN' then
        Sort := #13'ORDER BY REZERV_DOLOCILA.OBRAT_ID,REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_ID'
      else
        Sort := #13'ORDER BY REZERV_DOLOCILA.OBRAT_ID,REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.NAZIV_OSEBA,REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_ID';
    end
  else if Vrsta=3 then                   {po datumu opcije}
    begin
      Pogoj := Pogoj+' AND (REZERVACIJA.DAT_OPCIJA >= '+FormatSQLDate(FDatumOd)+')';
      Pogoj := Pogoj+' AND (REZERVACIJA.DAT_OPCIJA <= '+FormatSQLDate(FDatumDo)+')';
      if Recepcija_prm='DELFIN' then
        Sort := #13'ORDER BY REZERV_DOLOCILA.OBRAT_ID,REZERVACIJA.DAT_OPCIJA,REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_ID'
      else
        Sort := #13'ORDER BY REZERV_DOLOCILA.OBRAT_ID,REZERVACIJA.DAT_OPCIJA,REZERV_DOLOCILA.NAZIV_OSEBA,REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_ID';
    end
  else
    begin                                {po datumu vpisa}
      Pogoj := Pogoj+' AND (REZERVACIJA.DAT_REZERVACIJA >= '+FormatSQLDate(FDatumOd)+')';
      Pogoj := Pogoj+' AND (REZERVACIJA.DAT_REZERVACIJA <= '+FormatSQLDate(FDatumDo)+')';
      if Recepcija_prm='DELFIN' then
        Sort := #13'ORDER BY REZERV_DOLOCILA.OBRAT_ID,REZERVACIJA.DAT_REZERVACIJA,REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_ID'
      else
        Sort := #13'ORDER BY REZERV_DOLOCILA.OBRAT_ID,REZERVACIJA.DAT_REZERVACIJA,REZERV_DOLOCILA.NAZIV_OSEBA,REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_ID';
    end;

  if not FVsi then begin
    if Vrsta=5 then
      Pogoj := Pogoj+' AND (REZERV_DOLOCILA.DATUM_KON >= '+FormatSQLDate(Date)+')'
    else
      Pogoj := Pogoj+' AND (REZERV_DOLOCILA.DATUM_ZAC >= '+FormatSQLDate(Date)+')';
  end;

  if FPogodb then
    Pogoj := Pogoj+' AND (nvl(REZERVACIJA.POGODBA_ID,0) <> 0)';

  if dmGlaveRezervacij.TekociStatus<>'' {FStatus<6} then
    Pogoj := Pogoj+' AND (REZERVACIJA.STATUS='''+CrkeStatusa[FStatus+1]+''')'
  else begin
    if (Recepcija_prm<>'KRKA_ZDR') AND (Recepcija_prm<>'KRKA_ZDR') then
      Pogoj := Pogoj+' AND (REZERVACIJA.STATUS<>'''+'Z'+''')';
  end;

  if not FStorno then
    Pogoj := Pogoj+' AND (nvl(REZERV_DOLOCILA.STATUS,'''+' '+''')<>'''+'S'+''')';

  if FSamoStorno then
    Pogoj := Pogoj+' AND (nvl(REZERV_DOLOCILA.STATUS,'''+' '+''')='''+'S'+''')';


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

  if (rgSkupine.ItemIndex=1) then begin
    if (Kreditor<>0) then
      Pogoj := Pogoj+' AND (REZERVACIJA.PARTNER_ID = '+IntToStr(Kreditor)+')'
    else
      Pogoj := Pogoj+' AND (nvl(REZERVACIJA.PARTNER_ID,0) <> 0)';
  end;

  if (rgOseba.ItemIndex=1) AND (OsebaId<>0) then
    Pogoj := Pogoj+' AND (REZERVACIJA.OSEBA_ID = '+IntToStr(OsebaId)+')';

  if (rgCenik.ItemIndex=1) AND (CenikId<>0) then
    Pogoj := Pogoj+' AND (nvl(REZERV_STOR.POGODBA_ID,REZERV_DOLOCILA.POGODBA_ID) = '+IntToStr(CenikId)+')';
end;

procedure TdlgKriterijRezervacije.btnF5Click(Sender: TObject);
begin
  FVrsta := 7;
  UpostevajVrsto;
end;

procedure TdlgKriterijRezervacije.btnF7Click(Sender: TObject);
begin
  FVrsta := 1;
  UpostevajVrsto;
end;

procedure TdlgKriterijRezervacije.btnF8Click(Sender: TObject);
begin
  FVrsta := 0;
  UpostevajVrsto;
end;

procedure TdlgKriterijRezervacije.btnF9Click(Sender: TObject);
begin
  FVrsta := 2;
  UpostevajVrsto;
end;

procedure TdlgKriterijRezervacije.btnF10Click(Sender: TObject);
begin
  FVrsta := 3;
  UpostevajVrsto;
end;

procedure TdlgKriterijRezervacije.btnF11Click(Sender: TObject);
begin
  FVrsta := 4;
  UpostevajVrsto;
end;

procedure TdlgKriterijRezervacije.btnF12Click(Sender: TObject);
begin
  FVrsta := 5;
  UpostevajVrsto;
end;

procedure TdlgKriterijRezervacije.btnF13Click(Sender: TObject);
begin
  if (ActiveControl<>edKreditor) AND (ActiveControl<>edTipG) AND (ActiveControl<>edTipP) AND
     (ActiveControl<>edProdKanal) AND (ActiveControl<>edDrzava) AND (ActiveControl<>edRegija) AND (ActiveControl<>edOseba) AND (ActiveControl<>edCenik) then begin
    FVrsta := 6;
    UpostevajVrsto;
  end;
end;

procedure TdlgKriterijRezervacije.FormKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  case Key of
  VK_F7  : btnF7Click(Sender);
  VK_F5  : btnF5Click(Sender);
  VK_F8  : btnF8Click(Sender);
  VK_F9  : btnF9Click(Sender);
  VK_F10 : btnF10Click(Sender);
  VK_F11 : btnF11Click(Sender);
  VK_F6  : btnF13Click(Sender);
  end;
end;

procedure TdlgKriterijRezervacije.edDatumOdExit(Sender: TObject);
var
  Datum : TDateTime;
begin
  try
    Datum := Int(StrToDate(edDatumOd.Text));
    FDatumOd := Datum;

    if FDatumDo < FDatumOd then begin
      FDatumDo := FDatumOd;
      edDatumDo.Text := DateToStr(FDatumDo);
    end;
  except
    SplosnaNapaka('Napaèen datum !');
    ActiveControl := edDatumOd;
  end;
end;

procedure TdlgKriterijRezervacije.edDatumDoExit(Sender: TObject);
var
  Datum : TDateTime;
begin
  try
    Datum := Int(StrToDate(edDatumDo.Text));
    FDatumDo := Datum;
  except
    SplosnaNapaka('Napaèen datum !');
    ActiveControl := edDatumDo;
  end;
end;


procedure TdlgKriterijRezervacije.cbStatusChange(Sender: TObject);
begin
  FStatus := cbStatus.ItemIndex;

  with dmGlaveRezervacij,cbStatus do
    if ItemIndex=Items.Count-1 then { vsi }
      TekociStatus := ''
    else
      TekociStatus := CrkeStatusa[ItemIndex+1];

  if dmGlaveRezervacij.JeNapotnica then begin
    Label9.Caption :=  PrevedenTekst('- Po datumu prejema');
    Label13.Caption := PrevedenTekst('- Po datumu izdaje');
    cbStorno.Visible := true;
    cbVsiObrati.Checked := true;
  end
  else begin
    Label9.Caption :=  PrevedenTekst('- Po datumu opcije');
    Label13.Caption := PrevedenTekst('- Po datumu vpisa');
    cbStorno.Visible := true;
  end;
end;

procedure TdlgKriterijRezervacije.rgTip_GostClick(Sender: TObject);
begin
  if rgTip_Gost.ItemIndex = 0 then begin
    edTipG.Visible := false;
    NazivTipG.Visible := false;
    Label15.Visible := false;
  end
  else begin
    edTipG.Visible := true;
    NazivTipG.Visible := true;
    Label15.Visible := true;
  end;
end;

procedure TdlgKriterijRezervacije.rgTip_ProgramClick(Sender: TObject);
begin
  if rgTip_Program.ItemIndex = 0 then begin
    edTipP.Visible := false;
    NazivTipP.Visible := false;
    Label17.Visible := false;
  end
  else begin
    edTipP.Visible := true;
    NazivTipP.Visible := true;
    Label17.Visible := true;
  end;
end;

procedure TdlgKriterijRezervacije.rgProdKanalClick(Sender: TObject);
begin
  if rgProdKanal.ItemIndex = 0 then begin
    edProdKanal.Visible := false;
    NazivProdKanal.Visible := false;
    Label11.Visible := false;
  end
  else begin
    edProdKanal.Visible := true;
    NazivProdKanal.Visible := true;
    Label11.Visible := true;
  end;
end;

procedure TdlgKriterijRezervacije.rgDrzavaClick(Sender: TObject);
begin
  if rgDrzava.ItemIndex = 0 then begin
    edDrzava.Visible := false;
    NazivDrzava.Visible := false;
    Label20.Visible := false;
  end
  else begin
    edDrzava.Visible := true;
    NazivDrzava.Visible := true;
    Label20.Visible := true;
  end;
end;

procedure TdlgKriterijRezervacije.rgRegijaClick(Sender: TObject);
begin
  if rgRegija.ItemIndex = 0 then begin
    edRegija.Visible := false;
    NazivRegija.Visible := false;
    Label29.Visible := false;
  end
  else begin
    edRegija.Visible := true;
    NazivRegija.Visible := true;
    Label29.Visible := true;
  end;
end;

procedure TdlgKriterijRezervacije.rgSkupineClick(Sender: TObject);
begin
  if rgSkupine.ItemIndex = 0 then begin
    edKreditor.Visible := false;
    NazivKreditor.Visible := false;
    Label19.Visible := false;
  end
  else begin
    edKreditor.Visible := true;
    NazivKreditor.Visible := true;
    Label19.Visible := true;
  end;
end;

procedure TdlgKriterijRezervacije.rgOsebaClick(Sender: TObject);
begin
  if rgOseba.ItemIndex = 0 then begin
    edOseba.Visible := false;
    NazivOseba.Visible := false;
    Label23.Visible := false;
  end
  else begin
    edOseba.Visible := true;
    NazivOseba.Visible := true;
    Label23.Visible := true;
  end;
end;

procedure TdlgKriterijRezervacije.rgCenikClick(Sender: TObject);
begin
  if rgCenik.ItemIndex = 0 then begin
    edCenik.Visible := false;
    NazivCenik.Visible := false;
    Label25.Visible := false;
  end
  else begin
    edCenik.Visible := true;
    NazivCenik.Visible := true;
    Label25.Visible := true;
  end;
end;

procedure TdlgKriterijRezervacije.edKreditorKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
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

procedure TdlgKriterijRezervacije.edTipGKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
var
  Sif : LongInt;
  Naz : string;
begin
  case Key of
    VK_F2     : if ListaTipovGosta(0, Sif,Naz) then begin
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

procedure TdlgKriterijRezervacije.edTipPKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
var
  Sif : LongInt;
  Naz : string;
begin
  case Key of
    VK_F2     : if ListaTipovProgramov(0, Sif,Naz) then begin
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

procedure TdlgKriterijRezervacije.edProdKanalKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
var
  Sif : LongInt;
  Naz : string;
begin
  case Key of
    VK_F2     : if ListaProdKanalov(0,0, Sif,Naz) then begin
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

procedure TdlgKriterijRezervacije.edRegijaKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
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

procedure TdlgKriterijRezervacije.edDrzavaKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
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

procedure TdlgKriterijRezervacije.edOsebaKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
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

procedure TdlgKriterijRezervacije.edCenikKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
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

procedure TdlgKriterijRezervacije.cbStornoClick(Sender: TObject);
begin
  if not cbStorno.Checked then
    cbSamoStorno.Checked := cbStorno.Checked;
end;

procedure TdlgKriterijRezervacije.cbSamoStornoClick(Sender: TObject);
begin
  if cbSamoStorno.Checked then
    cbStorno.Checked := cbSamoStorno.Checked;
end;

procedure TdlgKriterijRezervacije.cbDestinacChange(Sender: TObject);
begin
  IzbranaDestinac := SifraDestinacIzPozicije(cbDestinac.ItemIndex);
  KreirajSeznamObratov_plahta;
  cbObrat.Items.Assign(SeznamObratov_plahta);

  cbObrat.ItemIndex := 0;
end;

end.
