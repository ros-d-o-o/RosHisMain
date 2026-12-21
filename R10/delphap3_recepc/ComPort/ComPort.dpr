program ComPort;

uses
  Forms,
  Main in 'Main.pas' {Form1},
  SerijskaKomunikacija in 'SerijskaKomunikacija.pas' {SK: TDataModule},
  VingCard in 'Vingcard.pas',
  AppGlob in '..\lib\Appglob.pas',
  KodDekodKartice in '..\KDEAuto\KodDekodKartice.pas',
  AutoKDE_TLB in '..\..\Program Files\Borland\Delphi 3\Imports\AutoKDE_TLB.pas';

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TForm1, Form1);
  Application.CreateForm(TSK, SK);
  Application.Run;
end.
