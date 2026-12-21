unit KodDekodKartice;

interface

function DekodirajKartico(const Podatki:string;var SifraOsebja,StKartice:Integer):Boolean;
function ZakodirajKartico(SifraOsebja,StKartice:Integer):string;

implementation
uses
  SysUtils;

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


function DekodirajKartico(const Podatki:string;var SifraOsebja,StKartice:Integer):Boolean;
var
  StrOsebje,StrKartica:string;
  I,L,CRC : Integer;
begin
  Result := False;
  if Length(Podatki)<24 then Exit;
  StrOsebje := Trim(System.Copy(Podatki,11,4));
  StrKartica := Trim(System.Copy(Podatki,17,8));
  if not IsNumber(StrOsebje) or not IsNumber(StrKartica) then Exit;
  CRC := 0;
  L := Length(StrKartica);
  if L<2 then Exit;
  for I:=1 to L-1 do
    CRC := CRC+Ord(Strkartica[I])-48;
  CRC := CRC mod 10;
  if StrKartica[L]<>Chr(CRC+48) then Exit;
  SifraOsebja := StrToInt(StrOsebje);
  StKartice := StrToInt(System.Copy(StrKartica,1,L-1));
  Result := True;
end;

function ZakodirajKartico(SifraOsebja,StKartice:Integer):string;
var
  StrKartica : string;
  I,CRC,L : Integer;
begin
  StrKartica := IntTozeroStr(StKartice,7);
  CRC := 0;
  L := Length(StrKartica);
  if L<2 then Exit;
  for I:=1 to L do
    CRC := CRC+Ord(Strkartica[I])-48;
  CRC := CRC mod 10;
  Result := StringOfChar('0',10)+IntTozeroStr(SifraOsebja,4)+'00'+
            StrKartica+Chr(CRC+48)+StringOfChar('0',13);
end;

end.
