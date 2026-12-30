unit fPanelFrame;

{$I htmlinc.inc}
{$DEFINE HRL}

interface

uses
  Windows, Messages, SysUtils, Variants, Classes,
  {$IFDEF HRL} HtPreviewFrame, {$ENDIF}
  Graphics, Controls, Forms, Dialogs, ExtCtrls, htmlcomp, htmldraw, Vcl.Menus;

{ SaveToPDF and PrintPreview are called from HTML via RTTI and will not work in Delphi 5 - Delphi 2007,
  for these versions THtPanel.OnURLClick should be used:
  }

{$IFDEF D2009UP}
{$M+}
{$METHODINFO ON}
{$RTTI EXPLICIT METHODS([vcPublic, vcPublished]) PROPERTIES([vcPublic, vcPublished]) FIELDS([vcProtected, vcPublic, vcPublished])}
{$ENDIF}

type
  TPanelFrame = class(TFrame)
    StartPanel: THtPanel;
    HtPanel1: THtPanel;
    SaveDialog1: TSaveDialog;
    PopupMenu1: TPopupMenu;
  private
    { Private declarations }
  public
    procedure SavetoPDF;
    procedure PrintPreview;
  end;

implementation

{$R *.dfm}

uses unitMain;


{ TPanelFrame }

procedure TPanelFrame.PrintPreview;
begin
  {$IFDEF HRL}
  ShowHtPrintPreview(HtPanel1.Doc);
  {$ENDIF}
end;

procedure TPanelFrame.SavetoPDF;
var PD: THtDocument;
begin
  if not SaveDialog1.Execute then
    exit;
  PD := THtDocument.Create(HtPanel1.Doc.CanvasClass.PrintCanvasClass);
  try
    PD.Parse(HtPanel1.HTML.Text);
    PD.Recalc;
    PD.GeneratePagesForPrint;
    PD.Surface.G.SavetoPDF(SaveDialog1.FileName);
  finally
    PD.Free
  end;
end;

initialization

  RegisterDemoFrame(TPanelFrame, 'Panel', 7);

end.
