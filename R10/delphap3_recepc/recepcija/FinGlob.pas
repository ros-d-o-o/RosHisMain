unit FinGlob;

interface

uses DB,Forms,Windows,SysUtils,Controls,StdCtrls, UnitPrevod;

const
  MejnoLeto = 50; { letnica, pri kateri prekolpimo na novo tisocletje }
  Meseci : array[0..12] of string[9] =
    ('Otvoritev','Januar','Februar','Marec','April','Maj','Junij','Julij',
     'Avgust','September','Oktober','November','December');

{  -- Splosne funkcije }
function IsNumber(const Str:string):Boolean;
{ Preveri ali je podani niz stevilo }
function IntToZeroStr(Number,Digits : Integer):string;
{ IntToStr zero PFDed }

{ -- Delo z datumom PER }
function DecodeDatumPER(const DatumPer:string;var Y,M:Integer):Boolean;
{ Vrne Leto in mesec iz datuma PER. Ob napaki vrne False. }
function EncodeDatumPER(Y,M:Integer):string;
{ Iz leta in meseca generira datum PER. Po potrebi ga dopolni s stoletjem }
function PripraviDatumPER(var DatumPER : string):Boolean;
{ Preveri pravilnost datuma PER in ga po potrebi dopolni s stoletjem }
function DatumPERIzDatuma(Datum:TDateTime):string;
{ Iz podanega datuma generira datum PER }
function ImePER(PER:string):string;
function PobrisiPiko(PER:string):string;

{ -- Splosna sporocila in opozorila }
function SplosnoBrisanje(DataSet : TDataSet;const Sporocilo:string):Boolean;
{ Brisanje po potrditvi }
procedure SplosnaNapaka(const Sporocilo:string);
{ Sporocilo o napaki }

function SifraKontaPravilna(const Sifra:string;DelnaSifraDovoljena,JaviNapako:Boolean):Boolean;
function SifraDokumentaPravilna(const Sifra:string;JaviNapako:Boolean):Boolean;

procedure PostaviActiveControl(Forma:TForm;Objekt:TWinControl);
procedure Centriraj(Forma:TForm);

implementation

{  -- Splosne funkcije }


function IsNumber(const str:string): boolean;
var
  pom : double;
begin
  try
   result:=TryStrToFloat(str,pom);
  except
   result:=false;
  end;
end;

//function IsNumber(const Str:string):Boolean;
//{ preveri ali je podani niz stevilo }
//var
//  i : Integer;
//begin
//  Result := False;
//  if Length(Str)=0 then
//    Exit;
//  for i := 1 to Length(Str) do
//    if not (Str[i] in ['0'..'9']) then
//      Exit;
//  Result := True;
//end;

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

{ -- Delo z datumom PER }

function DecodeDatumPER(const DatumPer:string;var Y,M:Integer):Boolean;
{ Vrne Leto in mesec iz datuma PER. Ob napaki vrne False. }
var
  sY,sM : string;
begin
  Result := False;
  sY := Trim(System.Copy(DatumPER,1,4));
  sM := Trim(System.Copy(DatumPER,5,2));
  if not IsNumber(sY) or not IsNumber(sM) then
    Exit;
  Y := StrToInt(sY);
  M := StrToInt(sM);
  Result := True;
end;

function EncodeDatumPER(Y,M:Integer):string;
{ Iz leta in meseca generira datum PER. Po potrebi ga dopolni s stoletjem }
begin
  if (Y<100) and (Y>MejnoLeto) then
    Y := Y+1900
  else if Y<1000 then
    Y := Y+2000;
  Result := IntToZeroStr(Y,4)+IntToZeroStr(M,2);
end;

function PripraviDatumPER(var DatumPER : string):Boolean;
{ Preveri pravilnost datuma PER in ga po potrebi dopolni s stoletjem }
var
  Y,M : Integer;
begin
  Result := DecodeDatumPER(DatumPER,Y,M);
  if Result then
    DatumPER := EncodeDatumPER(Y,M);
end;

function DatumPERIzDatuma(Datum:TDateTime):string;
{ Iz podanega datuma generira datum PER }
var
  Y,M,D : Word;
begin
  DecodeDate(Datum,Y,M,D);
  Result := EncodeDatumPER(Y,M);
end;

function ImePER(PER:string):string;
var
  Leto,Mesec : Integer;
begin
  DecodeDatumPER(PER,Leto,Mesec);
  Result := Meseci[Mesec]+' '+IntToStr(Leto);
end;

function PobrisiPiko(PER:string):string;
begin
  System.Delete(PER,5,1);
  Result := PER;
end;

{ -- Splosna sporocila in opozorila }

function SplosnoBrisanje(DataSet : TDataSet;const Sporocilo:string):Boolean;
{ Brisanje po potrditvi }
var
  Spor : string;
begin
  Result := False;
  if Sporocilo='' then
    Spor := 'Brisem tekoci zapis ?'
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

function SifraKontaPravilna(const Sifra:string;DelnaSifraDovoljena,JaviNapako:Boolean):Boolean;
var
  i,l : Integer;
begin
  l := Length(Trim(Sifra)); { dolzina sifre konta }
  if DelnaSifraDovoljena then
    Result := (l<=2) or (l=6)
  else
    Result := l=6;
  if Result then
    begin
      i := 1;
      while (i<=l) and Result do
        begin
          Result := Sifra[i] in ['0'..'9'];
          Inc(i);
        end;
    end;
  if not Result and JaviNapako then
    SplosnaNapaka('Napacna sifra konta');
end;

function SifraDokumentaPravilna(const Sifra:string;JaviNapako:Boolean):Boolean;
begin
  Result := True;  { zaenkrat je dovoljeno vse }
end;

procedure PostaviActiveControl(Forma:TForm;Objekt:TWinControl);
begin
  Forma.ActiveControl := Objekt;
  if Objekt is TCustomEdit then
    with Objekt as TCustomEdit do SelectAll
  else if Objekt is TCustomComboBox then
    with Objekt as TCustomComboBox do SelectAll;
end;

procedure Centriraj(Forma:TForm);
begin
  Forma.Top := (Screen.Height-Forma.Height) div 2;
  Forma.Left := (Screen.Width-Forma.Width) div 2;
end;

end.
