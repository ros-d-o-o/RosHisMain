program NewLib;

uses
  Forms,
  Unit1 in 'Unit1.pas' {Form1},
  FormEmpty in 'FormEmpty.pas' {frmEmpty},
  TMDataM in 'TMDataM.pas' {MDataModule: TDataModule},
  DialogOsnova in 'DialogOsnova.pas' {dlgOsnova},
  DataOsnova in 'DataOsnova.pas' {dmOsnova: TDataModule},
  AppGlob in 'Appglob.pas',
  FormOsnova in 'FormOsnova.pas' {frmOsnova},
  DataAnimals in 'DataAnimals.pas' {dmAnimals: TDataModule},
  DialogAnimals in 'DialogAnimals.pas' {dlgAnimals},
  FormAnimals in 'FormAnimals.pas' {frmAnimals},
  DataItems in 'DataItems.pas' {dmItems: TDataModule},
  DialogItems in 'DialogItems.pas' {dlgItems},
  FormItems in 'FormItems.pas' {frmItems};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TForm1, Form1);
  Application.CreateForm(TdmAnimals, dmAnimals);
  Application.CreateForm(TdlgAnimals, dlgAnimals);
  Application.CreateForm(TfrmAnimals, frmAnimals);
  Application.CreateForm(TdmItems, dmItems);
  Application.CreateForm(TdlgItems, dlgItems);
  Application.CreateForm(TfrmItems, frmItems);
  Application.Run;
end.
