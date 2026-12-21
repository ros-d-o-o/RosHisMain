program Project7;

uses
  Forms,
  Unit10 in 'Unit10.pas' {Form10},
  Facility1_wsdl in 'Facility1_wsdl.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TForm10, Form10);
  Application.Run;
end.
