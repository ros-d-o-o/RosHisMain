// TCP/IP Client (AHL)
// v 1.0.0 beta
// 31.1.2007
// Janko Horvat
// Copyright ROS d.o.o.

// v 1.0.0 beta - First release


unit ahlServer;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  OoMisc, FDPort, FDWnPort, ExtCtrls, ScktComp, DataPyTVToRec, stdctrls;

type
  TahlServer = class(TDataModule)
    tmrError: TTimer;
    tmrWaitAck: TTimer;
    tmrReconnect: TTimer;
    cSocket: TClientSocket;
    tmrIdle: TTimer;
    procedure tmrErrorTimer(Sender: TObject);
    procedure CreateLog;
    procedure ahlServerCreate(Sender: TObject);
    procedure ahlServerDestroy(Sender: TObject);
    procedure tmrWaitAckTimer(Sender: TObject);
    procedure tmrReconnectTimer(Sender: TObject);
    procedure cSocketRead(Sender: TObject; Socket: TCustomWinSocket);
    procedure cSocketError(Sender: TObject; Socket: TCustomWinSocket;
      ErrorEvent: TErrorEvent; var ErrorCode: Integer);
    procedure cSocketConnect(Sender: TObject; Socket: TCustomWinSocket);
    procedure cSocketDisconnect(Sender: TObject; Socket: TCustomWinSocket);
    procedure tmrIdleTimer(Sender: TObject);
   

  private
    { Private declarations }

     procedure ProcessRec(const rec: String);
     procedure readSocket;
     procedure WriteLog(const data: String; const level: Integer);
     function CheckCRC(const data: String): Boolean;
     function CRCCharToString(ch: Char): String;
     function CRCStringToChar(const crc: String): Char;
     function CalculateCRC(const rec: String): String;
     procedure ResetIdleTimer;


  public
    { Public declarations }
    Client: String;
    Connected: Boolean;
    Name: String;
    Ref : TEdit;
    LogLevel: Integer;
    Baza: Bool;
    Resync: Bool;
    Valuta: Integer;
    StoritevId: Integer;
    racunaj : Boolean;
    AckTimeOut: Integer;
    ReSend: Integer;
    ServerIP: String;
    ServerPort: String;
    ReconnectInterval: Integer;
    IdleInterval: Integer;



    procedure Connect;

    function SendSimple(const recType: String): Bool;
    function SendCheckIn(const soba, multiOccupation, ime, jezik, vip, geslo, dod, akontacija, sporocilo, neMoti: String; casBujenja: TDateTime): Bool;
    function SendCheckOut(const soba: String): Bool;
    function SendRaw(const rec: String):bool;
    function SendSL(const sl: TStringList): Bool;








  end;

var
  readingSocket: Bool;
  data: string;
  getRec: Bool;
  error: Bool;
  logFile: TextFile;
  getLrc: Boolean;
  waitAck: Boolean;
  lastSendRec: String;
  reSendCount: Integer;
  connecting: Boolean;


const
                 {link control bytes}
  STX = #02;
  ETX = #03;
  ACK = #06;
  NAK = #15;
  ENQ = #05;

  FS = '|';

  _debug = 3;
  _data = 2;
  _program = 1;
  _noLog = 0;
  ver = 'AHL Client v1.0.0 b 31.1.2007';



implementation

  uses AppGlob;
{$R *.DFM}

procedure TahlServer.ResetIdleTimer;
begin
  tmrIdle.Enabled:= False;
  tmrIdle.Interval:= IdleInterval;
  tmrIdle.Enabled:= True;
end;

function TahlServer.CalculateCRC(const rec: String): String;
var
  i,n : integer;
  tempCRC : Char;
begin
  tempCRC := #0;
  n := Length(rec);
  for i := 1 to n do
   tempCRC := Chr(Ord(tempCRC) xor Ord(rec[i]));
  Result:= CRCCharToString(tempCRC);
end;

function TahlServer.CRCCharToString(ch: Char): String;
begin
  CRCCharToString:= IntToHex(Ord(ch),2);
end;

function TahlServer.CRCStringToChar(const crc: String): Char;
var
  a,b: Integer;
begin
  case crc[1] of
    '1': a:=1;
    '2': a:=2;
    '3': a:=3;
    '4': a:=4;
    '5': a:=5;
    '6': a:=6;
    '7': a:=7;
    '8': a:=8;
    '9': a:=9;
    '0': a:=0;
    'A': a:=10;
    'B': a:=11;
    'C': a:=12;
    'D': a:=13;
    'E': a:=14;
    'F': a:=15;
  end;

  case crc[2] of
    '1': b:=1;
    '2': b:=2;
    '3': b:=3;
    '4': b:=4;
    '5': b:=5;
    '6': b:=6;
    '7': b:=7;
    '8': b:=8;
    '9': b:=9;
    '0': b:=0;
    'A': b:=10;
    'B': b:=11;
    'C': b:=12;
    'D': b:=13;
    'E': b:=14;
    'F': b:=15;
  end;
  Result:= Chr((a*16)+b);
end;

function TahlServer.CheckCRC (const data: String): Boolean; //Preveri ali se CRC ujema
var
  i,n : integer;
  tempCRC : Char;
begin
  tempCRC := #0;
  n := Length(data) - 2;
  for i := 1 to n do
   tempCRC := Chr(Ord(tempCRC) xor Ord(Data[i]));
  Result:= tempCRC=CRCStringToChar(Copy(data,n+1,2));
end;

procedure TahlServer.WriteLog(const data: String; const level: Integer);
begin
    if level<=LogLevel then
    begin
      WriteLn(logFile,FormatDateTime('dd.mm.yyyy  hh:nn:ss', Now) + ' - ' + data);
      Flush(logFile);
    end;
end;

procedure TahlServer.ahlServerCreate(Sender: TObject);
begin
  try
    connected:= False;
    cSocket.Create(self);
  except

  end;
end;


procedure TahlServer.CreateLog;
begin
  try

    ref.Text:= name;
    AssignFile(logFile, Name + '.txt');
    if FileExists(Name + '.txt') then  Append(logFile)   
    else ReWrite(logFile);
    WriteLog('|------------------------------------------------------------------|', _program);
    WriteLog('Startup: ' + ver, _program);
    WriteLog('AHL Create Log', _debug);
  except
    on E: Exception do WriteLog('CreateLog error: ' + E.Message, _program);
  end;
end;

procedure TahlServer.Connect;
begin
  try
    WriteLog('Connect to: ' + ServerIp+ ':' + serverPort , _program);
    cSocket.Address:= ServerIP;
    cSocket.Port:= StrToInt(ServerPort);
    cSocket.Active:= True;
    ref.Hint := 'Connecting to: ' + ServerIp+ ':' + serverPort ;
    ref.Color:= clGreen;
    tmrReconnect.Interval:= ReconnectInterval;
    tmrReconnect.Enabled:= false;
    connecting:= true;
  except
    on E: Exception do WriteLog('Connect error: ' + E.Message, _program);
  end;
end;

procedure TahlServer.ProcessRec(const rec: String);
var
  i, j: Integer;
  soba, koda, data: Integer;
  code, dataStr: String;
  telefon, strosek: LongInt;
  klicStevilka, datumZapisa: String;
  datumKlica, uraKlica, traja: TDateTime;
begin
  try
    if CheckCRC(rec) then
    begin
      cSocket.Socket.SendText(ACK);
      WriteLog('PMS --> ACK', _data);
      case rec[1] of
        'R': //Reply
        begin
          soba:= StrToInt(Trim(Copy(rec,2,5)));
          code:= Copy(rec,11,2);
          WriteLog('Reply: ' + code + ' za: ' + IntToStr(soba),_data);

        end;
        'C': //Room status
        begin
          soba:= StrToInt(Trim(Copy(rec,2,5)));
          code:= Copy(rec,7,2);
          WriteLog('Room status: ' + code + ' za: ' + IntToStr(soba),_data);
          dmPyTVToRec.SprostiSobo(soba, StrToInt(code));
         end;
        'J': //Call Charge
        begin
          soba:= StrToInt(Trim(Copy(rec,2,5)));
          datumKlica:= DekodirajDatumDMY(Trim(Copy(rec, 17, 6)));
          uraKlica:= DekodirajUro(Trim(Copy(rec, 23, 4)) + '00');
          traja:=  StrToInt(Trim(Copy(rec, 27, 5))) / 86400;
          strosek:= StrToInt(delAllExNum(Trim(Copy(rec, 32, 8))));
          klicStevilka:= Trim(Copy(rec, 45, 20));
          WriteLog('Charge: ' + Trim(Copy(rec, 32, 8)) + ' za: ' + IntToStr(soba) + 'Datum klica: '
           + FormatDateTime('dd.mm.yyyy', datumKlica) + 'Konec: ' + FormatDateTime('dd.mm.yyyy', datumKlica+traja)
           + ' Traja: ' + FormatDateTime('nn:ss', traja) + 'Znesek: ' + FloatToStr(strosek/100),_data);

          if racunaj then
           if dmPyTVToRec.VpisiPTTImpulze(soba, 0, klicStevilka, datumKlica, datumKlica+traja, Now(),traja, strosek/100) then
           WriteLog('OK',_data) else WriteLog('Error',_data);
        end;
        'D': //Data Transfer
        begin

        end;
        'P': //Data Transfer
        begin
          soba:= StrToInt(Trim(Copy(rec,2,5)));
          koda:= StrToInt(Trim(Copy(rec,7,5)));
          dataStr:= delAllExNum(Copy(rec,12,20));
          WriteLog('Data transfer: ' + IntToStr(koda) + ' ' + dataStr + ' za: ' + IntToStr(soba),_data);
          if (koda=7) then
          begin
            WriteLog('MiniBar record:',_data);
            if dataStr='' then data:=999 else data:=StrToInt(dataStr);
            dmPyTVToRec.VpisiMiniBarToRec(0,soba,data,1)
          end;

        end
        else
        begin
          WriteLog(rec, _data);
        end;
      end;
    end
    else begin
      if rec[1] = '$' then
      begin
        cSocket.Socket.SendText(ACK);
        WriteLog('Received: ' + rec , _program);
        WriteLog('PMS <-- <ACK>', _data);
      end else
      begin
        cSocket.Socket.SendText(NAK);
        WriteLog('CRC Failed: ' + rec , _program);
        WriteLog('PMS <-- <NAK>', _data);
      end;
    end;

  except
    on E: Exception do WriteLog('ProcessRec error: ' + E.Message, _program);

  end;
end;


function TahlServer.SendRaw(const rec: String): Bool;
begin
  try
    ResetIdleTimer;
    WriteLog('SendRaw', _debug);
    WriteLog('PMS --> ' + rec+CalculateCRC(rec), _data);
    Result:= false;
    cSocket.Socket.SendText(STX+rec+CalculateCRC(rec)+ETX);
    Result:= true;
    waitAck:= true;
    tmrWaitAck.Enabled:= true;
    lastSendRec:= rec;
  except
    on E: Exception do
    begin
      WriteLog('SendRaw: ' + E.Message, _program);
      Result:= false;
    end;
  end;
end;

function TahlServer.SendSL(const sl: TStringList): Bool;  //v1.0.1
var
  i, j: Integer;
begin
  try
    if sl.Count>0 then
    begin
      WriteLog('SendSL', _debug);
      Result:= false;
      for i:= 0 to (sl.Count-1) do
      begin
        j:=0;
        {while ((sSocket.OutBuffFree<(Length(sl[i])+5))and (j<800)) do   //wait for outbuff to be free
        begin
          Sleep(100);
          Inc(j);
        end;}
        SendRaw(sl[i]);
        WriteLog('PMS --> ' + sl[i], _data);

      end;
    end;
    Result:= true;
  except

    on E: Exception do
    begin
      WriteLog('SendSL error: ' + E.Message, _program);
      Result:= false;
    end;
  end;
end;

function TahlServer.SendSimple(const recType: String): Bool;
var rec: String;
begin
  try
    WriteLog('SendSimple', _debug);
    Sleep(10);
    Result:= false;
   // if lcLrc then rec:= STX + recType + FS + 'DA' + FormatDateTime('yymmdd',Now) + FS + 'TI' + FormatDateTime('hhnnss',Now) + FS + ETX
   // else rec:= recType + FS + 'DA' + FormatDateTime('yymmdd',Now) + FS + 'TI' + FormatDateTime('hhnnss',Now) + FS;

   // if not lcLrc then
    begin
      cSocket.Socket.SendText(rec);
      WriteLog('PMS --> ' + rec, _data);
    end;
    //else
    begin
      cSocket.Socket.SendText(rec+CalculateCRC(rec));
      WriteLog('PMS --> ' + rec+CalculateCRC(rec), _data);

    end;
    Result:= true;
  except
    on E: Exception do
    begin
      WriteLog('SendSimple error: ' + E.Message, _program);
      Result:= false;
    end;
  end;
end;

function TahlServer.SendCheckIn(const soba, multiOccupation, ime, jezik, vip, geslo, dod, akontacija, sporocilo, neMoti: String; casBujenja: TDateTime): Bool;
var rec: String;
begin
  try
    WriteLog('SendCheckIn', _debug);
    Result:= false;
    rec:= 'A'
     + LeftPadChr(soba, 5, ' ')
     + LeftPadChr(multiOccupation, 1, ' ')
     + PFDChr(ime, 20, ' ')
     + PFDChr(jezik, 1, ' ')
     + PFDChr(vip, 1, ' ')
     + '   ' //gorup
     + LeftPadChr(geslo, 4, '9')
     + LeftPadChr(dod, 2, ' ')
     + LeftPadChr(akontacija, 9, ' ')
     + PFDChr(sporocilo, 1, ' ')
     + FormatDateTime('HHMM', casBujenja)
     + PFDChr(neMoti, 1, '0');
    WriteLog('PMS --> ' + rec+CalculateCRC(rec), _data);
    Result:= SendRaw(rec);
  except
    on E: Exception do
    begin
      WriteLog('SendCheckIn error: ' + E.Message, _program);
      Result:= false;
    end;
  end;
end;

function TahlServer.SendCheckOut(const soba: String): Bool;
var rec: String;
begin
  try
    WriteLog('SendCheckOut', _debug);
    Result:= false;
    rec:='D'
     + LeftPadChr(soba, 5, ' ');
    WriteLog('PMS --> ' + rec+CalculateCRC(rec), _data);

    Result:= SendRaw(rec);
  except
    on E: Exception do
    begin
      WriteLog('SendCheckOut error: ' + E.Message, _program);
      Result:= false;
    end;
  end;

end;


procedure TahlServer.readSocket;
var
  i, len: integer;
  ch: char;
  buff: String;
begin
  try
    ResetIdleTimer;
    readingSocket:= true;
    buff:= cSocket.Socket.ReceiveText;
    len := Length(buff);
    for i:=1 to len do
    begin
      ch:= buff[i];
      case ch of


        STX:
         begin
           if data>'' then WriteLog('Before <STX>: ' + data, _debug);
           data:='';
           //getRec:= true;
         end;

        ETX:
         begin
           ProcessRec(data);
           data:= '';
           //getRec:= false;
         end;

        ACK:
         begin
           //getRec:= false;
           WriteLog('PMS <-- <ACK>', _data);
           tmrWaitAck.Enabled:= false;
           waitAck:= false;
           reSendCount:= 0;
         end;

        NAK:
         begin
           //getRec:= false;
           WriteLog('PMS <-- <NAK>', _data);
           tmrWaitAck.Enabled:= false;
           SendRaw(lastSendRec);
         end;

        ENQ:
         begin
           //getRec:= false;
           WriteLog('PMS <-- <ENQ>', _data);

         end;

        else
         begin
           data:= data + ch;
         end;

      end;

    end;
    readingSocket:= false;
  except
    on E: Exception do
    begin
      WriteLog('ReadSocket error: ' + E.Message, _program);
    end;
  end;
end;

procedure TahlServer.tmrErrorTimer(Sender: TObject);
begin
  if error then
  begin
    error:= False;
    cSocket.Active:= False;
    connected:= False;
    tmrReconnect.Interval:= ReconnectInterval;
    tmrReconnect.Enabled:= true;
  end;

  if not baza and connected then
  begin
    WriteLog('Database not reachable.', _program);
    Connected:= False;
    cSocket.Active:= False;
    ref.Color:= clYellow;
    ref.Hint:= 'Database not reachable.';

  end;

  if baza and not connected and not tmrReconnect.Enabled and not connecting then
  begin
    Connect;
  end;
end;


procedure TahlServer.ahlServerDestroy(Sender: TObject);
begin

  Sleep(200);
  cSocket.Active:= False;
  WriteLog('Shut Down.', _program);
  CloseFile(logFile);
end;



procedure TahlServer.tmrWaitAckTimer(Sender: TObject);
begin
  if waitAck and (lastSendRec>'') then
   if reSendCount<ReSend then
   begin
     Inc(reSendCount);
     WriteLog('ReSend ' + IntToStr(reSendCount) + ' : ' + lastSendRec, _data);
     SendRaw(lastSendRec);

   end else
   begin
     tmrWaitAck.Enabled:= false;
     waitAck:= false;
     WriteLog('Record dropped ' + lastSendRec, _data);
     lastSendRec:='';
     reSendCount:=0;
   end;
end;


procedure TahlServer.tmrReconnectTimer(Sender: TObject);
begin
  tmrReconnect.Enabled:= False;
  if not connected then Connect;

end;

procedure TahlServer.cSocketRead(Sender: TObject;
  Socket: TCustomWinSocket);
begin
  if not readingSocket then readSocket;
end;

procedure TahlServer.cSocketError(Sender: TObject;
  Socket: TCustomWinSocket; ErrorEvent: TErrorEvent;
  var ErrorCode: Integer);
begin

  try

    case ErrorCode of
      10061:
      begin
        ref.Hint := client + ' Could not connect.';
        WriteLog('Connection failed.', _program);
        ref.Color:= clYellow;
      end
      else begin
        WriteLog('WsError errCode: ' + IntToStr(ErrorCode), _program);
        ref.Hint := client + ' Error ' + IntToStr(ErrorCode);
        ref.Color:= clRed;


      end;

    end;
    connected:= false;
      error:= true;
  except
    on E: Exception do
    begin
      WriteLog('WsError error: ' + E.Message, _program);
    end;
  end;

end;

procedure TahlServer.cSocketConnect(Sender: TObject;
  Socket: TCustomWinSocket);
begin
  WriteLog('Connected.', _debug);
  ref.Hint := client + ' Connected';
  ref.Color:= clLime;
  connected:= true;
  connecting:= false;

  cSocket.Socket.SendText(STX + '@FFFF' + ETX);

end;

procedure TahlServer.cSocketDisconnect(Sender: TObject;
  Socket: TCustomWinSocket);
begin
  try
    WriteLog('WsDisconnect', _program);
    ref.Hint := client + ' Disconected';
    ref.Color:= clYellow;
    connected:= False;

  except
    on E: Exception do
    begin
      WriteLog('WsDisconnect error: ' + E.Message, _program);
    end;
  end;
end;

procedure TahlServer.tmrIdleTimer(Sender: TObject);
begin
  if connected and baza then
  begin
    cSocket.Socket.SendText(#$02+'$FFFF'+#$03);
    WriteLog('PMS Send Idle string : $FFFF', _data);
  end;
end;

end.
