unit Main;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls,CaracasUtils;

type
  TForm1 = class(TForm)
    Button1: TButton;
    lbl1: TLabel;
    Button2: TButton;
    Button3: TButton;
    Button4: TButton;
    Button5: TButton;
    Button6: TButton;
    Button7: TButton;
    Button8: TButton;
    lblStatus: TLabel;
    Button9: TButton;
    Button10: TButton;
    Button11: TButton;
    Button12: TButton;
    Button13: TButton;
    Button14: TButton;
    Button15: TButton;
    Button16: TButton;
    Button17: TButton;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure Button5Click(Sender: TObject);
    procedure Button6Click(Sender: TObject);
    procedure Button7Click(Sender: TObject);
    procedure Button8Click(Sender: TObject);
    procedure Button9Click(Sender: TObject);
    procedure Button10Click(Sender: TObject);
    procedure Button11Click(Sender: TObject);
    procedure Button12Click(Sender: TObject);
    procedure Button13Click(Sender: TObject);
    procedure Button14Click(Sender: TObject);
    procedure Button15Click(Sender: TObject);
    procedure Button16Click(Sender: TObject);
    procedure Button17Click(Sender: TObject);
  private
    { Private declarations }
    LastWakeUp : TDateTime;
    procedure Check(Pogoj:Boolean);
    procedure ObdelajSporocilo(Sender:TObject;const Sporocilo:string);
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.DFM}

procedure TForm1.FormCreate(Sender: TObject);
begin
  Caracas := TCaracas.Create;
  Caracas.OnObdelajSporocilo := ObdelajSporocilo;
end;

procedure TForm1.FormDestroy(Sender: TObject);
begin
  Caracas.Free;
end;

procedure TForm1.Button1Click(Sender: TObject);
var
  Stevec : Integer;
  Znak : Char;
begin
  Stevec := 1;
  lbl1.Caption := '----';
  repeat
    Znak := Caracas.PocakajInObdelajPrispeliZnak(10);
    lbl1.Caption := IntToStr(Stevec)+' '+IntToStr(Ord(Znak));
    Inc(Stevec);
    Application.ProcessMessages;
  until Stevec=100;
end;

procedure TForm1.ObdelajSporocilo(Sender:TObject;const Sporocilo:string);
begin
  lbl1.Caption := System.Copy(Sporocilo,2,Length(Sporocilo)-2);
  Application.ProcessMessages;
end;

procedure TForm1.Check(Pogoj:Boolean);
begin
  if Pogoj then
    lblStatus.Caption := 'OK'
  else
    lblStatus.Caption := 'Error';
end;

procedure TForm1.Button2Click(Sender: TObject);
begin
  Check(Caracas.Bind(True));
end;

procedure TForm1.Button3Click(Sender: TObject);
begin
  Check(Caracas.Bind(False));
end;

procedure TForm1.Button4Click(Sender: TObject);
begin
  Check(Caracas.DateTime(0,Now));
end;

procedure TForm1.Button5Click(Sender: TObject);
begin
  LastWakeUp := Now+0.003;
  Check(Caracas.WakeUp(101,LastWakeUp,True));
end;

procedure TForm1.Button6Click(Sender: TObject);
begin
  Check(Caracas.WakeUp(101,LastWakeUp,False));
end;

procedure TForm1.Button7Click(Sender: TObject);
begin
  Check(Caracas.SwitchMsgWaitingLamp(101,True));
end;

procedure TForm1.Button8Click(Sender: TObject);
begin
  Check(Caracas.SwitchMsgWaitingLamp(101,False));
end;

procedure TForm1.Button9Click(Sender: TObject);
begin
  Check(Caracas.Digifon(101,True,'Trarara'));
end;

procedure TForm1.Button10Click(Sender: TObject);
begin
  Check(Caracas.CheckIn(101,0,1,'Soba 101'));
  Check(Caracas.CheckIn(131,29,1,''));
end;

procedure TForm1.Button11Click(Sender: TObject);
begin
  Check(Caracas.CheckOut(101,0,1,''));
  Check(Caracas.CheckOut(131,49,1,''));
end;

procedure TForm1.Button12Click(Sender: TObject);
begin
  Check(Caracas.SwitchWakeUp(101,True));
end;

procedure TForm1.Button13Click(Sender: TObject);
begin
  Check(Caracas.SwitchWakeUp(101,False));
end;

procedure TForm1.Button14Click(Sender: TObject);
begin
  Check(Caracas.Divert(101,5555,1,True));
end;

procedure TForm1.Button15Click(Sender: TObject);
begin
  Check(Caracas.Divert(101,5555,1,False));
end;

procedure TForm1.Button16Click(Sender: TObject);
begin
  Check(Caracas.SwitchDND(101,True));
end;

procedure TForm1.Button17Click(Sender: TObject);
begin
  Check(Caracas.SwitchDND(101,False));
end;

end.
