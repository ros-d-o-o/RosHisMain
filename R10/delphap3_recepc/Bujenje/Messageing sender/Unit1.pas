unit Unit1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, ms,
  StdCtrls;

type
  TForm1 = class(TForm)
    Button1: TButton;
    procedure Button1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;
  msg: TfrmMSender;
implementation

{$R *.DFM}

procedure TForm1.Button1Click(Sender: TObject);
begin

  msg.AddMessage('68');
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
  msg:=TfrmMSender.Create(self);
  msg.LogLevel:=3;
  msg.Address:='127.0.0.1';
  msg.Port:=4411;
  msg.SenderID:=10;
  msg.MsgCheckInterval:=10000;
  msg.MaxIdleConnectionTime:=1000;
  msg.Init;
end;

end.
