unit Unit1;

{$I htmlinc.inc}

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants,
  FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics, FMX.Dialogs, FMX.Layouts, fmx.fhtmldraw, //htmldraw
  fmx.fhtmlcomp, fmx.fhtmledit, FMX.StdCtrls,
  FMX.ScrollBox, System.ImageList, FMX.ImgList, fmx.fhteditactions, fmx.fhtmlgraph,
  System.Actions, FMX.ActnList, FMX.Controls.Presentation, htprofiler, FMX.Memo;

type
  TForm7 = class(TForm)
    HtmlEditor1: THtmlEditor;
    ActionList1: TActionList;
    HtmlEditHtActionNew1: THtActionNew;
    HtmlEditHtFileOpen1: THtFileOpen;
    HtmlEditHtFileSave1: THtFileSave;
    HtmlEditHtFileSaveAs1: THtFileSaveAs;
    HtmlEditHtActionCopy1: THtActionCopy;
    HtmlEditHtActionCut1: THtActionCut;
    HtmlEditHtActionPaste1: THtActionPaste;
    HtmlEditHtActionPasteImage1: THtActionPasteImage;
    HtmlEditHtActionUndo1: THtActionUndo;
    HtmlEditHtActionFontBold1: THtActionFontBold;
    HtmlEditHtActionFontItalic1: THtActionFontItalic;
    HtmlEditHtActionFontUnderline1: THtActionFontUnderline;
    HtmlEditHtActionFontStrikeout1: THtActionFontStrikeout;
    HtmlEditHtActionSubscript1: THtActionSubscript;
    HtmlEditHtActionSuperscript1: THtActionSuperscript;
    HtmlEditHtActionAlignLeft1: THtActionAlignLeft;
    HtmlEditHtActionAlignRight1: THtActionAlignRight;
    HtmlEditHtActionAlignCenter1: THtActionAlignCenter;
    HtActionAlignFull1: THtActionAlignFull;
    HtmlEditHtActionUnorderedList1: THtActionUnorderedList;
    HtmlEditHtActionOrderedList1: THtActionOrderedList;
    HtmlEditHtActionIncreaseIndent1: THtActionIncreaseIndent;
    HtmlEditHtActionDecreaseIndent1: THtActionDecreaseIndent;
    HtmlEditHtActionAddUrl1: THtActionAddUrl;
    HtmlEditHtActionSetHeader1: THtActionSetHeader;
    HtmlEditHtActionMarkdownHighlight1: THtActionMarkdownHighlight;
    HtmlEditHtActionPascalHighlight1: THtActionPascalHighlight;
    HtmlEditHtActionHTMLHighlight1: THtActionHTMLHighlight;
    HtmlEditHtActionAddChar1: THtActionAddChar;
    HtTableAddRow1: THtTableAddRow;
    HtTableDeleteRow1: THtTableDeleteRow;
    HtTableInsertCol1: THtTableInsertCol;
    HtTableDeleteCol1: THtTableDeleteCol;
    HtTableIncColspan1: THtTableIncColspan;
    HtTableDecColspan1: THtTableDecColspan;
    HtActionRedo1: THtActionRedo;
    ToolBar1: TToolBar;
    SpeedButton7: TSpeedButton;
    SpeedButton8: TSpeedButton;
    SpeedButton9: TSpeedButton;
    SpeedButton10: TSpeedButton;
    SpeedButton11: TSpeedButton;
    SpeedButton12: TSpeedButton;
    SpeedButton13: TSpeedButton;
    SpeedButton14: TSpeedButton;
    SpeedButton15: TSpeedButton;
    SpeedButton17: TSpeedButton;
    SpeedButton18: TSpeedButton;
    PopupCopyBtn: TButton;
    procedure PopupCopyBtnClick(Sender: TObject);
    procedure HtmlEditor1MouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Single);
    procedure HtmlEditor1MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Single);
  private
    { Private declarations }
  public

  end;

var
  Form7: TForm7;

implementation

{$R *.fmx}


procedure TForm7.HtmlEditor1MouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Single);
begin
  PopupCopyBtn.Visible := false;
end;

procedure TForm7.HtmlEditor1MouseUp(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Single);
begin
  if not HtmlEditor1.Doc.Selection.Empty then
  begin
    PopupCopyBtn.Position.Y := HtmlEditor1.OffsetY + 20;
    PopupCopyBtn.Position.X := HtmlEditor1.OffsetX + 20;
    PopupCopyBtn.Visible := true;
  end;
end;

procedure TForm7.PopupCopyBtnClick(Sender: TObject);
begin
  PopupCopyBtn.Visible := false;
  HtmlEditor1.CopySelectiontoClipboard;
end;

end.
