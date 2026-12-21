unit DialogStoritveOsnova;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, ExtCtrls, StdCtrls, Buttons, DBCtrls, Mask,
  DataStoritve, Grids, DBGrids, wwdbdatetimepicker;

type
  TdlgStoritveOsnova = class(TForm)
    pnlNazivi: TPanel;
    fldNaziv: TDBEdit;
    Label1: TLabel;
    pnlObrok: TPanel;
    Label9: TLabel;
    fldSifra: TDBEdit;
    lblTipObroka: TLabel;
    cbTipObroka: TComboBox;
    pnlGumbi: TPanel;
    btnPotrditev1: TBitBtn;
    BitBtn1: TBitBtn;
    BitBtn4: TBitBtn;
    pnlCena: TPanel;
    lblZZZS: TLabel;
    fldZZZS: TDBEdit;
    lblNorma: TLabel;
    fldNorma: TDBEdit;
    cbSestavljena: TCheckBox;
    Label3: TLabel;
    fldTarifa: TDBLookupComboBox;
    DBEdit1: TDBEdit;
    Label2: TLabel;
    Label6: TLabel;
    fldKriterij: TDBLookupComboBox;
    Label4: TLabel;
    fldVrstaPop: TDBLookupComboBox;
    pnlPaket: TPanel;
    pnlMetra: TPanel;
    cbPopust: TCheckBox;
    cbProviz: TCheckBox;
    rgPaket: TRadioGroup;
    Label5: TLabel;
    Label7: TLabel;
    DBEdit2: TDBEdit;
    cbOdbitek: TCheckBox;
    cbNa_sobo: TCheckBox;
    Label8: TLabel;
    DBEdit3: TDBEdit;
    DBEdit4: TDBEdit;
    Label10: TLabel;
    DBEdit5: TDBEdit;
    cbM_H: TCheckBox;
    cbM_A: TCheckBox;
    wwDBDateTimePicker1: TwwDBDateTimePicker;
    Label11: TLabel;
    DBEdit6: TDBEdit;
    pnlTB: TPanel;
    Label12: TLabel;
    DBEdit7: TDBEdit;
    DBEdit8: TDBEdit;
    cbNeaktivna: TCheckBox;
    DBEdit9: TDBEdit;
    pnlMKT: TPanel;
    Label13: TLabel;
    DBEdit10: TDBEdit;
    DBEdit11: TDBEdit;
    procedure FormCreate(Sender: TObject);
    procedure fldSifraExit(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cbSestaljenaClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure cbPopustClick(Sender: TObject);
    procedure cbProvizClick(Sender: TObject);
    procedure rgPaketClick(Sender: TObject);
    procedure cbOdbitekClick(Sender: TObject);
    procedure cbNa_soboClick(Sender: TObject);
    procedure DBEdit3KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBEdit3Exit(Sender: TObject);
    procedure cbM_HClick(Sender: TObject);
    procedure cbM_AClick(Sender: TObject);
    procedure DBEdit7KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBEdit7Exit(Sender: TObject);
    procedure cbNeaktivnaClick(Sender: TObject);
    procedure DBEdit10KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBEdit10Exit(Sender: TObject);
  public
    { Private declarations }
    FVrstaOperacije : Integer;
    FdmStoritve : TdmStoritve; { za dinamicno povezavo na razlicne dm }

    procedure PripraviTipObroka(const Tip:string);
    procedure InicializirajFormo;
    function  IzvediOperacijo(VrstaOperacije:Integer):Boolean;
    procedure PripravaPodatkov(VrstaOperacije:Integer);
    function Glava(VrstaOperacije:Integer):string;
    procedure PostaviDimenzijeForme;virtual;
  protected
    procedure PripraviFormo(VrstaOperacije:Integer);virtual;
    { 0 - novi, 1 - spreminjanje, 2 - nova sestavina, 3 - sprememba sestavine }
    procedure PoazurirajDS;
  public
    { Public declarations }
    procedure Dodajanje;virtual;
    procedure Spreminjanje;virtual;
  end;

var
  dlgStoritveOsnova: TdlgStoritveOsnova;

implementation

uses DataImena, FinGlob, DataStoritveZaIzbiro, DataStoritveOsnova,
  DialogOsnova, DB, Global_params, DataStor_kriterij, UnitListeREC,
  UnitPrevod;

{$R *.DFM}

{ pomozne rutine za doseganje posameznih polj naziva in cene }

{ priprava vsebine panele }

procedure TdlgStoritveOsnova.PripraviTipObroka(const Tip:string);
begin
  cbTipObroka.ItemIndex := CrkaTipaObrokaVIndeks(Tip);
end;

procedure TdlgStoritveOsnova.PripraviFormo(VrstaOperacije:Integer);
{ 0 - novi, 1 - spreminjanje, 2 - nova sestavina, 3 - sprememba sestavine }
var
  ZdravStoritev,JeObrok : Boolean;
  Vrsta : Integer;
begin
  with FdmStoritve do
    begin
      Vrsta := tblStoritve['VRSTA_STORITVE'];
      ZdravStoritev := StoritevJeZdrav(Vrsta);
      JeObrok := StoritevJeObrok(Vrsta);
      cbTipObroka.Visible := JeObrok;
      lblTipObroka.Visible := JeObrok;
      if JeObrok then
        PripraviTipObroka(FdmStoritve.tblStoritve['TIP_OBROK']);

      cbSestavljena.Visible := StoritevJeZdrav(Vrsta) OR ((Vrsta=5) {AND (Recepcija_prm='GOLF')}) OR (Vrsta=8);

      Label4.Visible := not (Vrsta in [1,2,4]);
      fldVrstaPop.Visible := not (Vrsta in [1,2,4]);

      fldZZZS.Visible  := false{ZdravStoritev};
      fldNorma.Visible := false{ZdravStoritev};
      lblZZZS.Visible  := false{ZdravStoritev};
      lblNorma.Visible := false{ZdravStoritev};

      pnlMetra.Visible := (PisiMetra_prm OR PisiKonica_prm) AND (Vrsta in [3,5]);

      pnlPaket.Visible := {(Recepcija_prm='CATEZ') AND} (not (Vrsta in [1,2,4]));
      cbNa_sobo.Enabled := Vrsta = 3;
      Label10.Visible := Vrsta = 3;
      DBEdit5.Visible := Vrsta = 3;
      {cbPopust.Enabled := Vrsta = 3;}

      cbOdbitek.Enabled := Vrsta = 3;
      rgPaket.Enabled := Vrsta = 3;
      cbOdbitek.Visible := Odbitek_prm;
      rgPaket.Visible := Odbitek_prm;
      Label5.Visible := Odbitek_prm;

      pnlTB.Visible := (TrgBlago_prm <> '') AND (Vrsta in [5,7]);
      pnlMKT.Visible := Recepcija_prm = 'HIT';
    end;
  PostaviDimenzijeForme;
end;

procedure TdlgStoritveOsnova.PostaviDimenzijeForme;
{ poazurira dimenzije forme glede na trenutno vidna polja }
var
  H : Integer;
begin

  H := pnlObrok.Height+pnlNazivi.Height+110{pnlCena.Height}+pnlGumbi.Height;

  if pnlPaket.Visible then
    H := H + pnlPaket.Height;

  if pnlMetra.Visible then
    H := H + pnlMetra.Height;

  if pnlTB.Visible then
    H := H + pnlTB.Height;

  if pnlMKT.Visible then
    H := H + pnlMKT.Height;

  ClientHeight := H;
  { centriramo formo }
  Centriraj(Self);
end;

{ kreiranje forme }

procedure TdlgStoritveOsnova.InicializirajFormo;
{ kreira osnovno formo }
var
  i : Integer;
begin
  fldZZZS.Top := cbTipObroka.Top;
  fldNorma.Top := cbTipObroka.Top;
  lblZZZS.Top := lblTipObroka.Top;
  lblNorma.Top := lblTipObroka.Top;
  with dmImena do
    begin
      { tip obroka }
      cbTipObroka.Items.Clear;
      for i:=0 to SteviloObrokov-1 do
        cbTipObroka.Items.Add(ImeObroka[i]);
      PripraviTipObroka(ImeObroka[0]);
    end;
  PostaviDimenzijeForme;
end;

procedure TdlgStoritveOsnova.PoazurirajDS;
{ poazurira ds vseh polj }
begin
  fldSifra.DataSource := FdmStoritve.dsStoritve;
  fldZZZS.DataSource  := FdmStoritve.dsStoritve;
  fldNorma.DataSource := FdmStoritve.dsStoritve;
  fldNaziv.DataSource := FdmStoritve.dsStoritve;
  fldTarifa.DataSource := FdmStoritve.dsStoritve;
  fldKriterij.DataSource := FdmStoritve.dsStoritve;
end;

procedure TdlgStoritveOsnova.FormCreate(Sender: TObject);
begin
  { izbira pravega dm }
  if Caption='dlgStoritve' then { osnovni dialog za storitve }
    FdmStoritve := dmStoritve
  else
    FdmStoritve := dmStoritveZaIzbiro;
  PoazurirajDS;
  InicializirajFormo;
  OnKeyPress := dlgOsnova.FormKeyPress;

  if not Kriterij_prm then begin
    Label6.Visible := false;
    DBEdit9.Visible := false;
    fldKriterij.Visible := false;
  end;
end;

{ izvajanje operacije }

function TdlgStoritveOsnova.Glava(VrstaOperacije:Integer):string;
begin
  case VrstaOperacije of
  0 : Result := PrevedenTekst('dodajanje nove');
  1 : Result := PrevedenTekst('sprememba podatkov');
  end;
  Result := dmImena.ImeVrste[FdmStoritve.tblStoritveVRSTA_STORITVE.AsInteger]+' - '+Result;
end;

procedure TdlgStoritveOsnova.PripravaPodatkov(VrstaOperacije:Integer);
begin
  FVrstaOperacije := VrstaOperacije;
  FdmStoritve.PripraviZapisStoritve(VrstaOperacije);
  Caption := Glava(VrstaOperacije);
end;

function TdlgStoritveOsnova.IzvediOperacijo(VrstaOperacije:Integer):Boolean;
begin
  Result := True;
  PripravaPodatkov(VrstaOperacije);
  PripraviFormo(VrstaOperacije);
  if cbTipObroka.Visible then
    ActiveControl := cbTipObroka
  else if fldZZZS.Visible then
    ActiveControl := fldZZZS
  else
    ActiveControl := fldNaziv;
  try
    Result := ShowModal=mrOk;
    if Result then
      begin
        { popravimo polje za obrok }
        if FdmStoritve.tblStoritve.State=dsBrowse then
          FdmStoritve.tblStoritve.Edit;
        if cbTipObroka.Visible then
          FdmStoritve.tblStoritve['TIP_OBROK'] := cbTipObroka.Text[1];
        FdmStoritve.tblStoritve.Post;
      end
    else
      FdmStoritve.tblStoritve.Cancel;
  except
    FdmStoritve.tblStoritve.Cancel;
  end;
end;

procedure TdlgStoritveOsnova.Dodajanje;
begin
  IzvediOperacijo(0);
end;

procedure TdlgStoritveOsnova.Spreminjanje;
begin
  IzvediOperacijo(1);
end;

procedure TdlgStoritveOsnova.fldSifraExit(Sender: TObject);
var
  Vrsta,Sifra : Integer;
begin
  with FdmStoritve do
    begin
      Vrsta := tblStoritve['VRSTA_STORITVE'];
      Sifra := tblStoritve['STORITEV_ID'];
      case FdmStoritve.PreveriSifro of
      0 : begin { nova sifra }
            if FVrstaOperacije = 1 then { smo v edit modu }
              begin
                FdmStoritve.tblStoritve.Cancel;
                FVrstaOperacije := FVrstaOperacije-1; { v insert nacin }
                Caption := Glava(FVrstaOperacije);
                FdmStoritve.PripraviZapisStoritve(4);
                tblStoritve['VRSTA_STORITVE'] := Vrsta;
                tblStoritve['STORITEV_ID'] := Sifra;
                PripraviFormo(FVrstaOperacije);
                FdmStoritve.tblStoritveNAZIV.FocusControl;
              end;
          end;
      1 : begin { ista sifra }
            { nic }
          end;
      2 : begin { sifra, ki ze obstaja }
            FdmStoritve.tblStoritve.Cancel;
            FdmStoritve.tblStoritve.GotoCurrent(dmStoritveOsnova.tblStoritve);
            if FVrstaOperacije = 0 then { smo v insert modu }
              FVrstaOperacije := FVrstaOperacije+1; { v edit nacin }
            PripravaPodatkov(FVrstaOperacije);
            PripraviFormo(FVrstaOperacije);
            FdmStoritve.tblStoritveNAZIV.FocusControl;
          end;
      end;
    end;
end;

procedure TdlgStoritveOsnova.FormShow(Sender: TObject);
begin
  cbSestavljena.Checked := dmStoritve.tblStoritveSTS_AKT.AsInteger=1;
  cbNeaktivna.Checked := dmStoritve.tblStoritveNEAKTIVNO.AsString='1';
  cbPopust.Checked := dmStoritve.tblStoritveNI_POPUST.AsInteger=0;
  cbProviz.Checked := dmStoritve.tblStoritveNI_PROVIZIJA.AsInteger=0;
  cbOdbitek.Checked := dmStoritve.tblStoritveODBITEK_DAN.AsInteger=1;
  cbNa_sobo.Checked := dmStoritve.tblStoritveCENA_NA_SOBO.AsInteger=1;
  rgPaket.ItemIndex := dmStoritve.tblStoritveOBLIKA_PAKETA.AsInteger;
  cbM_H.Checked := dmStoritve.tblStoritveM_HOTEL_OK.AsInteger=1;
  cbM_A.Checked := dmStoritve.tblStoritveM_ACCESS_OK.AsInteger=1;
end;

procedure TdlgStoritveOsnova.cbSestaljenaClick(Sender: TObject);
begin
  dmStoritve.tblStoritveSTS_AKT.AsInteger := Ord(cbSestavljena.Checked);
end;

procedure TdlgStoritveOsnova.cbNeaktivnaClick(Sender: TObject);
begin
  dmStoritve.tblStoritveNEAKTIVNO.AsInteger := Ord(cbNeaktivna.Checked);
end;

procedure TdlgStoritveOsnova.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  if ModalResult = mrOK then begin
    if (dmStoritve.tblStoritveNaziv.AsString = '') then begin
      ActiveControl := fldNaziv;
      CanClose := false;
      Exit;
    end;

    if DDV_prm AND (dmStoritve.tblStoritveNazivTarife.AsString = '') then begin
      ActiveControl := fldTarifa;
      CanClose := false;
      Exit;
    end;

    if Kriterij_prm AND (dmStoritve.tblStoritveNazivKriterija.AsString = '') then begin
      ActiveControl := fldKriterij;
      CanClose := false;
      Exit;
    end;
  end;
end;

procedure TdlgStoritveOsnova.cbPopustClick(Sender: TObject);
begin
  dmStoritve.tblStoritveNI_POPUST.AsInteger := Ord(not cbPopust.Checked);
end;

procedure TdlgStoritveOsnova.cbProvizClick(Sender: TObject);
begin
  dmStoritve.tblStoritveNI_PROVIZIJA.AsInteger := Ord(not cbProviz.Checked);
end;

procedure TdlgStoritveOsnova.rgPaketClick(Sender: TObject);
begin
  dmStoritve.tblStoritveOBLIKA_PAKETA.AsInteger := rgPaket.ItemIndex;
end;

procedure TdlgStoritveOsnova.cbOdbitekClick(Sender: TObject);
begin
 dmStoritve.tblStoritveODBITEK_DAN.AsInteger := Ord(cbOdbitek.Checked);
end;

procedure TdlgStoritveOsnova.cbNa_soboClick(Sender: TObject);
begin
 dmStoritve.tblStoritveCENA_NA_SOBO.AsInteger := Ord(cbNa_sobo.Checked);
end;

procedure TdlgStoritveOsnova.DBEdit3KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var sifra:integer;
    naziv:string;
begin
  case key of
    VK_F2 : begin
              Key:=0;
              if ListaSTR_MEST_all(sifra,naziv) then begin
                dmStoritve.tblStoritveSTR_MESTO_ID.AsInteger := sifra;
              end;
            end;
  end;
end;

procedure TdlgStoritveOsnova.DBEdit10Exit(Sender: TObject);
var
  naziv, Tekst : string;
begin
    naziv:=NazivTipStoritev(dmStoritve.tblStoritveMKT_TIP_STORITVE_ID.AsInteger);
    if(naziv='')then begin
      if Prevedi_prm then
        Tekst := 'Ne postoji!'
      else
        Tekst := 'Tip storitve ne obstaja!';

      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
      ActiveControl:=DBEdit10;
      DBEdit10.SelectAll;
    end;
end;

procedure TdlgStoritveOsnova.DBEdit10KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var sifra:integer;
    naziv:string;
begin
  case key of
    VK_F2 : begin
              Key:=0;
              if ListaTipStoritev(sifra,naziv) then begin
                dmStoritve.tblStoritveMKT_TIP_STORITVE_ID.AsInteger := sifra;
              end;
            end;
  end;
end;

procedure TdlgStoritveOsnova.DBEdit3Exit(Sender: TObject);
var
  naziv, Tekst : string;
begin
  if dmStoritve.tblStoritveSTR_MESTO_ID.AsInteger <> 0 then begin
    naziv:=NazivSTR_MEST(dmStoritve.tblStoritveSTR_MESTO_ID.AsInteger);
    if(naziv='')then begin
      if Prevedi_prm then
        Tekst := 'Troškovno mesto ne postoji!'
      else
        Tekst := 'Stroškovno mesto ne obstaja!';

      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
      ActiveControl:=DBEdit3;
      DBEdit3.SelectAll;
    end;
  end;
end;

procedure TdlgStoritveOsnova.cbM_HClick(Sender: TObject);
begin
 dmStoritve.tblStoritveM_HOTEL_OK.AsInteger := Ord(cbM_H.Checked);
end;

procedure TdlgStoritveOsnova.cbM_AClick(Sender: TObject);
begin
 dmStoritve.tblStoritveM_ACCESS_OK.AsInteger := Ord(cbM_A.Checked);
end;

procedure TdlgStoritveOsnova.DBEdit7KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var sifra:integer;
    naziv:string;
begin
  case key of
    VK_F2 : begin
              Key:=0;
              if ListaGAST_Nivo4(sifra,naziv) then begin
                dmStoritve.tblStoritveVEZNASIFRA_ID.AsInteger := sifra;
              end;
            end;
  end;
end;

procedure TdlgStoritveOsnova.DBEdit7Exit(Sender: TObject);
var
  naziv, Tekst : string;
begin
  if (dmStoritve.tblStoritveVEZNASIFRA_ID.AsString <> '') AND
     (dmStoritve.tblStoritveVEZNASIFRA_ID.AsInteger <> 0) then begin
    naziv:=NazivGAST_Nivo4(dmStoritve.tblStoritveVEZNASIFRA_ID.AsInteger);
    if(naziv='')then begin
      if Prevedi_prm then
        Tekst := 'Ne postoji!'
      else
        Tekst := 'Trgovsko blago ne obstaja!';

      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
      ActiveControl:=DBEdit7;
      DBEdit7.SelectAll;
    end;
  end;
end;

end.
