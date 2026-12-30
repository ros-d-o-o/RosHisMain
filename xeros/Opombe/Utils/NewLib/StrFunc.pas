//last modification: 03.01.2000 mh
unit StrFunc;

{----------------------------------------------------------------------------------
SUBJECT: Rutine za delo s Stringi.

VARIABLE--------------------------------------------------------------------
var iPadLogic: array [0..3, 1..3] of string =
 ( ('','',''),                    // 0 - default for security
   ('L',' ',''),                  // 1 - integer
   ('L',' ','###,###,###,###.00'),// 2 - float
   ('R',' ','')                   // 3 - string
 );
       Logika z Defaulti za iPad Funkcijo .

FUNKCIJE-----------------------------------------------------------------------

apo(S)             stringu prilepi spredaj in zadaj apostrof
NVL(S,ns)                  èe je S='' vrne ns drugaèe pa S
DvaApostrofa(S)      Apostrof zamenja z dvema

LTrim(S)           Trim Reže Vodeèe ali(in) Sledeèe Znake oz. Stringe .
RTrim(S)                 L ali R pred Trim pomeni Left ali Right,
Trim(S)                    èe tega prefiksa ni reže obe strani .
LTrim0(S)             Trim0 -> reže Nièle .
RTrim0(S)             TrimS -> reže Stringe .
Trim0(S)              samo Trim pa poreže #32 (Space)
LTrimS(S,ss)
RTrimS(S,ss)
TrimS(S,ss)

iPad(Variant,N)    IntelligentPad : poravnava glede na tip parametra, definirano preko iPadLogic
LPad(S,N)                PFD Fiksira String na Dolžino N,
RPad(S,N)                  pri tem ga polni z leve ali desne.
LPad0(S,N)             !!! èe je vhodni String veèji od N, vzeme samo prvih N znakov !!!
RPad0(S,N)
LPadS(S,N,ss)           Glede L, R ,0 in S v imenu funkcije velja enako kot pri Trim .
RPadS(S,N,ss)

RightStr(S,N)            Vrne zadnjih N znakov iz Stringa .
LeftStr(S,N)             Prvih N znakov .
MidStr(S,N)              Vrne N znakov iz sredine Stringa .

StrOfStr(ss,N)             Iz ss Kreira String Dolžine N .

IsStrInt(S)              Preveri èe je String Pravilen Integer .
Str2Float(S)             vrne double ; dela z vejico in piko
Float2Str(S)             ! decimalna pika

RomanToInt(S)                    Iz rimskega števila Vrne Integer .
IntToRoman(Int)                 Integer spremeni v Rimsko število .

ListToStr(TStringList,Delimiter)                            StringList zlepi v String .
StrToList(S,Delimiter)                                         String Razbije v StringList .
StrFixToList(S, VarArrayOf([N,N,...,N]) )              Razbije Fiksirani String V StringList

  //replace-ji delajo kot funkcija in procedura - 03.01.2000
Replace(S,os,ns,CaseSensitive)        V Stringu Zamenja Vse os z ns, +CaseSensitive.
ReplaceS(S,os,ns)                  Zamenja En Podstring ( L->R) .
ReplaceSA(S,os,ns)                   Zamenja Vse PodStringe.

PROCEDURE------------------------------------------------------------------------

DelFirst(S,N)              Iz stringa zbriše prvih N znakov.
DelLast(S,N)               Iz stringa zbriše zadnjih N znakov.

DelAlpha(S)
DelNumeric(S)                  Imena funkcij povejo vse .
DelAlphaNumeric(S)
DelNonAlpha(S)
DelNonNumeric(S)
DelNonAlphaNumeric(S)

DelS(S,ss)              Iz Stringa Pobriše PodString ( ! samo enega, levo -> desno) .
DelSA(S,ss)              Iz Stringa Pobriše Vse Podstringe .

Capitalize(S)            Vse Besede V Stringu Piše Z Veliko Zaèetnico. (Delimiter = Space)

Turn(S)                            Obrne string

InsertOver(ss,S,Pos)        Podstring položi na String, èe je treba ga razžiri .

-----------------------------------------------------------------------------------
Nekatere Funkcije in Procedure imajo Virtualni Interface.
sintaksa:

  v_OriginalnoIme(const Str:string):string;

manjkajoèe Parametre èrpajo iz A[i], i = [1..n]

  Arg(i:byte,Value:variant);

postavi    A[i] := Value;

-----------------------------------------------------------------------------------

ZA LAŽJE RAZUMEVANJE----------------------------------------------------------------
S  - vhodni string
ss - SubString
os - old string
ns - new string
N  - število znakov oz. dolžina stringa


OPOMBE----------------------------------------------------------------

Pod IMPLEMENTATION so Rutine Sortirane po Abecednem Vrstnem redu, zaradi CodeCompletition-a.

---------------------------------------------------------------------------------------}

interface
uses Classes;

  function DvaApostrofa(const Str:string):string;
  function LPad(const Str:string; const Len:integer):string;
  function LPad0(const Str:string; const Len:integer):string;
  function LPadS(const Str:string; const Len:integer; const SubStr:string):string;
  function LTrim(const Str:string):string;
  function LTrim0(const Str:string):string;
  function LTrimS(const Str:string; const SubStr:string):string;
  function RTrim(const Str:string):string;
  function RTrim0(const Str:string):string;
  function RTrimS(const Str:string; const SubStr:string):string;
  function Trim(const Str:string):string;
  function Trim0(const Str:string):string;
  function TrimS(const Str:string; const SubStr:string):string;
  function StrOfStr(const SubStr:string; const Len:integer):string;
  function RightStr(const Str:string; Len:integer):string;
  function PosEx(const Substr, S: string; Start: Integer): Integer;
  function LeftStr(const Str: string; const Len:integer):string;
  function MidStr(const Str: string; Len:integer):string;
  function RPad(const Str:string; const Len:integer):string;
  function RPad0(const Str:string; const Len:integer):string;
  function RPadS(const Str:string; const Len:integer; const SubStr:string):string;
  function iPad(const Value:variant; const Len:integer):string;
  function IsStrInt(const Str:string):boolean;
  function StrToList(const Str:string; const Delimiter:string):TStringList;
  function StrFixToList(const Str:string; const sDef:variant):TStringList;
  function ListToStr(const List:TStringList; const Delimiter:string):string;
  function IntToRoman(Value: Longint): String;
  function RomanToInt(Const S: String): LongInt;
  function apo(Const S:String): String;
  function NVL(Const Str,IfNull:String):String;
  function Str2Float(Const Str:String):Double;
  function Float2Str(Const Value:Double):String;
  function Replace(var Str:string; const OldS,NewS:string; const CaseSensitive:boolean):string;
  function ReplaceS(var Str:string; const OldS,NewS:string):string;
  function ReplaceSA(var Str:string; const OldS,NewS:string):string;

  procedure DelFirst(var Str:string; const Len:integer);
  procedure DelLast(var Str:string; Len:integer);
  procedure DelAlpha(var Str:string);
  procedure DelNonAlpha(var Str:string);
  procedure DelNumeric(var Str:string);
  procedure DelNonNumeric(var Str:string);
  procedure DelAlphaNumeric(var Str:string);
  procedure DelNonAlphaNumeric(var Str:string);
  procedure DelSA(var Str:string; const SubStr:string);
  procedure DelS(var Str:string; const SubStr:string);
  procedure Capitalize(var Str:string);
  procedure Turn(var Str:string);
  procedure InsertOver(const SubStr:string; var Str:string; const Index:integer);

  var iPadLogic: array [0..3, 1..3] of string =
    ( ('','',''),                    // 0 - default for security
      ('L',' ',''),                  // 1 - integer
      ('L',' ','###,###,###,##0.00'),// 2 - float
      ('R',' ','')                   // 3 - string
    );

//VIRTRUAL INTERFACE
  procedure Arg(const i:byte;const Ar:variant);

  function v_Capitalize(const Str:string):string;
  function v_DelFirst(const Str:string):string;
  function v_DelLast(const Str:string):string;
  function v_DelS(const Str:string):string;
  function v_DelSA(const Str:string):string;
  function v_LeftStr(const Str:string):string;
  function v_RightStr(const Str:string):string;
  function v_Replace(const Str:string):string;
  function v_ReplaceS(const Str:string):string;
  function v_ReplaceSA(const Str:string):string;
  function v_LPad(const Str:string):string;
  function v_LPad0(const Str:string):string;
  function v_RPad(const Str:string):string;
  function v_RPad0(const Str:string):string;

//-----------------------------------------------------------------------------------------
implementation
uses SysUtils;
var A: array [0..3]of variant;

function apo(const S:string):string;
begin
  Result:=''''+S+'''';
end;

procedure Arg(const i:byte;const Ar:variant);  //za Vitual Interface
begin
  A[i]:=Ar;
end;

procedure Capitalize(var Str:string);
var tempList:TStringList;
  i:integer;
begin
  tempList:=TStringList.Create;
  tempList:=StrToList(Str,' ');
  for i:=0 to tempList.Count-1 do
    if tempList[i]>'' then
      tempList[i] := UpperCase(tempList[i][1])[1] + copy(tempList[i],2,MaxInt);
  Str:=ListToStr(tempList,' ');
  tempList.Free;
end;

procedure DelAlpha(var Str:string);
var i:integer;
begin
  i:=1;
  while i <= Length(Str) do begin
    if (Str[i] in ['A'..'Z','a'..'z','è','È','š','Š','ž','Ž','æ','Æ','ð','Ð']) then
      delete(Str,i,1)
    else inc(i);
  end;
end;
procedure DelAlphaNumeric(var Str:string);
var i:integer;
begin
  i:=1;
  while i<=length(Str) do begin
    if (Str[i] in ['A'..'Z','a'..'z','è','È','š','Š','ž','Ž','æ','Æ','ð','Ð','0'..'9']) then
      delete(Str,i,1)
    else inc(i);
  end;
end;

procedure DelFirst(var Str:string; const Len:integer);
begin
  delete(Str,1,Len);
end;
procedure DelLast(var Str:string; Len:integer);
begin
  if len > Length(Str) then len := Length(Str);
  Str := copy(Str,1,Length(Str)-Len);
end;

procedure DelNonAlpha(var Str:string);
var i:integer;
begin
  i:=1;
  while i <= Length(Str) do begin
    if not (Str[i] in ['A'..'Z','a'..'z','è','È','š','Š','ž','Ž','æ','Æ','ð','Ð']) then
      delete(Str,i,1)
    else inc(i);
  end;
end;
procedure DelNonAlphaNumeric(var Str:string);
var i:integer;
begin
  i:=1;
  while i<=length(Str) do begin
    if not (Str[i] in ['A'..'Z','a'..'z','è','È','š','Š','ž','Ž','æ','Æ','ð','Ð','0'..'9']) then
      delete(Str,i,1)
    else inc(i);
  end;
end;
procedure DelNonNumeric(var Str:string);
var i:integer;
begin
  i:=1;
  while i <= Length(Str) do begin
    if not (Str[i] in ['0'..'9']) then
      delete(Str,i,1)
    else inc(i);
  end;
end;
procedure DelNumeric(var Str:string);
var i:integer;
begin
  i:=1;
  while i <= Length(Str) do begin
    if (Str[i] in ['0'..'9']) then
      delete(Str,i,1)
    else inc(i);
  end;
end;
procedure DelS(var Str:string; const SubStr:string);
begin
  ReplaceS(Str,SubStr,'');
end;
procedure DelSA(var Str:string; const SubStr:string);
begin
  ReplaceSA(Str,SubStr,'');
end;

function DvaApostrofa(const Str:string):string;
begin
  Result := Str;
  ReplaceSA(Result,'''','''''');
end;

function Float2Str(Const Value:Double):String;
var s:string;
begin
  try
    s:=FloatToStr(Value);
    Result:=ReplaceS(s,',','.');
  except
    RaiseLastWin32Error;
    Result:='';
  end;
end;

procedure InsertOver(const SubStr:string; var Str:string; const Index:integer);
begin
  delete(Str,Index,Length(SubStr));
  while Index > Length(Str)+1 do Str:=Str+' ';
  insert(SubStr,Str,Index);
end;

function iPad(const Value:variant; const Len:integer):string;
var i:integer;
begin
  Result:=Value;
  if VarType(Value) in [varSmallInt,varInteger,varSingle] then
  begin
    i := 1;
  end else
  if VarType(Value) in [varDouble,varCurrency] then
  begin
    Result:=FormatFloat(iPadLogic[2,3],Value);
    i := 2;
  end else
  if VarType(Value) = varString then
  begin
    i := 3;
  end else
  begin
    i := 0;
  end;

  if iPadLogic[i,1] = 'L' then Result:=LPadS(Result,Len,iPadLogic[i,2]) else
  if iPadLogic[i,1] = 'R' then Result:=RPadS(Result,Len,iPadLogic[i,2]);
end;

function IsStrInt(const Str:string):boolean;
begin
  Result:=StrToIntDef(Str,0)=StrToIntDef(Str,1);
end;

function IntToRoman(Value: Longint): string;
Label
  A500, A400, A100, A90, A50, A40, A10, A9, A5, A4, A1;
begin
  Result := '';
{$IFNDEF WIN32}
  if (Value > MaxInt * 2) then Exit;
{$ENDIF}
  while Value >= 1000 do begin
    Dec(Value, 1000); Result := Result + 'M';
  end;
  if Value < 900 then goto A500
  else begin
    Dec(Value, 900); Result := Result + 'CM';
  end;
  goto A90;
A400:
  if Value < 400 then goto A100
  else begin
    Dec(Value, 400); Result := Result + 'CD';
  end;
  goto A90;
A500:
  if Value < 500 then goto A400
  else begin
    Dec(Value, 500); Result := Result + 'D';
  end;
A100:
  while Value >= 100 do begin
    Dec(Value, 100); Result := Result + 'C';
  end;
A90:
  if Value < 90 then goto A50
  else begin
    Dec(Value, 90); Result := Result + 'XC';
  end;
  goto A9;
A40:
  if Value < 40 then goto A10
  else begin
    Dec(Value, 40); Result := Result + 'XL';
  end;
  goto A9;
A50:
  if Value < 50 then goto A40
  else begin
    Dec(Value, 50); Result := Result + 'L';
  end;
A10:
  while Value >= 10 do begin
    Dec(Value, 10); Result := Result + 'X';
  end;
A9:
  if Value < 9 then goto A5
  else begin
    Result := Result + 'IX';
  end;
  Exit;
A4:
  if Value < 4 then goto A1
  else begin
    Result := Result + 'IV';
  end;
  Exit;
A5:
  if Value < 5 then goto A4
  else begin
    Dec(Value, 5); Result := Result + 'V';
  end;
  goto A1;
A1:
  while Value >= 1 do begin
    Dec(Value); Result := Result + 'I';
  end;
end;

function LeftStr(Const Str:string; const Len:integer):string;
begin
  LeftStr := Copy(Str,1,Len);
end;

function ListToStr(const List:TStringList; const Delimiter:string):string;
var i:integer;
begin
  Result := '';
  for i := 0 to List.Count - 1 do Result := Result + Delimiter + List[i];
  Delete(Result, 1, Length(Delimiter));
end;

function LPad(const Str:string; const Len:integer):string;
var delta:integer;
begin
  Result := copy(Str,1,Len);
  delta := Len - Length(Result);
  Result := StrOfStr(' ',delta) + Result;
end;
function LPad0(const Str:string; const Len:integer):string;
var delta:integer;
begin
  Result := copy(Str,1,Len);
  delta := Len - Length(Result);
  Result := StrOfStr('0',delta)+Result;
end;
function LPadS(const Str:string; const Len:integer; const SubStr:string):string;
var delta:integer;
begin
  Result := copy(Str,1,Len);
  delta := Len - Length(Result);
  Result := StrOfStr(SubStr,delta)+Result;
end;

function LTrim(const Str:string):string;
var
  i,len: Integer;
begin
  len:=Length(Str);
  if len = 0 then begin Result:=''; exit; end;
  i := 1;
  while (i <= len) and (Str[i] = ' ') do Inc(i);
  Result := Copy(Str,i,len);
end;
function LTrim0(const Str:string):string;
var
  i,len: Integer;
begin
  len:=Length(Str);
  if len = 0 then begin Result:=''; exit; end;
  i := 1;
  while (i <= len) and (Str[i] = '0') do Inc(i);
  Result := Copy(Str,i,len);
end;
function LTrimS(const Str:string; const SubStr:string):string;
var
  len: Integer;
begin
  Result := Str;
  len:=Length(SubStr);
  while Pos(SubStr,Result)=1 do Delete(Result,1,len);
end;

function MidStr(const Str: string; Len:integer):string;
var
  size: Integer;
begin
  size:=length(Str);
  if Len > size then Len := size;
  MidStr := Copy(Str,((size - Len) div 2)+1,Len);
end;

function NVL(Const Str,IfNull:String):String;
begin
  if Str='' then Result:=IfNull
            else Result:=Str;
end;

function Replace(var Str:string; const OldS,NewS:string; const CaseSensitive:boolean):string;
var
  i:integer;
  tmpS:string;
begin
  tmpS:='';
  repeat
    if CaseSensitive then i := Pos(OldS,Str) else i:=Pos(LowerCase(OldS),lowercase(Str));
    if i > 0 then begin
      tmpS := tmpS + Copy(Str, 1, i-1) + NewS;
      Str := Copy(Str, i+Length(OldS), MaxInt);
    end else tmpS := TmpS + Str;
  until i <= 0;
  Str := tmpS;
  Result := tmpS;
end;
function ReplaceS(var Str:string; const OldS,NewS:string):string;
var OPos:integer;
begin
  OPos := Pos(OldS,Str);
  if OPos > 0 then begin
    delete(Str,OPos,Length(OldS));
    insert(NewS,Str,OPos);
  end;
  Result:=Str;
end;
function ReplaceSA(var Str:string; const OldS,NewS:string):string;
var List:TStringList;
begin
  List := StrToList(Str,OldS);
  try
    Str := ListToStr(List,NewS);
  finally
    List.Free;
  end;
  Result:=Str;
end;

function RightStr(const Str:string; Len:integer):string;
var
  size: Integer;
begin
  size:=Length(Str);
  if Len > size then Len := size;
  RightStr := Copy(Str,size-Len+1,Len);
end;

function PosEx(const Substr, S: string; Start: Integer): Integer;
var
  P: PChar;
begin
  Result := 0;
  if (Start > 0) and (Start < Length(S)) then
  begin
    P := AnsiStrPos(PChar(S) + Start - 1, PChar(SubStr));
    if P <> nil then
      Result := Integer(P) - Integer(PChar(S)) + 1;
  end;
end;

Function RomanToInt(Const S: String): LongInt;
Const
  RomanChars = ['C','D','I','L','M','V','X'];

  RomanValues: array['C'..'X'] of Word =
    (100,500,0,0,0,0,1,0,0,50,1000,0,0,0,0,0,0,0,0,5,0,10);
var
  Index, Next: Char;
  I: Integer;
  Negative: Boolean;
begin
  Result := 0;
  I := 0;
  Negative := (Length(S) > 0) and (S[1] = '-');
  if Negative then Inc(I);
  while (I < Length(S)) do begin
    Inc(I);
    Index := UpCase(S[I]);
    if Index in RomanChars then begin
      if Succ(I) <= Length(S) then Next := UpCase(S[I + 1])
      else Next := #0;
      if (Next in RomanChars) and (RomanValues[Index] < RomanValues[Next]) then
      begin
        Inc(Result, RomanValues[Next]);
        Dec(Result, RomanValues[Index]);
        Inc(I);
      end
      else Inc(Result, RomanValues[Index]);
    end
    else begin
      Result := 0;
      Exit;
    end;
  end;
  if Negative then Result := -Result;
end;

function RPad(const Str:string; const Len:integer):string;
var delta:integer;
begin
  Result := copy(Str,1,Len);
  delta := Len - Length(Result);
  Result := Result + StrOfStr(' ',delta);
end;
function RPad0(const Str:string; const Len:integer):string;
var delta:integer;
begin
  Result := copy(Str,1,Len);
  delta := Len - Length(Result);
  Result := Result + StrOfStr('0',delta);
end;
function RPadS(const Str:string; const Len:integer; const SubStr:string):string;
var delta:integer;
begin
  Result := copy(Str,1,Len);
  delta := Len - Length(Result);
  Result := Result + StrOfStr(SubStr,delta);
end;

function RTrim(const Str:string):string;
var
  len: Integer;
begin
  len:=Length(Str);
  if len = 0 then begin Result:=''; exit; end;
  while (Str[len] = ' ') do Dec(len);
  Result := copy(Str,1,len);
end;
function RTrim0(const Str:string):string;
var
  len: Integer;
begin
  len:=Length(Str);
  if len = 0 then begin Result:=''; exit; end;
  while (Str[len] = '0') do Dec(len);
  Result := copy(Str,1,len);
end;
function RTrimS(const Str:string; const SubStr:string):string;
var
  len: Integer;
begin
  len:=Length(SubStr);
  Result:=Str;
  while Copy(Result,Length(Result)-len+1,len) = SubStr Do Delete(Result,Length(Result)-len+1,len);
end;

function Str2Float(Const Str:String):Double;
var S:String;
begin
  S:=Str;
  try
    ReplaceS(S,'.',',');
    Result:=StrToFloat(S);
  except
    try
      ReplaceS(S,',','.');
      Result:=StrToFloat(S);
    except
      RaiseLastWin32Error;
      Result:=0;
    end;
  end;
end;
function StrFixToList(const Str:string; const sDef:variant):TStringList;
var
 I,Start: Integer;
begin
 if VarArrayDimCount(sDef) <> 1 then
   raise Exception.Create('One-dimensional variant array expected');
 Result := TStringList.Create;
 Start:=1;
 for I := VarArrayLowBound(sDef, 1) to VarArrayHighBound(sDef, 1) do
 begin
   Result.Add(copy(Str,Start,Integer(sDef[I])));
   Inc(Start,Integer(sDef[I]));
 end;
end;

function StrOfStr(const SubStr:string; const Len:integer):string;
begin
  Result := SubStr;
  while Length(result)<Len do Result:=Result + SubStr;
  Result := copy(Result,1,Len);
end;

function StrToList(const Str:string; const Delimiter:string):TStringList;
var
  tmps: string;
  Dpos, Dlen: Integer;
begin
  Dlen := Length(Delimiter);
  Result := TStringList.Create;
  tmpS := Str;
  Dpos := Pos(Delimiter, tmpS);
  while Dpos > 0 do begin
    Result.Add(Copy(tmpS, 1, Dpos - 1));
    Delete(tmpS, 1, Dpos - 1 + Dlen);
    Dpos := Pos(Delimiter, tmpS);
  end;
  Result.Add(tmpS);
end;

function Trim(const Str:string):string;
begin
  Result:=LTrim(RTrim(Str));
end;
function Trim0(const Str:string):string;
begin
  Result:=LTrim0(RTrim0(Str));
end;
function TrimS(const Str:string; const SubStr:string):string;
begin
  Result:=LTrimS(RTrimS(Str,SubStr),SubStr);
end;

procedure Turn(var Str:string);
var tmpS:string;
  i:integer;
begin
  tmpS:='';
  for i:=Length(Str) downto 1 do tmpS:=tmpS + Str[i];
  Str:=tmpS;
end;


//VIRTUAL INTERFACE

function v_Capitalize(const Str:string):string;
begin
  Result:=str;
  Capitalize(Result);
end;
function v_DelFirst(const Str:string):string;
begin
  Result:=Str;
  DelFirst(Result,A[1]);
end;
function v_DelLast(const Str:string):string;
begin
  Result:=Str;
  DelLast(Result,A[1]);
end;
function v_DelS(const Str:string):string;
begin
  Result:=Str;
  DelS(Result,A[1]);
end;
function v_DelSA(const Str:string):string;
begin
  Result:=Str;
  DelSA(Result,A[1]);
end;
function v_LeftStr(const Str:string):string;
begin
  Result:=LeftStr(Str,A[1]);
end;
function v_LPad(const Str:string):string;
begin
  Result:=Str;
  LPad(Result,A[1]);
end;
function v_LPad0(const Str:string):string;
begin
  Result:=Str;
  LPad0(Result,A[1]);
end;
function v_Replace(const Str:string):string;
begin
  Result:=Str;
  Replace(Result,A[1],A[2],A[3]);
end;
function v_ReplaceS(const Str:string):string;
begin
  Result:=Str;
  ReplaceS(Result,A[1],A[2]);
end;
function v_ReplaceSA(const Str:string):string;
begin
  Result:=Str;
  ReplaceSA(Result,A[1],A[2]);
end;
function v_RightStr(const Str:string):string;
begin
  Result:=RightStr(Str,A[1]);
end;
function v_RPad(const Str:string):string;
begin
  Result:=Str;
  RPad(Result,A[1]);
end;
function v_RPad0(const Str:string):string;
begin
  Result:=Str;
  RPad0(Result,A[1]);
end;

end.


