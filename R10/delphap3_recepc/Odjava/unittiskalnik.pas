unit unittiskalnik;

interface
uses Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, appGlob, WinSpool, Variants, StrUtils;

const KT_1250 = 0;
  KT_852 = 1;
  KT_YAscii = 2;
  KT_CSZ = 3;

type TTiskalnik = class
  private
    Handle: THandle;
    N: DWORD;
    DocInfo1: TDocInfo1;
    PrinterName: AnsiString;
    Tiskanje_Barkode_Ali_Logotipa: Boolean;
    function Treba_Prevest_V_Svahili(Niz: AnsiString): Boolean;
    procedure Prevedi_Svahili(var Niz: AnsiString);
    procedure RawPrint(Niz: AnsiString);
    procedure BeforeRawPrint(Niz: AnsiString);
    procedure Prevedi(var Niz: AnsiString);
    procedure InternalInit;
  public
    Sem_V_Pozicijah: Boolean;
    Kodna_Tabela: Word;
    InitStr,
      Start_B, Stop_B,
      Start_I, Stop_I,
      Start_W, Stop_W,
      //OdreziStr: string[40]; //escape code
      OdreziStr : AnsiString;

    Laser_Je: Boolean;
    Laser_Zamik_Levi,
      Laser_Zamik_Zgoraj,
      Laser_Dolzina_Strani: Integer;
    Laser_Velikost_Fontov: Integer;
    Laser_X, Laser_Y: Integer;
    Laser_PrinterIndex: Integer;
    Laser_PrinterIndex_Old: Integer;
    Laser_Spodrezovanje: Double;
    FIle_Name: AnsiString;
    Datoteka: TextFile;
    Pisem_V_File: Boolean;
    Zadnji_Dokument_TXT: TstringList;
    Zadnji_Dokument_ESC: TstringList;
    constructor Create;
    procedure Inicializacija(I, bB, eB, bI, eI, bW, eW, O: Variant; PrnName: AnsiString; Code_Page: Word);
    procedure SprostiTiskalnik;
    procedure ZacetekDokumenta(Opis: AnsiString);
    procedure KonecDokumenta;
    procedure Blank(st: Integer); //Line Feed
    procedure Tisk_P(Niz: AnsiString); //navaden tisk
    procedure Tisk_B(Niz: AnsiString); //tiskanje bold
    procedure Tisk_I(Niz: AnsiString); //tiskanje Italic
    procedure Tisk_W(Niz: AnsiString); //Tiskanje Siroko
    procedure FF;
    procedure LF;
    procedure Odrezi;
    procedure Resetiraj;
    procedure Surovi_Print(Niz: AnsiString);
    function getBarcodeEscPosCode(l_ean13: AnsiString): AnsiString;
    procedure Tisk_bar(niz: AnsiString);
    procedure KreirajStringListo;
     function Replace(var Str:AnsiString; const OldS,NewS:AnsiString; const CaseSensitive:boolean):AnsiString;
      Function Beseda_V_Stevila(Beseda: AnsiString): Variant;
    Function Beseda(Stavek: AnsiString; katera: Integer): AnsiString;
var Init_printer, Start_bold, End_bold, Odrezi_printer,
    Start_Wide, End_Wide, Start_Italic, End_Italic: AnsiString;
    Preberi_odrezi, Preberi_Escape_code, Preberi_Bold_start, Preberi_Bold_end,
    Preberi_Wide_Start, Preberi_Wide_End, Preberi_Italic_Start, Preberi_Italic_End : AnsiString;
var Escape_lista : TStringList;
  end;

implementation
uses    Printers;


constructor TTiskalnik.Create;
begin
  InternalInit;
end;


Function TTiskalnik.Beseda(Stavek: AnsiString; katera: Integer): AnsiString;
  Var
    I, J, K: Integer;
  Begin
    Stavek := Trim(Stavek) + ' ';
    J := 1;
    K := 1;
    For I := 1 To Length(Stavek) Do
    Begin
      If (Stavek[I] = ' ') And (Stavek[I + 1] <> ' ') Then
      Begin
        If K = katera Then
        Begin
          Result := Trim(Copy(Stavek, J, I - J));
          Exit;
        End;
        Inc(K);
        J := I;
      End;
    End;
    Result := '';
  End;

  Function TTiskalnik.Beseda_V_Stevila(Beseda: AnsiString): Variant;
  Var
    I, J, St: Integer;
    R: Variant;
  Begin
    J := 0;
    R := VarArrayCreate([0, J], varInteger);
    Beseda := Trim(Beseda);
    If Beseda = '' Then
    Begin
      R[J] := 0;
      Result := R;
      Exit;
    End;

    For I := 1 To Length(Beseda) Do
    Begin
      If Beseda[I] = '-' Then
      Begin
        R[J] := St;
        St := 0;
        Inc(J);
        VarArrayRedim(R, J);
      End
      Else
      Begin
        St := St * 10 + Ord(Beseda[I]) - 48;
      End;
    End;
    R[J] := St;
    Result := R;
    { -48 }

  End;


 function TTiskalnik.Replace(var Str:AnsiString; const OldS,NewS:AnsiString; const CaseSensitive:boolean):AnsiString;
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

function TTiskalnik.Treba_Prevest_V_Svahili(Niz: AnsiString): Boolean;
begin
//  DelNumeric(Niz);
  Replace(Niz, '.', '', False);
  Replace(Niz, ',', '', False);
  Replace(Niz, ':', '', False);
  Replace(Niz, '%', '', False);
  Replace(Niz, '*', '', False);
  Replace(Niz, '-', '', False);
  Replace(Niz, '**', '', False);
  Replace(Niz, '***', '', False);
  Replace(Niz, '>', '', False);
  Replace(Niz, '>>', '', False);
  Replace(Niz, '<', '', False);
  Replace(Niz, Start_B, '', False);
  Replace(Niz, Stop_B, '', False);
  Replace(Niz, Start_I, '', False);
  Replace(Niz, Stop_I, '', False);
  Replace(Niz, Start_W, '', False);
  Replace(Niz, Stop_W, '', False);
  Result := Niz <> '';
end;

procedure TTiskalnik.Prevedi_Svahili(var Niz: AnsiString);
var I: Integer;
  St, Res: AnsiString;
begin

  I := 1;
  Res := '';
  St := '';
  while I <= Length(Niz) do
  begin
    if ((Niz[I] = ' ') or (Niz[I] = Chr(27))) and (St <> '') then
    begin
      if Treba_Prevest_V_Svahili(St)
        then Res := Res + St
      else Res := Res + St;
      St := '';
    end else
      if I > 1 then
      begin
        if (Niz[I - 1] = ':') and (St <> '') then
        begin
          if Treba_Prevest_V_Svahili(St)
            then Res := Res + St
          else Res := Res + St;
          St := '';
        end;
      end;

    if I > 1 then
    begin
      if (Niz[I - 1] = ':') then
      begin
        Res := Res + Niz[I];
      end else
        if (Niz[I] = ' ') then Res := Res + Niz[I]
        else St := St + Niz[I];
    end else
      if (Niz[I] = ' ') then Res := Res + Niz[I]
      else St := St + Niz[I];

    Inc(I);
  end;
  if Treba_Prevest_V_Svahili(St)
    then Res := Res + St
  else Res := Res + St;
  St := '';
  Niz := Res;

end;


procedure TTiskalnik.Surovi_Print(Niz: AnsiString);
begin

  Tiskanje_Barkode_Ali_Logotipa := True;
  BeforeRawPrint(Niz);
  RawPrint(Niz);
end;

procedure TTiskalnik.InternalInit;
begin
  InitStr := '';
  Start_B := '';
  Stop_B := '';
  Start_I := '';
  Stop_I := '';
  Start_W := '';
  Stop_W := '';
  OdreziStr := '';
//  Kodna_Tabela := 0;

  Laser_Zamik_Levi := 40;
  Laser_Zamik_Zgoraj := 20;
  Laser_Dolzina_Strani := 1120;
  Laser_Velikost_Fontov := 10;
  Laser_X := 1;
  Laser_Y := 1;
  Laser_Spodrezovanje := 0.7;
end;

procedure TTiskalnik.ZacetekDokumenta(Opis: AnsiString);
var
  OpisWD : WideString;
  OpisPointer : PWideChar;
begin
  Tiskanje_Barkode_Ali_Logotipa := False;
  Sem_V_Pozicijah := False;
  Zadnji_Dokument_TXT.Clear;
  Zadnji_Dokument_ESC.Clear;
      OpisWD := Opis;
      OpisPointer := PWideChar(OpisWD);
      DocInfo1.pDocName := OpisPointer;
      //DocInfo1.pOutputFile := nil;
      //DocInfo1.pDatatype
      StartDocPrinter(Handle, 1, @DocInfo1);
      StartPagePrinter(Handle);


end;

procedure TTiskalnik.KonecDokumenta;
begin
  if Pisem_V_File then
  begin
    try
      CloseFile(Datoteka);
    except
    end;
  end;

    EndPagePrinter(Handle);
    EndDocPrinter(Handle);

end;

procedure TTiskalnik.SprostiTiskalnik;
begin
  try
    Zadnji_Dokument_TXT.Free;
    Zadnji_Dokument_TXT := nil;
  except
  end;
  try
    Zadnji_Dokument_ESC.Free;
    Zadnji_Dokument_ESC := nil;
  except
  end;

  if not Laser_Je then
  begin
    ClosePrinter(Handle);
  end;
end;


procedure TTiskalnik.BeforeRawPrint(Niz: AnsiString);
var Niz_Brez_ESC: AnsiString;
begin

  Niz_Brez_ESC := Niz;
  Replace(Niz_Brez_ESC, InitStr, '', False);
  Replace(Niz_Brez_ESC, Start_I, '', False);
  Replace(Niz_Brez_ESC, Stop_I, '', False);
  Replace(Niz_Brez_ESC, Start_W, '', False);
  Replace(Niz_Brez_ESC, Stop_W, '', False);
  Replace(Niz_Brez_ESC, Start_B, '', False);
  Replace(Niz_Brez_ESC, Stop_B, '', False);
  Replace(Niz_Brez_ESC, OdreziStr, '', False);
//panik    Replace(Niz_Brez_ESC,#10,#13#10,False);
  Niz_Brez_ESC := YuTo1250(Niz_Brez_ESC);


  if not (Tiskanje_Barkode_Ali_Logotipa) then
//    Zadnji_Dokument_TXT.Add( replacestr(Niz_Brez_Esc,' t ',''));
    Zadnji_Dokument_TXT.Text := Zadnji_Dokument_TXT.Text + replacestr(Niz_Brez_Esc, ' t ', '');

  Zadnji_Dokument_ESC.Text := Zadnji_Dokument_ESC.Text + Niz;


  Tiskanje_Barkode_Ali_Logotipa := False;

end;

procedure TTiskalnik.RawPrint(Niz: AnsiString);
begin
WritePrinter(Handle, PAnsiChar(Niz), Length(Niz), N);
end;

procedure TTiskalnik.Prevedi(var Niz: AnsiString);
begin
  if Kodna_Tabela = KT_1250 then Exit else
    if Kodna_Tabela = KT_852 then Niz := W1250To852(Niz) else
      if Kodna_Tabela = KT_YAscii then Niz := W1250ToYu(Niz);
end;

procedure TTiskalnik.Inicializacija(I, bB, eB, bI, eI, bW, eW, O: Variant; PrnName: AnsiString; Code_Page: Word);
var LptStr: AnsiString;
  Stevec: Integer;
  PrnNameShort: String;
  PrnWD : WideString;
  PrnPointer : PWideChar;
  Odrezano: Boolean;
  II, J: INteger;
      //I: TObject;
begin
  if Zadnji_Dokument_TXT = nil then
    Zadnji_Dokument_TXT := TstringList.Create; // tukaj se shranjuje zadnji natisnjen dokument
  if Zadnji_Dokument_ESC = nil then
    Zadnji_Dokument_ESC := TstringList.Create; // tukaj se shranjuje zadnji natisnjen dokument
  //za laserja mora bit inicializacija 0-0-0
//  for Stevec := VarArrayLowBound(I, 1) to VarArrayHighBound(I, 1) do
//    InitStr := InitStr + IntToStr(Round(I[Stevec]));
//
//  if InitStr = '000' then Laser_JE := True
//  else
  Laser_JE := False;



  if not Laser_Je then
  begin
    PrnNameShort := '';
    Odrezano := False;
    for STevec := 1 to Length(PrnName) do
    begin
      if (PrnName[STevec] = ' ') and (PrnName[STevec + 1] = 'o') and (PrnName[STevec + 2] = 'n') and (PrnName[STevec + 3] = ' ')
        then Odrezano := True;
      if not (Odrezano) then PrnNameShort := PrnNameShort + PrnName[STevec];
    end;
    InternalInit;
    PrinterName := PrnNameSHort;
    PrnWD := PrnNameShort;
    PrnPointeR := PWideChar(PrnWD);
    Kodna_Tabela := Code_Page;
    if not OpenPrinter(PrnPointer, Handle, nil)  then
    begin
      ClosePrinter(Handle);

     //       ClosePrinter(Handle);
      Exit;
    end;

//    with DocInfo1 do
//    begin
//      pDocName := PChar('Raèuni v toèilnici');
//      pOutputFile := nil;
//      pDataType := 'RAW';
//    end;




     //init str
//    for Stevec := VarArrayLowBound(I, 1) to VarArrayHighBound(I, 1) do
//      //InitStr := InitStr + Chr(Round(I[Stevec]));
//
//      InitStr := '';
//      //InitStr := chr(27) + chr(64) + chr(27) + chr(99) + chr(48) + chr(2);
//
//     //odrezi str
//    for Stevec := VarArrayLowBound(O, 1) to VarArrayHighBound(O, 1) do
      //OdreziStr := OdreziStr + Chr(Round(O[Stevec]));
      Escape_lista.Delimiter := '-';
      Escape_lista.DelimitedText := Preberi_odrezi;
      for J := 0 to Escape_Lista.Count - 1 do
      Begin
        Odrezi_Printer := Odrezi_printer + chr(StrToInt(Escape_lista[J]));
      End;
//      OdreziStr := chr(27) + chr(100) + chr(4) + chr(29) + chr(86) + chr(1);   //koda za odreži
      OdreziStr := Odrezi_Printer;
//
//     //start_b
//    for Stevec := VarArrayLowBound(bB, 1) to VarArrayHighBound(bB, 1) do
//      Start_B := Start_B + Chr(Round(bB[Stevec]));
//     //stop_b
//    for Stevec := VarArrayLowBound(eB, 1) to VarArrayHighBound(eB, 1) do
//      Stop_B := Stop_B + Chr(Round(eB[Stevec]));
//     //start_i
//    for Stevec := VarArrayLowBound(bI, 1) to VarArrayHighBound(bI, 1) do
//      Start_I := Start_I + Chr(Round(bI[Stevec]));
//     //stop_i
//    for Stevec := VarArrayLowBound(eI, 1) to VarArrayHighBound(eI, 1) do
//      Stop_I := Stop_I + Chr(Round(eI[Stevec]));
//     //start_W
//    for Stevec := VarArrayLowBound(bW, 1) to VarArrayHighBound(bW, 1) do
//      Start_W := Start_W + Chr(Round(bW[Stevec]));
//     //stop_W
//    for Stevec := VarArrayLowBound(eW, 1) to VarArrayHighBound(eW, 1) do
//      Stop_W := Stop_W + Chr(Round(eW[Stevec]));
//
//
//     {   ZacetekDokumenta('Inicializacija');
//        RawPrint(InitStr);
//        KonecDokumenta;}
  end else //Je laser
  begin
    InternalInit;
    Laser_PrinterIndex := -1;
    Kodna_Tabela := Code_Page;
    for II := 0 to Printer.Printers.Count - 1 do
    begin
      if Printer.Printers[II] = PrnName then
        Laser_PrinterIndex := II;
    end;
  end;
end;


procedure TTiskalnik.Blank(st: Integer); //Line Feed
var I: Integer;
begin

    for I := 1 to St do
    begin
      BeforeRawPrint(#13 + #10);
      RawPrint(#13 + #10);
    end;

end;


procedure TTiskalnik.Tisk_P(Niz: AnsiString); //navaden tisk
var L_X: INteger;
begin
  if (LeftStr(Niz, 10) = '----------') //Or
//      (LeftStr(Niz,10)='__________') Or
      //(LeftStr(Niz,10)='==========')
  then Sem_V_Pozicijah := not (Sem_V_Pozicijah);
  if not (Sem_V_Pozicijah) then Prevedi_Svahili(Niz);
  Prevedi(Niz);

  Niz := Niz + #13 + #10;
  BeforeRawPrint(Niz);
  RawPrint(Niz);

end;


function TTiskalnik.getBarcodeEscPosCode(l_ean13: AnsiString): AnsiString;
var
  l_return,v: AnsiString;

  function EAN13_Check_Digit(St: AnsiString): integer;
  var
    I, A, B: integer;
  begin
    if Length(st) <> 12 then
    begin
      ShowMessage('EAN code Must be 12 digits long');
      Result := 0;
      Exit;
    end;

    A := 0;

    for I := 1 to 6 do
    begin
      A := A + StrToInt(St[I * 2]);
    end;
    A := A * 3;

    B := 0;
    for I := 1 to 6 do
    begin
      B := B + StrToInt(St[I * 2 - 1]);
    end;

    A := A + B;

    B := 10 - StrToInt(IntToStr(A)[Length(IntToStr(A))]);
    Result := StrToInt(IntToStr(B)[Length(IntToStr(B))]);

  end;

begin
 {    printBarcode = Chr$(GS) & "h" & Chr$(bar_height) 'Bardcode Hieght
    printBarcode = printBarcode & Chr$(GS) & "w" & Chr$(bar_width) 'Barcide Width
    printBarcode = printBarcode & Chr$(GS) & "f" & Chr$(bar_font) 'Font for HRI characters
    printBarcode = printBarcode & Chr$(GS) & "H" & Chr$(bar_pos) 'Position of HRI characters
    printBarcode = printBarcode & Chr$(GS) & "k" & Chr$(69) & Chr$(20) 'Print Barcode Symbology 39
    printBarcode = printBarcode & msg & Chr$(0) & vbCrLf
    printBarcode = printBarcode & Chr$(GS) & "d" & Chr$(3) & vbCrLf
    printBarcode = printBarcode & Chr$(GS) & "@"}
  v := LeftPadChr(l_ean13, 12, '0');
  v := v + IntToStr(EAN13_Check_Digit(v));


  //Chr$(GS) & "k" & Chr$(69) & Chr$(20)
  l_return := CHR(29) + chr(107)+chr(69)+chr(20)+v+chr(0);
//  l_return := l_return + l_ean13; // Print bar code
//  l_return := l_return + l_ean13; // Print bar code number under thge barcode

  Result := l_return
end;

procedure TTiskalnik.Tisk_bar(niz: AnsiString);
begin
  Niz := getBarcodeEscPosCode(niz);
  Niz := Niz + #13 + #10;
  BeforeRawPrint(Niz);
  RawPrint(Niz);
end;

procedure TTiskalnik.Tisk_B(Niz: AnsiString); //tiskanje bold
var L_X: INteger;
    J : Integer;
begin
  if (LeftStr(Niz, 10) = '----------') then Sem_V_Pozicijah := not (Sem_V_Pozicijah);
  if not (Sem_V_Pozicijah) then Prevedi_Svahili(Niz);
  Prevedi(Niz);

//    Niz := chr(27) + chr(33) + chr(8) + Niz + chr(27) + chr(33) + chr(0);   //koda za Bold

      Escape_lista.Delimiter := '-';
      Escape_lista.DelimitedText := Preberi_Bold_start;
      Start_Bold := '';
      for J := 0 to Escape_Lista.Count - 1 do
      Begin
        Start_Bold := Start_Bold + chr(StrToInt(Escape_lista[J]));
      End;
      Escape_lista.Delimiter := '-';
      Escape_lista.DelimitedText := Preberi_Bold_End;
      End_Bold := '';
      for J := 0 to Escape_Lista.Count - 1 do
      Begin
        End_Bold := End_Bold + chr(StrToInt(Escape_lista[J]));
      End;

    Niz := Start_Bold + Niz + End_Bold;

    Niz := Niz + #13 + #10;
    BeforeRawPrint(Niz);
    RawPrint(Niz);
end;


procedure TTiskalnik.Tisk_I(Niz: AnsiString); //tiskanje Italic
var L_X: INteger;
    J : Integer;
begin
  if (LeftStr(Niz, 10) = '----------') then Sem_V_Pozicijah := not (Sem_V_Pozicijah);
  if not (Sem_V_Pozicijah) then Prevedi_Svahili(Niz);
  Prevedi(Niz);

//    Niz := chr(27) + chr(33) + chr(8) + Niz + chr(27) + chr(33) + chr(0);   //koda za Bold

      Escape_lista.Delimiter := '-';
      Escape_lista.DelimitedText := Preberi_Italic_Start;
      Start_Italic := '';
      for J := 0 to Escape_Lista.Count - 1 do
      Begin
        Start_Italic := Start_Italic + chr(StrToInt(Escape_lista[J]));
      End;
      Escape_lista.Delimiter := '-';
      Escape_lista.DelimitedText := Preberi_Italic_End;
      End_Italic := '';
      for J := 0 to Escape_Lista.Count - 1 do
      Begin
        End_Italic := End_Italic + chr(StrToInt(Escape_lista[J]));
      End;

    Niz := Start_Italic + Niz + End_Italic;

    Niz := Niz + #13 + #10;
    BeforeRawPrint(Niz);
    RawPrint(Niz);

end;

procedure TTiskalnik.Tisk_W(Niz: AnsiString); //Tiskanje Siroko
var L_X: INteger;
    J : Integer;
begin
  if (LeftStr(Niz, 10) = '----------') then Sem_V_Pozicijah := not (Sem_V_Pozicijah);
  if not (Sem_V_Pozicijah) then Prevedi_Svahili(Niz);
  Prevedi(Niz);

//    Niz := chr(27) + chr(33) + chr(32) + Niz + Stop_B + chr(27) + chr(33) + chr(0);    // escape code za Wide

          Escape_lista.Delimiter := '-';
      Escape_lista.DelimitedText := Preberi_Wide_Start;
      Start_Wide := '';
      for J := 0 to Escape_Lista.Count - 1 do
      Begin
        Start_Wide := Start_Wide + chr(StrToInt(Escape_lista[J]));
      End;
      Escape_lista.Delimiter := '-';
      Escape_lista.DelimitedText := Preberi_Wide_End;
      End_Wide := '';
      for J := 0 to Escape_Lista.Count - 1 do
      Begin
        End_Wide := End_Wide + chr(StrToInt(Escape_lista[J]));
      End;

    Niz := Start_Wide + Niz + End_Wide;

    Niz := Niz + #13 + #10;
    BeforeRawPrint(Niz);
    RawPrint(Niz);

end;


procedure TTiskalnik.Resetiraj;
var J : Integer;
begin
  if not Laser_Je then
  begin
//  InitStr := chr(27) + chr(64) + chr(27) + chr(99) + chr(48) + chr(2)+chr(27)+chr(33)+chr(0);  // Escape code za printer
      Escape_lista.Delimiter := '-';
      Escape_lista.DelimitedText := Preberi_Escape_code;
      Init_printer := '';
      for J := 0 to Escape_Lista.Count - 1 do
      Begin
        Init_printer := Init_printer + chr(StrToInt(Escape_lista[J]));
      End;
    InitStr := Init_printer;

    BeforeRawPrint(InitStr);
    RawPrint(InitStr);
  end;

end;

procedure TTiskalnik.Odrezi;
begin
  if not Laser_Je then
  begin
//  OdreziStr := chr(27) + chr(100) + chr(4) + chr(29) + chr(86) + chr(1);
    BeforeRawPrint(OdreziStr);
    RawPrint(OdreziStr);
  end else
  begin
//    KasaQreport.Print;
  end;
end;

procedure TTiskalnik.FF;
begin

    BeforeRawPrint(#12);
    RawPrint(#12);

end;

procedure TTiskalnik.LF;
begin

    BeforeRawPrint(#13 + #10);
    RawPrint(#13 + #10);

end;

procedure TTiskalnik.KreirajStringListo;
begin
  Escape_lista := TStringList.Create;
end;

initialization

finalization


end.

