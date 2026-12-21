program RecpSobaMain;

uses
  Forms,
  Dfvizitk in 'Dfvizitk.pas' {frmVizitka},
  BazeROS in '..\Skupni\BazeROS.pas' {dmBazeROS: TDataModule},
  InitRec_liste in '..\Rec_liste\InitRec_liste.pas',
  MailSlotUtils in '..\Telefon\MailSlotUtils.pas',
  InitBelezke in '..\Belezke\InitBelezke.pas',
  UnitKonvertSQL in '..\lib\UnitKonvertSQL.pas',
  DIALOGOSNOVA in '..\lib\DIALOGOSNOVA.PAS' {dlgOsnova},
  DialogHotel in 'DialogHotel.pas' {dlgHotel},
  DialogStatSobe in 'DialogStatSobe.pas' {dlgStatSobe},
  UnitPrevod in '..\Recp_skupni\UnitPrevod.pas',
  DataPrevod in '..\Recp_skupni\DataPrevod.pas' {dmPrevod: TDataModule},
  Global_params in '..\Recp_skupni\Global_params.pas',
  FormSobaMain in 'FormSobaMain.pas' {frmRecpSobMain},
  FormDodajProstor_telefon in '..\recp_base\FormDodajProstor_telefon.pas' {frmDodajSoba_tel},
  FormProstor_telefon in '..\recp_base\FormProstor_telefon.pas' {frmProstor_telefon},
  FormStatSobe in 'FormStatSobe.pas' {frmStatSobe},
  UnitPrivilegiji in '..\Recp_skupni\UnitPrivilegiji.pas',
  FormCitanjeOsebe in '..\Skupni\FormCitanjeOsebe.pas' {FrmCitanjeOsebe},
  Appglob in '..\lib\Appglob.pas',
  RecpGlob in '..\Recepcija\RecpGlob.pas' {dmRecpGlob: TDataModule},
  FormCitanjeOsebeAd in '..\Skupni\FormCitanjeOsebeAd.pas' {FrmCitanjeOsebeAd},
  DataProstori in '..\recp_skupni\DataProstori.pas' {dmProstori: TDataModule},
  StrFunc in '..\lib\StrFunc.pas',
  qr4const_SLO in '..\QrPrev\qr4const_SLO.pas',
  qrprev in '..\QrPrev\qrprev.pas' {QRStandardPreview},
  DataOpombe in '..\Opombe\DataOpombe.pas',
  DialogOpombe in '..\Opombe\DialogOpombe.pas' {dlgOpombe};

{$R *.RES}

begin
  Vizitka := TfrmVizitka.Create(Application);
  Vizitka.Show;
  Vizitka.Update;
  Application.Initialize;
  Application.Title := 'GOSPODINJA';
  Application.CreateForm(TdmBazeROS, dmBazeROS);
  Application.CreateForm(TfrmRecpSobMain, frmRecpSobMain);
  Application.CreateForm(TdlgOsnova, dlgOsnova);
  Application.CreateForm(TdmPrevod, dmPrevod);
  Application.CreateForm(TfrmStatSobe, frmStatSobe);
  Application.CreateForm(TFrmCitanjeOsebe, FrmCitanjeOsebe);
  Application.CreateForm(TFrmCitanjeOsebeAd, FrmCitanjeOsebeAd);
  Application.CreateForm(TdmProstori, dmProstori);
  Application.CreateForm(TdlgOpombe, dlgOpombe);
  InitRec_liste.Inicializacija;
  InitBelezke.Inicializacija;
  Application.CreateForm(TdmRecpGlob, dmRecpGlob);
  Application.CreateForm(TdlgHotel, dlgHotel);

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
