unit Unit1;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, FileUtil, PrintersDlgs, DateTimePicker, Forms, Controls,
  Graphics, Dialogs, ExtCtrls, StdCtrls, ComCtrls, ActnList, htmlcomp, htmldraw, htutils,
  htmlcss, htcanvasgdi, htcanvas, htcanvasgdip, htmledit, hteditactions, hthunspell, NHunSpell, htcanvasdx;  //htmlcss htmlpars
type

  { TForm1 }

  THtActionClass = class of TCustomAction;

  TForm1 = class(TForm)
    ImageList1: TImageList;
    PrintDialog1: TPrintDialog;
    ToolBar1: TToolBar;
    NewBtn: TToolButton;
    OpenBtn: TToolButton;
    SaveBtn: TToolButton;
    SaveAsBtn: TToolButton;
    CopyBtn: TToolButton;
    PasteBtn: TToolButton;
    CutBtn: TToolButton;
    PasteImageBtn: TToolButton;
    RedoBtn: TToolButton;
    FindBtn: TToolButton;
    ReplaceBtn: TToolButton;
    ToolBar2: TToolBar;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    BoldBtn: TToolButton;
    ItalicBtn: TToolButton;
    StrikeBtn: TToolButton;
    ToolButton3: TToolButton;
    SubScriptBtn: TToolButton;
    SuperScriptBtn: TToolButton;
    ToolButton4: TToolButton;
    AlignLeftBtn: TToolButton;
    AlignCenterBtn: TToolButton;
    AlignRightBtn: TToolButton;
    AlignFullBtn: TToolButton;
    ToolButton5: TToolButton;
    DecreaseIndentBtn: TToolButton;
    IncreaseIndentBtn: TToolButton;
    AddUrlBtn: TToolButton;
    AddCharBtn: TToolButton;
    OrderedListBtn: TToolButton;
    MergeCellsBtn: TToolButton;
    ToolButton6: TToolButton;
    UnorderedList: TToolButton;
    UnderlineBtn: TToolButton;
    UndoBtn: TToolButton;
    procedure FindBtnClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure MergeCellsBtnClick(Sender: TObject);
    procedure ReplaceBtnClick(Sender: TObject);
    procedure ToolButton6Click(Sender: TObject);
  private
    function ESpellCheck(Element: TElement; const Word: hstring): Boolean;
    { private declarations }
  public
    E: THtmlEditor;
    TN: THtTagNavigator;
    FontCombo: THtFontCombo;
    FontSize: THtFontSizeCombo;
    procedure SA(Btn: TToolButton; A: THtActionClass);
  end;

var
  Form1: TForm1;

implementation

{$R *.lfm}

{ TForm1 }


procedure TForm1.FindBtnClick(Sender: TObject);
begin
  E.FindDialog;
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
  HtDefaultCanvasClass := THtCanvasDX;
  Hunspell.ReadOXT(ExtractFilePath(ParamStr(0)) + 'dict-en.oxt');
  Hunspell.SpellDictionaries[0].Active := true;
  Hunspell.UpdateAndLoadDictionaries;
  TN := THtTagNavigator.Create(Self);
  TN.Parent := Self;
  TN.Align:= alBottom;
  E := THtmlEditor.Create(Self);
  E.Parent := Self;
  E.Align := alClient;
  E.BlockHighlightColor:= $A0AAAAFF;
  E.OnSpellCheck:= @ESpellCheck;
  E.SpellChecking:= true;
  E.Styles.Text :=' body {background: white; margin: 8px; font-size: 16px; font-family: Tahoma; } td, th {resize: horizontal} img {resize: both; '+
   ' draggable: true} tr {resize: vertical}';
  TN.Editor := E;
  E.BackgroundImageLoading:= true;
  E.LoadfromFile(ExtractFilePath(Paramstr(0)) + 'css3selectors.htm');
  SA(NewBtn, THtActionNew);
  SA(BoldBtn, THtActionFontBold);
  SA(ItalicBtn, THtActionFontItalic);
  SA(UnderlineBtn, THtActionFontUnderline);
  SA(OpenBtn, THtFileOpen);
  SA(SaveBtn, THtFileSave);
  SA(SaveAsBtn, THtFileSaveAs);
  SA(CopyBtn, THtActionCopy);
  SA(PasteBtn, THtActionPaste);
  SA(PasteImageBtn, THtActionPasteImage);
  SA(CutBtn, THtActionCut);
  SA(UndoBtn, THtActionUndo);
  SA(RedoBtn, THtActionRedo);
  SA(StrikeBtn, THtActionFontStrikeout);
  SA(SubScriptBtn, THtActionSubscript);
  SA(SuperScriptBtn, THtActionSuperscript);
  SA(AlignLeftBtn, THtActionAlignLeft);
  SA(AlignCenterBtn, THtActionAlignCenter);
  SA(AlignRightBtn, THtActionAlignRight);
  SA(AlignFullBtn, THtActionAlignFull);
  SA(IncreaseIndentBtn, THtActionIncreaseIndent);
  SA(DecreaseIndentBtn, THtActionDecreaseIndent);
  SA(AddUrlBtn, THtActionAddUrl);
  SA(AddCharBtn, THtActionAddChar);
  SA(OrderedListBtn, THtActionOrderedList);
  SA(UnorderedList, THtActionUnorderedList);
  FontCombo := THtFontCombo.Create(Self);
  FontCombo.Parent := ToolBar2;
  FontCombo.Width := 250;
  FontCombo.LoadFonts;
  FontCombo.Editor := E;
  FontSize := THtFontSizeCombo.Create(Self);
  FontSize.Parent := ToolBar2;
  FontSize.Width := 100;
  FontSize.Editor := E;
  ActiveControl := E;
  E.CaretStart;
end;

function TForm1.ESpellCheck(Element: TElement; const Word: hstring): Boolean;
var i: integer;
begin
  Result := true;
  for i := 0 to Hunspell.SpellDictionaryCount - 1 do
    if Hunspell.SpellDictionaries[i].Active then
      if Hunspell.SpellDictionaries[i].Spell(Word) then
        exit;
  Result := false;
end;


procedure TForm1.MergeCellsBtnClick(Sender: TObject);
begin
  E.MergeSelectedCells
end;

procedure TForm1.ReplaceBtnClick(Sender: TObject);
begin
  E.ReplaceDialog;
end;

procedure TForm1.ToolButton6Click(Sender: TObject);
begin
  //ShowMessage(HtDefaultProfiler.AsString);
end;

procedure TForm1.SA(Btn: TToolButton; A: THtActionClass);
var Save: integer;
begin
  Save := Btn.ImageIndex;
  Btn.Action := A.Create(Self);
  Btn.ImageIndex := Save;
end;

end.

