unit main;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, messaging,
  StdCtrls;

type
  TfrmMain = class(TForm)
    Button1: TButton;
    procedure Button1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmMain: TfrmMain;
  msg: TfrmMessaging;

implementation

{$R *.DFM}

procedure TfrmMain.Button1Click(Sender: TObject);
begin
  msg.Show:= True;
  
end;

procedure TfrmMain.FormCreate(Sender: TObject);
begin

  msg:= TfrmMessaging.Create(self);
  msg.Defaults(); // nastavi default vrednosti za vse parametre razen Port
  msg.Port:= 4411;
  msg.Init();
  msg.Show:= false;
  msg.Sound:= true;
  msg.Ring:= true;
  msg.RingStartTime:= strToTime('20:00:00');
  msg.RingStopTime:= strToTime('5:00:00');
end;

end.
