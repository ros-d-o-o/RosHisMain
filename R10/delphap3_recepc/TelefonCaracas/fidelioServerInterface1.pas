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

unit fidelioServerInterface1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  OoMisc, FDPort, FDWnPort, ExtCtrls, frmMain, ScktComp, DataPyTVToRec, stdctrls;

type
  TFidelioServer1 = class(TDataModule)
    sSocket: TApdWinsockPort;
    tmrError: TTimer;



    procedure sSocketWsAccept(Sender: TObject; Addr: TInAddr;
      var Accept: Boolean);
    procedure sSocketWsDisconnect(Sender: TObject);
    procedure sSocketWsError(Sender: TObject; ErrCode: Integer);
    procedure sSocketTriggerAvail(CP: TObject; Count: Word);
    procedure tmrErrorTimer(Sender: TObject);
    
    procedure CreateLog;
    procedure FidelioServer1Create(Sender: TObject);
    procedure FidelioServer1Destroy(Sender: TObject);
   

  private
    { Private declarations }

     procedure ProcessRec(const rec: String);
     procedure readSocket;
     procedure WriteLog(const data: String; const level: Integer);
     function LRC(Data : String; d : integer) : Char;

  public
    { Public declarations }
    LinkAlive: Bool;
    Client: String;
    Name: String;
    Ref : TEdit;
    Port: Integer;
    LogLevel: Integer;
    Baza: Bool;
    Resync: Bool;
    Valuta: Integer;
    StoritevId: Integer;
    racunaj : Boolean;
    lcLrc: Boolean;
    sendAck: Boolean;
    waitLrc: Boolean;

    procedure OpenPort;

    function SendSimple(const recType: String): Bool;
    function SendCheckIn(const soba, stGosta, titula, ime, priimek, jezik, tvRights, videoRights, shareFlag: String; const datum, cas: TDateTime; const vip:Boolean): Bool;
    function SendCheckOut(const soba, stGosta, shareFlag: String; const datum, cas: TDateTime): Bool;
    function SendBillItem(const soba, stGosta, naziv, znesek : String; const datum, cas: TDateTime): Bool;
    function SendBillBalance(const soba, stGosta, znesek : String; const datum, cas: TDateTime): Bool;
    function SendMessage(const soba, stGosta, index, sporocilo : String; const datum, cas: TDateTime): Bool;
    function SendRaw(const rec: String):bool;
    function SendChargeAnswer(const soba, odgovor, posting : String): Bool;

    function SendSL(const sl: TStringList): Bool;

    function EndLink: Boolean;
    function StartLink: Boolean;



  end;

var
  FidelioServer1: TFidelioServer1;
  readingSocket: Bool;
  data: string;
  getRec: Bool;
  linkWasAlive: Bool;
  error: Bool;
  logFile: TextFile;
  reconnect: Bool;
  getLrc: Boolean;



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

function TFidelioServer1.LRC (Data : String; d : integer) : Char; //izraèuna LRC (podatki,štv mest ki jih odreze spredaj in zadaj)
var
  i,n : integer;
  TempLRC : Char;
begin
  TempLRC := #0;
  n := Length(Data) - d;
  for i := 1+d to n do
    TempLRC := Chr(Ord(TempLRC) xor Ord(Data[i]));
    LRC := TempLRC;
end;

procedure TFidelioServer1.WriteLog(const data: String; const level: Integer);
begin
    if level<=LogLevel then
    begin
      WriteLn(logFile,FormatDateTime('dd.mm.yyyy  hh:nn:ss', Now) + ' - ' + data);
      Flush(logFile);
    end;
end;

procedure TFidelioServer1.FidelioServer1Create(Sender: TObject);
begin
  try
    linkAlive:= false;
  except

  end;
end;

procedure TFidelioServer1.CreateLog;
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

procedure TFidelioServer1.OpenPort;
begin
  try
    WriteLog('OpenPort Port: ' + IntToStr(port) , _debug);
    sSocket.wsPort:= IntToStr(Port);
    sSocket.Open:= True;
    ref.Hint := 'Listening on Port: ' + IntToStr(port);
    ref.Color:= clYellow;
  except
    on E: Exception do WriteLog('OpenPort error: ' + E.Message, _program);
  end;
end;

procedure TFidelioServer1.ProcessRec(const rec: String);
var
  i, j, soba: Integer;
  znesek: double;
  sl: TStringList;
  tmp, posting, sobaStr: String;
  invalidRoom: Boolean;
begin
  try
    invalidRoom:= false;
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
      if resync and baza then
      begin
        if lcLrc then SendSL(dmPyTVToRec.RefreshPyTVFidelio(STX, ETX, FS,'BBSM'))
        else SendSL(dmPyTVToRec.RefreshPyTVFidelio(#$00, #$00, FS,'BBSM'));
      end;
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
      while not((rec[i]='T') and (rec[i+1]='A')) do inc(i);
      while (rec[i+j] <> FS) do inc(j);
      znesek:= StrToFloat(Copy(rec,i+2,j-2))/100;

      i:= 0;
      j:= 0;
      while not((rec[i]='P') and (rec[i+1]='#')) do inc(i);
      while (rec[i+j] <> FS) do inc(j);
      posting:= Trim(Copy(rec,i+2,j-2));

      i:= 0;
      j:= 0;
      while not((rec[i]='R') and (rec[i+1]='N')) do inc(i);
      while (rec[i+j] <> FS) do inc(j);
      sobaStr:= Trim(Copy(rec,i+2,j-2));

      try
        soba:= StrToInt(sobaStr);
      except
        on E: Exception do
        begin
          WriteLog('Invalid room: ' + E.Message, _program);
          invalidRoom:= True;
          soba:= -9999;
        end;
      end;

      if racunaj then
      begin
        if dmPyTVToRec.VpisiPyTVToRec(soba,znesek, valuta, storitevId, Now()) then
        begin
          SendChargeAnswer(IntToStr(soba), 'OK', posting)
        end else
        begin
          WriteLog('Napaka pri vpisu pozicije raèuna.', _program);
          WriteLog(rec + ' soba:' + sobaStr + ' znesek:' + FloatToStr(znesek) + ' posting:' + posting, _noLog);
          SendChargeAnswer(sobaStr, 'OK', posting);


        end;
      end else
      begin
        WriteLog('Racunanje izklopljeno.', _program);
        WriteLog(rec + ' soba:' + sobaStr + ' znesek:' + FloatToStr(znesek) + ' posting:' + posting, _noLog);
        SendChargeAnswer(sobaStr, 'OK', posting);
      end;
    end else
    if rec[1]+rec[2]= 'RE' then  //Room Equipement
    begin

    end;

  except
    on E: Exception do WriteLog('ProcessRec error: ' + E.Message, _program);

  end;
end;

function TFidelioServer1.EndLink: Boolean;
begin
  WriteLog('EndLink', _debug);
  linkWasAlive:= linkAlive;
  linkAlive:= false;
  result:= SendSimple('LE');
end;

function TFidelioServer1.StartLink: Boolean;
begin
  WriteLog('StartLink', _debug);
  if linkWasAlive then result:= SendSimple('LA')
  else result:= SendSimple('LS');
end;

function TFidelioServer1.SendRaw(const rec: String): Bool;
begin
  try
    WriteLog('SendRaw', _debug);
    WriteLog('PMS --> ' + rec+LRC(rec+ETX,0), _data);
    Result:= false;
    sSocket.PutString(rec+LRC(rec+ETX,0));
    Result:= true;
  except
    on E: Exception do
    begin
      WriteLog('SendRaw: ' + E.Message, _program);
      Result:= false;
    end;
  end;
end;

function TFidelioServer1.SendSL(const sl: TStringList): Bool;  //v1.0.1
var
  i, j: Integer;
begin
  try
    WriteLog('SendSL', _debug);
    Result:= false;
    if sl<>nil then for i:= 0 to (sl.Count-1) do
     begin
       j:=0;
       while ((sSocket.OutBuffFree<(Length(sl[i])+5))and (j<800)) do
       begin
         Sleep(100);
         Inc(j);
       end;
       if lcLrc then
       begin
         sSocket.PutString(sl[i]+LRC(sl[i]+ETX,0));
         WriteLog('PMS --> ' + sl[i]+LRC(sl[i]+ETX,0), _data);
       end else
       begin
         sSocket.PutString(sl[i]);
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

function TFidelioServer1.SendSimple(const recType: String): Bool;
var rec: String;
begin
  try
    WriteLog('SendSimple', _debug);
    Sleep(10);
    Result:= false;
    if lcLrc then rec:= STX + recType + FS + 'DA' + FormatDateTime('yymmdd',Now) + FS + 'TI' + FormatDateTime('hhnnss',Now) + FS + ETX
    else rec:= recType + FS + 'DA' + FormatDateTime('yymmdd',Now) + FS + 'TI' + FormatDateTime('hhnnss',Now) + FS;

    if not lcLrc then
    begin
      sSocket.PutString(rec);
      WriteLog('PMS --> ' + rec, _data);
    end
    else
    begin
      sSocket.PutString(rec+LRC(rec+ETX,0));
      WriteLog('PMS --> ' + rec+LRC(rec+ETX,0), _data);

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

function TFidelioServer1.SendCheckIn(const soba, stGosta, titula, ime, priimek, jezik, tvRights, videoRights, shareFlag: String; const datum, cas: TDateTime; const vip:Boolean): Bool;
var rec: String;
begin
  try
    WriteLog('SendCheckIn', _debug);
    Result:= false;
    rec:= 'GI'
     + FS
     + 'G#'
     + Trim(soba)
     + FS
     + 'RN'
     + Trim(soba)
     + FS
     + 'A0'
     + ''
     + FS
     + 'A1'
     + ''
     + FS
     + 'GA'
     + FormatDateTime('yymmdd',Now)
     + FS
     + 'GD'
     + FormatDateTime('yymmdd',Now+5)
     + FS
     + 'GL'
     + 'En'
     + FS
     + 'GN'
     + 'ROSAnywhere TEST'
     + FS
     + 'GT'
     + 'mr.'
     + FS
     + 'GV';
     if vip then rec:= rec + 'Y' else rec:=rec +'N';
     rec:= rec
     + FS
     + 'NP'
     + FS;
     if lcLrc then
     begin
       sSocket.PutString(STX+rec+ETX+LRC(STX+rec+ETX,0));
       WriteLog('PMS --> ' + rec+LRC(rec+ETX,0), _data);
     end else
     begin
       sSocket.PutString(rec);
       WriteLog('PMS --> ' + rec, _data);
     end;
    Result:= true;
  except
    on E: Exception do
    begin
      WriteLog('SendCheckIn error: ' + E.Message, _program);
      Result:= false;
    end;
  end;
end;

function TFidelioServer1.SendCheckOut(const soba, stGosta, shareFlag: String; const datum, cas: TDateTime): Bool;
var rec: String;
begin
  try
    WriteLog('SendCheckOut', _debug);
    Result:= false;
    rec:='GO'
     + FS
     + 'G#'
     + Trim(soba)
     + FS
     + 'RN'
     + Trim(soba)
     + FS
     + 'NP'
     + FS;
    if lcLrc then
     begin
       sSocket.PutString(STX+rec+ETX+LRC(STX+rec+ETX,0));
       WriteLog('PMS --> ' + rec+LRC(rec+ETX,0), _data);
     end else
     begin
       sSocket.PutString(rec);
       WriteLog('PMS --> ' + rec, _data);
     end;
    Result:= true;
  except
    on E: Exception do
    begin
      WriteLog('SendCheckOut error: ' + E.Message, _program);
      Result:= false;
    end;
  end;

end;

function TFidelioServer1.SendBillItem(const soba, stGosta, naziv, znesek : String; const datum, cas: TDateTime): Bool;
var rec: String;
begin
  try
    WriteLog('SebdBillItem', _debug);
    Result:= false;
    rec:= 'XI'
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
     + FS;
    if lcLrc then
     begin
       sSocket.PutString(STX+rec+ETX+LRC(STX+rec+ETX,0));
       WriteLog('PMS --> ' + rec+LRC(rec+ETX,0), _data);
     end else
     begin
       sSocket.PutString(rec);
       WriteLog('PMS --> ' + rec, _data);
     end;
    Result:= true;
  except
    on E: Exception do
    begin
      WriteLog('SendBillItem error: ' + E.Message, _program);
      Result:= false;
    end;
  end;
end;

function TFidelioServer1.SendBillBalance(const soba, stGosta, znesek : String; const datum, cas: TDateTime): Bool;
var rec: String;
begin
  try
    WriteLog('SebdBillBalance', _debug);
    Result:= false;
    rec:='XB'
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
     + FS;
    if lcLrc then
     begin
       sSocket.PutString(STX+rec+ETX+LRC(STX+rec+ETX,0));
       WriteLog('PMS --> ' + rec+LRC(rec+ETX,0), _data);
     end else
     begin
       sSocket.PutString(rec);
       WriteLog('PMS --> ' + rec, _data);
     end;
    Result:= true;

  except
    on E: Exception do
    begin
      WriteLog('SendBillBalance error: ' + E.Message, _program);
      Result:= false;
    end;
  end;
end;

function TFidelioServer1.SendMessage(const soba, stGosta, index, sporocilo : String; const datum, cas: TDateTime): Bool;
var rec: String;
begin
  try
    WriteLog('SebdMessage', _debug);
    Result:= false;
    rec:='XL'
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
     + FS;
    if lcLrc then
     begin
       sSocket.PutString(STX+rec+ETX+LRC(STX+rec+ETX,0));
       WriteLog('PMS --> ' + rec+LRC(rec+ETX,0), _data);
     end else
     begin
       sSocket.PutString(rec);
       WriteLog('PMS --> ' + rec, _data);
     end;
    Result:= true;
  except
    on E: Exception do
    begin
      WriteLog('SendMessage error: ' + E.Message, _program);
      Result:= false;
    end;
  end;
end;

function TFidelioServer1.SendChargeAnswer(const soba, odgovor, posting : String): Bool;
var rec: String;
begin
  try
    WriteLog('SendChargeAnswer' + rec, _debug);
    Result:= false;

    rec:='PA'
     + FS
     + 'AS'
     + odgovor
     + FS
     + 'RN'
     + soba
     + FS
     + 'P#'
     + posting
     + FS
     + 'DA' + FormatDateTime('yymmdd',now) + FS + 'TI' + FormatDateTime('hhnnss',now)
     + FS;
    if lcLrc then
     begin
       sSocket.PutString(STX+rec+ETX+LRC(STX+rec+ETX,0));
       WriteLog('PMS --> ' + rec+LRC(rec+ETX,0), _data);
     end else
     begin
       sSocket.PutString(rec);
       WriteLog('PMS --> ' + rec, _data);
     end;
    Result:= true;

  except
    on E: Exception do
    begin
      WriteLog('SendChargeAnswer error: ' + E.Message, _program);
      Result:= false;
    end;
  end;
end;



procedure TFidelioServer1.readSocket;
var
  i, len: integer;
  ch: char;
  buff: String;
begin
  try
    readingSocket:= true;
    while (sSocket.CharReady) do
    begin
      ch:= sSocket.GetChar;
      if (getLrc and waitLrc) then
      begin
        sleep(3);
        WriteLog('RX: ' + data, _debug);
        if sendAck then
        begin
          WriteLog('PMS --> <ACK>', _data);
          sSocket.PutChar(ACK);
        end;
        ProcessRec(data);
        data:= '';
        ch:=#$00;
        getLrc:= False;
      end;
      case ch of


        STX:
         begin
           if data>'' then WriteLog('Before <STX>: ' + data, _debug);
           data:='';
           getRec:= true;
         end;

        ETX:
         begin

           if waitLrc then
           begin
             getLrc:= True;
           end else
           begin
             if getRec then
             begin
               WriteLog('RX: ' + data, _debug);
               if sendAck then
               begin
                 sleep(10);
                 WriteLog('PMS --> <ACK>', _data);
                 sSocket.PutChar(ACK);
               end;
               ProcessRec(data);

             end;
             data:= '';
           end;

           getRec:= false;
         end;

        ACK:
         begin
           getRec:= false;
           WriteLog('PMS <-- <ACK>', _data);
         end;

        NAK:
         begin
           getRec:= false;
           WriteLog('PMS <-- <NAK>', _data);
         end;

        ENQ:
         begin
           getRec:= false;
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

procedure TFidelioServer1.sSocketWsAccept(Sender: TObject; Addr: TInAddr;
  var Accept: Boolean);
begin
  try
    Accept:= not linkAlive;

    client :=  (IntToStr(Ord(Addr.S_un_b.s_b1))
     + '.' + IntToStr(Ord(Addr.S_un_b.s_b2))
     + '.' + IntToStr(Ord(Addr.S_un_b.s_b3))
     + '.' + IntToStr(Ord(Addr.S_un_b.s_b4)));

    WriteLog('WsAccept IP: ' + client, _program);

    ref.Hint := client + ' Connected';
    ref.Color:= clGreen;
    linkAlive:= false;
    linkWasAlive:= false;

    SendSimple('LS');
  except
    on E: Exception do
    begin
      WriteLog('WsAccept error: ' + E.Message, _program);
    end;
  end;
end;

procedure TFidelioServer1.sSocketWsDisconnect(Sender: TObject);
begin
  try
    WriteLog('WsDisconnect', _program);
    ref.Hint := client + ' Disconected';
    ref.Color:= clYellow;
    linkWasAlive:= linkAlive;
    linkAlive:= false;

  except
    on E: Exception do
    begin
      WriteLog('WsDisconnect error: ' + E.Message, _program);
    end;
  end;

end;

procedure TFidelioServer1.sSocketWsError(Sender: TObject; ErrCode: Integer);
begin
  try
    WriteLog('WsError errCode: ' + IntToStr(ErrCode), _program);
    ref.Hint := client + ' Error ' + IntToStr(ErrCode);
    ref.Color:= clRed;
    linkWasAlive:= linkAlive;
    linkAlive:= false;
    error:= true;
  except
    on E: Exception do
    begin
      WriteLog('WsError error: ' + E.Message, _program);
    end;
  end;
end;

procedure TFidelioServer1.sSocketTriggerAvail(CP: TObject; Count: Word);
begin
  count:= 1;
  if not readingSocket then readSocket;

end;

procedure TFidelioServer1.tmrErrorTimer(Sender: TObject);
begin
  if error then
  begin
    error:= False;
    sSocket.Open:= False;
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

procedure TFidelioServer1.FidelioServer1Destroy(Sender: TObject);
begin
  EndLink;
  Sleep(200);
  sSocket.Open:= False;
  WriteLog('Shut Down.', _program);
  CloseFile(logFile);
end;



end.
