// TCP/IP Server (Fidelio protocol)
// v 1.0.2 beta
// 26.2.2006
// Janko Horvat
// Copyright ROS d.o.o.

// v 1.0.0 -
// v 1.0.1 - SendSL
// v 1.0.2 - CheckOut bug fix
// v 1.0.3 - AsyncPro 4.06 TCP/IP component
//         - Loging
//         - Reconnet after client crash

unit fidelioServerInterface;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  OoMisc, FDPort, FDWnPort, ExtCtrls, frmMain, ScktComp, DataPyTVToRec, stdctrls;

type
  TFidelioServer = class(TDataModule)
    tmrError: TTimer;
    sSocket: TServerSocket;
    tmrLinkAlive: TTimer;

    procedure FidelioServerCreate(Sender: TObject);



  
    procedure tmrErrorTimer(Sender: TObject);
    procedure FidelioServerDestroy(Sender: TObject);
    procedure CreateLog;
    procedure sSocketClientRead(Sender: TObject; Socket: TCustomWinSocket);

    procedure sSocketClientDisconnect(Sender: TObject;
      Socket: TCustomWinSocket);
    procedure sSocketClientError(Sender: TObject; Socket: TCustomWinSocket;
      ErrorEvent: TErrorEvent; var ErrorCode: Integer);
    procedure sSocketAccept(Sender: TObject; Socket: TCustomWinSocket);
    procedure sSocketListen(Sender: TObject; Socket: TCustomWinSocket);
    procedure tmrLinkAliveTimer(Sender: TObject);
      

  private
    { Private declarations }

     procedure ProcessRec(const rec: String);
     procedure readSocket;
     procedure WriteLog(const data: String; const level: Integer);

  public
    { Public declarations }
    LinkAlive: Boolean;
    Client: String;
    Name: String;
    Ref : TEdit;
    Port: Integer;
    LogLevel: Integer;
    Baza: Boolean;
    Resync: Boolean;
    Valuta: Integer;
    StoritevId: Integer;
    Racunaj : Boolean;
    linkAliveSendInterval: Cardinal;

    procedure OpenPort;

    function SendSimple(const recType: String): Bool;
    function SendCheckIn(const soba, stGosta, titula, ime, priimek, jezik, tvRights, videoRights, shareFlag: String; const datum, cas: TDateTime): Bool;
    function SendCheckOut(const soba, stGosta, shareFlag: String; const datum, cas: TDateTime): Bool;
    function SendBillItem(const soba, stGosta, naziv, znesek : String; const datum, cas: TDateTime): Bool;
    function SendBillBalance(const soba, stGosta, znesek : String; const datum, cas: TDateTime): Bool;
    function SendMessage(const soba, stGosta, index, sporocilo : String; const datum, cas: TDateTime): Bool;
    function SendRaw(const rec: String):bool;
    function SendChargeAnswer(const soba, odgovor : String): Bool;

    function SendSL(const sl: TStringList): Bool;

    function EndLink: Boolean;
    function StartLink: Boolean;



  end;

var
  FidelioServer: TFidelioServer;
  readingSocket: Bool;
  data: string;
  getRec: Bool;
  linkWasAlive: Bool;
  error: Bool;
  logFile: TextFile;
  reconnect: Bool;
  connected: Bool;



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



implementation

{$R *.DFM}

procedure TFidelioServer.WriteLog(const data: String; const level: Integer);
begin
    if level<=LogLevel then
    begin
       WriteLn(logFile,FormatDateTime('dd.mm.yyyy  hh:nn:ss', Now) + ' - ' + data);
      Flush(logFile);
    end;
end;

procedure TFidelioServer.FidelioServerCreate(Sender: TObject);
begin
  try
    linkAlive:= false;
  except

  end;
end;

procedure TFidelioServer.CreateLog;
begin
  try

    ref.Text:= name;
    AssignFile(logFile, Name + '.txt');
    if FileExists(Name + '.txt') then  Append(logFile)   
    else ReWrite(logFile);
    WriteLog('FidelioServerCreate', _debug);
  except
    on E: Exception do WriteLog('CreateLog error: ' + E.Message, _program);
  end;
end;

procedure TFidelioServer.OpenPort;
begin
  try
    WriteLog('Open Socket: ' + IntToStr(port)  , _program);
    sSocket.Port:= Port;
    sSocket.Active:= True;
    ref.Hint := 'Listening on Port: ' + IntToStr(port);
    ref.Color:= clYellow;
  except
    on E: Exception do WriteLog('OpenPort error: ' + E.Message, _program);
  end;
end;

procedure TFidelioServer.ProcessRec(const rec: String);
var
  i, j, soba: Integer;
  znesek: double;
  sl: TStringList;
  tmp: String;
begin
  try
    WriteLog('ProcessRec', _debug);
    WriteLog('PMS <-- ' + rec, _data);
    if rec[1]+rec[2]= 'LS' then  //Link Start
    begin
    end else
    if rec[1]+rec[2]= 'LA' then  //Link Alive
    begin 
      if baza then
      begin
        linkAlive:= SendSimple('LA');
        ref.Color:= clLime;
        ref.Hint := client + '  Link alive.' ;
      end else
      begin
        linkWasAlive:= linkAlive;
        linkAlive:= false;
        ref.Color:= clGreen;
        ref.Hint := client + ' Link Not Alive.  Database not reachable.' ;
        WriteLog('Link Not Alive.  Database not reachable.', _program);
      end;

    end else
    if rec[1]+rec[2]= 'LD' then  //Link Description
    begin
      WriteLog('Link Description: ' + rec, _program)

    end else
    if rec[1]+rec[2]= 'LR' then //Link Record
    begin
      WriteLog('Link Record: ' + rec, _program)
    end else
    if rec[1]+rec[2]= 'LE' then //Link End
    begin
      WriteLog('Link End.', _program);
      linkAlive:= false;
    end else
    if rec[1]+rec[2]= 'DR' then  //DataBase Resync
    begin
      WriteLog('Database resync.', _program);
      if not linkAlive then
      begin
        linkAlive:= true;
        ref.Color:= clLime;
        ref.Hint := client + '  Link alive.' ;
      end;
      SendSimple('DS');
      if resync and baza then SendSL(dmPyTVToRec.RefreshPyTVFidelio(STX, ETX, FS,'eona'));
      SendSimple('DE');

    end else
    if rec[1]+rec[2]= 'DS' then  //DataBase Resync Start
    begin

    end else
    if rec[1]+rec[2]= 'DE' then  //DataBase Resync End
    begin


    end else
    if rec[1]+rec[2]= 'XR' then  //Bill Request
    begin
      i:= 0;
      j:= 0;
      while not((rec[i]='R') and (rec[i+1]='N')) do inc(i);
      while (rec[i+j] <> FS) do inc(j);
      soba:= StrToInt(Copy(rec,i+2,j-2));
      SendSL(dmPyTVToRec.RoomBillFidelio(soba, STX, ETX, FS));

    end else
    if rec[1]+rec[2]= 'XC' then  //Remote CheckOut Request
    begin

    end else
    if rec[1]+rec[2]= 'PS' then  //Charge position
    begin
      i:= 0;
      j:= 0;
      while not((rec[i]='R') and (rec[i+1]='N')) do inc(i);
      while (rec[i+j] <> FS) do inc(j);
      soba:= StrToInt(Copy(rec,i+2,j-2));
      i:= 0;
      j:= 0;
      while not((rec[i]='T') and (rec[i+1]='A')) do inc(i);
      while (rec[i+j] <> FS) do inc(j);
      znesek:= StrToFloat(Copy(rec,i+2,j-2))/100;

      if racunaj then
      begin
        if dmPyTVToRec.VpisiPyTVToRec(soba,znesek, valuta, storitevId, Now()) then
        begin
          SendChargeAnswer(IntToStr(soba), 'OK')
        end else
        begin
          WriteLog('Napaka pri vpisu pozicije raèuna.', _program);
          WriteLog(rec + ' soba:' + IntToStr(soba) + ' znesek:' + FloatToStr(znesek), _noLog);
          SendChargeAnswer(IntToStr(soba), 'NG');


        end;
      end else
      begin
        WriteLog('Racunanje izklopljeno.', _program);
        WriteLog(rec + ' soba:' + IntToStr(soba) + ' znesek:' + FloatToStr(znesek), _noLog);
        SendChargeAnswer(IntToStr(soba), 'UR');

      end;
    end else
    if rec[1]+rec[2]= 'RE' then  //Room Equipement
    begin

    end;

  except
    on E: Exception do WriteLog('ProcessRec error: ' + E.Message, _program);

  end;
end;

function TFidelioServer.EndLink: Boolean;
begin
  WriteLog('EndLink', _program);
  linkWasAlive:= linkAlive;
  linkAlive:= false;
  result:= SendSimple('LE');
end;

function TFidelioServer.StartLink: Boolean;
begin
  WriteLog('StartLink', _program);
  if linkWasAlive then result:= SendSimple('LA')
  else result:= SendSimple('LS');
end;

function TFidelioServer.SendRaw(const rec: String): Bool;
begin
  try
    WriteLog('SendRaw', _debug);
    WriteLog('PMS --> ' + rec, _data);
    Result:= false;
    sSocket.Socket.Connections[0].SendText(rec);
    Result:= true;
  except
    on E: Exception do
    begin
      WriteLog('SendRaw: ' + E.Message, _program);
      Result:= false;
    end;
  end;
end;

function TFidelioServer.SendSL(const sl: TStringList): Bool;  //v1.0.1
var
  i: Integer;
begin
  try
    WriteLog('SendSL', _debug);
    Result:= false;
    if sl<>nil then for i:= 0 to (sl.Count-1) do
     begin
       sSocket.Socket.Connections[0].SendText(sl[i]);
       WriteLog('PMS --> ' + sl[i], _data);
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

function TFidelioServer.SendSimple(const recType: String): Bool;
var rec: String;
begin
  try
    WriteLog('SendSimple', _debug);
    Sleep(10);
    Result:= false;
    rec:= STX + recType + FS + 'DA' + FormatDateTime('yymmdd',Now) + FS + 'TI' + FormatDateTime('hhnnss',Now) + FS + ETX;
    sSocket.Socket.Connections[0].SendText(rec);
    WriteLog('PMS --> ' + rec, _data);
    Result:= true;
  except
    on E: Exception do
    begin
      WriteLog('SendSimple error: ' + E.Message, _program);
      Result:= false;
    end;
  end;
end;

function TFidelioServer.SendCheckIn(const soba, stGosta, titula, ime, priimek, jezik, tvRights, videoRights, shareFlag: String; const datum, cas: TDateTime): Bool;
var rec: String;
begin
  try
    WriteLog('SendCheckIn', _debug);
    Result:= false;
    rec:= STX
     + 'GI'
     + FS
     + 'DA'
     + FormatDateTime('yymmdd',datum) + FS + 'TI' + FormatDateTime('hhnnss',cas)
     + FS
     + 'RN'
     + soba
     + FS
     + 'G#'
     + stGosta
     + FS
     + 'GT'
     + titula
     + FS
     + 'GF'
     + ime
     + FS
     + 'GN'
     + priimek
     + FS
     + 'GL'
     + jezik
     + FS
     //+ 'SF'
     //+ FS
     + 'TV'
     + tvRights
     + FS
     + 'VR'
     + videoRights
     + FS
     + 'GS'
     + shareFlag
     + FS
     + ETX;
     sSocket.Socket.Connections[0].SendText(rec);
     WriteLog('PMS --> ' + rec, _data);
    Result:= true;
  except
    on E: Exception do
    begin
      WriteLog('SendCheckIn error: ' + E.Message, _program);
      Result:= false;
    end;
  end;
end;

function TFidelioServer.SendCheckOut(const soba, stGosta, shareFlag: String; const datum, cas: TDateTime): Bool;
var rec: String;
begin
  try
    WriteLog('SendCheckOut', _debug);
    Result:= false;
    rec:= STX
     + 'GO'
     + FS
     + 'DA'
     + FormatDateTime('yymmdd',datum) + FS + 'TI' + FormatDateTime('hhnnss',cas)
     + FS
     + 'RN'
     + soba
     + FS
     + 'G#'
     + stGosta
     + FS
     + 'GS'
     + shareFlag
     + FS
     + ETX;
    sSocket.Socket.Connections[0].SendText(rec);
    WriteLog('PMS --> ' + rec, _data);
    Result:= true;
  except
    on E: Exception do
    begin
      WriteLog('SendCheckOut error: ' + E.Message, _program);
      Result:= false;
    end;
  end;

end;

function TFidelioServer.SendBillItem(const soba, stGosta, naziv, znesek : String; const datum, cas: TDateTime): Bool;
var rec: String;
begin
  try
    WriteLog('SebdBillItem', _debug);
    Result:= false;
    rec:=  STX
     + 'XI'
     + FS
     + 'DA' + FormatDateTime('yymmdd',datum) + FS + 'TI' + FormatDateTime('hhnnss',cas)
     + FS
     + 'RN'
     + soba
     + FS
     + 'G#'
     + stGosta
     + FS
     + 'BD'
     + naziv
     + FS
     + 'BI'
     + znesek
     + FS
     + FS
     + ETX;
    sSocket.Socket.Connections[0].SendText(rec);
    WriteLog('PMS --> ' + rec, _data);
    Result:= true;
  except
    on E: Exception do
    begin
      WriteLog('SendBillItem error: ' + E.Message, _program);
      Result:= false;
    end;
  end;
end;

function TFidelioServer.SendBillBalance(const soba, stGosta, znesek : String; const datum, cas: TDateTime): Bool;
var rec: String;
begin
  try
    WriteLog('SebdBillBalance', _debug);
    Result:= false;
    rec:= STX
     + 'XB'
     + FS
     + 'DA' + FormatDateTime('yymmdd',datum) + FS + 'TI' + FormatDateTime('hhnnss',cas)
     + FS
     + 'RN'
     + soba
     + FS
     + 'G#'
     + stGosta
     + FS
     + 'BA'
     + znesek
     + FS
     + ETX;
    sSocket.Socket.Connections[0].SendText(rec);
    WriteLog('PMS --> ' + rec, _data);
    Result:= true;

  except
    on E: Exception do
    begin
      WriteLog('SendBillBalance error: ' + E.Message, _program);
      Result:= false;
    end;
  end;
end;

function TFidelioServer.SendMessage(const soba, stGosta, index, sporocilo : String; const datum, cas: TDateTime): Bool;
var rec: String;
begin
  try
    WriteLog('SebdMessage', _debug);
    Result:= false;
    rec:= STX
     + 'XL'
     + FS
     + 'DA' + FormatDateTime('yymmdd',datum) + FS + 'TI' + FormatDateTime('hhnnss',cas)
     + FS
     + 'RN'
     + soba
     + FS
     + 'G#'
     + stGosta
     + FS
     + 'MI'
     + index
     + FS
     + 'MT'
     + sporocilo
     + FS
     + ETX;
    sSocket.Socket.Connections[0].SendText(rec);
    WriteLog('PMS --> ' + rec, _data);
    Result:= true;
  except
    on E: Exception do
    begin
      WriteLog('SendMessage error: ' + E.Message, _program);
      Result:= false;
    end;
  end;
end;

function TFidelioServer.SendChargeAnswer(const soba, odgovor : String): Bool;
var rec: String;
begin
  try
    WriteLog('SendChargeAnswer' + rec, _debug);
    Result:= false;

    rec:=  STX
     + 'PA'
     + FS
     + 'DA' + FormatDateTime('yymmdd',now) + FS + 'TI' + FormatDateTime('hhnnss',now)
     + FS
     + 'RN'
     + soba
     + FS
     + 'AS'
     + odgovor
     + FS
     + ETX;
    sSocket.Socket.Connections[0].SendText(rec);
    WriteLog('PMS --> ' + rec, _data);
    Result:= true;

  except
    on E: Exception do
    begin
      WriteLog('SendChargeAnswer error: ' + E.Message, _program);
      Result:= false;
    end;
  end;
end;


procedure TFidelioServer.readSocket;
var
  i, len: integer;
  ch: char;
  buff: String;
begin
  try
    readingSocket:= true;
    buff:= sSocket.Socket.Connections[0].ReceiveText;
    len := Length(buff);
    for i:=1 to len do
    begin
      ch:= buff[i];
      case ch of

        STX:
         begin
           getRec:= true;
         end;

        ETX:
         begin
           if getRec then ProcessRec(data);
           data:= '';

           getRec:= false;
         end;

        ACK:
         begin
           getRec:= false;
         end;

        NAK:
         begin
           getRec:= false;

         end;

        ENQ:
         begin
           getRec:= false;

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


procedure TFidelioServer.tmrErrorTimer(Sender: TObject);
begin
  if error then
  begin
    error:= False;
    sSocket.Active:= False;
    OpenPort;
  end;
  if not baza and linkAlive then
  begin
    WriteLog('Database not reachable.', _program);
    EndLink;
    reconnect:= true;
    ref.Color:= clGreen;
    ref.Hint:= 'Database not reachable.';

  end else if baza and reconnect and not linkAlive then
  begin
    WriteLog('Resuming link.', _program);
    StartLink;
    reconnect:= false;
     ref.Hint:= 'Resuming link.';
  end;
end;

procedure TFidelioServer.FidelioServerDestroy(Sender: TObject);
begin
  if connected then EndLink;
  Sleep(200);
  sSocket.Active:= False;
  WriteLog('Shut Down.', _program);
  CloseFile(logFile);
end;



procedure TFidelioServer.sSocketClientRead(Sender: TObject;
  Socket: TCustomWinSocket);
begin
  if not readingSocket then readSocket;
end;


procedure TFidelioServer.sSocketClientDisconnect(Sender: TObject;
  Socket: TCustomWinSocket);
begin
  try
    connected := false;
    WriteLog('WsDisconnect', _program);
    ref.Hint := client + ' Disconected';
    ref.Color:= clYellow;
    linkWasAlive:= linkAlive;
    linkAlive:= false;
    tmrLinkAlive.Enabled:= false;

  except
    on E: Exception do
    begin
      WriteLog('WsDisconnect error: ' + E.Message, _program);
    end;
  end;

end;

procedure TFidelioServer.sSocketClientError(Sender: TObject;
  Socket: TCustomWinSocket; ErrorEvent: TErrorEvent;
  var ErrorCode: Integer);
begin
  try
    WriteLog('WsError errCode: ' + IntToStr(ErrorCode), _program);
    ref.Hint := client + ' Error ' + IntToStr(ErrorCode);
    ref.Color:= clRed;
    linkWasAlive:= linkAlive;
    linkAlive:= false;
    error:= true;
    tmrLinkAlive.Enabled:= false;
  except
    on E: Exception do
    begin
      WriteLog('WsError error: ' + E.Message, _program);
    end;
  end;
end;

procedure TFidelioServer.sSocketAccept(Sender: TObject;
  Socket: TCustomWinSocket);
begin
begin
 try
    if connected then
    begin
      WriteLog('Incoming connect while client connected. Reseting Socket. ' + client, _program);
      SendSimple('LE');
      error := true;
      connected := false;
      //sSocket.Socket.Accept := false;
    end else
    begin
      //Accept:= true;
      connected:= true;

      client :=  socket.RemoteAddress + ' Accepted';
      WriteLog('WsAccept IP: ' + client, _program);

      ref.Hint := client + ' Connected';
      ref.Color:= clGreen;
      linkAlive:= false;
      linkWasAlive:= false;

      SendSimple('LS');

      tmrLinkAlive.Interval:= linkAliveSendInterval;
      tmrLinkAlive.Enabled:= true;
    end;
  except
    on E: Exception do
    begin
      WriteLog('WsAccept error: ' + E.Message, _program);
    end;
  end;
end;
end;

procedure TFidelioServer.sSocketListen(Sender: TObject;
  Socket: TCustomWinSocket);
begin
  try
    WriteLog('Listening on Port: '+ IntToStr(Port), _program);
  except
  end;
end;

procedure TFidelioServer.tmrLinkAliveTimer(Sender: TObject);
begin
  try
    if linkAlive then
    begin
      WriteLog('Check Link', _program);
      SendSimple('LA');
    end;

  except
  end;
end;

end.
