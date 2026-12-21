{$O+} unit BazeROS;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, DB,
   ExtCtrls, DataSQL,  DateUtils, PsAPI, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client, FireDAC.UI.Intf,
  FireDAC.Stan.Def, FireDAC.Stan.Pool, FireDAC.Phys, FireDAC.VCLUI.Wait, FireDAC.Comp.UI,
  FireDAC.Phys.Oracle, FireDAC.Phys.ODBC, FireDAC.Phys.ODBCBase, FireDAC.Phys.MSSQL,
  FireDAC.Moni.RemoteClient, FireDAC.Moni.Base, FireDAC.Moni.FlatFile,
  FireDAC.Phys.OracleDef, FireDAC.Phys.MSSQLDef, FireDAC.Phys.ODBCDef;

type
  TdmBazeRos = class(TDataModule)
    Timer: TTimer;
    dbRecepcija: TFDConnection;
    dbGastro: TFDConnection;
    wc: TFDGUIxWaitCursor;
    FDPhysMSSQLDriverLink1: TFDPhysMSSQLDriverLink;
    FDPhysODBCDriverLink1: TFDPhysODBCDriverLink;
    FDPhysOracleDriverLink1: TFDPhysOracleDriverLink;
    FDMoniFlatFileClientLink1: TFDMoniFlatFileClientLink;
    FDMoniRemoteClientLink1: TFDMoniRemoteClientLink;
    dbfakt: TFDConnection;
    dbgksk: TFDConnection;
    dbZdravstvo: TFDConnection;
    procedure dmBazeFaktureCreate(Sender: TObject);
  private
    { Private declarations }
    FTekocaBaza: string;
    FDalje: Boolean;
    FNovaPrijava: Boolean;
    stposkusov: Integer;
  protected
    function GesloToHex(const G: string): string;
    function HexToGeslo(const H: string): string;
  public
    Encrypt_prm: boolean;
    { Public declarations }
    function KodiranoGeslo(Geslo: string): string;
    procedure InicializirajEnoBazo(Baza: TFDConnection);
//    procedure Inicializirajpreverjanje(Baza: TFDConnection);
    procedure InicializirajBaze;
//    procedure PreveriBaze;
//    procedure PreveriTabele;
    function PravilnaBaza(Baza: TFDConnection): Boolean;
    { Vrne True, ce je baza ena izmed inicializiranih baz }
    procedure ubijme;
    function FindProcesses (aKey : String; aList : TList = nil) : integer;
   function KillProcess (aProcessId : Cardinal) : boolean;
  end;

var
  dmBazeRos: TdmBazeRos;
  prikazujemdialog: boolean;

implementation



uses
  AppGlob, Inifiles, Globals;
{$R *.DFM}

var
  IPath: string;
  IniFile: TiniFile;
  DriverName: string;
  CaseInsensitive: Boolean = True;
  KodaZaKodiranje: string = 'Zrinski';


function TdmBazeRos.FindProcesses(aKey: string; aList: TList = nil): integer;
var
  szProcessName: array[0..1024] of Char;
  ProcessName: string;
  hProcess: Integer;
  aProcesses: array[0..1024] of DWORD;
  cProcesses: DWORD;
  cbNeeded: Cardinal;
  i: UINT;
  hMod: HMODULE;
begin

  Result := 0;
  aKey := lowercase(akey);

  if not (EnumProcesses(@aProcesses, sizeof(aProcesses), cbNeeded)) then
    exit;

 // Calculate how many process identifiers were returned.
  cProcesses := cbNeeded div sizeof(DWORD);

 // Print the name and process identifier for each process.
  for i := 0 to cProcesses - 1 do
  begin
    szProcessName := 'unknown';
    hProcess := OpenProcess(PROCESS_QUERY_INFORMATION or PROCESS_VM_READ, FALSE, aProcesses[i]);

   // Get the process name.
    if (hProcess <> 0) then
      if (EnumProcessModules(hProcess, @hMod, sizeof(hMod), cbNeeded)) then
        GetModuleBaseName(hProcess, hMod, szProcessName, sizeof(szProcessName));

    ProcessName := lowercase(szProcessName);

    CloseHandle(hProcess);
    if pos(aKey, ProcessName) <> 0 then
    begin
      result := aProcesses[i];
      if aList <> nil then
        aList.add(Pointer(aProcesses[i]))
      else
        exit;
    end;
  end;

  if aList <> nil then
    Result := aList.count
  else
    Result := 0;
end;

function TdmBazeRos.KillProcess(aProcessId: Cardinal): boolean;
var
  hProcess: integer;
begin

  hProcess := OpenProcess(PROCESS_ALL_ACCESS, TRUE, aProcessId);
  Result := false;

  if (hProcess <> 0) then
  begin
    Result := TerminateProcess(hProcess, 0);
    exit;
  end;
end;

procedure TdmBazeRos.ubijme;
begin
  KillProcess(FindProcesses(ExtractFileName(Application.ExeName)));
end;



procedure TdmBazeRos.InicializirajEnoBazo(Baza: TFDConnection);

 function JeCrka(znak : char) : boolean;
  begin
    Result := znak in ['G'..'Z','g'..'z'];   { kontrola prve èrke, ki naj ne bo iz nabora HEX-a - problem FAK0 }
  end;

  Var POMP : String;
  maprule:TFDMaprule;

begin
baza.FormatOptions.MapRules.Clear;
  FNovaPrijava:=True;
  Baza.Connected := False;
  Baza.params.clear;
  FDalje := False;
  Timer.Enabled := True;
  while not FDalje do
    try
      DriverName := IniFile.ReadString('DRIVER',Baza.ConnectionName,'');
      if (DriverName='ODBC')  then Begin

      maprule:=baza.FormatOptions.MapRules.Add;
        maprule.SourceDataType:=dtBCD;
         maprule.TargetDataType:=dtDouble;
              maprule:=baza.FormatOptions.MapRules.Add;
        maprule.SourceDataType:=dtFmtBCD;
         maprule.TargetDataType:=dtDouble;

         maprule:=baza.FormatOptions.MapRules.Add;
        maprule.SourceDataType:=dtDateTimeStamp;
         maprule.TargetDataType:=dtDateTime;

                Pomp := IniFile.ReadString(Baza.ConnectionName,'PASSWORD',Baza.ConnectionName);
          if Encrypt_prm AND (not JeCrka(pomp[1]))
           then POMP:=KODIRANOGESLO(POMP);


        //   ODBCAdvanced FDConnection parameter value to MARS_Connection=YES.
        //  APP=Enterprise;WSID=XP_RD_2007KASA
         Baza.DriverName:='ODBC';
       // baza.Params.Add('DriverID=ODBC');
       baza.Params.Add('ODBCAdvanced=APP=Enterprise;MARS_Connection=yes;MARS_Enabled=yes');
       //baza.Params.Add('DATABASE='+IniFile.ReadString(Baza.ConnectionName,'ALIAS',Baza.ConnectionName));
       baza.Params.Add('DATABASE='+IniFile.ReadString(Baza.ConnectionName,'DATABASE',Baza.ConnectionName));
       baza.Params.Add('USER_NAME='+IniFile.ReadString(Baza.ConnectionName,'USER NAME',Baza.ConnectionName));
       baza.Params.Add('DATASOURCE='+IniFile.ReadString(Baza.ConnectionName,'ALIAS',Baza.ConnectionName));

       Baza.Params.Values['PASSWORD'] :=Pomp;
      end
      else
      if DriverName='ORACLE' then begin

      maprule:=baza.FormatOptions.MapRules.Add;
        maprule.SourceDataType:=dtBCD;
         maprule.TargetDataType:=dtDouble;
              maprule:=baza.FormatOptions.MapRules.Add;
        maprule.SourceDataType:=dtFmtBCD;
         maprule.TargetDataType:=dtDouble;
                  maprule:=baza.FormatOptions.MapRules.Add;
        maprule.SourceDataType:=dtDateTimeStamp;
         maprule.TargetDataType:=dtDateTime;

    with BAZA.FormatOptions do begin
      OwnMapRules := True;
      with MapRules.Add do begin
//        SourceDataType := dtAnsiString;
//        TargetDataType := dtWideString;
      end;
      with MapRules.Add do begin
        SourceDataType := dtFMTBcd;
        TargetDataType := dtDouble;
      end;
      with MapRules.Add do begin
        SourceDataType := dtBcd;
        TargetDataType := dtDouble;
      end;
    end;         

                Pomp := IniFile.ReadString(Baza.ConnectionName,'PASSWORD',Baza.ConnectionName);
          if Encrypt_prm AND (not JeCrka(pomp[1]))
           then POMP:=KODIRANOGESLO(POMP);
       Baza.DriverName:='Ora';
      //  baza.Params.Add('DriverID=Ora');
       baza.Params.Add('DATABASE='+IniFile.ReadString(Baza.ConnectionName,'SERVER NAME',Baza.ConnectionName));
       baza.Params.Add('USER_NAME='+IniFile.ReadString(Baza.ConnectionName,'USER NAME',Baza.ConnectionName));
       Baza.Params.Values['PASSWORD'] :=Pomp;
       baza.Params.Add('BLOB SIZE=200000');
      // baza.Params.Add('MonitorBy=Remote');
     //  baza.Params.Add('PASSWORD='+IniFile.ReadString(Baza.ConnectionName,'PASSWORD',Baza.ConnectionName));
       Baza.FetchOptions.AssignedValues:= [evMode, evRecordCountMode];
       Baza.FetchOptions.Mode:= fmAll;
       Baza.ResourceOptions.AssignedValues:= [rvAutoReconnect];
       Baza.ResourceOptions.AutoReconnect:= True;
       Baza.LoginPrompt:= False;

      end else if DriverName='MSSQL' then begin

       maprule:=baza.FormatOptions.MapRules.Add;
        maprule.SourceDataType:=dtBCD;
         maprule.TargetDataType:=dtDouble;
              maprule:=baza.FormatOptions.MapRules.Add;
        maprule.SourceDataType:=dtFmtBCD;
         maprule.TargetDataType:=dtDouble;

         maprule:=baza.FormatOptions.MapRules.Add;
        maprule.SourceDataType:=dtDateTimeStamp;
         maprule.TargetDataType:=dtDateTime;

         Pomp := IniFile.ReadString(Baza.ConnectionName,'PASSWORD',Baza.ConnectionName);
          if Encrypt_prm AND (not JeCrka(pomp[1]))
           then POMP:=KODIRANOGESLO(POMP);
        BAZA.DriverName:='MSSQL';
      //  baza.Params.Add('DriverID=Ora');
       baza.Params.Add('SERVER='+IniFile.ReadString(Baza.ConnectionName,'SERVER NAME',Baza.ConnectionName));
//       Baza.Params.Add('DATABASE='+IniFile.ReadString(Baza.ConnectionName,'ALIAS',''));
       Baza.Params.Add('DATABASE='+IniFile.ReadString(Baza.ConnectionName,'DATABASE',''));
       baza.Params.Add('USER_NAME='+IniFile.ReadString(Baza.ConnectionName,'USER NAME',Baza.ConnectionName));
       Baza.Params.Values['PASSWORD'] :=Pomp;

       //baza.Params.Add('BLOB SIZE=200000');


      end;
      {
      if SqlMonitor=1 then
        Baza.Params.Add('MonitorBy=Remote');
      if SqlMonitor=2 then
        Baza.Params.Add('MonitorBy=FlatFile');
      }
      Baza.FetchOptions.AssignedValues:= [evMode, evRecordCountMode];
      Baza.FetchOptions.Mode:= fmAll;
      Baza.ResourceOptions.AssignedValues:= [rvAutoReconnect];
      Baza.ResourceOptions.AutoReconnect:= True;
      Baza.LoginPrompt:= False;
      Baza.Connected := True;


//        end;
//      end;//else ni odbc
      Timer.Enabled := False;
      FDalje :=True;
    except

      on E:Exception do
        begin
          Sporocilo ('Error DB (ROS) #'+
                     e.Message);
          ubijme;
          FDalje:=True;
//          Halt;
        end
      else
        Fdalje:=True;
//        Halt;

    end;
 
 end;

procedure TdmBazeRos.InicializirajBaze;
begin
  Encrypt_prm := false;
  IPath := IniFileName;
  if IPath <> '' then
  begin
    IniFile := TIniFile.Create(IPath);

    Encrypt_prm := IniFile.ReadString('PARAMETRI', 'ENCRYPT', '0') = '1';

    IPath := IniFile.ReadString('PARAMETRI', 'PotDoIniBaz', '*');

    if IPath <> '*' then
    begin
      IniFile.Free;
      IniFile := nil;
      if ExtractFileName(IPath) = IPath then
        IPath := ExeFilePath + IPath;
      IniFile := TIniFile.Create(IPath);
    end;
    try
      if (IniFile.ReadBool('PARAMETRI', 'MSSQL', false) = True) then
      begin
        MSSQL := True;
        DB2 := False;
        Oracle := False;
      end
      else
      begin
        if (IniFile.ReadBool('PARAMETRI', 'DB2', False) = true) then
        begin
          DB2 := True;
          Oracle := False;
          MSSQL := False;
        end
        else
        begin
          DB2 := False;
          MSSQL := False;
          Oracle := True;
        end;
      end;
//      FDMoniFlatFileClientLink1.Tracing:=True;
      //InicializirajEnoBazo(dbGastro);
//      dbGastro.ConnectionIntf.Tracing:=true;
      InicializirajEnoBazo(dbRecepcija);
//        InicializirajEnoBazo(dbZdravstvo);
//        InicializirajEnoBazo(dbFakt);
//        InicializirajEnoBazo(dbGkSk);

    finally
      IniFile.Free;
      IniFile := nil;
    end;
    {
    if (globals.SqlMonitor=1) then
    Begin
     if dmBazeRos.FDMoniRemoteClientLink1.Tracing then
       dmBazeRos.FDMoniRemoteClientLink1.Tracing:=false
     else
       dmBazeRos.FDMoniRemoteClientLink1.Tracing:=True;
     End;
     if globals.SqlMonitor=2 then Begin
      if dmBazeRos.FDMoniFlatFileClientLink1.Tracing then
        dmBazeRos.FDMoniFlatFileClientLink1.Tracing:=False
      else
      Begin
        dmBazeRos.FDMoniFlatFileClientLink1.FileName:='Trace'+FormatDateTime('ddmmyyyyhhnnss', now)+'.txt';
        dmBazeRos.FDMoniFlatFileClientLink1.Tracing:=True;
      End;
    End;
    }
  end;
end;



procedure TdmBazeRos.dmBazeFaktureCreate(Sender: TObject);
begin

  stposkusov := 3;
  try
    InicializirajBaze;
//    PreveriBaze;
//    Kronologija := TKronologija.Create;

  except
  end;
end;

function TdmBazeRos.PravilnaBaza(Baza: TFDConnection): Boolean;
begin
  Result := (Baza = nil) or (Baza = dbRecepcija) or (Baza = dbGastro);
end;



function TdmBazeRos.KodiranoGeslo(Geslo: string): string;
var
  I, J: Integer;
begin
  Result := Geslo;

  if FNovaPrijava then
    Result := HexToGeslo(Result);

  if CaseInsensitive then
    Result := UpperCase(Result);
  J := 1;
  for I := 1 to Length(Result) do
  begin
    Result[I] := Chr(Ord(Result[I]) xor Ord(KodaZaKodiranje[J]));
    Inc(J);
    if J > Length(KodaZaKodiranje) then
      J := 1;
  end;
  {if FNovaPrijava then
    Result := GesloToHex(Result);}
end;

function TdmBazeRos.GesloToHex(const G: string): string;
var
  I: Integer;
begin
  Result := '';
  for I := 1 to Length(G) do
    Result := Result + IntToHex(Ord(G[I]), 2);
end;

function TdmBazeRos.HexToGeslo(const H: string): string;
var
  I: Integer;
begin
  Result := '';
  I := 1;
  while I < Length(H) do
  begin
    Result := Result + Chr(StrToInt('$' + System.Copy(H, I, 2)));
    I := I + 2;
  end;
end;

end.

