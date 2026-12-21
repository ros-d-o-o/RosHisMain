unit messaging;

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, mmsystem,
  ScktComp, StdCtrls, ExtCtrls, OoMisc, Buttons, AppGlob;

type
  TfrmMessaging = class(TForm)
    lblHeading: TLabel;
    lblTime: TLabel;
    Label1: TLabel;
    btnOK: TBitBtn;
    btnNOK: TBitBtn;
    tmrCheckMsg: TTimer;
    Label4: TLabel;
    lblRoom: TLabel;
    Label2: TLabel;
    lblSetBy: TLabel;
    Label5: TLabel;
    lblAlarmTime: TLabel;
    img: TImage;
    sserver1: TServerSocket;
    tmrRestart: TTimer;
    procedure FormClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    
    procedure btnOKClick(Sender: TObject);
//    procedure sserverTriggerAvail(CP: TObject; Count: Word);
    procedure tmrCheckMsgTimer(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnNOKClick(Sender: TObject);
    procedure sserver1ClientRead(Sender: TObject;
      Socket: TCustomWinSocket);
    procedure sserver1ClientConnect(Sender: TObject;
      Socket: TCustomWinSocket);
    procedure sserver1ClientError(Sender: TObject;
      Socket: TCustomWinSocket; ErrorEvent: TErrorEvent;
      var ErrorCode: Integer);
    procedure tmrRestartTimer(Sender: TObject);
    procedure FormPaint(Sender: TObject);
  private
    { Private declarations }
    function GetDBData(const messageId: Cardinal; var status: char; var roomNumber: Cardinal; var alarmTime: TDateTime): Boolean;
    function UpdateDBData(const messageId: Cardinal; const status: char): Boolean;
    procedure ReadSocket;
  public
    { Public declarations }
    Sound: Boolean; //zaigra zvok ko sprejme sporoèilo
    Ring: Boolean; //zvoni ko se sporoèilo prikaže
    RingStartTime : TDateTime; // od katere ure naprej naj zvoni
    RingStopTime : TDateTime;  // do katere ure naj zvoni
    RingTimeStart: TDateTime; // ura od kdaj naj zvoni
    RingTimeStop: TDateTime; // ura do kdaj naj zvoni
    Show: Boolean; //ali se naj èakajoèe sporoèilo prikaže
    MessageWaiting: Boolean; //zastavica da èaka vsaj eno sporoèilo
    Port: Integer; //port za TCP/IP server

    procedure Init;
    procedure Defaults;

  end;

var
  frmMessagin: TfrmMessaging;

implementation

uses DataSQL;

{$R *.DFM}

var

  counter: Integer;
  buff: String;
  collect: Boolean;
  slMsg: TStringList;
  ringin: Boolean;
  alarm: boolean;
  messageId: Cardinal;
  readingSocket: Boolean;

const
  STX= #$02;
  ETX= #$03;

  //*****************
  // statusi
  _statusOK = '+';
  _statusNOK = '*';
  _statusRecepcija = 'R';
  _statusGost = 'G';
  //*****************

procedure TfrmMessaging.Defaults;
begin
  Sound:= false;
  Ring:= false;
  RingStartTime:=0;
  RingStopTime:=0;

  Show:= False;
  MessageWaiting:= False;

end;

procedure TfrmMessaging.Init;
begin
  try
    slMsg:= TStringList.Create();
    slMsg.Sorted:= False;
    slMsg.Duplicates:= dupAccept;
    buff:='';
    counter:=0;
    collect:= false;
    ringin:= false;
    alarm:= true;
    sserver1.Port:= Port;
    sserver1.Active:= True;
  except
  end;
end;


procedure TfrmMessaging.FormClick(Sender: TObject);
begin
  try
    sndPlaySound(NIL,
      SND_NODEFAULT Or SND_ASYNC Or SND_LOOP);
   
  except
  end;

end;

procedure TfrmMessaging.FormPaint(Sender: TObject);
begin
  self.left:=Screen.Width - 455;
  self.top:= 5;
end;


procedure TfrmMessaging.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  try

    sndPlaySound(NIL,
      SND_NODEFAULT Or SND_ASYNC Or SND_LOOP);
    ringin:= false;
  except
  end;
end;

procedure TfrmMessaging.btnOKClick(Sender: TObject);
begin
  try
    UpdateDbData(messageId, _statusOK);
    Self.Close;
  except
  end;
end;

procedure TfrmMessaging.tmrCheckMsgTimer(Sender: TObject);
begin
  try
    if slMsg.Count>0 then
    begin
      if show then
      begin
        ShowWindow(self.Handle, SW_SHOWNOACTIVATE);
        self.Visible:= true;
      end;
      if (ring and not ringin and self.Visible  and (Time>RingStartTime) and (Time<RingStopTime)) then
      begin
        ringin:= true;
        sndPlaySound('sound\ringin.wav',
        SND_NODEFAULT Or SND_ASYNC or SND_LOOP);
      end;
      MessageWaiting:= true;
    end else MessageWaiting:= false;
  except
  end;
end;

procedure TfrmMessaging.FormShow(Sender: TObject);
var
  senderId, tmp: String;
  status: char;
  alarmTime: TDateTime;
  roomNumber: Cardinal;
begin
  try
    
    if slMsg.Count>0 then
    begin
      tmp:=slMsg[0];
      Delete(tmp,1,1);
      senderId:=Copy(tmp,1,10);
      Delete(tmp,1,10);
      messageId:=StrToInt(DelAllExNum(Copy(tmp,1,10)));
      slMsg.Delete(0);
      GetDBData(messageId, status, roomNumber, alarmTime);
      if status=_statusGost then  lblSetBy.Caption:= 'Gost'
       else if status=_statusRecepcija then  lblSetBy.Caption:= 'Recepcija';
      lblRoom.Caption:= IntToStr(roomNumber);
      lblTime.Caption:= FormatDateTime ('HH:mm  DD.MM.YYYY', Now());
      lblAlarmTime.Caption:= FormatDateTime ('HH:mm  DD.MM.YYYY', alarmTime);
    end;
  except

  end;
end;

procedure TfrmMessaging.btnNOKClick(Sender: TObject);
begin
  try
    UpdateDbData(messageId, _statusNOK);
    Self.Close;
  except
  end;
end;

procedure TfrmMessaging.sserver1ClientRead(Sender: TObject;
  Socket: TCustomWinSocket);
begin
  try
    if not readingSocket then ReadSocket;
  except
  end;
end;

procedure TfrmMessaging.ReadSocket;
var
  i, len: integer;
  ch: char;
  buff: String;
begin
  try
    readingSocket:= true;
    buff:= sServer1.Socket.Connections[0].ReceiveText;
    len := Length(buff);
    for i:=1 to len do
    begin
      ch:= buff[i];
      if ch= STX then
      begin
        collect:= true;
      end;
      if ch= ETX then
      begin
        collect:= false;
        slMsg.Add(buff);
        if sound then
        try
        sndPlaySound('sound\notify.wav',
        SND_NODEFAULT Or SND_ASYNC);
        except
        end;
        buff:='';
      end;
      if collect then
      begin
        buff:= buff + ch;
      end;
    end;
    readingSocket:= false;
  except

  end;
end;

procedure TfrmMessaging.sserver1ClientConnect(Sender: TObject;
  Socket: TCustomWinSocket);
begin
  try
    if sServer1.Socket.ActiveConnections > 1 then Socket.Close;
  except
  end;
end;

procedure TfrmMessaging.sserver1ClientError(Sender: TObject;
  Socket: TCustomWinSocket; ErrorEvent: TErrorEvent;
  var ErrorCode: Integer);
begin
  ErrorCode:= 0;
  tmrRestart.Enabled:= true;
end;

procedure TfrmMessaging.tmrRestartTimer(Sender: TObject);
begin
  try
    sServer1.Active:= false;

    buff:='';
    counter:=0;
    collect:= false;
    ringin:= false;
    alarm:= true;
    sserver1.Port:= Port;
    sserver1.Active:= True;
  except
  end;
end;



function TfrmMessaging.GetDBData(const messageId: Cardinal; var status: char; var roomNumber: Cardinal; var alarmTime: TDateTime): Boolean;
begin
  result:= false;
  try
    //**************
    //èitanje iz baze
    status:='R';
    roomNumber:=3001;
    alarmTime:= Now()-0.001;

    dmSQL.Query('select PROSTOR_ID, DATUM_URA, STATUS, PRENOS from BUJENJE where BUJENJE_AI = '+FloatToStr(messageId), 'dbRecepc');
    if not dmSQL.Prazno then begin
      roomNumber := dmSQL.SQL.FieldByName('PROSTOR_ID').AsInteger;
      alarmTime := dmSQL.SQL.FieldByName('DATUM_URA').AsDateTime;

      if dmSQL.SQL.FieldByName('PRENOS').AsString = 'D' then
        status:='R'
      else
        status:='G';
    end;

    //**************

    result:= true;
  except
  end;
end;

function TfrmMessaging.UpdateDBData(const messageId: Cardinal; const status: char): Boolean;
begin
  result:= false;
  try
    //***************
    //pisanje v bazo
    if status = _statusOK then
      dmSQL.Exec('update BUJENJE set STATUS = ''R'' where BUJENJE_AI = '+FloatToStr(messageId), 'dbRecepc');

    //**************

    result:= true;
  except
  end;
end;
end.
