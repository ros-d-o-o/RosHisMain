unit Unit29;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, htaddict, dxSpellCheckerCore, cxClasses,
  dxSpellChecker, Vcl.StdCtrls, Vcl.ExtCtrls, htmlcomp, htmledit, htdxspell, htmldraw;

type
  TDXSpellForm = class(TForm)
    dxSpellChecker1: TdxSpellChecker;
    HtmlEditor1: THtmlEditor;
    Button1: TButton;
    procedure Button1Click(Sender: TObject);
    function HtmlEditor1SpellCheck(Element: TElement;
      const Word: string): Boolean;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DXSpellForm: TDXSpellForm;

implementation

{$R *.dfm}

procedure TDXSpellForm.Button1Click(Sender: TObject);
begin
  dxSpellChecker1.Check(HtmlEditor1);
end;

function TDXSpellForm.HtmlEditor1SpellCheck(Element: TElement;
  const Word: string): Boolean;
begin
  Result := dxSpellChecker1.IsValidWord(Word)
end;

end.
