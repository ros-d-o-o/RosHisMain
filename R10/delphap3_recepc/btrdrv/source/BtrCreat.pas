{**$D-,L-}
{$F+,O+}
{**********************************************************************}
{*  PROJEKT : DELPHI                                                  *}
{*  MODUL   : BTRVCREATE                                              *}
{*  OPIS    : Vmesnik za Btrieve - komponente ob kreiranju            *}
{*  AVTOR   : DV                                                      *}
{**********************************************************************}
{*  SPREMEMBE                                                         *}
{**********************************************************************}
{*  DV   | dec   1993   | prva verzija                                *}
{**********************************************************************}

unit BtrCreat;

interface

uses
  BtrConst,BtrTypes;

{ * * * * * File info opisi * * * * * }

const
  MAX_FIELDS = 50;  { maksimalno stevilo zapisov znotraj enega rekorda }

TYPE
  tyFieldInfo = packed record    { opis ene komponente zapisa }
                  tip  : BYTE;   { tip komponente }
                  zac  : WORD;   { odmik }
                  dolz : WORD;   { dolzina }
                end;

  kazRecInfo = ^tyRecordInfo;  { opis vseh komponent zapisa }
  tyRecordInfo = packed record
                   NoOfField : Byte;
                   Fields : packed array [1..MAX_FIELDS] of tyFieldInfo;
                 end;
                               { opis enaga segmenta kljuca }
  SegInfo = packed record
              tip  : BYTE;  { tip podatka }
              zac  : WORD;  { zacetni odmik }
              dolz : WORD;  { dolzina }
              flag : BYTE;  { statusi }
            end;

Function MakeRecordInfo(const StrFileInfo : String; { opisni niz }
                        VAR RecInfo    : tyRecordInfo; { polja v zapisih }
                        VAR NoOfFields : Integer;      { stevilo polj }
                        VAR Rlen       : Word;         { dolzina v zlogih }
                        VAR Indeks     : Integer):Boolean; { indeks }
{ Vrne podake o komponentah zapisa }

Function MakeIndexInfo(const StrFileInfo : String; { opisni niz }
                       VAR RecInfo    : tyRecordInfo; { polja v zapisih }
                           NoOfFields : Integer;      { stevilo komponent }
                       VAR BtSpec     : MaxSpecification;{ podatki o kljucih ...}
                       VAR NumOfSegs  : Integer;      { stevilo segmentov }
                       VAR NumOfKeys  : Integer;      { stevilo kljucev }
                       VAR imaAltColSeq : Boolean;    { ali ima ACS }
                       VAR Indeks     : Integer):Boolean; { indeks }
{ Vrne podatke o indeksnih segmentih }

Function MakeFileInfo(StrFileInfo : String;
                      VAR BtSpec : MaxSpecification;
                      VAR SpecSize : Integer):INTEGER;
{ Tvori kompletne specifikacije o zbirki }

IMPLEMENTATION

USES
  SysUtils,WinTypes,WinProcs,Forms;

Function ExistOnPath(ime:String;var path:String):Boolean;
var
  S,WinDir,MyAppDir: PathStr;
  Buffer: array[0..255] OF Char;
begin
  GetWindowsDirectory(Buffer,255);
  WinDir := StrPas(Buffer);
  MyAppDir := ExtractFilePath(Application.ExeName);
  S := FileSearch(ime,MyAppDir+'\;'+WinDir+';'+WinDir+'\SYSTEM');
  if S = '' then
    ExistOnPath := False
  else
    begin
      path := ExpandFileName(S);
      ExistOnPath := True;
    end;
end;

Function NaloziACS(const ime:String;var acs):Boolean;
{ Nalozi AltColSeq iz zbirke z imenom ime na lokacijo acs }
var
  AcsRec : AltColSequence absolute acs;
  f : File OF AltColSequence;
  path : String;

begin
  if ExistOnPath(ime+'.ACS',path) then { nasli }
    begin
      {$I-}
      Assign(f,path);
      Reset(f);
      Read(f,AcsRec);
      Close(f);
      {$I+}
      NaloziACS := IOResult=0;  { vrnemo uspenost iskanja }
    end
  else
    NaloziACS := False;
end;

Procedure SkipBlanks(const niz : String;var Indeks: Integer);
{ preskoci presledke }

begin
  while (Indeks<=Length(niz)) and (niz[Indeks] in [' ',#9]) do
    Inc(Indeks);
end;

Procedure SkipBar(const niz : String;var Indeks: Integer);
{ preskocimo morebitni znak '|' }
begin
  SkipBlanks(niz,Indeks);
  if (Indeks<=Length(niz)) and (niz[Indeks]='|') then
    begin
      Inc(Indeks);
      SkipBlanks(niz,Indeks);
    end;
end;

Function GetNum(const niz : String;var Indeks: Integer) : INTEGER;
{ precita stevilo iz niza }
VAR
  num : Integer; { rezultat }

BEGIN
  SkipBlanks(niz,Indeks);  { preskocimo presledke }
  num := 0;
  WHILE (Indeks<=Length(niz)) AND (niz[Indeks] IN ['0'..'9']) DO
    BEGIN
      num := num*10+ORD(niz[Indeks])-ORD('0');
      Inc(Indeks);
    END;
  GetNum := num;  { vrnemo rezultat }
END;

Function MakeRecordInfo(const StrFileInfo : STRING;    { opisni niz }
                        VAR RecInfo    : tyRecordInfo; { polja v zapisih }
                        VAR NoOfFields : Integer;      { stevilo polj }
                        VAR Rlen       : Word;         { dolzina v zlogih }
                        VAR Indeks     : Integer):Boolean; { indeks }
{ Vrne podake o komponentah zapisa }
VAR
  len : Integer;       { dolzina niza }
  poz : Word;          { pozicija znotraj zapisa }
  ok  : Boolean;       { status uspeha }

  znak : Char;         { znak o informaciji zapisa }

BEGIN
  len := LENGTH(StrFileInfo); { dolzina tekstovnega opisa }
  ok  := TRUE;                { ni napake }
  poz := 0;                   { pozicija znotraj zapisa }

  NoOfFields := 0;   { indeks v polju komponent/stevilo komponent }
  SkipBlanks(StrFileInfo,Indeks); { preskocimo morebitne presledke }
  WHILE (Indeks<=len) AND (StrFileInfo[Indeks]<>'|') AND ok DO { do konca niza }
    BEGIN
      Inc(NoOfFields);   { indeks v polju komponent }
      IF NoOfFields > MAX_FIELDS THEN { prekoracitev obsega }
        ok := False { napaka }
      ELSE
        WITH RecInfo.fields[NoOfFields] DO  { podatek o polju zapisa }
          BEGIN
            zac := poz;                  { zacetna pozicija }
            znak := StrFileInfo[Indeks]; { znak, ki doloca tip }
            Inc(Indeks);                 { naslednji znak }
            dolz := GetNum(StrFileInfo,Indeks);         { dolzina polja }
            CASE znak OF
      'C','X','c','x' : tip := 0;      { nizi znakov - navadni string }
              'U','u' : BEGIN
                          ok := (dolz AND 1) = 0;  { unsigned }
                          tip    := 14;
                        END;
              'S','s' : BEGIN
                          tip := 10;   { nizi znakov - paskalski string }
                          Inc(dolz);   { pravi niz je za eno daljsi }
                        END;
              '+'     : BEGIN
                          ok  := dolz IN [2,4];  { autoincrement }
                          tip := 15;
                        END;
              'I','i' : BEGIN
                          ok  := (dolz AND 1) = 0;  { integer }
                          tip := 1;
                        END;
              'F','f' : BEGIN
                          ok  := dolz IN [4,8];  { float }
                          tip := 2;
                        END;
              'D','d' : BEGIN
                          ok  := dolz=4;            { date }
                          tip := 3;
                        END;
              'T','t' : BEGIN
                          ok  := dolz=4;            { time }
                          tip := 4;
                        END;
              'B','b' : tip := 5;                     { BCD }
              'L','l' : BEGIN
                          ok  := dolz IN [1,2];  { logical }
                          tip := 7;
                        END;
              'Z','z' : tip := 11;     { nizi znakov - AsciiZ }
            ELSE
              ok := False;  { napaka v sintaksi vrstice }
            END;
            SkipBlanks(StrFileInfo,Indeks); { preskocimo morebitne presledke }
            poz := poz+dolz;   { dolocitev pozicije za naslednji zapis }
          END;
    END;

  SkipBar(StrFileInfo,Indeks);   { preskocimo morebitni znak '|' }

  Rlen := poz;         { dolzina v zlogih }
  MakeRecordInfo := ok;
END;


Function MakeIndexInfo(const StrFileInfo    : STRING; { opisni niz }
                       VAR RecInfo    : tyRecordInfo; { polja v zapisih }
                           NoOfFields : Integer;      { stevilo komponent }
                       VAR BtSpec     : MaxSpecification;{ podatki o kljucih ...}
                       VAR NumOfSegs  : Integer;      { stevilo segmentov }
                       VAR NumOfKeys  : Integer;      { stevilo kljucev }
                       VAR imaAltColSeq : Boolean;    { ali ima ACS }
                       VAR Indeks     : Integer):Boolean; { indeks }
{ Vrne podatke o indeksnih segmentih }
VAR
  len     : Integer;  { dolzina opisnega niza }
  FieldNo : Integer;  { stevilka komponente, ki bo segment kljuca }
  SegNo   : Integer;  { zaporedna stevilka segmenta }
  flag    : Word;     { osnovni tip in zastavice segmenta }

  ok      : Boolean; { status napake }

BEGIN
  ok  := True;
  len := LENGTH(StrFileInfo);    { dolzina tekstovnega opisa }

  SegNo    := 0;  { zaporedna stevilka segmenta }
  imaAltColSeq := False;    { nima ACS }
  NumOfKeys := 0; { stevilo kljucev }
  SkipBlanks(StrFileInfo,Indeks); { preskocimo morebitne presledke }
  WHILE (Indeks<=len) AND (SegNo<=23) AND (StrFileInfo[Indeks]<>'|') AND ok DO { do konca niza }
    BEGIN
      WITH BtSpec.KeySpec[SegNo] DO
        BEGIN
          FieldNo := GetNum(StrFileInfo,Indeks);  { stevilka komponente }
          IF (FieldNo<1) OR (FieldNo>NoOfFields) THEN { v mejah }
            ok := False
          ELSE
            BEGIN
              flag := 3;        { zastavice - po defoltu duplicate, modify }
              WHILE (Indeks<=len) AND NOT (StrFileInfo[Indeks] IN ['|',',',' ']) AND ok DO
                BEGIN
                  CASE StrFileInfo[Indeks] OF
                    'U' : flag := flag AND $FE;         { unique }
                    'F' : flag := flag AND $FD;         { fixed }
                    'D' : flag := flag OR  $40;         { descend }
                    'A' : BEGIN
                            flag := flag OR  $20;       { sortirna zbirka }
                            imaAltColSeq := TRUE;
                          END;
                    ' ' : ; { da lahko locimo stevilke segm. brez atributov }
                  ELSE
                    ok := False;  { napaka }
                  END;
                  Inc(Indeks);
                END;
              IF (Indeks<=len) AND (NOT (StrFileInfo[Indeks] IN [',','|'])) THEN
                { ni konec opisa kljuca }
                flag := flag OR $10   { segmented }
              ELSE
                BEGIN
                  IF (Indeks<=len) AND (StrFileInfo[Indeks] = ',') THEN
                    Inc(Indeks);     { preskocimo locilo }
                  Inc(NumOfKeys);  { konec definicije enega kljuca }
                END;
              SkipBlanks(StrFileInfo,Indeks); { preskocimo morebitne presledke }

              { dolocitev tipa segmenta }
              ExtKeyType := RecInfo.fields[FieldNo].tip;
              IF ExtKeyType > 1 THEN  { ne gre za standardni niz ali bin }
                flag := flag OR $100   { oznacimo razsirjeni podatkovni tip }
              ELSE IF ExtKeyType = 1 THEN  { popravimo na standardni tip }
                BEGIN
                  flag := flag OR $04;  { binary }
                  ExtKeyType := 0;      { za vsak slucaj }
                END;

              { ostali podatki o segmentu }
              KeyPos := RecInfo.fields[FieldNo].zac+1;  { pozicija segmenta }
              KeyLen := RecInfo.fields[FieldNo].dolz;   { dolzina segmenta }
              KeyFlags := flag;                 { podatki o kljucu }
              NumKey := 0;                      { po defoltu 0 }
              NullVal := #0;                    { po defoltu #0 }
              Reserved := 0;                    { vedno 0 }
            END;
        END;

      Inc(SegNo);          { naslednji segment }
    END;

  SkipBar(StrFileInfo,Indeks);   { preskocimo morebitni znak '|' }

  NumOfSegs := SegNo;  { stevilo segmentov }
  MakeIndexInfo := ok;
END;

Function GetFileInfo(const StrFileInfo : STRING;    { opisni niz }
                     VAR PageSize   : Integer;      { velikost strani }
                     VAR PrealSize  : Integer;      { velikost prealokacije }
                     VAR FileFlags  : Word;         { zastavice }
                     VAR Indeks     : Integer):Boolean; { indeks }
{ Vrne podatke o fizicni lasnostih zbirke }
VAR
  len      : Integer;  { dolzina opisnega niza }
  flag     : Word;     { zastavice zbirke }
  FreeSize : Integer;  { treshold }
  ok       : Boolean;  { status napake }

BEGIN
  ok  := True;                   { status napake }
  len := LENGTH(StrFileInfo);    { dolzina opisne vrstice }

  { podatki o zbirki }
  PageSize := GetNum(StrFileInfo,Indeks);   { velikost strani v faktorju 256 }

  IF PageSize>8 THEN
    ok := False;

  flag := 0;  { po defoltu fiksni zapisi brez cesar koli }
  prealSize := 0;     { ni prealokacije }
  SkipBlanks(StrFileInfo,Indeks); { preskocimo morebitne presledke }
  WHILE (Indeks<=len) AND (StrFileInfo[Indeks]<>'|') AND ok DO { do konca niza }
    BEGIN
      CASE StrFileInfo[Indeks] OF
         'V' : flag := flag OR $01;         { zapisi spremenljive dolzine }
         'B' : flag := flag OR $02;         { blank truncation }
         'C' : flag := flag OR $08;         { kompresija }
         'K' : flag := flag OR $10;         { samo kljuc }
         'P' : BEGIN    { file prealocation }
                 Inc(Indeks);
                 PrealSize := GetNum(StrFileInfo,Indeks);
                 flag := flag OR  $04;
               END;
         '%' : BEGIN    { dodatni prostor }
                 Inc(Indeks);
                 FreeSize := GetNum(StrFileInfo,Indeks);
                 IF FreeSize IN [1..3] THEN  { 10,20 ali 30 %}
                   flag := flag OR (freeSize*64)   {!!!}
                 ELSE
                   ok := False;  { napaka }
               END;
      ELSE
        ok := False;
      END;
      Inc(Indeks);
      SkipBlanks(StrFileInfo,Indeks); { preskocimo morebitne presledke }
    END;

  SkipBar(StrFileInfo,Indeks);   { preskocimo morebitni znak '|' }

  FileFlags    := flag;
  GetFileInfo := ok;
END;

Function ImaACSInfo(const StrFileInfo : String;
                    VAR StrAltColSeq  : String;
                    VAR Indeks : Integer):Boolean;
{ Vrne morebitno ime sortirne zbirke }
BEGIN
  StrAltColSeq := '';  { nima imena }
  SkipBlanks(StrFileInfo,Indeks); { preskocimo morebitne presledke }
  WHILE (Indeks<=Length(StrFileInfo)) AND (StrFileInfo[Indeks]<>'|') DO { do konca niza }
    BEGIN
      StrAltColSeq := StrAltColSeq+StrFileInfo[Indeks];
      Inc(Indeks);
    END;
  Result := StrAltColSeq<>'';
END;

Function MakeFileInfo(StrFileInfo : STRING;
                      VAR BtSpec : MaxSpecification;
                      VAR SpecSize : Integer):INTEGER;
{ Tvori kompletne specifikacije o zbirki }

VAR
  Indeks : Integer;    { indeks v opisni vrstici }
  ok     : BOOLEAN;    { status napake }

  { opis zapisa }
  RecInfo    : tyRecordInfo; { polja v zapisih }
  NoOfFields : Integer;      { stevilo polj }
  Rlen       : Word;         { dolzina v zlogih }

  { opis indeksov }
  imaAltColSeq : Boolean;    { ali ima ACS }
  NumOfSegs  : Integer;      { stevilo segmentov }
  NumOfKeys  : Integer;      { stevilo kljucev }

  { opis datoteke }
  PS         : Integer;      { velikost strani }
  PrealSize  : Integer;      { velikost prealokacije }
  FF         : Word;         { zastavice }

  { ACS }
  StrAltColSeq  : String;

  i : Integer;

BEGIN
  FOR i:= 1 TO Length(StrFileInfo) DO
    StrFileInfo[i] := UpCase(StrFileInfo[i]);

  Indeks := 1;   { indeks v opisu }

  { Podatki o zgradbi zapisa }
  ok := MakeRecordInfo(StrFileInfo,RecInfo,NoOfFields,Rlen,Indeks);


  { Podatki o indeksnih segmentih }
  IF ok THEN
    ok := MakeIndexInfo(StrFileInfo,       { opisni niz }
                        RecInfo,           { polja v zapisih }
                        NoOfFields,        { stevilo komponent }
                        BtSpec,            { podatki o kljucih ...}
                        NumOfSegs,         { stevilo segmentov }
                        NumOfKeys,         { stevilo kljucev }
                        imaAltColSeq,      { ali ima ACS }
                        Indeks);

  { podatki o zbirki }
  IF ok THEN
    ok := GetFileInfo(StrFileInfo,       { opisni niz }
                      PS,                { velikost strani }
                      PrealSize,         { velikost prealokacije }
                      FF,                { zastavice }
                      Indeks);

  IF ok THEN
    BEGIN
      IF PS = 0 THEN { avtomatska dolocitev velikosti - kasneje }
        PS := 4; { zacasno }
      WITH BtSpec.FileSpec DO
        BEGIN
          RecLen := Rlen;           { dolzina zapisa v zlogih }
          PageSize := PS*256;       { ??? }
          NumIdx := NumOfKeys;      { stevilo kjucev }
          NumRec := 0;              { vedno 0 za CREATE }
          FileFlags := FF;          { zastavice za zbirko }
          Reserved := 0;            { vedno 0 }
          Prealloc := PrealSize;    { velikost prealokacije }
        END;

      { osnovna velikost specifikacij }
      SpecSize := SizeOf(FileSpecification)+NumOfSegs*SizeOf(KeySpecification);

      { preverimo ACS }
      IF ImaACSInfo(StrFileInfo,StrAltColSeq,Indeks) THEN
        BEGIN
          IF imaAltColSeq THEN  { ce je sploh potrebna }
            BEGIN
              { NumOfSegs je stevilo kljucnih segmentov =
                stevilka zadnjega segmenta+1 }
              IF NumOfSegs >= 23 THEN { iskoristili smo vse segmente }
                ok := NaloziACS(StrAltColSeq,BtSpec.AltColSeq)
              ELSE
                ok := NaloziACS(StrAltColSeq,BtSpec.KeySpec[NumOfSegs]);
              IF ok THEN
                Inc(SpecSize,SizeOf(AltColSequence)); { popravimo dolzino definicij }
            END
        END
      ELSE IF imaAltColSeq THEN { potrebujemo sortirno zbirko vendar ta ni definirana }
        ok := False;
    END;

  MakeFileInfo := ORD(NOT ok);  { vrnemo kodo napake }
END;

END.
