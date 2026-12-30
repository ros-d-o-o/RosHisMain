unit ISQuickrep;

interface
uses Windows, Classes, Controls, StdCtrls, Sysutils, Graphics, Buttons,
  Forms, ExtCtrls, Dialogs, {Printers,} DB, QRPrntr, QR5Const,
 QRPrgres, QRExpr, QRExpbld{$ifdef LLIONPDF},PDF{$endif}, OleCtnrs
 {$ifdef BDETABLES}, DBTables {$endif}, quickrpt;

implementation

type

  TISCustomQuickRep = class(TQRBasePanel)
  private
    BGThread : TQRCreateReportThread;
    FBackgroundImage : string;
    FBackgroundcontrol : TQRPrintable;
    BandRegList : TList;
    FAllDataSets : TList;
    FAfterPrintEvent : TQRAfterPrintEvent;
    FAfterPreviewEvent : TQRAfterPreviewEvent;
    FBeforePreview : TNotifyEvent;
    FAvailable : boolean;
    FBandList : TList;
    FBands : TQuickRepBands;
    FBeforePrintEvent : TQRReportBeforePrintEvent;
    FCancelled : boolean;
    FBackgroundColor : TColor;
    FController : TQRCustomController;
    FColumnTopPosition : integer;
    FCurrentColumn : integer;
    FCurrentX : integer;
    FCurrentY : integer;
    FDescription : TStrings;
    FEnvironment : TQREvEnvironment;
    FExportFilter : TQRExportFilter;
    FExporting : boolean;
    FFinalPass : boolean;
    FHideBands : boolean;
    FLastPage : boolean;
    FModified : boolean;
    FOnEndPageEvent : TQRNotifyEvent;
    FOnNeedDataEvent : TQROnNeedDataEvent;
    FOnPreviewEvent : TNotifyEvent;
    FOnStartPageEvent : TQRNotifyEvent;
    FOptions : TQuickReportOptions;
    FPage : TQRPage;
    FPreviewPage : TMetafile;
    FPageFooterSize : extended;
    FPrinterSettings : TQuickRepPrinterSettings;
    FReportTitle : string;
    FRotateBands : integer;
    FShowProgress : boolean;
    FSnapToGrid : boolean;
    FState : TQRState;
    FQRPrinter : TQRPrinter;
    NewColumnForced : boolean;
    NewPageForced : boolean;
    ReferenceDC : THandle;
    PreparingDesignTime : boolean;
    EvPageNumber : TQREvElement;
    EvColumnNumber : TQREvElement;
    EvReportTitle : TQREvElement;
    NoForceNewPage : boolean;
    FPrevFormStyle : TFormStyle;
    FPreviewInitialState : TWindowState;
    FPreviewWidth : integer;
    FPreviewHeight : integer;
    FPagecount : integer;
    // qr4 :
    FPrevShowThumbs : boolean;
    FPrevShowSearch : boolean;
    FPrevInitialZoom : TQRZoomstate;
    FOnGetPrinterSettings : TQRPrinterEvent;
    FOnApplyPrinterSettings : TQRPrinterEvent;
    // QR5
    FOnPrevXEvent : TQRPreviewXEvent;
    FonStandPrevEvent : TQRStandPrevEvent;
    FPagesInPreview : integer;
    FPreviewDefaultSaveType : TPrevSaveType;
    FShowingPreview : boolean;
    // jan 2010
    FStartNewPageInComposite : boolean;
    FCreateInBGThread : boolean;
    FPreviewLeft : integer;
    FPreviewTop  : integer;
    // QR506
    FPreviewSetup : TQRPreviewController;
    FOnExport : TQRExportEvent;
    function GetPreviewHeight : integer;
    function GetPreviewWidth : integer;
    function GetPrevShowThumbs : boolean;
    procedure SetPrevShowThumbs( value : boolean);
    function GetUnits : TQRUnit;
    function GetPrintIfEmpty : boolean;
    procedure PrintBand(ABand : TQRCustomBand);
    procedure PrintPageBackground;
    procedure SetExportFilter(Value : TQRExportFilter);
    procedure SetUnits(Value : TQRUnit); virtual;
    procedure SetDescription(Value : TStrings);
    procedure SetPrinterValues;
    procedure SetController(Value : TQRCustomController);
  protected
    procedure Execute; virtual;
    procedure CMPageAvailable(var Message : TCM_QRPageAvailable); Message CM_QRPAGEAVAILABLE;
    procedure CMPreviewClose(var Message : TCM_QRPreviewClose); Message CM_QRPREVIEWCLOSE;
    procedure CMPrint(var Message : TCM_QRPrint); Message CM_QRPRINT;
    function PrepareQRPrinter : boolean;
    procedure CreateReport(CompositeReport : boolean); virtual;
    procedure ForceNewColumn;
    procedure ForceNewPage;
    procedure Loaded; override;
    procedure Notification(AComponent: TComponent; Operation: TOperation); override;
    procedure PaintColumns; virtual;
    procedure PaintMargins; virtual;
    procedure PaintFrame; virtual;
    procedure PaintRuler(Units : TQRUnit); override;
    procedure PreviewFinished(Sender : TObject);
    procedure PreviewIt(Modal : boolean);
    procedure PrintFinished(Sender : TObject);
    procedure RebuildBandList;
    procedure RegisterBand(aBand : TQRCustomBand);
    procedure SetControllerBands; virtual;
    procedure SetPrintIfEmpty(Value : boolean); virtual;
    procedure SetHideBands(Value : boolean);
    procedure SetRotateBands(Value : integer);
    procedure SetZoom(Value : integer); override;
    property Controller : TQRCustomController read FController write SetController;
  public
    UserCancel : boolean; // QR5
    PrintAfterSetup : boolean; // QR5
    UserPrinterSettings : TQuickRepPrinterSettings;
    ParentComposite : TObject;
    constructor Create(AOwner : TComponent); override;
    constructor CreateNew(AOwner : TComponent; Dummy: Integer = 1); virtual;
    destructor Destroy; override;
    function AvailableSpace : integer;
    function CreateBand(BandType : TQRBandType) : TQRBand;
    function TextHeight(aFont : TFont; aText : string) : integer;
    function TextWidth(aFont : TFont; aText : string) : integer;
    procedure AddBand(aBand : TQRCustomBand);
    procedure AddNotifyClient(Value : TQRPrintable); virtual;
    procedure Cancel;
    procedure GetChildren(Proc: TGetChildProc; root: TComponent); override;
    // export
    procedure ExportComposite(AFilter : TQRExportFilter; expQRPrinter : TQRPrinter);
    procedure ExportToFilter(AFilter : TQRExportFilter);
    procedure EndPage;
    procedure Modify;
    procedure NewColumn;
    procedure NewPage;
    procedure Paint; override;
{$ifdef LLIONPDF}
    procedure PrintToPDF( PDFDocument : TPDFDocument );
    procedure StreamToPDF( PDFDocument: TPDFDocument; ostream : TStream );
{$endif}
    procedure Print;
    procedure PrintBackground;
    procedure PrinterSetup;
    procedure Prepare;
    procedure Preview;
    procedure PreviewXML(const modal: boolean = false);// QR5
    procedure PreviewModeless;
    procedure PreviewModal;
    procedure ResetPageFooterSize;
    procedure RemoveBand(aBand : TQRCustomBand);
    procedure SetBandValues;
    procedure SetBounds(ALeft, ATop, AWidth, AHeight: Integer); override;
    property Available : boolean read FAvailable;
    property AllDataSets : TList read FAllDataSets write FAllDataSets;
    property BandList : TList read FBandList;
    property Cancelled : boolean read FCancelled;
    property ColumnTopPosition : integer read FColumnTopPosition write FColumnTopPosition;
    property CurrentColumn : integer read FCurrentColumn;
    property CurrentX : integer read FCurrentX write FCurrentX;
    property CurrentY : integer read FCurrentY write FCurrentY;
    property ExportFilter : TQRExportFilter read FExportFilter write SetExportFilter;
    property Exporting : boolean read FExporting;
    property FinalPass : boolean read FFinalPass;
    property HideBands : boolean read FHideBands write SetHideBands;
    property PageNumber : integer read FPageCount;
    property ShowingPreview : boolean read FShowingPreview write FShowingPreview;
    //property Printer : TQRPrinter read FQRPrinter;
    property QRPrinter : TQRPrinter read FQRPrinter write FQRPrinter;
    property RotateBands : integer read FRotateBands write SetRotateBands;
    property State : TQRState read FState write FState;
    property AfterPrint : TQRAfterPrintEvent read FAfterPrintEvent write FAfterPrintEvent;
    property AfterPreview : TQRAfterPreviewEvent read FAfterPreviewEvent write FAfterPreviewEvent;
    property BeforePreview : TNotifyEvent read FBeforePreview write FBeforePreview;
    property Bands : TQuickRepBands read FBands write FBands;
    property BeforePrint : TQRReportBeforePrintEvent read FBeforePrintEvent write FBeforePrintEvent;
    property Description : TStrings read FDescription write SetDescription;
    property BackImageControl : string read FBackgroundImage write FBackgroundImage;
    property Font;
    property Functions : TQREvEnvironment read FEnvironment write FEnvironment stored true;
    property OnEndPage : TQRNotifyEvent read FOnEndPageEvent write FOnEndPageEvent;
    property OnNeedData : TQROnNeedDataEvent read FOnNeedDataEvent write FOnNeedDataEvent;
    property OnPreview : TNotifyEvent read FOnPreviewEvent write FOnPreviewEvent;
    property OnStartPage : TQRNotifyEvent read FOnStartPageEvent write FOnStartPageEvent;
    property Options : TQuickReportOptions read FOptions write FOptions;
    property Page : TQRPage read FPage write FPage;
    property PrintIfEmpty : boolean read GetPrintIfEmpty write SetPrintIfEmpty;
    property PrinterSettings : TQuickRepPrinterSettings read FPrinterSettings write FPrinterSettings;
    property ReportTitle : string read FReportTitle write FReportTitle;
    property ShowProgress : boolean read FShowProgress write FShowProgress default true;
    property SnapToGrid : boolean read FSnapToGrid write FSnapToGrid;
    property Units : TQRUnit read GetUnits write SetUnits stored true;
    property Zoom;
    Property PrevFormStyle : TFormStyle read FPrevFormStyle write FPrevFormStyle;
    Property PreviewInitialState : TWindowState read FPreviewInitialState write FPreviewInitialState;
    Property PreviewWidth : integer read GetPreviewWidth write FPreviewWidth ;
    Property PreviewHeight : integer read GetPreviewHeight write FPreviewHeight;
    // qr4
    Property PrevShowThumbs : boolean read GetPrevShowThumbs write SetPrevShowThumbs default true;
    Property PrevShowSearch : boolean read FPrevShowSearch write FPrevShowSearch default true;
    Property PrevInitialZoom : TQRZoomstate read FPrevInitialZoom write FPrevInitialZoom;
    property OnGetPrinterSettings : TQRPrinterEvent read FOnGetPrinterSettings write FOnGetPrinterSettings;
    property OnApplyPrinterSettings : TQRPrinterEvent read FOnApplyPrinterSettings write FOnApplyPrinterSettings;
    // QR5
    Property PreviewDefaultSaveType : TPrevSaveType read FPreviewDefaultSaveType write FPreviewDefaultSaveType;
    Property BackgroundColor : TColor read FBackgroundColor write FBackgroundColor default clWhite;
    property OnPrevXEvent : TQRPreviewXEvent read FOnPrevXEvent write FOnPrevXEvent;
    property OnStandPrevEvent : TQRStandPrevEvent read FOnStandPrevEvent write FOnStandPrevEvent;
    Property PagesInPreview : integer read FPagesInPreview write FPagesInPreview default 0;
    // jan 2010
    Property PreviewLeft : integer read FPreviewLeft write FPreviewLeft ;
    Property PreviewTop : integer read FPreviewTop write FPreviewTop;
    Property StartNewPageInComposite : boolean read FStartNewPageInComposite write FStartNewPageInComposite default false;
    Property CreateInBGThread : boolean read FCreateInBGThread write FCreateInBGThread default false;
    // QR506
    Property PreviewController : TQRPreviewController read  FPreviewSetup write FPreviewSetup;
    Property OnExport : TQRExportEvent read FOnExport write  FOnExport;

  end;

  TISQuickRep = class(TISCustomQuickRep)
  private
    function GetDataSet : TDataSet;
    function GetRecordCount : integer;
    function GetRecordNumber : integer;
    procedure SetDataSet(Value : TDataSet);
  protected
    procedure Execute; override;
    procedure Notification(AComponent: TComponent; Operation: TOperation); override;
    procedure SetControllerBands; override;
  public
    constructor CreateNew(AOwner : TComponent; Dummy: Integer = 1); override;
    destructor Destroy; override;
    property RecordCount : integer read GetRecordCount;
    property RecordNumber : integer read GetRecordNumber;
  published
    property AfterPrint;
    property AfterPreview;
    property BackImageControl;
    property Bands ;//: TQuickRepBands read FBands write FBands;
    property BeforePrint;
    property DataSet : TDataSet read GetDataSet write SetDataSet;
    property Description;
    property Font;
    property Functions;
    property OnEndPage;
    property OnNeedData;
    property OnPreview;
    property OnStartPage;
    property Options;
    property Page;
    property PrinterSettings;
    property PrintIfEmpty;
    property ReportTitle;
    property ShowProgress;
    property SnapToGrid;
    property Units;
    property Zoom;
    property OnGetPrinterSettings;
    property OnApplyPrinterSettings;
    Property PrevFormStyle;
    Property PreviewInitialState;
    Property PreviewWidth;
    Property PreviewHeight;
    // QR4
    Property PrevShowThumbs;
    Property PrevShowSearch;
    Property PrevInitialZoom;
    // QR5
    Property PreviewDefaultSaveType;
    Property BackgroundColor;
    property OnPrevXEvent;
    property OnStandPrevEvent;
    Property PagesInPreview;
    // jan 2010
    property PreviewLeft;
    property PreviewTop;
    Property StartNewPageInComposite;
    property CreateInBGThread;
    // QR506
    Property PreviewController;
    Property OnExport;
  end;

end.
