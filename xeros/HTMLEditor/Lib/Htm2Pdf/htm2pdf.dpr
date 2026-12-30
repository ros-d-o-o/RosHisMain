program htm2pdf;

uses
  Forms,
  Main_Form in 'Main_Form.pas' {MainForm},
  Html2Pdf in 'Html2Pdf.pas',
  AlphaBlendUn in '..\HtmlViewer11.9\source\AlphaBlendUn.pas',
  BegaHtmlPrintPreviewForm in '..\HtmlViewer11.9\source\BegaHtmlPrintPreviewForm.pas',
  BegaMetaFilePrinter in '..\HtmlViewer11.9\source\BegaMetaFilePrinter.pas',
  BegaPreview in '..\HtmlViewer11.9\source\BegaPreview.pas' {BegaCustomPreviewFrame: TFrame},
  BegaPreviewForm in '..\HtmlViewer11.9\source\BegaPreviewForm.pas' {BegaCustomPrintPreviewForm},
  BegaPreviewPanel in '..\HtmlViewer11.9\source\BegaPreviewPanel.pas',
  BegaScrollBox in '..\HtmlViewer11.9\source\BegaScrollBox.pas',
  BegaZoom in '..\HtmlViewer11.9\source\BegaZoom.pas',
  BuffConv in '..\HtmlViewer11.9\source\BuffConv.pas',
  BuffConvArrays in '..\HtmlViewer11.9\source\BuffConvArrays.pas',
  DitherUnit in '..\HtmlViewer11.9\source\DitherUnit.pas',
  FramBrwz in '..\HtmlViewer11.9\source\FramBrwz.pas',
  FrameViewerReg in '..\HtmlViewer11.9\source\FrameViewerReg.pas',
  framview in '..\HtmlViewer11.9\source\framview.pas',
  GDIPL2A in '..\HtmlViewer11.9\source\GDIPL2A.pas',
  HSLUtils in '..\HtmlViewer11.9\source\HSLUtils.pas',
  HtmlBuffer in '..\HtmlViewer11.9\source\HtmlBuffer.pas',
  HtmlCaches in '..\HtmlViewer11.9\source\HtmlCaches.pas',
  HtmlFonts in '..\HtmlViewer11.9\source\HtmlFonts.pas',
  htmlgif1 in '..\HtmlViewer11.9\source\htmlgif1.pas',
  HTMLGif2 in '..\HtmlViewer11.9\source\HTMLGif2.pas',
  HtmlGlobals in '..\HtmlViewer11.9\source\HtmlGlobals.pas',
  HtmlImages in '..\HtmlViewer11.9\source\HtmlImages.pas',
  Htmlsbs1 in '..\HtmlViewer11.9\source\Htmlsbs1.pas',
  HTMLSubs in '..\HtmlViewer11.9\source\HTMLSubs.pas',
  HtmlSymb in '..\HtmlViewer11.9\source\HtmlSymb.pas',
  HTMLUn2 in '..\HtmlViewer11.9\source\HTMLUn2.pas',
  htmlview in '..\HtmlViewer11.9\source\htmlview.pas',
  MetaFilePrinter in '..\HtmlViewer11.9\source\MetaFilePrinter.pas',
  msimg32 in '..\HtmlViewer11.9\source\msimg32.pas',
  ReadHTML in '..\HtmlViewer11.9\source\ReadHTML.pas',
  StylePars in '..\HtmlViewer11.9\source\StylePars.pas',
  StyleTypes in '..\HtmlViewer11.9\source\StyleTypes.pas',
  StyleUn in '..\HtmlViewer11.9\source\StyleUn.pas',
  UrlConn in '..\HtmlViewer11.9\source\UrlConn.pas',
  URLSubs in '..\HtmlViewer11.9\source\URLSubs.pas',
  vwPrint in '..\HtmlViewer11.9\source\vwPrint.pas',
  mORMotReport in '..\SynPDF\mORMotReport.pas',
  SynCommons in '..\SynPDF\SynCommons.pas',
  SynCrypto in '..\SynPDF\SynCrypto.pas',
  SynGdiPlus in '..\SynPDF\SynGdiPlus.pas',
  SynLZ in '..\SynPDF\SynLZ.pas',
  SynPdf in '..\SynPDF\SynPdf.pas',
  SynTable in '..\SynPDF\SynTable.pas',
  SynZip in '..\SynPDF\SynZip.pas';

{$I ..\SynPDF\Synopse.inc}

{$R *.res}

begin
  Application.Initialize;
{$ifdef ISDELPHI2007ANDUP}
  Application.MainFormOnTaskbar := True;
{$endif}
  Application.CreateForm(TMainForm, MainForm);
  Application.Run;
end.
