unit DateFT97;

(******************************************************************************
TDateFromTo97

Derived from
    tPanel

Properties
    DateFrom, DateTo : Dates selected
    PanelOrientation : select type of panel (horizontal or vertical)
    TextFrom : Caption 'From'
    TextTo : Caption 'To'
    ColorValidDate, ColorArrow, ColorDates, ColorTitle,
    ButtonDateStyle, CanClear, DayNames, MonthNames
    StartOfWeek : Set properties of DateFrom and DateTo

Event
    OnChange : when DateFrom or DateTo is changed

Author name=BOURMAD Mehdi
Author E-mail=bourmad@mygale.org
Author URL=www.mygale.org/~bourmad
******************************************************************************)

interface

uses
  Classes, Controls, ExtCtrls, Graphics, StdCtrls, SysUtils, DateEd97;


type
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

implementation

const
  IdsFrom = 'From';
  IdsTo   = 'To';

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

end.

