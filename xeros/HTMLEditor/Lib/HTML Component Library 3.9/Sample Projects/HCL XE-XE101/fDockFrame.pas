unit fDockFrame;

{$I htmlinc.inc}

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Math, Graphics, Controls, Forms, Dialogs,
  {$IFDEF DXE2UP} Types, {$ENDIF}
  jpeg, ExtCtrls, ImgList, htmlpars, htmldraw, htmlcomp, htutils;

type
  TDockFrame = class(TFrame)
    StartPanel: THtPanel;
    macdock: TImageList;
    DockPanel: THtPanel;
    Image1: TImage;
    procedure DockPanelMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
  private
    { Private declarations }
  public
    LastP: TPoint;
  end;

implementation

{$R *.dfm}

uses unitMain;

procedure TDockFrame.DockPanelMouseMove(Sender: TObject; Shift: TShiftState; X,
  Y: Integer);
var
  E, C: TElement;
  i: Integer;
  R: single;
  P: TPoint;
  CR: TRectF;
begin
  if Point(X, Y) = LastP then
    exit;
  LastP := Point(X, Y);
  P := DockPanel.ScreenToClient(Point(X, Y));
  E := DockPanel.Doc.GetElementbyId('dock');
  for i := 0 to E.Count - 1 do
    if E.Elements[i].Tag = 'a' then
    begin
      C := E.Elements[i];
      CR := C.Rects(0);
      CR.Offset(round(C.RealLeft), round(C.RealTop));
      R := sqrt(sqr(abs(X - CR.Left - CR.Width / 2)) +
        abs(sqr(Y - CR.Top - CR.Height / 2)));
      R:=Math.max(1, 1 + (200 - R) / 200);
      C.AddCSS('zoom: '+ReplaceStr(formatfloat('0.##', R), ',', '.'));
    end;
  DockPanel.Doc.Changed :=true;
  DockPanel.Doc.NeedRecalc := true;
end;

initialization

  RegisterDemoFrame(TDockFrame, 'Mac Dock', 10);


end.
