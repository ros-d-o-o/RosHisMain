program preview;

uses
  Forms,
  mainform in 'mainform.pas' {Main},
  rep1form in 'rep1form.pas' {Report1Form},
  prevform in 'prevform.pas' {PreviewForm};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TMain, Main);
  Application.Run;
end.
