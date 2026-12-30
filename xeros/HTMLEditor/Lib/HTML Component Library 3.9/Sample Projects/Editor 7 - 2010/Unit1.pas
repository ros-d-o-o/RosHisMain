unit Unit1;

{$I htmlinc.inc}

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, htmledit, htmlcomp, ExtCtrls, ToolWin, ComCtrls, hteditactions, htmlcss, htmlpars,
  {$IFDEF HRL}HtPreviewFrame7, {$ENDIF}
  StdActns, ActnList, ImgList, StdCtrls, htmldraw, htutils, htrtf, htmldbcomp, uAddImage;

type
  TForm1 = class(TForm)
    ToolBar1: TToolBar;
    Panel1: TPanel;
    E: THtmlEditor;
    ImageList1: TImageList;
    ActionList1: TActionList;
    HtActionFontBold1: THtActionFontBold;
    HtActionFontItalic1: THtActionFontItalic;
    HtActionFontUnderline1: THtActionFontUnderline;
    HtActionFontStrikeout1: THtActionFontStrikeout;
    HtActionSubscript1: THtActionSubscript;
    HtActionSuperscript1: THtActionSuperscript;
    HtActionAlignLeft1: THtActionAlignLeft;
    HtActionAlignRight1: THtActionAlignRight;
    HtActionAlignCenter1: THtActionAlignCenter;
    HtActionUnorderedList1: THtActionUnorderedList;
    HtActionOrderedList1: THtActionOrderedList;
    HtActionIncreaseIndent1: THtActionIncreaseIndent;
    HtActionDecreaseIndent1: THtActionDecreaseIndent;
    HtActionCopy1: THtActionCopy;
    HtActionPaste1: THtActionPaste;
    HtFileOpen1: THtFileOpen;
    HtFileSaveAs1: THtFileSaveAs;
    HtActionPasteImage1: THtActionPasteImage;
    HtActionAddUrl1: THtActionAddUrl;
    HtActionSetHeader1: THtActionSetHeader;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    ToolButton4: TToolButton;
    ToolButton5: TToolButton;
    ToolButton6: TToolButton;
    ToolButton7: TToolButton;
    ToolButton8: TToolButton;
    ToolButton9: TToolButton;
    ToolButton10: TToolButton;
    ToolButton11: TToolButton;
    ToolButton12: TToolButton;
    ToolButton13: TToolButton;
    ToolButton14: TToolButton;
    ToolButton15: TToolButton;
    ToolButton16: TToolButton;
    ToolButton17: TToolButton;
    ToolButton18: TToolButton;
    ToolButton19: TToolButton;
    ToolButton20: TToolButton;
    HtActionNew1: THtActionNew;
    HtTagNavigator1: THtTagNavigator;
    HtAddTableCombo1: THtAddTableCombo;
    ToolButton21: TToolButton;
    HtActionUndo1: THtActionUndo;
    HtActionRedo1: THtActionRedo;
    ToolButton22: TToolButton;
    ToolButton23: TToolButton;
    HtActionCut1: THtActionCut;
    FindBtn: TToolButton;
    AddImageBtn: TToolButton;
    AddCharBtn: TToolButton;
    HtActionAddChar1: THtActionAddChar;
    MergeCellsBtn: TToolButton;
    ToolBar2: TToolBar;
    HtFontCombo1: THtFontCombo;
    HtFontSizeCombo1: THtFontSizeCombo;
    HtTextColorCombo1: THtTextColorCombo;
    HtBgColorCombo1: THtBgColorCombo;
    HtBorderCombo1: THtBorderCombo;
    LeftPages: TPageControl;
    TabSheet1: TTabSheet;
    TreePanel: THtPanel;
    TabSheet2: TTabSheet;
    Panel2: TPanel;
    SearchEdit: TEdit;
    SearchPanel: THtPanel;
    TabSheet3: TTabSheet;
    ChangesPanel: THtPanel;
    TabSheet4: TTabSheet;
    CSSPanel: THtPanel;
    Splitter1: TSplitter;
    SearchTimer: TTimer;
    TreeBtn: TToolButton;
    ToolButton24: TToolButton;
    PrintDialog1: TPrintDialog;
    function EGetURL(Sender: THtDocument; const Url: String;
      Element: TElement): String;
    function EGetImage(Sender: THtDocument; const Url: String;
      Element: TElement): TBytes;
    procedure FindBtnClick(Sender: TObject);
    procedure AddImageBtnClick(Sender: TObject);
    procedure MergeCellsBtnClick(Sender: TObject);
    procedure SearchTimerTimer(Sender: TObject);
    procedure TreePanelElementClick(Sender: TElement);
    procedure SearchEditChange(Sender: TObject);
    procedure SearchPanelUrlClick(Sender: TElement);
    procedure LeftPagesChange(Sender: TObject);
    procedure EAfterLoad(Sender: TObject);
    procedure ECaretMoved(Sender: TObject);
    procedure TreeBtnClick(Sender: TObject);
    procedure ToolButton24Click(Sender: TObject);
  private
    function GetCurrentCSS: string;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

function TForm1.EGetURL(Sender: THtDocument; const Url: String;
  Element: TElement): String;
var s, filepath: string;
begin
  try
    if E.CurrentFile <> '' then filepath:=ExtractFilePath(E.CurrentFile)
      else filepath:=ExtractFilePath(Paramstr(0));
    s := URL;
    if AnsiStartsWith(AnsiLowerCase(s), 'cid:') then
      delete(s, 1, 4);
    if AnsiStartsWith(s, 'file://') then delete(s, 1, 7);
    if ExtractFilePath(s)='' then
      Result := Sender.ImageFiletoString(filepath + s)
    else
      Result := Sender.ImageFiletoString(s)
  except
  end;
end;


procedure TForm1.FindBtnClick(Sender: TObject);
begin
  E.FindDialog;
end;

procedure TForm1.LeftPagesChange(Sender: TObject);
begin
  if LeftPages.ActivePageIndex = 2 then
    ChangesPanel.HTML.Text := E.ChangesReport;
end;

procedure TForm1.MergeCellsBtnClick(Sender: TObject);
begin
  if E.Doc.Selection.CellMode then
    E.MergeSelectedCells
end;

procedure TForm1.SearchEditChange(Sender: TObject);
begin
  if length(SearchEdit.Text) > 1 then
  begin
    SearchTimer.Enabled := false;
    SearchTimer.Enabled := true;
  end;
end;

procedure TForm1.SearchPanelUrlClick(Sender: TElement);
var EX: TElement;
    n, k: integer;
begin
  if not TrystrtoInt(Sender['pos'], n) then
    exit;
  if not TrystrtoInt(Sender['charpos'], k) then
    k := 1;
  EX := E.GetElementbyAbsolutePosition(n, true);
  if Assigned(EX) then
  begin
    E.Doc.Selection.StartElement := EX;
    E.Doc.Selection.EndElement := EX;
    E.Doc.Selection.StartPos := k;
    E.Doc.Selection.EndPos := k + length(SearchEdit.Text);
    E.ScrollSelectionIntoView;
    E.Repaint;
  end;
end;

procedure TForm1.SearchTimerTimer(Sender: TObject);
begin
  SearchTimer.Enabled := false;
  SearchPanel.HTML.Text := E.CreateSearchResult(Searchedit.Text);
  SearchPanel.Doc.Recalc;
  SearchPanel.Repaint;
end;

procedure TForm1.TreeBtnClick(Sender: TObject);
begin
  LeftPages.Visible := not LeftPages.Visible;
  if LeftPages.Visible then
  begin
    TreePanel.HTML.Text := E.CreateTableofContents;
    SearchPanel.HTML.Clear;
  end;
end;

procedure TForm1.TreePanelElementClick(Sender: TElement);
var s: string; EX: TElement;
begin
  s := Sender['content'];
  if s <> '' then
  begin
    EX := E.Doc;
    while Assigned(EX) do
    begin
      if (EX.Tag = Sender.Tag) and (EX.InnerText = s) then
      begin
        E.ScrollIntoTop(EX);
        exit
      end;
      EX := EX.NextElement;
    end;
  end;
end;

procedure TForm1.AddImageBtnClick(Sender: TObject);
var
  AF: TAddImageForm;
  URL, align: string;
  P: TElement;
  i: Integer;
  BS: TBytesStream;
begin
  if E.Current = nil then
    exit;
  AF := TAddImageForm.Create(Self);
  try
    P := TElement(E.Current.NearestBlockParent);
    while Assigned(P) and (P.Tag <> 'html') do
    begin
      AF.ElementCombo.Items.Add(P.Tag);
      P := P.Parent;
    end;
    AF.ElementCombo.ItemIndex := 0;
    if AF.ShowModal = mrOk then
    begin
      if AF.FileNameEdit.Text <> '' then
      begin
        if AF.EmbedBox.Checked and not AF.AlignBackground.Checked then
        begin
          URL := AF.FileNameEdit.Text;
          BS := TBytesStream.Create;
          try
            BS.LoadFromFile(Url);
            E.AddImageAtCursor(BS.Bytes);
          finally
            BS.Free
          end;
          exit;
        end
        else begin
          URL := ReplaceStr(AF.FileNameEdit.Text, '\', '/');
          if not AnsiStartsWith(AnsiLowerCase(URL), 'file://') then
            URL := 'file://' + URL;
        end;
      end else
      begin
        URL := AF.URLEdit.Text;
        if not AnsiStartsWith(AnsiLowerCase(URL), 'http://') and not AnsiStartsWith(AnsiLowerCase(URL), 'https://') then
          URL := 'http://' + URL;
      end;
      if AF.AlignLeft.Checked then
        align := 'left'
      else if AF.AlignRight.Checked then
        align := 'right';
    end;
    if AF.AlignBackground.Checked then
    begin
      P := TElement(E.Current.NearestBlockParent);
      for i := 0 to AF.ElementCombo.ItemIndex - 1 do
        P := P.Parent;
      if AF.EmbedBox.Checked then
      begin
        URL := AF.FileNameEdit.Text;
        BS := TBytesStream.Create;
        try
          BS.LoadFromFile(Url);
          URL := Base64EncodeBytes(BS.Bytes);
        finally
          BS.Free
        end;
        //P.AddCSS('background-image: url(''data:image/bitmap;base64,' + URL + ''');', true);
        P['background'] := 'data:image/bitmap;base64,' + URL;
      end else
      P.AddCSS('background-image: url(''' + URL + ''');', true);
      E.Refresh;
    end
    else
      E.AddImageAtCursor(URL, AF.WidthEdit.Value, AF.HeightEdit.Value, align);
  finally
    AF.Free;
  end;
end;

procedure TForm1.EAfterLoad(Sender: TObject);
begin
  if LeftPages.Visible then
    TreePanel.HTML.Text := E.CreateTableofContents;
end;

procedure TForm1.ECaretMoved(Sender: TObject);
var
  EP: TElement;
begin
  if E.Current <> nil then
  begin
    if not E.Current.IsBlock then
      EP := TElement(E.Current.NearestBlockParent)
    else
      EP := E.Current;
    if Assigned(EP) then
    begin
      if LeftPages.Visible and (LeftPages.ActivePage = TabSheet4) then
        CSSPanel.HTML.Text := GetCurrentCSS;
    end;
    if E.Current.Tag <> 'ol' then
      EP := TElement(E.Current.UpTo('ol'))
    else
      EP := E.Current;
  end;
end;

function TForm1.EGetImage(Sender: THtDocument; const Url: String;
  Element: TElement): TBytes;
var
b:TBitmap;
st:TBytesStream;
begin
  result:=nil;
  if not FileExists(Url) then exit;
  B := TBitmap.Create;
  B.LoadFromFile(Url);
  if b<>nil then
  begin
     ST := TBytesStream.Create;
      try
        //B.PixelFormat := pf32bit;
        B.SaveToStream(ST);
        Result := ST.Bytes;
      finally
        ST.Free
      end;
   end;
end;

function TForm1.GetCurrentCSS: string;
var WL: TCSSWeightList;
    P: TElement;
    i: integer;
    s: string;
begin
  WL := TCSSWeightList.Create(16);
  if E.Current.IsText then
    P := E.Current.Parent
  else
    P := E.Current;
  Result := '';
  while Assigned(P) do
  begin
    WL.Clear;
    HTML4StyleSheet.GetElementSelectors(P, WL, [], cmAll, E.Doc.ClientWidth, E.Doc.DeviceWidth);
    E.Doc.Styles.GetElementSelectors(P, WL, [], cmAll, E.Doc.ClientWidth, E.Doc.DeviceWidth);
    { inline style }
    if Assigned(P.SelfStyleSheet) then
      P.SelfStyleSheet.GetElementSelectors(P, WL, [], cmAll, E.Doc.ClientWidth, E.Doc.DeviceWidth);
    for i := 0 to WL.Count - 1 do
    begin
      s := CSSValuetoString(WL[i]^);
      Result := '<div class="prop"><span class="propname">' + copy(s, 1, FindChar(':', s))  + '</span><span class="propvalue">' +
        copy(s, FindChar(':', s) + 1, MaxInt) +'</span></div>' + Result;
    end;
    P := P.Parent;
  end;
  WL.Free;
end;


procedure TForm1.ToolButton24Click(Sender: TObject);
begin
{$IFDEF HRL}
  ShowHtPrintPreview(E.Doc, E.Styles.Text);
{$ENDIF}
end;

end.
