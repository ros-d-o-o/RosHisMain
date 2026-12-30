program ChatSample;

uses
  Vcl.Forms,
  Unit1 in 'Unit1.pas' {ChatForm},
  htchat in 'htchat.pas',
  Vcl.Themes,
  Vcl.Styles;

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TChatForm, ChatForm);
  Application.Run;
end.
