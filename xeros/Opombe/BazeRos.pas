unit BazeRos;

interface

uses
  System.SysUtils, System.Classes, System.UITypes,
  Vcl.Dialogs,Vcl.Forms,
  FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Phys.Oracle,
  FireDAC.Phys.OracleDef, FireDAC.VCLUI.Wait, FireDAC.Phys.ODBCDef,
  FireDAC.Phys.MSSQLDef, FireDAC.Phys.MSSQL, FireDAC.Phys.ODBCBase,
  FireDAC.Phys.ODBC, FireDAC.Moni.FlatFile, FireDAC.Moni.Base,
  FireDAC.Moni.RemoteClient, FireDAC.Comp.UI, Data.DB, FireDAC.Comp.Client;

type
  TdmBazeRos = class(TDataModule)
    dbRecepcija: TFDConnection;
    dbGastro: TFDConnection;
    wc: TFDGUIxWaitCursor;
    FDMoniRemoteClientLink1: TFDMoniRemoteClientLink;
    FDPhysOracleDriverLink1: TFDPhysOracleDriverLink;
    FDMoniFlatFileClientLink1: TFDMoniFlatFileClientLink;
    FDPhysODBCDriverLink1: TFDPhysODBCDriverLink;
    FDPhysMSSQLDriverLink1: TFDPhysMSSQLDriverLink;
    procedure DataModuleCreate(Sender: TObject);
  private
    IniFileName,ExeFilePath:String;
    SqlMonitor:Integer;
    FTekocaBaza: string;
    FDalje: Boolean;
    FNovaPrijava: Boolean;
    stposkusov: Integer;

    procedure FDConnection1onError(ASender, AInitiator: TObject; var AException: Exception);
    procedure FDConnection1Recover(ASender, AInitiator: TObject; AException: Exception; var AAction: TFDPhysConnectionRecoverAction);
  protected
    function GesloToHex(const G: string): string;
    function HexToGeslo(const H: string): string;

  public
    { Public declarations }
    Oracle, MsSql,DB2 : Boolean;
    Encrypt_prm: Boolean;
    { Public declarations }
    function KodiranoGeslo(Geslo: string): string;
    procedure InicializirajEnoBazo(Baza: TFDConnection);
    procedure InicializirajBaze;
    { Vrne True, ce je baza ena izmed inicializiranih baz }
//    procedure ubijme;
//    function FindProcesses(aKey: String; aList: TList = nil): Integer;
//    function KillProcess(aProcessId: Cardinal): Boolean;

  end;

var
  TekocaOseba:Integer=9999;
  dmBazeRos: TdmBazeRos;
  function FormatSQLDate(Datum: TDateTime): string;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses
  Inifiles;

{$R *.dfm}

var
  IPath: string;
  IniFile: TiniFile;
  DriverName: string;
  CaseInsensitive: Boolean = True;
  KodaZaKodiranje: string = 'Zrinski';

function FormatSQLDate(Datum: TDateTime): string;
begin
  if dmBazeRos.Oracle then
    Result := 'TO_DATE(''' + FormatDateTime('dd.mm.yyyy', Datum) + ''',''DD.MM.YYYY'')'
  else
    if dmBazeRos.MsSql then
    Result := 'CONVERT(datetime,''' + FormatDateTime('dd.mm.yyyy', Datum) + ''',104)';
  if dmBazeRos.db2 then
    Result := 'TIMESTAMP(''' + FormatDateTime('yyyy-mm-dd-hh.nn.ss', Datum) + ''')';

end;

procedure TdmBazeRos.DataModuleCreate(Sender: TObject);
begin
InicializirajBaze;
end;

function TdmBazeRos.KodiranoGeslo(Geslo: string): string;
var
  i, J: Integer;
begin
  Result := Geslo;

  if FNovaPrijava then
    Result := HexToGeslo(Result);

  if CaseInsensitive then
    Result := UpperCase(Result);
  J := 1;
  for i := 1 to Length(Result) do
  begin
    Result[i] := Chr(Ord(Result[i]) xor Ord(KodaZaKodiranje[J]));
    Inc(J);
    if J > Length(KodaZaKodiranje) then
      J := 1;
  end;
  { if FNovaPrijava then
    Result := GesloToHex(Result); }
end;

function TdmBazeRos.GesloToHex(const G: string): string;
var
  i: Integer;
begin
  Result := '';
  for i := 1 to Length(G) do
    Result := Result + IntToHex(Ord(G[i]), 2);
end;

function TdmBazeRos.HexToGeslo(const H: string): string;
var
  i: Integer;
begin
  Result := '';
  i := 1;
  while i < Length(H) do
  begin
    Result := Result + Chr(StrToInt('$' + System.Copy(H, i, 2)));
    i := i + 2;
  end;
end;

procedure TdmBazeRos.FDConnection1onError(ASender, AInitiator: TObject;
  var AException: Exception);
var
  oExc: EFDDBEngineException;
begin
    if AException is EFDDBEngineException then begin
       oExc := EFDDBEngineException(AException);
//    if oExc.Kind=ek then
    end;
end;

procedure TdmBazeRos.FDConnection1Recover(ASender, AInitiator: TObject;
  AException: Exception; var AAction: TFDPhysConnectionRecoverAction);
var
  iRes: Integer;
begin
  iRes := MessageDlg('Povezava na bazo ni možna !. Ponovi - ok, Prekini - Cancel',
    mtConfirmation, [mbOK, mbCancel], 0);
  case iRes of
//  mrYes:    AAction := faOfflineAbort;
  mrOk:     AAction := faRetry;
  mrCancel: AAction := faFail;
  end;
  Application.ProcessMessages; //procesiram sporoèila (da windows ne teži)
  Sleep(1000); //èakam sekundo (windows ima 5 sekund za timeout na processmessages), obenem neham preveè obremenjevati CPU
end;

procedure TdmBazeRos.InicializirajEnoBazo(Baza: TFDConnection);

  function JeCrka(znak: Char): Boolean;
  begin
    Result := charinset(znak, ['G' .. 'Z', 'g' .. 'z']);
    { kontrola prve èrke, ki naj ne bo iz nabora HEX-a - problem FAK0 }
  end;

Var
  POMP, pompu: String;
  maprule: TFDMaprule;

begin
  Baza.FormatOptions.MapRules.Clear;
  FNovaPrijava := True;
  Baza.Connected := FALSE;
  Baza.params.Clear;
  FDalje := FALSE;
  while not FDalje do
    try
      DriverName := IniFile.ReadString('DRIVER', Baza.ConnectionName, '');
      if (DriverName = 'ODBC') then
      Begin
        with Baza.FormatOptions do
        begin
          OwnMapRules := True;
          with MapRules.add do
          begin
            // SourceDataType := dtAnsiString;
            // TargetDataType := dtWideString;
          end;
          with MapRules.add do
          begin
            SourceDataType := dtFMTBcd;
            TargetDataType := dtDouble;
          end;
          with MapRules.add do
          begin
            SourceDataType := dtBcd;
            TargetDataType := dtDouble;
          end;
          with MapRules.add do
          begin
            SourceDataType := dtDateTimeStamp;
            TargetDataType := dtDateTime;
          end;
//          with MapRules.add do
//          begin
//            SourceDataType := dtmemo;
//            TargetDataType := dtWidememo;
//          end;
        end;

        POMP := IniFile.ReadString(Baza.ConnectionName, 'PASSWORD',
          Baza.ConnectionName);
        if Encrypt_prm AND (not JeCrka(POMP[1])) then
          POMP := KodiranoGeslo(POMP);
        // ODBCAdvanced FDConnection parameter value to MARS_Connection=YES.
        // APP=Enterprise;WSID=XP_RD_2007KASA
        Baza.DriverName := 'ODBC';
        // baza.Params.Add('DriverID=ODBC');
        Baza.params.add
          ('ODBCAdvanced=APP=Enterprise;MARS_Connection=yes;MARS_Enabled=yes');
        Baza.params.add('DATABASE=' + IniFile.ReadString(Baza.ConnectionName,
          'ALIAS', Baza.ConnectionName));
        Baza.params.add('USER_NAME=' + IniFile.ReadString(Baza.ConnectionName,
          'USER NAME', Baza.ConnectionName));
        Baza.params.add('DATASOURCE=' + IniFile.ReadString(Baza.ConnectionName,
          'ALIAS', Baza.ConnectionName));
        Baza.params.Values['PASSWORD'] := POMP;
      end
      else if DriverName = 'ORACLE' then
      begin
        with Baza.FormatOptions do
        begin
          OwnMapRules := True;
          with MapRules.add do
          begin
            // SourceDataType := dtAnsiString;
            // TargetDataType := dtWideString;
          end;
          with MapRules.add do
          begin
            SourceDataType := dtFMTBcd;
            TargetDataType := dtDouble;
          end;
          with MapRules.add do
          begin
            SourceDataType := dtBcd;
            TargetDataType := dtDouble;
          end;
//          with MapRules.add do
//          begin
//            SourceDataType := dtDateTimeStamp;
//            TargetDataType := dtDateTime;
//          end;
        end;

        POMP := IniFile.ReadString(Baza.ConnectionName, 'PASSWORD',
          Baza.ConnectionName);
        if Encrypt_prm AND (not JeCrka(POMP[1])) then
          POMP := KodiranoGeslo(POMP);
        Baza.DriverName := 'Ora';
        // baza.Params.Add('DriverID=Ora');
        Baza.params.add('DATABASE=' + IniFile.ReadString(Baza.ConnectionName,
          'SERVER NAME', Baza.ConnectionName));
        Baza.params.add('USER_NAME=' + IniFile.ReadString(Baza.ConnectionName,
          'USER NAME', Baza.ConnectionName));
        Baza.params.Values['PASSWORD'] := POMP;
        Baza.params.add('BLOB SIZE=200000');
// marjan 22.05.2019
        Baza.FetchOptions.AssignedValues := [evMode, evRecordCountMode];
        Baza.FetchOptions.Mode := fmAll;
        Baza.FetchOptions.Mode := fmOnDemand;
        Baza.ResourceOptions.AssignedValues := [rvAutoReconnect];
        Baza.ResourceOptions.AutoReconnect := True;
        Baza.LoginPrompt := FALSE;

      end
      else if DriverName = 'MSSQL' then
      begin

        with Baza.FormatOptions do
        begin
          OwnMapRules := True;
          with MapRules.add do
          begin
            // SourceDataType := dtAnsiString;
            // TargetDataType := dtWideString;
          end;
          with MapRules.add do
          begin
            SourceDataType := dtFMTBcd;
            TargetDataType := dtDouble;
          end;
          with MapRules.add do
          begin
            SourceDataType := dtBcd;
            TargetDataType := dtDouble;
          end;
          with MapRules.add do
          begin
            SourceDataType := dtDateTimeStamp;
            TargetDataType := dtDateTime;
          end;
        end;
        POMP := IniFile.ReadString(Baza.ConnectionName, 'PASSWORD',
          Baza.ConnectionName);
        if Encrypt_prm AND (not JeCrka(POMP[1])) then
          POMP := KodiranoGeslo(POMP);
        Baza.DriverName := 'MSSQL';
        Baza.params.add('SERVER=' + IniFile.ReadString(Baza.ConnectionName,
          'SERVER NAME', Baza.ConnectionName));
        // Baza.Params.Add('DATABASE='+IniFile.ReadString(Baza.ConnectionName,'ALIAS',''));
        Baza.params.add('DATABASE=' + IniFile.ReadString(Baza.ConnectionName,
          'DATABASE', ''));
        pompu := IniFile.ReadString(Baza.ConnectionName, 'PASSWORD',
          Baza.ConnectionName);
        Baza.params.add('USER_NAME=' + IniFile.ReadString(Baza.ConnectionName,
          'USER NAME', Baza.ConnectionName));
        Baza.params.Values['PASSWORD'] := POMP;
        if pompu = '' then
          Baza.params.add('OSAuthent=Yes');
        // baza.Params.Add('BLOB SIZE=200000');
      end;
      // splošni parametri za vse baze
      if SqlMonitor = 1 then
        Baza.params.add('MonitorBy=Remote');
      if SqlMonitor = 2 then
        Baza.params.add('MonitorBy=FlatFile');

      Baza.FetchOptions.AssignedValues := [evMode, evRecordCountMode];
      Baza.FetchOptions.Mode := fmAll;
      Baza.ResourceOptions.AssignedValues := [rvAutoReconnect];
      Baza.ResourceOptions.AutoReconnect := True;
//      Baza.ResourceOptions.CmdExecMode:=Firedac.Stan.Intf.amNonBlocking;
      Baza.OnRecover:=FDConnection1Recover;
      Baza.OnError:=FDConnection1onError;
      Baza.LoginPrompt := FALSE;
      Baza.Connected := True;
      FDalje := True;
    except
      on E: Exception do
      begin
        ShowMessage('Napaka pri odpiranju baz podatkov (ROS Firedac ' +
          DriverName + ' ) #' + E.Message);
//        ubijme;
        FDalje := True;
        // Halt;
      end
      else
        FDalje := True;
      // Halt;
    end;

end;

procedure RegionalSettings;
//podroène nastavitve za aplikacijo
begin
  Application.UpdateFormatSettings := True;
  System.sysutils.FormatSettings.ShortDateFormat := 'dd.MM.yyyy';
  System.sysutils.FormatSettings.LongDateFormat := 'd. MMMM yyyy';
  System.sysutils.FormatSettings.DateSeparator := '.';
  System.sysutils.FormatSettings.ShortTimeFormat := 'h:mm';
  System.sysutils.FormatSettings.LongTimeFormat := 'h:mm:ss';
  System.sysutils.FormatSettings.CurrencyString := 'EUR';
  System.sysutils.FormatSettings.CurrencyFormat := 3;
  System.sysutils.FormatSettings.NegCurrFormat := 8;
  System.sysutils.FormatSettings.CurrencyDecimals := 2;
  System.sysutils.FormatSettings.ThousandSeparator := '.';
  Application.UpdateFormatSettings := False;
end;



procedure TdmBazeRos.InicializirajBaze;
begin
  RegionalSettings;
  ExeFilePath := ExtractFilePath(Application.ExeName);
  { Pot in ime skupne .INI datoteke ali '' }
  IniFileName := ParamStr(1);
  if IniFileName <> '' then
    if ExtractFileName(IniFileName) = IniFileName then
      IniFileName := ExeFilePath + IniFileName;
  Encrypt_prm := FALSE;
  IPath := IniFileName;
  if IPath <> '' then
  begin
    IniFile := TiniFile.Create(IPath);
    IPath := IniFile.ReadString('PARAMETRI', 'PotDoIniBaz', '*');

    if IPath <> '*' then
    begin
      IniFile.Free;
      IniFile := nil;
      if ExtractFileName(IPath) = IPath then
        IPath := ExeFilePath + IPath;
      IniFile := TiniFile.Create(IPath);
    end;
    try
      Oracle:=true;
      MSSQL := True;
      DB2 := FALSE;
      Encrypt_prm := IniFile.ReadString('PARAMETRI', 'ENCRYPT', '0') = '1';
      SqlMonitor:=IniFile.ReadInteger('PARAMETRI', 'Sqlmonitor', 0);
      if (IniFile.ReadBool('PARAMETRI', 'MSSQL', FALSE) = True) then
      begin
        MSSQL := True;
        DB2 := FALSE;
        Oracle := FALSE;
      end
      else
      begin
        if (IniFile.ReadBool('PARAMETRI', 'DB2', FALSE) = True) then
        begin
          DB2 := True;
          Oracle := FALSE;
          MSSQL := FALSE;
        end
        else
        begin
          DB2 := FALSE;
          MSSQL := FALSE;
          Oracle := True;
        end;
      end;
      InicializirajEnoBazo(dbGastro);
      InicializirajEnoBazo(dbRecepcija);
      if (SqlMonitor=1)  then Begin
         if dmBazeRos.FDMoniRemoteClientLink1.Tracing then
           dmBazeRos.FDMoniRemoteClientLink1.Tracing:=false
         else
           dmBazeRos.FDMoniRemoteClientLink1.Tracing:=True;
      End;
      if SqlMonitor=2 then Begin
         if dmBazeRos.FDMoniFlatFileClientLink1.Tracing then
           dmBazeRos.FDMoniFlatFileClientLink1.Tracing:=False
         else Begin
           dmBazeRos.FDMoniFlatFileClientLink1.FileName:='Trace'+FormatDateTime('ddmmyyyyhhnnss', now)+'.txt';
           dmBazeRos.FDMoniFlatFileClientLink1.Tracing:=True;
         End;
      End;
    finally
      IniFile.Free;
      IniFile := nil;
    end;
  end;
end;


end.
