unit OdjavaGlob;

interface

uses windows,forms,DB,SysUtils,Dialogs, Controls, Global_params, UnitPrevod;


{ -- Splosna sporocila in opozorila }
function SporociloPotrdi_1(const Sporocilo:string):Boolean;
function SporociloPotrdi(const Sporocilo:string):Boolean;
{ Splosno sporocilo Da/Ne }
function SplosnoBrisanje(DataSet : TDataSet;const Sporocilo:string):Boolean;
{ Brisanje po potrditvi }
function NapakaPotrdi(const Sporocilo:string):Boolean;
{ Napaka sporocilo Da/Ne }
procedure SplosnaNapaka(const Sporocilo:string);
{ Sporocilo o napaki }
procedure SplosnoSporocilo(const Sporocilo:string);
{ Splosno sporocilo }

function DatumOd_DT(datumUra, datumObr : TDateTime) : TDateTime;
{ vrne datum glede na uro v datumu }

function Unformat(Str:string): String;
{ vrne znesek v neformatirani string obliki }

function ZnesekZBesedo(Z : double) : string;


implementation

{ -- Splosna sporocila in opozorila }

function SporociloPotrdi_1(const Sporocilo:string):Boolean;
var
  Spor : string;
begin
  Result := False;
  if Sporocilo='' then
    Spor := 'Potrdi izbiro'
  else
    Spor := Sporocilo;

  if MessageDlg(Spor,mtConfirmation,[mbYes,mbNo],0)=mrYes then
  {if Application.MessageBox(PChar(Spor),
                            PChar(PrevedenTekst('Opozorilo')),
                            MB_ICONINFORMATION+MB_YESNO) = IDYES then}
    Result := True;
end;

function SporociloPotrdi(const Sporocilo:string):Boolean;
var
  Spor : string;
begin
  Result := False;
  if Sporocilo='' then
    Spor := 'Potrdi izbiro'
  else
    Spor := Sporocilo;

  if MessageDlg(PrevedenTekst(Spor),mtConfirmation,[mbYes,mbNo],0)=mrYes then
  {if Application.MessageBox(PChar(PrevedenTekst(Spor)),
                            PChar(PrevedenTekst('Opozorilo')),
                            MB_ICONINFORMATION+MB_YESNO) = IDYES then}
    Result := True;
end;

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

function NapakaPotrdi(const Sporocilo:string):Boolean;
{ Sporocilo o napaki }
begin
  Result := false;
  if Application.MessageBox(PChar(Sporocilo),
                            PChar(PrevedenTekst('Napaka')),MB_ICONHAND+MB_YESNO) = IDYES then
    Result := True;
end;

procedure SplosnaNapaka(const Sporocilo:string);
{ Sporocilo o napaki }
begin
  Application.MessageBox(PChar(PrevedenTekst(Sporocilo)),
                         PChar(PrevedenTekst('Napaka')),
                         MB_ICONHAND+MB_OK);
end;

procedure SplosnoSporocilo(const Sporocilo:string);
{ Sporocilo o napaki }
begin
  Application.MessageBox(PChar(PrevedenTekst(Sporocilo)),
                         PChar(PrevedenTekst('Opozorilo')),MB_ICONINFORMATION{MB_ICONHAND}+MB_OK);
end;


function DatumOd_DT(datumUra, datumObr : TDateTime) : TDateTime;
{ vrne datum glede na uro v datumu }
var
  Hour, Min, Sec, MSec: Word;
begin
//  DecodeTime(datumUra, Hour, Min, Sec, MSec);
//  if Hour < 5 then
  if Int(datumObr) < Int(datumUra) then
    Result := Int(datumUra) - 1
  else
    Result := Int(datumUra);
end;

function Unformat(Str:string): String;
var
  i : Integer;
begin
  Result := '';
  if Length(Str)=0 then
    Exit;
  for i := 1 to Length(Str) do
    if Str[i] = ','  then
      Result := Result + '.'
    else if Str[i] <> '.'  then
      Result := Result + Str[i];
end;


function ZnesekZBesedo(Z : double) : string;
type
  Enice = 1..10;
  Najst = 1..10;
  Deset = 1..10;
  Sto   = 1..10;

  TextEnice = array[Enice] of String[10];
  TextNajst = array[Najst] of String[10];
  TextDeset = array[Deset] of String[10];
  TextSto   = array[Sto]   of String[10];

var
  BesEnice : TextEnice;
  BesNajst : TextNajst;
  BesDeset : TextDeset;
  BesSto   : TextSto;


{
const
  BesEnice : TextEnice  = (
  '',  'ena',   'dva',      'tri',      '{tiri',      'pet',      '{est',      'sedem',      'osem',      'devet');
  BesNajst : TextNajst = (
  'deset','enajst','dvanajst', 'trinajst', '{tirinajst', 'petnajst', '{estnajst', 'sedemnajst', 'osemnajst', 'devetnajst');
  BesDeset : TextDeset = (
  '',     'deset', 'dvajset',  'trideset', '{tirideset', 'petdeset', '{estdeset', 'sedemdeset', 'osemdeset', 'devetdeset');
  BesSto : TextSto = (
  '',     'sto',   'dvesto',   'tristo',   '{tiristo',   'petsto',   '{eststo',   'sedemsto',   'osemsto',   'devetsto');
}
VAR
    strZBesedo    : string;
    str100ZBesedo : string;
    tisoc         : string[10];
    znes_c        : double;
    zacZnesek     : LongInt;

  Function StoDesetEna(znesek1 : DOUBLE) : STRING;  (*   *)
  Begin
      str100ZBesedo := '';
      If znesek1 >= 100 Then Begin
         str100ZBesedo := BesSto[(Trunc(znesek1) div 100) + 1];
         StoDesetEna := str100ZBesedo;
         znesek1 := Trunc(znesek1) mod 100;
      End;

      If znesek1 >= 20 Then Begin
         If (Trunc(znesek1) mod 10) = 0 Then Begin
            str100ZBesedo := str100ZBesedo + BesDeset[(Trunc(znesek1) div 10)+1];
            StoDesetEna := str100ZBesedo;
            Exit;
         End;
         str100ZBesedo := str100ZBesedo + BesEnice[(Trunc(znesek1) mod 10)+1] + 'in'
         +BesDeset[(Trunc(znesek1) div 10) + 1];
         StoDesetEna := str100ZBesedo;
         Exit;
      End;

      If znesek1 >= 10 Then Begin
         str100ZBesedo := str100ZBesedo + BesNajst[Trunc(znesek1)-10+1];
         StoDesetEna := str100ZBesedo;
         Exit
      End;

      If (znesek1 >= 1) Then Begin
         str100ZBesedo := str100ZBesedo + BesEnice[Trunc(znesek1)+1];
         StoDesetEna := str100ZBesedo;
         Exit;
      End;
  End;

Begin
  BesEnice[1] :=  '';
  BesEnice[2] :=  'ena';
  BesEnice[3] :=  'dva';
  BesEnice[4] :=  'tri';
  If CPTiskalnik_Za_LR=1 Then BesEnice[5] :=  '{tiri' Else BesEnice[5] :=  'štiri';
  BesEnice[6] :=  'pet';
  If CPTiskalnik_Za_LR=1 Then BesEnice[7] :=  '{est'  Else BesEnice[7] :=  'šest';
  BesEnice[8] :=  'sedem';
  BesEnice[9] :=  'osem';
  BesEnice[10] := 'devet';

  BesNajst[1] :=  'deset';
  BesNajst[2] :=  'enajst';
  BesNajst[3] :=  'dvanajst';
  BesNajst[4] :=  'trinajst';
  If CPTiskalnik_Za_LR=1 Then BesNajst[5] :=  '{tirinajst' Else BesNajst[5] :=  'štirinajst';
  BesNajst[6] :=  'petnajst';
  If CPTiskalnik_Za_LR=1 Then BesNajst[7] :=  '{estnajst' Else BesNajst[7] :=  'šestnajst';
  BesNajst[8] :=  'sedemnajst';
  BesNajst[9] :=  'osemnajst';
  BesNajst[10]:=  'devetnajst';

  BesDeset[1] :=  '';
  BesDeset[2] :=  'deset';
  BesDeset[3] :=  'dvajset';
  BesDeset[4] :=  'trideset';
  If CPTiskalnik_Za_LR=1 Then BesDeset[5] :=  '{tirideset' Else BesDeset[5] :=  'štirideset';
  BesDeset[6] :=  'petdeset';
  If CPTiskalnik_Za_LR=1 Then BesDeset[7] :=  '{estdeset' Else BesDeset[7] :=  'šestdeset';
  BesDeset[8] :=  'sedemdeset';
  BesDeset[9] :=  'osemdeset';
  BesDeset[10]:=  'devetdeset';

  BesSto[1] := '';
  BesSto[2] := 'sto';
  BesSto[3] := 'dvesto';
  BesSto[4] := 'tristo';
  If CPTiskalnik_Za_LR=1 Then BesSto[5] := '{tiristo' Else BesSto[5] := 'štiristo';
  BesSto[6] := 'petsto';
  If CPTiskalnik_Za_LR=1 Then BesSto[7] := '{eststo'  Else Bessto[7] := 'šeststo';
  BesSto[8] := 'sedemsto';
  BesSto[9] := 'osemsto';
  BesSto[10]:= 'devetsto';

  If CPTiskalnik_Za_LR=1 Then tisoc := 'tiso~' Else tisoc := 'tisoè';

   strZBesedo := '';
   znes_c := Z;

   if znes_c < 0 then begin
     strZBesedo := '- ';
     znes_c := ABS(znes_c);
   end;

   If znes_c >= 1000000 Then Begin
      zacZnesek     := Trunc(znes_c/1000);
      zacZnesek     := Trunc(zacZnesek/1000);
      If ((zacZnesek mod 100) = 1) Then strZBesedo := strZBesedo + 'milijon';
      If ((zacZnesek mod 100) = 2) Then strZBesedo := StoDesetEna(zacZnesek) + 'milijona';
      If (((zacZnesek mod 100) = 3) Or ((zacZnesek mod 100) = 4)) Then strZBesedo := StoDesetEna(zacZnesek) + 'milijoni';
      If ((zacZnesek mod 100) > 4) Then strZBesedo := StoDesetEna(zacZnesek) + 'milijonov';
      ZacZnesek := zacZnesek*1000;
      znes_c := znes_c - zacZnesek*1000;
   End;

   If znes_c >= 1000 Then Begin
      zacZnesek := Trunc(znes_c);
      z:=zacZnesek/1000;
      zacZnesek  := Trunc(z);
      If (zacZnesek <> 1) Then strZBesedo := strZBesedo + StoDesetEna(zacZnesek) + tisoc
      Else strZBesedo := strZBesedo + tisoc;
      znes_c := znes_c - zacZnesek*1000;
   End;

   If znes_c > 0 Then Begin
      strZBesedo := strZBesedo + StoDesetEna(znes_c);
   End;

   if Frac(znes_c) <> 0 then
     ZnesekZBesedo := strZBesedo + ' ' + FormatFloat('##', Frac(znes_c)*100) + '/100'
   else
     ZnesekZBesedo := strZBesedo +' 00/100'; //+FormatFloat('##', Frac(znes_c)*100);
End;


end.
