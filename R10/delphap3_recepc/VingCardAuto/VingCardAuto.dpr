program VingCardAuto;

uses
  Forms,
  Main in 'Main.pas' {Form1},
  SerijskaKomunikacija in '..\ComPort\SerijskaKomunikacija.pas' {SK: TDataModule},
  VingCard in '..\ComPort\Vingcard.pas',
  VingCardAuto_TLB in 'VingCardAuto_TLB.pas',
  AUtoVingCard in 'AUtoVingCard.pas' {AutoVingCard: CoClass},
  KodDekodKartice in '..\KDEAuto\KodDekodKartice.pas';

{$R *.TLB}

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TForm1, Form1);
  Application.CreateForm(TSK, SK);
  Application.Run;
end.
