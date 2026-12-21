unit BazeROS;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, DB, 
  ExtCtrls, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Error, 
  FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def, FireDAC.Stan.Pool, 
  FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Comp.Client;

type
  TdmBazeROS = class(TDataModule)
    dbRecepcija: TFDConnection;
    Timer: TTimer;
    procedure dmBazeFaktureCreate(Sender: TObject);
    procedure TimerTimer(Sender: TObject);
  private
    { Private declarations }
    FTekocaBaza : string;
    FDalje : Boolean;
  public
    { Public declarations }
    Terminate : Boolean;
    IniFileName : String;
    ExeFilePath : String;
    Oracle,
    MsSQL,
    DB2         : Boolean;
    procedure InicializirajEnoBazo(Baza:TFDConnection);
    procedure InicializirajBaze;
    procedure PreveriBaze;
    procedure PreveriTabele;
    function PravilnaBaza(Baza:TFDConnection):Boolean;
    Procedure Reconnect;
    { Vrne True, ce je baza ena izmed inicializiranih baz }
  end;

var
  dmBazeROS: TdmBazeROS;
  Brez_Connecta : Boolean = False;

implementation

{$R *.DFM}

uses
  IniFiles;

var
  IPath : string;
  IniFile:TIniFile;
  DriverName : string;

Procedure TdmBazeROS.Reconnect;
 Begin
  If Brez_Connecta Then Exit;
  Try
   dbRecepcija.Connected := False;
  Except
  End;
  If Not(dbRecepcija.Connected) Then
   Begin
    Try
     dbRecepcija.Connected := True;
    Except
    End;
   End;
 End;

procedure TdmBazeROS.InicializirajEnoBazo(Baza:TFDConnection);
begin
  Baza.Connected := False;
  Baza.params.clear;
  FDalje := False;
  Timer.Enabled := True;
  FTekocaBaza := Baza.ConnectionName+'/'+Baza.DriverName;
  while not FDalje do
    try
      DriverName := IniFile.ReadString('DRIVER',Baza.ConnectionName,Baza.DriverName);
      if DriverName='ODBC' then Begin
         IniFile.ReadSectionValues(Baza.ConnectionName,Baza.Params);
         Baza.ConnectionDefName :=IniFile.ReadString(Baza.ConnectionName,'ALIAS',Baza.ConnectionName);
         try
           Baza.Params.Values['USER NAME'] :=IniFile.ReadString(Baza.ConnectionName,'USER NAME',Baza.ConnectionName);
           Baza.Params.Values['PASSWORD'] :=IniFile.ReadString(Baza.ConnectionName,'PASSWORD',Baza.ConnectionName);
           Baza.Connected := True;
         except
           Baza.LoginPrompt:=True;
           Baza.Connected := True;
         end;
      end
      else begin

      if (DriverName<>'') and (DriverName[1]<>'*') then
        begin
          Baza.DriverName := DriverName;
          IniFile.ReadSectionValues(Baza.ConnectionName,Baza.Params);
          Baza.Connected := True;
        end;
      End;
      Timer.Enabled := False;
      FDalje :=True;

    except
      on E:EFDDBEngineException do
        begin
          ShowMessage('Napaka pri odpiranju baz podatkov (BDE-ROS) #'+
                      IntToHex(E.Errors[0].NativeError,4));
          FDalje:=True;
          Halt;
        end
      else
        Fdalje:=True;
        Halt;
    end;
end;


procedure TdmBazeROS.InicializirajBaze;

begin
  IPath := IniFileName;
  if IPath<>'' then
    begin
      IniFile := TIniFile.Create(IPath);
      try
{        if IniFile.ReadInteger('PARAMETRI','MSSQL',0) > 0 then Begin
           MSSQL:=True;
           Oracle:=False;
        end
        else Begin
           MSSQL:=False;
           Oracle:=True;
        end;}
        if (IniFile.ReadInteger('PARAMETRI','DB2',0) = 0)And(IniFile.ReadInteger('PARAMETRI','MSSQL',0) > 0) then
        Begin
           MSSQL:=True;
           DB2  := False;
           Oracle:=False;
        End Else
        Begin
           MSSQL:=False;
           If (IniFile.ReadInteger('PARAMETRI','DB2',0) > 0) Then
            Begin
             DB2  := True;
             Oracle:=False;
            End Else
            Begin
             DB2  := False;
             Oracle:=True;
            End;
        End;

        InicializirajEnoBazo(dbRecepcija);
      finally
//        IniFile.Free;
      end;
    end;
end;

procedure TdmBazeROS.PreveriBaze;
var
  IPath : string;
  IniFile:TIniFile;

procedure PreveriEnoBazo(Baza:TFDConnection);
var
  TekocaBaza:string;
  Params:TStringList;
  I : Integer;
  DriverName : string;
begin
  TekocaBaza := Baza.ConnectionName+'/'+Baza.DriverName;
  DriverName := IniFile.ReadString('DRIVER',Baza.ConnectionName,'');
  if (DriverName='') or (DriverName[1]='*') then Exit;
  if Baza.DriverName <> IniFile.ReadString('DRIVER',Baza.ConnectionName,'*') then
    ShowMessage('Napaka v imenu gonilnika za '+TekocaBaza)
  else
    begin
      Params := TStringList.Create;
      IniFile.ReadSectionValues(Baza.ConnectionName,Params);
      for I:=0 to Params.Count-1 do
        begin
          if Baza.Params[I]<>Params[I] then
            ShowMessage('Napaka v parametrih pri '+TekocaBaza);
        end;
      Params.Free;
    end;
end;

begin
  IPath := IniFileName;
  if IPath<>'' then
    begin
      IniFile := TIniFile.Create(IPath);
      try
        PreveriEnoBazo(dbRecepcija);
      finally
        IniFile.Free;
      end;
    end;
end;

procedure TdmBazeROS.dmBazeFaktureCreate(Sender: TObject);
begin
  { Pot in ime do izvajalne .EXE datoteke }
  ExeFilePath := ExtractFilePath(Application.ExeName);
  { Pot in ime skupne .INI datoteke ali '' }

  IniFileName := ParamStr(1);

  if IniFileName<>'' then
    if ExtractFileName(IniFileName)=IniFileName then
     Begin
       IniFileName := ExeFilePath+IniFileName;
     End;


  With TIniFile.Create(dmBazeRos.IniFileName) Do
   Begin
    Brez_Connecta := ReadBool('DEBUG','Brez connecta na bazo',Brez_Connecta);
    WriteBool('DEBUG','Brez connecta na bazo',Brez_Connecta);
   End;

  If Brez_Connecta Then Exit;

  try
    InicializirajBaze;
  except
  end;
end;

procedure TdmBazeROS.TimerTimer(Sender: TObject);
begin
  ShowMessage('Priklop na server ni uspel ! - okvara na omrezenju (kabel, linija, server,...) !');
  Application.Terminate;
end;

function TdmBazeROS.PravilnaBaza(Baza:TFDConnection):Boolean;
begin
  Result := (Baza=nil) or  (Baza=dbRecepcija);
end;

procedure TdmBazeROS.PreveriTabele;
begin
end;

end.
