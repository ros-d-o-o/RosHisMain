unit Main;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls,MailSlotUtils;

type
  TSporocilo = record
    Koda : Integer;
    Soba : Integer;
  end;
  TForm1 = class(TForm)
    Button1: TButton;
    Button2: TButton;
    Button3: TButton;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
    MS : TMailSlot;
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.DFM}

procedure TForm1.Button1Click(Sender: TObject);
begin
  if not MS.KreirajMS then
    ShowMessage('Napaka pri kreiranju slota')
  else
    ShowMessage('Mail slot kreiran');
end;

procedure TForm1.Button2Click(Sender: TObject);
var
  Sporocilo : TSporocilo;
  Koda : Integer;
begin
  Sporocilo.Soba := 123;
  Sporocilo.Koda := 456;
  Koda := MS.Zapisi(Sporocilo);
  if Koda=-1 then
    ShowMessage('Napaka pri odpiranju MS za pisanje')
  else if Koda=-2 then
    ShowMessage('Napaka pri zapisovanju na slot')
  else
    ShowMessage('Zapisovanje uspelo');
end;

procedure TForm1.Button3Click(Sender: TObject);
var
  Sporocilo : TSporocilo;
  Koda : Integer;
begin
  Koda := MS.Precitaj(Sporocilo);
  if Koda=-1 then
    ShowMessage('Napaka pri Get Info')
  else if Koda=0 then
    ShowMessage('Nobenega sporocila')
  else if Koda=-2 then
    ShowMessage('Napaka pri èitanju sporoèila')
  else
    ShowMessage('Prebrano sporocilo : Koda='+IntToStr(Sporocilo.Koda)+' Soba='+IntToStr(Sporocilo.Soba));
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
  MS := TMailSlot.Create('Zdravstvo1','PTT',SizeOf(TSporocilo));
end;

end.
