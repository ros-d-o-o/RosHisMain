unit DateEd97;

(******************************************************************************
TDateEdit97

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
  WinTypes, WinProcs, Messages, Classes, Graphics, Controls,
  Dialogs, Forms, StdCtrls, Buttons, CalPop97,System.SysUtils;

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
    FBtnClear : tBitBtn;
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

implementation

{$R *.RES}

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
      Text := FormatDateTime('dd.mm.yyyy', FDate);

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
//                      FBtnPopup.Glyph.Handle := LoadBitmap(0, PChar(OBM_COMBO));
							 FBtnPopup.Glyph.Handle := LoadBitmap(0, PChar(ODT_COMBOBOX));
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
		SetSeperators;
		SelectToken;
//      Key := #0;
	 end
//	 else
//		Key := #0;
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
var
  I: Integer;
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

end.

