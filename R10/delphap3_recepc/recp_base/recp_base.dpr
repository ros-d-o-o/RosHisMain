program recp_base;

uses
  Forms,
  base_main in 'base_main.pas' {Main},
  DataTipiProstorov in 'DataTipiProstorov.pas' {dmTipiProstorov: TDataModule},
  FormTipiProstorov in 'FormTipiProstorov.pas' {frmTipiProstorov},
  FormProstori in 'FormProstori.pas' {frmProstori},
  DataPopusti in 'DataPopusti.pas' {dmPopusti: TDataModule},
  FormPopusti in 'FormPopusti.pas' {frmPopusti},
  FormPrazniki in 'FormPrazniki.pas' {frmPrazniki},
  FormStrMesta in 'FormStrMesta.pas' {frmStrMesta},
  FormOsebje in 'FormOsebje.pas' {frmOsebje},
  FormValute in 'FormValute.pas' {frmValute},
  FormDrzave in 'FormDrzave.pas' {frmDrzave},
  FormKategorija in 'FormKategorija.pas' {frmKategorije},
  DfVizitk in 'Dfvizitk.pas' {frmVizitka},
  DataSQL in '..\lib\DataSQL.pas' {dmSQL: TDataModule},
  BazeROS in '..\Skupni\BazeROS.pas' {dmBazeROS: TDataModule},
  AppGlob in '..\lib\Appglob.pas',
  FormTipiGostov in 'FormTipiGostov.pas' {frmTipiGostov},
  FormIzpisSifrantov in '..\lib\FORMIZPISSIFRANTOV.PAS' {frmIzpisSifrantov},
  UnitListeREC in '..\Skupni\UnitListeREC.pas',
  FormPartnerPopusti in 'FormPartnerPopusti.pas' {frmPartnerPopusti},
  FormProstor_telefon in 'FormProstor_telefon.pas' {frmProstor_telefon},
  FormTipiProdKanal in 'FormTipiProdKanal.pas' {frmTipiProdKanal},
  FormDodajPartnerPopusti in 'FormDodajPartnerPopusti.pas' {frmDodajPartner_P},
  FormDodajProstor_telefon in 'FormDodajProstor_telefon.pas' {frmDodajSoba_tel},
  FormQRTipGostaTipGosta in 'FormQRTipGostaTipGosta.pas' {QRTipGostaTipGosta},
  FormQRPartnerPopusti in 'FormQRPartnerPopusti.pas' {QRPartnerPopust},
  FormStatusGosta in 'FormStatusGosta.pas' {frmStatusGosta},
  Global_params in '..\Recp_skupni\Global_params.pas',
  KasaTiskalnik in '..\Odjava\KasaTiskalnik.pas',
  DataPrevod in '..\Recp_skupni\DataPrevod.pas' {dmPrevod: TDataModule},
  UnitPrevod in '..\Recp_skupni\UnitPrevod.pas',
  FormTipGostaTipGosta in 'FormTipGostaTipGosta.pas' {frmTipGostaTipGosta},
  FormDodajTipGostTipGost in 'FormDodajTipGostTipGost.pas' {frmDodajTG_TG},
  FormTipGostaPopusti in 'FormTipGostaPopusti.pas' {frmTipGostaPopusti},
  FormDodajTipGostaPopusti in 'FormDodajTipGostaPopusti.pas' {frmDodajTG_P},
  FormQRTipGostaPopusti in 'FormQRTipGostaPopusti.pas' {QRTipGostaPopust},
  FormTipiProgramov in 'FormTipiProgramov.pas' {frmTipiProgramov},
  FormPlacila in 'FormPlacila.pas' {frmPlacila},
  RecpGlob in '..\recepcija\RecpGlob.pas' {dmRecpGlob: TDataModule},
  FormDokumenti in 'FormDokumenti.pas' {frmDokumenti},
  FormPoste in 'FormPoste.pas' {frmPoste},
  FormPrehodi in 'FormPrehodi.pas' {frmPrehodi},
  UnitPrivilegiji in '..\Recp_skupni\UnitPrivilegiji.pas',
  DialogPrioritete_Sifrant in '..\Recp_skupni\DialogPrioritete_Sifrant.pas' {Prioritete},
  FormNapake in 'FormNapake.pas' {frmNapake},
  FormRegije in 'FormRegije.pas' {frmRegije},
  FormPonudbe in 'FormPonudbe.pas' {frmPonudbe},
  FormCitanjeOsebe in '..\Skupni\FormCitanjeOsebe.pas' {FrmCitanjeOsebe},
  FormSpremeniGeslo in '..\Skupni\FormSpremeniGeslo.pas' {frmSpremeniGeslo},
  Globals in '..\Skupni\Globals.pas',
  FormPrioritete_Sifrant in '..\Recp_skupni\FormPrioritete_Sifrant.pas' {FrmPrioritete_Sifrant},
  FormCitanjeOsebeAd in '..\Skupni\FormCitanjeOsebeAd.pas' {FrmCitanjeOsebeAd},
  AsciiStandard in '..\Recp_skupni\AsciiStandard.pas';

{$R *.RES}

begin
  Vizitka := TfrmVizitka.Create(Application);
  Vizitka.Show;
  Vizitka.Update;
  Application.Title := 'Šifranti';
  Application.Initialize;
  Application.CreateForm(TdmBazeROS, dmBazeROS);
  Application.CreateForm(TdmSQL, dmSQL);
  Application.CreateForm(TdmPrevod, dmPrevod);
  Application.CreateForm(TdmPopusti, dmPopusti);
  Application.CreateForm(TdmTipiProstorov, dmTipiProstorov);
  Application.CreateForm(TdmRecpGlob, dmRecpGlob);
  Application.CreateForm(TMain, Main);
  Application.CreateForm(TfrmTipiProstorov, frmTipiProstorov);
  Application.CreateForm(TfrmProstori, frmProstori);
  Application.CreateForm(TfrmPopusti, frmPopusti);
  Application.CreateForm(TfrmTipiGostov, frmTipiGostov);
  Application.CreateForm(TfrmPrazniki, frmPrazniki);
  Application.CreateForm(TfrmStrMesta, frmStrMesta);
  Application.CreateForm(TfrmOsebje, frmOsebje);
  Application.CreateForm(TfrmValute, frmValute);
  Application.CreateForm(TfrmDrzave, frmDrzave);
  Application.CreateForm(TfrmKategorije, frmKategorije);
  Application.CreateForm(TfrmPartnerPopusti, frmPartnerPopusti);
  Application.CreateForm(TfrmProstor_telefon, frmProstor_telefon);
  Application.CreateForm(TfrmTipiProdKanal, frmTipiProdKanal);
  Application.CreateForm(TfrmDodajPartner_P, frmDodajPartner_P);
  Application.CreateForm(TfrmDodajSoba_tel, frmDodajSoba_tel);
  Application.CreateForm(TQRTipGostaTipGosta, QRTipGostaTipGosta);
  Application.CreateForm(TQRPartnerPopust, QRPartnerPopust);
  Application.CreateForm(TfrmStatusGosta, frmStatusGosta);
  Application.CreateForm(TfrmTipiProgramov, frmTipiProgramov);
  Application.CreateForm(TfrmTipGostaTipGosta, frmTipGostaTipGosta);
  Application.CreateForm(TfrmDodajTG_TG, frmDodajTG_TG);
  Application.CreateForm(TfrmTipGostaPopusti, frmTipGostaPopusti);
  Application.CreateForm(TfrmDodajTG_P, frmDodajTG_P);
  Application.CreateForm(TQRTipGostaPopust, QRTipGostaPopust);
  Application.CreateForm(TfrmPlacila, frmPlacila);
  Application.CreateForm(TfrmDokumenti, frmDokumenti);
  Application.CreateForm(TfrmPoste, frmPoste);
  Application.CreateForm(TfrmPrehodi, frmPrehodi);
  Application.CreateForm(TfrmNapake, frmNapake);
  Application.CreateForm(TfrmRegije, frmRegije);
  Application.CreateForm(TfrmPonudbe, frmPonudbe);
  Application.CreateForm(TFrmCitanjeOsebe, FrmCitanjeOsebe);
  Application.CreateForm(TFrmCitanjeOsebeAd, FrmCitanjeOsebeAd);
  Prevedi_vse_forme(13);

  Vizitka.Hide;
  Vizitka.Free;
  Vizitka := nil;
  if FDprijava then Begin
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
  end;
end.
