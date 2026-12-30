unit StrFunc;

{---------------------------------------------------------------------------
Rutine za delo s Stringi

VARIABLE--------------------------------------------------------------------
var iPadLogic: array [0..3, 1..3] of string =
 ( ('','',''),                    // 0 - default for security
   ('L',' ',''),                  // 1 - integer
   ('L',' ','###,###,###,###.00'),// 2 - float
   ('R',' ','')                   // 3 - string
 );
       Logika z Defaulti za iPad Funkcijo .

FUNKCIJE--------------------------------------------------------------------

apo(S)             stringu prilepi spredaj in zadaj apostrof
apo2(S)             prvo klièe DvaApostrofa, potem stringu prilepi spredaj in zadaj apostrof
apoOrNULL(S)        v primeru, da je s = '' vrne 'NULL' (brez apostrofov)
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
Bool2Str(Bool)              sprejme true ali false in vrne 'True' ali 'False'
Str2Bool(S)              sprejme '1','true','0','false' in vrne true ali false
Str2Float(S)             vrne double ; dela z vejico in piko
Float2Str(N)             ! decimalna pika
Float2Mask(N,Mask)    vrne formatirano številko
  opis maske:
    i,f : celi in decimalni del, za èrko pride štev. mest
    -,+ : predznak; + -> vedno prikaže predznak; - -> prikaže samo negativen predznak
    t   : loèilo za tisoèice; za t pride loèilo
    0 pred masko : LPad0 drugaèe LPad v odvisnosti od števila celih mest
  primeri:                -1234,567            1234,567           123,0
    '-i0,f0'              -1234,567            1234,567            123,
    '0i6f2+'              00123457-           00123457+        0012300+
    '-i0,f2t.SIT'      -1.234,57SIT         1.234,57SIT       123,00SIT
    '0+i5'                   -01235              +01235          +00123
    'f5'                      56700               56700           00000
    '0+i5f5'            -0123456700         +0123456700     +0012300000
  default maska = '-i0,f2t.'


RomanToInt(S)                    Iz rimskega števila Vrne Integer .
IntToRoman(Int)                 Integer spremeni v Rimsko število .

ListToStr(TStringList,Delimiter)                            StringList zlepi v String .
StrToList(S,Delimiter)                                         String Razbije v StringList .
StrFixToList(S, VarArrayOf([N,N,...,N]) )              Razbije Fiksirani String V StringList

  //replace-ji delajo kot funkcija in procedura - 03.01.2000
Replace(S,os,ns,CaseSensitive)        V Stringu Zamenja Vse os z ns, +CaseSensitive.
ReplaceS(S,os,ns)                  Zamenja En Podstring ( L->R) .
ReplaceSA(S,os,ns)                   Zamenja Vse PodStringe.
Replaced(S,os,ns)                 ni SideEffecta na S

Str2DateTime(S,mask)       pozna:['dd','mm','yyyy','hh','nn','ss','mss']  default:'dd.mm.yyyy'

Decode1(if1,then1,else)
Decode2(if1,then1,if2,then2,else)
Decode3(if1,then1,if2,then2,if3,then3,else)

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
S     - vhodni string
ss    - SubString
os    - old string
ns    - new string
N     - število znakov oz. dolžina stringa
ifN   - boolean expression
thenN - string
}

interface
uses Classes,Variants,SysUtils ;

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
  function TrimStr(const Str:string):string;
  function Trim0(const Str:string):string;
  function TrimS(const Str:string; const SubStr:string):string;
  function StrOfStr(const SubStr:string; const Len:integer):string;
  function RightStr(const Str:string; Len:integer):string;
//  function PosEx(const Substr, S: string; Start: Integer): Integer;
  function LeftStr(const Str: string; const Len:integer):string;
//  function MidStr(const Str: string; Len:integer):string;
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
  function apo2(Const S:String): String;
  function apoOrNULL(Const S:String): String;
  function NVL(Const Str,IfNull:String):String;
  function Str2DateTime(const Str:string; mask:string):TDateTime;
  function Str2Float(Const Str:String):Double;
  function Str2Bool(Const Str:String):Boolean;
  function Bool2Str(Const Value:Boolean):String;
  function Float2Str(Const Value:Double):String;
  function Float2Mask(Const Value:Double; Mask:string):String;
  function Replace(var Str:string; const OldS,NewS:string; const CaseSensitive:boolean):string;
  function ReplaceWide(var Str:widestring; const OldS,NewS:widestring; const CaseSensitive:boolean):widestring;
  function WideStringReplace(const S, OldPattern, NewPattern: WideString;  Flags: TReplaceFlags): WideString;
  function Replaced(const Str,OldS,NewS:string):string;
  function ReplaceS(var Str:string; const OldS,NewS:string):string;
  function ReplaceSA(var Str:string; const OldS,NewS:string):string;
  function Decode1(if1:boolean;then1:string;else2:string):string;
  function Decode2(if1:boolean;then1:string;if2:boolean;then2:string;else3:string):string;
  function Decode3(if1:boolean;then1:string;if2:boolean;then2:string;if3:boolean;then3:string;else4:string):string;

  procedure DelFirst(var Str:string; const Len:integer);
  procedure DelLast(var Str:string; Len:integer);
  procedure DelAlpha(var Str:string);
  procedure DelNonAlpha(var Str:string);
  procedure DelNumeric(var Str:string);
  procedure DelNonNumeric(var Str:string);
  procedure DelAlphaNumeric(var Str:string);
  procedure DelNonAlphaNumeric(var Str:string);
  procedure DelNonFileNameCompatible(var Str:string);
  procedure DelSA(var Str:string; const SubStr:string);
  procedure DelS(var Str:string; const SubStr:string);
  procedure Capitalize(var Str:string);
  procedure Turn(var Str:string);
  procedure InsertOver(const SubStr:string; var Str:string; const Index:integer);
  function CountSubstring(const S, Sub: string): Integer;

  var iPadLogic: array [0..3, 1..3] of string =
    ( ('','',''),                    // 0 - default for security
      ('L',' ',''),                  // 1 - integer
      ('L',' ','###,###,###,##0.00'),// 2 - float
      ('R',' ','')                   // 3 - string
    );
  var
    Float2MaskDefault : string = '-i0,f2t.';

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

var A: array [0..3]of variant;

function apo(const S:string):string;
begin
  result:=''''+S+'''';
end;

function apo2(const S:string):string;
begin
  result:=''''+DvaApostrofa(S)+'''';
end;

function apoOrNULL(const S:string):string;
begin
  if S=''
  then result := 'NULL'
  else result:=''''+DvaApostrofa(S)+'''';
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

function Decode1(if1:boolean;then1:string;else2:string):string;
begin
  if if1 then result := then1 else result := else2;
end;
function Decode2(if1:boolean;then1:string;if2:boolean;then2:string;else3:string):string;
begin
  if if1 then result := then1 else
  if if2 then result := then2 else result := else3;
end;
function Decode3(if1:boolean;then1:string;if2:boolean;then2:string;if3:boolean;then3:string;else4:string):string;
begin
  if if1 then result := then1 else
  if if2 then result := then2 else
  if if3 then result := then3 else result := else4;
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
procedure DelNonFileNameCompatible(var Str:string);
var i:integer;
begin
  i:=1;
  while i<=length(Str) do begin
    if (Str[i] in ['/','\','|','*','"','<','>','?',':',#0..#31]) then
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

function Float2Mask(Const Value:Double; Mask:string):String;
var
  Li,Lf:integer;  //Length of Integer part, Length of Fractal part
  lpC :char;      //lpad Character
  tsC :char;      //thousand separator character
  S : string;     //temp. string
  Si,Sf:string;
  i,n : integer;
  num : Double;
begin
  num := ABS(Value);
  Si := '';
  if Mask = '' then Mask := Float2MaskDefault;      //èe je maska prazna vzemi default
  if Mask = '' then begin Result := Float2Str(Value); Exit; end;   //èe je tudi default prazen vrni standardno
  if Mask[1] = '0' then begin      //'0' na prvem mestu pomeni LPad0
    lpC := '0';
    Mask := system.copy(Mask,2,99);   //èe je bila spredaj '0' jo odreži iz maske
  end else lpC := ' ';
//integer part
  i := system.pos('i',Mask);     //kje je podatek o celem delu
  i := i+1;
  if i>1 then begin
    S := system.copy(Mask,i,99);       //èe ga najdeš si zapomni tisto kaj je za njim
    for n:=1 to system.length(S) do if not (S[n] in ['0'..'9']) then break;   //izlušèi številko za 'i'
    n := n-1;
    Li := StrToInt(system.copy(S,1,n));        //in si jo zapomni
    system.delete(Mask,i,n);              //iz maske pobriši številko za 'i'
  end else Li:=-1;
//fractal part
  i := system.pos('f',Mask);      //ENAKO KOT PREJ ZA 'i' NAREDIM ZDAJ ZA 'f'
  i := i+1;
  if i>1 then begin
    S := system.copy(Mask,i,99);
    for n:=1 to system.length(S) do if not (S[n] in ['0'..'9']) then break;
    n := n-1;
    Lf := StrToInt(system.copy(S,1,n));
    system.delete(Mask,i,n);
  end
  else num := Round(num);
//thousand separator
  i := system.pos('t',Mask);    //èe najdem v maski 't'
  if i>0 then begin
    tsC := Mask[i+1];           //poberem znak za njim
    system.delete(Mask,i,2);    //in pobrišem iz maske 't' in znak za njim
  end else tsC := '0';          //za poznejšo kontrolo
//postavljanje predznaka v masko                                                                              //
  i := system.pos('+',Mask);
  if i > 0 then begin
    if value > 0 then Mask[i] := '+'
    else if value < 0 then Mask[i] := '-'
    else if value = 0 then Mask[i] := ' ';
  end else
  if system.pos('-',Mask) > 0 then begin
    if value < 0 then Mask[system.pos('-',Mask)] := '-'
    else system.delete(Mask,system.pos('-',Mask),1);
  end;
//pretvori številko v string
  if Lf > 0 then Str(num:0:Lf,S)
  else begin
    Str(num:0:10,S);
    S:=RTrim0(S);
  end;
  ReplaceS(S,',','.');  //nikoli ne veš!
//vzemi del pred piko
  Si := system.copy(S,1,system.pos('.',S)-1);
  if Li > 0 then Si:=LPadS(Si,Li,lpC);
//thousand separator
  if tsC<>'0' then begin
    i := Length(Si)-2;
    while (i > 1)and(Si[i-1]<>' ') do begin system.Insert(tsC,Si,i); dec(i,3); end;
  end;
  if Lf=0 then Lf:=99;
//vzemi del za piko
  Sf := system.copy(S,system.pos('.',S)+1,Lf);
//èe je potrebno odstrani decimalno piko oz. vejico
  if Sf='' then begin
    StrFunc.DelS(Mask,'.');
    StrFunc.DelS(Mask,',');
  end;
//
  ReplaceS(Mask,'i',Si);
  ReplaceS(Mask,'f',Sf);

  Result := Mask;
end;


function Str2DateTime(const Str:string; mask:string):TDateTime;
var year, month, day, hour, min, sec, msec: word;  s:string;
begin
  if mask = '' then mask := 'dd.mm.yyyy';
  year := StrToInt(copy(Str,pos('yyyy',mask),4));
  month := StrToInt(copy(Str,pos('mm',mask),2));
  day := StrToInt(copy(Str,pos('dd',mask),2));
  hour := StrToIntDef(copy(Str,pos('hh',mask),2),0);
  min := StrToIntDef(copy(Str,pos('nn',mask),2),0);
  sec := StrToIntDef(copy(Str,pos('ss',mask),2),0);
  msec := StrToIntDef(copy(Str,pos('mss',mask),3),0);
  if hour+min+sec+msec=0
  then result := EncodeDate(year, month, day)
  else result := EncodeDate(year, month, day) + EncodeTime(hour, min, sec, msec);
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

//function MidStr(const Str: string; Len:integer):string;
//var
//  size: Integer;
//begin
//  size:=length(Str);
//  if Len > size then Len := size;
//  MidStr := Copy(Str,((size - Len) div 2)+1,Len);
//end;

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

function ReplaceWide(var Str:widestring; const OldS,NewS:widestring; const CaseSensitive:boolean):widestring;
var
  i:integer;
  tmpS:widestring;
begin
  tmpS:='';
  repeat
//    if CaseSensitive then i := StrPosW(Str,OldS) else i:=StrPosW(lowercase(Str)LowerCase(OldS));
//    i := WidePos(OldS,Str); //marjan
    i := Pos(OldS,Str);
    if i > 0 then begin
      //tmpS := tmpS + StrCopyW(PWideChar(Str), 1, i-1) + NewS;
      tmpS := tmpS + Copy(Str, 1, i-1) + NewS;
      Str := Copy(Str, i+Length(OldS), MaxInt);
    end else tmpS := TmpS + Str;
  until i <= 0;
  Str := tmpS;
  Result := tmpS;
end;

//-----------------
function WideStringReplace(const S, OldPattern, NewPattern: WideString;  Flags: TReplaceFlags): WideString;
var
  SearchStr, OldPatt: WideString;
  I, L, K, OldPattLength, NewPattLength, SLength: Integer;
begin
  if (OldPattern = '') or (S = '') then
    Exit;

  if rfIgnoreCase in Flags then
  begin
    SearchStr := WideUpperCase(S);
    OldPatt := WideUpperCase(OldPattern);
  end
  else
  begin
    SearchStr := S;
    OldPatt := OldPattern;
  end;
  OldPattLength := Length(OldPatt);
  NewPattLength := Length(NewPattern);
  SLength := Length(S);

  if NewPattLength <= OldPattLength then
    SetLength(Result, SLength)
  else
    SetLength(Result, (SLength*NewPattLength) div OldPattLength + OldPattLength);//maximum length + some extra buffer just in case...

  I := 1;//position in S
  L := 1;//position in Result
  while I <= SLength-OldPattLength+1 do
  begin
    if CompareMem(@SearchStr[I], @OldPatt[1], OldPattLength*SizeOf(WideChar)) then
    begin
      //pattern found
      for K := 1 to NewPattLength do
      begin
        Result[L] := NewPattern[K];
        Inc(L);
      end;
      Inc(I, OldPattLength);
      if not(rfReplaceAll in Flags) then
        break;
    end
    else
    begin
      //pattern not found
      Result[L] := S[I];
      Inc(I);
      Inc(L);
    end;
  end;

  //write trail
  while I <= SLength do
  begin
    Result[L] := S[I];
    Inc(I);
    Inc(L);
  end;

  if Length(Result) <> L-1 then
    SetLength(Result, L-1);
end;


//-----------------

function Replaced(const Str,OldS,NewS:string):string;
begin
  Result := Str;
  Result := Replace(Result, OldS, NewS, true);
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

{function PosEx(const Substr, S: string; Start: Integer): Integer;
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
end;}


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
  i,x:integer;
begin
  S:=Str;

  //brisanje vseh loèil razen zadnjega
  x := 0;
  for i := Length(S)-1 downto 0 do
  begin
    if (S[i] = '.') or (S[i] = ',') then
    begin
      if x=0
      then x := i
      else S[i] := ' ';
    end;
  end;
  ReplaceSA(S,' ','');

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

function TrimStr(const Str:string):string;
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

function Str2Bool(Const Str:String):Boolean;
begin
  if (Str='1') or (UpperCase(Str)='TRUE') then Result:=true else Result:=false;
end;
function Bool2Str(Const Value:Boolean):String;
begin
  if Value=true then Result:='True' else Result:='False';
end;

procedure Turn(var Str:string);
var tmpS:string;
  i:integer;
begin
  tmpS:='';
  for i:=Length(Str) downto 1 do tmpS:=tmpS + Str[i];
  Str:=tmpS;
end;

function CountSubstring(const S, Sub: string): Integer;
var
  P, Start: Integer;
begin
  Result := 0;
  Start := 1;
  repeat
    P := Pos(Sub, Copy(S, Start, MaxInt));
    if P > 0 then
    begin
      Inc(Result);
      Inc(Start, P + Length(Sub) - 1);
    end;
  until P = 0;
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

{
CODE SNIPPETS -----------------------------------------------------------------

//iz tega unita se seveda ne vidi AppGlob, zato je treba tole kam prekopirati in prirediti
function UstrezniSQL(OracleSQL,db2SQL,MsSqlSQL,ElseSQL:string):string;
begin
  result := Decode3(AppGlob.Oracle,OracleSQL,AppGlob.db2,db2SQL,AppGlob.MsSql,MsSqlSQL,ElseSQL);
end;

}
