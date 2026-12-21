program Project1;

uses
  Forms,
  Unit1 in 'Unit1.pas' {frmGostiHit},
  Unit2 in 'Unit2.pas' {qrNalepka: TQuickRep},
  FormPrazna in '..\lib\FormPrazna.pas' {frmPrazna},
  FormSQL in '..\lib\FormSQL.pas' {frmSQL},
  UnitKonvertSQL in '..\lib\UnitKonvertSQL.pas',
  Global_params in '..\Recp_skupni\Global_params.pas',
  KasaTiskalnik in '..\Odjava\KasaTiskalnik.pas',
  KasaQuickReport in '..\Odjava\KasaQuickReport.pas' {KasaQReport: TQuickRep},
  UnitPrevod in '..\Recp_skupni\UnitPrevod.pas',
  DataPrevod in '..\Recp_skupni\DataPrevod.pas' {dmPrevod: TDataModule};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TfrmGostiHit, frmGostiHit);
  Application.CreateForm(TqrNalepka, qrNalepka);
  Application.CreateForm(TfrmSQL, frmSQL);
  Application.Run;
end.
