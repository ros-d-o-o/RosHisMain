program AutoKDE;

uses
  Forms,
  FormAutoKDE in 'FormAutoKDE.pas' {frmAutoKDE},
  AutoKDE_TLB in 'AutoKDE_TLB.pas',
  AutoKDEKartica in 'AutoKDEKartica.pas' {KarticaKDE: CoClass},
  SerijskaKomunikacija in 'SerijskaKomunikacija.pas' {SK: TDataModule},
  KDEKartica in 'KDEKartica.pas',
  KodDekodKartice in 'KodDekodKartice.pas';

{$R *.TLB}

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TfrmAutoKDE, frmAutoKDE);
  Application.CreateForm(TSK, SK);
  Application.Run;
end.
