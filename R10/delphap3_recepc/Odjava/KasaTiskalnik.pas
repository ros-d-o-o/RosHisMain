unit KasaTiskalnik;

interface
 Uses Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, appGlob, WinSpool;

Const KT_1250 = 0;
      KT_852  = 1;
      KT_YAscii = 2;

Type TTiskalnik = Class
  Private
   Handle: THandle;
   N: DWORD;
   DocInfo1: TDocInfo1;
   PrinterName:String;

   Procedure Prevedi(Var Niz :String);
   Procedure InternalInit;
  Public
   Kodna_Tabela : Word;
   InitStr,
   Start_B,Stop_B,
   Start_I,Stop_I,
   Start_W,Stop_W,
   OdreziStr : String[20]; //escape code

   Laser_Je  : Boolean;
   Laser_Zamik_Levi,
   Laser_Zamik_Zgoraj,
   Laser_Dolzina_Strani : Integer;
   Laser_Velikost_Fontov : Integer;
   Laser_X, Laser_Y : Integer;
   Laser_PrinterIndex : Integer;
   Laser_PrinterIndex_Old : Integer;
   Laser_Spodrezovanje : Double;
   Procedure Inicializacija(I,bB,eB,bI,eI,bW,eW,O : Variant; PrnName:String; Code_Page : Word);
   Procedure SprostiTiskalnik;
   Procedure ZacetekDokumenta(Opis:PChar);
   Procedure KonecDokumenta;
   Procedure Blank(st : Integer); //Line Feed
   Procedure Tisk_P(Niz : String); //navaden tisk
   Procedure Tisk_B(Niz : String); //tiskanje bold
   Procedure Tisk_I(Niz : String); //tiskanje Italic
   Procedure Tisk_W(Niz : String); //Tiskanje Siroko
   Procedure FF;
   Procedure LF;
   Procedure Odrezi;
   Procedure Resetiraj;
   Procedure RawPrint(Niz : String);
  End;

implementation
 Uses KasaQuickReport, QRCtrls, Printers;

 Procedure TTiskalnik.InternalInit;
  Begin
   InitStr   := '';
   Start_B   := '';
   Stop_B    := '';
   Start_I   := '';
   Stop_I    := '';
   Start_W   := '';
   Stop_W    := '';
   OdreziStr := '';
   Kodna_Tabela :=0;

   Laser_Zamik_Levi   := 40;
   Laser_Zamik_Zgoraj  := 20;
   Laser_Dolzina_Strani := 1120;
   Laser_Velikost_Fontov := 10;
   Laser_X := 1;
   Laser_Y := 1;
   Laser_Spodrezovanje := 0.7;
  End;

Procedure TTiskalnik.ZacetekDokumenta(Opis: PChar);
 Begin
   If Not Laser_Je Then
    Begin
     DocInfo1.pDocName := Opis;
     StartDocPrinter(Handle, 1, @DocInfo1);
     StartPagePrinter(Handle);
    End Else
    Begin
     KasaQReport := TKasaQReport.Create(Application);

     KasaQReport.Font.Name := 'Fixedsys';
     KasaQReport.Font.Pitch := fpFixed;
     KasaQReport.Font.Size := Laser_Velikost_Fontov;
     KasaQReport.Font.Style := [];

     Laser_X := 1;
     Laser_Y := 1;
    End;

 End;

Procedure TTiskalnik.KonecDokumenta;
 Begin

   If Not Laser_Je Then
    Begin
     EndPagePrinter(Handle);
     EndDocPrinter(Handle);
    End Else
    Begin
     KasaQreport.Prepare;
     KasaQreport.QRPrinter.PrinterIndex := Laser_PrinterIndex;
     KasaQreport.Print;
     KasaQReport.free;
     KasaQReport := Nil;
    End;
 End;

Procedure TTiskalnik.SprostiTiskalnik;
 Begin
   If Not Laser_Je Then
    Begin
     ClosePrinter(Handle);
    End;
 End;


 Procedure TTiskalnik.RawPrint(Niz : String);
  Begin
    WritePrinter(Handle, PChar(Niz), Length(Niz), N);
  End;

 Procedure TTiskalnik.Prevedi(Var Niz :String);
  Begin
   If Kodna_Tabela = KT_1250 Then Exit Else
   If Kodna_Tabela = KT_852  Then Niz := W1250To852(Niz) Else
   If Kodna_Tabela = KT_YAscii Then Niz := W1250ToYu(Niz);
  End;

 Procedure TTiskalnik.Inicializacija(I,bB,eB,bI,eI,bW,eW,O : Variant; PrnName :String; Code_Page : Word);
  Var LptStr : String;
      Stevec : Integer;
      PrnNameShort : String;
      Odrezano: Boolean;
      II : INteger;
  Begin
  //za laserja mora bit inicializacija 0-0-0
   For Stevec := VarArrayLowBound(I,1) To VarArrayHighBound(I,1)  Do
        InitStr := InitStr + IntToStr(Round(I[Stevec]));

   If InitStr = '000' Then
      Laser_JE := True;



   If Not Laser_Je Then
    Begin
        PrnNameShort := '';
        Odrezano := False;
        For STevec := 1 To Length(PrnName) Do
         Begin
          If (PrnName[STevec]=' ') And (PrnName[STevec+1]='o') And (PrnName[STevec+2]='n')And (PrnName[STevec+3]=' ')
             Then Odrezano := True;
          If Not(Odrezano) Then PrnNameShort := PrnNameShort + PrnName[STevec];
         End;
        InternalInit;
        PrinterName := PrnNameSHort;
        Kodna_Tabela := Code_Page;
         if not OpenPrinter(PChar(PrnNameShort), Handle, nil) then
           begin
            ClosePrinter(Handle);
            ShowMessage('Napaka pri inicializaciji tiskalnika ''' +PrnName+'''   ' + IntToStr(GetLastError));
     //       ClosePrinter(Handle);
            Exit;
           end;
         with DocInfo1 do
         begin
           pDocName := PChar('Raèuni v toèilnici');
           pOutputFile := nil;
           pDataType := 'RAW';
         end;




     //init str
        For Stevec := VarArrayLowBound(I,1) To VarArrayHighBound(I,1)  Do
                InitStr := InitStr + Chr(Round(I[Stevec]));
     //odrezi str
        For Stevec := VarArrayLowBound(O,1) To VarArrayHighBound(O,1)  Do
                OdreziStr := OdreziStr + Chr(Round(O[Stevec]));
     //start_b
        For Stevec := VarArrayLowBound(bB,1) To VarArrayHighBound(bB,1)  Do
                Start_B := Start_B + Chr(Round(bB[Stevec]));
     //stop_b
        For Stevec := VarArrayLowBound(eB,1) To VarArrayHighBound(eB,1)  Do
                Stop_B := Stop_B + Chr(Round(eB[Stevec]));
     //start_i
        For Stevec := VarArrayLowBound(bI,1) To VarArrayHighBound(bI,1)  Do
                Start_I := Start_I + Chr(Round(bI[Stevec]));
     //stop_i
        For Stevec := VarArrayLowBound(eI,1) To VarArrayHighBound(eI,1) Do
                Stop_I := Stop_I + Chr(Round(eI[Stevec]));
     //start_W
        For Stevec := VarArrayLowBound(bW,1) To VarArrayHighBound(bW,1) Do
                Start_W := Start_W + Chr(Round(bW[Stevec]));
     //stop_W
        For Stevec := VarArrayLowBound(eW,1) To VarArrayHighBound(eW,1) Do
                Stop_W := Stop_W + Chr(Round(eW[Stevec]));


     {   ZacetekDokumenta('Inicializacija');
        RawPrint(InitStr);
        KonecDokumenta;}
    End Else //Je laser
    Begin
      InternalInit;
      Laser_PrinterIndex := -1;
      Kodna_Tabela := Code_Page;
      For II :=0 To Printer.Printers.Count-1 Do
       Begin
        If Printer.Printers[II] = PrnName Then
           Laser_PrinterIndex := II;
       End;
    End;
  End;


Procedure TTiskalnik.Blank(st : Integer); //Line Feed
 Var I :Integer;
 Begin
  If Not Laser_Je Then
   Begin
    For I := 1 To St Do
    RawPrint(#10);
   End Else
   Begin
    Laser_Y := Laser_Y + St;
    Laser_X := 1;
    If (Laser_Dolzina_Strani-Laser_Velikost_Fontov) <= (Round((Laser_Y*Laser_Velikost_Fontov +Laser_Zamik_Zgoraj)*1.5)) Then
     Begin
      KasaQreport.Prepare;
      KasaQreport.QRPrinter.PrinterIndex := Laser_PrinterIndex;
      KasaQreport.Print;
      KasaQreport.Free;
      KasaQreport := Nil;
      KasaQReport := TKasaQReport.Create(Application);
      Laser_Y := 1;
      Laser_X := 1;
     End;
   End;
 End;


 Procedure TTiskalnik.Tisk_P(Niz : String); //navaden tisk
 Var L_X : INteger;
  Begin
   Prevedi(Niz);

  If Not Laser_Je Then
   Begin
    Niz := Niz+#10;
    RawPrint(Niz);
   End Else
   Begin
    For L_X := 1 To length(Niz) Do
     With TQRLabel.Create(KasaQReport) Do
      Begin
       Parent    := KasaQReport;
       ParentFont := False;
       Font.Name := 'Fixedsys';
       Font.Pitch := fpFixed;
       Font.Size := Laser_Velikost_Fontov;
       Top       := Round((Laser_Y*Laser_Velikost_Fontov +Laser_Zamik_Zgoraj)*1.5);
       Left      := L_X*Laser_Velikost_Fontov +Laser_Zamik_Levi;
       Left      := Round(Left * Laser_Spodrezovanje);
       Caption   := Niz[L_X];
      End;

      Laser_Y   := Laser_Y + 1;
    If (Laser_Dolzina_Strani-Laser_Velikost_Fontov) <= (Round((Laser_Y*Laser_Velikost_Fontov +Laser_Zamik_Zgoraj)*1.5)) Then
     Begin
      KasaQreport.Prepare;
      KasaQreport.QRPrinter.PrinterIndex := Laser_PrinterIndex;
      KasaQreport.Print;
      KasaQreport.Free;
      KasaQreport := Nil;
      KasaQReport := TKasaQReport.Create(Application);
      Laser_Y := 1;
      Laser_X := 1;
     End;

   End;

  End;

 Procedure TTiskalnik.Tisk_B(Niz : String); //tiskanje bold
 Var L_X : INteger;
  Begin
   Prevedi(Niz);

  If Not Laser_Je Then
   Begin
    Niz := Start_B + Niz + Stop_B;
    Niz := Niz+#10;
    RawPrint(Niz);
   End Else
   Begin
    For L_X := 1 To length(Niz) Do
     With TQRLabel.Create(KasaQReport) Do
      Begin
       Parent    := KasaQReport;
       ParentFont := False;
       Font.Name := 'Fixedsys';
       Font.Pitch := fpFixed;
       Font.Size := Laser_Velikost_Fontov;
       Font.Style := [fsBold];
       Top       := Round((Laser_Y*Laser_Velikost_Fontov +Laser_Zamik_Zgoraj)*1.5);
       Left      := L_X*Laser_Velikost_Fontov +Laser_Zamik_Levi;
       Left      := Round(Left * Laser_Spodrezovanje);
       Caption   := Niz[L_X];
      End;

      Laser_Y   := Laser_Y + 1;

     If (Laser_Dolzina_Strani-Laser_Velikost_Fontov) <= (Round((Laser_Y*Laser_Velikost_Fontov +Laser_Zamik_Zgoraj)*1.5)) Then
     Begin
      KasaQreport.Prepare;
      KasaQreport.QRPrinter.PrinterIndex := Laser_PrinterIndex;
      KasaQreport.Print;
      KasaQreport.Free;
      KasaQreport := Nil;
      KasaQReport := TKasaQReport.Create(Application);
      Laser_Y := 1;
      Laser_X := 1;
     End;
    End;
  End;


 Procedure TTiskalnik.Tisk_I(Niz : String); //tiskanje Italic
 Var L_X : INteger;
  Begin
   Prevedi(Niz);
  If Not Laser_Je Then
   Begin
    Niz := Start_I + Niz + Stop_I;
    Niz := Niz+#10;
    RawPrint(Niz);
   End Else
   Begin
    For L_X := 1 To length(Niz) Do
     With TQRLabel.Create(KasaQReport) Do
      Begin
       Parent    := KasaQReport;
       ParentFont := False;
       Font.Name := 'Fixedsys';
       Font.Pitch := fpFixed;
       Font.Size := Laser_Velikost_Fontov;
       Font.Style := [fsItalic];
       Top       := Round((Laser_Y*Laser_Velikost_Fontov +Laser_Zamik_Zgoraj)*1.5);
       Left      := L_X*Laser_Velikost_Fontov +Laser_Zamik_Levi;
       Left      := Round(Left * Laser_Spodrezovanje);
       Caption   := Niz[L_X];
      End;
      Laser_Y   := Laser_Y + 1;

     If (Laser_Dolzina_Strani-Laser_Velikost_Fontov) <= (Round((Laser_Y*Laser_Velikost_Fontov +Laser_Zamik_Zgoraj)*1.5)) Then
     Begin
      KasaQreport.Prepare;
      KasaQreport.QRPrinter.PrinterIndex := Laser_PrinterIndex;
      KasaQreport.Print;
      KasaQreport.Free;
      KasaQreport := Nil;
      KasaQReport := TKasaQReport.Create(Application);
      Laser_Y := 1;
      Laser_X := 1;
     End;
    End;
  End;
 Procedure TTiskalnik.Tisk_W(Niz : String); //Tiskanje Siroko
 Var L_X : INteger;
  Begin
   Prevedi(Niz);
  If Not Laser_Je Then
   Begin
    Niz := Start_W + Niz + Stop_W;
    Niz := Niz+#10;
    RawPrint(Niz);
   End Else
   Begin
    For L_X := 1 To length(Niz) Do
    With TQRLabel.Create(KasaQReport) Do
      Begin
       Parent    := KasaQReport;
       ParentFont := False;
       Font.Name := 'Fixedsys';
       Font.Pitch := fpFixed;
       Font.Size := Laser_Velikost_Fontov*2;
       Font.Style := [];
       Top       := Round((Laser_Y*Laser_Velikost_Fontov +Laser_Zamik_Zgoraj)*1.5);
       Left      := L_X*Laser_Velikost_Fontov*2-Laser_Velikost_Fontov +Laser_Zamik_Levi;
       Left      := Round(Left * Laser_Spodrezovanje);
       Caption   := Niz[L_X];
      End;
      Laser_Y   := Laser_Y + 2;

    If (Laser_Dolzina_Strani-Laser_Velikost_Fontov) <= (Round((Laser_Y*Laser_Velikost_Fontov +Laser_Zamik_Zgoraj)*1.5)) Then
     Begin
      KasaQreport.Prepare;
      KasaQreport.QRPrinter.PrinterIndex := Laser_PrinterIndex;
      KasaQreport.Print;
      KasaQreport.Free;
      KasaQreport := Nil;
      KasaQReport := TKasaQReport.Create(Application);
      Laser_Y := 1;
      Laser_X := 1;
     End;
    End;
  End;


 Procedure TTiskalnik.Resetiraj;
  Begin
  If Not Laser_Je Then
   Begin
    RawPrint(InitStr);
   End;

  End;

 Procedure TTiskalnik.Odrezi;
  Begin
  If Not Laser_Je Then
   Begin
    RawPrint(OdreziStr);
   End Else
   Begin
//    KasaQreport.Preview;
   End;
  End;

 Procedure TTiskalnik.FF;
  Begin
  If Not Laser_Je Then
   Begin
    RawPrint(#12);
   End Else
   Begin
      KasaQreport.Prepare;
      KasaQreport.QRPrinter.PrinterIndex := Laser_PrinterIndex;
      KasaQreport.Print;
      KasaQreport.Free;
      KasaQreport := Nil;
      KasaQReport := TKasaQReport.Create(Application);
      Laser_Y := 1;
      Laser_X := 1;
   End;
  End;

 Procedure TTiskalnik.LF;
  Begin
  If Not Laser_Je Then
   Begin
    RawPrint(#10);
   End Else
   Begin
    Laser_Y := Laser_Y +1;
    If (Laser_Dolzina_Strani-Laser_Velikost_Fontov) <= (Round((Laser_Y*Laser_Velikost_Fontov +Laser_Zamik_Zgoraj)*1.5)) Then
     Begin
      KasaQreport.Prepare;
      KasaQreport.QRPrinter.PrinterIndex := Laser_PrinterIndex;
      KasaQreport.Print;
      KasaQreport.Free;
      KasaQreport := Nil;
      KasaQReport := TKasaQReport.Create(Application);
      Laser_Y := 1;
      Laser_X := 1;
     End;
   End;
  End;

end.


