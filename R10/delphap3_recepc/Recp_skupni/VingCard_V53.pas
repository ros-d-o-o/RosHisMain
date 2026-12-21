// Interface za VingCard Vision 5.0
// Copyright ROS d.o.o.
// v1.0
// 5.12.2005
// Janko Horvat


unit VingCard;

interface

  uses Windows, Classes;

  type
    TUser = class
    private
      userId: String;
      userName: String;
      userLName: String;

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
      track1: String;
      track2: String;
      generic: String;
      printInfo: String;

    end;

    type
    TVingCard = class

    private

      function DecodeMessage(msg: Char): Boolean;
      function CheckConstrains(const data: String): Boolean;
      procedure Log(const data: String);
      procedure Show(const data: String);
      function ParseStringToSL(const data: string; const dle1, dle2:char): TStringList;
      function Find(const data: string; const ch: Char): Integer;

    public
      user: TUser;
      data: TData;
      skupine, tipiKartic: TStringList;
      skupina, tipKarte, kopije: String;
      lastError: String;


      function InitParams(const fileName: String): Boolean;

      function CreateInterface: Boolean; // prvo poklicati da naloži dll in naredi handle

      function RegisterToVision: Boolean; // poklicati enkart preden zaèneš delat z karticami ( z ustrezno licenco)
      function UnregisterFormVision: Boolean; // ko veè ne rabiš vision-a
      function BringVisionToFront: Boolean; // prikaže Vision aplikacijo
      function MinimizeVision: Boolean; // skrije Vision aplikacijo
      function CheckIn(const soba: String; const datumDo: TDateTime; const ime, priimek, gostId: String) : Boolean;  // CheckIn gosta
      function CheckOut(const soba, gostId: String): Boolean;
      function ChangeGuestStatus(const soba: String; const datumOd, datumDo: TDateTime; const ime, priimek, gostId: String) : Boolean;
      function ReplaceCard(const gostId: String): Boolean;
      function PreCheckIn(const soba: String; const datumOd, datumDo: TDateTime; const ime, priimek, gostId: String) : Boolean;  // PreCheckIn gosta
      function AddGuest(const soba: String; const datumOd, datumDo: TDateTime; const ime, priimek, gostId: String) : Boolean;  // dodaj gosta
      function WriteCard: Boolean;

      function GetGroups: Boolean;
      function GetAddresForWorkstation(const wsName: String): String;  //vrne naslov za doloèeno ime


      constructor AutoCreate;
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
      procedure(var ff: char; Dta: PChar; Dbg: boolean; szOpID, szOpFirst,szOpLast: PChar); stdcall;

    TPMSifEncodeKcdRmt =
      procedure(var ff: char; Dta: PChar; dd, ss: PChar; Dbg: boolean; szOpID, szOpFirst,szOpLast: PChar); stdcall;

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

    prm_visionPath, prm_visionDll, prm_license, prm_appName, prm_dAddr, prm_sAddr: String;
    prm_debugVision, prm_logErrors, prm_showDataErrors, prm_showVCErrors, prm_showVCConfirm, prm_vc2100mode: Boolean;
    logFile: TextFile;

  const
    RS = #$1E;
    CR = #$0D;
    LF = #$0A;

// Code start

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

constructor TVingCard.AutoCreate;
begin
  inherited Create;
  try
    InitParams('Vision.ini');
    CreateInterface;
    RegisterToVision;
    GetGroups;
  except
  end;
end;


destructor TVingCard.AutoDestroy;
begin
  try
    UnregisterFormVision;
    user.Destroy;
    data.Destroy;
    FreeLibrary(hPMSIfLib);
    inherited Destroy;
  except
  end;
end;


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

function TVingCard.ParseStringToSL(const data: string; const dle1, dle2:char): TStringList;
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

    iniFileName:= ExtractFilePath(Application.ExeName) + fileName;
    Result:= True;
    if IniFileName<>'' then
     with TIniFile.Create(iniFileName) do
     begin
       prm_visionPath:= ReadString('VINGCARD','Vision path','');
       prm_visionDll:= ReadString('VINGCARD','dll to load','PMSIF.DLL');
       prm_license:= ReadString('VINGCARD','License','');
       prm_appName:= ReadString('VINGCARD','Application name','');
       prm_sAddr:= ReadString('VINGCARD','Source address','');
       prm_dAddr:= ReadString('VINGCARD','Destination Address','');
       prm_debugVision:= ReadBool('VINGCARD','Debug Vision', False);
       prm_logErrors:= ReadBool('VINGCARD','Log errors', True);
       prm_showDataErrors:= ReadBool('VINGCARD','Show data errors', False);
       prm_showVCErrors:= ReadBool('VINGCARD','Show VingCard errors', True);
       prm_showVCConfirm:= ReadBool('VINGCARD','Show message when operation successful', False);
       prm_vc2100mode:= ReadBool('VINGCARD','VC2100 compatibility mode', False);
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


function TVingCard.DecodeMessage(msg: Char): Boolean;
var errorMessage: String;
begin
  result:= false;
  try
    case msg of
      '0': errorMessage:= 'Konèano';
      '1': errorMessage:= 'Neznana napaka.';
      '2': errorMessage:= 'Neveljaven naslov.';
      '3': errorMessage:= 'Neznana komanda.';
      '4': errorMessage:= 'Nekdo drug manipulira s sobo.';
      '5': errorMessage:= 'Vision zeseden.';
      '6': errorMessage:= 'Limita kart za sobo je dosežena.';
      '7': errorMessage:= 'Kljuè že v uporabi.';
      '8': errorMessage:= 'Time out.';
      '9': errorMessage:= 'Soba ni zasedena.';
      'R': errorMessage:= 'Napaka v podatkih: SOBA';
      'D': errorMessage:= 'Napaka v ChekIn datumu.';
      'O': errorMessage:= 'Napaka v ChekOut datumu.';
      'T': errorMessage:= 'Nepravilen tip kartice.';
      'U': errorMessage:= 'Nepravilna skupina.';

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


function TVingCard.CheckConstrains(const data: String): Boolean;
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
  try
    result:= True;
    wnd:= FindWindow('TApplication', 'Vision');
    if wnd <> 0 then SendMessage(wnd, WM_SYSCOMMAND, SC_RESTORE, 0)
    else result:= False;
  except
    result:= False;
  end;
end;


function TVingCard.MinimizeVision: Boolean;
var
  wnd: Hwnd;
begin
  try
    result:= True;
    wnd:= FindWindow('TApplication', 'Vision');
    if wnd <> 0 then SendMessage(wnd, WM_SYSCOMMAND, SC_MINIMIZE, 0)
    else result:= False;
  except
    result:= False;
  end;
end;


function TVingCard.GetGroups: Boolean;
  var
    uGroups, uCards: PChar;
    size: Integer;
begin
  result:= False;
  try
    PMSifGetUserGroups(nil, size);
    uGroups := AllocMem(size);
    PMSifGetUserGroups(uGroups, size);

    PMSifGetKeyCardTypes(nil, size);
    uCards := AllocMem(size);
    PMSifGetKeyCardTypes(uCards, size);

    skupine:= ParseStringToSL(String(uGroups),CR,LF);
    tipiKartic:= ParseStringToSL(String(uCards),CR,LF);
    
    
    result:= True;
  except
    on E: Exception do Log('GetGroups:' + E.Message);
  end;
end;


function TVingCard.GetAddresForWorkstation(const wsName: String): String;
var
  addr: PChar;
begin
  try
    addr := AllocMem(2);
    PMSifGetAddress(addr, PChar(wsName));
    result:= addr;
  except
    on E: Exception do Log('GetAddressForWorkstation:' + E.Message + CR + LF + ' Dump:' + wsName);
  end;
end;


function TVingCard.CreateInterface: Boolean;
var
  wnd: Hwnd;
  DirStr: string;
begin
  result:= False;
  try
    wnd:= FindWindow('TApplication', 'Vision');
    if wnd <> 0 then
    begin
      Log('Create Interface');
      user:= TUser.Create;  // create object user
      data:= TData.Create;
      tipiKartic:= TStringList.Create;
      skupine:= TStringList.Create;

      kopije:= '';
      tipKarte:= '';
      skupina:= '';



      GetDir(0, DirStr);    // Save the current directory
      ChDir(prm_visionPath);
      hPMSIfLib := LoadLibrary(PChar(prm_visionDll));
      // := IntToStr(hPMSIfLib);
      if hPMSIfLib <> 0 then
      begin
        @PMSifRegister := GetProcAddress(hPMSIfLib, 'PMSifRegister');
        @PMSifUnregister := GetProcAddress(hPMSIfLib, 'PMSifUnregister');
        @PMSifEncodeKcdLcl := GetProcAddress(hPMSIfLib, 'PMSifEncodeKcdLcl');
        @PMSifEncodeKcdRmt := GetProcAddress(hPMSIfLib, 'PMSifEncodeKcdRmt');
        {PMSifReturnKcdLcl := TPMSifReturnKcdLcl(GetProcAddress(hPMSIfLib, 'PMSifReturnKcdLcl'));}
        @PMSifGetUserGroups := GetProcAddress(hPMSIfLib, 'PMSifGetUserGroups');
        @PMSifGetKeyCardTypes := GetProcAddress(hPMSIfLib, 'PMSifGetKeycardTypes');
        @PMSifGetAddress := GetProcAddress(hPMSIfLib, 'PMSifGetAddress');
(*        PMSifRegister := TPMSifRegister(GetProcAddress(hPMSIfLib, 'PMSifRegister'));
        PMSifUnregister := TPMSifUnregister(GetProcAddress(hPMSIfLib, 'PMSifUnregister'));
        PMSifEncodeKcdLcl := TPMSifEncodeKcdLcl(GetProcAddress(hPMSIfLib, 'PMSifEncodeKcdLcl'));
        PMSifEncodeKcdRmt := TPMSifEncodeKcdRmt(GetProcAddress(hPMSIfLib, 'PMSifEncodeKcdRmt'));
        {PMSifReturnKcdLcl := TPMSifReturnKcdLcl(GetProcAddress(hPMSIfLib, 'PMSifReturnKcdLcl'));}
        PMSifGetUserGroups := TPMSifGetUserGroups(GetProcAddress(hPMSIfLib, 'PMSifGetUserGroups'));
        PMSifGetKeyCardTypes := TPMSifGetKeyCardTypes(GetProcAddress(hPMSIfLib, 'PMSifGetKeycardTypes'));
        PMSifGetAddress := TPMSifGetAddress(GetProcAddress(hPMSIfLib, 'PMSifGetAddress'));*)
      end;
      ChDir(DirStr);        // Restore the current directory
      result:= True;
    end
    else MessageDlg('VingCard Vision ni zagnan.', mtError,[mbOK], 0);
  except
    on E: Exception do Log('Create Interface:' + E.Message);
  end;
end;


function TVingCard.RegisterToVision: Boolean;
begin
  Log('Register to VingCard');
  result:= false;
  try
    if PMSifRegister(PChar(prm_license), PChar(prm_appName)) = 0 then result:= true;
  except
    on E: Exception do Log('RegisterToVision:' + E.Message + CR + LF + ' Dump: Par1:' + prm_license + ' Par2:' +prm_appName);
  end;
end;


function TVingCard.UnregisterFormVision: Boolean;
begin
  Log('UnRegister from VingCart');
  result:= false;
  try
    if PMSifUnRegister = 0 then result:= true;
  except
    on E: Exception do Log('UnregisterFromVision:' + E.Message);
  end;
end;


function TVingCard.CheckIn(const soba: String; const datumDo: TDateTime; const ime, priimek, gostId: String) : Boolean;
var
  tmp: string;
  cmd: char;
begin
  result:= false;
  try
    if not prm_vc2100mode then
    begin
      cmd := 'I';
      if Find(soba,',')> -1 then tmp:= RS + 'L' + soba else tmp:= RS + 'R' + soba;
      tmp:= tmp + RS + 'T' + tipKarte
       + RS + 'D' + FormatDateTime('yyyymmddhhnn',Now)
       + RS + 'O' + FormatDateTime('yyyymmddhhnn',datumDo)
       + RS + 'U' + skupina
       + RS + 'N' + ime
       + RS + 'F' + priimek
       + RS + 'P' + gostId;
      //optional fields
      if kopije <> '' then tmp:= tmp + RS + 'C' + kopije; // Track 1
      if data.track1 <> '' then tmp:= tmp + RS + '1' + data.track1; // Track 1
      if data.track2 <> '' then tmp:= tmp + RS + '2' + data.track2; // Track 2
      if data.printInfo <> '' then tmp:= tmp + RS + 'I' + data.printInfo; // Track 1
      if data.generic <> '' then tmp:= tmp + RS + '?' + data.generic; // Track 2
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
      if prm_dAddr = '' then
       PMSifEncodeKcdLcl(cmd, PChar(tmp), prm_debugVision, PChar(user.Id), PChar(user.Name), PChar(user.LastName))
      else
       PMSifEncodeKcdRmt(cmd, PChar(tmp), PChar(prm_dAddr), PChar(prm_sAddr), prm_debugVision, PChar(user.Id), PChar(user.Name), PChar(user.LastName));

      result:= DecodeMessage(cmd);
      if result = True then data.Clear; //clear data if command OK
    end;

  except
    on E: Exception do Log('CheckIn:' + E.Message + CR + LF + ' Dump:' + tmp);
  end;
end;


function TVingCard.PreCheckIn(const soba: String; const datumOd, datumDo: TDateTime; const ime, priimek, gostId: String) : Boolean;  // CheckIn gosta
var
  tmp: string;
  cmd: char;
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

    if CheckConstrains(tmp) then
    begin
      if prm_dAddr = '' then
       PMSifEncodeKcdLcl(cmd, PChar(tmp), prm_debugVision, PChar(user.Id), PChar(user.Name), PChar(user.LastName))
      else
       PMSifEncodeKcdRmt(cmd, PChar(tmp), PChar(prm_dAddr), PChar(prm_sAddr), prm_debugVision, PChar(user.Id), PChar(user.Name), PChar(user.LastName));

      result:= DecodeMessage(cmd);
      if result = True then data.Clear; //clear data if command OK
    end;
  except
    on E: Exception do Log('PreCheckIn:' + E.Message + CR + LF + ' Dump:' + tmp);
  end;
end;


function TVingCard.CheckOut(const soba, gostId: String): Boolean;
var
  tmp: string;
  cmd: char;
begin
  result:= false;
  try
    cmd := 'B';
    if not prm_vc2100mode then
    begin
      tmp:= RS + 'R' + soba
       + RS + 'P' + gostId;
    end else
    begin  // VC2100 mode
      tmp:= RS + 'R' + soba;
    end;
    if CheckConstrains(tmp) then
    begin
      if prm_dAddr = '' then
       PMSifEncodeKcdLcl(cmd, PChar(tmp), prm_debugVision, PChar(user.Id), PChar(user.Name), PChar(user.LastName))
      else
       PMSifEncodeKcdRmt(cmd, PChar(tmp), PChar(prm_dAddr), PChar(prm_sAddr), prm_debugVision, PChar(user.Id), PChar(user.Name), PChar(user.LastName));

      result:= DecodeMessage(cmd);

    end;
  except
    on E: Exception do Log('CheckOut:' + E.Message + CR + LF + ' Dump:' + tmp);
  end;
end;

function TVingCard.ChangeGuestStatus(const soba: String; const datumOd, datumDo: TDateTime; const ime, priimek, gostId: String) : Boolean;
var
  tmp: string;
  cmd: char;
begin
  result:= false;
  try
    cmd := 'C';

    if Find(soba,',')> -1 then tmp:= RS + 'L' + soba else tmp:= RS + 'R' + soba;
    tmp:= tmp + RS + 'T' + tipKarte
       + RS + 'D' + FormatDateTime('yyyymmddhhnn',Now)
       + RS + 'O' + FormatDateTime('yyyymmddhhnn',datumDo)
       + RS + 'U' + skupina
       + RS + 'N' + ime
       + RS + 'F' + priimek
       + RS + 'P' + gostId;

  {  tmp:= RS + 'P' + gostId
     + RS + 'T' + tipKarte
     + RS + 'D' + FormatDateTime('yyyymmddhhnn',datumOd)
     + RS + 'O' + FormatDateTime('yyyymmddhhnn',datumDo)
     + RS + 'U' + skupina
     + RS + 'N' + ime
     + RS + 'F' + priimek;}
    //optional fields
    if data.track1 <> '' then tmp:= tmp + RS + '1' + data.track1; // Track 1
    if data.track2 <> '' then tmp:= tmp + RS + '2' + data.track2; // Track 2
    if data.printInfo <> '' then tmp:= tmp + RS + 'I' + data.printInfo; // Track 1
    if data.generic <> '' then tmp:= tmp + RS + '?' + data.generic; // Track 2

    if CheckConstrains(tmp) then
    begin
      if prm_dAddr = '' then
       PMSifEncodeKcdLcl(cmd, PChar(tmp), prm_debugVision, PChar(user.Id), PChar(user.Name), PChar(user.LastName))
      else
       PMSifEncodeKcdRmt(cmd, PChar(tmp), PChar(prm_dAddr), PChar(prm_sAddr), prm_debugVision, PChar(user.Id), PChar(user.Name), PChar(user.LastName));

      result:= DecodeMessage(cmd);
      if result = True then data.Clear; //clear data if command OK
    end;
  except
    on E: Exception do Log('ChangeGuestStatus:' + E.Message + CR + LF + ' Dump:' + tmp);
  end;
end;


function TVingCard.ReplaceCard(const gostId: String): Boolean;
var
  tmp: string;
  cmd: char;
begin
  result:= false;
  try
    cmd := 'D';
    tmp:= RS + 'P' + gostId;

    if CheckConstrains(tmp) then
    begin
      if prm_dAddr = '' then
       PMSifEncodeKcdLcl(cmd, PChar(tmp), prm_debugVision, PChar(user.Id), PChar(user.Name), PChar(user.LastName))
      else
       PMSifEncodeKcdRmt(cmd, PChar(tmp), PChar(prm_dAddr), PChar(prm_sAddr), prm_debugVision, PChar(user.Id), PChar(user.Name), PChar(user.LastName));

      result:= DecodeMessage(cmd);
    end;
  except
    on E: Exception do Log('ReplaceCard:' + E.Message + CR + LF + ' Dump:' + tmp);
  end;
end;


function TVingCard.AddGuest(const soba: String; const datumOd, datumDo: TDateTime; const ime, priimek, gostId: String) : Boolean;  // dodaj gosta
var
  tmp: string;
  cmd: char;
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

    if CheckConstrains(tmp) then
    begin
      if prm_dAddr = '' then
       PMSifEncodeKcdLcl(cmd, PChar(tmp), prm_debugVision, PChar(user.Id), PChar(user.Name), PChar(user.LastName))
      else
       PMSifEncodeKcdRmt(cmd, PChar(tmp), PChar(prm_dAddr), PChar(prm_sAddr), prm_debugVision, PChar(user.Id), PChar(user.Name), PChar(user.LastName));

      result:= DecodeMessage(cmd);
      if result = True then data.Clear; //clear data if command OK
    end;
  except
    on E: Exception do Log('AddGuest:' + E.Message + CR + LF + ' Dump:' + tmp);
  end;
end;


function TVingCard.WriteCard: Boolean;
var
  tmp: string;
  cmd: char;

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
      if prm_dAddr = '' then
       PMSifEncodeKcdLcl(cmd, PChar(tmp), prm_debugVision, PChar(user.Id), PChar(user.Name), PChar(user.LastName))
      else
       PMSifEncodeKcdRmt(cmd, PChar(tmp), PChar(prm_dAddr), PChar(prm_sAddr), prm_debugVision, PChar(user.Id), PChar(user.Name), PChar(user.LastName));

      result:= DecodeMessage(cmd);

    end;
  except
    on E: Exception do Log('WriteCard:' + E.Message + CR + LF + ' Dump:' + tmp);
  end;
end;



end.
