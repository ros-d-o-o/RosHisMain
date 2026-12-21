unit BtrAlias;
interface
uses Classes;

const
  BtrAliasIniDat = 'BtrAlias.ini';

type
  TBtrAliasList = class(TStringList)
  private
    FImeIni   : string;
    FModified : Boolean;
  public
    constructor Create;
    procedure Inicializiraj(ImeIni:string);
    procedure Shrani;

    function IsBtrieveAlias(const Alias:string):Boolean;
    function GetBtrieveAliasPath(const Alias:string;var Path:string):Boolean;
    function SetBtrieveAliasPath(const Alias:string;Path:string):Boolean;

    procedure DodajImena(List:TStrings);

    property  Modified : Boolean read FModified;
  end;

var
  BtrAliasList : TBtrAliasList;

implementation

uses
  SysUtils,Windows,IniFiles{,Dialogs};

{ TBtrAliasList }

constructor TBtrAliasList.Create;
begin
  inherited Create;
  Inicializiraj(BtrAliasIniDat);
end;

procedure TBtrAliasList.Inicializiraj(ImeIni:string);
var
  Pot : string;
  PPot : array[0..255] of Char;
  BtrIni : TIniFile;

begin
  try
    Pot := '';
    if ExtractFilePath(ImeIni)='' then
      begin
        Pot := ExtractFilePath(ParamStr(0));
        if FileExists(Pot+ImeIni) then
          { nasli }
        else if FileExists('..\'+ImeIni) then
          Pot := '..\'
        else if FileExists('..\..\'+ImeIni) then
          Pot := '..\..\'
        else
          begin
            GetWindowsDirectory(PPot,255);
            Pot := PPot;
            if Pot='' then
              Exit;
            if Pot[Length(Pot)]<>'\' then
              Pot := Pot+'\';
            if not FileExists(Pot+ImeIni) then
              Exit;
          end;
      end;
    FImeIni := Pot+ImeIni;
    BtrIni := TIniFile.Create(FImeIni);
    BtrIni.ReadSectionValues('Aliases',Self);
//    UseBtrDates :=
//      UpperCase(BtrInit.ReadString('Btr settings','UseBtrDates','YES'))='YES';
    BtrIni.Free;
  except
    Clear;
  end;
  FModified := False;
//  ShowMessage('Inicializacija koncana');
end;

procedure TBtrAliasList.Shrani;
var
  I : Integer;
  Ime : string;
  BtrIni : TIniFile;
begin
  if FModified and (FImeIni<>'') then
    begin
      BtrIni := TIniFile.Create(FImeIni);
      BtrIni.EraseSection('Aliases');
      for I:=0 to Count-1 do
        begin
          Ime := Names[I];
          BtrIni.WriteString('Aliases',Ime,Values[Ime]);
        end;
      BtrIni.Free;
    end;
end;

procedure TBtrAliasList.DodajImena(List:TStrings);
var
  I : Integer;
begin
  for I:=0 to Count-1 do
    List.Add(Names[I]);
end;

function TBtrAliasList.IsBtrieveAlias(const Alias:string):Boolean;
begin
  Result := IndexOfName(Alias)>=0;
end;

function TBtrAliasList.GetBtrieveAliasPath(const Alias:string;var Path:string):Boolean;
var
  I:integer;
begin
  I := IndexOfName(Alias);
  Result := I>=0;
  if Result then
    Path := Values[Alias];
end;

function TBtrAliasList.SetBtrieveAliasPath(const Alias:string;Path:string):Boolean;
var
  I:integer;
begin
  I := BtrAliasList.IndexOfName(Alias);
  Result := I>=0;
  if Result then
    BtrAliasList.Values[Alias] := Path
  else
    BtrAliasList.Add(Alias+'='+Path);
  FModified := True;
end;

initialization
  BtrAliasList := TBtrAliasList.Create;
end.
