unit BazeROS;
                  
interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, DB, 
  ExtCtrls, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Error, 
  FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def, FireDAC.Stan.Pool, 
  FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Comp.Client;

type
  TdmBazeROS = class(TDataModule)
    dbFakt: TFDConnection;
    dbRecepcija: TFDConnection;
    dbGastro: TFDConnection;
    dbSkupni: TFDConnection;
    dbRecepcija1: TFDConnection;
    Timer: TTimer;
    dbZdravstvo: TFDConnection;
    dbPSR: TFDConnection;
    procedure dmBazeFaktureCreate(Sender: TObject);
    procedure TimerTimer(Sender: TObject);
  private                                                                  
    { Private declarations }
    FTekocaBaza : string;
    FDalje : Boolean;
  public
    { Public declarations }
    procedure InicializirajEnoBazo(Baza:TFDConnection);
    procedure InicializirajBaze;
    procedure PreveriBaze;
    procedure PreveriTabele;
    function PravilnaBaza(Baza:TFDConnection):Boolean;
    { Vrne True, ce je baza ena izmed inicializiranih baz }
  end;

var
  dmBazeROS: TdmBazeROS;

implementation

{$R *.DFM}

uses
  IniFiles, AppGlob, FireDAC.Stan.Param, FireDAC.DatS, FireDAC.DApt.Intf, 
  FireDAC.DApt, FireDAC.Comp.DataSet;


procedure TdmBazeROS.InicializirajEnoBazo(Baza:TFDConnection);
var
  DriverName : string;
begin
  Baza.Connected := False;
  Baza.params.clear;
  FDalje := False;
  Timer.Enabled := True;      
  FTekocaBaza := Baza.ConnectionName+'/'+Baza.DriverName;
  while not FDalje do
    try
      DriverName := IniFile.ReadString('DRIVER',Baza.ConnectionName,Baza.DriverName);
      if (DriverName<>'') and (DriverName[1]<>'*') then
        begin
          Baza.DriverName := DriverName;
          IniFile.ReadSectionValues(Baza.ConnectionName,Baza.Params);
          Baza.Connected := True;
        end;
      Timer.Enabled := False;
      FDalje :=True;
    except
    end;
end;


procedure TdmBazeROS.InicializirajBaze;
var
  IPath : string;
  IniFile:TIniFile;

begin
  IPath := IniFileName;
  if IPath<>'' then
    begin
      IniFile := TIniFile.Create(IPath);
      try
        InicializirajEnoBazo(dbFakt);
        InicializirajEnoBazo(dbGastro);
        InicializirajEnoBazo(dbRecepcija);
        InicializirajEnoBazo(dbSkupni);
        InicializirajEnoBazo(dbRecepcija1);
        InicializirajEnoBazo(dbZdravstvo);
        InicializirajEnoBazo(dbPsr);
      finally
        IniFile.Free;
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
    SplosnaNapaka('Napaka v imenu gonilnika za '+TekocaBaza)
  else
    begin
      Params := TStringList.Create;
      IniFile.ReadSectionValues(Baza.ConnectionName,Params);
      for I:=0 to Params.Count-1 do
        begin
          if Baza.Params[I]<>Params[I] then
            SplosnaNapaka('Napaka v parametrih pri '+TekocaBaza);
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
        PreveriEnoBazo(dbFakt);
        PreveriEnoBazo(dbRecepcija);
        PreveriEnoBazo(dbGastro);
        PreveriEnoBazo(dbSkupni);
        PreveriEnoBazo(dbRecepcija1);
        PreveriEnoBazo(dbZdravstvo);
        PreveriEnoBazo(dbPsr);
      finally
        IniFile.Free;
      end;
    end;
end;

procedure TdmBazeROS.dmBazeFaktureCreate(Sender: TObject);
begin
  InicializirajBaze;
  PreveriBaze;
end;


procedure TdmBazeROS.TimerTimer(Sender: TObject);
begin
  SplosnaNapaka('Priklop na server ni uspel ! - okvara na omrezenju (kabel, linija, server,...) !');
  Application.Terminate;
end;

function TdmBazeROS.PravilnaBaza(Baza:TFDConnection):Boolean;
begin
  Result := (Baza=nil) or (Baza=dbFakt) or (Baza=dbRecepcija) or
            (Baza=dbRecepcija1) or (Baza=dbGastro) or (Baza=dbSkupni) or
            (Baza=dbZdravstvo)or (Baza=dbPsr);
end;

procedure TdmBazeROS.PreveriTabele;
var
  I,J : Integer;
begin
  for I:=0 to Screen.DataModuleCount-1 do
   with Screen.DataModules[I] do
     begin
       for J:=0 to ComponentCount-1 do
         if Components[J] is TFDTable then
           with Components[J] as TFDTable do
             if not PravilnaBaza(DataBase) then
               SplosnaNapaka('Napaèna baza v tabeli '+Screen.DataModules[I].Name+'/'+TableName);
     end;
end;

end.
