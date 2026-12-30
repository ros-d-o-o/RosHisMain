unit Unit1;

{$I htmlinc.inc}

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants,
  FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics, FMX.Dialogs, FMX.Text,
  System.ImageList, FMX.ImgList, FMX.StdCtrls, fmx.fhteditactions,
  System.Actions, FMX.ActnList, FMX.Layouts, fmx.fhtmlcomp, fmx.fhtmledit,
  {$IFDEF HRL}
  fmx.htpreviewframe,
  {$ENDIF}
  FMX.Controls.Presentation, FMX.ListBox, FMX.Colors, htcanvas, fmx.htcanvasfmx, fmx.uAddImage, fmx.fhtmldraw,   //htcanvasdx
  htutils, hthints, fmx.fhtmlgraph,
  FMX.Edit, FMX.ScrollBox, FMX.Memo, System.Rtti, FMX.Grid;


type
  TMainForm = class(TForm)
    ToolBar1: TToolBar;
    ActionList1: TActionList;
    HtmlEditor1: THtmlEditor;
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
    SpeedButton1: TSpeedButton;
    ImageList1: TImageList;
    SpeedButton2: TSpeedButton;
    SpeedButton3: TSpeedButton;
    SpeedButton4: TSpeedButton;
    SpeedButton5: TSpeedButton;
    SpeedButton6: TSpeedButton;
    SpeedButton7: TSpeedButton;
    SpeedButton8: TSpeedButton;
    SpeedButton9: TSpeedButton;
    SpeedButton10: TSpeedButton;
    SpeedButton11: TSpeedButton;
    SpeedButton12: TSpeedButton;
    SpeedButton13: TSpeedButton;
    ToolBar2: TToolBar;
    FontCombo: TComboBox;
    FontSizeCombo: TComboBox;
    ColorCombo: TComboColorBox;
    BGColorCombo: TComboColorBox;
    SpeedButton14: TSpeedButton;
    SpeedButton15: TSpeedButton;
    SpeedButton16: TSpeedButton;
    SpeedButton17: TSpeedButton;
    SpeedButton18: TSpeedButton;
    SpeedButton19: TSpeedButton;
    SpeedButton20: TSpeedButton;
    SpeedButton21: TSpeedButton;
    SpeedButton22: TSpeedButton;
    SpeedButton23: TSpeedButton;
    SpeedButton24: TSpeedButton;
    Edit1: TEdit;
    SpeedButton25: TSpeedButton;
    HtTableAddRow1: THtTableAddRow;
    HtTableDeleteRow1: THtTableDeleteRow;
    HtTableInsertCol1: THtTableInsertCol;
    HtTableDeleteCol1: THtTableDeleteCol;
    HtTableIncColspan1: THtTableIncColspan;
    HtTableDecColspan1: THtTableDecColspan;
    SpeedButton26: TSpeedButton;
    SpeedButton27: TSpeedButton;
    SpeedButton28: TSpeedButton;
    SpeedButton29: TSpeedButton;
    SpeedButton30: TSpeedButton;
    HtActionRedo1: THtActionRedo;
    SpeedButton31: TSpeedButton;
    PDFBtn: TSpeedButton;
    SpeedButton32: TSpeedButton;
    PrintPreviewBtn: TSpeedButton;
    procedure FontComboChange(Sender: TObject);
    procedure FontSizeComboChange(Sender: TObject);
    procedure HtmlEditor1CaretMoved(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure ColorComboChange(Sender: TObject);
    procedure BGColorComboChange(Sender: TObject);
    procedure SpeedButton24Click(Sender: TObject);
    procedure Edit1Change(Sender: TObject);
    procedure SpeedButton29Click(Sender: TObject);
    procedure PrintPreviewBtnClick(Sender: TObject);
  private
    { Private declarations }
  public
    FontNames: TStringList;
  end;

var
  MainForm: TMainForm;

implementation

{$R *.fmx}


procedure TMainForm.BGColorComboChange(Sender: TObject);
var Caret: TCaret;
begin
  HtmlEditor1.TextStyle.BGColor := BGColorCombo.Color;
end;

procedure TMainForm.ColorComboChange(Sender: TObject);
begin
  HtmlEditor1.TextStyle.Color := ColorCombo.Color;
end;

procedure TMainForm.Edit1Change(Sender: TObject);
begin
  if Assigned(HtmlEditor1.Doc) then
    HtmlEditor1.Doc.HighlightText := AnsiLowerCase(Edit1.Text);
  HtmlEditor1.Repaint;
end;

procedure TMainForm.FontComboChange(Sender: TObject);
begin
  HtmlEditor1.TextStyle.FontName:=FontCombo.Items[FontCombo.ItemIndex];
end;

procedure TMainForm.FontSizeComboChange(Sender: TObject);
begin
  HtmlEditor1.TextStyle.FontSize := round(StrtoInt(FontSizeCombo.Items[FontSizeCombo.ItemIndex])*96/72);
  HtmlEditor1.SetFocus;
end;

procedure TMainForm.FormCreate(Sender: TObject);
begin
  SpeedButton7.StaysPressed := true;
  SpeedButton8.StaysPressed := true;
  SpeedButton9.StaysPressed := true;
  SpeedButton10.StaysPressed := true;
  SpeedButton11.StaysPressed := true;
  SpeedButton12.StaysPressed := true;
  SpeedButton13.StaysPressed := true;
  SpeedButton14.StaysPressed := true;
  SpeedButton15.StaysPressed := true;
  SpeedButton32.StaysPressed := true;
  FontNames:=TStringList.Create;
  HtFMXDefaultCanvasClass.GetFonts(FontNames);
  FontNames.Sorted := true;
  FontCombo.BeginUpdate;
  FontCombo.Items.Assign(FontNames);
  FontCombo.EndUpdate;
  HtmlEditor1.Options := HtmlEditor1.Options + [eoClearPastedFormatting];
  ActiveControl := HtmlEditor1;
end;

procedure TMainForm.HtmlEditor1CaretMoved(Sender: TObject);
var n: integer;
begin
  FontCombo.OnChange := nil;
  FontSizeCombo.OnChange := nil;
  ColorCombo.OnChange := nil;
  BGColorCombo.OnChange := nil;
  try
    if (FontCombo.ItemIndex = -1) or not AnsiSameText(FontNames[FontCombo.ItemIndex], HtmlEditor1.TextStyle.FontName) then
     FontCombo.ItemIndex:=FontNames.IndexOf(HtmlEditor1.TextStyle.FontName);
    if (FontCombo.ItemIndex = -1) and (HtmlEditor1.Current <> nil) then
      FontCombo.ItemIndex := FontNames.IndexOf(HtmlEditor1.Current.Style.FontName);
    if ColorCombo.Color <> HtmlEditor1.TextStyle.Color then
      ColorCombo.Color := HtmlEditor1.TextStyle.Color;
    if BGColorCombo.Color <> HtmlEditor1.TextStyle.BGColor then
    BGColorCombo.Color := HtmlEditor1.TextStyle.BGColor;
    n := round(HtmlEditor1.TextStyle.FontSize * 72 / 96);
    if FontSizeCombo.ItemIndex <> FontSizeCombo.Items.IndexOf(inttostr(n)) then
      FontSizeCombo.ItemIndex := FontSizeCombo.Items.IndexOf(inttostr(n));
    if FontSizeCombo.ItemIndex = -1 then
      FontSizeCombo.ItemIndex := FontSizeCombo.Items.Add(inttostr(n));
  finally
    FontCombo.OnChange := FontComboChange;
    FontSizeCombo.OnChange := FontSizeComboChange;
    ColorCombo.OnChange := ColorComboChange;
    BGColorCombo.OnChange := BGColorComboChange;
  end;
end;

procedure TMainForm.PrintPreviewBtnClick(Sender: TObject);
begin
  {$IFDEF HRL}
  ShowHtPrintPreview(HtmlEditor1.Doc, HtmlEditor1.Styles.Text);
  {$ENDIF}
end;


procedure TMainForm.SpeedButton24Click(Sender: TObject);
var
  AF: TAddImageForm;
  URL, align: string;
  P: TElement;
  i: Integer;
  BS: TBytesStream;
begin
  if HtmlEditor1.Current = nil then
    exit;
  AF := TAddImageForm.Create(Self);
  try
    P := TElement(HtmlEditor1.Current.NearestBlockParent);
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
        if AF.EmbedBox.IsChecked then
        begin
          URL := AF.FileNameEdit.Text;
          BS := TBytesStream.Create;
          try
            BS.LoadFromFile(Url);
            HtmlEditor1.AddImageAtCursor(BS.Bytes);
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
      end
      else
      begin
        URL := AF.URLEdit.Text;
        if not AnsiStartsWith(AnsiLowerCase(URL), 'http://') then
          URL := 'http://' + URL;
      end;
      if AF.AlignLeft.IsChecked then
        align := 'left'
      else if AF.AlignRight.IsChecked then
        align := 'right';
    end;
    if AF.AlignBackground.IsChecked then
    begin
      P := TElement(HtmlEditor1.Current.NearestBlockParent);
      for i := 0 to AF.ElementCombo.ItemIndex - 1 do
        P := P.Parent;

      P.AddCSS('background-image: url(''' + URL + ''');', true);

      HtmlEditor1.Refresh;
    end
    else
      HtmlEditor1.AddImageAtCursor(URL, round(AF.WidthEdit.Value), round(AF.HeightEdit.Value), align);
  finally
    AF.Free;
  end;
end;

procedure TMainForm.SpeedButton29Click(Sender: TObject);
var VA: array of string;
begin
  SetLength(VA, 2);
  VA[0] := '3';
  VA[1] := '3';
  if InputQuery('Add Table', ['Columns', 'Rows'], VA)  then
  begin
      HtmlEditor1.NewTableCols := StrtoInt(VA[0]);
      HtmlEditor1.NewTableRows := StrtoInt(VA[1]);
      HtmlEditor1.AddTableAttributes := 'border=1 cellspacing=0 cellpadding=2 style="border-collapse: collapse; resize: horizontal"';
      HtmlEditor1.TableDrawMode := true;
      HtmlEditor1.Cursor := crCross;
  end;

end;


end.
