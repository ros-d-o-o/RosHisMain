// Interface za INHOVA
// Copyright ROS d.o.o.
// v2.01 (BETA)
// Janko Horvat


// v1.0 - First relese


unit inhova;

interface

  uses Windows,Variants, Classes, ScktComp;
  type
    TInhova = class
      socket : TClientSocket;
      procedure socketConnect(Sender: TObject; Socket: TCustomWinSocket);
      procedure socketDisconnect(Sender: TObject; Socket: TCustomWinSocket);
      procedure socketError(Sender: TObject; Socket: TCustomWinSocket; ErrorEvent: TErrorEvent; var ErrorCode: Integer);
      procedure socketRead(Sender: TObject; Socket: TCustomWinSocket);








    private

      CID: String;
      FOnConnected: TNotifyEvent; {declare a field to hold the method pointer }
      function DecodeMessage(msg: Char): Boolean;
      procedure Log(const data: String);
      procedure Show(const data: String);
      function ParseStringToSL(const data: string; const dle1, dle2:char): TStringList;
      function Find(const data: string; const ch: Char): Integer;


      function IntToChar(const int: Integer): Char;

      function GetCardID: String;
      function DToStr(const date: TDateTime; const sep: char): String;
      function TToStr(const date: TDateTime; const sep: char): String;
      function LRC(const data: String): char;

    protected
      property OnConnected: TNotifyEvent read FOnConnected write FOnConnected;

    public
      PCId, Grants, Keypad, CO, Operator, Encoder, Track1, Track2: String;
      skupina, tipKarte, kopije: String;
      lastError: String;
      Connected: Boolean;
//      CID: String;

      property CardID: String read GetCardId;


      function InitParams(const fileName: String): Boolean;


      function CheckIn(const soba: String; const datumDo: TDateTime;const cards: Integer) : Boolean;  // CheckIn gosta
      function CheckOut(const soba: String): Boolean;
      function CopyCard(const soba: String; const datumDo: TDateTime;const cards: Integer) : Boolean;  // CheckIn gosta
      function ReplaceCard(const gostId: String): Boolean;
      function PreCheckIn(const soba: String; const datumOd, datumDo: TDateTime; const ime, priimek, gostId: String) : Boolean;  // PreCheckIn gosta
      function AddGuest(const soba: String; const datumOd, datumDo: TDateTime; const ime, priimek, gostId: String) : Boolean;  // dodaj gosta
      function WriteCard: Boolean;
      procedure Acknowledge;
      procedure Resend;
      procedure ProcessRec;
      procedure Defaults;
      function ConnectToServer: Boolean;
      function DisconnectFromServer: Boolean;



      constructor AutoCreate;
      destructor AutoDestroy;


    end;


    //local



implementation

  uses Messages, SysUtils, Dialogs, Forms, IniFiles, syncobjs;

  var
    

    prm_serverAddress, prm_Track1, prm_Track2, prm_Operator, prm_CO, prm_Grants, prm_Keypad, prm_Encoder : String;
    prm_logErrors, prm_showDataErrors, prm_showINErrors, prm_showINConfirm, prm_AutoConnect: Boolean;
    prm_serverPort: Integer;
    logFile: TextFile;
    inbuff: String;
    lastSend: String;
    w: TEvent;
    res: TWaitResult;

  const
    RS = #$1E;
    CR = #$0D;
    LF = #$0A;

    STX = #$02;
    ETX = #$03;
    ACK = #$06;
    NAK = #$15;
    ENQ = #$05;
    SEP = #$B3;



   

// Code start



constructor TInhova.AutoCreate;
begin
  inherited Create;
  try
    InitParams('inhova.ini');
    Defaults;
    socket:= TClientSocket.Create(application);
    if prm_AutoConnect then ConnectToServer;


  except
  end;
end;


destructor TInhova.AutoDestroy;
begin                          
  try
    inherited Destroy;
  except
  end;
end;



function TInhova.IntToChar(const int: Integer): Char;
begin
  if (int < 0) or (int > 9) then Result:= 'X' else result:= IntToStr(int)[1];
end;

function TInhova.GetCardID: String;
begin
  Result:= CID;
  CID:='';
end;

function TInhova.DToStr(const date: TDateTime; const sep: char): String;
var
  temp: String;
  len, i: Integer;

begin
  temp:= DateToStr(date);
  len:= Length(temp);
  for i:= 1 to len do
    if not(temp[i] in ['0','1','2','3','4','5','6','7','8','9']) then temp[i]:= sep;
  result:= temp;
end;

function TInhova.TToStr(const date: TDateTime; const sep: char): String;
var
  temp: String;
  len, i: Integer;

begin
  temp:= FormatDateTime('hh:mm',date);
  len:= Length(temp);
  for i:= 1 to len do
    if not(temp[i] in ['0','1','2','3','4','5','6','7','8','9']) then temp[i]:= sep;
  result:= temp;
end;

function TInhova.LRC(const data: String): char;
var
  tmpLRC: char;
  i: integer;

begin
  try
     tmpLRC := #0;
     for i := 1 to Length(Data) do
     tmpLRC := Chr(Ord(tmpLRC) xor Ord(Data[i]));
     result := tmpLRC;
  except
    on E: Exception do Log('LRC:' + E.Message + CR + LF + ' Dump:' + data);
  end;
end;

//TCP/IP specific

function TInhova.ConnectToServer: Boolean;
begin
  try
    Result:= False;
    if not connected then
    begin
      with socket do
      begin
        OnConnect:= socketConnect;
        OnDisconnect:= socketDisconnect;
        OnError:= socketError;
        OnRead:= socketRead;
        ClientType:= ctNonBlocking;
        Address:= prm_serverAddress;
        Port:= prm_serverPort;
        Active:= True;
        Result:= True;
      end;
    end;
    Result:= True;
  except
     on E: Exception do Log('DecodeMessage:' + E.Message);
  end;
end;

function TInhova.DisconnectFromServer: Boolean;
begin
  try
    Result:= False;
    socket.Active:= False;
    connected:= False;

    socket.Destroy;

  except
     on E: Exception do Log('DecodeMessage:' + E.Message);
  end;
end;

procedure TInhova.socketConnect(Sender: TObject; Socket: TCustomWinSocket);
begin
  Connected:= true;
end;

procedure TInhova.socketDisconnect(Sender: TObject; Socket: TCustomWinSocket);
begin
  Connected:= false;
end;

procedure TInhova.socketError(Sender: TObject; Socket: TCustomWinSocket; ErrorEvent: TErrorEvent; var ErrorCode: Integer);
begin
  Connected:= false;
end;

procedure TInhova.socketRead(Sender: TObject; Socket: TCustomWinSocket);
var
  buff: String;
  i: Integer;
  len: Integer;
begin
  buff:= Socket.ReceiveText;
  len:= Length(buff);
  for i:=1 to len  do
  begin
    case buff[i] of
      ACK: Acknowledge;
      NAK: Resend;
      STX: inBuff:='';
      ETX: ProcessRec;
    else
      inBuff:= inBuff + buff[i];
    end;
  end;
end;

//*****

procedure TInhova.Defaults;
begin

  Grants:= prm_Grants;
  Keypad:= prm_Keypad;
  CO:= prm_CO;
  Operator:= prm_Operator;
  Encoder:= prm_Encoder;
  Track1:= prm_Track1;
  Track2:= prm_Track2;

end;

function TInhova.Find(const data: string; const ch: Char): Integer;
var
  len, i: Integer;
  exit: Boolean;
begin
  result:= -1;
  try
    i:=1;
    exit:= false;
    len:= Length(data);
    while ((i<len) and not exit) do
    begin
      if data[i] = ch then exit:= true;
      Inc(i);
    end;
    result:= i;
  except
  end;
end;

function TInhova.ParseStringToSL(const data: string; const dle1, dle2:char): TStringList;
var
  len, i, j: Integer;
begin
  try
    result:= TStringList.Create;
    len:= Length(data);
    j:= 1;
    i:= 1;
    while (i<len-1) do
    begin
      if (data[i] = dle1) and (data[i+1] = dle2) then
      begin
        result.Add(Copy(data,j, i-j));
        i:= i + 2;
        j:=i;

      end;
      Inc(i);
    end;
    result.Add(Copy(data,j, 1+i-j));
  except
  end;
end;


procedure TInhova.Log(const data: String);
begin
  try
    AssignFile(logFile, 'INHOVA.log');
    if FileExists('INHOVA.log') then Append(logFile) else Rewrite(logFile);
    WriteLn(logFile, '*****  ' + FormatDateTime('d.m.yyyy  h:nn', Now) + '  *****' + CR + LF + data + CR + LF);
    CloseFile(logFile);
  except
  end;
end;

procedure TInhova.Show(const data: String);
begin
  MessageDlg(data, mtInformation,[mbOK], 0);
end;


function TInhova.InitParams(const fileName: String): Boolean;
var
  iniFileNAme: String;
begin
  try

    Log('Init');

    iniFileName:= ExtractFilePath(Application.ExeName) + fileName;
    Result:= True;
    if IniFileName<>'' then
     with TIniFile.Create(iniFileName) do
     begin

       prm_logErrors:= ReadBool('INHOVA','Log errors', True);
       prm_showDataErrors:= ReadBool('INHOVA','Show data errors', False);
       prm_showINErrors:= ReadBool('INHOVA','Show Inhova errors', True);
       prm_showINConfirm:= ReadBool('INHOVA','Show message when operation successful', False);
       prm_serverAddress:= ReadString('INHOVA','Server Address','127.0.0.1');
       prm_serverPort:= ReadInteger('INHOVA','Server Port', 7777);
       prm_autoConnect:= ReadBool('INHOVA','Autoconnect on create', True);
       prm_Grants:= ReadString('INHOVA','Grants', '');
       prm_Keypad:= ReadString('INHOVA','Keypad', '');
       prm_CO:= ReadString('INHOVA','Card Operation', '');
       prm_Operator:= ReadString('INHOVA','Operator', '');
       prm_Encoder:= ReadString('INHOVA','Encoder', '');
       prm_Track1:= ReadString('INHOVA','Track1', '');
       prm_Track2:= ReadString('INHOVA','Track2', '');
       Result:= FileExists(IniFileName)
     end else Result:= False;

  except

    on E: Exception do
    begin
      Log('InitParams:' + E.Message);
      Result:= False;
    end;
  end;
end;

procedure TInhova.Acknowledge;
begin
end;

procedure TInhova.Resend;
begin
end;

procedure TInhova.ProcessRec;
begin
  if inbuff[2]= 'E' then DecodeMessage(inbuff[3]);
  if (inbuff[2]= 'C') and (inbuff[3]= 'I') then DecodeMessage('0');
  if (inbuff[2]= 'C') and (inbuff[3]= 'G') then DecodeMessage('0');
  if (inbuff[2]= 'C') and (inbuff[3]= 'O') then DecodeMessage('0');


  inBuff:='';
end;

function TInhova.DecodeMessage(msg: Char): Boolean;
var errorMessage: String;
begin
  result:= false;
  try
    case msg of
      '0': errorMessage:= 'OK';
      '1': errorMessage:= 'Neveljaven uporabnik ali soba.';
      '2': errorMessage:= 'Napaka v sintaksi.';
      '3': errorMessage:= 'Zagozda v èitalcu.';
      '4': errorMessage:= 'N/A';
      '5': errorMessage:= 'N/A';
      '6': errorMessage:= 'N/A';
      '7': errorMessage:= 'N/A';
      '8': errorMessage:= 'Ni kartice.';
      '9': errorMessage:= 'N/A';
      'A': errorMessage:= 'Prekinjena komunikacija z èitalcem.';
      'D': errorMessage:= 'Soba zasedena.';
      'U': errorMessage:= 'Neznana napaka.';
      'E': errorMessage:= 'Splošna napaka pri branju kartice.';
      'F': errorMessage:= 'Splošna napaka pri pisanju kartice.';
      'X': errorMessage:= 'Nepravilen odgovor.';
      'C': errorMessage:= 'Ni povezave na sistem za kodiranje kartic.';
      'W': errorMessage:= 'Not supported.';

    end;

    if msg='0' then
    begin
      if prm_showINConfirm then Show('INHOVA: ' + errorMessage);
      result:= true;
      lastError:= '';
    end else
    begin
      if prm_showINErrors then Show('INHOVA: ' + errorMessage);
      if prm_logErrors then Log('INHOVA: ' + errorMessage);
      lastError:= errorMessage;
    end;
  except
    on E: Exception do Log('DecodeMessage:' + E.Message);
  end;
end;



function TInhova.CheckIn(const soba: String; const datumDo: TDateTime; const cards: Integer) : Boolean;
var
  rec: String;
  tOut: Integer;

begin
  result:= false;
  lastError:='W';
  try
    if connected then
    begin
      rec:= PCId + SEP + 'CI' + IntToStr(Cards) + SEP;
      rec:= rec + soba + SEP;
      rec:= rec + DToStr(Now,'/') + SEP + '00:00' + SEP;
      rec:= rec + DToStr(datumDo, '/') + SEP + TToStr(datumDo, ':') + SEP;
      rec:= rec + Grants + SEP;
      rec:= rec + Keypad + SEP;
      rec:= rec + CO + SEP;
      rec:= rec + Operator + SEP;
      rec:= rec + Encoder + SEP;
      rec:= rec + Track1 + SEP;
      rec:= rec + Track2 + SEP;

      Socket.Socket.SendText(STX+rec+ETX+LRC(STX+rec+ETX));

      tOut:=0;
      while (lastError='W') and(tOut<3000) do
      begin
        Application.ProcessMessages;
        Sleep(10);
        Inc(tOut)
      end;
      Result:= lastError='';
    end else DecodeMessage('C');
  except
    on E: Exception do Log('CheckIn:' + E.Message + CR + LF + ' Dump:' + rec);
  end;
end;

function TInhova.CopyCard(const soba: String; const datumDo: TDateTime; const cards: Integer) : Boolean;
var
  rec: String;
  tOut: Integer;
begin
  result:= false;
  lastError:='W';
  try
    if connected then
    begin
      rec:= PCId + SEP + 'CG' + IntToStr(Cards) + SEP;
      rec:= rec + soba +SEP;
      rec:= rec + DToStr(Now,'/') + SEP + '00:00' + SEP;
      rec:= rec + DToStr(datumDo, '/') + SEP + TToStr(datumDo, ':') + SEP;
      rec:= rec + Grants + SEP;
      rec:= rec + Keypad + SEP;
      rec:= rec + CO + SEP;
      rec:= rec + Operator + SEP;
      rec:= rec + Encoder + SEP;
      rec:= rec + Track1 + SEP;
      rec:= rec + Track2 + SEP;

      Socket.Socket.SendText(STX+rec+ETX+LRC(STX+rec+ETX));

      tOut:=0;
      while (lastError='W') and(tOut<3000) do
      begin
        Application.ProcessMessages;
        Sleep(10);
        Inc(tOut)
      end;
      Result:= lastError='';
    end else DecodeMessage('C');
  except
    on E: Exception do Log('CheckIn:' + E.Message + CR + LF + ' Dump:' + rec);
  end;
end;


function TInhova.PreCheckIn(const soba: String; const datumOd, datumDo: TDateTime; const ime, priimek, gostId: String) : Boolean;  // CheckIn gosta

begin
  result:= false;
  try

  except
    //on E: Exception do Log('PreCheckIn:' + E.Message + CR + LF + ' Dump:' + tmp);
  end;
end;


function TInhova.CheckOut(const soba: String): Boolean;
var
  rec: String;
  tOut: Integer;
begin
  result:= false;
  lastError:='W';
  try

    if connected then
    begin
      rec:= PCId + SEP + 'CO'  + SEP;
      rec:= rec + soba +SEP;
      rec:= rec + Operator + SEP;

      Socket.Socket.SendText(STX+rec+ETX+LRC(STX+rec+ETX));
      tOut:=0;
      while (lastError='W') and(tOut<3000) do
      begin
        Application.ProcessMessages;
        Sleep(10);
        Inc(tOut)
      end;
      Result:= lastError='';
      end else DecodeMessage('C');
  except
    on E: Exception do Log('CheckOut:' + E.Message + CR + LF + ' Dump:' + rec);
  end;
end;





function TInhova.ReplaceCard(const gostId: String): Boolean;

begin
  result:= false;
  try

  except
    //on E: Exception do Log('ReplaceCard:' + E.Message + CR + LF + ' Dump:' + tmp);
  end;
end;


function TInhova.AddGuest(const soba: String; const datumOd, datumDo: TDateTime; const ime, priimek, gostId: String) : Boolean;  // dodaj gosta

begin
  result:= false;
  try

  except
    //on E: Exception do Log('AddGuest:' + E.Message + CR + LF + ' Dump:' + tmp);
  end;
end;


function TInhova.WriteCard: Boolean;
begin
  result:= false;
  try

  except
    //on E: Exception do Log('WriteCard:' + E.Message + CR + LF + ' Dump:' + tmp);
  end;
end;



end.
