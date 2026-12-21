program HitGostNalepke;

uses
  Forms,
  qrGostHitNalepka in 'qrGostHitNalepka.pas' {qrNalepka: TQuickRep},
  FormPrazna in '..\lib\FormPrazna.pas' {frmPrazna},
  FormSQL in '..\lib\FormSQL.pas' {frmSQL},
  UnitKonvertSQL in '..\lib\UnitKonvertSQL.pas',
  Global_params in '..\Recp_skupni\Global_params.pas',
  KasaTiskalnik in '..\Odjava\KasaTiskalnik.pas',
  KasaQuickReport in '..\Odjava\KasaQuickReport.pas' {KasaQReport: TQuickRep},
  UnitPrevod in '..\Recp_skupni\UnitPrevod.pas',
  DataPrevod in '..\Recp_skupni\DataPrevod.pas' {dmPrevod: TDataModule},
  BazeROS in '..\Skupni\BazeROS.pas' {dmBazeROS: TDataModule},
  FormGostiHit in 'FormGostiHit.pas' {frmGostiHit},
  StrFunc in '..\NewLib\StrFunc.pas',
  AppGlob in '..\lib\Appglob.pas';

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TdmBazeROS, dmBazeROS);
  Application.CreateForm(TfrmGostiHit, frmGostiHit);
  Application.CreateForm(TqrNalepka, qrNalepka);
  Application.CreateForm(TfrmSQL, frmSQL);
  Application.Run;
end.
