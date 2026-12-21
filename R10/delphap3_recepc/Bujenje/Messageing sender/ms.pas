unit ms;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  OoMisc, FDPort, FDWnPort, AppGlob, ExtCtrls, ScktComp;

type
  TfrmMSender = class(TForm)
    tmrMsgCheck: TTimer;
    sClient: TClientSocket;
    tmrConnected: TTimer;
    procedure Init;
    procedure tmrMsgCheckTimer(Sender: TObject);
    procedure sClientConnect(Sender: TObject; Socket: TCustomWinSocket);
    procedure sClientDisconnect(Sender: TObject; Socket: TCustomWinSocket);
    procedure sClientConnecting(Sender: TObject; Socket: TCustomWinSocket);
    procedure sClientError(Sender: TObject; Socket: TCustomWinSocket;
      ErrorEvent: TErrorEvent; var ErrorCode: Integer);
    procedure tmrConnectedTimer(Sender: TObject);


  private
    { Private declarations }
    procedure Connect;
    procedure Disconnect;
    procedure WriteLog(const data: String; const level: Integer);
    procedure CreateLog;



  public
    { Public declarations }
    SenderID: integer;
    Address: String;
    Port: Integer;
    LogLevel: Integer;
    MsgCheckInterval: Integer;
    MaxIdleConnectionTime: Integer;
    function AddMessage(const messageID: String): Boolean;





  end;

var
  frmMSender: TfrmMSender;

implementation




{$R *.DFM}

var

  connecting, connected: Boolean;
  messageID: Cardinal;
  messageBuffer: TStringList;
  connectionFailures: Integer;

  logFile: TextFile;

const
  STX= #$02;
  ETX= #$03;

  _debug = 3;
  _data = 2;
  _program = 1;
  _noLog = 0;

  _ver='Message sender v 1.0.0';

//********************** Log file ************************************************
procedure TfrmMSender.CreateLog;
begin
  try
    
    AssignFile(logFile, 'msgServer.txt');
    if FileExists('msgServer.txt') then  Append(logFile)
    else ReWrite(logFile);
    WriteLog('START  ' + _ver, _program);
    WriteLog('  Port: ' + IntToStr(Port), _program);
    WriteLog('  IP Address: ' + Address, _program);
    WriteLog('  Log level: ' + IntToStr(LogLevel), _program);
    WriteLog('  Message check interval: ' + IntToStr(MsgCheckInterval) +' ms', _program);
    WriteLog('  Max idle connection time: ' + IntToStr(MaxIdleConnectionTime) +' ms', _program);

  except
    on E: Exception do WriteLog('CreateLog error: ' + E.Message, _program);
  end;
end;

procedure TfrmMSender.WriteLog(const data: String; const level: Integer);
begin
    if level<=LogLevel then
    begin
      if FileExists('msgServer.txt') then  Append(logFile)
      else ReWrite(logFile);
      WriteLn(logFile,FormatDateTime('dd.mm.yyyy  hh:nn:ss', Now) + ' - ' + data);
      Flush(logFile);
      CloseFile(logFile);
    end;
end;


//********************************************************************************
procedure TfrmMSender.Connect;
begin
  try
    WriteLog('Try to connect to server:', _debug);
    if (not connecting) and (not connected) then
    begin

      sClient.Active:= false;
      sClient.Address:= Address;
      sClient.Port:= Port;
      sClient.Active:= true;
    end else WriteLog('Already connecting or connected.', _debug);
  except
    on E: Exception do WriteLog('Exception in Connect: ' + E.Message, _program);
  end;
end;

procedure TfrmMSender.Disconnect;
begin
  try
    WriteLog('Disconnecting...', _debug);
    sClient.Active:= false;
    connecting:= false;
    tmrConnected.Enabled:= false;
    WriteLog('Disconnected...', _debug);
  except
    on E: Exception do WriteLog('Exception in Disconnect: ' + E.Message, _program);
  end;
end;



procedure TfrmMSender.Init;
begin
  try
    messageBuffer:=TStringList.Create;
    CreateLog;
    tmrMsgCheck.Interval:= MsgCheckInterval;
    tmrConnected.Interval:= MaxIdleConnectionTime;
    connectionFailures:=0;
    tmrMsgCheck.Enabled:= true;

  except
    on E: Exception do WriteLog('Exception in FormCreate: ' + E.Message, _program);
  end;

end;

function TfrmMSender.AddMessage(const messageID: String): Boolean;
begin
//<STX>	senderID	msgID	msgType	text	<ETX>
//  1     10             10	  2	 1
  try
    WriteLog('Add mesage to buffer: ' + (PFD(IntToStr(senderID),10) + PFD(messageID,10)), _debug);
    messageBuffer.Add(PFD(IntToStr(senderID),10) + PFD(messageID,10));
  except
    on E: Exception do WriteLog('Exception in AddMessage: ' + E.Message, _program);
  end;
end;

procedure TfrmMSender.tmrMsgCheckTimer(Sender: TObject);
begin
  try
    WriteLog('Cheking for messages to send...', _debug);
    if messageBuffer.Count > 0 then
    begin
      WriteLog('  Found.', _debug);
      if connected then
      begin
        try
          WriteLog('  Sending.', _debug);
          sClient.Socket.SendText(STX+messageBuffer[0]+ETX);
          messageBuffer.Delete(0);
          tmrConnected.Interval:= MaxIdleConnectionTime;
        except
          on E: Exception do WriteLog('Exception in tmrMsgCheckTimer - Sending: ' + E.Message, _program);
        end;
      end
      else if not connecting then Connect;
    end else WriteLog('  No pending messages.', _debug);
  except
    on E: Exception do WriteLog('Exception in tmrMsgCheckTimer: ' + E.Message, _program);
  end;
end;

procedure TfrmMSender.sClientConnect(Sender: TObject;
  Socket: TCustomWinSocket);
begin
  WriteLog('Connected.', _debug);
  connected:= true;
  connecting:= false;
  tmrConnected.Interval:= MaxIdleConnectionTime;
  connectionFailures:=0;
  tmrConnected.Enabled:= true;
  tmrMsgCheck.Interval:=600;
end;

procedure TfrmMSender.sClientDisconnect(Sender: TObject;
  Socket: TCustomWinSocket);
begin
  WriteLog('Disconected.', _debug);
  connected:= false;
  connecting:= false;
  tmrMsgCheck.Interval:=MsgCheckInterval;
  tmrConnected.Enabled:= false;
end;

procedure TfrmMSender.sClientConnecting(Sender: TObject;
  Socket: TCustomWinSocket);
begin
  connecting:= true;
  WriteLog('  Connecting...', _debug);
end;

procedure TfrmMSender.sClientError(Sender: TObject;
  Socket: TCustomWinSocket; ErrorEvent: TErrorEvent;
  var ErrorCode: Integer);
begin
  connecting:= false;
  connected:= false;
  sClient.Active:= false;
  if (ErrorCode=10061) then
  begin
    Inc(connectionFailures);
    WriteLog('Failed to connect.', _debug);
    if connectionFailures>5 then
    begin
      WriteLog('  Failed to send message.', _program);
      connectionFailures:=0;
      messageBuffer.Delete(0);
    end;

  end
  else  WriteLog('Socket Error: ' + IntToStr(ErrorCode), _debug);
  ErrorCode:=0;
end;

procedure TfrmMSender.tmrConnectedTimer(Sender: TObject);
begin

  sClient.Active:= False;
  WriteLog('Line idle period over.', _debug);
  tmrConnected.Enabled:= False;
end;

end.
