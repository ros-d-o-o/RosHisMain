unit Unit2;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls;

type
  TForm1 = class(TForm)
    Edit1: TEdit;
    Edit2: TEdit;
    Edit3: TEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    procedure Edit1KeyPress(Sender: TObject; var Key: Char);
    procedure Edit2KeyPress(Sender: TObject; var Key: Char);
    procedure FormActivate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;
  StartKK_prm: string;
  CharZaTestVnosaSCitalcem: string;
  CharZaKonecStevilkeKK: string;
  CharZaZacetekStevilkeKK: string;


implementation

{$R *.dfm}

procedure TForm1.FormActivate(Sender: TObject);
begin
  CharZaKonecStevilkeKK := '+';
  CharZaZacetekStevilkeKK := 'è';
end;

procedure TForm1.Edit1KeyPress(Sender: TObject; var Key: Char);
begin
  if (Key = #13) and (Length(Edit1.Text) > 22) then  Key := #0; // upoštevaj enter samo do 22 znaka, èe gre za roèni vnos
//  if (Key = #13) then  Key := #0; // pri roènem vnosu gre v naslednje polje z TAB

  if (Key = CharZaKonecStevilkeKK) then // prebran je znak +
  begin
    Edit1.Text := copy(Edit1.Text, Pos(CharZaZacetekStevilkeKK, Edit1.Text)+1, Length(Edit1.Text)-Pos(CharZaZacetekStevilkeKK, Edit1.Text)+1);

    if (Length(Edit1.Text) = 16) then // èe je številka dolga 16 znakov gre za klasièno KK, vstavi presledke
      Edit1.Text := copy(Edit1.Text, 1, 4) + ' ' + copy(Edit1.Text, 5, 4) + ' ' + copy(Edit1.Text, 9, 4) + ' ' + copy(Edit1.Text, 13, 4);

    Key := #0;
    Perform(WM_NEXTDLGCTL, 0, 0);

    Edit2.Text := CharZaKonecStevilkeKK; // znak prepiš v polje za veljavnost, zato da boš lahko testiral ali gre za vnos preko èitlaca
  end;

  if (Key = #13) then Perform(WM_NEXTDLGCTL, 0, 0);
end;

procedure TForm1.Edit2KeyPress(Sender: TObject; var Key: Char);
begin
  if (Key = #13) and (Pos(CharZaKonecStevilkeKK, Edit2.Text) > 0) then Key := #0; // èe gre za vnos preko èitalca ne upoštevaj enter

  if (Key = 'j') then
  begin
    Edit2.Text := copy(Edit2.Text, 3, 2) + '/' + copy(Edit2.Text, 1, 2);

    Key := #0;
    Perform(WM_NEXTDLGCTL, 0, 0);
  end;

  if (Key = #13) then Perform(WM_NEXTDLGCTL, 0, 0);
end;

end.
