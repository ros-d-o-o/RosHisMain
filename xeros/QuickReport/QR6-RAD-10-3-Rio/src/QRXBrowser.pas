{===============================================================
   unit QRXBrowser
   Preview a QRX file, based on QuickReport standard preview.

   (C) 2007 QBS Software
   
 2009 : added TQRXMLPreviewInterface
 8/03/2010 Fixed Row select bug in selectpage() 'if ... and showthumbs'
 QR506
 04/09/2013 added setup from preview controller
 25/03/2016 zooming menu added with code
 // QR6
 29/03/2016 changes for single page operation
 01/04/2016 search, load, Printer setup fixed
 04/04/2016 applyprintersettings added
 10/04/2016 AC fix : first page displaying for short report.
================================================================}

{$I QRDEFS.INC}
unit QRXBrowser;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, qrxdocument,
  ExtCtrls, StdCtrls, Buttons, ComCtrls, ToolWin, Menus , ImgList, Grids, printers, qrprntr,
  QR6Const, quickrpt
  {$ifdef ver290}, system.UITypes, System.ImageList{$endif}
  {$ifdef ver300}, system.UITypes, System.ImageList{$endif}
  {$ifdef ver310}, system.UITypes, System.ImageList{$endif}
  ;


type
  TQRXStandardViewer = class(TForm)
    StatusBar: TStatusBar;
    ToolBar1: TToolBar;
    ZoomFit: TToolButton;
    Zoom100: TToolButton;
    ZoomToWidth: TToolButton;
    FirstPage: TToolButton;
    PreviousPage: TToolButton;
    nextpage: TToolButton;
    LastPage: TToolButton;
    PrintSetup: TToolButton;
    Print: TToolButton;
    SaveReport: TToolButton;
    LoadReport: TToolButton;
    Images: TImageList;
    ToolButton1: TToolButton;
    ExitButton: TSpeedButton;
    Splitter1: TSplitter;
    Tabs: TPageControl;
    TabThumbs: TTabSheet;
    TabSearchResult: TTabSheet;
    Splitter2: TSplitter;
    GroupBox1: TGroupBox;
    SearchResultBox: TListBox;
    SearchTextLabel: TLabel;
    ThumbGrid: TDrawGrid;
    Spacer4: TToolButton;
    FindButton: TToolButton;
    Spacer1: TToolButton;
    GotoPageButton: TToolButton;
    Spacer5: TToolButton;
    PrintDialog1: TPrintDialog;
    ScrollBox1: TScrollBox;
    Image1: TImage;
    copybutton: TToolButton;
    cancelbutton: TToolButton;
    Open1: TOpenDialog;
    ZoomPickButton: TSpeedButton;
    Zoommenu: TPopupMenu;
    N50: TMenuItem;
    N60: TMenuItem;
    N70: TMenuItem;
    N80: TMenuItem;
    N90: TMenuItem;
    N100: TMenuItem;
    N110: TMenuItem;
    N120: TMenuItem;
    N130: TMenuItem;
    N140: TMenuItem;
    N150: TMenuItem;
    N160: TMenuItem;
    N170: TMenuItem;
    N180: TMenuItem;
    N190: TMenuItem;
    N200: TMenuItem;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure ZoomToFitClick(Sender: TObject);
    procedure ZoomTo100Click(Sender: TObject);
    procedure ZoomToWidthClick(Sender: TObject);
    procedure FirstPageClick(Sender: TObject);
    procedure PrevPageClick(Sender: TObject);
    procedure NextPageClick(Sender: TObject);
    procedure LastPageClick(Sender: TObject);
    procedure ExitClick(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure SaveClick(Sender: TObject);
    procedure PrintSetupClick(Sender: TObject);
    procedure ApplyPrinterSettings;
    procedure LoadClick(Sender: TObject);
    procedure QRPreviewPageAvailable(Sender: TObject; PageNum: Integer);
    procedure QRPreviewProgressUpdate(Sender: TObject; Progress: Integer);
    procedure FormCreate(Sender: TObject);
    procedure ThumbGridDrawCell(Sender: TObject; ACol, ARow: Integer; ARect: TRect; State: TGridDrawState);
    procedure ThumbGridSelectCell(Sender: TObject; ACol, ARow: Integer; var CanSelect: Boolean);
    procedure FindButtonClick(Sender: TObject);
    procedure GotoPageButtonClick(Sender: TObject);
    procedure Image1MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure Image1MouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure Splitter2Moved(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure PrintClick(Sender: TObject);
    procedure SearchResultBoxClick(Sender: TObject);
    procedure copybuttonClick(Sender: TObject);
    procedure ZoomPickButtonClick(Sender: TObject);
    procedure N50Click(Sender: TObject);
    procedure cancelbuttonClick(Sender: TObject);
  private
    FQRXDocument : TQRXDocument;
    FZoomState : TQRZoomState;
    FReportOrientation : TPrinterOrientation;
    Gauge : TProgressBar;
    LastProgress : integer;
    ThumbFontHeight,
    ThumbDrawHeight,
    ThumbDrawWidth,
    ThumbTopMargin,
    ThumbLeftMargin : integer;
    ShowThumbs, ShowSearch : boolean;
    FTitle : string;
    doneActivate : boolean;
    FInitTop : integer;
    FInitLeft : integer;
    reportFinished : boolean;
    procedure SetupFromController(prevcon : TQRPreviewController);
    procedure PositionImage;
  public
    PageNumber : integer;
    UseQRPrinterSetup : boolean;
    constructor CreatePreview(AOwner : TComponent); virtual;
    procedure Show;
    procedure UpdateInfo;
    procedure NewPage( pnum : integer);
    procedure ReportCompleted( pnum : integer);
    procedure SelectPage(aPageNumber : integer);
    procedure ResizeThumb(Sender : TObject);
    function GetTextSearch(var MatchCase : boolean; var AText : string) : boolean;
    procedure SetDocument( aDoc : TQRXDocument );
    function GetImage : TImage;
  end;

  { TQRXMLPreviewInterface }
  TQRXMLPreviewInterface = class(TComponent)
   public
    procedure Show ; virtual;
    procedure ShowModal; virtual;
    function GetImageControl : TImage; virtual;
    procedure SetDocument( aDoc : TQRXDocument );virtual;
    procedure newpage( pnum : integer) ; virtual;
    procedure ReportCompleted( pnum : integer) ; virtual;
  end;

  TQRXMLPreviewInterfaceClass = class of TQRXMLPreviewInterface;

  TQRXMLStandardPreviewInterface = class(TQRXMLPreviewInterface)
  private
     FStandPrev : TQRXStandardViewer;
  public
    constructor Create( Owner : TComponent); override;
    procedure Show ; override;
    procedure ShowModal; override;
    function GetImageControl : TImage; override;
    procedure SetDocument( aDoc : TQRXDocument ); override;
    procedure newpage( pnum : integer) ; override;
    procedure ReportCompleted( pnum : integer) ; override;
  end;

  TResizeGrid = class(TDrawGrid)
  public
    property OnResize;
  end;

  var
    GlobalXMLPreviewInterface : TQRXMLPreviewInterfaceClass;

implementation
uses QRXSearchfrm, clipbrd, qrxmlsfilt, qrprnsu;
   var
      ThumbUpdating : boolean;
//  QRSearch;
{$R *.DFM}


{ TQRXMLPreviewInterface }
procedure TQRXMLPreviewInterface.Show ;
begin
     //
end;

procedure TQRXMLPreviewInterface.Showmodal;
begin
     //
end;

function TQRXMLPreviewInterface.GetImageControl : TImage;
begin
     result := nil;
end;

procedure TQRXMLPreviewInterface.SetDocument( aDoc : TQRXDocument );
begin

end;

procedure TQRXMLPreviewInterface.newpage( pnum : integer) ;
begin
     //
end;

procedure TQRXMLPreviewInterface.ReportCompleted( pnum : integer) ;
begin

end;

  { TQRXMLStandardPreviewInterface }
constructor TQRXMLStandardPreviewInterface.Create(Owner : TComponent);
begin
    inherited create(Owner);
    FStandPrev := TQRXStandardViewer.Create(application);
end;

procedure TQRXMLStandardPreviewInterface.Show ;
begin
     FStandPrev.Show;
end;

procedure TQRXMLStandardPreviewInterface.newpage( pnum : integer) ;
begin
     FStandPrev.newpage(pnum);
end;

procedure TQRXMLStandardPreviewInterface.ReportCompleted( pnum : integer) ;
begin
     FStandPrev.ReportCompleted(pnum);
end;

procedure TQRXMLStandardPreviewInterface.Showmodal;
begin
     FStandPrev.ShowModal;
end;

function TQRXMLStandardPreviewInterface.GetImageControl : TImage;
begin
     result := FStandPrev.GetImage;
end;

{}
procedure TQRXMLStandardPreviewInterface.SetDocument( aDoc : TQRXDocument );
begin
     FStandPrev.SetDocument( aDoc);
end;

procedure TQRXStandardViewer.FormCreate(Sender: TObject);
begin
   HorzScrollbar.Tracking := true;
   VertScrollbar.Tracking := true;
   pageNumber := 1;
   ThumbGrid.Row := 0;
   TResizeGrid(ThumbGrid).OnResize := ResizeThumb;
  // set captions
  tabs.Pages[0].Caption := sqrThumbNails;
  tabs.Pages[1].Caption := sqrSearchResults;
  groupbox1.Caption := sqrSearchText;
  zoomfit.Hint := SqrZoomToFit;
  zoomTowidth.Hint := sqrZoomTowidth;
  zoom100.Hint := sqrZoom100;
  firstpage.Hint := sqrFirstPage;
  nextpage.Hint := sqrNextPage;
  previouspage.Hint := sqrPrevPage;
  lastpage.Hint := sqrLastPage;
  gotoPagebutton.Hint := sqrPageSelect;
  findButton.Hint := sqrFindCaption;
  printSetup.Hint := sqrPrinterSetup;
  print.Hint := sqrPrint;
  saveReport.Hint := sqrSaveReport;
  loadReport.Hint := sqrLoadReport;
  exitButton.Hint := sqrClosePreview;
  caption := sqrPreviewWindowCaption;
  exitbutton.caption := sqrExitButtonCaption;

  cancelbutton.Hint := sqrCancelButtonHint;
  copybutton.Hint := sqrcopyButtonHint;

  // prepare buttons initially
  cancelbutton.Enabled := false;
  print.Enabled := false;
  savereport.Enabled := false;
  printsetup.Enabled := false;
  copybutton.Enabled := false;
  self.ZoomFit.Enabled := false;
  self.Zoom100.Enabled := false;
  self.ZoomToWidth.Enabled := false;
  self.ZoomPickButton.Enabled := false;
  loadreport.Enabled := false;
  firstpage.Enabled := false;
  nextpage.Enabled := false;
  lastpage.Enabled := false;
  previouspage.Enabled := false;

end;

constructor TQRXStandardViewer.CreatePreview(AOwner : TComponent);
begin
  inherited Create(AOwner);
  Gauge := TProgressBar.Create(Self);
  Gauge.Top := 2;
  Gauge.Left := 2;
  Gauge.Height := 10;
  Gauge.Width := 100;
  LastProgress := 0;
  pageNumber := 1;
  reportFinished := false;
end;

procedure TQRXStandardViewer.ReportCompleted( pnum : integer);
begin
   if FQRXDocument.LoadedFromFile then
   begin
    cancelbutton.Enabled := false;
    print.Enabled := true;
    savereport.Enabled := false;
    printsetup.Enabled := true;
    copybutton.Enabled := true;
    self.ZoomFit.Enabled := true;
    self.Zoom100.Enabled := true;
    self.ZoomToWidth.Enabled := true;
    self.ZoomPickButton.Enabled := true;
    loadreport.Enabled := true;
    firstpage.Enabled := true;
    lastpage.Enabled := true;
    nextpage.Enabled := true;
    PreviousPage.Enabled := true;
   end
   else
   begin
    cancelbutton.Enabled := false;
    print.Enabled := true;
    savereport.Enabled := true;
    printsetup.Enabled := true;
    copybutton.Enabled := true;
    self.ZoomFit.Enabled := true;
    self.Zoom100.Enabled := true;
    self.ZoomToWidth.Enabled := true;
    self.ZoomPickButton.Enabled := true;
    loadreport.Enabled := true;
   end;
  reportFinished := true;
  FQRXDocument.Quickrep.PrinterSettings.FirstPage := 1;
  FQRXDocument.Quickrep.PrinterSettings.LastPage := FQRXDocument.Pagecount;
end;

procedure TQRXStandardViewer.NewPage( pnum : integer);
begin
     UpdateInfo;
     thumbgrid.RowCount := pnum;
     cancelbutton.Enabled := true;
     firstpage.Enabled := true;
     nextpage.Enabled := true;
     lastpage.Enabled := true;
     previouspage.Enabled := true;
     if pnum = 1 then
       FQRXDocument.RenderPage(0);
end;


procedure TQRXStandardViewer.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   ThumbGrid.Row := 0; // this avoids an awful bug. If the selected page is not 1,
                       // the app crashes when the report is run a second time.
    Action := caFree;
    screen.cursor := crDefault;
end;

function TQRXStandardViewer.GetImage:TImage;
begin
     result := Image1;
end;

procedure TQRXStandardViewer.SetupFromController(prevcon : TQRPreviewController);
begin
     FormStyle := prevcon.PrevWindowStyle;
     ShowThumbs := prevcon.ShowThumbs;
     ShowSearch := prevcon.ShowFindButton;
     FZoomState := prevcon.PrevInitZoom;
     //reportTitle := TCustomquickrep(qrprinter.ParentReport).ReportTitle;
     //QRPrinter.Title := reportTitle;
     FReportOrientation := FQRXDocument.Quickrep.Page.Orientation;
     WindowState := prevcon.PrevInitState;
     // jan 2010
     if windowstate <> wsMaximized then
     begin
       top := prevcon.PrevInitTop;
       left := prevcon.PrevInitLeft;
       width := prevcon.prevInitWidth;
       height := prevcon.prevInitHeight;
     end;
     // buttons
     Loadreport.Visible := prevcon.ShowLoadReportButton;
     Savereport.Visible := prevcon.ShowSaveReportButton;
     CancelButton.Visible := prevcon.ShowCancelButton;
     print.Visible := prevcon.ShowPrintButton;
     PrintSetup.Visible := prevcon.ShowPrintSetupButton;
     Findbutton.Visible := prevcon.ShowFindButton;
     showsearch := prevcon.ShowFindButton;
     GoToPageButton.Visible := prevcon.ShowGotoButton;
     //ZoomPickButton.Visible := prevcon.ShowZoomPickButton;
     zoom100.Visible := prevcon.ShowZoom100Button;
     ZoomFit.Visible := prevcon.ShowZoom100Button;
     ZoomToWidth.Visible := prevcon.ShowZoomToWidthButton;
     firstPage.Visible := prevcon.ShowFirstButton;
     previousPage.Visible := prevcon.ShowPrevButton;
     nextPage.Visible := prevcon.ShowNextButton;
     lastPage.Visible := prevcon.ShowLastButton;
     FInitLeft := prevcon.PrevInitLeft;
     FInitTop := prevcon.PrevInitTop;
     // system menu
     if not prevcon.ShowMinimise then
         self.BorderIcons := self.BorderIcons-[biMinimize];
     if not prevcon.ShowMaximise then
         self.BorderIcons := self.BorderIcons-[biMaximize];
     if not prevcon.ShowSysMenu then
         self.BorderIcons := self.BorderIcons-[biSystemMenu];
     if prevcon.PrevInitZoom = qrZoomToFit then
                 ZoomToFitClick( self)
     else if prevcon.PrevInitZoom = qrZoomToWidth then
                 ZoomToWidthClick( self)
     else if prevcon.PrevInitZoom = qrZoom100 then
                 ZoomTo100Click( self);
end;

procedure TQRXStandardViewer.SetDocument( aDoc : TQRXDocument );
begin
     FQRXDocument := aDoc;
     showThumbs := aDoc.Showthumbs;
     showSearch := aDoc.ShowSearch;
     Tabs.Visible := ShowThumbs or ShowSearch;
     try
       if Tabs.Visible and (FQRXDocument.PageCount > 0) then
           ThumbGrid.RowCount := FQRXDocument.PageCount;

       ThumbGrid.Row := 0;

        if Tabs.Visible then TabThumbs.TabVisible := ShowThumbs;
        if not ShowSearch and Tabs.Visible then
        begin
          TabSearchResult.TabVisible := false;
          findButton.Visible := false;
        end;
     except
         
     end;
     if showSearch then
         FQRXDocument.MakeTextIndex;
     FTitle := FQRXDocument.reportTitle;
     Caption := FQRXDocument.ReportTitle;
     if FQRXDocument.Quickrep.PreviewController<>nil then
     begin
          SetupFromController( FQRXDocument.Quickrep.PreviewController);
     end
     else
     begin
       FReportOrientation := FQRXDocument.Quickrep.Page.Orientation;
       self.ToolBar1.Visible := FQRXDocument.ShowToolbar;
       self.Print.Visible := FQRXDocument.showPrintbuttons;
       self.PrintSetup.Visible := FQRXDocument.showPrintbuttons;
       loadReport.Visible := FQRXDocument.ShowLoadButton;
       saveReport.Visible := FQRXDocument.ShowSaveButton;
       // do positions  ( see OnActivate )
       //self.left := FQRXDocument.InitViewerLeft;
       //self.top := FQRXDocument.InitViewerTop;
       self.width := FQRXDocument.InitViewerWidth;
       self.height := FQRXDocument.InitViewerHeight;
       findButton.Visible := FQRXDocument.ShowSearch;
       windowState := FQRXDocument.InitViewerState;
       FInitTop := FQRXDocument.InitViewerTop;
       FInitLeft := FQRXDocument.InitViewerLeft;
       if FQRXDocument.InitViewerZoomState = qrZoomToFit then
                 ZoomToFitClick( self)
       else if FQRXDocument.InitViewerZoomState = qrZoomToWidth then
                 ZoomToWidthClick( self)
       else if FQRXDocument.InitViewerZoomState = qrZoom100 then
                 ZoomTo100Click( self);
     end;
     pageNumber := 1;

     Resizethumb( self );
     UpdateInfo;
end;

procedure TQRXStandardViewer.N50Click(Sender: TObject);
var
    mstr : string;
    mzoom, ec : integer;
begin
     // called by all zoommenu items
     mstr := copy(Tmenuitem(Sender).name,2,12);
     val( mstr,mzoom, ec);
     if ec <> 0 then exit;
     FZoomState := qrZoomOther;
     FQRXDocument.SetZoomFactor(mzoom );
     self.UpdateInfo;
end;

procedure TQRXStandardViewer.UpdateInfo;
begin
    StatusBar.Panels[1].Text := format( 'Page: %-d of %-d', [pageNumber, FQRXDocument.pagecount ]);
    StatusBar.Panels[2].Text := FTitle;
    StatusBar.Panels[0].Text := format( 'Zoom: %-4.0f %%', [FQRXDocument.zoomFactor]);
    PositionImage;
  end;

procedure TQRXStandardViewer.ZoomToFitClick(Sender: TObject);
var
    reqWidth : extended;
begin
     //reqWidth := self.ClientHeight;
     reqWidth := self.scrollbox1.Height-30;
     FQRXDocument.ZoomToHeight( reqWidth);
     FZoomState := qrZoomToFit;
     UpdateInfo;
     Application.ProcessMessages;
end;

procedure TQRXStandardViewer.ZoomPickButtonClick(Sender: TObject);
begin
     zoommenu.Popup( (ZoomPickButton.ClientOrigin.X + (ZoomPickButton.Width div 2)),
                        (ZoomPickButton.ClientOrigin.Y + (ZoomPickButton.Height div 2)) );

end;


procedure TQRXStandardViewer.ZoomTo100Click(Sender: TObject);
begin
     FQRXDocument.SetZoomFactor( 100.0);
     UpdateInfo;
     FZoomState := qrZoom100;
     Application.ProcessMessages;
end;

procedure TQRXStandardViewer.ZoomToWidthClick(Sender: TObject);
var
    reqWidth : extended;
begin
     reqWidth := self.ScrollBox1.width - 25;
     FQRXDocument.ZoomToWidth( reqWidth);
     FZoomState := qrZoomToWidth;
     UpdateInfo;
     image1.Left := 1;
     Application.ProcessMessages;
end;

procedure TQRXStandardViewer.SelectPage(aPageNumber : integer);
begin
     FQRXDocument.CurrentPage := aPagenumber-1;
     pageNumber := aPageNumber;
     UpdateInfo;
     // set thumb row
     if (aPagenumber > 0) and ( aPagenumber <= FQRXDocument.PageCount) and Showthumbs then
     begin
       ThumbUpdating := true;
       ThumbGrid.Row := APageNumber-1;
       ThumbUpdating := false;
     end;
end;

procedure TQRXStandardViewer.FirstPageClick(Sender: TObject);
begin
    SelectPage(1)
end;

procedure TQRXStandardViewer.PrevPageClick(Sender: TObject);
begin
     dec( pageNumber );
     if pageNumber < 1 then pageNumber := 1;
     SelectPage(PageNumber);
end;

procedure TQRXStandardViewer.NextPageClick(Sender: TObject);
begin
    if pageNumber = 0 then pageNumber := 1;
    inc(pageNumber);
    if pageNumber > FQRXDocument.Pagecount then
          pageNumber := FQRXDocument.Pagecount;
    SelectPage(PageNumber);
end;

procedure TQRXStandardViewer.LastPageClick(Sender: TObject);
begin
     Pagenumber := FQRXDocument.PageCount;
     SelectPage(Pagenumber);
end;

procedure TQRXStandardViewer.ExitClick(Sender: TObject);
begin
  Close;
end;

procedure TQRXStandardViewer.PositionImage;
begin
     if image1.width >= self.ScrollBox1.Width then exit;
     image1.Left := ( ScrollBox1.Width- image1.width) div 2;
end;

procedure TQRXStandardViewer.FormResize(Sender: TObject);
begin
    case FZoomstate of
        qrZoom100, qrZoomOther : ;
        qrZoomToWidth: ZoomToWidthClick( self);
        qrZoomToFit : ZoomToFitClick( self);
    end;
    if image1.width >= self.ScrollBox1.Width then exit;
    image1.Left := ( ScrollBox1.Width- image1.width) div 2;
end;

procedure TQRXStandardViewer.Show;
begin
  inherited Show;
  UpdateInfo;
end;

procedure TQRXStandardViewer.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_Next : if Shift = [ssCtrl] then
                LastPageClick(Self)
              else
                NextPageClick(Self);
    VK_Prior : if Shift = [ssCtrl] then
                 FirstPageClick(Self)
               else
                 PrevPageClick(Self);
    VK_Home : FirstPageClick(Self);
    VK_End : LastPageClick(Self);
    VK_Escape : ExitClick(self)
  end;
end;

procedure TQRXStandardViewer.SaveClick(Sender: TObject);
{$ifdef SAMPLE1}
var
     xmlfilt : TQRXDocumentFilter;
{$endif}
begin
     FQRXDocument.FireEvent( etSaveButton, '', '', 0);
{$ifdef SAMPLE1}
     //  report recreation : this code is for use in custom previewers
     //  to allow users to filter or amend the report, then recreate it in
     //  the browser.
     xmlfilt := TQRXDocumentFilter.Create('');
     // make changes to the report before ...
     FQRXDocument.Quickrep.ExportToFilter(xmlfilt);
     xmlfilt.Stream.Position := 0;
     FQRXDocument.LoadFromStream( xmlfilt.stream);
     self.SetDocument(FQRXDocument);
{$endif}
end;


procedure TQRXStandardViewer.PrintSetupClick(Sender: TObject);
var
  aDialog : TQRPrintDialog;
  I : TQRBin;
  aBin : integer;
  prs : TQuickRepPrintersettings;
begin
  printer.refresh;
  aDialog := TQRPrintDialog.Create(Application);
  aDialog.printer.PrinterIndex := Printer.PrinterIndex;

  with aDialog do
  try
    MinPage := 0;
    MaxPage := 9999;
    if not reportFinished then exit;

    MinPage := 1;
    MaxPage := FQRXDocument.PageCount;
    FromPage := 1;
    ToPage := MaxPage;
    Options := [poPageNums, poWarning];
    //aDialog.Orientation := Page.Orientation;
    aDialog.printer.Orientation := FQRXDocument.Quickrep.Page.Orientation;
    prs := FQRXDocument.Quickrep.PrinterSettings;
    Copies := prs.Copies;
    if Execute then
    begin
      prs.Copies := Copies;
      //prs.PrinterIndex := aDialog.PrinterIndex;
      prs.PrinterIndex := aDialog.printer.PrinterIndex;
      //Page.Orientation := aDialog.Orientation;
      FQRXDocument.Quickrep.Page.Orientation := aDialog.Printer.Orientation;
      // catch the user selections
      prs.CustomBinCode := aDialog.outputbin;
      prs.ExtendedDuplex := aDialog.DuplexCode;
      prs.PrintQuality := aDialog.PrintQuality;
      prs.Collate := aDialog.Collate;
      prs.ColorOption := aDialog.ColorOption;
      prs.Copies := aDialog.Copies;
      //prs.Orientation := aDialog.Orientation;
      prs.Orientation := aDialog.Printer.Orientation;
      prs.FirstPage := aDialog.FromPage;
      prs.LastPage := aDialog.ToPage;
      prs.OutputBin := prs.OutputBin;
      aBin := aDialog.outputbin;
      if aBin > 255 then aBin := aBin - 256;
      for I := First to Last do
       if cQRBinTranslate[I] = aBin then
       begin
        prs.OutputBin := I;
        //break;
       end;

      prs.CustomPaperCode := aDialog.PaperSize;
      //prs.PrinterIndex := aDialog.PrinterIndex;
      prs.PrinterIndex := aDialog.printer.PrinterIndex;
      prs.FirstPage := aDialog.FromPage;
      prs.LastPage := aDialog.ToPage;
      prs.Duplex := aDialog.Duplex;
      case PrintRange of
        prAllPages,
        prSelection : begin
                       prs.FirstPage := FromPage;
                       prs.LastPage := ToPage;
                     end;
        prPageNums : begin
                       prs.FirstPage := FromPage;
                       prs.LastPage := ToPage;
                     end;
      end;
    Self.Tag := 0;
    end
    else Self.Tag := 1;
  finally
    adialog.free;
  end


end;

function  Supported(Setting : integer; DevMode : PDeviceModeW) : boolean;
begin
  if (DevMode <> nil )then
    Supported := (DevMode^.dmFields and DWORD(Setting)) = DWORD(Setting)
  else
    Supported := false;
end;

procedure SetField(aField : integer; DevMode : PDeviceModeW);
begin
  DevMode^.dmFields := DevMode^.dmFields or DWORD(aField);
end;


procedure TQRXStandardViewer.ApplyPrinterSettings;
var
    Cancel : boolean;
    //DevMode : PDeviceModeW;
    DeviceMode : THandle;
    DevMode : PDeviceModeW;
    FDevice : PWideChar;
    FDriver : PWideChar;
    FPort : PWideChar;
    prsettings : TQRPrinterSettings;

begin
  GetMem(FDevice, 1024);
  GetMem(FDriver, 1024);
  GetMem(FPort, 1024);
  prsettings := self.FQRXDocument.Quickrep.PrinterSettings;
 try
    if printer.Printers.Count > 0 then
    begin
      printer.PrinterIndex := prsettings.PrinterIndex;
      Printer.GetPrinter(FDevice, FDriver, FPort, DeviceMode);
      DevMode := GlobalLock(DeviceMode);
    end
    else
       exit;
    SetField(dm_paperlength, DevMode);
    DevMode^.dmPaperLength := round(FQRXDocument.Quickrep.Page.Length*10);
    SetField(dm_paperwidth, DevMode);
    DevMode^.dmPaperWidth := round(FQRXDocument.Quickrep.Page.Width*10);;
    if Supported(dm_PaperSize, DevMode) and (prsettings.PaperSize <> Default) then
    begin
        SetField(dm_papersize, DevMode);
        if not prsettings.UseCustomPaperCode then
          DevMode^.dmPaperSize := cQRPaperTranslate[prsettings.PaperSize]
        else
        begin
          DevMode^.dmPaperSize := prsettings.CustomPaperCode;
          // set papersize ??
        end;
    end;

    SetField(dm_copies, DevMode);
    DevMode^.dmCopies := prsettings.Copies;

    if Supported(dm_Duplex, DevMode) then
    begin
      SetField(dm_duplex, DevMode);
      if prsettings.ExtendedDuplex <> 0 then
             DevMode^.dmDuplex := prsettings.ExtendedDuplex
      else
      begin
         if prsettings.Duplex then
               DevMode^.dmDuplex := dmdup_horizontal
         else
               DevMode^.dmDuplex := dmdup_simplex;
      end;
    end;

    SetField(dm_defaultsource, DevMode);
    if  prsettings.UseCustomBinCode then
       DevMode^.dmDefaultSource := prsettings.CustomBinCode
    else
       DevMode^.dmDefaultSource := cQRBinTranslate[prsettings.OutputBin];

    SetField(dm_orientation, DevMode);
    if prsettings.Orientation=poPortrait then
      DevMode^.dmOrientation := dmorient_portrait
    else
      DevMode^.dmOrientation := dmorient_landscape;

    // QR4
     if Supported(dm_Collate, DevMode) then
           DevMode^.dmCollate := prsettings.Collate;

     if Supported(dm_PrintQuality, DevMode) then
           DevMode^.dmPrintQuality := prsettings.PrintQuality;
      if Supported(dm_Color, DevMode) then
           DevMode^.dmColor := prsettings.ColorOption;

    // fire ParentReport event
    Cancel := false;
    if assigned(FQRXDocument.Quickrep.OnApplyPrinterSettings) then
      FQRXDocument.Quickrep.OnApplyPrintersettings(self, Cancel, devmode);
    if not Cancel then // user has Cancelled in event
       Printer.SetPrinter(FDevice, FDriver, FPort, DeviceMode);
    GlobalUnlock(DeviceMode);
 finally
      FreeMem(FDevice, 1024);
      FreeMem(FDriver, 1024);
      FreeMem(FPort, 1024);
 end;
end;


procedure TQRXStandardViewer.PrintClick(Sender: TObject);
begin
     FQRXDocument.FireEvent( etPrintButton, '', '', 0);
     printer.PrinterIndex :=  FQRXDocument.Quickrep.PrinterSettings.PrinterIndex;
     // set printer values
     ApplyPrinterSettings;
     FQRXDocument.Print( printer);
end;

procedure TQRXStandardViewer.LoadClick(Sender: TObject);
begin
      //FQRXDocument.FireEvent( etLoadButton, '', '', 0);
      open1.Filter := 'XML and QRX files|*.xml;*.qrx';
      if not open1.Execute then exit;
      FQRXDocument.ExternalLoadFromFile(open1.FileName);
      setDocument( FQRXDocument);
end;

procedure TQRXStandardViewer.QRPreviewPageAvailable(Sender: TObject; PageNum: Integer);
begin
///
end;

procedure TQRXStandardViewer.QRPreviewProgressUpdate(Sender: TObject; Progress: Integer);
begin
  if Progress >= LastProgress + 5 then
  begin
    StatusBar.Panels[0].Text := IntToStr(Progress)+'%';
    LastProgress := Progress;
  end;
  if (Progress = 0) or (Progress = 100) then StatusBar.Panels[0].Text := '';
end;

procedure TQRXStandardViewer.ResizeThumb(Sender: TObject);
begin
  if not FQRXDocument.DocumentLoaded then exit;
  ThumbFontHeight := ThumbGrid.Canvas.TextHeight('P');
  ThumbGrid.DefaultColWidth := ThumbGrid.Width - 4;
  if FReportOrientation = poPortrait then
  begin
      ThumbDrawWidth := Round((ThumbGrid.DefaultColWidth - 20));
      ThumbDrawHeight := Round((ThumbDrawWidth / FQRXDocument.pageWidth) * FQRXDocument.pageheight);
  end
  else
  begin
      ThumbDrawWidth := Round((ThumbGrid.DefaultColWidth - 20));
      ThumbDrawHeight := Round((ThumbDrawWidth / FQRXDocument.pageheight) * FQRXDocument.pageWidth );
  end;

  ThumbGrid.DefaultRowHeight := ThumbDrawHeight;
  ThumbLeftMargin := Round((ThumbGrid.DefaultColWidth - ThumbDrawWidth) / 2);
  ThumbTopMargin := Round((ThumbGrid.DefaultRowHeight - ThumbDrawHeight) / 2);

    case FZoomstate of
        qrZoom100, qrZoomOther : SelectPage(pageNumber);
        qrZoomToWidth: ZoomToWidthClick( self);
        qrZoomToFit : ZoomToFitClick( self);
    end;
end;

procedure TQRXStandardViewer.ThumbGridDrawCell(Sender: TObject; ACol, ARow: Integer; ARect: TRect; State: TGridDrawState);
var
  pageMap : TBitmap;
  uRect : TRect;
begin
    uRect.Left := ARect.Left;
    uRect.Top := ARect.top;
    uRect.Right := ARect.Right-10;
    uRect.Bottom := ARect.Bottom-10;
    pageMap := FQRXDocument.RenderThumbnail( aRow, uRect);
    ThumbGrid.Canvas.Draw( ARect.Left+5, ARect.Top+5, pageMap);
    pageMap.Free;
end;

procedure TQRXStandardViewer.ThumbGridSelectCell(Sender: TObject; ACol, ARow: Integer; var CanSelect: Boolean);
begin
     if ThumbUpdating then exit;
     PageNumber := ARow + 1;
     SelectPage( pageNumber );
     UpdateInfo;
end;

procedure TQRXStandardViewer.cancelbuttonClick(Sender: TObject);
begin
     FQRXDocument.Quickrep.Cancel;
end;

procedure TQRXStandardViewer.copybuttonClick(Sender: TObject);
var
  pmap : TBitmap;
begin
      pmap := TBitmap.Create;
      FQRXDocument.RenderPageToBM(pmap, pagenumber-1);
      Clipboard.Assign(pmap);
      pmap.Free;
end;

function TQRXStandardViewer.GetTextSearch(var MatchCase : boolean; var AText : string) :  boolean;
var
    SrchDlg : TQRXSearchDlg;
begin
  AText := '';
  Result := false;
  SrchDlg := TQRXSearchDlg.Create( self);

  srchDlg.ShowModal;
  if srchDlg.cancel then
  begin
       SrchDlg.Free;
       exit;
  end;
  Result := true;
  srchDlg.GetText( AText );
  MatchCase := srchDlg.GetCase;
  SrchDlg.Free;
end;

procedure TQRXStandardViewer.FindButtonClick(Sender: TObject);
var
  FindStr : string;
  MatchCase : boolean;
begin
  FQRXDocument.MakeTextIndex;
  Tabs.ActivePageIndex := 1;
  if GetTextSearch(MatchCase, FindStr) then
  begin
    SearchResultBox.Enabled := true;
    SearchTextLabel.Caption := FindStr;
    SearchResultBox.Items.Clear;
    FQRXDocument.SetSearchText( findStr);
    FQRXDocument.FindText( FindStr, matchCase, SearchResultBox.Items);
    if SearchResultBox.Items.Count = 0 then
    begin
       SearchResultBox.Items.Add('No matching text');
       SearchResultBox.Enabled := false;
    end
    else
    begin
       SearchResultBox.Enabled := true;
       SearchResultBox.ItemIndex := 0;
       SearchResultBoxClick(self);
    end;
    FQRXDocument.SetZoomFactor( FQRXDocument.ZoomFactor);
    Thumbgrid.Invalidate;
  end;
end;

procedure TQRXStandardViewer.GotoPageButtonClick(Sender: TObject);
var
  Pnum, K : integer;
  PNStr : string;
  CaptionStr : string;
begin
  CaptionStr := format('Select Page', [FQRXDocument.PageCount]);
  PNStr := format( '%d', [PageNumber]);
  InputQuery(CaptionStr, 'Go to page >>', PNStr );
  val(PNStr, Pnum, K );
  if (Pnum < 1) or (Pnum > FQRXDocument.PageCount) then
     Pnum := 1;
  SelectPage(Pnum );
end;

procedure TQRXStandardViewer.Image1MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
   cname, ctext : string;
   rec : integer;
begin
     cname := FQRXDocument.GetControlFromPosition( x, y, cText, rec );
     if (trim(cname) <> '') then
     begin
          FQRXDocument.FireEvent( etControlClick, cName, cText, rec+1);
          exit;
     end;
     cname := FQRXDocument.GetBandFromPosition( x, y, cText, rec );
     if (trim(cname) <> '') then
          FQRXDocument.FireEvent( etBandClick, cName, cText, rec);

end;

procedure TQRXStandardViewer.Image1MouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
var
   cname, ctext : string;
   rec : integer;
begin
     cname := FQRXDocument.GetControlFromPosition( x, y, cText, rec );
     if (trim(cname) <> '') then
     begin
          statusbar.Panels[3].Text := FQRXDocument.gethint(cName);
          FQRXDocument.FireEvent( etMouseOver, cName, cText, rec+1);
     end
     else
     begin
         statusbar.Panels[3].Text := '';
         FQRXDocument.FireEvent( etMouseOut, cName, cText, rec);
     end;
end;

procedure TQRXStandardViewer.Splitter2Moved(Sender: TObject);
begin
{
    case FZoomstate of
        zs100, zsOther : SelectPage(pageNumber);
        zsToWidth: ZoomToWidthClick( self);
        zsToHeight : ZoomToFitClick( self);
    end;
    }
end;

procedure TQRXStandardViewer.FormActivate(Sender: TObject);
begin
     if self.WindowState=wsMaximized then exit;
     if doneActivate then exit;
     doneActivate := true;
     self.left := FInitLeft;
     self.top := FInitTop;
end;

procedure TQRXStandardViewer.SearchResultBoxClick(Sender: TObject);
var
    k, Y, pageht, screenht, scrollPercent : integer;
    zoom : extended;
    pItem : TPageitem;
begin
     k := self.SearchResultBox.ItemIndex;
     if k >= 0 then
     begin
         pItem := TPageitem( SearchResultBox.items.objects[k]);
         zoom := FQRXDocument.GetZoom;
         Y := round( mmToPix * pItem.ypos *  zoom / 100.0);
         pageht := round( mmToPix * FQRXDocument.pageheight *  zoom / 100.0);
         screenht := scrollbox1.Height;
         selectPage( pItem.DBRecord + 1 );
         scrollPercent := round( 150.0 * (Y - screenht)/pageht);
         if scrollPercent > 1 then
         begin
             self.ScrollBox1.VertScrollBar.Position := scrollPercent;
         end;
     end;
end;

end.



