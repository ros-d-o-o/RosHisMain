program RacunFaktura;

uses
  Forms,
  FormRacunFaktura in 'FormRacunFaktura.pas' {frmRacunFaktura},
  DataRecepcija in '\delphap2\Odjava\DataRecepcija.pas' {dmRecepcija: TDataModule},
  DataRec_init in '\delphap2\Odjava\DataRec_init.pas' {dmRec_init: TDataModule},
  DataRacunFaktura in 'DataRacunFaktura.pas' {dmRacFakt: TDataModule},
  OdjavaGlob in '\delphap2\Odjava\OdjavaGlob.pas';

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TdmRecepcija, dmRecepcija);
  Application.CreateForm(TdmRec_init, dmRec_init);
  Application.CreateForm(TdmRacFakt, dmRacFakt);
  Application.CreateForm(TfrmRacunFaktura, frmRacunFaktura);
  Application.Run;
end.
