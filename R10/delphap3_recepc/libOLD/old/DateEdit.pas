unit DateEdit;

(******************************************************************************
TDateEdit

Derived from
    tEdit

Properties
    ButtonDateStyle : style of popup button (drop down or calendar)
    CanClear : show (or hide) clear button
    DayNames : Names of each days
    MonthNames : Names of each monthes
    StartOfWeek : First day of week
    ColorValidDate : Color for valid dates of calendar
    ColorDates : Color for dates of calendar
    ColorArrow : Color for arrow buttons of calendar
    ColorTitle : Color for title of calendar

Event
    OnDateChange : when Date is changed

Author name=BOURMAD Mehdi
Author E-mail=bourmad@mygale.org
Author URL=www.mygale.org/~bourmad
******************************************************************************)

interface

uses
  SysUtils, WinTypes, WinProcs, Messages, Classes, Graphics, Controls,
  Dialogs, Forms, StdCtrls, Buttons, ExtCtrls, DBCtrls, DB;


type
  TDateEdit = class;

  TCalendarPopUp = class(TPanel)
    procedure FormCancel;
    procedure CalMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure CalMouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure CalMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure CalKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    FCanvas: TControlCanvas;
    FMouseDown : Boolean;
    FButtonWidth,FButtonHeight,FBorder,FTextIndent: integer;
    m_CurrentDateSelected: TDateTime;
    FFontWidth: Integer;
    FFontHeight: Integer;
    m_DateArray: array[1..42] of string[2];
    m_CurrentDateIndex: Integer;
    m_PreviousDateHighlight,
    m_PreviousDateIndex: Integer;
//    m_PreviousDateRect: TRect;
    m_CurrentDay, m_CurrentYear, m_CurrentMonth: Word;
    m_PreviousDay, m_PreviousYear, m_PreviousMonth: Word;
    FControl: TDateEdit;
    procedure WMActivate(var Message: TWMActivate); message WM_ACTIVATE;
    procedure WMPaint(var Message: TWMPaint); message WM_PAINT;
  protected
    ModalResult : TModalResult;
    function DaysInMonth(nMonth: Integer): Integer;
    procedure DrawButtons;
    procedure DrawCalendarBorder;
    procedure DrawDates;
    procedure DrawDaysHeader;
    procedure EraseDateFrame(nIndex: Integer);
    procedure DrawFocusFrame(nIndex: Integer; IsUp : boolean);
    procedure DrawMonthHeader;
    function GetMonthBegin: Integer;
    function GetCalendarRect: TRect;
    function GetLeftButtonRect: TRect;
    function GetRightButtonRect: TRect;
    function GetDblLeftButtonRect: TRect;
    function GetDblRightButtonRect: TRect;
    function GetCancelButtonRect: TRect;
    function GetRectFromIndex(nIndex: Integer): TRect;
    function GetIndexFromDate: Integer;
    function GetIndexFromPoint(nLeft: Integer; nTop: Integer): Integer;
    function IsLeapYear: Boolean;
    procedure LoadDateArray;
    procedure NextDay;
    procedure PrevDay;
    procedure NextWeek;
    procedure PrevWeek;
    procedure NextMonth;
    procedure PrevMonth;
    procedure NextYear;
    procedure PrevYear;
    procedure SetDate(nDays: Integer);
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure DropDown;
  end;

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

  TDateEdit = class(TEdit)
  private
    FCanClear : boolean;
    FBtnPopup : TBitBtn{TSpeedButton};
    FBtnClear : TBitBtn{TSpeedButton};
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
    frmCalendar: TCalendarPopUp;
    Token: Integer;
    procedure SetToken;
    procedure SelectToken;
    procedure SetSeperators;
    procedure SetStartOfWeek(Value: TDayOfWeek);
  protected
    nSep1, nSep2: Integer;
    procedure SetCanClear(Value : boolean);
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
    procedure ClearDate(Sender: TObject);
  public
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
    property ButtonDateStyle: tDateBtnStyle read FBtnDateStyle write SetBtnDateStyle default btsCalendar{btsDropDown};
    property CanClear: boolean read FCanClear write SetCanClear default False;
    property DayNames: TDayName read FDayName write FDayName;
    property MonthNames: TMonthName read FMonthName write FMonthName;
    property StartOfWeek: TDayOfWeek read FStartOfWeek write SetStartOfWeek default 1;
    property ColorValidDate : TColor read FColorVal write FColorVal default clMaroon;
    property ColorArrow : tColor read FColorArrow write FColorArrow default clBlack;
    property ColorDates : tColor read FColorDates write FColorDates default clBlack;
    property ColorTitle : tColor read FColorTitle write FColorTitle default clNavy;
  end;

  TDbDateEdit = class(TDateEdit)
  private
    FDataLink: TFieldDataLink;
    FCanvas: TControlCanvas;
    FAlignment: TAlignment;
    FFocused: Boolean;
//    FTextMargin: Integer;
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

procedure Register;

implementation

{$R *.RES}

function PointInRect(const rectTest: TRect; X, Y: Integer): Boolean;
begin
  Result := ((X >= rectTest.Left) and
             (X <= rectTest.Right) and
             (Y >= rectTest.Top) and
             (Y <= rectTest.Bottom));
end;

{************************** Create ************************
 *****  This procedure is used to initialize values   *****
 *****  for control owner, calendar position and      *****
 *****  other resources.                              *****
 **********************************************************}
constructor TCalendarPopUp.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FControl := (AOwner as TDateEdit);
//  Parent := FControl.Parent;

  Width := 111;
  Height := 222;

  OnMouseDown := CalMouseDown;
  OnMouseUp := CalMouseUp;
  OnMouseMove := CalMouseMove;
  OnKeyDown := CalKeyDown;
end;

destructor TCalendarPopUp.Destroy;
begin
  FCanvas.Free;
  inherited Destroy;
end;

procedure TCalendarPopUp.DropDown;
begin
  with Canvas do
    begin
      Font := FControl.Font;
      Pen.Color := Font.Color;
      FFontWidth := Canvas.TextWidth('0')*16 div 10;
      FFontHeight := Canvas.TextHeight('0')*4 div 3;
      FButtonWidth := FFontWidth * 3 div 2;
      if FButtonWidth < 16 then FButtonWidth := 16;
      FButtonHeight := FButtonWidth;
      FBorder := FButtonWidth div 8;
      FTextIndent := FBorder;
    end;

  Height := (FFontHeight * 6) + (FFontHeight * 2) + (FBorder * 2);
  Width := ((FFontWidth *3) * 7) + (2* FBorder) + (2* FTextIndent);
  {comment : FFontWidth *3 = width for 1 character}

  SetBounds(FControl.Left, FControl.Top+FControl.Height, Width, Height);

  {Define initial date}
  if Length(FControl.Text)=0 then
    m_CurrentDateSelected := Date
  else
    try
      m_CurrentDateSelected := StrToDate(FControl.Text)
    except
      m_CurrentDateSelected := Date;
    end;

  {Extract date Components}
  DecodeDate(m_CurrentDateSelected, m_CurrentYear, m_CurrentMonth, m_CurrentDay);
  m_CurrentDateIndex := m_CurrentDay + GetMonthBegin - 1;
  m_PreviousDateIndex := 0;
  m_PreviousDateHighlight := 0;

  LoadDateArray;
  FMouseDown := False;
  Show;
end;


{********************** Days In Month *********************
 *****  This function returns the number of days in   *****
 *****  the month specified in nMonth.                *****
 **********************************************************}
function TCalendarPopUp.DaysInMonth(nMonth: Integer): Integer;
const
   DaysPerMonth: array[1..12] of Integer =
    (31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31);
begin
  Result := DaysPerMonth[nMonth];
  if (nMonth = 2) and IsLeapYear then Inc(Result); { leap-year Feb is special }
end;

{******************** Draw Butttons ***********************
 **********************************************************}
procedure TCalendarPopUp.DrawButtons;
var
  LeftButtonRect: TRect;
  RightButtonRect: TRect;
  DblLeftButtonRect: TRect;
  DblRightButtonRect: TRect;
  CancelButtonRect: TRect;
  OldStyle: TBrushStyle;
  ArrowWMarg,
  ArrowHMarg : integer;
begin
  with FCanvas do
  begin
    LeftButtonRect := GetLeftButtonRect;
    RightButtonRect := GetRightButtonRect;
    DblLeftButtonRect := GetDblLeftButtonRect;
    DblRightButtonRect := GetDblRightButtonRect;
    CancelButtonRect := GetCancelButtonRect;

    {Select Solid Pen}
    Pen.Style := psSolid;
    Pen.Width := 1;

    {Create Embossed effect - Outline left & upper in white}
    Pen.Color := clWhite;
    MoveTo(LeftButtonRect.Left, LeftButtonRect.Bottom - 1);
    LineTo(LeftButtonRect.Left, LeftButtonRect.Top);
    LineTo(LeftButtonRect.Right - 1, LeftButtonRect.Top);

    MoveTo(RightButtonRect.Left, RightButtonRect.Bottom - 1);
    LineTo(RightButtonRect.Left, RightButtonRect.Top);
    LineTo(RightButtonRect.Right - 1, RightButtonRect.Top);

    MoveTo(DblLeftButtonRect.Left, DblLeftButtonRect.Bottom - 1);
    LineTo(DblLeftButtonRect.Left, DblLeftButtonRect.Top);
    LineTo(DblLeftButtonRect.Right - 1, DblLeftButtonRect.Top);

    MoveTo(DblRightButtonRect.Left, DblRightButtonRect.Bottom - 1);
    LineTo(DblRightButtonRect.Left, DblRightButtonRect.Top);
    LineTo(DblRightButtonRect.Right - 1, DblRightButtonRect.Top);

    MoveTo(CancelButtonRect.Left, CancelButtonRect.Bottom - 1);
    LineTo(CancelButtonRect.Left, CancelButtonRect.Top);
    LineTo(CancelButtonRect.Right - 1, CancelButtonRect.Top);

    {Create Embossed effect - Outline right & bottom in gray }
    Pen.Color := clBtnShadow;
    MoveTo(LeftButtonRect.Right - 1, LeftButtonRect.Top);
    LineTo(LeftButtonRect.Right - 1, LeftButtonRect.Bottom - 1);
    LineTo(LeftButtonRect.Left, LeftButtonRect.Bottom - 1);

    MoveTo(RightButtonRect.Right - 1, RightButtonRect.Top);
    LineTo(RightButtonRect.Right - 1, RightButtonRect.Bottom - 1);
    LineTo(RightButtonRect.Left, RightButtonRect.Bottom - 1);

    MoveTo(DblLeftButtonRect.Right - 1, DblLeftButtonRect.Top);
    LineTo(DblLeftButtonRect.Right - 1, DblLeftButtonRect.Bottom - 1);
    LineTo(DblLeftButtonRect.Left, DblLeftButtonRect.Bottom - 1);

    MoveTo(DblRightButtonRect.Right - 1, DblRightButtonRect.Top);
    LineTo(DblRightButtonRect.Right - 1, DblRightButtonRect.Bottom - 1);
    LineTo(DblRightButtonRect.Left, DblRightButtonRect.Bottom - 1);

    MoveTo(CancelButtonRect.Right - 1, CancelButtonRect.Top);
    LineTo(CancelButtonRect.Right - 1, CancelButtonRect.Bottom - 1);
    LineTo(CancelButtonRect.Left, CancelButtonRect.Bottom - 1);

    ArrowWMarg := FButtonWidth div 4;
    ArrowHMarg := FButtonHeight div 4;

    {Draw Arrows}
    Brush.Color := FControl.ColorArrow;
//    OldStyle := Brush.Style;
    Brush.Style := bsSolid;
    Pen.Color := FControl.ColorArrow;

    Polygon([Point (LeftButtonRect.Right - ArrowWMarg-1,
                      LeftButtonRect.Top + ArrowHMarg),
             Point (LeftButtonRect.Right - ArrowWMarg-1,
                      LeftButtonRect.Bottom - ArrowHMarg-1),
             Point (LeftButtonRect.Left + ArrowWMarg,
                      RightButtonRect.Top + FButtonHeight div 2-1)]);

    Polygon([Point (RightButtonRect.Left + ArrowWMarg,
                      RightButtonRect.Top + ArrowHMarg),
             Point (RightButtonRect.Left + ArrowWMarg,
                      RightButtonRect.Bottom - ArrowHMarg-1),
             Point (RightButtonRect.Right - ArrowWMarg-1,
                      RightButtonRect.Top + FButtonHeight div 2-1)]);

    {Draw Double Arrows}
    Brush.Color := FControl.ColorArrow;
    OldStyle := Brush.Style;
    Brush.Style := bsSolid;
    Pen.Color := FControl.ColorArrow;
    Polygon([Point (DblLeftButtonRect.Right - ArrowWMarg-1,
                      DblLeftButtonRect.Top + ArrowHMarg),
             Point (DblLeftButtonRect.Right - ArrowWMarg-1,
                      DblLeftButtonRect.Bottom - ArrowHMarg),
             Point (DblLeftButtonRect.Left+FButtonWidth div 2,
                      DblLeftButtonRect.Top + FButtonHeight div 2-1)]);

    Polygon([Point (DblLeftButtonRect.Left + FButtonWidth div 2-1,
                      DblLeftButtonRect.Top + ArrowHMarg),
             Point (DblLeftButtonRect.Left + FButtonWidth div 2-1,
                      DblLeftButtonRect.Bottom - ArrowHMarg),
             Point (DblLeftButtonRect.Left + ArrowWMarg,
                      DblLeftButtonRect.Top + FButtonHeight div 2-1)]);

    Polygon([Point (DblRightButtonRect.Left+FButtonWidth div 2,
                      DblRightButtonRect.Top + ArrowHMarg),
             Point (DblRightButtonRect.Left+FButtonWidth div 2,
                      DblRightButtonRect.Bottom - ArrowHMarg),
             Point (DblRightButtonRect.Right - ArrowWMarg-1,
                      DblRightButtonRect.Top + FButtonHeight div 2-1)]);

    Polygon([Point (DblRightButtonRect.Left + ArrowWMarg,
                      DblRightButtonRect.Top + ArrowHMarg),
             Point (DblRightButtonRect.Left + ArrowWMarg,
                      DblRightButtonRect.Bottom - ArrowHMarg),
             Point (DblRightButtonRect.Left + FButtonWidth div 2-1,
                      DblRightButtonRect.Top + FButtonHeight div 2-1)]);

    {Draw Cancel Button}
    Pen.Color := clMaroon;
    Pen.Width := 2;
    MoveTo(CancelButtonRect.Left + 4, CancelButtonRect.Bottom - 4);
    LineTo(CancelButtonRect.Right - 4, CancelButtonRect.Top + 3);
    Pen.Width := 3;
    MoveTo(CancelButtonRect.Left + 4, CancelButtonRect.Top + 3);
    LineTo(CancelButtonRect.Right - 4, CancelButtonRect.Bottom - 4);

    Brush.Color := clBtnFace;
    Brush.Style := OldStyle;
    Pen.Color := clBlack;
    Pen.Width := 1;
  end;
end;

{*************** Draw Calendar FBorder *********************
 **********************************************************}
procedure TCalendarPopUp.DrawCalendarBorder;
var
  rectDraw: TRect;
begin
  rectDraw := ClientRect;
  with FCanvas do
  begin
    {Select Black Pen to outline Window }
    Pen.Style := psSolid;
    Pen.Width := 1;
    Pen.Color := clBlack;
    Brush.Color := clBtnFace; {added for use clBtnFace instead of clSilver}
    Brush.Style := bsSolid;

    {Outline the window in black }
    Rectangle(rectDraw.Left, rectDraw.Top, rectDraw.Right, rectDraw.Bottom);

    {Create Embossed effect - Outline left & upper in white}
    Pen.Color := clWhite;
    MoveTo(0, rectDraw.Bottom - 1);
    LineTo(0, 0);
    LineTo(rectDraw.Right - 1, 0);

    {Create Embossed effect - Outline right & bottom in gray }
    Pen.Color := clBtnShadow;
    LineTo(rectDraw.Right - 1, rectDraw.Bottom - 1);
    LineTo(0, rectDraw.Bottom - 1);
  end;
end;

{*********************** Draw Dates ***********************
 **********************************************************}
procedure TCalendarPopUp.DrawDates;
var
   nIndex, nWeek, nDay: Integer;
   pDate: PChar;
   TempRect: Trect;
   dtTest: TDateTime;
begin
  pDate := StrAlloc(3);

  with FCanvas do
  begin
    {Define normal font }
    Font := (FControl as TDateEdit).Font;

    {Cycle through the weeks }
    for nWeek := 1 to 6 do
    begin
      {Cycle through the days }
      for nDay := 1 to 7 Do
      begin
        nIndex := nDay + ((nWeek - 1) * 7);

        StrPCopy(pDate, m_DateArray[nIndex]);
        if m_DateArray[nIndex] <> '  ' then
        begin
          dtTest := EncodeDate(m_CurrentYear, m_CurrentMonth, StrToInt(m_DateArray[nIndex]));
          if (FControl as TDateEdit).DateInList(dtTest) then
            Font.Color := (FControl as TDateEdit).ColorValidDate
          else
            Font.Color := (FControl as TDateEdit).ColorDates;
        end;

        TempRect := GetCalendarRect;
        with TempRect do
        begin
          Left := Left + ((FFontWidth * 3) * (nDay - 1));
          Top := (FFontHeight * nWeek) + FFontHeight + FBorder;
          Bottom := Top +  FFontHeight ;
          Right := Left + FFontWidth * 3;
        end;

        DrawText(Handle, pDate, Length(m_DateArray[nIndex]),
                 TempRect, (DT_CENTER or DT_VCENTER or DT_TOP or DT_SINGLELINE));
      end;

    end;
  end;

  StrDispose(pDate);
end;

{*********************** Draw Days ************************
 **********************************************************}
procedure TCalendarPopUp.DrawDaysHeader;
var
  DayNo, I: Integer;
  pDay: PChar;
  TempRect: Trect;
begin
  pDay := StrAlloc(3);

  {Calculate Rect Top.  2nd line = FontHeight * 2}
  TempRect := ClientRect;
  TempRect.Top := FFontHeight + FBorder;
  TempRect.Bottom := TempRect.Top + FFontHeight;

  {Calculate each date rect. rect = FontWidth * 3 (width of two chars + space)}
  TempRect.Left := TempRect.Left + FBorder + FTextIndent;
  TempRect.Right := FBorder + FTextIndent + (FFontWidth * 3);

  {Cycle through the days}
  for I := 1 to 7 do
  begin
    DayNo := ((FControl as TDateEdit).StartOfWeek + I - 2) mod 7 + 1;
    StrPCopy(pDay, (FControl as TDateEdit).DayArray[DayNo]);
    DrawText(FCanvas.Handle, pDay, 2, TempRect,
            (DT_CENTER or DT_TOP or DT_SINGLELINE));
    TempRect.Left := TempRect.Right;
    TempRect.Right := TempRect.Right + FFontWidth * 3;
 end;

 {Draw line below days }
 with FCanvas do
 begin
   TempRect.Top := TempRect.Bottom - 3;
   TempRect.Bottom := TempRect.Top + 2;
   TempRect.Left := ClientRect.Left + FBorder + FTextIndent;
   TempRect.Right := FBorder + FTextIndent + (FFontWidth * 3 * 7);

   Pen.Color := clBtnShadow;
   MoveTo(TempRect.Left , TempRect.Top);
   LineTo(TempRect.Right, TempRect.Top);
   Pen.Color := clWhite;
   MoveTo(TempRect.Left,  TempRect.Top + 1);
   LineTo(TempRect.Right, TempRect.Top + 1);
 end;

 StrDispose(pDay);
end;

{******************** Draw Month Header *******************
 **********************************************************}
procedure TCalendarPopUp.DrawMonthHeader;
var
   sMonth: String;
   TempRect: Trect;
begin
  with FCanvas do
  begin
    Font.Style := [fsBold];
    Font.Color := (FControl as TDateEdit).ColorTitle;
    sMonth := (FControl as TDateEdit).MonthArray[m_CurrentMonth] + ' ' +
               IntToStr(M_CurrentYear);

    TempRect := ClientRect;
    TempRect.Top := FBorder;
    TempRect.Left := FBorder + FTextIndent + FButtonWidth*2;
    TempRect.Right := TempRect.Right - FBorder - FTextIndent - FButtonWidth*2;
    TempRect.Bottom := FFontHeight;

    Brush.Color := clBtnFace;
    Brush.Style := bsSolid;
    FillRect(TempRect);

    DrawText(Handle, PChar(sMonth), Length(sMonth), TempRect,
            (DT_CENTER or DT_VCENTER or DT_BOTTOM or DT_SINGLELINE));
  end;
end;

{******************** Erase Date Frame ********************
 **********************************************************}
procedure TCalendarPopUp.EraseDateFrame(nIndex: Integer);
var
  pDate :PChar;
  TempRect: TRect;
begin
  if nIndex > 0 then
  begin
    pDate := StrAlloc(3);
    FCanvas.Font.Style := [];
    StrPCopy(pDate, m_DateArray[nIndex]);
    FCanvas.Brush.Color := clBtnFace;
    TempRect := GetRectFromIndex(nIndex);
    FCanvas.FillRect(TempRect);
    DrawText(FCanvas.Handle, pDate, Length(m_DateArray[nIndex]),
             TempRect, (DT_CENTER or DT_VCENTER or DT_TOP or DT_SINGLELINE));
    StrDispose(pDate);
  end;
end;

{******************** Draw Focus Frame ********************
 **********************************************************}
procedure TCalendarPopUp.DrawFocusFrame(nIndex: Integer; IsUp : boolean);
{if not Up, then Down ... for button style}
var
  pDate :PChar;
  TempRect: TRect;
  dtTest: TDateTime;
  CoulShadow,
  CoulHighlight : tColor;
begin
  if (nIndex > 0) and (nIndex < 42) then begin
    if m_DateArray[nIndex] <> '  ' then
    begin
      pDate := StrAlloc(3);
      {Erase Previous Date Focus}
      EraseDateFrame(m_PreviousDateIndex);

      {Draw the Date in Bold font}
      FCanvas.Font.Style := [fsBold];
      dtTest := EncodeDate(m_CurrentYear, m_CurrentMonth, StrToInt(m_DateArray[nIndex]));
      if (FControl as TDateEdit).DateInList(dtTest) then
        FCanvas.Font.Color := (FControl as TDateEdit).ColorValidDate
      else
        FCanvas.Font.Color := (FControl as TDateEdit).ColorDates;

      TempRect := GetRectFromIndex(nIndex);
      StrPCopy(pDate, m_DateArray[nIndex]);
      DrawText(FCanvas.Handle, pDate, Length(m_DateArray[nIndex]),
               TempRect, (DT_CENTER or DT_VCENTER or DT_TOP or DT_SINGLELINE));

      if IsUp
      then begin
        CoulShadow := clWhite;
        CoulHighlight := clBtnShadow;
      end
      else begin
        CoulShadow := clBtnShadow;
        CoulHighlight := clWhite;
      end;
      {Frame date with Shadow }
      FCanvas.Pen.Color := CoulShadow;
      FCanvas.MoveTo(TempRect.Left, TempRect.Bottom - 1);
      FCanvas.LineTo(TempRect.Left, TempRect.Top);
      FCanvas.LineTo(TempRect.Right - 1, TempRect.Top);

      {Frame date with Highlight }
      FCanvas.Pen.Color := CoulHighlight;
      FCanvas.LineTo(TempRect.Right - 1, TempRect.Bottom - 1);
      FCanvas.LineTo(TempRect.Left, TempRect.Bottom - 1);

      StrDispose(pDate);
    end;
  end;
end;

{********************* Form Cancel ************************
 **********************************************************}
procedure TCalendarPopUp.FormCancel;
begin
  FMouseDown := False;
  Hide;
  ModalResult := mrCancel;
end;

{******************* Form Key Down ************************
 **********************************************************}
procedure TCalendarPopUp.CalKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_Left: begin
      PrevDay;
      if (m_CurrentMonth <> m_PreviousMonth) or
         (m_CurrentYear <> m_PreviousYear) then
        Refresh else DrawFocusFrame(m_CurrentDateIndex, False);
    end;

    VK_Right: begin
      NextDay;
      if (m_CurrentMonth <> m_PreviousMonth) or
         (m_CurrentYear <> m_PreviousYear) then
        Refresh else DrawFocusFrame(m_CurrentDateIndex, False);
    end;

    VK_Up: begin
      PrevWeek;
      if (m_CurrentMonth <> m_PreviousMonth) or
         (m_CurrentYear <> m_PreviousYear) then
        Refresh else DrawFocusFrame(m_CurrentDateIndex, False);
    end;

    VK_Down: begin
      NextWeek;
      if (m_CurrentMonth <> m_PreviousMonth) or
         (m_CurrentYear <> m_PreviousYear) then
        Refresh else DrawFocusFrame(m_CurrentDateIndex, False);
    end;

    VK_Prior: begin
      PrevMonth;
      Refresh;
    end;

    VK_Next: begin
      NextMonth;
      Refresh;
    end;

    VK_Home: begin
      NextYear;
      Refresh;
    end;

    VK_End: begin
      PrevYear;
      Refresh;
    end;

    VK_Return: begin
      TDateEdit(FControl).Date := m_CurrentDateSelected;
      Hide;
      ModalResult := mrOK;
    end;

    VK_Escape: begin
      FormCancel;
    end;
  end;
end;

{********************** Form Mouse Down *******************
 **********************************************************}
procedure TCalendarPopUp.CalMouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
var
  nIndex: Integer;
  Key: Word;
begin
  {Check if mouse was pressed in Left button area}
  if PointInRect(GetLeftButtonRect, X, Y) then
  begin
    Key := VK_Prior;
    CalKeyDown(Sender, Key,Shift);
  end;

  {Check if mouse was pressed in Right button area}
  if PointInRect(GetRightButtonRect, X, Y) then
  begin
    Key := VK_Next;
    CalKeyDown(Sender, Key,Shift);
  end;

  {Check if mouse was pressed in DblLeft button area}
  if PointInRect(GetDblLeftButtonRect, X, Y) then
  begin
    Key := VK_End;
    CalKeyDown(Sender, Key,Shift);
  end;

  {Check if mouse was pressed in DblRight button area}
  if PointInRect(GetDblRightButtonRect, X, Y) then
  begin
    Key := VK_Home;
    CalKeyDown(Sender, Key,Shift);
  end;

  {Check if mouse was pressed in Cancel button area}
  if PointInRect(GetCancelButtonRect, X, Y) then
  begin
    Key := VK_Escape;
    CalKeyDown(Sender, Key,Shift);
  end;

  {Check if mouse was pressed in date area}
  if PointInRect(GetCalendarRect, X, Y) then
  begin
    FMouseDown := True;
    nIndex := GetIndexFromPoint(X, Y);

    if (nIndex >= GetMonthBegin) and
       (nIndex < (DaysInMonth(m_CurrentMonth) + GetMonthBegin)) then
    begin
      SetDate(nIndex - m_CurrentDateIndex);
      DrawFocusFrame(nIndex, False);
    end
    else
      FMouseDown := False;
  end;
end;

{******************* Form Mouse Move **********************
 **********************************************************}
procedure TCalendarPopUp.CalMouseMove(Sender: TObject; Shift: TShiftState; X,
  Y: Integer);
var
  nIndex: Integer;
begin
  {Check if mouse was pressed in date area}
  if PointInRect(GetCalendarRect, X, Y) then
  begin
    nIndex := GetIndexFromPoint(X, Y);
    if (nIndex >= GetMonthBegin) and
       (nIndex < (DaysInMonth(m_CurrentMonth) + GetMonthBegin)) and
       (nIndex <> m_CurrentDateIndex) then
    begin
      if not FMouseDown then
      begin
        if m_PreviousDateHighlight <> nIndex
        then begin
          EraseDateFrame(m_PreviousDateHighlight);
          DrawFocusFrame(nIndex, True);
          m_PreviousDateHighlight := nIndex;
        end;
      end
      else begin
        SetDate(nIndex - m_CurrentDateIndex);
        EraseDateFrame(m_PreviousDateHighlight);
        DrawFocusFrame(nIndex, False);
      end;
    end
    else
    begin
      EraseDateFrame(m_PreviousDateHighlight);
      m_PreviousDateHighlight := 0;
    end;
  end
  else begin
    EraseDateFrame(m_PreviousDateHighlight);
    m_PreviousDateHighlight := 0;
  end;
end;

{******************* Form Mouse Up ************************
 **********************************************************}
procedure TCalendarPopUp.CalMouseUp(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
  if FMouseDown then
  begin
    FMouseDown := False;
    TDateEdit(FControl).Date := m_CurrentDateSelected;
    Hide;
    ModalResult := mrOK;
  end;
end;

{********************** Form Paint ************************
 **********************************************************}
procedure TCalendarPopUp.WMPaint(var Message: TWMPaint);
var
  DC: HDC;
  PS: TPaintStruct;
begin
  if FCanvas = nil then
  begin
    FCanvas := TControlCanvas.Create;
    FCanvas.Control := Self;
  end;
  DC := Message.DC;
  if DC = 0 then DC := BeginPaint(Handle, PS);
  FCanvas.Handle := DC;
  try
    DrawCalendarBorder;
    DrawMonthHeader;
    DrawDaysHeader;
    DrawDates;
    DrawButtons;
    DrawFocusFrame(m_CurrentDateIndex, False);
  finally
    FCanvas.Handle := 0;
    if Message.DC = 0 then EndPaint(Handle, PS);
  end;
end;

{********************* Get Left Button Rectangle ******************
 ***** Get the rectangle used for the left button.            *****
 ******************************************************************}
function TCalendarPopUp.GetLeftButtonRect: TRect;
begin
   {Define Left Button Rectangle}
   Result.Top := ClientRect.Top + FBorder;
   Result.Bottom := Result.Top + FButtonHeight;
   Result.Left := ClientRect.Left + (FBorder + FTextIndent + FButtonWidth);
   Result.Right := Result.Left + FButtonWidth;
end;

{******************** Get Right Button Rectangle ******************
 ***** Get the rectangle used for the right button.           *****
 ******************************************************************}
function TCalendarPopUp.GetRightButtonRect: TRect;
var
  TempRect: TRect;
begin
   {Define Right Button Rectangle}
   TempRect.Top := ClientRect.Top + FBorder;
   TempRect.Bottom := TempRect.Top + FButtonHeight;
   TempRect.Right := FBorder + FTextIndent + (FFontWidth * 3 * 7)-FButtonWidth;
   TempRect.Left := TempRect.Right - FButtonWidth;

   Result := TempRect;
end;

{********************* Get DblLeft Button Rectangle ***************
 ***** Get the rectangle used for the dblleft button.         *****
 ******************************************************************}
function TCalendarPopUp.GetDblLeftButtonRect: TRect;
var
  TempRect: TRect;
begin
   {Define DblLeft Button Rectangle}
   TempRect.Top := ClientRect.Top + FBorder;
   TempRect.Bottom := TempRect.Top + FButtonHeight;
   TempRect.Left := ClientRect.Left + FBorder + FTextIndent;
   TempRect.Right := TempRect.Left + FButtonWidth;

   Result := TempRect;
end;

{******************** Get DblRight Button Rectangle ***************
 ***** Get the rectangle used for the dblright button.        *****
 ******************************************************************}
function TCalendarPopUp.GetDblRightButtonRect: TRect;
var
  TempRect: TRect;
begin
   {Define DblRight Button Rectangle}
   TempRect.Top := ClientRect.Top + FBorder;
   TempRect.Bottom := TempRect.Top + FButtonHeight;
   TempRect.Right := FBorder + FTextIndent + (FFontWidth * 3 * 7);
   TempRect.Left := TempRect.Right - FButtonWidth;

   Result := TempRect;
end;

{******************** Get Cancel Button Rectangle *****************
 ***** Get the rectangle used for the Cancel button.          *****
 ******************************************************************}
function TCalendarPopUp.GetCancelButtonRect: TRect;
var
  TempRect: TRect;
begin
   {Define Cancel (Bottom, Right) Button Rectangle}
   TempRect.Top := ClientRect.Bottom - FButtonWidth - FBorder;
   TempRect.Bottom := TempRect.Top + FButtonHeight;
   TempRect.Right := FBorder + FTextIndent + (FFontWidth * 3 * 7);
   TempRect.Left := TempRect.Right - FButtonWidth;

   Result := TempRect;
end;

{********************** Get Calendar Rectangle ********************
 ***** Get the rectangle used for the calendar section        *****
 ******************************************************************}
function TCalendarPopUp.GetCalendarRect: TRect;
var
  TempRect: TRect;
begin
  TempRect := ClientRect;

  with TempRect do
  begin
    Left := FBorder + FTextIndent;
    Top := (FFontHeight * 2) + FBorder;
    Bottom := Top + (FFontHeight * 6);
    Right := Left + (7 * (FFontWidth * 3));
  end;

  Result := TempRect;
end;

{******************** Get Rectangle From Index ********************
 ***** Get the rectangle used for the calendar section        *****
 ******************************************************************}
function TCalendarPopUp.GetRectFromIndex(nIndex: Integer): TRect;
var
  TempRect: TRect;
  nWeek: Integer;
  nDay: Integer;
begin
  TempRect := GetCalendarRect;

  with TempRect do
  begin
    case nIndex of
      01..07: nWeek := 1;
      08..14: nWeek := 2;
      15..21: nWeek := 3;
      22..28: nWeek := 4;
      29..35: nWeek := 5;
      36..42: nWeek := 6;
    else
      nWeek := 6;
    end;

    nDay := nIndex - ((nWeek - 1) * 7);

    Left := Left + ((FFontWidth * 3) * (nDay - 1));
    Top := (FFontHeight * nWeek) + FFontHeight + FBorder;
    Bottom := Top +  FFontHeight ;
    Right := Left + FFontWidth * 3;
  end;

  Result := TempRect;
end;

{*************************** Get Month Begin **************************
 ***** This function Gets the index value of the first day of the *****
 ***** month.                                                     *****
 ********************************************************************** }
function TCalendarPopUp.GetMonthBegin: Integer;
var
  DOW: Integer;
begin
  DOW := DayOfWeek(EncodeDate(m_CurrentYear, m_CurrentMonth, 1)) - 1;
  if DOW = 0 then DOW := 7;
  Result := (DOW - (FControl as TDateEdit).StartOfWeek + 7) mod 7 + 1;
end;

{********************** Is Leap Year **********************
 **********************************************************}
function TCalendarPopUp.IsLeapYear: Boolean;
begin
  Result := (m_CurrentYear mod 4 = 0) and
           ((m_CurrentYear mod 100 <> 0) or (m_CurrentYear mod 400 = 0));
end;

{********************** LoadDateArray *********************
 **********************************************************}
procedure TCalendarPopUp.LoadDateArray;
var
  nIndex: Integer;
  nBeginIndex, nEndIndex: Integer;
begin
  nBeginIndex := GetMonthBegin;
  nEndIndex := nBeginIndex + DaysInMonth(m_CurrentMonth) - 1;
  for nIndex := 1 to 42 do
  begin
    if (nIndex < nBeginIndex) or (nIndex > nEndIndex) then
      m_DateArray[nIndex] := '  '
    else
      m_DateArray[nIndex] := IntToStr((nIndex - nBeginIndex) + 1);
  end;
end;

{******************** Get Index From Date *****************
 **********************************************************}
function TCalendarPopUp.GetIndexFromDate: Integer;
begin
  Result := m_CurrentDay + GetMonthBegin;
end;

{****************** Get Index From Point ******************
 **********************************************************}
function TCalendarPopUp.GetIndexFromPoint(nLeft: Integer ; nTop: Integer): Integer;
var
  nIndex, nWeek, nDay: Integer;
  nResult: Real;
  TempRect: Trect;
begin
  TempRect := GetCalendarRect;

  nIndex := -1;
  {Is point in the calendar rectangle?}
  if (nLeft > TempRect.Left) and (nTop > TempRect.Top) and
     (nLeft < TempRect.Right) and (nTop < TempRect.Bottom) then
  begin
    {Determine the week number of the selected date }
    nResult := (nTop - FBorder) / (FFontHeight) - 1;
    nWeek := Trunc(nResult);

    {FDjust Date Rect }
    TempRect.Top := TempRect.Top + ((nWeek - 1) * FFontHeight);
    TempRect.Bottom := TempRect.Top + FFontHeight;
    TempRect.Left := FBorder + FTextIndent;
    TempRect.Right := TempRect.Left + FFontWidth * 3;

    {Determine the day number of the selected date }
    for nDay := 1 to 7 do        {Cycle through the days}
    begin
      nIndex := nDay + ((nWeek - 1) * 7);
      if (nLeft >= TempRect.Left) and (nLeft <= TempRect.Right) then
        Break
      else
      begin
        TempRect.Left := TempRect.Right;
        TempRect.Right := TempRect.Left + FFontWidth * 3;
      end;
    end;
  end;

  Result := nIndex;
end;

{******************** Get Previous Day ********************
 **********************************************************}
procedure TCalendarPopUp.PrevDay;
begin
  SetDate(-1);
end;

{********************* Get Next Day ***********************
 **********************************************************}
procedure TCalendarPopUp.NextDay;
begin
  SetDate(+1);
end;

{******************** Get Previous Week *******************
 **********************************************************}
procedure TCalendarPopUp.PrevWeek;
begin
  SetDate(-7);
end;

{******************** Get Next Week ***********************
 **********************************************************}
procedure TCalendarPopUp.NextWeek;
begin
  SetDate(+7);
end;

{******************** GetPreviousMonth ********************
 **********************************************************}
procedure TCalendarPopUp.PrevMonth;
var
   nDays: Integer;
   nMonth: Integer;
begin
  if m_CurrentMonth > 1 then
    nMonth := m_CurrentMonth - 1
  else
    nMonth := 12;

  nDays := DaysInMonth(nMonth);
  SetDate(-nDays);
end;

{******************** Get Next Month **********************
 **********************************************************}
procedure TCalendarPopUp.NextMonth;
begin
  SetDate(DaysInMonth(m_CurrentMonth));
end;

{******************** Get Next Year ***********************
 **********************************************************}
procedure TCalendarPopUp.NextYear;
begin
  {if the current year is a leap year and the date is
   before February 29, add 1 day}
  if IsLeapYear and (m_CurrentMonth < 3) then SetDate(+1);

  SetDate(365);
  {if the current year is a leap year and the date is
   after February 29, add 1 day}
  if IsLeapYear and (m_CurrentMonth > 3) then SetDate(+1);
end;

{******************* GetPrevious Year *********************
 **********************************************************}
procedure TCalendarPopUp.PrevYear;
begin
  {if the current year is a leap year and the date is
   after February 29, subtract 1 day}
  if IsLeapYear and (m_CurrentMonth > 3) then SetDate(-1);

  SetDate(-365);
  {if the Previous year is a leap year and the date is
   before February 29, subtract 1 day}
  if IsLeapYear and (m_CurrentMonth < 3) then SetDate(-1);
end;

{***************** Set Date **************************
 **** This procedure FDjusts the date by nDays    ****
 **** nDays can be possitive or negative. It      ****
 **** also populates the vars YEAR, MONTH and DAY ****
 *****************************************************}
procedure TCalendarPopUp.SetDate(nDays: Integer);
begin
  {Save current date information}
  m_PreviousDateIndex := m_CurrentDateIndex;
  m_PreviousDateHighlight := m_CurrentDateIndex;
  DecodeDate(m_CurrentDateSelected, m_PreviousYear, m_PreviousMonth, m_PreviousDay);

  {Change the date and update member variables}
  m_CurrentDateSelected := m_CurrentDateSelected + nDays;
  DecodeDate(m_CurrentDateSelected, m_CurrentYear, m_CurrentMonth, m_CurrentDay);
  m_CurrentDateIndex := (m_CurrentDay + GetMonthBegin) - 1;

  {Reload Date Array if month or year changed}
  if (m_CurrentMonth <> m_PreviousMonth) or
     (m_CurrentYear <> m_PreviousYear) then LoadDateArray;
end;

procedure TCalendarPopUp.WMActivate(var Message: TWMActivate);
begin
  inherited;
  if Message.Active = WA_INACTIVE
    then Hide;
end;

{-------------------------------------------------------------}
{---------------------- TDayName -----------------------------}
{-------------------------------------------------------------}
constructor TDayName.Create;
begin
  inherited Create;
  FSunday := ShortDayNames[1];
  FMonday := ShortDayNames[2];
  FTuesday := ShortDayNames[3];
  FWednesday := ShortDayNames[4];
  FThursday := ShortDayNames[5];
  FFriday := ShortDayNames[6];
  FSaturday := ShortDayNames[7];
end;

destructor TDayName.Destroy;
begin
  inherited Destroy;
end;

{-------------------------------------------------------------}
{---------------------- TMonthName ---------------------------}
{-------------------------------------------------------------}
constructor TMonthName.Create;
begin
  inherited Create;
  FJanuary := LongMonthNames[1];
  FFebruary := LongMonthNames[2];
  FMarch := LongMonthNames[3];
  FApril := LongMonthNames[4];
  FMay := LongMonthNames[5];
  FJune := LongMonthNames[6];
  FJuly := LongMonthNames[7];
  FAugust := LongMonthNames[8];
  FSeptember := LongMonthNames[9];
  FOctober := LongMonthNames[10];
  FNovember := LongMonthNames[11];
  FDecember := LongMonthNames[12];
end;

destructor TMonthName.Destroy;
begin
  inherited Destroy;
end;

procedure TDateEdit.ClearDate(Sender: TObject);
begin
  Click;
  FDate := 0;
  Text := '';
  SetFocus;
end;

destructor TDateEdit.Destroy;
begin
  if Assigned(fBtnClear)then
    FBtnClear.Free;
  FBtnPopup.Free;
  FDayName.Free;
  FMonthName.Free;
  ClearValidDates;
  lstDates.Free;
  inherited Destroy;
end;

procedure TDateEdit.WMSize(var message: TWMSize);
begin
  FBtnPopup.Height := ClientHeight;
  FBtnPopup.Width := ClientHeight;
  FBtnPopup.Left := ClientWidth - ClientHeight;
  FBtnPopup.Refresh;

  if Assigned(fBtnClear)then
  begin
    FBtnClear.Height := ClientHeight;
    FBtnClear.Width := ClientHeight;
    FBtnClear.Left := ClientWidth - ClientHeight*2;
    FBtnClear.Refresh;
  end;
end;

function TDateEdit.GetDate: TDateTime;
begin
  GetDate := FDate;
end;

procedure TDateEdit.SetDate(dtArg: TDateTime);
begin
  if FDate <> dtArg then
  begin
    FDate := dtArg;
    Modified := True;
    if FDate = 0 then
      Text := ''
    else
      Text := FormatDateTime('dd.mm.yyyy', FDate);
    if Assigned(FOnDateChange) then FOnDateChange(Self);
  end;
end;

function TDateEdit.GetDayArray: TDayArray;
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

function TDateEdit.GetMonthArray: TMonthArray;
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

procedure TDateEdit.SetBtnDateStyle (value : tDateBtnStyle);
begin
  if value<>FBtnDateStyle
  then begin
    FBtnDateStyle := value;
    case value of
      btsDropDown : begin {internal ressource, found in Windows.pas (d2, d3)}
//                    FBtnPopup.Glyph.Handle := LoadBitmap(0, PChar(OBM_COMBO));
                      FBtnPopup.Glyph.Handle := LoadBitmap(0, PChar(ODT_COMBOBOX));
		    end;
      btsCalendar : begin
                      FBtnPopup.Glyph.Handle := LoadBitmap(hInstance, 'BTNPOPUP');
                    end;
    end;
  end;
end;

procedure TDateEdit.DoEnter;
begin
  inherited DoEnter;
  Token := 1;
  SetSeperators;
  SelectToken;
end;

procedure TDateEdit.DoExit;
begin
  inherited DoExit;
  if Length(Text)=0
  then
    fDate := 0
  else try
    FDate := StrToDate(Text);
  except
    SetFocus;
  end;
end;

(*********************************************
Is the supplied data in the date list?
*********************************************)
function TDateEdit.DateInList(dt: TDateTime): Boolean;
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
procedure TDateEdit.AddValidDate(dt: TDateTime);
var
  pDate: PTDateTime;
begin
  New(pDate);
  pDate^ := dt;
  lstDates.Add(PDate);
end;

procedure TDateEdit.ClearValidDates;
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

procedure TDateEdit.KeyPress(var Key: Char);
begin
  if not (Key in ['0'..'9', DateSeparator, #8, #27, #13])
  then begin
    Key := #0;
  end
  else
  if Key = DateSeparator then
  begin
    if Token < 3 then
	 begin
//		Inc(Token);
		SetSeperators;
		SelectToken;
//      Key := #0;
	 end
//	 else
//		Key := #0;
  end;
  inherited KeyPress(Key);
end;

procedure TDateEdit.KeyDown(var Key: Word; Shift: TShiftState);
begin
  inherited KeyDown(Key, Shift);
  if (Key in [VK_SPACE, VK_DOWN]) and (ssAlt in Shift)
    then FBtnPopup.Click;
end;

(*********************************************
Determine which token the user is on and highlight
the entire text of that token.
*********************************************)
procedure TDateEdit.MouseUp(Button: TMouseButton; ShiftState: TShiftState; X, Y: Integer);
begin
  SetToken;
  SelectToken;
  inherited MouseUp(Button, ShiftState, X, Y);
end;

procedure TDateEdit.SetStartOfWeek(Value: TDayOfWeek);
begin
  if FStartOfWeek <> Value then FStartOfWeek := Value;
end;

(*********************************************
Set the positions of the seperators in text.
*********************************************)
procedure TDateEdit.SetSeperators;
//var
// I: Integer;
begin
{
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
procedure TDateEdit.SetToken;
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
procedure TDateEdit.SelectToken;
begin
{
  case Token of
	 1: SendMessage(Handle, em_SetSel, 0, MAKELONG(0, nSep1 - 1));
	 2: SendMessage(Handle, em_SetSel, 0, MAKELONG(nSep1, (nSep2 - 1)));
	 3: SendMessage(Handle, em_SetSel, 0, MAKELONG(nSep2, ((Length(Text)))));
  end;
}
end;

procedure TDateEdit.PopupCalendar(Sender: TObject);
begin
  Click;
  if not frmCalendar.Visible then
    begin
      frmCalendar.DropDown;
      frmCalendar.SetFocus;
    end
  else
    begin
      frmCalendar.Hide;
      SetFocus;
    end;
  {SendMessage(Handle,WM_KILLFOCUS,0,0);}
  Refresh;
end;

procedure TDateEdit.SetCanClear(value : boolean);
begin
  if FCanClear<>value then begin
    FCanClear := Value;
    if FCanClear then begin
      FBtnClear := TBitBtn{TSpeedButton}.Create (Self);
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

procedure TDateEdit.CreateParams(var Params: TCreateParams);
begin
  inherited CreateParams(Params);
  Params.Style := Params.Style or WS_CLIPCHILDREN;
end;

constructor TDateEdit.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
//  Parent := AOwner as TWinControl;
  Token := 1;
  FCanClear := False;
  FDate := 0;
  FStartOfWeek := 1;
  FDayName := TDayName.Create;
  FMonthName := TMonthName.Create;
  FColorVal := clBlue;
  FColorTitle := clNavy;
  FColorArrow := clBlack;
  FBtnDateStyle := btsCalendar{btsDropDown};
(*
  FBtnClear := TBitBtn{TSpeedButton}.Create (Self);
  FBtnClear.Visible := True;
  FBtnClear.Parent := Self;
  FBtnClear.Glyph.Handle := LoadBitmap(hInstance, 'BTNCLEAR');
  FBtnClear.OnClick := ClearDate;
  FBtnClear.TabStop := False;
//  FBtnClear.Cursor := crArrow;
*)
  FBtnPopup := TBitBtn{TSpeedButton}.Create (Self);
  FBtnPopup.Visible := True;
  FBtnPopup.Parent := Self;
  FBtnPopup.Glyph.Handle := LoadBitmap(hInstance, 'BTNPOPUP');
  FBtnPopup.OnClick := PopupCalendar;
  FBtnPopup.TabStop := False;
//  FBtnPopup.Cursor := crArrow;

  ControlStyle := ControlStyle - [csSetCaption];
  lstDates := TList.Create;
  frmCalendar := TCalendarPopUp.Create(Self);
  frmCalendar.Parent := AOwner as TWinControl;
  frmCalendar.Visible := False;
end;

constructor TDbDateEdit.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  inherited ReadOnly := True;
  FDataLink := TFieldDataLink.Create;
  FDataLink.Control := Self;
  FDataLink.OnDataChange := DataChange;
  FDataLink.OnEditingChange := EditingChange;
  FDataLink.OnUpdateData := UpdateData;
end;

destructor TDbDateEdit.Destroy;
begin
  FDataLink.Free;
  FDataLink := nil;
  FCanvas.Free;
  inherited Destroy;
end;

procedure TDbDateEdit.Notification(AComponent: TComponent; Operation: TOperation);
begin
  inherited Notification(AComponent, Operation);
  if (Operation = opRemove) and (FDataLink <> nil) and
     (AComponent = DataSource) then DataSource := nil;
end;

procedure TDbDateEdit.SetDate(dtArg: TDateTime);
begin
  inherited SetDate(dtArg);
  if Field.AsDateTime <> dtArg then
  begin
    Field.AsDateTime := dtArg;
    Modified := True;
  end;
end;

procedure TDbDateEdit.KeyPress(var Key: char);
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

procedure TDbDateEdit.KeyDown(var Key: Word; Shift: TShiftState);
begin
  inherited KeyDown(Key, Shift);
  if (Key = VK_DELETE) or ((Key = VK_INSERT) and (ssShift in Shift)) then
    FDataLink.Edit;
end;

procedure TDbDateEdit.Click;
begin
  FDataLink.Edit;
  inherited Click;
  FDataLink.Modified;
end;

procedure TDbDateEdit.SetFocused(Value: Boolean);
begin
  if FFocused <> Value then
  begin
    FFocused := Value;
    if (FAlignment <> taLeftJustify)
      then Invalidate;
    FDataLink.Reset;
  end;
end;

procedure TDbDateEdit.Change;
begin
  FDataLink.Modified;
  inherited Change;
end;

function TDbDateEdit.GetDataSource: TDataSource;
begin
  Result := FDataLink.DataSource;
end;

procedure TDbDateEdit.SetDataSource(Value: TDataSource);
begin
  FDataLink.DataSource := Value;
end;

function TDbDateEdit.GetDataField: string;
begin
  Result := FDataLink.FieldName;
end;

procedure TDbDateEdit.SetDataField(const Value: string);
begin
  FDataLink.FieldName := Value;
end;

function TDbDateEdit.GetReadOnly: Boolean;
begin
  Result := FDataLink.ReadOnly;
end;

procedure TDbDateEdit.SetReadOnly(Value: Boolean);
begin
  FDataLink.ReadOnly := Value;
end;

function TDbDateEdit.GetField: TField;
begin
  Result := FDataLink.Field;
end;

procedure TDbDateEdit.DataChange(Sender: TObject);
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

procedure TDbDateEdit.EditingChange(Sender: TObject);
begin
  inherited ReadOnly := not FDataLink.Editing;
end;

procedure TDbDateEdit.UpdateData(Sender: TObject);
begin
  try
    FDataLink.Edit;
    FDataLink.Field.Text := Text;
  except
  end;
end;

procedure TDbDateEdit.WMPaste(var message: TMessage);
begin
  FDataLink.Edit;
  inherited;
end;

procedure TDbDateEdit.WMCut(var message: TMessage);
begin
  FDataLink.Edit;
  inherited;
end;

procedure TDbDateEdit.CMEnter(var message: TCMEnter);
begin
  SetFocused(True);
  inherited;
end;

procedure TDbDateEdit.CMExit(var message: TCMExit);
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

procedure Register;

begin
  RegisterComponents('Dodatno', [TDateEdit]);
  RegisterComponents('Dodatno', [TDbDateEdit]);
end;

end.

