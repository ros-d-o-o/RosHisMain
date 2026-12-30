unit QRWebControls;
{ :::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::
  :: QuickReport 5.0 for Delphi and C++Builder
::
  :: QRWebControls.pas - PRINTABLE CONTROLS
  ::
  :: Copyright (c) 2008 QBS Software
  :: All Rights Reserved
  ::
  :: web: http://www.quickreport.co.uk
  :::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: }
{.$define QRDEMO}
interface

uses Messages, Windows, Classes, Controls, StdCtrls, SysUtils, Graphics, Buttons, dialogs,
     Forms, ExtCtrls, quickrpt, qrctrls, qrpctrls, {$ifndef VER220}Vcl.Tabs,Vcl.ComCtrls, system.UITypes{$else}ComCtrls{$endif}, qrprntr;

type
  TLoadContentMethod = ( lm_text, lm_get, lm_fromFile, lm_none);
  TQRCheckBoxStyle = (cbHtml, cbText, cbImage);
  TSplitterDirection = (UpDown, LeftRight);
  TQRWebSplitterAction = ( marker, toSplitter, drag, click);
  TQRWebSplitterInitState = (isOpen, isClosed);
  TQRWebBorderStyles = (b_none,b_hidden,b_dotted,b_dashed,b_solid,b_double,b_groove,b_ridge,b_inset,b_outset, b_initial, b_inherit);
  TQRWebBorderWidths = (b_thin, b_medium, b_thick);
  TQRButtonDrawType =(standard, canvas);
  TQRButtonAction = (null, get, post, inWindow, first, prev, next, last, zoom, scripted, testEcho);
  TQRFrameMode = (asNormal, subForm);
  TQRWebMenuMode = (mainMenu,subMenu);
  TQRWebDataType =( wShortDate, wLongDate, wFullDateTime, wTimehhmm, wTimehhmmss, wDay, wMonth, wLocale );
  TWebCursors = (default,auto,crosshair,e_resize,grab,help,move,n_resize,ne_resize,nw_resize,pointer,
                       progress,s_resize,se_resize,sw_resize,text,w_resize,wait,not_allowed,no_drop);
const
  WCursorNames : array[ TWebCursors.default..TWebCursors.no_drop ] of string =
     ('default','auto','crosshair','e-resize','grab','help','move','n-resize','ne-resize','nw-resize','pointer',
      'progress','s-resize','se-resize','sw-resize','text','w-resize','wait','not-allowed','no-drop');
  BStyleNames : array[b_none..b_inherit] of string =
    ('none','hidden','dotted','dashed','solid','double','groove','ridge','inset','outset','initial','inherit');
  BWidthNames : array[b_thin..b_thick] of string = ('thin','medium', 'thick');

type

TStyleController = class(TComponent)
 private
    FWebCursor : TWebCursors;
    FFont : TFont;
    FBorderStyle : TQRWebBorderStyles;
    FBorderColor : TColor;
    FColor : TColor;
    FBorderWidth : TQRWebBorderWidths;
    FBorderPixelWidth : integer;
    FVerticalAlignment : TTextLayout;
    //FClickScript : TStrings;
    FQRWebColor : string;
    FCaptionIsHtml : boolean;
    FFlashColor : TColor;
    FQRWebFlashColor : string;
    FRoundedCorners : boolean;
    FUseShadow : boolean;
    FCornerRadius : integer;
    FAlignment : TAlignment;
    procedure setQRWebColor( value : string );
    procedure setColor( value : TColor );
    procedure setQRWebFlashColor( value : string );
    procedure setBorderStyle( value : TQRWebBorderStyles);
    procedure setWebCursor( value : TWebCursors);
    procedure setBorderColor( value : TColor);
    procedure setFlashColor( value : TColor);
    procedure setBorderWidth( value : TQRWebBorderWidths);
    procedure setBorderPixelWidth( value : integer);
    procedure setVerticalAlignment( value : TTextLayout);
    procedure setRoundedCorners( value : boolean);
    procedure setUseShadow( value : boolean);
    procedure setCornerRadius( value : integer);
    procedure setAlignment( value : TAlignment);
    procedure setFont( value : TFont);
    procedure SetLabelProps;
 published
   constructor Create( AOwner : TComponent) ; override;
   destructor Destroy; override;
   property Color : TColor read FColor write setColor;
   property QRWebColor : string read FQRWebColor write setQRWebColor;
   property QRWebFlashColor : string read FQRWebFlashColor write setQRWebFlashColor;
   property WebCursor : TWebCursors read FWebCursor write setWebCursor;
   property BorderStyle : TQRWebBorderStyles read FBorderStyle write setBorderStyle;
   property BorderColor : TColor read FBorderColor write setBorderColor;
   property FlashColor : TColor read FFlashColor write setFlashColor;
   property BorderWidth : TQRWebBorderWidths read FBorderWidth write setBorderWidth;
   property BorderPixelWidth : integer read FBorderPixelWidth write setBorderPixelWidth;
   property VerticalAlignment : TTextLayout read FVerticalAlignment write setVerticalAlignment;
   property RoundedCorners : boolean read FRoundedCorners write setRoundedCorners;
   property UseShadow : boolean read FUseShadow write setUseShadow;
   property CornerRadius : integer read FCornerRadius write setCornerRadius;
   property Alignment : TAlignment read FAlignment write setAlignment;
   property Font : TFont read FFont write setFont;
end;

TQRWebLabel = class(TQRLabel)
 protected
    FWebCursor : TWebCursors;
    FWebStyle : TStrings;
    FBorderStyle : TQRWebBorderStyles;
    FBorderColor : TColor;
    FBorderWidth : TQRWebBorderWidths;
    FBorderPixelWidth : integer;
    FVerticalAlignment : TTextLayout;
    FClickScript : TStrings;
    FQRWebColor : string;
    FCaptionIsHtml : boolean;
    FFlashColor : TColor;
    FQRWebFlashColor : string;
    FRoundedCorners : boolean;
    FUseShadow : boolean;
    FCornerRadius : integer;
    procedure Paint; override;
    procedure setClickScript(value:TStrings);
    procedure setWebStyle(value:TStrings);
    procedure setQRWebColor( value : string );
    procedure setQRWebFlashColor( value : string );
 public
   constructor Create(Owner : TComponent);override;
   destructor Destroy; override;
   procedure Print(OfsX, OfsY : integer);override;
   property ClickScript : TStrings read FClickScript write setClickScript;
   property FlashColor : TColor read FFlashColor write FFlashColor;
 published
   property QRWebColor : string read FQRWebColor write setQRWebColor;
   property QRWebFlashColor : string read FQRWebFlashColor write setQRWebFlashColor;
   property CaptionIsHtml : boolean read FCaptionIsHtml write FCaptionIsHtml;
   property WebStyle : TStrings read FWebStyle write setWebStyle;
   property WebCursor : TWebCursors read FWebCursor write FWebCursor;
   property BorderStyle : TQRWebBorderStyles read FBorderStyle write FBorderStyle;
   property BorderColor : TColor read FBorderColor write FBorderColor;
   property BorderWidth : TQRWebBorderWidths read FBorderWidth write FBorderWidth;
   property BorderPixelWidth : integer read FBorderPixelWidth write FBorderPixelWidth;
   property VerticalAlignment : TTextLayout read FVerticalAlignment write FVerticalAlignment;
   property RoundedCorners : boolean read FRoundedCorners write FRoundedCorners;
   property UseShadow : boolean read FUseShadow write FUseShadow;
   property CornerRadius : integer read FCornerRadius write FCornerRadius;
end;

TQRWebDropList = class(TQRWebLabel)
protected
   FText : string;
   FContentFlashColor : TColor;
published
   property Items : TStrings read FClickscript write setClickScript;
   property Text : string read FText write FText;
   property QRWebColor;
   property ContentFlashColor : TColor read FContentFlashColor write FContentFlashColor;
   property WebStyle;
   property WebCursor;
   property BorderStyle;
   property BorderColor;
   property BorderWidth;
   property BorderPixelWidth;
   property VerticalAlignment;
   property RoundedCorners;
   property UseShadow;
   property CornerRadius;
end;

TQRWebData = class(TQRWebLabel)
 protected
  FDataType : TQRWebDataType;
  FUpdateInterval : integer;
 published
   property DataType : TQRWebDataType read FDataType write FDataType;
   property UpdateInterval : integer read FUpdateInterval write FUpdateInterval;
   property RoundedCorners;
   property UseShadow;
   property CornerRadius;
end;

TQRWebButton = class(TQRWebLabel)
protected
  FUpImageURL : string;
  FDownImageURL : string;
  FOverImageURL : string;
  FRequestURL : string;
  FButtonAction : TQRButtonAction;
  FWebInputName : string;
  FReportWindowLeft : integer;
  FReportWindowTop : integer;
  FReportWindowWidth : integer;
  FReportWindowHeight : integer;
  FStatusLabel : string;
  FPageLabel : string;
  FStatusMessage : String;
  FText : string;
  FDisplayControl : string;
  FUseHTMLButton : boolean;
  FDrawType : TQRButtonDrawType;
  procedure setDisplayControl( value : string );
  procedure setStatusLabel( value : string );
  procedure setPageLabel( value : string );
  procedure setWebInputName( value : string );
  procedure Paint;override;
 public
    constructor Create(Owner : TComponent);override;
 published
  property BorderStyle;
  property BorderColor;
  property BorderWidth;
  property BorderPixelWidth;
  property VerticalAlignment;
  property WebCursor;
  property ClickScript;
  property QRWebColor;
  property CaptionIsHtml;
  property FlashColor;
  property RoundedCorners;
  property UseShadow;
  property CornerRadius;
  property DrawType : TQRButtonDrawType read FDrawType write FDrawType;
  property UseHTMLButton : boolean read FUseHTMLButton write FUseHTMLButton;
  property DisplayControl : string read FDisplayControl write setDisplayControl;
  property WebStatusLabel : string read FStatusLabel write setStatusLabel;
  property WebPageLabel : string read FPageLabel write setPageLabel;
  property WebInputName : string read FWebInputName write setWebInputName;

  property URLUpImage : string read FUpImageURL write FUpImageURL;
  property URLOverImage : string read FOverImageURL write FOverImageURL;
  property WebStatusMessage : string read FStatusMessage write FStatusMessage;
  property ButtonAction : TQRButtonAction read FButtonAction write FButtonAction;
  property Text : string read FText write FText;
  property RequestURL : string read FRequestURL write FRequestURL;
  property ReportWindowLeft : integer read FReportWindowLeft write FReportWindowLeft;
  property ReportWindowTop : integer read FReportWindowTop write FReportWindowTop;
  property ReportWindowWidth : integer read FReportWindowWidth write FReportWindowWidth;
  property ReportWindowHeight : integer read FReportWindowHeight write FReportWindowHeight;
end;

TQRWebMenu = class(TQRWebButton)
 protected
  FMenuOptions : string;
  FSubMenus : string;
  FExpansionPercent : integer;
  FDropOnRollover : boolean;
  FExpandOnClick : boolean;
  FmenuMode : TQRWebmenuMode;
  FParentMenu : string;
  FInheritParentStyle : boolean;
  procedure setParentMenu( value : string);
 public
  procedure Prepare;override;
  property MenuOptions : string read FMenuOptions write FMenuOptions;
  property SubMenus : string read FSubMenus write FSubMenus;
 published
  property CaptionIsHtml;
  property InheritParentStyle : boolean read FInheritParentStyle write FInheritParentStyle;
  property ParentMenu : string read FParentMenu write setParentMenu;
  property ExpansionPercent : integer read FExpansionPercent write FExpansionPercent;
  property DropOnRollover : boolean read FDropOnRollover write FDropOnRollover;
  property ExpandOnClick : boolean read FExpandOnClick write FExpandOnClick;
  property MenuMode : TQRWebmenuMode read FmenuMode write FmenuMode;
  property QRWebColor;
  property RoundedCorners;
  property UseShadow;
  property CornerRadius;
  property DrawType;
end;

TQRWebMenuOption = class(TQRWebButton)
 protected
  FParentMenu : string;
  FInheritParentStyle : boolean;
  procedure setParentMenu( value : string);
 published
  property InheritParentStyle : boolean read FInheritParentStyle write FInheritParentStyle;
  property ParentMenu : string read FParentMenu write setParentMenu;
  property QRWebColor;
  property CaptionIsHtml;
  property RoundedCorners;
  property UseShadow;
  property CornerRadius;
  property DrawType;
end;

TQRDropDown = class(TQRWebLabel)
 protected
    FDropHeight : integer;
    FAlignment : TAlignment;
    FHTMLClosed : string;
    FHTMLOpen : string;
    FDropScrolled : boolean;
    FFlashColor : TColor;
    FURLDropdownContent : string;
    FDropDownLoadMethod : TLoadContentMethod;
public
   constructor Create(Owner : TComponent);override;
   destructor Destroy; override;
   procedure Print(OfsX, OfsY : integer);override;
 published
   property WebCursor;
   property BorderStyle;
   property BorderColor;
   property BorderWidth;
   property BorderPixelWidth;
   property Alignment;
   property VerticalAlignment;
   property Color;
   property Font;
   property CaptionIsHtml;
   property QRWebColor;
   property RoundedCorners;
   property UseShadow;
   property CornerRadius;
   property DropHeight : integer read FDropHeight write FDropHeight;
   property HTMLClosed : string read FHTMLClosed write FHTMLClosed;
   property HTMLOpen : string read FHTMLOpen write FHTMLOpen;
   property URLDropdownContent : string read FURLDropdownContent write FURLDropdownContent;
   property DropScrolled : boolean read FDropScrolled write FDropScrolled;
   property FlashColor : TColor read FFlashColor write FFlashColor;
   property DropDownLoadMethod : TLoadContentMethod read FDropDownLoadMethod write FDropDownLoadMethod;
end;

TQRReportFrame = class(TQRPrintable)
 protected
    FWebCursor : TWebCursors;
    FWebStyle : TStrings;
    FBorderStyle : TQRWebBorderStyles;
    FBorderColor : TColor;
    FBorderWidth : TQRWebBorderWidths;
    FBorderPixelWidth : integer;
    FAutoLoad : boolean;
    FRequestURL : string;
    FIndexKeyname : string;
    FContentFrame : string;
    FFrameMode : TQRFrameMode;
    FMinimumWidth : integer;
    FMinimumHeight : integer;
    FRoundedCorners : boolean;
    FUseShadow : boolean;
    FCornerRadius : integer;
    procedure Paint; override;
    procedure setWebStyle(value : TStrings);
    procedure setContentFrame(value : string);
 public
   constructor Create(Owner : TComponent);override;
   destructor Destroy; override;
   procedure Print(OfsX, OfsY : integer);override;
 published
   property RoundedCorners : boolean read FRoundedCorners write FRoundedCorners;
   property UseShadow : boolean read FUseShadow write FUseShadow;
   property CornerRadius : integer read FCornerRadius write FCornerRadius;
   property MinimumWidth : integer read FMinimumWidth write FMinimumWidth;
   property MinimumHeight : integer read FMinimumHeight write FMinimumHeight;
   property RequestURL : string read FRequestURL write FRequestURL;
   property IndexKeyname : string read FIndexKeyname write FIndexKeyname;
   property ContentFrame : string read FContentFrame write setContentFrame;
   property AutoLoad : boolean read FAutoLoad write FAutoLoad;
   property WebStyle : TStrings read FWebStyle write setWebStyle;
   property WebCursor : TWebCursors read FWebCursor write FWebCursor;
   property BorderStyle : TQRWebBorderStyles read FBorderStyle write FBorderStyle;
   property BorderColor : TColor read FBorderColor write FBorderColor;
   property BorderWidth : TQRWebBorderWidths read FBorderWidth write FBorderWidth;
   property BorderPixelWidth : integer read FBorderPixelWidth write FBorderPixelWidth;
   property FrameMode : TQRFrameMode read FFrameMode write FFrameMode;
   property Color;
   property Font;
   property Visible;
end;

TQRWebFinder = class(TQRPrintable)
 protected
   FSearchButton : string;
   FNextButton : string;
   FSearchInput : string;
   FSearchCaseCheck : string;
   FSearchWordCheck : string;
   FSearchJumpCheck : string;
   FSearchLabel : string;
   FTargetFrame : string;
   FNoTextErrorMsg : string;
   FCheckBoxStyle : TQRCheckBoxStyle;
   procedure Paint; override;
   procedure setTargetFrame( value : string );
   procedure setSearchButton( value : string );
   procedure setNextButton( value : string );
   procedure setSearchCaseCheck( value : string );
   procedure setSearchInput( value : string );
   procedure setSearchJumpCheck( value : string );
   procedure setSearchWordCheck( value : string );
   procedure setSearchLabel( value : string );

 public
   constructor Create( AOwner : TComponent ); override;
   procedure Print(OfsX, OfsY : integer);override;
 published
   property CheckBoxStyle : TQRCheckBoxStyle read FCheckBoxStyle write FCheckBoxStyle;
   property NoTextErrorMsg : string read FNoTextErrorMsg write FNoTextErrorMsg;
   property TargetFrame : string read FTargetFrame write setTargetFrame;
   property SearchButton : string read FSearchButton write setSearchButton;
   property NextButton : string read FNextButton write setNextButton;
   property SearchCaseCheck : string read FSearchCaseCheck write setSearchCaseCheck;
   property SearchWordCheck : string read FSearchWordCheck write setSearchWordCheck;
   property SearchInput : string read FSearchInput write setSearchInput;
   property SearchJumpCheck : string read FSearchJumpCheck write setSearchJumpCheck;
   property SearchLabel : string read FSearchLabel write setSearchLabel;
end;

TQRWebIndex = class(TQRPrintable)
 protected
   FIndexButton : string;
   FContentFrame : string;
   FIndexFrame : string;
   FIndexControl : string;
   procedure setContentFrame( value : string );
   procedure setIndexFrame( value : string );
   procedure setIndexButton( value : string );
   procedure Paint; override;
 public
   procedure Print(OfsX, OfsY : integer);override;
 published
   property ContentFrame : string read FContentFrame write setContentFrame;
   property IndexFrame : string read FIndexFrame write setIndexFrame;
   property IndexButton : string read FIndexButton write setIndexButton;
   property IndexControl : string read FIndexControl write FIndexControl;
end;

TQRWebPageExtractor = class(TQRPrintable)
 protected
   FContentFrame : string;
   FDisplayFrame : string;
   FSelectButton : string;
   FPageInput : string;
   FPageLabel : string;
   procedure setContentFrame( value : string );
   procedure setDisplayFrame( value : string );
   procedure setSelectButton( value : string );
   procedure setPageInput( value : string );
   procedure setPageLabel( value : string );
   procedure Paint; override;
 public
   procedure Print(OfsX, OfsY : integer);override;
 published
   property ContentFrame : string read FContentFrame write setContentFrame;
   property DisplayFrame : string read FDisplayFrame write setDisplayFrame;
   property SelectButton : string read FSelectButton write setSelectButton;
   property PageInput : string read FPageInput write setPageInput;
   property PageLabel : string read FPageLabel write setPageLabel;
end;

TQRWebCrossTab = class(TQRPrintable)
 protected
   FContentFrame : string;
   FDisplayFrame : string;
   FXTabButton : string;
   FRowField : string;
   FColumnField : string;
   FDataVariable : string;
   FDisplayTablename : string;
   FDataFieldInput : string;
   FDoRowTotals : boolean;
   FDoColumnTotals : boolean;
   FUseDataVarInput : boolean;
   FXTabTitle : string;
   FHeadingColor : TColor;
   FHeadingBackground : TColor;
   FCellColor : TColor;
   FCellBackground : TColor;
   FBorderColor : TColor;
   FBorderWidth : integer;
   FFontSize : integer;
   FRowHeight : integer;
   FPadding : integer;
   FTableOffsetX : integer;
   FTableOffsety : integer;
   procedure setDataFieldInput( value : string );
   procedure setContentFrame( value : string );
   procedure setDisplayFrame( value : string );
   procedure setXTabButton( value : string );
   procedure Paint; override;
 public
   procedure Print(OfsX, OfsY : integer);override;
   constructor Create(Owner:TComponent);override;
 published
   property DataFieldInput : string read FDataFieldInput write setDataFieldInput;
   property ContentFrame : string read FContentFrame write setContentFrame;
   property DisplayFrame : string read FDisplayFrame write setDisplayFrame;
   property XTabButton : string read FXTabButton write setXTabButton;
   property RowField : string read FRowField write FRowField;
   property ColumnField : string read FColumnField write FColumnField;
   property DataVariable : string read FDataVariable write FDataVariable;
   property DisplayTablename : string read FDisplayTablename write FDisplayTablename;
   property XTabTitle : string read FXTabTitle write FXTabTitle;

   property DoRowTotals : boolean read FDoRowTotals write FDoRowTotals;
   property DoColumnTotals : boolean read FDoColumnTotals write FDoColumnTotals;
   property UseDataVarInput : boolean read FUseDataVarInput write FUseDataVarInput;

   property BorderColor : TColor read FBorderColor write FBorderColor;
   property HeadingColor : TColor read FHeadingColor write FHeadingColor;
   property HeadingBackground : TColor read FHeadingBackground write FHeadingBackground;
   property CellColor : TColor read FCellColor write FCellColor;
   property CellBackground : TColor read FCellBackground write FCellBackground;
   property BorderWidth : integer read FBorderWidth write FBorderWidth;
   property FontSize : integer read FFontSize write FFontSize;
   property RowHeight : integer read FRowHeight write FRowHeight;
   property Padding : integer read FPadding write FPadding;
   property TableOffsetX : integer read FTableOffsetX write FTableOffsetX;
   property TableOffsetY : integer read FTableOffsetY write FTableOffsetY;

end;

TQRWebCheckBox = class(TQRPCheckBox)
 protected
    FLeftMargin : integer;
    FTopMargin : integer;
    FWebCursor : TWebCursors;
    FBorderStyle : TQRWebBorderStyles;
    FBorderColor : TColor;
    FBorderWidth : TQRWebBorderWidths;
    FBorderPixelWidth : integer;
    FCBStyle : TQRCheckBoxStyle;
    FText : string;
    FTextc : string;
    FURLCheckedImage : string;
    FURLUnCheckedImage : string;
    FDesignBMPFile : string;
 public
    procedure Paint; override;
    constructor Create( owner : TComponent) ; override;
    procedure Print(OfsX, OfsY : integer);override;
 published
   property CheckBoxStyle : TQRCheckBoxStyle read FCBStyle write FCBStyle;
   property LeftMargin : integer read FLeftMargin write FLeftMargin;
   property TopMargin : integer read FTopMargin write FTopMargin;
   property Text : string read FText write FText;
   property CheckedText : string read FTextc write FTextc;
   property URLCheckedImage : string read FURLCheckedImage write FURLCheckedImage;
   property URLUnCheckedImage : string read FURLUnCheckedImage write FURLUnCheckedImage;
   property DesignBMPFile : string read FDesignBMPFile write FDesignBMPFile;
   property WebCursor : TWebCursors read FWebCursor write FWebCursor;
   property BorderStyle : TQRWebBorderStyles read FBorderStyle write FBorderStyle;
   property BorderColor : TColor read FBorderColor write FBorderColor;
   property BorderWidth : TQRWebBorderWidths read FBorderWidth write FBorderWidth;
   property BorderPixelWidth : integer read FBorderPixelWidth write FBorderPixelWidth;
   property Font;
   property Checked;
end;

TQRWebPageSelect =  class(TQRPrintable)
 protected
   FPageButton : string;
   FPageInput : string;
   FPageLabel : string;
   FTargetFrame : string;
   procedure Paint; override;
   procedure setTargetFrame( value : string );
   procedure setPageButton( value : string );
   procedure setPageLabel( value : string );
   procedure setPageInput( value : string );

 public
   procedure Print(OfsX, OfsY : integer);override;
 published
   property TargetFrame : string read FTargetFrame write setTargetFrame;
   property PageButton : string read FPageButton write setPageButton;
   property PageInput : string read FPageInput write setPageInput;
   property WebPageLabel : string read FPageLabel write setPagelabel;
end;

TQRWebSplitter = class(TQRShape)
 protected
   FWebCursor : TWebCursors;
   FBorderStyle : TQRWebBorderStyles;
   FBorderColor : TColor;
   FBorderWidth : TQRWebBorderWidths;
   FBorderPixelWidth : integer;
   FActionMode : TQRWebSplitterAction;
   FTopSplitterName : string;
   FFlashColor : TColor;
   FStatusMessage : string;
   FStatusLabel : string;
   FInitialState : TQRWebSplitterInitState;
   FText : string;
   FTextClosed : string;
   FDirection : TSplitterDirection;
   FAlignment : TAlignment;
   FLeftFrame : string;
   FRightFrame : string;
   FQRWebColor : string;
   FMaxPosition : integer;
   FMinPosition : integer;
   procedure Paint;override;
   procedure setQRWebColor( value : string );
   procedure setTopSplitterName( value : string );
   procedure setStatusLabel( value : string );
   procedure setLeftFrame( value : string );
   procedure setRightFrame( value : string );
 public
   constructor Create(Owner : TComponent);override;
   procedure Print(OfsX, OfsY : integer);override;
 published
   property PositionMax : integer read FMaxPosition write FMaxPosition;
   property PositionMin : integer read FMinPosition write FMinPosition;
   property WebCursor : TWebCursors read FWebCursor write FWebCursor;
   property BorderStyle : TQRWebBorderStyles read FBorderStyle write FBorderStyle;
   property BorderColor : TColor read FBorderColor write FBorderColor;
   property BorderWidth : TQRWebBorderWidths read FBorderWidth write FBorderWidth;
   property BorderPixelWidth : integer read FBorderPixelWidth write FBorderPixelWidth;
   property ActionMode : TQRWebSplitterAction read FActionMode write FActionMode;
   property TopSplitterName : string read FTopSplitterName write setTopSplitterName;
   property LeftFrame : string read FLeftFrame write setLeftFrame;
   property RightFrame : string read FRightFrame write setRightFrame;
   property Text : string read FText write FText;
   property QRWebColor : string read FQRWebColor write setQRWebColor;
   property TextClosed : string read FTextClosed write FTextClosed;
   property FlashColor : TColor read FFlashColor write FFlashColor;
   property WebStatusMessage : string read FStatusMessage write FStatusMessage;
   property WebStatusLabel : string read FStatusLabel write setStatusLabel;
   property InitialState : TQRWebSplitterInitState read FInitialState write FInitialState;
   property Direction : TSplitterDirection read FDirection write FDirection;
   property Alignment : TAlignment read FAlignment write FAlignment;
   property Font;
end;

TQRWebInput = class(TQRPrintable)
  protected
    FWebCursor : TWebCursors;
    FBorderStyle : TQRWebBorderStyles;
    FBorderColor : TColor;
    FInitialValue : string;
    FBorderWidth : TQRWebBorderWidths;
    FBorderPixelWidth : integer;
    FPostButton : string;
    procedure Paint;override;
  public
    constructor Create(Owner : TComponent);override;
    procedure Print(OfsX, OfsY : integer);override;
  published
   property Font;
   property WebCursor : TWebCursors read FWebCursor write FWebCursor;
   property BorderStyle : TQRWebBorderStyles read FBorderStyle write FBorderStyle;
   property BorderColor : TColor read FBorderColor write FBorderColor;
   property BorderWidth : TQRWebBorderWidths read FBorderWidth write FBorderWidth;
   property BorderPixelWidth : integer read FBorderPixelWidth write FBorderPixelWidth;
   property InitialValue : string read FInitialValue write FInitialValue;
   //property PostButton  : string read FPostButton write FPostButton;
end;

TQRWebTabs = class(TQRPrintable)
  protected
    FInitialTab : integer;
    FTabButtons : string;
    FTabFrame : TQRReportFrame;
    FSelectedColor : string;
    FSelectedFontColor : string;
    procedure setTabButtons( value : string);
    procedure setSelectedColor( value : string);
    procedure setSelectedFontColor( value : string);
    procedure Paint;override;
  public
    procedure Print(OfsX, OfsY : integer);override;
    constructor Create(Owner : TComponent); override;
    destructor Destroy;override;
  published
   property SelectedColor : string read FSelectedColor write setSelectedColor;
   property SelectedFontColor : string read FSelectedFontColor write setSelectedFontColor;
   property InitialTab : integer read FInitialTab write FInitialTab;
   property TabButtons : string read FTabButtons write setTabButtons;
   property Color;
   property Font;
end;

TQRWebCanvas = class(TQRPrintable)
  protected
    FWebCursor : TWebCursors;
    FBorderStyle : TQRWebBorderStyles;
    FBorderColor : TColor;
    FBorderWidth : TQRWebBorderWidths;
    FBorderPixelWidth : integer;
    FRenderCode : TStringlist;
    procedure setRenderCode( value : TStringlist);
    procedure Paint;override;
  public
    procedure Print(OfsX, OfsY : integer);override;
    constructor Create(Owner : TComponent); override;
    destructor Destroy;override;
  published
   property RenderCode : TStringlist read FRenderCode write setRenderCode;
   property WebCursor : TWebCursors read FWebCursor write FWebCursor;
   property BorderStyle : TQRWebBorderStyles read FBorderStyle write FBorderStyle;
   property BorderColor : TColor read FBorderColor write FBorderColor;
   property BorderWidth : TQRWebBorderWidths read FBorderWidth write FBorderWidth;
   property BorderPixelWidth : integer read FBorderPixelWidth write FBorderPixelWidth;
   property Font;
end;

TQRWebImage = class(TQRImage)

end;

implementation
uses qrwebfilt;

function WebColorToVCLColor( wc : string ) : integer;
var
   lwc : string;
   tmpc : integer;
   r,g,b : byte;
begin
     lwc := '$' + copy(wc,2,6);
     tmpc := strtoint(lwc);
     b := ($000000FF and tmpc);
     G := ($0000FF00 and tmpc) Shr 8;
     r := ($00FF0000 and tmpc) Shr 16;
     result := rgb(r,g,b);
end;

function WebColorToColor( wc : string ) : integer;
var
   lwc : string;
begin
     lwc := '$' +  copy(wc,2,6);
     result := strtoint(lwc);
end;

function ValidateQRWebColor( value : string) : boolean;
var
    n : integer;
begin
     result := false;
     if length(value) <> 7 then exit;
     if value[1]<>'#' then exit;
{$ifdef VER230}
     value := upperCase(value);
{$else}
     value := value.ToUpper;
{$endif}
     for n := 2 to 7 do
         if not CharInSet(value[n], ['A','B','C','D','E','F','0','1','2','3','4','5','6','7','8','9'] ) then  exit;
     result := true;
end;

{TWebStyleController}
constructor TStyleController.Create( AOwner : TComponent);
begin
     inherited Create(aowner);
     FFont := TFont.Create;
     FQRWebColor := '#0C0C0C';
     FQRWebFlashColor := '#0C0C0C';
end;

destructor TStyleController.Destroy;
begin
     FFont.Free;
     inherited Destroy;
end;

procedure TStyleController.SetLabelProps;
var
    wband : TQRCustomband;
    wlabel : TQRWebLabel;
    k : integer;
begin
     //if not ( csLoading in ComponentState) or not (self.Owner is TForm) then
     if not ( csLoading in ComponentState) and (self.Owner is TForm) then
     begin
       //showmessage( 'parent ' + owner.Name);
       if TForm(self.Owner).Controls[0] is TCustomQuickrep then
       begin
           //showmessage( 'report ' + TForm(self.Owner).Controls[0].Name);
           if TCustomQuickrep(TForm(self.Owner).Controls[0]).controls[0] is TQRCustomband then
           begin
             wband := TQRCustomBand(TCustomQuickrep(TForm(self.Owner).Controls[0]).controls[0]);
             //showmessage( 'band ' + wband.Name);
             for k := 0 to wband.ControlCount-1 do
             begin
                   if wband.Controls[k] is TQRWebLabel then
                   begin
                       wlabel := TQRWebLabel(wband.Controls[k]);
                       if wlabel.WebStyle.Count=0 then continue;
                       if trim(wlabel.WebStyle[0]) <> self.name then continue;
                       wlabel.QRWebColor := FQRWebColor;
                       wlabel.Color := FColor;
                       wlabel.QRWebFlashColor := FQRWebFlashColor;
                       wlabel.CaptionIsHtml := FCaptionIsHtml;
                       wlabel.WebCursor := FWebCursor;
                       wlabel.BorderStyle := FBorderStyle;
                       wlabel.BorderColor := FBorderColor;
                       wlabel.FlashColor := FFlashColor;
                       wlabel.BorderWidth := FBorderWidth;
                       wlabel.BorderPixelWidth := FBorderPixelWidth;
                       wlabel.VerticalAlignment := FVerticalAlignment;
                       wlabel.RoundedCorners := FRoundedCorners;
                       wlabel.UseShadow := FUseShadow;
                       wlabel.CornerRadius := FCornerRadius;
                       wlabel.Alignment := FAlignment;
                       TQRWebLabel(wband.Controls[k]).Font.Name := FFont.Name;
                       TQRWebLabel(wband.Controls[k]).Font.Style := FFont.Style;
                       TQRWebLabel(wband.Controls[k]).Font.Color := FFont.Color;
                   end;
             end;
           end;
       end;
     end;
end;

procedure TStyleController.setFont( value : TFont);
begin
     FFont.Assign( value);
     // do other controls
     SetLabelProps;
end;

procedure TStyleController.setAlignment( value : TAlignment);
begin
     FAlignment := value;
     // do other controls
     SetLabelProps;
end;

procedure TStyleController.setBorderStyle( value : TQRWebBorderStyles);
begin
     FBorderStyle := value;
     // do other controls
     SetLabelProps;
end;

procedure TStyleController.setWebCursor( value : TWebCursors);
begin
     FWebCursor := value;
     // do other controls
     SetLabelProps;
end;

procedure TStyleController.setBorderColor( value : TColor);
begin
     FBorderColor := value;
     // do other controls
     SetLabelProps;
end;

procedure TStyleController.setColor( value : TColor);
begin
     FColor := value;
     // do other controls
     SetLabelProps;
end;

procedure TStyleController.setFlashColor( value : TColor);
begin
     FFlashColor := value;
     // do other controls
     SetLabelProps;
end;

procedure TStyleController.setBorderWidth( value : TQRWebBorderWidths);
begin
     FBorderWidth := value;
     // do other controls
     SetLabelProps;
end;

procedure TStyleController.setBorderPixelWidth( value : integer);
begin
     FBorderPixelWidth := value;
     // do other controls
     SetLabelProps;
end;

procedure TStyleController.setVerticalAlignment( value : TTextLayout);
begin
     FVerticalAlignment := value;
     // do other controls
     SetLabelProps;
end;

procedure TStyleController.setRoundedCorners( value : boolean);
begin
     FRoundedCorners := value;
     // do other controls
     SetLabelProps;
end;

procedure TStyleController.setUseShadow( value : boolean);
begin
     FUseShadow := value;
     // do other controls
     SetLabelProps;
end;

procedure TStyleController.setCornerRadius( value : integer);
begin
     FCornerRadius := value;
     // do other controls
     SetLabelProps;
end;

procedure TStyleController.setQRWebFlashColor( value : string );
begin
     if not ValidateQRWebColor(value) then exit;
     FQRWebFlashColor := value;
     FFlashColor := WebColorToVCLColor(value);
     // do other controls
     SetLabelProps;
end;

procedure TStyleController.setQRWebColor( value : string );
begin
     if not ValidateQRWebColor(value) then exit;
     FQRWebColor := value;
     FColor := WebColorToVCLColor(value);

     // do other controls
     SetLabelProps;
end;

{TQRWebSplitter}
procedure TQRWebSplitter.setQRWebColor( value : string );
begin
     if not ValidateQRWebColor(value) then exit;
     FQRWebColor := value;
     self.brush.Color := WebColorToVCLColor(value);
     self.pen.Color := WebColorToVCLColor(value);
end;

{TQRWebCanvas}
constructor TQRWebCanvas.Create(Owner: TComponent);
begin
    inherited Create(Owner);
    FRenderCode := TStringlist.Create;
end;

destructor TQRWebCanvas.Destroy;
begin
    FRenderCode.Free;
    inherited Destroy;
end;

procedure TQRWebCanvas.Paint;
begin
  if csDesigning in Componentstate then
  begin
      inherited Paint;
      with inherited canvas do
      begin
           rectangle(0,0,width,height);
           textout(10,10,self.Name);
      end;
      PaintCorners;
  end;
end;

procedure TQRWebCanvas.Print(OfsX, OfsY : integer);
begin
    if parentreport.Exporting and (parentreport.ExportFilter is TQRGHTMLDocumentFilter) then
    begin
        TQRGHTMLDocumentFilter(parentreport.ExportFilter).acceptcontrol(
                              qrprinter.XPos(OfsX + self.Size.Left),
                              qrprinter.YPos(OfsY+ self.size.top ), self );
    end;
end;

procedure TQRWebCanvas.setRenderCode( value : TStringlist);
begin
     FRenderCode.Assign(value);
end;

{TQRWebLabel}

procedure TQRWebLabel.setClickScript(value:TStrings);
begin
    FClickScript.assign(value);
end;

procedure TQRWebLabel.setWebStyle(value:TStrings);
begin
    FWebStyle.assign(value);
end;

procedure TQRReportFrame.setWebStyle(value : TStrings);
begin
    FWebStyle.assign(value);
end;

{TQRDropDown}
constructor TQRDropDown.Create(Owner : TComponent) ;
begin
     inherited create(Owner);
end;

procedure TQRDropDown.Print(OfsX, OfsY : integer);
begin
    if parentreport.Exporting and (parentreport.ExportFilter is TQRGHTMLDocumentFilter) then
    begin
        TQRGHTMLDocumentFilter(parentreport.ExportFilter).acceptcontrol(
                              qrprinter.XPos(OfsX + self.Size.Left),
                              qrprinter.YPos(OfsY+ self.size.top ), self );
    end;
end;

destructor TQRDropDown.Destroy;
begin
     inherited destroy;
end;

{$ifdef OLDV}
function validateLabel( value : string; tmpband : TQRCustomband ):boolean;
var
   k : integer;
begin
     result := false;
     for k := 0 to tmpBand.ControlCount-1 do
     begin
        if tmpBand.Controls[k] is TQRWebLabel then
        begin
            if tmpBand.Controls[k].Name=value then
            begin
                 result := true;
                 exit;
            end;
        end;
     end;
end;

function validateInput( value : string; tmpband : TQRCustomband ):boolean;
var
   k : integer;
begin
     result := false;
     for k := 0 to tmpBand.ControlCount-1 do
     begin
        if tmpBand.Controls[k] is TQRWebInput then
        begin
            if tmpBand.Controls[k].Name=value then
            begin
                 result := true;
                 exit;
            end;
        end;
     end;
end;


function validateMenu( value : string; tmpband : TQRCustomband ):boolean;
var
   k : integer;
begin
     result := false;
     for k := 0 to tmpBand.ControlCount-1 do
     begin
        if tmpBand.Controls[k] is TQRWebMenu then
        begin
            if tmpBand.Controls[k].Name=value then
            begin
                 result := true;
                 exit;
            end;
        end;
     end;
end;

function validateRepFrame( value : string; tmpband : TQRCustomband ):boolean;
var
   k : integer;
begin
      result := false;
     for k := 0 to tmpBand.ControlCount-1 do
     begin
        if tmpBand.Controls[k] is TQRReportFrame then
        begin
            if tmpBand.Controls[k].Name=value then
            begin
                 result := true;
                 exit;
            end;
        end;
     end;
end;

function validateCheckBox( value : string; tmpband : TQRCustomband ):boolean;
begin
      result := false;
end;
{$endif}
//------------------------------- validates above not used ---------------
function validateButton( value : string; tmpband : TQRCustomband ):boolean;
var
   k : integer;
begin
     result := false;
     for k := 0 to tmpBand.ControlCount-1 do
     begin
        if (tmpBand.Controls[k].ClassNameIs('TQRWebButton')) or (tmpBand.Controls[k].ClassNameIs('TQRWebButtonOld')) then
        begin
            if tmpBand.Controls[k].Name=value then
            begin
                 result := true;
                 exit;
            end;
        end;
     end;
end;


function validateAny( value : string; tmpband : TQRCustomband ):boolean;
var
   k : integer;
begin
     result := false;
     for k := 0 to tmpBand.ControlCount-1 do
     begin
        if (tmpBand.Controls[k].Name=value) then
        begin
             result := true;
             exit;
        end;
     end;
end;

function validateControl( contname, contclass : string; tmpband : TQRCustomband ):boolean;
var
   k : integer;
begin
      result := false;
     for k := 0 to tmpBand.ControlCount-1 do
     begin
        if (tmpBand.Controls[k].ClassName = contclass) and (tmpBand.Controls[k].Name=contname) then
        begin
             result := true;
             exit;
        end;
     end;
end;
{TQRWebCrossTab}
constructor TQRWebCrossTab.Create(Owner:TComponent);
begin
  inherited Create(Owner);
  self.FHeadingColor := clBlue;
  self.FHeadingBackground  := clSkyBlue;
  self.FCellColor := clBlack;
  self.FCellBackground := clWhite;
  self.FBorderColor := clBlack;
  self.FFontSize := 10;
  self.FRowHeight := 20;
  self.FBorderWidth := 1;
  self.FPadding := 5;
  self.DisplayTablename := 'table1';
  self.FTableOffsetX := 50;
  self.FTableOffsetY := 50;
end;

procedure TQRWebCrossTab.setDisplayFrame(  value : string);
begin
      if (csLoading in ComponentState) or  (trim(value)='') or validateControl(value, 'TQRReportFrame', TQRCustomband(Parentreport.Controls[0])) then
        FDisplayFrame := value;
end;

procedure TQRWebCrossTab.setContentFrame(  value : string);
begin
      if (csLoading in ComponentState) or  (trim(value)='') or validateControl(value, 'TQRReportFrame', TQRCustomband(Parentreport.Controls[0])) then
        FContentFrame := value;
end;
procedure TQRWebCrossTab.setXTabButton(  value : string);
begin
      if (csLoading in ComponentState) or  (trim(value)='') or validateControl(value, 'TQRWebButton', TQRCustomband(Parentreport.Controls[0])) then
        FXTabButton := value;
end;

procedure TQRWebCrossTab.setDatafieldInput(  value : string);
begin
      if (csLoading in ComponentState) or  (trim(value)='') or validateControl(value, 'TQRWebDropList', TQRCustomband(Parentreport.Controls[0])) then
        FDatafieldInput := value;
end;

procedure TQRWebCrossTab.Paint;
begin
  if csDesigning in Componentstate then
  begin
      inherited Paint;
      with inherited canvas do
      begin
           rectangle(0,0,width,height);
           textout(10,10,self.Name);
      end;
      PaintCorners;
  end;
end;

procedure TQRWebCrossTab.Print(OfsX, OfsY : integer);
begin
    if parentreport.Exporting and (parentreport.ExportFilter is TQRGHTMLDocumentFilter) then
    begin
        TQRGHTMLDocumentFilter(parentreport.ExportFilter).acceptcontrol(
                              qrprinter.XPos(OfsX + self.Size.Left),
                              qrprinter.YPos(OfsY+ self.size.top ), self );
    end;
end;



{TQRWebPageExtractor}
procedure TQRWebPageExtractor.Paint;
begin
  if csDesigning in Componentstate then
  begin
      inherited Paint;
      with inherited canvas do
      begin
           rectangle(0,0,width,height);
           textout(10,10,self.Name);
      end;
      PaintCorners;
  end;
end;

procedure TQRWebPageExtractor.Print(OfsX, OfsY : integer);
begin
    if parentreport.Exporting and (parentreport.ExportFilter is TQRGHTMLDocumentFilter) then
    begin
        TQRGHTMLDocumentFilter(parentreport.ExportFilter).acceptcontrol(
                              qrprinter.XPos(OfsX + self.Size.Left),
                              qrprinter.YPos(OfsY+ self.size.top ), self );
    end;
end;

procedure TQRWebPageExtractor.setDisplayFrame(  value : string);
begin
      if (csLoading in ComponentState) or  (trim(value)='') or validateControl(value, 'TQRReportFrame', TQRCustomband(Parentreport.Controls[0])) then
        FDisplayFrame := value;
end;

procedure TQRWebPageExtractor.setContentFrame(  value : string);
begin
      if (csLoading in ComponentState) or  (trim(value)='') or validateControl(value, 'TQRReportFrame', TQRCustomband(Parentreport.Controls[0])) then
        FContentFrame := value;
end;

procedure TQRWebPageExtractor.setSelectButton(  value : string);
begin
      if (csLoading in ComponentState) or  (trim(value)='') or validateControl(value, 'TQRWebButton', TQRCustomband(Parentreport.Controls[0])) then
        FSelectButton := value;
end;

procedure TQRWebPageExtractor.setPageInput(  value : string);
begin
      if (csLoading in ComponentState) or  (trim(value)='') or validateControl(value, 'TQRWebInput', TQRCustomband(Parentreport.Controls[0])) then
        FPageInput := value;
end;

procedure TQRWebPageExtractor.setPageLabel(  value : string);
begin
      if (csLoading in ComponentState) or  (trim(value)='') or validateControl(value, 'TQRWebLabel', TQRCustomband(Parentreport.Controls[0])) then
        FPageLabel := value;
end;

{TQRWebIndex setters }
procedure TQRWebIndex.setIndexFrame(  value : string);
begin
      if (csLoading in ComponentState) or  (trim(value)='') or validateControl(value, 'TQRReportFrame', TQRCustomband(Parentreport.Controls[0])) then
        FIndexFrame := value;
end;

procedure TQRWebIndex.setContentFrame(  value : string);
begin
      if (csLoading in ComponentState) or  (trim(value)='') or validateControl(value, 'TQRReportFrame', TQRCustomband(Parentreport.Controls[0])) then
        FContentFrame := value;
end;

procedure TQRWebIndex.setIndexButton(  value : string);
begin
      if (csLoading in ComponentState) or  (trim(value)='') or validateControl(value, 'TQRWebButton', TQRCustomband(Parentreport.Controls[0])) then
        FIndexButton := value;
end;

procedure TQRWebIndex.Paint;
begin
  if csDesigning in Componentstate then
  begin
      inherited Paint;
      with inherited canvas do
      begin
           rectangle(0,0,width,height);
           textout(10,10,self.Name);
      end;
      PaintCorners;
  end;
end;

procedure TQRWebIndex.Print(OfsX, OfsY : integer);
begin
    if parentreport.Exporting and (parentreport.ExportFilter is TQRGHTMLDocumentFilter) then
    begin
        TQRGHTMLDocumentFilter(parentreport.ExportFilter).acceptcontrol(
                              qrprinter.XPos(OfsX + self.Size.Left),
                              qrprinter.YPos(OfsY+ self.size.top ), self );
    end;
end;

{TQRWebButton setters }
constructor TQRWebButton.Create(Owner : TComponent);
begin
     inherited Create(Owner);
     self.Alignment := taCenter;
     self.VerticalAlignment := TTextlayout.tlCenter;
     self.QRWebColor := '#E0E0E0';
     self.QRWebFlashColor := '#E0E0E0';
     self.ReportWindowLeft := 100;
     self.ReportWindowTop := 100;
     self.ReportWindowHeight := 400;
     self.ReportWindowWidth := 400;
end;

procedure TQRWebButton.Paint;
begin
    inherited Paint;
end;

procedure TQRWebButton.setDisplayControl(  value : string);
begin
      if (csLoading in ComponentState) or  (trim(value)='') or validateControl(value, 'TQRReportFrame', TQRCustomband(Parentreport.Controls[0])) then
        FDisplayControl := value;
end;

procedure TQRWebButton.setStatusLabel(  value : string);
begin
     if  (csLoading in ComponentState) or  (trim(value)='') or validateControl(value, 'TQRWebLabel', TQRCustomband(Parentreport.Controls[0])) then
        FStatusLabel := value;
end;

procedure TQRWebButton.setPageLabel(  value : string);
begin
     if (csLoading in ComponentState) or  (trim(value)='') or validateControl(value, 'TQRWebLabel', TQRCustomband(Parentreport.Controls[0])) then
        FPageLabel := value;
end;

procedure TQRWebButton.setWebInputName(  value : string);
var
   bits : TStringlist;
   n : integer;
begin
      bits := TStringlist.Create;
      if pos(',',trim(value)) > 0 then
          splitstring(trim(value), ',', bits)
      else
          splitstring(trim(value), ' ', bits);

      if not (csLoading in ComponentState) then
      begin
         for n := 0 to bits.Count-1 do
           if not (validateControl( bits[n],'TQRWebInput',TQRCustomband(Parentreport.Controls[0]))
                 or (validateControl( bits[n],'TQRWebDropList',TQRCustomband(Parentreport.Controls[0]))) ) then
           begin
              showmessage( ''''+bits[n]+''' is not a WebInput or Dropdown control name');
              exit;
           end;
      end;
      FWebInputName := value;
      bits.Free;
end;

{TQRWebPageselect setters}
procedure TQRWebPageselect.setTargetFrame(  value : string);
begin
     if (csLoading in ComponentState) or  (trim(value)='') or validateControl(value, 'TQRReportFrame', TQRCustomband(Parentreport.Controls[0])) then
        FTargetFrame := value;
end;

procedure TQRWebPageselect.setPageButton(  value : string);
begin
     if (csLoading in ComponentState) or  (trim(value)='') or validateButton(value, TQRCustomband(Parentreport.Controls[0])) then
        FPageButton := value;
end;

procedure TQRWebPageselect.setPageInput(  value : string);
begin
     if (csLoading in ComponentState) or  (trim(value)='') or validateControl(value, 'TQRWebInput', TQRCustomband(Parentreport.Controls[0])) then
        FPageInput := value;
end;

procedure TQRWebPageselect.setPageLabel(  value : string);
begin
     if (csLoading in ComponentState) or  (trim(value)='') or validateControl(value, 'TQRWebLabel', TQRCustomband(Parentreport.Controls[0])) then
        FPageLabel := value;
end;

{TQRWebFinder setters}
procedure TQRWebFinder.setTargetFrame(  value : string);
begin
     if (csLoading in ComponentState) or  (trim(value)='') or validateControl(value, 'TQRReportFrame', TQRCustomband(Parentreport.Controls[0])) then
        FTargetFrame := value;
end;

procedure TQRWebFinder.setSearchButton(  value : string);
begin
     if (csLoading in ComponentState) or  (trim(value)='') or validateButton(value, TQRCustomband(Parentreport.Controls[0])) then
        FSearchButton := value;
end;

procedure TQRWebFinder.setNextButton(  value : string);
begin
     if (csLoading in ComponentState) or  (trim(value)='') or validateButton(value, TQRCustomband(Parentreport.Controls[0])) then
        FNextButton := value;
end;

procedure TQRWebFinder.setSearchCaseCheck(  value : string);
begin
     if (csLoading in ComponentState) or  (trim(value)='') or validateControl(value, 'TQRWebCheckBox', TQRCustomband(Parentreport.Controls[0])) then
        FSearchCaseCheck := value;
end;

procedure TQRWebFinder.setSearchInput(  value : string);
begin
     if (csLoading in ComponentState) or  (trim(value)='') or validateControl(value, 'TQRWebInput', TQRCustomband(Parentreport.Controls[0])) then
        FSearchInput := value;
end;

procedure TQRWebFinder.setSearchJumpCheck(  value : string);
begin
     //if (trim(value)='') or validateCheckBox(value, TQRCustomband(Parentreport.Controls[0])) then
     if (csLoading in ComponentState) or  (trim(value)='') or validateControl(value, 'TQRWebCheckBox', TQRCustomband(Parentreport.Controls[0])) then
        FSearchJumpCheck := value;
end;

procedure TQRWebFinder.setSearchWordCheck(  value : string);
begin
     //if (trim(value)='') or validateCheckBox(value, TQRCustomband(Parentreport.Controls[0])) then
     if (csLoading in ComponentState) or  (trim(value)='') or validateControl(value, 'TQRWebCheckBox', TQRCustomband(Parentreport.Controls[0])) then
        FSearchWordCheck := value;
end;

procedure TQRWebFinder.setSearchLabel(  value : string);
begin
     //if (trim(value)='') or validateLabel(value, TQRCustomband(Parentreport.Controls[0])) then
     if (csLoading in ComponentState) or  (trim(value)='') or validateControl(value, 'TQRWebLabel', TQRCustomband(Parentreport.Controls[0])) then
        FSearchLabel := value;
end;

{TQRReportFrame setters}
procedure TQRReportFrame.setContentFrame(  value : string);
begin
     //if (trim(value)='') or validateRepFrame(value, TQRCustomband(Parentreport.Controls[0])) then
     if (csLoading in ComponentState) or  (trim(value)='') or validateControl(value, 'TQRReportFrame', TQRCustomband(Parentreport.Controls[0])) then
        FContentFrame := value;
end;

{TQRSplitter setters}
procedure TQRWebSplitter.setTopSplitterName(  value : string);
begin
     if (csLoading in ComponentState) or  (trim(value)='') or validateAny(value, TQRCustomband(Parentreport.Controls[0])) then
        FTopSplitterName := value;
end;

procedure TQRWebSplitter.setLeftFrame(  value : string);
begin
     if (csLoading in ComponentState) or  (trim(value)='') or validateControl(value, 'TQRReportFrame', TQRCustomband(Parentreport.Controls[0])) then
        FLeftFrame := value;
end;

procedure TQRWebSplitter.setRightFrame(  value : string);
begin
     if (csLoading in ComponentState) or  (trim(value)='') or validateControl(value, 'TQRReportFrame', TQRCustomband(Parentreport.Controls[0])) then
        FRightFrame := value;
end;

procedure TQRWebSplitter.setStatusLabel(  value : string);
begin
     //if (trim(value)='') or validateLabel(value, TQRCustomband(Parentreport.Controls[0])) then
     if (csLoading in ComponentState) or  (trim(value)='') or validateControl(value, 'TQRWebLabel', TQRCustomband(Parentreport.Controls[0])) then
        FStatusLabel := value;
end;

procedure TQRWebMenu.Prepare;
var
   k : integer;
   tmpBand : TQRCustomband;
begin
     inherited Prepare;
     tmpband := TQRCustomband(parentreport.Controls[0]);
     // make options list and submenu list
     self.MenuOptions := '';
     self.SubMenus := '';
     for k := 0 to tmpBand.ControlCount-1 do
     begin
        if tmpBand.Controls[k] is TQRWebMenu then
        begin
            if TQRWebMenu(tmpBand.Controls[k]).ParentMenu=self.Name then
            begin
                 self.SubMenus := self.SubMenus + tmpBand.Controls[k].Name + ',';
                 self.MenuOptions := self.MenuOptions + tmpBand.Controls[k].Name + ',';
            end;
        end;
        if tmpBand.Controls[k] is TQRWebMenuOption then
        begin
            if TQRWebMenuOption(tmpBand.Controls[k]).ParentMenu=self.Name then
            begin
                 self.MenuOptions := self.MenuOptions + tmpBand.Controls[k].Name + ',';
            end;
        end;
     end;

end;

procedure TQRWebMenu.setParentMenu( value : string);
begin
     //if (trim(value)='') or validateMenu(value, TQRCustomband(Parentreport.Controls[0])) then
     if (trim(value)='') or validateControl(value, 'TQRWebMenu', TQRCustomband(Parentreport.Controls[0])) then
        FParentMenu := value;
end;

procedure TQRWebMenuOption.setParentMenu( value : string);
begin
     //if (trim(value)='') or validateMenu(value, TQRCustomband(Parentreport.Controls[0]))  or (trim(value)='') then
     if (trim(value)='') or validateControl(value, 'TQRWebMenu', TQRCustomband(Parentreport.Controls[0])) then
         FParentMenu := value;
end;


{TQRWebTabs}
constructor TQRWebTabs.Create(Owner : TComponent);
begin
    inherited Create(Owner);
    FSelectedColor := '#808080';
    FSelectedFontColor := '#808080';
    //FTabButtons := TStringlist.Create;
end;

destructor TQRWebTabs.Destroy;
begin
      //FTabButtons.free;
      inherited Destroy;
end;

procedure TQRWebTabs.setSelectedColor( value : string);
begin
     if not ValidateQRWebColor(value) then exit;
     FSelectedColor := value;
end;

procedure TQRWebTabs.setSelectedFontColor( value : string);
begin
     if not ValidateQRWebColor(value) then exit;
     FSelectedFontColor := value;
end;

procedure TQRWebTabs.setTabButtons( value : string);
var
   bits : TStringlist;
   n : integer;
begin
      bits := TStringlist.Create;
      if pos(',',trim(value)) > 0 then
          splitstring(trim(value), ',', bits)
      else
          splitstring(trim(value), ' ', bits);

      if not (csLoading in ComponentState) then
      begin
         for n := 0 to bits.Count-1 do
           if not validateControl( bits[n],'TQRWebButton',TQRCustomband(Parentreport.Controls[0])) then
           begin
              showmessage( ''''+bits[n]+''' is not a TQRWebButton control name');
              exit;
           end;
      end;
      FTabButtons := value;
      bits.Free;
end;

procedure TQRWebTabs.Paint;
begin
  if csDesigning in Componentstate then
  begin
      inherited Paint;
      with inherited canvas do
      begin
           rectangle(0,0,width,height);
           textout(10,10,self.Name);
      end;
      PaintCorners;
  end;
end;

procedure TQRWebTabs.Print(OfsX, OfsY : integer);
begin
    if parentreport.Exporting and (parentreport.ExportFilter is TQRGHTMLDocumentFilter) then
    begin
        TQRGHTMLDocumentFilter(parentreport.ExportFilter).acceptcontrol(
                              qrprinter.XPos(OfsX + self.Size.Left),
                              qrprinter.YPos(OfsY+ self.size.top ), self );
    end;
end;

{TQRWebCheckBox}
constructor TQRWebCheckBox.Create( owner : TComponent) ;
{$ifdef QRDEMO}
var
    ff : TForm;
    QRC : TCustomQuickrep;
{$endif}
begin
      inherited Create(owner );
{$ifdef QRDEMO}
     if (csDesigning in Componentstate) and not (csLoading in Componentstate) then
     begin
          //showmessage( 'New ' +  Name + ' parent ' + owner.Name );
          if (owner is TForm) and not (csloading in owner.ComponentState) then
          begin
             ff := TForm(owner);
             QRC := TCustomQuickrep(ff.Controls[0]);
             //showmessage(  ' parent band ' +  inttostr(TQRCustomband(QRC.Controls[0]).Controlcount) );
             if TQRCustomband(QRC.Controls[0]).Controlcount > 3  then
                  raise exception.Create('No More than 4 web controls in the trial version');
          end;
     end;
{$endif}

end;

procedure TQRWebCheckBox.Print(OfsX, OfsY : integer);
begin
    if parentreport.Exporting and (parentreport.ExportFilter is TQRGHTMLDocumentFilter) then
    begin
        TQRGHTMLDocumentFilter(parentreport.ExportFilter).acceptcontrol(
                              qrprinter.XPos(OfsX + self.Size.Left),
                              qrprinter.YPos(OfsY+ self.size.top ), self );
    end;
end;

procedure TQRWebCheckBox.Paint;
var
    tbmp : TBitmap;
begin
  Canvas.Pen:=Pen;
  Canvas.Brush:=Brush;
  if assigned(Font) then
              canvas.Font.Assign(Font);
  canvas.Rectangle(clientrect);
  if self.FCBStyle=TQRCheckboxStyle.cbHtml then
  begin
    canvas.moveto(clientrect.Right-clientrect.Height,clientrect.top);
    canvas.lineto(clientrect.Right-clientrect.Height,clientrect.top+clientrect.Height);
  end;
  if self.FCBStyle<>TQRCheckboxStyle.cbImage  then
  begin
    canvas.TextOut(clientrect.Left+4,clientrect.Top + 2, FText);
  end
  else
  begin
     if fileexists(self.DesignBMPFile) then
     begin
       tbmp:= TBitmap.Create;
       try
         tbmp.LoadFromFile(self.DesignBMPFile);
         canvas.Draw(0,0,tbmp);
       except

       end;
       tbmp.Free;
     end
     else
       canvas.TextOut(clientrect.Left+4,clientrect.Top + 2, 'Not found ' + DesignBMPFile);
  end;
  PaintCorners;
end;

{TQRWebFinder }
constructor TQRWebFinder.Create( AOwner : TComponent );
{$ifdef QRDEMO}
var
    ff : TForm;
    QRC : TCustomQuickrep;
{$endif}
begin
      inherited Create(AOwner);
{$ifdef QRDEMO}
     if (csDesigning in Componentstate) and not (csLoading in Componentstate) then
     begin
          //showmessage( 'New ' +  Name + ' parent ' + owner.Name );
          if (owner is TForm) and not (csloading in owner.ComponentState) then
          begin
             ff := TForm(owner);
             QRC := TCustomQuickrep(ff.Controls[0]);
             //showmessage(  ' parent band ' +  inttostr(TQRCustomband(QRC.Controls[0]).Controlcount) );
             if TQRCustomband(QRC.Controls[0]).Controlcount > 3  then
                  raise exception.Create('No More than 4 web controls in the trial version');
          end;
     end;
{$endif}
end;


procedure TQRWebFinder.Print(OfsX, OfsY : integer);
begin
    if parentreport.Exporting and (parentreport.ExportFilter is TQRGHTMLDocumentFilter) then
    begin
        TQRGHTMLDocumentFilter(parentreport.ExportFilter).acceptcontrol(
                              qrprinter.XPos(OfsX + self.Size.Left),
                              qrprinter.YPos(OfsY+ self.size.top ), self );
    end;
end;

procedure TQRWebFinder.Paint;
begin
  if csDesigning in Componentstate then
  begin
      inherited Paint;
      with inherited canvas do
      begin
           rectangle(0,0,width,height);
           textout(10,10,self.Name);
      end;
      PaintCorners;
  end;
end;

{TQRWebInput}
constructor TQRWebInput.Create(Owner : TComponent);
{$ifdef QRDEMO}
var
    ff : TForm;
    QRC : TCustomQuickrep;
{$endif}
begin
     inherited create( Owner);
     Frame.DrawTop := true;
     Frame.DrawLeft := true;
     Frame.DrawRight := true;
     Frame.DrawBottom := true;
{$ifdef QRDEMO}
     if (csDesigning in Componentstate) and not (csLoading in Componentstate) then
     begin
          //showmessage( 'New ' +  Name + ' parent ' + owner.Name );
          if (owner is TForm) and not (csloading in owner.ComponentState) then
          begin
             ff := TForm(owner);
             QRC := TCustomQuickrep(ff.Controls[0]);
             //showmessage(  ' parent band ' +  inttostr(TQRCustomband(QRC.Controls[0]).Controlcount) );
             if TQRCustomband(QRC.Controls[0]).Controlcount > 3  then
                  raise exception.Create('No More than 4 web controls in the trial version');
          end;
     end;
{$endif}


end;

procedure TQRWebInput.Print(OfsX, OfsY : integer);
begin
    if parentreport.Exporting and (parentreport.ExportFilter is TQRGHTMLDocumentFilter) then
    begin
        TQRGHTMLDocumentFilter(parentreport.ExportFilter).acceptcontrol(
                              qrprinter.XPos(OfsX + self.Size.Left),
                              qrprinter.YPos(OfsY+ self.size.top ), self );
    end;
end;

{TQRWebSplitter}
constructor TQRWebSplitter.Create(Owner: TComponent);
begin
     inherited Create(Owner);
     self.Shape := qrsRectangle;
     self.Pen.Style := psSolid;
     self.Brush.Style := bsSolid;
     QRWebColor := '#FFFFFF';
end;

procedure TQRWebSplitter.Print(OfsX, OfsY : integer);
begin
    if parentreport.Exporting and (parentreport.ExportFilter is TQRGHTMLDocumentFilter) then
    begin
        TQRGHTMLDocumentFilter(parentreport.ExportFilter).acceptcontrol(
                              qrprinter.XPos(OfsX + self.Size.Left),
                              qrprinter.YPos(OfsY+ self.size.top ), self );
    end;
end;

procedure TQRWebSplitter.Paint;
begin
    self.Shape := qrsRectangle;
    self.Pen.Style := psSolid;
    self.Brush.Style := bsSolid;
    inherited Paint;
end;

{TQRWebScriptButton}

{TQRWebLabel}
constructor TQRWebLabel.Create(Owner : TComponent) ;
{$ifdef QRDEMO}
var
    ff : TForm;
    QRC : TCustomQuickrep;
{$endif}
begin
     inherited create(Owner);
     FWebStyle := TStringlist.Create;
     FClickScript := TStringlist.Create;
     Autosize := false;
     FQRWebColor := '#FFFFFF';
     FQRWebFlashColor := '#FFFFFF';
     FFlashColor := clSilver;
{$ifdef QRDEMO}
     if (csDesigning in Componentstate) {and not (csLoading in Componentstate)} then
     begin
          //showmessage( 'New ' +  Name + ' parent ' + owner.Name );
          if (owner is TForm) and not (csloading in owner.ComponentState) then
          begin
             ff := TForm(owner);
             QRC := TCustomQuickrep(ff.Controls[0]);
             //showmessage(  ' parent band ' +  inttostr(TQRCustomband(QRC.Controls[0]).Controlcount) );
             if TQRCustomband(QRC.Controls[0]).Controlcount > 3  then
                  raise exception.Create('No More than 4 web controls in the trial version');
          end;
     end;
{$endif}
end;

destructor TQRWebLabel.Destroy;
begin
     FWebStyle.Free;
     FClickScript.Free;
     inherited destroy;
end;

procedure TQRWebLabel.setQRWebColor( value : string );
begin
     if not ValidateQRWebColor(value) then exit;
     FQRWebColor := value;
     self.Color := WebColorToVCLColor(value);
end;

procedure TQRWebLabel.setQRWebFlashColor( value : string );
begin
     if not ValidateQRWebColor(value) then exit;
     FQRWebFlashColor := value;
     self.FlashColor := WebColorToVCLColor(value);
end;

procedure TQRWebLabel.Paint;
var
    xoff, yoff, crad : integer;
begin
  if csDesigning in Componentstate then
  begin
      //inherited Paint;
      with inherited canvas do
      begin
           brush.Style := bsSolid;
           brush.Color := color;
           if self.BorderStyle <> b_none then
           begin
              pen.Style := psSolid;
              if self.BorderPixelWidth>0 then
                        pen.Width := self.BorderPixelWidth;
              pen.Color := self.BorderColor;
           end;
           if self.RoundedCorners then
           begin
               crad := round( self.CornerRadius*2.0);
               roundrect( pen.width, pen.width, self.Width-pen.width+1, self.Height-pen.width+1, crad, crad);
           end
           else
               rectangle(0,0,width,height);

           xoff := pen.Width+1;
           yoff := pen.width+1;
           font.Assign(self.Font);
           if Alignment=Talignment.taRightJustify then
                     xoff := width-textwidth(Caption)-pen.width
           else if Alignment=Talignment.taCenter then
                     xoff := (width-textwidth(Caption)-pen.width) div 2;

           if self.VerticalAlignment=TTextlayout.tlBottom then
                     yoff := height-textheight(Caption)-pen.width
           else if self.VerticalAlignment=TTextlayout.tlCenter then
                     yoff := (height-textheight(Caption)-pen.Width) div 2;
           setBkMode( canvas.Handle, windows.TRANSPARENT);
           textout(xoff,yoff,Caption);
      end;
      PaintCorners;
  end;
end;

procedure TQRWebLabel.Print(OfsX, OfsY : integer);
begin
    if parentreport.Exporting and (parentreport.ExportFilter is TQRGHTMLDocumentFilter) then
    begin
        TQRGHTMLDocumentFilter(parentreport.ExportFilter).acceptcontrol(
                              qrprinter.XPos(OfsX + self.Size.Left),
                              qrprinter.YPos(OfsY+ self.size.top ), self );
    end;
end;

{TQRReportFrame}
constructor TQRReportFrame.Create(Owner : TComponent);
{$ifdef QRDEMO}
var
    ff : TForm;
    QRC : TCustomQuickrep;
{$endif}
begin
     inherited Create(Owner);
     FWebStyle := TStringlist.Create;
{$ifdef QRDEMO}
     if (csDesigning in Componentstate) {and not (csLoading in Componentstate)} then
     begin
          //showmessage( 'New ' +  Name + ' parent ' + owner.Name );
          if (owner is TForm) and not (csloading in owner.ComponentState) then
          begin
             ff := TForm(owner);
             QRC := TCustomQuickrep(ff.Controls[0]);
             //showmessage(  ' parent band ' +  inttostr(TQRCustomband(QRC.Controls[0]).Controlcount) );
             if TQRCustomband(QRC.Controls[0]).Controlcount > 3  then
                  raise exception.Create('No More than 4 web controls in the trial version');
          end;
     end;
{$endif}
end;

destructor TQRReportFrame.Destroy;
begin
     FWebStyle.Free;
     inherited destroy;
end;

procedure TQRReportFrame.Print(OfsX, OfsY : integer);
begin
    if parentreport.Exporting and (parentreport.ExportFilter is TQRGHTMLDocumentFilter) then
    begin
        TQRGHTMLDocumentFilter(parentreport.ExportFilter).AcceptControl(
                              qrprinter.XPos(OfsX + self.Size.Left),
                              qrprinter.YPos(OfsY+ self.size.top ), self );
    end;
end;

procedure TQRReportFrame.Paint;
var
     crad : integer;
begin
  if csDesigning in Componentstate then
  begin
      inherited Paint;
      with inherited canvas do
      begin
           brush.Style := bsClear;
           pen.Style := psSolid;
           pen.Color := self.FBorderColor;
           if self.FBorderPixelWidth>0 then
                       pen.Width := FBorderPixelWidth
           else
           begin
              if self.FBorderWidth=b_thin then
                       pen.Width := 1
              else if self.FBorderWidth=b_medium then
                       pen.Width := 3
              else if self.FBorderWidth=b_thick then
                       pen.Width := 5
           end;
           if self.RoundedCorners then
           begin
               crad := round( self.CornerRadius*1.8);
               roundrect( pen.width, pen.width, self.Width-pen.width+1, self.Height-pen.width+1, crad, crad);
           end
           else
               rectangle(0,0,width,height);
           textout(10,10,self.Name);
      end;
      PaintCorners;
  end;
end;

procedure TQRWebInput.Paint;
begin
  if csDesigning in Componentstate then
  begin
      inherited Paint;
      with inherited canvas do
      begin
           brush.Style := bsClear;
           pen.Style := psSolid;
           pen.Color := self.FBorderColor;
           if self.FBorderPixelWidth>0 then
                       pen.Width := FBorderPixelWidth
           else
           begin
              if self.FBorderWidth=b_thin then
                       pen.Width := 1
              else if self.FBorderWidth=b_medium then
                       pen.Width := 3
              else if self.FBorderWidth=b_thick then
                       pen.Width := 5
           end;
           rectangle(0,0,width,height);
           textout(5,5,self.Name);
      end;
      PaintCorners;
  end;
end;

{TQRWebPageSelect}

procedure TQRWebPageSelect.Paint;
begin
  if csDesigning in Componentstate then
  begin
      inherited Paint;
      with inherited canvas do
      begin
           rectangle(0,0,width,height);
           textout(10,10,self.Name);
      end;
      PaintCorners;
  end;
end;


procedure TQRWebPageSelect.Print(OfsX, OfsY : integer);
begin
    if parentreport.Exporting and (parentreport.ExportFilter is TQRGHTMLDocumentFilter) then
    begin
        TQRGHTMLDocumentFilter(parentreport.ExportFilter).acceptcontrol(
                              qrprinter.XPos(OfsX + self.Size.Left),
                              qrprinter.YPos(OfsY+ self.size.top ), self );
    end;
end;

end.
