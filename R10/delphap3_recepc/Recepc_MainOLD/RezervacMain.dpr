program RezervacMain;

uses
  Forms,
  FormRezervacMain in 'FormRezervacMain.pas' {frmRezervacMain},
  Dfvizitk in 'Dfvizitk.pas' {frmVizitka},
  Rezervacije in '..\recepcija\Rezervacije.pas',
  BazeROS in '..\Skupni\BazeROS.pas' {dmBazeROS: TDataModule},
  MenuRezv in 'MenuRezv.pas' {frmMenuRcp},
  InitStatistika in '..\Obracun\InitStatistika.pas',
  InitRec_liste in '..\Rec_liste\InitRec_liste.pas',
  initprijava in '..\prijava\initprijava.pas',
  MailSlotUtils in '..\Telefon\MailSlotUtils.pas',
  UnitKonvertSQL in '..\lib\UnitKonvertSQL.pas',
  DIALOGOSNOVA in '..\lib\DIALOGOSNOVA.PAS' {dlgOsnova},
  DialogPlahta in 'DialogPlahta.pas' {dlgPlahta},
  FormZasedenostSobe in 'FormZasedenostSobe.pas' {frmZasedenostSobe},
  DialogBarve in 'DialogBarve.pas' {dlgBarveTabela},
  Global_params in '..\Recp_skupni\Global_params.pas',
  UnitPrevod in '..\Recp_skupni\UnitPrevod.pas',
  DataPrevod in '..\Recp_skupni\DataPrevod.pas' {dmPrevod: TDataModule},
  UnitPrivilegiji in '..\Recp_skupni\UnitPrivilegiji.pas',
  DialogPrioritete_Sifrant in '..\Recp_skupni\DialogPrioritete_Sifrant.pas' {Prioritete},
  FormPrioritete_Sifrant in '..\Recp_skupni\FormPrioritete_Sifrant.pas' {FrmPrioritete_Sifrant},
  DialogPlahta_DP in 'DialogPlahta_DP.pas' {dlgPlahta_DP},
  FormCitanjeOsebe in '..\Skupni\FormCitanjeOsebe.pas' {FrmCitanjeOsebe},
  Appglob in '..\lib\Appglob.pas',
  DecisionCubeBugWorkaround in '..\lib\DecisionCubeBugWorkaround.pas',
  FormDodajPartnerPopusti in '..\recp_base\FormDodajPartnerPopusti.pas' {frmDodajPartner_P},
  FormPartnerPopusti in '..\recp_base\FormPartnerPopusti.pas' {frmPartnerPopusti},
  FormQRPartnerPopusti in '..\recp_base\FormQRPartnerPopusti.pas' {QRPartnerPopust},
  FormCitanjeOsebeAd in '..\Skupni\FormCitanjeOsebeAd.pas' {FrmCitanjeOsebeAd},
  FormPrazna in '..\lib\FormPrazna.pas' {frmPrazna},
  UnitListeREC in '..\Skupni\UnitListeREC.pas',
  FormSQL in '..\lib\FormSQL.pas' {frmSQL},
  FormPonudbe in 'FormPonudbe.pas' {frmPonudbe},
  qrprev in '..\QrPrev\qrprev.pas' {QRStandardPreview},
  qr4const_SLO in '..\QrPrev\qr4const_SLO.pas',
  DataZasedenost in 'DataZasedenost.pas' {dmZasedenost: TDataModule},
  FormInfoBon in 'FormInfoBon.pas' {frmInfoBon},
  DataOpombe in '..\Opombe\DataOpombe.pas',
  DialogOpombe in '..\Opombe\DialogOpombe.pas' {dlgOpombe};

{$R *.RES}

begin
  Vizitka := TfrmVizitka.Create(Application);
  Vizitka.Label2.Caption := 'Rezervacije';
  Vizitka.Show;
  Vizitka.Update;
  Application.Initialize;
  Application.Title := 'Rezervacije';
  Application.CreateForm(TdmBazeROS, dmBazeROS);
  Application.CreateForm(TfrmRezervacMain, frmRezervacMain);
  Application.CreateForm(TdmPrevod, dmPrevod);
  Application.CreateForm(TfrmMenuRcp, frmMenuRcp);
  Application.CreateForm(TdlgOsnova, dlgOsnova);
  Application.CreateForm(TdlgBarveTabela, dlgBarveTabela);
  Application.CreateForm(TdlgPlahta, dlgPlahta);
  Application.CreateForm(TfrmZasedenostSobe, frmZasedenostSobe);
  Application.CreateForm(TdlgPlahta_DP, dlgPlahta_DP);
  Application.CreateForm(TFrmCitanjeOsebe, FrmCitanjeOsebe);
  Application.CreateForm(TFrmCitanjeOsebeAd, FrmCitanjeOsebeAd);
  Application.CreateForm(TfrmSQL, frmSQL);
  Application.CreateForm(TdmZasedenost, dmZasedenost);
  Application.CreateForm(TdlgOpombe, dlgOpombe);
  InitStatistika.Inicializacija;
  InitRec_liste.Inicializacija;
  InitPrijava.Inicializacija;
  Rezervacije.Inicializacija;
  Prevedi_vse_forme(18);

  Vizitka.Hide;
  Vizitka.Free;
  Vizitka := nil;

  Application.Run;

  {if FDprijava then Begin
    if not frmcitanjeosebeAD.PrecitajOsebo(appglob.Uporabnik) then
      Application.Terminate
    else
      Application.Run;
  end
  else begin
    if not frmCitanjeOsebe.PrecitajOsebo(appglob.Uporabnik,Preverigeslo_prm) then
      Application.Terminate
    else
      Application.Run;
  end;}
end.
