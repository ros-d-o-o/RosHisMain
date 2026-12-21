program RecpRekreacija;

uses
  Forms,
  Dfvizitk in 'Dfvizitk.pas' {frmVizitka},
  InitOdjava in '..\Odjava\InitOdjava.pas',
  BazeROS in '..\Skupni\BazeROS.pas' {dmBazeROS: TDataModule},
  InitObracun in '..\Obracun\InitObracun.pas',
  InitStatistika in '..\Obracun\InitStatistika.pas',
  InitRec_liste in '..\Rec_liste\InitRec_liste.pas',
  InitBelezke in '..\Belezke\InitBelezke.pas',
  MailSlotUtils in '..\Telefon\MailSlotUtils.pas',
  initprijava in '..\prijava\initprijava.pas',
  UnitKonvertSQL in '..\lib\UnitKonvertSQL.pas',
  UnitPrevod in '..\Recp_skupni\UnitPrevod.pas',
  DataPrevod in '..\Recp_skupni\DataPrevod.pas' {dmPrevod: TDataModule},
  Global_params in '..\Recp_skupni\Global_params.pas',
  DataReta in '..\lib\DataReta.pas' {dmReta: TDataModule},
  UnitPrivilegiji in '..\Recp_skupni\UnitPrivilegiji.pas',
  DialogPrioritete_Sifrant in '..\Recp_skupni\DialogPrioritete_Sifrant.pas' {Prioritete},
  FormPrioritete_Sifrant in '..\Recp_skupni\FormPrioritete_Sifrant.pas' {FrmPrioritete_Sifrant},
  FormCitanjeOsebe in '..\Skupni\FormCitanjeOsebe.pas' {FrmCitanjeOsebe},
  Appglob in '..\lib\Appglob.pas',
  FormDodajPartnerPopusti in '..\recp_base\FormDodajPartnerPopusti.pas' {frmDodajPartner_P},
  FormPartnerPopusti in '..\recp_base\FormPartnerPopusti.pas' {frmPartnerPopusti},
  FormQRPartnerPopusti in '..\recp_base\FormQRPartnerPopusti.pas' {QRPartnerPopust},
  FormCitanjeOsebeAd in '..\Skupni\FormCitanjeOsebeAd.pas' {FrmCitanjeOsebeAd},
  qrprev in '..\QrPrev\qrprev.pas' {QRStandardPreview},
  qr4const_SLO in '..\QrPrev\qr4const_SLO.pas',
  FormDodajProstor_telefon in '..\recp_base\FormDodajProstor_telefon.pas' {frmDodajSoba_tel},
  FormRecpRekeacija in 'FormRecpRekeacija.pas' {frmRecpRekr},
  DataOpombe in '..\Opombe\DataOpombe.pas',
  DialogOpombe in '..\Opombe\DialogOpombe.pas';

{$R *.RES}

begin
  Vizitka := TfrmVizitka.Create(Application);
  Vizitka.Show;
  Vizitka.Update;
  Application.Initialize;
  Application.CreateForm(TfrmRecpRekr, frmRecpRekr);
  Application.CreateForm(TdmBazeROS, dmBazeROS);
  Application.CreateForm(TdmPrevod, dmPrevod);
  Application.CreateForm(TdmReta, dmReta);
  Application.CreateForm(TPrioritete, Prioritete);
  Application.CreateForm(TFrmPrioritete_Sifrant, FrmPrioritete_Sifrant);
  Application.CreateForm(TFrmCitanjeOsebe, FrmCitanjeOsebe);
  Application.CreateForm(TFrmCitanjeOsebeAd, FrmCitanjeOsebeAd);
  Application.CreateForm(TfrmDodajSoba_tel, frmDodajSoba_tel);
  InitOdjava.Inicializacija;
  InitObracun.Inicializacija;
  initprijava.Inicializacija;
  InitStatistika.Inicializacija;
  InitRec_liste.Inicializacija;
  InitBelezke.Inicializacija;
  Prevedi_vse_forme(18);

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
