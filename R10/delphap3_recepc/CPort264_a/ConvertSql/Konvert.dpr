
program Konvert;

uses
  Forms,
  Converter in 'Converter.pas' {ConvertSQL};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TConvertSQL, ConvertSQL);
  Application.Run;
end.
