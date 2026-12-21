unit Main;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, PTT_TLB, MailSlotUtils;

type
  TSporocilo = record
    Koda : Integer;         { 1 - check in, 2 - check out }
    Ekstenzija : Integer;
    Param1 : Integer;       { COS za Check in/out }
    Param2 : Integer;       { CountryID za Check in/out }
  end;
  TForm1 = class(TForm)
    Button1: TButton;
    Button2: TButton;
    Button3: TButton;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Button3Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    PTT : IPTTAuto;
    MS : TMailSlot;
  end;

var
  Form1: TForm1;

implementation
uses
  ComObj;

{$R *.DFM}

procedure TForm1.Button1Click(Sender: TObject);
begin
  PTT.CheckIn(123,0,1,'Gost 1');
end;

procedure TForm1.Button2Click(Sender: TObject);
begin
  PTT.CheckOut(123,0,1,'Gost 1');
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
//  PTT := CoPTTAuto.CreateRemote('Zdravstvo1');
  MS := TMailSlot.Create('Zdravstvo1','PTT',SizeOf(TSporocilo));
end;

procedure TForm1.Button3Click(Sender: TObject);
var
  Sporocilo : TSporocilo;
begin
  Sporocilo.Koda := 3;
  Sporocilo.Ekstenzija := 1;
  if MS.Zapisi(Sporocilo)<=0 then
    ShowMessage('Napaka pri zapisovanju')
  else
    ShowMessage('Zapisovanje uspelo');
end;

end.
