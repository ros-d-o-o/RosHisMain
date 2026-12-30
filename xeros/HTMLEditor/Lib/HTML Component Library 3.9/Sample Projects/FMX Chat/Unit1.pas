unit Unit1;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants,
  FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics, FMX.Dialogs, FMX.StdCtrls,
  FMX.Layouts, fmx.fhtmlcomp, fmx.fhtmledit, FMX.Controls.Presentation, fmx.fhtmldraw,
  htchat;

type
  TChatForm = class(TForm)
    Panel1: TPanel;
    Editor: THtmlEditor;
    Panel2: TPanel;
    SendBtn: TButton;
    HtPanel1: THtPanel;
    procedure FormCreate(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure SendBtnClick(Sender: TObject);
  private
    L: TChatList;
    procedure AddSamples;
  public
    Activated: boolean;
    ChatProducer: TChatProducer;

  end;

var
  ChatForm: TChatForm;

implementation

{$R *.fmx}

procedure TChatForm.AddSamples;
begin
   L := TChatList.Create;
   L.Add(TChatBalloon.Create(cdFromWeb, 'John', 'Lorem ipsum dolor sit amet, consectetur adipiscing elit', Now));
   L.Add(TChatBalloon.Create(cdToWeb, 'Paul', 'Sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat', Now+0.01));
   L.Add(TChatBalloon.Create(cdFromWeb, 'John', 'Duis aute irure dolor in reprehenderit in voluptate velit esse', Now + 0.02));
   L.Add(TChatBalloon.Create(cdFromWeb, 'John', 'Excepteur sint occaecat cupidatat non proident, sunt in culpa', Now + 0.03));
   L.Add(TChatBalloon.Create(cdToWeb, 'Paul', 'Et harum quidem rerum facilis est et expedita distinctio', Now + 0.01));
   L.Add(TChatBalloon.Create(cdFromWeb, 'John', 'Nam libero tempore, cum soluta nobis est', Now + 0.03));
   HtPanel1.HTML.Text := ChatProducer.Generate(L);
   HtPanel1.ScrollY(1000000);
end;


procedure TChatForm.FormActivate(Sender: TObject);
begin
  if not Activated then
    AddSamples;
  Activated := true;
end;

procedure TChatForm.FormCreate(Sender: TObject);
begin
  Editor.HTML.Text := 'http://image.shutterstock.com/display_pic_with_logo/295900/125824049/stock-photo-young-lady-standing-on-top-of-a-hill-with-bicycle-and-enjoying-the-sunset-over-sea-125824049.jpg';
  ChatProducer := TChatProducer.Create(ExtractFilePath(Paramstr(0))+'img\', Editor);
end;

procedure TChatForm.SendBtnClick(Sender: TObject);
var s: string;
begin
  Editor.Doc.BodyElement.Tag := '';
  s := ChatProducer.ReplaceHTMLUrls(Editor.Doc.BodyElement.InnerHTML);
  L.Add(TChatBalloon.Create(cdFromWeb, 'John', s, Now + 0.03, true));
  HtPanel1.Doc.BodyElement.AddHTML(ChatProducer.Generate(L, L.Count - 1));
  HtPanel1.Doc.RecalcStyles;
  HtPanel1.Doc.Recalc;
  HtPanel1.ScrollY(1000000);
  Editor.HTML.Text := '<span>&nbsp;</span>';
  Editor.SetFocus;
end;

end.
