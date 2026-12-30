unit Unit1;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, hthunspell, nhunspell, Vcl.ImgList, htutils,
  Vcl.ExtCtrls, htmlcomp, htmledit, Vcl.ComCtrls, Vcl.ToolWin, Vcl.Menus, htmldraw;

type
  TForm40 = class(TForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    HtmlEditor1: THtmlEditor;
    ImageList1: TImageList;
    PopupMenu1: TPopupMenu;
    procedure FormCreate(Sender: TObject);
    function HtmlEditor1SpellCheck(Element: TElement;
      const Word: string): Boolean;
    procedure HtmlEditor1MouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure ToolButton1Click(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
  private
    SpellElement: TTextElement;
    SpellChar: integer;
    HSP: THtNHunSpellChecker;
    procedure SpellClick(Sender: TObject);
    function  IncorrectWord(const Sender: THtNhunSpellChecker; var Word: string): boolean;
  public
    { Public declarations }
  end;

var
  Form40: TForm40;

implementation

{$R *.dfm}

procedure TForm40.FormCreate(Sender: TObject);
begin
  Hunspell.ReadOXT(ExtractFilePath(ParamStr(0)) + 'dict-en.oxt');
  Hunspell.SpellDictionaries[0].Active := true;
  Hunspell.UpdateAndLoadDictionaries;
  HSP := THtNHunSpellChecker.Create;
  HSP.Editor := HtmlEditor1;
  HSP.OnIncorrectWord := IncorrectWord;
end;

procedure TForm40.FormDestroy(Sender: TObject);
begin
  HSP.Free
end;

procedure TForm40.HtmlEditor1MouseUp(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
var s: string;
    i: integer;
    L: TStringList;
    MI: TMenuItem;
begin
  if Button = mbRight then
  begin
    PopupMenu1.Items.Clear;
    s := HtmlEditor1.WordAt(X, Y, SpellElement, SpellChar);
    if s <> '' then
    begin
      if HSP.Valid(s) then
        exit;
      L := TStringList.Create;
      try
        for i := 0 to Hunspell.SpellDictionaryCount - 1 do
          if Hunspell.SpellDictionaries[i].Active then
            Hunspell.SpellDictionaries[i].Suggest(s, L);
        for i := 0 to L.Count - 1 do
        begin
          MI := TMenuItem.Create(PopupMenu1);
          PopupMenu1.Items.Add(MI);
          MI.Caption := L[i];
          MI.OnClick := SpellClick;
        end;
      finally
        L.Free
      end;
    end;
    if PopupMenu1.Items.Count > 0 then
      PopupMenu1.Popup(ClientToScreen(Point(X, Y)).X, ClientToScreen(Point(X, Y)).Y);
  end;
end;

function TForm40.HtmlEditor1SpellCheck(Element: TElement;
  const Word: string): Boolean;
begin
  Result := HSP.Valid(Word)
end;

function TForm40.IncorrectWord(const Sender: THtNhunSpellChecker;
  var Word: string): boolean;
var L: TStringList;
    mr: integer;
begin
  Result := true;
  L := TStringList.Create;
  try
    HSP.Suggest(Word, L);
    if L.Count > 0 then
    begin
       mr := MessageDlg(Format('Replace ''%s'' with ''%s''', [Word, L[0]]), mtConfirmation, [mbYes, mbNo, mbCancel], 0);
       if mr = mrCancel then
         Result := false
       else
       if mr = mrYes then
         Word := L[0];
    end;
  finally
    L.Free
  end;
end;

procedure TForm40.SpellClick(Sender: TObject);
begin
  SpellElement.SelectWordAt(SpellChar);
  HtmlEditor1.Doc.Selection.Text := TMenuItem(Sender).Caption;
end;

procedure TForm40.ToolButton1Click(Sender: TObject);
begin
 HSP.Check;
end;

end.
