unit MainVnosCenikov;

interface

uses
  SysUtils, Windows, Messages, Classes, Graphics, Controls,
  Forms, Dialogs, StdCtrls, Buttons, ExtCtrls, Menus, ComCtrls, wwdblook;

type
  TMainForm = class(TForm)
    MainMenu: TMainMenu;
    HelpContentsItem: TMenuItem;
    HelpHowToUseItem: TMenuItem;
    HelpAboutItem: TMenuItem;
    StatusLine: TStatusBar;
    SpeedBar: TPanel;  { &Arrange All }
    SpeedButton4: TSpeedButton;  { &Contents }
    SpeedButton5: TSpeedButton;
    miStoritve: TMenuItem;
    miCeniki: TMenuItem;
    miValute: TMenuItem;
    Individualni1: TMenuItem;
    Skupinski1: TMenuItem;
    Pogodbeni1: TMenuItem;
    Spremembagesla1: TMenuItem;
    miOdjava: TMenuItem;
    miPrijava: TMenuItem;
    miOrodja: TMenuItem;
    miObnoviNazive: TMenuItem;
    Vnosinspreminjanjestoritev1: TMenuItem;
    N1: TMenuItem;
    Zdruitvenikriteriji1: TMenuItem;
    Kriterijistoritev1: TMenuItem;
    N2: TMenuItem;
    Vrstecenikov1: TMenuItem;
    Cenikodbitkov1: TMenuItem;
    N4: TMenuItem;
    Prevodi1: TMenuItem;
    N5: TMenuItem;
    Povezavatipprostorastoritve1: TMenuItem;
    N6: TMenuItem;
    Seznamdiet1: TMenuItem;
    arovnik1: TMenuItem;
    Ceniknovi1: TMenuItem;  {  }
    procedure FormCreate(Sender: TObject);
    procedure ShowHint(Sender: TObject);
    procedure WindowTile(Sender: TObject);
    procedure WindowCascade(Sender: TObject);
    procedure WindowArrange(Sender: TObject);
    procedure HelpContents(Sender: TObject);
    procedure HelpSearch(Sender: TObject);
    procedure HelpHowToUse(Sender: TObject);
    procedure HelpAbout(Sender: TObject);
    procedure miValuteClick(Sender: TObject);
    procedure Individualni1Click(Sender: TObject);
    procedure Skupinski1Click(Sender: TObject);
    procedure Pogodbeni1Click(Sender: TObject);
    procedure Spremembagesla1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure UpostevajUporabnika;
    procedure miOdjavaClick(Sender: TObject);
    procedure miPrijavaClick(Sender: TObject);
    procedure miObnoviNaziveClick(Sender: TObject);
    procedure Vnosinspreminjanjestoritev1Click(Sender: TObject);
    procedure Kriterijistoritev1Click(Sender: TObject);
    procedure Zdruitvenikriteriji1Click(Sender: TObject);
    procedure Vrstecenikov1Click(Sender: TObject);
    procedure Cenikodbitkov1Click(Sender: TObject);
    procedure Prevodi1Click(Sender: TObject);
    procedure Povezavatipprostorastoritve1Click(Sender: TObject);
    procedure Seznamdiet1Click(Sender: TObject);
    procedure arovnik1Click(Sender: TObject);
    procedure Ceniknovi1Click(Sender: TObject);
  end;

var
  MainForm: TMainForm;

implementation

uses
  DataImena, DataStoritve, FormIzbiraCenika,
  FormStoritveOsnova, FormValute, FormCenikOsnova,
  DataCenikOsnova, DialogStoritveOsnova, DataStoritveOsnova,
  BazeROS, RecpGlob, UnitKonvertSQL,
  FormStoritveKriteriji, FormStor_kriterij, Global_params, FormVrsteCenikov,
  FormIzbiraCenikOdbitek, FormPrevodi, FormTP_Stor, FormDiete, AppGlob,
  UnitPrivilegiji, FormCenikNovi, FormCitanjeOsebe, UnitListeREC,
  FormCitanjeOsebeAd;

{$R *.DFM}

procedure TMainForm.FormCreate(Sender: TObject);
begin
  InicializirajGlobalneParametre;
  Application.OnHint := ShowHint;

  if (Recepc_Zdrav_prm='Z') OR (Recepc_Zdrav_prm='Z2') OR (Recepc_Zdrav_prm='W2') OR (Recepc_Zdrav_prm='ZW') OR
     (Recepcija_prm = 'KRKA_ZDR') then
    Skupinski1.Visible := true;
end;

procedure TMainForm.ShowHint(Sender: TObject);
begin
  StatusLine.SimpleText := Application.Hint;
end;

procedure TMainForm.WindowTile(Sender: TObject);
begin
  Tile;
end;

procedure TMainForm.WindowCascade(Sender: TObject);
begin
  Cascade;
end;

procedure TMainForm.WindowArrange(Sender: TObject);
begin
  ArrangeIcons;
end;

procedure TMainForm.HelpContents(Sender: TObject);
begin
  Application.HelpCommand(HELP_CONTENTS, 0);
end;

procedure TMainForm.HelpSearch(Sender: TObject);
const
  EmptyString: PChar = '';
begin
  Application.HelpCommand(HELP_PARTIALKEY, Longint(EmptyString));
end;

procedure TMainForm.HelpHowToUse(Sender: TObject);
begin
  Application.HelpCommand(HELP_HELPONHELP, 0);
end;

procedure TMainForm.HelpAbout(Sender: TObject);
begin
  { Add code to show program's About Box }
end;

procedure TMainForm.miValuteClick(Sender: TObject);
begin
  frmValute.Prikaz;
end;

procedure TMainForm.Individualni1Click(Sender: TObject);
begin
  frmIzbiraCenika.VnosCenika(IND_CENIK,{1}RecpGlob.TekociObrat,True);
end;

procedure TMainForm.Skupinski1Click(Sender: TObject);
begin
  frmIzbiraCenika.VnosCenika(SKU_CENIK,{1}RecpGlob.TekociObrat,True{False});
end;

procedure TMainForm.Pogodbeni1Click(Sender: TObject);
begin
//  frmPogodbeniCenik.Prikaz;
end;

procedure TMainForm.Spremembagesla1Click(Sender: TObject);
begin
  if not FDprijava then
    frmCitanjeOsebe.SpremeniGesloUporabniku;
end;

procedure TMainForm.UpostevajUporabnika;
var
  Vidno : Boolean;

  function PrivilegijOK : boolean;
  begin
    if AppGlob.Privilegiji <> '' then begin
      if copy(AppGlob.Privilegiji,1,1) = 'X' then
        Result := true
      else
        Result := false;
    end
    else
      Result := false;
  end;

  function PrivilegijXX_OK : boolean;
  begin
    Result := true;
    if Recepcija_prm = 'PALACE' then begin
      if AppGlob.Privilegiji <> '' then begin
        if copy(AppGlob.Privilegiji,1,2) = 'XX' then
          Result := true
        else
          Result := false;
      end
      else
        Result := false;
    end;
  end;

begin
  Vidno := AppGlob.Uporabnik>0;
  miPrijava.Visible := not Vidno;
  miOdjava.Visible := Vidno;
  miStoritve.Visible := Vidno;
  miCeniki.Visible := Vidno;
  miValute.Visible := Vidno;
  miOrodja.Visible := Vidno;
  Prevodi1.Visible := Vidno;
  Spremembagesla1.Visible := Vidno;

  arovnik1.Visible := Vidno AND ((Recepcija_prm='LARIX') OR (Recepcija_prm='PALACE') OR (Recepcija_prm='BLED_GHT'));

  Glob_cenik_Prikaz := true;
  Glob_cenik_Kopi   := true;
  Glob_cenik_Print  := true;
  Glob_cenik_Novi   := true;
  Glob_cenik_Bris   := true;

  if PrioriteteDaNe then begin
    privilegiji.Nastavi_Menije(true,MainMenu,AppGlob.Uporabnik,64);

    Glob_cenik_Prikaz := privilegiji.dovoljeno(False,'Cenik_prikaz');
    Glob_cenik_Kopi   := privilegiji.dovoljeno(False,'Cenik_kopiranje');
    Glob_cenik_Print  := privilegiji.dovoljeno(False,'Cenik_tiskanje');
    Glob_cenik_Novi   := privilegiji.dovoljeno(False,'Cenik_novi');
    Glob_cenik_Bris   := privilegiji.dovoljeno(False,'Cenik_brisanje');

  end
  else begin
    Vnosinspreminjanjestoritev1.Enabled := PrivilegijXX_OK;
    Kriterijistoritev1.Enabled := PrivilegijXX_OK;
    Zdruitvenikriteriji1.Enabled := PrivilegijXX_OK;

    if PrivilegijOK then begin
      Vrstecenikov1.Visible := true;
      N2.Visible := true;
      arovnik1.Enabled := true;
    end
    else begin
      Vrstecenikov1.Visible := false;
      N2.Visible := false;
      arovnik1.Enabled := false;
    end;
  end;

  miPrijava.Enabled := not Vidno;

  Ceniknovi1.Visible := (UpperCase(AppGlob.UporabniskoIme) = 'ROS');
end;

procedure TMainForm.FormShow(Sender: TObject);
begin
  if AppTitle_prm<>'' then
    Application.Title := Application.Title + ' ' + AppTitle_prm;

  if (AppIcon_prm<>'') AND (FileExists(ExeFilePath + AppIcon_prm)) then
    Application.Icon.LoadFromFile(ExeFilePath + AppIcon_prm);

  UpostevajUporabnika;
  dmBazeROS.PreveriTabele;

  Cenikodbitkov1.Visible := Odbitek_prm;
  N2.Visible := Odbitek_prm;

  Seznamdiet1.Visible := DieteSifrant_prm;
  N6.Visible := DieteSifrant_prm;

  if NazivDiete_prm <> 'Dieta' then
    Seznamdiet1.Caption := NazivDiete_prm;

  KonvertSQL.debug := false;
  KonvertSQL.Zapisi_SQL_Stavke_v_objekte('');

  Opozorilo_PotekelCenik;
end;

procedure TMainForm.miOdjavaClick(Sender: TObject);
begin
  OdjavaUporabnika;
  UpostevajUporabnika;
end;

procedure TMainForm.miPrijavaClick(Sender: TObject);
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

procedure TMainForm.miObnoviNaziveClick(Sender: TObject);
begin
  with dmCenikOsnova do
    ObnoviNaziveVCeniku;
end;

procedure TMainForm.Vnosinspreminjanjestoritev1Click(Sender: TObject);
begin
  if Recepc_Zdrav_prm='Z' then
    frmStoritveOsnova.Prikaz([7])
  else if Recepc_Zdrav_prm='Z2' then
    frmStoritveOsnova.Prikaz([6,7])
  else if Recepc_Zdrav_prm='W2' then
    frmStoritveOsnova.Prikaz([11,12])
  else if Recepc_Zdrav_prm='ZW' then
    frmStoritveOsnova.Prikaz([6,7,11,12])
  else
    frmStoritveOsnova.Prikaz([0..VSE_VRSTE]);
end;

procedure TMainForm.Kriterijistoritev1Click(Sender: TObject);
begin
  if Recepc_Zdrav_prm='Z' then
    frmStoritveKriteriji.Prikaz([7])
  else if Recepc_Zdrav_prm='Z2' then
    frmStoritveKriteriji.Prikaz([6,7])
  else if Recepc_Zdrav_prm='W2' then
    frmStoritveKriteriji.Prikaz([11,12])
  else if Recepc_Zdrav_prm='ZW' then
    frmStoritveKriteriji.Prikaz([6,7,11,12])
  else
    frmStoritveKriteriji.Prikaz([0..VSE_VRSTE]);
end;

procedure TMainForm.Zdruitvenikriteriji1Click(Sender: TObject);
begin
  frmStor_kriterij.Prikaz;
end;

procedure TMainForm.Vrstecenikov1Click(Sender: TObject);
begin
  try
    if frmVrsteCenikov = nil then begin
      frmVrsteCenikov:=TfrmVrsteCenikov.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmVrsteCenikov');
      Prevedi_formo(14, frmVrsteCenikov);
    end;

    frmVrsteCenikov.Prikaz;
  finally
    frmVrsteCenikov.Free;
    frmVrsteCenikov:=Nil;
  end;
end;

procedure TMainForm.Cenikodbitkov1Click(Sender: TObject);
begin
  frmIzbiraCenikOdbitek.VnosCenika(RecpGlob.TekociObrat,True);
end;

procedure TMainForm.Prevodi1Click(Sender: TObject);
begin
  frmPrevodi.Prikaz;
end;

procedure TMainForm.Povezavatipprostorastoritve1Click(Sender: TObject);
begin
  frmTP_Stor.Prikaz;
end;

procedure TMainForm.Seznamdiet1Click(Sender: TObject);
begin
  frmDiete.Prikaz;
end;

procedure TMainForm.arovnik1Click(Sender: TObject);
begin
  frmCenikOsnova.CarovnikAll;
end;

procedure TMainForm.Ceniknovi1Click(Sender: TObject);
begin
  frmCenikNovi.ShowModal;
end;

end.
