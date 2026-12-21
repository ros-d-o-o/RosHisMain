unit FormCitanjeDatuma;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, ComCtrls, Mask, Spin, Grids, Calendar;

type
  TfrmCitanjeDatuma = class(TForm)
    StatusBar1: TStatusBar;
    Panel1: TPanel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    BitBtn3: TBitBtn;
    Calendar: TCalendar;
    seDan: TSpinEdit;
    seMesec: TSpinEdit;
    seLeto: TSpinEdit;
    Bevel1: TBevel;
    procedure CalendarChange(Sender: TObject);
    procedure seDanChange(Sender: TObject);
    procedure seMesecChange(Sender: TObject);
    procedure seLetoChange(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    function PrecitajDatum(var Datum:TDateTime):Boolean;
  end;

var
  frmCitanjeDatuma: TfrmCitanjeDatuma;

implementation

{$R *.DFM}

function TfrmCitanjeDatuma.PrecitajDatum(var Datum:TDateTime):Boolean;
begin
  CalendarChange(Self);
  Result := ShowModal=mrOk;
  if Result then
    with Calendar do
      Datum := EncodeDate(Year,Month,Day)
  else
    Datum := 0;
end;

procedure TfrmCitanjeDatuma.CalendarChange(Sender: TObject);
begin
  seDan.Value := Calendar.Day;
  seMesec.Value := Calendar.Month;
  seLeto.Value := Calendar.Year;
end;

procedure TfrmCitanjeDatuma.seDanChange(Sender: TObject);
begin
  Calendar.Day := seDan.Value;
  CalendarChange(Sender);
end;

procedure TfrmCitanjeDatuma.seMesecChange(Sender: TObject);
begin
  Calendar.Month := seMesec.Value;
  CalendarChange(Sender);
end;

procedure TfrmCitanjeDatuma.seLetoChange(Sender: TObject);
begin
  Calendar.Year := seLeto.Value;
  CalendarChange(Sender);
end;

end.
