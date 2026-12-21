unit MyCustomEdit;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Mask;

type
  TNumGlyphs = Buttons.TNumGlyphs;

{ TEditButton }

  TEditButton = class (TWinControl)
  private
    FButton: TSpeedButton;
    FFocusControl: TWinControl;
    FOnClick: TNotifyEvent;
    function CreateButton: TSpeedButton;
    function GetGlyph: TBitmap;
    procedure SetGlyph(Value: TBitmap);
    function GetNumGlyphs: TNumGlyphs;
    procedure SetNumGlyphs(Value: TNumGlyphs);
    procedure BtnClick(Sender: TObject);
    procedure BtnMouseDown (Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure FDjustSize (var W: Integer; var H: Integer);
    procedure WMSize(var Message: TWMSize);  message WM_SIZE;
    procedure WMSetFocus(var Message: TWMSetFocus); message WM_SETFOCUS;
    procedure WMKillFocus(var Message: TWMKillFocus); message WM_KILLFOCUS;
    procedure WMGetDlgCode(var Message: TWMGetDlgCode); message WM_GETDLGCODE;
  protected
    procedure Loaded; override;
    procedure Notification(AComponent: TComponent;
      Operation: TOperation); override;
  public
    constructor Create(AOwner: TComponent); override;
    procedure SetBounds(ALeft, ATop, AWidth, AHeight: Integer); override;
  published
    property Align;
    property Ctl3D;
    property Glyph: TBitmap read GetGlyph write SetGlyph;
    property NumGlyphs: TNumGlyphs read GetNumGlyphs write SetNumGlyphs default 1;
    property DragCursor;
    property DragMode;
    property Enabled;
    property FocusControl: TWinControl read FFocusControl write FFocusControl;
    property ParentCtl3D;
    property ParentShowHint;
    property PopupMenu;
    property ShowHint;
    property TabOrder;
    property TabStop;
    property Visible;
    property OnClick: TNotifyEvent read FOnClick write FOnClick;
    property OnDragDrop;
    property OnDragOver;
    property OnEndDrag;
    property OnEnter;
    property OnExit;
    property OnStartDrag;
  end;

  TLookupControl = class;

  TDropDownAlign = (daLeft, daRight, daCenter);

  TMyCustomEdit = class(TCustomMaskEdit)
  private
    FButton: TEditButton;
    FEditorEnabled: Boolean;
    FLookup : TLookupControl;
    FLookupVisible : Boolean;
    FFocused: Boolean;
    FOnDropDown: TNotifyEvent;
    FOnCloseUp: TNotifyEvent;
    FDropDownAlign: TDropDownAlign;
    FDropDownWidth: Integer;
    FDropDownHeight: Integer;
    function GetMinHeight: Integer;
    procedure SetEditRect;
    procedure WMSize(var Message: TWMSize); message WM_SIZE;
    procedure CMEnter(var Message: TCMGotFocus); message CM_ENTER;
    procedure CMExit(var Message: TCMExit);   message CM_EXIT;
    procedure WMPaste(var Message: TWMPaste);   message WM_PASTE;
    procedure WMCut(var Message: TWMCut);   message WM_CUT;
    procedure WMGetDlgCode(var Message: TWMGetDlgCode); message WM_GETDLGCODE;
    procedure WMKillFocus(var Message: TMessage); message WM_KILLFOCUS;
    procedure WMSetFocus(var Message: TMessage); message WM_SETFOCUS;
  protected
    procedure GetChildren(Proc: TGetChildProc; Root: TComponent); override;
    function IsValidChar(Key: Char): Boolean; virtual;
    procedure BtnClick(Sender: TObject); virtual;
    procedure KeyPress(var Key: Char); override;
    procedure KeyDown(var Key: Word; Shift: TShiftState); override;
    procedure CreateParams(var Params: TCreateParams); override;
    procedure CreateWnd; override;
    function  CheckValue:Boolean; virtual;
    function  CreateLookup:TLookupControl; virtual;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    property Button: TEditButton read FButton;
    procedure CloseUp(Accept: Boolean); virtual;
    procedure DropDown; virtual;
  published
    property AutoSelect;
    property AutoSize;
    property BorderStyle;
    property CharCase;
    property Color;
    property Ctl3D;
    property DragCursor;
    property DragMode;
    property EditorEnabled: Boolean read FEditorEnabled write FEditorEnabled default True;
    property Enabled;
    property Font;
    property MaxLength;
    property ParentColor;
    property ParentCtl3D;
    property ParentFont;
    property ParentShowHint;
    property PopupMenu;
    property ReadOnly;
    property ShowHint;
    property TabOrder;
    property TabStop;
    property Text;
    property Visible;
    property DropDownAlign: TDropDownAlign read FDropDownAlign write FDropDownAlign default daLeft;
    property DropDownHeight: Integer read FDropDownHeight write FDropDownHeight default 0;
    property DropDownWidth: Integer read FDropDownWidth write FDropDownWidth default 0;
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
    property OnCloseUp: TNotifyEvent read FOnCloseUp write FOnCloseUp;
    property OnDropDown: TNotifyEvent read FOnDropDown write FOnDropDown;
  end;

  TLookupControl = class(TCustomControl)
  private
    FFocused: Boolean;
    FParentControl : TMyCustomEdit;
    function GetBorderSize: Integer;
    function GetTextHeight: Integer;
    procedure WMGetDlgCode(var Message: TMessage); message WM_GETDLGCODE;
    procedure WMKillFocus(var Message: TMessage); message WM_KILLFOCUS;
    procedure WMSetFocus(var Message: TMessage); message WM_SETFOCUS;
    procedure WMMouseActivate(var Message: TMessage); message WM_MOUSEACTIVATE;
  protected
    property ParentColor default False;
    property TabStop default True;
    procedure CreateParams(var Params: TCreateParams); override;
    procedure MouseDown(Button: TMouseButton; Shift: TShiftState;
      X, Y: Integer); override;
  public
    constructor Create(AOwner: TComponent); override;
  end;

  TLookupCalendar = class(TLookupControl)
  private
    FButtonWidth,FButtonHeight,FBorder,FTextIndent: integer;
    FCurrentDateSelected: TDateTime;
    FFontWidth: Integer;
    FFontHeight: Integer;
    FDateArray: array[1..42] of string[2];
    FCurrentDateIndex: Integer;
    FPreviousDateHighlight,
    FPreviousDateIndex: Integer;
    FPreviousDateRect: TRect;
    FMouseDown: Boolean;
    FCurrentDay, FCurrentYear, FCurrentMonth: Word;
    FPreviousDay, FPreviousYear, FPreviousMonth: Word;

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
    procedure KeyDown(var Key: Word; Shift: TShiftState);override;
    procedure MouseMove(Shift: TShiftState; X, Y: Integer); override;
    procedure MouseDown(Button: TMouseButton; Shift: TShiftState; X, Y: Integer); override;
    procedure MouseUp(Button: TMouseButton; Shift: TShiftState; X, Y: Integer); override;
    function DaysInMonth(nMonth: Integer): Integer;
  protected
    procedure Paint; override;
  public
    constructor Create(AOwner: TComponent); override;
  end;

  TDateEdit = class(TMyCustomEdit)
  private
    FDate : Variant;
    procedure SetDate(Value:Variant);
    function CheckDate(SetValue:Boolean):Boolean;
  protected
    function CreateLookup:TLookupControl; override;
    procedure DropDown; override;
    procedure CloseUp(Accept: Boolean);override;
    function  CheckValue:Boolean;override;
  public
    constructor Create(AOwner: TComponent); override;
    property Date : Variant read FDate write SetDate;
  end;

  TTimeEdit = class(TCustomMaskEdit)
  private
    FTime : Variant;
    procedure SetTime(Value:Variant);
    function CheckTime(SetValue:Boolean):Boolean;
    procedure CMExit(var Message: TCMExit);   message CM_EXIT;
  public
    constructor Create(AOwner: TComponent); override;
    property Time : Variant read FTime write SetTime;
  published
    property AutoSelect;
    property AutoSize;
    property BorderStyle;
    property CharCase;
    property Color;
    property Ctl3D;
    property DragCursor;
    property DragMode;
    property Enabled;
    property Font;
    property ImeMode;
    property ImeName;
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

procedure Register;

{$R *.RES}

implementation

procedure Register;
begin
  RegisterComponents('Dodatno', [TDateEdit]);
  RegisterComponents('Dodatno', [TTimeEdit]);
end;

{ TEditButton }

constructor TEditButton.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ControlStyle := ControlStyle - [csAcceptsControls, csSetCaption] +
    [csFramed, csOpaque];
  FButton := CreateButton;
  Glyph := nil;
  Width := 20;
  Height := 25;
end;

function TEditButton.CreateButton:TSpeedButton;
begin
  Result := TSpeedButton.Create (Self);
  Result.OnClick := BtnClick;
  Result.OnMouseDown := BtnMouseDown;
  Result.Visible := True;
  Result.Enabled := True;
  Result.Parent := Self;
end;

procedure TEditButton.Notification(AComponent: TComponent;
  Operation: TOperation);
begin
  inherited Notification(AComponent, Operation);
  if (Operation = opRemove) and (AComponent = FFocusControl) then
    FFocusControl := nil;
end;

procedure TEditButton.FDjustSize (var W: Integer; var H: Integer);
begin
  if (FButton = nil) or (csLoading in ComponentState) then Exit;
  if W < 15 then W := 15;
  FButton.SetBounds (0, 0, W, H);
end;

procedure TEditButton.SetBounds(ALeft, ATop, AWidth, AHeight: Integer);
var
  W, H: Integer;
begin
  W := AWidth;
  H := AHeight;
  FDjustSize (W, H);
  inherited SetBounds (ALeft, ATop, W, H);
end;

procedure TEditButton.WMSize(var Message: TWMSize);
var
  W, H: Integer;
begin
  inherited;

  { check for minimum size }
  W := Width;
  H := Height;
  FDjustSize (W, H);
  if (W <> Width) or (H <> Height) then
    inherited SetBounds(Left, Top, W, H);
  Message.Result := 0;
end;

procedure TEditButton.WMSetFocus(var Message: TWMSetFocus);
begin
  FButton.Invalidate;
end;

procedure TEditButton.WMKillFocus(var Message: TWMKillFocus);
begin
  FButton.Invalidate;
end;

procedure TEditButton.BtnMouseDown (Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
  if Button = mbLeft then
  begin
    if (FFocusControl <> nil) and FFocusControl.TabStop and
        FFocusControl.CanFocus and (GetFocus <> FFocusControl.Handle) then
      FFocusControl.SetFocus
    else if TabStop and (GetFocus <> Handle) and CanFocus then
      SetFocus;
  end;
end;

procedure TEditButton.BtnClick(Sender: TObject);
begin
  if Assigned(FOnClick) then FOnClick(Self);
end;

procedure TEditButton.WMGetDlgCode(var Message: TWMGetDlgCode);
begin
  Message.Result := DLGC_WANTARROWS;
end;

procedure TEditButton.Loaded;
var
  W, H: Integer;
begin
  inherited Loaded;
  W := Width;
  H := Height;
  FDjustSize (W, H);
  if (W <> Width) or (H <> Height) then
    inherited SetBounds (Left, Top, W, H);
end;

function TEditButton.GetGlyph: TBitmap;
begin
  Result := FButton.Glyph;
end;

procedure TEditButton.SetGlyph(Value: TBitmap);
begin
  if Value <> nil then
    FButton.Glyph := Value
  else
  begin
    FButton.Glyph.Handle := LoadBitmap(hInstance, 'BtnDown');
    FButton.NumGlyphs := 1;
    FButton.Invalidate;
  end;
end;

function TEditButton.GetNumGlyphs: TNumGlyphs;
begin
  Result := FButton.NumGlyphs;
end;

procedure TEditButton.SetNumGlyphs(Value: TNumGlyphs);
begin
  FButton.NumGlyphs := Value;
end;

{ TMyCustomEdit }

constructor TMyCustomEdit.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FButton := TEditButton.Create(Self);
  FButton.Width := 15;
  FButton.Height := 17;
  FButton.Visible := True;
  FButton.Parent := Self;
  FButton.FocusControl := Self;
  FButton.OnClick := BtnClick;

  FLookup := CreateLookup;
  FDropDownHeight := FLookup.Height;
  FDropDownWidth := FLookup.Width;

  Text := '';
  ControlStyle := ControlStyle - [csSetCaption];
  FEditorEnabled := True;
end;

destructor TMyCustomEdit.Destroy;
begin
  FButton := nil;
  FLookup := nil;
  inherited Destroy;
end;

procedure TMyCustomEdit.WMSize(var Message: TWMSize);
var
  MinHeight: Integer;
begin
  inherited;
  MinHeight := GetMinHeight;
  { text edit bug: if size to less than minheight, then edit ctrl does
    not display the text }
  if Height < MinHeight then
    Height := MinHeight
  else if FButton <> nil then
  begin
    if NewStyleControls and Ctl3D then
      FButton.SetBounds(Width - FButton.Width - 5, 0, FButton.Width, Height - 5)
    else FButton.SetBounds (Width - FButton.Width, 1, FButton.Width, Height - 3);
    SetEditRect;
  end;
end;

procedure TMyCustomEdit.CreateParams(var Params: TCreateParams);
begin
  inherited CreateParams(Params);
  Params.Style := Params.Style or ES_MULTILINE or WS_CLIPCHILDREN;
end;

procedure TMyCustomEdit.WMGetDlgCode(var Message: TWMGetDlgCode);
begin
  inherited;
  Message.Result := Message.Result and not DLGC_WANTTAB and not DLGC_WANTALLKEYS;
end;

procedure TMyCustomEdit.CreateWnd;
begin
  inherited CreateWnd;
  SetEditRect;
end;

procedure TMyCustomEdit.SetEditRect;
var
  Loc: TRect;
begin
  SendMessage(Handle, EM_GETRECT, 0, LongInt(@Loc));
  Loc.Bottom := ClientHeight + 1;  {+1 is workaround for windows paint bug}
  Loc.Right := ClientWidth - FButton.Width - 2;
  Loc.Top := 0;
  Loc.Left := 0;
  SendMessage(Handle, EM_SETRECTNP, 0, LongInt(@Loc));
  SendMessage(Handle, EM_GETRECT, 0, LongInt(@Loc));  {debug}
end;

function TMyCustomEdit.GetMinHeight: Integer;
var
  DC: HDC;
  SaveFont: HFont;
  I: Integer;
  SysMetrics, Metrics: TTextMetric;
begin
  DC := GetDC(0);
  GetTextMetrics(DC, SysMetrics);
  SaveFont := SelectObject(DC, Font.Handle);
  GetTextMetrics(DC, Metrics);
  SelectObject(DC, SaveFont);
  ReleaseDC(0, DC);
  I := SysMetrics.tmHeight;
  if I > Metrics.tmHeight then I := Metrics.tmHeight;
  Result := Metrics.tmHeight + I div 4 + GetSystemMetrics(SM_CYBORDER) * 4 + 2;
end;

procedure TMyCustomEdit.GetChildren(Proc: TGetChildProc; Root: TComponent);
begin
end;

procedure TMyCustomEdit.KeyPress(var Key: Char);
begin
  if Key = Char(VK_RETURN) then Key := #0
  else if not IsValidChar(Key) then
  begin
    Key := #0;
    MessageBeep(0)
  end;
  if Key <> #0 then inherited KeyPress(Key);
end;

function TMyCustomEdit.IsValidChar(Key: Char): Boolean;
begin
  Result := True;
end;

procedure TMyCustomEdit.WMPaste(var Message: TWMPaste);
begin
  if not FEditorEnabled or ReadOnly then Exit;
  inherited;
end;

procedure TMyCustomEdit.WMCut(var Message: TWMPaste);
begin
  if not FEditorEnabled or ReadOnly then Exit;
  inherited;
end;

procedure TMyCustomEdit.CMExit(var Message: TCMExit);
begin
  if not (csDesigning in ComponentState) then
    if FLookupVisible or not CheckValue then
      begin
        SetFocus;
        Exit;
      end;
  inherited;
end;

procedure TMyCustomEdit.CMEnter(var Message: TCMGotFocus);
begin
  if AutoSelect and not (csLButtonDown in ControlState) then
    SelectAll;
  inherited;
end;


function TMyCustomEdit.CheckValue:Boolean;
begin
  Result := True;
end;

function TMyCustomEdit.CreateLookup:TLookupControl;
begin
  Result := TLookupControl.Create(Self);
  Result.FParentControl := Self;
  Result.Visible := False;
  Result.Parent := Self;
end;

procedure TMyCustomEdit.DropDown;
var
  P: TPoint;
  Y: Integer;
begin
  if not FLookupVisible then
  begin
    if Assigned(FOnDropDown) then FOnDropDown(Self);
    FLookup.Color := Color;
    FLookup.Font := Font;
    if FDropDownWidth > 0 then
      FLookup.Width := FDropDownWidth else
      FLookup.Width := Width;
    if FDropDownHeight > 0 then
      FLookup.Height := FDropDownHeight else
      FLookup.Height := Height;
    P := Parent.ClientToScreen(Point(Left, Top));
    Y := P.Y + Height;
    if Y + FLookup.Height > Screen.Height then Y := P.Y - FLookup.Height;
    case FDropDownAlign of
      daRight: Dec(P.X, FLookup.Width - Width);
      daCenter: Dec(P.X, (FLookup.Width - Width) div 2);
    end;
    SetWindowPos(FLookup.Handle, HWND_TOP, P.X, Y, 0, 0,
      SWP_NOSIZE or SWP_NOACTIVATE or SWP_SHOWWINDOW);
    FLookupVisible := True;
    FLookup.MouseCapture := True;
    Repaint;
  end;
end;

procedure TMyCustomEdit.CloseUp(Accept: Boolean);
begin
  if FLookupVisible then
  begin
    FLookup.MouseCapture := False;
    if GetCapture <> 0 then SendMessage(GetCapture, WM_CANCELMODE, 0, 0);
    SetWindowPos(FLookup.Handle, 0, 0, 0, 0, 0, SWP_NOZORDER or
      SWP_NOMOVE or SWP_NOSIZE or SWP_NOACTIVATE or SWP_HIDEWINDOW);
    FLookupVisible := False;
    Invalidate;
    if Assigned(FOnCloseUp) then FOnCloseUp(Self);
  end;
end;

procedure TMyCustomEdit.KeyDown(var Key: Word; Shift: TShiftState);
begin
  inherited KeyDown(Key, Shift);
  if (Key = VK_UP) or (Key = VK_DOWN) then
    if ssAlt in Shift then
    begin
      if FLookupVisible then CloseUp(True) else DropDown;
      Key := 0;
    end;
end;

procedure TMyCustomEdit.BtnClick(Sender: TObject);
begin
  SetFocus;
  if not FFocused then Exit;
  if ReadOnly then
    MessageBeep(0)
  else if FLookupVisible then
    CloseUp(False)
  else
    DropDown;
end;

procedure TMyCustomEdit.WMKillFocus(var Message: TMessage);
begin
  FFocused := False;
  Inherited;
  Invalidate;
end;

procedure TMyCustomEdit.WMSetFocus(var Message: TMessage);
begin
  FFocused := True;
  Inherited;
  Invalidate;
end;

{ TLookupControl }

constructor TLookupControl.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  if NewStyleControls then
    ControlStyle := [csOpaque] else
    ControlStyle := [csOpaque, csFramed];
  ControlStyle := ControlStyle + [csNoDesignVisible, csReplicatable];
  ParentColor := False;
  TabStop := True;
end;

function TLookupControl.GetBorderSize: Integer;
var
  Params: TCreateParams;
  R: TRect;
begin
  CreateParams(Params);
  SetRect(R, 0, 0, 0, 0);
  FDjustWindowRectEx(R, Params.Style, False, Params.ExStyle);
  Result := R.Bottom - R.Top;
end;

function TLookupControl.GetTextHeight: Integer;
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

procedure TLookupControl.CreateParams(var Params: TCreateParams);
begin
  inherited CreateParams(Params);
  with Params do
  begin
    Style := WS_POPUP or WS_BORDER;
    ExStyle := WS_EX_TOOLWINDOW;
    WindowClass.Style := CS_SAVEBITS;
  end;
end;

procedure TLookupControl.WMGetDlgCode(var Message: TMessage);
begin
  Message.Result := DLGC_WANTARROWS or DLGC_WANTCHARS;
end;

procedure TLookupControl.WMKillFocus(var Message: TMessage);
begin
  FFocused := False;
  Inherited;
  Invalidate;
end;

procedure TLookupControl.WMSetFocus(var Message: TMessage);
begin
  FFocused := True;
  Inherited;
  Invalidate;
end;

procedure TLookupControl.WMMouseActivate(var Message: TMessage);
begin
  Message.Result := MA_NOACTIVATE;
end;

procedure TLookupControl.MouseDown(Button: TMouseButton; Shift: TShiftState;
  X, Y: Integer);
begin
  if Button = mbLeft then
    FParentControl.CloseUp(PtInRect(ClientRect, Point(X, Y)));
end;

{ TLookupCalendar }

constructor TLookupCalendar.Create(AOwner: TComponent);
var
  TH : Integer;
begin
  inherited Create(AOwner);
  TH := GetTextHeight;
  FFontHeight := TH*4 div 3;
  FFontWidth := TH*7 div 10;
  FButtonWidth := FFontWidth * 3 div 2;
  if FButtonWidth < 16 then FButtonWidth := 16;
  FButtonHeight := FButtonWidth;
  FBorder := FButtonWidth div 8;
  FTextIndent := FBorder;
  {Initialize form Height & Width based on Font }
  Height := (FFontHeight * 6) + (FFontHeight * 2) + (FBorder * 2);
  Width := ((FFontWidth *3) * 7) + (2* FBorder) + (2*FTextIndent);
  FMouseDown := False;
end;

function TLookupCalendar.DaysInMonth(nMonth: Integer): Integer;
const
  DaysPerMonth: array[1..12] of Integer =
    (31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31);
begin
  Result := DaysPerMonth[nMonth];
  if (nMonth = 2) and IsLeapYear(FCurrentYear) then Inc(Result); { leap-year Feb is special }
end;

procedure TLookupCalendar.DrawButtons;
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
  with Canvas do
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
    Brush.Color := clBlack;
    OldStyle := Brush.Style;
    Brush.Style := bsSolid;
    Pen.Color := clBlack;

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
    Brush.Color := clBlack;
    Brush.Style := bsSolid;
    Pen.Color := clBlack;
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

procedure TLookupCalendar.DrawCalendarBorder;
var
  rectDraw: TRect;
begin
  rectDraw := ClientRect;
  with Canvas do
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

procedure TLookupCalendar.DrawDates;
var
   nIndex, nWeek, nDay: Integer;
   pDate: PChar;
   TempRect: Trect;
   dtTest: TDateTime;
begin
  pDate := StrAlloc(3);

  with Canvas do
  begin
    {Define normal font }
    Font := FParentControl.Font;

    {Cycle through the weeks }
    for nWeek := 1 to 6 do
    begin
      {Cycle through the days }
      for nDay := 1 to 7 Do
      begin
        nIndex := nDay + ((nWeek - 1) * 7);

        StrPCopy(pDate, FDateArray[nIndex]);
        if FDateArray[nIndex] <> '  ' then
        begin
          dtTest := EncodeDate(FCurrentYear, FCurrentMonth, StrToInt(FDateArray[nIndex]));
(*!!!          if (ctlParent as TDateEdit97).DateInList(dtTest) then
            Font.Color := (ctlParent as TDateEdit97).ColorValidDate
          else !!!*)
            Font.Color := {(ctlParent as TDateEdit97).ColorDates}clBlack;
        end;

        TempRect := GetCalendarRect;
        with TempRect do
        begin
          Left := Left + ((FFontWidth * 3) * (nDay - 1));
          Top := (FFontHeight * nWeek) + FFontHeight + FBorder;
          Bottom := Top +  FFontHeight ;
          Right := Left + FFontWidth * 3;
        end;

        DrawText(Handle, pDate, Length(FDateArray[nIndex]),
                 TempRect, (DT_CENTER or DT_VCENTER or DT_TOP or DT_SINGLELINE));
      end;

    end;
  end;

  StrDispose(pDate);
end;

{*********************** Draw Days ************************
 **********************************************************}
procedure TLookupCalendar.DrawDaysHeader;
const
  DayArray : array[1..7] of string[2] = ('po','to','sr','èe','pe','so','ne');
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
    DayNo := ({(ctlParent as TDateEdit97).StartOfWeek}1 + I - 2) mod 7 + 1;
    StrPCopy(pDay, {(ctlParent as TDateEdit).}DayArray[DayNo]);
    DrawText(Canvas.Handle, pDay, 2, TempRect,
            (DT_CENTER or DT_TOP or DT_SINGLELINE));
    TempRect.Left := TempRect.Right;
    TempRect.Right := TempRect.Right + FFontWidth * 3;
 end;

 {Draw line below days }
 with Canvas do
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
procedure TLookupCalendar.DrawMonthHeader;
const
  MonthArray : array[1..12] of string[15] = ('januar','februar','marec',
    'april','maj','junij','julij','avgust','september','oktober','november','december');
var
   sMonth: String;
   pMonth: PChar;
   TempRect: Trect;
begin
  with Canvas do
  begin
    Font.Style := [fsBold];
    Font.Color := clBlack;
    sMonth := MonthArray[FCurrentMonth] + ' ' + IntToStr(FCurrentYear);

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
procedure TLookupCalendar.EraseDateFrame(nIndex: Integer);
var
  pDate :PChar;
  TempRect: TRect;
begin
  if nIndex > 0 then
  begin
    pDate := StrAlloc(3);
    Canvas.Font.Style := [];
    StrPCopy(pDate, FDateArray[nIndex]);
    Canvas.Brush.Color := clBtnFace;
    TempRect := GetRectFromIndex(nIndex);
    Canvas.FillRect(TempRect);
    DrawText(Canvas.Handle, pDate, Length(FDateArray[nIndex]),
             TempRect, (DT_CENTER or DT_VCENTER or DT_TOP or DT_SINGLELINE));
    StrDispose(pDate);
  end;
end;

{******************** Draw Focus Frame ********************
 **********************************************************}

procedure TLookupCalendar.DrawFocusFrame(nIndex: Integer; IsUp : boolean);
{if not Up, then Down ... for button style}
var
  pDate :PChar;
  TempRect: TRect;
  dtTest: TDateTime;
  CoulShadow,
  CoulHighlight : tColor;
begin
  if (nIndex > 0) and (nIndex < 42) then begin
    if FDateArray[nIndex] <> '  ' then
    begin
      pDate := StrAlloc(3);
      {Erase Previous Date Focus}
      EraseDateFrame(FPreviousDateIndex);

      {Draw the Date in Bold font}
      Canvas.Font.Style := [fsBold];
      dtTest := EncodeDate(FCurrentYear, FCurrentMonth, StrToInt(FDateArray[nIndex]));
(*!!!      if (ctlParent as TDateEdit97).DateInList(dtTest) then
        Canvas.Font.Color := (ctlParent as TDateEdit97).ColorValidDate
      else *)
        Canvas.Font.Color := {(ctlParent as TDateEdit97).ColorDates}clBlack;

      TempRect := GetRectFromIndex(nIndex);
      StrPCopy(pDate, FDateArray[nIndex]);
      DrawText(Canvas.Handle, pDate, Length(FDateArray[nIndex]),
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
      Canvas.Pen.Color := CoulShadow;
      Canvas.MoveTo(TempRect.Left, TempRect.Bottom - 1);
      Canvas.LineTo(TempRect.Left, TempRect.Top);
      Canvas.LineTo(TempRect.Right - 1, TempRect.Top);

      {Frame date with Highlight }
      Canvas.Pen.Color := CoulHighlight;
      Canvas.LineTo(TempRect.Right - 1, TempRect.Bottom - 1);
      Canvas.LineTo(TempRect.Left, TempRect.Bottom - 1);

      StrDispose(pDate);
    end;
  end;
end;

procedure TLookupCalendar.KeyDown(var Key: Word; Shift: TShiftState);
begin
  case Key of
    VK_Left: begin
      PrevDay;
      if (FCurrentMonth <> FPreviousMonth) or
         (FCurrentYear <> FPreviousYear) then
        Refresh else DrawFocusFrame(FCurrentDateIndex, False);
    end;

    VK_Right: begin
      NextDay;
      if (FCurrentMonth <> FPreviousMonth) or
         (FCurrentYear <> FPreviousYear) then
        Refresh else DrawFocusFrame(FCurrentDateIndex, False);
    end;

    VK_Up: begin
      PrevWeek;
      if (FCurrentMonth <> FPreviousMonth) or
         (FCurrentYear <> FPreviousYear) then
        Refresh else DrawFocusFrame(FCurrentDateIndex, False);
    end;

    VK_Down: begin
      NextWeek;
      if (FCurrentMonth <> FPreviousMonth) or
         (FCurrentYear <> FPreviousYear) then
        Refresh else DrawFocusFrame(FCurrentDateIndex, False);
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
      FMouseDown := False;
      with FParentControl as TDateEdit do
        CloseUp(True);
    end;

    VK_Escape: begin
      FMouseDown := False;
      with FParentControl as TDateEdit do
        CloseUp(False);
    end;
  end;
end;

procedure TLookupCalendar.MouseDown(Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  nIndex: Integer;
  Key: Word;
begin
  if not PtInRect(ClientRect, Point(X, Y)) then
    begin
      FMouseDown := False;
      with FParentControl as TDateEdit do
        CloseUp(False);
    end;

  {Check if mouse was pressed in Left button area}
  if PtInRect(GetLeftButtonRect, Point(X, Y)) then
  begin
    Key := VK_Prior;
    KeyDown(Key,Shift);
  end;

  {Check if mouse was pressed in Right button area}
  if PtInRect(GetRightButtonRect, Point(X, Y)) then
  begin
    Key := VK_Next;
    KeyDown(Key,Shift);
  end;

  {Check if mouse was pressed in DblLeft button area}
  if PtInRect(GetDblLeftButtonRect, Point(X, Y)) then
  begin
    Key := VK_End;
    KeyDown(Key,Shift);
  end;

  {Check if mouse was pressed in DblRight button area}
  if PtInRect(GetDblRightButtonRect, Point(X, Y)) then
  begin
    Key := VK_Home;
    KeyDown(Key,Shift);
  end;

  {Check if mouse was pressed in Cancel button area}
  if PtInRect(GetCancelButtonRect, Point(X, Y)) then
  begin
    Key := VK_Escape;
    KeyDown(Key,Shift);
  end;

  {Check if mouse was pressed in date area}
  if PtInRect(GetCalendarRect, Point(X, Y)) then
  begin
    FMouseDown := True;
    nIndex := GetIndexFromPoint(X, Y);

    if (nIndex >= GetMonthBegin) and
       (nIndex < (DaysInMonth(FCurrentMonth) + GetMonthBegin)) then
    begin
      SetDate(nIndex - FCurrentDateIndex);
      DrawFocusFrame(nIndex, False);
    end
    else
      FMouseDown := False;
  end;
end;

procedure TLookupCalendar.MouseMove(Shift: TShiftState; X, Y: Integer);
var
  nIndex: Integer;
begin
  {Check if mouse was pressed in date area}
  if PtInRect(GetCalendarRect, Point(X, Y)) then
  begin
    nIndex := GetIndexFromPoint(X, Y);
    if (nIndex >= GetMonthBegin) and
       (nIndex < (DaysInMonth(FCurrentMonth) + GetMonthBegin)) and
       (nIndex <> FCurrentDateIndex) then
    begin
      if not FMouseDown then
      begin
        if FPreviousDateHighlight <> nIndex
        then begin
          EraseDateFrame(FPreviousDateHighlight);
          DrawFocusFrame(nIndex, True);
          FPreviousDateHighlight := nIndex;
        end;
      end
      else begin
        SetDate(nIndex - FCurrentDateIndex);
        EraseDateFrame(FPreviousDateHighlight);
        DrawFocusFrame(nIndex, False);
      end;
    end
    else
    begin
      EraseDateFrame(FPreviousDateHighlight);
      FPreviousDateHighlight := 0;
    end;
  end
  else begin
    EraseDateFrame(FPreviousDateHighlight);
    FPreviousDateHighlight := 0;
  end;
end;

{******************* Form Mouse Up ************************
 **********************************************************}

procedure TLookupCalendar.MouseUp(Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
  if FMouseDown then
  begin
    FMouseDown := False;
    with FParentControl as TDateEdit do
      CloseUp(True);
  end;
end;

{********************** Form Paint ************************
 **********************************************************}
procedure TLookupCalendar.Paint;
begin
  DrawCalendarBorder;
  DrawMonthHeader;
  DrawDaysHeader;
  DrawDates;
  DrawButtons;
  DrawFocusFrame(FCurrentDateIndex, False);
end;

{********************* Get Left Button Rectangle ******************
 ***** Get the rectangle used for the left button.            *****
 ******************************************************************}
function TLookupCalendar.GetLeftButtonRect: TRect;
var
  TempRect: TRect;
begin
   {Define Left Button Rectangle}
   TempRect.Top := ClientRect.Top + FBorder;
   TempRect.Bottom := TempRect.Top + FButtonHeight;
   TempRect.Left := ClientRect.Left + (FBorder + FTextIndent + FButtonWidth);
   TempRect.Right := TempRect.Left + FButtonWidth;

   Result := TempRect;
end;

{******************** Get Right Button Rectangle ******************
 ***** Get the rectangle used for the right button.           *****
 ******************************************************************}
function TLookupCalendar.GetRightButtonRect: TRect;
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
function TLookupCalendar.GetDblLeftButtonRect: TRect;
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
function TLookupCalendar.GetDblRightButtonRect: TRect;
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
function TLookupCalendar.GetCancelButtonRect: TRect;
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
function TLookupCalendar.GetCalendarRect: TRect;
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
function TLookupCalendar.GetRectFromIndex(nIndex: Integer): TRect;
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
function TLookupCalendar.GetMonthBegin: Integer;
var
  DOW: Integer;
begin
  DOW := DayOfWeek(EncodeDate(FCurrentYear, FCurrentMonth, 1)) - 1;
  if DOW = 0 then DOW := 7;
  Result := (DOW - {(ctlParent as TDateEdit97).StartOfWeek}1 + 7) mod 7 + 1;
end;

{********************** LoadDateArray *********************
 **********************************************************}
procedure TLookupCalendar.LoadDateArray;
var
  nIndex: Integer;
  nBeginIndex, nEndIndex: Integer;
begin
  nBeginIndex := GetMonthBegin;
  nEndIndex := nBeginIndex + DaysInMonth(FCurrentMonth) - 1;
  for nIndex := 1 to 42 do
  begin
    if (nIndex < nBeginIndex) or (nIndex > nEndIndex) then
      FDateArray[nIndex] := '  '
    else
      FDateArray[nIndex] := IntToStr((nIndex - nBeginIndex) + 1);
  end;
end;

{******************** Get Index From Date *****************
 **********************************************************}
function TLookupCalendar.GetIndexFromDate: Integer;
begin
  Result := FCurrentDay + GetMonthBegin;
end;

{****************** Get Index From Point ******************
 **********************************************************}
function TLookupCalendar.GetIndexFromPoint(nLeft: Integer ; nTop: Integer): Integer;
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
procedure TLookupCalendar.PrevDay;
begin
  SetDate(-1);
end;

{********************* Get Next Day ***********************
 **********************************************************}
procedure TLookupCalendar.NextDay;
begin
  SetDate(+1);
end;

{******************** Get Previous Week *******************
 **********************************************************}
procedure TLookupCalendar.PrevWeek;
begin
  SetDate(-7);
end;

{******************** Get Next Week ***********************
 **********************************************************}
procedure TLookupCalendar.NextWeek;
begin
  SetDate(+7);
end;

{******************** GetPreviousMonth ********************
 **********************************************************}
procedure TLookupCalendar.PrevMonth;
var
   nDays: Integer;
   nMonth: Integer;
begin
  if FCurrentMonth > 1 then
    nMonth := FCurrentMonth - 1
  else
    nMonth := 12;

  nDays := DaysInMonth(nMonth);
  SetDate(-nDays);
end;

{******************** Get Next Month **********************
 **********************************************************}
procedure TLookupCalendar.NextMonth;
begin
  SetDate(DaysInMonth(FCurrentMonth));
end;

{******************** Get Next Year ***********************
 **********************************************************}
procedure TLookupCalendar.NextYear;
begin
  {if the current year is a leap year and the date is
   before February 29, add 1 day}
  if IsLeapYear(FCurrentYear) and (FCurrentMonth < 3) then SetDate(+1);

  SetDate(365);
  {if the current year is a leap year and the date is
   after February 29, add 1 day}
  if IsLeapYear(FCurrentYear) and (FCurrentMonth > 3) then SetDate(+1);
end;

{******************* GetPrevious Year *********************
 **********************************************************}
procedure TLookupCalendar.PrevYear;
begin
  {if the current year is a leap year and the date is
   after February 29, subtract 1 day}
  if IsLeapYear(FCurrentYear) and (FCurrentMonth > 3) then SetDate(-1);

  SetDate(-365);
  {if the Previous year is a leap year and the date is
   before February 29, subtract 1 day}
  if IsLeapYear(FCurrentYear) and (FCurrentMonth < 3) then SetDate(-1);
end;

{***************** Set Date **************************
 **** This procedure FDjusts the date by nDays    ****
 **** nDays can be possitive or negative. It      ****
 **** also populates the vars YEAR, MONTH and DAY ****
 *****************************************************}
procedure TLookupCalendar.SetDate(nDays: Integer);
begin
  {Save current date information}
  FPreviousDateIndex := FCurrentDateIndex;
  FPreviousDateHighlight := FCurrentDateIndex;
  DecodeDate(FCurrentDateSelected, FPreviousYear, FPreviousMonth, FPreviousDay);

  {Change the date and update member variables}
  FCurrentDateSelected := FCurrentDateSelected + nDays;
  DecodeDate(FCurrentDateSelected, FCurrentYear, FCurrentMonth, FCurrentDay);
  FCurrentDateIndex := (FCurrentDay + GetMonthBegin) - 1;

  {Reload Date Array if month or year changed}
  if (FCurrentMonth <> FPreviousMonth) or
     (FCurrentYear <> FPreviousYear) then LoadDateArray;
end;

constructor TDateEdit.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  EditMask := '99/99/9999;1; ';
  FDate := Null;
  Width := 80;
end;

function TDateEdit.CreateLookup:TLookupControl;
begin
  Result := TLookupCalendar.Create(Self);
  Result.FParentControl := Self;
  Result.Visible := False;
  Result.Parent := Self;
  FDropDownHeight := Result.Height;
  FDropDownWidth := Result.Width;
end;

procedure TDateEdit.DropDown;
begin
  with FLookup as TLookupCalendar do
    begin
      if FDate=Null then
        FCurrentDateSelected := SysUtils.Date
      else
        FCurrentDateSelected := FDate;
      {Extract date Components}
      DecodeDate(FCurrentDateSelected, FCurrentYear, FCurrentMonth, FCurrentDay);
      FCurrentDateIndex := FCurrentDay + GetMonthBegin - 1;
      FPreviousDateIndex := 0;
      FPreviousDateHighlight := 0;
      LoadDateArray;
      FMouseDown := False;
    end;
  inherited DropDown;
end;

procedure TDateEdit.CloseUp(Accept: Boolean);
begin
  if Accept then
    SetDate((FLookup as TLookupCalendar).FCurrentDateSelected);
  inherited;
end;

procedure TDateEdit.SetDate(Value:Variant);
begin
  try
    if Value=Null then
      EditText := '  .  .    '
    else
      EditText := FormatDateTime('dd/mm/yyyy',Value);
    FDate := Value;
  except
    EditText := '  .  .    ';
  end;
end;

function TDateEdit.CheckDate(SetValue:Boolean):Boolean;
var
  NDate : Variant;
begin
  Result := True;
  try
    if EditText='  .  .    ' then
      NDate := Null
    else
      NDate := StrToDate(EditText);
    if SetValue then
      SetDate(NDate);
  except
    Result := False;
  end;
end;

function TDateEdit.CheckValue:Boolean;
begin
  Result := CheckDate(True);
end;

constructor TTimeEdit.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  EditMask := '99:99;1; ';
  FTime := Null;
  Width := 40;
end;

procedure TTimeEdit.SetTime(Value:Variant);
begin
  try
    if Value=Null then
      EditText := '  :  '
    else
      EditText := FormatDateTime('hh:mm',Value);
    FTime := Value;
  except
    EditText := '  :  ';
  end;
end;

function TTimeEdit.CheckTime(SetValue:Boolean):Boolean;
var
  NTime : Variant;
begin
  Result := True;
  try
    if EditText='  :  ' then
      NTime := Null
    else
      NTime := StrToTime(EditText);
    if SetValue then
      SetTime(NTime);
  except
    Result := False;
  end;
end;

procedure TTimeEdit.CMExit(var Message: TCMExit);
begin
  if not (csDesigning in ComponentState) then
    if not CheckTime(True) then
      begin
        SetFocus;
        Abort;
        Exit;
      end;
  inherited;
end;

end.
