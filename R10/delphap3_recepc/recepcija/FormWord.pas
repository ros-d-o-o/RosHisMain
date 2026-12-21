unit FormWord;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Menus, OleCtnrs, ExtCtrls,Variants;

type
  TfrmWord = class(TForm)
    MainMenu1: TMainMenu;
    Izhod1: TMenuItem;
    Panel1: TPanel;
    OC: TOleContainer;
    procedure Izhod1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    Drzi : Boolean;
    { Public declarations }
    procedure Prikazi(Ime:string);
    procedure PokliciDokument(const Osnova,Ime:string;Parametri:Variant);
  end;

var
  frmWord: TfrmWord;

implementation
uses
  ComObj, AppGlob;
{$R *.DFM}

procedure TfrmWord.Prikazi(Ime:string);
begin
  OC.CreateObjectFromFile(Ime,False);
//  OC.DoVerb(0);
//  ShowModal;
end;

procedure TfrmWord.PokliciDokument(const Osnova,Ime:string;Parametri:Variant);
var
  MSWord: Variant;
  I : Integer;
begin
  MSWord := CreateOleObject('Word.Basic');	{ create instance from ProgID }
  MSWord.FileOpen(Osnova);
  if not VarIsNull(Parametri) then
    for I:=VarArrayLowBound(Parametri,1) to VarArrayHighBound(Parametri,1) do
      begin
        MsWord.EditReplace(Find := '#'+IntToZeroStr(I+1,2), Replace := Parametri[I],
                           ReplaceAll := 1);
      end;
  MSWord.FileSaveAs(Ime);
  OC.CreateObjectFromFile(Ime+'.DOC',False);
  ShowModal;
end;

procedure TfrmWord.Izhod1Click(Sender: TObject);
begin
  Close;
end;

procedure TfrmWord.FormCreate(Sender: TObject);
begin
  Close;
end;

end.
