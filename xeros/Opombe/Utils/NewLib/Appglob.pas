unit AppGlob;

interface

uses DB, Forms, Windows,  SysUtils, Controls, StdCtrls,  System.Classes, dialogs, variants, MAPI,system.UITypes,Vcl.themes;
const
  { kostante za osnovne vrste operacije }
  voDodajanje = 0;
  voSpreminjanje = 1;
  voBrisanje = 2;
  voVpogled = 3;


  { nacin kako naj se neka komponenta unici, ce je kreirana dinamicno }
  nuUniciTakoj = 0; { sprosti se takoj }
  nuUniciZFormo = 1; { sprosti se sele, ko se unici glavna forma }
  nuNeUnici = 2; { sprosti se sele ob zakljucku aplikacije }

  { imena mesecev }
  Meseci: array[0..12] of string[9] =
  ('Otvoritev', 'Januar', 'Februar', 'Marec', 'April', 'Maj', 'Junij', 'Julij',
    'Avgust', 'September', 'Oktober', 'November', 'December');
  Dnevi: array[0..6] of string[9] =
  ('Ponedeljek', 'Torek', 'Sreda', 'Èetrtek', 'Petek', 'Sobota', 'Nedelja');

var
  UporabnikovNaziv: string;
  UporabniskoIme : string;
  Uporabnik : Integer;
  Prioriteta : Integer;
  Privilegiji : string;
  ProjektNo : integer = 15;
  NOVAVERZIJA : boolean  = false;
  KronologdbName : string = 'GASTRO';
  TabelaAIKronolog : string = '';
  tekocaoseba:Integer = 9999;
  GlobalFormatSettings : TFormatSettings;
//  CentralnoUPR_prm: Boolean = True;
//  UrejanjeSamoDolocenihDestinacijSeznam_prm: string = '';
//  Recepc_Zdrav_prm: string = 'X';
//  TekociObrat: Integer = 0;
//  Destinacija_prm: Integer;
//  TipSTRM : Integer;
//  KontrolaFirma_prm : boolean;
//  KontrolaOce_prm : boolean;



  { imena mesecev }
  OmejitevIskanja_prm: Integer = 3;
  visinaglave: integer = 0;
  AutoSearch_prm: BOOLEAN = FALSE;
  Oracle: Boolean;
  MsSql: Boolean;
  DB2: Boolean;
  IB: Boolean;
  Zaokrozi: BOOLEAN = False;
  TabelaZaSekvence: Boolean;
  Fapply: Boolean; {ali se izvede refresh }

{  -- Splosne funkcije }
function GetFileSize(const FileName: string): LongInt;
function FileDateTime(const FileName: string): TDateTime;

function field_string(Str: string; dolz: Integer): string;
function field_integer(Str: string): string;
function field_double(Str: string; dolz: Integer; deci: Integer): string;
function field_date(Str: string): string;

function SendMailMAPI(const Subject, Body, FileName, SenderName, SenderEMail,
  RecepientName, RecepientEMail: string): Integer;

{function IdSt_OK(IdSt: string): Boolean;}

function IsNumber(const Str: string): Boolean;
{ Preveri ali je podani niz stevilo }
function IntToZeroStr(Number, Digits: Integer): string;
{ IntToStr zero PFDed }

{ -- Splosna sporocila in opozorila }
function SplosnoBrisanje(dataset: TDataSet; const Sporocilo: string): Boolean;
//function SplosnoBrisanje(DataSet: TMTable; const Sporocilo: string): Boolean;
{ Brisanje po potrditvi }
procedure SplosnaNapaka(const Sporocilo: string);
{ Sporocilo o napaki }
procedure Sporocilo(const Sporocilo: string);

{-- Avtomatizacija dela s komponentami }
function DolociBaznoIme(const Ime, Predpona, Pripona: string): string;
{ Iz imena z morebitnim Predpono in Pripono izloci bazno ime komponente }
function PoisciFormo(const Ime: string): TForm;
{ Vrne formo s podanim imenom ali nil. }
function PoisciPodatkovniModul(const Ime: string): TDataModule;
{ Vrne podatkovni modul s podanim imenom ali nil. }

{-- Pomozne rutine za delo z .INI datotekami }
function LoadStringsFromIniFile(ImeSekcije: string; Seznam: TStrings): Boolean;
{ Napolni seznam stringov iz sekcije Ini datoteke }
//function LoadStringsFromIniFileItem(ImeSekcije, ImeParametra: string; Seznam: TStrings): Boolean;
{ Napolni seznam stringov iz enega parametra znotraj sekcije Ini datoteke }

{-- Procedura, ki zamenja fonte na formi }
procedure ZamenjajFonte(Forma: TForm; const IniFileName, Sekcija: string);
{ Preslikava fontov je dolocena v IniFajlu pod podano sekcijo.
  Zapisi so oblike: Stari font=Novi font.
}

{ Pomozne procedure za delo z nizi znaklov }
function LeftPadChr(const Niz: string; Len: Integer; Ch: Char): string;
function LeftPad(const Niz: string; Len: Integer): string;
function PFDChr(const Niz: string; Len: Integer; Ch: Char): string;
function PFD(const Niz: string; Len: Integer): string;
procedure YuAsciiTo1250(var Niz: string);
function W1250To852(Niz: string): string;
function W1250ToYu(Niz: string): string;
function YuTo1250(Niz: string): string;
function W1250ToEU(Niz: string): string;
function vvPiko(Str: string): string; //V stringu vse vejice zamenja s piko
function FormatSQLDate(Datum: TDateTime): string;
function FormatSQLDateTime(DatumUra: TDateTime): string;
function FormatSQLTime(Ura: TDateTime): string;
function FormatSQLDecode(Polje: string; IfThenElse: Variant): string;
function FormatSQLDummy(OracleString, MsSQLString: string): string;

{ Zaokrozitev tolarskih zneskov }
{function ZaokroziSIT(Znesek: Double): Double;}
function ZaokroziZnesek(Znesek: Double): Double;
function ZaokroziNa2(Znesek: Double): Double;
{ Niz z elementi locen s podpicji pretvori v StringList }
function ParseSemicolonString(Str: string): TStringList;
function Show2T(const Sporocilo: string): Boolean;
function Show1T(const Sporocilo: string): Boolean;
//function SetDefaultPrinter(PrinterName: String; All : boolean): string;
{function pripraviFpodatek(ZKI,DAVCNA:string;datum:Tdate;ura:TTime):string;}
function ActivateSQLParamater(var pSqlStavek:string; pSklop: string; pAktiven:boolean): boolean;

Procedure OdjavaUporabnika;

var
  ExeFilePath: string; { Pot do izvajalne .EXE datoteke }
  ExportFilePath: string;
  IniFileName: string; { Pot in ime skupne .INI datoteke ali '', ce je ni }
                        { Ime je doloceno s prvim parametrom (ParamStr(1)) }

  { kako se po defoltu unicijo dinamicno kreirani objekti }
  PrivzetiNacinUnicenja: Integer = nuUniciTakoj;

{ delo z vec jeziki }
type

  TMultiLanguageInterface = class
  protected
    FLanguage: Integer;
    FLanguages: TStringList;

    procedure SetLanguage(Value: Integer); virtual; abstract;
    function Translate(Native: string): string; virtual; abstract;
  public
    procedure Bind(Form: TComponent); virtual; abstract;
    procedure BindExt(Form: TComponent); virtual; abstract;
    procedure UnBind(Form: TComponent); virtual; abstract;

    property Language: Integer read FLanguage write SetLanguage;
    property Languages: TStringList read FLanguages;
  end;

var
  MultiLanguageInterface: TMultiLanguageInterface;

function Translate(Native: string): string;
{ Izvede prevod }
procedure BindMultiLanguage(Form: TComponent);
{ Poveze formo z osnovnim sistemom prevajanja }
procedure BindMultiLanguageExt(Form: TComponent);
{ Poveze formo z razsirjenim sistemom prevajanja }
procedure UnBindMultiLanguage(Form: TComponent);
{ Prekine povezavo forme z osnovnim sistemom prevajanja }
procedure SetLanguage(Language: Integer);

implementation

uses
  IniFiles{, StrFunc, Globals, AppConsts};

{  -- Splosne funkcije }

function IsNumber(const Str: string): Boolean;
{ preveri ali je podani niz stevilo }
var
  i: Integer;
begin
  Result := False;
  if Length(Str) = 0 then
    Exit;
  for i := 1 to Length(Str) do
  if not charinset(Str[i],['0'..'9']) then
//unicode    if not (Str[i] in ['0'..'9']) then
      Exit;
  Result := True;
end;

procedure RegionalSettings;
//podroène nastavitve za aplikacijo
begin
  Application.UpdateFormatSettings := True;

  sysutils.FormatSettings.ShortDateFormat := 'dd.MM.yyyy';
  sysutils.FormatSettings.LongDateFormat := 'd. MMMM yyyy';
  sysutils.FormatSettings.DateSeparator := '.';
  sysutils.FormatSettings.ShortTimeFormat := 'h:mm';
  sysutils.FormatSettings.LongTimeFormat := 'h:mm:ss';
  sysutils.FormatSettings.CurrencyString := 'EUR';
  sysutils.FormatSettings.CurrencyFormat := 3;
  sysutils.FormatSettings.NegCurrFormat := 8;
  sysutils.FormatSettings.CurrencyDecimals := 2;
  sysutils.FormatSettings.ThousandSeparator := '.';

  Application.UpdateFormatSettings := False;
end;
function IntToZeroStr(Number, Digits: Integer): string;
{ IntToStr zero PFDed }
var
  i, len: Integer;
begin
  Result := IntToStr(Number);
  len := Length(Result);
  for i := len + 1 to Digits do
    Result := '0' + Result;
end;

{ -- Splosna sporocila in opozorila }

function SplosnoBrisanje(dataset: TDataSet; const Sporocilo: string): Boolean;
{ Brisanje po potrditvi }
var
  Spor: string;
begin
  Result := False;
  if Sporocilo = '' then
    Spor := Translate('Brišem tekoèi zapis ?')
  else
    Spor := Translate(Sporocilo);
  if Application.MessageBox(PWideChar(Spor), PWideChar(Translate('Brisanje')),
    MB_ICONINFORMATION + MB_YESNO) = IDYES then
  begin
    DataSet.Delete;
    Result := True;
  end;
end;

//function SplosnoBrisanje(DataSet: TMTable; const Sporocilo: string): Boolean;
//{ Brisanje po potrditvi }
//var
//  Spor: string;
//begin
//  Result := False;
//  if Sporocilo = '' then
//    Spor := Translate('Brišem tekoèi zapis ?')
//  else
//    Spor := Translate(Sporocilo);
//  if Application.MessageBox(PWideChar(Spor), PWideChar(Translate('Brisanje')),
//    MB_ICONINFORMATION + MB_YESNO) = IDYES then
//  begin
//    DataSet.Delete;
//    Result := True;
//  end;
//end;

procedure SplosnaNapaka(const Sporocilo: string);
{ Sporocilo o napaki }
begin
  Application.MessageBox(PWideChar(Sporocilo), 'Napaka', MB_ICONHAND + MB_OK);
end;

//procedure Sporocilo(const Sporocilo: string);
//{ Sporocilo o napaki }
//begin
//  MessageDlg(Sporocilo, mtWarning, [mbok], 0);
//end;



procedure Sporocilo(const Sporocilo: string);
{ Sporocilo o napaki }
var
  LTaskDialog: TTaskDialog;
begin
// if (Win32MajorVersion >= 6) and ThemeServices.ThemesEnabled then
//  begin
//    LTaskDialog := TTaskDialog.Create(Application);
//    try
//      LTaskDialog.Caption := Application.Title+' - '+ SWarning;
//      LTaskDialog.Title := Sporocilo;
//      LTaskDialog.Text :='';
//      LTaskDialog.CommonButtons := [tcbOk];
//      LTaskDialog.Execute;
//    finally
//      LTaskDialog.Free;
//    end
//  end
//  else
//  begin
//    MessageDlg(Sporocilo, mtWarning, [mbok], 0);
//  end;

 MessageDlg(Sporocilo, mtWarning, [mbok], 0);
end;


function DolociBaznoIme(const Ime, Predpona, Pripona: string): string;
{ Iz imena z morebitnim Predpono in Pripono izloci bazno ime komponente }
var
  ILen, PLen, SLen: Integer;
  IZac, IKon: Integer;
begin
  ILen := Length(Ime);
  PLen := Length(Predpona);
  SLen := Length(Pripona);
  if (PLen > 0) and (ILen > PLen) and (CompareText(Copy(Ime, 1, PLen), Predpona) = 0) then
    IZac := PLen + 1
  else
    IZac := 1;
  if (SLen > 0) and (ILen > SLen) and (CompareText(Copy(Ime, ILen - Slen + 1, SLen), Pripona) = 0) then
    IKon := ILen - SLen
  else
    IKon := ILen;
  Result := Copy(Ime, IZac, IKon - IZac + 1);
end;

function PoisciFormo(const Ime: string): TForm;
{ Vrne formo s podanim imenom ali nil. }
var
  I: Integer;
begin
  for I := 0 to Screen.FormCount - 1 do
  begin
    Result := Screen.Forms[I];
    if CompareText(Ime, Result.Name) = 0 then Exit;
  end;
  Result := nil;
end;

function PoisciPodatkovniModul(const Ime: string): TDataModule;
{ Vrne podatkovni modul s podanim imenom ali nil. }
var
  I: Integer;
begin
  for I := 0 to Screen.DataModuleCount - 1 do
  begin
    Result := Screen.DataModules[I];
    if CompareText(Ime, Result.Name) = 0 then Exit;
  end;
  Result := nil;
end;

function LoadStringsFromIniFile(ImeSekcije: string; Seznam: TStrings): Boolean;
{ Napolni seznam stringov iz ene sekcije Ini datoteke }
begin
  Seznam.Clear;
  Result := False;
  if IniFileName = '' then
    Exit;
  with TIniFile.Create(IniFileName) do
  begin
    ReadSection(ImeSekcije, Seznam);
    Free;
  end;
  Result := Seznam.Count > 0;
end;
(*
function LoadStringsFromIniFileItem(ImeSekcije, ImeParametra: string; Seznam: TStrings): Boolean;
{ Napolni seznam stringov iz enega parametra znotraj sekcije Ini datoteke }
var
  Vrstica: string;
  I: Integer;
begin
  Seznam.Clear;
  Result := False;
  if IniFileName = '' then
    Exit;
  with TIniFile.Create(IniFileName) do
  begin
    Vrstica := ReadString(ImeSekcije, ImeParametra, '');
    if Vrstica = '' then Exit;
    repeat
      I := Pos(',', Vrstica);
      if I = 0 then
      begin
        if Vrstica <> '' then
          Seznam.Add(Trim(Vrstica))
      end
      else
      begin
        Seznam.Add(Trim(System.Copy(Vrstica, 1, I - 1)));
        Vrstica := System.Copy(Vrstica, I + 1, 999);
      end;
    until I = 0;
    Free;
  end;
  Result := Seznam.Count > 0;
end;
*)

{ pomozni razred za dostop do skritih propertiyev }
type
  TmpClass = class(TControl)
  public
    property ParentFont;
    property Font;
  end;

procedure ZamenjajFonte(Forma: TForm; const IniFileName, Sekcija: string);
{ Preslikava fontov je dolocena v IniFajlu pod podano sekcijo.
  Zapisi so oblike: Stari font=Novi font.
}
var
  Seznam: TStringList;
  IniFile: TIniFile;
  FName: string;
  I: Integer;
begin
  Seznam := TStringList.Create;
  IniFile := TIniFile.Create(IniFileName);
  try
    IniFile.ReadSectionValues(Sekcija, Seznam);
    if Seznam.Count > 0 then
      with Forma do
        for I := 0 to ComponentCount - 1 do
          if (Components[I] is TControl) and
            not TmpClass(Components[I]).ParentFont then
            with TmpClass(Components[I]) do
            begin
              FName := Seznam.Values[Font.Name];
              if FName <> '' then
                Font.Name := FName;
            end;
  finally
    IniFile.Free;
    Seznam.Free;
  end;
end;

function LeftPadChr(const Niz: string; Len: Integer; Ch: Char): string;
var
  Delta: Integer;
begin
  Delta := Len - Length(Niz);
  if Delta <= 0 then
    Result := Niz
  else
    Result := StringOfChar(Ch, Delta) + Niz;
end;

function LeftPad(const Niz: string; Len: Integer): string;
begin
  Result := LeftPadChr(Niz, Len, ' ');
end;

function PFDChr(const Niz: string; Len: Integer; Ch: Char): string;
var
  Delta: Integer;
begin
  Delta := Len - Length(Niz);
  if Delta <= 0 then
    Result := Niz
  else
    Result := Niz + StringOfChar(Ch, Delta);
end;

function PFD(const Niz: string; Len: Integer): string;
begin
  Result := PFDChr(Niz, Len, ' ');
end;

procedure YuAsciiTo1250(var Niz: string);
var
  I: Integer;
begin
  for I := 1 to Length(Niz) do
    case Niz[I] of
{yuascii}
      '@': Niz[I] := 'Ž'; { Z }
      '`': Niz[I] := 'ž'; { z }
      '^': Niz[I] := 'È'; { C }
      '~': Niz[I] := 'è'; { c }
      ']': Niz[I] := 'Æ'; { C }
      '}': Niz[I] := 'æ'; { c }
      '[': Niz[I] := 'Š'; { S }
      '|': Niz[I] := 'ð'; { d }
      '\': Niz[I] := 'Ð'; { D }
      '{': Niz[I] := 'š'; { s }
{852}
      '¦': Niz[I] := 'Ž'; { Z }
      '§': Niz[I] := 'ž'; { z }
      '¬': Niz[I] := 'È'; { C }
      'Ÿ': Niz[I] := 'è'; { c }
      '': Niz[I] := 'Æ'; { C }
      '†': Niz[I] := 'æ'; { c }
      'æ': Niz[I] := 'Š'; { S }
      'Ð': Niz[I] := 'ð'; { d }
      'Ñ': Niz[I] := 'Ð'; { D }
      'ç': Niz[I] := 'š'; { s }
    end;
end;

function YuTo1250(Niz: string): string;
var
  I: Integer;
begin
  for I := 1 to Length(Niz) do
    case Niz[I] of
{yuascii}
      '@': Niz[I] := 'Ž'; { Z }
      '`': Niz[I] := 'ž'; { z }
      '^': Niz[I] := 'È'; { C }
      '~': Niz[I] := 'è'; { c }
      ']': Niz[I] := 'Æ'; { C }
      '}': Niz[I] := 'æ'; { c }
      '[': Niz[I] := 'Š'; { S }
      '|': Niz[I] := 'ð'; { d }
      '\': Niz[I] := 'Ð'; { D }
      '{': Niz[I] := 'š'; { s }
{852}
      '¦': Niz[I] := 'Ž'; { Z }
      '§': Niz[I] := 'ž'; { z }
      '¬': Niz[I] := 'È'; { C }
      'Ÿ': Niz[I] := 'è'; { c }
      '': Niz[I] := 'Æ'; { C }
      '†': Niz[I] := 'æ'; { c }
      'æ': Niz[I] := 'Š'; { S }
      'Ð': Niz[I] := 'ð'; { d }
      'Ñ': Niz[I] := 'Ð'; { D }
      'ç': Niz[I] := 'š'; { s }
    end;
  Result := niz;
end;

function W1250To852(Niz: string): string;
var
  I: Integer;
begin
  for I := 1 to Length(Niz) do
    case Niz[I] of
{852}
      'Ž': Niz[I] := '¦'; { Z }
      'ž': Niz[I] := '§'; { z }
      'È': Niz[I] := '¬'; { C }
      'è': Niz[I] := 'Ÿ'; { c }
      'Æ': Niz[I] := ''; { C }
      'æ': Niz[I] := '†'; { c }
      'Š': Niz[I] := 'æ'; { S }
      'ð': Niz[I] := 'Ð'; { d }
      'Ð': Niz[I] := 'Ñ'; { D }
      'š': Niz[I] := 'ç'; { s }
    end;
  Result := niz;
end;

function W1250ToYu(Niz: string): string;
var
  I: Integer;
begin
  for I := 1 to Length(Niz) do
    case Niz[I] of
{YuAscii}
      'Ž': Niz[I] := '@'; { Z }
      'ž': Niz[I] := '`'; { z }
      'È': Niz[I] := '^'; { C }
      'è': Niz[I] := '~'; { c }
      'Æ': Niz[I] := ']'; { C }
      'æ': Niz[I] := '}'; { c }
      'Š': Niz[I] := '['; { S }
      'ð': Niz[I] := '|'; { d }
      'Ð': Niz[I] := '\'; { D }
      'š': Niz[I] := '{'; { s }
    end;
  Result := niz;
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

function vvPiko(Str: string): string;
{ Zamenja v nizu vejice s piko}
var
  i: Integer;
begin
  Result := '';
  if Length(Str) = 0 then
    Exit;
  for i := 1 to Length(Str) do
    if Str[i] = ',' then Str[i] := '.';

  Result := Str;
end;



function ZaokroziZnesek(Znesek: Double): Double;
{ Zaokrozitev zneskov }
begin
  if abs(znesek * 10000) < 0 then
    result := 0
  else
    result := znesek;
end;

function ZaokroziNa2(Znesek: Double): Double;
{ Zaokrozitev zneskov }
var pomnum: string;
begin
  try
    pomnum := FORMATFLOAT('###############.00', Znesek);
    Result := StrToFloat(pomnum);
  except
    Result := Znesek;
  end;
end;

{ Niz z elementi locen s podpicji pretvori v StringList }

function ParseSemicolonString(Str: string): TStringList;
var
  I: Integer;
begin
  Result := TStringList.Create;
  I := Pos(';', Str);
  while I > 0 do
  begin
    Result.Add(System.Copy(Str, 1, I - 1));
    Str := System.Copy(Str, I + 1, 999);
    I := Pos(';', Str);
  end;
  Result.Add(Str);
end;

function Translate(Native: string): string;
{ Izvede prevod }
begin
  if MultiLanguageInterface <> nil then
    Result := MultiLanguageInterface.Translate(Native)
  else
    Result := Native;
end;

procedure BindMultiLanguage(Form: TComponent);
{ Poveze formo z osnovnim sistemom prevajanja }
begin
  if MultiLanguageInterface <> nil then
    MultiLanguageInterface.Bind(Form);
end;

procedure BindMultiLanguageExt(Form: TComponent);
{ Poveze formo z razsirjenim sistemom prevajanja }
begin
  if MultiLanguageInterface <> nil then
    MultiLanguageInterface.BindExt(Form);
end;

procedure UnBindMultiLanguage(Form: TComponent);
{ Prekine povezavo forme z osnovnim sistemom prevajanja }
begin
  if MultiLanguageInterface <> nil then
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

procedure SetLanguage(Language: Integer);
begin
  if MultiLanguageInterface <> nil then
    MultiLanguageInterface.Language := Language;
end;

function FormatSQLDate(Datum: TDateTime): string;
begin
  if Oracle then
    Result := 'TO_DATE(''' + FormatDateTime('dd.mm.yyyy', Datum) + ''',''DD.MM.YYYY'')'
  else
    if MsSql then
    Result := 'CONVERT(datetime,''' + FormatDateTime('dd.mm.yyyy', Datum) + ''',104)';
  if db2 then
    Result := 'TIMESTAMP(''' + FormatDateTime('yyyy-mm-dd-hh.nn.ss', Datum) + ''')';
  if ib then
    Result := '''' + FormatDateTime('dd.mm.yyyy', Datum) + '''';

end;

function FormatSQLDateTime(DatumUra: TDateTime): string;
begin
  if Oracle then
    Result := 'TO_DATE(''' + FormatDateTime('dd.mm.yyyy hh:nn:ss', DatumUra) + ''',''DD.MM.YYYY HH24:MI:SS'')'
  else
    if MsSql then
    Result := 'CONVERT(datetime,''' + FormatDateTime('yyyy-mm-dd hh:nn:ss', DatumUra) + ''',120)';
//       Result := 'CONVERT(datetime,'''+FormatDateTime('dd.mm.yyyy hh:nn:ss',DatumUra)+''',104)';
  if db2 then
    Result := 'TIMESTAMP(''' + FormatDateTime('yyyy-mm-dd-hh.nn.ss', DatumUra) + ''')';
  if ib then
    Result := '''' + FormatDateTime('dd.mm.yyyy hh:nn:ss', DatumUra) + '''';

end;

function FormatSQLTime(Ura: TDateTime): string;
begin
  if Oracle then
    Result := 'TO_DATE(''' + FormatDateTime('dd.mm.yyyy hh:nn:ss', Frac(Ura)) + ''',''DD.MM.YYYY HH24:MI:SS'')'
  else
    if MsSql then
    Result := '''' + FormatDateTime('hh:nn:ss', Ura) + '''';
  if db2 then
    Result := 'TIMESTAMP(''' + FormatDateTime('yyyy-mm-dd-hh.nn.ss', Ura) + ''')';
  if ib then
    Result := '''' + FormatDateTime('dd.mm.yyyy hh:nn:ss', Ura) + '''';

end;

function FormatSQLDummy(OracleString, MsSQLString: string): string;
begin
  if Oracle then Result := OracleString else
    if MsSql then Result := MsSQLString;
end;


function FormatSQLDecode(Polje: string; IfThenElse: Variant): string;
var I: Integer;
  Dim: Integer;
  St: string;
begin
  Dim := VarArrayHighBound(IfThenElse, 1) + 1;
  if (Dim mod 2 = 0) or (Dim < 3) then
  begin
    Result := 'Napaka! Nepravilno število parametrov v funkciji "FormatSQLDecode"';
    Exit;
  end;

  if Oracle then
  begin
    St := ' DECODE(' + Polje;
    for I := 0 to (Dim - 1) do
    begin
      St := St + ',' + IfThenElse[I];
    end;
    St := St + ') ';
  end else

    if MsSQL then
  begin
    St := ' CASE ' + Polje;
    for I := 0 to (Dim - 2) do
    begin
      if I mod 2 = 0 then St := St + ' WHEN ' + IfThenElse[I]
      else St := St + ' THEN ' + IfThenElse[I];
    end;
    St := St + ' ELSE ' + IfThenElse[Dim - 1] + ' END ';
  end;

  Result := St;

end;

function Show2T(const Sporocilo: string): Boolean;
{ Sporocilo o napaki }
begin
  if MessageDlg(Sporocilo, mtConfirmation, [mbYes, mbNo], 0) = mrYes then
    if MessageDlg('Ponovno - ' + Sporocilo, mtConfirmation, [mbYes, mbNo], 0) = mrYes then
      Result := True
    else
      Result := false
  else
    Result := false

  //  Application.MessageBox(PAnsiChar(Sporocilo), 'Napaka',MB_ICONHAND+MB_OK);
end;

function Show1T(const Sporocilo: string): Boolean;
{ Sporocilo o napaki }
var
  LTaskDialog: TTaskDialog;
begin
//  if (Win32MajorVersion >= 6) and ThemeServices.ThemesEnabled then
//  begin
//    LTaskDialog := TTaskDialog.Create(Application);
//    try
//      LTaskDialog.Caption := Application.Title+' - '+ SWarning;
//      LTaskDialog.Title := Sporocilo;
//      LTaskDialog.Text :='';
//      LTaskDialog.FooterText :='Potrebna je potrditev ali prekinitev';
//      LTaskDialog.CommonButtons := [tcbOk,tcbCancel];
//      LTaskDialog.DefaultButton := tcbOk;
//      LTaskDialog.Execute;
//      if (LTaskDialog.ModalResult=1) then
//         Result := True
//      else
//          Result := false;
//    finally
//      LTaskDialog.Free;
//    end
//  end
//  else
//  begin
//    if MessageDlg(Sporocilo, mtConfirmation, [mbYes, mbNo], 0) = mrYes then
//      Result := True
//    else
//      Result := false
//  end;
    if MessageDlg(Sporocilo, mtConfirmation, [mbYes, mbNo], 0) = mrYes then
      Result := True
    else
      Result := false

end;

function field_string(Str: string; dolz: Integer): string;
begin
  if oracle then
    result := str + ' VARCHAR2(' + IntToStr(dolz) + ')';
  if mssql then
    result := str + ' VARCHAR(' + IntToStr(dolz) + ')';
  if db2 then
    result := str + ' VARCHAR(' + IntToStr(dolz) + ')';
  if ib then
    result := str + ' VARCHAR(' + IntToStr(dolz) + ')';
end;

function field_integer(Str: string): string;
begin
  if oracle then
    result := str + ' NUMBER(10,0)';
  if mssql then
    result := str + ' FLOAT';
  if db2 then
    result := str + ' DOUBLE';
  if ib then
    result := str + ' DOUBLE';
end;

function field_double(Str: string; dolz: Integer; deci: Integer): string;
begin
  if oracle then
    result := str + ' NUMBER(' + IntToStr(dolz) + ',' + IntToStr(deci) + ')';
  if mssql then
    result := str + ' FLOAT';
  if db2 then
    result := str + ' DOUBLE';
  if ib then
    result := str + ' DOUBLE';
end;

function field_date(Str: string): string;
begin
  if oracle then
    result := str + ' DATE';
  if mssql then
    result := str + ' DATETIME';
  if db2 then
    result := str + ' TIMESTAMP';
  if ib then
    result := str + ' DATE';
end;

function SendMailMAPI(const Subject, Body, FileName, SenderName, SenderEMail,
  RecepientName, RecepientEMail: string): Integer;
var
  message: TMapiMessage;
  lpSender,
    lpRecepient: TMapiRecipDesc;
  FileAttach: TMapiFileDesc;
  SM: TFNMapiSendMail;
  MAPIModule: HModule;
begin
  FillChar(message, SizeOf(message), 0);
  with message do
  begin
    if (Subject <> '') then
    begin
      lpszSubject := PAnsiChar(Subject)
    end;
    if (Body <> '') then
    begin
      lpszNoteText := PAnsiChar(Body)
    end;
    if (SenderEMail <> '') then
    begin
      lpSender.ulRecipClass := MAPI_ORIG;
      if (SenderName = '') then
      begin
        lpSender.lpszName := PAnsiChar(SenderEMail)
      end
      else
      begin
        lpSender.lpszName := PAnsiChar(SenderName)
      end;
      lpSender.lpszAddress := PAnsiChar('SMTP:' + SenderEMail);
      lpSender.ulReserved := 0;
      lpSender.ulEIDSize := 0;
      lpSender.lpEntryID := nil;
      lpOriginator := @lpSender;
    end;
    if (RecepientEMail <> '') then
    begin
      lpRecepient.ulRecipClass := MAPI_TO;
      if (RecepientName = '') then
      begin
        lpRecepient.lpszName := PAnsiChar(RecepientEMail)
      end
      else
      begin
        lpRecepient.lpszName := PAnsiChar(RecepientName)
      end;
      lpRecepient.lpszAddress := PAnsiChar('SMTP:' + RecepientEMail);
      lpRecepient.ulReserved := 0;
      lpRecepient.ulEIDSize := 0;
      lpRecepient.lpEntryID := nil;
      nRecipCount := 1;
      lpRecips := @lpRecepient;
    end
    else
    begin
      lpRecips := nil
    end;
    if (FileName = '') then
    begin
      nFileCount := 0;
      lpFiles := nil;
    end
    else
    begin
      FillChar(FileAttach, SizeOf(FileAttach), 0);
      FileAttach.nPosition := Cardinal($FFFFFFFF);
      FileAttach.lpszPathName := PAnsiChar(FileName);
      nFileCount := 1;
      lpFiles := @FileAttach;
    end;
  end;
  MAPIModule := LoadLibrary(PWideChar(MAPIDLL));
  if MAPIModule = 0 then
  begin
    Result := -1
  end
  else
  begin
    try
      @SM := GetProcAddress(MAPIModule, 'MAPISendMail');
      if @SM <> nil then
      begin
        Result := SM(0, Application.Handle, message, MAPI_DIALOG or
          MAPI_LOGON_UI, 0);
      end
      else
      begin
        Result := 1
      end;

    finally
      FreeLibrary(MAPIModule);
    end;
  end;
  if Result <> 0 then
  begin
    MessageDlg('Error sending mail (' + IntToStr(Result) + ').', mtError, [mbOk],
      0)
  end;
//  SendMailMAPI('Test','test body','c:\test.txt','ros','ros@ros.si','Marjan','marjan.osvaldic@ros.si')
end;

{
function IdSt_OK(IdSt: string): Boolean;

var Drzava,

  Stevilka: string;

  I: Integer;

  Ct: Integer;

begin

  Result := True;

  if IdSt = 'NEZNANA' then Exit; //vse OK
  Replace(IdSt, ' ', '', False);
  Drzava := LeftStr(IdST, 2);
  Stevilka := RightStr(IdST, Length(IdSt) - 2);
  if Uppercase(Drzava) = 'SI' then
  begin
    Result := False;
    DelNonNumeric(Stevilka);
    if Length(Stevilka) <> 8 then Exit; //ni prava
    Ct := 0;
    for I := 1 to 7 do
      Ct := Ct + StrToInt(Stevilka[I]) * (9 - I);
    Ct := Ct mod 11;
    Ct := 11 - Ct;
    if Ct = 10 then Ct := 0;
    if Ct = 11 then Exit; //ni prava
    if StrToInt(Stevilka[8]) <> Ct then Exit; //ni prava
    Result := True;
  end else
  begin
    if Trim(IdSt) <> '' then
    begin
//      If Not(NiSlovenija) Then
//       Sporocilo(IdSt+' NI SLOVENSKA IDŠT!');
      result := false;
    end;
  end;
end;
 }
Procedure OdjavaUporabnika;
begin
  UporabnikovNaziv:='';
  UporabniskoIme :='';
  Uporabnik :=0;
  Prioriteta :=0;
  Privilegiji :='';
end;

 function HexStringToInt(hexnum:string):integer;
var
s:char; s_ord:integer; i:integer;  hnum:integer; sixteen: integer;
begin
    result:=0; hnum:=0;
    for i:=length(hexnum) downto 1 do begin
        s:=hexnum[i]; s_ord:=ord(s);
        case s_ord of
             ord('0') : hnum:=0;
             ord('1') : hnum:=1;
             ord('2') : hnum:=2;
             ord('3') : hnum:=3;
             ord('4') : hnum:=4;
             ord('5') : hnum:=5;
             ord('6') : hnum:=6;
             ord('7') : hnum:=7;
             ord('8') : hnum:=8;
             ord('9') : hnum:=9;
             ord('A') : hnum:=10;
             ord('a') : hnum:=10;
             ord('B') : hnum:=11;
             ord('b') : hnum:=11;
             ord('C') : hnum:=12;
             ord('c') : hnum:=12;
             ord('D') : hnum:=13;
             ord('d') : hnum:=13;
             ord('E') : hnum:=14;
             ord('e') : hnum:=14;
             ord('F') : hnum:=15;
             ord('f') : hnum:=15;
        end;
         result:=hnum ;

     end;
end;

function HexToDecimal(hex:String):String;
var dec:array of Integer;
r1:String;
i,j,k,val,carry:Integer;
c:Char;
begin
SetLength(dec,1);
dec[0]:=0;

for i:=1 to Length(hex) do
begin
  c:=hex[i];
  carry:=HexStringToInt(c);
  for j:=0 to High(dec) do
  begin
   val:=dec[j]*16 + carry;
   dec[j]:=val mod 10;
   carry:=val div 10;
  end;
   while carry>0 do begin
     SetLength(dec,Length(dec)+1);
     dec[Length(dec)-1]:=carry mod 10;
     carry:=carry div 10;
   end;
end;

for k := High(dec) downto Low(dec) do
  r1:=r1+IntToStr(dec[k]);

  Result:=r1;
end;


function hexaToInt(hexnum:widestring):String;
var s:widestring;
begin
s:=HexToDecimal(hexnum);
Result:=s;
end;


function Modulo10(const s:string):String;
var i,r,sum:Integer;
begin
        sum:=0;
        for i:=1 to Length(s) do
         sum:=sum+strToInt(s[i]);

        r := sum mod 10;
  Result:=inttostr(r);
end;

function ActivateSQLParamater(var pSqlStavek:string; pSklop: string; pAktiven:boolean): boolean;
var
  skc, skcn: string;
begin
  skc := '/*?'+pSklop+'*/';
  skcn := '/*?'+pSklop+'!*/';

  if (not pSqlStavek.Contains(skc)) and (not pSqlStavek.Contains(skcn))
  then raise Exception.Create('Sklop '+pSklop+' ne obstaja v SQL stavku.');

  //Prvo vse te sklope aktiviram
  pSqlStavek := StringReplace(pSqlStavek, '--' + skc, skc, [rfReplaceAll, rfIgnoreCase]);
  //Še negirane
  //pSqlStavek.Replace('--' + skcn, skcn);
  pSqlStavek := StringReplace(pSqlStavek, '--' + skcn, skcn, [rfReplaceAll, rfIgnoreCase]);
  //in èe je treba jih deaktiviram. Èe jih ne bi prvo aktiviral bi se mi nabirali -- oz. bi moral za to poskrbeti.
  if(not pAktiven)
  //then pSqlStavek.Replace(skc, '--' + skc)
  then pSqlStavek := StringReplace(pSqlStavek, skc, '--' + skc, [rfReplaceAll, rfIgnoreCase])
  //else pSqlStavek.Replace(skcn, '--' + skcn); //èe nisem deaktiviral sklopa, deaktiviram negiran sklop!
  else pSqlStavek := StringReplace(pSqlStavek, skcn, '--' + skcn, [rfReplaceAll, rfIgnoreCase]);  //èe nisem deaktiviral sklopa, deaktiviram negiran sklop!
  Result := pAktiven;//toliko, da lahko klièem if(Aktiviraj())

end;

   {
function pripraviFpodatek(ZKI,DAVCNA:string;datum:Tdate;ura:TTime):string;
var rez,krez:string;
hexstr:string;
datura:string;
kz:Integer;
kkz,kkze:string;
begin
hexstr:=LPad0(hexaToInt('0'+ZKI),39);
datura:=FormatDateTime('YYMMDDhhnnss', DAtum+ura);
rez:=hexstr+DAVCNA+datura;
//kz:=Mod(rez);
kkz:=Modulo10(rez);//IntToStr(kz);
Result:=rez+kkz;
  //hexaToInt(ZKI)+F_DAVCNA_STEVILKA+FormatDateTime('YYMMDDhhnnss', DAtum+ura)
end;
  }

initialization
  Oracle := true;
  Mssql := false;
  db2 := false;
  ExeFilePath := ExtractFilePath(Application.ExeName);
  { Pot in ime skupne .INI datoteke ali '' }
  IniFileName := ParamStr(1);
  if IniFileName <> '' then
    if ExtractFileName(IniFileName) = IniFileName then
      IniFileName := ExeFilePath + IniFileName;
  RegionalSettings;
{$M 60000,1376256}
end.



