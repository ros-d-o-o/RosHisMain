unit FormSobaMain;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, Menus, ExtCtrls, Buttons;

type
  TfrmRecpSobMain = class(TForm)
    StatusBar1: TStatusBar;
    MainMenu: TMainMenu;
    miPrijava: TMenuItem;
    miOdjava: TMenuItem;
    pnlReceptor: TPanel;
    Receptor: TLabel;
    btnBelezke: TButton;
    btnHotel: TBitBtn;
    cbObrat: TComboBox;
    btnProsteSobe: TButton;
    btnBlokirane: TButton;
    Button1: TButton;
    btnRezervac: TButton;
    btnPredcasni: TButton;
    btnOdhodRez: TButton;
    btnSobarice: TButton;
    btnOdhodi: TButton;
    btnGostiABC: TButton;
    btnGibanje: TButton;
    btnStatusiG: TButton;
    btnNapakeSob: TButton;
    procedure miPrijavaClick(Sender: TObject);
    procedure miOdjavaClick(Sender: TObject);
    procedure UpostevajUporabnika;
    procedure FormShow(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure btnBelezkeClick(Sender: TObject);
    procedure btnHotelClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure cbObratChange(Sender: TObject);
    procedure btnSobariceClick(Sender: TObject);
    procedure btnProsteSobeClick(Sender: TObject);
    procedure btnBlokiraneClick(Sender: TObject);
    procedure btnOdhodRezClick(Sender: TObject);
    procedure btnOdhodiClick(Sender: TObject);
    procedure btnPredcasniClick(Sender: TObject);
    procedure btnGostiABCClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure btnRezervacClick(Sender: TObject);
    procedure btnStatusiGClick(Sender: TObject);
    procedure btnGibanjeClick(Sender: TObject);
    procedure btnNapakeSobClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmRecpSobMain: TfrmRecpSobMain;

implementation

uses Globals, InitRec_liste, InitBelezke,
     UnitListeREC, Global_params, DataSQL, AppGlob, StrFunc,
     UnitKonvertSQL, DialogHotel,
     DataListe, FormOdhodi, FormOdhodiSaldo, FormSobarice, FormListaRezerv, FormProsteSobe, FormGibanjeZased, FormGostiABC,
     FormOdhodiRezervacije, FormListaPrispeli, FormBlokiraneSobe, FormPredcasniOdh, FormStatusiGostov,
     DataBelezke, FormPozabljeni, FormDodajPozabljeni, FormNapakeSob, FormDodajNapakeSob, UnitPrevod,
  UnitPrivilegiji, FormCitanjeOsebe, FormCitanjeOsebeAd;

{$R *.DFM}

procedure TfrmRecpSobMain.btnBelezkeClick(Sender: TObject);
begin
  try
    if frmPozabljeni = nil then
       frmPozabljeni:=TfrmPozabljeni.create(self);
    if frmDodajPozabljeni = nil then
       frmDodajPozabljeni:=TfrmDodajPozabljeni.create(self);
    Prevedi_formo(18, frmPozabljeni);
    Prevedi_formo(18, frmDodajPozabljeni);

    frmPozabljeni.ObdelajPozabljenePredmete;
  finally
    frmPozabljeni.Free;
    frmPozabljeni:=Nil;
    frmDodajPozabljeni.Free;
    frmDodajPozabljeni:=Nil;
  end;
end;

procedure TfrmRecpSobMain.btnNapakeSobClick(Sender: TObject);
begin
  try
    if frmNapakeSob = nil then
       frmNapakeSob:=TfrmNapakeSob.create(self);
    if frmDodajNapakeSob = nil then
       frmDodajNapakeSob:=TfrmDodajNapakeSob.create(self);
    Prevedi_formo(18, frmNapakeSob);
    Prevedi_formo(18, frmDodajNapakeSob);

    frmNapakeSob.ObdelajNapakeSob;
  finally
    frmNapakeSob.Free;
    frmNapakeSob:=Nil;
    frmDodajNapakeSob.Free;
    frmDodajNapakeSob:=Nil;
  end;
end;

procedure TfrmRecpSobMain.UpostevajUporabnika;
var
  Vidno : Boolean;
  Projekt_id : integer;

  function PrivilegijOK : boolean;
  begin
    Result := true;

    if CheckUporabnik_prm then begin
      Result := false;

      if AppGlob.Privilegiji <> '' then
        Result := AppGlob.Privilegiji[1] = 'X'
    end;
  end;

  procedure NastaviGumbe;
  var
    i : integer;
  begin
    for i := 0 to frmRecpSobMain.ComponentCount - 1 do begin

      if (frmRecpSobMain.Components[i] is TButton) AND
         (frmRecpSobMain.Components[i] as TButton).Visible then
        (frmRecpSobMain.Components[i] as TButton).Enabled := privilegiji.dovoljeno(false,(frmRecpSobMain.Components[i] as TButton).Caption);

    end;
  end;

begin
  Vidno := AppGlob.Uporabnik>0;

  if Vidno then
    Receptor.Caption := AppGlob.UporabnikovNaziv
  else
    Receptor.Caption := '';

  {miPrijava.Visible := not Vidno;}

  btnHotel.Enabled := Vidno;
  btnSobarice.Enabled := Vidno;
  btnBelezke.Enabled := Vidno;
  btnGibanje.Enabled := Vidno;
  btnGostiABC.Enabled := Vidno;
  btnStatusiG.Enabled := Vidno;
  btnProsteSobe.Enabled := Vidno;
  btnBlokirane.Enabled := Vidno;
  btnOdhodi.Enabled := Vidno;
  btnOdhodRez.Enabled := Vidno;
  btnPredcasni.Enabled := Vidno;
  btnRezervac.Enabled := Vidno;
  Button1.Enabled := Vidno;
  btnNapakeSob.Enabled := Vidno;

  if dlgHotel.Visible then
    dlgHotel.Close;


  Glob_DeleteGost := false;
  Glob_SpremembaBivRac := false;
  Glob_NeuporabnaSoba := true;
  Glob_StatusSobe := true;
  Glob_KK_Gost := false;
  Glob_Napaka_insert := false;
  Glob_Napaka_delete := false;
  try
    if (Recepcija_prm = 'KRKA_ZDR') OR (Recepcija_prm = 'BLED_GHT') then
      Projekt_id := 69
    else
      Projekt_id := 60;

    privilegiji.Nastavi_Menije(true,MainMenu,AppGlob.Uporabnik,Projekt_id);
    Glob_Napaka_insert   := privilegiji.dovoljeno(False,'Napaka_sobe_nova');
    Glob_Napaka_delete   := privilegiji.dovoljeno(False,'Napaka_sobe_bisi');
    if (Recepcija_prm='HIT') and (not Prevedi_prm) then begin
      Glob_NeuporabnaSoba := privilegiji.dovoljeno(False,'Postavitev_sobe_neuporabna');
      Glob_BrezhibnaSoba := privilegiji.dovoljeno(False,'Postavitev_sobe_brezhibna');
    end;

    if (Recepcija_prm='PALACE') and (not Prevedi_prm) and (not PrevediAll_prm) then begin
      Glob_NeuporabnaSoba := privilegiji.dovoljeno(False,'Postavitev_sobe_neuporabna');
      Glob_StatusSobe := privilegiji.dovoljeno(False,'Postavitev_statusa_sobe');
    end;

    if PrioriteteDaNe then
      NastaviGumbe;

  except
  end;

  miPrijava.Enabled := true;
  miOdjava.Enabled := true;
end;

procedure TfrmRecpSobMain.miPrijavaClick(Sender: TObject);
begin
  if FDprijava then Begin
    if frmcitanjeosebeAD.PrecitajOsebo(appglob.Uporabnik) then
      UpostevajUporabnika;
  end
  else begin
    if frmCitanjeOsebe.PrecitajOsebo(appglob.Uporabnik,Preverigeslo_prm) then
      UpostevajUporabnika;
  end;
end;

procedure TfrmRecpSobMain.miOdjavaClick(Sender: TObject);
begin
  OdjavaUporabnika;
  UpostevajUporabnika;
end;

procedure TfrmRecpSobMain.FormShow(Sender: TObject);
begin
  if AppTitle_prm<>'' then
    Application.Title := Application.Title + ' ' + AppTitle_prm;

  if (AppIcon_prm<>'') AND (FileExists(ExeFilePath + AppIcon_prm)) then
    Application.Icon.LoadFromFile(ExeFilePath + AppIcon_prm);

  if CheckPYTV_prm <> 1 then begin
    frmRecpSobMain.Height := frmRecpSobMain.Height - 40;
    btnNapakeSob.Visible := false;
  end;

  if FDprijava then Begin
    if not frmcitanjeosebeAD.PrecitajOsebo(appglob.Uporabnik) then begin
      Application.Terminate;
      Exit;
    end;
  end
  else begin
    if not frmCitanjeOsebe.PrecitajOsebo(appglob.Uporabnik,Preverigeslo_prm) then begin
      Application.Terminate;
      Exit;
    end;
  end;

  Receptor.Caption := AppGlob.UporabnikovNaziv;
  UpostevajUporabnika;

  KonvertSQL.debug := false;
  KonvertSQL.Zapisi_SQL_Stavke_v_objekte('');
end;                         

procedure TfrmRecpSobMain.FormActivate(Sender: TObject);
begin
  Screen.Cursor := crArrow;

  with cbObrat,dmListe do begin
    Items.Assign(dmListe.SeznamObratov);
    cbObrat.ItemIndex := PozicijaObrata(dmListe.TekociObrat);
    TekociNazivObrata := dmsql.lookup('SELECT NAZIV FROM STR_MESTO WHERE STR_MESTO_ID='+IntToStr(dmListe.TekociObrat),'DBRECEPC');
  end;

//  Globals.SeznamObratov := dmListe.SeznamObratov;
//  Globals.TekociObrat := dmListe.TekociObrat;
end;

procedure TfrmRecpSobMain.btnHotelClick(Sender: TObject);
begin
  dlgHotel.Oblika_rec_sob := 2;
  dlgHotel.Show;
end;

procedure TfrmRecpSobMain.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
var
  Tekst : string;
begin
  if Prevedi_prm then
    Tekst := 'POTVRDI PREKID PROGRAMA?'
  else
    Tekst := 'POTRDI PREKINITEV PROGRAMA?';

  CanClose := MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrYes;
end;

procedure TfrmRecpSobMain.cbObratChange(Sender: TObject);
begin
  Globals.TekociObrat := dmListe.SifraObrataIzPozicije(cbObrat.ItemIndex);
  dmListe.TekociObrat := dmListe.SifraObrataIzPozicije(cbObrat.ItemIndex);
  dmBelezke.TekociObrat := dmListe.SifraObrataIzPozicije(cbObrat.ItemIndex);
  TekociNazivObrata := dmsql.lookup('SELECT NAZIV FROM STR_MESTO WHERE STR_MESTO_ID='+IntToStr(TekociObrat),'DBRECEPC');
end;

procedure TfrmRecpSobMain.btnSobariceClick(Sender: TObject);
begin
  try
    if frmSobarice = nil then begin
      frmSobarice:=TfrmSobarice.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmSobarice');
      Prevedi_formo(16, frmSobarice);
    end;

    frmSobarice.ObdelajListoZaSobarice;
  finally
    frmSobarice.Free;
    frmSobarice:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmRecpSobMain.btnProsteSobeClick(Sender: TObject);
begin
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
end;

procedure TfrmRecpSobMain.btnBlokiraneClick(Sender: TObject);
begin
  try
    if frmBlokiraneSobe = nil then begin
      frmBlokiraneSobe:=TfrmBlokiraneSobe.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmBlokiraneSobe');
      Prevedi_formo(16, frmBlokiraneSobe);
    end;

    frmBlokiraneSobe.ObdelajBlokiraneSobe;
  finally
    frmBlokiraneSobe.Free;
    frmBlokiraneSobe:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmRecpSobMain.btnOdhodRezClick(Sender: TObject);
begin
  try
    if frmOdhodiRezervacije = nil then begin
      frmOdhodiRezervacije:=TfrmOdhodiRezervacije.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmOdhodiRezervacije');
      Prevedi_formo(16, frmOdhodiRezervacije);
    end;

    frmOdhodiRezervacije.ObdelajListoOdhodovPrekoRezervacij;
  finally
    frmOdhodiRezervacije.Free;
    frmOdhodiRezervacije:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmRecpSobMain.btnOdhodiClick(Sender: TObject);
begin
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


//  try
//    if frmOdhodi = nil then begin
//      frmOdhodi:=TfrmOdhodi.create(self);
//      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmOdhodi');
//      Prevedi_formo(16, frmOdhodi);
//    end;
//
//    frmOdhodi.ObdelajListoOdhodov;
//  finally
//    frmOdhodi.Free;
//    frmOdhodi:=Nil;
//  end;
//
//  Screen.Cursor := crArrow;
end;

procedure TfrmRecpSobMain.btnPredcasniClick(Sender: TObject);
begin
  try
    if frmPredcasniOdh = nil then begin
      frmPredcasniOdh:=TfrmPredcasniOdh.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmPredcasniOdh');
      Prevedi_formo(16, frmPredcasniOdh);
    end;

    frmPredcasniOdh.ObdelajPredcasneOdhode;
  finally
    frmPredcasniOdh.Free;
    frmPredcasniOdh:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmRecpSobMain.btnGibanjeClick(Sender: TObject);
begin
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
end;

procedure TfrmRecpSobMain.btnGostiABCClick(Sender: TObject);
begin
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
end;

procedure TfrmRecpSobMain.Button1Click(Sender: TObject);
begin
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
end;

procedure TfrmRecpSobMain.btnRezervacClick(Sender: TObject);
begin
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
end;

procedure TfrmRecpSobMain.btnStatusiGClick(Sender: TObject);
begin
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
end;

end.
