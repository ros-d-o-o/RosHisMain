// Interface za VingCard Vision 5.0
// Copyright ROS d.o.o.
// v2.04
// Janko Horvat

{*******************************************************************************
 v1.0 - First release
 v1.1 - bug fix (hangs on close)
 v2.0 - TCP/IP support (beta)      19.9.2007
 v2.01 - Vse funkcije, ki znajo zdaj vrnejo CID
       - Preden pošilja vedno preveri ali je povezan. Èe ni javi napako.
 v2.02 - Dodano EncodeRmt
 V2.03 - Dodano
           - logiranje podatkov
           - možnost spremembe znaka za katerim sledi serijska stv. kartice
 v2.04 - Dodano
           - Idle timer, ki prekine povezavo èe ni podatkov za _IDLE periodo
           - property Connected spremenjen v funkcijo, ki skuša stvar povezat èe
           ni povezave. 
********************************************************************************}
unit VingCard;

interface

  uses Windows,Variants, Classes, ScktComp, extctrls,AnsiStrings;

  type
    //TCP/IP
    SPMSifHdr = packed record
      ui32Synch1:       LongInt;
      ui32Synch2:       LongInt;
      ui16Version:      Word;
      ui32Cmd:          Longint;
      ui32BodySize:     Longint;
    end;

    SPMSifRegisterMsg = packed record
      hdr1:             SPMSifHdr;
      szLicense:        Array[0..19] of AnsiChar;
      szApplName:       Array[0..19] of AnsiChar;
      nRet:             Longint;
    end;

    SPMSifUnregisterMsg = packed record
      hdr1:             SPMSifHdr;
      nRet:             Longint;
    end;

    SPMSifEncodeKcdLclMsg = packed record
      hdr1:             SPMSifHdr;
      ff:               AnsiChar;
      Dta:              Array[0..511] of AnsiChar;
      Debug:            LongBool;
      szOpID:           Array[0..9] of AnsiChar;
      szOpFirst:        Array[0..15] of AnsiChar;
      szOpLast:         Array[0..15] of AnsiChar;
    end;

    SPMSifEncodeKcdRmtMsg = packed record
      hdr1:             SPMSifHdr;
      ff:               AnsiChar;
      Dta:              Array[0..511] of AnsiChar;
      dd:               Array[0..2] of AnsiChar;
      ss:               Array[0..2] of AnsiChar;
      Debug:            LongBool;
      szOpID:           Array[0..9] of AnsiChar;
      szOpFirst:        Array[0..15] of AnsiChar;
      szOpLast:         Array[0..15] of AnsiChar;
    end;



    SPMSifReturnKcdLclMsg = packed record
      hdr1:             SPMSifHdr;
      ff:               AnsiChar;
      Dta:              Array[0..511] of AnsiChar;
      Debug:            LongBool;
      szOpID:           Array[0..9] of AnsiChar;
      szOpFirst:        Array[0..15] of AnsiChar;
      szOpLast:         Array[0..15] of AnsiChar;
    end;

   SPMSifVerifyKcdLclMsg = packed record
     hdr1: SPMSifHdr;
     ff: AnsiChar;
     gg: AnsiChar;
     Kcd: array[0..265] of AnsiChar;
     Dta: array[0..511] of AnsiChar;
     Debug: longbool;
     szOpID: array[0..9] of AnsiChar;
     szOpFirst: array[0..15] of AnsiChar;
     szOpLast: array[0..15] of AnsiChar;
   end;

   SPMSifGetUserGroupsMsg = packed record
     hdr1: SPMSifHdr;
     Dta: array[0..511] of AnsiChar;
     nCount: Integer;
   end;

   SPMSifGetKeycardTypesMsg = packed record
     hdr1: SPMSifHdr;
     Dta: array[0..511] of AnsiChar;
     nCount: Integer;
   end;

   SPMSifGetAddressMsg = packed record
     hdr1: SPMSifHdr;
     Dta: array[0..2] of AnsiChar;
     WorkStation: array[0..29] of AnsiChar;
   end;





    //**********************

    TUser = class
    private
      userId: AnsiString;
      userName: AnsiString;
      userLName: AnsiString;

      function GetId: String;
      procedure SetId(const id: String);
      function GetName: String;
      procedure SetName(const name: String);
      function GetLName: String;
      procedure SetLName(const lName: String);
      constructor Create;

    public
      property Id: String read GetId write SetId;
      property Name: String read GetName write SetName;
      property LastName: String read GetLName write SetLName;


    end;

    type
    TData = class
    private
      constructor Create;
      procedure Clear;
    public
      track1: AnsiString;
      track2: AnsiString;
      generic: AnsiString;
      printInfo: AnsiString;

    end;

    type
    TVingCard = class
      socket : TClientSocket;
      tmrIdle: TTimer;



      procedure socketConnect(Sender: TObject; Socket: TCustomWinSocket);
      procedure socketDisconnect(Sender: TObject; Socket: TCustomWinSocket);
      procedure socketError(Sender: TObject; Socket: TCustomWinSocket; ErrorEvent: TErrorEvent; var ErrorCode: Integer);
      procedure socketRead(Sender: TObject; Socket: TCustomWinSocket);
      procedure socketWrite(Sender: TObject; Socket: TCustomWinSocket);

      procedure timerEvent(Sender: TObject);


    private

      CID: String;

      function DecodeMessage(msg: AnsiChar): Boolean;
      function CheckConstrains(const data: string): Boolean;
      procedure Log(const data: string);
      procedure Show(const data: string);
      function ParseStringToSL(const data: AnsiString; const dle1, dle2:AnsiChar): TStringList;
      function Find(const data: string; const ch: char): Integer;
      function ConnectToServer: Boolean;

      function IntToChar(const int: Integer): Char;

      procedure SetHeader(TCmd: Longint; var hdr: SPMSifHdr);
      function GetSize(TCmd: Longint): Integer;
      procedure ReceiveRegMsg(byteRetReg: Array of Byte);
      procedure ReceiveUnregMsg(byteRetUnreg: Array of Byte);
      procedure ReceiveEncMsg(byteRetEnc: Array of Byte);
      procedure ReceiveRetMsg(byteRetRet: Array of Byte);
      procedure ReceiveVerifyMsg(byteRetRet: Array of Byte);

      function GetCardID: String;


    public
      user: TUser;
      data: TData;
      skupine, tipiKartic: TStringList;
      skupina, tipKarte, kopije: AnsiString;
      lastError: String;
      //Connected: Boolean;
//      CID: String;
      VC_KONEC:boolean;

      property CardID: String read GetCardId;

      procedure Move(const Source; var Dest; count : Integer);

      //procedure Move(const Source; var Dest; count : Integer);
      //function StringToOem(const S: String): AnsiString;

      function InitParams(const fileName: String): Boolean;

      function CreateInterface: Boolean; // prvo poklicati da naloži dll in naredi handle

      function RegisterToVision: Boolean; // poklicati enkart preden zaèneš delat z karticami ( z ustrezno licenco)
      function UnregisterFormVision: Boolean; // ko veè ne rabiš vision-a
      function BringVisionToFront: Boolean; // prikaže Vision aplikacijo
      function MinimizeVision: Boolean; // skrije Vision aplikacijo
      function CheckIn(const soba: AnsiString; const datumOd, datumDo: TDateTime; const ime, priimek, gostId: AnsiString) : Boolean;  // CheckIn gosta
      function CheckOut(const soba, gostId: String): Boolean;
      function ChangeGuestStatus(const gostId: String; const datumOd, datumDo: TDateTime; const ime, priimek: String) : Boolean;
      function ReplaceCard(const gostId: String): Boolean;
      function PreCheckIn(const soba: String; const datumOd, datumDo: TDateTime; const ime, priimek, gostId: String) : Boolean;  // PreCheckIn gosta
      function AddGuest(const soba: String; const datumOd, datumDo: TDateTime; const ime, priimek, gostId: String) : Boolean;  // dodaj gosta
      function WriteCard: Boolean;
      function Connected: Boolean;

      function GetGroups: Boolean;
      function GetAddresForWorkstation(const wsName: String): String;  //vrne naslov za doloèeno ime


      constructor AutoCreate(ini:string);
      destructor AutoDestroy;


    end;


    //local



implementation

  uses Messages, SysUtils, Dialogs, Forms, IniFiles;

  type
    // klici funkcij v dll
    TPMSifRegister =
      function(szLicense, szApplName: PChar): Integer; stdcall;

    TPMSifUnregister =
      function: Integer; stdcall;

    TPMSifEncodeKcdLcl =
      procedure(var ff: AnsiChar; Dta: PChar; Dbg: boolean; szOpID, szOpFirst,szOpLast: PChar); stdcall;

    TPMSifEncodeKcdRmt =
      procedure(var ff: AnsiChar; Dta: PChar; dd, ss: PChar; Dbg: boolean; szOpID, szOpFirst,szOpLast: PChar); stdcall;

    {TPMSifReturnKcdLcl =
      function(var ff: char; Dta: PChar; Dbg: boolean; szOpID, szOpFirst, szOpLast: PChar): PChar; stdcall;}

    TPMSifGetUserGroups =
      function(Dta: PChar; var nCount: Integer): PChar; stdcall;

    TPMSifGetKeyCardTypes =
      function(Dta: PChar; var nCount: Integer): PChar; stdcall;

    TPMSifGetAddress =
      function(Dta, szWorkstation: PChar): PChar; stdcall;
    //**********************




  var
    hPMSIfLib: THandle;
    PMSifRegister: TPMSifRegister;
    PMSifUnregister: TPMSifUnregister;
    PMSifEncodeKcdLcl: TPMSifEncodeKcdLcl;
    PMSifEncodeKcdRmt: TPMSifEncodeKcdRmt;
    {PMSifReturnKcdLcl: TPMSifReturnKcdLcl;}
    PMSifGetUserGroups: TPMSifGetUserGroups;
    PMSifGetKeyCardTypes: TPMSifGetKeyCardTypes;
    PMSifGetAddress: TPMSifGetAddress;

    prm_visionPath, prm_visionDll, prm_license, prm_appName, prm_dAddr, prm_sAddr, prm_serverAddress, prm_serNumChar: AnsiString;
    prm_debugVision, prm_logErrors, prm_showDataErrors, prm_showVCErrors, prm_showVCConfirm, prm_vc2100mode,
    prm_tcpIpMode, prm_checkForVision, prm_dumpData: Boolean;
    prm_serverPort: Integer;
    logFile: TextFile;
    connectedFlag: Boolean;

  const
    //RS = #$1E;
    RS = #30;
    CR = #$0D;
    LF = #$0A;


   CMD_REGISTER     = 1;
   CMD_UNREGISTER   = 2;
   CMD_ENCODEKCDLCL = 3;
   CMD_ENCODEKCDRMT = 4;
   CMD_RETURNKCDLCL = 5;
   CMD_GETUSERGROUPS = 6;
   CMD_GETDEFUSERGROUP = 7;
   CMD_GETKEYCARDTYPES = 8;
   CMD_GETDEFKEYCARDTYPE= 9;
   CMD_GETADDRESS = 10;
   CMD_SHUTDOWNVISION = 11;
   CMD_VERIFYKCDLCL = 12;

   _IDLE = 30000;


procedure TVingCard.Move(const Source; var Dest; count : Integer);
var
  S, D: PAnsiChar;
  I: Integer;
begin
  S := PAnsiChar(AnsiString(@Source));
  D := PAnsiChar(AnsiString(@Dest));
  if S = D then Exit;
  if Cardinal(D) > Cardinal(S) then
    for I := count-1 downto 0 do
      D[I] := S[I]
  else
    for I := 0 to count-1 do
      D[I] := S[I];
end;

constructor TUser.Create;
begin
  try
    userId:= '';
    userName:= '';
    userLName:= '';
  except
  end;
end;

function TUser.GetId: String;
begin
  try
    result:= userId;
  except
  end;
end;

procedure TUser.SetId(const id: String);
begin
  userId:= id;
end;

function TUser.GetName: String;
begin
  try
    result:= userName;
  except
  end;
end;

procedure TUser.SetName(const name: String);
begin
  try
    userName:= name;
  except
  end;
end;

function TUser.GetLName: String;
begin
  try
    result:= userLName;
  except
  end;
end;

procedure TUser.SetLName(const lName: String);
begin
  try
    userLName:= lName;
  except
  end;
end;

// end of object TUser

constructor TData.Create;
begin
  try
    track1:= '';
    track2:= '';
    printInfo:= '';
    generic:= '';
  except
  end;
end;


procedure TData.Clear;
begin
  track1:= '';
  track2:= '';
  printInfo:= '';
  generic:= '';
end;

// end of object TData

constructor TVingCard.AutoCreate(ini:string);
var
  OK : boolean;
  ImeIni : string;
begin
  inherited Create;
  try
    if ini='' then ImeIni := 'Vision.ini'
              else ImeIni := ini;

    InitParams(ImeIni);
    OK := CreateInterface;
    if not prm_tcpipMode then
    begin
      RegisterToVision;
      GetGroups;
    end
    else begin
      if OK then
        RegisterToVision;
    end;
  except
  end;
end;


destructor TVingCard.AutoDestroy;
begin
  try
    UnregisterFormVision;
    user.Destroy;
    data.Destroy;

    if not prm_tcpipMode then
      FreeLibrary(hPMSIfLib);

    inherited Destroy;
  except
  end;
end;

function TVingCard.IntToChar(const int: Integer): Char;
begin
  if (int < 0) or (int > 9) then Result:= 'X' else result:= IntToStr(int)[1];
end;

function TVingCard.GetCardID: String;
begin
  Result:= CID;
//  CID:='';
end;

//TCP/IP specific

function TVingCard.Connected: Boolean;
var i: Integer;
begin
  try
    if not connectedFlag then
    begin
      socket.Active:= True;
      i:=0;
      while not connectedFlag do
      begin
        if i<100 then
        begin
          Application.ProcessMessages;
          sleep(10);
        end else Exit;
        Inc(i);
      end;
    end;
    RegisterToVision;   //Odkomentiraj to èe se j epotrebno vedno registriraš ko se connecta
    result:= connectedFlag;
  except
    result:= false;
  end;
end;

function TVingCard.ConnectToServer: Boolean;
var i:Integer;
begin
  try
    Result:= False;
    tmrIdle := TTimer.Create(application);
    with tmrIdle do
    begin
      OnTimer:= timerEvent;
      interval:= _IDLE;
      Enabled:= True;
    end;
    socket:= TClientSocket.Create(application);
    with socket do
    begin
      OnConnect:= socketConnect;
      OnDisconnect:= socketDisconnect;
      OnError:= socketError;
      OnRead:= socketRead;
      OnWrite:= socketWrite;
      ClientType:= ctNonBlocking;
      Address:= prm_serverAddress;
      Port:= prm_serverPort;
      Active:= True;

      i:=0;
      while not Active do begin
        if i<100 then begin
          Application.ProcessMessages;
          sleep(10);
        end
        else
          Exit;
        Inc(i);
      end;

      Result:= True;
    end;
  except
     on E: Exception do begin
     Log('DecodeMessage:' + E.Message);
     end;
  end;
end;

procedure TVingCard.socketConnect(Sender: TObject; Socket: TCustomWinSocket);
begin
  connectedFlag:= true;
  tmrIdle.Enabled:= true;
  tmrIdle.Interval:= _IDLE;
end;

procedure TVingCard.socketDisconnect(Sender: TObject; Socket: TCustomWinSocket);
begin
  connectedFlag:= false;
  tmrIdle.Enabled:= False;
  tmrIdle.Interval:= _IDLE;
end;

procedure TVingCard.socketError(Sender: TObject; Socket: TCustomWinSocket; ErrorEvent: TErrorEvent; var ErrorCode: Integer);
begin
  connectedFlag:= false;
  tmrIdle.Enabled:= False;
  tmrIdle.Interval:= _IDLE;
end;

procedure TVingCard.socketRead(Sender: TObject; Socket: TCustomWinSocket);
var
  header:      SPMSifHdr;
  byteRet:     Array[0..sizeof(SPMSifVerifyKcdLclMsg) - 1] of Byte; //longest msg
  byteRetHdr:    Array[0..sizeof(SPMSifHdr) - 1] of Byte;
begin

  Socket.ReceiveBuf(byteRet, sizeof(SPMSifVerifyKcdLclMsg)); //Longest message possible
  Move(byteRet, byteRetHdr, sizeof(SPMSifHdr));              //Copy the header to the bytearray

  header := SPMSifHdr(ByteRetHdr);                           //and to a structure

  Case header.ui32Cmd of
    CMD_REGISTER:     ReceiveRegMsg(byteRet);
    CMD_UNREGISTER:   ReceiveUnregMsg(byteRet);
    CMD_ENCODEKCDLCL: ReceiveEncMsg(byteRet);
    CMD_ENCODEKCDRMT: ReceiveEncMsg(byteRet);
    CMD_RETURNKCDLCL: ReceiveRetMsg(byteRet);
    CMD_VERIFYKCDLCL: ReceiveVerifyMsg(byteRet);
    else
      DecodeMessage('X');
  end;
end;

procedure TVingCard.socketWrite(Sender: TObject; Socket: TCustomWinSocket);
begin
  tmrIdle.Interval:=_IDLE;
end;

function TVingCard.GetSize(TCmd: Longint): Integer;
begin

  Case TCmd of
    CMD_REGISTER:
      Result := sizeof(SPMSifRegisterMsg);
    CMD_UNREGISTER:
      Result:=sizeof(SPMSifUnregisterMsg);
    CMD_ENCODEKCDLCL:
      Result:=sizeof(SPMSifEncodeKcdLclMsg);
    CMD_ENCODEKCDRMT:
      Result:=sizeof(SPMSifEncodeKcdRmtMsg);
    CMD_RETURNKCDLCL:
      Result:=sizeof(SPMSifReturnKcdLclMsg);
    CMD_VERIFYKCDLCL:
      Result:=sizeof(SPMSifVerifyKcdLclMsg);
    Else
      Result:=sizeof(SPMSifHdr);
  end;
end;

procedure TVingCard.timerEvent(Sender: TObject);
begin
  socket.Active:= false;
  tmrIdle.Enabled:= False;
end;

procedure TVingCard.SetHeader(TCmd: Longint; var hdr: SPMSifHdr);
begin
  hdr.ui32Synch1 := $55555555;
  hdr.ui32Synch2 := $AAAAAAAA;
  hdr.ui16Version := 1;
  hdr.ui32Cmd := TCmd;
  hdr.ui32BodySize := GetSize(TCmd) - sizeof(SPMSifHdr);

end;

procedure TVingCard.ReceiveRegMsg(byteRetReg: Array of Byte);
var
  RegMsg:      SPMSifRegisterMsg;
begin
  Move(byteRetReg, RegMsg, sizeof(SPMSifRegisterMsg));   //copy the bytearray to a Reg structure
  //DecodeMessage(IntToChar(RegMsg.nRet));                   // The returned value
  DecodeMessage(AnsiChar(IntToChar(RegMsg.nRet)));                   // The returned value
end;

procedure TVingCard.ReceiveUnregMsg(byteRetUnreg: Array of Byte);
var
  UnregMsg:      SPMSifUnregisterMsg;
begin
  Move(byteRetUnreg, UnregMsg, sizeof(SPMSifUnregisterMsg));
  DecodeMessage(AnsiChar(IntToChar(UnRegMsg.nRet)));                   // The returned value
end;

procedure TVingCard.ReceiveEncMsg(byteRetEnc: Array of Byte);
var
  EncMsg:      SPMSifEncodeKcdLclMsg;
  pos, pos2, len: Integer;
  dta: AnsiString;

begin
  try
    pos:= 1;
    Move(byteRetEnc, EncMsg, sizeof(SPMSifEncodeKcdLclMsg));
    if prm_dumpData then
    begin
      Log('Incoming Data');
      Log('  Size:' + intToStr(sizeof(byteRetEnc)));
      Log('  Cmd + Data:' + PChar(@EncMsg.ff));
    end;
    if DecodeMessage(EncMsg.ff) then data.clear;

    //while not ((EncMsg.Dta[pos]=#30) and (EncMsg.Dta[pos+1]='M')) and (pos < Length(EncMsg.Dta)) do Inc(pos);
    while not ((EncMsg.Dta[pos]=#30) and (EncMsg.Dta[pos+1]=prm_serNumChar[1])) and (pos < Length(EncMsg.Dta)) do Inc(pos);
    pos2:= pos+2;
    while not ((EncMsg.Dta[pos2]=#30) or (EncMsg.Dta[pos2]=#00)) and (pos2 < Length(EncMsg.Dta)) do Inc(pos2);
    len:=pos2-pos-2;
    if len>0 then begin
      CID:= Copy(EncMsg.Dta,pos+3,pos2-pos-2);
      VC_KONEC := true;
    end
    else DecodeMessage('S');
  except
    DecodeMessage('s');
  end;

end;

procedure TVingCard.ReceiveRetMsg(byteRetRet: Array of Byte);
var
  RetMsg:      SPMSifReturnKcdLclMsg;
begin
  Move(byteRetRet, RetMsg, sizeof(SPMSifReturnKcdLclMsg));
  //ResultEdit.Text:=RetMsg.ff;
  //MainMemo.Text:=RetMsg.Dta;
end;

procedure TVingCard.ReceiveVerifyMsg(byteRetRet: Array of Byte);
var
  RetMsg:      SPMSifVerifyKcdLclMsg;
begin
  Move(byteRetRet, RetMsg, sizeof(SPMSifVerifyKcdLclMsg));
  //ResultEdit.Text:=RetMsg.ff + ' / ' + RetMsg.gg;
  //MainMemo.Text:=RetMsg.Dta;
end;

//***********************************

function TVingCard.Find(const data: string; const ch: Char): Integer;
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

function TVingCard.ParseStringToSL(const data: AnsiString; const dle1, dle2:AnsiChar): TStringList;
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


procedure TVingCard.Log(const data: String);
begin
  try
    AssignFile(logFile, 'VingCard.log');
    if FileExists('VingCard.log') then Append(logFile) else Rewrite(logFile);
    WriteLn(logFile, '*****  ' + FormatDateTime('d.m.yyyy  h:nn', Now) + '  *****' + CR + LF + data + CR + LF);
    CloseFile(logFile);
  except
  end;
end;

procedure TVingCard.Show(const data: String);
begin
  MessageDlg(data, mtInformation,[mbOK], 0);
end;


function TVingCard.InitParams(const fileName: String): Boolean;
var
  iniFileNAme: String;
begin
  try

    Log('Init');

    if (Pos('\',fileName)<>0) OR (Pos(':',fileName)<>0) then
      iniFileName:= fileName
    else
      iniFileName:= ExtractFilePath(Application.ExeName) + fileName;

    Result:= True;
    if IniFileName<>'' then
     with TIniFile.Create(iniFileName) do
     begin
       prm_checkForVision:=ReadBool('VINGCARD','Check for Vision', False);
       prm_visionPath:= ReadString('VINGCARD','Vision path','');
       prm_visionDll:= ReadString('VINGCARD','dll to load','PMSIF.DLL');
       prm_license:= ReadString('VINGCARD','License','');
       prm_appName:= ReadString('VINGCARD','Application name','');
       prm_sAddr:= ReadString('VINGCARD','Source address','');
       prm_dAddr:= ReadString('VINGCARD','Destination Address','');
       prm_debugVision:= ReadBool('VINGCARD','Debug Vision', False);
       prm_logErrors:= ReadBool('VINGCARD','Log errors', True);
       prm_dumpData:= ReadBool('VINGCARD','Dump Data', True);
       prm_showDataErrors:= ReadBool('VINGCARD','Show data errors', False);
       prm_showVCErrors:= ReadBool('VINGCARD','Show VingCard errors', True);
       prm_showVCConfirm:= ReadBool('VINGCARD','Show message when operation successful', False);
       prm_vc2100mode:= ReadBool('VINGCARD','VC2100 compatibility mode', False);
       prm_tcpIpMode:= ReadBool('VINGCARD','TCP/IP mode', False);
       prm_serverAddress:= ReadString('VINGCARD','Server Address','127.0.0.1');
       prm_serverPort:= ReadInteger('VINGCARD','Server Port', 3015);
       prm_serNumChar:= ReadString('VINGCARD','Serial number char', 'S');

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


function TVingCard.DecodeMessage(msg: AnsiChar): Boolean;
var errorMessage: String;
begin
  result:= false;
  try
    case msg of
      '0': errorMessage:= 'Konèano';
      '1': errorMessage:= 'Neznana napaka.';
      '2': errorMessage:= 'Neveljaven naslov.';
      '3': errorMessage:= 'Neznana komanda.';
      '4': errorMessage:= 'Nekdo drug manipulira z sobo.';
      '5': errorMessage:= 'Vision zeseden.';
      '6': errorMessage:= 'Limita kart za sobo je dosežena.';
      '7': errorMessage:= 'Kljuè že v uporabi.';
      '8': errorMessage:= 'Time out.';
      '9': errorMessage:= 'Soba ni zasedena.';
      'R': errorMessage:= 'Napaka v podatkih: SOBA';
      'D': errorMessage:= 'Napaka v CheckIn datumu.';
      'O': errorMessage:= 'Napaka v CheckOut datumu.';
      'T': errorMessage:= 'Nepravilen tip kartice.';
      'U': errorMessage:= 'Nepravilna skupina.';
      'X': errorMessage:= 'Nepravilen odgovor.';
      'C': errorMessage:= 'TCP/IP Connection not established.';
      'S': errorMessage:= 'Ni serijske številke kartice.';
      's': errorMessage:= 'Napaka pri pridobivanju serijske številke kartice.';
      'W': errorMessage:= 'Not supported.';

    end;

    if msg='0' then
    begin
      if prm_showVCConfirm then Show('VingCard: ' + errorMessage);
      result:= true;
      lastError:= '';
    end else
    begin
      if prm_showVCErrors then Show('VingCard: ' + errorMessage);
      if prm_logErrors then Log('VingCard: ' + errorMessage);

      lastError:= errorMessage;
    end;
  except
    on E: Exception do Log('DecodeMessage:' + E.Message);
  end;
end;


function TVingCard.CheckConstrains(const data: string): Boolean;
var
  i, len: Integer;
  msg: String;

  function Count: Integer;
  var
    j: Integer;
  begin
    result:= 0;
    try
      j:= 0;
      j:=j+1;  // brez te vrstice ne dela!!!
      while ((j< (len-i)) and not (data[i+j]=RS)) do Inc(j);
      result:= j-2;
    except
    on E: Exception do Log('CheckConstrains.Count:' + E.Message + CR + LF + ' Dump:' + data);
    end;
  end;

begin
  result:= False;
  try

    len:= Length(data);
    i:= 1;
    msg:= '';
    while (i<len) do
    begin
      if data[i]=RS then
       case data[i+1] of //check length of data
         'R': begin  //room name
                if Count > 7 then msg:= msg + 'Napaka: pridolgi podatki za: SOBA' + CR + LF;
                if Count < 1 then msg:= msg + 'Napaka: manjkajo podatki za: SOBA' + CR + LF;

              end;
         'L': begin //room list
                if Count > 23 then  msg:= msg + 'Napaka: pridolgi podatki za: ROOM LIST' + CR + LF;
                if Count < 1 then  msg:= msg + 'Napaka: manjkajo podatki za: ROOM LIST' + CR + LF;
              end;
         'T': begin //user type
                if Count > 15 then msg:= msg + 'Napaka: pridolgi podatki za: TIP KARTE' + CR + LF;
                if Count < 1 then msg:= msg + 'Napaka: manjkajo podatki za: TIP KARTE' + CR + LF;
              end;
         'U': begin //user group
                if Count > 15 then msg:= msg + 'Napaka: pridolgi podatki za: SKUPINA' + CR + LF;
                if Count < 1 then msg:= msg + 'Napaka: manjkajo podatki za: SKUPINA' + CR + LF;
              end;
         'F': begin //first name
                if Count > 15 then msg:= msg + 'Napaka: pridolgi podatki za: IME' + CR + LF;
                if Count < 1 then msg:= msg + 'Napaka: manjkajo podatki za: IME' + CR + LF;
              end;
         'N': begin //last name
                if Count > 15 then msg:= msg + 'Napaka: pridolgi podatki za: PRIIMEK' + CR + LF;
                if Count < 1 then msg:= msg + 'Napaka: manjkajo podatki za: PRIIMEK' + CR + LF;
              end;
         'C': if Count > 2 then //card copy
              begin
                msg:= msg + 'Napaka: pridolgi podatki za: KOPIJE' + CR + LF;
              end;
         '1': if Count > 76 then  //track1
              begin
                msg:= msg + 'Napaka: pridolgi podatki za: TRACK1' + CR + LF;
              end;
         '2': if Count > 37 then //tarck2
              begin
                msg:= msg + 'Napaka: pridolgi podatki za: TRACK2' + CR + LF;
              end;
         'P': begin //PMSId
                if Count > 15 then msg:= msg + 'Napaka: pridolgi podatki za: GOST ID' + CR + LF;
                if Count < 1 then msg:= msg + 'Napaka: manjkajo podatki za: GOST ID' + CR + LF;
              end;
         'I': if Count > 128 then //print information
              begin
                msg:= msg + 'Napaka: pridolgi podatki za: PRINT INFORMATION' + CR + LF;
              end;
         '?': if Count > 40 then // generic field
              begin
                msg:= msg + 'Napaka: pridolgi podatki za: GENERIC' + CR + LF;
              end;
      end;
      Inc(i);
    end;
    if msg>'' then //on error
    begin
      if prm_logErrors then Log(msg + CR + LF +'Dump:' + CR + LF + data );
      if prm_showDataErrors then Show(msg);
      result:=  False;
      lastError:= msg;
    end else result:= True;
  except
    on E: Exception do Log('CheckConstrains:' + E.Message + CR + LF + ' Dump:' + data);
  end;

end;


function TVingCard.BringVisionToFront: Boolean;
var
  wnd: Hwnd;
begin
  if not prm_tcpIpMode then
  begin
    try
      result:= True;
      wnd:= FindWindow('TApplication', 'Vision');
      if wnd <> 0 then SendMessage(wnd, WM_SYSCOMMAND, SC_RESTORE, 0)
      else result:= False;
    except
      result:= False;
    end;
  end else DecodeMessage('W');
end;


function TVingCard.MinimizeVision: Boolean;
var
  wnd: Hwnd;
begin
  if not prm_tcpIpMode then
  begin
    try
      result:= True;
      wnd:= FindWindow('TApplication', 'Vision');
      if wnd <> 0 then SendMessage(wnd, WM_SYSCOMMAND, SC_MINIMIZE, 0)
      else result:= False;
    except
      result:= False;
    end;
  end else DecodeMessage('W');
end;


function TVingCard.GetGroups: Boolean;
  var
    uGroups, uCards: PChar;
    size: Integer;
begin
  result:= False;
  try
    if not prm_tcpIpMode then
    begin
      PMSifGetUserGroups(nil, size);
      uGroups := AllocMem(size);
      PMSifGetUserGroups(uGroups, size);

      PMSifGetKeyCardTypes(nil, size);
      uCards := AllocMem(size);
      PMSifGetKeyCardTypes(uCards, size);

      skupine:= ParseStringToSL(String(uGroups),CR,LF);
      tipiKartic:= ParseStringToSL(String(uCards),CR,LF);


      result:= True;
    end else DecodeMessage('W');
  except
    on E: Exception do Log('GetGroups:' + E.Message);
  end;
end;


function TVingCard.GetAddresForWorkstation(const wsName: String): String;
var
  addr: PChar;
begin
  if not prm_tcpIpMode then
  begin
    try
      if not prm_tcpIpMode then
      begin
        addr := AllocMem(2);
        PMSifGetAddress(addr, PChar(wsName));
        result:= addr;
      end else DecodeMessage('W');
    except
      on E: Exception do Log('GetAddressForWorkstation:' + E.Message + CR + LF + ' Dump:' + wsName);
    end;
  end else DecodeMessage('W');
end;


function TVingCard.CreateInterface: Boolean;
var
  wnd: Hwnd;
  DirStr: string;
begin
  result:= False;
  try
    wnd:= FindWindow('TApplication', 'Vision');
    if (wnd <> 0) or (not prm_checkForVision) then
    begin
      Log('Create Interface');
      user:= TUser.Create;  // create object user
      data:= TData.Create;
      tipiKartic:= TStringList.Create;
      skupine:= TStringList.Create;

      kopije:= '';
      tipKarte:= '';
      skupina:= '';


      if prm_tcpIpMode then
      begin
        connectedFlag:= false;
        Log('TCP/IP mode');
        result := ConnectToServer;
      end
      else
      begin
        Log('dll mode');
        GetDir(0, DirStr);    // Save the current directory
        ChDir(prm_visionPath);
        hPMSIfLib := LoadLibrary(PChar(prm_visionDll));
        // := IntToStr(hPMSIfLib);
        if hPMSIfLib >= 32 then
        begin
          PMSifRegister := TPMSifRegister(GetProcAddress(hPMSIfLib, 'PMSifRegister'));
          PMSifUnregister := TPMSifUnregister(GetProcAddress(hPMSIfLib, 'PMSifUnregister'));
          PMSifEncodeKcdLcl := TPMSifEncodeKcdLcl(GetProcAddress(hPMSIfLib, 'PMSifEncodeKcdLcl'));
          PMSifEncodeKcdRmt := TPMSifEncodeKcdRmt(GetProcAddress(hPMSIfLib, 'PMSifEncodeKcdRmt'));
          {PMSifReturnKcdLcl := TPMSifReturnKcdLcl(GetProcAddress(hPMSIfLib, 'PMSifReturnKcdLcl'));}
          PMSifGetUserGroups := TPMSifGetUserGroups(GetProcAddress(hPMSIfLib, 'PMSifGetUserGroups'));
          PMSifGetKeyCardTypes := TPMSifGetKeyCardTypes(GetProcAddress(hPMSIfLib, 'PMSifGetKeycardTypes'));
          PMSifGetAddress := TPMSifGetAddress(GetProcAddress(hPMSIfLib, 'PMSifGetAddress'));
        end;
        ChDir(DirStr);        // Restore the current directory
        result:= True;
      end;
    end
    else MessageDlg('VingCard Vision ni zagnan.', mtError,[mbOK], 0);
  except
    on E: Exception do begin
    Log('Create Interface:' + E.Message);
    end;
  end;
end;


function TVingCard.RegisterToVision: Boolean;
var
  RegMsg: SPMSifRegisterMsg;
  byteMsg: Array[0..(sizeof(SPMSifRegisterMsg) - 1)] of byte;
begin
  Log('Register to VingCard');
  result:= false;
  if prm_tcpIpMode then
  begin
    if connectedFlag then
    begin

      FillChar(RegMsg, SizeOf(RegMsg), 0);
      SetHeader(CMD_REGISTER, RegMsg.hdr1);               //Set header information

      AnsiStrings.StrPCopy(RegMsg.szLicense, prm_license);           //build data to structure
      AnsiStrings.StrPCopy(RegMsg.szApplName, prm_appName);

      Move(RegMsg, byteMsg, sizeof(SPMSifRegisterMsg));   //copy structure to bytearray

      Socket.Socket.SendBuf(byteMsg, sizeof(SPMSifRegisterMsg));     //send the data
    end
    else begin
      DecodeMessage('C');
    end;
  end
  else begin
    try
      if PMSifRegister(PChar(prm_license), PChar(prm_appName)) = 0 then result:= true;
    except
      on E: Exception do Log('RegisterToVision:' + E.Message + CR + LF + ' Dump: Par1:' + prm_license + ' Par2:' +prm_appName);
    end;
  end;
end;


function TVingCard.UnregisterFormVision: Boolean;
var
  UnregMsg: SPMSifUnregisterMsg;
  byteMsg: Array[0..(sizeof(SPMSifUnregisterMsg) - 1)] of byte;
begin
  Log('UnRegister from VingCart');
  result:= false;
  if prm_tcpIpMode then
  begin
    if Connected then
    begin
      FillChar(UnregMsg, SizeOf(UnregMsg), 0);
      SetHeader(CMD_UNREGISTER, UnregMsg.hdr1);

      Move(UnregMsg, byteMsg, sizeof(SPMSifUnregisterMsg));   //copy structure to bytearray

      Socket.Socket.SendBuf(byteMsg, sizeof(SPMSifUnregisterMsg));  //send the bytearray
    end
    else DecodeMessage('C');


  end
  else begin
    try
      if PMSifUnRegister = 0 then result:= true;
    except
      on E: Exception do Log('UnregisterFromVision:' + E.Message);
    end;
  end;
end;


function TVingCard.CheckIn(const soba: AnsiString; const datumOd, datumDo: TDateTime; const ime, priimek, gostId: AnsiString) : Boolean;
var
  tmp, dta: AnsiString;
  cmd: AnsiChar;
  EncMsg: SPMSifEncodeKcdLclMsg;
  EncMsgR: SPMSifEncodeKcdRmtMsg;
  byteMsg: Array[0..(sizeof(SPMSifEncodeKcdLclMsg) + 100)] of byte;
  byteMsgR: Array[0..(sizeof(SPMSifEncodeKcdRmtMsg) + 100)] of byte;
//  byteMsg: Array[0..(sizeof(SPMSifEncodeKcdLclMsg) - 1)] of byte;
//  byteMsgR: Array[0..(sizeof(SPMSifEncodeKcdRmtMsg) - 1)] of byte;
begin
  result:= false;
  try
    if not prm_vc2100mode then
    begin
      cmd := 'I';
      if Find(soba,',')> -1 then tmp:= RS + 'L' + soba else tmp:= RS + 'R' + soba;
      tmp:= tmp + RS + 'T' + tipKarte
       + RS + 'D' + FormatDateTime('yyyymmddhhnn',datumOd)
       + RS + 'O' + FormatDateTime('yyyymmddhhnn',datumDo)
       + RS + 'U' + skupina
       + RS + 'N' + ime
       + RS + 'F' + priimek
       + RS + 'P' + gostId;

      //optional fields
      if kopije <> '' then tmp:= tmp + RS + AnsiChar('C') + kopije; // Track 1
      if data.track1 <> '' then tmp:= tmp + RS + '1' + data.track1; // Track 1
      if data.track2 <> '' then tmp:= tmp + RS + '2' + data.track2; // Track 2
      if data.printInfo <> '' then tmp:= tmp + RS + 'I' + data.printInfo; // Track 1
      if data.generic <> '' then tmp:= tmp + RS + '?' + data.generic; // Track 2
      if prm_tcpIpMode then tmp:= tmp + RS + 'S';
      //if prm_tcpIpMode then tmp:= tmp + RS + 'V';
    end else
    begin  //VC2100 mode
      cmd := 'A';
      tmp:= RS + 'R' + soba
       + RS + 'O' + FormatDateTime('yyyymmddhhnn',datumDo)
       + RS + 'U' + skupina;
      //optional fields
      if data.track2 <> '' then tmp:= tmp + RS + '2' + data.track2; // Track 2
    end;
    if CheckConstrains(tmp) then
    begin
      if prm_tcpIpMode then
      begin
        if Connected then
        begin
          if prm_dAddr = '' then
          begin //local
            FillChar(EncMsg, SizeOf(EncMsg), 0);
            SetHeader(CMD_ENCODEKCDLCL, EncMsg.hdr1);                 //Builds header
            EncMsg.ff := Cmd;
            AnsiStrings.StrPCopy(EncMsg.Dta, tmp);                             //copy tmpdta to dta
            EncMsg.Debug := prm_debugVision;
            AnsiStrings.StrPCopy(EncMsg.szOpID, user.Id);
            AnsiStrings.StrPCopy(EncMsg.szOpFirst, user.Name);
            AnsiStrings.StrPCopy(EncMsg.szOpLast, user.LastNAme);

            Move(EncMsg, byteMsg, sizeof(SPMSifEncodeKcdLclMsg));   //copy structure to bytearray
            if prm_dumpData then
            begin
              Log('Outgoing data');
              Log('  Size:' + intToStr(sizeof(byteMsg)));
              Log('  Cmd + Data:' + PChar(@EncMsg.ff));
              Log('  Header:' + PChar(@EncMsg.hdr1));
              Log('  Operator ID:' + PChar(@EncMsg.szOpId));
              Log('  Operator First Name:' + PChar(@EncMsg.szOpFirst));
              Log('  Operator Last Name:' + PChar(@EncMsg.szOpLast));
            end;
            Socket.Socket.SendBuf(byteMsg, sizeof(SPMSifEncodeKcdLclMsg));    //send the bytearray
          end else
          begin  //remote
            FillChar(EncMsgR, SizeOf(EncMsgR), 0);
            SetHeader(CMD_ENCODEKCDRMT, EncMsgR.hdr1);                 //Builds header
            EncMsgR.ff := Cmd;                                         // and the rest of the structure
            AnsiStrings.StrPCopy(EncMsgR.Dta, tmp);
            EncMsgR.Debug := prm_debugVision;
            AnsiStrings.StrPCopy(EncMsgR.szOpID, user.Id);
            AnsiStrings.StrPCopy(EncMsgR.szOpFirst, user.Name);
            AnsiStrings.StrPCopy(EncMsgR.szOpLast, user.LastNAme);
            AnsiStrings.StrPCopy(EncMsgR.dd, prm_dAddr);
            AnsiStrings.StrPCopy(EncMsgR.ss, prm_sAddr);

            Move(EncMsgR, byteMsgR, sizeof(SPMSifEncodeKcdRmtMsg));   //copy structure to bytearray
            if prm_dumpData then
            begin
              Log('Outgoing data');
              Log('  Size:' + intToStr(sizeof(byteMsgR)));
              Log('  Cmd + Data:' + PChar(@EncMsgR.ff));
              Log('  Header:' + PChar(@EncMsgR.hdr1));
              Log('  Operator ID:' + PChar(@EncMsgR.szOpId));
              Log('  Operator First Name:' + PChar(@EncMsgR.szOpFirst));
              Log('  Operator Last Name:' + PChar(@EncMsgR.szOpLast));
            end;
            Socket.Socket.SendBuf(byteMsgR, sizeof(SPMSifEncodeKcdRmtMsg));    //send the bytearray

          end;
        end else DecodeMessage('C');
      end else if prm_dAddr = '' then
       PMSifEncodeKcdLcl(cmd, PChar(tmp), prm_debugVision, PChar(user.Id), PChar(user.Name), PChar(user.LastName))
      else
       PMSifEncodeKcdRmt(cmd, PChar(tmp), PChar(prm_dAddr), PChar(prm_sAddr), prm_debugVision, PChar(user.Id), PChar(user.Name), PChar(user.LastName));

      if not prm_tcpIpMode then
      begin
        result:= DecodeMessage(cmd);
        if result = True then data.Clear; //clear data if command OK
      end
      else
        Result := true;
    end;

  except
    on E: Exception do Log('CheckIn:' + E.Message + CR + LF + ' Dump:' + tmp);
  end;
end;


function TVingCard.PreCheckIn(const soba: String; const datumOd, datumDo: TDateTime; const ime, priimek, gostId: String) : Boolean;  // CheckIn gosta
var
  tmp, dta: AnsiString;
  cmd: AnsiChar;
  EncMsg: SPMSifEncodeKcdLclMsg;
  EncMsgR: SPMSifEncodeKcdRmtMsg;
  byteMsg: Array[0..(sizeof(SPMSifEncodeKcdLclMsg) + 100)] of byte;
  byteMsgR: Array[0..(sizeof(SPMSifEncodeKcdRmtMsg) + 100)] of byte;
//  byteMsg: Array[0..(sizeof(SPMSifEncodeKcdLclMsg) - 1)] of byte;
//  byteMsgR: Array[0..(sizeof(SPMSifEncodeKcdRmtMsg) - 1)] of byte;
begin
  result:= false;
  try
    cmd := 'G';
    if Find(soba,',')> -1 then tmp:= RS + 'L' + soba else tmp:= RS + 'R' + soba;
    tmp:= tmp + RS + 'T' + tipKarte
     + RS + 'D' + FormatDateTime('yyyymmddhhnn',datumOd)
     + RS + 'O' + FormatDateTime('yyyymmddhhnn',datumDo)
     + RS + 'U' + skupina
     + RS + 'N' + ime
     + RS + 'F' + priimek
     + RS + 'P' + gostId;
    //optional fields
    if data.track1 <> '' then tmp:= tmp + RS + '1' + data.track1; // Track 1
    if data.track2 <> '' then tmp:= tmp + RS + '2' + data.track2; // Track 2
    if data.printInfo <> '' then tmp:= tmp + RS + 'I' + data.printInfo; // Track 1
    if data.generic <> '' then tmp:= tmp + RS + '?' + data.generic; // Track 2
    if prm_tcpIpMode then tmp:= tmp + RS + 'S';

    if CheckConstrains(tmp) then
    begin
      if prm_tcpIpMode then
      begin
        if Connected then
        begin
          if prm_dAddr = '' then
          begin //local
            FillChar(EncMsg, SizeOf(EncMsg), 0);
            SetHeader(CMD_ENCODEKCDLCL, EncMsg.hdr1);                 //Builds header
            EncMsg.ff := Cmd;                                         // and the rest of the structure
            AnsiStrings.StrPCopy(EncMsg.Dta, tmp);                             //copy tmpdta to dta
            EncMsg.Debug := prm_debugVision;
            AnsiStrings.StrPCopy(EncMsg.szOpID, user.Id);
            AnsiStrings.StrPCopy(EncMsg.szOpFirst, user.Name);
            AnsiStrings.StrPCopy(EncMsg.szOpLast, user.LastNAme);

            Move(EncMsg, byteMsg, sizeof(SPMSifEncodeKcdLclMsg));   //copy structure to bytearray
            if prm_dumpData then
            begin
              Log('Outgoing data');
              Log('  Size:' + intToStr(sizeof(byteMsg)));
              Log('  Cmd + Data:' + PChar(@EncMsg.ff));
              Log('  Header:' + PChar(@EncMsg.hdr1));
              Log('  Operator ID:' + PChar(@EncMsg.szOpId));
              Log('  Operator First Name:' + PChar(@EncMsg.szOpFirst));
              Log('  Operator Last Name:' + PChar(@EncMsg.szOpLast));
            end;
            Socket.Socket.SendBuf(byteMsg, sizeof(SPMSifEncodeKcdLclMsg));    //send the bytearray
          end else
          begin  //remote
            FillChar(EncMsgR, SizeOf(EncMsgR), 0);
            SetHeader(CMD_ENCODEKCDRMT, EncMsgR.hdr1);                 //Builds header
            EncMsgR.ff := Cmd;                                         // and the rest of the structure
            AnsiStrings.StrPCopy(EncMsgR.Dta, tmp);                             //copy tmpdta to dta
            EncMsgR.Debug := prm_debugVision;
            AnsiStrings.StrPCopy(EncMsgR.szOpID, user.Id);
            AnsiStrings.StrPCopy(EncMsgR.szOpFirst, user.Name);
            AnsiStrings.StrPCopy(EncMsgR.szOpLast, user.LastNAme);
            AnsiStrings.StrPCopy(EncMsgR.dd, prm_dAddr);
            AnsiStrings.StrPCopy(EncMsgR.ss, prm_sAddr);

            Move(EncMsgR, byteMsgR, sizeof(SPMSifEncodeKcdRmtMsg));   //copy structure to bytearray
            if prm_dumpData then
            begin
              Log('Outgoing data');
              Log('  Size:' + intToStr(sizeof(byteMsgR)));
              Log('  Cmd + Data:' + PChar(@EncMsgR.ff));
              Log('  Header:' + PChar(@EncMsgR.hdr1));
              Log('  Operator ID:' + PChar(@EncMsgR.szOpId));
              Log('  Operator First Name:' + PChar(@EncMsgR.szOpFirst));
              Log('  Operator Last Name:' + PChar(@EncMsgR.szOpLast));
            end;
            Socket.Socket.SendBuf(byteMsgR, sizeof(SPMSifEncodeKcdRmtMsg));    //send the bytearray
          end;
        end else DecodeMessage('C');
      end else if prm_dAddr = '' then
        PMSifEncodeKcdLcl(cmd, PChar(tmp), prm_debugVision, PChar(user.Id), PChar(user.Name), PChar(user.LastName))
      else
        PMSifEncodeKcdRmt(cmd, PChar(tmp), PChar(prm_dAddr), PChar(prm_sAddr), prm_debugVision, PChar(user.Id), PChar(user.Name), PChar(user.LastName));

      if not prm_tcpIpMode then
      begin
        result:= DecodeMessage(cmd);
        if result = True then data.Clear; //clear data if command OK
      end
      else
        Result := true;

    end;
  except
    on E: Exception do Log('PreCheckIn:' + E.Message + CR + LF + ' Dump:' + tmp);
  end;
end;


function TVingCard.CheckOut(const soba, gostId: String): Boolean;
var
  tmp, dta: AnsiString;
  cmd: AnsiChar;
  EncMsg: SPMSifEncodeKcdLclMsg;
  EncMsgR: SPMSifEncodeKcdRmtMsg;
  byteMsg: Array[0..(sizeof(SPMSifEncodeKcdLclMsg) + 100)] of byte;
  byteMsgR: Array[0..(sizeof(SPMSifEncodeKcdRmtMsg) + 100)] of byte;
//  byteMsg: Array[0..(sizeof(SPMSifEncodeKcdLclMsg) - 1)] of byte;
//  byteMsgR: Array[0..(sizeof(SPMSifEncodeKcdRmtMsg) - 1)] of byte;
begin
  result:= false;
  try
    cmd := 'B';
    if not prm_vc2100mode then
    begin
      tmp:= RS + 'R' + soba;
      tmp:= tmp + RS + 'T' + tipKarte;
      if gostId<>'' then
        tmp:= tmp + RS + 'P' + gostId;
    end else
    begin  // VC2100 mode
      tmp:= RS + 'R' + soba;
      tmp:= tmp + RS + 'T' + tipKarte;
    end;
    if CheckConstrains(tmp) then
    begin
      if prm_tcpIpMode then
      begin
        if Connected then
        begin
          if prm_dAddr = '' then
          begin //local
            FillChar(EncMsg, SizeOf(EncMsg), 0);
            SetHeader(CMD_ENCODEKCDLCL, EncMsg.hdr1);                 //Builds header
            EncMsg.ff := Cmd;                                         // and the rest of the structure
            AnsiStrings.StrPCopy(EncMsg.Dta, tmp);                             //copy tmpdta to dta
            EncMsg.Debug := prm_debugVision;
            AnsiStrings.StrPCopy(EncMsg.szOpID, user.Id);
            AnsiStrings.StrPCopy(EncMsg.szOpFirst, user.Name);
            AnsiStrings.StrPCopy(EncMsg.szOpLast, user.LastNAme);

            Move(EncMsg, byteMsg, sizeof(SPMSifEncodeKcdLclMsg));   //copy structure to bytearray
            if prm_dumpData then
            begin
              Log('Outgoing data');
                Log('  Size:' + intToStr(sizeof(byteMsg)));
                Log('  Cmd + Data:' + PChar(@EncMsg.ff));
                Log('  Header:' + PChar(@EncMsg.hdr1));
                Log('  Operator ID:' + PChar(@EncMsg.szOpId));
                Log('  Operator First Name:' + PChar(@EncMsg.szOpFirst));
                Log('  Operator Last Name:' + PChar(@EncMsg.szOpLast));
            end;
            Socket.Socket.SendBuf(byteMsg, sizeof(SPMSifEncodeKcdLclMsg));    //send the bytearray
          end else
          begin  //remote
            FillChar(EncMsgR, SizeOf(EncMsgR), 0);
            SetHeader(CMD_ENCODEKCDRMT, EncMsgR.hdr1);                 //Builds header
            EncMsgR.ff := Cmd;                                         // and the rest of the structure
            AnsiStrings.StrPCopy(EncMsgR.Dta, tmp);                             //copy tmpdta to dta
            EncMsgR.Debug := prm_debugVision;
            AnsiStrings.StrPCopy(EncMsgR.szOpID, user.Id);
            AnsiStrings.StrPCopy(EncMsgR.szOpFirst, user.Name);
            AnsiStrings.StrPCopy(EncMsgR.szOpLast, user.LastNAme);
            AnsiStrings.StrPCopy(EncMsgR.dd, prm_dAddr);
            AnsiStrings.StrPCopy(EncMsgR.ss, prm_sAddr);

            Move(EncMsgR, byteMsgR, sizeof(SPMSifEncodeKcdRmtMsg));   //copy structure to bytearray
            if prm_dumpData then
            begin
              Log('Outgoing data');
                Log('  Size:' + intToStr(sizeof(byteMsgR)));
                Log('  Cmd + Data:' + PChar(@EncMsgR.ff));
                Log('  Header:' + PChar(@EncMsgR.hdr1));
                Log('  Operator ID:' + PChar(@EncMsgR.szOpId));
                Log('  Operator First Name:' + PChar(@EncMsgR.szOpFirst));
                Log('  Operator Last Name:' + PChar(@EncMsgR.szOpLast));
            end;
            Socket.Socket.SendBuf(byteMsgR, sizeof(SPMSifEncodeKcdRmtMsg));    //send the bytearray
          end;
        end else DecodeMessage('C');
      end else if prm_dAddr = '' then
         PMSifEncodeKcdLcl(cmd, PChar(tmp), prm_debugVision, PChar(user.Id), PChar(user.Name), PChar(user.LastName))
      else
         PMSifEncodeKcdRmt(cmd, PChar(tmp), PChar(prm_dAddr), PChar(prm_sAddr), prm_debugVision, PChar(user.Id), PChar(user.Name), PChar(user.LastName));

      if not prm_tcpIpMode then begin
        result:= DecodeMessage(cmd);
        if result = True then data.Clear; //clear data if command OK
      end
      else
        Result := true;

    end;
  except
    on E: Exception do Log('CheckOut:' + E.Message + CR + LF + ' Dump:' + tmp);
  end;
end;


function TVingCard.ChangeGuestStatus(const gostId: String; const datumOd, datumDo: TDateTime; const ime, priimek: String) : Boolean;
var
  tmp, dta: AnsiString;
  cmd: AnsiChar;
  EncMsg: SPMSifEncodeKcdLclMsg;
  EncMsgR: SPMSifEncodeKcdRmtMsg;
  byteMsg: Array[0..(sizeof(SPMSifEncodeKcdLclMsg) + 100)] of byte;
  byteMsgR: Array[0..(sizeof(SPMSifEncodeKcdRmtMsg) + 100)] of byte;
//  byteMsg: Array[0..(sizeof(SPMSifEncodeKcdLclMsg) - 1)] of byte;
//  byteMsgR: Array[0..(sizeof(SPMSifEncodeKcdRmtMsg) - 1)] of byte;
begin
  result:= false;
  try
    cmd := 'C';
    tmp:= RS + 'P' + gostId
     + RS + 'T' + tipKarte
     + RS + 'D' + FormatDateTime('yyyymmddhhnn',datumOd)
     + RS + 'O' + FormatDateTime('yyyymmddhhnn',datumDo)
     + RS + 'U' + skupina
     + RS + 'N' + ime
     + RS + 'F' + priimek;
    //optional fields
    if data.track1 <> '' then tmp:= tmp + RS + '1' + data.track1; // Track 1
    if data.track2 <> '' then tmp:= tmp + RS + '2' + data.track2; // Track 2
    if data.printInfo <> '' then tmp:= tmp + RS + 'I' + data.printInfo; // Track 1
    if data.generic <> '' then tmp:= tmp + RS + '?' + data.generic; // Track 2
    if prm_tcpIpMode then tmp:= tmp + RS + 'S';

    if CheckConstrains(tmp) then
    begin
      if prm_tcpIpMode then
      begin
        if Connected then
        begin
          if prm_dAddr = '' then
          begin //local
            FillChar(EncMsg, SizeOf(EncMsg), 0);
            SetHeader(CMD_ENCODEKCDLCL, EncMsg.hdr1);                 //Builds header
            EncMsg.ff := Cmd;                                         // and the rest of the structure
            AnsiStrings.StrPCopy(EncMsg.Dta, tmp);                             //copy tmpdta to dta
            EncMsg.Debug := prm_debugVision;
            AnsiStrings.StrPCopy(EncMsg.szOpID, user.Id);
            AnsiStrings.StrPCopy(EncMsg.szOpFirst, user.Name);
            AnsiStrings.StrPCopy(EncMsg.szOpLast, user.LastNAme);

            Move(EncMsg, byteMsg, sizeof(SPMSifEncodeKcdLclMsg));   //copy structure to bytearray
            if prm_dumpData then
            begin
              Log('Outgoing data');
              Log('  Size:' + intToStr(sizeof(byteMsg)));
              Log('  Cmd + Data:' + PChar(@EncMsg.ff));
              Log('  Header:' + PChar(@EncMsg.hdr1));
              Log('  Operator ID:' + PChar(@EncMsg.szOpId));
              Log('  Operator First Name:' + PChar(@EncMsg.szOpFirst));
              Log('  Operator Last Name:' + PChar(@EncMsg.szOpLast));
            end;
            Socket.Socket.SendBuf(byteMsg, sizeof(SPMSifEncodeKcdLclMsg));    //send the bytearray
          end else
          begin  //remote
            FillChar(EncMsgR, SizeOf(EncMsgR), 0);
            SetHeader(CMD_ENCODEKCDRMT, EncMsgR.hdr1);                 //Builds header
            EncMsgR.ff := Cmd;                                         // and the rest of the structure
            AnsiStrings.StrPCopy(EncMsgR.Dta, tmp);                             //copy tmpdta to dta
            EncMsgR.Debug := prm_debugVision;
            AnsiStrings.StrPCopy(EncMsgR.szOpID, user.Id);
            AnsiStrings.StrPCopy(EncMsgR.szOpFirst, user.Name);
            AnsiStrings.StrPCopy(EncMsgR.szOpLast, user.LastNAme);
            AnsiStrings.StrPCopy(EncMsgR.dd, prm_dAddr);
            AnsiStrings.StrPCopy(EncMsgR.ss, prm_sAddr);

            Move(EncMsgR, byteMsgR, sizeof(SPMSifEncodeKcdRmtMsg));   //copy structure to bytearray
            if prm_dumpData then
            begin
              Log('Outgoing data');
              Log('  Size:' + intToStr(sizeof(byteMsgR)));
              Log('  Cmd + Data:' + PChar(@EncMsgR.ff));
              Log('  Header:' + PChar(@EncMsgR.hdr1));
              Log('  Operator ID:' + PChar(@EncMsgR.szOpId));
              Log('  Operator First Name:' + PChar(@EncMsgR.szOpFirst));
              Log('  Operator Last Name:' + PChar(@EncMsgR.szOpLast));
            end;
            Socket.Socket.SendBuf(byteMsgR, sizeof(SPMSifEncodeKcdRmtMsg));    //send the bytearray
          end;
        end else DecodeMessage('C');
      end else if prm_dAddr = '' then
       PMSifEncodeKcdLcl(cmd, PChar(tmp), prm_debugVision, PChar(user.Id), PChar(user.Name), PChar(user.LastName))
      else
       PMSifEncodeKcdRmt(cmd, PChar(tmp), PChar(prm_dAddr), PChar(prm_sAddr), prm_debugVision, PChar(user.Id), PChar(user.Name), PChar(user.LastName));

      if not prm_tcpIpMode then
      begin
        result:= DecodeMessage(cmd);
        if result = True then data.Clear; //clear data if command OK
      end;
    end;
  except
    on E: Exception do Log('ChangeGuestStatus:' + E.Message + CR + LF + ' Dump:' + tmp);
  end;
end;


function TVingCard.ReplaceCard(const gostId: String): Boolean;
var
  tmp, dta: AnsiString;
  cmd: AnsiChar;
  EncMsg: SPMSifEncodeKcdLclMsg;
  EncMsgR: SPMSifEncodeKcdRmtMsg;
  byteMsg: Array[0..(sizeof(SPMSifEncodeKcdLclMsg) + 100)] of byte;
  byteMsgR: Array[0..(sizeof(SPMSifEncodeKcdRmtMsg) + 100)] of byte;
//  byteMsg: Array[0..(sizeof(SPMSifEncodeKcdLclMsg) - 1)] of byte;
//  byteMsgR: Array[0..(sizeof(SPMSifEncodeKcdRmtMsg) - 1)] of byte;
begin
  result:= false;
  try
    cmd := 'D';
    tmp:= RS + 'P' + gostId;
    if prm_tcpIpMode then tmp:= tmp + RS + 'S';

    if CheckConstrains(tmp) then
    begin
      if prm_tcpIpMode then
      begin
        if Connected then
        begin
          if prm_dAddr = '' then
          begin //local
            FillChar(EncMsg, SizeOf(EncMsg), 0);
            SetHeader(CMD_ENCODEKCDLCL, EncMsg.hdr1);                 //Builds header
            EncMsg.ff := Cmd;                                         // and the rest of the structure
            AnsiStrings.StrPCopy(EncMsg.Dta, tmp);                             //copy tmpdta to dta
            EncMsg.Debug := prm_debugVision;
            AnsiStrings.StrPCopy(EncMsg.szOpID, user.Id);
            AnsiStrings.StrPCopy(EncMsg.szOpFirst, user.Name);
            AnsiStrings.StrPCopy(EncMsg.szOpLast, user.LastNAme);

            Move(EncMsg, byteMsg, sizeof(SPMSifEncodeKcdLclMsg));   //copy structure to bytearray
            if prm_dumpData then
            begin
              Log('Outgoing data');
              Log('  Size:' + intToStr(sizeof(byteMsg)));
              Log('  Cmd + Data:' + PChar(@EncMsg.ff));
              Log('  Header:' + PChar(@EncMsg.hdr1));
              Log('  Operator ID:' + PChar(@EncMsg.szOpId));
              Log('  Operator First Name:' + PChar(@EncMsg.szOpFirst));
              Log('  Operator Last Name:' + PChar(@EncMsg.szOpLast));
            end;
            Socket.Socket.SendBuf(byteMsg, sizeof(SPMSifEncodeKcdLclMsg));    //send the bytearray
          end else
          begin  //remote
            FillChar(EncMsgR, SizeOf(EncMsgR), 0);
            SetHeader(CMD_ENCODEKCDRMT, EncMsgR.hdr1);                 //Builds header
            EncMsgR.ff := Cmd;                                         // and the rest of the structure
            AnsiStrings.StrPCopy(EncMsgR.Dta, tmp);                             //copy tmpdta to dta
            EncMsgR.Debug := prm_debugVision;
            AnsiStrings.StrPCopy(EncMsgR.szOpID, user.Id);
            AnsiStrings.StrPCopy(EncMsgR.szOpFirst, user.Name);
            AnsiStrings.StrPCopy(EncMsgR.szOpLast, user.LastNAme);
            AnsiStrings.StrPCopy(EncMsgR.dd, prm_dAddr);
            AnsiStrings.StrPCopy(EncMsgR.ss, prm_sAddr);

            Move(EncMsgR, byteMsgR, sizeof(SPMSifEncodeKcdRmtMsg));   //copy structure to bytearray
            if prm_dumpData then
            begin
              Log('Outgoing data');
              Log('  Size:' + intToStr(sizeof(byteMsgR)));
              Log('  Cmd + Data:' + PChar(@EncMsgR.ff));
              Log('  Header:' + PChar(@EncMsgR.hdr1));
              Log('  Operator ID:' + PChar(@EncMsgR.szOpId));
              Log('  Operator First Name:' + PChar(@EncMsgR.szOpFirst));
              Log('  Operator Last Name:' + PChar(@EncMsgR.szOpLast));
            end;
            Socket.Socket.SendBuf(byteMsgR, sizeof(SPMSifEncodeKcdRmtMsg));    //send the bytearray
          end;
        end else DecodeMessage('C');
      end else if prm_dAddr = '' then
       PMSifEncodeKcdLcl(cmd, PChar(tmp), prm_debugVision, PChar(user.Id), PChar(user.Name), PChar(user.LastName))
      else
       PMSifEncodeKcdRmt(cmd, PChar(tmp), PChar(prm_dAddr), PChar(prm_sAddr), prm_debugVision, PChar(user.Id), PChar(user.Name), PChar(user.LastName));

      if prm_tcpIpMode then result:= DecodeMessage(cmd);
    end;
  except
    on E: Exception do Log('ReplaceCard:' + E.Message + CR + LF + ' Dump:' + tmp);
  end;
end;


function TVingCard.AddGuest(const soba: String; const datumOd, datumDo: TDateTime; const ime, priimek, gostId: String) : Boolean;  // dodaj gosta
var
  tmp, dta: AnsiString;
  cmd: AnsiChar;
  EncMsg: SPMSifEncodeKcdLclMsg;
  EncMsgR: SPMSifEncodeKcdRmtMsg;
  byteMsg: Array[0..(sizeof(SPMSifEncodeKcdLclMsg) + 100)] of byte;
  byteMsgR: Array[0..(sizeof(SPMSifEncodeKcdRmtMsg) + 100)] of byte;
//  byteMsg: Array[0..(sizeof(SPMSifEncodeKcdLclMsg) - 1)] of byte;
//  byteMsgR: Array[0..(sizeof(SPMSifEncodeKcdRmtMsg) - 1)] of byte;
begin
  result:= false;
  try
    cmd:= 'H';
    if Find(soba,',')> -1 then tmp:= RS + 'L' + soba else tmp:= RS + 'R' + soba;
    tmp:= tmp + RS + 'T' + tipKarte
     + RS + 'D' + FormatDateTime('yyyymmddhhnn',datumOd)
     + RS + 'O' + FormatDateTime('yyyymmddhhnn',datumDo)
     + RS + 'U' + skupina
     + RS + 'N' + ime
     + RS + 'F' + priimek
     + RS + 'P' + gostId;
    //optional fields
    if data.track1 <> '' then tmp:= tmp + RS + '1' + data.track1; // Track 1
    if data.track2 <> '' then tmp:= tmp + RS + '2' + data.track2; // Track 2
    if data.printInfo <> '' then tmp:= tmp + RS + 'I' + data.printInfo; // Track 1
    if data.generic <> '' then tmp:= tmp + RS + '?' + data.generic; // Track 2
    if prm_tcpIpMode then tmp:= tmp + RS + 'S';

    if CheckConstrains(tmp) then
    begin
      if prm_tcpIpMode then
      begin
        if Connected then
        begin
          if prm_dAddr = '' then
          begin //local
            FillChar(EncMsg, SizeOf(EncMsg), 0);
            SetHeader(CMD_ENCODEKCDLCL, EncMsg.hdr1);                 //Builds header
            EncMsg.ff := Cmd;                                         // and the rest of the structure
            AnsiStrings.StrPCopy(EncMsg.Dta, tmp);                             //copy tmpdta to dta
            EncMsg.Debug := prm_debugVision;
            AnsiStrings.StrPCopy(EncMsg.szOpID, user.Id);
            AnsiStrings.StrPCopy(EncMsg.szOpFirst, user.Name);
            AnsiStrings.StrPCopy(EncMsg.szOpLast, user.LastNAme);

            Move(EncMsg, byteMsg, sizeof(SPMSifEncodeKcdLclMsg));   //copy structure to bytearray
            if prm_dumpData then
            begin
              Log('Outgoing data');
              Log('  Size:' + intToStr(sizeof(byteMsg)));
              Log('  Cmd + Data:' + PChar(@EncMsg.ff));
              Log('  Header:' + PChar(@EncMsg.hdr1));
              Log('  Operator ID:' + PChar(@EncMsg.szOpId));
              Log('  Operator First Name:' + PChar(@EncMsg.szOpFirst));
              Log('  Operator Last Name:' + PChar(@EncMsg.szOpLast));
            end;
            Socket.Socket.SendBuf(byteMsg, sizeof(SPMSifEncodeKcdLclMsg));    //send the bytearray
          end else
          begin  //remote
            FillChar(EncMsgR, SizeOf(EncMsgR), 0);
            SetHeader(CMD_ENCODEKCDRMT, EncMsgR.hdr1);                 //Builds header
            EncMsgR.ff := Cmd;                                         // and the rest of the structure
            AnsiStrings.StrPCopy(EncMsgR.Dta, tmp);                             //copy tmpdta to dta
            EncMsgR.Debug := prm_debugVision;
            AnsiStrings.StrPCopy(EncMsgR.szOpID, user.Id);
            AnsiStrings.StrPCopy(EncMsgR.szOpFirst, user.Name);
            AnsiStrings.StrPCopy(EncMsgR.szOpLast, user.LastNAme);
            AnsiStrings.StrPCopy(EncMsgR.dd, prm_dAddr);
            AnsiStrings.StrPCopy(EncMsgR.ss, prm_sAddr);

            Move(EncMsgR, byteMsgR, sizeof(SPMSifEncodeKcdRmtMsg));   //copy structure to bytearray
            if prm_dumpData then
            begin
              Log('Outgoing data');
              Log('  Size:' + intToStr(sizeof(byteMsgR)));
              Log('  Cmd + Data:' + PChar(@EncMsgR.ff));
              Log('  Header:' + PChar(@EncMsgR.hdr1));
              Log('  Operator ID:' + PChar(@EncMsgR.szOpId));
              Log('  Operator First Name:' + PChar(@EncMsgR.szOpFirst));
              Log('  Operator Last Name:' + PChar(@EncMsgR.szOpLast));
            end;
            Socket.Socket.SendBuf(byteMsgR, sizeof(SPMSifEncodeKcdRmtMsg));    //send the bytearray
          end;
        end else DecodeMessage('C');
      end else if prm_dAddr = '' then
       PMSifEncodeKcdLcl(cmd, PChar(tmp), prm_debugVision, PChar(user.Id), PChar(user.Name), PChar(user.LastName))
      else
       PMSifEncodeKcdRmt(cmd, PChar(tmp), PChar(prm_dAddr), PChar(prm_sAddr), prm_debugVision, PChar(user.Id), PChar(user.Name), PChar(user.LastName));

      if not prm_tcpIpMode then
      begin
        result:= DecodeMessage(cmd);
        if result = True then data.Clear; //clear data if command OK
      end
      else
        Result := true;

    end;
  except
    on E: Exception do Log('AddGuest:' + E.Message + CR + LF + ' Dump:' + tmp);
  end;
end;


function TVingCard.WriteCard: Boolean;
var
  tmp, dta: AnsiString;
  cmd: AnsiChar;
  EncMsg: SPMSifEncodeKcdLclMsg;
  EncMsgR: SPMSifEncodeKcdRmtMsg;
  byteMsg: Array[0..(sizeof(SPMSifEncodeKcdLclMsg) + 100)] of byte;
  byteMsgR: Array[0..(sizeof(SPMSifEncodeKcdRmtMsg) + 100)] of byte;
//  byteMsg: Array[0..(sizeof(SPMSifEncodeKcdLclMsg) - 1)] of byte;
//  byteMsgR: Array[0..(sizeof(SPMSifEncodeKcdRmtMsg) - 1)] of byte;
begin
  result:= false;
  try
    cmd:= 'W';
    tmp:= '';
    if data.track1 <> '' then tmp:= tmp + RS + '1' + data.track1; // Track 1
    if data.track2 <> '' then tmp:= tmp + RS + '2' + data.track2; // Track 2
    if data.printInfo <> '' then tmp:= tmp + RS + 'I' + data.printInfo; // Track 1
    if data.generic <> '' then tmp:= tmp + RS + '?' + data.generic; // Track 2
    if tmp<>'' then
    if CheckConstrains(tmp) then
    begin
      if prm_tcpIpMode then
      begin
        if Connected then
        begin
          if prm_dAddr = '' then
          begin //local
            FillChar(EncMsg, SizeOf(EncMsg), 0);
            SetHeader(CMD_ENCODEKCDLCL, EncMsg.hdr1);                 //Builds header
            EncMsg.ff := Cmd;                                         // and the rest of the structure
            AnsiStrings.StrPCopy(EncMsg.Dta, tmp);                             //copy tmpdta to dta
            EncMsg.Debug := prm_debugVision;
            AnsiStrings.StrPCopy(EncMsg.szOpID, user.Id);
            AnsiStrings.StrPCopy(EncMsg.szOpFirst, user.Name);
            AnsiStrings.StrPCopy(EncMsg.szOpLast, user.LastNAme);

            Move(EncMsg, byteMsg, sizeof(SPMSifEncodeKcdLclMsg));   //copy structure to bytearray
            if prm_dumpData then
            begin
             Log('Outgoing data');
              Log('  Size:' + intToStr(sizeof(byteMsg)));
              Log('  Cmd + Data:' + PChar(@EncMsg.ff));
              Log('  Header:' + PChar(@EncMsg.hdr1));
              Log('  Operator ID:' + PChar(@EncMsg.szOpId));
              Log('  Operator First Name:' + PChar(@EncMsg.szOpFirst));
              Log('  Operator Last Name:' + PChar(@EncMsg.szOpLast));
            end;
            Socket.Socket.SendBuf(byteMsg, sizeof(SPMSifEncodeKcdLclMsg));    //send the bytearray
          end else
          begin  //remote
            FillChar(EncMsgR, SizeOf(EncMsgR), 0);
            SetHeader(CMD_ENCODEKCDRMT, EncMsgR.hdr1);                 //Builds header
            EncMsgR.ff := Cmd;                                         // and the rest of the structure
            AnsiStrings.StrPCopy(EncMsgR.Dta, tmp);                             //copy tmpdta to dta
            EncMsgR.Debug := prm_debugVision;
            AnsiStrings.StrPCopy(EncMsgR.szOpID, user.Id);
            AnsiStrings.StrPCopy(EncMsgR.szOpFirst, user.Name);
            AnsiStrings.StrPCopy(EncMsgR.szOpLast, user.LastNAme);
            AnsiStrings.StrPCopy(EncMsgR.dd, prm_dAddr);
            AnsiStrings.StrPCopy(EncMsgR.ss, prm_sAddr);

            Move(EncMsgR, byteMsgR, sizeof(SPMSifEncodeKcdRmtMsg));   //copy structure to bytearray
            if prm_dumpData then
            begin
              Log('Outgoing data');
              Log('  Size:' + intToStr(sizeof(byteMsgR)));
              Log('  Cmd + Data:' + PChar(@EncMsgR.ff));
              Log('  Header:' + PChar(@EncMsgR.hdr1));
              Log('  Operator ID:' + PChar(@EncMsgR.szOpId));
              Log('  Operator First Name:' + PChar(@EncMsgR.szOpFirst));
              Log('  Operator Last Name:' + PChar(@EncMsgR.szOpLast));
            end;
            Socket.Socket.SendBuf(byteMsgR, sizeof(SPMSifEncodeKcdRmtMsg));    //send the bytearray
          end;
        end else DecodeMessage('C');
      end else if prm_dAddr = '' then
       PMSifEncodeKcdLcl(cmd, PChar(tmp), prm_debugVision, PChar(user.Id), PChar(user.Name), PChar(user.LastName))
      else
       PMSifEncodeKcdRmt(cmd, PChar(tmp), PChar(prm_dAddr), PChar(prm_sAddr), prm_debugVision, PChar(user.Id), PChar(user.Name), PChar(user.LastName));

      if not prm_tcpIpMode then result:= DecodeMessage(cmd);

    end;
  except
    on E: Exception do Log('WriteCard:' + E.Message + CR + LF + ' Dump:' + tmp);
  end;
end;



end.
