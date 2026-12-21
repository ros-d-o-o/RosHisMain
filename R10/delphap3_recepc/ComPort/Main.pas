unit Main;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, DBClient;

type
  TForm1 = class(TForm)
    Button1: TButton;
    Button2: TButton;
    Edit1: TEdit;
    Edit2: TEdit;
    Button3: TButton;
    edOdgKDE: TEdit;
    Button9: TButton;
    Button10: TButton;
    Zapisi: TButton;
    edZapisi: TEdit;
    Button11: TButton;
    RemoteServer: TRemoteServer;
    procedure Button3Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure Button9Click(Sender: TObject);
    procedure Button10Click(Sender: TObject);
    procedure ZapisiClick(Sender: TObject);
    procedure Button11Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    KDE : Variant;
  end;

var
  Form1: TForm1;

implementation

uses SerijskaKomunikacija,ComObj;

{$R *.DFM}

procedure TForm1.Button3Click(Sender: TObject);
begin
  ShowMessage('Init='+IntToStr(SK.Inicializacija(2,9600,8,1,0)));
end;

procedure TForm1.Button1Click(Sender: TObject);
begin
  ShowMessage('Pošlji='+IntToStr(SK.PosljiNiz(Edit1.Text+#13#10)));
end;

procedure TForm1.Button2Click(Sender: TObject);
var
  Znak : Char;
begin
  ShowMessage('Èitaj='+IntToStr(SK.PrecitajZnak(Znak)));
  if Length(Edit2.Text)<30 then
    Edit2.Text := Edit2.Text+Znak
  else
    Edit2.Text := Znak;
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
//  RemoteServer.Connected := True;
  KDE := CreateOleObject('AutoKDE.KarticaKDE');
end;

procedure TForm1.FormDestroy(Sender: TObject);
begin
  KDE := Unassigned;
end;

procedure TForm1.Button9Click(Sender: TObject);
var
  Odgovor : string;
begin
  Odgovor := '';
  if not KDE.IzvrziKartico then
    Odgovor := 'Napaka';
  edOdgKDE.Text := Odgovor;
end;

procedure TForm1.Button10Click(Sender: TObject);
var
  Odgovor : string;
begin
  Odgovor := '';
  if not KDE.ZadrziKartico then
    Odgovor := 'Napaka';
  edOdgKDE.Text := Odgovor;
end;

procedure TForm1.ZapisiClick(Sender: TObject);
var
  Odgovor : string;
begin
  Odgovor := '';
  if not KDE.ZapisiKartico(5555,6666666) then
    Odgovor := 'Napaka';
  edOdgKDE.Text := Odgovor;
end;

procedure TForm1.Button11Click(Sender: TObject);
var
  Odgovor : string;
  StG,StK : Integer;
begin
  Odgovor := '';
  if KDE.PrecitajKartico(StG,StK) then
    Odgovor := IntToStr(StG)+' '+IntToStr(StK)
  else
    Odgovor := 'Napaka';
  edOdgKDE.Text := Odgovor;
end;

end.
