program Spool_invr;

uses
  Forms,
  FormSpoolInvr in 'FormSpoolInvr.pas' {frmInverti},
  DataSpoolInvr in 'DataSpoolInvr.pas' {dmSpoolInvr: TDataModule},
  DataSQL in '..\lib\DataSQL.pas' {dmSQL: TDataModule},
  BazeROS in '..\Skupni\BazeROS.pas' {dmBazeROS: TDataModule},
  DataRec_init in '..\Recp_skupni\DataRec_init.pas' {dmRec_init: TDataModule},
  OdjavaGlob in '..\Recp_skupni\OdjavaGlob.pas',
  DataProstori in '..\Recp_skupni\DataProstori.pas' {dmProstori: TDataModule},
  AppGlob in '..\lib\Appglob.pas',
  Global_params in '..\Recp_skupni\Global_params.pas',
  DataPrevod in '..\Recp_skupni\DataPrevod.pas' {dmPrevod: TDataModule},
  UnitPrevod in '..\Recp_skupni\UnitPrevod.pas',
  FormCitanjeOsebe in '..\Skupni\FormCitanjeOsebe.pas' {FrmCitanjeOsebe},
  FormCitanjeOsebeAd in '..\Skupni\FormCitanjeOsebeAd.pas' {FrmCitanjeOsebeAd},
  UnitKonvertSQL in '..\lib\UnitKonvertSQL.pas';

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TdmBazeROS, dmBazeROS);
  Application.CreateForm(TdmSQL, dmSQL);
  Application.CreateForm(TdmRec_init, dmRec_init);
  Application.CreateForm(TdmProstori, dmProstori);
  Application.CreateForm(TdmSpoolInvr, dmSpoolInvr);
  Application.CreateForm(TfrmInverti, frmInverti);
  Application.CreateForm(TdmPrevod, dmPrevod);
  Application.CreateForm(TFrmCitanjeOsebe, FrmCitanjeOsebe);
  Application.CreateForm(TFrmCitanjeOsebeAd, FrmCitanjeOsebeAd);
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
