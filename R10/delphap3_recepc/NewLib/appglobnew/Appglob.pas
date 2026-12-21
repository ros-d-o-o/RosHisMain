unit AppGlob;

interface

uses DB,Forms,Windows,SysUtils,Controls,StdCtrls,Classes, TMDataM;

const
  { kostante za osnovne vrste operacije }
  voDodajanje = 0;
  voSpreminjanje = 1;
  voBrisanje = 2;
  voVpogled = 3;

  { nacin kako naj se neka komponenta unici, ce je kreirana dinamicno }
  nuUniciTakoj = 0;  { sprosti se takoj }
  nuUniciZFormo = 1; { sprosti se sele, ko se unici glavna forma }
  nuNeUnici = 2;     { sprosti se sele ob zakljucku aplikacije }
   
  { imena mesecev }
  Meseci : array[0..12] of string[9] =
    ('Otvoritev','Januar','Februar','Marec','April','Maj','Junij','Julij',
     'Avgust','September','Oktober','November','December');

var
  { imena mesecev }
  Oracle          : Boolean;
  MsSql           : Boolean;
  DB2             : Boolean;
  TabelaZaSekvence : Boolean;

{  -- Splosne funkcije }
function GetFileSize(const FileName: string): LongInt;
function FileDateTime(const FileName: string): TDateTime;

function IsNumber(const Str:string):Boolean;
{ Preveri ali je podani niz stevilo }
function IntToZeroStr(Number,Digits : Integer):string;
{ IntToStr zero PFDed }

{ -- Splosna sporocila in opozorila }
function SplosnoBrisanje(DataSet : TMTable;const Sporocilo:string):Boolean;
{ Brisanje po potrditvi }
procedure SplosnaNapaka(const Sporocilo:string);
{ Sporocilo o napaki }

{-- Avtomatizacija dela s komponentami }
function DolociBaznoIme(const Ime,Predpona,Pripona:string):string;
{ Iz imena z morebitnim Predpono in Pripono izloci bazno ime komponente }
function PoisciFormo(const Ime:string):TForm;
{ Vrne formo s podanim imenom ali nil. }
function PoisciPodatkovniModul(const Ime:string):TDataModule;
{ Vrne podatkovni modul s podanim imenom ali nil. }

{-- Pomozne rutine za delo z .INI datotekami }
function LoadStringsFromIniFile(ImeSekcije:string;Seznam:TStrings):Boolean;
{ Napolni seznam stringov iz sekcije Ini datoteke }
function LoadStringsFromIniFileItem(ImeSekcije,ImeParametra:string;Seznam:TStrings):Boolean;
{ Napolni seznam stringov iz enega parametra znotraj sekcije Ini datoteke }

{-- Procedura, ki zamenja fonte na formi }
procedure ZamenjajFonte(Forma:TForm;const IniFileName,Sekcija:string);
{ Preslikava fontov je dolocena v IniFajlu pod podano sekcijo.
  Zapisi so oblike: Stari font=Novi font.
}

{ Pomozne procedure za delo z nizi znaklov }
function LeftPadChr(const Niz:string;Len:Integer;Ch:Char):string;
function LeftPad(const Niz:string;Len:Integer):string;
function PFDChr(const Niz:string;Len:Integer;Ch:Char):string;
function PFD(const Niz:string;Len:Integer):string;
procedure YuAsciiTo1250(var Niz:string);
Function W1250To852(Niz:string):String;
Function W1250ToYu(Niz:String):String;
Function YuTo1250(Niz:string):String;
function vvPiko(Str:string): String; //V stringu vse vejice zamenja s piko
Function FormatSQLDate(Datum : TDateTime) : String;
Function FormatSQLDateTime(DatumUra : TDateTime) : String;
Function FormatSQLTime(Ura : TDateTime) : String;
Function FormatSQLDecode(Polje : String; IfThenElse : Variant):String;
Function FormatSQLDummy(OracleString, MsSQLString : String) : String;

{ Zaokrozitev tolarskih zneskov }
function ZaokroziSIT(Znesek:Double):Double;

{ Niz z elementi locen s podpicji pretvori v StringList }
function ParseSemicolonString(Str:string):TStringList;

var
  ExeFilePath : string; { Pot do izvajalne .EXE datoteke }
  IniFileName : string; { Pot in ime skupne .INI datoteke ali '', ce je ni }
                        { Ime je doloceno s prvim parametrom (ParamStr(1)) }

  { kako se po defoltu unicijo dinamicno kreirani objekti }
  PrivzetiNacinUnicenja : Integer = nuUniciTakoj;

{ delo z vec jeziki }
type
  TMultiLanguageInterface = class
  protected
    FLanguage : Integer;
    FLanguages : TStringList;

    procedure SetLanguage(Value:Integer);virtual;abstract;
    function Translate(Native: string): string;virtual;abstract;
  public
    procedure Bind(Form:TComponent);virtual;abstract;
    procedure BindExt(Form:TComponent);virtual;abstract;
    procedure UnBind(Form:TComponent);virtual;abstract;

    property Language : Integer read FLanguage write SetLanguage;
    property Languages : TStringList read FLanguages;
  end;

var
  MultiLanguageInterface : TMultiLanguageInterface;

function Translate(Native: string): string;
{ Izvede prevod }
procedure BindMultiLanguage(Form:TComponent);
{ Poveze formo z osnovnim sistemom prevajanja }
procedure BindMultiLanguageExt(Form:TComponent);
{ Poveze formo z razsirjenim sistemom prevajanja }
procedure UnBindMultiLanguage(Form:TComponent);
{ Prekine povezavo forme z osnovnim sistemom prevajanja }
procedure SetLanguage(Language:Integer);

implementation

uses
  IniFiles;

{  -- Splosne funkcije }

function IsNumber(const Str:string):Boolean;
{ preveri ali je podani niz stevilo }
var
  i : Integer;
begin
  Result := False;
  if Length(Str)=0 then
    Exit;
  for i := 1 to Length(Str) do
    if not (Str[i] in ['0'..'9']) then
      Exit;
  Result := True;
end;

function IntToZeroStr(Number,Digits : Integer):string;
{ IntToStr zero PFDed }
var
  i,len : Integer;
begin
  Result := IntToStr(Number);
  len := Length(Result);
  for i:=len+1 to Digits do
    Result := '0'+Result;
end;

{ -- Splosna sporocila in opozorila }

function SplosnoBrisanje(DataSet : TMTable;const Sporocilo:string):Boolean;
{ Brisanje po potrditvi }
var
  Spor : string;
begin
  Result := False;
  if Sporocilo='' then
    Spor := Translate('Brišem tekoèi zapis ?')
  else
    Spor := Translate(Sporocilo);
  if Application.MessageBox(PChar(Spor), PChar(Translate('Brisanje')),
                            MB_ICONINFORMATION+MB_YESNO) = IDYES then
    begin
      DataSet.Delete;
      Result := True;
    end;
end;

procedure SplosnaNapaka(const Sporocilo:string);
{ Sporocilo o napaki }
begin
  Application.MessageBox(PChar(Sporocilo), 'Napaka',MB_ICONHAND+MB_OK);
end;

function DolociBaznoIme(const Ime,Predpona,Pripona:string):string;
{ Iz imena z morebitnim Predpono in Pripono izloci bazno ime komponente }
var
  ILen,PLen,SLen : Integer;
  IZac,IKon : Integer;
begin
  ILen := Length(Ime);
  PLen := Length(Predpona);
  SLen := Length(Pripona);
  if (PLen>0) and (ILen>PLen) and (CompareText(Copy(Ime,1,PLen),Predpona)=0) then
    IZac := PLen+1
  else
    IZac := 1;
  if (SLen>0) and (ILen>SLen) and (CompareText(Copy(Ime,ILen-Slen+1,SLen),Pripona)=0) then
    IKon := ILen-SLen
  else
    IKon := ILen;
  Result := Copy(Ime,IZac,IKon-IZac+1);
end;

function PoisciFormo(const Ime:string):TForm;
{ Vrne formo s podanim imenom ali nil. }
var
  I : Integer;
begin
  for I := 0 to Screen.FormCount - 1 do
  begin
    Result := Screen.Forms[I];
    if CompareText(Ime, Result.Name) = 0 then Exit;
  end;
  Result := nil;
end;

function PoisciPodatkovniModul(const Ime:string):TDataModule;
{ Vrne podatkovni modul s podanim imenom ali nil. }
var
  I : Integer;
begin
  for I := 0 to Screen.DataModuleCount - 1 do
  begin
    Result := Screen.DataModules[I];
    if CompareText(Ime, Result.Name) = 0 then Exit;
  end;
  Result := nil;
end;

function LoadStringsFromIniFile(ImeSekcije:string;Seznam:TStrings):Boolean;
{ Napolni seznam stringov iz ene sekcije Ini datoteke }
begin
  Seznam.Clear;
  Result := False;
  if IniFileName='' then
    Exit;
  with TIniFile.Create(IniFileName) do
    begin
      ReadSection(ImeSekcije,Seznam);
      Free;
    end;
  Result := Seznam.Count>0;
end;

function LoadStringsFromIniFileItem(ImeSekcije,ImeParametra:string;Seznam:TStrings):Boolean;
{ Napolni seznam stringov iz enega parametra znotraj sekcije Ini datoteke }
var
  Vrstica : string;
  I : Integer;
begin
  Seznam.Clear;
  Result := False;
  if IniFileName='' then
    Exit;
  with TIniFile.Create(IniFileName) do
    begin
      Vrstica := ReadString(ImeSekcije,ImeParametra,'');
      if Vrstica = '' then Exit;
      repeat
        I := Pos(',',Vrstica);
        if I=0 then
          begin
            if Vrstica<>'' then
              Seznam.Add(Trim(Vrstica))
          end
        else
          begin
            Seznam.Add(Trim(System.Copy(Vrstica,1,I-1)));
            Vrstica := System.Copy(Vrstica,I+1,999);
          end;
      until I=0;
      Free;
    end;
  Result := Seznam.Count>0;
end;

{ pomozni razred za dostop do skritih propertiyev }
type
  TmpClass = class(TControl)
  public
    property ParentFont;
    property Font;
  end;

procedure ZamenjajFonte(Forma:TForm;const IniFileName,Sekcija:string);
{ Preslikava fontov je dolocena v IniFajlu pod podano sekcijo.
  Zapisi so oblike: Stari font=Novi font.
}
var
  Seznam : TStringList;
  IniFile : TIniFile;
  FName  : string;
  I : Integer;
begin
  Seznam := TStringList.Create;
  IniFile := TIniFile.Create(IniFileName);
  try
    IniFile.ReadSectionValues(Sekcija,Seznam);
    if Seznam.Count>0 then
      with Forma do
        for I:=0 to ComponentCount-1 do
          if (Components[I] is TControl) and
             not TmpClass(Components[I]).ParentFont then
            with TmpClass(Components[I]) do
              begin
                FName := Seznam.Values[Font.Name];
                if FName<>'' then
                  Font.Name := FName;
              end;
  finally
    IniFile.Free;
    Seznam.Free;
  end;
end;

function LeftPadChr(const Niz:string;Len:Integer;Ch:Char):string;
var
  Delta : Integer;
begin
  Delta := Len-Length(Niz);
  if Delta<=0 then
    Result := Niz
  else
    Result := StringOfChar(Ch,Delta)+Niz;
end;

function LeftPad(const Niz:string;Len:Integer):string;
begin
  Result := LeftPadChr(Niz,Len,' ');
end;

function PFDChr(const Niz:string;Len:Integer;Ch:Char):string;
var
  Delta : Integer;
begin
  Delta := Len-Length(Niz);
  if Delta<=0 then
    Result := Niz
  else
    Result := Niz+StringOfChar(Ch,Delta);
end;

function PFD(const Niz:string;Len:Integer):string;
begin
  Result := PFDChr(Niz,Len,' ');
end;

procedure YuAsciiTo1250(var Niz:string);
var
  I : Integer;
begin
  for I := 1 to Length(Niz) do
    case Niz[I] of
{yuascii}
    '@': Niz[I] :=  'Ž'; { Z }
    '`': Niz[I] :=  'ž';  { z }
    '^': Niz[I] :=  'È';  { C }
    '~': Niz[I] :=  'è';  { c }
    ']': Niz[I] :=  'Æ';  { C }
    '}': Niz[I] :=  'æ';  { c }
    '[': Niz[I] :=  'Š';  { S }
    '|': Niz[I] :=  'ð';  { d }
    '\': Niz[I] :=  'Ð';  { D }
    '{': Niz[I] :=  'š';  { s }
{852}
    '¦': Niz[I] :=  'Ž'; { Z }
    '§': Niz[I] :=  'ž';  { z }
    '¬': Niz[I] :=  'È';  { C }
    'Ÿ': Niz[I] :=  'è';  { c }
    '': Niz[I] :=  'Æ';  { C }
    '†': Niz[I] :=  'æ';  { c }
    'æ': Niz[I] :=  'Š';  { S }
    'Ð': Niz[I] :=  'ð';  { d }
    'Ñ': Niz[I] :=  'Ð';  { D }
    'ç': Niz[I] :=  'š';  { s }
    end;
end;

Function YuTo1250(Niz:string):String;
var
  I : Integer;
begin
  for I := 1 to Length(Niz) do
    case Niz[I] of
{yuascii}
    '@': Niz[I] :=  'Ž'; { Z }
    '`': Niz[I] :=  'ž';  { z }
    '^': Niz[I] :=  'È';  { C }
    '~': Niz[I] :=  'è';  { c }
    ']': Niz[I] :=  'Æ';  { C }
    '}': Niz[I] :=  'æ';  { c }
    '[': Niz[I] :=  'Š';  { S }
    '|': Niz[I] :=  'ð';  { d }
    '\': Niz[I] :=  'Ð';  { D }
    '{': Niz[I] :=  'š';  { s }
{852}
    '¦': Niz[I] :=  'Ž'; { Z }
    '§': Niz[I] :=  'ž';  { z }
    '¬': Niz[I] :=  'È';  { C }
    'Ÿ': Niz[I] :=  'è';  { c }
    '': Niz[I] :=  'Æ';  { C }
    '†': Niz[I] :=  'æ';  { c }
    'æ': Niz[I] :=  'Š';  { S }
    'Ð': Niz[I] :=  'ð';  { d }
    'Ñ': Niz[I] :=  'Ð';  { D }
    'ç': Niz[I] :=  'š';  { s }
    end;
    Result:=niz;
end;

Function W1250To852(Niz:string):string;
var
  I : Integer;
begin
  for I := 1 to Length(Niz) do
    case Niz[I] of
{852}
    'Ž': Niz[I] :=  '¦';  { Z }
    'ž': Niz[I] :=  '§';  { z }
    'È': Niz[I] :=  '¬';  { C }
    'è': Niz[I] :=  'Ÿ';  { c }
    'Æ': Niz[I] :=  '';  { C }
    'æ': Niz[I] :=  '†';  { c }
    'Š': Niz[I] :=  'æ';  { S }
    'ð': Niz[I] :=  'Ð';  { d }
    'Ð': Niz[I] :=  'Ñ';  { D }
    'š': Niz[I] :=  'ç';  { s }
    end;
    Result:=niz;
end;

Function W1250ToYu(Niz:String):String;
var
  I : Integer;
begin
  for I := 1 to Length(Niz) do
    case Niz[I] of
{YuAscii}
    'Ž': Niz[I] :=  '@';  { Z }
    'ž': Niz[I] :=  '`';  { z }
    'È': Niz[I] :=  '^';  { C }
    'è': Niz[I] :=  '~';  { c }
    'Æ': Niz[I] :=  ']';  { C }
    'æ': Niz[I] :=  '}';  { c }
    'Š': Niz[I] :=  '[';  { S }
    'ð': Niz[I] :=  '|';  { d }
    'Ð': Niz[I] :=  '\';  { D }
    'š': Niz[I] :=  '{';  { s }
    end;
    Result:=niz;
end;

function vvPiko(Str:string): String;
{ Zamenja v nizu vejice s piko}
var
  i : Integer;
begin
  Result := '';
  if Length(Str)=0 then
    Exit;
  for i := 1 to Length(Str) do
    if Str[i] = ','  then Str[i] := '.';

  Result := Str;
end;


function ZaokroziSIT(Znesek:Double):Double;
{ Zaokrozitev tolarskih zneskov }
var
  Celo : string;
  Pare : string;
  Povecaj:Boolean;
begin
  Celo := FormatFloat('############0.00',Znesek);
  Pare := Copy(Celo,Length(celo)-1,2); {od celega -2 decimalke}
  Celo := Copy(Celo,1,Length(celo)-3); {od celega -3 decimalke, + decimalna vejica}
  Povecaj := False;
  if Pare<'25' then
    Pare := '00'
  else if Pare<='75' then
    Pare := '50'
  else
    begin
      Pare := '00';
      Povecaj := True;
    end;
  Result := StrToFloat(Celo+DecimalSeparator+Pare);
  if Povecaj then
    Result := Result+1;
end;

{ Niz z elementi locen s podpicji pretvori v StringList }
function ParseSemicolonString(Str:string):TStringList;
var
  I : Integer;
begin
  Result := TStringList.Create;
  I := Pos(';',Str);
  while I>0 do
    begin
      Result.Add(System.Copy(Str,1,I-1));
      Str := System.Copy(Str,I+1,999);
      I := Pos(';',Str);
    end;
  Result.Add(Str);
end;

function Translate(Native: string): string;
{ Izvede prevod }
begin
  if MultiLanguageInterface<>nil then
    Result := MultiLanguageInterface.Translate(Native)
  else
    Result := Native;
end;

procedure BindMultiLanguage(Form:TComponent);
{ Poveze formo z osnovnim sistemom prevajanja }
begin
  if MultiLanguageInterface<>nil then
    MultiLanguageInterface.Bind(Form);
end;

procedure BindMultiLanguageExt(Form:TComponent);
{ Poveze formo z razsirjenim sistemom prevajanja }
begin
  if MultiLanguageInterface<>nil then
    MultiLanguageInterface.BindExt(Form);
end;

procedure UnBindMultiLanguage(Form:TComponent);
{ Prekine povezavo forme z osnovnim sistemom prevajanja }
begin
  if MultiLanguageInterface<>nil then
    MultiLanguageInterface.UnBind(Form);
end;

function FileDateTime(const FileName: string): System.TDateTime;
begin
  Result := FileDateToDateTime(FileAge(FileName));
end;

function GetFileSize(const FileName: string): LongInt;
var
  SearchRec: TSearchRec;
begin
  if FindFirst(ExpandFileName(FileName), faAnyFile, SearchRec) = 0 then
    Result := SearchRec.Size
  else Result := -1;
end;

procedure SetLanguage(Language:Integer);
begin
  if MultiLanguageInterface<>nil then
    MultiLanguageInterface.Language := Language;
end;

Function FormatSQLDate(Datum : TDateTime) : String;
Begin
  If Oracle then
     Result := 'TO_DATE('''+FormatDateTime('dd.mm.yyyy',Datum)+''',''DD.MM.YYYY'')'
  else
     if MsSql then
        Result := 'CONVERT(datetime,'''+FormatDateTime('dd.mm.yyyy',Datum)+''',104)';
End;

Function FormatSQLDateTime(DatumUra : TDateTime) : String;
 Begin
  If Oracle then
     Result :='TO_DATE('''+FormatDateTime('dd.mm.yyyy hh:nn:ss',DatumUra)+''',''DD.MM.YYYY HH24:MI:SS'')'
  else
     if MsSql then
       Result := 'CONVERT(datetime,'''+FormatDateTime('yyyy-mm-dd hh:nn:ss',DatumUra)+''',120)';
//       Result := 'CONVERT(datetime,'''+FormatDateTime('dd.mm.yyyy hh:nn:ss',DatumUra)+''',104)';
 End;

Function FormatSQLTime(Ura : TDateTime) : String;
 Begin
  If Oracle then
     Result :='TO_DATE('''+FormatDateTime('dd.mm.yyyy hh:nn:ss',Frac(Ura))+''',''DD.MM.YYYY HH24:MI:SS'')'
  else
     if MsSql then
        Result := ''''+FormatDateTime('hh:nn:ss',Ura)+'''';
 End;

Function FormatSQLDummy(OracleString, MsSQLString : String) : String;
 Begin
  If Oracle Then Result := OracleString Else
  If MsSql Then Result := MsSQLString;
 End;


Function FormatSQLDecode(Polje : String; IfThenElse : Variant):String;
 Var I   : Integer;
     Dim : Integer;
     St  : String;
 Begin
  Dim := VarArrayHighBound(IfThenElse,1)+1;
  If (Dim Mod 2 = 0) Or (Dim < 3) Then
   Begin
    Result := 'Napaka! Nepravilno število parametrov v funkciji "FormatSQLDecode"';
    Exit;
   End;

 If Oracle Then
  Begin
   St := ' DECODE('+Polje;
   For I := 0 To (Dim-1) Do
    Begin
     St := St + ','+IfThenElse[I];
    End;
    St := St + ') ';
  End Else

 If MsSQL Then
  Begin
   St := ' CASE '+Polje;
   For I := 0 To (Dim-2) Do
    Begin
     If I Mod 2 = 0 Then St := St + ' WHEN '+IfThenElse[I]
                    Else St := St + ' THEN '+IfThenElse[I];
    End;
    St := St + ' ELSE '+IfThenElse[Dim-1]+' END ';
  End;

 Result := St;

 End;



initialization
  { Pot in ime do izvajalne .EXE datoteke }
  ExeFilePath := ExtractFilePath(Application.ExeName);
  { Pot in ime skupne .INI datoteke ali '' }
  IniFileName := ParamStr(1);
  if IniFileName<>'' then
    if ExtractFileName(IniFileName)=IniFileName then
      IniFileName := ExeFilePath+IniFileName;
end.
