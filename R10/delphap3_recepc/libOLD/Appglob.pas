unit AppGlob;

interface

uses DB,Forms,Windows,Variants,SysUtils,Controls,StdCtrls,Classes,TMDATAM, Printers, Messages, UnitPrevod;

type
  Tdodajprejemnika = function(email: ShortString; text: boolean): boolean;
  Tdodajpriponko = function(pot: ShortString): boolean;
  Tdodaj_vrstico_k_telesu = function(text: WideString): boolean;
  Tposljimail = function(SMTP_host: ShortString; SMTP_port: Integer;
    SMTP_user, SMTP_pass: ShortString; AUTHm: Integer;
    MAIL_from, Subject: ShortString;var Napaka:ShortString): boolean;
  Tposljimail_inline=function(SMTP_host: ShortString; SMTP_port: Integer;
  SMTP_user, SMTP_pass: ShortString; AUTHm: Integer;
  MAIL_from, Subject: ShortString; var Napaka: ShortString): boolean;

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

  Rez_hit : Boolean = false;

  St_POS_prm : integer = 1;
  Drugi_ini : string = '';

var
  { imena mesecev }
  Oracle          : Boolean;
  MsSql           : Boolean;
  DB2             : Boolean;
  {Zaokrozi        : BOOLEAN=False;}
  Zaokrozi        : BOOLEAN = true;
  ZaokroziNaEna   : BOOLEAN = true;
  TabelaZaSekvence : Boolean;
  Fapply           : Boolean;{ali se izvede refresh }
  CommitAfter_prm  : Boolean;{ali se izvede commit after Post, Delete }

  IskalniNiz       : string;

  UporabnikovNaziv: string;
  UporabniskoIme : string;
  Uporabnik      : Integer;
  Prioriteta     : Integer;
  Privilegiji    : string;
  UporabnikDS    : string;

  FDnaziv : String;

  Encrypt_prm : boolean;


{  -- Splosne funkcije }
function GetFileSize(const FileName: string): LongInt;
function FileDateTime(const FileName: string): TDateTime;

function IsNumber(const Str:string):Boolean;
{ Preveri ali je podani niz stevilo }
function IsNumeric(const Str:string):Boolean;
{ Preveri ali je podani niz samo cifre }
function IntToZeroStr(Number,Digits : Integer):string;
{ IntToStr zero PFDed }

{ -- Splosna sporocila in opozorila }
function SplosnoBrisanje(DataSet : TDataSet;const Sporocilo:string):Boolean;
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
function W1250ToEU(Niz: string): string;
Function YuTo1250(Niz:string):String;
function vvPiko(Str:string): String; //V stringu vse vejice zamenja s piko
Function FormatSQLDate(Datum : TDateTime) : String;
Function FormatSQLDateTime(DatumUra : TDateTime) : String;
Function FormatSQLTime(Ura : TDateTime) : String;
Function FormatSQLDecode(Polje : String; IfThenElse : Variant):String;
Function FormatSQLDummy(OracleString, MsSQLString : String) : String;
function delAllExNum(niz: String):String; // delete all except numbers Zbriše vse znake razen cifer

{ Zaokrozitev tolarskih zneskov }
function ZaokroziSIT(Znesek:Double):Double;
function ZaokroziZnesek(Znesek:Double):Double;
{ Niz z elementi locen s podpicji pretvori v StringList }
function ParseSemicolonString(Str:string):TStringList;


 function WinExecAndWait32(FileName:String; Visibility : integer):integer;


{ function ExecuteFile(const FileName, Params, DefaultDir: string;
   ShowCmd: Integer): THandle;   }

function DekodirajDatum(const DatumStr:string):TdateTime;
function DekodirajUro(const UraStr:string):TdateTime;
procedure Razdeli(const Osnova:string;var X,Y,Z:Word);
function DateTimeToHHMM(cas: TDateTime): String;
function DateTimeToDDMMYY(cas: TDateTime): String;
function DateTimeToHHMMSSs(cas: TDateTime): String;  {vrne HH:MM:SS}
function DateTimeToDDMMYYs(cas: TDateTime): String;  {vrne DD.MM.YY}

function WordWrap(text: String; col,ln:Integer): String;
function ReplaceSumnike(niz: String): String;
procedure OdjavaUporabnika;
function PrivilegijGlob_S_OK : boolean;
function PrivilegijGlob_S_krka_OK : boolean;
function SetDefaultPrinter(PrinterName: String; All : boolean): string;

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
  IniFiles, Global_params;


Procedure OdjavaUporabnika;
begin
  UporabnikovNaziv:='';
  UporabniskoIme :='';
  Uporabnik :=0;
  Prioriteta :=0;
  Privilegiji :='';
end;

function PrivilegijGlob_S_OK : boolean;
begin
  Result := true;

  if (Privilegiji <> '') then
    Result := (Privilegiji[1] <> 'S');
end;

function PrivilegijGlob_S_krka_OK : boolean;
begin
  Result := true;

  if (Recepcija_prm='KRKA_ZDR') AND (Privilegiji <> '') then
    Result := (Privilegiji[1] <> 'S');
end;


function SetDefaultPrinter(PrinterName: String; All : boolean): string;
// rezultat je styari default in hkrati se psotavi novi default
var
   I,old_def: Integer;
   Device : PChar;
   Driver : Pchar;
   Port   : Pchar;
   HdeviceMode: Thandle;
   aPrinter : TPrinter;
begin
  Printer.PrinterIndex := -1;
  getmem( device, 255);
  getmem( Driver, 255);
  getmem( Port, 255);
  aPrinter := TPrinter.create;
//deafult je bil  old_def:=printer.PrinterIndex
  old_def:=printer.PrinterIndex;
  for I := 0 to Printer.printers.Count-1 do
  begin
    if i=old_def then
       result:=Printer.printers[i];

    if (All AND (Printer.printers[i] = PrinterName)) OR
       ((not All) AND (Pos(PrinterName, Printer.printers[i]) > 0) ) then
    begin
      aprinter.printerindex := i;
      aPrinter.getprinter( device, driver, port, HdeviceMode);
      StrCat(Device, ',');
      StrCat(Device, Driver );
      StrCat(Device, Port );
      WriteProfileString('windows', 'device', Device );
      StrCopy( Device, 'windows' );
      SendMessage(HWND_BROADCAST, WM_WININICHANGE, 0, Longint(@Device));
   end;
  end;
  freemem( device, 255);
  freemem( Driver, 255);
  freemem( Port, 255);
  aPrinter.free;
end;



function delAllExNum(niz: String):String;
var
  i: Integer;
  len: Integer;
begin
  len:= Length(niz);
  for i:=len downto 1 do
    if not(niz[i] in ['1','2','3','4','5','6','7','8','9','0']) then Delete(niz,i,1);
  result:= niz;
end;

function DateTimeToHHMMSSs(cas: TDateTime): String;  {vrne HH:MM:SS}
var
  tmp: String;
  hour, min, sec, msec: Word;

begin
  try
    DecodeTime(cas, hour, min, sec, msec);
    tmp:= LeftPadChr(IntToStr(hour),2,'0')+':'+
     LeftPadChr(IntToStr(min),2,'0')+':'+
     LeftPadChr(IntToStr(sec),2,'0');
    Result:= tmp;
  except
  end;
end;

function DateTimeToHHMM(cas: TDateTime): String;
var
  tmp: String;

begin
  tmp:= DelAllExNum(DateTimeToHHMMSSs(cas));
  Result:=Copy(tmp,1,4);
end;

function DateTimeToDDMMYYs(cas: TDateTime): String;  {vrne DD.MM.YY}
var
  tmp,sYear: String;
  day, month, year: Word;

begin
  try

    DecodeDate(cas, year, month, day);
    sYear:= IntToStr(year);
    Delete(sYear,1,2);

    tmp:= LeftPadChr(IntToStr(day),2,'0')+'.'+
     LeftPadChr(IntToStr(month),2,'0')+'.'+sYear;

    Result:= tmp;
  except
  end;
end;

function DateTimeToDDMMYY(cas: TDateTime): String;
begin
  Result:= DelAllExNum(DateTimeToDDMMYYs(cas));
end;

function WordWrap(text: String; col,ln: Integer): String;
var
  i,count: Integer;
  err: Boolean;
begin
  try
    err:= False;
    if Length(text)>0 then
    for i:=1 to (Length(text) div col) do
    begin
      if not((text[col*i] in [' ',',','.',';',':','?','!']) or (text[(col*i)+1]=' ')) then
      begin
        count:=0;
        while not(err) and (text[(col*i)-count]<>' ') do
        begin
          Inc(count);
          if count>(col*i) then err:= True;
        end;
        if not err then Insert(PFDChr('',count,' '),text,(col*i)-count);
      end;
    end;
  finally
    WordWrap:=text;
  end;
end;

function ReplaceSumnike(niz: String): String;
var
  i: Integer;
begin
  for i:=1 to Length(niz) do
  begin
    case niz[i] of
     'È': niz[i]:='C';
     'Š': niz[i]:='S';
     'Ž': niz[i]:='Z';
     'Æ': niz[i]:='C';
     'Ð': niz[i]:='D';
     'è': niz[i]:='c';
     'š': niz[i]:='s';
     'ž': niz[i]:='z';
     'æ': niz[i]:='c';
     'ð': niz[i]:='d';

    end;
  end;
end;


procedure Razdeli(const Osnova:string;var X,Y,Z:Word);
begin
  X := StrToIntDef(System.Copy(Osnova,1,2),0);
  Y := StrToIntDef(System.Copy(Osnova,3,2),0);
  Z := StrToIntDef(System.Copy(Osnova,5,2),0);
end;

function DekodirajDatum(const DatumStr:string):TdateTime;
var
  Y,M,D : Word;
begin
  Razdeli(DatumStr,Y,M,D);
  Result := EncodeDate(2000+Y,M,D);
end;

function DekodirajUro(const UraStr:string):TdateTime;
var
  H,M,S : Word;
begin
  Razdeli(UraStr,H,M,S);
  Result := EncodeTime(H,M,S,0);
end;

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
    if not (Str[i] in ['-',',','0'..'9']) then
      Exit;
  Result := True;
end;

function IsNumeric(const Str:string):Boolean;
{ preveri ali je podani niz samo cifre }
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

procedure RegionalSettings;
//podroène nastavitve za aplikacijo
begin
  Application.UpdateFormatSettings:=True;
  ShortDateFormat := 'dd.MM.yyyy';
  LongDateFormat := 'd. MMMM yyyy';
  DateSeparator := '.';
  ShortTimeFormat := 'h:mm';
  LongTimeFormat := 'h:mm:ss';
  CurrencyString := 'SIT';
  CurrencyFormat := 3;
  NegCurrFormat	:= 8;
  CurrencyDecimals := 2;
  ThousandSeparator :='.';
//  if Win32Platform = VER_PLATFORM_WIN32_NT
//    then DecimalSeparator := '.'
//    else DecimalSeparator := ',';                 //MH 2.sep.99
  Application.UpdateFormatSettings:=False;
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

function SplosnoBrisanje(DataSet : TDataSet;const Sporocilo:string):Boolean;
{ Brisanje po potrditvi }
var
  Spor : string;
begin
  Result := False;
  if Sporocilo='' then
    Spor := 'Brišem tekoèi zapis ?'
  else
    Spor := Sporocilo;
  if Application.MessageBox(PChar(PrevedenTekst(Spor)),
                            PChar(PrevedenTekst('Brisanje')),
                            MB_ICONINFORMATION+MB_YESNO) = IDYES then
    begin
      DataSet.Delete;
      Result := True;
    end;
end;

procedure SplosnaNapaka(const Sporocilo:string);
{ Sporocilo o napaki }
begin
  Application.MessageBox(PChar(PrevedenTekst(Sporocilo)),
                         PChar(PrevedenTekst('Napaka')),
                         MB_ICONHAND+MB_OK);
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
  for I := 1 to Length(Niz) do begin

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

    'Ä': Niz[I] :=  'Ž';  { A.. }
    'ä': Niz[I] :=  '„';  { a.. }
    'Ö': Niz[I] :=  '™';  { O.. }
    'ö': Niz[I] :=  '”';  { o.. }
    'Ë': Niz[I] :=  'Ó';  { E.. }
    'ë': Niz[I] :=  '‰';  { e.. }
    'Ü': Niz[I] :=  'š';  { U.. }
    'ü': Niz[I] :=  '';  { u.. }

    'Á': Niz[I] :=  'µ';  { A, }
    'É': Niz[I] :=  'E';  { E, }
    'Í': Niz[I] :=  'Ö';  { I, }
    'Ó': Niz[I] :=  'à';  { O, }
    'Ú': Niz[I] :=  'é';  { U, }
    'Û': Niz[I] :=  'ë';  { U,, }
    'Õ': Niz[I] :=  'Š';  { O,, }

    end;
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

function W1250ToEU(Niz: string): string;
var
  I: Integer;
begin
  for I := 1 to Length(Niz) do
    case Niz[I] of
{YuAscii}
      'Ž': Niz[I] := 'Z'; { Z }
      'ž': Niz[I] := 'z'; { z }
      'È': Niz[I] := 'C'; { C }
      'è': Niz[I] := 'c'; { c }
      'Æ': Niz[I] := 'c'; { C }
      'æ': Niz[I] := 'c'; { c }
      'Š': Niz[I] := 'S'; { S }
      'ð': Niz[I] := 'd'; { d }
      'Ð': Niz[I] := 'd'; { D }
      'š': Niz[I] := 's'; { s }
    end;
  Result := niz;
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
IF Zaokrozi then Begin
  Celo := FormatFloat('############0.00',Znesek);
  Pare := Copy(Celo,Length(celo)-1,2); {od celega -2 decimalke}
  Celo := Copy(Celo,1,Length(celo)-3); {od celega -3 decimalke, + decimalna vejica}
  Povecaj := False;

  if ZaokroziNaEna then begin
    if Pare>'50' then
      Povecaj := True;
    Pare := '00';
  end
  else begin
    if Pare<'25' then
      Pare := '00'
    else if Pare<='75' then
      Pare := '50'
    else
      begin
        Pare := '00';
        Povecaj := True;
      end;
  end;

  Result := StrToFloat(Celo+DecimalSeparator+Pare);
  if Povecaj then
    if Result > 0 then
       Result := Result+1
    else
       Result := Result-1
end
else
       Result := Znesek;
end;

function ZaokroziZnesek(Znesek:Double):Double;
{ Zaokrozitev zneskov }
begin
  if abs(znesek*100) < 0 then
     result:=0
  else
     result:=znesek;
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


 function WinExecAndWait32(FileName:String; Visibility : integer):integer;
 var
   zAppName:array[0..512] of char;
   zCurDir:array[0..255] of char;
   WorkDir:String;
   StartupInfo:TStartupInfo;
   ProcessInfo:TProcessInformation;
 begin
   StrPCopy(zAppName,FileName);
   GetDir(0,WorkDir);
   StrPCopy(zCurDir,WorkDir);
   FillChar(StartupInfo,Sizeof(StartupInfo),#0);
   StartupInfo.cb := Sizeof(StartupInfo);
   StartupInfo.dwFlags := STARTF_USESHOWWINDOW;
   StartupInfo.wShowWindow := Visibility;
   if not CreateProcess(nil,
     zAppName,                      { pointer to command line string }
     nil,                           { pointer to process security attributes}
     nil,                           { pointer to thread security attributes }
     false,                         { handle inheritance flag }
     CREATE_NEW_CONSOLE or          { creation flags }
     NORMAL_PRIORITY_CLASS,
     nil,                           { pointer to new environment block }
     nil,                           { pointer to current directory name }
     StartupInfo,                   { pointer to STARTUPINFO }
     ProcessInfo)                   { pointer to PROCESS_INF }
   then Result := -1
   else begin
 // v komentar ==> modal
     WaitforSingleObject(ProcessInfo.hProcess,INFINITE);
     GetExitCodeProcess(ProcessInfo.hProcess,ProcessInfo.dwProcessId);
   end;
 end;


{ function ExecuteFile(const FileName, Params, DefaultDir: string;
   ShowCmd: Integer): THandle;
 var
   zFileName, zParams, zDir: array[0..79] of Char;
 begin
   Result := ShellExecute(Application.MainForm.Handle, nil,
     StrPCopy(zFileName, FileName), StrPCopy(zParams, Params),
     StrPCopy(zDir, DefaultDir), ShowCmd);
 end;   }



initialization
  { Pot in ime do izvajalne .EXE datoteke }
        (* INKO po navodilih g.TOMAŽA 31.01.2000 *)
  Oracle:= true;
  Mssql:= false;
  ExeFilePath := ExtractFilePath(Application.ExeName);
  { Pot in ime skupne .INI datoteke ali '' }
  IniFileName := ParamStr(1);

  if ParamCount>1 then
    if IsNumber(ParamStr(2)) then
      St_POS_prm := StrToInt(ParamStr(2))
    else
      Drugi_ini := ParamStr(2);

  if ParamCount>2 then
    St_POS_prm := StrToInt(ParamStr(3));

  if IniFileName<>'' then
    if ExtractFileName(IniFileName)=IniFileName then
      IniFileName := ExeFilePath+IniFileName;

  RegionalSettings;
end.


