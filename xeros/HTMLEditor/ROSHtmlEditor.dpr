program ROSHtmlEditor;

uses
  Vcl.Forms,
  FormHtmlEditor in 'FormHtmlEditor.pas' {frmHtmlEditor},
  FormHtmlEditorHtmlEdit in 'FormHtmlEditorHtmlEdit.pas' {frmHtmlEdit},
  FormAddImage in 'FormAddImage.pas' {frmAddImage},
  Html2Pdf in 'C:\DelphiComponents\Htm2Pdf\Html2Pdf.pas',
  mORMotReport in 'C:\DelphiComponents\SynPDF\mORMotReport.pas',
  SynCommons in 'C:\DelphiComponents\SynPDF\SynCommons.pas',
  SynCrypto in 'C:\DelphiComponents\SynPDF\SynCrypto.pas',
  SynGdiPlus in 'C:\DelphiComponents\SynPDF\SynGdiPlus.pas',
  SynLZ in 'C:\DelphiComponents\SynPDF\SynLZ.pas',
  SynPdf in 'C:\DelphiComponents\SynPDF\SynPdf.pas',
  SynTable in 'C:\DelphiComponents\SynPDF\SynTable.pas',
  SynZip in 'C:\DelphiComponents\SynPDF\SynZip.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TfrmHtmlEditor, frmHtmlEditor);
  Application.CreateForm(TfrmHtmlEdit, frmHtmlEdit);
  Application.CreateForm(TfrmAddImage, frmAddImage);
  Application.Run;
end.
