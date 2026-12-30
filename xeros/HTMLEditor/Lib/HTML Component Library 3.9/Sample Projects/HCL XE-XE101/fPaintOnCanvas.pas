unit fPaintOnCanvas;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes,
  Graphics, Controls, Forms, Dialogs, ExtCtrls, htmlcomp,
  StdCtrls, htmldraw;

type
  TPaintFrame = class(TFrame)
    PaintBox1: TPaintBox;
    Button1: TButton;
    StartPanel: THtPanel;
    procedure Button1Click(Sender: TObject);
    procedure PaintBox1Paint(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

implementation

uses UnitMain;

{$R *.dfm}

procedure TPaintFrame.Button1Click(Sender: TObject);
var D: THtDocument;
begin
  D := THtDocument.Create;
  try
    D.Parse('This is <b>HTML</b> <span color="green">text<span>');
    D.Draw(PaintBox1.Canvas, PaintBox1.ClientRect);
  finally
    D.Free
  end;
end;

procedure TPaintFrame.PaintBox1Paint(Sender: TObject);
begin
  PaintBox1.Canvas.Brush.Color := clWhite;
  PaintBox1.Canvas.FillRect(PaintBox1.ClientRect);
end;

initialization

  RegisterDemoFrame(TPaintFrame, 'Canvas', 0);


end.
