unit base_main;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Menus, ExtCtrls, ComCtrls, StdCtrls, DBCtrls;

type
  TMain = class(TForm)
    BaseMainMenu: TMainMenu;
    Gostje1: TMenuItem;
    Prostori1: TMenuItem;
    Tipiprostorov1: TMenuItem;
    Prostori2: TMenuItem;
    Popusti1: TMenuItem;
    Tipigostov1: TMenuItem;
    Obrati1: TMenuItem;
    StatusBar1: TStatusBar;
    pnlSpeedBar: TPanel;
    cbObrat: TComboBox;
    Osebje1: TMenuItem;
    Valute1: TMenuItem;
    Drave1: TMenuItem;
    Kategorije1: TMenuItem;
    Tipiprogramov1: TMenuItem;
    Odjava1: TMenuItem;
    Prijava1: TMenuItem;
    Pomo1: TMenuItem;
    Spremembagesla1: TMenuItem;
    Tipgostapopusti1: TMenuItem;
    Tipgostatipgosta1: TMenuItem;
    Statusgosta1: TMenuItem;
    Plaila1: TMenuItem;
    N1: TMenuItem;
    Prostoritelefoni1: TMenuItem;
    N2: TMenuItem;
    Partnerpopusti1: TMenuItem;
    Gostpopust1: TMenuItem;
    Prodajnikanali1: TMenuItem;
    Prazniki1: TMenuItem;
    Dokumenti: TMenuItem;
    Prehodi: TMenuItem;
    Pomoni1: TMenuItem;
    Regije: TMenuItem;
    Poste1: TMenuItem;
    Ponudbe1: TMenuItem;
    Napake1: TMenuItem;
    procedure Tipiprostorov1Click(Sender: TObject);
    procedure Prostori2Click(Sender: TObject);
    procedure Popusti1Click(Sender: TObject);
    procedure Tipigostov1Click(Sender: TObject);
    procedure Obrati1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure cbObratChange(Sender: TObject);
    procedure Osebje1Click(Sender: TObject);
    procedure Valute1Click(Sender: TObject);
    procedure Drave1Click(Sender: TObject);
    procedure Kategorije1Click(Sender: TObject);
    procedure Tipiprogramov1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure UpostevajUporabnika;
    procedure Odjava1Click(Sender: TObject);
    procedure Prijava1Click(Sender: TObject);
    procedure Spremembagesla1Click(Sender: TObject);
    procedure Tipgostapopusti1Click(Sender: TObject);
    procedure Tipgostatipgosta1Click(Sender: TObject);
    procedure Statusgosta1Click(Sender: TObject);
    procedure Plaila1Click(Sender: TObject);
    procedure Prostoritelefoni1Click(Sender: TObject);
    procedure Partnerpopusti1Click(Sender: TObject);
    procedure Gostpopust1Click(Sender: TObject);
    procedure Prodajnikanali1Click(Sender: TObject);
    procedure Prazniki1Click(Sender: TObject);
    procedure DokumentiClick(Sender: TObject);
    procedure PrehodiClick(Sender: TObject);
    procedure RegijeClick(Sender: TObject);
    procedure Poste1Click(Sender: TObject);
    procedure Ponudbe1Click(Sender: TObject);
    procedure Napake1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Main: TMain;

implementation

uses FormTipiProstorov, FormProstori, FormPopusti, FormTipiGostov,
  FormStrMesta, DataTipiProstorov, FormOsebje,
  FormValute, FormDrzave, FormKategorija, FormTipiProgramov,
  FormTipGostaPopusti, FormTipGostaTipGosta, FormStatusGosta, FormPlacila,
  FormProstor_telefon, FormPartnerPopusti, Global_params, FormTipiProdKanal,
  FormPrazniki, FormDokumenti, FormPrehodi, AppGlob, FormRegije,
  UnitPrivilegiji, UnitPrevod, FormPoste, FormPonudbe, FormNapake,
  FormCitanjeOsebe, FormCitanjeOsebeAd;

{$R *.DFM}

procedure TMain.Tipiprostorov1Click(Sender: TObject);
begin
  frmTipiProstorov.Show;
end;

procedure TMain.Prostori2Click(Sender: TObject);
begin
  with dmTipiProstorov do
    tblProstori.SetRange([TekociObrat],[TekociObrat]);
  frmProstori.Show;
end;

procedure TMain.Popusti1Click(Sender: TObject);
begin
  frmPopusti.Show;
end;

procedure TMain.Tipigostov1Click(Sender: TObject);
begin
  frmTipiGostov.Show;
end;

procedure TMain.Obrati1Click(Sender: TObject);
begin
  frmStrMesta.Show;
end;

procedure TMain.FormCreate(Sender: TObject);
begin
  InicializirajGlobalneParametre;

  with cbObrat,dmTipiProstorov do
    begin
      Items.Assign(SeznamObratov);
      cbObrat.ItemIndex := PozicijaObrata(TekociObrat);
    end;
end;

procedure TMain.cbObratChange(Sender: TObject);
begin
  with dmTipiProstorov do
    TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
end;

procedure TMain.Osebje1Click(Sender: TObject);
begin
  frmOsebje.Show;
end;

procedure TMain.Valute1Click(Sender: TObject);
begin
  frmValute.Show;
end;

procedure TMain.Drave1Click(Sender: TObject);
begin
  frmDrzave.Show;
end;

procedure TMain.Kategorije1Click(Sender: TObject);
begin
  frmKategorije.Show;
end;

procedure TMain.Tipiprogramov1Click(Sender: TObject);
begin
  frmTipiProgramov.Show;
end;

procedure TMain.Prodajnikanali1Click(Sender: TObject);
begin
  frmTipiProdKanal.Show;
end;

procedure TMain.UpostevajUporabnika;
var
  Vidno : Boolean;
begin
  Vidno := AppGlob.Uporabnik>0;
  Gostje1.Visible := Vidno;
  Prostori1.Visible := Vidno;
  Obrati1.Visible := Vidno;
  Osebje1.Visible := Vidno;
  Valute1.Visible := Vidno;
  Drave1.Visible := Vidno;
  Odjava1.Visible := Vidno;
  Pomo1.Visible := Vidno;
  Plaila1.Visible := Vidno;
  Prazniki1.Visible := Vidno;
  Pomoni1.Visible := Vidno;
  Prijava1.Visible := not Vidno;


  if PrioriteteDaNe then
    privilegiji.Nastavi_Menije(true,BaseMainMenu,AppGlob.Uporabnik,63);

  Prijava1.Enabled := not Vidno;
end;

procedure TMain.FormShow(Sender: TObject);
begin
  if AppTitle_prm<>'' then
    Application.Title := Application.Title + ' ' + AppTitle_prm;

  if (AppIcon_prm<>'') AND (FileExists(ExeFilePath + AppIcon_prm)) then
    Application.Icon.LoadFromFile(ExeFilePath + AppIcon_prm);

  UpostevajUporabnika;

  if TG_TP_popust_prm = 1 then
    Tipgostapopusti1.Caption := PrevedenTekst('Tip programa - popusti');


end;

procedure TMain.Odjava1Click(Sender: TObject);
begin
  OdjavaUporabnika;
  UpostevajUporabnika;
end;

procedure TMain.Prijava1Click(Sender: TObject);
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

procedure TMain.Spremembagesla1Click(Sender: TObject);
begin
  if not FDprijava then
    frmCitanjeOsebe.SpremeniGesloUporabniku;
end;

procedure TMain.Tipgostapopusti1Click(Sender: TObject);
begin
  frmTipGostaPopusti.Prikaz;
end;

procedure TMain.Tipgostatipgosta1Click(Sender: TObject);
begin
  frmTipGostaTipGosta.Prikaz;
end;

procedure TMain.Statusgosta1Click(Sender: TObject);
begin
  frmStatusGosta.Show;
end;

procedure TMain.Plaila1Click(Sender: TObject);
begin
  frmPlacila.Show;
end;

procedure TMain.Prostoritelefoni1Click(Sender: TObject);
begin
  frmProstor_telefon.Prikaz(dmTipiProstorov.TekociObrat,0);
end;

procedure TMain.Partnerpopusti1Click(Sender: TObject);
begin
  frmPartnerPopusti.Prikaz(0,0);
end;

procedure TMain.Gostpopust1Click(Sender: TObject);
begin
  frmPartnerPopusti.Prikaz(1,0);
end;

procedure TMain.Prazniki1Click(Sender: TObject);
begin
  frmPrazniki.Show;
end;

procedure TMain.DokumentiClick(Sender: TObject);
begin
  frmDokumenti.Show;
end;

procedure TMain.PrehodiClick(Sender: TObject);
begin
  frmPrehodi.Show;
end;

procedure TMain.RegijeClick(Sender: TObject);
begin
  frmRegije.Show;
end;

procedure TMain.Poste1Click(Sender: TObject);
begin
  frmPoste.Show;
end;

procedure TMain.Ponudbe1Click(Sender: TObject);
begin
  frmPonudbe.Show;
end;

procedure TMain.Napake1Click(Sender: TObject);
begin
  frmNapake.Show;
end;

end.
