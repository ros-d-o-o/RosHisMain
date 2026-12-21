program PrenosPartner;

uses
  Forms,
  FORMPRENOS in 'FORMPRENOS.pas' {frmPrenos},
  AppGlob in '..\lib\Appglob.pas',
  PrenosPartnerji in 'PrenosPartnerji.pas',
  dataBTF in 'dataBTF.pas' {dmBTF: TDataModule},
  DataPartnerjiOsnova in 'DataPartnerjiOsnova.pas' {dmPartnerjiOsnova: TDataModule};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TfrmPrenos, frmPrenos);
  Application.CreateForm(TdmBTF, dmBTF);
  Application.CreateForm(TdmPartnerjiOsnova, dmPartnerjiOsnova);
  Application.Run;
end.
