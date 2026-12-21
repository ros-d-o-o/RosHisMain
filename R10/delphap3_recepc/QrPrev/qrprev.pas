{ :::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::
  :: QuickReport 4.0 for Delphi and C++Builder               ::
  ::                                                         ::
  :: QRPREV.PAS - QUICKREPORT STANDARD PREVIEW FORM          ::
  ::                                                         ::
  :: Copyright (c) 2007 QBS Software                         ::
  :: All Rights Reserved                                     ::
  ::                                                         ::
  :: http://www.qusoft.com                                   ::
  :: 5/12/2003  new preview for 4                            ::
  :: 24/03/2005  duplex fixed when PrintMetafileFrom= true   ::
  :: 3/8/05   added page jump to search tab                  ::
  ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: }

{$I QRDEFS.INC}

unit QRPrev;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, StdCtrls, Buttons, QRPrntr,
  // {$IFDEF JEZIKSLO ,{$ELSE }QR4const, {$ENDIF}
 QRExtra, ComCtrls, ToolWin, QR4const_SLO,
  Menus, ImgList, Grids, printers,
  RzButton, RzPanel, RzBmpBtn, RzCmboBx, qrexport, QRPDFFilt, qrwebfilt,
  FloatingWindow, RzRadChk, Mask, RzEdit, RzPrgres, RzStatus, RzTabs,
  cxGraphics, cxControls, 
  dxRibbonSkins, dxSkinscxPCPainter, cxPCdxBarPopupMenu,
  cxContainer, cxEdit, dxSkinsdxBarPainter, dxBar, cxMaskEdit, cxDropDownEdit,
  cxCalc, cxCheckBox, cxTextEdit, cxButtons, cxGroupBox, cxPC, cxClasses,
  dxRibbon, cxSplitter, cxLookAndFeels, cxLookAndFeelPainters, dxSkinsCore,
  dxBarBuiltInMenu, System.ImageList;

type
  TQRStandardPreview = class(TForm)
    Images: TImageList;
    PrintDialog1: TPrintDialog;
    ImageList1: TImageList;
    RzStatusBar1: TRzStatusBar;
    strani: TRzStatusPane;
    status: TRzStatusPane;
    progres: TRzProgressBar;
    searchpanel: TROS_L_okno;
    Label1: TLabel;
    PopupMenu1: TPopupMenu;
    XLS1: TMenuItem;
    CSV1: TMenuItem;
    PopupMenu2: TPopupMenu;
    Prejnjastran1: TMenuItem;
    Naslednjastran1: TMenuItem;
    Pojdinastran1: TMenuItem;
    Iskanje1: TMenuItem;
    Nastavitiskalnik1: TMenuItem;
    Izhod1: TMenuItem;
    toolbar: TdxBarManager;
    toolbarBar1: TdxBar;
    toolbarBar2: TdxBar;
    toolbarBar3: TdxBar;
    toolbarBar4: TdxBar;
    toolbarBar5: TdxBar;
    toolbarBar6: TdxBar;
    dxBarSubItem1: TdxBarSubItem;
    ZoomFit: TdxBarButton;
    Zoom100: TdxBarButton;
    ZoomToWidth: TdxBarButton;
    zoom: TdxBarCombo;
    FirstPage: TdxBarButton;
    PreviousPage: TdxBarButton;
    LastPage: TdxBarButton;
    nextPage: TdxBarButton;
    GotoPageButton: TdxBarButton;
    FindButton: TdxBarButton;
    PrintSetup: TdxBarButton;
    Print: TdxBarButton;
    SaveReport: TdxBarButton;
    bhtml: TdxBarButton;
    LoadReport: TdxBarButton;
    bpdf: TdxBarButton;
    brtf: TdxBarButton;
    bxls: TdxBarSubItem;
    dxBarSubItem3: TdxBarSubItem;
    dxBarButton17: TdxBarButton;
    dxBarButton18: TdxBarButton;
    dxBarButton19: TdxBarButton;
    ExitButton: TdxBarLargeButton;
    dxBarButton1: TdxBarButton;
    dxBarButton2: TdxBarButton;
    RzBitBtn1: TcxButton;
    RzBitBtn2: TcxButton;
    Edit1: TcxTextEdit;
    CheckBox1: TcxCheckBox;
    xpc: TPanel;
    tabs: TcxPageControl;
    TabThumbs: TcxTabSheet;
    ThumbGrid: TDrawGrid;
    TabSearchResult: TcxTabSheet;
    SearchResultBox: TListBox;
    GroupBox1: TcxGroupBox;
    SearchTextLabel: TLabel;
    bzp: TRzBmpButton;
    bto: TRzBmpButton;
    dxBarButton3: TdxBarButton;
    naszam: TROS_L_okno;
    Label2: TLabel;
    cxButton1: TcxButton;
    cxButton2: TcxButton;
    Label3: TLabel;
    zz: TcxCalcEdit;
    zl: TcxCalcEdit;
    sprogres: TRzProgressBar;
    Panel1: TPanel;
    QRPreview: TQRPreview;
    spl: TcxSplitter;
    Tiskaj1: TMenuItem;
    k: TTimer;
    procedure cxButton2Click(Sender: TObject);
    procedure cxButton1Click(Sender: TObject);
    procedure dxBarButton3Click(Sender: TObject);
    procedure LoadReportClick(Sender: TObject);
    procedure splMoved(Sender: TObject);
    procedure XLS1Click(Sender: TObject);
    procedure CSV1Click(Sender: TObject);
    procedure QRPreviewClick(Sender: TObject);
    procedure searchpanelShow(Sender: TObject);
    procedure RzBitBtn2Click(Sender: TObject);
    procedure RzBitBtn1Click(Sender: TObject);
    procedure QRPreviewResize(Sender: TObject);
    procedure QRPreviewMouseWheelUp(Sender: TObject; Shift: TShiftState;
      MousePos: TPoint; var Handled: Boolean);
    procedure QRPreviewMouseWheelDown(Sender: TObject; Shift: TShiftState;
      MousePos: TPoint; var Handled: Boolean);
    procedure FormShow(Sender: TObject);
    procedure brtfClick(Sender: TObject);
    procedure bpdfClick(Sender: TObject);
    procedure bhtmlClick(Sender: TObject);
    procedure zoomChange(Sender: TObject);
    procedure bzpClick(Sender: TObject);
    procedure btoClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure ZoomToFitClick(Sender: TObject);
    procedure ZoomTo100Click(Sender: TObject);
    procedure ZoomToWidthClick(Sender: TObject);
    procedure FirstPageClick(Sender: TObject);
    procedure PrevPageClick(Sender: TObject);
    procedure NextPageClick(Sender: TObject);
    procedure LastPageClick(Sender: TObject);
    procedure PrintClick(Sender: TObject);
    procedure ExitClick(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure SaveClick(Sender: TObject);
    procedure PrintSetupClick(Sender: TObject);
    procedure LoadClick(Sender: TObject);
    procedure QRPreviewPageAvailable(Sender: TObject; PageNum: Integer);
    procedure QRPreviewProgressUpdate(Sender: TObject; Progress: Integer);
    procedure FormCreate(Sender: TObject);
    procedure QRPreviewHyperlink(Sender: TObject; EventType:
      TQRHyperlinkEventType; Link: string; var Handled: Boolean);
    procedure OutlineViewChange(Sender: TObject; Node: TTreeNode);
    procedure ThumbGridDrawCell(Sender: TObject; ACol, ARow: Integer; ARect:
      TRect; State: TGridDrawState);
    procedure ThumbGridSelectCell(Sender: TObject; ACol, ARow: Integer; var
      CanSelect: Boolean);
    procedure FindButtonClick(Sender: TObject);
    procedure GotoPageButtonClick(Sender: TObject);
    procedure SearchResultBoxClick(Sender: TObject);
    procedure kTimer(Sender: TObject);
  private
    FQRPrinter: TQRPrinter;
    FReportOrientation: TPrinterOrientation;
    Gauge: TProgressBar;
    LastProgress: integer;
    ThumbFontHeight,
      ThumbDrawHeight,
      ThumbDrawWidth,
      ThumbTopMargin,
      ThumbLeftMargin: integer;
    ShowThumbs, ShowSearch: boolean;
    InitZoom: TQRZoomstate;
  public
  tabindex:Integer;
  
    constructor CreatePreview(AOwner: TComponent; aQRPrinter: TQRPrinter);
      virtual;
    procedure Show;
    procedure UpdateInfo;
    procedure SelectPage(aPageNumber: integer);
    procedure ResizeThumb(Sender: TObject);
    function GetTextSearch(var MatchCase: boolean; var AText: string): boolean;
    property QRPrinter: TQRPrinter read FQRPrinter write FQRPrinter;
    procedure nastaviexport();

  end;

  TResizeGrid = class(TDrawGrid)
  public
    property OnResize;
  end;

implementation

uses
  qrsearchdlg, quickrpt;
var
  ThumbUpdating: boolean;
  ReportTitle: string;
  Cancel: boolean;
  //  QRSearch;
{$R *.DFM}

  // amended procedure - if initZoom is Other, then the zoom factor is
  // set to the quickreps design Zoom property.

constructor TQRStandardPreview.CreatePreview(AOwner: TComponent; aQRPrinter:
  TQRPrinter);
var
  localZoom: integer; //ZOOM FIX
begin
  inherited Create(AOwner);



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
  bhtml.Hint := sqrHTMLHint;
  bpdf.Hint := sqrPDFHint;
  brtf.Hint := sqrRTFHint;
  bxls.Hint := sqrXLSHint;

  QRPrinter := aQRPrinter;



  if qrprinter.parentreport is TCustomquickrep then
  begin

    FormStyle := TCustomquickrep(qrprinter.ParentReport).PrevFormstyle;
    width := TCustomquickrep(qrprinter.ParentReport).PreviewWidth;
    height := TCustomquickrep(qrprinter.ParentReport).Previewheight;
    WindowState := TCustomquickrep(qrprinter.ParentReport).PreviewInitialState;
    ShowThumbs := TCustomquickrep(qrprinter.ParentReport).PrevShowThumbs;
    ShowSearch := TCustomquickrep(qrprinter.ParentReport).PrevShowSearch;
    InitZoom := TCustomquickrep(qrprinter.ParentReport).PrevInitialZoom;
    reportTitle := TCustomquickrep(qrprinter.ParentReport).ReportTitle;
    QRPrinter.Title := reportTitle;
    FReportOrientation :=
      TCustomquickrep(qrprinter.ParentReport).Page.Orientation;
    localZoom := TCustomquickrep(qrprinter.ParentReport).zoom; // ZOOM FIX
  end
  else
  begin // this should never happen
    WindowState := wsMaximized;
    ShowThumbs := true;
    ShowSearch := true;
    localZoom := 100; // ZOOM FIX
  end;
  QRPreview.QRPrinter := aQRPrinter;
  QRPreview.QRPrinter.Orientation := FReportOrientation;
  if (QRPrinter <> nil) and (QRPrinter.Title <> '') then
    Caption := sqrPreviewWindowCaption + QRPrinter.Title;
  Gauge := TProgressBar.Create(Self);
  Gauge.Top := 2;
  Gauge.Left := 2;
  Gauge.Height := 10;
  Gauge.Width := 100;
  LastProgress := 0;
  // qrprinter.load -> qrprinter.preview grid bug fix
 // Tabs.Visible := ShowThumbs or ShowSearch;
  Tabs.Visible := False;
  try
    // if Tabs.Visible and (QRPrinter.PageCount > 0) then

    if QRPrinter.PageCount > 0 then
      ThumbGrid.RowCount := QRPrinter.PageCount;

    //  if Tabs.Visible then TabThumbs.TabVisible := ShowThumbs;
      //gumb za iskanje je vedno viden
      //findButton.visible := ShowSearch;
    TabThumbs.TabVisible := True;
    findButton.Enabled := True;

    //
  //  if not ShowSearch and Tabs.Visible then
   // begin
    TabSearchResult.TabVisible := True;
    //  findButton.Visible := false;
  // end;
  except

  end;
  if InitZoom = QRZoomtofit then
  begin
    QRPreview.ZoomToFit;
    ZoomFit.Down := true;
  end
  else if InitZoom = QRZoomtowidth then
  begin
    QRPreview.ZoomToWidth;
    ZoomToWidth.Down := true;
  end
  else
  begin
    QRPreview.Zoom := localZoom; // ZOOM FIX
    QRPreview.UpdateZoom;
    Zoom100.Down := true;
  end;
  if qrprinter.status = mpFinished then
    Print.Enabled := true;
end;

//dodal branko  vklopim gumbe za izvoz po potrebi,klièem v Onshow proceduri

procedure TQRStandardPreview.nastaviexport();
var
  filtri: string;
begin
//  if qrprinter.nastavljeno then
//  begin
//    bpdf.Enabled := qrprinter.pdf;
//    bxls.Enabled := qrprinter.xls;
//    bhtml.Enabled := qrprinter.html;
//    brtf.Enabled := qrprinter.rtf;
//  end
//  else if not qrprinter.nastavljeno then
//  begin
    filtri := QRExportFilterLibrary.SaveDialogFilterString;
    if POS('PDF', filtri) > 0 then
      bpdf.Enabled := True;
    if POS('XLS', filtri) > 0 then
      bxls.Enabled := true;
    if POS('HTML', filtri) > 0 then
      bhtml.Enabled := TRue;
    if POS('RTF', filtri) > 0 then
      brtf.Enabled := TRue;
//  end;
  if not bpdf.Enabled then
    bpdf.ImageIndex := 29;
  if not bxls.Enabled then
    bxls.ImageIndex := 28;
  if not bhtml.Enabled then
    bhtml.ImageIndex := 30;
  if not brtf.Enabled then
    brtf.ImageIndex := 31;

end;

procedure TQRStandardPreview.FormClose(Sender: TObject; var Action:
  TCloseAction);
begin

  QRPrinter.ClosePreview(Self);
try
application.ProcessMessages;
except
end;
Action := caFree;
end;

procedure TQRStandardPreview.UpdateInfo;
begin
  Strani.Caption := SqrPage + ' ' + IntToStr(QRPreview.PageNumber) + ' ' +
    SqrOf + ' ' + IntToStr(QRPreview.QRPrinter.PageCount);

  Status.Caption := ReportTitle;

end;

procedure TQRStandardPreview.ZoomToFitClick(Sender: TObject);
begin
  Application.ProcessMessages;
  QRPreview.ZoomToFit;
end;

procedure TQRStandardPreview.ZoomTo100Click(Sender: TObject);
begin
  Application.ProcessMessages;
  QRPreview.Zoom := 100;
  QRPreview.UpdateZoom;
end;

procedure TQRStandardPreview.ZoomToWidthClick(Sender: TObject);
begin
  Application.ProcessMessages;
  QRPreview.ZoomToWidth;
end;

procedure TQRStandardPreview.SelectPage(aPageNumber: integer);
begin
  QRPreview.PageNumber := APageNumber;
  UpdateInfo;
  // set thumb row
  if (aPagenumber > 0) and (aPagenumber <= QRPrinter.PageCount) then
  begin
    ThumbUpdating := true;
    ThumbGrid.Row := APageNumber - 1;
    ThumbUpdating := false;
  end;
end;

procedure TQRStandardPreview.FirstPageClick(Sender: TObject);
begin
  SelectPage(1)
end;

procedure TQRStandardPreview.PrevPageClick(Sender: TObject);
begin
  SelectPage(QRPreview.PageNumber - 1);
end;

procedure TQRStandardPreview.NextPageClick(Sender: TObject);
begin
  SelectPage(QRPreview.PageNumber + 1);
end;

procedure TQRStandardPreview.LastPageClick(Sender: TObject);
begin
  SelectPage(QRPrinter.PageCount);
end;

procedure TQRStandardPreview.PrintClick(Sender: TObject);
begin
   print.Enabled:=false;
  //qrprinter.aPrinterSettings.ApplySettings;
     //--
   //  printer.Orientation:=qrprinter.Orientation;
  //TCustomquickrep(qrprinter.ParentReport).UserPrinterSettings.Orientation:= qrprinter.Orientation;
  //TCustomquickrep(qrprinter.ParentReport).UserPrinterSettings.ApplySettings(qrprinter);
     //**
  if PrintMetafileFromPreview or (not (qrprinter.ParentReport is TQuickRep))
    then
    QRPrinter.Print
  else
  begin
    qrprinter.aPrinterSettings.ApplySettings;
    // TQuickRep(qrprinter.ParentReport).PrinterSettings.Assign();
    TQuickRep(qrprinter.ParentReport).print;

  end;
   print.Enabled:=true;  
end;

procedure TQRStandardPreview.ExitClick(Sender: TObject);
begin
  Close;
end;

procedure TQRStandardPreview.FormResize(Sender: TObject);
begin
  QRPreview.UpdateZoom;
  zoom.Text := IntToStr(QRpreview.Zoom);
end;

procedure TQRStandardPreview.Show;
begin
  inherited Show;
  UpdateInfo;
end;

procedure TQRStandardPreview.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_Next: if Shift = [ssCtrl] then
        LastPageClick(Self)
      else
        NextPageClick(Self);
    VK_Prior: if Shift = [ssCtrl] then
        FirstPageClick(Self)
      else
        PrevPageClick(Self);
    VK_Home: FirstPageClick(Self);
    VK_End: LastPageClick(Self);
    VK_Escape: ExitClick(self);
    vk_down:
      begin
        if ((QRPreview.VertScrollBar.Position +
          QRPreview.VertScrollBar.Increment) < (QRPreview.VertScrollBar.Range -
          QRPreview.Height)) then
          QRPreview.VertScrollBar.Position := QRPreview.VertScrollBar.Position +
            QRPreview.VertScrollBar.Increment
        else
          NextPageClick(Self);
      end;
    vk_up:
      begin
        if (QRPreview.VertScrollBar.Position - QRPreview.VertScrollBar.Increment)
          > 0 then
          QRPreview.VertScrollBar.Position := QRPreview.VertScrollBar.Position -
            QRPreview.VertScrollBar.Increment
        else
        begin
          PrevPageClick(Self);
          QRPreview.VertScrollBar.Position := (QRPreview.VertScrollBar.Range -
            QRPreview.Height) - QRPreview.VertScrollBar.Increment;
        end;
      end;
  end;
end;

procedure TQRStandardPreview.SaveClick(Sender: TObject);
var
  aExportFilter: TQRExportFilter;
begin
  aExportFilter := nil;
  with TSaveDialog.Create(Application) do
  try
    Title := SqrSaveReport;
    Filter := QRExportFilterLibrary.SaveDialogFilterString;
    DefaultExt := cQRPDefaultExt;
    // next line is the new one
    Options := [ofOverwritePrompt];
    if Execute then
    begin
      if FilterIndex = 1 then
        QRPrinter.Save(Filename)
      else
      begin
        try
          aExportFilter := TQRExportFilterLibraryEntry(
            QRExportFilterLibrary.Filters[FilterIndex -
            2]).ExportFilterClass.Create(Filename);
          QRPrinter.ExportToFilter(aExportFilter);
        finally
          aExportFilter.Free
        end
      end
    end;
  finally
    Free;
  end;
end;

procedure StandardSetup;
begin
end;

procedure TQRStandardPreview.PrintSetupClick(Sender: TObject);
var
  prep: TCustomquickrep;
begin
  if TCustomquickrep(qrprinter.ParentReport).ParentComposite <> nil then
  begin
    prep := TCustomquickrep(qrprinter.ParentReport);
    TCustomQuickrep(QRPrinter.ParentReport).PrinterSetup;
    qrprinter.PrinterIndex := prep.PrinterSettings.printerindex;
    // 8/02/05
    TQRCompositeReport(prep.ParentComposite).PrinterSettings.PrinterIndex :=
      prep.UserPrinterSettings.PrinterIndex;
    TQRCompositeReport(prep.ParentComposite).PrinterSettings.FirstPage :=
      prep.UserPrinterSettings.FirstPage;
    TQRCompositeReport(prep.ParentComposite).PrinterSettings.LastPage :=
      prep.UserPrinterSettings.LastPage;
    TQRCompositeReport(prep.ParentComposite).PrinterSettings.OutputBin :=
      TQRBin(prep.UserPrinterSettings.CustomBinCode);
    TQRCompositeReport(prep.ParentComposite).PrinterSettings.Collate :=
      prep.UserPrinterSettings.Collate;
    TQRCompositeReport(prep.ParentComposite).PrinterSettings.ColorOption :=
      prep.UserPrinterSettings.ColorOption;
    TQRCompositeReport(prep.ParentComposite).PrinterSettings.PrintQuality :=
      prep.UserPrinterSettings.PrintQuality;
    TQRCompositeReport(prep.ParentComposite).PrinterSettings.Copies :=
      prep.UserPrinterSettings.Copies;
    TQRCompositeReport(prep.ParentComposite).printerSettings.Duplex :=
      prep.UserPrinterSettings.ExtendedDuplex = 1;
    TQRCompositeReport(prep.ParentComposite).PrinterSettings.CustomBinCode :=
      prep.UserPrinterSettings.CustomBinCode;
    TQRCompositeReport(prep.ParentComposite).PrinterSettings.UseCustomBinCode :=
      prep.PrinterSettings.UseCustomBinCode;
    TQRCompositeReport(prep.ParentComposite).PrinterSettings.Duplex :=
      prep.UserPrinterSettings.Duplex;
    QRPrinter.aPrinterSettings.OutputBin :=
      TQRBin(prep.UserPrinterSettings.CustomBinCode);
    QRPrinter.aPrinterSettings.Collate := prep.UserPrinterSettings.Collate;
    QRPrinter.aPrinterSettings.ColorOption :=
      prep.UserPrinterSettings.ColorOption;
    QRPrinter.aPrinterSettings.PrintQuality :=
      prep.UserPrinterSettings.PrintQuality;
    QRPrinter.aPrinterSettings.Copies := prep.UserPrinterSettings.Copies;
    QRPrinter.aPrinterSettings.Duplex := prep.UserPrinterSettings.ExtendedDuplex
      = 1;
    QRPrinter.aPrinterSettings.CustomBinCode :=
      prep.UserPrinterSettings.CustomBinCode;
    QRPrinter.aPrinterSettings.UseCustomBinCode :=
      prep.PrinterSettings.UseCustomBinCode;
    QRPrinter.LastPage := prep.UserPrinterSettings.LastPage;
    QRPrinter.FirstPage := prep.UserPrinterSettings.FirstPage;
    QRPrinter.aPrinterSettings.Duplex := prep.UserPrinterSettings.Duplex;
    QRPrinter.aPrinterSettings.ExtendedDuplex :=
      prep.UserPrinterSettings.ExtendedDuplex;
    QRPrinter.aPrinterSettings.UseExtendedDuplex :=
      prep.UserPrinterSettings.UseExtendedDuplex;
    exit;
  end;
  if qrprinter.ParentReport is TCustomquickrep then
  begin
    TCustomQuickrep(QRPrinter.ParentReport).PrinterSetup;
    prep := TCustomquickrep(qrprinter.ParentReport);
    qrprinter.PrinterIndex := prep.PrinterSettings.printerindex;
    QRPrinter.aPrinterSettings.OutputBin :=
      TQRBin(prep.UserPrinterSettings.CustomBinCode);
    QRPrinter.aPrinterSettings.Collate := prep.UserPrinterSettings.Collate;
    QRPrinter.aPrinterSettings.ColorOption :=
      prep.UserPrinterSettings.ColorOption;
    QRPrinter.aPrinterSettings.PrintQuality :=
      prep.UserPrinterSettings.PrintQuality;
    QRPrinter.aPrinterSettings.Copies := prep.UserPrinterSettings.Copies;
    QRPrinter.aPrinterSettings.Duplex := prep.UserPrinterSettings.ExtendedDuplex
      = 1;
    QRPrinter.aPrinterSettings.CustomBinCode :=
      prep.UserPrinterSettings.CustomBinCode;
    QRPrinter.aPrinterSettings.UseCustomBinCode :=
      prep.PrinterSettings.UseCustomBinCode;
    QRPrinter.LastPage := prep.UserPrinterSettings.LastPage;
    QRPrinter.FirstPage := prep.UserPrinterSettings.FirstPage;
    QRPrinter.aPrinterSettings.Duplex := prep.UserPrinterSettings.Duplex;
    QRPrinter.aPrinterSettings.ExtendedDuplex :=
      prep.UserPrinterSettings.ExtendedDuplex;
    QRPrinter.aPrinterSettings.UseExtendedDuplex :=
      prep.UserPrinterSettings.UseExtendedDuplex;

    if not PrintMetafileFromPreview then
    begin
      // set the quickrep settings
      prep.PrinterSettings.PrinterIndex :=
        prep.UserPrinterSettings.PrinterIndex;
      prep.PrinterSettings.OutputBin :=
        TQRBin(prep.UserPrinterSettings.CustomBinCode);
      prep.PrinterSettings.Copies := prep.UserPrinterSettings.Copies;
      prep.PrinterSettings.Duplex := prep.UserPrinterSettings.Duplex;
      prep.PrinterSettings.FirstPage := prep.UserPrinterSettings.FirstPage;
      prep.PrinterSettings.LastPage := prep.UserPrinterSettings.LastPage;
      prep.PrinterSettings.UseStandardprinter :=
        prep.UserPrinterSettings.UseStandardprinter;
      prep.PrinterSettings.UseCustomBinCode :=
        prep.UserPrinterSettings.UseCustomBinCode;
      prep.PrinterSettings.CustomBinCode :=
        prep.UserPrinterSettings.CustomBinCode;
      prep.PrinterSettings.ExtendedDuplex :=
        prep.UserPrinterSettings.ExtendedDuplex;
      prep.PrinterSettings.UseExtendedDuplex :=
        prep.UserPrinterSettings.UseExtendedDuplex;
      prep.PrinterSettings.UseCustomPaperCode :=
        prep.UserPrinterSettings.UseCustomPaperCode;
      prep.PrinterSettings.CustomPaperCode :=
        prep.UserPrinterSettings.CustomPaperCode;
      prep.PrinterSettings.MemoryLimit := prep.UserPrinterSettings.MemoryLimit;
      prep.PrinterSettings.PrintQuality :=
        prep.UserPrinterSettings.PrintQuality;
      prep.PrinterSettings.Collate := prep.UserPrinterSettings.Collate;
      prep.PrinterSettings.ColorOption := prep.UserPrinterSettings.ColorOption;
      prep.PrinterSettings.Orientation := prep.UserPrinterSettings.Orientation;
      prep.PrinterSettings.PaperSize := prep.UserPrinterSettings.PaperSize;
    end;
  end;
end;

procedure TQRStandardPreview.LoadClick(Sender: TObject);
begin
  with TOpenDialog.Create(Application) do
  try
    Title := SqrLoadReport;
    Filter := SqrQRFile + ' (*.' + cQRPDefaultExt + ')|*.' + cqrpDefaultExt;
    if Execute then
      if FileExists(FileName) then
      begin
        QRPrinter.Load(Filename);
        reportTitle := filename;
        QRPreview.PageNumber := 1;
        QRPreview.PreviewImage.PageNumber := 1;
        // fix orientation bug.
        FReportOrientation := QRPrinter.Orientation;
        qrpreview.UpdateZoom;
        // have to reset the thumbs with this call
        QRPreviewPageAvailable(self, 1);
        thumbGrid.Row := 0;
        //PrintSetup.Enabled := False;
        PrintMetafileFromPreview := true;
        Print.Enabled := true;
      end
      else
        ShowMessage(SqrFileNotExist);
  finally
    free;
  end;
end;

procedure TQRStandardPreview.QRPreviewPageAvailable(Sender: TObject; PageNum:
  Integer);
begin
  UpdateInfo;
  ThumbGrid.RowCount := QRPrinter.PageCount;
  ThumbGrid.Invalidate;
  if qrprinter.status = mpFinished then
  begin
    PrintSetup.Enabled := true;
//    Print.Enabled := true;
  end;
end;

procedure TQRStandardPreview.QRPreviewProgressUpdate(Sender: TObject; Progress:
  Integer);
begin
  k.Enabled:=false;
  if progress=100 then
    Print.Enabled := true
  else
    print.Enabled := false;

  if Progress >= LastProgress + 5 then
  begin
    progres.Percent := Progress;
    LastProgress := Progress;
  end;
  if (Progress = 0) or (Progress = 100) then
    progres.Percent := 0;

  k.Enabled:=true;
end;

procedure TQRStandardPreview.FormCreate(Sender: TObject);
begin
  HorzScrollbar.Tracking := true;
  VertScrollbar.Tracking := true;
  TResizeGrid(ThumbGrid).OnResize := ResizeThumb;

 

end;

procedure TQRStandardPreview.QRPreviewHyperlink(Sender: TObject;
  EventType: TQRHyperlinkEventType; Link: string; var Handled: Boolean);
begin
  Status.Caption := Link;
end;

procedure TQRStandardPreview.OutlineViewChange(Sender: TObject; Node:
  TTreeNode);
var
  NewPage: integer;
  ARect: TRect;
begin
  //QRPrinter.PageList.QROutline.FindPosition(Node, ARect, NewPage);
  if NewPage > 0 then
  begin
    QRPreview.PageNumber := NewPage;
    UpdateInfo;
  end;
end;

procedure TQRStandardPreview.ResizeThumb(Sender: TObject);
begin
  ThumbFontHeight := ThumbGrid.Canvas.TextHeight('P');
  ThumbGrid.DefaultColWidth := ThumbGrid.Width - 4;
  if FReportOrientation = poPortrait then
  begin
    ThumbDrawWidth := Round((ThumbGrid.DefaultColWidth - 20));
    ThumbDrawHeight := Round((ThumbDrawWidth / QRPrinter.PaperWidth) *
      QRPrinter.PaperLength - ThumbFontHeight);
  end
  else
  begin
    ThumbDrawWidth := Round((ThumbGrid.DefaultColWidth - 20));
    ThumbDrawHeight := Round((ThumbDrawWidth / QRPrinter.PaperLength) *
      QRPrinter.PaperWidth - ThumbFontHeight);
  end;

  ThumbGrid.DefaultRowHeight := ThumbDrawHeight;
  ThumbLeftMargin := Round((ThumbGrid.DefaultColWidth - ThumbDrawWidth) / 2);
  ThumbTopMargin := Round((ThumbGrid.DefaultRowHeight - ThumbDrawHeight) / 2);
end;

procedure TQRStandardPreview.ThumbGridDrawCell(Sender: TObject; ACol, ARow:
  Integer; ARect: TRect; State: TGridDrawState);
var
  APage: TMetafile;
begin
  APage := QRPrinter.GetPage(ARow + 1);
  if APage <> nil then
    PaintPageToCanvas(APage, ThumbGrid.Canvas, Rect(ARect.Left +
      ThumbLeftMargin, ARect.Top + 10,
      ARect.Right - 30, ARect.Bottom - 10), true);
  ThumbGrid.Canvas.Brush.Color := clBtnFace;
  ThumbGrid.Canvas.Textout(ARect.Left, ARect.Top, IntToStr(ARow + 1));
  APage.Free;
end;

procedure TQRStandardPreview.ThumbGridSelectCell(Sender: TObject; ACol, ARow:
  Integer; var CanSelect: Boolean);
begin
  if ThumbUpdating then
    exit;
  QRPreview.PageNumber := ARow + 1;
  UpdateInfo;
end;
//spremenjen dialog v floatpanel!!!

function TQRStandardPreview.GetTextSearch(var MatchCase: boolean; var AText:
  string): boolean;
//var
 //   SrchDlg : TSearchDlg;
begin
  //AText := '';
 // SrchDlg := TSearchDlg.Create( self);
//  srchDlg.ShowModal;
 // if srchDlg.cancel then
//  begin
 //      SrchDlg.Free;
 //      exit;
 // end;
  searchpanel.Show;

  // AText:=Edit1.Text;
  // MatchCase := CheckBox1.Checked;
end;

procedure TQRStandardPreview.FindButtonClick(Sender: TObject);
//var
//  FindStr : string;
//  MatchCase : boolean;
//  I : integer;
//  APage : TMetafile;
begin

  searchpanel.Show;

  //  MatchCase:=Edit1.Text;
  //  FindStr := CheckBox1.Checked;
  //
  //  //if GetTextSearch(MatchCase, FindStr) then
  //  //begin
  //    SearchResultBox.Enabled := true;
  //    SearchTextLabel.Caption := FindStr;
  //    SearchResultBox.Items.Clear;
  //    for I := 1 to QRPrinter.PageCount do
  //    begin
  //       APage := QRPrinter.GetPage(I);
  //       try
  //           if StrInMetafile(FindStr, APage, MatchCase) then
  //             SearchResultBox.Items.AddObject(sqrPage+' ' + IntToStr(I),TObject(i));
  //       finally
  //         APage.Free;
  //       end;
  //    end;
  //    if SearchResultBox.Items.Count = 0 then
  //    begin
  //      SearchResultBox.Items.Add(sqrSearchNoResult);
  //      SearchResultBox.Enabled := false;
  //    end;
    //end;
end;

procedure TQRStandardPreview.GotoPageButtonClick(Sender: TObject);
var
  Pnum, K: integer;
  PNStr: string;
  CaptionStr: string;
begin
  CaptionStr := format(SqrGotoPage, [QRPrinter.PageCount]);
  PNStr := format('%d', [QRPreview.PageNumber]);
  InputQuery(CaptionStr, sqrGoPage, PNStr);
  val(PNStr, Pnum, K);
  if (Pnum < 1) or (Pnum > QRPrinter.PageCount) then
    Pnum := 1;
  SelectPage(Pnum);
end;

procedure TQRStandardPreview.kTimer(Sender: TObject);
begin
  print.Enabled:=true;
  k.Enabled:=false;
end;

procedure TQRStandardPreview.SearchResultBoxClick(Sender: TObject);
var
  Page: Integer;
begin
  with SearchResultBox do
    if ItemIndex >= 0 then
      Page := Integer(Items.Objects[ItemIndex])
    else
      Page := 1;
  if (Page < 1) or (Page > QRPrinter.PageCount) then
    Page := 1;
  SelectPage(Page);

end;

procedure TQRStandardPreview.btoClick(Sender: TObject);
begin

  tabs.Visible := True;
  spl.Visible:=True;
  xpc.width := 217;
  bzp.Visible := true;
  bto.Visible := False;
  QRPreview.ZoomToWidth;
  zoom.Text := IntToStr(QRpreview.Zoom);
end;

procedure TQRStandardPreview.bzpClick(Sender: TObject);
begin
  xpc.width := 17;
  tabs.Visible := False;
  spl.Visible:=False;
  bto.Visible := True;
  bzp.Visible := False;
  QRPreview.ZoomToWidth;
  zoom.Text := IntToStr(QRpreview.Zoom);
end;

procedure TQRStandardPreview.zoomChange(Sender: TObject);
begin
  if zoom.Text <> '' then
  begin
    Application.ProcessMessages;
    QRPreview.Zoom := StrToInt(zoom.Text);
    QRPreview.UpdateZoom;
  end;
end;

procedure TQRStandardPreview.bhtmlClick(Sender: TObject);
var
  aExportFilter: TQRGHTMLDocumentFilter;
  pot, datoteka: string;
  i, poz: Integer;
begin
  try
    aExportFilter := nil;

    with TSaveDialog.Create(Application) do
    begin
      try
        if QRPrinter.Title = '' then
          Title := SqrSaveReport
        else
          Title := QRPrinter.Title;
        filename := Title + '.html';
        filter := '*.html';
        if Execute then
        begin

          aExportFilter := TQRGHTMLDocumentFilter.Create(filename);
          aExportFilter.MultiPage := True;
          aExportFilter.PageLinks := True;
          qrprinter.ExportToFilter(aExportFilter);

        end;
      finally
        if aExportFilter <> nil then
        begin
          aExportFilter.Free;
          aExportFilter := nil;
        end;
      end;
      Free;
    end;
  except
    Application.MessageBox('Napaka v izvozu datoteke!', 'NAPAKA', MB_ICONERROR
      or
      MB_OK);
  end;
end;

procedure TQRStandardPreview.bpdfClick(Sender: TObject);
var
  aExportFilter: TQRPDFDocumentFilter;
  FileExt: string;
begin
  try
    aExportFilter := nil;
    with TSaveDialog.Create(Application) do
    try
      if QRPrinter.Title = '' then
        Title := SqrSaveReport
      else
        Title := QRPrinter.Title;

      filename := Title + '.pdf';
      filter := '*.pdf';
      if Execute then
      begin
        try
          aExportFilter := TQRPDFDocumentFilter.Create(Filename);
          QRPrinter.ExportToFilter(aExportFilter);
        finally
          aExportFilter.Free
        end
      end
    finally
      Free;
    end;
  except
    Application.MessageBox('Napaka v izvozu datoteke!', 'NAPAKA', MB_ICONERROR
      or
      MB_OK);
  end;
end;

procedure TQRStandardPreview.brtfClick(Sender: TObject);
var
  aExportFilter: TQRExportFilter;
  FileExt: string;
begin
  try
    aExportFilter := nil;
    with TSaveDialog.Create(Application) do
    try
      if QRPrinter.Title = '' then
        Title := SqrSaveReport
      else
        Title := QRPrinter.Title;

      filename := Title + '.rtf';
      filter := '*.rtf';
      if Execute then
      begin
        try
          aExportFilter := TQRRTFExportFilter.Create(filename);
          QRPrinter.ExportToFilter(aExportFilter);
        finally
          aExportFilter.Free
        end
      end
    finally
      Free;
    end;
  except
    Application.MessageBox('Napaka v izvozu datoteke!', 'NAPAKA', MB_ICONERROR
      or
      MB_OK);
  end;
end;

procedure TQRStandardPreview.FormShow(Sender: TObject);
begin
  nastaviexport();

  xpc.width := 17;
  tabs.Visible := False;

  bto.Visible := True;
  bzp.Visible := False;
 // QRPreview.ZoomToWidth;
   QRPreview.Zoom := 100;
  QRpreview.UpdateZoom;
  zoom.Text := IntToStr(QRpreview.Zoom);
  qrpreview.SetFocus;
end;

procedure TQRStandardPreview.QRPreviewMouseWheelDown(Sender: TObject;
  Shift: TShiftState; MousePos: TPoint; var Handled: Boolean);
begin
  qrpreview.VertScrollBar.Position := qrpreview.VertScrollBar.Position + 10;

end;

procedure TQRStandardPreview.QRPreviewMouseWheelUp(Sender: TObject;
  Shift: TShiftState; MousePos: TPoint; var Handled: Boolean);
begin
  qrpreview.VertScrollBar.Position := qrpreview.VertScrollBar.Position - 10;
end;

procedure TQRStandardPreview.QRPreviewResize(Sender: TObject);
begin
  QRPreview.UpdateZoom;
  zoom.Text := IntToSTR(QRPreview.Zoom);
end;

procedure TQRStandardPreview.RzBitBtn1Click(Sender: TObject);
begin
  //Cancel:=True;
  searchpanel.Hide;
end;

procedure TQRStandardPreview.RzBitBtn2Click(Sender: TObject);
var
  FindStr: string;
  MatchCase: boolean;
  I: integer;
  APage: TMetafile;
begin

  searchpanel.Show;

  FindStr := Edit1.Text;
  MatchCase := CheckBox1.Checked;
  SearchResultBox.Enabled := true;
  SearchTextLabel.Caption := FindStr;
  SearchResultBox.Items.Clear;
  sprogres.Visible := True;
  sprogres.TotalParts := QRPrinter.PageCount;
  sprogres.PartsComplete := 1;
  for I := 1 to QRPrinter.PageCount do
  begin
    APage := QRPrinter.GetPage(I);
    try
      if StrInMetafile(FindStr, APage, MatchCase) then
        SearchResultBox.Items.AddObject(sqrPage + ' ' + IntToStr(I),
          TObject(i));
    finally
      APage.Free;
    end;
    sprogres.PartsComplete := i;
  end;
  if SearchResultBox.Items.Count = 0 then
  begin
    SearchResultBox.Items.Add(sqrSearchNoResult);
    SearchResultBox.Enabled := false;
  end;
  sprogres.PartsComplete := 0;
  sprogres.Visible := False;
  searchpanel.Hide;
end;

procedure TQRStandardPreview.searchpanelShow(Sender: TObject);
begin
  label1.Caption := sqrSearchText;
  checkBox1.Caption := sqrMatchCase;
  RzBitBtn2.Caption := sqrSearchButtonCaption;
  RzBitBtn1.Caption := sqrCancel;
  caption := sqrSearchDialogCaption;
end;

procedure TQRStandardPreview.QRPreviewClick(Sender: TObject);
begin
  QRPreview.SetFocus;
end;

procedure TQRStandardPreview.CSV1Click(Sender: TObject);
var
  aExportFilter: TQRCommaSeparatedFilter;
  FileExt: string;
  x: TQRCSVFilter;
begin
  try
    aExportFilter := nil;
    with TSaveDialog.Create(Application) do
    try
      if QRPrinter.Title = '' then
        Title := SqrSaveReport
      else
        Title := QRPrinter.Title;
      filename := Title + '.csv';
      filter := '*.csv';
      if Execute then
      begin
        try
          x := TQRCSVFilter.Create(self);
          x.Separator := ';';
          aExportFilter := TQRCommaSeparatedFilter.Create(Filename);
          QRPrinter.ExportToFilter(aExportFilter);
        finally
          begin
            aExportFilter.Free;
            x.Free;
          end;
        end
      end
    finally
      Free;
    end;
  except
    Application.MessageBox('Napaka v izvozu datoteke!', 'NAPAKA', MB_ICONERROR
      or
      MB_OK);
  end;
end;

procedure TQRStandardPreview.XLS1Click(Sender: TObject);
var
  aExportFilter: TQRXLSFilter;
  FileExt: string;
begin
  try
    aExportFilter := nil;
    with TSaveDialog.Create(Application) do
    try
      if QRPrinter.Title = '' then
        Title := SqrSaveReport
      else
        Title := QRPrinter.Title;
      filename := Title + '.xls';
      filter := '*.xls';
      if Execute then
      begin
        try
          aExportFilter := TQRXLSFilter.Create(Filename);
          qrprinter.ExportToFilter(aexportfilter);
        finally
          aExportFilter.Free
        end
      end
    finally
      Free;
    end;
  except
    Application.MessageBox('Napaka v izvozu datoteke!', 'NAPAKA', MB_ICONERROR
      or
      MB_OK);
  end;
end;

procedure TQRStandardPreview.splMoved(Sender: TObject);
begin
QRPreview.ZoomToWidth;
  zoom.Text := IntToStr(QRpreview.Zoom);
end;

procedure TQRStandardPreview.LoadReportClick(Sender: TObject);
var
  aExportFilter: TQRExportFilter;
  FileExt: string;
begin
  try
    aExportFilter := nil;
    with TSaveDialog.Create(Application) do
    try
      if QRPrinter.Title = '' then
        Title := SqrSaveReport
      else
        Title := QRPrinter.Title;

      filename := Title + '.WMF';
      filter := '*.WMF';
      if Execute then
      begin
        try
          
          aExportFilter := TQRWMFExportFilter.Create(filename);
          QRPrinter.ExportToFilter(aExportFilter);
        finally
          FreeAndNil(aExportFilter);
          //aExportFilter.Free

        end
      end
    finally
      Free;
    end;
  except
    Application.MessageBox('Napaka v izvozu datoteke!', 'NAPAKA', MB_ICONERROR
      or
      MB_OK);
  end;

end;

procedure TQRStandardPreview.dxBarButton3Click(Sender: TObject);
begin
naszam.Show;
end;

procedure TQRStandardPreview.cxButton1Click(Sender: TObject);
begin
naszam.Hide;
end;

procedure TQRStandardPreview.cxButton2Click(Sender: TObject);
var
  prep: TCustomquickrep;
begin

if TCustomquickrep(qrprinter.ParentReport).ParentComposite <> nil then
  begin
    prep := TCustomquickrep(qrprinter.ParentReport);
        prep.Page.TopMargin:=StrToInt(zz.Text);
    prep.Page.LeftMargin:= StrToInt(zl.Text);
   // TCustomQuickrep(QRPrinter.ParentReport).PrinterSetup;
    qrprinter.PrinterIndex := prep.PrinterSettings.printerindex;
    // 8/02/05
    TQRCompositeReport(prep.ParentComposite).PrinterSettings.PrinterIndex :=
      prep.UserPrinterSettings.PrinterIndex;
    TQRCompositeReport(prep.ParentComposite).PrinterSettings.FirstPage :=
      prep.UserPrinterSettings.FirstPage;
    TQRCompositeReport(prep.ParentComposite).PrinterSettings.LastPage :=
      prep.UserPrinterSettings.LastPage;
    TQRCompositeReport(prep.ParentComposite).PrinterSettings.OutputBin :=
      TQRBin(prep.UserPrinterSettings.CustomBinCode);
    TQRCompositeReport(prep.ParentComposite).PrinterSettings.Collate :=
      prep.UserPrinterSettings.Collate;
    TQRCompositeReport(prep.ParentComposite).PrinterSettings.ColorOption :=
      prep.UserPrinterSettings.ColorOption;
    TQRCompositeReport(prep.ParentComposite).PrinterSettings.PrintQuality :=
      prep.UserPrinterSettings.PrintQuality;
    TQRCompositeReport(prep.ParentComposite).PrinterSettings.Copies :=
      prep.UserPrinterSettings.Copies;
    TQRCompositeReport(prep.ParentComposite).printerSettings.Duplex :=
      prep.UserPrinterSettings.ExtendedDuplex = 1;
    TQRCompositeReport(prep.ParentComposite).PrinterSettings.CustomBinCode :=
      prep.UserPrinterSettings.CustomBinCode;
    TQRCompositeReport(prep.ParentComposite).PrinterSettings.UseCustomBinCode :=
      prep.PrinterSettings.UseCustomBinCode;
    TQRCompositeReport(prep.ParentComposite).PrinterSettings.Duplex :=
      prep.UserPrinterSettings.Duplex;
    QRPrinter.aPrinterSettings.OutputBin :=
      TQRBin(prep.UserPrinterSettings.CustomBinCode);
    QRPrinter.aPrinterSettings.Collate := prep.UserPrinterSettings.Collate;
    QRPrinter.aPrinterSettings.ColorOption :=
      prep.UserPrinterSettings.ColorOption;
    QRPrinter.aPrinterSettings.PrintQuality :=
      prep.UserPrinterSettings.PrintQuality;
    QRPrinter.aPrinterSettings.Copies := prep.UserPrinterSettings.Copies;
    QRPrinter.aPrinterSettings.Duplex := prep.UserPrinterSettings.ExtendedDuplex
      = 1;
    QRPrinter.aPrinterSettings.CustomBinCode :=
      prep.UserPrinterSettings.CustomBinCode;
    QRPrinter.aPrinterSettings.UseCustomBinCode :=
      prep.PrinterSettings.UseCustomBinCode;
    QRPrinter.LastPage := prep.UserPrinterSettings.LastPage;
    QRPrinter.FirstPage := prep.UserPrinterSettings.FirstPage;
    QRPrinter.aPrinterSettings.Duplex := prep.UserPrinterSettings.Duplex;
    QRPrinter.aPrinterSettings.ExtendedDuplex :=
      prep.UserPrinterSettings.ExtendedDuplex;
    QRPrinter.aPrinterSettings.UseExtendedDuplex :=
      prep.UserPrinterSettings.UseExtendedDuplex;
    exit;
  end;

  if qrprinter.ParentReport is TCustomquickrep then
  begin
  //  TCustomQuickrep(QRPrinter.ParentReport).PrinterSetup;
    prep := TCustomquickrep(qrprinter.ParentReport);
    prep.Page.TopMargin:=StrToInt(zz.Text);
    prep.Page.LeftMargin:= StrToInt(zl.Text);
    qrprinter.PrinterIndex := prep.PrinterSettings.printerindex;
    QRPrinter.aPrinterSettings.OutputBin :=
      TQRBin(prep.UserPrinterSettings.CustomBinCode);
    QRPrinter.aPrinterSettings.Collate := prep.UserPrinterSettings.Collate;
    QRPrinter.aPrinterSettings.ColorOption :=
      prep.UserPrinterSettings.ColorOption;
    QRPrinter.aPrinterSettings.PrintQuality :=
      prep.UserPrinterSettings.PrintQuality;
    QRPrinter.aPrinterSettings.Copies := prep.UserPrinterSettings.Copies;
    QRPrinter.aPrinterSettings.Duplex := prep.UserPrinterSettings.ExtendedDuplex
      = 1;
    QRPrinter.aPrinterSettings.CustomBinCode :=
      prep.UserPrinterSettings.CustomBinCode;
    QRPrinter.aPrinterSettings.UseCustomBinCode :=
      prep.PrinterSettings.UseCustomBinCode;
    QRPrinter.LastPage := prep.UserPrinterSettings.LastPage;
    QRPrinter.FirstPage := prep.UserPrinterSettings.FirstPage;
    QRPrinter.aPrinterSettings.Duplex := prep.UserPrinterSettings.Duplex;
    QRPrinter.aPrinterSettings.ExtendedDuplex :=
      prep.UserPrinterSettings.ExtendedDuplex;
    QRPrinter.aPrinterSettings.UseExtendedDuplex :=
      prep.UserPrinterSettings.UseExtendedDuplex;

    if not PrintMetafileFromPreview then
    begin
      // set the quickrep settings
      prep.PrinterSettings.PrinterIndex :=
        prep.UserPrinterSettings.PrinterIndex;
            prep.Page.TopMargin:=StrToInt(zz.Text);
    prep.Page.LeftMargin:= StrToInt(zl.Text);
      prep.PrinterSettings.OutputBin :=
        TQRBin(prep.UserPrinterSettings.CustomBinCode);
      prep.PrinterSettings.Copies := prep.UserPrinterSettings.Copies;
      prep.PrinterSettings.Duplex := prep.UserPrinterSettings.Duplex;
      prep.PrinterSettings.FirstPage := prep.UserPrinterSettings.FirstPage;
      prep.PrinterSettings.LastPage := prep.UserPrinterSettings.LastPage;
      prep.PrinterSettings.UseStandardprinter :=
        prep.UserPrinterSettings.UseStandardprinter;
      prep.PrinterSettings.UseCustomBinCode :=
        prep.UserPrinterSettings.UseCustomBinCode;
      prep.PrinterSettings.CustomBinCode :=
        prep.UserPrinterSettings.CustomBinCode;
      prep.PrinterSettings.ExtendedDuplex :=
        prep.UserPrinterSettings.ExtendedDuplex;
      prep.PrinterSettings.UseExtendedDuplex :=
        prep.UserPrinterSettings.UseExtendedDuplex;
      prep.PrinterSettings.UseCustomPaperCode :=
        prep.UserPrinterSettings.UseCustomPaperCode;
      prep.PrinterSettings.CustomPaperCode :=
        prep.UserPrinterSettings.CustomPaperCode;
      prep.PrinterSettings.MemoryLimit := prep.UserPrinterSettings.MemoryLimit;
      prep.PrinterSettings.PrintQuality :=
        prep.UserPrinterSettings.PrintQuality;
      prep.PrinterSettings.Collate := prep.UserPrinterSettings.Collate;
      prep.PrinterSettings.ColorOption := prep.UserPrinterSettings.ColorOption;
      prep.PrinterSettings.Orientation := prep.UserPrinterSettings.Orientation;
      prep.PrinterSettings.PaperSize := prep.UserPrinterSettings.PaperSize;
    end;
  end;
  naszam.Hide;
end;

end.

