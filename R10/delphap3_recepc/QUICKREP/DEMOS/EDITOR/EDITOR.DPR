program editor;

uses
  Forms,
  qredform in 'Qredform.pas';

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TEditorForm, EditorForm);
  Application.Run;
end.
