unit RecpWord;

interface
uses Variants;

procedure PokliciDokument(const Osnova,Ime:string;mail:boolean;Parametri:Variant);
procedure PrintajDokument(const Osnova,Ime:string;mail:boolean;Parametri:Variant; Kopij:integer);
procedure PrikaziDokumentWord(Ime : string);

implementation

uses
  ComObj,SysUtils,AppGlob,FormWord,Classes,StrFunc,ShellAPI,Forms,Windows,Global_params,
  Printers, Messages, Graphics, Controls, Dialogs,
  StdCtrls, UnitPrevod;
var
  MSWord: Variant;

procedure PokliciDokument(const Osnova,Ime:string;mail:boolean;Parametri:Variant);
var
  TipDokumenta : string;

  procedure TestTabela;
  var
    StrToAdd : String;
    wrdSelection, wrdMailMerge, wrdMergeFields : Variant;
       wdAdjustNone,wdGray25,wdAlignParagraphCenter :  integer;
  begin

wrdSelection := MSWord.Selection;
wrdSelection.TypeText('IGOR');
exit;
// Insert a new table with 9 rows and 4 columns
  MSWord.Tables.Add(wrdSelection.Range,9,4);
  MSWord.Tables.Item(1).Columns.Item(1).SetWidth(51,wdAdjustNone);
  MSWord.Tables.Item(1).Columns.Item(2).SetWidth(170,wdAdjustNone);
  MSWord.Tables.Item(1).Columns.Item(3).SetWidth(100,wdAdjustNone);
  MSWord.Tables.Item(1).Columns.Item(4).SetWidth(111,wdAdjustNone);
  // Set the shading on the first row to light gray

  MSWord.Tables.Item(1).Rows.Item(1).Cells
      .Shading.BackgroundPatternColorIndex := wdGray25;
  // BOLD the first row
  MSWord.Tables.Item(1).Rows.Item(1).Range.Bold := True;
  // Center the text in Cell (1,1)
  MSWord.Tables.Item(1).Cell(1,1).Range.Paragraphs.Alignment :=
        wdAlignParagraphCenter;

(*  // Fill each row of the table with data
  FillRow(MSWord, 1, 'Class Number', 'Class Name', 'Class Time',
     'Instructor');
  FillRow(MSWord, 2, 'EE220', 'Introduction to Electronics II',
     '1:00-2:00 M,W,F', 'Dr. Jensen');
  FillRow(MSWord, 3, 'EE230', 'Electromagnetic Field Theory I',
     '10:00-11:30 T,T', 'Dr. Crump');
  FillRow(MSWord, 4, 'EE300', 'Feedback Control Systems',
     '9:00-10:00 M,W,F', 'Dr. Murdy');
  FillRow(MSWord, 5, 'EE325', 'FDvanced Digital Design',
     '9:00-10:30 T,T', 'Dr. Alley');
  FillRow(MSWord, 6, 'EE350', 'FDvanced Communication Systems',
     '9:00-10:30 T,T', 'Dr. Taylor');
  FillRow(MSWord, 7, 'EE400', 'FDvanced Microwave Theory',
     '1:00-2:30 T,T', 'Dr. Lee');
  FillRow(MSWord, 8, 'EE450', 'Plasma Theory',
     '1:00-2:00 M,W,F', 'Dr. Davis');
  FillRow(MSWord, 9, 'EE500', 'Principles of VLSI Design',
     '3:00-4:00 M,W,F', 'Dr. Ellison');
  *)
  end;

  procedure PokliciDokumentWordApp;
  var
    I : Integer;
    Novi : Boolean;
    X : Variant;
  begin
    Novi := VarIsNull(MSWord);
    {if not Novi then
      try
        X := MSWord.CountBookmarks;
      except
        Novi := True;
      end;}
    if Novi then
      MSWord := CreateOleObject('Word.Application');	{ create instance from ProgID }

    try
      MSWord.Documents.Open(Osnova);
    except
      MSWord := CreateOleObject('Word.Application');	{ create instance from ProgID }
      MSWord.Documents.Open(Osnova);
    end;

    if not VarIsNull(Parametri) then
      for I:=VarArrayLowBound(Parametri,1) to VarArrayHighBound(Parametri,1) do
        begin
          msword.
//          MsWord.Selection.Find.ClearFormatting;
          MsWord.Selection.Find.Text := '#'+IntToZeroStr(I+1,2);
          MsWord.Selection.Find.Replacement.Text := Parametri[I];
          MsWord.Selection.Find.Forward := True;
//          MsWord.Selection.Find.Wrap := wdFindContinue;
          MsWord.Selection.Find.Format := False;
      //    MsWord.Selection.Find.MatchCase := wrfMatchCase in Flags;
      //    MsWord.Selection.Find.MatchWholeWord := False;
      //    MsWord.Selection.Find.MatchWildcards := wrfMatchWildcards in Flags;
      //    MsWord.Selection.Find.MatchSoundsLike := False;
          MsWord.Selection.Find.MatchAllWordForms := false;

          MsWord.Selection.Find.Execute(Replace := 2); //1); //wdReplaceAll);



{          if I < 99 then
            MsWord.EditReplace(Find := '#'+IntToZeroStr(I+1,2), Replace := Parametri[I],
                               ReplaceAll := 1)
          else
            MsWord.EditReplace(Find := '$'+IntToZeroStr(I+1,3), Replace := Parametri[I],
                               ReplaceAll := 1);
 }
        end;

//    TestTabela;

    MSWord.ActiveDocument.SaveAs(Ime);

    if Novi then
      MSWord.AppMaximize;
    MSWord.AppShow;
  end;

  Function HtmlUtf16(const S: WideString): string;
  var
    I: Integer;
  begin
    Result := '';
    for I := 1 to Length(S) do
    begin
      if Word(S[I]) > Word(High(AnsiChar)) then
        Result := Result + '&#' + IntToStr(Word(S[I])) + ';'
      else
        Result := Result + S[I];
    end;
  end;

  procedure PokliciDokumentWord;
  var
    I : Integer;
    Novi : Boolean;
    X : Variant;
  begin
    Novi := VarIsNull(MSWord);
    {if not Novi then
      try
        X := MSWord.CountBookmarks;
      except
        Novi := True;
      end;}
    if Novi then
      MSWord := CreateOleObject('Word.Basic');	{ create instance from ProgID }

    try
      MSWord.FileOpen(Osnova);
    except
      MSWord := CreateOleObject('Word.Basic');	{ create instance from ProgID }
      MSWord.FileOpen(Osnova);
    end;

//
    MSWord.FileSaveAs(Ime);
//    MSWord.FileOpen(Ime);
//


    if not VarIsNull(Parametri) then begin
      {      MsWord.EditReplace(Find := '#01', Replace := HtmlUtf16(Parametri[0]),
                               ReplaceAll := 1);
            MsWord.EditReplace(Find := '#78', Replace := HtmlUtf16(Parametri[77]),
                               ReplaceAll := 1);}

      for I:=VarArrayLowBound(Parametri,1) to VarArrayHighBound(Parametri,1) do
        begin
          if I < 99 then
            MsWord.EditReplace(Find := '#'+IntToZeroStr(I+1,2), Replace := copy(Parametri[I],1,255),
                               ReplaceAll := 1)
          else
            MsWord.EditReplace(Find := '$'+IntToZeroStr(I+1,3), Replace := copy(Parametri[I],1,255),
                               ReplaceAll := 1);
        end;
    end;

//    MSWord.FileSaveAs(Ime);
    MSWord.FileSave;

    if Novi then
      MSWord.AppMaximize;
    MSWord.AppShow;
  end;

  procedure PokliciDokumentHTML;
  var
    HTML : TStringList;
    I : Integer;
    S : widestring;
    ImeF : string;
  begin
    HTML := TStringList.Create;
    HTML.LoadFromFile(Osnova);
    S := HTML.Text;

    if not VarIsNull(Parametri) then
   //   S := StrFunc.WideStringReplace(S,'#01',HtmlUtf16(Parametri[0]),[rfReplaceAll]);
   //   S := StrFunc.WideStringReplace(S,'#78',HtmlUtf16(Parametri[77]),[rfReplaceAll]);
      for I:=VarArrayLowBound(Parametri,1) to VarArrayHighBound(Parametri,1) do
        begin
          if Recepcija_prm='KRKA_ZDR' then
            S := StrFunc.WideStringReplace(S,'$'+IntToZeroStr(I+1,3),HtmlUtf16(Parametri[I]),[rfReplaceAll])
          else begin
            if I < 99 then
              StrFunc.ReplaceWide(S,'#'+IntToZeroStr(I+1,2),Parametri[I],false)
            else
              StrFunc.ReplaceWide(S,'$'+IntToZeroStr(I+1,3),Parametri[I],false);
          end;
        end;
    HTML.Text := S;
    ImeF := Ime+TipDokumenta;

// Igor 02.10.2013 >>
    if (Recepcija_prm='BLED_GHT') AND FileExists(ImeF) then begin

      if MessageDlg(PrevedenTekst('Dokument že obstaja! Potrdi ponovno zapisavanja dokumenta  '),mtWarning, [mbYes, mbNo], 0) = mrYes then begin
        RenameFile(ImeF, Ime+'_'+FormatDateTime('dd-mm-yyyy-hh-nn-ss',Now)+TipDokumenta);
      end
      else begin
        MessageDlg(PrevedenTekst('Postopek je prekinjen!'),mtInformation,[mbOk],0);
        Exit;
      end;
    end;
// Igor 02.10.2013 <<


    HTML.SaveToFile(ImeF);

    if not mail then
//      ShellAPI.ShellExecute(Forms.Application.Handle,'open',PChar(ImeF),nil,nil,windows.SW_MINIMIZE);
      //ShellAPI.ShellExecute(Forms.Application.Handle,'open',PChar(ImeF),nil,nil,windows.SW_SHOWNORMAL);
      if (OdpriProgramHTML_prm<>'') then
        ShellAPI.ShellExecute(Forms.Application.Handle,'open', PChar(OdpriProgramHTML_prm), PChar('"'+ImeF+'"'), nil, windows.SW_SHOWNORMAL)
      else
        ShellAPI.ShellExecute(Forms.Application.Handle,'open', PChar(ImeF),nil,nil,windows.SW_SHOWNORMAL);

  end;

begin
  TipDokumenta := ExtractFileExt(Osnova);

  if (TipDokumenta = '.HTM') OR (TipDokumenta = '.HTML'){OR mail} then
    PokliciDokumentHTML
  else
    PokliciDokumentWord;
//    PokliciDokumentWordApp;
end;

procedure PrintajDokument(const Osnova,Ime:string;mail:boolean;Parametri:Variant; Kopij:integer);

(*
http://support.microsoft.com/kb/176069

   FilePrint(.Background, .AppendPrFile, .Range, .PrToFileName, .From,
   .To, .Type, .NumCopies, .Pages, .Order, .PrintToFile, .Collate,
   .FileName, .OutputPrinter)


http://www.delphigroups.info/2/10/992025.html

Word.WordBasic.FilePrintSetup(Printer := PrinterName,
DoNotSetAsSysDefault := 1);

*)

  procedure PrintajDokumentWord;
  var
    I : Integer;
    Novi : Boolean;
    X : Variant;
    DefPrinter : string;

    function CheckDefaultPrinter: string;
    begin
      Result := Printer.Printers[Printer.PrinterIndex];
    end;

  begin
    Novi := VarIsNull(MSWord);
    if Novi then
      MSWord := CreateOleObject('Word.Basic');	{ create instance from ProgID }

    try
      MSWord.FileOpen(Osnova);
    except
      MSWord := CreateOleObject('Word.Basic');	{ create instance from ProgID }
      MSWord.FileOpen(Osnova);
    end;

    MSWord.FileSaveAs(Ime);

    try
      if not VarIsNull(Parametri) then
        for I:=VarArrayLowBound(Parametri,1) to VarArrayHighBound(Parametri,1) do
          begin
            if I < 99 then
              MsWord.EditReplace(Find := '#'+IntToZeroStr(I+1,2), Replace := copy(Parametri[I],1,255),
                                 ReplaceAll := 1)
            else
              MsWord.EditReplace(Find := '$'+IntToZeroStr(I+1,3), Replace := copy(Parametri[I],1,255),
                                 ReplaceAll := 1);
          end;

      MSWord.FileSave;

      if mail then begin
        DefPrinter := CheckDefaultPrinter;
        MSWord.FileClose(2);
        SysUtils.DeleteFile(Ime+'.pdf');
        MSWord.FileOpen(Ime);
        MSWord.FilePrintSetup(Printer := PDF_Tiskalnik_prm, DoNotSetAsSysDefault := 1);
        MSWord.FilePrint(Filename:=Ime+'.doc');
        MSWord.FilePrintSetup(Printer := DefPrinter, DoNotSetAsSysDefault := 1);
      end
      else
        MSWord.FilePrint(Filename:=Ime+'.doc');

    finally
      MSWord.FileClose(2);
    end;
  end;

(* procedure PrintajDokumentWord;
  var
    I : Integer;
    Novi : Boolean;
    X : Variant;
  begin
    Novi := VarIsNull(MSWord);
    if Novi then
      MSWord := CreateOleObject('Word.Basic');	{ create instance from ProgID }

    try
      MSWord.FileOpen(Osnova);
    except
      MSWord := CreateOleObject('Word.Basic');	{ create instance from ProgID }
      MSWord.FileOpen(Osnova);
    end;

    try
      if not VarIsNull(Parametri) then
        for I:=VarArrayLowBound(Parametri,1) to VarArrayHighBound(Parametri,1) do
          begin
            if I < 99 then
              MsWord.EditReplace(Find := '#'+IntToZeroStr(I+1,2), Replace := copy(Parametri[I],1,255),
                                 ReplaceAll := 1)
            else
              MsWord.EditReplace(Find := '$'+IntToZeroStr(I+1,3), Replace := copy(Parametri[I],1,255),
                                 ReplaceAll := 1);
          end;

      MSWord.FileSaveAs(Ime);

      if mail then begin
        MSWord.FilePrintSetup(Printer := PDF_Tiskalnik_prm, DoNotSetAsSysDefault := 1);
        MSWord.FilePrint(Filename:=Ime+'.doc')
      end
      else
        MSWord.FilePrint(Filename:=Ime+'.doc');

    finally
      MSWord.FileClose(2);
    end;

  end; *)

  procedure PrintajDokumentHTML;
  var
    HTML : TStringList;
    I : Integer;
    S,ImeF : string;
  begin
    HTML := TStringList.Create;
    HTML.LoadFromFile(Osnova);
    S := HTML.Text;

    if not VarIsNull(Parametri) then
      for I:=VarArrayLowBound(Parametri,1) to VarArrayHighBound(Parametri,1) do
        begin
          {MsWord.EditReplace(Find := '#'+IntToZeroStr(I+1,2), Replace := Parametri[I],
                             ReplaceAll := 1);}
          if I < 99 then
            StrFunc.Replace(S,'#'+IntToZeroStr(I+1,2),Parametri[I],false)
          else
            StrFunc.Replace(S,'$'+IntToZeroStr(I+1,3),Parametri[I],false);
        end;
    HTML.Text := S;
    ImeF := Ime+'.HTM';
    HTML.SaveToFile(ImeF);

    for I:=1 to Kopij do
      ShellAPI.ShellExecute(Forms.Application.Handle,'printto',PChar(ImeF),nil,nil,windows.SW_SHOWNORMAL);
  end;

begin
  if TipDokumenta_prm = 'HTM' then
    PrintajDokumentHTML
  else
    PrintajDokumentWord;
end;

procedure PrikaziDokumentWord(Ime : string);
var
  Novi : Boolean;
begin
  if ((ExtractFileExt(Ime) = '.HTML') OR (ExtractFileExt(Ime) = '.HTM')) AND (OdpriProgramHTML_prm<>'') then
    ShellAPI.ShellExecute(Forms.Application.Handle,'open', PChar(OdpriProgramHTML_prm), PChar('"'+Ime+'"'), nil, windows.SW_SHOWNORMAL)
  else
    ShellAPI.ShellExecute(Forms.Application.Handle,'open',PChar(Ime),nil,nil,windows.SW_SHOWNORMAL);
end;



initialization
  MSWord := Null;
finalization
  MSWord := Null;
end.

