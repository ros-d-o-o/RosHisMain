unit MipsComp;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  StdCtrls, Mask, Grids, Buttons, DB, DbCtrls, ComCtrls, ExtCtrls, CalPop97, 
  Variants, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

const
   m_DaysPerMonth: array[1..12] of Integer =
    (31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31);

type
  PTDateTime = ^TDateTime;
  TDay = string[2];
  TDayArray = array[1..7] of TDay;
  TDayOfWeek = 1..7;
  TDayName = class(TPersistent)
  private
    FMonday: TDay;
    FTuesday: TDay;
    FWednesday: TDay;
    FThursday: TDay;
    FFriday: TDay;
    FSaturday: TDay;
    FSunday: TDay;
  protected
  public
    constructor Create;
    destructor Destroy; override;
  published
    property Monday: TDay read FMonday write FMonday;
    property Tuesday: TDay read FTuesday write FTuesday;
    property Wednesday: TDay read FWednesday write FWednesday;
    property Thursday: TDay read FThursday write FThursday;
    property Friday: TDay read FFriday write FFriday;
    property Saturday: TDay read FSaturday write FSaturday;
    property Sunday: TDay read FSunday write FSunday;
  end;

  TMonth = string[15];
  TMonthArray = array[1..12] of TMonth;
  TMonthName = class(TPersistent)
  private
    FJanuary: TMonth;
    FFebruary: TMonth;
    FMarch: TMonth;
    FApril: TMonth;
    FMay: TMonth;
    FJune: TMonth;
    FJuly: TMonth;
    FAugust: TMonth;
    FSeptember: TMonth;
    FOctober: TMonth;
    FNovember: TMonth;
    FDecember: TMonth;
  protected
  public
    constructor Create;
    destructor Destroy; override;
  published
    property January: TMonth read FJanuary write FJanuary;
    property February: TMonth read FFebruary write FFebruary;
    property March: TMonth read FMarch write FMarch;
    property April: TMonth read FApril write FApril;
    property May: TMonth read FMay write FMay;
    property June: TMonth read FJune write FJune;
    property July: TMonth read FJuly write FJuly;
    property August: TMonth read FAugust write FAugust;
    property September: TMonth read FSeptember write FSeptember;
    property October: TMonth read FOctober write FOctober;
    property November: TMonth read FNovember write FNovember;
    property December: TMonth read FDecember write FDecember;
  end;

  TDateBtnStyle = (btsDropDown, btsCalendar);

  TDateEdit97 = class(TEdit)
  private
    FCanClear : boolean;
    FBtnPopup,
    FBtnClear : TBitBtn;
    FBtnDateStyle: tDateBtnStyle;
    FColorTitle,
    FColorDates,
    FColorArrow,
    FColorVal: TColor;
    FDate: TDateTime;
    FOnDateChange: TNotifyEvent;
    FDayName: TDayName;
    FMonthName: TMonthName;
    FStartOfWeek: TDayOfWeek;
    lstDates: TList;
    frmCalendar: TfrmCalPop97;
    Token: Integer;
    procedure SetToken;
    procedure SelectToken;
    procedure SetSeperators;
    procedure SetStartOfWeek(Value: TDayOfWeek);
  protected
    nSep1, nSep2: Integer;
    procedure SetCanClear (value : boolean);
    procedure WMSize(var message: TWMSize); message WM_SIZE;
    function GetDate: TDateTime;
    procedure SetDate(dtArg: TDateTime);
    function GetDayArray: TDayArray;
    function GetMonthArray: TMonthArray;
    procedure SetBtnDateStyle (value : tDateBtnStyle);
    procedure KeyPress(var Key: char); override;
    procedure KeyDown(var Key: Word; Shift: TShiftState); override;
    procedure MouseUp(Button: TMouseButton; ShiftState: TShiftState; X, Y: Integer); override;
    procedure DoExit; override;
    procedure DoEnter; override;
    procedure PopupCalendar (Sender: TObject);
    procedure ClearDate (Sender: TObject);
  public
    procedure Loaded; override;
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure CreateParams(var Params: TCreateParams); override;
    property Date: TDateTime read GetDate write SetDate;
    property DayArray: TDayArray read GetDayArray;
    property MonthArray: TMonthArray read GetMonthArray;
    function DateInList(dt: TDateTime): Boolean;
    procedure AddValidDate(dt: TDateTime);
    procedure ClearValidDates;
  published
    property OnDateChange: TNotifyEvent read FOnDateChange write FOnDateChange;
    property ButtonDateStyle: tDateBtnStyle read FBtnDateStyle write SetBtnDateStyle default btsCalendar;
    property CanClear: boolean read FCanClear write SetCanClear default true;
    property DayNames: TDayName read FDayName write FDayName;
    property MonthNames: TMonthName read FMonthName write FMonthName;
    property StartOfWeek: TDayOfWeek read FStartOfWeek write SetStartOfWeek default 1;
    property ColorValidDate : TColor read FColorVal write FColorVal default clMaroon;
    property ColorArrow : tColor read FColorArrow write FColorArrow default clBlack;
    property ColorDates : tColor read FColorDates write FColorDates default clBlack;
    property ColorTitle : tColor read FColorTitle write FColorTitle default clNavy;
  end;

  TOrientation = (oHorizontal, oVertical);

  TDateFromTo97 = class(TPanel)
  private
	 { Private declarations }
	 FOnChange : TNotifyEvent;
	 procedure PlaceComponents;
	 procedure SetOrientation (value : tOrientation);
	 function GetLabelFrom : string;
	 function GetLabelTo : string;
	 procedure SetLabelFrom (value : string);
	 procedure SetLabelTo (value : string);
	 function GetDateFrom : tDateTime;
	 function GetDateTo : tDateTime;
	 procedure SetDateFrom (value : tDateTime);
	 procedure SetDateTo (value : tDateTime);
	 function GetColorVal : tColor;
	 function GetColorArrow : tColor;
	 function GetColorDates : tColor;
	 function GetColorTitle : tColor;
	 procedure SetColorVal (value : tColor);
	 procedure SetColorArrow (value : tColor);
	 procedure SetColorDates (value : tColor);
	 procedure SetColorTitle (value : tColor);
	 function GetBtnDateStyle : tDateBtnStyle;
	 procedure SetBtnDateStyle (value : tDateBtnStyle);
	 function GetCanClear : boolean;
	 procedure SetCanClear (value : boolean);
	 function GetDayName : tDayName;
	 procedure SetDayName (value : tDayName);
	 function GetMonthName : tMonthName;
	 procedure SetMonthName (value : tMonthName);
	 function GetStartOfWeek : tDayOfWeek;
	 procedure SetStartOfWeek (value : tDayOfWeek);
  protected
	 { Protected declarations }
	 Procedure Notify;
  public
	 { Public declarations }
	 FLabelFrom,
	 FLabelTo   : TLabel;
	 FDateFrom,
	 FDateTo   : TDateEdit97;
	 FOrientation : tOrientation;
	 Constructor Create(AOwner:TComponent); override;
	 Destructor Destroy; override;
	 Procedure Loaded; override;
	 property DateFrom: tDateTime read GetDateFrom write SetDateFrom;
	 property DateTo: tDateTime read GetDateTo write SetDateTo;
  published
	 { Published declarations }
	 property OnChange: TNotifyEvent read FOnChange write FOnChange;
	 property PanelOrientation : tOrientation read FOrientation write SetOrientation default oHorizontal;
	 property TextFrom: String read GetLabelFrom write SetLabelFrom;
	 property TextTo: String read GetLabelTo write SetLabelTo;
	 {for DateEditFrom and DateEditTo properties}
	 property ColorValidDate : TColor read GetColorVal write SetColorVal default clMaroon;
	 property ColorArrow : tColor read GetColorArrow write SetColorArrow default clBlack;
	 property ColorDates : tColor read GetColorDates write SetColorDates default clBlack;
	 property ColorTitle : tColor read GetColorTitle write SetColorTitle default clNavy;
	 property ButtonDateStyle: tDateBtnStyle read GetBtnDateStyle write SetBtnDateStyle default btsCalendar;
	 property CanClear: boolean read GetCanClear write SetCanClear default true;
	 property DayNames: TDayName read GetDayName write SetDayName;
	 property MonthNames: TMonthName read GetMonthName write SetMonthName;
	 property StartOfWeek: TDayOfWeek read GetStartOfWeek write SetStartOfWeek default 1;
  end;

  TDbDateEdit97 = class(TDateEdit97)
  private
    FDataLink: TFieldDataLink;
    FCanvas: TControlCanvas;
    FAlignment: TAlignment;
    FFocused: Boolean;
    FTextMargin: Integer;
    procedure DataChange(Sender: TObject);
    procedure EditingChange(Sender: TObject);
    function GetDataField: string;
    function GetDataSource: TDataSource;
    function GetField: TField;
    function GetReadOnly: Boolean;
    procedure SetDataField(const Value: string);
    procedure SetDataSource(Value: TDataSource);
    procedure SetFocused(Value: Boolean);
    procedure SetReadOnly(Value: Boolean);
    procedure UpdateData(Sender: TObject);
    procedure WMCut(var message: TMessage); message WM_CUT;
    procedure WMPaste(var message: TMessage); message WM_PASTE;
    procedure CMEnter(var message: TCMEnter); message CM_ENTER;
    procedure CMExit(var message: TCMExit); message CM_EXIT;
  protected
    procedure SetDate(dtArg: TDateTime);
    procedure Change; override;
    procedure KeyPress(var Key: char); override;
    procedure KeyDown(var Key: Word; Shift: TShiftState); override;
    procedure Notification(AComponent: TComponent; Operation: TOperation); override;
    procedure Click; override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    property Field: TField read GetField;
  published
    property DataField: string read GetDataField write SetDataField;
    property DataSource: TDataSource read GetDataSource write SetDataSource;
    property ReadOnly: Boolean read GetReadOnly write SetReadOnly default False;
  end;

  TMipsTable = class(TFDTable)
  private
    { Private declarations }
    FRangeFields : string;
    FRangeValues : Variant;
    FRangeValuesString : string;
    FRangeValuesDim : Integer;
    procedure SetRangeFields(Value:string);
    procedure SetRangeValues(Value:string);
  protected
    { Protected declarations }
    function Locate(const KeyFields: string;
        const KeyValues: Variant; Options: TLocateOptions): Boolean;override;
  public
    { Public declarations }
  published
    { Published declarations }
    property RangeFields : string read FRangeFields write SetRangeFields;
    property RangeValues : string read FRangeValuesString write SetRangeValues;
  end;

  TMaskEdit = class(TCustomMaskEdit)
  private
    FCanvas: TControlCanvas;
    FAlignment: TAlignment;
    FFocused: Boolean;
    function GetTextMargins: TPoint;
    procedure SetFocused(Value: Boolean);
    procedure CMEnter(var Message: TCMEnter); message CM_ENTER;
    procedure CMExit(var Message: TCMExit); message CM_EXIT;
    procedure WMPaint(var Message: TWMPaint); message WM_PAINT;
    procedure SetAlignment(Value : TAlignment);
  protected
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
  published
    property Alignment : TAlignment read FAlignment write SetAlignment;
    property AutoSelect;
    property AutoSize;
    property BorderStyle;
    property CharCase;
    property Color;
    property Ctl3D;
    property DragCursor;
    property DragMode;
    property Enabled;
    property EditMask;
    property Font;
    property MaxLength;
    property ParentColor;
    property ParentCtl3D;
    property ParentFont;
    property ParentShowHint;
    property PasswordChar;
    property PopupMenu;
    property ReadOnly;
    property ShowHint;
    property TabOrder;
    property TabStop;
    property Text;
    property Visible;
    property OnChange;
    property OnClick;
    property OnDblClick;
    property OnDragDrop;
    property OnDragOver;
    property OnEndDrag;
    property OnEnter;
    property OnExit;
    property OnKeyDown;
    property OnKeyPress;
    property OnKeyUp;
    property OnMouseDown;
    property OnMouseMove;
    property OnMouseUp;
    property OnStartDrag;
  end;

(*
  TDateEdit = class(TCustomMaskEdit)
  private
    FCanvas: TControlCanvas;
    FFocused: Boolean;
    function GetTextMargins: TPoint;
    procedure SetFocused(Value: Boolean);
    procedure CMEnter(var Message: TCMEnter); message CM_ENTER;
    procedure CMExit(var Message: TCMExit); message CM_EXIT;
    procedure WMPaint(var Message: TWMPaint); message WM_PAINT;
    procedure SetAlignment(Value : TAlignment);
  protected
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
  published
    property AutoSize;
    property BorderStyle;
    property CharCase;
    property Color;
    property Ctl3D;
    property DragCursor;
    property DragMode;
    property Enabled;
    property Font;
    property MaxLength;
    property ParentColor;
    property ParentCtl3D;
    property ParentFont;
    property ParentShowHint;
    property PasswordChar;
    property PopupMenu;
    property ReadOnly;
    property ShowHint;
    property TabOrder;
    property TabStop;
    property Text;
    property Visible;
    property OnChange;
    property OnClick;
    property OnDblClick;
    property OnDragDrop;
    property OnDragOver;
    property OnEndDrag;
    property OnEnter;
    property OnExit;
    property OnKeyDown;
    property OnKeyPress;
    property OnKeyUp;
    property OnMouseDown;
    property OnMouseMove;
    property OnMouseUp;
    property OnStartDrag;
  end;
*)
  TGetAlignmentEvent = procedure (Sender: TObject; Col, Row: Longint;
    State: TGridDrawState; var Alignment: TAlignment) of object;

  TAlignedStringGrid = class(TStringGrid)
  private
    { Private declarations }
    FOnGetAlignment: TGetAlignmentEvent;
  protected
    { Protected declarations }
    procedure DrawCell(ACol, ARow: Longint; ARect: TRect;
      AState: TGridDrawState); override;
  public
    { Public declarations }
  published
    { Published declarations }
    property OnGetAlignment: TGetAlignmentEvent read FOnGetAlignment write FOnGetAlignment;
  end;
(*
{ TDBLookupControl }

  TDBExtendedLookupControl = class;

  TExtendedDataSourceLink = class(TDataLink)
  private
    FDBLookupControl: TDBExtendedLookupControl;
  protected
    procedure ActiveChanged; override;
    procedure RecordChanged(Field: TField); override;
  end;

  TExtendedListSourceLink = class(TDataLink)
  private
    FDBLookupControl: TDBExtendedLookupControl;
  protected
    procedure ActiveChanged; override;
    procedure DataSetChanged; override;
  end;

  TProcessSearchStringEvent = procedure(Sender : TObject;var SearchStr:string;
                                        var Found:Boolean) of object;

  TDBExtendedLookupControl = class(TCustomControl)
  private
    FLookupSource: TDataSource;
    FDataLink: TExtendedDataSourceLink;
    FListLink: TExtendedListSourceLink;
    FDataFieldName: string;
    FKeyFieldName: string;
    FListFieldName: string;
    FListFieldIndex: Integer;
    FDataField: TField;
    FMasterField: TField;
    FKeyField: TField;
    FListField: TField;
    FListFields: TList;
    FKeyValue: Variant;
    FSearchText: string;
    FLookupMode: Boolean;
    FListActive: Boolean;
    FFocused: Boolean;
    FOnProcessSearchString : TProcessSearchStringEvent;
    function CanModify: Boolean;
    procedure CheckNotCircular;
    procedure CheckNotLookup;
    procedure DataLinkActiveChanged;
    procedure DataLinkRecordChanged(Field: TField);
    function GetBorderSize: Integer;
    function GetDataSource: TDataSource;
    function GetKeyFieldName: string;
    function GetListSource: TDataSource;
    function GetReadOnly: Boolean;
    function GetTextHeight: Integer;
    procedure KeyValueChanged; virtual;
    procedure ListLinkActiveChanged; virtual;
    procedure ListLinkDataChanged; virtual;
    function LocateKey: Boolean;
    procedure ProcessSearchKey(Key: Char);
    procedure SelectKeyValue(const Value: Variant);
    procedure SetDataFieldName(const Value: string);
    procedure SetDataSource(Value: TDataSource);
    procedure SetKeyFieldName(const Value: string);
    procedure SetKeyValue(const Value: Variant);
    procedure SetListFieldName(const Value: string);
    procedure SetListSource(Value: TDataSource);
    procedure SetLookupMode(Value: Boolean);
    procedure SetReadOnly(Value: Boolean);
    procedure WMGetDlgCode(var Message: TMessage); message WM_GETDLGCODE;
    procedure WMKillFocus(var Message: TMessage); message WM_KILLFOCUS;
    procedure WMSetFocus(var Message: TMessage); message WM_SETFOCUS;
  protected
    procedure Notification(AComponent: TComponent;
      Operation: TOperation); override;
    property DataField: string read FDataFieldName write SetDataFieldName;
    property DataSource: TDataSource read GetDataSource write SetDataSource;
    property KeyField: string read GetKeyFieldName write SetKeyFieldName;
    property KeyValue: Variant read FKeyValue write SetKeyValue;
    property ListField: string read FListFieldName write SetListFieldName;
    property ListFieldIndex: Integer read FListFieldIndex write FListFieldIndex default 0;
    property ListSource: TDataSource read GetListSource write SetListSource;
    property ParentColor default False;
    property ReadOnly: Boolean read GetReadOnly write SetReadOnly default False;
    property TabStop default True;
    property OnProcessSearchString : TProcessSearchStringEvent
             read FOnProcessSearchString write FOnProcessSearchString;

  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
  end;

{ TDBExtendedLookupListBox }

  TDBExtendedLookupListBox = class(TDBExtendedLookupControl)
  private
    FRecordIndex: Integer;
    FRecordCount: Integer;
    FRowCount: Integer;
    FBorderStyle: TBorderStyle;
    FPopup: Boolean;
    FKeySelected: Boolean;
    FTracking: Boolean;
    FTimerActive: Boolean;
    FLockPosition: Boolean;
    FMousePos: Integer;
    function GetKeyIndex: Integer;
    procedure KeyValueChanged; override;
    procedure ListLinkActiveChanged; override;
    procedure ListLinkDataChanged; override;
    procedure SelectCurrent;
    procedure SelectItemAt(X, Y: Integer);
    procedure SetBorderStyle(Value: TBorderStyle);
    procedure SetRowCount(Value: Integer);
    procedure StopTimer;
    procedure StopTracking;
    procedure TimerScroll;
    procedure UpdateScrollBar;
    procedure CMCtl3DChanged(var Message: TMessage); message CM_CTL3DCHANGED;
    procedure CMFontChanged(var Message: TMessage); message CM_FONTCHANGED;
    procedure WMCancelMode(var Message: TMessage); message WM_CANCELMODE;
    procedure WMTimer(var Message: TMessage); message WM_TIMER;
    procedure WMVScroll(var Message: TWMVScroll); message WM_VSCROLL;
  protected
    procedure CreateParams(var Params: TCreateParams); override;
    procedure CreateWnd; override;
    procedure KeyDown(var Key: Word; Shift: TShiftState); override;
    procedure KeyPress(var Key: Char); override;
    procedure MouseDown(Button: TMouseButton; Shift: TShiftState;
      X, Y: Integer); override;
    procedure MouseMove(Shift: TShiftState; X, Y: Integer); override;
    procedure MouseUp(Button: TMouseButton; Shift: TShiftState;
      X, Y: Integer); override;
    procedure Paint; override;
    procedure SetBounds(ALeft, ATop, AWidth, AHeight: Integer); override;
  public
    constructor Create(AOwner: TComponent); override;
    property KeyValue;
  published
    property Align;
    property BorderStyle: TBorderStyle read FBorderStyle write SetBorderStyle default bsSingle;
    property Color;
    property Ctl3D;
    property DataField;
    property DataSource;
    property DragCursor;
    property DragMode;
    property Enabled;
    property Font;
    property KeyField;
    property ListField;
    property ListFieldIndex;
    property ListSource;
    property ParentColor;
    property ParentCtl3D;
    property ParentFont;
    property ParentShowHint;
    property PopupMenu;
    property ReadOnly;
    property RowCount: Integer read FRowCount write SetRowCount stored False;
    property ShowHint;
    property TabOrder;
    property TabStop;
    property Visible;
    property OnClick;
    property OnDblClick;
    property OnDragDrop;
    property OnDragOver;
    property OnEndDrag;
    property OnEnter;
    property OnExit;
    property OnKeyDown;
    property OnKeyPress;
    property OnKeyUp;
    property OnMouseDown;
    property OnMouseMove;
    property OnMouseUp;
    property OnStartDrag;
  end;

{ TDBLookupComboBox }

  TExtendedPopupDataList = class(TDBExtendedLookupListBox)
  private
    procedure WMMouseActivate(var Message: TMessage); message WM_MOUSEACTIVATE;
  protected
    procedure CreateParams(var Params: TCreateParams); override;
  public
    constructor Create(AOwner: TComponent); override;
  end;

  TDropDownAlign = (daLeft, daRight, daCenter);

  TDBExtendedLookupComboBox = class(TDBExtendedLookupControl)
  private
    FDataList: TExtendedPopupDataList;
    FButtonWidth: Integer;
    FText: string;
    FDropDownRows: Integer;
    FDropDownWidth: Integer;
    FDropDownAlign: TDropDownAlign;
    FListVisible: Boolean;
    FPressed: Boolean;
    FTracking: Boolean;
    FAlignment: TAlignment;
    FLookupMode: Boolean;
    FOnDropDown: TNotifyEvent;
    FOnCloseUp: TNotifyEvent;
    procedure KeyValueChanged; override;
    procedure ListLinkActiveChanged; override;
    procedure ListMouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure StopTracking;
    procedure TrackButton(X, Y: Integer);
    procedure CMCancelMode(var Message: TCMCancelMode); message CM_CANCELMODE;
    procedure CMCtl3DChanged(var Message: TMessage); message CM_CTL3DCHANGED;
    procedure CMFontChanged(var Message: TMessage); message CM_FONTCHANGED;
    procedure CMGetDataLink(var Message: TMessage); message CM_GETDATALINK;
    procedure WMCancelMode(var Message: TMessage); message WM_CANCELMODE;
    procedure WMKillFocus(var Message: TWMKillFocus); message WM_KILLFOCUS;
  protected
    procedure CreateParams(var Params: TCreateParams); override;
    procedure Paint; override;
    procedure KeyDown(var Key: Word; Shift: TShiftState); override;
    procedure KeyPress(var Key: Char); override;
    procedure MouseDown(Button: TMouseButton; Shift: TShiftState;
      X, Y: Integer); override;
    procedure MouseMove(Shift: TShiftState; X, Y: Integer); override;
    procedure MouseUp(Button: TMouseButton; Shift: TShiftState;
      X, Y: Integer); override;
    procedure SetBounds(ALeft, ATop, AWidth, AHeight: Integer); override;
  public
    constructor Create(AOwner: TComponent); override;
    procedure CloseUp(Accept: Boolean);
    procedure DropDown;
    property KeyValue;
    property ListVisible: Boolean read FListVisible;
    property Text: string read FText;
  published
    property Color;
    property Ctl3D;
    property DataField;
    property DataSource;
    property DragCursor;
    property DragMode;
    property DropDownAlign: TDropDownAlign read FDropDownAlign write FDropDownAlign default daLeft;
    property DropDownRows: Integer read FDropDownRows write FDropDownRows default 7;
    property DropDownWidth: Integer read FDropDownWidth write FDropDownWidth default 0;
    property Enabled;
    property Font;
    property KeyField;
    property ListField;
    property ListFieldIndex;
    property ListSource;
    property ParentColor;
    property ParentCtl3D;
    property ParentFont;
    property ParentShowHint;
    property PopupMenu;
    property ReadOnly;
    property ShowHint;
    property TabOrder;
    property TabStop;
    property Visible;
    property OnClick;
    property OnCloseUp: TNotifyEvent read FOnCloseUp write FOnCloseUp;
    property OnDragDrop;
    property OnDragOver;
    property OnDropDown: TNotifyEvent read FOnDropDown write FOnDropDown;
    property OnEndDrag;
    property OnEnter;
    property OnExit;
    property OnKeyDown;
    property OnKeyPress;
    property OnKeyUp;
    property OnMouseDown;
    property OnMouseMove;
    property OnMouseUp;
    property OnStartDrag;
    property OnProcessSearchString;
  end;
*)

procedure Register;

implementation

uses
  {DBConsts, {DBConsts, {DBConsts, {DBConsts,DBTables,}
  TypInfo;

(*
{ TDBStringProperty }

type
  TDBStringProperty = class(TStringProperty)
  public
    function GetAttributes: TPropertyAttributes; override;
    procedure GetValueList(List: TStrings); virtual; abstract;
    procedure GetValues(Proc: TGetStrProc); override;
  end;

function TDBStringProperty.GetAttributes: TPropertyAttributes;
begin
  Result := [paValueList, paSortList, paMultiSelect];
end;

procedure TDBStringProperty.GetValues(Proc: TGetStrProc);
var
  I: Integer;
  Values: TStringList;
begin
  Values := TStringList.Create;
  try
    GetValueList(Values);
    for I := 0 to Values.Count - 1 do Proc(Values[I]);
  finally
    Values.Free;
  end;
end;

{ TDataFieldProperty }

type
  TDataFieldProperty = class(TDBStringProperty)
  public
    function GetDataSourcePropName: string; virtual;
    procedure GetValueList(List: TStrings); override;
  end;

function TDataFieldProperty.GetDataSourcePropName: string;
begin
  Result := 'DataSource';
end;

procedure TDataFieldProperty.GetValueList(List: TStrings);
var
  Instance: TComponent;
  PropInfo: PPropInfo;
  DataSource: TDataSource;
begin
  Instance := GetComponent(0) as TComponent;
  PropInfo := TypInfo.GetPropInfo(Instance.ClassInfo, GetDataSourcePropName);
  if (PropInfo <> nil) and (PropInfo^.PropType^.Kind = tkClass) then
  begin
    DataSource := TObject(GetOrdProp(Instance, PropInfo)) as TDataSource;
    if (DataSource <> nil) and (DataSource.DataSet <> nil) then
      DataSource.DataSet.GetFieldNames(List);
  end;
end;

{ TLookupSourceProperty }

type
  TLookupSourceProperty = class(TDBStringProperty)
  public
    procedure GetValueList(List: TStrings); override;
  end;

procedure TLookupSourceProperty.GetValueList(List: TStrings);
begin
  with GetComponent(0) as TField do
    if DataSet <> nil then DataSet.GetFieldNames(List);
end;

{ TLookupDestProperty }

type
  TLookupDestProperty = class(TDBStringProperty)
  public
    procedure GetValueList(List: TStrings); override;
  end;

procedure TLookupDestProperty.GetValueList(List: TStrings);
begin
  with GetComponent(0) as TField do
    if LookupDataSet <> nil then LookupDataSet.GetFieldNames(List);
end;

{ TListFieldProperty }

type
  TListFieldProperty = class(TDataFieldProperty)
  public
    function GetDataSourcePropName: string; override;
  end;

function TListFieldProperty.GetDataSourcePropName: string;
begin
  Result := 'ListSource';
end;

{ TLookupFieldProperty }

type
  TLookupFieldProperty = class(TDataFieldProperty)
  public
    function GetDataSourcePropName: string; override;
  end;

function TLookupFieldProperty.GetDataSourcePropName: string;
begin
  Result := 'LookupSource';
end;

{ TLookupIndexProperty }

type
  TLookupIndexProperty = class(TLookupFieldProperty)
  public
    procedure GetValueList(List: TStrings); override;
  end;

procedure TLookupIndexProperty.GetValueList(List: TStrings);
var
  Instance: TComponent;
  PropInfo: PPropInfo;
  DataSource: TDataSource;
begin
  Instance := GetComponent(0);
  PropInfo := TypInfo.GetPropInfo(Instance.ClassInfo, GetDataSourcePropName);
  if (PropInfo <> nil) and (PropInfo^.PropType^.Kind = tkClass) then
  begin
    DataSource := TObject(GetOrdProp(Instance, PropInfo)) as TDataSource;
    if (DataSource <> nil) and (DataSource.DataSet <> nil) then
    begin
      if (DataSource.DataSet is TFDTable) and
          (TFDTable(DataSource.DataSet).IndexFieldCount > 0) then
        List.Add(TFDTable(DataSource.DataSet).IndexFields[0].FieldName)
      else
        DataSource.DataSet.GetFieldNames(List);
    end;
  end;
end;
*)

procedure Register;
begin
  RegisterComponents('Dodatno', [TMaskEdit]); 
  RegisterComponents('Dodatno', [TAlignedStringGrid]);
  RegisterComponents('Dodatno', [TMipsTable]);
  RegisterComponents('Dodatno', [TDateEdit97]);
  RegisterComponents('Dodatno', [TDateFromTo97]);
  RegisterComponents('Dodatno', [TDbDateEdit97]);
{  RegisterComponents('Samples', [TDBExtendedLookupListBox, TDBExtendedLookupComboBox]);
  RegisterPropertyEditor(TypeInfo(string), TDBExtendedLookupControl, 'KeyField', TListFieldProperty);
  RegisterPropertyEditor(TypeInfo(string), TDBExtendedLookupControl, 'ListField', TListFieldProperty); }
end;

function TMipsTable.Locate(const KeyFields: string;
  const KeyValues: Variant; Options: TLocateOptions): Boolean;
var
  NewKeyFields : string;
  NewKeyValues : Variant;
  KeyValuesDim,I : Integer;
begin
  if FRangeValuesDim<0 then
    Result := inherited Locate(KeyFields,KeyValues,Options)
  else
    begin
      NewKeyFields := FRangeFields+';'+KeyFields;
      if VarIsArray(KeyValues) then
        begin
          KeyValuesDim := VarArrayHighBound(KeyValues,1);
          NewKeyValues := VarArrayCreate([0,FRangeValuesDim+KeyValuesDim+1],varVariant);
          for I:=0 to KeyValuesDim do
            NewKeyValues[I+FRangeValuesDim+1] := KeyValues[I];
        end
      else
        begin
          NewKeyValues := VarArrayCreate([0,FRangeValuesDim+1],varVariant);
          NewKeyValues[FRangeValuesDim+1] := KeyValues;
        end;
      for I:=0 to FRangeValuesDim do
        NewKeyValues[I] := FRangeValues[I];
      Result := inherited Locate(NewKeyFields,NewKeyValues,Options);
    end;
end;

procedure TMipsTable.SetRangeFields(Value:string);
begin
  if (Value<>'') and (Value[Length(Value)]=';') then
    SetLength(Value,Length(Value)-1);
  FRangeFields := Value;
end;

procedure TMipsTable.SetRangeValues(Value:string);
var
  Pos,I: Integer;
  List : TStringList;
begin
  if Value<>FRangeValuesString then
    begin
      FRangeValuesString := Value;
      if Value='' then
        begin
          FRangeValuesDim := -1;
          Exit;
        end;
      Pos := 1;
      List := TStringList.Create;
      while Pos <= Length(Value) do
        List.Add(ExtractFieldName(Value, Pos));
      FRangeValuesDim := List.Count-1;
      FRangeValues := VarArrayCreate([0,FRangeValuesDim],varVariant);
      for I:=0 to FRangeValuesDim do
        FRangeValues[I] := List[I];
      List.Free;
    end;
end;


constructor TMaskEdit.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ControlStyle := ControlStyle + [csReplicatable]; { ??? }
end;

destructor TMaskEdit.Destroy;
begin
  FCanvas.Free;
  inherited Destroy;
end;

procedure TMaskEdit.SetFocused(Value: Boolean);
begin
  if FFocused <> Value then
  begin
    FFocused := Value;
    if (FAlignment <> taLeftJustify) and not IsMasked then Invalidate;
  end;
end;

procedure TMaskEdit.CMEnter(var Message: TCMEnter);
begin
  SetFocused(True);
  inherited;
end;

procedure TMaskEdit.CMExit(var Message: TCMExit);
begin
  SetFocused(False);
  CheckCursor;
  DoExit;
end;

procedure TMaskEdit.WMPaint(var Message: TWMPaint);
var
  Left: Integer;
  Margins: TPoint;
  R: TRect;
  DC: HDC;
  PS: TPaintStruct;
  S: string;
begin
  if ((FAlignment = taLeftJustify) or FFocused) and
    not (csPaintCopy in ControlState) then
  begin
    inherited;
    Exit;
  end;
{ Since edit controls do not handle justification unless multi-line (and
  then only poorly) we will draw right and center justify manually unless
  the edit has the focus. }
  if FCanvas = nil then
  begin
    FCanvas := TControlCanvas.Create;
    FCanvas.Control := Self;
  end;
  DC := Message.DC;
  if DC = 0 then DC := BeginPaint(Handle, PS);
  FCanvas.Handle := DC;
  try
    FCanvas.Font := Font;
    with FCanvas do
    begin
      R := ClientRect;
      if not (NewStyleControls and Ctl3D) and (BorderStyle = bsSingle) then
      begin
        Brush.Color := clWindowFrame;
        FrameRect(R);
        InflateRect(R, -1, -1);
      end;
      Brush.Color := Color;
      if (csPaintCopy in ControlState) then
      begin
        S := EditText;
        case CharCase of
          ecUpperCase: S := AnsiUpperCase(S);
          ecLowerCase: S := AnsiLowerCase(S);
        end;
      end else
        S := EditText;
      if PasswordChar <> #0 then FillChar(S[1], Length(S), PasswordChar);
      Margins := GetTextMargins;
      case FAlignment of
        taLeftJustify: Left := Margins.X;
        taRightJustify: Left := ClientWidth - TextWidth(S) - Margins.X - 1;
      else
        Left := (ClientWidth - TextWidth(S)) div 2;
      end;
      TextRect(R, Left, Margins.Y, S);
    end;
  finally
    FCanvas.Handle := 0;
    if Message.DC = 0 then EndPaint(Handle, PS);
  end;
end;

function TMaskEdit.GetTextMargins: TPoint;
var
  DC: HDC;
  SaveFont: HFont;
  I: Integer;
  SysMetrics, Metrics: TTextMetric;
begin
  if NewStyleControls then
  begin
    if BorderStyle = bsNone then I := 0 else
      if Ctl3D then I := 1 else I := 2;
    Result.X := SendMessage(Handle, EM_GETMARGINS, 0, 0) and $0000FFFF + I;
    Result.Y := I;
  end else
  begin
    if BorderStyle = bsNone then I := 0 else
    begin
      DC := GetDC(0);
      GetTextMetrics(DC, SysMetrics);
      SaveFont := SelectObject(DC, Font.Handle);
      GetTextMetrics(DC, Metrics);
      SelectObject(DC, SaveFont);
      ReleaseDC(0, DC);
      I := SysMetrics.tmHeight;
      if I > Metrics.tmHeight then I := Metrics.tmHeight;
      I := I div 4;
    end;
    Result.X := I;
    Result.Y := I;
  end;
end;

procedure TMaskEdit.SetAlignment(Value : TAlignment);
begin
  if FAlignment<>Value then
    begin
      FAlignment := Value;
      Invalidate;
    end;
end;

procedure TAlignedStringGrid.DrawCell(ACol, ARow: Longint; ARect: TRect;
  AState: TGridDrawState);
var
  Alignment: TAlignment;

  procedure DrawCellText;
  var
    S: string;
    Left : Integer;
  begin
    S := Cells[ACol, ARow];
    case Alignment of
      taLeftJustify:
        Left := ARect.Left + 2;
      taRightJustify:
        Left := ARect.Right - Canvas.TextWidth(S) - 3;
    else { taCenter }
      Left := ARect.Left + (ARect.Right - ARect.Left) shr 1
        - (Canvas.TextWidth(S) shr 1);
    end;
    ExtTextOut(Canvas.Handle, Left, ARect.Top + 2, ETO_CLIPPED or
      ETO_OPAQUE, @ARect, PChar(S), Length(S), nil);
  end;

begin
  if not DefaultDrawing or not Assigned(FOnGetAlignment) then
    inherited DrawCell(ACol, ARow, ARect, AState)
  else
    begin
      FOnGetAlignment(Self,ACol, ARow, AState, Alignment);
      DrawCellText;
    end;
end;
(*
{ TExtendedDataSourceLink }

procedure TExtendedDataSourceLink.ActiveChanged;
begin
  if FDBLookupControl <> nil then FDBLookupControl.DataLinkActiveChanged;
end;

procedure TExtendedDataSourceLink.RecordChanged(Field: TField);
begin
  if FDBLookupControl <> nil then FDBLookupControl.DataLinkRecordChanged(Field);
end;

{ TExtendedListSourceLink }

procedure TExtendedListSourceLink.ActiveChanged;
begin
  if FDBLookupControl <> nil then FDBLookupControl.ListLinkActiveChanged;
end;

procedure TExtendedListSourceLink.DataSetChanged;
begin
  if FDBLookupControl <> nil then FDBLookupControl.ListLinkDataChanged;
end;

{ TDBExtendedLookupControl }

function VarEquals(const V1, V2: Variant): Boolean;
begin
  Result := False;
  try
    Result := V1 = V2;
  except
  end;
end;

var
  SearchTickCount: Integer = 0;

constructor TDBExtendedLookupControl.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  if NewStyleControls then
    ControlStyle := [csOpaque] else
    ControlStyle := [csOpaque, csFramed];
  ParentColor := False;
  TabStop := True;
  FLookupSource := TDataSource.Create(Self);
  FDataLink := TExtendedDataSourceLink.Create;
  FDataLink.FDBLookupControl := Self;
  FListLink := TExtendedListSourceLink.Create;
  FListLink.FDBLookupControl := Self;
  FListFields := TList.Create;
  FKeyValue := Null;
end;

destructor TDBExtendedLookupControl.Destroy;
begin
  FListFields.Free;
  FListLink.FDBLookupControl := nil;
  FListLink.Free;
  FDataLink.FDBLookupControl := nil;
  FDataLink.Free;
  inherited Destroy;
end;

function TDBExtendedLookupControl.CanModify: Boolean;
begin
  Result := FListActive and not ReadOnly and ((FDataLink.DataSource = nil) or
    (FMasterField <> nil) and FMasterField.CanModify);
end;

procedure TDBExtendedLookupControl.CheckNotCircular;
begin
  if FDataLink.Active and FDataLink.DataSet.IsLinkedTo(ListSource) then
    DBError(SCircularDataLink);
end;

procedure TDBExtendedLookupControl.CheckNotLookup;
begin
  if FLookupMode then DBError(SPropDefByLookup);
  if FDataLink.DataSourceFixed then DBError(SDataSourceFixed);
end;

procedure TDBExtendedLookupControl.DataLinkActiveChanged;
begin
  FDataField := nil;
  FMasterField := nil;
  if FDataLink.Active and (FDataFieldName <> '') then
  begin
    CheckNotCircular;
    FDataField := FDataLink.DataSet.FieldByName(FDataFieldName);
    FMasterField := FDataField;
  end;
  SetLookupMode((FDataField <> nil) and FDataField.Lookup);
  DataLinkRecordChanged(nil);
end;

procedure TDBExtendedLookupControl.DataLinkRecordChanged(Field: TField);
begin
  if (Field = nil) or (Field = FMasterField) then
    if FMasterField <> nil then
      SetKeyValue(FMasterField.Value) else
      SetKeyValue(Null);
end;

function TDBExtendedLookupControl.GetBorderSize: Integer;
var
  Params: TCreateParams;
  R: TRect;
begin
  CreateParams(Params);
  SetRect(R, 0, 0, 0, 0);
  FDjustWindowRectEx(R, Params.Style, False, Params.ExStyle);
  Result := R.Bottom - R.Top;
end;

function TDBExtendedLookupControl.GetDataSource: TDataSource;
begin
  Result := FDataLink.DataSource;
end;

function TDBExtendedLookupControl.GetKeyFieldName: string;
begin
  if FLookupMode then Result := '' else Result := FKeyFieldName;
end;

function TDBExtendedLookupControl.GetListSource: TDataSource;
begin
  if FLookupMode then Result := nil else Result := FListLink.DataSource;
end;

function TDBExtendedLookupControl.GetReadOnly: Boolean;
begin
  Result := FDataLink.ReadOnly;
end;

function TDBExtendedLookupControl.GetTextHeight: Integer;
var
  DC: HDC;
  SaveFont: HFont;
  Metrics: TTextMetric;
begin
  DC := GetDC(0);
  SaveFont := SelectObject(DC, Font.Handle);
  GetTextMetrics(DC, Metrics);
  SelectObject(DC, SaveFont);
  ReleaseDC(0, DC);
  Result := Metrics.tmHeight;
end;

procedure TDBExtendedLookupControl.KeyValueChanged;
begin
end;

procedure TDBExtendedLookupControl.ListLinkActiveChanged;
var
  DataSet: TDataSet;
  ResultField: TField;
begin
  FListActive := False;
  FKeyField := nil;
  FListField := nil;
  FListFields.Clear;
  if FListLink.Active and (FKeyFieldName <> '') then
  begin
    CheckNotCircular;
    DataSet := FListLink.DataSet;
    FKeyField := DataSet.FieldByName(FKeyFieldName);
    DataSet.GetFieldList(FListFields, FListFieldName);
    if FLookupMode then
    begin
      ResultField := DataSet.FieldByName(FDataField.LookupResultField);
      if FListFields.IndexOf(ResultField) < 0 then
        FListFields.Insert(0, ResultField);
      FListField := ResultField;
    end else
    begin
      if FListFields.Count = 0 then FListFields.Add(FKeyField);
      if (FListFieldIndex >= 0) and (FListFieldIndex < FListFields.Count) then
        FListField := FListFields[FListFieldIndex] else
        FListField := FListFields[0];
    end;
    FListActive := True;
  end;
end;

procedure TDBExtendedLookupControl.ListLinkDataChanged;
begin
end;

function TDBExtendedLookupControl.LocateKey: Boolean;
begin
  Result := False;
  try
    if not VarIsNull(FKeyValue) and
      FListLink.DataSet.Locate(FKeyFieldName, FKeyValue, []) then
      Result := True;
  except
  end;
end;

procedure TDBExtendedLookupControl.Notification(AComponent: TComponent;
  Operation: TOperation);
begin
  inherited Notification(AComponent, Operation);
  if Operation = opRemove then
  begin
    if (FDataLink <> nil) and (AComponent = DataSource) then DataSource := nil;
    if (FListLink <> nil) and (AComponent = ListSource) then ListSource := nil;
  end;
end;

procedure TDBExtendedLookupControl.ProcessSearchKey(Key: Char);
var
  TickCount, W: Integer;
  Found : Boolean;
  S: string;
begin
  if (FListField <> nil) and (FListField.FieldKind = fkData) then
  if (FListField.DataType = ftString) then
    case Key of
      #8, #27: FSearchText := '';
      #32..#255:
        if CanModify then
        begin
          TickCount := GetTickCount;
          if TickCount - SearchTickCount > 2000 then FSearchText := '';
          SearchTickCount := TickCount;
          if Length(FSearchText) < 32 then
          begin
            S := FSearchText + Key;
            if Assigned(OnProcessSearchString) then
              begin
                Found := True;
                OnProcessSearchString(Self,S,Found);
                if Found then
                  begin
                    SelectKeyValue(FKeyField.Value);
                    FSearchText := S;
                  end;
              end
            else
              begin
                if FListLink.DataSet.Locate(FListField.FieldName, S,
                  [loCaseInsensitive, loPartialKey]) then
                begin
                  SelectKeyValue(FKeyField.Value);
                  FSearchText := S;
                end;
              end;
          end;
        end;
    end
  else if (FListField.DataType in [ftSmallint,ftInteger,ftWord]) then
    case Key of
      #8, #27: FSearchText := '';
      #48..#57:
        if CanModify then
        begin
          TickCount := GetTickCount;
          if TickCount - SearchTickCount > 2000 then FSearchText := '';
          SearchTickCount := TickCount;
          W := FListField.DisplayWidth;
          if Length(FSearchText) < W then
          begin
            S := FSearchText + Key;
            Found := True;
            if Assigned(OnProcessSearchString) then
              begin
                Found := True;
                OnProcessSearchString(Self,S,Found);
                if Found then
                  begin
                    SelectKeyValue(FKeyField.Value);
                    FSearchText := S;
                  end;
              end
            else
              begin
                TFDTable(FListLink.DataSet).FindNearest([StrToInt(S)]);
                SelectKeyValue(FKeyField.Value);
              end;
          end
          else
            FSearchText := '';
        end;
    end;
end;

procedure TDBExtendedLookupControl.SelectKeyValue(const Value: Variant);
begin
  if FMasterField <> nil then
  begin
    if FDataLink.Edit then
      FMasterField.Value := Value;
  end else
    SetKeyValue(Value);
  Repaint;
  Click;
end;

procedure TDBExtendedLookupControl.SetDataFieldName(const Value: string);
begin
  if FDataFieldName <> Value then
  begin
    FDataFieldName := Value;
    DataLinkActiveChanged;
  end;
end;

procedure TDBExtendedLookupControl.SetDataSource(Value: TDataSource);
begin
  FDataLink.DataSource := Value;
  if Value <> nil then Value.FreeNotification(Self);
end;

procedure TDBExtendedLookupControl.SetKeyFieldName(const Value: string);
begin
  CheckNotLookup;
  if FKeyFieldName <> Value then
  begin
    FKeyFieldName := Value;
    ListLinkActiveChanged;
  end;
end;

procedure TDBExtendedLookupControl.SetKeyValue(const Value: Variant);
begin
  if not VarEquals(FKeyValue, Value) then
  begin
    FKeyValue := Value;
    KeyValueChanged;
  end;
end;

procedure TDBExtendedLookupControl.SetListFieldName(const Value: string);
begin
  if FListFieldName <> Value then
  begin
    FListFieldName := Value;
    ListLinkActiveChanged;
  end;
end;

procedure TDBExtendedLookupControl.SetListSource(Value: TDataSource);
begin
  CheckNotLookup;
  FListLink.DataSource := Value;
  if Value <> nil then Value.FreeNotification(Self);
end;

procedure TDBExtendedLookupControl.SetLookupMode(Value: Boolean);
begin
  if FLookupMode <> Value then
    if Value then
    begin
      FMasterField := FDataField.DataSet.FieldByName(FDataField.KeyFields);
      FLookupSource.DataSet := FDataField.LookupDataSet;
      FKeyFieldName := FDataField.LookupKeyFields;
      FLookupMode := True;
      FListLink.DataSource := FLookupSource;
    end else
    begin
      FListLink.DataSource := nil;
      FLookupMode := False;
      FKeyFieldName := '';
      FLookupSource.DataSet := nil;
      FMasterField := FDataField;
    end;
end;

procedure TDBExtendedLookupControl.SetReadOnly(Value: Boolean);
begin
  FDataLink.ReadOnly := Value;
end;

procedure TDBExtendedLookupControl.WMGetDlgCode(var Message: TMessage);
begin
  Message.Result := DLGC_WANTARROWS or DLGC_WANTCHARS;
end;

procedure TDBExtendedLookupControl.WMKillFocus(var Message: TMessage);
begin
  FFocused := False;
  Invalidate;
end;

procedure TDBExtendedLookupControl.WMSetFocus(var Message: TMessage);
begin
  FFocused := True;
  Invalidate;
end;

{ TDBExtendedLookupListBox }

constructor TDBExtendedLookupListBox.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ControlStyle := ControlStyle + [csDoubleClicks];
  Width := 121;
  FBorderStyle := bsSingle;
  RowCount := 7;
end;

procedure TDBExtendedLookupListBox.CreateParams(var Params: TCreateParams);
begin
  inherited CreateParams(Params);
  with Params do
    if FBorderStyle = bsSingle then
      if NewStyleControls and Ctl3D then
        ExStyle := ExStyle or WS_EX_CLIENTEDGE
      else
        Style := Style or WS_BORDER;
end;

procedure TDBExtendedLookupListBox.CreateWnd;
begin
  inherited CreateWnd;
  UpdateScrollBar;
end;

function TDBExtendedLookupListBox.GetKeyIndex: Integer;
var
  FieldValue: Variant;
begin
  if not VarIsNull(FKeyValue) then
    for Result := 0 to FRecordCount - 1 do
    begin
      FListLink.ActiveRecord := Result;
      FieldValue := FKeyField.Value;
      FListLink.ActiveRecord := FRecordIndex;
      if VarEquals(FieldValue, FKeyValue) then Exit;
    end;
  Result := -1;
end;

procedure TDBExtendedLookupListBox.KeyDown(var Key: Word; Shift: TShiftState);
var
  Delta, KeyIndex: Integer;
begin
  inherited KeyDown(Key, Shift);
  if CanModify then
  begin
    Delta := 0;
    case Key of
      VK_UP, VK_LEFT: Delta := -1;
      VK_DOWN, VK_RIGHT: Delta := 1;
      VK_PRIOR: Delta := 1 - FRowCount;
      VK_NEXT: Delta := FRowCount - 1;
      VK_HOME: Delta := -Maxint;
      VK_END: Delta := Maxint;
    end;
    if Delta <> 0 then
    begin
      FSearchText := '';
      if Delta = -Maxint then FListLink.DataSet.First else
        if Delta = Maxint then FListLink.DataSet.Last else
        begin
          KeyIndex := GetKeyIndex;
          if KeyIndex >= 0 then
            FListLink.DataSet.MoveBy(KeyIndex - FRecordIndex)
          else
          begin
            KeyValueChanged;
            Delta := 0;
          end;
          FListLink.DataSet.MoveBy(Delta);
        end;
      SelectCurrent;
    end;
  end;
end;

procedure TDBExtendedLookupListBox.KeyPress(var Key: Char);
begin
  inherited KeyPress(Key);
  ProcessSearchKey(Key);
end;

procedure TDBExtendedLookupListBox.KeyValueChanged;
begin
  if FListActive and not FLockPosition then
    if not LocateKey then FListLink.DataSet.First;
end;

procedure TDBExtendedLookupListBox.ListLinkActiveChanged;
begin
  try
    inherited;
  finally
    if FListActive then KeyValueChanged else ListLinkDataChanged;
  end;
end;

procedure TDBExtendedLookupListBox.ListLinkDataChanged;
begin
  if FListActive then
  begin
    FRecordIndex := FListLink.ActiveRecord;
    FRecordCount := FListLink.RecordCount;
    FKeySelected := not VarIsNull(FKeyValue) or
      not FListLink.DataSet.BOF;
  end else
  begin
    FRecordIndex := 0;
    FRecordCount := 0;
    FKeySelected := False;
  end;
  if HandleAllocated then
  begin
    UpdateScrollBar;
    Invalidate;
  end;
end;

procedure TDBExtendedLookupListBox.MouseDown(Button: TMouseButton; Shift: TShiftState;
  X, Y: Integer);
begin
  if Button = mbLeft then
  begin
    FSearchText := '';
    if not FPopup then
    begin
      SetFocus;
      if not FFocused then Exit;
    end;
    if CanModify then
      if ssDouble in Shift then
      begin
        if FRecordIndex = Y div GetTextHeight then DblClick;
      end else
      begin
        MouseCapture := True;
        FTracking := True;
        SelectItemAt(X, Y);
      end;
  end;
  inherited MouseDown(Button, Shift, X, Y);
end;

procedure TDBExtendedLookupListBox.MouseMove(Shift: TShiftState; X, Y: Integer);
begin
  if FTracking then
  begin
    SelectItemAt(X, Y);
    FMousePos := Y;
    TimerScroll;
  end;
  inherited MouseMove(Shift, X, Y);
end;

procedure TDBExtendedLookupListBox.MouseUp(Button: TMouseButton; Shift: TShiftState;
  X, Y: Integer);
begin
  if FTracking then
  begin
    StopTracking;
    SelectItemAt(X, Y);
  end;
  inherited MouseUp(Button, Shift, X, Y);
end;

procedure TDBExtendedLookupListBox.Paint;
var
  I, J, W, X, TextWidth, TextHeight, LastFieldIndex: Integer;
  S: string;
  R: TRect;
  Selected: Boolean;
  Field: TField;
begin
  Canvas.Font := Font;
  TextWidth := Canvas.TextWidth('0');
  TextHeight := Canvas.TextHeight('0');
  LastFieldIndex := FListFields.Count - 1;
  if ColorToRGB(Color) <> ColorToRGB(clBtnFace) then
    Canvas.Pen.Color := clBtnFace else
    Canvas.Pen.Color := clBtnShadow;
  for I := 0 to FRowCount - 1 do
  begin
    Canvas.Font.Color := Font.Color;
    Canvas.Brush.Color := Color;
    Selected := not FKeySelected and (I = 0);
    R.Top := I * TextHeight;
    R.Bottom := R.Top + TextHeight;
    if I < FRecordCount then
    begin
      FListLink.ActiveRecord := I;
      if not VarIsNull(FKeyValue) and
        VarEquals(FKeyField.Value, FKeyValue) then
      begin
        Canvas.Font.Color := clHighlightText;
        Canvas.Brush.Color := clHighlight;
        Selected := True;
      end;
      R.Right := 0;
      for J := 0 to LastFieldIndex do
      begin
        Field := FListFields[J];
        if J < LastFieldIndex then
          W := Field.DisplayWidth * TextWidth + 4 else
          W := ClientWidth - R.Right;
        S := Field.DisplayText;
        X := 2;
        case Field.Alignment of
          taRightJustify: X := W - Canvas.TextWidth(S) - 3;
          taCenter: X := (W - Canvas.TextWidth(S)) div 2;
        end;
        R.Left := R.Right;
        R.Right := R.Right + W;
        Canvas.TextRect(R, R.Left + X, R.Top, S);
        if J < LastFieldIndex then
        begin
          Canvas.MoveTo(R.Right, R.Top);
          Canvas.LineTo(R.Right, R.Bottom);
          Inc(R.Right);
          if R.Right >= ClientWidth then Break;
        end;
      end;
    end;
    R.Left := 0;
    R.Right := ClientWidth;
    if I >= FRecordCount then Canvas.FillRect(R);
    if Selected and (FFocused or FPopup) then Canvas.DrawFocusRect(R);
  end;
  if FRecordCount <> 0 then FListLink.ActiveRecord := FRecordIndex;
end;

procedure TDBExtendedLookupListBox.SelectCurrent;
begin
  FLockPosition := True;
  try
    SelectKeyValue(FKeyField.Value);
  finally
    FLockPosition := False;
  end;
end;

procedure TDBExtendedLookupListBox.SelectItemAt(X, Y: Integer);
var
  Delta: Integer;
begin
  if Y < 0 then Y := 0;
  if Y >= ClientHeight then Y := ClientHeight - 1;
  Delta := Y div GetTextHeight - FRecordIndex;
  FListLink.DataSet.MoveBy(Delta);
  SelectCurrent;
end;

procedure TDBExtendedLookupListBox.SetBorderStyle(Value: TBorderStyle);
begin
  if FBorderStyle <> Value then
  begin
    FBorderStyle := Value;
    RecreateWnd;
    RowCount := RowCount;
  end;
end;

procedure TDBExtendedLookupListBox.SetBounds(ALeft, ATop, AWidth, AHeight: Integer);
var
  BorderSize, TextHeight, Rows: Integer;
begin
  BorderSize := GetBorderSize;
  TextHeight := GetTextHeight;
  Rows := (AHeight - BorderSize) div TextHeight;
  if Rows < 1 then Rows := 1;
  FRowCount := Rows;
  if FListLink.BufferCount <> Rows then
  begin
    FListLink.BufferCount := Rows;
    ListLinkDataChanged;
  end;
  inherited SetBounds(ALeft, ATop, AWidth, Rows * TextHeight + BorderSize);
end;

procedure TDBExtendedLookupListBox.SetRowCount(Value: Integer);
begin
  if Value < 1 then Value := 1;
  if Value > 100 then Value := 100;
  Height := Value * GetTextHeight + GetBorderSize;
end;

procedure TDBExtendedLookupListBox.StopTimer;
begin
  if FTimerActive then
  begin
    KillTimer(Handle, 1);
    FTimerActive := False;
  end;
end;

procedure TDBExtendedLookupListBox.StopTracking;
begin
  if FTracking then
  begin
    StopTimer;
    FTracking := False;
    MouseCapture := False;
  end;
end;

procedure TDBExtendedLookupListBox.TimerScroll;
var
  Delta, Distance, Interval: Integer;
begin
  Delta := 0;
  if FMousePos < 0 then
  begin
    Delta := -1;
    Distance := -FMousePos;
  end;
  if FMousePos >= ClientHeight then
  begin
    Delta := 1;
    Distance := FMousePos - ClientHeight + 1;
  end;
  if Delta = 0 then StopTimer else
  begin
    if FListLink.DataSet.MoveBy(Delta) <> 0 then SelectCurrent;
    Interval := 200 - Distance * 15;
    if Interval < 0 then Interval := 0;
    SetTimer(Handle, 1, Interval, nil);
    FTimerActive := True;
  end;
end;

procedure TDBExtendedLookupListBox.UpdateScrollBar;
var
  Pos, Max: Integer;
  ScrollInfo: TScrollInfo;
begin
  Pos := 0;
  Max := 0;
  if FRecordCount = FRowCount then
  begin
    Max := 4;
    if not FListLink.DataSet.BOF then
      if not FListLink.DataSet.EOF then Pos := 2 else Pos := 4;
  end;
  ScrollInfo.cbSize := SizeOf(TScrollInfo);
  ScrollInfo.fMask := SIF_POS or SIF_RANGE;
  if not GetScrollInfo(Handle, SB_VERT, ScrollInfo) or
    (ScrollInfo.nPos <> Pos) or (ScrollInfo.nMax <> Max) then
  begin
    ScrollInfo.nMin := 0;
    ScrollInfo.nMax := Max;
    ScrollInfo.nPos := Pos;
    SetScrollInfo(Handle, SB_VERT, ScrollInfo, True);
  end;
end;

procedure TDBExtendedLookupListBox.CMCtl3DChanged(var Message: TMessage);
begin
  if NewStyleControls and (FBorderStyle = bsSingle) then
  begin
    RecreateWnd;
    RowCount := RowCount;
  end;
  inherited;
end;

procedure TDBExtendedLookupListBox.CMFontChanged(var Message: TMessage);
begin
  inherited;
  Height := Height;
end;

procedure TDBExtendedLookupListBox.WMCancelMode(var Message: TMessage);
begin
  StopTracking;
  inherited;
end;

procedure TDBExtendedLookupListBox.WMTimer(var Message: TMessage);
begin
  TimerScroll;
end;

procedure TDBExtendedLookupListBox.WMVScroll(var Message: TWMVScroll);
begin
  FSearchText := '';
  with Message, FListLink.DataSet do
    case ScrollCode of
      SB_LINEUP: MoveBy(-FRecordIndex - 1);
      SB_LINEDOWN: MoveBy(FRecordCount - FRecordIndex);
      SB_PAGEUP: MoveBy(-FRecordIndex - FRecordCount + 1);
      SB_PAGEDOWN: MoveBy(FRecordCount - FRecordIndex + FRecordCount - 2);
      SB_THUMBPOSITION:
        begin
          case Pos of
            0: First;
            1: MoveBy(-FRecordIndex - FRecordCount + 1);
            2: Exit;
            3: MoveBy(FRecordCount - FRecordIndex + FRecordCount - 2);
            4: Last;
          end;
        end;
      SB_BOTTOM: Last;
      SB_TOP: First;
    end;
end;

{ TExtendedPopupDataList }

constructor TExtendedPopupDataList.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ControlStyle := ControlStyle + [csNoDesignVisible, csReplicatable];
  FPopup := True;
end;

procedure TExtendedPopupDataList.CreateParams(var Params: TCreateParams);
begin
  inherited CreateParams(Params);
  with Params do
  begin
    Style := WS_POPUP or WS_BORDER;
    ExStyle := WS_EX_TOOLWINDOW;
    WindowClass.Style := CS_SAVEBITS;
  end;
end;

procedure TExtendedPopupDataList.WMMouseActivate(var Message: TMessage);
begin
  Message.Result := MA_NOACTIVATE;
end;

{ TDBExtendedLookupComboBox }

constructor TDBExtendedLookupComboBox.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ControlStyle := ControlStyle + [csReplicatable];
  Width := 145;
  Height := 0;
  FDataList := TExtendedPopupDataList.Create(Self);
  FDataList.Visible := False;
  FDataList.Parent := Self;
  FDataList.OnMouseUp := ListMouseUp;
  FDataList.OnProcessSearchString := FOnProcessSearchString; { enako kot v osnovi }
  FButtonWidth := GetSystemMetrics(SM_CXVSCROLL);
  FDropDownRows := 7;
end;

procedure TDBExtendedLookupComboBox.CloseUp(Accept: Boolean);
var
  ListValue: Variant;
begin
  if FListVisible then
  begin
    if GetCapture <> 0 then SendMessage(GetCapture, WM_CANCELMODE, 0, 0);
    ListValue := FDataList.KeyValue;
    SetWindowPos(FDataList.Handle, 0, 0, 0, 0, 0, SWP_NOZORDER or
      SWP_NOMOVE or SWP_NOSIZE or SWP_NOACTIVATE or SWP_HIDEWINDOW);
    FListVisible := False;
    FDataList.ListSource := nil;
    Invalidate;
    FSearchText := '';
    if Accept and CanModify then SelectKeyValue(ListValue);
    if Assigned(FOnCloseUp) then FOnCloseUp(Self);
  end;
end;

procedure TDBExtendedLookupComboBox.CreateParams(var Params: TCreateParams);
begin
  inherited CreateParams(Params);
  with Params do
    if NewStyleControls and Ctl3D then
      ExStyle := ExStyle or WS_EX_CLIENTEDGE
    else
      Style := Style or WS_BORDER;
end;

procedure TDBExtendedLookupComboBox.DropDown;
var
  P: TPoint;
  I, Y: Integer;
  S: string;
begin
  if not FListVisible and FListActive then
  begin
    if Assigned(FOnDropDown) then FOnDropDown(Self);
    FDataList.Color := Color;
    FDataList.Font := Font;
    if FDropDownWidth > 0 then
      FDataList.Width := FDropDownWidth else
      FDataList.Width := Width;
    FDataList.ReadOnly := not CanModify;
    FDataList.RowCount := FDropDownRows;
    FDataList.KeyField := FKeyFieldName;
    for I := 0 to FListFields.Count - 1 do
      S := S + TField(FListFields[I]).FieldName + ';';
    FDataList.ListField := S;
    FDataList.ListFieldIndex := FListFields.IndexOf(FListField);
    FDataList.KeyValue := KeyValue;
    FDataList.ListSource := FListLink.DataSource;
    P := Parent.ClientToScreen(Point(Left, Top));
    Y := P.Y + Height;
    if Y + FDataList.Height > Screen.Height then Y := P.Y - FDataList.Height;
    case FDropDownAlign of
      daRight: Dec(P.X, FDataList.Width - Width);
      daCenter: Dec(P.X, (FDataList.Width - Width) div 2);
    end;
    SetWindowPos(FDataList.Handle, HWND_TOP, P.X, Y, 0, 0,
      SWP_NOSIZE or SWP_NOACTIVATE or SWP_SHOWWINDOW);
    FListVisible := True;
    Repaint;
  end;
end;

procedure TDBExtendedLookupComboBox.KeyDown(var Key: Word; Shift: TShiftState);
var
  Delta: Integer;
begin
  inherited KeyDown(Key, Shift);
  if FListActive and ((Key = VK_UP) or (Key = VK_DOWN)) then
    if ssAlt in Shift then
    begin
      if FListVisible then CloseUp(True) else DropDown;
      Key := 0;
    end else
      if not FListVisible then
      begin
        if not LocateKey then
          FListLink.DataSet.First
        else
        begin
          if Key = VK_UP then Delta := -1 else Delta := 1;
          FListLink.DataSet.MoveBy(Delta);
        end;
        SelectKeyValue(FKeyField.Value);
        Key := 0;
      end;
  if (Key <> 0) and FListVisible then FDataList.KeyDown(Key, Shift);
end;

procedure TDBExtendedLookupComboBox.KeyPress(var Key: Char);
begin
  inherited KeyPress(Key);
  if FListVisible then
    if Key in [#13, #27] then
      CloseUp(Key = #13)
    else
      FDataList.KeyPress(Key)
  else
    ProcessSearchKey(Key);
end;

procedure TDBExtendedLookupComboBox.KeyValueChanged;
begin
  if FLookupMode then
  begin
    FText := FDataField.DisplayText;
    FAlignment := FDataField.Alignment;
  end else
  if FListActive and LocateKey then
  begin
    FText := FListField.DisplayText;
    FAlignment := FListField.Alignment;
  end else
  begin
    FText := '';
    FAlignment := taLeftJustify;
  end;
  Invalidate;
end;

procedure TDBExtendedLookupComboBox.ListLinkActiveChanged;
begin
  inherited;
  KeyValueChanged;
end;

procedure TDBExtendedLookupComboBox.ListMouseUp(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
  if Button = mbLeft then
    CloseUp(PtInRect(FDataList.ClientRect, Point(X, Y)));
end;

procedure TDBExtendedLookupComboBox.MouseDown(Button: TMouseButton; Shift: TShiftState;
  X, Y: Integer);
begin
  if Button = mbLeft then
  begin
    SetFocus;
    if not FFocused then Exit;
    if FListVisible then CloseUp(False) else
      if FListActive then
      begin
        MouseCapture := True;
        FTracking := True;
        TrackButton(X, Y);
        DropDown;
      end;
  end;
  inherited MouseDown(Button, Shift, X, Y);
end;

procedure TDBExtendedLookupComboBox.MouseMove(Shift: TShiftState; X, Y: Integer);
var
  ListPos: TPoint;
  MousePos: TSmallPoint;
begin
  if FTracking then
  begin
    TrackButton(X, Y);
    if FListVisible then
    begin
      ListPos := FDataList.ScreenToClient(ClientToScreen(Point(X, Y)));
      if PtInRect(FDataList.ClientRect, ListPos) then
      begin
        StopTracking;
        MousePos := PointToSmallPoint(ListPos);
        SendMessage(FDataList.Handle, WM_LBUTTONDOWN, 0, Integer(MousePos));
        Exit;
      end;
    end;
  end;
  inherited MouseMove(Shift, X, Y);
end;

procedure TDBExtendedLookupComboBox.MouseUp(Button: TMouseButton; Shift: TShiftState;
  X, Y: Integer);
begin
  StopTracking;
  inherited MouseUp(Button, Shift, X, Y);
end;

procedure TDBExtendedLookupComboBox.Paint;
var
  W, X, Flags: Integer;
  Text: string;
  Alignment: TAlignment;
  Selected: Boolean;
  R: TRect;
begin
  Canvas.Font := Font;
  Canvas.Brush.Color := Color;
  Selected := FFocused and not FListVisible and
    not (csPaintCopy in ControlState);
  if Selected then
  begin
    Canvas.Font.Color := clHighlightText;
    Canvas.Brush.Color := clHighlight;
  end;
  if (csPaintCopy in ControlState) and (FDataField <> nil) then
  begin
    Text := FDataField.DisplayText;
    Alignment := FDataField.Alignment;
  end else
  begin
    Text := FText;
    Alignment := FAlignment;
  end;
  W := ClientWidth - FButtonWidth;
  X := 2;
  case Alignment of
    taRightJustify: X := W - Canvas.TextWidth(Text) - 3;
    taCenter: X := (W - Canvas.TextWidth(Text)) div 2;
  end;
  SetRect(R, 1, 1, W - 1, ClientHeight - 1);
  Canvas.TextRect(R, X, 2, Text);
  if Selected then Canvas.DrawFocusRect(R);
  SetRect(R, W, 0, ClientWidth, ClientHeight);
  if not FListActive then
    Flags := DFCS_SCROLLCOMBOBOX or DFCS_INACTIVE
  else if FPressed then
    Flags := DFCS_SCROLLCOMBOBOX or DFCS_FLAT or DFCS_PUSHED
  else
    Flags := DFCS_SCROLLCOMBOBOX;
  DrawFrameControl(Canvas.Handle, R, DFC_SCROLL, Flags);
end;

procedure TDBExtendedLookupComboBox.SetBounds(ALeft, ATop, AWidth, AHeight: Integer);
begin
  inherited SetBounds(ALeft, ATop, AWidth, GetTextHeight + GetBorderSize + 4);
end;

procedure TDBExtendedLookupComboBox.StopTracking;
begin
  if FTracking then
  begin
    TrackButton(-1, -1);
    FTracking := False;
    MouseCapture := False;
  end;
end;

procedure TDBExtendedLookupComboBox.TrackButton(X, Y: Integer);
var
  NewState: Boolean;
begin
  NewState := PtInRect(Rect(ClientWidth - FButtonWidth, 0, ClientWidth,
    ClientHeight), Point(X, Y));
  if FPressed <> NewState then
  begin
    FPressed := NewState;
    Repaint;
  end;
end;

procedure TDBExtendedLookupComboBox.CMCancelMode(var Message: TCMCancelMode);
begin
  if (Message.Sender <> Self) and (Message.Sender <> FDataList) then
    CloseUp(False);
end;

procedure TDBExtendedLookupComboBox.CMCtl3DChanged(var Message: TMessage);
begin
  if NewStyleControls then
  begin
    RecreateWnd;
    Height := 0;
  end;
  inherited;
end;

procedure TDBExtendedLookupComboBox.CMFontChanged(var Message: TMessage);
begin
  inherited;
  Height := 0;
end;

procedure TDBExtendedLookupComboBox.CMGetDataLink(var Message: TMessage);
begin
  Message.Result := Integer(FDataLink);
end;

procedure TDBExtendedLookupComboBox.WMCancelMode(var Message: TMessage);
begin
  StopTracking;
  inherited;
end;

procedure TDBExtendedLookupComboBox.WMKillFocus(var Message: TWMKillFocus);
begin
  inherited;
  CloseUp(False);
end;
*)
{-------------------------------------------------------------}
{---------------------- TDayName -----------------------------}
{-------------------------------------------------------------}
constructor TDayName.Create;
begin
  inherited Create;
  FSunday := FormatSettings.ShortDayNames[1];
  FMonday := FormatSettings.ShortDayNames[2];
  FTuesday := FormatSettings.ShortDayNames[3];
  FWednesday := FormatSettings.ShortDayNames[4];
  FThursday := FormatSettings.ShortDayNames[5];
  FFriday := FormatSettings.ShortDayNames[6];
  FSaturday := FormatSettings.ShortDayNames[7];
end;

destructor TDayName.Destroy;
begin
  inherited Destroy;
end;

{-------------------------------------------------------------}
{---------------------- TMonthName ---------------------------}
{-------------------------------------------------------------}
constructor TMonthName.Create;
var
  ADate: TDateTime;
begin
  inherited Create;
  FJanuary := FormatSettings.LongMonthNames[1];
  FFebruary := FormatSettings.LongMonthNames[2];
  FMarch := FormatSettings.LongMonthNames[3];
  FApril := FormatSettings.LongMonthNames[4];
  FMay := FormatSettings.LongMonthNames[5];
  FJune := FormatSettings.LongMonthNames[6];
  FJuly := FormatSettings.LongMonthNames[7];
  FAugust := FormatSettings.LongMonthNames[8];
  FSeptember := FormatSettings.LongMonthNames[9];
  FOctober := FormatSettings.LongMonthNames[10];
  FNovember := FormatSettings.LongMonthNames[11];
  FDecember := FormatSettings.LongMonthNames[12];
end;

destructor TMonthName.Destroy;
begin
  inherited Destroy;
end;

(*********************************************
Show (or hide) Popup Calendar when click
*********************************************)
procedure TDateEdit97.PopupCalendar (Sender: TObject);
begin
  Click;
  if not frmCalendar.Visible
    then frmCalendar.Show
    else frmCalendar.Hide;

  SendMessage(Handle,WM_KILLFOCUS,0,0);
  Refresh;
end;

(*********************************************
Clear the Date field
*********************************************)
procedure TDateEdit97.ClearDate (Sender: TObject);
begin
  Click;
  FDate := 0;
  Text := '';
end;

{-------------------------------------------------------------}
{---------------------- TDateEdit97 --------------------------}
{-------------------------------------------------------------}
constructor TDateEdit97.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Token := 1;
  FCanClear := true;
  FDate := 0;
  FStartOfWeek := 1;
  FDayName := TDayName.Create;
  FMonthName := TMonthName.Create;
  FColorVal := clBlue;
  FColorTitle := clNavy;
  FColorArrow := clBlack;

  FBtnDateStyle := btsCalendar;

  FBtnClear := tBitBtn.Create (Self);
  FBtnClear.Visible := True;
  FBtnClear.Parent := Self;
  FBtnClear.Glyph.Handle := LoadBitmap(hInstance, 'BTNCLEAR');
  FBtnClear.OnClick := ClearDate;
  // 3.9.1997; bj; Dodal da ni TabStop.
  FBtnClear.TabStop := False;

  FBtnPopup := tBitBtn.Create (Self);
  FBtnPopup.Visible := True;
  FBtnPopup.Parent := Self;
  FBtnPopup.Glyph.Handle := LoadBitmap(hInstance, 'BTNPOPUP');
  FBtnPopup.OnClick := PopupCalendar;
  // 3.9.1997; bj; Dodal da ni TabStop.
  FBtnPopup.TabStop := False;

  ControlStyle := ControlStyle - [csSetCaption];
  lstDates := TList.Create;
end;

{ create the Calendar }
procedure TDateEdit97.Loaded;
begin
  frmCalendar := TfrmCalPop97.Create(self);
  frmCalendar.Visible := False;
end;

procedure TDateEdit97.CreateParams(var Params: TCreateParams);
begin
  inherited CreateParams(Params);
  Params.Style := Params.Style or WS_CLIPCHILDREN;
end;

destructor TDateEdit97.Destroy;
begin
  if Assigned(fBtnClear)
    then FBtnClear.Free;
  FBtnPopup.Free;
  FDayName.Free;
  FMonthName.Free;
  ClearValidDates;
  lstDates.Free;
  frmCalendar.Free;

  inherited Destroy;
end;

procedure TDateEdit97.WMSize(var message: TWMSize);
begin
  FBtnPopup.Height := ClientHeight;
  FBtnPopup.Width := ClientHeight;
  FBtnPopup.Left := ClientWidth - ClientHeight;
  FBtnPopup.Refresh;

  if Assigned(fBtnClear)
  then begin
    FBtnClear.Height := ClientHeight;
    FBtnClear.Width := ClientHeight;
    FBtnClear.Left := ClientWidth - ClientHeight*2;
    FBtnClear.Refresh;
  end;
end;

function TDateEdit97.GetDate: TDateTime;
begin
  GetDate := FDate;
end;

procedure TDateEdit97.SetDate(dtArg: TDateTime);
var
  FormattedDate: string;
begin
  if FDate <> dtArg then
  begin
    FDate := dtArg;
    Modified := True;
    if FDate = 0 then
      Text := ''
    else
      Text := FormatDateTime(FormatSettings.ShortDateFormat, FDate);

    if Assigned(FOnDateChange) then FOnDateChange(Self);
  end;
end;

function TDateEdit97.GetDayArray: TDayArray;
var
  FDayArray: TDayArray;
begin
  FDayArray[1] := DayNames.FMonday;
  FDayArray[2] := DayNames.FTuesday;
  FDayArray[3] := DayNames.FWednesday;
  FDayArray[4] := DayNames.FThursday;
  FDayArray[5] := DayNames.FFriday;
  FDayArray[6] := DayNames.FSaturday;
  FDayArray[7] := DayNames.FSunday;
  Result := FDayArray;
end;

function TDateEdit97.GetMonthArray: TMonthArray;
var
  FMonthArray: TMonthArray;
begin
  FMonthArray[01] := MonthNames.FJanuary;
  FMonthArray[02] := MonthNames.FFebruary;
  FMonthArray[03] := MonthNames.FMarch;
  FMonthArray[04] := MonthNames.FApril;
  FMonthArray[05] := MonthNames.FMay;
  FMonthArray[06] := MonthNames.FJune;
  FMonthArray[07] := MonthNames.FJuly;
  FMonthArray[08] := MonthNames.FAugust;
  FMonthArray[09] := MonthNames.FSeptember;
  FMonthArray[10] := MonthNames.FOctober;
  FMonthArray[11] := MonthNames.FNovember;
  FMonthArray[12] := MonthNames.FDecember;
  Result := FMonthArray;
end;

procedure TDateEdit97.SetBtnDateStyle (value : tDateBtnStyle);
begin
  if value<>FBtnDateStyle
  then begin
    FBtnDateStyle := value;
    Case value of
      btsDropDown : begin {internal ressource, found in Windows.pas (d2, d3)}
                      FBtnPopup.Glyph.Handle := LoadBitmap(0, PChar(ODT_COMBOBOX));//(OBM_COMBO));
                    end;
      btsCalendar : begin
                      FBtnPopup.Glyph.Handle := LoadBitmap(hInstance, 'BTNPOPUP');
                    end;
    end;
  end;
end;

procedure TDateEdit97.DoEnter;
begin
  inherited DoEnter;
  Token := 1;
  SetSeperators;
  SelectToken;
end;

procedure TDateEdit97.DoExit;
begin
//  inherited DoExit;//original
  if Length(Text)=0 then
	 fDate := 0
  else try
	 FDate := StrToDate(Text);
  except
	 SetFocus;
  end;
  inherited DoExit;//spreminl L.M.
end;

(*********************************************
Is the supplied data in the date list?
*********************************************)
function TDateEdit97.DateInList(dt: TDateTime): Boolean;
var
  pDate: PTDateTime;
  I: Integer;
begin
  Result := False;
  for I := 0 to lstDates.Count - 1 do
  begin
    pDate := lstDates[I];
    if pDate^ = dt then
    begin
      Result := True;
      Break;
    end;
  end;
end;

(*********************************************
Maintain list of valid dates.
*********************************************)
procedure TDateEdit97.AddValidDate(dt: TDateTime);
var
  pDate: PTDateTime;
begin
  New(pDate);
  pDate^ := dt;
  lstDates.Add(PDate);
end;

procedure TDateEdit97.ClearValidDates;
var
  pDate: PTDateTime;
begin
  if not Assigned (lstDates)
    then Exit;
  while lstDates.Count > 0 do
  begin
    pDate := lstDates[0];
    Dispose(pDate);
    lstDates.Delete(0);
  end;
end;

procedure TDateEdit97.KeyPress(var Key: Char);
begin

  if not (Key in ['0'..'9', FormatSettings.DateSeparator, #8, #27, #13])
  then begin
	 Key := #0;
  end
  else
  if Key = FormatSettings.DateSeparator then
  begin
	 if Token < 3 then
	 begin
//		Inc(Token);
//		SetSeperators;
//		SelectToken;
//		Key := #0;
	 end
	 else
		Key := #0;
  end;

  inherited KeyPress(Key);
end;

procedure TDateEdit97.KeyDown(var Key: Word; Shift: TShiftState);
begin
  inherited KeyDown(Key, Shift);
  if (Key in [VK_SPACE, VK_DOWN]) and (ssAlt in Shift)
	 then FBtnPopup.Click;
end;

(*********************************************
Determine which token the user is on and highlight
the entire text of that token.
*********************************************)
procedure TDateEdit97.MouseUp(Button: TMouseButton; ShiftState: TShiftState; X, Y: Integer);
begin
  SetToken;
  SelectToken;
  inherited MouseUp(Button, ShiftState, X, Y);
end;

procedure TDateEdit97.SetStartOfWeek(Value: TDayOfWeek);
begin
  if FStartOfWeek <> Value then FStartOfWeek := Value;
end;

(*********************************************
Set the positions of the seperators in text.
*********************************************)
procedure TDateEdit97.SetSeperators;
begin
{
var
  I: Integer;
begin
  nSep1 := Pos(DateSeparator, Text);
  for I := nSep1 + 1 to Length(Text) do begin
	 if Text[I] = DateSeparator then
	 begin
		nSep2 := i;
		Break;
	 end;
  end;
}
end;

(*********************************************
Determine which token the cursor is over;
*********************************************)
procedure TDateEdit97.SetToken;
var
  nPos: LongInt;
begin
  nPos := SendMessage(Handle, cb_GetEditSel, 0, 0);
  nPos := LongRec(nPos).Hi;
  SetSeperators;
  if nPos <= nSep1
  then
	 Token := 1
  else if nPos <= nSep2
  then
	 Token := 2
  else
	 Token := 3;
end;

(*********************************************
Select the token the cursor is on.
*********************************************)
procedure TDateEdit97.SelectToken;
begin
{
  case Token of
	 1: SendMessage(Handle, em_SetSel, 0, MAKELONG(0, nSep1 - 1));
	 2: SendMessage(Handle, em_SetSel, 0, MAKELONG(nSep1, (nSep2 - 1)));
	 3: SendMessage(Handle, em_SetSel, 0, MAKELONG(nSep2, ((Length(Text)))));
  end;
}
end;

(*********************************************
Set Clear Button
*********************************************)
procedure TDateEdit97.SetCanClear (value : boolean);
begin
  if FCanClear<>value
  then begin
    FCanClear := value;
    if FCanClear
    then begin
      FBtnClear := tBitBtn.Create (Self);
      FBtnClear.Visible := True;
      FBtnClear.Parent := Self;
      FBtnClear.Glyph.Handle := LoadBitmap(hInstance, 'BTNCLEAR');
      FBtnClear.OnClick := ClearDate;
      Perform (WM_SIZE, SIZE_RESTORED, MAKELONG(width, height));
    end
    else begin
      FBtnClear.Free;
		FBtnClear := nil;
    end;
    Update;
  end;
end;

const
  IdsFrom = 'Od'; //'From';
  IdsTo   = 'Do'; //'To';

Constructor TDateFromTo97.Create(AOwner:TComponent);
Begin
  inherited Create(AOwner);

  ParentFont := true;

  FLabelFrom:=TLabel.Create(Self);
  FLabelFrom.Parent := Self;
  FLabelFrom.Caption:=IdsFrom;

  FDateFrom:=TDateEdit97.Create(Self);
  FDateFrom.Parent := Self;
  FDateFrom.Date := Date;

  FLabelTo:=TLabel.Create(Self);
  FLabelTo.Parent := Self;
  FLabelTo.Caption:=IdsTo;

  FDateTo:=TDateEdit97.Create(Self);
  FDateTo.Parent := Self;
  FDateTo.Date := Date;

  Caption:='';

  PanelOrientation := oHorizontal;
  ColorValidDate := clMaroon;
  ColorArrow := clBlack;
  ColorDates := clBlack;
  ColorTitle := clNavy;
  ButtonDateStyle := btsCalendar;
  CanClear := true;
  StartOfWeek := 1;
End;

Procedure TDateFromTo97.Loaded;
Begin
  inherited Loaded;
  FDateFrom.Loaded;
  FDateTo.Loaded;
  PlaceComponents;
  Caption:='';
end;

destructor TDateFromTo97.Destroy;
begin
  FDateFrom.Free;
  FDateTo.Free;
  FLabelFrom.Free;
  FLabelTo.Free;
  inherited Destroy;
end;

Procedure TDateFromTo97.Notify;
Begin
  if Assigned(FOnChange)
    then FOnChange(Self);
end;

procedure TDateFromTo97.PlaceComponents;
begin
  Case FOrientation of
    oHorizontal : begin
                    FLabelFrom.Top := 8;
                    FLabelFrom.Left := 8;
                    FDateFrom.Top := 8;
                    FDateFrom.Left := FLabelFrom.Left+FLabelFrom.Width+8;
                    FLabelTo.Top := 8;
                    FLabelTo.Left := FDateFrom.Left+FDateFrom.Width+8;
                    FDateTo.Top := 8;
                    FDateTo.Left := FLabelTo.Left+FLabelTo.Width+8;
                  end;
    oVertical   : begin
                    FLabelFrom.Top := 8;
                    FLabelFrom.Left := 8;
                    FDateFrom.Top := FLabelFrom.Top+FLabelFrom.Height+8;
                    FDateFrom.Left := 16;
                    FLabelTo.Top := FDateFrom.Top+FDateFrom.Height+8;
                    FLabelTo.Left := 8;
                    FDateTo.Top := FLabelTo.Top+FLabelTo.Height+8;
                    FDateTo.Left := 16;
                  end;
  end;
  Width := FDateTo.Left+FDateTo.Width+8;
  Height := FDateTo.Top+FDateTo.Height+8;
end;

procedure TDateFromTo97.SetOrientation (value : tOrientation);
begin
  if FOrientation <> value
  then begin
    FOrientation := value;
    PlaceComponents;
  end;
end;

function TDateFromTo97.GetLabelFrom : string;
begin
  Result := FLabelFrom.Caption;
end;

function TDateFromTo97.GetLabelTo : string;
begin
  Result := FLabelTo.Caption;
end;

procedure TDateFromTo97.SetLabelFrom (value : string);
begin
  FLabelFrom.Caption := value;
  PlaceComponents;
end;

procedure TDateFromTo97.SetLabelTo (value : string);
begin
  FLabelTo.Caption := value;
  PlaceComponents;
end;

function TDateFromTo97.GetDateFrom : tDateTime;
begin
  Result := FDateFrom.Date;
end;

function TDateFromTo97.GetDateTo : tDateTime;
begin
  Result := FDateTo.Date;
end;

procedure TDateFromTo97.SetDateFrom (value : tDateTime);
begin
  FDateFrom.Date := value;
  Update;
  Notify;
end;

procedure TDateFromTo97.SetDateTo (value : tDateTime);
begin
  FDateTo.Date := value;
  Update;
  Notify;
end;

function TDateFromTo97.GetColorVal : tColor;
begin
  Result := FDateFrom.ColorValidDate;
end;

function TDateFromTo97.GetColorArrow : tColor;
begin
  Result := FDateFrom.ColorArrow;
end;

function TDateFromTo97.GetColorDates : tColor;
begin
  Result := FDateFrom.ColorDates;
end;

function TDateFromTo97.GetColorTitle : tColor;
begin
  Result := FDateFrom.ColorTitle;
end;

procedure TDateFromTo97.SetColorVal (value : tColor);
begin
  FDateFrom.ColorValidDate := value;
  FDateTo.ColorValidDate := value;
  PlaceComponents;
end;

procedure TDateFromTo97.SetColorArrow (value : tColor);
begin
  FDateFrom.ColorArrow := value;
  FDateTo.ColorArrow := value;
  PlaceComponents;
end;

procedure TDateFromTo97.SetColorDates (value : tColor);
begin
  FDateFrom.ColorDates := value;
  FDateTo.ColorDates := value;
  PlaceComponents;
end;

procedure TDateFromTo97.SetColorTitle (value : tColor);
begin
  FDateFrom.ColorTitle := value;
  FDateTo.ColorTitle := value;
  PlaceComponents;
end;

function TDateFromTo97.GetBtnDateStyle : tDateBtnStyle;
begin
  Result := FDateFrom.ButtonDateStyle;
end;

procedure TDateFromTo97.SetBtnDateStyle (value : tDateBtnStyle);
begin
  FDateFrom.ButtonDateStyle := value;
  FDateTo.ButtonDateStyle := value;
end;

function TDateFromTo97.GetCanClear : boolean;
begin
  Result := FDateFrom.CanClear;
end;

procedure TDateFromTo97.SetCanClear (value : boolean);
begin
  FDateFrom.CanClear := value;
  FDateTo.CanClear := value;
end;

function TDateFromTo97.GetDayName : tDayName;
begin
  Result := FDateFrom.DayNames;
end;

procedure TDateFromTo97.SetDayName (value : tDayName);
begin
  FDateFrom.DayNames := value;
  FDateTo.DayNames := value;
end;

function TDateFromTo97.GetMonthName : tMonthName;
begin
  Result := FDateFrom.MonthNames;
end;

procedure TDateFromTo97.SetMonthName (value : tMonthName);
begin
  FDateFrom.MonthNames := value;
  FDateTo.MonthNames := value;
end;

function TDateFromTo97.GetStartOfWeek : tDayOfWeek;
begin
  Result := FDateFrom.StartOfWeek;
end;

procedure TDateFromTo97.SetStartOfWeek (value : tDayOfWeek);
begin
  FDateFrom.StartOfWeek := value;
  FDateTo.StartOfWeek := value;
end;

{-------------------------------------------------------------}
{-------------------- TDbDateEdit97 --------------------------}
{-------------------------------------------------------------}
constructor TDbDateEdit97.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  inherited ReadOnly := True;
  FDataLink := TFieldDataLink.Create;
  FDataLink.Control := Self;
  FDataLink.OnDataChange := DataChange;
  FDataLink.OnEditingChange := EditingChange;
  FDataLink.OnUpdateData := UpdateData;
end;

destructor TDbDateEdit97.Destroy;
begin
  FDataLink.Free;
  FDataLink := nil;
  FCanvas.Free;
  inherited Destroy;
end;

procedure TDbDateEdit97.Notification(AComponent: TComponent; Operation: TOperation);
begin
  inherited Notification(AComponent, Operation);
  if (Operation = opRemove) and (FDataLink <> nil) and
     (AComponent = DataSource) then DataSource := nil;
end;

procedure TDbDateEdit97.SetDate(dtArg: TDateTime);
var
  FormattedDate: string;
begin
  inherited SetDate(dtArg);
  if Field.AsDateTime <> dtArg then
  begin
    Field.AsDateTime := dtArg;
    Modified := True;
  end;
end;

procedure TDbDateEdit97.KeyPress(var Key: char);
begin
  if {((Key in ['0'..'9']) or (Key=DateSeparator)) and}
     (FDataLink.Field <> nil) and not FDataLink.Field.IsValidChar(Key) then
  begin
    MessageBeep(0);
    Key := #0;
  end;

  case Key of
    ^H, ^V, ^X, '0'..'9': begin
      FDataLink.Edit;
    end;

    #27: begin
      FDataLink.Reset;
      SelectAll;
      Key := #0;
    end;
  end;

  inherited KeyPress(Key);
end;

procedure TDbDateEdit97.KeyDown(var Key: Word; Shift: TShiftState);
begin
  inherited KeyDown(Key, Shift);
  if (Key = VK_DELETE) or ((Key = VK_INSERT) and (ssShift in Shift)) then
    FDataLink.Edit;
end;

procedure TDbDateEdit97.Click;
begin
  FDataLink.Edit;
  inherited Click;
  FDataLink.Modified;
end;

procedure TDbDateEdit97.SetFocused(Value: Boolean);
begin
  if FFocused <> Value then
  begin
    FFocused := Value;
    if (FAlignment <> taLeftJustify)
      then Invalidate;
    FDataLink.Reset;
  end;
end;

procedure TDbDateEdit97.Change;
begin
  FDataLink.Modified;
  inherited Change;
end;

function TDbDateEdit97.GetDataSource: TDataSource;
begin
  Result := FDataLink.DataSource;
end;

procedure TDbDateEdit97.SetDataSource(Value: TDataSource);
begin
  FDataLink.DataSource := Value;
end;

function TDbDateEdit97.GetDataField: string;
begin
  Result := FDataLink.FieldName;
end;

procedure TDbDateEdit97.SetDataField(const Value: string);
begin
  FDataLink.FieldName := Value;
end;

function TDbDateEdit97.GetReadOnly: Boolean;
begin
  Result := FDataLink.ReadOnly;
end;

procedure TDbDateEdit97.SetReadOnly(Value: Boolean);
begin
  FDataLink.ReadOnly := Value;
end;

function TDbDateEdit97.GetField: TField;
begin
  Result := FDataLink.Field;
end;

procedure TDbDateEdit97.DataChange(Sender: TObject);
begin
  if FDataLink.Field <> nil then
  begin
    if FAlignment <> FDataLink.Field.Alignment then
    begin
      Text := '';  {forces update}
      FAlignment := FDataLink.Field.Alignment;
    end;

    if FDataLink.Field.DataType = ftString then
      MaxLength := FDataLink.Field.Size else
      MaxLength := 0;

    if FFocused and FDataLink.CanModify then
      Text := FDataLink.Field.Text
    else
      Text := FDataLink.Field.DisplayText;
  end else
  begin
    FAlignment := taLeftJustify;
    MaxLength := 0;
    if csDesigning in ComponentState then
      Text := Name else Text := '';
  end;
end;

procedure TDbDateEdit97.EditingChange(Sender: TObject);
begin
  inherited ReadOnly := not FDataLink.Editing;
end;

procedure TDbDateEdit97.UpdateData(Sender: TObject);
begin
  try
    FDataLink.Edit;
    FDataLink.Field.Text := Text;
  except
  end;
end;

procedure TDbDateEdit97.WMPaste(var message: TMessage);
begin
  FDataLink.Edit;
  inherited;
end;

procedure TDbDateEdit97.WMCut(var message: TMessage);
begin
  FDataLink.Edit;
  inherited;
end;

procedure TDbDateEdit97.CMEnter(var message: TCMEnter);
begin
  SetFocused(True);
  inherited;
end;

procedure TDbDateEdit97.CMExit(var message: TCMExit);
begin
  try
    FDataLink.UpdateRecord;
  except
    SelectAll;
    SetFocus;
    raise;
  end;

  SetFocused(False);
  SetCursor(0);
  DoExit;
end;

end.
