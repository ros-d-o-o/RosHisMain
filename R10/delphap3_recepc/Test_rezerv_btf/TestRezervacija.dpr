program TestRezervacija;

uses
  Forms,
  FormRezervacija in 'FormRezervacija.pas' {frmRezervacije},
  FormInverti in 'FormInverti.pas' {frmInverti},
  FormGlavni in 'FormGlavni.pas' {frmGlavni};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TfrmGlavni, frmGlavni);
  Application.CreateForm(TfrmRezervacije, frmRezervacije);
  Application.CreateForm(TfrmInverti, frmInverti);
  Application.Run;
end.
