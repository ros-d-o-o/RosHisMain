unit fLabelFrame;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes,
  Graphics, Controls, Forms, Dialogs, ExtCtrls, htmlcomp,
  StdCtrls, htmldraw, GIFImg;

type
  TLabelFrame = class(TFrame)
    StartPanel: THtPanel;
    HtLabel1: THtLabel;
    Image1: TImage;
    Memo1: TMemo;
    procedure HtLabel1UrlClick(Sender: TElement);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

implementation

{$R *.dfm}

uses UnitMain;

procedure TLabelFrame.HtLabel1UrlClick(Sender: TElement);
begin
  if Sender['href']='src' then
  begin
    Memo1.Lines.Text := HtLabel1.Caption;
    Memo1.Visible := true;
  end;
end;

initialization

  RegisterDemoFrame(TLabelFrame, 'Label', 1);


end.
