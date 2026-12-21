unit BazeROS;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, DB, ExtCtrls, FireDAC.Stan.Intf, FireDAC.Stan.Option, 
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def, 
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Comp.Client, 
  FireDAC.Stan.Param, FireDAC.DatS, FireDAC.DApt.Intf, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.VCLUI.Wait;

type
  TdmBazeROS = class(TDataModule)
    dbRecepcija: TFDConnection;
    dbGastro: TFDConnection;
    Timer: TTimer;
    dbZdravstvo: TFDConnection;
    dbKronologija: TFDConnection;
    sqlRecon: TFDQuery;
    procedure dmBazeFaktureCreate(Sender: TObject);
    procedure TimerTimer(Sender: TObject);
  private
    { Private declarations }
    pomg,pomp:String;
    FTekocaBaza : string;
    FDalje : Boolean;
    FUporabnik   : Integer;
    FImeUp       : string;
    FPrioriteta  : Integer;
    FPrivilegiji : string;
    FNovaPrijava : Boolean;
  protected
    function GesloToHex(const G:string):string;
    function HexToGeslo(const H:string):string;
  public
    { Public declarations }
    function KodiranoGeslo(Geslo:string):string;
    procedure InicializirajEnoBazo(Baza:TFDConnection);
    procedure InicializirajBaze;
    procedure PreveriBaze;
    //procedure PreveriTabele;
    function PravilnaBaza(Baza:TFDConnection):Boolean;
    function Reconnect:Boolean;
    { Vrne True, ce je baza ena izmed inicializiranih baz }
  end;

var
  dmBazeROS: TdmBazeROS;

implementation

{$R *.DFM}

uses
  IniFiles, AppGlob;

var
  IPath : string;
  IniFile:TIniFile;
  DriverName : string;
  CaseInsensitive : Boolean = True;
  KodaZaKodiranje : string = 'Zrinski';

procedure TdmBazeROS.InicializirajEnoBazo(Baza:TFDConnection);

  function JeCrka(znak : char) : boolean;
  begin
    Result := znak in ['G'..'Z','g'..'z'];   { kontrola prve èrke, ki naj ne bo iz nabora HEX-a - problem FAK0 }
  end;

begin
  FNovaPrijava:=True;
  Baza.Connected := False;
  Baza.params.clear;
  FDalje := False;
  Timer.Enabled := True;
  FTekocaBaza := Baza.ConnectionName+'/'+Baza.DriverName;
  while not FDalje do
    try
      DriverName := IniFile.ReadString('DRIVER',Baza.ConnectionName,Baza.DriverName);
      IniFile.ReadSectionValues(Baza.ConnectionName,Baza.Params);
      pomg:=IniFile.ReadString(Baza.ConnectionName,'USER NAME',Baza.ConnectionName);
      pomp:=IniFile.ReadString(Baza.ConnectionName,'PASSWORD',Baza.ConnectionName);

      if Encrypt_prm AND (not JeCrka(pomp[1])) then begin
        {POMG:=KODIRANOGESLO(POMG);}
        {pomg:=KODIRANOGESLO(POMG);}
        POMP:=KODIRANOGESLO(POMP);
        {POMP:=KODIRANOGESLO(POMP);}
      end;

      if DriverName='ODBC' then Begin
         Baza.ConnectionDefName :=IniFile.ReadString(Baza.ConnectionName,'ALIAS',Baza.ConnectionName);
         try
           Baza.Params.Values['USER NAME'] :=POMG;
           Baza.Params.Values['PASSWORD'] :=pomp;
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
          Baza.Params.Values['USER NAME'] :=pomg;
          Baza.Params.Values['PASSWORD'] :=pomp;
          Baza.Connected := True;
        end;
      end;
      Timer.Enabled := False;
      FDalje :=True;
    except
      on E:EFDDBEngineException do
        begin
          ShowMessage('Napaka pri odpiranju baz podatkov (BDE-ROS) #'+
                      IntToHex(E.Errors[0].Message,4));
          FDalje:=True;
        end
      else
        Fdalje:=True;
        Halt;
    end;
end;

function TdmBazeROS.Reconnect:Boolean;
Begin
  result:=true;

  try
    sqlRecon.Close;
    if MSSQL then
       sqlRecon.SQL.Text:='SELECT * FROM  IMPULZI_AI';
    if ORACLE then
       sqlRecon.SQL.Text:='SELECT SYSDATE FROM DUAL';
    sqlRecon.Open;
  except
    try
      dbRecepcija.Connected := false;
      dbRecepcija.Connected := True;
      result:=true;
    except
      result:=False;
    end;
  end;
end;

procedure TdmBazeROS.InicializirajBaze;

begin
  IPath := IniFileName;
  if IPath<>'' then
    begin
      IniFile := TIniFile.Create(IPath);

      Encrypt_prm := false;
      Encrypt_prm := IniFile.ReadString('PARAMETRI','ENCRYPT','0') = '1';

      IPath := IniFile.ReadString('PARAMETRI','PotDoIniBaz','*');
      if IPath<>'*' then
        begin
          IniFile.Free;
          if ExtractFileName(IPath)=IPath then
            IPath := ExeFilePath+IPath;
          IniFile := TIniFile.Create(IPath);
        end;
      try
        if IniFile.ReadInteger('PARAMETRI','MSSQL',0) > 0 then Begin
           MSSQL:=True;
           Oracle:=False;
        end
        else Begin
           MSSQL:=False;
           Oracle:=True;
        end;
//        InicializirajEnoBazo(dbGastro);
        InicializirajEnoBazo(dbRecepcija);
//        InicializirajEnoBazo(dbZdravstvo);
//        InicializirajEnoBazo(dbKronologija);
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
      IPath := IniFile.ReadString('PARAMETRI','PotDoIniBaz','*');
      if IPath<>'*' then
        begin
          IniFile.Free;
          if ExtractFileName(IPath)=IPath then
            IPath := ExeFilePath+IPath;
          IniFile := TIniFile.Create(IPath);
        end;
      try
        PreveriEnoBazo(dbRecepcija);
        {PreveriEnoBazo(dbGastro);
        PreveriEnoBazo(dbZdravstvo);
        PreveriEnoBazo(dbKronologija);}
      finally
        IniFile.Free;
      end;
    end;
end;

procedure TdmBazeROS.dmBazeFaktureCreate(Sender: TObject);
begin
  InicializirajBaze;
  {PreveriBaze;}
end;


procedure TdmBazeROS.TimerTimer(Sender: TObject);
begin
  SplosnaNapaka('Priklop na server ni uspel ! - okvara na omrezenju (kabel, linija, server,...) !');
  Application.Terminate;
end;

function TdmBazeROS.PravilnaBaza(Baza:TFDConnection):Boolean;
begin
  Result := (Baza=nil) or  (Baza=dbRecepcija)  or (Baza=dbGastro) or (Baza=dbZdravstvo);
end;

{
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
}

function TdmBazeROS.KodiranoGeslo(Geslo:string):string;
var
  I,J : Integer;
begin
  Result := Geslo;

  if FNovaPrijava then
    Result := HexToGeslo(Result);

  if CaseInsensitive then
    Result := UpperCase(Result);
  J := 1;
  for I:=1 to Length(Result) do
    begin
      Result[I] := Chr(Ord(Result[I]) xor Ord(KodaZaKodiranje[J]));
      Inc(J);
      if J>Length(KodaZaKodiranje) then
        J := 1;
    end;
  {if FNovaPrijava then
    Result := GesloToHex(Result);}
end;

function TdmBazeROS.GesloToHex(const G: string): string;
var
  I : Integer;
begin
  Result := '';
  for I:=1 to Length(G) do
    Result := Result+IntToHex(Ord(G[I]),2);
end;

function TdmBazeROS.HexToGeslo(const H: string): string;
var
  I : Integer;
begin
  Result := '';
  I :=1;
  while I<Length(H) do
    begin
      Result := Result+Chr(StrToInt('$'+System.Copy(H,I,2)));
      I := I+2;
    end;
end;


end.
