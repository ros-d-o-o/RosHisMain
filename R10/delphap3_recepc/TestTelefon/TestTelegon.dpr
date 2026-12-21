program TestTelegon;

uses
  Forms,
  Main in 'Main.pas' {Form1},
  PTT_TLB in '..\..\Program Files\Borland\Delphi 3\Imports\PTT_TLB.pas',
  MailSlotUtils in '..\Telefon\MailSlotUtils.pas';

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
