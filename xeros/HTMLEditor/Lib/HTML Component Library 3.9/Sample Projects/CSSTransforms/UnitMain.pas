unit UnitMain;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, htmlcomp, htutils, htmldraw, htsvg, hthints;

type
  TForm1 = class(TForm)
    HtPanel1: THtPanel;
    procedure FormCreate(Sender: TObject);
    procedure HtPanel1UrlClick(Sender: TElement);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

procedure TForm1.FormCreate(Sender: TObject);
begin
  HtPanel1.LoadFromFile(ExtractFilePath(Paramstr(0)) + 'index.html');
end;

procedure TForm1.HtPanel1UrlClick(Sender: TElement);
begin
  if AnsiStartsWith(Sender['href'], 'index') then
    HtPanel1.LoadFromFile(ExtractFilePath(Paramstr(0))+Sender['href']);
end;

end.
