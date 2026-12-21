program Caracas;

uses
  Forms,
  Main in 'Main.pas' {Form1},
  CaracasUtils in '..\Telefon\CaracasUtils.pas',
  AppGlob in '..\lib\Appglob.pas',
  SerijskaKomunikacija in '..\ComPort\SerijskaKomunikacija.pas' {SK: TDataModule},
  Caracas_TLB in 'Caracas_TLB.pas',
  CaracasA in 'CaracasA.pas' {CaracasAuto: CoClass};

{$R *.TLB}

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TForm1, Form1);
  Application.CreateForm(TSK, SK);
  Application.Run;
end.
