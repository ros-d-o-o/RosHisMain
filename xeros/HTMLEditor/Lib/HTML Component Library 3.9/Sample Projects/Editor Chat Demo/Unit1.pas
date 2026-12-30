unit Unit1;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Character, Math, Vcl.ExtCtrls, System.Generics.Collections,
  htmlcomp, htxml, htmlpars, Vcl.StdCtrls, htmledit, htutils, htmlcss, htmldraw, htinet, hteditactions,
  Vcl.ImgList, Vcl.Buttons, htchat, Vcl.ComCtrls, Vcl.ToolWin, htcanvas, Clipbrd, htcanvasdx;

type

  TChatForm = class(TForm)
    HtPanel1: THtPanel;
    Panel1: TPanel;
    HtmlEditor1: THtmlEditor;
    SendButton: TButton;
    ImageList1: TImageList;
    ToolBar1: TToolBar;
    SmileMenuBtn: TToolButton;
    ImageBtn: TButton;
    ImageEdit: TEdit;
    MapBtn: TButton;
    MapEdit: TEdit;
    SendFileBtn: TButton;
    FileEdit: TEdit;
    Timer1: TTimer;
    procedure Button1Click(Sender: TObject);
    procedure SendButtonClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure HtPanel1UrlClick(Sender: TElement);
    procedure SmileMenuButtonClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure HtPanel1AfterImageLoaded(Sender: TObject; Image: THtImage);
    procedure ImageBtnClick(Sender: TObject);
    procedure MapBtnClick(Sender: TObject);
    procedure SendFileBtnClick(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
  private
    L: TChatList;
  public
    Activated: boolean;
    ChatProducer: TChatProducer;
    FileList: TList;
    IdCounter: integer;
   end;

const SmilesBar: array[0..2] of TSmileBarRec = (
  (MenuSym: $1f601; StartSym: $1f601; EndSym: $1F640),
  (MenuSym: $1F680; StartSym: $1F680; EndSym: $1F6A0 ),
  (MenuSym: $1F6A1; StartSym: $1F691; EndSym: $1F6C0 )
);


var
  ChatForm: TChatForm;

implementation

{$R *.dfm}


procedure TChatForm.Button1Click(Sender: TObject);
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

procedure TChatForm.SendButtonClick(Sender: TObject);
var s: string;
begin
  HtmlEditor1.Doc.BodyElement.Tag := '';
  s := ChatProducer.ReplaceHTMLUrls(HtmlEditor1.Doc.BodyElement.InnerHTML);
  L.Add(TChatBalloon.Create(cdFromWeb, 'John', s, Now + 0.03, true));
  HtPanel1.Doc.BodyElement.AddHTML(ChatProducer.Generate(L, L.Count - 1));
  HtPanel1.Doc.RecalcStyles;
  HtPanel1.Doc.Recalc;
  HtPanel1.ScrollY(1000000);
  HtmlEditor1.HTML.Text := '<span>&nbsp;</span>';
  HtmlEditor1.SetFocus;
end;

procedure TChatForm.SendFileBtnClick(Sender: TObject);
begin
  HtmlEditor1.HTML.Text := '<img style="float:left; margin: 10px" src="_shelllargeicons/' +
    ExtractFileExt(FileEdit.Text)+'"><p>' + FileEdit.Text + '<p><a file="' + HtmlEncodeAttr(FileEdit.Text) +
      '"><button>Download</button></a>';
  SendButtonClick(nil);
end;

procedure TChatForm.FormActivate(Sender: TObject);
begin
  if not Activated then
    Button1Click(nil);
  Activated := true;
end;

procedure TChatForm.FormCreate(Sender: TObject);
begin
  HtmlEditor1.HTML.Text := '&nbsp;';
  ChatProducer := TChatProducer.Create(ExtractFilePath(Paramstr(0))+'img\', HtmlEditor1);
  FileList := TList.Create;
end;

function IsImageURL(const s: string): boolean;
var HS: THtInetClient;
begin
  try
    HS := THtInetClient.Create;
    try
      HS.TimeOut := 1000;
      HS.Get(s);
      Result := pos('image', AnsiLowerCase(HS.ResponseContentType)) > 0;
    finally
      HS.Free
    end;
  except
    Result := false;
  end;
end;

procedure TChatForm.HtPanel1AfterImageLoaded(Sender: TObject; Image: THtImage);
begin
  PostMessage(THtPanel(Sender).Handle, WM_PAINT, 0, 0);
  PostMessage(THtPanel(Sender).Handle, WM_VSCROLL, SB_BOTTOM, 0);
end;

procedure TChatForm.HtPanel1UrlClick(Sender: TElement);
var GUID : TGUID;
begin
  if Sender['file'] <> '' then
  begin
    CreateGUID(GUID);
    Sender.OuterHTML := '<div><control type="tprogressbar" width="300" id="' + GUIDToString(GUID) +
       '"></control><a action="cancel" guid="' + GUIDToString(GUID) + '"><button>Cancel</button></div>';
    HtPanel1.Refresh;
    FileList.Add(HtPanel1.Doc.GetElementbyId(GUIDToString(GUID)));
  end else
    ShowMessage('Clicked: ' + Sender['href']);
end;

procedure TChatForm.ImageBtnClick(Sender: TObject);
begin
  HtmlEditor1.HTML.Text := ImageEdit.Text;
  SendButtonClick(nil);
end;

procedure TChatForm.MapBtnClick(Sender: TObject);
begin
  HtmlEditor1.HTML.Text := MapEdit.Text;
  SendButtonClick(nil);
end;

procedure TChatForm.SmileMenuButtonClick(Sender: TObject);
var P: TPoint;
begin
  P :=  TSpeedButton(Sender).Parent.ClientToScreen(Point(TSpeedButton(Sender).Left, TSpeedButton(Sender).Top));
  ChatProducer.ShowSmileMenu(P.X, P.Y, SmilesBar);
end;

procedure TChatForm.Timer1Timer(Sender: TObject);
var i: integer;
    E: TControlElement;
    PB: TProgressBar;
begin
  i := 0;
  while i < FileList.Count do
  begin
    E := TControlElement(FileList[i]);
    PB := TProgressBar(E.Control);
    PB.Position := PB.Position + 5;
    if PB.Position >= 100 then
    begin
      FileList.Delete(i);
      E.Parent.InnerHTML := '<span>Downloaded</span>';
      HtPanel1.Refresh;
    end else
      inc(i);
  end;


end;

initialization

  RegisterClass(TProgressBar);

end.
