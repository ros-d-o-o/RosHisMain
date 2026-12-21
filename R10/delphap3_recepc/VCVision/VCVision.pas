// Interface za VingCard Vision 5.0
// Janko Horvat
// 30.11.2005
// ver. Alpha 2

unit VCVision;

interface

  uses Windows;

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
    public
      property Id: String read GetId write SetId;
      property Name: String read GetName write SetName;
      property LastName: String read GetLName write SetLName;

      constructor Create;
    end;

    function InitParams(const fileName: String): Boolean;

    function CreateInterface: Boolean; // prvo poklicati da naloži dll in naredi handle

    function RegisterToVision: Boolean; // poklicati enkart preden zaèneš delat z karticami ( z ustrezno licenco)
    function BringVisionToFront: Boolean; // prikaže Vision aplikacijo
    function MinimizeVision: Boolean; // skrije Vision aplikacijo
    function CheckIn(const prostor, tipKarte: String; const datumOd, datumDo: TDateTime; const skupina, ime, priimek: String) : Boolean;  // CheckIn gosta

    var
      user: TUser;

    //local
    function DecodeMessage(msg: Char): Boolean;



implementation

  uses Messages, SysUtils, Classes, Dialogs, Forms, IniFiles;

  type
    // klici funkcij v dll
    TPMSifRegister =
      function(szLicense, szApplName: PChar): Integer; stdcall;

    TPMSifUnregister =
      function: Integer; stdcall;

    TPMSifEncodeKcdLcl =
      procedure(var ff: char; Dta: PChar; Dbg: boolean; szOpID, szOpFirst,szOpLast: PChar); stdcall;

    TPMSifReturnKcdLcl =
      function(var ff: char; Dta: PChar; Dbg: boolean; szOpID, szOpFirst, szOpLast: PChar): PChar; stdcall;
    //**********************

  var
    hPMSIfLib: THandle;
    PMSifRegister: TPMSifRegister;
    PMSifUnregister: TPMSifUnregister;
    PMSifEncodeKcdLcl: TPMSifEncodeKcdLcl;
    PMSifReturnKcdLcl: TPMSifReturnKcdLcl;

    prm_visionPath, prm_visionDll, prm_license, prm_appName: String;

  const
    RS = #$1E;

// Code start

constructor TUser.Create;
begin
  userId:= '';
  userName:= '';
  userLName:= '';
end;

function TUser.GetId: String;
begin
  result:= userId;
end;

procedure TUser.SetId(const id: String);
begin
  userId:= id;
end;

function TUser.GetName: String;
begin
  result:= userName;
end;

procedure TUser.SetName(const name: String);
begin
  userName:= name;
end;

function TUser.GetLName: String;
begin
  result:= userLName;
end;

procedure TUser.SetLName(const lName: String);
begin
  userLName:= lName;
end;

// end of object TUser

function InitParams(const fileName: String): Boolean;
var
  iniFileNAme: String;
begin
  try

    iniFileName:= ExtractFilePath(Application.ExeName) + fileName;
    Result:= True;
    if IniFileName<>'' then
     with TIniFile.Create(iniFileName) do
     begin
       prm_visionPath:= ReadString('VISION','Vision path','');
       prm_visionDll:= ReadString('VISION','dll to load','PMSIF.DLL');
       prm_license:= ReadString('VISION','License','');
       prm_appName:= ReadString('VISION','Application name','');
       Result:= FileExists(IniFileName)
     end else Result:= False;

  except
    Result:= False;

  end;
end;


function DecodeMessage(msg: Char): Boolean;
var errorMessage: String;
begin
  result:= false;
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
    'R': errorMessage:= 'R';
    'D': errorMessage:= 'D';
    'O': errorMessage:= 'O';
    'T': errorMessage:= 'T';
    'U': errorMessage:= 'U';

  end;
  MessageDlg(errorMessage, mtInformation,[mbOK], 0);
  if msg='0' then result:= true;

end;


function BringVisionToFront: Boolean;
var
  wnd: Hwnd;
begin
  result:= True;
  wnd:= FindWindow('TApplication', 'Vision');
  if wnd <> 0 then SendMessage(wnd, WM_SYSCOMMAND, SC_RESTORE, 0)
  else result:= False;
end;


function MinimizeVision: Boolean;
var
  wnd: Hwnd;
begin
  result:= True;
  wnd:= FindWindow('TApplication', 'Vision');
  if wnd <> 0 then SendMessage(wnd, WM_SYSCOMMAND, SC_MINIMIZE, 0)
  else result:= False;
end;


function CreateInterface: Boolean;
var
  DirStr: string;
begin
  user:= TUser.Create;  // create object user

  GetDir(0, DirStr);    // Save the current directory
  ChDir(prm_visionPath);
  hPMSIfLib := LoadLibrary(PChar(prm_visionDll));
  // := IntToStr(hPMSIfLib);
  if hPMSIfLib >= 32 then
  begin
    PMSifRegister := TPMSifRegister(GetProcAddress(hPMSIfLib, 'PMSifRegister'));
    PMSifUnregister := TPMSifUnregister(GetProcAddress(hPMSIfLib, 'PMSifUnregister'));
    PMSifEncodeKcdLcl := TPMSifEncodeKcdLcl(GetProcAddress(hPMSIfLib, 'PMSifEncodeKcdLcl'));
    PMSifReturnKcdLcl := TPMSifReturnKcdLcl(GetProcAddress(hPMSIfLib, 'PMSifReturnKcdLcl'));
  end;
  ChDir(DirStr);        // Restore the current directory
end;


function RegisterToVision: Boolean;
begin
  result:= false;
  if PMSifRegister(PChar(prm_license), PChar(prm_appName)) = 0 then result:= true;
end;


function CheckIn(const prostor, tipKarte: String; const datumOd, datumDo: TDateTime; const skupina, ime, priimek: String) : Boolean;
var
  data: string;
  cmd: char;
begin
  cmd := 'I';
  data:= RS + 'R' + prostor
   + RS + 'T' + tipKarte
   + RS + 'D' + FormatDateTime('yyyymmddhhnn',datumOd)
   + RS + 'O' + FormatDateTime('yyyymmddhhnn',datumDo)
   + RS + 'U' + skupina
   + RS + 'N' + ime
   + RS + 'F' + priimek;
  PMSifEncodeKcdLcl(cmd, PChar(data), false, PChar(user.Id), PChar(user.Name), PChar(user.LastName));
  result:= DecodeMessage(cmd);
end;


end.
