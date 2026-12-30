unit Unit1;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.IOUtils,
  FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics, FMX.Dialogs, FMX.StdCtrls,
  FMX.Printer, FMX.ListBox, FMX.TabControl, FMX.Layouts,
  {$IFDEF ANDROID}fmx.htcanvasandroid, {$ENDIF}
  fmx.fhtmlcomp, htmlcss, fmx.htcanvasfmx, fmx.fhtmldraw, htcanvas, fmx.fhtmlgraph, htinet, //htmldraw,
  FMX.Controls.Presentation;


type
  TForm1 = class(TForm)
    TabControl1: TTabControl;
    TabItem1: TTabItem;
    TabItem2: TTabItem;
    HtPanel1: THtPanel;
    ToolBar1: TToolBar;
    PrintBtn: TButton;
    PreviewPanel: THtPanel;
    PrintDialog1: TPrintDialog;
    SavePdfDialog: TSaveDialog;
    ToolBar2: TToolBar;
    ZoomCombo: TComboBox;
    PDFBtn: TButton;
    function HtPanel1GetImage(Sender: THtDocument; const Url: string;
      Element: TElement): TArray<System.Byte>;
    procedure PrintBtnClick(Sender: TObject);
    procedure PDFBtnClick(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
  private
    procedure GeneratePrintPreview;
    { Private declarations }
  public
    FStartScale, FStartDistance: single;
    StartOffsetY: single;
    InZoom: boolean;
    PrintDoc: THtDocument;
    function PreviewPanelGetImageObject(Sender: THtDocument; const Url: string;
      Element: TElement): THtImage;
  end;

var
  Form1: TForm1;

implementation

{$R *.fmx}


// Returns image path on all platforms assets\internal\img\
function ImgPath: string;
begin
{$IFDEF NEXTGEN}
  Result := System.IOUtils.TPath.GetDocumentsPath + System.SysUtils.PathDelim;
{$ELSE}
  Result := ExtractFilePath(Paramstr(0));
{$ENDIF}
end;


function TForm1.HtPanel1GetImage(Sender: THtDocument; const Url: string;
  Element: TElement): TArray<System.Byte>;
begin
  if not FileExists(ImgPath + Url) then
    Result := nil
  else
    Result:=Sender.ImageFiletoBytes(ImgPath + Url)
end;

procedure TForm1.PDFBtnClick(Sender: TObject);
var s, fname: string;
begin
  {$IFDEF ANDROID}
  if Assigned(PrintDoc) then
   InputQuery('Save to PDF', ['Enter file name'], [s],
    procedure(const AResult: TModalResult; const AValues: array of string)
    var fname: string;
    begin
      fname:=TPath.GetPublicPath+'/'+AValues[0];
      if ExtractFileExt(fname)='' then fname:=fname+'.pdf';
      PrintDoc.Surface.G.SavetoPDF(fname);
      ShowAndroidFileContextDialog(fname, 'application/pdf');
    end
   );
  {$ENDIF}
  {$IFNDEF NEXTGEN}
  if Assigned(PrintDoc) then
    if SavePdfDialog.Execute then
    begin
      fname:=SavePdfDialog.FileName;
      if ExtractFileExt(fname)='' then fname:=fname+'.pdf';
      PrintDoc.Surface.G.SavetoPDF(fname);
    end;
  {$ENDIF}
end;

function TForm1.PreviewPanelGetImageObject(Sender: THtDocument; const Url: string;
  Element: TElement): THtImage;
var
  n: integer;
begin
  Result := nil;
  if Assigned(PrintDoc) then
  begin
    if not TryStrtoInt(Url, n) then
      exit;
    if n < PrintDoc.Surface.G.PageCount then
      Result := THtPage(PrintDoc.Style.Surface.G.Pages[n]).AsImage(0, PrintDoc.Surface.DPI);
  end;
end;

procedure TForm1.PrintBtnClick(Sender: TObject);
var pw, ph: single; Orientation: TCSSOrientation; PageSize: string;
begin
  FreeandNil(PrintDoc);
  PrintDoc := THtDocument.Create(HtFMXDefaultCanvasClass.PrintCanvasClass);
  PrintDoc.OnGetImage:=HtPanel1GetImage;
  PrintDoc.Parse(HtPanel1.HTML.Text);
  Orientation:=coPortrait;
  PrintDoc.GetPageBounds(Orientation, PageSize);
  if PrintDoc.PageWidthMM <> 0 then
  begin
    pw := PrintDoc.PageWidthMM;
    ph := PrintDoc.PageHeightMM
  end
  else
  begin
    if PrintDoc.Orientation = coPortrait then
    begin
      pw := 210;
      ph := 297
    end
    else
    begin
      pw := 297;
      ph := 210
    end;
  end;
  PrintDoc.GeneratePagesforPrint(pw, ph);
  GeneratePrintPreview;
  TabControl1.ActiveTab:=TabItem2;
end;

procedure TForm1.FormDestroy(Sender: TObject);
begin
  FreeandNil(PrintDoc);
end;

procedure TForm1.GeneratePrintPreview;
var
  z: integer;
begin
  if PrintDoc = nil then
    exit;
  z := StrtoInt(ZoomCombo.Items[ZoomCombo.ItemIndex]);
  PreviewPanel.OnGetImageObject:=PreviewPanelGetImageObject;
  PreviewPanel.HTML.Text := PrintDoc.GeneratePrintPreviewTemplate
    (PrintDoc, z);
end;




end.
