unit FormHtmlEditor;

{$I htmlinc.inc}

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, htmlcomp, htmledit, Vcl.ComCtrls, Vcl.ExtCtrls, hteditactions, Vcl.StdActns, System.Actions, Vcl.ActnList,
  Vcl.Menus, System.ImageList, Vcl.ImgList, Vcl.StdCtrls, Vcl.ToolWin, cxImageList, cxGraphics, System.StrUtils, HTMLUn2, HtmlView,
  System.Net.URLClient, System.Net.HttpClient, System.Net.HttpClientComponent,
  System.RegularExpressions, Vcl.Imaging.pngimage, Vcl.Imaging.GIFImg, Vcl.Imaging.jpeg, Data.DB, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, Vcl.Grids, Vcl.DBGrids, htutils, ShellApi, //clipbrd, //System.StrUtils,
 {$IFDEF HRL}HtPreviewFrame, {$ENDIF}
  htmlcss, htmldraw, httables, htmlgraph, htinet,
  htmlpars, htsyntax, htcanvasgdip, htcanvas, htcanvasgdi,
  {$IFDEF ADDICT}
  htAddict, ad3ThesaurusBase, ad3Thesaurus, ad3SpellBase, ad4Live,
  {$ENDIF}
  htrtf, htclasses, htmlani, htsvg, htDefScriptAdapter, htxml, hthints,
  htfontawesome, cxControls, cxLookAndFeels, cxLookAndFeelPainters, dxSkinsCore, dxPDFCore, dxPDFBase, dxPDFText, dxPDFRecognizedObject,
  dxPDFDocument, dxBarBuiltInMenu, dxCustomPreview, dxPDFDocumentViewer, dxPDFViewer, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPSdxPDFViewerLnk, dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPrnDlg, cxClasses, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxSchedulerLnk, CommCtrl, System.UITypes,
  dxX509Certificate, dxPDFForm, dxPDFFormData, dxPrintUtils, HtmlGlobals,
  Vcl.Edge, Winapi.WebView2, Winapi.ActiveX, System.IOUtils;

{$UnDef UseOldPreviewForm}
{$UnDef NoFlatScrollbars}

type
  TfrmHtmlEditor = class(TForm)
    ImageList1: TImageList;
    mnuHeader: TPopupMenu;
    NormalItem: TMenuItem;
    Header1Item: TMenuItem;
    Header2Item: TMenuItem;
    Header3Item: TMenuItem;
    Header4Item: TMenuItem;
    Header5Item: TMenuItem;
    ImageMenu: TPopupMenu;
    AlignImageLeft: TMenuItem;
    AlignImageRight: TMenuItem;
    AlignImageInline: TMenuItem;
    N1: TMenuItem;
    ImageDeleteItem: TMenuItem;
    TemplateItem: TMenuItem;
    TagMenu: TPopupMenu;
    dl1: TMenuItem;
    BLOCKQUOTECITE1: TMenuItem;
    HR1: TMenuItem;
    PRE1: TMenuItem;
    Pagebreak1: TMenuItem;
    Portrait1: TMenuItem;
    Landscape1: TMenuItem;
    Default1: TMenuItem;
    SyntaxMenu: TPopupMenu;
    Markdown1: TMenuItem;
    Pascal1: TMenuItem;
    HTML1: TMenuItem;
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
    HtFileSaveAs1: THtFileSaveAs;
    HtActionPasteImage1: THtActionPasteImage;
    HtActionAddUrl1: THtActionAddUrl;
    HtActionSetHeader1: THtActionSetHeader;
    HtActionNew1: THtActionNew;
    HtActionUndo1: THtActionUndo;
    HtTableAddRow1: THtTableAddRow;
    HtTableDeleteRow1: THtTableDeleteRow;
    HtTableInsertCol1: THtTableInsertCol;
    HtTableDeleteCol1: THtTableDeleteCol;
    HtFileOpen1: THtFileOpen;
    HtActionAddChar1: THtActionAddChar;
    HtActionCut1: THtActionCut;
    HtFileSave1: THtFileSave;
    HtActionAlignFull1: THtActionAlignFull;
    HtTableIncColspan1: THtTableIncColspan;
    HtTableDecColspan1: THtTableDecColspan;
    HtActionRedo1: THtActionRedo;
    pnlNavigator: TPanel;
    TrackBar1: TTrackBar;
    HtTagNavigator1: THtTagNavigator;
    pnlViewAndEdit: TPanel;
    ToolBar1: TToolBar;
    btNew: TToolButton;
    btOpen: TToolButton;
    btSave: TToolButton;
    ToolButton3: TToolButton;
    btCopy: TToolButton;
    btPaste: TToolButton;
    btCut: TToolButton;
    btPasteImage: TToolButton;
    btUndo: TToolButton;
    btRedo: TToolButton;
    ToolButton5: TToolButton;
    btBold: TToolButton;
    btItalic: TToolButton;
    btUnderline: TToolButton;
    btStrike: TToolButton;
    ToolButton7: TToolButton;
    btSubScript: TToolButton;
    btSuperScript: TToolButton;
    ToolButton2: TToolButton;
    btAlignCenter: TToolButton;
    btAlignLeft: TToolButton;
    btAlignRight: TToolButton;
    ToolButton6: TToolButton;
    btListUL: TToolButton;
    btListOL: TToolButton;
    btDecreaseIdent: TToolButton;
    btIncreaseIdent: TToolButton;
    ToolButton8: TToolButton;
    btLink: TToolButton;
    btAddImage: TToolButton;
    ToolButton11: TToolButton;
    btAddTableCombo: THtAddTableCombo;
    btTableAddRow: TToolButton;
    btTableDeleteRow: TToolButton;
    btTableInsertCol: TToolButton;
    btTableDeleteCol: TToolButton;
    btTableIncColspan: TToolButton;
    btTableDecColspan: TToolButton;
    btAddChar: TToolButton;
    ToolButton20: TToolButton;
    btTableBorderCombo: THtTableBorderCombo;
    edSearch: TButtonedEdit;
    ToolBar2: TToolBar;
    FontCombo: THtFontCombo;
    HtFontSizeCombo1: THtFontSizeCombo;
    ToolButton9: TToolButton;
    btHeader: TToolButton;
    HtTextColorCombo1: THtTextColorCombo;
    btBgColorCombo: THtBgColorCombo;
    btBorderCombo: THtBorderCombo;
    btNewTag: TToolButton;
    ToolButton10: TToolButton;
    editorHTML: THtmlEditor;
    cxImageList1: TcxImageList;
    HtActionVerticalAlignTop: THtActionVerticalAlignTop;
    HtActionVerticalAlignBottom: THtActionVerticalAlignBottom;
    HtActionVerticalAlignMiddle: THtActionVerticalAlignMiddle;
    btActionVerticalAlignTop: TToolButton;
    btActionVerticalAlignMiddle: TToolButton;
    btActionVerticalAlignBottom: TToolButton;
    btSaveAs: TToolButton;
    ToolButton4: TToolButton;
    btSaveAsPDF: TToolButton;
    brPrintPreview: TToolButton;
    dlgSaveAsPDF: TSaveDialog;
    btHTMLedit: TToolButton;
    NetHTTPRequest1: TNetHTTPRequest;
    NetHTTPClient1: TNetHTTPClient;
    HtmlViewer1: THtmlViewer;
    pcEditor: TPageControl;
    tabHTMLEdit: TTabSheet;
    tabHTMLPreview: TTabSheet;
    pnlAttributes: TPanel;
    memAttr: TFDMemTable;
    memAttrAtribut: TStringField;
    memAttrVrednost: TStringField;
    DBGrid1: TDBGrid;
    dsMemAttr: TDataSource;
    memAttrTag: TStringField;
    btSaveAsPDFstream: TToolButton;
    btPDFprint: TToolButton;
    tabPDFPreview: TTabSheet;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxPDFViewerReportLink;
    btPrintPDF: TToolButton;
    pnlToolbar: TPanel;
    lblScale: TLabel;
    btKonverzija: TToolButton;
    HTMLViewerToolbar: TToolBar;
    btPreviewSaveAsPDF: TToolButton;
    ToolButton1: TToolButton;
    btPreviewPrint: TToolButton;
    htActionPrilepiNeoblikovano: TAction;
    ToolButton12: TToolButton;
    mnuPaste: TPopupMenu;
    mnuiPrilepineoblikovanobesedilo: TMenuItem;
    mnuiPrilepioblikovanobesedilo: TMenuItem;
    pnlMask: TPanel;
    procedure TrackBar1Change(Sender: TObject);
    procedure dl1Click(Sender: TObject);
    procedure ListStyleComboChange(Sender: TObject);
    procedure edSearchChange(Sender: TObject);
    procedure btSaveAsPDFClick(Sender: TObject);
    procedure brPrintPreviewClick(Sender: TObject);
    procedure btHTMLeditClick(Sender: TObject);
    procedure HtmlViewer1ImageRequest(Sender: TObject; const SRC: ThtString ; var Stream: TStream);
    procedure editorHTMLChange(Sender: TObject);
    procedure HtFileOpen1Accept(Sender: TObject);
    procedure pcEditorChange(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure editorHTMLClick(Sender: TObject);
    procedure memAttrAfterPost(DataSet: TDataSet);
    procedure btAddImageClick(Sender: TObject);
    procedure AlignImageLeftClick(Sender: TObject);
    procedure AlignImageRightClick(Sender: TObject);
    procedure AlignImageInlineClick(Sender: TObject);
    procedure ImageDeleteItemClick(Sender: TObject);
    procedure editorHTMLCaretMoved(Sender: TObject);
    procedure ImageMenuPopup(Sender: TObject);
    procedure editorHTMLMouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure btSaveAsPDFstreamClick(Sender: TObject);
    procedure btPrintPDFClick(Sender: TObject);
    procedure btKonverzijaClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure editorHTMLExit(Sender: TObject);
    procedure htActionPrilepiNeoblikovanoExecute(Sender: TObject);
    procedure HtActionPaste1Execute(Sender: TObject);
    procedure editorHTMLKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure tabPDFPreviewHide(Sender: TObject);
    procedure FormHide(Sender: TObject);
  private
    { Private declarations }
    var lastSelectedTagIndex: Integer;
    var startClick: Boolean;
    var selectedElement: TElement;
    var ImageElement: TElement;
    procedure DetectImage(const InputFileName: string; var BM: TBitmap);
    var FdxPDFViewer1: TdxPDFViewer;
    FLastFilePath: string;
    FUseEdgeBrowser: Boolean;
    FEdgeHtmlPreview: TEdgeBrowser;
    FEdgePdfPreview: TEdgeBrowser;
    FPendingHtml: string;
    FPendingPdfPath: string;
    FTempPdfPreviewFile: string;
    FEdgeNavDone: Boolean;
    FEdgeNavSuccess: Boolean;
    FEdgePdfDone: Boolean;
    FEdgePdfSuccess: Boolean;
    function GetPDFViewer: TdxPDFViewer;
    procedure ExportHtmlViewerToPdf(const AFileName: string; AStream: TStream);
    function GetEdgeUserDataFolder: string;
    function GetEdgeHtmlPreview: TEdgeBrowser;
    function GetEdgePdfPreview: TEdgeBrowser;
    procedure ClearEdgePdfPreview;
    procedure SetUseEdgeBrowser(const Value: Boolean);
    function WaitForEdgeWebView(AEdge: TEdgeBrowser; ATimeoutMs: Cardinal = 10000): Boolean;
    function ExportHtmlWithEdgeToPdfFile(const AHtml, AFileName: string): Boolean;
    procedure EdgeHtmlCreateWebViewCompleted(Sender: TCustomEdgeBrowser; AResult: HResult);
    procedure EdgeHtmlNavigationCompleted(Sender: TCustomEdgeBrowser; IsSuccess: Boolean; WebErrorStatus: TOleEnum);
    procedure EdgeHtmlPrintToPDFCompleted(Sender: TCustomEdgeBrowser; AResult: HResult; IsSuccessful: Boolean);
    procedure EdgePdfCreateWebViewCompleted(Sender: TCustomEdgeBrowser; AResult: HResult);
  public
    { Public declarations }
    destructor Destroy; override;
    procedure SavePDFToFile(); overload;
    procedure SavePDFToFile(f: string; pAskToView: Boolean); overload;
    procedure SavePDFToFile(f: string; pHtml: WideString); overload;
    procedure SavePDFToFile(f: string; pHtml: WideString; pAskToView: Boolean); overload;
    function SavePDFToStream(): TStream;
    procedure LoadAndPrintPDF(filePath: string); overload;
    procedure LoadAndPrintPDF(strm: TMemoryStream); overload;
    procedure ResetHtmlEditor;
    procedure HideAllTabs();
    procedure ShowAllTabs();
    procedure ClearPDFViewer;
    procedure LoadHtmlPreview(const AHtml: string);
    procedure ClearHtmlPreview;
    procedure LoadPdfFromStream(AStream: TStream);
    procedure ClearPdfPreview;
    property dxPDFViewer1: TdxPDFViewer read GetPDFViewer;
    property LastFilePath: string read FLastFilePath write FLastFilePath;
    property UseEdgeBrowser_prm: Boolean read FUseEdgeBrowser write SetUseEdgeBrowser;
  end;

var
  frmHtmlEditor: TfrmHtmlEditor;

implementation

{$R *.dfm}
//{$NODEFINE NoMetafile}

uses SynPdf, Html2Pdf, FormHtmlEditorHtmlEdit, FormAddImage;

procedure TfrmHtmlEditor.dl1Click(Sender: TObject);
begin
  editorHTML.AddHTMLAtCursor(TMenuItem(Sender).Hint);
end;

procedure TfrmHtmlEditor.editorHTMLCaretMoved(Sender: TObject);
var
  EP: TElement;
begin
  if editorHTML.Current <> nil then
  begin
    EP := TElement(editorHTML.Current.NearestBlockParent);
    if Assigned(EP) then
    begin
      if EP.Tag = 'h1' then
        btHeader.Caption := 'Header 1'
      else if EP.Tag = 'h2' then
        btHeader.Caption := 'Header 2'
      else if EP.Tag = 'h3' then
        btHeader.Caption := 'Header 3'
      else if EP.Tag = 'h4' then
        btHeader.Caption := 'Header 4'
      else if EP.Tag = 'h5' then
        btHeader.Caption := 'Header 5'
      else
        btHeader.Caption := 'Normal';
    end;
  end;
end;

procedure TfrmHtmlEditor.editorHTMLChange(Sender: TObject);
begin
// Izklopil, ker je osveževal na vsaki pritisk tipke - ZL 14.4.2023
//  HtmlViewer1.LoadFromString(editorHTML.Doc.InnerHTML);
end;

procedure TfrmHtmlEditor.editorHTMLClick(Sender: TObject);
begin
  startClick := True;
end;

procedure TfrmHtmlEditor.editorHTMLExit(Sender: TObject);
begin
  if Assigned(editorHTML.Doc) then
    LoadHtmlPreview(editorHTML.Doc.InnerHTML);
end;

procedure TfrmHtmlEditor.editorHTMLKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
var lPoint: TPoint;
begin
  case Key of
    ord('V'):
    begin
        if ssCtrl in Shift then
        begin
          //Abandon the paste
          Key := 0;
          // Prikažemo popup za Paste
          lPoint := editorHTML.ClientToScreen(Point(0,0));
          mnuPaste.Popup(lPoint.X + Trunc(editorHTML.Caret.X),
                         lPoint.Y + Trunc(editorHTML.Caret.Y));
        end;
    end;
  end;
end;

procedure TfrmHtmlEditor.editorHTMLMouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  P: TElement;
  SP: TPoint;
  {$IFDEF ADDICT}
  s: string;
  {$ENDIF}
begin
  if Button = mbRight then
  begin
    P := editorHTML.Doc.GetElementAt(X, Y);
    SP := editorHTML.ClientToScreen(Point(X, Y));
    if Assigned(P) and (P.Tag = 'img') then
    begin
      ImageElement := P;
      if P.Style.Float = fLeft then
        AlignImageLeft.Checked := true
      else if P.Style.Float = fRight then
        AlignImageRight.Checked := true
      else
        AlignImageInline.Checked := true;
      ImageMenu.Popup(SP.X, SP.Y);
    end else
    begin
      {$IFDEF ADDICT}
      if Assigned(P) and P.HasParentTag('_template') then
        exit;
      s := editorHTML.WordAt(X, Y, SpellElement, SpellChar);
      if s <> '' then
        AddictSpell1.ShowPopupMenu(editorHTML, [spDialog, spAutoCorrect, spReplace, spIgnore, spAdd],
          SP.X, SP.Y, s);
      {$ENDIF}
    end;
  end;
end;

procedure TfrmHtmlEditor.edSearchChange(Sender: TObject);
begin
  if Assigned(editorHTML.Doc) then
    editorHTML.Doc.HighlightText := AnsiLowerCase(edSearch.Text);
  editorHTML.Paint;
end;

procedure TfrmHtmlEditor.FormCreate(Sender: TObject);
begin
  lastSelectedTagIndex := -1;
  editorHTML.PreserveStyleOnNewBlock := true;
  editorHTML.Templates.RegisterVariable(THtXMLNode.Create('<p>&nbsp;</p>'));
  editorHTML.Refresh;
  editorHTML.Options := editorHTML.Options + [eoEmbedDroppedImages, eoEmbedPastedImages];
  editorHTML.TextStyle.FontName := 'Calibri';
end;

procedure TfrmHtmlEditor.FormHide(Sender: TObject);
begin
  ClearPDFViewer;
end;

procedure TfrmHtmlEditor.FormShow(Sender: TObject);
begin
  if (editorHTML.CanFocus)
    then editorHTML.SetFocus;
end;

procedure TfrmHtmlEditor.HtActionPaste1Execute(Sender: TObject);
begin
  editorHTML.Options := editorHTML.Options - [eoClearPastedFormatting];
  editorHTML.PastefromClipboard;
end;

procedure TfrmHtmlEditor.htActionPrilepiNeoblikovanoExecute(Sender: TObject);
begin
  editorHTML.Options := editorHTML.Options + [eoClearPastedFormatting];
  editorHTML.PastefromClipboard;
  editorHTML.Options := editorHTML.Options - [eoClearPastedFormatting];
end;

procedure TfrmHtmlEditor.HtFileOpen1Accept(Sender: TObject);
var f, d: string;
begin
  f := '';
  d := '';
  f := HtFileOpen1.Dialog.FileName;
  if f <> ''  then
  begin
    d := ExtractFilePath(f);
  end;
  FLastFilePath := d;
end;

procedure TfrmHtmlEditor.HtmlViewer1ImageRequest(Sender: TObject; const SRC: ThtString ; var Stream: TStream);
const
  HTTP_OK = 200;
var
  wStrm : TMemoryStream;
  f: string;
  btmp: TBitmap;
  lResp : IHTTPResponse;
  loadDummyPixel: Boolean;
  JpegImg: TJpegImage;
begin
  loadDummyPixel := False;
  // Nalaganje slik iz weba
  if SRC.StartsWith('HTTP://', True) or SRC.StartsWith('HTTPS://', True) then
  begin
    wStrm := TMemoryStream.create;
    try
      lResp := NetHTTPRequest1.Get(SRC, wStrm);
      // Sliko vrnemo samo, èe je response iz serverja OK
      if lResp.StatusCode = HTTP_OK
        then Stream := wStrm
      else
      begin
        wStrm.free;
        Stream := nil;
        loadDummyPixel := True;
      end;
    except
      wStrm.free;
      Stream := nil;
      loadDummyPixel := True;
    end;
  end else
  begin
    // Pripravimo pot do slike
    // Absolutni sklic na sliko
    if (SRC <> '') and (TRegEx.IsMatch(SRC, '([a-zA-Z]:\\)')) then f := SRC
    else if (SRC.StartsWith('file://', True)) then
    begin
      f := Trim(RightStr(SRC, Length(SRC) - Length('file://')));
      if (Length(f) > 2) and (f[1] = '/') and (f[3] = ':') then
        Delete(f, 1, 1);
    end
    // Relativni sklic na sliko
    else if (SRC <> '') and (FLastFilePath <> '') then
    begin
      if StartsText('\', SRC) or StartsText('/', SRC)
        then f := Trim(FLastFilePath) + Trim(RightStr(SRC, Length(SRC) - 1))
        else f := Trim(FLastFilePath) + Trim(SRC);
    end;

    if f <> '' then
    begin
      wStrm := TMemoryStream.create;
      btmp := TBitmap.Create;
      try
        try
          DetectImage(f, btmp);
          btmp.SaveToStream(wStrm);
          Stream := wStrm;
        except
          FreeAndNil(wStrm);
          Stream := nil;
        end;
      finally
        FreeAndNil(btmp);
      end;
    end;

  end;

  // SynPDF ima neko napako: Èe nima dostopa do slike potem ne izpiše prve strani (tam kjer je slika)
  // Iz tega razloga kreiram eno dummy en piksel veliko belo sliko
  // ZL 06.01.2025
  if loadDummyPixel then
  begin
    btmp := TBitmap.Create;
    try
      btmp.Width := 1;
      btmp.Height := 1;
      btmp.PixelFormat := pf24bit;

      btmp.Canvas.Pixels[0, 0] := RGB(255,255,255);
      wStrm := TMemoryStream.create;
      JpegImg := TJpegImage.Create;
      try
        JpegImg.Assign(btmp);
        JpegImg.SaveToStream(wStrm);
        Stream := wStrm;
      finally
        JpegImg.Free;
      end;
    finally
      btmp.Free;
    end;
  end;

end;

procedure TfrmHtmlEditor.ImageDeleteItemClick(Sender: TObject);
begin
  if not Assigned(ImageElement) then Exit;
  if MessageDlg('Delete image?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
  begin
    editorHTML.DeleteElement(ImageElement, true);
    ImageElement := nil;
  end;
end;

procedure TfrmHtmlEditor.ImageMenuPopup(Sender: TObject);
begin
  editorHTML.Templates.CreateMenu(TemplateItem);
end;

procedure TfrmHtmlEditor.DetectImage(const InputFileName: string; var BM: TBitmap);
var
  FS: TFileStream;
  FirstBytes: AnsiString;
  Graphic: TGraphic;
begin
  Graphic := nil;
  FS := TFileStream.Create(InputFileName, fmOpenRead);
  try
    SetLength(FirstBytes, 8);
    FS.Read(FirstBytes[1], 8);
    if Copy(FirstBytes, 1, 2) = 'BM' then
    begin
      Graphic := TBitmap.Create;
    end else
    if FirstBytes = #137'PNG'#13#10#26#10 then
    begin
      Graphic := TPngImage.Create;
    end else
    if Copy(FirstBytes, 1, 3) =  'GIF' then
    begin
      Graphic := TGIFImage.Create;
    end else
    if Copy(FirstBytes, 1, 2) = #$FF#$D8 then
    begin
      Graphic := TJPEGImage.Create;
    end;
    if Assigned(Graphic) then
    begin
      try
        FS.Seek(0, soFromBeginning);
        Graphic.LoadFromStream(FS);
        BM.Assign(Graphic);
      except
      end;
      Graphic.Free;
    end;
  finally
    FS.Free;
  end;
end;

procedure TfrmHtmlEditor.ListStyleComboChange(Sender: TObject);
//var elm: TElement;
begin
//  elm := TElement(editorHTML.Current.Upto('ol'));
//  if Assigned(elm) then
//    elm.AddCSS('list-style-type: '+ReplaceStr(ListStyleCombo.Items[ListStyleCombo.ItemIndex], ' ', '-'));
//  editorHTML.Refresh;
end;

procedure TfrmHtmlEditor.memAttrAfterPost(DataSet: TDataSet);
var i: Integer;
begin
  if selectedElement <> nil then
  begin
//    selectedElement.Attributes.Clear;
    editorHTML.Doc.NodebyNameIndex(selectedElement.Tag, selectedElement.TagIndex);
//    editorHTML.Doc.
    editorHTML.Current.Attributes.Clear;
    memAttr.First;
    while not memAttr.Eof do
    begin
//      selectedElement.Attributes.Add(memAttr.FieldByName('Atribut').AsString, memAttr.FieldByName('Vrednost').AsString);
      editorHTML.Current.Attributes.Add(memAttr.FieldByName('Atribut').AsString, memAttr.FieldByName('Vrednost').AsString);
      memAttr.Next;
    end;
    memAttr.First;
//    editorHTML.Current.Attributes.Clear;
//    editorHTML.Current.Attributes := selectedElement.Attributes;
  end;
end;

procedure TfrmHtmlEditor.pcEditorChange(Sender: TObject);
begin
  if (pcEditor.ActivePage = tabHTMLPreview) and Assigned(editorHTML.Doc) then
    LoadHtmlPreview(editorHTML.Doc.InnerHTML);
end;

procedure TfrmHtmlEditor.AlignImageInlineClick(Sender: TObject);
begin
  if not Assigned(ImageElement) then Exit;
  ImageElement.AddCSS('float: none;', true);
  editorHTML.Refresh;
end;

procedure TfrmHtmlEditor.AlignImageLeftClick(Sender: TObject);
begin
  if not Assigned(ImageElement) then Exit;
  ImageElement.AddCSS('float: left;', true);
  editorHTML.Refresh;
end;

procedure TfrmHtmlEditor.AlignImageRightClick(Sender: TObject);
begin
  if not Assigned(ImageElement) then Exit;
  ImageElement.AddCSS('float: right;', true);
  editorHTML.Refresh;
end;

procedure TfrmHtmlEditor.brPrintPreviewClick(Sender: TObject);
var
  LEdge: TEdgeBrowser;
  LStartTick: UInt64;
begin
  if FUseEdgeBrowser then
  begin
    LEdge := GetEdgeHtmlPreview;
    if not WaitForEdgeWebView(LEdge) then
      Exit;
    if Assigned(editorHTML.Doc) then
    begin
      FEdgeNavDone := False;
      FEdgeNavSuccess := False;
      LEdge.NavigateToString(editorHTML.Doc.InnerHTML);
      LStartTick := GetTickCount64;
      while (not FEdgeNavDone) and (GetTickCount64 - LStartTick < 15000) do
      begin
        if Application.Terminated or (csDestroying in ComponentState) then
          Exit;
        Application.ProcessMessages;
        Sleep(10);
      end;
    end;
    LEdge.ShowPrintUI(TEdgeBrowser.TPrintUIDialogKind(COREWEBVIEW2_PRINT_DIALOG_KIND_BROWSER));
    Exit;
  end;
{$IFDEF HRL}
  ShowHtPrintPreview(editorHTML.Doc, editorHTML.Styles.Text);
{$ENDIF}
end;

procedure TfrmHtmlEditor.btAddImageClick(Sender: TObject);
var
  AF: TfrmAddImage;
  URL, align: string;
  P: TElement;
  i: Integer;
  BS: TBytesStream;
begin
  if editorHTML.Current = nil then
    exit;
  URL := '';
  align := '';
  AF := TfrmAddImage.Create(Self);
  try
    P := TElement(editorHTML.Current.NearestBlockParent);
    while Assigned(P) and (P.Tag <> 'html') do
    begin
      AF.ElementCombo.Items.Add(P.Tag);
      P := P.Parent;
    end;
    AF.ElementCombo.ItemIndex := 0;
    if AF.ShowModal <> mrOk then
      Exit;

    if AF.FileNameEdit.Text <> '' then
    begin
      if AF.EmbedBox.Checked then
      begin
        URL := AF.FileNameEdit.Text;
        BS := TBytesStream.Create;
        try
          BS.LoadFromFile(Url);
          editorHTML.AddImageAtCursor(BS.Bytes);
        finally
          BS.Free
        end;
        Exit;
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
      if not AnsiStartsWith(AnsiLowerCase(URL), 'http://') and not AnsiStartsWith(AnsiLowerCase(URL), 'https://') then
        URL := 'http://' + URL;
    end;
    if AF.AlignLeft.Checked then
      align := 'left'
    else if AF.AlignRight.Checked then
      align := 'right';
    if AF.AlignBackground.Checked then
    begin
      P := TElement(editorHTML.Current.NearestBlockParent);
      for i := 0 to AF.ElementCombo.ItemIndex - 1 do
        P := P.Parent;

      P.AddCSS('background-image: url(''' + URL + ''');', true);

      editorHTML.Refresh;
    end
    else
      editorHTML.AddImageAtCursor(URL, AF.WidthEdit.Value, AF.HeightEdit.Value, align);
  finally
    AF.Free;
  end;
end;

procedure TfrmHtmlEditor.btHTMLeditClick(Sender: TObject);
begin
  if not Assigned(frmHtmlEdit) then frmHtmlEdit := TfrmHtmlEdit.Create(Self);
  frmHtmlEdit.htmlText := editorHTML.Doc.InnerHTML;
  frmHtmlEdit.ShowModal;
  if frmHtmlEdit.ModalResult = mrOk then editorHTML.Doc.InnerHTML := frmHtmlEdit.htmlText;
  if editorHTML.CanFocus then editorHTML.SetFocus;
end;

procedure TfrmHtmlEditor.btKonverzijaClick(Sender: TObject);
begin
  // Koda za konverzijo
end;

procedure TfrmHtmlEditor.btPrintPDFClick(Sender: TObject);
begin
  if FUseEdgeBrowser then
  begin
    if (FEdgePdfPreview <> nil) and FEdgePdfPreview.WebViewCreated then
      FEdgePdfPreview.ShowPrintUI(TEdgeBrowser.TPrintUIDialogKind(COREWEBVIEW2_PRINT_DIALOG_KIND_BROWSER))
    else
      brPrintPreviewClick(Sender);
    Exit;
  end;
  dxComponentPrinter1Link1.Print(False);
end;

procedure TfrmHtmlEditor.btSaveAsPDFClick(Sender: TObject);
begin
  SavePDFToFile('', True);
end;

procedure TfrmHtmlEditor.btSaveAsPDFstreamClick(Sender: TObject);
var
  strm: TStream;
  LEdge: TEdgeBrowser;
begin
  if FUseEdgeBrowser then
  begin
    if not Assigned(editorHTML.Doc) then
      Exit;
    if (FTempPdfPreviewFile <> '') and TFile.Exists(FTempPdfPreviewFile) then
      TFile.Delete(FTempPdfPreviewFile);
    FTempPdfPreviewFile := TPath.Combine(TPath.GetTempPath,
      'htmledit_preview_' + FormatDateTime('yyyymmddhhnnsszzz', Now) + '.pdf');
    if not ExportHtmlWithEdgeToPdfFile(editorHTML.Doc.InnerHTML, FTempPdfPreviewFile) then
      Exit;
    LEdge := GetEdgePdfPreview;
    FPendingPdfPath := 'file:///' + ReplaceStr(FTempPdfPreviewFile, '\', '/');
    if LEdge.WebViewCreated then
      LEdge.Navigate(FPendingPdfPath);
    if tabPDFPreview.TabVisible = False then
      tabPDFPreview.TabVisible := True;
    tabPDFPreview.Show;
    Exit;
  end;

  strm := nil;
  try
    // Dobimo PDF v memory stream
    strm := SavePDFToStream;
    // Z njim delamo dalje kar paè želimo
    //.
    //..
    //...

    // Pokažemo predogled PDFja
    dxPDFViewer1.LoadFromStream(strm);
    if tabPDFPreview.tabVisible = False then tabPDFPreview.tabVisible := True;
    tabPDFPreview.Show;
  finally
    strm.Free;
  end;
end;

procedure TfrmHtmlEditor.SavePDFToFile();
begin
  SavePDFToFile('', False);
end;


procedure TfrmHtmlEditor.ExportHtmlViewerToPdf(const AFileName: string; AStream: TStream);
var
  LPdf: THtml2Pdf;
begin
  LPdf := THtml2Pdf.Create;
  try
    LPdf.Viewer := HtmlViewer1;
    LPdf.MarginTop := 1.0;
    LPdf.MarginBottom := 1.0;
    LPdf.MarginLeft := 1.0;
    LPdf.MarginRight := 1.0;
    LPdf.ScaleToFit := False;
    LPdf.Orientation := TPrinterOrientation(0);
    LPdf.DefaultPaperSize := TPDFPaperSize(0);
    LPdf.DrawPageNumber := True;
    LPdf.DrawPageNumberText := '%d/%d';
    LPdf.Execute;
    if AStream <> nil then
      LPdf.SaveToStream(AStream)
    else
      LPdf.SaveToFile(AFileName);
  finally
    LPdf.Free;
  end;
end;

procedure TfrmHtmlEditor.SavePDFToFile(f: string; pAskToView: Boolean);
var
  fn: TFileName;
  s: string;
begin
  fn := '';
  if (f = '') then
  begin
    if dlgSaveAsPDF.Execute then
    begin
      fn := dlgSaveAsPDF.FileName;
    end;
  end else fn := f;
  if (fn <> '') then
  begin
    s := fn;
    if s.EndsWith('.pdf', True) = False then fn := fn + '.pdf';
    if (not FUseEdgeBrowser) or
       (not Assigned(editorHTML.Doc)) or
       (not ExportHtmlWithEdgeToPdfFile(editorHTML.Doc.InnerHTML, fn)) then
    begin
      HtmlViewer1.LoadFromString(editorHTML.Doc.InnerHTML);
      ExportHtmlViewerToPdf(fn, nil);
    end;
    if pAskToView then
      if MessageDlg('Ali želite odpreti kreirani PDF?', mtInformation, [mbYes, mbNo], 0) = mrYes
        then ShellExecute(Handle, 'open', pointer(FN), nil, nil, SW_SHOWNORMAL)
  end;
end;

procedure TfrmHtmlEditor.SavePDFToFile(f: string; pHtml: WideString);
begin
  SavePDFToFile(f, pHtml, False);
end;

procedure TfrmHtmlEditor.SavePDFToFile(f: string; pHtml: WideString; pAskToView: Boolean);
var
  fn: TFileName;
  pHtmlBackup: WideString;
  s: string;
begin
  fn := '';
  if (f = '') then
  begin
    if dlgSaveAsPDF.Execute then
    begin
      fn := dlgSaveAsPDF.FileName;
    end;
  end else fn := f;
  if (fn <> '') then
  begin
    s := fn;
    if s.EndsWith('.pdf', True) = False then fn := fn + '.pdf';
    if (not FUseEdgeBrowser) or (not ExportHtmlWithEdgeToPdfFile(pHtml, fn)) then
    begin
      pHtmlBackup := '';
      if Assigned(editorHTML.Doc) then
        pHtmlBackup := editorHTML.Doc.InnerHTML;
      HtmlViewer1.LoadFromString(pHtml);
      try
        ExportHtmlViewerToPdf(fn, nil);
      finally
        if pHtmlBackup <> '' then
          HtmlViewer1.LoadFromString(pHtmlBackup);
      end;
    end;
    if pAskToView then
      if MessageDlg('Ali želite odpreti kreirani PDF?', mtInformation, [mbYes, mbNo], 0) = mrYes
        then ShellExecute(Handle, 'open', pointer(FN), nil, nil, SW_SHOWNORMAL)
  end;
end;


function TfrmHtmlEditor.SavePDFToStream(): TStream;
var
  strm: TMemoryStream;
  LTempFile: string;
begin
  if FUseEdgeBrowser then
  begin
    LTempFile := TPath.Combine(TPath.GetTempPath,
      'htmledit_stream_' + FormatDateTime('yyyymmddhhnnsszzz', Now) + '.pdf');
    strm := TMemoryStream.Create;
    try
      if not Assigned(editorHTML.Doc) or
         (not ExportHtmlWithEdgeToPdfFile(editorHTML.Doc.InnerHTML, LTempFile)) then
        raise Exception.Create('Napaka pri kreiranju PDF dokumenta z Edge WebView2.');
      strm.LoadFromFile(LTempFile);
      strm.Position := 0;
      Result := strm;
    except
      strm.Free;
      raise;
    end;
    if TFile.Exists(LTempFile) then
      TFile.Delete(LTempFile);
    Exit;
  end;

  HtmlViewer1.LoadFromString(editorHTML.Doc.InnerHTML);
  strm := TMemoryStream.Create;
  try
    ExportHtmlViewerToPdf('', strm);
    Result := strm;
  except
    strm.Free;
    raise;
  end;
end;

procedure TfrmHtmlEditor.LoadAndPrintPDF(filePath: string);

begin
  if filePath <> '' then
  begin

  end;
end;

procedure TfrmHtmlEditor.LoadAndPrintPDF(strm: TMemoryStream);
//var doc: TPdfDocumentGDI;
begin
//  doc := TPdfDocumentGDI.Create();
//  doc.
//  dxPDFViewer1.LoadFromStream(strm);
//  dxPDFViewer1.Document.
end;


procedure TfrmHtmlEditor.TrackBar1Change(Sender: TObject);
begin
  editorHTML.Scale := TrackBar1.Position;
  lblScale.Caption := IntToStr(TrackBar1.Position) + ' %';
end;

procedure TfrmHtmlEditor.ResetHtmlEditor;
begin
  editorHTML.LoadFromString('<p>&nbsp;</p>');
  editorHTML.Doc.InnerHTML := '<p>&nbsp;</p>';
  LoadHtmlPreview(editorHTML.Doc.InnerHTML);
  ClearPDFViewer;
  ClearEdgePdfPreview;
end;

procedure TfrmHtmlEditor.HideAllTabs();
begin
  pnlMask.Visible := True;
  pcEditor.TabHeight := 1;
end;

procedure TfrmHtmlEditor.ShowAllTabs();
begin
  pnlMask.Visible := False;
  pcEditor.TabHeight := 0;
end;

procedure TfrmHtmlEditor.tabPDFPreviewHide(Sender: TObject);
begin
  // Pustimo PDF dokler je okno vidno
  //ClearPDFViewer;
end;

function TfrmHtmlEditor.GetPDFViewer: TdxPDFViewer;
begin
  // Timer v PDFViewerju je deloval nonstop na 10ms in šopal procesor pa èeprav PDFViewer ni bil viden zato ga
  // kreiramo in unièimo on the fly
  if FdxPDFViewer1 = nil then
  begin
    FdxPDFViewer1 := TdxPDFViewer.Create(Self);
    FdxPDFViewer1.Parent := tabPDFPreview;
    FdxPDFViewer1.Align := alClient;
    dxComponentPrinter1Link1.Component := FdxPDFViewer1;
  end;
  Result := FdxPDFViewer1;
end;

procedure TfrmHtmlEditor.ClearPDFViewer;
begin
  if FdxPDFViewer1 <> nil then
  begin
    if Assigned(dxComponentPrinter1Link1) then dxComponentPrinter1Link1.Component := nil;
    FreeAndNil(FdxPDFViewer1);
  end;
end;

destructor TfrmHtmlEditor.Destroy;
begin
  if (FTempPdfPreviewFile <> '') and TFile.Exists(FTempPdfPreviewFile) then
  try
    TFile.Delete(FTempPdfPreviewFile);
  except
  end;
  inherited;
end;

function TfrmHtmlEditor.GetEdgeUserDataFolder: string;
var
  LBaseDir, LAppName: string;
begin
  LBaseDir := GetEnvironmentVariable('LOCALAPPDATA');
  if LBaseDir = '' then
    LBaseDir := TPath.GetTempPath;
  LAppName := ChangeFileExt(ExtractFileName(ParamStr(0)), '');
  if LAppName = '' then
    LAppName := 'AI_HtmlEditor';
  Result := TPath.Combine(TPath.Combine(LBaseDir, LAppName), 'WebView2');
end;

procedure TfrmHtmlEditor.SetUseEdgeBrowser(const Value: Boolean);
begin
  FUseEdgeBrowser := Value;
  HtmlViewer1.Visible := not FUseEdgeBrowser;
  if FUseEdgeBrowser then
  begin
    GetEdgeHtmlPreview.Visible := True;
    ClearPDFViewer;
  end
  else
  begin
    if FEdgeHtmlPreview <> nil then
      FEdgeHtmlPreview.Visible := False;
    ClearEdgePdfPreview;
  end;
end;

function TfrmHtmlEditor.GetEdgeHtmlPreview: TEdgeBrowser;
begin
  if FEdgeHtmlPreview = nil then
  begin
    FEdgeHtmlPreview := TEdgeBrowser.Create(Self);
    FEdgeHtmlPreview.Parent := tabHTMLPreview;
    FEdgeHtmlPreview.Align := alClient;
    FEdgeHtmlPreview.UserDataFolder := GetEdgeUserDataFolder;
    FEdgeHtmlPreview.OnCreateWebViewCompleted := EdgeHtmlCreateWebViewCompleted;
    FEdgeHtmlPreview.OnNavigationCompleted := EdgeHtmlNavigationCompleted;
    FEdgeHtmlPreview.OnPrintToPDFCompleted := EdgeHtmlPrintToPDFCompleted;
    Self.HandleNeeded;
    tabHTMLPreview.HandleNeeded;
    FEdgeHtmlPreview.HandleNeeded;
    FEdgeHtmlPreview.CreateWebView;
  end;
  Result := FEdgeHtmlPreview;
end;

function TfrmHtmlEditor.GetEdgePdfPreview: TEdgeBrowser;
begin
  if FEdgePdfPreview = nil then
  begin
    FEdgePdfPreview := TEdgeBrowser.Create(Self);
    FEdgePdfPreview.Parent := tabPDFPreview;
    FEdgePdfPreview.Align := alClient;
    FEdgePdfPreview.UserDataFolder := GetEdgeUserDataFolder;
    FEdgePdfPreview.OnCreateWebViewCompleted := EdgePdfCreateWebViewCompleted;
    FEdgePdfPreview.CreateWebView;
  end;
  Result := FEdgePdfPreview;
end;

procedure TfrmHtmlEditor.ClearEdgePdfPreview;
begin
  if FEdgePdfPreview <> nil then
    FreeAndNil(FEdgePdfPreview);
  if (FTempPdfPreviewFile <> '') and TFile.Exists(FTempPdfPreviewFile) then
  try
    TFile.Delete(FTempPdfPreviewFile);
  except
  end;
  FTempPdfPreviewFile := '';
  FPendingPdfPath := '';
end;

procedure TfrmHtmlEditor.LoadHtmlPreview(const AHtml: string);
var
  LEdge: TEdgeBrowser;
begin
  if FUseEdgeBrowser then
  begin
    FPendingHtml := AHtml;
    LEdge := GetEdgeHtmlPreview;
    if LEdge.WebViewCreated then
      LEdge.NavigateToString(AHtml)
    else
      LEdge.CreateWebView;
  end
  else
  begin
    HtmlViewer1.LoadFromString(AHtml);
    HtmlViewer1.Refresh;
  end;
end;

procedure TfrmHtmlEditor.ClearHtmlPreview;
begin
  if FUseEdgeBrowser then
    LoadHtmlPreview('')
  else
    HtmlViewer1.Clear;
end;

procedure TfrmHtmlEditor.LoadPdfFromStream(AStream: TStream);
var
  LEdge: TEdgeBrowser;
  LFileStream: TFileStream;
begin
  if FUseEdgeBrowser then
  begin
    if (AStream = nil) or (AStream.Size = 0) then
    begin
      ClearEdgePdfPreview;
      Exit;
    end;
    if (FTempPdfPreviewFile <> '') and TFile.Exists(FTempPdfPreviewFile) then
      TFile.Delete(FTempPdfPreviewFile);
    FTempPdfPreviewFile := TPath.Combine(TPath.GetTempPath,
      'htmledit_preview_' + FormatDateTime('yyyymmddhhnnsszzz', Now) + '.pdf');
    AStream.Position := 0;
    LFileStream := TFileStream.Create(FTempPdfPreviewFile, fmCreate);
    try
      LFileStream.CopyFrom(AStream, AStream.Size);
    finally
      LFileStream.Free;
    end;
    LEdge := GetEdgePdfPreview;
    FPendingPdfPath := 'file:///' + ReplaceStr(FTempPdfPreviewFile, '\', '/');
    if LEdge.WebViewCreated then
      LEdge.Navigate(FPendingPdfPath);
  end
  else
  begin
    if (AStream <> nil) and (AStream.Size > 0) then
    begin
      AStream.Position := 0;
      dxPDFViewer1.LoadFromStream(AStream);
    end
    else
      dxPDFViewer1.Clear;
  end;
end;

procedure TfrmHtmlEditor.ClearPdfPreview;
begin
  ClearPDFViewer;
  ClearEdgePdfPreview;
end;

function TfrmHtmlEditor.WaitForEdgeWebView(AEdge: TEdgeBrowser; ATimeoutMs: Cardinal): Boolean;
var
  LStartTick: UInt64;
begin
  LStartTick := GetTickCount64;
  while (not AEdge.WebViewCreated) and (GetTickCount64 - LStartTick < ATimeoutMs) do
  begin
    if Application.Terminated or (csDestroying in ComponentState) then
      Exit(False);
    Application.ProcessMessages;
    Sleep(10);
  end;
  Result := AEdge.WebViewCreated;
end;

function TfrmHtmlEditor.ExportHtmlWithEdgeToPdfFile(const AHtml, AFileName: string): Boolean;
var
  LEdge: TEdgeBrowser;
  LStartTick: UInt64;
begin
  Result := False;
  LEdge := GetEdgeHtmlPreview;
  if not WaitForEdgeWebView(LEdge) then
    Exit;

  FEdgeNavDone := False;
  FEdgeNavSuccess := False;
  FPendingHtml := AHtml;
  LEdge.NavigateToString(AHtml);

  LStartTick := GetTickCount64;
  while (not FEdgeNavDone) and (GetTickCount64 - LStartTick < 15000) do
  begin
    if Application.Terminated or (csDestroying in ComponentState) then
      Exit;
    Application.ProcessMessages;
    Sleep(10);
  end;
  if not (FEdgeNavDone and FEdgeNavSuccess) then
    Exit;

  FEdgePdfDone := False;
  FEdgePdfSuccess := False;
  LEdge.PrintToPDF(AFileName, nil);

  LStartTick := GetTickCount64;
  while (not FEdgePdfDone) and (GetTickCount64 - LStartTick < 30000) do
  begin
    if Application.Terminated or (csDestroying in ComponentState) then
      Exit;
    Application.ProcessMessages;
    Sleep(10);
  end;
  Result := FEdgePdfDone and FEdgePdfSuccess;
end;

procedure TfrmHtmlEditor.EdgeHtmlCreateWebViewCompleted(Sender: TCustomEdgeBrowser; AResult: HResult);
begin
  if Succeeded(AResult) then
  begin
    if FPendingHtml <> '' then
      Sender.NavigateToString(FPendingHtml);
  end
  else
  begin
    // Fallback na HtmlViewer1, ce WebView2 inicializacija spodleti (npr. manjka WebView2Loader.dll)
    FUseEdgeBrowser := False;
    if FEdgeHtmlPreview <> nil then
      FEdgeHtmlPreview.Visible := False;
    HtmlViewer1.Visible := True;
    if FPendingHtml <> '' then
    begin
      HtmlViewer1.LoadFromString(FPendingHtml);
      HtmlViewer1.Refresh;
    end;
  end;
end;

procedure TfrmHtmlEditor.EdgeHtmlNavigationCompleted(Sender: TCustomEdgeBrowser;
  IsSuccess: Boolean; WebErrorStatus: TOleEnum);
begin
  FEdgeNavSuccess := IsSuccess;
  FEdgeNavDone := True;
end;

procedure TfrmHtmlEditor.EdgeHtmlPrintToPDFCompleted(Sender: TCustomEdgeBrowser;
  AResult: HResult; IsSuccessful: Boolean);
begin
  FEdgePdfSuccess := Succeeded(AResult) and IsSuccessful;
  FEdgePdfDone := True;
end;

procedure TfrmHtmlEditor.EdgePdfCreateWebViewCompleted(Sender: TCustomEdgeBrowser; AResult: HResult);
begin
  if Succeeded(AResult) and (FPendingPdfPath <> '') then
    Sender.Navigate(FPendingPdfPath);
end;

end.


