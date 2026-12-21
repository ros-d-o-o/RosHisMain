unit Globals;

interface

uses System.SysUtils,IniFiles,Forms;

var
  prm_SALTO_ACK_TIMEOUT : integer;
  prm_SALTO_MESSAGE_TIMEOUT : integer;
  prm_SALTO_CONNECT_TIMEOUT : integer;
  prm_SALTO_IP : string;
  prm_SALTO_PORT : integer;
  procedure BeriIniFile();
implementation

procedure BeriIniFile();
var IniFile : TIniFile;
begin
  IniFile := TIniFile.Create(ChangeFileExt(Application.ExeName,'.ini')) ;
  prm_SALTO_ACK_TIMEOUT := IniFile.ReadInteger('SALTO','ACK TIMEOUT',2000);
  prm_SALTO_MESSAGE_TIMEOUT := IniFile.ReadInteger('SALTO','MESSAGE RECIEVE TIMEOUT',50000);
  prm_SALTO_CONNECT_TIMEOUT := IniFile.ReadInteger('SALTO','CONNECT TIMEOUT',5000);
  prm_SALTO_IP := IniFile.ReadString('SALTO','IP','127.0.0.1');
  prm_SALTO_PORT := IniFile.ReadInteger('SALTO','PORT',8200);
end;

end.
