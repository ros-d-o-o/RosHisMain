program Rec_prodaja;

uses
  Forms,
  FormRec_Prodaja in 'FormRec_Prodaja.pas' {frmRec_Prodaja},
  DataGrafZasedenosti in 'DataGrafZasedenosti.pas' {dmGrafZasedenosti: TDataModule},
  FormPogojiOsnova in '..\lib\FormPogojiOsnova.pas' {frmPogojiOsnova},
  FormPogoji in 'FormPogoji.pas' {frmPogoji},
  DataOsnova in '..\lib\DataOsnova.pas' {dmOsnova: TDataModule},
  DataSTRMOsnova in 'DataSTRMOsnova.pas' {dmSTRMOsnova: TDataModule},
  AppGlob in '..\lib\Appglob.pas',
  DialogOsnova in '..\lib\DIALOGOSNOVA.PAS' {dlgOsnova},
  FormGrafZasedenosti in 'FormGrafZasedenosti.pas' {frmGrafZasedenosti},
  FormOsnova in '..\lib\FORMOSNOVA.PAS' {frmOsnova},
  FormIzpisSifrantov in '..\lib\FORMIZPISSIFRANTOV.PAS' {frmIzpisSifrantov},
  DataRecProdaja in 'DataRecProdaja.pas' {dmRecProdaja: TDataModule},
  DataPlahtaOsnova in 'DataPlahtaOsnova.pas' {dmPlahtaOsnova: TDataModule},
  DataPlahta in 'DataPlahta.pas' {dmPlahta: TDataModule},
  FormPlahta in 'FormPlahta.pas' {frmPlahta},
  FormPrintPlahta in 'FormPrintPlahta.pas' {FrmPrintPlahta},
  FormDelam in 'FormDelam.pas' {frmDelam},
  DataDQInverti in 'DataDQInverti.pas' {dmDQInverti: TDataModule},
  FormZpoTipih in 'FormZpoTipih.pas' {FrmZpoTipih},
  DataTipiProstorovOsnova in 'DataTipiProstorovOsnova.pas' {dmTipiProstorovOsnova: TDataModule};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TdmSTRMOsnova, dmSTRMOsnova);
  Application.CreateForm(TdmTipiProstorovOsnova, dmTipiProstorovOsnova);
  Application.CreateForm(TdmGrafZasedenosti, dmGrafZasedenosti);
  Application.CreateForm(TdmRecProdaja, dmRecProdaja);
  Application.CreateForm(TdmPlahtaOsnova, dmPlahtaOsnova);
  Application.CreateForm(TdmPlahta, dmPlahta);
  Application.CreateForm(TdmDQInverti, dmDQInverti);
  Application.CreateForm(TfrmRec_Prodaja, frmRec_Prodaja);
  Application.CreateForm(TfrmPogojiOsnova, frmPogojiOsnova);
  Application.CreateForm(TfrmPogoji, frmPogoji);
  Application.CreateForm(TfrmGrafZasedenosti, frmGrafZasedenosti);
  Application.CreateForm(TfrmPlahta, frmPlahta);
  Application.CreateForm(TFrmPrintPlahta, FrmPrintPlahta);
  Application.CreateForm(TfrmDelam, frmDelam);
  Application.CreateForm(TFrmZpoTipih, FrmZpoTipih);
  Application.Run;
end.
