program RecpMainH;

uses
  Forms,
  FormRecpMainHotel in 'FormRecpMainHotel.pas' {frmRecpMain},
  DfVizitk in 'Dfvizitk.pas' {frmVizitka},
  DataPrijavaOsnova in '..\Skupni\DataPrijavaOsnova.pas' {dmPrijavaOsnova: TDataModule},
  DataPrijava in '..\Skupni\DataPrijava.pas' {dmPrijava: TDataModule},
  InitOdjava in '..\Odjava\InitOdjava.pas',
  Rezervacije in '..\recepcija\Rezervacije.pas',
  BazeROS in '..\Skupni\BazeROS.pas' {dmBazeROS: TDataModule},
  MenuRezv in 'MenuRezv.pas' {frmMenuRcp},
  InitObracun in '..\Obracun\InitObracun.pas',
  InitStatistika in '..\Obracun\InitStatistika.pas',
  InitRec_liste in '..\Rec_liste\InitRec_liste.pas',
  initprijava in '..\prijava\initprijava.pas',
  MailSlotUtils in '..\Telefon\MailSlotUtils.pas',
  InitBelezke in '..\Belezke\InitBelezke.pas',
  UnitKonvertSQL in '..\lib\UnitKonvertSQL.pas',
  DialogOsnova in '..\lib\DIALOGOSNOVA.PAS' {dlgOsnova},
  DialogHotel in 'DialogHotel.pas' {dlgHotel},
  DialogStatSobe in 'DialogStatSobe.pas' {dlgStatSobe},
  DialogPlahta in 'DialogPlahta.pas' {dlgPlahta},
  FormSaldoSobe in 'FormSaldoSobe.pas' {frmPodatkiSobe},
  UnitPrevod in '..\Recp_skupni\UnitPrevod.pas',
  DataPrevod in '..\Recp_skupni\DataPrevod.pas' {dmPrevod: TDataModule},
  Global_params in '..\Recp_skupni\Global_params.pas',
  FormQR_SaldoSobe in 'FormQR_SaldoSobe.pas' {QRSaldoSobe},
  FormIzpisPlahta in 'FormIzpisPlahta.pas' {FrmIzpisPlahta},
  FormStatSobe in 'FormStatSobe.pas' {frmStatSobe},
  FormCNS in 'FormCNS.pas' {frmCNS},
  FormMailToPayTV in 'FormMailToPayTV.pas' {frmMailToPayTV},
  FormZasedenostSobe in 'FormZasedenostSobe.pas' {frmZasedenostSobe},
  FormDodajProstor_telefon in '..\recp_base\FormDodajProstor_telefon.pas' {frmDodajSoba_tel},
  FormProstor_telefon in '..\recp_base\FormProstor_telefon.pas' {frmProstor_telefon};

{$R *.RES}

begin
  Vizitka := TfrmVizitka.Create(Application);
  Vizitka.Show;
  Vizitka.Update;
  Application.Initialize;
  Application.Title := 'RECEPCIJA';
  Application.CreateForm(TdmBazeROS, dmBazeROS);
  Application.CreateForm(TfrmRecpMain, frmRecpMain);
  Application.CreateForm(TdmPrijavaOsnova, dmPrijavaOsnova);
  Application.CreateForm(TdmPrijava, dmPrijava);
  Application.CreateForm(TdmPrevod, dmPrevod);
  Application.CreateForm(TdlgOsnova, dlgOsnova);
  Application.CreateForm(TdlgHotel, dlgHotel);
  Application.CreateForm(TdlgPlahta, dlgPlahta);
  Application.CreateForm(TfrmPodatkiSobe, frmPodatkiSobe);
  Application.CreateForm(TfrmMenuRcp, frmMenuRcp);
  Application.CreateForm(TfrmStatSobe, frmStatSobe);
  Application.CreateForm(TfrmZasedenostSobe, frmZasedenostSobe);
  InitOdjava.Inicializacija;
  InitObracun.Inicializacija;
  InitStatistika.Inicializacija;
  InitRec_liste.Inicializacija;
  InitPrijava.Inicializacija;
  {Rezervacije.Inicializacija;}
  InitBelezke.Inicializacija;
  {Application.CreateForm(TfrmMenuRcp, frmMenuRcp);}
  Application.CreateForm(TdmPrijavaOsnova, dmPrijavaOsnova);
  Application.CreateForm(TdmPrijava, dmPrijava);

  Prevedi_vse_forme(18);

  Vizitka.Hide;
  Vizitka.Free;
  Vizitka := nil;

  if not dmPrijava.Prijava then
    Application.Terminate
  else
    Application.Run;
end.
